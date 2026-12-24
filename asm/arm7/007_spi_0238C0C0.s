@ FILE 007_spi_0238C0C0.s  addr=0x0238C0C0-0x0238CE68  category=spi
@ Mostly: SPI bus (touch screen, firmware, power management chip). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ spi_0238C0C0  [arm]  addr=0x0238C0C0 size=0x24  category=spi (inferred)
@   - General logic (not yet identified)
@   - Calls: spi_0238C1B8
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C0C0:
    .arm
    push     {r3, lr}                 @ 0238C0C0 08402de9
    add      r0, sp, #0               @ 0238C0C4 00008de2
    bl       spi_0238C1B8             @ 0238C0C8 3a0000eb
    ldrh     r0, [sp]                 @ 0238C0CC b000dde1
    tst      r0, #1                   @ 0238C0D0 010010e3
    moveq    r0, #1                   @ 0238C0D4 0100a003
    movne    r0, #0                   @ 0238C0D8 0000a013
    pop      {r3, lr}                 @ 0238C0DC 0840bde8
    bx       lr                       @ 0238C0E0 1eff2fe1

@ ======================================================================
@ spi_0238C0E4  [arm]  addr=0x0238C0E4 size=0x70  category=spi (inferred)
@   - General logic (not yet identified)
@   - Calls: spi_0238C1B8
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C0E4:
    .arm
    push     {r3, lr}                 @ 0238C0E4 08402de9
    add      r0, sp, #0               @ 0238C0E8 00008de2
    bl       spi_0238C1B8             @ 0238C0EC 310000eb
    ldrh     r0, [sp]                 @ 0238C0F0 b000dde1
    tst      r0, #1                   @ 0238C0F4 010010e3
    movne    r0, #0                   @ 0238C0F8 0000a013
    bne      loc_0238C10C             @ 0238C0FC 0200001a
    tst      r0, #2                   @ 0238C100 020010e3
    movne    r0, #1                   @ 0238C104 0100a013
    moveq    r0, #0                   @ 0238C108 0000a003
loc_0238C10C:
    pop      {r3, lr}                 @ 0238C10C 0840bde8
    bx       lr                       @ 0238C110 1eff2fe1
    .word    0xE59F2030          @ 0238C114
    .word    0xE1D200B0          @ 0238C118
    .word    0xE3100080          @ 0238C11C
    .word    0x1AFFFFFC          @ 0238C120
    .word    0xE59F0024          @ 0238C124
    .word    0xE3A01C81          @ 0238C128
    .word    0xE1C210B0          @ 0238C12C
    .word    0xE3A01006          @ 0238C130
    .word    0xE1C010B0          @ 0238C134
    .word    0xE2401002          @ 0238C138
    .word    0xE1D100B0          @ 0238C13C
    .word    0xE3100080          @ 0238C140
    .word    0x1AFFFFFC          @ 0238C144
    .word    0xE12FFF1E          @ 0238C148
    .word    0x040001C0          @ 0238C14C | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C150 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C154  [arm]  addr=0x0238C154 size=0x64  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
