@ FILE 069_format_020C59A0.s  addr=0x020C59A0-0x020C96F6  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020C59A0  [arm]  addr=0x020C59A0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C59A0:
    .arm
    push     {r4, r5, r6, lr}         @ 020C59A0 70402de9
    bl       task_get_current         @ 020C59A4 e5cdfeeb
    mov      r4, r0                   @ 020C59A8 0040a0e1
    mov      r5, #0                   @ 020C59AC 0050a0e3

@ ======================================================================
@ sub_020C59B0  [arm]  addr=0x020C59B0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020C59B0, resource_ref_release, sub_020C6B4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C59B0:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C59B0 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020C59B4 050190e7
    bl       sub_020B8308             @ 020C59B8 52caffeb
    add      r0, r5, #1               @ 020C59BC 010085e2
    lsl      r0, r0, #0x10            @ 020C59C0 0008a0e1
    asr      r5, r0, #0x10            @ 020C59C4 4058a0e1
    cmp      r5, #9                   @ 020C59C8 090055e3
    blt      sub_020C59B0             @ 020C59CC f7ffffba
    mov      r0, #3                   @ 020C59D0 0300a0e3
    bl       resource_ref_release     @ 020C59D4 f20cffeb
    mov      r6, #0                   @ 020C59D8 0060a0e3
    mov      r0, r6                   @ 020C59DC 0600a0e1
    bl       resource_ref_release     @ 020C59E0 ef0cffeb
    mov      r5, #1                   @ 020C59E4 0150a0e3
    mov      r0, r5                   @ 020C59E8 0500a0e1
    bl       resource_ref_release     @ 020C59EC ec0cffeb
    mov      r0, r4                   @ 020C59F0 0400a0e1
    mov      r1, r5                   @ 020C59F4 0510a0e1
    bl       sub_020C6B4C             @ 020C59F8 530400eb

