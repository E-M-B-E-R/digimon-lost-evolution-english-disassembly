@ FILE 068_format_020BFCB0.s  addr=0x020BFCB0-0x020C59A0  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ format_020BFCB0  [arm]  addr=0x020BFCB0 size=0x60  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020CA338, sub_020B8E74, format_020BFCB0, format_020C80DC
@   - Called from 1 known site(s)
@ ======================================================================
format_020BFCB0:
    .arm
    mov      r0, r5                   @ 020BFCB0 0500a0e1
    bl       sub_020CA338             @ 020BFCB4 9f2900eb
    ldr      r1, [r4, #0x20]          @ 020BFCB8 201094e5
    ldr      r2, [r4, #0x2c]          @ 020BFCBC 2c2094e5
    lsl      r1, r1, #0x10            @ 020BFCC0 0118a0e1
    lsl      r2, r2, #0x10            @ 020BFCC4 0228a0e1
    mov      r3, r8                   @ 020BFCC8 0830a0e1
    asr      r1, r1, #0x10            @ 020BFCCC 4118a0e1
    asr      r2, r2, #0x10            @ 020BFCD0 4228a0e1
    bl       sub_020B8E74             @ 020BFCD4 66e4ffeb
    add      r1, r5, #1               @ 020BFCD8 011085e2
    ldr      r2, [r4, #0x8c]          @ 020BFCDC 8c2094e5
    lsl      r1, r1, #0x10            @ 020BFCE0 0118a0e1
    add      r2, r2, r5, lsl #2       @ 020BFCE4 052182e0
    asr      r5, r1, #0x10            @ 020BFCE8 4158a0e1
    str      r0, [r2, #0x124]         @ 020BFCEC 240182e5
    cmp      r5, #2                   @ 020BFCF0 020055e3
    blt      format_020BFCB0          @ 020BFCF4 edffffba
    mov      r0, r4                   @ 020BFCF8 0400a0e1
    mov      r1, #1                   @ 020BFCFC 0110a0e3
    bl       format_020C80DC          @ 020BFD00 f52000eb
    mov      r6, #1                   @ 020BFD04 0160a0e3
    mvn      r5, #0                   @ 020BFD08 0050e0e3
    mov      sb, #0                   @ 020BFD0C 0090a0e3

@ ======================================================================
@ sub_020BFD10  [arm]  addr=0x020BFD10 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA2EC, sub_020C8144, sub_0208927C, sub_020892A4, sub_020BFD10, obj_destroy, thunk_020CA2DC, sub_020B806C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFD10:
    .arm
    lsl      r0, r8, #1               @ 020BFD10 8800a0e1
    bl       sub_020CA2EC             @ 020BFD14 742900eb
    mov      r2, r0                   @ 020BFD18 0020a0e1
    mov      r0, r4                   @ 020BFD1C 0400a0e1
    mov      r1, r6                   @ 020BFD20 0610a0e1
    bl       sub_020C8144             @ 020BFD24 062100eb
    ldr      r2, [r4, #0x8c]          @ 020BFD28 8c2094e5
    mov      r1, sb                   @ 020BFD2C 0910a0e1
    ldr      sl, [r2]                 @ 020BFD30 00a092e5
    lsl      r2, r8, #4               @ 020BFD34 0822a0e1
    str      r5, [sp]                 @ 020BFD38 00508de5
    str      r0, [sp, #4]             @ 020BFD3C 04008de5
    mov      r0, sl                   @ 020BFD40 0a00a0e1
    mov      r3, sb                   @ 020BFD44 0930a0e1
    bl       sub_0208927C             @ 020BFD48 4b25ffeb
    mov      r0, sl                   @ 020BFD4C 0a00a0e1
    bl       sub_020892A4             @ 020BFD50 5325ffeb
    add      r0, r8, #1               @ 020BFD54 010088e2
    lsl      r0, r0, #0x10            @ 020BFD58 0008a0e1
    asr      r8, r0, #0x10            @ 020BFD5C 4088a0e1
    cmp      r8, #5                   @ 020BFD60 050058e3
    blt      sub_020BFD10             @ 020BFD64 e9ffffba
    ldr      r0, [r4, #0x8c]          @ 020BFD68 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020BFD6C d40190e5
    tst      r0, #1                   @ 020BFD70 010010e3
    movne    sb, #0x13                @ 020BFD74 1390a013
    bne      loc_020BFDB4             @ 020BFD78 0d00001a
    tst      r0, #2                   @ 020BFD7C 020010e3
    bne      loc_020BFD8C             @ 020BFD80 0100001a
    tst      r0, #4                   @ 020BFD84 040010e3
    beq      loc_020BFD94             @ 020BFD88 0100000a
loc_020BFD8C:
    mov      sb, #0x15                @ 020BFD8C 1590a0e3
    b        loc_020BFDB4             @ 020BFD90 070000ea
loc_020BFD94:
    tst      r0, #8                   @ 020BFD94 080010e3
    movne    sb, #0x16                @ 020BFD98 1690a013
    bne      loc_020BFDB4             @ 020BFD9C 0400001a
    tst      r0, #0x10                @ 020BFDA0 100010e3
    bne      loc_020BFDB0             @ 020BFDA4 0100001a
    tst      r0, #0x20                @ 020BFDA8 200010e3
    beq      loc_020BFDB4             @ 020BFDAC 0000000a
loc_020BFDB0:
    mov      sb, #0x14                @ 020BFDB0 1490a0e3
loc_020BFDB4:
    cmp      sb, #0                   @ 020BFDB4 000059e3
    beq      loc_020BFE04             @ 020BFDB8 1100000a
    lsl      r0, sb, #1               @ 020BFDBC 8900a0e1
    bl       sub_020CA2EC             @ 020BFDC0 492900eb
    ldr      r1, [r4, #0x8c]          @ 020BFDC4 8c1094e5
    mov      r5, r0                   @ 020BFDC8 0050a0e1
    ldr      r0, [r1, #0x3c]          @ 020BFDCC 3c0091e5
    bl       obj_destroy              @ 020BFDD0 f313ffeb
    mov      r0, #5                   @ 020BFDD4 0500a0e3
    bl       thunk_020CA2DC           @ 020BFDD8 3f2900eb
    mov      r3, r5                   @ 020BFDDC 0530a0e1
    ldr      r1, [r4, #0x20]          @ 020BFDE0 201094e5
    ldr      r2, [r4, #0x2c]          @ 020BFDE4 2c2094e5
    lsl      r1, r1, #0x10            @ 020BFDE8 0118a0e1
    asr      r1, r1, #0x10            @ 020BFDEC 4118a0e1
    lsl      r2, r2, #0x10            @ 020BFDF0 0228a0e1
    asr      r2, r2, #0x10            @ 020BFDF4 4228a0e1
    bl       sub_020B806C             @ 020BFDF8 9be0ffeb
    ldr      r1, [r4, #0x8c]          @ 020BFDFC 8c1094e5
    str      r0, [r1, #0x3c]          @ 020BFE00 3c0081e5
loc_020BFE04:
    ldr      r1, [r4, #0x8c]          @ 020BFE04 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BFE08 d40191e5
    tst      r0, #0x40                @ 020BFE0C 400010e3
    beq      loc_020BFE20             @ 020BFE10 0200000a
    ldr      r0, [r1, #0x3c]          @ 020BFE14 3c0091e5
    mov      r1, #2                   @ 020BFE18 0210a0e3
    bl       obj_flags_set            @ 020BFE1C 9814ffeb
loc_020BFE20:
    ldr      r2, [r4, #0x8c]          @ 020BFE20 8c2094e5
    mov      r0, r4                   @ 020BFE24 0400a0e1
    add      r1, r2, #0x200           @ 020BFE28 021c82e2
    ldrsh    r3, [r1, #0x1a]          @ 020BFE2C fa31d1e1
    ldr      r2, [r2, #0x1cc]         @ 020BFE30 cc2192e5
    mov      r1, r7                   @ 020BFE34 0710a0e1
    bl       sub_020BFF0C             @ 020BFE38 330000eb
    add      sp, sp, #8               @ 020BFE3C 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BFE40 f087bde8
    .word    0xE59FC000          @ 020BFE44
    .word    0xE12FFF1C          @ 020BFE48
    .word    0x02079140          @ 020BFE4C | func pointer -> task_get_current

@ ======================================================================
@ sub_020BFE50  [arm]  addr=0x020BFE50 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BFE50:
    .arm
    push     {r3, r4, r5, lr}         @ 020BFE50 38402de9
    bl       task_get_current         @ 020BFE54 b9e4feeb
    mov      r4, r0                   @ 020BFE58 0040a0e1
    mov      r5, #0                   @ 020BFE5C 0050a0e3

@ ======================================================================
@ sub_020BFE60  [arm]  addr=0x020BFE60 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BFE60, resource_ref_release, sub_020C6B4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFE60:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020BFE60 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020BFE64 050190e7
    bl       sub_020B8308             @ 020BFE68 26e1ffeb
    add      r0, r5, #1               @ 020BFE6C 010085e2
    lsl      r0, r0, #0x10            @ 020BFE70 0008a0e1
    asr      r5, r0, #0x10            @ 020BFE74 4058a0e1
    cmp      r5, #4                   @ 020BFE78 040055e3
    blt      sub_020BFE60             @ 020BFE7C f7ffffba
    mov      r5, #0                   @ 020BFE80 0050a0e3
    mov      r0, r5                   @ 020BFE84 0500a0e1
    bl       resource_ref_release     @ 020BFE88 c523ffeb
    mov      r0, #3                   @ 020BFE8C 0300a0e3
    bl       resource_ref_release     @ 020BFE90 c323ffeb
    mov      r0, r4                   @ 020BFE94 0400a0e1
    mov      r1, #1                   @ 020BFE98 0110a0e3
    bl       sub_020C6B4C             @ 020BFE9C 2a1b00eb

@ ======================================================================
@ sub_020BFEA0  [arm]  addr=0x020BFEA0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8E68, sub_020BFEA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFEA0:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020BFEA0 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020BFEA4 050180e0
    ldr      r0, [r0, #0xf4]          @ 020BFEA8 f40090e5
    bl       thunk_020B8E68           @ 020BFEAC ede3ffeb
    add      r0, r5, #1               @ 020BFEB0 010085e2
    lsl      r0, r0, #0x10            @ 020BFEB4 0008a0e1
    asr      r5, r0, #0x10            @ 020BFEB8 4058a0e1
    cmp      r5, #2                   @ 020BFEBC 020055e3
    blt      sub_020BFEA0             @ 020BFEC0 f6ffffba
    mov      r5, #0                   @ 020BFEC4 0050a0e3

@ ======================================================================
@ sub_020BFEC8  [arm]  addr=0x020BFEC8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8F48, sub_020BFEC8, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFEC8:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020BFEC8 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020BFECC 050180e0
    ldr      r0, [r0, #0x124]         @ 020BFED0 240190e5
    bl       thunk_020B8F48           @ 020BFED4 1be4ffeb
    add      r0, r5, #1               @ 020BFED8 010085e2
    lsl      r0, r0, #0x10            @ 020BFEDC 0008a0e1
    asr      r5, r0, #0x10            @ 020BFEE0 4058a0e1
    cmp      r5, #2                   @ 020BFEE4 020055e3
    blt      sub_020BFEC8             @ 020BFEE8 f6ffffba
    mov      r5, #1                   @ 020BFEEC 0150a0e3
    mov      r0, r4                   @ 020BFEF0 0400a0e1
    mov      r1, r5                   @ 020BFEF4 0510a0e1
    bl       sub_020C7EFC             @ 020BFEF8 ff1f00eb
    mov      r0, r4                   @ 020BFEFC 0400a0e1
    mov      r1, r5                   @ 020BFF00 0510a0e1
    bl       sub_020C812C             @ 020BFF04 882000eb
    pop      {r3, r4, r5, pc}         @ 020BFF08 3880bde8

@ ======================================================================
@ sub_020BFF0C  [arm]  addr=0x020BFF0C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BFF0C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BFF0C f84f2de9
    sub      sp, sp, #0x38            @ 020BFF10 38d04de2
    mov      r4, #0                   @ 020BFF14 0040a0e3
    mov      sl, r0                   @ 020BFF18 00a0a0e1
    mov      r7, r1                   @ 020BFF1C 0170a0e1
    mov      r5, r2                   @ 020BFF20 0250a0e1
    mov      fp, r3                   @ 020BFF24 03b0a0e1
    mov      r6, r4                   @ 020BFF28 0460a0e1

@ ======================================================================
@ sub_020BFF2C  [arm]  addr=0x020BFF2C size=0x180  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020BFF2C, sub_0208927C, sub_020892A4, sub_020B8598, sub_020C7B44, sub_020C00AC, sub_020B8650
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFF2C:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BFF2C 8c009ae5
    add      r0, r0, r6, lsl #2       @ 020BFF30 060180e0
    ldr      r0, [r0, #4]             @ 020BFF34 040090e5
    bl       sub_020892D0             @ 020BFF38 e424ffeb
    add      r0, r6, #1               @ 020BFF3C 010086e2
    lsl      r0, r0, #0x10            @ 020BFF40 0008a0e1
    asr      r6, r0, #0x10            @ 020BFF44 4068a0e1
    cmp      r6, #3                   @ 020BFF48 030056e3
    blt      sub_020BFF2C             @ 020BFF4C f6ffffba
    cmp      r7, #0                   @ 020BFF50 000057e3
    bne      loc_020BFF64             @ 020BFF54 0200001a
    cmp      r5, #0                   @ 020BFF58 000055e3
    addeq    sp, sp, #0x38            @ 020BFF5C 38d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BFF60 f88fbd08
loc_020BFF64:
    cmp      r7, #1                   @ 020BFF64 010057e3
    bne      loc_020BFF78             @ 020BFF68 0200001a
    cmn      fp, #1                   @ 020BFF6C 01007be3
    addeq    sp, sp, #0x38            @ 020BFF70 38d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BFF74 f88fbd08
loc_020BFF78:
    cmp      r7, #0                   @ 020BFF78 000057e3
    ldrsheq  fp, [r5, #0xc]           @ 020BFF7C fcb0d501
    cmp      r7, #0                   @ 020BFF80 000057e3
    bne      loc_020C0174             @ 020BFF84 7a00001a
    ldr      r0, [sl, #0x8c]          @ 020BFF88 8c009ae5
    mvn      r8, #0                   @ 020BFF8C 0080e0e3
    ldr      r7, [r0, #0xc]           @ 020BFF90 0c7090e5
    mov      r1, r4                   @ 020BFF94 0410a0e1
    mov      r0, r7                   @ 020BFF98 0700a0e1
    mov      r2, r4                   @ 020BFF9C 0420a0e1
    mov      r3, r4                   @ 020BFFA0 0430a0e1
    str      r8, [sp]                 @ 020BFFA4 00808de5
    add      r6, r5, #0xe             @ 020BFFA8 0e6085e2
    str      r6, [sp, #4]             @ 020BFFAC 04608de5
    bl       sub_0208927C             @ 020BFFB0 b124ffeb
    mov      r0, r7                   @ 020BFFB4 0700a0e1
    bl       sub_020892A4             @ 020BFFB8 b924ffeb
    mov      r7, #8                   @ 020BFFBC 0870a0e3
    str      r7, [sp]                 @ 020BFFC0 00708de5
    str      r4, [sp, #4]             @ 020BFFC4 04408de5
    ldr      r0, [sl, #0x8c]          @ 020BFFC8 8c009ae5
    mov      r6, #0x10                @ 020BFFCC 1060a0e3
    ldrsb    r1, [r5, #0x3c]          @ 020BFFD0 dc13d5e1
    ldr      r0, [r0, #4]             @ 020BFFD4 040090e5
    mov      r2, r6                   @ 020BFFD8 0620a0e1
    mov      r3, r4                   @ 020BFFDC 0430a0e1
    bl       sub_020B8598             @ 020BFFE0 6ce1ffeb
    str      r7, [sp]                 @ 020BFFE4 00708de5
    str      r4, [sp, #4]             @ 020BFFE8 04408de5
    ldr      r0, [sl, #0x8c]          @ 020BFFEC 8c009ae5
    ldrsb    r1, [r5, #0x3d]          @ 020BFFF0 dd13d5e1
    ldr      r0, [r0, #4]             @ 020BFFF4 040090e5
    mov      r2, r6                   @ 020BFFF8 0620a0e1
    mov      r3, r6                   @ 020BFFFC 0630a0e1
    bl       sub_020B8598             @ 020C0000 64e1ffeb
    str      r7, [sp]                 @ 020C0004 00708de5
    str      r4, [sp, #4]             @ 020C0008 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C000C 8c009ae5
    ldrsh    r1, [r5, #0x30]          @ 020C0010 f013d5e1
    ldr      r0, [r0, #4]             @ 020C0014 040090e5
    mov      r2, r6                   @ 020C0018 0620a0e1
    mov      r3, #0x20                @ 020C001C 2030a0e3
    bl       sub_020B8598             @ 020C0020 5ce1ffeb
    str      r7, [sp]                 @ 020C0024 00708de5
    str      r4, [sp, #4]             @ 020C0028 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C002C 8c009ae5
    ldrsh    r1, [r5, #0x32]          @ 020C0030 f213d5e1
    ldr      r0, [r0, #4]             @ 020C0034 040090e5
    mov      r2, r6                   @ 020C0038 0620a0e1
    mov      r3, #0x30                @ 020C003C 3030a0e3
    bl       sub_020B8598             @ 020C0040 54e1ffeb
    str      r7, [sp]                 @ 020C0044 00708de5
    str      r4, [sp, #4]             @ 020C0048 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C004C 8c009ae5
    ldrsh    r1, [r5, #0x34]          @ 020C0050 f413d5e1
    ldr      r0, [r0, #4]             @ 020C0054 040090e5
    mov      r2, r6                   @ 020C0058 0620a0e1
    mov      r3, #0x40                @ 020C005C 4030a0e3
    bl       sub_020B8598             @ 020C0060 4ce1ffeb
    mov      r0, r5                   @ 020C0064 0500a0e1
    add      r1, sp, #8               @ 020C0068 08108de2
    bl       sub_020C7B44             @ 020C006C b41e00eb
    ldrsh    r1, [sp, #0x12]          @ 020C0070 f211dde1
    ldrsh    r0, [sp, #0x14]          @ 020C0074 f401dde1
    add      r0, r1, r0               @ 020C0078 000081e0
    lsl      r0, r0, #0x10            @ 020C007C 0008a0e1
    asr      r1, r0, #0x10            @ 020C0080 4018a0e1
    cmp      r1, #0                   @ 020C0084 000051e3
    ble      sub_020C00AC             @ 020C0088 070000da
    add      r0, r8, #0x3e8           @ 020C008C fa0f88e2
    cmp      r1, r0                   @ 020C0090 000051e1
    movge    r1, r0                   @ 020C0094 0010a0a1
    ldr      r0, [sl, #0x8c]          @ 020C0098 8c009ae5
    mov      r2, #0x18                @ 020C009C 1820a0e3
    ldr      r0, [r0, #4]             @ 020C00A0 040090e5
    mov      r3, #0x20                @ 020C00A4 2030a0e3
    bl       sub_020B8650             @ 020C00A8 68e1ffeb

@ ======================================================================
@ sub_020C00AC  [arm]  addr=0x020C00AC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C00E8, sub_020B8650
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C00AC:
    .arm
    ldrsh    r1, [sp, #0x16]          @ 020C00AC f611dde1
    ldrsh    r0, [sp, #0x18]          @ 020C00B0 f801dde1
    add      r0, r1, r0               @ 020C00B4 000081e0
    lsl      r0, r0, #0x10            @ 020C00B8 0008a0e1
    asr      r1, r0, #0x10            @ 020C00BC 4018a0e1
    cmp      r1, #0                   @ 020C00C0 000051e3
    ble      sub_020C00E8             @ 020C00C4 070000da
    ldr      r0, [pc, #0x3dc]         @ 020C00C8 dc039fe5
    mov      r2, #0x18                @ 020C00CC 1820a0e3
    cmp      r1, r0                   @ 020C00D0 000051e1
    movge    r1, r0                   @ 020C00D4 0010a0a1
    ldr      r0, [sl, #0x8c]          @ 020C00D8 8c009ae5
    mov      r3, #0x30                @ 020C00DC 3030a0e3
    ldr      r0, [r0, #4]             @ 020C00E0 040090e5
    bl       sub_020B8650             @ 020C00E4 59e1ffeb

@ ======================================================================
@ sub_020C00E8  [arm]  addr=0x020C00E8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C0124, sub_020B8650
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C00E8:
    .arm
    ldrsh    r1, [sp, #0x1a]          @ 020C00E8 fa11dde1
    ldrsh    r0, [sp, #0x1c]          @ 020C00EC fc01dde1
    add      r0, r1, r0               @ 020C00F0 000081e0
    lsl      r0, r0, #0x10            @ 020C00F4 0008a0e1
    asr      r1, r0, #0x10            @ 020C00F8 4018a0e1
    cmp      r1, #0                   @ 020C00FC 000051e3
    ble      sub_020C0124             @ 020C0100 070000da
    ldr      r0, [pc, #0x3a0]         @ 020C0104 a0039fe5
    mov      r2, #0x18                @ 020C0108 1820a0e3
    cmp      r1, r0                   @ 020C010C 000051e1
    movge    r1, r0                   @ 020C0110 0010a0a1
    ldr      r0, [sl, #0x8c]          @ 020C0114 8c009ae5
    mov      r3, #0x40                @ 020C0118 4030a0e3
    ldr      r0, [r0, #4]             @ 020C011C 040090e5
    bl       sub_020B8650             @ 020C0120 4ae1ffeb

@ ======================================================================
@ sub_020C0124  [arm]  addr=0x020C0124 size=0x1B8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8E2C, sub_020B8F10, species_get_info, sub_02106474, sub_0208927C, sub_020892A4, sub_020B8598, sub_020B86B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0124:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C0124 8c009ae5
    ldrsh    r1, [r5, #0x28]          @ 020C0128 f812d5e1
    ldrsh    r2, [r5, #0x2a]          @ 020C012C fa22d5e1
    ldr      r0, [r0, #0xf4]          @ 020C0130 f40090e5
    bl       sub_020B8E2C             @ 020C0134 3ce3ffeb
    ldr      r0, [sl, #0x8c]          @ 020C0138 8c009ae5
    ldrsh    r1, [r5, #0x2c]          @ 020C013C fc12d5e1
    ldrsh    r2, [r5, #0x2e]          @ 020C0140 fe22d5e1
    ldr      r0, [r0, #0xf8]          @ 020C0144 f80090e5
    bl       sub_020B8E2C             @ 020C0148 37e3ffeb
    ldr      r0, [sl, #0x8c]          @ 020C014C 8c009ae5
    ldrsh    r1, [r5, #0x28]          @ 020C0150 f812d5e1
    ldrsh    r2, [r5, #0x2a]          @ 020C0154 fa22d5e1
    ldr      r0, [r0, #0x124]         @ 020C0158 240190e5
    bl       sub_020B8F10             @ 020C015C 6be3ffeb
    ldr      r0, [sl, #0x8c]          @ 020C0160 8c009ae5
    ldrsh    r1, [r5, #0x2c]          @ 020C0164 fc12d5e1
    ldr      r0, [r0, #0x128]         @ 020C0168 280190e5
    ldrsh    r2, [r5, #0x2e]          @ 020C016C fe22d5e1
    b        loc_020C02C4             @ 020C0170 530000ea
loc_020C0174:
    mov      r0, fp                   @ 020C0174 0b00a0e1
    bl       species_get_info         @ 020C0178 96b1ffeb
    mov      r7, r0                   @ 020C017C 0070a0e1
    ldr      r0, [r7, #4]             @ 020C0180 040097e5
    ldrsh    r0, [r0, #0xe]           @ 020C0184 fe00d0e1
    bl       sub_02106474             @ 020C0188 b91801eb
    ldr      r1, [sl, #0x8c]          @ 020C018C 8c109ae5
    mvn      r2, #0                   @ 020C0190 0020e0e3
    ldr      r5, [r1, #0xc]           @ 020C0194 0c5091e5
    mov      r1, r4                   @ 020C0198 0410a0e1
    str      r2, [sp]                 @ 020C019C 00208de5
    str      r0, [sp, #4]             @ 020C01A0 04008de5
    mov      r0, r5                   @ 020C01A4 0500a0e1
    mov      r2, r4                   @ 020C01A8 0420a0e1
    mov      r3, r4                   @ 020C01AC 0430a0e1
    bl       sub_0208927C             @ 020C01B0 3124ffeb
    mov      r0, r5                   @ 020C01B4 0500a0e1
    bl       sub_020892A4             @ 020C01B8 3924ffeb
    mov      r6, #8                   @ 020C01BC 0860a0e3
    str      r6, [sp]                 @ 020C01C0 00608de5
    str      r4, [sp, #4]             @ 020C01C4 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C01C8 8c009ae5
    mov      r5, #0x10                @ 020C01CC 1050a0e3
    ldr      r0, [r0, #4]             @ 020C01D0 040090e5
    mov      r1, #1                   @ 020C01D4 0110a0e3
    mov      r2, r5                   @ 020C01D8 0520a0e1
    mov      r3, r4                   @ 020C01DC 0430a0e1
    bl       sub_020B8598             @ 020C01E0 ece0ffeb
    ldr      r0, [sl, #0x8c]          @ 020C01E4 8c009ae5
    mov      r1, #2                   @ 020C01E8 0210a0e3
    ldr      r0, [r0, #4]             @ 020C01EC 040090e5
    mov      r2, r6                   @ 020C01F0 0620a0e1
    mov      r3, r5                   @ 020C01F4 0530a0e1
    bl       sub_020B86B4             @ 020C01F8 2de1ffeb
    str      r6, [sp]                 @ 020C01FC 00608de5
    str      r4, [sp, #4]             @ 020C0200 04408de5
    ldr      r1, [r7]                 @ 020C0204 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C0208 8c009ae5
    ldrsh    r1, [r1, #0xa]           @ 020C020C fa10d1e1
    ldr      r0, [r0, #4]             @ 020C0210 040090e5
    mov      r2, r5                   @ 020C0214 0520a0e1
    mov      r3, #0x20                @ 020C0218 2030a0e3
    bl       sub_020B8598             @ 020C021C dde0ffeb
    str      r6, [sp]                 @ 020C0220 00608de5
    str      r4, [sp, #4]             @ 020C0224 04408de5
    ldr      r1, [r7]                 @ 020C0228 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C022C 8c009ae5
    ldrsh    r1, [r1, #0xc]           @ 020C0230 fc10d1e1
    ldr      r0, [r0, #4]             @ 020C0234 040090e5
    mov      r2, r5                   @ 020C0238 0520a0e1
    mov      r3, #0x30                @ 020C023C 3030a0e3
    bl       sub_020B8598             @ 020C0240 d4e0ffeb
    str      r6, [sp]                 @ 020C0244 00608de5
    str      r4, [sp, #4]             @ 020C0248 04408de5
    ldr      r1, [r7]                 @ 020C024C 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C0250 8c009ae5
    ldrsh    r1, [r1, #0xe]           @ 020C0254 fe10d1e1
    ldr      r0, [r0, #4]             @ 020C0258 040090e5
    mov      r2, r5                   @ 020C025C 0520a0e1
    mov      r3, #0x40                @ 020C0260 4030a0e3
    bl       sub_020B8598             @ 020C0264 cbe0ffeb
    ldr      r1, [r7]                 @ 020C0268 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C026C 8c009ae5
    ldrsh    r1, [r1, #6]             @ 020C0270 f610d1e1
    ldr      r0, [r0, #0xf4]          @ 020C0274 f40090e5
    mov      r2, r1                   @ 020C0278 0120a0e1
    bl       sub_020B8E2C             @ 020C027C eae2ffeb
    ldr      r1, [r7]                 @ 020C0280 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C0284 8c009ae5
    ldrsh    r1, [r1, #8]             @ 020C0288 f810d1e1
    ldr      r0, [r0, #0xf8]          @ 020C028C f80090e5
    mov      r2, r1                   @ 020C0290 0120a0e1
    bl       sub_020B8E2C             @ 020C0294 e4e2ffeb
    ldr      r1, [r7]                 @ 020C0298 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C029C 8c009ae5
    ldrsh    r1, [r1, #6]             @ 020C02A0 f610d1e1
    ldr      r0, [r0, #0x124]         @ 020C02A4 240190e5
    mov      r2, r1                   @ 020C02A8 0120a0e1
    bl       sub_020B8F10             @ 020C02AC 17e3ffeb
    ldr      r1, [r7]                 @ 020C02B0 001097e5
    ldr      r0, [sl, #0x8c]          @ 020C02B4 8c009ae5
    ldrsh    r1, [r1, #8]             @ 020C02B8 f810d1e1
    ldr      r0, [r0, #0x128]         @ 020C02BC 280190e5
    mov      r2, r1                   @ 020C02C0 0120a0e1
loc_020C02C4:
    bl       sub_020B8F10             @ 020C02C4 11e3ffeb
    mov      r5, #0                   @ 020C02C8 0050a0e3
    mov      sb, r5                   @ 020C02CC 0590a0e1
    mov      r7, #1                   @ 020C02D0 0170a0e3
    mvn      r6, #0                   @ 020C02D4 0060e0e3
    mov      r4, #0x28                @ 020C02D8 2840a0e3

@ ======================================================================
@ sub_020C02DC  [arm]  addr=0x020C02DC size=0x1D8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA2EC, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C02DC, obj_destroy, species_get_info, thunk_020CA2DC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C02DC:
    .arm
    add      r0, sb, #5               @ 020C02DC 050089e2
    lsl      r0, r0, #1               @ 020C02E0 8000a0e1
    bl       sub_020CA2EC             @ 020C02E4 002800eb
    mov      r2, r0                   @ 020C02E8 0020a0e1
    mov      r0, sl                   @ 020C02EC 0a00a0e1
    mov      r1, r7                   @ 020C02F0 0710a0e1
    bl       sub_020C8144             @ 020C02F4 921f00eb
    ldr      r2, [sl, #0x8c]          @ 020C02F8 8c209ae5
    mov      r1, r5                   @ 020C02FC 0510a0e1
    ldr      r8, [r2, #8]             @ 020C0300 088092e5
    mul      r2, sb, r4               @ 020C0304 990402e0
    str      r6, [sp]                 @ 020C0308 00608de5
    str      r0, [sp, #4]             @ 020C030C 04008de5
    mov      r0, r8                   @ 020C0310 0800a0e1
    mov      r3, r5                   @ 020C0314 0530a0e1
    bl       sub_0208927C             @ 020C0318 d723ffeb
    mov      r0, r8                   @ 020C031C 0800a0e1
    bl       sub_020892A4             @ 020C0320 df23ffeb
    add      r0, sb, #1               @ 020C0324 010089e2
    lsl      r0, r0, #0x10            @ 020C0328 0008a0e1
    asr      sb, r0, #0x10            @ 020C032C 4098a0e1
    cmp      sb, #3                   @ 020C0330 030059e3
    blt      sub_020C02DC             @ 020C0334 e8ffffba
    ldr      r0, [sl, #0x8c]          @ 020C0338 8c009ae5
    ldr      r0, [r0, #0x28]          @ 020C033C 280090e5
    bl       obj_destroy              @ 020C0340 9712ffeb
    mov      r0, fp                   @ 020C0344 0b00a0e1
    bl       species_get_info         @ 020C0348 22b1ffeb
    mov      r8, r0                   @ 020C034C 0080a0e1
    mov      r0, r5                   @ 020C0350 0500a0e1
    bl       thunk_020CA2DC           @ 020C0354 e02700eb
    ldr      r3, [r8, #4]             @ 020C0358 043098e5
    ldr      r1, [sl, #0x20]          @ 020C035C 20109ae5
    ldr      r2, [sl, #0x30]          @ 020C0360 30209ae5
    lsl      r1, r1, #0x10            @ 020C0364 0118a0e1
    lsl      r2, r2, #0x10            @ 020C0368 0228a0e1
    ldrsh    r3, [r3]                 @ 020C036C f030d3e1
    asr      r1, r1, #0x10            @ 020C0370 4118a0e1
    asr      r2, r2, #0x10            @ 020C0374 4228a0e1
    bl       sub_020B806C             @ 020C0378 3bdfffeb
    ldr      r2, [sl, #0x8c]          @ 020C037C 8c209ae5
    mov      r1, #5                   @ 020C0380 0510a0e3
    str      r0, [r2, #0x28]          @ 020C0384 280082e5
    ldr      r0, [sl, #0x8c]          @ 020C0388 8c009ae5
    ldr      r0, [r0, #0x28]          @ 020C038C 280090e5
    bl       sub_02084F00             @ 020C0390 da12ffeb
    ldr      r1, [r8]                 @ 020C0394 001098e5
    add      r4, sp, #0x1e            @ 020C0398 1e408de2
    ldrsb    r1, [r1, #2]             @ 020C039C d210d1e1
    mov      r0, #2                   @ 020C03A0 0200a0e3
    mov      r2, r4                   @ 020C03A4 0420a0e1
    bl       sub_020C6E30             @ 020C03A8 a01a00eb
    ldr      r0, [sl, #0x8c]          @ 020C03AC 8c009ae5
    ldrsh    r1, [sp, #0x26]          @ 020C03B0 f612dde1
    ldr      r0, [r0, #0x2c]          @ 020C03B4 2c0090e5
    bl       sub_02084F00             @ 020C03B8 d012ffeb
    ldrh     r0, [sp, #0x28]          @ 020C03BC b802dde1
    bl       sub_02106474             @ 020C03C0 2b1801eb
    ldr      r1, [sl, #0x8c]          @ 020C03C4 8c109ae5
    mov      fp, #0x10                @ 020C03C8 10b0a0e3
    ldr      sb, [r1, #8]             @ 020C03CC 089091e5
    mov      r1, fp                   @ 020C03D0 0b10a0e1
    str      r6, [sp]                 @ 020C03D4 00608de5
    str      r0, [sp, #4]             @ 020C03D8 04008de5
    mov      r0, sb                   @ 020C03DC 0900a0e1
    mov      r2, fp                   @ 020C03E0 0b20a0e1
    mov      r3, r5                   @ 020C03E4 0530a0e1
    bl       sub_0208927C             @ 020C03E8 a323ffeb
    mov      r0, sb                   @ 020C03EC 0900a0e1
    bl       sub_020892A4             @ 020C03F0 ab23ffeb
    ldr      r1, [r8]                 @ 020C03F4 001098e5
    mov      r0, r5                   @ 020C03F8 0500a0e1
    ldrsb    r1, [r1, #3]             @ 020C03FC d310d1e1
    mov      r2, r4                   @ 020C0400 0420a0e1
    bl       sub_020C6E30             @ 020C0404 891a00eb
    ldr      r0, [sl, #0x8c]          @ 020C0408 8c009ae5
    ldrsh    r1, [sp, #0x1e]          @ 020C040C fe11dde1
    ldr      r0, [r0, #0x30]          @ 020C0410 300090e5
    bl       sub_02084F00             @ 020C0414 b912ffeb
    ldrh     r0, [sp, #0x20]          @ 020C0418 b002dde1
    bl       sub_02106474             @ 020C041C 141801eb
    ldr      r2, [sl, #0x8c]          @ 020C0420 8c209ae5
    mov      r1, fp                   @ 020C0424 0b10a0e1
    ldr      sb, [r2, #8]             @ 020C0428 089092e5
    mov      r2, #0x38                @ 020C042C 3820a0e3
    str      r6, [sp]                 @ 020C0430 00608de5
    str      r0, [sp, #4]             @ 020C0434 04008de5
    mov      r0, sb                   @ 020C0438 0900a0e1
    mov      r3, r5                   @ 020C043C 0530a0e1
    bl       sub_0208927C             @ 020C0440 8d23ffeb
    mov      r0, sb                   @ 020C0444 0900a0e1
    bl       sub_020892A4             @ 020C0448 9523ffeb
    ldr      r1, [r8]                 @ 020C044C 001098e5
    mov      r0, r7                   @ 020C0450 0700a0e1
    ldrsb    r1, [r1, #4]             @ 020C0454 d410d1e1
    mov      r2, r4                   @ 020C0458 0420a0e1
    bl       sub_020C6E30             @ 020C045C 731a00eb
    ldr      r0, [sl, #0x8c]          @ 020C0460 8c009ae5
    ldrsh    r1, [sp, #0x22]          @ 020C0464 f212dde1
    ldr      r0, [r0, #0x34]          @ 020C0468 340090e5
    bl       sub_02084F00             @ 020C046C a312ffeb
    ldrh     r0, [sp, #0x24]          @ 020C0470 b402dde1
    bl       sub_02106474             @ 020C0474 fe1701eb
    ldr      r2, [sl, #0x8c]          @ 020C0478 8c209ae5
    mov      r1, fp                   @ 020C047C 0b10a0e1
    ldr      r4, [r2, #8]             @ 020C0480 084092e5
    mov      r3, r5                   @ 020C0484 0530a0e1
    str      r6, [sp]                 @ 020C0488 00608de5
    str      r0, [sp, #4]             @ 020C048C 04008de5
    mov      r0, r4                   @ 020C0490 0400a0e1
    mov      r2, #0x60                @ 020C0494 6020a0e3
    bl       sub_0208927C             @ 020C0498 7723ffeb
    mov      r0, r4                   @ 020C049C 0400a0e1
    bl       sub_020892A4             @ 020C04A0 7f23ffeb
    add      sp, sp, #0x38            @ 020C04A4 38d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C04A8 f88fbde8
    .word    0x000003E7          @ 020C04AC
    .word    0xE92D000F          @ 020C04B0

@ ======================================================================
@ sub_020C04B4  [arm]  addr=0x020C04B4 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BFF0C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C04B4:
    .arm
    push     {r3, lr}                 @ 020C04B4 08402de9
    ldr      r1, [sp, #0xc]           @ 020C04B8 0c109de5
    ldr      r3, [sp, #0x10]          @ 020C04BC 10309de5
    cmp      r1, #0x10                @ 020C04C0 100051e3
    popne    {r3, lr}                 @ 020C04C4 0840bd18
    addne    sp, sp, #0x10            @ 020C04C8 10d08d12
    bxne     lr                       @ 020C04CC 1eff2f11
    ldr      r2, [r0, #0x8c]          @ 020C04D0 8c2090e5
    mov      r1, #0                   @ 020C04D4 0010a0e3
    str      r3, [r2, #0x1cc]         @ 020C04D8 cc3182e5
    ldr      r2, [r0, #0x8c]          @ 020C04DC 8c2090e5
    sub      r3, r1, #1               @ 020C04E0 013041e2
    ldr      r2, [r2, #0x1cc]         @ 020C04E4 cc2192e5
    bl       sub_020BFF0C             @ 020C04E8 87feffeb
    pop      {r3, lr}                 @ 020C04EC 0840bde8
    add      sp, sp, #0x10            @ 020C04F0 10d08de2
    bx       lr                       @ 020C04F4 1eff2fe1

@ ======================================================================
@ sub_020C04F8  [arm]  addr=0x020C04F8 size=0x2E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA2C8, sub_020C7E50, sub_020CA310, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C04F8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C04F8 f0472de9
    sub      sp, sp, #8               @ 020C04FC 08d04de2
    mov      sb, r0                   @ 020C0500 0090a0e1
    ldr      r0, [sb, #0x8c]          @ 020C0504 8c0099e5
    mov      r7, #0                   @ 020C0508 0070a0e3
    str      r7, [r0, #0x1d4]         @ 020C050C d47180e5
    ldr      r0, [sb, #0x40]          @ 020C0510 400099e5
    mvn      r6, #0                   @ 020C0514 0060e0e3
    ldrh     r0, [r0]                 @ 020C0518 b000d0e1
    mov      r1, r7                   @ 020C051C 0710a0e1
    mov      r4, r7                   @ 020C0520 0740a0e1
    tst      r0, #0x100               @ 020C0524 010c10e3
    bne      loc_020C0534             @ 020C0528 0100001a
    tst      r0, #4                   @ 020C052C 040010e3
    beq      loc_020C0554             @ 020C0530 0700000a
loc_020C0534:
    ldr      r0, [sb, #0x8c]          @ 020C0534 8c0099e5
    mov      r7, #1                   @ 020C0538 0170a0e3
    str      r1, [r0, #0x1cc]         @ 020C053C cc1180e5
    ldr      r1, [sb, #0x48]          @ 020C0540 481099e5
    ldr      r0, [sb, #0x8c]          @ 020C0544 8c0099e5
    ldrsh    r1, [r1]                 @ 020C0548 f010d1e1
    add      r0, r0, #0x200           @ 020C054C 020c80e2
    b        loc_020C05A4             @ 020C0550 130000ea
loc_020C0554:
    tst      r0, #0x10                @ 020C0554 100010e3
    bne      loc_020C0564             @ 020C0558 0100001a
    tst      r0, #0x20                @ 020C055C 200010e3
    beq      loc_020C0580             @ 020C0560 0600000a
loc_020C0564:
    ldr      r1, [sb, #0x5c]          @ 020C0564 5c1099e5
    ldr      r0, [sb, #0x8c]          @ 020C0568 8c0099e5
    mov      r7, #0                   @ 020C056C 0070a0e3
    str      r1, [r0, #0x1cc]         @ 020C0570 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C0574 8c0099e5
    sub      r1, r7, #1               @ 020C0578 011047e2
    b        loc_020C05A0             @ 020C057C 070000ea
loc_020C0580:
    ldr      r1, [sb, #0x44]          @ 020C0580 441099e5
    ldr      r0, [sb, #0x8c]          @ 020C0584 8c0099e5
    ldrsh    r2, [r1]                 @ 020C0588 f020d1e1
    sub      r1, r7, #1               @ 020C058C 011047e2
    add      r2, sb, r2, lsl #2       @ 020C0590 022189e0
    ldr      r2, [r2, #0x74]          @ 020C0594 742092e5
    str      r2, [r0, #0x1cc]         @ 020C0598 cc2180e5
    ldr      r0, [sb, #0x8c]          @ 020C059C 8c0099e5
loc_020C05A0:
    add      r0, r0, #0x200           @ 020C05A0 020c80e2
loc_020C05A4:
    strh     r1, [r0, #0x1a]          @ 020C05A4 ba11c0e1
    ldr      r0, [sb, #0x34]          @ 020C05A8 340099e5
    cmp      r0, #0x49                @ 020C05AC 490050e3
    ldreq    r1, [sb, #0x8c]          @ 020C05B0 8c109905
    ldreq    r0, [r1, #0x1d4]         @ 020C05B4 d4019105
    orreq    r0, r0, #2               @ 020C05B8 02008003
    streq    r0, [r1, #0x1d4]         @ 020C05BC d4018105
    ldr      r0, [sb, #0x34]          @ 020C05C0 340099e5
    cmp      r0, #0x4d                @ 020C05C4 4d0050e3
    bne      loc_020C0608             @ 020C05C8 0e00001a
    ldr      r1, [sb, #0x68]          @ 020C05CC 681099e5
    ldr      r0, [sb, #0x8c]          @ 020C05D0 8c0099e5
    ldr      r1, [r1]                 @ 020C05D4 001091e5
    str      r1, [r0, #0x1cc]         @ 020C05D8 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C05DC 8c0099e5
    add      r0, r0, #0x200           @ 020C05E0 020c80e2
    strh     r6, [r0, #0x1a]          @ 020C05E4 ba61c0e1
    ldr      r1, [sb, #0x8c]          @ 020C05E8 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C05EC d40191e5
    orr      r0, r0, #4               @ 020C05F0 040080e3
    str      r0, [r1, #0x1d4]         @ 020C05F4 d40181e5
    ldr      r1, [sb, #0x8c]          @ 020C05F8 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C05FC d40191e5
    orr      r0, r0, #1               @ 020C0600 010080e3
    str      r0, [r1, #0x1d4]         @ 020C0604 d40181e5
loc_020C0608:
    ldr      r0, [sb, #0x34]          @ 020C0608 340099e5
    cmp      r0, #0x51                @ 020C060C 510050e3
    bne      loc_020C0650             @ 020C0610 0e00001a
    ldr      r1, [sb, #0x68]          @ 020C0614 681099e5
    ldr      r0, [sb, #0x8c]          @ 020C0618 8c0099e5
    ldr      r1, [r1]                 @ 020C061C 001091e5
    str      r1, [r0, #0x1cc]         @ 020C0620 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C0624 8c0099e5
    add      r0, r0, #0x200           @ 020C0628 020c80e2
    strh     r6, [r0, #0x1a]          @ 020C062C ba61c0e1
    ldr      r1, [sb, #0x8c]          @ 020C0630 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C0634 d40191e5
    orr      r0, r0, #8               @ 020C0638 080080e3
    str      r0, [r1, #0x1d4]         @ 020C063C d40181e5
    ldr      r1, [sb, #0x8c]          @ 020C0640 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C0644 d40191e5
    orr      r0, r0, #1               @ 020C0648 010080e3
    str      r0, [r1, #0x1d4]         @ 020C064C d40181e5
loc_020C0650:
    ldr      r0, [sb, #0x34]          @ 020C0650 340099e5
    cmp      r0, #0x55                @ 020C0654 550050e3
    bne      loc_020C0698             @ 020C0658 0e00001a
    ldr      r1, [sb, #0x68]          @ 020C065C 681099e5
    ldr      r0, [sb, #0x8c]          @ 020C0660 8c0099e5
    ldr      r1, [r1]                 @ 020C0664 001091e5
    str      r1, [r0, #0x1cc]         @ 020C0668 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C066C 8c0099e5
    add      r0, r0, #0x200           @ 020C0670 020c80e2
    strh     r6, [r0, #0x1a]          @ 020C0674 ba61c0e1
    ldr      r1, [sb, #0x8c]          @ 020C0678 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C067C d40191e5
    orr      r0, r0, #0x10            @ 020C0680 100080e3
    str      r0, [r1, #0x1d4]         @ 020C0684 d40181e5
    ldr      r1, [sb, #0x8c]          @ 020C0688 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C068C d40191e5
    orr      r0, r0, #1               @ 020C0690 010080e3
    str      r0, [r1, #0x1d4]         @ 020C0694 d40181e5
loc_020C0698:
    ldr      r0, [sb, #0x34]          @ 020C0698 340099e5
    cmp      r0, #0x5b                @ 020C069C 5b0050e3
    bne      loc_020C06E0             @ 020C06A0 0e00001a
    ldr      r1, [sb, #0x68]          @ 020C06A4 681099e5
    ldr      r0, [sb, #0x8c]          @ 020C06A8 8c0099e5
    ldr      r1, [r1]                 @ 020C06AC 001091e5
    str      r1, [r0, #0x1cc]         @ 020C06B0 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C06B4 8c0099e5
    add      r0, r0, #0x200           @ 020C06B8 020c80e2
    strh     r6, [r0, #0x1a]          @ 020C06BC ba61c0e1
    ldr      r1, [sb, #0x8c]          @ 020C06C0 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C06C4 d40191e5
    orr      r0, r0, #0x20            @ 020C06C8 200080e3
    str      r0, [r1, #0x1d4]         @ 020C06CC d40181e5
    ldr      r1, [sb, #0x8c]          @ 020C06D0 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C06D4 d40191e5
    orr      r0, r0, #1               @ 020C06D8 010080e3
    str      r0, [r1, #0x1d4]         @ 020C06DC d40181e5
loc_020C06E0:
    ldr      r0, [sb, #0x34]          @ 020C06E0 340099e5
    cmp      r0, #0x5f                @ 020C06E4 5f0050e3
    bne      loc_020C0728             @ 020C06E8 0e00001a
    ldr      r1, [sb, #0x68]          @ 020C06EC 681099e5
    ldr      r0, [sb, #0x8c]          @ 020C06F0 8c0099e5
    ldr      r1, [r1]                 @ 020C06F4 001091e5
    str      r1, [r0, #0x1cc]         @ 020C06F8 cc1180e5
    ldr      r0, [sb, #0x8c]          @ 020C06FC 8c0099e5
    add      r0, r0, #0x200           @ 020C0700 020c80e2
    strh     r6, [r0, #0x1a]          @ 020C0704 ba61c0e1
    ldr      r1, [sb, #0x8c]          @ 020C0708 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C070C d40191e5
    orr      r0, r0, #0x40            @ 020C0710 400080e3
    str      r0, [r1, #0x1d4]         @ 020C0714 d40181e5
    ldr      r1, [sb, #0x8c]          @ 020C0718 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C071C d40191e5
    orr      r0, r0, #1               @ 020C0720 010080e3
    str      r0, [r1, #0x1d4]         @ 020C0724 d40181e5
loc_020C0728:
    ldr      r0, [sb, #0x34]          @ 020C0728 340099e5
    cmp      r0, #0x6f                @ 020C072C 6f0050e3
    bne      loc_020C0774             @ 020C0730 0f00001a
    ldr      r2, [sb, #0x8c]          @ 020C0734 8c2099e5
    mov      r7, #0                   @ 020C0738 0070a0e3
    ldr      r0, [r2, #0x1d4]         @ 020C073C d40192e5
    sub      r1, r7, #1               @ 020C0740 011047e2
    orr      r0, r0, #0x80            @ 020C0744 800080e3
    str      r0, [r2, #0x1d4]         @ 020C0748 d40182e5
    ldr      r2, [sb, #0x5c]          @ 020C074C 5c2099e5
    ldr      r0, [sb, #0x8c]          @ 020C0750 8c0099e5
    str      r2, [r0, #0x1cc]         @ 020C0754 cc2180e5
    ldr      r0, [sb, #0x8c]          @ 020C0758 8c0099e5
    add      r0, r0, #0x200           @ 020C075C 020c80e2
    strh     r1, [r0, #0x1a]          @ 020C0760 ba11c0e1
    ldr      r1, [sb, #0x8c]          @ 020C0764 8c1099e5
    ldr      r0, [r1, #0x1d4]         @ 020C0768 d40191e5
    orr      r0, r0, #1               @ 020C076C 010080e3
    str      r0, [r1, #0x1d4]         @ 020C0770 d40181e5
loc_020C0774:
    mov      r5, #0                   @ 020C0774 0050a0e3
    mov      r0, r5                   @ 020C0778 0500a0e1
    bl       sub_020CA2C8             @ 020C077C d12600eb
    mov      r8, #1                   @ 020C0780 0180a0e3
    mov      r1, r0                   @ 020C0784 0010a0e1
    mov      r0, sb                   @ 020C0788 0900a0e1
    mov      r2, r8                   @ 020C078C 0820a0e1
    bl       sub_020C7E50             @ 020C0790 ae1d00eb
    mov      r0, r8                   @ 020C0794 0800a0e1
    bl       sub_020CA310             @ 020C0798 dc2600eb
    sub      r1, r8, #2               @ 020C079C 021048e2
    str      r1, [sp]                 @ 020C07A0 00108de5
    str      r1, [sp, #4]             @ 020C07A4 04108de5
    ldr      r1, [sb, #0x20]          @ 020C07A8 201099e5
    ldr      r2, [sb, #0x24]          @ 020C07AC 242099e5
    ldr      r3, [sb, #0x28]          @ 020C07B0 283099e5
    lsl      r1, r1, #0x10            @ 020C07B4 0118a0e1
    lsl      r2, r2, #0x10            @ 020C07B8 0228a0e1
    lsl      r3, r3, #0x10            @ 020C07BC 0338a0e1
    asr      r1, r1, #0x10            @ 020C07C0 4118a0e1
    asr      r2, r2, #0x10            @ 020C07C4 4228a0e1
    asr      r3, r3, #0x10            @ 020C07C8 4338a0e1
    bl       sub_020B802C             @ 020C07CC 16deffeb
    mov      r0, r5                   @ 020C07D0 0500a0e1
    bl       resource_ref_acquire     @ 020C07D4 5421ffeb

@ ======================================================================
@ sub_020C07D8  [arm]  addr=0x020C07D8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA300, sub_020B8320, sub_020892D0, sub_020C07D8, sub_020C6B4C, thunk_020CA2DC, sub_020C6D20, format_020C80DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C07D8:
    .arm
    mov      r0, r5                   @ 020C07D8 0500a0e1
    bl       thunk_020CA300           @ 020C07DC c72600eb
    ldr      r2, [sb, #0x28]          @ 020C07E0 282099e5
    mov      r1, r0                   @ 020C07E4 0010a0e1
    lsl      r0, r2, #0x10            @ 020C07E8 0208a0e1
    asr      r0, r0, #0x10            @ 020C07EC 4008a0e1
    str      r0, [sp]                 @ 020C07F0 00008de5
    ldr      r0, [sb, #0x24]          @ 020C07F4 240099e5
    ldr      r3, [sb, #0x8c]          @ 020C07F8 8c3099e5
    sub      r2, r0, #1               @ 020C07FC 012040e2
    lsl      r2, r2, #0x10            @ 020C0800 0228a0e1
    ldr      r0, [r3, r5, lsl #2]     @ 020C0804 050193e7
    asr      r3, r2, #0x10            @ 020C0808 4238a0e1
    ldr      r2, [sb, #0x20]          @ 020C080C 202099e5
    lsl      r2, r2, #0x10            @ 020C0810 0228a0e1
    asr      r2, r2, #0x10            @ 020C0814 4228a0e1
    bl       sub_020B8320             @ 020C0818 c0deffeb
    ldr      r0, [sb, #0x8c]          @ 020C081C 8c0099e5
    ldr      r0, [r0, r5, lsl #2]     @ 020C0820 050190e7
    bl       sub_020892D0             @ 020C0824 a922ffeb
    add      r0, r5, #1               @ 020C0828 010085e2
    lsl      r0, r0, #0x10            @ 020C082C 0008a0e1
    asr      r5, r0, #0x10            @ 020C0830 4058a0e1
    cmp      r5, #3                   @ 020C0834 030055e3
    blt      sub_020C07D8             @ 020C0838 e6ffffba
    mov      r8, #0                   @ 020C083C 0080a0e3
    mov      r0, sb                   @ 020C0840 0900a0e1
    mov      r1, r8                   @ 020C0844 0810a0e1
    bl       sub_020C6B4C             @ 020C0848 bf1800eb
    mov      r0, #6                   @ 020C084C 0600a0e3
    bl       thunk_020CA2DC           @ 020C0850 a12600eb
    mov      r1, r0                   @ 020C0854 0010a0e1
    mov      r0, sb                   @ 020C0858 0900a0e1
    mov      r2, #5                   @ 020C085C 0520a0e3
    bl       sub_020C6D20             @ 020C0860 2e1900eb
    mov      r0, sb                   @ 020C0864 0900a0e1
    mov      r1, #1                   @ 020C0868 0110a0e3
    bl       format_020C80DC          @ 020C086C 1a1e00eb
    mov      r5, #1                   @ 020C0870 0150a0e3

@ ======================================================================
@ sub_020C0874  [arm]  addr=0x020C0874 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA2EC, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C0874, sub_020C0B18
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0874:
    .arm
    add      r0, r8, #8               @ 020C0874 080088e2
    lsl      r0, r0, #1               @ 020C0878 8000a0e1
    bl       sub_020CA2EC             @ 020C087C 9a2600eb
    mov      r2, r0                   @ 020C0880 0020a0e1
    mov      r0, sb                   @ 020C0884 0900a0e1
    mov      r1, r5                   @ 020C0888 0510a0e1
    bl       sub_020C8144             @ 020C088C 2c1e00eb
    ldr      r2, [sb, #0x8c]          @ 020C0890 8c2099e5
    mov      r1, r4                   @ 020C0894 0410a0e1
    ldr      sl, [r2]                 @ 020C0898 00a092e5
    lsl      r2, r8, #4               @ 020C089C 0822a0e1
    str      r6, [sp]                 @ 020C08A0 00608de5
    str      r0, [sp, #4]             @ 020C08A4 04008de5
    mov      r0, sl                   @ 020C08A8 0a00a0e1
    mov      r3, r4                   @ 020C08AC 0430a0e1
    bl       sub_0208927C             @ 020C08B0 7122ffeb
    mov      r0, sl                   @ 020C08B4 0a00a0e1
    bl       sub_020892A4             @ 020C08B8 7922ffeb
    add      r0, r8, #1               @ 020C08BC 010088e2
    lsl      r0, r0, #0x10            @ 020C08C0 0008a0e1
    asr      r8, r0, #0x10            @ 020C08C4 4088a0e1
    cmp      r8, #7                   @ 020C08C8 070058e3
    blt      sub_020C0874             @ 020C08CC e8ffffba
    ldr      r2, [sb, #0x8c]          @ 020C08D0 8c2099e5
    mov      r0, sb                   @ 020C08D4 0900a0e1
    add      r1, r2, #0x200           @ 020C08D8 021c82e2
    ldrsh    r3, [r1, #0x1a]          @ 020C08DC fa31d1e1
    ldr      r2, [r2, #0x1cc]         @ 020C08E0 cc2192e5
    mov      r1, r7                   @ 020C08E4 0710a0e1
    bl       sub_020C0B18             @ 020C08E8 8a0000eb
    add      sp, sp, #8               @ 020C08EC 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C08F0 f087bde8

@ ======================================================================
@ sub_020C08F4  [arm]  addr=0x020C08F4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020C0968
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C08F4:
    .arm
    push     {r3, lr}                 @ 020C08F4 08402de9
    bl       task_get_current         @ 020C08F8 10e2feeb
    bl       sub_020C0968             @ 020C08FC 190000eb
    pop      {r3, pc}                 @ 020C0900 0880bde8

@ ======================================================================
@ sub_020C0904  [arm]  addr=0x020C0904 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C0904:
    .arm
    push     {r3, r4, r5, lr}         @ 020C0904 38402de9
    bl       task_get_current         @ 020C0908 0ce2feeb
    mov      r5, r0                   @ 020C090C 0050a0e1
    mov      r4, #0                   @ 020C0910 0040a0e3

@ ======================================================================
@ sub_020C0914  [arm]  addr=0x020C0914 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020C0914, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0914:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020C0914 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020C0918 040190e7
    bl       sub_020B8308             @ 020C091C 79deffeb
    add      r0, r4, #1               @ 020C0920 010084e2
    lsl      r0, r0, #0x10            @ 020C0924 0008a0e1
    asr      r4, r0, #0x10            @ 020C0928 4048a0e1
    cmp      r4, #3                   @ 020C092C 030054e3
    blt      sub_020C0914             @ 020C0930 f7ffffba
    mov      r0, #0                   @ 020C0934 0000a0e3
    bl       resource_ref_release     @ 020C0938 1921ffeb
    mov      r4, #1                   @ 020C093C 0140a0e3
    mov      r0, r5                   @ 020C0940 0500a0e1
    mov      r1, r4                   @ 020C0944 0410a0e1
    bl       sub_020C6B4C             @ 020C0948 7f1800eb
    mov      r0, r5                   @ 020C094C 0500a0e1
    mov      r1, r4                   @ 020C0950 0410a0e1
    bl       sub_020C7EFC             @ 020C0954 681d00eb
    mov      r0, r5                   @ 020C0958 0500a0e1
    mov      r1, r4                   @ 020C095C 0410a0e1
    bl       sub_020C812C             @ 020C0960 f11d00eb
    pop      {r3, r4, r5, pc}         @ 020C0964 3880bde8

@ ======================================================================
@ sub_020C0968  [arm]  addr=0x020C0968 size=0x1B0  category=unknown
@   - Contains a loop
@   - Calls: thunk_020FDBA4, sub_020C6660, thunk_0207A3C0, thunk_020CA34C, sub_020B8B0C, sub_020C8314, sub_0208C1D4, sub_020C1268
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0968:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C0968 f0412de9
    mov      r5, r0                   @ 020C096C 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020C0970 8c0095e5
    mov      r4, #0                   @ 020C0974 0040a0e3
    ldr      r0, [r0, #0x1d4]         @ 020C0978 d40190e5
    tst      r0, #0x10000000          @ 020C097C 010210e3
    popne    {r4, r5, r6, r7, r8, pc} @ 020C0980 f081bd18
    tst      r0, #2                   @ 020C0984 020010e3
    beq      loc_020C09B0             @ 020C0988 0800000a
    bl       thunk_020FDBA4           @ 020C098C 84f400eb
    ldr      r0, [r0]                 @ 020C0990 000090e5
    tst      r0, #1                   @ 020C0994 010010e3
    beq      loc_020C09B0             @ 020C0998 0400000a
    ldr      r1, [r5, #0x8c]          @ 020C099C 8c1095e5
    mov      r0, r4                   @ 020C09A0 0400a0e1
    ldr      r1, [r1, #0x28]          @ 020C09A4 281091e5
    bl       sub_020C6660             @ 020C09A8 2c1700eb
    pop      {r4, r5, r6, r7, r8, pc} @ 020C09AC f081bde8
loc_020C09B0:
    bl       thunk_0207A3C0           @ 020C09B0 82e6feeb
    mov      r7, #0                   @ 020C09B4 0070a0e3
    mov      r8, r0                   @ 020C09B8 0080a0e1
    mov      r0, r7                   @ 020C09BC 0700a0e1
    bl       thunk_020CA34C           @ 020C09C0 612600eb
    mov      r6, #1                   @ 020C09C4 0160a0e3
    mov      r1, r0                   @ 020C09C8 0010a0e1
    mov      r0, r7                   @ 020C09CC 0700a0e1
    mov      r2, r6                   @ 020C09D0 0620a0e1
    bl       sub_020B8B0C             @ 020C09D4 4ce0ffeb
    mov      r0, r7                   @ 020C09D8 0700a0e1
    bl       thunk_020CA34C           @ 020C09DC 5a2600eb
    mov      r1, r0                   @ 020C09E0 0010a0e1
    mov      r0, r6                   @ 020C09E4 0600a0e1
    mov      r2, r6                   @ 020C09E8 0620a0e1
    bl       sub_020B8B0C             @ 020C09EC 46e0ffeb
    tst      r8, #2                   @ 020C09F0 020018e3
    bne      loc_020C0A00             @ 020C09F4 0100001a
    cmp      r0, #0                   @ 020C09F8 000050e3
    bne      loc_020C0A04             @ 020C09FC 0000001a
loc_020C0A00:
    mov      r4, #1                   @ 020C0A00 0140a0e3
loc_020C0A04:
    cmp      r4, #0                   @ 020C0A04 000054e3
    beq      loc_020C0AE8             @ 020C0A08 3600000a
    cmp      r4, #1                   @ 020C0A0C 010054e3
    bne      loc_020C0AE8             @ 020C0A10 3400001a
    ldr      r1, [r5, #0x8c]          @ 020C0A14 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020C0A18 d40191e5
    tst      r0, #2                   @ 020C0A1C 020010e3
    beq      loc_020C0A34             @ 020C0A20 0300000a
    bl       sub_020C8314             @ 020C0A24 3a1e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0A28 8c0095e5
    mov      r1, #0x47                @ 020C0A2C 4710a0e3
    b        loc_020C0ADC             @ 020C0A30 290000ea
loc_020C0A34:
    tst      r0, #4                   @ 020C0A34 040010e3
    beq      loc_020C0A4C             @ 020C0A38 0300000a
    bl       sub_020C8314             @ 020C0A3C 341e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0A40 8c0095e5
    mov      r1, #0x4b                @ 020C0A44 4b10a0e3
    b        loc_020C0ADC             @ 020C0A48 230000ea
loc_020C0A4C:
    tst      r0, #8                   @ 020C0A4C 080010e3
    beq      loc_020C0A78             @ 020C0A50 0800000a
    bl       sub_020C8314             @ 020C0A54 2e1e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0A58 8c0095e5
    mov      r1, #0x4f                @ 020C0A5C 4f10a0e3
loc_020C0A60:
    str      r1, [r0, #0x1d8]         @ 020C0A60 d81180e5
    ldr      r1, [r5, #0x40]          @ 020C0A64 401095e5
    ldrh     r0, [r1]                 @ 020C0A68 b000d1e1
    orr      r0, r0, #0x80            @ 020C0A6C 800080e3
    strh     r0, [r1]                 @ 020C0A70 b000c1e1
    b        loc_020C0AE0             @ 020C0A74 190000ea
loc_020C0A78:
    tst      r0, #0x10                @ 020C0A78 100010e3
    beq      loc_020C0A90             @ 020C0A7C 0300000a
    bl       sub_020C8314             @ 020C0A80 231e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0A84 8c0095e5
    mov      r1, #0x53                @ 020C0A88 5310a0e3
    b        loc_020C0A60             @ 020C0A8C f3ffffea
loc_020C0A90:
    tst      r0, #0x20                @ 020C0A90 200010e3
    beq      loc_020C0AA8             @ 020C0A94 0300000a
    bl       sub_020C8314             @ 020C0A98 1d1e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0A9C 8c0095e5
    mov      r1, #0x59                @ 020C0AA0 5910a0e3
    b        loc_020C0ADC             @ 020C0AA4 0c0000ea
loc_020C0AA8:
    tst      r0, #0x40                @ 020C0AA8 400010e3
    beq      loc_020C0AC0             @ 020C0AAC 0300000a
    bl       sub_020C8314             @ 020C0AB0 171e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0AB4 8c0095e5
    mov      r1, #0x5d                @ 020C0AB8 5d10a0e3
    b        loc_020C0A60             @ 020C0ABC e7ffffea
loc_020C0AC0:
    tst      r0, #0x80                @ 020C0AC0 800010e3
    mvnne    r0, #0                   @ 020C0AC4 0000e013
    strne    r0, [r1, #0x1d8]         @ 020C0AC8 d8018115
    bne      loc_020C0AE0             @ 020C0ACC 0300001a
    bl       sub_020C8314             @ 020C0AD0 0f1e00eb
    ldr      r0, [r5, #0x8c]          @ 020C0AD4 8c0095e5
    mov      r1, #5                   @ 020C0AD8 0510a0e3
loc_020C0ADC:
    str      r1, [r0, #0x1d8]         @ 020C0ADC d81180e5
loc_020C0AE0:
    mov      r0, #2                   @ 020C0AE0 0200a0e3
    bl       sub_0208C1D4             @ 020C0AE4 ba2dffeb
loc_020C0AE8:
    ldr      r1, [r5, #0x8c]          @ 020C0AE8 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020C0AEC d40191e5
    tst      r0, #1                   @ 020C0AF0 010010e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020C0AF4 f081bd08
    ldr      r1, [r1, #0x1cc]         @ 020C0AF8 cc1191e5
    mov      r0, r5                   @ 020C0AFC 0500a0e1
    bl       sub_020C1268             @ 020C0B00 d80100eb
    ldr      r1, [r5, #0x8c]          @ 020C0B04 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020C0B08 d40191e5
    bic      r0, r0, #1               @ 020C0B0C 0100c0e3
    str      r0, [r1, #0x1d4]         @ 020C0B10 d40181e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020C0B14 f081bde8

@ ======================================================================
@ sub_020C0B18  [arm]  addr=0x020C0B18 size=0x1B0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, species_get_info, sub_020B8598, sub_020B8868, sub_020B8530, sub_020C6E30, sub_02106474, sub_0208927C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0B18:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C0B18 f04f2de9
    sub      sp, sp, #0x24            @ 020C0B1C 24d04de2
    mov      sl, r0                   @ 020C0B20 00a0a0e1
    movs     r8, r1                   @ 020C0B24 0180b0e1
    mov      sb, r2                   @ 020C0B28 0290a0e1
    mov      r5, r3                   @ 020C0B2C 0350a0e1
    add      r6, sp, #8               @ 020C0B30 08608de2
    mov      r4, #0x28                @ 020C0B34 2840a0e3
    mov      fp, #0x10                @ 020C0B38 10b0a0e3
    mov      r7, #8                   @ 020C0B3C 0870a0e3
    mvn      r0, #0                   @ 020C0B40 0000e0e3
    bne      loc_020C0B54             @ 020C0B44 0200001a
    cmp      sb, #0                   @ 020C0B48 000059e3
    addeq    sp, sp, #0x24            @ 020C0B4C 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C0B50 f08fbd08
loc_020C0B54:
    cmp      r8, #1                   @ 020C0B54 010058e3
    bne      loc_020C0B68             @ 020C0B58 0200001a
    cmp      r5, r0                   @ 020C0B5C 000055e1
    addeq    sp, sp, #0x24            @ 020C0B60 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C0B64 f08fbd08
loc_020C0B68:
    ldr      r0, [sl, #0x8c]          @ 020C0B68 8c009ae5
    cmp      r8, #0                   @ 020C0B6C 000058e3
    ldr      r0, [r0, #4]             @ 020C0B70 040090e5
    ldrsheq  r5, [sb, #0xc]           @ 020C0B74 fc50d901
    bl       sub_020892D0             @ 020C0B78 d421ffeb
    ldr      r0, [sl, #0x8c]          @ 020C0B7C 8c009ae5
    ldr      r0, [r0, #8]             @ 020C0B80 080090e5
    bl       sub_020892D0             @ 020C0B84 d121ffeb
    cmp      r8, #0                   @ 020C0B88 000058e3
    mov      r0, r5                   @ 020C0B8C 0500a0e1
    bne      loc_020C0F40             @ 020C0B90 ea00001a
    bl       species_get_info         @ 020C0B94 0fafffeb
    mov      r8, #0                   @ 020C0B98 0080a0e3
    stm      sp, {r7, r8}             @ 020C0B9C 80018de8
    ldr      r2, [sl, #0x8c]          @ 020C0BA0 8c209ae5
    mov      r5, r0                   @ 020C0BA4 0050a0e1
    ldr      r0, [r2, #4]             @ 020C0BA8 040092e5
    ldrsh    r1, [sb, #0x36]          @ 020C0BAC f613d9e1
    mov      r2, fp                   @ 020C0BB0 0b20a0e1
    mov      r3, r8                   @ 020C0BB4 0830a0e1
    bl       sub_020B8598             @ 020C0BB8 76deffeb
    ldr      r0, [sl, #0x8c]          @ 020C0BBC 8c009ae5
    mov      r4, #0x18                @ 020C0BC0 1840a0e3
    ldr      r0, [r0, #4]             @ 020C0BC4 040090e5
    mov      r1, #0xd                 @ 020C0BC8 0d10a0e3
    mov      r2, r4                   @ 020C0BCC 0420a0e1
    mov      r3, r8                   @ 020C0BD0 0830a0e1
    bl       sub_020B8868             @ 020C0BD4 23dfffeb
    ldr      r0, [sl, #0x8c]          @ 020C0BD8 8c009ae5
    ldrsh    r1, [sb, #0x38]          @ 020C0BDC f813d9e1
    ldr      r0, [r0, #4]             @ 020C0BE0 040090e5
    mov      r2, #0x20                @ 020C0BE4 2020a0e3
    mov      r3, r8                   @ 020C0BE8 0830a0e1
    bl       sub_020B8530             @ 020C0BEC 4fdeffeb
    stm      sp, {r7, r8}             @ 020C0BF0 80018de8
    ldr      r0, [sl, #0x8c]          @ 020C0BF4 8c009ae5
    ldrsb    r1, [sb, #0x3a]          @ 020C0BF8 da13d9e1
    ldr      r0, [r0, #4]             @ 020C0BFC 040090e5
    mov      r2, fp                   @ 020C0C00 0b20a0e1
    mov      r3, fp                   @ 020C0C04 0b30a0e1
    bl       sub_020B8598             @ 020C0C08 62deffeb
    ldr      r0, [sl, #0x8c]          @ 020C0C0C 8c009ae5
    mov      r2, r4                   @ 020C0C10 0420a0e1
    ldr      r0, [r0, #4]             @ 020C0C14 040090e5
    mov      r3, fp                   @ 020C0C18 0b30a0e1
    mov      r1, #0xc                 @ 020C0C1C 0c10a0e3
    bl       sub_020B8868             @ 020C0C20 10dfffeb
    mov      r4, #3                   @ 020C0C24 0340a0e3
    ldrsb    r1, [sb, #0x20]          @ 020C0C28 d012d9e1
    mov      r0, r4                   @ 020C0C2C 0400a0e1
    mov      r2, r6                   @ 020C0C30 0620a0e1
    bl       sub_020C6E30             @ 020C0C34 7d1800eb
    ldrh     r0, [sp, #0x14]          @ 020C0C38 b401dde1
    bl       sub_02106474             @ 020C0C3C 0c1601eb
    ldr      r2, [sl, #0x8c]          @ 020C0C40 8c209ae5
    sub      r7, r4, #4               @ 020C0C44 047044e2
    ldr      r4, [r2, #4]             @ 020C0C48 044092e5
    mov      r1, r8                   @ 020C0C4C 0810a0e1
    str      r7, [sp]                 @ 020C0C50 00708de5
    str      r0, [sp, #4]             @ 020C0C54 04008de5
    mov      r2, #0x50                @ 020C0C58 5020a0e3
    mov      r0, r4                   @ 020C0C5C 0400a0e1
    mov      r3, r8                   @ 020C0C60 0830a0e1
    bl       sub_0208927C             @ 020C0C64 8421ffeb
    mov      r0, r4                   @ 020C0C68 0400a0e1
    bl       sub_020892A4             @ 020C0C6C 8c21ffeb
    ldr      r1, [r5]                 @ 020C0C70 001095e5
    mov      r2, r6                   @ 020C0C74 0620a0e1
    ldrh     r1, [r1, #0x12]          @ 020C0C78 b211d1e1
    mov      r0, #5                   @ 020C0C7C 0500a0e3
    lsl      r1, r1, #0x1d            @ 020C0C80 811ea0e1
    lsr      r1, r1, #0x1d            @ 020C0C84 a11ea0e1
    bl       sub_020C6E30             @ 020C0C88 681800eb
    ldrh     r0, [sp, #0x16]          @ 020C0C8C b601dde1
    bl       sub_02106474             @ 020C0C90 f71501eb
    ldr      r2, [sl, #0x8c]          @ 020C0C94 8c209ae5
    mov      r1, r8                   @ 020C0C98 0810a0e1
    ldr      r4, [r2, #4]             @ 020C0C9C 044092e5
    mov      r2, #0x60                @ 020C0CA0 6020a0e3
    str      r7, [sp]                 @ 020C0CA4 00708de5
    str      r0, [sp, #4]             @ 020C0CA8 04008de5
    mov      r0, r4                   @ 020C0CAC 0400a0e1
    mov      r3, r8                   @ 020C0CB0 0830a0e1
    bl       sub_0208927C             @ 020C0CB4 7021ffeb
    mov      r0, r4                   @ 020C0CB8 0400a0e1
    bl       sub_020892A4             @ 020C0CBC 7821ffeb
    mov      r6, r8                   @ 020C0CC0 0860a0e1
    mov      fp, #0x28                @ 020C0CC4 28b0a0e3

@ ======================================================================
@ sub_020C0CC8  [arm]  addr=0x020C0CC8 size=0x9C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA2EC, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C0CC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0CC8:
    .arm
    cmp      r8, #0                   @ 020C0CC8 000058e3
    bne      loc_020C0CE0             @ 020C0CCC 0300001a
    ldr      r0, [sl, #0x8c]          @ 020C0CD0 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020C0CD4 d40190e5
    tst      r0, #2                   @ 020C0CD8 020010e3
    bne      loc_020C0D28             @ 020C0CDC 1100001a
loc_020C0CE0:
    add      r0, r8, #0xf             @ 020C0CE0 0f0088e2
    lsl      r0, r0, #1               @ 020C0CE4 8000a0e1
    bl       sub_020CA2EC             @ 020C0CE8 7f2500eb
    mov      r2, r0                   @ 020C0CEC 0020a0e1
    mov      r0, sl                   @ 020C0CF0 0a00a0e1
    mov      r1, #1                   @ 020C0CF4 0110a0e3
    bl       sub_020C8144             @ 020C0CF8 111d00eb
    ldr      r2, [sl, #0x8c]          @ 020C0CFC 8c209ae5
    mov      r1, r6                   @ 020C0D00 0610a0e1
    ldr      r4, [r2, #8]             @ 020C0D04 084092e5
    mul      r2, r8, fp               @ 020C0D08 980b02e0
    str      r7, [sp]                 @ 020C0D0C 00708de5
    str      r0, [sp, #4]             @ 020C0D10 04008de5
    mov      r0, r4                   @ 020C0D14 0400a0e1
    mov      r3, r6                   @ 020C0D18 0630a0e1
    bl       sub_0208927C             @ 020C0D1C 5621ffeb
    mov      r0, r4                   @ 020C0D20 0400a0e1
    bl       sub_020892A4             @ 020C0D24 5e21ffeb
loc_020C0D28:
    add      r0, r8, #1               @ 020C0D28 010088e2
    lsl      r0, r0, #0x10            @ 020C0D2C 0008a0e1
    asr      r8, r0, #0x10            @ 020C0D30 4088a0e1
    cmp      r8, #3                   @ 020C0D34 030058e3
    mvn      r4, #0                   @ 020C0D38 0040e0e3
    blt      sub_020C0CC8             @ 020C0D3C e1ffffba
    mov      r0, #0x24                @ 020C0D40 2400a0e3
    mov      fp, #0x28                @ 020C0D44 28b0a0e3
    bl       sub_020CA2EC             @ 020C0D48 672500eb
    mov      r2, r0                   @ 020C0D4C 0020a0e1
    mov      r0, sl                   @ 020C0D50 0a00a0e1
    mov      r1, #1                   @ 020C0D54 0110a0e3
    bl       sub_020C8144             @ 020C0D58 f91c00eb
    mov      r8, r0                   @ 020C0D5C 0080a0e1
    mov      r7, #0                   @ 020C0D60 0070a0e3

@ ======================================================================
@ sub_020C0D64  [arm]  addr=0x020C0D64 size=0x2C4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0208927C, sub_020892A4, sub_020C0D64, sub_020C6E30, sub_02106474, sub_020B8934, sub_020AC8E4, sub_020B8598 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C0D64:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C0D64 8c009ae5
    smulbb   r2, r7, fp               @ 020C0D68 870b62e1
    ldr      r6, [r0, #8]             @ 020C0D6C 086090e5
    mov      r1, #0x34                @ 020C0D70 3410a0e3
    mov      r0, r6                   @ 020C0D74 0600a0e1
    mov      r3, #0                   @ 020C0D78 0030a0e3
    add      r2, r2, #0x38            @ 020C0D7C 382082e2
    stm      sp, {r4, r8}             @ 020C0D80 10018de8
    bl       sub_0208927C             @ 020C0D84 3c21ffeb
    mov      r0, r6                   @ 020C0D88 0600a0e1
    bl       sub_020892A4             @ 020C0D8C 4421ffeb
    add      r0, r7, #1               @ 020C0D90 010087e2
    lsl      r0, r0, #0x10            @ 020C0D94 0008a0e1
    asr      r7, r0, #0x10            @ 020C0D98 4078a0e1
    cmp      r7, #2                   @ 020C0D9C 020057e3
    blt      sub_020C0D64             @ 020C0DA0 efffffba
    ldr      r1, [sl, #0x8c]          @ 020C0DA4 8c109ae5
    mvn      r7, #0                   @ 020C0DA8 0070e0e3
    ldr      r0, [r1, #0x1d4]         @ 020C0DAC d40191e5
    mov      r6, #0                   @ 020C0DB0 0060a0e3
    tst      r0, #2                   @ 020C0DB4 020010e3
    bne      loc_020C0E0C             @ 020C0DB8 1300001a
    ldr      r0, [r5]                 @ 020C0DBC 000095e5
    add      r2, sp, #8               @ 020C0DC0 08208de2
    ldrh     r1, [r0, #0x12]          @ 020C0DC4 b211d0e1
    mov      r0, #6                   @ 020C0DC8 0600a0e3
    lsl      r1, r1, #0x18            @ 020C0DCC 011ca0e1
    lsr      r1, r1, #0x1b            @ 020C0DD0 a11da0e1
    bl       sub_020C6E30             @ 020C0DD4 151800eb
    ldrh     r0, [sp, #0x18]          @ 020C0DD8 b801dde1
    bl       sub_02106474             @ 020C0DDC a41501eb
    ldr      r2, [sl, #0x8c]          @ 020C0DE0 8c209ae5
    mov      r1, r6                   @ 020C0DE4 0610a0e1
    ldr      r7, [r2, #8]             @ 020C0DE8 087092e5
    mov      r3, r6                   @ 020C0DEC 0630a0e1
    str      r4, [sp]                 @ 020C0DF0 00408de5
    str      r0, [sp, #4]             @ 020C0DF4 04008de5
    mov      r0, r7                   @ 020C0DF8 0700a0e1
    mov      r2, #0x10                @ 020C0DFC 1020a0e3
    bl       sub_0208927C             @ 020C0E00 1d21ffeb
    mov      r0, r7                   @ 020C0E04 0700a0e1
    b        loc_020C0ED4             @ 020C0E08 310000ea
loc_020C0E0C:
    ldrsh    r0, [sb, #0x4e]          @ 020C0E0C fe04d9e1
    cmp      r0, r7                   @ 020C0E10 070050e1
    bne      loc_020C0E38             @ 020C0E14 0700001a
    mov      r0, r6                   @ 020C0E18 0600a0e1
    str      r0, [sp]                 @ 020C0E1C 00008de5
    ldr      r0, [r1, #8]             @ 020C0E20 080091e5
    mov      r3, r6                   @ 020C0E24 0630a0e1
    mov      r1, #0xb                 @ 020C0E28 0b10a0e3
    mov      r2, #8                   @ 020C0E2C 0820a0e3
    bl       sub_020B8934             @ 020C0E30 bfdeffeb
    b        loc_020C0E70             @ 020C0E34 0d0000ea
loc_020C0E38:
    bl       sub_020AC8E4             @ 020C0E38 a9aeffeb
    ldrsh    r0, [r0, #4]             @ 020C0E3C f400d0e1
    bl       sub_02106474             @ 020C0E40 8b1501eb
    ldr      r2, [sl, #0x8c]          @ 020C0E44 8c209ae5
    mov      r1, r6                   @ 020C0E48 0610a0e1
    ldr      r8, [r2, #8]             @ 020C0E4C 088092e5
    mov      r2, r6                   @ 020C0E50 0620a0e1
    str      r4, [sp]                 @ 020C0E54 00408de5
    str      r0, [sp, #4]             @ 020C0E58 04008de5
    mov      r3, r6                   @ 020C0E5C 0630a0e1
    mov      r0, r8                   @ 020C0E60 0800a0e1
    bl       sub_0208927C             @ 020C0E64 0421ffeb
    mov      r0, r8                   @ 020C0E68 0800a0e1
    bl       sub_020892A4             @ 020C0E6C 0c21ffeb
loc_020C0E70:
    ldrsh    r0, [sb, #0x50]          @ 020C0E70 f005d9e1
    mov      r1, #0x10                @ 020C0E74 1010a0e3
    cmp      r0, r7                   @ 020C0E78 070050e1
    bne      loc_020C0EA0             @ 020C0E7C 0700001a
    str      r1, [sp]                 @ 020C0E80 00108de5
    ldr      r0, [sl, #0x8c]          @ 020C0E84 8c009ae5
    mov      r1, #0xb                 @ 020C0E88 0b10a0e3
    ldr      r0, [r0, #8]             @ 020C0E8C 080090e5
    mov      r2, #8                   @ 020C0E90 0820a0e3
    mov      r3, #0                   @ 020C0E94 0030a0e3
    bl       sub_020B8934             @ 020C0E98 a5deffeb
    b        loc_020C0ED8             @ 020C0E9C 0d0000ea
loc_020C0EA0:
    bl       sub_020AC8E4             @ 020C0EA0 8faeffeb
    ldrsh    r0, [r0, #4]             @ 020C0EA4 f400d0e1
    bl       sub_02106474             @ 020C0EA8 711501eb
    ldr      r2, [sl, #0x8c]          @ 020C0EAC 8c209ae5
    mov      r1, #0                   @ 020C0EB0 0010a0e3
    ldr      r4, [r2, #8]             @ 020C0EB4 084092e5
    mov      r2, #0x10                @ 020C0EB8 1020a0e3
    str      r7, [sp]                 @ 020C0EBC 00708de5
    str      r0, [sp, #4]             @ 020C0EC0 04008de5
    mov      r0, r4                   @ 020C0EC4 0400a0e1
    mov      r3, r1                   @ 020C0EC8 0130a0e1
    bl       sub_0208927C             @ 020C0ECC ea20ffeb
    mov      r0, r4                   @ 020C0ED0 0400a0e1
loc_020C0ED4:
    bl       sub_020892A4             @ 020C0ED4 f220ffeb
loc_020C0ED8:
    mov      r4, #8                   @ 020C0ED8 0840a0e3
    stm      sp, {r4, r6}             @ 020C0EDC 50008de8
    ldr      r0, [sl, #0x8c]          @ 020C0EE0 8c009ae5
    ldr      r1, [sb, #0x40]          @ 020C0EE4 401099e5
    ldr      r0, [r0, #8]             @ 020C0EE8 080090e5
    mov      r2, #0x28                @ 020C0EEC 2820a0e3
    mov      r3, #0x38                @ 020C0EF0 3830a0e3
    bl       sub_020B8598             @ 020C0EF4 a7ddffeb
    ldrsb    r1, [sb, #0x3c]          @ 020C0EF8 dc13d9e1
    ldrsb    r0, [sb, #0x3d]          @ 020C0EFC dd03d9e1
    cmp      r1, r0                   @ 020C0F00 000051e1
    movge    r1, r6                   @ 020C0F04 0610a0a1
    bge      loc_020C0F24             @ 020C0F08 050000aa
    add      r0, r1, #1               @ 020C0F0C 010081e2
    bl       sub_020CF768             @ 020C0F10 143a00eb
    ldr      r1, [sb, #0x40]          @ 020C0F14 401099e5
    sub      r1, r0, r1               @ 020C0F18 011040e0
    cmp      r1, #0                   @ 020C0F1C 000051e3
    movle    r1, r6                   @ 020C0F20 0610a0d1
loc_020C0F24:
    stm      sp, {r4, r6}             @ 020C0F24 50008de8
    ldr      r0, [sl, #0x8c]          @ 020C0F28 8c009ae5
    mov      r2, #0x28                @ 020C0F2C 2820a0e3
    ldr      r0, [r0, #8]             @ 020C0F30 080090e5
    mov      r3, #0x60                @ 020C0F34 6030a0e3
    bl       sub_020B8598             @ 020C0F38 96ddffeb
    b        loc_020C1170             @ 020C0F3C 8b0000ea
loc_020C0F40:
    bl       species_get_info         @ 020C0F40 24aeffeb
    mov      sb, #0                   @ 020C0F44 0090a0e3
    ldr      r1, [sl, #0x8c]          @ 020C0F48 8c109ae5
    mov      r5, r0                   @ 020C0F4C 0050a0e1
    mov      r6, #3                   @ 020C0F50 0360a0e3
    ldr      r0, [r1, #4]             @ 020C0F54 040091e5
    mov      r1, r6                   @ 020C0F58 0610a0e1
    mov      r2, sb                   @ 020C0F5C 0920a0e1
    mov      r3, sb                   @ 020C0F60 0930a0e1
    bl       sub_020B86B4             @ 020C0F64 d2ddffeb
    ldr      r0, [sl, #0x8c]          @ 020C0F68 8c009ae5
    mov      r1, #0xd                 @ 020C0F6C 0d10a0e3
    ldr      r0, [r0, #4]             @ 020C0F70 040090e5
    mov      r2, #0x18                @ 020C0F74 1820a0e3
    mov      r3, sb                   @ 020C0F78 0930a0e1
    bl       sub_020B8868             @ 020C0F7C 39deffeb
    ldr      r0, [sl, #0x8c]          @ 020C0F80 8c009ae5
    mov      r1, r6                   @ 020C0F84 0610a0e1
    ldr      r0, [r0, #4]             @ 020C0F88 040090e5
    mov      r2, #0x20                @ 020C0F8C 2020a0e3
    mov      r3, sb                   @ 020C0F90 0930a0e1
    bl       sub_020B86B4             @ 020C0F94 c6ddffeb
    ldr      r0, [sl, #0x8c]          @ 020C0F98 8c009ae5
    mov      r1, #2                   @ 020C0F9C 0210a0e3
    ldr      r0, [r0, #4]             @ 020C0FA0 040090e5
    mov      r2, #8                   @ 020C0FA4 0820a0e3
    mov      r3, #0x10                @ 020C0FA8 1030a0e3
    bl       sub_020B86B4             @ 020C0FAC c0ddffeb
    ldr      r0, [sl, #0x8c]          @ 020C0FB0 8c009ae5
    mov      r1, #6                   @ 020C0FB4 0610a0e3
    ldr      r0, [r0, #4]             @ 020C0FB8 040090e5
    mov      r2, #4                   @ 020C0FBC 0420a0e3
    mov      r3, #0x50                @ 020C0FC0 5030a0e3
    bl       sub_020B86B4             @ 020C0FC4 baddffeb
    ldr      r1, [r5]                 @ 020C0FC8 001095e5
    mov      r6, #5                   @ 020C0FCC 0560a0e3
    ldrh     r1, [r1, #0x12]          @ 020C0FD0 b211d1e1
    mov      r0, r6                   @ 020C0FD4 0600a0e1
    add      r2, sp, #8               @ 020C0FD8 08208de2
    lsl      r1, r1, #0x1d            @ 020C0FDC 811ea0e1
    lsr      r1, r1, #0x1d            @ 020C0FE0 a11ea0e1
    bl       sub_020C6E30             @ 020C0FE4 911700eb
    ldrh     r0, [sp, #0x16]          @ 020C0FE8 b601dde1
    bl       sub_02106474             @ 020C0FEC 201501eb
    ldr      r2, [sl, #0x8c]          @ 020C0FF0 8c209ae5
    sub      r6, r6, #6               @ 020C0FF4 066046e2
    ldr      r7, [r2, #4]             @ 020C0FF8 047092e5
    mov      r1, sb                   @ 020C0FFC 0910a0e1
    str      r6, [sp]                 @ 020C1000 00608de5
    str      r0, [sp, #4]             @ 020C1004 04008de5
    mov      r2, #0x60                @ 020C1008 6020a0e3
    mov      r0, r7                   @ 020C100C 0700a0e1
    mov      r3, sb                   @ 020C1010 0930a0e1
    bl       sub_0208927C             @ 020C1014 9820ffeb
    mov      r0, r7                   @ 020C1018 0700a0e1
    bl       sub_020892A4             @ 020C101C a020ffeb
    mov      fp, #1                   @ 020C1020 01b0a0e3
    mov      r8, sb                   @ 020C1024 0980a0e1

@ ======================================================================
@ sub_020C1028  [arm]  addr=0x020C1028 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA2EC, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C1028
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1028:
    .arm
    add      r0, sb, #0xf             @ 020C1028 0f0089e2
    lsl      r0, r0, #1               @ 020C102C 8000a0e1
    bl       sub_020CA2EC             @ 020C1030 ad2400eb
    mov      r2, r0                   @ 020C1034 0020a0e1
    mov      r0, sl                   @ 020C1038 0a00a0e1
    mov      r1, fp                   @ 020C103C 0b10a0e1
    bl       sub_020C8144             @ 020C1040 3f1c00eb
    ldr      r2, [sl, #0x8c]          @ 020C1044 8c209ae5
    mov      r1, r8                   @ 020C1048 0810a0e1
    ldr      r7, [r2, #8]             @ 020C104C 087092e5
    mul      r2, sb, r4               @ 020C1050 990402e0
    str      r6, [sp]                 @ 020C1054 00608de5
    str      r0, [sp, #4]             @ 020C1058 04008de5
    mov      r0, r7                   @ 020C105C 0700a0e1
    mov      r3, r8                   @ 020C1060 0830a0e1
    bl       sub_0208927C             @ 020C1064 8420ffeb
    mov      r0, r7                   @ 020C1068 0700a0e1
    bl       sub_020892A4             @ 020C106C 8c20ffeb
    add      r0, sb, #1               @ 020C1070 010089e2
    lsl      r0, r0, #0x10            @ 020C1074 0008a0e1
    asr      sb, r0, #0x10            @ 020C1078 4098a0e1
    cmp      sb, #3                   @ 020C107C 030059e3
    blt      sub_020C1028             @ 020C1080 e8ffffba
    mov      r0, #0x24                @ 020C1084 2400a0e3
    mov      r4, #0x28                @ 020C1088 2840a0e3
    mvn      r6, #0                   @ 020C108C 0060e0e3
    bl       sub_020CA2EC             @ 020C1090 952400eb
    mov      r2, r0                   @ 020C1094 0020a0e1
    mov      r0, sl                   @ 020C1098 0a00a0e1
    mov      r1, fp                   @ 020C109C 0b10a0e1
    bl       sub_020C8144             @ 020C10A0 271c00eb
    mov      sb, r0                   @ 020C10A4 0090a0e1
    mov      fp, #0x34                @ 020C10A8 34b0a0e3

@ ======================================================================
@ sub_020C10AC  [arm]  addr=0x020C10AC size=0xD8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0208927C, sub_020892A4, sub_020C10AC, sub_020C6E30, sub_02106474, sub_020B86B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C10AC:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C10AC 8c009ae5
    smulbb   r2, r8, r4               @ 020C10B0 880462e1
    ldr      r7, [r0, #8]             @ 020C10B4 087090e5
    mov      r1, fp                   @ 020C10B8 0b10a0e1
    mov      r0, r7                   @ 020C10BC 0700a0e1
    mov      r3, #0                   @ 020C10C0 0030a0e3
    add      r2, r2, #0x38            @ 020C10C4 382082e2
    stm      sp, {r6, sb}             @ 020C10C8 40028de8
    bl       sub_0208927C             @ 020C10CC 6a20ffeb
    mov      r0, r7                   @ 020C10D0 0700a0e1
    bl       sub_020892A4             @ 020C10D4 7220ffeb
    add      r0, r8, #1               @ 020C10D8 010088e2
    lsl      r0, r0, #0x10            @ 020C10DC 0008a0e1
    asr      r8, r0, #0x10            @ 020C10E0 4088a0e1
    cmp      r8, #2                   @ 020C10E4 020058e3
    blt      sub_020C10AC             @ 020C10E8 efffffba
    ldr      r0, [r5]                 @ 020C10EC 000095e5
    mov      r4, #6                   @ 020C10F0 0640a0e3
    ldrh     r1, [r0, #0x12]          @ 020C10F4 b211d0e1
    add      r2, sp, #8               @ 020C10F8 08208de2
    mov      r0, r4                   @ 020C10FC 0400a0e1
    lsl      r1, r1, #0x18            @ 020C1100 011ca0e1
    lsr      r1, r1, #0x1b            @ 020C1104 a11da0e1
    bl       sub_020C6E30             @ 020C1108 481700eb
    ldrh     r0, [sp, #0x18]          @ 020C110C b801dde1
    bl       sub_02106474             @ 020C1110 d71401eb
    ldr      r2, [sl, #0x8c]          @ 020C1114 8c209ae5
    mov      r1, #0                   @ 020C1118 0010a0e3
    ldr      r7, [r2, #8]             @ 020C111C 087092e5
    mov      r2, #0x10                @ 020C1120 1020a0e3
    str      r6, [sp]                 @ 020C1124 00608de5
    str      r0, [sp, #4]             @ 020C1128 04008de5
    mov      r0, r7                   @ 020C112C 0700a0e1
    mov      r3, r1                   @ 020C1130 0130a0e1
    bl       sub_0208927C             @ 020C1134 5020ffeb
    mov      r0, r7                   @ 020C1138 0700a0e1
    bl       sub_020892A4             @ 020C113C 5820ffeb
    ldr      r0, [sl, #0x8c]          @ 020C1140 8c009ae5
    mov      r1, r4                   @ 020C1144 0410a0e1
    ldr      r0, [r0, #8]             @ 020C1148 080090e5
    mov      r2, #0                   @ 020C114C 0020a0e3
    mov      r3, #0x38                @ 020C1150 3830a0e3
    bl       sub_020B86B4             @ 020C1154 56ddffeb
    ldr      r0, [sl, #0x8c]          @ 020C1158 8c009ae5
    mov      r1, r4                   @ 020C115C 0410a0e1
    ldr      r0, [r0, #8]             @ 020C1160 080090e5
    mov      r2, #0                   @ 020C1164 0020a0e3
    mov      r3, #0x60                @ 020C1168 6030a0e3
    bl       sub_020B86B4             @ 020C116C 50ddffeb
loc_020C1170:
    add      r7, sp, #8               @ 020C1170 08708de2
    mvn      r4, #0                   @ 020C1174 0040e0e3
    mov      sb, #0                   @ 020C1178 0090a0e3
    mov      r8, #4                   @ 020C117C 0480a0e3
    mov      r6, #2                   @ 020C1180 0260a0e3

@ ======================================================================
@ sub_020C1184  [arm]  addr=0x020C1184 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C6E30, obj_destroy, thunk_020CA2DC, sub_020B806C, obj_flags_clear, sub_020C1184
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1184:
    .arm
    ldr      r0, [r5]                 @ 020C1184 000095e5
    ldr      r0, [r0, #0x2c]          @ 020C1188 2c0090e5
    ldrsb    r1, [r0, sb]             @ 020C118C d91090e1
    cmp      r1, r4                   @ 020C1190 040051e1
    beq      loc_020C11FC             @ 020C1194 1800000a
    mov      r0, r8                   @ 020C1198 0800a0e1
    mov      r2, r7                   @ 020C119C 0720a0e1
    bl       sub_020C6E30             @ 020C11A0 221700eb
    ldr      r0, [sl, #0x8c]          @ 020C11A4 8c009ae5
    add      r0, r0, sb, lsl #2       @ 020C11A8 090180e0
    ldr      r0, [r0, #0x2c]          @ 020C11AC 2c0090e5
    bl       obj_destroy              @ 020C11B0 fb0effeb
    add      r0, sb, #7               @ 020C11B4 070089e2
    bl       thunk_020CA2DC           @ 020C11B8 472400eb
    ldr      r1, [sl, #0x20]          @ 020C11BC 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020C11C0 2c209ae5
    lsl      r1, r1, #0x10            @ 020C11C4 0118a0e1
    asr      r1, r1, #0x10            @ 020C11C8 4118a0e1
    lsl      r2, r2, #0x10            @ 020C11CC 0228a0e1
    asr      r2, r2, #0x10            @ 020C11D0 4228a0e1
    ldrsh    r3, [sp, #0x1c]          @ 020C11D4 fc31dde1
    bl       sub_020B806C             @ 020C11D8 a3dbffeb
    ldr      r2, [sl, #0x8c]          @ 020C11DC 8c209ae5
    mov      r1, r6                   @ 020C11E0 0610a0e1
    add      r2, r2, sb, lsl #2       @ 020C11E4 092182e0
    str      r0, [r2, #0x2c]          @ 020C11E8 2c0082e5
    ldr      r0, [sl, #0x8c]          @ 020C11EC 8c009ae5
    add      r0, r0, sb, lsl #2       @ 020C11F0 090180e0
    ldr      r0, [r0, #0x2c]          @ 020C11F4 2c0090e5
    bl       obj_flags_clear          @ 020C11F8 ab0fffeb
loc_020C11FC:
    add      r0, sb, #1               @ 020C11FC 010089e2
    lsl      r0, r0, #0x10            @ 020C1200 0008a0e1
    asr      sb, r0, #0x10            @ 020C1204 4098a0e1
    cmp      sb, #4                   @ 020C1208 040059e3
    blt      sub_020C1184             @ 020C120C dcffffba
    mov      r1, #0                   @ 020C1210 0010a0e3
    ldr      r2, [r5]                 @ 020C1214 002095e5
    mov      r3, r1                   @ 020C1218 0130a0e1

@ ======================================================================
@ sub_020C121C  [arm]  addr=0x020C121C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C121C, sub_020B8530
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C121C:
    .arm
    add      r0, r2, r3, lsl #1       @ 020C121C 830082e0
    ldrsh    r0, [r0, #0x16]          @ 020C1220 f601d0e1
    cmp      r0, r4                   @ 020C1224 040050e1
    cmpne    r0, #0x2c                @ 020C1228 2c005013
    addne    r0, r1, #1               @ 020C122C 01008112
    lslne    r0, r0, #0x10            @ 020C1230 0008a011
    asrne    r1, r0, #0x10            @ 020C1234 4018a011
    add      r0, r3, #1               @ 020C1238 010083e2
    lsl      r0, r0, #0x10            @ 020C123C 0008a0e1
    asr      r3, r0, #0x10            @ 020C1240 4038a0e1
    cmp      r3, #4                   @ 020C1244 040053e3
    blt      sub_020C121C             @ 020C1248 f3ffffba
    ldr      r0, [sl, #0x8c]          @ 020C124C 8c009ae5
    mov      r2, #8                   @ 020C1250 0820a0e3
    ldr      r0, [r0, #4]             @ 020C1254 040090e5
    mov      r3, #0x20                @ 020C1258 2030a0e3
    bl       sub_020B8530             @ 020C125C b3dcffeb
    add      sp, sp, #0x24            @ 020C1260 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C1264 f08fbde8

@ ======================================================================
@ sub_020C1268  [arm]  addr=0x020C1268 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1268:
    .arm
    stmdb    sp!, {lr}                @ 020C1268 00402de9
    sub      sp, sp, #0x14            @ 020C126C 14d04de2
    mov      r3, #0x10                @ 020C1270 1030a0e3
    add      r2, sp, #4               @ 020C1274 04208de2
    sub      ip, sp, #0xc             @ 020C1278 0cc04de2
    mov      lr, r0                   @ 020C127C 00e0a0e1
    str      r3, [sp, #4]             @ 020C1280 04308de5
    str      r1, [sp, #8]             @ 020C1284 08108de5
    ldm      r2, {r0, r1, r2, r3}     @ 020C1288 0f0092e8
    stm      ip, {r0, r1, r2, r3}     @ 020C128C 0f008ce8
    ldr      r0, [lr, #0x1c]          @ 020C1290 1c009ee5
    ldm      ip, {r1, r2, r3}         @ 020C1294 0e009ce8
    rsb      r0, r0, #1               @ 020C1298 010060e2
    lsl      r0, r0, #0x10            @ 020C129C 0008a0e1
    asr      r0, r0, #0x10            @ 020C12A0 4008a0e1
    bl       sub_020BBA54             @ 020C12A4 eae9ffeb
    add      sp, sp, #0x14            @ 020C12A8 14d08de2
    ldm      sp!, {pc}                @ 020C12AC 0080bde8

@ ======================================================================
@ sub_020C12B0  [arm]  addr=0x020C12B0 size=0x328  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA404, sub_020C7E50, sub_020CA470, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C12B0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C12B0 f8402de9
    sub      sp, sp, #8               @ 020C12B4 08d04de2
    mov      r5, r0                   @ 020C12B8 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020C12BC 8c0095e5
    mov      r2, #0                   @ 020C12C0 0020a0e3
    str      r2, [r0, #0x1d4]         @ 020C12C4 d42180e5
    ldr      r0, [r5, #0x8c]          @ 020C12C8 8c0095e5
    mov      r3, #1                   @ 020C12CC 0130a0e3
    add      r0, r0, #0x100           @ 020C12D0 010c80e2
    strh     r2, [r0, #0xf0]          @ 020C12D4 b02fc0e1
    ldr      r0, [r5, #0x8c]          @ 020C12D8 8c0095e5
    mov      r1, #2                   @ 020C12DC 0210a0e3
    add      r0, r0, #0x100           @ 020C12E0 010c80e2
    strh     r3, [r0, #0xf2]          @ 020C12E4 b23fc0e1
    ldr      r0, [r5, #0x8c]          @ 020C12E8 8c0095e5
    mov      r3, #3                   @ 020C12EC 0330a0e3
    add      r0, r0, #0x100           @ 020C12F0 010c80e2
    strh     r1, [r0, #0xf4]          @ 020C12F4 b41fc0e1
    ldr      r0, [r5, #0x8c]          @ 020C12F8 8c0095e5
    mov      r1, #4                   @ 020C12FC 0410a0e3
    add      r0, r0, #0x100           @ 020C1300 010c80e2
    strh     r3, [r0, #0xf6]          @ 020C1304 b63fc0e1
    ldr      r3, [r5, #0x8c]          @ 020C1308 8c3095e5
    mov      r0, #5                   @ 020C130C 0500a0e3
    add      r3, r3, #0x100           @ 020C1310 013c83e2
    strh     r1, [r3, #0xf8]          @ 020C1314 b81fc3e1
    ldr      r3, [r5, #0x34]          @ 020C1318 343095e5
    cmp      r3, #4                   @ 020C131C 040053e3
    bne      loc_020C133C             @ 020C1320 0500001a
    ldr      r3, [r5, #0x8c]          @ 020C1324 8c3095e5
    add      r3, r3, #0x100           @ 020C1328 013c83e2
    strh     r1, [r3, #0xf6]          @ 020C132C b61fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C1330 8c3095e5
    add      r3, r3, #0x100           @ 020C1334 013c83e2
    strh     r0, [r3, #0xf8]          @ 020C1338 b80fc3e1
loc_020C133C:
    ldr      r3, [r5, #0x40]          @ 020C133C 403095e5
    ldrh     r3, [r3]                 @ 020C1340 b030d3e1
    tst      r3, #0x100               @ 020C1344 010c13e3
    bne      loc_020C1354             @ 020C1348 0100001a
    tst      r3, #4                   @ 020C134C 040013e3
    beq      loc_020C1380             @ 020C1350 0a00000a
loc_020C1354:
    ldr      r6, [r5, #0x8c]          @ 020C1354 8c6095e5
    mov      r4, #1                   @ 020C1358 0140a0e3
    ldr      r3, [r6, #0x1d4]         @ 020C135C d43196e5
    orr      r3, r3, #0x10000         @ 020C1360 013883e3
    str      r3, [r6, #0x1d4]         @ 020C1364 d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C1368 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C136C cc2183e5
    ldr      r6, [r5, #0x48]          @ 020C1370 486095e5
    ldr      r3, [r5, #0x8c]          @ 020C1374 8c3095e5
    ldrsh    r6, [r6]                 @ 020C1378 f060d6e1
    b        loc_020C13F0             @ 020C137C 1b0000ea
loc_020C1380:
    tst      r3, #0x10                @ 020C1380 100013e3
    bne      loc_020C1390             @ 020C1384 0100001a
    tst      r3, #0x20                @ 020C1388 200013e3
    beq      loc_020C13BC             @ 020C138C 0a00000a
loc_020C1390:
    ldr      r7, [r5, #0x8c]          @ 020C1390 8c7095e5
    mov      r4, #0                   @ 020C1394 0040a0e3
    ldr      r3, [r7, #0x1d4]         @ 020C1398 d43197e5
    sub      r6, r4, #1               @ 020C139C 016044e2
    orr      r3, r3, #0x20000         @ 020C13A0 023883e3
    str      r3, [r7, #0x1d4]         @ 020C13A4 d43187e5
    ldr      r7, [r5, #0x5c]          @ 020C13A8 5c7095e5
    ldr      r3, [r5, #0x8c]          @ 020C13AC 8c3095e5
    str      r7, [r3, #0x1cc]         @ 020C13B0 cc7183e5
    ldr      r3, [r5, #0x8c]          @ 020C13B4 8c3095e5
    b        loc_020C13F0             @ 020C13B8 0c0000ea
loc_020C13BC:
    ldr      r3, [r5, #0x44]          @ 020C13BC 443095e5
    mov      r4, #0                   @ 020C13C0 0040a0e3
    ldrsh    r6, [r3]                 @ 020C13C4 f060d3e1
    sub      r3, r4, #1               @ 020C13C8 013044e2
    cmp      r6, r3                   @ 020C13CC 030056e1
    ldreq    r3, [r5, #0x8c]          @ 020C13D0 8c309505
    streq    r4, [r3, #0x1cc]         @ 020C13D4 cc418305
    addne    r3, r5, r6, lsl #2       @ 020C13D8 06318510
    ldrne    r6, [r3, #0x74]          @ 020C13DC 74609315
    ldrne    r3, [r5, #0x8c]          @ 020C13E0 8c309515
    strne    r6, [r3, #0x1cc]         @ 020C13E4 cc618315
    ldr      r3, [r5, #0x8c]          @ 020C13E8 8c3095e5
    mvn      r6, #0                   @ 020C13EC 0060e0e3
loc_020C13F0:
    add      r3, r3, #0x200           @ 020C13F0 023c83e2
    strh     r6, [r3, #0x1a]          @ 020C13F4 ba61c3e1
    ldr      r3, [r5, #0x34]          @ 020C13F8 343095e5
    cmp      r3, #0x46                @ 020C13FC 460053e3
    bne      loc_020C1434             @ 020C1400 0b00001a
    ldr      ip, [r5, #0x8c]          @ 020C1404 8cc095e5
    mov      r7, #6                   @ 020C1408 0670a0e3
    ldr      r3, [ip, #0x1d4]         @ 020C140C d4319ce5
    mov      r6, #7                   @ 020C1410 0760a0e3
    orr      r3, r3, #1               @ 020C1414 013083e3
    str      r3, [ip, #0x1d4]         @ 020C1418 d4318ce5
    ldr      r3, [r5, #0x8c]          @ 020C141C 8c3095e5
    add      r3, r3, #0x100           @ 020C1420 013c83e2
    strh     r7, [r3, #0xf6]          @ 020C1424 b67fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C1428 8c3095e5
    add      r3, r3, #0x100           @ 020C142C 013c83e2
    strh     r6, [r3, #0xf8]          @ 020C1430 b86fc3e1
loc_020C1434:
    ldr      r3, [r5, #0x34]          @ 020C1434 343095e5
    cmp      r3, #0x4a                @ 020C1438 4a0053e3
    bne      loc_020C1470             @ 020C143C 0b00001a
    ldr      r6, [r5, #0x8c]          @ 020C1440 8c6095e5
    ldr      r3, [r6, #0x1d4]         @ 020C1444 d43196e5
    orr      r3, r3, #2               @ 020C1448 023083e3
    str      r3, [r6, #0x1d4]         @ 020C144C d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C1450 8c3095e5
    add      r3, r3, #0x100           @ 020C1454 013c83e2
    strh     r1, [r3, #0xf6]          @ 020C1458 b61fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C145C 8c3095e5
    add      r3, r3, #0x100           @ 020C1460 013c83e2
    strh     r0, [r3, #0xf8]          @ 020C1464 b80fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C1468 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C146C cc2183e5
loc_020C1470:
    ldr      r3, [r5, #0x34]          @ 020C1470 343095e5
    cmp      r3, #0x4e                @ 020C1474 4e0053e3
    bne      loc_020C14AC             @ 020C1478 0b00001a
    ldr      r6, [r5, #0x8c]          @ 020C147C 8c6095e5
    ldr      r3, [r6, #0x1d4]         @ 020C1480 d43196e5
    orr      r3, r3, #4               @ 020C1484 043083e3
    str      r3, [r6, #0x1d4]         @ 020C1488 d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C148C 8c3095e5
    add      r3, r3, #0x100           @ 020C1490 013c83e2
    strh     r1, [r3, #0xf6]          @ 020C1494 b61fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C1498 8c3095e5
    add      r3, r3, #0x100           @ 020C149C 013c83e2
    strh     r0, [r3, #0xf8]          @ 020C14A0 b80fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C14A4 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C14A8 cc2183e5
loc_020C14AC:
    ldr      r3, [r5, #0x34]          @ 020C14AC 343095e5
    cmp      r3, #0x52                @ 020C14B0 520053e3
    bne      loc_020C14E8             @ 020C14B4 0b00001a
    ldr      r6, [r5, #0x8c]          @ 020C14B8 8c6095e5
    ldr      r3, [r6, #0x1d4]         @ 020C14BC d43196e5
    orr      r3, r3, #8               @ 020C14C0 083083e3
    str      r3, [r6, #0x1d4]         @ 020C14C4 d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C14C8 8c3095e5
    add      r3, r3, #0x100           @ 020C14CC 013c83e2
    strh     r1, [r3, #0xf6]          @ 020C14D0 b61fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C14D4 8c3095e5
    add      r3, r3, #0x100           @ 020C14D8 013c83e2
    strh     r0, [r3, #0xf8]          @ 020C14DC b80fc3e1
    ldr      r3, [r5, #0x8c]          @ 020C14E0 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C14E4 cc2183e5
loc_020C14E8:
    ldr      r3, [r5, #0x34]          @ 020C14E8 343095e5
    cmp      r3, #0x58                @ 020C14EC 580053e3
    bne      loc_020C150C             @ 020C14F0 0500001a
    ldr      r6, [r5, #0x8c]          @ 020C14F4 8c6095e5
    ldr      r3, [r6, #0x1d4]         @ 020C14F8 d43196e5
    orr      r3, r3, #0x10            @ 020C14FC 103083e3
    str      r3, [r6, #0x1d4]         @ 020C1500 d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C1504 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C1508 cc2183e5
loc_020C150C:
    ldr      r3, [r5, #0x34]          @ 020C150C 343095e5
    cmp      r3, #0x5c                @ 020C1510 5c0053e3
    bne      loc_020C1530             @ 020C1514 0500001a
    ldr      r6, [r5, #0x8c]          @ 020C1518 8c6095e5
    ldr      r3, [r6, #0x1d4]         @ 020C151C d43196e5
    orr      r3, r3, #0x20            @ 020C1520 203083e3
    str      r3, [r6, #0x1d4]         @ 020C1524 d43186e5
    ldr      r3, [r5, #0x8c]          @ 020C1528 8c3095e5
    str      r2, [r3, #0x1cc]         @ 020C152C cc2183e5
loc_020C1530:
    ldr      r2, [r5, #0x34]          @ 020C1530 342095e5
    cmp      r2, #0x6c                @ 020C1534 6c0052e3
    bne      loc_020C1564             @ 020C1538 0900001a
    ldr      r3, [r5, #0x8c]          @ 020C153C 8c3095e5
    ldr      r2, [r3, #0x1d4]         @ 020C1540 d42193e5
    orr      r2, r2, #0x40            @ 020C1544 402082e3
    str      r2, [r3, #0x1d4]         @ 020C1548 d42183e5
    ldr      r2, [r5, #0x8c]          @ 020C154C 8c2095e5
    add      r2, r2, #0x100           @ 020C1550 012c82e2
    strh     r1, [r2, #0xf6]          @ 020C1554 b61fc2e1
    ldr      r1, [r5, #0x8c]          @ 020C1558 8c1095e5
    add      r1, r1, #0x100           @ 020C155C 011c81e2
    strh     r0, [r1, #0xf8]          @ 020C1560 b80fc1e1
loc_020C1564:
    mov      r7, #0                   @ 020C1564 0070a0e3
    mov      r0, r7                   @ 020C1568 0700a0e1
    bl       sub_020CA404             @ 020C156C a42300eb
    mov      r6, #1                   @ 020C1570 0160a0e3
    mov      r1, r0                   @ 020C1574 0010a0e1
    mov      r0, r5                   @ 020C1578 0500a0e1
    mov      r2, r6                   @ 020C157C 0620a0e1
    bl       sub_020C7E50             @ 020C1580 321a00eb
    mov      r0, r7                   @ 020C1584 0700a0e1
    bl       sub_020CA470             @ 020C1588 b82300eb
    sub      r1, r6, #2               @ 020C158C 021046e2
    str      r1, [sp]                 @ 020C1590 00108de5
    str      r1, [sp, #4]             @ 020C1594 04108de5
    ldr      r1, [r5, #0x20]          @ 020C1598 201095e5
    ldr      r2, [r5, #0x24]          @ 020C159C 242095e5
    lsl      r1, r1, #0x10            @ 020C15A0 0118a0e1
    asr      r1, r1, #0x10            @ 020C15A4 4118a0e1
    lsl      r2, r2, #0x10            @ 020C15A8 0228a0e1
    asr      r2, r2, #0x10            @ 020C15AC 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020C15B0 283095e5
    lsl      r3, r3, #0x10            @ 020C15B4 0338a0e1
    asr      r3, r3, #0x10            @ 020C15B8 4338a0e1
    bl       sub_020B802C             @ 020C15BC 9adaffeb
    mov      r0, r7                   @ 020C15C0 0700a0e1
    bl       resource_ref_acquire     @ 020C15C4 d81dffeb
    mov      r0, #3                   @ 020C15C8 0300a0e3
    bl       resource_ref_acquire     @ 020C15CC d61dffeb
    mov      r0, r6                   @ 020C15D0 0600a0e1
    bl       resource_ref_acquire     @ 020C15D4 d41dffeb

@ ======================================================================
@ sub_020C15D8  [arm]  addr=0x020C15D8 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA460, sub_020B8320, sub_020892D0, sub_020C15D8, sub_020C6B4C, thunk_020CA418, sub_020C6D20
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C15D8:
    .arm
    add      r0, r7, #1               @ 020C15D8 010087e2
    bl       thunk_020CA460           @ 020C15DC 9f2300eb
    ldr      r2, [r5, #0x28]          @ 020C15E0 282095e5
    mov      r1, r0                   @ 020C15E4 0010a0e1
    lsl      r0, r2, #0x10            @ 020C15E8 0208a0e1
    asr      r0, r0, #0x10            @ 020C15EC 4008a0e1
    str      r0, [sp]                 @ 020C15F0 00008de5
    ldr      r0, [r5, #0x24]          @ 020C15F4 240095e5
    ldr      r6, [r5, #0x8c]          @ 020C15F8 8c6095e5
    ldr      r2, [r5, #0x20]          @ 020C15FC 202095e5
    sub      r0, r0, #1               @ 020C1600 010040e2
    lsl      r2, r2, #0x10            @ 020C1604 0228a0e1
    lsl      r3, r0, #0x10            @ 020C1608 0038a0e1
    ldr      r0, [r6, r7, lsl #2]     @ 020C160C 070196e7
    asr      r2, r2, #0x10            @ 020C1610 4228a0e1
    asr      r3, r3, #0x10            @ 020C1614 4338a0e1
    bl       sub_020B8320             @ 020C1618 40dbffeb
    ldr      r0, [r5, #0x8c]          @ 020C161C 8c0095e5
    ldr      r0, [r0, r7, lsl #2]     @ 020C1620 070190e7
    bl       sub_020892D0             @ 020C1624 291fffeb
    add      r0, r7, #1               @ 020C1628 010087e2
    lsl      r0, r0, #0x10            @ 020C162C 0008a0e1
    asr      r7, r0, #0x10            @ 020C1630 4078a0e1
    cmp      r7, #5                   @ 020C1634 050057e3
    blt      sub_020C15D8             @ 020C1638 e6ffffba
    mov      r7, #0                   @ 020C163C 0070a0e3
    mov      r0, r5                   @ 020C1640 0500a0e1
    mov      r1, r7                   @ 020C1644 0710a0e1
    bl       sub_020C6B4C             @ 020C1648 3f1500eb
    mov      r0, r7                   @ 020C164C 0700a0e1
    bl       thunk_020CA418           @ 020C1650 702300eb
    mov      r1, r0                   @ 020C1654 0010a0e1
    mov      r0, r5                   @ 020C1658 0500a0e1
    mov      r2, #9                   @ 020C165C 0920a0e3
    bl       sub_020C6D20             @ 020C1660 ae1500eb
    mvn      r6, #0                   @ 020C1664 0060e0e3

@ ======================================================================
@ sub_020C1668  [arm]  addr=0x020C1668 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA484, sub_020B8DA8, sub_020C1668
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1668:
    .arm
    mov      r0, r7                   @ 020C1668 0700a0e1
    bl       sub_020CA484             @ 020C166C 842300eb
    str      r6, [sp]                 @ 020C1670 00608de5
    ldr      r1, [r5, #0x20]          @ 020C1674 201095e5
    ldr      r2, [r5, #0x2c]          @ 020C1678 2c2095e5
    lsl      r1, r1, #0x10            @ 020C167C 0118a0e1
    lsl      r2, r2, #0x10            @ 020C1680 0228a0e1
    mov      r3, r6                   @ 020C1684 0630a0e1
    asr      r1, r1, #0x10            @ 020C1688 4118a0e1
    asr      r2, r2, #0x10            @ 020C168C 4228a0e1
    bl       sub_020B8DA8             @ 020C1690 c4ddffeb
    add      r1, r7, #1               @ 020C1694 011087e2
    ldr      r2, [r5, #0x8c]          @ 020C1698 8c2095e5
    lsl      r1, r1, #0x10            @ 020C169C 0118a0e1
    add      r2, r2, r7, lsl #2       @ 020C16A0 072182e0
    asr      r7, r1, #0x10            @ 020C16A4 4178a0e1
    str      r0, [r2, #0xf4]          @ 020C16A8 f40082e5
    cmp      r7, #2                   @ 020C16AC 020057e3
    blt      sub_020C1668             @ 020C16B0 ecffffba
    mov      r7, #0                   @ 020C16B4 0070a0e3
    mov      r6, r7                   @ 020C16B8 0760a0e1

@ ======================================================================
@ sub_020C16BC  [arm]  addr=0x020C16BC size=0x12C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA498, sub_020B8E74, sub_020C16BC, format_020C80DC, sub_020CA43C, obj_destroy, thunk_020CA418, sub_020B806C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C16BC:
    .arm
    mov      r0, r7                   @ 020C16BC 0700a0e1
    bl       sub_020CA498             @ 020C16C0 742300eb
    ldr      r1, [r5, #0x20]          @ 020C16C4 201095e5
    ldr      r2, [r5, #0x2c]          @ 020C16C8 2c2095e5
    lsl      r1, r1, #0x10            @ 020C16CC 0118a0e1
    lsl      r2, r2, #0x10            @ 020C16D0 0228a0e1
    mov      r3, r6                   @ 020C16D4 0630a0e1
    asr      r1, r1, #0x10            @ 020C16D8 4118a0e1
    asr      r2, r2, #0x10            @ 020C16DC 4228a0e1
    bl       sub_020B8E74             @ 020C16E0 e3ddffeb
    add      r1, r7, #1               @ 020C16E4 011087e2
    ldr      r2, [r5, #0x8c]          @ 020C16E8 8c2095e5
    lsl      r1, r1, #0x10            @ 020C16EC 0118a0e1
    add      r2, r2, r7, lsl #2       @ 020C16F0 072182e0
    asr      r7, r1, #0x10            @ 020C16F4 4178a0e1
    str      r0, [r2, #0x124]         @ 020C16F8 240182e5
    cmp      r7, #2                   @ 020C16FC 020057e3
    blt      sub_020C16BC             @ 020C1700 edffffba
    mov      r0, r5                   @ 020C1704 0500a0e1
    mov      r1, #1                   @ 020C1708 0110a0e3
    bl       format_020C80DC          @ 020C170C 721a00eb
    ldr      r0, [r5, #0x8c]          @ 020C1710 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C1714 d40190e5
    tst      r0, #1                   @ 020C1718 010010e3
    movne    r6, #0x11                @ 020C171C 1160a013
    bne      loc_020C1768             @ 020C1720 1000001a
    tst      r0, #2                   @ 020C1724 020010e3
    bne      loc_020C1734             @ 020C1728 0100001a
    tst      r0, #4                   @ 020C172C 040010e3
    beq      loc_020C173C             @ 020C1730 0100000a
loc_020C1734:
    mov      r6, #0x13                @ 020C1734 1360a0e3
    b        loc_020C1768             @ 020C1738 0a0000ea
loc_020C173C:
    tst      r0, #8                   @ 020C173C 080010e3
    movne    r6, #0x14                @ 020C1740 1460a013
    bne      loc_020C1768             @ 020C1744 0700001a
    tst      r0, #0x10                @ 020C1748 100010e3
    bne      loc_020C1758             @ 020C174C 0100001a
    tst      r0, #0x20                @ 020C1750 200010e3
    beq      loc_020C1760             @ 020C1754 0100000a
loc_020C1758:
    mov      r6, #0x12                @ 020C1758 1260a0e3
    b        loc_020C1768             @ 020C175C 010000ea
loc_020C1760:
    tst      r0, #0x40                @ 020C1760 400010e3
    movne    r6, #0x16                @ 020C1764 1660a013
loc_020C1768:
    cmp      r6, #0                   @ 020C1768 000056e3
    beq      loc_020C17B8             @ 020C176C 1100000a
    lsl      r0, r6, #1               @ 020C1770 8600a0e1
    bl       sub_020CA43C             @ 020C1774 302300eb
    ldr      r1, [r5, #0x8c]          @ 020C1778 8c1095e5
    mov      r6, r0                   @ 020C177C 0060a0e1
    ldr      r0, [r1, #0x38]          @ 020C1780 380091e5
    bl       obj_destroy              @ 020C1784 860dffeb
    mov      r0, #4                   @ 020C1788 0400a0e3
    bl       thunk_020CA418           @ 020C178C 212300eb
    mov      r3, r6                   @ 020C1790 0630a0e1
    ldr      r1, [r5, #0x20]          @ 020C1794 201095e5
    ldr      r2, [r5, #0x2c]          @ 020C1798 2c2095e5
    lsl      r1, r1, #0x10            @ 020C179C 0118a0e1
    asr      r1, r1, #0x10            @ 020C17A0 4118a0e1
    lsl      r2, r2, #0x10            @ 020C17A4 0228a0e1
    asr      r2, r2, #0x10            @ 020C17A8 4228a0e1
    bl       sub_020B806C             @ 020C17AC 2edaffeb
    ldr      r1, [r5, #0x8c]          @ 020C17B0 8c1095e5
    str      r0, [r1, #0x38]          @ 020C17B4 380081e5
loc_020C17B8:
    ldr      r2, [r5, #0x8c]          @ 020C17B8 8c2095e5
    mov      r0, r5                   @ 020C17BC 0500a0e1
    add      r1, r2, #0x200           @ 020C17C0 021c82e2
    ldrsh    r3, [r1, #0x1a]          @ 020C17C4 fa31d1e1
    ldr      r2, [r2, #0x1cc]         @ 020C17C8 cc2192e5
    mov      r1, r4                   @ 020C17CC 0410a0e1
    bl       sub_020C1968             @ 020C17D0 640000eb
    add      sp, sp, #8               @ 020C17D4 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020C17D8 f880bde8
    .word    0xE59FC000          @ 020C17DC
    .word    0xE12FFF1C          @ 020C17E0
    .word    0x02079140          @ 020C17E4 | func pointer -> task_get_current

@ ======================================================================
@ sub_020C17E8  [arm]  addr=0x020C17E8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C17E8:
    .arm
    push     {r4, r5, r6, lr}         @ 020C17E8 70402de9
    bl       task_get_current         @ 020C17EC 53defeeb
    mov      r4, r0                   @ 020C17F0 0040a0e1
    mov      r5, #0                   @ 020C17F4 0050a0e3

@ ======================================================================
@ sub_020C17F8  [arm]  addr=0x020C17F8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020C17F8, resource_ref_release, sub_020C6B4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C17F8:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C17F8 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020C17FC 050190e7
    bl       sub_020B8308             @ 020C1800 c0daffeb
    add      r0, r5, #1               @ 020C1804 010085e2
    lsl      r0, r0, #0x10            @ 020C1808 0008a0e1
    asr      r5, r0, #0x10            @ 020C180C 4058a0e1
    cmp      r5, #5                   @ 020C1810 050055e3
    blt      sub_020C17F8             @ 020C1814 f7ffffba
    mov      r6, #0                   @ 020C1818 0060a0e3
    mov      r0, r6                   @ 020C181C 0600a0e1
    bl       resource_ref_release     @ 020C1820 5f1dffeb
    mov      r0, #3                   @ 020C1824 0300a0e3
    bl       resource_ref_release     @ 020C1828 5d1dffeb
    mov      r5, #1                   @ 020C182C 0150a0e3
    mov      r0, r5                   @ 020C1830 0500a0e1
    bl       resource_ref_release     @ 020C1834 5a1dffeb
    mov      r0, r4                   @ 020C1838 0400a0e1
    mov      r1, r5                   @ 020C183C 0510a0e1
    bl       sub_020C6B4C             @ 020C1840 c11400eb

@ ======================================================================
@ sub_020C1844  [arm]  addr=0x020C1844 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8E68, sub_020C1844
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1844:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C1844 8c0094e5
    add      r0, r0, r6, lsl #2       @ 020C1848 060180e0
    ldr      r0, [r0, #0xf4]          @ 020C184C f40090e5
    bl       thunk_020B8E68           @ 020C1850 84ddffeb
    add      r0, r6, #1               @ 020C1854 010086e2
    lsl      r0, r0, #0x10            @ 020C1858 0008a0e1
    asr      r6, r0, #0x10            @ 020C185C 4068a0e1
    cmp      r6, #2                   @ 020C1860 020056e3
    blt      sub_020C1844             @ 020C1864 f6ffffba
    mov      r5, #0                   @ 020C1868 0050a0e3

@ ======================================================================
@ sub_020C186C  [arm]  addr=0x020C186C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8F48, sub_020C186C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C186C:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C186C 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020C1870 050180e0
    ldr      r0, [r0, #0x124]         @ 020C1874 240190e5
    bl       thunk_020B8F48           @ 020C1878 b2ddffeb
    add      r0, r5, #1               @ 020C187C 010085e2
    lsl      r0, r0, #0x10            @ 020C1880 0008a0e1
    asr      r5, r0, #0x10            @ 020C1884 4058a0e1
    cmp      r5, #2                   @ 020C1888 020055e3
    blt      sub_020C186C             @ 020C188C f6ffffba
    mov      r5, #1                   @ 020C1890 0150a0e3
    mov      r0, r4                   @ 020C1894 0400a0e1
    mov      r1, r5                   @ 020C1898 0510a0e1
    bl       sub_020C7EFC             @ 020C189C 961900eb
    mov      r0, r4                   @ 020C18A0 0400a0e1
    mov      r1, r5                   @ 020C18A4 0510a0e1
    bl       sub_020C812C             @ 020C18A8 1f1a00eb
    pop      {r4, r5, r6, pc}         @ 020C18AC 7080bde8
    .word    0xE92D000F          @ 020C18B0

@ ======================================================================
@ sub_020C18B4  [arm]  addr=0x020C18B4 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8368, sub_020C1968
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C18B4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C18B4 f8402de9
    sub      sp, sp, #0x18            @ 020C18B8 18d04de2
    add      r4, sp, #0               @ 020C18BC 00408de2
    mov      r7, r0                   @ 020C18C0 0070a0e1
    mov      r0, r4                   @ 020C18C4 0400a0e1
    ldrsh    r6, [sp, #0x3c]          @ 020C18C8 fc63dde1
    ldr      r5, [sp, #0x38]          @ 020C18CC 38509de5
    bl       sub_020C8368             @ 020C18D0 a41a00eb
    ldr      r0, [sp, #0x34]          @ 020C18D4 34009de5
    cmp      r0, #0                   @ 020C18D8 000050e3
    bne      loc_020C1920             @ 020C18DC 0f00001a
    ldr      r0, [r7, #0x44]          @ 020C18E0 440097e5
    mov      r2, #0                   @ 020C18E4 0020a0e3
    strh     r6, [r0]                 @ 020C18E8 b060c0e1
    ldr      r1, [r7, #0x8c]          @ 020C18EC 8c1097e5
    sub      r0, r2, #1               @ 020C18F0 010042e2
    str      r2, [r1, #0x1cc]         @ 020C18F4 cc2181e5
    cmp      r6, r0                   @ 020C18F8 000056e1
    ldrne    r1, [r4, r6, lsl #2]     @ 020C18FC 06119417
    ldrne    r0, [r7, #0x8c]          @ 020C1900 8c009715
    strne    r1, [r0, #0x1cc]         @ 020C1904 cc118015
    ldr      r0, [r7, #0x8c]          @ 020C1908 8c0097e5
    mov      r1, #0                   @ 020C190C 0010a0e3
    ldr      r2, [r0, #0x1cc]         @ 020C1910 cc2190e5
    mov      r0, r7                   @ 020C1914 0700a0e1
    sub      r3, r1, #1               @ 020C1918 013041e2
    bl       sub_020C1968             @ 020C191C 110000eb
loc_020C1920:
    ldr      r0, [sp, #0x34]          @ 020C1920 34009de5
    cmp      r0, #0xd                 @ 020C1924 0d0050e3
    addne    sp, sp, #0x18            @ 020C1928 18d08d12
    popne    {r3, r4, r5, r6, r7, lr} @ 020C192C f840bd18
    addne    sp, sp, #0x10            @ 020C1930 10d08d12
    bxne     lr                       @ 020C1934 1eff2f11
    ldr      r0, [r7, #0x8c]          @ 020C1938 8c0097e5
    mov      r1, #0                   @ 020C193C 0010a0e3
    str      r5, [r0, #0x1cc]         @ 020C1940 cc5180e5
    ldr      r2, [r7, #0x8c]          @ 020C1944 8c2097e5
    mov      r0, r7                   @ 020C1948 0700a0e1
    ldr      r2, [r2, #0x1cc]         @ 020C194C cc2192e5
    sub      r3, r1, #1               @ 020C1950 013041e2
    bl       sub_020C1968             @ 020C1954 030000eb
    add      sp, sp, #0x18            @ 020C1958 18d08de2
    pop      {r3, r4, r5, r6, r7, lr} @ 020C195C f840bde8
    add      sp, sp, #0x10            @ 020C1960 10d08de2
    bx       lr                       @ 020C1964 1eff2fe1

@ ======================================================================
@ sub_020C1968  [arm]  addr=0x020C1968 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C1968:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C1968 f04f2de9
    sub      sp, sp, #0x5c            @ 020C196C 5cd04de2
    movs     r4, r1                   @ 020C1970 0140b0e1
    mov      sb, r0                   @ 020C1974 0090a0e1
    str      r2, [sp, #8]             @ 020C1978 08208de5
    str      r3, [sp, #0xc]           @ 020C197C 0c308de5
    mvn      r5, #0                   @ 020C1980 0050e0e3
    mov      r6, #2                   @ 020C1984 0260a0e3
    mov      r1, #0                   @ 020C1988 0010a0e3
    bne      loc_020C1998             @ 020C198C 0100001a
    movs     r0, r2                   @ 020C1990 0200b0e1
    subeq    r1, r1, #1               @ 020C1994 01104102
loc_020C1998:
    cmp      r4, #1                   @ 020C1998 010054e3
    ldreq    r0, [sp, #0xc]           @ 020C199C 0c009d05
    mov      r7, #0                   @ 020C19A0 0070a0e3
    cmpeq    r0, r5                   @ 020C19A4 05005001
    moveq    r1, r5                   @ 020C19A8 0510a001
    cmp      r1, r5                   @ 020C19AC 050051e1
    bne      loc_020C1AC0             @ 020C19B0 4200001a
    ldr      r4, [pc, #0xaa4]         @ 020C19B4 a44a9fe5 | ptr 0x0215AAA8
    mov      r6, r7                   @ 020C19B8 0760a0e1

@ ======================================================================
@ sub_020C19BC  [arm]  addr=0x020C19BC size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_0208927C, sub_020892A4, sub_020C19BC, obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C19BC:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C19BC 8c0099e5
    ldr      r0, [r0, r7, lsl #2]     @ 020C19C0 070190e7
    bl       sub_020892D0             @ 020C19C4 411effeb
    ldr      r0, [sb, #0x8c]          @ 020C19C8 8c0099e5
    mov      r1, r6                   @ 020C19CC 0610a0e1
    ldr      r8, [r0, r7, lsl #2]     @ 020C19D0 078190e7
    mov      r2, r6                   @ 020C19D4 0620a0e1
    str      r5, [sp]                 @ 020C19D8 00508de5
    mov      r0, r8                   @ 020C19DC 0800a0e1
    mov      r3, r6                   @ 020C19E0 0630a0e1
    str      r4, [sp, #4]             @ 020C19E4 04408de5
    bl       sub_0208927C             @ 020C19E8 231effeb
    mov      r0, r8                   @ 020C19EC 0800a0e1
    bl       sub_020892A4             @ 020C19F0 2b1effeb
    add      r0, r7, #1               @ 020C19F4 010087e2
    lsl      r0, r0, #0x10            @ 020C19F8 0008a0e1
    asr      r7, r0, #0x10            @ 020C19FC 4078a0e1
    cmp      r7, #5                   @ 020C1A00 050057e3
    blt      sub_020C19BC             @ 020C1A04 ecffffba
    ldr      r0, [sb, #0x8c]          @ 020C1A08 8c0099e5
    mov      r4, #2                   @ 020C1A0C 0240a0e3
    ldr      r0, [r0, #0x28]          @ 020C1A10 280090e5
    mov      r1, r4                   @ 020C1A14 0410a0e1
    mov      r5, #0                   @ 020C1A18 0050a0e3
    bl       obj_flags_set            @ 020C1A1C 980dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1A20 8c0099e5
    mov      r1, r4                   @ 020C1A24 0410a0e1
    ldr      r0, [r0, #0x2c]          @ 020C1A28 2c0090e5
    bl       obj_flags_set            @ 020C1A2C 940dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1A30 8c0099e5
    mov      r1, r4                   @ 020C1A34 0410a0e1
    ldr      r0, [r0, #0x34]          @ 020C1A38 340090e5
    bl       obj_flags_set            @ 020C1A3C 900dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1A40 8c0099e5
    mov      r1, r4                   @ 020C1A44 0410a0e1
    ldr      r0, [r0, #0x30]          @ 020C1A48 300090e5
    bl       obj_flags_set            @ 020C1A4C 8c0dffeb

@ ======================================================================
@ sub_020C1A50  [arm]  addr=0x020C1A50 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020C1A50, sub_020B8E2C, thunk_020B8F3C, obj_flags_clear
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1A50:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C1A50 8c0099e5
    mov      r1, r4                   @ 020C1A54 0410a0e1
    add      r0, r0, r6, lsl #2       @ 020C1A58 060180e0
    ldr      r0, [r0, #0x3c]          @ 020C1A5C 3c0090e5
    bl       obj_flags_set            @ 020C1A60 870dffeb
    add      r0, r6, #1               @ 020C1A64 010086e2
    lsl      r0, r0, #0x10            @ 020C1A68 0008a0e1
    asr      r6, r0, #0x10            @ 020C1A6C 4068a0e1
    cmp      r6, #4                   @ 020C1A70 040056e3
    blt      sub_020C1A50             @ 020C1A74 f5ffffba
    ldr      r0, [sb, #0x8c]          @ 020C1A78 8c0099e5
    mov      r1, r5                   @ 020C1A7C 0510a0e1
    ldr      r0, [r0, #0xf4]          @ 020C1A80 f40090e5
    mov      r2, r5                   @ 020C1A84 0520a0e1
    bl       sub_020B8E2C             @ 020C1A88 e7dcffeb
    ldr      r0, [sb, #0x8c]          @ 020C1A8C 8c0099e5
    mov      r1, r5                   @ 020C1A90 0510a0e1
    ldr      r0, [r0, #0xf8]          @ 020C1A94 f80090e5
    mov      r2, r5                   @ 020C1A98 0520a0e1
    bl       sub_020B8E2C             @ 020C1A9C e2dcffeb
    ldr      r0, [sb, #0x8c]          @ 020C1AA0 8c0099e5
    ldr      r0, [r0, #0x124]         @ 020C1AA4 240190e5
    bl       thunk_020B8F3C           @ 020C1AA8 23ddffeb
    ldr      r0, [sb, #0x8c]          @ 020C1AAC 8c0099e5
    ldr      r0, [r0, #0x128]         @ 020C1AB0 280190e5
    bl       thunk_020B8F3C           @ 020C1AB4 20ddffeb
    add      sp, sp, #0x5c            @ 020C1AB8 5cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C1ABC f08fbde8
loc_020C1AC0:
    ldr      r0, [sb, #0x8c]          @ 020C1AC0 8c0099e5
    mov      r1, r6                   @ 020C1AC4 0610a0e1
    ldr      r0, [r0, #0x28]          @ 020C1AC8 280090e5
    bl       obj_flags_clear          @ 020C1ACC 760dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1AD0 8c0099e5
    mov      r1, r6                   @ 020C1AD4 0610a0e1
    ldr      r0, [r0, #0x2c]          @ 020C1AD8 2c0090e5
    bl       obj_flags_clear          @ 020C1ADC 720dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1AE0 8c0099e5
    mov      r1, r6                   @ 020C1AE4 0610a0e1
    ldr      r0, [r0, #0x34]          @ 020C1AE8 340090e5
    bl       obj_flags_clear          @ 020C1AEC 6e0dffeb
    ldr      r0, [sb, #0x8c]          @ 020C1AF0 8c0099e5
    mov      r1, r6                   @ 020C1AF4 0610a0e1
    ldr      r0, [r0, #0x30]          @ 020C1AF8 300090e5
    bl       obj_flags_clear          @ 020C1AFC 6a0dffeb

@ ======================================================================
@ sub_020C1B00  [arm]  addr=0x020C1B00 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020C1B00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1B00:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C1B00 8c0099e5
    mov      r1, r6                   @ 020C1B04 0610a0e1
    add      r0, r0, r7, lsl #2       @ 020C1B08 070180e0
    ldr      r0, [r0, #0x3c]          @ 020C1B0C 3c0090e5
    mvn      r5, #0                   @ 020C1B10 0050e0e3
    bl       obj_flags_set            @ 020C1B14 5a0dffeb
    add      r0, r7, #1               @ 020C1B18 010087e2
    lsl      r0, r0, #0x10            @ 020C1B1C 0008a0e1
    asr      r7, r0, #0x10            @ 020C1B20 4078a0e1
    cmp      r7, #4                   @ 020C1B24 040057e3
    blt      sub_020C1B00             @ 020C1B28 f4ffffba
    mov      r8, #0                   @ 020C1B2C 0080a0e3
    mov      sl, #1                   @ 020C1B30 01a0a0e3
    mov      r7, r8                   @ 020C1B34 0870a0e1

@ ======================================================================
@ sub_020C1B38  [arm]  addr=0x020C1B38 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA43C, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C1B38
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1B38:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C1B38 8c0099e5
    add      r0, r0, r8, lsl #1       @ 020C1B3C 880080e0
    add      r0, r0, #0x100           @ 020C1B40 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C1B44 f00fd0e1
    lsl      r0, r0, #1               @ 020C1B48 8000a0e1
    bl       sub_020CA43C             @ 020C1B4C 3a2200eb
    strh     r0, [sp, #0x20]          @ 020C1B50 b002cde1
    ldrsh    r2, [sp, #0x20]          @ 020C1B54 f022dde1
    mov      r0, sb                   @ 020C1B58 0900a0e1
    mov      r1, sl                   @ 020C1B5C 0a10a0e1
    bl       sub_020C8144             @ 020C1B60 771900eb
    ldr      r2, [sb, #0x8c]          @ 020C1B64 8c2099e5
    mov      r1, r7                   @ 020C1B68 0710a0e1
    ldr      r6, [r2]                 @ 020C1B6C 006092e5
    lsl      r2, r8, #4               @ 020C1B70 0822a0e1
    str      r5, [sp]                 @ 020C1B74 00508de5
    str      r0, [sp, #4]             @ 020C1B78 04008de5
    mov      r0, r6                   @ 020C1B7C 0600a0e1
    mov      r3, r7                   @ 020C1B80 0730a0e1
    bl       sub_0208927C             @ 020C1B84 bc1dffeb
    mov      r0, r6                   @ 020C1B88 0600a0e1
    bl       sub_020892A4             @ 020C1B8C c41dffeb
    add      r0, r8, #1               @ 020C1B90 010088e2
    lsl      r0, r0, #0x10            @ 020C1B94 0008a0e1
    asr      r8, r0, #0x10            @ 020C1B98 4088a0e1
    cmp      r8, #5                   @ 020C1B9C 050058e3
    blt      sub_020C1B38             @ 020C1BA0 e4ffffba
    mvn      r5, #0                   @ 020C1BA4 0050e0e3

@ ======================================================================
@ sub_020C1BA8  [arm]  addr=0x020C1BA8 size=0x120  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020C1BA8, sub_0208927C, sub_020892A4, sub_020CA428, sprintf, sub_020C7B44
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1BA8:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C1BA8 8c0099e5
    add      r0, r0, r7, lsl #2       @ 020C1BAC 070180e0
    ldr      r0, [r0, #4]             @ 020C1BB0 040090e5
    bl       sub_020892D0             @ 020C1BB4 c51dffeb
    add      r0, r7, #1               @ 020C1BB8 010087e2
    lsl      r0, r0, #0x10            @ 020C1BBC 0008a0e1
    asr      r7, r0, #0x10            @ 020C1BC0 4078a0e1
    cmp      r7, #4                   @ 020C1BC4 040057e3
    blt      sub_020C1BA8             @ 020C1BC8 f6ffffba
    ldr      r0, [sb, #0x8c]          @ 020C1BCC 8c0099e5
    mov      r1, #0                   @ 020C1BD0 0010a0e3
    ldr      r7, [r0, #8]             @ 020C1BD4 087090e5
    ldr      r6, [pc, #0x884]         @ 020C1BD8 84689fe5 | ptr 0x0215AAAC
    mov      r0, r7                   @ 020C1BDC 0700a0e1
    mov      r2, r1                   @ 020C1BE0 0120a0e1
    mov      r3, r1                   @ 020C1BE4 0130a0e1
    stm      sp, {r5, r6}             @ 020C1BE8 60008de8
    bl       sub_0208927C             @ 020C1BEC a21dffeb
    mov      r0, r7                   @ 020C1BF0 0700a0e1
    bl       sub_020892A4             @ 020C1BF4 aa1dffeb
    cmp      r4, #0                   @ 020C1BF8 000054e3
    ldreq    r0, [sp, #8]             @ 020C1BFC 08009d05
    ldrsheq  r0, [r0, #0xc]           @ 020C1C00 fc00d001
    streq    r0, [sp, #0xc]           @ 020C1C04 0c008d05
    mov      r0, #0x24                @ 020C1C08 2400a0e3
    bl       sub_020CA428             @ 020C1C0C 052200eb
    mov      r6, #0x25                @ 020C1C10 2560a0e3
    str      r0, [sp, #0x14]          @ 020C1C14 14008de5
    mov      r0, r6                   @ 020C1C18 0600a0e1
    bl       sub_020CA428             @ 020C1C1C 012200eb
    mov      r5, r0                   @ 020C1C20 0050a0e1
    cmp      r4, #0                   @ 020C1C24 000054e3
    bne      loc_020C212C             @ 020C1C28 3f01001a
    ldr      r0, [sb, #0x8c]          @ 020C1C2C 8c0099e5
    mov      fp, #0                   @ 020C1C30 00b0a0e3
    ldr      r4, [r0, #0xc]           @ 020C1C34 0c4090e5
    ldr      r7, [sp, #8]             @ 020C1C38 08709de5
    sub      r6, r6, #0x26            @ 020C1C3C 266046e2
    mov      r0, r4                   @ 020C1C40 0400a0e1
    mov      r1, fp                   @ 020C1C44 0b10a0e1
    mov      r2, fp                   @ 020C1C48 0b20a0e1
    mov      r3, fp                   @ 020C1C4C 0b30a0e1
    str      r6, [sp]                 @ 020C1C50 00608de5
    add      r7, r7, #0xe             @ 020C1C54 0e7087e2
    str      r7, [sp, #4]             @ 020C1C58 04708de5
    bl       sub_0208927C             @ 020C1C5C 861dffeb
    mov      r0, r4                   @ 020C1C60 0400a0e1
    bl       sub_020892A4             @ 020C1C64 8e1dffeb
    ldr      r2, [sp, #8]             @ 020C1C68 08209de5
    add      r4, sp, #0x24            @ 020C1C6C 24408de2
    ldrsb    r2, [r2, #0x3c]          @ 020C1C70 dc23d2e1
    ldr      r1, [pc, #0x7ec]         @ 020C1C74 ec179fe5 | ptr 0x0215AAB0
    mov      r0, r4                   @ 020C1C78 0400a0e1
    bl       sprintf                  @ 020C1C7C ca72fdeb
    ldr      r0, [sb, #0x8c]          @ 020C1C80 8c0099e5
    mov      r1, fp                   @ 020C1C84 0b10a0e1
    ldr      r7, [r0, #0x10]          @ 020C1C88 107090e5
    mov      r2, #8                   @ 020C1C8C 0820a0e3
    str      r6, [sp]                 @ 020C1C90 00608de5
    mov      r0, r7                   @ 020C1C94 0700a0e1
    mov      r3, fp                   @ 020C1C98 0b30a0e1
    str      r4, [sp, #4]             @ 020C1C9C 04408de5
    bl       sub_0208927C             @ 020C1CA0 751dffeb
    mov      r0, r7                   @ 020C1CA4 0700a0e1
    bl       sub_020892A4             @ 020C1CA8 7d1dffeb
    ldr      r0, [sp, #8]             @ 020C1CAC 08009de5
    add      r1, sp, #0x2c            @ 020C1CB0 2c108de2
    bl       sub_020C7B44             @ 020C1CB4 a21700eb
    add      r0, r5, #0x68            @ 020C1CB8 680085e2
    str      r0, [sp, #0x10]          @ 020C1CBC 10008de5
    ldr      r0, [sp, #0x14]          @ 020C1CC0 14009de5
    add      r6, r0, #0x44            @ 020C1CC4 446080e2

@ ======================================================================
@ sub_020C1CC8  [arm]  addr=0x020C1CC8 size=0x508  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C1CC8, sub_020B8E2C, sub_020B8F10, species_get_info, sub_02106474, sub_0208927C, sub_020892A4, sprintf
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C1CC8:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C1CC8 8c0099e5
    add      r1, r0, fp, lsl #1       @ 020C1CCC 8b1080e0
    add      r1, r1, #0x100           @ 020C1CD0 011c81e2
    ldrsh    r1, [r1, #0xf0]          @ 020C1CD4 f01fd1e1
    cmp      r1, #7                   @ 020C1CD8 070051e3
    addls    pc, pc, r1, lsl #2       @ 020C1CDC 01f18f90
    b        loc_020C20B0             @ 020C1CE0 f20000ea
    .word    0xEA000006          @ 020C1CE4
    .word    0xEA000019          @ 020C1CE8
    .word    0xEA00002C          @ 020C1CEC
    .word    0xEA000049          @ 020C1CF0
    .word    0xEA000064          @ 020C1CF4
    .word    0xEA000070          @ 020C1CF8
    .word    0xEA000083          @ 020C1CFC
    .word    0xEA0000B6          @ 020C1D00
    .word    0xE3A01008          @ 020C1D04
    .word    0xE58D1000          @ 020C1D08
    .word    0xE3A01000          @ 020C1D0C
    .word    0xE58D1004          @ 020C1D10
    .word    0xE59D1008          @ 020C1D14
    .word    0xE085420B          @ 020C1D18
    .word    0xE1A03804          @ 020C1D1C
    .word    0xE1D113F0          @ 020C1D20
    .word    0xE5900004          @ 020C1D24
    .word    0xE59D2014          @ 020C1D28
    .word    0xE1A03843          @ 020C1D2C
    .word    0xEBFFDA18          @ 020C1D30
    .word    0xE1DD13F6          @ 020C1D34
    .word    0xE1DD03F8          @ 020C1D38
    .word    0xE0810000          @ 020C1D3C
    .word    0xE1CD02B0          @ 020C1D40
    .word    0xE1DD12F0          @ 020C1D44
    .word    0xE3510000          @ 020C1D48
    .word    0xDA0000D7          @ 020C1D4C
    .word    0xEA000026          @ 020C1D50
    .word    0xE3A01008          @ 020C1D54
    .word    0xE58D1000          @ 020C1D58
    .word    0xE3A01000          @ 020C1D5C
    .word    0xE58D1004          @ 020C1D60
    .word    0xE59D1008          @ 020C1D64
    .word    0xE085420B          @ 020C1D68
    .word    0xE1A03804          @ 020C1D6C
    .word    0xE1D113F2          @ 020C1D70
    .word    0xE5900004          @ 020C1D74
    .word    0xE59D2014          @ 020C1D78
    .word    0xE1A03843          @ 020C1D7C
    .word    0xEBFFDA04          @ 020C1D80
    .word    0xE1DD13FA          @ 020C1D84
    .word    0xE1DD03FC          @ 020C1D88
    .word    0xE0810000          @ 020C1D8C
    .word    0xE1CD02B0          @ 020C1D90
    .word    0xE1DD12F0          @ 020C1D94
    .word    0xE3510000          @ 020C1D98
    .word    0xDA0000C3          @ 020C1D9C
    .word    0xEA000012          @ 020C1DA0
    .word    0xE3A01008          @ 020C1DA4
    .word    0xE58D1000          @ 020C1DA8
    .word    0xE3A01000          @ 020C1DAC
    .word    0xE58D1004          @ 020C1DB0
    .word    0xE59D1008          @ 020C1DB4
    .word    0xE085420B          @ 020C1DB8
    .word    0xE1A03804          @ 020C1DBC
    .word    0xE1D113F4          @ 020C1DC0
    .word    0xE5900004          @ 020C1DC4
    .word    0xE59D2014          @ 020C1DC8
    .word    0xE1A03843          @ 020C1DCC
    .word    0xEBFFD9F0          @ 020C1DD0
    .word    0xE1DD13FE          @ 020C1DD4
    .word    0xE1DD04F0          @ 020C1DD8
    .word    0xE0810000          @ 020C1DDC
    .word    0xE1CD02B0          @ 020C1DE0
    .word    0xE1DD12F0          @ 020C1DE4
    .word    0xE3510000          @ 020C1DE8
    .word    0xDA0000AF          @ 020C1DEC
    .word    0xE59F0674          @ 020C1DF0
    .word    0xE1A02804          @ 020C1DF4
    .word    0xE1510000          @ 020C1DF8
    .word    0xA1CD02B0          @ 020C1DFC
    .word    0xE599008C          @ 020C1E00
    .word    0xE1A03842          @ 020C1E04
    .word    0xE1DD12F0          @ 020C1E08
    .word    0xE5900008          @ 020C1E0C
    .word    0xE3A02000          @ 020C1E10
    .word    0xEBFFDA0D          @ 020C1E14
    .word    0xEA0000A4          @ 020C1E18
    .word    0xE3A04008          @ 020C1E1C
    .word    0xE58D4000          @ 020C1E20
    .word    0xE3A08000          @ 020C1E24
    .word    0xE58D8004          @ 020C1E28
    .word    0xE59D1008          @ 020C1E2C
    .word    0xE085720B          @ 020C1E30
    .word    0xE1A02807          @ 020C1E34
    .word    0xE1A03842          @ 020C1E38
    .word    0xE1D113F6          @ 020C1E3C
    .word    0xE5900004          @ 020C1E40
    .word    0xE59D2014          @ 020C1E44
    .word    0xEBFFD9D2          @ 020C1E48
    .word    0xE599008C          @ 020C1E4C
    .word    0xE1A03807          @ 020C1E50
    .word    0xE5900008          @ 020C1E54
    .word    0xE1A02008          @ 020C1E58
    .word    0xE3A0100D          @ 020C1E5C
    .word    0xE1A03843          @ 020C1E60
    .word    0xEBFFDA7F          @ 020C1E64
    .word    0xE1A00807          @ 020C1E68
    .word    0xE1A03840          @ 020C1E6C
    .word    0xE59D0008          @ 020C1E70
    .word    0xE1A02004          @ 020C1E74
    .word    0xE599408C          @ 020C1E78
    .word    0xE1D013F8          @ 020C1E7C
    .word    0xE5940008          @ 020C1E80
    .word    0xEBFFD9A9          @ 020C1E84
    .word    0xEA000088          @ 020C1E88
    .word    0xE3A01008          @ 020C1E8C
    .word    0xE58D1000          @ 020C1E90
    .word    0xE3A01000          @ 020C1E94
    .word    0xE58D1004          @ 020C1E98
    .word    0xE085120B          @ 020C1E9C
    .word    0xE1A03801          @ 020C1EA0
    .word    0xE59D1008          @ 020C1EA4
    .word    0xE5900004          @ 020C1EA8
    .word    0xE1D113DD          @ 020C1EAC
    .word    0xE59D2014          @ 020C1EB0
    .word    0xE1A03843          @ 020C1EB4
    .word    0xEBFFD9B6          @ 020C1EB8
    .word    0xEA00007B          @ 020C1EBC
    .word    0xE3A01008          @ 020C1EC0
    .word    0xE58D1000          @ 020C1EC4
    .word    0xE3A07000          @ 020C1EC8
    .word    0xE58D7004          @ 020C1ECC
    .word    0xE59D1008          @ 020C1ED0
    .word    0xE085420B          @ 020C1ED4
    .word    0xE1A03804          @ 020C1ED8
    .word    0xE1D113DA          @ 020C1EDC
    .word    0xE5900004          @ 020C1EE0
    .word    0xE59D2014          @ 020C1EE4
    .word    0xE1A03843          @ 020C1EE8
    .word    0xEBFFD9A9          @ 020C1EEC
    .word    0xE1A00804          @ 020C1EF0
    .word    0xE1A03840          @ 020C1EF4
    .word    0xE599008C          @ 020C1EF8
    .word    0xE1A02007          @ 020C1EFC
    .word    0xE5900008          @ 020C1F00
    .word    0xE3A0100C          @ 020C1F04
    .word    0xEBFFDA56          @ 020C1F08
    .word    0xEA000067          @ 020C1F0C
    .word    0xE59D0008          @ 020C1F10
    .word    0xE1D000FC          @ 020C1F14
    .word    0xEBFFAA2E          @ 020C1F18
    .word    0xE1A0A000          @ 020C1F1C
    .word    0xE59D0010          @ 020C1F20
    .word    0xE3A07000          @ 020C1F24
    .word    0xE080820B          @ 020C1F28
    .word    0xE3E04000          @ 020C1F2C
    .word    0xE59A0000          @ 020C1F30
    .word    0xE590002C          @ 020C1F34
    .word    0xE19000D7          @ 020C1F38
    .word    0xE1CD02B0          @ 020C1F3C
    .word    0xE1DD12F0          @ 020C1F40
    .word    0xE1510004          @ 020C1F44
    .word    0x0A00001E          @ 020C1F48
    .word    0xE3A00004          @ 020C1F4C
    .word    0xE28D2042          @ 020C1F50
    .word    0xEB0013B5          @ 020C1F54
    .word    0xE599008C          @ 020C1F58
    .word    0xE0800107          @ 020C1F5C
    .word    0xE590003C          @ 020C1F60
    .word    0xEBFF0B8E          @ 020C1F64
    .word    0xE2870005          @ 020C1F68
    .word    0xEB002129          @ 020C1F6C
    .word    0xE5991020          @ 020C1F70
    .word    0xE599202C          @ 020C1F74
    .word    0xE1A01801          @ 020C1F78
    .word    0xE1A02802          @ 020C1F7C
    .word    0xE1DD35F6          @ 020C1F80
    .word    0xE1A01841          @ 020C1F84
    .word    0xE1A02842          @ 020C1F88
    .word    0xEBFFD836          @ 020C1F8C
    .word    0xE599208C          @ 020C1F90
    .word    0xE3A01002          @ 020C1F94
    .word    0xE0822107          @ 020C1F98
    .word    0xE582003C          @ 020C1F9C
    .word    0xE599008C          @ 020C1FA0
    .word    0xE0800107          @ 020C1FA4
    .word    0xE590003C          @ 020C1FA8
    .word    0xEBFF0C3E          @ 020C1FAC
    .word    0xE599008C          @ 020C1FB0
    .word    0xE0861207          @ 020C1FB4
    .word    0xE0800107          @ 020C1FB8
    .word    0xE590003C          @ 020C1FBC
    .word    0xE1A02008          @ 020C1FC0
    .word    0xEBFF0BA6          @ 020C1FC4
    .word    0xE2870001          @ 020C1FC8
    .word    0xE1A00800          @ 020C1FCC
    .word    0xE1A07840          @ 020C1FD0
    .word    0xE3570002          @ 020C1FD4
    .word    0xBAFFFFD4          @ 020C1FD8
    .word    0xEA000033          @ 020C1FDC
    .word    0xE59D0008          @ 020C1FE0
    .word    0xE1D000FC          @ 020C1FE4
    .word    0xEBFFA9FA          @ 020C1FE8
    .word    0xE1A07000          @ 020C1FEC
    .word    0xE59D0010          @ 020C1FF0
    .word    0xE3A08000          @ 020C1FF4
    .word    0xE080A20B          @ 020C1FF8
    .word    0xE3E04000          @ 020C1FFC
    .word    0xE5970000          @ 020C2000
    .word    0xE590002C          @ 020C2004
    .word    0xE0800008          @ 020C2008
    .word    0xE1D000D2          @ 020C200C
    .word    0xE1CD02B0          @ 020C2010
    .word    0xE1DD12F0          @ 020C2014
    .word    0xE1510004          @ 020C2018
    .word    0x0A00001E          @ 020C201C
    .word    0xE3A00004          @ 020C2020
    .word    0xE28D2042          @ 020C2024
    .word    0xEB001380          @ 020C2028
    .word    0xE599008C          @ 020C202C
    .word    0xE0800108          @ 020C2030
    .word    0xE5900044          @ 020C2034
    .word    0xEBFF0B59          @ 020C2038
    .word    0xE2880007          @ 020C203C
    .word    0xEB0020F4          @ 020C2040
    .word    0xE5991020          @ 020C2044
    .word    0xE599202C          @ 020C2048
    .word    0xE1A01801          @ 020C204C
    .word    0xE1A02802          @ 020C2050
    .word    0xE1DD35F6          @ 020C2054
    .word    0xE1A01841          @ 020C2058
    .word    0xE1A02842          @ 020C205C
    .word    0xEBFFD801          @ 020C2060
    .word    0xE599208C          @ 020C2064
    .word    0xE3A01002          @ 020C2068
    .word    0xE0822108          @ 020C206C
    .word    0xE5820044          @ 020C2070
    .word    0xE599008C          @ 020C2074
    .word    0xE0800108          @ 020C2078
    .word    0xE5900044          @ 020C207C
    .word    0xEBFF0C09          @ 020C2080
    .word    0xE599008C          @ 020C2084
    .word    0xE0861208          @ 020C2088
    .word    0xE0800108          @ 020C208C
    .word    0xE5900044          @ 020C2090
    .word    0xE1A0200A          @ 020C2094
    .word    0xEBFF0B71          @ 020C2098
    .word    0xE2880001          @ 020C209C
    .word    0xE1A00800          @ 020C20A0
    .word    0xE1A08840          @ 020C20A4
    .word    0xE3580002          @ 020C20A8
    .word    0xBAFFFFD3          @ 020C20AC
loc_020C20B0:
    add      r0, fp, #1               @ 020C20B0 01008be2
    lsl      r0, r0, #0x10            @ 020C20B4 0008a0e1
    asr      fp, r0, #0x10            @ 020C20B8 40b8a0e1
    cmp      fp, #5                   @ 020C20BC 05005be3
    blt      sub_020C1CC8             @ 020C20C0 00ffffba
    ldr      r0, [sp, #8]             @ 020C20C4 08009de5
    ldr      r3, [sb, #0x8c]          @ 020C20C8 8c3099e5
    ldrsh    r1, [r0, #0x28]          @ 020C20CC f812d0e1
    ldrsh    r2, [r0, #0x2a]          @ 020C20D0 fa22d0e1
    ldr      r0, [r3, #0xf4]          @ 020C20D4 f40093e5
    bl       sub_020B8E2C             @ 020C20D8 53dbffeb
    ldr      r0, [sp, #8]             @ 020C20DC 08009de5
    ldr      r3, [sb, #0x8c]          @ 020C20E0 8c3099e5
    ldrsh    r1, [r0, #0x2c]          @ 020C20E4 fc12d0e1
    ldrsh    r2, [r0, #0x2e]          @ 020C20E8 fe22d0e1
    ldr      r0, [r3, #0xf8]          @ 020C20EC f80093e5
    bl       sub_020B8E2C             @ 020C20F0 4ddbffeb
    ldr      r0, [sp, #8]             @ 020C20F4 08009de5
    ldr      r3, [sb, #0x8c]          @ 020C20F8 8c3099e5
    ldrsh    r1, [r0, #0x28]          @ 020C20FC f812d0e1
    ldrsh    r2, [r0, #0x2a]          @ 020C2100 fa22d0e1
    ldr      r0, [r3, #0x124]         @ 020C2104 240193e5
    bl       sub_020B8F10             @ 020C2108 80dbffeb
    ldr      r0, [sp, #8]             @ 020C210C 08009de5
    ldr      r2, [sb, #0x8c]          @ 020C2110 8c2099e5
    ldrsh    r1, [r0, #0x2c]          @ 020C2114 fc12d0e1
    ldr      r0, [r2, #0x128]         @ 020C2118 280192e5
    ldr      r2, [sp, #8]             @ 020C211C 08209de5
    ldrsh    r2, [r2, #0x2e]          @ 020C2120 fe22d2e1
    bl       sub_020B8F10             @ 020C2124 79dbffeb
    b        loc_020C2308             @ 020C2128 760000ea
loc_020C212C:
    ldr      r0, [sp, #0xc]           @ 020C212C 0c009de5
    bl       species_get_info         @ 020C2130 a8a9ffeb
    mov      r8, r0                   @ 020C2134 0080a0e1
    ldr      r0, [r8, #4]             @ 020C2138 040098e5
    ldrsh    r0, [r0, #0xe]           @ 020C213C fe00d0e1
    bl       sub_02106474             @ 020C2140 cb1001eb
    mov      r7, #0                   @ 020C2144 0070a0e3
    ldr      r1, [sb, #0x8c]          @ 020C2148 8c1099e5
    sub      r4, r6, #0x26            @ 020C214C 264046e2
    ldr      r6, [r1, #0xc]           @ 020C2150 0c6091e5
    mov      r1, r7                   @ 020C2154 0710a0e1
    str      r4, [sp]                 @ 020C2158 00408de5
    str      r0, [sp, #4]             @ 020C215C 04008de5
    mov      r0, r6                   @ 020C2160 0600a0e1
    mov      r2, r7                   @ 020C2164 0720a0e1
    mov      r3, r7                   @ 020C2168 0730a0e1
    bl       sub_0208927C             @ 020C216C 421cffeb
    mov      r0, r6                   @ 020C2170 0600a0e1
    bl       sub_020892A4             @ 020C2174 4a1cffeb
    add      sl, sp, #0x24            @ 020C2178 24a08de2
    ldr      r1, [pc, #0x2ec]         @ 020C217C ec129fe5 | ptr 0x0215AAB4
    mov      r0, sl                   @ 020C2180 0a00a0e1
    mov      r2, #1                   @ 020C2184 0120a0e3
    bl       sprintf                  @ 020C2188 8771fdeb
    ldr      r0, [sb, #0x8c]          @ 020C218C 8c0099e5
    mov      r1, r7                   @ 020C2190 0710a0e1
    ldr      r6, [r0, #0x10]          @ 020C2194 106090e5
    mov      r2, #8                   @ 020C2198 0820a0e3
    stm      sp, {r4, sl}             @ 020C219C 10048de8
    mov      r0, r6                   @ 020C21A0 0600a0e1
    mov      r3, r7                   @ 020C21A4 0730a0e1
    bl       sub_0208927C             @ 020C21A8 331cffeb
    mov      r0, r6                   @ 020C21AC 0600a0e1
    bl       sub_020892A4             @ 020C21B0 3b1cffeb
    ldr      r0, [sp, #0x14]          @ 020C21B4 14009de5
    mov      fp, #8                   @ 020C21B8 08b0a0e3
    sub      r0, r0, #8               @ 020C21BC 080040e2
    lsl      r0, r0, #0x10            @ 020C21C0 0008a0e1
    asr      r4, r0, #0x10            @ 020C21C4 4048a0e1
    mov      r6, fp                   @ 020C21C8 0b60a0e1
    mov      sl, r7                   @ 020C21CC 07a0a0e1

@ ======================================================================
@ sub_020C21D0  [arm]  addr=0x020C21D0 size=0x2A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C21D0, sub_020B8E2C, sub_020B8F10, species_get_info, obj_destroy, thunk_020CA418, thunk_020B805C, sub_020B806C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C21D0:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020C21D0 8c0099e5
    add      r1, r0, r7, lsl #1       @ 020C21D4 871080e0
    add      r1, r1, #0x100           @ 020C21D8 011c81e2
    ldrsh    r1, [r1, #0xf0]          @ 020C21DC f01fd1e1
    cmp      r1, #5                   @ 020C21E0 050051e3
    addls    pc, pc, r1, lsl #2       @ 020C21E4 01f18f90
    b        loc_020C2294             @ 020C21E8 290000ea
    .word    0xEA000004          @ 020C21EC
    .word    0xEA00000D          @ 020C21F0
    .word    0xEA000014          @ 020C21F4
    .word    0xEA00001C          @ 020C21F8
    .word    0xEA00001C          @ 020C21FC
    .word    0xEA00001C          @ 020C2200
    .word    0xE88D0440          @ 020C2204
    .word    0xE5981000          @ 020C2208
    .word    0xE5900004          @ 020C220C
    .word    0xE1D110FA          @ 020C2210
    .word    0xE59D2014          @ 020C2214
    .word    0xE0853207          @ 020C2218
    .word    0xE1A03803          @ 020C221C
    .word    0xE1A03843          @ 020C2220
    .word    0xEBFFD8DB          @ 020C2224
    .word    0xEA000019          @ 020C2228
    .word    0xE58DB000          @ 020C222C
    .word    0xE3A01000          @ 020C2230
    .word    0xE58D1004          @ 020C2234
    .word    0xE5981000          @ 020C2238
    .word    0xE5900004          @ 020C223C
    .word    0xE59D2014          @ 020C2240
    .word    0xE1D110FC          @ 020C2244
    .word    0xEAFFFFF2          @ 020C2248
    .word    0xE3A01008          @ 020C224C
    .word    0xE58D1000          @ 020C2250
    .word    0xE3A01000          @ 020C2254
    .word    0xE58D1004          @ 020C2258
    .word    0xE5981000          @ 020C225C
    .word    0xE5900004          @ 020C2260
    .word    0xE59D2014          @ 020C2264
    .word    0xE1D110FE          @ 020C2268
    .word    0xEAFFFFE9          @ 020C226C
    .word    0xEA000000          @ 020C2270
    .word    0xEAFFFFFF          @ 020C2274
    .word    0xE0853207          @ 020C2278
    .word    0xE1A03803          @ 020C227C
    .word    0xE5900004          @ 020C2280
    .word    0xE3A01002          @ 020C2284
    .word    0xE1A02004          @ 020C2288
    .word    0xE1A03843          @ 020C228C
    .word    0xEBFFD907          @ 020C2290
loc_020C2294:
    add      r0, r7, #1               @ 020C2294 010087e2
    lsl      r0, r0, #0x10            @ 020C2298 0008a0e1
    asr      r7, r0, #0x10            @ 020C229C 4078a0e1
    cmp      r7, #5                   @ 020C22A0 050057e3
    blt      sub_020C21D0             @ 020C22A4 c9ffffba
    ldr      r1, [r8]                 @ 020C22A8 001098e5
    ldr      r0, [sb, #0x8c]          @ 020C22AC 8c0099e5
    ldrsh    r1, [r1, #6]             @ 020C22B0 f610d1e1
    ldr      r0, [r0, #0xf4]          @ 020C22B4 f40090e5
    mov      r2, r1                   @ 020C22B8 0120a0e1
    bl       sub_020B8E2C             @ 020C22BC dadaffeb
    ldr      r1, [r8]                 @ 020C22C0 001098e5
    ldr      r0, [sb, #0x8c]          @ 020C22C4 8c0099e5
    ldrsh    r1, [r1, #8]             @ 020C22C8 f810d1e1
    ldr      r0, [r0, #0xf8]          @ 020C22CC f80090e5
    mov      r2, r1                   @ 020C22D0 0120a0e1
    bl       sub_020B8E2C             @ 020C22D4 d4daffeb
    ldr      r1, [r8]                 @ 020C22D8 001098e5
    ldr      r0, [sb, #0x8c]          @ 020C22DC 8c0099e5
    ldrsh    r1, [r1, #6]             @ 020C22E0 f610d1e1
    ldr      r0, [r0, #0x124]         @ 020C22E4 240190e5
    mov      r2, r1                   @ 020C22E8 0120a0e1
    bl       sub_020B8F10             @ 020C22EC 07dbffeb
    ldr      r1, [r8]                 @ 020C22F0 001098e5
    ldr      r0, [sb, #0x8c]          @ 020C22F4 8c0099e5
    ldrsh    r1, [r1, #8]             @ 020C22F8 f810d1e1
    ldr      r0, [r0, #0x128]         @ 020C22FC 280190e5
    mov      r2, r1                   @ 020C2300 0120a0e1
    bl       sub_020B8F10             @ 020C2304 01dbffeb
loc_020C2308:
    ldr      r0, [sp, #0xc]           @ 020C2308 0c009de5
    bl       species_get_info         @ 020C230C 31a9ffeb
    mov      r4, r0                   @ 020C2310 0040a0e1
    ldr      r0, [r4, #4]             @ 020C2314 040094e5
    ldrsh    r0, [r0, #6]             @ 020C2318 f600d0e1
    cmn      r0, #1                   @ 020C231C 010070e3
    bne      loc_020C2370             @ 020C2320 1200001a
    ldr      r0, [r4]                 @ 020C2324 000094e5
    ldrsb    r0, [r0, #4]             @ 020C2328 d400d0e1
    cmp      r0, #0x20                @ 020C232C 200050e3
    bne      loc_020C240C             @ 020C2330 3500001a
    ldr      r0, [sb, #0x8c]          @ 020C2334 8c0099e5
    ldr      r0, [r0, #0x34]          @ 020C2338 340090e5
    bl       obj_destroy              @ 020C233C 980affeb
    mov      r0, #3                   @ 020C2340 0300a0e3
    bl       thunk_020CA418           @ 020C2344 332000eb
    ldr      r1, [sb, #0x20]          @ 020C2348 201099e5
    ldr      r2, [sb, #0x30]          @ 020C234C 302099e5
    lsl      r1, r1, #0x10            @ 020C2350 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2354 0228a0e1
    asr      r1, r1, #0x10            @ 020C2358 4118a0e1
    asr      r2, r2, #0x10            @ 020C235C 4228a0e1
    bl       thunk_020B805C           @ 020C2360 3dd7ffeb
    ldr      r1, [sb, #0x8c]          @ 020C2364 8c1099e5
    str      r0, [r1, #0x34]          @ 020C2368 340081e5
    b        loc_020C240C             @ 020C236C 260000ea
loc_020C2370:
    ldr      r0, [sb, #0x8c]          @ 020C2370 8c0099e5
    ldr      r0, [r0, #0x34]          @ 020C2374 340090e5
    bl       obj_destroy              @ 020C2378 890affeb
    mov      r0, #3                   @ 020C237C 0300a0e3
    bl       thunk_020CA418           @ 020C2380 242000eb
    ldr      r3, [r4, #4]             @ 020C2384 043094e5
    ldr      r1, [sb, #0x20]          @ 020C2388 201099e5
    ldr      r2, [sb, #0x30]          @ 020C238C 302099e5
    lsl      r1, r1, #0x10            @ 020C2390 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2394 0228a0e1
    ldrsh    r3, [r3, #6]             @ 020C2398 f630d3e1
    asr      r1, r1, #0x10            @ 020C239C 4118a0e1
    asr      r2, r2, #0x10            @ 020C23A0 4228a0e1
    bl       sub_020B806C             @ 020C23A4 30d7ffeb
    ldr      r1, [sp, #0xc]           @ 020C23A8 0c109de5
    ldr      r3, [sb, #0x8c]          @ 020C23AC 8c3099e5
    lsl      r2, r1, #0x10            @ 020C23B0 0128a0e1
    str      r0, [r3, #0x34]          @ 020C23B4 340083e5
    add      r1, sp, #0x20            @ 020C23B8 20108de2
    asr      r0, r2, #0x10            @ 020C23BC 4208a0e1
    bl       sub_020C8590             @ 020C23C0 721800eb
    cmp      r0, #0                   @ 020C23C4 000050e3
    bne      loc_020C240C             @ 020C23C8 0f00001a
    ldr      r0, [sb, #0x8c]          @ 020C23CC 8c0099e5
    add      r1, sp, #0x18            @ 020C23D0 18108de2
    ldr      r0, [r0, #0x34]          @ 020C23D4 340090e5
    add      r2, sp, #0x1c            @ 020C23D8 1c208de2
    bl       sub_02084E94             @ 020C23DC ac0affeb
    ldrsh    r1, [sp, #0x20]          @ 020C23E0 f012dde1
    ldr      r3, [sp, #0x18]          @ 020C23E4 18309de5
    ldrsh    r0, [sp, #0x22]          @ 020C23E8 f202dde1
    ldr      r2, [sp, #0x1c]          @ 020C23EC 1c209de5
    add      r1, r3, r1               @ 020C23F0 011083e0
    add      r2, r2, r0               @ 020C23F4 002082e0
    str      r1, [sp, #0x18]          @ 020C23F8 18108de5
    str      r2, [sp, #0x1c]          @ 020C23FC 1c208de5
    ldr      r0, [sb, #0x8c]          @ 020C2400 8c0099e5
    ldr      r0, [r0, #0x34]          @ 020C2404 340090e5
    bl       obj_set_position         @ 020C2408 950affeb
loc_020C240C:
    ldr      r0, [r4]                 @ 020C240C 000094e5
    add      r5, sp, #0x42            @ 020C2410 42508de2
    ldrsb    r1, [r0, #3]             @ 020C2414 d310d0e1
    mov      r2, r5                   @ 020C2418 0520a0e1
    mov      r0, #0                   @ 020C241C 0000a0e3
    bl       sub_020C6E30             @ 020C2420 821200eb
    ldr      r0, [sb, #0x8c]          @ 020C2424 8c0099e5
    ldrsh    r1, [sp, #0x42]          @ 020C2428 f214dde1
    ldr      r0, [r0, #0x2c]          @ 020C242C 2c0090e5
    bl       sub_02084F00             @ 020C2430 b20affeb
    ldr      r0, [r4]                 @ 020C2434 000094e5
    mov      r2, r5                   @ 020C2438 0520a0e1
    ldrsb    r1, [r0, #2]             @ 020C243C d210d0e1
    mov      r0, #2                   @ 020C2440 0200a0e3
    bl       sub_020C6E30             @ 020C2444 791200eb
    ldr      r0, [sb, #0x8c]          @ 020C2448 8c0099e5
    ldrsh    r1, [sp, #0x4a]          @ 020C244C fa14dde1
    ldr      r0, [r0, #0x28]          @ 020C2450 280090e5
    bl       sub_02084F00             @ 020C2454 a90affeb
    add      sp, sp, #0x5c            @ 020C2458 5cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C245C f08fbde8
    .word    0x0215AAA8          @ 020C2460
    .word    0x0215AAAC          @ 020C2464
    .word    0x0215AAB0          @ 020C2468
    .word    0x000003E7          @ 020C246C
    .word    0x0215AAB4          @ 020C2470

@ ======================================================================
@ sub_020C2474  [arm]  addr=0x020C2474 size=0x170  category=unknown
@   - References strings: "BTLEFF.BIN" | "BTLEFFPK.PAK"
@   - Calls: sub_0208EC60, sub_0208DCE0, sub_020C4D0C, heap_alloc, alloc_count_inc
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C2474:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020C2474 f8412de9
    sub      sp, sp, #0x14            @ 020C2478 14d04de2
    mov      r4, r0                   @ 020C247C 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020C2480 8c0094e5
    mov      r6, #0                   @ 020C2484 0060a0e3
    add      r0, r0, #0x100           @ 020C2488 010c80e2
    strh     r6, [r0, #0xe8]          @ 020C248C b86ec0e1
    ldr      r0, [r4, #0x8c]          @ 020C2490 8c0094e5
    mov      r1, #0x28                @ 020C2494 2810a0e3
    add      r0, r0, #0x100           @ 020C2498 010c80e2
    strh     r6, [r0, #0xea]          @ 020C249C ba6ec0e1
    ldr      r0, [r4, #0x8c]          @ 020C24A0 8c0094e5
    add      r0, r0, #0x100           @ 020C24A4 010c80e2
    strh     r6, [r0, #0xec]          @ 020C24A8 bc6ec0e1
    ldr      r0, [r4, #0x8c]          @ 020C24AC 8c0094e5
    add      r0, r0, #0x100           @ 020C24B0 010c80e2
    strh     r6, [r0, #0xee]          @ 020C24B4 be6ec0e1
    ldr      r0, [r4, #0x8c]          @ 020C24B8 8c0094e5
    str      r6, [r0, #0x1d4]         @ 020C24BC d46180e5
    ldr      r0, [r4, #0x8c]          @ 020C24C0 8c0094e5
    add      r0, r0, #0x200           @ 020C24C4 020c80e2
    strh     r1, [r0, #0x14]          @ 020C24C8 b411c0e1
    ldr      r0, [r4, #0x34]          @ 020C24CC 340094e5
    cmp      r0, #0x3d                @ 020C24D0 3d0050e3
    bne      loc_020C259C             @ 020C24D4 3000001a
    ldr      r2, [r4, #0x8c]          @ 020C24D8 8c2094e5
    ldr      r0, [pc, #0x4ac]         @ 020C24DC ac049fe5 | string "BTLEFF.BIN"
    ldr      r1, [r2, #0x1d4]         @ 020C24E0 d41192e5
    orr      r1, r1, #0x100           @ 020C24E4 011c81e3
    str      r1, [r2, #0x1d4]         @ 020C24E8 d41182e5
    ldr      r2, [r4, #0x4c]          @ 020C24EC 4c2094e5
    ldr      r1, [r4, #0x8c]          @ 020C24F0 8c1094e5
    ldrsh    r2, [r2]                 @ 020C24F4 f020d2e1
    add      r1, r1, #0x200           @ 020C24F8 021c81e2
    strh     r2, [r1, #0x18]          @ 020C24FC b821c1e1
    ldr      r2, [r4, #0x8c]          @ 020C2500 8c2094e5
    ldr      r1, [r2, #0x1d4]         @ 020C2504 d41192e5
    orr      r1, r1, #0x200           @ 020C2508 021c81e3
    str      r1, [r2, #0x1d4]         @ 020C250C d41182e5
    bl       sub_0208EC60             @ 020C2510 d231ffeb
    mov      r0, #0xc                 @ 020C2514 0c00a0e3
    str      r0, [sp]                 @ 020C2518 00008de5
    mov      r0, #9                   @ 020C251C 0900a0e3
    str      r0, [sp, #4]             @ 020C2520 04008de5
    mov      r0, #0xa                 @ 020C2524 0a00a0e3
    str      r0, [sp, #8]             @ 020C2528 08008de5
    mov      r0, #5                   @ 020C252C 0500a0e3
    str      r0, [sp, #0xc]           @ 020C2530 0c008de5
    ldr      r5, [pc, #0x458]         @ 020C2534 58549fe5
    ldr      r3, [pc, #0x458]         @ 020C2538 58349fe5 | string "BTLEFFPK.PAK"
    mov      r0, r6                   @ 020C253C 0600a0e1
    mov      r1, r6                   @ 020C2540 0610a0e1
    mov      r2, r6                   @ 020C2544 0620a0e1
    str      r5, [sp, #0x10]          @ 020C2548 10508de5
    bl       sub_0208DCE0             @ 020C254C e32dffeb
    ldr      r0, [r4, #0x8c]          @ 020C2550 8c0094e5
    add      r0, r0, #0x200           @ 020C2554 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020C2558 f801d0e1
    bl       sub_020C4D0C             @ 020C255C ea0900eb
    cmp      r0, #0                   @ 020C2560 000050e3
    ldreq    r1, [r4, #0x8c]          @ 020C2564 8c109405
    mov      r2, #4                   @ 020C2568 0420a0e3
    ldreq    r0, [r1, #0x1d4]         @ 020C256C d4019105
    orreq    r0, r0, #0x800           @ 020C2570 020b8003
    streq    r0, [r1, #0x1d4]         @ 020C2574 d4018105
    ldr      r0, [pc, #0x41c]         @ 020C2578 1c049fe5
    mov      r1, #0x14                @ 020C257C 1410a0e3
    ldr      r0, [r0]                 @ 020C2580 000090e5
    bl       heap_alloc               @ 020C2584 5098fdeb
    movs     r5, r0                   @ 020C2588 0050b0e1
    beq      loc_020C2594             @ 020C258C 0000000a
    bl       alloc_count_inc          @ 020C2590 e0defeeb
loc_020C2594:
    ldr      r0, [r4, #0x8c]          @ 020C2594 8c0094e5
    str      r5, [r0, #0x220]         @ 020C2598 205280e5
loc_020C259C:
    ldr      r0, [r4, #0x34]          @ 020C259C 340094e5
    mov      r3, #0                   @ 020C25A0 0030a0e3
    cmp      r0, #0x47                @ 020C25A4 470050e3
    ldreq    r1, [r4, #0x8c]          @ 020C25A8 8c109405
    mvn      r2, #0                   @ 020C25AC 0020e0e3
    ldreq    r0, [r1, #0x1d4]         @ 020C25B0 d4019105
    orreq    r0, r0, #0x100000        @ 020C25B4 01068003
    streq    r0, [r1, #0x1d4]         @ 020C25B8 d4018105
    ldr      r0, [r4, #0x8c]          @ 020C25BC 8c0094e5
    mov      r1, #0x12                @ 020C25C0 1210a0e3
    add      r0, r0, #0x200           @ 020C25C4 020c80e2
    strh     r1, [r0, #0x1c]          @ 020C25C8 bc11c0e1
    ldr      r1, [r4, #0x8c]          @ 020C25CC 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020C25D0 d40191e5
    tst      r0, #0x100000            @ 020C25D4 010610e3
    addne    r0, r1, #0x200           @ 020C25D8 020c8112
    movne    r1, #6                   @ 020C25DC 0610a013
    strhne   r1, [r0, #0x1c]          @ 020C25E0 bc11c011

@ ======================================================================
@ sub_020C25E4  [arm]  addr=0x020C25E4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C25E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C25E4:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C25E4 8c0094e5
    add      r1, r3, #1               @ 020C25E8 011083e2
    add      r0, r0, r3, lsl #1       @ 020C25EC 830080e0
    add      r0, r0, #0x100           @ 020C25F0 010c80e2
    strh     r2, [r0, #0xf0]          @ 020C25F4 b02fc0e1
    ldr      r0, [r4, #0x8c]          @ 020C25F8 8c0094e5
    lsl      r1, r1, #0x10            @ 020C25FC 0118a0e1
    add      r0, r0, r3, lsl #1       @ 020C2600 830080e0
    add      r0, r0, #0x200           @ 020C2604 020c80e2
    asr      r3, r1, #0x10            @ 020C2608 4138a0e1
    strh     r2, [r0]                 @ 020C260C b020c0e1
    cmp      r3, #8                   @ 020C2610 080053e3
    blt      sub_020C25E4             @ 020C2614 f2ffffba
    mov      r5, #0                   @ 020C2618 0050a0e3

@ ======================================================================
@ sub_020C261C  [arm]  addr=0x020C261C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE3AC, sub_020C261C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C261C:
    .arm
    add      r0, r4, r5, lsl #2       @ 020C261C 050184e0
    ldr      r1, [r0, #0x74]          @ 020C2620 741090e5
    cmp      r1, #0                   @ 020C2624 000051e3
    beq      loc_020C2654             @ 020C2628 0900000a
    ldm      r1, {r0, r1}             @ 020C262C 030091e8
    bl       sub_020AE3AC             @ 020C2630 5dafffeb
    ldr      r1, [r4, #0x8c]          @ 020C2634 8c1094e5
    add      r1, r1, r0, lsl #1       @ 020C2638 801081e0
    add      r1, r1, #0x100           @ 020C263C 011c81e2
    strh     r5, [r1, #0xf0]          @ 020C2640 b05fc1e1
    ldr      r1, [r4, #0x8c]          @ 020C2644 8c1094e5
    add      r0, r1, r0, lsl #1       @ 020C2648 800081e0
    add      r0, r0, #0x200           @ 020C264C 020c80e2
    strh     r5, [r0]                 @ 020C2650 b050c0e1
loc_020C2654:
    add      r0, r5, #1               @ 020C2654 010085e2
    lsl      r0, r0, #0x10            @ 020C2658 0008a0e1
    asr      r5, r0, #0x10            @ 020C265C 4058a0e1
    cmp      r5, #6                   @ 020C2660 060055e3
    blt      sub_020C261C             @ 020C2664 ecffffba
    ldr      r1, [r4, #0x44]          @ 020C2668 441094e5
    ldr      r0, [r4, #0x8c]          @ 020C266C 8c0094e5
    ldrsh    r3, [r1]                 @ 020C2670 f030d1e1
    mov      r1, #0                   @ 020C2674 0010a0e3

@ ======================================================================
@ sub_020C2678  [arm]  addr=0x020C2678 size=0x138  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020C2678, sub_020CA404, sub_020C7E50, sub_020CA470, sub_020B802C, resource_ref_acquire, thunk_020CA460, sub_020B8320 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2678:
    .arm
    add      r2, r0, r1, lsl #1       @ 020C2678 812080e0
    add      r2, r2, #0x100           @ 020C267C 012c82e2
    ldrsh    r2, [r2, #0xf0]          @ 020C2680 f02fd2e1
    cmp      r3, r2                   @ 020C2684 020053e1
    bne      loc_020C26C8             @ 020C2688 0e00001a
    ldr      r8, [pc, #0x30c]         @ 020C268C 0c839fe5
    lsr      r7, r1, #0x1f            @ 020C2690 a17fa0e1
    smull    r2, r3, r8, r1           @ 020C2694 9821c3e0
    add      r3, r7, r3, asr #1       @ 020C2698 c33087e0
    mov      r5, #5                   @ 020C269C 0550a0e3
    smull    r2, r3, r5, r3           @ 020C26A0 9523c3e0
    smull    r3, r5, r8, r1           @ 020C26A4 9831c5e0
    sub      r3, r1, r2               @ 020C26A8 023041e0
    add      r0, r0, #0x100           @ 020C26AC 010c80e2
    strh     r3, [r0, #0xe8]          @ 020C26B0 b83ec0e1
    ldr      r0, [r4, #0x8c]          @ 020C26B4 8c0094e5
    add      r5, r7, r5, asr #1       @ 020C26B8 c55087e0
    add      r0, r0, #0x100           @ 020C26BC 010c80e2
    strh     r5, [r0, #0xea]          @ 020C26C0 ba5ec0e1
    b        loc_020C26DC             @ 020C26C4 040000ea
loc_020C26C8:
    add      r1, r1, #1               @ 020C26C8 011081e2
    lsl      r1, r1, #0x10            @ 020C26CC 0118a0e1
    asr      r1, r1, #0x10            @ 020C26D0 4118a0e1
    cmp      r1, #8                   @ 020C26D4 080051e3
    blt      sub_020C2678             @ 020C26D8 e6ffffba
loc_020C26DC:
    mov      r7, #0                   @ 020C26DC 0070a0e3
    mov      r0, r7                   @ 020C26E0 0700a0e1
    bl       sub_020CA404             @ 020C26E4 461f00eb
    mov      r5, #1                   @ 020C26E8 0150a0e3
    mov      r1, r0                   @ 020C26EC 0010a0e1
    mov      r0, r4                   @ 020C26F0 0400a0e1
    mov      r2, r5                   @ 020C26F4 0520a0e1
    bl       sub_020C7E50             @ 020C26F8 d41500eb
    mov      r0, r5                   @ 020C26FC 0500a0e1
    bl       sub_020CA470             @ 020C2700 5a1f00eb
    sub      r5, r5, #2               @ 020C2704 025045e2
    str      r5, [sp]                 @ 020C2708 00508de5
    str      r5, [sp, #4]             @ 020C270C 04508de5
    ldr      r1, [r4, #0x20]          @ 020C2710 201094e5
    ldr      r2, [r4, #0x24]          @ 020C2714 242094e5
    ldr      r3, [r4, #0x28]          @ 020C2718 283094e5
    lsl      r1, r1, #0x10            @ 020C271C 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2720 0228a0e1
    lsl      r3, r3, #0x10            @ 020C2724 0338a0e1
    asr      r1, r1, #0x10            @ 020C2728 4118a0e1
    asr      r2, r2, #0x10            @ 020C272C 4228a0e1
    asr      r3, r3, #0x10            @ 020C2730 4338a0e1
    bl       sub_020B802C             @ 020C2734 3cd6ffeb
    mov      r0, r7                   @ 020C2738 0700a0e1
    bl       resource_ref_acquire     @ 020C273C 7a19ffeb
    mov      r0, r7                   @ 020C2740 0700a0e1
    bl       thunk_020CA460           @ 020C2744 451f00eb
    mov      r1, r0                   @ 020C2748 0010a0e1
    ldr      r0, [r4, #0x28]          @ 020C274C 280094e5
    lsl      r0, r0, #0x10            @ 020C2750 0008a0e1
    asr      r0, r0, #0x10            @ 020C2754 4008a0e1
    str      r0, [sp]                 @ 020C2758 00008de5
    ldr      r0, [r4, #0x8c]          @ 020C275C 8c0094e5
    ldr      r2, [r4, #0x20]          @ 020C2760 202094e5
    ldr      r3, [r4, #0x24]          @ 020C2764 243094e5
    lsl      r2, r2, #0x10            @ 020C2768 0228a0e1
    lsl      r3, r3, #0x10            @ 020C276C 0338a0e1
    ldr      r0, [r0]                 @ 020C2770 000090e5
    asr      r2, r2, #0x10            @ 020C2774 4228a0e1
    asr      r3, r3, #0x10            @ 020C2778 4338a0e1
    bl       sub_020B8320             @ 020C277C e7d6ffeb
    ldr      r0, [r4, #0x8c]          @ 020C2780 8c0094e5
    ldr      r0, [r0]                 @ 020C2784 000090e5
    bl       sub_020892D0             @ 020C2788 d01affeb
    mov      r0, r4                   @ 020C278C 0400a0e1
    mov      r1, r7                   @ 020C2790 0710a0e1
    bl       sub_020C6B4C             @ 020C2794 ec1000eb
    mov      r0, #9                   @ 020C2798 0900a0e3
    bl       thunk_020CA418           @ 020C279C 1d1f00eb
    mov      r1, r0                   @ 020C27A0 0010a0e1
    mov      r0, r4                   @ 020C27A4 0400a0e1
    mov      r2, #0x21                @ 020C27A8 2120a0e3
    bl       sub_020C6D20             @ 020C27AC 5b1100eb

@ ======================================================================
@ sub_020C27B0  [arm]  addr=0x020C27B0 size=0xC8  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA484, sub_020B8DA8, sub_020C27B0, sub_020C2878, sub_020CA498, sub_020B8E74
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C27B0:
    .arm
    add      r0, r7, #2               @ 020C27B0 020087e2
    bl       sub_020CA484             @ 020C27B4 321f00eb
    str      r5, [sp]                 @ 020C27B8 00508de5
    ldr      r1, [r4, #0x20]          @ 020C27BC 201094e5
    ldr      r2, [r4, #0x2c]          @ 020C27C0 2c2094e5
    lsl      r1, r1, #0x10            @ 020C27C4 0118a0e1
    lsl      r2, r2, #0x10            @ 020C27C8 0228a0e1
    mov      r3, r5                   @ 020C27CC 0530a0e1
    asr      r1, r1, #0x10            @ 020C27D0 4118a0e1
    asr      r2, r2, #0x10            @ 020C27D4 4228a0e1
    bl       sub_020B8DA8             @ 020C27D8 72d9ffeb
    add      r1, r7, #1               @ 020C27DC 011087e2
    ldr      r2, [r4, #0x8c]          @ 020C27E0 8c2094e5
    lsl      r1, r1, #0x10            @ 020C27E4 0118a0e1
    add      r2, r2, r7, lsl #2       @ 020C27E8 072182e0
    asr      r7, r1, #0x10            @ 020C27EC 4178a0e1
    str      r0, [r2, #0xf4]          @ 020C27F0 f40082e5
    cmp      r7, #0xc                 @ 020C27F4 0c0057e3
    blt      sub_020C27B0             @ 020C27F8 ecffffba
    ldr      r0, [r4, #0x8c]          @ 020C27FC 8c0094e5
    mov      r8, #0                   @ 020C2800 0080a0e3
    add      r0, r0, #0x200           @ 020C2804 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020C2808 fc01d0e1
    cmp      r0, #0                   @ 020C280C 000050e3
    ble      sub_020C2878             @ 020C2810 180000da
    mov      r5, #1                   @ 020C2814 0150a0e3
loc_020C2818:
    mov      r7, r6                   @ 020C2818 0670a0e1
    cmp      r8, #6                   @ 020C281C 060058e3
    add      r0, r8, #2               @ 020C2820 020088e2
    movlt    r7, r5                   @ 020C2824 0570a0b1
    bl       sub_020CA498             @ 020C2828 1a1f00eb
    ldr      r1, [r4, #0x20]          @ 020C282C 201094e5
    ldr      r2, [r4, #0x2c]          @ 020C2830 2c2094e5
    lsl      r1, r1, #0x10            @ 020C2834 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2838 0228a0e1
    mov      r3, r7                   @ 020C283C 0730a0e1
    asr      r1, r1, #0x10            @ 020C2840 4118a0e1
    asr      r2, r2, #0x10            @ 020C2844 4228a0e1
    bl       sub_020B8E74             @ 020C2848 89d9ffeb
    ldr      r1, [r4, #0x8c]          @ 020C284C 8c1094e5
    add      r2, r8, #1               @ 020C2850 012088e2
    add      r1, r1, r8, lsl #2       @ 020C2854 081181e0
    str      r0, [r1, #0x124]         @ 020C2858 240181e5
    ldr      r1, [r4, #0x8c]          @ 020C285C 8c1094e5
    lsl      r0, r2, #0x10            @ 020C2860 0208a0e1
    add      r1, r1, #0x200           @ 020C2864 021c81e2
    ldrsh    r1, [r1, #0x1c]          @ 020C2868 fc11d1e1
    asr      r8, r0, #0x10            @ 020C286C 4088a0e1
    cmp      r1, r0, asr #16          @ 020C2870 400851e1
    bgt      loc_020C2818             @ 020C2874 e7ffffca

@ ======================================================================
@ sub_020C2878  [arm]  addr=0x020C2878 size=0x12C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_020C80DC, sub_020CA43C, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C2E1C, sub_020C3568, sub_020C4DA4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2878:
    .arm
    mov      r0, r4                   @ 020C2878 0400a0e1
    mov      r1, #1                   @ 020C287C 0110a0e3
    bl       format_020C80DC          @ 020C2880 151600eb
    ldr      r0, [r4, #0x8c]          @ 020C2884 8c0094e5
    mov      r1, #8                   @ 020C2888 0810a0e3
    ldr      r0, [r0, #0x1d4]         @ 020C288C d40190e5
    mov      r7, #0                   @ 020C2890 0070a0e3
    tst      r0, #0x100               @ 020C2894 010c10e3
    movne    r7, r1                   @ 020C2898 0170a011
    movne    r1, #0xd                 @ 020C289C 0d10a013
    bne      loc_020C28AC             @ 020C28A0 0100001a
    tst      r0, #0x100000            @ 020C28A4 010610e3
    movne    r1, #0x15                @ 020C28A8 1510a013
loc_020C28AC:
    lsl      r0, r1, #1               @ 020C28AC 8100a0e1
    bl       sub_020CA43C             @ 020C28B0 e11e00eb
    mov      r5, #1                   @ 020C28B4 0150a0e3
    mov      r2, r0                   @ 020C28B8 0020a0e1
    mov      r0, r4                   @ 020C28BC 0400a0e1
    mov      r1, r5                   @ 020C28C0 0510a0e1
    bl       sub_020C8144             @ 020C28C4 1e1600eb
    ldr      r2, [r4, #0x8c]          @ 020C28C8 8c2094e5
    mov      r1, #0                   @ 020C28CC 0010a0e3
    ldr      r6, [r2]                 @ 020C28D0 006092e5
    sub      r5, r5, #2               @ 020C28D4 025045e2
    str      r5, [sp]                 @ 020C28D8 00508de5
    str      r0, [sp, #4]             @ 020C28DC 04008de5
    mov      r0, r6                   @ 020C28E0 0600a0e1
    mov      r2, r7                   @ 020C28E4 0720a0e1
    mov      r3, r1                   @ 020C28E8 0130a0e1
    bl       sub_0208927C             @ 020C28EC 621affeb
    mov      r0, r6                   @ 020C28F0 0600a0e1
    bl       sub_020892A4             @ 020C28F4 6a1affeb
    mov      r0, r4                   @ 020C28F8 0400a0e1
    bl       sub_020C2E1C             @ 020C28FC 460100eb
    ldr      r1, [r4, #0x8c]          @ 020C2900 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020C2904 d40191e5
    tst      r0, #0x800               @ 020C2908 020b10e3
    add      r0, r1, #0x100           @ 020C290C 010c81e2
    bne      loc_020C293C             @ 020C2910 0900001a
    ldrsh    r1, [r0, #0xea]          @ 020C2914 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C2918 f82ed0e1
    mov      r0, r4                   @ 020C291C 0400a0e1
    add      r1, r1, r1, lsl #2       @ 020C2920 011181e0
    add      r1, r2, r1               @ 020C2924 011082e0
    lsl      r2, r1, #0x10            @ 020C2928 0128a0e1
    mov      r1, r5                   @ 020C292C 0510a0e1
    asr      r2, r2, #0x10            @ 020C2930 4228a0e1
    bl       sub_020C3568             @ 020C2934 0b0300eb
    b        loc_020C2954             @ 020C2938 050000ea
loc_020C293C:
    ldrsh    r2, [r0, #0xea]          @ 020C293C fa2ed0e1
    mov      r0, r4                   @ 020C2940 0400a0e1
    rsb      r1, r2, #1               @ 020C2944 011062e2
    lsl      r1, r1, #0x10            @ 020C2948 0118a0e1
    asr      r1, r1, #0x10            @ 020C294C 4118a0e1
    bl       sub_020C4DA4             @ 020C2950 130900eb
loc_020C2954:
    ldr      r1, [r4, #0x8c]          @ 020C2954 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020C2958 d40191e5
    tst      r0, #0x100000            @ 020C295C 010610e3
    addeq    sp, sp, #0x14            @ 020C2960 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020C2964 f881bd08
    mov      r5, #2                   @ 020C2968 0250a0e3
    ldr      r0, [r1, #0x90]          @ 020C296C 900091e5
    mov      r1, r5                   @ 020C2970 0510a0e1
    bl       obj_flags_set            @ 020C2974 c209ffeb
    ldr      r0, [r4, #0x8c]          @ 020C2978 8c0094e5
    mov      r1, r5                   @ 020C297C 0510a0e1
    ldr      r0, [r0, #0xa8]          @ 020C2980 a80090e5
    bl       obj_flags_clear          @ 020C2984 c809ffeb
    add      sp, sp, #0x14            @ 020C2988 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020C298C f881bde8
    .word    0x0215AAB8          @ 020C2990 | ptr to string "BTLEFF.BIN"
    .word    0x0000C970          @ 020C2994
    .word    0x0215AAC4          @ 020C2998 | ptr to string "BTLEFFPK.PAK"
    .word    0x02173614          @ 020C299C
    .word    0x66666667          @ 020C29A0

@ ======================================================================
@ sub_020C29A4  [arm]  addr=0x020C29A4 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020C302C, sub_020C5000, sub_020C3E40, sub_020C41F4, sub_020C4C6C, sub_020C3614
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C29A4:
    .arm
    push     {r4, lr}                 @ 020C29A4 10402de9
    bl       task_get_current         @ 020C29A8 e4d9feeb
    mov      r4, r0                   @ 020C29AC 0040a0e1
    ldr      r1, [r4, #0x8c]          @ 020C29B0 8c1094e5
    ldr      r1, [r1, #0x1d4]         @ 020C29B4 d41191e5
    tst      r1, #0x100               @ 020C29B8 010c11e3
    bne      loc_020C29D8             @ 020C29BC 0500001a
    tst      r1, #0x100000            @ 020C29C0 010611e3
    bne      loc_020C29D0             @ 020C29C4 0100001a
    bl       sub_020C302C             @ 020C29C8 970100eb
    b        loc_020C29F4             @ 020C29CC 080000ea
loc_020C29D0:
    bl       sub_020C5000             @ 020C29D0 8a0900eb
    b        loc_020C29F4             @ 020C29D4 060000ea
loc_020C29D8:
    tst      r1, #0x800               @ 020C29D8 020b11e3
    bne      loc_020C29E8             @ 020C29DC 0100001a
    bl       sub_020C3E40             @ 020C29E0 160500eb
    b        loc_020C29EC             @ 020C29E4 000000ea
loc_020C29E8:
    bl       sub_020C41F4             @ 020C29E8 010600eb
loc_020C29EC:
    mov      r0, r4                   @ 020C29EC 0400a0e1
    bl       sub_020C4C6C             @ 020C29F0 9d0800eb
loc_020C29F4:
    mov      r0, r4                   @ 020C29F4 0400a0e1
    bl       sub_020C3614             @ 020C29F8 050300eb
    pop      {r4, pc}                 @ 020C29FC 1080bde8

@ ======================================================================
@ sub_020C2A00  [arm]  addr=0x020C2A00 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020B8308, resource_ref_release, sub_020C6B4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C2A00:
    .arm
    push     {r3, r4, r5, lr}         @ 020C2A00 38402de9
    bl       task_get_current         @ 020C2A04 cdd9feeb
    mov      r4, r0                   @ 020C2A08 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020C2A0C 8c0094e5
    ldr      r0, [r0]                 @ 020C2A10 000090e5
    bl       sub_020B8308             @ 020C2A14 3bd6ffeb
    mov      r5, #0                   @ 020C2A18 0050a0e3
    mov      r0, r5                   @ 020C2A1C 0500a0e1
    bl       resource_ref_release     @ 020C2A20 df18ffeb
    mov      r0, r4                   @ 020C2A24 0400a0e1
    mov      r1, #1                   @ 020C2A28 0110a0e3
    bl       sub_020C6B4C             @ 020C2A2C 461000eb

@ ======================================================================
@ sub_020C2A30  [arm]  addr=0x020C2A30 size=0x68  category=unknown
@   - Contains a loop
@   - Calls: thunk_020B8E68, sub_020C2A30, sub_020C2A98, thunk_020B8F48
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2A30:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C2A30 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020C2A34 050180e0
    ldr      r0, [r0, #0xf4]          @ 020C2A38 f40090e5
    bl       thunk_020B8E68           @ 020C2A3C 09d9ffeb
    add      r0, r5, #1               @ 020C2A40 010085e2
    lsl      r0, r0, #0x10            @ 020C2A44 0008a0e1
    asr      r5, r0, #0x10            @ 020C2A48 4058a0e1
    cmp      r5, #0xc                 @ 020C2A4C 0c0055e3
    blt      sub_020C2A30             @ 020C2A50 f6ffffba
    ldr      r2, [r4, #0x8c]          @ 020C2A54 8c2094e5
    mov      r5, #0                   @ 020C2A58 0050a0e3
    add      r0, r2, #0x200           @ 020C2A5C 020c82e2
    ldrsh    r0, [r0, #0x1c]          @ 020C2A60 fc01d0e1
    cmp      r0, #0                   @ 020C2A64 000050e3
    ble      sub_020C2A98             @ 020C2A68 0a0000da
loc_020C2A6C:
    add      r0, r2, r5, lsl #2       @ 020C2A6C 050182e0
    ldr      r0, [r0, #0x124]         @ 020C2A70 240190e5
    bl       thunk_020B8F48           @ 020C2A74 33d9ffeb
    ldr      r2, [r4, #0x8c]          @ 020C2A78 8c2094e5
    add      r0, r5, #1               @ 020C2A7C 010085e2
    add      r1, r2, #0x200           @ 020C2A80 021c82e2
    lsl      r0, r0, #0x10            @ 020C2A84 0008a0e1
    ldrsh    r1, [r1, #0x1c]          @ 020C2A88 fc11d1e1
    asr      r5, r0, #0x10            @ 020C2A8C 4058a0e1
    cmp      r1, r0, asr #16          @ 020C2A90 400851e1
    bgt      loc_020C2A6C             @ 020C2A94 f4ffffca

@ ======================================================================
@ sub_020C2A98  [arm]  addr=0x020C2A98 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207FF4C, sub_0208AFC0, sub_020C7EFC, sub_020C812C, sub_0208ECA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2A98:
    .arm
    ldr      r0, [r4, #0x20]          @ 020C2A98 200094e5
    bl       sub_0207FF4C             @ 020C2A9C 2af5feeb
    ldr      r0, [r4, #0x8c]          @ 020C2AA0 8c0094e5
    ldr      r0, [r0, #0x184]         @ 020C2AA4 840190e5
    cmp      r0, #0                   @ 020C2AA8 000050e3
    beq      loc_020C2AC0             @ 020C2AAC 0300000a
    bl       sub_0208AFC0             @ 020C2AB0 4221ffeb
    ldr      r0, [r4, #0x8c]          @ 020C2AB4 8c0094e5
    mov      r1, #0                   @ 020C2AB8 0010a0e3
    str      r1, [r0, #0x184]         @ 020C2ABC 841180e5
loc_020C2AC0:
    mov      r5, #1                   @ 020C2AC0 0150a0e3
    mov      r0, r4                   @ 020C2AC4 0400a0e1
    mov      r1, r5                   @ 020C2AC8 0510a0e1
    bl       sub_020C7EFC             @ 020C2ACC 0a1500eb
    mov      r0, r4                   @ 020C2AD0 0400a0e1
    mov      r1, r5                   @ 020C2AD4 0510a0e1
    bl       sub_020C812C             @ 020C2AD8 931500eb
    ldr      r0, [r4, #0x8c]          @ 020C2ADC 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020C2AE0 d40190e5
    tst      r0, #0x100               @ 020C2AE4 010c10e3
    popeq    {r3, r4, r5, pc}         @ 020C2AE8 3880bd08
    bl       sub_0208ECA8             @ 020C2AEC 6d30ffeb
    pop      {r3, r4, r5, pc}         @ 020C2AF0 3880bde8

@ ======================================================================
@ sub_020C2AF4  [arm]  addr=0x020C2AF4 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020B8E2C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C2AF4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C2AF4 f84f2de9
    sub      sp, sp, #0x30            @ 020C2AF8 30d04de2
    movs     sb, r1                   @ 020C2AFC 0190b0e1
    mov      sl, r0                   @ 020C2B00 00a0a0e1
    mov      r8, r2                   @ 020C2B04 0280a0e1
    mov      r7, r3                   @ 020C2B08 0370a0e1
    bne      loc_020C2B9C             @ 020C2B0C 2200001a
    ldr      r1, [sl, #0x8c]          @ 020C2B10 8c109ae5
    add      r0, r8, #0x14            @ 020C2B14 140088e2
    add      r0, r1, r0, lsl #2       @ 020C2B18 000181e0
    mov      r4, #2                   @ 020C2B1C 0240a0e3
    ldr      r0, [r0, #0x28]          @ 020C2B20 280090e5
    mov      r1, r4                   @ 020C2B24 0410a0e1
    bl       obj_flags_set            @ 020C2B28 5509ffeb
    ldr      r1, [sl, #0x8c]          @ 020C2B2C 8c109ae5
    add      r0, r8, #6               @ 020C2B30 060088e2
    add      r0, r1, r0, lsl #2       @ 020C2B34 000181e0
    ldr      r0, [r0, #0x28]          @ 020C2B38 280090e5
    mov      r1, r4                   @ 020C2B3C 0410a0e1
    bl       obj_flags_set            @ 020C2B40 4f09ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2B44 8c009ae5
    mov      r1, r4                   @ 020C2B48 0410a0e1
    add      r0, r0, r8, lsl #2       @ 020C2B4C 080180e0
    ldr      r0, [r0, #0x28]          @ 020C2B50 280090e5
    bl       obj_flags_set            @ 020C2B54 4a09ffeb
    mov      r4, #0                   @ 020C2B58 0040a0e3
    ldr      r0, [sl, #0x8c]          @ 020C2B5C 8c009ae5
    lsl      r5, r8, #1               @ 020C2B60 8850a0e1
    add      r0, r0, r5, lsl #2       @ 020C2B64 050180e0
    ldr      r0, [r0, #0xf4]          @ 020C2B68 f40090e5
    mov      r1, r4                   @ 020C2B6C 0410a0e1
    mov      r2, r4                   @ 020C2B70 0420a0e1
    bl       sub_020B8E2C             @ 020C2B74 acd8ffeb
    ldr      r1, [sl, #0x8c]          @ 020C2B78 8c109ae5
    add      r0, r5, #1               @ 020C2B7C 010085e2
    add      r0, r1, r0, lsl #2       @ 020C2B80 000181e0
    ldr      r0, [r0, #0xf4]          @ 020C2B84 f40090e5
    mov      r1, r4                   @ 020C2B88 0410a0e1
    mov      r2, r4                   @ 020C2B8C 0420a0e1
    bl       sub_020B8E2C             @ 020C2B90 a5d8ffeb
    add      sp, sp, #0x30            @ 020C2B94 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C2B98 f88fbde8
loc_020C2B9C:
    mov      r4, #0                   @ 020C2B9C 0040a0e3
    add      fp, sp, #0x1a            @ 020C2BA0 1ab08de2

@ ======================================================================
@ sub_020C2BA4  [arm]  addr=0x020C2BA4 size=0x278  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA428, sub_020C2BA4, obj_set_position, obj_destroy, species_get_info, thunk_020CA418, sub_020B806C, sub_020C6E30 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2BA4:
    .arm
    add      r0, r4, #8               @ 020C2BA4 080084e2
    lsl      r5, r0, #1               @ 020C2BA8 8050a0e1
    mov      r0, r5                   @ 020C2BAC 0500a0e1
    lsl      r6, r4, #1               @ 020C2BB0 8460a0e1
    bl       sub_020CA428             @ 020C2BB4 1b1e00eb
    lsl      r1, r6, #1               @ 020C2BB8 8610a0e1
    strh     r0, [fp, r1]             @ 020C2BBC b1008be1
    add      r0, r5, #1               @ 020C2BC0 010085e2
    bl       sub_020CA428             @ 020C2BC4 171e00eb
    add      r1, r4, #1               @ 020C2BC8 011084e2
    lsl      r1, r1, #0x10            @ 020C2BCC 0118a0e1
    add      r2, fp, r6, lsl #1       @ 020C2BD0 86208be0
    asr      r4, r1, #0x10            @ 020C2BD4 4148a0e1
    strh     r0, [r2, #2]             @ 020C2BD8 b200c2e1
    cmp      r4, #5                   @ 020C2BDC 050054e3
    blt      sub_020C2BA4             @ 020C2BE0 efffffba
    ldr      r2, [sl, #0x8c]          @ 020C2BE4 8c209ae5
    add      r0, r8, #0x14            @ 020C2BE8 140088e2
    ldrsh    r1, [sp, #0x1a]          @ 020C2BEC fa11dde1
    add      r0, r2, r0, lsl #2       @ 020C2BF0 000182e0
    ldrsh    r4, [sp, #0x58]          @ 020C2BF4 f845dde1
    ldrsh    r2, [sp, #0x1c]          @ 020C2BF8 fc21dde1
    ldr      r0, [r0, #0x28]          @ 020C2BFC 280090e5
    add      r1, r7, r1               @ 020C2C00 011087e0
    add      r2, r4, r2               @ 020C2C04 022084e0
    bl       obj_set_position         @ 020C2C08 9508ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2C0C 8c009ae5
    add      r0, r0, r8, lsl #2       @ 020C2C10 080180e0
    ldr      r0, [r0, #0x28]          @ 020C2C14 280090e5
    bl       obj_destroy              @ 020C2C18 6108ffeb
    ldrsh    r0, [sb, #0xc]           @ 020C2C1C fc00d9e1
    bl       species_get_info         @ 020C2C20 eca6ffeb
    mov      r5, r0                   @ 020C2C24 0050a0e1
    ldr      r0, [r5, #4]             @ 020C2C28 040095e5
    ldrsh    r6, [r0, #4]             @ 020C2C2C f460d0e1
    cmn      r6, #1                   @ 020C2C30 010076e3
    beq      loc_020C2C6C             @ 020C2C34 0c00000a
    add      r0, r8, #9               @ 020C2C38 090088e2
    bl       thunk_020CA418           @ 020C2C3C f51d00eb
    ldr      r1, [sl, #0x20]          @ 020C2C40 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020C2C44 2c209ae5
    lsl      r1, r1, #0x10            @ 020C2C48 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2C4C 0228a0e1
    mov      r3, r6                   @ 020C2C50 0630a0e1
    asr      r1, r1, #0x10            @ 020C2C54 4118a0e1
    asr      r2, r2, #0x10            @ 020C2C58 4228a0e1
    bl       sub_020B806C             @ 020C2C5C 02d5ffeb
    ldr      r1, [sl, #0x8c]          @ 020C2C60 8c109ae5
    add      r1, r1, r8, lsl #2       @ 020C2C64 081181e0
    str      r0, [r1, #0x28]          @ 020C2C68 280081e5
loc_020C2C6C:
    ldr      r0, [sl, #0x8c]          @ 020C2C6C 8c009ae5
    ldrsh    r1, [sp, #0x1e]          @ 020C2C70 fe11dde1
    ldrsh    r2, [sp, #0x20]          @ 020C2C74 f022dde1
    add      r0, r0, r8, lsl #2       @ 020C2C78 080180e0
    ldr      r0, [r0, #0x28]          @ 020C2C7C 280090e5
    add      r1, r7, r1               @ 020C2C80 011087e0
    add      r2, r4, r2               @ 020C2C84 022084e0
    bl       obj_set_position         @ 020C2C88 7508ffeb
    ldr      r0, [r5]                 @ 020C2C8C 000095e5
    add      r2, sp, #0               @ 020C2C90 00208de2
    ldrsb    r1, [r0, #3]             @ 020C2C94 d310d0e1
    mov      r0, #0                   @ 020C2C98 0000a0e3
    bl       sub_020C6E30             @ 020C2C9C 631000eb
    ldr      r0, [sl, #0x8c]          @ 020C2CA0 8c009ae5
    add      r5, r8, #6               @ 020C2CA4 065088e2
    add      r0, r0, r5, lsl #2       @ 020C2CA8 050180e0
    ldrsh    r1, [sp]                 @ 020C2CAC f010dde1
    ldr      r0, [r0, #0x28]          @ 020C2CB0 280090e5
    bl       sub_02084F00             @ 020C2CB4 9108ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2CB8 8c009ae5
    ldrsh    r1, [sp, #0x22]          @ 020C2CBC f212dde1
    ldrsh    r2, [sp, #0x24]          @ 020C2CC0 f422dde1
    add      r0, r0, r5, lsl #2       @ 020C2CC4 050180e0
    ldr      r0, [r0, #0x28]          @ 020C2CC8 280090e5
    add      r1, r7, r1               @ 020C2CCC 011087e0
    add      r2, r4, r2               @ 020C2CD0 022084e0
    bl       obj_set_position         @ 020C2CD4 6208ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2CD8 8c009ae5
    lsl      r5, r8, #1               @ 020C2CDC 8850a0e1
    add      r0, r0, r5, lsl #2       @ 020C2CE0 050180e0
    ldrsh    r1, [sb, #0x28]          @ 020C2CE4 f812d9e1
    ldrsh    r2, [sb, #0x2a]          @ 020C2CE8 fa22d9e1
    ldr      r0, [r0, #0xf4]          @ 020C2CEC f40090e5
    bl       sub_020B8E2C             @ 020C2CF0 4dd8ffeb
    ldrsh    r1, [sp, #0x26]          @ 020C2CF4 f612dde1
    ldrsh    r2, [sp, #0x28]          @ 020C2CF8 f822dde1
    ldr      r0, [sl, #0x8c]          @ 020C2CFC 8c009ae5
    add      r1, r7, r1               @ 020C2D00 011087e0
    add      r0, r0, r5, lsl #2       @ 020C2D04 050180e0
    add      r2, r4, r2               @ 020C2D08 022084e0
    lsl      r1, r1, #0x10            @ 020C2D0C 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2D10 0228a0e1
    ldr      r0, [r0, #0xf4]          @ 020C2D14 f40090e5
    asr      r1, r1, #0x10            @ 020C2D18 4118a0e1
    asr      r2, r2, #0x10            @ 020C2D1C 4228a0e1
    bl       thunk_020B8E5C           @ 020C2D20 4dd8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2D24 8c009ae5
    add      r5, r5, #1               @ 020C2D28 015085e2
    add      r0, r0, r5, lsl #2       @ 020C2D2C 050180e0
    ldrsh    r1, [sb, #0x2c]          @ 020C2D30 fc12d9e1
    ldrsh    r2, [sb, #0x2e]          @ 020C2D34 fe22d9e1
    ldr      r0, [r0, #0xf4]          @ 020C2D38 f40090e5
    bl       sub_020B8E2C             @ 020C2D3C 3ad8ffeb
    ldrsh    r1, [sp, #0x2a]          @ 020C2D40 fa12dde1
    ldrsh    r2, [sp, #0x2c]          @ 020C2D44 fc22dde1
    ldr      r0, [sl, #0x8c]          @ 020C2D48 8c009ae5
    add      r1, r7, r1               @ 020C2D4C 011087e0
    add      r0, r0, r5, lsl #2       @ 020C2D50 050180e0
    add      r2, r4, r2               @ 020C2D54 022084e0
    lsl      r1, r1, #0x10            @ 020C2D58 0118a0e1
    lsl      r2, r2, #0x10            @ 020C2D5C 0228a0e1
    ldr      r0, [r0, #0xf4]          @ 020C2D60 f40090e5
    asr      r1, r1, #0x10            @ 020C2D64 4118a0e1
    asr      r2, r2, #0x10            @ 020C2D68 4228a0e1
    bl       thunk_020B8E5C           @ 020C2D6C 3ad8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2D70 8c009ae5
    ldrsb    r1, [sb, #0x3c]          @ 020C2D74 dc13d9e1
    add      r0, r0, r8, lsl #2       @ 020C2D78 080180e0
    ldr      r0, [r0, #0x124]         @ 020C2D7C 240190e5
    bl       sub_020B8EF8             @ 020C2D80 5cd8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2D84 8c009ae5
    sub      r1, r7, #6               @ 020C2D88 061047e2
    add      r0, r0, r8, lsl #2       @ 020C2D8C 080180e0
    ldr      r0, [r0, #0x124]         @ 020C2D90 240190e5
    add      r2, r4, #0x28            @ 020C2D94 282084e2
    bl       thunk_020B8F54           @ 020C2D98 6dd8ffeb
    ldr      r1, [sl, #0x8c]          @ 020C2D9C 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020C2DA0 d40191e5
    tst      r0, #0x100               @ 020C2DA4 010c10e3
    addeq    sp, sp, #0x30            @ 020C2DA8 30d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C2DAC f88fbd08
    add      r5, r8, #6               @ 020C2DB0 065088e2
    add      r0, r1, r5, lsl #2       @ 020C2DB4 050181e0
    ldrsh    r1, [sb, #0x28]          @ 020C2DB8 f812d9e1
    ldrsh    r2, [sb, #0x2a]          @ 020C2DBC fa22d9e1
    ldr      r0, [r0, #0x124]         @ 020C2DC0 240190e5
    bl       sub_020B8F10             @ 020C2DC4 51d8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2DC8 8c009ae5
    add      r1, r7, #0xc             @ 020C2DCC 0c1087e2
    add      r0, r0, r5, lsl #2       @ 020C2DD0 050180e0
    ldr      r0, [r0, #0x124]         @ 020C2DD4 240190e5
    add      r2, r4, #0x34            @ 020C2DD8 342084e2
    bl       thunk_020B8F54           @ 020C2DDC 5cd8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2DE0 8c009ae5
    add      r5, r8, #0xc             @ 020C2DE4 0c5088e2
    add      r0, r0, r5, lsl #2       @ 020C2DE8 050180e0
    ldrsh    r1, [sb, #0x2c]          @ 020C2DEC fc12d9e1
    ldrsh    r2, [sb, #0x2e]          @ 020C2DF0 fe22d9e1
    ldr      r0, [r0, #0x124]         @ 020C2DF4 240190e5
    bl       sub_020B8F10             @ 020C2DF8 44d8ffeb
    ldr      r0, [sl, #0x8c]          @ 020C2DFC 8c009ae5
    add      r1, r7, #0xc             @ 020C2E00 0c1087e2
    add      r0, r0, r5, lsl #2       @ 020C2E04 050180e0
    ldr      r0, [r0, #0x124]         @ 020C2E08 240190e5
    add      r2, r4, #0x3e            @ 020C2E0C 3e2084e2
    bl       thunk_020B8F54           @ 020C2E10 4fd8ffeb
    add      sp, sp, #0x30            @ 020C2E14 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C2E18 f88fbde8

@ ======================================================================
@ sub_020C2E1C  [arm]  addr=0x020C2E1C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8368
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C2E1C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C2E1C f04f2de9
    sub      sp, sp, #0x1c            @ 020C2E20 1cd04de2
    mov      sl, r0                   @ 020C2E24 00a0a0e1
    add      r0, sp, #4               @ 020C2E28 04008de2
    bl       sub_020C8368             @ 020C2E2C 4d1500eb
    mov      r7, #0                   @ 020C2E30 0070a0e3
    mov      sb, r7                   @ 020C2E34 0790a0e1
    mov      fp, #2                   @ 020C2E38 02b0a0e3
    mvn      r4, #0                   @ 020C2E3C 0040e0e3

@ ======================================================================
@ sub_020C2E40  [arm]  addr=0x020C2E40 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, obj_flags_set, sub_020CA428, sub_020C2AF4, sub_020C2E40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2E40:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C2E40 8c009ae5
    mov      r1, fp                   @ 020C2E44 0b10a0e1
    add      r0, r0, sb, lsl #2       @ 020C2E48 090180e0
    ldr      r0, [r0, #0x58]          @ 020C2E4C 580090e5
    bl       obj_flags_clear          @ 020C2E50 9508ffeb
    ldr      r1, [sl, #0x8c]          @ 020C2E54 8c109ae5
    add      r0, r1, sb, lsl #1       @ 020C2E58 890081e0
    add      r0, r0, #0x100           @ 020C2E5C 010c80e2
    ldrsh    r5, [r0, #0xf0]          @ 020C2E60 f05fd0e1
    cmp      r5, r4                   @ 020C2E64 040055e1
    beq      loc_020C2EE4             @ 020C2E68 1d00000a
    add      r0, r1, sb, lsl #2       @ 020C2E6C 090181e0
    ldr      r0, [r0, #0x58]          @ 020C2E70 580090e5
    mov      r1, fp                   @ 020C2E74 0b10a0e1
    bl       obj_flags_set            @ 020C2E78 8108ffeb
    add      r0, sp, #4               @ 020C2E7C 04008de2
    ldr      r5, [r0, r5, lsl #2]     @ 020C2E80 055190e7
    mov      r6, #0                   @ 020C2E84 0060a0e3
    mov      r0, r6                   @ 020C2E88 0600a0e1
    cmp      r5, #0                   @ 020C2E8C 000055e3
    beq      loc_020C2EAC             @ 020C2E90 0500000a
    lsl      r8, sb, #1               @ 020C2E94 8980a0e1
    mov      r0, r8                   @ 020C2E98 0800a0e1
    bl       sub_020CA428             @ 020C2E9C 611d00eb
    mov      r6, r0                   @ 020C2EA0 0060a0e1
    add      r0, r8, #1               @ 020C2EA4 010088e2
    bl       sub_020CA428             @ 020C2EA8 5e1d00eb
loc_020C2EAC:
    ldr      r2, [sl, #0x8c]          @ 020C2EAC 8c209ae5
    mov      r1, r5                   @ 020C2EB0 0510a0e1
    add      r2, r2, sb, lsl #1       @ 020C2EB4 892082e0
    add      r2, r2, #0x200           @ 020C2EB8 022c82e2
    ldrsh    r5, [r2]                 @ 020C2EBC f050d2e1
    mov      r3, r6                   @ 020C2EC0 0630a0e1
    str      r0, [sp]                 @ 020C2EC4 00008de5
    mov      r0, sl                   @ 020C2EC8 0a00a0e1
    mov      r2, r5                   @ 020C2ECC 0520a0e1
    bl       sub_020C2AF4             @ 020C2ED0 07ffffeb
    mov      r0, #1                   @ 020C2ED4 0100a0e3
    lsl      r0, r0, r5               @ 020C2ED8 1005a0e1
    lsl      r0, r0, #0x10            @ 020C2EDC 0008a0e1
    orr      r7, r7, r0, asr #16      @ 020C2EE0 407887e1
loc_020C2EE4:
    add      r0, sb, #1               @ 020C2EE4 010089e2
    lsl      r0, r0, #0x10            @ 020C2EE8 0008a0e1
    asr      sb, r0, #0x10            @ 020C2EEC 4098a0e1
    cmp      sb, #8                   @ 020C2EF0 080059e3
    blt      sub_020C2E40             @ 020C2EF4 d1ffffba
    mov      r6, #0                   @ 020C2EF8 0060a0e3
    mov      r4, r6                   @ 020C2EFC 0640a0e1
    mov      r5, #1                   @ 020C2F00 0150a0e3

@ ======================================================================
@ sub_020C2F04  [arm]  addr=0x020C2F04 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C2AF4, sub_020C2F04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2F04:
    .arm
    tst      r7, r5, lsl r6           @ 020C2F04 150617e1
    bne      loc_020C2F24             @ 020C2F08 0500001a
    mov      r0, sl                   @ 020C2F0C 0a00a0e1
    mov      r1, r4                   @ 020C2F10 0410a0e1
    mov      r2, r6                   @ 020C2F14 0620a0e1
    mov      r3, r4                   @ 020C2F18 0430a0e1
    str      r4, [sp]                 @ 020C2F1C 00408de5
    bl       sub_020C2AF4             @ 020C2F20 f3feffeb
loc_020C2F24:
    add      r0, r6, #1               @ 020C2F24 010086e2
    lsl      r0, r0, #0x10            @ 020C2F28 0008a0e1
    asr      r6, r0, #0x10            @ 020C2F2C 4068a0e1
    cmp      r6, #6                   @ 020C2F30 060056e3
    blt      sub_020C2F04             @ 020C2F34 f2ffffba
    add      sp, sp, #0x1c            @ 020C2F38 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C2F3C f08fbde8

@ ======================================================================
@ sub_020C2F40  [arm]  addr=0x020C2F40 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8368
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2F40:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020C2F40 f8412de9
    sub      sp, sp, #0x34            @ 020C2F44 34d04de2
    add      r4, sp, #0xc             @ 020C2F48 0c408de2
    mov      r6, r0                   @ 020C2F4C 0060a0e1
    mov      r0, r4                   @ 020C2F50 0400a0e1
    bl       sub_020C8368             @ 020C2F54 031500eb
    ldr      r3, [r6, #0x8c]          @ 020C2F58 8c3096e5
    add      r0, r3, #0x100           @ 020C2F5C 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C2F60 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C2F64 f82ed0e1
    add      r0, r1, r1, lsl #2       @ 020C2F68 010181e0
    add      r0, r2, r0               @ 020C2F6C 000082e0
    add      r0, r3, r0, lsl #1       @ 020C2F70 800083e0
    add      r0, r0, #0x100           @ 020C2F74 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C2F78 f00fd0e1
    cmn      r0, #1                   @ 020C2F7C 010070e3
    addeq    sp, sp, #0x34            @ 020C2F80 34d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020C2F84 f881bd08
    ldr      r5, [r4, r0, lsl #2]     @ 020C2F88 005194e7
    mov      r4, #0                   @ 020C2F8C 0040a0e3
    mov      r8, #1                   @ 020C2F90 0180a0e3
    add      r7, sp, #0x24            @ 020C2F94 24708de2

@ ======================================================================
@ sub_020C2F98  [arm]  addr=0x020C2F98 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA43C, sub_020C8144, sub_020C2F98, sub_020C651C, sub_020C6660
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C2F98:
    .arm
    add      r0, r4, #9               @ 020C2F98 090084e2
    lsl      r0, r0, #1               @ 020C2F9C 8000a0e1
    bl       sub_020CA43C             @ 020C2FA0 251d00eb
    mov      r2, r0                   @ 020C2FA4 0020a0e1
    mov      r0, r6                   @ 020C2FA8 0600a0e1
    mov      r1, r8                   @ 020C2FAC 0810a0e1
    bl       sub_020C8144             @ 020C2FB0 631400eb
    add      r1, r4, #1               @ 020C2FB4 011084e2
    lsl      r1, r1, #0x10            @ 020C2FB8 0118a0e1
    str      r0, [r7, r4, lsl #2]     @ 020C2FBC 040187e7
    asr      r4, r1, #0x10            @ 020C2FC0 4148a0e1
    cmp      r4, #4                   @ 020C2FC4 040054e3
    blt      sub_020C2F98             @ 020C2FC8 f2ffffba
    add      r0, r5, #0xe             @ 020C2FCC 0e0085e2
    str      r0, [sp, #0x24]          @ 020C2FD0 24008de5
    mov      r0, #0x10000             @ 020C2FD4 0108a0e3
    str      r0, [sp]                 @ 020C2FD8 00008de5
    mov      r4, #0                   @ 020C2FDC 0040a0e3
    str      r4, [sp, #4]             @ 020C2FE0 04408de5
    ldr      r0, [r6, #0x8c]          @ 020C2FE4 8c0096e5
    add      r3, sp, #0x28            @ 020C2FE8 28308de2
    ldr      r1, [r0, #0x90]          @ 020C2FEC 901090e5
    mov      r0, r6                   @ 020C2FF0 0600a0e1
    str      r1, [sp, #8]             @ 020C2FF4 08108de5
    ldr      r2, [sp, #0x24]          @ 020C2FF8 24209de5
    mov      r1, #3                   @ 020C2FFC 0310a0e3
    bl       sub_020C651C             @ 020C3000 450d00eb
    ldr      r2, [r6, #0x8c]          @ 020C3004 8c2096e5
    mov      r0, r4                   @ 020C3008 0400a0e1
    ldr      r1, [r2, #0x1d4]         @ 020C300C d41192e5
    orr      r1, r1, #1               @ 020C3010 011081e3
    str      r1, [r2, #0x1d4]         @ 020C3014 d41182e5
    ldr      r1, [r6, #0x8c]          @ 020C3018 8c1096e5
    ldr      r1, [r1, #0x90]          @ 020C301C 901091e5
    bl       sub_020C6660             @ 020C3020 8e0d00eb
    add      sp, sp, #0x34            @ 020C3024 34d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020C3028 f881bde8

@ ======================================================================
@ sub_020C302C  [arm]  addr=0x020C302C size=0x238  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA4AC, sub_020B8C20, sub_0209AB68, sub_020C6660, sub_020C8314, sub_0208AEC0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C302C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C302C f04f2de9
    sub      sp, sp, #0x1c            @ 020C3030 1cd04de2
    mov      sl, r0                   @ 020C3034 00a0a0e1
    ldr      r1, [sl, #0x8c]          @ 020C3038 8c109ae5
    mov      r4, #1                   @ 020C303C 0140a0e3
    ldr      r0, [r1, #0x1d4]         @ 020C3040 d40191e5
    mov      r5, #0                   @ 020C3044 0050a0e3
    tst      r0, #0x10000000          @ 020C3048 010210e3
    addne    sp, sp, #0x1c            @ 020C304C 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3050 f08fbd18
    add      r0, r1, #0x100           @ 020C3054 010c81e2
    ldrsh    r7, [r0, #0xe8]          @ 020C3058 f87ed0e1
    ldrsh    r8, [r0, #0xea]          @ 020C305C fa8ed0e1
    bl       thunk_0207A3C0           @ 020C3060 d6dcfeeb
    mov      r6, r0                   @ 020C3064 0060a0e1
    bl       thunk_0207A3F0           @ 020C3068 e0dcfeeb
    mov      sb, r0                   @ 020C306C 0090a0e1
    mov      r0, r5                   @ 020C3070 0500a0e1
    bl       thunk_020CA4AC           @ 020C3074 0c1d00eb
    mov      fp, #0xa                 @ 020C3078 0ab0a0e3
    mov      r1, r0                   @ 020C307C 0010a0e1
    mov      r0, r5                   @ 020C3080 0500a0e1
    mov      r2, fp                   @ 020C3084 0b20a0e1
    bl       sub_020B8C20             @ 020C3088 e4d6ffeb
    mov      r0, r5                   @ 020C308C 0500a0e1
    bl       thunk_020CA4AC           @ 020C3090 051d00eb
    mov      r1, r0                   @ 020C3094 0010a0e1
    mov      r2, fp                   @ 020C3098 0b20a0e1
    mov      r0, r4                   @ 020C309C 0400a0e1
    bl       sub_020B8C20             @ 020C30A0 ded6ffeb
    ldr      r2, [sl, #0x8c]          @ 020C30A4 8c209ae5
    ldr      r1, [r2, #0x1d4]         @ 020C30A8 d41192e5
    tst      r1, #1                   @ 020C30AC 010011e3
    beq      loc_020C31A8             @ 020C30B0 3c00000a
    bl       sub_0209AB68             @ 020C30B4 ab5effeb
    cmp      r0, #1                   @ 020C30B8 010050e3
    addne    sp, sp, #0x1c            @ 020C30BC 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C30C0 f08fbd18
    ldr      r2, [sl, #0x8c]          @ 020C30C4 8c209ae5
    mov      r0, r4                   @ 020C30C8 0400a0e1
    ldr      r1, [r2, #0x1d4]         @ 020C30CC d41192e5
    bic      r1, r1, #1               @ 020C30D0 0110c1e3
    str      r1, [r2, #0x1d4]         @ 020C30D4 d41182e5
    ldr      r1, [sl, #0x8c]          @ 020C30D8 8c109ae5
    ldr      r1, [r1, #0x90]          @ 020C30DC 901091e5
    bl       sub_020C6660             @ 020C30E0 5e0d00eb
    ldr      r1, [sl, #0x8c]          @ 020C30E4 8c109ae5
    ldr      r0, [r1, #0x1d0]         @ 020C30E8 d00191e5
    cmp      r0, #0                   @ 020C30EC 000050e3
    bne      loc_020C310C             @ 020C30F0 0500001a
    bl       sub_020C8314             @ 020C30F4 861400eb
    ldr      r0, [sl, #0x8c]          @ 020C30F8 8c009ae5
    mov      r1, #5                   @ 020C30FC 0510a0e3
    str      r1, [r0, #0x1d8]         @ 020C3100 d81180e5
    add      sp, sp, #0x1c            @ 020C3104 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3108 f08fbde8
loc_020C310C:
    cmp      r0, #1                   @ 020C310C 010050e3
    addne    sp, sp, #0x1c            @ 020C3110 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3114 f08fbd18
    ldr      r0, [r1, #0x1d4]         @ 020C3118 d40191e5
    rsb      r3, r4, #0x8000          @ 020C311C 023964e2
    orr      r0, r0, #4               @ 020C3120 040080e3
    str      r0, [r1, #0x1d4]         @ 020C3124 d40181e5
    ldr      r0, [sl, #0x8c]          @ 020C3128 8c009ae5
    mov      r4, #0x8000              @ 020C312C 0249a0e3
    add      r1, r0, #0x100           @ 020C3130 011c80e2
    ldrsh    r6, [r1, #0xe8]          @ 020C3134 f86ed1e1
    mov      r0, #0x80                @ 020C3138 8000a0e3
    mov      r2, #0x10                @ 020C313C 1020a0e3
    strh     r6, [r1, #0xec]          @ 020C3140 bc6ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C3144 8c109ae5
    add      r1, r1, #0x100           @ 020C3148 011c81e2
    ldrsh    r6, [r1, #0xea]          @ 020C314C fa6ed1e1
    strh     r6, [r1, #0xee]          @ 020C3150 be6ec1e1
    ldr      r8, [sl, #0x8c]          @ 020C3154 8c809ae5
    stm      sp, {r3, r4, r5}         @ 020C3158 38008de8
    add      r1, r8, #0x100           @ 020C315C 011c88e2
    ldrsh    r6, [r1, #0xea]          @ 020C3160 fa6ed1e1
    ldrsh    r7, [r1, #0xe8]          @ 020C3164 f87ed1e1
    ldr      r4, [sl, #0x2c]          @ 020C3168 2c409ae5
    add      r1, r6, r6, lsl #2       @ 020C316C 061186e0
    add      r1, r7, r1               @ 020C3170 011087e0
    add      r1, r8, r1, lsl #1       @ 020C3174 811088e0
    add      r1, r1, #0x200           @ 020C3178 021c81e2
    ldrsh    r1, [r1]                 @ 020C317C f010d1e1
    add      r1, r1, r4               @ 020C3180 041081e0
    lsl      r1, r1, #4               @ 020C3184 0112a0e1
    bl       sub_0208AEC0             @ 020C3188 4c1fffeb
    ldr      r2, [sl, #0x8c]          @ 020C318C 8c209ae5
    mov      r1, r5                   @ 020C3190 0510a0e1
    str      r0, [r2, #0x184]         @ 020C3194 840182e5
    mov      r0, sl                   @ 020C3198 0a00a0e1
    bl       sub_020C3B4C             @ 020C319C 6a0200eb
    add      sp, sp, #0x1c            @ 020C31A0 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C31A4 f08fbde8
loc_020C31A8:
    add      r1, r2, #0x100           @ 020C31A8 011c82e2
    ldrsh    r3, [r1, #0xea]          @ 020C31AC fa3ed1e1
    mov      r1, #4                   @ 020C31B0 0410a0e3
    mov      r4, r5                   @ 020C31B4 0540a0e1
    cmp      r3, #1                   @ 020C31B8 010053e3
    moveq    r1, #2                   @ 020C31BC 0210a003
    tst      sb, #0x10                @ 020C31C0 100019e3
    beq      loc_020C31F0             @ 020C31C4 0900000a
    add      r2, r2, #0x100           @ 020C31C8 012c82e2
    ldrsh    r3, [r2, #0xe8]          @ 020C31CC f83ed2e1
    add      r3, r3, #1               @ 020C31D0 013083e2
    strh     r3, [r2, #0xe8]          @ 020C31D4 b83ec2e1
    ldr      r2, [sl, #0x8c]          @ 020C31D8 8c209ae5
    add      r2, r2, #0x100           @ 020C31DC 012c82e2
    ldrsh    r3, [r2, #0xe8]          @ 020C31E0 f83ed2e1
    cmp      r3, r1                   @ 020C31E4 010053e1
    strhge   r1, [r2, #0xe8]          @ 020C31E8 b81ec2a1
    b        loc_020C3220             @ 020C31EC 0b0000ea
loc_020C31F0:
    tst      sb, #0x20                @ 020C31F0 200019e3
    mov      r3, #0                   @ 020C31F4 0030a0e3
    beq      loc_020C3220             @ 020C31F8 0800000a
    add      r1, r2, #0x100           @ 020C31FC 011c82e2
    ldrsh    r2, [r1, #0xe8]          @ 020C3200 f82ed1e1
    sub      r2, r2, #1               @ 020C3204 012042e2
    strh     r2, [r1, #0xe8]          @ 020C3208 b82ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C320C 8c109ae5
    add      r1, r1, #0x100           @ 020C3210 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C3214 f82ed1e1
    cmp      r2, #0                   @ 020C3218 000052e3
    strhle   r3, [r1, #0xe8]          @ 020C321C b83ec1d1
loc_020C3220:
    tst      sb, #0x40                @ 020C3220 400019e3
    mov      r2, #1                   @ 020C3224 0120a0e3
    mov      r5, #2                   @ 020C3228 0250a0e3
    beq      loc_020C3290             @ 020C322C 1700000a
    ldr      r1, [sl, #0x8c]          @ 020C3230 8c109ae5
    add      r1, r1, #0x100           @ 020C3234 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C3238 fa3ed1e1
    cmp      r3, #1                   @ 020C323C 010053e3
    bne      sub_020C3264             @ 020C3240 0700001a
    ldrsh    r3, [r1, #0xe8]          @ 020C3244 f83ed1e1
    cmp      r3, #0                   @ 020C3248 000053e3
    strhle   r2, [r1, #0xe8]          @ 020C324C b82ec1d1
    ble      sub_020C3264             @ 020C3250 030000da
    cmp      r3, #2                   @ 020C3254 020053e3
    movge    r2, #3                   @ 020C3258 0320a0a3
    strhge   r2, [r1, #0xe8]          @ 020C325C b82ec1a1
    strhlt   r5, [r1, #0xe8]          @ 020C3260 b85ec1b1

@ ======================================================================
@ sub_020C3264  [arm]  addr=0x020C3264 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C32CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3264:
    .arm
    ldr      r1, [sl, #0x8c]          @ 020C3264 8c109ae5
    add      r1, r1, #0x100           @ 020C3268 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C326C fa2ed1e1
    sub      r2, r2, #1               @ 020C3270 012042e2
    strh     r2, [r1, #0xea]          @ 020C3274 ba2ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C3278 8c109ae5
    add      r1, r1, #0x100           @ 020C327C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C3280 fa2ed1e1
    cmp      r2, #0                   @ 020C3284 000052e3
    strhle   r4, [r1, #0xea]          @ 020C3288 ba4ec1d1
    b        loc_020C32F4             @ 020C328C 180000ea
loc_020C3290:
    tst      sb, #0x80                @ 020C3290 800019e3
    beq      loc_020C32F4             @ 020C3294 1600000a
    ldr      r1, [sl, #0x8c]          @ 020C3298 8c109ae5
    add      r1, r1, #0x100           @ 020C329C 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C32A0 fa3ed1e1
    cmp      r3, #0                   @ 020C32A4 000053e3
    bne      sub_020C32CC             @ 020C32A8 0700001a
    ldrsh    sb, [r1, #0xe8]          @ 020C32AC f89ed1e1
    mov      r3, r2                   @ 020C32B0 0230a0e1
    cmp      sb, #1                   @ 020C32B4 010059e3
    strhle   r4, [r1, #0xe8]          @ 020C32B8 b84ec1d1
    ble      sub_020C32CC             @ 020C32BC 020000da
    cmp      sb, #3                   @ 020C32C0 030059e3
    strhge   r5, [r1, #0xe8]          @ 020C32C4 b85ec1a1
    strhlt   r3, [r1, #0xe8]          @ 020C32C8 b83ec1b1

@ ======================================================================
@ sub_020C32CC  [arm]  addr=0x020C32CC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3340
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C32CC:
    .arm
    ldr      r1, [sl, #0x8c]          @ 020C32CC 8c109ae5
    add      r1, r1, #0x100           @ 020C32D0 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C32D4 fa3ed1e1
    add      r3, r3, #1               @ 020C32D8 013083e2
    strh     r3, [r1, #0xea]          @ 020C32DC ba3ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C32E0 8c109ae5
    add      r1, r1, #0x100           @ 020C32E4 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C32E8 fa3ed1e1
    cmp      r3, #1                   @ 020C32EC 010053e3
    strhge   r2, [r1, #0xea]          @ 020C32F0 ba2ec1a1
loc_020C32F4:
    cmp      r0, #0                   @ 020C32F4 000050e3
    mov      r1, #1                   @ 020C32F8 0110a0e3
    mov      r2, #0                   @ 020C32FC 0020a0e3
    blt      sub_020C3340             @ 020C3300 0e0000ba
    cmp      r0, #4                   @ 020C3304 040050e3
    bgt      sub_020C3340             @ 020C3308 0c0000ca
    ldr      r3, [sl, #0x8c]          @ 020C330C 8c309ae5
    add      r3, r3, #0x100           @ 020C3310 013c83e2
    strh     r0, [r3, #0xe8]          @ 020C3314 b80ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C3318 8c309ae5
    add      r3, r3, #0x100           @ 020C331C 013c83e2
    strh     r2, [r3, #0xea]          @ 020C3320 ba2ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C3324 8c309ae5
    add      r3, r3, #0x100           @ 020C3328 013c83e2
    ldrsh    sb, [r3, #0xe8]          @ 020C332C f89ed3e1
    cmp      r7, sb                   @ 020C3330 090057e1
    ldrsheq  r3, [r3, #0xea]          @ 020C3334 fa3ed301
    cmpeq    r8, r3                   @ 020C3338 03005801
    moveq    r2, r1                   @ 020C333C 0120a001

@ ======================================================================
@ sub_020C3340  [arm]  addr=0x020C3340 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3388
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3340:
    .arm
    cmp      r0, #5                   @ 020C3340 050050e3
    blt      sub_020C3388             @ 020C3344 0f0000ba
    cmp      r0, #7                   @ 020C3348 070050e3
    bgt      sub_020C3388             @ 020C334C 0d0000ca
    ldr      r3, [sl, #0x8c]          @ 020C3350 8c309ae5
    sub      sb, r0, #5               @ 020C3354 059040e2
    add      r3, r3, #0x100           @ 020C3358 013c83e2
    strh     sb, [r3, #0xe8]          @ 020C335C b89ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C3360 8c309ae5
    add      r3, r3, #0x100           @ 020C3364 013c83e2
    strh     r1, [r3, #0xea]          @ 020C3368 ba1ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C336C 8c309ae5
    add      r3, r3, #0x100           @ 020C3370 013c83e2
    ldrsh    sb, [r3, #0xe8]          @ 020C3374 f89ed3e1
    cmp      r7, sb                   @ 020C3378 090057e1
    ldrsheq  r3, [r3, #0xea]          @ 020C337C fa3ed301
    cmpeq    r8, r3                   @ 020C3380 03005801
    moveq    r2, r1                   @ 020C3384 0120a001

@ ======================================================================
@ sub_020C3388  [arm]  addr=0x020C3388 size=0x1E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C37C4, obj_flags_set, sub_0208AFC0, sub_0208C1D4, sub_020C3B4C, sub_020C2F40, sub_020B8F60, sub_020C8314 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3388:
    .arm
    ldr      r3, [sl, #0x8c]          @ 020C3388 8c309ae5
    ldr      r1, [r3, #0x1d4]         @ 020C338C d41193e5
    tst      r1, #4                   @ 020C3390 040011e3
    beq      loc_020C3414             @ 020C3394 1e00000a
    tst      r6, #1                   @ 020C3398 010016e3
    bne      loc_020C33A8             @ 020C339C 0100001a
    cmp      r2, #1                   @ 020C33A0 010052e3
    bne      loc_020C33B4             @ 020C33A4 0200001a
loc_020C33A8:
    mov      r0, sl                   @ 020C33A8 0a00a0e1
    bl       sub_020C37C4             @ 020C33AC 040100eb
    b        loc_020C348C             @ 020C33B0 350000ea
loc_020C33B4:
    tst      r6, #2                   @ 020C33B4 020016e3
    bne      loc_020C33C4             @ 020C33B8 0100001a
    cmp      r0, #8                   @ 020C33BC 080050e3
    bne      loc_020C348C             @ 020C33C0 3100001a
loc_020C33C4:
    ldr      r0, [r3, #0x1d4]         @ 020C33C4 d40193e5
    mov      r1, #2                   @ 020C33C8 0210a0e3
    bic      r0, r0, #4               @ 020C33CC 0400c0e3
    str      r0, [r3, #0x1d4]         @ 020C33D0 d40183e5
    ldr      r0, [sl, #0x8c]          @ 020C33D4 8c009ae5
    ldr      r0, [r0, #0x94]          @ 020C33D8 940090e5
    bl       obj_flags_set            @ 020C33DC 2807ffeb
    ldr      r0, [sl, #0x8c]          @ 020C33E0 8c009ae5
    ldr      r0, [r0, #0x184]         @ 020C33E4 840190e5
    cmp      r0, #0                   @ 020C33E8 000050e3
    beq      loc_020C33FC             @ 020C33EC 0200000a
    bl       sub_0208AFC0             @ 020C33F0 f21effeb
    ldr      r0, [sl, #0x8c]          @ 020C33F4 8c009ae5
    str      r4, [r0, #0x184]         @ 020C33F8 844180e5
loc_020C33FC:
    mov      r0, r5                   @ 020C33FC 0500a0e1
    bl       sub_0208C1D4             @ 020C3400 7323ffeb
    mov      r0, sl                   @ 020C3404 0a00a0e1
    sub      r1, r5, #3               @ 020C3408 031045e2
    bl       sub_020C3B4C             @ 020C340C ce0100eb
    b        loc_020C348C             @ 020C3410 1d0000ea
loc_020C3414:
    tst      r6, #1                   @ 020C3414 010016e3
    bne      loc_020C3424             @ 020C3418 0100001a
    cmp      r2, #1                   @ 020C341C 010052e3
    bne      loc_020C3464             @ 020C3420 0f00001a
loc_020C3424:
    add      r0, r3, #0x100           @ 020C3424 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C3428 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C342C f82ed0e1
    add      r0, r1, r1, lsl #2       @ 020C3430 010181e0
    add      r0, r2, r0               @ 020C3434 000082e0
    add      r0, r3, r0, lsl #1       @ 020C3438 800083e0
    add      r0, r0, #0x100           @ 020C343C 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C3440 f00fd0e1
    cmn      r0, #1                   @ 020C3444 010070e3
    beq      loc_020C3458             @ 020C3448 0200000a
    mov      r0, sl                   @ 020C344C 0a00a0e1
    bl       sub_020C2F40             @ 020C3450 bafeffeb
    b        loc_020C348C             @ 020C3454 0c0000ea
loc_020C3458:
    mov      r0, #3                   @ 020C3458 0300a0e3
    bl       sub_020B8F60             @ 020C345C bfd6ffeb
    b        loc_020C348C             @ 020C3460 090000ea
loc_020C3464:
    tst      r6, #2                   @ 020C3464 020016e3
    bne      loc_020C3474             @ 020C3468 0100001a
    cmp      r0, #8                   @ 020C346C 080050e3
    bne      loc_020C348C             @ 020C3470 0500001a
loc_020C3474:
    bl       sub_020C8314             @ 020C3474 a61300eb
    ldr      r1, [sl, #0x8c]          @ 020C3478 8c109ae5
    mov      r2, #0x15                @ 020C347C 1520a0e3
    mov      r0, #2                   @ 020C3480 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020C3484 d82181e5
    bl       sub_0208C1D4             @ 020C3488 5123ffeb
loc_020C348C:
    ldr      r1, [sl, #0x8c]          @ 020C348C 8c109ae5
    add      r0, r1, #0x100           @ 020C3490 010c81e2
    ldrsh    r5, [r0, #0xe8]          @ 020C3494 f85ed0e1
    cmp      r7, r5                   @ 020C3498 050057e1
    ldrsheq  r0, [r0, #0xea]          @ 020C349C fa0ed001
    cmpeq    r8, r0                   @ 020C34A0 00005801
    addeq    sp, sp, #0x1c            @ 020C34A4 1cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C34A8 f08fbd08
    add      r3, r1, #0x100           @ 020C34AC 013c81e2
    ldrsh    r2, [r3, #0xea]          @ 020C34B0 fa2ed3e1
    ldrsh    r0, [r3, #0xee]          @ 020C34B4 fe0ed3e1
    ldr      r6, [sl, #0x1c]          @ 020C34B8 1c609ae5
    add      r2, r2, r2, lsl #2       @ 020C34BC 022182e0
    add      r2, r5, r2               @ 020C34C0 022085e0
    lsl      r2, r2, #0x10            @ 020C34C4 0228a0e1
    asr      r5, r2, #0x10            @ 020C34C8 4258a0e1
    add      r1, r1, r5, lsl #1       @ 020C34CC 851081e0
    add      r1, r1, #0x100           @ 020C34D0 011c81e2
    ldrsh    sb, [r1, #0xf0]          @ 020C34D4 f09fd1e1
    rsb      r1, r6, #1               @ 020C34D8 011066e2
    lsl      r1, r1, #0x10            @ 020C34DC 0118a0e1
    ldrsh    r3, [r3, #0xec]          @ 020C34E0 fc3ed3e1
    ldr      r2, [sl, #0x44]          @ 020C34E4 44209ae5
    add      r0, r0, r0, lsl #2       @ 020C34E8 000180e0
    add      r0, r3, r0               @ 020C34EC 000083e0
    lsl      r6, r0, #0x10            @ 020C34F0 0068a0e1
    add      r0, sp, #0xc             @ 020C34F4 0c008de2
    str      r4, [sp, #0xc]           @ 020C34F8 0c408de5
    strh     sb, [sp, #0x14]          @ 020C34FC b491cde1
    strh     sb, [r2]                 @ 020C3500 b090c2e1
    asr      fp, r1, #0x10            @ 020C3504 41b8a0e1
    sub      sb, sp, #0xc             @ 020C3508 0c904de2
    ldm      r0, {r0, r1, r2, r3}     @ 020C350C 0f0090e8
    stm      sb, {r0, r1, r2, r3}     @ 020C3510 0f0089e8
    mov      r0, fp                   @ 020C3514 0b00a0e1
    asr      r6, r6, #0x10            @ 020C3518 4668a0e1
    ldm      sb, {r1, r2, r3}         @ 020C351C 0e0099e8
    bl       sub_020BBA54             @ 020C3520 4be1ffeb
    add      r0, r8, r8, lsl #2       @ 020C3524 080188e0
    add      r0, r7, r0               @ 020C3528 000087e0
    lsl      r1, r0, #0x10            @ 020C352C 0018a0e1
    mov      r0, sl                   @ 020C3530 0a00a0e1
    mov      r2, r5                   @ 020C3534 0520a0e1
    asr      r1, r1, #0x10            @ 020C3538 4118a0e1
    bl       sub_020C3568             @ 020C353C 090000eb
    mov      r0, sl                   @ 020C3540 0a00a0e1
    bl       sub_020C39C0             @ 020C3544 1d0100eb
    mov      r0, sl                   @ 020C3548 0a00a0e1
    mov      r1, r6                   @ 020C354C 0610a0e1
    mov      r2, r5                   @ 020C3550 0520a0e1
    bl       sub_020C36C0             @ 020C3554 590000eb
    mov      r0, r4                   @ 020C3558 0400a0e1
    bl       sub_0208C1D4             @ 020C355C 1c23ffeb
    add      sp, sp, #0x1c            @ 020C3560 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3564 f08fbde8

@ ======================================================================
@ sub_020C3568  [arm]  addr=0x020C3568 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA470, gfx_draw_clipped, sub_020B802C
@   - Called from 4 known site(s)
@ ======================================================================
sub_020C3568:
    .arm
    push     {r4, r5, lr}             @ 020C3568 30402de9
    sub      sp, sp, #0xc             @ 020C356C 0cd04de2
    mov      r5, r0                   @ 020C3570 0050a0e1
    mov      r4, r2                   @ 020C3574 0240a0e1
    cmn      r1, #1                   @ 020C3578 010071e3
    beq      loc_020C35CC             @ 020C357C 1200000a
    add      r0, r1, #2               @ 020C3580 020081e2
    bl       sub_020CA470             @ 020C3584 b91b00eb
    ldrb     r2, [r0, #0xb]           @ 020C3588 0b20d0e5
    ldrb     r1, [r0, #9]             @ 020C358C 0910d0e5
    ldrb     r3, [r0, #0xc]           @ 020C3590 0c30d0e5
    mov      ip, #0                   @ 020C3594 00c0a0e3
    add      r1, r2, r1               @ 020C3598 011082e0
    lsl      r1, r1, #0x10            @ 020C359C 0118a0e1
    asr      r1, r1, #0x10            @ 020C35A0 4118a0e1
    str      r1, [sp]                 @ 020C35A4 00108de5
    ldrb     r0, [r0, #0xa]           @ 020C35A8 0a00d0e5
    add      r0, r3, r0               @ 020C35AC 000083e0
    lsl      r0, r0, #0x10            @ 020C35B0 0008a0e1
    asr      r0, r0, #0x10            @ 020C35B4 4008a0e1
    stmib    sp, {r0, ip}             @ 020C35B8 01108de9
    ldr      r1, [r5, #0x24]          @ 020C35BC 241095e5
    ldr      r0, [r5, #0x20]          @ 020C35C0 200095e5
    sub      r1, r1, #1               @ 020C35C4 011041e2
    bl       gfx_draw_clipped         @ 020C35C8 c9e7feeb
loc_020C35CC:
    add      r0, r4, #2               @ 020C35CC 020084e2
    bl       sub_020CA470             @ 020C35D0 a61b00eb
    mvn      r1, #0                   @ 020C35D4 0010e0e3
    str      r1, [sp]                 @ 020C35D8 00108de5
    str      r1, [sp, #4]             @ 020C35DC 04108de5
    ldr      r1, [r5, #0x24]          @ 020C35E0 241095e5
    ldr      r4, [r5, #0x20]          @ 020C35E4 204095e5
    ldr      r3, [r5, #0x28]          @ 020C35E8 283095e5
    sub      r2, r1, #1               @ 020C35EC 012041e2
    lsl      r1, r4, #0x10            @ 020C35F0 0418a0e1
    lsl      r2, r2, #0x10            @ 020C35F4 0228a0e1
    lsl      r3, r3, #0x10            @ 020C35F8 0338a0e1
    asr      r1, r1, #0x10            @ 020C35FC 4118a0e1
    asr      r2, r2, #0x10            @ 020C3600 4228a0e1
    asr      r3, r3, #0x10            @ 020C3604 4338a0e1
    bl       sub_020B802C             @ 020C3608 87d2ffeb
    add      sp, sp, #0xc             @ 020C360C 0cd08de2
    pop      {r4, r5, pc}             @ 020C3610 3080bde8

@ ======================================================================
@ sub_020C3614  [arm]  addr=0x020C3614 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3698
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3614:
    .arm
    push     {r3, lr}                 @ 020C3614 08402de9
    ldr      r2, [r0, #0x8c]          @ 020C3618 8c2090e5
    ldr      r1, [r2, #0x1d4]         @ 020C361C d41192e5
    tst      r1, #2                   @ 020C3620 020011e3
    add      r1, r2, #0x200           @ 020C3624 021c82e2
    ldrsh    r2, [r1, #0x14]          @ 020C3628 f421d1e1
    beq      loc_020C3664             @ 020C362C 0c00000a
    add      r2, r2, #1               @ 020C3630 012082e2
    strh     r2, [r1, #0x14]          @ 020C3634 b421c1e1
    ldr      r1, [r0, #0x8c]          @ 020C3638 8c1090e5
    add      r1, r1, #0x200           @ 020C363C 021c81e2
    ldrsh    r2, [r1, #0x14]          @ 020C3640 f421d1e1
    cmp      r2, #0x64                @ 020C3644 640052e3
    blt      sub_020C3698             @ 020C3648 120000ba
    mov      r2, #0x64                @ 020C364C 6420a0e3
    strh     r2, [r1, #0x14]          @ 020C3650 b421c1e1
    ldr      r2, [r0, #0x8c]          @ 020C3654 8c2090e5
    ldr      r1, [r2, #0x1d4]         @ 020C3658 d41192e5
    bic      r1, r1, #2               @ 020C365C 0210c1e3
    b        loc_020C3694             @ 020C3660 0b0000ea
loc_020C3664:
    sub      r2, r2, #1               @ 020C3664 012042e2
    strh     r2, [r1, #0x14]          @ 020C3668 b421c1e1
    ldr      r1, [r0, #0x8c]          @ 020C366C 8c1090e5
    add      r1, r1, #0x200           @ 020C3670 021c81e2
    ldrsh    r2, [r1, #0x14]          @ 020C3674 f421d1e1
    cmp      r2, #0x28                @ 020C3678 280052e3
    bgt      sub_020C3698             @ 020C367C 050000ca
    mov      r2, #0x28                @ 020C3680 2820a0e3
    strh     r2, [r1, #0x14]          @ 020C3684 b421c1e1
    ldr      r2, [r0, #0x8c]          @ 020C3688 8c2090e5
    ldr      r1, [r2, #0x1d4]         @ 020C368C d41192e5
    orr      r1, r1, #2               @ 020C3690 021081e3
loc_020C3694:
    str      r1, [r2, #0x1d4]         @ 020C3694 d41182e5

@ ======================================================================
@ sub_020C3698  [arm]  addr=0x020C3698 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207FEC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3698:
    .arm
    mov      r1, #0x46                @ 020C3698 4610a0e3
    str      r1, [sp]                 @ 020C369C 00108de5
    ldr      r1, [r0, #0x8c]          @ 020C36A0 8c1090e5
    mov      r0, #0                   @ 020C36A4 0000a0e3
    add      r1, r1, #0x200           @ 020C36A8 021c81e2
    ldrsh    r3, [r1, #0x14]          @ 020C36AC f431d1e1
    mov      r1, #2                   @ 020C36B0 0210a0e3
    mov      r2, #0x3c                @ 020C36B4 3c20a0e3
    bl       sub_0207FEC4             @ 020C36B8 01f2feeb
    pop      {r3, pc}                 @ 020C36BC 0880bde8

@ ======================================================================
@ sub_020C36C0  [arm]  addr=0x020C36C0 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C36C0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C36C0 f0472de9
    mov      r8, r0                   @ 020C36C4 0080a0e1
    ldr      r3, [r8, #0x8c]          @ 020C36C8 8c3098e5
    mov      r7, r2                   @ 020C36CC 0270a0e1
    ldr      r0, [r3, #0x1d4]         @ 020C36D0 d40193e5
    tst      r0, #8                   @ 020C36D4 080010e3
    bne      loc_020C36EC             @ 020C36D8 0300001a
    ldr      r0, [r3, #0x94]          @ 020C36DC 940093e5
    mov      r1, #2                   @ 020C36E0 0210a0e3
    bl       obj_flags_set            @ 020C36E4 6606ffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C36E8 f087bde8
loc_020C36EC:
    mov      r5, r1                   @ 020C36EC 0150a0e1
    cmp      r1, r7                   @ 020C36F0 070051e1
    movgt    r5, r7                   @ 020C36F4 0750a0c1
    mov      r4, #0                   @ 020C36F8 0040a0e3
    movgt    r7, r1                   @ 020C36FC 0170a0c1
    mov      sl, #0                   @ 020C3700 00a0a0e3

@ ======================================================================
@ sub_020C3704  [arm]  addr=0x020C3704 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA450, obj_flags_clear, sub_02084F00, sub_020CA428, obj_set_position, sub_020C3704, obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3704:
    .arm
    lsl      r6, sl, #2               @ 020C3704 0a61a0e1
    mov      r0, r6                   @ 020C3708 0600a0e1
    bl       thunk_020CA450           @ 020C370C 4f1b00eb
    mov      sb, r0                   @ 020C3710 0090a0e1
    add      r0, r6, #1               @ 020C3714 010086e2
    bl       thunk_020CA450           @ 020C3718 4c1b00eb
    cmp      sb, r5                   @ 020C371C 050059e1
    cmpeq    r0, r7                   @ 020C3720 07005001
    bne      loc_020C3794             @ 020C3724 1a00001a
    add      r0, r6, #2               @ 020C3728 020086e2
    bl       thunk_020CA450           @ 020C372C 471b00eb
    mov      r5, r0                   @ 020C3730 0050a0e1
    add      r0, r6, #3               @ 020C3734 030086e2
    bl       thunk_020CA450           @ 020C3738 441b00eb
    ldr      r1, [r8, #0x8c]          @ 020C373C 8c1098e5
    mov      r4, r0                   @ 020C3740 0040a0e1
    ldr      r0, [r1, #0x94]          @ 020C3744 940091e5
    mov      r1, #2                   @ 020C3748 0210a0e3
    bl       obj_flags_clear          @ 020C374C 5606ffeb
    ldr      r0, [r8, #0x8c]          @ 020C3750 8c0098e5
    mov      r1, r5                   @ 020C3754 0510a0e1
    ldr      r0, [r0, #0x94]          @ 020C3758 940090e5
    bl       sub_02084F00             @ 020C375C e705ffeb
    lsl      r5, r4, #1               @ 020C3760 8450a0e1
    mov      r0, r5                   @ 020C3764 0500a0e1
    bl       sub_020CA428             @ 020C3768 2e1b00eb
    mov      r4, r0                   @ 020C376C 0040a0e1
    add      r0, r5, #1               @ 020C3770 010085e2
    bl       sub_020CA428             @ 020C3774 2b1b00eb
    mov      r1, r4                   @ 020C3778 0410a0e1
    mov      r2, r0                   @ 020C377C 0020a0e1
    ldr      r0, [r8, #0x8c]          @ 020C3780 8c0098e5
    ldr      r0, [r0, #0x94]          @ 020C3784 940090e5
    bl       obj_set_position         @ 020C3788 b505ffeb
    mov      r4, #1                   @ 020C378C 0140a0e3
    b        loc_020C37A8             @ 020C3790 040000ea
loc_020C3794:
    add      r0, sl, #1               @ 020C3794 01008ae2
    lsl      r0, r0, #0x10            @ 020C3798 0008a0e1
    asr      sl, r0, #0x10            @ 020C379C 40a8a0e1
    cmp      sl, #0x19                @ 020C37A0 19005ae3
    blt      sub_020C3704             @ 020C37A4 d6ffffba
loc_020C37A8:
    cmp      r4, #0                   @ 020C37A8 000054e3
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C37AC f087bd18
    ldr      r0, [r8, #0x8c]          @ 020C37B0 8c0098e5
    mov      r1, #2                   @ 020C37B4 0210a0e3
    ldr      r0, [r0, #0x94]          @ 020C37B8 940090e5
    bl       obj_flags_set            @ 020C37BC 3006ffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C37C0 f087bde8

@ ======================================================================
@ sub_020C37C4  [arm]  addr=0x020C37C4 size=0x168  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C392C, obj_flags_set, sub_020C2E1C, sub_020BBA54, sub_0208AFC0, sub_0208C1D4, sub_020C3B4C, obj_flags_clear ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C37C4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020C37C4 78402de9
    sub      sp, sp, #0x14            @ 020C37C8 14d04de2
    mov      r6, r0                   @ 020C37CC 0060a0e1
    ldr      r3, [r6, #0x8c]          @ 020C37D0 8c3096e5
    add      r2, r3, #0x100           @ 020C37D4 012c83e2
    ldrsh    r1, [r2, #0xee]          @ 020C37D8 fe1ed2e1
    ldrsh    r4, [r2, #0xea]          @ 020C37DC fa4ed2e1
    ldrsh    r5, [r2, #0xec]          @ 020C37E0 fc5ed2e1
    add      r1, r1, r1, lsl #2       @ 020C37E4 011181e0
    ldr      ip, [r3, #0x1d4]         @ 020C37E8 d4c193e5
    add      r1, r5, r1               @ 020C37EC 011085e0
    lsl      r1, r1, #0x10            @ 020C37F0 0118a0e1
    ldrsh    r5, [r2, #0xe8]          @ 020C37F4 f85ed2e1
    add      r2, r4, r4, lsl #2       @ 020C37F8 042184e0
    tst      ip, #8                   @ 020C37FC 08001ce3
    add      r2, r5, r2               @ 020C3800 022085e0
    lsl      r2, r2, #0x10            @ 020C3804 0228a0e1
    asr      r4, r1, #0x10            @ 020C3808 4148a0e1
    asr      r5, r2, #0x10            @ 020C380C 4258a0e1
    beq      loc_020C391C             @ 020C3810 4100000a
    bic      ip, ip, #4               @ 020C3814 04c0cce3
    mov      r1, r4                   @ 020C3818 0410a0e1
    mov      r2, r5                   @ 020C381C 0520a0e1
    str      ip, [r3, #0x1d4]         @ 020C3820 d4c183e5
    bl       sub_020C392C             @ 020C3824 400000eb
    ldr      r0, [r6, #0x8c]          @ 020C3828 8c0096e5
    mov      r1, #2                   @ 020C382C 0210a0e3
    add      r2, r0, r5, lsl #1       @ 020C3830 852080e0
    add      r0, r0, r4, lsl #1       @ 020C3834 840080e0
    add      r2, r2, #0x200           @ 020C3838 022c82e2
    add      r0, r0, #0x200           @ 020C383C 020c80e2
    ldrsh    r3, [r2]                 @ 020C3840 f030d2e1
    ldrsh    r0, [r0]                 @ 020C3844 f000d0e1
    strh     r0, [r2]                 @ 020C3848 b000c2e1
    ldr      r0, [r6, #0x8c]          @ 020C384C 8c0096e5
    add      r0, r0, r4, lsl #1       @ 020C3850 840080e0
    add      r0, r0, #0x200           @ 020C3854 020c80e2
    strh     r3, [r0]                 @ 020C3858 b030c0e1
    ldr      r0, [r6, #0x8c]          @ 020C385C 8c0096e5
    ldr      r0, [r0, #0x94]          @ 020C3860 940090e5
    bl       obj_flags_set            @ 020C3864 0606ffeb
    mov      r0, r6                   @ 020C3868 0600a0e1
    bl       sub_020C2E1C             @ 020C386C 6afdffeb
    ldr      r1, [r6, #0x1c]          @ 020C3870 1c1096e5
    ldr      r0, [r6, #0x8c]          @ 020C3874 8c0096e5
    rsb      r2, r1, #1               @ 020C3878 012061e2
    add      r1, r0, r5, lsl #1       @ 020C387C 851080e0
    lsl      r0, r2, #0x10            @ 020C3880 0208a0e1
    asr      ip, r0, #0x10            @ 020C3884 40c8a0e1
    add      r0, r1, #0x100           @ 020C3888 010c81e2
    ldrsh    r1, [r0, #0xf0]          @ 020C388C f01fd0e1
    ldr      r0, [r6, #0x44]          @ 020C3890 440096e5
    mov      r5, #0                   @ 020C3894 0050a0e3
    strh     r1, [r0]                 @ 020C3898 b010c0e1
    str      r5, [sp, #4]             @ 020C389C 04508de5
    sub      r4, sp, #0xc             @ 020C38A0 0c404de2
    add      r0, sp, #4               @ 020C38A4 04008de2
    strh     r1, [sp, #0xc]           @ 020C38A8 bc10cde1
    ldm      r0, {r0, r1, r2, r3}     @ 020C38AC 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020C38B0 0f0084e8
    mov      r0, ip                   @ 020C38B4 0c00a0e1
    ldm      r4, {r1, r2, r3}         @ 020C38B8 0e0094e8
    bl       sub_020BBA54             @ 020C38BC 64e0ffeb
    ldr      r0, [r6, #0x8c]          @ 020C38C0 8c0096e5
    ldr      r0, [r0, #0x184]         @ 020C38C4 840190e5
    cmp      r0, #0                   @ 020C38C8 000050e3
    beq      loc_020C38DC             @ 020C38CC 0200000a
    bl       sub_0208AFC0             @ 020C38D0 ba1dffeb
    ldr      r0, [r6, #0x8c]          @ 020C38D4 8c0096e5
    str      r5, [r0, #0x184]         @ 020C38D8 845180e5
loc_020C38DC:
    mov      r4, #1                   @ 020C38DC 0140a0e3
    mov      r0, r4                   @ 020C38E0 0400a0e1
    bl       sub_0208C1D4             @ 020C38E4 3a22ffeb
    mov      r0, r6                   @ 020C38E8 0600a0e1
    sub      r1, r4, #2               @ 020C38EC 021044e2
    bl       sub_020C3B4C             @ 020C38F0 950000eb
    ldr      r1, [r6, #0x8c]          @ 020C38F4 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020C38F8 d40191e5
    tst      r0, #0x100000            @ 020C38FC 010610e3
    addeq    sp, sp, #0x14            @ 020C3900 14d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020C3904 7880bd08
    ldr      r0, [r1, #0xa8]          @ 020C3908 a80091e5
    mov      r1, #2                   @ 020C390C 0210a0e3
    bl       obj_flags_clear          @ 020C3910 e505ffeb
    add      sp, sp, #0x14            @ 020C3914 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020C3918 7880bde8
loc_020C391C:
    mov      r0, #3                   @ 020C391C 0300a0e3
    bl       sub_020B8F60             @ 020C3920 8ed5ffeb
    add      sp, sp, #0x14            @ 020C3924 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020C3928 7880bde8

@ ======================================================================
@ sub_020C392C  [arm]  addr=0x020C392C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE3D0, sub_020C8368
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C392C:
    .arm
    push     {r4, r5, r6, lr}         @ 020C392C 70402de9
    sub      sp, sp, #0x18            @ 020C3930 18d04de2
    mov      r5, r0                   @ 020C3934 0050a0e1
    mov      r0, r1                   @ 020C3938 0100a0e1
    mov      r1, r2                   @ 020C393C 0210a0e1
    bl       sub_020AE3D0             @ 020C3940 a2aaffeb
    add      r0, sp, #0               @ 020C3944 00008de2
    bl       sub_020C8368             @ 020C3948 861200eb
    mov      r2, #0                   @ 020C394C 0020a0e3
    mvn      r3, #0                   @ 020C3950 0030e0e3

@ ======================================================================
@ sub_020C3954  [arm]  addr=0x020C3954 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3954
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3954:
    .arm
    ldr      r1, [r5, #0x8c]          @ 020C3954 8c1095e5
    add      r0, r2, #1               @ 020C3958 010082e2
    add      r2, r1, r2, lsl #1       @ 020C395C 822081e0
    lsl      r1, r0, #0x10            @ 020C3960 0018a0e1
    add      r0, r2, #0x100           @ 020C3964 010c82e2
    asr      r2, r1, #0x10            @ 020C3968 4128a0e1
    strh     r3, [r0, #0xf0]          @ 020C396C b03fc0e1
    cmp      r2, #8                   @ 020C3970 080052e3
    blt      sub_020C3954             @ 020C3974 f6ffffba
    mov      r6, #0                   @ 020C3978 0060a0e3
    add      r4, sp, #0               @ 020C397C 00408de2

@ ======================================================================
@ sub_020C3980  [arm]  addr=0x020C3980 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE3AC, sub_020C3980
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3980:
    .arm
    ldr      r1, [r4, r6, lsl #2]     @ 020C3980 061194e7
    cmp      r1, #0                   @ 020C3984 000051e3
    beq      loc_020C39A4             @ 020C3988 0500000a
    ldm      r1, {r0, r1}             @ 020C398C 030091e8
    bl       sub_020AE3AC             @ 020C3990 85aaffeb
    ldr      r1, [r5, #0x8c]          @ 020C3994 8c1095e5
    add      r0, r1, r0, lsl #1       @ 020C3998 800081e0
    add      r0, r0, #0x100           @ 020C399C 010c80e2
    strh     r6, [r0, #0xf0]          @ 020C39A0 b06fc0e1
loc_020C39A4:
    add      r0, r6, #1               @ 020C39A4 010086e2
    lsl      r0, r0, #0x10            @ 020C39A8 0008a0e1
    asr      r6, r0, #0x10            @ 020C39AC 4068a0e1
    cmp      r6, #6                   @ 020C39B0 060056e3
    blt      sub_020C3980             @ 020C39B4 f1ffffba
    add      sp, sp, #0x18            @ 020C39B8 18d08de2
    pop      {r4, r5, r6, pc}         @ 020C39BC 7080bde8

@ ======================================================================
@ sub_020C39C0  [arm]  addr=0x020C39C0 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3ABC, sub_020C3A78
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C39C0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C39C0 f8402de9
    mov      r7, r0                   @ 020C39C4 0070a0e1
    ldr      r1, [r7, #0x8c]          @ 020C39C8 8c1097e5
    mov      r5, #0                   @ 020C39CC 0050a0e3
    ldr      r0, [r1, #0x1d4]         @ 020C39D0 d40191e5
    bic      r0, r0, #8               @ 020C39D4 0800c0e3
    str      r0, [r1, #0x1d4]         @ 020C39D8 d40181e5
    ldr      r2, [r7, #0x8c]          @ 020C39DC 8c2097e5
    add      r1, r2, #0x100           @ 020C39E0 011c82e2
    ldrsh    r0, [r1, #0xea]          @ 020C39E4 fa0ed1e1
    ldrsh    r1, [r1, #0xe8]          @ 020C39E8 f81ed1e1
    ldr      r4, [r2, #0x1d4]         @ 020C39EC d44192e5
    add      r3, r0, r0, lsl #2       @ 020C39F0 003180e0
    add      r3, r1, r3               @ 020C39F4 033081e0
    lsl      r3, r3, #0x10            @ 020C39F8 0338a0e1
    tst      r4, #4                   @ 020C39FC 040014e3
    subeq    r5, r5, #1               @ 020C3A00 01504502
    asr      r6, r3, #0x10            @ 020C3A04 4368a0e1
    cmp      r0, #1                   @ 020C3A08 010050e3
    addeq    r3, r2, #0x100           @ 020C3A0C 013c8202
    ldrsheq  r3, [r3, #0xee]          @ 020C3A10 fe3ed301
    cmpeq    r3, #1                   @ 020C3A14 01005303
    add      r3, r2, #0x100           @ 020C3A18 013c82e2
    ldrsh    r4, [r3, #0xec]          @ 020C3A1C fc4ed3e1
    mvneq    r5, #0                   @ 020C3A20 0050e003
    cmp      r1, r4                   @ 020C3A24 040051e1
    ldrsheq  r1, [r3, #0xee]          @ 020C3A28 fe1ed301
    cmpeq    r0, r1                   @ 020C3A2C 01005001
    add      r0, r2, #0x100           @ 020C3A30 010c82e2
    ldrsh    r0, [r0, #0xee]          @ 020C3A34 fe0ed0e1
    mvneq    r5, #0                   @ 020C3A38 0050e003
    cmp      r0, #1                   @ 020C3A3C 010050e3
    bne      sub_020C3A78             @ 020C3A40 0c00001a
    mov      r4, #0                   @ 020C3A44 0040a0e3
    mov      r0, r7                   @ 020C3A48 0700a0e1
    mov      r1, r4                   @ 020C3A4C 0410a0e1
    bl       sub_020C3ABC             @ 020C3A50 190000eb
    cmp      r0, #3                   @ 020C3A54 030050e3
    blt      sub_020C3A78             @ 020C3A58 060000ba
    ldr      r0, [r7, #0x8c]          @ 020C3A5C 8c0097e5
    sub      r1, r4, #1               @ 020C3A60 011044e2
    add      r0, r0, r6, lsl #1       @ 020C3A64 860080e0
    add      r0, r0, #0x100           @ 020C3A68 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C3A6C f00fd0e1
    cmp      r0, r1                   @ 020C3A70 010050e1
    moveq    r5, r1                   @ 020C3A74 0150a001

@ ======================================================================
@ sub_020C3A78  [arm]  addr=0x020C3A78 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3A78:
    .arm
    ldr      r2, [r7, #0x8c]          @ 020C3A78 8c2097e5
    add      r0, r2, #0x100           @ 020C3A7C 010c82e2
    ldrsh    r1, [r0, #0xee]          @ 020C3A80 fe1ed0e1
    cmp      r1, #0                   @ 020C3A84 000051e3
    ldrsheq  r0, [r0, #0xea]          @ 020C3A88 fa0ed001
    cmpeq    r0, #1                   @ 020C3A8C 01005003
    addeq    r0, r2, r6, lsl #1       @ 020C3A90 86008200
    addeq    r0, r0, #0x100           @ 020C3A94 010c8002
    ldrsheq  r1, [r0, #0xf0]          @ 020C3A98 f01fd001
    mvneq    r0, #0                   @ 020C3A9C 0000e003
    cmpeq    r1, r0                   @ 020C3AA0 00005101
    moveq    r5, r0                   @ 020C3AA4 0050a001
    cmp      r5, #0                   @ 020C3AA8 000055e3
    ldreq    r0, [r2, #0x1d4]         @ 020C3AAC d4019205
    orreq    r0, r0, #8               @ 020C3AB0 08008003
    streq    r0, [r2, #0x1d4]         @ 020C3AB4 d4018205
    pop      {r3, r4, r5, r6, r7, pc} @ 020C3AB8 f880bde8

@ ======================================================================
@ sub_020C3ABC  [arm]  addr=0x020C3ABC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C3ABC:
    .arm
    cmp      r1, #0                   @ 020C3ABC 000051e3
    mov      r1, #0                   @ 020C3AC0 0010a0e3
    bne      loc_020C3B08             @ 020C3AC4 0f00001a
    ldr      ip, [r0, #0x8c]          @ 020C3AC8 8cc090e5
    mov      r3, r1                   @ 020C3ACC 0130a0e1
    mvn      r2, #0                   @ 020C3AD0 0020e0e3

@ ======================================================================
@ sub_020C3AD4  [arm]  addr=0x020C3AD4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3AD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3AD4:
    .arm
    add      r0, ip, r3, lsl #1       @ 020C3AD4 83008ce0
    add      r0, r0, #0x100           @ 020C3AD8 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C3ADC f00fd0e1
    cmp      r0, r2                   @ 020C3AE0 020050e1
    addne    r0, r1, #1               @ 020C3AE4 01008112
    lslne    r0, r0, #0x10            @ 020C3AE8 0008a011
    asrne    r1, r0, #0x10            @ 020C3AEC 4018a011
    add      r0, r3, #1               @ 020C3AF0 010083e2
    lsl      r0, r0, #0x10            @ 020C3AF4 0008a0e1
    asr      r3, r0, #0x10            @ 020C3AF8 4038a0e1
    cmp      r3, #5                   @ 020C3AFC 050053e3
    blt      sub_020C3AD4             @ 020C3B00 f3ffffba
    b        loc_020C3B44             @ 020C3B04 0e0000ea
loc_020C3B08:
    ldr      r3, [r0, #0x8c]          @ 020C3B08 8c3090e5
    mov      ip, r1                   @ 020C3B0C 01c0a0e1
    mvn      r2, #0                   @ 020C3B10 0020e0e3

@ ======================================================================
@ sub_020C3B14  [arm]  addr=0x020C3B14 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3B14
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3B14:
    .arm
    add      r0, r3, ip, lsl #1       @ 020C3B14 8c0083e0
    add      r0, r0, #0x100           @ 020C3B18 010c80e2
    ldrsh    r0, [r0, #0xfa]          @ 020C3B1C fa0fd0e1
    cmp      r0, r2                   @ 020C3B20 020050e1
    addne    r0, r1, #1               @ 020C3B24 01008112
    lslne    r0, r0, #0x10            @ 020C3B28 0008a011
    asrne    r1, r0, #0x10            @ 020C3B2C 4018a011
    add      r0, ip, #1               @ 020C3B30 01008ce2
    lsl      r0, r0, #0x10            @ 020C3B34 0008a0e1
    asr      ip, r0, #0x10            @ 020C3B38 40c8a0e1
    cmp      ip, #3                   @ 020C3B3C 03005ce3
    blt      sub_020C3B14             @ 020C3B40 f3ffffba
loc_020C3B44:
    mov      r0, r1                   @ 020C3B44 0100a0e1
    bx       lr                       @ 020C3B48 1eff2fe1

@ ======================================================================
@ sub_020C3B4C  [arm]  addr=0x020C3B4C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020C3B4C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C3B4C f04f2de9
    sub      sp, sp, #0x24            @ 020C3B50 24d04de2
    mvn      r4, #0                   @ 020C3B54 0040e0e3
    mov      sl, r0                   @ 020C3B58 00a0a0e1
    cmp      r1, r4                   @ 020C3B5C 040051e1
    bne      loc_020C3B9C             @ 020C3B60 0d00001a
    mov      r5, #0                   @ 020C3B64 0050a0e3
    mov      r4, #2                   @ 020C3B68 0240a0e3

@ ======================================================================
@ sub_020C3B6C  [arm]  addr=0x020C3B6C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020C3B6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3B6C:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C3B6C 8c009ae5
    mov      r1, r4                   @ 020C3B70 0410a0e1
    add      r0, r0, r5, lsl #2       @ 020C3B74 050180e0
    ldr      r0, [r0, #0x98]          @ 020C3B78 980090e5
    bl       obj_flags_set            @ 020C3B7C 4005ffeb
    add      r0, r5, #1               @ 020C3B80 010085e2
    lsl      r0, r0, #0x10            @ 020C3B84 0008a0e1
    asr      r5, r0, #0x10            @ 020C3B88 4058a0e1
    cmp      r5, #4                   @ 020C3B8C 040055e3
    blt      sub_020C3B6C             @ 020C3B90 f5ffffba
    add      sp, sp, #0x24            @ 020C3B94 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3B98 f08fbde8
loc_020C3B9C:
    ldr      r0, [sl, #0x8c]          @ 020C3B9C 8c009ae5
    add      r0, r0, #0x100           @ 020C3BA0 010c80e2
    ldrsh    r0, [r0, #0xee]          @ 020C3BA4 fe0ed0e1
    cmp      r0, #1                   @ 020C3BA8 010050e3
    bne      loc_020C3BE8             @ 020C3BAC 0d00001a
    mov      r5, #0                   @ 020C3BB0 0050a0e3
    mov      r4, #2                   @ 020C3BB4 0240a0e3

@ ======================================================================
@ sub_020C3BB8  [arm]  addr=0x020C3BB8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020C3BB8, sub_020C8368
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3BB8:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C3BB8 8c009ae5
    mov      r1, r4                   @ 020C3BBC 0410a0e1
    add      r0, r0, r5, lsl #2       @ 020C3BC0 050180e0
    ldr      r0, [r0, #0x98]          @ 020C3BC4 980090e5
    bl       obj_flags_set            @ 020C3BC8 2d05ffeb
    add      r0, r5, #1               @ 020C3BCC 010085e2
    lsl      r0, r0, #0x10            @ 020C3BD0 0008a0e1
    asr      r5, r0, #0x10            @ 020C3BD4 4058a0e1
    cmp      r5, #4                   @ 020C3BD8 040055e3
    blt      sub_020C3BB8             @ 020C3BDC f5ffffba
    add      sp, sp, #0x24            @ 020C3BE0 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3BE4 f08fbde8
loc_020C3BE8:
    add      r0, sp, #0xc             @ 020C3BE8 0c008de2
    bl       sub_020C8368             @ 020C3BEC dd1100eb
    ldr      r3, [sl, #0x8c]          @ 020C3BF0 8c309ae5
    add      r0, r3, #0x100           @ 020C3BF4 010c83e2
    ldrsh    r1, [r0, #0xee]          @ 020C3BF8 fe1ed0e1
    ldrsh    r2, [r0, #0xec]          @ 020C3BFC fc2ed0e1
    add      r0, r1, r1, lsl #2       @ 020C3C00 010181e0
    add      r0, r2, r0               @ 020C3C04 000082e0
    lsl      r0, r0, #0x10            @ 020C3C08 0008a0e1
    asr      r5, r0, #0x10            @ 020C3C0C 4058a0e1
    add      r0, r3, r5, lsl #1       @ 020C3C10 850083e0
    add      r0, r0, #0x100           @ 020C3C14 010c80e2
    ldrsh    r3, [r0, #0xf0]          @ 020C3C18 f03fd0e1
    cmp      r3, r4                   @ 020C3C1C 040053e1
    addeq    sp, sp, #0x24            @ 020C3C20 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3C24 f08fbd08
    mov      r6, #0                   @ 020C3C28 0060a0e3
    add      r1, sp, #4               @ 020C3C2C 04108de2

@ ======================================================================
@ sub_020C3C30  [arm]  addr=0x020C3C30 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3C30, species_get_info, sub_020C8B64, sub_020CA428
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3C30:
    .arm
    add      r0, r6, #1               @ 020C3C30 010086e2
    lsl      r0, r0, #0x10            @ 020C3C34 0008a0e1
    lsl      r2, r6, #1               @ 020C3C38 8620a0e1
    asr      r6, r0, #0x10            @ 020C3C3C 4068a0e1
    strh     r4, [r1, r2]             @ 020C3C40 b24081e1
    cmp      r6, #4                   @ 020C3C44 040056e3
    blt      sub_020C3C30             @ 020C3C48 f8ffffba
    add      r0, sp, #0xc             @ 020C3C4C 0c008de2
    ldr      r0, [r0, r3, lsl #2]     @ 020C3C50 030190e7
    ldrsh    r0, [r0, #0xc]           @ 020C3C54 fc00d0e1
    bl       species_get_info         @ 020C3C58 dea2ffeb
    ldr      r0, [r0]                 @ 020C3C5C 000090e5
    ldrsh    r0, [r0, #0x14]          @ 020C3C60 f401d0e1
    bl       sub_020C8B64             @ 020C3C64 be1300eb
    cmp      r5, #0                   @ 020C3C68 000055e3
    mov      r6, #0                   @ 020C3C6C 0060a0e3
    cmpne    r5, #5                   @ 020C3C70 05005513
    moveq    r6, #1                   @ 020C3C74 0160a003
    strh     r0, [sp, #4]             @ 020C3C78 b400cde1
    strh     r0, [sp, #6]             @ 020C3C7C b600cde1
    cmp      r6, #0                   @ 020C3C80 000056e3
    bne      loc_020C3CCC             @ 020C3C84 1000001a
    sub      r0, r5, #1               @ 020C3C88 010045e2
    ldr      r1, [sl, #0x8c]          @ 020C3C8C 8c109ae5
    lsl      r0, r0, #0x10            @ 020C3C90 0008a0e1
    add      r0, r1, r0, asr #15      @ 020C3C94 c00781e0
    add      r0, r0, #0x100           @ 020C3C98 010c80e2
    ldrsh    r1, [r0, #0xf0]          @ 020C3C9C f01fd0e1
    cmp      r1, r4                   @ 020C3CA0 040051e1
    moveq    r6, #1                   @ 020C3CA4 0160a003
    beq      loc_020C3CCC             @ 020C3CA8 0700000a
    add      r0, sp, #0xc             @ 020C3CAC 0c008de2
    ldr      r0, [r0, r1, lsl #2]     @ 020C3CB0 010190e7
    ldrsh    r0, [r0, #0xc]           @ 020C3CB4 fc00d0e1
    bl       species_get_info         @ 020C3CB8 c6a2ffeb
    ldr      r0, [r0]                 @ 020C3CBC 000090e5
    ldrsh    r0, [r0, #0x14]          @ 020C3CC0 f401d0e1
    bl       sub_020C8B64             @ 020C3CC4 a61300eb
    strh     r0, [sp, #8]             @ 020C3CC8 b800cde1
loc_020C3CCC:
    cmp      r6, #1                   @ 020C3CCC 010056e3
    strheq   r4, [sp, #4]             @ 020C3CD0 b440cd01
    cmp      r5, #4                   @ 020C3CD4 040055e3
    mov      r6, #0                   @ 020C3CD8 0060a0e3
    cmpne    r5, #7                   @ 020C3CDC 07005513
    moveq    r6, #1                   @ 020C3CE0 0160a003
    cmp      r6, #0                   @ 020C3CE4 000056e3
    bne      loc_020C3D30             @ 020C3CE8 1000001a
    add      r0, r5, #1               @ 020C3CEC 010085e2
    ldr      r1, [sl, #0x8c]          @ 020C3CF0 8c109ae5
    lsl      r0, r0, #0x10            @ 020C3CF4 0008a0e1
    add      r0, r1, r0, asr #15      @ 020C3CF8 c00781e0
    add      r0, r0, #0x100           @ 020C3CFC 010c80e2
    ldrsh    r1, [r0, #0xf0]          @ 020C3D00 f01fd0e1
    cmp      r1, r4                   @ 020C3D04 040051e1
    moveq    r6, #1                   @ 020C3D08 0160a003
    beq      loc_020C3D30             @ 020C3D0C 0700000a
    add      r0, sp, #0xc             @ 020C3D10 0c008de2
    ldr      r0, [r0, r1, lsl #2]     @ 020C3D14 010190e7
    ldrsh    r0, [r0, #0xc]           @ 020C3D18 fc00d0e1
    bl       species_get_info         @ 020C3D1C ada2ffeb
    ldr      r0, [r0]                 @ 020C3D20 000090e5
    ldrsh    r0, [r0, #0x14]          @ 020C3D24 f401d0e1
    bl       sub_020C8B64             @ 020C3D28 8d1300eb
    strh     r0, [sp, #0xa]           @ 020C3D2C ba00cde1
loc_020C3D30:
    lsl      r5, r5, #1               @ 020C3D30 8550a0e1
    mov      r0, r5                   @ 020C3D34 0500a0e1
    cmp      r6, #1                   @ 020C3D38 010056e3
    strheq   r4, [sp, #6]             @ 020C3D3C b640cd01
    bl       sub_020CA428             @ 020C3D40 b81900eb
    mov      fp, r0                   @ 020C3D44 00b0a0e1
    add      r0, r5, #1               @ 020C3D48 010085e2
    bl       sub_020CA428             @ 020C3D4C b51900eb
    str      r0, [sp]                 @ 020C3D50 00008de5
    mov      r7, #0                   @ 020C3D54 0070a0e3

@ ======================================================================
@ sub_020C3D58  [arm]  addr=0x020C3D58 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA428, obj_destroy, thunk_020CA418, sub_020B806C, sub_02084F00, obj_flags_clear, obj_set_position, sub_020C3D58
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3D58:
    .arm
    lsl      r1, r7, #1               @ 020C3D58 8710a0e1
    add      r0, sp, #4               @ 020C3D5C 04008de2
    ldrsh    r6, [r0, r1]             @ 020C3D60 f16090e1
    cmp      r6, r4                   @ 020C3D64 040056e1
    beq      loc_020C3E24             @ 020C3D68 2d00000a
    add      r0, r7, #0x1b            @ 020C3D6C 1b0087e2
    lsl      r5, r0, #1               @ 020C3D70 8050a0e1
    mov      r0, r5                   @ 020C3D74 0500a0e1
    bl       sub_020CA428             @ 020C3D78 aa1900eb
    mov      sb, r0                   @ 020C3D7C 0090a0e1
    add      r0, r5, #1               @ 020C3D80 010085e2
    bl       sub_020CA428             @ 020C3D84 a71900eb
    mov      r5, r0                   @ 020C3D88 0050a0e1
    ldr      r0, [sl, #0x8c]          @ 020C3D8C 8c009ae5
    cmp      r7, #0                   @ 020C3D90 000057e3
    add      r0, r0, r7, lsl #2       @ 020C3D94 070180e0
    ldr      r0, [r0, #0x98]          @ 020C3D98 980090e5
    mov      r8, #0                   @ 020C3D9C 0080a0e3
    cmpne    r7, #3                   @ 020C3DA0 03005713
    moveq    r8, #1                   @ 020C3DA4 0180a003
    bl       obj_destroy              @ 020C3DA8 fd03ffeb
    add      r0, r7, #0x25            @ 020C3DAC 250087e2
    bl       thunk_020CA418           @ 020C3DB0 981900eb
    ldr      r1, [sl, #0x20]          @ 020C3DB4 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020C3DB8 2c209ae5
    lsl      r1, r1, #0x10            @ 020C3DBC 0118a0e1
    lsl      r2, r2, #0x10            @ 020C3DC0 0228a0e1
    mov      r3, r6                   @ 020C3DC4 0630a0e1
    asr      r1, r1, #0x10            @ 020C3DC8 4118a0e1
    asr      r2, r2, #0x10            @ 020C3DCC 4228a0e1
    bl       sub_020B806C             @ 020C3DD0 a5d0ffeb
    ldr      r2, [sl, #0x8c]          @ 020C3DD4 8c209ae5
    mov      r1, r8                   @ 020C3DD8 0810a0e1
    add      r2, r2, r7, lsl #2       @ 020C3DDC 072182e0
    str      r0, [r2, #0x98]          @ 020C3DE0 980082e5
    ldr      r0, [sl, #0x8c]          @ 020C3DE4 8c009ae5
    add      r0, r0, r7, lsl #2       @ 020C3DE8 070180e0
    ldr      r0, [r0, #0x98]          @ 020C3DEC 980090e5
    bl       sub_02084F00             @ 020C3DF0 4204ffeb
    ldr      r0, [sl, #0x8c]          @ 020C3DF4 8c009ae5
    mov      r1, #2                   @ 020C3DF8 0210a0e3
    add      r0, r0, r7, lsl #2       @ 020C3DFC 070180e0
    ldr      r0, [r0, #0x98]          @ 020C3E00 980090e5
    bl       obj_flags_clear          @ 020C3E04 a804ffeb
    ldr      r0, [sp]                 @ 020C3E08 00009de5
    add      r1, fp, sb               @ 020C3E0C 09108be0
    add      r2, r0, r5               @ 020C3E10 052080e0
    ldr      r0, [sl, #0x8c]          @ 020C3E14 8c009ae5
    add      r0, r0, r7, lsl #2       @ 020C3E18 070180e0
    ldr      r0, [r0, #0x98]          @ 020C3E1C 980090e5
    bl       obj_set_position         @ 020C3E20 0f04ffeb
loc_020C3E24:
    add      r0, r7, #1               @ 020C3E24 010087e2
    lsl      r0, r0, #0x10            @ 020C3E28 0008a0e1
    asr      r7, r0, #0x10            @ 020C3E2C 4078a0e1
    cmp      r7, #4                   @ 020C3E30 040057e3
    blt      sub_020C3D58             @ 020C3E34 c7ffffba
    add      sp, sp, #0x24            @ 020C3E38 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C3E3C f08fbde8

@ ======================================================================
@ sub_020C3E40  [arm]  addr=0x020C3E40 size=0x12C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA4AC, sub_020B8C20, sub_020C3F6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3E40:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020C3E40 f8472de9
    sub      sp, sp, #0x14            @ 020C3E44 14d04de2
    mov      r8, r0                   @ 020C3E48 0080a0e1
    bl       thunk_0207A3C0           @ 020C3E4C 5bd9feeb
    mov      r4, r0                   @ 020C3E50 0040a0e1
    bl       thunk_0207A3F0           @ 020C3E54 65d9feeb
    ldr      r1, [r8, #0x8c]          @ 020C3E58 8c1098e5
    mov      sb, #0                   @ 020C3E5C 0090a0e3
    add      r1, r1, #0x100           @ 020C3E60 011c81e2
    mov      r7, r0                   @ 020C3E64 0070a0e1
    mov      r0, sb                   @ 020C3E68 0900a0e1
    ldrsh    r5, [r1, #0xe8]          @ 020C3E6C f85ed1e1
    ldrsh    r6, [r1, #0xea]          @ 020C3E70 fa6ed1e1
    bl       thunk_020CA4AC           @ 020C3E74 8c1900eb
    mov      r1, r0                   @ 020C3E78 0010a0e1
    mov      r0, sb                   @ 020C3E7C 0900a0e1
    mov      sl, #0xa                 @ 020C3E80 0aa0a0e3
    mov      r2, sl                   @ 020C3E84 0a20a0e1
    bl       sub_020B8C20             @ 020C3E88 64d3ffeb
    mov      r0, sb                   @ 020C3E8C 0900a0e1
    bl       thunk_020CA4AC           @ 020C3E90 851900eb
    mov      r2, sl                   @ 020C3E94 0a20a0e1
    mov      r1, r0                   @ 020C3E98 0010a0e1
    mov      r0, #1                   @ 020C3E9C 0100a0e3
    bl       sub_020B8C20             @ 020C3EA0 5ed3ffeb
    ldr      r3, [r8, #0x8c]          @ 020C3EA4 8c3098e5
    ldr      r1, [r3, #0x1d4]         @ 020C3EA8 d41193e5
    tst      r1, #0x400               @ 020C3EAC 010b11e3
    bne      loc_020C4138             @ 020C3EB0 a000001a
    add      r1, r3, #0x100           @ 020C3EB4 011c83e2
    ldrsh    r2, [r1, #0xea]          @ 020C3EB8 fa2ed1e1
    mov      r1, #4                   @ 020C3EBC 0410a0e3
    cmp      r2, #1                   @ 020C3EC0 010052e3
    moveq    r1, #2                   @ 020C3EC4 0210a003
    tst      r7, #0x10                @ 020C3EC8 100017e3
    beq      loc_020C3EF8             @ 020C3ECC 0900000a
    add      r2, r3, #0x100           @ 020C3ED0 012c83e2
    ldrsh    r3, [r2, #0xe8]          @ 020C3ED4 f83ed2e1
    add      r3, r3, #1               @ 020C3ED8 013083e2
    strh     r3, [r2, #0xe8]          @ 020C3EDC b83ec2e1
    ldr      r2, [r8, #0x8c]          @ 020C3EE0 8c2098e5
    add      r2, r2, #0x100           @ 020C3EE4 012c82e2
    ldrsh    r3, [r2, #0xe8]          @ 020C3EE8 f83ed2e1
    cmp      r3, r1                   @ 020C3EEC 010053e1
    strhge   r1, [r2, #0xe8]          @ 020C3EF0 b81ec2a1
    b        loc_020C3F28             @ 020C3EF4 0b0000ea
loc_020C3EF8:
    tst      r7, #0x20                @ 020C3EF8 200017e3
    mov      r2, #0                   @ 020C3EFC 0020a0e3
    beq      loc_020C3F28             @ 020C3F00 0800000a
    add      r1, r3, #0x100           @ 020C3F04 011c83e2
    ldrsh    r3, [r1, #0xe8]          @ 020C3F08 f83ed1e1
    sub      r3, r3, #1               @ 020C3F0C 013043e2
    strh     r3, [r1, #0xe8]          @ 020C3F10 b83ec1e1
    ldr      r1, [r8, #0x8c]          @ 020C3F14 8c1098e5
    add      r1, r1, #0x100           @ 020C3F18 011c81e2
    ldrsh    r3, [r1, #0xe8]          @ 020C3F1C f83ed1e1
    cmp      r3, #0                   @ 020C3F20 000053e3
    strhle   r2, [r1, #0xe8]          @ 020C3F24 b82ec1d1
loc_020C3F28:
    tst      r7, #0x40                @ 020C3F28 400017e3
    mov      r1, #1                   @ 020C3F2C 0110a0e3
    beq      loc_020C3F98             @ 020C3F30 1800000a
    ldr      r2, [r8, #0x8c]          @ 020C3F34 8c2098e5
    add      r2, r2, #0x100           @ 020C3F38 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3F3C fa3ed2e1
    cmp      r3, #1                   @ 020C3F40 010053e3
    bne      sub_020C3F6C             @ 020C3F44 0800001a
    ldrsh    r3, [r2, #0xe8]          @ 020C3F48 f83ed2e1
    cmp      r3, #0                   @ 020C3F4C 000053e3
    strhle   r1, [r2, #0xe8]          @ 020C3F50 b81ec2d1
    ble      sub_020C3F6C             @ 020C3F54 040000da
    cmp      r3, #2                   @ 020C3F58 020053e3
    movge    r3, #3                   @ 020C3F5C 0330a0a3
    strhge   r3, [r2, #0xe8]          @ 020C3F60 b83ec2a1
    movlt    r3, #2                   @ 020C3F64 0230a0b3
    strhlt   r3, [r2, #0xe8]          @ 020C3F68 b83ec2b1

@ ======================================================================
@ sub_020C3F6C  [arm]  addr=0x020C3F6C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C3FD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3F6C:
    .arm
    ldr      r2, [r8, #0x8c]          @ 020C3F6C 8c2098e5
    add      r2, r2, #0x100           @ 020C3F70 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3F74 fa3ed2e1
    sub      r3, r3, #1               @ 020C3F78 013043e2
    strh     r3, [r2, #0xea]          @ 020C3F7C ba3ec2e1
    ldr      r2, [r8, #0x8c]          @ 020C3F80 8c2098e5
    add      r2, r2, #0x100           @ 020C3F84 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3F88 fa3ed2e1
    cmp      r3, #0                   @ 020C3F8C 000053e3
    strhle   sb, [r2, #0xea]          @ 020C3F90 ba9ec2d1
    b        loc_020C3FFC             @ 020C3F94 180000ea
loc_020C3F98:
    tst      r7, #0x80                @ 020C3F98 800017e3
    beq      loc_020C3FFC             @ 020C3F9C 1600000a
    ldr      r2, [r8, #0x8c]          @ 020C3FA0 8c2098e5
    add      r2, r2, #0x100           @ 020C3FA4 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3FA8 fa3ed2e1
    cmp      r3, #0                   @ 020C3FAC 000053e3
    bne      sub_020C3FD4             @ 020C3FB0 0700001a
    ldrsh    r3, [r2, #0xe8]          @ 020C3FB4 f83ed2e1
    cmp      r3, #1                   @ 020C3FB8 010053e3
    strhle   sb, [r2, #0xe8]          @ 020C3FBC b89ec2d1
    ble      sub_020C3FD4             @ 020C3FC0 030000da
    cmp      r3, #3                   @ 020C3FC4 030053e3
    movge    r3, #2                   @ 020C3FC8 0230a0a3
    strhge   r3, [r2, #0xe8]          @ 020C3FCC b83ec2a1
    strhlt   r1, [r2, #0xe8]          @ 020C3FD0 b81ec2b1

@ ======================================================================
@ sub_020C3FD4  [arm]  addr=0x020C3FD4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4044
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C3FD4:
    .arm
    ldr      r2, [r8, #0x8c]          @ 020C3FD4 8c2098e5
    add      r2, r2, #0x100           @ 020C3FD8 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3FDC fa3ed2e1
    add      r3, r3, #1               @ 020C3FE0 013083e2
    strh     r3, [r2, #0xea]          @ 020C3FE4 ba3ec2e1
    ldr      r2, [r8, #0x8c]          @ 020C3FE8 8c2098e5
    add      r2, r2, #0x100           @ 020C3FEC 012c82e2
    ldrsh    r3, [r2, #0xea]          @ 020C3FF0 fa3ed2e1
    cmp      r3, #1                   @ 020C3FF4 010053e3
    strhge   r1, [r2, #0xea]          @ 020C3FF8 ba1ec2a1
loc_020C3FFC:
    cmp      r0, #0                   @ 020C3FFC 000050e3
    mov      r2, #0                   @ 020C4000 0020a0e3
    blt      sub_020C4044             @ 020C4004 0e0000ba
    cmp      r0, #4                   @ 020C4008 040050e3
    bgt      sub_020C4044             @ 020C400C 0c0000ca
    ldr      r3, [r8, #0x8c]          @ 020C4010 8c3098e5
    add      r3, r3, #0x100           @ 020C4014 013c83e2
    strh     r0, [r3, #0xe8]          @ 020C4018 b80ec3e1
    ldr      r3, [r8, #0x8c]          @ 020C401C 8c3098e5
    add      r3, r3, #0x100           @ 020C4020 013c83e2
    strh     r2, [r3, #0xea]          @ 020C4024 ba2ec3e1
    ldr      r3, [r8, #0x8c]          @ 020C4028 8c3098e5
    add      r3, r3, #0x100           @ 020C402C 013c83e2
    ldrsh    r7, [r3, #0xe8]          @ 020C4030 f87ed3e1
    cmp      r5, r7                   @ 020C4034 070055e1
    ldrsheq  r3, [r3, #0xea]          @ 020C4038 fa3ed301
    cmpeq    r6, r3                   @ 020C403C 03005601
    moveq    r2, #1                   @ 020C4040 0120a003

@ ======================================================================
@ sub_020C4044  [arm]  addr=0x020C4044 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C408C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4044:
    .arm
    cmp      r0, #5                   @ 020C4044 050050e3
    blt      sub_020C408C             @ 020C4048 0f0000ba
    cmp      r0, #7                   @ 020C404C 070050e3
    bgt      sub_020C408C             @ 020C4050 0d0000ca
    ldr      r3, [r8, #0x8c]          @ 020C4054 8c3098e5
    sub      r7, r0, #5               @ 020C4058 057040e2
    add      r3, r3, #0x100           @ 020C405C 013c83e2
    strh     r7, [r3, #0xe8]          @ 020C4060 b87ec3e1
    ldr      r3, [r8, #0x8c]          @ 020C4064 8c3098e5
    add      r3, r3, #0x100           @ 020C4068 013c83e2
    strh     r1, [r3, #0xea]          @ 020C406C ba1ec3e1
    ldr      r3, [r8, #0x8c]          @ 020C4070 8c3098e5
    add      r3, r3, #0x100           @ 020C4074 013c83e2
    ldrsh    r7, [r3, #0xe8]          @ 020C4078 f87ed3e1
    cmp      r5, r7                   @ 020C407C 070055e1
    ldrsheq  r3, [r3, #0xea]          @ 020C4080 fa3ed301
    cmpeq    r6, r3                   @ 020C4084 03005601
    moveq    r2, r1                   @ 020C4088 0120a001

@ ======================================================================
@ sub_020C408C  [arm]  addr=0x020C408C size=0x168  category=unknown
@   - Contains a loop
@   - Calls: sub_020C8314, sub_0208C1D4, sub_020C446C, inventory_add_item, sub_020B8F60, sub_020C3568, sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C408C:
    .arm
    tst      r4, #2                   @ 020C408C 020014e3
    bne      loc_020C409C             @ 020C4090 0100001a
    cmp      r0, #8                   @ 020C4094 080050e3
    bne      loc_020C40B8             @ 020C4098 0600001a
loc_020C409C:
    bl       sub_020C8314             @ 020C409C 9c1000eb
    ldr      r1, [r8, #0x8c]          @ 020C40A0 8c1098e5
    mov      r2, #0x19                @ 020C40A4 1920a0e3
    mov      r0, #2                   @ 020C40A8 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020C40AC d82181e5
loc_020C40B0:
    bl       sub_0208C1D4             @ 020C40B0 4720ffeb
    b        loc_020C4138             @ 020C40B4 1f0000ea
loc_020C40B8:
    tst      r4, #1                   @ 020C40B8 010014e3
    bne      loc_020C40C8             @ 020C40BC 0100001a
    cmp      r2, #1                   @ 020C40C0 010052e3
    bne      loc_020C4138             @ 020C40C4 1b00001a
loc_020C40C8:
    ldr      r3, [r8, #0x8c]          @ 020C40C8 8c3098e5
    add      r0, r3, #0x100           @ 020C40CC 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C40D0 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C40D4 f82ed0e1
    add      r0, r3, #0x200           @ 020C40D8 020c83e2
    add      r1, r1, r1, lsl #2       @ 020C40DC 011181e0
    add      r1, r2, r1               @ 020C40E0 011082e0
    lsl      r2, r1, #0x10            @ 020C40E4 0128a0e1
    ldrsh    r1, [r0, #0x18]          @ 020C40E8 f811d0e1
    mov      r0, r8                   @ 020C40EC 0800a0e1
    mov      r3, sb                   @ 020C40F0 0930a0e1
    asr      r2, r2, #0x10            @ 020C40F4 4228a0e1
    bl       sub_020C446C             @ 020C40F8 db0000eb
    cmp      r0, #0                   @ 020C40FC 000050e3
    bne      loc_020C4130             @ 020C4100 0a00001a
    ldr      r0, [r8, #0x8c]          @ 020C4104 8c0098e5
    sub      r1, sb, #1               @ 020C4108 011049e2
    add      r0, r0, #0x200           @ 020C410C 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020C4110 f801d0e1
    bl       inventory_add_item       @ 020C4114 c3a4ffeb
    ldr      r2, [r8, #0x8c]          @ 020C4118 8c2098e5
    mov      r0, #1                   @ 020C411C 0100a0e3
    ldr      r1, [r2, #0x1d4]         @ 020C4120 d41192e5
    orr      r1, r1, #0x200           @ 020C4124 021c81e3
    str      r1, [r2, #0x1d4]         @ 020C4128 d41182e5
    b        loc_020C40B0             @ 020C412C dfffffea
loc_020C4130:
    mov      r0, #3                   @ 020C4130 0300a0e3
    bl       sub_020B8F60             @ 020C4134 89d3ffeb
loc_020C4138:
    ldr      r1, [r8, #0x8c]          @ 020C4138 8c1098e5
    add      r0, r1, #0x100           @ 020C413C 010c81e2
    ldrsh    r2, [r0, #0xe8]          @ 020C4140 f82ed0e1
    cmp      r5, r2                   @ 020C4144 020055e1
    ldrsheq  r0, [r0, #0xea]          @ 020C4148 fa0ed001
    cmpeq    r6, r0                   @ 020C414C 00005601
    beq      loc_020C418C             @ 020C4150 0d00000a
    add      r0, r1, #0x100           @ 020C4154 010c81e2
    ldrsh    r0, [r0, #0xea]          @ 020C4158 fa0ed0e1
    add      r1, r6, r6, lsl #2       @ 020C415C 061186e0
    add      r1, r5, r1               @ 020C4160 011085e0
    add      r0, r0, r0, lsl #2       @ 020C4164 000180e0
    add      r0, r2, r0               @ 020C4168 000082e0
    lsl      r1, r1, #0x10            @ 020C416C 0118a0e1
    lsl      r2, r0, #0x10            @ 020C4170 0028a0e1
    mov      r0, r8                   @ 020C4174 0800a0e1
    asr      r1, r1, #0x10            @ 020C4178 4118a0e1
    asr      r2, r2, #0x10            @ 020C417C 4228a0e1
    bl       sub_020C3568             @ 020C4180 f8fcffeb
    mov      r0, #0                   @ 020C4184 0000a0e3
    bl       sub_0208C1D4             @ 020C4188 1120ffeb
loc_020C418C:
    ldr      r1, [r8, #0x8c]          @ 020C418C 8c1098e5
    ldr      r0, [r1, #0x1d4]         @ 020C4190 d40191e5
    tst      r0, #0x200               @ 020C4194 020c10e3
    addeq    sp, sp, #0x14            @ 020C4198 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020C419C f887bd08
    add      r0, r1, #0x200           @ 020C41A0 020c81e2
    ldrsh    r1, [r0, #0x18]          @ 020C41A4 f811d0e1
    mov      r2, #6                   @ 020C41A8 0620a0e3
    add      r0, sp, #4               @ 020C41AC 04008de2
    sub      r4, sp, #0xc             @ 020C41B0 0c404de2
    str      r2, [sp, #4]             @ 020C41B4 04208de5
    strh     r1, [sp, #0xc]           @ 020C41B8 bc10cde1
    ldm      r0, {r0, r1, r2, r3}     @ 020C41BC 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020C41C0 0f0084e8
    ldr      r0, [r8, #0x1c]          @ 020C41C4 1c0098e5
    ldm      r4, {r1, r2, r3}         @ 020C41C8 0e0094e8
    rsb      r0, r0, #1               @ 020C41CC 010060e2
    lsl      r0, r0, #0x10            @ 020C41D0 0008a0e1
    asr      r0, r0, #0x10            @ 020C41D4 4008a0e1
    bl       sub_020BBA54             @ 020C41D8 1ddeffeb
    ldr      r1, [r8, #0x8c]          @ 020C41DC 8c1098e5
    ldr      r0, [r1, #0x1d4]         @ 020C41E0 d40191e5
    bic      r0, r0, #0x200           @ 020C41E4 020cc0e3
    str      r0, [r1, #0x1d4]         @ 020C41E8 d40181e5
    add      sp, sp, #0x14            @ 020C41EC 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020C41F0 f887bde8

@ ======================================================================
@ sub_020C41F4  [arm]  addr=0x020C41F4 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA4AC, sub_020B8C20, sub_020C42F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C41F4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020C41F4 f0432de9
    sub      sp, sp, #0x14            @ 020C41F8 14d04de2
    mov      r5, r0                   @ 020C41FC 0050a0e1
    bl       thunk_0207A3C0           @ 020C4200 6ed8feeb
    mov      sb, r0                   @ 020C4204 0090a0e1
    bl       thunk_0207A3F0           @ 020C4208 78d8feeb
    ldr      r1, [r5, #0x8c]          @ 020C420C 8c1095e5
    mov      r7, #0                   @ 020C4210 0070a0e3
    mov      r8, r0                   @ 020C4214 0080a0e1
    add      r1, r1, #0x100           @ 020C4218 011c81e2
    mov      r0, r7                   @ 020C421C 0700a0e1
    ldrsh    r4, [r1, #0xea]          @ 020C4220 fa4ed1e1
    bl       thunk_020CA4AC           @ 020C4224 a01800eb
    mov      r1, r0                   @ 020C4228 0010a0e1
    mov      r0, r7                   @ 020C422C 0700a0e1
    mov      r6, #0xa                 @ 020C4230 0a60a0e3
    mov      r2, r6                   @ 020C4234 0620a0e1
    bl       sub_020B8C20             @ 020C4238 78d2ffeb
    mov      r0, r7                   @ 020C423C 0700a0e1
    bl       thunk_020CA4AC           @ 020C4240 991800eb
    mov      r2, r6                   @ 020C4244 0620a0e1
    mov      r1, r0                   @ 020C4248 0010a0e1
    mov      r6, #1                   @ 020C424C 0160a0e3
    mov      r0, r6                   @ 020C4250 0600a0e1
    bl       sub_020B8C20             @ 020C4254 71d2ffeb
    ldr      r2, [r5, #0x8c]          @ 020C4258 8c2095e5
    ldr      r1, [r2, #0x1d4]         @ 020C425C d41192e5
    tst      r1, #0x400               @ 020C4260 010b11e3
    bne      loc_020C43DC             @ 020C4264 5c00001a
    tst      r8, #0x40                @ 020C4268 400018e3
    beq      loc_020C4298             @ 020C426C 0900000a
    add      r1, r2, #0x100           @ 020C4270 011c82e2
    ldrsh    r2, [r1, #0xea]          @ 020C4274 fa2ed1e1
    sub      r2, r2, #1               @ 020C4278 012042e2
    strh     r2, [r1, #0xea]          @ 020C427C ba2ec1e1
    ldr      r1, [r5, #0x8c]          @ 020C4280 8c1095e5
    add      r1, r1, #0x100           @ 020C4284 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C4288 fa2ed1e1
    cmp      r2, #0                   @ 020C428C 000052e3
    strhle   r7, [r1, #0xea]          @ 020C4290 ba7ec1d1
    b        loc_020C42C4             @ 020C4294 0a0000ea
loc_020C4298:
    tst      r8, #0x80                @ 020C4298 800018e3
    beq      loc_020C42C4             @ 020C429C 0800000a
    add      r1, r2, #0x100           @ 020C42A0 011c82e2
    ldrsh    r2, [r1, #0xea]          @ 020C42A4 fa2ed1e1
    add      r2, r2, #1               @ 020C42A8 012082e2
    strh     r2, [r1, #0xea]          @ 020C42AC ba2ec1e1
    ldr      r1, [r5, #0x8c]          @ 020C42B0 8c1095e5
    add      r1, r1, #0x100           @ 020C42B4 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C42B8 fa2ed1e1
    cmp      r2, #1                   @ 020C42BC 010052e3
    strhge   r6, [r1, #0xea]          @ 020C42C0 ba6ec1a1
loc_020C42C4:
    cmp      r0, #0                   @ 020C42C4 000050e3
    mov      r1, #0                   @ 020C42C8 0010a0e3
    blt      sub_020C42F8             @ 020C42CC 090000ba
    cmp      r0, #4                   @ 020C42D0 040050e3
    bgt      sub_020C42F8             @ 020C42D4 070000ca
    ldr      r2, [r5, #0x8c]          @ 020C42D8 8c2095e5
    add      r2, r2, #0x100           @ 020C42DC 012c82e2
    strh     r1, [r2, #0xea]          @ 020C42E0 ba1ec2e1
    ldr      r2, [r5, #0x8c]          @ 020C42E4 8c2095e5
    add      r2, r2, #0x100           @ 020C42E8 012c82e2
    ldrsh    r2, [r2, #0xea]          @ 020C42EC fa2ed2e1
    cmp      r4, r2                   @ 020C42F0 020054e1
    moveq    r1, #1                   @ 020C42F4 0110a003

@ ======================================================================
@ sub_020C42F8  [arm]  addr=0x020C42F8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C432C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C42F8:
    .arm
    cmp      r0, #5                   @ 020C42F8 050050e3
    blt      sub_020C432C             @ 020C42FC 0a0000ba
    cmp      r0, #7                   @ 020C4300 070050e3
    bgt      sub_020C432C             @ 020C4304 080000ca
    ldr      r2, [r5, #0x8c]          @ 020C4308 8c2095e5
    mov      r3, #1                   @ 020C430C 0130a0e3
    add      r2, r2, #0x100           @ 020C4310 012c82e2
    strh     r3, [r2, #0xea]          @ 020C4314 ba3ec2e1
    ldr      r2, [r5, #0x8c]          @ 020C4318 8c2095e5
    add      r2, r2, #0x100           @ 020C431C 012c82e2
    ldrsh    r2, [r2, #0xea]          @ 020C4320 fa2ed2e1
    cmp      r4, r2                   @ 020C4324 020054e1
    moveq    r1, r3                   @ 020C4328 0310a001

@ ======================================================================
@ sub_020C432C  [arm]  addr=0x020C432C size=0x140  category=unknown
@   - Contains a loop
@   - Calls: sub_020C8314, sub_0208C1D4, sub_020C446C, inventory_add_item, sub_020B8F60, sub_020C4DA4, sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C432C:
    .arm
    tst      sb, #2                   @ 020C432C 020019e3
    bne      loc_020C433C             @ 020C4330 0100001a
    cmp      r0, #8                   @ 020C4334 080050e3
    bne      loc_020C4358             @ 020C4338 0600001a
loc_020C433C:
    bl       sub_020C8314             @ 020C433C f40f00eb
    ldr      r1, [r5, #0x8c]          @ 020C4340 8c1095e5
    mov      r2, #0x19                @ 020C4344 1920a0e3
    mov      r0, #2                   @ 020C4348 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020C434C d82181e5
loc_020C4350:
    bl       sub_0208C1D4             @ 020C4350 9f1fffeb
    b        loc_020C43DC             @ 020C4354 200000ea
loc_020C4358:
    tst      sb, #1                   @ 020C4358 010019e3
    bne      loc_020C4368             @ 020C435C 0100001a
    cmp      r1, #1                   @ 020C4360 010051e3
    bne      loc_020C43DC             @ 020C4364 1c00001a
loc_020C4368:
    ldr      r3, [r5, #0x8c]          @ 020C4368 8c3095e5
    mov      r6, #1                   @ 020C436C 0160a0e3
    add      r0, r3, #0x100           @ 020C4370 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C4374 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C4378 f82ed0e1
    add      r0, r3, #0x200           @ 020C437C 020c83e2
    add      r1, r1, r1, lsl #2       @ 020C4380 011181e0
    add      r1, r2, r1               @ 020C4384 011082e0
    lsl      r2, r1, #0x10            @ 020C4388 0128a0e1
    ldrsh    r1, [r0, #0x18]          @ 020C438C f811d0e1
    mov      r0, r5                   @ 020C4390 0500a0e1
    mov      r3, r6                   @ 020C4394 0630a0e1
    asr      r2, r2, #0x10            @ 020C4398 4228a0e1
    bl       sub_020C446C             @ 020C439C 320000eb
    cmp      r0, #0                   @ 020C43A0 000050e3
    bne      loc_020C43D4             @ 020C43A4 0a00001a
    ldr      r0, [r5, #0x8c]          @ 020C43A8 8c0095e5
    sub      r1, r6, #2               @ 020C43AC 021046e2
    add      r0, r0, #0x200           @ 020C43B0 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020C43B4 f801d0e1
    bl       inventory_add_item       @ 020C43B8 1aa4ffeb
    ldr      r2, [r5, #0x8c]          @ 020C43BC 8c2095e5
    mov      r0, r6                   @ 020C43C0 0600a0e1
    ldr      r1, [r2, #0x1d4]         @ 020C43C4 d41192e5
    orr      r1, r1, #0x200           @ 020C43C8 021c81e3
    str      r1, [r2, #0x1d4]         @ 020C43CC d41182e5
    b        loc_020C4350             @ 020C43D0 deffffea
loc_020C43D4:
    mov      r0, #3                   @ 020C43D4 0300a0e3
    bl       sub_020B8F60             @ 020C43D8 e0d2ffeb
loc_020C43DC:
    ldr      r0, [r5, #0x8c]          @ 020C43DC 8c0095e5
    add      r0, r0, #0x100           @ 020C43E0 010c80e2
    ldrsh    r2, [r0, #0xea]          @ 020C43E4 fa2ed0e1
    cmp      r4, r2                   @ 020C43E8 020054e1
    beq      loc_020C4404             @ 020C43EC 0400000a
    mov      r0, r5                   @ 020C43F0 0500a0e1
    mov      r1, r4                   @ 020C43F4 0410a0e1
    bl       sub_020C4DA4             @ 020C43F8 690200eb
    mov      r0, #0                   @ 020C43FC 0000a0e3
    bl       sub_0208C1D4             @ 020C4400 731fffeb
loc_020C4404:
    ldr      r1, [r5, #0x8c]          @ 020C4404 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020C4408 d40191e5
    tst      r0, #0x200               @ 020C440C 020c10e3
    addeq    sp, sp, #0x14            @ 020C4410 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 020C4414 f083bd08
    add      r0, r1, #0x200           @ 020C4418 020c81e2
    ldrsh    r1, [r0, #0x18]          @ 020C441C f811d0e1
    mov      r2, #6                   @ 020C4420 0620a0e3
    add      r0, sp, #4               @ 020C4424 04008de2
    sub      r4, sp, #0xc             @ 020C4428 0c404de2
    str      r2, [sp, #4]             @ 020C442C 04208de5
    strh     r1, [sp, #0xc]           @ 020C4430 bc10cde1
    ldm      r0, {r0, r1, r2, r3}     @ 020C4434 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020C4438 0f0084e8
    ldr      r0, [r5, #0x1c]          @ 020C443C 1c0095e5
    ldm      r4, {r1, r2, r3}         @ 020C4440 0e0094e8
    rsb      r0, r0, #1               @ 020C4444 010060e2
    lsl      r0, r0, #0x10            @ 020C4448 0008a0e1
    asr      r0, r0, #0x10            @ 020C444C 4008a0e1
    bl       sub_020BBA54             @ 020C4450 7fddffeb
    ldr      r1, [r5, #0x8c]          @ 020C4454 8c1095e5
    ldr      r0, [r1, #0x1d4]         @ 020C4458 d40191e5
    bic      r0, r0, #0x200           @ 020C445C 020cc0e3
    str      r0, [r1, #0x1d4]         @ 020C4460 d40181e5
    add      sp, sp, #0x14            @ 020C4464 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020C4468 f083bde8

@ ======================================================================
@ sub_020C446C  [arm]  addr=0x020C446C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C446C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C446C f04f2de9
    sub      sp, sp, #0x24            @ 020C4470 24d04de2
    mov      r7, r2                   @ 020C4474 0270a0e1
    add      r5, sp, #0x18            @ 020C4478 18508de2
    add      r4, sp, #0xc             @ 020C447C 0c408de2
    mov      r6, r0                   @ 020C4480 0060a0e1
    str      r1, [sp]                 @ 020C4484 00108de5
    mvn      sl, #0                   @ 020C4488 00a0e0e3
    mov      r2, #0                   @ 020C448C 0020a0e3

@ ======================================================================
@ sub_020C4490  [arm]  addr=0x020C4490 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4490, sub_020C4510, sub_020C3ABC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4490:
    .arm
    add      r0, r2, #1               @ 020C4490 010082e2
    lsl      r0, r0, #0x10            @ 020C4494 0008a0e1
    lsl      r1, r2, #1               @ 020C4498 8210a0e1
    asr      r2, r0, #0x10            @ 020C449C 4028a0e1
    strh     sl, [r5, r1]             @ 020C44A0 b1a085e1
    strh     sl, [r4, r1]             @ 020C44A4 b1a084e1
    cmp      r2, #6                   @ 020C44A8 060052e3
    mov      sb, #0                   @ 020C44AC 0090a0e3
    blt      sub_020C4490             @ 020C44B0 f6ffffba
    cmp      r3, #0                   @ 020C44B4 000053e3
    add      r5, sp, #0x18            @ 020C44B8 18508de2
    add      r4, sp, #0xc             @ 020C44BC 0c408de2
    mvn      r8, #0                   @ 020C44C0 0080e0e3
    bne      loc_020C44EC             @ 020C44C4 0800001a
    ldr      r0, [r6, #0x8c]          @ 020C44C8 8c0096e5
    add      r0, r0, r7, lsl #1       @ 020C44CC 870080e0
    add      r0, r0, #0x100           @ 020C44D0 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C44D4 f00fd0e1
    cmp      r0, r8                   @ 020C44D8 080050e1
    bne      sub_020C4510             @ 020C44DC 0b00001a
    add      sp, sp, #0x24            @ 020C44E0 24d08de2
    mov      r0, sl                   @ 020C44E4 0a00a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C44E8 f08fbde8
loc_020C44EC:
    cmp      r7, #5                   @ 020C44EC 050057e3
    blt      sub_020C4510             @ 020C44F0 060000ba
    mov      r0, r6                   @ 020C44F4 0600a0e1
    mov      r1, #1                   @ 020C44F8 0110a0e3
    bl       sub_020C3ABC             @ 020C44FC 6efdffeb
    cmp      r0, #0                   @ 020C4500 000050e3
    addeq    sp, sp, #0x24            @ 020C4504 24d08d02
    moveq    r0, sl                   @ 020C4508 0a00a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C450C f08fbd08

@ ======================================================================
@ sub_020C4510  [arm]  addr=0x020C4510 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_020AD3BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4510:
    .arm
    ldr      r0, [sp]                 @ 020C4510 00009de5
    bl       sub_020AC8E4             @ 020C4514 f2a0ffeb
    str      r0, [sp, #4]             @ 020C4518 04008de5
    cmp      r0, #0                   @ 020C451C 000050e3
    addeq    sp, sp, #0x24            @ 020C4520 24d08d02
    mvneq    r0, #0                   @ 020C4524 0000e003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4528 f08fbd08
    ldr      r0, [sp]                 @ 020C452C 00009de5
    bl       sub_020AD3BC             @ 020C4530 a1a3ffeb
    lsl      r0, r0, #0x10            @ 020C4534 0008a0e1
    asr      r0, r0, #0x10            @ 020C4538 4008a0e1
    cmp      r0, #0                   @ 020C453C 000050e3
    addle    sp, sp, #0x24            @ 020C4540 24d08dd2
    mvnle    r0, #0                   @ 020C4544 0000e0d3
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4548 f08fbdd8
    ldr      r0, [sp, #4]             @ 020C454C 04009de5
    ldr      r0, [r0, #0xc]           @ 020C4550 0c0090e5
    ldrsb    r0, [r0, #4]             @ 020C4554 d400d0e1
    cmp      r0, #1                   @ 020C4558 010050e3
    cmpne    r0, #2                   @ 020C455C 02005013
    cmpne    r0, #8                   @ 020C4560 08005013
    addne    sp, sp, #0x24            @ 020C4564 24d08d12
    mvnne    r0, #1                   @ 020C4568 0100e013
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C456C f08fbd18
    ldr      r0, [sp, #4]             @ 020C4570 04009de5
    strh     sb, [sp, #8]             @ 020C4574 b890cde1
    strh     sb, [sp, #0xa]           @ 020C4578 ba90cde1
    ldr      r0, [r0, #0xc]           @ 020C457C 0c0090e5
    mov      sb, #0                   @ 020C4580 0090a0e3
    ldrsh    r0, [r0, #6]             @ 020C4584 f600d0e1
    lsl      r1, r0, #0x1f            @ 020C4588 801fa0e1
    lsl      r0, r0, #0x10            @ 020C458C 0008a0e1
    asr      r0, r0, #0x11            @ 020C4590 c008a0e1
    asrs     r1, r1, #0x1f            @ 020C4594 c11fb0e1
    strheq   r0, [sp, #8]             @ 020C4598 b800cd01
    strhne   r0, [sp, #0xa]           @ 020C459C ba00cd11
    ldr      r0, [sp, #4]             @ 020C45A0 04009de5
    ldr      r1, [r0, #0xc]           @ 020C45A4 0c1090e5
    ldrh     r0, [r1, #8]             @ 020C45A8 b800d1e1
    ldrh     r2, [r1, #8]             @ 020C45AC b820d1e1
    lsl      r0, r0, #0x10            @ 020C45B0 0008a0e1
    lsr      r0, r0, #0x1f            @ 020C45B4 a00fa0e1
    lsl      r2, r2, #0x11            @ 020C45B8 8228a0e1
    cmp      r0, #1                   @ 020C45BC 010050e3
    mov      r0, #0                   @ 020C45C0 0000a0e3
    lsr      r2, r2, #0x1f            @ 020C45C4 a22fa0e1
    orreq    r0, r0, #1               @ 020C45C8 01008003
    cmp      r2, #1                   @ 020C45CC 010052e3
    ldrh     r2, [r1, #8]             @ 020C45D0 b820d1e1
    orreq    r0, r0, #2               @ 020C45D4 02008003
    lsl      r2, r2, #0x12            @ 020C45D8 0229a0e1
    lsr      r2, r2, #0x1f            @ 020C45DC a22fa0e1
    cmp      r2, #1                   @ 020C45E0 010052e3
    ldrh     r2, [r1, #8]             @ 020C45E4 b820d1e1
    ldrh     r1, [r1, #8]             @ 020C45E8 b810d1e1
    orreq    r0, r0, #4               @ 020C45EC 04008003
    lsl      r2, r2, #0x13            @ 020C45F0 8229a0e1
    lsl      r1, r1, #0x14            @ 020C45F4 011aa0e1
    lsr      r2, r2, #0x1f            @ 020C45F8 a22fa0e1
    cmp      r2, #1                   @ 020C45FC 010052e3
    lsr      r1, r1, #0x1f            @ 020C4600 a11fa0e1
    orreq    r0, r0, #8               @ 020C4604 08008003
    cmp      r1, #1                   @ 020C4608 010051e3
    sub      r1, r7, #2               @ 020C460C 021047e2
    orreq    r0, r0, #0x10            @ 020C4610 10008003
    cmp      r7, #5                   @ 020C4614 050057e3
    lsl      r1, r1, #0x10            @ 020C4618 0118a0e1
    mov      r2, #1                   @ 020C461C 0120a0e3
    bge      loc_020C4698             @ 020C4620 1c0000aa
    asr      r7, r1, #0x10            @ 020C4624 4178a0e1
    cmp      r0, #0x1f                @ 020C4628 1f0050e3
    moveq    r7, sb                   @ 020C462C 0970a001
    mov      sl, #0                   @ 020C4630 00a0a0e3

@ ======================================================================
@ sub_020C4634  [arm]  addr=0x020C4634 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4634
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4634:
    .arm
    adds     r3, r7, sl               @ 020C4634 0a3097e0
    bmi      loc_020C4680             @ 020C4638 1000004a
    cmp      r3, #5                   @ 020C463C 050053e3
    bge      loc_020C4680             @ 020C4640 0e0000aa
    tst      r0, r2, lsl sl           @ 020C4644 120a10e1
    beq      loc_020C4680             @ 020C4648 0c00000a
    ldr      r1, [r6, #0x8c]          @ 020C464C 8c1096e5
    add      r1, r1, r7, lsl #1       @ 020C4650 871081e0
    add      r1, r1, sl, lsl #1       @ 020C4654 8a1081e0
    add      r1, r1, #0x100           @ 020C4658 011c81e2
    ldrsh    r1, [r1, #0xf0]          @ 020C465C f01fd1e1
    cmp      r1, r8                   @ 020C4660 080051e1
    beq      loc_020C4680             @ 020C4664 0500000a
    add      fp, sb, #1               @ 020C4668 01b089e2
    lsl      fp, fp, #0x10            @ 020C466C 0bb8a0e1
    lsl      sb, sb, #1               @ 020C4670 8990a0e1
    strh     r1, [r5, sb]             @ 020C4674 b91085e1
    strh     r3, [r4, sb]             @ 020C4678 b93084e1
    asr      sb, fp, #0x10            @ 020C467C 4b98a0e1
loc_020C4680:
    add      r1, sl, #1               @ 020C4680 01108ae2
    lsl      r1, r1, #0x10            @ 020C4684 0118a0e1
    asr      sl, r1, #0x10            @ 020C4688 41a8a0e1
    cmp      sl, #5                   @ 020C468C 05005ae3
    blt      sub_020C4634             @ 020C4690 e7ffffba
    b        loc_020C470C             @ 020C4694 1c0000ea
loc_020C4698:
    asr      sl, r1, #0x10            @ 020C4698 41a8a0e1
    cmp      r0, #0x1f                @ 020C469C 1f0050e3
    moveq    sl, #5                   @ 020C46A0 05a0a003
    mov      r7, #0                   @ 020C46A4 0070a0e3

@ ======================================================================
@ sub_020C46A8  [arm]  addr=0x020C46A8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C46F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C46A8:
    .arm
    add      r3, sl, r7               @ 020C46A8 07308ae0
    cmp      r3, #5                   @ 020C46AC 050053e3
    blt      sub_020C46F8             @ 020C46B0 100000ba
    cmp      r3, #8                   @ 020C46B4 080053e3
    bge      sub_020C46F8             @ 020C46B8 0e0000aa
    tst      r0, r2, lsl r7           @ 020C46BC 120710e1
    beq      sub_020C46F8             @ 020C46C0 0c00000a
    ldr      r1, [r6, #0x8c]          @ 020C46C4 8c1096e5
    add      r1, r1, sl, lsl #1       @ 020C46C8 8a1081e0
    add      r1, r1, r7, lsl #1       @ 020C46CC 871081e0
    add      r1, r1, #0x100           @ 020C46D0 011c81e2
    ldrsh    r1, [r1, #0xf0]          @ 020C46D4 f01fd1e1
    cmp      r1, r8                   @ 020C46D8 080051e1
    beq      sub_020C46F8             @ 020C46DC 0500000a
    add      fp, sb, #1               @ 020C46E0 01b089e2
    lsl      fp, fp, #0x10            @ 020C46E4 0bb8a0e1
    lsl      sb, sb, #1               @ 020C46E8 8990a0e1
    strh     r1, [r5, sb]             @ 020C46EC b91085e1
    strh     r3, [r4, sb]             @ 020C46F0 b93084e1
    asr      sb, fp, #0x10            @ 020C46F4 4b98a0e1

@ ======================================================================
@ sub_020C46F8  [arm]  addr=0x020C46F8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C46A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C46F8:
    .arm
    add      r1, r7, #1               @ 020C46F8 011087e2
    lsl      r1, r1, #0x10            @ 020C46FC 0118a0e1
    asr      r7, r1, #0x10            @ 020C4700 4178a0e1
    cmp      r7, #5                   @ 020C4704 050057e3
    blt      sub_020C46A8             @ 020C4708 e6ffffba
loc_020C470C:
    ldr      r0, [r6, #0x8c]          @ 020C470C 8c0096e5
    mov      sb, #0                   @ 020C4710 0090a0e3
    add      r0, r0, #0x200           @ 020C4714 020c80e2
    mov      r4, sb                   @ 020C4718 0940a0e1
    strh     sb, [r0, #0x1e]          @ 020C471C be91c0e1
    mvn      r3, #0                   @ 020C4720 0030e0e3

@ ======================================================================
@ sub_020C4724  [arm]  addr=0x020C4724 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4724
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4724:
    .arm
    ldr      r2, [r6, #0x8c]          @ 020C4724 8c2096e5
    add      r0, r4, #1               @ 020C4728 010084e2
    lsl      r0, r0, #0x10            @ 020C472C 0008a0e1
    lsl      r1, r4, #1               @ 020C4730 8410a0e1
    ldr      r2, [r2, #0x220]         @ 020C4734 202292e5
    asr      r4, r0, #0x10            @ 020C4738 4048a0e1
    strh     r3, [r2, r1]             @ 020C473C b13082e1
    cmp      r4, #0xa                 @ 020C4740 0a0054e3
    mvn      r7, #0                   @ 020C4744 0070e0e3
    blt      sub_020C4724             @ 020C4748 f5ffffba
    ldr      r0, [sp, #4]             @ 020C474C 04009de5
    add      fp, sp, #0x18            @ 020C4750 18b08de2
    ldr      r0, [r0, #0xc]           @ 020C4754 0c0090e5
    ldrsb    r0, [r0, #4]             @ 020C4758 d400d0e1
    cmp      r0, #1                   @ 020C475C 010050e3
    beq      loc_020C476C             @ 020C4760 0100000a
    cmp      r0, #8                   @ 020C4764 080050e3
    bne      loc_020C4898             @ 020C4768 4a00001a
loc_020C476C:
    mov      r5, #0                   @ 020C476C 0050a0e3

@ ======================================================================
@ sub_020C4770  [arm]  addr=0x020C4770 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4A0C, sub_02023CB0, sub_020246D8, sub_02023AA4, sub_020C483C, sub_020248B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4770:
    .arm
    lsl      r0, r5, #1               @ 020C4770 8500a0e1
    ldrsh    r0, [fp, r0]             @ 020C4774 f0009be1
    cmp      r0, r7                   @ 020C4778 070050e1
    beq      loc_020C4884             @ 020C477C 4000000a
    add      r0, r6, r0, lsl #2       @ 020C4780 000186e0
    ldr      sl, [r0, #0x74]          @ 020C4784 74a090e5
    mov      r0, r6                   @ 020C4788 0600a0e1
    mov      r1, sl                   @ 020C478C 0a10a0e1
    mov      r2, #0                   @ 020C4790 0020a0e3
    add      r3, sp, #8               @ 020C4794 08308de2
    ldrsh    r8, [sl, #0x28]          @ 020C4798 f882dae1
    bl       sub_020C4A0C             @ 020C479C 9a0000eb
    cmp      sb, #4                   @ 020C47A0 040059e3
    bge      loc_020C47F8             @ 020C47A4 130000aa
    lsl      r3, r5, #1               @ 020C47A8 8530a0e1
    add      r1, sp, #0xc             @ 020C47AC 0c108de2
    ldrsh    r1, [r1, r3]             @ 020C47B0 f31091e1
    ldr      r3, [r6, #0x8c]          @ 020C47B4 8c3096e5
    lsl      r2, sb, #1               @ 020C47B8 8920a0e1
    ldr      ip, [r3, #0x220]         @ 020C47BC 20c293e5
    lsl      r4, r2, #1               @ 020C47C0 8240a0e1
    add      r3, sb, #1               @ 020C47C4 013089e2
    strh     r1, [ip, r4]             @ 020C47C8 b4108ce1
    lsl      r1, r3, #0x10            @ 020C47CC 0318a0e1
    asr      sb, r1, #0x10            @ 020C47D0 4198a0e1
    ldr      r1, [r6, #0x8c]          @ 020C47D4 8c1096e5
    ldr      r1, [r1, #0x220]         @ 020C47D8 201291e5
    add      r1, r1, r2, lsl #1       @ 020C47DC 821081e0
    strh     r0, [r1, #2]             @ 020C47E0 b200c1e1
    ldr      r0, [r6, #0x8c]          @ 020C47E4 8c0096e5
    add      r0, r0, #0x200           @ 020C47E8 020c80e2
    ldrsh    r1, [r0, #0x1e]          @ 020C47EC fe11d0e1
    orr      r1, r1, #1               @ 020C47F0 011081e3
    strh     r1, [r0, #0x1e]          @ 020C47F4 be11c0e1
loc_020C47F8:
    ldrsh    r4, [sl, #0x28]          @ 020C47F8 f842dae1
    sub      r0, r4, r8               @ 020C47FC 080044e0
    bl       sub_02023CB0             @ 020C4800 2a7dfdeb
    mov      r1, r0                   @ 020C4804 0010a0e1
    ldr      r0, [pc, #0x1f4]         @ 020C4808 f4019fe5
    bl       sub_020246D8             @ 020C480C b17ffdeb
    mov      r8, r0                   @ 020C4810 0080a0e1
    mov      r1, #0                   @ 020C4814 0010a0e3
    bl       sub_02023AA4             @ 020C4818 a17cfdeb
    mov      r1, r8                   @ 020C481C 0810a0e1
    ldr      r0, [pc, #0x1e0]         @ 020C4820 e0019fe5
    bls      sub_020C483C             @ 020C4824 0400009a
    bl       sub_020246D8             @ 020C4828 aa7ffdeb
    mov      r1, r0                   @ 020C482C 0010a0e1
    mov      r0, #0x3f000000          @ 020C4830 3f04a0e3
    bl       sub_020248B8             @ 020C4834 1f80fdeb
    b        loc_020C4848             @ 020C4838 020000ea

@ ======================================================================
@ sub_020C483C  [arm]  addr=0x020C483C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020246D8, sub_02024AE8, sub_02024358, thunk_020B8E50, sub_020B8F10, sub_020C4770
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C483C:
    .arm
    bl       sub_020246D8             @ 020C483C a57ffdeb
    mov      r1, #0x3f000000          @ 020C4840 3f14a0e3
    bl       sub_02024AE8             @ 020C4844 a780fdeb
loc_020C4848:
    lsl      r1, r5, #1               @ 020C4848 8510a0e1
    ldrsh    r8, [fp, r1]             @ 020C484C f1809be1
    bl       sub_02024358             @ 020C4850 c07efdeb
    mov      r1, r4                   @ 020C4854 0410a0e1
    mov      r2, r0                   @ 020C4858 0020a0e1
    ldr      r0, [r6, #0x8c]          @ 020C485C 8c0096e5
    add      r0, r0, r8, lsl #3       @ 020C4860 880180e0
    ldr      r0, [r0, #0xf4]          @ 020C4864 f40090e5
    bl       thunk_020B8E50           @ 020C4868 78d1ffeb
    ldr      r0, [r6, #0x8c]          @ 020C486C 8c0096e5
    ldrsh    r1, [sl, #0x28]          @ 020C4870 f812dae1
    add      r0, r0, r8, lsl #2       @ 020C4874 080180e0
    ldr      r0, [r0, #0x13c]         @ 020C4878 3c0190e5
    ldrsh    r2, [sl, #0x2a]          @ 020C487C fa22dae1
    bl       sub_020B8F10             @ 020C4880 a2d1ffeb
loc_020C4884:
    add      r0, r5, #1               @ 020C4884 010085e2
    lsl      r0, r0, #0x10            @ 020C4888 0008a0e1
    asr      r5, r0, #0x10            @ 020C488C 4058a0e1
    cmp      r5, #6                   @ 020C4890 060055e3
    blt      sub_020C4770             @ 020C4894 b5ffffba
loc_020C4898:
    ldr      r0, [sp, #4]             @ 020C4898 04009de5
    add      fp, sp, #0x18            @ 020C489C 18b08de2
    ldr      r0, [r0, #0xc]           @ 020C48A0 0c0090e5
    mvn      r7, #0                   @ 020C48A4 0070e0e3
    ldrsb    r0, [r0, #4]             @ 020C48A8 d400d0e1
    cmp      r0, #2                   @ 020C48AC 020050e3
    beq      loc_020C48BC             @ 020C48B0 0100000a
    cmp      r0, #8                   @ 020C48B4 080050e3
    bne      loc_020C49E8             @ 020C48B8 4a00001a
loc_020C48BC:
    mov      r4, #0                   @ 020C48BC 0040a0e3

@ ======================================================================
@ sub_020C48C0  [arm]  addr=0x020C48C0 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C4A0C, sub_02023CB0, sub_020246D8, sub_02023AA4, sub_020C498C, sub_020248B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C48C0:
    .arm
    lsl      r0, r4, #1               @ 020C48C0 8400a0e1
    ldrsh    r0, [fp, r0]             @ 020C48C4 f0009be1
    cmp      r0, r7                   @ 020C48C8 070050e1
    beq      loc_020C49D4             @ 020C48CC 4000000a
    add      r0, r6, r0, lsl #2       @ 020C48D0 000186e0
    ldr      r5, [r0, #0x74]          @ 020C48D4 745090e5
    mov      r0, r6                   @ 020C48D8 0600a0e1
    mov      r1, r5                   @ 020C48DC 0510a0e1
    mov      r2, #1                   @ 020C48E0 0120a0e3
    add      r3, sp, #8               @ 020C48E4 08308de2
    ldrsh    r8, [r5, #0x2c]          @ 020C48E8 fc82d5e1
    bl       sub_020C4A0C             @ 020C48EC 460000eb
    cmp      sb, #4                   @ 020C48F0 040059e3
    bge      loc_020C4948             @ 020C48F4 130000aa
    lsl      r3, r4, #1               @ 020C48F8 8430a0e1
    add      r1, sp, #0xc             @ 020C48FC 0c108de2
    ldrsh    r1, [r1, r3]             @ 020C4900 f31091e1
    ldr      r3, [r6, #0x8c]          @ 020C4904 8c3096e5
    lsl      r2, sb, #1               @ 020C4908 8920a0e1
    ldr      ip, [r3, #0x220]         @ 020C490C 20c293e5
    lsl      sl, r2, #1               @ 020C4910 82a0a0e1
    add      r3, sb, #1               @ 020C4914 013089e2
    strh     r1, [ip, sl]             @ 020C4918 ba108ce1
    lsl      r1, r3, #0x10            @ 020C491C 0318a0e1
    asr      sb, r1, #0x10            @ 020C4920 4198a0e1
    ldr      r1, [r6, #0x8c]          @ 020C4924 8c1096e5
    ldr      r1, [r1, #0x220]         @ 020C4928 201291e5
    add      r1, r1, r2, lsl #1       @ 020C492C 821081e0
    strh     r0, [r1, #2]             @ 020C4930 b200c1e1
    ldr      r0, [r6, #0x8c]          @ 020C4934 8c0096e5
    add      r0, r0, #0x200           @ 020C4938 020c80e2
    ldrsh    r1, [r0, #0x1e]          @ 020C493C fe11d0e1
    orr      r1, r1, #2               @ 020C4940 021081e3
    strh     r1, [r0, #0x1e]          @ 020C4944 be11c0e1
loc_020C4948:
    ldrsh    sl, [r5, #0x2c]          @ 020C4948 fca2d5e1
    sub      r0, sl, r8               @ 020C494C 08004ae0
    bl       sub_02023CB0             @ 020C4950 d67cfdeb
    mov      r1, r0                   @ 020C4954 0010a0e1
    ldr      r0, [pc, #0xa4]          @ 020C4958 a4009fe5
    bl       sub_020246D8             @ 020C495C 5d7ffdeb
    mov      r8, r0                   @ 020C4960 0080a0e1
    mov      r1, #0                   @ 020C4964 0010a0e3
    bl       sub_02023AA4             @ 020C4968 4d7cfdeb
    mov      r1, r8                   @ 020C496C 0810a0e1
    ldr      r0, [pc, #0x90]          @ 020C4970 90009fe5
    bls      sub_020C498C             @ 020C4974 0400009a
    bl       sub_020246D8             @ 020C4978 567ffdeb
    mov      r1, r0                   @ 020C497C 0010a0e1
    mov      r0, #0x3f000000          @ 020C4980 3f04a0e3
    bl       sub_020248B8             @ 020C4984 cb7ffdeb
    b        loc_020C4998             @ 020C4988 020000ea

@ ======================================================================
@ sub_020C498C  [arm]  addr=0x020C498C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020246D8, sub_02024AE8, sub_02024358, thunk_020B8E50, sub_020B8F10, sub_020C48C0, sub_020C4AC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C498C:
    .arm
    bl       sub_020246D8             @ 020C498C 517ffdeb
    mov      r1, #0x3f000000          @ 020C4990 3f14a0e3
    bl       sub_02024AE8             @ 020C4994 5380fdeb
loc_020C4998:
    lsl      r1, r4, #1               @ 020C4998 8410a0e1
    ldrsh    r8, [fp, r1]             @ 020C499C f1809be1
    bl       sub_02024358             @ 020C49A0 6c7efdeb
    mov      r1, sl                   @ 020C49A4 0a10a0e1
    mov      r2, r0                   @ 020C49A8 0020a0e1
    ldr      r0, [r6, #0x8c]          @ 020C49AC 8c0096e5
    add      r0, r0, r8, lsl #3       @ 020C49B0 880180e0
    ldr      r0, [r0, #0xf8]          @ 020C49B4 f80090e5
    bl       thunk_020B8E50           @ 020C49B8 24d1ffeb
    ldr      r0, [r6, #0x8c]          @ 020C49BC 8c0096e5
    ldrsh    r1, [r5, #0x2c]          @ 020C49C0 fc12d5e1
    add      r0, r0, r8, lsl #2       @ 020C49C4 080180e0
    ldr      r0, [r0, #0x154]         @ 020C49C8 540190e5
    ldrsh    r2, [r5, #0x2e]          @ 020C49CC fe22d5e1
    bl       sub_020B8F10             @ 020C49D0 4ed1ffeb
loc_020C49D4:
    add      r0, r4, #1               @ 020C49D4 010084e2
    lsl      r0, r0, #0x10            @ 020C49D8 0008a0e1
    asr      r4, r0, #0x10            @ 020C49DC 4048a0e1
    cmp      r4, #6                   @ 020C49E0 060054e3
    blt      sub_020C48C0             @ 020C49E4 b5ffffba
loc_020C49E8:
    ldr      r1, [sp]                 @ 020C49E8 00109de5
    add      r2, sp, #0xc             @ 020C49EC 0c208de2
    mov      r0, r6                   @ 020C49F0 0600a0e1
    bl       sub_020C4AC4             @ 020C49F4 320000eb
    mov      r0, #0                   @ 020C49F8 0000a0e3
    add      sp, sp, #0x24            @ 020C49FC 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4A00 f08fbde8
    .word    0x3C23D70A          @ 020C4A04
    .word    0x45800000          @ 020C4A08

@ ======================================================================
@ sub_020C4A0C  [arm]  addr=0x020C4A0C size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C4A0C:
    .arm
    push     {r4, lr}                 @ 020C4A0C 10402de9
    cmp      r2, #0                   @ 020C4A10 000052e3
    bne      loc_020C4A68             @ 020C4A14 1300001a
    ldrsh    r0, [r3]                 @ 020C4A18 f000d3e1
    ldrsh    lr, [r1, #0x28]          @ 020C4A1C f8e2d1e1
    ldrsh    r4, [r1, #0x2a]          @ 020C4A20 fa42d1e1
    cmp      r0, #0                   @ 020C4A24 000050e3
    bne      loc_020C4A4C             @ 020C4A28 0700001a
    ldrsh    r0, [r3, #2]             @ 020C4A2C f200d3e1
    ldr      r2, [pc, #0x88]          @ 020C4A30 88209fe5
    smulbb   r3, r4, r0               @ 020C4A34 840063e1
    smull    r0, ip, r2, r3           @ 020C4A38 9203cce0
    lsr      r0, r3, #0x1f            @ 020C4A3C a30fa0e1
    add      ip, r0, ip, asr #5       @ 020C4A40 ccc280e0
    lsl      r0, ip, #0x10            @ 020C4A44 0c08a0e1
    asr      r0, r0, #0x10            @ 020C4A48 4008a0e1
loc_020C4A4C:
    add      r2, lr, r0               @ 020C4A4C 00208ee0
    lsl      r2, r2, #0x10            @ 020C4A50 0228a0e1
    asr      lr, r2, #0x10            @ 020C4A54 42e8a0e1
    cmp      r4, r2, asr #16          @ 020C4A58 420854e1
    movlt    lr, r4                   @ 020C4A5C 04e0a0b1
    strh     lr, [r1, #0x28]          @ 020C4A60 b8e2c1e1
    pop      {r4, pc}                 @ 020C4A64 1080bde8
loc_020C4A68:
    cmp      r2, #1                   @ 020C4A68 010052e3
    popne    {r4, pc}                 @ 020C4A6C 1080bd18
    ldrsh    r0, [r3]                 @ 020C4A70 f000d3e1
    ldrsh    r4, [r1, #0x2c]          @ 020C4A74 fc42d1e1
    ldrsh    lr, [r1, #0x2e]          @ 020C4A78 fee2d1e1
    cmp      r0, #0                   @ 020C4A7C 000050e3
    bne      loc_020C4AA4             @ 020C4A80 0700001a
    ldrsh    r0, [r3, #2]             @ 020C4A84 f200d3e1
    ldr      r2, [pc, #0x30]          @ 020C4A88 30209fe5
    smulbb   r3, lr, r0               @ 020C4A8C 8e0063e1
    smull    r0, ip, r2, r3           @ 020C4A90 9203cce0
    lsr      r0, r3, #0x1f            @ 020C4A94 a30fa0e1
    add      ip, r0, ip, asr #5       @ 020C4A98 ccc280e0
    lsl      r0, ip, #0x10            @ 020C4A9C 0c08a0e1
    asr      r0, r0, #0x10            @ 020C4AA0 4008a0e1
loc_020C4AA4:
    add      r2, r4, r0               @ 020C4AA4 002084e0
    lsl      r2, r2, #0x10            @ 020C4AA8 0228a0e1
    asr      r4, r2, #0x10            @ 020C4AAC 4248a0e1
    cmp      lr, r2, asr #16          @ 020C4AB0 42085ee1
    movlt    r4, lr                   @ 020C4AB4 0e40a0b1
    strh     r4, [r1, #0x2c]          @ 020C4AB8 bc42c1e1
    pop      {r4, pc}                 @ 020C4ABC 1080bde8
    .word    0x51EB851F          @ 020C4AC0

@ ======================================================================
@ sub_020C4AC4  [arm]  addr=0x020C4AC4 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4AC4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C4AC4 f84f2de9
    mov      sl, r1                   @ 020C4AC8 01a0a0e1
    str      r0, [sp]                 @ 020C4ACC 00008de5
    mov      r0, sl                   @ 020C4AD0 0a00a0e1
    mov      sb, r2                   @ 020C4AD4 0290a0e1
    bl       sub_020AC8E4             @ 020C4AD8 819fffeb
    mov      r6, r0                   @ 020C4ADC 0060a0e1
    ldr      r0, [r6, #0xc]           @ 020C4AE0 0c0096e5
    ldrsh    r1, [r0, #2]             @ 020C4AE4 f210d0e1
    cmn      r1, #1                   @ 020C4AE8 010071e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4AEC f88fbd08
    ldrh     r1, [r0, #8]             @ 020C4AF0 b810d0e1
    mov      r5, #0                   @ 020C4AF4 0050a0e3
    mov      r8, #0                   @ 020C4AF8 0080a0e3
    lsl      r1, r1, #0x10            @ 020C4AFC 0118a0e1
    lsr      r1, r1, #0x1f            @ 020C4B00 a11fa0e1
    cmp      r1, #1                   @ 020C4B04 010051e3
    ldrh     r1, [r0, #8]             @ 020C4B08 b810d0e1
    orreq    r5, r5, #1               @ 020C4B0C 01508503
    mvn      r4, #0                   @ 020C4B10 0040e0e3
    lsl      r1, r1, #0x11            @ 020C4B14 8118a0e1
    lsr      r1, r1, #0x1f            @ 020C4B18 a11fa0e1
    cmp      r1, #1                   @ 020C4B1C 010051e3
    ldrh     r1, [r0, #8]             @ 020C4B20 b810d0e1
    orreq    r5, r5, #2               @ 020C4B24 02508503
    lsl      r1, r1, #0x12            @ 020C4B28 0119a0e1
    lsr      r1, r1, #0x1f            @ 020C4B2C a11fa0e1
    cmp      r1, #1                   @ 020C4B30 010051e3
    ldrh     r1, [r0, #8]             @ 020C4B34 b810d0e1
    ldrh     r0, [r0, #8]             @ 020C4B38 b800d0e1
    orreq    r5, r5, #4               @ 020C4B3C 04508503
    lsl      r1, r1, #0x13            @ 020C4B40 8119a0e1
    lsr      r1, r1, #0x1f            @ 020C4B44 a11fa0e1
    lsl      r0, r0, #0x14            @ 020C4B48 000aa0e1
    cmp      r1, #1                   @ 020C4B4C 010051e3
    orreq    r5, r5, #8               @ 020C4B50 08508503
    lsr      r0, r0, #0x1f            @ 020C4B54 a00fa0e1
    cmp      r0, #1                   @ 020C4B58 010050e3
    orreq    r5, r5, #0x10            @ 020C4B5C 10508503

@ ======================================================================
@ sub_020C4B60  [arm]  addr=0x020C4B60 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA428, sub_020C4BD4, sub_020C4C1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4B60:
    .arm
    lsl      r0, r8, #1               @ 020C4B60 8800a0e1
    ldrsh    r0, [sb, r0]             @ 020C4B64 f00099e1
    cmp      r0, r4                   @ 020C4B68 040050e1
    beq      loc_020C4C04             @ 020C4B6C 2400000a
    add      r0, r0, #0x13            @ 020C4B70 130080e2
    lsl      r0, r0, #1               @ 020C4B74 8000a0e1
    bl       sub_020CA428             @ 020C4B78 2a1600eb
    lsl      r1, r8, #1               @ 020C4B7C 8810a0e1
    ldrsh    r1, [sb, r1]             @ 020C4B80 f11099e1
    mov      r7, r0                   @ 020C4B84 0070a0e1
    add      r0, r1, #0x13            @ 020C4B88 130081e2
    lsl      r0, r0, #1               @ 020C4B8C 8000a0e1
    add      r0, r0, #1               @ 020C4B90 010080e2
    bl       sub_020CA428             @ 020C4B94 231600eb
    mov      fp, r0                   @ 020C4B98 00b0a0e1
    ldr      r0, [r6, #0xc]           @ 020C4B9C 0c0096e5
    cmp      r5, #0x1f                @ 020C4BA0 1f0055e3
    moveq    r7, #0                   @ 020C4BA4 0070a003
    cmp      r5, #0x1f                @ 020C4BA8 1f0055e3
    ldrsh    r0, [r0, #2]             @ 020C4BAC f200d0e1
    bne      sub_020C4BD4             @ 020C4BB0 0700001a
    lsl      r1, r8, #1               @ 020C4BB4 8810a0e1
    ldrsh    r1, [sb, r1]             @ 020C4BB8 f11099e1
    cmp      r1, #5                   @ 020C4BBC 050051e3
    blt      sub_020C4BD4             @ 020C4BC0 030000ba
    mov      r0, sl                   @ 020C4BC4 0a00a0e1
    bl       sub_020C4C1C             @ 020C4BC8 130000eb
    cmp      r0, r4                   @ 020C4BCC 040050e1
    beq      loc_020C4C04             @ 020C4BD0 0b00000a

@ ======================================================================
@ sub_020C4BD4  [arm]  addr=0x020C4BD4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC828, sub_0208EBE4, sub_020C4B60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4BD4:
    .arm
    bl       sub_020AC828             @ 020C4BD4 139fffeb
    ldr      r0, [r0]                 @ 020C4BD8 000090e5
    mov      r1, r7                   @ 020C4BDC 0710a0e1
    ldrsh    r0, [r0, #0x18]          @ 020C4BE0 f801d0e1
    mov      r2, fp                   @ 020C4BE4 0b20a0e1
    bl       sub_0208EBE4             @ 020C4BE8 fd27ffeb
    ldr      r0, [sp]                 @ 020C4BEC 00009de5
    ldr      r1, [r0, #0x8c]          @ 020C4BF0 8c1090e5
    ldr      r0, [r1, #0x1d4]         @ 020C4BF4 d40191e5
    orr      r0, r0, #0x400           @ 020C4BF8 010b80e3
    str      r0, [r1, #0x1d4]         @ 020C4BFC d40181e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4C00 f88fbde8
loc_020C4C04:
    add      r0, r8, #1               @ 020C4C04 010088e2
    lsl      r0, r0, #0x10            @ 020C4C08 0008a0e1
    asr      r8, r0, #0x10            @ 020C4C0C 4088a0e1
    cmp      r8, #6                   @ 020C4C10 060058e3
    blt      sub_020C4B60             @ 020C4C14 d1ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4C18 f88fbde8

@ ======================================================================
@ sub_020C4C1C  [arm]  addr=0x020C4C1C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4C1C:
    .arm
    push     {r4, lr}                 @ 020C4C1C 10402de9
    mvn      r4, #0                   @ 020C4C20 0040e0e3
    bl       sub_020AC8E4             @ 020C4C24 2e9fffeb
    ldr      r1, [r0, #0xc]           @ 020C4C28 0c1090e5
    ldrsh    r0, [r1, #2]             @ 020C4C2C f200d1e1
    cmp      r0, r4                   @ 020C4C30 040050e1
    moveq    r0, r4                   @ 020C4C34 0400a001
    popeq    {r4, pc}                 @ 020C4C38 1080bd08
    ldrsb    r0, [r1, #4]             @ 020C4C3C d400d1e1
    cmp      r0, #1                   @ 020C4C40 010050e3
    rsbeq    r4, r4, #0x254           @ 020C4C44 954f6402
    beq      loc_020C4C60             @ 020C4C48 0400000a
    cmp      r0, #2                   @ 020C4C4C 020050e3
    ldreq    r4, [pc, #0x10]          @ 020C4C50 10409f05
    beq      loc_020C4C60             @ 020C4C54 0100000a
    cmp      r0, #8                   @ 020C4C58 080050e3
    addeq    r4, r4, #0x258           @ 020C4C5C 964f8402
loc_020C4C60:
    mov      r0, r4                   @ 020C4C60 0400a0e1
    pop      {r4, pc}                 @ 020C4C64 1080bde8
    .word    0x00000256          @ 020C4C68

@ ======================================================================
@ sub_020C4C6C  [arm]  addr=0x020C4C6C size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208ED34, sub_0208EC44, sub_020C4F4C, sub_0208ED1C, sub_020C4CDC, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4C6C:
    .arm
    push     {r4, lr}                 @ 020C4C6C 10402de9
    mov      r4, r0                   @ 020C4C70 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020C4C74 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020C4C78 d40190e5
    tst      r0, #0x400               @ 020C4C7C 010b10e3
    popeq    {r4, pc}                 @ 020C4C80 1080bd08
    bl       sub_0208ED34             @ 020C4C84 2a28ffeb
    bl       sub_0208EC44             @ 020C4C88 ed27ffeb
    cmp      r0, #0                   @ 020C4C8C 000050e3
    bne      loc_020C4CBC             @ 020C4C90 0900001a
    ldr      r0, [r4, #0x8c]          @ 020C4C94 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020C4C98 d40190e5
    tst      r0, #0x1000              @ 020C4C9C 010a10e3
    bne      loc_020C4CBC             @ 020C4CA0 0500001a
    mov      r0, r4                   @ 020C4CA4 0400a0e1
    bl       sub_020C4F4C             @ 020C4CA8 a70000eb
    ldr      r1, [r4, #0x8c]          @ 020C4CAC 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020C4CB0 d40191e5
    orr      r0, r0, #0x1000          @ 020C4CB4 010a80e3
    str      r0, [r1, #0x1d4]         @ 020C4CB8 d40181e5
loc_020C4CBC:
    bl       sub_0208ED1C             @ 020C4CBC 1628ffeb
    cmp      r0, #0                   @ 020C4CC0 000050e3
    ldrge    r1, [pc, #0x3c]          @ 020C4CC4 3c109fa5 | ptr 0x0213F800
    lslge    r0, r0, #1               @ 020C4CC8 8000a0a1
    ldrshge  r0, [r1, r0]             @ 020C4CCC f00091a1
    cmpge    r0, #0                   @ 020C4CD0 000050a3
    blt      sub_020C4CDC             @ 020C4CD4 000000ba
    bl       sub_0208C1D4             @ 020C4CD8 3d1dffeb

@ ======================================================================
@ sub_020C4CDC  [arm]  addr=0x020C4CDC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02111918
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4CDC:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C4CDC 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020C4CE0 d40190e5
    tst      r0, #0x1000              @ 020C4CE4 010a10e3
    popeq    {r4, pc}                 @ 020C4CE8 1080bd08
    bl       sub_02111918             @ 020C4CEC 093301eb
    cmp      r0, #0                   @ 020C4CF0 000050e3
    ldreq    r1, [r4, #0x8c]          @ 020C4CF4 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020C4CF8 d4019105
    biceq    r0, r0, #0x1400          @ 020C4CFC 050bc003
    streq    r0, [r1, #0x1d4]         @ 020C4D00 d4018105
    pop      {r4, pc}                 @ 020C4D04 1080bde8
    .word    0x0213F800          @ 020C4D08

@ ======================================================================
@ sub_020C4D0C  [arm]  addr=0x020C4D0C size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4D0C:
    .arm
    push     {r4, lr}                 @ 020C4D0C 10402de9
    mvn      r4, #0                   @ 020C4D10 0040e0e3
    bl       sub_020AC8E4             @ 020C4D14 f29effeb
    ldr      r1, [r0, #0xc]           @ 020C4D18 0c1090e5
    ldrsh    r0, [r1, #2]             @ 020C4D1C f200d1e1
    cmp      r0, r4                   @ 020C4D20 040050e1
    moveq    r0, r4                   @ 020C4D24 0400a001
    popeq    {r4, pc}                 @ 020C4D28 1080bd08
    ldrh     r2, [r1, #8]             @ 020C4D2C b820d1e1
    mov      r0, #0                   @ 020C4D30 0000a0e3
    lsl      r2, r2, #0x10            @ 020C4D34 0228a0e1
    lsr      r2, r2, #0x1f            @ 020C4D38 a22fa0e1
    cmp      r2, #1                   @ 020C4D3C 010052e3
    ldrh     r2, [r1, #8]             @ 020C4D40 b820d1e1
    orreq    r0, r0, #1               @ 020C4D44 01008003
    lsl      r2, r2, #0x11            @ 020C4D48 8228a0e1
    lsr      r2, r2, #0x1f            @ 020C4D4C a22fa0e1
    cmp      r2, #1                   @ 020C4D50 010052e3
    ldrh     r2, [r1, #8]             @ 020C4D54 b820d1e1
    orreq    r0, r0, #2               @ 020C4D58 02008003
    lsl      r2, r2, #0x12            @ 020C4D5C 0229a0e1
    lsr      r2, r2, #0x1f            @ 020C4D60 a22fa0e1
    cmp      r2, #1                   @ 020C4D64 010052e3
    ldrh     r2, [r1, #8]             @ 020C4D68 b820d1e1
    ldrh     r1, [r1, #8]             @ 020C4D6C b810d1e1
    orreq    r0, r0, #4               @ 020C4D70 04008003
    lsl      r2, r2, #0x13            @ 020C4D74 8229a0e1
    lsr      r2, r2, #0x1f            @ 020C4D78 a22fa0e1
    lsl      r1, r1, #0x14            @ 020C4D7C 011aa0e1
    cmp      r2, #1                   @ 020C4D80 010052e3
    orreq    r0, r0, #8               @ 020C4D84 08008003
    lsr      r1, r1, #0x1f            @ 020C4D88 a11fa0e1
    cmp      r1, #1                   @ 020C4D8C 010051e3
    orreq    r0, r0, #0x10            @ 020C4D90 10008003
    cmp      r0, #0x1f                @ 020C4D94 1f0050e3
    moveq    r4, #0                   @ 020C4D98 0040a003
    mov      r0, r4                   @ 020C4D9C 0400a0e1
    pop      {r4, pc}                 @ 020C4DA0 1080bde8

@ ======================================================================
@ sub_020C4DA4  [arm]  addr=0x020C4DA4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C4DA4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020C4DA4 78402de9
    sub      sp, sp, #0xc             @ 020C4DA8 0cd04de2
    cmp      r1, #0                   @ 020C4DAC 000051e3
    mov      r6, r0                   @ 020C4DB0 0060a0e1
    cmpeq    r2, #1                   @ 020C4DB4 01005203
    bne      loc_020C4E7C             @ 020C4DB8 2f00001a
    mov      r4, #0                   @ 020C4DBC 0040a0e3
    mov      r5, r4                   @ 020C4DC0 0450a0e1

@ ======================================================================
@ sub_020C4DC4  [arm]  addr=0x020C4DC4 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA470, gfx_draw_clipped, sub_020C4DC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4DC4:
    .arm
    add      r0, r4, #2               @ 020C4DC4 020084e2
    bl       sub_020CA470             @ 020C4DC8 a81500eb
    ldrb     r2, [r0, #0xb]           @ 020C4DCC 0b20d0e5
    ldrb     r1, [r0, #9]             @ 020C4DD0 0910d0e5
    ldrb     r3, [r0, #0xc]           @ 020C4DD4 0c30d0e5
    add      r1, r2, r1               @ 020C4DD8 011082e0
    lsl      r1, r1, #0x10            @ 020C4DDC 0118a0e1
    asr      r1, r1, #0x10            @ 020C4DE0 4118a0e1
    str      r1, [sp]                 @ 020C4DE4 00108de5
    ldrb     r0, [r0, #0xa]           @ 020C4DE8 0a00d0e5
    add      r0, r3, r0               @ 020C4DEC 000083e0
    lsl      r0, r0, #0x10            @ 020C4DF0 0008a0e1
    asr      r0, r0, #0x10            @ 020C4DF4 4008a0e1
    stmib    sp, {r0, r5}             @ 020C4DF8 21008de9
    ldr      r1, [r6, #0x24]          @ 020C4DFC 241096e5
    ldr      r0, [r6, #0x20]          @ 020C4E00 200096e5
    sub      r1, r1, #1               @ 020C4E04 011041e2
    bl       gfx_draw_clipped         @ 020C4E08 b9e1feeb
    add      r0, r4, #1               @ 020C4E0C 010084e2
    lsl      r0, r0, #0x10            @ 020C4E10 0008a0e1
    asr      r4, r0, #0x10            @ 020C4E14 4048a0e1
    cmp      r4, #5                   @ 020C4E18 050054e3
    blt      sub_020C4DC4             @ 020C4E1C e8ffffba
    mvn      r4, #0                   @ 020C4E20 0040e0e3

@ ======================================================================
@ sub_020C4E24  [arm]  addr=0x020C4E24 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA470, sub_020B802C, sub_020C4E24
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4E24:
    .arm
    add      r0, r5, #7               @ 020C4E24 070085e2
    bl       sub_020CA470             @ 020C4E28 901500eb
    str      r4, [sp]                 @ 020C4E2C 00408de5
    str      r4, [sp, #4]             @ 020C4E30 04408de5
    ldr      r1, [r6, #0x24]          @ 020C4E34 241096e5
    ldr      ip, [r6, #0x20]          @ 020C4E38 20c096e5
    ldr      r3, [r6, #0x28]          @ 020C4E3C 283096e5
    sub      r2, r1, #1               @ 020C4E40 012041e2
    lsl      r1, ip, #0x10            @ 020C4E44 0c18a0e1
    lsl      r2, r2, #0x10            @ 020C4E48 0228a0e1
    lsl      r3, r3, #0x10            @ 020C4E4C 0338a0e1
    asr      r1, r1, #0x10            @ 020C4E50 4118a0e1
    asr      r2, r2, #0x10            @ 020C4E54 4228a0e1
    asr      r3, r3, #0x10            @ 020C4E58 4338a0e1
    bl       sub_020B802C             @ 020C4E5C 72ccffeb
    add      r0, r5, #1               @ 020C4E60 010085e2
    lsl      r0, r0, #0x10            @ 020C4E64 0008a0e1
    asr      r5, r0, #0x10            @ 020C4E68 4058a0e1
    cmp      r5, #3                   @ 020C4E6C 030055e3
    blt      sub_020C4E24             @ 020C4E70 ebffffba
    add      sp, sp, #0xc             @ 020C4E74 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020C4E78 7880bde8
loc_020C4E7C:
    cmp      r1, #1                   @ 020C4E7C 010051e3
    cmpeq    r2, #0                   @ 020C4E80 00005203
    addne    sp, sp, #0xc             @ 020C4E84 0cd08d12
    popne    {r3, r4, r5, r6, pc}     @ 020C4E88 7880bd18
    mov      r4, #0                   @ 020C4E8C 0040a0e3
    mov      r5, r4                   @ 020C4E90 0450a0e1

@ ======================================================================
@ sub_020C4E94  [arm]  addr=0x020C4E94 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA470, gfx_draw_clipped, sub_020C4E94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4E94:
    .arm
    add      r0, r4, #7               @ 020C4E94 070084e2
    bl       sub_020CA470             @ 020C4E98 741500eb
    ldrb     r2, [r0, #0xb]           @ 020C4E9C 0b20d0e5
    ldrb     r1, [r0, #9]             @ 020C4EA0 0910d0e5
    ldrb     r3, [r0, #0xc]           @ 020C4EA4 0c30d0e5
    add      r1, r2, r1               @ 020C4EA8 011082e0
    lsl      r1, r1, #0x10            @ 020C4EAC 0118a0e1
    asr      r1, r1, #0x10            @ 020C4EB0 4118a0e1
    str      r1, [sp]                 @ 020C4EB4 00108de5
    ldrb     r0, [r0, #0xa]           @ 020C4EB8 0a00d0e5
    add      r0, r3, r0               @ 020C4EBC 000083e0
    lsl      r0, r0, #0x10            @ 020C4EC0 0008a0e1
    asr      r0, r0, #0x10            @ 020C4EC4 4008a0e1
    stmib    sp, {r0, r5}             @ 020C4EC8 21008de9
    ldr      r1, [r6, #0x24]          @ 020C4ECC 241096e5
    ldr      r0, [r6, #0x20]          @ 020C4ED0 200096e5
    sub      r1, r1, #1               @ 020C4ED4 011041e2
    bl       gfx_draw_clipped         @ 020C4ED8 85e1feeb
    add      r0, r4, #1               @ 020C4EDC 010084e2
    lsl      r0, r0, #0x10            @ 020C4EE0 0008a0e1
    asr      r4, r0, #0x10            @ 020C4EE4 4048a0e1
    cmp      r4, #3                   @ 020C4EE8 030054e3
    blt      sub_020C4E94             @ 020C4EEC e8ffffba
    mvn      r4, #0                   @ 020C4EF0 0040e0e3

@ ======================================================================
@ sub_020C4EF4  [arm]  addr=0x020C4EF4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA470, sub_020B802C, sub_020C4EF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4EF4:
    .arm
    add      r0, r5, #2               @ 020C4EF4 020085e2
    bl       sub_020CA470             @ 020C4EF8 5c1500eb
    str      r4, [sp]                 @ 020C4EFC 00408de5
    str      r4, [sp, #4]             @ 020C4F00 04408de5
    ldr      r1, [r6, #0x24]          @ 020C4F04 241096e5
    ldr      ip, [r6, #0x20]          @ 020C4F08 20c096e5
    ldr      r3, [r6, #0x28]          @ 020C4F0C 283096e5
    sub      r2, r1, #1               @ 020C4F10 012041e2
    lsl      r1, ip, #0x10            @ 020C4F14 0c18a0e1
    lsl      r2, r2, #0x10            @ 020C4F18 0228a0e1
    lsl      r3, r3, #0x10            @ 020C4F1C 0338a0e1
    asr      r1, r1, #0x10            @ 020C4F20 4118a0e1
    asr      r2, r2, #0x10            @ 020C4F24 4228a0e1
    asr      r3, r3, #0x10            @ 020C4F28 4338a0e1
    bl       sub_020B802C             @ 020C4F2C 3eccffeb
    add      r0, r5, #1               @ 020C4F30 010085e2
    lsl      r0, r0, #0x10            @ 020C4F34 0008a0e1
    asr      r5, r0, #0x10            @ 020C4F38 4058a0e1
    cmp      r5, #5                   @ 020C4F3C 050055e3
    blt      sub_020C4EF4             @ 020C4F40 ebffffba
    add      sp, sp, #0xc             @ 020C4F44 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020C4F48 7880bde8

@ ======================================================================
@ sub_020C4F4C  [arm]  addr=0x020C4F4C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4F4C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C4F4C f84f2de9
    mov      sl, r0                   @ 020C4F50 00a0a0e1
    ldr      r0, [sl, #0x8c]          @ 020C4F54 8c009ae5
    add      r0, r0, #0x200           @ 020C4F58 020c80e2
    ldrsh    r0, [r0, #0x1e]          @ 020C4F5C fe01d0e1
    cmp      r0, #3                   @ 020C4F60 030050e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4F64 f88fbd08
    mov      r4, #0x30                @ 020C4F68 3040a0e3
    mov      sb, #0                   @ 020C4F6C 0090a0e3
    mov      r7, #0x98                @ 020C4F70 9870a0e3
    mov      r8, #0x58                @ 020C4F74 5880a0e3
    mov      fp, #0xe                 @ 020C4F78 0eb0a0e3
    mov      r5, r4                   @ 020C4F7C 0450a0e1
    mvn      r6, #0                   @ 020C4F80 0060e0e3

@ ======================================================================
@ sub_020C4F84  [arm]  addr=0x020C4F84 size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_021117BC, sub_020C4F84
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C4F84:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020C4F84 8c009ae5
    lsl      ip, sb, #1               @ 020C4F88 89c0a0e1
    ldr      r1, [r0, #0x220]         @ 020C4F8C 201290e5
    lsl      r0, ip, #1               @ 020C4F90 8c00a0e1
    ldrsh    r0, [r1, r0]             @ 020C4F94 f00091e1
    cmp      r0, r6                   @ 020C4F98 060050e1
    beq      loc_020C4FE8             @ 020C4F9C 1100000a
    cmp      r0, #5                   @ 020C4FA0 050050e3
    smulbblt r2, r0, r5               @ 020C4FA4 800562b1
    addlt    r2, r2, #0x14            @ 020C4FA8 142082b2
    subge    r2, r0, #5               @ 020C4FAC 052040a2
    mulge    r3, r2, r4               @ 020C4FB0 920403a0
    addge    r2, r3, #0x44            @ 020C4FB4 442083a2
    cmp      r0, #5                   @ 020C4FB8 050050e3
    add      r0, r1, ip, lsl #1       @ 020C4FBC 8c0081e0
    ldrsh    r0, [r0, #2]             @ 020C4FC0 f200d0e1
    lsl      r2, r2, #0x10            @ 020C4FC4 0228a0e1
    mov      r3, r8                   @ 020C4FC8 0830a0e1
    rsb      r0, r0, #0               @ 020C4FCC 000060e2
    str      r0, [sp]                 @ 020C4FD0 00008de5
    ldr      r0, [sl, #0x20]          @ 020C4FD4 20009ae5
    asr      r2, r2, #0x10            @ 020C4FD8 4228a0e1
    movge    r3, r7                   @ 020C4FDC 0730a0a1
    mov      r1, fp                   @ 020C4FE0 0b10a0e1
    bl       sub_021117BC             @ 020C4FE4 f43101eb
loc_020C4FE8:
    add      r0, sb, #1               @ 020C4FE8 010089e2
    lsl      r0, r0, #0x10            @ 020C4FEC 0008a0e1
    asr      sb, r0, #0x10            @ 020C4FF0 4098a0e1
    cmp      sb, #5                   @ 020C4FF4 050059e3
    blt      sub_020C4F84             @ 020C4FF8 e1ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C4FFC f88fbde8

@ ======================================================================
@ sub_020C5000  [arm]  addr=0x020C5000 size=0x2F0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020FDBA4, obj_flags_set, thunk_0207A3C0, thunk_0207A3F0, thunk_020CA4AC, sub_020B8C20, sub_0209AB68, obj_flags_clear ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5000:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C5000 f04f2de9
    sub      sp, sp, #0x1c            @ 020C5004 1cd04de2
    mov      sl, r0                   @ 020C5008 00a0a0e1
    ldr      r1, [sl, #0x8c]          @ 020C500C 8c109ae5
    mov      fp, #1                   @ 020C5010 01b0a0e3
    ldr      r0, [r1, #0x1d4]         @ 020C5014 d40191e5
    mov      r4, #0                   @ 020C5018 0040a0e3
    tst      r0, #0x200000            @ 020C501C 020610e3
    addne    sp, sp, #0x1c            @ 020C5020 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5024 f08fbd18
    tst      r0, #0x10000000          @ 020C5028 010210e3
    addne    sp, sp, #0x1c            @ 020C502C 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5030 f08fbd18
    add      r0, r1, #0x100           @ 020C5034 010c81e2
    ldrsh    r7, [r0, #0xe8]          @ 020C5038 f87ed0e1
    ldrsh    r8, [r0, #0xea]          @ 020C503C fa8ed0e1
    bl       thunk_020FDBA4           @ 020C5040 d7e200eb
    mov      r5, r0                   @ 020C5044 0050a0e1
    ldr      r0, [r5]                 @ 020C5048 000095e5
    tst      r0, #1                   @ 020C504C 010010e3
    beq      loc_020C506C             @ 020C5050 0500000a
    ldr      r0, [sl, #0x8c]          @ 020C5054 8c009ae5
    mov      r1, #2                   @ 020C5058 0210a0e3
    ldr      r0, [r0, #0xa8]          @ 020C505C a80090e5
    bl       obj_flags_set            @ 020C5060 0700ffeb
    add      sp, sp, #0x1c            @ 020C5064 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5068 f08fbde8
loc_020C506C:
    bl       thunk_0207A3C0           @ 020C506C d3d4feeb
    mov      r6, r0                   @ 020C5070 0060a0e1
    bl       thunk_0207A3F0           @ 020C5074 ddd4feeb
    mov      sb, r0                   @ 020C5078 0090a0e1
    mov      r0, r4                   @ 020C507C 0400a0e1
    bl       thunk_020CA4AC           @ 020C5080 091500eb
    mov      r1, r0                   @ 020C5084 0010a0e1
    mov      r0, r4                   @ 020C5088 0400a0e1
    mov      r2, #0xa                 @ 020C508C 0a20a0e3
    bl       sub_020B8C20             @ 020C5090 e2ceffeb
    mov      r0, r4                   @ 020C5094 0400a0e1
    bl       thunk_020CA4AC           @ 020C5098 031500eb
    mov      r1, r0                   @ 020C509C 0010a0e1
    mov      r2, #0xa                 @ 020C50A0 0a20a0e3
    mov      r0, fp                   @ 020C50A4 0b00a0e1
    bl       sub_020B8C20             @ 020C50A8 dcceffeb
    ldr      r2, [sl, #0x8c]          @ 020C50AC 8c209ae5
    ldr      r1, [r2, #0x1d4]         @ 020C50B0 d41192e5
    tst      r1, #1                   @ 020C50B4 010011e3
    beq      loc_020C51C8             @ 020C50B8 4200000a
    mov      r5, #2                   @ 020C50BC 0250a0e3
    bl       sub_0209AB68             @ 020C50C0 a856ffeb
    cmp      r0, #1                   @ 020C50C4 010050e3
    addne    sp, sp, #0x1c            @ 020C50C8 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C50CC f08fbd18
    ldr      r2, [sl, #0x8c]          @ 020C50D0 8c209ae5
    mov      r1, r5                   @ 020C50D4 0510a0e1
    ldr      r0, [r2, #0x1d4]         @ 020C50D8 d40192e5
    bic      r0, r0, #1               @ 020C50DC 0100c0e3
    str      r0, [r2, #0x1d4]         @ 020C50E0 d40182e5
    ldr      r0, [sl, #0x8c]          @ 020C50E4 8c009ae5
    ldr      r0, [r0, #0xa8]          @ 020C50E8 a80090e5
    bl       obj_flags_clear          @ 020C50EC eefffeeb
    ldr      r1, [sl, #0x8c]          @ 020C50F0 8c109ae5
    ldr      r0, [r1, #0x1d0]         @ 020C50F4 d00191e5
    cmp      r0, #0                   @ 020C50F8 000050e3
    bne      loc_020C5118             @ 020C50FC 0500001a
    bl       sub_020C8314             @ 020C5100 830c00eb
    ldr      r0, [sl, #0x8c]          @ 020C5104 8c009ae5
    mov      r1, #0x49                @ 020C5108 4910a0e3
    str      r1, [r0, #0x1d8]         @ 020C510C d81180e5
    add      sp, sp, #0x1c            @ 020C5110 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5114 f08fbde8
loc_020C5118:
    cmp      r0, #1                   @ 020C5118 010050e3
    addne    sp, sp, #0x1c            @ 020C511C 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5120 f08fbd18
    ldr      r0, [r1, #0x1d4]         @ 020C5124 d40191e5
    rsb      r3, fp, #0x8000          @ 020C5128 02396be2
    orr      r0, r0, #4               @ 020C512C 040080e3
    str      r0, [r1, #0x1d4]         @ 020C5130 d40181e5
    ldr      r0, [sl, #0x8c]          @ 020C5134 8c009ae5
    mov      r6, #0x8000              @ 020C5138 0269a0e3
    add      r1, r0, #0x100           @ 020C513C 011c80e2
    ldrsh    r7, [r1, #0xe8]          @ 020C5140 f87ed1e1
    mov      r0, #0x80                @ 020C5144 8000a0e3
    mov      r2, #0x10                @ 020C5148 1020a0e3
    strh     r7, [r1, #0xec]          @ 020C514C bc7ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C5150 8c109ae5
    add      r1, r1, #0x100           @ 020C5154 011c81e2
    ldrsh    r7, [r1, #0xea]          @ 020C5158 fa7ed1e1
    strh     r7, [r1, #0xee]          @ 020C515C be7ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C5160 8c109ae5
    stm      sp, {r3, r6}             @ 020C5164 48008de8
    str      r4, [sp, #8]             @ 020C5168 08408de5
    add      r6, r1, #0x100           @ 020C516C 016c81e2
    ldrsh    r7, [r6, #0xea]          @ 020C5170 fa7ed6e1
    ldrsh    r8, [r6, #0xe8]          @ 020C5174 f88ed6e1
    ldr      r6, [sl, #0x2c]          @ 020C5178 2c609ae5
    add      r7, r7, r7, lsl #2       @ 020C517C 077187e0
    add      r7, r8, r7               @ 020C5180 077088e0
    add      r1, r1, r7, lsl #1       @ 020C5184 871081e0
    add      r1, r1, #0x200           @ 020C5188 021c81e2
    ldrsh    r1, [r1]                 @ 020C518C f010d1e1
    add      r1, r1, r6               @ 020C5190 061081e0
    lsl      r1, r1, #4               @ 020C5194 0112a0e1
    bl       sub_0208AEC0             @ 020C5198 4817ffeb
    ldr      r2, [sl, #0x8c]          @ 020C519C 8c209ae5
    mov      r1, r4                   @ 020C51A0 0410a0e1
    str      r0, [r2, #0x184]         @ 020C51A4 840182e5
    mov      r0, sl                   @ 020C51A8 0a00a0e1
    bl       sub_020C3B4C             @ 020C51AC 66faffeb
    ldr      r0, [sl, #0x8c]          @ 020C51B0 8c009ae5
    mov      r1, r5                   @ 020C51B4 0510a0e1
    ldr      r0, [r0, #0xa8]          @ 020C51B8 a80090e5
    bl       obj_flags_set            @ 020C51BC b0fffeeb
    add      sp, sp, #0x1c            @ 020C51C0 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C51C4 f08fbde8
loc_020C51C8:
    tst      r1, #0x400000            @ 020C51C8 010511e3
    mov      r4, #2                   @ 020C51CC 0240a0e3
    beq      loc_020C5238             @ 020C51D0 1800000a
    bl       sub_0209AB68             @ 020C51D4 6356ffeb
    cmp      r0, #1                   @ 020C51D8 010050e3
    addne    sp, sp, #0x1c            @ 020C51DC 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C51E0 f08fbd18
    ldr      r1, [sl, #0x8c]          @ 020C51E4 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020C51E8 d40191e5
    bic      r0, r0, #0x400000        @ 020C51EC 0105c0e3
    str      r0, [r1, #0x1d4]         @ 020C51F0 d40181e5
    ldr      r1, [sl, #0x8c]          @ 020C51F4 8c109ae5
    ldr      r0, [r1, #0x1d0]         @ 020C51F8 d00191e5
    cmp      r0, #0                   @ 020C51FC 000050e3
    bne      loc_020C5224             @ 020C5200 0700001a
    ldr      r0, [r1, #0x1d4]         @ 020C5204 d40191e5
    add      sp, sp, #0x1c            @ 020C5208 1cd08de2
    orr      r0, r0, #0x200000        @ 020C520C 020680e3
    str      r0, [r1, #0x1d4]         @ 020C5210 d40181e5
    ldr      r0, [r5]                 @ 020C5214 000095e5
    orr      r0, r0, #1               @ 020C5218 010080e3
    str      r0, [r5]                 @ 020C521C 000085e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5220 f08fbde8
loc_020C5224:
    ldr      r0, [r1, #0xa8]          @ 020C5224 a80091e5
    mov      r1, r4                   @ 020C5228 0410a0e1
    bl       obj_flags_clear          @ 020C522C 9efffeeb
    add      sp, sp, #0x1c            @ 020C5230 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5234 f08fbde8
loc_020C5238:
    add      r1, r2, #0x100           @ 020C5238 011c82e2
    ldrsh    r3, [r1, #0xea]          @ 020C523C fa3ed1e1
    mov      r1, #4                   @ 020C5240 0410a0e3
    cmp      r3, #1                   @ 020C5244 010053e3
    moveq    r1, r4                   @ 020C5248 0410a001
    tst      sb, #0x10                @ 020C524C 100019e3
    beq      loc_020C527C             @ 020C5250 0900000a
    add      r2, r2, #0x100           @ 020C5254 012c82e2
    ldrsh    r3, [r2, #0xe8]          @ 020C5258 f83ed2e1
    add      r3, r3, #1               @ 020C525C 013083e2
    strh     r3, [r2, #0xe8]          @ 020C5260 b83ec2e1
    ldr      r2, [sl, #0x8c]          @ 020C5264 8c209ae5
    add      r2, r2, #0x100           @ 020C5268 012c82e2
    ldrsh    r3, [r2, #0xe8]          @ 020C526C f83ed2e1
    cmp      r3, r1                   @ 020C5270 010053e1
    strhge   r1, [r2, #0xe8]          @ 020C5274 b81ec2a1
    b        loc_020C52AC             @ 020C5278 0b0000ea
loc_020C527C:
    tst      sb, #0x20                @ 020C527C 200019e3
    mov      r3, #0                   @ 020C5280 0030a0e3
    beq      loc_020C52AC             @ 020C5284 0800000a
    add      r1, r2, #0x100           @ 020C5288 011c82e2
    ldrsh    r2, [r1, #0xe8]          @ 020C528C f82ed1e1
    sub      r2, r2, #1               @ 020C5290 012042e2
    strh     r2, [r1, #0xe8]          @ 020C5294 b82ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C5298 8c109ae5
    add      r1, r1, #0x100           @ 020C529C 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C52A0 f82ed1e1
    cmp      r2, #0                   @ 020C52A4 000052e3
    strhle   r3, [r1, #0xe8]          @ 020C52A8 b83ec1d1
loc_020C52AC:
    tst      sb, #0x40                @ 020C52AC 400019e3
    mov      r2, #1                   @ 020C52B0 0120a0e3
    mov      r5, #0                   @ 020C52B4 0050a0e3
    beq      loc_020C531C             @ 020C52B8 1700000a
    ldr      r1, [sl, #0x8c]          @ 020C52BC 8c109ae5
    add      r1, r1, #0x100           @ 020C52C0 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C52C4 fa3ed1e1
    cmp      r3, #1                   @ 020C52C8 010053e3
    bne      sub_020C52F0             @ 020C52CC 0700001a
    ldrsh    r3, [r1, #0xe8]          @ 020C52D0 f83ed1e1
    cmp      r3, #0                   @ 020C52D4 000053e3
    strhle   r2, [r1, #0xe8]          @ 020C52D8 b82ec1d1
    ble      sub_020C52F0             @ 020C52DC 030000da
    cmp      r3, #2                   @ 020C52E0 020053e3
    movge    r2, #3                   @ 020C52E4 0320a0a3
    strhge   r2, [r1, #0xe8]          @ 020C52E8 b82ec1a1
    strhlt   r4, [r1, #0xe8]          @ 020C52EC b84ec1b1

@ ======================================================================
@ sub_020C52F0  [arm]  addr=0x020C52F0 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C5358
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C52F0:
    .arm
    ldr      r1, [sl, #0x8c]          @ 020C52F0 8c109ae5
    add      r1, r1, #0x100           @ 020C52F4 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C52F8 fa2ed1e1
    sub      r2, r2, #1               @ 020C52FC 012042e2
    strh     r2, [r1, #0xea]          @ 020C5300 ba2ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C5304 8c109ae5
    add      r1, r1, #0x100           @ 020C5308 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C530C fa2ed1e1
    cmp      r2, #0                   @ 020C5310 000052e3
    strhle   r5, [r1, #0xea]          @ 020C5314 ba5ec1d1
    b        loc_020C5380             @ 020C5318 180000ea
loc_020C531C:
    tst      sb, #0x80                @ 020C531C 800019e3
    beq      loc_020C5380             @ 020C5320 1600000a
    ldr      r1, [sl, #0x8c]          @ 020C5324 8c109ae5
    add      r1, r1, #0x100           @ 020C5328 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C532C fa3ed1e1
    cmp      r3, #0                   @ 020C5330 000053e3
    bne      sub_020C5358             @ 020C5334 0700001a
    ldrsh    sb, [r1, #0xe8]          @ 020C5338 f89ed1e1
    mov      r3, r2                   @ 020C533C 0230a0e1
    cmp      sb, #1                   @ 020C5340 010059e3
    strhle   r5, [r1, #0xe8]          @ 020C5344 b85ec1d1
    ble      sub_020C5358             @ 020C5348 020000da
    cmp      sb, #3                   @ 020C534C 030059e3
    strhge   r4, [r1, #0xe8]          @ 020C5350 b84ec1a1
    strhlt   r3, [r1, #0xe8]          @ 020C5354 b83ec1b1

@ ======================================================================
@ sub_020C5358  [arm]  addr=0x020C5358 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C53CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5358:
    .arm
    ldr      r1, [sl, #0x8c]          @ 020C5358 8c109ae5
    add      r1, r1, #0x100           @ 020C535C 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C5360 fa3ed1e1
    add      r3, r3, #1               @ 020C5364 013083e2
    strh     r3, [r1, #0xea]          @ 020C5368 ba3ec1e1
    ldr      r1, [sl, #0x8c]          @ 020C536C 8c109ae5
    add      r1, r1, #0x100           @ 020C5370 011c81e2
    ldrsh    r3, [r1, #0xea]          @ 020C5374 fa3ed1e1
    cmp      r3, #1                   @ 020C5378 010053e3
    strhge   r2, [r1, #0xea]          @ 020C537C ba2ec1a1
loc_020C5380:
    cmp      r0, #0                   @ 020C5380 000050e3
    mov      r1, #1                   @ 020C5384 0110a0e3
    mov      r2, #0                   @ 020C5388 0020a0e3
    blt      sub_020C53CC             @ 020C538C 0e0000ba
    cmp      r0, #4                   @ 020C5390 040050e3
    bgt      sub_020C53CC             @ 020C5394 0c0000ca
    ldr      r3, [sl, #0x8c]          @ 020C5398 8c309ae5
    add      r3, r3, #0x100           @ 020C539C 013c83e2
    strh     r0, [r3, #0xe8]          @ 020C53A0 b80ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C53A4 8c309ae5
    add      r3, r3, #0x100           @ 020C53A8 013c83e2
    strh     r2, [r3, #0xea]          @ 020C53AC ba2ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C53B0 8c309ae5
    add      r3, r3, #0x100           @ 020C53B4 013c83e2
    ldrsh    sb, [r3, #0xe8]          @ 020C53B8 f89ed3e1
    cmp      r7, sb                   @ 020C53BC 090057e1
    ldrsheq  r3, [r3, #0xea]          @ 020C53C0 fa3ed301
    cmpeq    r8, r3                   @ 020C53C4 03005801
    moveq    r2, r1                   @ 020C53C8 0120a001

@ ======================================================================
@ sub_020C53CC  [arm]  addr=0x020C53CC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C5414
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C53CC:
    .arm
    cmp      r0, #5                   @ 020C53CC 050050e3
    blt      sub_020C5414             @ 020C53D0 0f0000ba
    cmp      r0, #7                   @ 020C53D4 070050e3
    bgt      sub_020C5414             @ 020C53D8 0d0000ca
    ldr      r3, [sl, #0x8c]          @ 020C53DC 8c309ae5
    sub      sb, r0, #5               @ 020C53E0 059040e2
    add      r3, r3, #0x100           @ 020C53E4 013c83e2
    strh     sb, [r3, #0xe8]          @ 020C53E8 b89ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C53EC 8c309ae5
    add      r3, r3, #0x100           @ 020C53F0 013c83e2
    strh     r1, [r3, #0xea]          @ 020C53F4 ba1ec3e1
    ldr      r3, [sl, #0x8c]          @ 020C53F8 8c309ae5
    add      r3, r3, #0x100           @ 020C53FC 013c83e2
    ldrsh    sb, [r3, #0xe8]          @ 020C5400 f89ed3e1
    cmp      r7, sb                   @ 020C5404 090057e1
    ldrsheq  r3, [r3, #0xea]          @ 020C5408 fa3ed301
    cmpeq    r8, r3                   @ 020C540C 03005801
    moveq    r2, r1                   @ 020C5410 0120a001

@ ======================================================================
@ sub_020C5414  [arm]  addr=0x020C5414 size=0x1E4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C37C4, obj_flags_set, obj_flags_clear, sub_0208AFC0, sub_0208C1D4, sub_020C3B4C, sub_020C55F8, sub_020B8F60 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5414:
    .arm
    ldr      r1, [sl, #0x8c]          @ 020C5414 8c109ae5
    ldr      r3, [r1, #0x1d4]         @ 020C5418 d43191e5
    tst      r3, #4                   @ 020C541C 040013e3
    beq      loc_020C54B0             @ 020C5420 2200000a
    tst      r6, #1                   @ 020C5424 010016e3
    bne      loc_020C5434             @ 020C5428 0100001a
    cmp      r2, #1                   @ 020C542C 010052e3
    bne      loc_020C5440             @ 020C5430 0200001a
loc_020C5434:
    mov      r0, sl                   @ 020C5434 0a00a0e1
    bl       sub_020C37C4             @ 020C5438 e1f8ffeb
    b        loc_020C5518             @ 020C543C 350000ea
loc_020C5440:
    tst      r6, #2                   @ 020C5440 020016e3
    bne      loc_020C5450             @ 020C5444 0100001a
    cmp      r0, #8                   @ 020C5448 080050e3
    bne      loc_020C5518             @ 020C544C 3100001a
loc_020C5450:
    ldr      r0, [r1, #0x1d4]         @ 020C5450 d40191e5
    bic      r0, r0, #4               @ 020C5454 0400c0e3
    str      r0, [r1, #0x1d4]         @ 020C5458 d40181e5
    ldr      r0, [sl, #0x8c]          @ 020C545C 8c009ae5
    mov      r1, r4                   @ 020C5460 0410a0e1
    ldr      r0, [r0, #0x94]          @ 020C5464 940090e5
    bl       obj_flags_set            @ 020C5468 05fffeeb
    ldr      r0, [sl, #0x8c]          @ 020C546C 8c009ae5
    mov      r1, r4                   @ 020C5470 0410a0e1
    ldr      r0, [r0, #0xa8]          @ 020C5474 a80090e5
    bl       obj_flags_clear          @ 020C5478 0bfffeeb
    ldr      r0, [sl, #0x8c]          @ 020C547C 8c009ae5
    ldr      r0, [r0, #0x184]         @ 020C5480 840190e5
    cmp      r0, #0                   @ 020C5484 000050e3
    beq      loc_020C5498             @ 020C5488 0200000a
    bl       sub_0208AFC0             @ 020C548C cb16ffeb
    ldr      r0, [sl, #0x8c]          @ 020C5490 8c009ae5
    str      r5, [r0, #0x184]         @ 020C5494 845180e5
loc_020C5498:
    mov      r0, r4                   @ 020C5498 0400a0e1
    bl       sub_0208C1D4             @ 020C549C 4c1bffeb
    mov      r0, sl                   @ 020C54A0 0a00a0e1
    sub      r1, r4, #3               @ 020C54A4 031044e2
    bl       sub_020C3B4C             @ 020C54A8 a7f9ffeb
    b        loc_020C5518             @ 020C54AC 190000ea
loc_020C54B0:
    tst      r6, #1                   @ 020C54B0 010016e3
    bne      loc_020C54C0             @ 020C54B4 0100001a
    cmp      r2, #1                   @ 020C54B8 010052e3
    bne      loc_020C5500             @ 020C54BC 0f00001a
loc_020C54C0:
    add      r0, r1, #0x100           @ 020C54C0 010c81e2
    ldrsh    r2, [r0, #0xea]          @ 020C54C4 fa2ed0e1
    ldrsh    r3, [r0, #0xe8]          @ 020C54C8 f83ed0e1
    add      r0, r2, r2, lsl #2       @ 020C54CC 020182e0
    add      r0, r3, r0               @ 020C54D0 000083e0
    add      r0, r1, r0, lsl #1       @ 020C54D4 800081e0
    add      r0, r0, #0x100           @ 020C54D8 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C54DC f00fd0e1
    cmn      r0, #1                   @ 020C54E0 010070e3
    beq      loc_020C54F4             @ 020C54E4 0200000a
    mov      r0, sl                   @ 020C54E8 0a00a0e1
    bl       sub_020C55F8             @ 020C54EC 410000eb
    b        loc_020C5518             @ 020C54F0 080000ea
loc_020C54F4:
    mov      r0, #3                   @ 020C54F4 0300a0e3
    bl       sub_020B8F60             @ 020C54F8 98ceffeb
    b        loc_020C5518             @ 020C54FC 050000ea
loc_020C5500:
    tst      r6, #0x400               @ 020C5500 010b16e3
    bne      loc_020C5510             @ 020C5504 0100001a
    cmp      r0, #9                   @ 020C5508 090050e3
    bne      loc_020C5518             @ 020C550C 0100001a
loc_020C5510:
    mov      r0, sl                   @ 020C5510 0a00a0e1
    bl       sub_020C56F8             @ 020C5514 770000eb
loc_020C5518:
    ldr      r1, [sl, #0x8c]          @ 020C5518 8c109ae5
    mov      r5, #0                   @ 020C551C 0050a0e3
    add      r0, r1, #0x100           @ 020C5520 010c81e2
    ldrsh    r4, [r0, #0xe8]          @ 020C5524 f84ed0e1
    cmp      r7, r4                   @ 020C5528 040057e1
    ldrsheq  r0, [r0, #0xea]          @ 020C552C fa0ed001
    cmpeq    r8, r0                   @ 020C5530 00005801
    addeq    sp, sp, #0x1c            @ 020C5534 1cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5538 f08fbd08
    add      r3, r1, #0x100           @ 020C553C 013c81e2
    ldrsh    r2, [r3, #0xea]          @ 020C5540 fa2ed3e1
    ldrsh    r0, [r3, #0xee]          @ 020C5544 fe0ed3e1
    ldr      r6, [sl, #0x1c]          @ 020C5548 1c609ae5
    add      r2, r2, r2, lsl #2       @ 020C554C 022182e0
    add      r2, r4, r2               @ 020C5550 022084e0
    lsl      r2, r2, #0x10            @ 020C5554 0228a0e1
    asr      r4, r2, #0x10            @ 020C5558 4248a0e1
    add      r1, r1, r4, lsl #1       @ 020C555C 841081e0
    add      r1, r1, #0x100           @ 020C5560 011c81e2
    ldrsh    sb, [r1, #0xf0]          @ 020C5564 f09fd1e1
    rsb      r1, r6, #1               @ 020C5568 011066e2
    lsl      r1, r1, #0x10            @ 020C556C 0118a0e1
    ldrsh    r3, [r3, #0xec]          @ 020C5570 fc3ed3e1
    ldr      r2, [sl, #0x44]          @ 020C5574 44209ae5
    add      r0, r0, r0, lsl #2       @ 020C5578 000180e0
    add      r0, r3, r0               @ 020C557C 000083e0
    lsl      r6, r0, #0x10            @ 020C5580 0068a0e1
    add      r0, sp, #0xc             @ 020C5584 0c008de2
    str      r5, [sp, #0xc]           @ 020C5588 0c508de5
    strh     sb, [sp, #0x14]          @ 020C558C b491cde1
    strh     sb, [r2]                 @ 020C5590 b090c2e1
    asr      fp, r1, #0x10            @ 020C5594 41b8a0e1
    sub      sb, sp, #0xc             @ 020C5598 0c904de2
    ldm      r0, {r0, r1, r2, r3}     @ 020C559C 0f0090e8
    stm      sb, {r0, r1, r2, r3}     @ 020C55A0 0f0089e8
    mov      r0, fp                   @ 020C55A4 0b00a0e1
    asr      r6, r6, #0x10            @ 020C55A8 4668a0e1
    ldm      sb, {r1, r2, r3}         @ 020C55AC 0e0099e8
    bl       sub_020BBA54             @ 020C55B0 27d9ffeb
    add      r0, r8, r8, lsl #2       @ 020C55B4 080188e0
    add      r0, r7, r0               @ 020C55B8 000087e0
    lsl      r1, r0, #0x10            @ 020C55BC 0018a0e1
    mov      r0, sl                   @ 020C55C0 0a00a0e1
    mov      r2, r4                   @ 020C55C4 0420a0e1
    asr      r1, r1, #0x10            @ 020C55C8 4118a0e1
    bl       sub_020C3568             @ 020C55CC e5f7ffeb
    mov      r0, sl                   @ 020C55D0 0a00a0e1
    bl       sub_020C39C0             @ 020C55D4 f9f8ffeb
    mov      r0, sl                   @ 020C55D8 0a00a0e1
    mov      r1, r6                   @ 020C55DC 0610a0e1
    mov      r2, r4                   @ 020C55E0 0420a0e1
    bl       sub_020C36C0             @ 020C55E4 35f8ffeb
    mov      r0, r5                   @ 020C55E8 0500a0e1
    bl       sub_0208C1D4             @ 020C55EC f81affeb
    add      sp, sp, #0x1c            @ 020C55F0 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C55F4 f08fbde8

@ ======================================================================
@ sub_020C55F8  [arm]  addr=0x020C55F8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8368
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C55F8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020C55F8 f8412de9
    sub      sp, sp, #0x34            @ 020C55FC 34d04de2
    add      r4, sp, #0xc             @ 020C5600 0c408de2
    mov      r8, r0                   @ 020C5604 0080a0e1
    mov      r0, r4                   @ 020C5608 0400a0e1
    bl       sub_020C8368             @ 020C560C 550b00eb
    ldr      r3, [r8, #0x8c]          @ 020C5610 8c3098e5
    add      r0, r3, #0x100           @ 020C5614 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C5618 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C561C f82ed0e1
    add      r0, r1, r1, lsl #2       @ 020C5620 010181e0
    add      r0, r2, r0               @ 020C5624 000082e0
    add      r0, r3, r0, lsl #1       @ 020C5628 800083e0
    add      r0, r0, #0x100           @ 020C562C 010c80e2
    ldrsh    r0, [r0, #0xf0]          @ 020C5630 f00fd0e1
    cmn      r0, #1                   @ 020C5634 010070e3
    addeq    sp, sp, #0x34            @ 020C5638 34d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020C563C f881bd08
    ldr      r7, [r4, r0, lsl #2]     @ 020C5640 007194e7
    mov      r6, #0                   @ 020C5644 0060a0e3
    mov      r5, #1                   @ 020C5648 0150a0e3
    add      r4, sp, #0x24            @ 020C564C 24408de2

@ ======================================================================
@ sub_020C5650  [arm]  addr=0x020C5650 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA43C, sub_020C8144, sub_020C5650, sub_020C651C, sub_020C6660, obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5650:
    .arm
    add      r0, r6, #0xe             @ 020C5650 0e0086e2
    lsl      r0, r0, #1               @ 020C5654 8000a0e1
    bl       sub_020CA43C             @ 020C5658 771300eb
    mov      r2, r0                   @ 020C565C 0020a0e1
    mov      r0, r8                   @ 020C5660 0800a0e1
    mov      r1, r5                   @ 020C5664 0510a0e1
    bl       sub_020C8144             @ 020C5668 b50a00eb
    add      r1, r6, #1               @ 020C566C 011086e2
    add      r2, r4, r6, lsl #2       @ 020C5670 062184e0
    lsl      r1, r1, #0x10            @ 020C5674 0118a0e1
    asr      r6, r1, #0x10            @ 020C5678 4168a0e1
    str      r0, [r2, #4]             @ 020C567C 040082e5
    cmp      r6, #3                   @ 020C5680 030056e3
    blt      sub_020C5650             @ 020C5684 f1ffffba
    add      r0, r7, #0xe             @ 020C5688 0e0087e2
    str      r0, [sp, #0x24]          @ 020C568C 24008de5
    mov      r0, #0x10000             @ 020C5690 0108a0e3
    str      r0, [sp]                 @ 020C5694 00008de5
    mov      r4, #0                   @ 020C5698 0040a0e3
    str      r4, [sp, #4]             @ 020C569C 04408de5
    ldr      r0, [r8, #0x8c]          @ 020C56A0 8c0098e5
    add      r3, sp, #0x28            @ 020C56A4 28308de2
    ldr      r1, [r0, #0x90]          @ 020C56A8 901090e5
    mov      r0, r8                   @ 020C56AC 0800a0e1
    str      r1, [sp, #8]             @ 020C56B0 08108de5
    ldr      r2, [sp, #0x24]          @ 020C56B4 24209de5
    mov      r1, #3                   @ 020C56B8 0310a0e3
    bl       sub_020C651C             @ 020C56BC 960300eb
    ldr      r2, [r8, #0x8c]          @ 020C56C0 8c2098e5
    mov      r0, r4                   @ 020C56C4 0400a0e1
    ldr      r1, [r2, #0x1d4]         @ 020C56C8 d41192e5
    orr      r1, r1, #1               @ 020C56CC 011081e3
    str      r1, [r2, #0x1d4]         @ 020C56D0 d41182e5
    ldr      r1, [r8, #0x8c]          @ 020C56D4 8c1098e5
    ldr      r1, [r1, #0x90]          @ 020C56D8 901091e5
    bl       sub_020C6660             @ 020C56DC df0300eb
    ldr      r0, [r8, #0x8c]          @ 020C56E0 8c0098e5
    mov      r1, #2                   @ 020C56E4 0210a0e3
    ldr      r0, [r0, #0xa8]          @ 020C56E8 a80090e5
    bl       obj_flags_set            @ 020C56EC 64fefeeb
    add      sp, sp, #0x34            @ 020C56F0 34d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020C56F4 f881bde8

@ ======================================================================
@ sub_020C56F8  [arm]  addr=0x020C56F8 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C65D0, sub_020C6660, obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C56F8:
    .arm
    push     {r4, r5, r6, lr}         @ 020C56F8 70402de9
    sub      sp, sp, #0x18            @ 020C56FC 18d04de2
    mov      r4, r0                   @ 020C5700 0040a0e1
    mov      r0, #0x4c                @ 020C5704 4c00a0e3
    bl       #0x226ae7c               @ 020C5708 db9506eb
    str      r0, [sp, #8]             @ 020C570C 08008de5
    mov      r0, #0x4d                @ 020C5710 4d00a0e3
    bl       #0x226ae7c               @ 020C5714 d89506eb
    str      r0, [sp, #0xc]           @ 020C5718 0c008de5
    mov      r0, #0x4e                @ 020C571C 4e00a0e3
    bl       #0x226ae7c               @ 020C5720 d59506eb
    str      r0, [sp, #0x10]          @ 020C5724 10008de5
    mov      r0, #1                   @ 020C5728 0100a0e3
    str      r0, [sp]                 @ 020C572C 00008de5
    mov      r6, #0                   @ 020C5730 0060a0e3
    str      r6, [sp, #4]             @ 020C5734 04608de5
    mov      r5, #2                   @ 020C5738 0250a0e3
    ldr      r2, [sp, #8]             @ 020C573C 08209de5
    mov      r0, r4                   @ 020C5740 0400a0e1
    mov      r1, r5                   @ 020C5744 0510a0e1
    add      r3, sp, #0xc             @ 020C5748 0c308de2
    bl       sub_020C65D0             @ 020C574C 9f0300eb
    ldr      r2, [r4, #0x8c]          @ 020C5750 8c2094e5
    mov      r0, r6                   @ 020C5754 0600a0e1
    ldr      r1, [r2, #0x1d4]         @ 020C5758 d41192e5
    orr      r1, r1, #0x400000        @ 020C575C 011581e3
    str      r1, [r2, #0x1d4]         @ 020C5760 d41182e5
    ldr      r1, [r4, #0x8c]          @ 020C5764 8c1094e5
    ldr      r1, [r1, #0x90]          @ 020C5768 901091e5
    bl       sub_020C6660             @ 020C576C bb0300eb
    ldr      r0, [r4, #0x8c]          @ 020C5770 8c0094e5
    mov      r1, r5                   @ 020C5774 0510a0e1
    ldr      r0, [r0, #0xa8]          @ 020C5778 a80090e5
    bl       obj_flags_set            @ 020C577C 40fefeeb
    add      sp, sp, #0x18            @ 020C5780 18d08de2
    pop      {r4, r5, r6, pc}         @ 020C5784 7080bde8

@ ======================================================================
@ sub_020C5788  [arm]  addr=0x020C5788 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA35C, sub_020C7E50, sub_020CA3B8, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C5788:
    .arm
    push     {r4, r5, r6, lr}         @ 020C5788 70402de9
    sub      sp, sp, #8               @ 020C578C 08d04de2
    mov      r5, #0                   @ 020C5790 0050a0e3
    mov      r6, r0                   @ 020C5794 0060a0e1
    mov      r0, r5                   @ 020C5798 0500a0e1
    bl       sub_020CA35C             @ 020C579C ee1200eb
    mov      r4, #1                   @ 020C57A0 0140a0e3
    mov      r1, r0                   @ 020C57A4 0010a0e1
    mov      r0, r6                   @ 020C57A8 0600a0e1
    mov      r2, r4                   @ 020C57AC 0420a0e1
    bl       sub_020C7E50             @ 020C57B0 a60900eb
    mov      r0, r4                   @ 020C57B4 0400a0e1
    bl       sub_020CA3B8             @ 020C57B8 fe1200eb
    sub      r1, r4, #2               @ 020C57BC 021044e2
    str      r1, [sp]                 @ 020C57C0 00108de5
    str      r1, [sp, #4]             @ 020C57C4 04108de5
    ldr      r1, [r6, #0x20]          @ 020C57C8 201096e5
    ldr      r2, [r6, #0x24]          @ 020C57CC 242096e5
    lsl      r1, r1, #0x10            @ 020C57D0 0118a0e1
    asr      r1, r1, #0x10            @ 020C57D4 4118a0e1
    lsl      r2, r2, #0x10            @ 020C57D8 0228a0e1
    asr      r2, r2, #0x10            @ 020C57DC 4228a0e1
    ldr      r3, [r6, #0x28]          @ 020C57E0 283096e5
    lsl      r3, r3, #0x10            @ 020C57E4 0338a0e1
    asr      r3, r3, #0x10            @ 020C57E8 4338a0e1
    bl       sub_020B802C             @ 020C57EC 0ecaffeb
    mov      r0, #3                   @ 020C57F0 0300a0e3
    bl       resource_ref_acquire     @ 020C57F4 4c0dffeb
    mov      r0, r5                   @ 020C57F8 0500a0e1
    bl       resource_ref_acquire     @ 020C57FC 4a0dffeb
    mov      r0, r4                   @ 020C5800 0400a0e1
    bl       resource_ref_acquire     @ 020C5804 480dffeb

@ ======================================================================
@ sub_020C5808  [arm]  addr=0x020C5808 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA3A8, sub_020B8320, sub_020892D0, sub_020C5808, sub_020C6B4C, thunk_020CA370, sub_020C6D20
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5808:
    .arm
    add      r0, r5, #1               @ 020C5808 010085e2
    bl       thunk_020CA3A8           @ 020C580C e51200eb
    ldr      r2, [r6, #0x28]          @ 020C5810 282096e5
    mov      r1, r0                   @ 020C5814 0010a0e1
    lsl      r0, r2, #0x10            @ 020C5818 0208a0e1
    asr      r0, r0, #0x10            @ 020C581C 4008a0e1
    str      r0, [sp]                 @ 020C5820 00008de5
    ldr      r0, [r6, #0x24]          @ 020C5824 240096e5
    ldr      r4, [r6, #0x8c]          @ 020C5828 8c4096e5
    ldr      r2, [r6, #0x20]          @ 020C582C 202096e5
    sub      r0, r0, #1               @ 020C5830 010040e2
    lsl      r2, r2, #0x10            @ 020C5834 0228a0e1
    lsl      r3, r0, #0x10            @ 020C5838 0038a0e1
    ldr      r0, [r4, r5, lsl #2]     @ 020C583C 050194e7
    asr      r2, r2, #0x10            @ 020C5840 4228a0e1
    asr      r3, r3, #0x10            @ 020C5844 4338a0e1
    bl       sub_020B8320             @ 020C5848 b4caffeb
    ldr      r0, [r6, #0x8c]          @ 020C584C 8c0096e5
    ldr      r0, [r0, r5, lsl #2]     @ 020C5850 050190e7
    bl       sub_020892D0             @ 020C5854 9d0effeb
    add      r0, r5, #1               @ 020C5858 010085e2
    lsl      r0, r0, #0x10            @ 020C585C 0008a0e1
    asr      r5, r0, #0x10            @ 020C5860 4058a0e1
    cmp      r5, #9                   @ 020C5864 090055e3
    blt      sub_020C5808             @ 020C5868 e6ffffba
    mov      r5, #0                   @ 020C586C 0050a0e3
    mov      r0, r6                   @ 020C5870 0600a0e1
    mov      r1, r5                   @ 020C5874 0510a0e1
    bl       sub_020C6B4C             @ 020C5878 b30400eb
    mov      r0, #7                   @ 020C587C 0700a0e3
    bl       thunk_020CA370           @ 020C5880 ba1200eb
    mov      r1, r0                   @ 020C5884 0010a0e1
    mov      r0, r6                   @ 020C5888 0600a0e1
    mov      r2, #0xd                 @ 020C588C 0d20a0e3
    bl       sub_020C6D20             @ 020C5890 220500eb
    mvn      r4, #0                   @ 020C5894 0040e0e3

@ ======================================================================
@ sub_020C5898  [arm]  addr=0x020C5898 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA3CC, sub_020B8DA8, sub_020C5898
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5898:
    .arm
    mov      r0, r5                   @ 020C5898 0500a0e1
    bl       sub_020CA3CC             @ 020C589C ca1200eb
    str      r4, [sp]                 @ 020C58A0 00408de5
    ldr      r1, [r6, #0x20]          @ 020C58A4 201096e5
    ldr      r2, [r6, #0x2c]          @ 020C58A8 2c2096e5
    lsl      r1, r1, #0x10            @ 020C58AC 0118a0e1
    lsl      r2, r2, #0x10            @ 020C58B0 0228a0e1
    mov      r3, r4                   @ 020C58B4 0430a0e1
    asr      r1, r1, #0x10            @ 020C58B8 4118a0e1
    asr      r2, r2, #0x10            @ 020C58BC 4228a0e1
    bl       sub_020B8DA8             @ 020C58C0 38cdffeb
    add      r1, r5, #1               @ 020C58C4 011085e2
    ldr      r2, [r6, #0x8c]          @ 020C58C8 8c2096e5
    lsl      r1, r1, #0x10            @ 020C58CC 0118a0e1
    add      r2, r2, r5, lsl #2       @ 020C58D0 052182e0
    asr      r5, r1, #0x10            @ 020C58D4 4158a0e1
    str      r0, [r2, #0xf4]          @ 020C58D8 f40082e5
    cmp      r5, #9                   @ 020C58DC 090055e3
    blt      sub_020C5898             @ 020C58E0 ecffffba
    mov      r5, #0                   @ 020C58E4 0050a0e3
    mov      r4, r5                   @ 020C58E8 0540a0e1

@ ======================================================================
@ sub_020C58EC  [arm]  addr=0x020C58EC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA3E0, sub_020B8E74, sub_020C58EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C58EC:
    .arm
    mov      r0, r5                   @ 020C58EC 0500a0e1
    bl       sub_020CA3E0             @ 020C58F0 ba1200eb
    ldr      r1, [r6, #0x20]          @ 020C58F4 201096e5
    ldr      r2, [r6, #0x2c]          @ 020C58F8 2c2096e5
    lsl      r1, r1, #0x10            @ 020C58FC 0118a0e1
    lsl      r2, r2, #0x10            @ 020C5900 0228a0e1
    mov      r3, r4                   @ 020C5904 0430a0e1
    asr      r1, r1, #0x10            @ 020C5908 4118a0e1
    asr      r2, r2, #0x10            @ 020C590C 4228a0e1
    bl       sub_020B8E74             @ 020C5910 57cdffeb
    add      r1, r5, #1               @ 020C5914 011085e2
    ldr      r2, [r6, #0x8c]          @ 020C5918 8c2096e5
    lsl      r1, r1, #0x10            @ 020C591C 0118a0e1
    add      r2, r2, r5, lsl #2       @ 020C5920 052182e0
    asr      r5, r1, #0x10            @ 020C5924 4158a0e1
    str      r0, [r2, #0x124]         @ 020C5928 240182e5
    cmp      r5, #6                   @ 020C592C 060055e3
    blt      sub_020C58EC             @ 020C5930 edffffba

@ ======================================================================
@ sub_020C5934  [arm]  addr=0x020C5934 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C5A5C, sub_020C5934
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5934:
    .arm
    mov      r0, r6                   @ 020C5934 0600a0e1
    mov      r1, r4                   @ 020C5938 0410a0e1
    bl       sub_020C5A5C             @ 020C593C 460000eb
    add      r0, r4, #1               @ 020C5940 010084e2
    lsl      r0, r0, #0x10            @ 020C5944 0008a0e1
    asr      r4, r0, #0x10            @ 020C5948 4048a0e1
    cmp      r4, #3                   @ 020C594C 030054e3
    blt      sub_020C5934             @ 020C5950 f7ffffba
    mov      r4, #0                   @ 020C5954 0040a0e3

@ ======================================================================
@ format_020C5958  [arm]  addr=0x020C5958 size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020C5C80, format_020C5958, format_020B38FC, sub_020C5DBC
@   - Called from 1 known site(s)
@ ======================================================================
format_020C5958:
    .arm
    add      r0, r4, #3               @ 020C5958 030084e2
    lsl      r1, r0, #0x10            @ 020C595C 0018a0e1
    mov      r0, r6                   @ 020C5960 0600a0e1
    asr      r1, r1, #0x10            @ 020C5964 4118a0e1
    bl       sub_020C5C80             @ 020C5968 c40000eb
    add      r0, r4, #1               @ 020C596C 010084e2
    lsl      r0, r0, #0x10            @ 020C5970 0008a0e1
    asr      r4, r0, #0x10            @ 020C5974 4048a0e1
    cmp      r4, #3                   @ 020C5978 030054e3
    blt      format_020C5958          @ 020C597C f5ffffba
    bl       format_020B38FC          @ 020C5980 ddb7ffeb
    mov      r0, r6                   @ 020C5984 0600a0e1
    bl       sub_020C5DBC             @ 020C5988 0b0100eb
    add      sp, sp, #8               @ 020C598C 08d08de2
    pop      {r4, r5, r6, pc}         @ 020C5990 7080bde8
    .word    0xE59FC000          @ 020C5994
    .word    0xE12FFF1C          @ 020C5998
    .word    0x02079140          @ 020C599C | func pointer -> task_get_current

