@ FILE 003_display_02001FD0.s  addr=0x02001FD0-0x02002420  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_02001FD0  [arm]  addr=0x02001FD0 size=0x34  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02001FD0:
    .arm
    ldr      r1, [pc, #0x28]          @ 02001FD0 28109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0x4000000           @ 02001FD4 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r1]                 @ 02001FD8 b010d1e1
    ldr      r0, [r0]                 @ 02001FDC 000090e5
    and      r0, r0, #0x38000000      @ 02001FE0 0e0300e2
    lsr      r0, r0, #0x1b            @ 02001FE4 a00da0e1
    and      r1, r1, #0x1f00          @ 02001FE8 1f1c01e2
    lsl      r0, r0, #0x10            @ 02001FEC 0008a0e1
    asr      r1, r1, #8               @ 02001FF0 4114a0e1
    add      r0, r0, #0x6000000       @ 02001FF4 060480e2
    add      r0, r0, r1, lsl #11      @ 02001FF8 810580e0
    bx       lr                       @ 02001FFC 1eff2fe1
    .word    0x04000008          @ 02002000 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02002004  [arm]  addr=0x02002004 size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02002004:
    .arm
    ldr      r0, [pc, #0x14]          @ 02002004 14009fe5 | HW: Engine B display regs
    ldrh     r0, [r0]                 @ 02002008 b000d0e1
    and      r0, r0, #0x1f00          @ 0200200C 1f0c00e2
    asr      r0, r0, #8               @ 02002010 4004a0e1
    lsl      r0, r0, #0xb             @ 02002014 8005a0e1
    add      r0, r0, #0x6200000       @ 02002018 620680e2
    bx       lr                       @ 0200201C 1eff2fe1
    .word    0x04001008          @ 02002020 | HW: Engine B display regs

@ ======================================================================
@ display_02002024  [arm]  addr=0x02002024 size=0x34  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02002024:
    .arm
    ldr      r1, [pc, #0x28]          @ 02002024 28109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0x4000000           @ 02002028 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r1]                 @ 0200202C b010d1e1
    ldr      r0, [r0]                 @ 02002030 000090e5
    and      r0, r0, #0x38000000      @ 02002034 0e0300e2
    lsr      r0, r0, #0x1b            @ 02002038 a00da0e1
    and      r1, r1, #0x1f00          @ 0200203C 1f1c01e2
    lsl      r0, r0, #0x10            @ 02002040 0008a0e1
    asr      r1, r1, #8               @ 02002044 4114a0e1
    add      r0, r0, #0x6000000       @ 02002048 060480e2
    add      r0, r0, r1, lsl #11      @ 0200204C 810580e0
    bx       lr                       @ 02002050 1eff2fe1
    .word    0x0400000A          @ 02002054 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02002058  [arm]  addr=0x02002058 size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02002058:
    .arm
    ldr      r0, [pc, #0x14]          @ 02002058 14009fe5 | HW: Engine B display regs
    ldrh     r0, [r0]                 @ 0200205C b000d0e1
    and      r0, r0, #0x1f00          @ 02002060 1f0c00e2
    asr      r0, r0, #8               @ 02002064 4004a0e1
    lsl      r0, r0, #0xb             @ 02002068 8005a0e1
    add      r0, r0, #0x6200000       @ 0200206C 620680e2
    bx       lr                       @ 02002070 1eff2fe1
    .word    0x0400100A          @ 02002074 | HW: Engine B display regs

@ ======================================================================
@ display_02002078  [arm]  addr=0x02002078 size=0x84  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02002078:
    .arm
    mov      r0, #0x4000000           @ 02002078 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r0]                 @ 0200207C 001090e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r3, [r0, #0xc]           @ 02002080 bc30d0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r0]                 @ 02002084 000090e5
    and      ip, r1, #7               @ 02002088 07c001e2
    and      r0, r0, #0x38000000      @ 0200208C 0e0300e2
    lsr      r1, r0, #0x1b            @ 02002090 a01da0e1
    and      r0, r3, #0x1f00          @ 02002094 1f0c03e2
    lsl      r2, r1, #0x10            @ 02002098 0128a0e1
    cmp      ip, #6                   @ 0200209C 06005ce3
    lsr      r1, r0, #8               @ 020020A0 2014a0e1
    addls    pc, pc, ip, lsl #2       @ 020020A4 0cf18f90
    b        loc_020020F4             @ 020020A8 110000ea
    .word    0xEA000005          @ 020020AC
    .word    0xEA000004          @ 020020B0
    .word    0xEA000003          @ 020020B4
    .word    0xEA000002          @ 020020B8
    .word    0xEA000001          @ 020020BC
    .word    0xEA000003          @ 020020C0
    .word    0xEA000008          @ 020020C4
    .word    0xE2820406          @ 020020C8
    .word    0xE0800581          @ 020020CC
    .word    0xE12FFF1E          @ 020020D0
    .word    0xE3130080          @ 020020D4
    .word    0x11A00701          @ 020020D8
    .word    0x12800406          @ 020020DC
    .word    0x02820406          @ 020020E0
    .word    0x00800581          @ 020020E4
    .word    0xE12FFF1E          @ 020020E8
    .word    0xE3A00406          @ 020020EC
    .word    0xE12FFF1E          @ 020020F0
loc_020020F4:
    mov      r0, #0                   @ 020020F4 0000a0e3
    bx       lr                       @ 020020F8 1eff2fe1

@ ======================================================================
@ display_020020FC  [arm]  addr=0x020020FC size=0x74  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_020020FC:
    .arm
    ldr      r1, [pc, #0x68]          @ 020020FC 68109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 02002100 000091e5 | HW: Engine B display regs
    ldrh     r1, [r1, #0xc]           @ 02002104 bc10d1e1
    and      r2, r0, #7               @ 02002108 072000e2
    cmp      r2, #6                   @ 0200210C 060052e3
    and      r0, r1, #0x1f00          @ 02002110 1f0c01e2
    lsr      r0, r0, #8               @ 02002114 2004a0e1
    addls    pc, pc, r2, lsl #2       @ 02002118 02f18f90
    b        loc_02002164             @ 0200211C 100000ea
    .word    0xEA000005          @ 02002120
    .word    0xEA000004          @ 02002124
    .word    0xEA000003          @ 02002128
    .word    0xEA000002          @ 0200212C
    .word    0xEA000001          @ 02002130
    .word    0xEA000003          @ 02002134
    .word    0xEA000007          @ 02002138
    .word    0xE1A00580          @ 0200213C
    .word    0xE2800662          @ 02002140
    .word    0xE12FFF1E          @ 02002144
    .word    0xE3110080          @ 02002148
    .word    0x11A00700          @ 0200214C
    .word    0x01A00580          @ 02002150
    .word    0xE2800662          @ 02002154
    .word    0xE12FFF1E          @ 02002158
    .word    0xE3A00000          @ 0200215C
    .word    0xE12FFF1E          @ 02002160
loc_02002164:
    mov      r0, #0                   @ 02002164 0000a0e3
    bx       lr                       @ 02002168 1eff2fe1
    .word    0x04001000          @ 0200216C | HW: Engine B display regs

@ ======================================================================
@ display_02002170  [arm]  addr=0x02002170 size=0x84  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_02002170:
    .arm
    mov      r0, #0x4000000           @ 02002170 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r0]                 @ 02002174 001090e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r3, [r0, #0xe]           @ 02002178 be30d0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r0]                 @ 0200217C 000090e5
    and      ip, r1, #7               @ 02002180 07c001e2
    and      r0, r0, #0x38000000      @ 02002184 0e0300e2
    lsr      r1, r0, #0x1b            @ 02002188 a01da0e1
    and      r0, r3, #0x1f00          @ 0200218C 1f0c03e2
    lsl      r2, r1, #0x10            @ 02002190 0128a0e1
    cmp      ip, #6                   @ 02002194 06005ce3
    lsr      r1, r0, #8               @ 02002198 2014a0e1
    addls    pc, pc, ip, lsl #2       @ 0200219C 0cf18f90
    b        loc_020021EC             @ 020021A0 110000ea
    .word    0xEA000005          @ 020021A4
    .word    0xEA000004          @ 020021A8
    .word    0xEA000003          @ 020021AC
    .word    0xEA000005          @ 020021B0
    .word    0xEA000004          @ 020021B4
    .word    0xEA000003          @ 020021B8
    .word    0xEA000008          @ 020021BC
    .word    0xE2820406          @ 020021C0
    .word    0xE0800581          @ 020021C4
    .word    0xE12FFF1E          @ 020021C8
    .word    0xE3130080          @ 020021CC
    .word    0x11A00701          @ 020021D0
    .word    0x12800406          @ 020021D4
    .word    0x02820406          @ 020021D8
    .word    0x00800581          @ 020021DC
    .word    0xE12FFF1E          @ 020021E0
    .word    0xE3A00000          @ 020021E4
    .word    0xE12FFF1E          @ 020021E8
loc_020021EC:
    mov      r0, #0                   @ 020021EC 0000a0e3
    bx       lr                       @ 020021F0 1eff2fe1

@ ======================================================================
@ display_020021F4  [arm]  addr=0x020021F4 size=0x74  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
display_020021F4:
    .arm
    ldr      r1, [pc, #0x68]          @ 020021F4 68109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 020021F8 000091e5 | HW: Engine B display regs
    ldrh     r1, [r1, #0xe]           @ 020021FC be10d1e1
    and      r2, r0, #7               @ 02002200 072000e2
    cmp      r2, #6                   @ 02002204 060052e3
    and      r0, r1, #0x1f00          @ 02002208 1f0c01e2
    lsr      r0, r0, #8               @ 0200220C 2004a0e1
    addls    pc, pc, r2, lsl #2       @ 02002210 02f18f90
    b        loc_0200225C             @ 02002214 100000ea
    .word    0xEA000005          @ 02002218
    .word    0xEA000004          @ 0200221C
    .word    0xEA000003          @ 02002220
    .word    0xEA000005          @ 02002224
    .word    0xEA000004          @ 02002228
    .word    0xEA000003          @ 0200222C
    .word    0xEA000007          @ 02002230
    .word    0xE1A00580          @ 02002234
    .word    0xE2800662          @ 02002238
    .word    0xE12FFF1E          @ 0200223C
    .word    0xE3110080          @ 02002240
    .word    0x11A00700          @ 02002244
    .word    0x01A00580          @ 02002248
    .word    0xE2800662          @ 0200224C
    .word    0xE12FFF1E          @ 02002250
    .word    0xE3A00000          @ 02002254
    .word    0xE12FFF1E          @ 02002258
loc_0200225C:
    mov      r0, #0                   @ 0200225C 0000a0e3
    bx       lr                       @ 02002260 1eff2fe1
    .word    0x04001000          @ 02002264 | HW: Engine B display regs

@ ======================================================================
@ display_02002268  [arm]  addr=0x02002268 size=0x34  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_02002268:
    .arm
    ldr      r1, [pc, #0x28]          @ 02002268 28109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0x4000000           @ 0200226C 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r1]                 @ 02002270 b010d1e1
    ldr      r0, [r0]                 @ 02002274 000090e5
    and      r0, r0, #0x7000000       @ 02002278 070400e2
    lsr      r0, r0, #0x18            @ 0200227C 200ca0e1
    and      r1, r1, #0x3c            @ 02002280 3c1001e2
    lsl      r0, r0, #0x10            @ 02002284 0008a0e1
    asr      r1, r1, #2               @ 02002288 4111a0e1
    add      r0, r0, #0x6000000       @ 0200228C 060480e2
    add      r0, r0, r1, lsl #14      @ 02002290 010780e0
    bx       lr                       @ 02002294 1eff2fe1
    .word    0x04000008          @ 02002298 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_0200229C  [arm]  addr=0x0200229C size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_0200229C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0200229C 14009fe5 | HW: Engine B display regs
    ldrh     r0, [r0]                 @ 020022A0 b000d0e1
    and      r0, r0, #0x3c            @ 020022A4 3c0000e2
    asr      r0, r0, #2               @ 020022A8 4001a0e1
    lsl      r0, r0, #0xe             @ 020022AC 0007a0e1
    add      r0, r0, #0x6200000       @ 020022B0 620680e2
    bx       lr                       @ 020022B4 1eff2fe1
    .word    0x04001008          @ 020022B8 | HW: Engine B display regs

@ ======================================================================
@ display_020022BC  [arm]  addr=0x020022BC size=0x34  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_020022BC:
    .arm
    ldr      r1, [pc, #0x28]          @ 020022BC 28109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0x4000000           @ 020022C0 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r1]                 @ 020022C4 b010d1e1
    ldr      r0, [r0]                 @ 020022C8 000090e5
    and      r0, r0, #0x7000000       @ 020022CC 070400e2
    lsr      r0, r0, #0x18            @ 020022D0 200ca0e1
    and      r1, r1, #0x3c            @ 020022D4 3c1001e2
    lsl      r0, r0, #0x10            @ 020022D8 0008a0e1
    asr      r1, r1, #2               @ 020022DC 4111a0e1
    add      r0, r0, #0x6000000       @ 020022E0 060480e2
    add      r0, r0, r1, lsl #14      @ 020022E4 010780e0
    bx       lr                       @ 020022E8 1eff2fe1
    .word    0x0400000A          @ 020022EC | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_020022F0  [arm]  addr=0x020022F0 size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_020022F0:
    .arm
    ldr      r0, [pc, #0x14]          @ 020022F0 14009fe5 | HW: Engine B display regs
    ldrh     r0, [r0]                 @ 020022F4 b000d0e1
    and      r0, r0, #0x3c            @ 020022F8 3c0000e2
    asr      r0, r0, #2               @ 020022FC 4001a0e1
    lsl      r0, r0, #0xe             @ 02002300 0007a0e1
    add      r0, r0, #0x6200000       @ 02002304 620680e2
    bx       lr                       @ 02002308 1eff2fe1
    .word    0x0400100A          @ 0200230C | HW: Engine B display regs

@ ======================================================================
@ display_02002310  [arm]  addr=0x02002310 size=0x20  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: display_02002330
@   - Called from 2 known site(s)
@ ======================================================================
display_02002310:
    .arm
    mov      r1, #0x4000000           @ 02002310 0113a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r1]                 @ 02002314 000091e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r1, #0xc]           @ 02002318 bc20d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #7               @ 0200231C 070000e2
    cmp      r0, #5                   @ 02002320 050050e3
    blt      display_02002330         @ 02002324 010000ba
    tst      r2, #0x80                @ 02002328 800012e3
    bne      loc_02002358             @ 0200232C 0900001a

@ ======================================================================
@ display_02002330  [arm]  addr=0x02002330 size=0x30  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_02002330:
    .arm
    mov      r0, #0x4000000           @ 02002330 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r0]                 @ 02002334 001090e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r2, #0x3c            @ 02002338 3c0002e2
    and      r1, r1, #0x7000000       @ 0200233C 071401e2
    lsr      r1, r1, #0x18            @ 02002340 211ca0e1
    lsl      r1, r1, #0x10            @ 02002344 0118a0e1
    add      r1, r1, #0x6000000       @ 02002348 061481e2
    lsr      r0, r0, #2               @ 0200234C 2001a0e1
    add      r0, r1, r0, lsl #14      @ 02002350 000781e0
    bx       lr                       @ 02002354 1eff2fe1
loc_02002358:
    mov      r0, #0                   @ 02002358 0000a0e3
    bx       lr                       @ 0200235C 1eff2fe1

@ ======================================================================
@ display_02002360  [arm]  addr=0x02002360 size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Calls: display_02002380
@   - Called from 2 known site(s)
@ ======================================================================
display_02002360:
    .arm
    ldr      r1, [pc, #0x34]          @ 02002360 34109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 02002364 000091e5 | HW: Engine B display regs
    ldrh     r1, [r1, #0xc]           @ 02002368 bc10d1e1
    and      r0, r0, #7               @ 0200236C 070000e2
    cmp      r0, #5                   @ 02002370 050050e3
    blt      display_02002380         @ 02002374 010000ba
    tst      r1, #0x80                @ 02002378 800011e3
    bne      loc_02002394             @ 0200237C 0400001a

@ ======================================================================
@ display_02002380  [arm]  addr=0x02002380 size=0x20  category=display (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_02002380:
    .arm
    and      r0, r1, #0x3c            @ 02002380 3c0001e2
    lsr      r0, r0, #2               @ 02002384 2001a0e1
    lsl      r0, r0, #0xe             @ 02002388 0007a0e1
    add      r0, r0, #0x6200000       @ 0200238C 620680e2
    bx       lr                       @ 02002390 1eff2fe1
loc_02002394:
    mov      r0, #0                   @ 02002394 0000a0e3
    bx       lr                       @ 02002398 1eff2fe1
    .word    0x04001000          @ 0200239C | HW: Engine B display regs

@ ======================================================================
@ display_020023A0  [arm]  addr=0x020023A0 size=0x28  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: display_020023C8
@   - Called from 2 known site(s)
@ ======================================================================
display_020023A0:
    .arm
    mov      r1, #0x4000000           @ 020023A0 0113a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r1]                 @ 020023A4 000091e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r1, #0xe]           @ 020023A8 be20d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #7               @ 020023AC 070000e2
    cmp      r0, #3                   @ 020023B0 030050e3
    blt      display_020023C8         @ 020023B4 030000ba
    cmp      r0, #6                   @ 020023B8 060050e3
    bge      loc_020023F0             @ 020023BC 0b0000aa
    tst      r2, #0x80                @ 020023C0 800012e3
    bne      loc_020023F0             @ 020023C4 0900001a

@ ======================================================================
@ display_020023C8  [arm]  addr=0x020023C8 size=0x30  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_020023C8:
    .arm
    mov      r0, #0x4000000           @ 020023C8 0103a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r0]                 @ 020023CC 001090e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r2, #0x3c            @ 020023D0 3c0002e2
    and      r1, r1, #0x7000000       @ 020023D4 071401e2
    lsr      r1, r1, #0x18            @ 020023D8 211ca0e1
    lsl      r1, r1, #0x10            @ 020023DC 0118a0e1
    add      r1, r1, #0x6000000       @ 020023E0 061481e2
    lsr      r0, r0, #2               @ 020023E4 2001a0e1
    add      r0, r1, r0, lsl #14      @ 020023E8 000781e0
    bx       lr                       @ 020023EC 1eff2fe1
loc_020023F0:
    mov      r0, #0                   @ 020023F0 0000a0e3
    bx       lr                       @ 020023F4 1eff2fe1

@ ======================================================================
@ display_020023F8  [arm]  addr=0x020023F8 size=0x28  category=display
@   - Accesses hardware: Engine B display regs
@   - Calls: sub_02002420
@   - Called from 2 known site(s)
@ ======================================================================
display_020023F8:
    .arm
    ldr      r1, [pc, #0x3c]          @ 020023F8 3c109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 020023FC 000091e5 | HW: Engine B display regs
    ldrh     r1, [r1, #0xe]           @ 02002400 be10d1e1
    and      r0, r0, #7               @ 02002404 070000e2
    cmp      r0, #3                   @ 02002408 030050e3
    blt      sub_02002420             @ 0200240C 030000ba
    cmp      r0, #6                   @ 02002410 060050e3
    bge      loc_02002434             @ 02002414 060000aa
    tst      r1, #0x80                @ 02002418 800011e3
    bne      loc_02002434             @ 0200241C 0400001a

