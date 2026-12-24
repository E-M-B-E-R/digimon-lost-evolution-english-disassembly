@ FILE 049_display_02081304.s  addr=0x02081304-0x020871CC  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02081304  [arm]  addr=0x02081304 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02081610, mi_cpu_fill8, sub_02081304
@   - Called from 1 known site(s)
@ ======================================================================
sub_02081304:
    .arm
    mla      r0, r6, r8, r5           @ 02081304 965820e0
    lsl      r1, r6, #1               @ 02081308 8610a0e1
    ldrh     r2, [r4, r1]             @ 0208130C b12094e1
    mov      r1, r7                   @ 02081310 0710a0e1
    bl       sub_02081610             @ 02081314 bd0000eb
    add      r0, r7, r0               @ 02081318 000087e0
    lsl      r0, r0, #0x10            @ 0208131C 0008a0e1
    ldr      r1, [sb]                 @ 02081320 001099e5
    lsr      r7, r0, #0x10            @ 02081324 2078a0e1
    cmp      r1, r0, lsr #16          @ 02081328 200851e1
    bhs      loc_02081344             @ 0208132C 0400002a
    ldr      r0, [pc, #0x30]          @ 02081330 30009fe5
    mov      r1, #0                   @ 02081334 0010a0e3
    mov      r2, #0x198               @ 02081338 662fa0e3
    bl       mi_cpu_fill8             @ 0208133C 111bfeeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02081340 f883bde8
loc_02081344:
    add      r6, r6, #1               @ 02081344 016086e2
    cmp      r6, #3                   @ 02081348 030056e3
    blt      sub_02081304             @ 0208134C ecffffba
    ldr      r0, [pc, #0x1c]          @ 02081350 1c009fe5
    mov      r1, #1                   @ 02081354 0110a0e3
    str      r1, [r0]                 @ 02081358 001080e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0208135C f883bde8
    .word    0x04001000          @ 02081360 | HW: Engine B display regs
    .word    0x00300010          @ 02081364
    .word    0x0221F4DC          @ 02081368
    .word    0x0221F4E0          @ 0208136C
    .word    0x0221F4D6          @ 02081370
    .word    0x0221F4C8          @ 02081374

@ ======================================================================
@ sub_02081378  [arm]  addr=0x02081378 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_020810BC
@   - Called from 15 known site(s)
@ ======================================================================
sub_02081378:
    .arm
    push     {r3, r4, r5, lr}         @ 02081378 38402de9
    ldr      r4, [pc, #0x48]          @ 0208137C 48409fe5
    ldr      r0, [r4, #4]             @ 02081380 040094e5
    cmp      r0, #0                   @ 02081384 000050e3
    moveq    r0, #0                   @ 02081388 0000a003
    popeq    {r3, r4, r5, pc}         @ 0208138C 3880bd08
    ldr      r0, [pc, #0x38]          @ 02081390 38009fe5
    ldr      r1, [r0]                 @ 02081394 001090e5
    cmp      r1, #0                   @ 02081398 000051e3
    moveq    r0, #1                   @ 0208139C 0100a003
    popeq    {r3, r4, r5, pc}         @ 020813A0 3880bd08
    mov      r5, #0                   @ 020813A4 0050a0e3
    mov      r1, r5                   @ 020813A8 0510a0e1
    mov      r2, #0x198               @ 020813AC 662fa0e3
    bl       mi_cpu_fill8             @ 020813B0 f41afeeb
    mov      r1, r5                   @ 020813B4 0510a0e1
    mov      r0, #3                   @ 020813B8 0300a0e3
    str      r5, [r4, #4]             @ 020813BC 045084e5
    bl       sub_020810BC             @ 020813C0 3dffffeb
    mov      r0, #1                   @ 020813C4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020813C8 3880bde8
    .word    0x0221F4C8          @ 020813CC
    .word    0x0221F674          @ 020813D0

@ ======================================================================
@ sub_020813D4  [arm]  addr=0x020813D4 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02081108
@   - Called from 16 known site(s)
@ ======================================================================
sub_020813D4:
    .arm
    push     {r3, r4, r5, lr}         @ 020813D4 38402de9
    ldr      r4, [pc, #0x48]          @ 020813D8 48409fe5
    ldr      r0, [r4]                 @ 020813DC 000094e5
    cmp      r0, #0                   @ 020813E0 000050e3
    moveq    r0, #0                   @ 020813E4 0000a003
    popeq    {r3, r4, r5, pc}         @ 020813E8 3880bd08
    ldr      r0, [pc, #0x38]          @ 020813EC 38009fe5
    ldr      r1, [r0]                 @ 020813F0 001090e5
    cmp      r1, #0                   @ 020813F4 000051e3
    moveq    r0, #1                   @ 020813F8 0100a003
    popeq    {r3, r4, r5, pc}         @ 020813FC 3880bd08
    mov      r5, #0                   @ 02081400 0050a0e3
    mov      r1, r5                   @ 02081404 0510a0e1
    mov      r2, #0x198               @ 02081408 662fa0e3
    bl       mi_cpu_fill8             @ 0208140C dd1afeeb
    mov      r1, r5                   @ 02081410 0510a0e1
    mov      r0, #3                   @ 02081414 0300a0e3
    str      r5, [r4]                 @ 02081418 005084e5
    bl       sub_02081108             @ 0208141C 39ffffeb
    mov      r0, #1                   @ 02081420 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02081424 3880bde8
    .word    0x0221F4C8          @ 02081428
    .word    0x0221F4DC          @ 0208142C

@ ======================================================================
@ sub_02081430  [arm]  addr=0x02081430 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02081654
@   - Called from 2 known site(s)
@ ======================================================================
sub_02081430:
    .arm
    push     {r3, r4, r5, lr}         @ 02081430 38402de9
    mov      r2, #0x86                @ 02081434 8620a0e3
    mul      r5, r0, r2               @ 02081438 900205e0
    ldr      r4, [pc, #0x38]          @ 0208143C 38409fe5
    mov      r0, r1                   @ 02081440 0100a0e1
    add      r1, r4, r5               @ 02081444 051084e0
    bl       sub_02081654             @ 02081448 810000eb
    cmp      r0, #0                   @ 0208144C 000050e3
    ldrlt    r0, [pc, #0x28]          @ 02081450 28009fb5
    poplt    {r3, r4, r5, pc}         @ 02081454 3880bdb8
    ldr      r2, [pc, #0x24]          @ 02081458 24209fe5
    lsl      r1, r0, #1               @ 0208145C 8010a0e1
    add      r0, r2, r5               @ 02081460 050082e0
    ldrh     r2, [r4, r5]             @ 02081464 b52094e1
    ldrh     r0, [r1, r0]             @ 02081468 b00091e1
    add      r0, r2, r0               @ 0208146C 000082e0
    lsl      r0, r0, #0x10            @ 02081470 0008a0e1
    lsr      r0, r0, #0x10            @ 02081474 2008a0e1
    pop      {r3, r4, r5, pc}         @ 02081478 3880bde8
    .word    0x0221F678          @ 0208147C
    .word    0x0000FFFF          @ 02081480
    .word    0x0221F67C          @ 02081484

@ ======================================================================
@ sub_02081488  [arm]  addr=0x02081488 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02081654
@   - Called from 2 known site(s)
@ ======================================================================
sub_02081488:
    .arm
    push     {r3, r4, r5, lr}         @ 02081488 38402de9
    mov      r2, #0x86                @ 0208148C 8620a0e3
    mul      r5, r0, r2               @ 02081490 900205e0
    ldr      r4, [pc, #0x38]          @ 02081494 38409fe5
    mov      r0, r1                   @ 02081498 0100a0e1
    add      r1, r4, r5               @ 0208149C 051084e0
    bl       sub_02081654             @ 020814A0 6b0000eb
    cmp      r0, #0                   @ 020814A4 000050e3
    ldrlt    r0, [pc, #0x28]          @ 020814A8 28009fb5
    poplt    {r3, r4, r5, pc}         @ 020814AC 3880bdb8
    ldr      r2, [pc, #0x24]          @ 020814B0 24209fe5
    lsl      r1, r0, #1               @ 020814B4 8010a0e1
    add      r0, r2, r5               @ 020814B8 050082e0
    ldrh     r2, [r4, r5]             @ 020814BC b52094e1
    ldrh     r0, [r1, r0]             @ 020814C0 b00091e1
    add      r0, r2, r0               @ 020814C4 000082e0
    lsl      r0, r0, #0x10            @ 020814C8 0008a0e1
    lsr      r0, r0, #0x10            @ 020814CC 2008a0e1
    pop      {r3, r4, r5, pc}         @ 020814D0 3880bde8
    .word    0x0221F4E0          @ 020814D4
    .word    0x0000FFFF          @ 020814D8
    .word    0x0221F4E4          @ 020814DC

@ ======================================================================
@ sub_020814E0  [arm]  addr=0x020814E0 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020816A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020814E0:
    .arm
    push     {r3, lr}                 @ 020814E0 08402de9
    mov      r2, #0x86                @ 020814E4 8620a0e3
    mul      r2, r0, r2               @ 020814E8 900202e0
    ldr      r3, [pc, #0x24]          @ 020814EC 24309fe5
    ldrh     r0, [r3, r2]             @ 020814F0 b20093e1
    sub      r0, r1, r0               @ 020814F4 000041e0
    lsl      r0, r0, #0x10            @ 020814F8 0008a0e1
    lsr      r0, r0, #0x10            @ 020814FC 2008a0e1
    add      r1, r3, r2               @ 02081500 021083e0
    bl       sub_020816A4             @ 02081504 660000eb
    cmp      r0, #0                   @ 02081508 000050e3
    movne    r0, #1                   @ 0208150C 0100a013
    moveq    r0, #0                   @ 02081510 0000a003
    pop      {r3, pc}                 @ 02081514 0880bde8
    .word    0x0221F678          @ 02081518

@ ======================================================================
@ sub_0208151C  [arm]  addr=0x0208151C size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020816A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208151C:
    .arm
    push     {r3, lr}                 @ 0208151C 08402de9
    mov      r2, #0x86                @ 02081520 8620a0e3
    mul      r2, r0, r2               @ 02081524 900202e0
    ldr      r3, [pc, #0x24]          @ 02081528 24309fe5
    ldrh     r0, [r3, r2]             @ 0208152C b20093e1
    sub      r0, r1, r0               @ 02081530 000041e0
    lsl      r0, r0, #0x10            @ 02081534 0008a0e1
    lsr      r0, r0, #0x10            @ 02081538 2008a0e1
    add      r1, r3, r2               @ 0208153C 021083e0
    bl       sub_020816A4             @ 02081540 570000eb
    cmp      r0, #0                   @ 02081544 000050e3
    movne    r0, #1                   @ 02081548 0100a013
    moveq    r0, #0                   @ 0208154C 0000a003
    pop      {r3, pc}                 @ 02081550 0880bde8
    .word    0x0221F4E0          @ 02081554

@ ======================================================================
@ sub_02081558  [arm]  addr=0x02081558 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02081558:
    .arm
    mov      r1, #0x86                @ 02081558 8610a0e3
    mul      ip, r0, r1               @ 0208155C 90010ce0
    ldr      r0, [pc, #0x28]          @ 02081560 28009fe5
    ldr      r2, [pc, #0x28]          @ 02081564 28209fe5
    ldrh     r1, [r0, ip]             @ 02081568 bc1090e1
    ldr      r3, [pc, #0x24]          @ 0208156C 24309fe5
    add      r0, r2, ip               @ 02081570 0c0082e0
    lsl      r1, r1, #1               @ 02081574 8110a0e1
    ldrh     r2, [r3, ip]             @ 02081578 bc2093e1
    ldrh     r0, [r1, r0]             @ 0208157C b00091e1
    sub      r0, r2, r0               @ 02081580 000042e0
    lsl      r0, r0, #0x10            @ 02081584 0008a0e1
    lsr      r0, r0, #0x10            @ 02081588 2008a0e1
    bx       lr                       @ 0208158C 1eff2fe1
    .word    0x0221F67C          @ 02081590
    .word    0x0221F67E          @ 02081594
    .word    0x0221F67A          @ 02081598

@ ======================================================================
@ sub_0208159C  [arm]  addr=0x0208159C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208159C:
    .arm
    mov      r1, #0x86                @ 0208159C 8610a0e3
    mul      ip, r0, r1               @ 020815A0 90010ce0
    ldr      r0, [pc, #0x28]          @ 020815A4 28009fe5
    ldr      r2, [pc, #0x28]          @ 020815A8 28209fe5
    ldrh     r1, [r0, ip]             @ 020815AC bc1090e1
    ldr      r3, [pc, #0x24]          @ 020815B0 24309fe5
    add      r0, r2, ip               @ 020815B4 0c0082e0
    lsl      r1, r1, #1               @ 020815B8 8110a0e1
    ldrh     r2, [r3, ip]             @ 020815BC bc2093e1
    ldrh     r0, [r1, r0]             @ 020815C0 b00091e1
    sub      r0, r2, r0               @ 020815C4 000042e0
    lsl      r0, r0, #0x10            @ 020815C8 0008a0e1
    lsr      r0, r0, #0x10            @ 020815CC 2008a0e1
    bx       lr                       @ 020815D0 1eff2fe1
    .word    0x0221F4E4          @ 020815D4
    .word    0x0221F4E6          @ 020815D8
    .word    0x0221F4E2          @ 020815DC

@ ======================================================================
@ sub_020815E0  [arm]  addr=0x020815E0 size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020815E0:
    .arm
    mov      r1, #0x86                @ 020815E0 8610a0e3
    mul      r1, r0, r1               @ 020815E4 900101e0
    ldr      r0, [pc, #4]             @ 020815E8 04009fe5
    ldrh     r0, [r0, r1]             @ 020815EC b10090e1
    bx       lr                       @ 020815F0 1eff2fe1
    .word    0x0221F67A          @ 020815F4

@ ======================================================================
@ sub_020815F8  [arm]  addr=0x020815F8 size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020815F8:
    .arm
    mov      r1, #0x86                @ 020815F8 8610a0e3
    mul      r1, r0, r1               @ 020815FC 900101e0
    ldr      r0, [pc, #4]             @ 02081600 04009fe5
    ldrh     r0, [r0, r1]             @ 02081604 b10090e1
    bx       lr                       @ 02081608 1eff2fe1
    .word    0x0221F4E2          @ 0208160C

@ ======================================================================
@ sub_02081610  [arm]  addr=0x02081610 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02081610:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02081610 f8402de9
    mov      r4, #0                   @ 02081614 0040a0e3
    mov      r6, r1                   @ 02081618 0160a0e1
    mov      r5, r2                   @ 0208161C 0250a0e1
    mov      r1, r4                   @ 02081620 0410a0e1
    mov      r2, #0x86                @ 02081624 8620a0e3
    mov      r7, r0                   @ 02081628 0070a0e1
    bl       mi_cpu_fill8             @ 0208162C 551afeeb
    cmp      r5, #0                   @ 02081630 000055e3
    strheq   r4, [r7, #2]             @ 02081634 b240c701
    strhne   r5, [r7, #2]             @ 02081638 b250c711
    strheq   r4, [r7]                 @ 0208163C b040c701
    ldrh     r0, [r7, #2]             @ 02081640 b200d7e1
    strhne   r6, [r7]                 @ 02081644 b060c711
    strhne   r4, [r7, #4]             @ 02081648 b440c711
    strhne   r4, [r7, #6]             @ 0208164C b640c711
    pop      {r3, r4, r5, r6, r7, pc} @ 02081650 f880bde8

@ ======================================================================
@ sub_02081654  [arm]  addr=0x02081654 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02081654:
    .arm
    ldrh     r2, [r1, #4]             @ 02081654 b420d1e1
    add      r2, r2, #1               @ 02081658 012082e2
    strh     r2, [r1, #4]             @ 0208165C b420c1e1
    ldrh     ip, [r1, #4]             @ 02081660 b4c0d1e1
    cmp      ip, #0x40                @ 02081664 40005ce3
    movhs    r2, ip                   @ 02081668 0c20a021
    subhs    r2, r2, #1               @ 0208166C 01204222
    ldrhs    r0, [pc, #0x28]          @ 02081670 28009f25
    strhhs   r2, [r1, #4]             @ 02081674 b420c121
    bxhs     lr                       @ 02081678 1eff2f21
    add      r3, r1, ip, lsl #1       @ 0208167C 8c3081e0
    ldrh     r2, [r3, #4]             @ 02081680 b420d3e1
    ldrh     r1, [r1, #2]             @ 02081684 b210d1e1
    add      r2, r0, r2               @ 02081688 022080e0
    cmp      r2, r1                   @ 0208168C 010052e1
    ldrgt    r0, [pc, #8]             @ 02081690 08009fc5
    strhle   r2, [r3, #6]             @ 02081694 b620c3d1
    movle    r0, ip                   @ 02081698 0c00a0d1
    bx       lr                       @ 0208169C 1eff2fe1
    .word    0x0000FFFF          @ 020816A0

@ ======================================================================
@ sub_020816A4  [arm]  addr=0x020816A4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020816E8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020816A4:
    .arm
    ldrh     ip, [r1, #4]             @ 020816A4 b4c0d1e1
    cmp      ip, #0                   @ 020816A8 00005ce3
    moveq    r0, #0                   @ 020816AC 0000a003
    bxeq     lr                       @ 020816B0 1eff2f01
    cmp      ip, #1                   @ 020816B4 01005ce3
    mov      r3, #1                   @ 020816B8 0130a0e3
    blo      thunk_020816E8           @ 020816BC 0900003a

@ ======================================================================
@ sub_020816C0  [arm]  addr=0x020816C0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020816C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020816C0:
    .arm
    add      r2, r1, r3, lsl #1       @ 020816C0 832081e0
    ldrh     r2, [r2, #4]             @ 020816C4 b420d2e1
    cmp      r0, r2                   @ 020816C8 020050e1
    subeq    r0, r3, #1               @ 020816CC 01004302
    strheq   r0, [r1, #4]             @ 020816D0 b400c101
    moveq    r0, #1                   @ 020816D4 0100a003
    bxeq     lr                       @ 020816D8 1eff2f01
    add      r3, r3, #1               @ 020816DC 013083e2
    cmp      r3, ip                   @ 020816E0 0c0053e1
    bls      sub_020816C0             @ 020816E4 f5ffff9a

@ ======================================================================
@ thunk_020816E8  [arm]  addr=0x020816E8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020816E8:
    .arm
    mov      r0, #0                   @ 020816E8 0000a0e3
    bx       lr                       @ 020816EC 1eff2fe1

@ ======================================================================
@ display_020816F0  [arm]  addr=0x020816F0 size=0x228  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_020816F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020816F0 f8472de9
    sub      sp, sp, #4               @ 020816F4 04d04de2
    ldr      r2, [pc, #0x204]         @ 020816F8 04229fe5 | HW: POSTFLG/POWCNT
    mov      r8, #1                   @ 020816FC 0180a0e3
    ldrh     r1, [r2]                 @ 02081700 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, r8                   @ 02081704 0800a0e1
    orr      r1, r1, #0x8000          @ 02081708 021981e3
    strh     r1, [r2]                 @ 0208170C b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02081710 f607feeb
    mov      sl, #4                   @ 02081714 04a0a0e3
    mov      r0, sl                   @ 02081718 0a00a0e1
    bl       vram_02003FD4            @ 0208171C 2c0afeeb
    mov      r7, #2                   @ 02081720 0270a0e3
    mov      r0, r7                   @ 02081724 0700a0e1
    bl       vram_020038F4            @ 02081728 7108feeb
    mov      r0, #8                   @ 0208172C 0800a0e3
    bl       vram_02004070            @ 02081730 4e0afeeb
    mov      r0, r8                   @ 02081734 0800a0e1
    mov      r6, #0                   @ 02081738 0060a0e3
    mov      r1, r6                   @ 0208173C 0610a0e1
    mov      r2, r6                   @ 02081740 0620a0e1
    bl       display_020019B8         @ 02081744 9b00feeb
    mov      r0, r6                   @ 02081748 0600a0e1
    bl       display_02001A20         @ 0208174C b300feeb
    mov      r5, #0x4000000           @ 02081750 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02081754 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a8]         @ 02081758 a8019fe5
    add      r4, r5, #0x1000          @ 0208175C 014a85e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02081760 001001e0
    orr      r1, r1, #0x10            @ 02081764 101081e3
    orr      r1, r1, #0x200000        @ 02081768 021681e3
    str      r1, [r5]                 @ 0208176C 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r4]                 @ 02081770 001094e5 | HW: Engine B display regs
    mov      sb, #0x10                @ 02081774 1090a0e3
    and      r0, r1, r0               @ 02081778 000001e0
    orr      r0, r0, #0x10            @ 0208177C 100080e3
    orr      r0, r0, #0x200000        @ 02081780 020680e3
    str      r0, [r4]                 @ 02081784 000084e5 | HW: Engine B display regs
    mov      r0, sb                   @ 02081788 0900a0e1
    bl       display_02003A24         @ 0208178C a408feeb
    mov      r0, #0x20                @ 02081790 2000a0e3
    bl       display_02003B1C         @ 02081794 e008feeb
    mov      r0, #0x80                @ 02081798 8000a0e3
    bl       display_020040E0         @ 0208179C 4f0afeeb
    mov      r0, #0x100               @ 020817A0 010ca0e3
    bl       display_02004160         @ 020817A4 6d0afeeb
    add      r0, sl, #0x4000          @ 020817A8 01098ae2
    sub      r2, sb, #0xfc000002      @ 020817AC bf2349e2
    ldr      r1, [r5]                 @ 020817B0 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sb, [pc, #0x150]         @ 020817B4 50919fe5
    bic      r1, r1, #0x38000000      @ 020817B8 0e13c1e3
    str      r1, [r5]                 @ 020817BC 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 020817C0 003095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, sb, #0x204           @ 020817C4 811f89e2
    bic      r3, r3, #0x7000000       @ 020817C8 0734c3e3
    str      r3, [r5]                 @ 020817CC 003085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 020817D0 003095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x134]         @ 020817D4 34a19fe5
    bic      r3, r3, #0x1f00          @ 020817D8 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020817DC 1f3c83e3
    str      r3, [r5]                 @ 020817E0 003085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r4]                 @ 020817E4 003094e5 | HW: Engine B display regs
    bic      r3, r3, #0x1f00          @ 020817E8 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020817EC 1f3c83e3
    str      r3, [r4]                 @ 020817F0 003084e5 | HW: Engine B display regs
    ldrh     r3, [r5, #8]             @ 020817F4 b830d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r3, r3, #0x43            @ 020817F8 433003e2
    orr      r0, r3, r0               @ 020817FC 000083e1
    strh     r0, [r5, #8]             @ 02081800 b800c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xa]           @ 02081804 ba00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081808 430000e2
    orr      r0, r0, #0x20c           @ 0208180C 830f80e3
    orr      r0, r0, #0x4000          @ 02081810 010980e3
    strh     r0, [r5, #0xa]           @ 02081814 ba00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xc]           @ 02081818 bc00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 0208181C 430000e2
    orr      r0, r0, r1               @ 02081820 010080e1
    strh     r0, [r5, #0xc]           @ 02081824 bc00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 02081828 b000d2e1
    and      r0, r0, #0x43            @ 0208182C 430000e2
    orr      r0, r0, #0x218           @ 02081830 860f80e3
    orr      r0, r0, #0x4400          @ 02081834 110b80e3
    strh     r0, [r2]                 @ 02081838 b000c2e1
    mov      r5, #3                   @ 0208183C 0350a0e3
    mov      r0, r6                   @ 02081840 0600a0e1
    mov      r1, r6                   @ 02081844 0610a0e1
    mov      r2, r8                   @ 02081848 0820a0e1
    mov      r3, r7                   @ 0208184C 0730a0e1
    str      r5, [sp]                 @ 02081850 00508de5
    bl       sub_0207FC98             @ 02081854 0ff9ffeb
    ldr      r4, [pc, #0xb4]          @ 02081858 b4409fe5 | HW: Engine B display regs
    sub      r0, sb, #0x208           @ 0208185C 820f49e2
    ldrh     r1, [r4]                 @ 02081860 b010d4e1 | HW: Engine B display regs
    sub      ip, sl, #0x208           @ 02081864 82cf4ae2
    mov      r3, r7                   @ 02081868 0730a0e1
    and      r1, r1, #0x43            @ 0208186C 431001e2
    orr      r0, r1, r0               @ 02081870 000081e1
    strh     r0, [r4]                 @ 02081874 b000c4e1 | HW: Engine B display regs
    ldrh     r1, [r4, #2]             @ 02081878 b210d4e1 | HW: Engine B display regs
    mov      r0, r8                   @ 0208187C 0800a0e1
    mov      r2, r8                   @ 02081880 0820a0e1
    and      r1, r1, #0x43            @ 02081884 431001e2
    orr      r1, r1, sb               @ 02081888 091081e1
    strh     r1, [r4, #2]             @ 0208188C b210c4e1 | HW: Engine B display regs
    ldrh     r7, [r4, #4]             @ 02081890 b470d4e1 | HW: Engine B display regs
    mov      r1, r6                   @ 02081894 0610a0e1
    and      r7, r7, #0x43            @ 02081898 437007e2
    orr      r7, r7, ip               @ 0208189C 0c7087e1
    strh     r7, [r4, #4]             @ 020818A0 b470c4e1 | HW: Engine B display regs
    ldrh     r7, [r4, #6]             @ 020818A4 b670d4e1 | HW: Engine B display regs
    and      r7, r7, #0x43            @ 020818A8 437007e2
    orr      r7, r7, sl               @ 020818AC 0a7087e1
    strh     r7, [r4, #6]             @ 020818B0 b670c4e1 | HW: Engine B display regs
    str      r5, [sp]                 @ 020818B4 00508de5
    bl       sub_0207FC98             @ 020818B8 f6f8ffeb
    bl       thunk_0207CAD4           @ 020818BC 84ecffeb
    mov      r4, #0x400               @ 020818C0 014ba0e3
    mov      r0, r6                   @ 020818C4 0600a0e1
    mov      r1, r4                   @ 020818C8 0410a0e1
    bl       sub_020810BC             @ 020818CC fafdffeb
    bl       display_02081154         @ 020818D0 1ffeffeb
    mov      r0, r6                   @ 020818D4 0600a0e1
    mov      r1, r4                   @ 020818D8 0410a0e1
    bl       sub_02081108             @ 020818DC 09feffeb
    bl       display_02081264         @ 020818E0 5ffeffeb
    mov      r4, #0xf                 @ 020818E4 0f40a0e3
    mov      r0, r4                   @ 020818E8 0400a0e1
    bl       sub_02080CBC             @ 020818EC f2fcffeb
    mov      r0, r4                   @ 020818F0 0400a0e1
    bl       sub_02080D1C             @ 020818F4 08fdffeb
    bl       sub_02084714             @ 020818F8 850b00eb
    add      sp, sp, #4               @ 020818FC 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02081900 f887bde8
    .word    0x04000304          @ 02081904 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02081908
    .word    0x0000420C          @ 0208190C
    .word    0x00004618          @ 02081910
    .word    0x04001008          @ 02081914 | HW: Engine B display regs

@ ======================================================================
@ display_02081918  [arm]  addr=0x02081918 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02081918:
    .arm
    push     {r3, lr}                 @ 02081918 08402de9
    bl       sub_02084860             @ 0208191C cf0b00eb
    bl       sub_02081378             @ 02081920 94feffeb
    bl       sub_020813D4             @ 02081924 aafeffeb
    bl       sub_02080D50             @ 02081928 08fdffeb
    bl       sub_02080DA4             @ 0208192C 1cfdffeb
    pop      {r3, pc}                 @ 02081930 0880bde8

@ ======================================================================
@ display_02081934  [arm]  addr=0x02081934 size=0x21C  category=display
@   - Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright); Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: display_020019B8, vram_020036F0, vram_020038F4, display_02003A24, display_02003B1C, display_02001A20, vram_02003FD4, vram_02004070 ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02081934:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02081934 f84f2de9
    ldr      r3, [pc, #0x200]         @ 02081938 00329fe5 | HW: POSTFLG/POWCNT
    mov      fp, #1                   @ 0208193C 01b0a0e3
    ldrh     r1, [r3]                 @ 02081940 b010d3e1 | HW: POSTFLG/POWCNT
    mov      sb, #0                   @ 02081944 0090a0e3
    mov      r0, fp                   @ 02081948 0b00a0e1
    bic      r4, r1, #0x8000          @ 0208194C 0249c1e3
    mov      r1, sb                   @ 02081950 0910a0e1
    mov      r2, fp                   @ 02081954 0b20a0e1
    strh     r4, [r3]                 @ 02081958 b040c3e1 | HW: POSTFLG/POWCNT
    bl       display_020019B8         @ 0208195C 1500feeb
    mov      r5, #0x10                @ 02081960 1050a0e3
    mov      r0, r5                   @ 02081964 0500a0e1
    bl       vram_020036F0            @ 02081968 6007feeb
    mov      r0, sb                   @ 0208196C 0900a0e1
    bl       vram_020038F4            @ 02081970 df07feeb
    mov      r0, #0x20                @ 02081974 2000a0e3
    bl       display_02003A24         @ 02081978 2908feeb
    mov      r0, sb                   @ 0208197C 0900a0e1
    bl       display_02003B1C         @ 02081980 6508feeb
    mov      r0, sb                   @ 02081984 0900a0e1
    bl       display_02001A20         @ 02081988 2400feeb
    mov      r4, #4                   @ 0208198C 0440a0e3
    mov      r0, r4                   @ 02081990 0400a0e1
    bl       vram_02003FD4            @ 02081994 8e09feeb
    add      r2, r5, #0x200000        @ 02081998 022685e2
    ldr      r8, [pc, #0x1a0]         @ 0208199C a0819fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x1a0]         @ 020819A0 a0119fe5
    ldr      r3, [r8]                 @ 020819A4 003098e5 | HW: Engine B display regs
    mov      r0, #8                   @ 020819A8 0800a0e3
    and      r1, r3, r1               @ 020819AC 011003e0
    orr      r1, r1, r2               @ 020819B0 021081e1
    str      r1, [r8]                 @ 020819B4 001088e5 | HW: Engine B display regs
    bl       vram_02004070            @ 020819B8 ac09feeb
    mov      r0, #0x80                @ 020819BC 8000a0e3
    bl       display_020040E0         @ 020819C0 c609feeb
    mov      r0, #0x100               @ 020819C4 010ca0e3
    bl       display_02004160         @ 020819C8 e409feeb
    mov      r7, #3                   @ 020819CC 0370a0e3
    mov      r0, r7                   @ 020819D0 0700a0e1
    bl       gx3d_02003BB8            @ 020819D4 7708feeb
    mov      r5, #0x40                @ 020819D8 4050a0e3
    mov      r0, r5                   @ 020819DC 0500a0e1
    bl       vram_02003D30            @ 020819E0 d208feeb
    add      ip, r4, #0x2200          @ 020819E4 22cc84e2
    add      lr, r5, #0x3c8           @ 020819E8 f2ef85e2
    mov      r6, #0x4000000           @ 020819EC 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r6]                 @ 020819F0 000096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x150]         @ 020819F4 50419fe5
    bic      r0, r0, #0x38000000      @ 020819F8 0e03c0e3
    str      r0, [r6]                 @ 020819FC 000086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 02081A00 001096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, sb                   @ 02081A04 0900a0e1
    bic      r1, r1, #0x7000000       @ 02081A08 0714c1e3
    str      r1, [r6]                 @ 02081A0C 001086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r6]                 @ 02081A10 002096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, fp                   @ 02081A14 0b10a0e1
    bic      r2, r2, #0x1f00          @ 02081A18 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02081A1C 1f2c82e3
    str      r2, [r6]                 @ 02081A20 002086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r8]                 @ 02081A24 002098e5 | HW: Engine B display regs
    mov      r5, #2                   @ 02081A28 0250a0e3
    bic      r2, r2, #0x1f00          @ 02081A2C 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02081A30 1f2c82e3
    str      r2, [r8]                 @ 02081A34 002088e5 | HW: Engine B display regs
    ldrh     sl, [r6, #0xa]           @ 02081A38 baa0d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r2, r5                   @ 02081A3C 0520a0e1
    mov      r3, sb                   @ 02081A40 0930a0e1
    and      sl, sl, #0x43            @ 02081A44 43a00ae2
    orr      sl, sl, ip               @ 02081A48 0ca08ae1
    strh     sl, [r6, #0xa]           @ 02081A4C baa0c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     sl, [r6, #0xc]           @ 02081A50 bca0d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      sl, sl, #0x43            @ 02081A54 43a00ae2
    orr      sl, sl, lr               @ 02081A58 0ea08ae1
    strh     sl, [r6, #0xc]           @ 02081A5C bca0c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     sl, [r6, #0xe]           @ 02081A60 bea0d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      sl, sl, #0x43            @ 02081A64 43a00ae2
    orr      sl, sl, #0x20c           @ 02081A68 83af8ae3
    orr      sl, sl, #0x4400          @ 02081A6C 11ab8ae3
    strh     sl, [r6, #0xe]           @ 02081A70 bea0c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r7, [sp]                 @ 02081A74 00708de5
    bl       sub_0207FC98             @ 02081A78 86f8ffeb
    ldrh     r1, [r8, #8]             @ 02081A7C b810d8e1 | HW: Engine B display regs
    sub      r4, r4, #0x4200          @ 02081A80 424c44e2
    mov      r0, fp                   @ 02081A84 0b00a0e1
    and      r1, r1, #0x43            @ 02081A88 431001e2
    orr      r1, r1, #4               @ 02081A8C 041081e3
    strh     r1, [r8, #8]             @ 02081A90 b810c8e1 | HW: Engine B display regs
    ldrh     r3, [r8, #0xa]           @ 02081A94 ba30d8e1 | HW: Engine B display regs
    mov      r1, sb                   @ 02081A98 0910a0e1
    mov      r2, fp                   @ 02081A9C 0b20a0e1
    and      r3, r3, #0x43            @ 02081AA0 433003e2
    orr      r3, r3, #0x208           @ 02081AA4 823f83e3
    strh     r3, [r8, #0xa]           @ 02081AA8 ba30c8e1 | HW: Engine B display regs
    ldrh     sl, [r8, #0xc]           @ 02081AAC bca0d8e1 | HW: Engine B display regs
    mov      r3, r5                   @ 02081AB0 0530a0e1
    and      r5, sl, #0x43            @ 02081AB4 43500ae2
    orr      r4, r5, r4               @ 02081AB8 044085e1
    strh     r4, [r8, #0xc]           @ 02081ABC bc40c8e1 | HW: Engine B display regs
    ldrh     r4, [r8, #0xe]           @ 02081AC0 be40d8e1 | HW: Engine B display regs
    and      r4, r4, #0x43            @ 02081AC4 434004e2
    orr      r4, r4, #0x610           @ 02081AC8 614e84e3
    strh     r4, [r8, #0xe]           @ 02081ACC be40c8e1 | HW: Engine B display regs
    str      r7, [sp]                 @ 02081AD0 00708de5
    bl       sub_0207FC98             @ 02081AD4 6ff8ffeb
    bl       thunk_0207CAD4           @ 02081AD8 fdebffeb
    mov      r0, sb                   @ 02081ADC 0900a0e1
    mov      r1, #0x400               @ 02081AE0 011ba0e3
    bl       sub_02081108             @ 02081AE4 87fdffeb
    bl       display_02081264         @ 02081AE8 ddfdffeb
    bl       sub_02080930             @ 02081AEC 8ffbffeb
    mov      r0, #0x10000             @ 02081AF0 0108a0e3
    bl       sub_02080AA4             @ 02081AF4 eafbffeb
    mov      r4, #0xf                 @ 02081AF8 0f40a0e3
    mov      r0, r4                   @ 02081AFC 0400a0e1
    bl       sub_02080CBC             @ 02081B00 6dfcffeb
    mov      r0, r4                   @ 02081B04 0400a0e1
    bl       sub_02080D1C             @ 02081B08 83fcffeb
    mov      r1, fp                   @ 02081B0C 0b10a0e1
    ldrh     r3, [r6, #0x60]          @ 02081B10 b036d6e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    add      r0, r6, #0x50            @ 02081B14 500086e2 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r2, #0x2e                @ 02081B18 2e20a0e3
    bic      r3, r3, #0x3000          @ 02081B1C 033ac3e3
    orr      r3, r3, #8               @ 02081B20 083083e3
    strh     r3, [r6, #0x60]          @ 02081B24 b036c6e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    str      sb, [sp]                 @ 02081B28 00908de5
    mov      r3, sb                   @ 02081B2C 0930a0e1
    bl       sub_02001B04             @ 02081B30 f3fffdeb
    bl       sub_02084714             @ 02081B34 f60a00eb
    bl       sub_020868C8             @ 02081B38 621300eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02081B3C f88fbde8
    .word    0x04000304          @ 02081B40 | HW: POSTFLG/POWCNT
    .word    0x04001000          @ 02081B44 | HW: Engine B display regs
    .word    0xFFCFFFEF          @ 02081B48
    .word    0x0000460C          @ 02081B4C

@ ======================================================================
@ display_02081B50  [arm]  addr=0x02081B50 size=0x24  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02086958, sub_020813D4, sub_02080D50, sub_02080DA4, sub_02080B48, sub_02080A14
@   - Called from 0 known site(s)
@ ======================================================================
display_02081B50:
    .arm
    push     {r3, lr}                 @ 02081B50 08402de9
    bl       sub_02084860             @ 02081B54 410b00eb
    bl       sub_02086958             @ 02081B58 7e1300eb
    bl       sub_020813D4             @ 02081B5C 1cfeffeb
    bl       sub_02080D50             @ 02081B60 7afcffeb
    bl       sub_02080DA4             @ 02081B64 8efcffeb
    bl       sub_02080B48             @ 02081B68 f6fbffeb
    bl       sub_02080A14             @ 02081B6C a8fbffeb
    pop      {r3, pc}                 @ 02081B70 0880bde8

@ ======================================================================
@ display_02081B74  [arm]  addr=0x02081B74 size=0x238  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02081B74:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02081B74 f84f2de9
    ldr      r2, [pc, #0x218]         @ 02081B78 18229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02081B7C 01a0a0e3
    ldrh     r1, [r2]                 @ 02081B80 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02081B84 0a00a0e1
    bic      r1, r1, #0x8000          @ 02081B88 0219c1e3
    strh     r1, [r2]                 @ 02081B8C b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02081B90 d606feeb
    mov      r4, #4                   @ 02081B94 0440a0e3
    mov      r0, r4                   @ 02081B98 0400a0e1
    bl       vram_02003FD4            @ 02081B9C 0c09feeb
    mov      sb, #2                   @ 02081BA0 0290a0e3
    mov      r0, sb                   @ 02081BA4 0900a0e1
    bl       vram_020038F4            @ 02081BA8 5107feeb
    mov      r0, #8                   @ 02081BAC 0800a0e3
    bl       vram_02004070            @ 02081BB0 2e09feeb
    mov      r0, sl                   @ 02081BB4 0a00a0e1
    mov      fp, #0                   @ 02081BB8 00b0a0e3
    mov      r1, fp                   @ 02081BBC 0b10a0e1
    mov      r2, fp                   @ 02081BC0 0b20a0e1
    bl       display_020019B8         @ 02081BC4 7bfffdeb
    mov      r0, fp                   @ 02081BC8 0b00a0e1
    bl       display_02001A20         @ 02081BCC 93fffdeb
    mov      r8, #0x4000000           @ 02081BD0 0183a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r8]                 @ 02081BD4 000098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [pc, #0x1bc]         @ 02081BD8 bc119fe5
    add      r7, r8, #0x1000          @ 02081BDC 017a88e2 | HW: Engine B display regs
    and      r0, r0, r1               @ 02081BE0 010000e0
    orr      r0, r0, #0x10            @ 02081BE4 100080e3
    orr      r0, r0, #0x200000        @ 02081BE8 020680e3
    str      r0, [r8]                 @ 02081BEC 000088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 02081BF0 002097e5 | HW: Engine B display regs
    mov      r0, #0x40                @ 02081BF4 4000a0e3
    and      r1, r2, r1               @ 02081BF8 011002e0
    orr      r1, r1, #0x10            @ 02081BFC 101081e3
    orr      r1, r1, #0x200000        @ 02081C00 021681e3
    str      r1, [r7]                 @ 02081C04 001087e5 | HW: Engine B display regs
    bl       display_02003A24         @ 02081C08 8507feeb
    mov      r0, #0x20                @ 02081C0C 2000a0e3
    bl       display_02003B1C         @ 02081C10 c107feeb
    mov      r0, #0x80                @ 02081C14 8000a0e3
    bl       display_020040E0         @ 02081C18 3009feeb
    mov      r6, #0x100               @ 02081C1C 016ca0e3
    mov      r0, r6                   @ 02081C20 0600a0e1
    bl       display_02004160         @ 02081C24 4d09feeb
    add      r0, r4, #0x6000          @ 02081C28 060a84e2
    ldr      r1, [r8]                 @ 02081C2C 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x168]         @ 02081C30 68419fe5
    bic      r1, r1, #0x38000000      @ 02081C34 0e13c1e3
    str      r1, [r8]                 @ 02081C38 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r8]                 @ 02081C3C 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r5, [pc, #0x15c]         @ 02081C40 5c519fe5
    bic      r1, r1, #0x7000000       @ 02081C44 0714c1e3
    str      r1, [r8]                 @ 02081C48 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r8]                 @ 02081C4C 002098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r5, #0x204           @ 02081C50 811f85e2
    bic      r2, r2, #0x1f00          @ 02081C54 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02081C58 1f2c82e3
    str      r2, [r8]                 @ 02081C5C 002088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 02081C60 002097e5 | HW: Engine B display regs
    bic      r2, r2, #0x1f00          @ 02081C64 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02081C68 1f2c82e3
    str      r2, [r7]                 @ 02081C6C 002087e5 | HW: Engine B display regs
    ldrh     r2, [r8, #8]             @ 02081C70 b820d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r2, r2, #0x43            @ 02081C74 432002e2
    orr      r0, r2, r0               @ 02081C78 000082e1
    strh     r0, [r8, #8]             @ 02081C7C b800c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xa]           @ 02081C80 ba00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081C84 430000e2
    orr      r0, r0, #0x20c           @ 02081C88 830f80e3
    orr      r0, r0, #0xa000          @ 02081C8C 0a0a80e3
    strh     r0, [r8, #0xa]           @ 02081C90 ba00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xc]           @ 02081C94 bc00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081C98 430000e2
    orr      r0, r0, #0x14            @ 02081C9C 140080e3
    orr      r0, r0, #0x4400          @ 02081CA0 110b80e3
    strh     r0, [r8, #0xc]           @ 02081CA4 bc00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xe]           @ 02081CA8 be00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081CAC 430000e2
    orr      r0, r0, r1               @ 02081CB0 010080e1
    strh     r0, [r8, #0xe]           @ 02081CB4 be00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r7, #3                   @ 02081CB8 0370a0e3
    mov      r0, fp                   @ 02081CBC 0b00a0e1
    mov      r1, fp                   @ 02081CC0 0b10a0e1
    mov      r2, sl                   @ 02081CC4 0a20a0e1
    mov      r3, sb                   @ 02081CC8 0930a0e1
    str      r7, [sp]                 @ 02081CCC 00708de5
    bl       sub_0207FC98             @ 02081CD0 f0f7ffeb
    ldr      r8, [pc, #0xcc]          @ 02081CD4 cc809fe5 | HW: Engine B display regs
    sub      r0, r5, #0x410           @ 02081CD8 410e45e2
    ldrh     r2, [r8]                 @ 02081CDC b020d8e1 | HW: Engine B display regs
    sub      r1, r4, #0x2000          @ 02081CE0 021a44e2
    mov      r3, sb                   @ 02081CE4 0930a0e1
    and      r2, r2, #0x43            @ 02081CE8 432002e2
    orr      r0, r2, r0               @ 02081CEC 000082e1
    strh     r0, [r8]                 @ 02081CF0 b000c8e1 | HW: Engine B display regs
    ldrh     r2, [r8, #2]             @ 02081CF4 b220d8e1 | HW: Engine B display regs
    add      r4, r5, #0x204           @ 02081CF8 814f85e2
    mov      r0, sl                   @ 02081CFC 0a00a0e1
    and      r2, r2, #0x43            @ 02081D00 432002e2
    orr      r1, r2, r1               @ 02081D04 011082e1
    strh     r1, [r8, #2]             @ 02081D08 b210c8e1 | HW: Engine B display regs
    ldrh     sb, [r8, #4]             @ 02081D0C b490d8e1 | HW: Engine B display regs
    mov      r1, fp                   @ 02081D10 0b10a0e1
    mov      r2, sl                   @ 02081D14 0a20a0e1
    and      sb, sb, #0x43            @ 02081D18 439009e2
    orr      r5, sb, r5               @ 02081D1C 055089e1
    strh     r5, [r8, #4]             @ 02081D20 b450c8e1 | HW: Engine B display regs
    ldrh     r5, [r8, #6]             @ 02081D24 b650d8e1 | HW: Engine B display regs
    and      r5, r5, #0x43            @ 02081D28 435005e2
    orr      r4, r5, r4               @ 02081D2C 044085e1
    strh     r4, [r8, #6]             @ 02081D30 b640c8e1 | HW: Engine B display regs
    str      r7, [sp]                 @ 02081D34 00708de5
    bl       sub_0207FC98             @ 02081D38 d6f7ffeb
    bl       thunk_0207CAD4           @ 02081D3C 64ebffeb
    mov      r0, fp                   @ 02081D40 0b00a0e1
    mov      r1, r6                   @ 02081D44 0610a0e1
    bl       sub_020810BC             @ 02081D48 dbfcffeb
    mov      r4, #0x300               @ 02081D4C 034ca0e3
    mov      r0, sl                   @ 02081D50 0a00a0e1
    mov      r1, r4                   @ 02081D54 0410a0e1
    bl       sub_020810BC             @ 02081D58 d7fcffeb
    bl       display_02081154         @ 02081D5C fcfcffeb
    mov      r0, fp                   @ 02081D60 0b00a0e1
    mov      r1, r6                   @ 02081D64 0610a0e1
    bl       sub_02081108             @ 02081D68 e6fcffeb
    mov      r0, sl                   @ 02081D6C 0a00a0e1
    mov      r1, r4                   @ 02081D70 0410a0e1
    bl       sub_02081108             @ 02081D74 e3fcffeb
    bl       display_02081264         @ 02081D78 39fdffeb
    mov      r4, #0xf                 @ 02081D7C 0f40a0e3
    mov      r0, r4                   @ 02081D80 0400a0e1
    bl       sub_02080CBC             @ 02081D84 ccfbffeb
    mov      r0, r4                   @ 02081D88 0400a0e1
    bl       sub_02080D1C             @ 02081D8C e2fbffeb
    bl       sub_02084714             @ 02081D90 5f0a00eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02081D94 f88fbde8
    .word    0x04000304          @ 02081D98 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02081D9C
    .word    0x0000A20C          @ 02081DA0
    .word    0x00004414          @ 02081DA4
    .word    0x04001008          @ 02081DA8 | HW: Engine B display regs

@ ======================================================================
@ display_02081DAC  [arm]  addr=0x02081DAC size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02081DAC:
    .arm
    push     {r3, lr}                 @ 02081DAC 08402de9
    bl       sub_02084860             @ 02081DB0 aa0a00eb
    bl       sub_02081378             @ 02081DB4 6ffdffeb
    bl       sub_020813D4             @ 02081DB8 85fdffeb
    bl       sub_02080D50             @ 02081DBC e3fbffeb
    bl       sub_02080DA4             @ 02081DC0 f7fbffeb
    pop      {r3, pc}                 @ 02081DC4 0880bde8

@ ======================================================================
@ display_02081DC8  [arm]  addr=0x02081DC8 size=0x220  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02081DC8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02081DC8 f84f2de9
    ldr      r2, [pc, #0x204]         @ 02081DCC 04229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02081DD0 01a0a0e3
    ldrh     r1, [r2]                 @ 02081DD4 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02081DD8 0a00a0e1
    orr      r1, r1, #0x8000          @ 02081DDC 021981e3
    strh     r1, [r2]                 @ 02081DE0 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02081DE4 4106feeb
    mov      sb, #4                   @ 02081DE8 0490a0e3
    mov      r0, sb                   @ 02081DEC 0900a0e1
    bl       vram_02003FD4            @ 02081DF0 7708feeb
    mov      r8, #2                   @ 02081DF4 0280a0e3
    mov      r0, r8                   @ 02081DF8 0800a0e1
    bl       vram_020038F4            @ 02081DFC bc06feeb
    mov      r7, #8                   @ 02081E00 0870a0e3
    mov      r0, r7                   @ 02081E04 0700a0e1
    bl       vram_02004070            @ 02081E08 9808feeb
    mov      r0, sl                   @ 02081E0C 0a00a0e1
    mov      fp, #0                   @ 02081E10 00b0a0e3
    mov      r1, fp                   @ 02081E14 0b10a0e1
    mov      r2, fp                   @ 02081E18 0b20a0e1
    bl       display_020019B8         @ 02081E1C e5fefdeb
    mov      r0, fp                   @ 02081E20 0b00a0e1
    bl       display_02001A20         @ 02081E24 fdfefdeb
    mov      r6, #0x4000000           @ 02081E28 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 02081E2C 001096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a4]         @ 02081E30 a4019fe5
    add      r5, r6, #0x1000          @ 02081E34 015a86e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02081E38 001001e0
    orr      r1, r1, #0x10            @ 02081E3C 101081e3
    orr      r1, r1, #0x200000        @ 02081E40 021681e3
    str      r1, [r6]                 @ 02081E44 001086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02081E48 001095e5 | HW: Engine B display regs
    mov      r4, #0x10                @ 02081E4C 1040a0e3
    and      r0, r1, r0               @ 02081E50 000001e0
    orr      r0, r0, #0x10            @ 02081E54 100080e3
    orr      r0, r0, #0x200000        @ 02081E58 020680e3
    str      r0, [r5]                 @ 02081E5C 000085e5 | HW: Engine B display regs
    mov      r0, r4                   @ 02081E60 0400a0e1
    bl       display_02003A24         @ 02081E64 ee06feeb
    mov      r0, #0x20                @ 02081E68 2000a0e3
    bl       display_02003B1C         @ 02081E6C 2a07feeb
    mov      r0, #0x80                @ 02081E70 8000a0e3
    bl       display_020040E0         @ 02081E74 9908feeb
    mov      r0, #0x100               @ 02081E78 010ca0e3
    bl       display_02004160         @ 02081E7C b708feeb
    add      r1, r7, #0x4200          @ 02081E80 421c87e2
    sub      r3, r4, #0xfc000002      @ 02081E84 bf3344e2
    ldr      r2, [r6]                 @ 02081E88 002096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, sb, #0x4000          @ 02081E8C 010989e2
    bic      r2, r2, #0x38000000      @ 02081E90 0e23c2e3
    str      r2, [r6]                 @ 02081E94 002086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r6]                 @ 02081E98 002096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x13c]         @ 02081E9C 3c419fe5
    bic      r2, r2, #0x7000000       @ 02081EA0 0724c2e3
    str      r2, [r6]                 @ 02081EA4 002086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r7, [r6]                 @ 02081EA8 007096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r4, #0x284           @ 02081EAC a12f84e2
    bic      r7, r7, #0x1f00          @ 02081EB0 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02081EB4 1f7c87e3
    str      r7, [r6]                 @ 02081EB8 007086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r7, [r5]                 @ 02081EBC 007095e5 | HW: Engine B display regs
    bic      r7, r7, #0x1f00          @ 02081EC0 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02081EC4 1f7c87e3
    str      r7, [r5]                 @ 02081EC8 007085e5 | HW: Engine B display regs
    ldrh     r5, [r6, #8]             @ 02081ECC b850d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r5, r5, #0x43            @ 02081ED0 435005e2
    orr      r0, r5, r0               @ 02081ED4 000085e1
    strh     r0, [r6, #8]             @ 02081ED8 b800c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xa]           @ 02081EDC ba00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081EE0 430000e2
    orr      r0, r0, r1               @ 02081EE4 010080e1
    strh     r0, [r6, #0xa]           @ 02081EE8 ba00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xc]           @ 02081EEC bc00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02081EF0 430000e2
    orr      r0, r0, #0xc             @ 02081EF4 0c0080e3
    orr      r0, r0, #0x4400          @ 02081EF8 110b80e3
    strh     r0, [r6, #0xc]           @ 02081EFC bc00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02081F00 b000d3e1
    and      r0, r0, #0x43            @ 02081F04 430000e2
    orr      r0, r0, r2               @ 02081F08 020080e1
    strh     r0, [r3]                 @ 02081F0C b000c3e1
    mov      r6, #3                   @ 02081F10 0360a0e3
    mov      r0, fp                   @ 02081F14 0b00a0e1
    mov      r1, fp                   @ 02081F18 0b10a0e1
    mov      r2, sl                   @ 02081F1C 0a20a0e1
    mov      r3, r8                   @ 02081F20 0830a0e1
    str      r6, [sp]                 @ 02081F24 00608de5
    bl       sub_0207FC98             @ 02081F28 5af7ffeb
    ldr      r5, [pc, #0xb0]          @ 02081F2C b0509fe5 | HW: Engine B display regs
    add      r0, sb, #0x4000          @ 02081F30 010989e2
    ldrh     r2, [r5]                 @ 02081F34 b020d5e1 | HW: Engine B display regs
    sub      r1, r4, #0x204           @ 02081F38 811f44e2
    add      r7, r4, #0x284           @ 02081F3C a17f84e2
    and      r2, r2, #0x43            @ 02081F40 432002e2
    orr      r0, r2, r0               @ 02081F44 000082e1
    strh     r0, [r5]                 @ 02081F48 b000c5e1 | HW: Engine B display regs
    ldrh     r3, [r5, #2]             @ 02081F4C b230d5e1 | HW: Engine B display regs
    mov      r0, sl                   @ 02081F50 0a00a0e1
    mov      r2, sl                   @ 02081F54 0a20a0e1
    and      r3, r3, #0x43            @ 02081F58 433003e2
    orr      r1, r3, r1               @ 02081F5C 011083e1
    strh     r1, [r5, #2]             @ 02081F60 b210c5e1 | HW: Engine B display regs
    ldrh     sb, [r5, #4]             @ 02081F64 b490d5e1 | HW: Engine B display regs
    mov      r1, fp                   @ 02081F68 0b10a0e1
    mov      r3, r8                   @ 02081F6C 0830a0e1
    and      r8, sb, #0x43            @ 02081F70 438009e2
    orr      r4, r8, r4               @ 02081F74 044088e1
    strh     r4, [r5, #4]             @ 02081F78 b440c5e1 | HW: Engine B display regs
    ldrh     r4, [r5, #6]             @ 02081F7C b640d5e1 | HW: Engine B display regs
    and      r4, r4, #0x43            @ 02081F80 434004e2
    orr      r4, r4, r7               @ 02081F84 074084e1
    strh     r4, [r5, #6]             @ 02081F88 b640c5e1 | HW: Engine B display regs
    str      r6, [sp]                 @ 02081F8C 00608de5
    bl       sub_0207FC98             @ 02081F90 40f7ffeb
    bl       thunk_0207CAD4           @ 02081F94 ceeaffeb
    mov      r4, #0x400               @ 02081F98 014ba0e3
    mov      r0, fp                   @ 02081F9C 0b00a0e1
    mov      r1, r4                   @ 02081FA0 0410a0e1
    bl       sub_020810BC             @ 02081FA4 44fcffeb
    bl       display_02081154         @ 02081FA8 69fcffeb
    mov      r0, fp                   @ 02081FAC 0b00a0e1
    mov      r1, r4                   @ 02081FB0 0410a0e1
    bl       sub_02081108             @ 02081FB4 53fcffeb
    bl       display_02081264         @ 02081FB8 a9fcffeb
    mov      r4, #0xf                 @ 02081FBC 0f40a0e3
    mov      r0, r4                   @ 02081FC0 0400a0e1
    bl       sub_02080CBC             @ 02081FC4 3cfbffeb
    mov      r0, r4                   @ 02081FC8 0400a0e1
    bl       sub_02080D1C             @ 02081FCC 52fbffeb
    bl       sub_02084714             @ 02081FD0 cf0900eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02081FD4 f88fbde8
    .word    0x04000304          @ 02081FD8 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02081FDC
    .word    0x0000440C          @ 02081FE0
    .word    0x04001008          @ 02081FE4 | HW: Engine B display regs

@ ======================================================================
@ display_02081FE8  [arm]  addr=0x02081FE8 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02081FE8:
    .arm
    push     {r3, lr}                 @ 02081FE8 08402de9
    bl       sub_02084860             @ 02081FEC 1b0a00eb
    bl       sub_02081378             @ 02081FF0 e0fcffeb
    bl       sub_020813D4             @ 02081FF4 f6fcffeb
    bl       sub_02080D50             @ 02081FF8 54fbffeb
    bl       sub_02080DA4             @ 02081FFC 68fbffeb
    pop      {r3, pc}                 @ 02082000 0880bde8

@ ======================================================================
@ display_02082004  [arm]  addr=0x02082004 size=0x224  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082004:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082004 f84f2de9
    ldr      r2, [pc, #0x208]         @ 02082008 08229fe5 | HW: POSTFLG/POWCNT
    mov      sb, #1                   @ 0208200C 0190a0e3
    ldrh     r1, [r2]                 @ 02082010 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sb                   @ 02082014 0900a0e1
    orr      r1, r1, #0x8000          @ 02082018 021981e3
    strh     r1, [r2]                 @ 0208201C b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082020 b205feeb
    mov      r8, #4                   @ 02082024 0480a0e3
    mov      r0, r8                   @ 02082028 0800a0e1
    bl       vram_02003FD4            @ 0208202C e807feeb
    mov      r7, #2                   @ 02082030 0270a0e3
    mov      r0, r7                   @ 02082034 0700a0e1
    bl       vram_020038F4            @ 02082038 2d06feeb
    mov      r6, #8                   @ 0208203C 0860a0e3
    mov      r0, r6                   @ 02082040 0600a0e1
    bl       vram_02004070            @ 02082044 0908feeb
    mov      r0, sb                   @ 02082048 0900a0e1
    mov      fp, #0                   @ 0208204C 00b0a0e3
    mov      r1, fp                   @ 02082050 0b10a0e1
    mov      r2, fp                   @ 02082054 0b20a0e1
    bl       display_020019B8         @ 02082058 56fefdeb
    mov      r0, fp                   @ 0208205C 0b00a0e1
    bl       display_02001A20         @ 02082060 6efefdeb
    mov      r5, #0x4000000           @ 02082064 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02082068 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a8]         @ 0208206C a8019fe5
    add      sl, r5, #0x1000          @ 02082070 01aa85e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02082074 001001e0
    orr      r1, r1, #0x10            @ 02082078 101081e3
    orr      r1, r1, #0x200000        @ 0208207C 021681e3
    str      r1, [r5]                 @ 02082080 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [sl]                 @ 02082084 00109ae5 | HW: Engine B display regs
    mov      r4, #0x10                @ 02082088 1040a0e3
    and      r0, r1, r0               @ 0208208C 000001e0
    orr      r0, r0, #0x10            @ 02082090 100080e3
    orr      r0, r0, #0x200000        @ 02082094 020680e3
    str      r0, [sl]                 @ 02082098 00008ae5 | HW: Engine B display regs
    mov      r0, r4                   @ 0208209C 0400a0e1
    bl       display_02003A24         @ 020820A0 5f06feeb
    mov      r0, #0x20                @ 020820A4 2000a0e3
    bl       display_02003B1C         @ 020820A8 9b06feeb
    mov      r0, #0x80                @ 020820AC 8000a0e3
    bl       display_020040E0         @ 020820B0 0a08feeb
    mov      r0, #0x100               @ 020820B4 010ca0e3
    bl       display_02004160         @ 020820B8 2808feeb
    ldr      r0, [r5]                 @ 020820BC 000095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r8, #0x4000          @ 020820C0 011988e2
    bic      r0, r0, #0x38000000      @ 020820C4 0e03c0e3
    str      r0, [r5]                 @ 020820C8 000085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r5]                 @ 020820CC 000095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r6, #0x4200          @ 020820D0 422c86e2
    bic      r0, r0, #0x7000000       @ 020820D4 0704c0e3
    str      r0, [r5]                 @ 020820D8 000085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r5]                 @ 020820DC 000095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r3, r4, #0x4400          @ 020820E0 113b84e2
    bic      r0, r0, #0x1f00          @ 020820E4 1f0cc0e3
    orr      r0, r0, #0x1f00          @ 020820E8 1f0c80e3
    str      r0, [r5]                 @ 020820EC 000085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      ip, [sl]                 @ 020820F0 00c09ae5 | HW: Engine B display regs
    sub      r0, r4, #0xfc000002      @ 020820F4 bf0344e2
    bic      ip, ip, #0x1f00          @ 020820F8 1fcccce3
    orr      ip, ip, #0x1f00          @ 020820FC 1fcc8ce3
    str      ip, [sl]                 @ 02082100 00c08ae5 | HW: Engine B display regs
    ldrh     ip, [r5, #8]             @ 02082104 b8c0d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x110]         @ 02082108 10a19fe5
    and      ip, ip, #0x43            @ 0208210C 43c00ce2
    orr      r1, ip, r1               @ 02082110 01108ce1
    strh     r1, [r5, #8]             @ 02082114 b810c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r5, #0xa]           @ 02082118 ba10d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r1, r1, #0x43            @ 0208211C 431001e2
    orr      r1, r1, r2               @ 02082120 021081e1
    strh     r1, [r5, #0xa]           @ 02082124 ba10c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r5, #0xc]           @ 02082128 bc10d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r1, r1, #0x43            @ 0208212C 431001e2
    orr      r1, r1, r3               @ 02082130 031081e1
    strh     r1, [r5, #0xc]           @ 02082134 bc10c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r0]                 @ 02082138 b010d0e1
    and      r1, r1, #0x43            @ 0208213C 431001e2
    orr      r1, r1, #0x298           @ 02082140 a61f81e3
    orr      r1, r1, #0x4400          @ 02082144 111b81e3
    strh     r1, [r0]                 @ 02082148 b010c0e1
    mov      r5, #3                   @ 0208214C 0350a0e3
    mov      r0, fp                   @ 02082150 0b00a0e1
    mov      r1, fp                   @ 02082154 0b10a0e1
    mov      r2, sb                   @ 02082158 0920a0e1
    mov      r3, r7                   @ 0208215C 0730a0e1
    str      r5, [sp]                 @ 02082160 00508de5
    bl       sub_0207FC98             @ 02082164 cbf6ffeb
    ldr      ip, [pc, #0xb4]          @ 02082168 b4c09fe5 | HW: Engine B display regs
    add      r0, r8, #0x4000          @ 0208216C 010988e2
    ldrh     r2, [ip]                 @ 02082170 b020dce1 | HW: Engine B display regs
    add      r1, r6, #0x8200          @ 02082174 821c86e2
    add      r3, r4, #0x8400          @ 02082178 213b84e2
    and      r2, r2, #0x43            @ 0208217C 432002e2
    orr      r0, r2, r0               @ 02082180 000082e1
    strh     r0, [ip]                 @ 02082184 b000cce1 | HW: Engine B display regs
    ldrh     r2, [ip, #2]             @ 02082188 b220dce1 | HW: Engine B display regs
    add      r4, sl, #0x3f80          @ 0208218C fe4d8ae2
    mov      r0, sb                   @ 02082190 0900a0e1
    and      r2, r2, #0x43            @ 02082194 432002e2
    orr      r1, r2, r1               @ 02082198 011082e1
    strh     r1, [ip, #2]             @ 0208219C b210cce1 | HW: Engine B display regs
    ldrh     r6, [ip, #4]             @ 020821A0 b460dce1 | HW: Engine B display regs
    mov      r1, fp                   @ 020821A4 0b10a0e1
    mov      r2, sb                   @ 020821A8 0920a0e1
    and      r6, r6, #0x43            @ 020821AC 436006e2
    orr      r3, r6, r3               @ 020821B0 033086e1
    strh     r3, [ip, #4]             @ 020821B4 b430cce1 | HW: Engine B display regs
    ldrh     r6, [ip, #6]             @ 020821B8 b660dce1 | HW: Engine B display regs
    mov      r3, r7                   @ 020821BC 0730a0e1
    and      r6, r6, #0x43            @ 020821C0 436006e2
    orr      r4, r6, r4               @ 020821C4 044086e1
    strh     r4, [ip, #6]             @ 020821C8 b640cce1 | HW: Engine B display regs
    str      r5, [sp]                 @ 020821CC 00508de5
    bl       sub_0207FC98             @ 020821D0 b0f6ffeb
    bl       thunk_0207CAD4           @ 020821D4 3eeaffeb
    mov      r4, #0x400               @ 020821D8 014ba0e3
    mov      r0, fp                   @ 020821DC 0b00a0e1
    mov      r1, r4                   @ 020821E0 0410a0e1
    bl       sub_020810BC             @ 020821E4 b4fbffeb
    bl       display_02081154         @ 020821E8 d9fbffeb
    mov      r0, fp                   @ 020821EC 0b00a0e1
    mov      r1, r4                   @ 020821F0 0410a0e1
    bl       sub_02081108             @ 020821F4 c3fbffeb
    bl       display_02081264         @ 020821F8 19fcffeb
    mov      r4, #0xf                 @ 020821FC 0f40a0e3
    mov      r0, r4                   @ 02082200 0400a0e1
    bl       sub_02080CBC             @ 02082204 acfaffeb
    mov      r0, r4                   @ 02082208 0400a0e1
    bl       sub_02080D1C             @ 0208220C c2faffeb
    bl       sub_02084714             @ 02082210 3f0900eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082214 f88fbde8
    .word    0x04000304          @ 02082218 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 0208221C
    .word    0x00004698          @ 02082220
    .word    0x04001008          @ 02082224 | HW: Engine B display regs

@ ======================================================================
@ display_02082228  [arm]  addr=0x02082228 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02082228:
    .arm
    push     {r3, lr}                 @ 02082228 08402de9
    bl       sub_02084860             @ 0208222C 8b0900eb
    bl       sub_02081378             @ 02082230 50fcffeb
    bl       sub_020813D4             @ 02082234 66fcffeb
    bl       sub_02080D50             @ 02082238 c4faffeb
    bl       sub_02080DA4             @ 0208223C d8faffeb
    pop      {r3, pc}                 @ 02082240 0880bde8

@ ======================================================================
@ display_02082244  [arm]  addr=0x02082244 size=0x218  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082244:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082244 f84f2de9
    ldr      r2, [pc, #0x1f8]         @ 02082248 f8219fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 0208224C 01a0a0e3
    ldrh     r1, [r2]                 @ 02082250 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02082254 0a00a0e1
    bic      r1, r1, #0x8000          @ 02082258 0219c1e3
    strh     r1, [r2]                 @ 0208225C b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082260 2205feeb
    mov      r0, #4                   @ 02082264 0400a0e3
    bl       vram_02003FD4            @ 02082268 5907feeb
    mov      sb, #2                   @ 0208226C 0290a0e3
    mov      r0, sb                   @ 02082270 0900a0e1
    bl       vram_020038F4            @ 02082274 9e05feeb
    mov      r8, #8                   @ 02082278 0880a0e3
    mov      r0, r8                   @ 0208227C 0800a0e1
    bl       vram_02004070            @ 02082280 7a07feeb
    mov      r0, sl                   @ 02082284 0a00a0e1
    mov      fp, #0                   @ 02082288 00b0a0e3
    mov      r1, fp                   @ 0208228C 0b10a0e1
    mov      r2, fp                   @ 02082290 0b20a0e1
    bl       display_020019B8         @ 02082294 c7fdfdeb
    mov      r0, fp                   @ 02082298 0b00a0e1
    bl       display_02001A20         @ 0208229C dffdfdeb
    mov      r7, #0x4000000           @ 020822A0 0173a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r7]                 @ 020822A4 001097e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x19c]         @ 020822A8 9c019fe5
    add      r6, r7, #0x1000          @ 020822AC 016a87e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 020822B0 001001e0
    orr      r1, r1, #0x10            @ 020822B4 101081e3
    orr      r1, r1, #0x200000        @ 020822B8 021681e3
    str      r1, [r7]                 @ 020822BC 001087e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 020822C0 001096e5 | HW: Engine B display regs
    mov      r4, #0x10                @ 020822C4 1040a0e3
    and      r0, r1, r0               @ 020822C8 000001e0
    orr      r0, r0, #0x10            @ 020822CC 100080e3
    orr      r0, r0, #0x200000        @ 020822D0 020680e3
    str      r0, [r6]                 @ 020822D4 000086e5 | HW: Engine B display regs
    mov      r0, r4                   @ 020822D8 0400a0e1
    bl       display_02003A24         @ 020822DC d005feeb
    mov      r0, #0x20                @ 020822E0 2000a0e3
    bl       display_02003B1C         @ 020822E4 0c06feeb
    mov      r0, #0x80                @ 020822E8 8000a0e3
    bl       display_020040E0         @ 020822EC 7b07feeb
    mov      r0, #0x100               @ 020822F0 010ca0e3
    bl       display_02004160         @ 020822F4 9907feeb
    sub      r1, r4, #0xfc000002      @ 020822F8 bf1344e2
    ldr      r2, [r7]                 @ 020822FC 002097e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, r8, #0xc000          @ 02082300 030988e2
    bic      r2, r2, #0x38000000      @ 02082304 0e23c2e3
    str      r2, [r7]                 @ 02082308 002087e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 0208230C 002097e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x138]         @ 02082310 38419fe5
    bic      r2, r2, #0x7000000       @ 02082314 0724c2e3
    str      r2, [r7]                 @ 02082318 002087e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 0208231C 002097e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r5, [pc, #0x12c]         @ 02082320 2c519fe5
    bic      r2, r2, #0x1f00          @ 02082324 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02082328 1f2c82e3
    str      r2, [r7]                 @ 0208232C 002087e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r6]                 @ 02082330 002096e5 | HW: Engine B display regs
    bic      r2, r2, #0x1f00          @ 02082334 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02082338 1f2c82e3
    str      r2, [r6]                 @ 0208233C 002086e5 | HW: Engine B display regs
    ldrh     r2, [r7, #8]             @ 02082340 b820d7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r2, r2, #0x43            @ 02082344 432002e2
    orr      r0, r2, r0               @ 02082348 000082e1
    strh     r0, [r7, #8]             @ 0208234C b800c7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r7, #0xa]           @ 02082350 ba00d7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082354 430000e2
    orr      r0, r0, #0x410           @ 02082358 410e80e3
    strh     r0, [r7, #0xa]           @ 0208235C ba00c7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r7, #0xc]           @ 02082360 bc00d7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082364 430000e2
    orr      r0, r0, #0x14            @ 02082368 140080e3
    orr      r0, r0, #0x4800          @ 0208236C 120b80e3
    strh     r0, [r7, #0xc]           @ 02082370 bc00c7e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1]                 @ 02082374 b000d1e1
    and      r0, r0, #0x43            @ 02082378 430000e2
    orr      r0, r0, #0x18            @ 0208237C 180080e3
    orr      r0, r0, #0x4c00          @ 02082380 130b80e3
    strh     r0, [r1]                 @ 02082384 b000c1e1
    mov      r6, #3                   @ 02082388 0360a0e3
    mov      r0, fp                   @ 0208238C 0b00a0e1
    mov      r1, fp                   @ 02082390 0b10a0e1
    mov      r2, sb                   @ 02082394 0920a0e1
    mov      r3, r6                   @ 02082398 0630a0e1
    str      sl, [sp]                 @ 0208239C 00a08de5
    bl       sub_0207FC98             @ 020823A0 3cf6ffeb
    ldr      r7, [pc, #0xac]          @ 020823A4 ac709fe5 | HW: Engine B display regs
    add      r1, r8, #0xc000          @ 020823A8 031988e2
    ldrh     r3, [r7]                 @ 020823AC b030d7e1 | HW: Engine B display regs
    mov      r0, sl                   @ 020823B0 0a00a0e1
    mov      r2, sb                   @ 020823B4 0920a0e1
    and      r3, r3, #0x43            @ 020823B8 433003e2
    orr      r1, r3, r1               @ 020823BC 011083e1
    strh     r1, [r7]                 @ 020823C0 b010c7e1 | HW: Engine B display regs
    ldrh     r8, [r7, #2]             @ 020823C4 b280d7e1 | HW: Engine B display regs
    mov      r1, fp                   @ 020823C8 0b10a0e1
    mov      r3, r6                   @ 020823CC 0630a0e1
    and      r6, r8, #0x43            @ 020823D0 436008e2
    orr      r6, r6, #0x410           @ 020823D4 416e86e3
    strh     r6, [r7, #2]             @ 020823D8 b260c7e1 | HW: Engine B display regs
    ldrh     r6, [r7, #4]             @ 020823DC b460d7e1 | HW: Engine B display regs
    and      r6, r6, #0x43            @ 020823E0 436006e2
    orr      r4, r6, r4               @ 020823E4 044086e1
    strh     r4, [r7, #4]             @ 020823E8 b440c7e1 | HW: Engine B display regs
    ldrh     r4, [r7, #6]             @ 020823EC b640d7e1 | HW: Engine B display regs
    and      r4, r4, #0x43            @ 020823F0 434004e2
    orr      r4, r4, r5               @ 020823F4 054084e1
    strh     r4, [r7, #6]             @ 020823F8 b640c7e1 | HW: Engine B display regs
    str      sl, [sp]                 @ 020823FC 00a08de5
    bl       sub_0207FC98             @ 02082400 24f6ffeb
    bl       thunk_0207CAD4           @ 02082404 b2e9ffeb
    mov      r4, #0x400               @ 02082408 014ba0e3
    mov      r0, fp                   @ 0208240C 0b00a0e1
    mov      r1, r4                   @ 02082410 0410a0e1
    bl       sub_020810BC             @ 02082414 28fbffeb
    bl       display_02081154         @ 02082418 4dfbffeb
    mov      r0, fp                   @ 0208241C 0b00a0e1
    mov      r1, r4                   @ 02082420 0410a0e1
    bl       sub_02081108             @ 02082424 37fbffeb
    bl       display_02081264         @ 02082428 8dfbffeb
    mov      r4, #0xf                 @ 0208242C 0f40a0e3
    mov      r0, r4                   @ 02082430 0400a0e1
    bl       sub_02080CBC             @ 02082434 20faffeb
    mov      r0, r4                   @ 02082438 0400a0e1
    bl       sub_02080D1C             @ 0208243C 36faffeb
    bl       sub_02084714             @ 02082440 b30800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082444 f88fbde8
    .word    0x04000304          @ 02082448 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 0208244C
    .word    0x00004814          @ 02082450
    .word    0x00004C18          @ 02082454
    .word    0x04001008          @ 02082458 | HW: Engine B display regs

@ ======================================================================
@ display_0208245C  [arm]  addr=0x0208245C size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_0208245C:
    .arm
    push     {r3, lr}                 @ 0208245C 08402de9
    bl       sub_02084860             @ 02082460 fe0800eb
    bl       sub_02081378             @ 02082464 c3fbffeb
    bl       sub_020813D4             @ 02082468 d9fbffeb
    bl       sub_02080D50             @ 0208246C 37faffeb
    bl       sub_02080DA4             @ 02082470 4bfaffeb
    pop      {r3, pc}                 @ 02082474 0880bde8

@ ======================================================================
@ display_02082478  [arm]  addr=0x02082478 size=0x220  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082478:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082478 f84f2de9
    ldr      r2, [pc, #0x200]         @ 0208247C 00229fe5 | HW: POSTFLG/POWCNT
    mov      r8, #1                   @ 02082480 0180a0e3
    ldrh     r1, [r2]                 @ 02082484 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, r8                   @ 02082488 0800a0e1
    orr      r1, r1, #0x8000          @ 0208248C 021981e3
    strh     r1, [r2]                 @ 02082490 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082494 9504feeb
    mov      r0, #4                   @ 02082498 0400a0e3
    bl       vram_02003FD4            @ 0208249C cc06feeb
    mov      r7, #2                   @ 020824A0 0270a0e3
    mov      r0, r7                   @ 020824A4 0700a0e1
    bl       vram_020038F4            @ 020824A8 1105feeb
    mov      r6, #8                   @ 020824AC 0860a0e3
    mov      r0, r6                   @ 020824B0 0600a0e1
    bl       vram_02004070            @ 020824B4 ed06feeb
    mov      r0, r8                   @ 020824B8 0800a0e1
    mov      fp, #0                   @ 020824BC 00b0a0e3
    mov      r1, fp                   @ 020824C0 0b10a0e1
    mov      r2, fp                   @ 020824C4 0b20a0e1
    bl       display_020019B8         @ 020824C8 3afdfdeb
    mov      r0, fp                   @ 020824CC 0b00a0e1
    bl       display_02001A20         @ 020824D0 52fdfdeb
    mov      r5, #0x4000000           @ 020824D4 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 020824D8 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a4]         @ 020824DC a4019fe5
    add      sl, r5, #0x1000          @ 020824E0 01aa85e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 020824E4 001001e0
    orr      r1, r1, #0x10            @ 020824E8 101081e3
    orr      r1, r1, #0x200000        @ 020824EC 021681e3
    str      r1, [r5]                 @ 020824F0 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [sl]                 @ 020824F4 00109ae5 | HW: Engine B display regs
    mov      r4, #0x10                @ 020824F8 1040a0e3
    and      r0, r1, r0               @ 020824FC 000001e0
    orr      r0, r0, #0x10            @ 02082500 100080e3
    orr      r0, r0, #0x200000        @ 02082504 020680e3
    str      r0, [sl]                 @ 02082508 00008ae5 | HW: Engine B display regs
    mov      r0, r4                   @ 0208250C 0400a0e1
    bl       display_02003A24         @ 02082510 4305feeb
    mov      r0, #0x20                @ 02082514 2000a0e3
    bl       display_02003B1C         @ 02082518 7f05feeb
    mov      r0, #0x80                @ 0208251C 8000a0e3
    bl       display_020040E0         @ 02082520 ee06feeb
    mov      r0, #0x100               @ 02082524 010ca0e3
    bl       display_02004160         @ 02082528 0c07feeb
    ldr      r1, [r5]                 @ 0208252C 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, r6, #0xc000          @ 02082530 030986e2
    bic      r1, r1, #0x38000000      @ 02082534 0e13c1e3
    str      r1, [r5]                 @ 02082538 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 0208253C 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sb, [pc, #0x144]         @ 02082540 44919fe5
    bic      r1, r1, #0x7000000       @ 02082544 0714c1e3
    str      r1, [r5]                 @ 02082548 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r5]                 @ 0208254C 002095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r4, #0x4800          @ 02082550 121b84e2
    bic      r2, r2, #0x1f00          @ 02082554 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02082558 1f2c82e3
    str      r2, [r5]                 @ 0208255C 002085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [sl]                 @ 02082560 00309ae5 | HW: Engine B display regs
    sub      r2, r4, #0xfc000002      @ 02082564 bf2344e2
    bic      r3, r3, #0x1f00          @ 02082568 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 0208256C 1f3c83e3
    str      r3, [sl]                 @ 02082570 00308ae5 | HW: Engine B display regs
    ldrh     r3, [r5, #8]             @ 02082574 b830d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x110]         @ 02082578 10a19fe5
    and      r3, r3, #0x43            @ 0208257C 433003e2
    orr      r0, r3, r0               @ 02082580 000083e1
    strh     r0, [r5, #8]             @ 02082584 b800c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xa]           @ 02082588 ba00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 0208258C 430000e2
    orr      r0, r0, #0xc             @ 02082590 0c0080e3
    orr      r0, r0, #0x4400          @ 02082594 110b80e3
    strh     r0, [r5, #0xa]           @ 02082598 ba00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xc]           @ 0208259C bc00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020825A0 430000e2
    orr      r0, r0, r1               @ 020825A4 010080e1
    strh     r0, [r5, #0xc]           @ 020825A8 bc00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 020825AC b000d2e1
    and      r0, r0, #0x43            @ 020825B0 430000e2
    orr      r0, r0, #0x94            @ 020825B4 940080e3
    orr      r0, r0, #0xcc00          @ 020825B8 330b80e3
    strh     r0, [r2]                 @ 020825BC b000c2e1
    mov      r5, #3                   @ 020825C0 0350a0e3
    mov      r0, fp                   @ 020825C4 0b00a0e1
    mov      r1, fp                   @ 020825C8 0b10a0e1
    mov      r2, r8                   @ 020825CC 0820a0e1
    mov      r3, r7                   @ 020825D0 0730a0e1
    str      r5, [sp]                 @ 020825D4 00508de5
    bl       sub_0207FC98             @ 020825D8 aef5ffeb
    ldr      ip, [pc, #0xb0]          @ 020825DC b0c09fe5 | HW: Engine B display regs
    add      r0, r6, #0xc000          @ 020825E0 030986e2
    ldrh     r1, [ip]                 @ 020825E4 b010dce1 | HW: Engine B display regs
    add      r4, r4, #0x4800          @ 020825E8 124b84e2
    mov      r3, r7                   @ 020825EC 0730a0e1
    and      r1, r1, #0x43            @ 020825F0 431001e2
    orr      r0, r1, r0               @ 020825F4 000081e1
    strh     r0, [ip]                 @ 020825F8 b000cce1 | HW: Engine B display regs
    ldrh     r1, [ip, #2]             @ 020825FC b210dce1 | HW: Engine B display regs
    mov      r0, r8                   @ 02082600 0800a0e1
    mov      r2, r8                   @ 02082604 0820a0e1
    and      r1, r1, #0x43            @ 02082608 431001e2
    orr      r1, r1, sb               @ 0208260C 091081e1
    strh     r1, [ip, #2]             @ 02082610 b210cce1 | HW: Engine B display regs
    ldrh     r6, [ip, #4]             @ 02082614 b460dce1 | HW: Engine B display regs
    mov      r1, fp                   @ 02082618 0b10a0e1
    and      r6, r6, #0x43            @ 0208261C 436006e2
    orr      r4, r6, r4               @ 02082620 044086e1
    strh     r4, [ip, #4]             @ 02082624 b440cce1 | HW: Engine B display regs
    ldrh     r4, [ip, #6]             @ 02082628 b640dce1 | HW: Engine B display regs
    and      r4, r4, #0x43            @ 0208262C 434004e2
    orr      r4, r4, sl               @ 02082630 0a4084e1
    strh     r4, [ip, #6]             @ 02082634 b640cce1 | HW: Engine B display regs
    str      r5, [sp]                 @ 02082638 00508de5
    bl       sub_0207FC98             @ 0208263C 95f5ffeb
    bl       thunk_0207CAD4           @ 02082640 23e9ffeb
    mov      r4, #0x400               @ 02082644 014ba0e3
    mov      r0, fp                   @ 02082648 0b00a0e1
    mov      r1, r4                   @ 0208264C 0410a0e1
    bl       sub_020810BC             @ 02082650 99faffeb
    bl       display_02081154         @ 02082654 befaffeb
    mov      r0, fp                   @ 02082658 0b00a0e1
    mov      r1, r4                   @ 0208265C 0410a0e1
    bl       sub_02081108             @ 02082660 a8faffeb
    bl       display_02081264         @ 02082664 fefaffeb
    mov      r4, #0xf                 @ 02082668 0f40a0e3
    mov      r0, r4                   @ 0208266C 0400a0e1
    bl       sub_02080CBC             @ 02082670 91f9ffeb
    mov      r0, r4                   @ 02082674 0400a0e1
    bl       sub_02080D1C             @ 02082678 a7f9ffeb
    bl       sub_02084714             @ 0208267C 240800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082680 f88fbde8
    .word    0x04000304          @ 02082684 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02082688
    .word    0x0000440C          @ 0208268C
    .word    0x0000CC94          @ 02082690
    .word    0x04001008          @ 02082694 | HW: Engine B display regs

@ ======================================================================
@ display_02082698  [arm]  addr=0x02082698 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02082698:
    .arm
    push     {r3, lr}                 @ 02082698 08402de9
    bl       sub_02084860             @ 0208269C 6f0800eb
    bl       sub_02081378             @ 020826A0 34fbffeb
    bl       sub_020813D4             @ 020826A4 4afbffeb
    bl       sub_02080D50             @ 020826A8 a8f9ffeb
    bl       sub_02080DA4             @ 020826AC bcf9ffeb
    pop      {r3, pc}                 @ 020826B0 0880bde8

@ ======================================================================
@ display_020826B4  [arm]  addr=0x020826B4 size=0x230  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: display_020019B8, vram_020036F0, vram_020038F4, display_02003A24, display_02003B1C, display_02001A20, vram_02003FD4, vram_02004070 ...
@   - Called from 0 known site(s)
@ ======================================================================
display_020826B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020826B4 f84f2de9
    ldr      r3, [pc, #0x210]         @ 020826B8 10329fe5 | HW: POSTFLG/POWCNT
    mov      r0, #1                   @ 020826BC 0100a0e3
    ldrh     r1, [r3]                 @ 020826C0 b010d3e1 | HW: POSTFLG/POWCNT
    bic      r4, r1, #0x8000          @ 020826C4 0249c1e3
    mov      r1, #0                   @ 020826C8 0010a0e3
    mov      r2, r1                   @ 020826CC 0120a0e1
    strh     r4, [r3]                 @ 020826D0 b040c3e1 | HW: POSTFLG/POWCNT
    bl       display_020019B8         @ 020826D4 b7fcfdeb
    mov      r0, #1                   @ 020826D8 0100a0e3
    bl       vram_020036F0            @ 020826DC 0304feeb
    mov      sl, #0x4000000           @ 020826E0 01a3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      sb, #2                   @ 020826E4 0290a0e3
    ldr      r1, [sl]                 @ 020826E8 00109ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x1e0]         @ 020826EC e0419fe5
    mov      r0, sb                   @ 020826F0 0900a0e1
    and      r1, r1, r4               @ 020826F4 041001e0
    orr      r1, r1, #0x10            @ 020826F8 101081e3
    orr      r1, r1, #0x200000        @ 020826FC 021681e3
    str      r1, [sl]                 @ 02082700 00108ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bl       vram_020038F4            @ 02082704 7a04feeb
    mov      r8, #0x10                @ 02082708 1080a0e3
    mov      r0, r8                   @ 0208270C 0800a0e1
    bl       display_02003A24         @ 02082710 c304feeb
    mov      r0, #0x20                @ 02082714 2000a0e3
    bl       display_02003B1C         @ 02082718 ff04feeb
    mov      r7, #3                   @ 0208271C 0370a0e3
    mov      r0, r7                   @ 02082720 0700a0e1
    bl       display_02001A20         @ 02082724 bdfcfdeb
    mov      fp, #4                   @ 02082728 04b0a0e3
    mov      r0, fp                   @ 0208272C 0b00a0e1
    bl       vram_02003FD4            @ 02082730 2706feeb
    add      r6, sl, #0x1000          @ 02082734 016a8ae2 | HW: Engine B display regs
    ldr      r0, [r6]                 @ 02082738 000096e5 | HW: Engine B display regs
    mov      r5, #8                   @ 0208273C 0850a0e3
    and      r0, r0, r4               @ 02082740 040000e0
    orr      r0, r0, #0x10            @ 02082744 100080e3
    orr      r0, r0, #0x200000        @ 02082748 020680e3
    str      r0, [r6]                 @ 0208274C 000086e5 | HW: Engine B display regs
    mov      r0, r5                   @ 02082750 0500a0e1
    bl       vram_02004070            @ 02082754 4506feeb
    mov      r0, #0x80                @ 02082758 8000a0e3
    bl       display_020040E0         @ 0208275C 5f06feeb
    mov      r0, #0x100               @ 02082760 010ca0e3
    bl       display_02004160         @ 02082764 7d06feeb
    ldr      r1, [sl]                 @ 02082768 00109ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0                   @ 0208276C 0000a0e3
    bic      r1, r1, #0x38000000      @ 02082770 0e13c1e3
    str      r1, [sl]                 @ 02082774 00108ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [sl]                 @ 02082778 00209ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, r0                   @ 0208277C 0010a0e1
    bic      r2, r2, #0x7000000       @ 02082780 0724c2e3
    str      r2, [sl]                 @ 02082784 00208ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [sl]                 @ 02082788 00309ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r2, #1                   @ 0208278C 0120a0e3
    bic      r3, r3, #0x1f00          @ 02082790 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 02082794 1f3c83e3
    str      r3, [sl]                 @ 02082798 00308ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [r6]                 @ 0208279C 004096e5 | HW: Engine B display regs
    mov      r3, sb                   @ 020827A0 0930a0e1
    bic      r4, r4, #0x1f00          @ 020827A4 1f4cc4e3
    orr      r4, r4, #0x1f00          @ 020827A8 1f4c84e3
    str      r4, [r6]                 @ 020827AC 004086e5 | HW: Engine B display regs
    str      r7, [sp]                 @ 020827B0 00708de5
    bl       sub_0207FC98             @ 020827B4 37f5ffeb
    sub      r3, r8, #0xfc000002      @ 020827B8 bf3348e2
    ldrh     r2, [r3]                 @ 020827BC b020d3e1
    add      r0, fp, #0x4000          @ 020827C0 01098be2
    ldr      r1, [pc, #0x10c]         @ 020827C4 0c119fe5
    and      r2, r2, #0x43            @ 020827C8 432002e2
    orr      r0, r2, r0               @ 020827CC 000082e1
    strh     r0, [r3]                 @ 020827D0 b000c3e1
    ldrh     r0, [sl, #0xc]           @ 020827D4 bc00dae1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020827D8 430000e2
    orr      r0, r0, #0x20c           @ 020827DC 830f80e3
    orr      r0, r0, #0x4000          @ 020827E0 010980e3
    strh     r0, [sl, #0xc]           @ 020827E4 bc00cae1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r4, r5, #0x4000002       @ 020827E8 814385e2 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r4]                 @ 020827EC b020d4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, r1, #0x20c           @ 020827F0 830f81e2
    sub      r3, r5, #0xfc000000      @ 020827F4 3f3345e2
    and      r1, r2, #0x43            @ 020827F8 431002e2
    orr      r0, r1, r0               @ 020827FC 000081e1
    strh     r0, [r4]                 @ 02082800 b000c4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r3]                 @ 02082804 b020d3e1
    mov      r0, #1                   @ 02082808 0100a0e3
    mov      r1, r7                   @ 0208280C 0710a0e1
    and      r2, r2, #0x43            @ 02082810 432002e2
    orr      r2, r2, #0x214           @ 02082814 852f82e3
    orr      r2, r2, #0x4400          @ 02082818 112b82e3
    strh     r2, [r3]                 @ 0208281C b020c3e1
    mov      r2, #0                   @ 02082820 0020a0e3
    mov      r3, r0                   @ 02082824 0030a0e1
    str      sb, [sp]                 @ 02082828 00908de5
    ldr      r4, [pc, #0xa8]          @ 0208282C a8409fe5
    bl       sub_0207FC98             @ 02082830 18f5ffeb
    ldr      r0, [pc, #0xa4]          @ 02082834 a4009fe5 | HW: Engine B display regs
    sub      r1, r4, #0x610           @ 02082838 611e44e2
    ldrh     r2, [r0]                 @ 0208283C b020d0e1 | HW: Engine B display regs
    sub      r4, r0, #2               @ 02082840 024040e2
    sub      r3, r0, #4               @ 02082844 043040e2
    and      r2, r2, #0x43            @ 02082848 432002e2
    orr      r2, r2, #0x110           @ 0208284C 112e82e3
    strh     r2, [r0]                 @ 02082850 b020c0e1 | HW: Engine B display regs
    ldrh     r2, [r4]                 @ 02082854 b020d4e1
    and      r2, r2, #0x43            @ 02082858 432002e2
    orr      r2, r2, #0x214           @ 0208285C 852f82e3
    strh     r2, [r4]                 @ 02082860 b020c4e1
    ldrh     r2, [r3]                 @ 02082864 b020d3e1
    and      r2, r2, #0x43            @ 02082868 432002e2
    orr      r2, r2, #0x318           @ 0208286C c62f82e3
    strh     r2, [r3]                 @ 02082870 b020c3e1
    ldrh     r2, [r0, #2]             @ 02082874 b220d0e1 | HW: Engine B display regs
    and      r2, r2, #0x43            @ 02082878 432002e2
    orr      r1, r2, r1               @ 0208287C 011082e1
    strh     r1, [r0, #2]             @ 02082880 b210c0e1 | HW: Engine B display regs
    bl       thunk_0207CAD4           @ 02082884 92e8ffeb
    mov      r0, #0                   @ 02082888 0000a0e3
    mov      r1, #0x180               @ 0208288C 061da0e3
    bl       sub_020810BC             @ 02082890 09faffeb
    mov      r0, sb                   @ 02082894 0900a0e1
    mov      r1, #0x280               @ 02082898 0a1da0e3
    bl       sub_020810BC             @ 0208289C 06faffeb
    bl       display_02081154         @ 020828A0 2bfaffeb
    mov      r0, #0                   @ 020828A4 0000a0e3
    mov      r1, #0x400               @ 020828A8 011ba0e3
    bl       sub_02081108             @ 020828AC 15faffeb
    bl       display_02081264         @ 020828B0 6bfaffeb
    mov      r4, #0xf                 @ 020828B4 0f40a0e3
    mov      r0, r4                   @ 020828B8 0400a0e1
    bl       sub_02080CBC             @ 020828BC fef8ffeb
    mov      r0, r4                   @ 020828C0 0400a0e1
    bl       sub_02080D1C             @ 020828C4 14f9ffeb
    bl       sub_02084714             @ 020828C8 910700eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020828CC f88fbde8
    .word    0x04000304          @ 020828D0 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 020828D4
    .word    0x0000420C          @ 020828D8
    .word    0x00004614          @ 020828DC
    .word    0x0400100C          @ 020828E0 | HW: Engine B display regs

@ ======================================================================
@ display_020828E4  [arm]  addr=0x020828E4 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_020828E4:
    .arm
    push     {r3, lr}                 @ 020828E4 08402de9
    bl       sub_02084860             @ 020828E8 dc0700eb
    bl       sub_02081378             @ 020828EC a1faffeb
    bl       sub_020813D4             @ 020828F0 b7faffeb
    bl       sub_02080D50             @ 020828F4 15f9ffeb
    bl       sub_02080DA4             @ 020828F8 29f9ffeb
    pop      {r3, pc}                 @ 020828FC 0880bde8

@ ======================================================================
@ display_02082900  [arm]  addr=0x02082900 size=0x224  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: display_020019B8, vram_020036F0, vram_020038F4, display_02003A24, display_02003B1C, display_02001A20, vram_02003FD4, vram_02004070 ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082900:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082900 f84f2de9
    ldr      r3, [pc, #0x208]         @ 02082904 08329fe5 | HW: POSTFLG/POWCNT
    mov      fp, #0                   @ 02082908 00b0a0e3
    ldrh     r1, [r3]                 @ 0208290C b010d3e1 | HW: POSTFLG/POWCNT
    mov      sb, #1                   @ 02082910 0190a0e3
    mov      r0, sb                   @ 02082914 0900a0e1
    bic      r4, r1, #0x8000          @ 02082918 0249c1e3
    mov      r1, fp                   @ 0208291C 0b10a0e1
    mov      r2, fp                   @ 02082920 0b20a0e1
    strh     r4, [r3]                 @ 02082924 b040c3e1 | HW: POSTFLG/POWCNT
    bl       display_020019B8         @ 02082928 22fcfdeb
    mov      r0, sb                   @ 0208292C 0900a0e1
    bl       vram_020036F0            @ 02082930 6e03feeb
    mov      r8, #0x4000000           @ 02082934 0183a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r8]                 @ 02082938 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x1d4]         @ 0208293C d4a19fe5
    mov      r0, #2                   @ 02082940 0200a0e3
    and      r1, r1, sl               @ 02082944 0a1001e0
    orr      r1, r1, #0x10            @ 02082948 101081e3
    orr      r1, r1, #0x200000        @ 0208294C 021681e3
    str      r1, [r8]                 @ 02082950 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bl       vram_020038F4            @ 02082954 e603feeb
    mov      r7, #0x10                @ 02082958 1070a0e3
    mov      r0, r7                   @ 0208295C 0700a0e1
    bl       display_02003A24         @ 02082960 2f04feeb
    mov      r0, #0x20                @ 02082964 2000a0e3
    bl       display_02003B1C         @ 02082968 6b04feeb
    mov      r0, fp                   @ 0208296C 0b00a0e1
    bl       display_02001A20         @ 02082970 2afcfdeb
    mov      r6, #4                   @ 02082974 0460a0e3
    mov      r0, r6                   @ 02082978 0600a0e1
    bl       vram_02003FD4            @ 0208297C 9405feeb
    add      r5, r8, #0x1000          @ 02082980 015a88e2 | HW: Engine B display regs
    ldr      r0, [r5]                 @ 02082984 000095e5 | HW: Engine B display regs
    mov      r4, #8                   @ 02082988 0840a0e3
    and      r0, r0, sl               @ 0208298C 0a0000e0
    orr      r0, r0, #0x10            @ 02082990 100080e3
    orr      r0, r0, #0x200000        @ 02082994 020680e3
    str      r0, [r5]                 @ 02082998 000085e5 | HW: Engine B display regs
    mov      r0, r4                   @ 0208299C 0400a0e1
    bl       vram_02004070            @ 020829A0 b205feeb
    mov      r0, #0x80                @ 020829A4 8000a0e3
    bl       display_020040E0         @ 020829A8 cc05feeb
    mov      r0, #0x100               @ 020829AC 010ca0e3
    bl       display_02004160         @ 020829B0 ea05feeb
    ldr      r0, [r8]                 @ 020829B4 000098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      sl, #3                   @ 020829B8 03a0a0e3
    bic      r0, r0, #0x38000000      @ 020829BC 0e03c0e3
    str      r0, [r8]                 @ 020829C0 000088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r8]                 @ 020829C4 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, fp                   @ 020829C8 0b00a0e1
    bic      r1, r1, #0x7000000       @ 020829CC 0714c1e3
    str      r1, [r8]                 @ 020829D0 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r8]                 @ 020829D4 002098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, fp                   @ 020829D8 0b10a0e1
    bic      r2, r2, #0x1f00          @ 020829DC 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 020829E0 1f2c82e3
    str      r2, [r8]                 @ 020829E4 002088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 020829E8 003095e5 | HW: Engine B display regs
    mov      r2, sb                   @ 020829EC 0920a0e1
    bic      r3, r3, #0x1f00          @ 020829F0 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020829F4 1f3c83e3
    str      r3, [r5]                 @ 020829F8 003085e5 | HW: Engine B display regs
    mov      r3, #2                   @ 020829FC 0230a0e3
    str      sl, [sp]                 @ 02082A00 00a08de5
    bl       sub_0207FC98             @ 02082A04 a3f4ffeb
    sub      r3, r7, #0xfc000002      @ 02082A08 bf3347e2
    ldrh     r2, [r3]                 @ 02082A0C b020d3e1
    add      r0, r6, #0x4000          @ 02082A10 010986e2
    add      r1, r4, #0x4200          @ 02082A14 421c84e2
    and      r2, r2, #0x43            @ 02082A18 432002e2
    orr      r0, r2, r0               @ 02082A1C 000082e1
    strh     r0, [r3]                 @ 02082A20 b000c3e1
    ldrh     r0, [r8, #0xc]           @ 02082A24 bc00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082A28 430000e2
    orr      r0, r0, r1               @ 02082A2C 010080e1
    strh     r0, [r8, #0xc]           @ 02082A30 bc00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r4, #0x4000002       @ 02082A34 812384e2 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r2]                 @ 02082A38 b010d2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    sub      r3, r4, #0xfc000000      @ 02082A3C 3f3344e2
    add      r0, r7, #0x4400          @ 02082A40 110b87e2
    and      r1, r1, #0x43            @ 02082A44 431001e2
    orr      r0, r1, r0               @ 02082A48 000081e1
    strh     r0, [r2]                 @ 02082A4C b000c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r3]                 @ 02082A50 b020d3e1
    mov      r0, sb                   @ 02082A54 0900a0e1
    mov      r1, fp                   @ 02082A58 0b10a0e1
    and      r2, r2, #0x43            @ 02082A5C 432002e2
    orr      r2, r2, #0x218           @ 02082A60 862f82e3
    orr      r2, r2, #0x4400          @ 02082A64 112b82e3
    strh     r2, [r3]                 @ 02082A68 b020c3e1
    mov      r2, sb                   @ 02082A6C 0920a0e1
    mov      r3, #2                   @ 02082A70 0230a0e3
    str      sl, [sp]                 @ 02082A74 00a08de5
    ldr      r4, [pc, #0x9c]          @ 02082A78 9c409fe5
    bl       sub_0207FC98             @ 02082A7C 85f4ffeb
    ldr      r2, [pc, #0x98]          @ 02082A80 98209fe5 | HW: Engine B display regs
    sub      r0, r4, #0x4000          @ 02082A84 010944e2
    ldrh     r1, [r2]                 @ 02082A88 b010d2e1 | HW: Engine B display regs
    sub      r4, r2, #2               @ 02082A8C 024042e2
    sub      r3, r2, #4               @ 02082A90 043042e2
    and      r1, r1, #0x43            @ 02082A94 431001e2
    orr      r1, r1, #4               @ 02082A98 041081e3
    strh     r1, [r2]                 @ 02082A9C b010c2e1 | HW: Engine B display regs
    ldrh     r1, [r4]                 @ 02082AA0 b010d4e1
    and      r1, r1, #0x43            @ 02082AA4 431001e2
    orr      r1, r1, #0x208           @ 02082AA8 821f81e3
    strh     r1, [r4]                 @ 02082AAC b010c4e1
    ldrh     r1, [r3]                 @ 02082AB0 b010d3e1
    and      r1, r1, #0x43            @ 02082AB4 431001e2
    orr      r1, r1, #0x410           @ 02082AB8 411e81e3
    strh     r1, [r3]                 @ 02082ABC b010c3e1
    ldrh     r1, [r2, #-6]!           @ 02082AC0 b61072e1 | HW: Engine B display regs
    and      r1, r1, #0x43            @ 02082AC4 431001e2
    orr      r0, r1, r0               @ 02082AC8 000081e1
    strh     r0, [r2]                 @ 02082ACC b000c2e1 | HW: Engine B display regs
    bl       thunk_0207CAD4           @ 02082AD0 ffe7ffeb
    mov      r4, #0x400               @ 02082AD4 014ba0e3
    mov      r0, fp                   @ 02082AD8 0b00a0e1
    mov      r1, r4                   @ 02082ADC 0410a0e1
    bl       sub_020810BC             @ 02082AE0 75f9ffeb
    bl       display_02081154         @ 02082AE4 9af9ffeb
    mov      r0, fp                   @ 02082AE8 0b00a0e1
    mov      r1, r4                   @ 02082AEC 0410a0e1
    bl       sub_02081108             @ 02082AF0 84f9ffeb
    bl       display_02081264         @ 02082AF4 daf9ffeb
    mov      r4, #0xf                 @ 02082AF8 0f40a0e3
    mov      r0, r4                   @ 02082AFC 0400a0e1
    bl       sub_02080CBC             @ 02082B00 6df8ffeb
    mov      r0, r4                   @ 02082B04 0400a0e1
    bl       sub_02080D1C             @ 02082B08 83f8ffeb
    bl       sub_02084714             @ 02082B0C 000700eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082B10 f88fbde8
    .word    0x04000304          @ 02082B14 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02082B18
    .word    0x00004618          @ 02082B1C
    .word    0x0400100E          @ 02082B20 | HW: Engine B display regs

@ ======================================================================
@ display_02082B24  [arm]  addr=0x02082B24 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02082B24:
    .arm
    push     {r3, lr}                 @ 02082B24 08402de9
    bl       sub_02084860             @ 02082B28 4c0700eb
    bl       sub_02081378             @ 02082B2C 11faffeb
    bl       sub_020813D4             @ 02082B30 27faffeb
    bl       sub_02080D50             @ 02082B34 85f8ffeb
    bl       sub_02080DA4             @ 02082B38 99f8ffeb
    pop      {r3, pc}                 @ 02082B3C 0880bde8

@ ======================================================================
@ display_02082B40  [arm]  addr=0x02082B40 size=0x228  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082B40:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082B40 f84f2de9
    ldr      r2, [pc, #0x208]         @ 02082B44 08229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02082B48 01a0a0e3
    ldrh     r1, [r2]                 @ 02082B4C b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02082B50 0a00a0e1
    bic      r1, r1, #0x8000          @ 02082B54 0219c1e3
    strh     r1, [r2]                 @ 02082B58 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082B5C e302feeb
    mov      sb, #4                   @ 02082B60 0490a0e3
    mov      r0, sb                   @ 02082B64 0900a0e1
    bl       vram_02003FD4            @ 02082B68 1905feeb
    mov      r8, #2                   @ 02082B6C 0280a0e3
    mov      r0, r8                   @ 02082B70 0800a0e1
    bl       vram_020038F4            @ 02082B74 5e03feeb
    mov      r7, #8                   @ 02082B78 0870a0e3
    mov      r0, r7                   @ 02082B7C 0700a0e1
    bl       vram_02004070            @ 02082B80 3a05feeb
    mov      r0, sl                   @ 02082B84 0a00a0e1
    mov      fp, #0                   @ 02082B88 00b0a0e3
    mov      r1, fp                   @ 02082B8C 0b10a0e1
    mov      r2, fp                   @ 02082B90 0b20a0e1
    bl       display_020019B8         @ 02082B94 87fbfdeb
    mov      r0, fp                   @ 02082B98 0b00a0e1
    bl       display_02001A20         @ 02082B9C 9ffbfdeb
    mov      r6, #0x4000000           @ 02082BA0 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 02082BA4 001096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a8]         @ 02082BA8 a8019fe5
    add      r5, r6, #0x1000          @ 02082BAC 015a86e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02082BB0 001001e0
    orr      r1, r1, #0x10            @ 02082BB4 101081e3
    orr      r1, r1, #0x200000        @ 02082BB8 021681e3
    str      r1, [r6]                 @ 02082BBC 001086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02082BC0 001095e5 | HW: Engine B display regs
    mov      r4, #0x10                @ 02082BC4 1040a0e3
    and      r0, r1, r0               @ 02082BC8 000001e0
    orr      r0, r0, #0x10            @ 02082BCC 100080e3
    orr      r0, r0, #0x200000        @ 02082BD0 020680e3
    str      r0, [r5]                 @ 02082BD4 000085e5 | HW: Engine B display regs
    mov      r0, r4                   @ 02082BD8 0400a0e1
    bl       display_02003A24         @ 02082BDC 9003feeb
    mov      r0, #0x20                @ 02082BE0 2000a0e3
    bl       display_02003B1C         @ 02082BE4 cc03feeb
    mov      r0, #0x80                @ 02082BE8 8000a0e3
    bl       display_020040E0         @ 02082BEC 3b05feeb
    mov      r0, #0x100               @ 02082BF0 010ca0e3
    bl       display_02004160         @ 02082BF4 5905feeb
    add      r1, r7, #0x4200          @ 02082BF8 421c87e2
    ldr      r2, [r6]                 @ 02082BFC 002096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, sb, #0x4000          @ 02082C00 010989e2
    bic      r2, r2, #0x38000000      @ 02082C04 0e23c2e3
    str      r2, [r6]                 @ 02082C08 002086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r6]                 @ 02082C0C 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r4, #0x4400          @ 02082C10 112b84e2
    bic      r3, r3, #0x7000000       @ 02082C14 0734c3e3
    str      r3, [r6]                 @ 02082C18 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    sub      r3, r4, #0xfc000002      @ 02082C1C bf3344e2
    ldr      r7, [r6]                 @ 02082C20 007096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x130]         @ 02082C24 30419fe5
    bic      r7, r7, #0x1f00          @ 02082C28 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02082C2C 1f7c87e3
    str      r7, [r6]                 @ 02082C30 007086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r7, [r5]                 @ 02082C34 007095e5 | HW: Engine B display regs
    bic      r7, r7, #0x1f00          @ 02082C38 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02082C3C 1f7c87e3
    str      r7, [r5]                 @ 02082C40 007085e5 | HW: Engine B display regs
    ldrh     r5, [r6, #8]             @ 02082C44 b850d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r5, r5, #0x43            @ 02082C48 435005e2
    orr      r0, r5, r0               @ 02082C4C 000085e1
    strh     r0, [r6, #8]             @ 02082C50 b800c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xa]           @ 02082C54 ba00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082C58 430000e2
    orr      r0, r0, r1               @ 02082C5C 010080e1
    strh     r0, [r6, #0xa]           @ 02082C60 ba00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xc]           @ 02082C64 bc00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082C68 430000e2
    orr      r0, r0, r2               @ 02082C6C 020080e1
    strh     r0, [r6, #0xc]           @ 02082C70 bc00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02082C74 b000d3e1
    and      r0, r0, #0x43            @ 02082C78 430000e2
    orr      r0, r0, #0x218           @ 02082C7C 860f80e3
    orr      r0, r0, #0x4400          @ 02082C80 110b80e3
    strh     r0, [r3]                 @ 02082C84 b000c3e1
    mov      r6, #3                   @ 02082C88 0360a0e3
    mov      r0, fp                   @ 02082C8C 0b00a0e1
    mov      r1, fp                   @ 02082C90 0b10a0e1
    mov      r2, sl                   @ 02082C94 0a20a0e1
    mov      r3, r8                   @ 02082C98 0830a0e1
    str      r6, [sp]                 @ 02082C9C 00608de5
    bl       sub_0207FC98             @ 02082CA0 fcf3ffeb
    ldr      r5, [pc, #0xb4]          @ 02082CA4 b4509fe5 | HW: Engine B display regs
    add      r1, sb, #0x4000          @ 02082CA8 011989e2
    ldrh     r3, [r5]                 @ 02082CAC b030d5e1 | HW: Engine B display regs
    ldr      r2, [pc, #0xac]          @ 02082CB0 ac209fe5
    mov      r0, sl                   @ 02082CB4 0a00a0e1
    and      r3, r3, #0x43            @ 02082CB8 433003e2
    orr      r1, r3, r1               @ 02082CBC 011083e1
    strh     r1, [r5]                 @ 02082CC0 b010c5e1 | HW: Engine B display regs
    ldrh     r3, [r5, #2]             @ 02082CC4 b230d5e1 | HW: Engine B display regs
    add      r7, r2, #0x204           @ 02082CC8 817f82e2
    mov      r1, fp                   @ 02082CCC 0b10a0e1
    and      r2, r3, #0x43            @ 02082CD0 432003e2
    orr      sb, r2, #0x20c           @ 02082CD4 839f82e3
    mov      r2, sl                   @ 02082CD8 0a20a0e1
    mov      r3, r8                   @ 02082CDC 0830a0e1
    orr      sb, sb, #0x4000          @ 02082CE0 019989e3
    strh     sb, [r5, #2]             @ 02082CE4 b290c5e1 | HW: Engine B display regs
    ldrh     r8, [r5, #4]             @ 02082CE8 b480d5e1 | HW: Engine B display regs
    and      r8, r8, #0x43            @ 02082CEC 438008e2
    orr      r7, r8, r7               @ 02082CF0 077088e1
    strh     r7, [r5, #4]             @ 02082CF4 b470c5e1 | HW: Engine B display regs
    ldrh     r7, [r5, #6]             @ 02082CF8 b670d5e1 | HW: Engine B display regs
    and      r7, r7, #0x43            @ 02082CFC 437007e2
    orr      r4, r7, r4               @ 02082D00 044087e1
    strh     r4, [r5, #6]             @ 02082D04 b640c5e1 | HW: Engine B display regs
    str      r6, [sp]                 @ 02082D08 00608de5
    bl       sub_0207FC98             @ 02082D0C e1f3ffeb
    bl       thunk_0207CAD4           @ 02082D10 6fe7ffeb
    mov      r4, #0x400               @ 02082D14 014ba0e3
    mov      r0, fp                   @ 02082D18 0b00a0e1
    mov      r1, r4                   @ 02082D1C 0410a0e1
    bl       sub_020810BC             @ 02082D20 e5f8ffeb
    bl       display_02081154         @ 02082D24 0af9ffeb
    mov      r0, fp                   @ 02082D28 0b00a0e1
    mov      r1, r4                   @ 02082D2C 0410a0e1
    bl       sub_02081108             @ 02082D30 f4f8ffeb
    bl       display_02081264         @ 02082D34 4af9ffeb
    mov      r4, #0xf                 @ 02082D38 0f40a0e3
    mov      r0, r4                   @ 02082D3C 0400a0e1
    bl       sub_02080CBC             @ 02082D40 ddf7ffeb
    mov      r0, r4                   @ 02082D44 0400a0e1
    bl       sub_02080D1C             @ 02082D48 f3f7ffeb
    bl       sub_02084714             @ 02082D4C 700600eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082D50 f88fbde8
    .word    0x04000304          @ 02082D54 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02082D58
    .word    0x00004618          @ 02082D5C
    .word    0x04001008          @ 02082D60 | HW: Engine B display regs
    .word    0x0000420C          @ 02082D64

@ ======================================================================
@ display_02082D68  [arm]  addr=0x02082D68 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02082D68:
    .arm
    push     {r3, lr}                 @ 02082D68 08402de9
    bl       sub_02084860             @ 02082D6C bb0600eb
    bl       sub_02081378             @ 02082D70 80f9ffeb
    bl       sub_020813D4             @ 02082D74 96f9ffeb
    bl       sub_02080D50             @ 02082D78 f4f7ffeb
    bl       sub_02080DA4             @ 02082D7C 08f8ffeb
    pop      {r3, pc}                 @ 02082D80 0880bde8

@ ======================================================================
@ display_02082D84  [arm]  addr=0x02082D84 size=0x220  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082D84:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082D84 f84f2de9
    ldr      r2, [pc, #0x204]         @ 02082D88 04229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02082D8C 01a0a0e3
    ldrh     r1, [r2]                 @ 02082D90 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02082D94 0a00a0e1
    bic      r1, r1, #0x8000          @ 02082D98 0219c1e3
    strh     r1, [r2]                 @ 02082D9C b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082DA0 5202feeb
    mov      sb, #4                   @ 02082DA4 0490a0e3
    mov      r0, sb                   @ 02082DA8 0900a0e1
    bl       vram_02003FD4            @ 02082DAC 8804feeb
    mov      r8, #2                   @ 02082DB0 0280a0e3
    mov      r0, r8                   @ 02082DB4 0800a0e1
    bl       vram_020038F4            @ 02082DB8 cd02feeb
    mov      r7, #8                   @ 02082DBC 0870a0e3
    mov      r0, r7                   @ 02082DC0 0700a0e1
    bl       vram_02004070            @ 02082DC4 a904feeb
    mov      r0, sl                   @ 02082DC8 0a00a0e1
    mov      fp, #0                   @ 02082DCC 00b0a0e3
    mov      r1, fp                   @ 02082DD0 0b10a0e1
    mov      r2, fp                   @ 02082DD4 0b20a0e1
    bl       display_020019B8         @ 02082DD8 f6fafdeb
    mov      r0, fp                   @ 02082DDC 0b00a0e1
    bl       display_02001A20         @ 02082DE0 0efbfdeb
    mov      r6, #0x4000000           @ 02082DE4 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 02082DE8 001096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a4]         @ 02082DEC a4019fe5
    add      r5, r6, #0x1000          @ 02082DF0 015a86e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02082DF4 001001e0
    orr      r1, r1, #0x10            @ 02082DF8 101081e3
    orr      r1, r1, #0x200000        @ 02082DFC 021681e3
    str      r1, [r6]                 @ 02082E00 001086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02082E04 001095e5 | HW: Engine B display regs
    mov      r4, #0x10                @ 02082E08 1040a0e3
    and      r0, r1, r0               @ 02082E0C 000001e0
    orr      r0, r0, #0x10            @ 02082E10 100080e3
    orr      r0, r0, #0x200000        @ 02082E14 020680e3
    str      r0, [r5]                 @ 02082E18 000085e5 | HW: Engine B display regs
    mov      r0, r4                   @ 02082E1C 0400a0e1
    bl       display_02003A24         @ 02082E20 ff02feeb
    mov      r0, #0x20                @ 02082E24 2000a0e3
    bl       display_02003B1C         @ 02082E28 3b03feeb
    mov      r0, #0x80                @ 02082E2C 8000a0e3
    bl       display_020040E0         @ 02082E30 aa04feeb
    mov      r0, #0x100               @ 02082E34 010ca0e3
    bl       display_02004160         @ 02082E38 c804feeb
    add      r1, r7, #0x4200          @ 02082E3C 421c87e2
    ldr      r2, [r6]                 @ 02082E40 002096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, sb, #0x4000          @ 02082E44 010989e2
    bic      r2, r2, #0x38000000      @ 02082E48 0e23c2e3
    str      r2, [r6]                 @ 02082E4C 002086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r6]                 @ 02082E50 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r4, #0x4400          @ 02082E54 112b84e2
    bic      r3, r3, #0x7000000       @ 02082E58 0734c3e3
    str      r3, [r6]                 @ 02082E5C 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    sub      r3, r4, #0xfc000002      @ 02082E60 bf3344e2
    ldr      r7, [r6]                 @ 02082E64 007096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x12c]         @ 02082E68 2c419fe5
    bic      r7, r7, #0x1f00          @ 02082E6C 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02082E70 1f7c87e3
    str      r7, [r6]                 @ 02082E74 007086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r7, [r5]                 @ 02082E78 007095e5 | HW: Engine B display regs
    bic      r7, r7, #0x1f00          @ 02082E7C 1f7cc7e3
    orr      r7, r7, #0x1f00          @ 02082E80 1f7c87e3
    str      r7, [r5]                 @ 02082E84 007085e5 | HW: Engine B display regs
    ldrh     r5, [r6, #8]             @ 02082E88 b850d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r5, r5, #0x43            @ 02082E8C 435005e2
    orr      r0, r5, r0               @ 02082E90 000085e1
    strh     r0, [r6, #8]             @ 02082E94 b800c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xa]           @ 02082E98 ba00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082E9C 430000e2
    orr      r0, r0, r1               @ 02082EA0 010080e1
    strh     r0, [r6, #0xa]           @ 02082EA4 ba00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xc]           @ 02082EA8 bc00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02082EAC 430000e2
    orr      r0, r0, r2               @ 02082EB0 020080e1
    strh     r0, [r6, #0xc]           @ 02082EB4 bc00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02082EB8 b000d3e1
    and      r0, r0, #0x43            @ 02082EBC 430000e2
    orr      r0, r0, #0x218           @ 02082EC0 860f80e3
    orr      r0, r0, #0x4400          @ 02082EC4 110b80e3
    strh     r0, [r3]                 @ 02082EC8 b000c3e1
    mov      r6, #3                   @ 02082ECC 0360a0e3
    mov      r0, fp                   @ 02082ED0 0b00a0e1
    mov      r1, fp                   @ 02082ED4 0b10a0e1
    mov      r2, sl                   @ 02082ED8 0a20a0e1
    mov      r3, r8                   @ 02082EDC 0830a0e1
    str      r6, [sp]                 @ 02082EE0 00608de5
    bl       sub_0207FC98             @ 02082EE4 6bf3ffeb
    ldr      r5, [pc, #0xb0]          @ 02082EE8 b0509fe5 | HW: Engine B display regs
    add      r0, sb, #0x4000          @ 02082EEC 010989e2
    ldrh     r2, [r5]                 @ 02082EF0 b020d5e1 | HW: Engine B display regs
    sub      r1, r4, #0x410           @ 02082EF4 411e44e2
    sub      r7, r4, #0x208           @ 02082EF8 827f44e2
    and      r2, r2, #0x43            @ 02082EFC 432002e2
    orr      r0, r2, r0               @ 02082F00 000082e1
    strh     r0, [r5]                 @ 02082F04 b000c5e1 | HW: Engine B display regs
    ldrh     r3, [r5, #2]             @ 02082F08 b230d5e1 | HW: Engine B display regs
    mov      r0, sl                   @ 02082F0C 0a00a0e1
    mov      r2, sl                   @ 02082F10 0a20a0e1
    and      r3, r3, #0x43            @ 02082F14 433003e2
    orr      r1, r3, r1               @ 02082F18 011083e1
    strh     r1, [r5, #2]             @ 02082F1C b210c5e1 | HW: Engine B display regs
    ldrh     sb, [r5, #4]             @ 02082F20 b490d5e1 | HW: Engine B display regs
    mov      r1, fp                   @ 02082F24 0b10a0e1
    mov      r3, r8                   @ 02082F28 0830a0e1
    and      r8, sb, #0x43            @ 02082F2C 438009e2
    orr      r7, r8, r7               @ 02082F30 077088e1
    strh     r7, [r5, #4]             @ 02082F34 b470c5e1 | HW: Engine B display regs
    ldrh     r7, [r5, #6]             @ 02082F38 b670d5e1 | HW: Engine B display regs
    and      r7, r7, #0x43            @ 02082F3C 437007e2
    orr      r4, r7, r4               @ 02082F40 044087e1
    strh     r4, [r5, #6]             @ 02082F44 b640c5e1 | HW: Engine B display regs
    str      r6, [sp]                 @ 02082F48 00608de5
    bl       sub_0207FC98             @ 02082F4C 51f3ffeb
    bl       thunk_0207CAD4           @ 02082F50 dfe6ffeb
    mov      r4, #0x400               @ 02082F54 014ba0e3
    mov      r0, fp                   @ 02082F58 0b00a0e1
    mov      r1, r4                   @ 02082F5C 0410a0e1
    bl       sub_020810BC             @ 02082F60 55f8ffeb
    bl       display_02081154         @ 02082F64 7af8ffeb
    mov      r0, fp                   @ 02082F68 0b00a0e1
    mov      r1, r4                   @ 02082F6C 0410a0e1
    bl       sub_02081108             @ 02082F70 64f8ffeb
    bl       display_02081264         @ 02082F74 baf8ffeb
    mov      r4, #0xf                 @ 02082F78 0f40a0e3
    mov      r0, r4                   @ 02082F7C 0400a0e1
    bl       sub_02080CBC             @ 02082F80 4df7ffeb
    mov      r0, r4                   @ 02082F84 0400a0e1
    bl       sub_02080D1C             @ 02082F88 63f7ffeb
    bl       sub_02084714             @ 02082F8C e00500eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02082F90 f88fbde8
    .word    0x04000304          @ 02082F94 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02082F98
    .word    0x00004618          @ 02082F9C
    .word    0x04001008          @ 02082FA0 | HW: Engine B display regs

@ ======================================================================
@ display_02082FA4  [arm]  addr=0x02082FA4 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02082FA4:
    .arm
    push     {r3, lr}                 @ 02082FA4 08402de9
    bl       sub_02084860             @ 02082FA8 2c0600eb
    bl       sub_02081378             @ 02082FAC f1f8ffeb
    bl       sub_020813D4             @ 02082FB0 07f9ffeb
    bl       sub_02080D50             @ 02082FB4 65f7ffeb
    bl       sub_02080DA4             @ 02082FB8 79f7ffeb
    pop      {r3, pc}                 @ 02082FBC 0880bde8

@ ======================================================================
@ display_02082FC0  [arm]  addr=0x02082FC0 size=0x220  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02082FC0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02082FC0 f84f2de9
    ldr      r2, [pc, #0x204]         @ 02082FC4 04229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02082FC8 01a0a0e3
    ldrh     r1, [r2]                 @ 02082FCC b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 02082FD0 0a00a0e1
    bic      r1, r1, #0x8000          @ 02082FD4 0219c1e3
    strh     r1, [r2]                 @ 02082FD8 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02082FDC c301feeb
    mov      sb, #4                   @ 02082FE0 0490a0e3
    mov      r0, sb                   @ 02082FE4 0900a0e1
    bl       vram_02003FD4            @ 02082FE8 f903feeb
    mov      r8, #2                   @ 02082FEC 0280a0e3
    mov      r0, r8                   @ 02082FF0 0800a0e1
    bl       vram_020038F4            @ 02082FF4 3e02feeb
    mov      r7, #8                   @ 02082FF8 0870a0e3
    mov      r0, r7                   @ 02082FFC 0700a0e1
    bl       vram_02004070            @ 02083000 1a04feeb
    mov      r0, sl                   @ 02083004 0a00a0e1
    mov      fp, #0                   @ 02083008 00b0a0e3
    mov      r1, fp                   @ 0208300C 0b10a0e1
    mov      r2, fp                   @ 02083010 0b20a0e1
    bl       display_020019B8         @ 02083014 67fafdeb
    mov      r0, fp                   @ 02083018 0b00a0e1
    bl       display_02001A20         @ 0208301C 7ffafdeb
    mov      r6, #0x4000000           @ 02083020 0163a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r6]                 @ 02083024 001096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a4]         @ 02083028 a4019fe5
    add      r5, r6, #0x1000          @ 0208302C 015a86e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02083030 001001e0
    orr      r1, r1, #0x10            @ 02083034 101081e3
    orr      r1, r1, #0x200000        @ 02083038 021681e3
    str      r1, [r6]                 @ 0208303C 001086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02083040 001095e5 | HW: Engine B display regs
    mov      r4, #0x10                @ 02083044 1040a0e3
    and      r0, r1, r0               @ 02083048 000001e0
    orr      r0, r0, #0x10            @ 0208304C 100080e3
    orr      r0, r0, #0x200000        @ 02083050 020680e3
    str      r0, [r5]                 @ 02083054 000085e5 | HW: Engine B display regs
    mov      r0, r4                   @ 02083058 0400a0e1
    bl       display_02003A24         @ 0208305C 7002feeb
    mov      r0, #0x20                @ 02083060 2000a0e3
    bl       display_02003B1C         @ 02083064 ac02feeb
    mov      r0, #0x80                @ 02083068 8000a0e3
    bl       display_020040E0         @ 0208306C 1b04feeb
    mov      r0, #0x100               @ 02083070 010ca0e3
    bl       display_02004160         @ 02083074 3904feeb
    add      r1, r7, #0x4200          @ 02083078 421c87e2
    sub      r2, r4, #0xfc000002      @ 0208307C bf2344e2
    ldr      r3, [r6]                 @ 02083080 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, sb, #0x4000          @ 02083084 010989e2
    bic      r3, r3, #0x38000000      @ 02083088 0e33c3e3
    str      r3, [r6]                 @ 0208308C 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r6]                 @ 02083090 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x13c]         @ 02083094 3c419fe5
    bic      r3, r3, #0x7000000       @ 02083098 0734c3e3
    str      r3, [r6]                 @ 0208309C 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r6]                 @ 020830A0 003096e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r3, r3, #0x1f00          @ 020830A4 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020830A8 1f3c83e3
    str      r3, [r6]                 @ 020830AC 003086e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 020830B0 003095e5 | HW: Engine B display regs
    bic      r3, r3, #0x1f00          @ 020830B4 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020830B8 1f3c83e3
    str      r3, [r5]                 @ 020830BC 003085e5 | HW: Engine B display regs
    ldrh     r3, [r6, #8]             @ 020830C0 b830d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r3, r3, #0x43            @ 020830C4 433003e2
    orr      r0, r3, r0               @ 020830C8 000083e1
    strh     r0, [r6, #8]             @ 020830CC b800c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xa]           @ 020830D0 ba00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020830D4 430000e2
    orr      r0, r0, r1               @ 020830D8 010080e1
    strh     r0, [r6, #0xa]           @ 020830DC ba00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r6, #0xc]           @ 020830E0 bc00d6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020830E4 430000e2
    orr      r0, r0, #0xc             @ 020830E8 0c0080e3
    orr      r0, r0, #0x4400          @ 020830EC 110b80e3
    strh     r0, [r6, #0xc]           @ 020830F0 bc00c6e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 020830F4 b000d2e1
    and      r0, r0, #0x43            @ 020830F8 430000e2
    orr      r0, r0, #0x690           @ 020830FC 690e80e3
    strh     r0, [r2]                 @ 02083100 b000c2e1
    mov      r6, #3                   @ 02083104 0360a0e3
    mov      r0, fp                   @ 02083108 0b00a0e1
    mov      r1, fp                   @ 0208310C 0b10a0e1
    mov      r2, sl                   @ 02083110 0a20a0e1
    mov      r3, r8                   @ 02083114 0830a0e1
    str      r6, [sp]                 @ 02083118 00608de5
    bl       sub_0207FC98             @ 0208311C ddf2ffeb
    ldr      r5, [pc, #0xb4]          @ 02083120 b4509fe5 | HW: Engine B display regs
    add      r0, sb, #0x4000          @ 02083124 010989e2
    ldrh     r2, [r5]                 @ 02083128 b020d5e1 | HW: Engine B display regs
    sub      r1, r4, #0x204           @ 0208312C 811f44e2
    add      r3, r4, #4               @ 02083130 043084e2
    and      r2, r2, #0x43            @ 02083134 432002e2
    orr      r0, r2, r0               @ 02083138 000082e1
    strh     r0, [r5]                 @ 0208313C b000c5e1 | HW: Engine B display regs
    ldrh     r2, [r5, #2]             @ 02083140 b220d5e1 | HW: Engine B display regs
    add      r4, r4, #0x20c           @ 02083144 834f84e2
    mov      r0, sl                   @ 02083148 0a00a0e1
    and      r2, r2, #0x43            @ 0208314C 432002e2
    orr      r1, r2, r1               @ 02083150 011082e1
    strh     r1, [r5, #2]             @ 02083154 b210c5e1 | HW: Engine B display regs
    ldrh     r7, [r5, #4]             @ 02083158 b470d5e1 | HW: Engine B display regs
    mov      r1, fp                   @ 0208315C 0b10a0e1
    mov      r2, sl                   @ 02083160 0a20a0e1
    and      r7, r7, #0x43            @ 02083164 437007e2
    orr      r3, r7, r3               @ 02083168 033087e1
    strh     r3, [r5, #4]             @ 0208316C b430c5e1 | HW: Engine B display regs
    ldrh     r7, [r5, #6]             @ 02083170 b670d5e1 | HW: Engine B display regs
    mov      r3, r8                   @ 02083174 0830a0e1
    and      r7, r7, #0x43            @ 02083178 437007e2
    orr      r4, r7, r4               @ 0208317C 044087e1
    strh     r4, [r5, #6]             @ 02083180 b640c5e1 | HW: Engine B display regs
    str      r6, [sp]                 @ 02083184 00608de5
    bl       sub_0207FC98             @ 02083188 c2f2ffeb
    bl       thunk_0207CAD4           @ 0208318C 50e6ffeb
    mov      r4, #0x400               @ 02083190 014ba0e3
    mov      r0, fp                   @ 02083194 0b00a0e1
    mov      r1, r4                   @ 02083198 0410a0e1
    bl       sub_020810BC             @ 0208319C c6f7ffeb
    bl       display_02081154         @ 020831A0 ebf7ffeb
    mov      r0, fp                   @ 020831A4 0b00a0e1
    mov      r1, r4                   @ 020831A8 0410a0e1
    bl       sub_02081108             @ 020831AC d5f7ffeb
    bl       display_02081264         @ 020831B0 2bf8ffeb
    mov      r4, #0xf                 @ 020831B4 0f40a0e3
    mov      r0, r4                   @ 020831B8 0400a0e1
    bl       sub_02080CBC             @ 020831BC bef6ffeb
    mov      r0, r4                   @ 020831C0 0400a0e1
    bl       sub_02080D1C             @ 020831C4 d4f6ffeb
    bl       sub_02084714             @ 020831C8 510500eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020831CC f88fbde8
    .word    0x04000304          @ 020831D0 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 020831D4
    .word    0x0000440C          @ 020831D8
    .word    0x04001008          @ 020831DC | HW: Engine B display regs

@ ======================================================================
@ display_020831E0  [arm]  addr=0x020831E0 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_020831E0:
    .arm
    push     {r3, lr}                 @ 020831E0 08402de9
    bl       sub_02084860             @ 020831E4 9d0500eb
    bl       sub_02081378             @ 020831E8 62f8ffeb
    bl       sub_020813D4             @ 020831EC 78f8ffeb
    bl       sub_02080D50             @ 020831F0 d6f6ffeb
    bl       sub_02080DA4             @ 020831F4 eaf6ffeb
    pop      {r3, pc}                 @ 020831F8 0880bde8

@ ======================================================================
@ display_020831FC  [arm]  addr=0x020831FC size=0x224  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_020831FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020831FC f84f2de9
    ldr      r2, [pc, #0x208]         @ 02083200 08229fe5 | HW: POSTFLG/POWCNT
    mov      sb, #1                   @ 02083204 0190a0e3
    ldrh     r1, [r2]                 @ 02083208 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sb                   @ 0208320C 0900a0e1
    bic      r1, r1, #0x8000          @ 02083210 0219c1e3
    strh     r1, [r2]                 @ 02083214 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02083218 3401feeb
    mov      r8, #4                   @ 0208321C 0480a0e3
    mov      r0, r8                   @ 02083220 0800a0e1
    bl       vram_02003FD4            @ 02083224 6a03feeb
    mov      r7, #2                   @ 02083228 0270a0e3
    mov      r0, r7                   @ 0208322C 0700a0e1
    bl       vram_020038F4            @ 02083230 af01feeb
    mov      r6, #8                   @ 02083234 0860a0e3
    mov      r0, r6                   @ 02083238 0600a0e1
    bl       vram_02004070            @ 0208323C 8b03feeb
    mov      r0, sb                   @ 02083240 0900a0e1
    mov      fp, #0                   @ 02083244 00b0a0e3
    mov      r1, fp                   @ 02083248 0b10a0e1
    mov      r2, fp                   @ 0208324C 0b20a0e1
    bl       display_020019B8         @ 02083250 d8f9fdeb
    mov      r0, fp                   @ 02083254 0b00a0e1
    bl       display_02001A20         @ 02083258 f0f9fdeb
    mov      r5, #0x4000000           @ 0208325C 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 02083260 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a8]         @ 02083264 a8019fe5
    add      r4, r5, #0x1000          @ 02083268 014a85e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 0208326C 001001e0
    orr      r1, r1, #0x10            @ 02083270 101081e3
    orr      r1, r1, #0x200000        @ 02083274 021681e3
    str      r1, [r5]                 @ 02083278 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r4]                 @ 0208327C 001094e5 | HW: Engine B display regs
    mov      sl, #0x10                @ 02083280 10a0a0e3
    and      r0, r1, r0               @ 02083284 000001e0
    orr      r0, r0, #0x10            @ 02083288 100080e3
    orr      r0, r0, #0x200000        @ 0208328C 020680e3
    str      r0, [r4]                 @ 02083290 000084e5 | HW: Engine B display regs
    mov      r0, sl                   @ 02083294 0a00a0e1
    bl       display_02003A24         @ 02083298 e101feeb
    mov      r0, #0x20                @ 0208329C 2000a0e3
    bl       display_02003B1C         @ 020832A0 1d02feeb
    mov      r0, #0x80                @ 020832A4 8000a0e3
    bl       display_020040E0         @ 020832A8 8c03feeb
    mov      r0, #0x100               @ 020832AC 010ca0e3
    bl       display_02004160         @ 020832B0 aa03feeb
    sub      r3, sl, #0xfc000002      @ 020832B4 bf334ae2
    ldr      r1, [r5]                 @ 020832B8 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, r8, #0x4000          @ 020832BC 010988e2
    bic      r1, r1, #0x38000000      @ 020832C0 0e13c1e3
    str      r1, [r5]                 @ 020832C4 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r5]                 @ 020832C8 002095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r6, #0x4200          @ 020832CC 421c86e2
    bic      r2, r2, #0x7000000       @ 020832D0 0724c2e3
    str      r2, [r5]                 @ 020832D4 002085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r5]                 @ 020832D8 002095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x134]         @ 020832DC 34a19fe5
    bic      r2, r2, #0x1f00          @ 020832E0 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 020832E4 1f2c82e3
    str      r2, [r5]                 @ 020832E8 002085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      ip, [r4]                 @ 020832EC 00c094e5 | HW: Engine B display regs
    add      r2, sl, #0x190           @ 020832F0 192e8ae2
    bic      ip, ip, #0x1f00          @ 020832F4 1fcccce3
    orr      ip, ip, #0x1f00          @ 020832F8 1fcc8ce3
    str      ip, [r4]                 @ 020832FC 00c084e5 | HW: Engine B display regs
    ldrh     r4, [r5, #8]             @ 02083300 b840d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r4, r4, #0x43            @ 02083304 434004e2
    orr      r0, r4, r0               @ 02083308 000084e1
    strh     r0, [r5, #8]             @ 0208330C b800c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xa]           @ 02083310 ba00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02083314 430000e2
    orr      r0, r0, r1               @ 02083318 010080e1
    strh     r0, [r5, #0xa]           @ 0208331C ba00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xc]           @ 02083320 bc00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02083324 430000e2
    orr      r0, r0, #0x8c            @ 02083328 8c0080e3
    orr      r0, r0, #0x4400          @ 0208332C 110b80e3
    strh     r0, [r5, #0xc]           @ 02083330 bc00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02083334 b000d3e1
    and      r0, r0, #0x43            @ 02083338 430000e2
    orr      r0, r0, r2               @ 0208333C 020080e1
    strh     r0, [r3]                 @ 02083340 b000c3e1
    mov      r4, #3                   @ 02083344 0340a0e3
    mov      r0, fp                   @ 02083348 0b00a0e1
    mov      r1, fp                   @ 0208334C 0b10a0e1
    mov      r2, sb                   @ 02083350 0920a0e1
    mov      r3, r7                   @ 02083354 0730a0e1
    str      r4, [sp]                 @ 02083358 00408de5
    bl       sub_0207FC98             @ 0208335C 4df2ffeb
    ldr      r5, [pc, #0xb4]          @ 02083360 b4509fe5 | HW: Engine B display regs
    add      r0, r8, #0x4000          @ 02083364 010988e2
    ldrh     r2, [r5]                 @ 02083368 b020d5e1 | HW: Engine B display regs
    add      r1, r6, #0x8200          @ 0208336C 821c86e2
    add      r3, sl, #0x4000          @ 02083370 01398ae2
    and      r2, r2, #0x43            @ 02083374 432002e2
    orr      r0, r2, r0               @ 02083378 000082e1
    strh     r0, [r5]                 @ 0208337C b000c5e1 | HW: Engine B display regs
    ldrh     r2, [r5, #2]             @ 02083380 b220d5e1 | HW: Engine B display regs
    add      r6, sl, #0x190           @ 02083384 196e8ae2
    mov      r0, sb                   @ 02083388 0900a0e1
    and      r2, r2, #0x43            @ 0208338C 432002e2
    orr      r1, r2, r1               @ 02083390 011082e1
    strh     r1, [r5, #2]             @ 02083394 b210c5e1 | HW: Engine B display regs
    ldrh     r8, [r5, #4]             @ 02083398 b480d5e1 | HW: Engine B display regs
    mov      r1, fp                   @ 0208339C 0b10a0e1
    mov      r2, sb                   @ 020833A0 0920a0e1
    and      r8, r8, #0x43            @ 020833A4 438008e2
    orr      r3, r8, r3               @ 020833A8 033088e1
    strh     r3, [r5, #4]             @ 020833AC b430c5e1 | HW: Engine B display regs
    ldrh     r8, [r5, #6]             @ 020833B0 b680d5e1 | HW: Engine B display regs
    mov      r3, r7                   @ 020833B4 0730a0e1
    and      r7, r8, #0x43            @ 020833B8 437008e2
    orr      r6, r7, r6               @ 020833BC 066087e1
    strh     r6, [r5, #6]             @ 020833C0 b660c5e1 | HW: Engine B display regs
    str      r4, [sp]                 @ 020833C4 00408de5
    bl       sub_0207FC98             @ 020833C8 32f2ffeb
    bl       thunk_0207CAD4           @ 020833CC c0e5ffeb
    mov      r4, #0x400               @ 020833D0 014ba0e3
    mov      r0, fp                   @ 020833D4 0b00a0e1
    mov      r1, r4                   @ 020833D8 0410a0e1
    bl       sub_020810BC             @ 020833DC 36f7ffeb
    bl       display_02081154         @ 020833E0 5bf7ffeb
    mov      r0, fp                   @ 020833E4 0b00a0e1
    mov      r1, r4                   @ 020833E8 0410a0e1
    bl       sub_02081108             @ 020833EC 45f7ffeb
    bl       display_02081264         @ 020833F0 9bf7ffeb
    mov      r4, #0xf                 @ 020833F4 0f40a0e3
    mov      r0, r4                   @ 020833F8 0400a0e1
    bl       sub_02080CBC             @ 020833FC 2ef6ffeb
    mov      r0, r4                   @ 02083400 0400a0e1
    bl       sub_02080D1C             @ 02083404 44f6ffeb
    bl       sub_02084714             @ 02083408 c10400eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0208340C f88fbde8
    .word    0x04000304          @ 02083410 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02083414
    .word    0x0000448C          @ 02083418
    .word    0x04001008          @ 0208341C | HW: Engine B display regs

@ ======================================================================
@ display_02083420  [arm]  addr=0x02083420 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02083420:
    .arm
    push     {r3, lr}                 @ 02083420 08402de9
    bl       sub_02084860             @ 02083424 0d0500eb
    bl       sub_02081378             @ 02083428 d2f7ffeb
    bl       sub_020813D4             @ 0208342C e8f7ffeb
    bl       sub_02080D50             @ 02083430 46f6ffeb
    bl       sub_02080DA4             @ 02083434 5af6ffeb
    pop      {r3, pc}                 @ 02083438 0880bde8

@ ======================================================================
@ display_0208343C  [arm]  addr=0x0208343C size=0x238  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_0208343C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0208343C f84f2de9
    ldr      r2, [pc, #0x218]         @ 02083440 18229fe5 | HW: POSTFLG/POWCNT
    mov      sl, #1                   @ 02083444 01a0a0e3
    ldrh     r1, [r2]                 @ 02083448 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, sl                   @ 0208344C 0a00a0e1
    bic      r1, r1, #0x8000          @ 02083450 0219c1e3
    strh     r1, [r2]                 @ 02083454 b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 02083458 a400feeb
    mov      r4, #4                   @ 0208345C 0440a0e3
    mov      r0, r4                   @ 02083460 0400a0e1
    bl       vram_02003FD4            @ 02083464 da02feeb
    mov      sb, #2                   @ 02083468 0290a0e3
    mov      r0, sb                   @ 0208346C 0900a0e1
    bl       vram_020038F4            @ 02083470 1f01feeb
    mov      r0, #8                   @ 02083474 0800a0e3
    bl       vram_02004070            @ 02083478 fc02feeb
    mov      r0, sl                   @ 0208347C 0a00a0e1
    mov      fp, #0                   @ 02083480 00b0a0e3
    mov      r1, fp                   @ 02083484 0b10a0e1
    mov      r2, fp                   @ 02083488 0b20a0e1
    bl       display_020019B8         @ 0208348C 49f9fdeb
    mov      r0, fp                   @ 02083490 0b00a0e1
    bl       display_02001A20         @ 02083494 61f9fdeb
    mov      r8, #0x4000000           @ 02083498 0183a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r8]                 @ 0208349C 000098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [pc, #0x1bc]         @ 020834A0 bc119fe5
    add      r7, r8, #0x1000          @ 020834A4 017a88e2 | HW: Engine B display regs
    and      r0, r0, r1               @ 020834A8 010000e0
    orr      r0, r0, #0x10            @ 020834AC 100080e3
    orr      r0, r0, #0x200000        @ 020834B0 020680e3
    str      r0, [r8]                 @ 020834B4 000088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 020834B8 002097e5 | HW: Engine B display regs
    mov      r0, #0x40                @ 020834BC 4000a0e3
    and      r1, r2, r1               @ 020834C0 011002e0
    orr      r1, r1, #0x10            @ 020834C4 101081e3
    orr      r1, r1, #0x200000        @ 020834C8 021681e3
    str      r1, [r7]                 @ 020834CC 001087e5 | HW: Engine B display regs
    bl       display_02003A24         @ 020834D0 5301feeb
    mov      r0, #0x20                @ 020834D4 2000a0e3
    bl       display_02003B1C         @ 020834D8 8f01feeb
    mov      r0, #0x80                @ 020834DC 8000a0e3
    bl       display_020040E0         @ 020834E0 fe02feeb
    mov      r6, #0x100               @ 020834E4 016ca0e3
    mov      r0, r6                   @ 020834E8 0600a0e1
    bl       display_02004160         @ 020834EC 1b03feeb
    add      r0, r4, #0x6000          @ 020834F0 060a84e2
    ldr      r1, [r8]                 @ 020834F4 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x168]         @ 020834F8 68419fe5
    bic      r1, r1, #0x38000000      @ 020834FC 0e13c1e3
    str      r1, [r8]                 @ 02083500 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r8]                 @ 02083504 001098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r5, [pc, #0x15c]         @ 02083508 5c519fe5
    bic      r1, r1, #0x7000000       @ 0208350C 0714c1e3
    str      r1, [r8]                 @ 02083510 001088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r8]                 @ 02083514 002098e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, r5, #0x204           @ 02083518 811f85e2
    bic      r2, r2, #0x1f00          @ 0208351C 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02083520 1f2c82e3
    str      r2, [r8]                 @ 02083524 002088e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [r7]                 @ 02083528 002097e5 | HW: Engine B display regs
    bic      r2, r2, #0x1f00          @ 0208352C 1f2cc2e3
    orr      r2, r2, #0x1f00          @ 02083530 1f2c82e3
    str      r2, [r7]                 @ 02083534 002087e5 | HW: Engine B display regs
    ldrh     r2, [r8, #8]             @ 02083538 b820d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r2, r2, #0x43            @ 0208353C 432002e2
    orr      r0, r2, r0               @ 02083540 000082e1
    strh     r0, [r8, #8]             @ 02083544 b800c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xa]           @ 02083548 ba00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 0208354C 430000e2
    orr      r0, r0, #0x20c           @ 02083550 830f80e3
    orr      r0, r0, #0xa000          @ 02083554 0a0a80e3
    strh     r0, [r8, #0xa]           @ 02083558 ba00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xc]           @ 0208355C bc00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02083560 430000e2
    orr      r0, r0, #0x14            @ 02083564 140080e3
    orr      r0, r0, #0x4400          @ 02083568 110b80e3
    strh     r0, [r8, #0xc]           @ 0208356C bc00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r8, #0xe]           @ 02083570 be00d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 02083574 430000e2
    orr      r0, r0, r1               @ 02083578 010080e1
    strh     r0, [r8, #0xe]           @ 0208357C be00c8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r7, #3                   @ 02083580 0370a0e3
    mov      r0, fp                   @ 02083584 0b00a0e1
    mov      r1, fp                   @ 02083588 0b10a0e1
    mov      r2, sl                   @ 0208358C 0a20a0e1
    mov      r3, sb                   @ 02083590 0930a0e1
    str      r7, [sp]                 @ 02083594 00708de5
    bl       sub_0207FC98             @ 02083598 bef1ffeb
    ldr      r8, [pc, #0xcc]          @ 0208359C cc809fe5 | HW: Engine B display regs
    sub      r0, r5, #0x410           @ 020835A0 410e45e2
    ldrh     r2, [r8]                 @ 020835A4 b020d8e1 | HW: Engine B display regs
    sub      r1, r4, #0x2000          @ 020835A8 021a44e2
    mov      r3, sb                   @ 020835AC 0930a0e1
    and      r2, r2, #0x43            @ 020835B0 432002e2
    orr      r0, r2, r0               @ 020835B4 000082e1
    strh     r0, [r8]                 @ 020835B8 b000c8e1 | HW: Engine B display regs
    ldrh     r2, [r8, #2]             @ 020835BC b220d8e1 | HW: Engine B display regs
    add      r4, r5, #0x204           @ 020835C0 814f85e2
    mov      r0, sl                   @ 020835C4 0a00a0e1
    and      r2, r2, #0x43            @ 020835C8 432002e2
    orr      r1, r2, r1               @ 020835CC 011082e1
    strh     r1, [r8, #2]             @ 020835D0 b210c8e1 | HW: Engine B display regs
    ldrh     sb, [r8, #4]             @ 020835D4 b490d8e1 | HW: Engine B display regs
    mov      r1, fp                   @ 020835D8 0b10a0e1
    mov      r2, sl                   @ 020835DC 0a20a0e1
    and      sb, sb, #0x43            @ 020835E0 439009e2
    orr      r5, sb, r5               @ 020835E4 055089e1
    strh     r5, [r8, #4]             @ 020835E8 b450c8e1 | HW: Engine B display regs
    ldrh     r5, [r8, #6]             @ 020835EC b650d8e1 | HW: Engine B display regs
    and      r5, r5, #0x43            @ 020835F0 435005e2
    orr      r4, r5, r4               @ 020835F4 044085e1
    strh     r4, [r8, #6]             @ 020835F8 b640c8e1 | HW: Engine B display regs
    str      r7, [sp]                 @ 020835FC 00708de5
    bl       sub_0207FC98             @ 02083600 a4f1ffeb
    bl       thunk_0207CAD4           @ 02083604 32e5ffeb
    mov      r0, fp                   @ 02083608 0b00a0e1
    mov      r1, r6                   @ 0208360C 0610a0e1
    bl       sub_020810BC             @ 02083610 a9f6ffeb
    mov      r4, #0x300               @ 02083614 034ca0e3
    mov      r0, sl                   @ 02083618 0a00a0e1
    mov      r1, r4                   @ 0208361C 0410a0e1
    bl       sub_020810BC             @ 02083620 a5f6ffeb
    bl       display_02081154         @ 02083624 caf6ffeb
    mov      r0, fp                   @ 02083628 0b00a0e1
    mov      r1, r6                   @ 0208362C 0610a0e1
    bl       sub_02081108             @ 02083630 b4f6ffeb
    mov      r0, sl                   @ 02083634 0a00a0e1
    mov      r1, r4                   @ 02083638 0410a0e1
    bl       sub_02081108             @ 0208363C b1f6ffeb
    bl       display_02081264         @ 02083640 07f7ffeb
    mov      r4, #0xf                 @ 02083644 0f40a0e3
    mov      r0, r4                   @ 02083648 0400a0e1
    bl       sub_02080CBC             @ 0208364C 9af5ffeb
    mov      r0, r4                   @ 02083650 0400a0e1
    bl       sub_02080D1C             @ 02083654 b0f5ffeb
    bl       sub_02084714             @ 02083658 2d0400eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0208365C f88fbde8
    .word    0x04000304          @ 02083660 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02083664
    .word    0x0000A20C          @ 02083668
    .word    0x00004414          @ 0208366C
    .word    0x04001008          @ 02083670 | HW: Engine B display regs

@ ======================================================================
@ display_02083674  [arm]  addr=0x02083674 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02083674:
    .arm
    push     {r3, lr}                 @ 02083674 08402de9
    bl       sub_02084860             @ 02083678 780400eb
    bl       sub_02081378             @ 0208367C 3df7ffeb
    bl       sub_020813D4             @ 02083680 53f7ffeb
    bl       sub_02080D50             @ 02083684 b1f5ffeb
    bl       sub_02080DA4             @ 02083688 c5f5ffeb
    pop      {r3, pc}                 @ 0208368C 0880bde8

@ ======================================================================
@ display_02083690  [arm]  addr=0x02083690 size=0x228  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: vram_020036F0, vram_02003FD4, vram_020038F4, vram_02004070, display_020019B8, display_02001A20, display_02003A24, display_02003B1C ...
@   - Called from 0 known site(s)
@ ======================================================================
display_02083690:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02083690 f8472de9
    sub      sp, sp, #4               @ 02083694 04d04de2
    ldr      r2, [pc, #0x204]         @ 02083698 04229fe5 | HW: POSTFLG/POWCNT
    mov      r8, #1                   @ 0208369C 0180a0e3
    ldrh     r1, [r2]                 @ 020836A0 b010d2e1 | HW: POSTFLG/POWCNT
    mov      r0, r8                   @ 020836A4 0800a0e1
    bic      r1, r1, #0x8000          @ 020836A8 0219c1e3
    strh     r1, [r2]                 @ 020836AC b010c2e1 | HW: POSTFLG/POWCNT
    bl       vram_020036F0            @ 020836B0 0e00feeb
    mov      sl, #4                   @ 020836B4 04a0a0e3
    mov      r0, sl                   @ 020836B8 0a00a0e1
    bl       vram_02003FD4            @ 020836BC 4402feeb
    mov      r7, #2                   @ 020836C0 0270a0e3
    mov      r0, r7                   @ 020836C4 0700a0e1
    bl       vram_020038F4            @ 020836C8 8900feeb
    mov      r0, #8                   @ 020836CC 0800a0e3
    bl       vram_02004070            @ 020836D0 6602feeb
    mov      r0, r8                   @ 020836D4 0800a0e1
    mov      r6, #0                   @ 020836D8 0060a0e3
    mov      r1, r6                   @ 020836DC 0610a0e1
    mov      r2, r6                   @ 020836E0 0620a0e1
    bl       display_020019B8         @ 020836E4 b3f8fdeb
    mov      r0, r6                   @ 020836E8 0600a0e1
    bl       display_02001A20         @ 020836EC cbf8fdeb
    mov      r5, #0x4000000           @ 020836F0 0153a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r5]                 @ 020836F4 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x1a8]         @ 020836F8 a8019fe5
    add      r4, r5, #0x1000          @ 020836FC 014a85e2 | HW: Engine B display regs
    and      r1, r1, r0               @ 02083700 001001e0
    orr      r1, r1, #0x10            @ 02083704 101081e3
    orr      r1, r1, #0x200000        @ 02083708 021681e3
    str      r1, [r5]                 @ 0208370C 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r4]                 @ 02083710 001094e5 | HW: Engine B display regs
    mov      sb, #0x10                @ 02083714 1090a0e3
    and      r0, r1, r0               @ 02083718 000001e0
    orr      r0, r0, #0x10            @ 0208371C 100080e3
    orr      r0, r0, #0x200000        @ 02083720 020680e3
    str      r0, [r4]                 @ 02083724 000084e5 | HW: Engine B display regs
    mov      r0, sb                   @ 02083728 0900a0e1
    bl       display_02003A24         @ 0208372C bc00feeb
    mov      r0, #0x20                @ 02083730 2000a0e3
    bl       display_02003B1C         @ 02083734 f800feeb
    mov      r0, #0x80                @ 02083738 8000a0e3
    bl       display_020040E0         @ 0208373C 6702feeb
    mov      r0, #0x100               @ 02083740 010ca0e3
    bl       display_02004160         @ 02083744 8502feeb
    add      r0, sl, #0x4000          @ 02083748 01098ae2
    sub      r2, sb, #0xfc000002      @ 0208374C bf2349e2
    ldr      r1, [r5]                 @ 02083750 001095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sb, [pc, #0x150]         @ 02083754 50919fe5
    bic      r1, r1, #0x38000000      @ 02083758 0e13c1e3
    str      r1, [r5]                 @ 0208375C 001085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 02083760 003095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r1, sb, #0x204           @ 02083764 811f89e2
    bic      r3, r3, #0x7000000       @ 02083768 0734c3e3
    str      r3, [r5]                 @ 0208376C 003085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r5]                 @ 02083770 003095e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      sl, [pc, #0x134]         @ 02083774 34a19fe5
    bic      r3, r3, #0x1f00          @ 02083778 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 0208377C 1f3c83e3
    str      r3, [r5]                 @ 02083780 003085e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [r4]                 @ 02083784 003094e5 | HW: Engine B display regs
    bic      r3, r3, #0x1f00          @ 02083788 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 0208378C 1f3c83e3
    str      r3, [r4]                 @ 02083790 003084e5 | HW: Engine B display regs
    ldrh     r3, [r5, #8]             @ 02083794 b830d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r3, r3, #0x43            @ 02083798 433003e2
    orr      r0, r3, r0               @ 0208379C 000083e1
    strh     r0, [r5, #8]             @ 020837A0 b800c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xa]           @ 020837A4 ba00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020837A8 430000e2
    orr      r0, r0, #0x20c           @ 020837AC 830f80e3
    orr      r0, r0, #0x4000          @ 020837B0 010980e3
    strh     r0, [r5, #0xa]           @ 020837B4 ba00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r5, #0xc]           @ 020837B8 bc00d5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020837BC 430000e2
    orr      r0, r0, r1               @ 020837C0 010080e1
    strh     r0, [r5, #0xc]           @ 020837C4 bc00c5e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 020837C8 b000d2e1
    and      r0, r0, #0x43            @ 020837CC 430000e2
    orr      r0, r0, #0x218           @ 020837D0 860f80e3
    orr      r0, r0, #0x4400          @ 020837D4 110b80e3
    strh     r0, [r2]                 @ 020837D8 b000c2e1
    mov      r5, #3                   @ 020837DC 0350a0e3
    mov      r0, r6                   @ 020837E0 0600a0e1
    mov      r1, r6                   @ 020837E4 0610a0e1
    mov      r2, r8                   @ 020837E8 0820a0e1
    mov      r3, r7                   @ 020837EC 0730a0e1
    str      r5, [sp]                 @ 020837F0 00508de5
    bl       sub_0207FC98             @ 020837F4 27f1ffeb
    ldr      r4, [pc, #0xb4]          @ 020837F8 b4409fe5 | HW: Engine B display regs
    sub      r0, sb, #0x208           @ 020837FC 820f49e2
    ldrh     r1, [r4]                 @ 02083800 b010d4e1 | HW: Engine B display regs
    sub      ip, sl, #0x208           @ 02083804 82cf4ae2
    mov      r3, r7                   @ 02083808 0730a0e1
    and      r1, r1, #0x43            @ 0208380C 431001e2
    orr      r0, r1, r0               @ 02083810 000081e1
    strh     r0, [r4]                 @ 02083814 b000c4e1 | HW: Engine B display regs
    ldrh     r1, [r4, #2]             @ 02083818 b210d4e1 | HW: Engine B display regs
    mov      r0, r8                   @ 0208381C 0800a0e1
    mov      r2, r8                   @ 02083820 0820a0e1
    and      r1, r1, #0x43            @ 02083824 431001e2
    orr      r1, r1, sb               @ 02083828 091081e1
    strh     r1, [r4, #2]             @ 0208382C b210c4e1 | HW: Engine B display regs
    ldrh     r7, [r4, #4]             @ 02083830 b470d4e1 | HW: Engine B display regs
    mov      r1, r6                   @ 02083834 0610a0e1
    and      r7, r7, #0x43            @ 02083838 437007e2
    orr      r7, r7, ip               @ 0208383C 0c7087e1
    strh     r7, [r4, #4]             @ 02083840 b470c4e1 | HW: Engine B display regs
    ldrh     r7, [r4, #6]             @ 02083844 b670d4e1 | HW: Engine B display regs
    and      r7, r7, #0x43            @ 02083848 437007e2
    orr      r7, r7, sl               @ 0208384C 0a7087e1
    strh     r7, [r4, #6]             @ 02083850 b670c4e1 | HW: Engine B display regs
    str      r5, [sp]                 @ 02083854 00508de5
    bl       sub_0207FC98             @ 02083858 0ef1ffeb
    bl       thunk_0207CAD4           @ 0208385C 9ce4ffeb
    mov      r4, #0x400               @ 02083860 014ba0e3
    mov      r0, r6                   @ 02083864 0600a0e1
    mov      r1, r4                   @ 02083868 0410a0e1
    bl       sub_020810BC             @ 0208386C 12f6ffeb
    bl       display_02081154         @ 02083870 37f6ffeb
    mov      r0, r6                   @ 02083874 0600a0e1
    mov      r1, r4                   @ 02083878 0410a0e1
    bl       sub_02081108             @ 0208387C 21f6ffeb
    bl       display_02081264         @ 02083880 77f6ffeb
    mov      r4, #0xf                 @ 02083884 0f40a0e3
    mov      r0, r4                   @ 02083888 0400a0e1
    bl       sub_02080CBC             @ 0208388C 0af5ffeb
    mov      r0, r4                   @ 02083890 0400a0e1
    bl       sub_02080D1C             @ 02083894 20f5ffeb
    bl       sub_02084714             @ 02083898 9d0300eb
    add      sp, sp, #4               @ 0208389C 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020838A0 f887bde8
    .word    0x04000304          @ 020838A4 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 020838A8
    .word    0x0000420C          @ 020838AC
    .word    0x00004618          @ 020838B0
    .word    0x04001008          @ 020838B4 | HW: Engine B display regs

@ ======================================================================
@ display_020838B8  [arm]  addr=0x020838B8 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_020838B8:
    .arm
    push     {r3, lr}                 @ 020838B8 08402de9
    bl       sub_02084860             @ 020838BC e70300eb
    bl       sub_02081378             @ 020838C0 acf6ffeb
    bl       sub_020813D4             @ 020838C4 c2f6ffeb
    bl       sub_02080D50             @ 020838C8 20f5ffeb
    bl       sub_02080DA4             @ 020838CC 34f5ffeb
    pop      {r3, pc}                 @ 020838D0 0880bde8

@ ======================================================================
@ display_020838D4  [arm]  addr=0x020838D4 size=0x21C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs; POSTFLG/POWCNT
@   - Calls: display_020019B8, vram_020036F0, vram_020038F4, display_02003A24, display_02003B1C, display_02001A20, vram_02003FD4, vram_02004070 ...
@   - Called from 0 known site(s)
@ ======================================================================
display_020838D4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020838D4 f84f2de9
    ldr      r3, [pc, #0x204]         @ 020838D8 04329fe5 | HW: POSTFLG/POWCNT
    mov      fp, #1                   @ 020838DC 01b0a0e3
    ldrh     r1, [r3]                 @ 020838E0 b010d3e1 | HW: POSTFLG/POWCNT
    mov      r0, fp                   @ 020838E4 0b00a0e1
    bic      r4, r1, #0x8000          @ 020838E8 0249c1e3
    mov      r1, #0                   @ 020838EC 0010a0e3
    mov      r2, r1                   @ 020838F0 0120a0e1
    strh     r4, [r3]                 @ 020838F4 b040c3e1 | HW: POSTFLG/POWCNT
    bl       display_020019B8         @ 020838F8 2ef8fdeb
    mov      r0, fp                   @ 020838FC 0b00a0e1
    bl       vram_020036F0            @ 02083900 7afffdeb
    mov      sl, #0x4000000           @ 02083904 01a3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [sl]                 @ 02083908 00109ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0x1d4]         @ 0208390C d4419fe5
    mov      r0, #2                   @ 02083910 0200a0e3
    and      r1, r1, r4               @ 02083914 041001e0
    orr      r1, r1, #0x10            @ 02083918 101081e3
    orr      r1, r1, #0x200000        @ 0208391C 021681e3
    str      r1, [sl]                 @ 02083920 00108ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bl       vram_020038F4            @ 02083924 f2fffdeb
    mov      sb, #0x10                @ 02083928 1090a0e3
    mov      r0, sb                   @ 0208392C 0900a0e1
    bl       display_02003A24         @ 02083930 3b00feeb
    mov      r0, #0x20                @ 02083934 2000a0e3
    bl       display_02003B1C         @ 02083938 7700feeb
    mov      r8, #3                   @ 0208393C 0380a0e3
    mov      r0, r8                   @ 02083940 0800a0e1
    bl       display_02001A20         @ 02083944 35f8fdeb
    mov      r7, #4                   @ 02083948 0470a0e3
    mov      r0, r7                   @ 0208394C 0700a0e1
    bl       vram_02003FD4            @ 02083950 9f01feeb
    add      r6, sl, #0x1000          @ 02083954 016a8ae2 | HW: Engine B display regs
    ldr      r0, [r6]                 @ 02083958 000096e5 | HW: Engine B display regs
    mov      r5, #8                   @ 0208395C 0850a0e3
    and      r0, r0, r4               @ 02083960 040000e0
    orr      r0, r0, #0x10            @ 02083964 100080e3
    orr      r0, r0, #0x200000        @ 02083968 020680e3
    str      r0, [r6]                 @ 0208396C 000086e5 | HW: Engine B display regs
    mov      r0, r5                   @ 02083970 0500a0e1
    bl       vram_02004070            @ 02083974 bd01feeb
    mov      r0, #0x80                @ 02083978 8000a0e3
    bl       display_020040E0         @ 0208397C d701feeb
    mov      r0, #0x100               @ 02083980 010ca0e3
    bl       display_02004160         @ 02083984 f501feeb
    ldr      r1, [sl]                 @ 02083988 00109ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0                   @ 0208398C 0000a0e3
    bic      r1, r1, #0x38000000      @ 02083990 0e13c1e3
    str      r1, [sl]                 @ 02083994 00108ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [sl]                 @ 02083998 00209ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, r0                   @ 0208399C 0010a0e1
    bic      r2, r2, #0x7000000       @ 020839A0 0724c2e3
    str      r2, [sl]                 @ 020839A4 00208ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r3, [sl]                 @ 020839A8 00309ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r2, fp                   @ 020839AC 0b20a0e1
    bic      r3, r3, #0x1f00          @ 020839B0 1f3cc3e3
    orr      r3, r3, #0x1f00          @ 020839B4 1f3c83e3
    str      r3, [sl]                 @ 020839B8 00308ae5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [r6]                 @ 020839BC 004096e5 | HW: Engine B display regs
    mov      r3, #2                   @ 020839C0 0230a0e3
    bic      r4, r4, #0x1f00          @ 020839C4 1f4cc4e3
    orr      r4, r4, #0x1f00          @ 020839C8 1f4c84e3
    str      r4, [r6]                 @ 020839CC 004086e5 | HW: Engine B display regs
    str      r8, [sp]                 @ 020839D0 00808de5
    bl       sub_0207FC98             @ 020839D4 aff0ffeb
    sub      r3, sb, #0xfc000002      @ 020839D8 bf3349e2
    ldrh     r2, [r3]                 @ 020839DC b020d3e1
    add      r0, r7, #0x4000          @ 020839E0 010987e2
    add      r1, r5, #0x4200          @ 020839E4 421c85e2
    and      r2, r2, #0x43            @ 020839E8 432002e2
    orr      r0, r2, r0               @ 020839EC 000082e1
    strh     r0, [r3]                 @ 020839F0 b000c3e1
    ldrh     r0, [sl, #0xc]           @ 020839F4 bc00dae1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r0, #0x43            @ 020839F8 430000e2
    orr      r0, r0, r1               @ 020839FC 010080e1
    strh     r0, [sl, #0xc]           @ 02083A00 bc00cae1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r5, #0x4000002       @ 02083A04 812385e2 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r1, [r2]                 @ 02083A08 b010d2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r0, sb, #0x4400          @ 02083A0C 110b89e2
    sub      r3, r5, #0xfc000000      @ 02083A10 3f3345e2
    and      r1, r1, #0x43            @ 02083A14 431001e2
    orr      r0, r1, r0               @ 02083A18 000081e1
    strh     r0, [r2]                 @ 02083A1C b000c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r2, [r3]                 @ 02083A20 b020d3e1
    mov      r0, fp                   @ 02083A24 0b00a0e1
    mov      r1, #0                   @ 02083A28 0010a0e3
    and      r2, r2, #0x43            @ 02083A2C 432002e2
    orr      r2, r2, #0x218           @ 02083A30 862f82e3
    orr      r2, r2, #0x4400          @ 02083A34 112b82e3
    strh     r2, [r3]                 @ 02083A38 b020c3e1
    mov      r2, fp                   @ 02083A3C 0b20a0e1
    mov      r3, #2                   @ 02083A40 0230a0e3
    str      r8, [sp]                 @ 02083A44 00808de5
    bl       sub_0207FC98             @ 02083A48 92f0ffeb
    ldr      r4, [pc, #0x98]          @ 02083A4C 98409fe5 | HW: Engine B display regs
    add      r0, r7, #0x4000          @ 02083A50 010987e2
    ldrh     r1, [r4]                 @ 02083A54 b010d4e1 | HW: Engine B display regs
    sub      r3, r4, #2               @ 02083A58 023044e2
    sub      r2, r4, #4               @ 02083A5C 042044e2
    and      r1, r1, #0x43            @ 02083A60 431001e2
    orr      r0, r1, r0               @ 02083A64 000081e1
    strh     r0, [r4]                 @ 02083A68 b000c4e1 | HW: Engine B display regs
    ldrh     r0, [r3]                 @ 02083A6C b000d3e1
    sub      r1, r4, #6               @ 02083A70 061044e2
    and      r0, r0, #0x43            @ 02083A74 430000e2
    orr      r0, r0, #0x110           @ 02083A78 110e80e3
    strh     r0, [r3]                 @ 02083A7C b000c3e1
    ldrh     r0, [r2]                 @ 02083A80 b000d2e1
    and      r0, r0, #0x43            @ 02083A84 430000e2
    orr      r0, r0, #0x214           @ 02083A88 850f80e3
    strh     r0, [r2]                 @ 02083A8C b000c2e1
    ldrh     r0, [r1]                 @ 02083A90 b000d1e1
    and      r0, r0, #0x43            @ 02083A94 430000e2
    orr      r0, r0, #0x318           @ 02083A98 c60f80e3
    strh     r0, [r1]                 @ 02083A9C b000c1e1
    bl       thunk_0207CAD4           @ 02083AA0 0be4ffeb
    mov      r4, #0x400               @ 02083AA4 014ba0e3
    mov      r0, #0                   @ 02083AA8 0000a0e3
    mov      r1, r4                   @ 02083AAC 0410a0e1
    bl       sub_020810BC             @ 02083AB0 81f5ffeb
    bl       display_02081154         @ 02083AB4 a6f5ffeb
    mov      r0, #0                   @ 02083AB8 0000a0e3
    mov      r1, r4                   @ 02083ABC 0410a0e1
    bl       sub_02081108             @ 02083AC0 90f5ffeb
    bl       display_02081264         @ 02083AC4 e6f5ffeb
    mov      r4, #0xf                 @ 02083AC8 0f40a0e3
    mov      r0, r4                   @ 02083ACC 0400a0e1
    bl       sub_02080CBC             @ 02083AD0 79f4ffeb
    mov      r0, r4                   @ 02083AD4 0400a0e1
    bl       sub_02080D1C             @ 02083AD8 8ff4ffeb
    bl       sub_02084714             @ 02083ADC 0c0300eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02083AE0 f88fbde8
    .word    0x04000304          @ 02083AE4 | HW: POSTFLG/POWCNT
    .word    0xFFCFFFEF          @ 02083AE8
    .word    0x0400100E          @ 02083AEC | HW: Engine B display regs

@ ======================================================================
@ display_02083AF0  [arm]  addr=0x02083AF0 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02084860, sub_02081378, sub_020813D4, sub_02080D50, sub_02080DA4
@   - Called from 0 known site(s)
@ ======================================================================
display_02083AF0:
    .arm
    push     {r3, lr}                 @ 02083AF0 08402de9
    bl       sub_02084860             @ 02083AF4 590300eb
    bl       sub_02081378             @ 02083AF8 1ef6ffeb
    bl       sub_020813D4             @ 02083AFC 34f6ffeb
    bl       sub_02080D50             @ 02083B00 92f4ffeb
    bl       sub_02080DA4             @ 02083B04 a6f4ffeb
    pop      {r3, pc}                 @ 02083B08 0880bde8

@ ======================================================================
@ mode_change  [arm]  addr=0x02083B0C size=0x48  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_02083B54, sub_02087EB0
@   - Called from 21 known site(s)
@ ======================================================================
mode_change:
    .arm
    push     {r4, lr}                 @ 02083B0C 10402de9
    ldr      r1, [pc, #0x34]          @ 02083B10 34109fe5 | ptr 0x02151B0C
    mov      r4, r0                   @ 02083B14 0040a0e1
    ldr      r0, [r1]                 @ 02083B18 000091e5
    cmn      r0, #1                   @ 02083B1C 010070e3
    beq      loc_02083B28             @ 02083B20 0000000a
    bl       display_02083B54         @ 02083B24 0a0000eb
loc_02083B28:
    ldr      r0, [pc, #0x20]          @ 02083B28 20009fe5 | ptr 0x02151B10
    cmp      r4, #0x10                @ 02083B2C 100054e3
    movhs    r4, #0                   @ 02083B30 0040a023
    ldr      r0, [r0, r4, lsl #3]     @ 02083B34 840190e7
    blx      r0                       @ 02083B38 30ff2fe1
    ldr      r0, [pc, #8]             @ 02083B3C 08009fe5 | ptr 0x02151B0C
    str      r4, [r0]                 @ 02083B40 004080e5
    bl       sub_02087EB0             @ 02083B44 d91000eb
    pop      {r4, pc}                 @ 02083B48 1080bde8
    .word    0x02151B0C          @ 02083B4C
    .word    0x02151B10          @ 02083B50

@ ======================================================================
@ display_02083B54  [arm]  addr=0x02083B54 size=0x6C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Calls: thunk_0207B548, sub_0207FAD4, sub_0207EC24, gfx_mem_020795C4, sub_02087F84
@   - Called from 27 known site(s)
@ ======================================================================
display_02083B54:
    .arm
    push     {r4, lr}                 @ 02083B54 10402de9
    bl       thunk_0207B548           @ 02083B58 7adeffeb
    ldr      r4, [pc, #0x50]          @ 02083B5C 50409fe5 | ptr 0x02151B0C
    ldr      r0, [pc, #0x50]          @ 02083B60 50009fe5 | ptr 0x02151B14
    ldr      r1, [r4]                 @ 02083B64 001094e5
    ldr      r0, [r0, r1, lsl #3]     @ 02083B68 810190e7
    blx      r0                       @ 02083B6C 30ff2fe1
    mvn      r0, #0                   @ 02083B70 0000e0e3
    str      r0, [r4]                 @ 02083B74 000084e5
    bl       sub_0207FAD4             @ 02083B78 d5efffeb
    mov      r4, #0                   @ 02083B7C 0040a0e3
    ldr      r2, [pc, #0x34]          @ 02083B80 34209fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, r4                   @ 02083B84 0400a0e1
    mov      r1, r4                   @ 02083B88 0410a0e1
    strh     r4, [r2]                 @ 02083B8C b040c2e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      r2, r2, #0x1000          @ 02083B90 012a82e2 | HW: Engine B display regs
    strh     r4, [r2]                 @ 02083B94 b040c2e1 | HW: Engine B display regs
    bl       sub_0207EC24             @ 02083B98 21ecffeb
    mov      r1, r4                   @ 02083B9C 0410a0e1
    mov      r0, #1                   @ 02083BA0 0100a0e3
    bl       sub_0207EC24             @ 02083BA4 1eecffeb
    bl       gfx_mem_020795C4         @ 02083BA8 85d6ffeb
    bl       sub_02087F84             @ 02083BAC f41000eb
    pop      {r4, pc}                 @ 02083BB0 1080bde8
    .word    0x02151B0C          @ 02083BB4
    .word    0x02151B14          @ 02083BB8
    .word    0x04000050          @ 02083BBC | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ sub_02083BC0  [arm]  addr=0x02083BC0 size=0x5C  category=unknown
@   - References strings: "/SPR_NCER.PAK" | "/SPR_NANR.PAK" | "/SPR_NCGR.PAK"
@   - Calls: fs_lookup_path
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083BC0:
    .arm
    push     {r4, r5, r6, lr}         @ 02083BC0 70402de9
    ldr      r0, [pc, #0xb4]          @ 02083BC4 b4009fe5
    ldr      r0, [r0]                 @ 02083BC8 000090e5
    cmp      r0, #0                   @ 02083BCC 000050e3
    popne    {r4, r5, r6, pc}         @ 02083BD0 7080bd18
    ldr      r0, [pc, #0xa8]          @ 02083BD4 a8009fe5 | string "/SPR_NCER.PAK"
    ldr      r1, [pc, #0xa8]          @ 02083BD8 a8109fe5
    bl       fs_lookup_path           @ 02083BDC 511900eb
    ldr      r0, [pc, #0xa4]          @ 02083BE0 a4009fe5 | string "/SPR_NANR.PAK"
    ldr      r1, [pc, #0xa4]          @ 02083BE4 a4109fe5
    bl       fs_lookup_path           @ 02083BE8 4e1900eb
    ldr      r0, [pc, #0xa0]          @ 02083BEC a0009fe5 | string "/SPR_NCGR.PAK"
    ldr      r1, [pc, #0xa0]          @ 02083BF0 a0109fe5
    bl       fs_lookup_path           @ 02083BF4 4b1900eb
    ldr      r0, [pc, #0x9c]          @ 02083BF8 9c009fe5 | string "/SPR_NCBR.PAK"
    ldr      r1, [pc, #0x9c]          @ 02083BFC 9c109fe5
    bl       fs_lookup_path           @ 02083C00 481900eb
    ldr      r0, [pc, #0x98]          @ 02083C04 98009fe5 | string "/SPR_NCLR.PAK"
    ldr      r1, [pc, #0x98]          @ 02083C08 98109fe5
    bl       fs_lookup_path           @ 02083C0C 451900eb
    ldr      r5, [pc, #0x94]          @ 02083C10 94509fe5
    mov      r6, #0                   @ 02083C14 0060a0e3
    mov      r4, #0x18                @ 02083C18 1840a0e3

@ ======================================================================
@ sub_02083C1C  [arm]  addr=0x02083C1C size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083DB8, sub_02083C1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083C1C:
    .arm
    mla      r0, r6, r4, r5           @ 02083C1C 965420e0
    bl       sub_02083DB8             @ 02083C20 640000eb
    add      r6, r6, #1               @ 02083C24 016086e2
    cmp      r6, #0x60                @ 02083C28 600056e3
    blt      sub_02083C1C             @ 02083C2C faffffba
    ldr      r5, [pc, #0x78]          @ 02083C30 78509fe5
    mov      r6, #0                   @ 02083C34 0060a0e3
    mov      r4, #0x18                @ 02083C38 1840a0e3

@ ======================================================================
@ sub_02083C3C  [arm]  addr=0x02083C3C size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083DE0, sub_02083C3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083C3C:
    .arm
    mla      r0, r6, r4, r5           @ 02083C3C 965420e0
    bl       sub_02083DE0             @ 02083C40 660000eb
    add      r6, r6, #1               @ 02083C44 016086e2
    cmp      r6, #0x60                @ 02083C48 600056e3
    blt      sub_02083C3C             @ 02083C4C faffffba
    ldr      r5, [pc, #0x5c]          @ 02083C50 5c509fe5
    mov      r6, #0                   @ 02083C54 0060a0e3
    mov      r4, #0x14                @ 02083C58 1440a0e3

@ ======================================================================
@ sub_02083C5C  [arm]  addr=0x02083C5C size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083E04, sub_02083C5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083C5C:
    .arm
    mla      r0, r6, r4, r5           @ 02083C5C 965420e0
    bl       sub_02083E04             @ 02083C60 670000eb
    add      r6, r6, #1               @ 02083C64 016086e2
    cmp      r6, #0x60                @ 02083C68 600056e3
    blt      sub_02083C5C             @ 02083C6C faffffba
    ldr      r0, [pc, #8]             @ 02083C70 08009fe5
    mov      r1, #1                   @ 02083C74 0110a0e3
    str      r1, [r0]                 @ 02083C78 001080e5
    pop      {r4, r5, r6, pc}         @ 02083C7C 7080bde8
    .word    0x0221F80C          @ 02083C80
    .word    0x02151B90          @ 02083C84 | ptr to string "/SPR_NCER.PAK"
    .word    0x0221F810          @ 02083C88
    .word    0x02151BA0          @ 02083C8C | ptr to string "/SPR_NANR.PAK"
    .word    0x0221F818          @ 02083C90
    .word    0x02151BB0          @ 02083C94 | ptr to string "/SPR_NCGR.PAK"
    .word    0x0221F820          @ 02083C98
    .word    0x02151BC0          @ 02083C9C | ptr to string "/SPR_NCBR.PAK"
    .word    0x0221F828          @ 02083CA0
    .word    0x02151BD0          @ 02083CA4 | ptr to string "/SPR_NCLR.PAK"
    .word    0x0221F830          @ 02083CA8
    .word    0x0221FFB8          @ 02083CAC
    .word    0x022208B8          @ 02083CB0
    .word    0x0221F838          @ 02083CB4

@ ======================================================================
@ thunk_02083CB8  [arm]  addr=0x02083CB8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02083CB8:
    .arm
    ldr      ip, [pc]                 @ 02083CB8 00c09fe5 | func pointer
    bx       ip                       @ 02083CBC 1cff2fe1
    .word    0x02083FC0          @ 02083CC0 | func pointer -> sub_02083FC0

@ ======================================================================
@ thunk_02083CC4  [arm]  addr=0x02083CC4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02083CC4:
    .arm
    ldr      ip, [pc]                 @ 02083CC4 00c09fe5 | func pointer
    bx       ip                       @ 02083CC8 1cff2fe1
    .word    0x0208414C          @ 02083CCC | func pointer -> sub_0208414C

@ ======================================================================
@ thunk_02083CD0  [arm]  addr=0x02083CD0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02083CD0:
    .arm
    ldr      ip, [pc]                 @ 02083CD0 00c09fe5 | func pointer
    bx       ip                       @ 02083CD4 1cff2fe1
    .word    0x020841E4          @ 02083CD8 | func pointer -> sub_020841E4

@ ======================================================================
@ sub_02083CDC  [arm]  addr=0x02083CDC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084270
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083CDC:
    .arm
    push     {r3, lr}                 @ 02083CDC 08402de9
    cmp      r0, #0                   @ 02083CE0 000050e3
    moveq    r0, #0                   @ 02083CE4 0000a003
    popeq    {r3, pc}                 @ 02083CE8 0880bd08
    bl       sub_02084270             @ 02083CEC 5f0100eb
    pop      {r3, pc}                 @ 02083CF0 0880bde8

@ ======================================================================
@ sub_02083CF4  [arm]  addr=0x02083CF4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020842C0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083CF4:
    .arm
    push     {r3, lr}                 @ 02083CF4 08402de9
    cmp      r0, #0                   @ 02083CF8 000050e3
    moveq    r0, #0                   @ 02083CFC 0000a003
    popeq    {r3, pc}                 @ 02083D00 0880bd08
    bl       sub_020842C0             @ 02083D04 6d0100eb
    pop      {r3, pc}                 @ 02083D08 0880bde8

@ ======================================================================
@ sub_02083D0C  [arm]  addr=0x02083D0C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084330
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083D0C:
    .arm
    push     {r3, lr}                 @ 02083D0C 08402de9
    cmp      r0, #0                   @ 02083D10 000050e3
    moveq    r0, #0                   @ 02083D14 0000a003
    popeq    {r3, pc}                 @ 02083D18 0880bd08
    bl       sub_02084330             @ 02083D1C 830100eb
    pop      {r3, pc}                 @ 02083D20 0880bde8

@ ======================================================================
@ sub_02083D24  [arm]  addr=0x02083D24 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083D24:
    .arm
    cmp      r2, #0                   @ 02083D24 000052e3
    ldrne    r3, [pc, #0x10]          @ 02083D28 10309f15 | ptr 0x0211D160
    lslne    r0, r0, #1               @ 02083D2C 8000a011
    ldrshne  r0, [r3, r0]             @ 02083D30 f0009311
    ldr      ip, [pc, #8]             @ 02083D34 08c09fe5 | func pointer
    mov      r3, #0                   @ 02083D38 0030a0e3
    bx       ip                       @ 02083D3C 1cff2fe1
    .word    0x0211D160          @ 02083D40
    .word    0x02083E20          @ 02083D44 | func pointer -> sub_02083E20

@ ======================================================================
@ thunk_02083D48  [arm]  addr=0x02083D48 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02083D48:
    .arm
    ldr      ip, [pc]                 @ 02083D48 00c09fe5 | func pointer
    bx       ip                       @ 02083D4C 1cff2fe1
    .word    0x02083E88          @ 02083D50 | func pointer -> sub_02083E88

@ ======================================================================
@ thunk_02083D54  [arm]  addr=0x02083D54 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02083D54:
    .arm
    ldr      ip, [pc]                 @ 02083D54 00c09fe5 | func pointer
    bx       ip                       @ 02083D58 1cff2fe1
    .word    0x02083EC4          @ 02083D5C | func pointer -> sub_02083EC4

@ ======================================================================
@ sub_02083D60  [arm]  addr=0x02083D60 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02083D60:
    .arm
    push     {r3, lr}                 @ 02083D60 08402de9
    ldr      r3, [pc, #0x44]          @ 02083D64 44309fe5 | ptr 0x0211E904
    ldr      r1, [pc, #0x44]          @ 02083D68 44109fe5
    mov      lr, #0                   @ 02083D6C 00e0a0e3

@ ======================================================================
@ sub_02083D70  [arm]  addr=0x02083D70 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083D70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083D70:
    .arm
    rsb      ip, lr, #0xbd0           @ 02083D70 bdce6ee2
    cmp      lr, ip                   @ 02083D74 0c005ee1
    bgt      loc_02083DA8             @ 02083D78 0a0000ca
    ldr      r2, [r3, lr, lsl #2]     @ 02083D7C 0e2193e7
    cmp      r0, r2                   @ 02083D80 020050e1
    moveq    r0, lr                   @ 02083D84 0e00a001
    popeq    {r3, pc}                 @ 02083D88 0880bd08
    ldr      r2, [r3, ip, lsl #2]     @ 02083D8C 0c2193e7
    cmp      r0, r2                   @ 02083D90 020050e1
    moveq    r0, ip                   @ 02083D94 0c00a001
    popeq    {r3, pc}                 @ 02083D98 0880bd08
    add      lr, lr, #1               @ 02083D9C 01e08ee2
    cmp      lr, r1                   @ 02083DA0 01005ee1
    blt      sub_02083D70             @ 02083DA4 f1ffffba
loc_02083DA8:
    mvn      r0, #0                   @ 02083DA8 0000e0e3
    pop      {r3, pc}                 @ 02083DAC 0880bde8
    .word    0x0211E904          @ 02083DB0
    .word    0x00000BD1          @ 02083DB4

@ ======================================================================
@ sub_02083DB8  [arm]  addr=0x02083DB8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083DB8:
    .arm
    mov      r2, #0                   @ 02083DB8 0020a0e3
    mvn      r3, #0                   @ 02083DBC 0030e0e3
    mov      r1, #2                   @ 02083DC0 0210a0e3
    str      r3, [r0]                 @ 02083DC4 003080e5
    strb     r2, [r0, #4]             @ 02083DC8 0420c0e5
    str      r1, [r0, #8]             @ 02083DCC 081080e5
    str      r2, [r0, #0xc]           @ 02083DD0 0c2080e5
    str      r2, [r0, #0x10]          @ 02083DD4 102080e5
    str      r2, [r0, #0x14]          @ 02083DD8 142080e5
    bx       lr                       @ 02083DDC 1eff2fe1

@ ======================================================================
@ sub_02083DE0  [arm]  addr=0x02083DE0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083DE0:
    .arm
    mov      r1, #0                   @ 02083DE0 0010a0e3
    mvn      r2, #0                   @ 02083DE4 0020e0e3
    str      r2, [r0]                 @ 02083DE8 002080e5
    str      r1, [r0, #4]             @ 02083DEC 041080e5
    str      r1, [r0, #8]             @ 02083DF0 081080e5
    str      r1, [r0, #0xc]           @ 02083DF4 0c1080e5
    str      r1, [r0, #0x10]          @ 02083DF8 101080e5
    str      r1, [r0, #0x14]          @ 02083DFC 141080e5
    bx       lr                       @ 02083E00 1eff2fe1

@ ======================================================================
@ sub_02083E04  [arm]  addr=0x02083E04 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02083E04:
    .arm
    mov      r1, #0                   @ 02083E04 0010a0e3
    mvn      r2, #0                   @ 02083E08 0020e0e3
    str      r2, [r0]                 @ 02083E0C 002080e5
    str      r1, [r0, #4]             @ 02083E10 041080e5
    str      r1, [r0, #8]             @ 02083E14 081080e5
    str      r1, [r0, #0xc]           @ 02083E18 0c1080e5
    bx       lr                       @ 02083E1C 1eff2fe1

@ ======================================================================
@ sub_02083E20  [arm]  addr=0x02083E20 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083E20:
    .arm
    push     {r4, r5, r6, lr}         @ 02083E20 70402de9
    ldr      r5, [pc, #0x58]          @ 02083E24 58509fe5
    mov      r6, #0                   @ 02083E28 0060a0e3
    mov      ip, #0x18                @ 02083E2C 18c0a0e3

@ ======================================================================
@ sub_02083E30  [arm]  addr=0x02083E30 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083E30
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083E30:
    .arm
    mul      r4, r6, ip               @ 02083E30 960c04e0
    ldr      lr, [r5, r4]             @ 02083E34 04e095e7
    add      r4, r5, r4               @ 02083E38 044085e0
    cmp      lr, r0                   @ 02083E3C 00005ee1
    ldrbeq   lr, [r4, #4]             @ 02083E40 04e0d405
    cmpeq    lr, r1                   @ 02083E44 01005e01
    ldreq    lr, [r4, #8]             @ 02083E48 08e09405
    cmpeq    lr, r2                   @ 02083E4C 02005e01
    bne      loc_02083E70             @ 02083E50 0600001a
    cmp      r3, #0                   @ 02083E54 000053e3
    movne    r0, r4                   @ 02083E58 0400a011
    popne    {r4, r5, r6, pc}         @ 02083E5C 7080bd18
    ldrbeq   lr, [r4, #5]             @ 02083E60 05e0d405
    cmpeq    lr, #0                   @ 02083E64 00005e03
    moveq    r0, r4                   @ 02083E68 0400a001
    popeq    {r4, r5, r6, pc}         @ 02083E6C 7080bd08
loc_02083E70:
    add      r6, r6, #1               @ 02083E70 016086e2
    cmp      r6, #0x60                @ 02083E74 600056e3
    blt      sub_02083E30             @ 02083E78 ecffffba
    mov      r0, #0                   @ 02083E7C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02083E80 7080bde8
    .word    0x0221FFB8          @ 02083E84

@ ======================================================================
@ sub_02083E88  [arm]  addr=0x02083E88 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083E88:
    .arm
    push     {r3, lr}                 @ 02083E88 08402de9
    ldr      ip, [pc, #0x2c]          @ 02083E8C 2cc09fe5
    mov      lr, #0                   @ 02083E90 00e0a0e3
    mov      r1, #0x18                @ 02083E94 1810a0e3

@ ======================================================================
@ sub_02083E98  [arm]  addr=0x02083E98 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083E98
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083E98:
    .arm
    mul      r3, lr, r1               @ 02083E98 9e0103e0
    ldr      r2, [ip, r3]             @ 02083E9C 03209ce7
    cmp      r2, r0                   @ 02083EA0 000052e1
    addeq    r0, ip, r3               @ 02083EA4 03008c00
    popeq    {r3, pc}                 @ 02083EA8 0880bd08
    add      lr, lr, #1               @ 02083EAC 01e08ee2
    cmp      lr, #0x60                @ 02083EB0 60005ee3
    blt      sub_02083E98             @ 02083EB4 f7ffffba
    mov      r0, #0                   @ 02083EB8 0000a0e3
    pop      {r3, pc}                 @ 02083EBC 0880bde8
    .word    0x022208B8          @ 02083EC0

@ ======================================================================
@ sub_02083EC4  [arm]  addr=0x02083EC4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083EC4:
    .arm
    push     {r3, lr}                 @ 02083EC4 08402de9
    ldr      ip, [pc, #0x2c]          @ 02083EC8 2cc09fe5
    mov      lr, #0                   @ 02083ECC 00e0a0e3
    mov      r1, #0x14                @ 02083ED0 1410a0e3

@ ======================================================================
@ sub_02083ED4  [arm]  addr=0x02083ED4 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083ED4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083ED4:
    .arm
    mul      r3, lr, r1               @ 02083ED4 9e0103e0
    ldr      r2, [ip, r3]             @ 02083ED8 03209ce7
    cmp      r2, r0                   @ 02083EDC 000052e1
    addeq    r0, ip, r3               @ 02083EE0 03008c00
    popeq    {r3, pc}                 @ 02083EE4 0880bd08
    add      lr, lr, #1               @ 02083EE8 01e08ee2
    cmp      lr, #0x60                @ 02083EEC 60005ee3
    blt      sub_02083ED4             @ 02083EF0 f7ffffba
    mov      r0, #0                   @ 02083EF4 0000a0e3
    pop      {r3, pc}                 @ 02083EF8 0880bde8
    .word    0x0221F838          @ 02083EFC

@ ======================================================================
@ sub_02083F00  [arm]  addr=0x02083F00 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F00:
    .arm
    push     {r3, lr}                 @ 02083F00 08402de9
    ldr      ip, [pc, #0x30]          @ 02083F04 30c09fe5
    mov      lr, #0                   @ 02083F08 00e0a0e3
    mov      r0, #0x18                @ 02083F0C 1800a0e3
    mvn      r1, #0                   @ 02083F10 0010e0e3

@ ======================================================================
@ sub_02083F14  [arm]  addr=0x02083F14 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083F14
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F14:
    .arm
    mul      r3, lr, r0               @ 02083F14 9e0003e0
    ldr      r2, [ip, r3]             @ 02083F18 03209ce7
    cmp      r2, r1                   @ 02083F1C 010052e1
    addeq    r0, ip, r3               @ 02083F20 03008c00
    popeq    {r3, pc}                 @ 02083F24 0880bd08
    add      lr, lr, #1               @ 02083F28 01e08ee2
    cmp      lr, #0x60                @ 02083F2C 60005ee3
    blt      sub_02083F14             @ 02083F30 f7ffffba
    mov      r0, #0                   @ 02083F34 0000a0e3
    pop      {r3, pc}                 @ 02083F38 0880bde8
    .word    0x0221FFB8          @ 02083F3C

@ ======================================================================
@ sub_02083F40  [arm]  addr=0x02083F40 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F40:
    .arm
    push     {r3, lr}                 @ 02083F40 08402de9
    ldr      ip, [pc, #0x30]          @ 02083F44 30c09fe5
    mov      lr, #0                   @ 02083F48 00e0a0e3
    mov      r0, #0x18                @ 02083F4C 1800a0e3
    mvn      r1, #0                   @ 02083F50 0010e0e3

@ ======================================================================
@ sub_02083F54  [arm]  addr=0x02083F54 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083F54
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F54:
    .arm
    mul      r3, lr, r0               @ 02083F54 9e0003e0
    ldr      r2, [ip, r3]             @ 02083F58 03209ce7
    cmp      r2, r1                   @ 02083F5C 010052e1
    addeq    r0, ip, r3               @ 02083F60 03008c00
    popeq    {r3, pc}                 @ 02083F64 0880bd08
    add      lr, lr, #1               @ 02083F68 01e08ee2
    cmp      lr, #0x60                @ 02083F6C 60005ee3
    blt      sub_02083F54             @ 02083F70 f7ffffba
    mov      r0, #0                   @ 02083F74 0000a0e3
    pop      {r3, pc}                 @ 02083F78 0880bde8
    .word    0x022208B8          @ 02083F7C

@ ======================================================================
@ sub_02083F80  [arm]  addr=0x02083F80 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F80:
    .arm
    push     {r3, lr}                 @ 02083F80 08402de9
    ldr      ip, [pc, #0x30]          @ 02083F84 30c09fe5
    mov      lr, #0                   @ 02083F88 00e0a0e3
    mov      r0, #0x14                @ 02083F8C 1400a0e3
    mvn      r1, #0                   @ 02083F90 0010e0e3

@ ======================================================================
@ sub_02083F94  [arm]  addr=0x02083F94 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02083F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083F94:
    .arm
    mul      r3, lr, r0               @ 02083F94 9e0003e0
    ldr      r2, [ip, r3]             @ 02083F98 03209ce7
    cmp      r2, r1                   @ 02083F9C 010052e1
    addeq    r0, ip, r3               @ 02083FA0 03008c00
    popeq    {r3, pc}                 @ 02083FA4 0880bd08
    add      lr, lr, #1               @ 02083FA8 01e08ee2
    cmp      lr, #0x60                @ 02083FAC 60005ee3
    blt      sub_02083F94             @ 02083FB0 f7ffffba
    mov      r0, #0                   @ 02083FB4 0000a0e3
    pop      {r3, pc}                 @ 02083FB8 0880bde8
    .word    0x0221F838          @ 02083FBC

@ ======================================================================
@ sub_02083FC0  [arm]  addr=0x02083FC0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083FF0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02083FC0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02083FC0 f8432de9
    movs     sb, r0                   @ 02083FC4 0090b0e1
    mov      r8, r1                   @ 02083FC8 0180a0e1
    mov      r7, r2                   @ 02083FCC 0270a0e1
    mov      r6, r3                   @ 02083FD0 0360a0e1
    mov      r4, #0                   @ 02083FD4 0040a0e3
    bmi      loc_02083FE8             @ 02083FD8 0200004a
    ldr      r0, [pc, #0x15c]         @ 02083FDC 5c019fe5
    cmp      sb, r0                   @ 02083FE0 000059e1
    blt      sub_02083FF0             @ 02083FE4 010000ba
loc_02083FE8:
    mov      r0, #0                   @ 02083FE8 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02083FEC f883bde8

@ ======================================================================
@ sub_02083FF0  [arm]  addr=0x02083FF0 size=0x118  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083E20, sub_02083F00, sub_0208A23C, sub_02028CEC, sub_0208412C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02083FF0:
    .arm
    cmp      r7, #1                   @ 02083FF0 010057e3
    ldreq    r1, [pc, #0x148]         @ 02083FF4 48119f05 | ptr 0x0211D160
    lsleq    r2, sb, #1               @ 02083FF8 8920a001
    ldrsheq  r1, [r1, r2]             @ 02083FFC f2109101
    rsbeq    r0, r0, #0xbd0           @ 02084000 bd0e6002
    cmpeq    r1, r0                   @ 02084004 00005101
    moveq    r0, r4                   @ 02084008 0400a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0208400C f883bd08
    cmp      r8, #0xf                 @ 02084010 0f0058e3
    andhi    r8, r8, #0xf             @ 02084014 0f800882
    cmp      r7, #1                   @ 02084018 010057e3
    moveq    r8, #0                   @ 0208401C 0080a003
    cmp      r7, #0                   @ 02084020 000057e3
    ldrne    r0, [pc, #0x118]         @ 02084024 18019f15 | ptr 0x0211D160
    lslne    r1, sb, #1               @ 02084028 8910a011
    ldrshne  sb, [r0, r1]             @ 0208402C f1909011
    cmp      r6, #1                   @ 02084030 010056e3
    moveq    r5, #0                   @ 02084034 0050a003
    beq      loc_02084054             @ 02084038 0500000a
    mov      r0, sb                   @ 0208403C 0900a0e1
    mov      r1, r8                   @ 02084040 0810a0e1
    mov      r2, r7                   @ 02084044 0720a0e1
    mov      r3, #0                   @ 02084048 0030a0e3
    bl       sub_02083E20             @ 0208404C 73ffffeb
    mov      r5, r0                   @ 02084050 0050a0e1
loc_02084054:
    cmp      r5, #0                   @ 02084054 000055e3
    bne      sub_0208412C             @ 02084058 3300001a
    bl       sub_02083F00             @ 0208405C a7ffffeb
    mov      r5, r0                   @ 02084060 0050a0e1
    str      sb, [r5]                 @ 02084064 009085e5
    strb     r8, [r5, #4]             @ 02084068 0480c5e5
    str      r7, [r5, #8]             @ 0208406C 087085e5
    mov      r0, #0                   @ 02084070 0000a0e3
    str      r0, [r5, #0xc]           @ 02084074 0c0085e5
    cmp      r6, #0                   @ 02084078 000056e3
    movne    r0, #1                   @ 0208407C 0100a013
    strb     r0, [r5, #5]             @ 02084080 0500c5e5
    ldr      r0, [r5, #8]             @ 02084084 080095e5
    mov      r1, #2                   @ 02084088 0210a0e3
    cmp      r0, #0                   @ 0208408C 000050e3
    ldr      r0, [pc, #0xb0]          @ 02084090 b0009fe5
    movne    r1, #3                   @ 02084094 0310a013
    add      r0, r0, r1, lsl #3       @ 02084098 810180e0
    ldr      r2, [r5]                 @ 0208409C 002095e5
    ldm      r0, {r0, r1}             @ 020840A0 030090e8
    bl       sub_0208A23C             @ 020840A4 641800eb
    str      r0, [r5, #0x10]          @ 020840A8 100085e5
    add      r1, r5, #0x14            @ 020840AC 141085e2
    bl       sub_02028CEC             @ 020840B0 0d93feeb
    ldr      r0, [r5, #0x14]          @ 020840B4 140095e5
    ldr      r0, [r0, #4]             @ 020840B8 040090e5
    cmp      r0, #3                   @ 020840BC 030050e3
    bne      loc_020840D0             @ 020840C0 0200001a
    ldrb     r0, [r5, #4]             @ 020840C4 0400d5e5
    cmp      r0, #0                   @ 020840C8 000050e3
    strbne   r4, [r5, #4]             @ 020840CC 0440c515
loc_020840D0:
    ldr      r2, [r5, #0x14]          @ 020840D0 142095e5
    ldr      r0, [r2, #4]             @ 020840D4 040092e5
    cmp      r0, #4                   @ 020840D8 040050e3
    bne      sub_0208412C             @ 020840DC 1200001a
    ldrb     r1, [r5, #4]             @ 020840E0 0410d5e5
    cmp      r1, #0                   @ 020840E4 000051e3
    beq      sub_0208412C             @ 020840E8 0f00000a
    ldr      r0, [r2, #0x10]          @ 020840EC 100092e5
    lsl      r1, r1, #4               @ 020840F0 0112a0e1
    cmp      r0, #0                   @ 020840F4 000050e3
    and      r3, r1, #0xff            @ 020840F8 ff3001e2
    ldr      r2, [r2, #0x14]          @ 020840FC 142092e5
    mov      r1, #0                   @ 02084100 0010a0e3
    bls      sub_0208412C             @ 02084104 0800009a

@ ======================================================================
@ sub_02084108  [arm]  addr=0x02084108 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084108
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084108:
    .arm
    ldrb     r0, [r2, r1]             @ 02084108 0100d2e7
    cmp      r0, #0                   @ 0208410C 000050e3
    addne    r0, r3, r0               @ 02084110 00008310
    strbne   r0, [r2, r1]             @ 02084114 0100c217
    ldr      r0, [r5, #0x14]          @ 02084118 140095e5
    add      r1, r1, #1               @ 0208411C 011081e2
    ldr      r0, [r0, #0x10]          @ 02084120 100090e5
    cmp      r1, r0                   @ 02084124 000051e1
    blo      sub_02084108             @ 02084128 f6ffff3a

@ ======================================================================
@ sub_0208412C  [arm]  addr=0x0208412C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208412C:
    .arm
    ldr      r1, [r5, #0xc]           @ 0208412C 0c1095e5
    mov      r0, r5                   @ 02084130 0500a0e1
    add      r1, r1, #1               @ 02084134 011081e2
    str      r1, [r5, #0xc]           @ 02084138 0c1085e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0208413C f883bde8
    .word    0x00000BD1          @ 02084140
    .word    0x0211D160          @ 02084144
    .word    0x0221F810          @ 02084148

@ ======================================================================
@ sub_0208414C  [arm]  addr=0x0208414C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208416C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0208414C:
    .arm
    push     {r3, r4, r5, lr}         @ 0208414C 38402de9
    movs     r5, r0                   @ 02084150 0050b0e1
    bmi      loc_02084164             @ 02084154 0200004a
    ldr      r1, [pc, #0x78]          @ 02084158 78109fe5
    cmp      r5, r1                   @ 0208415C 010055e1
    blt      sub_0208416C             @ 02084160 010000ba
loc_02084164:
    mov      r0, #0                   @ 02084164 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02084168 3880bde8

@ ======================================================================
@ sub_0208416C  [arm]  addr=0x0208416C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083E88, sub_02083F40, sub_0208A23C, sub_02028BEC, thunk_02028A48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208416C:
    .arm
    bl       sub_02083E88             @ 0208416C 45ffffeb
    movs     r4, r0                   @ 02084170 0040b0e1
    bne      loc_020841C4             @ 02084174 1200001a
    bl       sub_02083F40             @ 02084178 70ffffeb
    mov      r4, r0                   @ 0208417C 0040a0e1
    str      r5, [r4]                 @ 02084180 005084e5
    mov      r0, #0                   @ 02084184 0000a0e3
    str      r0, [r4, #4]             @ 02084188 040084e5
    ldr      r0, [pc, #0x48]          @ 0208418C 48009fe5
    ldr      r2, [r4]                 @ 02084190 002094e5
    ldm      r0, {r0, r1}             @ 02084194 030090e8
    bl       sub_0208A23C             @ 02084198 271800eb
    add      r1, r4, #0xc             @ 0208419C 0c1084e2
    str      r0, [r4, #8]             @ 020841A0 080084e5
    bl       sub_02028BEC             @ 020841A4 9092feeb
    ldr      r0, [pc, #0x30]          @ 020841A8 30009fe5
    ldr      r2, [r4]                 @ 020841AC 002094e5
    ldm      r0, {r0, r1}             @ 020841B0 030090e8
    bl       sub_0208A23C             @ 020841B4 201800eb
    add      r1, r4, #0x14            @ 020841B8 141084e2
    str      r0, [r4, #0x10]          @ 020841BC 100084e5
    bl       thunk_02028A48           @ 020841C0 2092feeb
loc_020841C4:
    ldr      r1, [r4, #4]             @ 020841C4 041094e5
    mov      r0, r4                   @ 020841C8 0400a0e1
    add      r1, r1, #1               @ 020841CC 011081e2
    str      r1, [r4, #4]             @ 020841D0 041084e5
    pop      {r3, r4, r5, pc}         @ 020841D4 3880bde8
    .word    0x00000BD1          @ 020841D8
    .word    0x0221F810          @ 020841DC
    .word    0x0221F818          @ 020841E0

@ ======================================================================
@ sub_020841E4  [arm]  addr=0x020841E4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084204
@   - Called from 0 known site(s)
@ ======================================================================
sub_020841E4:
    .arm
    push     {r3, r4, r5, lr}         @ 020841E4 38402de9
    movs     r4, r0                   @ 020841E8 0040b0e1
    bmi      loc_020841FC             @ 020841EC 0200004a
    ldr      r1, [pc, #0x70]          @ 020841F0 70109fe5
    cmp      r4, r1                   @ 020841F4 010054e1
    blt      sub_02084204             @ 020841F8 010000ba
loc_020841FC:
    mov      r0, #0                   @ 020841FC 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02084200 3880bde8

@ ======================================================================
@ sub_02084204  [arm]  addr=0x02084204 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083EC4, sub_02083F80, sub_0208A23C, sub_02028DC0, sub_02028D84
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084204:
    .arm
    bl       sub_02083EC4             @ 02084204 2effffeb
    movs     r5, r0                   @ 02084208 0050b0e1
    bne      loc_02084254             @ 0208420C 1000001a
    bl       sub_02083F80             @ 02084210 5affffeb
    mov      r5, r0                   @ 02084214 0050a0e1
    str      r4, [r5]                 @ 02084218 004085e5
    mov      r4, #0                   @ 0208421C 0040a0e3
    str      r4, [r5, #4]             @ 02084220 044085e5
    ldr      r0, [pc, #0x40]          @ 02084224 40009fe5
    ldr      r2, [r5]                 @ 02084228 002095e5
    ldm      r0, {r0, r1}             @ 0208422C 030090e8
    bl       sub_0208A23C             @ 02084230 011800eb
    add      r1, r5, #0x10            @ 02084234 101085e2
    str      r0, [r5, #8]             @ 02084238 080085e5
    bl       sub_02028DC0             @ 0208423C df92feeb
    cmp      r0, #0                   @ 02084240 000050e3
    streq    r4, [r5, #0x10]          @ 02084244 10408505
    ldr      r0, [r5, #8]             @ 02084248 080095e5
    add      r1, r5, #0xc             @ 0208424C 0c1085e2
    bl       sub_02028D84             @ 02084250 cb92feeb
loc_02084254:
    ldr      r1, [r5, #4]             @ 02084254 041095e5
    mov      r0, r5                   @ 02084258 0500a0e1
    add      r1, r1, #1               @ 0208425C 011081e2
    str      r1, [r5, #4]             @ 02084260 041085e5
    pop      {r3, r4, r5, pc}         @ 02084264 3880bde8
    .word    0x00000BD1          @ 02084268
    .word    0x0221F830          @ 0208426C

@ ======================================================================
@ sub_02084270  [arm]  addr=0x02084270 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, sub_02083DB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084270:
    .arm
    push     {r3, r4, r5, lr}         @ 02084270 38402de9
    mov      r5, r0                   @ 02084274 0050a0e1
    ldr      r0, [r5, #0xc]           @ 02084278 0c0095e5
    sub      r0, r0, #1               @ 0208427C 010040e2
    str      r0, [r5, #0xc]           @ 02084280 0c0085e5
    cmp      r0, #0                   @ 02084284 000050e3
    bgt      loc_020842B4             @ 02084288 090000ca
    ldr      r4, [r5, #0x10]          @ 0208428C 104095e5
    cmp      r4, #0                   @ 02084290 000054e3
    beq      loc_0208429C             @ 02084294 0000000a
    bl       alloc_count_dec          @ 02084298 a4d7ffeb
loc_0208429C:
    ldr      r0, [pc, #0x18]          @ 0208429C 18009fe5
    mov      r1, r4                   @ 020842A0 0410a0e1
    ldr      r0, [r0]                 @ 020842A4 000090e5
    bl       heap_free                @ 020842A8 1391feeb
    mov      r0, r5                   @ 020842AC 0500a0e1
    bl       sub_02083DB8             @ 020842B0 c0feffeb
loc_020842B4:
    mov      r0, #1                   @ 020842B4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020842B8 3880bde8
    .word    0x02173614          @ 020842BC

@ ======================================================================
@ sub_020842C0  [arm]  addr=0x020842C0 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, sub_02083DE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020842C0:
    .arm
    push     {r3, r4, r5, lr}         @ 020842C0 38402de9
    mov      r5, r0                   @ 020842C4 0050a0e1
    ldr      r0, [r5, #4]             @ 020842C8 040095e5
    sub      r0, r0, #1               @ 020842CC 010040e2
    str      r0, [r5, #4]             @ 020842D0 040085e5
    cmp      r0, #0                   @ 020842D4 000050e3
    bgt      loc_02084324             @ 020842D8 110000ca
    ldr      r4, [r5, #8]             @ 020842DC 084095e5
    cmp      r4, #0                   @ 020842E0 000054e3
    beq      loc_020842EC             @ 020842E4 0000000a
    bl       alloc_count_dec          @ 020842E8 90d7ffeb
loc_020842EC:
    ldr      r0, [pc, #0x38]          @ 020842EC 38009fe5
    mov      r1, r4                   @ 020842F0 0410a0e1
    ldr      r0, [r0]                 @ 020842F4 000090e5
    bl       heap_free                @ 020842F8 ff90feeb
    ldr      r4, [r5, #0x10]          @ 020842FC 104095e5
    cmp      r4, #0                   @ 02084300 000054e3
    beq      loc_0208430C             @ 02084304 0000000a
    bl       alloc_count_dec          @ 02084308 88d7ffeb
loc_0208430C:
    ldr      r0, [pc, #0x18]          @ 0208430C 18009fe5
    mov      r1, r4                   @ 02084310 0410a0e1
    ldr      r0, [r0]                 @ 02084314 000090e5
    bl       heap_free                @ 02084318 f790feeb
    mov      r0, r5                   @ 0208431C 0500a0e1
    bl       sub_02083DE0             @ 02084320 aefeffeb
loc_02084324:
    mov      r0, #1                   @ 02084324 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02084328 3880bde8
    .word    0x02173614          @ 0208432C

@ ======================================================================
@ sub_02084330  [arm]  addr=0x02084330 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, sub_02083E04
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084330:
    .arm
    push     {r3, r4, r5, lr}         @ 02084330 38402de9
    mov      r5, r0                   @ 02084334 0050a0e1
    ldr      r0, [r5, #4]             @ 02084338 040095e5
    sub      r0, r0, #1               @ 0208433C 010040e2
    str      r0, [r5, #4]             @ 02084340 040085e5
    cmp      r0, #0                   @ 02084344 000050e3
    bgt      loc_02084374             @ 02084348 090000ca
    ldr      r4, [r5, #8]             @ 0208434C 084095e5
    cmp      r4, #0                   @ 02084350 000054e3
    beq      loc_0208435C             @ 02084354 0000000a
    bl       alloc_count_dec          @ 02084358 74d7ffeb
loc_0208435C:
    ldr      r0, [pc, #0x18]          @ 0208435C 18009fe5
    mov      r1, r4                   @ 02084360 0410a0e1
    ldr      r0, [r0]                 @ 02084364 000090e5
    bl       heap_free                @ 02084368 e390feeb
    mov      r0, r5                   @ 0208436C 0500a0e1
    bl       sub_02083E04             @ 02084370 a3feffeb
loc_02084374:
    mov      r0, #1                   @ 02084374 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02084378 3880bde8
    .word    0x02173614          @ 0208437C

@ ======================================================================
@ sub_02084380  [arm]  addr=0x02084380 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084380:
    .arm
    lsl      r1, r1, #0x10            @ 02084380 0118a0e1
    lsr      r1, r1, #0x10            @ 02084384 2118a0e1
    orr      r0, r1, r0, lsl #16      @ 02084388 000881e1
    bx       lr                       @ 0208438C 1eff2fe1

@ ======================================================================
@ thunk_02084390  [arm]  addr=0x02084390 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02084390:
    .arm
    lsr      r0, r0, #0x10            @ 02084390 2008a0e1
    and      r0, r0, #0xff            @ 02084394 ff0000e2
    bx       lr                       @ 02084398 1eff2fe1

@ ======================================================================
@ thunk_0208439C  [arm]  addr=0x0208439C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0208439C:
    .arm
    lsl      r0, r0, #0x10            @ 0208439C 0008a0e1
    lsr      r0, r0, #0x10            @ 020843A0 2008a0e1
    bx       lr                       @ 020843A4 1eff2fe1

@ ======================================================================
@ obj_handle_lookup  [arm]  addr=0x020843A8 size=0x8C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: thunk_02084390, thunk_0208439C, sub_02084434, sub_02028040
@   - Called from 27 known site(s)
@ ======================================================================
obj_handle_lookup:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020843A8 f0412de9
    ldr      r1, [pc, #0xa4]          @ 020843AC a4109fe5
    mov      r4, r0                   @ 020843B0 0040a0e1
    ldr      r1, [r1]                 @ 020843B4 001091e5
    cmp      r1, #0                   @ 020843B8 000051e3
    moveq    r0, #0                   @ 020843BC 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 020843C0 f081bd08
    bl       thunk_02084390           @ 020843C4 f1ffffeb
    mov      r5, r0                   @ 020843C8 0050a0e1
    mov      r0, r4                   @ 020843CC 0400a0e1
    bl       thunk_0208439C           @ 020843D0 f1ffffeb
    mov      r4, r0                   @ 020843D4 0040a0e1
    cmp      r4, #0x100               @ 020843D8 010c54e3
    blo      sub_02084434             @ 020843DC 1400003a
    mov      r0, #0xc                 @ 020843E0 0c00a0e3
    mul      r8, r5, r0               @ 020843E4 950008e0
    ldr      r7, [pc, #0x6c]          @ 020843E8 6c709fe5
    mov      r1, #0                   @ 020843EC 0010a0e3
    add      r0, r7, r8               @ 020843F0 080087e0
    bl       sub_02028040             @ 020843F4 118ffeeb
    cmp      r0, #0                   @ 020843F8 000050e3
    beq      loc_0208442C             @ 020843FC 0a00000a
    mov      r5, #0                   @ 02084400 0050a0e3
    mov      r6, #8                   @ 02084404 0860a0e3
loc_02084408:
    ldr      r0, [r6]                 @ 02084408 000096e5
    cmp      r0, r4                   @ 0208440C 040050e1
    moveq    r0, #0                   @ 02084410 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02084414 f081bd08
    mov      r1, r5                   @ 02084418 0510a0e1
    add      r0, r7, r8               @ 0208441C 080087e0
    bl       sub_02028040             @ 02084420 068ffeeb
    cmp      r0, #0                   @ 02084424 000050e3
    bne      loc_02084408             @ 02084428 f6ffff1a
loc_0208442C:
    mov      r0, #0                   @ 0208442C 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02084430 f081bde8

@ ======================================================================
@ sub_02084434  [arm]  addr=0x02084434 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084434:
    .arm
    mov      r0, #0xdc                @ 02084434 dc00a0e3
    mul      r1, r4, r0               @ 02084438 940001e0
    ldr      r0, [pc, #0x1c]          @ 0208443C 1c009fe5
    ldr      r0, [r0, r1]             @ 02084440 010090e7
    cmp      r0, #0                   @ 02084444 000050e3
    moveq    r0, #0                   @ 02084448 0000a003
    ldrne    r0, [pc, #0x10]          @ 0208444C 10009f15
    addne    r0, r0, r1               @ 02084450 01008010
    pop      {r4, r5, r6, r7, r8, pc} @ 02084454 f081bde8
    .word    0x022211B8          @ 02084458
    .word    0x022211D8          @ 0208445C
    .word    0x0222141C          @ 02084460
    .word    0x022213FC          @ 02084464

@ ======================================================================
@ sub_02084468  [arm]  addr=0x02084468 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02027FE0, sub_02028040, sub_020844D8, sub_020844E8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02084468:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02084468 f8432de9
    mov      r4, r0                   @ 0208446C 0040a0e1
    ldr      r3, [r4]                 @ 02084470 003094e5
    mov      r0, #0xc                 @ 02084474 0c00a0e3
    mul      r5, r3, r0               @ 02084478 930005e0
    mov      sb, r1                   @ 0208447C 0190a0e1
    cmp      r2, #0                   @ 02084480 000052e3
    ldr      r6, [pc, #0x8c]          @ 02084484 8c609fe5
    beq      loc_020844A4             @ 02084488 0500000a
    ldrh     r0, [r4, #0x14]          @ 0208448C b401d4e1
    cmp      r0, sb                   @ 02084490 090050e1
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02084494 f883bd08
    mov      r1, r4                   @ 02084498 0410a0e1
    add      r0, r6, r5               @ 0208449C 050086e0
    bl       sub_02027FE0             @ 020844A0 ce8efeeb
loc_020844A4:
    mov      r7, #0                   @ 020844A4 0070a0e3
    mov      r1, r7                   @ 020844A8 0710a0e1
    add      r0, r6, r5               @ 020844AC 050086e0
    sub      r8, r7, #1               @ 020844B0 018047e2
    bl       sub_02028040             @ 020844B4 e18efeeb
    movs     r1, r0                   @ 020844B8 0010b0e1
    beq      sub_020844E8             @ 020844BC 0900000a
loc_020844C0:
    cmp      sb, r8                   @ 020844C0 080059e1
    ldrh     r8, [r1, #0x14]          @ 020844C4 b481d1e1
    blt      sub_020844D8             @ 020844C8 020000ba
    cmp      sb, r8                   @ 020844CC 080059e1
    movlt    r7, r1                   @ 020844D0 0170a0b1
    blt      sub_020844E8             @ 020844D4 030000ba

@ ======================================================================
@ sub_020844D8  [arm]  addr=0x020844D8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028040
@   - Called from 1 known site(s)
@ ======================================================================
sub_020844D8:
    .arm
    add      r0, r6, r5               @ 020844D8 050086e0
    bl       sub_02028040             @ 020844DC d78efeeb
    movs     r1, r0                   @ 020844E0 0010b0e1
    bne      loc_020844C0             @ 020844E4 f5ffff1a

@ ======================================================================
@ sub_020844E8  [arm]  addr=0x020844E8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027F7C, sub_02027ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020844E8:
    .arm
    cmp      r7, #0                   @ 020844E8 000057e3
    beq      loc_02084504             @ 020844EC 0400000a
    mov      r1, r7                   @ 020844F0 0710a0e1
    mov      r2, r4                   @ 020844F4 0420a0e1
    add      r0, r6, r5               @ 020844F8 050086e0
    bl       sub_02027F7C             @ 020844FC 9e8efeeb
    b        loc_02084510             @ 02084500 020000ea
loc_02084504:
    mov      r1, r4                   @ 02084504 0410a0e1
    add      r0, r6, r5               @ 02084508 050086e0
    bl       sub_02027ED8             @ 0208450C 718efeeb
loc_02084510:
    strh     sb, [r4, #0x14]          @ 02084510 b491c4e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02084514 f883bde8
    .word    0x022211D8          @ 02084518

@ ======================================================================
@ sub_0208451C  [arm]  addr=0x0208451C size=0x148  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02028040, sub_02027FE0, heap_alloc, alloc_count_inc, mi_cpu_fill8, cache_mpu_020076A4, sub_02084468
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208451C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0208451C f8402de9
    ldr      r6, [pc, #0x124]         @ 02084520 24619fe5
    mov      r4, #0                   @ 02084524 0040a0e3
    mov      r7, r0                   @ 02084528 0070a0e1
    mov      r0, r6                   @ 0208452C 0600a0e1
    mov      r1, r4                   @ 02084530 0410a0e1
    bl       sub_02028040             @ 02084534 c18efeeb
    movs     r5, r0                   @ 02084538 0050b0e1
    beq      loc_02084578             @ 0208453C 0d00000a
    mov      r0, r6                   @ 02084540 0600a0e1
    mov      r1, r5                   @ 02084544 0510a0e1
    bl       sub_02027FE0             @ 02084548 a48efeeb
    ldr      r1, [pc, #0xfc]          @ 0208454C fc109fe5
    str      r7, [r5]                 @ 02084550 007085e5
    ldr      r0, [pc, #0xf8]          @ 02084554 f8009fe5
    sub      r1, r5, r1               @ 02084558 011045e0
    umull    r0, r2, r1, r0           @ 0208455C 910082e0
    sub      r0, r1, r2               @ 02084560 020041e0
    add      r2, r2, r0, lsr #1       @ 02084564 a02082e0
    str      r4, [r5, #4]             @ 02084568 044085e5
    lsr      r2, r2, #7               @ 0208456C a223a0e1
    str      r2, [r5, #8]             @ 02084570 082085e5
    b        loc_020845DC             @ 02084574 180000ea
loc_02084578:
    ldr      r0, [pc, #0xd8]          @ 02084578 d8009fe5
    mov      r1, #0xdc                @ 0208457C dc10a0e3
    ldr      r0, [r0]                 @ 02084580 000090e5
    mov      r2, #4                   @ 02084584 0420a0e3
    bl       heap_alloc               @ 02084588 4f90feeb
    movs     r5, r0                   @ 0208458C 0050b0e1
    beq      loc_02084598             @ 02084590 0000000a
    bl       alloc_count_inc          @ 02084594 dfd6ffeb
loc_02084598:
    mov      r0, r5                   @ 02084598 0500a0e1
    mov      r1, #0                   @ 0208459C 0010a0e3
    mov      r2, #0xdc                @ 020845A0 dc20a0e3
    bl       mi_cpu_fill8             @ 020845A4 770efeeb
    mov      r0, #1                   @ 020845A8 0100a0e3
    str      r7, [r5]                 @ 020845AC 007085e5
    str      r0, [r5, #4]             @ 020845B0 040085e5
    ldr      r1, [pc, #0xa0]          @ 020845B4 a0109fe5 | ptr 0x02151BE0
    rsb      r0, r0, #0x10000         @ 020845B8 010860e2
    ldr      r3, [r1]                 @ 020845BC 003091e5
    add      r2, r3, #1               @ 020845C0 012083e2
    str      r2, [r1]                 @ 020845C4 002081e5
    str      r3, [r5, #8]             @ 020845C8 083085e5
    ldr      r2, [r1]                 @ 020845CC 002091e5
    cmp      r2, r0                   @ 020845D0 000052e1
    movhs    r0, #0x100               @ 020845D4 010ca023
    strhs    r0, [r1]                 @ 020845D8 00008125
loc_020845DC:
    cmp      r5, #0                   @ 020845DC 000055e3
    moveq    r0, #0                   @ 020845E0 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020845E4 f880bd08
    ldr      r0, [r5]                 @ 020845E8 000095e5
    cmp      r0, #0                   @ 020845EC 000050e3
    streq    r4, [r5, #0xc]           @ 020845F0 0c408505
    moveq    r0, #1                   @ 020845F4 0100a003
    streq    r0, [r5, #0x10]          @ 020845F8 10008505
    beq      loc_0208462C             @ 020845FC 0a00000a
    cmp      r0, #1                   @ 02084600 010050e3
    moveq    r0, #1                   @ 02084604 0100a003
    streq    r0, [r5, #0xc]           @ 02084608 0c008505
    moveq    r0, #2                   @ 0208460C 0200a003
    streq    r0, [r5, #0x10]          @ 02084610 10008505
    beq      loc_0208462C             @ 02084614 0400000a
    cmp      r0, #2                   @ 02084618 020050e3
    streq    r4, [r5, #0xc]           @ 0208461C 0c408505
    streq    r4, [r5, #0x10]          @ 02084620 10408505
    beq      loc_0208462C             @ 02084624 0000000a
    bl       cache_mpu_020076A4       @ 02084628 1d0cfeeb
loc_0208462C:
    ldr      r3, [pc, #0x2c]          @ 0208462C 2c309fe5
    mov      r1, #0                   @ 02084630 0010a0e3
    mov      r0, r5                   @ 02084634 0500a0e1
    mov      r2, r1                   @ 02084638 0120a0e1
    strh     r3, [r5, #0x14]          @ 0208463C b431c5e1
    bl       sub_02084468             @ 02084640 88ffffeb
    mov      r0, r5                   @ 02084644 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02084648 f880bde8
    .word    0x022211C0          @ 0208464C
    .word    0x022213FC          @ 02084650
    .word    0x29E4129F          @ 02084654
    .word    0x02173614          @ 02084658
    .word    0x02151BE0          @ 0208465C
    .word    0x0000FFFF          @ 02084660

@ ======================================================================
@ sub_02084664  [arm]  addr=0x02084664 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02027FE0, alloc_count_dec, heap_free, mi_cpu_fill8, sub_02027ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084664:
    .arm
    push     {r4, lr}                 @ 02084664 10402de9
    mov      r4, r0                   @ 02084668 0040a0e1
    ldr      r1, [r4]                 @ 0208466C 001094e5
    ldr      r2, [pc, #0x58]          @ 02084670 58209fe5
    mov      r0, #0xc                 @ 02084674 0c00a0e3
    mla      r0, r1, r0, r2           @ 02084678 912020e0
    mov      r1, r4                   @ 0208467C 0410a0e1
    bl       sub_02027FE0             @ 02084680 568efeeb
    ldr      r0, [r4, #4]             @ 02084684 040094e5
    cmp      r0, #0                   @ 02084688 000050e3
    beq      loc_020846B0             @ 0208468C 0700000a
    cmp      r4, #0                   @ 02084690 000054e3
    beq      loc_0208469C             @ 02084694 0000000a
    bl       alloc_count_dec          @ 02084698 a4d6ffeb
loc_0208469C:
    ldr      r0, [pc, #0x30]          @ 0208469C 30009fe5
    mov      r1, r4                   @ 020846A0 0410a0e1
    ldr      r0, [r0]                 @ 020846A4 000090e5
    bl       heap_free                @ 020846A8 1390feeb
    pop      {r4, pc}                 @ 020846AC 1080bde8
loc_020846B0:
    mov      r0, r4                   @ 020846B0 0400a0e1
    mov      r1, #0                   @ 020846B4 0010a0e3
    mov      r2, #0xdc                @ 020846B8 dc20a0e3
    bl       mi_cpu_fill8             @ 020846BC 310efeeb
    ldr      r0, [pc, #0x10]          @ 020846C0 10009fe5
    mov      r1, r4                   @ 020846C4 0410a0e1
    bl       sub_02027ED8             @ 020846C8 028efeeb
    pop      {r4, pc}                 @ 020846CC 1080bde8
    .word    0x022211D8          @ 020846D0
    .word    0x02173614          @ 020846D4
    .word    0x022211C0          @ 020846D8

@ ======================================================================
@ sub_020846DC  [arm]  addr=0x020846DC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A96C, thunk_0207A978, thunk_0207A984
@   - Called from 1 known site(s)
@ ======================================================================
sub_020846DC:
    .arm
    push     {r3, lr}                 @ 020846DC 08402de9
    cmp      r0, #0                   @ 020846E0 000050e3
    bne      loc_020846F0             @ 020846E4 0100001a
    bl       thunk_0207A96C           @ 020846E8 9fd8ffeb
    pop      {r3, pc}                 @ 020846EC 0880bde8
loc_020846F0:
    cmp      r0, #1                   @ 020846F0 010050e3
    bne      loc_02084700             @ 020846F4 0100001a
    bl       thunk_0207A978           @ 020846F8 9ed8ffeb
    pop      {r3, pc}                 @ 020846FC 0880bde8
loc_02084700:
    cmp      r0, #2                   @ 02084700 020050e3
    movne    r0, #0                   @ 02084704 0000a013
    popne    {r3, pc}                 @ 02084708 0880bd18
    bl       thunk_0207A984           @ 0208470C 9cd8ffeb
    pop      {r3, pc}                 @ 02084710 0880bde8

@ ======================================================================
@ sub_02084714  [arm]  addr=0x02084714 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020045D4, sub_0200464C, sub_02080C98, sub_02083BC0, sub_020861B8, mi_cpu_fill8, sub_02027E94
@   - Called from 16 known site(s)
@ ======================================================================
sub_02084714:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02084714 f8402de9
    ldr      r0, [pc, #0x110]         @ 02084718 10019fe5
    ldr      r0, [r0]                 @ 0208471C 000090e5
    cmp      r0, #0                   @ 02084720 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02084724 f880bd18
    bl       sub_020045D4             @ 02084728 a9fffdeb
    cmp      r0, #0                   @ 0208472C 000050e3
    bne      loc_0208474C             @ 02084730 0500001a
    bl       sub_0200464C             @ 02084734 c4fffdeb
    cmp      r0, #0                   @ 02084738 000050e3
    bne      loc_0208474C             @ 0208473C 0200001a
    bl       sub_02080C98             @ 02084740 54f1ffeb
    cmp      r0, #0                   @ 02084744 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02084748 f880bd08
loc_0208474C:
    bl       sub_02083BC0             @ 0208474C 1bfdffeb
    bl       sub_020861B8             @ 02084750 980600eb
    ldr      r6, [pc, #0xd8]          @ 02084754 d8609fe5
    mov      r7, #0                   @ 02084758 0070a0e3
    mov      r0, r6                   @ 0208475C 0600a0e1
    mov      r1, r7                   @ 02084760 0710a0e1
    mov      r2, #0xdc00              @ 02084764 372ba0e3
    bl       mi_cpu_fill8             @ 02084768 060efeeb
    mov      r4, #0xd4                @ 0208476C d440a0e3
    ldr      r0, [pc, #0xc0]          @ 02084770 c0009fe5
    mov      r1, r4                   @ 02084774 0410a0e1
    bl       sub_02027E94             @ 02084778 c58dfeeb
    ldr      r0, [pc, #0xb8]          @ 0208477C b8009fe5
    mov      r1, r4                   @ 02084780 0410a0e1
    bl       sub_02027E94             @ 02084784 c28dfeeb
    ldr      r0, [pc, #0xb0]          @ 02084788 b0009fe5
    mov      r1, r4                   @ 0208478C 0410a0e1
    bl       sub_02027E94             @ 02084790 bf8dfeeb
    mov      r1, r4                   @ 02084794 0410a0e1
    ldr      r5, [pc, #0xa4]          @ 02084798 a4509fe5
    mov      r0, r5                   @ 0208479C 0500a0e1
    bl       sub_02027E94             @ 020847A0 bb8dfeeb
    mov      r4, #0xdc                @ 020847A4 dc40a0e3

@ ======================================================================
@ sub_020847A8  [arm]  addr=0x020847A8 size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02027ED8, sub_020847A8, task_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_020847A8:
    .arm
    mla      r1, r7, r4, r6           @ 020847A8 976421e0
    mov      r0, r5                   @ 020847AC 0500a0e1
    bl       sub_02027ED8             @ 020847B0 c88dfeeb
    add      r7, r7, #1               @ 020847B4 017087e2
    cmp      r7, #0x100               @ 020847B8 010c57e3
    blt      sub_020847A8             @ 020847BC f9ffffba
    ldr      r5, [pc, #0x80]          @ 020847C0 80509fe5
    ldr      r0, [pc, #0x80]          @ 020847C4 80009fe5 | func pointer
    mov      r1, r5                   @ 020847C8 0510a0e1
    bl       task_create              @ 020847CC 16d2ffeb
    ldr      r1, [r0, #0x14]          @ 020847D0 141090e5
    ldr      r4, [pc, #0x54]          @ 020847D4 54409fe5
    ldr      r0, [pc, #0x70]          @ 020847D8 70009fe5 | func pointer
    str      r1, [r4]                 @ 020847DC 001084e5
    add      r1, r5, #1               @ 020847E0 011085e2
    bl       task_create              @ 020847E4 10d2ffeb
    ldr      r1, [r0, #0x14]          @ 020847E8 141090e5
    ldr      r0, [pc, #0x60]          @ 020847EC 60009fe5 | ptr 0x0208579C
    str      r1, [r4, #4]             @ 020847F0 041084e5
    add      r1, r5, #0xe0            @ 020847F4 e01085e2
    bl       task_create              @ 020847F8 0bd2ffeb
    ldr      r1, [r0, #0x14]          @ 020847FC 141090e5
    ldr      r0, [pc, #0x50]          @ 02084800 50009fe5 | ptr 0x020857B0
    str      r1, [r4, #0x14]          @ 02084804 141084e5
    add      r1, r5, #0x1e0           @ 02084808 1e1e85e2
    bl       task_create              @ 0208480C 06d2ffeb
    ldr      r1, [r0, #0x14]          @ 02084810 141090e5
    ldr      r0, [pc, #0x40]          @ 02084814 40009fe5 | func pointer
    str      r1, [r4, #0x18]          @ 02084818 181084e5
    add      r1, r5, #0x2e0           @ 0208481C 2e1e85e2
    bl       task_create              @ 02084820 01d2ffeb
    ldr      r0, [r0, #0x14]          @ 02084824 140090e5
    str      r0, [r4, #0x1c]          @ 02084828 1c0084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0208482C f880bde8
    .word    0x022211B8          @ 02084830
    .word    0x022213FC          @ 02084834
    .word    0x022211D8          @ 02084838
    .word    0x022211E4          @ 0208483C
    .word    0x022211F0          @ 02084840
    .word    0x022211C0          @ 02084844
    .word    0x00000221          @ 02084848
    .word    0x0208568C          @ 0208484C | func pointer -> sub_0208568C
    .word    0x02085BFC          @ 02084850 | func pointer -> sub_02085BFC
    .word    0x0208579C          @ 02084854
    .word    0x020857B0          @ 02084858
    .word    0x020857C4          @ 0208485C | func pointer -> gx3d_020857C4

@ ======================================================================
@ sub_02084860  [arm]  addr=0x02084860 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079128
@   - Called from 16 known site(s)
@ ======================================================================
sub_02084860:
    .arm
    push     {r3, r4, r5, lr}         @ 02084860 38402de9
    ldr      r4, [pc, #0x48]          @ 02084864 48409fe5
    ldr      r0, [r4]                 @ 02084868 000094e5
    cmp      r0, #0                   @ 0208486C 000050e3
    popeq    {r3, r4, r5, pc}         @ 02084870 3880bd08
    bl       sub_02079128             @ 02084874 2bd2ffeb
    mov      r5, #0                   @ 02084878 0050a0e3
    str      r5, [r4]                 @ 0208487C 005084e5
    ldr      r0, [r4, #0x14]          @ 02084880 140094e5
    bl       sub_02079128             @ 02084884 27d2ffeb
    str      r5, [r4, #0x14]          @ 02084888 145084e5
    ldr      r0, [r4, #0x18]          @ 0208488C 180094e5
    bl       sub_02079128             @ 02084890 24d2ffeb
    str      r5, [r4, #0x18]          @ 02084894 185084e5
    ldr      r0, [r4, #0x1c]          @ 02084898 1c0094e5
    bl       sub_02079128             @ 0208489C 21d2ffeb
    str      r5, [r4, #0x1c]          @ 020848A0 1c5084e5
    ldr      r0, [r4, #4]             @ 020848A4 040094e5
    bl       sub_02079128             @ 020848A8 1ed2ffeb
    str      r5, [r4, #4]             @ 020848AC 045084e5
    pop      {r3, r4, r5, pc}         @ 020848B0 3880bde8
    .word    0x022211B8          @ 020848B4

@ ======================================================================
@ sub_020848B8  [arm]  addr=0x020848B8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02083CB8, thunk_02083CC4, thunk_02083CD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020848B8:
    .arm
    push     {r4, r5, r6, lr}         @ 020848B8 70402de9
    movs     r5, r3                   @ 020848BC 0350b0e1
    mov      r6, r0                   @ 020848C0 0060a0e1
    mov      r3, r1                   @ 020848C4 0130a0e1
    mov      r1, r2                   @ 020848C8 0210a0e1
    mov      r4, #0                   @ 020848CC 0040a0e3
    mov      r2, r3                   @ 020848D0 0320a0e1
    movmi    r5, r6                   @ 020848D4 0650a041
    mov      r0, r6                   @ 020848D8 0600a0e1
    mov      r3, r4                   @ 020848DC 0430a0e1
    bl       thunk_02083CB8           @ 020848E0 f4fcffeb
    cmp      r0, #0                   @ 020848E4 000050e3
    moveq    r0, r4                   @ 020848E8 0400a001
    popeq    {r4, r5, r6, pc}         @ 020848EC 7080bd08
    mov      r0, r6                   @ 020848F0 0600a0e1
    bl       thunk_02083CC4           @ 020848F4 f2fcffeb
    cmp      r0, #0                   @ 020848F8 000050e3
    moveq    r0, r4                   @ 020848FC 0400a001
    popeq    {r4, r5, r6, pc}         @ 02084900 7080bd08
    mov      r0, r5                   @ 02084904 0500a0e1
    bl       thunk_02083CD0           @ 02084908 f0fcffeb
    cmp      r0, #0                   @ 0208490C 000050e3
    movne    r4, #1                   @ 02084910 0140a013
    mov      r0, r4                   @ 02084914 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02084918 7080bde8

@ ======================================================================
@ sub_0208491C  [arm]  addr=0x0208491C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02083D24, sub_02083CDC, thunk_02083D48, sub_02083CF4, thunk_02083D54, sub_02083D0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208491C:
    .arm
    push     {r4, r5, r6, lr}         @ 0208491C 70402de9
    movs     r5, r3                   @ 02084920 0350b0e1
    mov      r6, r0                   @ 02084924 0060a0e1
    mov      r3, r1                   @ 02084928 0130a0e1
    mov      r1, r2                   @ 0208492C 0210a0e1
    mov      r0, r6                   @ 02084930 0600a0e1
    mov      r2, r3                   @ 02084934 0320a0e1
    mov      r4, #0                   @ 02084938 0040a0e3
    movmi    r5, r6                   @ 0208493C 0650a041
    bl       sub_02083D24             @ 02084940 f7fcffeb
    cmp      r0, #0                   @ 02084944 000050e3
    orreq    r4, r4, #1               @ 02084948 01408403
    beq      loc_0208495C             @ 0208494C 0200000a
    bl       sub_02083CDC             @ 02084950 e1fcffeb
    cmp      r0, #0                   @ 02084954 000050e3
    orreq    r4, r4, #2               @ 02084958 02408403
loc_0208495C:
    mov      r0, r6                   @ 0208495C 0600a0e1
    bl       thunk_02083D48           @ 02084960 f8fcffeb
    cmp      r0, #0                   @ 02084964 000050e3
    orreq    r4, r4, #4               @ 02084968 04408403
    beq      loc_0208497C             @ 0208496C 0200000a
    bl       sub_02083CF4             @ 02084970 dffcffeb
    cmp      r0, #0                   @ 02084974 000050e3
    orreq    r4, r4, #8               @ 02084978 08408403
loc_0208497C:
    mov      r0, r5                   @ 0208497C 0500a0e1
    bl       thunk_02083D54           @ 02084980 f3fcffeb
    cmp      r0, #0                   @ 02084984 000050e3
    orreq    r4, r4, #0x10            @ 02084988 10408403
    beq      loc_0208499C             @ 0208498C 0200000a
    bl       sub_02083D0C             @ 02084990 ddfcffeb
    cmp      r0, #0                   @ 02084994 000050e3
    orreq    r4, r4, #0x20            @ 02084998 20408403
loc_0208499C:
    mov      r0, #1                   @ 0208499C 0100a0e3
    cmp      r4, #0                   @ 020849A0 000054e3
    movne    r0, #0                   @ 020849A4 0000a013
    pop      {r4, r5, r6, pc}         @ 020849A8 7080bde8

@ ======================================================================
@ obj_create  [arm]  addr=0x020849AC size=0x1B4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208451C, sub_02084468, sub_02084B60, sub_02084B64
@   - Called from 37 known site(s)
@ ======================================================================
obj_create:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020849AC f04f2de9
    sub      sp, sp, #0xc             @ 020849B0 0cd04de2
    ldr      r4, [pc, #0x3dc]         @ 020849B4 dc439fe5
    mov      r6, #0                   @ 020849B8 0060a0e3
    ldr      r4, [r4]                 @ 020849BC 004094e5
    ldr      r8, [sp, #0x30]          @ 020849C0 30809de5
    mov      sl, r0                   @ 020849C4 00a0a0e1
    mov      sb, r1                   @ 020849C8 0190a0e1
    mov      fp, r2                   @ 020849CC 02b0a0e1
    str      r3, [sp, #4]             @ 020849D0 04308de5
    str      r6, [sp, #8]             @ 020849D4 08608de5
    cmp      r4, #0                   @ 020849D8 000054e3
    mvn      r5, #0                   @ 020849DC 0050e0e3
    mov      r7, r6                   @ 020849E0 0670a0e1
    addeq    sp, sp, #0xc             @ 020849E4 0cd08d02
    moveq    r0, r5                   @ 020849E8 0500a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020849EC f08fbd08
    mov      r0, sb                   @ 020849F0 0900a0e1
    bl       sub_0208451C             @ 020849F4 c8feffeb
    movs     r4, r0                   @ 020849F8 0040b0e1
    addeq    sp, sp, #0xc             @ 020849FC 0cd08d02
    moveq    r0, r5                   @ 02084A00 0500a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02084A04 f08fbd08
    cmp      r4, #0                   @ 02084A08 000054e3
    addeq    sp, sp, #0xc             @ 02084A0C 0cd08d02
    moveq    r0, r6                   @ 02084A10 0600a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02084A14 f08fbd08
    str      sl, [r4, #0x1c]          @ 02084A18 1ca084e5
    strb     fp, [r4, #0x24]          @ 02084A1C 24b0c4e5
    ldr      r0, [sp, #4]             @ 02084A20 04009de5
    cmp      r8, #0                   @ 02084A24 000058e3
    strb     r0, [r4, #0x25]          @ 02084A28 2500c4e5
    strh     r6, [r4, #0x2c]          @ 02084A2C bc62c4e1
    strh     r5, [r4, #0x2e]          @ 02084A30 be52c4e1
    strh     r6, [r4, #0x32]          @ 02084A34 b263c4e1
    mov      r0, #0x1000              @ 02084A38 010aa0e3
    str      r0, [r4, #0x34]          @ 02084A3C 340084e5
    str      r0, [r4, #0x38]          @ 02084A40 380084e5
    mov      r0, #0x80000             @ 02084A44 0207a0e3
    str      r0, [r4, #0x3c]          @ 02084A48 3c0084e5
    mov      r0, #0x60000             @ 02084A4C 0608a0e3
    str      r0, [r4, #0x40]          @ 02084A50 400084e5
    strb     r6, [r4, #0x44]          @ 02084A54 4460c4e5
    mov      r0, #0x1f                @ 02084A58 1f00a0e3
    strb     r0, [r4, #0x45]          @ 02084A5C 4500c4e5
    strb     r6, [r4, #0x46]          @ 02084A60 4660c4e5
    orr      r0, r6, #1               @ 02084A64 010086e3
    str      r0, [r4, #0x20]          @ 02084A68 200084e5
    beq      loc_02084B44             @ 02084A6C 3400000a
    ldr      r0, [r8]                 @ 02084A70 000098e5
    tst      r0, #4                   @ 02084A74 040010e3
    ldrne    r0, [r8, #0x10]          @ 02084A78 10009815
    strhne   r0, [r4, #0x2c]          @ 02084A7C bc02c411
    ldr      r0, [r8]                 @ 02084A80 000098e5
    tst      r0, #1                   @ 02084A84 010010e3
    beq      loc_02084AA4             @ 02084A88 0500000a
    ldr      r0, [r8, #4]             @ 02084A8C 040098e5
    lsl      r0, r0, #0xc             @ 02084A90 0006a0e1
    str      r0, [r4, #0x3c]          @ 02084A94 3c0084e5
    ldr      r0, [r8, #8]             @ 02084A98 080098e5
    lsl      r0, r0, #0xc             @ 02084A9C 0006a0e1
    str      r0, [r4, #0x40]          @ 02084AA0 400084e5
loc_02084AA4:
    ldr      r0, [r8]                 @ 02084AA4 000098e5
    tst      r0, #2                   @ 02084AA8 020010e3
    ldrne    r0, [r8, #0xc]           @ 02084AAC 0c009815
    strhne   r0, [r4, #0x32]          @ 02084AB0 b203c411
    ldr      r0, [r8]                 @ 02084AB4 000098e5
    tst      r0, #0x80                @ 02084AB8 800010e3
    ldrne    r5, [r8, #0x1c]          @ 02084ABC 1c509815
    tst      r0, #8                   @ 02084AC0 080010e3
    ldrshne  r0, [r8, #0x14]          @ 02084AC4 f401d811
    strhne   r0, [r4, #0x2e]          @ 02084AC8 be02c411
    ldr      r0, [r8]                 @ 02084ACC 000098e5
    tst      r0, #0x10                @ 02084AD0 100010e3
    beq      loc_02084AE8             @ 02084AD4 0300000a
    ldrh     r1, [r8, #0x16]          @ 02084AD8 b611d8e1
    mov      r0, r4                   @ 02084ADC 0400a0e1
    mov      r2, #1                   @ 02084AE0 0120a0e3
    bl       sub_02084468             @ 02084AE4 5ffeffeb
loc_02084AE8:
    ldr      r0, [r8]                 @ 02084AE8 000098e5
    tst      r0, #0x20                @ 02084AEC 200010e3
    ldrbne   r0, [r8, #0x18]          @ 02084AF0 1800d815
    andne    r0, r0, #0x7f            @ 02084AF4 7f000012
    strbne   r0, [r4, #0x16]          @ 02084AF8 1600c415
    ldr      r0, [r8]                 @ 02084AFC 000098e5
    tst      r0, #0x40                @ 02084B00 400010e3
    ldrbne   r0, [r8, #0x19]          @ 02084B04 1900d815
    andne    r0, r0, #3               @ 02084B08 03000012
    strbne   r0, [r4, #0x44]          @ 02084B0C 4400c415
    ldr      r1, [r8]                 @ 02084B10 001098e5
    tst      r1, #0x100               @ 02084B14 010c11e3
    beq      loc_02084B30             @ 02084B18 0400000a
    ldrb     r0, [r8, #0x20]          @ 02084B1C 2000d8e5
    cmp      r0, #1                   @ 02084B20 010050e3
    moveq    r6, #1                   @ 02084B24 0160a003
    cmp      r0, #2                   @ 02084B28 020050e3
    moveq    r6, #2                   @ 02084B2C 0260a003
loc_02084B30:
    tst      r1, #0x40000000          @ 02084B30 010111e3
    movne    r0, #1                   @ 02084B34 0100a013
    strne    r0, [sp, #8]             @ 02084B38 08008d15
    tst      r1, #0x80000000          @ 02084B3C 020111e3
    movne    r7, #1                   @ 02084B40 0170a013
loc_02084B44:
    cmp      sb, #2                   @ 02084B44 020059e3
    moveq    r6, #0                   @ 02084B48 0060a003
    cmp      r5, #0                   @ 02084B4C 000055e3
    blt      sub_02084B60             @ 02084B50 020000ba
    ldr      r0, [pc, #0x240]         @ 02084B54 40029fe5
    cmp      r5, r0                   @ 02084B58 000055e1
    blt      sub_02084B64             @ 02084B5C 000000ba

@ ======================================================================
@ sub_02084B60  [arm]  addr=0x02084B60 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084B60:
    .arm
    mov      r5, sl                   @ 02084B60 0a50a0e1

@ ======================================================================
@ sub_02084B64  [arm]  addr=0x02084B64 size=0x240  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02083CB8, thunk_02083CC4, thunk_02083CD0, sub_0202B884, display_020861E4, sub_02085D1C, sub_0207B788, sub_0207F510 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084B64:
    .arm
    ldr      r0, [r4]                 @ 02084B64 000094e5
    ldrb     r1, [r4, #0x25]          @ 02084B68 2510d4e5
    cmp      r0, #2                   @ 02084B6C 020050e3
    mov      r2, #0                   @ 02084B70 0020a0e3
    ldr      r3, [sp, #8]             @ 02084B74 08309de5
    moveq    r2, #1                   @ 02084B78 0120a003
    mov      r0, sl                   @ 02084B7C 0a00a0e1
    bl       thunk_02083CB8           @ 02084B80 4cfcffeb
    str      r0, [r4, #0xa4]          @ 02084B84 a40084e5
    mov      r0, sl                   @ 02084B88 0a00a0e1
    bl       thunk_02083CC4           @ 02084B8C 4cfcffeb
    str      r0, [r4, #0xa8]          @ 02084B90 a80084e5
    mov      r0, r5                   @ 02084B94 0500a0e1
    bl       thunk_02083CD0           @ 02084B98 4cfcffeb
    str      r0, [r4, #0xac]          @ 02084B9C ac0084e5
    mov      r2, #0                   @ 02084BA0 0020a0e3
    str      r2, [r4, #0xb0]          @ 02084BA4 b02084e5
    ldr      r1, [r4, #0xa8]          @ 02084BA8 a81094e5
    mov      r0, #0x1000              @ 02084BAC 010aa0e3
    ldr      r1, [r1, #0x14]          @ 02084BB0 141091e5
    mvn      sb, #0                   @ 02084BB4 0090e0e3
    ldrh     r1, [r1]                 @ 02084BB8 b010d1e1
    mov      r5, #0                   @ 02084BBC 0050a0e3
    strh     r1, [r4, #0xb8]          @ 02084BC0 b81bc4e1
    str      r0, [r4, #0xbc]          @ 02084BC4 bc0084e5
    ldr      r0, [r4, #0xa8]          @ 02084BC8 a80094e5
    ldr      r0, [r0, #0xc]           @ 02084BCC 0c0090e5
    ldr      r0, [r0, #0xc]           @ 02084BD0 0c0090e5
    cmp      r0, #0                   @ 02084BD4 000050e3
    movne    r2, #1                   @ 02084BD8 0120a013
    cmp      r2, #0                   @ 02084BDC 000052e3
    beq      loc_02084BF8             @ 02084BE0 0400000a
    bl       sub_0202B884             @ 02084BE4 269bfeeb
    str      r0, [r4, #0xa0]          @ 02084BE8 a00084e5
    cmp      r0, sb                   @ 02084BEC 090050e1
    streq    sb, [r4, #0xa0]          @ 02084BF0 a0908405
    b        loc_02084BFC             @ 02084BF4 000000ea
loc_02084BF8:
    str      sb, [r4, #0xa0]          @ 02084BF8 a09084e5
loc_02084BFC:
    ldr      r0, [r4, #0xa4]          @ 02084BFC a40094e5
    ldr      r1, [r4, #0xa8]          @ 02084C00 a81094e5
    ldr      r2, [r4]                 @ 02084C04 002094e5
    mov      r3, r6                   @ 02084C08 0630a0e1
    bl       display_020861E4         @ 02084C0C 740500eb
    str      r0, [r4, #0xb0]          @ 02084C10 b00084e5
    ldr      r0, [r4, #0x20]          @ 02084C14 200094e5
    mov      r6, #0                   @ 02084C18 0060a0e3
    orr      r0, r0, #2               @ 02084C1C 020080e3
    str      r0, [r4, #0x20]          @ 02084C20 200084e5
    ldrh     r1, [r4, #0x2c]          @ 02084C24 bc12d4e1
    ldrsh    r2, [r4, #0x2e]          @ 02084C28 fe22d4e1
    mov      r0, r4                   @ 02084C2C 0400a0e1
    mov      r3, r6                   @ 02084C30 0630a0e1
    bl       sub_02085D1C             @ 02084C34 380400eb
    ldr      r0, [r4]                 @ 02084C38 000094e5
    cmp      r0, #2                   @ 02084C3C 020050e3
    moveq    r6, #1                   @ 02084C40 0160a003
    cmp      r6, #0                   @ 02084C44 000056e3
    ldr      r0, [r4, #0xa0]          @ 02084C48 a00094e5
    bne      loc_02084CC0             @ 02084C4C 1b00001a
    cmp      r0, sb                   @ 02084C50 090050e1
    bne      loc_02084C78             @ 02084C54 0700001a
    ldr      r0, [r4, #0xa4]          @ 02084C58 a40094e5
    ldr      r3, [r4, #0xb0]          @ 02084C5C b03094e5
    ldr      r2, [r0, #0x14]          @ 02084C60 142090e5
    ldr      r0, [r4, #0xc]           @ 02084C64 0c0094e5
    ldr      r1, [r3, #0x1c]          @ 02084C68 1c1093e5
    ldr      r2, [r2, #0x14]          @ 02084C6C 142092e5
    ldr      r3, [r3, #0x14]          @ 02084C70 143093e5
    bl       sub_0207B788             @ 02084C74 c3daffeb
loc_02084C78:
    cmp      r7, #0                   @ 02084C78 000057e3
    bne      loc_02084CA4             @ 02084C7C 0800001a
    ldr      r3, [r4, #0xac]          @ 02084C80 ac3094e5
    ldr      r0, [r3, #0x10]          @ 02084C84 100093e5
    str      r0, [sp]                 @ 02084C88 00008de5
    ldrb     r1, [r4, #0x24]          @ 02084C8C 2410d4e5
    ldrb     r2, [r4, #0x25]          @ 02084C90 2520d4e5
    ldr      r0, [r4, #0xc]           @ 02084C94 0c0094e5
    ldr      r3, [r3, #0xc]           @ 02084C98 0c3093e5
    bl       sub_0207F510             @ 02084C9C 1beaffeb
    b        loc_02084CB4             @ 02084CA0 030000ea
loc_02084CA4:
    ldr      r1, [r4, #0xac]          @ 02084CA4 ac1094e5
    ldrb     r0, [r4, #0x24]          @ 02084CA8 2400d4e5
    ldr      r1, [r1, #0xc]           @ 02084CAC 0c1091e5
    bl       sub_0207F5B8             @ 02084CB0 40eaffeb
loc_02084CB4:
    str      r0, [r4, #0xb4]          @ 02084CB4 b40084e5
    str      r5, [r4, #0xd0]          @ 02084CB8 d05084e5
    b        loc_02084D24             @ 02084CBC 180000ea
loc_02084CC0:
    cmp      r0, sb                   @ 02084CC0 090050e1
    bne      loc_02084CE8             @ 02084CC4 0700001a
    ldr      r1, [r4, #0xa4]          @ 02084CC8 a41094e5
    ldr      r0, [r4, #0xb0]          @ 02084CCC b00094e5
    ldr      r3, [r1, #0x14]          @ 02084CD0 143091e5
    ldr      r1, [r0, #0x1c]          @ 02084CD4 1c1090e5
    ldr      r2, [r3, #0x14]          @ 02084CD8 142093e5
    ldr      r3, [r3, #0x10]          @ 02084CDC 103093e5
    mov      r0, #0                   @ 02084CE0 0000a0e3
    bl       sub_0207B4D4             @ 02084CE4 fad9ffeb
loc_02084CE8:
    ldr      r1, [r4, #0xac]          @ 02084CE8 ac1094e5
    ldr      r0, [r1, #0xc]           @ 02084CEC 0c0091e5
    ldr      r1, [r1, #0x10]          @ 02084CF0 101091e5
    bl       sub_0207EC3C             @ 02084CF4 d0e7ffeb
    ldr      r2, [pc, #0xa0]          @ 02084CF8 a0209fe5 | ptr 0x0214C180
    mov      r1, #0                   @ 02084CFC 0010a0e3
    ldr      r3, [r2]                 @ 02084D00 003092e5
    mov      r2, r1                   @ 02084D04 0120a0e1
    blx      r3                       @ 02084D08 33ff2fe1
    str      r0, [r4, #0xd0]          @ 02084D0C d00084e5
    ldr      r2, [r4, #0xac]          @ 02084D10 ac2094e5
    ldr      r1, [r2, #0xc]           @ 02084D14 0c1092e5
    ldr      r2, [r2, #0x10]          @ 02084D18 102092e5
    bl       sub_0207F9B4             @ 02084D1C 24ebffeb
    str      r0, [r4, #0xb4]          @ 02084D20 b40084e5
loc_02084D24:
    str      r5, [r4, #0x28]          @ 02084D24 285084e5
    cmp      r8, #0                   @ 02084D28 000058e3
    beq      loc_02084D44             @ 02084D2C 0400000a
    ldrb     r0, [r8, #0x20]          @ 02084D30 2000d8e5
    cmp      r0, #1                   @ 02084D34 010050e3
    ldreq    r0, [r4, #0x28]          @ 02084D38 28009405
    orreq    r0, r0, #4               @ 02084D3C 04008003
    streq    r0, [r4, #0x28]          @ 02084D40 28008405
loc_02084D44:
    cmp      r8, #0                   @ 02084D44 000058e3
    beq      loc_02084D60             @ 02084D48 0400000a
    ldr      r0, [r8]                 @ 02084D4C 000098e5
    tst      r0, #0x10000             @ 02084D50 010810e3
    ldrne    r0, [r4, #0x28]          @ 02084D54 28009415
    orrne    r0, r0, #1               @ 02084D58 01008013
    strne    r0, [r4, #0x28]          @ 02084D5C 28008415
loc_02084D60:
    cmp      r8, #0                   @ 02084D60 000058e3
    beq      loc_02084D7C             @ 02084D64 0400000a
    ldr      r0, [r8]                 @ 02084D68 000098e5
    tst      r0, #0x20000             @ 02084D6C 020810e3
    ldrne    r0, [r4, #0x28]          @ 02084D70 28009415
    orrne    r0, r0, #8               @ 02084D74 08008013
    strne    r0, [r4, #0x28]          @ 02084D78 28008415
loc_02084D7C:
    mov      r0, r4                   @ 02084D7C 0400a0e1
    bl       sub_02086084             @ 02084D80 bf0400eb
    ldr      r0, [r4]                 @ 02084D84 000094e5
    ldr      r1, [r4, #8]             @ 02084D88 081094e5
    bl       sub_02084380             @ 02084D8C 7bfdffeb
    add      sp, sp, #0xc             @ 02084D90 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02084D94 f08fbde8
    .word    0x022211B8          @ 02084D98
    .word    0x00000BD1          @ 02084D9C
    .word    0x0214C180          @ 02084DA0

@ ======================================================================
@ obj_destroy  [arm]  addr=0x02084DA4 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup, sub_0202B8DC, display_020863E4, sub_02083CDC, sub_02083CF4, sub_02083D0C, sub_02084664
@   - Called from 103 known site(s)
@ ======================================================================
obj_destroy:
    .arm
    push     {r3, r4, r5, lr}         @ 02084DA4 38402de9
    bl       obj_handle_lookup        @ 02084DA8 7efdffeb
    movs     r4, r0                   @ 02084DAC 0040b0e1
    moveq    r0, #0                   @ 02084DB0 0000a003
    popeq    {r3, r4, r5, pc}         @ 02084DB4 3880bd08
    ldr      r0, [r4, #0xa0]          @ 02084DB8 a00094e5
    mvn      r5, #0                   @ 02084DBC 0050e0e3
    cmp      r0, r5                   @ 02084DC0 050050e1
    beq      loc_02084DD0             @ 02084DC4 0100000a
    bl       sub_0202B8DC             @ 02084DC8 c39afeeb
    str      r5, [r4, #0xa0]          @ 02084DCC a05084e5
loc_02084DD0:
    ldr      r0, [r4, #0x20]          @ 02084DD0 200094e5
    tst      r0, #2                   @ 02084DD4 020010e3
    beq      loc_02084E10             @ 02084DD8 0c00000a
    ldr      r0, [r4, #0xb0]          @ 02084DDC b00094e5
    bl       display_020863E4         @ 02084DE0 7f0500eb
    mov      r0, #0                   @ 02084DE4 0000a0e3
    str      r0, [r4, #0xb0]          @ 02084DE8 b00084e5
    ldr      r0, [r4, #0xd0]          @ 02084DEC d00094e5
    cmp      r0, #0                   @ 02084DF0 000050e3
    beq      loc_02084E04             @ 02084DF4 0200000a
    ldr      r1, [pc, #0x60]          @ 02084DF8 60109fe5 | ptr 0x0214C184
    ldr      r1, [r1]                 @ 02084DFC 001091e5
    blx      r1                       @ 02084E00 31ff2fe1
loc_02084E04:
    ldr      r0, [r4, #0x20]          @ 02084E04 200094e5
    bic      r0, r0, #2               @ 02084E08 0200c0e3
    str      r0, [r4, #0x20]          @ 02084E0C 200084e5
loc_02084E10:
    ldr      r0, [r4, #0x20]          @ 02084E10 200094e5
    tst      r0, #1                   @ 02084E14 010010e3
    beq      loc_02084E50             @ 02084E18 0c00000a
    ldr      r0, [r4, #0xa4]          @ 02084E1C a40094e5
    bl       sub_02083CDC             @ 02084E20 adfbffeb
    mov      r5, #0                   @ 02084E24 0050a0e3
    str      r5, [r4, #0xa4]          @ 02084E28 a45084e5
    ldr      r0, [r4, #0xa8]          @ 02084E2C a80094e5
    bl       sub_02083CF4             @ 02084E30 affbffeb
    str      r5, [r4, #0xa8]          @ 02084E34 a85084e5
    ldr      r0, [r4, #0xac]          @ 02084E38 ac0094e5
    bl       sub_02083D0C             @ 02084E3C b2fbffeb
    str      r5, [r4, #0xac]          @ 02084E40 ac5084e5
    ldr      r0, [r4, #0x20]          @ 02084E44 200094e5
    bic      r0, r0, #1               @ 02084E48 0100c0e3
    str      r0, [r4, #0x20]          @ 02084E4C 200084e5
loc_02084E50:
    mov      r0, r4                   @ 02084E50 0400a0e1
    bl       sub_02084664             @ 02084E54 02feffeb
    mov      r0, #1                   @ 02084E58 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02084E5C 3880bde8
    .word    0x0214C184          @ 02084E60

@ ======================================================================
@ obj_set_position  [arm]  addr=0x02084E64 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 47 known site(s)
@ ======================================================================
obj_set_position:
    .arm
    push     {r3, r4, r5, lr}         @ 02084E64 38402de9
    mov      r5, r1                   @ 02084E68 0150a0e1
    mov      r4, r2                   @ 02084E6C 0240a0e1
    bl       obj_handle_lookup        @ 02084E70 4cfdffeb
    cmp      r0, #0                   @ 02084E74 000050e3
    moveq    r0, #0                   @ 02084E78 0000a003
    lslne    r1, r5, #0xc             @ 02084E7C 0516a011
    strne    r1, [r0, #0x3c]          @ 02084E80 3c108015
    lslne    r1, r4, #0xc             @ 02084E84 0416a011
    strne    r1, [r0, #0x40]          @ 02084E88 40108015
    movne    r0, #1                   @ 02084E8C 0100a013
    pop      {r3, r4, r5, pc}         @ 02084E90 3880bde8

@ ======================================================================
@ sub_02084E94  [arm]  addr=0x02084E94 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 18 known site(s)
@ ======================================================================
sub_02084E94:
    .arm
    push     {r3, r4, r5, lr}         @ 02084E94 38402de9
    mov      r5, r1                   @ 02084E98 0150a0e1
    mov      r4, r2                   @ 02084E9C 0240a0e1
    bl       obj_handle_lookup        @ 02084EA0 40fdffeb
    cmp      r0, #0                   @ 02084EA4 000050e3
    moveq    r0, #0                   @ 02084EA8 0000a003
    popeq    {r3, r4, r5, pc}         @ 02084EAC 3880bd08
    cmp      r5, #0                   @ 02084EB0 000055e3
    ldrne    r1, [r0, #0x3c]          @ 02084EB4 3c109015
    asrne    r1, r1, #0xc             @ 02084EB8 4116a011
    strne    r1, [r5]                 @ 02084EBC 00108515
    cmp      r4, #0                   @ 02084EC0 000054e3
    ldrne    r0, [r0, #0x40]          @ 02084EC4 40009015
    asrne    r0, r0, #0xc             @ 02084EC8 4006a011
    strne    r0, [r4]                 @ 02084ECC 00008415
    mov      r0, #1                   @ 02084ED0 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02084ED4 3880bde8

@ ======================================================================
@ sub_02084ED8  [arm]  addr=0x02084ED8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084ED8:
    .arm
    push     {r3, r4, r5, lr}         @ 02084ED8 38402de9
    mov      r5, r1                   @ 02084EDC 0150a0e1
    mov      r4, r2                   @ 02084EE0 0240a0e1
    bl       obj_handle_lookup        @ 02084EE4 2ffdffeb
    cmp      r0, #0                   @ 02084EE8 000050e3
    moveq    r0, #0                   @ 02084EEC 0000a003
    strne    r5, [r0, #0x34]          @ 02084EF0 34508015
    strne    r4, [r0, #0x38]          @ 02084EF4 38408015
    movne    r0, #1                   @ 02084EF8 0100a013
    pop      {r3, r4, r5, pc}         @ 02084EFC 3880bde8

@ ======================================================================
@ sub_02084F00  [arm]  addr=0x02084F00 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 53 known site(s)
@ ======================================================================
sub_02084F00:
    .arm
    ldr      ip, [pc, #8]             @ 02084F00 08c09fe5 | func pointer
    mvn      r2, #0                   @ 02084F04 0020e0e3
    mov      r3, #0                   @ 02084F08 0030a0e3
    bx       ip                       @ 02084F0C 1cff2fe1
    .word    0x02084F14          @ 02084F10 | func pointer -> sub_02084F14

@ ======================================================================
@ sub_02084F14  [arm]  addr=0x02084F14 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup, sub_02085D1C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02084F14:
    .arm
    push     {r4, r5, r6, lr}         @ 02084F14 70402de9
    mov      r6, r1                   @ 02084F18 0160a0e1
    mov      r5, r2                   @ 02084F1C 0250a0e1
    mov      r4, r3                   @ 02084F20 0340a0e1
    bl       obj_handle_lookup        @ 02084F24 1ffdffeb
    cmp      r0, #0                   @ 02084F28 000050e3
    moveq    r0, #0                   @ 02084F2C 0000a003
    popeq    {r4, r5, r6, pc}         @ 02084F30 7080bd08
    mov      r1, r6                   @ 02084F34 0610a0e1
    mov      r2, r5                   @ 02084F38 0520a0e1
    mov      r3, r4                   @ 02084F3C 0430a0e1
    bl       sub_02085D1C             @ 02084F40 750300eb
    pop      {r4, r5, r6, pc}         @ 02084F44 7080bde8

@ ======================================================================
@ sub_02084F48  [arm]  addr=0x02084F48 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 13 known site(s)
@ ======================================================================
sub_02084F48:
    .arm
    push     {r3, lr}                 @ 02084F48 08402de9
    bl       obj_handle_lookup        @ 02084F4C 15fdffeb
    cmp      r0, #0                   @ 02084F50 000050e3
    ldrhne   r0, [r0, #0x2c]          @ 02084F54 bc02d011
    mvneq    r0, #0                   @ 02084F58 0000e003
    pop      {r3, pc}                 @ 02084F5C 0880bde8

@ ======================================================================
@ sub_02084F60  [arm]  addr=0x02084F60 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup, sub_02085F1C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02084F60:
    .arm
    push     {r4, lr}                 @ 02084F60 10402de9
    mov      r4, r1                   @ 02084F64 0140a0e1
    bl       obj_handle_lookup        @ 02084F68 0efdffeb
    cmp      r0, #0                   @ 02084F6C 000050e3
    moveq    r0, #0                   @ 02084F70 0000a003
    popeq    {r4, pc}                 @ 02084F74 1080bd08
    ldrh     r2, [r0, #0x2c]          @ 02084F78 bc22d0e1
    mov      r1, r4                   @ 02084F7C 0410a0e1
    bl       sub_02085F1C             @ 02084F80 e50300eb
    pop      {r4, pc}                 @ 02084F84 1080bde8

@ ======================================================================
@ sub_02084F88  [arm]  addr=0x02084F88 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup, sub_02084FB4, sub_02084FB8
@   - Called from 3 known site(s)
@ ======================================================================
sub_02084F88:
    .arm
    push     {r4, lr}                 @ 02084F88 10402de9
    mov      r4, r1                   @ 02084F8C 0140a0e1
    bl       obj_handle_lookup        @ 02084F90 04fdffeb
    cmp      r0, #0                   @ 02084F94 000050e3
    moveq    r0, #0                   @ 02084F98 0000a003
    popeq    {r4, pc}                 @ 02084F9C 1080bd08
    cmp      r4, #0                   @ 02084FA0 000054e3
    blt      sub_02084FB4             @ 02084FA4 020000ba
    ldrh     r1, [r0, #0xb8]          @ 02084FA8 b81bd0e1
    cmp      r4, r1                   @ 02084FAC 010054e1
    blt      sub_02084FB8             @ 02084FB0 000000ba

@ ======================================================================
@ sub_02084FB4  [arm]  addr=0x02084FB4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084FB4:
    .arm
    ldrh     r4, [r0, #0x2c]          @ 02084FB4 bc42d0e1

@ ======================================================================
@ sub_02084FB8  [arm]  addr=0x02084FB8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028BA4, sub_02084FFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084FB8:
    .arm
    ldr      r0, [r0, #0xa8]          @ 02084FB8 a80090e5
    lsl      r1, r4, #0x10            @ 02084FBC 0418a0e1
    ldr      r0, [r0, #0x14]          @ 02084FC0 140090e5
    lsr      r1, r1, #0x10            @ 02084FC4 2118a0e1
    bl       sub_02028BA4             @ 02084FC8 f58efeeb
    ldrh     ip, [r0]                 @ 02084FCC b0c0d0e1
    mov      r1, #0                   @ 02084FD0 0010a0e3
    mov      r2, r1                   @ 02084FD4 0120a0e1
    cmp      ip, #0                   @ 02084FD8 00005ce3
    bls      sub_02084FFC             @ 02084FDC 0600009a
    ldr      r3, [r0, #0xc]           @ 02084FE0 0c3090e5

@ ======================================================================
@ sub_02084FE4  [arm]  addr=0x02084FE4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084FE4:
    .arm
    add      r0, r3, r2, lsl #3       @ 02084FE4 820183e0
    ldrh     r0, [r0, #4]             @ 02084FE8 b400d0e1
    add      r2, r2, #1               @ 02084FEC 012082e2
    cmp      r2, ip                   @ 02084FF0 0c0052e1
    add      r1, r1, r0               @ 02084FF4 001081e0
    blo      sub_02084FE4             @ 02084FF8 f9ffff3a

@ ======================================================================
@ sub_02084FFC  [arm]  addr=0x02084FFC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02084FFC:
    .arm
    mov      r0, r1                   @ 02084FFC 0100a0e1
    pop      {r4, pc}                 @ 02085000 1080bde8

@ ======================================================================
@ sub_02085004  [arm]  addr=0x02085004 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085004:
    .arm
    push     {r4, lr}                 @ 02085004 10402de9
    mov      r4, r1                   @ 02085008 0140a0e1
    bl       obj_handle_lookup        @ 0208500C e5fcffeb
    cmp      r0, #0                   @ 02085010 000050e3
    moveq    r0, #0                   @ 02085014 0000a003
    andne    r1, r4, #0x7f            @ 02085018 7f100412
    strbne   r1, [r0, #0x16]          @ 0208501C 1610c015
    movne    r0, #1                   @ 02085020 0100a013
    pop      {r4, pc}                 @ 02085024 1080bde8

@ ======================================================================
@ sub_02085028  [arm]  addr=0x02085028 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 3 known site(s)
@ ======================================================================
sub_02085028:
    .arm
    push     {r4, lr}                 @ 02085028 10402de9
    mov      r4, r1                   @ 0208502C 0140a0e1
    bl       obj_handle_lookup        @ 02085030 dcfcffeb
    cmp      r0, #0                   @ 02085034 000050e3
    moveq    r0, #0                   @ 02085038 0000a003
    andne    r1, r4, #3               @ 0208503C 03100412
    strbne   r1, [r0, #0x44]          @ 02085040 4410c015
    movne    r0, #1                   @ 02085044 0100a013
    pop      {r4, pc}                 @ 02085048 1080bde8

@ ======================================================================
@ sub_0208504C  [arm]  addr=0x0208504C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 0 known site(s)
@ ======================================================================
sub_0208504C:
    .arm
    push     {r4, lr}                 @ 0208504C 10402de9
    mov      r4, r1                   @ 02085050 0140a0e1
    bl       obj_handle_lookup        @ 02085054 d3fcffeb
    cmp      r0, #0                   @ 02085058 000050e3
    moveq    r0, #0                   @ 0208505C 0000a003
    strne    r4, [r0, #0x28]          @ 02085060 28408015
    movne    r0, r4                   @ 02085064 0400a011
    pop      {r4, pc}                 @ 02085068 1080bde8

@ ======================================================================
@ sub_0208506C  [arm]  addr=0x0208506C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208506C:
    .arm
    push     {r3, lr}                 @ 0208506C 08402de9
    bl       obj_handle_lookup        @ 02085070 ccfcffeb
    cmp      r0, #0                   @ 02085074 000050e3
    ldrne    r0, [r0, #0x28]          @ 02085078 28009015
    moveq    r0, #0                   @ 0208507C 0000a003
    pop      {r3, pc}                 @ 02085080 0880bde8

@ ======================================================================
@ obj_flags_set  [arm]  addr=0x02085084 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 103 known site(s)
@ ======================================================================
obj_flags_set:
    .arm
    push     {r4, lr}                 @ 02085084 10402de9
    mov      r4, r1                   @ 02085088 0140a0e1
    bl       obj_handle_lookup        @ 0208508C c5fcffeb
    cmp      r0, #0                   @ 02085090 000050e3
    moveq    r0, #0                   @ 02085094 0000a003
    ldrne    r1, [r0, #0x28]          @ 02085098 28109015
    orrne    r1, r1, r4               @ 0208509C 04108111
    strne    r1, [r0, #0x28]          @ 020850A0 28108015
    movne    r0, r1                   @ 020850A4 0100a011
    pop      {r4, pc}                 @ 020850A8 1080bde8

@ ======================================================================
@ obj_flags_clear  [arm]  addr=0x020850AC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 82 known site(s)
@ ======================================================================
obj_flags_clear:
    .arm
    push     {r4, lr}                 @ 020850AC 10402de9
    mov      r4, r1                   @ 020850B0 0140a0e1
    bl       obj_handle_lookup        @ 020850B4 bbfcffeb
    cmp      r0, #0                   @ 020850B8 000050e3
    moveq    r0, #0                   @ 020850BC 0000a003
    ldrne    r2, [r0, #0x28]          @ 020850C0 28209015
    mvnne    r1, r4                   @ 020850C4 0410e011
    andne    r1, r2, r1               @ 020850C8 01100210
    strne    r1, [r0, #0x28]          @ 020850CC 28108015
    movne    r0, r1                   @ 020850D0 0100a011
    pop      {r4, pc}                 @ 020850D4 1080bde8

@ ======================================================================
@ sub_020850D8  [arm]  addr=0x020850D8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 17 known site(s)
@ ======================================================================
sub_020850D8:
    .arm
    push     {r3, lr}                 @ 020850D8 08402de9
    bl       obj_handle_lookup        @ 020850DC b1fcffeb
    cmp      r0, #0                   @ 020850E0 000050e3
    ldrne    r0, [r0, #0x20]          @ 020850E4 20009015
    moveq    r0, #0                   @ 020850E8 0000a003
    pop      {r3, pc}                 @ 020850EC 0880bde8

@ ======================================================================
@ sub_020850F0  [arm]  addr=0x020850F0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 0 known site(s)
@ ======================================================================
sub_020850F0:
    .arm
    push     {r4, lr}                 @ 020850F0 10402de9
    mov      r4, r1                   @ 020850F4 0140a0e1
    bl       obj_handle_lookup        @ 020850F8 aafcffeb
    cmp      r0, #0                   @ 020850FC 000050e3
    moveq    r0, #0                   @ 02085100 0000a003
    popeq    {r4, pc}                 @ 02085104 1080bd08
    cmp      r4, #0xf                 @ 02085108 0f0054e3
    movhi    r4, #0xf                 @ 0208510C 0f40a083
    strb     r4, [r0, #0x24]          @ 02085110 2440c0e5
    mov      r0, #1                   @ 02085114 0100a0e3
    pop      {r4, pc}                 @ 02085118 1080bde8

@ ======================================================================
@ math_0208511C  [arm]  addr=0x0208511C size=0xD0  category=math (inferred)
@   - Uses multiply instructions
@   - Calls: obj_handle_lookup, math_0200144C
@   - Called from 1 known site(s)
@ ======================================================================
math_0208511C:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0208511C f0402de9
    sub      sp, sp, #0xc             @ 02085120 0cd04de2
    mov      r7, r1                   @ 02085124 0170a0e1
    mov      r6, r2                   @ 02085128 0260a0e1
    mov      r5, r3                   @ 0208512C 0350a0e1
    bl       obj_handle_lookup        @ 02085130 9cfcffeb
    movs     r4, r0                   @ 02085134 0040b0e1
    addeq    sp, sp, #0xc             @ 02085138 0cd08d02
    moveq    r0, #0                   @ 0208513C 0000a003
    popeq    {r4, r5, r6, r7, pc}     @ 02085140 f080bd08
    lsl      r0, r7, #0xc             @ 02085144 0706a0e1
    str      r0, [r4, #0xc0]          @ 02085148 c00084e5
    lsl      r0, r6, #0xc             @ 0208514C 0606a0e1
    str      r0, [r4, #0xc4]          @ 02085150 c40084e5
    ldr      r0, [r4, #0x3c]          @ 02085154 3c0094e5
    mov      r6, #0                   @ 02085158 0060a0e3
    subs     r0, r0, r7, lsl #12      @ 0208515C 070650e0
    str      r0, [sp]                 @ 02085160 00008de5
    rsbmi    r0, r0, #0               @ 02085164 00006042
    strmi    r0, [sp]                 @ 02085168 00008d45
    ldr      r1, [r4, #0x40]          @ 0208516C 401094e5
    ldr      r0, [r4, #0xc4]          @ 02085170 c40094e5
    subs     r0, r1, r0               @ 02085174 000051e0
    str      r0, [sp, #4]             @ 02085178 04008de5
    rsbmi    r0, r0, #0               @ 0208517C 00006042
    strmi    r0, [sp, #4]             @ 02085180 04008d45
    add      r0, sp, #0               @ 02085184 00008de2
    mov      r1, r0                   @ 02085188 0010a0e1
    str      r6, [sp, #8]             @ 0208518C 08608de5
    bl       math_0200144C            @ 02085190 adf0fdeb
    cmp      r5, #0                   @ 02085194 000055e3
    ldr      r1, [sp]                 @ 02085198 00109de5
    movlt    r5, r6                   @ 0208519C 0650a0b1
    smull    r3, r2, r1, r5           @ 020851A0 9135c2e0
    adds     r3, r3, #0x800           @ 020851A4 023b93e2
    adc      r1, r2, #0               @ 020851A8 0010a2e2
    lsr      r2, r3, #0xc             @ 020851AC 2326a0e1
    orr      r2, r2, r1, lsl #20      @ 020851B0 012a82e1
    str      r2, [r4, #0xc8]          @ 020851B4 c82084e5
    ldr      r1, [sp, #4]             @ 020851B8 04109de5
    mov      r0, #1                   @ 020851BC 0100a0e3
    smull    r3, r2, r1, r5           @ 020851C0 9135c2e0
    adds     r3, r3, #0x800           @ 020851C4 023b93e2
    adc      r1, r2, #0               @ 020851C8 0010a2e2
    lsr      r2, r3, #0xc             @ 020851CC 2326a0e1
    orr      r2, r2, r1, lsl #20      @ 020851D0 012a82e1
    str      r2, [r4, #0xcc]          @ 020851D4 cc2084e5
    ldr      r1, [r4, #0x20]          @ 020851D8 201094e5
    orr      r1, r1, #0x30            @ 020851DC 301081e3
    str      r1, [r4, #0x20]          @ 020851E0 201084e5
    add      sp, sp, #0xc             @ 020851E4 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020851E8 f080bde8

@ ======================================================================
@ sub_020851EC  [arm]  addr=0x020851EC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_020851EC:
    .arm
    push     {r4, r5, r6, lr}         @ 020851EC 70402de9
    mov      r6, r1                   @ 020851F0 0160a0e1
    mov      r5, r2                   @ 020851F4 0250a0e1
    mov      r4, r3                   @ 020851F8 0340a0e1
    bl       obj_handle_lookup        @ 020851FC 69fcffeb
    cmp      r0, #0                   @ 02085200 000050e3
    moveq    r0, #0                   @ 02085204 0000a003
    popeq    {r4, r5, r6, pc}         @ 02085208 7080bd08
    lsl      r1, r6, #0xc             @ 0208520C 0616a0e1
    str      r1, [r0, #0xc0]          @ 02085210 c01080e5
    lsl      r1, r5, #0xc             @ 02085214 0516a0e1
    str      r1, [r0, #0xc4]          @ 02085218 c41080e5
    ldr      r1, [sp, #0x10]          @ 0208521C 10109de5
    str      r4, [r0, #0xc8]          @ 02085220 c84080e5
    str      r1, [r0, #0xcc]          @ 02085224 cc1080e5
    ldr      r1, [r0, #0x20]          @ 02085228 201090e5
    orr      r1, r1, #0x30            @ 0208522C 301081e3
    str      r1, [r0, #0x20]          @ 02085230 201080e5
    mov      r0, #1                   @ 02085234 0100a0e3
    pop      {r4, r5, r6, pc}         @ 02085238 7080bde8

@ ======================================================================
@ sub_0208523C  [arm]  addr=0x0208523C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208523C:
    .arm
    push     {r3, r4, r5, lr}         @ 0208523C 38402de9
    mov      r5, r1                   @ 02085240 0150a0e1
    mov      r4, r2                   @ 02085244 0240a0e1
    bl       obj_handle_lookup        @ 02085248 56fcffeb
    cmp      r0, #0                   @ 0208524C 000050e3
    moveq    r0, #0                   @ 02085250 0000a003
    popeq    {r3, r4, r5, pc}         @ 02085254 3880bd08
    str      r5, [r0, #0xc0]          @ 02085258 c05080e5
    str      r4, [r0, #0xc8]          @ 0208525C c84080e5
    ldr      r1, [r0, #0x20]          @ 02085260 201090e5
    orr      r1, r1, #0x10            @ 02085264 101081e3
    str      r1, [r0, #0x20]          @ 02085268 201080e5
    mov      r0, #1                   @ 0208526C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02085270 3880bde8

@ ======================================================================
@ sub_02085274  [arm]  addr=0x02085274 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085274:
    .arm
    push     {r3, r4, r5, lr}         @ 02085274 38402de9
    mov      r5, r1                   @ 02085278 0150a0e1
    mov      r4, r2                   @ 0208527C 0240a0e1
    bl       obj_handle_lookup        @ 02085280 48fcffeb
    cmp      r0, #0                   @ 02085284 000050e3
    moveq    r0, #0                   @ 02085288 0000a003
    popeq    {r3, r4, r5, pc}         @ 0208528C 3880bd08
    str      r5, [r0, #0xc4]          @ 02085290 c45080e5
    str      r4, [r0, #0xcc]          @ 02085294 cc4080e5
    ldr      r1, [r0, #0x20]          @ 02085298 201090e5
    orr      r1, r1, #0x20            @ 0208529C 201081e3
    str      r1, [r0, #0x20]          @ 020852A0 201080e5
    mov      r0, #1                   @ 020852A4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020852A8 3880bde8

@ ======================================================================
@ sub_020852AC  [arm]  addr=0x020852AC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 2 known site(s)
@ ======================================================================
sub_020852AC:
    .arm
    push     {r3, lr}                 @ 020852AC 08402de9
    bl       obj_handle_lookup        @ 020852B0 3cfcffeb
    cmp      r0, #0                   @ 020852B4 000050e3
    moveq    r0, #1                   @ 020852B8 0100a003
    ldrne    r1, [r0, #0xb0]          @ 020852BC b0109015
    movne    r0, #1                   @ 020852C0 0100a013
    strne    r0, [r1, #0x20]          @ 020852C4 20008115
    pop      {r3, pc}                 @ 020852C8 0880bde8

@ ======================================================================
@ sub_020852CC  [arm]  addr=0x020852CC size=0x100  category=unknown
@   - Contains a loop
@   - Calls: obj_handle_lookup, sub_0207FB88, sub_0208547C
@   - Called from 5 known site(s)
@ ======================================================================
sub_020852CC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020852CC f04f2de9
    sub      sp, sp, #0x34            @ 020852D0 34d04de2
    ldr      r8, [pc, #0x1ac]         @ 020852D4 ac819fe5 | ptr 0x02121848
    add      r7, sp, #0x24            @ 020852D8 24708de2
    mov      r5, r1                   @ 020852DC 0150a0e1
    mov      r4, r2                   @ 020852E0 0240a0e1
    mov      r6, #0                   @ 020852E4 0060a0e3
    mov      r3, #8                   @ 020852E8 0830a0e3
loc_020852EC:
    ldrb     r1, [r8, #1]             @ 020852EC 0110d8e5
    ldrb     r2, [r8], #2             @ 020852F0 0220d8e4
    subs     r3, r3, #1               @ 020852F4 013053e2
    strb     r1, [r7, #1]             @ 020852F8 0110c7e5
    strb     r2, [r7], #2             @ 020852FC 0220c7e4
    bne      loc_020852EC             @ 02085300 f9ffff1a
    ldr      r8, [pc, #0x180]         @ 02085304 80819fe5 | ptr 0x02121858
    add      r7, sp, #0x14            @ 02085308 14708de2
    mov      r3, #8                   @ 0208530C 0830a0e3
loc_02085310:
    ldrb     r1, [r8, #1]             @ 02085310 0110d8e5
    ldrb     r2, [r8], #2             @ 02085314 0220d8e4
    subs     r3, r3, #1               @ 02085318 013053e2
    strb     r1, [r7, #1]             @ 0208531C 0110c7e5
    strb     r2, [r7], #2             @ 02085320 0220c7e4
    bne      loc_02085310             @ 02085324 f9ffff1a
    bl       obj_handle_lookup        @ 02085328 1efcffeb
    movs     r7, r0                   @ 0208532C 0070b0e1
    addeq    sp, sp, #0x34            @ 02085330 34d08d02
    moveq    r0, #0                   @ 02085334 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02085338 f08fbd08
    ldr      r8, [r7, #0x78]          @ 0208533C 788097e5
    str      r6, [sp, #0xc]           @ 02085340 0c608de5
    str      r6, [sp, #0x10]          @ 02085344 10608de5
    ldr      r0, [r7, #0x28]          @ 02085348 280097e5
    tst      r0, #8                   @ 0208534C 080010e3
    bne      loc_02085368             @ 02085350 0400001a
    ldr      r0, [r7, #0xc]           @ 02085354 0c0097e5
    add      r2, sp, #0x10            @ 02085358 10208de2
    add      r3, sp, #0xc             @ 0208535C 0c308de2
    mov      r1, #4                   @ 02085360 0410a0e3
    bl       sub_0207FB88             @ 02085364 07eaffeb
loc_02085368:
    ldrh     sl, [r8]                 @ 02085368 b0a0d8e1
    ldr      r2, [r7, #0x84]          @ 0208536C 842097e5
    mov      r1, #0                   @ 02085370 0010a0e3
    mov      r0, r1                   @ 02085374 0100a0e1
    cmp      r2, #1                   @ 02085378 010052e3
    ldrsheq  r0, [r7, #0x90]          @ 0208537C f009d701
    ldrsheq  r1, [r7, #0x92]          @ 02085380 f219d701
    mov      r6, #0                   @ 02085384 0060a0e3
    cmp      sl, #0                   @ 02085388 00005ae3
    ble      sub_0208547C             @ 0208538C 3a0000da
    ldr      fp, [r7, #0x40]          @ 02085390 40b097e5
    ldr      sb, [sp, #0xc]           @ 02085394 0c909de5
    ldr      r3, [r7, #0x3c]          @ 02085398 3c3097e5
    ldr      r2, [sp, #0x10]          @ 0208539C 10209de5
    rsb      r7, sb, fp, asr #12      @ 020853A0 4b7669e0
    rsb      r2, r2, r3, asr #12      @ 020853A4 432662e0
    ldr      fp, [r8, #4]             @ 020853A8 04b098e5
    add      r8, r1, r7               @ 020853AC 078081e0
    mvn      r1, #0x7f                @ 020853B0 7f10e0e3
    add      sb, r0, r2               @ 020853B4 029080e0
    sub      r0, r1, #0x80            @ 020853B8 800041e2
    str      r0, [sp, #8]             @ 020853BC 08008de5
    add      r0, r1, #0x7f            @ 020853C0 7f0081e2
    str      r0, [sp]                 @ 020853C4 00008de5
    str      r0, [sp, #4]             @ 020853C8 04008de5

@ ======================================================================
@ cache_mpu_020853CC  [arm]  addr=0x020853CC size=0xA4  category=cache_mpu (inferred)
@   - Uses multiply instructions
@   - Calls: cache_mpu_020076A4, cache_mpu_02085470
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020853CC:
    .arm
    mov      r0, #6                   @ 020853CC 0600a0e3
    mul      r0, r6, r0               @ 020853D0 960000e0
    add      r2, fp, r0               @ 020853D4 00208be0
    ldrh     r0, [fp, r0]             @ 020853D8 b0009be1
    ldrh     r2, [r2, #2]             @ 020853DC b220d2e1
    and      r7, r0, #0xff            @ 020853E0 ff7000e2
    tst      r7, #0x80                @ 020853E4 800017e3
    orrne    r7, r7, r1               @ 020853E8 01708711
    and      ip, r2, r1, lsr #23      @ 020853EC a1cb02e0
    tst      ip, #0x100               @ 020853F0 010c1ce3
    ldrne    r3, [sp, #8]             @ 020853F4 08309d15
    add      r7, r7, r8               @ 020853F8 087087e0
    orrne    ip, ip, r3               @ 020853FC 03c08c11
    add      lr, ip, sb               @ 02085400 09e08ce0
    asr      ip, r0, #0xe             @ 02085404 40c7a0e1
    add      r0, sp, #0x24            @ 02085408 24008de2
    asr      r3, r2, #0xe             @ 0208540C 4237a0e1
    add      r0, r0, ip, lsl #2       @ 02085410 0c0180e0
    ldrsb    r2, [r3, r0]             @ 02085414 d02093e1
    add      r0, sp, #0x14            @ 02085418 14008de2
    add      r0, r0, ip, lsl #2       @ 0208541C 0c0180e0
    ldrsb    r0, [r3, r0]             @ 02085420 d00093e1
    ldr      r3, [sp]                 @ 02085424 00309de5
    cmp      r2, r3                   @ 02085428 030052e1
    ldrne    r3, [sp, #4]             @ 0208542C 04309d15
    cmpne    r0, r3                   @ 02085430 03005011
    bne      loc_02085448             @ 02085434 0300001a
    bl       cache_mpu_020076A4       @ 02085438 9908feeb
    add      sp, sp, #0x34            @ 0208543C 34d08de2
    mov      r0, #0                   @ 02085440 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02085444 f08fbde8
loc_02085448:
    cmp      r5, lr                   @ 02085448 0e0055e1
    cmpge    r4, r7                   @ 0208544C 070054a1
    blt      cache_mpu_02085470       @ 02085450 060000ba
    add      r2, lr, r2               @ 02085454 02208ee0
    cmp      r5, r2                   @ 02085458 020055e1
    addlt    r0, r7, r0               @ 0208545C 000087b0
    cmplt    r4, r0                   @ 02085460 000054b1
    addlt    sp, sp, #0x34            @ 02085464 34d08db2
    movlt    r0, #1                   @ 02085468 0100a0b3
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0208546C f08fbdb8

@ ======================================================================
@ cache_mpu_02085470  [arm]  addr=0x02085470 size=0xC  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020853CC
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02085470:
    .arm
    add      r6, r6, #1               @ 02085470 016086e2
    cmp      r6, sl                   @ 02085474 0a0056e1
    blt      cache_mpu_020853CC       @ 02085478 d3ffffba

@ ======================================================================
@ sub_0208547C  [arm]  addr=0x0208547C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208547C:
    .arm
    mov      r0, #0                   @ 0208547C 0000a0e3
    add      sp, sp, #0x34            @ 02085480 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02085484 f08fbde8
    .word    0x02121848          @ 02085488
    .word    0x02121858          @ 0208548C

@ ======================================================================
@ sub_02085490  [arm]  addr=0x02085490 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup, sub_020854C4, sub_020854CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085490:
    .arm
    push     {r4, lr}                 @ 02085490 10402de9
    mov      r4, r1                   @ 02085494 0140a0e1
    bl       obj_handle_lookup        @ 02085498 c2fbffeb
    cmp      r0, #0                   @ 0208549C 000050e3
    moveq    r0, #0                   @ 020854A0 0000a003
    popeq    {r4, pc}                 @ 020854A4 1080bd08
    cmp      r4, #0                   @ 020854A8 000054e3
    blt      sub_020854C4             @ 020854AC 040000ba
    ldr      r0, [r0, #0xa8]          @ 020854B0 a80090e5
    ldr      r1, [r0, #0xc]           @ 020854B4 0c1090e5
    ldrh     r0, [r1]                 @ 020854B8 b000d1e1
    cmp      r4, r0                   @ 020854BC 000054e1
    blt      sub_020854CC             @ 020854C0 010000ba

@ ======================================================================
@ sub_020854C4  [arm]  addr=0x020854C4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020854C4:
    .arm
    mov      r0, #0                   @ 020854C4 0000a0e3
    pop      {r4, pc}                 @ 020854C8 1080bde8

@ ======================================================================
@ sub_020854CC  [arm]  addr=0x020854CC size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020854CC:
    .arm
    ldr      r2, [r1, #0x14]          @ 020854CC 142091e5
    cmp      r2, #0                   @ 020854D0 000052e3
    beq      loc_020854E8             @ 020854D4 0300000a
    ldr      r1, [r2]                 @ 020854D8 001092e5
    ldr      r0, [pc, #0x48]          @ 020854DC 48009fe5
    cmp      r1, r0                   @ 020854E0 000051e1
    beq      loc_020854EC             @ 020854E4 0000000a
loc_020854E8:
    mov      r2, #0                   @ 020854E8 0020a0e3
loc_020854EC:
    add      r3, r2, #8               @ 020854EC 083082e2
    cmp      r2, #0                   @ 020854F0 000052e3
    moveq    r3, #0                   @ 020854F4 0030a003
    cmp      r3, #0                   @ 020854F8 000053e3
    moveq    r0, #0                   @ 020854FC 0000a003
    popeq    {r4, pc}                 @ 02085500 1080bd08
    ldrh     r1, [r3]                 @ 02085504 b010d3e1
    lsl      r0, r4, #0x10            @ 02085508 0408a0e1
    lsr      r2, r0, #0x10            @ 0208550C 2028a0e1
    cmp      r1, r0, lsr #16          @ 02085510 200851e1
    ldrhi    r0, [r3, #4]             @ 02085514 04009385
    addhi    r0, r0, r2, lsl #2       @ 02085518 02018080
    movls    r0, #0                   @ 0208551C 0000a093
    ldr      r0, [r0]                 @ 02085520 000090e5
    ldr      r0, [r0]                 @ 02085524 000090e5
    pop      {r4, pc}                 @ 02085528 1080bde8
    .word    0x55434154          @ 0208552C

@ ======================================================================
@ sub_02085530  [arm]  addr=0x02085530 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085490
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085530:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02085530 f8412de9
    sub      sp, sp, #4               @ 02085534 04d04de2
    bl       sub_02085490             @ 02085538 d4ffffeb
    mov      r5, #0xa                 @ 0208553C 0a50a0e3
    str      r0, [sp]                 @ 02085540 00008de5
    ands     r3, r0, #0x80000000      @ 02085544 023110e2
    rsbne    r0, r0, #0               @ 02085548 00006012
    strne    r0, [sp]                 @ 0208554C 00008d15
    mov      r0, #0                   @ 02085550 0000a0e3
    add      r1, sp, #0               @ 02085554 00108de2
    mov      r2, r0                   @ 02085558 0020a0e1
    mov      ip, #1                   @ 0208555C 01c0a0e3
    mov      r4, r5                   @ 02085560 0540a0e1
    mov      r6, #0x64                @ 02085564 6460a0e3

@ ======================================================================
@ sub_02085568  [arm]  addr=0x02085568 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02085568
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085568:
    .arm
    ldrb     r8, [r1, r2]             @ 02085568 0280d1e7
    cmp      r8, #0                   @ 0208556C 000058e3
    muleq    lr, ip, r6               @ 02085570 9c060e00
    moveq    ip, lr                   @ 02085574 0ec0a001
    beq      loc_020855C4             @ 02085578 1100000a
    and      lr, r8, #0xf0            @ 0208557C f0e008e2
    and      lr, lr, #0xff            @ 02085580 ffe00ee2
    asr      r7, lr, #4               @ 02085584 4e72a0e1
    and      r7, r7, #0xff            @ 02085588 ff7007e2
    and      lr, r8, #0xf             @ 0208558C 0fe008e2
    cmp      r7, #0xa                 @ 02085590 0a0057e3
    cmplo    lr, #0xa                 @ 02085594 0a005e33
    addhs    sp, sp, #4               @ 02085598 04d08d22
    movhs    r0, #0                   @ 0208559C 0000a023
    pophs    {r3, r4, r5, r6, r7, r8, pc} @ 020855A0 f881bd28
    cmp      lr, #0                   @ 020855A4 00005ee3
    mlane    r0, lr, ip, r0           @ 020855A8 9e0c2010
    mul      lr, ip, r5               @ 020855AC 9c050ee0
    cmp      r7, #0                   @ 020855B0 000057e3
    mov      ip, lr                   @ 020855B4 0ec0a0e1
    mlane    r0, r7, lr, r0           @ 020855B8 970e2010
    mul      lr, ip, r4               @ 020855BC 9c040ee0
    mov      ip, lr                   @ 020855C0 0ec0a0e1
loc_020855C4:
    add      r2, r2, #1               @ 020855C4 012082e2
    cmp      r2, #4                   @ 020855C8 040052e3
    blt      sub_02085568             @ 020855CC e5ffffba
    cmp      r3, #0                   @ 020855D0 000053e3
    mvnne    r1, #0                   @ 020855D4 0010e013
    mulne    r1, r0, r1               @ 020855D8 90010110
    movne    r0, r1                   @ 020855DC 0100a011
    add      sp, sp, #4               @ 020855E0 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020855E4 f881bde8

@ ======================================================================
@ sub_020855E8  [arm]  addr=0x020855E8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 0 known site(s)
@ ======================================================================
sub_020855E8:
    .arm
    push     {r4, lr}                 @ 020855E8 10402de9
    mov      r4, r1                   @ 020855EC 0140a0e1
    bl       obj_handle_lookup        @ 020855F0 6cfbffeb
    cmp      r0, #0                   @ 020855F4 000050e3
    moveq    r0, #0                   @ 020855F8 0000a003
    popeq    {r4, pc}                 @ 020855FC 1080bd08
    ldr      r1, [r0, #0xb0]          @ 02085600 b01090e5
    cmp      r1, #0                   @ 02085604 000051e3
    moveq    r0, #0                   @ 02085608 0000a003
    popeq    {r4, pc}                 @ 0208560C 1080bd08
    cmp      r4, #0                   @ 02085610 000054e3
    ldrh     r1, [r1, #0x18]          @ 02085614 b811d1e1
    beq      loc_02085640             @ 02085618 0800000a
    ldr      r0, [r0, #0xa4]          @ 0208561C a40090e5
    ldr      r0, [r0, #0x14]          @ 02085620 140090e5
    ldr      r0, [r0, #4]             @ 02085624 040090e5
    cmp      r0, #3                   @ 02085628 030050e3
    lsleq    r1, r1, #2               @ 0208562C 0111a001
    beq      loc_02085640             @ 02085630 0200000a
    lsl      r1, r1, #1               @ 02085634 8110a0e1
    cmp      r0, #4                   @ 02085638 040050e3
    movne    r1, #0                   @ 0208563C 0010a013
loc_02085640:
    mov      r0, r1                   @ 02085640 0100a0e1
    pop      {r4, pc}                 @ 02085644 1080bde8

@ ======================================================================
@ sub_02085648  [arm]  addr=0x02085648 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 0 known site(s)
@ ======================================================================
sub_02085648:
    .arm
    push     {r4, lr}                 @ 02085648 10402de9
    mov      r4, r1                   @ 0208564C 0140a0e1
    bl       obj_handle_lookup        @ 02085650 54fbffeb
    cmp      r0, #0                   @ 02085654 000050e3
    moveq    r0, #0                   @ 02085658 0000a003
    popeq    {r4, pc}                 @ 0208565C 1080bd08
    cmp      r4, #0                   @ 02085660 000054e3
    movle    r0, #0                   @ 02085664 0000a0d3
    strgt    r4, [r0, #0xbc]          @ 02085668 bc4080c5
    movgt    r0, #1                   @ 0208566C 0100a0c3
    pop      {r4, pc}                 @ 02085670 1080bde8

@ ======================================================================
@ sub_02085674  [arm]  addr=0x02085674 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085674:
    .arm
    push     {r3, lr}                 @ 02085674 08402de9
    bl       obj_handle_lookup        @ 02085678 4afbffeb
    cmp      r0, #0                   @ 0208567C 000050e3
    ldrshne  r0, [r0, #0x30]          @ 02085680 f003d011
    moveq    r0, #0                   @ 02085684 0000a003
    pop      {r3, pc}                 @ 02085688 0880bde8

@ ======================================================================
@ sub_0208568C  [arm]  addr=0x0208568C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020856B8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0208568C:
    .arm
    push     {r3, lr}                 @ 0208568C 08402de9
    ldr      r0, [pc, #0x14]          @ 02085690 14009fe5
    bl       sub_020856B8             @ 02085694 070000eb
    ldr      r0, [pc, #0x10]          @ 02085698 10009fe5
    bl       sub_020856B8             @ 0208569C 050000eb
    ldr      r0, [pc, #0xc]           @ 020856A0 0c009fe5
    bl       sub_020856B8             @ 020856A4 030000eb
    pop      {r3, pc}                 @ 020856A8 0880bde8
    .word    0x022211D8          @ 020856AC
    .word    0x022211E4          @ 020856B0
    .word    0x022211F0          @ 020856B4

@ ======================================================================
@ sub_020856B8  [arm]  addr=0x020856B8 size=0x38  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_020856F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020856B8:
    .arm
    push     {r3, r4, r5, lr}         @ 020856B8 38402de9
    mov      r1, #0                   @ 020856BC 0010a0e3
    mov      r5, r0                   @ 020856C0 0050a0e1
    bl       sub_02028040             @ 020856C4 5d8afeeb
    movs     r4, r0                   @ 020856C8 0040b0e1
    popeq    {r3, r4, r5, pc}         @ 020856CC 3880bd08
loc_020856D0:
    mov      r0, r4                   @ 020856D0 0400a0e1
    bl       sub_020856F0             @ 020856D4 050000eb
    mov      r0, r5                   @ 020856D8 0500a0e1
    mov      r1, r4                   @ 020856DC 0410a0e1
    bl       sub_02028040             @ 020856E0 568afeeb
    movs     r4, r0                   @ 020856E4 0040b0e1
    bne      loc_020856D0             @ 020856E8 f8ffff1a
    pop      {r3, r4, r5, pc}         @ 020856EC 3880bde8

@ ======================================================================
@ sub_020856F0  [arm]  addr=0x020856F0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085FF8, sub_02085780
@   - Called from 1 known site(s)
@ ======================================================================
sub_020856F0:
    .arm
    push     {r4, lr}                 @ 020856F0 10402de9
    mov      r4, r0                   @ 020856F4 0040a0e1
    ldr      r1, [r4, #0x20]          @ 020856F8 201094e5
    and      r0, r1, #3               @ 020856FC 030001e2
    cmp      r0, #3                   @ 02085700 030050e3
    movne    r0, #1                   @ 02085704 0100a013
    popne    {r4, pc}                 @ 02085708 1080bd18
    tst      r1, #8                   @ 0208570C 080011e3
    ldreq    r0, [r4, #0x20]          @ 02085710 20009405
    orreq    r0, r0, #8               @ 02085714 08008003
    streq    r0, [r4, #0x20]          @ 02085718 20008405
    ldr      r0, [r4, #0x20]          @ 0208571C 200094e5
    tst      r0, #0x30                @ 02085720 300010e3
    beq      loc_02085738             @ 02085724 0300000a
    add      r0, r4, #0xc0            @ 02085728 c00084e2
    add      r1, r4, #0x2c            @ 0208572C 2c1084e2
    add      r2, r4, #0x20            @ 02085730 202084e2
    bl       sub_02085FF8             @ 02085734 2f0200eb
loc_02085738:
    ldr      r0, [r4]                 @ 02085738 000094e5
    cmp      r0, #2                   @ 0208573C 020050e3
    beq      loc_02085788             @ 02085740 1000000a
    ldr      r0, [r4, #0x28]          @ 02085744 280094e5
    ldrb     r2, [r4, #0x16]          @ 02085748 1620d4e5
    tst      r0, #4                   @ 0208574C 040010e3
    mov      r3, #0                   @ 02085750 0030a0e3
    beq      sub_02085780             @ 02085754 0900000a
    ldr      r1, [r4, #0x40]          @ 02085758 401094e5
    ldr      r0, [pc, #0x34]          @ 0208575C 34009fe5
    asr      r3, r1, #0xc             @ 02085760 4136a0e1
    cmp      r0, r1, asr #12          @ 02085764 410650e1
    movle    r3, r0                   @ 02085768 0030a0d1
    ble      sub_02085780             @ 0208576C 030000da
    mov      r0, #0x8000              @ 02085770 0209a0e3
    rsb      r0, r0, #0               @ 02085774 000060e2
    cmp      r3, r0                   @ 02085778 000053e1
    movle    r3, r0                   @ 0208577C 0030a0d1

@ ======================================================================
@ sub_02085780  [arm]  addr=0x02085780 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085780:
    .arm
    rsb      r0, r3, r2, lsl #12      @ 02085780 020663e0
    b        loc_0208578C             @ 02085784 000000ea
loc_02085788:
    ldrb     r0, [r4, #0x16]          @ 02085788 1600d4e5
loc_0208578C:
    str      r0, [r4, #0x18]          @ 0208578C 180084e5
    mov      r0, #1                   @ 02085790 0100a0e3
    pop      {r4, pc}                 @ 02085794 1080bde8
    .word    0x00007FFF          @ 02085798
    .word    0xE59F0004          @ 0208579C
    .word    0xE59FC004          @ 020857A0
    .word    0xE12FFF1C          @ 020857A4
    .word    0x022211D8          @ 020857A8
    .word    0x02085858          @ 020857AC | func pointer -> sub_02085858
    .word    0xE59F0004          @ 020857B0
    .word    0xE59FC004          @ 020857B4
    .word    0xE12FFF1C          @ 020857B8
    .word    0x022211E4          @ 020857BC
    .word    0x02085858          @ 020857C0 | func pointer -> sub_02085858

@ ======================================================================
@ gx3d_020857C4  [arm]  addr=0x020857C4 size=0x18  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: gx3d_02028EE0, sub_02085858
@   - Called from 0 known site(s)
@ ======================================================================
gx3d_020857C4:
    .arm
    push     {r3, lr}                 @ 020857C4 08402de9
    bl       gx3d_02028EE0            @ 020857C8 c48dfeeb
    ldr      r0, [pc, #4]             @ 020857CC 04009fe5
    bl       sub_02085858             @ 020857D0 200000eb
    pop      {r3, pc}                 @ 020857D4 0880bde8
    .word    0x022211F0          @ 020857D8

@ ======================================================================
@ sub_020857DC  [arm]  addr=0x020857DC size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028040, sub_02085840
@   - Called from 1 known site(s)
@ ======================================================================
sub_020857DC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020857DC f8402de9
    mov      r4, #0                   @ 020857E0 0040a0e3
    mov      r5, r1                   @ 020857E4 0150a0e1
    mov      r1, r4                   @ 020857E8 0410a0e1
    mov      r6, r0                   @ 020857EC 0060a0e1
    bl       sub_02028040             @ 020857F0 128afeeb
    movs     r1, r0                   @ 020857F4 0010b0e1
    beq      loc_02085850             @ 020857F8 1400000a
loc_020857FC:
    mov      r0, r4                   @ 020857FC 0400a0e1
    add      r4, r4, #1               @ 02085800 014084e2
    sub      r7, r4, #1               @ 02085804 017044e2
    str      r1, [r5, r0, lsl #2]     @ 02085808 001185e7
    cmp      r7, #1                   @ 0208580C 010057e3
    blt      sub_02085840             @ 02085810 0a0000ba
    add      lr, r5, r7, lsl #2       @ 02085814 07e185e0
    ldr      ip, [lr, #-4]            @ 02085818 04c01ee5
    ldr      r3, [r5, r7, lsl #2]     @ 0208581C 073195e7
    ldr      r0, [ip, #0x18]          @ 02085820 18009ce5
    ldr      r2, [r3, #0x18]          @ 02085824 182093e5
    cmp      r2, r0                   @ 02085828 000052e1
    strlt    ip, [r5, r7, lsl #2]     @ 0208582C 07c185b7
    sub      r7, r7, #1               @ 02085830 017047e2
    strlt    r3, [lr, #-4]            @ 02085834 04300eb5
    .thumb
    movs     r1, r0                   @ 02085838 0100
    b        loc_02085EEC             @ 0208583A 57e3
    .word    0xAAFFFFF4          @ 0208583C

@ ======================================================================
@ sub_02085840  [arm]  addr=0x02085840 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028040
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085840:
    .arm
    mov      r0, r6                   @ 02085840 0600a0e1
    bl       sub_02028040             @ 02085844 fd89feeb
    movs     r1, r0                   @ 02085848 0010b0e1
    bne      loc_020857FC             @ 0208584C eaffff1a
loc_02085850:
    mov      r0, r4                   @ 02085850 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02085854 f880bde8

@ ======================================================================
@ sub_02085858  [arm]  addr=0x02085858 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085894, heap_alloc, alloc_count_inc
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085858:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02085858 f8402de9
    mov      r5, r0                   @ 0208585C 0050a0e1
    ldrh     r7, [r5, #8]             @ 02085860 b870d5e1
    cmp      r7, #0x80                @ 02085864 800057e3
    blt      sub_02085894             @ 02085868 090000ba
    ldr      r0, [pc, #0x84]          @ 0208586C 84009fe5
    lsl      r1, r7, #2               @ 02085870 0711a0e1
    ldr      r0, [r0]                 @ 02085874 000090e5
    mov      r2, #4                   @ 02085878 0420a0e3
    bl       heap_alloc               @ 0208587C 928bfeeb
    movs     r6, r0                   @ 02085880 0060b0e1
    beq      loc_0208588C             @ 02085884 0000000a
    bl       alloc_count_inc          @ 02085888 22d2ffeb
loc_0208588C:
    mov      r4, #1                   @ 0208588C 0140a0e3
    b        loc_0208589C             @ 02085890 010000ea

@ ======================================================================
@ sub_02085894  [arm]  addr=0x02085894 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020857DC, gx3d_020858D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085894:
    .arm
    ldr      r6, [pc, #0x60]          @ 02085894 60609fe5
    mov      r4, #0                   @ 02085898 0040a0e3
loc_0208589C:
    mov      r0, r5                   @ 0208589C 0500a0e1
    mov      r1, r6                   @ 020858A0 0610a0e1
    bl       sub_020857DC             @ 020858A4 ccffffeb
    cmp      r7, r0                   @ 020858A8 000057e1
    popne    {r3, r4, r5, r6, r7, pc} @ 020858AC f880bd18
    cmp      r7, #0                   @ 020858B0 000057e3
    mov      r5, #0                   @ 020858B4 0050a0e3
    ble      gx3d_020858D0            @ 020858B8 040000da

@ ======================================================================
@ gx3d_020858BC  [arm]  addr=0x020858BC size=0x14  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: gx3d_02085900, gx3d_020858BC
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_020858BC:
    .arm
    ldr      r0, [r6, r5, lsl #2]     @ 020858BC 050196e7
    bl       gx3d_02085900            @ 020858C0 0e0000eb
    add      r5, r5, #1               @ 020858C4 015085e2
    cmp      r5, r7                   @ 020858C8 070055e1
    blt      gx3d_020858BC            @ 020858CC faffffba

@ ======================================================================
@ gx3d_020858D0  [arm]  addr=0x020858D0 size=0x30  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_020858D0:
    .arm
    cmp      r4, #0                   @ 020858D0 000054e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020858D4 f880bd08
    cmp      r6, #0                   @ 020858D8 000056e3
    beq      loc_020858E4             @ 020858DC 0000000a
    bl       alloc_count_dec          @ 020858E0 12d2ffeb
loc_020858E4:
    ldr      r0, [pc, #0xc]           @ 020858E4 0c009fe5
    mov      r1, r6                   @ 020858E8 0610a0e1
    ldr      r0, [r0]                 @ 020858EC 000090e5
    bl       heap_free                @ 020858F0 818bfeeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020858F4 f880bde8
    .word    0x02173614          @ 020858F8
    .word    0x022211FC          @ 020858FC

@ ======================================================================
@ gx3d_02085900  [arm]  addr=0x02085900 size=0x2FC  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: sub_020846DC, sub_0202B61C, sub_0207B788, sub_0207B4D4, sub_02029BD0, sub_02029C94, sub_02029C14, sub_02029DF4 ...
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_02085900:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02085900 f8432de9
    sub      sp, sp, #0x40            @ 02085904 40d04de2
    mov      r8, r0                   @ 02085908 0080a0e1
    ldr      r1, [r8, #0x20]          @ 0208590C 201098e5
    mov      r6, #1                   @ 02085910 0160a0e3
    and      r0, r1, #3               @ 02085914 030001e2
    cmp      r0, #3                   @ 02085918 030050e3
    mov      r7, #0                   @ 0208591C 0070a0e3
    addne    sp, sp, #0x40            @ 02085920 40d08d12
    movne    r0, r6                   @ 02085924 0600a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02085928 f883bd18
    tst      r1, #8                   @ 0208592C 080011e3
    addeq    sp, sp, #0x40            @ 02085930 40d08d02
    moveq    r0, r6                   @ 02085934 0600a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02085938 f883bd08
    ldr      r0, [r8, #0x28]          @ 0208593C 280098e5
    tst      r0, #2                   @ 02085940 020010e3
    addne    sp, sp, #0x40            @ 02085944 40d08d12
    movne    r0, r6                   @ 02085948 0600a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0208594C f883bd18
    ldr      r0, [r8]                 @ 02085950 000098e5
    bl       sub_020846DC             @ 02085954 60fbffeb
    movs     r5, r0                   @ 02085958 0050b0e1
    addeq    sp, sp, #0x40            @ 0208595C 40d08d02
    moveq    r0, r7                   @ 02085960 0700a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02085964 f883bd08
    ldr      r3, [r8, #0xb0]          @ 02085968 b03098e5
    ldr      r0, [r3, #0x20]          @ 0208596C 200093e5
    cmp      r0, #1                   @ 02085970 010050e3
    bne      loc_02085A20             @ 02085974 2900001a
    ldr      r0, [r8, #0xa0]          @ 02085978 a00098e5
    sub      r1, r7, #1               @ 0208597C 011047e2
    cmp      r0, r1                   @ 02085980 010050e1
    beq      loc_020859B8             @ 02085984 0b00000a
    bl       sub_0202B61C             @ 02085988 2397feeb
    ldr      r2, [r8, #0xb0]          @ 0208598C b02098e5
    ldr      r1, [r8, #0x10]          @ 02085990 101098e5
    ldr      r2, [r2, #0x1c]          @ 02085994 1c2092e5
    str      r2, [r0, r1, lsl #2]     @ 02085998 012180e7
    ldr      r3, [r8, #0x10]          @ 0208599C 103098e5
    ldr      r2, [r0, #0x24]          @ 020859A0 242090e5
    mvn      r1, r6, lsl r3           @ 020859A4 1613e0e1
    and      r1, r2, r1               @ 020859A8 011002e0
    orr      r1, r1, r6, lsl r3       @ 020859AC 161381e1
    str      r1, [r0, #0x24]          @ 020859B0 241080e5
    b        loc_02085A14             @ 020859B4 160000ea
loc_020859B8:
    ldr      r1, [r8]                 @ 020859B8 001098e5
    cmp      r1, #2                   @ 020859BC 020051e3
    movne    r1, r7                   @ 020859C0 0710a011
    moveq    r1, r6                   @ 020859C4 0610a001
    cmp      r1, #0                   @ 020859C8 000051e3
    bne      loc_020859F0             @ 020859CC 0700001a
    ldr      r1, [r8, #0xa4]          @ 020859D0 a41098e5
    ldr      r0, [r8, #0xc]           @ 020859D4 0c0098e5
    ldr      r2, [r1, #0x14]          @ 020859D8 142091e5
    ldr      r1, [r3, #0x1c]          @ 020859DC 1c1093e5
    ldr      r2, [r2, #0x14]          @ 020859E0 142092e5
    ldr      r3, [r3, #0x14]          @ 020859E4 143093e5
    bl       sub_0207B788             @ 020859E8 66d7ffeb
    b        loc_02085A14             @ 020859EC 080000ea
loc_020859F0:
    cmn      r0, #1                   @ 020859F0 010070e3
    bne      loc_02085A14             @ 020859F4 0600001a
    ldr      r0, [r8, #0xa4]          @ 020859F8 a40098e5
    ldr      r1, [r3, #0x1c]          @ 020859FC 1c1093e5
    ldr      r3, [r0, #0x14]          @ 02085A00 143090e5
    mov      r0, #0                   @ 02085A04 0000a0e3
    ldr      r2, [r3, #0x14]          @ 02085A08 142093e5
    ldr      r3, [r3, #0x10]          @ 02085A0C 103093e5
    bl       sub_0207B4D4             @ 02085A10 afd6ffeb
loc_02085A14:
    ldr      r0, [r8, #0xb0]          @ 02085A14 b00098e5
    mov      r1, #0                   @ 02085A18 0010a0e3
    str      r1, [r0, #0x20]          @ 02085A1C 201080e5
loc_02085A20:
    add      r4, sp, #0x1c            @ 02085A20 1c408de2
    mov      r0, r4                   @ 02085A24 0400a0e1
    bl       sub_02029BD0             @ 02085A28 6890feeb
    ldr      r0, [r8, #0xa4]          @ 02085A2C a40098e5
    ldr      r1, [r8, #0xb0]          @ 02085A30 b01098e5
    ldr      r0, [r0, #0x14]          @ 02085A34 140090e5
    ldr      r1, [r1, #0x1c]          @ 02085A38 1c1091e5
    ldr      r2, [r8, #0x10]          @ 02085A3C 102098e5
    mov      r3, r4                   @ 02085A40 0430a0e1
    bl       sub_02029C94             @ 02085A44 9290feeb
    add      sb, sp, #8               @ 02085A48 08908de2
    mov      r0, sb                   @ 02085A4C 0900a0e1
    bl       sub_02029C14             @ 02085A50 6f90feeb
    ldr      r0, [r8, #0xac]          @ 02085A54 ac0098e5
    ldr      r1, [r8, #0xb4]          @ 02085A58 b41098e5
    ldr      r0, [r0, #0xc]           @ 02085A5C 0c0090e5
    ldr      r2, [r8, #0x10]          @ 02085A60 102098e5
    mov      r3, sb                   @ 02085A64 0930a0e1
    bl       sub_02029DF4             @ 02085A68 e190feeb
    ldr      r3, [sp, #0xc]           @ 02085A6C 0c309de5
    mov      r1, r4                   @ 02085A70 0410a0e1
    mov      r2, sb                   @ 02085A74 0920a0e1
    mov      r0, r5                   @ 02085A78 0500a0e1
    str      r3, [sp, #0x34]          @ 02085A7C 34308de5
    bl       thunk_0202B4EC           @ 02085A80 9996feeb
    ldr      r0, [r8]                 @ 02085A84 000098e5
    cmp      r0, #2                   @ 02085A88 020050e3
    beq      loc_02085AF8             @ 02085A8C 1900000a
    ldrb     r0, [r8, #0x24]          @ 02085A90 2400d8e5
    cmp      r0, #0                   @ 02085A94 000050e3
    ldr      r0, [r5, #0x84]          @ 02085A98 840095e5
    orrne    r0, r0, #0x10            @ 02085A9C 10008013
    strne    r0, [r5, #0x84]          @ 02085AA0 84008515
    ldrbne   r0, [r8, #0x24]          @ 02085AA4 2400d815
    strhne   r0, [r5, #0x94]          @ 02085AA8 b409c511
    biceq    r0, r0, #0x10            @ 02085AAC 1000c003
    streq    r0, [r5, #0x84]          @ 02085AB0 84008505
    ldr      r0, [r8, #0x28]          @ 02085AB4 280098e5
    tst      r0, #0x10                @ 02085AB8 100010e3
    ldreq    r0, [r5, #0x84]          @ 02085ABC 84009505
    biceq    r0, r0, #8               @ 02085AC0 0800c003
    streq    r0, [r5, #0x84]          @ 02085AC4 84008505
    beq      loc_02085AE0             @ 02085AC8 0400000a
    ldr      r1, [r5, #0x84]          @ 02085ACC 841095e5
    mov      r0, #1                   @ 02085AD0 0100a0e3
    orr      r1, r1, #8               @ 02085AD4 081081e3
    str      r1, [r5, #0x84]          @ 02085AD8 841085e5
    str      r0, [r5, #0x8c]          @ 02085ADC 8c0085e5
loc_02085AE0:
    ldr      r0, [r5, #0x84]          @ 02085AE0 840095e5
    orr      r0, r0, #1               @ 02085AE4 010080e3
    str      r0, [r5, #0x84]          @ 02085AE8 840085e5
    ldrb     r0, [r8, #0x44]          @ 02085AEC 4400d8e5
    strh     r0, [r5, #0x88]          @ 02085AF0 b808c5e1
    b        loc_02085B34             @ 02085AF4 0e0000ea
loc_02085AF8:
    ldrb     r2, [r8, #0x45]          @ 02085AF8 4520d8e5
    cmp      r2, #0                   @ 02085AFC 000052e3
    moveq    r6, #0                   @ 02085B00 0060a003
    beq      loc_02085B20             @ 02085B04 0500000a
    ldrb     r1, [r8, #0x46]          @ 02085B08 4610d8e5
    ldr      r0, [pc, #0xdc]          @ 02085B0C dc009fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r1, r1, #0x18            @ 02085B10 011ca0e1
    orr      r1, r1, #0xc0            @ 02085B14 c01081e3
    orr      r1, r1, r2, lsl #16      @ 02085B18 021881e1
    str      r1, [r0]                 @ 02085B1C 001080e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
loc_02085B20:
    ldr      r0, [r8, #0x18]          @ 02085B20 180098e5
    ldr      r1, [pc, #0xc8]          @ 02085B24 c8109fe5
    lsl      r0, r0, #0xc             @ 02085B28 0006a0e1
    str      r1, [r5, #0x80]          @ 02085B2C 801085e5
    rsb      r7, r0, #0               @ 02085B30 007060e2
loc_02085B34:
    cmp      r6, #0                   @ 02085B34 000056e3
    beq      loc_02085BE4             @ 02085B38 2900000a
    ldr      r0, [r8, #0x28]          @ 02085B3C 280098e5
    ldr      r4, [r8, #0x3c]          @ 02085B40 3c4098e5
    tst      r0, #8                   @ 02085B44 080010e3
    ldr      r5, [r8, #0x40]          @ 02085B48 405098e5
    bne      loc_02085B74             @ 02085B4C 0800001a
    ldr      r0, [r8, #0xc]           @ 02085B50 0c0098e5
    add      r2, sp, #4               @ 02085B54 04208de2
    add      r3, sp, #0               @ 02085B58 00308de2
    mov      r1, #4                   @ 02085B5C 0410a0e3
    bl       sub_0207FB88             @ 02085B60 08e8ffeb
    ldr      r1, [sp, #4]             @ 02085B64 04109de5
    ldr      r0, [sp]                 @ 02085B68 00009de5
    sub      r4, r4, r1, lsl #12      @ 02085B6C 014644e0
    sub      r5, r5, r0, lsl #12      @ 02085B70 005645e0
loc_02085B74:
    bl       sub_0202AF00             @ 02085B74 e194feeb
    mov      r0, r4                   @ 02085B78 0400a0e1
    mov      r1, r5                   @ 02085B7C 0510a0e1
    mov      r2, r7                   @ 02085B80 0720a0e1
    bl       sub_0202B174             @ 02085B84 7a95feeb
    ldrh     r0, [r8, #0x32]          @ 02085B88 b203d8e1
    cmp      r0, #0                   @ 02085B8C 000050e3
    beq      loc_02085BB8             @ 02085B90 0800000a
    asr      r0, r0, #4               @ 02085B94 4002a0e1
    lsl      r1, r0, #1               @ 02085B98 8010a0e1
    add      r0, r1, #1               @ 02085B9C 010081e2
    ldr      r2, [pc, #0x50]          @ 02085BA0 50209fe5 | ptr 0x021175CC
    lsl      r3, r1, #1               @ 02085BA4 8130a0e1
    lsl      r1, r0, #1               @ 02085BA8 8010a0e1
    ldrsh    r0, [r2, r3]             @ 02085BAC f30092e1
    ldrsh    r1, [r2, r1]             @ 02085BB0 f11092e1
    bl       sub_0202B3C4             @ 02085BB4 0296feeb
loc_02085BB8:
    ldr      r0, [r8, #0x34]          @ 02085BB8 340098e5
    cmp      r0, #0x1000              @ 02085BBC 010a50e3
    ldreq    r1, [r8, #0x38]          @ 02085BC0 38109805
    cmpeq    r1, #0x1000              @ 02085BC4 010a5103
    beq      loc_02085BD8             @ 02085BC8 0200000a
    ldr      r1, [r8, #0x38]          @ 02085BCC 381098e5
    mov      r2, #0x1000              @ 02085BD0 012aa0e3
    bl       math_0202B270            @ 02085BD4 a595feeb
loc_02085BD8:
    add      r0, r8, #0x48            @ 02085BD8 480088e2
    bl       sub_0202AE98             @ 02085BDC ad94feeb
    bl       sub_0202B124             @ 02085BE0 4f95feeb
loc_02085BE4:
    mov      r0, #1                   @ 02085BE4 0100a0e3
    add      sp, sp, #0x40            @ 02085BE8 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02085BEC f883bde8
    .word    0x040004A4          @ 02085BF0 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0xFFFFFE66          @ 02085BF4
    .word    0x021175CC          @ 02085BF8

@ ======================================================================
@ sub_02085BFC  [arm]  addr=0x02085BFC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085C28
@   - Called from 0 known site(s)
@ ======================================================================
sub_02085BFC:
    .arm
    push     {r3, lr}                 @ 02085BFC 08402de9
    ldr      r0, [pc, #0x14]          @ 02085C00 14009fe5
    bl       sub_02085C28             @ 02085C04 070000eb
    ldr      r0, [pc, #0x10]          @ 02085C08 10009fe5
    bl       sub_02085C28             @ 02085C0C 050000eb
    ldr      r0, [pc, #0xc]           @ 02085C10 0c009fe5
    bl       sub_02085C28             @ 02085C14 030000eb
    pop      {r3, pc}                 @ 02085C18 0880bde8
    .word    0x022211D8          @ 02085C1C
    .word    0x022211E4          @ 02085C20
    .word    0x022211F0          @ 02085C24

@ ======================================================================
@ sub_02085C28  [arm]  addr=0x02085C28 size=0x38  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_02085C60
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085C28:
    .arm
    push     {r3, r4, r5, lr}         @ 02085C28 38402de9
    mov      r1, #0                   @ 02085C2C 0010a0e3
    mov      r5, r0                   @ 02085C30 0050a0e1
    bl       sub_02028040             @ 02085C34 0189feeb
    movs     r4, r0                   @ 02085C38 0040b0e1
    popeq    {r3, r4, r5, pc}         @ 02085C3C 3880bd08
loc_02085C40:
    mov      r0, r4                   @ 02085C40 0400a0e1
    bl       sub_02085C60             @ 02085C44 050000eb
    mov      r0, r5                   @ 02085C48 0500a0e1
    mov      r1, r4                   @ 02085C4C 0410a0e1
    bl       sub_02028040             @ 02085C50 fa88feeb
    movs     r4, r0                   @ 02085C54 0040b0e1
    bne      loc_02085C40             @ 02085C58 f8ffff1a
    pop      {r3, r4, r5, pc}         @ 02085C5C 3880bde8

@ ======================================================================
@ sub_02085C60  [arm]  addr=0x02085C60 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202A084, sub_020292E0, sub_02085D0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085C60:
    .arm
    push     {r4, lr}                 @ 02085C60 10402de9
    mov      r4, r0                   @ 02085C64 0040a0e1
    ldr      r1, [r4, #0x20]          @ 02085C68 201094e5
    and      r0, r1, #3               @ 02085C6C 030001e2
    cmp      r0, #3                   @ 02085C70 030050e3
    movne    r0, #1                   @ 02085C74 0100a013
    popne    {r4, pc}                 @ 02085C78 1080bd18
    tst      r1, #8                   @ 02085C7C 080011e3
    moveq    r0, #1                   @ 02085C80 0100a003
    popeq    {r4, pc}                 @ 02085C84 1080bd08
    ldr      r0, [r4, #0x28]          @ 02085C88 280094e5
    tst      r0, #1                   @ 02085C8C 010010e3
    movne    r1, #0                   @ 02085C90 0010a013
    ldreq    r1, [r4, #0xbc]          @ 02085C94 bc109405
    cmp      r1, #0                   @ 02085C98 000051e3
    beq      loc_02085CA8             @ 02085C9C 0100000a
    add      r0, r4, #0x48            @ 02085CA0 480084e2
    bl       sub_0202A084             @ 02085CA4 f690feeb
loc_02085CA8:
    ldr      r0, [r4, #0x54]          @ 02085CA8 540094e5
    cmp      r0, #0                   @ 02085CAC 000050e3
    ldr      r0, [r4, #0x20]          @ 02085CB0 200094e5
    orreq    r0, r0, #0x40            @ 02085CB4 40008003
    bicne    r0, r0, #0x40            @ 02085CB8 4000c013
    str      r0, [r4, #0x20]          @ 02085CBC 200084e5
    add      r0, r4, #0x48            @ 02085CC0 480084e2
    bl       sub_020292E0             @ 02085CC4 858dfeeb
    ldr      r1, [r4, #0x58]          @ 02085CC8 581094e5
    cmp      r1, #0                   @ 02085CCC 000051e3
    cmpeq    r0, #0                   @ 02085CD0 00005003
    bne      sub_02085D0C             @ 02085CD4 0c00001a
    ldrsh    r2, [r4, #0x30]          @ 02085CD8 f023d4e1
    ldr      r1, [pc, #0x34]          @ 02085CDC 34109fe5
    cmp      r2, r1                   @ 02085CE0 010052e1
    addlt    r1, r2, #1               @ 02085CE4 011082b2
    strhlt   r1, [r4, #0x30]          @ 02085CE8 b013c4b1
    ldrsh    r1, [r4, #0x2e]          @ 02085CEC fe12d4e1
    cmp      r1, #1                   @ 02085CF0 010051e3
    ble      sub_02085D0C             @ 02085CF4 040000da
    ldrsh    r2, [r4, #0x30]          @ 02085CF8 f023d4e1
    sub      r1, r1, #1               @ 02085CFC 011041e2
    cmp      r2, r1                   @ 02085D00 010052e1
    moveq    r1, #1                   @ 02085D04 0110a003
    streq    r1, [r4, #0x60]          @ 02085D08 60108405

@ ======================================================================
@ sub_02085D0C  [arm]  addr=0x02085D0C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085D0C:
    .arm
    strh     r0, [r4, #0xba]          @ 02085D0C ba0bc4e1
    mov      r0, #1                   @ 02085D10 0100a0e3
    pop      {r4, pc}                 @ 02085D14 1080bde8
    .word    0x00007FFF          @ 02085D18

@ ======================================================================
@ sub_02085D1C  [arm]  addr=0x02085D1C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028BA4, sub_02085D98
@   - Called from 2 known site(s)
@ ======================================================================
sub_02085D1C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02085D1C f04f2de9
    sub      sp, sp, #0x24            @ 02085D20 24d04de2
    mov      sl, r0                   @ 02085D24 00a0a0e1
    ldrh     r0, [sl, #0xb8]          @ 02085D28 b80bdae1
    cmp      r1, #0                   @ 02085D2C 000051e3
    movlt    r1, #0                   @ 02085D30 0010a0b3
    cmp      r1, r0                   @ 02085D34 000051e1
    subge    r1, r0, #1               @ 02085D38 011040a2
    mov      sb, r2                   @ 02085D3C 0290a0e1
    cmp      sb, #0                   @ 02085D40 000059e3
    mvnlt    sb, #0                   @ 02085D44 0090e0b3
    mov      r4, #0                   @ 02085D48 0040a0e3
    strh     r1, [sl, #0x2c]          @ 02085D4C bc12cae1
    ldr      r0, [sl, #0xa8]          @ 02085D50 a8009ae5
    strh     sb, [sl, #0x2e]          @ 02085D54 be92cae1
    strh     r4, [sl, #0x30]          @ 02085D58 b043cae1
    ldrh     r1, [sl, #0x2c]          @ 02085D5C bc12dae1
    ldr      r0, [r0, #0x14]          @ 02085D60 140090e5
    mov      r8, r3                   @ 02085D64 0380a0e1
    bl       sub_02028BA4             @ 02085D68 8d8bfeeb
    ldrh     r3, [r0]                 @ 02085D6C b030d0e1
    mov      r1, r4                   @ 02085D70 0410a0e1
    cmp      r3, #0                   @ 02085D74 000053e3
    bls      sub_02085D98             @ 02085D78 0600009a
    ldr      r2, [r0, #0xc]           @ 02085D7C 0c2090e5

@ ======================================================================
@ sub_02085D80  [arm]  addr=0x02085D80 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085D80
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085D80:
    .arm
    add      r0, r2, r1, lsl #3       @ 02085D80 810182e0
    ldrh     r0, [r0, #4]             @ 02085D84 b400d0e1
    add      r1, r1, #1               @ 02085D88 011081e2
    cmp      r1, r3                   @ 02085D8C 030051e1
    add      r4, r4, r0               @ 02085D90 004084e0
    blo      sub_02085D80             @ 02085D94 f9ffff3a

@ ======================================================================
@ sub_02085D98  [arm]  addr=0x02085D98 size=0x184  category=unknown
@   - Contains a loop
@   - Calls: sub_02028BA4, sub_02029FAC, sub_02029FE8, sub_02085F1C, sub_020292E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085D98:
    .arm
    cmp      r8, #0                   @ 02085D98 000058e3
    movlt    r8, #0                   @ 02085D9C 0080a0b3
    ldr      r0, [sl, #0xa0]          @ 02085DA0 a0009ae5
    cmp      r8, r4                   @ 02085DA4 040058e1
    subge    r8, r4, #1               @ 02085DA8 018044a2
    mvn      r4, #0                   @ 02085DAC 0040e0e3
    str      r0, [sp, #0x18]          @ 02085DB0 18008de5
    cmp      r0, r4                   @ 02085DB4 040050e1
    bne      loc_02085DE0             @ 02085DB8 0800001a
    ldr      r4, [sl, #0xa8]          @ 02085DBC a8409ae5
    ldrh     r1, [sl, #0x2c]          @ 02085DC0 bc12dae1
    ldr      r0, [r4, #0x14]          @ 02085DC4 140094e5
    bl       sub_02028BA4             @ 02085DC8 758bfeeb
    mov      r1, r0                   @ 02085DCC 0010a0e1
    ldr      r2, [r4, #0xc]           @ 02085DD0 0c2094e5
    add      r0, sl, #0x48            @ 02085DD4 48008ae2
    bl       sub_02029FAC             @ 02085DD8 7390feeb
    b        loc_02085EB0             @ 02085DDC 330000ea
loc_02085DE0:
    ldr      r0, [sl]                 @ 02085DE0 00009ae5
    mov      r5, #0                   @ 02085DE4 0050a0e3
    str      r4, [sp, #0x20]          @ 02085DE8 20408de5
    str      r4, [sp, #0x1c]          @ 02085DEC 1c408de5
    mov      fp, r5                   @ 02085DF0 05b0a0e1
    cmp      r0, #0                   @ 02085DF4 000050e3
    bne      loc_02085E1C             @ 02085DF8 0700001a
    ldr      r0, [sl, #0xa4]          @ 02085DFC a4009ae5
    ldr      r2, [sl, #0xb0]          @ 02085E00 b0209ae5
    ldr      r1, [r0, #0x14]          @ 02085E04 141090e5
    ldr      r0, [r2, #0x1c]          @ 02085E08 1c0092e5
    str      r0, [sp, #0x20]          @ 02085E0C 20008de5
loc_02085E10:
    ldr      r5, [r1, #0x14]          @ 02085E10 145091e5
    ldr      r6, [r1, #0x10]          @ 02085E14 106091e5
    b        loc_02085E6C             @ 02085E18 130000ea
loc_02085E1C:
    cmp      r0, #1                   @ 02085E1C 010050e3
    bne      loc_02085E3C             @ 02085E20 0500001a
    ldr      r0, [sl, #0xa4]          @ 02085E24 a4009ae5
    ldr      r2, [sl, #0xb0]          @ 02085E28 b0209ae5
    ldr      r1, [r0, #0x14]          @ 02085E2C 141090e5
    ldr      r0, [r2, #0x1c]          @ 02085E30 1c0092e5
    str      r0, [sp, #0x1c]          @ 02085E34 1c008de5
    b        loc_02085E10             @ 02085E38 f4ffffea
loc_02085E3C:
    cmp      r0, #2                   @ 02085E3C 020050e3
    bne      loc_02085E60             @ 02085E40 0600001a
    ldr      r0, [sl, #0xa4]          @ 02085E44 a4009ae5
    ldr      r1, [sl, #0xb0]          @ 02085E48 b0109ae5
    ldr      r0, [r0, #0x14]          @ 02085E4C 140090e5
    ldr      r4, [r1, #0x1c]          @ 02085E50 1c4091e5
    ldr      fp, [r0, #0x14]          @ 02085E54 14b090e5
    ldr      r6, [r0, #0x10]          @ 02085E58 106090e5
    b        loc_02085E6C             @ 02085E5C 020000ea
loc_02085E60:
    add      sp, sp, #0x24            @ 02085E60 24d08de2
    mov      r0, r5                   @ 02085E64 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02085E68 f08fbde8
loc_02085E6C:
    ldr      r7, [sl, #0xa8]          @ 02085E6C a8709ae5
    ldrh     r1, [sl, #0x2c]          @ 02085E70 bc12dae1
    ldr      r0, [r7, #0x14]          @ 02085E74 140097e5
    bl       sub_02028BA4             @ 02085E78 498bfeeb
    ldr      r1, [sp, #0x20]          @ 02085E7C 20109de5
    str      r4, [sp]                 @ 02085E80 00408de5
    str      r1, [sp, #4]             @ 02085E84 04108de5
    ldr      r1, [sp, #0x1c]          @ 02085E88 1c109de5
    ldr      r3, [sp, #0x18]          @ 02085E8C 18309de5
    str      r1, [sp, #8]             @ 02085E90 08108de5
    str      r5, [sp, #0xc]           @ 02085E94 0c508de5
    str      fp, [sp, #0x10]          @ 02085E98 10b08de5
    str      r6, [sp, #0x14]          @ 02085E9C 14608de5
    mov      r1, r0                   @ 02085EA0 0010a0e1
    ldr      r2, [r7, #0xc]           @ 02085EA4 0c2097e5
    add      r0, sl, #0x48            @ 02085EA8 48008ae2
    bl       sub_02029FE8             @ 02085EAC 4d90feeb
loc_02085EB0:
    ldrh     r2, [sl, #0x2c]          @ 02085EB0 bc22dae1
    mov      r0, sl                   @ 02085EB4 0a00a0e1
    mov      r1, r8                   @ 02085EB8 0810a0e1
    mov      r4, #0                   @ 02085EBC 0040a0e3
    bl       sub_02085F1C             @ 02085EC0 150000eb
    cmn      sb, #1                   @ 02085EC4 010079e3
    streq    r4, [sl, #0x60]          @ 02085EC8 60408a05
    beq      loc_02085EE4             @ 02085ECC 0400000a
    cmp      sb, #1                   @ 02085ED0 010059e3
    moveq    r0, #1                   @ 02085ED4 0100a003
    streq    r0, [sl, #0x60]          @ 02085ED8 60008a05
    movne    r0, #2                   @ 02085EDC 0200a013
    strne    r0, [sl, #0x60]          @ 02085EE0 60008a15
loc_02085EE4:
    mov      r0, #1                   @ 02085EE4 0100a0e3
    str      r0, [sl, #0x54]          @ 02085EE8 54008ae5
loc_02085EEC:
    add      r0, sl, #0x48            @ 02085EEC 48008ae2
    bl       sub_020292E0             @ 02085EF0 fa8cfeeb
    ldr      r1, [sl, #0x54]          @ 02085EF4 54109ae5
    strh     r0, [sl, #0xba]          @ 02085EF8 ba0bcae1
    ldr      r0, [sl, #0x20]          @ 02085EFC 20009ae5
    cmp      r1, #0                   @ 02085F00 000051e3
    orreq    r0, r0, #0x40            @ 02085F04 40008003
    bicne    r0, r0, #0x40            @ 02085F08 4000c013
    str      r0, [sl, #0x20]          @ 02085F0C 20008ae5
    mov      r0, #1                   @ 02085F10 0100a0e3
    add      sp, sp, #0x24            @ 02085F14 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02085F18 f08fbde8

@ ======================================================================
@ sub_02085F1C  [arm]  addr=0x02085F1C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028BA4, sub_02085F7C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02085F1C:
    .arm
    push     {r4, r5, r6, lr}         @ 02085F1C 70402de9
    mov      r6, r0                   @ 02085F20 0060a0e1
    ldrh     r0, [r6, #0xb8]          @ 02085F24 b80bd6e1
    mov      r5, r1                   @ 02085F28 0150a0e1
    cmp      r2, r0                   @ 02085F2C 000052e1
    subhs    r0, r0, #1               @ 02085F30 01004022
    lslhs    r0, r0, #0x10            @ 02085F34 0008a021
    lsrhs    r2, r0, #0x10            @ 02085F38 2028a021
    ldr      r0, [r6, #0xa8]          @ 02085F3C a80096e5
    mov      r1, r2                   @ 02085F40 0210a0e1
    ldr      r0, [r0, #0x14]          @ 02085F44 140090e5
    bl       sub_02028BA4             @ 02085F48 158bfeeb
    ldrh     r1, [r0]                 @ 02085F4C b010d0e1
    mov      r3, #0                   @ 02085F50 0030a0e3
    mov      r4, r3                   @ 02085F54 0340a0e1
    cmp      r1, #0                   @ 02085F58 000051e3
    bls      sub_02085F7C             @ 02085F5C 0600009a
    ldr      ip, [r0, #0xc]           @ 02085F60 0cc090e5

@ ======================================================================
@ sub_02085F64  [arm]  addr=0x02085F64 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02085F64
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085F64:
    .arm
    add      r2, ip, r4, lsl #3       @ 02085F64 84218ce0
    ldrh     r2, [r2, #4]             @ 02085F68 b420d2e1
    add      r4, r4, #1               @ 02085F6C 014084e2
    cmp      r4, r1                   @ 02085F70 010054e1
    add      r3, r3, r2               @ 02085F74 023083e0
    blo      sub_02085F64             @ 02085F78 f9ffff3a

@ ======================================================================
@ sub_02085F7C  [arm]  addr=0x02085F7C size=0x54  category=unknown
@   - Contains a loop
@   - Calls: sub_02085FD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085F7C:
    .arm
    mov      r4, #0                   @ 02085F7C 0040a0e3
    cmp      r5, #0                   @ 02085F80 000055e3
    movlt    r5, #0                   @ 02085F84 0050a0b3
    cmp      r5, r3                   @ 02085F88 030055e1
    subge    r5, r3, #1               @ 02085F8C 015043a2
    mov      lr, r4                   @ 02085F90 04e0a0e1
    mov      ip, r4                   @ 02085F94 04c0a0e1
    cmp      r1, #0                   @ 02085F98 000051e3
    bls      sub_02085FD0             @ 02085F9C 0b00009a
loc_02085FA0:
    cmp      lr, r5                   @ 02085FA0 05005ee1
    bgt      sub_02085FD0             @ 02085FA4 090000ca
    ldr      r3, [r0, #0xc]           @ 02085FA8 0c3090e5
    add      r2, ip, #1               @ 02085FAC 01208ce2
    add      r3, r3, ip, lsl #3       @ 02085FB0 8c3183e0
    ldrh     r3, [r3, #4]             @ 02085FB4 b430d3e1
    lsl      r2, r2, #0x10            @ 02085FB8 0228a0e1
    mov      r4, lr                   @ 02085FBC 0e40a0e1
    cmp      r1, r2, lsr #16          @ 02085FC0 220851e1
    add      lr, lr, r3               @ 02085FC4 03e08ee0
    lsr      ip, r2, #0x10            @ 02085FC8 22c8a0e1
    bhi      loc_02085FA0             @ 02085FCC f3ffff8a

@ ======================================================================
@ sub_02085FD0  [arm]  addr=0x02085FD0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202A0A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085FD0:
    .arm
    sub      r0, ip, #1               @ 02085FD0 01004ce2
    lsl      r1, r0, #0x10            @ 02085FD4 0018a0e1
    add      r0, r6, #0x48            @ 02085FD8 480086e2
    lsr      r1, r1, #0x10            @ 02085FDC 2118a0e1
    bl       sub_0202A0A4             @ 02085FE0 2f90feeb
    sub      r0, r5, r4               @ 02085FE4 040045e0
    lsl      r0, r0, #0xc             @ 02085FE8 0006a0e1
    str      r0, [r6, #0x58]          @ 02085FEC 580086e5
    mov      r0, #0                   @ 02085FF0 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02085FF4 7080bde8

@ ======================================================================
@ sub_02085FF8  [arm]  addr=0x02085FF8 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079BE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02085FF8:
    .arm
    push     {r4, r5, r6, lr}         @ 02085FF8 70402de9
    mov      r4, r2                   @ 02085FFC 0240a0e1
    ldr      r2, [r4]                 @ 02086000 002094e5
    mov      r6, r0                   @ 02086004 0060a0e1
    mov      r5, r1                   @ 02086008 0150a0e1
    tst      r2, #0x10                @ 0208600C 100012e3
    beq      loc_0208603C             @ 02086010 0900000a
    ldr      r0, [r5, #0x10]          @ 02086014 100095e5
    ldr      r1, [r6]                 @ 02086018 001096e5
    ldr      r2, [r6, #8]             @ 0208601C 082096e5
    bl       sub_02079BE8             @ 02086020 f0ceffeb
    ldr      r1, [r6]                 @ 02086024 001096e5
    str      r0, [r5, #0x10]          @ 02086028 100085e5
    cmp      r1, r0                   @ 0208602C 000051e1
    ldreq    r0, [r4]                 @ 02086030 00009405
    biceq    r0, r0, #0x10            @ 02086034 1000c003
    streq    r0, [r4]                 @ 02086038 00008405
loc_0208603C:
    ldr      r0, [r4]                 @ 0208603C 000094e5
    tst      r0, #0x20                @ 02086040 200010e3
    beq      loc_02086070             @ 02086044 0900000a
    ldr      r0, [r5, #0x14]          @ 02086048 140095e5
    ldr      r1, [r6, #4]             @ 0208604C 041096e5
    ldr      r2, [r6, #0xc]           @ 02086050 0c2096e5
    bl       sub_02079BE8             @ 02086054 e3ceffeb
    ldr      r1, [r6, #4]             @ 02086058 041096e5
    str      r0, [r5, #0x14]          @ 0208605C 140085e5
    cmp      r1, r0                   @ 02086060 000051e1
    ldreq    r0, [r4]                 @ 02086064 00009405
    biceq    r0, r0, #0x20            @ 02086068 2000c003
    streq    r0, [r4]                 @ 0208606C 00008405
loc_02086070:
    ldr      r0, [r4]                 @ 02086070 000094e5
    tst      r0, #0x30                @ 02086074 300010e3
    movne    r0, #1                   @ 02086078 0100a013
    moveq    r0, #0                   @ 0208607C 0000a003
    pop      {r4, r5, r6, pc}         @ 02086080 7080bde8

@ ======================================================================
@ sub_02086084  [arm]  addr=0x02086084 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086084:
    .arm
    cmp      r0, #0                   @ 02086084 000050e3
    moveq    r0, #0                   @ 02086088 0000a003
    bxeq     lr                       @ 0208608C 1eff2f01
    ldr      r1, [r0, #0xa8]          @ 02086090 a81090e5
    cmp      r1, #0                   @ 02086094 000051e3
    ldrne    r1, [r0, #0xa4]          @ 02086098 a4109015
    cmpne    r1, #0                   @ 0208609C 00005113
    ldrne    r0, [r0, #0xac]          @ 020860A0 ac009015
    cmpne    r0, #0                   @ 020860A4 00005013
    moveq    r0, #0                   @ 020860A8 0000a003
    movne    r0, #1                   @ 020860AC 0100a013
    bx       lr                       @ 020860B0 1eff2fe1

@ ======================================================================
@ sub_020860B4  [arm]  addr=0x020860B4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_handle_lookup
@   - Called from 1 known site(s)
@ ======================================================================
sub_020860B4:
    .arm
    push     {r3, lr}                 @ 020860B4 08402de9
    bl       obj_handle_lookup        @ 020860B8 baf8ffeb
    cmp      r0, #0                   @ 020860BC 000050e3
    ldrne    r0, [r0, #0xb0]          @ 020860C0 b0009015
    ldrne    r0, [r0]                 @ 020860C4 00009015
    ldrne    r0, [r0, #0x14]          @ 020860C8 14009015
    moveq    r0, #0                   @ 020860CC 0000a003
    pop      {r3, pc}                 @ 020860D0 0880bde8

@ ======================================================================
@ sub_020860D4  [arm]  addr=0x020860D4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020860D4:
    .arm
    push     {r4, r5, r6, lr}         @ 020860D4 70402de9
    mov      r5, #0                   @ 020860D8 0050a0e3
    mov      r4, #0x24                @ 020860DC 2440a0e3
    mov      r1, r5                   @ 020860E0 0510a0e1
    mov      r2, r4                   @ 020860E4 0420a0e1
    mov      r6, r0                   @ 020860E8 0060a0e1
    bl       mi_cpu_fill8             @ 020860EC a507feeb
    mov      r0, #3                   @ 020860F0 0300a0e3
    sub      r1, r4, #0x25            @ 020860F4 251044e2
    str      r1, [r6, #0xc]           @ 020860F8 0c1086e5
    str      r0, [r6, #8]             @ 020860FC 080086e5
    str      r0, [r6, #0x10]          @ 02086100 100086e5
    strh     r5, [r6, #0x1a]          @ 02086104 ba51c6e1
    strh     r5, [r6, #0x18]          @ 02086108 b851c6e1
    str      r5, [r6, #0x1c]          @ 0208610C 1c5086e5
    str      r5, [r6, #0x14]          @ 02086110 145086e5
    str      r5, [r6, #0x20]          @ 02086114 205086e5
    str      r5, [r6]                 @ 02086118 005086e5
    str      r5, [r6, #4]             @ 0208611C 045086e5
    pop      {r4, r5, r6, pc}         @ 02086120 7080bde8

@ ======================================================================
@ sub_02086124  [arm]  addr=0x02086124 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086124:
    .arm
    push     {r4, r5, r6, lr}         @ 02086124 70402de9
    ldr      r5, [pc, #0x48]          @ 02086128 48509fe5
    mov      r6, #0                   @ 0208612C 0060a0e3
    mov      ip, #0x24                @ 02086130 24c0a0e3

@ ======================================================================
@ sub_02086134  [arm]  addr=0x02086134 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02086134
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086134:
    .arm
    mul      r4, r6, ip               @ 02086134 960c04e0
    ldr      lr, [r5, r4]             @ 02086138 04e095e7
    add      r4, r5, r4               @ 0208613C 044085e0
    cmp      lr, r0                   @ 02086140 00005ee1
    ldreq    lr, [r4, #4]             @ 02086144 04e09405
    cmpeq    lr, r1                   @ 02086148 01005e01
    ldreq    lr, [r4, #8]             @ 0208614C 08e09405
    cmpeq    lr, r2                   @ 02086150 02005e01
    ldreq    lr, [r4, #0x10]          @ 02086154 10e09405
    cmpeq    lr, r3                   @ 02086158 03005e01
    moveq    r0, r4                   @ 0208615C 0400a001
    popeq    {r4, r5, r6, pc}         @ 02086160 7080bd08
    add      r6, r6, #1               @ 02086164 016086e2
    cmp      r6, #0x80                @ 02086168 800056e3
    blt      sub_02086134             @ 0208616C f0ffffba
    mov      r0, #0                   @ 02086170 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02086174 7080bde8
    .word    0x0222EFFC          @ 02086178

@ ======================================================================
@ sub_0208617C  [arm]  addr=0x0208617C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208617C:
    .arm
    push     {r3, lr}                 @ 0208617C 08402de9
    ldr      ip, [pc, #0x2c]          @ 02086180 2cc09fe5
    mov      lr, #0                   @ 02086184 00e0a0e3
    mov      r1, #0x24                @ 02086188 2410a0e3
    mvn      r2, #0                   @ 0208618C 0020e0e3

@ ======================================================================
@ sub_02086190  [arm]  addr=0x02086190 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02086190
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086190:
    .arm
    mla      r0, lr, r1, ip           @ 02086190 9ec120e0
    ldr      r3, [r0, #0xc]           @ 02086194 0c3090e5
    cmp      r3, r2                   @ 02086198 020053e1
    popeq    {r3, pc}                 @ 0208619C 0880bd08
    add      lr, lr, #1               @ 020861A0 01e08ee2
    cmp      lr, #0x80                @ 020861A4 80005ee3
    blt      sub_02086190             @ 020861A8 f8ffffba
    mov      r0, #0                   @ 020861AC 0000a0e3
    pop      {r3, pc}                 @ 020861B0 0880bde8
    .word    0x0222EFFC          @ 020861B4

@ ======================================================================
@ sub_020861B8  [arm]  addr=0x020861B8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020861B8:
    .arm
    push     {r4, r5, r6, lr}         @ 020861B8 70402de9
    ldr      r5, [pc, #0x1c]          @ 020861BC 1c509fe5
    mov      r6, #0                   @ 020861C0 0060a0e3
    mov      r4, #0x24                @ 020861C4 2440a0e3

@ ======================================================================
@ sub_020861C8  [arm]  addr=0x020861C8 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020860D4, sub_020861C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020861C8:
    .arm
    mla      r0, r6, r4, r5           @ 020861C8 965420e0
    bl       sub_020860D4             @ 020861CC c0ffffeb
    add      r6, r6, #1               @ 020861D0 016086e2
    cmp      r6, #0x80                @ 020861D4 800056e3
    blt      sub_020861C8             @ 020861D8 faffffba
    pop      {r4, r5, r6, pc}         @ 020861DC 7080bde8
    .word    0x0222EFFC          @ 020861E0

@ ======================================================================
@ display_020861E4  [arm]  addr=0x020861E4 size=0x200  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - Uses multiply instructions
@   - Calls: sub_02086124, sub_0208617C, divmod_u32, sub_02081430, sub_02081488, sub_02080BA4
@   - Called from 1 known site(s)
@ ======================================================================
display_020861E4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020861E4 f8432de9
    mov      r8, r1                   @ 020861E8 0180a0e1
    ldr      r1, [r8, #0xc]           @ 020861EC 0c1098e5
    mov      sb, r0                   @ 020861F0 0090a0e1
    ldr      r0, [r1, #0xc]           @ 020861F4 0c0091e5
    mov      r1, #1                   @ 020861F8 0110a0e3
    cmp      r0, #0                   @ 020861FC 000050e3
    moveq    r1, #0                   @ 02086200 0010a003
    cmp      r1, #0                   @ 02086204 000051e3
    ldrne    r6, [r0]                 @ 02086208 00609015
    mov      r5, r2                   @ 0208620C 0250a0e1
    moveq    r6, #0                   @ 02086210 0060a003
    cmp      r6, #0                   @ 02086214 000056e3
    ldrbeq   r0, [sb, #5]             @ 02086218 0500d905
    mov      r4, r3                   @ 0208621C 0340a0e1
    cmpeq    r0, #1                   @ 02086220 01005003
    ldreq    r0, [sb, #0x14]          @ 02086224 14009905
    ldreq    r6, [r0, #0x10]          @ 02086228 10609005
    cmp      r6, #0                   @ 0208622C 000056e3
    movne    r7, #0                   @ 02086230 0070a013
    bne      loc_02086250             @ 02086234 0500001a
    mov      r0, sb                   @ 02086238 0900a0e1
    mov      r1, r8                   @ 0208623C 0810a0e1
    mov      r2, r5                   @ 02086240 0520a0e1
    mov      r3, r4                   @ 02086244 0430a0e1
    bl       sub_02086124             @ 02086248 b5ffffeb
    mov      r7, r0                   @ 0208624C 0070a0e1
loc_02086250:
    cmp      r7, #0                   @ 02086250 000057e3
    bne      loc_020863C0             @ 02086254 5900001a
    bl       sub_0208617C             @ 02086258 c7ffffeb
    mov      r7, r0                   @ 0208625C 0070a0e1
    str      sb, [r7]                 @ 02086260 009087e5
    str      r8, [r7, #4]             @ 02086264 048087e5
    str      r5, [r7, #8]             @ 02086268 085087e5
    str      r4, [r7, #0x10]          @ 0208626C 104087e5
    mov      r4, #0                   @ 02086270 0040a0e3
    str      r4, [r7, #0xc]           @ 02086274 0c4087e5
    cmp      r5, #1                   @ 02086278 010055e3
    bhi      loc_02086390             @ 0208627C 4300008a
    cmp      r5, #0                   @ 02086280 000055e3
    moveq    r0, #0x4000000           @ 02086284 0103a003 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldreq    r1, [r0]                 @ 02086288 00109005 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldreq    r0, [pc, #0x140]         @ 0208628C 40019f05
    ldrne    r1, [pc, #0x140]         @ 02086290 40119f15 | HW: Engine B display regs
    ldrne    r0, [pc, #0x138]         @ 02086294 38019f15
    ldrne    r1, [r1]                 @ 02086298 00109115
    movne    r4, #1                   @ 0208629C 0140a013
    and      r2, r1, r0               @ 020862A0 002001e0
    ldr      r1, [pc, #0x130]         @ 020862A4 30119fe5
    cmp      r2, r1                   @ 020862A8 010052e1
    bgt      loc_020862C0             @ 020862AC 030000ca
    bge      loc_020862EC             @ 020862B0 0d0000aa
    cmp      r2, #0x10                @ 020862B4 100052e3
    beq      loc_020862E4             @ 020862B8 0900000a
    b        loc_02086304             @ 020862BC 100000ea
loc_020862C0:
    add      r0, r1, #0x100000        @ 020862C0 010681e2
    cmp      r2, r0                   @ 020862C4 000052e1
    bgt      loc_020862D4             @ 020862C8 010000ca
    beq      loc_020862F4             @ 020862CC 0800000a
    b        loc_02086304             @ 020862D0 0b0000ea
loc_020862D4:
    add      r0, r1, #0x200000        @ 020862D4 020681e2
    cmp      r2, r0                   @ 020862D8 000052e1
    beq      loc_020862FC             @ 020862DC 0600000a
    b        loc_02086304             @ 020862E0 070000ea
loc_020862E4:
    mov      r5, #0x20                @ 020862E4 2050a0e3
    b        loc_02086308             @ 020862E8 060000ea
loc_020862EC:
    mov      r5, #0x40                @ 020862EC 4050a0e3
    b        loc_02086308             @ 020862F0 040000ea
loc_020862F4:
    mov      r5, #0x80                @ 020862F4 8050a0e3
    b        loc_02086308             @ 020862F8 020000ea
loc_020862FC:
    mov      r5, #0x100               @ 020862FC 015ca0e3
    b        loc_02086308             @ 02086300 000000ea
loc_02086304:
    mov      r5, #0                   @ 02086304 0050a0e3
loc_02086308:
    cmp      r6, #0                   @ 02086308 000056e3
    beq      loc_02086328             @ 0208630C 0500000a
    mov      r0, r6                   @ 02086310 0600a0e1
    mov      r1, r5                   @ 02086314 0510a0e1
    bl       divmod_u32               @ 02086318 9577feeb
    strh     r0, [r7, #0x18]          @ 0208631C b801c7e1
    str      r6, [r7, #0x14]          @ 02086320 146087e5
    b        loc_02086350             @ 02086324 090000ea
loc_02086328:
    ldr      r0, [r7]                 @ 02086328 000097e5
    mov      r1, r5                   @ 0208632C 0510a0e1
    ldr      r0, [r0, #0x14]          @ 02086330 140090e5
    ldr      r0, [r0, #0x10]          @ 02086334 100090e5
    bl       divmod_u32               @ 02086338 8d77feeb
    strh     r0, [r7, #0x18]          @ 0208633C b801c7e1
    ldr      r0, [r7]                 @ 02086340 000097e5
    ldr      r0, [r0, #0x14]          @ 02086344 140090e5
    ldr      r0, [r0, #0x10]          @ 02086348 100090e5
    str      r0, [r7, #0x14]          @ 0208634C 140087e5
loc_02086350:
    ldrh     r0, [r7, #0x18]          @ 02086350 b801d7e1
    cmp      r0, #0                   @ 02086354 000050e3
    moveq    r0, #1                   @ 02086358 0100a003
    strheq   r0, [r7, #0x18]          @ 0208635C b801c701
    cmp      r4, #0                   @ 02086360 000054e3
    ldrh     r1, [r7, #0x18]          @ 02086364 b811d7e1
    ldr      r0, [r7, #0x10]          @ 02086368 100097e5
    bne      loc_02086378             @ 0208636C 0100001a
    bl       sub_02081430             @ 02086370 2eecffeb
    b        loc_0208637C             @ 02086374 000000ea
loc_02086378:
    bl       sub_02081488             @ 02086378 42ecffeb
loc_0208637C:
    strh     r0, [r7, #0x1a]          @ 0208637C ba01c7e1
    ldrh     r0, [r7, #0x1a]          @ 02086380 ba01d7e1
    mul      r1, r0, r5               @ 02086384 900501e0
    str      r1, [r7, #0x1c]          @ 02086388 1c1087e5
    b        loc_020863C0             @ 0208638C 0b0000ea
loc_02086390:
    strh     r4, [r7, #0x18]          @ 02086390 b841c7e1
    cmp      r6, #0                   @ 02086394 000056e3
    strne    r6, [r7, #0x14]          @ 02086398 14608715
    ldreq    r0, [r7]                 @ 0208639C 00009705
    ldreq    r0, [r0, #0x14]          @ 020863A0 14009005
    ldreq    r0, [r0, #0x10]          @ 020863A4 10009005
    streq    r0, [r7, #0x14]          @ 020863A8 14008705
    ldr      r0, [pc, #0x2c]          @ 020863AC 2c009fe5
    strh     r0, [r7, #0x1a]          @ 020863B0 ba01c7e1
    ldr      r0, [r7, #0x14]          @ 020863B4 140097e5
    bl       sub_02080BA4             @ 020863B8 f9e9ffeb
    str      r0, [r7, #0x1c]          @ 020863BC 1c0087e5
loc_020863C0:
    ldr      r1, [r7, #0xc]           @ 020863C0 0c1097e5
    mov      r0, r7                   @ 020863C4 0700a0e1
    add      r1, r1, #1               @ 020863C8 011081e2
    str      r1, [r7, #0xc]           @ 020863CC 0c1087e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020863D0 f883bde8
    .word    0x00300010          @ 020863D4
    .word    0x04001000          @ 020863D8 | HW: Engine B display regs
    .word    0x00100010          @ 020863DC
    .word    0x0000FFFF          @ 020863E0

@ ======================================================================
@ display_020863E4  [arm]  addr=0x020863E4 size=0x7C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020814E0, display_02086460, sub_0208151C, display_0208655C, sub_02080BE0, display_0208665C, sub_020860D4
@   - Called from 1 known site(s)
@ ======================================================================
display_020863E4:
    .arm
    push     {r4, lr}                 @ 020863E4 10402de9
    mov      r4, r0                   @ 020863E8 0040a0e1
    ldr      r0, [r4, #0xc]           @ 020863EC 0c0094e5
    subs     r0, r0, #1               @ 020863F0 010050e2
    str      r0, [r4, #0xc]           @ 020863F4 0c0084e5
    bne      loc_02086458             @ 020863F8 1600001a
    ldr      r0, [r4, #8]             @ 020863FC 080094e5
    cmp      r0, #1                   @ 02086400 010050e3
    bhi      loc_02086440             @ 02086404 0d00008a
    cmp      r0, #0                   @ 02086408 000050e3
    ldrh     r1, [r4, #0x1a]          @ 0208640C ba11d4e1
    ldr      r0, [r4, #0x10]          @ 02086410 100094e5
    bne      loc_0208642C             @ 02086414 0400001a
    bl       sub_020814E0             @ 02086418 30ecffeb
    ldrh     r1, [r4, #0x1a]          @ 0208641C ba11d4e1
    ldr      r0, [r4, #0x10]          @ 02086420 100094e5
    bl       display_02086460         @ 02086424 0d0000eb
    b        loc_02086450             @ 02086428 080000ea
loc_0208642C:
    bl       sub_0208151C             @ 0208642C 3aecffeb
    ldrh     r1, [r4, #0x1a]          @ 02086430 ba11d4e1
    ldr      r0, [r4, #0x10]          @ 02086434 100094e5
    bl       display_0208655C         @ 02086438 470000eb
    b        loc_02086450             @ 0208643C 030000ea
loc_02086440:
    ldr      r0, [r4, #0x1c]          @ 02086440 1c0094e5
    bl       sub_02080BE0             @ 02086444 e5e9ffeb
    ldr      r0, [r4, #0x1c]          @ 02086448 1c0094e5
    bl       display_0208665C         @ 0208644C 820000eb
loc_02086450:
    mov      r0, r4                   @ 02086450 0400a0e1
    bl       sub_020860D4             @ 02086454 1effffeb
loc_02086458:
    mov      r0, #1                   @ 02086458 0100a0e3
    pop      {r4, pc}                 @ 0208645C 1080bde8

@ ======================================================================
@ display_02086460  [arm]  addr=0x02086460 size=0x94  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_02086460:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02086460 f84f2de9
    mov      r3, #0x4000000           @ 02086464 0133a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r2, [pc, #0xe4]          @ 02086468 e4209fe5
    ldr      r4, [r3]                 @ 0208646C 004093e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    sub      r3, r2, #0x200000        @ 02086470 023642e2
    and      r4, r4, r2               @ 02086474 024004e0
    mov      sl, r0                   @ 02086478 00a0a0e1
    mov      sb, r1                   @ 0208647C 0190a0e1
    cmp      r4, r3                   @ 02086480 030054e1
    bgt      loc_020864A0             @ 02086484 050000ca
    mov      r0, r3                   @ 02086488 0300a0e1
    cmp      r4, r0                   @ 0208648C 000054e1
    bge      loc_020864C8             @ 02086490 0c0000aa
    cmp      r4, #0x10                @ 02086494 100054e3
    beq      loc_020864C0             @ 02086498 0800000a
    b        loc_020864E0             @ 0208649C 0f0000ea
loc_020864A0:
    sub      r0, r2, #0x100000        @ 020864A0 010642e2
    cmp      r4, r0                   @ 020864A4 000054e1
    bgt      loc_020864B4             @ 020864A8 010000ca
    beq      loc_020864D0             @ 020864AC 0700000a
    b        loc_020864E0             @ 020864B0 0a0000ea
loc_020864B4:
    cmp      r4, r2                   @ 020864B4 020054e1
    beq      loc_020864D8             @ 020864B8 0600000a
    b        loc_020864E0             @ 020864BC 070000ea
loc_020864C0:
    mov      r8, #0x20                @ 020864C0 2080a0e3
    b        loc_020864E4             @ 020864C4 060000ea
loc_020864C8:
    mov      r8, #0x40                @ 020864C8 4080a0e3
    b        loc_020864E4             @ 020864CC 040000ea
loc_020864D0:
    mov      r8, #0x80                @ 020864D0 8080a0e3
    b        loc_020864E4             @ 020864D4 020000ea
loc_020864D8:
    mov      r8, #0x100               @ 020864D8 018ca0e3
    b        loc_020864E4             @ 020864DC 000000ea
loc_020864E0:
    mov      r8, #0                   @ 020864E0 0080a0e3
loc_020864E4:
    ldr      r5, [pc, #0x6c]          @ 020864E4 6c509fe5
    mov      r6, #0                   @ 020864E8 0060a0e3
    mov      r4, #1                   @ 020864EC 0140a0e3
    mov      fp, #0x24                @ 020864F0 24b0a0e3

@ ======================================================================
@ sub_020864F4  [arm]  addr=0x020864F4 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02086544, sub_02081430
@   - Called from 1 known site(s)
@ ======================================================================
sub_020864F4:
    .arm
    mla      r7, r6, fp, r5           @ 020864F4 965b27e0
    ldr      r0, [r7, #8]             @ 020864F8 080097e5
    cmp      r0, #0                   @ 020864FC 000050e3
    bne      sub_02086544             @ 02086500 0f00001a
    ldrh     r1, [r7, #0x1a]          @ 02086504 ba11d7e1
    cmp      r1, #0                   @ 02086508 000051e3
    beq      sub_02086544             @ 0208650C 0c00000a
    ldr      r0, [r7, #0x10]          @ 02086510 100097e5
    cmp      r0, sl                   @ 02086514 0a0050e1
    bne      sub_02086544             @ 02086518 0900001a
    cmp      r1, sb                   @ 0208651C 090051e1
    bls      sub_02086544             @ 02086520 0700009a
    ldrh     r1, [r7, #0x18]          @ 02086524 b811d7e1
    mov      r0, sl                   @ 02086528 0a00a0e1
    bl       sub_02081430             @ 0208652C bfebffeb
    strh     r0, [r7, #0x1a]          @ 02086530 ba01c7e1
    ldrh     r0, [r7, #0x1a]          @ 02086534 ba01d7e1
    mul      r1, r0, r8               @ 02086538 900801e0
    str      r1, [r7, #0x1c]          @ 0208653C 1c1087e5
    str      r4, [r7, #0x20]          @ 02086540 204087e5

@ ======================================================================
@ sub_02086544  [arm]  addr=0x02086544 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020864F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086544:
    .arm
    add      r6, r6, #1               @ 02086544 016086e2
    cmp      r6, #0x80                @ 02086548 800056e3
    blt      sub_020864F4             @ 0208654C e8ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02086550 f88fbde8
    .word    0x00300010          @ 02086554
    .word    0x0222EFFC          @ 02086558

@ ======================================================================
@ display_0208655C  [arm]  addr=0x0208655C size=0x94  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_0208655C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0208655C f84f2de9
    ldr      r3, [pc, #0xe8]          @ 02086560 e8309fe5 | HW: Engine B display regs
    ldr      r2, [pc, #0xe8]          @ 02086564 e8209fe5
    ldr      r4, [r3]                 @ 02086568 004093e5 | HW: Engine B display regs
    sub      r3, r2, #0x200000        @ 0208656C 023642e2
    and      r4, r4, r2               @ 02086570 024004e0
    mov      sl, r0                   @ 02086574 00a0a0e1
    mov      sb, r1                   @ 02086578 0190a0e1
    cmp      r4, r3                   @ 0208657C 030054e1
    bgt      loc_0208659C             @ 02086580 050000ca
    mov      r0, r3                   @ 02086584 0300a0e1
    cmp      r4, r0                   @ 02086588 000054e1
    bge      loc_020865C4             @ 0208658C 0c0000aa
    cmp      r4, #0x10                @ 02086590 100054e3
    beq      loc_020865BC             @ 02086594 0800000a
    b        loc_020865DC             @ 02086598 0f0000ea
loc_0208659C:
    sub      r0, r2, #0x100000        @ 0208659C 010642e2
    cmp      r4, r0                   @ 020865A0 000054e1
    bgt      loc_020865B0             @ 020865A4 010000ca
    beq      loc_020865CC             @ 020865A8 0700000a
    b        loc_020865DC             @ 020865AC 0a0000ea
loc_020865B0:
    cmp      r4, r2                   @ 020865B0 020054e1
    beq      loc_020865D4             @ 020865B4 0600000a
    b        loc_020865DC             @ 020865B8 070000ea
loc_020865BC:
    mov      r8, #0x20                @ 020865BC 2080a0e3
    b        loc_020865E0             @ 020865C0 060000ea
loc_020865C4:
    mov      r8, #0x40                @ 020865C4 4080a0e3
    b        loc_020865E0             @ 020865C8 040000ea
loc_020865CC:
    mov      r8, #0x80                @ 020865CC 8080a0e3
    b        loc_020865E0             @ 020865D0 020000ea
loc_020865D4:
    mov      r8, #0x100               @ 020865D4 018ca0e3
    b        loc_020865E0             @ 020865D8 000000ea
loc_020865DC:
    mov      r8, #0                   @ 020865DC 0080a0e3
loc_020865E0:
    ldr      r5, [pc, #0x70]          @ 020865E0 70509fe5
    mov      r6, #0                   @ 020865E4 0060a0e3
    mov      r4, #1                   @ 020865E8 0140a0e3
    mov      fp, #0x24                @ 020865EC 24b0a0e3

@ ======================================================================
@ sub_020865F0  [arm]  addr=0x020865F0 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02086640, sub_02081488
@   - Called from 1 known site(s)
@ ======================================================================
sub_020865F0:
    .arm
    mla      r7, r6, fp, r5           @ 020865F0 965b27e0
    ldr      r0, [r7, #8]             @ 020865F4 080097e5
    cmp      r0, #1                   @ 020865F8 010050e3
    bne      sub_02086640             @ 020865FC 0f00001a
    ldrh     r1, [r7, #0x1a]          @ 02086600 ba11d7e1
    cmp      r1, #0                   @ 02086604 000051e3
    beq      sub_02086640             @ 02086608 0c00000a
    ldr      r0, [r7, #0x10]          @ 0208660C 100097e5
    cmp      r0, sl                   @ 02086610 0a0050e1
    bne      sub_02086640             @ 02086614 0900001a
    cmp      r1, sb                   @ 02086618 090051e1
    bls      sub_02086640             @ 0208661C 0700009a
    ldrh     r1, [r7, #0x18]          @ 02086620 b811d7e1
    mov      r0, sl                   @ 02086624 0a00a0e1
    bl       sub_02081488             @ 02086628 96ebffeb
    strh     r0, [r7, #0x1a]          @ 0208662C ba01c7e1
    ldrh     r0, [r7, #0x1a]          @ 02086630 ba01d7e1
    mul      r1, r0, r8               @ 02086634 900801e0
    str      r1, [r7, #0x1c]          @ 02086638 1c1087e5
    str      r4, [r7, #0x20]          @ 0208663C 204087e5

@ ======================================================================
@ sub_02086640  [arm]  addr=0x02086640 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020865F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086640:
    .arm
    add      r6, r6, #1               @ 02086640 016086e2
    cmp      r6, #0x80                @ 02086644 800056e3
    blt      sub_020865F0             @ 02086648 e8ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0208664C f88fbde8
    .word    0x04001000          @ 02086650 | HW: Engine B display regs
    .word    0x00300010          @ 02086654
    .word    0x0222EFFC          @ 02086658

@ ======================================================================
@ display_0208665C  [arm]  addr=0x0208665C size=0x20  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
display_0208665C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0208665C f8432de9
    ldr      r1, [pc, #0x58]          @ 02086660 58109fe5 | HW: Engine B display regs
    mov      r7, r0                   @ 02086664 0070a0e1
    ldr      r0, [r1]                 @ 02086668 000091e5 | HW: Engine B display regs
    ldr      r4, [pc, #0x50]          @ 0208666C 50409fe5
    mov      r5, #0                   @ 02086670 0050a0e3
    mov      sb, #1                   @ 02086674 0190a0e3
    mov      r8, #0x24                @ 02086678 2480a0e3

@ ======================================================================
@ sub_0208667C  [arm]  addr=0x0208667C size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020866B0, sub_02080BA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208667C:
    .arm
    mla      r6, r5, r8, r4           @ 0208667C 954826e0
    ldr      r0, [r6, #8]             @ 02086680 080096e5
    cmp      r0, #2                   @ 02086684 020050e3
    bne      sub_020866B0             @ 02086688 0800001a
    ldr      r0, [r6, #0x1c]          @ 0208668C 1c0096e5
    cmp      r0, #0                   @ 02086690 000050e3
    beq      sub_020866B0             @ 02086694 0500000a
    cmp      r0, r7                   @ 02086698 070050e1
    bls      sub_020866B0             @ 0208669C 0300009a
    ldr      r0, [r6, #0x14]          @ 020866A0 140096e5
    bl       sub_02080BA4             @ 020866A4 3ee9ffeb
    str      r0, [r6, #0x1c]          @ 020866A8 1c0086e5
    str      sb, [r6, #0x20]          @ 020866AC 209086e5

@ ======================================================================
@ sub_020866B0  [arm]  addr=0x020866B0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208667C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020866B0:
    .arm
    add      r5, r5, #1               @ 020866B0 015085e2
    cmp      r5, #0x80                @ 020866B4 800055e3
    blt      sub_0208667C             @ 020866B8 efffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020866BC f883bde8
    .word    0x04001000          @ 020866C0 | HW: Engine B display regs
    .word    0x0222EFFC          @ 020866C4

@ ======================================================================
@ sub_020866C8  [arm]  addr=0x020866C8 size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020866C8:
    .arm
    ldrh     r1, [r0, #0x1c]          @ 020866C8 bc11d0e1
    cmp      r1, #0x40                @ 020866CC 400051e3
    bgt      loc_020866FC             @ 020866D0 090000ca
    bge      loc_02086738             @ 020866D4 170000aa
    cmp      r1, #0x10                @ 020866D8 100051e3
    bgt      loc_020866F0             @ 020866DC 030000ca
    bge      loc_02086730             @ 020866E0 120000aa
    cmp      r1, #8                   @ 020866E4 080051e3
    moveq    r0, #0                   @ 020866E8 0000a003
    bx       lr                       @ 020866EC 1eff2fe1
loc_020866F0:
    cmp      r1, #0x20                @ 020866F0 200051e3
    moveq    r0, #2                   @ 020866F4 0200a003
    bx       lr                       @ 020866F8 1eff2fe1
loc_020866FC:
    cmp      r1, #0x100               @ 020866FC 010c51e3
    bgt      loc_02086714             @ 02086700 030000ca
    bge      loc_02086740             @ 02086704 0d0000aa
    cmp      r1, #0x80                @ 02086708 800051e3
    moveq    r0, #4                   @ 0208670C 0400a003
    bx       lr                       @ 02086710 1eff2fe1
loc_02086714:
    cmp      r1, #0x200               @ 02086714 020c51e3
    bgt      loc_02086724             @ 02086718 010000ca
    moveq    r0, #6                   @ 0208671C 0600a003
    bx       lr                       @ 02086720 1eff2fe1
loc_02086724:
    cmp      r1, #0x400               @ 02086724 010b51e3
    moveq    r0, #7                   @ 02086728 0700a003
    bx       lr                       @ 0208672C 1eff2fe1
loc_02086730:
    mov      r0, #1                   @ 02086730 0100a0e3
    bx       lr                       @ 02086734 1eff2fe1
loc_02086738:
    mov      r0, #3                   @ 02086738 0300a0e3
    bx       lr                       @ 0208673C 1eff2fe1
loc_02086740:
    mov      r0, #5                   @ 02086740 0500a0e3
    bx       lr                       @ 02086744 1eff2fe1

@ ======================================================================
@ sub_02086748  [arm]  addr=0x02086748 size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086748:
    .arm
    ldrh     r1, [r0, #0x1e]          @ 02086748 be11d0e1
    cmp      r1, #0x40                @ 0208674C 400051e3
    bgt      loc_0208677C             @ 02086750 090000ca
    bge      loc_020867B8             @ 02086754 170000aa
    cmp      r1, #0x10                @ 02086758 100051e3
    bgt      loc_02086770             @ 0208675C 030000ca
    bge      loc_020867B0             @ 02086760 120000aa
    cmp      r1, #8                   @ 02086764 080051e3
    moveq    r0, #0                   @ 02086768 0000a003
    bx       lr                       @ 0208676C 1eff2fe1
loc_02086770:
    cmp      r1, #0x20                @ 02086770 200051e3
    moveq    r0, #2                   @ 02086774 0200a003
    bx       lr                       @ 02086778 1eff2fe1
loc_0208677C:
    cmp      r1, #0x100               @ 0208677C 010c51e3
    bgt      loc_02086794             @ 02086780 030000ca
    bge      loc_020867C0             @ 02086784 0d0000aa
    cmp      r1, #0x80                @ 02086788 800051e3
    moveq    r0, #4                   @ 0208678C 0400a003
    bx       lr                       @ 02086790 1eff2fe1
loc_02086794:
    cmp      r1, #0x200               @ 02086794 020c51e3
    bgt      loc_020867A4             @ 02086798 010000ca
    moveq    r0, #6                   @ 0208679C 0600a003
    bx       lr                       @ 020867A0 1eff2fe1
loc_020867A4:
    cmp      r1, #0x400               @ 020867A4 010b51e3
    moveq    r0, #7                   @ 020867A8 0700a003
    bx       lr                       @ 020867AC 1eff2fe1
loc_020867B0:
    mov      r0, #1                   @ 020867B0 0100a0e3
    bx       lr                       @ 020867B4 1eff2fe1
loc_020867B8:
    mov      r0, #3                   @ 020867B8 0300a0e3
    bx       lr                       @ 020867BC 1eff2fe1
loc_020867C0:
    mov      r0, #5                   @ 020867C0 0500a0e3
    bx       lr                       @ 020867C4 1eff2fe1

@ ======================================================================
@ sub_020867C8  [arm]  addr=0x020867C8 size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020867C8:
    .arm
    ldr      r0, [r0, #0x14]          @ 020867C8 140090e5
    cmp      r0, #6                   @ 020867CC 060050e3
    addls    pc, pc, r0, lsl #2       @ 020867D0 00f18f90
    b        loc_020867F4             @ 020867D4 060000ea
    .word    0xEA000008          @ 020867D8
    .word    0xEA000009          @ 020867DC
    .word    0xEA00000A          @ 020867E0
    .word    0xEA00000B          @ 020867E4
    .word    0xEA00000C          @ 020867E8
    .word    0xEA00000D          @ 020867EC
    .word    0xEA00000E          @ 020867F0
loc_020867F4:
    cmp      r0, #0xff                @ 020867F4 ff0050e3
    beq      loc_02086838             @ 020867F8 0e00000a
    b        loc_02086840             @ 020867FC 0f0000ea
    .word    0xE3A00002          @ 02086800
    .word    0xE12FFF1E          @ 02086804
    .word    0xE3A00006          @ 02086808
    .word    0xE12FFF1E          @ 0208680C
    .word    0xE3A00003          @ 02086810
    .word    0xE12FFF1E          @ 02086814
    .word    0xE3A00001          @ 02086818
    .word    0xE12FFF1E          @ 0208681C
    .word    0xE3A00004          @ 02086820
    .word    0xE12FFF1E          @ 02086824
    .word    0xE3A00005          @ 02086828
    .word    0xE12FFF1E          @ 0208682C
    .word    0xE3A00007          @ 02086830
    .word    0xE12FFF1E          @ 02086834
loc_02086838:
    mov      r0, #0                   @ 02086838 0000a0e3
    bx       lr                       @ 0208683C 1eff2fe1
loc_02086840:
    mov      r0, #0                   @ 02086840 0000a0e3
    bx       lr                       @ 02086844 1eff2fe1

@ ======================================================================
@ sub_02086848  [arm]  addr=0x02086848 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_02086848:
    .arm
    ldr      r1, [pc, #0x24]          @ 02086848 24109fe5
    ldr      r1, [r1]                 @ 0208684C 001091e5
    cmp      r1, #0                   @ 02086850 000051e3
    moveq    r0, #0                   @ 02086854 0000a003
    bxeq     lr                       @ 02086858 1eff2f01
    cmp      r0, #8                   @ 0208685C 080050e3
    ldrlo    r2, [pc, #0x10]          @ 02086860 10209f35
    movhs    r0, #0                   @ 02086864 0000a023
    movlo    r1, #0xb4                @ 02086868 b410a033
    mlalo    r0, r1, r0, r2           @ 0208686C 91202030
    bx       lr                       @ 02086870 1eff2fe1
    .word    0x022301FC          @ 02086874
    .word    0x0223020C          @ 02086878

@ ======================================================================
@ sub_0208687C  [arm]  addr=0x0208687C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0208687C:
    .arm
    ldr      r3, [pc, #0x2c]          @ 0208687C 2c309fe5
    mov      ip, #0                   @ 02086880 00c0a0e3
    mov      r0, #0xb4                @ 02086884 b400a0e3

@ ======================================================================
@ sub_02086888  [arm]  addr=0x02086888 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02086888
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086888:
    .arm
    mul      r2, ip, r0               @ 02086888 9c0002e0
    ldr      r1, [r3, r2]             @ 0208688C 021093e7
    cmp      r1, #0                   @ 02086890 000051e3
    addeq    r0, r3, r2               @ 02086894 02008300
    bxeq     lr                       @ 02086898 1eff2f01
    add      ip, ip, #1               @ 0208689C 01c08ce2
    cmp      ip, #8                   @ 020868A0 08005ce3
    blt      sub_02086888             @ 020868A4 f7ffffba
    mov      r0, #0                   @ 020868A8 0000a0e3
    bx       lr                       @ 020868AC 1eff2fe1
    .word    0x0223020C          @ 020868B0

@ ======================================================================
@ sub_020868B4  [arm]  addr=0x020868B4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020868B4:
    .arm
    ldr      ip, [pc, #8]             @ 020868B4 08c09fe5 | func pointer
    mov      r1, #0                   @ 020868B8 0010a0e3
    mov      r2, #0xb4                @ 020868BC b420a0e3
    bx       ip                       @ 020868C0 1cff2fe1
    .word    0x02007F88          @ 020868C4 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020868C8  [arm]  addr=0x020868C8 size=0x90  category=unknown
@   - References strings: "P2D_DATA.PAK"
@   - Calls: sub_02004604, sub_0200461C, fs_lookup_path, mi_cpu_fill8, task_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_020868C8:
    .arm
    push     {r4, lr}                 @ 020868C8 10402de9
    ldr      r4, [pc, #0x68]          @ 020868CC 68409fe5
    ldr      r0, [r4]                 @ 020868D0 000094e5
    cmp      r0, #0                   @ 020868D4 000050e3
    popne    {r4, pc}                 @ 020868D8 1080bd18
    bl       sub_02004604             @ 020868DC 48f7fdeb
    cmp      r0, #0                   @ 020868E0 000050e3
    popeq    {r4, pc}                 @ 020868E4 1080bd08
    bl       sub_0200461C             @ 020868E8 4bf7fdeb
    cmp      r0, #0                   @ 020868EC 000050e3
    popeq    {r4, pc}                 @ 020868F0 1080bd08
    ldr      r0, [pc, #0x44]          @ 020868F4 44009fe5 | string "P2D_DATA.PAK"
    ldr      r1, [pc, #0x44]          @ 020868F8 44109fe5
    bl       fs_lookup_path           @ 020868FC 090e00eb
    ldr      r0, [pc, #0x40]          @ 02086900 40009fe5
    mov      r1, #0                   @ 02086904 0010a0e3
    mov      r2, #0x5a0               @ 02086908 5a2ea0e3
    bl       mi_cpu_fill8             @ 0208690C 9d05feeb
    ldr      r0, [pc, #0x34]          @ 02086910 34009fe5 | ptr 0x02086E10
    ldr      r1, [pc, #0x34]          @ 02086914 34109fe5
    bl       task_create              @ 02086918 c3c9ffeb
    ldr      r1, [r0, #0x14]          @ 0208691C 141090e5
    ldr      r0, [pc, #0x2c]          @ 02086920 2c009fe5 | func pointer
    str      r1, [r4]                 @ 02086924 001084e5
    mov      r1, #0x500               @ 02086928 051ca0e3
    bl       task_create              @ 0208692C bec9ffeb
    ldr      r0, [r0, #0x14]          @ 02086930 140090e5
    str      r0, [r4, #4]             @ 02086934 040084e5
    pop      {r4, pc}                 @ 02086938 1080bde8
    .word    0x022301FC          @ 0208693C
    .word    0x02151BE4          @ 02086940 | ptr to string "P2D_DATA.PAK"
    .word    0x02230204          @ 02086944
    .word    0x0223020C          @ 02086948
    .word    0x02086E10          @ 0208694C
    .word    0x00000223          @ 02086950
    .word    0x02086E14          @ 02086954 | func pointer -> gx3d_02086E14

@ ======================================================================
@ sub_02086958  [arm]  addr=0x02086958 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079128, mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086958:
    .arm
    push     {r3, r4, r5, lr}         @ 02086958 38402de9
    ldr      r4, [pc, #0x34]          @ 0208695C 34409fe5
    ldr      r0, [r4]                 @ 02086960 000094e5
    cmp      r0, #0                   @ 02086964 000050e3
    popeq    {r3, r4, r5, pc}         @ 02086968 3880bd08
    bl       sub_02079128             @ 0208696C edc9ffeb
    mov      r5, #0                   @ 02086970 0050a0e3
    str      r5, [r4]                 @ 02086974 005084e5
    ldr      r0, [r4, #4]             @ 02086978 040094e5
    bl       sub_02079128             @ 0208697C e9c9ffeb
    ldr      r0, [pc, #0x14]          @ 02086980 14009fe5
    mov      r1, r5                   @ 02086984 0510a0e1
    mov      r2, #0x5a0               @ 02086988 5a2ea0e3
    str      r5, [r4, #4]             @ 0208698C 045084e5
    bl       mi_cpu_fill8             @ 02086990 7c05feeb
    pop      {r3, r4, r5, pc}         @ 02086994 3880bde8
    .word    0x022301FC          @ 02086998
    .word    0x0223020C          @ 0208699C

@ ======================================================================
@ sub_020869A0  [arm]  addr=0x020869A0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020869D0, sub_020869D8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020869A0:
    .arm
    push     {r3, lr}                 @ 020869A0 08402de9
    ldr      r1, [pc, #0x3c]          @ 020869A4 3c109fe5
    mov      r2, r0                   @ 020869A8 0020a0e1
    ldr      r0, [r1]                 @ 020869AC 000091e5
    cmp      r0, #0                   @ 020869B0 000050e3
    moveq    r0, #0                   @ 020869B4 0000a003
    popeq    {r3, pc}                 @ 020869B8 0880bd08
    cmp      r2, #0                   @ 020869BC 000052e3
    blt      sub_020869D0             @ 020869C0 020000ba
    ldr      r0, [pc, #0x20]          @ 020869C4 20009fe5
    cmp      r2, r0                   @ 020869C8 000052e1
    blt      sub_020869D8             @ 020869CC 010000ba

@ ======================================================================
@ sub_020869D0  [arm]  addr=0x020869D0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020869D0:
    .arm
    mov      r0, #0                   @ 020869D0 0000a0e3
    pop      {r3, pc}                 @ 020869D4 0880bde8

@ ======================================================================
@ sub_020869D8  [arm]  addr=0x020869D8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208A23C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020869D8:
    .arm
    ldr      r0, [pc, #0x10]          @ 020869D8 10009fe5
    ldm      r0, {r0, r1}             @ 020869DC 030090e8
    bl       sub_0208A23C             @ 020869E0 150e00eb
    pop      {r3, pc}                 @ 020869E4 0880bde8
    .word    0x022301FC          @ 020869E8
    .word    0x000002ED          @ 020869EC
    .word    0x02230204          @ 020869F0

@ ======================================================================
@ sub_020869F4  [arm]  addr=0x020869F4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020869F4:
    .arm
    push     {r4, lr}                 @ 020869F4 10402de9
    ldr      r1, [pc, #0x34]          @ 020869F8 34109fe5
    mov      r4, r0                   @ 020869FC 0040a0e1
    ldr      r0, [r1]                 @ 02086A00 000091e5
    cmp      r0, #0                   @ 02086A04 000050e3
    moveq    r0, #0                   @ 02086A08 0000a003
    popeq    {r4, pc}                 @ 02086A0C 1080bd08
    cmp      r4, #0                   @ 02086A10 000054e3
    beq      loc_02086A1C             @ 02086A14 0000000a
    bl       alloc_count_dec          @ 02086A18 c4cdffeb
loc_02086A1C:
    ldr      r0, [pc, #0x14]          @ 02086A1C 14009fe5
    mov      r1, r4                   @ 02086A20 0410a0e1
    ldr      r0, [r0]                 @ 02086A24 000090e5
    bl       heap_free                @ 02086A28 3387feeb
    mov      r0, #1                   @ 02086A2C 0100a0e3
    pop      {r4, pc}                 @ 02086A30 1080bde8
    .word    0x022301FC          @ 02086A34
    .word    0x02173614          @ 02086A38

@ ======================================================================
@ sub_02086A3C  [arm]  addr=0x02086A3C size=0x23C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0208687C, sub_02079380, sub_020289E0, sub_02079B40, gx3d_02086EF8, sub_020871CC, sub_020868B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086A3C:
    .arm
    push     {r3, r4, r5, lr}         @ 02086A3C 38402de9
    sub      sp, sp, #8               @ 02086A40 08d04de2
    ldr      r1, [pc, #0x220]         @ 02086A44 20129fe5
    mov      r5, r0                   @ 02086A48 0050a0e1
    ldr      r0, [r1]                 @ 02086A4C 000091e5
    cmp      r0, #0                   @ 02086A50 000050e3
    addeq    sp, sp, #8               @ 02086A54 08d08d02
    mvneq    r0, #0                   @ 02086A58 0000e003
    popeq    {r3, r4, r5, pc}         @ 02086A5C 3880bd08
    cmp      r5, #0                   @ 02086A60 000055e3
    addeq    sp, sp, #8               @ 02086A64 08d08d02
    mvneq    r0, #0                   @ 02086A68 0000e003
    popeq    {r3, r4, r5, pc}         @ 02086A6C 3880bd08
    bl       sub_0208687C             @ 02086A70 81ffffeb
    movs     r4, r0                   @ 02086A74 0040b0e1
    addeq    sp, sp, #8               @ 02086A78 08d08d02
    mvneq    r0, #0                   @ 02086A7C 0000e003
    popeq    {r3, r4, r5, pc}         @ 02086A80 3880bd08
    ldr      r1, [r4]                 @ 02086A84 001094e5
    ldrb     r0, [r5, #0x18]          @ 02086A88 1800d5e5
    orr      r3, r1, #1               @ 02086A8C 013081e3
    ldr      r2, [r5, #0x10]          @ 02086A90 102095e5
    and      r0, r0, #0x3f            @ 02086A94 3f0000e2
    str      r3, [r4]                 @ 02086A98 003084e5
    lsl      r2, r2, #0xc             @ 02086A9C 0226a0e1
    lsl      r0, r0, #0xc             @ 02086AA0 0006a0e1
    ldr      r1, [r5, #0x14]          @ 02086AA4 141095e5
    str      r2, [r4, #4]             @ 02086AA8 042084e5
    lsl      r2, r1, #0xc             @ 02086AAC 0126a0e1
    str      r2, [r4, #8]             @ 02086AB0 082084e5
    rsb      r0, r0, #0               @ 02086AB4 000060e2
    str      r0, [r4, #0xc]           @ 02086AB8 0c0084e5
    ldrh     r3, [r5, #0xc]           @ 02086ABC bc30d5e1
    ldrb     r1, [r5, #0x1c]          @ 02086AC0 1c10d5e5
    ldrh     r2, [r5, #0xe]           @ 02086AC4 be20d5e1
    strh     r3, [r4, #0x10]          @ 02086AC8 b031c4e1
    ldrsh    r0, [r5, #4]             @ 02086ACC f400d5e1
    strh     r2, [r4, #0x12]          @ 02086AD0 b221c4e1
    ldrsh    r2, [r5, #6]             @ 02086AD4 f620d5e1
    strh     r0, [r4, #0x14]          @ 02086AD8 b401c4e1
    ldrsh    r0, [r5, #8]             @ 02086ADC f800d5e1
    strh     r2, [r4, #0x16]          @ 02086AE0 b621c4e1
    ldrsh    r2, [r5, #0xa]           @ 02086AE4 fa20d5e1
    strh     r0, [r4, #0x18]          @ 02086AE8 b801c4e1
    ldrh     r0, [r5, #0x1a]          @ 02086AEC ba01d5e1
    strh     r2, [r4, #0x1a]          @ 02086AF0 ba21c4e1
    cmp      r1, #0x1f                @ 02086AF4 1f0051e3
    strh     r0, [r4, #0x1c]          @ 02086AF8 bc01c4e1
    strb     r1, [r4, #0x1e]          @ 02086AFC 1e10c4e5
    movhs    r0, #0x1f                @ 02086B00 1f00a023
    strbhs   r0, [r4, #0x1e]          @ 02086B04 1e00c425
    bhs      loc_02086B18             @ 02086B08 0200002a
    cmp      r1, #0                   @ 02086B0C 000051e3
    moveq    r0, #0                   @ 02086B10 0000a003
    strbeq   r0, [r4, #0x1e]          @ 02086B14 1e00c405
loc_02086B18:
    ldr      r1, [r5]                 @ 02086B18 001095e5
    add      r0, r4, #0x28            @ 02086B1C 280084e2
    str      r1, [r4, #0x24]          @ 02086B20 241084e5
    bl       sub_02079380             @ 02086B24 15caffeb
    mov      r5, #0                   @ 02086B28 0050a0e3
    mov      r1, r5                   @ 02086B2C 0510a0e1
    add      r0, r4, #0x28            @ 02086B30 280084e2
    bl       sub_020289E0             @ 02086B34 a987feeb
    str      r0, [r4, #0x90]          @ 02086B38 900084e5
    add      r0, r4, #0x28            @ 02086B3C 280084e2
    mov      r1, #1                   @ 02086B40 0110a0e3
    bl       sub_020289E0             @ 02086B44 a587feeb
    str      r0, [r4, #0x94]          @ 02086B48 940084e5
    add      r0, r4, #0x28            @ 02086B4C 280084e2
    mov      r1, #2                   @ 02086B50 0210a0e3
    bl       sub_020289E0             @ 02086B54 a187feeb
    add      r3, sp, #0               @ 02086B58 00308de2
    str      r0, [r4, #0x98]          @ 02086B5C 980084e5
    ldr      r1, [r4, #0x90]          @ 02086B60 901094e5
    ldrsh    r0, [r4, #0x18]          @ 02086B64 f801d4e1
    ldrsh    r2, [r1, #0x1c]          @ 02086B68 fc21d1e1
    strh     r5, [r3, #4]             @ 02086B6C b450c3e1
    ldrh     r1, [r1, #0x1e]          @ 02086B70 be11d1e1
    cmp      r0, #0                   @ 02086B74 000050e3
    strh     r5, [r3, #6]             @ 02086B78 b650c3e1
    strhle   r2, [r4, #0x18]          @ 02086B7C b821c4d1
    ldrsh    r0, [r4, #0x1a]          @ 02086B80 fa01d4e1
    strh     r2, [sp, #4]             @ 02086B84 b420cde1
    strh     r5, [r3]                 @ 02086B88 b050c3e1
    cmp      r0, #0                   @ 02086B8C 000050e3
    ldrle    r0, [r4, #0x90]          @ 02086B90 900094d5
    strh     r5, [r3, #2]             @ 02086B94 b250c3e1
    ldrhle   r0, [r0, #0x1e]          @ 02086B98 be01d0d1
    strh     r1, [sp, #6]             @ 02086B9C b610cde1
    ldrh     r1, [sp, #2]             @ 02086BA0 b210dde1
    strhle   r0, [r4, #0x1a]          @ 02086BA4 ba01c4d1
    ldrh     r0, [sp]                 @ 02086BA8 b000dde1
    sub      r2, sp, #8               @ 02086BAC 08204de2
    strh     r0, [r2]                 @ 02086BB0 b000c2e1
    strh     r1, [r2, #2]             @ 02086BB4 b210c2e1
    ldrh     r0, [sp, #4]             @ 02086BB8 b400dde1
    ldrh     r1, [sp, #6]             @ 02086BBC b610dde1
    strh     r0, [r2, #4]             @ 02086BC0 b400c2e1
    strh     r1, [r2, #6]             @ 02086BC4 b610c2e1
    add      r0, r4, #0x14            @ 02086BC8 140084e2
    ldm      r2, {r1, r2}             @ 02086BCC 060092e8
    bl       sub_02079B40             @ 02086BD0 dacbffeb
    ldrh     r0, [r4, #0x10]          @ 02086BD4 b001d4e1
    mov      r5, #0                   @ 02086BD8 0050a0e3
    cmp      r0, #0                   @ 02086BDC 000050e3
    ldrsheq  r0, [r4, #0x18]          @ 02086BE0 f801d401
    strheq   r0, [r4, #0x10]          @ 02086BE4 b001c401
    ldrh     r0, [r4, #0x12]          @ 02086BE8 b201d4e1
    cmp      r0, #0                   @ 02086BEC 000050e3
    ldrsheq  r0, [r4, #0x1a]          @ 02086BF0 fa01d401
    strheq   r0, [r4, #0x12]          @ 02086BF4 b201c401
    str      r5, [r4, #0x9c]          @ 02086BF8 9c5084e5
    str      r5, [r4, #0xa0]          @ 02086BFC a05084e5
    str      r5, [r4, #0xa4]          @ 02086C00 a45084e5
    str      r5, [r4, #0xa8]          @ 02086C04 a85084e5
    str      r5, [r4, #0xac]          @ 02086C08 ac5084e5
    mov      r0, r4                   @ 02086C0C 0400a0e1
    str      r5, [r4, #0xb0]          @ 02086C10 b05084e5
    bl       gx3d_02086EF8            @ 02086C14 b70000eb
    cmp      r0, #0                   @ 02086C18 000050e3
    bne      loc_02086C3C             @ 02086C1C 0600001a
    mov      r0, r4                   @ 02086C20 0400a0e1
    bl       sub_020871CC             @ 02086C24 680100eb
    mov      r0, r4                   @ 02086C28 0400a0e1
    bl       sub_020868B4             @ 02086C2C 20ffffeb
    add      sp, sp, #8               @ 02086C30 08d08de2
    sub      r0, r5, #1               @ 02086C34 010045e2
    pop      {r3, r4, r5, pc}         @ 02086C38 3880bde8
loc_02086C3C:
    ldr      r1, [pc, #0x2c]          @ 02086C3C 2c109fe5
    ldr      r0, [pc, #0x2c]          @ 02086C40 2c009fe5
    sub      r2, r4, r1               @ 02086C44 012044e0
    umull    r1, r0, r2, r0           @ 02086C48 921080e0
    ldr      r3, [r4]                 @ 02086C4C 003094e5
    sub      r1, r2, r0               @ 02086C50 001042e0
    orr      r2, r3, #2               @ 02086C54 022083e3
    add      r0, r0, r1, lsr #1       @ 02086C58 a10080e0
    str      r2, [r4]                 @ 02086C5C 002084e5
    lsr      r0, r0, #7               @ 02086C60 a003a0e1
    add      sp, sp, #8               @ 02086C64 08d08de2
    pop      {r3, r4, r5, pc}         @ 02086C68 3880bde8
    .word    0x022301FC          @ 02086C6C
    .word    0x0223020C          @ 02086C70
    .word    0x6C16C16D          @ 02086C74

@ ======================================================================
@ sub_02086C78  [arm]  addr=0x02086C78 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848, sub_020871CC, sub_020868B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086C78:
    .arm
    push     {r4, lr}                 @ 02086C78 10402de9
    bl       sub_02086848             @ 02086C7C f1feffeb
    movs     r4, r0                   @ 02086C80 0040b0e1
    moveq    r0, #0                   @ 02086C84 0000a003
    popeq    {r4, pc}                 @ 02086C88 1080bd08
    ldr      r1, [r4]                 @ 02086C8C 001094e5
    tst      r1, #1                   @ 02086C90 010011e3
    moveq    r0, #0                   @ 02086C94 0000a003
    popeq    {r4, pc}                 @ 02086C98 1080bd08
    bl       sub_020871CC             @ 02086C9C 4a0100eb
    mov      r0, r4                   @ 02086CA0 0400a0e1
    bl       sub_020868B4             @ 02086CA4 02ffffeb
    mov      r0, #1                   @ 02086CA8 0100a0e3
    pop      {r4, pc}                 @ 02086CAC 1080bde8

@ ======================================================================
@ sub_02086CB0  [arm]  addr=0x02086CB0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848
@   - Called from 1 known site(s)
@ ======================================================================
sub_02086CB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02086CB0 38402de9
    mov      r5, r1                   @ 02086CB4 0150a0e1
    mov      r4, r2                   @ 02086CB8 0240a0e1
    bl       sub_02086848             @ 02086CBC e1feffeb
    cmp      r0, #0                   @ 02086CC0 000050e3
    moveq    r0, #0                   @ 02086CC4 0000a003
    popeq    {r3, r4, r5, pc}         @ 02086CC8 3880bd08
    ldr      r1, [r0]                 @ 02086CCC 001090e5
    tst      r1, #1                   @ 02086CD0 010011e3
    moveq    r0, #0                   @ 02086CD4 0000a003
    lslne    r1, r5, #0xc             @ 02086CD8 0516a011
    strne    r1, [r0, #4]             @ 02086CDC 04108015
    lslne    r1, r4, #0xc             @ 02086CE0 0416a011
    strne    r1, [r0, #8]             @ 02086CE4 08108015
    movne    r0, #1                   @ 02086CE8 0100a013
    pop      {r3, r4, r5, pc}         @ 02086CEC 3880bde8

@ ======================================================================
@ sub_02086CF0  [arm]  addr=0x02086CF0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086CF0:
    .arm
    push     {r4, lr}                 @ 02086CF0 10402de9
    mov      r4, r1                   @ 02086CF4 0140a0e1
    bl       sub_02086848             @ 02086CF8 d2feffeb
    cmp      r0, #0                   @ 02086CFC 000050e3
    moveq    r0, #0                   @ 02086D00 0000a003
    popeq    {r4, pc}                 @ 02086D04 1080bd08
    ldr      r1, [r0]                 @ 02086D08 001090e5
    tst      r1, #1                   @ 02086D0C 010011e3
    moveq    r0, #0                   @ 02086D10 0000a003
    strhne   r4, [r0, #0x1c]          @ 02086D14 bc41c011
    movne    r0, #1                   @ 02086D18 0100a013
    pop      {r4, pc}                 @ 02086D1C 1080bde8

@ ======================================================================
@ sub_02086D20  [arm]  addr=0x02086D20 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086D20:
    .arm
    push     {r3, lr}                 @ 02086D20 08402de9
    bl       sub_02086848             @ 02086D24 c7feffeb
    cmp      r0, #0                   @ 02086D28 000050e3
    moveq    r0, #0                   @ 02086D2C 0000a003
    popeq    {r3, pc}                 @ 02086D30 0880bd08
    ldr      r1, [r0]                 @ 02086D34 001090e5
    tst      r1, #1                   @ 02086D38 010011e3
    ldrne    r0, [r0, #0x94]          @ 02086D3C 94009015
    moveq    r0, #0                   @ 02086D40 0000a003
    pop      {r3, pc}                 @ 02086D44 0880bde8

@ ======================================================================
@ sub_02086D48  [arm]  addr=0x02086D48 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086D48:
    .arm
    push     {r3, lr}                 @ 02086D48 08402de9
    bl       sub_02086848             @ 02086D4C bdfeffeb
    cmp      r0, #0                   @ 02086D50 000050e3
    moveq    r0, #0                   @ 02086D54 0000a003
    popeq    {r3, pc}                 @ 02086D58 0880bd08
    ldr      r1, [r0]                 @ 02086D5C 001090e5
    tst      r1, #1                   @ 02086D60 010011e3
    ldrne    r0, [r0, #0x90]          @ 02086D64 90009015
    ldrhne   r0, [r0, #0x1c]          @ 02086D68 bc01d011
    moveq    r0, #0                   @ 02086D6C 0000a003
    pop      {r3, pc}                 @ 02086D70 0880bde8

@ ======================================================================
@ sub_02086D74  [arm]  addr=0x02086D74 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086D74:
    .arm
    push     {r3, lr}                 @ 02086D74 08402de9
    bl       sub_02086848             @ 02086D78 b2feffeb
    cmp      r0, #0                   @ 02086D7C 000050e3
    moveq    r0, #0                   @ 02086D80 0000a003
    popeq    {r3, pc}                 @ 02086D84 0880bd08
    ldr      r1, [r0]                 @ 02086D88 001090e5
    tst      r1, #1                   @ 02086D8C 010011e3
    ldrne    r0, [r0, #0x90]          @ 02086D90 90009015
    ldrhne   r0, [r0, #0x1e]          @ 02086D94 be01d011
    moveq    r0, #0                   @ 02086D98 0000a003
    pop      {r3, pc}                 @ 02086D9C 0880bde8

@ ======================================================================
@ sub_02086DA0  [arm]  addr=0x02086DA0 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02086848, sub_0207B4D4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02086DA0:
    .arm
    push     {r3, r4, r5, lr}         @ 02086DA0 38402de9
    mov      r5, r1                   @ 02086DA4 0150a0e1
    mov      r4, r2                   @ 02086DA8 0240a0e1
    bl       sub_02086848             @ 02086DAC a5feffeb
    cmp      r0, #0                   @ 02086DB0 000050e3
    moveq    r0, #0                   @ 02086DB4 0000a003
    popeq    {r3, r4, r5, pc}         @ 02086DB8 3880bd08
    ldr      r1, [r0]                 @ 02086DBC 001090e5
    tst      r1, #1                   @ 02086DC0 010011e3
    moveq    r0, #0                   @ 02086DC4 0000a003
    popeq    {r3, r4, r5, pc}         @ 02086DC8 3880bd08
    ldr      r2, [r0, #0xa4]          @ 02086DCC a42090e5
    cmp      r5, r2                   @ 02086DD0 020055e1
    movhi    r0, #0                   @ 02086DD4 0000a083
    pophi    {r3, r4, r5, pc}         @ 02086DD8 3880bd88
    add      r1, r5, r4               @ 02086DDC 041085e0
    cmp      r1, r2                   @ 02086DE0 020051e1
    movhi    r0, #0                   @ 02086DE4 0000a083
    pophi    {r3, r4, r5, pc}         @ 02086DE8 3880bd88
    ldr      r1, [r0, #0xa0]          @ 02086DEC a01090e5
    ldr      r0, [r0, #0x94]          @ 02086DF0 940090e5
    mov      r3, r4                   @ 02086DF4 0430a0e1
    add      r1, r1, r5               @ 02086DF8 051081e0
    add      r2, r0, r5               @ 02086DFC 052080e0
    mov      r0, #0                   @ 02086E00 0000a0e3
    bl       sub_0207B4D4             @ 02086E04 b2d1ffeb
    mov      r0, #1                   @ 02086E08 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02086E0C 3880bde8
    .word    0xE12FFF1E          @ 02086E10

@ ======================================================================
@ gx3d_02086E14  [arm]  addr=0x02086E14 size=0xA4  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: gx3d_02001B88, gx3d_02001BEC
@   - Called from 0 known site(s)
@ ======================================================================
gx3d_02086E14:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02086E14 f8402de9
    sub      sp, sp, #0x38            @ 02086E18 38d04de2
    ldr      r1, [pc, #0xc0]          @ 02086E1C c0109fe5
    ldr      r5, [pc, #0xc0]          @ 02086E20 c0509fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r1, #6               @ 02086E24 0103a0e1
    str      r1, [r5]                 @ 02086E28 001085e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [sp]                 @ 02086E2C 00008de5
    mov      r0, #0x400000            @ 02086E30 0105a0e3
    str      r0, [sp, #4]             @ 02086E34 04008de5
    mov      r6, #0                   @ 02086E38 0060a0e3
    str      r0, [sp, #8]             @ 02086E3C 08008de5
    mov      r4, #1                   @ 02086E40 0140a0e3
    str      r4, [sp, #0xc]           @ 02086E44 0c408de5
    mov      r0, r6                   @ 02086E48 0600a0e1
    mov      r2, r6                   @ 02086E4C 0620a0e1
    mov      r1, #0xc0000             @ 02086E50 0317a0e3
    mov      r3, #0x100000            @ 02086E54 0136a0e3
    str      r6, [sp, #0x10]          @ 02086E58 10608de5
    bl       gx3d_02001B88            @ 02086E5C 49ebfdeb
    ldr      r0, [pc, #0x84]          @ 02086E60 84009fe5 | ptr 0x02121868
    ldr      ip, [pc, #0x84]          @ 02086E64 84c09fe5 | ptr 0x02121874
    add      lr, sp, #0x20            @ 02086E68 20e08de2
    add      r3, sp, #0x14            @ 02086E6C 14308de2
    str      r6, [r5, #-0x134]        @ 02086E70 346105e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      r7, sp, #0x2c            @ 02086E74 2c708de2
    ldm      r0, {r0, r1, r2}         @ 02086E78 070090e8
    stm      lr, {r0, r1, r2}         @ 02086E7C 07008ee8
    ldm      ip, {r0, r1, r2}         @ 02086E80 07009ce8
    stm      r3, {r0, r1, r2}         @ 02086E84 070083e8
    mov      r2, r3                   @ 02086E88 0320a0e1
    str      r6, [r7]                 @ 02086E8C 006087e5
    str      r6, [r7, #4]             @ 02086E90 046087e5
    str      r6, [r7, #8]             @ 02086E94 086087e5
    mov      r0, r7                   @ 02086E98 0700a0e1
    mov      r1, lr                   @ 02086E9C 0e10a0e1
    mov      r3, r4                   @ 02086EA0 0430a0e1
    str      r6, [sp]                 @ 02086EA4 00608de5
    bl       gx3d_02001BEC            @ 02086EA8 4febfdeb
    str      r4, [r5, #-0x140]        @ 02086EAC 404105e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r5, [pc, #0x3c]          @ 02086EB0 3c509fe5
    mov      r4, #0xb4                @ 02086EB4 b440a0e3

@ ======================================================================
@ gx3d_02086EB8  [arm]  addr=0x02086EB8 size=0x40  category=gx3d (inferred)
@   - Uses multiply instructions
@   - Calls: gx3d_02086FB4, gx3d_02086EB8
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_02086EB8:
    .arm
    mul      r1, r6, r4               @ 02086EB8 960401e0
    ldr      r0, [r5, r1]             @ 02086EBC 010095e7
    tst      r0, #1                   @ 02086EC0 010010e3
    beq      loc_02086ED0             @ 02086EC4 0100000a
    add      r0, r5, r1               @ 02086EC8 010085e0
    bl       gx3d_02086FB4            @ 02086ECC 380000eb
loc_02086ED0:
    add      r6, r6, #1               @ 02086ED0 016086e2
    cmp      r6, #8                   @ 02086ED4 080056e3
    blt      gx3d_02086EB8            @ 02086ED8 f6ffffba
    add      sp, sp, #0x38            @ 02086EDC 38d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02086EE0 f880bde8
    .word    0xBFFF0000          @ 02086EE4
    .word    0x04000580          @ 02086EE8 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x02121868          @ 02086EEC
    .word    0x02121874          @ 02086EF0
    .word    0x0223020C          @ 02086EF4

@ ======================================================================
@ gx3d_02086EF8  [arm]  addr=0x02086EF8 size=0xBC  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0207B4D4
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_02086EF8:
    .arm
    push     {r4, r5, r6, lr}         @ 02086EF8 70402de9
    mov      r5, r0                   @ 02086EFC 0050a0e1
    ldr      r0, [r5, #0x90]          @ 02086F00 900095e5
    ldr      r1, [pc, #0x9c]          @ 02086F04 9c109fe5 | ptr 0x0214C178
    mov      r4, #0                   @ 02086F08 0040a0e3
    ldr      r0, [r0, #8]             @ 02086F0C 080090e5
    ldr      r3, [r1]                 @ 02086F10 003091e5
    mov      r1, r4                   @ 02086F14 0410a0e1
    mov      r2, r4                   @ 02086F18 0420a0e1
    blx      r3                       @ 02086F1C 33ff2fe1
    ldr      r6, [pc, #0x84]          @ 02086F20 84609fe5
    lsl      r3, r0, #0x10            @ 02086F24 0038a0e1
    and      r1, r0, r6               @ 02086F28 061000e0
    lsr      r2, r1, #0x10            @ 02086F2C 2128a0e1
    str      r0, [r5, #0x9c]          @ 02086F30 9c0085e5
    lsr      r1, r3, #0xd             @ 02086F34 a316a0e1
    lsl      r3, r2, #4               @ 02086F38 0232a0e1
    ldr      r2, [r5, #0x94]          @ 02086F3C 942095e5
    mov      r0, r4                   @ 02086F40 0400a0e1
    str      r1, [r5, #0xa0]          @ 02086F44 a01085e5
    str      r3, [r5, #0xa4]          @ 02086F48 a43085e5
    bl       sub_0207B4D4             @ 02086F4C 60d1ffeb
    ldr      r0, [r5, #0x90]          @ 02086F50 900095e5
    ldr      r1, [pc, #0x54]          @ 02086F54 54109fe5 | ptr 0x0214C180
    ldr      r0, [r0, #0xc]           @ 02086F58 0c0090e5
    ldr      r3, [r1]                 @ 02086F5C 003091e5
    mov      r1, r4                   @ 02086F60 0410a0e1
    mov      r2, r4                   @ 02086F64 0420a0e1
    blx      r3                       @ 02086F68 33ff2fe1
    sub      r1, r6, #0x80000000      @ 02086F6C 021146e2
    and      r1, r0, r1               @ 02086F70 011000e0
    lsr      r1, r1, #0x10            @ 02086F74 2118a0e1
    lsl      r3, r1, #3               @ 02086F78 8131a0e1
    str      r0, [r5, #0xa8]          @ 02086F7C a80085e5
    str      r3, [r5, #0xb0]          @ 02086F80 b03085e5
    lsl      r0, r0, #0x10            @ 02086F84 0008a0e1
    lsr      r1, r0, #0xd             @ 02086F88 a016a0e1
    str      r1, [r5, #0xac]          @ 02086F8C ac1085e5
    ldr      r2, [r5, #0x98]          @ 02086F90 982095e5
    mov      r4, #1                   @ 02086F94 0140a0e3
    mov      r0, r4                   @ 02086F98 0400a0e1
    bl       sub_0207B4D4             @ 02086F9C 4cd1ffeb
    mov      r0, r4                   @ 02086FA0 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02086FA4 7080bde8
    .word    0x0214C178          @ 02086FA8
    .word    0x7FFF0000          @ 02086FAC
    .word    0x0214C180          @ 02086FB0

@ ======================================================================
@ gx3d_02086FB4  [arm]  addr=0x02086FB4 size=0x218  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: sub_020866C8, sub_02086748, sub_020867C8
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_02086FB4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02086FB4 f8432de9
    mov      r4, r0                   @ 02086FB8 0040a0e1
    ldr      r0, [r4]                 @ 02086FBC 000094e5
    tst      r0, #2                   @ 02086FC0 020010e3
    bicne    r0, r0, #2               @ 02086FC4 0200c013
    strne    r0, [r4]                 @ 02086FC8 00008415
    movne    r0, #1                   @ 02086FCC 0100a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02086FD0 f883bd18
    ldrb     r0, [r4, #0x1e]          @ 02086FD4 1e00d4e5
    cmp      r0, #0                   @ 02086FD8 000050e3
    moveq    r0, #1                   @ 02086FDC 0100a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02086FE0 f883bd08
    ldr      r0, [r4, #0x90]          @ 02086FE4 900094e5
    bl       sub_020866C8             @ 02086FE8 b6fdffeb
    mov      r6, r0                   @ 02086FEC 0060a0e1
    ldr      r0, [r4, #0x90]          @ 02086FF0 900094e5
    bl       sub_02086748             @ 02086FF4 d3fdffeb
    mov      r5, r0                   @ 02086FF8 0050a0e1
    ldr      r0, [r4, #0x90]          @ 02086FFC 900094e5
    bl       sub_020867C8             @ 02087000 f0fdffeb
    ldr      r2, [r4, #0xa0]          @ 02087004 a02094e5
    lsl      r1, r0, #0x1a            @ 02087008 001da0e1
    orr      r1, r1, r2, lsr #3       @ 0208700C a21181e1
    orr      r1, r1, #0x40000000      @ 02087010 011181e3
    orr      r1, r1, r6, lsl #20      @ 02087014 061a81e1
    orr      r2, r1, r5, lsl #23      @ 02087018 852b81e1
    cmp      r0, #2                   @ 0208701C 020050e3
    moveq    r0, #1                   @ 02087020 0100a003
    movne    r0, #0                   @ 02087024 0000a013
    ldr      r6, [pc, #0x194]         @ 02087028 94619fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r1, [pc, #0x194]         @ 0208702C 94119fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r2, r2, #0x20000000      @ 02087030 022282e3
    str      r2, [r1]                 @ 02087034 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r1, [r4, #0xac]          @ 02087038 ac1094e5
    rsb      r0, r0, #4               @ 0208703C 040060e2
    lsr      r0, r1, r0               @ 02087040 3100a0e1
    str      r0, [r6]                 @ 02087044 000086e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldrb     r0, [r4, #0x1e]          @ 02087048 1e00d4e5
    mov      r5, #0                   @ 0208704C 0050a0e3
    sub      r1, r6, #0x3c            @ 02087050 3c1046e2
    lsl      r0, r0, #0x10            @ 02087054 0008a0e1
    orr      r0, r0, #0x80            @ 02087058 800080e3
    str      r0, [r6, #-8]            @ 0208705C 080006e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r5, [r6, #-0x68]         @ 02087060 685006e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldmib    r4, {r2, r3, r7}         @ 02087064 8c0094e9
    str      r2, [r1]                 @ 02087068 002081e5
    str      r3, [r1]                 @ 0208706C 003081e5
    str      r7, [r1]                 @ 02087070 007081e5
    ldrh     r1, [r4, #0x10]          @ 02087074 b011d4e1
    ldrh     r2, [r4, #0x12]          @ 02087078 b221d4e1
    sub      r0, r6, #0x40            @ 0208707C 400046e2
    lsl      r1, r1, #0xc             @ 02087080 0116a0e1
    str      r1, [r0]                 @ 02087084 001080e5
    lsl      r1, r2, #0xc             @ 02087088 0216a0e1
    mov      lr, #0x1000              @ 0208708C 01eaa0e3
    str      r1, [r0]                 @ 02087090 001080e5
    str      lr, [r0]                 @ 02087094 00e080e5
    mov      r0, #1                   @ 02087098 0100a0e3
    str      r0, [r6, #0x54]          @ 0208709C 540086e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldrh     r1, [r4, #0x1c]          @ 020870A0 bc11d4e1
    sub      ip, r6, #0x24            @ 020870A4 24c046e2
    sub      r3, r6, #0x20            @ 020870A8 203046e2
    str      r1, [r6, #-0x2c]         @ 020870AC 2c1006e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldrsh    r2, [r4, #0x16]          @ 020870B0 f621d4e1
    ldrsh    r8, [r4, #0x14]          @ 020870B4 f481d4e1
    mov      r1, #0x10000000          @ 020870B8 0112a0e3
    lsl      r2, r2, #0x14            @ 020870BC 022aa0e1
    asr      r7, r2, #0x10            @ 020870C0 4278a0e1
    lsl      r2, r8, #0x14            @ 020870C4 082aa0e1
    lsl      r7, r7, #0x10            @ 020870C8 0778a0e1
    asr      r2, r2, #0x10            @ 020870CC 4228a0e1
    lsr      r7, r7, #0x10            @ 020870D0 2778a0e1
    lsl      r2, r2, #0x10            @ 020870D4 0228a0e1
    lsl      r7, r7, #0x10            @ 020870D8 0778a0e1
    orr      r2, r7, r2, lsr #16      @ 020870DC 222887e1
    str      r2, [ip]                 @ 020870E0 00208ce5
    str      r5, [r3]                 @ 020870E4 005083e5
    str      r5, [r3]                 @ 020870E8 005083e5
    ldrsh    r2, [r4, #0x14]          @ 020870EC f421d4e1
    ldrsh    r8, [r4, #0x16]          @ 020870F0 f681d4e1
    ldrsh    r7, [r4, #0x1a]          @ 020870F4 fa71d4e1
    lsl      r2, r2, #0x14            @ 020870F8 022aa0e1
    asr      r2, r2, #0x10            @ 020870FC 4228a0e1
    add      r7, r8, r7               @ 02087100 077088e0
    lsl      r7, r7, #0x14            @ 02087104 077aa0e1
    asr      r7, r7, #0x10            @ 02087108 4778a0e1
    lsl      r7, r7, #0x10            @ 0208710C 0778a0e1
    lsr      r7, r7, #0x10            @ 02087110 2778a0e1
    lsl      r2, r2, #0x10            @ 02087114 0228a0e1
    lsl      r7, r7, #0x10            @ 02087118 0778a0e1
    orr      r2, r7, r2, lsr #16      @ 0208711C 222887e1
    str      r2, [ip]                 @ 02087120 00208ce5
    str      r1, [r3]                 @ 02087124 001083e5
    str      r5, [r3]                 @ 02087128 005083e5
    ldrsh    r7, [r4, #0x16]          @ 0208712C f671d4e1
    ldrsh    r2, [r4, #0x1a]          @ 02087130 fa21d4e1
    ldrsh    sb, [r4, #0x14]          @ 02087134 f491d4e1
    ldrsh    r8, [r4, #0x18]          @ 02087138 f881d4e1
    add      r2, r7, r2               @ 0208713C 022087e0
    lsl      r2, r2, #0x14            @ 02087140 022aa0e1
    asr      r7, r2, #0x10            @ 02087144 4278a0e1
    add      r8, sb, r8               @ 02087148 088089e0
    lsl      r2, r8, #0x14            @ 0208714C 082aa0e1
    lsl      r7, r7, #0x10            @ 02087150 0778a0e1
    asr      r2, r2, #0x10            @ 02087154 4228a0e1
    lsr      r7, r7, #0x10            @ 02087158 2778a0e1
    lsl      r2, r2, #0x10            @ 0208715C 0228a0e1
    lsl      r7, r7, #0x10            @ 02087160 0778a0e1
    orr      r2, r7, r2, lsr #16      @ 02087164 222887e1
    str      r2, [ip]                 @ 02087168 00208ce5
    add      r1, r1, #0x1000          @ 0208716C 011a81e2
    str      r1, [r3]                 @ 02087170 001083e5
    str      r5, [r3]                 @ 02087174 005083e5
    ldrsh    r1, [r4, #0x16]          @ 02087178 f611d4e1
    ldrsh    r7, [r4, #0x14]          @ 0208717C f471d4e1
    ldrsh    r4, [r4, #0x18]          @ 02087180 f841d4e1
    lsl      r1, r1, #0x14            @ 02087184 011aa0e1
    asr      r2, r1, #0x10            @ 02087188 4128a0e1
    add      r1, r7, r4               @ 0208718C 041087e0
    lsl      r1, r1, #0x14            @ 02087190 011aa0e1
    lsl      r2, r2, #0x10            @ 02087194 0228a0e1
    asr      r1, r1, #0x10            @ 02087198 4118a0e1
    lsr      r2, r2, #0x10            @ 0208719C 2228a0e1
    lsl      r1, r1, #0x10            @ 020871A0 0118a0e1
    lsl      r2, r2, #0x10            @ 020871A4 0228a0e1
    orr      r1, r2, r1, lsr #16      @ 020871A8 211882e1
    str      r1, [ip]                 @ 020871AC 00108ce5
    str      lr, [r3]                 @ 020871B0 00e083e5
    str      r5, [r3]                 @ 020871B4 005083e5
    str      r5, [r6, #0x58]          @ 020871B8 585086e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [r6, #-0x64]         @ 020871BC 640006e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020871C0 f883bde8
    .word    0x040004AC          @ 020871C4 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x040004A8          @ 020871C8 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