@ ======================================================================
@ sub_020C59FC  [arm]  addr=0x020C59FC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8E68, sub_020C59FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C59FC:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C59FC 8c0094e5
    add      r0, r0, r6, lsl #2       @ 020C5A00 060180e0
    ldr      r0, [r0, #0xf4]          @ 020C5A04 f40090e5
    bl       thunk_020B8E68           @ 020C5A08 16cdffeb
    add      r0, r6, #1               @ 020C5A0C 010086e2
    lsl      r0, r0, #0x10            @ 020C5A10 0008a0e1
    asr      r6, r0, #0x10            @ 020C5A14 4068a0e1
    cmp      r6, #9                   @ 020C5A18 090056e3
    blt      sub_020C59FC             @ 020C5A1C f6ffffba
    mov      r5, #0                   @ 020C5A20 0050a0e3

@ ======================================================================
@ sub_020C5A24  [arm]  addr=0x020C5A24 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8F48, sub_020C5A24, sub_020C7EFC, sub_020B3940
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5A24:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C5A24 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020C5A28 050180e0
    ldr      r0, [r0, #0x124]         @ 020C5A2C 240190e5
    bl       thunk_020B8F48           @ 020C5A30 44cdffeb
    add      r0, r5, #1               @ 020C5A34 010085e2
    lsl      r0, r0, #0x10            @ 020C5A38 0008a0e1
    asr      r5, r0, #0x10            @ 020C5A3C 4058a0e1
    cmp      r5, #6                   @ 020C5A40 060055e3
    blt      sub_020C5A24             @ 020C5A44 f6ffffba
    mov      r0, r4                   @ 020C5A48 0400a0e1
    mov      r1, #1                   @ 020C5A4C 0110a0e3
    bl       sub_020C7EFC             @ 020C5A50 290900eb
    bl       sub_020B3940             @ 020C5A54 b9b7ffeb
    pop      {r4, r5, r6, pc}         @ 020C5A58 7080bde8

@ ======================================================================
@ sub_020C5A5C  [arm]  addr=0x020C5A5C size=0x224  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020B8E2C, sub_020892D0, sub_0208927C, sub_020892A4, sprintf, sub_020B8F10, obj_destroy ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5A5C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020C5A5C f0432de9
    sub      sp, sp, #0x2c            @ 020C5A60 2cd04de2
    mov      r5, r0                   @ 020C5A64 0050a0e1
    mov      r4, r1                   @ 020C5A68 0140a0e1
    add      r0, r5, r4, lsl #2       @ 020C5A6C 040185e0
    ldr      r7, [r0, #0x74]          @ 020C5A70 747090e5
    ldr      r0, [r5, #0x8c]          @ 020C5A74 8c0095e5
    cmp      r7, #0                   @ 020C5A78 000057e3
    bne      loc_020C5B08             @ 020C5A7C 2100001a
    add      r0, r0, r4, lsl #2       @ 020C5A80 040180e0
    mov      r6, #2                   @ 020C5A84 0260a0e3
    ldr      r0, [r0, #0x28]          @ 020C5A88 280090e5
    mov      r1, r6                   @ 020C5A8C 0610a0e1
    bl       obj_flags_set            @ 020C5A90 7bfdfeeb
    ldr      r1, [r5, #0x8c]          @ 020C5A94 8c1095e5
    add      r0, r4, #3               @ 020C5A98 030084e2
    add      r0, r1, r0, lsl #2       @ 020C5A9C 000181e0
    ldr      r0, [r0, #0x28]          @ 020C5AA0 280090e5
    mov      r1, r6                   @ 020C5AA4 0610a0e1
    bl       obj_flags_set            @ 020C5AA8 75fdfeeb
    ldr      r1, [r5, #0x8c]          @ 020C5AAC 8c1095e5
    add      r0, r4, #6               @ 020C5AB0 060084e2
    add      r0, r1, r0, lsl #2       @ 020C5AB4 000181e0
    ldr      r0, [r0, #0x28]          @ 020C5AB8 280090e5
    mov      r1, r6                   @ 020C5ABC 0610a0e1
    bl       obj_flags_set            @ 020C5AC0 6ffdfeeb
    mov      r6, #0                   @ 020C5AC4 0060a0e3
    ldr      r0, [r5, #0x8c]          @ 020C5AC8 8c0095e5
    lsl      r4, r4, #1               @ 020C5ACC 8440a0e1
    add      r0, r0, r4, lsl #2       @ 020C5AD0 040180e0
    ldr      r0, [r0, #0xf4]          @ 020C5AD4 f40090e5
    mov      r1, r6                   @ 020C5AD8 0610a0e1
    mov      r2, r6                   @ 020C5ADC 0620a0e1
    bl       sub_020B8E2C             @ 020C5AE0 d1ccffeb
    ldr      r1, [r5, #0x8c]          @ 020C5AE4 8c1095e5
    add      r0, r4, #1               @ 020C5AE8 010084e2
    add      r0, r1, r0, lsl #2       @ 020C5AEC 000181e0
    ldr      r0, [r0, #0xf4]          @ 020C5AF0 f40090e5
    mov      r1, r6                   @ 020C5AF4 0610a0e1
    mov      r2, r6                   @ 020C5AF8 0620a0e1
    bl       sub_020B8E2C             @ 020C5AFC caccffeb
    add      sp, sp, #0x2c            @ 020C5B00 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020C5B04 f083bde8
loc_020C5B08:
    ldr      r0, [r0, r4, lsl #2]     @ 020C5B08 040190e7
    bl       sub_020892D0             @ 020C5B0C ef0dffeb
    ldr      r0, [r5, #0x8c]          @ 020C5B10 8c0095e5
    mov      sb, #0                   @ 020C5B14 0090a0e3
    ldr      r8, [r0, r4, lsl #2]     @ 020C5B18 048190e7
    mvn      r6, #0                   @ 020C5B1C 0060e0e3
    str      r6, [sp]                 @ 020C5B20 00608de5
    add      r1, r7, #0xe             @ 020C5B24 0e1087e2
    str      r1, [sp, #4]             @ 020C5B28 04108de5
    mov      r2, sb                   @ 020C5B2C 0920a0e1
    mov      r0, r8                   @ 020C5B30 0800a0e1
    mov      r3, sb                   @ 020C5B34 0930a0e1
    mov      r1, #4                   @ 020C5B38 0410a0e3
    bl       sub_0208927C             @ 020C5B3C ce0dffeb
    mov      r0, r8                   @ 020C5B40 0800a0e1
    bl       sub_020892A4             @ 020C5B44 d60dffeb
    add      r8, sp, #8               @ 020C5B48 08808de2
    ldrsb    r2, [r7, #0x3c]          @ 020C5B4C dc23d7e1
    ldr      r1, [pc, #0x124]         @ 020C5B50 24119fe5 | ptr 0x0215AAD4
    mov      r0, r8                   @ 020C5B54 0800a0e1
    bl       sprintf                  @ 020C5B58 1363fdeb
    ldr      r1, [r5, #0x8c]          @ 020C5B5C 8c1095e5
    add      r0, r4, #5               @ 020C5B60 050084e2
    mov      r3, sb                   @ 020C5B64 0930a0e1
    ldr      sb, [r1, r0, lsl #2]     @ 020C5B68 009191e7
    mov      r1, #2                   @ 020C5B6C 0210a0e3
    stm      sp, {r6, r8}             @ 020C5B70 40018de8
    mov      r0, sb                   @ 020C5B74 0900a0e1
    mov      r2, #8                   @ 020C5B78 0820a0e3
    bl       sub_0208927C             @ 020C5B7C be0dffeb
    mov      r0, sb                   @ 020C5B80 0900a0e1
    bl       sub_020892A4             @ 020C5B84 c60dffeb
    ldr      r0, [r5, #0x8c]          @ 020C5B88 8c0095e5
    lsl      r8, r4, #1               @ 020C5B8C 8480a0e1
    add      r0, r0, r8, lsl #2       @ 020C5B90 080180e0
    ldrsh    r1, [r7, #0x28]          @ 020C5B94 f812d7e1
    ldrsh    r2, [r7, #0x2a]          @ 020C5B98 fa22d7e1
    ldr      r0, [r0, #0x124]         @ 020C5B9C 240190e5
    bl       sub_020B8F10             @ 020C5BA0 daccffeb
    ldr      r0, [r5, #0x8c]          @ 020C5BA4 8c0095e5
    add      sb, r8, #1               @ 020C5BA8 019088e2
    add      r0, r0, sb, lsl #2       @ 020C5BAC 090180e0
    ldrsh    r1, [r7, #0x2c]          @ 020C5BB0 fc12d7e1
    ldrsh    r2, [r7, #0x2e]          @ 020C5BB4 fe22d7e1
    ldr      r0, [r0, #0x124]         @ 020C5BB8 240190e5
    bl       sub_020B8F10             @ 020C5BBC d3ccffeb
    ldr      r0, [r5, #0x8c]          @ 020C5BC0 8c0095e5
    ldrsh    r1, [r7, #0x28]          @ 020C5BC4 f812d7e1
    add      r0, r0, r8, lsl #2       @ 020C5BC8 080180e0
    ldrsh    r2, [r7, #0x2a]          @ 020C5BCC fa22d7e1
    ldr      r0, [r0, #0xf4]          @ 020C5BD0 f40090e5
    bl       sub_020B8E2C             @ 020C5BD4 94ccffeb
    ldr      r0, [r5, #0x8c]          @ 020C5BD8 8c0095e5
    ldrsh    r1, [r7, #0x2c]          @ 020C5BDC fc12d7e1
    add      r0, r0, sb, lsl #2       @ 020C5BE0 090180e0
    ldrsh    r2, [r7, #0x2e]          @ 020C5BE4 fe22d7e1
    ldr      r0, [r0, #0xf4]          @ 020C5BE8 f40090e5
    bl       sub_020B8E2C             @ 020C5BEC 8eccffeb
    ldr      r0, [r5, #0x8c]          @ 020C5BF0 8c0095e5
    add      r0, r0, r4, lsl #2       @ 020C5BF4 040180e0
    ldr      r0, [r0, #0x28]          @ 020C5BF8 280090e5
    bl       obj_destroy              @ 020C5BFC 68fcfeeb
    ldrsh    r0, [r7, #0xc]           @ 020C5C00 fc00d7e1
    bl       species_get_info         @ 020C5C04 f39affeb
    mov      r7, r0                   @ 020C5C08 0070a0e1
    ldr      r0, [r7, #4]             @ 020C5C0C 040097e5
    ldrsh    r8, [r0, #4]             @ 020C5C10 f480d0e1
    cmp      r8, r6                   @ 020C5C14 060058e1
    beq      loc_020C5C48             @ 020C5C18 0a00000a
    add      r0, r4, #7               @ 020C5C1C 070084e2
    bl       thunk_020CA370           @ 020C5C20 d21100eb
    ldr      r1, [r5, #0x20]          @ 020C5C24 201095e5
    mov      r2, r6                   @ 020C5C28 0620a0e1
    lsl      r1, r1, #0x10            @ 020C5C2C 0118a0e1
    mov      r3, r8                   @ 020C5C30 0830a0e1
    asr      r1, r1, #0x10            @ 020C5C34 4118a0e1
    bl       sub_020B806C             @ 020C5C38 0bc9ffeb
    ldr      r1, [r5, #0x8c]          @ 020C5C3C 8c1095e5
    add      r1, r1, r4, lsl #2       @ 020C5C40 041181e0
    str      r0, [r1, #0x28]          @ 020C5C44 280081e5
loc_020C5C48:
    ldr      r0, [r7]                 @ 020C5C48 000097e5
    add      r2, sp, #0x10            @ 020C5C4C 10208de2
    ldrsb    r1, [r0, #3]             @ 020C5C50 d310d0e1
    mov      r0, #0                   @ 020C5C54 0000a0e3
    bl       sub_020C6E30             @ 020C5C58 740400eb
    ldr      r1, [r5, #0x8c]          @ 020C5C5C 8c1095e5
    add      r0, r4, #3               @ 020C5C60 030084e2
    add      r0, r1, r0, lsl #2       @ 020C5C64 000181e0
    ldrsh    r1, [sp, #0x10]          @ 020C5C68 f011dde1
    ldr      r0, [r0, #0x28]          @ 020C5C6C 280090e5
    bl       sub_02084F00             @ 020C5C70 a2fcfeeb
    add      sp, sp, #0x2c            @ 020C5C74 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020C5C78 f083bde8
    .word    0x0215AAD4          @ 020C5C7C

@ ======================================================================
@ sub_020C5C80  [arm]  addr=0x020C5C80 size=0x13C  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_flags_set, sub_020B8E2C, sub_020CA380, sub_0208927C, sub_020892A4, sprintf
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5C80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C5C80 f84f2de9
    sub      sp, sp, #0x10            @ 020C5C84 10d04de2
    mov      r6, r0                   @ 020C5C88 0060a0e1
    mov      r5, r1                   @ 020C5C8C 0150a0e1
    add      r0, r6, r5, lsl #2       @ 020C5C90 050186e0
    ldr      sl, [r0, #0x74]          @ 020C5C94 74a090e5
    cmp      sl, #0                   @ 020C5C98 00005ae3
    bne      loc_020C5CDC             @ 020C5C9C 0e00001a
    ldr      r1, [r6, #0x8c]          @ 020C5CA0 8c1096e5
    add      r0, r5, #6               @ 020C5CA4 060085e2
    add      r0, r1, r0, lsl #2       @ 020C5CA8 000181e0
    ldr      r0, [r0, #0x28]          @ 020C5CAC 280090e5
    mov      r1, #2                   @ 020C5CB0 0210a0e3
    bl       obj_flags_set            @ 020C5CB4 f2fcfeeb
    ldr      r2, [r6, #0x8c]          @ 020C5CB8 8c2096e5
    add      r0, r5, #3               @ 020C5CBC 030085e2
    add      r0, r2, r0, lsl #2       @ 020C5CC0 000182e0
    mov      r1, #0                   @ 020C5CC4 0010a0e3
    ldr      r0, [r0, #0xf4]          @ 020C5CC8 f40090e5
    mov      r2, r1                   @ 020C5CCC 0120a0e1
    bl       sub_020B8E2C             @ 020C5CD0 55ccffeb
    add      sp, sp, #0x10            @ 020C5CD4 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5CD8 f88fbde8
loc_020C5CDC:
    mov      r0, #2                   @ 020C5CDC 0200a0e3
    bl       sub_020CA380             @ 020C5CE0 a61100eb
    mov      r0, #3                   @ 020C5CE4 0300a0e3
    bl       sub_020CA380             @ 020C5CE8 a41100eb
    mov      r4, r0                   @ 020C5CEC 0040a0e1
    mov      r0, #4                   @ 020C5CF0 0400a0e3
    bl       sub_020CA380             @ 020C5CF4 a11100eb
    mov      r7, #5                   @ 020C5CF8 0570a0e3
    mov      r0, r7                   @ 020C5CFC 0700a0e1
    bl       sub_020CA380             @ 020C5D00 9e1100eb
    mov      sb, r0                   @ 020C5D04 0090a0e1
    sub      r0, r5, #3               @ 020C5D08 030045e2
    mul      r4, r0, r4               @ 020C5D0C 900404e0
    mov      fp, #0                   @ 020C5D10 00b0a0e3
    ldr      r1, [r6, #0x8c]          @ 020C5D14 8c1096e5
    sub      r8, r7, #6               @ 020C5D18 068047e2
    ldr      r7, [r1, #0xc]           @ 020C5D1C 0c7091e5
    add      r0, sl, #0xe             @ 020C5D20 0e008ae2
    str      r8, [sp]                 @ 020C5D24 00808de5
    str      r0, [sp, #4]             @ 020C5D28 04008de5
    mov      r0, r7                   @ 020C5D2C 0700a0e1
    mov      r1, fp                   @ 020C5D30 0b10a0e1
    mov      r2, r4                   @ 020C5D34 0420a0e1
    mov      r3, fp                   @ 020C5D38 0b30a0e1
    bl       sub_0208927C             @ 020C5D3C 4e0dffeb
    mov      r0, r7                   @ 020C5D40 0700a0e1
    bl       sub_020892A4             @ 020C5D44 560dffeb
    add      r7, sp, #8               @ 020C5D48 08708de2
    ldrsb    r2, [sl, #0x3c]          @ 020C5D4C dc23dae1
    ldr      r1, [pc, #0x60]          @ 020C5D50 60109fe5 | ptr 0x0215AAD8
    mov      r0, r7                   @ 020C5D54 0700a0e1
    bl       sprintf                  @ 020C5D58 9362fdeb
    add      r0, sb, r4               @ 020C5D5C 040089e0
    add      r0, r0, #4               @ 020C5D60 040080e2
    lsl      r0, r0, #0x10            @ 020C5D64 0008a0e1
    asr      r2, r0, #0x10            @ 020C5D68 4028a0e1
    ldr      r0, [r6, #0x8c]          @ 020C5D6C 8c0096e5
    mov      r1, fp                   @ 020C5D70 0b10a0e1
    ldr      r4, [r0, #0x20]          @ 020C5D74 204090e5
    mov      r3, fp                   @ 020C5D78 0b30a0e1
    str      r8, [sp]                 @ 020C5D7C 00808de5
    mov      r0, r4                   @ 020C5D80 0400a0e1
    str      r7, [sp, #4]             @ 020C5D84 04708de5
    bl       sub_0208927C             @ 020C5D88 3b0dffeb
    mov      r0, r4                   @ 020C5D8C 0400a0e1
    bl       sub_020892A4             @ 020C5D90 430dffeb
    ldr      r1, [r6, #0x8c]          @ 020C5D94 8c1096e5
    add      r0, r5, #3               @ 020C5D98 030085e2
    add      r0, r1, r0, lsl #2       @ 020C5D9C 000181e0
    ldrsh    r1, [sl, #0x28]          @ 020C5DA0 f812dae1
    ldrsh    r2, [sl, #0x2a]          @ 020C5DA4 fa22dae1
    ldr      r0, [r0, #0xf4]          @ 020C5DA8 f40090e5
    bl       sub_020B8E2C             @ 020C5DAC 1eccffeb
    add      sp, sp, #0x10            @ 020C5DB0 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C5DB4 f88fbde8
    .word    0x0215AAD8          @ 020C5DB8

@ ======================================================================
@ sub_020C5DBC  [arm]  addr=0x020C5DBC size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: bits_get, sub_020B8598, sub_020B38B4, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C5DBC:
    .arm
    push     {r4, r5, r6, lr}         @ 020C5DBC 70402de9
    sub      sp, sp, #8               @ 020C5DC0 08d04de2
    mov      r6, r0                   @ 020C5DC4 0060a0e1
    bl       bits_get                 @ 020C5DC8 969effeb
    mov      r5, #0                   @ 020C5DCC 0050a0e3
    mov      r1, #8                   @ 020C5DD0 0810a0e3
    stm      sp, {r1, r5}             @ 020C5DD4 22008de8
    ldr      r2, [r6, #0x8c]          @ 020C5DD8 8c2096e5
    mov      r1, r0                   @ 020C5DDC 0010a0e1
    mov      r4, #0x28                @ 020C5DE0 2840a0e3
    ldr      r0, [r2, #0x10]          @ 020C5DE4 100092e5
    mov      r2, r4                   @ 020C5DE8 0420a0e1
    mov      r3, r5                   @ 020C5DEC 0530a0e1
    bl       sub_020B8598             @ 020C5DF0 e8c9ffeb
    bl       sub_020B38B4             @ 020C5DF4 aeb6ffeb
    ldr      r2, [r6, #0x8c]          @ 020C5DF8 8c2096e5
    sub      r1, r4, #0x29            @ 020C5DFC 291044e2
    ldr      r4, [r2, #0x10]          @ 020C5E00 104092e5
    mov      r3, r5                   @ 020C5E04 0530a0e1
    str      r1, [sp]                 @ 020C5E08 00108de5
    str      r0, [sp, #4]             @ 020C5E0C 04008de5
    mov      r0, r4                   @ 020C5E10 0400a0e1
    mov      r1, #0x78                @ 020C5E14 7810a0e3
    mov      r2, #0x10                @ 020C5E18 1020a0e3
    bl       sub_0208927C             @ 020C5E1C 160dffeb
    mov      r0, r4                   @ 020C5E20 0400a0e1
    bl       sub_020892A4             @ 020C5E24 1e0dffeb
    add      sp, sp, #8               @ 020C5E28 08d08de2
    pop      {r4, r5, r6, pc}         @ 020C5E2C 7080bde8

@ ======================================================================
@ sub_020C5E30  [arm]  addr=0x020C5E30 size=0x228  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA35C, sub_020C7E50, sub_020C6B4C, thunk_020CA370, sub_020C6D20, sub_020CA3B8, sub_020B802C, resource_ref_acquire ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C5E30:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C5E30 f8402de9
    sub      sp, sp, #8               @ 020C5E34 08d04de2
    mov      r7, r0                   @ 020C5E38 0070a0e1
    ldr      r0, [r7, #0x8c]          @ 020C5E3C 8c0097e5
    mov      r6, #0                   @ 020C5E40 0060a0e3
    str      r6, [r0, #0x1d4]         @ 020C5E44 d46180e5
    ldr      r0, [r7, #0x4c]          @ 020C5E48 4c0097e5
    ldr      r5, [r7, #0x8c]          @ 020C5E4C 8c5097e5
    ldrsh    r1, [r0]                 @ 020C5E50 f010d0e1
    ldr      r4, [pc, #0x1f8]         @ 020C5E54 f8419fe5
    mov      r3, #3                   @ 020C5E58 0330a0e3
    smull    r0, r2, r4, r1           @ 020C5E5C 9401c2e0
    add      r2, r2, r1, lsr #31      @ 020C5E60 a12f82e0
    smull    r0, r2, r3, r2           @ 020C5E64 9302c2e0
    smull    r2, r3, r4, r1           @ 020C5E68 9421c3e0
    sub      r2, r1, r0               @ 020C5E6C 002041e0
    add      r0, r5, #0x100           @ 020C5E70 010c85e2
    strh     r2, [r0, #0xe8]          @ 020C5E74 b82ec0e1
    ldr      r2, [r7, #0x8c]          @ 020C5E78 8c2097e5
    mov      r0, r6                   @ 020C5E7C 0600a0e1
    add      r3, r3, r1, lsr #31      @ 020C5E80 a13f83e0
    add      r1, r2, #0x100           @ 020C5E84 011c82e2
    strh     r3, [r1, #0xea]          @ 020C5E88 ba3ec1e1
    bl       sub_020CA35C             @ 020C5E8C 321100eb
    mov      r5, #1                   @ 020C5E90 0150a0e3
    mov      r1, r0                   @ 020C5E94 0010a0e1
    mov      r0, r7                   @ 020C5E98 0700a0e1
    mov      r2, r5                   @ 020C5E9C 0520a0e1
    bl       sub_020C7E50             @ 020C5EA0 ea0700eb
    mov      r0, r7                   @ 020C5EA4 0700a0e1
    mov      r1, r6                   @ 020C5EA8 0610a0e1
    bl       sub_020C6B4C             @ 020C5EAC 260300eb
    mov      r0, r6                   @ 020C5EB0 0600a0e1
    bl       thunk_020CA370           @ 020C5EB4 2d1100eb
    mov      r1, r0                   @ 020C5EB8 0010a0e1
    mov      r0, r7                   @ 020C5EBC 0700a0e1
    mov      r4, #7                   @ 020C5EC0 0740a0e3
    mov      r2, r4                   @ 020C5EC4 0420a0e1
    bl       sub_020C6D20             @ 020C5EC8 940300eb
    mov      r0, r6                   @ 020C5ECC 0600a0e1
    bl       sub_020CA3B8             @ 020C5ED0 381100eb
    sub      r4, r4, #8               @ 020C5ED4 084044e2
    str      r4, [sp]                 @ 020C5ED8 00408de5
    str      r4, [sp, #4]             @ 020C5EDC 04408de5
    ldr      r1, [r7, #0x20]          @ 020C5EE0 201097e5
    ldr      r2, [r7, #0x24]          @ 020C5EE4 242097e5
    lsl      r1, r1, #0x10            @ 020C5EE8 0118a0e1
    asr      r1, r1, #0x10            @ 020C5EEC 4118a0e1
    lsl      r2, r2, #0x10            @ 020C5EF0 0228a0e1
    asr      r2, r2, #0x10            @ 020C5EF4 4228a0e1
    ldr      r3, [r7, #0x28]          @ 020C5EF8 283097e5
    lsl      r3, r3, #0x10            @ 020C5EFC 0338a0e1
    asr      r3, r3, #0x10            @ 020C5F00 4338a0e1
    bl       sub_020B802C             @ 020C5F04 48c8ffeb
    mov      r0, r6                   @ 020C5F08 0600a0e1
    bl       resource_ref_acquire     @ 020C5F0C 860bffeb
    mov      r0, r6                   @ 020C5F10 0600a0e1
    bl       thunk_020CA3A8           @ 020C5F14 231100eb
    mov      r1, r0                   @ 020C5F18 0010a0e1
    ldr      r0, [r7, #0x28]          @ 020C5F1C 280097e5
    lsl      r0, r0, #0x10            @ 020C5F20 0008a0e1
    asr      r0, r0, #0x10            @ 020C5F24 4008a0e1
    str      r0, [sp]                 @ 020C5F28 00008de5
    ldr      r0, [r7, #0x8c]          @ 020C5F2C 8c0097e5
    ldr      r2, [r7, #0x20]          @ 020C5F30 202097e5
    ldr      r0, [r0]                 @ 020C5F34 000090e5
    lsl      r2, r2, #0x10            @ 020C5F38 0228a0e1
    asr      r2, r2, #0x10            @ 020C5F3C 4228a0e1
    ldr      r3, [r7, #0x24]          @ 020C5F40 243097e5
    sub      r3, r3, #1               @ 020C5F44 013043e2
    lsl      r3, r3, #0x10            @ 020C5F48 0338a0e1
    asr      r3, r3, #0x10            @ 020C5F4C 4338a0e1
    bl       sub_020B8320             @ 020C5F50 f2c8ffeb
    ldr      r0, [r7, #0x8c]          @ 020C5F54 8c0097e5
    ldr      r0, [r0]                 @ 020C5F58 000090e5
    bl       sub_020892D0             @ 020C5F5C db0cffeb
    mov      r0, r7                   @ 020C5F60 0700a0e1
    mov      r1, r5                   @ 020C5F64 0510a0e1
    bl       format_020C80DC          @ 020C5F68 5b0800eb
    mov      r0, r6                   @ 020C5F6C 0600a0e1
    bl       sub_020CA394             @ 020C5F70 071100eb
    mov      r1, r5                   @ 020C5F74 0510a0e1
    mov      r2, r0                   @ 020C5F78 0020a0e1
    mov      r0, r7                   @ 020C5F7C 0700a0e1
    bl       sub_020C8144             @ 020C5F80 6f0800eb
    ldr      r2, [r7, #0x8c]          @ 020C5F84 8c2097e5
    mov      r1, r6                   @ 020C5F88 0610a0e1
    ldr      r5, [r2]                 @ 020C5F8C 005092e5
    mov      r2, r6                   @ 020C5F90 0620a0e1
    str      r4, [sp]                 @ 020C5F94 00408de5
    mov      r3, r6                   @ 020C5F98 0630a0e1
    str      r0, [sp, #4]             @ 020C5F9C 04008de5
    mov      r0, r5                   @ 020C5FA0 0500a0e1
    bl       sub_0208927C             @ 020C5FA4 b40cffeb
    mov      r0, r5                   @ 020C5FA8 0500a0e1
    bl       sub_020892A4             @ 020C5FAC bc0cffeb
    mov      r0, r7                   @ 020C5FB0 0700a0e1
    bl       sub_020C64D8             @ 020C5FB4 470100eb
    ldr      r1, [r7, #0x8c]          @ 020C5FB8 8c1097e5
    ldr      r0, [r1, #0x1d4]         @ 020C5FBC d40191e5
    tst      r0, #1                   @ 020C5FC0 010010e3
    beq      loc_020C5FD4             @ 020C5FC4 0200000a
    ldr      r0, [r1, #0x30]          @ 020C5FC8 300091e5
    mov      r1, #2                   @ 020C5FCC 0210a0e3
    bl       sub_02084F00             @ 020C5FD0 cafbfeeb
loc_020C5FD4:
    ldr      r1, [r7, #0x8c]          @ 020C5FD4 8c1097e5
    ldr      r0, [r1, #0x1d4]         @ 020C5FD8 d40191e5
    tst      r0, #2                   @ 020C5FDC 020010e3
    beq      loc_020C5FF0             @ 020C5FE0 0200000a
    ldr      r0, [r1, #0x34]          @ 020C5FE4 340091e5
    mov      r1, #2                   @ 020C5FE8 0210a0e3
    bl       sub_02084F00             @ 020C5FEC c3fbfeeb
loc_020C5FF0:
    ldr      r1, [r7, #0x8c]          @ 020C5FF0 8c1097e5
    ldr      r0, [r1, #0x1d4]         @ 020C5FF4 d40191e5
    tst      r0, #4                   @ 020C5FF8 040010e3
    beq      loc_020C600C             @ 020C5FFC 0200000a
    ldr      r0, [r1, #0x3c]          @ 020C6000 3c0091e5
    mov      r1, #2                   @ 020C6004 0210a0e3
    bl       sub_02084F00             @ 020C6008 bcfbfeeb
loc_020C600C:
    ldr      r2, [r7, #0x8c]          @ 020C600C 8c2097e5
    mvn      r1, #0                   @ 020C6010 0010e0e3
    add      r0, r2, #0x100           @ 020C6014 010c82e2
    ldrsh    r3, [r0, #0xe8]          @ 020C6018 f83ed0e1
    cmp      r3, #0                   @ 020C601C 000053e3
    ldrsheq  r0, [r0, #0xea]          @ 020C6020 fa0ed001
    cmpeq    r0, #0                   @ 020C6024 00005003
    add      r0, r2, #0x100           @ 020C6028 010c82e2
    ldrsh    r2, [r0, #0xea]          @ 020C602C fa2ed0e1
    movne    r1, #0                   @ 020C6030 0010a013
    mov      r0, r7                   @ 020C6034 0700a0e1
    add      r2, r2, r2, lsl #1       @ 020C6038 822082e0
    add      r2, r3, r2               @ 020C603C 022083e0
    lsl      r2, r2, #0x10            @ 020C6040 0228a0e1
    asr      r2, r2, #0x10            @ 020C6044 4228a0e1
    bl       sub_020C63F4             @ 020C6048 e90000eb
    add      sp, sp, #8               @ 020C604C 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020C6050 f880bde8
    .word    0x55555556          @ 020C6054

@ ======================================================================
@ sub_020C6058  [arm]  addr=0x020C6058 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020C60B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C6058:
    .arm
    push     {r3, lr}                 @ 020C6058 08402de9
    bl       task_get_current         @ 020C605C 37ccfeeb
    bl       sub_020C60B4             @ 020C6060 130000eb
    pop      {r3, pc}                 @ 020C6064 0880bde8

@ ======================================================================
@ sub_020C6068  [arm]  addr=0x020C6068 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020B8308, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C6068:
    .arm
    push     {r3, r4, r5, lr}         @ 020C6068 38402de9
    bl       task_get_current         @ 020C606C 33ccfeeb
    mov      r5, r0                   @ 020C6070 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020C6074 8c0095e5
    ldr      r0, [r0]                 @ 020C6078 000090e5
    bl       sub_020B8308             @ 020C607C a1c8ffeb
    mov      r0, #0                   @ 020C6080 0000a0e3
    bl       resource_ref_release     @ 020C6084 460bffeb
    mov      r4, #1                   @ 020C6088 0140a0e3
    mov      r0, r5                   @ 020C608C 0500a0e1
    mov      r1, r4                   @ 020C6090 0410a0e1
    bl       sub_020C6B4C             @ 020C6094 ac0200eb
    mov      r0, r5                   @ 020C6098 0500a0e1
    mov      r1, r4                   @ 020C609C 0410a0e1
    bl       sub_020C7EFC             @ 020C60A0 950700eb
    mov      r0, r5                   @ 020C60A4 0500a0e1
    mov      r1, r4                   @ 020C60A8 0410a0e1
    bl       sub_020C812C             @ 020C60AC 1e0800eb
    pop      {r3, r4, r5, pc}         @ 020C60B0 3880bde8

@ ======================================================================
@ sub_020C60B4  [arm]  addr=0x020C60B4 size=0x1C0  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA3F4, sub_020B8B0C, sub_020C6274
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C60B4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C60B4 f0472de9
    mov      r7, r0                   @ 020C60B8 0070a0e1
    ldr      r1, [r7, #0x8c]          @ 020C60BC 8c1097e5
    mov      r8, #1                   @ 020C60C0 0180a0e3
    ldr      r0, [r1, #0x1d4]         @ 020C60C4 d40191e5
    mov      r4, #0                   @ 020C60C8 0040a0e3
    tst      r0, #0x10000000          @ 020C60CC 010210e3
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C60D0 f087bd18
    add      r0, r1, #0x100           @ 020C60D4 010c81e2
    ldrsh    r1, [r0, #0xea]          @ 020C60D8 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C60DC f82ed0e1
    add      r0, r1, r1, lsl #1       @ 020C60E0 810081e0
    add      r0, r2, r0               @ 020C60E4 000082e0
    lsl      r0, r0, #0x10            @ 020C60E8 0008a0e1
    asr      r6, r0, #0x10            @ 020C60EC 4068a0e1
    bl       thunk_0207A3C0           @ 020C60F0 b2d0feeb
    mov      r5, r0                   @ 020C60F4 0050a0e1
    bl       thunk_0207A3F0           @ 020C60F8 bcd0feeb
    mov      sb, r0                   @ 020C60FC 0090a0e1
    mov      r0, r4                   @ 020C6100 0400a0e1
    bl       thunk_020CA3F4           @ 020C6104 ba1000eb
    mov      sl, #7                   @ 020C6108 07a0a0e3
    mov      r1, r0                   @ 020C610C 0010a0e1
    mov      r0, r4                   @ 020C6110 0400a0e1
    mov      r2, sl                   @ 020C6114 0a20a0e1
    bl       sub_020B8B0C             @ 020C6118 7bcaffeb
    mov      r0, r4                   @ 020C611C 0400a0e1
    bl       thunk_020CA3F4           @ 020C6120 b31000eb
    mov      r1, r0                   @ 020C6124 0010a0e1
    mov      r2, sl                   @ 020C6128 0a20a0e1
    mov      r0, r8                   @ 020C612C 0800a0e1
    bl       sub_020B8B0C             @ 020C6130 75caffeb
    tst      sb, #0x10                @ 020C6134 100019e3
    beq      loc_020C616C             @ 020C6138 0b00000a
    ldr      r1, [r7, #0x8c]          @ 020C613C 8c1097e5
    add      r1, r1, #0x100           @ 020C6140 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C6144 f82ed1e1
    add      r2, r2, #1               @ 020C6148 012082e2
    strh     r2, [r1, #0xe8]          @ 020C614C b82ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C6150 8c1097e5
    add      r1, r1, #0x100           @ 020C6154 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C6158 f82ed1e1
    cmp      r2, #2                   @ 020C615C 020052e3
    movge    r2, #2                   @ 020C6160 0220a0a3
    strhge   r2, [r1, #0xe8]          @ 020C6164 b82ec1a1
    b        loc_020C619C             @ 020C6168 0b0000ea
loc_020C616C:
    tst      sb, #0x20                @ 020C616C 200019e3
    beq      loc_020C619C             @ 020C6170 0900000a
    ldr      r1, [r7, #0x8c]          @ 020C6174 8c1097e5
    add      r1, r1, #0x100           @ 020C6178 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C617C f82ed1e1
    sub      r2, r2, #1               @ 020C6180 012042e2
    strh     r2, [r1, #0xe8]          @ 020C6184 b82ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C6188 8c1097e5
    add      r1, r1, #0x100           @ 020C618C 011c81e2
    ldrsh    r2, [r1, #0xe8]          @ 020C6190 f82ed1e1
    cmp      r2, #0                   @ 020C6194 000052e3
    strhle   r4, [r1, #0xe8]          @ 020C6198 b84ec1d1
loc_020C619C:
    tst      sb, #0x40                @ 020C619C 400019e3
    beq      loc_020C61D4             @ 020C61A0 0b00000a
    ldr      r1, [r7, #0x8c]          @ 020C61A4 8c1097e5
    add      r1, r1, #0x100           @ 020C61A8 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C61AC fa2ed1e1
    sub      r2, r2, #1               @ 020C61B0 012042e2
    strh     r2, [r1, #0xea]          @ 020C61B4 ba2ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C61B8 8c1097e5
    add      r1, r1, #0x100           @ 020C61BC 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C61C0 fa2ed1e1
    cmp      r2, #0                   @ 020C61C4 000052e3
    movle    r2, #0                   @ 020C61C8 0020a0d3
    strhle   r2, [r1, #0xea]          @ 020C61CC ba2ec1d1
    b        loc_020C6204             @ 020C61D0 0b0000ea
loc_020C61D4:
    tst      sb, #0x80                @ 020C61D4 800019e3
    beq      loc_020C6204             @ 020C61D8 0900000a
    ldr      r1, [r7, #0x8c]          @ 020C61DC 8c1097e5
    add      r1, r1, #0x100           @ 020C61E0 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C61E4 fa2ed1e1
    add      r2, r2, #1               @ 020C61E8 012082e2
    strh     r2, [r1, #0xea]          @ 020C61EC ba2ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C61F0 8c1097e5
    add      r1, r1, #0x100           @ 020C61F4 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C61F8 fa2ed1e1
    cmp      r2, #1                   @ 020C61FC 010052e3
    strhge   r8, [r1, #0xea]          @ 020C6200 ba8ec1a1
loc_020C6204:
    cmp      r0, #0                   @ 020C6204 000050e3
    mov      r8, #0                   @ 020C6208 0080a0e3
    blt      sub_020C6274             @ 020C620C 180000ba
    cmp      r0, #5                   @ 020C6210 050050e3
    bgt      sub_020C6274             @ 020C6214 160000ca
    ldr      r1, [pc, #0x1d0]         @ 020C6218 d0119fe5
    mov      ip, #3                   @ 020C621C 03c0a0e3
    smull    r2, sb, r1, r0           @ 020C6220 9120c9e0
    add      sb, sb, r0, lsr #31      @ 020C6224 a09f89e0
    smull    sb, r2, ip, sb           @ 020C6228 9c99c2e0
    smull    ip, r2, r1, r0           @ 020C622C 91c0c2e0
    ldr      r3, [r7, #0x8c]          @ 020C6230 8c3097e5
    sub      sb, r0, sb               @ 020C6234 099040e0
    add      r1, r3, #0x100           @ 020C6238 011c83e2
    strh     sb, [r1, #0xe8]          @ 020C623C b89ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C6240 8c1097e5
    add      r2, r2, r0, lsr #31      @ 020C6244 a02f82e0
    add      r1, r1, #0x100           @ 020C6248 011c81e2
    strh     r2, [r1, #0xea]          @ 020C624C ba2ec1e1
    ldr      r1, [r7, #0x8c]          @ 020C6250 8c1097e5
    add      r1, r1, #0x100           @ 020C6254 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020C6258 fa2ed1e1
    ldrsh    r3, [r1, #0xe8]          @ 020C625C f83ed1e1
    add      r1, r2, r2, lsl #1       @ 020C6260 821082e0
    add      r1, r3, r1               @ 020C6264 011083e0
    lsl      r1, r1, #0x10            @ 020C6268 0118a0e1
    cmp      r6, r1, asr #16          @ 020C626C 410856e1
    moveq    r8, #1                   @ 020C6270 0180a003

@ ======================================================================
@ sub_020C6274  [arm]  addr=0x020C6274 size=0x180  category=unknown
@   - Contains a loop
@   - Calls: sub_020B8F60, sub_020C8314, sub_0208C1D4, sub_020C832C, sub_0208C0D0, sub_020C63F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6274:
    .arm
    tst      r5, #1                   @ 020C6274 010015e3
    mvn      sb, #0                   @ 020C6278 0090e0e3
    bne      loc_020C6288             @ 020C627C 0100001a
    cmp      r8, #1                   @ 020C6280 010058e3
    bne      loc_020C633C             @ 020C6284 2c00001a
loc_020C6288:
    ldr      r3, [r7, #0x8c]          @ 020C6288 8c3097e5
    add      r0, r3, #0x100           @ 020C628C 010c83e2
    ldrsh    r1, [r0, #0xea]          @ 020C6290 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C6294 f82ed0e1
    add      r0, r1, r1, lsl #1       @ 020C6298 810081e0
    add      r0, r2, r0               @ 020C629C 000082e0
    lsl      r0, r0, #0x10            @ 020C62A0 0008a0e1
    asrs     r0, r0, #0x10            @ 020C62A4 4008b0e1
    moveq    sb, #1                   @ 020C62A8 0190a003
    moveq    r4, sb                   @ 020C62AC 0940a001
    beq      loc_020C6350             @ 020C62B0 2600000a
    cmp      r0, #1                   @ 020C62B4 010050e3
    moveq    sb, #0x17                @ 020C62B8 1790a003
    moveq    r4, #1                   @ 020C62BC 0140a003
    beq      loc_020C6350             @ 020C62C0 2200000a
    cmp      r0, #2                   @ 020C62C4 020050e3
    bne      loc_020C62EC             @ 020C62C8 0700001a
    ldr      r0, [r3, #0x1d4]         @ 020C62CC d40193e5
    tst      r0, #1                   @ 020C62D0 010010e3
    moveq    sb, #0x27                @ 020C62D4 2790a003
    moveq    r4, #1                   @ 020C62D8 0140a003
    beq      loc_020C6350             @ 020C62DC 1b00000a
loc_020C62E0:
    mov      r0, #3                   @ 020C62E0 0300a0e3
    bl       sub_020B8F60             @ 020C62E4 1dcbffeb
    b        loc_020C6350             @ 020C62E8 180000ea
loc_020C62EC:
    cmp      r0, #3                   @ 020C62EC 030050e3
    bne      loc_020C630C             @ 020C62F0 0500001a
    ldr      r0, [r3, #0x1d4]         @ 020C62F4 d40193e5
    tst      r0, #2                   @ 020C62F8 020010e3
    moveq    sb, #0x2b                @ 020C62FC 2b90a003
    moveq    r4, #1                   @ 020C6300 0140a003
    beq      loc_020C6350             @ 020C6304 1100000a
    b        loc_020C62E0             @ 020C6308 f4ffffea
loc_020C630C:
    cmp      r0, #4                   @ 020C630C 040050e3
    moveq    sb, #0x2d                @ 020C6310 2d90a003
    moveq    r4, #1                   @ 020C6314 0140a003
    beq      loc_020C6350             @ 020C6318 0c00000a
    cmp      r0, #5                   @ 020C631C 050050e3
    bne      loc_020C6350             @ 020C6320 0a00001a
    ldr      r0, [r3, #0x1d4]         @ 020C6324 d40193e5
    tst      r0, #4                   @ 020C6328 040010e3
    moveq    sb, #0x37                @ 020C632C 3790a003
    moveq    r4, #1                   @ 020C6330 0140a003
    beq      loc_020C6350             @ 020C6334 0500000a
    b        loc_020C62E0             @ 020C6338 e8ffffea
loc_020C633C:
    tst      r5, #2                   @ 020C633C 020015e3
    bne      loc_020C634C             @ 020C6340 0100001a
    cmp      r0, #6                   @ 020C6344 060050e3
    bne      loc_020C6350             @ 020C6348 0000001a
loc_020C634C:
    mov      r4, #2                   @ 020C634C 0240a0e3
loc_020C6350:
    cmp      r4, #0                   @ 020C6350 000054e3
    beq      loc_020C63B0             @ 020C6354 1500000a
    cmp      r4, #1                   @ 020C6358 010054e3
    bne      loc_020C6380             @ 020C635C 0700001a
    cmn      sb, #1                   @ 020C6360 010079e3
    beq      loc_020C63B0             @ 020C6364 1100000a
    bl       sub_020C8314             @ 020C6368 e90700eb
    ldr      r1, [r7, #0x8c]          @ 020C636C 8c1097e5
    mov      r0, #1                   @ 020C6370 0100a0e3
    str      sb, [r1, #0x1d8]         @ 020C6374 d89181e5
    bl       sub_0208C1D4             @ 020C6378 9517ffeb
    b        loc_020C63B0             @ 020C637C 0b0000ea
loc_020C6380:
    bl       sub_020C832C             @ 020C6380 e90700eb
    ldr      r0, [r7, #0x8c]          @ 020C6384 8c0097e5
    mvn      r1, #0                   @ 020C6388 0010e0e3
    str      r1, [r0, #0x1d8]         @ 020C638C d81180e5
    mov      r0, #2                   @ 020C6390 0200a0e3
    bl       sub_0208C1D4             @ 020C6394 8e17ffeb
    ldr      r0, [r7, #0x40]          @ 020C6398 400097e5
    ldrh     r0, [r0]                 @ 020C639C b000d0e1
    tst      r0, #8                   @ 020C63A0 080010e3
    bne      loc_020C63B0             @ 020C63A4 0100001a
    mov      r0, #4                   @ 020C63A8 0400a0e3
    bl       sub_0208C0D0             @ 020C63AC 4717ffeb
loc_020C63B0:
    ldr      r0, [r7, #0x8c]          @ 020C63B0 8c0097e5
    add      r0, r0, #0x100           @ 020C63B4 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020C63B8 fa1ed0e1
    ldrsh    r2, [r0, #0xe8]          @ 020C63BC f82ed0e1
    add      r0, r1, r1, lsl #1       @ 020C63C0 810081e0
    add      r0, r2, r0               @ 020C63C4 000082e0
    lsl      r0, r0, #0x10            @ 020C63C8 0008a0e1
    cmp      r6, r0, asr #16          @ 020C63CC 400856e1
    asr      r2, r0, #0x10            @ 020C63D0 4028a0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C63D4 f087bd08
    mov      r0, r7                   @ 020C63D8 0700a0e1
    mov      r1, r6                   @ 020C63DC 0610a0e1
    bl       sub_020C63F4             @ 020C63E0 030000eb
    mov      r0, #0                   @ 020C63E4 0000a0e3
    bl       sub_0208C1D4             @ 020C63E8 7917ffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C63EC f087bde8
    .word    0x55555556          @ 020C63F0

@ ======================================================================
@ sub_020C63F4  [arm]  addr=0x020C63F4 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084F00
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C63F4:
    .arm
    push     {r3, r4, r5, lr}         @ 020C63F4 38402de9
    mov      r4, r2                   @ 020C63F8 0240a0e1
    mov      r5, r0                   @ 020C63FC 0050a0e1
    cmp      r1, r4                   @ 020C6400 040051e1
    popeq    {r3, r4, r5, pc}         @ 020C6404 3880bd08
    cmn      r1, #1                   @ 020C6408 010071e3
    beq      loc_020C6470             @ 020C640C 1700000a
    cmp      r1, #2                   @ 020C6410 020051e3
    mov      r2, #0                   @ 020C6414 0020a0e3
    bne      loc_020C642C             @ 020C6418 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C641C 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C6420 d40190e5
    tst      r0, #1                   @ 020C6424 010010e3
    b        loc_020C6458             @ 020C6428 0a0000ea
loc_020C642C:
    cmp      r1, #3                   @ 020C642C 030051e3
    bne      loc_020C6444             @ 020C6430 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C6434 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C6438 d40190e5
    tst      r0, #2                   @ 020C643C 020010e3
    b        loc_020C6458             @ 020C6440 040000ea
loc_020C6444:
    cmp      r1, #5                   @ 020C6444 050051e3
    bne      loc_020C645C             @ 020C6448 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C644C 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C6450 d40190e5
    tst      r0, #4                   @ 020C6454 040010e3
loc_020C6458:
    movne    r2, #2                   @ 020C6458 0220a013
loc_020C645C:
    ldr      r0, [r5, #0x8c]          @ 020C645C 8c0095e5
    add      r0, r0, r1, lsl #2       @ 020C6460 010180e0
    ldr      r0, [r0, #0x28]          @ 020C6464 280090e5
    mov      r1, r2                   @ 020C6468 0210a0e1
    bl       sub_02084F00             @ 020C646C a3fafeeb
loc_020C6470:
    cmn      r4, #1                   @ 020C6470 010074e3
    popeq    {r3, r4, r5, pc}         @ 020C6474 3880bd08
    cmp      r4, #2                   @ 020C6478 020054e3
    mov      r1, #1                   @ 020C647C 0110a0e3
    bne      loc_020C6494             @ 020C6480 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C6484 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C6488 d40190e5
    tst      r0, #1                   @ 020C648C 010010e3
    b        loc_020C64C0             @ 020C6490 0a0000ea
loc_020C6494:
    cmp      r4, #3                   @ 020C6494 030054e3
    bne      loc_020C64AC             @ 020C6498 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C649C 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C64A0 d40190e5
    tst      r0, #2                   @ 020C64A4 020010e3
    b        loc_020C64C0             @ 020C64A8 040000ea
loc_020C64AC:
    cmp      r4, #5                   @ 020C64AC 050054e3
    bne      loc_020C64C4             @ 020C64B0 0300001a
    ldr      r0, [r5, #0x8c]          @ 020C64B4 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020C64B8 d40190e5
    tst      r0, #4                   @ 020C64BC 040010e3
loc_020C64C0:
    movne    r1, #3                   @ 020C64C0 0310a013
loc_020C64C4:
    ldr      r0, [r5, #0x8c]          @ 020C64C4 8c0095e5
    add      r0, r0, r4, lsl #2       @ 020C64C8 040180e0
    ldr      r0, [r0, #0x28]          @ 020C64CC 280090e5
    bl       sub_02084F00             @ 020C64D0 8afafeeb
    pop      {r3, r4, r5, pc}         @ 020C64D4 3880bde8

@ ======================================================================
@ sub_020C64D8  [arm]  addr=0x020C64D8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: event_flag_test, sub_020AE81C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C64D8:
    .arm
    push     {r4, lr}                 @ 020C64D8 10402de9
    mov      r4, r0                   @ 020C64DC 0040a0e1
    ldr      r0, [pc, #0x30]          @ 020C64E0 30009fe5
    bl       event_flag_test          @ 020C64E4 fc9affeb
    cmp      r0, #0                   @ 020C64E8 000050e3
    ldreq    r1, [r4, #0x8c]          @ 020C64EC 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020C64F0 d4019105
    orreq    r0, r0, #1               @ 020C64F4 01008003
    streq    r0, [r1, #0x1d4]         @ 020C64F8 d4018105
    bl       sub_020AE81C             @ 020C64FC c6a0ffeb
    cmp      r0, #0                   @ 020C6500 000050e3
    ldreq    r1, [r4, #0x8c]          @ 020C6504 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020C6508 d4019105
    orreq    r0, r0, #2               @ 020C650C 02008003
    streq    r0, [r1, #0x1d4]         @ 020C6510 d4018105
    pop      {r4, pc}                 @ 020C6514 1080bde8
    .word    0x000004C8          @ 020C6518

@ ======================================================================
@ sub_020C651C  [arm]  addr=0x020C651C size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02098EC0
@   - Called from 6 known site(s)
@ ======================================================================
sub_020C651C:
    .arm
    push     {r3, r4, lr}             @ 020C651C 18402de9
    sub      sp, sp, #0x4c            @ 020C6520 4cd04de2
    ldr      r4, [r0, #0x20]          @ 020C6524 204090e5
    mov      lr, #0                   @ 020C6528 00e0a0e3
    sub      ip, lr, #1               @ 020C652C 01c04ee2
    str      ip, [sp, #8]             @ 020C6530 08c08de5
    str      r4, [sp]                 @ 020C6534 00408de5
    str      lr, [sp, #4]             @ 020C6538 04e08de5
    ldr      lr, [r0, #0x28]          @ 020C653C 28e090e5
    ldrsh    ip, [sp, #0x5c]          @ 020C6540 fcc5dde1
    add      lr, lr, #9               @ 020C6544 09e08ee2
    and      lr, lr, #0xff            @ 020C6548 ffe00ee2
    strb     lr, [sp, #0xc]           @ 020C654C 0ce0cde5
    strb     lr, [sp, #0xd]           @ 020C6550 0de0cde5
    strb     lr, [sp, #0xe]           @ 020C6554 0ee0cde5
    str      ip, [sp, #0x14]          @ 020C6558 14c08de5
    ldr      ip, [r0, #0x8c]          @ 020C655C 8cc090e5
    mov      r0, #0x40                @ 020C6560 4000a0e3
    add      ip, ip, #0x1d0           @ 020C6564 1dce8ce2
    str      r0, [sp, #0x28]          @ 020C6568 28008de5
    cmp      r1, #3                   @ 020C656C 030051e3
    moveq    r0, #0x80                @ 020C6570 8000a003
    str      ip, [sp, #0x24]          @ 020C6574 24c08de5
    streq    r0, [sp, #0x28]          @ 020C6578 28008d05
    beq      loc_020C659C             @ 020C657C 0600000a
    cmp      r1, #4                   @ 020C6580 040051e3
    moveq    r0, #0x100               @ 020C6584 010ca003
    streq    r0, [sp, #0x28]          @ 020C6588 28008d05
    beq      loc_020C659C             @ 020C658C 0200000a
    cmp      r1, #5                   @ 020C6590 050051e3
    moveq    r0, #0x200               @ 020C6594 020ca003
    streq    r0, [sp, #0x28]          @ 020C6598 28008d05
loc_020C659C:
    ldr      ip, [sp, #0x28]          @ 020C659C 28c09de5
    ldr      r0, [sp, #0x58]          @ 020C65A0 58009de5
    orr      r0, ip, r0               @ 020C65A4 00008ce1
    str      r0, [sp, #0x28]          @ 020C65A8 28008de5
    tst      r0, #0x10000             @ 020C65AC 010810e3
    subne    r0, r1, #1               @ 020C65B0 01004112
    strne    r0, [sp, #0x18]          @ 020C65B4 18008d15
    mov      r1, r2                   @ 020C65B8 0210a0e1
    add      r0, sp, #0               @ 020C65BC 00008de2
    mov      r2, r3                   @ 020C65C0 0320a0e1
    bl       sub_02098EC0             @ 020C65C4 3d4affeb
    add      sp, sp, #0x4c            @ 020C65C8 4cd08de2
    pop      {r3, r4, pc}             @ 020C65CC 1880bde8

@ ======================================================================
@ sub_020C65D0  [arm]  addr=0x020C65D0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02098EC0
@   - Called from 9 known site(s)
@ ======================================================================
sub_020C65D0:
    .arm
    push     {r4, r5, lr}             @ 020C65D0 30402de9
    sub      sp, sp, #0x4c            @ 020C65D4 4cd04de2
    ldr      ip, [r0, #0x20]          @ 020C65D8 20c090e5
    mov      r5, #0                   @ 020C65DC 0050a0e3
    sub      r4, r5, #1               @ 020C65E0 014045e2
    str      ip, [sp]                 @ 020C65E4 00c08de5
    str      r5, [sp, #4]             @ 020C65E8 04508de5
    str      r4, [sp, #8]             @ 020C65EC 08408de5
    ldr      lr, [r0, #0x28]          @ 020C65F0 28e090e5
    ldrsh    ip, [sp, #0x58]          @ 020C65F4 f8c5dde1
    add      r5, lr, #9               @ 020C65F8 09508ee2
    add      r4, lr, #0xa             @ 020C65FC 0a408ee2
    add      lr, lr, #0xb             @ 020C6600 0be08ee2
    cmp      r1, #1                   @ 020C6604 010051e3
    strb     r5, [sp, #0xc]           @ 020C6608 0c50cde5
    mov      r1, r2                   @ 020C660C 0210a0e1
    strb     r4, [sp, #0xd]           @ 020C6610 0d40cde5
    strb     lr, [sp, #0xe]           @ 020C6614 0ee0cde5
    str      ip, [sp, #0x14]          @ 020C6618 14c08de5
    ldr      ip, [r0, #0x8c]          @ 020C661C 8cc090e5
    mov      r0, #1                   @ 020C6620 0100a0e3
    str      r0, [sp, #0x28]          @ 020C6624 28008de5
    movle    r0, #0x10                @ 020C6628 1000a0d3
    add      ip, ip, #0x1d0           @ 020C662C 1dce8ce2
    strle    r0, [sp, #0x28]          @ 020C6630 28008dd5
    str      ip, [sp, #0x24]          @ 020C6634 24c08de5
    ldr      ip, [sp, #0x28]          @ 020C6638 28c09de5
    add      r0, sp, #0               @ 020C663C 00008de2
    orr      lr, ip, #0x10000         @ 020C6640 01e88ce3
    mov      ip, #1                   @ 020C6644 01c0a0e3
    mov      r2, r3                   @ 020C6648 0320a0e1
    str      lr, [sp, #0x28]          @ 020C664C 28e08de5
    str      ip, [sp, #0x18]          @ 020C6650 18c08de5
    bl       sub_02098EC0             @ 020C6654 194affeb
    add      sp, sp, #0x4c            @ 020C6658 4cd08de2
    pop      {r4, r5, pc}             @ 020C665C 3080bde8

@ ======================================================================
@ sub_020C6660  [arm]  addr=0x020C6660 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, obj_flags_clear
@   - Called from 19 known site(s)
@ ======================================================================
sub_020C6660:
    .arm
    push     {r3, lr}                 @ 020C6660 08402de9
    cmn      r1, #1                   @ 020C6664 010071e3
    popeq    {r3, pc}                 @ 020C6668 0880bd08
    cmp      r0, #0                   @ 020C666C 000050e3
    mov      r0, r1                   @ 020C6670 0100a0e1
    mov      r1, #2                   @ 020C6674 0210a0e3
    bne      loc_020C6684             @ 020C6678 0100001a
    bl       obj_flags_set            @ 020C667C 80fafeeb
    pop      {r3, pc}                 @ 020C6680 0880bde8
loc_020C6684:
    bl       obj_flags_clear          @ 020C6684 88fafeeb
    pop      {r3, pc}                 @ 020C6688 0880bde8

@ ======================================================================
@ sub_020C668C  [arm]  addr=0x020C668C size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02080EF0, sub_02080F04, sub_02092E88, sub_02092ECC, sub_02092EF8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C668C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020C668C f8432de9
    sub      sp, sp, #0x48            @ 020C6690 48d04de2
    mov      r5, r0                   @ 020C6694 0050a0e1
    ldr      r6, [r5, #0x20]          @ 020C6698 206095e5
    mov      r4, r1                   @ 020C669C 0140a0e1
    mov      sb, r2                   @ 020C66A0 0290a0e1
    mov      r8, r3                   @ 020C66A4 0380a0e1
    cmp      r6, #0                   @ 020C66A8 000056e3
    ldr      r0, [r5, #0x24]          @ 020C66AC 240095e5
    bne      loc_020C66BC             @ 020C66B0 0100001a
    bl       sub_02080EF0             @ 020C66B4 0deafeeb
    b        loc_020C66CC             @ 020C66B8 030000ea
loc_020C66BC:
    cmp      r6, #1                   @ 020C66BC 010056e3
    movne    r7, #0                   @ 020C66C0 0070a013
    bne      loc_020C66D0             @ 020C66C4 0100001a
    bl       sub_02080F04             @ 020C66C8 0deafeeb
loc_020C66CC:
    mov      r7, r0                   @ 020C66CC 0070a0e1
loc_020C66D0:
    mov      r6, #0x200               @ 020C66D0 026ca0e3
    mov      r0, r6                   @ 020C66D4 0600a0e1
    bl       sub_02092E88             @ 020C66D8 ea31ffeb
    mov      r1, #0                   @ 020C66DC 0010a0e3
    str      r1, [sp]                 @ 020C66E0 00108de5
    str      r1, [sp, #4]             @ 020C66E4 04108de5
    str      r1, [sp, #8]             @ 020C66E8 08108de5
    ldr      r2, [r5, #0x20]          @ 020C66EC 202095e5
    orr      r0, sb, #0x1000          @ 020C66F0 010a89e3
    str      r2, [sp, #0x10]          @ 020C66F4 10208de5
    ldr      r2, [r5, #0x24]          @ 020C66F8 242095e5
    ldrsh    sb, [sp, #0x70]          @ 020C66FC f097dde1
    sub      ip, r2, #1               @ 020C6700 01c042e2
    rsb      r2, r6, #0x7a            @ 020C6704 7a2066e2
    lsl      r3, r0, #0x10            @ 020C6708 0038a0e1
    str      ip, [sp, #0x14]          @ 020C670C 14c08de5
    strh     r6, [sp, #0x18]          @ 020C6710 b861cde1
    ldr      r0, [r5, #0x28]          @ 020C6714 280095e5
    ldrsh    ip, [sp, #0x68]          @ 020C6718 f8c6dde1
    add      r0, r0, #2               @ 020C671C 020080e2
    strh     r0, [sp, #0x1a]          @ 020C6720 ba01cde1
    ldr      r0, [r5, #0x2c]          @ 020C6724 2c0095e5
    mov      lr, #1                   @ 020C6728 01e0a0e3
    add      r6, r7, r2               @ 020C672C 026087e0
    lsr      r2, r3, #0x10            @ 020C6730 2328a0e1
    mov      r3, #0x40                @ 020C6734 4030a0e3
    strh     r0, [sp, #0x1c]          @ 020C6738 bc01cde1
    strh     r3, [sp, #0x1e]          @ 020C673C be31cde1
    strh     lr, [sp, #0x20]          @ 020C6740 b0e2cde1
    strh     ip, [sp, #0x22]          @ 020C6744 b2c2cde1
    strh     lr, [sp, #0x24]          @ 020C6748 b4e2cde1
    strh     r4, [sp, #0x26]          @ 020C674C b642cde1
    strh     r1, [sp, #0x28]          @ 020C6750 b812cde1
    strh     r1, [sp, #0x2a]          @ 020C6754 ba12cde1
    strh     r8, [sp, #0x2c]          @ 020C6758 bc82cde1
    strh     r6, [sp, #0x34]          @ 020C675C b463cde1
    str      r2, [sp, #0x30]          @ 020C6760 30208de5
    cmp      sb, #1                   @ 020C6764 010059e3
    bne      loc_020C6784             @ 020C6768 0500001a
    orr      r2, r2, #0x8000          @ 020C676C 022982e3
    mov      r1, #0xe                 @ 020C6770 0e10a0e3
    mov      r0, #2                   @ 020C6774 0200a0e3
    str      r2, [sp, #0x30]          @ 020C6778 30208de5
    strh     r1, [sp, #0x36]          @ 020C677C b613cde1
    strh     r0, [sp, #0x38]          @ 020C6780 b803cde1
loc_020C6784:
    ldr      r1, [sp, #0x6c]          @ 020C6784 6c109de5
    add      r0, sp, #0               @ 020C6788 00008de2
    str      r1, [sp, #0x3c]          @ 020C678C 3c108de5
    bl       sub_02092ECC             @ 020C6790 cd31ffeb
    bl       sub_02092EF8             @ 020C6794 d731ffeb
    ldr      r0, [r5, #0x8c]          @ 020C6798 8c0095e5
    mov      r1, #0                   @ 020C679C 0010a0e3
    add      r0, r0, #0x200           @ 020C67A0 020c80e2
    strh     r1, [r0, #0x12]          @ 020C67A4 b211c0e1
    add      sp, sp, #0x48            @ 020C67A8 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020C67AC f883bde8

@ ======================================================================
@ sub_020C67B0  [arm]  addr=0x020C67B0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C668C
@   - Called from 5 known site(s)
@ ======================================================================
sub_020C67B0:
    .arm
    push     {r3, r4, lr}             @ 020C67B0 18402de9
    sub      sp, sp, #0xc             @ 020C67B4 0cd04de2
    ldrsh    r4, [sp, #0x18]          @ 020C67B8 f841dde1
    ldr      lr, [sp, #0x1c]          @ 020C67BC 1ce09de5
    mov      ip, #0                   @ 020C67C0 00c0a0e3
    stm      sp, {r4, lr}             @ 020C67C4 10408de8
    str      ip, [sp, #8]             @ 020C67C8 08c08de5
    bl       sub_020C668C             @ 020C67CC aeffffeb
    add      sp, sp, #0xc             @ 020C67D0 0cd08de2
    pop      {r3, r4, pc}             @ 020C67D4 1880bde8

@ ======================================================================
@ sub_020C67D8  [arm]  addr=0x020C67D8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C668C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C67D8:
    .arm
    push     {r3, r4, lr}             @ 020C67D8 18402de9
    sub      sp, sp, #0xc             @ 020C67DC 0cd04de2
    ldrsh    r4, [sp, #0x18]          @ 020C67E0 f841dde1
    ldr      lr, [sp, #0x1c]          @ 020C67E4 1ce09de5
    mov      ip, #1                   @ 020C67E8 01c0a0e3
    stm      sp, {r4, lr}             @ 020C67EC 10408de8
    str      ip, [sp, #8]             @ 020C67F0 08c08de5
    bl       sub_020C668C             @ 020C67F4 a4ffffeb
    add      sp, sp, #0xc             @ 020C67F8 0cd08de2
    pop      {r3, r4, pc}             @ 020C67FC 1880bde8

@ ======================================================================
@ sub_020C6800  [arm]  addr=0x020C6800 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C6868
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C6800:
    .arm
    push     {r3, lr}                 @ 020C6800 08402de9
    sub      sp, sp, #8               @ 020C6804 08d04de2
    ldr      r2, [r0, #0x8c]          @ 020C6808 8c2090e5
    mov      ip, #0x1f                @ 020C680C 1fc0a0e3
    add      r2, r2, #0x200           @ 020C6810 022c82e2
    ldrsh    r3, [r2, #0x12]          @ 020C6814 f231d2e1
    add      r3, r3, #1               @ 020C6818 013083e2
    strh     r3, [r2, #0x12]          @ 020C681C b231c2e1
    ldr      r2, [r0, #0x8c]          @ 020C6820 8c2090e5
    add      r2, r2, #0x200           @ 020C6824 022c82e2
    ldrsh    r2, [r2, #0x12]          @ 020C6828 f221d2e1
    asr      r2, r2, #1               @ 020C682C c220a0e1
    and      r3, r2, #0xf             @ 020C6830 0f3002e2
    tst      r2, #0x10                @ 020C6834 100012e3
    rsbne    r2, r3, #0xf             @ 020C6838 0f206312
    lslne    r2, r2, #0x10            @ 020C683C 0228a011
    asrne    r3, r2, #0x10            @ 020C6840 4238a011
    add      r2, r3, #0xf             @ 020C6844 0f2083e2
    lsl      r2, r2, #0x10            @ 020C6848 0228a0e1
    asr      r3, r2, #0x10            @ 020C684C 4238a0e1
    str      r3, [sp]                 @ 020C6850 00308de5
    mov      r2, #1                   @ 020C6854 0120a0e3
    str      ip, [sp, #4]             @ 020C6858 04c08de5
    bl       sub_020C6868             @ 020C685C 010000eb
    add      sp, sp, #8               @ 020C6860 08d08de2
    pop      {r3, pc}                 @ 020C6864 0880bde8

@ ======================================================================
@ sub_020C6868  [arm]  addr=0x020C6868 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207EF80
@   - Called from 4 known site(s)
@ ======================================================================
sub_020C6868:
    .arm
    push     {r3, lr}                 @ 020C6868 08402de9
    cmp      r2, #0                   @ 020C686C 000052e3
    bne      loc_020C689C             @ 020C6870 0900001a
    ldr      r2, [r0, #0x28]          @ 020C6874 282090e5
    ldr      r0, [r0, #0x20]          @ 020C6878 200090e5
    add      r2, r2, #2               @ 020C687C 022082e2
    lsl      r2, r2, #0x14            @ 020C6880 022aa0e1
    add      r1, r1, r2, lsr #16      @ 020C6884 221881e0
    ldr      r3, [pc, #0x80]          @ 020C6888 80309fe5
    add      r1, r1, #1               @ 020C688C 011081e2
    mov      r2, #1                   @ 020C6890 0120a0e3
    bl       sub_0207EF80             @ 020C6894 b9e1feeb
    pop      {r3, pc}                 @ 020C6898 0880bde8
loc_020C689C:
    cmp      r2, #1                   @ 020C689C 010052e3
    bne      loc_020C68E0             @ 020C68A0 0e00001a
    ldrsh    r2, [sp, #8]             @ 020C68A4 f820dde1
    ldr      lr, [r0, #0x28]          @ 020C68A8 28e090e5
    ldrsh    ip, [sp, #0xc]           @ 020C68AC fcc0dde1
    orr      r3, r3, r2, lsl #5       @ 020C68B0 823283e1
    add      lr, lr, #2               @ 020C68B4 02e08ee2
    lsl      r2, lr, #0x14            @ 020C68B8 0e2aa0e1
    add      r1, r1, r2, lsr #16      @ 020C68BC 221881e0
    orr      r3, r3, ip, lsl #10      @ 020C68C0 0c3583e1
    lsl      r2, r3, #0x10            @ 020C68C4 0328a0e1
    lsr      r3, r2, #0x10            @ 020C68C8 2238a0e1
    ldr      r0, [r0, #0x20]          @ 020C68CC 200090e5
    add      r1, r1, #1               @ 020C68D0 011081e2
    mov      r2, #1                   @ 020C68D4 0120a0e3
    bl       sub_0207EF80             @ 020C68D8 a8e1feeb
    pop      {r3, pc}                 @ 020C68DC 0880bde8
loc_020C68E0:
    cmp      r2, #2                   @ 020C68E0 020052e3
    popne    {r3, pc}                 @ 020C68E4 0880bd18
    ldr      r2, [r0, #0x28]          @ 020C68E8 282090e5
    ldr      r0, [r0, #0x20]          @ 020C68EC 200090e5
    add      r2, r2, #2               @ 020C68F0 022082e2
    lsl      r2, r2, #0x14            @ 020C68F4 022aa0e1
    add      r1, r1, r2, lsr #16      @ 020C68F8 221881e0
    ldr      r3, [pc, #0x10]          @ 020C68FC 10309fe5
    add      r1, r1, #1               @ 020C6900 011081e2
    mov      r2, #1                   @ 020C6904 0120a0e3
    bl       sub_0207EF80             @ 020C6908 9ce1feeb
    pop      {r3, pc}                 @ 020C690C 0880bde8
    .word    0x00007DC0          @ 020C6910
    .word    0x00007E65          @ 020C6914

@ ======================================================================
@ sub_020C6918  [arm]  addr=0x020C6918 size=0xCC  category=unknown
@   - References strings: "All Digimon"
@   - Calls: sub_020E2CCC, sub_020EA104
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6918:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020C6918 f0402de9
    sub      sp, sp, #0x3c            @ 020C691C 3cd04de2
    mov      r5, r0                   @ 020C6920 0050a0e1
    ldr      r0, [r5, #0x20]          @ 020C6924 200095e5
    mov      r6, #0xff                @ 020C6928 ff60a0e3
    str      r0, [sp, #0x18]          @ 020C692C 18008de5
    ldr      r7, [r5, #0x24]          @ 020C6930 247095e5
    orr      r6, r6, #0x2000          @ 020C6934 026a86e3
    sub      r0, r7, #1               @ 020C6938 010047e2
    str      r0, [sp, #0x20]          @ 020C693C 20008de5
    str      r7, [sp, #0x1c]          @ 020C6940 1c708de5
    ldr      r7, [r5, #0x28]          @ 020C6944 287095e5
    ldr      r0, [sp, #0x50]          @ 020C6948 50009de5
    add      r7, r7, #1               @ 020C694C 017087e2
    strh     r7, [sp, #0x24]          @ 020C6950 b472cde1
    ldr      r7, [r5, #0x2c]          @ 020C6954 2c7095e5
    orr      r6, r6, r0               @ 020C6958 006086e1
    mov      r4, #0x200               @ 020C695C 024ca0e3
    mov      lr, #0x40                @ 020C6960 40e0a0e3
    mov      ip, #5                   @ 020C6964 05c0a0e3
    strh     r1, [sp, #0x2a]          @ 020C6968 ba12cde1
    add      r1, sp, #0x18            @ 020C696C 18108de2
    mov      r0, r4                   @ 020C6970 0400a0e1
    strh     r7, [sp, #0x26]          @ 020C6974 b672cde1
    strh     lr, [sp, #0x28]          @ 020C6978 b8e2cde1
    strh     r2, [sp, #0x2c]          @ 020C697C bc22cde1
    strh     r3, [sp, #0x2e]          @ 020C6980 be32cde1
    strb     ip, [sp, #0x38]          @ 020C6984 38c0cde5
    str      r6, [sp, #0x34]          @ 020C6988 34608de5
    bl       sub_020E2CCC             @ 020C698C ce7000eb
    ldr      r0, [r5, #0x20]          @ 020C6990 200095e5
    mov      ip, #1                   @ 020C6994 01c0a0e3
    str      r0, [sp]                 @ 020C6998 00008de5
    ldr      r6, [r5, #0x24]          @ 020C699C 246095e5
    mov      lr, #0xe                 @ 020C69A0 0ee0a0e3
    ldr      r2, [pc, #0x34]          @ 020C69A4 34209fe5 | string "All Digimon"
    add      r5, ip, #0x3d4           @ 020C69A8 f55f8ce2
    mov      r3, #0                   @ 020C69AC 0030a0e3
    add      r1, sp, #0               @ 020C69B0 00108de2
    mov      r0, r4                   @ 020C69B4 0400a0e1
    str      r6, [sp, #4]             @ 020C69B8 04608de5
    strh     lr, [sp, #8]             @ 020C69BC b8e0cde1
    strh     lr, [sp, #0xa]           @ 020C69C0 bae0cde1
    strh     ip, [sp, #0xc]           @ 020C69C4 bcc0cde1
    strh     r5, [sp, #0xe]           @ 020C69C8 be50cde1
    strh     r3, [sp, #0x10]          @ 020C69CC b031cde1
    str      r2, [sp, #0x14]          @ 020C69D0 14208de5
    bl       sub_020EA104             @ 020C69D4 ca8d00eb
    add      sp, sp, #0x3c            @ 020C69D8 3cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020C69DC f080bde8
    .word    0x0215AADC          @ 020C69E0 | ptr to string "All Digimon"

@ ======================================================================
@ sub_020C69E4  [arm]  addr=0x020C69E4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2D64, thunk_020EA1A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C69E4:
    .arm
    push     {r3, lr}                 @ 020C69E4 08402de9
    bl       sub_020E2D64             @ 020C69E8 dd7000eb
    bl       thunk_020EA1A4           @ 020C69EC ec8d00eb
    pop      {r3, pc}                 @ 020C69F0 0880bde8

@ ======================================================================
@ sub_020C69F4  [arm]  addr=0x020C69F4 size=0x158  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C69F4:
    .arm
    push     {r4, lr}                 @ 020C69F4 10402de9
    sub      sp, sp, #0x20            @ 020C69F8 20d04de2
    cmp      r0, #7                   @ 020C69FC 070050e3
    add      r4, sp, #0               @ 020C6A00 00408de2
    addls    pc, pc, r0, lsl #2       @ 020C6A04 00f18f90
    b        loc_020C6B44             @ 020C6A08 4d0000ea
    .word    0xEA000006          @ 020C6A0C
    .word    0xEA00000E          @ 020C6A10
    .word    0xEA000016          @ 020C6A14
    .word    0xEA00001E          @ 020C6A18
    .word    0xEA000026          @ 020C6A1C
    .word    0xEA00002E          @ 020C6A20
    .word    0xEA000036          @ 020C6A24
    .word    0xEA00003E          @ 020C6A28
    .word    0xE1A01004          @ 020C6A2C
    .word    0xE3A00000          @ 020C6A30
    .word    0xEB001314          @ 020C6A34
    .word    0xE1A00004          @ 020C6A38
    .word    0xEB008DE7          @ 020C6A3C
    .word    0xE3A00001          @ 020C6A40
    .word    0xEB007158          @ 020C6A44
    .word    0xE28DD020          @ 020C6A48
    .word    0xE8BD8010          @ 020C6A4C
    .word    0xE1A01004          @ 020C6A50
    .word    0xE3A00001          @ 020C6A54
    .word    0xEB00130B          @ 020C6A58
    .word    0xE3A00002          @ 020C6A5C
    .word    0xEB007151          @ 020C6A60
    .word    0xE1A00004          @ 020C6A64
    .word    0xEB008DDC          @ 020C6A68
    .word    0xE28DD020          @ 020C6A6C
    .word    0xE8BD8010          @ 020C6A70
    .word    0xE1A01004          @ 020C6A74
    .word    0xE3A00002          @ 020C6A78
    .word    0xEB001302          @ 020C6A7C
    .word    0xE3A00004          @ 020C6A80
    .word    0xEB007148          @ 020C6A84
    .word    0xE1A00004          @ 020C6A88
    .word    0xEB008DD3          @ 020C6A8C
    .word    0xE28DD020          @ 020C6A90
    .word    0xE8BD8010          @ 020C6A94
    .word    0xE1A01004          @ 020C6A98
    .word    0xE3A00003          @ 020C6A9C
    .word    0xEB0012F9          @ 020C6AA0
    .word    0xE3A00008          @ 020C6AA4
    .word    0xEB00713F          @ 020C6AA8
    .word    0xE1A00004          @ 020C6AAC
    .word    0xEB008DCA          @ 020C6AB0
    .word    0xE28DD020          @ 020C6AB4
    .word    0xE8BD8010          @ 020C6AB8
    .word    0xE1A01004          @ 020C6ABC
    .word    0xE3A00004          @ 020C6AC0
    .word    0xEB0012F0          @ 020C6AC4
    .word    0xE3A00010          @ 020C6AC8
    .word    0xEB007136          @ 020C6ACC
    .word    0xE1A00004          @ 020C6AD0
    .word    0xEB008DC1          @ 020C6AD4
    .word    0xE28DD020          @ 020C6AD8
    .word    0xE8BD8010          @ 020C6ADC
    .word    0xE1A01004          @ 020C6AE0
    .word    0xE3A00005          @ 020C6AE4
    .word    0xEB0012E7          @ 020C6AE8
    .word    0xE1A00004          @ 020C6AEC
    .word    0xEB008DBA          @ 020C6AF0
    .word    0xE3A00020          @ 020C6AF4
    .word    0xEB00712B          @ 020C6AF8
    .word    0xE28DD020          @ 020C6AFC
    .word    0xE8BD8010          @ 020C6B00
    .word    0xE1A01004          @ 020C6B04
    .word    0xE3A00006          @ 020C6B08
    .word    0xEB0012DE          @ 020C6B0C
    .word    0xE1A00004          @ 020C6B10
    .word    0xEB008DB1          @ 020C6B14
    .word    0xE3A00040          @ 020C6B18
    .word    0xEB007122          @ 020C6B1C
    .word    0xE28DD020          @ 020C6B20
    .word    0xE8BD8010          @ 020C6B24
    .word    0xE1A01004          @ 020C6B28
    .word    0xE3A00007          @ 020C6B2C
    .word    0xEB0012D5          @ 020C6B30
    .word    0xE1A00004          @ 020C6B34
    .word    0xEB008DA8          @ 020C6B38
    .word    0xE3A0007F          @ 020C6B3C
    .word    0xEB007119          @ 020C6B40
loc_020C6B44:
    add      sp, sp, #0x20            @ 020C6B44 20d08de2
    pop      {r4, pc}                 @ 020C6B48 1080bde8

@ ======================================================================
@ sub_020C6B4C  [arm]  addr=0x020C6B4C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 100 known site(s)
@ ======================================================================
sub_020C6B4C:
    .arm
    push     {r4, r5, r6, lr}         @ 020C6B4C 70402de9
    mov      r4, r0                   @ 020C6B50 0040a0e1
    cmp      r1, #0                   @ 020C6B54 000051e3
    bne      loc_020C6B88             @ 020C6B58 0a00001a
    mov      r3, #0                   @ 020C6B5C 0030a0e3
    mvn      r2, #0                   @ 020C6B60 0020e0e3

@ ======================================================================
@ sub_020C6B64  [arm]  addr=0x020C6B64 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C6B64
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6B64:
    .arm
    add      r0, r3, #1               @ 020C6B64 010083e2
    ldr      r1, [r4, #0x8c]          @ 020C6B68 8c1094e5
    lsl      r0, r0, #0x10            @ 020C6B6C 0008a0e1
    add      r1, r1, r3, lsl #2       @ 020C6B70 031181e0
    asr      r3, r0, #0x10            @ 020C6B74 4038a0e1
    str      r2, [r1, #0x28]          @ 020C6B78 282081e5
    cmp      r3, #0x30                @ 020C6B7C 300053e3
    blt      sub_020C6B64             @ 020C6B80 f7ffffba
    pop      {r4, r5, r6, pc}         @ 020C6B84 7080bde8
loc_020C6B88:
    cmp      r1, #1                   @ 020C6B88 010051e3
    popne    {r4, r5, r6, pc}         @ 020C6B8C 7080bd18
    mov      r6, #0                   @ 020C6B90 0060a0e3
    mvn      r5, #0                   @ 020C6B94 0050e0e3

@ ======================================================================
@ sub_020C6B98  [arm]  addr=0x020C6B98 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020C6B98
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6B98:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C6B98 8c0094e5
    add      r0, r0, r6, lsl #2       @ 020C6B9C 060180e0
    ldr      r0, [r0, #0x28]          @ 020C6BA0 280090e5
    cmp      r0, r5                   @ 020C6BA4 050050e1
    beq      loc_020C6BB0             @ 020C6BA8 0000000a
    bl       obj_destroy              @ 020C6BAC 7cf8feeb
loc_020C6BB0:
    add      r0, r6, #1               @ 020C6BB0 010086e2
    lsl      r0, r0, #0x10            @ 020C6BB4 0008a0e1
    asr      r6, r0, #0x10            @ 020C6BB8 4068a0e1
    cmp      r6, #0x30                @ 020C6BBC 300056e3
    blt      sub_020C6B98             @ 020C6BC0 f4ffffba
    pop      {r4, r5, r6, pc}         @ 020C6BC4 7080bde8

@ ======================================================================
@ sub_020C6BC8  [arm]  addr=0x020C6BC8 size=0x54  category=unknown
@   - Contains a loop
@   - Calls: sub_020C6C1C, obj_flags_set
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C6BC8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C6BC8 f84f2de9
    sub      sp, sp, #0x10            @ 020C6BCC 10d04de2
    mov      r4, r3                   @ 020C6BD0 0340a0e1
    mov      sl, r0                   @ 020C6BD4 00a0a0e1
    mov      sb, r1                   @ 020C6BD8 0190a0e1
    mov      r5, r2                   @ 020C6BDC 0250a0e1
    cmp      r4, #0                   @ 020C6BE0 000054e3
    mov      r7, #0                   @ 020C6BE4 0070a0e3
    ble      sub_020C6C1C             @ 020C6BE8 0b0000da
    mov      r6, #2                   @ 020C6BEC 0260a0e3
loc_020C6BF0:
    ldr      r0, [sl, #0x8c]          @ 020C6BF0 8c009ae5
    mov      r1, r6                   @ 020C6BF4 0610a0e1
    add      r0, r0, sb, lsl #2       @ 020C6BF8 090180e0
    add      r0, r0, r7, lsl #2       @ 020C6BFC 070180e0
    ldr      r0, [r0, #0x28]          @ 020C6C00 280090e5
    bl       obj_flags_set            @ 020C6C04 1ef9feeb
    add      r0, r7, #1               @ 020C6C08 010087e2
    lsl      r0, r0, #0x10            @ 020C6C0C 0008a0e1
    cmp      r4, r0, asr #16          @ 020C6C10 400854e1
    asr      r7, r0, #0x10            @ 020C6C14 4078a0e1
    bgt      loc_020C6BF0             @ 020C6C18 f4ffffca

@ ======================================================================
@ sub_020C6C1C  [arm]  addr=0x020C6C1C size=0x68  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020C6C84
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6C1C:
    .arm
    mov      r8, #0                   @ 020C6C1C 0080a0e3
    mov      fp, r5                   @ 020C6C20 05b0a0e1
    strh     r8, [sp]                 @ 020C6C24 b080cde1
    cmp      r4, #0                   @ 020C6C28 000054e3
    ble      sub_020C6C84             @ 020C6C2C 140000da
    ldr      r1, [pc, #0xe4]          @ 020C6C30 e4109fe5
    add      r6, sp, #0               @ 020C6C34 00608de2
    mov      r0, #0xa                 @ 020C6C38 0a00a0e3
loc_020C6C3C:
    cmp      fp, #0                   @ 020C6C3C 00005be3
    beq      sub_020C6C84             @ 020C6C40 0f00000a
    lsr      r2, fp, #0x1f            @ 020C6C44 ab2fa0e1
    smull    r3, r7, r1, fp           @ 020C6C48 913bc7e0
    add      r7, r2, r7, asr #2       @ 020C6C4C 477182e0
    smull    r3, r2, r0, r7           @ 020C6C50 9037c2e0
    mov      r2, fp                   @ 020C6C54 0b20a0e1
    sub      r7, fp, r3               @ 020C6C58 03704be0
    add      r3, r8, #1               @ 020C6C5C 013088e2
    lsl      r3, r3, #0x10            @ 020C6C60 0338a0e1
    cmp      r4, r3, asr #16          @ 020C6C64 430854e1
    lsl      r8, r8, #1               @ 020C6C68 8880a0e1
    strh     r7, [r6, r8]             @ 020C6C6C b87086e1
    smull    r7, fp, r1, r2           @ 020C6C70 9172cbe0
    lsr      r2, r2, #0x1f            @ 020C6C74 a22fa0e1
    add      fp, r2, fp, asr #2       @ 020C6C78 4bb182e0
    asr      r8, r3, #0x10            @ 020C6C7C 4388a0e1
    bgt      loc_020C6C3C             @ 020C6C80 edffffca

@ ======================================================================
@ sub_020C6C84  [arm]  addr=0x020C6C84 size=0x9C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: obj_flags_clear, sub_02084F00, obj_set_position
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6C84:
    .arm
    cmp      r5, #0                   @ 020C6C84 000055e3
    moveq    r8, #1                   @ 020C6C88 0180a003
    cmp      r8, #0                   @ 020C6C8C 000058e3
    mov      r4, #0                   @ 020C6C90 0040a0e3
    addle    sp, sp, #0x10            @ 020C6C94 10d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C6C98 f88fbdd8
    ldrsh    r5, [sp, #0x3c]          @ 020C6C9C fc53dde1
    ldrsh    r6, [sp, #0x40]          @ 020C6CA0 f064dde1
    ldrsh    r7, [sp, #0x38]          @ 020C6CA4 f873dde1
    add      fp, sp, #0               @ 020C6CA8 00b08de2
loc_020C6CAC:
    ldr      r0, [sl, #0x8c]          @ 020C6CAC 8c009ae5
    mov      r1, #2                   @ 020C6CB0 0210a0e3
    add      r0, r0, sb, lsl #2       @ 020C6CB4 090180e0
    add      r0, r0, r4, lsl #2       @ 020C6CB8 040180e0
    ldr      r0, [r0, #0x28]          @ 020C6CBC 280090e5
    bl       obj_flags_clear          @ 020C6CC0 f9f8feeb
    ldr      r0, [sl, #0x8c]          @ 020C6CC4 8c009ae5
    lsl      r1, r4, #1               @ 020C6CC8 8410a0e1
    add      r0, r0, sb, lsl #2       @ 020C6CCC 090180e0
    add      r0, r0, r4, lsl #2       @ 020C6CD0 040180e0
    ldrsh    r1, [fp, r1]             @ 020C6CD4 f1109be1
    ldr      r0, [r0, #0x28]          @ 020C6CD8 280090e5
    bl       sub_02084F00             @ 020C6CDC 87f8feeb
    mul      r1, r6, r4               @ 020C6CE0 960401e0
    ldr      r0, [sl, #0x8c]          @ 020C6CE4 8c009ae5
    sub      r1, r7, r1               @ 020C6CE8 011047e0
    add      r0, r0, sb, lsl #2       @ 020C6CEC 090180e0
    add      r0, r0, r4, lsl #2       @ 020C6CF0 040180e0
    ldr      r0, [r0, #0x28]          @ 020C6CF4 280090e5
    mov      r2, r5                   @ 020C6CF8 0520a0e1
    bl       obj_set_position         @ 020C6CFC 58f8feeb
    add      r0, r4, #1               @ 020C6D00 010084e2
    lsl      r0, r0, #0x10            @ 020C6D04 0008a0e1
    cmp      r8, r0, asr #16          @ 020C6D08 400858e1
    asr      r4, r0, #0x10            @ 020C6D0C 4048a0e1
    bgt      loc_020C6CAC             @ 020C6D10 e5ffffca
    add      sp, sp, #0x10            @ 020C6D14 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C6D18 f88fbde8
    .word    0x66666667          @ 020C6D1C

@ ======================================================================
@ sub_020C6D20  [arm]  addr=0x020C6D20 size=0x78  category=unknown
@   - Contains a loop
@   - Calls: thunk_020B805C
@   - Called from 48 known site(s)
@ ======================================================================
sub_020C6D20:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C6D20 f0412de9
    mov      r6, r2                   @ 020C6D24 0260a0e1
    mov      r8, r0                   @ 020C6D28 0080a0e1
    mov      r7, r1                   @ 020C6D2C 0170a0e1
    mov      r4, #0                   @ 020C6D30 0040a0e3
    cmp      r6, #0                   @ 020C6D34 000056e3
    pople    {r4, r5, r6, r7, r8, pc} @ 020C6D38 f081bdd8
    sub      r5, r6, #1               @ 020C6D3C 015046e2
loc_020C6D40:
    ldrsb    r0, [r7, #0xe]           @ 020C6D40 de00d7e1
    ldr      r1, [r8, #0x20]          @ 020C6D44 201098e5
    cmp      r0, #0                   @ 020C6D48 000050e3
    ldreq    r0, [r8, #0x2c]          @ 020C6D4C 2c009805
    lsl      r1, r1, #0x10            @ 020C6D50 0118a0e1
    ldrne    r0, [r8, #0x30]          @ 020C6D54 30009815
    asr      r1, r1, #0x10            @ 020C6D58 4118a0e1
    lsl      r0, r0, #0x10            @ 020C6D5C 0008a0e1
    asr      r2, r0, #0x10            @ 020C6D60 4028a0e1
    mov      r0, r7                   @ 020C6D64 0700a0e1
    bl       thunk_020B805C           @ 020C6D68 bbc4ffeb
    ldr      r1, [r8, #0x8c]          @ 020C6D6C 8c1098e5
    cmp      r4, r5                   @ 020C6D70 050054e1
    add      r1, r1, r4, lsl #2       @ 020C6D74 041181e0
    str      r0, [r1, #0x28]          @ 020C6D78 280081e5
    add      r0, r4, #1               @ 020C6D7C 010084e2
    lsl      r0, r0, #0x10            @ 020C6D80 0008a0e1
    addne    r7, r7, #0x10            @ 020C6D84 10708712
    cmp      r6, r0, asr #16          @ 020C6D88 400856e1
    asr      r4, r0, #0x10            @ 020C6D8C 4048a0e1
    bgt      loc_020C6D40             @ 020C6D90 eaffffca
    pop      {r4, r5, r6, r7, r8, pc} @ 020C6D94 f081bde8

@ ======================================================================
@ sub_020C6D98  [arm]  addr=0x020C6D98 size=0x98  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C6D98:
    .arm
    mvn      r1, #0                   @ 020C6D98 0010e0e3
    cmp      r0, #0                   @ 020C6D9C 000050e3
    moveq    r1, #0                   @ 020C6DA0 0010a003
    beq      loc_020C6E28             @ 020C6DA4 1f00000a
    cmp      r0, #1                   @ 020C6DA8 010050e3
    moveq    r1, #1                   @ 020C6DAC 0110a003
    beq      loc_020C6E28             @ 020C6DB0 1c00000a
    cmp      r0, #2                   @ 020C6DB4 020050e3
    moveq    r1, #2                   @ 020C6DB8 0210a003
    beq      loc_020C6E28             @ 020C6DBC 1900000a
    cmp      r0, #3                   @ 020C6DC0 030050e3
    moveq    r1, #3                   @ 020C6DC4 0310a003
    beq      loc_020C6E28             @ 020C6DC8 1600000a
    cmp      r0, #4                   @ 020C6DCC 040050e3
    moveq    r1, #4                   @ 020C6DD0 0410a003
    beq      loc_020C6E28             @ 020C6DD4 1300000a
    cmp      r0, #5                   @ 020C6DD8 050050e3
    moveq    r1, #5                   @ 020C6DDC 0510a003
    beq      loc_020C6E28             @ 020C6DE0 1000000a
    cmp      r0, #6                   @ 020C6DE4 060050e3
    moveq    r1, #6                   @ 020C6DE8 0610a003
    beq      loc_020C6E28             @ 020C6DEC 0d00000a
    cmp      r0, #7                   @ 020C6DF0 070050e3
    moveq    r1, #7                   @ 020C6DF4 0710a003
    beq      loc_020C6E28             @ 020C6DF8 0a00000a
    cmp      r0, #8                   @ 020C6DFC 080050e3
    moveq    r1, #8                   @ 020C6E00 0810a003
    beq      loc_020C6E28             @ 020C6E04 0700000a
    cmp      r0, #9                   @ 020C6E08 090050e3
    moveq    r1, #9                   @ 020C6E0C 0910a003
    beq      loc_020C6E28             @ 020C6E10 0400000a
    cmp      r0, #0xa                 @ 020C6E14 0a0050e3
    moveq    r1, #0xa                 @ 020C6E18 0a10a003
    beq      loc_020C6E28             @ 020C6E1C 0100000a
    cmp      r0, #0xb                 @ 020C6E20 0b0050e3
    moveq    r1, #0xb                 @ 020C6E24 0b10a003
loc_020C6E28:
    mov      r0, r1                   @ 020C6E28 0100a0e1
    bx       lr                       @ 020C6E2C 1eff2fe1

@ ======================================================================
@ sub_020C6E30  [arm]  addr=0x020C6E30 size=0x180  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C6FB0, sub_020C7014, sub_020C7064, sub_020C70C8, sub_020C712C, sub_020C717C, sub_020C71E0, sub_020C7230
@   - Called from 26 known site(s)
@ ======================================================================
sub_020C6E30:
    .arm
    push     {r3, r4, r5, lr}         @ 020C6E30 38402de9
    mov      r5, r2                   @ 020C6E34 0250a0e1
    cmp      r0, #4                   @ 020C6E38 040050e3
    mov      r4, #0                   @ 020C6E3C 0040a0e3
    bne      loc_020C6E70             @ 020C6E40 0a00001a
    mov      r0, r1                   @ 020C6E44 0100a0e1
    add      r1, sp, #0               @ 020C6E48 00108de2
    bl       sub_020C6FB0             @ 020C6E4C 570000eb
    sub      r1, r4, #1               @ 020C6E50 011044e2
    cmp      r0, r1                   @ 020C6E54 010050e1
    ldrhne   r0, [sp]                 @ 020C6E58 b000dd11
    subeq    r4, r4, #1               @ 020C6E5C 01404402
    strhne   r0, [r5, #0x14]          @ 020C6E60 b401c511
    ldrhne   r0, [sp, #2]             @ 020C6E64 b200dd11
    strhne   r0, [r5, #0x16]          @ 020C6E68 b601c511
    b        loc_020C6FA8             @ 020C6E6C 4d0000ea
loc_020C6E70:
    cmp      r0, #3                   @ 020C6E70 030050e3
    bne      loc_020C6E94             @ 020C6E74 0600001a
    mov      r0, r1                   @ 020C6E78 0100a0e1
    bl       sub_020C7014             @ 020C6E7C 640000eb
    sub      r1, r4, #1               @ 020C6E80 011044e2
    cmp      r0, r1                   @ 020C6E84 010050e1
    subeq    r4, r4, #1               @ 020C6E88 01404402
    strhne   r0, [r5, #0xc]           @ 020C6E8C bc00c511
    b        loc_020C6FA8             @ 020C6E90 440000ea
loc_020C6E94:
    cmp      r0, #0                   @ 020C6E94 000050e3
    bne      loc_020C6EC8             @ 020C6E98 0a00001a
    mov      r0, r1                   @ 020C6E9C 0100a0e1
    add      r1, sp, #0               @ 020C6EA0 00108de2
    bl       sub_020C7064             @ 020C6EA4 6e0000eb
    sub      r1, r4, #1               @ 020C6EA8 011044e2
    cmp      r0, r1                   @ 020C6EAC 010050e1
    ldrhne   r0, [sp]                 @ 020C6EB0 b000dd11
    subeq    r4, r4, #1               @ 020C6EB4 01404402
    strhne   r0, [r5]                 @ 020C6EB8 b000c511
    ldrhne   r0, [sp, #2]             @ 020C6EBC b200dd11
    strhne   r0, [r5, #2]             @ 020C6EC0 b200c511
    b        loc_020C6FA8             @ 020C6EC4 370000ea
loc_020C6EC8:
    cmp      r0, #2                   @ 020C6EC8 020050e3
    bne      loc_020C6EFC             @ 020C6ECC 0a00001a
    mov      r0, r1                   @ 020C6ED0 0100a0e1
    add      r1, sp, #0               @ 020C6ED4 00108de2
    bl       sub_020C70C8             @ 020C6ED8 7a0000eb
    sub      r1, r4, #1               @ 020C6EDC 011044e2
    cmp      r0, r1                   @ 020C6EE0 010050e1
    ldrhne   r0, [sp]                 @ 020C6EE4 b000dd11
    subeq    r4, r4, #1               @ 020C6EE8 01404402
    strhne   r0, [r5, #8]             @ 020C6EEC b800c511
    ldrhne   r0, [sp, #2]             @ 020C6EF0 b200dd11
    strhne   r0, [r5, #0xa]           @ 020C6EF4 ba00c511
    b        loc_020C6FA8             @ 020C6EF8 2a0000ea
loc_020C6EFC:
    cmp      r0, #5                   @ 020C6EFC 050050e3
    bne      loc_020C6F20             @ 020C6F00 0600001a
    mov      r0, r1                   @ 020C6F04 0100a0e1
    bl       sub_020C712C             @ 020C6F08 870000eb
    sub      r1, r4, #1               @ 020C6F0C 011044e2
    cmp      r0, r1                   @ 020C6F10 010050e1
    subeq    r4, r4, #1               @ 020C6F14 01404402
    strhne   r0, [r5, #0xe]           @ 020C6F18 be00c511
    b        loc_020C6FA8             @ 020C6F1C 210000ea
loc_020C6F20:
    cmp      r0, #6                   @ 020C6F20 060050e3
    bne      loc_020C6F54             @ 020C6F24 0a00001a
    mov      r0, r1                   @ 020C6F28 0100a0e1
    add      r1, sp, #0               @ 020C6F2C 00108de2
    bl       sub_020C717C             @ 020C6F30 910000eb
    sub      r1, r4, #1               @ 020C6F34 011044e2
    cmp      r0, r1                   @ 020C6F38 010050e1
    ldrhne   r0, [sp]                 @ 020C6F3C b000dd11
    subeq    r4, r4, #1               @ 020C6F40 01404402
    strhne   r0, [r5, #0x10]          @ 020C6F44 b001c511
    ldrhne   r0, [sp, #2]             @ 020C6F48 b200dd11
    strhne   r0, [r5, #0x12]          @ 020C6F4C b201c511
    b        loc_020C6FA8             @ 020C6F50 140000ea
loc_020C6F54:
    cmp      r0, #7                   @ 020C6F54 070050e3
    bne      loc_020C6F78             @ 020C6F58 0600001a
    mov      r0, r1                   @ 020C6F5C 0100a0e1
    bl       sub_020C71E0             @ 020C6F60 9e0000eb
    sub      r1, r4, #1               @ 020C6F64 011044e2
    cmp      r0, r1                   @ 020C6F68 010050e1
    subeq    r4, r4, #1               @ 020C6F6C 01404402
    strhne   r0, [r5, #0x18]          @ 020C6F70 b801c511
    b        loc_020C6FA8             @ 020C6F74 0b0000ea
loc_020C6F78:
    cmp      r0, #1                   @ 020C6F78 010050e3
    bne      loc_020C6FA8             @ 020C6F7C 0900001a
    mov      r0, r1                   @ 020C6F80 0100a0e1
    add      r1, sp, #0               @ 020C6F84 00108de2
    bl       sub_020C7230             @ 020C6F88 a80000eb
    sub      r1, r4, #1               @ 020C6F8C 011044e2
    cmp      r0, r1                   @ 020C6F90 010050e1
    ldrhne   r0, [sp]                 @ 020C6F94 b000dd11
    subeq    r4, r4, #1               @ 020C6F98 01404402
    strhne   r0, [r5, #4]             @ 020C6F9C b400c511
    ldrhne   r0, [sp, #2]             @ 020C6FA0 b200dd11
    strhne   r0, [r5, #6]             @ 020C6FA4 b600c511
loc_020C6FA8:
    mov      r0, r4                   @ 020C6FA8 0400a0e1
    pop      {r3, r4, r5, pc}         @ 020C6FAC 3880bde8

@ ======================================================================
@ sub_020C6FB0  [arm]  addr=0x020C6FB0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6FB0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C6FB0 f0412de9
    mov      r8, r0                   @ 020C6FB4 0080a0e1
    mov      r7, r1                   @ 020C6FB8 0170a0e1
    mvn      r5, #0                   @ 020C6FBC 0050e0e3
    mov      r4, #0                   @ 020C6FC0 0040a0e3

@ ======================================================================
@ sub_020C6FC4  [arm]  addr=0x020C6FC4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0EAC, sub_020C6FC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C6FC4:
    .arm
    lsl      r6, r4, #2               @ 020C6FC4 0461a0e1
    mov      r0, r6                   @ 020C6FC8 0600a0e1
    bl       sub_020E0EAC             @ 020C6FCC b66700eb
    cmp      r8, r0                   @ 020C6FD0 000058e1
    bne      loc_020C6FF8             @ 020C6FD4 0700001a
    add      r0, r6, #1               @ 020C6FD8 010086e2
    bl       sub_020E0EAC             @ 020C6FDC b26700eb
    strh     r0, [r7]                 @ 020C6FE0 b000c7e1
    add      r0, r6, #2               @ 020C6FE4 020086e2
    bl       sub_020E0EAC             @ 020C6FE8 af6700eb
    strh     r0, [r7, #2]             @ 020C6FEC b200c7e1
    mov      r5, #0                   @ 020C6FF0 0050a0e3
    b        loc_020C700C             @ 020C6FF4 040000ea
loc_020C6FF8:
    add      r0, r4, #1               @ 020C6FF8 010084e2
    lsl      r0, r0, #0x10            @ 020C6FFC 0008a0e1
    asr      r4, r0, #0x10            @ 020C7000 4048a0e1
    cmp      r4, #6                   @ 020C7004 060054e3
    blt      sub_020C6FC4             @ 020C7008 edffffba
loc_020C700C:
    mov      r0, r5                   @ 020C700C 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C7010 f081bde8

@ ======================================================================
@ sub_020C7014  [arm]  addr=0x020C7014 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7014:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C7014 f8402de9
    mov      r7, r0                   @ 020C7018 0070a0e1
    mvn      r5, #0                   @ 020C701C 0050e0e3
    mov      r4, #0                   @ 020C7020 0040a0e3

@ ======================================================================
@ sub_020C7024  [arm]  addr=0x020C7024 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0EC0, sub_020C7024
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7024:
    .arm
    lsl      r6, r4, #2               @ 020C7024 0461a0e1
    mov      r0, r6                   @ 020C7028 0600a0e1
    bl       sub_020E0EC0             @ 020C702C a36700eb
    cmp      r7, r0                   @ 020C7030 000057e1
    bne      loc_020C7048             @ 020C7034 0300001a
    add      r0, r6, #1               @ 020C7038 010086e2
    bl       sub_020E0EC0             @ 020C703C 9f6700eb
    mov      r5, r0                   @ 020C7040 0050a0e1
    b        loc_020C705C             @ 020C7044 040000ea
loc_020C7048:
    add      r0, r4, #1               @ 020C7048 010084e2
    lsl      r0, r0, #0x10            @ 020C704C 0008a0e1
    asr      r4, r0, #0x10            @ 020C7050 4048a0e1
    cmp      r4, #6                   @ 020C7054 060054e3
    blt      sub_020C7024             @ 020C7058 f1ffffba
loc_020C705C:
    mov      r0, r5                   @ 020C705C 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C7060 f880bde8

@ ======================================================================
@ sub_020C7064  [arm]  addr=0x020C7064 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7064:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C7064 f0412de9
    mov      r8, r0                   @ 020C7068 0080a0e1
    mov      r7, r1                   @ 020C706C 0170a0e1
    mvn      r5, #0                   @ 020C7070 0050e0e3
    mov      r4, #0                   @ 020C7074 0040a0e3

@ ======================================================================
@ sub_020C7078  [arm]  addr=0x020C7078 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0ED4, sub_020C7078
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7078:
    .arm
    lsl      r6, r4, #2               @ 020C7078 0461a0e1
    mov      r0, r6                   @ 020C707C 0600a0e1
    bl       sub_020E0ED4             @ 020C7080 936700eb
    cmp      r8, r0                   @ 020C7084 000058e1
    bne      loc_020C70AC             @ 020C7088 0700001a
    add      r0, r6, #1               @ 020C708C 010086e2
    bl       sub_020E0ED4             @ 020C7090 8f6700eb
    strh     r0, [r7]                 @ 020C7094 b000c7e1
    add      r0, r6, #2               @ 020C7098 020086e2
    bl       sub_020E0ED4             @ 020C709C 8c6700eb
    strh     r0, [r7, #2]             @ 020C70A0 b200c7e1
    mov      r5, #0                   @ 020C70A4 0050a0e3
    b        loc_020C70C0             @ 020C70A8 040000ea
loc_020C70AC:
    add      r0, r4, #1               @ 020C70AC 010084e2
    lsl      r0, r0, #0x10            @ 020C70B0 0008a0e1
    asr      r4, r0, #0x10            @ 020C70B4 4048a0e1
    cmp      r4, #9                   @ 020C70B8 090054e3
    blt      sub_020C7078             @ 020C70BC edffffba
loc_020C70C0:
    mov      r0, r5                   @ 020C70C0 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C70C4 f081bde8

@ ======================================================================
@ sub_020C70C8  [arm]  addr=0x020C70C8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C70C8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C70C8 f0412de9
    mov      r8, r0                   @ 020C70CC 0080a0e1
    mov      r7, r1                   @ 020C70D0 0170a0e1
    mvn      r5, #0                   @ 020C70D4 0050e0e3
    mov      r4, #0                   @ 020C70D8 0040a0e3

@ ======================================================================
@ sub_020C70DC  [arm]  addr=0x020C70DC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0EE8, sub_020C70DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C70DC:
    .arm
    lsl      r6, r4, #2               @ 020C70DC 0461a0e1
    mov      r0, r6                   @ 020C70E0 0600a0e1
    bl       sub_020E0EE8             @ 020C70E4 7f6700eb
    cmp      r8, r0                   @ 020C70E8 000058e1
    bne      loc_020C7110             @ 020C70EC 0700001a
    add      r0, r6, #1               @ 020C70F0 010086e2
    bl       sub_020E0EE8             @ 020C70F4 7b6700eb
    strh     r0, [r7]                 @ 020C70F8 b000c7e1
    add      r0, r6, #2               @ 020C70FC 020086e2
    bl       sub_020E0EE8             @ 020C7100 786700eb
    strh     r0, [r7, #2]             @ 020C7104 b200c7e1
    mov      r5, #0                   @ 020C7108 0050a0e3
    b        loc_020C7124             @ 020C710C 040000ea
loc_020C7110:
    add      r0, r4, #1               @ 020C7110 010084e2
    lsl      r0, r0, #0x10            @ 020C7114 0008a0e1
    asr      r4, r0, #0x10            @ 020C7118 4048a0e1
    cmp      r4, #7                   @ 020C711C 070054e3
    blt      sub_020C70DC             @ 020C7120 edffffba
loc_020C7124:
    mov      r0, r5                   @ 020C7124 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C7128 f081bde8

@ ======================================================================
@ sub_020C712C  [arm]  addr=0x020C712C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C712C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C712C f8402de9
    mov      r7, r0                   @ 020C7130 0070a0e1
    mvn      r5, #0                   @ 020C7134 0050e0e3
    mov      r4, #0                   @ 020C7138 0040a0e3

@ ======================================================================
@ sub_020C713C  [arm]  addr=0x020C713C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0EFC, sub_020C713C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C713C:
    .arm
    lsl      r6, r4, #2               @ 020C713C 0461a0e1
    mov      r0, r6                   @ 020C7140 0600a0e1
    bl       sub_020E0EFC             @ 020C7144 6c6700eb
    cmp      r7, r0                   @ 020C7148 000057e1
    bne      loc_020C7160             @ 020C714C 0300001a
    add      r0, r6, #1               @ 020C7150 010086e2
    bl       sub_020E0EFC             @ 020C7154 686700eb
    mov      r5, r0                   @ 020C7158 0050a0e1
    b        loc_020C7174             @ 020C715C 040000ea
loc_020C7160:
    add      r0, r4, #1               @ 020C7160 010084e2
    lsl      r0, r0, #0x10            @ 020C7164 0008a0e1
    asr      r4, r0, #0x10            @ 020C7168 4048a0e1
    cmp      r4, #6                   @ 020C716C 060054e3
    blt      sub_020C713C             @ 020C7170 f1ffffba
loc_020C7174:
    mov      r0, r5                   @ 020C7174 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C7178 f880bde8

@ ======================================================================
@ sub_020C717C  [arm]  addr=0x020C717C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C717C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C717C f0412de9
    mov      r8, r0                   @ 020C7180 0080a0e1
    mov      r7, r1                   @ 020C7184 0170a0e1
    mvn      r5, #0                   @ 020C7188 0050e0e3
    mov      r4, #0                   @ 020C718C 0040a0e3

@ ======================================================================
@ sub_020C7190  [arm]  addr=0x020C7190 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F10, sub_020C7190
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7190:
    .arm
    lsl      r6, r4, #2               @ 020C7190 0461a0e1
    mov      r0, r6                   @ 020C7194 0600a0e1
    bl       sub_020E0F10             @ 020C7198 5c6700eb
    cmp      r8, r0                   @ 020C719C 000058e1
    bne      loc_020C71C4             @ 020C71A0 0700001a
    add      r0, r6, #1               @ 020C71A4 010086e2
    bl       sub_020E0F10             @ 020C71A8 586700eb
    strh     r0, [r7]                 @ 020C71AC b000c7e1
    add      r0, r6, #2               @ 020C71B0 020086e2
    bl       sub_020E0F10             @ 020C71B4 556700eb
    strh     r0, [r7, #2]             @ 020C71B8 b200c7e1
    mov      r5, #0                   @ 020C71BC 0050a0e3
    b        loc_020C71D8             @ 020C71C0 040000ea
loc_020C71C4:
    add      r0, r4, #1               @ 020C71C4 010084e2
    lsl      r0, r0, #0x10            @ 020C71C8 0008a0e1
    asr      r4, r0, #0x10            @ 020C71CC 4048a0e1
    cmp      r4, #6                   @ 020C71D0 060054e3
    blt      sub_020C7190             @ 020C71D4 edffffba
loc_020C71D8:
    mov      r0, r5                   @ 020C71D8 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C71DC f081bde8

@ ======================================================================
@ sub_020C71E0  [arm]  addr=0x020C71E0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C71E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C71E0 f8402de9
    mov      r7, r0                   @ 020C71E4 0070a0e1
    mvn      r5, #0                   @ 020C71E8 0050e0e3
    mov      r4, #0                   @ 020C71EC 0040a0e3

@ ======================================================================
@ sub_020C71F0  [arm]  addr=0x020C71F0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F24, sub_020C71F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C71F0:
    .arm
    lsl      r6, r4, #2               @ 020C71F0 0461a0e1
    mov      r0, r6                   @ 020C71F4 0600a0e1
    bl       sub_020E0F24             @ 020C71F8 496700eb
    cmp      r7, r0                   @ 020C71FC 000057e1
    bne      loc_020C7214             @ 020C7200 0300001a
    add      r0, r6, #1               @ 020C7204 010086e2
    bl       sub_020E0F24             @ 020C7208 456700eb
    mov      r5, r0                   @ 020C720C 0050a0e1
    b        loc_020C7228             @ 020C7210 040000ea
loc_020C7214:
    add      r0, r4, #1               @ 020C7214 010084e2
    lsl      r0, r0, #0x10            @ 020C7218 0008a0e1
    asr      r4, r0, #0x10            @ 020C721C 4048a0e1
    cmp      r4, #7                   @ 020C7220 070054e3
    blt      sub_020C71F0             @ 020C7224 f1ffffba
loc_020C7228:
    mov      r0, r5                   @ 020C7228 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C722C f880bde8

@ ======================================================================
@ sub_020C7230  [arm]  addr=0x020C7230 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7230:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C7230 f0412de9
    mov      r8, r0                   @ 020C7234 0080a0e1
    mov      r7, r1                   @ 020C7238 0170a0e1
    mvn      r5, #0                   @ 020C723C 0050e0e3
    mov      r4, #0                   @ 020C7240 0040a0e3

@ ======================================================================
@ sub_020C7244  [arm]  addr=0x020C7244 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F38, sub_020C7244
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7244:
    .arm
    lsl      r6, r4, #2               @ 020C7244 0461a0e1
    mov      r0, r6                   @ 020C7248 0600a0e1
    bl       sub_020E0F38             @ 020C724C 396700eb
    cmp      r8, r0                   @ 020C7250 000058e1
    bne      loc_020C7278             @ 020C7254 0700001a
    add      r0, r6, #1               @ 020C7258 010086e2
    bl       sub_020E0F38             @ 020C725C 356700eb
    strh     r0, [r7]                 @ 020C7260 b000c7e1
    add      r0, r6, #2               @ 020C7264 020086e2
    bl       sub_020E0F38             @ 020C7268 326700eb
    strh     r0, [r7, #2]             @ 020C726C b200c7e1
    mov      r5, #0                   @ 020C7270 0050a0e3
    b        loc_020C728C             @ 020C7274 040000ea
loc_020C7278:
    add      r0, r4, #1               @ 020C7278 010084e2
    lsl      r0, r0, #0x10            @ 020C727C 0008a0e1
    asr      r4, r0, #0x10            @ 020C7280 4048a0e1
    cmp      r4, #0x21                @ 020C7284 210054e3
    blt      sub_020C7244             @ 020C7288 edffffba
loc_020C728C:
    mov      r0, r5                   @ 020C728C 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C7290 f081bde8

@ ======================================================================
@ sub_020C7294  [arm]  addr=0x020C7294 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C73B4, sub_020AD508, sub_020C735C, sub_020AD5A4
@   - Called from 6 known site(s)
@ ======================================================================
sub_020C7294:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C7294 f84f2de9
    sub      sp, sp, #0x20            @ 020C7298 20d04de2
    movs     sl, r1                   @ 020C729C 01a0b0e1
    mov      r6, r0                   @ 020C72A0 0060a0e1
    str      r2, [sp]                 @ 020C72A4 00208de5
    moveq    r5, #0                   @ 020C72A8 0050a003
    moveq    fp, #0x18                @ 020C72AC 18b0a003
    beq      loc_020C7310             @ 020C72B0 1600000a
    cmp      sl, #1                   @ 020C72B4 01005ae3
    moveq    r5, #0x18                @ 020C72B8 1850a003
    moveq    fp, #0x84                @ 020C72BC 84b0a003
    beq      loc_020C7310             @ 020C72C0 1200000a
    cmp      sl, #2                   @ 020C72C4 02005ae3
    moveq    r5, #0x9c                @ 020C72C8 9c50a003
    moveq    fp, #0x46                @ 020C72CC 46b0a003
    beq      loc_020C7310             @ 020C72D0 0e00000a
    cmp      sl, #3                   @ 020C72D4 03005ae3
    moveq    r5, #0xe2                @ 020C72D8 e250a003
    moveq    fp, #0x3c                @ 020C72DC 3cb0a003
    beq      loc_020C7310             @ 020C72E0 0a00000a
    cmp      sl, #4                   @ 020C72E4 04005ae3
    ldreq    r5, [pc, #0x324]         @ 020C72E8 24539f05
    moveq    fp, #0xfd                @ 020C72EC fdb0a003
    beq      loc_020C7310             @ 020C72F0 0600000a
    cmp      sl, #5                   @ 020C72F4 05005ae3
    ldreq    r5, [pc, #0x318]         @ 020C72F8 18539f05
    moveq    fp, #0xfd                @ 020C72FC fdb0a003
    beq      loc_020C7310             @ 020C7300 0200000a
    cmp      sl, #6                   @ 020C7304 06005ae3
    moveq    r5, #0x318               @ 020C7308 c65fa003
    moveq    fp, #0xa1                @ 020C730C a1b0a003
loc_020C7310:
    mov      r0, #0                   @ 020C7310 0000a0e3
    cmp      sl, #4                   @ 020C7314 04005ae3
    str      r0, [sp, #0x18]          @ 020C7318 18008de5
    bne      loc_020C7374             @ 020C731C 1400001a
    ldr      r4, [sp, #0x18]          @ 020C7320 18409de5
    cmp      fp, #0                   @ 020C7324 00005be3
    ble      sub_020C73B4             @ 020C7328 210000da
loc_020C732C:
    add      r0, r5, r4               @ 020C732C 040085e0
    bl       sub_020AD508             @ 020C7330 7498ffeb
    cmp      r0, #0                   @ 020C7334 000050e3
    ble      sub_020C735C             @ 020C7338 070000da
    add      r0, r5, r4               @ 020C733C 040085e0
    bl       sub_020AD5A4             @ 020C7340 9798ffeb
    cmp      r0, #0                   @ 020C7344 000050e3
    ldreq    r0, [sp, #0x18]          @ 020C7348 18009d05
    addeq    r0, r0, #1               @ 020C734C 01008002
    lsleq    r0, r0, #0x10            @ 020C7350 0008a001
    asreq    r0, r0, #0x10            @ 020C7354 4008a001
    streq    r0, [sp, #0x18]          @ 020C7358 18008d05

@ ======================================================================
@ sub_020C735C  [arm]  addr=0x020C735C size=0x58  category=unknown
@   - Contains a loop
@   - Calls: sub_020C73B4, sub_020AD3BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C735C:
    .arm
    add      r0, r4, #1               @ 020C735C 010084e2
    lsl      r0, r0, #0x10            @ 020C7360 0008a0e1
    cmp      fp, r0, asr #16          @ 020C7364 40085be1
    asr      r4, r0, #0x10            @ 020C7368 4048a0e1
    bgt      loc_020C732C             @ 020C736C eeffffca
    b        sub_020C73B4             @ 020C7370 0f0000ea
loc_020C7374:
    ldr      r4, [sp, #0x18]          @ 020C7374 18409de5
    cmp      fp, #0                   @ 020C7378 00005be3
    ble      sub_020C73B4             @ 020C737C 0c0000da
loc_020C7380:
    add      r0, r5, r4               @ 020C7380 040085e0
    bl       sub_020AD3BC             @ 020C7384 0c98ffeb
    cmp      r0, #0                   @ 020C7388 000050e3
    ldrne    r0, [sp, #0x18]          @ 020C738C 18009d15
    addne    r0, r0, #1               @ 020C7390 01008012
    lslne    r0, r0, #0x10            @ 020C7394 0008a011
    asrne    r0, r0, #0x10            @ 020C7398 4008a011
    strne    r0, [sp, #0x18]          @ 020C739C 18008d15
    add      r0, r4, #1               @ 020C73A0 010084e2
    lsl      r0, r0, #0x10            @ 020C73A4 0008a0e1
    cmp      fp, r0, asr #16          @ 020C73A8 40085be1
    asr      r4, r0, #0x10            @ 020C73AC 4048a0e1
    bgt      loc_020C7380             @ 020C73B0 f2ffffca

@ ======================================================================
@ sub_020C73B4  [arm]  addr=0x020C73B4 size=0xCC  category=unknown
@   - Uses multiply instructions
@   - Calls: heap_alloc, alloc_count_inc, sub_020C7608, sub_020AD508, sub_020C7480, sub_020AD5A4, sub_020AD3BC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C73B4:
    .arm
    ldr      r0, [sp, #0x18]          @ 020C73B4 18009de5
    cmp      r0, #0                   @ 020C73B8 000050e3
    beq      sub_020C7608             @ 020C73BC 9100000a
    mov      r1, #0x1c                @ 020C73C0 1c10a0e3
    mul      r1, r0, r1               @ 020C73C4 900101e0
    ldr      r0, [pc, #0x24c]         @ 020C73C8 4c029fe5
    mov      r2, #4                   @ 020C73CC 0420a0e3
    ldr      r0, [r0]                 @ 020C73D0 000090e5
    bl       heap_alloc               @ 020C73D4 bc84fdeb
    str      r0, [sp, #0xc]           @ 020C73D8 0c008de5
    cmp      r0, #0                   @ 020C73DC 000050e3
    beq      loc_020C73E8             @ 020C73E0 0000000a
    bl       alloc_count_inc          @ 020C73E4 4bcbfeeb
loc_020C73E8:
    ldr      r1, [r6, #0x8c]          @ 020C73E8 8c1096e5
    mov      r8, #0                   @ 020C73EC 0080a0e3
    ldr      r0, [sp, #0xc]           @ 020C73F0 0c009de5
    str      r8, [sp, #0x14]          @ 020C73F4 14808de5
    str      r0, [r1, #0x1c4]         @ 020C73F8 c40181e5
    cmp      fp, #0                   @ 020C73FC 00005be3
    ble      sub_020C7608             @ 020C7400 800000da
    sub      r0, sl, #1               @ 020C7404 01004ae2
    sub      r1, sl, #4               @ 020C7408 04104ae2
    lsl      r0, r0, #0x10            @ 020C740C 0008a0e1
    lsl      r1, r1, #0x10            @ 020C7410 0118a0e1
    asr      r0, r0, #0x10            @ 020C7414 4008a0e1
    asr      r1, r1, #0x10            @ 020C7418 4118a0e1
    lsl      r0, r0, #0x10            @ 020C741C 0008a0e1
    lsr      r0, r0, #0x10            @ 020C7420 2008a0e1
    lsl      r1, r1, #0x10            @ 020C7424 0118a0e1
    str      r0, [sp, #8]             @ 020C7428 08008de5
    lsr      r0, r1, #0x10            @ 020C742C 2108a0e1
    str      r0, [sp, #4]             @ 020C7430 04008de5
    mvn      r0, #0                   @ 020C7434 0000e0e3
    str      r0, [sp, #0x1c]          @ 020C7438 1c008de5
loc_020C743C:
    add      r6, r5, r8               @ 020C743C 086085e0
    cmp      sl, #4                   @ 020C7440 04005ae3
    mov      r4, #0                   @ 020C7444 0040a0e3
    mov      r0, r6                   @ 020C7448 0600a0e1
    bne      loc_020C7474             @ 020C744C 0800001a
    bl       sub_020AD508             @ 020C7450 2c98ffeb
    mov      sb, r0                   @ 020C7454 0090a0e1
    cmp      sb, #0                   @ 020C7458 000059e3
    ble      sub_020C7480             @ 020C745C 070000da
    mov      r0, r6                   @ 020C7460 0600a0e1
    bl       sub_020AD5A4             @ 020C7464 4e98ffeb
    cmp      r0, #0                   @ 020C7468 000050e3
    moveq    r4, #1                   @ 020C746C 0140a003
    b        sub_020C7480             @ 020C7470 020000ea
loc_020C7474:
    bl       sub_020AD3BC             @ 020C7474 d097ffeb
    movs     sb, r0                   @ 020C7478 0090b0e1
    movne    r4, #1                   @ 020C747C 0140a013

@ ======================================================================
@ sub_020C7480  [arm]  addr=0x020C7480 size=0x188  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AC8E4, sub_02106474, sub_020E9CAC, sub_020AD49C, species_get_info, sub_020C7620, sub_020C8BAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7480:
    .arm
    cmp      r4, #1                   @ 020C7480 010054e3
    bne      loc_020C75F4             @ 020C7484 5a00001a
    ldr      r1, [sp, #0x14]          @ 020C7488 14109de5
    mov      r0, #0x1c                @ 020C748C 1c00a0e3
    mul      r2, r1, r0               @ 020C7490 910002e0
    ldr      r0, [sp, #0xc]           @ 020C7494 0c009de5
    strh     r6, [r0, r2]             @ 020C7498 b26080e1
    add      r7, r0, r2               @ 020C749C 027080e0
    strh     sb, [r7, #2]             @ 020C74A0 b290c7e1
    mov      r0, #0                   @ 020C74A4 0000a0e3
    strh     r0, [r7, #4]             @ 020C74A8 b400c7e1
    strh     r0, [r7, #6]             @ 020C74AC b600c7e1
    strh     r0, [r7, #8]             @ 020C74B0 b800c7e1
    strh     r0, [r7, #0xa]           @ 020C74B4 ba00c7e1
    mov      r0, r6                   @ 020C74B8 0600a0e1
    bl       sub_020AC8E4             @ 020C74BC 0895ffeb
    mov      r4, r0                   @ 020C74C0 0040a0e1
    ldrsh    r0, [r4, #4]             @ 020C74C4 f400d4e1
    bl       sub_02106474             @ 020C74C8 e9fb00eb
    add      r1, r7, #0xe             @ 020C74CC 0e1087e2
    mov      r2, #0xe                 @ 020C74D0 0e20a0e3
    bl       sub_020E9CAC             @ 020C74D4 f48900eb
    ldr      r0, [sp, #8]             @ 020C74D8 08009de5
    cmp      r0, #1                   @ 020C74DC 010050e3
    bhi      loc_020C7598             @ 020C74E0 2c00008a
    mov      r0, r6                   @ 020C74E4 0600a0e1
    bl       sub_020AD49C             @ 020C74E8 eb97ffeb
    lsl      r0, r0, #0x10            @ 020C74EC 0008a0e1
    sub      r0, sb, r0, asr #16      @ 020C74F0 400849e0
    lsl      r0, r0, #0x10            @ 020C74F4 0008a0e1
    asrs     r0, r0, #0x10            @ 020C74F8 4008b0e1
    movmi    r0, #0                   @ 020C74FC 0000a043
    strh     r0, [r7, #4]             @ 020C7500 b400c7e1
    ldr      r1, [sp]                 @ 020C7504 00109de5
    ldr      r0, [sp, #0x1c]          @ 020C7508 1c009de5
    cmp      r1, r0                   @ 020C750C 000051e1
    beq      loc_020C7558             @ 020C7510 1000000a
    mov      r0, r1                   @ 020C7514 0100a0e1
    bl       species_get_info         @ 020C7518 ae94ffeb
    ldr      r0, [r0]                 @ 020C751C 000090e5
    lsl      r1, r6, #0x10            @ 020C7520 0618a0e1
    ldrsb    r0, [r0, #3]             @ 020C7524 d300d0e1
    str      r0, [sp, #0x10]          @ 020C7528 10008de5
    asr      r0, r1, #0x10            @ 020C752C 4108a0e1
    bl       sub_020AC8E4             @ 020C7530 eb94ffeb
    mov      r4, r0                   @ 020C7534 0040a0e1
    ldr      r0, [r4, #0xc]           @ 020C7538 0c0094e5
    mov      r1, #1                   @ 020C753C 0110a0e3
    ldrh     r2, [r0, #2]             @ 020C7540 b220d0e1
    ldr      r0, [sp, #0x10]          @ 020C7544 10009de5
    tst      r2, r1, lsl r0           @ 020C7548 110012e1
    ldrheq   r0, [r7, #6]             @ 020C754C b600d701
    orreq    r0, r0, #1               @ 020C7550 01008003
    strheq   r0, [r7, #6]             @ 020C7554 b600c701
loc_020C7558:
    cmp      sl, #1                   @ 020C7558 01005ae3
    ldr      r0, [r4, #0xc]           @ 020C755C 0c0094e5
    ldrh     r0, [r0]                 @ 020C7560 b000d0e1
    strh     r0, [r7, #8]             @ 020C7564 b800c7e1
    bne      loc_020C7578             @ 020C7568 0200001a
    ldr      r0, [r4, #0xc]           @ 020C756C 0c0094e5
    ldrh     r0, [r0, #4]             @ 020C7570 b400d0e1
    b        loc_020C7588             @ 020C7574 030000ea
loc_020C7578:
    cmp      sl, #2                   @ 020C7578 02005ae3
    bne      loc_020C7598             @ 020C757C 0500001a
    ldr      r0, [r4, #0xc]           @ 020C7580 0c0094e5
    ldrh     r0, [r0, #6]             @ 020C7584 b600d0e1
loc_020C7588:
    strh     r0, [r7, #0xa]           @ 020C7588 ba00c7e1
    ldr      r0, [r4, #0xc]           @ 020C758C 0c0094e5
    ldrh     r0, [r0, #0xc]           @ 020C7590 bc00d0e1
    strh     r0, [r7, #0xc]           @ 020C7594 bc00c7e1
loc_020C7598:
    ldr      r0, [sp, #4]             @ 020C7598 04009de5
    cmp      r0, #1                   @ 020C759C 010050e3
    bhi      loc_020C75B8             @ 020C75A0 0400008a
    mov      r0, sl                   @ 020C75A4 0a00a0e1
    lsl      r1, r6, #0x10            @ 020C75A8 0618a0e1
    asr      r1, r1, #0x10            @ 020C75AC 4118a0e1
    bl       sub_020C7620             @ 020C75B0 1a0000eb
    strh     r0, [r7, #6]             @ 020C75B4 b600c7e1
loc_020C75B8:
    cmp      sl, #3                   @ 020C75B8 03005ae3
    bne      loc_020C75E0             @ 020C75BC 0700001a
    lsl      r0, r6, #0x10            @ 020C75C0 0608a0e1
    asr      r0, r0, #0x10            @ 020C75C4 4008a0e1
    bl       sub_020C8BAC             @ 020C75C8 770500eb
    sub      r0, sb, r0               @ 020C75CC 000049e0
    lsl      r0, r0, #0x10            @ 020C75D0 0008a0e1
    asrs     r0, r0, #0x10            @ 020C75D4 4008b0e1
    movmi    r0, #0                   @ 020C75D8 0000a043
    strh     r0, [r7, #4]             @ 020C75DC b400c7e1
loc_020C75E0:
    ldr      r0, [sp, #0x14]          @ 020C75E0 14009de5
    add      r0, r0, #1               @ 020C75E4 010080e2
    lsl      r0, r0, #0x10            @ 020C75E8 0008a0e1
    asr      r0, r0, #0x10            @ 020C75EC 4008a0e1
    str      r0, [sp, #0x14]          @ 020C75F0 14008de5
loc_020C75F4:
    add      r0, r8, #1               @ 020C75F4 010088e2
    lsl      r0, r0, #0x10            @ 020C75F8 0008a0e1
    cmp      fp, r0, asr #16          @ 020C75FC 40085be1
    asr      r8, r0, #0x10            @ 020C7600 4088a0e1
    bgt      loc_020C743C             @ 020C7604 8cffffca

@ ======================================================================
@ sub_020C7608  [arm]  addr=0x020C7608 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7608:
    .arm
    ldr      r0, [sp, #0x18]          @ 020C7608 18009de5
    add      sp, sp, #0x20            @ 020C760C 20d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C7610 f88fbde8
    .word    0x0000011E          @ 020C7614
    .word    0x0000021B          @ 020C7618
    .word    0x02173614          @ 020C761C

@ ======================================================================
@ sub_020C7620  [arm]  addr=0x020C7620 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CE1C, sub_0210CD64, sub_020AC8E4, sub_020AD5A4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C7620:
    .arm
    push     {r3, r4, r5, lr}         @ 020C7620 38402de9
    mov      r4, r1                   @ 020C7624 0140a0e1
    cmp      r0, #5                   @ 020C7628 050050e3
    mov      r5, #0                   @ 020C762C 0050a0e3
    bne      loc_020C7670             @ 020C7630 0e00001a
    mov      r0, r4                   @ 020C7634 0400a0e1
    bl       sub_0210CE1C             @ 020C7638 f71501eb
    cmp      r0, #1                   @ 020C763C 010050e3
    bne      loc_020C7668             @ 020C7640 0800001a
    mov      r0, r4                   @ 020C7644 0400a0e1
    bl       sub_0210CD64             @ 020C7648 c51501eb
    mov      r4, r0                   @ 020C764C 0040a0e1
    bl       sub_020AC8E4             @ 020C7650 a394ffeb
    ldr      r0, [r0, #0xc]           @ 020C7654 0c0090e5
    ldrsh    r0, [r0]                 @ 020C7658 f000d0e1
    cmp      r0, #1                   @ 020C765C 010050e3
    bne      loc_020C76A0             @ 020C7660 0e00001a
    b        loc_020C7690             @ 020C7664 090000ea
loc_020C7668:
    orr      r5, r5, #2               @ 020C7668 025085e3
    b        loc_020C76A0             @ 020C766C 0b0000ea
loc_020C7670:
    cmp      r0, #4                   @ 020C7670 040050e3
    bne      loc_020C76A0             @ 020C7674 0900001a
    mov      r0, r4                   @ 020C7678 0400a0e1
    bl       sub_020AC8E4             @ 020C767C 9894ffeb
    ldr      r0, [r0, #0xc]           @ 020C7680 0c0090e5
    ldrsh    r0, [r0]                 @ 020C7684 f000d0e1
    cmp      r0, #1                   @ 020C7688 010050e3
    bne      loc_020C76A0             @ 020C768C 0300001a
loc_020C7690:
    mov      r0, r4                   @ 020C7690 0400a0e1
    bl       sub_020AD5A4             @ 020C7694 c297ffeb
    cmp      r0, #1                   @ 020C7698 010050e3
    orrne    r5, r5, #4               @ 020C769C 04508513
loc_020C76A0:
    mov      r0, r5                   @ 020C76A0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020C76A4 3880bde8

@ ======================================================================
@ sub_020C76A8  [arm]  addr=0x020C76A8 size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: sub_020C7754, sub_020AD3BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C76A8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C76A8 f8402de9
    cmp      r1, #0                   @ 020C76AC 000051e3
    moveq    r5, #0                   @ 020C76B0 0050a003
    moveq    r4, #0x18                @ 020C76B4 1840a003
    beq      loc_020C7718             @ 020C76B8 1600000a
    cmp      r1, #1                   @ 020C76BC 010051e3
    moveq    r5, #0x18                @ 020C76C0 1850a003
    moveq    r4, #0x84                @ 020C76C4 8440a003
    beq      loc_020C7718             @ 020C76C8 1200000a
    cmp      r1, #2                   @ 020C76CC 020051e3
    moveq    r5, #0x9c                @ 020C76D0 9c50a003
    moveq    r4, #0x46                @ 020C76D4 4640a003
    beq      loc_020C7718             @ 020C76D8 0e00000a
    cmp      r1, #3                   @ 020C76DC 030051e3
    moveq    r5, #0xe2                @ 020C76E0 e250a003
    moveq    r4, #0x3c                @ 020C76E4 3c40a003
    beq      loc_020C7718             @ 020C76E8 0a00000a
    cmp      r1, #4                   @ 020C76EC 040051e3
    ldreq    r5, [pc, #0x64]          @ 020C76F0 64509f05
    moveq    r4, #0                   @ 020C76F4 0040a003
    beq      loc_020C7718             @ 020C76F8 0600000a
    cmp      r1, #5                   @ 020C76FC 050051e3
    ldreq    r5, [pc, #0x58]          @ 020C7700 58509f05
    moveq    r4, #0xfd                @ 020C7704 fd40a003
    beq      loc_020C7718             @ 020C7708 0200000a
    cmp      r1, #6                   @ 020C770C 060051e3
    moveq    r5, #0x318               @ 020C7710 c65fa003
    moveq    r4, #0xa1                @ 020C7714 a140a003
loc_020C7718:
    mov      r7, #0                   @ 020C7718 0070a0e3
    mov      r6, r7                   @ 020C771C 0760a0e1
    cmp      r4, #0                   @ 020C7720 000054e3
    ble      sub_020C7754             @ 020C7724 0a0000da
loc_020C7728:
    add      r0, r5, r6               @ 020C7728 060085e0
    bl       sub_020AD3BC             @ 020C772C 2297ffeb
    cmp      r0, #0                   @ 020C7730 000050e3
    addne    r0, r7, #1               @ 020C7734 01008712
    lslne    r0, r0, #0x10            @ 020C7738 0008a011
    asrne    r7, r0, #0x10            @ 020C773C 4078a011
    add      r0, r6, #1               @ 020C7740 010086e2
    lsl      r0, r0, #0x10            @ 020C7744 0008a0e1
    cmp      r4, r0, asr #16          @ 020C7748 400854e1
    asr      r6, r0, #0x10            @ 020C774C 4068a0e1
    bgt      loc_020C7728             @ 020C7750 f4ffffca

@ ======================================================================
@ sub_020C7754  [arm]  addr=0x020C7754 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7754:
    .arm
    mov      r0, r7                   @ 020C7754 0700a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C7758 f880bde8
    .word    0x0000011E          @ 020C775C
    .word    0x0000021B          @ 020C7760

@ ======================================================================
@ sub_020C7764  [arm]  addr=0x020C7764 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C7764:
    .arm
    ldrsh    r1, [r1]                 @ 020C7764 f010d1e1
    ldrsh    r0, [r0]                 @ 020C7768 f000d0e1
    cmp      r0, r1                   @ 020C776C 010050e1
    movlt    r0, #1                   @ 020C7770 0100a0b3
    bxlt     lr                       @ 020C7774 1eff2fb1
    movgt    r0, #1                   @ 020C7778 0100a0c3
    movle    r0, #0                   @ 020C777C 0000a0d3
    rsb      r0, r0, #0               @ 020C7780 000060e2
    bx       lr                       @ 020C7784 1eff2fe1

@ ======================================================================
@ sub_020C7788  [arm]  addr=0x020C7788 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7788:
    .arm
    ldr      ip, [pc, #8]             @ 020C7788 08c09fe5 | func pointer
    add      r0, r0, #0xe             @ 020C778C 0e0080e2
    add      r1, r1, #0xe             @ 020C7790 0e1081e2
    bx       ip                       @ 020C7794 1cff2fe1
    .word    0x020CABAC          @ 020C7798 | func pointer -> strlen_020CABAC

@ ======================================================================
@ sub_020C779C  [arm]  addr=0x020C779C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C779C:
    .arm
    ldrsh    r1, [r1, #0xa]           @ 020C779C fa10d1e1
    ldrsh    r0, [r0, #0xa]           @ 020C77A0 fa00d0e1
    cmp      r0, r1                   @ 020C77A4 010050e1
    movlt    r0, #1                   @ 020C77A8 0100a0b3
    bxlt     lr                       @ 020C77AC 1eff2fb1
    movgt    r0, #1                   @ 020C77B0 0100a0c3
    movle    r0, #0                   @ 020C77B4 0000a0d3
    rsb      r0, r0, #0               @ 020C77B8 000060e2
    bx       lr                       @ 020C77BC 1eff2fe1

@ ======================================================================
@ sub_020C77C0  [arm]  addr=0x020C77C0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C77C0:
    .arm
    ldrsh    r1, [r1, #0xc]           @ 020C77C0 fc10d1e1
    ldrsh    r0, [r0, #0xc]           @ 020C77C4 fc00d0e1
    cmp      r0, r1                   @ 020C77C8 010050e1
    movlt    r0, #1                   @ 020C77CC 0100a0b3
    bxlt     lr                       @ 020C77D0 1eff2fb1
    movgt    r0, #1                   @ 020C77D4 0100a0c3
    movle    r0, #0                   @ 020C77D8 0000a0d3
    rsb      r0, r0, #0               @ 020C77DC 000060e2
    bx       lr                       @ 020C77E0 1eff2fe1

@ ======================================================================
@ sub_020C77E4  [arm]  addr=0x020C77E4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C779C, sub_020C77C0, sub_020C7788
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C77E4:
    .arm
    push     {r3, r4, r5, lr}         @ 020C77E4 38402de9
    mov      r5, r0                   @ 020C77E8 0050a0e1
    mov      r4, r1                   @ 020C77EC 0140a0e1
    ldrsh    r3, [r4, #8]             @ 020C77F0 f830d4e1
    ldrsh    r2, [r5, #8]             @ 020C77F4 f820d5e1
    cmp      r2, r3                   @ 020C77F8 030052e1
    movgt    r0, #1                   @ 020C77FC 0100a0c3
    popgt    {r3, r4, r5, pc}         @ 020C7800 3880bdc8
    mvnlt    r0, #0                   @ 020C7804 0000e0b3
    poplt    {r3, r4, r5, pc}         @ 020C7808 3880bdb8
    bl       sub_020C779C             @ 020C780C e2ffffeb
    cmp      r0, #0                   @ 020C7810 000050e3
    popne    {r3, r4, r5, pc}         @ 020C7814 3880bd18
    mov      r0, r5                   @ 020C7818 0500a0e1
    mov      r1, r4                   @ 020C781C 0410a0e1
    bl       sub_020C77C0             @ 020C7820 e6ffffeb
    cmp      r0, #0                   @ 020C7824 000050e3
    popne    {r3, r4, r5, pc}         @ 020C7828 3880bd18
    mov      r0, r5                   @ 020C782C 0500a0e1
    mov      r1, r4                   @ 020C7830 0410a0e1
    bl       sub_020C7788             @ 020C7834 d3ffffeb
    pop      {r3, r4, r5, pc}         @ 020C7838 3880bde8

@ ======================================================================
@ sub_020C783C  [arm]  addr=0x020C783C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C779C, sub_020C7764
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C783C:
    .arm
    push     {r3, r4, r5, lr}         @ 020C783C 38402de9
    mov      r5, r0                   @ 020C7840 0050a0e1
    mov      r4, r1                   @ 020C7844 0140a0e1
    bl       sub_020C779C             @ 020C7848 d3ffffeb
    cmp      r0, #0                   @ 020C784C 000050e3
    popne    {r3, r4, r5, pc}         @ 020C7850 3880bd18
    mov      r0, r5                   @ 020C7854 0500a0e1
    mov      r1, r4                   @ 020C7858 0410a0e1
    bl       sub_020C7764             @ 020C785C c0ffffeb
    pop      {r3, r4, r5, pc}         @ 020C7860 3880bde8

@ ======================================================================
@ sub_020C7864  [arm]  addr=0x020C7864 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C779C, sub_020C77C0, sub_020C7764
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C7864:
    .arm
    push     {r3, r4, r5, lr}         @ 020C7864 38402de9
    mov      r5, r0                   @ 020C7868 0050a0e1
    mov      r4, r1                   @ 020C786C 0140a0e1
    bl       sub_020C779C             @ 020C7870 c9ffffeb
    cmp      r0, #0                   @ 020C7874 000050e3
    popne    {r3, r4, r5, pc}         @ 020C7878 3880bd18
    mov      r0, r5                   @ 020C787C 0500a0e1
    mov      r1, r4                   @ 020C7880 0410a0e1
    bl       sub_020C77C0             @ 020C7884 cdffffeb
    cmp      r0, #0                   @ 020C7888 000050e3
    popne    {r3, r4, r5, pc}         @ 020C788C 3880bd18
    mov      r0, r5                   @ 020C7890 0500a0e1
    mov      r1, r4                   @ 020C7894 0410a0e1
    bl       sub_020C7764             @ 020C7898 b1ffffeb
    pop      {r3, r4, r5, pc}         @ 020C789C 3880bde8

@ ======================================================================
@ sub_020C78A0  [arm]  addr=0x020C78A0 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_0201A5E8, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C78A0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C78A0 f8402de9
    mov      r6, r1                   @ 020C78A4 0160a0e1
    mov      r1, r6                   @ 020C78A8 0610a0e1
    mov      r7, r0                   @ 020C78AC 0070a0e1
    mov      r5, r2                   @ 020C78B0 0250a0e1
    clz      r1, r1                   @ 020C78B4 111f6fe1
    rsb      r0, r1, #0x1f            @ 020C78B8 1f0061e2
    cmp      r0, #0                   @ 020C78BC 000050e3
    bgt      loc_020C78CC             @ 020C78C0 010000ca
    mov      r1, #4                   @ 020C78C4 0410a0e3
    b        loc_020C78E4             @ 020C78C8 050000ea
loc_020C78CC:
    mov      r0, r6                   @ 020C78CC 0600a0e1
    clz      r0, r0                   @ 020C78D0 100f6fe1
    rsb      r0, r0, #0x1f            @ 020C78D4 1f0060e2
    add      r0, r0, #1               @ 020C78D8 010080e2
    lsl      r0, r0, #2               @ 020C78DC 0001a0e1
    lsl      r1, r0, #1               @ 020C78E0 8010a0e1
loc_020C78E4:
    ldr      r0, [pc, #0xa0]          @ 020C78E4 a0009fe5
    mov      r2, #4                   @ 020C78E8 0420a0e3
    ldr      r0, [r0]                 @ 020C78EC 000090e5
    bl       heap_alloc               @ 020C78F0 7583fdeb
    movs     r4, r0                   @ 020C78F4 0040b0e1
    beq      loc_020C7900             @ 020C78F8 0000000a
    bl       alloc_count_inc          @ 020C78FC 05cafeeb
loc_020C7900:
    cmp      r5, #2                   @ 020C7900 020055e3
    bne      loc_020C7918             @ 020C7904 0300001a
    str      r4, [sp]                 @ 020C7908 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C790C 8c0097e5
    ldr      r3, [pc, #0x78]          @ 020C7910 78309fe5 | func pointer
    b        loc_020C795C             @ 020C7914 100000ea
loc_020C7918:
    cmp      r5, #1                   @ 020C7918 010055e3
    bne      loc_020C7930             @ 020C791C 0300001a
    str      r4, [sp]                 @ 020C7920 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C7924 8c0097e5
    ldr      r3, [pc, #0x64]          @ 020C7928 64309fe5 | func pointer
    b        loc_020C795C             @ 020C792C 0a0000ea
loc_020C7930:
    cmp      r5, #3                   @ 020C7930 030055e3
    bne      loc_020C7948             @ 020C7934 0300001a
    str      r4, [sp]                 @ 020C7938 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C793C 8c0097e5
    ldr      r3, [pc, #0x50]          @ 020C7940 50309fe5 | func pointer
    b        loc_020C795C             @ 020C7944 040000ea
loc_020C7948:
    cmp      r5, #4                   @ 020C7948 040055e3
    bne      loc_020C796C             @ 020C794C 0600001a
    str      r4, [sp]                 @ 020C7950 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C7954 8c0097e5
    ldr      r3, [pc, #0x3c]          @ 020C7958 3c309fe5 | func pointer
loc_020C795C:
    ldr      r0, [r0, #0x1c4]         @ 020C795C c40190e5
    mov      r1, r6                   @ 020C7960 0610a0e1
    mov      r2, #0x1c                @ 020C7964 1c20a0e3
    bl       sub_0201A5E8             @ 020C7968 1e4bfdeb
loc_020C796C:
    cmp      r4, #0                   @ 020C796C 000054e3
    beq      loc_020C7978             @ 020C7970 0000000a
    bl       alloc_count_dec          @ 020C7974 edc9feeb
loc_020C7978:
    ldr      r0, [pc, #0xc]           @ 020C7978 0c009fe5
    mov      r1, r4                   @ 020C797C 0410a0e1
    ldr      r0, [r0]                 @ 020C7980 000090e5
    bl       heap_free                @ 020C7984 5c83fdeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020C7988 f880bde8
    .word    0x02173614          @ 020C798C
    .word    0x020C77E4          @ 020C7990 | func pointer -> sub_020C77E4
    .word    0x020C7788          @ 020C7994 | func pointer -> sub_020C7788
    .word    0x020C783C          @ 020C7998 | func pointer -> sub_020C783C
    .word    0x020C7864          @ 020C799C | func pointer -> sub_020C7864

@ ======================================================================
@ sub_020C79A0  [arm]  addr=0x020C79A0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C79A0:
    .arm
    ldr      r3, [r0, #0x8c]          @ 020C79A0 8c3090e5
    mov      r2, r1                   @ 020C79A4 0120a0e1
    add      r1, r3, #0x200           @ 020C79A8 021c83e2
    ldrsh    r1, [r1, #0x10]          @ 020C79AC f011d1e1
    ldr      ip, [pc]                 @ 020C79B0 00c09fe5 | func pointer
    bx       ip                       @ 020C79B4 1cff2fe1
    .word    0x020C78A0          @ 020C79B8 | func pointer -> sub_020C78A0

@ ======================================================================
@ sub_020C79BC  [arm]  addr=0x020C79BC size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C79BC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C79BC f04f2de9
    sub      sp, sp, #0xc             @ 020C79C0 0cd04de2
    ldrsh    r4, [r1, #0x4e]          @ 020C79C4 fe44d1e1
    ldrsh    r3, [r1, #0x50]          @ 020C79C8 f035d1e1
    ldrsh    r1, [r1, #0xc]           @ 020C79CC fc10d1e1
    mov      r7, r0                   @ 020C79D0 0070a0e1
    str      r2, [sp]                 @ 020C79D4 00208de5
    str      r1, [sp, #4]             @ 020C79D8 04108de5
    strh     r4, [sp, #8]             @ 020C79DC b840cde1
    strh     r3, [sp, #0xa]           @ 020C79E0 ba30cde1
    mov      r8, #0                   @ 020C79E4 0080a0e3

@ ======================================================================
@ sub_020C79E8  [arm]  addr=0x020C79E8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C7294, sub_020C7A3C, sub_020C79A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C79E8:
    .arm
    add      r0, r8, #1               @ 020C79E8 010088e2
    lsl      r1, r0, #0x10            @ 020C79EC 0018a0e1
    mvn      r5, #0x62                @ 020C79F0 6250e0e3
    ldr      r2, [sp, #4]             @ 020C79F4 04209de5
    mov      r0, r7                   @ 020C79F8 0700a0e1
    asr      r1, r1, #0x10            @ 020C79FC 4118a0e1
    add      r6, r5, #0x62            @ 020C7A00 626085e2
    bl       sub_020C7294             @ 020C7A04 22feffeb
    mov      r4, r0                   @ 020C7A08 0040a0e1
    ldr      r1, [r7, #0x8c]          @ 020C7A0C 8c1097e5
    cmp      r4, #1                   @ 020C7A10 010054e3
    add      r0, r1, #0x200           @ 020C7A14 020c81e2
    strh     r4, [r0, #0x10]          @ 020C7A18 b041c0e1
    ble      sub_020C7A3C             @ 020C7A1C 060000da
    cmp      r8, #0                   @ 020C7A20 000058e3
    mov      r0, r7                   @ 020C7A24 0700a0e1
    bne      loc_020C7A34             @ 020C7A28 0100001a
    mov      r1, #3                   @ 020C7A2C 0310a0e3
    b        loc_020C7A38             @ 020C7A30 000000ea
loc_020C7A34:
    mov      r1, #4                   @ 020C7A34 0410a0e3
loc_020C7A38:
    bl       sub_020C79A0             @ 020C7A38 d8ffffeb

@ ======================================================================
@ sub_020C7A3C  [arm]  addr=0x020C7A3C size=0x98  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020C7AD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7A3C:
    .arm
    ldr      r1, [r7, #0x8c]          @ 020C7A3C 8c1097e5
    mov      r2, #0                   @ 020C7A40 0020a0e3
    mov      r0, r2                   @ 020C7A44 0200a0e1
    cmp      r4, #0                   @ 020C7A48 000054e3
    ldr      r3, [r1, #0x1c4]         @ 020C7A4C c43191e5
    ble      sub_020C7AD4             @ 020C7A50 1f0000da
    add      r1, sp, #8               @ 020C7A54 08108de2
    lsl      sb, r8, #1               @ 020C7A58 8890a0e1
    ldrsh    ip, [r1, sb]             @ 020C7A5C f9c091e1
    mov      fp, r2                   @ 020C7A60 02b0a0e1
    mov      sb, #0x1c                @ 020C7A64 1c90a0e3
loc_020C7A68:
    mul      sl, r0, sb               @ 020C7A68 90090ae0
    add      lr, r3, sl               @ 020C7A6C 0ae083e0
    ldrsh    sl, [r3, sl]             @ 020C7A70 faa093e1
    mov      r1, fp                   @ 020C7A74 0b10a0e1
    cmp      sl, ip                   @ 020C7A78 0c005ae1
    ldrsheq  sl, [lr, #4]             @ 020C7A7C f4a0de01
    addeq    sl, sl, #1               @ 020C7A80 01a08a02
    strheq   sl, [lr, #4]             @ 020C7A84 b4a0ce01
    ldrsh    sl, [lr, #4]             @ 020C7A88 f4a0dee1
    cmp      sl, #0                   @ 020C7A8C 00005ae3
    beq      loc_020C7AA0             @ 020C7A90 0200000a
    ldrh     sl, [lr, #6]             @ 020C7A94 b6a0dee1
    tst      sl, #1                   @ 020C7A98 01001ae3
    beq      loc_020C7AA4             @ 020C7A9C 0000000a
loc_020C7AA0:
    mov      r1, #1                   @ 020C7AA0 0110a0e3
loc_020C7AA4:
    cmp      r1, #0                   @ 020C7AA4 000051e3
    bne      loc_020C7AC0             @ 020C7AA8 0400001a
    ldrsh    r1, [lr, #0xa]           @ 020C7AAC fa10dee1
    cmp      r5, r1                   @ 020C7AB0 010055e1
    ldrshlt  r6, [lr]                 @ 020C7AB4 f060deb1
    movlt    r5, r1                   @ 020C7AB8 0150a0b1
    movlt    r2, #1                   @ 020C7ABC 0120a0b3
loc_020C7AC0:
    add      r0, r0, #1               @ 020C7AC0 010080e2
    lsl      r0, r0, #0x10            @ 020C7AC4 0008a0e1
    cmp      r4, r0, asr #16          @ 020C7AC8 400854e1
    asr      r0, r0, #0x10            @ 020C7ACC 4008a0e1
    bgt      loc_020C7A68             @ 020C7AD0 e4ffffca

@ ======================================================================
@ sub_020C7AD4  [arm]  addr=0x020C7AD4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, sub_020C79E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7AD4:
    .arm
    cmp      r2, #1                   @ 020C7AD4 010052e3
    ldreq    r0, [sp]                 @ 020C7AD8 00009d05
    lsl      r1, r8, #1               @ 020C7ADC 8810a0e1
    strheq   r6, [r0, r1]             @ 020C7AE0 b1608001
    ldrne    r0, [sp]                 @ 020C7AE4 00009d15
    mvnne    r2, #0                   @ 020C7AE8 0020e013
    strhne   r2, [r0, r1]             @ 020C7AEC b1208011
    ldr      r0, [r7, #0x8c]          @ 020C7AF0 8c0097e5
    ldr      r4, [r0, #0x1c4]         @ 020C7AF4 c44190e5
    cmp      r4, #0                   @ 020C7AF8 000054e3
    beq      loc_020C7B24             @ 020C7AFC 0800000a
    beq      loc_020C7B08             @ 020C7B00 0000000a
    bl       alloc_count_dec          @ 020C7B04 89c9feeb
loc_020C7B08:
    ldr      r0, [pc, #0x30]          @ 020C7B08 30009fe5
    mov      r1, r4                   @ 020C7B0C 0410a0e1
    ldr      r0, [r0]                 @ 020C7B10 000090e5
    bl       heap_free                @ 020C7B14 f882fdeb
    ldr      r0, [r7, #0x8c]          @ 020C7B18 8c0097e5
    mov      r1, #0                   @ 020C7B1C 0010a0e3
    str      r1, [r0, #0x1c4]         @ 020C7B20 c41180e5
loc_020C7B24:
    add      r0, r8, #1               @ 020C7B24 010088e2
    lsl      r0, r0, #0x10            @ 020C7B28 0008a0e1
    asr      r8, r0, #0x10            @ 020C7B2C 4088a0e1
    cmp      r8, #2                   @ 020C7B30 020058e3
    blt      sub_020C79E8             @ 020C7B34 abffffba
    add      sp, sp, #0xc             @ 020C7B38 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C7B3C f08fbde8
    .word    0x02173614          @ 020C7B40

@ ======================================================================
@ sub_020C7B44  [arm]  addr=0x020C7B44 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 5 known site(s)
@ ======================================================================
sub_020C7B44:
    .arm
    push     {r3, r4, r5, lr}         @ 020C7B44 38402de9
    movs     r5, r0                   @ 020C7B48 0050b0e1
    mov      r4, r1                   @ 020C7B4C 0140a0e1
    mvneq    r0, #0                   @ 020C7B50 0000e003
    popeq    {r3, r4, r5, pc}         @ 020C7B54 3880bd08
    ldrsh    r0, [r5, #0x30]          @ 020C7B58 f003d5e1
    strh     r0, [r4, #4]             @ 020C7B5C b400c4e1
    ldrsh    r0, [r5, #0x32]          @ 020C7B60 f203d5e1
    strh     r0, [r4, #6]             @ 020C7B64 b600c4e1
    ldrsh    r0, [r5, #0x34]          @ 020C7B68 f403d5e1
    strh     r0, [r4, #8]             @ 020C7B6C b800c4e1
    ldrsh    r0, [r5, #0x4e]          @ 020C7B70 fe04d5e1
    strh     r0, [r4]                 @ 020C7B74 b000c4e1
    cmn      r0, #1                   @ 020C7B78 010070e3
    moveq    r0, #0                   @ 020C7B7C 0000a003
    strheq   r0, [r4, #0xa]           @ 020C7B80 ba00c401
    strheq   r0, [r4, #0xe]           @ 020C7B84 be00c401
    beq      loc_020C7BB0             @ 020C7B88 0800000a
    bl       sub_020AC8E4             @ 020C7B8C 5493ffeb
    ldr      r1, [r0, #0xc]           @ 020C7B90 0c1090e5
    ldrh     r1, [r1, #4]             @ 020C7B94 b410d1e1
    strh     r1, [r4, #0xa]           @ 020C7B98 ba10c4e1
    ldr      r1, [r0, #0xc]           @ 020C7B9C 0c1090e5
    ldrh     r1, [r1, #6]             @ 020C7BA0 b610d1e1
    strh     r1, [r4, #0xe]           @ 020C7BA4 be10c4e1
    ldr      r0, [r0, #0xc]           @ 020C7BA8 0c0090e5
    ldrh     r0, [r0, #8]             @ 020C7BAC b800d0e1
loc_020C7BB0:
    strh     r0, [r4, #0x12]          @ 020C7BB0 b201c4e1
    ldrsh    r0, [r5, #0x50]          @ 020C7BB4 f005d5e1
    strh     r0, [r4, #2]             @ 020C7BB8 b200c4e1
    cmn      r0, #1                   @ 020C7BBC 010070e3
    moveq    r0, #0                   @ 020C7BC0 0000a003
    strheq   r0, [r4, #0xc]           @ 020C7BC4 bc00c401
    strheq   r0, [r4, #0x10]          @ 020C7BC8 b001c401
    beq      loc_020C7BF4             @ 020C7BCC 0800000a
    bl       sub_020AC8E4             @ 020C7BD0 4393ffeb
    ldr      r1, [r0, #0xc]           @ 020C7BD4 0c1090e5
    ldrh     r1, [r1, #4]             @ 020C7BD8 b410d1e1
    strh     r1, [r4, #0xc]           @ 020C7BDC bc10c4e1
    ldr      r1, [r0, #0xc]           @ 020C7BE0 0c1090e5
    ldrh     r1, [r1, #6]             @ 020C7BE4 b610d1e1
    strh     r1, [r4, #0x10]          @ 020C7BE8 b011c4e1
    ldr      r0, [r0, #0xc]           @ 020C7BEC 0c0090e5
    ldrh     r0, [r0, #8]             @ 020C7BF0 b800d0e1
loc_020C7BF4:
    strh     r0, [r4, #0x14]          @ 020C7BF4 b401c4e1
    mov      r0, #0                   @ 020C7BF8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020C7BFC 3880bde8

@ ======================================================================
@ sub_020C7C00  [arm]  addr=0x020C7C00 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA6B4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C7C00:
    .arm
    push     {r3, lr}                 @ 020C7C00 08402de9
    mov      ip, #0                   @ 020C7C04 00c0a0e3
    mov      r3, ip                   @ 020C7C08 0c30a0e1
    cmp      r1, #0                   @ 020C7C0C 000051e3
    beq      loc_020C7C8C             @ 020C7C10 1d00000a
    ldr      r1, [r1]                 @ 020C7C14 001091e5
    ldrh     r3, [r1, #0xe]           @ 020C7C18 be30d1e1
    lsl      r3, r3, #0x10            @ 020C7C1C 0338a0e1
    lsr      r3, r3, #0x1f            @ 020C7C20 a33fa0e1
    cmp      r3, #1                   @ 020C7C24 010053e3
    ldrh     r3, [r1, #0xe]           @ 020C7C28 be30d1e1
    orreq    ip, ip, #1               @ 020C7C2C 01c08c03
    lsl      r3, r3, #0x11            @ 020C7C30 8338a0e1
    lsr      r3, r3, #0x1f            @ 020C7C34 a33fa0e1
    cmp      r3, #1                   @ 020C7C38 010053e3
    ldrh     r3, [r1, #0xe]           @ 020C7C3C be30d1e1
    orreq    ip, ip, #2               @ 020C7C40 02c08c03
    lsl      r3, r3, #0x12            @ 020C7C44 0339a0e1
    lsr      r3, r3, #0x1f            @ 020C7C48 a33fa0e1
    cmp      r3, #1                   @ 020C7C4C 010053e3
    ldrh     r3, [r1, #0xe]           @ 020C7C50 be30d1e1
    orreq    ip, ip, #4               @ 020C7C54 04c08c03
    lsl      r3, r3, #0x13            @ 020C7C58 8339a0e1
    lsr      r3, r3, #0x1f            @ 020C7C5C a33fa0e1
    cmp      r3, #1                   @ 020C7C60 010053e3
    ldrh     r3, [r1, #0xe]           @ 020C7C64 be30d1e1
    ldrh     r1, [r1, #0xe]           @ 020C7C68 be10d1e1
    orreq    ip, ip, #8               @ 020C7C6C 08c08c03
    lsl      r3, r3, #0x14            @ 020C7C70 033aa0e1
    lsl      r1, r1, #0x18            @ 020C7C74 011ca0e1
    lsr      r3, r3, #0x1f            @ 020C7C78 a33fa0e1
    cmp      r3, #1                   @ 020C7C7C 010053e3
    lsr      r1, r1, #0x1c            @ 020C7C80 211ea0e1
    orreq    ip, ip, #0x10            @ 020C7C84 10c08c03
    and      r3, r1, #0xff            @ 020C7C88 ff3001e2
loc_020C7C8C:
    ldr      r1, [r0, #0x2c]          @ 020C7C8C 2c1090e5
    ldr      r0, [r0, #0x20]          @ 020C7C90 200090e5
    add      r1, r2, r1               @ 020C7C94 011082e0
    mov      r2, ip                   @ 020C7C98 0c20a0e1
    bl       sub_020CA6B4             @ 020C7C9C 840a00eb
    pop      {r3, pc}                 @ 020C7CA0 0880bde8

@ ======================================================================
@ sub_020C7CA4  [arm]  addr=0x020C7CA4 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA6B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7CA4:
    .arm
    push     {r3, lr}                 @ 020C7CA4 08402de9
    ldr      r1, [r1, #0xc]           @ 020C7CA8 0c1091e5
    ldr      lr, [r0, #0x2c]          @ 020C7CAC 2ce090e5
    ldrh     ip, [r1, #8]             @ 020C7CB0 b8c0d1e1
    mov      r3, #0                   @ 020C7CB4 0030a0e3
    ldr      r0, [r0, #0x20]          @ 020C7CB8 200090e5
    lsl      ip, ip, #0x10            @ 020C7CBC 0cc8a0e1
    lsr      ip, ip, #0x1f            @ 020C7CC0 accfa0e1
    cmp      ip, #1                   @ 020C7CC4 01005ce3
    ldrh     ip, [r1, #8]             @ 020C7CC8 b8c0d1e1
    orreq    r3, r3, #1               @ 020C7CCC 01308303
    lsl      ip, ip, #0x11            @ 020C7CD0 8cc8a0e1
    lsr      ip, ip, #0x1f            @ 020C7CD4 accfa0e1
    cmp      ip, #1                   @ 020C7CD8 01005ce3
    ldrh     ip, [r1, #8]             @ 020C7CDC b8c0d1e1
    orreq    r3, r3, #2               @ 020C7CE0 02308303
    lsl      ip, ip, #0x12            @ 020C7CE4 0cc9a0e1
    lsr      ip, ip, #0x1f            @ 020C7CE8 accfa0e1
    cmp      ip, #1                   @ 020C7CEC 01005ce3
    ldrh     ip, [r1, #8]             @ 020C7CF0 b8c0d1e1
    orreq    r3, r3, #4               @ 020C7CF4 04308303
    lsl      ip, ip, #0x13            @ 020C7CF8 8cc9a0e1
    lsr      ip, ip, #0x1f            @ 020C7CFC accfa0e1
    cmp      ip, #1                   @ 020C7D00 01005ce3
    ldrh     ip, [r1, #8]             @ 020C7D04 b8c0d1e1
    ldrh     r1, [r1, #8]             @ 020C7D08 b810d1e1
    orreq    r3, r3, #8               @ 020C7D0C 08308303
    lsl      ip, ip, #0x14            @ 020C7D10 0ccaa0e1
    lsr      ip, ip, #0x1f            @ 020C7D14 accfa0e1
    cmp      ip, #1                   @ 020C7D18 01005ce3
    lsl      r1, r1, #0x18            @ 020C7D1C 011ca0e1
    lsr      ip, r1, #0x1c            @ 020C7D20 21cea0e1
    orreq    r3, r3, #0x10            @ 020C7D24 10308303
    add      r1, r2, lr               @ 020C7D28 0e1082e0
    mov      r2, r3                   @ 020C7D2C 0320a0e1
    and      r3, ip, #0xff            @ 020C7D30 ff300ce2
    bl       sub_020CA6B4             @ 020C7D34 5e0a00eb
    pop      {r3, pc}                 @ 020C7D38 0880bde8

@ ======================================================================
@ sub_020C7D3C  [arm]  addr=0x020C7D3C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C7D3C:
    .arm
    push     {r4, lr}                 @ 020C7D3C 10402de9
    cmp      r0, #0                   @ 020C7D40 000050e3
    mov      r4, #0                   @ 020C7D44 0040a0e3
    bne      loc_020C7DD0             @ 020C7D48 2000001a
    cmp      r1, #0                   @ 020C7D4C 000051e3
    bne      loc_020C7D8C             @ 020C7D50 0d00001a
    mov      r3, r4                   @ 020C7D54 0430a0e1
    mvn      r1, #0                   @ 020C7D58 0010e0e3

@ ======================================================================
@ sub_020C7D5C  [arm]  addr=0x020C7D5C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C7D5C, species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7D5C:
    .arm
    add      r0, r2, r3, lsl #1       @ 020C7D5C 830082e0
    ldrsh    r0, [r0, #0x46]          @ 020C7D60 f604d0e1
    cmp      r0, r1                   @ 020C7D64 010050e1
    addne    r0, r4, #1               @ 020C7D68 01008412
    lslne    r0, r0, #0x10            @ 020C7D6C 0008a011
    asrne    r4, r0, #0x10            @ 020C7D70 4048a011
    add      r0, r3, #1               @ 020C7D74 010083e2
    lsl      r0, r0, #0x10            @ 020C7D78 0008a0e1
    asr      r3, r0, #0x10            @ 020C7D7C 4038a0e1
    cmp      r3, #4                   @ 020C7D80 040053e3
    blt      sub_020C7D5C             @ 020C7D84 f4ffffba
    b        loc_020C7E28             @ 020C7D88 260000ea
loc_020C7D8C:
    mov      r0, r3                   @ 020C7D8C 0300a0e1
    bl       species_get_info         @ 020C7D90 9092ffeb
    ldr      r2, [r0]                 @ 020C7D94 002090e5
    mov      r3, r4                   @ 020C7D98 0430a0e1
    mvn      r1, #0                   @ 020C7D9C 0010e0e3

@ ======================================================================
@ sub_020C7DA0  [arm]  addr=0x020C7DA0 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C7DA0, species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7DA0:
    .arm
    add      r0, r2, r3, lsl #1       @ 020C7DA0 830082e0
    ldrsh    r0, [r0, #0x1e]          @ 020C7DA4 fe01d0e1
    cmp      r0, r1                   @ 020C7DA8 010050e1
    addne    r0, r4, #1               @ 020C7DAC 01008412
    lslne    r0, r0, #0x10            @ 020C7DB0 0008a011
    asrne    r4, r0, #0x10            @ 020C7DB4 4048a011
    add      r0, r3, #1               @ 020C7DB8 010083e2
    lsl      r0, r0, #0x10            @ 020C7DBC 0008a0e1
    asr      r3, r0, #0x10            @ 020C7DC0 4038a0e1
    cmp      r3, #4                   @ 020C7DC4 040053e3
    blt      sub_020C7DA0             @ 020C7DC8 f4ffffba
    b        loc_020C7E28             @ 020C7DCC 150000ea
loc_020C7DD0:
    cmp      r0, #1                   @ 020C7DD0 010050e3
    bne      loc_020C7E28             @ 020C7DD4 1300001a
    lsl      r0, r3, #0x10            @ 020C7DD8 0308a0e1
    asr      r0, r0, #0x10            @ 020C7DDC 4008a0e1
    cmp      r1, #0                   @ 020C7DE0 000051e3
    ldrsheq  r0, [r2, #0xc]           @ 020C7DE4 fc00d201
    bl       species_get_info         @ 020C7DE8 7a92ffeb
    mov      r4, #0                   @ 020C7DEC 0040a0e3
    ldr      r2, [r0]                 @ 020C7DF0 002090e5
    mov      r3, r4                   @ 020C7DF4 0430a0e1
    mvn      r1, #0                   @ 020C7DF8 0010e0e3

@ ======================================================================
@ sub_020C7DFC  [arm]  addr=0x020C7DFC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C7DFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C7DFC:
    .arm
    add      r0, r2, r3, lsl #1       @ 020C7DFC 830082e0
    ldrsh    r0, [r0, #0x16]          @ 020C7E00 f601d0e1
    cmp      r0, r1                   @ 020C7E04 010050e1
    addne    r0, r4, #1               @ 020C7E08 01008412
    lslne    r0, r0, #0x10            @ 020C7E0C 0008a011
    asrne    r4, r0, #0x10            @ 020C7E10 4048a011
    add      r0, r3, #1               @ 020C7E14 010083e2
    lsl      r0, r0, #0x10            @ 020C7E18 0008a0e1
    asr      r3, r0, #0x10            @ 020C7E1C 4038a0e1
    cmp      r3, #4                   @ 020C7E20 040053e3
    blt      sub_020C7DFC             @ 020C7E24 f4ffffba
loc_020C7E28:
    mov      r0, r4                   @ 020C7E28 0400a0e1
    pop      {r4, pc}                 @ 020C7E2C 1080bde8

@ ======================================================================
@ sub_020C7E30  [arm]  addr=0x020C7E30 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C7E30:
    .arm
    cmp      r0, #0                   @ 020C7E30 000050e3
    mvneq    r0, #0                   @ 020C7E34 0000e003
    bxeq     lr                       @ 020C7E38 1eff2f01
    cmp      r1, #0                   @ 020C7E3C 000051e3
    strheq   r2, [r0, #0x4e]          @ 020C7E40 be24c001
    strhne   r2, [r0, #0x50]          @ 020C7E44 b025c011
    mov      r0, #0                   @ 020C7E48 0000a0e3
    bx       lr                       @ 020C7E4C 1eff2fe1

@ ======================================================================
@ sub_020C7E50  [arm]  addr=0x020C7E50 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8010, sub_0208AC90
@   - Called from 50 known site(s)
@ ======================================================================
sub_020C7E50:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020C7E50 78402de9
    sub      sp, sp, #4               @ 020C7E54 04d04de2
    mov      r6, r0                   @ 020C7E58 0060a0e1
    ldr      r0, [r6, #0x40]          @ 020C7E5C 400096e5
    mov      r5, r1                   @ 020C7E60 0150a0e1
    ldrh     r1, [r0]                 @ 020C7E64 b010d0e1
    mov      r4, r2                   @ 020C7E68 0240a0e1
    mvn      r0, #0                   @ 020C7E6C 0000e0e3
    tst      r1, #1                   @ 020C7E70 010011e3
    addeq    sp, sp, #4               @ 020C7E74 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 020C7E78 7880bd08
    ldr      r1, [r6, #0x20]          @ 020C7E7C 201096e5
    ldr      r0, [r6, #0x28]          @ 020C7E80 280096e5
    lsl      r1, r1, #0x10            @ 020C7E84 0118a0e1
    lsl      r2, r0, #0x10            @ 020C7E88 0028a0e1
    asr      r3, r2, #0x10            @ 020C7E8C 4238a0e1
    mov      r0, r5                   @ 020C7E90 0500a0e1
    asr      r1, r1, #0x10            @ 020C7E94 4118a0e1
    mov      r2, #3                   @ 020C7E98 0320a0e3
    bl       sub_020B8010             @ 020C7E9C 5bc0ffeb
    ldr      r0, [r6, #0x20]          @ 020C7EA0 200096e5
    mov      r2, #0                   @ 020C7EA4 0020a0e3
    cmp      r0, #1                   @ 020C7EA8 010050e3
    ldrsb    r0, [r5, #7]             @ 020C7EAC d700d5e1
    moveq    r2, #2                   @ 020C7EB0 0220a003
    cmp      r0, #0                   @ 020C7EB4 000050e3
    bne      loc_020C7EF0             @ 020C7EB8 0c00001a
    mov      r0, #0x6000              @ 020C7EBC 060aa0e3
    str      r0, [sp]                 @ 020C7EC0 00008de5
    ldr      r1, [r6, #0x28]          @ 020C7EC4 281096e5
    orr      r0, r2, #4               @ 020C7EC8 040082e3
    lsl      r1, r1, #0x14            @ 020C7ECC 011aa0e1
    lsr      r1, r1, #0x10            @ 020C7ED0 2118a0e1
    add      r1, r1, #8               @ 020C7ED4 081081e2
    mov      r2, #8                   @ 020C7ED8 0820a0e3
    mov      r3, #1                   @ 020C7EDC 0130a0e3
    bl       sub_0208AC90             @ 020C7EE0 6a0bffeb
    ldr      r1, [r6, #0x8c]          @ 020C7EE4 8c1096e5
    add      r1, r1, r4, lsl #2       @ 020C7EE8 041181e0
    str      r0, [r1, #0x184]         @ 020C7EEC 840181e5
loc_020C7EF0:
    mov      r0, #0                   @ 020C7EF0 0000a0e3
    add      sp, sp, #4               @ 020C7EF4 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020C7EF8 7880bde8

@ ======================================================================
@ sub_020C7EFC  [arm]  addr=0x020C7EFC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208AFC0
@   - Called from 50 known site(s)
@ ======================================================================
sub_020C7EFC:
    .arm
    push     {r3, r4, r5, lr}         @ 020C7EFC 38402de9
    mov      r5, r0                   @ 020C7F00 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020C7F04 8c0095e5
    mov      r4, r1                   @ 020C7F08 0140a0e1
    add      r0, r0, r4, lsl #2       @ 020C7F0C 040180e0
    ldr      r0, [r0, #0x184]         @ 020C7F10 840190e5
    mvn      r1, #0                   @ 020C7F14 0010e0e3
    cmp      r0, #0                   @ 020C7F18 000050e3
    beq      loc_020C7F34             @ 020C7F1C 0400000a
    bl       sub_0208AFC0             @ 020C7F20 260cffeb
    ldr      r0, [r5, #0x8c]          @ 020C7F24 8c0095e5
    mov      r1, #0                   @ 020C7F28 0010a0e3
    add      r0, r0, r4, lsl #2       @ 020C7F2C 040180e0
    str      r1, [r0, #0x184]         @ 020C7F30 841180e5
loc_020C7F34:
    mov      r0, r1                   @ 020C7F34 0100a0e1
    pop      {r3, r4, r5, pc}         @ 020C7F38 3880bde8

@ ======================================================================
@ sub_020C7F3C  [arm]  addr=0x020C7F3C size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBAA8
@   - Called from 5 known site(s)
@ ======================================================================
sub_020C7F3C:
    .arm
    push     {r3, lr}                 @ 020C7F3C 08402de9
    cmp      r1, #0                   @ 020C7F40 000051e3
    bne      loc_020C7F64             @ 020C7F44 0600001a
    bl       sub_020BBAA8             @ 020C7F48 d6ceffeb
    cmp      r0, #0                   @ 020C7F4C 000050e3
    ldrne    r1, [r0, #0x40]          @ 020C7F50 40109015
    ldrhne   r0, [r1]                 @ 020C7F54 b000d111
    orrne    r0, r0, #0x100           @ 020C7F58 010c8013
    strhne   r0, [r1]                 @ 020C7F5C b000c111
    pop      {r3, pc}                 @ 020C7F60 0880bde8
loc_020C7F64:
    cmp      r1, #1                   @ 020C7F64 010051e3
    bne      loc_020C7F94             @ 020C7F68 0900001a
    rsb      r0, r0, #1               @ 020C7F6C 010060e2
    lsl      r0, r0, #0x10            @ 020C7F70 0008a0e1
    asr      r0, r0, #0x10            @ 020C7F74 4008a0e1
    bl       sub_020BBAA8             @ 020C7F78 caceffeb
    cmp      r0, #0                   @ 020C7F7C 000050e3
    ldrne    r1, [r0, #0x40]          @ 020C7F80 40109015
    ldrhne   r0, [r1]                 @ 020C7F84 b000d111
    orrne    r0, r0, #0x100           @ 020C7F88 010c8013
    strhne   r0, [r1]                 @ 020C7F8C b000c111
    pop      {r3, pc}                 @ 020C7F90 0880bde8
loc_020C7F94:
    cmp      r1, #2                   @ 020C7F94 020051e3
    bne      loc_020C7FC0             @ 020C7F98 0800001a
    bl       sub_020BBAA8             @ 020C7F9C c1ceffeb
    cmp      r0, #0                   @ 020C7FA0 000050e3
    popeq    {r3, pc}                 @ 020C7FA4 0880bd08
    ldr      r2, [r0, #0x40]          @ 020C7FA8 402090e5
    ldr      r0, [pc, #0x98]          @ 020C7FAC 98009fe5
    ldrh     r1, [r2]                 @ 020C7FB0 b010d2e1
    and      r0, r1, r0               @ 020C7FB4 000001e0
    strh     r0, [r2]                 @ 020C7FB8 b000c2e1
    pop      {r3, pc}                 @ 020C7FBC 0880bde8
loc_020C7FC0:
    cmp      r1, #3                   @ 020C7FC0 030051e3
    bne      loc_020C7FF8             @ 020C7FC4 0b00001a
    rsb      r0, r0, #1               @ 020C7FC8 010060e2
    lsl      r0, r0, #0x10            @ 020C7FCC 0008a0e1
    asr      r0, r0, #0x10            @ 020C7FD0 4008a0e1
    bl       sub_020BBAA8             @ 020C7FD4 b3ceffeb
    cmp      r0, #0                   @ 020C7FD8 000050e3
    popeq    {r3, pc}                 @ 020C7FDC 0880bd08
    ldr      r2, [r0, #0x40]          @ 020C7FE0 402090e5
    ldr      r0, [pc, #0x60]          @ 020C7FE4 60009fe5
    ldrh     r1, [r2]                 @ 020C7FE8 b010d2e1
    and      r0, r1, r0               @ 020C7FEC 000001e0
    strh     r0, [r2]                 @ 020C7FF0 b000c2e1
    pop      {r3, pc}                 @ 020C7FF4 0880bde8
loc_020C7FF8:
    cmp      r1, #4                   @ 020C7FF8 040051e3
    bne      loc_020C801C             @ 020C7FFC 0600001a
    bl       sub_020BBAA8             @ 020C8000 a8ceffeb
    cmp      r0, #0                   @ 020C8004 000050e3
    ldrne    r1, [r0, #0x40]          @ 020C8008 40109015
    ldrhne   r0, [r1]                 @ 020C800C b000d111
    orrne    r0, r0, #0x40            @ 020C8010 40008013
    strhne   r0, [r1]                 @ 020C8014 b000c111
    pop      {r3, pc}                 @ 020C8018 0880bde8
loc_020C801C:
    cmp      r1, #5                   @ 020C801C 050051e3
    popne    {r3, pc}                 @ 020C8020 0880bd18
    rsb      r0, r0, #1               @ 020C8024 010060e2
    lsl      r0, r0, #0x10            @ 020C8028 0008a0e1
    asr      r0, r0, #0x10            @ 020C802C 4008a0e1
    bl       sub_020BBAA8             @ 020C8030 9cceffeb
    cmp      r0, #0                   @ 020C8034 000050e3
    ldrne    r1, [r0, #0x40]          @ 020C8038 40109015
    ldrhne   r0, [r1]                 @ 020C803C b000d111
    orrne    r0, r0, #0x40            @ 020C8040 40008013
    strhne   r0, [r1]                 @ 020C8044 b000c111
    pop      {r3, pc}                 @ 020C8048 0880bde8
    .word    0x0000FEFF          @ 020C804C

@ ======================================================================
@ sub_020C8050  [arm]  addr=0x020C8050 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8050:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C8050 f0472de9
    mov      r8, r0                   @ 020C8054 0080a0e1
    mov      r7, r1                   @ 020C8058 0170a0e1
    mov      r6, r2                   @ 020C805C 0260a0e1
    mvn      r4, #0                   @ 020C8060 0040e0e3
    mov      sl, #0                   @ 020C8064 00a0a0e3

@ ======================================================================
@ sub_020C8068  [arm]  addr=0x020C8068 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F4C, sub_020C8068
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8068:
    .arm
    lsl      r5, sl, #2               @ 020C8068 0a51a0e1
    mov      r0, r5                   @ 020C806C 0500a0e1
    bl       sub_020E0F4C             @ 020C8070 b56300eb
    mov      sb, r0                   @ 020C8074 0090a0e1
    add      r0, r5, #1               @ 020C8078 010085e2
    bl       sub_020E0F4C             @ 020C807C b26300eb
    cmp      sb, r8                   @ 020C8080 080059e1
    cmpeq    r0, r7                   @ 020C8084 07005001
    bne      loc_020C80B0             @ 020C8088 0800001a
    add      r0, r5, #2               @ 020C808C 020085e2
    bl       sub_020E0F4C             @ 020C8090 ad6300eb
    mov      r4, r0                   @ 020C8094 0040a0e1
    add      r0, r5, #3               @ 020C8098 030085e2
    bl       sub_020E0F4C             @ 020C809C aa6300eb
    strh     r4, [r6]                 @ 020C80A0 b040c6e1
    strh     r0, [r6, #2]             @ 020C80A4 b200c6e1
    mov      r4, #0                   @ 020C80A8 0040a0e3
    b        loc_020C80C4             @ 020C80AC 040000ea
loc_020C80B0:
    add      r0, sl, #1               @ 020C80B0 01008ae2
    lsl      r0, r0, #0x10            @ 020C80B4 0008a0e1
    asr      sl, r0, #0x10            @ 020C80B8 40a8a0e1
    cmp      sl, #0x13                @ 020C80BC 13005ae3
    blt      sub_020C8068             @ 020C80C0 e8ffffba
loc_020C80C4:
    cmn      r4, #1                   @ 020C80C4 010074e3
    moveq    r0, #0                   @ 020C80C8 0000a003
    strheq   r0, [r6]                 @ 020C80CC b000c601
    strheq   r0, [r6, #2]             @ 020C80D0 b200c601
    mov      r0, r4                   @ 020C80D4 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C80D8 f087bde8

@ ======================================================================
@ format_020C80DC  [arm]  addr=0x020C80DC size=0x50  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_alloc_slot, msg_load_pack
@   - Called from 40 known site(s)
@ ======================================================================
format_020C80DC:
    .arm
    push     {r3, r4, r5, lr}         @ 020C80DC 38402de9
    mov      r5, r0                   @ 020C80E0 0050a0e1
    mov      r4, r1                   @ 020C80E4 0140a0e1
    bl       msg_alloc_slot           @ 020C80E8 3676ffeb
    ldr      r1, [r5, #0x8c]          @ 020C80EC 8c1095e5
    add      r1, r1, r4, lsl #2       @ 020C80F0 041181e0
    str      r0, [r1, #0x18c]         @ 020C80F4 8c0181e5
    ldr      r1, [r5, #0x8c]          @ 020C80F8 8c1095e5
    mvn      r0, #0                   @ 020C80FC 0000e0e3
    add      r1, r1, r4, lsl #2       @ 020C8100 041181e0
    ldr      r2, [r1, #0x18c]         @ 020C8104 8c2191e5
    cmp      r2, r0                   @ 020C8108 000052e1
    popeq    {r3, r4, r5, pc}         @ 020C810C 3880bd08
    mov      r1, #1                   @ 020C8110 0110a0e3
    mov      r0, r2                   @ 020C8114 0200a0e1
    mov      r3, r1                   @ 020C8118 0130a0e1
    mov      r2, #0xd                 @ 020C811C 0d20a0e3
    bl       msg_load_pack            @ 020C8120 4c75ffeb
    mov      r0, #0                   @ 020C8124 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020C8128 3880bde8

@ ======================================================================
@ sub_020C812C  [arm]  addr=0x020C812C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 43 known site(s)
@ ======================================================================
sub_020C812C:
    .arm
    ldr      r0, [r0, #0x8c]          @ 020C812C 8c0090e5
    ldr      ip, [pc, #8]             @ 020C8130 08c09fe5 | func pointer
    add      r0, r0, r1, lsl #2       @ 020C8134 010180e0
    ldr      r0, [r0, #0x18c]         @ 020C8138 8c0190e5
    bx       ip                       @ 020C813C 1cff2fe1
    .word    0x020A5818          @ 020C8140 | func pointer -> msg_free_slot

@ ======================================================================
@ sub_020C8144  [arm]  addr=0x020C8144 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 85 known site(s)
@ ======================================================================
sub_020C8144:
    .arm
    ldr      r0, [r0, #0x8c]          @ 020C8144 8c0090e5
    ldr      ip, [pc, #0xc]           @ 020C8148 0cc09fe5 | func pointer
    add      r0, r0, r1, lsl #2       @ 020C814C 010180e0
    ldr      r0, [r0, #0x18c]         @ 020C8150 8c0190e5
    mov      r1, r2                   @ 020C8154 0210a0e1
    bx       ip                       @ 020C8158 1cff2fe1
    .word    0x020A586C          @ 020C815C | func pointer -> msg_get_string

@ ======================================================================
@ sub_020C8160  [arm]  addr=0x020C8160 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C8160:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8160 f8402de9
    mov      r7, r0                   @ 020C8164 0070a0e1
    mvn      r5, #0                   @ 020C8168 0050e0e3
    mov      r4, #0                   @ 020C816C 0040a0e3

@ ======================================================================
@ sub_020C8170  [arm]  addr=0x020C8170 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F60, sub_020C8170
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8170:
    .arm
    lsl      r6, r4, #2               @ 020C8170 0461a0e1
    mov      r0, r6                   @ 020C8174 0600a0e1
    bl       sub_020E0F60             @ 020C8178 786300eb
    cmp      r0, r7                   @ 020C817C 070050e1
    bne      loc_020C8194             @ 020C8180 0300001a
    add      r0, r6, #1               @ 020C8184 010086e2
    bl       sub_020E0F60             @ 020C8188 746300eb
    mov      r5, r0                   @ 020C818C 0050a0e1
    b        loc_020C81A8             @ 020C8190 040000ea
loc_020C8194:
    add      r0, r4, #1               @ 020C8194 010084e2
    lsl      r0, r0, #0x10            @ 020C8198 0008a0e1
    asr      r4, r0, #0x10            @ 020C819C 4048a0e1
    cmp      r4, #6                   @ 020C81A0 060054e3
    blt      sub_020C8170             @ 020C81A4 f1ffffba
loc_020C81A8:
    mov      r0, r5                   @ 020C81A8 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C81AC f880bde8

@ ======================================================================
@ sub_020C81B0  [arm]  addr=0x020C81B0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C81B0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C81B0 f8402de9
    mov      r7, r0                   @ 020C81B4 0070a0e1
    mvn      r5, #0                   @ 020C81B8 0050e0e3
    mov      r4, #0                   @ 020C81BC 0040a0e3

@ ======================================================================
@ sub_020C81C0  [arm]  addr=0x020C81C0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F74, sub_020C81C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C81C0:
    .arm
    lsl      r6, r4, #2               @ 020C81C0 0461a0e1
    mov      r0, r6                   @ 020C81C4 0600a0e1
    bl       sub_020E0F74             @ 020C81C8 696300eb
    cmp      r0, r7                   @ 020C81CC 070050e1
    bne      loc_020C81E4             @ 020C81D0 0300001a
    add      r0, r6, #1               @ 020C81D4 010086e2
    bl       sub_020E0F74             @ 020C81D8 656300eb
    mov      r5, r0                   @ 020C81DC 0050a0e1
    b        loc_020C81F8             @ 020C81E0 040000ea
loc_020C81E4:
    add      r0, r4, #1               @ 020C81E4 010084e2
    lsl      r0, r0, #0x10            @ 020C81E8 0008a0e1
    asr      r4, r0, #0x10            @ 020C81EC 4048a0e1
    cmp      r4, #3                   @ 020C81F0 030054e3
    blt      sub_020C81C0             @ 020C81F4 f1ffffba
loc_020C81F8:
    mov      r0, r5                   @ 020C81F8 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C81FC f880bde8

@ ======================================================================
@ sub_020C8200  [arm]  addr=0x020C8200 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C8200:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8200 f8402de9
    mov      r7, r0                   @ 020C8204 0070a0e1
    mvn      r5, #0                   @ 020C8208 0050e0e3
    mov      r4, #0                   @ 020C820C 0040a0e3

@ ======================================================================
@ sub_020C8210  [arm]  addr=0x020C8210 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F88, sub_020C8210
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8210:
    .arm
    lsl      r6, r4, #2               @ 020C8210 0461a0e1
    mov      r0, r6                   @ 020C8214 0600a0e1
    bl       sub_020E0F88             @ 020C8218 5a6300eb
    cmp      r0, r7                   @ 020C821C 070050e1
    bne      loc_020C8234             @ 020C8220 0300001a
    add      r0, r6, #1               @ 020C8224 010086e2
    bl       sub_020E0F88             @ 020C8228 566300eb
    mov      r5, r0                   @ 020C822C 0050a0e1
    b        loc_020C8248             @ 020C8230 040000ea
loc_020C8234:
    add      r0, r4, #1               @ 020C8234 010084e2
    lsl      r0, r0, #0x10            @ 020C8238 0008a0e1
    asr      r4, r0, #0x10            @ 020C823C 4048a0e1
    cmp      r4, #0xc                 @ 020C8240 0c0054e3
    blt      sub_020C8210             @ 020C8244 f1ffffba
loc_020C8248:
    mov      r0, r5                   @ 020C8248 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C824C f880bde8

@ ======================================================================
@ sub_020C8250  [arm]  addr=0x020C8250 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBAA8, sub_020797EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8250:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C8250 f0412de9
    mov      r4, r1                   @ 020C8254 0140a0e1
    mov      r7, r2                   @ 020C8258 0270a0e1
    mov      r8, r3                   @ 020C825C 0380a0e1
    bl       sub_020BBAA8             @ 020C8260 10ceffeb
    movs     r5, r0                   @ 020C8264 0050b0e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 020C8268 f081bd08
    mov      r6, #4                   @ 020C826C 0460a0e3
    sub      r0, r6, #5               @ 020C8270 050046e2
    cmp      r7, r0                   @ 020C8274 000057e1
    movne    r6, r7                   @ 020C8278 0760a011
    mov      r7, #4                   @ 020C827C 0470a0e3
    sub      r0, r7, #5               @ 020C8280 050047e2
    cmp      r8, r0                   @ 020C8284 000058e1
    movne    r7, r8                   @ 020C8288 0870a011
    cmp      r4, #0                   @ 020C828C 000054e3
    bne      loc_020C82B8             @ 020C8290 0800001a
    mov      r1, #0                   @ 020C8294 0010a0e3
    ldr      r0, [r5, #0x20]          @ 020C8298 200095e5
    mov      r2, r1                   @ 020C829C 0120a0e1
    mov      r3, r6                   @ 020C82A0 0630a0e1
    bl       sub_020797EC             @ 020C82A4 50c5feeb
    ldr      r0, [r5, #0x8c]          @ 020C82A8 8c0095e5
    add      r0, r0, #0x200           @ 020C82AC 020c80e2
    strh     r6, [r0, #0x16]          @ 020C82B0 b661c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C82B4 f081bde8
loc_020C82B8:
    cmp      r4, #1                   @ 020C82B8 010054e3
    popne    {r4, r5, r6, r7, r8, pc} @ 020C82BC f081bd18
    ldr      r0, [r5, #0x20]          @ 020C82C0 200095e5
    mov      r3, r7                   @ 020C82C4 0730a0e1
    mov      r1, #1                   @ 020C82C8 0110a0e3
    mov      r2, #0                   @ 020C82CC 0020a0e3
    bl       sub_020797EC             @ 020C82D0 45c5feeb
    ldr      r0, [r5, #0x8c]          @ 020C82D4 8c0095e5
    add      r0, r0, #0x200           @ 020C82D8 020c80e2
    strh     r7, [r0, #0x16]          @ 020C82DC b671c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C82E0 f081bde8

@ ======================================================================
@ sub_020C82E4  [arm]  addr=0x020C82E4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C82E4:
    .arm
    mov      r1, #0                   @ 020C82E4 0010a0e3
    sub      r2, r1, #1               @ 020C82E8 012041e2
    ldr      ip, [pc, #4]             @ 020C82EC 04c09fe5 | func pointer
    mov      r3, r2                   @ 020C82F0 0230a0e1
    bx       ip                       @ 020C82F4 1cff2fe1
    .word    0x020C8250          @ 020C82F8 | func pointer -> sub_020C8250

@ ======================================================================
@ sub_020C82FC  [arm]  addr=0x020C82FC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C82FC:
    .arm
    mov      r1, #1                   @ 020C82FC 0110a0e3
    sub      r2, r1, #2               @ 020C8300 022041e2
    ldr      ip, [pc, #4]             @ 020C8304 04c09fe5 | func pointer
    mov      r3, r2                   @ 020C8308 0230a0e1
    bx       ip                       @ 020C830C 1cff2fe1
    .word    0x020C8250          @ 020C8310 | func pointer -> sub_020C8250

@ ======================================================================
@ sub_020C8314  [arm]  addr=0x020C8314 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C82FC
@   - Called from 45 known site(s)
@ ======================================================================
sub_020C8314:
    .arm
    push     {r3, lr}                 @ 020C8314 08402de9
    mov      r0, #0                   @ 020C8318 0000a0e3
    bl       sub_020C82FC             @ 020C831C f6ffffeb
    mov      r0, #1                   @ 020C8320 0100a0e3
    bl       sub_020C82FC             @ 020C8324 f4ffffeb
    pop      {r3, pc}                 @ 020C8328 0880bde8

@ ======================================================================
@ sub_020C832C  [arm]  addr=0x020C832C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8250
@   - Called from 5 known site(s)
@ ======================================================================
sub_020C832C:
    .arm
    push     {r4, r5, r6, lr}         @ 020C832C 70402de9
    mov      r6, #1                   @ 020C8330 0160a0e3
    sub      r5, r6, #2               @ 020C8334 025046e2
    mov      r4, #0xf                 @ 020C8338 0f40a0e3
    mov      r1, r6                   @ 020C833C 0610a0e1
    mov      r2, r5                   @ 020C8340 0520a0e1
    mov      r3, r4                   @ 020C8344 0430a0e1
    mov      r0, #0                   @ 020C8348 0000a0e3
    bl       sub_020C8250             @ 020C834C bfffffeb
    mov      r0, r6                   @ 020C8350 0600a0e1
    mov      r1, r6                   @ 020C8354 0610a0e1
    mov      r2, r5                   @ 020C8358 0520a0e1
    mov      r3, r4                   @ 020C835C 0430a0e1
    bl       sub_020C8250             @ 020C8360 baffffeb
    pop      {r4, r5, r6, pc}         @ 020C8364 7080bde8

@ ======================================================================
@ sub_020C8368  [arm]  addr=0x020C8368 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_020C8368:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8368 f8402de9
    mov      r7, r0                   @ 020C836C 0070a0e1
    mov      r0, #0                   @ 020C8370 0000a0e3
    mov      r6, r0                   @ 020C8374 0060a0e1

@ ======================================================================
@ sub_020C8378  [arm]  addr=0x020C8378 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: sub_020C8378, sub_020AE38C, sub_020AE36C, save_digimon_find_slot, save_digimon_get
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8378:
    .arm
    str      r6, [r7, r0, lsl #2]     @ 020C8378 006187e7
    add      r0, r0, #1               @ 020C837C 010080e2
    cmp      r0, #6                   @ 020C8380 060050e3
    blt      sub_020C8378             @ 020C8384 fbffffba
    mvn      r4, #0                   @ 020C8388 0040e0e3
    mov      r0, r4                   @ 020C838C 0400a0e1
    bl       sub_020AE38C             @ 020C8390 fd97ffeb
    mov      r5, r0                   @ 020C8394 0050a0e1
    cmp      r5, r4                   @ 020C8398 040055e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 020C839C f880bd08
loc_020C83A0:
    cmp      r6, #6                   @ 020C83A0 060056e3
    popge    {r3, r4, r5, r6, r7, pc} @ 020C83A4 f880bda8
    mov      r0, r5                   @ 020C83A8 0500a0e1
    bl       sub_020AE36C             @ 020C83AC ee97ffeb
    bl       save_digimon_find_slot   @ 020C83B0 9296ffeb
    bl       save_digimon_get         @ 020C83B4 aa96ffeb
    str      r0, [r7, r6, lsl #2]     @ 020C83B8 060187e7
    mov      r0, r5                   @ 020C83BC 0500a0e1
    add      r6, r6, #1               @ 020C83C0 016086e2
    bl       sub_020AE38C             @ 020C83C4 f097ffeb
    mov      r5, r0                   @ 020C83C8 0050a0e1
    cmp      r5, r4                   @ 020C83CC 040055e1
    bne      loc_020C83A0             @ 020C83D0 f2ffff1a
    pop      {r3, r4, r5, r6, r7, pc} @ 020C83D4 f880bde8

@ ======================================================================
@ sub_020C83D8  [arm]  addr=0x020C83D8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8478
@   - Called from 15 known site(s)
@ ======================================================================
sub_020C83D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C83D8 f84f2de9
    sub      sp, sp, #0x10            @ 020C83DC 10d04de2
    lsl      r4, r1, #1               @ 020C83E0 8140a0e1
    add      r1, r4, #1               @ 020C83E4 011084e2
    ldr      r3, [pc, #0xa4]          @ 020C83E8 a4309fe5 | ptr 0x0213F8AC
    lsl      r1, r1, #1               @ 020C83EC 8110a0e1
    ldrsh    r8, [r3, r1]             @ 020C83F0 f18093e1
    lsl      r1, r4, #1               @ 020C83F4 8410a0e1
    mov      sl, r0                   @ 020C83F8 00a0a0e1
    mov      fp, r2                   @ 020C83FC 02b0a0e1
    cmp      r8, #0                   @ 020C8400 000058e3
    ldrsh    sb, [r3, r1]             @ 020C8404 f19093e1
    mov      r7, #0                   @ 020C8408 0070a0e3
    ble      sub_020C8478             @ 020C840C 190000da
    add      r4, sp, #8               @ 020C8410 08408de2
loc_020C8414:
    mov      r6, #0                   @ 020C8414 0060a0e3
    add      r5, r7, sb               @ 020C8418 095087e0

@ ======================================================================
@ sub_020C841C  [arm]  addr=0x020C841C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0F9C, sub_020C841C, sub_020B8D48
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C841C:
    .arm
    add      r0, r6, r5, lsl #2       @ 020C841C 050186e0
    bl       sub_020E0F9C             @ 020C8420 dd6200eb
    add      r1, r6, #1               @ 020C8424 011086e2
    lsl      r2, r6, #1               @ 020C8428 8620a0e1
    lsl      r1, r1, #0x10            @ 020C842C 0118a0e1
    asr      r6, r1, #0x10            @ 020C8430 4168a0e1
    strh     r0, [r4, r2]             @ 020C8434 b20084e1
    cmp      r6, #4                   @ 020C8438 040056e3
    blt      sub_020C841C             @ 020C843C f6ffffba
    ldrsh    r1, [sp, #0xa]           @ 020C8440 fa10dde1
    ldrsh    r0, [sp, #0xc]           @ 020C8444 fc00dde1
    ldrsh    r2, [sp, #0xe]           @ 020C8448 fe20dde1
    str      r1, [sp]                 @ 020C844C 00108de5
    str      r0, [sp, #4]             @ 020C8450 04008de5
    ldrsh    r3, [sp, #8]             @ 020C8454 f830dde1
    ldr      r0, [sl, #0x20]          @ 020C8458 20009ae5
    mov      r1, fp                   @ 020C845C 0b10a0e1
    bl       sub_020B8D48             @ 020C8460 38c2ffeb
    add      r0, r7, #1               @ 020C8464 010087e2
    lsl      r0, r0, #0x10            @ 020C8468 0008a0e1
    cmp      r8, r0, asr #16          @ 020C846C 400858e1
    asr      r7, r0, #0x10            @ 020C8470 4078a0e1
    bgt      loc_020C8414             @ 020C8474 e6ffffca

@ ======================================================================
@ sub_020C8478  [arm]  addr=0x020C8478 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8478:
    .arm
    ldrsh    r1, [sp, #0xe]           @ 020C8478 fe10dde1
    sub      r0, r8, #1               @ 020C847C 010048e2
    sub      r0, r1, r0               @ 020C8480 000041e0
    lsl      r0, r0, #0x10            @ 020C8484 0008a0e1
    asr      r0, r0, #0x10            @ 020C8488 4008a0e1
    add      sp, sp, #0x10            @ 020C848C 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C8490 f88fbde8
    .word    0x0213F8AC          @ 020C8494

@ ======================================================================
@ sub_020C8498  [arm]  addr=0x020C8498 size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: heap_alloc, alloc_count_inc, dex_get_scan_rate, species_get_info, sub_02106474, sub_020E9CAC, sub_020AD5C8, sub_020AD60C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8498:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C8498 f84f2de9
    ldr      r1, [pc, #0xe0]          @ 020C849C e0109fe5
    mov      r4, r0                   @ 020C84A0 0040a0e1
    ldr      r0, [r1]                 @ 020C84A4 000091e5
    ldr      r1, [pc, #0xd8]          @ 020C84A8 d8109fe5
    mov      r2, #4                   @ 020C84AC 0420a0e3
    bl       heap_alloc               @ 020C84B0 8580fdeb
    movs     r8, r0                   @ 020C84B4 0080b0e1
    beq      loc_020C84C0             @ 020C84B8 0000000a
    bl       alloc_count_inc          @ 020C84BC 15c7feeb
loc_020C84C0:
    ldr      r0, [r4, #0x8c]          @ 020C84C0 8c0094e5
    mov      r7, #0                   @ 020C84C4 0070a0e3
    str      r8, [r0, #0x1c8]         @ 020C84C8 c88180e5
    mov      r6, r7                   @ 020C84CC 0760a0e1
    mvn      r4, #0                   @ 020C84D0 0040e0e3
    mov      fp, #0x12                @ 020C84D4 12b0a0e3
loc_020C84D8:
    smulbb   r1, r7, fp               @ 020C84D8 870b61e1
    add      sl, r7, #0x36            @ 020C84DC 36a087e2
    mov      r0, sl                   @ 020C84E0 0a00a0e1
    strh     sl, [r8, r1]             @ 020C84E4 b1a088e1
    add      sb, r8, r1               @ 020C84E8 019088e0
    bl       dex_get_scan_rate        @ 020C84EC 8598ffeb
    strh     r0, [sb, #2]             @ 020C84F0 b200c9e1
    mov      r0, sl                   @ 020C84F4 0a00a0e1
    bl       species_get_info         @ 020C84F8 b690ffeb
    ldr      r1, [r0]                 @ 020C84FC 001090e5
    ldrsb    r1, [r1, #3]             @ 020C8500 d310d1e1
    strh     r1, [sb, #6]             @ 020C8504 b610c9e1
    strh     r6, [sb, #4]             @ 020C8508 b460c9e1
    ldr      r0, [r0, #4]             @ 020C850C 040090e5
    ldrsh    r0, [r0, #0xe]           @ 020C8510 fe00d0e1
    bl       sub_02106474             @ 020C8514 d6f700eb
    add      r1, sb, #8               @ 020C8518 081089e2
    mov      r2, #0xa                 @ 020C851C 0a20a0e3
    bl       sub_020E9CAC             @ 020C8520 e18500eb
    mov      r0, sl                   @ 020C8524 0a00a0e1
    bl       sub_020AD5C8             @ 020C8528 2694ffeb
    mov      r5, r0                   @ 020C852C 0050a0e1
    mov      r0, sl                   @ 020C8530 0a00a0e1
    bl       sub_020AD60C             @ 020C8534 3494ffeb
    cmp      r5, #0                   @ 020C8538 000055e3
    beq      loc_020C8568             @ 020C853C 0900000a
    cmp      r5, r4                   @ 020C8540 040055e1
    cmpne    r0, r4                   @ 020C8544 04005011
    ldrheq   r0, [sb, #4]             @ 020C8548 b400d901
    orreq    r0, r0, #1               @ 020C854C 01008003
    strheq   r0, [sb, #4]             @ 020C8550 b400c901
    beq      loc_020C8568             @ 020C8554 0300000a
    cmp      r5, r0                   @ 020C8558 000055e1
    ldrhne   r0, [sb, #4]             @ 020C855C b400d911
    orrne    r0, r0, #1               @ 020C8560 01008013
    strhne   r0, [sb, #4]             @ 020C8564 b400c911
loc_020C8568:
    add      r0, r7, #1               @ 020C8568 010087e2
    lsl      r1, r0, #0x10            @ 020C856C 0018a0e1
    ldr      r0, [pc, #0x14]          @ 020C8570 14009fe5
    asr      r7, r1, #0x10            @ 020C8574 4178a0e1
    cmp      r0, r1, asr #16          @ 020C8578 410850e1
    bgt      loc_020C84D8             @ 020C857C d5ffffca
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C8580 f88fbde8
    .word    0x02173614          @ 020C8584
    .word    0x00001614          @ 020C8588
    .word    0x0000013A          @ 020C858C

@ ======================================================================
@ sub_020C8590  [arm]  addr=0x020C8590 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C8590:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C8590 f0412de9
    mov      r7, r1                   @ 020C8594 0170a0e1
    mov      r4, #0                   @ 020C8598 0040a0e3
    mov      r8, r0                   @ 020C859C 0080a0e1
    strh     r4, [r7]                 @ 020C85A0 b040c7e1
    strh     r4, [r7, #2]             @ 020C85A4 b240c7e1
    mvn      r5, #0                   @ 020C85A8 0050e0e3

@ ======================================================================
@ sub_020C85AC  [arm]  addr=0x020C85AC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0FB0, sub_020C85AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C85AC:
    .arm
    lsl      r6, r4, #2               @ 020C85AC 0461a0e1
    mov      r0, r6                   @ 020C85B0 0600a0e1
    bl       sub_020E0FB0             @ 020C85B4 7d6200eb
    cmp      r0, r8                   @ 020C85B8 080050e1
    bne      loc_020C85E0             @ 020C85BC 0700001a
    add      r0, r6, #1               @ 020C85C0 010086e2
    bl       sub_020E0FB0             @ 020C85C4 796200eb
    strh     r0, [r7]                 @ 020C85C8 b000c7e1
    add      r0, r6, #2               @ 020C85CC 020086e2
    bl       sub_020E0FB0             @ 020C85D0 766200eb
    strh     r0, [r7, #2]             @ 020C85D4 b200c7e1
    mov      r5, #0                   @ 020C85D8 0050a0e3
    b        loc_020C85F4             @ 020C85DC 040000ea
loc_020C85E0:
    add      r0, r4, #1               @ 020C85E0 010084e2
    lsl      r0, r0, #0x10            @ 020C85E4 0008a0e1
    asr      r4, r0, #0x10            @ 020C85E8 4048a0e1
    cmp      r4, #0x28                @ 020C85EC 280054e3
    blt      sub_020C85AC             @ 020C85F0 edffffba
loc_020C85F4:
    mov      r0, r5                   @ 020C85F4 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C85F8 f081bde8

@ ======================================================================
@ sub_020C85FC  [arm]  addr=0x020C85FC size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C85FC:
    .arm
    ldrsh    r1, [r1]                 @ 020C85FC f010d1e1
    ldrsh    r0, [r0]                 @ 020C8600 f000d0e1
    cmp      r0, r1                   @ 020C8604 010050e1
    movgt    r0, #1                   @ 020C8608 0100a0c3
    bxgt     lr                       @ 020C860C 1eff2fc1
    movlt    r0, #1                   @ 020C8610 0100a0b3
    movge    r0, #0                   @ 020C8614 0000a0a3
    rsb      r0, r0, #0               @ 020C8618 000060e2
    bx       lr                       @ 020C861C 1eff2fe1

@ ======================================================================
@ sub_020C8620  [arm]  addr=0x020C8620 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C85FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C8620:
    .arm
    push     {r3, lr}                 @ 020C8620 08402de9
    ldrsh    r3, [r1, #2]             @ 020C8624 f230d1e1
    ldrsh    r2, [r0, #2]             @ 020C8628 f220d0e1
    cmp      r2, r3                   @ 020C862C 030052e1
    movlt    r0, #1                   @ 020C8630 0100a0b3
    poplt    {r3, pc}                 @ 020C8634 0880bdb8
    mvngt    r0, #0                   @ 020C8638 0000e0c3
    popgt    {r3, pc}                 @ 020C863C 0880bdc8
    bl       sub_020C85FC             @ 020C8640 edffffeb
    pop      {r3, pc}                 @ 020C8644 0880bde8

@ ======================================================================
@ sub_020C8648  [arm]  addr=0x020C8648 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C85FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C8648:
    .arm
    push     {r3, lr}                 @ 020C8648 08402de9
    ldrsh    r3, [r1, #6]             @ 020C864C f630d1e1
    ldrsh    r2, [r0, #6]             @ 020C8650 f620d0e1
    cmp      r2, r3                   @ 020C8654 030052e1
    movgt    r0, #1                   @ 020C8658 0100a0c3
    popgt    {r3, pc}                 @ 020C865C 0880bdc8
    mvnlt    r0, #0                   @ 020C8660 0000e0b3
    poplt    {r3, pc}                 @ 020C8664 0880bdb8
    bl       sub_020C85FC             @ 020C8668 e3ffffeb
    pop      {r3, pc}                 @ 020C866C 0880bde8
    .word    0xE59FC008          @ 020C8670
    .word    0xE2800008          @ 020C8674
    .word    0xE2811008          @ 020C8678
    .word    0xE12FFF1C          @ 020C867C
    .word    0x020CABAC          @ 020C8680 | func pointer -> strlen_020CABAC

@ ======================================================================
@ sub_020C8684  [arm]  addr=0x020C8684 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_0201A5E8, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C8684:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8684 f8402de9
    mov      r6, r1                   @ 020C8688 0160a0e1
    mov      r1, r6                   @ 020C868C 0610a0e1
    mov      r7, r0                   @ 020C8690 0070a0e1
    mov      r5, r2                   @ 020C8694 0250a0e1
    clz      r1, r1                   @ 020C8698 111f6fe1
    rsb      r0, r1, #0x1f            @ 020C869C 1f0061e2
    cmp      r0, #0                   @ 020C86A0 000050e3
    bgt      loc_020C86B0             @ 020C86A4 010000ca
    mov      r1, #4                   @ 020C86A8 0410a0e3
    b        loc_020C86C8             @ 020C86AC 050000ea
loc_020C86B0:
    mov      r0, r6                   @ 020C86B0 0600a0e1
    clz      r0, r0                   @ 020C86B4 100f6fe1
    rsb      r0, r0, #0x1f            @ 020C86B8 1f0060e2
    add      r0, r0, #1               @ 020C86BC 010080e2
    lsl      r0, r0, #2               @ 020C86C0 0001a0e1
    lsl      r1, r0, #1               @ 020C86C4 8010a0e1
loc_020C86C8:
    ldr      r0, [pc, #0xa0]          @ 020C86C8 a0009fe5
    mov      r2, #4                   @ 020C86CC 0420a0e3
    ldr      r0, [r0]                 @ 020C86D0 000090e5
    bl       heap_alloc               @ 020C86D4 fc7ffdeb
    movs     r4, r0                   @ 020C86D8 0040b0e1
    beq      loc_020C86E4             @ 020C86DC 0000000a
    bl       alloc_count_inc          @ 020C86E0 8cc6feeb
loc_020C86E4:
    cmp      r5, #0                   @ 020C86E4 000055e3
    bne      loc_020C86FC             @ 020C86E8 0300001a
    str      r4, [sp]                 @ 020C86EC 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C86F0 8c0097e5
    ldr      r3, [pc, #0x78]          @ 020C86F4 78309fe5 | func pointer
    b        loc_020C8740             @ 020C86F8 100000ea
loc_020C86FC:
    cmp      r5, #3                   @ 020C86FC 030055e3
    bne      loc_020C8714             @ 020C8700 0300001a
    str      r4, [sp]                 @ 020C8704 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C8708 8c0097e5
    ldr      r3, [pc, #0x64]          @ 020C870C 64309fe5 | func pointer
    b        loc_020C8740             @ 020C8710 0a0000ea
loc_020C8714:
    cmp      r5, #2                   @ 020C8714 020055e3
    bne      loc_020C872C             @ 020C8718 0300001a
    str      r4, [sp]                 @ 020C871C 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C8720 8c0097e5
    ldr      r3, [pc, #0x50]          @ 020C8724 50309fe5 | func pointer
    b        loc_020C8740             @ 020C8728 040000ea
loc_020C872C:
    cmp      r5, #1                   @ 020C872C 010055e3
    bne      loc_020C8750             @ 020C8730 0600001a
    str      r4, [sp]                 @ 020C8734 00408de5
    ldr      r0, [r7, #0x8c]          @ 020C8738 8c0097e5
    ldr      r3, [pc, #0x3c]          @ 020C873C 3c309fe5 | ptr 0x020C8670
loc_020C8740:
    ldr      r0, [r0, #0x1c8]         @ 020C8740 c80190e5
    mov      r1, r6                   @ 020C8744 0610a0e1
    mov      r2, #0x12                @ 020C8748 1220a0e3
    bl       sub_0201A5E8             @ 020C874C a547fdeb
loc_020C8750:
    cmp      r4, #0                   @ 020C8750 000054e3
    beq      loc_020C875C             @ 020C8754 0000000a
    bl       alloc_count_dec          @ 020C8758 74c6feeb
loc_020C875C:
    ldr      r0, [pc, #0xc]           @ 020C875C 0c009fe5
    mov      r1, r4                   @ 020C8760 0410a0e1
    ldr      r0, [r0]                 @ 020C8764 000090e5
    bl       heap_free                @ 020C8768 e37ffdeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020C876C f880bde8
    .word    0x02173614          @ 020C8770
    .word    0x020C85FC          @ 020C8774 | func pointer -> sub_020C85FC
    .word    0x020C8620          @ 020C8778 | func pointer -> sub_020C8620
    .word    0x020C8648          @ 020C877C | func pointer -> sub_020C8648
    .word    0x020C8670          @ 020C8780

@ ======================================================================
@ sub_020C8784  [arm]  addr=0x020C8784 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C8784:
    .arm
    mov      r2, r1                   @ 020C8784 0120a0e1
    ldr      r1, [pc, #4]             @ 020C8788 04109fe5
    ldr      ip, [pc, #4]             @ 020C878C 04c09fe5 | func pointer
    bx       ip                       @ 020C8790 1cff2fe1
    .word    0x0000013A          @ 020C8794
    .word    0x020C8684          @ 020C8798 | func pointer -> sub_020C8684

@ ======================================================================
@ sub_020C879C  [arm]  addr=0x020C879C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc
@   - Called from 10 known site(s)
@ ======================================================================
sub_020C879C:
    .arm
    push     {r3, r4, r5, lr}         @ 020C879C 38402de9
    ldr      r1, [pc, #0x28]          @ 020C87A0 28109fe5
    mov      r5, r0                   @ 020C87A4 0050a0e1
    ldr      r0, [r1]                 @ 020C87A8 000091e5
    mov      r1, #0x8c                @ 020C87AC 8c10a0e3
    mov      r2, #4                   @ 020C87B0 0420a0e3
    bl       heap_alloc               @ 020C87B4 c47ffdeb
    movs     r4, r0                   @ 020C87B8 0040b0e1
    beq      loc_020C87C4             @ 020C87BC 0000000a
    bl       alloc_count_inc          @ 020C87C0 54c6feeb
loc_020C87C4:
    ldr      r0, [r5, #0x8c]          @ 020C87C4 8c0095e5
    str      r4, [r0, #0x224]         @ 020C87C8 244280e5
    pop      {r3, r4, r5, pc}         @ 020C87CC 3880bde8
    .word    0x02173614          @ 020C87D0

@ ======================================================================
@ sub_020C87D4  [arm]  addr=0x020C87D4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C87D4:
    .arm
    push     {r3, r4, r5, lr}         @ 020C87D4 38402de9
    ldr      r1, [pc, #0x28]          @ 020C87D8 28109fe5
    mov      r5, r0                   @ 020C87DC 0050a0e1
    ldr      r0, [r1]                 @ 020C87E0 000091e5
    mov      r1, #0x200               @ 020C87E4 021ca0e3
    mov      r2, #4                   @ 020C87E8 0420a0e3
    bl       heap_alloc               @ 020C87EC b67ffdeb
    movs     r4, r0                   @ 020C87F0 0040b0e1
    beq      loc_020C87FC             @ 020C87F4 0000000a
    bl       alloc_count_inc          @ 020C87F8 46c6feeb
loc_020C87FC:
    ldr      r0, [r5, #0x8c]          @ 020C87FC 8c0095e5
    str      r4, [r0, #0x224]         @ 020C8800 244280e5
    pop      {r3, r4, r5, pc}         @ 020C8804 3880bde8
    .word    0x02173614          @ 020C8808

@ ======================================================================
@ sub_020C880C  [arm]  addr=0x020C880C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C880C:
    .arm
    push     {r3, lr}                 @ 020C880C 08402de9
    cmp      r0, #0                   @ 020C8810 000050e3
    moveq    r0, #0                   @ 020C8814 0000a003
    popeq    {r3, pc}                 @ 020C8818 0880bd08
    ldrsh    r0, [r0, #0xc]           @ 020C881C fc00d0e1
    bl       species_get_info         @ 020C8820 ec8fffeb
    ldr      r0, [r0]                 @ 020C8824 000090e5
    ldrsb    r0, [r0, #4]             @ 020C8828 d400d0e1
    cmp      r0, #0x20                @ 020C882C 200050e3
    moveq    r0, #1                   @ 020C8830 0100a003
    movne    r0, #0                   @ 020C8834 0000a013
    lsl      r0, r0, #0x10            @ 020C8838 0008a0e1
    asr      r0, r0, #0x10            @ 020C883C 4008a0e1
    pop      {r3, pc}                 @ 020C8840 0880bde8

@ ======================================================================
@ sub_020C8844  [arm]  addr=0x020C8844 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C8844:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8844 f8402de9
    bl       species_get_info         @ 020C8848 e28fffeb
    movs     r4, r0                   @ 020C884C 0040b0e1
    ldrne    r0, [r4]                 @ 020C8850 00009415
    cmpne    r0, #0                   @ 020C8854 00005013
    beq      loc_020C88AC             @ 020C8858 1300000a
    mov      r6, #0                   @ 020C885C 0060a0e3
    mvn      r5, #0                   @ 020C8860 0050e0e3

@ ======================================================================
@ sub_020C8864  [arm]  addr=0x020C8864 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_020C8864
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8864:
    .arm
    ldr      r0, [r4]                 @ 020C8864 000094e5
    add      r0, r0, r6, lsl #1       @ 020C8868 860080e0
    ldrsh    r7, [r0, #0x26]          @ 020C886C f672d0e1
    cmp      r7, r5                   @ 020C8870 050057e1
    beq      loc_020C8898             @ 020C8874 0700000a
    mov      r0, r7                   @ 020C8878 0700a0e1
    bl       sub_020AC8E4             @ 020C887C 1890ffeb
    cmp      r0, #0                   @ 020C8880 000050e3
    beq      loc_020C8898             @ 020C8884 0300000a
    ldrsb    r0, [r0]                 @ 020C8888 d000d0e1
    cmp      r0, #4                   @ 020C888C 040050e3
    moveq    r0, r7                   @ 020C8890 0700a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 020C8894 f880bd08
loc_020C8898:
    add      r0, r6, #1               @ 020C8898 010086e2
    lsl      r0, r0, #0x10            @ 020C889C 0008a0e1
    asr      r6, r0, #0x10            @ 020C88A0 4068a0e1
    cmp      r6, #2                   @ 020C88A4 020056e3
    blt      sub_020C8864             @ 020C88A8 edffffba
loc_020C88AC:
    mvn      r0, #0                   @ 020C88AC 0000e0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020C88B0 f880bde8

@ ======================================================================
@ sub_020C88B4  [arm]  addr=0x020C88B4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020C88B4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C88B4 f8402de9
    mov      r4, r1                   @ 020C88B8 0140a0e1
    cmp      r0, #0                   @ 020C88BC 000050e3
    mvn      r6, #0                   @ 020C88C0 0060e0e3
    bne      loc_020C8908             @ 020C88C4 0f00001a
    mov      r5, #0                   @ 020C88C8 0050a0e3

@ ======================================================================
@ sub_020C88CC  [arm]  addr=0x020C88CC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0FC4, sub_020C88CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C88CC:
    .arm
    lsl      r7, r5, #2               @ 020C88CC 0571a0e1
    mov      r0, r7                   @ 020C88D0 0700a0e1
    bl       sub_020E0FC4             @ 020C88D4 ba6100eb
    cmp      r0, r4                   @ 020C88D8 040050e1
    bne      loc_020C88F0             @ 020C88DC 0300001a
    add      r0, r7, #1               @ 020C88E0 010087e2
    bl       sub_020E0FC4             @ 020C88E4 b66100eb
loc_020C88E8:
    mov      r6, r0                   @ 020C88E8 0060a0e1
    b        loc_020C8948             @ 020C88EC 150000ea
loc_020C88F0:
    add      r0, r5, #1               @ 020C88F0 010085e2
    lsl      r0, r0, #0x10            @ 020C88F4 0008a0e1
    asr      r5, r0, #0x10            @ 020C88F8 4058a0e1
    cmp      r5, #9                   @ 020C88FC 090055e3
    blt      sub_020C88CC             @ 020C8900 f1ffffba
    b        loc_020C8948             @ 020C8904 0f0000ea
loc_020C8908:
    cmp      r0, #1                   @ 020C8908 010050e3
    bne      loc_020C8948             @ 020C890C 0d00001a
    mov      r7, #0                   @ 020C8910 0070a0e3

@ ======================================================================
@ sub_020C8914  [arm]  addr=0x020C8914 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0FD8, sub_020C8914
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8914:
    .arm
    lsl      r5, r7, #2               @ 020C8914 0751a0e1
    mov      r0, r5                   @ 020C8918 0500a0e1
    bl       sub_020E0FD8             @ 020C891C ad6100eb
    cmp      r0, r4                   @ 020C8920 040050e1
    bne      loc_020C8934             @ 020C8924 0200001a
    add      r0, r5, #1               @ 020C8928 010085e2
    bl       sub_020E0FD8             @ 020C892C a96100eb
    b        loc_020C88E8             @ 020C8930 ecffffea
loc_020C8934:
    add      r0, r7, #1               @ 020C8934 010087e2
    lsl      r0, r0, #0x10            @ 020C8938 0008a0e1
    asr      r7, r0, #0x10            @ 020C893C 4078a0e1
    cmp      r7, #9                   @ 020C8940 090057e3
    blt      sub_020C8914             @ 020C8944 f2ffffba
loc_020C8948:
    mov      r0, r6                   @ 020C8948 0600a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020C894C f880bde8

@ ======================================================================
@ sub_020C8950  [arm]  addr=0x020C8950 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8950:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C8950 f0412de9
    mov      r8, r0                   @ 020C8954 0080a0e1
    mov      r7, r1                   @ 020C8958 0170a0e1
    mvn      r5, #0                   @ 020C895C 0050e0e3
    mov      r4, #0                   @ 020C8960 0040a0e3

@ ======================================================================
@ sub_020C8964  [arm]  addr=0x020C8964 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0FEC, sub_020C8964
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8964:
    .arm
    lsl      r6, r4, #2               @ 020C8964 0461a0e1
    mov      r0, r6                   @ 020C8968 0600a0e1
    bl       sub_020E0FEC             @ 020C896C 9e6100eb
    cmp      r0, r8                   @ 020C8970 080050e1
    bne      loc_020C8998             @ 020C8974 0700001a
    add      r0, r6, #1               @ 020C8978 010086e2
    bl       sub_020E0FEC             @ 020C897C 9a6100eb
    strh     r0, [r7]                 @ 020C8980 b000c7e1
    add      r0, r6, #2               @ 020C8984 020086e2
    bl       sub_020E0FEC             @ 020C8988 976100eb
    strh     r0, [r7, #2]             @ 020C898C b200c7e1
    mov      r5, #0                   @ 020C8990 0050a0e3
    b        loc_020C89AC             @ 020C8994 040000ea
loc_020C8998:
    add      r0, r4, #1               @ 020C8998 010084e2
    lsl      r0, r0, #0x10            @ 020C899C 0008a0e1
    asr      r4, r0, #0x10            @ 020C89A0 4048a0e1
    cmp      r4, #0x1a                @ 020C89A4 1a0054e3
    blt      sub_020C8964             @ 020C89A8 edffffba
loc_020C89AC:
    mov      r0, r5                   @ 020C89AC 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020C89B0 f081bde8

@ ======================================================================
@ sub_020C89B4  [arm]  addr=0x020C89B4 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE670, sub_020AF374, sub_020AF39C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C89B4:
    .arm
    push     {r3, r4, r5, lr}         @ 020C89B4 38402de9
    cmp      r0, #0                   @ 020C89B8 000050e3
    mov      r5, #0                   @ 020C89BC 0050a0e3
    bne      loc_020C89F8             @ 020C89C0 0c00001a
    mov      r4, #0x36                @ 020C89C4 3640a0e3
    mov      r0, r4                   @ 020C89C8 0400a0e1
    bl       sub_020AE670             @ 020C89CC 2797ffeb
    cmp      r0, #0                   @ 020C89D0 000050e3
    addgt    r0, r5, #1               @ 020C89D4 010085c2
    lslgt    r0, r0, #0x10            @ 020C89D8 0008a0c1
    .thumb
loc_020C89DC:
    ldr      r0, [r0, r1]             @ 020C89DC 4058
    stm      r1!, {r5, r7}            @ 020C89DE a0c1
    movs     r1, r0                   @ 020C89E0 0100
    b        loc_020C8EEE             @ 020C89E2 84e2
    .word    0xE1A00800          @ 020C89E4
    .word    0xE1A04840          @ 020C89E8
    .word    0xE3540E17          @ 020C89EC
    .word    0xBAFFFFF4          @ 020C89F0
    .word    0xEA00000B          @ 020C89F4
    .arm
loc_020C89F8:
    cmp      r0, #1                   @ 020C89F8 010050e3
    bne      loc_020C8A08             @ 020C89FC 0100001a
    bl       sub_020AF374             @ 020C8A00 5b9affeb
    b        loc_020C8A20             @ 020C8A04 050000ea
loc_020C8A08:
    cmp      r0, #2                   @ 020C8A08 020050e3
    ldreq    r5, [pc, #0x1c]          @ 020C8A0C 1c509f05
    beq      loc_020C8A28             @ 020C8A10 0400000a
    cmp      r0, #3                   @ 020C8A14 030050e3
    bne      loc_020C8A28             @ 020C8A18 0200001a
    bl       sub_020AF39C             @ 020C8A1C 5e9affeb
loc_020C8A20:
    lsl      r0, r0, #0x10            @ 020C8A20 0008a0e1
    asr      r5, r0, #0x10            @ 020C8A24 4058a0e1
loc_020C8A28:
    mov      r0, r5                   @ 020C8A28 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020C8A2C 3880bde8
    .word    0x0000013A          @ 020C8A30

@ ======================================================================
@ sub_020C8A34  [arm]  addr=0x020C8A34 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8A34:
    .arm
    mov      r2, #0                   @ 020C8A34 0020a0e3
    mov      r3, r2                   @ 020C8A38 0230a0e1

@ ======================================================================
@ sub_020C8A3C  [arm]  addr=0x020C8A3C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8A3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8A3C:
    .arm
    ldrb     r1, [r0, r3]             @ 020C8A3C 0310d0e7
    cmp      r1, #0                   @ 020C8A40 000051e3
    beq      loc_020C8A7C             @ 020C8A44 0c00000a
    cmp      r1, #0xa                 @ 020C8A48 0a0051e3
    beq      loc_020C8A68             @ 020C8A4C 0500000a
    add      r1, r3, #1               @ 020C8A50 011083e2
    add      r2, r2, #1               @ 020C8A54 012082e2
    lsl      r1, r1, #0x10            @ 020C8A58 0118a0e1
    lsl      r2, r2, #0x10            @ 020C8A5C 0228a0e1
    asr      r3, r1, #0x10            @ 020C8A60 4138a0e1
    asr      r2, r2, #0x10            @ 020C8A64 4228a0e1
loc_020C8A68:
    add      r1, r3, #1               @ 020C8A68 011083e2
    lsl      r1, r1, #0x10            @ 020C8A6C 0118a0e1
    asr      r3, r1, #0x10            @ 020C8A70 4138a0e1
    cmp      r3, #0x200               @ 020C8A74 020c53e3
    blt      sub_020C8A3C             @ 020C8A78 efffffba
loc_020C8A7C:
    mov      r0, r2                   @ 020C8A7C 0200a0e1
    bx       lr                       @ 020C8A80 1eff2fe1

@ ======================================================================
@ sub_020C8A84  [arm]  addr=0x020C8A84 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8A84:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020C8A84 f0412de9
    mov      r4, #0                   @ 020C8A88 0040a0e3
    cmn      r2, #1                   @ 020C8A8C 010072e3
    ldr      r3, [pc, #0xc8]          @ 020C8A90 c8309fe5 | ptr 0x0215AAF0
    moveq    r2, #0x100               @ 020C8A94 012ca003
    mov      lr, r4                   @ 020C8A98 04e0a0e1
    mov      ip, r4                   @ 020C8A9C 04c0a0e1

@ ======================================================================
@ sub_020C8AA0  [arm]  addr=0x020C8AA0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8B0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8AA0:
    .arm
    ldrsb    r6, [r0, ip]             @ 020C8AA0 dc6090e1
    add      r5, r0, ip               @ 020C8AA4 0c5080e0
    cmp      r6, #0                   @ 020C8AA8 000056e3
    beq      loc_020C8B54             @ 020C8AAC 2800000a
    cmp      r6, #0xa                 @ 020C8AB0 0a0056e3
    addeq    r5, lr, #1               @ 020C8AB4 01508e02
    lsleq    r5, r5, #0x10            @ 020C8AB8 0558a001
    strbeq   r6, [r1, lr]             @ 020C8ABC 0e60c107
    asreq    lr, r5, #0x10            @ 020C8AC0 45e8a001
    beq      loc_020C8B40             @ 020C8AC4 1d00000a
    cmp      r4, r2                   @ 020C8AC8 020054e1
    blt      sub_020C8B0C             @ 020C8ACC 0e0000ba
    ldrsb    r6, [r3]                 @ 020C8AD0 d060d3e1
    add      r7, lr, #2               @ 020C8AD4 02708ee2
    add      r5, ip, #1               @ 020C8AD8 01508ce2
    strb     r6, [r1, lr]             @ 020C8ADC 0e60c1e7
    ldrsb    r8, [r3, #1]             @ 020C8AE0 d180d3e1
    add      r6, r4, #1               @ 020C8AE4 016084e2
    add      ip, r1, lr               @ 020C8AE8 0ec081e0
    lsl      r4, r7, #0x10            @ 020C8AEC 0748a0e1
    lsl      r5, r5, #0x10            @ 020C8AF0 0558a0e1
    lsl      r6, r6, #0x10            @ 020C8AF4 0668a0e1
    strb     r8, [ip, #1]             @ 020C8AF8 0180cce5
    asr      lr, r4, #0x10            @ 020C8AFC 44e8a0e1
    asr      ip, r5, #0x10            @ 020C8B00 45c8a0e1
    asr      r4, r6, #0x10            @ 020C8B04 4648a0e1
    b        loc_020C8B40             @ 020C8B08 0c0000ea

@ ======================================================================
@ sub_020C8B0C  [arm]  addr=0x020C8B0C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8AA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8B0C:
    .arm
    strb     r6, [r1, lr]             @ 020C8B0C 0e60c1e7
    ldrsb    r8, [r5, #1]             @ 020C8B10 d180d5e1
    add      r7, lr, #2               @ 020C8B14 02708ee2
    add      r6, ip, #1               @ 020C8B18 01608ce2
    add      r5, r4, #1               @ 020C8B1C 015084e2
    add      lr, r1, lr               @ 020C8B20 0ee081e0
    lsl      r4, r7, #0x10            @ 020C8B24 0748a0e1
    lsl      ip, r6, #0x10            @ 020C8B28 06c8a0e1
    lsl      r5, r5, #0x10            @ 020C8B2C 0558a0e1
    strb     r8, [lr, #1]             @ 020C8B30 0180cee5
    asr      lr, r4, #0x10            @ 020C8B34 44e8a0e1
    asr      ip, ip, #0x10            @ 020C8B38 4cc8a0e1
    asr      r4, r5, #0x10            @ 020C8B3C 4548a0e1
loc_020C8B40:
    add      r5, ip, #1               @ 020C8B40 01508ce2
    lsl      ip, r5, #0x10            @ 020C8B44 05c8a0e1
    asr      ip, ip, #0x10            @ 020C8B48 4cc8a0e1
    cmp      ip, #0x200               @ 020C8B4C 020c5ce3
    blt      sub_020C8AA0             @ 020C8B50 d2ffffba
loc_020C8B54:
    mov      r0, #0                   @ 020C8B54 0000a0e3
    strb     r0, [r1, lr]             @ 020C8B58 0e00c1e7
    pop      {r4, r5, r6, r7, r8, pc} @ 020C8B5C f081bde8
    .word    0x0215AAF0          @ 020C8B60

@ ======================================================================
@ sub_020C8B64  [arm]  addr=0x020C8B64 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8B64:
    .arm
    push     {r4, r5, r6, lr}         @ 020C8B64 70402de9
    mov      r6, r0                   @ 020C8B68 0060a0e1
    mov      r4, #0                   @ 020C8B6C 0040a0e3

@ ======================================================================
@ sub_020C8B70  [arm]  addr=0x020C8B70 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020E1000, sub_020C8B70
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8B70:
    .arm
    lsl      r5, r4, #2               @ 020C8B70 0451a0e1
    mov      r0, r5                   @ 020C8B74 0500a0e1
    bl       thunk_020E1000           @ 020C8B78 206100eb
    cmp      r0, r6                   @ 020C8B7C 060050e1
    bne      loc_020C8B90             @ 020C8B80 0200001a
    add      r0, r5, #1               @ 020C8B84 010085e2
    bl       thunk_020E1000           @ 020C8B88 1c6100eb
    pop      {r4, r5, r6, pc}         @ 020C8B8C 7080bde8
loc_020C8B90:
    add      r0, r4, #1               @ 020C8B90 010084e2
    lsl      r0, r0, #0x10            @ 020C8B94 0008a0e1
    asr      r4, r0, #0x10            @ 020C8B98 4048a0e1
    cmp      r4, #0x14                @ 020C8B9C 140054e3
    blt      sub_020C8B70             @ 020C8BA0 f2ffffba
    mvn      r0, #0                   @ 020C8BA4 0000e0e3
    pop      {r4, r5, r6, pc}         @ 020C8BA8 7080bde8

@ ======================================================================
@ sub_020C8BAC  [arm]  addr=0x020C8BAC size=0x70  category=unknown
@   - Contains a loop
@   - Calls: sub_020AE81C, sub_020C8C30, sub_020AED78, sub_020C8C1C, sub_020AF098
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8BAC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C8BAC f0472de9
    mov      sl, r0                   @ 020C8BB0 00a0a0e1
    mov      r6, #0                   @ 020C8BB4 0060a0e3
    bl       sub_020AE81C             @ 020C8BB8 1797ffeb
    mov      r7, r0                   @ 020C8BBC 0070a0e1
    mov      sb, r6                   @ 020C8BC0 0690a0e1
    cmp      r7, #0                   @ 020C8BC4 000057e3
    ble      sub_020C8C30             @ 020C8BC8 180000da
    mov      r4, r6                   @ 020C8BCC 0640a0e1
loc_020C8BD0:
    mov      r0, sb                   @ 020C8BD0 0900a0e1
    bl       sub_020AED78             @ 020C8BD4 6798ffeb
    mov      r8, r0                   @ 020C8BD8 0080a0e1
    mov      r5, r4                   @ 020C8BDC 0450a0e1
    cmp      r8, #0                   @ 020C8BE0 000058e3
    ble      sub_020C8C1C             @ 020C8BE4 0c0000da
loc_020C8BE8:
    mov      r0, sb                   @ 020C8BE8 0900a0e1
    mov      r1, r5                   @ 020C8BEC 0510a0e1
    bl       sub_020AF098             @ 020C8BF0 2899ffeb
    ldrsh    r0, [r0, #2]             @ 020C8BF4 f200d0e1
    cmp      r0, sl                   @ 020C8BF8 0a0050e1
    addeq    r0, r6, #1               @ 020C8BFC 01008602
    lsleq    r0, r0, #0x10            @ 020C8C00 0008a001
    asreq    r6, r0, #0x10            @ 020C8C04 4068a001
    add      r0, r5, #1               @ 020C8C08 010085e2
    lsl      r0, r0, #0x10            @ 020C8C0C 0008a0e1
    cmp      r8, r0, asr #16          @ 020C8C10 400858e1
    asr      r5, r0, #0x10            @ 020C8C14 4058a0e1
    bgt      loc_020C8BE8             @ 020C8C18 f2ffffca

@ ======================================================================
@ sub_020C8C1C  [arm]  addr=0x020C8C1C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8C1C:
    .arm
    add      r0, sb, #1               @ 020C8C1C 010089e2
    lsl      r0, r0, #0x10            @ 020C8C20 0008a0e1
    cmp      r7, r0, asr #16          @ 020C8C24 400857e1
    asr      sb, r0, #0x10            @ 020C8C28 4098a0e1
    bgt      loc_020C8BD0             @ 020C8C2C e7ffffca

@ ======================================================================
@ sub_020C8C30  [arm]  addr=0x020C8C30 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8C30:
    .arm
    mov      r0, r6                   @ 020C8C30 0600a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C8C34 f087bde8

@ ======================================================================
@ sub_020C8C38  [arm]  addr=0x020C8C38 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8C38:
    .arm
    push     {r4, r5, r6, lr}         @ 020C8C38 70402de9
    mov      r6, r0                   @ 020C8C3C 0060a0e1
    mov      r4, #0                   @ 020C8C40 0040a0e3

@ ======================================================================
@ sub_020C8C44  [arm]  addr=0x020C8C44 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E1014, sub_020C8C44
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8C44:
    .arm
    lsl      r5, r4, #2               @ 020C8C44 0451a0e1
    mov      r0, r5                   @ 020C8C48 0500a0e1
    bl       sub_020E1014             @ 020C8C4C f06000eb
    cmp      r0, r6                   @ 020C8C50 060050e1
    bne      loc_020C8C64             @ 020C8C54 0200001a
    add      r0, r5, #1               @ 020C8C58 010085e2
    bl       sub_020E1014             @ 020C8C5C ec6000eb
    pop      {r4, r5, r6, pc}         @ 020C8C60 7080bde8
loc_020C8C64:
    add      r0, r4, #1               @ 020C8C64 010084e2
    lsl      r0, r0, #0x10            @ 020C8C68 0008a0e1
    asr      r4, r0, #0x10            @ 020C8C6C 4048a0e1
    cmp      r4, #0x13                @ 020C8C70 130054e3
    blt      sub_020C8C44             @ 020C8C74 f2ffffba
    mvn      r0, #0                   @ 020C8C78 0000e0e3
    pop      {r4, r5, r6, pc}         @ 020C8C7C 7080bde8

@ ======================================================================
@ sub_020C8C80  [arm]  addr=0x020C8C80 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE3AC, species_get_info
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C8C80:
    .arm
    push     {r4, lr}                 @ 020C8C80 10402de9
    mov      r4, #0                   @ 020C8C84 0040a0e3
    cmp      r0, #0                   @ 020C8C88 000050e3
    moveq    r0, r4                   @ 020C8C8C 0400a001
    popeq    {r4, pc}                 @ 020C8C90 1080bd08
    cmp      r1, #0                   @ 020C8C94 000051e3
    bne      loc_020C8CB8             @ 020C8C98 0600001a
    ldr      r2, [r0]                 @ 020C8C9C 002090e5
    ldr      r1, [r0, #4]             @ 020C8CA0 041090e5
    mov      r0, r2                   @ 020C8CA4 0200a0e1
    bl       sub_020AE3AC             @ 020C8CA8 bf95ffeb
    sub      r1, r4, #1               @ 020C8CAC 011044e2
    cmp      r0, r1                   @ 020C8CB0 010050e1
    b        loc_020C8D28             @ 020C8CB4 1b0000ea
loc_020C8CB8:
    cmp      r1, #1                   @ 020C8CB8 010051e3
    bne      loc_020C8CDC             @ 020C8CBC 0600001a
    ldrsh    r0, [r0, #0xc]           @ 020C8CC0 fc00d0e1
    bl       species_get_info         @ 020C8CC4 c38effeb
    ldr      r0, [r0]                 @ 020C8CC8 000090e5
    ldrsb    r0, [r0, #4]             @ 020C8CCC d400d0e1
    cmp      r0, #0x20                @ 020C8CD0 200050e3
    moveq    r4, #1                   @ 020C8CD4 0140a003
    b        loc_020C8D2C             @ 020C8CD8 130000ea
loc_020C8CDC:
    cmp      r1, #2                   @ 020C8CDC 020051e3
    bne      loc_020C8CF0             @ 020C8CE0 0200001a
    ldr      r0, [r0, #0x24]          @ 020C8CE4 240090e5
    tst      r0, #4                   @ 020C8CE8 040010e3
    b        loc_020C8D28             @ 020C8CEC 0d0000ea
loc_020C8CF0:
    cmp      r1, #3                   @ 020C8CF0 030051e3
    bne      loc_020C8D04             @ 020C8CF4 0200001a
    ldr      r0, [r0, #0x24]          @ 020C8CF8 240090e5
    tst      r0, #8                   @ 020C8CFC 080010e3
    b        loc_020C8D28             @ 020C8D00 080000ea
loc_020C8D04:
    cmp      r1, #4                   @ 020C8D04 040051e3
    bne      loc_020C8D18             @ 020C8D08 0200001a
    ldr      r0, [r0, #0x24]          @ 020C8D0C 240090e5
    tst      r0, #2                   @ 020C8D10 020010e3
    b        loc_020C8D28             @ 020C8D14 030000ea
loc_020C8D18:
    cmp      r1, #5                   @ 020C8D18 050051e3
    bne      loc_020C8D2C             @ 020C8D1C 0200001a
    ldr      r0, [r0, #0x24]          @ 020C8D20 240090e5
    tst      r0, #0x10                @ 020C8D24 100010e3
loc_020C8D28:
    movne    r4, #1                   @ 020C8D28 0140a013
loc_020C8D2C:
    mov      r0, r4                   @ 020C8D2C 0400a0e1
    pop      {r4, pc}                 @ 020C8D30 1080bde8

@ ======================================================================
@ sub_020C8D34  [arm]  addr=0x020C8D34 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8D34:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C8D34 f8402de9
    ldr      r1, [pc, #0x70]          @ 020C8D38 70109fe5
    mov      r4, r0                   @ 020C8D3C 0040a0e1
    ldr      r0, [r1]                 @ 020C8D40 000091e5
    mov      r1, #0x3cc               @ 020C8D44 f31fa0e3
    mov      r2, #4                   @ 020C8D48 0420a0e3
    bl       heap_alloc               @ 020C8D4C 5e7efdeb
    movs     r5, r0                   @ 020C8D50 0050b0e1
    beq      loc_020C8D5C             @ 020C8D54 0000000a
    bl       alloc_count_inc          @ 020C8D58 eec4feeb
loc_020C8D5C:
    ldr      r0, [r4, #0x8c]          @ 020C8D5C 8c0094e5
    mov      r4, #0                   @ 020C8D60 0040a0e3
    str      r5, [r0, #0x1c8]         @ 020C8D64 c85180e5
    mov      r7, r4                   @ 020C8D68 0470a0e1
    mov      r6, #0x12                @ 020C8D6C 1260a0e3

@ ======================================================================
@ sub_020C8D70  [arm]  addr=0x020C8D70 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AE7F8, sub_020C8D70
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8D70:
    .arm
    mov      r0, r4                   @ 020C8D70 0400a0e1
    bl       sub_020AE7F8             @ 020C8D74 9f96ffeb
    smulbb   r2, r4, r6               @ 020C8D78 840662e1
    strh     r4, [r5, r2]             @ 020C8D7C b24085e1
    add      r1, r4, #1               @ 020C8D80 011084e2
    lsl      r1, r1, #0x10            @ 020C8D84 0118a0e1
    asr      r4, r1, #0x10            @ 020C8D88 4148a0e1
    ldrsh    r0, [r0, #6]             @ 020C8D8C f600d0e1
    add      r1, r5, r2               @ 020C8D90 021085e0
    cmp      r4, #0x36                @ 020C8D94 360054e3
    strh     r0, [r1, #2]             @ 020C8D98 b200c1e1
    strh     r7, [r1, #6]             @ 020C8D9C b670c1e1
    strh     r7, [r1, #4]             @ 020C8DA0 b470c1e1
    strb     r7, [r1, #8]             @ 020C8DA4 0870c1e5
    blt      sub_020C8D70             @ 020C8DA8 f0ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 020C8DAC f880bde8
    .word    0x02173614          @ 020C8DB0

@ ======================================================================
@ sub_020C8DB4  [arm]  addr=0x020C8DB4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8DB4:
    .arm
    ldr      ip, [pc, #8]             @ 020C8DB4 08c09fe5 | func pointer
    mov      r1, #0x36                @ 020C8DB8 3610a0e3
    mov      r2, #3                   @ 020C8DBC 0320a0e3
    bx       ip                       @ 020C8DC0 1cff2fe1
    .word    0x020C8684          @ 020C8DC4 | func pointer -> sub_020C8684

@ ======================================================================
@ sub_020C8DC8  [arm]  addr=0x020C8DC8 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA080, sub_020C7E50, sub_020CA0C8, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C8DC8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020C8DC8 f0472de9
    sub      sp, sp, #8               @ 020C8DCC 08d04de2
    mov      r5, r0                   @ 020C8DD0 0050a0e1
    ldr      r1, [r5, #0x44]          @ 020C8DD4 441095e5
    ldr      r0, [r5, #0x8c]          @ 020C8DD8 8c0095e5
    ldrsh    r1, [r1]                 @ 020C8DDC f010d1e1
    mov      r4, #0                   @ 020C8DE0 0040a0e3
    mov      sb, #1                   @ 020C8DE4 0190a0e3
    add      r1, r5, r1, lsl #2       @ 020C8DE8 011185e0
    ldr      r1, [r1, #0x74]          @ 020C8DEC 741091e5
    mov      r6, #0                   @ 020C8DF0 0060a0e3
    str      r1, [r0, #0x1cc]         @ 020C8DF4 cc1180e5
    ldr      r0, [r5, #0x34]          @ 020C8DF8 340095e5
    cmp      r0, #0x10                @ 020C8DFC 100050e3
    mov      r0, r4                   @ 020C8E00 0400a0e1
    moveq    r6, sb                   @ 020C8E04 0960a001
    bl       sub_020CA080             @ 020C8E08 9c0400eb
    mov      r1, r0                   @ 020C8E0C 0010a0e1
    mov      r0, r5                   @ 020C8E10 0500a0e1
    mov      r2, sb                   @ 020C8E14 0920a0e1
    bl       sub_020C7E50             @ 020C8E18 0cfcffeb
    mov      r0, r4                   @ 020C8E1C 0400a0e1
    bl       sub_020CA0C8             @ 020C8E20 a80400eb
    sub      r1, sb, #2               @ 020C8E24 021049e2
    str      r1, [sp]                 @ 020C8E28 00108de5
    str      r1, [sp, #4]             @ 020C8E2C 04108de5
    ldr      r1, [r5, #0x20]          @ 020C8E30 201095e5
    ldr      r2, [r5, #0x24]          @ 020C8E34 242095e5
    ldr      r3, [r5, #0x28]          @ 020C8E38 283095e5
    lsl      r1, r1, #0x10            @ 020C8E3C 0118a0e1
    lsl      r2, r2, #0x10            @ 020C8E40 0228a0e1
    lsl      r3, r3, #0x10            @ 020C8E44 0338a0e1
    asr      r1, r1, #0x10            @ 020C8E48 4118a0e1
    asr      r2, r2, #0x10            @ 020C8E4C 4228a0e1
    asr      r3, r3, #0x10            @ 020C8E50 4338a0e1
    bl       sub_020B802C             @ 020C8E54 74bcffeb
    mov      r0, r4                   @ 020C8E58 0400a0e1
    bl       resource_ref_acquire     @ 020C8E5C b2fffeeb
    mov      r0, #3                   @ 020C8E60 0300a0e3
    bl       resource_ref_acquire     @ 020C8E64 b0fffeeb

@ ======================================================================
@ sub_020C8E68  [arm]  addr=0x020C8E68 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA0B8, sub_020B8320, sub_020892D0, sub_020C8E68, sub_020C83D8, sub_020C6B4C, thunk_020CA094, sub_020C6D20 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8E68:
    .arm
    mov      r0, r4                   @ 020C8E68 0400a0e1
    bl       thunk_020CA0B8           @ 020C8E6C 910400eb
    ldr      r2, [r5, #0x28]          @ 020C8E70 282095e5
    mov      r1, r0                   @ 020C8E74 0010a0e1
    lsl      r0, r2, #0x10            @ 020C8E78 0208a0e1
    asr      r0, r0, #0x10            @ 020C8E7C 4008a0e1
    str      r0, [sp]                 @ 020C8E80 00008de5
    ldr      r0, [r5, #0x24]          @ 020C8E84 240095e5
    ldr      r2, [r5, #0x20]          @ 020C8E88 202095e5
    sub      r0, r0, #1               @ 020C8E8C 010040e2
    lsl      r2, r2, #0x10            @ 020C8E90 0228a0e1
    lsl      r3, r0, #0x10            @ 020C8E94 0038a0e1
    ldr      r7, [r5, #0x8c]          @ 020C8E98 8c7095e5
    asr      r2, r2, #0x10            @ 020C8E9C 4228a0e1
    ldr      r0, [r7, r4, lsl #2]     @ 020C8EA0 040197e7
    asr      r3, r3, #0x10            @ 020C8EA4 4338a0e1
    bl       sub_020B8320             @ 020C8EA8 1cbdffeb
    ldr      r0, [r5, #0x8c]          @ 020C8EAC 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020C8EB0 040190e7
    bl       sub_020892D0             @ 020C8EB4 0501ffeb
    add      r0, r4, #1               @ 020C8EB8 010084e2
    lsl      r0, r0, #0x10            @ 020C8EBC 0008a0e1
    asr      r4, r0, #0x10            @ 020C8EC0 4048a0e1
    cmp      r4, #8                   @ 020C8EC4 080054e3
    blt      sub_020C8E68             @ 020C8EC8 e6ffffba
    mov      r0, r5                   @ 020C8ECC 0500a0e1
    mov      r1, #3                   @ 020C8ED0 0310a0e3
    mov      r2, #7                   @ 020C8ED4 0720a0e3
    bl       sub_020C83D8             @ 020C8ED8 3efdffeb
    mov      r4, #6                   @ 020C8EDC 0640a0e3
    mov      r0, r5                   @ 020C8EE0 0500a0e1
    mov      r1, sb                   @ 020C8EE4 0910a0e1
    mov      r2, r4                   @ 020C8EE8 0420a0e1
    bl       sub_020C83D8             @ 020C8EEC 39fdffeb
    ldr      r1, [r5, #0x8c]          @ 020C8EF0 8c1095e5
    mov      r2, r4                   @ 020C8EF4 0420a0e1
    add      r1, r1, #0x200           @ 020C8EF8 021c81e2
    strh     r0, [r1, #0x18]          @ 020C8EFC b801c1e1
    mov      r0, r5                   @ 020C8F00 0500a0e1
    mov      r1, #2                   @ 020C8F04 0210a0e3
    bl       sub_020C83D8             @ 020C8F08 32fdffeb
    ldr      r1, [r5, #0x8c]          @ 020C8F0C 8c1095e5
    mov      r8, #0                   @ 020C8F10 0080a0e3
    add      r1, r1, #0x200           @ 020C8F14 021c81e2
    strh     r0, [r1, #0x1a]          @ 020C8F18 ba01c1e1
    mov      r0, r5                   @ 020C8F1C 0500a0e1
    mov      r1, r8                   @ 020C8F20 0810a0e1
    bl       sub_020C6B4C             @ 020C8F24 08f7ffeb
    mov      r0, r8                   @ 020C8F28 0800a0e1
    bl       thunk_020CA094           @ 020C8F2C 580400eb
    mov      r1, r0                   @ 020C8F30 0010a0e1
    mov      r2, r4                   @ 020C8F34 0420a0e1
    mov      r0, r5                   @ 020C8F38 0500a0e1
    bl       sub_020C6D20             @ 020C8F3C 77f7ffeb
    bl       msg_alloc_slot           @ 020C8F40 a072ffeb
    ldr      r2, [r5, #0x8c]          @ 020C8F44 8c2095e5
    mov      r1, r8                   @ 020C8F48 0810a0e1
    str      r0, [r2, #0x18c]         @ 020C8F4C 8c0182e5
    ldr      r0, [r5, #0x8c]          @ 020C8F50 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020C8F54 8c0190e5
    bl       msg_setup_pack4          @ 020C8F58 7df500eb
    mov      r0, r5                   @ 020C8F5C 0500a0e1
    mov      r1, sb                   @ 020C8F60 0910a0e1
    bl       format_020C80DC          @ 020C8F64 5cfcffeb
    mvn      r7, #0                   @ 020C8F68 0070e0e3
    mov      r4, r8                   @ 020C8F6C 0840a0e1

@ ======================================================================
@ sub_020C8F70  [arm]  addr=0x020C8F70 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA0A4, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C8F70
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C8F70:
    .arm
    lsl      r0, r8, #1               @ 020C8F70 8800a0e1
    bl       sub_020CA0A4             @ 020C8F74 4a0400eb
    mov      r2, r0                   @ 020C8F78 0020a0e1
    mov      r0, r5                   @ 020C8F7C 0500a0e1
    mov      r1, sb                   @ 020C8F80 0910a0e1
    bl       sub_020C8144             @ 020C8F84 6efcffeb
    ldr      r2, [r5, #0x8c]          @ 020C8F88 8c2095e5
    mov      r1, r4                   @ 020C8F8C 0410a0e1
    ldr      sl, [r2, #8]             @ 020C8F90 08a092e5
    lsl      r2, r8, #4               @ 020C8F94 0822a0e1
    str      r7, [sp]                 @ 020C8F98 00708de5
    str      r0, [sp, #4]             @ 020C8F9C 04008de5
    mov      r0, sl                   @ 020C8FA0 0a00a0e1
    mov      r3, r4                   @ 020C8FA4 0430a0e1
    bl       sub_0208927C             @ 020C8FA8 b300ffeb
    mov      r0, sl                   @ 020C8FAC 0a00a0e1
    bl       sub_020892A4             @ 020C8FB0 bb00ffeb
    add      r0, r8, #1               @ 020C8FB4 010088e2
    lsl      r0, r0, #0x10            @ 020C8FB8 0008a0e1
    asr      r8, r0, #0x10            @ 020C8FBC 4088a0e1
    cmp      r8, #3                   @ 020C8FC0 030058e3
    blt      sub_020C8F70             @ 020C8FC4 e9ffffba
    add      r0, r6, #3               @ 020C8FC8 030086e2
    lsl      r0, r0, #1               @ 020C8FCC 8000a0e1
    mov      r8, #1                   @ 020C8FD0 0180a0e3
    mov      r6, #0                   @ 020C8FD4 0060a0e3
    bl       sub_020CA0A4             @ 020C8FD8 310400eb
    mov      r2, r0                   @ 020C8FDC 0020a0e1
    mov      r0, r5                   @ 020C8FE0 0500a0e1
    mov      r1, sb                   @ 020C8FE4 0910a0e1
    bl       sub_020C8144             @ 020C8FE8 55fcffeb
    ldr      r2, [r5, #0x8c]          @ 020C8FEC 8c2095e5
    mov      r1, r4                   @ 020C8FF0 0410a0e1
    ldr      sb, [r2, #0x18]          @ 020C8FF4 189092e5
    mov      r2, r4                   @ 020C8FF8 0420a0e1
    str      r7, [sp]                 @ 020C8FFC 00708de5
    str      r0, [sp, #4]             @ 020C9000 04008de5
    mov      r0, sb                   @ 020C9004 0900a0e1
    mov      r3, r4                   @ 020C9008 0430a0e1
    bl       sub_0208927C             @ 020C900C 9a00ffeb
    mov      r0, sb                   @ 020C9010 0900a0e1
    bl       sub_020892A4             @ 020C9014 a200ffeb
    mvn      r7, #0                   @ 020C9018 0070e0e3
    mov      sb, #0x50                @ 020C901C 5090a0e3

@ ======================================================================
@ sub_020C9020  [arm]  addr=0x020C9020 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA0A4, sub_020C8144, sub_0208927C, sub_020892A4, sub_020C9020, sub_020C879C, sub_020C914C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9020:
    .arm
    add      r0, r4, #5               @ 020C9020 050084e2
    lsl      r0, r0, #1               @ 020C9024 8000a0e1
    bl       sub_020CA0A4             @ 020C9028 1d0400eb
    mov      r2, r0                   @ 020C902C 0020a0e1
    mov      r0, r5                   @ 020C9030 0500a0e1
    mov      r1, r8                   @ 020C9034 0810a0e1
    bl       sub_020C8144             @ 020C9038 41fcffeb
    ldr      r2, [r5, #0x8c]          @ 020C903C 8c2095e5
    mul      r1, r4, sb               @ 020C9040 940901e0
    ldr      sl, [r2, #0x1c]          @ 020C9044 1ca092e5
    mov      r2, r6                   @ 020C9048 0620a0e1
    str      r7, [sp]                 @ 020C904C 00708de5
    str      r0, [sp, #4]             @ 020C9050 04008de5
    mov      r0, sl                   @ 020C9054 0a00a0e1
    mov      r3, r6                   @ 020C9058 0630a0e1
    bl       sub_0208927C             @ 020C905C 8600ffeb
    mov      r0, sl                   @ 020C9060 0a00a0e1
    bl       sub_020892A4             @ 020C9064 8e00ffeb
    add      r0, r4, #1               @ 020C9068 010084e2
    lsl      r0, r0, #0x10            @ 020C906C 0008a0e1
    asr      r4, r0, #0x10            @ 020C9070 4048a0e1
    cmp      r4, #2                   @ 020C9074 020054e3
    blt      sub_020C9020             @ 020C9078 e8ffffba
    mov      r0, r5                   @ 020C907C 0500a0e1
    bl       sub_020C879C             @ 020C9080 c5fdffeb
    mov      r0, r5                   @ 020C9084 0500a0e1
    mov      r1, r7                   @ 020C9088 0710a0e1
    bl       sub_020C914C             @ 020C908C 2e0000eb
    add      sp, sp, #8               @ 020C9090 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020C9094 f087bde8
    .word    0xE59FC000          @ 020C9098
    .word    0xE12FFF1C          @ 020C909C
    .word    0x02079140          @ 020C90A0 | func pointer -> task_get_current

@ ======================================================================
@ sub_020C90A4  [arm]  addr=0x020C90A4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C90A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020C90A4 38402de9
    bl       task_get_current         @ 020C90A8 24c0feeb
    mov      r5, r0                   @ 020C90AC 0050a0e1
    mov      r4, #0                   @ 020C90B0 0040a0e3

@ ======================================================================
@ sub_020C90B4  [arm]  addr=0x020C90B4 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020C90B4, resource_ref_release, sub_020C6B4C, msg_free_slot, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C90B4:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020C90B4 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020C90B8 040190e7
    bl       sub_020B8308             @ 020C90BC 91bcffeb
    add      r0, r4, #1               @ 020C90C0 010084e2
    lsl      r0, r0, #0x10            @ 020C90C4 0008a0e1
    asr      r4, r0, #0x10            @ 020C90C8 4048a0e1
    cmp      r4, #8                   @ 020C90CC 080054e3
    blt      sub_020C90B4             @ 020C90D0 f7ffffba
    mov      r0, #0                   @ 020C90D4 0000a0e3
    bl       resource_ref_release     @ 020C90D8 31fffeeb
    mov      r0, #3                   @ 020C90DC 0300a0e3
    bl       resource_ref_release     @ 020C90E0 2ffffeeb
    mov      r4, #1                   @ 020C90E4 0140a0e3
    mov      r0, r5                   @ 020C90E8 0500a0e1
    mov      r1, r4                   @ 020C90EC 0410a0e1
    bl       sub_020C6B4C             @ 020C90F0 95f6ffeb
    ldr      r0, [r5, #0x8c]          @ 020C90F4 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020C90F8 8c0190e5
    bl       msg_free_slot            @ 020C90FC 3bf500eb
    mov      r0, r5                   @ 020C9100 0500a0e1
    mov      r1, r4                   @ 020C9104 0410a0e1
    bl       sub_020C7EFC             @ 020C9108 7bfbffeb
    mov      r0, r5                   @ 020C910C 0500a0e1
    mov      r1, r4                   @ 020C9110 0410a0e1
    bl       sub_020C812C             @ 020C9114 04fcffeb
    pop      {r3, r4, r5, pc}         @ 020C9118 3880bde8
    .word    0xE92D000F          @ 020C911C

@ ======================================================================
@ sub_020C9120  [arm]  addr=0x020C9120 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C914C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C9120:
    .arm
    push     {r3, lr}                 @ 020C9120 08402de9
    ldr      r1, [sp, #0xc]           @ 020C9124 0c109de5
    cmp      r1, #1                   @ 020C9128 010051e3
    popne    {r3, lr}                 @ 020C912C 0840bd18
    addne    sp, sp, #0x10            @ 020C9130 10d08d12
    bxne     lr                       @ 020C9134 1eff2f11
    ldrsh    r1, [sp, #0x14]          @ 020C9138 f411dde1
    bl       sub_020C914C             @ 020C913C 020000eb
    pop      {r3, lr}                 @ 020C9140 0840bde8
    add      sp, sp, #0x10            @ 020C9144 10d08de2
    bx       lr                       @ 020C9148 1eff2fe1

@ ======================================================================
@ sub_020C914C  [arm]  addr=0x020C914C size=0x13C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020892D0, sub_020C7B44, sub_020B8598, sub_020C9288, sub_020B8650
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C914C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C914C f04f2de9
    sub      sp, sp, #0x44            @ 020C9150 44d04de2
    mov      sl, r0                   @ 020C9154 00a0a0e1
    ldr      r0, [sl, #0x34]          @ 020C9158 34009ae5
    mov      r4, #0                   @ 020C915C 0040a0e3
    cmp      r0, #0x10                @ 020C9160 100050e3
    ldr      r0, [sl, #0x8c]          @ 020C9164 8c009ae5
    mov      r7, #2                   @ 020C9168 0270a0e3
    mov      r6, r1                   @ 020C916C 0160a0e1
    mov      r5, r4                   @ 020C9170 0450a0e1
    ldr      r0, [r0, #0x2c]          @ 020C9174 2c0090e5
    mov      r1, r7                   @ 020C9178 0710a0e1
    moveq    r5, #1                   @ 020C917C 0150a003
    bl       obj_flags_set            @ 020C9180 bfeffeeb
    ldr      r0, [sl, #0x8c]          @ 020C9184 8c009ae5
    mov      r1, r7                   @ 020C9188 0710a0e1
    ldr      r0, [r0, #0x30]          @ 020C918C 300090e5
    bl       obj_flags_set            @ 020C9190 bbeffeeb
    ldr      r0, [sl, #0x8c]          @ 020C9194 8c009ae5
    mov      r1, r7                   @ 020C9198 0710a0e1
    ldr      r0, [r0, #0x34]          @ 020C919C 340090e5
    bl       obj_flags_set            @ 020C91A0 b7effeeb
    ldr      r0, [sl, #0x8c]          @ 020C91A4 8c009ae5
    mov      r1, r7                   @ 020C91A8 0710a0e1
    ldr      r0, [r0, #0x38]          @ 020C91AC 380090e5
    bl       obj_flags_set            @ 020C91B0 b3effeeb
    ldr      r0, [sl, #0x8c]          @ 020C91B4 8c009ae5
    mov      r1, r7                   @ 020C91B8 0710a0e1
    ldr      r0, [r0, #0x3c]          @ 020C91BC 3c0090e5
    bl       obj_flags_set            @ 020C91C0 afeffeeb
    ldr      r0, [sl, #0x8c]          @ 020C91C4 8c009ae5
    ldr      r0, [r0, #0xc]           @ 020C91C8 0c0090e5
    bl       sub_020892D0             @ 020C91CC 3f00ffeb
    ldr      r0, [sl, #0x8c]          @ 020C91D0 8c009ae5
    add      r1, sp, #0x14            @ 020C91D4 14108de2
    ldr      r0, [r0, #0x1cc]         @ 020C91D8 cc0190e5
    bl       sub_020C7B44             @ 020C91DC 58faffeb
    mov      r7, #8                   @ 020C91E0 0870a0e3
    str      r7, [sp]                 @ 020C91E4 00708de5
    str      r4, [sp, #4]             @ 020C91E8 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C91EC 8c009ae5
    mov      r8, #0x10                @ 020C91F0 1080a0e3
    ldrsh    r1, [sp, #0x18]          @ 020C91F4 f811dde1
    ldr      r0, [r0, #0xc]           @ 020C91F8 0c0090e5
    mov      r2, r8                   @ 020C91FC 0820a0e1
    mov      r3, r4                   @ 020C9200 0430a0e1
    bl       sub_020B8598             @ 020C9204 e3bcffeb
    str      r7, [sp]                 @ 020C9208 00708de5
    str      r4, [sp, #4]             @ 020C920C 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C9210 8c009ae5
    ldrsh    r1, [sp, #0x1a]          @ 020C9214 fa11dde1
    ldr      r0, [r0, #0xc]           @ 020C9218 0c0090e5
    mov      r2, r8                   @ 020C921C 0820a0e1
    mov      r3, r8                   @ 020C9220 0830a0e1
    bl       sub_020B8598             @ 020C9224 dbbcffeb
    str      r7, [sp]                 @ 020C9228 00708de5
    str      r4, [sp, #4]             @ 020C922C 04408de5
    ldr      r0, [sl, #0x8c]          @ 020C9230 8c009ae5
    ldrsh    r1, [sp, #0x1c]          @ 020C9234 fc11dde1
    ldr      r0, [r0, #0xc]           @ 020C9238 0c0090e5
    mov      r2, r8                   @ 020C923C 0820a0e1
    mov      r3, #0x20                @ 020C9240 2030a0e3
    bl       sub_020B8598             @ 020C9244 d3bcffeb
    ldrsh    r1, [sp, #0x1e]          @ 020C9248 fe11dde1
    ldrsh    r0, [sp, #0x20]          @ 020C924C f002dde1
    add      r0, r1, r0               @ 020C9250 000081e0
    lsl      r0, r0, #0x10            @ 020C9254 0008a0e1
    asr      r7, r0, #0x10            @ 020C9258 4078a0e1
    cmp      r7, #0                   @ 020C925C 000057e3
    ble      sub_020C9288             @ 020C9260 080000da
    ldr      r0, [pc, #0x484]         @ 020C9264 84049fe5
    mov      r1, r7                   @ 020C9268 0710a0e1
    cmp      r7, r0                   @ 020C926C 000057e1
    movge    r1, r0                   @ 020C9270 0010a0a1
    ldr      r0, [sl, #0x8c]          @ 020C9274 8c009ae5
    mov      r2, #0x1c                @ 020C9278 1c20a0e3
    ldr      r0, [r0, #0xc]           @ 020C927C 0c0090e5
    mov      r3, #0                   @ 020C9280 0030a0e3
    bl       sub_020B8650             @ 020C9284 f1bcffeb

@ ======================================================================
@ sub_020C9288  [arm]  addr=0x020C9288 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C92C8, sub_020B8650
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9288:
    .arm
    ldrsh    r1, [sp, #0x22]          @ 020C9288 f212dde1
    ldrsh    r0, [sp, #0x24]          @ 020C928C f402dde1
    ldr      r4, [pc, #0x458]         @ 020C9290 58449fe5
    add      r0, r1, r0               @ 020C9294 000081e0
    lsl      r0, r0, #0x10            @ 020C9298 0008a0e1
    asr      sb, r0, #0x10            @ 020C929C 4098a0e1
    cmp      sb, #0                   @ 020C92A0 000059e3
    ble      sub_020C92C8             @ 020C92A4 070000da
    ldr      r0, [sl, #0x8c]          @ 020C92A8 8c009ae5
    mov      r1, sb                   @ 020C92AC 0910a0e1
    ldr      r0, [r0, #0xc]           @ 020C92B0 0c0090e5
    cmp      sb, r4                   @ 020C92B4 040059e1
    movge    r1, r4                   @ 020C92B8 0410a0a1
    mov      r2, #0x1c                @ 020C92BC 1c20a0e3
    mov      r3, #0x10                @ 020C92C0 1030a0e3
    bl       sub_020B8650             @ 020C92C4 e1bcffeb

@ ======================================================================
@ sub_020C92C8  [arm]  addr=0x020C92C8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C9304, sub_020B8650
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C92C8:
    .arm
    ldrsh    r1, [sp, #0x26]          @ 020C92C8 f612dde1
    ldrsh    r0, [sp, #0x28]          @ 020C92CC f802dde1
    add      r0, r1, r0               @ 020C92D0 000081e0
    lsl      r0, r0, #0x10            @ 020C92D4 0008a0e1
    asr      r8, r0, #0x10            @ 020C92D8 4088a0e1
    cmp      r8, #0                   @ 020C92DC 000058e3
    ble      sub_020C9304             @ 020C92E0 070000da
    ldr      r0, [sl, #0x8c]          @ 020C92E4 8c009ae5
    mov      r1, r8                   @ 020C92E8 0810a0e1
    ldr      r0, [r0, #0xc]           @ 020C92EC 0c0090e5
    cmp      r8, r4                   @ 020C92F0 040058e1
    movge    r1, r4                   @ 020C92F4 0410a0a1
    mov      r2, #0x1c                @ 020C92F8 1c20a0e3
    mov      r3, #0x20                @ 020C92FC 2030a0e3
    bl       sub_020B8650             @ 020C9300 d2bcffeb

@ ======================================================================
@ sub_020C9304  [arm]  addr=0x020C9304 size=0x1EA  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_02106474, format_0210659C, sub_020892D0, sub_02090718
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9304:
    .arm
    mvn      r4, #0                   @ 020C9304 0040e0e3
    cmp      r6, r4                   @ 020C9308 040056e1
    addeq    sp, sp, #0x44            @ 020C930C 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9310 f08fbd08
    mov      r0, r6                   @ 020C9314 0600a0e1
    bl       sub_020AC8E4             @ 020C9318 718dffeb
    movs     r6, r0                   @ 020C931C 0060b0e1
    addeq    sp, sp, #0x44            @ 020C9320 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9324 f08fbd08
    ldrsh    r0, [r6, #4]             @ 020C9328 f400d6e1
    bl       sub_02106474             @ 020C932C 50f400eb
    ldr      r2, [sl, #0x8c]          @ 020C9330 8c209ae5
    str      r0, [sp, #0x10]          @ 020C9334 10008de5
    ldrsh    r1, [r6, #6]             @ 020C9338 f610d6e1
    ldr      r0, [r2, #0x18c]         @ 020C933C 8c0192e5
    bl       format_0210659C          @ 020C9340 95f400eb
    mov      fp, r0                   @ 020C9344 00b0a0e1
    ldr      r0, [sp, #0x10]          @ 020C9348 10009de5
    cmp      r0, #0                   @ 020C934C 000050e3
    cmpne    fp, #0                   @ 020C9350 00005b13
    addeq    sp, sp, #0x44            @ 020C9354 44d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9358 f08fbd08
    ldr      r0, [sl, #0x8c]          @ 020C935C 8c009ae5
    ldr      r0, [r0, #0x14]          @ 020C9360 140090e5
    bl       sub_020892D0             @ 020C9364 d9fffeeb
    ldr      r0, [sl, #0x8c]          @ 020C9368 8c009ae5
    ldr      r0, [r0]                 @ 020C936C 000090e5
    bl       sub_020892D0             @ 020C9370 d6fffeeb
    ldr      r0, [sl, #0x8c]          @ 020C9374 8c009ae5
    ldr      r0, [r0, #4]             @ 020C9378 040090e5
    bl       sub_020892D0             @ 020C937C d3fffeeb
    ldr      r0, [sl, #0x8c]          @ 020C9380 8c009ae5
    ldr      r0, [r0, #0x10]          @ 020C9384 100090e5
    bl       sub_020892D0             @ 020C9388 d0fffeeb
    ldr      r1, [sl, #0x8c]          @ 020C938C 8c109ae5
    mov      r0, fp                   @ 020C9390 0b00a0e1
    ldr      fp, [r1, #0x224]         @ 020C9394 24b291e5
    mov      r1, fp                   @ 020C9398 0b10a0e1
    add      r2, fp, #0x40            @ 020C939C 40208be2
    bl       sub_02090718             @ 020C93A0 dc1cffeb
    mov      r1, #0                   @ 020C93A4 0010a0e3
    ldr      r0, [sl, #0x8c]          @ 020C93A8 8c009ae5
    .thumb
loc_020C93AC:
    movs     r0, #1                   @ 020C93AC 0120
    b        loc_020C96F2             @ 020C93AE a0e1
    .word    0xE5900014          @ 020C93B0
    .word    0xE1A03001          @ 020C93B4
    .word    0xE58D000C          @ 020C93B8
    .word    0xE59D0010          @ 020C93BC
    .word    0xE58D4000          @ 020C93C0
    .word    0xE58D0004          @ 020C93C4
    .word    0xE59D000C          @ 020C93C8
    .word    0xEBFEFFAA          @ 020C93CC
    .word    0xE59D000C          @ 020C93D0
    .word    0xEBFEFFB2          @ 020C93D4
    .word    0xE3A01000          @ 020C93D8
    .word    0xE59A008C          @ 020C93DC
    .word    0xE1A02001          @ 020C93E0
    .word    0xE5900000          @ 020C93E4
    .word    0xE1A03001          @ 020C93E8
    .word    0xE58D0008          @ 020C93EC
    .word    0xE88D0810          @ 020C93F0
    .word    0xEBFEFFA0          @ 020C93F4
    .word    0xE59D0008          @ 020C93F8
    .word    0xEBFEFFA8          @ 020C93FC
    .word    0xE3A01000          @ 020C9400
    .word    0xE59A208C          @ 020C9404
    .word    0xE28B0040          @ 020C9408
    .word    0xE592B004          @ 020C940C
    .word    0xE1A02001          @ 020C9410
    .word    0xE58D4000          @ 020C9414
    .word    0xE58D0004          @ 020C9418
    .word    0xE1A0000B          @ 020C941C
    .word    0xE1A03001          @ 020C9420
    .word    0xEBFEFF94          @ 020C9424
    .word    0xE1A0000B          @ 020C9428
    .word    0xEBFEFF9C          @ 020C942C
    .word    0xE3A04008          @ 020C9430
    .word    0xE3A0B010          @ 020C9434
    .word    0xE58D4000          @ 020C9438
    .word    0xE3A00000          @ 020C943C
    .word    0xE58D0004          @ 020C9440
    .word    0xE59A008C          @ 020C9444
    .word    0xE1DD11F8          @ 020C9448
    .word    0xE5900010          @ 020C944C
    .word    0xE1A0200B          @ 020C9450
    .word    0xE3A03000          @ 020C9454
    .word    0xEBFFBC4E          @ 020C9458
    .word    0xE58D4000          @ 020C945C
    .word    0xE3A00000          @ 020C9460
    .word    0xE58D0004          @ 020C9464
    .word    0xE59A008C          @ 020C9468
    .word    0xE1DD11FA          @ 020C946C
    .word    0xE5900010          @ 020C9470
    .word    0xE1A0200B          @ 020C9474
    .word    0xE1A0300B          @ 020C9478
    .word    0xEBFFBC45          @ 020C947C
    .word    0xE58D4000          @ 020C9480
    .word    0xE3A00000          @ 020C9484
    .word    0xE58D0004          @ 020C9488
    .word    0xE59A008C          @ 020C948C
    .word    0xE1DD11FC          @ 020C9490
    .word    0xE5900010          @ 020C9494
    .word    0xE1A0200B          @ 020C9498
    .word    0xE3A03020          @ 020C949C
    .word    0xEBFFBC3C          @ 020C94A0
    .word    0xE596000C          @ 020C94A4
    .word    0xE3550000          @ 020C94A8
    .word    0xE1D010F4          @ 020C94AC
    .word    0x01DD02F0          @ 020C94B0
    .word    0xE59FB234          @ 020C94B4
    .word    0x11DD01FE          @ 020C94B8
    .word    0xE0810000          @ 020C94BC
    .word    0xE1A00800          @ 020C94C0
    .word    0xE1A04840          @ 020C94C4
    .word    0xE3540000          @ 020C94C8
    .word    0xDA000018          @ 020C94CC
    .word    0xE1540007          @ 020C94D0
    .word    0xC59A008C          @ 020C94D4
    .word    0xE3A01003          @ 020C94D8
    .word    0xC2800C02          @ 020C94DC
    .word    0xC1D011F8          @ 020C94E0
    .word    0xCA000003          @ 020C94E4
    .word    0xE1540007          @ 020C94E8
    .hword   0x008C              @ 020C94EC

@ ======================================================================
@ sub_020C94EE  [thumb]  addr=0x020C94EE size=0x8C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C94EE:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 020C94EE 9ab5
    lsrs     r2, r0, #0x10            @ 020C94F0 020c
    uxth     r0, r0                   @ 020C94F2 80b2
    asrs     r2, r7, #7               @ 020C94F4 fa11
    cbz      r0, #0x20c952e           @ 020C94F6 d0b1
    lsls     r4, r1, #2               @ 020C94F8 8c00
    b        loc_020C9032             @ 020C94FA 9ae5
    .word    0xE5900010          @ 020C94FC
    .word    0xEBFFBB8F          @ 020C9500
    .word    0xE59A008C          @ 020C9504
    .word    0xE154000B          @ 020C9508
    .word    0xA1A0400B          @ 020C950C
    .word    0xE5900010          @ 020C9510
    .word    0xE1A01004          @ 020C9514
    .word    0xE3A0201C          @ 020C9518
    .word    0xE3A03000          @ 020C951C
    .word    0xEBFFBC4A          @ 020C9520
    .word    0xE59A008C          @ 020C9524
    .word    0xE3A01003          @ 020C9528
    .word    0xE5900010          @ 020C952C
    .word    0xEBFFBB83          @ 020C9530
    .word    0xE596000C          @ 020C9534
    .word    0xE3550000          @ 020C9538
    .word    0xE1D010F6          @ 020C953C
    .word    0x01DD02F4          @ 020C9540
    .word    0x11DD02F2          @ 020C9544
    .word    0xE0810000          @ 020C9548
    .word    0xE1A00800          @ 020C954C
    .word    0xE1A04840          @ 020C9550
    .word    0xE3540000          @ 020C9554
    .word    0xDA000018          @ 020C9558
    .word    0xE1540009          @ 020C955C
    .word    0xC59A008C          @ 020C9560
    .word    0xE3A01003          @ 020C9564
    .word    0xC2800C02          @ 020C9568
    .word    0xC1D011F8          @ 020C956C
    .word    0xCA000003          @ 020C9570
    .word    0xE1540009          @ 020C9574
    .hword   0x008C              @ 020C9578

@ ======================================================================
@ sub_020C957A  [thumb]  addr=0x020C957A size=0x8C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C957A:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 020C957A 9ab5
    lsrs     r2, r0, #0x10            @ 020C957C 020c
    uxth     r0, r0                   @ 020C957E 80b2
    asrs     r2, r7, #7               @ 020C9580 fa11
    cbz      r0, #0x20c95ba           @ 020C9582 d0b1
    lsls     r4, r1, #2               @ 020C9584 8c00
    b        loc_020C90BE             @ 020C9586 9ae5
    .word    0xE5900010          @ 020C9588
    .word    0xEBFFBB6C          @ 020C958C
    .word    0xE59A008C          @ 020C9590
    .word    0xE154000B          @ 020C9594
    .word    0xA1A0400B          @ 020C9598
    .word    0xE5900010          @ 020C959C
    .word    0xE1A01004          @ 020C95A0
    .word    0xE3A0201C          @ 020C95A4
    .word    0xE3A03010          @ 020C95A8
    .word    0xEBFFBC27          @ 020C95AC
    .word    0xE59A008C          @ 020C95B0
    .word    0xE3A01003          @ 020C95B4
    .word    0xE5900010          @ 020C95B8
    .word    0xEBFFBB60          @ 020C95BC
    .word    0xE596000C          @ 020C95C0
    .word    0xE3550000          @ 020C95C4
    .word    0xE1D010F8          @ 020C95C8
    .word    0x01DD02F8          @ 020C95CC
    .word    0x11DD02F6          @ 020C95D0
    .word    0xE0810000          @ 020C95D4
    .word    0xE1A00800          @ 020C95D8
    .word    0xE1A04840          @ 020C95DC
    .word    0xE3540000          @ 020C95E0
    .word    0xDA000018          @ 020C95E4
    .word    0xE1540008          @ 020C95E8
    .word    0xC59A008C          @ 020C95EC
    .word    0xE3A01003          @ 020C95F0
    .word    0xC2800C02          @ 020C95F4
    .word    0xC1D011F8          @ 020C95F8
    .word    0xCA000003          @ 020C95FC
    .word    0xE1540008          @ 020C9600
    .hword   0x008C              @ 020C9604

@ ======================================================================
@ sub_020C9606  [thumb]  addr=0x020C9606 size=0xEE  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C9606:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 020C9606 9ab5
    lsrs     r2, r0, #0x10            @ 020C9608 020c
    uxth     r0, r0                   @ 020C960A 80b2
    asrs     r2, r7, #7               @ 020C960C fa11
    cbz      r0, #0x20c9646           @ 020C960E d0b1
    lsls     r4, r1, #2               @ 020C9610 8c00
    b        loc_020C914A             @ 020C9612 9ae5
    .word    0xE5900010          @ 020C9614
    .word    0xEBFFBB49          @ 020C9618
    .word    0xE59A008C          @ 020C961C
    .word    0xE154000B          @ 020C9620
    .word    0xA1A0400B          @ 020C9624
    .word    0xE5900010          @ 020C9628
    .word    0xE1A01004          @ 020C962C
    .word    0xE3A0201C          @ 020C9630
    .word    0xE3A03020          @ 020C9634
    .word    0xEBFFBC04          @ 020C9638
    .word    0xE59A008C          @ 020C963C
    .word    0xE3A01003          @ 020C9640
    .word    0xE5900010          @ 020C9644
    .word    0xEBFFBB3D          @ 020C9648
    .word    0xE59A008C          @ 020C964C
    .word    0xE3A04002          @ 020C9650
    .word    0xE590002C          @ 020C9654
    .word    0xE1A01004          @ 020C9658
    .word    0xEBFEEE92          @ 020C965C
    .word    0xE59A008C          @ 020C9660
    .word    0xE1A01004          @ 020C9664
    .word    0xE5900030          @ 020C9668
    .word    0xEBFEEE8E          @ 020C966C
    .word    0xE59A008C          @ 020C9670
    .word    0xE1A01004          @ 020C9674
    .word    0xE5900034          @ 020C9678
    .word    0xEBFEEE8A          @ 020C967C
    .word    0xE59A008C          @ 020C9680
    .word    0xE1A01004          @ 020C9684
    .word    0xE5900038          @ 020C9688
    .word    0xEBFEEE86          @ 020C968C
    .word    0xE59A008C          @ 020C9690
    .word    0xE1A01004          @ 020C9694
    .word    0xE590003C          @ 020C9698
    .word    0xEBFEEE82          @ 020C969C
    .word    0xE596000C          @ 020C96A0
    .word    0xE1D000F0          @ 020C96A4
    .word    0xEBFFFAD4          @ 020C96A8
    .word    0xE1A01000          @ 020C96AC
    .word    0xE2440003          @ 020C96B0
    .word    0xE1510000          @ 020C96B4
    .word    0x0A000002          @ 020C96B8
    .word    0xE59A008C          @ 020C96BC
    .word    0xE590002C          @ 020C96C0
    .word    0xEBFEEE0D          @ 020C96C4
    .word    0xE1D610D2          @ 020C96C8
    .word    0xE28D202A          @ 020C96CC
    .word    0xE3A00007          @ 020C96D0
    .word    0xEBFFF5D5          @ 020C96D4
    .word    0xE59A008C          @ 020C96D8
    .word    0xE1DD14B2          @ 020C96DC
    .word    0xE5900030          @ 020C96E0
    .word    0xEBFEEE05          @ 020C96E4
    .word    0xE28DD044          @ 020C96E8
    .word    0xE8BD8FF0          @ 020C96EC
    .hword   0x03E7              @ 020C96F0
loc_020C96F2:
    movs     r0, r0                   @ 020C96F2 0000

@ ======================================================================
@ sub_020C96F4  [thumb]  addr=0x020C96F4 size=0x2  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C96F4:
    .thumb
    mvns     r0, r7                   @ 020C96F4 f843

