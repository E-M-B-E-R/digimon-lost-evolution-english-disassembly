"""Scale the rewards at the end of a battle.

Overlay 2 0x02240214 totals the reward of the defeated enemies: param 0 returns the EXP, param 1 the
Bits.  The result screen, the EXP distribution and the Bits payout all call it, so changing the
return value keeps the numbers on screen and the actual gain in agreement.

Tune EXP_HALF_PERCENT (5 = +2.5% EXP, 0 = off) and BITS_MULTIPLIER (2 = double Bits, 1 = off).
The tail of the function is rewritten more compactly to make room for the extra maths, and the
prologue/epilogue also save r5/r6.
"""
import armasm

ENABLED = False  # example only: not applied unless asked for

EXP_HALF_PERCENT = 5
BITS_MULTIPLIER = 2

START = 0x02240214
TAIL = 0x02240268
END = 0x022402F8
MAGIC = 0x022402FC  # 0x51EB851F: (x * magic) >> 37 == x / 100
EXPBASE = 0x02240300  # pointer to the flat EXP bonus word
BONUS_A, BONUS_B = 0x022523A0, 0x02252418  # percent bonus lookups; arg = effect id (0x17 EXP, 0x16 Bits)


def apply(rom):
    o = rom.overlay(2)
    old_head = bytes.fromhex("10402de9")
    old_tail = o.read(TAIL, END - TAIL)
    assert o.read(MAGIC, 4) == bytes.fromhex("1f85eb51")

    ins = []

    def emit(text):
        ins.append(text)

    def load(reg, target, cond):
        pc = TAIL + 4 * len(ins) + 8
        emit(f"ldr{cond} {reg}, [pc, #{target - pc}]")

    def percent_bonus(func):
        emit("mov r0, r5")
        emit(f"bl {func:#x}")
        emit("cmp r0, #0")
        emit("mulne r1, r4, r0")
        load("r3", MAGIC, "ne")
        emit("umullne r0, r2, r1, r3")
        emit("addne r4, r4, r2, lsr #5")

    emit("mov r6, r0")
    emit("mov r5, #0x16")
    emit("cmp r6, #0")
    emit("moveq r5, #0x17")
    percent_bonus(BONUS_A)
    percent_bonus(BONUS_B)
    if EXP_HALF_PERCENT:
        emit("cmp r6, #0")
        emit(f"moveq r1, #{EXP_HALF_PERCENT}")
        emit("muleq r1, r4, r1")
        load("r3", MAGIC, "eq")
        emit("umulleq r0, r2, r1, r3")
        emit("addeq r4, r4, r2, lsr #6")
    emit("cmp r6, #0")
    load("r0", EXPBASE, "eq")
    emit("ldreq r0, [r0]")
    emit("addeq r4, r4, r0")
    if BITS_MULTIPLIER != 1:
        emit(f"movne r1, #{BITS_MULTIPLIER}")
        emit("mulne r0, r4, r1")
        emit("movne r4, r0")
    emit("mov r0, r4")
    emit("pop {r4, r5, r6, pc}")

    code = b"".join(armasm.asm(TAIL + 4 * i, t) for i, t in enumerate(ins))
    assert len(code) <= END - TAIL, (len(code), END - TAIL)
    code += armasm.asm(0, "nop") * ((END - TAIL - len(code)) // 4)
    o.patch(TAIL, code, expect=old_tail)
    o.patch(START, armasm.asm(START, "push {r4, r5, r6, lr}"), expect=old_head)
    rom.log(f"Battle rewards: EXP +{EXP_HALF_PERCENT / 2}%, Bits x{BITS_MULTIPLIER}")
