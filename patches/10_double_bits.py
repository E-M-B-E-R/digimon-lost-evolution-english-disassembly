"""Double all Bits earned.

ARM9 0x020AD83C adds a signed amount to the Bits counter (save+0x414, cap 999,999).  It is used by
the script op 122 rewards, quest rewards, item effect 0x10 and the overlay-0 shop code.  Positive
amounts are doubled; negative amounts (purchases, fees) are untouched.
"""
import armasm

ENABLED = False  # superseded by 20_battle_rewards (this also doubles shop sales and quest rewards)

ADDR = 0x020AD83C
ORIG = bytes.fromhex(
    "38109fe538209fe5003091e5141493e5000081e0020050e1142483c5030000ca"
    "000050e30000a0b3140483b5140483a508009fe5000090e5140490e51eff2fe1")


def apply(rom):
    a = rom.arm9
    code = armasm.asm(ADDR, """
        ldr   r1, [pc, #0x38]
        ldr   r2, [pc, #0x38]
        ldr   r3, [r1]
        ldr   r1, [r3, #0x414]
        cmp   r0, #0
        addgt r0, r0, r0
        add   r0, r1, r0
        cmp   r0, r2
        movgt r0, r2
        cmp   r0, #0
        movlt r0, #0
        str   r0, [r3, #0x414]
        mov   r0, r0
        mov   r0, r0
        ldr   r0, [r3, #0x414]
        bx    lr
    """)
    assert len(code) == 64
    a.patch(ADDR, code, expect=ORIG)
    rom.log("Bits gains doubled (0x020AD83C)")
