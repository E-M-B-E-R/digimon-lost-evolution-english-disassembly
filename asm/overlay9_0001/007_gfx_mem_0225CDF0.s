@ FILE 007_gfx_mem_0225CDF0.s  addr=0x0225CDF0-0x0225F772  category=gfx_mem
@ Mostly: Direct access to palette RAM, VRAM or OAM. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ gfx_mem_0225CDF0  [arm]  addr=0x0225CDF0 size=0x8C  category=gfx_mem
@   - Accesses hardware: OAM; Palette RAM; VRAM
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
gfx_mem_0225CDF0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225CDF0 f8402de9
    ldr      r0, [pc, #0x7c]          @ 0225CDF4 7c009fe5
    bl       vram_02003FB0            @ 0225CDF8 6c9cf6eb
    mov      r7, #0                   @ 0225CDFC 0070a0e3
    mov      r4, #0x6800000           @ 0225CE00 1a45a0e3 | HW: VRAM
    mov      r0, r7                   @ 0225CE04 0700a0e1
    mov      r1, r4                   @ 0225CE08 0410a0e1 | HW: VRAM
    mov      r2, #0x40000             @ 0225CE0C 0127a0e3
    bl       sub_02007EF0             @ 0225CE10 36acf6eb
    mov      r0, r7                   @ 0225CE14 0700a0e1
    add      r1, r4, #0x80000         @ 0225CE18 021784e2 | HW: VRAM
    mov      r2, #0x24000             @ 0225CE1C 0929a0e3
    bl       sub_02007EF0             @ 0225CE20 32acf6eb
    bl       thunk_020044BC           @ 0225CE24 a49df6eb
    mov      r6, #0x200               @ 0225CE28 026ca0e3
    mov      r0, r6                   @ 0225CE2C 0600a0e1
    mov      r1, #0x7000000           @ 0225CE30 0714a0e3 | HW: OAM
    mov      r5, #0x400               @ 0225CE34 015ba0e3
    mov      r2, r5                   @ 0225CE38 0520a0e1
    bl       sub_02007EF0             @ 0225CE3C 2bacf6eb
    mov      r0, r7                   @ 0225CE40 0700a0e1
    mov      r4, #0x5000000           @ 0225CE44 0544a0e3 | HW: Palette RAM
    mov      r1, r4                   @ 0225CE48 0410a0e1 | HW: Palette RAM
    mov      r2, r5                   @ 0225CE4C 0520a0e1
    bl       sub_02007EF0             @ 0225CE50 26acf6eb
    mov      r0, r6                   @ 0225CE54 0600a0e1
    sub      r1, r5, #0xf9000000      @ 0225CE58 f91445e2
    mov      r2, r5                   @ 0225CE5C 0520a0e1
    bl       sub_02007EF0             @ 0225CE60 22acf6eb
    mov      r0, r7                   @ 0225CE64 0700a0e1
    add      r1, r4, #0x400           @ 0225CE68 011b84e2 | HW: Palette RAM
    mov      r2, r5                   @ 0225CE6C 0520a0e1
    bl       sub_02007EF0             @ 0225CE70 1eacf6eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0225CE74 f880bde8
    .word    0x000001F3          @ 0225CE78

@ ======================================================================
@ sub_0225CE7C  [arm]  addr=0x0225CE7C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CE7C:
    .arm
    push     {r3, lr}                 @ 0225CE7C 08402de9
    add      r0, sp, #0               @ 0225CE80 00008de2
    bl       irq_0200EC30             @ 0225CE84 69c7f6eb
    cmp      r0, #0                   @ 0225CE88 000050e3
    popne    {r3, pc}                 @ 0225CE8C 0880bd18
    ldr      r0, [sp]                 @ 0225CE90 00009de5
    cmp      r0, #0xf                 @ 0225CE94 0f0050e3
    popeq    {r3, pc}                 @ 0225CE98 0880bd08
    mov      r0, #0xf                 @ 0225CE9C 0f00a0e3
    bl       #0x200ec14               @ 0225CEA0 5bc7f6eb
    pop      {r3, pc}                 @ 0225CEA4 0880bde8

@ ======================================================================
@ thunk_0225CEA8  [arm]  addr=0x0225CEA8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225CEA8:
    .arm
    ldr      ip, [pc, #4]             @ 0225CEA8 04c09fe5 | ptr 0x0200EC14
    mov      r0, #1                   @ 0225CEAC 0100a0e3
    bx       ip                       @ 0225CEB0 1cff2fe1
    .word    0x0200EC14          @ 0225CEB4

@ ======================================================================
@ sub_0225CEB8  [arm]  addr=0x0225CEB8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CEB8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225CEB8 f84f2de9
    mov      r0, #0x80                @ 0225CEBC 8000a0e3
    mov      r1, #4                   @ 0225CEC0 0410a0e3
    bl       sub_0225BE48             @ 0225CEC4 dffbffeb
    ldr      r4, [pc, #0xe4]          @ 0225CEC8 e4409fe5
    mov      sb, #0                   @ 0225CECC 0090a0e3
    ldr      r8, [pc, #0xe0]          @ 0225CED0 e0809fe5 | ptr 0x022604A0
    str      r0, [r4]                 @ 0225CED4 000084e5
    mov      r7, sb                   @ 0225CED8 0970a0e1
    mov      r6, #0xff                @ 0225CEDC ff60a0e3
    mov      r5, #1                   @ 0225CEE0 0150a0e3
    mov      fp, #0x14                @ 0225CEE4 14b0a0e3

@ ======================================================================
@ sub_0225CEE8  [arm]  addr=0x0225CEE8 size=0xD4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225BE48, sub_0225AE44, sub_0225AE10, sub_0225C778, thunk_0225C838, thunk_0225C828, sub_0225CEE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CEE8:
    .arm
    ldrb     sl, [r8, sb]             @ 0225CEE8 09a0d8e7
    ldr      r2, [r4]                 @ 0225CEEC 002094e5
    mov      r1, #4                   @ 0225CEF0 0410a0e3
    mul      r0, sl, fp               @ 0225CEF4 9a0b00e0
    add      r2, r2, sb, lsl #6       @ 0225CEF8 092382e0
    str      sl, [r2, #0x34]          @ 0225CEFC 34a082e5
    bl       sub_0225BE48             @ 0225CF00 d0fbffeb
    ldr      r1, [r4]                 @ 0225CF04 001094e5
    mov      r2, #0x14                @ 0225CF08 1420a0e3
    add      r1, r1, sb, lsl #6       @ 0225CF0C 091381e0
    str      r0, [r1, #0x3c]          @ 0225CF10 3c0081e5
    ldr      r1, [r4]                 @ 0225CF14 001094e5
    mov      r0, sl                   @ 0225CF18 0a00a0e1
    add      r1, r1, sb, lsl #6       @ 0225CF1C 091381e0
    ldr      r1, [r1, #0x3c]          @ 0225CF20 3c1091e5
    bl       sub_0225AE44             @ 0225CF24 c6f7ffeb
    ldr      r1, [r4]                 @ 0225CF28 001094e5
    str      r0, [r1, sb, lsl #6]     @ 0225CF2C 090381e7
    mov      r0, sl                   @ 0225CF30 0a00a0e1
    bl       sub_0225AE10             @ 0225CF34 b5f7ffeb
    ldr      r1, [r4]                 @ 0225CF38 001094e5
    add      r1, r1, sb, lsl #6       @ 0225CF3C 091381e0
    str      r0, [r1, #4]             @ 0225CF40 040081e5
    bl       sub_0225C778             @ 0225CF44 0bfeffeb
    ldr      r1, [r4]                 @ 0225CF48 001094e5
    add      r1, r1, sb, lsl #6       @ 0225CF4C 091381e0
    str      r0, [r1, #8]             @ 0225CF50 080081e5
    ldr      r0, [r4]                 @ 0225CF54 000094e5
    add      r0, r0, sb, lsl #6       @ 0225CF58 090380e0
    strb     r7, [r0, #0x1c]          @ 0225CF5C 1c70c0e5
    ldr      r0, [r4]                 @ 0225CF60 000094e5
    add      r0, r0, sb, lsl #6       @ 0225CF64 090380e0
    strb     r6, [r0, #0x30]          @ 0225CF68 3060c0e5
    ldr      r0, [r4]                 @ 0225CF6C 000094e5
    add      r1, r0, sb, lsl #6       @ 0225CF70 091380e0
    ldr      r0, [r1, #8]             @ 0225CF74 080091e5
    add      r1, r1, #0xc             @ 0225CF78 0c1081e2
    bl       thunk_0225C838           @ 0225CF7C 2dfeffeb
    ldr      r1, [r4]                 @ 0225CF80 001094e5
    add      r0, r1, sb, lsl #6       @ 0225CF84 090381e0
    add      r1, r1, sb, lsl #6       @ 0225CF88 091381e0
    ldr      r0, [r0, #8]             @ 0225CF8C 080090e5
    add      r1, r1, #0x20            @ 0225CF90 201081e2
    bl       thunk_0225C828           @ 0225CF94 23feffeb
    ldr      r0, [r4]                 @ 0225CF98 000094e5
    add      r0, r0, sb, lsl #6       @ 0225CF9C 090380e0
    add      sb, sb, #1               @ 0225CFA0 019089e2
    strb     r5, [r0, #0x38]          @ 0225CFA4 3850c0e5
    cmp      sb, #2                   @ 0225CFA8 020059e3
    blt      sub_0225CEE8             @ 0225CFAC cdffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225CFB0 f88fbde8
    .word    0x022640E4          @ 0225CFB4
    .word    0x022604A0          @ 0225CFB8

@ ======================================================================
@ sub_0225CFBC  [arm]  addr=0x0225CFBC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CFBC:
    .arm
    push     {r3, r4, r5, lr}         @ 0225CFBC 38402de9
    ldr      r4, [pc, #0x34]          @ 0225CFC0 34409fe5
    mov      r5, #0                   @ 0225CFC4 0050a0e3

@ ======================================================================
@ sub_0225CFC8  [arm]  addr=0x0225CFC8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C7A4, sub_0225AE84, sub_0225CFC8, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225CFC8:
    .arm
    ldr      r0, [r4]                 @ 0225CFC8 000094e5
    add      r0, r0, r5, lsl #6       @ 0225CFCC 050380e0
    ldr      r0, [r0, #8]             @ 0225CFD0 080090e5
    bl       sub_0225C7A4             @ 0225CFD4 f2fdffeb
    ldr      r0, [r4]                 @ 0225CFD8 000094e5
    ldr      r0, [r0, r5, lsl #6]     @ 0225CFDC 050390e7
    bl       sub_0225AE84             @ 0225CFE0 a7f7ffeb
    add      r5, r5, #1               @ 0225CFE4 015085e2
    cmp      r5, #2                   @ 0225CFE8 020055e3
    blt      sub_0225CFC8             @ 0225CFEC f5ffffba
    ldr      r0, [pc, #8]             @ 0225CFF0 08009fe5
    bl       sub_0225BE6C             @ 0225CFF4 9cfbffeb
    pop      {r3, r4, r5, pc}         @ 0225CFF8 3880bde8
    .word    0x022640E4          @ 0225CFFC
    .word    0x022640E4          @ 0225D000

@ ======================================================================
@ memcpy_0225D004  [arm]  addr=0x0225D004 size=0x74  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
memcpy_0225D004:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225D004 f8402de9
    ldr      r5, [pc, #0xa0]          @ 0225D008 a0509fe5
    mov      r6, r0                   @ 0225D00C 0060a0e1
    ldr      r0, [r5]                 @ 0225D010 000095e5
    add      r2, r0, r6, lsl #6       @ 0225D014 062380e0
    ldrb     r1, [r2, #0x38]          @ 0225D018 3810d2e5
    cmp      r1, #0                   @ 0225D01C 000051e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0225D020 f880bd08
    ldr      r4, [r2, #0x10]          @ 0225D024 104092e5
    add      r1, r2, #0x20            @ 0225D028 201082e2
    cmp      r4, r1                   @ 0225D02C 010054e1
    beq      loc_0225D05C             @ 0225D030 0900000a
loc_0225D034:
    ldr      r1, [r4, #0xc]           @ 0225D034 0c1094e5
    ldr      r2, [r4, #8]             @ 0225D038 082094e5
    mov      r0, r4                   @ 0225D03C 0400a0e1
    blx      r2                       @ 0225D040 32ff2fe1
    ldr      r0, [r5]                 @ 0225D044 000095e5
    ldr      r4, [r4, #4]             @ 0225D048 044094e5
    add      r1, r0, r6, lsl #6       @ 0225D04C 061380e0
    add      r1, r1, #0x20            @ 0225D050 201081e2
    cmp      r4, r1                   @ 0225D054 010054e1
    bne      loc_0225D034             @ 0225D058 f5ffff1a
loc_0225D05C:
    add      r1, r0, r6, lsl #6       @ 0225D05C 061380e0
    ldr      r1, [r1, #0x34]          @ 0225D060 341091e5
    lsl      r4, r6, #6               @ 0225D064 0643a0e1
    mov      r5, #0                   @ 0225D068 0050a0e3
    cmp      r1, #0                   @ 0225D06C 000051e3
    pople    {r3, r4, r5, r6, r7, pc} @ 0225D070 f880bdd8
    ldr      r7, [pc, #0x34]          @ 0225D074 34709fe5

@ ======================================================================
@ sub_0225D078  [arm]  addr=0x0225D078 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AEF8, sub_0225D184, sub_0225D078
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D078:
    .arm
    add      r0, r4, r0               @ 0225D078 000084e0
    ldr      r0, [r0, #4]             @ 0225D07C 040090e5
    bl       sub_0225AEF8             @ 0225D080 9cf7ffeb
    movs     r1, r0                   @ 0225D084 0010b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 0225D088 f880bd08
    mov      r0, r6                   @ 0225D08C 0600a0e1
    bl       sub_0225D184             @ 0225D090 3b0000eb
    ldr      r0, [r7]                 @ 0225D094 000097e5
    add      r5, r5, #1               @ 0225D098 015085e2
    add      r1, r4, r0               @ 0225D09C 001084e0
    ldr      r1, [r1, #0x34]          @ 0225D0A0 341091e5
    cmp      r5, r1                   @ 0225D0A4 010055e1
    blt      sub_0225D078             @ 0225D0A8 f2ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0225D0AC f880bde8
    .word    0x022640E4          @ 0225D0B0

@ ======================================================================
@ sub_0225D0B4  [arm]  addr=0x0225D0B4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D0C8
@   - Called from 29 known site(s)
@ ======================================================================
sub_0225D0B4:
    .arm
    push     {r3, lr}                 @ 0225D0B4 08402de9
    mov      ip, #0                   @ 0225D0B8 00c0a0e3
    str      ip, [sp]                 @ 0225D0BC 00c08de5
    bl       sub_0225D0C8             @ 0225D0C0 000000eb
    pop      {r3, pc}                 @ 0225D0C4 0880bde8

@ ======================================================================
@ sub_0225D0C8  [arm]  addr=0x0225D0C8 size=0x88  category=unknown
@   - Contains a loop
@   - Calls: sub_0225AEF8, sub_0225C7F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D0C8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0225D0C8 f8432de9
    ldr      r7, [pc, #0x78]          @ 0225D0CC 78709fe5
    mov      r6, r0                   @ 0225D0D0 0060a0e1
    ldr      r0, [r7]                 @ 0225D0D4 000097e5
    mov      sb, r1                   @ 0225D0D8 0190a0e1
    ldr      r0, [r0, r6, lsl #6]     @ 0225D0DC 060390e7
    mov      r8, r2                   @ 0225D0E0 0280a0e1
    mov      r5, r3                   @ 0225D0E4 0350a0e1
    bl       sub_0225AEF8             @ 0225D0E8 82f7ffeb
    mov      r4, r0                   @ 0225D0EC 0040a0e1
    str      sb, [r4, #8]             @ 0225D0F0 089084e5
    str      r8, [r4, #0xc]           @ 0225D0F4 0c8084e5
    ldrb     r1, [sp, #0x20]          @ 0225D0F8 2010dde5
    strb     r5, [r4, #0x10]          @ 0225D0FC 1050c4e5
    mov      r0, #1                   @ 0225D100 0100a0e3
    strb     r1, [r4, #0x11]          @ 0225D104 1110c4e5
    bl       irq_02004AB0             @ 0225D108 689ef6eb
    ldr      r1, [r7]                 @ 0225D10C 001097e5
    mov      r7, r0                   @ 0225D110 0070a0e1
    add      r0, r1, r6, lsl #6       @ 0225D114 060381e0
    ldr      r0, [r0, #0x10]          @ 0225D118 100090e5
loc_0225D11C:
    ldrb     r1, [r0, #0x10]          @ 0225D11C 1010d0e5
    cmp      r5, r1                   @ 0225D120 010055e1
    bhs      loc_0225D134             @ 0225D124 0200002a
    mov      r1, r4                   @ 0225D128 0410a0e1
    bl       sub_0225C7F8             @ 0225D12C b1fdffeb
    b        loc_0225D13C             @ 0225D130 010000ea
loc_0225D134:
    ldr      r0, [r0, #4]             @ 0225D134 040090e5
    b        loc_0225D11C             @ 0225D138 f7ffffea
loc_0225D13C:
    mov      r0, r7                   @ 0225D13C 0700a0e1
    bl       irq_02004A80             @ 0225D140 4e9ef6eb
    mov      r0, r4                   @ 0225D144 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225D148 f883bde8
    .word    0x022640E4          @ 0225D14C

@ ======================================================================
@ thunk_0225D150  [arm]  addr=0x0225D150 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 38 known site(s)
@ ======================================================================
thunk_0225D150:
    .arm
    str      r1, [r0, #8]             @ 0225D150 081080e5
    bx       lr                       @ 0225D154 1eff2fe1

@ ======================================================================
@ sub_0225D158  [arm]  addr=0x0225D158 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 26 known site(s)
@ ======================================================================
sub_0225D158:
    .arm
    ldr      r2, [pc, #0x10]          @ 0225D158 10209fe5
    ldr      ip, [pc, #0x10]          @ 0225D15C 10c09fe5 | func pointer
    ldr      r2, [r2]                 @ 0225D160 002092e5
    add      r0, r2, r0, lsl #6       @ 0225D164 000382e0
    ldr      r0, [r0, #4]             @ 0225D168 040090e5
    bx       ip                       @ 0225D16C 1cff2fe1
    .word    0x022640E4          @ 0225D170
    .word    0x0225AEA0          @ 0225D174 | func pointer -> sub_0225AEA0

@ ======================================================================
@ thunk_0225D178  [arm]  addr=0x0225D178 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 10 known site(s)
@ ======================================================================
thunk_0225D178:
    .arm
    ldr      ip, [pc]                 @ 0225D178 00c09fe5 | func pointer
    bx       ip                       @ 0225D17C 1cff2fe1
    .word    0x0225D184          @ 0225D180 | func pointer -> sub_0225D184

@ ======================================================================
@ sub_0225D184  [arm]  addr=0x0225D184 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE6C, sub_0225C7C0, sub_0225AEA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D184:
    .arm
    push     {r3, r4, r5, lr}         @ 0225D184 38402de9
    mov      r4, r1                   @ 0225D188 0140a0e1
    ldrb     r1, [r4, #0x11]          @ 0225D18C 1110d4e5
    mov      r5, r0                   @ 0225D190 0050a0e1
    cmp      r1, #0                   @ 0225D194 000051e3
    beq      loc_0225D1A4             @ 0225D198 0100000a
    add      r0, r4, #0xc             @ 0225D19C 0c0084e2
    bl       sub_0225BE6C             @ 0225D1A0 31fbffeb
loc_0225D1A4:
    mov      r0, r4                   @ 0225D1A4 0400a0e1
    bl       sub_0225C7C0             @ 0225D1A8 84fdffeb
    ldr      r0, [pc, #0x10]          @ 0225D1AC 10009fe5
    mov      r1, r4                   @ 0225D1B0 0410a0e1
    ldr      r0, [r0]                 @ 0225D1B4 000090e5
    ldr      r0, [r0, r5, lsl #6]     @ 0225D1B8 050390e7
    bl       sub_0225AEA0             @ 0225D1BC 37f7ffeb
    pop      {r3, r4, r5, pc}         @ 0225D1C0 3880bde8
    .word    0x022640E4          @ 0225D1C4

@ ======================================================================
@ sub_0225D1C8  [arm]  addr=0x0225D1C8 size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D1C8:
    .arm
    ldr      r2, [pc, #0xc]           @ 0225D1C8 0c209fe5
    ldr      r2, [r2]                 @ 0225D1CC 002092e5
    add      r0, r2, r0, lsl #6       @ 0225D1D0 000382e0
    strb     r1, [r0, #0x38]          @ 0225D1D4 3810c0e5
    bx       lr                       @ 0225D1D8 1eff2fe1
    .word    0x022640E4          @ 0225D1DC
    .word    0xFFFFFFFF          @ 0225D1E0
    .word    0x02010006          @ 0225D1E4
    .word    0x00050403          @ 0225D1E8
    .word    0x01000000          @ 0225D1EC
    .word    0x02000000          @ 0225D1F0
    .word    0x04000000          @ 0225D1F4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x08000000          @ 0225D1F8
    .word    0x10000000          @ 0225D1FC
    .word    0x20000000          @ 0225D200
    .thumb
loc_0225D204:
    movs     r0, r0                   @ 0225D204 0000
    ands     r0, r0                   @ 0225D206 0040
    movs     r0, r0                   @ 0225D208 0000
    strh     r0, [r0]                 @ 0225D20A 0080
    movs     r0, r0                   @ 0225D20C 0000
    subs     r0, r0, r4               @ 0225D20E 001b
    movs     r0, r0                   @ 0225D210 0000
    adds     r6, #0                   @ 0225D212 0036
    str      r4, [r6, r7]             @ 0225D214 f451
    adr      r7, #0x140               @ 0225D216 50a7
    ldrb     r1, [r0, #0x19]          @ 0225D218 417e
    str      r3, [r2, #0x54]          @ 0225D21A 5365
    subs     r7, r2, r0               @ 0225D21C 171a
    adr      r4, #0x30c               @ 0225D21E c3a4
    subs     r2, #0x27                @ 0225D220 273a
    ldrsh    r6, [r2, r2]             @ 0225D222 965e
    subs     r3, #0xab                @ 0225D224 ab3b
    ldr      r3, [r1, #0x3c]          @ 0225D226 cb6b
    subs     r5, r3, #6               @ 0225D228 9d1f
    cmp      sb, lr                   @ 0225D22A f145
    add      r4, sp, #0x3e8           @ 0225D22C faac
    ldr      r3, [r5, r2]             @ 0225D22E ab58
    ldr      r3, [pc, #0x38c]         @ 0225D230 e34b
    lsls     r3, r2, #0xe             @ 0225D232 9303
    movs     r0, #0x30                @ 0225D234 3020
    .hword   0xFA55              @ 0225D236
    .word    0x6DF6AD76          @ 0225D238
    .word    0x769188CC          @ 0225D23C
    .word    0x4C25F502          @ 0225D240
    .word    0xD7FC4FE5          @ 0225D244
    .word    0xCBD7C52A          @ 0225D248
    .word    0x44802635          @ 0225D24C

@ ======================================================================
@ sub_0225D250  [thumb]  addr=0x0225D250 size=0x316  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225D250:
    .thumb
    push     {r1, r5, r6, lr}         @ 0225D250 62b5
    adr      r3, #0x23c               @ 0225D252 8fa3
    udf      #0xb1                    @ 0225D254 b1de
    ldrh     r1, [r1, r1]             @ 0225D256 495a
    movs     r5, #0xba                @ 0225D258 ba25
    subs     r7, r4, r5               @ 0225D25A 671b
    cmp      sl, sp                   @ 0225D25C ea45
    lsrs     r0, r3, #0x1a            @ 0225D25E 980e
    ldrb     r6, [r7, r7]             @ 0225D260 fe5d
    stm      r0!, {r0, r5, r6, r7}    @ 0225D262 e1c0
    stm      r3!, {r0, r1, r2, r3, r5} @ 0225D264 2fc3
    strb     r2, [r0, #0x14]          @ 0225D266 0275
    strh     r4, [r1, #0xa]           @ 0225D268 4c81
    beq.w    #0x22efcfa               @ 0225D26A 12f0468d
    str      r7, [sp, #0x28c]         @ 0225D26E a397
    ldr      r3, [r2, #0x3c]          @ 0225D270 d36b
    vst4.8   {d16[4], d17[4], d18[4], d19[4]}, [r6] @ 0225D272 c6f98f03
    ldrsh    r7, [r4, r7]             @ 0225D276 e75f
    asrs     r2, r2, #0x16            @ 0225D278 9215
    ldr      r4, [sp, #0x254]         @ 0225D27A 959c
    iteet    vs                       @ 0225D27C 6dbf
    ldrb     r3, [r5, #0xb]           @ 0225D27E eb7a
    str      r5, [sp, #0x148]         @ 0225D280 5295
    ldr      r2, [r3, r7]             @ 0225D282 da59
    bmi      loc_0225D204             @ 0225D284 bed4
    strh     r5, [r5, #0x18]          @ 0225D286 2d83
    ldr      r4, [r6, r1]             @ 0225D288 7458
    movs     r1, #0xd3                @ 0225D28A d321
    ldr      r1, [pc, #0x380]         @ 0225D28C e049
    ldr      r1, [r5, #0x10]          @ 0225D28E 2969
    ldrh     r1, [r1, #0x36]          @ 0225D290 c98e
    ldm      r0!, {r2, r6}            @ 0225D292 44c8
    strb     r2, [r0, #0x17]          @ 0225D294 c275
    ldrh     r2, [r5, #0xa]           @ 0225D296 6a89
    eor      sb, lr, #0x3e0           @ 0225D298 8ef47879
    ldr      r1, [sp, #0x160]         @ 0225D29C 5899
    subs     r6, #0x6b                @ 0225D29E 6b3e
    movs     r7, #0xb9                @ 0225D2A0 b927
    strb     r5, [r3, #7]             @ 0225D2A2 dd71
    bkpt     #0xe1                    @ 0225D2A4 e1be
    .hword   0x4FB6              @ 0225D2A6
    .word    0xAD17F088          @ 0225D2A8
    .word    0xAC66C920          @ 0225D2AC
    .word    0x3AB47DCE          @ 0225D2B0
    .word    0x4A1863DF          @ 0225D2B4
    .word    0x3182E51A          @ 0225D2B8
    .word    0x33609751          @ 0225D2BC
    .word    0x7F456253          @ 0225D2C0
    .word    0x77E0B164          @ 0225D2C4
    .word    0xAE84BB6B          @ 0225D2C8
    .word    0xA01CFE81          @ 0225D2CC
    .word    0x2B94F908          @ 0225D2D0
    .word    0x68587048          @ 0225D2D4
    .word    0xFD198F45          @ 0225D2D8
    .word    0x6C8794DE          @ 0225D2DC
    .word    0xF8B7527B          @ 0225D2E0
    .word    0xD323AB73          @ 0225D2E4
    .word    0x02E2724B          @ 0225D2E8
    .word    0x8F57E31F          @ 0225D2EC
    .word    0xAB2A6655          @ 0225D2F0
    .word    0x2807B2EB          @ 0225D2F4
    .word    0xC2032FB5          @ 0225D2F8
    .word    0x7B9A86C5          @ 0225D2FC
    .word    0x08A5D337          @ 0225D300
    .word    0x87F23028          @ 0225D304
    .word    0xA5B223BF          @ 0225D308
    .word    0x6ABA0203          @ 0225D30C
    .word    0x825CED16          @ 0225D310
    .word    0x1C2B8ACF          @ 0225D314
    .word    0xB492A779          @ 0225D318
    .word    0xF2F0F307          @ 0225D31C
    .word    0xE2A14E69          @ 0225D320
    .word    0xF4CD65DA          @ 0225D324
    .word    0xBED50605          @ 0225D328
    .word    0x621FD134          @ 0225D32C
    .word    0xFE8AC4A6          @ 0225D330
    .word    0x539D342E          @ 0225D334
    .word    0x55A0A2F3          @ 0225D338
    .word    0xE132058A          @ 0225D33C
    .word    0xEB75A4F6          @ 0225D340
    .word    0xEC390B83          @ 0225D344
    .word    0xEFAA4060          @ 0225D348
    .word    0x9F065E71          @ 0225D34C
    .word    0x1051BD6E          @ 0225D350
    .word    0x8AF93E21          @ 0225D354
    .word    0x063D96DD          @ 0225D358 | HW: VRAM
    .word    0x05AEDD3E          @ 0225D35C
    .word    0xBD464DE6          @ 0225D360
    .word    0x8DB59154          @ 0225D364
    .word    0x5D0571C4          @ 0225D368
    .word    0xD46F0406          @ 0225D36C
    .word    0x15FF6050          @ 0225D370
    .word    0xFB241998          @ 0225D374
    .word    0xE997D6BD          @ 0225D378
    .word    0x43CC8940          @ 0225D37C
    .word    0x9E7767D9          @ 0225D380
    .word    0x42BDB0E8          @ 0225D384
    .word    0x8B880789          @ 0225D388
    .word    0x5B38E719          @ 0225D38C
    .word    0xEEDB79C8          @ 0225D390
    .word    0x0A47A17C          @ 0225D394
    .word    0x0FE97C42          @ 0225D398
    .word    0x1EC9F884          @ 0225D39C
    .word    0x00000000          @ 0225D3A0
    .word    0x86830980          @ 0225D3A4
    .word    0xED48322B          @ 0225D3A8
    .word    0x70AC1E11          @ 0225D3AC
    .word    0x724E6C5A          @ 0225D3B0
    .word    0xFFFBFD0E          @ 0225D3B4
    .word    0x38560F85          @ 0225D3B8
    .word    0xD51E3DAE          @ 0225D3BC
    .word    0x3927362D          @ 0225D3C0
    .word    0xD9640A0F          @ 0225D3C4
    .word    0xA621685C          @ 0225D3C8
    .word    0x54D19B5B          @ 0225D3CC
    .word    0x2E3A2436          @ 0225D3D0
    .word    0x67B10C0A          @ 0225D3D4
    .word    0xE70F9357          @ 0225D3D8
    .word    0x96D2B4EE          @ 0225D3DC
    .word    0x919E1B9B          @ 0225D3E0
    .word    0xC54F80C0          @ 0225D3E4
    .word    0x20A261DC          @ 0225D3E8
    .word    0x4B695A77          @ 0225D3EC
    .word    0x1A161C12          @ 0225D3F0
    .word    0xBA0AE293          @ 0225D3F4
    .word    0x2AE5C0A0          @ 0225D3F8
    .word    0xE0433C22          @ 0225D3FC
    .word    0x171D121B          @ 0225D400
    .word    0x0D0B0E09          @ 0225D404
    .word    0xC7ADF28B          @ 0225D408
    .word    0xA8B92DB6          @ 0225D40C
    .word    0xA9C8141E          @ 0225D410
    .word    0x198557F1          @ 0225D414
    .word    0x074CAF75          @ 0225D418
    .word    0xDDBBEE99          @ 0225D41C
    .word    0x60FDA37F          @ 0225D420
    .word    0x269FF701          @ 0225D424
    .word    0xF5BC5C72          @ 0225D428
    .word    0x3BC54466          @ 0225D42C
    .word    0x7E345BFB          @ 0225D430
    .word    0x29768B43          @ 0225D434
    .word    0xC6DCCB23          @ 0225D438
    .word    0xFC68B6ED          @ 0225D43C
    .word    0xF163B8E4          @ 0225D440
    .word    0xDCCAD731          @ 0225D444
    .word    0x85104263          @ 0225D448
    .word    0x22401397          @ 0225D44C
    .word    0x112084C6          @ 0225D450
    .word    0x247D854A          @ 0225D454
    .word    0x3DF8D2BB          @ 0225D458
    .word    0x3211AEF9          @ 0225D45C
    .word    0xA16DC729          @ 0225D460
    .word    0x2F4B1D9E          @ 0225D464
    .word    0x30F3DCB2          @ 0225D468
    .word    0x52EC0D86          @ 0225D46C
    .word    0xE3D077C1          @ 0225D470
    .word    0x166C2BB3          @ 0225D474
    .word    0xB999A970          @ 0225D478
    .word    0x48FA1194          @ 0225D47C
    .word    0x642247E9          @ 0225D480
    .word    0x8CC4A8FC          @ 0225D484
    .word    0x3F1AA0F0          @ 0225D488
    .word    0x2CD8567D          @ 0225D48C
    .word    0x90EF2233          @ 0225D490
    .word    0x4EC78749          @ 0225D494
    .word    0xD1C1D938          @ 0225D498
    .word    0xA2FE8CCA          @ 0225D49C
    .word    0x0B3698D4          @ 0225D4A0
    .word    0x81CFA6F5          @ 0225D4A4
    .word    0xDE28A57A          @ 0225D4A8
    .word    0x8E26DAB7          @ 0225D4AC
    .word    0xBFA43FAD          @ 0225D4B0
    .word    0x9DE42C3A          @ 0225D4B4
    .word    0x920D5078          @ 0225D4B8
    .word    0xCC9B6A5F          @ 0225D4BC
    .word    0x4662547E          @ 0225D4C0
    .word    0x13C2F68D          @ 0225D4C4
    .word    0xB8E890D8          @ 0225D4C8
    .word    0xF75E2E39          @ 0225D4CC
    .word    0xAFF582C3          @ 0225D4D0
    .word    0x80BE9F5D          @ 0225D4D4
    .word    0x937C69D0          @ 0225D4D8
    .word    0x2DA96FD5          @ 0225D4DC
    .word    0x12B3CF25          @ 0225D4E0
    .word    0x993BC8AC          @ 0225D4E4
    .word    0x7DA71018          @ 0225D4E8
    .word    0x636EE89C          @ 0225D4EC
    .word    0xBB7BDB3B          @ 0225D4F0
    .word    0x7809CD26          @ 0225D4F4
    .word    0x18F46E59          @ 0225D4F8
    .word    0xB701EC9A          @ 0225D4FC
    .word    0x9AA8834F          @ 0225D500
    .word    0x6E65E695          @ 0225D504
    .word    0xE67EAAFF          @ 0225D508
    .word    0xCF0821BC          @ 0225D50C
    .word    0xE8E6EF15          @ 0225D510
    .word    0x9BD9BAE7          @ 0225D514
    .word    0x36CE4A6F          @ 0225D518
    .word    0x09D4EA9F          @ 0225D51C
    .word    0x7CD629B0          @ 0225D520
    .word    0xB2AF31A4          @ 0225D524
    .word    0x23312A3F          @ 0225D528
    .word    0x9430C6A5          @ 0225D52C
    .word    0x66C035A2          @ 0225D530
    .word    0xBC37744E          @ 0225D534
    .word    0xCAA6FC82          @ 0225D538
    .word    0xD0B0E090          @ 0225D53C
    .word    0xD81533A7          @ 0225D540
    .word    0x984AF104          @ 0225D544
    .word    0xDAF741EC          @ 0225D548
    .word    0x500E7FCD          @ 0225D54C
    .word    0xF62F1791          @ 0225D550
    .word    0xD68D764D          @ 0225D554
    .word    0xB04D43EF          @ 0225D558
    .word    0x4D54CCAA          @ 0225D55C
    .word    0x04DFE496          @ 0225D560
    .hword   0x9ED1              @ 0225D564

@ ======================================================================
@ sub_0225D566  [thumb]  addr=0x0225D566 size=0x194  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225D566:
    .thumb
    push     {r0, r1, r5, r6, r7, lr} @ 0225D566 e3b5
    ldr      r4, [pc, #0x1a8]         @ 0225D568 6a4c
    ldrh     r3, [r3]                 @ 0225D56A 1b88
    stm      r1!, {r2, r3, r5}        @ 0225D56C 2cc1
    subs     r0, r7, #6               @ 0225D56E b81f
    mov      r5, ip                   @ 0225D570 6546
    str      r7, [r7, r5]             @ 0225D572 7f51
    ldr      r5, [sp, #0x178]         @ 0225D574 5e9d
    and.w    r1, r4, ip, lsl #2       @ 0225D576 04ea8c01
    adds     r5, #0x5d                @ 0225D57A 5d35
    .word    0x7473FA87          @ 0225D57C
    .word    0x412EFB0B          @ 0225D580
    .word    0x1D5AB367          @ 0225D584
    .word    0xD25292DB          @ 0225D588
    .word    0x5633E910          @ 0225D58C
    .word    0x47136DD6          @ 0225D590
    .word    0x618C9AD7          @ 0225D594
    .word    0x0C7A37A1          @ 0225D598
    .word    0x148E59F8          @ 0225D59C
    .word    0x3C89EB13          @ 0225D5A0
    .word    0x27EECEA9          @ 0225D5A4
    .word    0xC935B761          @ 0225D5A8
    .word    0xE5EDE11C          @ 0225D5AC
    .word    0xB13C7A47          @ 0225D5B0
    .word    0xDF599CD2          @ 0225D5B4
    .word    0x733F55F2          @ 0225D5B8
    .word    0xCE791814          @ 0225D5BC
    .word    0x37BF73C7          @ 0225D5C0
    .word    0xCDEA53F7          @ 0225D5C4
    .word    0xAA5B5FFD          @ 0225D5C8
    .word    0x6F14DF3D          @ 0225D5CC
    .word    0xDB867844          @ 0225D5D0
    .word    0xF381CAAF          @ 0225D5D4
    .word    0xC43EB968          @ 0225D5D8
    .word    0x342C3824          @ 0225D5DC
    .word    0x405FC2A3          @ 0225D5E0
    .word    0xC372161D          @ 0225D5E4
    .word    0x250CBCE2          @ 0225D5E8
    .word    0x498B283C          @ 0225D5EC
    .word    0x9541FF0D          @ 0225D5F0
    .word    0x017139A8          @ 0225D5F4
    .word    0xB3DE080C          @ 0225D5F8
    .word    0xE49CD8B4          @ 0225D5FC
    .word    0xC1906456          @ 0225D600
    .word    0x84617BCB          @ 0225D604
    .word    0xB670D532          @ 0225D608
    .word    0x5C74486C          @ 0225D60C
    .word    0x5742D0B8          @ 0225D610
    .word    0xF4A75051          @ 0225D614
    .word    0x4165537E          @ 0225D618
    .word    0x17A4C31A          @ 0225D61C
    .word    0x275E963A          @ 0225D620
    .word    0xAB6BCB3B          @ 0225D624
    .word    0x9D45F11F          @ 0225D628
    .word    0xFA58ABAC          @ 0225D62C
    .word    0xE303934B          @ 0225D630
    .word    0x30FA5520          @ 0225D634
    .word    0x766DF6AD          @ 0225D638
    .word    0xCC769188          @ 0225D63C
    .word    0x024C25F5          @ 0225D640
    .word    0xE5D7FC4F          @ 0225D644
    .word    0x2ACBD7C5          @ 0225D648
    .word    0x35448026          @ 0225D64C
    .word    0x62A38FB5          @ 0225D650
    .word    0xB15A49DE          @ 0225D654
    .word    0xBA1B6725          @ 0225D658
    .word    0xEA0E9845          @ 0225D65C
    .word    0xFEC0E15D          @ 0225D660
    .word    0x2F7502C3          @ 0225D664
    .word    0x4CF01281          @ 0225D668
    .word    0x4697A38D          @ 0225D66C
    .word    0xD3F9C66B          @ 0225D670
    .word    0x8F5FE703          @ 0225D674
    .word    0x929C9515          @ 0225D678
    .word    0x6D7AEBBF          @ 0225D67C
    .word    0x5259DA95          @ 0225D680
    .word    0xBE832DD4          @ 0225D684
    .word    0x7421D358          @ 0225D688
    .word    0xE0692949          @ 0225D68C
    .word    0xC9C8448E          @ 0225D690
    .word    0xC2896A75          @ 0225D694
    .word    0x8E7978F4          @ 0225D698
    .word    0x583E6B99          @ 0225D69C
    .word    0xB971DD27          @ 0225D6A0
    .word    0xE14FB6BE          @ 0225D6A4
    .word    0x88AD17F0          @ 0225D6A8
    .word    0x20AC66C9          @ 0225D6AC
    .word    0xCE3AB47D          @ 0225D6B0
    .word    0xDF4A1863          @ 0225D6B4
    .word    0x1A3182E5          @ 0225D6B8
    .word    0x51336097          @ 0225D6BC
    .word    0x537F4562          @ 0225D6C0
    .word    0x6477E0B1          @ 0225D6C4
    .word    0x6BAE84BB          @ 0225D6C8
    .word    0x81A01CFE          @ 0225D6CC
    .word    0x082B94F9          @ 0225D6D0
    .word    0x48685870          @ 0225D6D4
    .word    0x45FD198F          @ 0225D6D8
    .word    0xDE6C8794          @ 0225D6DC
    .word    0x7BF8B752          @ 0225D6E0
    .word    0x73D323AB          @ 0225D6E4
    .word    0x4B02E272          @ 0225D6E8
    .word    0x1F8F57E3          @ 0225D6EC
    .word    0x55AB2A66          @ 0225D6F0
    .word    0xEB2807B2          @ 0225D6F4
    .hword   0x032F              @ 0225D6F8

@ ======================================================================
@ sub_0225D6FA  [thumb]  addr=0x0225D6FA size=0x6A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225D6FA:
    .thumb
    push     {r1, r6, r7, lr}         @ 0225D6FA c2b5
    ldr      r2, [sp, #0x218]         @ 0225D6FC 869a
    stm      r5!, {r0, r1, r3, r4, r5, r6} @ 0225D6FE 7bc5
    adr      r5, #0x34c               @ 0225D700 d3a5
    adds     r7, #8                   @ 0225D702 0837
    .word    0x2887F230          @ 0225D704
    .word    0xBFA5B223          @ 0225D708
    .word    0x036ABA02          @ 0225D70C
    .word    0x16825CED          @ 0225D710
    .word    0xCF1C2B8A          @ 0225D714
    .word    0x79B492A7          @ 0225D718
    .word    0x07F2F0F3          @ 0225D71C
    .word    0x69E2A14E          @ 0225D720
    .word    0xDAF4CD65          @ 0225D724
    .word    0x05BED506          @ 0225D728
    .word    0x34621FD1          @ 0225D72C
    .word    0xA6FE8AC4          @ 0225D730
    .word    0x2E539D34          @ 0225D734
    .word    0xF355A0A2          @ 0225D738
    .word    0x8AE13205          @ 0225D73C
    .word    0xF6EB75A4          @ 0225D740
    .word    0x83EC390B          @ 0225D744
    .word    0x60EFAA40          @ 0225D748
    .word    0x719F065E          @ 0225D74C
    .word    0x6E1051BD          @ 0225D750
    .word    0x218AF93E          @ 0225D754
    .word    0xDD063D96          @ 0225D758
    .word    0x3E05AEDD          @ 0225D75C
    .word    0xE6BD464D          @ 0225D760

@ ======================================================================
@ sub_0225D764  [thumb]  addr=0x0225D764 size=0x604  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225D764:
    .thumb
    push     {r0, r4, r7, lr}         @ 0225D764 91b5
    strb     r5, [r1, r2]             @ 0225D766 8d54
    lsls     r1, r6, #0x15            @ 0225D768 7105
    stm      r4!, {r0, r2, r3, r4, r6} @ 0225D76A 5dc4
    ldr      r4, [r0, #0x70]          @ 0225D76C 046f
    lsls     r4, r2, #0x1b            @ 0225D76E d406
    vqadd.u32 d21, d0, d5              @ 0225D770 60ff1550
    movs     r4, #0x19                @ 0225D774 1924
    ldr      r0, [sp, #0x3ec]         @ 0225D776 fb98
    str      r7, [sp, #0x358]         @ 0225D778 d697
    pop      {r0, r3, r5, r6, r7, pc} @ 0225D77A e9bd
    .word    0x4043CC89          @ 0225D77C
    .word    0xD99E7767          @ 0225D780
    .word    0xE842BDB0          @ 0225D784
    .word    0x898B8807          @ 0225D788
    .word    0x195B38E7          @ 0225D78C
    .word    0xC8EEDB79          @ 0225D790
    .word    0x7C0A47A1          @ 0225D794
    .word    0x420FE97C          @ 0225D798
    .word    0x841EC9F8          @ 0225D79C
    .word    0x00000000          @ 0225D7A0
    .word    0x80868309          @ 0225D7A4
    .word    0x2BED4832          @ 0225D7A8
    .word    0x1170AC1E          @ 0225D7AC
    .word    0x5A724E6C          @ 0225D7B0
    .word    0x0EFFFBFD          @ 0225D7B4
    .word    0x8538560F          @ 0225D7B8
    .word    0xAED51E3D          @ 0225D7BC
    .word    0x2D392736          @ 0225D7C0
    .word    0x0FD9640A          @ 0225D7C4
    .word    0x5CA62168          @ 0225D7C8
    .word    0x5B54D19B          @ 0225D7CC
    .word    0x362E3A24          @ 0225D7D0
    .word    0x0A67B10C          @ 0225D7D4
    .word    0x57E70F93          @ 0225D7D8
    .word    0xEE96D2B4          @ 0225D7DC
    .word    0x9B919E1B          @ 0225D7E0
    .word    0xC0C54F80          @ 0225D7E4
    .word    0xDC20A261          @ 0225D7E8
    .word    0x774B695A          @ 0225D7EC
    .word    0x121A161C          @ 0225D7F0
    .word    0x93BA0AE2          @ 0225D7F4
    .word    0xA02AE5C0          @ 0225D7F8
    .word    0x22E0433C          @ 0225D7FC
    .word    0x1B171D12          @ 0225D800
    .word    0x090D0B0E          @ 0225D804
    .word    0x8BC7ADF2          @ 0225D808
    .word    0xB6A8B92D          @ 0225D80C
    .word    0x1EA9C814          @ 0225D810
    .word    0xF1198557          @ 0225D814
    .word    0x75074CAF          @ 0225D818
    .word    0x99DDBBEE          @ 0225D81C
    .word    0x7F60FDA3          @ 0225D820
    .word    0x01269FF7          @ 0225D824
    .word    0x72F5BC5C          @ 0225D828
    .word    0x663BC544          @ 0225D82C
    .word    0xFB7E345B          @ 0225D830
    .word    0x4329768B          @ 0225D834
    .word    0x23C6DCCB          @ 0225D838
    .word    0xEDFC68B6          @ 0225D83C
    .word    0xE4F163B8          @ 0225D840
    .word    0x31DCCAD7          @ 0225D844
    .word    0x63851042          @ 0225D848
    .word    0x97224013          @ 0225D84C
    .word    0xC6112084          @ 0225D850
    .word    0x4A247D85          @ 0225D854
    .word    0xBB3DF8D2          @ 0225D858
    .word    0xF93211AE          @ 0225D85C
    .word    0x29A16DC7          @ 0225D860
    .word    0x9E2F4B1D          @ 0225D864
    .word    0xB230F3DC          @ 0225D868
    .word    0x8652EC0D          @ 0225D86C
    .word    0xC1E3D077          @ 0225D870
    .word    0xB3166C2B          @ 0225D874
    .word    0x70B999A9          @ 0225D878
    .word    0x9448FA11          @ 0225D87C
    .word    0xE9642247          @ 0225D880
    .word    0xFC8CC4A8          @ 0225D884
    .word    0xF03F1AA0          @ 0225D888
    .word    0x7D2CD856          @ 0225D88C
    .word    0x3390EF22          @ 0225D890
    .word    0x494EC787          @ 0225D894
    .word    0x38D1C1D9          @ 0225D898
    .word    0xCAA2FE8C          @ 0225D89C
    .word    0xD40B3698          @ 0225D8A0
    .word    0xF581CFA6          @ 0225D8A4
    .word    0x7ADE28A5          @ 0225D8A8
    .word    0xB78E26DA          @ 0225D8AC
    .word    0xADBFA43F          @ 0225D8B0
    .word    0x3A9DE42C          @ 0225D8B4
    .word    0x78920D50          @ 0225D8B8
    .word    0x5FCC9B6A          @ 0225D8BC
    .word    0x7E466254          @ 0225D8C0
    .word    0x8D13C2F6          @ 0225D8C4
    .word    0xD8B8E890          @ 0225D8C8
    .word    0x39F75E2E          @ 0225D8CC
    .word    0xC3AFF582          @ 0225D8D0
    .word    0x5D80BE9F          @ 0225D8D4
    .word    0xD0937C69          @ 0225D8D8
    .word    0xD52DA96F          @ 0225D8DC
    .word    0x2512B3CF          @ 0225D8E0
    .word    0xAC993BC8          @ 0225D8E4
    .word    0x187DA710          @ 0225D8E8
    .word    0x9C636EE8          @ 0225D8EC
    .word    0x3BBB7BDB          @ 0225D8F0
    .word    0x267809CD          @ 0225D8F4
    .word    0x5918F46E          @ 0225D8F8
    .word    0x9AB701EC          @ 0225D8FC
    .word    0x4F9AA883          @ 0225D900
    .word    0x956E65E6          @ 0225D904
    .word    0xFFE67EAA          @ 0225D908
    .word    0xBCCF0821          @ 0225D90C
    .word    0x15E8E6EF          @ 0225D910
    .word    0xE79BD9BA          @ 0225D914
    .word    0x6F36CE4A          @ 0225D918
    .word    0x9F09D4EA          @ 0225D91C
    .word    0xB07CD629          @ 0225D920
    .word    0xA4B2AF31          @ 0225D924
    .word    0x3F23312A          @ 0225D928
    .word    0xA59430C6          @ 0225D92C
    .word    0xA266C035          @ 0225D930
    .word    0x4EBC3774          @ 0225D934
    .word    0x82CAA6FC          @ 0225D938
    .word    0x90D0B0E0          @ 0225D93C
    .word    0xA7D81533          @ 0225D940
    .hword   0x4AF1              @ 0225D944
loc_0225D946:
    lsls     r0, r3, #0x12            @ 0225D946 9804
    blx      #0x219f300               @ 0225D948 41f7daec
    lsrs     r7, r7, #0x19            @ 0225D94C 7f0e
    ldm      r5!, {r4, r6}            @ 0225D94E 50cd
    cmp      r7, #0x17                @ 0225D950 172f
    str      r1, [sp, #0x3d8]         @ 0225D952 f691
    ldrh     r6, [r6, #0x2a]          @ 0225D954 768d
    ldr      r5, [pc, #0x358]         @ 0225D956 d64d
    ldr      r5, [pc, #0x10c]         @ 0225D958 434d
    .hword   0xEFB0              @ 0225D95A
    .word    0xAA4D54CC          @ 0225D95C
    .word    0x9604DFE4          @ 0225D960
    .word    0xD1B5E39E          @ 0225D964
    .word    0x6A881B4C          @ 0225D968
    .word    0x2C1FB8C1          @ 0225D96C
    .word    0x65517F46          @ 0225D970
    .word    0x5EEA049D          @ 0225D974
    .word    0x8C355D01          @ 0225D978
    .word    0x877473FA          @ 0225D97C
    .word    0x0B412EFB          @ 0225D980
    .word    0x671D5AB3          @ 0225D984
    .word    0xDBD25292          @ 0225D988
    .word    0x105633E9          @ 0225D98C
    .word    0xD647136D          @ 0225D990
    .word    0xD7618C9A          @ 0225D994
    .word    0xA10C7A37          @ 0225D998
    .word    0xF8148E59          @ 0225D99C
    .word    0x133C89EB          @ 0225D9A0
    .word    0xA927EECE          @ 0225D9A4
    .word    0x61C935B7          @ 0225D9A8
    .word    0x1CE5EDE1          @ 0225D9AC
    .word    0x47B13C7A          @ 0225D9B0
    .word    0xD2DF599C          @ 0225D9B4
    .word    0xF2733F55          @ 0225D9B8
    .word    0x14CE7918          @ 0225D9BC
    .word    0xC737BF73          @ 0225D9C0
    .word    0xF7CDEA53          @ 0225D9C4
    .word    0xFDAA5B5F          @ 0225D9C8
    .word    0x3D6F14DF          @ 0225D9CC
    .word    0x44DB8678          @ 0225D9D0
    .word    0xAFF381CA          @ 0225D9D4
    .word    0x68C43EB9          @ 0225D9D8
    .word    0x24342C38          @ 0225D9DC
    .word    0xA3405FC2          @ 0225D9E0
    .word    0x1DC37216          @ 0225D9E4
    .word    0xE2250CBC          @ 0225D9E8
    .word    0x3C498B28          @ 0225D9EC
    .word    0x0D9541FF          @ 0225D9F0
    .word    0xA8017139          @ 0225D9F4
    .word    0x0CB3DE08          @ 0225D9F8
    .word    0xB4E49CD8          @ 0225D9FC
    .word    0x56C19064          @ 0225DA00
    .word    0xCB84617B          @ 0225DA04
    .word    0x32B670D5          @ 0225DA08
    .word    0x6C5C7448          @ 0225DA0C
    .word    0xB85742D0          @ 0225DA10
    .word    0x52525252          @ 0225DA14
    .word    0x09090909          @ 0225DA18
    .word    0x6A6A6A6A          @ 0225DA1C
    .word    0xD5D5D5D5          @ 0225DA20
    .word    0x30303030          @ 0225DA24
    .word    0x36363636          @ 0225DA28
    .word    0xA5A5A5A5          @ 0225DA2C
    .word    0x38383838          @ 0225DA30
    .word    0xBFBFBFBF          @ 0225DA34
    .word    0x40404040          @ 0225DA38
    .word    0xA3A3A3A3          @ 0225DA3C
    .word    0x9E9E9E9E          @ 0225DA40
    .word    0x81818181          @ 0225DA44
    .word    0xF3F3F3F3          @ 0225DA48
    .word    0xD7D7D7D7          @ 0225DA4C
    .word    0xFBFBFBFB          @ 0225DA50
    .word    0x7C7C7C7C          @ 0225DA54
    .word    0xE3E3E3E3          @ 0225DA58
    .word    0x39393939          @ 0225DA5C
    .word    0x82828282          @ 0225DA60
    .word    0x9B9B9B9B          @ 0225DA64
    .word    0x2F2F2F2F          @ 0225DA68
    .word    0xFFFFFFFF          @ 0225DA6C
    .word    0x87878787          @ 0225DA70
    .word    0x34343434          @ 0225DA74
    .word    0x8E8E8E8E          @ 0225DA78
    .word    0x43434343          @ 0225DA7C
    .word    0x44444444          @ 0225DA80
    .word    0xC4C4C4C4          @ 0225DA84
    .word    0xDEDEDEDE          @ 0225DA88
    .word    0xE9E9E9E9          @ 0225DA8C
    .word    0xCBCBCBCB          @ 0225DA90
    .word    0x54545454          @ 0225DA94
    .word    0x7B7B7B7B          @ 0225DA98
    .word    0x94949494          @ 0225DA9C
    .word    0x32323232          @ 0225DAA0
    .word    0xA6A6A6A6          @ 0225DAA4
    .word    0xC2C2C2C2          @ 0225DAA8
    .word    0x23232323          @ 0225DAAC
    .word    0x3D3D3D3D          @ 0225DAB0
    .word    0xEEEEEEEE          @ 0225DAB4
    .word    0x4C4C4C4C          @ 0225DAB8
    .word    0x95959595          @ 0225DABC
    .word    0x0B0B0B0B          @ 0225DAC0
    .word    0x42424242          @ 0225DAC4
    .word    0xFAFAFAFA          @ 0225DAC8
    .word    0xC3C3C3C3          @ 0225DACC
    .word    0x4E4E4E4E          @ 0225DAD0
    .word    0x08080808          @ 0225DAD4
    .word    0x2E2E2E2E          @ 0225DAD8
    .word    0xA1A1A1A1          @ 0225DADC
    .word    0x66666666          @ 0225DAE0
    .word    0x28282828          @ 0225DAE4
    .word    0xD9D9D9D9          @ 0225DAE8
    .word    0x24242424          @ 0225DAEC
    .word    0xB2B2B2B2          @ 0225DAF0
    .word    0x76767676          @ 0225DAF4
    .word    0x5B5B5B5B          @ 0225DAF8
    .word    0xA2A2A2A2          @ 0225DAFC
    .word    0x49494949          @ 0225DB00
    .word    0x6D6D6D6D          @ 0225DB04
    .word    0x8B8B8B8B          @ 0225DB08
    .word    0xD1D1D1D1          @ 0225DB0C
    .word    0x25252525          @ 0225DB10
    .word    0x72727272          @ 0225DB14
    .word    0xF8F8F8F8          @ 0225DB18
    .word    0xF6F6F6F6          @ 0225DB1C
    .word    0x64646464          @ 0225DB20
    .word    0x86868686          @ 0225DB24
    .word    0x68686868          @ 0225DB28
    .word    0x98989898          @ 0225DB2C
    .word    0x16161616          @ 0225DB30
    .word    0xD4D4D4D4          @ 0225DB34
    .word    0xA4A4A4A4          @ 0225DB38
    .word    0x5C5C5C5C          @ 0225DB3C
    .word    0xCCCCCCCC          @ 0225DB40
    .word    0x5D5D5D5D          @ 0225DB44
    .word    0x65656565          @ 0225DB48
    .word    0xB6B6B6B6          @ 0225DB4C
    .word    0x92929292          @ 0225DB50
    .word    0x6C6C6C6C          @ 0225DB54
    .word    0x70707070          @ 0225DB58
    .word    0x48484848          @ 0225DB5C
    .word    0x50505050          @ 0225DB60
    .word    0xFDFDFDFD          @ 0225DB64
    .word    0xEDEDEDED          @ 0225DB68
    .word    0xB9B9B9B9          @ 0225DB6C
    .word    0xDADADADA          @ 0225DB70
    .word    0x5E5E5E5E          @ 0225DB74
    .word    0x15151515          @ 0225DB78
    .word    0x46464646          @ 0225DB7C
    .word    0x57575757          @ 0225DB80
    .word    0xA7A7A7A7          @ 0225DB84
    .word    0x8D8D8D8D          @ 0225DB88
    .word    0x9D9D9D9D          @ 0225DB8C
    .word    0x84848484          @ 0225DB90
    .word    0x90909090          @ 0225DB94
    .word    0xD8D8D8D8          @ 0225DB98
    .word    0xABABABAB          @ 0225DB9C
    .word    0x00000000          @ 0225DBA0
    .word    0x8C8C8C8C          @ 0225DBA4
    .word    0xBCBCBCBC          @ 0225DBA8
    .word    0xD3D3D3D3          @ 0225DBAC
    .word    0x0A0A0A0A          @ 0225DBB0
    .word    0xF7F7F7F7          @ 0225DBB4
    .word    0xE4E4E4E4          @ 0225DBB8
    .word    0x58585858          @ 0225DBBC
    .word    0x05050505          @ 0225DBC0
    .word    0xB8B8B8B8          @ 0225DBC4
    .word    0xB3B3B3B3          @ 0225DBC8
    .word    0x45454545          @ 0225DBCC
    .word    0x06060606          @ 0225DBD0 | HW: VRAM
    .word    0xD0D0D0D0          @ 0225DBD4
    .word    0x2C2C2C2C          @ 0225DBD8
    .word    0x1E1E1E1E          @ 0225DBDC
    .word    0x8F8F8F8F          @ 0225DBE0
    .word    0xCACACACA          @ 0225DBE4
    .word    0x3F3F3F3F          @ 0225DBE8
    .word    0x0F0F0F0F          @ 0225DBEC
    .word    0x02020202          @ 0225DBF0
    .word    0xC1C1C1C1          @ 0225DBF4
    .word    0xAFAFAFAF          @ 0225DBF8
    .word    0xBDBDBDBD          @ 0225DBFC
    .word    0x03030303          @ 0225DC00
    .word    0x01010101          @ 0225DC04
    .word    0x13131313          @ 0225DC08
    .word    0x8A8A8A8A          @ 0225DC0C
    .word    0x6B6B6B6B          @ 0225DC10
    .word    0x3A3A3A3A          @ 0225DC14
    .word    0x91919191          @ 0225DC18
    .word    0x11111111          @ 0225DC1C
    .word    0x41414141          @ 0225DC20
    .word    0x4F4F4F4F          @ 0225DC24
    .word    0x67676767          @ 0225DC28
    .word    0xDCDCDCDC          @ 0225DC2C
    .word    0xEAEAEAEA          @ 0225DC30
    .word    0x97979797          @ 0225DC34
    .word    0xF2F2F2F2          @ 0225DC38
    .word    0xCFCFCFCF          @ 0225DC3C
    .word    0xCECECECE          @ 0225DC40
    .word    0xF0F0F0F0          @ 0225DC44
    .word    0xB4B4B4B4          @ 0225DC48
    .word    0xE6E6E6E6          @ 0225DC4C
    .word    0x73737373          @ 0225DC50
    .word    0x96969696          @ 0225DC54
    .word    0xACACACAC          @ 0225DC58
    .word    0x74747474          @ 0225DC5C
    .word    0x22222222          @ 0225DC60
    .word    0xE7E7E7E7          @ 0225DC64
    .word    0xADADADAD          @ 0225DC68
    .word    0x35353535          @ 0225DC6C
    .word    0x85858585          @ 0225DC70
    .word    0xE2E2E2E2          @ 0225DC74
    .word    0xF9F9F9F9          @ 0225DC78
    .word    0x37373737          @ 0225DC7C
    .word    0xE8E8E8E8          @ 0225DC80
    .word    0x1C1C1C1C          @ 0225DC84
    .word    0x75757575          @ 0225DC88
    .word    0xDFDFDFDF          @ 0225DC8C
    .word    0x6E6E6E6E          @ 0225DC90
    .word    0x47474747          @ 0225DC94
    .word    0xF1F1F1F1          @ 0225DC98
    .word    0x1A1A1A1A          @ 0225DC9C
    .word    0x71717171          @ 0225DCA0
    .word    0x1D1D1D1D          @ 0225DCA4
    .word    0x29292929          @ 0225DCA8
    .word    0xC5C5C5C5          @ 0225DCAC
    .word    0x89898989          @ 0225DCB0
    .word    0x6F6F6F6F          @ 0225DCB4
    .word    0xB7B7B7B7          @ 0225DCB8
    .word    0x62626262          @ 0225DCBC
    .word    0x0E0E0E0E          @ 0225DCC0
    .word    0xAAAAAAAA          @ 0225DCC4
    .word    0x18181818          @ 0225DCC8
    .word    0xBEBEBEBE          @ 0225DCCC
    .word    0x1B1B1B1B          @ 0225DCD0
    .word    0xFCFCFCFC          @ 0225DCD4
    .word    0x56565656          @ 0225DCD8
    .word    0x3E3E3E3E          @ 0225DCDC
    .word    0x4B4B4B4B          @ 0225DCE0
    .word    0xC6C6C6C6          @ 0225DCE4
    .word    0xD2D2D2D2          @ 0225DCE8
    .word    0x79797979          @ 0225DCEC
    .word    0x20202020          @ 0225DCF0
    .word    0x9A9A9A9A          @ 0225DCF4
    .word    0xDBDBDBDB          @ 0225DCF8
    .word    0xC0C0C0C0          @ 0225DCFC
    .word    0xFEFEFEFE          @ 0225DD00
    .word    0x78787878          @ 0225DD04
    .word    0xCDCDCDCD          @ 0225DD08
    .word    0x5A5A5A5A          @ 0225DD0C
    .word    0xF4F4F4F4          @ 0225DD10
    .word    0x1F1F1F1F          @ 0225DD14
    .word    0xDDDDDDDD          @ 0225DD18
    .word    0xA8A8A8A8          @ 0225DD1C
    .word    0x33333333          @ 0225DD20
    .word    0x88888888          @ 0225DD24
    .word    0x07070707          @ 0225DD28
    .word    0xC7C7C7C7          @ 0225DD2C
    .word    0x31313131          @ 0225DD30
    .word    0xB1B1B1B1          @ 0225DD34
    .word    0x12121212          @ 0225DD38
    .word    0x10101010          @ 0225DD3C
    .word    0x59595959          @ 0225DD40
    .word    0x27272727          @ 0225DD44
    .word    0x80808080          @ 0225DD48
    .word    0xECECECEC          @ 0225DD4C
    .word    0x5F5F5F5F          @ 0225DD50
    .word    0x60606060          @ 0225DD54
    .word    0x51515151          @ 0225DD58
    .word    0x7F7F7F7F          @ 0225DD5C
    .word    0xA9A9A9A9          @ 0225DD60
    .word    0x19191919          @ 0225DD64

@ ======================================================================
@ sub_0225DD68  [thumb]  addr=0x0225DD68 size=0x2  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225DD68:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225DD68 b5b5

@ ======================================================================
@ sub_0225DD6A  [thumb]  addr=0x0225DD6A size=0xE0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225DD6A:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225DD6A b5b5
    ldr      r2, [pc, #0x128]         @ 0225DD6C 4a4a
    ldr      r2, [pc, #0x128]         @ 0225DD6E 4a4a
    lsrs     r5, r1, #0x14            @ 0225DD70 0d0d
    lsrs     r5, r1, #0x14            @ 0225DD72 0d0d
    cmp      r5, #0x2d                @ 0225DD74 2d2d
    cmp      r5, #0x2d                @ 0225DD76 2d2d
    b        loc_0225D946             @ 0225DD78 e5e5
    .hword   0xE5E5              @ 0225DD7A
    .word    0x7A7A7A7A          @ 0225DD7C
    .word    0x9F9F9F9F          @ 0225DD80
    .word    0x93939393          @ 0225DD84
    .word    0xC9C9C9C9          @ 0225DD88
    .word    0x9C9C9C9C          @ 0225DD8C
    .word    0xEFEFEFEF          @ 0225DD90
    .word    0xA0A0A0A0          @ 0225DD94
    .word    0xE0E0E0E0          @ 0225DD98
    .word    0x3B3B3B3B          @ 0225DD9C
    .word    0x4D4D4D4D          @ 0225DDA0
    .word    0xAEAEAEAE          @ 0225DDA4
    .word    0x2A2A2A2A          @ 0225DDA8
    .word    0xF5F5F5F5          @ 0225DDAC
    .word    0xB0B0B0B0          @ 0225DDB0
    .word    0xC8C8C8C8          @ 0225DDB4
    .word    0xEBEBEBEB          @ 0225DDB8
    .word    0xBBBBBBBB          @ 0225DDBC
    .word    0x3C3C3C3C          @ 0225DDC0
    .word    0x83838383          @ 0225DDC4
    .word    0x53535353          @ 0225DDC8
    .word    0x99999999          @ 0225DDCC
    .word    0x61616161          @ 0225DDD0
    .word    0x17171717          @ 0225DDD4
    .word    0x2B2B2B2B          @ 0225DDD8
    .word    0x04040404          @ 0225DDDC
    .word    0x7E7E7E7E          @ 0225DDE0
    .word    0xBABABABA          @ 0225DDE4
    .word    0x77777777          @ 0225DDE8
    .word    0xD6D6D6D6          @ 0225DDEC
    .word    0x26262626          @ 0225DDF0
    .word    0xE1E1E1E1          @ 0225DDF4
    .word    0x69696969          @ 0225DDF8
    .word    0x14141414          @ 0225DDFC
    .word    0x63636363          @ 0225DE00
    .word    0x55555555          @ 0225DE04
    .word    0x21212121          @ 0225DE08
    .word    0x0C0C0C0C          @ 0225DE0C
    .word    0x7D7D7D7D          @ 0225DE10
    .word    0xC66363A5          @ 0225DE14
    .word    0xF87C7C84          @ 0225DE18
    .word    0xEE777799          @ 0225DE1C
    .word    0xF67B7B8D          @ 0225DE20
    .word    0xFFF2F20D          @ 0225DE24
    .word    0xD66B6BBD          @ 0225DE28
    .word    0xDE6F6FB1          @ 0225DE2C
    .word    0x91C5C554          @ 0225DE30
    .word    0x60303050          @ 0225DE34
    .word    0x02010103          @ 0225DE38
    .word    0xCE6767A9          @ 0225DE3C
    .word    0x562B2B7D          @ 0225DE40
    .word    0xE7FEFE19          @ 0225DE44
    .hword   0xD762              @ 0225DE48

@ ======================================================================
@ sub_0225DE4A  [thumb]  addr=0x0225DE4A size=0x312  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225DE4A:
    .thumb
    push     {r0, r1, r2, r4, r6, r7, lr} @ 0225DE4A d7b5
    add      r3, sp, #0x398           @ 0225DE4C e6ab
    ldr      r5, [pc, #0x2ac]         @ 0225DE4E ab4d
    strb     r2, [r3, #0x1a]          @ 0225DE50 9a76
    .hword   0xEC76              @ 0225DE52
    .word    0x8FCACA45          @ 0225DE54
    .word    0x1F82829D          @ 0225DE58
    .word    0x89C9C940          @ 0225DE5C
    .word    0xFA7D7D87          @ 0225DE60
    .word    0xEFFAFA15          @ 0225DE64
    .word    0xB25959EB          @ 0225DE68
    .word    0x8E4747C9          @ 0225DE6C
    .word    0xFBF0F00B          @ 0225DE70
    .word    0x41ADADEC          @ 0225DE74
    .word    0xB3D4D467          @ 0225DE78
    .word    0x5FA2A2FD          @ 0225DE7C
    .word    0x45AFAFEA          @ 0225DE80
    .word    0x239C9CBF          @ 0225DE84
    .word    0x53A4A4F7          @ 0225DE88
    .word    0xE4727296          @ 0225DE8C
    .word    0x9BC0C05B          @ 0225DE90
    .word    0x75B7B7C2          @ 0225DE94
    .word    0xE1FDFD1C          @ 0225DE98
    .word    0x3D9393AE          @ 0225DE9C
    .word    0x4C26266A          @ 0225DEA0
    .word    0x6C36365A          @ 0225DEA4
    .word    0x7E3F3F41          @ 0225DEA8
    .word    0xF5F7F702          @ 0225DEAC
    .word    0x83CCCC4F          @ 0225DEB0
    .word    0x6834345C          @ 0225DEB4
    .word    0x51A5A5F4          @ 0225DEB8
    .word    0xD1E5E534          @ 0225DEBC
    .word    0xF9F1F108          @ 0225DEC0
    .word    0xE2717193          @ 0225DEC4
    .word    0xABD8D873          @ 0225DEC8
    .word    0x62313153          @ 0225DECC
    .word    0x2A15153F          @ 0225DED0
    .word    0x0804040C          @ 0225DED4
    .word    0x95C7C752          @ 0225DED8
    .word    0x46232365          @ 0225DEDC
    .word    0x9DC3C35E          @ 0225DEE0
    .word    0x30181828          @ 0225DEE4
    .word    0x379696A1          @ 0225DEE8
    .word    0x0A05050F          @ 0225DEEC
    .word    0x2F9A9AB5          @ 0225DEF0
    .word    0x0E070709          @ 0225DEF4
    .word    0x24121236          @ 0225DEF8
    .word    0x1B80809B          @ 0225DEFC
    .word    0xDFE2E23D          @ 0225DF00
    .word    0xCDEBEB26          @ 0225DF04
    .word    0x4E272769          @ 0225DF08
    .word    0x7FB2B2CD          @ 0225DF0C
    .word    0xEA75759F          @ 0225DF10
    .word    0x1209091B          @ 0225DF14
    .word    0x1D83839E          @ 0225DF18
    .word    0x582C2C74          @ 0225DF1C
    .word    0x341A1A2E          @ 0225DF20
    .word    0x361B1B2D          @ 0225DF24
    .word    0xDC6E6EB2          @ 0225DF28
    .word    0xB45A5AEE          @ 0225DF2C
    .word    0x5BA0A0FB          @ 0225DF30
    .word    0xA45252F6          @ 0225DF34
    .word    0x763B3B4D          @ 0225DF38
    .word    0xB7D6D661          @ 0225DF3C
    .word    0x7DB3B3CE          @ 0225DF40
    .word    0x5229297B          @ 0225DF44
    .word    0xDDE3E33E          @ 0225DF48
    .word    0x5E2F2F71          @ 0225DF4C
    .word    0x13848497          @ 0225DF50
    .word    0xA65353F5          @ 0225DF54
    .word    0xB9D1D168          @ 0225DF58
    .word    0x00000000          @ 0225DF5C
    .word    0xC1EDED2C          @ 0225DF60
    .word    0x40202060          @ 0225DF64
    .word    0xE3FCFC1F          @ 0225DF68
    .word    0x79B1B1C8          @ 0225DF6C
    .word    0xB65B5BED          @ 0225DF70
    .word    0xD46A6ABE          @ 0225DF74
    .word    0x8DCBCB46          @ 0225DF78
    .word    0x67BEBED9          @ 0225DF7C
    .word    0x7239394B          @ 0225DF80
    .word    0x944A4ADE          @ 0225DF84
    .word    0x984C4CD4          @ 0225DF88
    .word    0xB05858E8          @ 0225DF8C
    .word    0x85CFCF4A          @ 0225DF90
    .word    0xBBD0D06B          @ 0225DF94
    .word    0xC5EFEF2A          @ 0225DF98
    .word    0x4FAAAAE5          @ 0225DF9C
    .word    0xEDFBFB16          @ 0225DFA0
    .word    0x864343C5          @ 0225DFA4
    .word    0x9A4D4DD7          @ 0225DFA8
    .word    0x66333355          @ 0225DFAC
    .word    0x11858594          @ 0225DFB0
    .word    0x8A4545CF          @ 0225DFB4
    .word    0xE9F9F910          @ 0225DFB8
    .word    0x04020206          @ 0225DFBC
    .word    0xFE7F7F81          @ 0225DFC0
    .word    0xA05050F0          @ 0225DFC4
    .word    0x783C3C44          @ 0225DFC8
    .word    0x259F9FBA          @ 0225DFCC
    .word    0x4BA8A8E3          @ 0225DFD0
    .word    0xA25151F3          @ 0225DFD4
    .word    0x5DA3A3FE          @ 0225DFD8
    .word    0x804040C0          @ 0225DFDC
    .word    0x058F8F8A          @ 0225DFE0
    .word    0x3F9292AD          @ 0225DFE4
    .word    0x219D9DBC          @ 0225DFE8
    .word    0x70383848          @ 0225DFEC
    .word    0xF1F5F504          @ 0225DFF0
    .word    0x63BCBCDF          @ 0225DFF4
    .word    0x77B6B6C1          @ 0225DFF8
    .word    0xAFDADA75          @ 0225DFFC
    .word    0x42212163          @ 0225E000
    .word    0x20101030          @ 0225E004
    .word    0xE5FFFF1A          @ 0225E008
    .word    0xFDF3F30E          @ 0225E00C
    .word    0xBFD2D26D          @ 0225E010
    .word    0x81CDCD4C          @ 0225E014
    .word    0x180C0C14          @ 0225E018
    .word    0x26131335          @ 0225E01C
    .word    0xC3ECEC2F          @ 0225E020
    .word    0xBE5F5FE1          @ 0225E024
    .word    0x359797A2          @ 0225E028
    .word    0x884444CC          @ 0225E02C
    .word    0x2E171739          @ 0225E030
    .word    0x93C4C457          @ 0225E034
    .word    0x55A7A7F2          @ 0225E038
    .word    0xFC7E7E82          @ 0225E03C
    .word    0x7A3D3D47          @ 0225E040
    .word    0xC86464AC          @ 0225E044
    .word    0xBA5D5DE7          @ 0225E048
    .word    0x3219192B          @ 0225E04C
    .word    0xE6737395          @ 0225E050
    .word    0xC06060A0          @ 0225E054
    .word    0x19818198          @ 0225E058
    .word    0x9E4F4FD1          @ 0225E05C
    .word    0xA3DCDC7F          @ 0225E060
    .word    0x44222266          @ 0225E064
    .word    0x542A2A7E          @ 0225E068
    .word    0x3B9090AB          @ 0225E06C
    .word    0x0B888883          @ 0225E070
    .word    0x8C4646CA          @ 0225E074
    .word    0xC7EEEE29          @ 0225E078
    .word    0x6BB8B8D3          @ 0225E07C
    .word    0x2814143C          @ 0225E080
    .word    0xA7DEDE79          @ 0225E084
    .word    0xBC5E5EE2          @ 0225E088
    .word    0x160B0B1D          @ 0225E08C
    .word    0xADDBDB76          @ 0225E090
    .word    0xDBE0E03B          @ 0225E094
    .word    0x64323256          @ 0225E098
    .word    0x743A3A4E          @ 0225E09C
    .word    0x140A0A1E          @ 0225E0A0
    .word    0x924949DB          @ 0225E0A4
    .word    0x0C06060A          @ 0225E0A8
    .word    0x4824246C          @ 0225E0AC
    .word    0xB85C5CE4          @ 0225E0B0
    .word    0x9FC2C25D          @ 0225E0B4
    .word    0xBDD3D36E          @ 0225E0B8
    .word    0x43ACACEF          @ 0225E0BC
    .word    0xC46262A6          @ 0225E0C0
    .word    0x399191A8          @ 0225E0C4
    .word    0x319595A4          @ 0225E0C8
    .word    0xD3E4E437          @ 0225E0CC
    .word    0xF279798B          @ 0225E0D0
    .word    0xD5E7E732          @ 0225E0D4
    .word    0x8BC8C843          @ 0225E0D8
    .word    0x6E373759          @ 0225E0DC
    .word    0xDA6D6DB7          @ 0225E0E0
    .word    0x018D8D8C          @ 0225E0E4
    .word    0xB1D5D564          @ 0225E0E8
    .word    0x9C4E4ED2          @ 0225E0EC
    .word    0x49A9A9E0          @ 0225E0F0
    .word    0xD86C6CB4          @ 0225E0F4
    .word    0xAC5656FA          @ 0225E0F8
    .word    0xF3F4F407          @ 0225E0FC
    .word    0xCFEAEA25          @ 0225E100
    .word    0xCA6565AF          @ 0225E104
    .word    0xF47A7A8E          @ 0225E108
    .word    0x47AEAEE9          @ 0225E10C
    .word    0x10080818          @ 0225E110
    .word    0x6FBABAD5          @ 0225E114
    .word    0xF0787888          @ 0225E118
    .word    0x4A25256F          @ 0225E11C
    .word    0x5C2E2E72          @ 0225E120
    .word    0x381C1C24          @ 0225E124
    .word    0x57A6A6F1          @ 0225E128
    .word    0x73B4B4C7          @ 0225E12C
    .word    0x97C6C651          @ 0225E130
    .word    0xCBE8E823          @ 0225E134
    .word    0xA1DDDD7C          @ 0225E138
    .word    0xE874749C          @ 0225E13C
loc_0225E140:
    subs     r1, r4, #4               @ 0225E140 211f
    subs     r6, #0x1f                @ 0225E142 1f3e
    ldr      r3, [pc, #0x374]         @ 0225E144 dd4b
    str      r6, [sp, #0x12c]         @ 0225E146 4b96
    pop      {r2, r3, r4, r6, r7, pc} @ 0225E148 dcbd
    .hword   0x61BD              @ 0225E14A
    .word    0x0D8B8B86          @ 0225E14C
    .word    0x0F8A8A85          @ 0225E150
    .word    0xE0707090          @ 0225E154
    .word    0x7C3E3E42          @ 0225E158

@ ======================================================================
@ sub_0225E15C  [thumb]  addr=0x0225E15C size=0x196  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E15C:
    .thumb
    push     {r2, r6, r7, lr}         @ 0225E15C c4b5
    strb     r5, [r6, #6]             @ 0225E15E b571
    str      r2, [r5, #0x68]          @ 0225E160 aa66
    ldm      r4!, {r1, r2, r5, r6}    @ 0225E162 66cc
    ldr      r0, [pc, #0x360]         @ 0225E164 d848
    str      r0, [sp, #0x120]         @ 0225E166 4890
    lsls     r5, r0, #0xc             @ 0225E168 0503
    lsls     r3, r0, #0x18            @ 0225E16A 0306
    bl       #0x1c6015c               @ 0225E16C 01f6f6f7
    lsrs     r2, r2, #0x18            @ 0225E170 120e
    adds     r6, r1, #0               @ 0225E172 0e1c
    str      r3, [r4, #0x18]          @ 0225E174 a361
    stm      r2!, {r0, r5, r6}        @ 0225E176 61c2
    adds     r5, #0x5f                @ 0225E178 5f35
    ldr      r5, [r6, #0x20]          @ 0225E17A 356a
    ldrsb    r1, [r7, r7]             @ 0225E17C f957
    add      r6, sp, #0x15c           @ 0225E17E 57ae
    cbnz     r0, #0x225e1b8           @ 0225E180 d0b9
    ldr      r1, [r7, #0x18]          @ 0225E182 b969
    strh     r1, [r2, #0x34]          @ 0225E184 9186
    asrs     r6, r0, #0x1e            @ 0225E186 8617
    stm      r1!, {r3, r4, r6}        @ 0225E188 58c1
    ldr      r1, [sp, #0x304]         @ 0225E18A c199
    adds     r7, r4, #4               @ 0225E18C 271d
    subs     r2, #0x1d                @ 0225E18E 1d3a
    ldr      r6, [sp, #0x2e4]         @ 0225E190 b99e
    movs     r7, #0x9e                @ 0225E192 9e27
    b        loc_0225E408             @ 0225E194 38e1
    .hword   0xD9E1              @ 0225E196
    .word    0xEBF8F813          @ 0225E198
    .word    0x2B9898B3          @ 0225E19C
    .word    0x22111133          @ 0225E1A0
    .word    0xD26969BB          @ 0225E1A4
    .word    0xA9D9D970          @ 0225E1A8
    .word    0x078E8E89          @ 0225E1AC
    .word    0x339494A7          @ 0225E1B0
    .word    0x2D9B9BB6          @ 0225E1B4
    .word    0x3C1E1E22          @ 0225E1B8
    .word    0x15878792          @ 0225E1BC
    .word    0xC9E9E920          @ 0225E1C0
    .word    0x87CECE49          @ 0225E1C4
    .word    0xAA5555FF          @ 0225E1C8
    .word    0x50282878          @ 0225E1CC
    .word    0xA5DFDF7A          @ 0225E1D0
    .word    0x038C8C8F          @ 0225E1D4
    .word    0x59A1A1F8          @ 0225E1D8
    .word    0x09898980          @ 0225E1DC
    .word    0x1A0D0D17          @ 0225E1E0
    .word    0x65BFBFDA          @ 0225E1E4
    .word    0xD7E6E631          @ 0225E1E8
    .word    0x844242C6          @ 0225E1EC
    .word    0xD06868B8          @ 0225E1F0
    .word    0x824141C3          @ 0225E1F4
    .word    0x299999B0          @ 0225E1F8
    .word    0x5A2D2D77          @ 0225E1FC
    .word    0x1E0F0F11          @ 0225E200
    .word    0x7BB0B0CB          @ 0225E204
    .word    0xA85454FC          @ 0225E208
    .word    0x6DBBBBD6          @ 0225E20C
    .word    0x2C16163A          @ 0225E210
    .word    0xA5C66363          @ 0225E214
    .word    0x84F87C7C          @ 0225E218
    .word    0x99EE7777          @ 0225E21C
    .word    0x8DF67B7B          @ 0225E220
    .word    0x0DFFF2F2          @ 0225E224
    .word    0xBDD66B6B          @ 0225E228
    .word    0xB1DE6F6F          @ 0225E22C
    .word    0x5491C5C5          @ 0225E230
    .word    0x50603030          @ 0225E234
    .word    0x03020101          @ 0225E238
    .word    0xA9CE6767          @ 0225E23C
    .word    0x7D562B2B          @ 0225E240
    .word    0x19E7FEFE          @ 0225E244
    .word    0x62B5D7D7          @ 0225E248
    .word    0xE64DABAB          @ 0225E24C
    .word    0x9AEC7676          @ 0225E250
    .word    0x458FCACA          @ 0225E254
    .word    0x9D1F8282          @ 0225E258
    .word    0x4089C9C9          @ 0225E25C
    .word    0x87FA7D7D          @ 0225E260
    .word    0x15EFFAFA          @ 0225E264
    .word    0xEBB25959          @ 0225E268
    .word    0xC98E4747          @ 0225E26C
    .word    0x0BFBF0F0          @ 0225E270
    .word    0xEC41ADAD          @ 0225E274
    .word    0x67B3D4D4          @ 0225E278
    .word    0xFD5FA2A2          @ 0225E27C
    .word    0xEA45AFAF          @ 0225E280
    .word    0xBF239C9C          @ 0225E284
    .word    0xF753A4A4          @ 0225E288
    .word    0x96E47272          @ 0225E28C
    .word    0x5B9BC0C0          @ 0225E290
    .word    0xC275B7B7          @ 0225E294
    .word    0x1CE1FDFD          @ 0225E298
    .word    0xAE3D9393          @ 0225E29C
    .word    0x6A4C2626          @ 0225E2A0
    .word    0x5A6C3636          @ 0225E2A4
    .word    0x417E3F3F          @ 0225E2A8
    .word    0x02F5F7F7          @ 0225E2AC
    .word    0x4F83CCCC          @ 0225E2B0
    .word    0x5C683434          @ 0225E2B4
    .word    0xF451A5A5          @ 0225E2B8
    .word    0x34D1E5E5          @ 0225E2BC
    .word    0x08F9F1F1          @ 0225E2C0
    .word    0x93E27171          @ 0225E2C4
    .word    0x73ABD8D8          @ 0225E2C8
    .word    0x53623131          @ 0225E2CC
    .word    0x3F2A1515          @ 0225E2D0
    .word    0x0C080404          @ 0225E2D4
    .word    0x5295C7C7          @ 0225E2D8
    .word    0x65462323          @ 0225E2DC
    .word    0x5E9DC3C3          @ 0225E2E0
    .word    0x28301818          @ 0225E2E4
    .word    0xA1379696          @ 0225E2E8
    .word    0x0F0A0505          @ 0225E2EC
    .hword   0x9A9A              @ 0225E2F0

@ ======================================================================
@ sub_0225E2F2  [thumb]  addr=0x0225E2F2 size=0x26A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E2F2:
    .thumb
    push     {r0, r1, r2, r3, r5, lr} @ 0225E2F2 2fb5
    lsls     r7, r0, #0x1c            @ 0225E2F4 0707
    lsrs     r6, r1, #4               @ 0225E2F6 0e09
    asrs     r2, r2, #8               @ 0225E2F8 1212
    adds     r6, #0x24                @ 0225E2FA 2436
    strh     r0, [r0, #4]             @ 0225E2FC 8080
    ldr      r3, [sp, #0x6c]          @ 0225E2FE 1b9b
    b        loc_0225E8C8             @ 0225E300 e2e2
    .hword   0x3DDF              @ 0225E302
    .word    0x26CDEBEB          @ 0225E304
    .word    0x694E2727          @ 0225E308
    .word    0xCD7FB2B2          @ 0225E30C
    .word    0x9FEA7575          @ 0225E310
    .word    0x1B120909          @ 0225E314
    .word    0x9E1D8383          @ 0225E318
    .word    0x74582C2C          @ 0225E31C
    .word    0x2E341A1A          @ 0225E320
    .word    0x2D361B1B          @ 0225E324
    .word    0xB2DC6E6E          @ 0225E328
    .word    0xEEB45A5A          @ 0225E32C
    .word    0xFB5BA0A0          @ 0225E330
    .word    0xF6A45252          @ 0225E334
    .word    0x4D763B3B          @ 0225E338
    .word    0x61B7D6D6          @ 0225E33C
    .word    0xCE7DB3B3          @ 0225E340
    .word    0x7B522929          @ 0225E344
    .word    0x3EDDE3E3          @ 0225E348
    .word    0x715E2F2F          @ 0225E34C
    .word    0x97138484          @ 0225E350
    .word    0xF5A65353          @ 0225E354
    .word    0x68B9D1D1          @ 0225E358
    .word    0x00000000          @ 0225E35C
    .word    0x2CC1EDED          @ 0225E360
    .word    0x60402020          @ 0225E364
    .word    0x1FE3FCFC          @ 0225E368
    .word    0xC879B1B1          @ 0225E36C
    .word    0xEDB65B5B          @ 0225E370
    .word    0xBED46A6A          @ 0225E374
    .word    0x468DCBCB          @ 0225E378
    .word    0xD967BEBE          @ 0225E37C
    .word    0x4B723939          @ 0225E380
    .word    0xDE944A4A          @ 0225E384
    .word    0xD4984C4C          @ 0225E388
    .word    0xE8B05858          @ 0225E38C
    .word    0x4A85CFCF          @ 0225E390
    .word    0x6BBBD0D0          @ 0225E394
    .word    0x2AC5EFEF          @ 0225E398
    .word    0xE54FAAAA          @ 0225E39C
    .word    0x16EDFBFB          @ 0225E3A0
    .word    0xC5864343          @ 0225E3A4
    .word    0xD79A4D4D          @ 0225E3A8
    .word    0x55663333          @ 0225E3AC
    .word    0x94118585          @ 0225E3B0
    .word    0xCF8A4545          @ 0225E3B4
    .word    0x10E9F9F9          @ 0225E3B8
    .word    0x06040202          @ 0225E3BC | HW: VRAM
    .word    0x81FE7F7F          @ 0225E3C0
    .word    0xF0A05050          @ 0225E3C4
    .word    0x44783C3C          @ 0225E3C8
    .word    0xBA259F9F          @ 0225E3CC
    .word    0xE34BA8A8          @ 0225E3D0
    .word    0xF3A25151          @ 0225E3D4
    .word    0xFE5DA3A3          @ 0225E3D8
    .word    0xC0804040          @ 0225E3DC
    .word    0x8A058F8F          @ 0225E3E0
    .word    0xAD3F9292          @ 0225E3E4
    .word    0xBC219D9D          @ 0225E3E8
    .word    0x48703838          @ 0225E3EC
    .word    0x04F1F5F5          @ 0225E3F0
    .word    0xDF63BCBC          @ 0225E3F4
    .word    0xC177B6B6          @ 0225E3F8
    .word    0x75AFDADA          @ 0225E3FC
    .word    0x63422121          @ 0225E400
    .word    0x30201010          @ 0225E404
loc_0225E408:
    vtbx.8   d17, {d31, fpinst2, mvfr0}, d21 @ 0225E408 ffffe51a
    .word    0x0EFDF3F3          @ 0225E40C
    .word    0x6DBFD2D2          @ 0225E410
    .word    0x4C81CDCD          @ 0225E414
    .word    0x14180C0C          @ 0225E418
    .word    0x35261313          @ 0225E41C
    .word    0x2FC3ECEC          @ 0225E420
    .word    0xE1BE5F5F          @ 0225E424
    .word    0xA2359797          @ 0225E428
    .word    0xCC884444          @ 0225E42C
    .word    0x392E1717          @ 0225E430
    .word    0x5793C4C4          @ 0225E434
    .word    0xF255A7A7          @ 0225E438
    .word    0x82FC7E7E          @ 0225E43C
    .word    0x477A3D3D          @ 0225E440
    .word    0xACC86464          @ 0225E444
    .word    0xE7BA5D5D          @ 0225E448
    .word    0x2B321919          @ 0225E44C
    .word    0x95E67373          @ 0225E450
    .word    0xA0C06060          @ 0225E454
    .word    0x98198181          @ 0225E458
    .word    0xD19E4F4F          @ 0225E45C
    .word    0x7FA3DCDC          @ 0225E460
    .word    0x66442222          @ 0225E464
    .word    0x7E542A2A          @ 0225E468
    .word    0xAB3B9090          @ 0225E46C
    .word    0x830B8888          @ 0225E470
    .word    0xCA8C4646          @ 0225E474
    .word    0x29C7EEEE          @ 0225E478
    .word    0xD36BB8B8          @ 0225E47C
    .word    0x3C281414          @ 0225E480
    .word    0x79A7DEDE          @ 0225E484
    .hword   0x5E5E              @ 0225E488
loc_0225E48A:
    b        loc_0225EA06             @ 0225E48A bce2
    .word    0x1D160B0B          @ 0225E48C
    .word    0x76ADDBDB          @ 0225E490
    .word    0x3BDBE0E0          @ 0225E494
    .word    0x56643232          @ 0225E498
    .word    0x4E743A3A          @ 0225E49C
    .word    0x1E140A0A          @ 0225E4A0
    .word    0xDB924949          @ 0225E4A4
    .word    0x0A0C0606          @ 0225E4A8
    .word    0x6C482424          @ 0225E4AC
    .word    0xE4B85C5C          @ 0225E4B0
    .word    0x5D9FC2C2          @ 0225E4B4
    .word    0x6EBDD3D3          @ 0225E4B8
    .word    0xEF43ACAC          @ 0225E4BC
    .word    0xA6C46262          @ 0225E4C0
    .word    0xA8399191          @ 0225E4C4
    .word    0xA4319595          @ 0225E4C8
    .word    0x37D3E4E4          @ 0225E4CC
    .word    0x8BF27979          @ 0225E4D0
    .word    0x32D5E7E7          @ 0225E4D4
    .word    0x438BC8C8          @ 0225E4D8
    .word    0x596E3737          @ 0225E4DC
    .word    0xB7DA6D6D          @ 0225E4E0
    .word    0x8C018D8D          @ 0225E4E4
    .word    0x64B1D5D5          @ 0225E4E8
    .word    0xD29C4E4E          @ 0225E4EC
    .word    0xE049A9A9          @ 0225E4F0
    .word    0xB4D86C6C          @ 0225E4F4
    .word    0xFAAC5656          @ 0225E4F8
    .word    0x07F3F4F4          @ 0225E4FC
    .word    0x25CFEAEA          @ 0225E500
    .word    0xAFCA6565          @ 0225E504
    .word    0x8EF47A7A          @ 0225E508
    .word    0xE947AEAE          @ 0225E50C
    .word    0x18100808          @ 0225E510
    .word    0xD56FBABA          @ 0225E514
    .word    0x88F07878          @ 0225E518
    .word    0x6F4A2525          @ 0225E51C
    .word    0x725C2E2E          @ 0225E520
    .word    0x24381C1C          @ 0225E524
    .word    0xF157A6A6          @ 0225E528
    .word    0xC773B4B4          @ 0225E52C
    .word    0x5197C6C6          @ 0225E530
    .word    0x23CBE8E8          @ 0225E534
    .word    0x7CA1DDDD          @ 0225E538
    .word    0x9CE87474          @ 0225E53C
    .word    0x213E1F1F          @ 0225E540
    .word    0xDD964B4B          @ 0225E544
    .word    0xDC61BDBD          @ 0225E548
    .word    0x860D8B8B          @ 0225E54C
    .word    0x850F8A8A          @ 0225E550
    .word    0x90E07070          @ 0225E554
    .word    0x427C3E3E          @ 0225E558

@ ======================================================================
@ sub_0225E55C  [thumb]  addr=0x0225E55C size=0xEC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E55C:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225E55C b5b5
    stm      r4!, {r0, r4, r5, r6}    @ 0225E55E 71c4
    str      r6, [r4, #0x64]          @ 0225E560 6666
    add      r2, sp, #0x330           @ 0225E562 ccaa
    ldr      r0, [pc, #0x120]         @ 0225E564 4848
    bhi      loc_0225E48A             @ 0225E566 90d8
    lsls     r3, r0, #0xc             @ 0225E568 0303
    lsls     r6, r0, #0x14            @ 0225E56A 0605
    .word    0x01F7F6F6          @ 0225E56C
    .word    0x121C0E0E          @ 0225E570
    .word    0xA3C26161          @ 0225E574
    .word    0x5F6A3535          @ 0225E578
    .word    0xF9AE5757          @ 0225E57C
    .word    0xD069B9B9          @ 0225E580
    .word    0x91178686          @ 0225E584
    .word    0x5899C1C1          @ 0225E588
    .word    0x273A1D1D          @ 0225E58C
    .word    0xB9279E9E          @ 0225E590
    .word    0x38D9E1E1          @ 0225E594
    .word    0x13EBF8F8          @ 0225E598
    .word    0xB32B9898          @ 0225E59C
    .word    0x33221111          @ 0225E5A0
    .word    0xBBD26969          @ 0225E5A4
    .word    0x70A9D9D9          @ 0225E5A8
    .word    0x89078E8E          @ 0225E5AC
    .word    0xA7339494          @ 0225E5B0
    .word    0xB62D9B9B          @ 0225E5B4
    .word    0x223C1E1E          @ 0225E5B8
    .word    0x92158787          @ 0225E5BC
    .word    0x20C9E9E9          @ 0225E5C0
    .word    0x4987CECE          @ 0225E5C4
    .word    0xFFAA5555          @ 0225E5C8
    .word    0x78502828          @ 0225E5CC
    .word    0x7AA5DFDF          @ 0225E5D0
    .word    0x8F038C8C          @ 0225E5D4
    .word    0xF859A1A1          @ 0225E5D8
    .word    0x80098989          @ 0225E5DC
    .word    0x171A0D0D          @ 0225E5E0
    .word    0xDA65BFBF          @ 0225E5E4
    .word    0x31D7E6E6          @ 0225E5E8
    .word    0xC6844242          @ 0225E5EC
    .word    0xB8D06868          @ 0225E5F0
    .word    0xC3824141          @ 0225E5F4
    .word    0xB0299999          @ 0225E5F8
    .word    0x775A2D2D          @ 0225E5FC
    .word    0x111E0F0F          @ 0225E600
    .word    0xCB7BB0B0          @ 0225E604
    .word    0xFCA85454          @ 0225E608
    .word    0xD66DBBBB          @ 0225E60C
    .word    0x3A2C1616          @ 0225E610
    .word    0x63A5C663          @ 0225E614
    .word    0x7C84F87C          @ 0225E618
    .word    0x7799EE77          @ 0225E61C
    .word    0x7B8DF67B          @ 0225E620
    .word    0xF20DFFF2          @ 0225E624
    .word    0x6BBDD66B          @ 0225E628
    .word    0x6FB1DE6F          @ 0225E62C
    .word    0xC55491C5          @ 0225E630
    .word    0x30506030          @ 0225E634
    .word    0x01030201          @ 0225E638
    .word    0x67A9CE67          @ 0225E63C
    .word    0x2B7D562B          @ 0225E640
    .word    0xFE19E7FE          @ 0225E644

@ ======================================================================
@ sub_0225E648  [thumb]  addr=0x0225E648 size=0x250  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E648:
    .thumb
    push     {r0, r1, r2, r4, r6, r7, lr} @ 0225E648 d7b5
    bvc      loc_0225E712             @ 0225E64A 62d7
    ldr      r5, [pc, #0x2ac]         @ 0225E64C ab4d
    add      r3, sp, #0x398           @ 0225E64E e6ab
    ldcl     p6, c7, [r6], #-0x268    @ 0225E650 76ec9a76
    ldrh     r2, [r1, #0x3e]          @ 0225E654 ca8f
    ldm      r2, {r0, r2, r6}         @ 0225E656 45ca
    subs     r2, r0, #6               @ 0225E658 821f
    strh     r5, [r3, #0x14]          @ 0225E65A 9d82
    ldrh     r1, [r1, #0xe]           @ 0225E65C c989
    ldm      r1!, {r6}                @ 0225E65E 40c9
    .word    0x7D87FA7D          @ 0225E660
    .word    0xFA15EFFA          @ 0225E664
    .word    0x59EBB259          @ 0225E668
    .word    0x47C98E47          @ 0225E66C
    .word    0xF00BFBF0          @ 0225E670
    .word    0xADEC41AD          @ 0225E674
    .word    0xD467B3D4          @ 0225E678
    .word    0xA2FD5FA2          @ 0225E67C
    .word    0xAFEA45AF          @ 0225E680
    .word    0x9CBF239C          @ 0225E684
    .word    0xA4F753A4          @ 0225E688
    .word    0x7296E472          @ 0225E68C
    .word    0xC05B9BC0          @ 0225E690
    .word    0xB7C275B7          @ 0225E694
    .word    0xFD1CE1FD          @ 0225E698
    .word    0x93AE3D93          @ 0225E69C
    .word    0x266A4C26          @ 0225E6A0
    .word    0x365A6C36          @ 0225E6A4
    .word    0x3F417E3F          @ 0225E6A8
    .word    0xF702F5F7          @ 0225E6AC
    .word    0xCC4F83CC          @ 0225E6B0
    .word    0x345C6834          @ 0225E6B4
    .word    0xA5F451A5          @ 0225E6B8
    .word    0xE534D1E5          @ 0225E6BC
    .word    0xF108F9F1          @ 0225E6C0
    .word    0x7193E271          @ 0225E6C4
    .word    0xD873ABD8          @ 0225E6C8
    .word    0x31536231          @ 0225E6CC
    .word    0x153F2A15          @ 0225E6D0
    .word    0x040C0804          @ 0225E6D4
    .word    0xC75295C7          @ 0225E6D8
    .word    0x23654623          @ 0225E6DC
    .word    0xC35E9DC3          @ 0225E6E0
    .word    0x18283018          @ 0225E6E4
    .word    0x96A13796          @ 0225E6E8
    .word    0x050F0A05          @ 0225E6EC
    .word    0x9AB52F9A          @ 0225E6F0
    .word    0x07090E07          @ 0225E6F4
    .word    0x12362412          @ 0225E6F8
    .word    0x809B1B80          @ 0225E6FC
    .word    0xE23DDFE2          @ 0225E700
    .word    0xEB26CDEB          @ 0225E704
    .word    0x27694E27          @ 0225E708
    .word    0xB2CD7FB2          @ 0225E70C
    .hword   0xEA75              @ 0225E710
loc_0225E712:
    strb     r7, [r3, #0x16]          @ 0225E712 9f75
    asrs     r1, r1, #8               @ 0225E714 0912
    lsrs     r3, r3, #4               @ 0225E716 1b09
    adds     r3, r0, #6               @ 0225E718 831d
    strh     r6, [r3, #0x1c]          @ 0225E71A 9e83
    ldr      r4, [r5, r0]             @ 0225E71C 2c58
    cmp      r4, #0x74                @ 0225E71E 742c
    adds     r4, #0x1a                @ 0225E720 1a34
    subs     r6, r5, r0               @ 0225E722 2e1a
    adds     r6, #0x1b                @ 0225E724 1b36
    subs     r5, r5, r4               @ 0225E726 2d1b
    bgt      loc_0225E808             @ 0225E728 6edc
    ldr      r2, [r6, #0x68]          @ 0225E72A b26e
    push     {r1, r3, r4, r6}         @ 0225E72C 5ab4
    ldrh     r6, [r5, r3]             @ 0225E72E ee5a
    ldrh     r0, [r4, r6]             @ 0225E730 a05b
    adr      r0, #0x3ec               @ 0225E732 fba0
    adr      r4, #0x148               @ 0225E734 52a4
    strh     r6, [r6, r3]             @ 0225E736 f652
    strb     r3, [r7, #0x18]          @ 0225E738 3b76
    subs     r3, #0x4d                @ 0225E73A 4d3b
    .word    0xD661B7D6          @ 0225E73C
    .word    0xB3CE7DB3          @ 0225E740
    .word    0x297B5229          @ 0225E744
    .word    0xE33EDDE3          @ 0225E748
    .word    0x2F715E2F          @ 0225E74C
    .word    0x84971384          @ 0225E750
    .word    0x53F5A653          @ 0225E754
    .word    0xD168B9D1          @ 0225E758
    .word    0x00000000          @ 0225E75C
    .word    0xED2CC1ED          @ 0225E760
    .word    0x20604020          @ 0225E764
    .word    0xFC1FE3FC          @ 0225E768
    .word    0xB1C879B1          @ 0225E76C
    .word    0x5BEDB65B          @ 0225E770
    .word    0x6ABED46A          @ 0225E774
    .word    0xCB468DCB          @ 0225E778
    .word    0xBED967BE          @ 0225E77C
    .word    0x394B7239          @ 0225E780
    .word    0x4ADE944A          @ 0225E784
    .word    0x4CD4984C          @ 0225E788
    .word    0x58E8B058          @ 0225E78C
    .word    0xCF4A85CF          @ 0225E790
    .word    0xD06BBBD0          @ 0225E794
    .word    0xEF2AC5EF          @ 0225E798
    .word    0xAAE54FAA          @ 0225E79C
    .word    0xFB16EDFB          @ 0225E7A0
    .word    0x43C58643          @ 0225E7A4
    .word    0x4DD79A4D          @ 0225E7A8
    .word    0x33556633          @ 0225E7AC
    .word    0x85941185          @ 0225E7B0
    .word    0x45CF8A45          @ 0225E7B4
    .word    0xF910E9F9          @ 0225E7B8
    .word    0x02060402          @ 0225E7BC
    .word    0x7F81FE7F          @ 0225E7C0
    .word    0x50F0A050          @ 0225E7C4
    .word    0x3C44783C          @ 0225E7C8
    .word    0x9FBA259F          @ 0225E7CC
    .word    0xA8E34BA8          @ 0225E7D0
    .word    0x51F3A251          @ 0225E7D4
    .word    0xA3FE5DA3          @ 0225E7D8
    .word    0x40C08040          @ 0225E7DC
    .word    0x8F8A058F          @ 0225E7E0
    .word    0x92AD3F92          @ 0225E7E4
    .word    0x9DBC219D          @ 0225E7E8
    .word    0x38487038          @ 0225E7EC
    .word    0xF504F1F5          @ 0225E7F0
    .word    0xBCDF63BC          @ 0225E7F4
    .word    0xB6C177B6          @ 0225E7F8
    .word    0xDA75AFDA          @ 0225E7FC
    .word    0x21634221          @ 0225E800
    .word    0x10302010          @ 0225E804
loc_0225E808:
    b        loc_0225E40A             @ 0225E808 ffe5
    .hword   0xFF1A              @ 0225E80A
    .word    0xF30EFDF3          @ 0225E80C
    .word    0xD26DBFD2          @ 0225E810
    .word    0xCD4C81CD          @ 0225E814
    .word    0x0C14180C          @ 0225E818
    .word    0x13352613          @ 0225E81C
    .word    0xEC2FC3EC          @ 0225E820
    .word    0x5FE1BE5F          @ 0225E824
    .word    0x97A23597          @ 0225E828
    .word    0x44CC8844          @ 0225E82C
    .word    0x17392E17          @ 0225E830
    .word    0xC45793C4          @ 0225E834
    .word    0xA7F255A7          @ 0225E838
    .word    0x7E82FC7E          @ 0225E83C
    .word    0x3D477A3D          @ 0225E840
    .word    0x64ACC864          @ 0225E844
    .word    0x5DE7BA5D          @ 0225E848
    .word    0x192B3219          @ 0225E84C
    .word    0x7395E673          @ 0225E850
    .word    0x60A0C060          @ 0225E854
    .word    0x81981981          @ 0225E858
    .word    0x4FD19E4F          @ 0225E85C
    .word    0xDC7FA3DC          @ 0225E860
    .word    0x22664422          @ 0225E864
    .word    0x2A7E542A          @ 0225E868
    .word    0x90AB3B90          @ 0225E86C
    .word    0x88830B88          @ 0225E870
    .word    0x46CA8C46          @ 0225E874
    .word    0xEE29C7EE          @ 0225E878
    .word    0xB8D36BB8          @ 0225E87C
    .word    0x143C2814          @ 0225E880
    .word    0xDE79A7DE          @ 0225E884
    .word    0x5EE2BC5E          @ 0225E888
    .word    0x0B1D160B          @ 0225E88C
    .word    0xDB76ADDB          @ 0225E890
    .word    0xE03BDBE0          @ 0225E894

@ ======================================================================
@ sub_0225E898  [thumb]  addr=0x0225E898 size=0xC2  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225E898
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E898:
    .thumb
    str      r2, [r6, #0x40]          @ 0225E898 3264
    adds     r2, #0x56                @ 0225E89A 5632
    strb     r2, [r7, #0x10]          @ 0225E89C 3a74
    subs     r2, #0x4e                @ 0225E89E 4e3a
    asrs     r2, r1, #0x10            @ 0225E8A0 0a14
    lsrs     r6, r3, #8               @ 0225E8A2 1e0a
    str      r2, [sp, #0x124]         @ 0225E8A4 4992
    ldr      r1, [pc, #0x36c]         @ 0225E8A6 db49
    lsrs     r6, r0, #0x10            @ 0225E8A8 060c
    lsls     r2, r1, #0x18            @ 0225E8AA 0a06
    ldr      r0, [pc, #0x90]          @ 0225E8AC 2448
    movs     r4, #0x6c                @ 0225E8AE 6c24
    .word    0x5CE4B85C          @ 0225E8B0
    .word    0xC25D9FC2          @ 0225E8B4
    .word    0xD36EBDD3          @ 0225E8B8
    .word    0xACEF43AC          @ 0225E8BC
    .word    0x62A6C462          @ 0225E8C0
    .word    0x91A83991          @ 0225E8C4
loc_0225E8C8:
    adds     r1, #0x95                @ 0225E8C8 9531
    str      r5, [sp, #0x290]         @ 0225E8CA a495
    blo      sub_0225E898             @ 0225E8CC e4d3
    b        loc_0225E140             @ 0225E8CE 37e4
    .word    0x798BF279          @ 0225E8D0
    .word    0xE732D5E7          @ 0225E8D4
    .word    0xC8438BC8          @ 0225E8D8
    .word    0x37596E37          @ 0225E8DC
    .word    0x6DB7DA6D          @ 0225E8E0
    .word    0x8D8C018D          @ 0225E8E4
    .word    0xD564B1D5          @ 0225E8E8
    .word    0x4ED29C4E          @ 0225E8EC
    .word    0xA9E049A9          @ 0225E8F0
    .word    0x6CB4D86C          @ 0225E8F4
    .word    0x56FAAC56          @ 0225E8F8
    .word    0xF407F3F4          @ 0225E8FC
    .word    0xEA25CFEA          @ 0225E900
    .word    0x65AFCA65          @ 0225E904
    .word    0x7A8EF47A          @ 0225E908
    .word    0xAEE947AE          @ 0225E90C
    .word    0x08181008          @ 0225E910
    .word    0xBAD56FBA          @ 0225E914
    .word    0x7888F078          @ 0225E918
    .word    0x256F4A25          @ 0225E91C
    .word    0x2E725C2E          @ 0225E920
    .word    0x1C24381C          @ 0225E924
    .word    0xA6F157A6          @ 0225E928
    .word    0xB4C773B4          @ 0225E92C
    .word    0xC65197C6          @ 0225E930
    .word    0xE823CBE8          @ 0225E934
    .word    0xDD7CA1DD          @ 0225E938
    .word    0x749CE874          @ 0225E93C
    .word    0x1F213E1F          @ 0225E940
    .word    0x4BDD964B          @ 0225E944
    .word    0xBDDC61BD          @ 0225E948
    .word    0x8B860D8B          @ 0225E94C
    .word    0x8A850F8A          @ 0225E950
    .word    0x7090E070          @ 0225E954
    .hword   0x7C3E              @ 0225E958

@ ======================================================================
@ sub_0225E95A  [thumb]  addr=0x0225E95A size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E95A:
    .thumb
    subs     r6, #0x42                @ 0225E95A 423e
    strb     r5, [r6, #6]             @ 0225E95C b571

@ ======================================================================
@ sub_0225E95E  [thumb]  addr=0x0225E95E size=0x192  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225E95A
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E95E:
    .thumb
    push     {r2, r6, r7, lr}         @ 0225E95E c4b5
    ldm      r4!, {r1, r2, r5, r6}    @ 0225E960 66cc
    str      r2, [r5, #0x68]          @ 0225E962 aa66
    str      r0, [sp, #0x120]         @ 0225E964 4890
    ldr      r0, [pc, #0x360]         @ 0225E966 d848
    lsls     r3, r0, #0x18            @ 0225E968 0306
    lsls     r5, r0, #0xc             @ 0225E96A 0503
    bl       #0x1e55572               @ 0225E96C f6f701f6
    adds     r6, r1, #0               @ 0225E970 0e1c
    lsrs     r2, r2, #0x18            @ 0225E972 120e
    stm      r2!, {r0, r5, r6}        @ 0225E974 61c2
    str      r3, [r4, #0x18]          @ 0225E976 a361
    ldr      r5, [r6, #0x20]          @ 0225E978 356a
    adds     r5, #0x5f                @ 0225E97A 5f35
    add      r6, sp, #0x15c           @ 0225E97C 57ae
    ldrsb    r1, [r7, r7]             @ 0225E97E f957
    ldr      r1, [r7, #0x18]          @ 0225E980 b969
    cbnz     r0, #0x225e9ba           @ 0225E982 d0b9
    asrs     r6, r0, #0x1e            @ 0225E984 8617
    strh     r1, [r2, #0x34]          @ 0225E986 9186
    ldr      r1, [sp, #0x304]         @ 0225E988 c199
    stm      r1!, {r3, r4, r6}        @ 0225E98A 58c1
    subs     r2, #0x1d                @ 0225E98C 1d3a
    adds     r7, r4, #4               @ 0225E98E 271d
    movs     r7, #0x9e                @ 0225E990 9e27
    ldr      r6, [sp, #0x2e4]         @ 0225E992 b99e
    bls      sub_0225E95A             @ 0225E994 e1d9
    b        loc_0225EC0A             @ 0225E996 38e1
    .word    0xF813EBF8          @ 0225E998
    .word    0x98B32B98          @ 0225E99C
    .word    0x11332211          @ 0225E9A0
    .word    0x69BBD269          @ 0225E9A4
    .word    0xD970A9D9          @ 0225E9A8
    .word    0x8E89078E          @ 0225E9AC
    .word    0x94A73394          @ 0225E9B0
    .word    0x9BB62D9B          @ 0225E9B4
    .word    0x1E223C1E          @ 0225E9B8
    .word    0x87921587          @ 0225E9BC
    .word    0xE920C9E9          @ 0225E9C0
    .word    0xCE4987CE          @ 0225E9C4
    .word    0x55FFAA55          @ 0225E9C8
    .word    0x28785028          @ 0225E9CC
    .word    0xDF7AA5DF          @ 0225E9D0
    .word    0x8C8F038C          @ 0225E9D4
    .word    0xA1F859A1          @ 0225E9D8
    .word    0x89800989          @ 0225E9DC
    .word    0x0D171A0D          @ 0225E9E0
    .word    0xBFDA65BF          @ 0225E9E4
    .word    0xE631D7E6          @ 0225E9E8
    .word    0x42C68442          @ 0225E9EC
    .word    0x68B8D068          @ 0225E9F0
    .word    0x41C38241          @ 0225E9F4
    .word    0x99B02999          @ 0225E9F8
    .word    0x2D775A2D          @ 0225E9FC
    .word    0x0F111E0F          @ 0225EA00
    .hword   0x7BB0              @ 0225EA04
loc_0225EA06:
    sub      sp, #0x12c               @ 0225EA06 cbb0
    add      r0, sp, #0x150           @ 0225EA08 54a8
    strb     r4, [r7, r3]             @ 0225EA0A fc54
    ldr      r3, [r7, #0x58]          @ 0225EA0C bb6d
    cbnz     r6, #0x225ea86           @ 0225EA0E d6bb
    cmp      r4, #0x16                @ 0225EA10 162c
    asrs     r2, r7, #0x18            @ 0225EA12 3a16
    adr      r5, #0x318               @ 0225EA14 c6a5
    str      r3, [r4, #0x34]          @ 0225EA16 6363
    strh     r0, [r7, #0x26]          @ 0225EA18 f884
    ldrb     r4, [r7, #0x11]          @ 0225EA1A 7c7c
    ldr      r1, [sp, #0x3b8]         @ 0225EA1C ee99
    strb     r7, [r6, #0x1d]          @ 0225EA1E 7777
    ldrh     r6, [r6, #0x2e]          @ 0225EA20 f68d
    ldrb     r3, [r7, #0xd]           @ 0225EA22 7b7b
    lsrs     r7, r7, #0x17            @ 0225EA24 ff0d
    b.w      #0x25515d6               @ 0225EA26 f2f2d6bd
    .hword   0x6B6B              @ 0225EA2A
    .word    0x6F6FB1DE          @ 0225EA2C
    .word    0xC5C55491          @ 0225EA30
    .word    0x30305060          @ 0225EA34
    .word    0x01010302          @ 0225EA38
    .word    0x6767A9CE          @ 0225EA3C
    .word    0x2B2B7D56          @ 0225EA40
    .word    0xFEFE19E7          @ 0225EA44
    .word    0xD7D762B5          @ 0225EA48
    .word    0xABABE64D          @ 0225EA4C
    .word    0x76769AEC          @ 0225EA50
    .word    0xCACA458F          @ 0225EA54
    .word    0x82829D1F          @ 0225EA58
    .word    0xC9C94089          @ 0225EA5C
    .word    0x7D7D87FA          @ 0225EA60
    .word    0xFAFA15EF          @ 0225EA64
    .word    0x5959EBB2          @ 0225EA68
    .word    0x4747C98E          @ 0225EA6C
    .word    0xF0F00BFB          @ 0225EA70
    .word    0xADADEC41          @ 0225EA74
    .word    0xD4D467B3          @ 0225EA78
    .word    0xA2A2FD5F          @ 0225EA7C
    .word    0xAFAFEA45          @ 0225EA80
    .word    0x9C9CBF23          @ 0225EA84
    .word    0xA4A4F753          @ 0225EA88
    .word    0x727296E4          @ 0225EA8C
    .word    0xC0C05B9B          @ 0225EA90
    .word    0xB7B7C275          @ 0225EA94
loc_0225EA98:
    adds     r1, r4, #3               @ 0225EA98 e11c
    ldc2l    p14, c10, [sp, #0xf4]!   @ 0225EA9A fdfd3dae
    str      r3, [sp, #0x24c]         @ 0225EA9E 9393
    ldr      r4, [r1, #0x24]          @ 0225EAA0 4c6a
    movs     r6, #0x26                @ 0225EAA2 2626
    ldrh     r4, [r5, r1]             @ 0225EAA4 6c5a
    adds     r6, #0x36                @ 0225EAA6 3636
    adcs     r6, r7                   @ 0225EAA8 7e41
    subs     r7, #0x3f                @ 0225EAAA 3f3f
    lsls     r5, r6, #0xb             @ 0225EAAC f502
    .hword   0xF7F7              @ 0225EAAE
    .word    0xCCCC4F83          @ 0225EAB0
    .word    0x34345C68          @ 0225EAB4
    .word    0xA5A5F451          @ 0225EAB8
    .word    0xE5E534D1          @ 0225EABC
    .word    0xF1F108F9          @ 0225EAC0
    .word    0x717193E2          @ 0225EAC4
    .word    0xD8D873AB          @ 0225EAC8
    .word    0x31315362          @ 0225EACC
    .word    0x15153F2A          @ 0225EAD0
    .word    0x04040C08          @ 0225EAD4
    .word    0xC7C75295          @ 0225EAD8
    .word    0x23236546          @ 0225EADC
    .word    0xC3C35E9D          @ 0225EAE0
    .word    0x18182830          @ 0225EAE4
    .word    0x9696A137          @ 0225EAE8
    .word    0x05050F0A          @ 0225EAEC

@ ======================================================================
@ sub_0225EAF0  [thumb]  addr=0x0225EAF0 size=0x26E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225EAF0:
    .thumb
    push     {r0, r1, r2, r3, r5, lr} @ 0225EAF0 2fb5
    ldr      r2, [sp, #0x268]         @ 0225EAF2 9a9a
    lsrs     r6, r1, #4               @ 0225EAF4 0e09
    lsls     r7, r0, #0x1c            @ 0225EAF6 0707
    adds     r6, #0x24                @ 0225EAF8 2436
    asrs     r2, r2, #8               @ 0225EAFA 1212
    ldr      r3, [sp, #0x6c]          @ 0225EAFC 1b9b
    strh     r0, [r0, #4]             @ 0225EAFE 8080
    subs     r5, #0xdf                @ 0225EB00 df3d
    b        loc_0225F0CA             @ 0225EB02 e2e2
    .word    0xEBEB26CD          @ 0225EB04
    .word    0x2727694E          @ 0225EB08
    .word    0xB2B2CD7F          @ 0225EB0C
    .word    0x75759FEA          @ 0225EB10
    .word    0x09091B12          @ 0225EB14
    .word    0x83839E1D          @ 0225EB18
    .word    0x2C2C7458          @ 0225EB1C
    .word    0x1A1A2E34          @ 0225EB20
    .word    0x1B1B2D36          @ 0225EB24
    .word    0x6E6EB2DC          @ 0225EB28
    .word    0x5A5AEEB4          @ 0225EB2C
    .word    0xA0A0FB5B          @ 0225EB30
    .word    0x5252F6A4          @ 0225EB34
    .word    0x3B3B4D76          @ 0225EB38
    .word    0xD6D661B7          @ 0225EB3C
    .word    0xB3B3CE7D          @ 0225EB40
    .word    0x29297B52          @ 0225EB44
    .word    0xE3E33EDD          @ 0225EB48
    .word    0x2F2F715E          @ 0225EB4C
    .word    0x84849713          @ 0225EB50
    .word    0x5353F5A6          @ 0225EB54
    .word    0xD1D168B9          @ 0225EB58
    .word    0x00000000          @ 0225EB5C
    .word    0xEDED2CC1          @ 0225EB60
    .word    0x20206040          @ 0225EB64
    .word    0xFCFC1FE3          @ 0225EB68
    .word    0xB1B1C879          @ 0225EB6C
    .word    0x5B5BEDB6          @ 0225EB70
    .word    0x6A6ABED4          @ 0225EB74
    .word    0xCBCB468D          @ 0225EB78
    .word    0xBEBED967          @ 0225EB7C
    .word    0x39394B72          @ 0225EB80
    .word    0x4A4ADE94          @ 0225EB84
    .word    0x4C4CD498          @ 0225EB88
    .word    0x5858E8B0          @ 0225EB8C
    .word    0xCFCF4A85          @ 0225EB90
    .word    0xD0D06BBB          @ 0225EB94
    .word    0xEFEF2AC5          @ 0225EB98
    .word    0xAAAAE54F          @ 0225EB9C
    .word    0xFBFB16ED          @ 0225EBA0
    .word    0x4343C586          @ 0225EBA4
    .word    0x4D4DD79A          @ 0225EBA8
    .word    0x33335566          @ 0225EBAC
    .word    0x85859411          @ 0225EBB0
    .word    0x4545CF8A          @ 0225EBB4
    .word    0xF9F910E9          @ 0225EBB8
    .word    0x02020604          @ 0225EBBC
    .word    0x7F7F81FE          @ 0225EBC0
    .word    0x5050F0A0          @ 0225EBC4
    .word    0x3C3C4478          @ 0225EBC8
    .word    0x9F9FBA25          @ 0225EBCC
    .word    0xA8A8E34B          @ 0225EBD0
    .word    0x5151F3A2          @ 0225EBD4
    .word    0xA3A3FE5D          @ 0225EBD8
    .word    0x4040C080          @ 0225EBDC
    .word    0x8F8F8A05          @ 0225EBE0
    .word    0x9292AD3F          @ 0225EBE4
    .word    0x9D9DBC21          @ 0225EBE8
    .word    0x38384870          @ 0225EBEC
    .word    0xF5F504F1          @ 0225EBF0
    .word    0xBCBCDF63          @ 0225EBF4
    .word    0xB6B6C177          @ 0225EBF8
    .word    0xDADA75AF          @ 0225EBFC
    .word    0x21216342          @ 0225EC00
    .word    0x10103020          @ 0225EC04
    .word    0xFFFF1AE5          @ 0225EC08
    .word    0xF3F30EFD          @ 0225EC0C
    .word    0xD2D26DBF          @ 0225EC10
    .word    0xCDCD4C81          @ 0225EC14
    .word    0x0C0C1418          @ 0225EC18
    .word    0x13133526          @ 0225EC1C
    .word    0xECEC2FC3          @ 0225EC20
    .word    0x5F5FE1BE          @ 0225EC24
    .word    0x9797A235          @ 0225EC28
    .word    0x4444CC88          @ 0225EC2C
    .word    0x1717392E          @ 0225EC30
    .word    0xC4C45793          @ 0225EC34
    .word    0xA7A7F255          @ 0225EC38
    .word    0x7E7E82FC          @ 0225EC3C
    .word    0x3D3D477A          @ 0225EC40
    .word    0x6464ACC8          @ 0225EC44
    .word    0x5D5DE7BA          @ 0225EC48
    .word    0x19192B32          @ 0225EC4C
    .word    0x737395E6          @ 0225EC50
    .word    0x6060A0C0          @ 0225EC54
    .word    0x81819819          @ 0225EC58
    .word    0x4F4FD19E          @ 0225EC5C
    .word    0xDCDC7FA3          @ 0225EC60
    .word    0x22226644          @ 0225EC64
    .word    0x2A2A7E54          @ 0225EC68
    .word    0x9090AB3B          @ 0225EC6C
    .word    0x8888830B          @ 0225EC70
    .word    0x4646CA8C          @ 0225EC74
    .word    0xEEEE29C7          @ 0225EC78
    .word    0xB8B8D36B          @ 0225EC7C
    .word    0x14143C28          @ 0225EC80
    .word    0xDEDE79A7          @ 0225EC84
loc_0225EC88:
    b        loc_0225F204             @ 0225EC88 bce2
    .hword   0x5E5E              @ 0225EC8A
    .word    0x0B0B1D16          @ 0225EC8C
    .word    0xDBDB76AD          @ 0225EC90
    .word    0xE0E03BDB          @ 0225EC94
    .word    0x32325664          @ 0225EC98
    .word    0x3A3A4E74          @ 0225EC9C
    .word    0x0A0A1E14          @ 0225ECA0
    .word    0x4949DB92          @ 0225ECA4
    .word    0x06060A0C          @ 0225ECA8 | HW: VRAM
    .word    0x24246C48          @ 0225ECAC
    .word    0x5C5CE4B8          @ 0225ECB0
    .word    0xC2C25D9F          @ 0225ECB4
    .word    0xD3D36EBD          @ 0225ECB8
    .word    0xACACEF43          @ 0225ECBC
    .word    0x6262A6C4          @ 0225ECC0
    .word    0x9191A839          @ 0225ECC4
    .word    0x9595A431          @ 0225ECC8
    .word    0xE4E437D3          @ 0225ECCC
    .word    0x79798BF2          @ 0225ECD0
    .word    0xE7E732D5          @ 0225ECD4
    .word    0xC8C8438B          @ 0225ECD8
    .word    0x3737596E          @ 0225ECDC
    .word    0x6D6DB7DA          @ 0225ECE0
    .word    0x8D8D8C01          @ 0225ECE4
    .word    0xD5D564B1          @ 0225ECE8
    .word    0x4E4ED29C          @ 0225ECEC
    .word    0xA9A9E049          @ 0225ECF0
    .word    0x6C6CB4D8          @ 0225ECF4
    .word    0x5656FAAC          @ 0225ECF8
    .word    0xF4F407F3          @ 0225ECFC
    .word    0xEAEA25CF          @ 0225ED00
    .word    0x6565AFCA          @ 0225ED04
    .word    0x7A7A8EF4          @ 0225ED08
    .word    0xAEAEE947          @ 0225ED0C
    .word    0x08081810          @ 0225ED10
    .word    0xBABAD56F          @ 0225ED14
    .word    0x787888F0          @ 0225ED18
    .word    0x25256F4A          @ 0225ED1C
    .word    0x2E2E725C          @ 0225ED20
    .word    0x1C1C2438          @ 0225ED24
    .word    0xA6A6F157          @ 0225ED28
    .word    0xB4B4C773          @ 0225ED2C
    .word    0xC6C65197          @ 0225ED30
    .word    0xE8E823CB          @ 0225ED34
    .word    0xDDDD7CA1          @ 0225ED38
    .word    0x74749CE8          @ 0225ED3C
    .word    0x1F1F213E          @ 0225ED40
    .word    0x4B4BDD96          @ 0225ED44
    .word    0xBDBDDC61          @ 0225ED48
    .word    0x8B8B860D          @ 0225ED4C
    .word    0x8A8A850F          @ 0225ED50
    .word    0x707090E0          @ 0225ED54
    .word    0x3E3E427C          @ 0225ED58
    .hword   0xC471              @ 0225ED5C

@ ======================================================================
@ sub_0225ED5E  [thumb]  addr=0x0225ED5E size=0x3FE  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225ED5E:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225ED5E b5b5
    add      r2, sp, #0x330           @ 0225ED60 ccaa
    str      r6, [r4, #0x64]          @ 0225ED62 6666
    bhi      loc_0225EC88             @ 0225ED64 90d8
    ldr      r0, [pc, #0x120]         @ 0225ED66 4848
    lsls     r6, r0, #0x14            @ 0225ED68 0605
    lsls     r3, r0, #0xc             @ 0225ED6A 0303
    lsls     r7, r6, #7               @ 0225ED6C f701
    .hword   0xF6F6              @ 0225ED6E
    .word    0x0E0E121C          @ 0225ED70
    .word    0x6161A3C2          @ 0225ED74
    .word    0x35355F6A          @ 0225ED78
    .word    0x5757F9AE          @ 0225ED7C
    .word    0xB9B9D069          @ 0225ED80
    .word    0x86869117          @ 0225ED84
    .word    0xC1C15899          @ 0225ED88
    .word    0x1D1D273A          @ 0225ED8C
    .word    0x9E9EB927          @ 0225ED90
    .word    0xE1E138D9          @ 0225ED94
    .word    0xF8F813EB          @ 0225ED98
    .word    0x9898B32B          @ 0225ED9C
    .word    0x11113322          @ 0225EDA0
    .word    0x6969BBD2          @ 0225EDA4
    .word    0xD9D970A9          @ 0225EDA8
    .word    0x8E8E8907          @ 0225EDAC
    .word    0x9494A733          @ 0225EDB0
    .word    0x9B9BB62D          @ 0225EDB4
    .word    0x1E1E223C          @ 0225EDB8
    .word    0x87879215          @ 0225EDBC
    .word    0xE9E920C9          @ 0225EDC0
    .word    0xCECE4987          @ 0225EDC4
    .word    0x5555FFAA          @ 0225EDC8
    .word    0x28287850          @ 0225EDCC
    .word    0xDFDF7AA5          @ 0225EDD0
    .word    0x8C8C8F03          @ 0225EDD4
    .word    0xA1A1F859          @ 0225EDD8
    .word    0x89898009          @ 0225EDDC
    .word    0x0D0D171A          @ 0225EDE0
    .word    0xBFBFDA65          @ 0225EDE4
    .word    0xE6E631D7          @ 0225EDE8
    .word    0x4242C684          @ 0225EDEC
    .word    0x6868B8D0          @ 0225EDF0
    .word    0x4141C382          @ 0225EDF4
    .word    0x9999B029          @ 0225EDF8
    .word    0x2D2D775A          @ 0225EDFC
    .word    0x0F0F111E          @ 0225EE00
    .word    0xB0B0CB7B          @ 0225EE04
    .word    0x5454FCA8          @ 0225EE08
    .word    0xBBBBD66D          @ 0225EE0C
    .word    0x16163A2C          @ 0225EE10
    .word    0x63636363          @ 0225EE14
    .word    0x7C7C7C7C          @ 0225EE18
    .word    0x77777777          @ 0225EE1C
    .word    0x7B7B7B7B          @ 0225EE20
    .word    0xF2F2F2F2          @ 0225EE24
    .word    0x6B6B6B6B          @ 0225EE28
    .word    0x6F6F6F6F          @ 0225EE2C
    .word    0xC5C5C5C5          @ 0225EE30
    .word    0x30303030          @ 0225EE34
    .word    0x01010101          @ 0225EE38
    .word    0x67676767          @ 0225EE3C
    .word    0x2B2B2B2B          @ 0225EE40
    .word    0xFEFEFEFE          @ 0225EE44
    .word    0xD7D7D7D7          @ 0225EE48
    .word    0xABABABAB          @ 0225EE4C
    .word    0x76767676          @ 0225EE50
    .word    0xCACACACA          @ 0225EE54
    .word    0x82828282          @ 0225EE58
    .word    0xC9C9C9C9          @ 0225EE5C
    .word    0x7D7D7D7D          @ 0225EE60
    .word    0xFAFAFAFA          @ 0225EE64
    .word    0x59595959          @ 0225EE68
    .word    0x47474747          @ 0225EE6C
    .word    0xF0F0F0F0          @ 0225EE70
    .word    0xADADADAD          @ 0225EE74
    .word    0xD4D4D4D4          @ 0225EE78
    .word    0xA2A2A2A2          @ 0225EE7C
    .word    0xAFAFAFAF          @ 0225EE80
    .word    0x9C9C9C9C          @ 0225EE84
    .word    0xA4A4A4A4          @ 0225EE88
    .word    0x72727272          @ 0225EE8C
    .hword   0xC0C0              @ 0225EE90
loc_0225EE92:
    stm      r0!, {r6, r7}            @ 0225EE92 c0c0
    .word    0xB7B7B7B7          @ 0225EE94
    .word    0xFDFDFDFD          @ 0225EE98
    .word    0x93939393          @ 0225EE9C
    .word    0x26262626          @ 0225EEA0
    .word    0x36363636          @ 0225EEA4
    .word    0x3F3F3F3F          @ 0225EEA8
    .word    0xF7F7F7F7          @ 0225EEAC
    .word    0xCCCCCCCC          @ 0225EEB0
    .word    0x34343434          @ 0225EEB4
    .word    0xA5A5A5A5          @ 0225EEB8
    .word    0xE5E5E5E5          @ 0225EEBC
    .word    0xF1F1F1F1          @ 0225EEC0
    .word    0x71717171          @ 0225EEC4
    .word    0xD8D8D8D8          @ 0225EEC8
    .word    0x31313131          @ 0225EECC
    .word    0x15151515          @ 0225EED0
    .word    0x04040404          @ 0225EED4
    .word    0xC7C7C7C7          @ 0225EED8
    .word    0x23232323          @ 0225EEDC
    .word    0xC3C3C3C3          @ 0225EEE0
    .word    0x18181818          @ 0225EEE4
    .word    0x96969696          @ 0225EEE8
    .word    0x05050505          @ 0225EEEC
    .word    0x9A9A9A9A          @ 0225EEF0
    .word    0x07070707          @ 0225EEF4
    .word    0x12121212          @ 0225EEF8
    .word    0x80808080          @ 0225EEFC
    .word    0xE2E2E2E2          @ 0225EF00
    .word    0xEBEBEBEB          @ 0225EF04
    .word    0x27272727          @ 0225EF08
    .word    0xB2B2B2B2          @ 0225EF0C
    .word    0x75757575          @ 0225EF10
    .word    0x09090909          @ 0225EF14
    .word    0x83838383          @ 0225EF18
    .word    0x2C2C2C2C          @ 0225EF1C
    .word    0x1A1A1A1A          @ 0225EF20
    .word    0x1B1B1B1B          @ 0225EF24
    .word    0x6E6E6E6E          @ 0225EF28
    .word    0x5A5A5A5A          @ 0225EF2C
    .word    0xA0A0A0A0          @ 0225EF30
    .word    0x52525252          @ 0225EF34
    .word    0x3B3B3B3B          @ 0225EF38
    .word    0xD6D6D6D6          @ 0225EF3C
    .word    0xB3B3B3B3          @ 0225EF40
    .word    0x29292929          @ 0225EF44
    .word    0xE3E3E3E3          @ 0225EF48
    .word    0x2F2F2F2F          @ 0225EF4C
    .word    0x84848484          @ 0225EF50
    .word    0x53535353          @ 0225EF54
    .word    0xD1D1D1D1          @ 0225EF58
    .word    0x00000000          @ 0225EF5C
    .word    0xEDEDEDED          @ 0225EF60
    .word    0x20202020          @ 0225EF64
    .word    0xFCFCFCFC          @ 0225EF68
    .word    0xB1B1B1B1          @ 0225EF6C
    .word    0x5B5B5B5B          @ 0225EF70
    .word    0x6A6A6A6A          @ 0225EF74
    .word    0xCBCBCBCB          @ 0225EF78
    .word    0xBEBEBEBE          @ 0225EF7C
    .word    0x39393939          @ 0225EF80
    .word    0x4A4A4A4A          @ 0225EF84
    .word    0x4C4C4C4C          @ 0225EF88
    .word    0x58585858          @ 0225EF8C
    .word    0xCFCFCFCF          @ 0225EF90
    .word    0xD0D0D0D0          @ 0225EF94
    .word    0xEFEFEFEF          @ 0225EF98
    .word    0xAAAAAAAA          @ 0225EF9C
    .word    0xFBFBFBFB          @ 0225EFA0
    .word    0x43434343          @ 0225EFA4
    .word    0x4D4D4D4D          @ 0225EFA8
    .word    0x33333333          @ 0225EFAC
    .word    0x85858585          @ 0225EFB0
    .word    0x45454545          @ 0225EFB4
    .word    0xF9F9F9F9          @ 0225EFB8
    .word    0x02020202          @ 0225EFBC
    .word    0x7F7F7F7F          @ 0225EFC0
    .word    0x50505050          @ 0225EFC4
    .word    0x3C3C3C3C          @ 0225EFC8
    .word    0x9F9F9F9F          @ 0225EFCC
    .word    0xA8A8A8A8          @ 0225EFD0
    .word    0x51515151          @ 0225EFD4
    .word    0xA3A3A3A3          @ 0225EFD8
    .word    0x40404040          @ 0225EFDC
    .word    0x8F8F8F8F          @ 0225EFE0
    .word    0x92929292          @ 0225EFE4
    .word    0x9D9D9D9D          @ 0225EFE8
    .word    0x38383838          @ 0225EFEC
    .word    0xF5F5F5F5          @ 0225EFF0
    .word    0xBCBCBCBC          @ 0225EFF4
    .word    0xB6B6B6B6          @ 0225EFF8
    .word    0xDADADADA          @ 0225EFFC
    .word    0x21212121          @ 0225F000
    .word    0x10101010          @ 0225F004
    .word    0xFFFFFFFF          @ 0225F008
    .word    0xF3F3F3F3          @ 0225F00C
    .word    0xD2D2D2D2          @ 0225F010
    .word    0xCDCDCDCD          @ 0225F014
    .word    0x0C0C0C0C          @ 0225F018
    .word    0x13131313          @ 0225F01C
    .word    0xECECECEC          @ 0225F020
    .word    0x5F5F5F5F          @ 0225F024
    .word    0x97979797          @ 0225F028
    .word    0x44444444          @ 0225F02C
    .word    0x17171717          @ 0225F030
    .word    0xC4C4C4C4          @ 0225F034
    .word    0xA7A7A7A7          @ 0225F038
    .word    0x7E7E7E7E          @ 0225F03C
    .word    0x3D3D3D3D          @ 0225F040
    .word    0x64646464          @ 0225F044
    .word    0x5D5D5D5D          @ 0225F048
    .word    0x19191919          @ 0225F04C
    .word    0x73737373          @ 0225F050
    .word    0x60606060          @ 0225F054
    .word    0x81818181          @ 0225F058
    .word    0x4F4F4F4F          @ 0225F05C
    .word    0xDCDCDCDC          @ 0225F060
    .word    0x22222222          @ 0225F064
    .word    0x2A2A2A2A          @ 0225F068
    .word    0x90909090          @ 0225F06C
    .word    0x88888888          @ 0225F070
    .word    0x46464646          @ 0225F074
    .word    0xEEEEEEEE          @ 0225F078
    .word    0xB8B8B8B8          @ 0225F07C
    .word    0x14141414          @ 0225F080
    .word    0xDEDEDEDE          @ 0225F084
    .word    0x5E5E5E5E          @ 0225F088
    .word    0x0B0B0B0B          @ 0225F08C
    .word    0xDBDBDBDB          @ 0225F090
    .word    0xE0E0E0E0          @ 0225F094
    .word    0x32323232          @ 0225F098
    .word    0x3A3A3A3A          @ 0225F09C
    .word    0x0A0A0A0A          @ 0225F0A0
    .word    0x49494949          @ 0225F0A4
    .word    0x06060606          @ 0225F0A8 | HW: VRAM
    .word    0x24242424          @ 0225F0AC
    .word    0x5C5C5C5C          @ 0225F0B0
    .word    0xC2C2C2C2          @ 0225F0B4
    .word    0xD3D3D3D3          @ 0225F0B8
    .word    0xACACACAC          @ 0225F0BC
    .word    0x62626262          @ 0225F0C0
    .word    0x91919191          @ 0225F0C4
    .hword   0x9595              @ 0225F0C8
loc_0225F0CA:
    str      r5, [sp, #0x254]         @ 0225F0CA 9595
    b        loc_0225EA98             @ 0225F0CC e4e4
    .hword   0xE4E4              @ 0225F0CE
    .word    0x79797979          @ 0225F0D0
    .word    0xE7E7E7E7          @ 0225F0D4
    .word    0xC8C8C8C8          @ 0225F0D8
    .word    0x37373737          @ 0225F0DC
    .word    0x6D6D6D6D          @ 0225F0E0
    .word    0x8D8D8D8D          @ 0225F0E4
    .word    0xD5D5D5D5          @ 0225F0E8
    .word    0x4E4E4E4E          @ 0225F0EC
    .word    0xA9A9A9A9          @ 0225F0F0
    .word    0x6C6C6C6C          @ 0225F0F4
    .word    0x56565656          @ 0225F0F8
    .word    0xF4F4F4F4          @ 0225F0FC
    .word    0xEAEAEAEA          @ 0225F100
    .word    0x65656565          @ 0225F104
    .word    0x7A7A7A7A          @ 0225F108
    .word    0xAEAEAEAE          @ 0225F10C
    .word    0x08080808          @ 0225F110
    .word    0xBABABABA          @ 0225F114
    .word    0x78787878          @ 0225F118
    .word    0x25252525          @ 0225F11C
    .word    0x2E2E2E2E          @ 0225F120
    .word    0x1C1C1C1C          @ 0225F124
    .word    0xA6A6A6A6          @ 0225F128
    .word    0xB4B4B4B4          @ 0225F12C
    .word    0xC6C6C6C6          @ 0225F130
    .word    0xE8E8E8E8          @ 0225F134
    .word    0xDDDDDDDD          @ 0225F138
    .word    0x74747474          @ 0225F13C
    .word    0x1F1F1F1F          @ 0225F140
    .word    0x4B4B4B4B          @ 0225F144
    .word    0xBDBDBDBD          @ 0225F148
    .word    0x8B8B8B8B          @ 0225F14C
    .word    0x8A8A8A8A          @ 0225F150
    .word    0x70707070          @ 0225F154
    .word    0x3E3E3E3E          @ 0225F158

@ ======================================================================
@ sub_0225F15C  [thumb]  addr=0x0225F15C size=0x2  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F15C:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225F15C b5b5

@ ======================================================================
@ sub_0225F15E  [thumb]  addr=0x0225F15E size=0xF4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F15E:
    .thumb
    push     {r0, r2, r4, r5, r7, lr} @ 0225F15E b5b5
    str      r6, [r4, #0x64]          @ 0225F160 6666
    str      r6, [r4, #0x64]          @ 0225F162 6666
    ldr      r0, [pc, #0x120]         @ 0225F164 4848
    ldr      r0, [pc, #0x120]         @ 0225F166 4848
    lsls     r3, r0, #0xc             @ 0225F168 0303
    lsls     r3, r0, #0xc             @ 0225F16A 0303
    bl       #0x1d55f5c               @ 0225F16C f6f6f6f6
    lsrs     r6, r1, #0x18            @ 0225F170 0e0e
    lsrs     r6, r1, #0x18            @ 0225F172 0e0e
    str      r1, [r4, #0x14]          @ 0225F174 6161
    str      r1, [r4, #0x14]          @ 0225F176 6161
    adds     r5, #0x35                @ 0225F178 3535
    adds     r5, #0x35                @ 0225F17A 3535
    ldrsb    r7, [r2, r5]             @ 0225F17C 5757
    ldrsb    r7, [r2, r5]             @ 0225F17E 5757
    cbnz     r1, #0x225f1b2           @ 0225F180 b9b9
    cbnz     r1, #0x225f1b4           @ 0225F182 b9b9
    strh     r6, [r0, #0x34]          @ 0225F184 8686
    strh     r6, [r0, #0x34]          @ 0225F186 8686
    stm      r1!, {r0, r6, r7}        @ 0225F188 c1c1
    stm      r1!, {r0, r6, r7}        @ 0225F18A c1c1
    adds     r5, r3, #4               @ 0225F18C 1d1d
    adds     r5, r3, #4               @ 0225F18E 1d1d
    ldr      r6, [sp, #0x278]         @ 0225F190 9e9e
    ldr      r6, [sp, #0x278]         @ 0225F192 9e9e
    b        loc_0225F55A             @ 0225F194 e1e1
    .hword   0xE1E1              @ 0225F196
    .word    0xF8F8F8F8          @ 0225F198
    .word    0x98989898          @ 0225F19C
    .word    0x11111111          @ 0225F1A0
    .word    0x69696969          @ 0225F1A4
    .word    0xD9D9D9D9          @ 0225F1A8
    .word    0x8E8E8E8E          @ 0225F1AC
    .word    0x94949494          @ 0225F1B0
    .word    0x9B9B9B9B          @ 0225F1B4
    .word    0x1E1E1E1E          @ 0225F1B8
    .word    0x87878787          @ 0225F1BC
    .word    0xE9E9E9E9          @ 0225F1C0
    .word    0xCECECECE          @ 0225F1C4
    .word    0x55555555          @ 0225F1C8
    .word    0x28282828          @ 0225F1CC
    .word    0xDFDFDFDF          @ 0225F1D0
    .word    0x8C8C8C8C          @ 0225F1D4
    .word    0xA1A1A1A1          @ 0225F1D8
    .word    0x89898989          @ 0225F1DC
    .word    0x0D0D0D0D          @ 0225F1E0
    .word    0xBFBFBFBF          @ 0225F1E4
    .word    0xE6E6E6E6          @ 0225F1E8
    .word    0x42424242          @ 0225F1EC
    .word    0x68686868          @ 0225F1F0
    .word    0x41414141          @ 0225F1F4
    .word    0x99999999          @ 0225F1F8
    .word    0x2D2D2D2D          @ 0225F1FC
    .word    0x0F0F0F0F          @ 0225F200
loc_0225F204:
    sub      sp, #0xc0                @ 0225F204 b0b0
loc_0225F206:
    sub      sp, #0xc0                @ 0225F206 b0b0
    strb     r4, [r2, r1]             @ 0225F208 5454
    strb     r4, [r2, r1]             @ 0225F20A 5454
    cbnz     r3, #0x225f27e           @ 0225F20C bbbb
    cbnz     r3, #0x225f280           @ 0225F20E bbbb
    asrs     r6, r2, #0x18            @ 0225F210 1616
    asrs     r6, r2, #0x18            @ 0225F212 1616
    adr      r7, #0x140               @ 0225F214 50a7
    str      r4, [r6, r7]             @ 0225F216 f451
    str      r3, [r2, #0x54]          @ 0225F218 5365
    ldrb     r1, [r0, #0x19]          @ 0225F21A 417e
    adr      r4, #0x30c               @ 0225F21C c3a4
    subs     r7, r2, r0               @ 0225F21E 171a
    ldrsh    r6, [r2, r2]             @ 0225F220 965e
    subs     r2, #0x27                @ 0225F222 273a
    ldr      r3, [r1, #0x3c]          @ 0225F224 cb6b
    subs     r3, #0xab                @ 0225F226 ab3b
    cmp      sb, lr                   @ 0225F228 f145
    subs     r5, r3, #6               @ 0225F22A 9d1f
    ldr      r3, [r5, r2]             @ 0225F22C ab58
    add      r4, sp, #0x3e8           @ 0225F22E faac
    lsls     r3, r2, #0xe             @ 0225F230 9303
    ldr      r3, [pc, #0x38c]         @ 0225F232 e34b
    .word    0x2030FA55          @ 0225F234
    .word    0xAD766DF6          @ 0225F238
    .word    0x88CC7691          @ 0225F23C
    .word    0xF5024C25          @ 0225F240
    .word    0x4FE5D7FC          @ 0225F244
    .word    0xC52ACBD7          @ 0225F248
    .word    0x26354480          @ 0225F24C
    .hword   0xA38F              @ 0225F250

@ ======================================================================
@ sub_0225F252  [thumb]  addr=0x0225F252 size=0x312  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F252:
    .thumb
    push     {r1, r5, r6, lr}         @ 0225F252 62b5
    ldrh     r1, [r1, r1]             @ 0225F254 495a
    udf      #0xb1                    @ 0225F256 b1de
    subs     r7, r4, r5               @ 0225F258 671b
    movs     r5, #0xba                @ 0225F25A ba25
    lsrs     r0, r3, #0x1a            @ 0225F25C 980e
    cmp      sl, sp                   @ 0225F25E ea45
    stm      r0!, {r0, r5, r6, r7}    @ 0225F260 e1c0
    ldrb     r6, [r7, r7]             @ 0225F262 fe5d
    strb     r2, [r0, #0x14]          @ 0225F264 0275
    stm      r3!, {r0, r1, r2, r3, r5} @ 0225F266 2fc3
    beq.w    #0x2271504               @ 0225F268 12f04c81
    str      r7, [sp, #0x28c]         @ 0225F26C a397
    ldrh     r6, [r0, #0x2a]          @ 0225F26E 468d
    vst4.32  {d22[1], d24[1], d26[1], d28[1]}, [r6:0x40], r3 @ 0225F270 c6f9d36b
    ldrsh    r7, [r4, r7]             @ 0225F274 e75f
    lsls     r7, r1, #0xe             @ 0225F276 8f03
    ldr      r4, [sp, #0x254]         @ 0225F278 959c
    asrs     r2, r2, #0x16            @ 0225F27A 9215
    ldrb     r3, [r5, #0xb]           @ 0225F27C eb7a
    iteet    vs                       @ 0225F27E 6dbf
    ldr      r2, [r3, r7]             @ 0225F280 da59
    str      r5, [sp, #0x148]         @ 0225F282 5295
    strh     r5, [r5, #0x18]          @ 0225F284 2d83
    bmi      loc_0225F206             @ 0225F286 bed4
    movs     r1, #0xd3                @ 0225F288 d321
    ldr      r4, [r6, r1]             @ 0225F28A 7458
    ldr      r1, [r5, #0x10]          @ 0225F28C 2969
    ldr      r1, [pc, #0x380]         @ 0225F28E e049
    ldm      r0!, {r2, r6}            @ 0225F290 44c8
    ldrh     r1, [r1, #0x36]          @ 0225F292 c98e
    ldrh     r2, [r5, #0xa]           @ 0225F294 6a89
    strb     r2, [r0, #0x17]          @ 0225F296 c275
    ldrb     r0, [r7, #5]             @ 0225F298 7879
    eor      lr, lr, #0x3ac00         @ 0225F29A 8ef46b3e
    ldr      r1, [sp, #0x160]         @ 0225F29E 5899
    strb     r5, [r3, #7]             @ 0225F2A0 dd71
    movs     r7, #0xb9                @ 0225F2A2 b927
    ldr      r7, [pc, #0x2d8]         @ 0225F2A4 b64f
    bkpt     #0xe1                    @ 0225F2A6 e1be
    .word    0xF088AD17          @ 0225F2A8
    .word    0xC920AC66          @ 0225F2AC
    .word    0x7DCE3AB4          @ 0225F2B0
    .word    0x63DF4A18          @ 0225F2B4
    .word    0xE51A3182          @ 0225F2B8
    .word    0x97513360          @ 0225F2BC
    .word    0x62537F45          @ 0225F2C0
    .word    0xB16477E0          @ 0225F2C4
    .word    0xBB6BAE84          @ 0225F2C8
    .word    0xFE81A01C          @ 0225F2CC
    .word    0xF9082B94          @ 0225F2D0
    .word    0x70486858          @ 0225F2D4
    .word    0x8F45FD19          @ 0225F2D8
    .word    0x94DE6C87          @ 0225F2DC
    .word    0x527BF8B7          @ 0225F2E0
    .word    0xAB73D323          @ 0225F2E4
    .word    0x724B02E2          @ 0225F2E8
    .word    0xE31F8F57          @ 0225F2EC
    .word    0x6655AB2A          @ 0225F2F0
    .word    0xB2EB2807          @ 0225F2F4
    .word    0x2FB5C203          @ 0225F2F8
    .word    0x86C57B9A          @ 0225F2FC
    .word    0xD33708A5          @ 0225F300
    .word    0x302887F2          @ 0225F304
    .word    0x23BFA5B2          @ 0225F308
    .word    0x02036ABA          @ 0225F30C
    .word    0xED16825C          @ 0225F310
    .word    0x8ACF1C2B          @ 0225F314
    .word    0xA779B492          @ 0225F318
    .word    0xF307F2F0          @ 0225F31C
    .word    0x4E69E2A1          @ 0225F320
    .word    0x65DAF4CD          @ 0225F324
    .word    0x0605BED5          @ 0225F328 | HW: VRAM
    .word    0xD134621F          @ 0225F32C
    .word    0xC4A6FE8A          @ 0225F330
    .word    0x342E539D          @ 0225F334
    .word    0xA2F355A0          @ 0225F338
    .word    0x058AE132          @ 0225F33C
    .word    0xA4F6EB75          @ 0225F340
    .word    0x0B83EC39          @ 0225F344
    .word    0x4060EFAA          @ 0225F348
    .word    0x5E719F06          @ 0225F34C
    .word    0xBD6E1051          @ 0225F350
    .word    0x3E218AF9          @ 0225F354
    .word    0x96DD063D          @ 0225F358
    .word    0xDD3E05AE          @ 0225F35C
    .word    0x4DE6BD46          @ 0225F360
    .word    0x91548DB5          @ 0225F364
    .word    0x71C45D05          @ 0225F368
    .word    0x0406D46F          @ 0225F36C
    .word    0x605015FF          @ 0225F370
    .word    0x1998FB24          @ 0225F374
    .word    0xD6BDE997          @ 0225F378
    .word    0x894043CC          @ 0225F37C
    .word    0x67D99E77          @ 0225F380
    .word    0xB0E842BD          @ 0225F384
    .word    0x07898B88          @ 0225F388
    .word    0xE7195B38          @ 0225F38C
    .word    0x79C8EEDB          @ 0225F390
    .word    0xA17C0A47          @ 0225F394
    .word    0x7C420FE9          @ 0225F398
    .word    0xF8841EC9          @ 0225F39C
    .word    0x00000000          @ 0225F3A0
    .word    0x09808683          @ 0225F3A4
    .word    0x322BED48          @ 0225F3A8
    .word    0x1E1170AC          @ 0225F3AC
    .word    0x6C5A724E          @ 0225F3B0
    .word    0xFD0EFFFB          @ 0225F3B4
    .word    0x0F853856          @ 0225F3B8
    .word    0x3DAED51E          @ 0225F3BC
    .word    0x362D3927          @ 0225F3C0
    .word    0x0A0FD964          @ 0225F3C4
    .word    0x685CA621          @ 0225F3C8
    .word    0x9B5B54D1          @ 0225F3CC
    .word    0x24362E3A          @ 0225F3D0
    .word    0x0C0A67B1          @ 0225F3D4
    .word    0x9357E70F          @ 0225F3D8
    .word    0xB4EE96D2          @ 0225F3DC
    .word    0x1B9B919E          @ 0225F3E0
    .word    0x80C0C54F          @ 0225F3E4
    .word    0x61DC20A2          @ 0225F3E8
    .word    0x5A774B69          @ 0225F3EC
    .word    0x1C121A16          @ 0225F3F0
    .word    0xE293BA0A          @ 0225F3F4
    .word    0xC0A02AE5          @ 0225F3F8
    .word    0x3C22E043          @ 0225F3FC
    .word    0x121B171D          @ 0225F400
    .word    0x0E090D0B          @ 0225F404
    .word    0xF28BC7AD          @ 0225F408
    .word    0x2DB6A8B9          @ 0225F40C
    .word    0x141EA9C8          @ 0225F410
    .word    0x57F11985          @ 0225F414
    .word    0xAF75074C          @ 0225F418
    .word    0xEE99DDBB          @ 0225F41C
    .word    0xA37F60FD          @ 0225F420
    .word    0xF701269F          @ 0225F424
    .word    0x5C72F5BC          @ 0225F428
    .word    0x44663BC5          @ 0225F42C
    .word    0x5BFB7E34          @ 0225F430
    .word    0x8B432976          @ 0225F434
    .word    0xCB23C6DC          @ 0225F438
    .word    0xB6EDFC68          @ 0225F43C
    .word    0xB8E4F163          @ 0225F440
    .word    0xD731DCCA          @ 0225F444
    .word    0x42638510          @ 0225F448
    .word    0x13972240          @ 0225F44C
    .word    0x84C61120          @ 0225F450
    .word    0x854A247D          @ 0225F454
    .word    0xD2BB3DF8          @ 0225F458
    .word    0xAEF93211          @ 0225F45C
    .word    0xC729A16D          @ 0225F460
    .word    0x1D9E2F4B          @ 0225F464
    .word    0xDCB230F3          @ 0225F468
    .word    0x0D8652EC          @ 0225F46C
    .word    0x77C1E3D0          @ 0225F470
    .word    0x2BB3166C          @ 0225F474
    .word    0xA970B999          @ 0225F478
    .word    0x119448FA          @ 0225F47C
    .word    0x47E96422          @ 0225F480
    .word    0xA8FC8CC4          @ 0225F484
    .word    0xA0F03F1A          @ 0225F488
    .word    0x567D2CD8          @ 0225F48C
    .word    0x223390EF          @ 0225F490
    .word    0x87494EC7          @ 0225F494
    .word    0xD938D1C1          @ 0225F498
    .word    0x8CCAA2FE          @ 0225F49C
    .word    0x98D40B36          @ 0225F4A0
    .word    0xA6F581CF          @ 0225F4A4
    .word    0xA57ADE28          @ 0225F4A8
    .word    0xDAB78E26          @ 0225F4AC
    .word    0x3FADBFA4          @ 0225F4B0
    .word    0x2C3A9DE4          @ 0225F4B4
    .word    0x5078920D          @ 0225F4B8
    .word    0x6A5FCC9B          @ 0225F4BC
    .word    0x547E4662          @ 0225F4C0
    .word    0xF68D13C2          @ 0225F4C4
    .word    0x90D8B8E8          @ 0225F4C8
    .word    0x2E39F75E          @ 0225F4CC
    .word    0x82C3AFF5          @ 0225F4D0
    .word    0x9F5D80BE          @ 0225F4D4
    .word    0x69D0937C          @ 0225F4D8
    .word    0x6FD52DA9          @ 0225F4DC
    .word    0xCF2512B3          @ 0225F4E0
    .word    0xC8AC993B          @ 0225F4E4
    .word    0x10187DA7          @ 0225F4E8
    .word    0xE89C636E          @ 0225F4EC
    .word    0xDB3BBB7B          @ 0225F4F0
    .word    0xCD267809          @ 0225F4F4
    .word    0x6E5918F4          @ 0225F4F8
    .word    0xEC9AB701          @ 0225F4FC
    .word    0x834F9AA8          @ 0225F500
    .word    0xE6956E65          @ 0225F504
    .word    0xAAFFE67E          @ 0225F508
    .word    0x21BCCF08          @ 0225F50C
    .word    0xEF15E8E6          @ 0225F510
    .word    0xBAE79BD9          @ 0225F514
    .word    0x4A6F36CE          @ 0225F518
    .word    0xEA9F09D4          @ 0225F51C
    .word    0x29B07CD6          @ 0225F520
    .word    0x31A4B2AF          @ 0225F524
    .word    0x2A3F2331          @ 0225F528
    .word    0xC6A59430          @ 0225F52C
    .word    0x35A266C0          @ 0225F530
    .word    0x744EBC37          @ 0225F534
    .word    0xFC82CAA6          @ 0225F538
    .word    0xE090D0B0          @ 0225F53C
    .word    0x33A7D815          @ 0225F540
    .word    0xF104984A          @ 0225F544
    .word    0x41ECDAF7          @ 0225F548
    .word    0x7FCD500E          @ 0225F54C
    .word    0x1791F62F          @ 0225F550
    .word    0x764DD68D          @ 0225F554
    .hword   0xB04D              @ 0225F558
loc_0225F55A:
    mvns     r7, r5                   @ 0225F55A ef43
    ldr      r5, [pc, #0x150]         @ 0225F55C 544d
    ldm      r4!, {r1, r3, r5, r7}    @ 0225F55E aacc
    lsls     r7, r3, #0x13            @ 0225F560 df04
    b        loc_0225EE92             @ 0225F562 96e4

@ ======================================================================
@ sub_0225F564  [thumb]  addr=0x0225F564 size=0x194  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F564:
    .thumb
    push     {r0, r1, r5, r6, r7, lr} @ 0225F564 e3b5
    ldr      r6, [sp, #0x344]         @ 0225F566 d19e
    ldrh     r3, [r3]                 @ 0225F568 1b88
    ldr      r4, [pc, #0x1a8]         @ 0225F56A 6a4c
    subs     r0, r7, #6               @ 0225F56C b81f
    stm      r1!, {r2, r3, r5}        @ 0225F56E 2cc1
    str      r7, [r7, r5]             @ 0225F570 7f51
    mov      r5, ip                   @ 0225F572 6546
    and.w    sp, r4, lr, lsr #5       @ 0225F574 04ea5e9d
    adds     r5, #0x5d                @ 0225F578 5d35
    lsls     r4, r1, #6               @ 0225F57A 8c01
    strb     r3, [r6, #0x11]          @ 0225F57C 7374
    .hword   0xFA87              @ 0225F57E
    .word    0xFB0B412E          @ 0225F580
    .word    0xB3671D5A          @ 0225F584
    .word    0x92DBD252          @ 0225F588
    .word    0xE9105633          @ 0225F58C
    .word    0x6DD64713          @ 0225F590
    .word    0x9AD7618C          @ 0225F594
    .word    0x37A10C7A          @ 0225F598
    .word    0x59F8148E          @ 0225F59C
    .word    0xEB133C89          @ 0225F5A0
    .word    0xCEA927EE          @ 0225F5A4
    .word    0xB761C935          @ 0225F5A8
    .word    0xE11CE5ED          @ 0225F5AC
    .word    0x7A47B13C          @ 0225F5B0
    .word    0x9CD2DF59          @ 0225F5B4
    .word    0x55F2733F          @ 0225F5B8
    .word    0x1814CE79          @ 0225F5BC
    .word    0x73C737BF          @ 0225F5C0
    .word    0x53F7CDEA          @ 0225F5C4
    .word    0x5FFDAA5B          @ 0225F5C8
    .word    0xDF3D6F14          @ 0225F5CC
    .word    0x7844DB86          @ 0225F5D0
    .word    0xCAAFF381          @ 0225F5D4
    .word    0xB968C43E          @ 0225F5D8
    .word    0x3824342C          @ 0225F5DC
    .word    0xC2A3405F          @ 0225F5E0
    .word    0x161DC372          @ 0225F5E4
    .word    0xBCE2250C          @ 0225F5E8
    .word    0x283C498B          @ 0225F5EC
    .word    0xFF0D9541          @ 0225F5F0
    .word    0x39A80171          @ 0225F5F4
    .word    0x080CB3DE          @ 0225F5F8
    .word    0xD8B4E49C          @ 0225F5FC
    .word    0x6456C190          @ 0225F600
    .word    0x7BCB8461          @ 0225F604
    .word    0xD532B670          @ 0225F608
    .word    0x486C5C74          @ 0225F60C
    .word    0xD0B85742          @ 0225F610
    .word    0x5051F4A7          @ 0225F614
    .word    0x537E4165          @ 0225F618
    .word    0xC31A17A4          @ 0225F61C
    .word    0x963A275E          @ 0225F620
    .word    0xCB3BAB6B          @ 0225F624
    .word    0xF11F9D45          @ 0225F628
    .word    0xABACFA58          @ 0225F62C
    .word    0x934BE303          @ 0225F630
    .word    0x552030FA          @ 0225F634
    .word    0xF6AD766D          @ 0225F638
    .word    0x9188CC76          @ 0225F63C
    .word    0x25F5024C          @ 0225F640
    .word    0xFC4FE5D7          @ 0225F644
    .word    0xD7C52ACB          @ 0225F648
    .word    0x80263544          @ 0225F64C
    .word    0x8FB562A3          @ 0225F650
    .word    0x49DEB15A          @ 0225F654
    .word    0x6725BA1B          @ 0225F658
    .word    0x9845EA0E          @ 0225F65C
    .word    0xE15DFEC0          @ 0225F660
    .word    0x02C32F75          @ 0225F664
    .word    0x12814CF0          @ 0225F668
    .word    0xA38D4697          @ 0225F66C
    .word    0xC66BD3F9          @ 0225F670
    .word    0xE7038F5F          @ 0225F674
    .word    0x9515929C          @ 0225F678
    .word    0xEBBF6D7A          @ 0225F67C
    .word    0xDA955259          @ 0225F680
    .word    0x2DD4BE83          @ 0225F684
    .word    0xD3587421          @ 0225F688
    .word    0x2949E069          @ 0225F68C
    .word    0x448EC9C8          @ 0225F690
    .word    0x6A75C289          @ 0225F694
    .word    0x78F48E79          @ 0225F698
    .word    0x6B99583E          @ 0225F69C
    .word    0xDD27B971          @ 0225F6A0
    .word    0xB6BEE14F          @ 0225F6A4
    .word    0x17F088AD          @ 0225F6A8
    .word    0x66C920AC          @ 0225F6AC
    .word    0xB47DCE3A          @ 0225F6B0
    .word    0x1863DF4A          @ 0225F6B4
    .word    0x82E51A31          @ 0225F6B8
    .word    0x60975133          @ 0225F6BC
    .word    0x4562537F          @ 0225F6C0
    .word    0xE0B16477          @ 0225F6C4
    .word    0x84BB6BAE          @ 0225F6C8
    .word    0x1CFE81A0          @ 0225F6CC
    .word    0x94F9082B          @ 0225F6D0
    .word    0x58704868          @ 0225F6D4
    .word    0x198F45FD          @ 0225F6D8
    .word    0x8794DE6C          @ 0225F6DC
    .word    0xB7527BF8          @ 0225F6E0
    .word    0x23AB73D3          @ 0225F6E4
    .word    0xE2724B02          @ 0225F6E8
    .word    0x57E31F8F          @ 0225F6EC
    .word    0x2A6655AB          @ 0225F6F0
    .word    0x07B2EB28          @ 0225F6F4

@ ======================================================================
@ sub_0225F6F8  [thumb]  addr=0x0225F6F8 size=0x6E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F6F8:
    .thumb
    push     {r1, r6, r7, lr}         @ 0225F6F8 c2b5
    lsls     r7, r5, #0xc             @ 0225F6FA 2f03
    stm      r5!, {r0, r1, r3, r4, r5, r6} @ 0225F6FC 7bc5
    ldr      r2, [sp, #0x218]         @ 0225F6FE 869a
    adds     r7, #8                   @ 0225F700 0837
    adr      r5, #0x34c               @ 0225F702 d3a5
    cmp      r0, #0x87                @ 0225F704 8728
    b.w      #0x2490654               @ 0225F706 30f2a5bf
    .hword   0xB223              @ 0225F70A
    .word    0xBA02036A          @ 0225F70C
    .word    0x5CED1682          @ 0225F710
    .word    0x2B8ACF1C          @ 0225F714
    .word    0x92A779B4          @ 0225F718
    .word    0xF0F307F2          @ 0225F71C
    .word    0xA14E69E2          @ 0225F720
    .word    0xCD65DAF4          @ 0225F724
    .word    0xD50605BE          @ 0225F728
    .word    0x1FD13462          @ 0225F72C
    .word    0x8AC4A6FE          @ 0225F730
    .word    0x9D342E53          @ 0225F734
    .word    0xA0A2F355          @ 0225F738
    .word    0x32058AE1          @ 0225F73C
    .word    0x75A4F6EB          @ 0225F740
    .word    0x390B83EC          @ 0225F744
    .word    0xAA4060EF          @ 0225F748
    .word    0x065E719F          @ 0225F74C | HW: VRAM
    .word    0x51BD6E10          @ 0225F750
    .word    0xF93E218A          @ 0225F754
    .word    0x3D96DD06          @ 0225F758
    .word    0xAEDD3E05          @ 0225F75C
    .word    0x464DE6BD          @ 0225F760
    .hword   0x548D              @ 0225F764

@ ======================================================================
@ sub_0225F766  [thumb]  addr=0x0225F766 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F766:
    .thumb
    push     {r0, r4, r7, lr}         @ 0225F766 91b5
    stm      r4!, {r0, r2, r3, r4, r6} @ 0225F768 5dc4
    lsls     r1, r6, #0x15            @ 0225F76A 7105
    lsls     r4, r2, #0x1b            @ 0225F76C d406
    ldr      r4, [r0, #0x70]          @ 0225F76E 046f
    str      r5, [r2, r0]             @ 0225F770 1550

