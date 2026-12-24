@ FILE 005_display_0225A73C.s  addr=0x0225A73C-0x0225E900  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0225A73C  [arm]  addr=0x0225A73C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225A73C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0225A73C f8432de9
    ldr      sb, [pc, #0x64]          @ 0225A740 64909fe5
    mov      r8, r0                   @ 0225A744 0080a0e1
    mov      r6, #0                   @ 0225A748 0060a0e3
    mov      r5, #0xb8                @ 0225A74C b850a0e3
    mov      r4, #4                   @ 0225A750 0440a0e3

@ ======================================================================
@ sub_0225A754  [arm]  addr=0x0225A754 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A754, sub_0225C7D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A754:
    .arm
    ldr      r0, [sb]                 @ 0225A754 000099e5
    mov      r1, r5                   @ 0225A758 0510a0e1
    mov      r2, r4                   @ 0225A75C 0420a0e1
    bl       heap_alloc               @ 0225A760 d937f7eb
    movs     r7, r0                   @ 0225A764 0070b0e1
    beq      loc_0225A770             @ 0225A768 0000000a
    bl       alloc_count_inc          @ 0225A76C 697ef8eb
loc_0225A770:
    ldr      r0, [r8, #0x58]          @ 0225A770 580098e5
    add      r0, r0, r6, lsl #2       @ 0225A774 060180e0
    add      r6, r6, #1               @ 0225A778 016086e2
    str      r7, [r0, #0x44]          @ 0225A77C 447080e5
    cmp      r6, #3                   @ 0225A780 030056e3
    blt      sub_0225A754             @ 0225A784 f2ffffba
    ldr      r1, [r8, #0x58]          @ 0225A788 581098e5
    ldr      r0, [pc, #0x1c]          @ 0225A78C 1c009fe5 | ptr 0x022628B0
    ldr      r1, [r1, #0x44]          @ 0225A790 441091e5
    bl       sub_0225C7D8             @ 0225A794 0f0800eb
    ldr      r1, [r8, #0x58]          @ 0225A798 581098e5
    ldr      r0, [pc, #0x10]          @ 0225A79C 10009fe5 | ptr 0x02262880
    ldr      r1, [r1, #0x48]          @ 0225A7A0 481091e5
    bl       sub_0225C7D8             @ 0225A7A4 0b0800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225A7A8 f883bde8
    .word    0x02173614          @ 0225A7AC
    .word    0x022628B0          @ 0225A7B0
    .word    0x02262880          @ 0225A7B4

@ ======================================================================
@ sub_0225A7B8  [arm]  addr=0x0225A7B8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A7B8:
    .arm
    push     {r4, r5, r6, lr}         @ 0225A7B8 70402de9
    mov      r5, #0                   @ 0225A7BC 0050a0e3
    mov      r6, r0                   @ 0225A7C0 0060a0e1
    mov      r4, r5                   @ 0225A7C4 0540a0e1

@ ======================================================================
@ sub_0225A7C8  [arm]  addr=0x0225A7C8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C888, sub_0225A7C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A7C8:
    .arm
    ldr      r0, [r6, #0x58]          @ 0225A7C8 580096e5
    add      r0, r0, r4, lsl #2       @ 0225A7CC 040180e0
    ldr      r0, [r0, #0x44]          @ 0225A7D0 440090e5
    bl       sub_0225C888             @ 0225A7D4 2b0800eb
    cmp      r0, #0                   @ 0225A7D8 000050e3
    add      r4, r4, #1               @ 0225A7DC 014084e2
    addne    r5, r5, #1               @ 0225A7E0 01508512
    cmp      r4, #2                   @ 0225A7E4 020054e3
    blt      sub_0225A7C8             @ 0225A7E8 f6ffffba
    mov      r0, #1                   @ 0225A7EC 0100a0e3
    cmp      r5, #0                   @ 0225A7F0 000055e3
    moveq    r0, #0                   @ 0225A7F4 0000a003
    pop      {r4, r5, r6, pc}         @ 0225A7F8 7080bde8

@ ======================================================================
@ sub_0225A7FC  [arm]  addr=0x0225A7FC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A7FC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225A7FC f8402de9
    ldr      r4, [pc, #0x38]          @ 0225A800 38409fe5
    mov      r7, r0                   @ 0225A804 0070a0e1
    mov      r5, #0                   @ 0225A808 0050a0e3

@ ======================================================================
@ sub_0225A80C  [arm]  addr=0x0225A80C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A80C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A80C:
    .arm
    ldr      r0, [r7, #0x58]          @ 0225A80C 580097e5
    add      r0, r0, r5, lsl #2       @ 0225A810 050180e0
    ldr      r6, [r0, #0x44]          @ 0225A814 446090e5
    cmp      r6, #0                   @ 0225A818 000056e3
    beq      loc_0225A824             @ 0225A81C 0000000a
    bl       alloc_count_dec          @ 0225A820 427ef8eb
loc_0225A824:
    ldr      r0, [r4]                 @ 0225A824 000094e5
    mov      r1, r6                   @ 0225A828 0610a0e1
    bl       heap_free                @ 0225A82C b237f7eb
    add      r5, r5, #1               @ 0225A830 015085e2
    cmp      r5, #3                   @ 0225A834 030055e3
    blt      sub_0225A80C             @ 0225A838 f3ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0225A83C f880bde8
    .word    0x02173614          @ 0225A840

@ ======================================================================
@ sub_0225A844  [arm]  addr=0x0225A844 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A844:
    .arm
    push     {r4, r5, r6, lr}         @ 0225A844 70402de9
    mov      r4, r0                   @ 0225A848 0040a0e1
    mov      r6, #0                   @ 0225A84C 0060a0e3
    mvn      r5, #0                   @ 0225A850 0050e0e3

@ ======================================================================
@ sub_0225A854  [arm]  addr=0x0225A854 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A854
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A854:
    .arm
    ldr      r0, [r4, #0x58]          @ 0225A854 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A858 060180e0
    ldr      r0, [r0, #0x14]          @ 0225A85C 140090e5
    cmp      r0, r5                   @ 0225A860 050050e1
    beq      loc_0225A878             @ 0225A864 0300000a
    bl       sub_02084DA4             @ 0225A868 4da9f8eb
    ldr      r0, [r4, #0x58]          @ 0225A86C 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A870 060180e0
    str      r5, [r0, #0x14]          @ 0225A874 145080e5
loc_0225A878:
    add      r6, r6, #1               @ 0225A878 016086e2
    cmp      r6, #3                   @ 0225A87C 030056e3
    blt      sub_0225A854             @ 0225A880 f3ffffba
    mov      r6, #0                   @ 0225A884 0060a0e3
    mvn      r5, #0                   @ 0225A888 0050e0e3

@ ======================================================================
@ sub_0225A88C  [arm]  addr=0x0225A88C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A88C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A88C:
    .arm
    ldr      r0, [r4, #0x58]          @ 0225A88C 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A890 060180e0
    ldr      r0, [r0, #0x20]          @ 0225A894 200090e5
    cmp      r0, r5                   @ 0225A898 050050e1
    beq      loc_0225A8B0             @ 0225A89C 0300000a
    bl       sub_02084DA4             @ 0225A8A0 3fa9f8eb
    ldr      r0, [r4, #0x58]          @ 0225A8A4 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A8A8 060180e0
    str      r5, [r0, #0x20]          @ 0225A8AC 205080e5
loc_0225A8B0:
    add      r6, r6, #1               @ 0225A8B0 016086e2
    cmp      r6, #3                   @ 0225A8B4 030056e3
    blt      sub_0225A88C             @ 0225A8B8 f3ffffba
    mov      r6, #0                   @ 0225A8BC 0060a0e3
    mvn      r5, #0                   @ 0225A8C0 0050e0e3

@ ======================================================================
@ sub_0225A8C4  [arm]  addr=0x0225A8C4 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A8C4, sub_0225A7FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A8C4:
    .arm
    ldr      r0, [r4, #0x58]          @ 0225A8C4 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A8C8 060180e0
    ldr      r0, [r0, #0x2c]          @ 0225A8CC 2c0090e5
    cmp      r0, r5                   @ 0225A8D0 050050e1
    beq      loc_0225A8E8             @ 0225A8D4 0300000a
    bl       sub_02084DA4             @ 0225A8D8 31a9f8eb
    ldr      r0, [r4, #0x58]          @ 0225A8DC 580094e5
    add      r0, r0, r6, lsl #2       @ 0225A8E0 060180e0
    str      r5, [r0, #0x2c]          @ 0225A8E4 2c5080e5
loc_0225A8E8:
    add      r6, r6, #1               @ 0225A8E8 016086e2
    cmp      r6, #6                   @ 0225A8EC 060056e3
    blt      sub_0225A8C4             @ 0225A8F0 f3ffffba
    mov      r0, r4                   @ 0225A8F4 0400a0e1
    bl       sub_0225A7FC             @ 0225A8F8 bfffffeb
    mov      r0, #0x6d                @ 0225A8FC 6d00a0e3
    bl       thunk_02088148           @ 0225A900 10b6f8eb
    pop      {r4, r5, r6, pc}         @ 0225A904 7080bde8

@ ======================================================================
@ sub_0225A908  [arm]  addr=0x0225A908 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225A908:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225A908 f84f2de9
    sub      sp, sp, #0x40            @ 0225A90C 40d04de2
    ldr      r7, [pc, #0xac]          @ 0225A910 ac709fe5 | ptr 0x02260AD0
    add      r5, sp, #0x28            @ 0225A914 28508de2
    mov      r4, r1                   @ 0225A918 0140a0e1
    mov      sb, r0                   @ 0225A91C 0090a0e1
    mov      r6, r5                   @ 0225A920 0560a0e1
    ldm      r7!, {r0, r1, r2, r3}    @ 0225A924 0f00b7e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225A928 0f00a5e8
    ldm      r7, {r0, r1}             @ 0225A92C 030097e8
    ldr      fp, [pc, #0x90]          @ 0225A930 90b09fe5 | ptr 0x02260AE8
    stm      r5, {r0, r1}             @ 0225A934 030085e8
    add      sl, sp, #0x10            @ 0225A938 10a08de2
    mov      r5, sl                   @ 0225A93C 0a50a0e1
    ldm      fp!, {r0, r1, r2, r3}    @ 0225A940 0f00bbe8
    stm      sl!, {r0, r1, r2, r3}    @ 0225A944 0f00aae8
    ldm      fp, {r0, r1}             @ 0225A948 03009be8
    stm      sl, {r0, r1}             @ 0225A94C 03008ae8
    mov      r7, #0                   @ 0225A950 0070a0e3
    and      r8, r4, #1               @ 0225A954 018004e2
    str      r4, [sb, #0x3c]          @ 0225A958 3c4089e5
    sub      r4, sp, #0xc             @ 0225A95C 0c404de2
    mov      fp, #0x3c                @ 0225A960 3cb0a0e3
    mov      sl, #0x44                @ 0225A964 44a0a0e3

@ ======================================================================
@ sub_0225A968  [arm]  addr=0x0225A968 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225A968
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225A968:
    .arm
    mul      r1, r7, sl               @ 0225A968 970a01e0
    ldr      r2, [sb, #0x38]          @ 0225A96C 382099e5
    rsb      r0, r7, r7, lsl #3       @ 0225A970 870167e0
    str      r0, [r2, r1]             @ 0225A974 010082e7
    add      r0, r2, r1               @ 0225A978 010082e0
    add      r0, r0, #0x14            @ 0225A97C 140080e2
    mov      lr, r5                   @ 0225A980 05e0a0e1
    cmp      r8, #0                   @ 0225A984 000058e3
    moveq    lr, r6                   @ 0225A988 06e0a001
    str      r0, [sp, #0xc]           @ 0225A98C 0c008de5
    mov      ip, r4                   @ 0225A990 04c0a0e1
    ldm      lr!, {r0, r1, r2, r3}    @ 0225A994 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0225A998 0f00ace8
    ldm      lr, {r0, r1}             @ 0225A99C 03009ee8
    stm      ip, {r0, r1}             @ 0225A9A0 03008ce8
    mov      r0, fp                   @ 0225A9A4 0b00a0e1
    ldm      r4, {r1, r2, r3}         @ 0225A9A8 0e0094e8
    bl       sub_02097930             @ 0225A9AC dff3f8eb
    add      r7, r7, #1               @ 0225A9B0 017087e2
    cmp      r7, #4                   @ 0225A9B4 040057e3
    blt      sub_0225A968             @ 0225A9B8 eaffffba
    add      sp, sp, #0x40            @ 0225A9BC 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225A9C0 f88fbde8
    .word    0x02260AD0          @ 0225A9C4
    .word    0x02260AE8          @ 0225A9C8

@ ======================================================================
@ sub_0225A9CC  [arm]  addr=0x0225A9CC size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225A9CC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225A9CC f04f2de9
    sub      sp, sp, #0x14            @ 0225A9D0 14d04de2
    mov      fp, r0                   @ 0225A9D4 00b0a0e1
    mov      r2, #0                   @ 0225A9D8 0020a0e3
    mov      r4, r1                   @ 0225A9DC 0140a0e1
    mov      r1, r2                   @ 0225A9E0 0210a0e1
    ldr      r0, [fp, #0x5c]          @ 0225A9E4 5c009be5
    str      r2, [sp, #0x10]          @ 0225A9E8 10208de5
    str      r1, [sp, #0xc]           @ 0225A9EC 0c108de5
    bl       sub_0208D6EC             @ 0225A9F0 3dcbf8eb
    mov      r7, r0                   @ 0225A9F4 0070a0e1
    and      r0, r4, #8               @ 0225A9F8 080004e2
    str      r0, [sp, #8]             @ 0225A9FC 08008de5
    and      r0, r4, #0x100           @ 0225AA00 010c04e2
    str      r0, [sp, #4]             @ 0225AA04 04008de5
    and      r0, r4, #0x200           @ 0225AA08 020c04e2
    ldr      r5, [sp, #0x10]          @ 0225AA0C 10509de5
    and      r8, r4, #0x400           @ 0225AA10 018b04e2
    str      r0, [sp]                 @ 0225AA14 00008de5

@ ======================================================================
@ sub_0225AA18  [arm]  addr=0x0225AA18 size=0xEC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225AC0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AA18:
    .arm
    ldr      r1, [fp, #0x38]          @ 0225AA18 38109be5
    mov      r0, #0x44                @ 0225AA1C 4400a0e3
    mla      r6, r5, r0, r1           @ 0225AA20 951026e0
    ldr      r0, [sp, #8]             @ 0225AA24 08009de5
    cmp      r0, #0                   @ 0225AA28 000050e3
    beq      loc_0225AAD0             @ 0225AA2C 2700000a
    ldr      r0, [r6]                 @ 0225AA30 000096e5
    cmp      r0, #0                   @ 0225AA34 000050e3
    subgt    r0, r0, #1               @ 0225AA38 010040c2
    strgt    r0, [r6]                 @ 0225AA3C 000086c5
    bgt      loc_0225AAD0             @ 0225AA40 220000ca
    bne      loc_0225AA78             @ 0225AA44 0b00001a
    ldr      r0, [sp, #4]             @ 0225AA48 04009de5
    cmp      r0, #0                   @ 0225AA4C 000050e3
    bne      loc_0225AA70             @ 0225AA50 0600001a
    cmp      r8, #0                   @ 0225AA54 000058e3
    beq      loc_0225AA68             @ 0225AA58 0200000a
    beq      loc_0225AA70             @ 0225AA5C 0300000a
    cmp      r5, #3                   @ 0225AA60 030055e3
    bne      loc_0225AA70             @ 0225AA64 0100001a
loc_0225AA68:
    mov      r0, #9                   @ 0225AA68 0900a0e3
    bl       sub_0208C1D4             @ 0225AA6C d8c5f8eb
loc_0225AA70:
    mvn      r0, #0                   @ 0225AA70 0000e0e3
    str      r0, [r6]                 @ 0225AA74 000086e5
loc_0225AA78:
    add      r0, r6, #0x14            @ 0225AA78 140086e2
    bl       sub_02097A24             @ 0225AA7C e8f3f8eb
    cmp      r0, #0                   @ 0225AA80 000050e3
    bne      loc_0225AAD0             @ 0225AA84 1100001a
    ldr      r0, [r6]                 @ 0225AA88 000096e5
    cmn      r0, #1                   @ 0225AA8C 010070e3
    bne      loc_0225AAC4             @ 0225AA90 0b00001a
    ldr      r0, [sp]                 @ 0225AA94 00009de5
    cmp      r0, #0                   @ 0225AA98 000050e3
    bne      loc_0225AABC             @ 0225AA9C 0600001a
    cmp      r8, #0                   @ 0225AAA0 000058e3
    beq      loc_0225AAB4             @ 0225AAA4 0200000a
    beq      loc_0225AABC             @ 0225AAA8 0300000a
    cmp      r5, #3                   @ 0225AAAC 030055e3
    bne      loc_0225AABC             @ 0225AAB0 0100001a
loc_0225AAB4:
    ldr      r0, [pc, #0xf8]          @ 0225AAB4 f8009fe5
    bl       sub_0208C1D4             @ 0225AAB8 c5c5f8eb
loc_0225AABC:
    mvn      r0, #1                   @ 0225AABC 0100e0e3
    str      r0, [r6]                 @ 0225AAC0 000086e5
loc_0225AAC4:
    ldr      r0, [sp, #0x10]          @ 0225AAC4 10009de5
    add      r0, r0, #1               @ 0225AAC8 010080e2
    str      r0, [sp, #0x10]          @ 0225AACC 10008de5
loc_0225AAD0:
    ldr      r0, [fp, #0x3c]          @ 0225AAD0 3c009be5
    tst      r0, #4                   @ 0225AAD4 040010e3
    beq      loc_0225AB20             @ 0225AAD8 1000000a
    cmp      r5, #3                   @ 0225AADC 030055e3
    bne      loc_0225AB00             @ 0225AAE0 0600001a
    ldr      r1, [r6, #0x34]          @ 0225AAE4 341096e5
    ldr      r2, [r6, #0x38]          @ 0225AAE8 382096e5
    mov      r0, fp                   @ 0225AAEC 0b00a0e1
    rsb      r1, r1, #0               @ 0225AAF0 001061e2
    rsb      r2, r2, #0               @ 0225AAF4 002062e2
    mov      r3, #1                   @ 0225AAF8 0130a0e3
    bl       sub_0225AC0C             @ 0225AAFC 420000eb
loc_0225AB00:
    mov      r2, #1                   @ 0225AB00 0120a0e3

@ ======================================================================
@ sub_0225AB04  [arm]  addr=0x0225AB04 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB04
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB04:
    .arm
    ldr      r1, [r6, #0x34]          @ 0225AB04 341096e5
    add      r0, r7, r2, lsl #1       @ 0225AB08 820087e0
    add      r2, r2, #1               @ 0225AB0C 012082e2
    strh     r1, [r0, #-2]            @ 0225AB10 b21040e1
    cmp      r2, #0xc0                @ 0225AB14 c00052e3
    blt      sub_0225AB04             @ 0225AB18 f9ffffba
    b        loc_0225AB84             @ 0225AB1C 180000ea
loc_0225AB20:
    lsl      sb, r5, #5               @ 0225AB20 8592a0e1
    mov      sl, #0                   @ 0225AB24 00a0a0e3
    mvn      r4, #0                   @ 0225AB28 0040e0e3

@ ======================================================================
@ sub_0225AB2C  [arm]  addr=0x0225AB2C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB2C:
    .arm
    add      r0, r6, sl, lsl #2       @ 0225AB2C 0a0186e0
    ldr      r0, [r0, #8]             @ 0225AB30 080090e5
    cmp      r0, r4                   @ 0225AB34 040050e1
    beq      loc_0225AB58             @ 0225AB38 0600000a
    ldr      r1, [r6, #0x34]          @ 0225AB3C 341096e5
    ldr      r2, [r6, #0x38]          @ 0225AB40 382096e5
    rsb      r1, r1, #0xa0            @ 0225AB44 a01061e2
    add      r1, r1, sl, lsl #3       @ 0225AB48 8a1181e0
    rsb      r2, r2, #0x19            @ 0225AB4C 192062e2
    add      r2, r2, sb               @ 0225AB50 092082e0
    bl       sub_02084E64             @ 0225AB54 c2a8f8eb
loc_0225AB58:
    add      sl, sl, #1               @ 0225AB58 01a08ae2
    cmp      sl, #3                   @ 0225AB5C 03005ae3
    blt      sub_0225AB2C             @ 0225AB60 f1ffffba
    mov      r3, #0                   @ 0225AB64 0030a0e3
    add      r1, r7, sb, lsl #1       @ 0225AB68 891087e0

@ ======================================================================
@ sub_0225AB6C  [arm]  addr=0x0225AB6C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AB6C, sub_0225AA18
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AB6C:
    .arm
    ldr      r2, [r6, #0x34]          @ 0225AB6C 342096e5
    add      r0, r1, r3, lsl #1       @ 0225AB70 830081e0
    strh     r2, [r0, #0x2e]          @ 0225AB74 be22c0e1
    add      r3, r3, #1               @ 0225AB78 013083e2
    cmp      r3, #0x20                @ 0225AB7C 200053e3
    blt      sub_0225AB6C             @ 0225AB80 f9ffffba
loc_0225AB84:
    add      r5, r5, #1               @ 0225AB84 015085e2
    cmp      r5, #4                   @ 0225AB88 040055e3
    blt      sub_0225AA18             @ 0225AB8C a1ffffba
    ldr      r0, [fp, #0x5c]          @ 0225AB90 5c009be5
    bl       sub_0208D72C             @ 0225AB94 e4caf8eb
    ldr      r0, [sp, #0x10]          @ 0225AB98 10009de5
    cmp      r0, #4                   @ 0225AB9C 040050e3
    moveq    r0, #1                   @ 0225ABA0 0100a003
    streq    r0, [sp, #0xc]           @ 0225ABA4 0c008d05
    ldr      r0, [sp, #0xc]           @ 0225ABA8 0c009de5
    add      sp, sp, #0x14            @ 0225ABAC 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225ABB0 f08fbde8
    .word    0x00000106          @ 0225ABB4

@ ======================================================================
@ sub_0225ABB8  [arm]  addr=0x0225ABB8 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ABB8:
    .arm
    ldr      r3, [r0, #0x58]          @ 0225ABB8 583090e5
    ldr      r1, [r3, #8]             @ 0225ABBC 081093e5
    ldr      r2, [r3, #0xc]           @ 0225ABC0 0c2093e5
    cmp      r2, r1                   @ 0225ABC4 010052e1
    moveq    r0, #1                   @ 0225ABC8 0100a003
    bxeq     lr                       @ 0225ABCC 1eff2f01
    bge      loc_0225AC04             @ 0225ABD0 0b0000aa
    ldr      r1, [r3, #0x10]          @ 0225ABD4 101093e5
    add      r1, r2, r1               @ 0225ABD8 011082e0
    str      r1, [r3, #0xc]           @ 0225ABDC 0c1083e5
    ldr      r2, [r0, #0x58]          @ 0225ABE0 582090e5
    ldr      r1, [r2, #8]             @ 0225ABE4 081092e5
    ldr      r0, [r2, #0xc]           @ 0225ABE8 0c0092e5
    cmp      r0, r1                   @ 0225ABEC 010050e1
    strgt    r1, [r2, #0xc]           @ 0225ABF0 0c1082c5
    bgt      loc_0225AC04             @ 0225ABF4 020000ca
    cmp      r0, #0                   @ 0225ABF8 000050e3
    movlt    r0, #0                   @ 0225ABFC 0000a0b3
    strlt    r0, [r2, #0xc]           @ 0225AC00 0c0082b5
    .thumb
loc_0225AC04:
    movs     r0, r0                   @ 0225AC04 0000
    b        loc_0225B34A             @ 0225AC06 a0e3
    .word    0xE12FFF1E          @ 0225AC08

@ ======================================================================
@ sub_0225AC0C  [arm]  addr=0x0225AC0C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AEEC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225AC0C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225AC0C f04f2de9
    sub      sp, sp, #0xc             @ 0225AC10 0cd04de2
    mov      sl, r0                   @ 0225AC14 00a0a0e1
    ldr      r0, [sl, #0x58]          @ 0225AC18 58009ae5
    mov      r4, r1                   @ 0225AC1C 0140a0e1
    add      r6, sp, #0               @ 0225AC20 00608de2
    mov      sb, r2                   @ 0225AC24 0290a0e1
    ldr      r0, [r0, #0xc]           @ 0225AC28 0c0090e5
    mov      r2, r6                   @ 0225AC2C 0620a0e1
    mov      r1, #6                   @ 0225AC30 0610a0e3
    mov      r8, r3                   @ 0225AC34 0380a0e1
    bl       sub_0225AEEC             @ 0225AC38 ab0000eb
    add      r5, r4, #0x91            @ 0225AC3C 915084e2
    mov      r7, #0                   @ 0225AC40 0070a0e3
    mov      fp, #2                   @ 0225AC44 02b0a0e3
    mvn      r4, #0                   @ 0225AC48 0040e0e3

@ ======================================================================
@ sub_0225AC4C  [arm]  addr=0x0225AC4C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AC4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AC4C:
    .arm
    ldr      r0, [sl, #0x58]          @ 0225AC4C 58009ae5
    add      r0, r0, r7, lsl #2       @ 0225AC50 070180e0
    ldr      r0, [r0, #0x2c]          @ 0225AC54 2c0090e5
    cmp      r0, r4                   @ 0225AC58 040050e1
    beq      loc_0225ACB8             @ 0225AC5C 1500000a
    lsl      r1, r7, #1               @ 0225AC60 8710a0e1
    ldrsh    r1, [r6, r1]             @ 0225AC64 f11096e1
    cmp      r1, r4                   @ 0225AC68 040051e1
    cmpne    r8, #0                   @ 0225AC6C 00005813
    beq      loc_0225ACB0             @ 0225AC70 0e00000a
    mov      r1, fp                   @ 0225AC74 0b10a0e1
    bl       sub_020850AC             @ 0225AC78 0ba9f8eb
    ldr      r0, [sl, #0x58]          @ 0225AC7C 58009ae5
    lsl      r1, r7, #1               @ 0225AC80 8710a0e1
    add      r0, r0, r7, lsl #2       @ 0225AC84 070180e0
    ldr      r0, [r0, #0x2c]          @ 0225AC88 2c0090e5
    ldrsh    r1, [r6, r1]             @ 0225AC8C f11096e1
    bl       sub_02084F00             @ 0225AC90 9aa8f8eb
    ldr      r0, [sl, #0x58]          @ 0225AC94 58009ae5
    add      r1, r5, r7, lsl #4       @ 0225AC98 071285e0
    add      r0, r0, r7, lsl #2       @ 0225AC9C 070180e0
    ldr      r0, [r0, #0x2c]          @ 0225ACA0 2c0090e5
    add      r2, sb, #0x8c            @ 0225ACA4 8c2089e2
    bl       sub_02084E64             @ 0225ACA8 6da8f8eb
    b        loc_0225ACB8             @ 0225ACAC 010000ea
loc_0225ACB0:
    mov      r1, #2                   @ 0225ACB0 0210a0e3
    bl       sub_02085084             @ 0225ACB4 f2a8f8eb
loc_0225ACB8:
    add      r7, r7, #1               @ 0225ACB8 017087e2
    cmp      r7, #6                   @ 0225ACBC 060057e3
    blt      sub_0225AC4C             @ 0225ACC0 e1ffffba
    add      sp, sp, #0xc             @ 0225ACC4 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225ACC8 f08fbde8

@ ======================================================================
@ sub_0225ACCC  [arm]  addr=0x0225ACCC size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ACCC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225ACCC f84f2de9
    mov      fp, #2                   @ 0225ACD0 02b0a0e3
    mov      sl, r0                   @ 0225ACD4 00a0a0e1
    mov      sb, r2                   @ 0225ACD8 0290a0e1
    mov      r8, r3                   @ 0225ACDC 0380a0e1
    mov      r7, #0                   @ 0225ACE0 0070a0e3
    add      r5, r1, #0xc1            @ 0225ACE4 c15081e2
    mov      r6, fp                   @ 0225ACE8 0b60a0e1
    mvn      r4, #0                   @ 0225ACEC 0040e0e3

@ ======================================================================
@ sub_0225ACF0  [arm]  addr=0x0225ACF0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225ACF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ACF0:
    .arm
    ldr      r0, [sl, #0x58]          @ 0225ACF0 58009ae5
    add      r0, r0, r7, lsl #2       @ 0225ACF4 070180e0
    ldr      r0, [r0, #0x14]          @ 0225ACF8 140090e5
    cmp      r0, r4                   @ 0225ACFC 040050e1
    beq      loc_0225AD38             @ 0225AD00 0c00000a
    cmp      r8, #0                   @ 0225AD04 000058e3
    beq      loc_0225AD30             @ 0225AD08 0800000a
    mov      r1, r6                   @ 0225AD0C 0610a0e1
    bl       sub_020850AC             @ 0225AD10 e5a8f8eb
    ldr      r0, [sl, #0x58]          @ 0225AD14 58009ae5
    add      r1, r5, r7, lsl #4       @ 0225AD18 071285e0
    add      r0, r0, r7, lsl #2       @ 0225AD1C 070180e0
    ldr      r0, [r0, #0x14]          @ 0225AD20 140090e5
    add      r2, sb, #0x34            @ 0225AD24 342089e2
    bl       sub_02084E64             @ 0225AD28 4da8f8eb
    b        loc_0225AD38             @ 0225AD2C 010000ea
loc_0225AD30:
    mov      r1, fp                   @ 0225AD30 0b10a0e1
    bl       sub_02085084             @ 0225AD34 d2a8f8eb
loc_0225AD38:
    add      r7, r7, #1               @ 0225AD38 017087e2
    cmp      r7, #3                   @ 0225AD3C 030057e3
    blt      sub_0225ACF0             @ 0225AD40 eaffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225AD44 f88fbde8

@ ======================================================================
@ sub_0225AD48  [arm]  addr=0x0225AD48 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AD48:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225AD48 f84f2de9
    mov      fp, #2                   @ 0225AD4C 02b0a0e3
    mov      sl, r0                   @ 0225AD50 00a0a0e1
    mov      sb, r2                   @ 0225AD54 0290a0e1
    mov      r8, r3                   @ 0225AD58 0380a0e1
    mov      r7, #0                   @ 0225AD5C 0070a0e3
    add      r5, r1, #0xc1            @ 0225AD60 c15081e2
    mov      r6, fp                   @ 0225AD64 0b60a0e1
    mvn      r4, #0                   @ 0225AD68 0040e0e3

@ ======================================================================
@ sub_0225AD6C  [arm]  addr=0x0225AD6C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AD6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AD6C:
    .arm
    ldr      r0, [sl, #0x58]          @ 0225AD6C 58009ae5
    add      r0, r0, r7, lsl #2       @ 0225AD70 070180e0
    ldr      r0, [r0, #0x20]          @ 0225AD74 200090e5
    cmp      r0, r4                   @ 0225AD78 040050e1
    beq      loc_0225ADB4             @ 0225AD7C 0c00000a
    cmp      r8, #0                   @ 0225AD80 000058e3
    beq      loc_0225ADAC             @ 0225AD84 0800000a
    mov      r1, r6                   @ 0225AD88 0610a0e1
    bl       sub_020850AC             @ 0225AD8C c6a8f8eb
    ldr      r0, [sl, #0x58]          @ 0225AD90 58009ae5
    add      r1, r5, r7, lsl #4       @ 0225AD94 071285e0
    add      r0, r0, r7, lsl #2       @ 0225AD98 070180e0
    ldr      r0, [r0, #0x20]          @ 0225AD9C 200090e5
    add      r2, sb, #0x5c            @ 0225ADA0 5c2089e2
    bl       sub_02084E64             @ 0225ADA4 2ea8f8eb
    b        loc_0225ADB4             @ 0225ADA8 010000ea
loc_0225ADAC:
    mov      r1, fp                   @ 0225ADAC 0b10a0e1
    bl       sub_02085084             @ 0225ADB0 b3a8f8eb
loc_0225ADB4:
    add      r7, r7, #1               @ 0225ADB4 017087e2
    cmp      r7, #3                   @ 0225ADB8 030057e3
    blt      sub_0225AD6C             @ 0225ADBC eaffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225ADC0 f88fbde8

@ ======================================================================
@ sub_0225ADC4  [arm]  addr=0x0225ADC4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ADC4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225ADC4 f8402de9
    mov      r4, r0                   @ 0225ADC8 0040a0e1
    cmp      r1, #0                   @ 0225ADCC 000051e3
    mov      r7, #0                   @ 0225ADD0 0070a0e3
    mov      r6, #2                   @ 0225ADD4 0260a0e3
    mvn      r5, #0                   @ 0225ADD8 0050e0e3
    beq      sub_0225AE2C             @ 0225ADDC 1200000a

@ ======================================================================
@ sub_0225ADE0  [arm]  addr=0x0225ADE0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225ADE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225ADE0:
    .arm
    add      r0, r4, r7, lsl #2       @ 0225ADE0 070184e0
    ldr      r0, [r0, #0x44]          @ 0225ADE4 440090e5
    cmp      r0, r5                   @ 0225ADE8 050050e1
    beq      loc_0225ADF8             @ 0225ADEC 0100000a
    mov      r1, r6                   @ 0225ADF0 0610a0e1
    bl       sub_020850AC             @ 0225ADF4 aca8f8eb
loc_0225ADF8:
    add      r7, r7, #1               @ 0225ADF8 017087e2
    cmp      r7, #3                   @ 0225ADFC 030057e3
    blt      sub_0225ADE0             @ 0225AE00 f6ffffba
    mov      r5, #2                   @ 0225AE04 0250a0e3
    ldr      r0, [r4, #0x50]          @ 0225AE08 500094e5
    mov      r1, r5                   @ 0225AE0C 0510a0e1
    bl       sub_020850AC             @ 0225AE10 a5a8f8eb
    ldr      r0, [r4, #0x54]          @ 0225AE14 540094e5
    mov      r1, r5                   @ 0225AE18 0510a0e1
    bl       sub_020850AC             @ 0225AE1C a2a8f8eb
    add      r0, r5, #0x100           @ 0225AE20 010c85e2
    bl       sub_0208C1D4             @ 0225AE24 eac4f8eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0225AE28 f880bde8

@ ======================================================================
@ sub_0225AE2C  [arm]  addr=0x0225AE2C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AE2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AE2C:
    .arm
    add      r0, r4, r7, lsl #2       @ 0225AE2C 070184e0
    ldr      r0, [r0, #0x44]          @ 0225AE30 440090e5
    cmp      r0, r5                   @ 0225AE34 050050e1
    beq      loc_0225AE44             @ 0225AE38 0100000a
    mov      r1, r6                   @ 0225AE3C 0610a0e1
    bl       sub_02085084             @ 0225AE40 8fa8f8eb
loc_0225AE44:
    add      r7, r7, #1               @ 0225AE44 017087e2
    cmp      r7, #3                   @ 0225AE48 030057e3
    blt      sub_0225AE2C             @ 0225AE4C f6ffffba
    mov      r5, #2                   @ 0225AE50 0250a0e3
    ldr      r0, [r4, #0x50]          @ 0225AE54 500094e5
    mov      r1, r5                   @ 0225AE58 0510a0e1
    bl       sub_02085084             @ 0225AE5C 88a8f8eb
    ldr      r0, [r4, #0x54]          @ 0225AE60 540094e5
    mov      r1, r5                   @ 0225AE64 0510a0e1
    bl       sub_02085084             @ 0225AE68 85a8f8eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0225AE6C f880bde8

@ ======================================================================
@ sub_0225AE70  [arm]  addr=0x0225AE70 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A844
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225AE70:
    .arm
    push     {r3, r4, r5, lr}         @ 0225AE70 38402de9
    bl       thunk_02079140           @ 0225AE74 b178f8eb
    mov      r4, r0                   @ 0225AE78 0040a0e1
    bl       sub_0225A844             @ 0225AE7C 70feffeb
    mov      r2, #0                   @ 0225AE80 0020a0e3
    ldr      r0, [r4, #0x2c]          @ 0225AE84 2c0094e5
    ldr      r1, [r4, #0x30]          @ 0225AE88 301094e5
    mov      r3, r2                   @ 0225AE8C 0230a0e1
    bl       sub_0207FB50             @ 0225AE90 2e93f8eb
    ldr      r5, [r4, #0x38]          @ 0225AE94 385094e5
    cmp      r5, #0                   @ 0225AE98 000055e3
    beq      loc_0225AEA4             @ 0225AE9C 0000000a
    bl       alloc_count_dec          @ 0225AEA0 a27cf8eb
loc_0225AEA4:
    ldr      r0, [pc, #0x38]          @ 0225AEA4 38009fe5
    mov      r1, r5                   @ 0225AEA8 0510a0e1
    ldr      r0, [r0]                 @ 0225AEAC 000090e5
    bl       heap_free                @ 0225AEB0 1136f7eb
    ldr      r4, [r4, #0x58]          @ 0225AEB4 584094e5
    cmp      r4, #0                   @ 0225AEB8 000054e3
    beq      loc_0225AEC4             @ 0225AEBC 0000000a
    bl       alloc_count_dec          @ 0225AEC0 9a7cf8eb
loc_0225AEC4:
    ldr      r0, [pc, #0x18]          @ 0225AEC4 18009fe5
    mov      r1, r4                   @ 0225AEC8 0410a0e1
    ldr      r0, [r0]                 @ 0225AECC 000090e5
    bl       heap_free                @ 0225AED0 0936f7eb
    ldr      r0, [pc, #0xc]           @ 0225AED4 0c009fe5
    mov      r1, #0                   @ 0225AED8 0010a0e3
    str      r1, [r0]                 @ 0225AEDC 001080e5
    pop      {r3, r4, r5, pc}         @ 0225AEE0 3880bde8
    .word    0x02173614          @ 0225AEE4
    .word    0x02263EA0          @ 0225AEE8

@ ======================================================================
@ sub_0225AEEC  [arm]  addr=0x0225AEEC size=0xDC  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225AEEC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225AEEC f0412de9
    subs     ip, r1, #1               @ 0225AEF0 01c051e2
    bmi      loc_0225AF44             @ 0225AEF4 1200004a
    ldr      r6, [pc, #0x5c]          @ 0225AEF8 5c609fe5
    mvn      r3, #0                   @ 0225AEFC 0030e0e3
    mov      r5, #0xa                 @ 0225AF00 0a50a0e3
    smull    lr, r8, r6, r0           @ 0225AF04 96e0c8e0
    lsr      r4, r0, #0x1f            @ 0225AF08 a04fa0e1
    add      r8, r4, r8, asr #2       @ 0225AF0C 488184e0
    smull    lr, r4, r5, r8           @ 0225AF10 95e8c4e0
    mov      r7, r0                   @ 0225AF14 0070a0e1
    .thumb
loc_0225AF18:
    strh     r6, [r1]                 @ 0225AF18 0e80
    b        loc_0225AF9E             @ 0225AF1A 40e0
    .word    0xE0C04796          @ 0225AF1C
    .word    0xE1A04FA7          @ 0225AF20
    .word    0xE0940140          @ 0225AF24
    .word    0x03580000          @ 0225AF28
    .word    0x11A0408C          @ 0225AF2C
    .word    0x118280B4          @ 0225AF30
    .word    0x01A0408C          @ 0225AF34
    .word    0x018230B4          @ 0225AF38
    .word    0xE25CC001          @ 0225AF3C
    .word    0x5AFFFFEF          @ 0225AF40
    .arm
loc_0225AF44:
    add      r1, r2, r1, lsl #1       @ 0225AF44 811082e0
    ldrsh    r0, [r1, #-2]            @ 0225AF48 f20051e1
    cmn      r0, #1                   @ 0225AF4C 010070e3
    moveq    r0, #0                   @ 0225AF50 0000a003
    strheq   r0, [r1, #-2]            @ 0225AF54 b2004101
    pop      {r4, r5, r6, r7, r8, pc} @ 0225AF58 f081bde8
    .word    0x66666667          @ 0225AF5C
    .word    0xE59F0010          @ 0225AF60
    .word    0xE5900000          @ 0225AF64
    .word    0xE3500000          @ 0225AF68
    .word    0x03A00001          @ 0225AF6C
    .word    0x13A00000          @ 0225AF70
    .word    0xE12FFF1E          @ 0225AF74
    .word    0x02263EA0          @ 0225AF78
    .word    0xE59F0024          @ 0225AF7C
    .word    0xE5900000          @ 0225AF80
    .word    0xE3500000          @ 0225AF84
    .word    0x0A000002          @ 0225AF88
    .word    0xE590001C          @ 0225AF8C
    .word    0xE3100080          @ 0225AF90
    .word    0x0A000001          @ 0225AF94
    .word    0xE3A00001          @ 0225AF98
    .hword   0xFF1E              @ 0225AF9C
    .thumb
loc_0225AF9E:
    b        loc_0225B200             @ 0225AF9E 2fe1
    .word    0xE3A00000          @ 0225AFA0
    .word    0xE12FFF1E          @ 0225AFA4
    .word    0x02263EA0          @ 0225AFA8
    .word    0xE59F0010          @ 0225AFAC
    .word    0xE5901000          @ 0225AFB0
    .word    0xE3510000          @ 0225AFB4
    .word    0x13A00E19          @ 0225AFB8
    .word    0x15810024          @ 0225AFBC
    .word    0xE12FFF1E          @ 0225AFC0
    .word    0x02263EA0          @ 0225AFC4

@ ======================================================================
@ sub_0225AFC8  [arm]  addr=0x0225AFC8 size=0x1A0  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02256558, sub_022565A0, sub_0225E998
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225AFC8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0225AFC8 f0472de9
    mov      r5, r0                   @ 0225AFCC 0050a0e1
    bl       thunk_02256558           @ 0225AFD0 60edffeb
    ldr      r0, [r0, #0x38]          @ 0225AFD4 380090e5
    bl       sub_020E27AC             @ 0225AFD8 f31dfaeb
    mov      r7, r0                   @ 0225AFDC 0070a0e1
    mov      r0, #0x10                @ 0225AFE0 1000a0e3
    bl       sub_022565A0             @ 0225AFE4 6dedffeb
    mov      r6, r0                   @ 0225AFE8 0060a0e1
    mov      r0, #0x40                @ 0225AFEC 4000a0e3
    bl       sub_022565A0             @ 0225AFF0 6aedffeb
    mov      r8, r0                   @ 0225AFF4 0080a0e1
    mov      r0, #0x80                @ 0225AFF8 8000a0e3
    bl       sub_022565A0             @ 0225AFFC 67edffeb
    mov      sb, r0                   @ 0225B000 0090a0e1
    mov      r0, #0x100               @ 0225B004 010ca0e3
    bl       sub_022565A0             @ 0225B008 64edffeb
    mov      r4, #0                   @ 0225B00C 0040a0e3
    mov      r1, #1                   @ 0225B010 0110a0e3
    str      r1, [r5]                 @ 0225B014 001085e5
    mov      r1, #3                   @ 0225B018 0310a0e3
    str      r1, [r5, #0xc]           @ 0225B01C 0c1085e5
    str      r4, [r5, #8]             @ 0225B020 084085e5
    strh     r4, [r5, #0x10]          @ 0225B024 b041c5e1
    strh     r4, [r5, #0x12]          @ 0225B028 b241c5e1
    mov      sl, r0                   @ 0225B02C 00a0a0e1
    ldr      r0, [r7, #8]             @ 0225B030 080097e5
    bl       sub_0210CD64             @ 0225B034 4ac7faeb
    str      r0, [r5, #4]             @ 0225B038 040085e5
    cmp      r6, #0                   @ 0225B03C 000056e3
    ldrshne  r0, [r6, #0xe]           @ 0225B040 fe00d611
    mov      r7, #0x64                @ 0225B044 6470a0e3
    strhne   r0, [r5, #0x14]          @ 0225B048 b401c511
    ldrshne  r4, [r6, #0xc]           @ 0225B04C fc40d611
    ldrshne  r0, [r6, #0x10]          @ 0225B050 f001d611
    strheq   r4, [r5, #0x14]          @ 0225B054 b441c501
    moveq    r0, r4                   @ 0225B058 0400a001
    cmp      sl, #0                   @ 0225B05C 00005ae3
    ldrshne  r1, [sl, #0xe]           @ 0225B060 fe10da11
    strhne   r1, [r5, #0x18]          @ 0225B064 b811c511
    ldrshne  r2, [sl, #0x12]          @ 0225B068 f221da11
    ldrshne  r3, [sl, #0x10]          @ 0225B06C f031da11
    moveq    r2, #0                   @ 0225B070 0020a003
    strheq   r2, [r5, #0x18]          @ 0225B074 b821c501
    ldrsh    r1, [r8, #0xe]           @ 0225B078 fe10d8e1
    moveq    r3, r2                   @ 0225B07C 0230a001
    strh     r1, [r5, #0x1a]          @ 0225B080 ba11c5e1
    ldrsh    r1, [r8, #0x10]          @ 0225B084 f011d8e1
    ldrsh    sl, [r8, #0xc]           @ 0225B088 fca0d8e1
    ldrsh    r8, [r8, #0x12]          @ 0225B08C f281d8e1
    ldrsh    r6, [sb, #0xe]           @ 0225B090 fe60d9e1
    add      r0, r0, r1               @ 0225B094 010080e0
    add      r1, sl, r8               @ 0225B098 08108ae0
    strh     r6, [r5, #0x16]          @ 0225B09C b661c5e1
    ldrsh    r6, [sb, #0x10]          @ 0225B0A0 f061d9e1
    ldrsh    sl, [sb, #0x12]          @ 0225B0A4 f2a1d9e1
    ldrsh    r8, [sb, #0xc]           @ 0225B0A8 fc80d9e1
    add      r0, r6, r0               @ 0225B0AC 000086e0
    add      r6, r3, r0               @ 0225B0B0 006083e0
    mul      r0, r6, r7               @ 0225B0B4 960700e0
    add      r3, sl, r8               @ 0225B0B8 08308ae0
    add      r1, r4, r1               @ 0225B0BC 011084e0
    add      r1, r3, r1               @ 0225B0C0 011083e0
    add      r1, r2, r1               @ 0225B0C4 011082e0
    bl       sub_02023F68             @ 0225B0C8 a623f7eb
    strh     r0, [r5, #0x1c]          @ 0225B0CC bc01c5e1
    ldrsh    r0, [r5, #0x1c]          @ 0225B0D0 fc01d5e1
    cmp      r0, #0                   @ 0225B0D4 000050e3
    bne      loc_0225B0E8             @ 0225B0D8 0200001a
    cmp      r6, #0                   @ 0225B0DC 000056e3
    movgt    r0, #1                   @ 0225B0E0 0100a0c3
    strhgt   r0, [r5, #0x1c]          @ 0225B0E4 bc01c5c1
loc_0225B0E8:
    ldrsh    r0, [r5, #0x1c]          @ 0225B0E8 fc01d5e1
    cmp      r0, #0x64                @ 0225B0EC 640050e3
    movge    r0, #0x64                @ 0225B0F0 6400a0a3
    strhge   r0, [r5, #0x1c]          @ 0225B0F4 bc01c5a1
    bge      loc_0225B108             @ 0225B0F8 020000aa
    cmp      r0, #0                   @ 0225B0FC 000050e3
    movle    r0, #0                   @ 0225B100 0000a0d3
    strhle   r0, [r5, #0x1c]          @ 0225B104 bc01c5d1
loc_0225B108:
    bl       sub_0225E998             @ 0225B108 220e00eb
    ldr      r3, [pc, #0x4c]          @ 0225B10C 4c309fe5
    lsr      r1, r0, #0x1f            @ 0225B110 a01fa0e1
    smull    r2, r4, r3, r0           @ 0225B114 9320c4e0
    add      r4, r0, r4               @ 0225B118 044080e0
    add      r4, r1, r4, asr #5       @ 0225B11C c44281e0
    strh     r4, [r5, #0x1e]          @ 0225B120 be41c5e1
    bl       sub_020AD884             @ 0225B124 d649f9eb
    ldrsh    r3, [r5, #0x1c]          @ 0225B128 fc31d5e1
    ldrsh    r2, [r5, #0x1e]          @ 0225B12C fe21d5e1
    ldr      r1, [pc, #0x2c]          @ 0225B130 2c109fe5
    str      r0, [r5, #0x24]          @ 0225B134 240085e5
    add      r2, r3, r2               @ 0225B138 022083e0
    add      r0, r0, r2               @ 0225B13C 020080e0
    str      r0, [r5, #0x28]          @ 0225B140 280085e5
    cmp      r0, r1                   @ 0225B144 010050e1
    strgt    r1, [r5, #0x28]          @ 0225B148 281085c5
    popgt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225B14C f087bdc8
    cmp      r0, #0                   @ 0225B150 000050e3
    movlt    r0, #0                   @ 0225B154 0000a0b3
    strlt    r0, [r5, #0x28]          @ 0225B158 280085b5
    .thumb
    strh     r0, [r6, #0x3e]          @ 0225B15C f087
    pop.w    {r0, r3, r7, fp, pc}     @ 0225B15E bde88988
    .hword   0x8888              @ 0225B162
    .word    0x000F423F          @ 0225B164

@ ======================================================================
@ sub_0225B168  [arm]  addr=0x0225B168 size=0x148  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022565A0, thunk_02256558, sub_0225B420, sub_0225B2B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B168:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225B168 f84f2de9
    sub      sp, sp, #0x18            @ 0225B16C 18d04de2
    mov      r6, #0                   @ 0225B170 0060a0e3
    mov      r1, r6                   @ 0225B174 0610a0e1
    mov      r2, #0x30                @ 0225B178 3020a0e3
    mov      sl, r0                   @ 0225B17C 00a0a0e1
    bl       mi_cpu_fill8             @ 0225B180 80b3f6eb
    bl       sub_020E2718             @ 0225B184 631dfaeb
    mov      r0, #0x40                @ 0225B188 4000a0e3
    bl       sub_022565A0             @ 0225B18C 03edffeb
    mov      r4, r0                   @ 0225B190 0040a0e1
    mov      r0, #0x80                @ 0225B194 8000a0e3
    bl       sub_022565A0             @ 0225B198 00edffeb
    mov      fp, r0                   @ 0225B19C 00b0a0e1
    mov      r0, #0x10                @ 0225B1A0 1000a0e3
    bl       sub_022565A0             @ 0225B1A4 fdecffeb
    mov      r7, r0                   @ 0225B1A8 0070a0e1
    bl       thunk_02256558           @ 0225B1AC e9ecffeb
    ldr      r0, [r0, #0x38]          @ 0225B1B0 380090e5
    bl       sub_020E27AC             @ 0225B1B4 7c1dfaeb
    str      r0, [sp, #0x14]          @ 0225B1B8 14008de5
    ldr      r0, [r0, #8]             @ 0225B1BC 080090e5
    bl       sub_0210CD64             @ 0225B1C0 e7c6faeb
    str      r0, [sp, #0x10]          @ 0225B1C4 10008de5
    bl       sub_020AD884             @ 0225B1C8 ad49f9eb
    ldr      r0, [sp, #0x10]          @ 0225B1CC 10009de5
    bl       sub_0225B420             @ 0225B1D0 920000eb
    mov      r5, r0                   @ 0225B1D4 0050a0e1
    cmp      r5, #0x64                @ 0225B1D8 640055e3
    bne      loc_0225B230             @ 0225B1DC 1300001a
    ldr      r0, [sp, #0x14]          @ 0225B1E0 14009de5
    strh     r6, [sl, #0x1a]          @ 0225B1E4 ba61cae1
    strh     r6, [sl, #0x16]          @ 0225B1E8 b661cae1
    strh     r6, [sl, #0x14]          @ 0225B1EC b461cae1
    strh     r6, [sl, #0x18]          @ 0225B1F0 b861cae1
    ldr      r4, [r0, #0x1c]          @ 0225B1F4 1c4090e5
    mov      r0, #0xb                 @ 0225B1F8 0b00a0e3
    bl       sub_020791F4             @ 0225B1FC fc77f8eb
    .thumb
loc_0225B200:
    asrs     r0, r2, #1               @ 0225B200 5010
    b        loc_0225B946             @ 0225B202 a0e3
    .word    0xE0020194          @ 0225B204
    .word    0xE59F3200          @ 0225B208
    .word    0xE1A01FA2          @ 0225B20C
    .word    0xE0C62293          @ 0225B210
    .word    0xE08162C6          @ 0225B214
    .word    0xE0441006          @ 0225B218
    .word    0xE2400005          @ 0225B21C
    .word    0xE0810000          @ 0225B220
    .word    0xE1CA01BE          @ 0225B224
    .word    0xE3A06001          @ 0225B228
    .word    0xEA000042          @ 0225B22C
    .arm
loc_0225B230:
    strh     r6, [sl, #0x1e]          @ 0225B230 be61cae1
    cmp      r7, #0                   @ 0225B234 000057e3
    ldrshne  sb, [r7, #0xc]           @ 0225B238 fc90d711
    ldrsh    r7, [fp, #0xc]           @ 0225B23C fc70dbe1
    mov      r0, #0x64                @ 0225B240 6400a0e3
    moveq    sb, r6                   @ 0225B244 0690a001
    add      r1, sb, r7, lsl #1       @ 0225B248 871089e0
    mul      r0, r1, r0               @ 0225B24C 910000e0
    ldrsh    r8, [r4, #0xc]           @ 0225B250 fc80d4e1
    str      r1, [sp, #4]             @ 0225B254 04108de5
    add      r1, r8, sb               @ 0225B258 091088e0
    str      r1, [sp, #0xc]           @ 0225B25C 0c108de5
    add      r1, r1, r7, lsl #1       @ 0225B260 871081e0
    str      r1, [sp, #8]             @ 0225B264 08108de5
    bl       sub_02023F68             @ 0225B268 3e23f7eb
    cmp      r5, r0                   @ 0225B26C 000055e1
    ble      sub_0225B2B0             @ 0225B270 0e0000da
    ldr      r0, [sp, #8]             @ 0225B274 08009de5
    ldr      r2, [pc, #0x190]         @ 0225B278 90219fe5
    mul      r1, r5, r0               @ 0225B27C 950001e0
    lsr      r0, r1, #0x1f            @ 0225B280 a10fa0e1
    smull    r1, r3, r2, r1           @ 0225B284 9211c3e0
    add      r3, r0, r3, asr #5       @ 0225B288 c33280e0
    add      r0, sb, r7, lsl #1       @ 0225B28C 870089e0
    sub      r0, r3, r0               @ 0225B290 000043e0
    mov      r1, #0                   @ 0225B294 0010a0e3
    sub      r0, r8, r0               @ 0225B298 000048e0
    strh     r0, [sl, #0x1a]          @ 0225B29C ba01cae1
    strh     r1, [sl, #0x16]          @ 0225B2A0 b611cae1
loc_0225B2A4:
    strh     r1, [sl, #0x14]          @ 0225B2A4 b411cae1
    strh     r1, [sl, #0x18]          @ 0225B2A8 b811cae1
    b        loc_0225B33C             @ 0225B2AC 220000ea

@ ======================================================================
@ sub_0225B2B0  [arm]  addr=0x0225B2B0 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225B30C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B2B0:
    .arm
    mov      r0, #0x64                @ 0225B2B0 6400a0e3
    mul      r0, sb, r0               @ 0225B2B4 990000e0
    ldr      r1, [sp, #4]             @ 0225B2B8 04109de5
    add      r1, r1, r8               @ 0225B2BC 081081e0
    str      r1, [sp]                 @ 0225B2C0 00108de5
    bl       sub_02023F68             @ 0225B2C4 2723f7eb
    cmp      r5, r0                   @ 0225B2C8 000055e1
    ldr      r1, [pc, #0x13c]         @ 0225B2CC 3c119fe5
    ble      sub_0225B30C             @ 0225B2D0 0d0000da
    add      r0, sb, r7, lsl #1       @ 0225B2D4 870089e0
    mul      r2, r5, r0               @ 0225B2D8 950002e0
    smull    r0, r3, r1, r2           @ 0225B2DC 9102c3e0
    lsr      r0, r2, #0x1f            @ 0225B2E0 a20fa0e1
    strh     r8, [sl, #0x1a]          @ 0225B2E4 ba81cae1
    add      r3, r0, r3, asr #5       @ 0225B2E8 c33280e0
    ldr      r0, [sp, #0xc]           @ 0225B2EC 0c009de5
    ldrsh    r2, [r4, #0xc]           @ 0225B2F0 fc20d4e1
    add      r0, r7, r0               @ 0225B2F4 000087e0
    sub      r0, r3, r0               @ 0225B2F8 000043e0
    sub      r0, r2, r0               @ 0225B2FC 000042e0
    mov      r1, #0                   @ 0225B300 0010a0e3
    strh     r0, [sl, #0x16]          @ 0225B304 b601cae1
    b        loc_0225B2A4             @ 0225B308 e5ffffea

@ ======================================================================
@ sub_0225B30C  [arm]  addr=0x0225B30C size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B30C:
    .arm
    ldr      r0, [sp]                 @ 0225B30C 00009de5
    strh     r8, [sl, #0x1a]          @ 0225B310 ba81cae1
    mul      r2, r5, r0               @ 0225B314 950002e0
    smull    r0, r3, r1, r2           @ 0225B318 9102c3e0
    lsr      r0, r2, #0x1f            @ 0225B31C a20fa0e1
    add      r3, r0, r3, asr #5       @ 0225B320 c33280e0
    ldrsh    r2, [fp, #0xc]           @ 0225B324 fc20dbe1
    sub      r1, sb, r3               @ 0225B328 031049e0
    mov      r0, #0                   @ 0225B32C 0000a0e3
    strh     r2, [sl, #0x16]          @ 0225B330 b621cae1
    strh     r1, [sl, #0x14]          @ 0225B334 b411cae1
    strh     r0, [sl, #0x18]          @ 0225B338 b801cae1
loc_0225B33C:
    mov      r0, #0                   @ 0225B33C 0000a0e3
    ldr      r1, [pc, #0xcc]          @ 0225B340 cc109fe5
    mov      r7, r0                   @ 0225B344 0070a0e1

@ ======================================================================
@ sub_0225B348  [arm]  addr=0x0225B348 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B348
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B348:
    .arm
    add      r3, sl, r7, lsl #1       @ 0225B348 87308ae0
    ldrsh    r2, [r3, #0x14]          @ 0225B34C f421d3e1
    cmp      r2, r1                   @ 0225B350 010052e1
    strhgt   r1, [r3, #0x14]          @ 0225B354 b411c3c1
    bgt      loc_0225B364             @ 0225B358 010000ca
    cmp      r2, #0                   @ 0225B35C 000052e3
    strhlt   r0, [r3, #0x14]          @ 0225B360 b401c3b1
loc_0225B364:
    add      r7, r7, #1               @ 0225B364 017087e2
    cmp      r7, #4                   @ 0225B368 040057e3
    mov      r4, #0                   @ 0225B36C 0040a0e3
    blt      sub_0225B348             @ 0225B370 f4ffffba
    ldr      r0, [sp, #0x14]          @ 0225B374 14009de5
    ldrsh    r1, [sl, #0x1e]          @ 0225B378 fe11dae1
    ldr      r0, [r0, #0x1c]          @ 0225B37C 1c0090e5
    lsl      r0, r0, #0x10            @ 0225B380 0008a0e1
    cmp      r1, r0, asr #16          @ 0225B384 400851e1
    asr      r0, r0, #0x10            @ 0225B388 4008a0e1
    strhgt   r0, [sl, #0x1e]          @ 0225B38C be01cac1
    bgt      loc_0225B39C             @ 0225B390 010000ca
    cmp      r1, #0                   @ 0225B394 000051e3
    strhlt   r4, [sl, #0x1e]          @ 0225B398 be41cab1
loc_0225B39C:
    strh     r5, [sl, #0x1c]          @ 0225B39C bc51cae1
    bl       sub_020AD884             @ 0225B3A0 3749f9eb
    ldrsh    r3, [sl, #0x1c]          @ 0225B3A4 fc31dae1
    ldrsh    r2, [sl, #0x1e]          @ 0225B3A8 fe21dae1
    ldr      r1, [pc, #0x64]          @ 0225B3AC 64109fe5
    str      r0, [sl, #0x24]          @ 0225B3B0 24008ae5
    add      r2, r3, r2               @ 0225B3B4 022083e0
    add      r0, r0, r2               @ 0225B3B8 020080e0
    str      r0, [sl, #0x28]          @ 0225B3BC 28008ae5
    cmp      r0, r1                   @ 0225B3C0 010050e1
    strgt    r1, [sl, #0x28]          @ 0225B3C4 28108ac5
    bgt      loc_0225B3D4             @ 0225B3C8 010000ca
    cmp      r0, #0                   @ 0225B3CC 000050e3
    strlt    r4, [sl, #0x28]          @ 0225B3D0 28408ab5
    .thumb
loc_0225B3D4:
    lsls     r0, r0, #1               @ 0225B3D4 4000
    b        loc_0225AF18             @ 0225B3D6 9fe5
    .word    0xE3A02001          @ 0225B3D8
    .word    0xE58A002C          @ 0225B3DC
    .word    0xE59D0010          @ 0225B3E0
    .hword   0x1003              @ 0225B3E4
loc_0225B3E6:
    b        loc_0225BB2A             @ 0225B3E6 a0e3
    .word    0xE58A2000          @ 0225B3E8
    .word    0xE58A4008          @ 0225B3EC
    .word    0xE58A100C          @ 0225B3F0
    .word    0xE1CA41B0          @ 0225B3F4
    .word    0xE1CA41B2          @ 0225B3F8
    .word    0xE58A0004          @ 0225B3FC
    .word    0xEBFA1CD3          @ 0225B400
    .word    0xE1A00006          @ 0225B404
    .word    0xE28DD018          @ 0225B408
    .word    0xE8BD8FF8          @ 0225B40C
    .word    0x51EB851F          @ 0225B410
    .word    0x000003E7          @ 0225B414
    .word    0x000F423F          @ 0225B418
    .word    0x0000270F          @ 0225B41C

@ ======================================================================
@ sub_0225B420  [arm]  addr=0x0225B420 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B490
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B420:
    .arm
    push     {r3, r4, r5, lr}         @ 0225B420 38402de9
    bl       sub_020AD508             @ 0225B424 3748f9eb
    mov      r5, r0                   @ 0225B428 0050a0e1
    cmp      r5, #0x64                @ 0225B42C 640055e3
    movge    r0, #0x64                @ 0225B430 6400a0a3
    bge      loc_0225B478             @ 0225B434 0f0000aa
    bl       sub_0225B490             @ 0225B438 140000eb
    mov      r4, r0                   @ 0225B43C 0040a0e1
    mov      r0, #0x3e8               @ 0225B440 fa0fa0e3
    bl       sub_020791F4             @ 0225B444 6a77f8eb
    cmp      r0, r4                   @ 0225B448 040050e1
    bge      loc_0225B468             @ 0225B44C 050000aa
    rsb      r1, r5, #0x64            @ 0225B450 641065e2
    asr      r0, r1, #1               @ 0225B454 c100a0e1
    add      r0, r1, r0, lsr #30      @ 0225B458 200f81e0
    add      r0, r5, r0, asr #2       @ 0225B45C 400185e0
    add      r0, r0, #1               @ 0225B460 010080e2
    .thumb
loc_0225B464:
    movs     r3, r0                   @ 0225B464 0300
    and.w    r0, r0, r5               @ 0225B466 00ea0500
    b        loc_0225BBAE             @ 0225B46A a0e3
    .arm
    bl       sub_020791F4             @ 0225B46C 6077f8eb
    add      r0, r0, #1               @ 0225B470 010080e2
    sub      r0, r5, r0               @ 0225B474 000045e0
loc_0225B478:
    cmp      r0, #0x64                @ 0225B478 640050e3
    movgt    r0, #0x64                @ 0225B47C 6400a0c3
    popgt    {r3, r4, r5, pc}         @ 0225B480 3880bdc8
    cmp      r0, #0                   @ 0225B484 000050e3
    movlt    r0, #0                   @ 0225B488 0000a0b3
    pop      {r3, r4, r5, pc}         @ 0225B48C 3880bde8

@ ======================================================================
@ sub_0225B490  [arm]  addr=0x0225B490 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B490:
    .arm
    push     {r4, lr}                 @ 0225B490 10402de9
    bl       sub_020AF270             @ 0225B494 754ff9eb
    mov      r4, r0                   @ 0225B498 0040a0e1
    bl       sub_020AF2DC             @ 0225B49C 8e4ff9eb
    add      r1, r4, #0x26            @ 0225B4A0 261084e2
    add      r2, r1, #0x200           @ 0225B4A4 022c81e2
    ldr      r1, [pc, #0x18]          @ 0225B4A8 18109fe5
    add      r0, r2, r0               @ 0225B4AC 000082e0
    cmp      r0, r1                   @ 0225B4B0 010050e1
    movgt    r0, r1                   @ 0225B4B4 0100a0c1
    popgt    {r4, pc}                 @ 0225B4B8 1080bdc8
    cmp      r0, #0                   @ 0225B4BC 000050e3
    movlt    r0, #0                   @ 0225B4C0 0000a0b3
    pop      {r4, pc}                 @ 0225B4C4 1080bde8
    .word    0x000003DE          @ 0225B4C8

@ ======================================================================
@ sub_0225B4CC  [arm]  addr=0x0225B4CC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022565A0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B4CC:
    .arm
    push     {r3, lr}                 @ 0225B4CC 08402de9
    mov      r0, #0x10                @ 0225B4D0 1000a0e3
    bl       sub_022565A0             @ 0225B4D4 31ecffeb
    cmp      r0, #0                   @ 0225B4D8 000050e3
    ldrshne  r0, [r0, #0xe]           @ 0225B4DC fe00d011
    cmpne    r0, #0                   @ 0225B4E0 00005013
    movne    r0, #1                   @ 0225B4E4 0100a013
    moveq    r0, #0                   @ 0225B4E8 0000a003
    pop      {r3, pc}                 @ 0225B4EC 0880bde8

@ ======================================================================
@ sub_0225B4F0  [arm]  addr=0x0225B4F0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B4F0:
    .arm
    push     {r3, lr}                 @ 0225B4F0 08402de9
    bl       thunk_02256558           @ 0225B4F4 17ecffeb
    ldr      r0, [r0, #0x38]          @ 0225B4F8 380090e5
    bl       sub_020E27AC             @ 0225B4FC aa1cfaeb
    ldr      r0, [r0, #8]             @ 0225B500 080090e5
    bl       sub_0210CD64             @ 0225B504 16c6faeb
    bl       sub_020AD5A4             @ 0225B508 2548f9eb
    cmp      r0, #0                   @ 0225B50C 000050e3
    movne    r0, #1                   @ 0225B510 0100a013
    moveq    r0, #0                   @ 0225B514 0000a003
    pop      {r3, pc}                 @ 0225B518 0880bde8

@ ======================================================================
@ sub_0225B51C  [arm]  addr=0x0225B51C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B51C:
    .arm
    push     {r4, lr}                 @ 0225B51C 10402de9
    bl       thunk_02256558           @ 0225B520 0cecffeb
    ldr      r0, [r0, #0x38]          @ 0225B524 380090e5
    bl       sub_020E27AC             @ 0225B528 9f1cfaeb
    ldr      r0, [r0, #8]             @ 0225B52C 080090e5
    bl       sub_0210CD64             @ 0225B530 0bc6faeb
    mov      r4, r0                   @ 0225B534 0040a0e1
    bl       sub_020AD5A4             @ 0225B538 1948f9eb
    cmp      r0, #0                   @ 0225B53C 000050e3
    bne      loc_0225B558             @ 0225B540 0400001a
    mov      r0, r4                   @ 0225B544 0400a0e1
    bl       sub_020AD508             @ 0225B548 ee47f9eb
    cmp      r0, #0                   @ 0225B54C 000050e3
    moveq    r0, #1                   @ 0225B550 0100a003
    popeq    {r4, pc}                 @ 0225B554 1080bd08
loc_0225B558:
    mov      r0, #0                   @ 0225B558 0000a0e3
    pop      {r4, pc}                 @ 0225B55C 1080bde8

@ ======================================================================
@ sub_0225B560  [arm]  addr=0x0225B560 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B560:
    .arm
    push     {r4, lr}                 @ 0225B560 10402de9
    bl       thunk_02256558           @ 0225B564 fbebffeb
    mov      r4, r0                   @ 0225B568 0040a0e1
    ldr      r0, [r4, #0x38]          @ 0225B56C 380094e5
    bl       sub_020E27AC             @ 0225B570 8d1cfaeb
    ldr      r4, [r4, #0x64]          @ 0225B574 644094e5
    ldr      r0, [r0, #8]             @ 0225B578 080090e5
    bl       sub_0210CD64             @ 0225B57C f8c5faeb
    bl       sub_020AD508             @ 0225B580 e047f9eb
    ldrsh    r1, [r4, #0x1c]          @ 0225B584 fc11d4e1
    cmp      r1, r0                   @ 0225B588 000051e1
    movgt    r0, #1                   @ 0225B58C 0100a0c3
    movle    r0, #0                   @ 0225B590 0000a0d3
    pop      {r4, pc}                 @ 0225B594 1080bde8

@ ======================================================================
@ sub_0225B598  [arm]  addr=0x0225B598 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B598:
    .arm
    push     {r4, lr}                 @ 0225B598 10402de9
    bl       thunk_02256558           @ 0225B59C edebffeb
    mov      r4, r0                   @ 0225B5A0 0040a0e1
    ldr      r0, [r4, #0x38]          @ 0225B5A4 380094e5
    bl       sub_020E27AC             @ 0225B5A8 7f1cfaeb
    ldr      r4, [r4, #0x64]          @ 0225B5AC 644094e5
    ldr      r0, [r0, #8]             @ 0225B5B0 080090e5
    bl       sub_0210CD64             @ 0225B5B4 eac5faeb
    bl       sub_020AD508             @ 0225B5B8 d247f9eb
    ldrsh    r1, [r4, #0x1c]          @ 0225B5BC fc11d4e1
    cmp      r1, r0                   @ 0225B5C0 000051e1
    movgt    r0, #1                   @ 0225B5C4 0100a0c3
    movle    r0, #0                   @ 0225B5C8 0000a0d3
    pop      {r4, pc}                 @ 0225B5CC 1080bde8

@ ======================================================================
@ sub_0225B5D0  [arm]  addr=0x0225B5D0 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558, sub_0225B648
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B5D0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225B5D0 f8402de9
    bl       thunk_02256558           @ 0225B5D4 dfebffeb
    mov      r4, r0                   @ 0225B5D8 0040a0e1
    ldr      r0, [r4, #0x38]          @ 0225B5DC 380094e5
    bl       sub_020E27AC             @ 0225B5E0 711cfaeb
    ldr      r0, [r0, #8]             @ 0225B5E4 080090e5
    ldr      r7, [r4, #0x64]          @ 0225B5E8 647094e5
    bl       sub_0210CD64             @ 0225B5EC dcc5faeb
    mov      r4, r0                   @ 0225B5F0 0040a0e1
    bl       sub_0210CF30             @ 0225B5F4 4dc6faeb
    cmn      r0, #1                   @ 0225B5F8 010070e3
    beq      loc_0225B640             @ 0225B5FC 0f00000a
    mov      r0, r4                   @ 0225B600 0400a0e1
    bl       sub_0210CCC8             @ 0225B604 afc5faeb
    mov      r6, r0                   @ 0225B608 0060a0e1
    mov      r0, r4                   @ 0225B60C 0400a0e1
    bl       sub_020AD508             @ 0225B610 bc47f9eb
    mov      r5, r0                   @ 0225B614 0050a0e1
    ldrsh    r0, [r7, #0x1c]          @ 0225B618 fc01d7e1
    mov      r1, r6                   @ 0225B61C 0610a0e1
    bl       sub_0225B648             @ 0225B620 080000eb
    mov      r4, r0                   @ 0225B624 0040a0e1
    mov      r0, r5                   @ 0225B628 0500a0e1
    mov      r1, r6                   @ 0225B62C 0610a0e1
    bl       sub_0225B648             @ 0225B630 040000eb
    cmp      r4, r0                   @ 0225B634 000054e1
    movgt    r0, #1                   @ 0225B638 0100a0c3
    popgt    {r3, r4, r5, r6, r7, pc} @ 0225B63C f880bdc8
loc_0225B640:
    mov      r0, #0                   @ 0225B640 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0225B644 f880bde8

@ ======================================================================
@ sub_0225B648  [arm]  addr=0x0225B648 size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B648:
    .arm
    push     {r4, lr}                 @ 0225B648 10402de9
    mov      r4, r0                   @ 0225B64C 0040a0e1
    mov      r0, r1                   @ 0225B650 0100a0e1
    bl       sub_020AC7D8             @ 0225B654 5f44f9eb
    ldr      r3, [r0]                 @ 0225B658 003090e5
    mov      r0, #1                   @ 0225B65C 0100a0e3
    ldrsh    r2, [r3, #0x20]          @ 0225B660 f022d3e1
    sub      r1, r0, #2               @ 0225B664 021040e2
    cmp      r2, r1                   @ 0225B668 010052e1
    beq      loc_0225B678             @ 0225B66C 0100000a
    cmp      r4, #0x32                @ 0225B670 320054e3
    addge    r0, r0, #1               @ 0225B674 010080a2
loc_0225B678:
    ldrsh    r1, [r3, #0x22]          @ 0225B678 f212d3e1
    cmn      r1, #1                   @ 0225B67C 010071e3
    beq      loc_0225B68C             @ 0225B680 0100000a
    cmp      r4, #0x50                @ 0225B684 500054e3
    addge    r0, r0, #1               @ 0225B688 010080a2
loc_0225B68C:
    ldrsh    r1, [r3, #0x24]          @ 0225B68C f412d3e1
    cmn      r1, #1                   @ 0225B690 010071e3
    beq      loc_0225B6A0             @ 0225B694 0100000a
    cmp      r4, #0x64                @ 0225B698 640054e3
    addeq    r0, r0, #1               @ 0225B69C 01008002
loc_0225B6A0:
    cmp      r0, #4                   @ 0225B6A0 040050e3
    movgt    r0, #4                   @ 0225B6A4 0400a0c3
    popgt    {r4, pc}                 @ 0225B6A8 1080bdc8
    cmp      r0, #1                   @ 0225B6AC 010050e3
    movlt    r0, #1                   @ 0225B6B0 0100a0b3
    pop      {r4, pc}                 @ 0225B6B4 1080bde8

@ ======================================================================
@ sub_0225B6B8  [arm]  addr=0x0225B6B8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B6B8:
    .arm
    push     {r3, r4, r5, lr}         @ 0225B6B8 38402de9
    mov      r4, #0                   @ 0225B6BC 0040a0e3
    bl       thunk_02256558           @ 0225B6C0 a4ebffeb
    ldr      r5, [r0, #0x64]          @ 0225B6C4 645090e5
    ldr      r0, [r5, #4]             @ 0225B6C8 040095e5
    bl       sub_0210CF30             @ 0225B6CC 17c6faeb
    sub      r1, r4, #1               @ 0225B6D0 011044e2
    cmp      r0, r1                   @ 0225B6D4 010050e1
    ldrsh    r0, [r5, #0x1c]          @ 0225B6D8 fc01d5e1
    bne      loc_0225B6EC             @ 0225B6DC 0200001a
    cmp      r0, #0x64                @ 0225B6E0 640050e3
    moveq    r4, #1                   @ 0225B6E4 0140a003
    b        loc_0225B6F4             @ 0225B6E8 010000ea
loc_0225B6EC:
    cmp      r0, #0                   @ 0225B6EC 000050e3
    movgt    r4, #1                   @ 0225B6F0 0140a0c3
loc_0225B6F4:
    mov      r0, r4                   @ 0225B6F4 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0225B6F8 3880bde8

@ ======================================================================
@ sub_0225B6FC  [arm]  addr=0x0225B6FC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256558
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B6FC:
    .arm
    push     {r4, lr}                 @ 0225B6FC 10402de9
    mov      r4, #0                   @ 0225B700 0040a0e3
    bl       thunk_02256558           @ 0225B704 93ebffeb
    ldr      r0, [r0, #0x64]          @ 0225B708 640090e5
    ldr      r0, [r0, #4]             @ 0225B70C 040090e5
    bl       sub_0210CF30             @ 0225B710 06c6faeb
    sub      r1, r4, #1               @ 0225B714 011044e2
    cmp      r0, r1                   @ 0225B718 010050e1
    moveq    r4, #1                   @ 0225B71C 0140a003
    mov      r0, r4                   @ 0225B720 0400a0e1
    pop      {r4, pc}                 @ 0225B724 1080bde8

@ ======================================================================
@ sub_0225B728  [arm]  addr=0x0225B728 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B728:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225B728 f0412de9
    sub      sp, sp, #0x10            @ 0225B72C 10d04de2
    mov      r6, #0x66                @ 0225B730 6660a0e3
    mov      r8, r0                   @ 0225B734 0080a0e1
    mov      r0, r6                   @ 0225B738 0600a0e1
    bl       thunk_02088128           @ 0225B73C 79b2f8eb
    mov      r5, #1                   @ 0225B740 0150a0e3
    str      r5, [sp]                 @ 0225B744 00508de5
    mov      r4, #0xa                 @ 0225B748 0a40a0e3
    str      r4, [sp, #4]             @ 0225B74C 04408de5
    mov      r7, #0                   @ 0225B750 0070a0e3
    str      r7, [sp, #8]             @ 0225B754 08708de5
    mov      r1, r5                   @ 0225B758 0510a0e1
    mov      r2, r5                   @ 0225B75C 0520a0e1
    mov      r3, r6                   @ 0225B760 0630a0e1
    str      r7, [sp, #0xc]           @ 0225B764 0c708de5
    mov      r0, #6                   @ 0225B768 0600a0e3
    bl       sub_02087A8C             @ 0225B76C c6b0f8eb
    str      r5, [sp]                 @ 0225B770 00508de5
    mov      r0, #2                   @ 0225B774 0200a0e3
    stmib    sp, {r4, r7}             @ 0225B778 90008de9
    mov      r3, r6                   @ 0225B77C 0630a0e1
    mov      r1, r5                   @ 0225B780 0510a0e1
    mov      r2, r0                   @ 0225B784 0020a0e1
    str      r7, [sp, #0xc]           @ 0225B788 0c708de5
    bl       sub_02087A8C             @ 0225B78C beb0f8eb
    mov      r0, r5                   @ 0225B790 0500a0e1
    mov      r1, #0xa0                @ 0225B794 a010a0e3
    bl       sub_0207F010             @ 0225B798 1c8ef8eb
    add      r1, r8, #0xf0            @ 0225B79C f01088e2
    mov      r2, #0x60                @ 0225B7A0 6020a0e3
    bl       mi_cpu_copy8             @ 0225B7A4 55b2f6eb
    mov      r0, r8                   @ 0225B7A8 0800a0e1
    mov      r1, r7                   @ 0225B7AC 0710a0e1
    bl       sub_0225C66C             @ 0225B7B0 ad0300eb
    mvn      r1, #0                   @ 0225B7B4 0010e0e3

@ ======================================================================
@ sub_0225B7B8  [arm]  addr=0x0225B7B8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B7B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B7B8:
    .arm
    add      r0, r8, r7, lsl #2       @ 0225B7B8 070188e0
    add      r7, r7, #1               @ 0225B7BC 017087e2
    str      r1, [r0, #0x154]         @ 0225B7C0 541180e5
    cmp      r7, #4                   @ 0225B7C4 040057e3
    blt      sub_0225B7B8             @ 0225B7C8 faffffba
    mov      r0, #0                   @ 0225B7CC 0000a0e3
    str      r0, [r8, #0x150]         @ 0225B7D0 500188e5

@ ======================================================================
@ sub_0225B7D4  [arm]  addr=0x0225B7D4 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: sub_0225B7D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B7D4:
    .arm
    str      r0, [r8, r0, lsl #2]     @ 0225B7D4 000188e7
    add      r0, r0, #1               @ 0225B7D8 010080e2
    cmp      r0, #0x3c                @ 0225B7DC 3c0050e3
    blt      sub_0225B7D4             @ 0225B7E0 fbffffba
    mov      r7, #0x3b                @ 0225B7E4 3b70a0e3
    mov      r4, #0x1c                @ 0225B7E8 1c40a0e3
    mov      r5, #0x16                @ 0225B7EC 1650a0e3
    mov      r6, #0xa                 @ 0225B7F0 0a60a0e3
loc_0225B7F4:
    mov      r0, r6                   @ 0225B7F4 0600a0e1
    bl       sub_020791F4             @ 0225B7F8 7d76f8eb
    cmp      r0, #1                   @ 0225B7FC 010050e3
    bge      loc_0225B814             @ 0225B800 030000aa
    mov      r0, r6                   @ 0225B804 0600a0e1
    bl       sub_020791F4             @ 0225B808 7976f8eb
    add      r0, r0, #0x32            @ 0225B80C 320080e2
    b        loc_0225B834             @ 0225B810 070000ea
loc_0225B814:
    cmp      r0, #4                   @ 0225B814 040050e3
    bge      loc_0225B82C             @ 0225B818 030000aa
    mov      r0, r5                   @ 0225B81C 0500a0e1
    bl       sub_020791F4             @ 0225B820 7376f8eb
    add      r0, r0, #0x1c            @ 0225B824 1c0080e2
    b        loc_0225B834             @ 0225B828 010000ea
loc_0225B82C:
    mov      r0, r4                   @ 0225B82C 0400a0e1
    bl       sub_020791F4             @ 0225B830 6f76f8eb
loc_0225B834:
    cmp      r0, r7                   @ 0225B834 070050e1
    beq      loc_0225B864             @ 0225B838 0900000a
    ldr      r2, [r8, r0, lsl #2]     @ 0225B83C 002198e7
    ldr      r1, [r8, r7, lsl #2]     @ 0225B840 071198e7
    sub      r2, r2, r1               @ 0225B844 012042e0
    str      r2, [r8, r7, lsl #2]     @ 0225B848 072188e7
    ldr      r1, [r8, r0, lsl #2]     @ 0225B84C 001198e7
    sub      r1, r1, r2               @ 0225B850 021041e0
    str      r1, [r8, r0, lsl #2]     @ 0225B854 001188e7
    ldr      r0, [r8, r7, lsl #2]     @ 0225B858 070198e7
    add      r0, r0, r1               @ 0225B85C 010080e0
    str      r0, [r8, r7, lsl #2]     @ 0225B860 070188e7
loc_0225B864:
    subs     r7, r7, #1               @ 0225B864 017057e2
    bpl      loc_0225B7F4             @ 0225B868 e1ffff5a
    add      sp, sp, #0x10            @ 0225B86C 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B870 f081bde8

@ ======================================================================
@ sub_0225B874  [arm]  addr=0x0225B874 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B8AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B874:
    .arm
    push     {r3, lr}                 @ 0225B874 08402de9
    ldr      r0, [pc, #0x14]          @ 0225B878 14009fe5
    ldr      r0, [r0]                 @ 0225B87C 000090e5
    cmp      r0, #0                   @ 0225B880 000050e3
    popeq    {r3, pc}                 @ 0225B884 0880bd08
    ldr      r0, [r0, #0x78]          @ 0225B888 780090e5
    bl       sub_0225B8AC             @ 0225B88C 060000eb
    pop      {r3, pc}                 @ 0225B890 0880bde8
    .word    0x02263EA4          @ 0225B894

@ ======================================================================
@ sub_0225B898  [arm]  addr=0x0225B898 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B8AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B898:
    .arm
    push     {r3, lr}                 @ 0225B898 08402de9
    bl       sub_0225B8AC             @ 0225B89C 020000eb
    mov      r0, #0x66                @ 0225B8A0 6600a0e3
    bl       thunk_02088148           @ 0225B8A4 27b2f8eb
    pop      {r3, pc}                 @ 0225B8A8 0880bde8

@ ======================================================================
@ sub_0225B8AC  [arm]  addr=0x0225B8AC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225B8AC:
    .arm
    push     {r4, r5, r6, lr}         @ 0225B8AC 70402de9
    mov      r6, r0                   @ 0225B8B0 0060a0e1
    mov      r5, #0                   @ 0225B8B4 0050a0e3
    mvn      r4, #0                   @ 0225B8B8 0040e0e3

@ ======================================================================
@ sub_0225B8BC  [arm]  addr=0x0225B8BC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B8BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B8BC:
    .arm
    add      r0, r6, r5, lsl #2       @ 0225B8BC 050186e0
    ldr      r0, [r0, #0x154]         @ 0225B8C0 540190e5
    cmp      r0, r4                   @ 0225B8C4 040050e1
    beq      loc_0225B8D8             @ 0225B8C8 0200000a
    bl       sub_02084DA4             @ 0225B8CC 34a5f8eb
    add      r0, r6, r5, lsl #2       @ 0225B8D0 050186e0
    str      r4, [r0, #0x154]         @ 0225B8D4 544180e5
loc_0225B8D8:
    add      r5, r5, #1               @ 0225B8D8 015085e2
    cmp      r5, #4                   @ 0225B8DC 040055e3
    blt      sub_0225B8BC             @ 0225B8E0 f5ffffba
    pop      {r4, r5, r6, pc}         @ 0225B8E4 7080bde8

@ ======================================================================
@ sub_0225B8E8  [arm]  addr=0x0225B8E8 size=0xF0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225B8E8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225B8E8 f0412de9
    sub      sp, sp, #0x28            @ 0225B8EC 28d04de2
    mov      r8, r0                   @ 0225B8F0 0080a0e1
    ldr      r0, [r8, #0x150]         @ 0225B8F4 500198e5
    ldr      r3, [pc, #0xcc]          @ 0225B8F8 cc309fe5 | ptr 0x02262AAC
    add      r0, r8, r0, lsl #2       @ 0225B8FC 000188e0
    ldr      r0, [r0, #0x154]         @ 0225B900 540190e5
    lsl      r4, r1, #1               @ 0225B904 8140a0e1
    ldr      r1, [pc, #0xc0]          @ 0225B908 c0109fe5 | ptr 0x02262AAD
    mov      r7, r2                   @ 0225B90C 0270a0e1
    cmn      r0, #1                   @ 0225B910 010070e3
    ldrsb    r5, [r3, r4]             @ 0225B914 d45093e1
    ldrsb    r6, [r1, r4]             @ 0225B918 d46091e1
    beq      loc_0225B924             @ 0225B91C 0000000a
    bl       sub_02084DA4             @ 0225B920 1fa5f8eb
loc_0225B924:
    mov      r4, #0                   @ 0225B924 0040a0e3
    lsl      r3, r5, #3               @ 0225B928 8531a0e1
    lsl      r2, r6, #3               @ 0225B92C 8621a0e1
    mov      ip, #0x65                @ 0225B930 65c0a0e3
    mov      r1, #1                   @ 0225B934 0110a0e3
    mov      r0, #0x7f                @ 0225B938 7f00a0e3
    str      ip, [sp, #4]             @ 0225B93C 04c08de5
    str      r3, [sp, #8]             @ 0225B940 08308de5
    str      r4, [sp, #0x14]          @ 0225B944 14408de5
    str      r2, [sp, #0xc]           @ 0225B948 0c208de5
    strb     r1, [sp, #0x1d]          @ 0225B94C 1d10cde5
    strb     r0, [sp, #0x1c]          @ 0225B950 1c00cde5
    ldr      r0, [r8, #0x150]         @ 0225B954 500198e5
    add      ip, sp, #4               @ 0225B958 04c08de2
    add      r0, r8, r0, lsl #2       @ 0225B95C 000188e0
    add      r0, r0, #0x100           @ 0225B960 010c80e2
    strh     r5, [r0, #0x64]          @ 0225B964 b456c0e1
    ldr      r2, [r8, #0x150]         @ 0225B968 502198e5
    ldr      r0, [pc, #0x60]          @ 0225B96C 60009fe5
    add      r2, r8, r2, lsl #2       @ 0225B970 022188e0
    add      r2, r2, #0x100           @ 0225B974 012c82e2
    strh     r6, [r2, #0x66]          @ 0225B978 b666c2e1
    mov      r3, r4                   @ 0225B97C 0430a0e1
    str      ip, [sp]                 @ 0225B980 00c08de5
    mov      r2, #0xc                 @ 0225B984 0c20a0e3
    bl       sub_020849AC             @ 0225B988 07a4f8eb
    ldr      r2, [r8, #0x150]         @ 0225B98C 502198e5
    add      r1, r7, #0xc             @ 0225B990 0c1087e2
    add      r2, r8, r2, lsl #2       @ 0225B994 022188e0
    str      r0, [r2, #0x154]         @ 0225B998 540182e5
    ldr      r0, [r8, #0x150]         @ 0225B99C 500198e5
    and      r1, r1, #0xff            @ 0225B9A0 ff1001e2
    add      r0, r8, r0, lsl #2       @ 0225B9A4 000188e0
    ldr      r0, [r0, #0x154]         @ 0225B9A8 540190e5
    bl       sub_020850F0             @ 0225B9AC cfa5f8eb
    ldr      r0, [r8, #0x150]         @ 0225B9B0 500198e5
    add      r0, r0, #1               @ 0225B9B4 010080e2
    str      r0, [r8, #0x150]         @ 0225B9B8 500188e5
    cmp      r0, #4                   @ 0225B9BC 040050e3
    strge    r4, [r8, #0x150]         @ 0225B9C0 504188a5
    add      sp, sp, #0x28            @ 0225B9C4 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225B9C8 f081bde8
    .word    0x02262AAC          @ 0225B9CC
    .word    0x02262AAD          @ 0225B9D0
    .word    0x000009B7          @ 0225B9D4

@ ======================================================================
@ sub_0225B9D8  [arm]  addr=0x0225B9D8 size=0x1E4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225B9D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225B9D8 f84f2de9
    sub      sp, sp, #0x20            @ 0225B9DC 20d04de2
    mov      sl, r0                   @ 0225B9E0 00a0a0e1
    ldr      r7, [sl, #0x50]          @ 0225B9E4 50709ae5
    mov      r4, #0x3c                @ 0225B9E8 3c40a0e3
    mul      r0, r7, r4               @ 0225B9EC 970400e0
    ldr      r6, [sl, #0x54]          @ 0225B9F0 54609ae5
    mov      r8, r1                   @ 0225B9F4 0180a0e1
    mov      r1, r6                   @ 0225B9F8 0610a0e1
    bl       sub_02023F68             @ 0225B9FC 5921f7eb
    ldr      r1, [sl, #0x58]          @ 0225BA00 58109ae5
    rsb      r5, r0, #0x3c            @ 0225BA04 3c5060e2
    mul      r0, r1, r4               @ 0225BA08 910400e0
    .thumb
loc_0225BA0C:
    asrs     r6, r0, #0x20            @ 0225BA0C 0610
    b        loc_0225BD52             @ 0225BA0E a0e1
    .word    0xEBF72154          @ 0225BA10
    .word    0xE59F3198          @ 0225BA14
    .word    0xE1A01FA7          @ 0225BA18
    .word    0xE0C92793          @ 0225BA1C
    .word    0xE0879009          @ 0225BA20
    .word    0xE260603C          @ 0225BA24
    .word    0xE08192C9          @ 0225BA28
    .word    0xE3590000          @ 0225BA2C
    .word    0xDA000009          @ 0225BA30
    .word    0xE359000A          @ 0225BA34
    .word    0xCA000007          @ 0225BA38
    .word    0xE0C20793          @ 0225BA3C
    .word    0xE0872002          @ 0225BA40
    .word    0xE08122C2          @ 0225BA44
    .word    0xE0C10294          @ 0225BA48
    .word    0xE0572000          @ 0225BA4C
    .word    0x1A000001          @ 0225BA50
    .word    0xE3A00802          @ 0225BA54
    .word    0xEBFFE7D7          @ 0225BA58
    .word    0xE1550006          @ 0225BA5C
    .word    0x13550000          @ 0225BA60
    .word    0xDA000013          @ 0225BA64
    .word    0xE59A0078          @ 0225BA68
    .word    0xE1A02008          @ 0225BA6C
    .word    0xE0801105          @ 0225BA70
    .word    0xE5111004          @ 0225BA74
    .word    0xEBFFFF9A          @ 0225BA78
    .word    0xE59A005C          @ 0225BA7C
    .word    0xE1580000          @ 0225BA80
    .word    0x0A00000B          @ 0225BA84
    .word    0xDA000001          @ 0225BA88
    .word    0xE3A00902          @ 0225BA8C
    .word    0xEBFFE7C9          @ 0225BA90
    .word    0xE59A005C          @ 0225BA94
    .word    0xE1580000          @ 0225BA98
    .word    0xAA000001          @ 0225BA9C
    .word    0xE3A00801          @ 0225BAA0
    .word    0xEBFFE7C4          @ 0225BAA4
    .word    0xE59A0078          @ 0225BAA8
    .word    0xE1A01008          @ 0225BAAC
    .word    0xEB0002ED          @ 0225BAB0
    .word    0xE58A805C          @ 0225BAB4
    .word    0xE59F00F8          @ 0225BAB8
    .word    0xE3A09000          @ 0225BABC
    .word    0xE1D030B0          @ 0225BAC0
    .word    0xE1D020B2          @ 0225BAC4
    .word    0xE1D010B4          @ 0225BAC8
    .word    0xE1D000B6          @ 0225BACC
    .word    0xE1CD31B0          @ 0225BAD0
    .word    0xE1CD21B2          @ 0225BAD4
    .word    0xE1CD11B4          @ 0225BAD8
    .word    0xE1CD01B6          @ 0225BADC
    .word    0xE1A08003          @ 0225BAE0
    .word    0xE1A07002          @ 0225BAE4
    .word    0xE1A06001          @ 0225BAE8
    .word    0xE1A05000          @ 0225BAEC
    .word    0xE3A0B001          @ 0225BAF0
    .word    0xE3E04000          @ 0225BAF4
    .word    0xE59A0078          @ 0225BAF8
    .word    0xE0800109          @ 0225BAFC
    .word    0xE5900154          @ 0225BB00
    .word    0xE1500004          @ 0225BB04
    .word    0x0A000024          @ 0225BB08
    .word    0xEBF8A571          @ 0225BB0C
    .word    0xE3100040          @ 0225BB10
    .word    0x0A000021          @ 0225BB14
    .word    0xE1CD81B8          @ 0225BB18
    .word    0xE1CD71BA          @ 0225BB1C
    .word    0xE1CD61BC          @ 0225BB20
    .word    0xE1CD51BE          @ 0225BB24
    .hword   0x0078              @ 0225BB28
loc_0225BB2A:
    b        loc_0225B662             @ 0225BB2A 9ae5
    .word    0xE3A03066          @ 0225BB2C
    .word    0xE0801109          @ 0225BB30
    .word    0xE2811C01          @ 0225BB34
    .word    0xE1D116F4          @ 0225BB38
    .word    0xE2800F59          @ 0225BB3C
    .word    0xE1A02FA1          @ 0225BB40
    .word    0xE0621F81          @ 0225BB44
    .word    0xE0921FE1          @ 0225BB48
    .word    0xE0801109          @ 0225BB4C
    .word    0x13A02001          @ 0225BB50
    .word    0xE58DB000          @ 0225BB54
    .word    0xE3A0000A          @ 0225BB58
    .word    0xE58D0004          @ 0225BB5C
    .word    0xE28D0018          @ 0225BB60
    .word    0xE58D0008          @ 0225BB64
    .word    0xE58D100C          @ 0225BB68
    .word    0x03A02002          @ 0225BB6C
    .word    0xE1A0000B          @ 0225BB70
    .word    0xE1A0100B          @ 0225BB74
    .word    0xEBF8AFC3          @ 0225BB78
    .word    0xE59A0078          @ 0225BB7C
    .word    0xE0800109          @ 0225BB80
    .word    0xE5900154          @ 0225BB84
    .word    0xEBF8A485          @ 0225BB88
    .word    0xE3A00901          @ 0225BB8C
    .word    0xEBFFE789          @ 0225BB90
    .word    0xE59A0078          @ 0225BB94
    .word    0xE0800109          @ 0225BB98
    .word    0xE5804154          @ 0225BB9C
    .word    0xE2899001          @ 0225BBA0
    .word    0xE3590004          @ 0225BBA4
    .word    0xBAFFFFD2          @ 0225BBA8
    .hword   0xD020              @ 0225BBAC
loc_0225BBAE:
    b        loc_0225C0CC             @ 0225BBAE 8de2
    .word    0xE8BD8FF8          @ 0225BBB0
    .word    0x88888889          @ 0225BBB4
    .word    0x02260B08          @ 0225BBB8

@ ======================================================================
@ sub_0225BBBC  [arm]  addr=0x0225BBBC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BBBC:
    .arm
    ldr      r3, [r0, #0x78]          @ 0225BBBC 783090e5
    mov      r2, #0                   @ 0225BBC0 0020a0e3
    mvn      r0, #0                   @ 0225BBC4 0000e0e3

@ ======================================================================
@ sub_0225BBC8  [arm]  addr=0x0225BBC8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BBC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BBC8:
    .arm
    add      r1, r3, r2, lsl #2       @ 0225BBC8 021183e0
    ldr      r1, [r1, #0x154]         @ 0225BBCC 541191e5
    cmp      r1, r0                   @ 0225BBD0 000051e1
    movne    r0, #0                   @ 0225BBD4 0000a013
    bxne     lr                       @ 0225BBD8 1eff2f11
    add      r2, r2, #1               @ 0225BBDC 012082e2
    cmp      r2, #4                   @ 0225BBE0 040052e3
    blt      sub_0225BBC8             @ 0225BBE4 f7ffffba
    mov      r0, #1                   @ 0225BBE8 0100a0e3
    bx       lr                       @ 0225BBEC 1eff2fe1

@ ======================================================================
@ sub_0225BBF0  [arm]  addr=0x0225BBF0 size=0x190  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BBF0:
    .arm
    push     {r3, r4, r5, lr}         @ 0225BBF0 38402de9
    ldr      r2, [r0, #0x54]          @ 0225BBF4 542090e5
    ldr      ip, [pc, #0x17c]         @ 0225BBF8 7cc19fe5
    lsr      r1, r2, #0x1f            @ 0225BBFC a21fa0e1
    smull    r3, r5, ip, r2           @ 0225BC00 9c32c5e0
    add      r5, r2, r5               @ 0225BC04 055082e0
    add      r5, r1, r5, asr #5       @ 0225BC08 c55281e0
    mov      r4, #0x3c                @ 0225BC0C 3c40a0e3
    smull    r1, r3, r4, r5           @ 0225BC10 9415c3e0
    subs     r5, r2, r1               @ 0225BC14 015052e0
    mvn      r1, #0                   @ 0225BC18 0010e0e3
    popne    {r3, r4, r5, pc}         @ 0225BC1C 3880bd18
    ldr      r5, [r0, #0x50]          @ 0225BC20 505090e5
    smull    r4, r3, ip, r5           @ 0225BC24 9c45c3e0
    add      r3, r5, r3               @ 0225BC28 033085e0
    lsr      r4, r5, #0x1f            @ 0225BC2C a54fa0e1
    add      r3, r4, r3, asr #5       @ 0225BC30 c33284e0
    cmp      r3, #0xa                 @ 0225BC34 0a0053e3
    bne      loc_0225BC54             @ 0225BC38 0500001a
    ldr      r4, [r0, #0x1c]          @ 0225BC3C 1c4090e5
    tst      r4, #0x80000             @ 0225BC40 020714e3
    orreq    r1, r4, #0x80000         @ 0225BC44 02178403
    streq    r1, [r0, #0x1c]          @ 0225BC48 1c108005
    moveq    r1, #0x18                @ 0225BC4C 1810a003
    beq      loc_0225BD60             @ 0225BC50 4200000a
loc_0225BC54:
    ldr      r4, [pc, #0x120]         @ 0225BC54 20419fe5
    lsr      ip, r2, #0x1f            @ 0225BC58 a2cfa0e1
    smull    lr, r5, r4, r2           @ 0225BC5C 94e2c5e0
    add      r5, r2, r5               @ 0225BC60 055082e0
    add      r5, ip, r5, asr #5       @ 0225BC64 c5528ce0
    cmp      r5, #0x3c                @ 0225BC68 3c0055e3
    bgt      loc_0225BC80             @ 0225BC6C 030000ca
    bge      loc_0225BD18             @ 0225BC70 280000aa
    cmp      r5, #0x1e                @ 0225BC74 1e0055e3
    beq      loc_0225BD44             @ 0225BC78 3100000a
    b        loc_0225BD60             @ 0225BC7C 370000ea
loc_0225BC80:
    cmp      r5, #0x5a                @ 0225BC80 5a0055e3
    bgt      loc_0225BC90             @ 0225BC84 010000ca
    beq      loc_0225BCD8             @ 0225BC88 1200000a
    b        loc_0225BD60             @ 0225BC8C 330000ea
loc_0225BC90:
    cmp      r5, #0x78                @ 0225BC90 780055e3
    bne      loc_0225BD60             @ 0225BC94 3100001a
    cmp      r3, #0x50                @ 0225BC98 500053e3
    bne      loc_0225BCB8             @ 0225BC9C 0500001a
    ldr      r2, [r0, #0x1c]          @ 0225BCA0 1c2090e5
    tst      r2, #0x4000              @ 0225BCA4 010912e3
    orreq    r1, r2, #0x4000          @ 0225BCA8 01198203
    streq    r1, [r0, #0x1c]          @ 0225BCAC 1c108005
    moveq    r1, #0x13                @ 0225BCB0 1310a003
    beq      loc_0225BD60             @ 0225BCB4 2900000a
loc_0225BCB8:
    cmp      r3, #0x28                @ 0225BCB8 280053e3
    bne      loc_0225BD60             @ 0225BCBC 2700001a
    ldr      r2, [r0, #0x1c]          @ 0225BCC0 1c2090e5
    tst      r2, #0x10000             @ 0225BCC4 010812e3
    orreq    r1, r2, #0x10000         @ 0225BCC8 01188203
    streq    r1, [r0, #0x1c]          @ 0225BCCC 1c108005
    moveq    r1, #0x15                @ 0225BCD0 1510a003
    b        loc_0225BD60             @ 0225BCD4 210000ea
loc_0225BCD8:
    cmp      r3, #0x3c                @ 0225BCD8 3c0053e3
    bne      loc_0225BCF8             @ 0225BCDC 0500001a
    ldr      r2, [r0, #0x1c]          @ 0225BCE0 1c2090e5
    tst      r2, #0x8000              @ 0225BCE4 020912e3
    orreq    r1, r2, #0x8000          @ 0225BCE8 02198203
    .thumb
    asrs     r4, r3, #0x20            @ 0225BCEC 1c10
    lsls     r0, r0, #0x16            @ 0225BCEE 8005
    asrs     r4, r2, #0x20            @ 0225BCF0 1410
    lsls     r0, r4, #0xe             @ 0225BCF2 a003
    movs     r1, r3                   @ 0225BCF4 1900
    lsrs     r0, r0, #8               @ 0225BCF6 000a
loc_0225BCF8:
    movs     r6, r3                   @ 0225BCF8 1e00
    b        loc_0225C3A4             @ 0225BCFA 53e3
    .word    0x1A000017          @ 0225BCFC
    .word    0xE590201C          @ 0225BD00
    .word    0xE3120802          @ 0225BD04
    .word    0x03821802          @ 0225BD08
    .word    0x0580101C          @ 0225BD0C
    .word    0x03A01016          @ 0225BD10
    .word    0xEA000011          @ 0225BD14
    .arm
loc_0225BD18:
    cmp      r3, #0x28                @ 0225BD18 280053e3
    bne      loc_0225BD38             @ 0225BD1C 0500001a
    ldr      r2, [r0, #0x1c]          @ 0225BD20 1c2090e5
    tst      r2, #0x10000             @ 0225BD24 010812e3
    orreq    r1, r2, #0x10000         @ 0225BD28 01188203
    streq    r1, [r0, #0x1c]          @ 0225BD2C 1c108005
    moveq    r1, #0x15                @ 0225BD30 1510a003
    beq      loc_0225BD60             @ 0225BD34 0900000a
loc_0225BD38:
    cmp      r3, #0x14                @ 0225BD38 140053e3
    bne      loc_0225BD60             @ 0225BD3C 0700001a
    b        loc_0225BD4C             @ 0225BD40 010000ea
loc_0225BD44:
    cmp      r3, #0x14                @ 0225BD44 140053e3
    bne      loc_0225BD60             @ 0225BD48 0400001a
loc_0225BD4C:
    ldr      r2, [r0, #0x1c]          @ 0225BD4C 1c2090e5
    tst      r2, #0x40000             @ 0225BD50 010712e3
    orreq    r1, r2, #0x40000         @ 0225BD54 01178203
    streq    r1, [r0, #0x1c]          @ 0225BD58 1c108005
    moveq    r1, #0x17                @ 0225BD5C 1710a003
loc_0225BD60:
    cmn      r1, #1                   @ 0225BD60 010071e3
    popeq    {r3, r4, r5, pc}         @ 0225BD64 3880bd08
    mov      r0, r1                   @ 0225BD68 0100a0e1
    mov      r1, #0x78                @ 0225BD6C 7810a0e3
    mov      r2, #0                   @ 0225BD70 0020a0e3
    bl       sub_0225C4A4             @ 0225BD74 ca0100eb
    pop      {r3, r4, r5, pc}         @ 0225BD78 3880bde8
    .word    0x88888889          @ 0225BD7C

@ ======================================================================
@ sub_0225BD80  [arm]  addr=0x0225BD80 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BD80:
    .arm
    push     {r3, lr}                 @ 0225BD80 08402de9
    ldr      r0, [pc, #0x28]          @ 0225BD84 28009fe5
    ldr      r2, [r0]                 @ 0225BD88 002090e5
    cmp      r2, #0                   @ 0225BD8C 000052e3
    .thumb
loc_0225BD90:
    movs     r0, r0                   @ 0225BD90 0000
    lsls     r0, r4, #0xe             @ 0225BD92 a003
    strh     r0, [r1]                 @ 0225BD94 0880
    lsrs     r5, r7, #2               @ 0225BD96 bd08
    asrs     r0, r2, #1               @ 0225BD98 5010
    b        loc_0225B8C2             @ 0225BD9A 92e5
    .word    0xE3A0003C          @ 0225BD9C
    .word    0xE0000091          @ 0225BDA0
    .word    0xE5921054          @ 0225BDA4
    .word    0xEBF7206E          @ 0225BDA8
    .word    0xE260003C          @ 0225BDAC
    .word    0xE8BD8008          @ 0225BDB0
    .word    0x02263EA4          @ 0225BDB4

@ ======================================================================
@ sub_0225BDB8  [arm]  addr=0x0225BDB8 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BDB8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225BDB8 f04f2de9
    sub      sp, sp, #0x1c            @ 0225BDBC 1cd04de2
    ldr      r1, [pc, #0xdc]          @ 0225BDC0 dc109fe5 | ptr 0x02260B00
    mov      sl, r0                   @ 0225BDC4 00a0a0e1
    ldrh     r3, [r1]                 @ 0225BDC8 b030d1e1
    ldrh     r2, [r1, #2]             @ 0225BDCC b220d1e1
    ldr      r7, [pc, #0xd0]          @ 0225BDD0 d0709fe5 | ptr 0x02262AAC
    strh     r3, [sp, #0x14]          @ 0225BDD4 b431cde1
    strh     r2, [sp, #0x16]          @ 0225BDD8 b621cde1
    ldrh     r2, [r1, #4]             @ 0225BDDC b420d1e1
    ldrh     r0, [r1, #6]             @ 0225BDE0 b600d1e1
    add      r8, sp, #0x14            @ 0225BDE4 14808de2
    mov      sb, #0                   @ 0225BDE8 0090a0e3
    strh     r2, [sp, #0x18]          @ 0225BDEC b821cde1
    strh     r0, [sp, #0x1a]          @ 0225BDF0 ba01cde1
    mov      r4, #4                   @ 0225BDF4 0440a0e3
    mov      fp, #2                   @ 0225BDF8 02b0a0e3
    mov      r6, #0xa                 @ 0225BDFC 0a60a0e3
    add      r5, sp, #0x10            @ 0225BE00 10508de2

@ ======================================================================
@ sub_0225BE04  [arm]  addr=0x0225BE04 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE04
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BE04:
    .arm
    ldr      r0, [pc, #0xa0]          @ 0225BE04 a0009fe5
    ldr      r1, [r0]                 @ 0225BE08 001090e5
    ldr      r0, [r1, #0x78]          @ 0225BE0C 780091e5
    ldr      r0, [r0, sb, lsl #2]     @ 0225BE10 090190e7
    lsl      r0, r0, #1               @ 0225BE14 8000a0e1
    ldrsb    r0, [r7, r0]             @ 0225BE18 d00097e1
    strh     r0, [sp, #0x10]          @ 0225BE1C b001cde1
    ldr      r0, [r1, #0x78]          @ 0225BE20 780091e5
    ldrsh    r3, [sp, #0x10]          @ 0225BE24 f031dde1
    ldr      r0, [r0, sb, lsl #2]     @ 0225BE28 090190e7
    add      r0, r7, r0, lsl #1       @ 0225BE2C 800087e0
    ldrsb    r2, [r0, #1]             @ 0225BE30 d120d0e1
    lsr      r1, r3, #0x1f            @ 0225BE34 a31fa0e1
    rsb      r0, r1, r3, lsl #31      @ 0225BE38 830f61e0
    adds     r0, r1, r0, ror #31      @ 0225BE3C e00f91e0
    strh     r2, [sp, #0x12]          @ 0225BE40 b221cde1
    movne    r2, #1                   @ 0225BE44 0120a013
    moveq    r2, #2                   @ 0225BE48 0220a003
    cmp      sb, sl                   @ 0225BE4C 0a0059e1
    bge      loc_0225BE70             @ 0225BE50 060000aa
    mov      r0, #1                   @ 0225BE54 0100a0e3
    stm      sp, {r0, r6, r8}         @ 0225BE58 41018de8
    mov      r1, r0                   @ 0225BE5C 0010a0e1
    mov      r3, #0x66                @ 0225BE60 6630a0e3
    str      r5, [sp, #0xc]           @ 0225BE64 0c508de5
    bl       sub_02087A8C             @ 0225BE68 07aff8eb
    b        loc_0225BE90             @ 0225BE6C 070000ea
loc_0225BE70:
    stm      sp, {r4, fp}             @ 0225BE70 10088de8
    mov      r0, #0                   @ 0225BE74 0000a0e3
    str      r0, [sp, #8]             @ 0225BE78 08008de5
    mov      r1, r2                   @ 0225BE7C 0210a0e1
    mov      r2, r3                   @ 0225BE80 0320a0e1
    ldrsh    r3, [sp, #0x12]          @ 0225BE84 f231dde1
    mov      r0, #1                   @ 0225BE88 0100a0e3
    bl       sub_0207D4F4             @ 0225BE8C 9885f8eb
loc_0225BE90:
    add      sb, sb, #1               @ 0225BE90 019089e2
    cmp      sb, #0x3c                @ 0225BE94 3c0059e3
    blt      sub_0225BE04             @ 0225BE98 d9ffffba
    add      sp, sp, #0x1c            @ 0225BE9C 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225BEA0 f08fbde8
    .word    0x02260B00          @ 0225BEA4
    .word    0x02262AAC          @ 0225BEA8
    .word    0x02263EA4          @ 0225BEAC

@ ======================================================================
@ sub_0225BEB0  [arm]  addr=0x0225BEB0 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C66C, sub_0225BDB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BEB0:
    .arm
    push     {r3, r4, r5, lr}         @ 0225BEB0 38402de9
    ldr      r4, [r0, #0x54]          @ 0225BEB4 544090e5
    ldr      r2, [pc, #0x50]          @ 0225BEB8 50209fe5
    lsl      r3, r4, #1               @ 0225BEBC 8430a0e1
    smull    r1, ip, r2, r3           @ 0225BEC0 9213cce0
    ldr      r5, [r0, #0x50]          @ 0225BEC4 505090e5
    add      ip, ip, r3, lsr #31      @ 0225BEC8 a3cf8ce0
    cmp      r5, ip                   @ 0225BECC 0c0055e1
    movge    r1, #0                   @ 0225BED0 0010a0a3
    bge      loc_0225BEEC             @ 0225BED4 040000aa
    smull    r1, r3, r2, r4           @ 0225BED8 9214c3e0
    add      r3, r3, r4, lsr #31      @ 0225BEDC a43f83e0
    mov      r1, #1                   @ 0225BEE0 0110a0e3
    cmp      r5, r3                   @ 0225BEE4 030055e1
    movle    r1, #2                   @ 0225BEE8 0210a0d3
loc_0225BEEC:
    ldr      r0, [r0, #0x78]          @ 0225BEEC 780090e5
    bl       sub_0225C66C             @ 0225BEF0 dd0100eb
    mov      r0, #0x3c                @ 0225BEF4 3c00a0e3
    mul      r0, r5, r0               @ 0225BEF8 950000e0
    mov      r1, r4                   @ 0225BEFC 0410a0e1
    bl       sub_02023F68             @ 0225BF00 1820f7eb
    rsb      r0, r0, #0x3c            @ 0225BF04 3c0060e2
    bl       sub_0225BDB8             @ 0225BF08 aaffffeb
    pop      {r3, r4, r5, pc}         @ 0225BF0C 3880bde8
    .word    0x55555556          @ 0225BF10

@ ======================================================================
@ sub_0225BF14  [arm]  addr=0x0225BF14 size=0x168  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225BF14:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0225BF14 f0472de9
    sub      sp, sp, #0x58            @ 0225BF18 58d04de2
    mov      sl, r0                   @ 0225BF1C 00a0a0e1
    ldr      r0, [sl, #0x74]          @ 0225BF20 74009ae5
    mov      sb, #0                   @ 0225BF24 0090a0e3
    str      sb, [r0]                 @ 0225BF28 009080e5
    ldr      r0, [sl, #0x74]          @ 0225BF2C 74009ae5
    mov      r1, #0x64                @ 0225BF30 6410a0e3
    str      r1, [r0, #0x28]          @ 0225BF34 281080e5
    ldr      r0, [sl, #0x74]          @ 0225BF38 74009ae5
    mov      r8, #1                   @ 0225BF3C 0180a0e3
    str      sb, [r0, #0x2c]          @ 0225BF40 2c9080e5
    ldr      r1, [sl, #0x74]          @ 0225BF44 74109ae5
    mov      r0, r8                   @ 0225BF48 0800a0e1
    str      sb, [r1, #0x24]          @ 0225BF4C 249081e5
    ldr      r3, [sl, #0x74]          @ 0225BF50 74309ae5
    mov      r1, sb                   @ 0225BF54 0910a0e1
    ldr      r2, [r3, #0x28]          @ 0225BF58 282093e5
    ldr      r3, [r3, #0x2c]          @ 0225BF5C 2c3093e5
    bl       sub_0207FEA8             @ 0225BF60 d08ff8eb
    mov      r7, #0x65                @ 0225BF64 6570a0e3
    mov      r0, #0x78                @ 0225BF68 7800a0e3
    mov      r4, #0xa                 @ 0225BF6C 0a40a0e3
    ldr      r5, [pc, #0x100]         @ 0225BF70 00519fe5
    str      r0, [sp, #0x3c]          @ 0225BF74 3c008de5
    add      r6, sp, #0x34            @ 0225BF78 34608de2
    str      r7, [sp, #0x34]          @ 0225BF7C 34708de5
    str      r8, [sp, #0x44]          @ 0225BF80 44808de5
    str      sb, [sp, #0x38]          @ 0225BF84 38908de5
    strb     sb, [sp, #0x4c]          @ 0225BF88 4c90cde5
    strb     sb, [sp, #0x4d]          @ 0225BF8C 4d90cde5
    mov      r0, r5                   @ 0225BF90 0500a0e1
    mov      r1, r8                   @ 0225BF94 0810a0e1
    str      r6, [sp]                 @ 0225BF98 00608de5
    mov      r2, r4                   @ 0225BF9C 0420a0e1
    mov      r3, sb                   @ 0225BFA0 0930a0e1
    bl       sub_020849AC             @ 0225BFA4 80a2f8eb
    ldr      r2, [sl, #0x74]          @ 0225BFA8 74209ae5
    mov      r1, #2                   @ 0225BFAC 0210a0e3
    str      r0, [r2, #4]             @ 0225BFB0 040082e5
    ldr      r0, [sl, #0x74]          @ 0225BFB4 74009ae5
    ldr      r0, [r0, #4]             @ 0225BFB8 040090e5
    bl       sub_02085084             @ 0225BFBC 30a4f8eb
    mov      r1, #0x80                @ 0225BFC0 8010a0e3
    str      r1, [sp, #0x38]          @ 0225BFC4 38108de5
    mov      r1, #0x60                @ 0225BFC8 6010a0e3
    str      r1, [sp, #0x3c]          @ 0225BFCC 3c108de5
    str      r7, [sp, #0x34]          @ 0225BFD0 34708de5
    str      sb, [sp, #0x44]          @ 0225BFD4 44908de5
    strb     r8, [sp, #0x4c]          @ 0225BFD8 4c80cde5
    strb     r8, [sp, #0x4d]          @ 0225BFDC 4d80cde5
    mov      r0, r5                   @ 0225BFE0 0500a0e1
    str      r6, [sp]                 @ 0225BFE4 00608de5
    mov      r1, r8                   @ 0225BFE8 0810a0e1
    mov      r2, r4                   @ 0225BFEC 0420a0e1
    mov      r3, sb                   @ 0225BFF0 0930a0e1
    bl       sub_020849AC             @ 0225BFF4 6ca2f8eb
    ldr      r1, [sl, #0x74]          @ 0225BFF8 74109ae5
    mov      r5, #0x12                @ 0225BFFC 1250a0e3
    str      r0, [r1, #8]             @ 0225C000 080081e5
    ldr      r0, [sl, #0x74]          @ 0225C004 74009ae5
    mov      r1, r5                   @ 0225C008 0510a0e1
    ldr      r0, [r0, #8]             @ 0225C00C 080090e5
    bl       sub_02085084             @ 0225C010 1ba4f8eb
    mov      r0, #4                   @ 0225C014 0400a0e3
    str      r0, [sp, #0xc]           @ 0225C018 0c008de5
    strh     r0, [sp, #0x26]          @ 0225C01C b602cde1
    mov      r0, #0xf                 @ 0225C020 0f00a0e3
    str      r0, [sp, #0x14]          @ 0225C024 14008de5
    mov      r0, #3                   @ 0225C028 0300a0e3
    str      r0, [sp, #0x18]          @ 0225C02C 18008de5
    mov      r0, #0x16                @ 0225C030 1600a0e3
    strh     r0, [sp, #0x24]          @ 0225C034 b402cde1
    sub      r0, r0, #0x17            @ 0225C038 170040e2
    strh     r4, [sp, #0x28]          @ 0225C03C b842cde1
    strh     r5, [sp, #0x2a]          @ 0225C040 ba52cde1
    str      r8, [sp, #4]             @ 0225C044 04808de5
    str      sb, [sp, #8]             @ 0225C048 08908de5
    str      r8, [sp, #0x10]          @ 0225C04C 10808de5
    str      r8, [sp, #0x20]          @ 0225C050 20808de5
    str      sb, [sp, #0x1c]          @ 0225C054 1c908de5
    strh     sb, [sp, #0x2c]          @ 0225C058 bc92cde1
    strh     r0, [sp, #0x32]          @ 0225C05C b203cde1
    ldr      r0, [sl, #0x74]          @ 0225C060 74009ae5
    add      r1, sp, #4               @ 0225C064 04108de2
    add      r0, r0, #0x30            @ 0225C068 300080e2
    bl       thunk_02088E5C           @ 0225C06C 7ab3f8eb
    add      sp, sp, #0x58            @ 0225C070 58d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0225C074 f087bde8
    .word    0x000009C2          @ 0225C078

@ ======================================================================
@ sub_0225C07C  [arm]  addr=0x0225C07C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C468
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C07C:
    .arm
    push     {r4, lr}                 @ 0225C07C 10402de9
    mov      r4, r0                   @ 0225C080 0040a0e1
    ldr      r0, [r4, #0x74]          @ 0225C084 740094e5
    add      r0, r0, #0x30            @ 0225C088 300080e2
    bl       sub_02089218             @ 0225C08C 61b4f8eb
    ldr      r0, [r4, #0x74]          @ 0225C090 740094e5
    ldr      r0, [r0, #4]             @ 0225C094 040090e5
    bl       sub_02084DA4             @ 0225C098 41a3f8eb
    ldr      r0, [r4, #0x74]          @ 0225C09C 740094e5
    ldr      r0, [r0, #8]             @ 0225C0A0 080090e5
    bl       sub_02084DA4             @ 0225C0A4 3ea3f8eb
    mov      r0, r4                   @ 0225C0A8 0400a0e1
    bl       sub_0225C468             @ 0225C0AC ed0000eb
    mov      r0, #1                   @ 0225C0B0 0100a0e3
    bl       sub_0207FF4C             @ 0225C0B4 a48ff8eb
    pop      {r4, pc}                 @ 0225C0B8 1080bde8

@ ======================================================================
@ sub_0225C0BC  [arm]  addr=0x0225C0BC size=0x19E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C0BC:
    .arm
    push     {r4, lr}                 @ 0225C0BC 10402de9
    mov      r4, r0                   @ 0225C0C0 0040a0e1
    ldr      r1, [r4, #0x1c]          @ 0225C0C4 1c1094e5
    tst      r1, #0x80                @ 0225C0C8 800011e3
    .thumb
loc_0225C0CC:
    movs     r4, r0                   @ 0225C0CC 0400
    lsrs     r0, r0, #8               @ 0225C0CE 000a
    lsls     r2, r2, #3               @ 0225C0D0 d200
    add.w    r0, r0, ip, lsr #32      @ 0225C0D2 00eb1c00
    b        loc_0225BC02             @ 0225C0D6 94e5
    .word    0xE3C000C0          @ 0225C0D8
    .word    0xE584001C          @ 0225C0DC
    .word    0xEA00003D          @ 0225C0E0
    .word    0xE3110040          @ 0225C0E4
    .word    0x0A00001E          @ 0225C0E8
    .word    0xE5943074          @ 0225C0EC
    .word    0xE593201C          @ 0225C0F0
    .word    0xE3720001          @ 0225C0F4
    .word    0x1A000001          @ 0225C0F8
    .word    0xEB0000D9          @ 0225C0FC
    .word    0xEA000015          @ 0225C100
    .word    0xE593100C          @ 0225C104
    .word    0xE5930018          @ 0225C108
    .word    0xE1510000          @ 0225C10C
    .word    0x05930010          @ 0225C110
    .word    0x01500002          @ 0225C114
    .word    0x0A000001          @ 0225C118
    .word    0xE3A000F3          @ 0225C11C
    .word    0xEBF8C02B          @ 0225C120
    .word    0xE5942074          @ 0225C124
    .word    0xE1A00004          @ 0225C128
    .word    0xE592101C          @ 0225C12C
    .word    0xE5922018          @ 0225C130
    .word    0xEB00005B          @ 0225C134
    .word    0xE5941074          @ 0225C138
    .word    0xE591001C          @ 0225C13C
    .word    0xE5810010          @ 0225C140
    .word    0xE5941074          @ 0225C144
    .word    0xE5910018          @ 0225C148
    .word    0xE581000C          @ 0225C14C
    .word    0xE5941074          @ 0225C150
    .word    0xE5910020          @ 0225C154
    .word    0xE5810014          @ 0225C158
    .word    0xE594001C          @ 0225C15C
    .word    0xE3C00040          @ 0225C160
    .word    0xEAFFFFDC          @ 0225C164
    .word    0xE5940074          @ 0225C168
    .word    0xE5900000          @ 0225C16C
    .word    0xE3100001          @ 0225C170
    .word    0x0A000002          @ 0225C174
    .word    0xEBF87C7C          @ 0225C178
    .word    0xE3500000          @ 0225C17C
    .word    0x1A000007          @ 0225C180
    .word    0xE5940074          @ 0225C184
    .word    0xE5900000          @ 0225C188
    .word    0xE3100002          @ 0225C18C
    .word    0x0A000005          @ 0225C190
    .word    0xEBF87889          @ 0225C194
    .word    0xE59F1104          @ 0225C198
    .word    0xE1100001          @ 0225C19C
    .word    0x0A000001          @ 0225C1A0
    .word    0xE1A00004          @ 0225C1A4
    .word    0xEB00009C          @ 0225C1A8
    .word    0xE5941074          @ 0225C1AC
    .word    0xE5910014          @ 0225C1B0
    .word    0xE3500000          @ 0225C1B4
    .word    0xDA000007          @ 0225C1B8
    .word    0xE2400001          @ 0225C1BC
    .word    0xE5810014          @ 0225C1C0
    .word    0xE5940074          @ 0225C1C4
    .word    0xE5900014          @ 0225C1C8
    .word    0xE3500001          @ 0225C1CC
    .word    0xAA000001          @ 0225C1D0
    .word    0xE1A00004          @ 0225C1D4
    .word    0xEB000090          @ 0225C1D8
    .word    0xE5941074          @ 0225C1DC
    .word    0xE5910024          @ 0225C1E0
    .word    0xE3500000          @ 0225C1E4
    .word    0x0A000010          @ 0225C1E8
    .word    0xE2400001          @ 0225C1EC
    .word    0xE5810024          @ 0225C1F0
    .word    0xE5940074          @ 0225C1F4
    .word    0xE5900024          @ 0225C1F8
    .word    0xE3500000          @ 0225C1FC
    .word    0xDA000005          @ 0225C200
    .word    0xE3A00008          @ 0225C204
    .word    0xEBF873F9          @ 0225C208
    .word    0xE3A01000          @ 0225C20C
    .word    0xE1A03001          @ 0225C210
    .word    0xE2402002          @ 0225C214
    .word    0xEA000002          @ 0225C218
    .word    0xE3A01000          @ 0225C21C
    .word    0xE1A02001          @ 0225C220
    .word    0xE1A03001          @ 0225C224
    .word    0xE3A00001          @ 0225C228
    .word    0xEBF88E47          @ 0225C22C
    .word    0xE5941074          @ 0225C230
    .word    0xE5910028          @ 0225C234
    .word    0xE3500032          @ 0225C238
    .word    0xDA000006          @ 0225C23C
    .word    0xE2400002          @ 0225C240
    .word    0xE5810028          @ 0225C244
    .word    0xE5941074          @ 0225C248
    .word    0xE5910028          @ 0225C24C
    .word    0xE3500032          @ 0225C250
    .word    0xB3A00032          @ 0225C254
    .hword   0x0028              @ 0225C258

@ ======================================================================
@ thunk_0225C25A  [thumb]  addr=0x0225C25A size=0x4E  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0225C25A:
    .thumb
    push     {r0, r7, lr}             @ 0225C25A 81b5
    asrs     r4, r6, #1               @ 0225C25C 7410
    b        loc_0225BD8A             @ 0225C25E 94e5
    .word    0xE591002C          @ 0225C260
    .word    0xE3500014          @ 0225C264
    .word    0xAA000006          @ 0225C268
    .word    0xE2800001          @ 0225C26C
    .word    0xE581002C          @ 0225C270
    .word    0xE5941074          @ 0225C274
    .word    0xE591002C          @ 0225C278
    .word    0xE3500014          @ 0225C27C
    .word    0xC3A00014          @ 0225C280
    .word    0xC581002C          @ 0225C284
    .word    0xE5941074          @ 0225C288
    .word    0xE3A00001          @ 0225C28C
    .word    0xE5912028          @ 0225C290
    .word    0xE591302C          @ 0225C294
    .word    0xE3A01000          @ 0225C298
    .word    0xEBF88F01          @ 0225C29C
    .word    0xE8BD8010          @ 0225C2A0
    .word    0x00002F0F          @ 0225C2A4

@ ======================================================================
@ sub_0225C2A8  [arm]  addr=0x0225C2A8 size=0x178  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C468
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225C2A8:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0225C2A8 f0402de9
    sub      sp, sp, #0x2c            @ 0225C2AC 2cd04de2
    mov      r7, r1                   @ 0225C2B0 0170a0e1
    mvn      r6, #0                   @ 0225C2B4 0060e0e3
    mov      r5, r0                   @ 0225C2B8 0050a0e1
    mov      r4, r2                   @ 0225C2BC 0240a0e1
    cmp      r7, r6                   @ 0225C2C0 060057e1
    bne      loc_0225C2D0             @ 0225C2C4 0100001a
    bl       sub_0225C468             @ 0225C2C8 660000eb
    b        loc_0225C32C             @ 0225C2CC 160000ea
loc_0225C2D0:
    ldr      r0, [r5, #0x74]          @ 0225C2D0 740095e5
    add      r0, r0, #0x30            @ 0225C2D4 300080e2
    bl       sub_020892D0             @ 0225C2D8 fcb3f8eb
    mov      r0, r7                   @ 0225C2DC 0700a0e1
    bl       msg_setup_pack3_slot6    @ 0225C2E0 6aa8faeb
    mov      r0, r7                   @ 0225C2E4 0700a0e1
    bl       format_021064D8          @ 0225C2E8 7aa8faeb
    ldr      r1, [r5, #0x74]          @ 0225C2EC 741095e5
    mov      r2, #0x40                @ 0225C2F0 4020a0e3
    add      r1, r1, #0x80            @ 0225C2F4 801081e2
    bl       msg_expand_escapes       @ 0225C2F8 9021f9eb
    ldr      r7, [r5, #0x74]          @ 0225C2FC 747095e5
    mov      r1, #0                   @ 0225C300 0010a0e3
    str      r6, [sp]                 @ 0225C304 00608de5
    add      r0, r7, #0x80            @ 0225C308 800087e2
    str      r0, [sp, #4]             @ 0225C30C 04008de5
    add      r0, r7, #0x30            @ 0225C310 300087e2
    mov      r2, r1                   @ 0225C314 0120a0e1
    mov      r3, r1                   @ 0225C318 0130a0e1
    bl       sub_0208927C             @ 0225C31C d6b3f8eb
    add      r0, r7, #0x30            @ 0225C320 300087e2
    bl       sub_020892A4             @ 0225C324 deb3f8eb
    bl       thunk_02106530           @ 0225C328 80a8faeb
loc_0225C32C:
    ands     r6, r4, #0x1000          @ 0225C32C 016a14e2
    bne      loc_0225C340             @ 0225C330 0200001a
    ldr      r0, [r5, #0x1c]          @ 0225C334 1c0095e5
    tst      r0, #0x400               @ 0225C338 010b10e3
    bne      loc_0225C354             @ 0225C33C 0400001a
loc_0225C340:
    cmp      r6, #0                   @ 0225C340 000056e3
    beq      loc_0225C3C0             @ 0225C344 1d00000a
    ldr      r0, [r5, #0x1c]          @ 0225C348 1c0095e5
    tst      r0, #0x400               @ 0225C34C 010b10e3
    bne      loc_0225C3C0             @ 0225C350 1a00001a
loc_0225C354:
    ldr      r0, [r5, #0x74]          @ 0225C354 740095e5
    ldr      r0, [r0, #4]             @ 0225C358 040090e5
    bl       sub_02084DA4             @ 0225C35C 90a2f8eb
    mov      r3, #0                   @ 0225C360 0030a0e3
    bic      r4, r4, #0x1000          @ 0225C364 014ac4e3
    mov      ip, #0x65                @ 0225C368 65c0a0e3
    mov      r2, #0x78                @ 0225C36C 7820a0e3
    str      r2, [sp, #0x10]          @ 0225C370 10208de5
    ldr      r0, [pc, #0x9c]          @ 0225C374 9c009fe5
    cmp      r6, #0                   @ 0225C378 000056e3
    ldreq    r0, [pc, #0x98]          @ 0225C37C 98009f05
    add      r1, sp, #8               @ 0225C380 08108de2
    str      ip, [sp, #8]             @ 0225C384 08c08de5
    str      r4, [sp, #0x18]          @ 0225C388 18408de5
    str      r3, [sp, #0xc]           @ 0225C38C 0c308de5
    strb     r3, [sp, #0x20]          @ 0225C390 2030cde5
    strb     r3, [sp, #0x21]          @ 0225C394 2130cde5
    str      r1, [sp]                 @ 0225C398 00108de5
    mov      r1, #1                   @ 0225C39C 0110a0e3
    mov      r2, #0xa                 @ 0225C3A0 0a20a0e3
    .thumb
loc_0225C3A4:
    adr      r1, #0x200               @ 0225C3A4 80a1
    .hword   0xEBF8              @ 0225C3A6
    .word    0xE5951074          @ 0225C3A8
    .word    0xE5810004          @ 0225C3AC
    .word    0xE595001C          @ 0225C3B0
    .word    0xE2200B01          @ 0225C3B4
    .word    0xE585001C          @ 0225C3B8
    .word    0xEA000003          @ 0225C3BC
    .arm
loc_0225C3C0:
    ldr      r0, [r5, #0x74]          @ 0225C3C0 740095e5
    bic      r1, r4, #0x1000          @ 0225C3C4 011ac4e3
    ldr      r0, [r0, #4]             @ 0225C3C8 040090e5
    bl       sub_02084F00             @ 0225C3CC cba2f8eb
    ldr      r0, [r5, #0x74]          @ 0225C3D0 740095e5
    mov      r4, #2                   @ 0225C3D4 0240a0e3
    ldr      r0, [r0, #4]             @ 0225C3D8 040090e5
    mov      r1, r4                   @ 0225C3DC 0410a0e1
    bl       sub_020850AC             @ 0225C3E0 31a3f8eb
    ldr      r0, [r5, #0x74]          @ 0225C3E4 740095e5
    mov      r1, r4                   @ 0225C3E8 0410a0e1
    ldr      r0, [r0, #8]             @ 0225C3EC 080090e5
    bl       sub_020850AC             @ 0225C3F0 2da3f8eb
    mov      r1, #0                   @ 0225C3F4 0010a0e3
    ldr      r4, [r5, #0x74]          @ 0225C3F8 744095e5
    mov      r2, r1                   @ 0225C3FC 0120a0e1
    mov      r3, r1                   @ 0225C400 0130a0e1
    mov      r0, #1                   @ 0225C404 0100a0e3
    str      r1, [r4, #0x24]          @ 0225C408 241084e5
    bl       sub_0207FB50             @ 0225C40C cf8df8eb
    add      sp, sp, #0x2c            @ 0225C410 2cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0225C414 f080bde8
    .word    0x000009CA          @ 0225C418
    .word    0x000009C2          @ 0225C41C

@ ======================================================================
@ sub_0225C420  [arm]  addr=0x0225C420 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C468
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225C420:
    .arm
    push     {r3, r4, r5, lr}         @ 0225C420 38402de9
    mov      r5, r0                   @ 0225C424 0050a0e1
    bl       sub_0225C468             @ 0225C428 0e0000eb
    ldr      r0, [r5, #0x74]          @ 0225C42C 740095e5
    mov      r4, #2                   @ 0225C430 0240a0e3
    ldr      r0, [r0, #4]             @ 0225C434 040090e5
    mov      r1, r4                   @ 0225C438 0410a0e1
    bl       sub_02085084             @ 0225C43C 10a3f8eb
    ldr      r0, [r5, #0x74]          @ 0225C440 740095e5
    mov      r1, r4                   @ 0225C444 0410a0e1
    ldr      r0, [r0, #8]             @ 0225C448 080090e5
    bl       sub_02085084             @ 0225C44C 0ca3f8eb
    ldr      r0, [r5, #0x74]          @ 0225C450 740095e5
    sub      r1, r4, #3               @ 0225C454 031044e2
    str      r1, [r0, #0xc]           @ 0225C458 0c1080e5
    ldr      r0, [r5, #0x74]          @ 0225C45C 740095e5
    str      r1, [r0, #0x14]          @ 0225C460 141080e5
    pop      {r3, r4, r5, pc}         @ 0225C464 3880bde8

@ ======================================================================
@ sub_0225C468  [arm]  addr=0x0225C468 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C468:
    .arm
    push     {r3, r4, r5, lr}         @ 0225C468 38402de9
    mov      r5, r0                   @ 0225C46C 0050a0e1
    ldr      r1, [r5, #0x74]          @ 0225C470 741095e5
    mvn      r4, #0                   @ 0225C474 0040e0e3
    ldr      r0, [r1, #0x10]          @ 0225C478 100091e5
    cmp      r0, r4                   @ 0225C47C 040050e1
    popeq    {r3, r4, r5, pc}         @ 0225C480 3880bd08
    add      r0, r1, #0x30            @ 0225C484 300081e2
    bl       sub_020892D0             @ 0225C488 90b3f8eb
    ldr      r0, [r5, #0x74]          @ 0225C48C 740095e5
    add      r0, r0, #0x30            @ 0225C490 300080e2
    bl       sub_020892A4             @ 0225C494 82b3f8eb
    ldr      r0, [r5, #0x74]          @ 0225C498 740095e5
    str      r4, [r0, #0x10]          @ 0225C49C 104080e5
    pop      {r3, r4, r5, pc}         @ 0225C4A0 3880bde8

@ ======================================================================
@ sub_0225C4A4  [arm]  addr=0x0225C4A4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C4D8
@   - Called from 7 known site(s)
@ ======================================================================
sub_0225C4A4:
    .arm
    push     {r3, r4, r5, lr}         @ 0225C4A4 38402de9
    ldr      lr, [pc, #0x20]          @ 0225C4A8 20e09fe5 | ptr 0x02262D76
    lsl      r4, r0, #2               @ 0225C4AC 0041a0e1
    ldr      ip, [pc, #0x1c]          @ 0225C4B0 1cc09fe5 | ptr 0x02262D74
    mov      r5, r1                   @ 0225C4B4 0150a0e1
    mov      r3, r2                   @ 0225C4B8 0230a0e1
    ldrsh    r0, [lr, r4]             @ 0225C4BC f4009ee1
    ldrsh    r1, [ip, r4]             @ 0225C4C0 f4109ce1
    mov      r2, r5                   @ 0225C4C4 0520a0e1
    bl       sub_0225C4D8             @ 0225C4C8 020000eb
    pop      {r3, r4, r5, pc}         @ 0225C4CC 3880bde8
    .word    0x02262D76          @ 0225C4D0
    .word    0x02262D74          @ 0225C4D4

@ ======================================================================
@ sub_0225C4D8  [arm]  addr=0x0225C4D8 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C5B8
@   - Called from 5 known site(s)
@ ======================================================================
sub_0225C4D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0225C4D8 f8432de9
    ldr      r4, [pc, #0xd0]          @ 0225C4DC d0409fe5
    mov      sb, r0                   @ 0225C4E0 0090a0e1
    ldr      r5, [r4]                 @ 0225C4E4 005094e5
    mov      r8, r1                   @ 0225C4E8 0180a0e1
    mov      r7, r2                   @ 0225C4EC 0270a0e1
    mov      r6, r3                   @ 0225C4F0 0360a0e1
    cmp      r5, #0                   @ 0225C4F4 000055e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225C4F8 f883bd08
    ldr      r4, [r5, #0x74]          @ 0225C4FC 744095e5
    ldr      r0, [r4, #0xc]           @ 0225C500 0c0094e5
    cmp      sb, r0                   @ 0225C504 000059e1
    bne      loc_0225C518             @ 0225C508 0200001a
    ldr      r0, [r4, #0x10]          @ 0225C50C 100094e5
    cmp      r8, r0                   @ 0225C510 000058e1
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225C514 f883bd08
loc_0225C518:
    tst      r6, #0x20                @ 0225C518 200016e3
    bne      loc_0225C55C             @ 0225C51C 0e00001a
    ldr      r0, [r5, #0x1c]          @ 0225C520 1c0095e5
    tst      r0, #0x40                @ 0225C524 400010e3
    beq      loc_0225C534             @ 0225C528 0100000a
    ldr      r0, [r4, #0x1c]          @ 0225C52C 1c0094e5
    b        loc_0225C538             @ 0225C530 000000ea
loc_0225C534:
    ldr      r0, [r4, #0x10]          @ 0225C534 100094e5
loc_0225C538:
    lsl      r0, r0, #0x10            @ 0225C538 0008a0e1
    asr      r0, r0, #0x10            @ 0225C53C 4008a0e1
    bl       sub_0225C5B8             @ 0225C540 1c0000eb
    lsl      r1, r8, #0x10            @ 0225C544 0818a0e1
    .thumb
loc_0225C548:
    str      r0, [r0, r0]             @ 0225C548 0050
    b        loc_0225C88E             @ 0225C54A a0e1
    .word    0xE1A00841          @ 0225C54C
    .word    0xEB000018          @ 0225C550
    .word    0xE1500005          @ 0225C554
    .word    0xA8BD83F8          @ 0225C558
    .arm
loc_0225C55C:
    str      r6, [r4]                 @ 0225C55C 006084e5
    str      sb, [r4, #0x18]          @ 0225C560 189084e5
    str      r8, [r4, #0x1c]          @ 0225C564 1c8084e5
    tst      r6, #4                   @ 0225C568 040016e3
    str      r7, [r4, #0x20]          @ 0225C56C 207084e5
    moveq    r0, #0x64                @ 0225C570 6400a003
    streq    r0, [r4, #0x28]          @ 0225C574 28008405
    moveq    r0, #0                   @ 0225C578 0000a003
    movne    r0, #0x32                @ 0225C57C 3200a013
    strne    r0, [r4, #0x28]          @ 0225C580 28008415
    movne    r0, #0x14                @ 0225C584 1400a013
    str      r0, [r4, #0x2c]          @ 0225C588 2c0084e5
    ldr      r0, [pc, #0x20]          @ 0225C58C 20009fe5
    ldr      r2, [r0]                 @ 0225C590 002090e5
    ldr      r1, [r2, #0x1c]          @ 0225C594 1c1092e5
    bic      r1, r1, #0xc0            @ 0225C598 c010c1e3
    str      r1, [r2, #0x1c]          @ 0225C59C 1c1082e5
    ldr      r1, [r0]                 @ 0225C5A0 001090e5
    ldr      r0, [r1, #0x1c]          @ 0225C5A4 1c0091e5
    orr      r0, r0, #0x40            @ 0225C5A8 400080e3
    str      r0, [r1, #0x1c]          @ 0225C5AC 1c0081e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225C5B0 f883bde8
    .word    0x02263EA4          @ 0225C5B4

@ ======================================================================
@ sub_0225C5B8  [arm]  addr=0x0225C5B8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C5B8:
    .arm
    ldr      r2, [pc, #0x30]          @ 0225C5B8 30209fe5 | ptr 0x02262770
    mov      r3, #0                   @ 0225C5BC 0030a0e3

@ ======================================================================
@ sub_0225C5C0  [arm]  addr=0x0225C5C0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C5C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C5C0:
    .arm
    lsl      r1, r3, #1               @ 0225C5C0 8310a0e1
    ldrsh    r1, [r2, r1]             @ 0225C5C4 f11092e1
    cmp      r0, r1                   @ 0225C5C8 010050e1
    moveq    r0, r3                   @ 0225C5CC 0300a001
    bxeq     lr                       @ 0225C5D0 1eff2f01
    add      r3, r3, #1               @ 0225C5D4 013083e2
    cmp      r3, #0xe                 @ 0225C5D8 0e0053e3
    blo      sub_0225C5C0             @ 0225C5DC f7ffff3a
    cmn      r0, #1                   @ 0225C5E0 010070e3
    addeq    r3, r3, #1               @ 0225C5E4 01308302
    mov      r0, r3                   @ 0225C5E8 0300a0e1
    bx       lr                       @ 0225C5EC 1eff2fe1
    .word    0x02262770          @ 0225C5F0

@ ======================================================================
@ sub_0225C5F4  [arm]  addr=0x0225C5F4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225C5F4:
    .arm
    ldr      r1, [pc, #0x1c]          @ 0225C5F4 1c109fe5
    ldr      r1, [r1]                 @ 0225C5F8 001091e5
    cmp      r1, #0                   @ 0225C5FC 000051e3
    bxeq     lr                       @ 0225C600 1eff2f01
    ldr      r1, [r1, #0x74]          @ 0225C604 741091e5
    cmn      r0, #1                   @ 0225C608 010070e3
    moveq    r0, #0x14                @ 0225C60C 1400a003
    str      r0, [r1, #0x24]          @ 0225C610 240081e5
    bx       lr                       @ 0225C614 1eff2fe1
    .word    0x02263EA4          @ 0225C618

@ ======================================================================
@ sub_0225C61C  [arm]  addr=0x0225C61C size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C61C:
    .arm
    ldr      r0, [pc, #0x18]          @ 0225C61C 18009fe5
    ldr      r1, [r0]                 @ 0225C620 001090e5
    cmp      r1, #0                   @ 0225C624 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225C628 1c009115
    bicne    r0, r0, #0xc0            @ 0225C62C c000c013
    orrne    r0, r0, #0x80            @ 0225C630 80008013
    strne    r0, [r1, #0x1c]          @ 0225C634 1c008115
    bx       lr                       @ 0225C638 1eff2fe1
    .word    0x02263EA4          @ 0225C63C
    .word    0xE59F1020          @ 0225C640
    .word    0xE3A00000          @ 0225C644
    .word    0xE5911000          @ 0225C648
    .word    0xE3510000          @ 0225C64C
    .word    0x15912074          @ 0225C650
    .word    0x12401001          @ 0225C654
    .word    0x15922010          @ 0225C658
    .word    0x11520001          @ 0225C65C
    .word    0x13A00001          @ 0225C660
    .word    0xE12FFF1E          @ 0225C664
    .word    0x02263EA4          @ 0225C668

@ ======================================================================
@ sub_0225C66C  [arm]  addr=0x0225C66C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225C66C:
    .arm
    add      r0, r0, #0xf0            @ 0225C66C f00080e2
    add      r3, r0, r1, lsl #5       @ 0225C670 813280e0
    ldr      ip, [pc, #0xc]           @ 0225C674 0cc09fe5 | func pointer
    mov      r0, #1                   @ 0225C678 0100a0e3
    mov      r1, #0xa0                @ 0225C67C a010a0e3
    mov      r2, #0x10                @ 0225C680 1020a0e3
    bx       ip                       @ 0225C684 1cff2fe1
    .word    0x0207EFDC          @ 0225C688

@ ======================================================================
@ sub_0225C68C  [arm]  addr=0x0225C68C size=0x14C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225C68C:
    .arm
    push     {r4, r5, r6, lr}         @ 0225C68C 70402de9
    mov      r6, r0                   @ 0225C690 0060a0e1
    ldr      r0, [r6, #0x1c]          @ 0225C694 1c0096e5
    tst      r0, #0x800               @ 0225C698 020b10e3
    popne    {r4, r5, r6, pc}         @ 0225C69C 7080bd18
    ldr      r1, [r6, #0x60]          @ 0225C6A0 601096e5
    mov      r0, #0x64                @ 0225C6A4 6400a0e3
    mul      r0, r1, r0               @ 0225C6A8 910000e0
    ldr      r1, [r6, #0x64]          @ 0225C6AC 641096e5
    bl       sub_02023F68             @ 0225C6B0 2c1ef7eb
    cmp      r0, #0x3c                @ 0225C6B4 3c0050e3
    movgt    r4, #0                   @ 0225C6B8 0040a0c3
    movgt    r5, r4                   @ 0225C6BC 0450a0c1
    bgt      loc_0225C6F8             @ 0225C6C0 0c0000ca
    cmp      r0, #0x1e                @ 0225C6C4 1e0050e3
    movgt    r4, #1                   @ 0225C6C8 0140a0c3
    movgt    r5, r4                   @ 0225C6CC 0450a0c1
    bgt      loc_0225C6F8             @ 0225C6D0 080000ca
    cmp      r0, #0xa                 @ 0225C6D4 0a0050e3
    movgt    r4, #2                   @ 0225C6D8 0240a0c3
    movgt    r5, r4                   @ 0225C6DC 0450a0c1
    bgt      loc_0225C6F8             @ 0225C6E0 040000ca
    cmp      r0, #0                   @ 0225C6E4 000050e3
    movgt    r4, #3                   @ 0225C6E8 0340a0c3
    movgt    r5, #4                   @ 0225C6EC 0450a0c3
    movle    r4, #4                   @ 0225C6F0 0440a0d3
    movle    r5, #5                   @ 0225C6F4 0550a0d3
loc_0225C6F8:
    ldr      r0, [r6, #0x68]          @ 0225C6F8 680096e5
    cmp      r0, r5                   @ 0225C6FC 050050e1
    beq      loc_0225C71C             @ 0225C700 0500000a
    ldr      r0, [r6, #0x30]          @ 0225C704 300096e5
    mov      r1, r5                   @ 0225C708 0510a0e1
    mvn      r2, #0                   @ 0225C70C 0020e0e3
    mov      r3, #0                   @ 0225C710 0030a0e3
    bl       sub_02084F14             @ 0225C714 fea1f8eb
    str      r5, [r6, #0x68]          @ 0225C718 685086e5
loc_0225C71C:
    ldr      r0, [r6, #0x70]          @ 0225C71C 700096e5
    cmp      r4, r0                   @ 0225C720 000054e1
    popeq    {r4, r5, r6, pc}         @ 0225C724 7080bd08
    mvn      r5, #0                   @ 0225C728 0050e0e3
    cmp      r4, r0                   @ 0225C72C 000054e1
    movlt    r5, #0xfa                @ 0225C730 fa50a0b3
    cmp      r4, #4                   @ 0225C734 040054e3
    addls    pc, pc, r4, lsl #2       @ 0225C738 04f18f90
    b        loc_0225C78C             @ 0225C73C 120000ea
    .word    0xEA000011          @ 0225C740
    .word    0xEA000002          @ 0225C744
    .word    0xEA000004          @ 0225C748
    .word    0xEA000006          @ 0225C74C
    .word    0xEA00000D          @ 0225C750
    .word    0xE1540000          @ 0225C754
    .word    0xC3A050D4          @ 0225C758
    .word    0xEA00000A          @ 0225C75C
    .word    0xE1540000          @ 0225C760
    .word    0xC3A050D5          @ 0225C764
    .word    0xEA000007          @ 0225C768
    .word    0xE1540000          @ 0225C76C
    .word    0xE596002C          @ 0225C770
    .word    0xE3A01002          @ 0225C774
    .word    0xC3A050E7          @ 0225C778
    .word    0xEBF8A24A          @ 0225C77C
    .word    0xE596001C          @ 0225C780
    .word    0xE3800C01          @ 0225C784
    .word    0xE586001C          @ 0225C788
loc_0225C78C:
    cmp      r4, #3                   @ 0225C78C 030054e3
    beq      loc_0225C7B4             @ 0225C790 0700000a
    mov      r0, #0xe7                @ 0225C794 e700a0e3
    bl       sub_0208C2DC             @ 0225C798 cfbef8eb
    ldr      r0, [r6, #0x2c]          @ 0225C79C 2c0096e5
    mov      r1, #2                   @ 0225C7A0 0210a0e3
    bl       sub_02085084             @ 0225C7A4 36a2f8eb
    ldr      r0, [r6, #0x1c]          @ 0225C7A8 1c0096e5
    bic      r0, r0, #0x100           @ 0225C7AC 010cc0e3
    str      r0, [r6, #0x1c]          @ 0225C7B0 1c0086e5
loc_0225C7B4:
    ldr      r0, [r6, #0x1c]          @ 0225C7B4 1c0096e5
    tst      r0, #0x1000              @ 0225C7B8 010a10e3
    bne      loc_0225C7D0             @ 0225C7BC 0300001a
    cmn      r5, #1                   @ 0225C7C0 010075e3
    beq      loc_0225C7D0             @ 0225C7C4 0100000a
    mov      r0, r5                   @ 0225C7C8 0500a0e1
    bl       sub_0208C1D4             @ 0225C7CC 80bef8eb
loc_0225C7D0:
    str      r4, [r6, #0x70]          @ 0225C7D0 704086e5
    pop      {r4, r5, r6, pc}         @ 0225C7D4 7080bde8

@ ======================================================================
@ sub_0225C7D8  [arm]  addr=0x0225C7D8 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0225C7D8:
    .arm
    push     {r3, r4, r5, lr}         @ 0225C7D8 38402de9
    movs     r4, r1                   @ 0225C7DC 0140b0e1
    mov      r5, r0                   @ 0225C7E0 0050a0e1
    bne      loc_0225C810             @ 0225C7E4 0900001a
    ldr      r0, [pc, #0x90]          @ 0225C7E8 90009fe5
    mov      r1, #0xb8                @ 0225C7EC b810a0e3
    ldr      r0, [r0]                 @ 0225C7F0 000090e5
    mov      r2, #4                   @ 0225C7F4 0420a0e3
    bl       heap_alloc               @ 0225C7F8 b32ff7eb
    movs     r4, r0                   @ 0225C7FC 0040b0e1
    beq      loc_0225C808             @ 0225C800 0000000a
    bl       alloc_count_inc          @ 0225C804 4376f8eb
loc_0225C808:
    mov      r0, #2                   @ 0225C808 0200a0e3
    b        loc_0225C814             @ 0225C80C 000000ea
loc_0225C810:
    mov      r0, #0                   @ 0225C810 0000a0e3
loc_0225C814:
    str      r0, [r4, #4]             @ 0225C814 040084e5
    ldr      r0, [pc, #0x64]          @ 0225C818 64009fe5
    mov      r2, #0                   @ 0225C81C 0020a0e3
    str      r0, [r4]                 @ 0225C820 000084e5
    str      r2, [r4, #8]             @ 0225C824 082084e5
    str      r2, [r4, #0x10]          @ 0225C828 102084e5
    str      r5, [r4, #0xc]           @ 0225C82C 0c5084e5
    mvn      r1, #0                   @ 0225C830 0010e0e3

@ ======================================================================
@ sub_0225C834  [arm]  addr=0x0225C834 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C834
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C834:
    .arm
    add      r0, r4, r2, lsl #2       @ 0225C834 020184e0
    add      r2, r2, #1               @ 0225C838 012082e2
    str      r1, [r0, #0x20]          @ 0225C83C 201080e5
    cmp      r2, #3                   @ 0225C840 030052e3
    blt      sub_0225C834             @ 0225C844 faffffba
    mov      r2, #0                   @ 0225C848 0020a0e3
    mov      r1, r2                   @ 0225C84C 0210a0e1

@ ======================================================================
@ sub_0225C850  [arm]  addr=0x0225C850 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C850
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225C850:
    .arm
    add      r0, r4, r2, lsl #2       @ 0225C850 020184e0
    add      r2, r2, #1               @ 0225C854 012082e2
    str      r1, [r0, #0x60]          @ 0225C858 601080e5
    cmp      r2, #2                   @ 0225C85C 020052e3
    blt      sub_0225C850             @ 0225C860 faffffba
    mvn      r1, #0                   @ 0225C864 0010e0e3
    str      r1, [r4, #0x18]          @ 0225C868 181084e5
    str      r1, [r4, #0x1c]          @ 0225C86C 1c1084e5
    str      r1, [r4, #0x6c]          @ 0225C870 6c1084e5
    mov      r0, r4                   @ 0225C874 0400a0e1
    str      r1, [r4, #0x70]          @ 0225C878 701084e5
    pop      {r3, r4, r5, pc}         @ 0225C87C 3880bde8
    .word    0x02173614          @ 0225C880
    .word    0x52535054          @ 0225C884

@ ======================================================================
@ sub_0225C888  [arm]  addr=0x0225C888 size=0xBB4  category=unknown
@   - Contains a loop
@   - Calls: sub_0225D43C
@   - Called from 4 known site(s)
@ ======================================================================
sub_0225C888:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0225C888 f8472de9
    sub      sp, sp, #0x94            @ 0225C88C 94d04de2
    mov      r4, r0                   @ 0225C890 0040a0e1
    ldr      r1, [r4]                 @ 0225C894 001094e5
    ldr      r0, [pc, #0xb88]         @ 0225C898 880b9fe5
    mov      r8, #1                   @ 0225C89C 0180a0e3
    cmp      r1, r0                   @ 0225C8A0 000051e1
    mvn      r5, #0                   @ 0225C8A4 0050e0e3
    mov      r6, #0                   @ 0225C8A8 0060a0e3
    mov      r7, r8                   @ 0225C8AC 0870a0e1
    bne      loc_0225C8C0             @ 0225C8B0 0200001a
    ldr      r0, [r4, #4]             @ 0225C8B4 040094e5
    tst      r0, #1                   @ 0225C8B8 010010e3
    beq      loc_0225C8CC             @ 0225C8BC 0200000a
loc_0225C8C0:
    add      sp, sp, #0x94            @ 0225C8C0 94d08de2
    mov      r0, #0                   @ 0225C8C4 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225C8C8 f887bde8
loc_0225C8CC:
    ldr      r0, [r4, #0x10]          @ 0225C8CC 100094e5
    cmp      r0, #0                   @ 0225C8D0 000050e3
    subne    r0, r0, #1               @ 0225C8D4 01004012
    strne    r0, [r4, #0x10]          @ 0225C8D8 10008415
    cmpne    r0, #1                   @ 0225C8DC 01005013
    addgt    sp, sp, #0x94            @ 0225C8E0 94d08dc2
    movgt    r0, r7                   @ 0225C8E4 0700a0c1
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225C8E8 f887bdc8
    ldr      r1, [r4, #4]             @ 0225C8EC 041094e5
    tst      r1, #4                   @ 0225C8F0 040011e3
    beq      loc_0225C904             @ 0225C8F4 0200000a
    mov      r0, r4                   @ 0225C8F8 0400a0e1
    bl       sub_0225D43C             @ 0225C8FC ce0200eb
    b        loc_0225D404             @ 0225C900 bf0200ea
loc_0225C904:
    ldr      r2, [r4, #8]             @ 0225C904 082094e5
    ldr      r3, [r4, #0xc]           @ 0225C908 0c3094e5
    add      r0, r2, #1               @ 0225C90C 010082e2
    str      r0, [r4, #8]             @ 0225C910 080084e5
    ldr      r2, [r3, r2, lsl #2]     @ 0225C914 022193e7
    str      r2, [r4, #0x14]          @ 0225C918 142084e5
    cmp      r2, #0x2a                @ 0225C91C 2a0052e3
    addls    pc, pc, r2, lsl #2       @ 0225C920 02f18f90
    b        loc_0225D404             @ 0225C924 b60200ea
    .word    0xEA000034          @ 0225C928
    .word    0xEA000047          @ 0225C92C
    .word    0xEA000085          @ 0225C930
    .word    0xEA0000A9          @ 0225C934
    .word    0xEA000025          @ 0225C938
    .word    0xEA000088          @ 0225C93C
    .word    0xEA0002AF          @ 0225C940
    .word    0xEA0000AA          @ 0225C944
    .word    0xEA0000B7          @ 0225C948
    .word    0xEA0000AA          @ 0225C94C
    .word    0xEA0000C8          @ 0225C950
    .word    0xEA0000D9          @ 0225C954
    .word    0xEA0000E3          @ 0225C958
    .word    0xEA0000E9          @ 0225C95C
    .word    0xEA0000EE          @ 0225C960
    .word    0xEA0001E1          @ 0225C964
    .word    0xEA0001E6          @ 0225C968
    .word    0xEA0001D3          @ 0225C96C
    .word    0xEA0001D7          @ 0225C970
    .word    0xEA0001F1          @ 0225C974
    .word    0xEA0001FA          @ 0225C978
    .word    0xEA0001FE          @ 0225C97C
    .word    0xEA000203          @ 0225C980
    .word    0xEA000205          @ 0225C984
    .word    0xEA00020A          @ 0225C988
    .word    0xEA000215          @ 0225C98C
    .word    0xEA00021D          @ 0225C990
    .word    0xEA000226          @ 0225C994
    .word    0xEA000227          @ 0225C998
    .word    0xEA000228          @ 0225C99C
    .word    0xEA00022C          @ 0225C9A0
    .word    0xEA0000FB          @ 0225C9A4
    .word    0xEA000137          @ 0225C9A8
    .word    0xEA00014D          @ 0225C9AC
    .word    0xEA000170          @ 0225C9B0
    .word    0xEA000158          @ 0225C9B4
    .word    0xEA000165          @ 0225C9B8
    .word    0xEA0001B1          @ 0225C9BC
    .word    0xEA0001B8          @ 0225C9C0
    .word    0xEA000249          @ 0225C9C4
    .word    0xEA00026C          @ 0225C9C8
    .word    0xEA000282          @ 0225C9CC
    .word    0xEA000233          @ 0225C9D0
    .word    0xEBFFFF19          @ 0225C9D4
    .word    0xE3500000          @ 0225C9D8
    .word    0x05940004          @ 0225C9DC
    .word    0x03800001          @ 0225C9E0
    .word    0x05840004          @ 0225C9E4
    .word    0x0A000285          @ 0225C9E8
    .word    0xEBFFFF0A          @ 0225C9EC
    .word    0xE5940008          @ 0225C9F0
    .word    0xE2400001          @ 0225C9F4
    .word    0xE5840008          @ 0225C9F8
    .word    0xEA000280          @ 0225C9FC
    .word    0xE2801001          @ 0225CA00
    .word    0xE5841008          @ 0225CA04
    .word    0xE7930100          @ 0225CA08
    .word    0xE2815001          @ 0225CA0C
    .word    0xE5845008          @ 0225CA10
    .word    0xE7931101          @ 0225CA14
    .word    0xE2852001          @ 0225CA18
    .word    0xE5842008          @ 0225CA1C
    .word    0xE7932105          @ 0225CA20
    .word    0xE58D006C          @ 0225CA24
    .hword   0x1070              @ 0225CA28
    .thumb
loc_0225CA2A:
    b        loc_0225C548             @ 0225CA2A 8de5
    .word    0xE58D2074          @ 0225CA2C
    .word    0xE3120008          @ 0225CA30
    .word    0xE3823020          @ 0225CA34
    .word    0x0A000002          @ 0225CA38
    .word    0xE3E02000          @ 0225CA3C
    .word    0xEBFFFEA4          @ 0225CA40
    .word    0xEA00026E          @ 0225CA44
    .word    0xE3A02078          @ 0225CA48
    .word    0xEAFFFFFB          @ 0225CA4C
    .word    0xE2801001          @ 0225CA50
    .word    0xE5841008          @ 0225CA54
    .word    0xE7930100          @ 0225CA58
    .word    0xE2812001          @ 0225CA5C
    .word    0xE5842008          @ 0225CA60
    .word    0xE7938101          @ 0225CA64
    .word    0xE2821001          @ 0225CA68
    .word    0xE5841008          @ 0225CA6C
    .word    0xE7939102          @ 0225CA70
    .word    0xE281A001          @ 0225CA74
    .word    0xE584A008          @ 0225CA78
    .word    0xE7932101          @ 0225CA7C
    .word    0xE28A1001          @ 0225CA80
    .word    0xE5841008          @ 0225CA84
    .word    0xE793110A          @ 0225CA88
    .word    0xE58D006C          @ 0225CA8C
    .word    0xE58D8070          @ 0225CA90
    .word    0xE58D9074          @ 0225CA94
    .word    0xE58D2078          @ 0225CA98
    .word    0xE58D107C          @ 0225CA9C
    .word    0xE3190040          @ 0225CAA0
    .word    0x1A000027          @ 0225CAA4
    .word    0xE3580000          @ 0225CAA8
    .word    0x0A00001D          @ 0225CAAC
    .word    0xE594006C          @ 0225CAB0
    .word    0xE1500005          @ 0225CAB4
    .word    0x0A000002          @ 0225CAB8
    .word    0xEBF8A86D          @ 0225CABC
    .word    0xE5940068          @ 0225CAC0
    .word    0xEBF8A7CA          @ 0225CAC4
    .word    0xE59D006C          @ 0225CAC8
    .word    0xEBF8A7B3          @ 0225CACC
    .word    0xE5840068          @ 0225CAD0
    .word    0xE3A0CC01          @ 0225CAD4
    .word    0xE3A0A0C0          @ 0225CAD8
    .word    0xE59F5948          @ 0225CADC
    .word    0xE59F1948          @ 0225CAE0
    .word    0xE58D004C          @ 0225CAE4
    .word    0xE3A0300A          @ 0225CAE8
    .word    0xE3A0201F          @ 0225CAEC
    .word    0xE28D004C          @ 0225CAF0
    .word    0xE1CD65B0          @ 0225CAF4
    .word    0xE1CD65B2          @ 0225CAF8
    .word    0xE1CDC5B4          @ 0225CAFC
    .word    0xE1CDA5B6          @ 0225CB00
    .word    0xE1CDC5B8          @ 0225CB04
    .word    0xE1CDA5BA          @ 0225CB08
    .word    0xE58D505C          @ 0225CB0C
    .word    0xE58D6060          @ 0225CB10
    .word    0xE5CD3064          @ 0225CB14
    .word    0xE5CD2068          @ 0225CB18
    .word    0xE1CD16B6          @ 0225CB1C
    .word    0xEBF8A7C5          @ 0225CB20
    .word    0xE584006C          @ 0225CB24
    .word    0xE59D1078          @ 0225CB28
    .word    0xE59D007C          @ 0225CB2C
    .word    0xE3A020C8          @ 0225CB30
    .word    0xE5842074          @ 0225CB34
    .word    0xE5848078          @ 0225CB38
    .word    0xE584907C          @ 0225CB3C
    .word    0xE5841080          @ 0225CB40
    .word    0xE58400B4          @ 0225CB44
    .word    0xEA000182          @ 0225CB48
    .word    0xE2801001          @ 0225CB4C
    .word    0xE5841008          @ 0225CB50
    .word    0xE7930100          @ 0225CB54
    .word    0xE58D006C          @ 0225CB58
    .word    0xE5840010          @ 0225CB5C
    .word    0xEA000227          @ 0225CB60
    .word    0xE2801001          @ 0225CB64
    .word    0xE5841008          @ 0225CB68
    .word    0xE7930100          @ 0225CB6C
    .word    0xE58D006C          @ 0225CB70
    .word    0xEBF879FD          @ 0225CB74
    .word    0xE3500000          @ 0225CB78
    .word    0x1A000002          @ 0225CB7C
    .word    0xE5940070          @ 0225CB80
    .word    0xE3500000          @ 0225CB84
    .word    0x1A000007          @ 0225CB88
    .word    0xE1A00008          @ 0225CB8C
    .word    0xEBF8BD8F          @ 0225CB90
    .word    0xE5941004          @ 0225CB94
    .word    0xE2480002          @ 0225CB98
    .word    0xE3C11008          @ 0225CB9C
    .word    0xE5841004          @ 0225CBA0
    .word    0xE5840070          @ 0225CBA4
    .word    0xEA000215          @ 0225CBA8
    .word    0xE5941004          @ 0225CBAC
    .word    0xE3110008          @ 0225CBB0
    .word    0x059D006C          @ 0225CBB4
    .word    0x03811008          @ 0225CBB8
    .word    0x05840070          @ 0225CBBC
    .word    0xE5940070          @ 0225CBC0
    .word    0x05841004          @ 0225CBC4
    .word    0xE3500000          @ 0225CBC8
    .word    0xC2400001          @ 0225CBCC
    .word    0xC5840070          @ 0225CBD0
    .word    0xE5940008          @ 0225CBD4
    .word    0xE2400002          @ 0225CBD8
    .word    0xEAFFFF85          @ 0225CBDC
    .word    0xEBFFFE96          @ 0225CBE0
    .word    0xE3500000          @ 0225CBE4
    .word    0x15940008          @ 0225CBE8
    .word    0x12400001          @ 0225CBEC
    .word    0xEA0001F7          @ 0225CBF0
    .word    0xEBFFFE88          @ 0225CBF4
    .word    0xEA000201          @ 0225CBF8
    .word    0xE59F1830          @ 0225CBFC
    .word    0xE1D100B0          @ 0225CC00
    .word    0xE2000902          @ 0225CC04
    .word    0xE1A007C0          @ 0225CC08
    .word    0xE3500001          @ 0225CC0C
    .word    0x01D100B0          @ 0225CC10
    .word    0x03C00902          @ 0225CC14
    .word    0x01C100B0          @ 0225CC18
    .word    0x11D100B0          @ 0225CC1C
    .word    0x13800902          @ 0225CC20
    .word    0x11C100B0          @ 0225CC24
    .word    0xEA0001F5          @ 0225CC28
loc_0225CC2C:
    str      r1, [r0, r0]             @ 0225CC2C 0150
    b        loc_0225D132             @ 0225CC2E 80e2
    .word    0xE5845008          @ 0225CC30
    .word    0xE7936100          @ 0225CC34
    .word    0xE2852001          @ 0225CC38
    .word    0xE5842008          @ 0225CC3C
    .word    0xE7935105          @ 0225CC40
    .word    0xE2820001          @ 0225CC44
    .word    0xE5840008          @ 0225CC48
    .word    0xE7932102          @ 0225CC4C
    .word    0xE3810004          @ 0225CC50
    .word    0xE3A010C8          @ 0225CC54
    .word    0xE58D606C          @ 0225CC58
    .word    0xE58D5070          @ 0225CC5C
    .word    0xE58D2074          @ 0225CC60
    .word    0xE5841074          @ 0225CC64
    .word    0xE584607C          @ 0225CC68
    .word    0xE5845080          @ 0225CC6C
    .word    0xE5842078          @ 0225CC70
    .word    0xEA000139          @ 0225CC74
    .word    0xE2801001          @ 0225CC78
    .word    0xE5841008          @ 0225CC7C
    .word    0xE7930100          @ 0225CC80
    .word    0xE2812001          @ 0225CC84
    .word    0xE5842008          @ 0225CC88
    .word    0xE7931101          @ 0225CC8C
    .word    0xE2826001          @ 0225CC90
    .word    0xE5846008          @ 0225CC94
    .word    0xE7932102          @ 0225CC98
    .word    0xE2865001          @ 0225CC9C
    .word    0xE5845008          @ 0225CCA0
    .word    0xE7933106          @ 0225CCA4
    .word    0xE58D006C          @ 0225CCA8
    .word    0xE58D1070          @ 0225CCAC
    .word    0xE58D2074          @ 0225CCB0
    .word    0xE58D3078          @ 0225CCB4
    .word    0xEBFFDD19          @ 0225CCB8
    .word    0xEAFFFFA1          @ 0225CCBC
    .word    0xE2801001          @ 0225CCC0
    .word    0xE5841008          @ 0225CCC4
    .word    0xE7935100          @ 0225CCC8
    .word    0xE1A00005          @ 0225CCCC
    .word    0xE58D506C          @ 0225CCD0
    .word    0xEBF8BC61          @ 0225CCD4
    .word    0xE3500000          @ 0225CCD8
    .word    0x0A0001C8          @ 0225CCDC
    .word    0xE1A00005          @ 0225CCE0
    .word    0xEBF8BD3A          @ 0225CCE4
    .word    0xEA0001C5          @ 0225CCE8
    .word    0xE2801001          @ 0225CCEC
    .word    0xE5841008          @ 0225CCF0
    .word    0xE7930100          @ 0225CCF4
    .word    0xE58D006C          @ 0225CCF8
    .word    0xEBF8BDAF          @ 0225CCFC
    .word    0xE3500000          @ 0225CD00
    .word    0xEA0001B0          @ 0225CD04
    .word    0xE2801001          @ 0225CD08
    .word    0xE5841008          @ 0225CD0C
    .word    0xE7930100          @ 0225CD10
    .word    0xE58D006C          @ 0225CD14
    .word    0xEBF8BD6F          @ 0225CD18
    .word    0xEA0001B8          @ 0225CD1C
    .word    0xE2801001          @ 0225CD20
    .word    0xE5841008          @ 0225CD24
    .word    0xE7930100          @ 0225CD28
loc_0225CD2C:
    movs     r0, #1                   @ 0225CD2C 0120
    b        loc_0225D234             @ 0225CD2E 81e2
    .word    0xE5842008          @ 0225CD30
    .word    0xE7931101          @ 0225CD34
    .word    0xE2826001          @ 0225CD38
    .word    0xE5846008          @ 0225CD3C
    .word    0xE7932102          @ 0225CD40
    .word    0xE2865001          @ 0225CD44
    .word    0xE5845008          @ 0225CD48
    .word    0xE7939106          @ 0225CD4C
    .word    0xE2858001          @ 0225CD50
    .word    0xE5848008          @ 0225CD54
    .word    0xE7936105          @ 0225CD58
    .word    0xE2885001          @ 0225CD5C
    .word    0xE5845008          @ 0225CD60
    .word    0xE7935108          @ 0225CD64
    .word    0xE3A0300F          @ 0225CD68
    .word    0xE58D9000          @ 0225CD6C
    .word    0xE58D6004          @ 0225CD70
    .word    0xE58D006C          @ 0225CD74
    .word    0xE58D1070          @ 0225CD78
    .word    0xE58D2074          @ 0225CD7C
    .word    0xE58D9078          @ 0225CD80
    .word    0xE58D607C          @ 0225CD84
    .word    0xE58D5080          @ 0225CD88
    .word    0xE58D5008          @ 0225CD8C
    .word    0xEBFFE078          @ 0225CD90
    .word    0xEA00019A          @ 0225CD94
    .word    0xE2802001          @ 0225CD98
    .word    0xE5842008          @ 0225CD9C
    .word    0xE793E100          @ 0225CDA0
    .word    0xE2821001          @ 0225CDA4
    .word    0xE5841008          @ 0225CDA8
    .word    0xE793C102          @ 0225CDAC
    .word    0xE2810001          @ 0225CDB0
    .word    0xE5840008          @ 0225CDB4
    .word    0xE7939101          @ 0225CDB8
    .word    0xE2801001          @ 0225CDBC
    .word    0xE5841008          @ 0225CDC0
    .word    0xE7938100          @ 0225CDC4
    .word    0xE2810001          @ 0225CDC8
    .word    0xE5840008          @ 0225CDCC
    .word    0xE7936101          @ 0225CDD0
    .word    0xE2801001          @ 0225CDD4
    .word    0xE5841008          @ 0225CDD8
    .word    0xE7932100          @ 0225CDDC
    .word    0xE2810001          @ 0225CDE0
    .word    0xE5840008          @ 0225CDE4
    .word    0xE7931101          @ 0225CDE8
    .word    0xE280A001          @ 0225CDEC
    .word    0xE584A008          @ 0225CDF0
    .word    0xE7933100          @ 0225CDF4
    .word    0xE084A10E          @ 0225CDF8
    .word    0xE59A0020          @ 0225CDFC
    .word    0xE58DE06C          @ 0225CE00
    .word    0xE58DC070          @ 0225CE04
    .word    0xE58D9074          @ 0225CE08
    .word    0xE58D8078          @ 0225CE0C
    .word    0xE58D607C          @ 0225CE10
    .word    0xE58D2080          @ 0225CE14
    .word    0xE58D1084          @ 0225CE18
    .word    0xE58D3088          @ 0225CE1C
    .word    0xE1500005          @ 0225CE20
    .word    0x0A000000          @ 0225CE24
    .word    0xEBF89FDD          @ 0225CE28
    .word    0xE59DC078          @ 0225CE2C
    .word    0xE59D907C          @ 0225CE30
    .word    0xE59D8074          @ 0225CE34
    .word    0xE59D6080          @ 0225CE38
    .word    0xE59D3084          @ 0225CE3C
    .word    0xE59D2088          @ 0225CE40
    .word    0xE59FE5EC          @ 0225CE44
    .word    0xE5CD3041          @ 0225CE48
    .word    0xE59D0070          @ 0225CE4C
    .word    0xE59D106C          @ 0225CE50
    .word    0xE28D5028          @ 0225CE54
    .word    0xE58DE028          @ 0225CE58
    .word    0xE58DC02C          @ 0225CE5C
    .word    0xE58D9030          @ 0225CE60
    .word    0xE58D8038          @ 0225CE64
    .word    0xE5CD6040          @ 0225CE68
    .word    0xE20220FF          @ 0225CE6C
    .word    0xE3A03000          @ 0225CE70
    .word    0xE58D5000          @ 0225CE74
    .word    0xEBF89ECB          @ 0225CE78
    .word    0xE59D106C          @ 0225CE7C
    .word    0xE0841101          @ 0225CE80
    .word    0xE5810020          @ 0225CE84
    .word    0xEA00015D          @ 0225CE88
    .word    0xE2801001          @ 0225CE8C
    .word    0xE5841008          @ 0225CE90
    .word    0xE7938100          @ 0225CE94
    .word    0xE2810001          @ 0225CE98
    .word    0xE5840008          @ 0225CE9C
    .word    0xE7931101          @ 0225CEA0
    .word    0xE2806001          @ 0225CEA4
    .word    0xE5846008          @ 0225CEA8
    .word    0xE7932100          @ 0225CEAC
    .word    0xE2860001          @ 0225CEB0
    .word    0xE5840008          @ 0225CEB4
    .word    0xE7933106          @ 0225CEB8
    .word    0xE0840108          @ 0225CEBC
    .word    0xE584805C          @ 0225CEC0
    .word    0xE5900020          @ 0225CEC4
    .word    0xE58D806C          @ 0225CEC8
    .word    0xE58D1070          @ 0225CECC
    .word    0xE58D2074          @ 0225CED0
    .word    0xE58D3078          @ 0225CED4
    .word    0xE1500005          @ 0225CED8
    .word    0x0A000148          @ 0225CEDC
    .word    0xEBF8A08D          @ 0225CEE0
    .word    0xEAFFFF17          @ 0225CEE4
    .word    0xE2801001          @ 0225CEE8
    .word    0xE5841008          @ 0225CEEC
    .word    0xE7931100          @ 0225CEF0
    .word    0xE0840101          @ 0225CEF4
    .word    0xE5900020          @ 0225CEF8
    .word    0xE58D106C          @ 0225CEFC
    .word    0xE1500005          @ 0225CF00
    .word    0x0A00013E          @ 0225CF04
    .word    0xEBF89FA5          @ 0225CF08
    .word    0xE59D006C          @ 0225CF0C
    .word    0xE0840100          @ 0225CF10
    .word    0xE5805020          @ 0225CF14
    .word    0xEA000139          @ 0225CF18
    .word    0xE2801001          @ 0225CF1C
    .word    0xE5841008          @ 0225CF20
    .word    0xE7932100          @ 0225CF24
    .word    0xE2810001          @ 0225CF28
    .word    0xE5840008          @ 0225CF2C
    .word    0xE0840102          @ 0225CF30
    .word    0xE7931101          @ 0225CF34
    .word    0xE5900020          @ 0225CF38
    .word    0xE58D206C          @ 0225CF3C
    .word    0xE58D1070          @ 0225CF40
    .word    0xE1500005          @ 0225CF44
    .word    0x0A00012D          @ 0225CF48
    .word    0xEBF89FEB          @ 0225CF4C
    .word    0xEA00012B          @ 0225CF50
    .word    0xE2801001          @ 0225CF54
    .word    0xE5841008          @ 0225CF58
    .word    0xE7931100          @ 0225CF5C
    .word    0xE0840101          @ 0225CF60
    .word    0xE5900020          @ 0225CF64
    .word    0xE58D106C          @ 0225CF68
    .word    0xEBF8A059          @ 0225CF6C
    .word    0xE3100040          @ 0225CF70
    .word    0xEA0000AA          @ 0225CF74
    .word    0xE2801001          @ 0225CF78
    .word    0xE5841008          @ 0225CF7C
    .word    0xE7938100          @ 0225CF80
    .word    0xE2810001          @ 0225CF84
    .word    0xE5840008          @ 0225CF88
    .word    0xE7936101          @ 0225CF8C
    .word    0xE2801001          @ 0225CF90
    .word    0xE5841008          @ 0225CF94
    .word    0xE7932100          @ 0225CF98
    .word    0xE2810001          @ 0225CF9C
    .word    0xE5840008          @ 0225CFA0
    .word    0xE7931101          @ 0225CFA4
    .word    0xE280C001          @ 0225CFA8
    .word    0xE584C008          @ 0225CFAC
    .word    0xE7939100          @ 0225CFB0
    .word    0xE28C0001          @ 0225CFB4
    .word    0xE5840008          @ 0225CFB8
    .word    0xE793310C          @ 0225CFBC
    .word    0xE0840108          @ 0225CFC0
    .word    0xE584805C          @ 0225CFC4
    .word    0xE5900020          @ 0225CFC8
    .word    0xE58D806C          @ 0225CFCC
    .word    0xE58D6070          @ 0225CFD0
    .word    0xE58D2074          @ 0225CFD4
    .word    0xE58D1078          @ 0225CFD8
    .word    0xE58D907C          @ 0225CFDC
    .word    0xE58D3080          @ 0225CFE0
    .word    0xE1500005          @ 0225CFE4
    .word    0x0A000105          @ 0225CFE8
    .word    0xE28D1010          @ 0225CFEC
    .word    0xE28D2014          @ 0225CFF0
    .word    0xEBF89FA6          @ 0225CFF4
    .word    0xE1A05006          @ 0225CFF8
    .word    0xE59D3074          @ 0225CFFC
    .word    0xE59D2078          @ 0225D000
    .word    0xE59D6080          @ 0225D004
    .word    0xE1A08009          @ 0225D008
    .word    0xE58D5018          @ 0225D00C
    .word    0xE58D301C          @ 0225D010
    .word    0xE58D2020          @ 0225D014
    .word    0xE58D8024          @ 0225D018
    .word    0xE3560000          @ 0225D01C
    .word    0xAA00000B          @ 0225D020
    .word    0xE59D1010          @ 0225D024
    .word    0xE59D0014          @ 0225D028
    .word    0xE0855001          @ 0225D02C
    .word    0xE0833000          @ 0225D030
    .word    0xE0822001          @ 0225D034
    .word    0xE0881000          @ 0225D038
    .word    0xE2660000          @ 0225D03C
    .word    0xE58D5018          @ 0225D040
    .word    0xE58D301C          @ 0225D044
    .word    0xE58D2020          @ 0225D048
    .word    0xE58D1024          @ 0225D04C
    .word    0xE58D0080          @ 0225D050
    .word    0xE284002C          @ 0225D054
    .word    0xE24D800C          @ 0225D058
    .word    0xE28D6010          @ 0225D05C
    .word    0xE58D000C          @ 0225D060
    .word    0xE1A05008          @ 0225D064
    .word    0xE8B6000F          @ 0225D068
    .word    0xE8A5000F          @ 0225D06C
    .word    0xE8960003          @ 0225D070
    .word    0xE8850003          @ 0225D074
    .word    0xE59D0080          @ 0225D078
    .word    0xE898000E          @ 0225D07C
    .word    0xEBF8EA2A          @ 0225D080
    .word    0xEAFFFEAF          @ 0225D084
    .word    0xE3A00000          @ 0225D088
    .word    0xE3A05003          @ 0225D08C
    .word    0xE1A01000          @ 0225D090
    .word    0xE3A02001          @ 0225D094
    .word    0xE3A03002          @ 0225D098
    .word    0xE58D5000          @ 0225D09C
    .word    0xEBF88AFC          @ 0225D0A0
    .word    0xEA0000D6          @ 0225D0A4
    .word    0xE3A00000          @ 0225D0A8
    .word    0xE3A05003          @ 0225D0AC
    .word    0xE1A03000          @ 0225D0B0
    .word    0xE3A01001          @ 0225D0B4
    .word    0xE3A02002          @ 0225D0B8
    .word    0xEAFFFFF6          @ 0225D0BC
    .word    0xEBFFE524          @ 0225D0C0
    .word    0xE590101C          @ 0225D0C4
    .word    0xE3811020          @ 0225D0C8
    .word    0xE580101C          @ 0225D0CC
    .word    0xEA0000CB          @ 0225D0D0
    .word    0xEBFFE51F          @ 0225D0D4
    .word    0xE590001C          @ 0225D0D8
    .word    0xE3100020          @ 0225D0DC
    .word    0x05940004          @ 0225D0E0
    .word    0x03800001          @ 0225D0E4
    .word    0x05840004          @ 0225D0E8
    .word    0xEA0000C4          @ 0225D0EC
    .word    0xE2801001          @ 0225D0F0
    .word    0xE5841008          @ 0225D0F4
    .word    0xE7930100          @ 0225D0F8
    .word    0xE58D006C          @ 0225D0FC
    .word    0xE12FFF30          @ 0225D100
    .word    0xEA0000BE          @ 0225D104
    .word    0xE2802001          @ 0225D108
    .word    0xE5842008          @ 0225D10C
    .word    0xE7931100          @ 0225D110
    .word    0xE2820001          @ 0225D114
    .word    0xE5840008          @ 0225D118
    .word    0xE7930102          @ 0225D11C
    .word    0xE58D106C          @ 0225D120
    .word    0xE58D0070          @ 0225D124
    .word    0xE12FFF31          @ 0225D128
    .word    0xE59D1070          @ 0225D12C
    .hword   0x0000              @ 0225D130
loc_0225D132:
    b        loc_0225D3D8             @ 0225D132 51e1
    .word    0x15940008          @ 0225D134
    .word    0x12400003          @ 0225D138
    .word    0xEA0000A4          @ 0225D13C
    .word    0xEBFFDEC9          @ 0225D140
    .word    0xE3100001          @ 0225D144
    .word    0x0A0000AD          @ 0225D148
    .word    0xEBFFE534          @ 0225D14C
    .word    0xE3A00000          @ 0225D150
    .word    0xEBFFDE9A          @ 0225D154
    .word    0xE5940004          @ 0225D158
    .word    0xE3800004          @ 0225D15C
    .word    0xE5840004          @ 0225D160
    .word    0xEA0000A6          @ 0225D164
    .word    0xEBFFDEBF          @ 0225D168
    .word    0xE3100001          @ 0225D16C
    .word    0x1A0000A3          @ 0225D170
    .word    0xE3A00001          @ 0225D174
    .word    0xEAFFFFF5          @ 0225D178
    .word    0xE2801001          @ 0225D17C
    .word    0xE5841008          @ 0225D180
    .word    0xE7930100          @ 0225D184
    .word    0xE58D006C          @ 0225D188
    .word    0xEBF8BB93          @ 0225D18C
    .word    0xEA00009B          @ 0225D190
    .word    0xE3E00000          @ 0225D194
    .word    0xEBF8BBCC          @ 0225D198
    .word    0xEA000098          @ 0225D19C
    .word    0xE2801001          @ 0225D1A0
    .word    0xE5841008          @ 0225D1A4
    .word    0xE7930100          @ 0225D1A8
    .word    0xE58D006C          @ 0225D1AC
    .word    0xEBF8BCA0          @ 0225D1B0
    .word    0xEA000092          @ 0225D1B4
    .word    0xE2802001          @ 0225D1B8
    .word    0xE5842008          @ 0225D1BC
    .word    0xE7930100          @ 0225D1C0
    .word    0xE2821001          @ 0225D1C4
    .word    0xE5841008          @ 0225D1C8
    .word    0xE7933102          @ 0225D1CC
    .word    0xE3A01000          @ 0225D1D0
    .word    0xE1A02001          @ 0225D1D4
    .word    0xE58D006C          @ 0225D1D8
    .word    0xE58D3070          @ 0225D1DC
    .word    0xEBF87181          @ 0225D1E0
    .word    0xEA000086          @ 0225D1E4
    .word    0xE2802001          @ 0225D1E8
    .word    0xE5842008          @ 0225D1EC
    .word    0xE7930100          @ 0225D1F0
    .word    0xE2821001          @ 0225D1F4
    .word    0xE5841008          @ 0225D1F8
    .word    0xE7933102          @ 0225D1FC
    .word    0xE3A01001          @ 0225D200
    .word    0xE3A02000          @ 0225D204
    .word    0xEAFFFFF2          @ 0225D208
    .word    0xE2801001          @ 0225D20C
    .word    0xE5841008          @ 0225D210
    .word    0xE7930100          @ 0225D214
    .word    0xE58D006C          @ 0225D218
    .word    0xEBF871BF          @ 0225D21C
    .word    0xE3500000          @ 0225D220
    .word    0x05940008          @ 0225D224
    .word    0x02400002          @ 0225D228
    .word    0x05840008          @ 0225D22C
    .word    0xEA000073          @ 0225D230
loc_0225D234:
    b        loc_0225CC2C             @ 0225D234 fae4
    .hword   0xEBFF              @ 0225D236
    .word    0xEA000071          @ 0225D238
    .word    0xEBFFE4E1          @ 0225D23C
    .word    0xEA00006F          @ 0225D240
    .word    0xE2801001          @ 0225D244
    .word    0xE5841008          @ 0225D248
    .word    0xE7930100          @ 0225D24C
    .word    0xE58D006C          @ 0225D250
    .word    0xEA00000F          @ 0225D254
    .word    0xE2801001          @ 0225D258
    .word    0xE5841008          @ 0225D25C
    .word    0xE7935100          @ 0225D260
    .word    0xE2812001          @ 0225D264
    .word    0xE5842008          @ 0225D268
    .word    0xE7931101          @ 0225D26C
    .word    0xE2820001          @ 0225D270
    .word    0xE5840008          @ 0225D274
    .word    0xE7930102          @ 0225D278
    .word    0xE58D1070          @ 0225D27C
    .word    0xE58D506C          @ 0225D280
    .word    0xE58D0074          @ 0225D284
    .word    0xE12FFF35          @ 0225D288
    .word    0xE3500000          @ 0225D28C
    .word    0x159D0070          @ 0225D290
    .word    0x059D0074          @ 0225D294
    .word    0xE584000C          @ 0225D298
    .word    0xE5846008          @ 0225D29C
    .word    0xEA000057          @ 0225D2A0
    .word    0xE2801001          @ 0225D2A4
    .word    0xE5841008          @ 0225D2A8
    .word    0xE7935100          @ 0225D2AC
    .word    0xE2812001          @ 0225D2B0
    .word    0xE5842008          @ 0225D2B4
    .word    0xE7931101          @ 0225D2B8
    .word    0xE2820001          @ 0225D2BC
    .word    0xE5840008          @ 0225D2C0
    .word    0xE7930102          @ 0225D2C4
    .word    0xE58D1070          @ 0225D2C8
    .word    0xE58D506C          @ 0225D2CC
    .word    0xE58D0074          @ 0225D2D0
    .word    0xE12FFF35          @ 0225D2D4
    .word    0xE59D1070          @ 0225D2D8
    .word    0xE1510000          @ 0225D2DC
    .word    0x059D0074          @ 0225D2E0
    .word    0x05846008          @ 0225D2E4
    .word    0x0584000C          @ 0225D2E8
    .word    0xEA000044          @ 0225D2EC
    .word    0xE3A05000          @ 0225D2F0
    .word    0xE28D006C          @ 0225D2F4
    .word    0xE5941008          @ 0225D2F8
    .word    0xE2812001          @ 0225D2FC
    .word    0xE1A03001          @ 0225D300
    .word    0xE594100C          @ 0225D304
    .word    0xE5842008          @ 0225D308
    .word    0xE7911103          @ 0225D30C
    .word    0xE7801105          @ 0225D310
    .word    0xE2855001          @ 0225D314
    .word    0xE3550008          @ 0225D318
    .word    0xBAFFFFF5          @ 0225D31C
    .word    0xE59D006C          @ 0225D320
    .word    0xE59D1078          @ 0225D324
    .word    0xE3500001          @ 0225D328
    .word    0x059D0088          @ 0225D32C
    .word    0xE1A03801          @ 0225D330
    .word    0x03800002          @ 0225D334
    .word    0x058D0088          @ 0225D338
    .word    0xE59D007C          @ 0225D33C
    .word    0xE59D5084          @ 0225D340
    .word    0xE1A00800          @ 0225D344
    .word    0xE1A02820          @ 0225D348
    .word    0xE58D2000          @ 0225D34C
    .word    0xE59D0080          @ 0225D350
    .word    0xE59D1070          @ 0225D354
    .word    0xE58D0004          @ 0225D358
    .word    0xE59D0088          @ 0225D35C
    .word    0xE59D2074          @ 0225D360
    .word    0xE1A03823          @ 0225D364
    .word    0xE58D5008          @ 0225D368
    .word    0xEBF8B6D3          @ 0225D36C
    .word    0xE59D106C          @ 0225D370
    .word    0xE0841101          @ 0225D374
    .word    0xE5810060          @ 0225D378
    .word    0xEA000020          @ 0225D37C
    .word    0xE2801001          @ 0225D380
    .word    0xE5841008          @ 0225D384
    .word    0xE7931100          @ 0225D388
    .word    0xE0840101          @ 0225D38C
    .word    0xE5900060          @ 0225D390
    .word    0xE58D106C          @ 0225D394
    .word    0xE3500000          @ 0225D398
    .word    0x0A000018          @ 0225D39C
    .word    0xEBF8B6FC          @ 0225D3A0
    .word    0xE3500000          @ 0225D3A4
    .word    0x1A000015          @ 0225D3A8
    .word    0xE59D006C          @ 0225D3AC
    .word    0xE0840100          @ 0225D3B0
    .word    0xE5900060          @ 0225D3B4
    .word    0xEBF8B6E3          @ 0225D3B8
    .word    0xE3500000          @ 0225D3BC
    .word    0x059D006C          @ 0225D3C0
    .word    0x00840100          @ 0225D3C4
    .word    0x05806060          @ 0225D3C8
    .word    0x15940008          @ 0225D3CC
    .word    0x12400002          @ 0225D3D0
    .word    0x15840008          @ 0225D3D4
loc_0225D3D8:
    movs     r1, r1                   @ 0225D3D8 0900
    and.w    r0, r0, r1, lsl #4       @ 0225D3DA 00ea0110
    b        loc_0225D8E2             @ 0225D3DE 80e2
    .word    0xE5841008          @ 0225D3E0
    .word    0xE7931100          @ 0225D3E4
    .word    0xE0840101          @ 0225D3E8
    .word    0xE5900060          @ 0225D3EC
    .word    0xE58D106C          @ 0225D3F0
    .word    0xE3500000          @ 0225D3F4
    .word    0x0A000001          @ 0225D3F8
    .word    0xE3A01000          @ 0225D3FC
    .word    0xEBF8B6D7          @ 0225D400
    .arm
loc_0225D404:
    ldr      r0, [r4, #4]             @ 0225D404 040094e5
    tst      r0, #1                   @ 0225D408 010010e3
    beq      loc_0225D41C             @ 0225D40C 0200000a
    .thumb
    movs     r4, r0                   @ 0225D410 0400
    b        loc_0225D756             @ 0225D412 a0e1
    .word    0xEB00028C          @ 0225D414
    .word    0xE3A07000          @ 0225D418
    .arm
loc_0225D41C:
    mov      r0, r7                   @ 0225D41C 0700a0e1
    add      sp, sp, #0x94            @ 0225D420 94d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225D424 f887bde8
    .word    0x52535054          @ 0225D428
    .word    0x000003E7          @ 0225D42C
    .word    0x00007FFF          @ 0225D430
    .word    0x04000304          @ 0225D434 | HW: POSTFLG/POWCNT
    .word    0x00020065          @ 0225D438

@ ======================================================================
@ sub_0225D43C  [arm]  addr=0x0225D43C size=0x300  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254C18, sub_0225E900, sub_02254670, sub_0225D73C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D43C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0225D43C f0432de9
    sub      sp, sp, #0x34            @ 0225D440 34d04de2
    mov      r4, r0                   @ 0225D444 0040a0e1
    ldr      r0, [r4, #0x14]          @ 0225D448 140094e5
    mov      r6, #3                   @ 0225D44C 0360a0e3
    cmp      r0, #0x13                @ 0225D450 130050e3
    mov      sb, #0                   @ 0225D454 0090a0e3
    mov      r8, #1                   @ 0225D458 0180a0e3
    bgt      loc_0225D4A8             @ 0225D45C 110000ca
    cmp      r0, #0x13                @ 0225D460 130050e3
    bge      loc_0225D4D4             @ 0225D464 1a0000aa
    cmp      r0, #1                   @ 0225D468 010050e3
    bgt      loc_0225D47C             @ 0225D46C 020000ca
    beq      loc_0225D908             @ 0225D470 2401000a
    add      sp, sp, #0x34            @ 0225D474 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D478 f083bde8
loc_0225D47C:
    cmp      r0, #0xa                 @ 0225D47C 0a0050e3
    addgt    sp, sp, #0x34            @ 0225D480 34d08dc2
    popgt    {r4, r5, r6, r7, r8, sb, pc} @ 0225D484 f083bdc8
    cmp      r0, #8                   @ 0225D488 080050e3
    addlt    sp, sp, #0x34            @ 0225D48C 34d08db2
    poplt    {r4, r5, r6, r7, r8, sb, pc} @ 0225D490 f083bdb8
    beq      loc_0225D560             @ 0225D494 3100000a
    cmp      r0, #0xa                 @ 0225D498 0a0050e3
    beq      loc_0225D544             @ 0225D49C 2800000a
    add      sp, sp, #0x34            @ 0225D4A0 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D4A4 f083bde8
loc_0225D4A8:
    cmp      r0, #0x20                @ 0225D4A8 200050e3
    bgt      loc_0225D4C4             @ 0225D4AC 040000ca
    bge      loc_0225DDA4             @ 0225D4B0 3b0200aa
    cmp      r0, #0x14                @ 0225D4B4 140050e3
    beq      loc_0225D50C             @ 0225D4B8 1300000a
    add      sp, sp, #0x34            @ 0225D4BC 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D4C0 f083bde8
loc_0225D4C4:
    cmp      r0, #0x22                @ 0225D4C4 220050e3
    beq      loc_0225DDDC             @ 0225D4C8 4302000a
    add      sp, sp, #0x34            @ 0225D4CC 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D4D0 f083bde8
loc_0225D4D4:
    bl       sub_02254C18             @ 0225D4D4 cfddffeb
    cmp      r0, #3                   @ 0225D4D8 030050e3
    addne    sp, sp, #0x34            @ 0225D4DC 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225D4E0 f083bd18
    bl       sub_0225E900             @ 0225D4E4 050500eb
    tst      r0, #0x100               @ 0225D4E8 010c10e3
    beq      loc_0225D4F8             @ 0225D4EC 0100000a
    mov      r0, #0xe7                @ 0225D4F0 e700a0e3
    bl       sub_0208C1D4             @ 0225D4F4 36bbf8eb
loc_0225D4F8:
    ldr      r0, [r4, #4]             @ 0225D4F8 040094e5
    add      sp, sp, #0x34            @ 0225D4FC 34d08de2
    bic      r0, r0, #4               @ 0225D500 0400c0e3
    str      r0, [r4, #4]             @ 0225D504 040084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D508 f083bde8
loc_0225D50C:
    bl       sub_02254C18             @ 0225D50C c1ddffeb
    cmp      r0, #3                   @ 0225D510 030050e3
    addne    sp, sp, #0x34            @ 0225D514 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225D518 f083bd18
    bl       sub_0225E900             @ 0225D51C f70400eb
    tst      r0, #0x100               @ 0225D520 010c10e3
    beq      loc_0225D530             @ 0225D524 0100000a
    mov      r0, #0xe7                @ 0225D528 e700a0e3
    bl       sub_0208C2DC             @ 0225D52C 6abbf8eb
loc_0225D530:
    ldr      r0, [r4, #4]             @ 0225D530 040094e5
    add      sp, sp, #0x34            @ 0225D534 34d08de2
    bic      r0, r0, #4               @ 0225D538 0400c0e3
    str      r0, [r4, #4]             @ 0225D53C 040084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D540 f083bde8
loc_0225D544:
    bl       sub_02254670             @ 0225D544 49dcffeb
    cmp      r0, #0                   @ 0225D548 000050e3
    ldrne    r0, [r4, #4]             @ 0225D54C 04009415
    add      sp, sp, #0x34            @ 0225D550 34d08de2
    bicne    r0, r0, #4               @ 0225D554 0400c013
    strne    r0, [r4, #4]             @ 0225D558 04008415
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D55C f083bde8
loc_0225D560:
    ldr      r0, [r4, #0x74]          @ 0225D560 740094e5
    cmp      r0, #0x190               @ 0225D564 190e50e3
    bgt      loc_0225D59C             @ 0225D568 0b0000ca
    bge      loc_0225D6E8             @ 0225D56C 5d0000aa
    cmp      r0, #0xc9                @ 0225D570 c90050e3
    addgt    sp, sp, #0x34            @ 0225D574 34d08dc2
    popgt    {r4, r5, r6, r7, r8, sb, pc} @ 0225D578 f083bdc8
    cmp      r0, #0xc8                @ 0225D57C c80050e3
    addlt    sp, sp, #0x34            @ 0225D580 34d08db2
    poplt    {r4, r5, r6, r7, r8, sb, pc} @ 0225D584 f083bdb8
    beq      loc_0225D5C4             @ 0225D588 0d00000a
    cmp      r0, #0xc9                @ 0225D58C c90050e3
    beq      loc_0225D6A4             @ 0225D590 4300000a
    add      sp, sp, #0x34            @ 0225D594 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D598 f083bde8
loc_0225D59C:
    cmp      r0, #0x258               @ 0225D59C 960f50e3
    bgt      loc_0225D5B0             @ 0225D5A0 020000ca
    beq      loc_0225D820             @ 0225D5A4 9d00000a
    add      sp, sp, #0x34            @ 0225D5A8 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D5AC f083bde8
loc_0225D5B0:
    ldr      r5, [pc, #0x85c]         @ 0225D5B0 5c589fe5
    cmp      r0, r5                   @ 0225D5B4 050050e1
    beq      loc_0225D888             @ 0225D5B8 b200000a
    add      sp, sp, #0x34            @ 0225D5BC 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D5C0 f083bde8
loc_0225D5C4:
    mov      r7, #2                   @ 0225D5C4 0270a0e3
    mov      r0, sb                   @ 0225D5C8 0900a0e1
    mov      r1, sb                   @ 0225D5CC 0910a0e1
    mov      r2, r8                   @ 0225D5D0 0820a0e1
    mov      r3, r7                   @ 0225D5D4 0730a0e1
    str      r6, [sp]                 @ 0225D5D8 00608de5
    bl       sub_0207FC98             @ 0225D5DC ad89f8eb
    mov      r6, #0x65                @ 0225D5E0 6560a0e3
    mov      r1, #0x80                @ 0225D5E4 8010a0e3
    mov      r0, #0x128               @ 0225D5E8 4a0fa0e3
    str      r1, [sp, #0x14]          @ 0225D5EC 14108de5
    add      r5, sp, #0x10            @ 0225D5F0 10508de2
    str      r6, [sp, #0x10]          @ 0225D5F4 10608de5
    str      sb, [sp, #0x20]          @ 0225D5F8 20908de5
    str      r0, [sp, #0x18]          @ 0225D5FC 18008de5
    strb     r8, [sp, #0x28]          @ 0225D600 2880cde5
    strb     sb, [sp, #0x29]          @ 0225D604 2990cde5
    str      r5, [sp]                 @ 0225D608 00508de5
    ldr      r0, [r4, #0x7c]          @ 0225D60C 7c0094e5
    mov      r1, r7                   @ 0225D610 0710a0e1
    mov      r2, sb                   @ 0225D614 0920a0e1
    mov      r3, sb                   @ 0225D618 0930a0e1
    bl       sub_020849AC             @ 0225D61C e29cf8eb
    str      r0, [r4, #0x18]          @ 0225D620 180084e5
    rsb      r0, r6, #0x4c0           @ 0225D624 130d66e2
    mov      r2, #0x40                @ 0225D628 4020a0e3
    str      r2, [sp, #0x14]          @ 0225D62C 14208de5
    str      r8, [sp, #0x20]          @ 0225D630 20808de5
    str      r6, [sp, #0x10]          @ 0225D634 10608de5
    str      r0, [sp, #0x18]          @ 0225D638 18008de5
    strb     sb, [sp, #0x28]          @ 0225D63C 2890cde5
    strb     sb, [sp, #0x29]          @ 0225D640 2990cde5
    str      r5, [sp]                 @ 0225D644 00508de5
    ldr      r0, [r4, #0x7c]          @ 0225D648 7c0094e5
    mov      r1, r7                   @ 0225D64C 0710a0e1
    mov      r2, sb                   @ 0225D650 0920a0e1
    mov      r3, sb                   @ 0225D654 0930a0e1
    bl       sub_020849AC             @ 0225D658 d39cf8eb
    sub      r7, sp, #0xc             @ 0225D65C 0c704de2
    str      r0, [r4, #0x1c]          @ 0225D660 1c0084e5
    add      r0, r4, #0x84            @ 0225D664 840084e2
    ldr      r6, [pc, #0x7a8]         @ 0225D668 a8679fe5 | ptr 0x02262758
    str      r0, [sp, #0xc]           @ 0225D66C 0c008de5
    mov      r5, r7                   @ 0225D670 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225D674 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225D678 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225D67C 030096e8
    stm      r5, {r0, r1}             @ 0225D680 030085e8
    mov      r0, #0x20                @ 0225D684 2000a0e3
    ldm      r7, {r1, r2, r3}         @ 0225D688 0e0097e8
    bl       sub_02097930             @ 0225D68C a7e8f8eb
    ldr      r0, [r4, #0x74]          @ 0225D690 740094e5
    add      sp, sp, #0x34            @ 0225D694 34d08de2
    add      r0, r0, #1               @ 0225D698 010080e2
    str      r0, [r4, #0x74]          @ 0225D69C 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D6A0 f083bde8
loc_0225D6A4:
    add      r0, r4, #0x84            @ 0225D6A4 840084e2
    bl       sub_02097A24             @ 0225D6A8 dde8f8eb
    cmp      r0, #0                   @ 0225D6AC 000050e3
    bne      loc_0225D6D0             @ 0225D6B0 0600001a
    mov      r5, #0xf3                @ 0225D6B4 f350a0e3
    mov      r0, r5                   @ 0225D6B8 0500a0e1
    bl       sub_0208BE60             @ 0225D6BC e7b9f8eb
    mov      r0, r5                   @ 0225D6C0 0500a0e1
    bl       sub_0208C1D4             @ 0225D6C4 c2baf8eb
    mov      r0, #0x190               @ 0225D6C8 190ea0e3
    str      r0, [r4, #0x74]          @ 0225D6CC 740084e5
loc_0225D6D0:
    ldr      r0, [r4, #0x18]          @ 0225D6D0 180094e5
    ldr      r1, [r4, #0xa4]          @ 0225D6D4 a41094e5
    ldr      r2, [r4, #0xa8]          @ 0225D6D8 a82094e5
    bl       sub_02084E64             @ 0225D6DC e09df8eb
    add      sp, sp, #0x34            @ 0225D6E0 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D6E4 f083bde8
loc_0225D6E8:
    bl       thunk_0207A3C0           @ 0225D6E8 3473f8eb
    mov      r8, r0                   @ 0225D6EC 0080a0e1
    bl       thunk_0207B3B0           @ 0225D6F0 2e77f8eb
    mov      r5, r0                   @ 0225D6F4 0050a0e1
    bl       thunk_0207B3C0           @ 0225D6F8 3077f8eb
    mov      r6, r0                   @ 0225D6FC 0060a0e1
    tst      r8, #0x40                @ 0225D700 400018e3
    ldr      r7, [r4, #0x80]          @ 0225D704 807094e5
    bne      loc_0225D734             @ 0225D708 0900001a
    bl       thunk_0207B360           @ 0225D70C 1377f8eb
    cmp      r0, #0                   @ 0225D710 000050e3
    beq      sub_0225D73C             @ 0225D714 0800000a
    cmp      r6, #0x70                @ 0225D718 700056e3
    blo      sub_0225D73C             @ 0225D71C 0600003a
    cmp      r5, #0xff                @ 0225D720 ff0055e3
    cmpls    r6, #0x87                @ 0225D724 87005693
    bhi      sub_0225D73C             @ 0225D728 0300008a
    cmp      r7, #1                   @ 0225D72C 010057e3
    bne      sub_0225D73C             @ 0225D730 0100001a
loc_0225D734:
    mov      r7, #0                   @ 0225D734 0070a0e3
    b        sub_0225D7E8             @ 0225D738 2a0000ea

@ ======================================================================
@ sub_0225D73C  [arm]  addr=0x0225D73C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D774
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D73C:
    .arm
    tst      r8, #0x80                @ 0225D73C 800018e3
    bne      loc_0225D76C             @ 0225D740 0900001a
    bl       thunk_0207B360           @ 0225D744 0577f8eb
    cmp      r0, #0                   @ 0225D748 000050e3
    beq      sub_0225D774             @ 0225D74C 0800000a
    cmp      r6, #0x90                @ 0225D750 900056e3
    blo      sub_0225D774             @ 0225D754 0600003a
    .thumb
    lsls     r7, r7, #3               @ 0225D758 ff00
    b        loc_0225DE08             @ 0225D75A 55e3
    .word    0x935600A7          @ 0225D75C
    .word    0x8A000003          @ 0225D760
    .word    0xE3570000          @ 0225D764
    .word    0x1A000001          @ 0225D768
    .arm
loc_0225D76C:
    mov      r7, #1                   @ 0225D76C 0170a0e3
    b        sub_0225D7E8             @ 0225D770 1c0000ea

@ ======================================================================
@ sub_0225D774  [arm]  addr=0x0225D774 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D7A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D774:
    .arm
    tst      r8, #1                   @ 0225D774 010018e3
    bne      loc_0225D7CC             @ 0225D778 1300001a
    bl       thunk_0207B370           @ 0225D77C fb76f8eb
    cmp      r0, #0                   @ 0225D780 000050e3
    beq      sub_0225D7A4             @ 0225D784 0600000a
    cmp      r6, #0x70                @ 0225D788 700056e3
    blo      sub_0225D7A4             @ 0225D78C 0400003a
    cmp      r5, #0xff                @ 0225D790 ff0055e3
    cmpls    r6, #0x87                @ 0225D794 87005693
    bhi      sub_0225D7A4             @ 0225D798 0100008a
    cmp      r7, #0                   @ 0225D79C 000057e3
    beq      loc_0225D7CC             @ 0225D7A0 0900000a

@ ======================================================================
@ sub_0225D7A4  [arm]  addr=0x0225D7A4 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D7E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D7A4:
    .arm
    bl       thunk_0207B370           @ 0225D7A4 f176f8eb
    cmp      r0, #0                   @ 0225D7A8 000050e3
    beq      sub_0225D7E8             @ 0225D7AC 0d00000a
    cmp      r6, #0x90                @ 0225D7B0 900056e3
    blo      sub_0225D7E8             @ 0225D7B4 0b00003a
    cmp      r5, #0xff                @ 0225D7B8 ff0055e3
    cmpls    r6, #0xa7                @ 0225D7BC a7005693
    bhi      sub_0225D7E8             @ 0225D7C0 0800008a
    cmp      r7, #1                   @ 0225D7C4 010057e3
    bne      sub_0225D7E8             @ 0225D7C8 0600001a
loc_0225D7CC:
    ldr      r0, [r4, #0x1c]          @ 0225D7CC 1c0094e5
    mov      r1, #3                   @ 0225D7D0 0310a0e3
    bl       sub_02084F00             @ 0225D7D4 c99df8eb
    mov      r0, #1                   @ 0225D7D8 0100a0e3
    bl       sub_0208C1D4             @ 0225D7DC 7cbaf8eb
    mov      r0, #0x258               @ 0225D7E0 960fa0e3
    str      r0, [r4, #0x74]          @ 0225D7E4 740084e5

@ ======================================================================
@ sub_0225D7E8  [arm]  addr=0x0225D7E8 size=0x19C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D984
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D7E8:
    .arm
    ldr      r0, [r4, #0x80]          @ 0225D7E8 800094e5
    cmp      r7, r0                   @ 0225D7EC 000057e1
    beq      loc_0225D800             @ 0225D7F0 0200000a
    mov      r0, #0                   @ 0225D7F4 0000a0e3
    str      r7, [r4, #0x80]          @ 0225D7F8 807084e5
    bl       sub_0208C1D4             @ 0225D7FC 74baf8eb
loc_0225D800:
    ldr      r1, [r4, #0x80]          @ 0225D800 801094e5
    ldr      r0, [r4, #0x1c]          @ 0225D804 1c0094e5
    lsl      r1, r1, #5               @ 0225D808 8112a0e1
    add      r2, r1, #0x74            @ 0225D80C 742081e2
    mov      r1, #0x40                @ 0225D810 4010a0e3
    bl       sub_02084E64             @ 0225D814 929df8eb
    add      sp, sp, #0x34            @ 0225D818 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D81C f083bde8
loc_0225D820:
    mov      r0, r8                   @ 0225D820 0800a0e1
    bl       sub_0208C3C0             @ 0225D824 e5baf8eb
    cmp      r0, #0                   @ 0225D828 000050e3
    addne    sp, sp, #0x34            @ 0225D82C 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225D830 f083bd18
    add      r0, r4, #0x84            @ 0225D834 840084e2
    sub      r7, sp, #0xc             @ 0225D838 0c704de2
    ldr      r6, [pc, #0x5d8]         @ 0225D83C d8659fe5 | ptr 0x02262680
    str      r0, [sp, #0xc]           @ 0225D840 0c008de5
    mov      r5, r7                   @ 0225D844 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225D848 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225D84C 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225D850 030096e8
    stm      r5, {r0, r1}             @ 0225D854 030085e8
    mov      r0, #0x20                @ 0225D858 2000a0e3
    ldm      r7, {r1, r2, r3}         @ 0225D85C 0e0097e8
    bl       sub_02097930             @ 0225D860 32e8f8eb
    ldr      r0, [r4, #0x1c]          @ 0225D864 1c0094e5
    ldr      r2, [pc, #0x5b0]         @ 0225D868 b0259fe5
    mov      r1, #0x40                @ 0225D86C 4010a0e3
    bl       sub_02084E64             @ 0225D870 7b9df8eb
    ldr      r0, [r4, #0x74]          @ 0225D874 740094e5
    add      sp, sp, #0x34            @ 0225D878 34d08de2
    add      r0, r0, #1               @ 0225D87C 010080e2
    str      r0, [r4, #0x74]          @ 0225D880 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D884 f083bde8
loc_0225D888:
    add      r0, r4, #0x84            @ 0225D888 840084e2
    bl       sub_02097A24             @ 0225D88C 64e8f8eb
    cmp      r0, #0                   @ 0225D890 000050e3
    ldr      r0, [r4, #0x18]          @ 0225D894 180094e5
    beq      loc_0225D8B0             @ 0225D898 0400000a
    ldr      r1, [r4, #0xa4]          @ 0225D89C a41094e5
    ldr      r2, [r4, #0xa8]          @ 0225D8A0 a82094e5
    bl       sub_02084E64             @ 0225D8A4 6e9df8eb
    add      sp, sp, #0x34            @ 0225D8A8 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D8AC f083bde8
loc_0225D8B0:
    bl       sub_02084DA4             @ 0225D8B0 3b9df8eb
    rsb      r5, r5, #0x258           @ 0225D8B4 965f65e2
    ldr      r0, [r4, #0x1c]          @ 0225D8B8 1c0094e5
    str      r5, [r4, #0x18]          @ 0225D8BC 185084e5
    bl       sub_02084DA4             @ 0225D8C0 379df8eb
    mov      r0, sb                   @ 0225D8C4 0900a0e1
    str      r5, [r4, #0x1c]          @ 0225D8C8 1c5084e5
    mov      r3, r0                   @ 0225D8CC 0030a0e1
    str      r6, [sp]                 @ 0225D8D0 00608de5
    mov      r1, r8                   @ 0225D8D4 0810a0e1
    mov      r2, #2                   @ 0225D8D8 0220a0e3
    bl       sub_0207FC98             @ 0225D8DC ed88f8eb
    ldr      r0, [r4, #0x80]          @ 0225D8E0 800094e5
    add      sp, sp, #0x34            @ 0225D8E4 34d08de2
    cmp      r0, #1                   @ 0225D8E8 010050e3
    ldreq    r0, [r4, #4]             @ 0225D8EC 04009405
    orreq    r0, r0, #1               @ 0225D8F0 01008003
    streq    r0, [r4, #4]             @ 0225D8F4 04008405
    ldr      r0, [r4, #4]             @ 0225D8F8 040094e5
    bic      r0, r0, #4               @ 0225D8FC 0400c0e3
    str      r0, [r4, #4]             @ 0225D900 040084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D904 f083bde8
loc_0225D908:
    ldr      r1, [r4, #0x74]          @ 0225D908 741094e5
    ldr      r5, [pc, #0x510]         @ 0225D90C 10559fe5
    cmp      r1, r5                   @ 0225D910 050051e1
    bgt      loc_0225D954             @ 0225D914 0e0000ca
    bge      loc_0225DB90             @ 0225D918 9c0000aa
    cmp      r1, #0xc9                @ 0225D91C c90051e3
    bgt      loc_0225D944             @ 0225D920 070000ca
    cmp      r1, #0xc8                @ 0225D924 c80051e3
    addlt    sp, sp, #0x34            @ 0225D928 34d08db2
    poplt    {r4, r5, r6, r7, r8, sb, pc} @ 0225D92C f083bdb8
    beq      loc_0225D9B0             @ 0225D930 1e00000a
    cmp      r1, #0xc9                @ 0225D934 c90051e3
    beq      loc_0225DAF8             @ 0225D938 6e00000a
    add      sp, sp, #0x34            @ 0225D93C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D940 f083bde8
loc_0225D944:
    cmp      r1, #0x190               @ 0225D944 190e51e3
    beq      loc_0225DB3C             @ 0225D948 7b00000a
    add      sp, sp, #0x34            @ 0225D94C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D950 f083bde8
loc_0225D954:
    add      r0, r5, #0xc9            @ 0225D954 c90085e2
    cmp      r1, r0                   @ 0225D958 000051e1
    bgt      loc_0225D994             @ 0225D95C 0c0000ca
    add      r0, r5, #0xc8            @ 0225D960 c80085e2
    cmp      r1, r0                   @ 0225D964 000051e1
    blt      sub_0225D984             @ 0225D968 050000ba
    beq      loc_0225DD38             @ 0225D96C f100000a
    add      r0, r5, #0xc9            @ 0225D970 c90085e2
    cmp      r1, r0                   @ 0225D974 000051e1
    beq      loc_0225DD64             @ 0225D978 f900000a
    add      sp, sp, #0x34            @ 0225D97C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D980 f083bde8

@ ======================================================================
@ sub_0225D984  [arm]  addr=0x0225D984 size=0x4C8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225EB0C, sub_0225EB4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225D984:
    .arm
    cmp      r1, #0x258               @ 0225D984 960f51e3
    beq      loc_0225DC1C             @ 0225D988 a300000a
    add      sp, sp, #0x34            @ 0225D98C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D990 f083bde8
loc_0225D994:
    ldr      r0, [pc, #0x48c]         @ 0225D994 8c049fe5
    add      sp, sp, #0x34            @ 0225D998 34d08de2
    cmp      r1, r0                   @ 0225D99C 000051e1
    ldreq    r0, [r4, #4]             @ 0225D9A0 04009405
    biceq    r0, r0, #4               @ 0225D9A4 0400c003
    streq    r0, [r4, #4]             @ 0225D9A8 04008405
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225D9AC f083bde8
loc_0225D9B0:
    mov      r0, sb                   @ 0225D9B0 0900a0e1
    mov      r1, r0                   @ 0225D9B4 0010a0e1
    str      r6, [sp]                 @ 0225D9B8 00608de5
    mov      r2, r8                   @ 0225D9BC 0820a0e1
    mov      r3, #2                   @ 0225D9C0 0230a0e3
    bl       sub_0207FC98             @ 0225D9C4 b388f8eb
    ldr      r0, [r4, #0x78]          @ 0225D9C8 780094e5
    cmp      r0, #0                   @ 0225D9CC 000050e3
    moveq    r0, #0x190               @ 0225D9D0 190ea003
    addeq    sp, sp, #0x34            @ 0225D9D4 34d08d02
    streq    r0, [r4, #0x74]          @ 0225D9D8 74008405
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0225D9DC f083bd08
    cmp      r0, #1                   @ 0225D9E0 010050e3
    bne      loc_0225DA2C             @ 0225D9E4 1000001a
    add      r0, r4, #0x84            @ 0225D9E8 840084e2
    sub      r7, sp, #0xc             @ 0225D9EC 0c704de2
    ldr      r6, [pc, #0x434]         @ 0225D9F0 34649fe5 | ptr 0x02262728
    str      r0, [sp, #0xc]           @ 0225D9F4 0c008de5
    mov      r5, r7                   @ 0225D9F8 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225D9FC 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DA00 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DA04 030096e8
    stm      r5, {r0, r1}             @ 0225DA08 030085e8
    ldr      r0, [r4, #0xb4]          @ 0225DA0C b40094e5
    ldm      r7, {r1, r2, r3}         @ 0225DA10 0e0097e8
    bl       sub_02097930             @ 0225DA14 c5e7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DA18 740094e5
    add      sp, sp, #0x34            @ 0225DA1C 34d08de2
    add      r0, r0, #1               @ 0225DA20 010080e2
    str      r0, [r4, #0x74]          @ 0225DA24 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DA28 f083bde8
loc_0225DA2C:
    cmp      r0, #2                   @ 0225DA2C 020050e3
    bne      loc_0225DA78             @ 0225DA30 1000001a
    add      r0, r4, #0x84            @ 0225DA34 840084e2
    sub      r7, sp, #0xc             @ 0225DA38 0c704de2
    ldr      r6, [pc, #0x3ec]         @ 0225DA3C ec639fe5 | ptr 0x022626E0
    str      r0, [sp, #0xc]           @ 0225DA40 0c008de5
    mov      r5, r7                   @ 0225DA44 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225DA48 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DA4C 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DA50 030096e8
    stm      r5, {r0, r1}             @ 0225DA54 030085e8
    ldr      r0, [r4, #0xb4]          @ 0225DA58 b40094e5
    ldm      r7, {r1, r2, r3}         @ 0225DA5C 0e0097e8
    bl       sub_02097930             @ 0225DA60 b2e7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DA64 740094e5
    add      sp, sp, #0x34            @ 0225DA68 34d08de2
    add      r0, r0, #1               @ 0225DA6C 010080e2
    str      r0, [r4, #0x74]          @ 0225DA70 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DA74 f083bde8
loc_0225DA78:
    cmp      r0, #3                   @ 0225DA78 030050e3
    bne      loc_0225DAC4             @ 0225DA7C 1000001a
    add      r0, r4, #0x84            @ 0225DA80 840084e2
    sub      r7, sp, #0xc             @ 0225DA84 0c704de2
    ldr      r6, [pc, #0x3a4]         @ 0225DA88 a4639fe5 | ptr 0x02262698
    str      r0, [sp, #0xc]           @ 0225DA8C 0c008de5
    mov      r5, r7                   @ 0225DA90 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225DA94 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DA98 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DA9C 030096e8
    stm      r5, {r0, r1}             @ 0225DAA0 030085e8
    ldr      r0, [r4, #0xb4]          @ 0225DAA4 b40094e5
    ldm      r7, {r1, r2, r3}         @ 0225DAA8 0e0097e8
    bl       sub_02097930             @ 0225DAAC 9fe7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DAB0 740094e5
    add      sp, sp, #0x34            @ 0225DAB4 34d08de2
    add      r0, r0, #1               @ 0225DAB8 010080e2
    str      r0, [r4, #0x74]          @ 0225DABC 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DAC0 f083bde8
loc_0225DAC4:
    ldr      r0, [r4, #0x7c]          @ 0225DAC4 7c0094e5
    mov      r1, #0                   @ 0225DAC8 0010a0e3
    tst      r0, #0x20                @ 0225DACC 200010e3
    ldrne    r0, [r4, #4]             @ 0225DAD0 04009415
    mov      r2, r1                   @ 0225DAD4 0120a0e1
    bicne    r0, r0, #4               @ 0225DAD8 0400c013
    strne    r0, [r4, #4]             @ 0225DADC 04008415
    ldr      r0, [r4, #0x6c]          @ 0225DAE0 6c0094e5
    bl       sub_02086CB0             @ 0225DAE4 71a4f8eb
    mov      r0, #0x190               @ 0225DAE8 190ea0e3
    add      sp, sp, #0x34            @ 0225DAEC 34d08de2
    str      r0, [r4, #0x74]          @ 0225DAF0 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DAF4 f083bde8
loc_0225DAF8:
    add      r0, r4, #0x84            @ 0225DAF8 840084e2
    bl       sub_02097A24             @ 0225DAFC c8e7f8eb
    cmp      r0, #0                   @ 0225DB00 000050e3
    bne      loc_0225DB24             @ 0225DB04 0600001a
    ldr      r0, [r4, #0x7c]          @ 0225DB08 7c0094e5
    tst      r0, #0x20                @ 0225DB0C 200010e3
    ldrne    r0, [r4, #4]             @ 0225DB10 04009415
    bicne    r0, r0, #4               @ 0225DB14 0400c013
    strne    r0, [r4, #4]             @ 0225DB18 04008415
    mov      r0, #0x190               @ 0225DB1C 190ea0e3
    str      r0, [r4, #0x74]          @ 0225DB20 740084e5
loc_0225DB24:
    ldr      r0, [r4, #0x6c]          @ 0225DB24 6c0094e5
    ldr      r1, [r4, #0xa4]          @ 0225DB28 a41094e5
    ldr      r2, [r4, #0xa8]          @ 0225DB2C a82094e5
    bl       sub_02086CB0             @ 0225DB30 5ea4f8eb
    add      sp, sp, #0x34            @ 0225DB34 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DB38 f083bde8
loc_0225DB3C:
    ldr      r0, [r4, #0x7c]          @ 0225DB3C 7c0094e5
    cmp      r0, #0                   @ 0225DB40 000050e3
    beq      loc_0225DB50             @ 0225DB44 0100000a
    tst      r0, #0x20                @ 0225DB48 200010e3
    beq      loc_0225DB60             @ 0225DB4C 0300000a
loc_0225DB50:
    mov      r0, #0x258               @ 0225DB50 960fa0e3
    add      sp, sp, #0x34            @ 0225DB54 34d08de2
    str      r0, [r4, #0x74]          @ 0225DB58 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DB5C f083bde8
loc_0225DB60:
    tst      r0, #8                   @ 0225DB60 080010e3
    beq      loc_0225DB7C             @ 0225DB64 0400000a
    ldr      r1, [r4, #4]             @ 0225DB68 041094e5
    mov      r0, r8                   @ 0225DB6C 0800a0e1
    orr      r1, r1, #8               @ 0225DB70 081081e3
    str      r1, [r4, #4]             @ 0225DB74 041084e5
    bl       sub_0225EB0C             @ 0225DB78 e30300eb
loc_0225DB7C:
    ldr      r0, [r4, #0x74]          @ 0225DB7C 740094e5
    add      sp, sp, #0x34            @ 0225DB80 34d08de2
    add      r0, r0, #1               @ 0225DB84 010080e2
    str      r0, [r4, #0x74]          @ 0225DB88 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DB8C f083bde8
loc_0225DB90:
    ldr      r0, [r4, #0x7c]          @ 0225DB90 7c0094e5
    tst      r0, #8                   @ 0225DB94 080010e3
    beq      loc_0225DBA8             @ 0225DB98 0200000a
    bl       thunk_0207B370           @ 0225DB9C f375f8eb
    cmp      r0, #0                   @ 0225DBA0 000050e3
    bne      loc_0225DBE8             @ 0225DBA4 0f00001a
loc_0225DBA8:
    ldr      r0, [r4, #0x7c]          @ 0225DBA8 7c0094e5
    tst      r0, #4                   @ 0225DBAC 040010e3
    beq      loc_0225DBC4             @ 0225DBB0 0300000a
    bl       thunk_0207A3C0           @ 0225DBB4 0172f8eb
    ldr      r1, [pc, #0x278]         @ 0225DBB8 78129fe5
    tst      r0, r1                   @ 0225DBBC 010010e1
    bne      loc_0225DBE8             @ 0225DBC0 0800001a
loc_0225DBC4:
    ldr      r0, [r4, #0x7c]          @ 0225DBC4 7c0094e5
    tst      r0, #0x10                @ 0225DBC8 100010e3
    addeq    sp, sp, #0x34            @ 0225DBCC 34d08d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0225DBD0 f083bd08
    mvn      r0, #0                   @ 0225DBD4 0000e0e3
    bl       sub_0208C3C0             @ 0225DBD8 f8b9f8eb
    cmp      r0, #0                   @ 0225DBDC 000050e3
    addne    sp, sp, #0x34            @ 0225DBE0 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225DBE4 f083bd18
loc_0225DBE8:
    mov      r0, r8                   @ 0225DBE8 0800a0e1
    bl       sub_0208C1D4             @ 0225DBEC 78b9f8eb
    ldr      r0, [r4, #4]             @ 0225DBF0 040094e5
    tst      r0, #8                   @ 0225DBF4 080010e3
    beq      loc_0225DC0C             @ 0225DBF8 0300000a
    bic      r1, r0, #8               @ 0225DBFC 0810c0e3
    mov      r0, r8                   @ 0225DC00 0800a0e1
    str      r1, [r4, #4]             @ 0225DC04 041084e5
    bl       sub_0225EB4C             @ 0225DC08 cf0300eb
loc_0225DC0C:
    mov      r0, #0x258               @ 0225DC0C 960fa0e3
    add      sp, sp, #0x34            @ 0225DC10 34d08de2
    str      r0, [r4, #0x74]          @ 0225DC14 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DC18 f083bde8
loc_0225DC1C:
    ldr      r0, [r4, #0x80]          @ 0225DC1C 800094e5
    cmp      r0, #0                   @ 0225DC20 000050e3
    ldreq    r0, [pc, #0x1fc]         @ 0225DC24 fc019f05
    addeq    sp, sp, #0x34            @ 0225DC28 34d08d02
    streq    r0, [r4, #0x74]          @ 0225DC2C 74008405
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0225DC30 f083bd08
    cmp      r0, #1                   @ 0225DC34 010050e3
    bne      loc_0225DC80             @ 0225DC38 1000001a
    add      r0, r4, #0x84            @ 0225DC3C 840084e2
    sub      r7, sp, #0xc             @ 0225DC40 0c704de2
    ldr      r6, [pc, #0x1f0]         @ 0225DC44 f0619fe5 | ptr 0x022626B0
    str      r0, [sp, #0xc]           @ 0225DC48 0c008de5
    mov      r5, r7                   @ 0225DC4C 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225DC50 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DC54 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DC58 030096e8
    stm      r5, {r0, r1}             @ 0225DC5C 030085e8
    mov      r0, #0x20                @ 0225DC60 2000a0e3
    ldm      r7, {r1, r2, r3}         @ 0225DC64 0e0097e8
    bl       sub_02097930             @ 0225DC68 30e7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DC6C 740094e5
    add      sp, sp, #0x34            @ 0225DC70 34d08de2
    add      r0, r0, #1               @ 0225DC74 010080e2
    str      r0, [r4, #0x74]          @ 0225DC78 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DC7C f083bde8
loc_0225DC80:
    cmp      r0, #2                   @ 0225DC80 020050e3
    bne      loc_0225DCCC             @ 0225DC84 1000001a
    add      r0, r4, #0x84            @ 0225DC88 840084e2
    sub      r7, sp, #0xc             @ 0225DC8C 0c704de2
    ldr      r6, [pc, #0x1a8]         @ 0225DC90 a8619fe5 | ptr 0x02262710
    str      r0, [sp, #0xc]           @ 0225DC94 0c008de5
    mov      r5, r7                   @ 0225DC98 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225DC9C 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DCA0 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DCA4 030096e8
    stm      r5, {r0, r1}             @ 0225DCA8 030085e8
    mov      r0, #0x20                @ 0225DCAC 2000a0e3
    ldm      r7, {r1, r2, r3}         @ 0225DCB0 0e0097e8
    bl       sub_02097930             @ 0225DCB4 1de7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DCB8 740094e5
    add      sp, sp, #0x34            @ 0225DCBC 34d08de2
    add      r0, r0, #1               @ 0225DCC0 010080e2
    str      r0, [r4, #0x74]          @ 0225DCC4 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DCC8 f083bde8
loc_0225DCCC:
    cmp      r0, #4                   @ 0225DCCC 040050e3
    bne      loc_0225DD18             @ 0225DCD0 1000001a
    add      r0, r4, #0x84            @ 0225DCD4 840084e2
    sub      r7, sp, #0xc             @ 0225DCD8 0c704de2
    ldr      r6, [pc, #0x160]         @ 0225DCDC 60619fe5 | ptr 0x022626C8
    str      r0, [sp, #0xc]           @ 0225DCE0 0c008de5
    mov      r5, r7                   @ 0225DCE4 0750a0e1
    ldm      r6!, {r0, r1, r2, r3}    @ 0225DCE8 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 0225DCEC 0f00a5e8
    ldm      r6, {r0, r1}             @ 0225DCF0 030096e8
    stm      r5, {r0, r1}             @ 0225DCF4 030085e8
    mov      r0, #0x20                @ 0225DCF8 2000a0e3
    ldm      r7, {r1, r2, r3}         @ 0225DCFC 0e0097e8
    bl       sub_02097930             @ 0225DD00 0ae7f8eb
    ldr      r0, [r4, #0x74]          @ 0225DD04 740094e5
    add      sp, sp, #0x34            @ 0225DD08 34d08de2
    add      r0, r0, #1               @ 0225DD0C 010080e2
    str      r0, [r4, #0x74]          @ 0225DD10 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DD14 f083bde8
loc_0225DD18:
    ldr      r0, [r4, #0x6c]          @ 0225DD18 6c0094e5
    ldr      r1, [pc, #0x124]         @ 0225DD1C 24119fe5
    mov      r2, sb                   @ 0225DD20 0920a0e1
    bl       sub_02086CB0             @ 0225DD24 e1a3f8eb
    add      r0, r5, #0xc9            @ 0225DD28 c90085e2
    add      sp, sp, #0x34            @ 0225DD2C 34d08de2
    str      r0, [r4, #0x74]          @ 0225DD30 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DD34 f083bde8
loc_0225DD38:
    add      r0, r4, #0x84            @ 0225DD38 840084e2
    bl       sub_02097A24             @ 0225DD3C 38e7f8eb
    cmp      r0, #0                   @ 0225DD40 000050e3
    addeq    r0, r5, #0xc9            @ 0225DD44 c9008502
    streq    r0, [r4, #0x74]          @ 0225DD48 74008405
    ldr      r0, [r4, #0x6c]          @ 0225DD4C 6c0094e5
    ldr      r1, [r4, #0xa4]          @ 0225DD50 a41094e5
    ldr      r2, [r4, #0xa8]          @ 0225DD54 a82094e5
    bl       sub_02086CB0             @ 0225DD58 d4a3f8eb
    add      sp, sp, #0x34            @ 0225DD5C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DD60 f083bde8
loc_0225DD64:
    ldr      r0, [r4, #0x6c]          @ 0225DD64 6c0094e5
    bl       sub_02086C78             @ 0225DD68 c2a3f8eb
    ldr      r0, [r4, #0x68]          @ 0225DD6C 680094e5
    bl       sub_020869F4             @ 0225DD70 1fa3f8eb
    rsb      r1, r5, #0x190           @ 0225DD74 191e65e2
    str      r1, [r4, #0x6c]          @ 0225DD78 6c1084e5
    mov      r0, sb                   @ 0225DD7C 0900a0e1
    mov      r3, r0                   @ 0225DD80 0030a0e1
    mov      r1, r8                   @ 0225DD84 0810a0e1
    mov      r2, #2                   @ 0225DD88 0220a0e3
    str      r6, [sp]                 @ 0225DD8C 00608de5
    bl       sub_0207FC98             @ 0225DD90 c087f8eb
    ldr      r0, [pc, #0x8c]          @ 0225DD94 8c009fe5
    add      sp, sp, #0x34            @ 0225DD98 34d08de2
    str      r0, [r4, #0x74]          @ 0225DD9C 740084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DDA0 f083bde8
loc_0225DDA4:
    ldr      r0, [r4, #0x5c]          @ 0225DDA4 5c0094e5
    add      r0, r4, r0, lsl #2       @ 0225DDA8 000184e0
    ldr      r0, [r0, #0x20]          @ 0225DDAC 200090e5
    cmn      r0, #1                   @ 0225DDB0 010070e3
    beq      loc_0225DDC8             @ 0225DDB4 0300000a
    bl       sub_020850D8             @ 0225DDB8 c69cf8eb
    tst      r0, #0x30                @ 0225DDBC 300010e3
    addne    sp, sp, #0x34            @ 0225DDC0 34d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225DDC4 f083bd18
loc_0225DDC8:
    ldr      r0, [r4, #4]             @ 0225DDC8 040094e5
    add      sp, sp, #0x34            @ 0225DDCC 34d08de2
    bic      r0, r0, #4               @ 0225DDD0 0400c0e3
    str      r0, [r4, #4]             @ 0225DDD4 040084e5
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225DDD8 f083bde8
loc_0225DDDC:
    add      r0, r4, #0x2c            @ 0225DDDC 2c0084e2
    bl       sub_02097A24             @ 0225DDE0 0fe7f8eb
    cmp      r0, #0                   @ 0225DDE4 000050e3
    ldreq    r0, [r4, #4]             @ 0225DDE8 04009405
    ldr      r1, [r4, #0x4c]          @ 0225DDEC 4c1094e5
    biceq    r0, r0, #4               @ 0225DDF0 0400c003
    streq    r0, [r4, #4]             @ 0225DDF4 04008405
    ldr      r0, [r4, #0x5c]          @ 0225DDF8 5c0094e5
    ldr      r2, [r4, #0x50]          @ 0225DDFC 502094e5
    add      r0, r4, r0, lsl #2       @ 0225DE00 000184e0
    ldr      r0, [r0, #0x20]          @ 0225DE04 200090e5
    .thumb
loc_0225DE08:
    ldr      r4, [sp, #0x54]          @ 0225DE08 159c
    .hword   0xEBF8              @ 0225DE0A
    .word    0xE28DD034          @ 0225DE0C
    .word    0xE8BD83F0          @ 0225DE10
    .word    0x00000259          @ 0225DE14
    .word    0x02262758          @ 0225DE18
    .word    0x02262680          @ 0225DE1C
    .word    0x0000045B          @ 0225DE20
    .word    0x00000191          @ 0225DE24
    .word    0x00002710          @ 0225DE28
    .word    0x02262728          @ 0225DE2C
    .word    0x022626E0          @ 0225DE30
    .word    0x02262698          @ 0225DE34
    .word    0x00002F0F          @ 0225DE38
    .word    0x022626B0          @ 0225DE3C
    .word    0x02262710          @ 0225DE40
    .word    0x022626C8          @ 0225DE44
    .word    0x000003E7          @ 0225DE48

@ ======================================================================
@ sub_0225DE4C  [arm]  addr=0x0225DE4C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225DE4C:
    .arm
    push     {r4, r5, r6, lr}         @ 0225DE4C 70402de9
    mov      r4, r0                   @ 0225DE50 0040a0e1
    ldr      r1, [r4]                 @ 0225DE54 001094e5
    ldr      r0, [pc, #0xd4]          @ 0225DE58 d4009fe5
    cmp      r1, r0                   @ 0225DE5C 000051e1
    popne    {r4, r5, r6, pc}         @ 0225DE60 7080bd18
    ldr      r0, [r4, #0x6c]          @ 0225DE64 6c0094e5
    mvn      r5, #0                   @ 0225DE68 0050e0e3
    cmp      r0, r5                   @ 0225DE6C 050050e1
    beq      loc_0225DE84             @ 0225DE70 0300000a
    bl       sub_02086C78             @ 0225DE74 7fa3f8eb
    ldr      r0, [r4, #0x68]          @ 0225DE78 680094e5
    bl       sub_020869F4             @ 0225DE7C dca2f8eb
    str      r5, [r4, #0x6c]          @ 0225DE80 6c5084e5
loc_0225DE84:
    mov      r6, #0                   @ 0225DE84 0060a0e3
    mov      r5, r6                   @ 0225DE88 0650a0e1

@ ======================================================================
@ sub_0225DE8C  [arm]  addr=0x0225DE8C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225DE8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225DE8C:
    .arm
    add      r0, r4, r6, lsl #2       @ 0225DE8C 060184e0
    ldr      r0, [r0, #0x60]          @ 0225DE90 600090e5
    cmp      r0, #0                   @ 0225DE94 000050e3
    beq      loc_0225DEA8             @ 0225DE98 0200000a
    bl       sub_0208AFC0             @ 0225DE9C 47b4f8eb
    add      r0, r4, r6, lsl #2       @ 0225DEA0 060184e0
    str      r5, [r0, #0x60]          @ 0225DEA4 605080e5
loc_0225DEA8:
    add      r6, r6, #1               @ 0225DEA8 016086e2
    cmp      r6, #2                   @ 0225DEAC 020056e3
    blt      sub_0225DE8C             @ 0225DEB0 f5ffffba
    mov      r6, #0                   @ 0225DEB4 0060a0e3
    mvn      r5, #0                   @ 0225DEB8 0050e0e3

@ ======================================================================
@ sub_0225DEBC  [arm]  addr=0x0225DEBC size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225DEBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225DEBC:
    .arm
    add      r0, r4, r6, lsl #2       @ 0225DEBC 060184e0
    ldr      r0, [r0, #0x20]          @ 0225DEC0 200090e5
    cmp      r0, r5                   @ 0225DEC4 050050e1
    beq      loc_0225DED8             @ 0225DEC8 0200000a
    bl       sub_02084DA4             @ 0225DECC b49bf8eb
    add      r0, r4, r6, lsl #2       @ 0225DED0 060184e0
    str      r5, [r0, #0x20]          @ 0225DED4 205080e5
loc_0225DED8:
    add      r6, r6, #1               @ 0225DED8 016086e2
    cmp      r6, #3                   @ 0225DEDC 030056e3
    blt      sub_0225DEBC             @ 0225DEE0 f5ffffba
    ldr      r0, [r4, #0x18]          @ 0225DEE4 180094e5
    mvn      r5, #0                   @ 0225DEE8 0050e0e3
    cmp      r0, r5                   @ 0225DEEC 050050e1
    beq      loc_0225DF08             @ 0225DEF0 0400000a
    bl       sub_02084DA4             @ 0225DEF4 aa9bf8eb
    ldr      r0, [r4, #0x1c]          @ 0225DEF8 1c0094e5
    bl       sub_02084DA4             @ 0225DEFC a89bf8eb
    str      r5, [r4, #0x18]          @ 0225DF00 185084e5
    str      r5, [r4, #0x1c]          @ 0225DF04 1c5084e5
loc_0225DF08:
    ldr      r0, [r4, #4]             @ 0225DF08 040094e5
    tst      r0, #2                   @ 0225DF0C 020010e3
    popeq    {r4, r5, r6, pc}         @ 0225DF10 7080bd08
    cmp      r4, #0                   @ 0225DF14 000054e3
    beq      loc_0225DF20             @ 0225DF18 0000000a
    bl       alloc_count_dec          @ 0225DF1C 8370f8eb
loc_0225DF20:
    ldr      r0, [pc, #0x10]          @ 0225DF20 10009fe5
    mov      r1, r4                   @ 0225DF24 0410a0e1
    ldr      r0, [r0]                 @ 0225DF28 000090e5
    bl       heap_free                @ 0225DF2C f229f7eb
    pop      {r4, r5, r6, pc}         @ 0225DF30 7080bde8
    .word    0x52535054          @ 0225DF34
    .word    0x02173614          @ 0225DF38

@ ======================================================================
@ sub_0225DF3C  [arm]  addr=0x0225DF3C size=0xC0  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225DF3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225DF3C f8402de9
    ldr      r4, [pc, #0xd8]          @ 0225DF40 d8409fe5
    mov      r7, r0                   @ 0225DF44 0070a0e1
    ldr      r0, [r4]                 @ 0225DF48 000094e5
    mov      r6, r1                   @ 0225DF4C 0160a0e1
    mov      r5, r2                   @ 0225DF50 0250a0e1
    mov      r4, r3                   @ 0225DF54 0340a0e1
    cmp      r0, #0                   @ 0225DF58 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0225DF5C f880bd18
    ldr      r0, [pc, #0xbc]          @ 0225DF60 bc009fe5
    cmp      r7, r0                   @ 0225DF64 000057e1
    movge    r7, r0                   @ 0225DF68 0070a0a1
    bge      loc_0225DF78             @ 0225DF6C 010000aa
    cmp      r7, #0                   @ 0225DF70 000057e3
    movle    r7, #0                   @ 0225DF74 0070a0d3
loc_0225DF78:
    ldr      r0, [pc, #0xa8]          @ 0225DF78 a8009fe5
    cmp      r6, r0                   @ 0225DF7C 000056e1
    movge    r6, r0                   @ 0225DF80 0060a0a1
    bge      loc_0225DF90             @ 0225DF84 010000aa
    cmp      r6, #0                   @ 0225DF88 000056e3
    movle    r6, #0                   @ 0225DF8C 0060a0d3
loc_0225DF90:
    ldr      r0, [pc, #0x94]          @ 0225DF90 94009fe5 | func pointer
    mov      r1, #0x200               @ 0225DF94 021ca0e3
    bl       sub_0207902C             @ 0225DF98 236cf8eb
    mov      r1, #0x3c                @ 0225DF9C 3c10a0e3
    ldr      r2, [pc, #0x88]          @ 0225DFA0 88209fe5 | func pointer
    mov      ip, #0                   @ 0225DFA4 00c0a0e3
    str      r2, [r0, #0x10]          @ 0225DFA8 102080e5
    mul      r1, r7, r1               @ 0225DFAC 970101e0
    str      ip, [r0, #0x20]          @ 0225DFB0 20c080e5
    sub      r3, ip, #1               @ 0225DFB4 01304ce2
    str      r3, [r0, #0x24]          @ 0225DFB8 243080e5
    mov      r2, #0x20                @ 0225DFBC 2020a0e3
    str      r2, [r0, #0x1c]          @ 0225DFC0 1c2080e5
    str      r1, [r0, #0x54]          @ 0225DFC4 541080e5
    str      r1, [r0, #0x50]          @ 0225DFC8 501080e5
    str      r1, [r0, #0x58]          @ 0225DFCC 581080e5
    str      ip, [r0, #0x5c]          @ 0225DFD0 5cc080e5
    str      r5, [r0, #0x64]          @ 0225DFD4 645080e5
    str      r6, [r0, #0x60]          @ 0225DFD8 606080e5
    str      r3, [r0, #0x68]          @ 0225DFDC 683080e5
    str      r4, [r0, #0x6c]          @ 0225DFE0 6c4080e5
    str      ip, [r0, #0x70]          @ 0225DFE4 70c080e5
    str      r3, [r0, #0x2c]          @ 0225DFE8 2c3080e5
    str      r3, [r0, #0x30]          @ 0225DFEC 303080e5
    str      r3, [r0, #0x34]          @ 0225DFF0 343080e5
    str      r3, [r0, #0x38]          @ 0225DFF4 383080e5
    str      r3, [r0, #0x3c]          @ 0225DFF8 3c3080e5

@ ======================================================================
@ sub_0225DFFC  [arm]  addr=0x0225DFFC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225DFFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225DFFC:
    .arm
    add      r1, r0, ip, lsl #2       @ 0225DFFC 0c1180e0
    add      ip, ip, #1               @ 0225E000 01c08ce2
    str      r3, [r1, #0x40]          @ 0225E004 403081e5
    cmp      ip, #3                   @ 0225E008 03005ce3
    blt      sub_0225DFFC             @ 0225E00C faffffba
    ldr      r1, [pc, #8]             @ 0225E010 08109fe5
    str      r3, [r0, #0x4c]          @ 0225E014 4c3080e5
    str      r0, [r1]                 @ 0225E018 000081e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0225E01C f880bde8
    .word    0x02263EA4          @ 0225E020
    .word    0x000003E7          @ 0225E024
    .word    0x0000270F          @ 0225E028
    .word    0x0225E034          @ 0225E02C | func pointer -> sub_0225E034
    .word    0x0225E488          @ 0225E030 | func pointer -> sub_0225E488

@ ======================================================================
@ sub_0225E034  [arm]  addr=0x0225E034 size=0x128  category=unknown
@   - Contains a loop
@   - Calls: sub_0225EAD0, sub_0225E15C, sub_0225E17C, sub_0225E588
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E034:
    .arm
    push     {r4, lr}                 @ 0225E034 10402de9
    bl       thunk_02079140           @ 0225E038 406cf8eb
    mov      r4, r0                   @ 0225E03C 0040a0e1
    ldr      r0, [r4, #0x1c]          @ 0225E040 1c0094e5
    tst      r0, #0x200               @ 0225E044 020c10e3
    beq      loc_0225E0A8             @ 0225E048 1600000a
    tst      r0, #1                   @ 0225E04C 010010e3
    beq      loc_0225E070             @ 0225E050 0600000a
    mov      r0, #0xc8                @ 0225E054 c800a0e3
    str      r0, [r4, #0x24]          @ 0225E058 240084e5
    ldr      r1, [r4, #0x1c]          @ 0225E05C 1c1094e5
    ldr      r0, [pc, #0x108]         @ 0225E060 08019fe5
    and      r0, r1, r0               @ 0225E064 000001e0
loc_0225E068:
    str      r0, [r4, #0x1c]          @ 0225E068 1c0084e5
    b        loc_0225E0A8             @ 0225E06C 0d0000ea
loc_0225E070:
    tst      r0, #2                   @ 0225E070 020010e3
    beq      loc_0225E090             @ 0225E074 0500000a
    ldr      r0, [pc, #0xf4]          @ 0225E078 f4009fe5
    str      r0, [r4, #0x24]          @ 0225E07C 240084e5
    bl       sub_0225EAD0             @ 0225E080 920200eb
    ldr      r0, [r4, #0x1c]          @ 0225E084 1c0094e5
    bic      r0, r0, #2               @ 0225E088 0200c0e3
    b        loc_0225E068             @ 0225E08C f5ffffea
loc_0225E090:
    tst      r0, #4                   @ 0225E090 040010e3
    ldrne    r0, [pc, #0xdc]          @ 0225E094 dc009f15
    strne    r0, [r4, #0x24]          @ 0225E098 24008415
    ldrne    r0, [r4, #0x1c]          @ 0225E09C 1c009415
    bicne    r0, r0, #4               @ 0225E0A0 0400c013
    strne    r0, [r4, #0x1c]          @ 0225E0A4 1c008415
loc_0225E0A8:
    ldr      r1, [r4, #0x24]          @ 0225E0A8 241094e5
    mvn      r0, #0                   @ 0225E0AC 0000e0e3
    cmp      r1, r0                   @ 0225E0B0 000051e1
    beq      loc_0225E0E4             @ 0225E0B4 0a00000a
    str      r1, [r4, #0x20]          @ 0225E0B8 201084e5
    str      r0, [r4, #0x24]          @ 0225E0BC 240084e5
    cmp      r1, #0xc8                @ 0225E0C0 c80051e3
    ldrne    r0, [pc, #0xa8]          @ 0225E0C4 a8009f15
    cmpne    r1, r0                   @ 0225E0C8 00005111
    ldreq    r0, [r4, #0x1c]          @ 0225E0CC 1c009405
    orreq    r0, r0, #0x200           @ 0225E0D0 020c8003
    streq    r0, [r4, #0x1c]          @ 0225E0D4 1c008405
    ldrne    r0, [r4, #0x1c]          @ 0225E0D8 1c009415
    bicne    r0, r0, #0x200           @ 0225E0DC 020cc013
    strne    r0, [r4, #0x1c]          @ 0225E0E0 1c008415
loc_0225E0E4:
    ldr      r2, [r4, #0x20]          @ 0225E0E4 202094e5
    cmp      r2, #0xc8                @ 0225E0E8 c80052e3
    bgt      loc_0225E100             @ 0225E0EC 030000ca
    bge      loc_0225E144             @ 0225E0F0 130000aa
    cmp      r2, #0                   @ 0225E0F4 000052e3
    beq      loc_0225E128             @ 0225E0F8 0a00000a
    b        sub_0225E15C             @ 0225E0FC 160000ea
loc_0225E100:
    ldr      r1, [pc, #0x70]          @ 0225E100 70109fe5
    cmp      r2, r1                   @ 0225E104 010052e1
    bgt      sub_0225E15C             @ 0225E108 130000ca
    sub      r0, r1, #1               @ 0225E10C 010041e2
    cmp      r2, r0                   @ 0225E110 000052e1
    blt      sub_0225E15C             @ 0225E114 100000ba
    beq      sub_0225E15C             @ 0225E118 0f00000a
    cmp      r2, r1                   @ 0225E11C 010052e1
    beq      loc_0225E154             @ 0225E120 0b00000a
    b        sub_0225E15C             @ 0225E124 0c0000ea
loc_0225E128:
    bl       sub_0225E17C             @ 0225E128 130000eb
    ldr      r1, [r4, #0x1c]          @ 0225E12C 1c1094e5
    ldr      r0, [pc, #0x3c]          @ 0225E130 3c009fe5
    orr      r1, r1, #0x1000          @ 0225E134 011a81e3
    str      r1, [r4, #0x1c]          @ 0225E138 1c1084e5
    str      r0, [r4, #0x24]          @ 0225E13C 240084e5
    b        sub_0225E15C             @ 0225E140 050000ea
loc_0225E144:
    mov      r0, r4                   @ 0225E144 0400a0e1
    mov      r1, #0                   @ 0225E148 0010a0e3
    bl       sub_0225E588             @ 0225E14C 0d0100eb
    b        sub_0225E15C             @ 0225E150 010000ea
loc_0225E154:
    mov      r0, r4                   @ 0225E154 0400a0e1
    bl       sub_02079118             @ 0225E158 ee6bf8eb

@ ======================================================================
@ sub_0225E15C  [arm]  addr=0x0225E15C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C0BC, sub_0225C68C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E15C:
    .arm
    mov      r0, r4                   @ 0225E15C 0400a0e1
    bl       sub_0225C0BC             @ 0225E160 d5f7ffeb
    mov      r0, r4                   @ 0225E164 0400a0e1
    bl       sub_0225C68C             @ 0225E168 47f9ffeb
    pop      {r4, pc}                 @ 0225E16C 1080bde8
    .word    0xFFFFEFDE          @ 0225E170
    .word    0x0000270F          @ 0225E174
    .word    0x00002710          @ 0225E178

@ ======================================================================
@ sub_0225E17C  [arm]  addr=0x0225E17C size=0x248  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B728, sub_0225E3C4, sub_0225BF14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E17C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225E17C f84f2de9
    sub      sp, sp, #0x30            @ 0225E180 30d04de2
    bl       thunk_02079140           @ 0225E184 ed6bf8eb
    ldr      r1, [pc, #0x22c]         @ 0225E188 2c129fe5
    mov      sl, r0                   @ 0225E18C 00a0a0e1
    ldr      r0, [r1]                 @ 0225E190 000091e5
    mov      r1, #0x104               @ 0225E194 411fa0e3
    mov      r2, #4                   @ 0225E198 0420a0e3
    bl       heap_alloc               @ 0225E19C 4a29f7eb
    movs     r4, r0                   @ 0225E1A0 0040b0e1
    beq      loc_0225E1AC             @ 0225E1A4 0000000a
    bl       alloc_count_inc          @ 0225E1A8 da6ff8eb
loc_0225E1AC:
    ldr      r0, [pc, #0x208]         @ 0225E1AC 08029fe5
    str      r4, [sl, #0x74]          @ 0225E1B0 74408ae5
    ldr      r0, [r0]                 @ 0225E1B4 000090e5
    mov      r1, #0x174               @ 0225E1B8 5d1fa0e3
    mov      r2, #4                   @ 0225E1BC 0420a0e3
    bl       heap_alloc               @ 0225E1C0 4129f7eb
    movs     r5, r0                   @ 0225E1C4 0050b0e1
    beq      loc_0225E1D0             @ 0225E1C8 0000000a
    bl       alloc_count_inc          @ 0225E1CC d16ff8eb
loc_0225E1D0:
    mov      r4, #4                   @ 0225E1D0 0440a0e3
    mov      r0, r4                   @ 0225E1D4 0400a0e1
    str      r5, [sl, #0x78]          @ 0225E1D8 78508ae5
    bl       resource_ref_acquire     @ 0225E1DC d2aaf8eb
    mov      sb, #0x65                @ 0225E1E0 6590a0e3
    mov      r0, sb                   @ 0225E1E4 0900a0e1
    bl       thunk_02088128           @ 0225E1E8 cea7f8eb
    mov      r0, #0x62                @ 0225E1EC 6200a0e3
    bl       thunk_02088128           @ 0225E1F0 cca7f8eb
    mov      r7, #1                   @ 0225E1F4 0170a0e3
    mov      r8, #0                   @ 0225E1F8 0080a0e3
    str      r8, [sp]                 @ 0225E1FC 00808de5
    str      r8, [sp, #4]             @ 0225E200 04808de5
    mov      fp, #3                   @ 0225E204 03b0a0e3
    str      r8, [sp, #8]             @ 0225E208 08808de5
    mov      r0, r7                   @ 0225E20C 0700a0e1
    mov      r1, fp                   @ 0225E210 0b10a0e1
    mov      r2, sb                   @ 0225E214 0920a0e1
    mov      r3, r7                   @ 0225E218 0730a0e1
    bl       sub_02087A48             @ 0225E21C 09a6f8eb
    ldr      r0, [sl, #0x78]          @ 0225E220 78009ae5
    bl       sub_0225B728             @ 0225E224 3ff5ffeb
    mov      r0, sl                   @ 0225E228 0a00a0e1
    bl       sub_0225E3C4             @ 0225E22C 640000eb
    mov      r6, #0x48                @ 0225E230 4860a0e3
    mov      r5, #0x39                @ 0225E234 3950a0e3
    mov      r1, #0x7e                @ 0225E238 7e10a0e3
    rsb      r0, r4, #0x9c0           @ 0225E23C 270d64e2
    strb     r1, [sp, #0x24]          @ 0225E240 2410cde5
    str      sb, [sp, #0xc]           @ 0225E244 0c908de5
    str      r8, [sp, #0x1c]          @ 0225E248 1c808de5
    strb     r7, [sp, #0x25]          @ 0225E24C 2570cde5
    str      r6, [sp, #0x10]          @ 0225E250 10608de5
    str      r5, [sp, #0x14]          @ 0225E254 14508de5
    add      r4, sp, #0xc             @ 0225E258 0c408de2
    mov      r1, r7                   @ 0225E25C 0710a0e1
    str      r4, [sp]                 @ 0225E260 00408de5
    mov      r2, r7                   @ 0225E264 0720a0e1
    mov      r3, r8                   @ 0225E268 0830a0e1
    bl       sub_020849AC             @ 0225E26C ce99f8eb
    str      r0, [sl, #0x34]          @ 0225E270 34008ae5
    mov      r1, #0x50                @ 0225E274 5010a0e3
    str      r1, [sp, #0x10]          @ 0225E278 10108de5
    mov      r1, #0x40                @ 0225E27C 4010a0e3
    str      r1, [sp, #0x14]          @ 0225E280 14108de5
    mov      r1, #0x7d                @ 0225E284 7d10a0e3
    strb     r1, [sp, #0x24]          @ 0225E288 2410cde5
    str      sb, [sp, #0xc]           @ 0225E28C 0c908de5
    str      r8, [sp, #0x1c]          @ 0225E290 1c808de5
    strb     r7, [sp, #0x25]          @ 0225E294 2570cde5
    rsb      r0, sb, #0xa20           @ 0225E298 a20e69e2
    str      r4, [sp]                 @ 0225E29C 00408de5
    mov      r1, r7                   @ 0225E2A0 0710a0e1
    mov      r2, #5                   @ 0225E2A4 0520a0e3
    mov      r3, r8                   @ 0225E2A8 0830a0e1
    bl       sub_020849AC             @ 0225E2AC be99f8eb
    str      r0, [sl, #0x30]          @ 0225E2B0 30008ae5
    str      r5, [sp, #0x14]          @ 0225E2B4 14508de5
    str      r6, [sp, #0x10]          @ 0225E2B8 10608de5
    mov      r6, #0x61                @ 0225E2BC 6160a0e3
    mov      r0, #0x7c                @ 0225E2C0 7c00a0e3
    ldr      r5, [pc, #0xf4]          @ 0225E2C4 f4509fe5
    strb     r0, [sp, #0x24]          @ 0225E2C8 2400cde5
    strb     r7, [sp, #0x25]          @ 0225E2CC 2570cde5
    str      r6, [sp, #0xc]           @ 0225E2D0 0c608de5
    mov      r1, r7                   @ 0225E2D4 0710a0e1
    mov      r0, r5                   @ 0225E2D8 0500a0e1
    mov      r2, r8                   @ 0225E2DC 0820a0e1
    mov      r3, r8                   @ 0225E2E0 0830a0e1
    str      r4, [sp]                 @ 0225E2E4 00408de5
    bl       sub_020849AC             @ 0225E2E8 af99f8eb
    mov      sb, #2                   @ 0225E2EC 0290a0e3
    mov      r1, sb                   @ 0225E2F0 0910a0e1
    str      r0, [sl, #0x2c]          @ 0225E2F4 2c008ae5
    bl       sub_02085084             @ 0225E2F8 619bf8eb
    mov      r0, #0xd8                @ 0225E2FC d800a0e3
    str      r0, [sp, #0x10]          @ 0225E300 10008de5
    mov      r0, #0x98                @ 0225E304 9800a0e3
    sub      r5, r5, #0xe             @ 0225E308 0e5045e2
    str      r0, [sp, #0x14]          @ 0225E30C 14008de5
    str      r6, [sp, #0xc]           @ 0225E310 0c608de5
    strb     fp, [sp, #0x25]          @ 0225E314 25b0cde5
    strb     r8, [sp, #0x24]          @ 0225E318 2480cde5
    mov      r0, r5                   @ 0225E31C 0500a0e1
    mov      r1, sb                   @ 0225E320 0910a0e1
    mov      r2, r8                   @ 0225E324 0820a0e1
    mov      r3, r8                   @ 0225E328 0830a0e1
    str      r4, [sp]                 @ 0225E32C 00408de5
    bl       sub_020849AC             @ 0225E330 9d99f8eb
    mov      r1, sb                   @ 0225E334 0910a0e1
    str      r0, [sl, #0x38]          @ 0225E338 38008ae5
    bl       sub_02085084             @ 0225E33C 509bf8eb
    mov      r2, #0xf0                @ 0225E340 f020a0e3
    str      r2, [sp, #0x10]          @ 0225E344 10208de5
    mov      r2, #0xa8                @ 0225E348 a820a0e3
    str      r2, [sp, #0x14]          @ 0225E34C 14208de5
    strb     r8, [sp, #0x25]          @ 0225E350 2580cde5
    mov      r0, r5                   @ 0225E354 0500a0e1
    mov      r1, r7                   @ 0225E358 0710a0e1
    mov      r3, r8                   @ 0225E35C 0830a0e1
    mov      r2, #0xe                 @ 0225E360 0e20a0e3
    str      r4, [sp]                 @ 0225E364 00408de5
    bl       sub_020849AC             @ 0225E368 8f99f8eb
    mov      r1, sb                   @ 0225E36C 0910a0e1
    str      r0, [sl, #0x3c]          @ 0225E370 3c008ae5
    bl       sub_02085084             @ 0225E374 429bf8eb
    mov      r0, sl                   @ 0225E378 0a00a0e1
    bl       sub_0225BF14             @ 0225E37C e4f6ffeb
    mov      r0, #0xf3                @ 0225E380 f300a0e3
    bl       sub_0208BE88             @ 0225E384 bfb6f8eb
    mov      r0, #0xd3                @ 0225E388 d300a0e3
    bl       sub_0208BE88             @ 0225E38C bdb6f8eb
    mov      r0, #0xd4                @ 0225E390 d400a0e3
    bl       sub_0208BE88             @ 0225E394 bbb6f8eb
    mov      r0, #0xd5                @ 0225E398 d500a0e3
    bl       sub_0208BE88             @ 0225E39C b9b6f8eb
    mov      r0, #0xd6                @ 0225E3A0 d600a0e3
    bl       sub_0208BE88             @ 0225E3A4 b7b6f8eb
    mov      r0, #0xd9                @ 0225E3A8 d900a0e3
    bl       sub_0208BE88             @ 0225E3AC b5b6f8eb
    bl       sub_0208BEB4             @ 0225E3B0 bfb6f8eb
    add      sp, sp, #0x30            @ 0225E3B4 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225E3B8 f88fbde8
    .word    0x02173614          @ 0225E3BC
    .word    0x000009BA          @ 0225E3C0

@ ======================================================================
@ sub_0225E3C4  [arm]  addr=0x0225E3C4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E3C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225E3C4 f84f2de9
    sub      sp, sp, #0x28            @ 0225E3C8 28d04de2
    ldr      r7, [pc, #0xa8]          @ 0225E3CC a8709fe5 | ptr 0x02262674
    mov      sl, r0                   @ 0225E3D0 00a0a0e1
    mov      sb, #0                   @ 0225E3D4 0090a0e3
    mov      r8, #0x61                @ 0225E3D8 6180a0e3
    mov      fp, #8                   @ 0225E3DC 08b0a0e3
    mov      r6, #0x7e                @ 0225E3E0 7e60a0e3
    mov      r5, #1                   @ 0225E3E4 0150a0e3
    add      r4, sp, #4               @ 0225E3E8 04408de2

@ ======================================================================
@ sub_0225E3EC  [arm]  addr=0x0225E3EC size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225E3EC, sub_0225E588
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E3EC:
    .arm
    ldr      r2, [r7, sb, lsl #2]     @ 0225E3EC 092197e7
    ldr      r0, [pc, #0x88]          @ 0225E3F0 88009fe5
    str      r2, [sp, #8]             @ 0225E3F4 08208de5
    mov      r1, r5                   @ 0225E3F8 0510a0e1
    mov      r2, #2                   @ 0225E3FC 0220a0e3
    str      r8, [sp, #4]             @ 0225E400 04808de5
    str      fp, [sp, #0xc]           @ 0225E404 0cb08de5
    strb     r6, [sp, #0x1c]          @ 0225E408 1c60cde5
    strb     r5, [sp, #0x1d]          @ 0225E40C 1d50cde5
    mov      r3, #0                   @ 0225E410 0030a0e3
    str      r4, [sp]                 @ 0225E414 00408de5
    bl       sub_020849AC             @ 0225E418 6399f8eb
    add      r1, sl, sb, lsl #2       @ 0225E41C 09118ae0
    add      sb, sb, #1               @ 0225E420 019089e2
    str      r0, [r1, #0x40]          @ 0225E424 400081e5
    cmp      sb, #3                   @ 0225E428 030059e3
    blt      sub_0225E3EC             @ 0225E42C eeffffba
    mov      r0, #0xa0                @ 0225E430 a000a0e3
    str      r0, [sp, #8]             @ 0225E434 08008de5
    mov      r0, #0                   @ 0225E438 0000a0e3
    str      r0, [sp, #0xc]           @ 0225E43C 0c008de5
    str      r8, [sp, #4]             @ 0225E440 04808de5
    strb     r6, [sp, #0x1c]          @ 0225E444 1c60cde5
    strb     r5, [sp, #0x1d]          @ 0225E448 1d50cde5
    ldr      r0, [pc, #0x30]          @ 0225E44C 30009fe5
    mov      r1, r5                   @ 0225E450 0510a0e1
    mov      r2, r5                   @ 0225E454 0520a0e1
    mov      r3, #0                   @ 0225E458 0030a0e3
    str      r4, [sp]                 @ 0225E45C 00408de5
    bl       sub_020849AC             @ 0225E460 5199f8eb
    str      r0, [sl, #0x4c]          @ 0225E464 4c008ae5
    mov      r0, sl                   @ 0225E468 0a00a0e1
    mov      r1, r5                   @ 0225E46C 0510a0e1
    bl       sub_0225E588             @ 0225E470 440000eb
    add      sp, sp, #0x28            @ 0225E474 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225E478 f88fbde8
    .word    0x02262674          @ 0225E47C
    .word    0x000009BE          @ 0225E480
    .word    0x000009BD          @ 0225E484

@ ======================================================================
@ sub_0225E488  [arm]  addr=0x0225E488 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B898, sub_0225C07C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225E488:
    .arm
    push     {r4, r5, lr}             @ 0225E488 30402de9
    sub      sp, sp, #0xc             @ 0225E48C 0cd04de2
    bl       thunk_02079140           @ 0225E490 2a6bf8eb
    mov      r1, #0x20                @ 0225E494 2010a0e3
    str      r1, [sp]                 @ 0225E498 00108de5
    mov      r2, #0                   @ 0225E49C 0020a0e3
    mov      r4, r0                   @ 0225E4A0 0040a0e1
    str      r1, [sp, #4]             @ 0225E4A4 04108de5
    mov      r3, r2                   @ 0225E4A8 0230a0e1
    mov      r0, #1                   @ 0225E4AC 0100a0e3
    mov      r1, #3                   @ 0225E4B0 0310a0e3
    str      r2, [sp, #8]             @ 0225E4B4 08208de5
    bl       sub_0207D4F4             @ 0225E4B8 0d7cf8eb
    mov      r0, #0x62                @ 0225E4BC 6200a0e3
    bl       thunk_02088148           @ 0225E4C0 20a7f8eb
    mov      r0, #0x65                @ 0225E4C4 6500a0e3
    bl       thunk_02088148           @ 0225E4C8 1ea7f8eb
    mov      r0, #4                   @ 0225E4CC 0400a0e3
    bl       resource_ref_release     @ 0225E4D0 33aaf8eb
    ldr      r0, [r4, #0x78]          @ 0225E4D4 780094e5
    bl       sub_0225B898             @ 0225E4D8 eef4ffeb
    mov      r0, r4                   @ 0225E4DC 0400a0e1
    bl       sub_0225C07C             @ 0225E4E0 e5f6ffeb
    ldr      r0, [r4, #0x38]          @ 0225E4E4 380094e5
    bl       sub_02084DA4             @ 0225E4E8 2d9af8eb
    ldr      r0, [r4, #0x3c]          @ 0225E4EC 3c0094e5
    bl       sub_02084DA4             @ 0225E4F0 2b9af8eb
    ldr      r0, [r4, #0x2c]          @ 0225E4F4 2c0094e5
    bl       sub_02084DA4             @ 0225E4F8 299af8eb
    ldr      r0, [r4, #0x30]          @ 0225E4FC 300094e5
    bl       sub_02084DA4             @ 0225E500 279af8eb
    ldr      r0, [r4, #0x34]          @ 0225E504 340094e5
    bl       sub_02084DA4             @ 0225E508 259af8eb
    ldr      r0, [r4, #0x40]          @ 0225E50C 400094e5
    bl       sub_02084DA4             @ 0225E510 239af8eb
    ldr      r0, [r4, #0x44]          @ 0225E514 440094e5
    bl       sub_02084DA4             @ 0225E518 219af8eb
    ldr      r0, [r4, #0x48]          @ 0225E51C 480094e5
    bl       sub_02084DA4             @ 0225E520 1f9af8eb
    ldr      r0, [r4, #0x4c]          @ 0225E524 4c0094e5
    bl       sub_02084DA4             @ 0225E528 1d9af8eb
    ldr      r5, [r4, #0x74]          @ 0225E52C 745094e5
    cmp      r5, #0                   @ 0225E530 000055e3
    beq      loc_0225E53C             @ 0225E534 0000000a
    bl       alloc_count_dec          @ 0225E538 fc6ef8eb
loc_0225E53C:
    ldr      r0, [pc, #0x3c]          @ 0225E53C 3c009fe5
    mov      r1, r5                   @ 0225E540 0510a0e1
    ldr      r0, [r0]                 @ 0225E544 000090e5
    bl       heap_free                @ 0225E548 6b28f7eb
    ldr      r4, [r4, #0x78]          @ 0225E54C 784094e5
    cmp      r4, #0                   @ 0225E550 000054e3
    beq      loc_0225E55C             @ 0225E554 0000000a
    bl       alloc_count_dec          @ 0225E558 f46ef8eb
loc_0225E55C:
    ldr      r0, [pc, #0x1c]          @ 0225E55C 1c009fe5
    mov      r1, r4                   @ 0225E560 0410a0e1
    ldr      r0, [r0]                 @ 0225E564 000090e5
    bl       heap_free                @ 0225E568 6328f7eb
    ldr      r0, [pc, #0x10]          @ 0225E56C 10009fe5
    mov      r1, #0                   @ 0225E570 0010a0e3
    str      r1, [r0]                 @ 0225E574 001080e5
    add      sp, sp, #0xc             @ 0225E578 0cd08de2
    pop      {r4, r5, pc}             @ 0225E57C 3080bde8
    .word    0x02173614          @ 0225E580
    .word    0x02263EA4          @ 0225E584

@ ======================================================================
@ sub_0225E588  [arm]  addr=0x0225E588 size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225BBBC, sub_0225E680
@   - Called from 4 known site(s)
@ ======================================================================
sub_0225E588:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0225E588 f8432de9
    mov      sb, r0                   @ 0225E58C 0090a0e1
    ands     r8, r1, #1               @ 0225E590 018011e2
    mov      r4, #2                   @ 0225E594 0240a0e3
    bne      loc_0225E5E8             @ 0225E598 1200001a
    ldr      r0, [sb, #0x1c]          @ 0225E59C 1c0099e5
    tst      r0, #0x820               @ 0225E5A0 820e10e3
    bne      loc_0225E5E8             @ 0225E5A4 0f00001a
    ldr      r0, [sb, #0x50]          @ 0225E5A8 500099e5
    cmp      r0, #0                   @ 0225E5AC 000050e3
    subgt    r0, r0, #1               @ 0225E5B0 010040c2
    strgt    r0, [sb, #0x50]          @ 0225E5B4 500089c5
    ldr      r0, [sb, #0x50]          @ 0225E5B8 500099e5
    cmp      r0, #0                   @ 0225E5BC 000050e3
    bne      loc_0225E5E8             @ 0225E5C0 0800001a
    ldr      r0, [sb, #0x1c]          @ 0225E5C4 1c0099e5
    tst      r0, #0x10                @ 0225E5C8 100010e3
    bne      loc_0225E5E8             @ 0225E5CC 0500001a
    mov      r0, sb                   @ 0225E5D0 0900a0e1
    bl       sub_0225BBBC             @ 0225E5D4 78f5ffeb
    cmp      r0, #0                   @ 0225E5D8 000050e3
    ldrne    r0, [sb, #0x1c]          @ 0225E5DC 1c009915
    orrne    r0, r0, #0x10            @ 0225E5E0 10008013
    strne    r0, [sb, #0x1c]          @ 0225E5E4 1c008915
loc_0225E5E8:
    ldr      r0, [sb, #0x1c]          @ 0225E5E8 1c0099e5
    tst      r0, #0x800               @ 0225E5EC 020b10e3
    bne      loc_0225E764             @ 0225E5F0 5b00001a
    ldr      r5, [sb, #0x54]          @ 0225E5F4 545099e5
    ldr      r2, [pc, #0x1bc]         @ 0225E5F8 bc219fe5
    lsl      r1, r5, #1               @ 0225E5FC 8510a0e1
    smull    r0, r3, r2, r1           @ 0225E600 9201c3e0
    ldr      r0, [sb, #0x50]          @ 0225E604 500099e5
    add      r3, r3, r1, lsr #31      @ 0225E608 a13f83e0
    cmp      r0, r3                   @ 0225E60C 030050e1
    movge    r7, #0                   @ 0225E610 0070a0a3
    movge    r6, r7                   @ 0225E614 0760a0a1
    bge      loc_0225E638             @ 0225E618 060000aa
    smull    r1, r3, r2, r5           @ 0225E61C 9215c3e0
    add      r3, r3, r5, lsr #31      @ 0225E620 a53f83e0
    cmp      r0, r3                   @ 0225E624 030050e1
    movgt    r7, #1                   @ 0225E628 0170a0c3
    movgt    r6, #0xa                 @ 0225E62C 0a60a0c3
    movle    r7, #2                   @ 0225E630 0270a0d3
    movle    r6, #0x14                @ 0225E634 1460a0d3
loc_0225E638:
    ldr      r3, [pc, #0x180]         @ 0225E638 80319fe5
    lsr      r1, r0, #0x1f            @ 0225E63C a01fa0e1
    smull    r2, r5, r3, r0           @ 0225E640 9320c5e0
    add      r5, r0, r5               @ 0225E644 055080e0
    add      r5, r1, r5, asr #5       @ 0225E648 c55281e0
    cmp      r5, #0x64                @ 0225E64C 640055e3
    ldr      r0, [sb, #0x40]          @ 0225E650 400099e5
    mov      r1, #2                   @ 0225E654 0210a0e3
    blt      sub_0225E680             @ 0225E658 080000ba
    bl       sub_020850AC             @ 0225E65C 929af8eb
    ldr      r2, [pc, #0x15c]         @ 0225E660 5c219fe5
    lsr      r0, r5, #0x1f            @ 0225E664 a50fa0e1
    smull    r1, r3, r2, r5           @ 0225E668 9215c3e0
    add      r3, r0, r3, asr #5       @ 0225E66C c33280e0
    ldr      r0, [sb, #0x40]          @ 0225E670 400099e5
    add      r1, r3, r6               @ 0225E674 061083e0
    bl       sub_02084F00             @ 0225E678 209af8eb
    b        loc_0225E684             @ 0225E67C 000000ea

@ ======================================================================
@ sub_0225E680  [arm]  addr=0x0225E680 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225E6D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E680:
    .arm
    bl       sub_02085084             @ 0225E680 7f9af8eb
loc_0225E684:
    cmp      r5, #0xa                 @ 0225E684 0a0055e3
    ldr      r0, [sb, #0x44]          @ 0225E688 440099e5
    mov      r1, #2                   @ 0225E68C 0210a0e3
    blt      sub_0225E6D4             @ 0225E690 0f0000ba
    bl       sub_020850AC             @ 0225E694 849af8eb
    ldr      r2, [pc, #0x124]         @ 0225E698 24219fe5
    lsr      r0, r5, #0x1f            @ 0225E69C a50fa0e1
    smull    r1, r3, r2, r5           @ 0225E6A0 9215c3e0
    add      r3, r0, r3, asr #5       @ 0225E6A4 c33280e0
    mov      r2, #0x64                @ 0225E6A8 6420a0e3
    smull    r0, r1, r2, r3           @ 0225E6AC 9203c1e0
    sub      r3, r5, r0               @ 0225E6B0 003045e0
    ldr      r2, [pc, #0x10c]         @ 0225E6B4 0c219fe5
    lsr      r0, r3, #0x1f            @ 0225E6B8 a30fa0e1
    smull    r1, r3, r2, r3           @ 0225E6BC 9213c3e0
    add      r3, r0, r3, asr #2       @ 0225E6C0 433180e0
    ldr      r0, [sb, #0x44]          @ 0225E6C4 440099e5
    add      r1, r3, r6               @ 0225E6C8 061083e0
    bl       sub_02084F00             @ 0225E6CC 0b9af8eb
    b        loc_0225E6D8             @ 0225E6D0 000000ea

@ ======================================================================
@ sub_0225E6D4  [arm]  addr=0x0225E6D4 size=0x94  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225BBF0, sub_0225B9D8, sub_0225BEB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E6D4:
    .arm
    bl       sub_02085084             @ 0225E6D4 6a9af8eb
loc_0225E6D8:
    ldr      r2, [pc, #0xe8]          @ 0225E6D8 e8209fe5
    lsr      r0, r5, #0x1f            @ 0225E6DC a50fa0e1
    smull    r1, r3, r2, r5           @ 0225E6E0 9215c3e0
    add      r3, r0, r3, asr #2       @ 0225E6E4 433180e0
    mov      r2, #0xa                 @ 0225E6E8 0a20a0e3
    smull    r0, r1, r2, r3           @ 0225E6EC 9203c1e0
    sub      r3, r5, r0               @ 0225E6F0 003045e0
    ldr      r0, [sb, #0x48]          @ 0225E6F4 480099e5
    add      r1, r3, r6               @ 0225E6F8 061083e0
    bl       sub_02084F00             @ 0225E6FC ff99f8eb
    ldr      r0, [sb, #0x48]          @ 0225E700 480099e5
    mov      r1, #2                   @ 0225E704 0210a0e3
    bl       sub_020850AC             @ 0225E708 679af8eb
    cmp      r8, #0                   @ 0225E70C 000058e3
    mov      r0, sb                   @ 0225E710 0900a0e1
    bne      loc_0225E72C             @ 0225E714 0400001a
    bl       sub_0225BBF0             @ 0225E718 34f5ffeb
    mov      r0, sb                   @ 0225E71C 0900a0e1
    mov      r1, r7                   @ 0225E720 0710a0e1
    bl       sub_0225B9D8             @ 0225E724 abf4ffeb
    b        loc_0225E730             @ 0225E728 000000ea
loc_0225E72C:
    bl       sub_0225BEB0             @ 0225E72C dff5ffeb
loc_0225E730:
    ldr      r0, [sb, #0x4c]          @ 0225E730 4c0099e5
    mov      r1, r4                   @ 0225E734 0410a0e1
    bl       sub_020850AC             @ 0225E738 5b9af8eb
    ldr      r0, [sb, #0x30]          @ 0225E73C 300099e5
    sub      r1, r4, #3               @ 0225E740 031044e2
    cmp      r0, r1                   @ 0225E744 010050e1
    beq      loc_0225E7B0             @ 0225E748 1800000a
    mov      r1, r4                   @ 0225E74C 0410a0e1
    bl       sub_020850AC             @ 0225E750 559af8eb
    ldr      r0, [sb, #0x34]          @ 0225E754 340099e5
    mov      r1, r4                   @ 0225E758 0410a0e1
    bl       sub_020850AC             @ 0225E75C 529af8eb
    b        loc_0225E7B0             @ 0225E760 120000ea
loc_0225E764:
    mov      r5, #0                   @ 0225E764 0050a0e3

@ ======================================================================
@ sub_0225E768  [arm]  addr=0x0225E768 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225E768, sub_0225B8AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E768:
    .arm
    add      r0, sb, r5, lsl #2       @ 0225E768 050189e0
    ldr      r0, [r0, #0x40]          @ 0225E76C 400090e5
    mov      r1, r4                   @ 0225E770 0410a0e1
    bl       sub_02085084             @ 0225E774 429af8eb
    add      r5, r5, #1               @ 0225E778 015085e2
    cmp      r5, #3                   @ 0225E77C 030055e3
    blt      sub_0225E768             @ 0225E780 f8ffffba
    ldr      r0, [sb, #0x4c]          @ 0225E784 4c0099e5
    mov      r1, r4                   @ 0225E788 0410a0e1
    bl       sub_02085084             @ 0225E78C 3c9af8eb
    ldr      r0, [sb, #0x30]          @ 0225E790 300099e5
    mov      r1, r4                   @ 0225E794 0410a0e1
    bl       sub_02085084             @ 0225E798 399af8eb
    ldr      r0, [sb, #0x34]          @ 0225E79C 340099e5
    mov      r1, r4                   @ 0225E7A0 0410a0e1
    bl       sub_02085084             @ 0225E7A4 369af8eb
    ldr      r0, [sb, #0x78]          @ 0225E7A8 780099e5
    bl       sub_0225B8AC             @ 0225E7AC 3ef4ffeb
loc_0225E7B0:
    ldr      r0, [sb, #0x50]          @ 0225E7B0 500099e5
    str      r0, [sb, #0x58]          @ 0225E7B4 580089e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0225E7B8 f883bde8
    .word    0x55555556          @ 0225E7BC
    .word    0x88888889          @ 0225E7C0
    .word    0x51EB851F          @ 0225E7C4
    .word    0x66666667          @ 0225E7C8

@ ======================================================================
@ display_0225E7CC  [arm]  addr=0x0225E7CC size=0x24  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_02256558, sub_0225B168, display_0225E7F0
@   - Called from 0 known site(s)
@ ======================================================================
display_0225E7CC:
    .arm
    push     {r3, lr}                 @ 0225E7CC 08402de9
    bl       thunk_02256558           @ 0225E7D0 60dfffeb
    ldr      r0, [r0, #0x64]          @ 0225E7D4 640090e5
    bl       sub_0225B168             @ 0225E7D8 62f2ffeb
    ldr      r0, [pc, #8]             @ 0225E7DC 08009fe5
    ldr      r0, [r0]                 @ 0225E7E0 000090e5
    bl       display_0225E7F0         @ 0225E7E4 010000eb
    pop      {r3, pc}                 @ 0225E7E8 0880bde8
    .word    0x02263EA4          @ 0225E7EC

@ ======================================================================
@ display_0225E7F0  [arm]  addr=0x0225E7F0 size=0x7C  category=display
@   - Accesses hardware: Engine B display regs
@   - Calls: sub_0225E588
@   - Called from 1 known site(s)
@ ======================================================================
display_0225E7F0:
    .arm
    push     {r3, r4, lr}             @ 0225E7F0 18402de9
    sub      sp, sp, #0xc             @ 0225E7F4 0cd04de2
    ldr      r1, [r0, #0x1c]          @ 0225E7F8 1c1090e5
    mov      r4, #1                   @ 0225E7FC 0140a0e3
    orr      r2, r1, #0x800           @ 0225E800 022b81e3
    mov      r1, r4                   @ 0225E804 0410a0e1
    str      r2, [r0, #0x1c]          @ 0225E808 1c2080e5
    bl       sub_0225E588             @ 0225E80C 5dffffeb
    mov      ip, #0                   @ 0225E810 00c0a0e3
    str      ip, [sp]                 @ 0225E814 00c08de5
    str      ip, [sp, #4]             @ 0225E818 04c08de5
    mov      r0, r4                   @ 0225E81C 0400a0e1
    mov      r3, r4                   @ 0225E820 0430a0e1
    mov      r1, #3                   @ 0225E824 0310a0e3
    mov      r2, #0x62                @ 0225E828 6220a0e3
    str      ip, [sp, #8]             @ 0225E82C 08c08de5
    bl       sub_02087A48             @ 0225E830 84a4f8eb
    ldr      r1, [pc, #0x14]          @ 0225E834 14109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 0225E838 000091e5 | HW: Engine B display regs
    bic      r0, r0, #0x1f00          @ 0225E83C 1f0cc0e3
    orr      r0, r0, #0x1900          @ 0225E840 190c80e3
    str      r0, [r1]                 @ 0225E844 000081e5 | HW: Engine B display regs
    add      sp, sp, #0xc             @ 0225E848 0cd08de2
    pop      {r3, r4, pc}             @ 0225E84C 1880bde8
    .word    0x04001000          @ 0225E850 | HW: Engine B display regs
    .word    0xE59F0008          @ 0225E854
    .word    0xE59FC008          @ 0225E858
    .word    0xE5900000          @ 0225E85C
    .word    0xE12FFF1C          @ 0225E860
    .word    0x02263EA4          @ 0225E864
    .word    0x0225E86C          @ 0225E868 | func pointer -> display_0225E86C

@ ======================================================================
@ display_0225E86C  [arm]  addr=0x0225E86C size=0x94  category=display
@   - Accesses hardware: Engine B display regs
@   - Uses multiply instructions
@   - Calls: thunk_02256558, sub_0225E9B4, sub_0225E9E8, sub_0225E588, sub_0225C68C
@   - Called from 0 known site(s)
@ ======================================================================
display_0225E86C:
    .arm
    push     {r4, r5, lr}             @ 0225E86C 30402de9
    sub      sp, sp, #0xc             @ 0225E870 0cd04de2
    mov      r5, r0                   @ 0225E874 0050a0e1
    bl       thunk_02256558           @ 0225E878 36dfffeb
    ldr      r4, [r0, #0x64]          @ 0225E87C 644090e5
    mov      r0, #0x3c                @ 0225E880 3c00a0e3
    ldrsh    r1, [r4, #0x1e]          @ 0225E884 fe11d4e1
    smulbb   r0, r1, r0               @ 0225E888 810060e1
    bl       sub_0225E9B4             @ 0225E88C 480000eb
    ldr      r0, [r4, #0x2c]          @ 0225E890 2c0094e5
    bl       sub_0225E9E8             @ 0225E894 530000eb
    ldr      r1, [r5, #0x1c]          @ 0225E898 1c1095e5
    mov      r0, r5                   @ 0225E89C 0500a0e1
    bic      r1, r1, #0x800           @ 0225E8A0 021bc1e3
    str      r1, [r5, #0x1c]          @ 0225E8A4 1c1085e5
    mov      r4, #1                   @ 0225E8A8 0140a0e3
    mov      r1, r4                   @ 0225E8AC 0410a0e1
    bl       sub_0225E588             @ 0225E8B0 34ffffeb
    mov      r0, r5                   @ 0225E8B4 0500a0e1
    bl       sub_0225C68C             @ 0225E8B8 73f7ffeb
    mov      r0, #0                   @ 0225E8BC 0000a0e3
    str      r0, [sp]                 @ 0225E8C0 00008de5
    str      r0, [sp, #4]             @ 0225E8C4 04008de5
    str      r0, [sp, #8]             @ 0225E8C8 08008de5
    mov      r0, r4                   @ 0225E8CC 0400a0e1
    mov      r3, r4                   @ 0225E8D0 0430a0e1
    mov      r1, #3                   @ 0225E8D4 0310a0e3
    mov      r2, #0x65                @ 0225E8D8 6520a0e3
    bl       sub_02087A48             @ 0225E8DC 59a4f8eb
    ldr      r1, [pc, #0x14]          @ 0225E8E0 14109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 0225E8E4 000091e5 | HW: Engine B display regs
    bic      r0, r0, #0x1f00          @ 0225E8E8 1f0cc0e3
    orr      r0, r0, #0x1f00          @ 0225E8EC 1f0c80e3
    str      r0, [r1]                 @ 0225E8F0 000081e5 | HW: Engine B display regs
    add      sp, sp, #0xc             @ 0225E8F4 0cd08de2
    pop      {r4, r5, pc}             @ 0225E8F8 3080bde8
    .word    0x04001000          @ 0225E8FC | HW: Engine B display regs