spi_0238C154:
    .arm
    ldr      r1, [pc, #0x18]          @ 0238C154 18109fe5 | HW: SPI bus (touch/firmware/power)
    and      r0, r0, #0xff            @ 0238C158 ff0000e2
    strh     r0, [r1]                 @ 0238C15C b000c1e1 | HW: SPI bus (touch/firmware/power)
    sub      r1, r1, #2               @ 0238C160 021041e2
loc_0238C164:
    ldrh     r0, [r1]                 @ 0238C164 b000d1e1
    tst      r0, #0x80                @ 0238C168 800010e3
    bne      loc_0238C164             @ 0238C16C fcffff1a
    bx       lr                       @ 0238C170 1eff2fe1
    .word    0x040001C2          @ 0238C174 | HW: SPI bus (touch/firmware/power)
    .word    0xE59F2030          @ 0238C178
    .word    0xE1D200B0          @ 0238C17C
    .word    0xE3100080          @ 0238C180
    .word    0x1AFFFFFC          @ 0238C184
    .word    0xE59F0024          @ 0238C188
    .word    0xE3A01C81          @ 0238C18C
    .word    0xE1C210B0          @ 0238C190
    .word    0xE3A01004          @ 0238C194
    .word    0xE1C010B0          @ 0238C198
    .word    0xE2401002          @ 0238C19C
    .word    0xE1D100B0          @ 0238C1A0
    .word    0xE3100080          @ 0238C1A4
    .word    0x1AFFFFFC          @ 0238C1A8
    .word    0xE12FFF1E          @ 0238C1AC
    .word    0x040001C0          @ 0238C1B0 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C1B4 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C1B8  [arm]  addr=0x0238C1B8 size=0x68  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
spi_0238C1B8:
    .arm
    ldr      r3, [pc, #0x58]          @ 0238C1B8 58309fe5 | HW: SPI bus (touch/firmware/power)
    ldr      r2, [pc, #0x58]          @ 0238C1BC 58209fe5 | HW: SPI bus (touch/firmware/power)
loc_0238C1C0:
    ldrh     r1, [r2]                 @ 0238C1C0 b010d2e1 | HW: SPI bus (touch/firmware/power)
    tst      r1, #0x80                @ 0238C1C4 800011e3
    bne      loc_0238C1C0             @ 0238C1C8 fcffff1a
    mov      r1, #0x8900              @ 0238C1CC 891ca0e3
    strh     r1, [r2]                 @ 0238C1D0 b010c2e1 | HW: SPI bus (touch/firmware/power)
    mov      r1, #5                   @ 0238C1D4 0510a0e3
    strh     r1, [r3]                 @ 0238C1D8 b010c3e1 | HW: SPI bus (touch/firmware/power)
    sub      r2, r3, #2               @ 0238C1DC 022043e2
loc_0238C1E0:
    ldrh     r1, [r2]                 @ 0238C1E0 b010d2e1
    tst      r1, #0x80                @ 0238C1E4 800011e3
    bne      loc_0238C1E0             @ 0238C1E8 fcffff1a
    mov      r1, #0x8100              @ 0238C1EC 811ca0e3
    strh     r1, [r2]                 @ 0238C1F0 b010c2e1
    mov      r1, #0                   @ 0238C1F4 0010a0e3
    strh     r1, [r3]                 @ 0238C1F8 b010c3e1 | HW: SPI bus (touch/firmware/power)
    sub      r2, r3, #2               @ 0238C1FC 022043e2
loc_0238C200:
    ldrh     r1, [r2]                 @ 0238C200 b010d2e1
    tst      r1, #0x80                @ 0238C204 800011e3
    bne      loc_0238C200             @ 0238C208 fcffff1a
    ldrh     r1, [r3]                 @ 0238C20C b010d3e1 | HW: SPI bus (touch/firmware/power)
    strb     r1, [r0]                 @ 0238C210 0010c0e5
    bx       lr                       @ 0238C214 1eff2fe1
    .word    0x040001C2          @ 0238C218 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C0          @ 0238C21C | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ firmware_read  [arm]  addr=0x0238C220 size=0x64  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Contains a loop
@   - Calls: thunk_0238C2FC
@   - Called from 2 known site(s)
@ ======================================================================
firmware_read:
    .arm
    push     {r2, r3, r4, r5, r6, lr} @ 0238C220 7c402de9
    ldr      r4, [pc, #0xd8]          @ 0238C224 d8409fe5 | HW: SPI bus (touch/firmware/power)
    mov      r6, r2                   @ 0238C228 0260a0e1
    cmp      r1, #1                   @ 0238C22C 010051e3
    mov      r2, #0                   @ 0238C230 0020a0e3
    blo      thunk_0238C2FC           @ 0238C234 3000003a
    and      r5, r0, #0xff0000        @ 0238C238 ff5800e2
    and      r3, r0, #0xff00          @ 0238C23C ff3c00e2
    lsr      r5, r5, #0x10            @ 0238C240 2558a0e1
    lsr      r3, r3, #8               @ 0238C244 2334a0e1
    and      r0, r0, #0xff            @ 0238C248 ff0000e2
    strh     r5, [sp]                 @ 0238C24C b050cde1
    strh     r3, [sp, #2]             @ 0238C250 b230cde1
    strh     r0, [sp, #4]             @ 0238C254 b400cde1
loc_0238C258:
    ldrh     r0, [r4]                 @ 0238C258 b000d4e1 | HW: SPI bus (touch/firmware/power)
    tst      r0, #0x80                @ 0238C25C 800010e3
    bne      loc_0238C258             @ 0238C260 fcffff1a
    ldr      ip, [pc, #0x9c]          @ 0238C264 9cc09fe5 | HW: SPI bus (touch/firmware/power)
    mov      r0, #0x8900              @ 0238C268 890ca0e3
    strh     r0, [r4]                 @ 0238C26C b000c4e1 | HW: SPI bus (touch/firmware/power)
    mov      r0, #3                   @ 0238C270 0300a0e3
    strh     r0, [ip]                 @ 0238C274 b000cce1 | HW: SPI bus (touch/firmware/power)
    mov      lr, #0                   @ 0238C278 00e0a0e3
    add      r3, sp, #0               @ 0238C27C 00308de2
    sub      r5, ip, #2               @ 0238C280 02504ce2

@ ======================================================================
@ spi_0238C284  [arm]  addr=0x0238C284 size=0x40  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C284
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C284:
    .arm
    ldrh     r0, [r5]                 @ 0238C284 b000d5e1
    tst      r0, #0x80                @ 0238C288 800010e3
    bne      spi_0238C284             @ 0238C28C fcffff1a
    lsl      r0, lr, #1               @ 0238C290 8e00a0e1
    ldrh     r0, [r3, r0]             @ 0238C294 b00093e1
    add      lr, lr, #1               @ 0238C298 01e08ee2
    and      r0, r0, #0xff            @ 0238C29C ff0000e2
    strh     r0, [ip]                 @ 0238C2A0 b000cce1
    cmp      lr, #3                   @ 0238C2A4 03005ee3
    blt      spi_0238C284             @ 0238C2A8 f5ffffba
loc_0238C2AC:
    ldrh     r0, [r4]                 @ 0238C2AC b000d4e1
    tst      r0, #0x80                @ 0238C2B0 800010e3
    bne      loc_0238C2AC             @ 0238C2B4 fcffff1a
    mov      r5, #0                   @ 0238C2B8 0050a0e3
    sub      r0, r1, #1               @ 0238C2BC 010041e2
    b        loc_0238C2E0             @ 0238C2C0 060000ea

@ ======================================================================
@ spi_0238C2C4  [arm]  addr=0x0238C2C4 size=0x38  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C2C4, spi_0238C30C
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C2C4:
    .arm
    strh     r2, [r4, #2]             @ 0238C2C4 b220c4e1
loc_0238C2C8:
    ldrh     r1, [r4]                 @ 0238C2C8 b010d4e1
    tst      r1, #0x80                @ 0238C2CC 800011e3
    bne      loc_0238C2C8             @ 0238C2D0 fcffff1a
    ldrh     r1, [r4, #2]             @ 0238C2D4 b210d4e1
    strb     r1, [r6, r5]             @ 0238C2D8 0510c6e7
    add      r5, r5, #1               @ 0238C2DC 015085e2
loc_0238C2E0:
    cmp      r5, r0                   @ 0238C2E0 000055e1
    blo      spi_0238C2C4             @ 0238C2E4 f6ffff3a
    mov      r0, #0x8100              @ 0238C2E8 810ca0e3
    strh     r0, [r4]                 @ 0238C2EC b000c4e1
    bl       spi_0238C30C             @ 0238C2F0 050000eb
    ldrh     r0, [r4, #2]             @ 0238C2F4 b200d4e1
    strb     r0, [r6, r5]             @ 0238C2F8 0500c6e7

@ ======================================================================
@ thunk_0238C2FC  [arm]  addr=0x0238C2FC size=0x10  category=spi (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238C2FC:
    .arm
    pop      {r2, r3, r4, r5, r6, lr} @ 0238C2FC 7c40bde8
    bx       lr                       @ 0238C300 1eff2fe1
    .word    0x040001C0          @ 0238C304 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C308 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C30C  [arm]  addr=0x0238C30C size=0x24  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C30C:
    .arm
    ldr      r0, [pc, #0x18]          @ 0238C30C 18009fe5 | HW: SPI bus (touch/firmware/power)
    mov      r1, #0                   @ 0238C310 0010a0e3
    strh     r1, [r0]                 @ 0238C314 b010c0e1 | HW: SPI bus (touch/firmware/power)
    sub      r1, r0, #2               @ 0238C318 021040e2
loc_0238C31C:
    ldrh     r0, [r1]                 @ 0238C31C b000d1e1
    tst      r0, #0x80                @ 0238C320 800010e3
    bne      loc_0238C31C             @ 0238C324 fcffff1a
    bx       lr                       @ 0238C328 1eff2fe1
    .word    0x040001C2          @ 0238C32C | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C330  [arm]  addr=0x0238C330 size=0x104  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C330:
    .arm
    push     {r2, r3, r4, r5, r6, lr} @ 0238C330 7c402de9
    ldr      r4, [pc, #0xf0]          @ 0238C334 f0409fe5 | HW: SPI bus (touch/firmware/power)
    .thumb
loc_0238C338:
    str      r2, [r0]                 @ 0238C338 0260
    b        loc_0238C67E             @ 0238C33A a0e1
    .word    0xE3510001          @ 0238C33C
    .word    0xE3A03000          @ 0238C340
    .word    0x3A000036          @ 0238C344
    .word    0xE20058FF          @ 0238C348
    .word    0xE2002CFF          @ 0238C34C
    .word    0xE1A05825          @ 0238C350
    .word    0xE1A02422          @ 0238C354
    .word    0xE20000FF          @ 0238C358
    .word    0xE1CD50B0          @ 0238C35C
    .word    0xE1CD20B2          @ 0238C360
    .word    0xE1CD00B4          @ 0238C364
    .word    0xE1D400B0          @ 0238C368
    .word    0xE3100080          @ 0238C36C
    .word    0x1AFFFFFC          @ 0238C370
    .word    0xE59FC0B4          @ 0238C374
    .word    0xE3A00C89          @ 0238C378
    .word    0xE1C400B0          @ 0238C37C
    .word    0xE3A0000B          @ 0238C380
    .word    0xE1CC00B0          @ 0238C384
    .word    0xE3A0E000          @ 0238C388
    .word    0xE28D2000          @ 0238C38C
    .word    0xE24C5002          @ 0238C390
    .word    0xE1D500B0          @ 0238C394
    .word    0xE3100080          @ 0238C398
    .word    0x1AFFFFFC          @ 0238C39C
    .word    0xE1A0008E          @ 0238C3A0
    .word    0xE19200B0          @ 0238C3A4
    .word    0xE28EE001          @ 0238C3A8
    .word    0xE20000FF          @ 0238C3AC
    .word    0xE1CC00B0          @ 0238C3B0
    .word    0xE35E0003          @ 0238C3B4
    .word    0xBAFFFFF5          @ 0238C3B8
    .word    0xE1D400B0          @ 0238C3BC
    .word    0xE3100080          @ 0238C3C0
    .word    0x1AFFFFFC          @ 0238C3C4
    .word    0xE59F0060          @ 0238C3C8
    .word    0xE1C030B0          @ 0238C3CC
    .word    0xE2402002          @ 0238C3D0
    .word    0xE1D200B0          @ 0238C3D4
    .word    0xE3100080          @ 0238C3D8
    .word    0x1AFFFFFC          @ 0238C3DC
    .word    0xE3A05000          @ 0238C3E0
    .word    0xE2410001          @ 0238C3E4
    .word    0xEA000006          @ 0238C3E8
    .word    0xE1C430B2          @ 0238C3EC
    .word    0xE1D410B0          @ 0238C3F0
    .word    0xE3110080          @ 0238C3F4
    .word    0x1AFFFFFC          @ 0238C3F8
    .word    0xE1D410B2          @ 0238C3FC
    .word    0xE7C61005          @ 0238C400
    .word    0xE2855001          @ 0238C404
    .word    0xE1550000          @ 0238C408
    .word    0x3AFFFFF6          @ 0238C40C
    .word    0xE3A00C81          @ 0238C410
    .word    0xE1C400B0          @ 0238C414
    .word    0xEBFFFFBB          @ 0238C418
    .word    0xE1D400B2          @ 0238C41C
    .word    0xE7C60005          @ 0238C420
    .word    0xE8BD407C          @ 0238C424
    .word    0xE12FFF1E          @ 0238C428
    .word    0x040001C0          @ 0238C42C | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C430 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C434  [arm]  addr=0x0238C434 size=0x7C  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Contains a loop
@   - Calls: thunk_0238C520
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C434:
    .arm
    push     {r1, r2, r3, r4, r5, lr} @ 0238C434 3e402de9
    ldr      r3, [pc, #0xe8]          @ 0238C438 e8309fe5 | HW: SPI bus (touch/firmware/power)
    cmp      r1, #1                   @ 0238C43C 010051e3
    blo      thunk_0238C520           @ 0238C440 3600003a
    add      r4, r0, r1               @ 0238C444 014080e0
    sub      r4, r4, #1               @ 0238C448 014044e2
    lsr      r4, r4, #8               @ 0238C44C 2444a0e1
    cmp      r4, r0, lsr #8           @ 0238C450 200454e1
    andhi    r1, r0, #0xff            @ 0238C454 ff100082
    and      ip, r0, #0xff0000        @ 0238C458 ffc800e2
    and      r4, r0, #0xff00          @ 0238C45C ff4c00e2
    rsbhi    r1, r1, #0x100           @ 0238C460 011c6182
    lsr      ip, ip, #0x10            @ 0238C464 2cc8a0e1
    lsr      r4, r4, #8               @ 0238C468 2444a0e1
    and      r0, r0, #0xff            @ 0238C46C ff0000e2
    lslhi    r1, r1, #0x10            @ 0238C470 0118a081
    strh     ip, [sp]                 @ 0238C474 b0c0cde1
    strh     r4, [sp, #2]             @ 0238C478 b240cde1
    strh     r0, [sp, #4]             @ 0238C47C b400cde1
    lsrhi    r1, r1, #0x10            @ 0238C480 2118a081
loc_0238C484:
    ldrh     r0, [r3]                 @ 0238C484 b000d3e1 | HW: SPI bus (touch/firmware/power)
    tst      r0, #0x80                @ 0238C488 800010e3
    bne      loc_0238C484             @ 0238C48C fcffff1a
    ldr      r4, [pc, #0x94]          @ 0238C490 94409fe5 | HW: SPI bus (touch/firmware/power)
    mov      r0, #0x8900              @ 0238C494 890ca0e3
    strh     r0, [r3]                 @ 0238C498 b000c3e1 | HW: SPI bus (touch/firmware/power)
    mov      r0, #0xa                 @ 0238C49C 0a00a0e3
    strh     r0, [r4]                 @ 0238C4A0 b000c4e1 | HW: SPI bus (touch/firmware/power)
    mov      r5, #0                   @ 0238C4A4 0050a0e3
    add      ip, sp, #0               @ 0238C4A8 00c08de2
    sub      lr, r4, #2               @ 0238C4AC 02e044e2

@ ======================================================================
@ spi_0238C4B0  [arm]  addr=0x0238C4B0 size=0x34  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C4B0
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C4B0:
    .arm
    ldrh     r0, [lr]                 @ 0238C4B0 b000dee1
    tst      r0, #0x80                @ 0238C4B4 800010e3
    bne      spi_0238C4B0             @ 0238C4B8 fcffff1a
    lsl      r0, r5, #1               @ 0238C4BC 8500a0e1
    ldrh     r0, [ip, r0]             @ 0238C4C0 b0009ce1
    add      r5, r5, #1               @ 0238C4C4 015085e2
    and      r0, r0, #0xff            @ 0238C4C8 ff0000e2
    strh     r0, [r4]                 @ 0238C4CC b000c4e1
    cmp      r5, #3                   @ 0238C4D0 030055e3
    blt      spi_0238C4B0             @ 0238C4D4 f5ffffba
    sub      r1, r1, #1               @ 0238C4D8 011041e2
    mov      r4, #0                   @ 0238C4DC 0040a0e3
    b        loc_0238C4FC             @ 0238C4E0 050000ea

@ ======================================================================
@ spi_0238C4E4  [arm]  addr=0x0238C4E4 size=0x3C  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C4E4, spi_0238C154
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C4E4:
    .arm
    ldrh     r0, [r3]                 @ 0238C4E4 b000d3e1
    tst      r0, #0x80                @ 0238C4E8 800010e3
    bne      spi_0238C4E4             @ 0238C4EC fcffff1a
    ldrb     r0, [r2, r4]             @ 0238C4F0 0400d2e7
    add      r4, r4, #1               @ 0238C4F4 014084e2
    strh     r0, [r3, #2]             @ 0238C4F8 b200c3e1
loc_0238C4FC:
    cmp      r4, r1                   @ 0238C4FC 010054e1
    blt      spi_0238C4E4             @ 0238C500 f7ffffba
loc_0238C504:
    ldrh     r0, [r3]                 @ 0238C504 b000d3e1
    tst      r0, #0x80                @ 0238C508 800010e3
    bne      loc_0238C504             @ 0238C50C fcffff1a
    ldrb     r0, [r2, r4]             @ 0238C510 0400d2e7
    mov      r1, #0x8100              @ 0238C514 811ca0e3
    strh     r1, [r3]                 @ 0238C518 b010c3e1
    bl       spi_0238C154             @ 0238C51C 0cffffeb

@ ======================================================================
@ thunk_0238C520  [arm]  addr=0x0238C520 size=0x10  category=spi (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238C520:
    .arm
    pop      {r1, r2, r3, r4, r5, lr} @ 0238C520 3e40bde8
    bx       lr                       @ 0238C524 1eff2fe1
    .word    0x040001C0          @ 0238C528 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C52C | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C530  [arm]  addr=0x0238C530 size=0x7C  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Contains a loop
@   - Calls: thunk_0238C61C
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C530:
    .arm
    push     {r1, r2, r3, r4, r5, lr} @ 0238C530 3e402de9
    ldr      r3, [pc, #0xe8]          @ 0238C534 e8309fe5 | HW: SPI bus (touch/firmware/power)
    cmp      r1, #1                   @ 0238C538 010051e3
    blo      thunk_0238C61C           @ 0238C53C 3600003a
    add      r4, r0, r1               @ 0238C540 014080e0
    sub      r4, r4, #1               @ 0238C544 014044e2
    lsr      r4, r4, #8               @ 0238C548 2444a0e1
    cmp      r4, r0, lsr #8           @ 0238C54C 200454e1
    andhi    r1, r0, #0xff            @ 0238C550 ff100082
    and      ip, r0, #0xff0000        @ 0238C554 ffc800e2
    and      r4, r0, #0xff00          @ 0238C558 ff4c00e2
    rsbhi    r1, r1, #0x100           @ 0238C55C 011c6182
    lsr      ip, ip, #0x10            @ 0238C560 2cc8a0e1
    lsr      r4, r4, #8               @ 0238C564 2444a0e1
    and      r0, r0, #0xff            @ 0238C568 ff0000e2
    lslhi    r1, r1, #0x10            @ 0238C56C 0118a081
    strh     ip, [sp]                 @ 0238C570 b0c0cde1
    strh     r4, [sp, #2]             @ 0238C574 b240cde1
    strh     r0, [sp, #4]             @ 0238C578 b400cde1
    lsrhi    r1, r1, #0x10            @ 0238C57C 2118a081
loc_0238C580:
    ldrh     r0, [r3]                 @ 0238C580 b000d3e1 | HW: SPI bus (touch/firmware/power)
    tst      r0, #0x80                @ 0238C584 800010e3
    bne      loc_0238C580             @ 0238C588 fcffff1a
    ldr      r4, [pc, #0x94]          @ 0238C58C 94409fe5 | HW: SPI bus (touch/firmware/power)
    mov      r0, #0x8900              @ 0238C590 890ca0e3
    strh     r0, [r3]                 @ 0238C594 b000c3e1 | HW: SPI bus (touch/firmware/power)
    mov      r0, #2                   @ 0238C598 0200a0e3
    strh     r0, [r4]                 @ 0238C59C b000c4e1 | HW: SPI bus (touch/firmware/power)
    mov      r5, #0                   @ 0238C5A0 0050a0e3
    add      ip, sp, #0               @ 0238C5A4 00c08de2
    sub      lr, r4, #2               @ 0238C5A8 02e044e2

@ ======================================================================
@ spi_0238C5AC  [arm]  addr=0x0238C5AC size=0x34  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C5AC
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C5AC:
    .arm
    ldrh     r0, [lr]                 @ 0238C5AC b000dee1
    tst      r0, #0x80                @ 0238C5B0 800010e3
    bne      spi_0238C5AC             @ 0238C5B4 fcffff1a
    lsl      r0, r5, #1               @ 0238C5B8 8500a0e1
    ldrh     r0, [ip, r0]             @ 0238C5BC b0009ce1
    add      r5, r5, #1               @ 0238C5C0 015085e2
    and      r0, r0, #0xff            @ 0238C5C4 ff0000e2
    strh     r0, [r4]                 @ 0238C5C8 b000c4e1
    cmp      r5, #3                   @ 0238C5CC 030055e3
    blt      spi_0238C5AC             @ 0238C5D0 f5ffffba
    sub      r1, r1, #1               @ 0238C5D4 011041e2
    mov      r4, #0                   @ 0238C5D8 0040a0e3
    b        loc_0238C5F8             @ 0238C5DC 050000ea

@ ======================================================================
@ spi_0238C5E0  [arm]  addr=0x0238C5E0 size=0x3C  category=spi (inferred)
@   - Contains a loop
@   - Calls: spi_0238C5E0, spi_0238C154
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C5E0:
    .arm
    ldrh     r0, [r3]                 @ 0238C5E0 b000d3e1
    tst      r0, #0x80                @ 0238C5E4 800010e3
    bne      spi_0238C5E0             @ 0238C5E8 fcffff1a
    ldrb     r0, [r2, r4]             @ 0238C5EC 0400d2e7
    add      r4, r4, #1               @ 0238C5F0 014084e2
    strh     r0, [r3, #2]             @ 0238C5F4 b200c3e1
loc_0238C5F8:
    cmp      r4, r1                   @ 0238C5F8 010054e1
    blt      spi_0238C5E0             @ 0238C5FC f7ffffba
loc_0238C600:
    ldrh     r0, [r3]                 @ 0238C600 b000d3e1
    tst      r0, #0x80                @ 0238C604 800010e3
    bne      loc_0238C600             @ 0238C608 fcffff1a
    ldrb     r0, [r2, r4]             @ 0238C60C 0400d2e7
    mov      r1, #0x8100              @ 0238C610 811ca0e3
    strh     r1, [r3]                 @ 0238C614 b010c3e1
    bl       spi_0238C154             @ 0238C618 cdfeffeb

@ ======================================================================
@ thunk_0238C61C  [arm]  addr=0x0238C61C size=0x10  category=spi (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0238C61C:
    .arm
    pop      {r1, r2, r3, r4, r5, lr} @ 0238C61C 3e40bde8
    bx       lr                       @ 0238C620 1eff2fe1
    .word    0x040001C0          @ 0238C624 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C628 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C62C  [arm]  addr=0x0238C62C size=0x84  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Contains a loop
@   - Calls: spi_0238C154
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C62C:
    .arm
    push     {r4, r5, r6, lr}         @ 0238C62C 70402de9
    and      r1, r0, #0xff0000        @ 0238C630 ff1800e2
    lsr      r1, r1, #0x10            @ 0238C634 2118a0e1
    and      r2, r0, #0xff00          @ 0238C638 ff2c00e2
    lsl      r2, r2, #8               @ 0238C63C 0224a0e1
    ldr      r3, [pc, #0x60]          @ 0238C640 60309fe5 | HW: SPI bus (touch/firmware/power)
    lsl      r1, r1, #0x10            @ 0238C644 0118a0e1
    and      r5, r0, #0xff            @ 0238C648 ff5000e2
    lsr      r0, r1, #0x10            @ 0238C64C 2108a0e1
    lsr      r4, r2, #0x10            @ 0238C650 2248a0e1
loc_0238C654:
    ldrh     r1, [r3]                 @ 0238C654 b010d3e1 | HW: SPI bus (touch/firmware/power)
    tst      r1, #0x80                @ 0238C658 800011e3
    bne      loc_0238C654             @ 0238C65C fcffff1a
    ldr      r1, [pc, #0x44]          @ 0238C660 44109fe5 | HW: SPI bus (touch/firmware/power)
    mov      r2, #0x8900              @ 0238C664 892ca0e3
    strh     r2, [r3]                 @ 0238C668 b020c3e1 | HW: SPI bus (touch/firmware/power)
    mov      r2, #0xdb                @ 0238C66C db20a0e3
    strh     r2, [r1]                 @ 0238C670 b020c1e1 | HW: SPI bus (touch/firmware/power)
    sub      r6, r1, #2               @ 0238C674 026041e2
loc_0238C678:
    ldrh     r1, [r6]                 @ 0238C678 b010d6e1
    tst      r1, #0x80                @ 0238C67C 800011e3
    bne      loc_0238C678             @ 0238C680 fcffff1a
    bl       spi_0238C154             @ 0238C684 b2feffeb
    mov      r0, r4                   @ 0238C688 0400a0e1
    bl       spi_0238C154             @ 0238C68C b0feffeb
    mov      r1, #0x8100              @ 0238C690 811ca0e3
    mov      r0, r5                   @ 0238C694 0500a0e1
    strh     r1, [r6]                 @ 0238C698 b010c6e1
    bl       spi_0238C154             @ 0238C69C acfeffeb
    pop      {r4, r5, r6, lr}         @ 0238C6A0 7040bde8
    bx       lr                       @ 0238C6A4 1eff2fe1
    .word    0x040001C0          @ 0238C6A8 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C6AC | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ spi_0238C6B0  [arm]  addr=0x0238C6B0 size=0x20C  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Contains a loop
@   - Calls: spi_0238C154
@   - Called from 0 known site(s)
@ ======================================================================
spi_0238C6B0:
    .arm
    push     {r4, r5, r6, lr}         @ 0238C6B0 70402de9
    and      r1, r0, #0xff0000        @ 0238C6B4 ff1800e2
    lsr      r1, r1, #0x10            @ 0238C6B8 2118a0e1
    and      r2, r0, #0xff00          @ 0238C6BC ff2c00e2
    lsl      r2, r2, #8               @ 0238C6C0 0224a0e1
    ldr      r3, [pc, #0x60]          @ 0238C6C4 60309fe5 | HW: SPI bus (touch/firmware/power)
    lsl      r1, r1, #0x10            @ 0238C6C8 0118a0e1
    and      r5, r0, #0xff            @ 0238C6CC ff5000e2
    lsr      r0, r1, #0x10            @ 0238C6D0 2108a0e1
    lsr      r4, r2, #0x10            @ 0238C6D4 2248a0e1
loc_0238C6D8:
    ldrh     r1, [r3]                 @ 0238C6D8 b010d3e1 | HW: SPI bus (touch/firmware/power)
    tst      r1, #0x80                @ 0238C6DC 800011e3
    bne      loc_0238C6D8             @ 0238C6E0 fcffff1a
    ldr      r1, [pc, #0x44]          @ 0238C6E4 44109fe5 | HW: SPI bus (touch/firmware/power)
    mov      r2, #0x8900              @ 0238C6E8 892ca0e3
    strh     r2, [r3]                 @ 0238C6EC b020c3e1 | HW: SPI bus (touch/firmware/power)
    mov      r2, #0xd8                @ 0238C6F0 d820a0e3
    strh     r2, [r1]                 @ 0238C6F4 b020c1e1 | HW: SPI bus (touch/firmware/power)
    sub      r6, r1, #2               @ 0238C6F8 026041e2
loc_0238C6FC:
    ldrh     r1, [r6]                 @ 0238C6FC b010d6e1
    tst      r1, #0x80                @ 0238C700 800011e3
    bne      loc_0238C6FC             @ 0238C704 fcffff1a
    bl       spi_0238C154             @ 0238C708 91feffeb
    mov      r0, r4                   @ 0238C70C 0400a0e1
    bl       spi_0238C154             @ 0238C710 8ffeffeb
    mov      r1, #0x8100              @ 0238C714 811ca0e3
    mov      r0, r5                   @ 0238C718 0500a0e1
    strh     r1, [r6]                 @ 0238C71C b010c6e1
    bl       spi_0238C154             @ 0238C720 8bfeffeb
    pop      {r4, r5, r6, lr}         @ 0238C724 7040bde8
    bx       lr                       @ 0238C728 1eff2fe1
    .word    0x040001C0          @ 0238C72C | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C730 | HW: SPI bus (touch/firmware/power)
    .word    0xE59F2030          @ 0238C734
    .word    0xE1D200B0          @ 0238C738
    .word    0xE3100080          @ 0238C73C
    .word    0x1AFFFFFC          @ 0238C740
    .word    0xE59F0024          @ 0238C744
    .word    0xE3A01C81          @ 0238C748
    .word    0xE1C210B0          @ 0238C74C
    .word    0xE3A010B9          @ 0238C750
    .word    0xE1C010B0          @ 0238C754
    .word    0xE2401002          @ 0238C758
    .word    0xE1D100B0          @ 0238C75C
    .word    0xE3100080          @ 0238C760
    .word    0x1AFFFFFC          @ 0238C764
    .word    0xE12FFF1E          @ 0238C768
    .word    0x040001C0          @ 0238C76C | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C770 | HW: SPI bus (touch/firmware/power)
    .word    0xE59F2030          @ 0238C774
    .word    0xE1D200B0          @ 0238C778
    .word    0xE3100080          @ 0238C77C
    .word    0x1AFFFFFC          @ 0238C780
    .word    0xE59F0024          @ 0238C784
    .word    0xE3A01C81          @ 0238C788
    .word    0xE1C210B0          @ 0238C78C
    .word    0xE3A010AB          @ 0238C790
    .word    0xE1C010B0          @ 0238C794
    .word    0xE2401002          @ 0238C798
    .word    0xE1D100B0          @ 0238C79C
    .word    0xE3100080          @ 0238C7A0
    .word    0x1AFFFFFC          @ 0238C7A4
    .word    0xE12FFF1E          @ 0238C7A8
    .word    0x040001C0          @ 0238C7AC | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C7B0 | HW: SPI bus (touch/firmware/power)
    .word    0xE59F2030          @ 0238C7B4
    .word    0xE1D200B0          @ 0238C7B8
    .word    0xE3100080          @ 0238C7BC
    .word    0x1AFFFFFC          @ 0238C7C0
    .word    0xE59F0024          @ 0238C7C4
    .word    0xE3A01C81          @ 0238C7C8
    .word    0xE1C210B0          @ 0238C7CC
    .word    0xE3A010C7          @ 0238C7D0
    .word    0xE1C010B0          @ 0238C7D4
    .word    0xE2401002          @ 0238C7D8
    .word    0xE1D100B0          @ 0238C7DC
    .word    0xE3100080          @ 0238C7E0
    .word    0x1AFFFFFC          @ 0238C7E4
    .word    0xE12FFF1E          @ 0238C7E8
    .word    0x040001C0          @ 0238C7EC | HW: SPI bus (touch/firmware/power)
    .thumb
loc_0238C7F0:
    lsls     r2, r0, #7               @ 0238C7F0 c201
    lsls     r0, r0, #0x10            @ 0238C7F2 0004
    stm      r0!, {r3, r4, r5, r6}    @ 0238C7F4 78c0
    b        loc_0238C338             @ 0238C7F6 9fe5
    .word    0xE59F2078          @ 0238C7F8
    .word    0xE1D210B0          @ 0238C7FC
    .word    0xE3110080          @ 0238C800
    .word    0x1AFFFFFC          @ 0238C804
    .word    0xE3A01C89          @ 0238C808
    .word    0xE1C210B0          @ 0238C80C
    .word    0xE3A0109F          @ 0238C810
    .word    0xE1CC10B0          @ 0238C814
    .word    0xE24C2002          @ 0238C818
    .word    0xE1D210B0          @ 0238C81C
    .word    0xE3110080          @ 0238C820
    .word    0x1AFFFFFC          @ 0238C824
    .word    0xE3A01000          @ 0238C828
    .word    0xE1CC10B0          @ 0238C82C
    .word    0xE24C3002          @ 0238C830
    .word    0xE1D310B0          @ 0238C834
    .word    0xE3110080          @ 0238C838
    .word    0x1AFFFFFC          @ 0238C83C
    .word    0xE1DC20B0          @ 0238C840
    .word    0xE3A01C81          @ 0238C844
    .word    0xE5C02000          @ 0238C848
    .word    0xE1C310B0          @ 0238C84C
    .word    0xE3A01000          @ 0238C850
    .word    0xE1CC10B0          @ 0238C854
    .word    0xE24C2002          @ 0238C858
    .word    0xE1D210B0          @ 0238C85C
    .word    0xE3110080          @ 0238C860
    .word    0x1AFFFFFC          @ 0238C864
    .word    0xE1DC10B0          @ 0238C868
    .word    0xE5C01001          @ 0238C86C
    .word    0xE12FFF1E          @ 0238C870
    .word    0x040001C2          @ 0238C874 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C0          @ 0238C878 | HW: SPI bus (touch/firmware/power)
    .word    0xE59F2030          @ 0238C87C
    .word    0xE1D200B0          @ 0238C880
    .word    0xE3100080          @ 0238C884
    .word    0x1AFFFFFC          @ 0238C888
    .word    0xE59F0024          @ 0238C88C
    .word    0xE3A01C81          @ 0238C890
    .word    0xE1C210B0          @ 0238C894
    .word    0xE3A010FF          @ 0238C898
    .word    0xE1C010B0          @ 0238C89C
    .word    0xE2401002          @ 0238C8A0
    .word    0xE1D100B0          @ 0238C8A4
    .word    0xE3100080          @ 0238C8A8
    .word    0x1AFFFFFC          @ 0238C8AC
    .word    0xE12FFF1E          @ 0238C8B0
    .word    0x040001C0          @ 0238C8B4 | HW: SPI bus (touch/firmware/power)
    .word    0x040001C2          @ 0238C8B8 | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ sub_0238C8BC  [arm]  addr=0x0238C8BC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238C8BC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0238C8BC f0412de9
    ldr      r0, [pc, #0xb8]          @ 0238C8C0 b8009fe5
    mov      r3, #0                   @ 0238C8C4 0030a0e3
    str      r3, [r0, #0x20]          @ 0238C8C8 203080e5
    mov      r1, #0x14                @ 0238C8CC 1410a0e3
    str      r1, [r0, #0x24]          @ 0238C8D0 241080e5
    str      r1, [r0, #0x28]          @ 0238C8D4 281080e5
    mov      r2, r3                   @ 0238C8D8 0320a0e1

@ ======================================================================
@ irq_0238C8DC  [arm]  addr=0x0238C8DC size=0x34  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_0238C8DC, thunk_0238629C, irq_02386258
@   - Called from 1 known site(s)
@ ======================================================================
irq_0238C8DC:
    .arm
    lsl      r1, r3, #1               @ 0238C8DC 8310a0e1
    add      r3, r3, #1               @ 0238C8E0 013083e2
    strh     r2, [r0, r1]             @ 0238C8E4 b12080e1
    cmp      r3, #0x10                @ 0238C8E8 100053e3
    blt      irq_0238C8DC             @ 0238C8EC faffffba
    bl       thunk_0238629C           @ 0238C8F0 69e6ffeb
    cmp      r0, #0                   @ 0238C8F4 000050e3
    bne      loc_0238C900             @ 0238C8F8 0000001a
    bl       irq_02386258             @ 0238C8FC 55e6ffeb
loc_0238C900:
    ldr      r7, [pc, #0x7c]          @ 0238C900 7c709fe5
    ldr      r5, [pc, #0x7c]          @ 0238C904 7c509fe5
    mov      r8, #0                   @ 0238C908 0080a0e3
    mov      r4, #0x28                @ 0238C90C 2840a0e3

@ ======================================================================
@ spi_0238C910  [arm]  addr=0x0238C910 size=0x8C  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02386380, sub_02386510, spi_0238C910, spi_0238C99C
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C910:
    .arm
    mul      r6, r8, r4               @ 0238C910 980406e0
    add      r0, r7, r6               @ 0238C914 060087e0
    bl       sub_02386380             @ 0238C918 98e6ffeb
    mov      r1, r5                   @ 0238C91C 0510a0e1
    add      r0, r7, r6               @ 0238C920 060087e0
    bl       sub_02386510             @ 0238C924 f9e6ffeb
    add      r8, r8, #1               @ 0238C928 018088e2
    cmp      r8, #4                   @ 0238C92C 040058e3
    blt      spi_0238C910             @ 0238C930 f6ffffba
    ldr      r2, [pc, #0x50]          @ 0238C934 50209fe5 | HW: SPI bus (touch/firmware/power)
loc_0238C938:
    ldrh     r0, [r2]                 @ 0238C938 b000d2e1 | HW: SPI bus (touch/firmware/power)
    tst      r0, #0x80                @ 0238C93C 800010e3
    bne      loc_0238C938             @ 0238C940 fcffff1a
    ldr      r1, [pc, #0x44]          @ 0238C944 44109fe5
    ldr      r0, [pc, #0x44]          @ 0238C948 44009fe5 | HW: SPI bus (touch/firmware/power)
    strh     r1, [r2]                 @ 0238C94C b010c2e1 | HW: SPI bus (touch/firmware/power)
    mov      r1, #0x84                @ 0238C950 8410a0e3
    strh     r1, [r0]                 @ 0238C954 b010c0e1 | HW: SPI bus (touch/firmware/power)
    sub      r4, r0, #2               @ 0238C958 024040e2
loc_0238C95C:
    ldrh     r0, [r4]                 @ 0238C95C b000d4e1
    tst      r0, #0x80                @ 0238C960 800010e3
    bne      loc_0238C95C             @ 0238C964 fcffff1a
    bl       spi_0238C99C             @ 0238C968 0b0000eb
    ldr      r0, [pc, #0x24]          @ 0238C96C 24009fe5
    strh     r0, [r4]                 @ 0238C970 b000c4e1
    bl       spi_0238C99C             @ 0238C974 080000eb
    pop      {r4, r5, r6, r7, r8, lr} @ 0238C978 f041bde8
    bx       lr                       @ 0238C97C 1eff2fe1
    .word    0x03809C08          @ 0238C980
    .word    0x03809C34          @ 0238C984
    .word    0x54505641          @ 0238C988
    .word    0x040001C0          @ 0238C98C | HW: SPI bus (touch/firmware/power)
    .word    0x00008A01          @ 0238C990
    .word    0x040001C2          @ 0238C994 | HW: SPI bus (touch/firmware/power)
    .word    0x00008201          @ 0238C998

@ ======================================================================
@ spi_0238C99C  [arm]  addr=0x0238C99C size=0x24  category=spi
@   - Accesses hardware: SPI bus (touch/firmware/power)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
spi_0238C99C:
    .arm
    ldr      r0, [pc, #0x18]          @ 0238C99C 18009fe5 | HW: SPI bus (touch/firmware/power)
    mov      r1, #0                   @ 0238C9A0 0010a0e3
    strh     r1, [r0]                 @ 0238C9A4 b010c0e1 | HW: SPI bus (touch/firmware/power)
    sub      r1, r0, #2               @ 0238C9A8 021040e2
loc_0238C9AC:
    ldrh     r0, [r1]                 @ 0238C9AC b000d1e1
    tst      r0, #0x80                @ 0238C9B0 800010e3
    bne      loc_0238C9AC             @ 0238C9B4 fcffff1a
    bx       lr                       @ 0238C9B8 1eff2fe1
    .word    0x040001C2          @ 0238C9BC | HW: SPI bus (touch/firmware/power)

@ ======================================================================
@ sub_0238C9C0  [arm]  addr=0x0238C9C0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238C9C0:
    .arm
    push     {r2, r3, r4, r5, r6, lr} @ 0238C9C0 7c402de9
    tst      r0, #0x2000000           @ 0238C9C4 020410e3
    mov      r6, #3                   @ 0238C9C8 0360a0e3
    mov      r3, #0                   @ 0238C9CC 0030a0e3
    beq      loc_0238C9F0             @ 0238C9D0 0600000a
    ldr      r1, [pc, #0x17c]         @ 0238C9D4 7c119fe5
    mov      r4, r3                   @ 0238C9D8 0340a0e1

@ ======================================================================
@ sub_0238C9DC  [arm]  addr=0x0238C9DC size=0x184  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238C9DC, sub_0238B004
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238C9DC:
    .arm
    lsl      r2, r4, #1               @ 0238C9DC 8420a0e1
    add      r4, r4, #1               @ 0238C9E0 014084e2
    strh     r3, [r1, r2]             @ 0238C9E4 b23081e1
    cmp      r4, #0x10                @ 0238C9E8 100054e3
    blt      sub_0238C9DC             @ 0238C9EC faffffba
loc_0238C9F0:
    ldr      r4, [pc, #0x160]         @ 0238C9F0 60419fe5
    and      r1, r0, #0xf0000         @ 0238C9F4 0f1800e2
    lsr      r1, r1, #0x10            @ 0238C9F8 2118a0e1
    lsl      r1, r1, #1               @ 0238C9FC 8110a0e1
    strh     r0, [r4, r1]             @ 0238CA00 b10084e1
    tst      r0, #0x1000000           @ 0238CA04 010410e3
    beq      loc_0238CB50             @ 0238CA08 5000000a
    ldrh     r1, [r4]                 @ 0238CA0C b010d4e1
    and      r0, r1, #0xff00          @ 0238CA10 ff0c01e2
    lsl      r0, r0, #8               @ 0238CA14 0004a0e1
    lsr      r5, r0, #0x10            @ 0238CA18 2058a0e1
    cmp      r5, #3                   @ 0238CA1C 030055e3
    bhi      loc_0238CB44             @ 0238CA20 4700008a
    add      r0, pc, r5, lsl #1       @ 0238CA24 85008fe0
    ldrh     r0, [r0, #4]             @ 0238CA28 b400d0e1
    add      pc, pc, r0               @ 0238CA2C 00f08fe0
    .word    0x0050002C          @ 0238CA30
    .word    0x000400CC          @ 0238CA34
    .word    0xE20100FF          @ 0238CA38
    .word    0xE1A00800          @ 0238CA3C
    .word    0xE1B02820          @ 0238CA40
    .word    0xE3A00003          @ 0238CA44
    .word    0x1A000000          @ 0238CA48
    .word    0xEA00001C          @ 0238CA4C
    .word    0xE5842024          @ 0238CA50
    .word    0xE3A01000          @ 0238CA54
    .word    0xE5842028          @ 0238CA58
    .word    0xEA00003A          @ 0238CA5C
    .word    0xE3A00000          @ 0238CA60
    .word    0xE1A01005          @ 0238CA64
    .word    0xE1A02000          @ 0238CA68
    .word    0xEBFFF9B1          @ 0238CA6C
    .word    0xE3500000          @ 0238CA70
    .word    0x1A000035          @ 0238CA74
    .word    0xE1A00005          @ 0238CA78
    .word    0xE3A01004          @ 0238CA7C
    .word    0xEA000031          @ 0238CA80
    .word    0xE5940020          @ 0238CA84
    .word    0xE3500000          @ 0238CA88
    .word    0x0A000000          @ 0238CA8C
    .word    0xEA00001D          @ 0238CA90
    .word    0xE20100FF          @ 0238CA94
    .word    0xE1A00800          @ 0238CA98
    .word    0xE1B03820          @ 0238CA9C
    .word    0x0A000001          @ 0238CAA0
    .word    0xE3530004          @ 0238CAA4
    .word    0x9A000000          @ 0238CAA8
    .word    0xEA000003          @ 0238CAAC
    .word    0xE1D460B2          @ 0238CAB0
    .word    0xE59F00A0          @ 0238CAB4
    .word    0xE1560000          @ 0238CAB8
    .word    0x3A000002          @ 0238CABC
    .word    0xE1A00005          @ 0238CAC0
    .word    0xE3A01002          @ 0238CAC4
    .word    0xEA00001F          @ 0238CAC8
    .word    0xE1A01005          @ 0238CACC
    .word    0xE3A00000          @ 0238CAD0
    .word    0xE3A02002          @ 0238CAD4
    .word    0xE58D6000          @ 0238CAD8
    .word    0xEBFFF995          @ 0238CADC
    .word    0xE3500000          @ 0238CAE0
    .word    0x13A00001          @ 0238CAE4
    .word    0x15840020          @ 0238CAE8
    .word    0x1A000017          @ 0238CAEC
    .word    0xE1A00005          @ 0238CAF0
    .word    0xE3A01004          @ 0238CAF4
    .word    0xEBFFF941          @ 0238CAF8
    .word    0xEA000013          @ 0238CAFC
    .word    0xE5940020          @ 0238CB00
    .word    0xE3500002          @ 0238CB04
    .word    0x0A000002          @ 0238CB08
    .word    0xE1A00005          @ 0238CB0C
    .word    0xE3A01003          @ 0238CB10
    .word    0xEA00000C          @ 0238CB14
    .word    0xE3A00000          @ 0238CB18
    .word    0xE1A01005          @ 0238CB1C
    .word    0xE1A02000          @ 0238CB20
    .word    0xEBFFF983          @ 0238CB24
    .word    0xE3500000          @ 0238CB28
    .word    0x15846020          @ 0238CB2C
    .word    0x1A000006          @ 0238CB30
    .word    0xE1A00005          @ 0238CB34
    .word    0xE3A01004          @ 0238CB38
    .word    0xEBFFF930          @ 0238CB3C
    .word    0xEA000002          @ 0238CB40
loc_0238CB44:
    mov      r0, r5                   @ 0238CB44 0500a0e1
    mov      r1, #1                   @ 0238CB48 0110a0e3
    bl       sub_0238B004             @ 0238CB4C 2cf9ffeb
loc_0238CB50:
    pop      {r2, r3, r4, r5, r6, lr} @ 0238CB50 7c40bde8
    bx       lr                       @ 0238CB54 1eff2fe1
    .word    0x03809C08          @ 0238CB58
    .word    0x00000107          @ 0238CB5C

@ ======================================================================
@ sub_0238CB60  [arm]  addr=0x0238CB60 size=0x144  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0238B0C8, os_restore_irq, sub_0238B0E4, spi_0238D154, sub_0238CCA4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238CB60:
    .arm
    push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0238CB60 fe4f2de9
    mov      sl, r0                   @ 0238CB64 00a0a0e1
    ldr      r1, [sl, #4]             @ 0238CB68 04109ae5
    ldr      r5, [pc, #0x274]         @ 0238CB6C 74529fe5
    ldr      r6, [pc, #0x274]         @ 0238CB70 74629fe5
    cmp      r1, #2                   @ 0238CB74 020051e3
    mov      r7, #3                   @ 0238CB78 0370a0e3
    mov      r4, #0                   @ 0238CB7C 0040a0e3
    bhi      loc_0238CBA0             @ 0238CB80 0600008a
    cmp      r1, #0                   @ 0238CB84 000051e3
    beq      loc_0238CBB0             @ 0238CB88 0800000a
    cmp      r1, #1                   @ 0238CB8C 010051e3
    beq      loc_0238CCF4             @ 0238CB90 5700000a
    cmp      r1, #2                   @ 0238CB94 020051e3
    beq      loc_0238CDA0             @ 0238CB98 8000000a
    b        loc_0238CDE0             @ 0238CB9C 8f0000ea
loc_0238CBA0:
    cmp      r1, #0x10                @ 0238CBA0 100051e3
    ldreq    r0, [r6, #0x20]          @ 0238CBA4 20009605
    cmpeq    r0, #2                   @ 0238CBA8 02005003
    bne      loc_0238CDE0             @ 0238CBAC 8b00001a
loc_0238CBB0:
    bl       os_disable_irq           @ 0238CBB0 0ae7ffeb
    mov      r8, r0                   @ 0238CBB4 0080a0e1
    mov      r0, r4                   @ 0238CBB8 0400a0e1
    bl       sub_0238B0C8             @ 0238CBBC 41f9ffeb
    cmp      r0, #0                   @ 0238CBC0 000050e3
    bne      loc_0238CBE4             @ 0238CBC4 0600001a
    mov      r0, r8                   @ 0238CBC8 0800a0e1
    bl       os_restore_irq           @ 0238CBCC 08e7ffeb
    ldr      r0, [sl, #4]             @ 0238CBD0 04009ae5
    mov      r1, #4                   @ 0238CBD4 0410a0e3
    lsl      r0, r0, #0x10            @ 0238CBD8 0008a0e1
    lsr      r0, r0, #0x10            @ 0238CBDC 2008a0e1
    b        loc_0238CDDC             @ 0238CBE0 7d0000ea
loc_0238CBE4:
    mov      r0, r4                   @ 0238CBE4 0400a0e1
    bl       sub_0238B0E4             @ 0238CBE8 3df9ffeb
    mov      r0, r8                   @ 0238CBEC 0800a0e1
    bl       os_restore_irq           @ 0238CBF0 ffe6ffeb
    ldr      r1, [r6, #0x24]          @ 0238CBF4 241096e5
    add      r0, sp, #8               @ 0238CBF8 08008de2
    add      r2, sp, #4               @ 0238CBFC 04208de2
    bl       spi_0238D154             @ 0238CC00 530100eb
    ldr      r0, [sp, #8]             @ 0238CC04 08009de5
    ldrh     r3, [sp, #4]             @ 0238CC08 b430dde1
    lsl      r1, r0, #7               @ 0238CC0C 8013a0e1
    lsrs     r1, r1, #0x1f            @ 0238CC10 a11fb0e1
    strbeq   r4, [r5, #1]             @ 0238CC14 0140c505
    strbeq   r4, [r5]                 @ 0238CC18 0040c505
    beq      sub_0238CCA4             @ 0238CC1C 2000000a
    lsl      r0, r0, #5               @ 0238CC20 8002a0e1
    lsrs     r0, r0, #0x1e            @ 0238CC24 200fb0e1
    beq      loc_0238CC60             @ 0238CC28 0c00000a
    strb     r4, [r5]                 @ 0238CC2C 0040c5e5
    ldrb     r0, [r5, #1]             @ 0238CC30 0100d5e5
    add      r1, r0, #1               @ 0238CC34 011080e2
    and      r0, r1, #0xff            @ 0238CC38 ff0001e2
    strb     r1, [r5, #1]             @ 0238CC3C 0110c5e5
    cmp      r0, #4                   @ 0238CC40 040050e3
    blo      sub_0238CCA4             @ 0238CC44 1600003a
    strb     r4, [r5, #1]             @ 0238CC48 0140c5e5
    ldr      r0, [r6, #0x24]          @ 0238CC4C 240096e5
    cmp      r0, #0x23                @ 0238CC50 230050e3
    addlt    r0, r0, #1               @ 0238CC54 010080b2
    strlt    r0, [r6, #0x24]          @ 0238CC58 240086b5
    .thumb
    movs     r0, r2                   @ 0238CC5C 1000
    and.w    r0, r0, r1, lsl #16      @ 0238CC5E 00ea0140
    b        loc_0238C7F0             @ 0238CC62 c5e5
    .arm
    ldr      r2, [r6, #0x24]          @ 0238CC64 242096e5
    cmp      r3, r2, asr #1           @ 0238CC68 c20053e1
    strbge   r4, [r5]                 @ 0238CC6C 0040c5a5
    bge      sub_0238CCA4             @ 0238CC70 0b0000aa
    ldrb     r0, [r5]                 @ 0238CC74 0000d5e5
    add      r1, r0, #1               @ 0238CC78 011080e2
    and      r0, r1, #0xff            @ 0238CC7C ff0001e2
    strb     r1, [r5]                 @ 0238CC80 0010c5e5
    cmp      r0, #4                   @ 0238CC84 040050e3
    blo      sub_0238CCA4             @ 0238CC88 0500003a
    strb     r4, [r5]                 @ 0238CC8C 0040c5e5
    ldr      r0, [r6, #0x28]          @ 0238CC90 280096e5
    cmp      r2, r0                   @ 0238CC94 000052e1
    subgt    r0, r2, #1               @ 0238CC98 010042c2
    strgt    r0, [r6, #0x24]          @ 0238CC9C 240086c5
    strbgt   r7, [r5, #1]             @ 0238CCA0 0170c5c5

@ ======================================================================
@ sub_0238CCA4  [thumb]  addr=0x0238CCA4 size=0x78  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0238CCA4:
    .thumb
    lsls     r0, r7, #2               @ 0238CCA4 b800
    b        loc_0238D064             @ 0238CCA6 dde1
    .word    0xE59F1140          @ 0238CCA8
    .word    0xE1C100B0          @ 0238CCAC
    .word    0xE1DD00BA          @ 0238CCB0
    .word    0xE1C100B2          @ 0238CCB4
    .word    0xE59A0004          @ 0238CCB8
    .word    0xE3500000          @ 0238CCBC
    .word    0x1A000003          @ 0238CCC0
    .word    0xE1A00800          @ 0238CCC4
    .word    0xE1A00820          @ 0238CCC8
    .word    0xE3A01000          @ 0238CCCC
    .word    0xEA000003          @ 0238CCD0
    .word    0xE59A1008          @ 0238CCD4
    .word    0xE1A00800          @ 0238CCD8
    .word    0xE20110FF          @ 0238CCDC
    .word    0xE1A00820          @ 0238CCE0
    .word    0xEBFFF8C6          @ 0238CCE4
    .word    0xE3A00000          @ 0238CCE8
    .word    0xEBFFF902          @ 0238CCEC
    .word    0xEA00003A          @ 0238CCF0
    .arm
loc_0238CCF4:
    ldr      r0, [r6, #0x20]          @ 0238CCF4 200096e5
    cmp      r0, #1                   @ 0238CCF8 010050e3
    bne      loc_0238CD9C             @ 0238CCFC 2600001a
    ldr      r8, [pc, #0xec]          @ 0238CD00 ec809fe5
    mov      sb, r4                   @ 0238CD04 0490a0e1
    ldr      r5, [pc, #0xe8]          @ 0238CD08 e8509fe5
    mov      r7, #0xd7                @ 0238CD0C d770a0e3
    mov      fp, #0xa                 @ 0238CD10 0ab0a0e3
    mov      r4, #0x28                @ 0238CD14 2840a0e3
    b        loc_0238CD70             @ 0238CD18 140000ea

@ ======================================================================
@ display_0238CD1C  [arm]  addr=0x0238CD1C size=0x30  category=display (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02383A4C, display_0238CD4C
@   - Called from 1 known site(s)
@ ======================================================================
display_0238CD1C:
    .arm
    mul      r0, sb, r8               @ 0238CD1C 990800e0
    bl       sub_02383A4C             @ 0238CD20 49dbffeb
    ldr      r2, [sl, #0xc]           @ 0238CD24 0c209ae5
    mov      r1, r8                   @ 0238CD28 0810a0e1
    add      r0, r2, r0               @ 0238CD2C 000082e0
    bl       sub_02383A4C             @ 0238CD30 45dbffeb
    lsl      r0, r1, #0x10            @ 0238CD34 0108a0e1
    lsr      r0, r0, #0x10            @ 0238CD38 2008a0e1
    cmp      r0, #0xc8                @ 0238CD3C c80050e3
    blo      display_0238CD4C         @ 0238CD40 0100003a
    cmp      r0, #0xd7                @ 0238CD44 d70050e3
    movlo    r0, r7                   @ 0238CD48 0700a031

@ ======================================================================
@ display_0238CD4C  [arm]  addr=0x0238CD4C size=0xB8  category=display (inferred)
@   - Uses multiply instructions
@   - Calls: display_02386424, display_0238CD1C, sub_0238B004, sub_0238657C
@   - Called from 1 known site(s)
@ ======================================================================
display_0238CD4C:
    .arm
    add      r1, r6, sb, lsl #1       @ 0238CD4C 891086e0
    strh     r0, [r1, #0xcc]          @ 0238CD50 bc0cc1e1
    str      sb, [sp]                 @ 0238CD54 00908de5
    mla      r0, sb, r4, r5           @ 0238CD58 995420e0
    ldrsh    r1, [r1, #0xcc]          @ 0238CD5C fc1cd1e1
    ldr      r3, [pc, #0x94]          @ 0238CD60 94309fe5
    mov      r2, fp                   @ 0238CD64 0b20a0e1
    bl       display_02386424         @ 0238CD68 ade5ffeb
    add      sb, sb, #1               @ 0238CD6C 019089e2
loc_0238CD70:
    ldr      r1, [sl, #8]             @ 0238CD70 08109ae5
    cmp      sb, r1                   @ 0238CD74 010059e1
    blo      display_0238CD1C         @ 0238CD78 e7ffff3a
    ldr      r0, [sl, #4]             @ 0238CD7C 04009ae5
    mov      r1, #0                   @ 0238CD80 0010a0e3
    lsl      r0, r0, #0x10            @ 0238CD84 0008a0e1
    lsr      r0, r0, #0x10            @ 0238CD88 2008a0e1
    bl       sub_0238B004             @ 0238CD8C 9cf8ffeb
    mov      r0, #2                   @ 0238CD90 0200a0e3
    str      r0, [r6, #0x20]          @ 0238CD94 200086e5
    b        loc_0238CDE0             @ 0238CD98 100000ea
loc_0238CD9C:
    b        loc_0238CDD0             @ 0238CD9C 0b0000ea
loc_0238CDA0:
    ldr      r0, [r6, #0x20]          @ 0238CDA0 200096e5
    cmp      r0, #3                   @ 0238CDA4 030050e3
    bne      loc_0238CDD0             @ 0238CDA8 0800001a
    ldr      r0, [pc, #0x4c]          @ 0238CDAC 4c009fe5
    bl       sub_0238657C             @ 0238CDB0 f1e5ffeb
    ldr      r0, [sl, #4]             @ 0238CDB4 04009ae5
    mov      r1, r4                   @ 0238CDB8 0410a0e1
    lsl      r0, r0, #0x10            @ 0238CDBC 0008a0e1
    lsr      r0, r0, #0x10            @ 0238CDC0 2008a0e1
    bl       sub_0238B004             @ 0238CDC4 8ef8ffeb
    str      r4, [r6, #0x20]          @ 0238CDC8 204086e5
    b        loc_0238CDE0             @ 0238CDCC 030000ea
loc_0238CDD0:
    lsl      r0, r1, #0x10            @ 0238CDD0 0108a0e1
    lsr      r0, r0, #0x10            @ 0238CDD4 2008a0e1
    mov      r1, r7                   @ 0238CDD8 0710a0e1
loc_0238CDDC:
    bl       sub_0238B004             @ 0238CDDC 88f8ffeb
loc_0238CDE0:
    pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0238CDE0 fe4fbde8
    bx       lr                       @ 0238CDE4 1eff2fe1
    .word    0x03809C04          @ 0238CDE8
    .word    0x03809C08          @ 0238CDEC
    .word    0x02FFFFAA          @ 0238CDF0
    .word    0x00000107          @ 0238CDF4
    .word    0x03809C34          @ 0238CDF8
    .word    0x03804B20          @ 0238CDFC
    .word    0x54505641          @ 0238CE00

@ ======================================================================
@ sub_0238CE04  [arm]  addr=0x0238CE04 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0238B138, sub_0238B004
@   - Called from 0 known site(s)
@ ======================================================================
sub_0238CE04:
    .arm
    push     {r3, r4, r5, lr}         @ 0238CE04 38402de9
    mov      r5, r0                   @ 0238CE08 0050a0e1
    mov      r4, #0x10                @ 0238CE0C 1040a0e3
    mov      r1, r4                   @ 0238CE10 0410a0e1
    mov      r3, r5                   @ 0238CE14 0530a0e1
    mov      r0, #0                   @ 0238CE18 0000a0e3
    mov      r2, #1                   @ 0238CE1C 0120a0e3
    bl       sub_0238B138             @ 0238CE20 c4f8ffeb
    cmp      r0, #0                   @ 0238CE24 000050e3
    bne      loc_0238CE5C             @ 0238CE28 0b00001a
    ldr      r0, [sp]                 @ 0238CE2C 00009de5
    ldr      r3, [pc, #0x2c]          @ 0238CE30 2c309fe5
    bic      r0, r0, #0x6000000       @ 0238CE34 0604c0e3
    orr      r0, r0, #0x6000000       @ 0238CE38 060480e3
    str      r0, [sp]                 @ 0238CE3C 00008de5
    ldrh     r0, [sp]                 @ 0238CE40 b000dde1
    ldrh     r2, [sp, #2]             @ 0238CE44 b220dde1
    strh     r0, [r3]                 @ 0238CE48 b000c3e1
    and      r1, r5, #0xff            @ 0238CE4C ff1005e2
    mov      r0, r4                   @ 0238CE50 0400a0e1
    strh     r2, [r3, #2]             @ 0238CE54 b220c3e1
    bl       sub_0238B004             @ 0238CE58 69f8ffeb
loc_0238CE5C:
    pop      {r3, r4, r5, lr}         @ 0238CE5C 3840bde8
    bx       lr                       @ 0238CE60 1eff2fe1
    .word    0x02FFFFAA          @ 0238CE64

