@ FILE 115_irq_0215C100.s  addr=0x0215C100-0x0215C6B8  category=irq
@ Mostly: Interrupt control and waiting (IME/IE/IF, IntrWait/Halt). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ irq_0215C100  [arm]  addr=0x0215C100 size=0x1B8  category=irq
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
irq_0215C100:
    .arm
    stmdb    sp!, {lr}                @ 0215C100 00402de9
    mov      ip, #0x4000000           @ 0215C104 01c3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      ip, ip, #0x210           @ 0215C108 21ce8ce2 | HW: IME/IE/IF interrupt regs
    ldr      r1, [ip, #-8]            @ 0215C10C 08101ce5 | HW: IME/IE/IF interrupt regs
    cmp      r1, #0                   @ 0215C110 000051e3
    ldmeq    sp!, {pc}                @ 0215C114 0080bd08
    ldm      ip, {r1, r2}             @ 0215C118 06009ce8
    ands     r1, r1, r2               @ 0215C11C 021011e0
    ldmeq    sp!, {pc}                @ 0215C120 0080bd08
    mov      r3, #0x80000000          @ 0215C124 0231a0e3
loc_0215C128:
    clz      r0, r1                   @ 0215C128 110f6fe1
    bics     r1, r1, r3, lsr r0       @ 0215C12C 3310d1e1
    bne      loc_0215C128             @ 0215C130 fcffff1a
    lsr      r1, r3, r0               @ 0215C134 3310a0e1
    str      r1, [ip, #4]             @ 0215C138 04108ce5
    rsbs     r0, r0, #0x1f            @ 0215C13C 1f0070e2
    ldr      r1, [pc, #8]             @ 0215C140 08109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 0215C144 000191e7
    ldr      lr, [pc, #4]             @ 0215C148 04e09fe5
    bx       r0                       @ 0215C14C 10ff2fe1
    .word    0x027E0000          @ 0215C150
    .word    0x01FF8058          @ 0215C154
    .word    0xE59FC148          @ 0215C158
    .word    0xE3A03000          @ 0215C15C
    .word    0xE59CC000          @ 0215C160
    .word    0xE3A02001          @ 0215C164
    .word    0xE35C0000          @ 0215C168
    .word    0x0A00000D          @ 0215C16C
    .word    0xE58C2064          @ 0215C170
    .word    0xE58C3078          @ 0215C174
    .word    0xE58C307C          @ 0215C178
    .word    0xE59C0080          @ 0215C17C
    .word    0xE58C3080          @ 0215C180
    .word    0xE1A0C000          @ 0215C184
    .word    0xE35C0000          @ 0215C188
    .word    0x1AFFFFF7          @ 0215C18C
    .word    0xE59FC110          @ 0215C190
    .word    0xE58C3000          @ 0215C194
    .word    0xE58C3004          @ 0215C198
    .word    0xE59FC108          @ 0215C19C
    .word    0xE3A01001          @ 0215C1A0
    .word    0xE1CC10B0          @ 0215C1A4
    .word    0xE59FC0FC          @ 0215C1A8
    .word    0xE1DC10B0          @ 0215C1AC
    .word    0xE3510000          @ 0215C1B0
    .word    0x049DF004          @ 0215C1B4
    .word    0xE3A01000          @ 0215C1B8
    .word    0xE1CC10B0          @ 0215C1BC
    .word    0xE3A030D2          @ 0215C1C0
    .word    0xE121F003          @ 0215C1C4
    .word    0xE28C2008          @ 0215C1C8
    .word    0xE5921000          @ 0215C1CC
    .word    0xE3510000          @ 0215C1D0
    .word    0x11D106B4          @ 0215C1D4
    .word    0x13500001          @ 0215C1D8
    .word    0x15911068          @ 0215C1DC
    .word    0x1AFFFFFA          @ 0215C1E0
    .word    0xE3510000          @ 0215C1E4
    .word    0x1A000002          @ 0215C1E8
    .word    0xE3A03092          @ 0215C1EC
    .word    0xE121F003          @ 0215C1F0
    .word    0xE49DF004          @ 0215C1F4
    .word    0xE59C0004          @ 0215C1F8
    .word    0xE1510000          @ 0215C1FC
    .word    0x0AFFFFF9          @ 0215C200
    .word    0xE59C300C          @ 0215C204
    .word    0xE3530000          @ 0215C208
    .word    0x0A000003          @ 0215C20C
    .word    0xE92D1003          @ 0215C210
    .word    0xE1A0E00F          @ 0215C214
    .word    0xE12FFF13          @ 0215C218
    .word    0xE8BD1003          @ 0215C21C
    .word    0xE58C1004          @ 0215C220
    .word    0xE14F2000          @ 0215C224
    .word    0xE5A02000          @ 0215C228
    .word    0xE92D0003          @ 0215C22C
    .word    0xE2800000          @ 0215C230
    .word    0xE2800048          @ 0215C234
    .word    0xE59F1070          @ 0215C238
    .word    0xE12FFF31          @ 0215C23C
    .word    0xE8BD0003          @ 0215C240
    .word    0xE9BD000C          @ 0215C244
    .word    0xE9A0000C          @ 0215C248
    .word    0xE9BD500C          @ 0215C24C
    .word    0xE9C07FFC          @ 0215C250
    .word    0xE2800034          @ 0215C254
    .word    0xE9A04000          @ 0215C258
    .word    0xE3A030D3          @ 0215C25C
    .word    0xE121F003          @ 0215C260
    .word    0xE9A02000          @ 0215C264
    .word    0xE92D0002          @ 0215C268
    .word    0xE2810000          @ 0215C26C
    .word    0xE2800048          @ 0215C270
    .word    0xE59F1038          @ 0215C274
    .word    0xE12FFF31          @ 0215C278
    .word    0xE8BD0002          @ 0215C27C
    .word    0xE591D044          @ 0215C280
    .word    0xE3A030D2          @ 0215C284
    .word    0xE121F003          @ 0215C288
    .word    0xE5B12000          @ 0215C28C
    .word    0xE169F002          @ 0215C290
    .word    0xE591E040          @ 0215C294
    .word    0xE9D17FFF          @ 0215C298
    .word    0xE1A00000          @ 0215C29C
    .word    0xE82D500F          @ 0215C2A0
    .word    0xE8BD8000          @ 0215C2A4
    .word    0x027E0060          @ 0215C2A8
    .word    0x0215C1E0          @ 0215C2AC
    .word    0x0200D468          @ 0215C2B0
    .word    0x0200D4A8          @ 0215C2B4

@ ======================================================================
@ irq_0215C2B8  [arm]  addr=0x0215C2B8 size=0x2C  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Contains a loop
@   - Calls: card_0215C3C4, ipc_0215C2E4
@   - Called from 0 known site(s)
@ ======================================================================
irq_0215C2B8:
    .arm
    push     {r3, lr}                 @ 0215C2B8 08402de9
loc_0215C2BC:
    bl       #0x2168c40               @ 0215C2BC 5f3200eb
    cmp      r0, #0                   @ 0215C2C0 000050e3
    beq      loc_0215C2BC             @ 0215C2C4 fcffff0a
    ldr      r1, [pc, #0x10]          @ 0215C2C8 10109fe5 | HW: IME/IE/IF interrupt regs
    mov      r0, #0                   @ 0215C2CC 0000a0e3
    strh     r0, [r1]                 @ 0215C2D0 b000c1e1 | HW: IME/IE/IF interrupt regs
    bl       card_0215C3C4            @ 0215C2D4 3a0000eb
    bl       ipc_0215C2E4             @ 0215C2D8 010000eb
    pop      {r3, pc}                 @ 0215C2DC 0880bde8
    .word    0x04000208          @ 0215C2E0 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ ipc_0215C2E4  [arm]  addr=0x0215C2E4 size=0xCC  category=ipc
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs; IPC sync/FIFO
@   - Contains a loop
@   - Calls: sub_0215C3B0
@   - Called from 1 known site(s)
@ ======================================================================
ipc_0215C2E4:
    .arm
    mov      ip, #0x4000000           @ 0215C2E4 01c3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      ip, [ip, #0x208]         @ 0215C2E8 08c28ce5 | HW: IME/IE/IF interrupt regs
    ldr      r1, [pc, #0x9c]          @ 0215C2EC 9c109fe5
    add      r1, r1, #0x3fc0          @ 0215C2F0 ff1d81e2
    add      r1, r1, #0x3c            @ 0215C2F4 3c1081e2
    mov      r0, #0                   @ 0215C2F8 0000a0e3
    str      r0, [r1]                 @ 0215C2FC 000081e5
    ldr      r1, [pc, #0x8c]          @ 0215C300 8c109fe5 | HW: IPC sync/FIFO
loc_0215C304:
    ldrh     r0, [r1]                 @ 0215C304 b000d1e1 | HW: IPC sync/FIFO
    and      r0, r0, #0xf             @ 0215C308 0f0000e2
    cmp      r0, #1                   @ 0215C30C 010050e3
    bne      loc_0215C304             @ 0215C310 fbffff1a
    mov      r0, #0x100               @ 0215C314 010ca0e3
    strh     r0, [r1]                 @ 0215C318 b000c1e1 | HW: IPC sync/FIFO
    mov      r0, #0                   @ 0215C31C 0000a0e3
    ldr      r3, [pc, #0x70]          @ 0215C320 70309fe5
    ldr      r4, [r3]                 @ 0215C324 004093e5
    ldr      r1, [pc, #0x6c]          @ 0215C328 6c109fe5
    mov      r2, #0x80                @ 0215C32C 8020a0e3
    bl       sub_0215C3B0             @ 0215C330 1e0000eb
    str      r4, [r3]                 @ 0215C334 004083e5
    ldr      r1, [pc, #0x60]          @ 0215C338 60109fe5
    mov      r2, #0x18                @ 0215C33C 1820a0e3
    bl       sub_0215C3B0             @ 0215C340 1a0000eb
    ldr      r1, [pc, #0x58]          @ 0215C344 58109fe5
    strh     r0, [r1]                 @ 0215C348 b000c1e1
    ldr      r1, [pc, #0x54]          @ 0215C34C 54109fe5
    mov      r2, #0x64                @ 0215C350 6420a0e3
    bl       sub_0215C3B0             @ 0215C354 150000eb
    ldr      r1, [pc, #0x34]          @ 0215C358 34109fe5 | HW: IPC sync/FIFO
loc_0215C35C:
    ldrh     r0, [r1]                 @ 0215C35C b000d1e1 | HW: IPC sync/FIFO
    and      r0, r0, #0xf             @ 0215C360 0f0000e2
    cmp      r0, #1                   @ 0215C364 010050e3
    beq      loc_0215C35C             @ 0215C368 fbffff0a
    mov      r0, #0                   @ 0215C36C 0000a0e3
    strh     r0, [r1]                 @ 0215C370 b000c1e1 | HW: IPC sync/FIFO
    ldr      r3, [pc, #0x30]          @ 0215C374 30309fe5
    ldr      ip, [r3, #0x24]          @ 0215C378 24c093e5
    mov      lr, ip                   @ 0215C37C 0ce0a0e1
    ldr      fp, [pc, #0x18]          @ 0215C380 18b09fe5
    ldm      fp, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl} @ 0215C384 ff079be8
    mov      fp, #0                   @ 0215C388 00b0a0e3
    bx       ip                       @ 0215C38C 1cff2fe1
    .word    0x027E0000          @ 0215C390
    .word    0x04000180          @ 0215C394 | HW: IPC sync/FIFO
    .word    0x02FFFD9C          @ 0215C398
    .word    0x02FFFD80          @ 0215C39C
    .word    0x02FFFF80          @ 0215C3A0
    .word    0x02FFFF98          @ 0215C3A4
    .word    0x02FFFF9C          @ 0215C3A8
    .word    0x02FFFE00          @ 0215C3AC

@ ======================================================================
@ sub_0215C3B0  [arm]  addr=0x0215C3B0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0215C3B0:
    .arm
    add      ip, r1, r2               @ 0215C3B0 02c081e0

@ ======================================================================
@ sub_0215C3B4  [arm]  addr=0x0215C3B4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0215C3B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0215C3B4:
    .arm
    cmp      r1, ip                   @ 0215C3B4 0c0051e1
    stmlt    r1!, {r0}                @ 0215C3B8 0100a1b8
    blt      sub_0215C3B4             @ 0215C3BC fcffffba
    bx       lr                       @ 0215C3C0 1eff2fe1

@ ======================================================================
@ card_0215C3C4  [arm]  addr=0x0215C3C4 size=0x88  category=card (inferred)
@   - General logic (not yet identified)
@   - Calls: card_0215C484
@   - Called from 1 known site(s)
@ ======================================================================
card_0215C3C4:
    .arm
    push     {r4, lr}                 @ 0215C3C4 10402de9
    mov      r4, r0                   @ 0215C3C8 0040a0e1
    cmp      r4, #0                   @ 0215C3CC 000054e3
    movne    r0, #0                   @ 0215C3D0 0000a013
    ldreq    r0, [pc, #0xa0]          @ 0215C3D4 a0009f05
    ldreq    r0, [r0]                 @ 0215C3D8 00009005
    stmdb    sp!, {r0}                @ 0215C3DC 01002de9
    cmp      r0, #0x8000              @ 0215C3E0 020950e3
    ldrhs    r1, [pc, #0x94]          @ 0215C3E4 94109f25
    movhs    r2, #0x160               @ 0215C3E8 162ea023
    blhs     card_0215C484            @ 0215C3EC 2400002b
    ldr      ip, [pc, #0x88]          @ 0215C3F0 88c09fe5
    ldr      r0, [ip, #0x20]          @ 0215C3F4 20009ce5
    ldr      r1, [ip, #0x28]          @ 0215C3F8 28109ce5
    ldr      r2, [ip, #0x2c]          @ 0215C3FC 2c209ce5
    ldr      r3, [sp]                 @ 0215C400 00309de5
    add      r0, r0, r3               @ 0215C404 030080e0
    subs     r3, r0, #0x8000          @ 0215C408 023950e2
    movlt    r0, #0x8000              @ 0215C40C 0209a0b3
    sublt    r1, r1, r3               @ 0215C410 031041b0
    addlt    r2, r2, r3               @ 0215C414 032082b0
    cmp      r2, #0                   @ 0215C418 000052e3
    blgt     card_0215C484            @ 0215C41C 180000cb
    ldr      ip, [pc, #0x58]          @ 0215C420 58c09fe5
    ldr      r0, [ip, #0x30]          @ 0215C424 30009ce5
    ldr      r1, [ip, #0x38]          @ 0215C428 38109ce5
    ldr      r2, [ip, #0x3c]          @ 0215C42C 3c209ce5
    ldr      r3, [sp]                 @ 0215C430 00309de5
    add      r0, r0, r3               @ 0215C434 030080e0
    cmp      r2, #0                   @ 0215C438 000052e3
    blgt     card_0215C484            @ 0215C43C 100000cb
    ldm      sp!, {r0}                @ 0215C440 0100bde8
    mov      r1, #0                   @ 0215C444 0010a0e3
loc_0215C448:
    mov      r0, #0                   @ 0215C448 0000a0e3

@ ======================================================================
@ cache_mpu_0215C44C  [arm]  addr=0x0215C44C size=0x38  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_0215C44C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0215C44C:
    .arm
    orr      r2, r1, r0               @ 0215C44C 002081e1
    mcr      p15, #0, r2, c7, c10, #2 @ 0215C450 5a2f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 0215C454 200080e2
    cmp      r0, #0x400               @ 0215C458 010b50e3
    blt      cache_mpu_0215C44C       @ 0215C45C faffffba
    adds     r1, r1, #0x40000000      @ 0215C460 011191e2
    bne      loc_0215C448             @ 0215C464 f7ffff1a
    mov      r0, #0                   @ 0215C468 0000a0e3
    mcr      p15, #0, r0, c7, c6, #0  @ 0215C46C 160f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r0, c7, c5, #0  @ 0215C470 150f07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r0, c7, c10, #4 @ 0215C474 9a0f07ee | CP15 system control (cache/MPU/TCM)
    pop      {r4, pc}                 @ 0215C478 1080bde8
    .word    0x02FFFC2C          @ 0215C47C
    .word    0x02FFFE00          @ 0215C480

@ ======================================================================
@ card_0215C484  [arm]  addr=0x0215C484 size=0x54  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
card_0215C484:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0215C484 f0412de9
    ldr      r4, [pc, #0xb4]          @ 0215C488 b4409fe5
    ldr      r3, [pc, #0xb4]          @ 0215C48C b4309fe5
    ldr      r5, [r4]                 @ 0215C490 005094e5
    and      r4, r0, r3               @ 0215C494 034000e0
    bic      r3, r5, #0x7000000       @ 0215C498 0734c5e3
    ldr      r5, [pc, #0xa8]          @ 0215C49C a8509fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    orr      r3, r3, #0xa1000000      @ 0215C4A0 a13483e3
    rsb      ip, r4, #0               @ 0215C4A4 00c064e2
loc_0215C4A8:
    ldr      r4, [r5]                 @ 0215C4A8 004095e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r4, #0x80000000          @ 0215C4AC 020114e3
    bne      loc_0215C4A8             @ 0215C4B0 fcffff1a
    ldr      r7, [pc, #0x94]          @ 0215C4B4 94709fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    mov      r4, #0x80                @ 0215C4B8 8040a0e3
    strb     r4, [r7]                 @ 0215C4BC 0040c7e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    cmp      ip, r2                   @ 0215C4C0 02005ce1
    add      r0, r0, ip               @ 0215C4C4 0c0080e0
    popge    {r4, r5, r6, r7, r8, pc} @ 0215C4C8 f081bda8
    ldr      r4, [pc, #0x80]          @ 0215C4CC 80409fe5 | HW: Game card data
    mov      r6, #0xb7                @ 0215C4D0 b760a0e3
    mov      r5, #0                   @ 0215C4D4 0050a0e3

@ ======================================================================
@ sub_0215C4D8  [arm]  addr=0x0215C4D8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0215C528
@   - Called from 1 known site(s)
@ ======================================================================
sub_0215C4D8:
    .arm
    strb     r6, [r7, #7]             @ 0215C4D8 0760c7e5
    lsr      lr, r0, #0x18            @ 0215C4DC 20eca0e1
    strb     lr, [r7, #8]             @ 0215C4E0 08e0c7e5
    lsr      lr, r0, #0x10            @ 0215C4E4 20e8a0e1
    strb     lr, [r7, #9]             @ 0215C4E8 09e0c7e5
    lsr      lr, r0, #8               @ 0215C4EC 20e4a0e1
    strb     lr, [r7, #0xa]           @ 0215C4F0 0ae0c7e5
    strb     r0, [r7, #0xb]           @ 0215C4F4 0b00c7e5
    strb     r5, [r7, #0xc]           @ 0215C4F8 0c50c7e5
    strb     r5, [r7, #0xd]           @ 0215C4FC 0d50c7e5
    strb     r5, [r7, #0xe]           @ 0215C500 0e50c7e5
    str      r3, [r7, #3]             @ 0215C504 033087e5
loc_0215C508:
    ldr      r8, [r7, #3]             @ 0215C508 038097e5
    tst      r8, #0x800000            @ 0215C50C 020518e3
    beq      loc_0215C52C             @ 0215C510 0500000a
    cmp      ip, #0                   @ 0215C514 00005ce3
    ldr      lr, [r4]                 @ 0215C518 00e094e5
    blt      sub_0215C528             @ 0215C51C 010000ba
    cmp      ip, r2                   @ 0215C520 02005ce1
    strlt    lr, [r1, ip]             @ 0215C524 0ce081b7

@ ======================================================================
@ sub_0215C528  [arm]  addr=0x0215C528 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0215C4D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0215C528:
    .arm
    add      ip, ip, #4               @ 0215C528 04c08ce2
loc_0215C52C:
    tst      r8, #0x80000000          @ 0215C52C 020118e3
    bne      loc_0215C508             @ 0215C530 f4ffff1a
    cmp      ip, r2                   @ 0215C534 02005ce1
    add      r0, r0, #0x200           @ 0215C538 020c80e2
    blt      sub_0215C4D8             @ 0215C53C e5ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0215C540 f081bde8
    .word    0x02FFFE60          @ 0215C544
    .word    0x000001FF          @ 0215C548
    .word    0x040001A4          @ 0215C54C | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x040001A1          @ 0215C550 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x04100010          @ 0215C554 | HW: Game card data

@ ======================================================================
@ dma_0215C558  [arm]  addr=0x0215C558 size=0x160  category=dma
@   - Accesses hardware: DMA0-3 (SAD/DAD/CNT)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
dma_0215C558:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0215C558 f8432de9
    ldr      r7, [sp, #0x20]          @ 0215C55C 20709de5
    mov      r4, r0                   @ 0215C560 0040a0e1
    mov      sb, r1                   @ 0215C564 0190a0e1
    mov      r8, r2                   @ 0215C568 0280a0e1
    mov      r6, r3                   @ 0215C56C 0360a0e1
    ands     r5, r7, #1               @ 0215C570 015017e2
    bne      loc_0215C57C             @ 0215C574 0000001a
    bl       #0x216b3f4               @ 0215C578 9d3b00eb
loc_0215C57C:
    mov      r1, #0xc                 @ 0215C57C 0c10a0e3
    mul      r1, r4, r1               @ 0215C580 940101e0
    add      r1, r1, #0xb0            @ 0215C584 b01081e2
    tst      r7, #0x10                @ 0215C588 100017e3
    add      r1, r1, #0x4000000       @ 0215C58C 011381e2
    beq      loc_0215C5AC             @ 0215C590 0500000a
    lsl      r2, r4, #2               @ 0215C594 0421a0e1
    add      r3, r2, #0x4000000       @ 0215C598 013382e2
    add      r2, r2, #0xe0            @ 0215C59C e02082e2
    str      sb, [r3, #0xe0]          @ 0215C5A0 e09083e5
    add      sb, r2, #0x4000000       @ 0215C5A4 019382e2
    b        loc_0215C5C4             @ 0215C5A8 050000ea
loc_0215C5AC:
    tst      r7, #0x20                @ 0215C5AC 200017e3
    lslne    r2, r4, #2               @ 0215C5B0 0421a011
    addne    r3, r2, #0x4000000       @ 0215C5B4 01338212
    addne    r2, r2, #0xe0            @ 0215C5B8 e0208212
    strhne   sb, [r3, #0xe0]          @ 0215C5BC b09ec311
    addne    sb, r2, #0x4000000       @ 0215C5C0 01938212
loc_0215C5C4:
    str      sb, [r1]                 @ 0215C5C4 009081e5
    str      r8, [r1, #4]             @ 0215C5C8 048081e5
    str      r6, [r1, #8]             @ 0215C5CC 086081e5
    ands     r6, r7, #2               @ 0215C5D0 026017e2
    beq      loc_0215C600             @ 0215C5D4 0900000a
    ldr      r3, [pc, #0x40]          @ 0215C5D8 40309fe5 | HW: DMA0-3 (SAD/DAD/CNT)
    tst      r7, #4                   @ 0215C5DC 040017e3
    ldr      r2, [r3]                 @ 0215C5E0 002093e5 | HW: DMA0-3 (SAD/DAD/CNT)
    cmpeq    r4, #0                   @ 0215C5E4 00005403
    ldr      r2, [r3]                 @ 0215C5E8 002093e5 | HW: DMA0-3 (SAD/DAD/CNT)
    moveq    r3, #0                   @ 0215C5EC 0030a003
    streq    r3, [r1]                 @ 0215C5F0 00308105
    ldreq    r2, [pc, #0x28]          @ 0215C5F4 28209f05
    streq    r3, [r1, #4]             @ 0215C5F8 04308105
    streq    r2, [r1, #8]             @ 0215C5FC 08208105
loc_0215C600:
    cmp      r5, #0                   @ 0215C600 000055e3
    bne      loc_0215C60C             @ 0215C604 0000001a
    bl       #0x216b408               @ 0215C608 7e3b00eb
loc_0215C60C:
    cmp      r6, #0                   @ 0215C60C 000056e3
    ldrne    r1, [pc, #8]             @ 0215C610 08109f15 | HW: DMA0-3 (SAD/DAD/CNT)
    ldrne    r0, [r1]                 @ 0215C614 00009115 | HW: DMA0-3 (SAD/DAD/CNT)
    ldrne    r0, [r1]                 @ 0215C618 00009115 | HW: DMA0-3 (SAD/DAD/CNT)
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0215C61C f883bde8
    .word    0x040000B0          @ 0215C620 | HW: DMA0-3 (SAD/DAD/CNT)
    .word    0x81400001          @ 0215C624
    .word    0x00000000          @ 0215C628
    .word    0x00000000          @ 0215C62C
    .word    0x00000000          @ 0215C630
    .word    0x00000000          @ 0215C634
    .word    0x00000000          @ 0215C638
    .word    0x00000000          @ 0215C63C
    .word    0x02004790          @ 0215C640
    .word    0x02004790          @ 0215C644
    .word    0x02004790          @ 0215C648
    .word    0x0200485C          @ 0215C64C
    .word    0x0200486C          @ 0215C650
    .word    0x0200487C          @ 0215C654
    .word    0x0200488C          @ 0215C658
    .word    0x02004790          @ 0215C65C
    .word    0x0200481C          @ 0215C660
    .word    0x0200482C          @ 0215C664
    .word    0x0200483C          @ 0215C668
    .word    0x0200484C          @ 0215C66C
    .word    0x02004790          @ 0215C670
    .word    0x02004790          @ 0215C674
    .word    0x02004790          @ 0215C678
    .word    0x02004790          @ 0215C67C
    .word    0x02004790          @ 0215C680
    .word    0x02004790          @ 0215C684
    .word    0x02004790          @ 0215C688
    .word    0x02004790          @ 0215C68C
    .word    0x02004790          @ 0215C690
    .word    0x02004790          @ 0215C694
    .word    0x00000000          @ 0215C698
    .word    0x00000000          @ 0215C69C
    .word    0x01FF8000          @ 0215C6A0
    .word    0x00000540          @ 0215C6A4
    .word    0x00000000          @ 0215C6A8
    .word    0x027E0000          @ 0215C6AC
    .word    0x00000060          @ 0215C6B0
    .word    0x00000020          @ 0215C6B4

