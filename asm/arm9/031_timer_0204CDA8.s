@ FILE 031_timer_0204CDA8.s  addr=0x0204CDA8-0x0204FAC8  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0204CDA8  [arm]  addr=0x0204CDA8 size=0x250  category=unknown
@   - Contains a loop
@   - Calls: sub_02035E3C, sub_0204CB2C, sub_02035434, sub_0204CAD4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204CDA8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204CDA8 f04f2de9
    sub      sp, sp, #0x12c           @ 0204CDAC 4bdf4de2
    mov      sb, r1                   @ 0204CDB0 0190a0e1
    mov      r1, #0                   @ 0204CDB4 0010a0e3
    mov      sl, r0                   @ 0204CDB8 00a0a0e1
    str      r1, [sp, #0x10]          @ 0204CDBC 10108de5
    mov      fp, r1                   @ 0204CDC0 01b0a0e1
    mov      r7, r1                   @ 0204CDC4 0170a0e1
    cmp      r3, #3                   @ 0204CDC8 030053e3
    ldr      r8, [sp, #0x150]         @ 0204CDCC 50819de5
    bge      loc_0204CDF0             @ 0204CDD0 060000aa
    str      r3, [sp]                 @ 0204CDD4 00308de5
    ldr      r3, [pc, #0x1fc]         @ 0204CDD8 fc319fe5 | ptr 0x0214F6AC
    mov      r0, #3                   @ 0204CDDC 0300a0e3
    mov      r2, #2                   @ 0204CDE0 0220a0e3
    bl       sub_02035E3C             @ 0204CDE4 14a4ffeb
    add      sp, sp, #0x12c           @ 0204CDE8 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CDEC f08fbde8
loc_0204CDF0:
    ldrb     r4, [r2], #1             @ 0204CDF0 0140d2e4
    sub      r3, r3, #1               @ 0204CDF4 013043e2
    cmp      r4, #0                   @ 0204CDF8 000054e3
    cmpne    r4, #0xff                @ 0204CDFC ff005413
    strne    r2, [sp, #0x10]          @ 0204CE00 10208d15
    subne    r3, r3, r4               @ 0204CE04 04304310
    addne    r2, r2, r4               @ 0204CE08 04208210
    cmp      r3, #2                   @ 0204CE0C 020053e3
    bge      loc_0204CE34             @ 0204CE10 070000aa
    str      r3, [sp]                 @ 0204CE14 00308de5
    ldr      r3, [pc, #0x1c0]         @ 0204CE18 c0319fe5 | ptr 0x0214F6E8
    mov      r0, #3                   @ 0204CE1C 0300a0e3
    mov      r1, #0                   @ 0204CE20 0010a0e3
    mov      r2, #2                   @ 0204CE24 0220a0e3
    bl       sub_02035E3C             @ 0204CE28 03a4ffeb
    add      sp, sp, #0x12c           @ 0204CE2C 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CE30 f08fbde8
loc_0204CE34:
    ldrb     r5, [r2], #1             @ 0204CE34 0150d2e4
    sub      r3, r3, #1               @ 0204CE38 013043e2
    cmp      r5, #0                   @ 0204CE3C 000055e3
    cmpne    r5, #0xff                @ 0204CE40 ff005513
    movne    fp, r2                   @ 0204CE44 02b0a011
    subne    r3, r3, r5               @ 0204CE48 05304310
    addne    r2, r2, r5               @ 0204CE4C 05208210
    cmp      r3, #1                   @ 0204CE50 010053e3
    bge      loc_0204CE78             @ 0204CE54 070000aa
    str      r3, [sp]                 @ 0204CE58 00308de5
    ldr      r3, [pc, #0x180]         @ 0204CE5C 80319fe5 | ptr 0x0214F724
    mov      r0, #3                   @ 0204CE60 0300a0e3
    mov      r1, #0                   @ 0204CE64 0010a0e3
    mov      r2, #2                   @ 0204CE68 0220a0e3
    bl       sub_02035E3C             @ 0204CE6C f2a3ffeb
    add      sp, sp, #0x12c           @ 0204CE70 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CE74 f08fbde8
loc_0204CE78:
    ldrb     r6, [r2], #1             @ 0204CE78 0160d2e4
    sub      r3, r3, #1               @ 0204CE7C 013043e2
    cmp      r6, #0                   @ 0204CE80 000056e3
    cmpne    r6, #0xff                @ 0204CE84 ff005613
    movne    r7, r2                   @ 0204CE88 0270a011
    subne    r3, r3, r6               @ 0204CE8C 06304310
    addne    r2, r2, r6               @ 0204CE90 06208210
    cmp      r3, #0                   @ 0204CE94 000053e3
    bge      loc_0204CEBC             @ 0204CE98 070000aa
    str      r3, [sp]                 @ 0204CE9C 00308de5
    ldr      r3, [pc, #0x140]         @ 0204CEA0 40319fe5 | ptr 0x0214F760
    mov      r0, #3                   @ 0204CEA4 0300a0e3
    mov      r1, #0                   @ 0204CEA8 0010a0e3
    mov      r2, #2                   @ 0204CEAC 0220a0e3
    bl       sub_02035E3C             @ 0204CEB0 e1a3ffeb
    add      sp, sp, #0x12c           @ 0204CEB4 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CEB8 f08fbde8
loc_0204CEBC:
    ldrbgt   r1, [r2]                 @ 0204CEBC 0010d2c5
    mov      r2, #0x10                @ 0204CEC0 1020a0e3
    and      r0, r1, #1               @ 0204CEC4 010001e2
    cmp      r0, #1                   @ 0204CEC8 010050e3
    mov      r1, #0                   @ 0204CECC 0010a0e3
    mov      r0, #3                   @ 0204CED0 0300a0e3
    bne      loc_0204CF8C             @ 0204CED4 2c00001a
    ldr      r3, [pc, #0x10c]         @ 0204CED8 0c319fe5 | ptr 0x0214F79C
    str      r1, [sp, #0x18]          @ 0204CEDC 18108de5
    str      r1, [sp, #0x14]          @ 0204CEE0 14108de5
    str      r1, [sp, #0x1c]          @ 0204CEE4 1c108de5
    str      r1, [sp, #0x20]          @ 0204CEE8 20108de5
    str      r1, [sp, #0x24]          @ 0204CEEC 24108de5
    str      r1, [sp, #0x128]         @ 0204CEF0 28118de5
    mov      r5, r1                   @ 0204CEF4 0150a0e1
    bl       sub_02035E3C             @ 0204CEF8 cfa3ffeb
    add      r7, sp, #0x14            @ 0204CEFC 14708de2
    mov      r0, sl                   @ 0204CF00 0a00a0e1
    mov      r1, sb                   @ 0204CF04 0910a0e1
    mov      r2, r7                   @ 0204CF08 0720a0e1
    bl       sub_0204CB2C             @ 0204CF0C 06ffffeb
    cmp      r0, #1                   @ 0204CF10 010050e3
    bne      loc_0204CF68             @ 0204CF14 1300001a
    mov      r6, #8                   @ 0204CF18 0860a0e3
    mov      r4, #5                   @ 0204CF1C 0540a0e3
loc_0204CF20:
    str      r8, [sp]                 @ 0204CF20 00808de5
    str      r6, [sp, #4]             @ 0204CF24 04608de5
    ldr      r0, [sl]                 @ 0204CF28 00009ae5
    ldr      r2, [sb, #0x578]         @ 0204CF2C 782599e5
    mov      r1, sb                   @ 0204CF30 0910a0e1
    mov      r3, r5                   @ 0204CF34 0530a0e1
    bl       sub_02035434             @ 0204CF38 3da1ffeb
    str      r4, [sb, #0x578]         @ 0204CF3C 784589e5
    ldr      r0, [sp, #0x18]          @ 0204CF40 18009de5
    cmp      r0, #7                   @ 0204CF44 070050e3
    addgt    sp, sp, #0x12c           @ 0204CF48 4bdf8dc2
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CF4C f08fbdc8
    mov      r0, sl                   @ 0204CF50 0a00a0e1
    mov      r1, sb                   @ 0204CF54 0910a0e1
    mov      r2, r7                   @ 0204CF58 0720a0e1
    bl       sub_0204CB2C             @ 0204CF5C f2feffeb
    cmp      r0, #1                   @ 0204CF60 010050e3
    beq      loc_0204CF20             @ 0204CF64 edffff0a
loc_0204CF68:
    ldr      r4, [sp, #0x18]          @ 0204CF68 18409de5
    ldr      r3, [pc, #0x7c]          @ 0204CF6C 7c309fe5 | ptr 0x0214F7CC
    mov      r0, #3                   @ 0204CF70 0300a0e3
    mov      r1, #0                   @ 0204CF74 0010a0e3
    mov      r2, #0x10                @ 0204CF78 1020a0e3
    str      r4, [sp]                 @ 0204CF7C 00408de5
    bl       sub_02035E3C             @ 0204CF80 ada3ffeb
    add      sp, sp, #0x12c           @ 0204CF84 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CF88 f08fbde8
loc_0204CF8C:
    ldr      r3, [pc, #0x60]          @ 0204CF8C 60309fe5 | ptr 0x0214F7F8
    bl       sub_02035E3C             @ 0204CF90 a9a3ffeb
    stm      sp, {r5, fp}             @ 0204CF94 20088de8
    str      r6, [sp, #8]             @ 0204CF98 08608de5
    ldr      r3, [sp, #0x10]          @ 0204CF9C 10309de5
    mov      r0, sl                   @ 0204CFA0 0a00a0e1
    mov      r1, sb                   @ 0204CFA4 0910a0e1
    mov      r2, r4                   @ 0204CFA8 0420a0e1
    str      r7, [sp, #0xc]           @ 0204CFAC 0c708de5
    bl       sub_0204CAD4             @ 0204CFB0 c7feffeb
    str      r8, [sp]                 @ 0204CFB4 00808de5
    mov      r0, #8                   @ 0204CFB8 0800a0e3
    str      r0, [sp, #4]             @ 0204CFBC 04008de5
    ldr      r0, [sl]                 @ 0204CFC0 00009ae5
    ldr      r2, [sb, #0x578]         @ 0204CFC4 782599e5
    mov      r1, sb                   @ 0204CFC8 0910a0e1
    mov      r3, #0                   @ 0204CFCC 0030a0e3
    bl       sub_02035434             @ 0204CFD0 17a1ffeb
    add      sp, sp, #0x12c           @ 0204CFD4 4bdf8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204CFD8 f08fbde8
    .thumb
loc_0204CFDC:
    subw     r2, ip, #0x814           @ 0204CFDC acf61402
    .word    0x0214F6E8          @ 0204CFE0
    .word    0x0214F724          @ 0204CFE4
    .word    0x0214F760          @ 0204CFE8
    .word    0x0214F79C          @ 0204CFEC
    .word    0x0214F7CC          @ 0204CFF0
    .word    0x0214F7F8          @ 0204CFF4

@ ======================================================================
@ sub_0204CFF8  [arm]  addr=0x0204CFF8 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, sub_0204D08C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204CFF8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0204CFF8 f8472de9
    sub      sp, sp, #0xc             @ 0204CFFC 0cd04de2
    ldr      r3, [pc, #0x12c]         @ 0204D000 2c319fe5 | ptr 0x0211C2A4
    mov      r6, r0                   @ 0204D004 0060a0e1
    ldrb     sb, [r3]                 @ 0204D008 0090d3e5
    ldrb     r8, [r3, #1]             @ 0204D00C 0180d3e5
    ldrb     r7, [r3, #2]             @ 0204D010 0270d3e5
    ldrb     lr, [r3, #3]             @ 0204D014 03e0d3e5
    ldrb     ip, [r3, #4]             @ 0204D018 04c0d3e5
    ldrb     sl, [r3, #5]             @ 0204D01C 05a0d3e5
    mov      r5, r1                   @ 0204D020 0150a0e1
    mov      r4, r2                   @ 0204D024 0240a0e1
    strb     r8, [sp, #5]             @ 0204D028 0580cde5
    strb     r7, [sp, #6]             @ 0204D02C 0670cde5
    ldr      r3, [pc, #0x100]         @ 0204D030 00319fe5 | ptr 0x0214F820
    mov      r0, #3                   @ 0204D034 0300a0e3
    mov      r1, #4                   @ 0204D038 0410a0e3
    mov      r2, #8                   @ 0204D03C 0820a0e3
    strb     sb, [sp, #4]             @ 0204D040 0490cde5
    strb     lr, [sp, #7]             @ 0204D044 07e0cde5
    strb     ip, [sp, #8]             @ 0204D048 08c0cde5
    strb     sl, [sp, #9]             @ 0204D04C 09a0cde5
    add      r8, sp, #4               @ 0204D050 04808de2
    mov      r7, #1                   @ 0204D054 0170a0e3
    bl       sub_02035E3C             @ 0204D058 77a3ffeb
    cmp      r4, #0xa                 @ 0204D05C 0a0054e3
    blt      sub_0204D08C             @ 0204D060 090000ba
    mov      r2, #0                   @ 0204D064 0020a0e3

@ ======================================================================
@ sub_0204D068  [arm]  addr=0x0204D068 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204D068
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D068:
    .arm
    ldrb     r1, [r8, r2]             @ 0204D068 0210d8e7
    ldrb     r0, [r5, r2]             @ 0204D06C 0200d5e7
    cmp      r1, r0                   @ 0204D070 000051e1
    movne    r7, #0                   @ 0204D074 0070a013
    bne      loc_0204D090             @ 0204D078 0400001a
    add      r2, r2, #1               @ 0204D07C 012082e2
    cmp      r2, #6                   @ 0204D080 060052e3
    blt      sub_0204D068             @ 0204D084 f7ffffba
    b        loc_0204D090             @ 0204D088 000000ea

@ ======================================================================
@ sub_0204D08C  [arm]  addr=0x0204D08C size=0xB0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D08C:
    .arm
    mov      r7, #0                   @ 0204D08C 0070a0e3
loc_0204D090:
    cmp      r7, #0                   @ 0204D090 000057e3
    beq      loc_0204D10C             @ 0204D094 1c00000a
    ldr      r2, [r6, #0xa0]          @ 0204D098 a02096e5
    ldrb     r4, [r5, #6]             @ 0204D09C 0640d5e5
    add      r7, sp, #0               @ 0204D0A0 00708de2
    ldrb     r3, [r5, #7]             @ 0204D0A4 0730d5e5
    ldrb     r1, [r5, #8]             @ 0204D0A8 0810d5e5
    ldrb     r0, [r5, #9]             @ 0204D0AC 0900d5e5
    cmp      r2, #0                   @ 0204D0B0 000052e3
    addeq    sp, sp, #0xc             @ 0204D0B4 0cd08d02
    strb     r4, [r7]                 @ 0204D0B8 0040c7e5
    strb     r3, [r7, #1]             @ 0204D0BC 0130c7e5
    strb     r1, [r7, #2]             @ 0204D0C0 0210c7e5
    strb     r0, [r7, #3]             @ 0204D0C4 0300c7e5
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0204D0C8 f887bd08
    ldr      r5, [sp]                 @ 0204D0CC 00509de5
    ldr      r1, [r6, #0x10c]         @ 0204D0D0 0c1196e5
    lsr      r3, r5, #0x18            @ 0204D0D4 253ca0e1
    lsr      r0, r5, #8               @ 0204D0D8 2504a0e1
    lsl      r4, r5, #8               @ 0204D0DC 0544a0e1
    and      r3, r3, #0xff            @ 0204D0E0 ff3003e2
    and      r0, r0, #0xff00          @ 0204D0E4 ff0c00e2
    lsl      r5, r5, #0x18            @ 0204D0E8 055ca0e1
    orr      r0, r3, r0               @ 0204D0EC 000083e1
    and      r4, r4, #0xff0000        @ 0204D0F0 ff4804e2
    and      r3, r5, #0xff000000      @ 0204D0F4 ff3405e2
    orr      r0, r4, r0               @ 0204D0F8 000084e1
    orr      r0, r3, r0               @ 0204D0FC 000083e1
    blx      r2                       @ 0204D100 32ff2fe1
    add      sp, sp, #0xc             @ 0204D104 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0204D108 f887bde8
loc_0204D10C:
    ldr      r3, [r6, #0xa4]          @ 0204D10C a43096e5
    cmp      r3, #0                   @ 0204D110 000053e3
    addeq    sp, sp, #0xc             @ 0204D114 0cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0204D118 f887bd08
    ldr      r2, [r6, #0x10c]         @ 0204D11C 0c2196e5
    mov      r0, r5                   @ 0204D120 0500a0e1
    mov      r1, r4                   @ 0204D124 0410a0e1
    blx      r3                       @ 0204D128 33ff2fe1
    add      sp, sp, #0xc             @ 0204D12C 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0204D130 f887bde8
    .word    0x0211C2A4          @ 0204D134
    .word    0x0214F820          @ 0204D138

@ ======================================================================
@ sub_0204D13C  [arm]  addr=0x0204D13C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204D13C:
    .arm
    push     {r4, lr}                 @ 0204D13C 10402de9
    mov      r3, #0                   @ 0204D140 0030a0e3

@ ======================================================================
@ sub_0204D144  [arm]  addr=0x0204D144 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204D144
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D144:
    .arm
    add      r2, r0, r3, lsl #2       @ 0204D144 032180e0
    ldr      r2, [r2, #0xd8]          @ 0204D148 d82092e5
    cmp      r1, r2                   @ 0204D14C 020051e1
    moveq    r0, #1                   @ 0204D150 0100a003
    popeq    {r4, pc}                 @ 0204D154 1080bd08
    add      r3, r3, #1               @ 0204D158 013083e2
    cmp      r3, #0xa                 @ 0204D15C 0a0053e3
    blt      sub_0204D144             @ 0204D160 f7ffffba
    ldr      r2, [r0, #0x100]         @ 0204D164 002190e5
    ldr      ip, [pc, #0x2c]          @ 0204D168 2cc09fe5
    add      lr, r2, #1               @ 0204D16C 01e082e2
    lsr      r2, lr, #0x1f            @ 0204D170 ae2fa0e1
    smull    r3, r4, ip, lr           @ 0204D174 9c3ec4e0
    add      r4, r2, r4, asr #2       @ 0204D178 444182e0
    mov      ip, #0xa                 @ 0204D17C 0ac0a0e3
    smull    r2, r3, ip, r4           @ 0204D180 9c24c3e0
    sub      r4, lr, r2               @ 0204D184 02404ee0
    str      r4, [r0, #0x100]         @ 0204D188 004180e5
    add      r0, r0, r4, lsl #2       @ 0204D18C 040180e0
    str      r1, [r0, #0xd8]          @ 0204D190 d81080e5
    mov      r0, #0                   @ 0204D194 0000a0e3
    pop      {r4, pc}                 @ 0204D198 1080bde8
    .word    0x66666667          @ 0204D19C

@ ======================================================================
@ timer_0204D1A0  [arm]  addr=0x0204D1A0 size=0x54  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4, sub_0204C2CC
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204D1A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204D1A0 f04f2de9
    sub      sp, sp, #0xc             @ 0204D1A4 0cd04de2
    mov      sl, r0                   @ 0204D1A8 00a0a0e1
    mov      sb, r1                   @ 0204D1AC 0190a0e1
    mov      r4, r2                   @ 0204D1B0 0240a0e1
    mov      r5, #0                   @ 0204D1B4 0050a0e3
    bl       timer_020358B4           @ 0204D1B8 bda1ffeb
    ldrb     r1, [sl, #0x110]         @ 0204D1BC 1011dae5
    mov      r7, r0                   @ 0204D1C0 0070a0e1
    mov      r0, r5                   @ 0204D1C4 0500a0e1
    tst      r1, #0x80                @ 0204D1C8 800011e3
    sub      r8, r5, #1               @ 0204D1CC 018045e2
    bne      loc_0204D1EC             @ 0204D1D0 0500001a
    mov      r0, sb                   @ 0204D1D4 0900a0e1
    mov      r1, r5                   @ 0204D1D8 0510a0e1
    bl       sub_0204C2CC             @ 0204D1DC 3afcffeb
    add      sp, sp, #0xc             @ 0204D1E0 0cd08de2
    mov      r0, #1                   @ 0204D1E4 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D1E8 f08fbde8
loc_0204D1EC:
    ldr      r1, [r4, #4]             @ 0204D1EC 041094e5
    mvn      r3, #0                   @ 0204D1F0 0030e0e3

@ ======================================================================
@ sub_0204D1F4  [arm]  addr=0x0204D1F4 size=0x118  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204D1F4, sub_0201E910, sub_0204C2CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D1F4:
    .arm
    cmp      r8, r3                   @ 0204D1F4 030058e1
    addeq    r2, sl, r5, lsl #4       @ 0204D1F8 05228a00
    ldreq    r2, [r2, #0x118]         @ 0204D1FC 18219205
    add      r6, sl, r5, lsl #4       @ 0204D200 05628ae0
    cmpeq    r2, #0                   @ 0204D204 00005203
    moveq    r8, r5                   @ 0204D208 0580a001
    ldr      r2, [r6, #0x118]         @ 0204D20C 182196e5
    add      r5, r5, #1               @ 0204D210 015085e2
    cmp      r1, r2                   @ 0204D214 020051e1
    addeq    r2, r6, #0x100           @ 0204D218 012c8602
    ldrheq   r6, [r4, #2]             @ 0204D21C b260d401
    ldrheq   r2, [r2, #0x16]          @ 0204D220 b621d201
    cmpeq    r6, r2                   @ 0204D224 02005601
    addeq    r0, r0, #1               @ 0204D228 01008002
    cmp      r5, #0xc8                @ 0204D22C c80055e3
    blt      sub_0204D1F4             @ 0204D230 efffffba
    cmp      r0, #5                   @ 0204D234 050050e3
    addgt    sp, sp, #0xc             @ 0204D238 0cd08dc2
    movgt    r0, #0                   @ 0204D23C 0000a0c3
    popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D240 f08fbdc8
    cmn      r8, #1                   @ 0204D244 010078e3
    addeq    sp, sp, #0xc             @ 0204D248 0cd08d02
    moveq    r0, #0                   @ 0204D24C 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D250 f08fbd08
    ldr      r1, [r4]                 @ 0204D254 001094e5
    ldr      r0, [r4, #4]             @ 0204D258 040094e5
    add      r2, sl, r8, lsl #4       @ 0204D25C 08228ae0
    str      r1, [r2, #0x114]         @ 0204D260 141182e5
    str      r0, [r2, #0x118]         @ 0204D264 180182e5
    bl       sub_0201E910             @ 0204D268 a845ffeb
    mov      r6, r0                   @ 0204D26C 0060a0e1
    bl       sub_0201E910             @ 0204D270 a645ffeb
    mov      r5, r0                   @ 0204D274 0050a0e1
    bl       sub_0201E910             @ 0204D278 a445ffeb
    mov      r4, r0                   @ 0204D27C 0040a0e1
    bl       sub_0201E910             @ 0204D280 a245ffeb
    mov      fp, r0                   @ 0204D284 00b0a0e1
    bl       sub_0201E910             @ 0204D288 a045ffeb
    str      r0, [sp]                 @ 0204D28C 00008de5
    bl       sub_0201E910             @ 0204D290 9e45ffeb
    str      r0, [sp, #4]             @ 0204D294 04008de5
    bl       sub_0201E910             @ 0204D298 9c45ffeb
    str      r0, [sp, #8]             @ 0204D29C 08008de5
    bl       sub_0201E910             @ 0204D2A0 9a45ffeb
    orr      r6, r5, r6, lsl #16      @ 0204D2A4 066885e1
    orr      r5, fp, r4, lsl #16      @ 0204D2A8 04588be1
    ldr      r2, [sp, #4]             @ 0204D2AC 04209de5
    ldr      r1, [sp]                 @ 0204D2B0 00109de5
    add      r4, sl, r8, lsl #4       @ 0204D2B4 08428ae0
    orr      r3, r2, r1, lsl #16      @ 0204D2B8 013882e1
    lsl      r1, r6, #0x18            @ 0204D2BC 061ca0e1
    and      r2, r1, #0xff000000      @ 0204D2C0 ff2401e2
    lsl      r1, r5, #8               @ 0204D2C4 0514a0e1
    lsr      r3, r3, #0x18            @ 0204D2C8 233ca0e1
    and      r5, r3, #0xff            @ 0204D2CC ff5003e2
    ldr      r3, [sp, #8]             @ 0204D2D0 08309de5
    and      r1, r1, #0xff0000        @ 0204D2D4 ff1801e2
    orr      r0, r0, r3, lsl #16      @ 0204D2D8 030880e1
    lsr      r0, r0, #8               @ 0204D2DC 2004a0e1
    and      r0, r0, #0xff00          @ 0204D2E0 ff0c00e2
    orr      r0, r5, r0               @ 0204D2E4 000085e1
    orr      r0, r1, r0               @ 0204D2E8 000081e1
    orr      r1, r2, r0               @ 0204D2EC 001082e1
    str      r1, [r4, #0x11c]         @ 0204D2F0 1c1184e5
    mov      r0, sb                   @ 0204D2F4 0900a0e1
    str      r7, [r4, #0x120]         @ 0204D2F8 207184e5
    bl       sub_0204C2CC             @ 0204D2FC f2fbffeb
    mov      r0, #1                   @ 0204D300 0100a0e3
    add      sp, sp, #0xc             @ 0204D304 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D308 f08fbde8

@ ======================================================================
@ sub_0204D30C  [arm]  addr=0x0204D30C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204D30C:
    .arm
    push     {r4, r5, r6, lr}         @ 0204D30C 70402de9
    ldr      r6, [r1, #4]             @ 0204D310 046091e5
    mov      r5, #0                   @ 0204D314 0050a0e3

@ ======================================================================
@ sub_0204D318  [arm]  addr=0x0204D318 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204D318
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D318:
    .arm
    add      r4, r0, r5, lsl #4       @ 0204D318 054280e0
    ldr      r3, [r4, #0x118]         @ 0204D31C 183194e5
    cmp      r6, r3                   @ 0204D320 030056e1
    addeq    r3, r4, #0x100           @ 0204D324 013c8402
    ldrheq   lr, [r1, #2]             @ 0204D328 b2e0d101
    ldrheq   ip, [r3, #0x16]          @ 0204D32C b6c1d301
    cmpeq    lr, ip                   @ 0204D330 0c005e01
    ldreq    ip, [r4, #0x11c]         @ 0204D334 1cc19405
    cmpeq    r2, ip                   @ 0204D338 0c005201
    moveq    r0, #0                   @ 0204D33C 0000a003
    streq    r0, [r4, #0x118]         @ 0204D340 18018405
    strheq   r0, [r3, #0x16]          @ 0204D344 b601c301
    moveq    r0, #1                   @ 0204D348 0100a003
    popeq    {r4, r5, r6, pc}         @ 0204D34C 7080bd08
    add      r5, r5, #1               @ 0204D350 015085e2
    cmp      r5, #0xc8                @ 0204D354 c80055e3
    blt      sub_0204D318             @ 0204D358 eeffffba
    mov      r0, #0                   @ 0204D35C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0204D360 7080bde8

@ ======================================================================
@ timer_0204D364  [arm]  addr=0x0204D364 size=0x14  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204D364:
    .arm
    push     {r3, r4, r5, lr}         @ 0204D364 38402de9
    mov      r5, r0                   @ 0204D368 0050a0e1
    mov      r4, #0                   @ 0204D36C 0040a0e3
    bl       timer_020358B4           @ 0204D370 4fa1ffeb
    mov      r1, r4                   @ 0204D374 0410a0e1

@ ======================================================================
@ sub_0204D378  [arm]  addr=0x0204D378 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204D378
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D378:
    .arm
    add      r3, r5, r4, lsl #4       @ 0204D378 043285e0
    ldr      r2, [r3, #0x118]         @ 0204D37C 182193e5
    cmp      r2, #0                   @ 0204D380 000052e3
    beq      loc_0204D398             @ 0204D384 0300000a
    ldr      r2, [r3, #0x120]         @ 0204D388 202193e5
    sub      r2, r0, r2               @ 0204D38C 022040e0
    cmp      r2, #0xfa0               @ 0204D390 fa0e52e3
    strhi    r1, [r3, #0x118]         @ 0204D394 18118385
loc_0204D398:
    add      r4, r4, #1               @ 0204D398 014084e2
    cmp      r4, #0xc8                @ 0204D39C c80054e3
    blt      sub_0204D378             @ 0204D3A0 f4ffffba
    pop      {r3, r4, r5, pc}         @ 0204D3A4 3880bde8

@ ======================================================================
@ sub_0204D3A8  [arm]  addr=0x0204D3A8 size=0x560  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, sub_0204C6DC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204D3A8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204D3A8 f04f2de9
    sub      sp, sp, #0x18c           @ 0204D3AC 63df4de2
    sub      sp, sp, #0x400           @ 0204D3B0 01db4de2
    mov      r7, r3                   @ 0204D3B4 0370a0e1
    mov      sb, r0                   @ 0204D3B8 0090a0e1
    mov      r6, r1                   @ 0204D3BC 0160a0e1
    mov      r1, #0                   @ 0204D3C0 0010a0e3
    mov      r8, r2                   @ 0204D3C4 0280a0e1
    ldr      r3, [pc, #0x4fc]         @ 0204D3C8 fc349fe5 | ptr 0x0214F83C
    mov      r0, #3                   @ 0204D3CC 0300a0e3
    mov      r2, #0x40                @ 0204D3D0 4020a0e3
    str      r1, [sp, #0x588]         @ 0204D3D4 88158de5
    mov      r4, r1                   @ 0204D3D8 0140a0e1
    bl       sub_02035E3C             @ 0204D3DC 96a2ffeb
    cmp      sb, #0                   @ 0204D3E0 000059e3
    ldreq    r0, [pc, #0x4e4]         @ 0204D3E4 e4049f05 | ptr 0x0214E5E8
    add      fp, sp, #0x10            @ 0204D3E8 10b08de2
    ldreq    sb, [r0]                 @ 0204D3EC 00909005
    ldrsb    r0, [r6]                 @ 0204D3F0 d000d6e1
    cmp      r0, #0x3b                @ 0204D3F4 3b0050e3
    bne      loc_0204D454             @ 0204D3F8 1500001a
    ldr      r0, [sb, #0xd4]          @ 0204D3FC d40099e5
    mov      r1, #0                   @ 0204D400 0010a0e3
    cmp      r0, #0                   @ 0204D404 000050e3
    mov      r0, #3                   @ 0204D408 0300a0e3
    beq      loc_0204D43C             @ 0204D40C 0a00000a
    ldr      r3, [pc, #0x4bc]         @ 0204D410 bc349fe5 | ptr 0x0214F854
    mov      r2, #8                   @ 0204D414 0820a0e3
    bl       sub_02035E3C             @ 0204D418 87a2ffeb
    ldr      r3, [sb, #0xd4]          @ 0204D41C d43099e5
    mov      r0, r6                   @ 0204D420 0600a0e1
    mov      r1, r8                   @ 0204D424 0810a0e1
    mov      r2, r7                   @ 0204D428 0720a0e1
    blx      r3                       @ 0204D42C 33ff2fe1
    add      sp, sp, #0x18c           @ 0204D430 63df8de2
    add      sp, sp, #0x400           @ 0204D434 01db8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D438 f08fbde8
loc_0204D43C:
    ldr      r3, [pc, #0x494]         @ 0204D43C 94349fe5 | ptr 0x0214F87C
    mov      r2, #2                   @ 0204D440 0220a0e3
    bl       sub_02035E3C             @ 0204D444 7ca2ffeb
    add      sp, sp, #0x18c           @ 0204D448 63df8de2
    add      sp, sp, #0x400           @ 0204D44C 01db8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D450 f08fbde8
loc_0204D454:
    cmp      r8, #7                   @ 0204D454 070058e3
    andge    r0, r0, #0xff            @ 0204D458 ff0000a2
    cmpge    r0, #0xfe                @ 0204D45C fe0050a3
    ldrbeq   r0, [r6, #1]             @ 0204D460 0100d605
    cmpeq    r0, #0xfd                @ 0204D464 fd005003
    addne    sp, sp, #0x18c           @ 0204D468 63df8d12
    addne    sp, sp, #0x400           @ 0204D46C 01db8d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D470 f08fbd18
    ldr      r0, [sb, #0xb8]          @ 0204D474 b80099e5
    add      r5, r6, #3               @ 0204D478 035086e2
    cmp      r0, #0                   @ 0204D47C 000050e3
    strgt    r4, [sb, #0xb8]          @ 0204D480 b84089c5
    ldrsb    r4, [r6, #2]             @ 0204D484 d240d6e1
    mov      r0, fp                   @ 0204D488 0b00a0e1
    mov      r2, r5                   @ 0204D48C 0520a0e1
    mov      r1, r4                   @ 0204D490 0410a0e1
    add      r6, r6, #7               @ 0204D494 076086e2
    sub      r8, r8, #7               @ 0204D498 078048e2
    bl       sub_0204C6DC             @ 0204D49C 8efcffeb
    cmp      r4, #9                   @ 0204D4A0 090054e3
    addhi    sp, sp, #0x18c           @ 0204D4A4 63df8d82
    addhi    sp, sp, #0x400           @ 0204D4A8 01db8d82
    pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204D4AC f08fbd88
    add      sl, sp, #0x10            @ 0204D4B0 10a08de2
    add      pc, pc, r4, lsl #2       @ 0204D4B4 04f18fe0
    .word    0xE1A00000          @ 0204D4B8
    .word    0xEA000016          @ 0204D4BC
    .word    0xEA00003F          @ 0204D4C0
    .word    0xEA000072          @ 0204D4C4
    .word    0xEA0000E0          @ 0204D4C8
    .word    0xEA000082          @ 0204D4CC
    .word    0xEA0000DE          @ 0204D4D0
    .word    0xEA0000A4          @ 0204D4D4
    .word    0xEA0000DC          @ 0204D4D8
    .word    0xEA0000D6          @ 0204D4DC
    .word    0xEAFFFFFF          @ 0204D4E0
    .word    0xE59F33F0          @ 0204D4E4
    .word    0xE3A00003          @ 0204D4E8
    .word    0xE3A01000          @ 0204D4EC
    .word    0xE3A02008          @ 0204D4F0
    .word    0xEBFFA250          @ 0204D4F4
    .word    0xE1A00009          @ 0204D4F8
    .word    0xE1A0100B          @ 0204D4FC
    .word    0xE1A02007          @ 0204D500
    .word    0xEBFFFF25          @ 0204D504
    .word    0xE3500000          @ 0204D508
    .word    0x1A0000D2          @ 0204D50C
    .word    0xE28DDF63          @ 0204D510
    .word    0xE28DDB01          @ 0204D514
    .word    0xE8BD8FF0          @ 0204D518
    .word    0xE59F33BC          @ 0204D51C
    .word    0xE3A00003          @ 0204D520
    .word    0xE3A01000          @ 0204D524
    .word    0xE3A02008          @ 0204D528
    .word    0xEBFFA242          @ 0204D52C
    .word    0xE5D90110          @ 0204D530
    .word    0xE2000080          @ 0204D534
    .word    0xE3500080          @ 0204D538
    .word    0x1A000017          @ 0204D53C
    .word    0xE3580004          @ 0204D540
    .word    0xB28DDF63          @ 0204D544
    .word    0xB28DDB01          @ 0204D548
    .word    0xB8BD8FF0          @ 0204D54C
    .word    0xE4964004          @ 0204D550
    .word    0xE1A00009          @ 0204D554
    .word    0xE1A02C24          @ 0204D558
    .word    0xE1A01424          @ 0204D55C
    .word    0xE1A03404          @ 0204D560
    .word    0xE1A04C04          @ 0204D564
    .word    0xE20220FF          @ 0204D568
    .word    0xE2011CFF          @ 0204D56C
    .word    0xE20338FF          @ 0204D570
    .word    0xE1821001          @ 0204D574
    .word    0xE1832001          @ 0204D578
    .word    0xE20444FF          @ 0204D57C
    .word    0xE1A01007          @ 0204D580
    .word    0xE1842002          @ 0204D584
    .word    0xE2488004          @ 0204D588
    .word    0xEBFFFF5E          @ 0204D58C
    .word    0xE3500000          @ 0204D590
    .word    0x028DDF63          @ 0204D594
    .word    0x028DDB01          @ 0204D598
    .word    0x08BD8FF0          @ 0204D59C
    .word    0xE28D1010          @ 0204D5A0
    .word    0xE1A00009          @ 0204D5A4
    .word    0xE1A02006          @ 0204D5A8
    .word    0xE1A03008          @ 0204D5AC
    .word    0xE58D7000          @ 0204D5B0
    .word    0xEBFFFDFB          @ 0204D5B4
    .word    0xE28DDF63          @ 0204D5B8
    .word    0xE28DDB01          @ 0204D5BC
    .word    0xE8BD8FF0          @ 0204D5C0
    .word    0xE3A0A000          @ 0204D5C4
    .word    0xE59F3314          @ 0204D5C8
    .word    0xE1A0100A          @ 0204D5CC
    .word    0xE3A00003          @ 0204D5D0
    .word    0xE3A02008          @ 0204D5D4
    .word    0xEBFFA217          @ 0204D5D8
    .word    0xE3A0B008          @ 0204D5DC
    .word    0xE3A04003          @ 0204D5E0
    .word    0xE089000A          @ 0204D5E4
    .word    0xE19510DA          @ 0204D5E8
    .word    0xE1D008D4          @ 0204D5EC
    .word    0xE1510000          @ 0204D5F0
    .word    0x128DDF63          @ 0204D5F4
    .word    0x128DDB01          @ 0204D5F8
    .word    0x18BD8FF0          @ 0204D5FC
    .word    0xE28AA001          @ 0204D600
    .word    0xE35A0004          @ 0204D604
    .word    0xBAFFFFF5          @ 0204D608
    .word    0xE358000F          @ 0204D60C
    .word    0xBA000019          @ 0204D610
    .word    0xE0865008          @ 0204D614
    .word    0xE59F12C8          @ 0204D618
    .word    0xE28D2008          @ 0204D61C
    .word    0xE245000F          @ 0204D620
    .word    0xEBFF3646          @ 0204D624
    .word    0xE59D0008          @ 0204D628
    .word    0xE59F32B8          @ 0204D62C
    .word    0xE5C90110          @ 0204D630
    .word    0xE20010FF          @ 0204D634
    .word    0xE58D1000          @ 0204D638
    .word    0xE1A00004          @ 0204D63C
    .word    0xE1A0200B          @ 0204D640
    .word    0xE3A01004          @ 0204D644
    .word    0xEBFFA1FB          @ 0204D648
    .word    0xE59900A8          @ 0204D64C
    .word    0xE3500000          @ 0204D650
    .word    0x0A000003          @ 0204D654
    .word    0xE1A00009          @ 0204D658
    .word    0xE245100D          @ 0204D65C
    .word    0xEBFFFC50          @ 0204D660
    .word    0xEA000004          @ 0204D664
    .word    0xE59F3280          @ 0204D668
    .word    0xE1A00004          @ 0204D66C
    .word    0xE1A0200B          @ 0204D670
    .word    0xE3A01000          @ 0204D674
    .word    0xEBFFA1EF          @ 0204D678
    .word    0xE28D1010          @ 0204D67C
    .word    0xE1A00009          @ 0204D680
    .word    0xE1A02006          @ 0204D684
    .word    0xE1A03008          @ 0204D688
    .word    0xEBFFFC1E          @ 0204D68C
    .word    0xEA000071          @ 0204D690
    .word    0xE59F3258          @ 0204D694
    .word    0xE3A00003          @ 0204D698
    .word    0xE3A01000          @ 0204D69C
    .word    0xE3A02008          @ 0204D6A0
    .word    0xEBFFA1E4          @ 0204D6A4
    .word    0xE59D0588          @ 0204D6A8
    .word    0xE3580020          @ 0204D6AC
    .word    0xC3A08020          @ 0204D6B0
    .word    0xE3A03005          @ 0204D6B4
    .word    0xE1A01006          @ 0204D6B8
    .word    0xE1A02008          @ 0204D6BC
    .word    0xE08A0000          @ 0204D6C0
    .word    0xE5CD3010          @ 0204D6C4
    .word    0xEBFF3BBC          @ 0204D6C8
    .word    0xE59D0588          @ 0204D6CC
    .word    0xE0800008          @ 0204D6D0
    .word    0xE58D0588          @ 0204D6D4
    .word    0xEA00005F          @ 0204D6D8
    .word    0xE3A04000          @ 0204D6DC
    .word    0xE59F3210          @ 0204D6E0
    .word    0xE1A01004          @ 0204D6E4
    .word    0xE3A00003          @ 0204D6E8
    .word    0xE3A02002          @ 0204D6EC
    .word    0xEBFFA1D1          @ 0204D6F0
    .word    0xE59910B8          @ 0204D6F4
    .word    0xE2440001          @ 0204D6F8
    .word    0xE1510000          @ 0204D6FC
    .word    0x028DDF63          @ 0204D700
    .word    0x028DDB01          @ 0204D704
    .word    0x08BD8FF0          @ 0204D708
    .word    0xE0890004          @ 0204D70C
    .word    0xE19510D4          @ 0204D710
    .word    0xE1D008D4          @ 0204D714
    .word    0xE1510000          @ 0204D718
    .word    0x128DDF63          @ 0204D71C
    .word    0x128DDB01          @ 0204D720
    .word    0x18BD8FF0          @ 0204D724
    .word    0xE2844001          @ 0204D728
    .word    0xE3540004          @ 0204D72C
    .word    0xBAFFFFF5          @ 0204D730
    .word    0xE3580002          @ 0204D734
    .word    0xB28DDF63          @ 0204D738
    .word    0xB28DDB01          @ 0204D73C
    .word    0xB8BD8FF0          @ 0204D740
    .word    0xE3E00000          @ 0204D744
    .word    0xE58900B8          @ 0204D748
    .word    0xE1D600D0          @ 0204D74C
    .word    0xE599210C          @ 0204D750
    .word    0xE599309C          @ 0204D754
    .word    0xE2861001          @ 0204D758
    .word    0xE12FFF33          @ 0204D75C
    .word    0xE28DDF63          @ 0204D760
    .word    0xE28DDB01          @ 0204D764
    .word    0xE8BD8FF0          @ 0204D768
    .word    0xE3A04000          @ 0204D76C
    .word    0xE59F3184          @ 0204D770
    .word    0xE1A01004          @ 0204D774
    .word    0xE3A00003          @ 0204D778
    .word    0xE3A02008          @ 0204D77C
    .word    0xEBFFA1AD          @ 0204D780
    .word    0xE1A0200A          @ 0204D784
    .word    0xE0890004          @ 0204D788
    .word    0xE19510D4          @ 0204D78C
    .word    0xE1D008D4          @ 0204D790
    .word    0xE1510000          @ 0204D794
    .word    0x128DDF63          @ 0204D798
    .word    0x128DDB01          @ 0204D79C
    .word    0x18BD8FF0          @ 0204D7A0
    .word    0xE2844001          @ 0204D7A4
    .word    0xE58D400C          @ 0204D7A8
    .word    0xE3540004          @ 0204D7AC
    .word    0xBAFFFFF4          @ 0204D7B0
    .word    0xE3580004          @ 0204D7B4
    .word    0xB28DDF63          @ 0204D7B8
    .word    0xB28DDB01          @ 0204D7BC
    .word    0xB8BD8FF0          @ 0204D7C0
    .word    0xE3A00007          @ 0204D7C4
    .word    0xE5CD0010          @ 0204D7C8
    .word    0xE5D64000          @ 0204D7CC
    .word    0xE59D0588          @ 0204D7D0
    .word    0xE5D61001          @ 0204D7D4
    .word    0xE0825000          @ 0204D7D8
    .word    0xE7C24000          @ 0204D7DC
    .word    0xE5C51001          @ 0204D7E0
    .word    0xE5D63002          @ 0204D7E4
    .word    0xE5D62003          @ 0204D7E8
    .word    0xE28D000C          @ 0204D7EC
    .word    0xE5C01001          @ 0204D7F0
    .word    0xE5C53002          @ 0204D7F4
    .word    0xE5C52003          @ 0204D7F8
    .word    0xE59D1588          @ 0204D7FC
    .word    0xE5C02003          @ 0204D800
    .word    0xE2812004          @ 0204D804
    .word    0xE5C04000          @ 0204D808
    .word    0xE5C03002          @ 0204D80C
    .word    0xE59D100C          @ 0204D810
    .word    0xE1A00009          @ 0204D814
    .word    0xE58D2588          @ 0204D818
    .word    0xEBFFFE46          @ 0204D81C
    .word    0xE3500000          @ 0204D820
    .word    0x1A00000C          @ 0204D824
    .word    0xE1A00009          @ 0204D828
    .word    0xE2861004          @ 0204D82C
    .word    0xE2482004          @ 0204D830
    .word    0xEBFFFDEF          @ 0204D834
    .word    0xEA000007          @ 0204D838
    .word    0xE59F30BC          @ 0204D83C
    .word    0xE3A00003          @ 0204D840
    .word    0xE3A01000          @ 0204D844
    .word    0xE3A02010          @ 0204D848
    .word    0xEBFFA17A          @ 0204D84C
    .word    0xE28DDF63          @ 0204D850
    .word    0xE28DDB01          @ 0204D854
    .word    0xE8BD8FF0          @ 0204D858
    .word    0xE58D7000          @ 0204D85C
    .word    0xE3A00008          @ 0204D860
    .word    0xE58D0004          @ 0204D864
    .word    0xE28D7010          @ 0204D868
    .word    0xE3A06000          @ 0204D86C
    .word    0xE5990000          @ 0204D870
    .word    0xE59D2588          @ 0204D874
    .word    0xE1A01007          @ 0204D878
    .word    0xE1A03006          @ 0204D87C
    .word    0xEBFF9EEB          @ 0204D880
    .word    0xE59D2588          @ 0204D884
    .word    0xE3A05003          @ 0204D888
    .word    0xE58D2000          @ 0204D88C
    .word    0xE59F306C          @ 0204D890
    .word    0xE1A00005          @ 0204D894
    .word    0xE1A01006          @ 0204D898
    .word    0xE3A02010          @ 0204D89C
    .word    0xEBFFA165          @ 0204D8A0
    .word    0xE59D4588          @ 0204D8A4
    .word    0xE1A00005          @ 0204D8A8
    .word    0xE1A01006          @ 0204D8AC
    .word    0xE1A03007          @ 0204D8B0
    .word    0xE3A02020          @ 0204D8B4
    .word    0xE58D4000          @ 0204D8B8
    .word    0xEBFFA194          @ 0204D8BC
    .word    0xE28DDF63          @ 0204D8C0
    .word    0xE28DDB01          @ 0204D8C4
    .word    0xE8BD8FF0          @ 0204D8C8
    .word    0x0214F83C          @ 0204D8CC
    .word    0x0214E5E8          @ 0204D8D0
    .word    0x0214F854          @ 0204D8D4
    .word    0x0214F87C          @ 0204D8D8
    .word    0x0214F8B8          @ 0204D8DC
    .word    0x0214F8E0          @ 0204D8E0
    .word    0x0214F8FC          @ 0204D8E4
    .word    0x0214F91C          @ 0204D8E8 | ptr to string "%02x"
    .word    0x0214F924          @ 0204D8EC
    .word    0x0214F944          @ 0204D8F0
    .word    0x0214F974          @ 0204D8F4
    .word    0x0214F990          @ 0204D8F8
    .word    0x0214F9B0          @ 0204D8FC
    .word    0x0214F9D4          @ 0204D900
    .word    0x0214F9F4          @ 0204D904

@ ======================================================================
@ timer_0204D908  [arm]  addr=0x0204D908 size=0x9C  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_0204C6DC, sub_02035434, timer_020358B4, sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204D908:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204D908 f8402de9
    sub      sp, sp, #0x2f8           @ 0204D90C bedf4de2
    sub      sp, sp, #0x800           @ 0204D910 02db4de2
    add      r5, sp, #0x500           @ 0204D914 055c8de2
    mov      r7, r0                   @ 0204D918 0070a0e1
    add      r5, r5, #0x7c            @ 0204D91C 7c5085e2
    mov      r4, #8                   @ 0204D920 0840a0e3
    mov      r6, #0                   @ 0204D924 0060a0e3
    mov      r0, r5                   @ 0204D928 0500a0e1
    mov      r1, r4                   @ 0204D92C 0410a0e1
    add      r2, r7, #0x84            @ 0204D930 842087e2
    str      r6, [sp, #0xaf4]         @ 0204D934 f46a8de5
    bl       sub_0204C6DC             @ 0204D938 67fbffeb
    add      r0, r7, #0xcc            @ 0204D93C cc0087e2
    stm      sp, {r0, r4}             @ 0204D940 11008de8
    ldr      r0, [r7]                 @ 0204D944 000097e5
    ldr      r2, [sp, #0xaf4]         @ 0204D948 f42a9de5
    mov      r1, r5                   @ 0204D94C 0510a0e1
    mov      r3, r6                   @ 0204D950 0630a0e1
    bl       sub_02035434             @ 0204D954 b69effeb
    bl       timer_020358B4           @ 0204D958 d59fffeb
    mov      lr, sp                   @ 0204D95C 0de0a0e1
    str      r0, [r7, #0xb0]          @ 0204D960 b00087e5
    mov      ip, #0x57                @ 0204D964 57c0a0e3
loc_0204D968:
    ldm      r5!, {r0, r1, r2, r3}    @ 0204D968 0f00b5e8
    stm      lr!, {r0, r1, r2, r3}    @ 0204D96C 0f00aee8
    subs     ip, ip, #1               @ 0204D970 01c05ce2
    bne      loc_0204D968             @ 0204D974 fbffff1a
    ldr      r3, [pc, #0x20]          @ 0204D978 20309fe5 | ptr 0x0214FA1C
    ldm      r5, {r0, r1, r2}         @ 0204D97C 070095e8
    stm      lr, {r0, r1, r2}         @ 0204D980 07008ee8
    mov      r0, #3                   @ 0204D984 0300a0e3
    mov      r1, #0                   @ 0204D988 0010a0e3
    mov      r2, #0x10                @ 0204D98C 1020a0e3
    bl       sub_02035E3C             @ 0204D990 29a1ffeb
    add      sp, sp, #0x2f8           @ 0204D994 bedf8de2
    add      sp, sp, #0x800           @ 0204D998 02db8de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0204D99C f880bde8
    .word    0x0214FA1C          @ 0204D9A0

@ ======================================================================
@ format_0204D9A4  [arm]  addr=0x0204D9A4 size=0x4C  category=format
@   - References strings: "localip%d"
@   - Calls: sub_0204C6DC, sub_0204DA30
@   - Called from 4 known site(s)
@ ======================================================================
format_0204D9A4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204D9A4 f04f2de9
    sub      sp, sp, #0x31c           @ 0204D9A8 c7df4de2
    sub      sp, sp, #0x800           @ 0204D9AC 02db4de2
    mov      sl, r0                   @ 0204D9B0 00a0a0e1
    add      r7, sp, #0x5a0           @ 0204D9B4 5a7e8de2
    mov      sb, r1                   @ 0204D9B8 0190a0e1
    mov      r8, #0                   @ 0204D9BC 0080a0e3
    mov      r0, r7                   @ 0204D9C0 0700a0e1
    add      r2, sl, #0x84            @ 0204D9C4 84208ae2
    mov      r1, #3                   @ 0204D9C8 0310a0e3
    str      r8, [sp, #0xb18]         @ 0204D9CC 188b8de5
    bl       sub_0204C6DC             @ 0204D9D0 41fbffeb
    ldr      r4, [pc, #0x250]         @ 0204D9D4 50429fe5
    ldr      r0, [r4]                 @ 0204D9D8 000094e5
    cmp      r0, #0                   @ 0204D9DC 000050e3
    ble      sub_0204DA30             @ 0204D9E0 120000da
    ldr      fp, [pc, #0x244]         @ 0204D9E4 44b29fe5 | string "localip%d"
    ldr      r5, [pc, #0x244]         @ 0204D9E8 44529fe5
    add      r6, sp, #0x10            @ 0204D9EC 10608de2

@ ======================================================================
@ sub_0204D9F0  [arm]  addr=0x0204D9F0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F4C, sub_0204C304, sub_02073C60, sub_0204D9F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204D9F0:
    .arm
    mov      r0, r6                   @ 0204D9F0 0600a0e1
    mov      r1, fp                   @ 0204D9F4 0b10a0e1
    mov      r2, r8                   @ 0204D9F8 0820a0e1
    bl       sub_02004F4C             @ 0204D9FC 52ddfeeb
    mov      r0, r7                   @ 0204DA00 0700a0e1
    mov      r1, r6                   @ 0204DA04 0610a0e1
    bl       sub_0204C304             @ 0204DA08 3dfaffeb
    ldr      r0, [r5, r8, lsl #2]     @ 0204DA0C 080195e7
    bl       sub_02073C60             @ 0204DA10 929800eb
    mov      r1, r0                   @ 0204DA14 0010a0e1
    mov      r0, r7                   @ 0204DA18 0700a0e1
    bl       sub_0204C304             @ 0204DA1C 38faffeb
    add      r8, r8, #1               @ 0204DA20 018088e2
    ldr      r0, [r4]                 @ 0204DA24 000094e5
    cmp      r8, r0                   @ 0204DA28 000058e1
    blt      sub_0204D9F0             @ 0204DA2C efffffba

@ ======================================================================
@ sub_0204DA30  [arm]  addr=0x0204DA30 size=0x230  category=unknown
@   - References strings: "localport" | "natneg" | "statechanged"
@   - Calls: sub_0204C304, sub_0204C2CC, memcpy_0201C5C0, sub_0204CAD4, sub_02035434, timer_020358B4, sub_02035E3C, sub_02035F14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204DA30:
    .arm
    add      r5, sp, #0x5a0           @ 0204DA30 5a5e8de2
    ldr      r1, [pc, #0x1fc]         @ 0204DA34 fc119fe5 | string "localport"
    mov      r0, r5                   @ 0204DA38 0500a0e1
    mov      r4, #0                   @ 0204DA3C 0040a0e3
    bl       sub_0204C304             @ 0204DA40 2ffaffeb
    ldr      r1, [sl, #0xc0]          @ 0204DA44 c0109ae5
    mov      r0, r5                   @ 0204DA48 0500a0e1
    bl       sub_0204C2CC             @ 0204DA4C 1efaffeb
    ldr      r1, [pc, #0x1e4]         @ 0204DA50 e4119fe5 | string "natneg"
    mov      r0, r5                   @ 0204DA54 0500a0e1
    bl       sub_0204C304             @ 0204DA58 29faffeb
    ldr      r0, [sl, #0xc8]          @ 0204DA5C c8009ae5
    ldr      r1, [pc, #0x1d8]         @ 0204DA60 d8119fe5 | ptr 0x0214FA58
    cmp      r0, #0                   @ 0204DA64 000050e3
    ldreq    r1, [pc, #0x1d4]         @ 0204DA68 d4119f05 | ptr 0x0214FA5C
    mov      r0, r5                   @ 0204DA6C 0500a0e1
    bl       sub_0204C304             @ 0204DA70 23faffeb
    cmp      sb, #0                   @ 0204DA74 000059e3
    beq      loc_0204DA94             @ 0204DA78 0500000a
    ldr      r1, [pc, #0x1c4]         @ 0204DA7C c4119fe5 | string "statechanged"
    mov      r0, r5                   @ 0204DA80 0500a0e1
    bl       sub_0204C304             @ 0204DA84 1efaffeb
    mov      r0, r5                   @ 0204DA88 0500a0e1
    mov      r1, sb                   @ 0204DA8C 0910a0e1
    bl       sub_0204C2CC             @ 0204DA90 0dfaffeb
loc_0204DA94:
    ldr      r1, [pc, #0x1b0]         @ 0204DA94 b0119fe5 | string "gamename"
    mov      r0, r5                   @ 0204DA98 0500a0e1
    bl       sub_0204C304             @ 0204DA9C 18faffeb
    mov      r0, r5                   @ 0204DAA0 0500a0e1
    add      r1, sl, #4               @ 0204DAA4 04108ae2
    bl       sub_0204C304             @ 0204DAA8 15faffeb
    ldr      r0, [sl, #0xa8]          @ 0204DAAC a8009ae5
    cmp      r0, #0                   @ 0204DAB0 000050e3
    beq      loc_0204DAEC             @ 0204DAB4 0c00000a
    ldr      r1, [pc, #0x190]         @ 0204DAB8 90119fe5 | string "publicip"
    mov      r0, r5                   @ 0204DABC 0500a0e1
    bl       sub_0204C304             @ 0204DAC0 0ffaffeb
    ldr      r1, [sl, #0x104]         @ 0204DAC4 04119ae5
    mov      r0, r5                   @ 0204DAC8 0500a0e1
    bl       sub_0204C2CC             @ 0204DACC fef9ffeb
    ldr      r1, [pc, #0x17c]         @ 0204DAD0 7c119fe5 | string "publicport"
    mov      r0, r5                   @ 0204DAD4 0500a0e1
    bl       sub_0204C304             @ 0204DAD8 09faffeb
    add      r0, sl, #0x100           @ 0204DADC 010c8ae2
    ldrh     r1, [r0, #8]             @ 0204DAE0 b810d0e1
    mov      r0, r5                   @ 0204DAE4 0500a0e1
    bl       sub_0204C2CC             @ 0204DAE8 f7f9ffeb
loc_0204DAEC:
    cmp      sb, #2                   @ 0204DAEC 020059e3
    beq      loc_0204DB90             @ 0204DAF0 2600000a
    add      r6, sp, #0x24            @ 0204DAF4 24608de2
    ldr      r2, [sp, #0xb18]         @ 0204DAF8 182b9de5
    add      r1, sp, #0x5a0           @ 0204DAFC 5a1e8de2
    mov      r0, r6                   @ 0204DB00 0600a0e1
    bl       memcpy_0201C5C0          @ 0204DB04 ad3affeb
    ldr      r0, [sp, #0xb18]         @ 0204DB08 180b9de5
    mov      r5, #0xff                @ 0204DB0C ff50a0e3
    str      r0, [sp, #0x59c]         @ 0204DB10 9c058de5
    str      r5, [sp]                 @ 0204DB14 00508de5
    stmib    sp, {r4, r5}             @ 0204DB18 30008de9
    mov      r0, sl                   @ 0204DB1C 0a00a0e1
    mov      r1, r6                   @ 0204DB20 0610a0e1
    mov      r2, r5                   @ 0204DB24 0520a0e1
    mov      r3, r4                   @ 0204DB28 0430a0e1
    str      r4, [sp, #0xc]           @ 0204DB2C 0c408de5
    bl       sub_0204CAD4             @ 0204DB30 e7fbffeb
    ldr      r1, [sp, #0x59c]         @ 0204DB34 9c159de5
    ldr      r0, [pc, #0x118]         @ 0204DB38 18019fe5
    sub      r0, r0, r1               @ 0204DB3C 010040e0
    cmp      r0, #1                   @ 0204DB40 010050e3
    bge      loc_0204DB74             @ 0204DB44 0a0000aa
    ldr      r1, [sp, #0xb18]         @ 0204DB48 181b9de5
    mov      r0, sl                   @ 0204DB4C 0a00a0e1
    str      r1, [sp, #0x59c]         @ 0204DB50 9c158de5
    str      r4, [sp]                 @ 0204DB54 00408de5
    str      r4, [sp, #4]             @ 0204DB58 04408de5
    str      r4, [sp, #8]             @ 0204DB5C 08408de5
    mov      r1, r6                   @ 0204DB60 0610a0e1
    mov      r2, r5                   @ 0204DB64 0520a0e1
    mov      r3, r4                   @ 0204DB68 0430a0e1
    str      r4, [sp, #0xc]           @ 0204DB6C 0c408de5
    bl       sub_0204CAD4             @ 0204DB70 d7fbffeb
loc_0204DB74:
    ldr      r2, [sp, #0x59c]         @ 0204DB74 9c259de5
    add      r0, sp, #0x5a0           @ 0204DB78 5a0e8de2
    add      r1, sp, #0x24            @ 0204DB7C 24108de2
    bl       memcpy_0201C5C0          @ 0204DB80 8e3affeb
    ldr      r0, [sp, #0x59c]         @ 0204DB84 9c059de5
    str      r0, [sp, #0xb18]         @ 0204DB88 180b8de5
    b        loc_0204DBAC             @ 0204DB8C 060000ea
loc_0204DB90:
    ldr      r1, [sp, #0xb18]         @ 0204DB90 181b9de5
    ldr      r0, [pc, #0xbc]          @ 0204DB94 bc009fe5
    sub      r0, r0, r1               @ 0204DB98 010040e0
    cmp      r0, #1                   @ 0204DB9C 010050e3
    addge    r0, r1, #1               @ 0204DBA0 010081a2
    strge    r0, [sp, #0xb18]         @ 0204DBA4 180b8da5
    strbge   r4, [r5, r1]             @ 0204DBA8 0140c5a7
loc_0204DBAC:
    add      r0, sl, #0xcc            @ 0204DBAC cc008ae2
    str      r0, [sp]                 @ 0204DBB0 00008de5
    mov      r0, #8                   @ 0204DBB4 0800a0e3
    str      r0, [sp, #4]             @ 0204DBB8 04008de5
    ldr      r0, [sl]                 @ 0204DBBC 00009ae5
    ldr      r2, [sp, #0xb18]         @ 0204DBC0 182b9de5
    add      r1, sp, #0x5a0           @ 0204DBC4 5a1e8de2
    mov      r3, r4                   @ 0204DBC8 0430a0e1
    bl       sub_02035434             @ 0204DBCC 189effeb
    bl       timer_020358B4           @ 0204DBD0 379fffeb
    cmp      sb, #0                   @ 0204DBD4 000059e3
    str      r0, [sl, #0xac]          @ 0204DBD8 ac008ae5
    str      r0, [sl, #0xb0]          @ 0204DBDC b0008ae5
    strne    r4, [sl, #0xb4]          @ 0204DBE0 b4408a15
    ldr      r2, [sp, #0xb18]         @ 0204DBE4 182b9de5
    mov      r6, #3                   @ 0204DBE8 0360a0e3
    str      r2, [sp]                 @ 0204DBEC 00208de5
    ldr      r3, [pc, #0x64]          @ 0204DBF0 64309fe5 | ptr 0x0214FA94
    mov      r0, r6                   @ 0204DBF4 0600a0e1
    mov      r1, r4                   @ 0204DBF8 0410a0e1
    mov      r2, #0x10                @ 0204DBFC 1020a0e3
    bl       sub_02035E3C             @ 0204DC00 8da0ffeb
    ldr      r5, [sp, #0xb18]         @ 0204DC04 185b9de5
    add      r3, sp, #0x5a0           @ 0204DC08 5a3e8de2
    mov      r0, r6                   @ 0204DC0C 0600a0e1
    mov      r1, r4                   @ 0204DC10 0410a0e1
    mov      r2, #0x20                @ 0204DC14 2020a0e3
    str      r5, [sp]                 @ 0204DC18 00508de5
    bl       sub_02035F14             @ 0204DC1C bca0ffeb
    add      sp, sp, #0x31c           @ 0204DC20 c7df8de2
    add      sp, sp, #0x800           @ 0204DC24 02db8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204DC28 f08fbde8
    .word    0x02164DDC          @ 0204DC2C
    .word    0x0214FA38          @ 0204DC30 | ptr to string "localip%d"
    .word    0x02164DE0          @ 0204DC34
    .word    0x0214FA44          @ 0204DC38 | ptr to string "localport"
    .word    0x0214FA50          @ 0204DC3C | ptr to string "natneg"
    .word    0x0214FA58          @ 0204DC40
    .word    0x0214FA5C          @ 0204DC44
    .word    0x0214FA60          @ 0204DC48 | ptr to string "statechanged"
    .word    0x0214FA70          @ 0204DC4C | ptr to string "gamename"
    .word    0x0214FA7C          @ 0204DC50 | ptr to string "publicip"
    .word    0x0214FA88          @ 0204DC54 | ptr to string "publicport"
    .word    0x00000578          @ 0204DC58
    .word    0x0214FA94          @ 0204DC5C

@ ======================================================================
@ sub_0204DC60  [arm]  addr=0x0204DC60 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EB5C
@   - Called from 3 known site(s)
@ ======================================================================
sub_0204DC60:
    .arm
    push     {r3, r4, r5, lr}         @ 0204DC60 38402de9
    ldr      r4, [pc, #0x34]          @ 0204DC64 34409fe5 | ptr 0x0214FC10
    mov      r5, r0                   @ 0204DC68 0050a0e1
    ldr      r1, [r4, #0x7c]          @ 0204DC6C 7c1094e5
    bl       sub_0201EB5C             @ 0204DC70 b943ffeb
    cmp      r0, #0                   @ 0204DC74 000050e3
    beq      loc_0204DC90             @ 0204DC78 0400000a
    ldr      r1, [r4, #0x80]          @ 0204DC7C 801094e5
    mov      r0, r5                   @ 0204DC80 0500a0e1
    bl       sub_0201EB5C             @ 0204DC84 b443ffeb
    cmp      r0, #0                   @ 0204DC88 000050e3
    bne      loc_0204DC98             @ 0204DC8C 0100001a
loc_0204DC90:
    mov      r0, #1                   @ 0204DC90 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0204DC94 3880bde8
loc_0204DC98:
    mov      r0, #0                   @ 0204DC98 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204DC9C 3880bde8
    .word    0x0214FC10          @ 0204DCA0

@ ======================================================================
@ sub_0204DCA4  [arm]  addr=0x0204DCA4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C, sub_0204DCE0, sub_0204DD04
@   - Called from 3 known site(s)
@ ======================================================================
sub_0204DCA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204DCA4 f8402de9
    sub      sp, sp, #8               @ 0204DCA8 08d04de2
    mov      r5, #3                   @ 0204DCAC 0350a0e3
    mov      r7, r0                   @ 0204DCB0 0070a0e1
    mov      r4, #4                   @ 0204DCB4 0440a0e3
    mov      r6, r1                   @ 0204DCB8 0160a0e1
    ldr      r3, [pc, #0x6c]          @ 0204DCBC 6c309fe5 | ptr 0x02150008
    mov      r0, r5                   @ 0204DCC0 0500a0e1
    mov      r1, r4                   @ 0204DCC4 0410a0e1
    mov      r2, #0x40                @ 0204DCC8 4020a0e3
    bl       sub_02035E3C             @ 0204DCCC 5aa0ffeb
    cmp      r7, #0x32                @ 0204DCD0 320057e3
    blt      sub_0204DCE0             @ 0204DCD4 010000ba
    cmp      r7, #0xfe                @ 0204DCD8 fe0057e3
    ble      sub_0204DD04             @ 0204DCDC 080000da

@ ======================================================================
@ sub_0204DCE0  [arm]  addr=0x0204DCE0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204DCE0:
    .arm
    ldr      r3, [pc, #0x4c]          @ 0204DCE0 4c309fe5 | ptr 0x02150020
    str      r7, [sp]                 @ 0204DCE4 00708de5
    mov      r0, #3                   @ 0204DCE8 0300a0e3
    mov      r1, #4                   @ 0204DCEC 0410a0e3
    mov      r2, #2                   @ 0204DCF0 0220a0e3
    str      r6, [sp, #4]             @ 0204DCF4 04608de5
    bl       sub_02035E3C             @ 0204DCF8 4fa0ffeb
    add      sp, sp, #8               @ 0204DCFC 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DD00 f880bde8

@ ======================================================================
@ sub_0204DD04  [arm]  addr=0x0204DD04 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204DD04:
    .arm
    ldr      r3, [pc, #0x2c]          @ 0204DD04 2c309fe5 | ptr 0x0215004C
    str      r7, [sp]                 @ 0204DD08 00708de5
    mov      r0, r5                   @ 0204DD0C 0500a0e1
    mov      r1, r4                   @ 0204DD10 0410a0e1
    mov      r2, #0x10                @ 0204DD14 1020a0e3
    str      r6, [sp, #4]             @ 0204DD18 04608de5
    bl       sub_02035E3C             @ 0204DD1C 46a0ffeb
    ldr      r0, [pc, #0x14]          @ 0204DD20 14009fe5 | ptr 0x0214FC10
    str      r6, [r0, r7, lsl #2]     @ 0204DD24 076180e7
    add      sp, sp, #8               @ 0204DD28 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DD2C f880bde8
    .word    0x02150008          @ 0204DD30
    .word    0x02150020          @ 0204DD34
    .word    0x0215004C          @ 0204DD38
    .word    0x0214FC10          @ 0204DD3C

@ ======================================================================
@ thunk_0204DD40  [arm]  addr=0x0204DD40 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0204DD40:
    .arm
    ldr      ip, [pc, #4]             @ 0204DD40 04c09fe5 | func pointer
    mov      r2, #1                   @ 0204DD44 0120a0e3
    bx       ip                       @ 0204DD48 1cff2fe1
    .word    0x0204DD50          @ 0204DD4C | func pointer -> sub_0204DD50

@ ======================================================================
@ sub_0204DD50  [arm]  addr=0x0204DD50 size=0x16C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, mi_cpu_fill8, thunk_0204EA18, sub_0204DF14, sub_0204E7A8, sub_0204F060, thunk_020069C4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204DD50:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204DD50 f8432de9
    mov      r8, r0                   @ 0204DD54 0080a0e1
    mov      r7, r1                   @ 0204DD58 0170a0e1
    mov      r6, r2                   @ 0204DD5C 0260a0e1
    mov      r4, #1                   @ 0204DD60 0140a0e3
    bl       os_disable_irq           @ 0204DD64 62e5feeb
    ldr      sb, [pc, #0x148]         @ 0204DD68 48919fe5
    mov      r1, #0                   @ 0204DD6C 0010a0e3
    ldr      r2, [sb, #4]             @ 0204DD70 042099e5
    mov      r5, r0                   @ 0204DD74 0050a0e1
    str      r1, [sp]                 @ 0204DD78 00108de5
    cmp      r2, #0                   @ 0204DD7C 000052e3
    beq      loc_0204DD90             @ 0204DD80 0200000a
    bl       os_restore_irq           @ 0204DD84 5fe5feeb
    mov      r0, r4                   @ 0204DD88 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DD8C f883bde8
loc_0204DD90:
    cmp      r8, #0                   @ 0204DD90 000058e3
    bne      loc_0204DDA4             @ 0204DD94 0200001a
    bl       os_restore_irq           @ 0204DD98 5ae5feeb
    mov      r0, r4                   @ 0204DD9C 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DDA0 f883bde8
loc_0204DDA4:
    tst      r8, #0x1f                @ 0204DDA4 1f0018e3
    beq      loc_0204DDB8             @ 0204DDA8 0200000a
    bl       os_restore_irq           @ 0204DDAC 55e5feeb
    mov      r0, r4                   @ 0204DDB0 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DDB4 f883bde8
loc_0204DDB8:
    mov      r0, r8                   @ 0204DDB8 0800a0e1
    mov      r2, r7                   @ 0204DDBC 0720a0e1
    bl       mi_cpu_fill8             @ 0204DDC0 70e8feeb
    cmp      r6, #0                   @ 0204DDC4 000056e3
    ldrbeq   r6, [sb]                 @ 0204DDC8 0060d905
    cmpeq    r6, #0                   @ 0204DDCC 00005603
    bne      loc_0204DDDC             @ 0204DDD0 0100001a
    bl       thunk_0204EA18           @ 0204DDD4 0f0300eb
    mov      r6, r0                   @ 0204DDD8 0060a0e1
loc_0204DDDC:
    add      r0, sp, #0               @ 0204DDDC 00008de2
    mov      r1, r6                   @ 0204DDE0 0610a0e1
    bl       sub_0204DF14             @ 0204DDE4 4a0000eb
    cmp      r0, #0                   @ 0204DDE8 000050e3
    bne      loc_0204DE00             @ 0204DDEC 0300001a
    mov      r0, r5                   @ 0204DDF0 0500a0e1
    bl       os_restore_irq           @ 0204DDF4 43e5feeb
    mov      r0, #1                   @ 0204DDF8 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DDFC f883bde8
loc_0204DE00:
    ldr      r0, [sp]                 @ 0204DE00 00009de5
    cmp      r7, r0                   @ 0204DE04 000057e1
    bge      loc_0204DE1C             @ 0204DE08 030000aa
    mov      r0, r5                   @ 0204DE0C 0500a0e1
    bl       os_restore_irq           @ 0204DE10 3ce5feeb
    mov      r0, #6                   @ 0204DE14 0600a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DE18 f883bde8
loc_0204DE1C:
    ldr      r1, [pc, #0x94]          @ 0204DE1C 94109fe5
    add      r0, r8, #0x1000          @ 0204DE20 010a88e2
    str      r8, [r1, #4]             @ 0204DE24 048081e5
    strb     r4, [r0, #0x2de]         @ 0204DE28 de42c0e5
    ldr      r0, [r1, #4]             @ 0204DE2C 040091e5
    mov      r2, #0                   @ 0204DE30 0020a0e3
    add      r0, r0, #0x1200          @ 0204DE34 120c80e2
    strh     r2, [r0, #0xda]          @ 0204DE38 ba2dc0e1
    ldr      r0, [r1, #4]             @ 0204DE3C 040091e5
    add      r0, r0, #0x1200          @ 0204DE40 120c80e2
    strh     r2, [r0, #0xd8]          @ 0204DE44 b82dc0e1
    ldr      r0, [r1, #4]             @ 0204DE48 040091e5
    add      r0, r0, #0x1000          @ 0204DE4C 010a80e2
    strb     r2, [r0, #0x2dc]         @ 0204DE50 dc22c0e5
    ldr      r0, [r1, #4]             @ 0204DE54 040091e5
    add      r0, r0, #0x1000          @ 0204DE58 010a80e2
    strb     r2, [r0, #0x2dd]         @ 0204DE5C dd22c0e5
    ldr      r0, [r1, #4]             @ 0204DE60 040091e5
    add      r0, r0, #0x1000          @ 0204DE64 010a80e2
    strb     r6, [r0, #0x2df]         @ 0204DE68 df62c0e5
    bl       sub_0204E7A8             @ 0204DE6C 4d0200eb
    bl       sub_0204F060             @ 0204DE70 7a0400eb
    bl       thunk_020069C4           @ 0204DE74 d2e2feeb
    cmp      r0, #0                   @ 0204DE78 000050e3
    bne      loc_0204DE84             @ 0204DE7C 0000001a
    bl       timer_02006954           @ 0204DE80 b3e2feeb
loc_0204DE84:
    bl       thunk_02006BB0           @ 0204DE84 49e3feeb
    cmp      r0, #0                   @ 0204DE88 000050e3
    bne      loc_0204DE94             @ 0204DE8C 0000001a
    bl       irq_02006B74             @ 0204DE90 37e3feeb
loc_0204DE94:
    ldr      r0, [pc, #0x1c]          @ 0204DE94 1c009fe5
    ldr      r0, [r0, #4]             @ 0204DE98 040090e5
    add      r0, r0, #0x294           @ 0204DE9C a50f80e2
    add      r0, r0, #0x1000          @ 0204DEA0 010a80e2
    bl       sub_02006BC0             @ 0204DEA4 45e3feeb
    mov      r0, r5                   @ 0204DEA8 0500a0e1
    bl       os_restore_irq           @ 0204DEAC 15e5feeb
    mov      r0, #0                   @ 0204DEB0 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204DEB4 f883bde8
    .word    0x02164F34          @ 0204DEB8

@ ======================================================================
@ sub_0204DEBC  [arm]  addr=0x0204DEBC size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204DEBC:
    .arm
    push     {r4, lr}                 @ 0204DEBC 10402de9
    bl       os_disable_irq           @ 0204DEC0 0be5feeb
    ldr      r2, [pc, #0x44]          @ 0204DEC4 44209fe5
    ldr      r1, [r2, #4]             @ 0204DEC8 041092e5
    cmp      r1, #0                   @ 0204DECC 000051e3
    bne      loc_0204DEE0             @ 0204DED0 0200001a
    bl       os_restore_irq           @ 0204DED4 0be5feeb
    mov      r0, #1                   @ 0204DED8 0100a0e3
    pop      {r4, pc}                 @ 0204DEDC 1080bde8
loc_0204DEE0:
    add      r1, r1, #0x1000          @ 0204DEE0 011a81e2
    ldrb     r1, [r1, #0x2de]         @ 0204DEE4 de12d1e5
    cmp      r1, #1                   @ 0204DEE8 010051e3
    beq      loc_0204DEFC             @ 0204DEEC 0200000a
    bl       os_restore_irq           @ 0204DEF0 04e5feeb
    mov      r0, #1                   @ 0204DEF4 0100a0e3
    pop      {r4, pc}                 @ 0204DEF8 1080bde8
loc_0204DEFC:
    mov      r4, #0                   @ 0204DEFC 0040a0e3
    str      r4, [r2, #4]             @ 0204DF00 044082e5
    bl       os_restore_irq           @ 0204DF04 ffe4feeb
    mov      r0, r4                   @ 0204DF08 0400a0e1
    pop      {r4, pc}                 @ 0204DF0C 1080bde8
    .word    0x02164F34          @ 0204DF10

@ ======================================================================
@ sub_0204DF14  [arm]  addr=0x0204DF14 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204EA18
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204DF14:
    .arm
    push     {r4, lr}                 @ 0204DF14 10402de9
    mov      r4, r0                   @ 0204DF18 0040a0e1
    cmp      r1, #0                   @ 0204DF1C 000051e3
    bne      loc_0204DF2C             @ 0204DF20 0100001a
    bl       thunk_0204EA18           @ 0204DF24 bb0200eb
    mov      r1, r0                   @ 0204DF28 0010a0e1
loc_0204DF2C:
    cmp      r1, #1                   @ 0204DF2C 010051e3
    moveq    r0, #0x2300              @ 0204DF30 230ca003
    streq    r0, [r4]                 @ 0204DF34 00008405
    beq      loc_0204DF44             @ 0204DF38 0100000a
    mov      r0, #0                   @ 0204DF3C 0000a0e3
    pop      {r4, pc}                 @ 0204DF40 1080bde8
loc_0204DF44:
    mov      r0, #1                   @ 0204DF44 0100a0e3
    pop      {r4, pc}                 @ 0204DF48 1080bde8

@ ======================================================================
@ sub_0204DF4C  [arm]  addr=0x0204DF4C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, sub_0204E688, sub_020120A0, timer_0204F4EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204DF4C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204DF4C f8402de9
    mov      r7, r0                   @ 0204DF50 0070a0e1
    mov      r6, r1                   @ 0204DF54 0160a0e1
    bl       os_disable_irq           @ 0204DF58 e5e4feeb
    ldr      r5, [pc, #0xb0]          @ 0204DF5C b0509fe5
    mov      r4, r0                   @ 0204DF60 0040a0e1
    ldr      r1, [r5, #4]             @ 0204DF64 041095e5
    cmp      r1, #0                   @ 0204DF68 000051e3
    bne      loc_0204DF7C             @ 0204DF6C 0200001a
    bl       os_restore_irq           @ 0204DF70 e4e4feeb
    mov      r0, #1                   @ 0204DF74 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DF78 f880bde8
loc_0204DF7C:
    add      r1, r1, #0x1000          @ 0204DF7C 011a81e2
    ldrb     r1, [r1, #0x2de]         @ 0204DF80 de12d1e5
    cmp      r1, #1                   @ 0204DF84 010051e3
    beq      loc_0204DFA0             @ 0204DF88 0400000a
    cmp      r1, #2                   @ 0204DF8C 020051e3
    beq      loc_0204DFB0             @ 0204DF90 0600000a
    cmp      r1, #3                   @ 0204DF94 030051e3
    beq      loc_0204DFBC             @ 0204DF98 0700000a
    b        loc_0204DFC8             @ 0204DF9C 090000ea
loc_0204DFA0:
    mov      r0, r7                   @ 0204DFA0 0700a0e1
    mov      r1, r6                   @ 0204DFA4 0610a0e1
    bl       sub_0204E688             @ 0204DFA8 b60100eb
    b        loc_0204DFD4             @ 0204DFAC 080000ea
loc_0204DFB0:
    bl       os_restore_irq           @ 0204DFB0 d4e4feeb
    mov      r0, #2                   @ 0204DFB4 0200a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DFB8 f880bde8
loc_0204DFBC:
    bl       os_restore_irq           @ 0204DFBC d1e4feeb
    mov      r0, #0                   @ 0204DFC0 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DFC4 f880bde8
loc_0204DFC8:
    bl       os_restore_irq           @ 0204DFC8 cee4feeb
    mov      r0, #1                   @ 0204DFCC 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204DFD0 f880bde8
loc_0204DFD4:
    bl       sub_020120A0             @ 0204DFD4 3110ffeb
    cmp      r0, #0                   @ 0204DFD8 000050e3
    moveq    r0, #5                   @ 0204DFDC 0500a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0204DFE0 f880bd08
    ldr      r0, [r5, #4]             @ 0204DFE4 040095e5
    add      r0, r0, #0x1000          @ 0204DFE8 010a80e2
    ldrb     r0, [r0, #0x2df]         @ 0204DFEC df02d0e5
    cmp      r0, #1                   @ 0204DFF0 010050e3
    movne    r5, #7                   @ 0204DFF4 0750a013
    bne      loc_0204E004             @ 0204DFF8 0100001a
    bl       timer_0204F4EC           @ 0204DFFC 3a0500eb
    mov      r5, r0                   @ 0204E000 0050a0e1
loc_0204E004:
    mov      r0, r4                   @ 0204E004 0400a0e1
    bl       os_restore_irq           @ 0204E008 bee4feeb
    mov      r0, r5                   @ 0204E00C 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0204E010 f880bde8
    .word    0x02164F34          @ 0204E014

@ ======================================================================
@ timer_0204E018  [arm]  addr=0x0204E018 size=0x98  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, timer_0204F624
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204E018:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E018 38402de9
    bl       os_disable_irq           @ 0204E01C b4e4feeb
    ldr      r1, [pc, #0x84]          @ 0204E020 84109fe5
    mov      r4, r0                   @ 0204E024 0040a0e1
    ldr      r1, [r1, #4]             @ 0204E028 041091e5
    cmp      r1, #0                   @ 0204E02C 000051e3
    bne      loc_0204E040             @ 0204E030 0200001a
    bl       os_restore_irq           @ 0204E034 b3e4feeb
    mov      r0, #1                   @ 0204E038 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0204E03C 3880bde8
loc_0204E040:
    add      r1, r1, #0x1000          @ 0204E040 011a81e2
    ldrb     r2, [r1, #0x2de]         @ 0204E044 de22d1e5
    cmp      r2, #1                   @ 0204E048 010052e3
    beq      loc_0204E06C             @ 0204E04C 0600000a
    cmp      r2, #3                   @ 0204E050 030052e3
    beq      loc_0204E084             @ 0204E054 0a00000a
    cmp      r2, #4                   @ 0204E058 040052e3
    bne      loc_0204E078             @ 0204E05C 0500001a
    bl       os_restore_irq           @ 0204E060 a8e4feeb
    mov      r0, #2                   @ 0204E064 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0204E068 3880bde8
loc_0204E06C:
    bl       os_restore_irq           @ 0204E06C a5e4feeb
    mov      r0, #0                   @ 0204E070 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204E074 3880bde8
loc_0204E078:
    bl       os_restore_irq           @ 0204E078 a2e4feeb
    mov      r0, #1                   @ 0204E07C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0204E080 3880bde8
loc_0204E084:
    ldrb     r0, [r1, #0x2df]         @ 0204E084 df02d1e5
    cmp      r0, #1                   @ 0204E088 010050e3
    movne    r5, #7                   @ 0204E08C 0750a013
    bne      loc_0204E09C             @ 0204E090 0100001a
    bl       timer_0204F624           @ 0204E094 620500eb
    mov      r5, r0                   @ 0204E098 0050a0e1
loc_0204E09C:
    mov      r0, r4                   @ 0204E09C 0400a0e1
    bl       os_restore_irq           @ 0204E0A0 98e4feeb
    mov      r0, r5                   @ 0204E0A4 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204E0A8 3880bde8
    .word    0x02164F34          @ 0204E0AC

@ ======================================================================
@ timer_0204E0B0  [arm]  addr=0x0204E0B0 size=0x20  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0204E140, timer_0204E0D0
@   - Called from 4 known site(s)
@ ======================================================================
timer_0204E0B0:
    .arm
    push     {r3, lr}                 @ 0204E0B0 08402de9
    cmp      r0, #0                   @ 0204E0B4 000050e3
    cmpne    r1, #0                   @ 0204E0B8 00005113
    bne      loc_0204E0C8             @ 0204E0BC 0100001a
    bl       timer_0204E140           @ 0204E0C0 1e0000eb
    pop      {r3, pc}                 @ 0204E0C4 0880bde8
loc_0204E0C8:
    bl       timer_0204E0D0           @ 0204E0C8 000000eb
    pop      {r3, pc}                 @ 0204E0CC 0880bde8

@ ======================================================================
@ timer_0204E0D0  [arm]  addr=0x0204E0D0 size=0x70  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, timer_0204F690
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204E0D0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204E0D0 f8402de9
    mov      r7, r0                   @ 0204E0D4 0070a0e1
    mov      r6, r1                   @ 0204E0D8 0160a0e1
    mov      r5, r2                   @ 0204E0DC 0250a0e1
    bl       os_disable_irq           @ 0204E0E0 83e4feeb
    ldr      r1, [pc, #0x50]          @ 0204E0E4 50109fe5
    mov      r4, r0                   @ 0204E0E8 0040a0e1
    ldr      r1, [r1, #4]             @ 0204E0EC 041091e5
    cmp      r1, #0                   @ 0204E0F0 000051e3
    bne      loc_0204E104             @ 0204E0F4 0200001a
    bl       os_restore_irq           @ 0204E0F8 82e4feeb
    mov      r0, #1                   @ 0204E0FC 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204E100 f880bde8
loc_0204E104:
    add      r0, r1, #0x1000          @ 0204E104 010a81e2
    ldrb     r0, [r0, #0x2df]         @ 0204E108 df02d0e5
    cmp      r0, #1                   @ 0204E10C 010050e3
    movne    r5, #7                   @ 0204E110 0750a013
    bne      loc_0204E12C             @ 0204E114 0400001a
    mov      r0, r7                   @ 0204E118 0700a0e1
    mov      r1, r6                   @ 0204E11C 0610a0e1
    mov      r2, r5                   @ 0204E120 0520a0e1
    bl       timer_0204F690           @ 0204E124 590500eb
    mov      r5, r0                   @ 0204E128 0050a0e1
loc_0204E12C:
    mov      r0, r4                   @ 0204E12C 0400a0e1
    bl       os_restore_irq           @ 0204E130 74e4feeb
    mov      r0, r5                   @ 0204E134 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0204E138 f880bde8
    .word    0x02164F34          @ 0204E13C

@ ======================================================================
@ timer_0204E140  [arm]  addr=0x0204E140 size=0xA0  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, timer_0204E8FC
@   - Called from 2 known site(s)
@ ======================================================================
timer_0204E140:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E140 38402de9
    bl       os_disable_irq           @ 0204E144 6ae4feeb
    ldr      r5, [pc, #0x8c]          @ 0204E148 8c509fe5
    mov      r4, r0                   @ 0204E14C 0040a0e1
    ldr      r1, [r5, #4]             @ 0204E150 041095e5
    cmp      r1, #0                   @ 0204E154 000051e3
    bne      loc_0204E168             @ 0204E158 0200001a
    bl       os_restore_irq           @ 0204E15C 69e4feeb
    mov      r0, #1                   @ 0204E160 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0204E164 3880bde8
loc_0204E168:
    add      r1, r1, #0x1000          @ 0204E168 011a81e2
    ldrb     r1, [r1, #0x2de]         @ 0204E16C de12d1e5
    cmp      r1, #3                   @ 0204E170 030051e3
    beq      loc_0204E1B4             @ 0204E174 0e00000a
    cmp      r1, #6                   @ 0204E178 060051e3
    beq      loc_0204E18C             @ 0204E17C 0200000a
    cmp      r1, #7                   @ 0204E180 070051e3
    beq      loc_0204E1A8             @ 0204E184 0700000a
    b        loc_0204E1C0             @ 0204E188 0c0000ea
loc_0204E18C:
    mov      r0, #7                   @ 0204E18C 0700a0e3
    bl       timer_0204E8FC           @ 0204E190 d90100eb
    ldr      r0, [r5, #4]             @ 0204E194 040095e5
    mov      r1, #4                   @ 0204E198 0410a0e3
    add      r0, r0, #0x1200          @ 0204E19C 120c80e2
    strh     r1, [r0, #0xda]          @ 0204E1A0 ba1dc0e1
    b        loc_0204E1CC             @ 0204E1A4 080000ea
loc_0204E1A8:
    bl       os_restore_irq           @ 0204E1A8 56e4feeb
    mov      r0, #2                   @ 0204E1AC 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0204E1B0 3880bde8
loc_0204E1B4:
    bl       os_restore_irq           @ 0204E1B4 53e4feeb
    mov      r0, #0                   @ 0204E1B8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204E1BC 3880bde8
loc_0204E1C0:
    bl       os_restore_irq           @ 0204E1C0 50e4feeb
    mov      r0, #1                   @ 0204E1C4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0204E1C8 3880bde8
loc_0204E1CC:
    mov      r0, r4                   @ 0204E1CC 0400a0e1
    bl       os_restore_irq           @ 0204E1D0 4ce4feeb
    mov      r0, #3                   @ 0204E1D4 0300a0e3
    pop      {r3, r4, r5, pc}         @ 0204E1D8 3880bde8
    .word    0x02164F34          @ 0204E1DC

@ ======================================================================
@ sub_0204E1E0  [arm]  addr=0x0204E1E0 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq, sub_0204E2AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E1E0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0204E1E0 f0412de9
    mov      r8, r0                   @ 0204E1E4 0080a0e1
    mov      r7, r1                   @ 0204E1E8 0170a0e1
    mov      r6, r2                   @ 0204E1EC 0260a0e1
    bl       os_disable_irq           @ 0204E1F0 3fe4feeb
    mov      r4, r0                   @ 0204E1F4 0040a0e1
    bl       thunk_0204E678           @ 0204E1F8 1e0100eb
    movs     r5, r0                   @ 0204E1FC 0050b0e1
    bne      loc_0204E214             @ 0204E200 0300001a
    mov      r0, r4                   @ 0204E204 0400a0e1
    bl       os_restore_irq           @ 0204E208 3ee4feeb
    mov      r0, #1                   @ 0204E20C 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E210 f081bde8
loc_0204E214:
    add      r0, r5, #0x1000          @ 0204E214 010a85e2
    ldrb     r0, [r0, #0x2de]         @ 0204E218 de02d0e5
    cmp      r0, #3                   @ 0204E21C 030050e3
    beq      loc_0204E238             @ 0204E220 0400000a
    cmp      r0, #8                   @ 0204E224 080050e3
    beq      loc_0204E334             @ 0204E228 4100000a
    cmp      r0, #9                   @ 0204E22C 090050e3
    beq      loc_0204E344             @ 0204E230 4300000a
    b        loc_0204E354             @ 0204E234 460000ea
loc_0204E238:
    cmp      r8, #0                   @ 0204E238 000058e3
    bne      loc_0204E250             @ 0204E23C 0300001a
    mov      r0, r4                   @ 0204E240 0400a0e1
    bl       os_restore_irq           @ 0204E244 2fe4feeb
    mov      r0, #1                   @ 0204E248 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E24C f081bde8
loc_0204E250:
    ldrh     r0, [r8, #0x3c]          @ 0204E250 bc03d8e1
    cmp      r0, #0                   @ 0204E254 000050e3
    beq      loc_0204E26C             @ 0204E258 0300000a
    mov      r0, r4                   @ 0204E25C 0400a0e1
    bl       os_restore_irq           @ 0204E260 28e4feeb
    mov      r0, #1                   @ 0204E264 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E268 f081bde8
loc_0204E26C:
    cmp      r7, #0                   @ 0204E26C 000057e3
    beq      loc_0204E304             @ 0204E270 2300000a
    ldrb     r1, [r7]                 @ 0204E274 0010d7e5
    cmp      r1, #3                   @ 0204E278 030051e3
    bhi      loc_0204E28C             @ 0204E27C 0200008a
    ldrb     r0, [r7, #1]             @ 0204E280 0100d7e5
    cmp      r0, #4                   @ 0204E284 040050e3
    bhs      loc_0204E29C             @ 0204E288 0300002a
loc_0204E28C:
    add      r3, r5, #0x1000          @ 0204E28C 013a85e2
    ldrb     r0, [r3, #0x291]         @ 0204E290 9102d3e5
    cmp      r0, #0x40                @ 0204E294 400050e3
    bls      sub_0204E2AC             @ 0204E298 0300009a
loc_0204E29C:
    mov      r0, r4                   @ 0204E29C 0400a0e1
    bl       os_restore_irq           @ 0204E2A0 18e4feeb
    mov      r0, #1                   @ 0204E2A4 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E2A8 f081bde8

@ ======================================================================
@ sub_0204E2AC  [arm]  addr=0x0204E2AC size=0xE4  category=unknown
@   - Contains a loop
@   - Calls: mi_cpu_copy8, mi_cpu_fill8, sub_0204E5A0, os_restore_irq, timer_0204F798
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E2AC:
    .arm
    strb     r1, [r3, #0x290]         @ 0204E2AC 9012c3e5
    ldrb     r0, [r7]                 @ 0204E2B0 0000d7e5
    cmp      r0, #0                   @ 0204E2B4 000050e3
    bne      loc_0204E2CC             @ 0204E2B8 0300001a
    add      r0, r5, #0x1240          @ 0204E2BC 490d85e2
    mov      r1, #0                   @ 0204E2C0 0010a0e3
    mov      r2, #0x50                @ 0204E2C4 5020a0e3
    b        loc_0204E310             @ 0204E2C8 100000ea
loc_0204E2CC:
    cmp      r0, #3                   @ 0204E2CC 030050e3
    bhi      loc_0204E2F0             @ 0204E2D0 0600008a
    ldrb     ip, [r7, #1]             @ 0204E2D4 01c0d7e5
    add      r0, r7, #2               @ 0204E2D8 020087e2
    add      r1, r5, #0x1240          @ 0204E2DC 491d85e2
    mov      r2, #0x50                @ 0204E2E0 5020a0e3
    strb     ip, [r3, #0x291]         @ 0204E2E4 91c2c3e5
loc_0204E2E8:
    bl       mi_cpu_copy8             @ 0204E2E8 84e7feeb
    b        loc_0204E314             @ 0204E2EC 080000ea
loc_0204E2F0:
    ldrb     r2, [r7, #1]             @ 0204E2F0 0120d7e5
    add      r0, r7, #2               @ 0204E2F4 020087e2
    add      r1, r5, #0x1240          @ 0204E2F8 491d85e2
    strb     r2, [r3, #0x291]         @ 0204E2FC 9122c3e5
    b        loc_0204E2E8             @ 0204E300 f8ffffea
loc_0204E304:
    add      r0, r5, #0x1240          @ 0204E304 490d85e2
    mov      r1, #0                   @ 0204E308 0010a0e3
    mov      r2, #0x54                @ 0204E30C 5420a0e3
loc_0204E310:
    bl       mi_cpu_fill8             @ 0204E310 1ce7feeb
loc_0204E314:
    add      r1, r5, #0x2e0           @ 0204E314 2e1e85e2
    mov      r0, r8                   @ 0204E318 0800a0e1
    add      r1, r1, #0x1000          @ 0204E31C 011a81e2
    mov      r2, #0xc0                @ 0204E320 c020a0e3
    bl       mi_cpu_copy8             @ 0204E324 75e7feeb
    mov      r0, r6                   @ 0204E328 0600a0e1
    bl       sub_0204E5A0             @ 0204E32C 9b0000eb
    b        loc_0204E364             @ 0204E330 0b0000ea
loc_0204E334:
    mov      r0, r4                   @ 0204E334 0400a0e1
    bl       os_restore_irq           @ 0204E338 f2e3feeb
    mov      r0, #2                   @ 0204E33C 0200a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E340 f081bde8
loc_0204E344:
    mov      r0, r4                   @ 0204E344 0400a0e1
    bl       os_restore_irq           @ 0204E348 eee3feeb
    mov      r0, #0                   @ 0204E34C 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E350 f081bde8
loc_0204E354:
    mov      r0, r4                   @ 0204E354 0400a0e1
    bl       os_restore_irq           @ 0204E358 eae3feeb
    mov      r0, #1                   @ 0204E35C 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E360 f081bde8
loc_0204E364:
    add      r0, r5, #0x1000          @ 0204E364 010a85e2
    ldrb     r0, [r0, #0x2df]         @ 0204E368 df02d0e5
    cmp      r0, #1                   @ 0204E36C 010050e3
    movne    r5, #7                   @ 0204E370 0750a013
    bne      loc_0204E380             @ 0204E374 0100001a
    bl       timer_0204F798           @ 0204E378 060500eb
    mov      r5, r0                   @ 0204E37C 0050a0e1
loc_0204E380:
    mov      r0, r4                   @ 0204E380 0400a0e1
    bl       os_restore_irq           @ 0204E384 dfe3feeb
    mov      r0, r5                   @ 0204E388 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 0204E38C f081bde8

@ ======================================================================
@ timer_0204E390  [arm]  addr=0x0204E390 size=0xC4  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, timer_0204E8FC, timer_0204F844
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204E390:
    .arm
    push     {r4, r5, r6, lr}         @ 0204E390 70402de9
    bl       os_disable_irq           @ 0204E394 d6e3feeb
    ldr      r6, [pc, #0xb0]          @ 0204E398 b0609fe5
    mov      r4, r0                   @ 0204E39C 0040a0e1
    ldr      r1, [r6, #4]             @ 0204E3A0 041096e5
    mov      r5, #0                   @ 0204E3A4 0050a0e3
    cmp      r1, #0                   @ 0204E3A8 000051e3
    bne      loc_0204E3BC             @ 0204E3AC 0200001a
    bl       os_restore_irq           @ 0204E3B0 d4e3feeb
    mov      r0, #1                   @ 0204E3B4 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0204E3B8 7080bde8
loc_0204E3BC:
    add      r1, r1, #0x1000          @ 0204E3BC 011a81e2
    ldrb     r2, [r1, #0x2de]         @ 0204E3C0 de22d1e5
    cmp      r2, #3                   @ 0204E3C4 030052e3
    beq      loc_0204E3E8             @ 0204E3C8 0600000a
    cmp      r2, #9                   @ 0204E3CC 090052e3
    beq      loc_0204E400             @ 0204E3D0 0a00000a
    cmp      r2, #0xa                 @ 0204E3D4 0a0052e3
    bne      loc_0204E3F4             @ 0204E3D8 0500001a
    bl       os_restore_irq           @ 0204E3DC c9e3feeb
    mov      r0, #2                   @ 0204E3E0 0200a0e3
    pop      {r4, r5, r6, pc}         @ 0204E3E4 7080bde8
loc_0204E3E8:
    bl       os_restore_irq           @ 0204E3E8 c6e3feeb
    mov      r0, r5                   @ 0204E3EC 0500a0e1
    pop      {r4, r5, r6, pc}         @ 0204E3F0 7080bde8
loc_0204E3F4:
    bl       os_restore_irq           @ 0204E3F4 c3e3feeb
    mov      r0, #1                   @ 0204E3F8 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0204E3FC 7080bde8
loc_0204E400:
    ldrb     r0, [r1, #0x2dd]         @ 0204E400 dd02d1e5
    cmp      r0, #1                   @ 0204E404 010050e3
    bne      loc_0204E428             @ 0204E408 0600001a
    mov      r0, #0xa                 @ 0204E40C 0a00a0e3
    bl       timer_0204E8FC           @ 0204E410 390100eb
    ldr      r0, [r6, #4]             @ 0204E414 040096e5
    mov      r1, #6                   @ 0204E418 0610a0e3
    add      r0, r0, #0x1200          @ 0204E41C 120c80e2
    strh     r1, [r0, #0xda]          @ 0204E420 ba1dc0e1
    b        loc_0204E440             @ 0204E424 050000ea
loc_0204E428:
    ldrb     r0, [r1, #0x2df]         @ 0204E428 df02d1e5
    cmp      r0, #1                   @ 0204E42C 010050e3
    movne    r5, #7                   @ 0204E430 0750a013
    bne      loc_0204E440             @ 0204E434 0100001a
    bl       timer_0204F844           @ 0204E438 010500eb
    mov      r5, r0                   @ 0204E43C 0050a0e1
loc_0204E440:
    mov      r0, r4                   @ 0204E440 0400a0e1
    bl       os_restore_irq           @ 0204E444 afe3feeb
    mov      r0, r5                   @ 0204E448 0500a0e1
    pop      {r4, r5, r6, pc}         @ 0204E44C 7080bde8
    .word    0x02164F34          @ 0204E450

@ ======================================================================
@ sub_0204E454  [arm]  addr=0x0204E454 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204E454:
    .arm
    push     {r4, r5, r6, lr}         @ 0204E454 70402de9
    bl       os_disable_irq           @ 0204E458 a5e3feeb
    ldr      r6, [pc, #0x108]         @ 0204E45C 08619fe5
    mov      r4, r0                   @ 0204E460 0040a0e1
    ldr      r1, [r6, #4]             @ 0204E464 041096e5
    mov      r5, #0                   @ 0204E468 0050a0e3
    cmp      r1, #0                   @ 0204E46C 000051e3
    bne      loc_0204E480             @ 0204E470 0200001a
    bl       os_restore_irq           @ 0204E474 a3e3feeb
    mov      r0, #1                   @ 0204E478 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0204E47C 7080bde8
loc_0204E480:
    add      r1, r1, #0x1000          @ 0204E480 011a81e2
    ldrb     r2, [r1, #0x2de]         @ 0204E484 de22d1e5
    cmp      r2, #0xd                 @ 0204E488 0d0052e3
    addls    pc, pc, r2, lsl #2       @ 0204E48C 02f18f90
    b        loc_0204E50C             @ 0204E490 1d0000ea
    .word    0xEA00001C          @ 0204E494
    .word    0xEA00000E          @ 0204E498
    .word    0xEA00001A          @ 0204E49C
    .word    0xEA00001D          @ 0204E4A0
    .word    0xEA000018          @ 0204E4A4
    .word    0xEA000017          @ 0204E4A8
    .word    0xEA00000C          @ 0204E4AC
    .word    0xEA000015          @ 0204E4B0
    .word    0xEA000014          @ 0204E4B4
    .word    0xEA000017          @ 0204E4B8
    .word    0xEA000012          @ 0204E4BC
    .word    0xEA000011          @ 0204E4C0
    .word    0xEA000014          @ 0204E4C4
    .word    0xEAFFFFFF          @ 0204E4C8
    .word    0xEBFEE38D          @ 0204E4CC
    .word    0xE3A00002          @ 0204E4D0
    .word    0xE8BD8070          @ 0204E4D4
    .word    0xEBFEE38A          @ 0204E4D8
    .word    0xE1A00005          @ 0204E4DC
    .word    0xE8BD8070          @ 0204E4E0
    .word    0xE3A0000D          @ 0204E4E4
    .word    0xEB000103          @ 0204E4E8
    .word    0xE5961004          @ 0204E4EC
    .word    0xE3A02009          @ 0204E4F0
    .word    0xE2811C12          @ 0204E4F4
    .word    0xE1A00004          @ 0204E4F8
    .word    0xE1C12DBA          @ 0204E4FC
    .word    0xEBFEE380          @ 0204E500
    .word    0xE3A00003          @ 0204E504
    .word    0xE8BD8070          @ 0204E508
loc_0204E50C:
    mov      r0, r4                   @ 0204E50C 0400a0e1
    bl       os_restore_irq           @ 0204E510 7ce3feeb
    mov      r0, #1                   @ 0204E514 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0204E518 7080bde8
    .word    0xE5D102DD          @ 0204E51C
    .word    0xE3500001          @ 0204E520
    .word    0x1A000006          @ 0204E524
    .word    0xE3A0000D          @ 0204E528
    .word    0xEB0000F2          @ 0204E52C
    .word    0xE5960004          @ 0204E530
    .word    0xE3A01009          @ 0204E534
    .word    0xE2800C12          @ 0204E538
    .word    0xE1C01DBA          @ 0204E53C
    .word    0xEA000005          @ 0204E540
    .word    0xE5D102DF          @ 0204E544
    .word    0xE3500001          @ 0204E548
    .word    0x13A05007          @ 0204E54C
    .word    0x1A000001          @ 0204E550
    .word    0xEB0004D5          @ 0204E554
    .word    0xE1A05000          @ 0204E558
    .word    0xE1A00004          @ 0204E55C
    .word    0xEBFEE368          @ 0204E560
    .word    0xE1A00005          @ 0204E564
    .word    0xE8BD8070          @ 0204E568
    .word    0x02164F34          @ 0204E56C

@ ======================================================================
@ sub_0204E570  [arm]  addr=0x0204E570 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 8 known site(s)
@ ======================================================================
sub_0204E570:
    .arm
    push     {r4, lr}                 @ 0204E570 10402de9
    bl       os_disable_irq           @ 0204E574 5ee3feeb
    ldr      r1, [pc, #0x1c]          @ 0204E578 1c109fe5
    mov      r4, #0                   @ 0204E57C 0040a0e3
    ldr      r1, [r1, #4]             @ 0204E580 041091e5
    cmp      r1, #0                   @ 0204E584 000051e3
    addne    r1, r1, #0x1000          @ 0204E588 011a8112
    ldrbne   r4, [r1, #0x2de]         @ 0204E58C de42d115
    bl       os_restore_irq           @ 0204E590 5ce3feeb
    mov      r0, r4                   @ 0204E594 0400a0e1
    pop      {r4, pc}                 @ 0204E598 1080bde8
    .word    0x02164F34          @ 0204E59C

@ ======================================================================
@ sub_0204E5A0  [arm]  addr=0x0204E5A0 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204E5A0:
    .arm
    push     {r4, r5, r6, lr}         @ 0204E5A0 70402de9
    mov      r5, r0                   @ 0204E5A4 0050a0e1
    bl       os_disable_irq           @ 0204E5A8 51e3feeb
    ldr      r1, [pc, #0x80]          @ 0204E5AC 80109fe5
    mov      r6, #0                   @ 0204E5B0 0060a0e3
    ldr      r3, [r1, #4]             @ 0204E5B4 043091e5
    add      r1, r3, #0x1000          @ 0204E5B8 011a83e2
    cmp      r3, #0                   @ 0204E5BC 000053e3
    ldr      r4, [r1, #0x2d4]         @ 0204E5C0 d44291e5
    bne      loc_0204E5D4             @ 0204E5C4 0200001a
    bl       os_restore_irq           @ 0204E5C8 4ee3feeb
    mov      r0, r6                   @ 0204E5CC 0600a0e1
    pop      {r4, r5, r6, pc}         @ 0204E5D0 7080bde8
loc_0204E5D4:
    tst      r5, #0x8000              @ 0204E5D4 020915e3
    beq      loc_0204E5F4             @ 0204E5D8 0500000a
    ldr      r1, [pc, #0x54]          @ 0204E5DC 54109fe5
    orr      r6, r6, #0xfe            @ 0204E5E0 fe6086e3
    tst      r5, r1                   @ 0204E5E4 010015e1
    orreq    r5, r5, #0x82            @ 0204E5E8 82508503
    orr      r6, r6, #0x3f00          @ 0204E5EC 3f6c86e3
    orreq    r5, r5, #0xa000          @ 0204E5F0 0a5a8503
loc_0204E5F4:
    tst      r5, #0x20000             @ 0204E5F4 020815e3
    orrne    r6, r6, #0x10000         @ 0204E5F8 01688613
    tst      r5, #0x80000             @ 0204E5FC 020715e3
    orrne    r6, r6, #0x40000         @ 0204E600 01678613
    tst      r5, #0x200000            @ 0204E604 020615e3
    orrne    r6, r6, #0x100000        @ 0204E608 01668613
    tst      r5, #0x800000            @ 0204E60C 020515e3
    orrne    r6, r6, #0x400000        @ 0204E610 01658613
    mvn      r1, r6                   @ 0204E614 0610e0e1
    and      r1, r4, r1               @ 0204E618 011004e0
    orr      r2, r5, r1               @ 0204E61C 012085e1
    add      r1, r3, #0x1000          @ 0204E620 011a83e2
    str      r2, [r1, #0x2d4]         @ 0204E624 d42281e5
    bl       os_restore_irq           @ 0204E628 36e3feeb
    mov      r0, r4                   @ 0204E62C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0204E630 7080bde8
    .word    0x02164F34          @ 0204E634
    .word    0x00003FFE          @ 0204E638

@ ======================================================================
@ sub_0204E63C  [arm]  addr=0x0204E63C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_0204E670, sub_0204FA50
@   - Called from 5 known site(s)
@ ======================================================================
sub_0204E63C:
    .arm
    push     {r3, lr}                 @ 0204E63C 08402de9
    bl       thunk_0204E678           @ 0204E640 0c0000eb
    add      r0, r0, #0x1000          @ 0204E644 010a80e2
    ldrb     r1, [r0, #0x2de]         @ 0204E648 de12d0e5
    cmp      r1, #3                   @ 0204E64C 030051e3
    blo      sub_0204E670             @ 0204E650 0600003a
    cmp      r1, #0xa                 @ 0204E654 0a0051e3
    bhi      sub_0204E670             @ 0204E658 0400008a
    ldrb     r0, [r0, #0x2df]         @ 0204E65C df02d0e5
    cmp      r0, #1                   @ 0204E660 010050e3
    bne      sub_0204E670             @ 0204E664 0100001a
    bl       sub_0204FA50             @ 0204E668 f80400eb
    pop      {r3, pc}                 @ 0204E66C 0880bde8

@ ======================================================================
@ sub_0204E670  [arm]  addr=0x0204E670 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E670:
    .arm
    mov      r0, #0                   @ 0204E670 0000a0e3
    pop      {r3, pc}                 @ 0204E674 0880bde8

@ ======================================================================
@ thunk_0204E678  [arm]  addr=0x0204E678 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 35 known site(s)
@ ======================================================================
thunk_0204E678:
    .arm
    ldr      r0, [pc, #4]             @ 0204E678 04009fe5
    ldr      r0, [r0, #4]             @ 0204E67C 040090e5
    bx       lr                       @ 0204E680 1eff2fe1
    .word    0x02164F34          @ 0204E684

@ ======================================================================
@ sub_0204E688  [arm]  addr=0x0204E688 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E730
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E688:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E688 38402de9
    movs     r5, r0                   @ 0204E68C 0050b0e1
    mov      r4, r1                   @ 0204E690 0140a0e1
    bne      loc_0204E6D8             @ 0204E694 0f00001a
    ldr      r1, [pc, #0x104]         @ 0204E698 04119fe5
    mov      r3, #3                   @ 0204E69C 0330a0e3
    ldr      r0, [r1, #4]             @ 0204E6A0 040091e5
    mov      r2, #0                   @ 0204E6A4 0020a0e3
    add      r0, r0, #0x1000          @ 0204E6A8 010a80e2
    str      r3, [r0, #0x2c0]         @ 0204E6AC c03280e5
    ldr      r0, [r1, #4]             @ 0204E6B0 040091e5
    add      r0, r0, #0x1000          @ 0204E6B4 010a80e2
    str      r2, [r0, #0x2c4]         @ 0204E6B8 c42280e5
    ldr      r0, [r1, #4]             @ 0204E6BC 040091e5
    add      r0, r0, #0x1000          @ 0204E6C0 010a80e2
    str      r2, [r0, #0x2c8]         @ 0204E6C4 c82280e5
    ldr      r0, [r1, #4]             @ 0204E6C8 040091e5
    add      r0, r0, #0x1000          @ 0204E6CC 010a80e2
    str      r2, [r0, #0x2cc]         @ 0204E6D0 cc2280e5
    b        loc_0204E790             @ 0204E6D4 2d0000ea
loc_0204E6D8:
    ldr      r1, [pc, #0xc4]          @ 0204E6D8 c4109fe5
    ldr      r2, [r5]                 @ 0204E6DC 002095e5
    ldr      r0, [r1, #4]             @ 0204E6E0 040091e5
    and      r2, r2, #3               @ 0204E6E4 032002e2
    add      r0, r0, #0x1000          @ 0204E6E8 010a80e2
    str      r2, [r0, #0x2c0]         @ 0204E6EC c02280e5
    ldr      r3, [r5, #4]             @ 0204E6F0 043095e5
    ldr      r0, [r5, #8]             @ 0204E6F4 080095e5
    and      r2, r3, #3               @ 0204E6F8 032003e2
    rsb      r2, r2, #4               @ 0204E6FC 042062e2
    and      r2, r2, #3               @ 0204E700 032002e2
    add      r2, r2, #0xc             @ 0204E704 0c2082e2
    cmp      r2, r0                   @ 0204E708 000052e1
    ldr      r0, [r1, #4]             @ 0204E70C 040091e5
    bls      sub_0204E730             @ 0204E710 0600009a
    mov      r2, #0                   @ 0204E714 0020a0e3
    add      r0, r0, #0x1000          @ 0204E718 010a80e2
    str      r2, [r0, #0x2c4]         @ 0204E71C c42280e5
    ldr      r0, [r1, #4]             @ 0204E720 040091e5
    add      r0, r0, #0x1000          @ 0204E724 010a80e2
    str      r2, [r0, #0x2c8]         @ 0204E728 c82280e5
    b        loc_0204E77C             @ 0204E72C 120000ea

@ ======================================================================
@ sub_0204E730  [arm]  addr=0x0204E730 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E730:
    .arm
    add      r2, r3, #3               @ 0204E730 032083e2
    bic      r2, r2, #3               @ 0204E734 0320c2e3
    add      r0, r0, #0x1000          @ 0204E738 010a80e2
    str      r2, [r0, #0x2c4]         @ 0204E73C c42280e5
    ldr      r2, [r5, #4]             @ 0204E740 042095e5
    ldr      r0, [r1, #4]             @ 0204E744 040091e5
    and      r2, r2, #3               @ 0204E748 032002e2
    rsb      r2, r2, #4               @ 0204E74C 042062e2
    ldr      r3, [r5, #8]             @ 0204E750 083095e5
    and      r2, r2, #3               @ 0204E754 032002e2
    sub      r2, r3, r2               @ 0204E758 022043e0
    add      r0, r0, #0x1000          @ 0204E75C 010a80e2
    str      r2, [r0, #0x2c8]         @ 0204E760 c82280e5
    ldr      r0, [r1, #4]             @ 0204E764 040091e5
    mov      r1, #0                   @ 0204E768 0010a0e3
    add      r2, r0, #0x1000          @ 0204E76C 012a80e2
    ldr      r0, [r2, #0x2c4]         @ 0204E770 c40292e5
    ldr      r2, [r2, #0x2c8]         @ 0204E774 c82292e5
    bl       mi_cpu_fill8             @ 0204E778 02e6feeb
loc_0204E77C:
    ldr      r0, [pc, #0x20]          @ 0204E77C 20009fe5
    ldr      r1, [r5, #0xc]           @ 0204E780 0c1095e5
    ldr      r0, [r0, #4]             @ 0204E784 040090e5
    add      r0, r0, #0x1000          @ 0204E788 010a80e2
    str      r1, [r0, #0x2cc]         @ 0204E78C cc1280e5
loc_0204E790:
    ldr      r0, [pc, #0xc]           @ 0204E790 0c009fe5
    ldr      r0, [r0, #4]             @ 0204E794 040090e5
    add      r0, r0, #0x1000          @ 0204E798 010a80e2
    str      r4, [r0, #0x2d0]         @ 0204E79C d04280e5
    pop      {r3, r4, r5, pc}         @ 0204E7A0 3880bde8
    .word    0x02164F34          @ 0204E7A4

@ ======================================================================
@ sub_0204E7A8  [arm]  addr=0x0204E7A8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E7A8:
    .arm
    ldr      r0, [pc, #0x10]          @ 0204E7A8 10009fe5
    ldr      r1, [pc, #0x10]          @ 0204E7AC 10109fe5
    ldr      r0, [r0, #4]             @ 0204E7B0 040090e5
    add      r0, r0, #0x1000          @ 0204E7B4 010a80e2
    str      r1, [r0, #0x2d4]         @ 0204E7B8 d41280e5
    bx       lr                       @ 0204E7BC 1eff2fe1
    .word    0x02164F34          @ 0204E7C0
    .word    0x00AAA082          @ 0204E7C4

@ ======================================================================
@ sub_0204E7C8  [arm]  addr=0x0204E7C8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E7C8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0204E7C8 f0472de9
    ldr      r5, [pc, #0x88]          @ 0204E7CC 88509fe5
    ldr      r6, [pc, #0x88]          @ 0204E7D0 88609fe5
    mov      sl, r0                   @ 0204E7D4 00a0a0e1
    mov      r8, #0                   @ 0204E7D8 0080a0e3
    mov      r7, #1                   @ 0204E7DC 0170a0e3
    mov      r4, #0xd                 @ 0204E7E0 0d40a0e3

@ ======================================================================
@ sub_0204E7E4  [arm]  addr=0x0204E7E4 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204E63C, sub_0204E7E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E7E4:
    .arm
    add      r2, sl, r8               @ 0204E7E4 08208ae0
    lsr      r0, r2, #0x1f            @ 0204E7E8 a20fa0e1
    smull    r1, sb, r5, r2           @ 0204E7EC 9512c9e0
    add      sb, r0, sb, asr #2       @ 0204E7F0 499180e0
    smull    r0, r1, r4, sb           @ 0204E7F4 9409c1e0
    ldr      r1, [r6, #4]             @ 0204E7F8 041096e5
    sub      sb, r2, r0               @ 0204E7FC 009042e0
    add      r0, r1, #0x1000          @ 0204E800 010a81e2
    ldr      r1, [r0, #0x2d4]         @ 0204E804 d41290e5
    add      r0, sb, #1               @ 0204E808 010089e2
    tst      r1, r7, lsl r0           @ 0204E80C 170011e1
    beq      loc_0204E820             @ 0204E810 0200000a
    bl       sub_0204E63C             @ 0204E814 88ffffeb
    tst      r0, r7, lsl sb           @ 0204E818 170910e1
    bne      loc_0204E82C             @ 0204E81C 0200001a
loc_0204E820:
    add      r8, r8, #1               @ 0204E820 018088e2
    cmp      r8, #0xd                 @ 0204E824 0d0058e3
    blt      sub_0204E7E4             @ 0204E828 edffffba
loc_0204E82C:
    add      r3, sl, r8               @ 0204E82C 08308ae0
    ldr      r2, [pc, #0x24]          @ 0204E830 24209fe5
    lsr      r0, r3, #0x1f            @ 0204E834 a30fa0e1
    smull    r1, r4, r2, r3           @ 0204E838 9213c4e0
    add      r4, r0, r4, asr #2       @ 0204E83C 444180e0
    mov      r2, #0xd                 @ 0204E840 0d20a0e3
    smull    r0, r1, r2, r4           @ 0204E844 9204c1e0
    sub      r4, r3, r0               @ 0204E848 004043e0
    add      r0, r4, #1               @ 0204E84C 010084e2
    lsl      r0, r0, #0x10            @ 0204E850 0008a0e1
    lsr      r0, r0, #0x10            @ 0204E854 2008a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0204E858 f087bde8
    .word    0x4EC4EC4F          @ 0204E85C
    .word    0x02164F34          @ 0204E860

@ ======================================================================
@ sub_0204E864  [arm]  addr=0x0204E864 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E8A8
@   - Called from 9 known site(s)
@ ======================================================================
sub_0204E864:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E864 38402de9
    ldr      ip, [pc, #0x34]          @ 0204E868 34c09fe5
    mov      r5, r0                   @ 0204E86C 0050a0e1
    ldr      r0, [ip, #4]             @ 0204E870 04009ce5
    mov      r4, r1                   @ 0204E874 0140a0e1
    add      r1, r0, #0x1200          @ 0204E878 121c80e2
    ldrsh    r0, [r1, #0xda]          @ 0204E87C fa0dd1e1
    mov      ip, #0                   @ 0204E880 00c0a0e3
    mov      lr, r2                   @ 0204E884 02e0a0e1
    strh     ip, [r1, #0xda]          @ 0204E888 bacdc1e1
    str      r3, [sp]                 @ 0204E88C 00308de5
    mov      r1, r5                   @ 0204E890 0510a0e1
    mov      r2, r4                   @ 0204E894 0420a0e1
    mov      r3, lr                   @ 0204E898 0e30a0e1
    bl       sub_0204E8A8             @ 0204E89C 010000eb
    pop      {r3, r4, r5, pc}         @ 0204E8A0 3880bde8
    .word    0x02164F34          @ 0204E8A4

@ ======================================================================
@ sub_0204E8A8  [arm]  addr=0x0204E8A8 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204E8A8:
    .arm
    push     {r3, lr}                 @ 0204E8A8 08402de9
    sub      sp, sp, #0x10            @ 0204E8AC 10d04de2
    ldr      ip, [pc, #0x40]          @ 0204E8B0 40c09fe5
    ldr      ip, [ip, #4]             @ 0204E8B4 04c09ce5
    add      ip, ip, #0x1000          @ 0204E8B8 01ca8ce2
    ldr      lr, [ip, #0x2d0]         @ 0204E8BC d0e29ce5
    cmp      lr, #0                   @ 0204E8C0 00005ee3
    addeq    sp, sp, #0x10            @ 0204E8C4 10d08d02
    popeq    {r3, pc}                 @ 0204E8C8 0880bd08
    ldr      lr, [sp, #0x18]          @ 0204E8CC 18e09de5
    strh     r0, [sp]                 @ 0204E8D0 b000cde1
    str      r2, [sp, #4]             @ 0204E8D4 04208de5
    str      r3, [sp, #8]             @ 0204E8D8 08308de5
    str      lr, [sp, #0xc]           @ 0204E8DC 0ce08de5
    strh     r1, [sp, #2]             @ 0204E8E0 b210cde1
    ldr      r1, [ip, #0x2d0]         @ 0204E8E4 d0129ce5
    add      r0, sp, #0               @ 0204E8E8 00008de2
    blx      r1                       @ 0204E8EC 31ff2fe1
    add      sp, sp, #0x10            @ 0204E8F0 10d08de2
    pop      {r3, pc}                 @ 0204E8F4 0880bde8
    .word    0x02164F34          @ 0204E8F8

@ ======================================================================
@ timer_0204E8FC  [arm]  addr=0x0204E8FC size=0xA8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, timer_02006D64, timer_02006CF8, os_restore_irq
@   - Called from 17 known site(s)
@ ======================================================================
timer_0204E8FC:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E8FC 38402de9
    mov      r5, r0                   @ 0204E900 0050a0e1
    bl       os_disable_irq           @ 0204E904 7ae2feeb
    ldr      r1, [pc, #0x88]          @ 0204E908 88109fe5
    mov      r4, r0                   @ 0204E90C 0040a0e1
    ldr      r1, [r1, #4]             @ 0204E910 041091e5
    add      r0, r1, #0x1000          @ 0204E914 010a81e2
    ldrb     r0, [r0, #0x2de]         @ 0204E918 de02d0e5
    cmp      r0, #9                   @ 0204E91C 090050e3
    bne      loc_0204E938             @ 0204E920 0400001a
    cmp      r5, #9                   @ 0204E924 090055e3
    beq      loc_0204E938             @ 0204E928 0200000a
    add      r0, r1, #0x294           @ 0204E92C a50f81e2
    add      r0, r0, #0x1000          @ 0204E930 010a80e2
    bl       timer_02006D64           @ 0204E934 0ae1feeb
loc_0204E938:
    ldr      r0, [pc, #0x58]          @ 0204E938 58009fe5
    ldr      r0, [r0, #4]             @ 0204E93C 040090e5
    add      r0, r0, #0x1000          @ 0204E940 010a80e2
    ldrb     r1, [r0, #0x2de]         @ 0204E944 de12d0e5
    cmp      r1, #0xb                 @ 0204E948 0b0051e3
    strbne   r5, [r0, #0x2de]         @ 0204E94C de52c015
    cmp      r5, #9                   @ 0204E950 090055e3
    bne      loc_0204E98C             @ 0204E954 0c00001a
    ldr      r5, [pc, #0x38]          @ 0204E958 38509fe5
    ldr      r0, [r5, #4]             @ 0204E95C 040095e5
    add      r0, r0, #0x294           @ 0204E960 a50f80e2
    add      r0, r0, #0x1000          @ 0204E964 010a80e2
    bl       timer_02006D64           @ 0204E968 fde0feeb
    mov      r2, #0                   @ 0204E96C 0020a0e3
    str      r2, [sp]                 @ 0204E970 00208de5
    ldr      r0, [r5, #4]             @ 0204E974 040095e5
    ldr      r1, [pc, #0x1c]          @ 0204E978 1c109fe5
    add      r0, r0, #0x294           @ 0204E97C a50f80e2
    ldr      r3, [pc, #0x18]          @ 0204E980 18309fe5 | ptr 0x0204EA0C
    add      r0, r0, #0x1000          @ 0204E984 010a80e2
    bl       timer_02006CF8           @ 0204E988 dae0feeb
loc_0204E98C:
    mov      r0, r4                   @ 0204E98C 0400a0e1
    bl       os_restore_irq           @ 0204E990 5ce2feeb
    pop      {r3, r4, r5, pc}         @ 0204E994 3880bde8
    .word    0x02164F34          @ 0204E998
    .word    0x022F5341          @ 0204E99C
    .word    0x0204EA0C          @ 0204E9A0

@ ======================================================================
@ timer_0204E9A4  [arm]  addr=0x0204E9A4 size=0x74  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, timer_02006D64, timer_02006CF8, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
timer_0204E9A4:
    .arm
    push     {r3, r4, r5, lr}         @ 0204E9A4 38402de9
    bl       os_disable_irq           @ 0204E9A8 51e2feeb
    ldr      r5, [pc, #0x4c]          @ 0204E9AC 4c509fe5
    mov      r4, r0                   @ 0204E9B0 0040a0e1
    ldr      r0, [r5, #4]             @ 0204E9B4 040095e5
    add      r0, r0, #0x294           @ 0204E9B8 a50f80e2
    add      r0, r0, #0x1000          @ 0204E9BC 010a80e2
    bl       timer_02006D64           @ 0204E9C0 e7e0feeb
    ldr      r1, [r5, #4]             @ 0204E9C4 041095e5
    add      r0, r1, #0x1000          @ 0204E9C8 010a81e2
    ldrb     r0, [r0, #0x2de]         @ 0204E9CC de02d0e5
    cmp      r0, #9                   @ 0204E9D0 090050e3
    bne      loc_0204E9F4             @ 0204E9D4 0600001a
    add      r0, r1, #0x294           @ 0204E9D8 a50f81e2
    mov      r2, #0                   @ 0204E9DC 0020a0e3
    ldr      r1, [pc, #0x1c]          @ 0204E9E0 1c109fe5
    ldr      r3, [pc, #0x1c]          @ 0204E9E4 1c309fe5 | ptr 0x0204EA0C
    add      r0, r0, #0x1000          @ 0204E9E8 010a80e2
    str      r2, [sp]                 @ 0204E9EC 00208de5
    bl       timer_02006CF8           @ 0204E9F0 c0e0feeb
loc_0204E9F4:
    mov      r0, r4                   @ 0204E9F4 0400a0e1
    bl       os_restore_irq           @ 0204E9F8 42e2feeb
    pop      {r3, r4, r5, pc}         @ 0204E9FC 3880bde8
    .word    0x02164F34          @ 0204EA00
    .word    0x022F5341          @ 0204EA04
    .word    0x0204EA0C          @ 0204EA08
    .word    0xE59FC000          @ 0204EA0C
    .word    0xE12FFF1C          @ 0204EA10
    .word    0x0204E9A4          @ 0204EA14 | func pointer -> timer_0204E9A4

@ ======================================================================
@ thunk_0204EA18  [arm]  addr=0x0204EA18 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0204EA18:
    .arm
    mov      r0, #1                   @ 0204EA18 0100a0e3
    bx       lr                       @ 0204EA1C 1eff2fe1

@ ======================================================================
@ sub_0204EA20  [arm]  addr=0x0204EA20 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq, sub_0204EA64, mi_cpu_fill8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204EA20:
    .arm
    push     {r4, lr}                 @ 0204EA20 10402de9
    bl       os_disable_irq           @ 0204EA24 32e2feeb
    mov      r4, r0                   @ 0204EA28 0040a0e1
    bl       thunk_0204E678           @ 0204EA2C 11ffffeb
    cmp      r0, #0                   @ 0204EA30 000050e3
    bne      loc_0204EA44             @ 0204EA34 0200001a
    mov      r0, r4                   @ 0204EA38 0400a0e1
    bl       os_restore_irq           @ 0204EA3C 31e2feeb
    pop      {r4, pc}                 @ 0204EA40 1080bde8
loc_0204EA44:
    add      r1, r0, #0x1000          @ 0204EA44 011a80e2
    ldr      r0, [r1, #0x2c4]         @ 0204EA48 c40291e5
    cmp      r0, #0                   @ 0204EA4C 000050e3
    ldrne    r2, [r1, #0x2c8]         @ 0204EA50 c8229115
    cmpne    r2, #0                   @ 0204EA54 00005213
    ble      sub_0204EA64             @ 0204EA58 010000da
    mov      r1, #0                   @ 0204EA5C 0010a0e3
    bl       mi_cpu_fill8             @ 0204EA60 48e5feeb

@ ======================================================================
@ sub_0204EA64  [arm]  addr=0x0204EA64 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204EA64:
    .arm
    mov      r0, r4                   @ 0204EA64 0400a0e1
    bl       os_restore_irq           @ 0204EA68 26e2feeb
    pop      {r4, pc}                 @ 0204EA6C 1080bde8

@ ======================================================================
@ sub_0204EA70  [arm]  addr=0x0204EA70 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204EA70:
    .arm
    push     {r3, r4, r5, lr}         @ 0204EA70 38402de9
    bl       os_disable_irq           @ 0204EA74 1ee2feeb
    mov      r4, r0                   @ 0204EA78 0040a0e1
    bl       thunk_0204E678           @ 0204EA7C fdfeffeb
    cmp      r0, #0                   @ 0204EA80 000050e3
    mov      r5, #0                   @ 0204EA84 0050a0e3
    bne      loc_0204EA9C             @ 0204EA88 0300001a
    mov      r0, r4                   @ 0204EA8C 0400a0e1
    bl       os_restore_irq           @ 0204EA90 1ce2feeb
    mov      r0, r5                   @ 0204EA94 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204EA98 3880bde8
loc_0204EA9C:
    add      r0, r0, #0x1000          @ 0204EA9C 010a80e2
    ldr      r1, [r0, #0x2c4]         @ 0204EAA0 c41290e5
    cmp      r1, #0                   @ 0204EAA4 000051e3
    beq      loc_0204EAB8             @ 0204EAA8 0200000a
    ldr      r0, [r0, #0x2c8]         @ 0204EAAC c80290e5
    cmp      r0, #0xc                 @ 0204EAB0 0c0050e3
    ldrhi    r5, [r1]                 @ 0204EAB4 00509185
loc_0204EAB8:
    mov      r0, r4                   @ 0204EAB8 0400a0e1
    bl       os_restore_irq           @ 0204EABC 11e2feeb
    mov      r0, r5                   @ 0204EAC0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204EAC4 3880bde8

@ ======================================================================
@ sub_0204EAC8  [arm]  addr=0x0204EAC8 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204EAC8:
    .arm
    push     {r3, r4, r5, lr}         @ 0204EAC8 38402de9
    mov      r5, r0                   @ 0204EACC 0050a0e1
    bl       os_disable_irq           @ 0204EAD0 07e2feeb
    mov      r4, r0                   @ 0204EAD4 0040a0e1
    bl       thunk_0204E678           @ 0204EAD8 e6feffeb
    cmp      r0, #0                   @ 0204EADC 000050e3
    bne      loc_0204EAF4             @ 0204EAE0 0300001a
    mov      r0, r4                   @ 0204EAE4 0400a0e1
    bl       os_restore_irq           @ 0204EAE8 06e2feeb
    mov      r0, #0                   @ 0204EAEC 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204EAF0 3880bde8
loc_0204EAF4:
    add      r1, r0, #0x1000          @ 0204EAF4 011a80e2
    cmp      r5, #0                   @ 0204EAF8 000055e3
    ldrb     r1, [r1, #0x2dc]         @ 0204EAFC dc12d1e5
    mov      r5, #1                   @ 0204EB00 0150a0e3
    beq      loc_0204EB1C             @ 0204EB04 0400000a
    cmp      r1, #0                   @ 0204EB08 000051e3
    moveq    r5, #0                   @ 0204EB0C 0050a003
    add      r0, r0, #0x1000          @ 0204EB10 010a80e2
    mov      r1, #1                   @ 0204EB14 0110a0e3
    b        loc_0204EB2C             @ 0204EB18 030000ea
loc_0204EB1C:
    cmp      r1, #0                   @ 0204EB1C 000051e3
    moveq    r5, #0                   @ 0204EB20 0050a003
    add      r0, r0, #0x1000          @ 0204EB24 010a80e2
    mov      r1, #0                   @ 0204EB28 0010a0e3
loc_0204EB2C:
    strb     r1, [r0, #0x2dc]         @ 0204EB2C dc12c0e5
    mov      r0, r4                   @ 0204EB30 0400a0e1
    bl       os_restore_irq           @ 0204EB34 f3e1feeb
    mov      r0, r5                   @ 0204EB38 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204EB3C 3880bde8
    .word    0xE59FC000          @ 0204EB40
    .word    0xE12FFF1C          @ 0204EB44
    .word    0x0204EB4C          @ 0204EB48 | func pointer -> sub_0204EB4C

@ ======================================================================
@ sub_0204EB4C  [arm]  addr=0x0204EB4C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq, sub_0204EDA4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204EB4C:
    .arm
    push     {r3, r4, r5, lr}         @ 0204EB4C 38402de9
    mov      r4, r0                   @ 0204EB50 0040a0e1
    bl       os_disable_irq           @ 0204EB54 e6e1feeb
    mov      r5, r0                   @ 0204EB58 0050a0e1
    bl       thunk_0204E678           @ 0204EB5C c5feffeb
    cmp      r0, #0                   @ 0204EB60 000050e3
    bne      loc_0204EB78             @ 0204EB64 0300001a
    mov      r0, r5                   @ 0204EB68 0500a0e1
    bl       os_restore_irq           @ 0204EB6C e5e1feeb
    mov      r0, #0                   @ 0204EB70 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204EB74 3880bde8
loc_0204EB78:
    mov      r0, r4                   @ 0204EB78 0400a0e1
    bl       sub_0204EDA4             @ 0204EB7C 880000eb
    movs     r4, r0                   @ 0204EB80 0040b0e1
    mov      r0, r5                   @ 0204EB84 0500a0e1
    bne      loc_0204EB98             @ 0204EB88 0200001a
    bl       os_restore_irq           @ 0204EB8C dde1feeb
    mov      r0, #0                   @ 0204EB90 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0204EB94 3880bde8
loc_0204EB98:
    bl       os_restore_irq           @ 0204EB98 dae1feeb
    add      r0, r4, #0x10            @ 0204EB9C 100084e2
    pop      {r3, r4, r5, pc}         @ 0204EBA0 3880bde8

@ ======================================================================
@ sub_0204EBA4  [arm]  addr=0x0204EBA4 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_0204ED38, sub_0204EC3C, sub_0204ED08, sub_0204EEB0, sub_0204EDF8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204EBA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204EBA4 f8402de9
    mov      r5, r0                   @ 0204EBA8 0050a0e1
    mov      r4, r1                   @ 0204EBAC 0140a0e1
    bl       thunk_0204E678           @ 0204EBB0 b0feffeb
    movs     r6, r0                   @ 0204EBB4 0060b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 0204EBB8 f880bd08
    add      r0, r6, #0x1000          @ 0204EBBC 010a86e2
    ldrb     r1, [r0, #0x2dc]         @ 0204EBC0 dc12d0e5
    cmp      r1, #0                   @ 0204EBC4 000051e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0204EBC8 f880bd18
    ldrb     r0, [r0, #0x2df]         @ 0204EBCC df02d0e5
    cmp      r0, #1                   @ 0204EBD0 010050e3
    bne      loc_0204EBE4             @ 0204EBD4 0200001a
    ldrh     r0, [r5, #0x3c]          @ 0204EBD8 bc03d5e1
    cmp      r0, #0                   @ 0204EBDC 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0204EBE0 f880bd18
loc_0204EBE4:
    add      r0, r5, #4               @ 0204EBE4 040085e2
    bl       sub_0204ED38             @ 0204EBE8 520000eb
    movs     r7, r0                   @ 0204EBEC 0070b0e1
    bne      loc_0204EBFC             @ 0204EBF0 0100001a
    bl       sub_0204EC3C             @ 0204EBF4 100000eb
    mov      r7, r0                   @ 0204EBF8 0070a0e1
loc_0204EBFC:
    cmp      r7, #0                   @ 0204EBFC 000057e3
    addeq    r0, r6, #0x1000          @ 0204EC00 010a8602
    ldreq    r0, [r0, #0x2cc]         @ 0204EC04 cc029005
    cmpeq    r0, #1                   @ 0204EC08 01005003
    bne      loc_0204EC18             @ 0204EC0C 0100001a
    bl       sub_0204ED08             @ 0204EC10 3c0000eb
    mov      r7, r0                   @ 0204EC14 0070a0e1
loc_0204EC18:
    cmp      r7, #0                   @ 0204EC18 000057e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0204EC1C f880bd08
    mov      r0, r5                   @ 0204EC20 0500a0e1
    add      r1, r7, #0x10            @ 0204EC24 101087e2
    bl       sub_0204EEB0             @ 0204EC28 a00000eb
    mov      r0, r7                   @ 0204EC2C 0700a0e1
    strh     r4, [r7, #2]             @ 0204EC30 b240c7e1
    bl       sub_0204EDF8             @ 0204EC34 6f0000eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0204EC38 f880bde8

@ ======================================================================
@ sub_0204EC3C  [arm]  addr=0x0204EC3C size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0204E678, sub_0204ECB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204EC3C:
    .arm
    push     {r4, lr}                 @ 0204EC3C 10402de9
    bl       thunk_0204E678           @ 0204EC40 8cfeffeb
    add      r2, r0, #0x1000          @ 0204EC44 012a80e2
    ldr      r1, [r2, #0x2c4]         @ 0204EC48 c41292e5
    mov      r0, #0                   @ 0204EC4C 0000a0e3
    cmp      r1, #0                   @ 0204EC50 000051e3
    popeq    {r4, pc}                 @ 0204EC54 1080bd08
    ldr      r3, [r2, #0x2c8]         @ 0204EC58 c83292e5
    cmp      r3, #0xc                 @ 0204EC5C 0c0053e3
    popls    {r4, pc}                 @ 0204EC60 1080bd98
    ldr      r2, [pc, #0x98]          @ 0204EC64 98209fe5
    sub      r3, r3, #0xc             @ 0204EC68 0c3043e2
    umull    r2, ip, r3, r2           @ 0204EC6C 93228ce0
    lsrs     ip, ip, #6               @ 0204EC70 2cc3b0e1
    popeq    {r4, pc}                 @ 0204EC74 1080bd08
    ldr      r2, [r1]                 @ 0204EC78 002091e5
    cmp      ip, r2                   @ 0204EC7C 02005ce1
    popls    {r4, pc}                 @ 0204EC80 1080bd98
    mov      lr, r0                   @ 0204EC84 00e0a0e1
    cmp      ip, #0                   @ 0204EC88 00005ce3
    bls      sub_0204ECB8             @ 0204EC8C 0900009a
    add      r4, r1, #0xc             @ 0204EC90 0c4081e2
    mov      r2, #0xd0                @ 0204EC94 d020a0e3

@ ======================================================================
@ sub_0204EC98  [arm]  addr=0x0204EC98 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204EC98
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204EC98:
    .arm
    mul      r0, lr, r2               @ 0204EC98 9e0200e0
    ldrb     r3, [r4, r0]             @ 0204EC9C 0030d4e7
    add      r0, r4, r0               @ 0204ECA0 000084e0
    cmp      r3, #0                   @ 0204ECA4 000053e3
    beq      sub_0204ECB8             @ 0204ECA8 0200000a
    add      lr, lr, #1               @ 0204ECAC 01e08ee2
    cmp      lr, ip                   @ 0204ECB0 0c005ee1
    blo      sub_0204EC98             @ 0204ECB4 f7ffff3a

@ ======================================================================
@ sub_0204ECB8  [arm]  addr=0x0204ECB8 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204ECB8:
    .arm
    cmp      lr, ip                   @ 0204ECB8 0c005ee1
    pophs    {r4, pc}                 @ 0204ECBC 1080bd28
    mov      r2, #1                   @ 0204ECC0 0120a0e3
    strb     r2, [r0]                 @ 0204ECC4 0020c0e5
    ldr      r3, [r1]                 @ 0204ECC8 003091e5
    mov      r2, #0                   @ 0204ECCC 0020a0e3
    str      r3, [r0, #4]             @ 0204ECD0 043080e5
    str      r2, [r0, #0xc]           @ 0204ECD4 0c2080e5
    ldr      r2, [r1, #8]             @ 0204ECD8 082091e5
    str      r2, [r0, #8]             @ 0204ECDC 082080e5
    str      r0, [r1, #8]             @ 0204ECE0 080081e5
    ldr      r2, [r0, #8]             @ 0204ECE4 082090e5
    cmp      r2, #0                   @ 0204ECE8 000052e3
    strne    r0, [r2, #0xc]           @ 0204ECEC 0c008215
    streq    r0, [r1, #4]             @ 0204ECF0 04008105
    ldr      r2, [r1]                 @ 0204ECF4 002091e5
    add      r2, r2, #1               @ 0204ECF8 012082e2
    str      r2, [r1]                 @ 0204ECFC 002081e5
    pop      {r4, pc}                 @ 0204ED00 1080bde8
    .word    0x4EC4EC4F          @ 0204ED04

@ ======================================================================
@ sub_0204ED08  [arm]  addr=0x0204ED08 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204ED08:
    .arm
    push     {r3, lr}                 @ 0204ED08 08402de9
    bl       thunk_0204E678           @ 0204ED0C 59feffeb
    add      r0, r0, #0x1000          @ 0204ED10 010a80e2
    ldr      r1, [r0, #0x2c4]         @ 0204ED14 c41290e5
    cmp      r1, #0                   @ 0204ED18 000051e3
    beq      loc_0204ED30             @ 0204ED1C 0300000a
    ldr      r0, [r0, #0x2c8]         @ 0204ED20 c80290e5
    cmp      r0, #0xc                 @ 0204ED24 0c0050e3
    ldrhi    r0, [r1, #4]             @ 0204ED28 04009185
    pophi    {r3, pc}                 @ 0204ED2C 0880bd88
loc_0204ED30:
    mov      r0, #0                   @ 0204ED30 0000a0e3
    pop      {r3, pc}                 @ 0204ED34 0880bde8

@ ======================================================================
@ sub_0204ED38  [arm]  addr=0x0204ED38 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: thunk_0204E678, sub_0204ED9C, thunk_0204F380
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204ED38:
    .arm
    push     {r3, r4, r5, lr}         @ 0204ED38 38402de9
    mov      r5, r0                   @ 0204ED3C 0050a0e1
    bl       thunk_0204E678           @ 0204ED40 4cfeffeb
    add      r0, r0, #0x1000          @ 0204ED44 010a80e2
    mov      r4, #0                   @ 0204ED48 0040a0e3
    cmp      r5, #0                   @ 0204ED4C 000055e3
    ldr      r1, [r0, #0x2c4]         @ 0204ED50 c41290e5
    moveq    r0, r4                   @ 0204ED54 0400a001
    popeq    {r3, r4, r5, pc}         @ 0204ED58 3880bd08
    cmp      r1, #0                   @ 0204ED5C 000051e3
    beq      sub_0204ED9C             @ 0204ED60 0d00000a
    ldr      r0, [r0, #0x2c8]         @ 0204ED64 c80290e5
    cmp      r0, #0xc                 @ 0204ED68 0c0050e3
    bls      sub_0204ED9C             @ 0204ED6C 0a00009a
    ldr      r4, [r1, #4]             @ 0204ED70 044091e5
    cmp      r4, #0                   @ 0204ED74 000054e3
    beq      sub_0204ED9C             @ 0204ED78 0700000a
loc_0204ED7C:
    mov      r1, r5                   @ 0204ED7C 0510a0e1
    add      r0, r4, #0x14            @ 0204ED80 140084e2
    bl       thunk_0204F380           @ 0204ED84 7d0100eb
    cmp      r0, #0                   @ 0204ED88 000050e3
    bne      sub_0204ED9C             @ 0204ED8C 0200001a
    ldr      r4, [r4, #0xc]           @ 0204ED90 0c4094e5
    cmp      r4, #0                   @ 0204ED94 000054e3
    bne      loc_0204ED7C             @ 0204ED98 f7ffff1a

@ ======================================================================
@ sub_0204ED9C  [arm]  addr=0x0204ED9C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204ED9C:
    .arm
    mov      r0, r4                   @ 0204ED9C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0204EDA0 3880bde8

@ ======================================================================
@ sub_0204EDA4  [arm]  addr=0x0204EDA4 size=0x54  category=unknown
@   - Contains a loop
@   - Calls: thunk_0204E678
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204EDA4:
    .arm
    push     {r4, lr}                 @ 0204EDA4 10402de9
    mov      r4, r0                   @ 0204EDA8 0040a0e1
    bl       thunk_0204E678           @ 0204EDAC 31feffeb
    add      r1, r0, #0x1000          @ 0204EDB0 011a80e2
    ldr      r2, [r1, #0x2c4]         @ 0204EDB4 c42291e5
    mov      r0, #0                   @ 0204EDB8 0000a0e3
    cmp      r2, #0                   @ 0204EDBC 000052e3
    popeq    {r4, pc}                 @ 0204EDC0 1080bd08
    ldr      r1, [r1, #0x2c8]         @ 0204EDC4 c81291e5
    cmp      r1, #0xc                 @ 0204EDC8 0c0051e3
    popls    {r4, pc}                 @ 0204EDCC 1080bd98
    ldr      r0, [r2, #4]             @ 0204EDD0 040092e5
    cmp      r0, #0                   @ 0204EDD4 000050e3
    popeq    {r4, pc}                 @ 0204EDD8 1080bd08
loc_0204EDDC:
    ldr      r1, [r0, #4]             @ 0204EDDC 041090e5
    cmp      r1, r4                   @ 0204EDE0 040051e1
    popeq    {r4, pc}                 @ 0204EDE4 1080bd08
    ldr      r0, [r0, #0xc]           @ 0204EDE8 0c0090e5
    cmp      r0, #0                   @ 0204EDEC 000050e3
    bne      loc_0204EDDC             @ 0204EDF0 f9ffff1a
    pop      {r4, pc}                 @ 0204EDF4 1080bde8

@ ======================================================================
@ sub_0204EDF8  [arm]  addr=0x0204EDF8 size=0xB8  category=unknown
@   - Contains a loop
@   - Calls: thunk_0204E678
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204EDF8:
    .arm
    push     {r4, lr}                 @ 0204EDF8 10402de9
    mov      r4, r0                   @ 0204EDFC 0040a0e1
    bl       thunk_0204E678           @ 0204EE00 1cfeffeb
    add      r1, r0, #0x1000          @ 0204EE04 011a80e2
    ldr      r0, [r1, #0x2c4]         @ 0204EE08 c40291e5
    cmp      r4, #0                   @ 0204EE0C 000054e3
    cmpne    r0, #0                   @ 0204EE10 00005013
    popeq    {r4, pc}                 @ 0204EE14 1080bd08
    ldr      r1, [r1, #0x2c8]         @ 0204EE18 c81291e5
    cmp      r1, #0xc                 @ 0204EE1C 0c0051e3
    popls    {r4, pc}                 @ 0204EE20 1080bd98
    ldr      r3, [r0, #4]             @ 0204EE24 043090e5
    cmp      r3, #0                   @ 0204EE28 000053e3
    beq      loc_0204EE70             @ 0204EE2C 0f00000a
loc_0204EE30:
    cmp      r3, r4                   @ 0204EE30 040053e1
    bne      loc_0204EE64             @ 0204EE34 0a00001a
    ldr      r2, [r3, #8]             @ 0204EE38 082093e5
    ldr      r1, [r3, #0xc]           @ 0204EE3C 0c1093e5
    cmp      r2, #0                   @ 0204EE40 000052e3
    strne    r1, [r2, #0xc]           @ 0204EE44 0c108215
    streq    r1, [r0, #4]             @ 0204EE48 04108005
    ldr      r2, [r3, #0xc]           @ 0204EE4C 0c2093e5
    ldr      r1, [r3, #8]             @ 0204EE50 081093e5
    cmp      r2, #0                   @ 0204EE54 000052e3
    strne    r1, [r2, #8]             @ 0204EE58 08108215
    streq    r1, [r0, #8]             @ 0204EE5C 08108005
    b        loc_0204EE70             @ 0204EE60 020000ea
loc_0204EE64:
    ldr      r3, [r3, #0xc]           @ 0204EE64 0c3093e5
    cmp      r3, #0                   @ 0204EE68 000053e3
    bne      loc_0204EE30             @ 0204EE6C efffff1a
loc_0204EE70:
    mov      r1, #0                   @ 0204EE70 0010a0e3
    str      r1, [r4, #0xc]           @ 0204EE74 0c1084e5
    ldr      r1, [r0, #8]             @ 0204EE78 081090e5
    str      r1, [r4, #8]             @ 0204EE7C 081084e5
    str      r4, [r0, #8]             @ 0204EE80 084080e5
    ldr      r1, [r4, #8]             @ 0204EE84 081094e5
    cmp      r1, #0                   @ 0204EE88 000051e3
    strne    r4, [r1, #0xc]           @ 0204EE8C 0c408115
    streq    r4, [r0, #4]             @ 0204EE90 04408005
    cmp      r3, #0                   @ 0204EE94 000053e3
    ldreq    r1, [r0]                 @ 0204EE98 00109005
    streq    r1, [r4, #4]             @ 0204EE9C 04108405
    ldreq    r1, [r0]                 @ 0204EEA0 00109005
    addeq    r1, r1, #1               @ 0204EEA4 01108102
    streq    r1, [r0]                 @ 0204EEA8 00108005
    pop      {r4, pc}                 @ 0204EEAC 1080bde8

@ ======================================================================
@ sub_0204EEB0  [arm]  addr=0x0204EEB0 size=0x178  category=unknown
@   - Contains a loop
@   - Calls: thunk_0204E678, sub_02007EF0, sub_02007F3C, sub_0204F028, sub_02008230, sub_02008260
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204EEB0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204EEB0 f84f2de9
    sub      sp, sp, #0x10            @ 0204EEB4 10d04de2
    mov      fp, r0                   @ 0204EEB8 00b0a0e1
    mov      r4, r1                   @ 0204EEBC 0140a0e1
    bl       thunk_0204E678           @ 0204EEC0 ecfdffeb
    mov      r6, #0                   @ 0204EEC4 0060a0e3
    str      r0, [sp]                 @ 0204EEC8 00008de5
    mov      r0, r6                   @ 0204EECC 0600a0e1
    mov      r1, r4                   @ 0204EED0 0410a0e1
    mov      r2, #0xc0                @ 0204EED4 c020a0e3
    bl       sub_02007EF0             @ 0204EED8 04e4feeb
    mov      r5, #0x40                @ 0204EEDC 4050a0e3
    mov      r0, fp                   @ 0204EEE0 0b00a0e1
    mov      r1, r4                   @ 0204EEE4 0410a0e1
    mov      r2, r5                   @ 0204EEE8 0520a0e1
    bl       sub_02007F3C             @ 0204EEEC 12e4feeb
    ldr      r0, [sp]                 @ 0204EEF0 00009de5
    strh     r6, [r4, #0x3e]          @ 0204EEF4 be63c4e1
    add      r0, r0, #0x1000          @ 0204EEF8 010a80e2
    ldrb     r0, [r0, #0x2df]         @ 0204EEFC df02d0e5
    ldr      r1, [pc, #0x150]         @ 0204EF00 50119fe5 | ptr 0x0211C2D4
    mov      r7, #0                   @ 0204EF04 0070a0e3
    cmp      r0, #1                   @ 0204EF08 010050e3
    moveq    r0, #0x20                @ 0204EF0C 2000a003
    strheq   r0, [r4]                 @ 0204EF10 b000c401
    strhne   r5, [r4]                 @ 0204EF14 b050c411
    ldrb     r3, [r1]                 @ 0204EF18 0030d1e5
    ldrb     r2, [r1, #1]             @ 0204EF1C 0120d1e5
    ldr      r0, [pc, #0x134]         @ 0204EF20 34019fe5 | ptr 0x0211C2D8
    strb     r3, [sp, #9]             @ 0204EF24 0930cde5
    strb     r2, [sp, #0xa]           @ 0204EF28 0a20cde5
    ldrb     r5, [r1, #2]             @ 0204EF2C 0250d1e5
    ldrb     r3, [r1, #3]             @ 0204EF30 0330d1e5
    ldrb     r2, [r0]                 @ 0204EF34 0020d0e5
    ldrb     r1, [r0, #1]             @ 0204EF38 0110d0e5
    strb     r5, [sp, #0xb]           @ 0204EF3C 0b50cde5
    strb     r2, [sp, #4]             @ 0204EF40 0420cde5
    strb     r3, [sp, #0xc]           @ 0204EF44 0c30cde5
    strb     r1, [sp, #5]             @ 0204EF48 0510cde5
    ldrb     r1, [r0, #3]             @ 0204EF4C 0310d0e5
    ldrb     r2, [r0, #2]             @ 0204EF50 0220d0e5
    mov      r8, r7                   @ 0204EF54 0780a0e1
    strb     r1, [sp, #7]             @ 0204EF58 0710cde5
    strb     r2, [sp, #6]             @ 0204EF5C 0620cde5
    ldrb     r0, [r0, #4]             @ 0204EF60 0400d0e5
    add      r5, fp, #0x40            @ 0204EF64 40508be2
    add      r6, r4, #0x40            @ 0204EF68 406084e2
    strb     r0, [sp, #8]             @ 0204EF6C 0800cde5
    ldrh     r0, [fp, #0x3e]          @ 0204EF70 be03dbe1
    cmp      r0, #0                   @ 0204EF74 000050e3
    bls      sub_0204F028             @ 0204EF78 2a00009a
loc_0204EF7C:
    ldrb     r0, [r5]                 @ 0204EF7C 0000d5e5
    ldrb     sb, [r5, #1]             @ 0204EF80 0190d5e5
    cmp      r0, #0x32                @ 0204EF84 320050e3
    cmpne    r0, #0x2a                @ 0204EF88 2a005013
    cmpne    r0, #0x2f                @ 0204EF8C 2f005013
    cmpne    r0, #7                   @ 0204EF90 07005013
    cmpne    r0, #0x30                @ 0204EF94 30005013
    bne      loc_0204EFA0             @ 0204EF98 0000001a
    b        loc_0204EFD8             @ 0204EF9C 0d0000ea
loc_0204EFA0:
    cmp      r0, #0xdd                @ 0204EFA0 dd0050e3
    bne      loc_0204F008             @ 0204EFA4 1700001a
    add      r1, sp, #9               @ 0204EFA8 09108de2
    mov      r2, #4                   @ 0204EFAC 0420a0e3
    add      r0, r5, #2               @ 0204EFB0 020085e2
    bl       sub_02008230             @ 0204EFB4 9de4feeb
    cmp      r0, #0                   @ 0204EFB8 000050e3
    beq      loc_0204EFD8             @ 0204EFBC 0500000a
    add      r1, sp, #4               @ 0204EFC0 04108de2
    mov      r2, #5                   @ 0204EFC4 0520a0e3
    add      r0, r5, #2               @ 0204EFC8 020085e2
    bl       sub_02008230             @ 0204EFCC 97e4feeb
    cmp      r0, #0                   @ 0204EFD0 000050e3
    bne      loc_0204F008             @ 0204EFD4 0b00001a
loc_0204EFD8:
    add      sl, sb, #2               @ 0204EFD8 02a089e2
    mov      r0, r5                   @ 0204EFDC 0500a0e1
    mov      r1, r6                   @ 0204EFE0 0610a0e1
    and      r2, sl, #0xff            @ 0204EFE4 ff200ae2
    bl       sub_02008260             @ 0204EFE8 9ce4feeb
    ldrh     r0, [r4, #0x3e]          @ 0204EFEC be03d4e1
    and      r1, sl, #0xff            @ 0204EFF0 ff100ae2
    add      r1, r7, r1               @ 0204EFF4 011087e0
    add      r0, r0, #1               @ 0204EFF8 010080e2
    add      r6, r6, sl               @ 0204EFFC 0a6086e0
    and      r7, r1, #0xff            @ 0204F000 ff7001e2
    strh     r0, [r4, #0x3e]          @ 0204F004 be03c4e1
loc_0204F008:
    ldrh     r1, [fp, #0x3e]          @ 0204F008 be13dbe1
    add      r0, r8, #1               @ 0204F00C 010088e2
    add      r2, sb, #2               @ 0204F010 022089e2
    add      r5, r5, r2               @ 0204F014 025085e0
    lsl      r0, r0, #0x10            @ 0204F018 0008a0e1
    cmp      r1, r0, lsr #16          @ 0204F01C 200851e1
    lsr      r8, r0, #0x10            @ 0204F020 2088a0e1
    bhi      loc_0204EF7C             @ 0204F024 d4ffff8a

@ ======================================================================
@ sub_0204F028  [arm]  addr=0x0204F028 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F028:
    .arm
    ldr      r0, [sp]                 @ 0204F028 00009de5
    add      r0, r0, #0x1000          @ 0204F02C 010a80e2
    ldrb     r0, [r0, #0x2df]         @ 0204F030 df02d0e5
    cmp      r0, #1                   @ 0204F034 010050e3
    ldrheq   r1, [r4]                 @ 0204F038 b010d401
    lsleq    r0, r7, #0x10            @ 0204F03C 0708a001
    addeq    r0, r1, r0, lsr #16      @ 0204F040 20088100
    ldrhne   r0, [r4]                 @ 0204F044 b000d411
    addne    r0, r0, r7               @ 0204F048 07008010
    strh     r0, [r4]                 @ 0204F04C b000c4e1
    add      sp, sp, #0x10            @ 0204F050 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204F054 f88fbde8
    .word    0x0211C2D4          @ 0204F058
    .word    0x0211C2D8          @ 0204F05C

@ ======================================================================
@ sub_0204F060  [arm]  addr=0x0204F060 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02005E68
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F060:
    .arm
    push     {r3, r4, r5, lr}         @ 0204F060 38402de9
    ldr      r4, [pc, #0x3c]          @ 0204F064 3c409fe5
    ldrb     r0, [r4]                 @ 0204F068 0000d4e5
    cmp      r0, #0                   @ 0204F06C 000050e3
    popne    {r3, r4, r5, pc}         @ 0204F070 3880bd18
    mov      r0, #1                   @ 0204F074 0100a0e3
    mov      r5, #0                   @ 0204F078 0050a0e3
    strb     r0, [r4]                 @ 0204F07C 0000c4e5
    ldr      r0, [pc, #0x24]          @ 0204F080 24009fe5
    mov      r1, r5                   @ 0204F084 0510a0e1
    mov      r2, #6                   @ 0204F088 0620a0e3
    strh     r5, [r4, #0x24]          @ 0204F08C b452c4e1
    bl       mi_cpu_fill8             @ 0204F090 bce3feeb
    str      r5, [r4, #8]             @ 0204F094 085084e5
    ldr      r0, [pc, #0x10]          @ 0204F098 10009fe5
    str      r5, [r4, #4]             @ 0204F09C 045084e5
    bl       sub_02005E68             @ 0204F0A0 70dbfeeb
    pop      {r3, r4, r5, pc}         @ 0204F0A4 3880bde8
    .word    0x02164F3C          @ 0204F0A8
    .word    0x02164F6C          @ 0204F0AC
    .word    0x02164F48          @ 0204F0B0

@ ======================================================================
@ sub_0204F0B4  [arm]  addr=0x0204F0B4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F0B4:
    .arm
    push     {r3, lr}                 @ 0204F0B4 08402de9
    ldr      ip, [pc, #0x10]          @ 0204F0B8 10c09fe5
    ldr      ip, [ip, #0x28]          @ 0204F0BC 28c09ce5
    cmp      ip, #0                   @ 0204F0C0 00005ce3
    popeq    {r3, pc}                 @ 0204F0C4 0880bd08
    blx      ip                       @ 0204F0C8 3cff2fe1
    pop      {r3, pc}                 @ 0204F0CC 0880bde8
    .word    0x02164F3C          @ 0204F0D0

@ ======================================================================
@ thunk_0204F0D4  [arm]  addr=0x0204F0D4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0204F0D4:
    .arm
    ldr      r0, [pc]                 @ 0204F0D4 00009fe5
    bx       lr                       @ 0204F0D8 1eff2fe1
    .word    0x02164F3C          @ 0204F0DC

@ ======================================================================
@ sub_0204F0E0  [arm]  addr=0x0204F0E0 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204F0E0:
    .arm
    push     {r3, r4, r5, lr}         @ 0204F0E0 38402de9
    mov      r5, #0                   @ 0204F0E4 0050a0e3
    bl       thunk_0204E678           @ 0204F0E8 62fdffeb
    mov      r4, r0                   @ 0204F0EC 0040a0e1
    bl       os_disable_irq           @ 0204F0F0 7fe0feeb
    cmp      r4, #0                   @ 0204F0F4 000054e3
    beq      loc_0204F118             @ 0204F0F8 0600000a
    add      r1, r4, #0x1000          @ 0204F0FC 011a84e2
    ldrb     r2, [r1, #0x2de]         @ 0204F100 de22d1e5
    cmp      r2, #9                   @ 0204F104 090052e3
    ldrbeq   r1, [r1, #0x2dd]         @ 0204F108 dd12d105
    cmpeq    r1, #0                   @ 0204F10C 00005103
    addeq    r1, r4, #0x2e4           @ 0204F110 b91f8402
    addeq    r5, r1, #0x1000          @ 0204F114 015a8102
loc_0204F118:
    bl       os_restore_irq           @ 0204F118 7ae0feeb
    mov      r0, r5                   @ 0204F11C 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204F120 3880bde8

@ ======================================================================
@ sub_0204F124  [arm]  addr=0x0204F124 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204F124:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204F124 f8402de9
    mov      r7, #0                   @ 0204F128 0070a0e3
    mov      r5, r0                   @ 0204F12C 0050a0e1
    mov      r4, r7                   @ 0204F130 0740a0e1
    bl       thunk_0204E678           @ 0204F134 4ffdffeb
    mov      r6, r0                   @ 0204F138 0060a0e1
    bl       os_disable_irq           @ 0204F13C 6ce0feeb
    cmp      r6, #0                   @ 0204F140 000056e3
    beq      loc_0204F16C             @ 0204F144 0800000a
    add      r1, r6, #0x1000          @ 0204F148 011a86e2
    ldrb     r2, [r1, #0x2de]         @ 0204F14C de22d1e5
    cmp      r2, #9                   @ 0204F150 090052e3
    ldrbeq   r1, [r1, #0x2dd]         @ 0204F154 dd12d105
    cmpeq    r1, #0                   @ 0204F158 00005103
    addeq    r1, r6, #0x1200          @ 0204F15C 121c8602
    ldrheq   r4, [r1, #0xea]          @ 0204F160 ba4ed101
    addeq    r1, r6, #0x2ec           @ 0204F164 bb1f8602
    addeq    r7, r1, #0x1000          @ 0204F168 017a8102
loc_0204F16C:
    bl       os_restore_irq           @ 0204F16C 65e0feeb
    cmp      r5, #0                   @ 0204F170 000055e3
    strhne   r4, [r5]                 @ 0204F174 b040c511
    mov      r0, r7                   @ 0204F178 0700a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F17C f880bde8

@ ======================================================================
@ sub_0204F180  [arm]  addr=0x0204F180 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_0204F180:
    .arm
    push     {r4, lr}                 @ 0204F180 10402de9
    mov      r4, r0                   @ 0204F184 0040a0e1
    bl       os_disable_irq           @ 0204F188 59e0feeb
    ldr      r1, [pc, #8]             @ 0204F18C 08109fe5
    str      r4, [r1, #0x28]          @ 0204F190 284081e5
    bl       os_restore_irq           @ 0204F194 5be0feeb
    pop      {r4, pc}                 @ 0204F198 1080bde8
    .word    0x02164F3C          @ 0204F19C

@ ======================================================================
@ sub_0204F1A0  [arm]  addr=0x0204F1A0 size=0x118  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, os_restore_irq, sub_02005E8C, thunk_02005EDC, sub_0204F308, sub_0204F998
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F1A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0204F1A0 f0472de9
    sub      sp, sp, #8               @ 0204F1A4 08d04de2
    mov      sb, r0                   @ 0204F1A8 0090a0e1
    mov      r8, r1                   @ 0204F1AC 0180a0e1
    mov      r7, r2                   @ 0204F1B0 0270a0e1
    mov      r6, r3                   @ 0204F1B4 0360a0e1
    bl       os_disable_irq           @ 0204F1B8 4de0feeb
    mov      r5, r0                   @ 0204F1BC 0050a0e1
    bl       thunk_0204E678           @ 0204F1C0 2cfdffeb
    cmp      r0, #0                   @ 0204F1C4 000050e3
    bne      loc_0204F1E0             @ 0204F1C8 0400001a
    mov      r0, r5                   @ 0204F1CC 0500a0e1
    bl       os_restore_irq           @ 0204F1D0 4ce0feeb
    add      sp, sp, #8               @ 0204F1D4 08d08de2
    mvn      r0, #0                   @ 0204F1D8 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0204F1DC f087bde8
loc_0204F1E0:
    ldr      sl, [pc, #0xcc]          @ 0204F1E0 cca09fe5
    mov      r0, sl                   @ 0204F1E4 0a00a0e1
    bl       sub_02005E8C             @ 0204F1E8 27dbfeeb
    bl       thunk_0204E678           @ 0204F1EC 21fdffeb
    movs     r4, r0                   @ 0204F1F0 0040b0e1
    bne      loc_0204F214             @ 0204F1F4 0600001a
    mov      r0, sl                   @ 0204F1F8 0a00a0e1
    bl       thunk_02005EDC           @ 0204F1FC 36dbfeeb
    mov      r0, r5                   @ 0204F200 0500a0e1
    bl       os_restore_irq           @ 0204F204 3fe0feeb
    add      sp, sp, #8               @ 0204F208 08d08de2
    mvn      r0, #0                   @ 0204F20C 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0204F210 f087bde8
loc_0204F214:
    add      r0, r4, #0x1000          @ 0204F214 010a84e2
    ldrb     r1, [r0, #0x2de]         @ 0204F218 de12d0e5
    cmp      r1, #9                   @ 0204F21C 090051e3
    bne      loc_0204F230             @ 0204F220 0200001a
    ldrb     r1, [r0, #0x2dd]         @ 0204F224 dd12d0e5
    cmp      r1, #1                   @ 0204F228 010051e3
    bne      loc_0204F24C             @ 0204F22C 0600001a
loc_0204F230:
    ldr      r0, [pc, #0x7c]          @ 0204F230 7c009fe5
    bl       thunk_02005EDC           @ 0204F234 28dbfeeb
    mov      r0, r5                   @ 0204F238 0500a0e1
    bl       os_restore_irq           @ 0204F23C 31e0feeb
    add      sp, sp, #8               @ 0204F240 08d08de2
    mvn      r0, #3                   @ 0204F244 0300e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0204F248 f087bde8
loc_0204F24C:
    ldr      r1, [sp, #0x28]          @ 0204F24C 28109de5
    str      r6, [sp]                 @ 0204F250 00608de5
    str      r1, [sp, #4]             @ 0204F254 04108de5
    ldrb     r0, [r0, #0x2df]         @ 0204F258 df02d0e5
    mov      r1, r4                   @ 0204F25C 0410a0e1
    mov      r2, r8                   @ 0204F260 0820a0e1
    mov      r3, r7                   @ 0204F264 0730a0e1
    bl       sub_0204F308             @ 0204F268 260000eb
    add      r1, r4, #0x1000          @ 0204F26C 011a84e2
    ldrb     r1, [r1, #0x2df]         @ 0204F270 df12d1e5
    cmp      r1, #1                   @ 0204F274 010051e3
    bne      loc_0204F294             @ 0204F278 0500001a
    lsl      r2, r0, #0x10            @ 0204F27C 0028a0e1
    mov      r0, sb                   @ 0204F280 0900a0e1
    mov      r1, r4                   @ 0204F284 0410a0e1
    lsr      r2, r2, #0x10            @ 0204F288 2228a0e1
    mov      r3, #0                   @ 0204F28C 0030a0e3
    bl       sub_0204F998             @ 0204F290 c00100eb
loc_0204F294:
    ldr      r0, [pc, #0x18]          @ 0204F294 18009fe5
    bl       thunk_02005EDC           @ 0204F298 0fdbfeeb
    mov      r0, r5                   @ 0204F29C 0500a0e1
    bl       os_restore_irq           @ 0204F2A0 18e0feeb
    ldr      r0, [sp, #0x28]          @ 0204F2A4 28009de5
    add      r0, r7, r0               @ 0204F2A8 000087e0
    add      sp, sp, #8               @ 0204F2AC 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0204F2B0 f087bde8
    .word    0x02164F48          @ 0204F2B4

@ ======================================================================
@ sub_0204F2B8  [arm]  addr=0x0204F2B8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020056FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F2B8:
    .arm
    push     {r3, lr}                 @ 0204F2B8 08402de9
    ldr      r2, [r0, #8]             @ 0204F2BC 082090e5
    ldr      r1, [pc, #0x24]          @ 0204F2C0 24109fe5
    cmp      r2, r1                   @ 0204F2C4 010052e1
    popne    {r3, pc}                 @ 0204F2C8 0880bd18
    ldr      r1, [r0, #0xc]           @ 0204F2CC 0c1090e5
    subs     r1, r1, #1               @ 0204F2D0 011051e2
    str      r1, [r0, #0xc]           @ 0204F2D4 0c1080e5
    popne    {r3, pc}                 @ 0204F2D8 0880bd18
    mov      r1, #0                   @ 0204F2DC 0010a0e3
    str      r1, [r0, #8]             @ 0204F2E0 081080e5
    bl       sub_020056FC             @ 0204F2E4 04d9feeb
    pop      {r3, pc}                 @ 0204F2E8 0880bde8
    .word    0x01FF8000          @ 0204F2EC
    .word    0xE59F1008          @ 0204F2F0
    .word    0xE59FC008          @ 0204F2F4
    .word    0xE3A02006          @ 0204F2F8
    .word    0xE12FFF1C          @ 0204F2FC
    .word    0x02164F6C          @ 0204F300
    .word    0x02008260          @ 0204F304 | func pointer -> sub_02008260

@ ======================================================================
@ sub_0204F308  [arm]  addr=0x0204F308 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008260
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F308:
    .arm
    push     {r4, r5, r6, lr}         @ 0204F308 70402de9
    mov      r5, r3                   @ 0204F30C 0350a0e1
    mov      r0, r2                   @ 0204F310 0200a0e1
    mov      r2, r5                   @ 0204F314 0520a0e1
    mov      r6, r1                   @ 0204F318 0160a0e1
    ldr      r4, [sp, #0x14]          @ 0204F31C 14409de5
    bl       sub_02008260             @ 0204F320 cee3feeb
    ldr      r0, [sp, #0x10]          @ 0204F324 10009de5
    cmp      r0, #0                   @ 0204F328 000050e3
    ldrne    r2, [sp, #0x14]          @ 0204F32C 14209d15
    cmpne    r2, #0                   @ 0204F330 00005213
    beq      loc_0204F340             @ 0204F334 0100000a
    add      r1, r6, r5               @ 0204F338 051086e0
    bl       sub_02008260             @ 0204F33C c7e3feeb
loc_0204F340:
    add      r0, r5, r4               @ 0204F340 040085e0
    pop      {r4, r5, r6, pc}         @ 0204F344 7080bde8

@ ======================================================================
@ sub_0204F348  [arm]  addr=0x0204F348 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F378
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204F348:
    .arm
    push     {r3, lr}                 @ 0204F348 08402de9
    cmp      r2, #0                   @ 0204F34C 000052e3
    mov      lr, #0                   @ 0204F350 00e0a0e3
    bls      sub_0204F378             @ 0204F354 0700009a

@ ======================================================================
@ sub_0204F358  [arm]  addr=0x0204F358 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F358
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F358:
    .arm
    ldrb     ip, [r0, lr]             @ 0204F358 0ec0d0e7
    ldrb     r3, [r1, lr]             @ 0204F35C 0e30d1e7
    cmp      ip, r3                   @ 0204F360 03005ce1
    movne    r0, #0                   @ 0204F364 0000a013
    popne    {r3, pc}                 @ 0204F368 0880bd18
    add      lr, lr, #1               @ 0204F36C 01e08ee2
    cmp      lr, r2                   @ 0204F370 02005ee1
    blo      sub_0204F358             @ 0204F374 f7ffff3a

@ ======================================================================
@ sub_0204F378  [arm]  addr=0x0204F378 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F378:
    .arm
    mov      r0, #1                   @ 0204F378 0100a0e3
    pop      {r3, pc}                 @ 0204F37C 0880bde8

@ ======================================================================
@ thunk_0204F380  [arm]  addr=0x0204F380 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0204F380:
    .arm
    ldr      ip, [pc, #4]             @ 0204F380 04c09fe5 | func pointer
    mov      r2, #6                   @ 0204F384 0620a0e3
    bx       ip                       @ 0204F388 1cff2fe1
    .word    0x0204F348          @ 0204F38C | func pointer -> sub_0204F348

@ ======================================================================
@ sub_0204F390  [arm]  addr=0x0204F390 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_0204E678, sub_0204F40C, sub_0204F3D8, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204F390:
    .arm
    push     {r3, r4, r5, lr}         @ 0204F390 38402de9
    bl       os_disable_irq           @ 0204F394 d6dffeeb
    mov      r4, r0                   @ 0204F398 0040a0e1
    bl       thunk_0204E678           @ 0204F39C b5fcffeb
    cmp      r0, #0                   @ 0204F3A0 000050e3
    mov      r5, #0                   @ 0204F3A4 0050a0e3
    beq      loc_0204F3C8             @ 0204F3A8 0600000a
    add      r0, r0, #0x1000          @ 0204F3AC 010a80e2
    ldrb     r0, [r0, #0x2de]         @ 0204F3B0 de02d0e5
    cmp      r0, #9                   @ 0204F3B4 090050e3
    bne      loc_0204F3C8             @ 0204F3B8 0200001a
    bl       sub_0204F40C             @ 0204F3BC 120000eb
    bl       sub_0204F3D8             @ 0204F3C0 040000eb
    mov      r5, r0                   @ 0204F3C4 0050a0e1
loc_0204F3C8:
    mov      r0, r4                   @ 0204F3C8 0400a0e1
    bl       os_restore_irq           @ 0204F3CC cddffeeb
    mov      r0, r5                   @ 0204F3D0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0204F3D4 3880bde8

@ ======================================================================
@ sub_0204F3D8  [arm]  addr=0x0204F3D8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F3D8:
    .arm
    push     {r4, lr}                 @ 0204F3D8 10402de9
    mov      r4, r0                   @ 0204F3DC 0040a0e1
    bl       thunk_0204E678           @ 0204F3E0 a4fcffeb
    cmp      r4, #0x1c                @ 0204F3E4 1c0054e3
    movhs    r0, #3                   @ 0204F3E8 0300a023
    pophs    {r4, pc}                 @ 0204F3EC 1080bd28
    cmp      r4, #0x16                @ 0204F3F0 160054e3
    movhs    r0, #2                   @ 0204F3F4 0200a023
    pophs    {r4, pc}                 @ 0204F3F8 1080bd28
    mov      r0, #1                   @ 0204F3FC 0100a0e3
    cmp      r4, #0x10                @ 0204F400 100054e3
    movlo    r0, #0                   @ 0204F404 0000a033
    pop      {r4, pc}                 @ 0204F408 1080bde8

@ ======================================================================
@ sub_0204F40C  [arm]  addr=0x0204F40C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F450
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F40C:
    .arm
    push     {r3, lr}                 @ 0204F40C 08402de9
    ldr      r1, [pc, #0x6c]          @ 0204F410 6c109fe5
    mov      r0, #0                   @ 0204F414 0000a0e3
    ldrb     r1, [r1]                 @ 0204F418 0010d1e5
    cmp      r1, #0x10                @ 0204F41C 100051e3
    bls      sub_0204F450             @ 0204F420 0a00009a
    ldr      r2, [pc, #0x5c]          @ 0204F424 5c209fe5
    mov      r3, r0                   @ 0204F428 0030a0e1

@ ======================================================================
@ sub_0204F42C  [arm]  addr=0x0204F42C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F42C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F42C:
    .arm
    ldrb     r1, [r2, r3]             @ 0204F42C 0310d2e7
    add      r3, r3, #1               @ 0204F430 013083e2
    cmp      r3, #0x10                @ 0204F434 100053e3
    add      r0, r0, r1               @ 0204F438 010080e0
    blt      sub_0204F42C             @ 0204F43C faffffba
    asr      r1, r0, #3               @ 0204F440 c011a0e1
    add      r0, r0, r1, lsr #28      @ 0204F444 210e80e0
    asr      r0, r0, #4               @ 0204F448 4002a0e1
    b        loc_0204F47C             @ 0204F44C 0a0000ea

@ ======================================================================
@ sub_0204F450  [arm]  addr=0x0204F450 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F450:
    .arm
    cmp      r1, #0                   @ 0204F450 000051e3
    beq      loc_0204F47C             @ 0204F454 0800000a
    mov      ip, r0                   @ 0204F458 00c0a0e1
    ble      sub_0204F478             @ 0204F45C 050000da
    ldr      r3, [pc, #0x20]          @ 0204F460 20309fe5

@ ======================================================================
@ sub_0204F464  [arm]  addr=0x0204F464 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F464
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F464:
    .arm
    ldrb     r2, [r3, ip]             @ 0204F464 0c20d3e7
    add      ip, ip, #1               @ 0204F468 01c08ce2
    cmp      ip, r1                   @ 0204F46C 01005ce1
    add      r0, r0, r2               @ 0204F470 020080e0
    blt      sub_0204F464             @ 0204F474 faffffba

@ ======================================================================
@ sub_0204F478  [arm]  addr=0x0204F478 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F478:
    .arm
    bl       sub_02023F68             @ 0204F478 ba52ffeb
loc_0204F47C:
    and      r0, r0, #0xff            @ 0204F47C ff0000e2
    pop      {r3, pc}                 @ 0204F480 0880bde8
    .word    0x02164F74          @ 0204F484
    .word    0x02164F75          @ 0204F488

@ ======================================================================
@ sub_0204F48C  [arm]  addr=0x0204F48C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F48C:
    .arm
    push     {r4, lr}                 @ 0204F48C 10402de9
    mov      r4, r0                   @ 0204F490 0040a0e1
    bl       thunk_0204E678           @ 0204F494 77fcffeb
    ldr      r2, [pc, #0x44]          @ 0204F498 44209fe5
    asr      r0, r4, #2               @ 0204F49C 4401a0e1
    ldrb     ip, [r2]                 @ 0204F4A0 00c0d2e5
    tst      r4, #2                   @ 0204F4A4 020014e3
    addeq    r0, r0, #0x19            @ 0204F4A8 19008002
    lsr      r1, ip, #0x1f            @ 0204F4AC ac1fa0e1
    and      lr, r0, #0xff            @ 0204F4B0 ffe000e2
    rsb      r0, r1, ip, lsl #28      @ 0204F4B4 0c0e61e0
    ldr      r3, [pc, #0x28]          @ 0204F4B8 28309fe5
    add      r0, r1, r0, ror #28      @ 0204F4BC 600e81e0
    strb     lr, [r3, r0]             @ 0204F4C0 00e0c3e7
    add      r0, ip, #1               @ 0204F4C4 01008ce2
    cmp      ip, #0x10                @ 0204F4C8 10005ce3
    lsrhs    r1, r0, #0x1f            @ 0204F4CC a01fa021
    rsbhs    r0, r1, r0, lsl #28      @ 0204F4D0 000e6120
    addhs    r0, r1, r0, ror #28      @ 0204F4D4 600e8120
    addhs    r0, r0, #0x10            @ 0204F4D8 10008022
    strb     r0, [r2]                 @ 0204F4DC 0000c2e5
    pop      {r4, pc}                 @ 0204F4E0 1080bde8
    .word    0x02164F74          @ 0204F4E4
    .word    0x02164F75          @ 0204F4E8

@ ======================================================================
@ timer_0204F4EC  [arm]  addr=0x0204F4EC size=0x138  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_020112CC, timer_0204E8FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204F4EC:
    .arm
    push     {r3, r4, r5, lr}         @ 0204F4EC 38402de9
    sub      sp, sp, #8               @ 0204F4F0 08d04de2
    bl       thunk_0204E678           @ 0204F4F4 5ffcffeb
    mov      r5, r0                   @ 0204F4F8 0050a0e1
    add      r0, r5, #0x1000          @ 0204F4FC 010a85e2
    ldr      r1, [r0, #0x2c0]         @ 0204F500 c01290e5
    add      r0, r5, #0x3a0           @ 0204F504 3a0e85e2
    lsl      r1, r1, #0x10            @ 0204F508 0118a0e1
    add      r0, r0, #0x1000          @ 0204F50C 010a80e2
    lsr      r1, r1, #0x10            @ 0204F510 2118a0e1
    bl       sub_020112CC             @ 0204F514 6c07ffeb
    cmp      r0, #6                   @ 0204F518 060050e3
    addls    pc, pc, r0, lsl #2       @ 0204F51C 00f18f90
    b        loc_0204F560             @ 0204F520 0e0000ea
    .word    0xEA000012          @ 0204F524
    .word    0xEA00000C          @ 0204F528
    .word    0xEA00000B          @ 0204F52C
    .word    0xEA000002          @ 0204F530
    .word    0xEA000006          @ 0204F534
    .word    0xEA000008          @ 0204F538
    .word    0xEA000007          @ 0204F53C
    .word    0xE3A0000B          @ 0204F540
    .word    0xEBFFFCEC          @ 0204F544
    .word    0xE28DD008          @ 0204F548
    .word    0xE3A00007          @ 0204F54C
    .word    0xE8BD8038          @ 0204F550
    .word    0xE28DD008          @ 0204F554
    .word    0xE3A00005          @ 0204F558
    .word    0xE8BD8038          @ 0204F55C
loc_0204F560:
    mov      r0, #0xb                 @ 0204F560 0b00a0e3
    bl       timer_0204E8FC           @ 0204F564 e4fcffeb
    add      sp, sp, #8               @ 0204F568 08d08de2
    mov      r0, #7                   @ 0204F56C 0700a0e3
    pop      {r3, r4, r5, pc}         @ 0204F570 3880bde8
    .word    0xE59F00A0          @ 0204F574
    .word    0xEBFF09E2          @ 0204F578
    .word    0xE3500000          @ 0204F57C
    .word    0x0A000004          @ 0204F580
    .word    0xE3A0000B          @ 0204F584
    .word    0xEBFFFCDB          @ 0204F588
    .word    0xE28DD008          @ 0204F58C
    .word    0xE3A00007          @ 0204F590
    .word    0xE8BD8038          @ 0204F594
    .word    0xE28D4000          @ 0204F598
    .word    0xE1A00004          @ 0204F59C
    .word    0xEBFEDFB5          @ 0204F5A0
    .word    0xE1A00004          @ 0204F5A4
    .word    0xEBFFFF50          @ 0204F5A8
    .word    0xE59F006C          @ 0204F5AC
    .word    0xEBFF0BA4          @ 0204F5B0
    .word    0xE3500002          @ 0204F5B4
    .word    0x0A000004          @ 0204F5B8
    .word    0xE3500003          @ 0204F5BC
    .word    0x0A00000D          @ 0204F5C0
    .word    0xE3500008          @ 0204F5C4
    .word    0x0A000006          @ 0204F5C8
    .word    0xEA00000A          @ 0204F5CC
    .word    0xE3A00002          @ 0204F5D0
    .word    0xEBFFFCC8          @ 0204F5D4
    .word    0xE2850C12          @ 0204F5D8
    .word    0xE3A01001          @ 0204F5DC
    .word    0xE1C01DBA          @ 0204F5E0
    .word    0xEA000009          @ 0204F5E4
    .word    0xE3A0000C          @ 0204F5E8
    .word    0xEBFFFCC2          @ 0204F5EC
    .word    0xE28DD008          @ 0204F5F0
    .word    0xE3A00001          @ 0204F5F4
    .word    0xE8BD8038          @ 0204F5F8
    .word    0xE3A0000B          @ 0204F5FC
    .word    0xEBFFFCBD          @ 0204F600
    .word    0xE28DD008          @ 0204F604
    .word    0xE3A00007          @ 0204F608
    .word    0xE8BD8038          @ 0204F60C
    .word    0xE3A00003          @ 0204F610
    .word    0xE28DD008          @ 0204F614
    .word    0xE8BD8038          @ 0204F618
    .word    0x0204FB1C          @ 0204F61C | func pointer -> timer_0204FB1C
    .word    0x0204FB90          @ 0204F620 | func pointer -> timer_0204FB90

@ ======================================================================
@ timer_0204F624  [arm]  addr=0x0204F624 size=0x6C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_0201254C, timer_0204E8FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204F624:
    .arm
    push     {r4, lr}                 @ 0204F624 10402de9
    bl       thunk_0204E678           @ 0204F628 12fcffeb
    mov      r4, r0                   @ 0204F62C 0040a0e1
    ldr      r0, [pc, #0x54]          @ 0204F630 54009fe5 | func pointer
    bl       sub_0201254C             @ 0204F634 c40bffeb
    cmp      r0, #2                   @ 0204F638 020050e3
    beq      loc_0204F654             @ 0204F63C 0400000a
    cmp      r0, #3                   @ 0204F640 030050e3
    beq      loc_0204F674             @ 0204F644 0a00000a
    cmp      r0, #8                   @ 0204F648 080050e3
    beq      loc_0204F66C             @ 0204F64C 0600000a
    b        loc_0204F674             @ 0204F650 070000ea
loc_0204F654:
    mov      r0, #4                   @ 0204F654 0400a0e3
    bl       timer_0204E8FC           @ 0204F658 a7fcffeb
    add      r0, r4, #0x1200          @ 0204F65C 120c84e2
    mov      r1, #2                   @ 0204F660 0210a0e3
    strh     r1, [r0, #0xda]          @ 0204F664 ba1dc0e1
    b        loc_0204F684             @ 0204F668 050000ea
loc_0204F66C:
    mov      r0, #4                   @ 0204F66C 0400a0e3
    pop      {r4, pc}                 @ 0204F670 1080bde8
loc_0204F674:
    mov      r0, #0xb                 @ 0204F674 0b00a0e3
    bl       timer_0204E8FC           @ 0204F678 9ffcffeb
    mov      r0, #7                   @ 0204F67C 0700a0e3
    pop      {r4, pc}                 @ 0204F680 1080bde8
loc_0204F684:
    mov      r0, #3                   @ 0204F684 0300a0e3
    pop      {r4, pc}                 @ 0204F688 1080bde8
    .word    0x0204FB90          @ 0204F68C | func pointer -> timer_0204FB90

@ ======================================================================
@ timer_0204F690  [arm]  addr=0x0204F690 size=0x108  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_02050920, cache_mpu_0200611C, sub_02012874, timer_0204E8FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204F690:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204F690 f8402de9
    mov      r7, r0                   @ 0204F694 0070a0e1
    mov      r6, r1                   @ 0204F698 0160a0e1
    mov      r5, r2                   @ 0204F69C 0250a0e1
    bl       thunk_0204E678           @ 0204F6A0 f4fbffeb
    mov      r4, r0                   @ 0204F6A4 0040a0e1
    add      r0, r4, #0x1000          @ 0204F6A8 010a84e2
    ldrb     r0, [r0, #0x2de]         @ 0204F6AC de02d0e5
    cmp      r0, #3                   @ 0204F6B0 030050e3
    beq      loc_0204F704             @ 0204F6B4 1200000a
    cmp      r0, #5                   @ 0204F6B8 050050e3
    beq      loc_0204F6CC             @ 0204F6BC 0200000a
    cmp      r0, #6                   @ 0204F6C0 060050e3
    beq      loc_0204F6E4             @ 0204F6C4 0600000a
    b        loc_0204F6FC             @ 0204F6C8 0b0000ea
loc_0204F6CC:
    mov      r0, r7                   @ 0204F6CC 0700a0e1
    mov      r1, r6                   @ 0204F6D0 0610a0e1
    mov      r2, r5                   @ 0204F6D4 0520a0e1
    bl       sub_02050920             @ 0204F6D8 900400eb
    mov      r0, #2                   @ 0204F6DC 0200a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F6E0 f880bde8
loc_0204F6E4:
    mov      r0, r7                   @ 0204F6E4 0700a0e1
    mov      r1, r6                   @ 0204F6E8 0610a0e1
    mov      r2, r5                   @ 0204F6EC 0520a0e1
    bl       sub_02050920             @ 0204F6F0 8a0400eb
    mov      r0, #0                   @ 0204F6F4 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F6F8 f880bde8
loc_0204F6FC:
    mov      r0, #1                   @ 0204F6FC 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F700 f880bde8
loc_0204F704:
    mov      r0, r7                   @ 0204F704 0700a0e1
    mov      r1, r6                   @ 0204F708 0610a0e1
    mov      r2, r5                   @ 0204F70C 0520a0e1
    bl       sub_02050920             @ 0204F710 820400eb
    add      r1, r4, #0x2200          @ 0204F714 221c84e2
    add      r0, r4, #0x2000          @ 0204F718 020a84e2
    ldrh     r1, [r1, #0xa4]          @ 0204F71C b41ad1e1
    ldr      r0, [r0, #0x2a0]         @ 0204F720 a00290e5
    bl       cache_mpu_0200611C       @ 0204F724 7cdafeeb
    add      r2, r4, #0x2000          @ 0204F728 022a84e2
    ldr      r0, [r2, #0x2e4]         @ 0204F72C e40292e5
    add      r1, r4, #0x2a0           @ 0204F730 2a1e84e2
    add      r3, r0, #1               @ 0204F734 013080e2
    ldr      r0, [pc, #0x54]          @ 0204F738 54009fe5 | func pointer
    add      r1, r1, #0x2000          @ 0204F73C 021a81e2
    str      r3, [r2, #0x2e4]         @ 0204F740 e43282e5
    bl       sub_02012874             @ 0204F744 4a0cffeb
    cmp      r0, #2                   @ 0204F748 020050e3
    beq      loc_0204F764             @ 0204F74C 0400000a
    cmp      r0, #3                   @ 0204F750 030050e3
    beq      loc_0204F784             @ 0204F754 0a00000a
    cmp      r0, #8                   @ 0204F758 080050e3
    beq      loc_0204F77C             @ 0204F75C 0600000a
    b        loc_0204F784             @ 0204F760 070000ea
loc_0204F764:
    mov      r0, #5                   @ 0204F764 0500a0e3
    bl       timer_0204E8FC           @ 0204F768 63fcffeb
    add      r1, r4, #0x1200          @ 0204F76C 121c84e2
    mov      r0, #3                   @ 0204F770 0300a0e3
    strh     r0, [r1, #0xda]          @ 0204F774 ba0dc1e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F778 f880bde8
loc_0204F77C:
    mov      r0, #4                   @ 0204F77C 0400a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F780 f880bde8
loc_0204F784:
    mov      r0, #0xb                 @ 0204F784 0b00a0e3
    bl       timer_0204E8FC           @ 0204F788 5bfcffeb
    mov      r0, #7                   @ 0204F78C 0700a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0204F790 f880bde8
    .word    0x0204FE2C          @ 0204F794 | func pointer -> timer_0204FE2C

@ ======================================================================
@ timer_0204F798  [arm]  addr=0x0204F798 size=0xAC  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_02013F88, timer_0204E8FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204F798:
    .arm
    push     {r3, r4, lr}             @ 0204F798 18402de9
    sub      sp, sp, #4               @ 0204F79C 04d04de2
    bl       thunk_0204E678           @ 0204F7A0 b4fbffeb
    mov      r4, r0                   @ 0204F7A4 0040a0e1
    add      r0, r4, #0x1000          @ 0204F7A8 010a84e2
    ldrb     r0, [r0, #0x2de]         @ 0204F7AC de02d0e5
    mov      r2, #0x50                @ 0204F7B0 5020a0e3
    cmp      r0, #3                   @ 0204F7B4 030050e3
    addeq    r0, r4, #0x1300          @ 0204F7B8 130c8402
    ldrheq   r1, [r0, #0xe]           @ 0204F7BC be10d001
    orreq    r1, r1, #3               @ 0204F7C0 03108103
    strheq   r1, [r0, #0x10]          @ 0204F7C4 b011c001
    ldr      r1, [pc, #0x6c]          @ 0204F7C8 6c109fe5
    ldr      r0, [pc, #0x6c]          @ 0204F7CC 6c009fe5 | func pointer
    mov      r3, r1                   @ 0204F7D0 0130a0e1
    str      r1, [sp]                 @ 0204F7D4 00108de5
    bl       sub_02013F88             @ 0204F7D8 ea11ffeb
    cmp      r0, #2                   @ 0204F7DC 020050e3
    beq      loc_0204F7F8             @ 0204F7E0 0400000a
    cmp      r0, #3                   @ 0204F7E4 030050e3
    beq      loc_0204F81C             @ 0204F7E8 0b00000a
    cmp      r0, #8                   @ 0204F7EC 080050e3
    beq      loc_0204F810             @ 0204F7F0 0600000a
    b        loc_0204F81C             @ 0204F7F4 080000ea
loc_0204F7F8:
    mov      r0, #8                   @ 0204F7F8 0800a0e3
    bl       timer_0204E8FC           @ 0204F7FC 3efcffeb
    add      r0, r4, #0x1200          @ 0204F800 120c84e2
    mov      r1, #5                   @ 0204F804 0510a0e3
    strh     r1, [r0, #0xda]          @ 0204F808 ba1dc0e1
    b        loc_0204F830             @ 0204F80C 070000ea
loc_0204F810:
    add      sp, sp, #4               @ 0204F810 04d08de2
    mov      r0, #4                   @ 0204F814 0400a0e3
    pop      {r3, r4, pc}             @ 0204F818 1880bde8
loc_0204F81C:
    mov      r0, #0xb                 @ 0204F81C 0b00a0e3
    bl       timer_0204E8FC           @ 0204F820 35fcffeb
    add      sp, sp, #4               @ 0204F824 04d08de2
    mov      r0, #7                   @ 0204F828 0700a0e3
    pop      {r3, r4, pc}             @ 0204F82C 1880bde8
loc_0204F830:
    mov      r0, #3                   @ 0204F830 0300a0e3
    add      sp, sp, #4               @ 0204F834 04d08de2
    pop      {r3, r4, pc}             @ 0204F838 1880bde8
    .word    0x0000FFFF          @ 0204F83C
    .word    0x0204FB90          @ 0204F840 | func pointer -> timer_0204FB90

@ ======================================================================
@ timer_0204F844  [arm]  addr=0x0204F844 size=0x6C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_02013178, timer_0204E8FC
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204F844:
    .arm
    push     {r4, lr}                 @ 0204F844 10402de9
    bl       thunk_0204E678           @ 0204F848 8afbffeb
    mov      r4, r0                   @ 0204F84C 0040a0e1
    ldr      r0, [pc, #0x54]          @ 0204F850 54009fe5 | func pointer
    bl       sub_02013178             @ 0204F854 470effeb
    cmp      r0, #2                   @ 0204F858 020050e3
    beq      loc_0204F874             @ 0204F85C 0400000a
    cmp      r0, #3                   @ 0204F860 030050e3
    beq      loc_0204F894             @ 0204F864 0a00000a
    cmp      r0, #8                   @ 0204F868 080050e3
    beq      loc_0204F88C             @ 0204F86C 0600000a
    b        loc_0204F894             @ 0204F870 070000ea
loc_0204F874:
    mov      r0, #0xa                 @ 0204F874 0a00a0e3
    bl       timer_0204E8FC           @ 0204F878 1ffcffeb
    add      r0, r4, #0x1200          @ 0204F87C 120c84e2
    mov      r1, #6                   @ 0204F880 0610a0e3
    strh     r1, [r0, #0xda]          @ 0204F884 ba1dc0e1
    b        loc_0204F8A4             @ 0204F888 050000ea
loc_0204F88C:
    mov      r0, #4                   @ 0204F88C 0400a0e3
    pop      {r4, pc}                 @ 0204F890 1080bde8
loc_0204F894:
    mov      r0, #0xb                 @ 0204F894 0b00a0e3
    bl       timer_0204E8FC           @ 0204F898 17fcffeb
    mov      r0, #7                   @ 0204F89C 0700a0e3
    pop      {r4, pc}                 @ 0204F8A0 1080bde8
loc_0204F8A4:
    mov      r0, #3                   @ 0204F8A4 0300a0e3
    pop      {r4, pc}                 @ 0204F8A8 1080bde8
    .word    0x02050518          @ 0204F8AC | func pointer -> timer_02050518

@ ======================================================================
@ sub_0204F8B0  [arm]  addr=0x0204F8B0 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_02011C30, cache_mpu_0200611C, sub_02011520, timer_0204E8FC, sub_020124C4, sub_0201254C, sub_0201260C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0204F8B0:
    .arm
    push     {r3, r4, r5, lr}         @ 0204F8B0 38402de9
    bl       thunk_0204E678           @ 0204F8B4 6ffbffeb
    mov      r5, r0                   @ 0204F8B8 0050a0e1
    bl       sub_02011C30             @ 0204F8BC db08ffeb
    mov      r4, r0                   @ 0204F8C0 0040a0e1
    mov      r1, #2                   @ 0204F8C4 0210a0e3
    bl       cache_mpu_0200611C       @ 0204F8C8 13dafeeb
    ldrh     r0, [r4]                 @ 0204F8CC b000d4e1
    cmp      r0, #0                   @ 0204F8D0 000050e3
    beq      loc_0204F8EC             @ 0204F8D4 0400000a
    cmp      r0, #1                   @ 0204F8D8 010050e3
    beq      loc_0204F910             @ 0204F8DC 0b00000a
    cmp      r0, #2                   @ 0204F8E0 020050e3
    beq      loc_0204F91C             @ 0204F8E4 0c00000a
    b        loc_0204F928             @ 0204F8E8 0e0000ea
loc_0204F8EC:
    bl       sub_02011520             @ 0204F8EC 0b07ffeb
    cmp      r0, #0                   @ 0204F8F0 000050e3
    bne      loc_0204F93C             @ 0204F8F4 1000001a
    mov      r0, #1                   @ 0204F8F8 0100a0e3
    bl       timer_0204E8FC           @ 0204F8FC fefbffeb
    add      r1, r5, #0x1200          @ 0204F900 121c85e2
    mov      r0, #0                   @ 0204F904 0000a0e3
    strh     r0, [r1, #0xda]          @ 0204F908 ba0dc1e1
    pop      {r3, r4, r5, pc}         @ 0204F90C 3880bde8
loc_0204F910:
    ldr      r0, [pc, #0x78]          @ 0204F910 78009fe5 | func pointer
    bl       sub_020124C4             @ 0204F914 ea0affeb
    b        loc_0204F93C             @ 0204F918 070000ea
loc_0204F91C:
    ldr      r0, [pc, #0x6c]          @ 0204F91C 6c009fe5 | func pointer
    bl       sub_0201254C             @ 0204F920 090bffeb
    b        loc_0204F93C             @ 0204F924 040000ea
loc_0204F928:
    ldr      r0, [pc, #0x64]          @ 0204F928 64009fe5 | func pointer
    add      r1, r5, #0x1000          @ 0204F92C 011a85e2
    mov      r2, #1                   @ 0204F930 0120a0e3
    strb     r2, [r1, #0x2dd]         @ 0204F934 dd22c1e5
    bl       sub_0201260C             @ 0204F938 330bffeb
loc_0204F93C:
    cmp      r0, #2                   @ 0204F93C 020050e3
    beq      loc_0204F958             @ 0204F940 0400000a
    cmp      r0, #3                   @ 0204F944 030050e3
    beq      loc_0204F978             @ 0204F948 0a00000a
    cmp      r0, #8                   @ 0204F94C 080050e3
    beq      loc_0204F970             @ 0204F950 0600000a
    b        loc_0204F978             @ 0204F954 070000ea
loc_0204F958:
    mov      r0, #0xd                 @ 0204F958 0d00a0e3
    bl       timer_0204E8FC           @ 0204F95C e6fbffeb
    add      r0, r5, #0x1200          @ 0204F960 120c85e2
    mov      r1, #9                   @ 0204F964 0910a0e3
    strh     r1, [r0, #0xda]          @ 0204F968 ba1dc0e1
    b        loc_0204F988             @ 0204F96C 050000ea
loc_0204F970:
    mov      r0, #4                   @ 0204F970 0400a0e3
    pop      {r3, r4, r5, pc}         @ 0204F974 3880bde8
loc_0204F978:
    mov      r0, #0xb                 @ 0204F978 0b00a0e3
    bl       timer_0204E8FC           @ 0204F97C defbffeb
    mov      r0, #7                   @ 0204F980 0700a0e3
    pop      {r3, r4, r5, pc}         @ 0204F984 3880bde8
loc_0204F988:
    mov      r0, #3                   @ 0204F988 0300a0e3
    pop      {r3, r4, r5, pc}         @ 0204F98C 3880bde8
    .word    0x0204FB90          @ 0204F990 | func pointer -> timer_0204FB90
    .word    0x0205062C          @ 0204F994 | func pointer -> timer_0205062C

@ ======================================================================
@ sub_0204F998  [arm]  addr=0x0204F998 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204F0D4, sub_020130A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204F998:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0204F998 f0412de9
    mov      r5, r3                   @ 0204F99C 0350a0e1
    mov      r8, r0                   @ 0204F9A0 0080a0e1
    mov      r7, r1                   @ 0204F9A4 0170a0e1
    mov      r6, r2                   @ 0204F9A8 0260a0e1
    bl       thunk_0204F0D4           @ 0204F9AC c8fdffeb
    mov      r4, r0                   @ 0204F9B0 0040a0e1
    cmp      r5, #0                   @ 0204F9B4 000055e3
    bne      loc_0204F9D0             @ 0204F9B8 0400001a
    ldr      r0, [pc, #0x84]          @ 0204F9BC 84009fe5 | func pointer
    mov      r1, r8                   @ 0204F9C0 0810a0e1
    mov      r2, r7                   @ 0204F9C4 0720a0e1
    mov      r3, r6                   @ 0204F9C8 0630a0e1
    b        loc_0204F9E4             @ 0204F9CC 040000ea
loc_0204F9D0:
    ldr      r0, [pc, #0x74]          @ 0204F9D0 74009fe5 | func pointer
    mov      r1, r8                   @ 0204F9D4 0810a0e1
    mov      r2, r7                   @ 0204F9D8 0720a0e1
    mov      r3, r6                   @ 0204F9DC 0630a0e1
    str      r5, [r4, #0x2c]          @ 0204F9E0 2c5084e5
loc_0204F9E4:
    bl       sub_020130A8             @ 0204F9E4 af0dffeb
    cmp      r0, #8                   @ 0204F9E8 080050e3
    addls    pc, pc, r0, lsl #2       @ 0204F9EC 00f18f90
    b        loc_0204FA18             @ 0204F9F0 080000ea
    .word    0xEA000007          @ 0204F9F4
    .word    0xEA000006          @ 0204F9F8
    .word    0xEA000007          @ 0204F9FC
    .word    0xEA000004          @ 0204FA00
    .word    0xEA000003          @ 0204FA04
    .word    0xEA000002          @ 0204FA08
    .word    0xEA000001          @ 0204FA0C
    .word    0xEA000000          @ 0204FA10
    .word    0xEAFFFFFF          @ 0204FA14
loc_0204FA18:
    mvn      r0, #4                   @ 0204FA18 0400e0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204FA1C f081bde8
    .word    0xE3550000          @ 0204FA20
    .word    0x1A000005          @ 0204FA24
    .word    0xE2840004          @ 0204FA28
    .word    0xEBFED71E          @ 0204FA2C
    .word    0xE1D402B4          @ 0204FA30
    .word    0xE3500000          @ 0204FA34
    .word    0x13E00004          @ 0204FA38
    .word    0x18BD81F0          @ 0204FA3C
    .word    0xE1A00006          @ 0204FA40
    .word    0xE8BD81F0          @ 0204FA44
    .word    0x02050A4C          @ 0204FA48 | func pointer -> timer_02050A4C
    .word    0x02050A8C          @ 0204FA4C | func pointer -> timer_02050A8C

@ ======================================================================
@ sub_0204FA50  [arm]  addr=0x0204FA50 size=0x78  category=unknown
@   - Contains a loop
@   - Calls: sub_020120A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204FA50:
    .arm
    push     {r3, lr}                 @ 0204FA50 08402de9
    bl       sub_020120A0             @ 0204FA54 9109ffeb
    cmp      r0, #0                   @ 0204FA58 000050e3
    mov      r3, #0x8000              @ 0204FA5C 0239a0e3
    mov      r2, #1                   @ 0204FA60 0120a0e3
    moveq    r0, #0                   @ 0204FA64 0000a003
    popeq    {r3, pc}                 @ 0204FA68 0880bd08
    tst      r0, #0x8000              @ 0204FA6C 020910e3
    bne      loc_0204FA8C             @ 0204FA70 0500001a
loc_0204FA74:
    asr      r1, r3, #1               @ 0204FA74 c310a0e1
    orr      r1, r1, #0x8000          @ 0204FA78 021981e3
    lsl      r1, r1, #0x10            @ 0204FA7C 0118a0e1
    lsr      r3, r1, #0x10            @ 0204FA80 2138a0e1
    tst      r3, r0                   @ 0204FA84 000013e1
    beq      loc_0204FA74             @ 0204FA88 f9ffff0a
loc_0204FA8C:
    tst      r0, #1                   @ 0204FA8C 010010e3
    bne      loc_0204FAAC             @ 0204FA90 0500001a
loc_0204FA94:
    lsl      r1, r2, #1               @ 0204FA94 8210a0e1
    orr      r1, r1, #1               @ 0204FA98 011081e3
    lsl      r1, r1, #0x10            @ 0204FA9C 0118a0e1
    lsr      r2, r1, #0x10            @ 0204FAA0 2128a0e1
    tst      r2, r0                   @ 0204FAA4 000012e1
    beq      loc_0204FA94             @ 0204FAA8 f9ffff0a
loc_0204FAAC:
    lsl      r0, r3, #0x11            @ 0204FAAC 8308a0e1
    lsr      r1, r2, #1               @ 0204FAB0 a210a0e1
    orr      r0, r1, r0, lsr #16      @ 0204FAB4 200881e1
    mvn      r0, r0                   @ 0204FAB8 0000e0e1
    lsl      r0, r0, #0x10            @ 0204FABC 0008a0e1
    lsr      r0, r0, #0x10            @ 0204FAC0 2008a0e1
    pop      {r3, pc}                 @ 0204FAC4 0880bde8

