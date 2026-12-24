@ FILE 071_unknown_020C9A0C.s  addr=0x020C9A0C-0x020CB0A0  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020C9A0C  [arm]  addr=0x020C9A0C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020C9AC4, sub_020C9D74, sub_020C9F00
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C9A0C:
    .arm
    push     {r4, lr}                 @ 020C9A0C 10402de9
    bl       task_get_current         @ 020C9A10 cabdfeeb
    mov      r4, r0                   @ 020C9A14 0040a0e1
    ldr      r1, [r4, #0x8c]          @ 020C9A18 8c1094e5
    ldr      r1, [r1, #0x1d4]         @ 020C9A1C d41191e5
    tst      r1, #4                   @ 020C9A20 040011e3
    popne    {r4, pc}                 @ 020C9A24 1080bd18
    bl       sub_020C9AC4             @ 020C9A28 250000eb
    ldr      r0, [r4, #0x34]          @ 020C9A2C 340094e5
    cmp      r0, #0xf                 @ 020C9A30 0f0050e3
    mov      r0, r4                   @ 020C9A34 0400a0e1
    bne      loc_020C9A44             @ 020C9A38 0100001a
    bl       sub_020C9D74             @ 020C9A3C cc0000eb
    pop      {r4, pc}                 @ 020C9A40 1080bde8
loc_020C9A44:
    bl       sub_020C9F00             @ 020C9A44 2d0100eb
    pop      {r4, pc}                 @ 020C9A48 1080bde8

@ ======================================================================
@ sub_020C9A4C  [arm]  addr=0x020C9A4C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020B8308, resource_ref_release, thunk_02092F3C, sub_020C6B4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020C9A4C:
    .arm
    push     {r3, r4, r5, lr}         @ 020C9A4C 38402de9
    bl       task_get_current         @ 020C9A50 babdfeeb
    mov      r4, r0                   @ 020C9A54 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020C9A58 8c0094e5
    ldr      r0, [r0]                 @ 020C9A5C 000090e5
    bl       sub_020B8308             @ 020C9A60 28baffeb
    mov      r5, #0                   @ 020C9A64 0050a0e3
    mov      r0, r5                   @ 020C9A68 0500a0e1
    bl       resource_ref_release     @ 020C9A6C ccfcfeeb
    bl       thunk_02092F3C           @ 020C9A70 3125ffeb
    mov      r0, r4                   @ 020C9A74 0400a0e1
    mov      r1, #1                   @ 020C9A78 0110a0e3
    bl       sub_020C6B4C             @ 020C9A7C 32f4ffeb

@ ======================================================================
@ sub_020C9A80  [arm]  addr=0x020C9A80 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8F48, sub_020C9A80, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9A80:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020C9A80 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020C9A84 050180e0
    ldr      r0, [r0, #0x124]         @ 020C9A88 240190e5
    bl       thunk_020B8F48           @ 020C9A8C 2dbdffeb
    add      r0, r5, #1               @ 020C9A90 010085e2
    lsl      r0, r0, #0x10            @ 020C9A94 0008a0e1
    asr      r5, r0, #0x10            @ 020C9A98 4058a0e1
    cmp      r5, #2                   @ 020C9A9C 020055e3
    blt      sub_020C9A80             @ 020C9AA0 f6ffffba
    mov      r5, #1                   @ 020C9AA4 0150a0e3
    mov      r0, r4                   @ 020C9AA8 0400a0e1
    mov      r1, r5                   @ 020C9AAC 0510a0e1
    bl       sub_020C7EFC             @ 020C9AB0 11f9ffeb
    mov      r0, r4                   @ 020C9AB4 0400a0e1
    mov      r1, r5                   @ 020C9AB8 0510a0e1
    bl       sub_020C812C             @ 020C9ABC 9af9ffeb
    pop      {r3, r4, r5, pc}         @ 020C9AC0 3880bde8

@ ======================================================================
@ sub_020C9AC4  [arm]  addr=0x020C9AC4 size=0x1E4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020B8A98, sub_0209310C, sub_020936E4, sub_020C9CA8, sub_020AC8E4, sub_02106474, sub_02093398, sub_020C6D98 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9AC4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020C9AC4 f84f2de9
    sub      sp, sp, #0x10            @ 020C9AC8 10d04de2
    mov      sl, r0                   @ 020C9ACC 00a0a0e1
    ldr      r1, [sl, #0x8c]          @ 020C9AD0 8c109ae5
    add      r0, r1, #0x200           @ 020C9AD4 020c81e2
    ldrsh    r0, [r0, #0x10]          @ 020C9AD8 f001d0e1
    cmp      r0, #0                   @ 020C9ADC 000050e3
    addle    sp, sp, #0x10            @ 020C9AE0 10d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9AE4 f88fbdd8
    add      r0, r1, #0x19c           @ 020C9AE8 670f81e2
    bl       sub_020B8A98             @ 020C9AEC e9bbffeb
    ldr      r1, [sl, #0x8c]          @ 020C9AF0 8c109ae5
    add      r2, sp, #8               @ 020C9AF4 08208de2
    add      r0, r1, #0x100           @ 020C9AF8 010c81e2
    ldrsh    r0, [r0, #0xa2]          @ 020C9AFC f20ad0e1
    cmp      r0, #1                   @ 020C9B00 010050e3
    ldreq    r0, [r1, #0x1d4]         @ 020C9B04 d4019105
    orreq    r0, r0, #2               @ 020C9B08 02008003
    streq    r0, [r1, #0x1d4]         @ 020C9B0C d4018105
    add      r0, sp, #0xc             @ 020C9B10 0c008de2
    add      r1, sp, #0xa             @ 020C9B14 0a108de2
    bl       sub_0209310C             @ 020C9B18 7b25ffeb
    bl       sub_020936E4             @ 020C9B1C f026ffeb
    cmp      r0, #1                   @ 020C9B20 010050e3
    beq      loc_020C9B3C             @ 020C9B24 0400000a
    ldr      r0, [sl, #0x8c]          @ 020C9B28 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020C9B2C d40190e5
    tst      r0, #1                   @ 020C9B30 010010e3
    addeq    sp, sp, #0x10            @ 020C9B34 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9B38 f88fbd08
loc_020C9B3C:
    ldr      r2, [sl, #0x8c]          @ 020C9B3C 8c209ae5
    ldrsh    r1, [sp, #0xc]           @ 020C9B40 fc10dde1
    add      r0, r2, #0x200           @ 020C9B44 020c82e2
    ldrsh    r0, [r0, #0x10]          @ 020C9B48 f001d0e1
    ldr      r6, [r2, #0x1c4]         @ 020C9B4C c46192e5
    cmp      r1, #0                   @ 020C9B50 000051e3
    str      r0, [sp, #4]             @ 020C9B54 04008de5
    mov      r8, #0                   @ 020C9B58 0080a0e3
    ble      sub_020C9CA8             @ 020C9B5C 510000da
    mov      r4, r8                   @ 020C9B60 0840a0e1
    mov      fp, #1                   @ 020C9B64 01b0a0e3
loc_020C9B68:
    ldrsh    r0, [sp, #0xa]           @ 020C9B68 fa00dde1
    mov      r5, #0                   @ 020C9B6C 0050a0e3
    add      r1, r8, r0               @ 020C9B70 001088e0
    mov      r0, #0x1c                @ 020C9B74 1c00a0e3
    mla      r2, r1, r0, r6           @ 020C9B78 916022e0
    ldrsh    r0, [r2, #4]             @ 020C9B7C f400d2e1
    cmp      r0, #0                   @ 020C9B80 000050e3
    beq      loc_020C9B94             @ 020C9B84 0200000a
    ldrh     r0, [r2, #6]             @ 020C9B88 b600d2e1
    tst      r0, #1                   @ 020C9B8C 010010e3
    beq      loc_020C9B98             @ 020C9B90 0000000a
loc_020C9B94:
    mov      r5, #1                   @ 020C9B94 0150a0e3
loc_020C9B98:
    ldrsh    r0, [r2]                 @ 020C9B98 f000d2e1
    bl       sub_020AC8E4             @ 020C9B9C 508bffeb
    mov      r7, r0                   @ 020C9BA0 0070a0e1
    ldrsh    r0, [r7, #4]             @ 020C9BA4 f400d7e1
    bl       sub_02106474             @ 020C9BA8 31f200eb
    str      r0, [sp]                 @ 020C9BAC 00008de5
    mov      r0, r8                   @ 020C9BB0 0800a0e1
    mov      r1, r4                   @ 020C9BB4 0410a0e1
    mov      r2, #0x20                @ 020C9BB8 2020a0e3
    mov      r3, r5                   @ 020C9BBC 0530a0e1
    bl       sub_02093398             @ 020C9BC0 f425ffeb
    ldr      r0, [r7, #0xc]           @ 020C9BC4 0c0097e5
    ldrh     r0, [r0]                 @ 020C9BC8 b000d0e1
    bl       sub_020C6D98             @ 020C9BCC 71f4ffeb
    mov      r1, r0                   @ 020C9BD0 0010a0e1
    mov      r0, r8                   @ 020C9BD4 0800a0e1
    bl       thunk_0209320C           @ 020C9BD8 8b25ffeb
    mov      r0, #0xa                 @ 020C9BDC 0a00a0e3
    mul      r7, r8, r0               @ 020C9BE0 980007e0
    ldr      r1, [sl, #0x8c]          @ 020C9BE4 8c109ae5
    mov      r2, #0xa                 @ 020C9BE8 0a20a0e3
    ldr      r0, [r1, #0x224]         @ 020C9BEC 240291e5
    mov      r1, r4                   @ 020C9BF0 0410a0e1
    add      sb, r0, r7               @ 020C9BF4 079080e0
    mov      r0, sb                   @ 020C9BF8 0900a0e1
    bl       mi_cpu_fill8             @ 020C9BFC e1f8fceb
    ldrsh    r0, [sp, #0xa]           @ 020C9C00 fa00dde1
    mov      r1, sb                   @ 020C9C04 0910a0e1
    mov      r2, fp                   @ 020C9C08 0b20a0e1
    add      r3, r8, r0               @ 020C9C0C 003088e0
    mov      r0, #0x1c                @ 020C9C10 1c00a0e3
    mla      r0, r3, r0, r6           @ 020C9C14 936020e0
    ldrsh    r0, [r0, #4]             @ 020C9C18 f400d0e1
    bl       sub_02093534             @ 020C9C1C 4426ffeb
    str      sb, [sp]                 @ 020C9C20 00908de5
    mov      r0, r8                   @ 020C9C24 0800a0e1
    mov      r1, fp                   @ 020C9C28 0b10a0e1
    mov      r2, #0x80                @ 020C9C2C 8020a0e3
    mov      r3, r5                   @ 020C9C30 0530a0e1
    bl       sub_02093398             @ 020C9C34 d725ffeb
    ldr      r2, [sl, #0x8c]          @ 020C9C38 8c209ae5
    add      r0, r7, #0x3c            @ 020C9C3C 3c0087e2
    ldr      r3, [r2, #0x224]         @ 020C9C40 243292e5
    mov      r1, r4                   @ 020C9C44 0410a0e1
    add      r7, r3, r0               @ 020C9C48 007083e0
    mov      r2, #0xa                 @ 020C9C4C 0a20a0e3
    mov      r0, r7                   @ 020C9C50 0700a0e1
    bl       mi_cpu_fill8             @ 020C9C54 cbf8fceb
    ldrsh    r0, [sp, #0xa]           @ 020C9C58 fa00dde1
    mov      r1, r7                   @ 020C9C5C 0710a0e1
    mov      r2, fp                   @ 020C9C60 0b20a0e1
    add      r3, r8, r0               @ 020C9C64 003088e0
    mov      r0, #0x1c                @ 020C9C68 1c00a0e3
    mla      r0, r3, r0, r6           @ 020C9C6C 936020e0
    ldrsh    r0, [r0, #2]             @ 020C9C70 f200d0e1
    bl       sub_02093534             @ 020C9C74 2e26ffeb
    str      r7, [sp]                 @ 020C9C78 00708de5
    mov      r3, r5                   @ 020C9C7C 0530a0e1
    mov      r0, r8                   @ 020C9C80 0800a0e1
    mov      r1, #2                   @ 020C9C84 0210a0e3
    mov      r2, #0xb8                @ 020C9C88 b820a0e3
    bl       sub_02093398             @ 020C9C8C c125ffeb
    add      r0, r8, #1               @ 020C9C90 010088e2
    lsl      r0, r0, #0x10            @ 020C9C94 0008a0e1
    ldrsh    r1, [sp, #0xc]           @ 020C9C98 fc10dde1
    asr      r8, r0, #0x10            @ 020C9C9C 4088a0e1
    cmp      r1, r0, asr #16          @ 020C9CA0 400851e1
    bgt      loc_020C9B68             @ 020C9CA4 afffffca

@ ======================================================================
@ sub_020C9CA8  [arm]  addr=0x020C9CA8 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02092F8C, sub_020B8A78
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9CA8:
    .arm
    ldrsh    r3, [sp, #0xa]           @ 020C9CA8 fa30dde1
    ldrsh    r2, [sp, #8]             @ 020C9CAC f820dde1
    ldr      r1, [sl, #0x8c]          @ 020C9CB0 8c109ae5
    mov      r0, #0x1c                @ 020C9CB4 1c00a0e3
    add      r2, r3, r2               @ 020C9CB8 022083e0
    mul      r0, r2, r0               @ 020C9CBC 920000e0
    ldrsh    r2, [r6, r0]             @ 020C9CC0 f02096e1
    ldr      r0, [sp, #4]             @ 020C9CC4 04009de5
    add      r1, r1, #0x200           @ 020C9CC8 021c81e2
    strh     r2, [r1, #0x18]          @ 020C9CCC b821c1e1
    ldr      r1, [sl, #0x8c]          @ 020C9CD0 8c109ae5
    ldrsh    r3, [sp, #0xa]           @ 020C9CD4 fa30dde1
    ldrsh    r2, [sp, #8]             @ 020C9CD8 f820dde1
    add      r1, r1, #0x200           @ 020C9CDC 021c81e2
    add      r2, r3, r2               @ 020C9CE0 022083e0
    strh     r2, [r1, #0x1a]          @ 020C9CE4 ba21c1e1
    ldr      r1, [sl, #0x8c]          @ 020C9CE8 8c109ae5
    ldrsh    r2, [sp, #8]             @ 020C9CEC f820dde1
    add      r1, r1, #0x200           @ 020C9CF0 021c81e2
    strh     r2, [r1, #0x1c]          @ 020C9CF4 bc21c1e1
    bl       sub_02092F8C             @ 020C9CF8 a324ffeb
    ldr      r1, [sl, #0x8c]          @ 020C9CFC 8c109ae5
    mov      r2, #0                   @ 020C9D00 0020a0e3
    ldr      r0, [r1, #0x1d4]         @ 020C9D04 d40191e5
    sub      r3, r2, #1               @ 020C9D08 013042e2
    bic      r0, r0, #1               @ 020C9D0C 0100c0e3
    str      r0, [r1, #0x1d4]         @ 020C9D10 d40181e5
    ldr      r0, [sl, #0x8c]          @ 020C9D14 8c009ae5
    mov      r1, #0xf                 @ 020C9D18 0f10a0e3
    add      r0, r0, #0x19c           @ 020C9D1C 670f80e2
    bl       sub_020B8A78             @ 020C9D20 54bbffeb
    add      sp, sp, #0x10            @ 020C9D24 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020C9D28 f88fbde8

@ ======================================================================
@ sub_020C9D2C  [arm]  addr=0x020C9D2C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBA54
@   - Called from 2 known site(s)
@ ======================================================================
sub_020C9D2C:
    .arm
    stmdb    sp!, {lr}                @ 020C9D2C 00402de9
    sub      sp, sp, #0x14            @ 020C9D30 14d04de2
    mov      r3, #1                   @ 020C9D34 0130a0e3
    add      r2, sp, #4               @ 020C9D38 04208de2
    sub      ip, sp, #0xc             @ 020C9D3C 0cc04de2
    mov      lr, r0                   @ 020C9D40 00e0a0e1
    str      r3, [sp, #4]             @ 020C9D44 04308de5
    strh     r1, [sp, #0xc]           @ 020C9D48 bc10cde1
    ldm      r2, {r0, r1, r2, r3}     @ 020C9D4C 0f0092e8
    stm      ip, {r0, r1, r2, r3}     @ 020C9D50 0f008ce8
    ldr      r0, [lr, #0x1c]          @ 020C9D54 1c009ee5
    ldm      ip, {r1, r2, r3}         @ 020C9D58 0e009ce8
    rsb      r0, r0, #1               @ 020C9D5C 010060e2
    lsl      r0, r0, #0x10            @ 020C9D60 0008a0e1
    asr      r0, r0, #0x10            @ 020C9D64 4008a0e1
    bl       sub_020BBA54             @ 020C9D68 39c7ffeb
    add      sp, sp, #0x14            @ 020C9D6C 14d08de2
    ldm      sp!, {pc}                @ 020C9D70 0080bde8

@ ======================================================================
@ sub_020C9D74  [arm]  addr=0x020C9D74 size=0xD0  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0207A3C0, thunk_020CA0DC, sub_020B8C20, sub_020C9E64, sub_020C9E44, sub_020C7E30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9D74:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C9D74 f8402de9
    mov      r6, r0                   @ 020C9D78 0060a0e1
    ldr      r0, [r6, #0x8c]          @ 020C9D7C 8c0096e5
    mov      r4, #0                   @ 020C9D80 0040a0e3
    ldr      r0, [r0, #0x1d4]         @ 020C9D84 d40190e5
    tst      r0, #0x10000000          @ 020C9D88 010210e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020C9D8C f880bd18
    bl       thunk_0207A3C0           @ 020C9D90 8ac1feeb
    mov      r5, r0                   @ 020C9D94 0050a0e1
    mov      r0, r4                   @ 020C9D98 0400a0e1
    bl       thunk_020CA0DC           @ 020C9D9C ce0000eb
    mov      r7, #7                   @ 020C9DA0 0770a0e3
    mov      r1, r0                   @ 020C9DA4 0010a0e1
    mov      r0, r4                   @ 020C9DA8 0400a0e1
    mov      r2, r7                   @ 020C9DAC 0720a0e1
    bl       sub_020B8C20             @ 020C9DB0 9abbffeb
    mov      r0, r4                   @ 020C9DB4 0400a0e1
    bl       thunk_020CA0DC           @ 020C9DB8 c70000eb
    mov      r2, r7                   @ 020C9DBC 0720a0e1
    mov      r7, #1                   @ 020C9DC0 0170a0e3
    mov      r1, r0                   @ 020C9DC4 0010a0e1
    mov      r0, r7                   @ 020C9DC8 0700a0e1
    bl       sub_020B8C20             @ 020C9DCC 93bbffeb
    ldr      r1, [r6, #0x8c]          @ 020C9DD0 8c1096e5
    mov      r3, r4                   @ 020C9DD4 0430a0e1
    add      r2, r1, #0x200           @ 020C9DD8 022c81e2
    ldrsh    r2, [r2, #0x1c]          @ 020C9DDC fc21d2e1
    cmp      r0, r2                   @ 020C9DE0 020050e1
    moveq    r3, r7                   @ 020C9DE4 0730a001
    tst      r5, #1                   @ 020C9DE8 010015e3
    bne      loc_020C9DF8             @ 020C9DEC 0100001a
    cmp      r3, #1                   @ 020C9DF0 010053e3
    bne      loc_020C9E50             @ 020C9DF4 1500001a
loc_020C9DF8:
    add      r2, r1, #0x200           @ 020C9DF8 022c81e2
    ldrsh    r0, [r2, #0x10]          @ 020C9DFC f001d2e1
    cmp      r0, #0                   @ 020C9E00 000050e3
    ble      sub_020C9E64             @ 020C9E04 160000da
    ldrsh    r3, [r2, #0x1a]          @ 020C9E08 fa31d2e1
    ldr      r5, [r1, #0x1c4]         @ 020C9E0C c45191e5
    mov      r0, #0x1c                @ 020C9E10 1c00a0e3
    smlabb   r3, r3, r0, r5           @ 020C9E14 835003e1
    ldrsh    r0, [r3, #4]             @ 020C9E18 f400d3e1
    cmp      r0, #0                   @ 020C9E1C 000050e3
    ble      sub_020C9E44             @ 020C9E20 070000da
    ldrh     r0, [r3, #6]             @ 020C9E24 b600d3e1
    tst      r0, #1                   @ 020C9E28 010010e3
    bne      sub_020C9E44             @ 020C9E2C 0400001a
    ldrsh    r2, [r2, #0x18]          @ 020C9E30 f821d2e1
    ldr      r0, [r1, #0x1cc]         @ 020C9E34 cc0191e5
    mov      r1, #0                   @ 020C9E38 0010a0e3
    bl       sub_020C7E30             @ 020C9E3C fbf7ffeb
    b        loc_020C9E60             @ 020C9E40 060000ea

@ ======================================================================
@ sub_020C9E44  [arm]  addr=0x020C9E44 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8F60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9E44:
    .arm
    mov      r0, #3                   @ 020C9E44 0300a0e3
    bl       sub_020B8F60             @ 020C9E48 44bcffeb
    b        sub_020C9E64             @ 020C9E4C 040000ea
loc_020C9E50:
    tst      r5, #2                   @ 020C9E50 020015e3
    bne      loc_020C9E60             @ 020C9E54 0100001a
    cmp      r0, #6                   @ 020C9E58 060050e3
    bne      sub_020C9E64             @ 020C9E5C 0000001a
loc_020C9E60:
    mov      r4, #1                   @ 020C9E60 0140a0e3

@ ======================================================================
@ sub_020C9E64  [arm]  addr=0x020C9E64 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8314, sub_0208C1D4, sub_020C9D2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9E64:
    .arm
    cmp      r4, #0                   @ 020C9E64 000054e3
    beq      loc_020C9EC0             @ 020C9E68 1400000a
    ldr      r1, [r6, #0x8c]          @ 020C9E6C 8c1096e5
    cmp      r4, #1                   @ 020C9E70 010054e3
    ldr      r0, [r1, #0x1d4]         @ 020C9E74 d40191e5
    orr      r0, r0, #2               @ 020C9E78 020080e3
    str      r0, [r1, #0x1d4]         @ 020C9E7C d40181e5
    bne      loc_020C9EC0             @ 020C9E80 0e00001a
    bl       sub_020C8314             @ 020C9E84 22f9ffeb
    ldr      r0, [r6, #0x8c]          @ 020C9E88 8c0096e5
    mov      r1, #0xd                 @ 020C9E8C 0d10a0e3
    str      r1, [r0, #0x1d8]         @ 020C9E90 d81180e5
    ldr      r0, [r6, #0x8c]          @ 020C9E94 8c0096e5
    add      r0, r0, #0x200           @ 020C9E98 020c80e2
    ldrsh    r0, [r0, #0x10]          @ 020C9E9C f001d0e1
    cmp      r0, #0                   @ 020C9EA0 000050e3
    bne      loc_020C9EB0             @ 020C9EA4 0100001a
    mov      r0, #2                   @ 020C9EA8 0200a0e3
    bl       sub_0208C1D4             @ 020C9EAC c808ffeb
loc_020C9EB0:
    ldr      r1, [r6, #0x8c]          @ 020C9EB0 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020C9EB4 d40191e5
    orr      r0, r0, #4               @ 020C9EB8 040080e3
    str      r0, [r1, #0x1d4]         @ 020C9EBC d40181e5
loc_020C9EC0:
    ldr      r2, [r6, #0x8c]          @ 020C9EC0 8c2096e5
    add      r0, r2, #0x200           @ 020C9EC4 020c82e2
    ldrsh    r1, [r0, #0x10]          @ 020C9EC8 f011d0e1
    cmp      r1, #0                   @ 020C9ECC 000051e3
    pople    {r3, r4, r5, r6, r7, pc} @ 020C9ED0 f880bdd8
    ldr      r1, [r2, #0x1d4]         @ 020C9ED4 d41192e5
    tst      r1, #2                   @ 020C9ED8 020011e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020C9EDC f880bd08
    ldrsh    r1, [r0, #0x18]          @ 020C9EE0 f811d0e1
    mov      r0, r6                   @ 020C9EE4 0600a0e1
    bl       sub_020C9D2C             @ 020C9EE8 8fffffeb
    ldr      r1, [r6, #0x8c]          @ 020C9EEC 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020C9EF0 d40191e5
    bic      r0, r0, #2               @ 020C9EF4 0200c0e3
    str      r0, [r1, #0x1d4]         @ 020C9EF8 d40181e5
    pop      {r3, r4, r5, r6, r7, pc} @ 020C9EFC f880bde8

@ ======================================================================
@ sub_020C9F00  [arm]  addr=0x020C9F00 size=0xD4  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0207A3C0, thunk_020CA0DC, sub_020B8C20, sub_020C9FF4, sub_020C9FD4, sub_020C7E30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9F00:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020C9F00 f8402de9
    mov      r6, r0                   @ 020C9F04 0060a0e1
    ldr      r0, [r6, #0x8c]          @ 020C9F08 8c0096e5
    mov      r4, #0                   @ 020C9F0C 0040a0e3
    ldr      r0, [r0, #0x1d4]         @ 020C9F10 d40190e5
    tst      r0, #0x10000000          @ 020C9F14 010210e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020C9F18 f880bd18
    bl       thunk_0207A3C0           @ 020C9F1C 27c1feeb
    mov      r5, r0                   @ 020C9F20 0050a0e1
    mov      r0, r4                   @ 020C9F24 0400a0e1
    bl       thunk_020CA0DC           @ 020C9F28 6b0000eb
    mov      r7, #7                   @ 020C9F2C 0770a0e3
    mov      r1, r0                   @ 020C9F30 0010a0e1
    mov      r0, r4                   @ 020C9F34 0400a0e1
    mov      r2, r7                   @ 020C9F38 0720a0e1
    bl       sub_020B8C20             @ 020C9F3C 37bbffeb
    mov      r0, r4                   @ 020C9F40 0400a0e1
    bl       thunk_020CA0DC           @ 020C9F44 640000eb
    mov      r2, r7                   @ 020C9F48 0720a0e1
    mov      r7, #1                   @ 020C9F4C 0170a0e3
    mov      r1, r0                   @ 020C9F50 0010a0e1
    mov      r0, r7                   @ 020C9F54 0700a0e1
    bl       sub_020B8C20             @ 020C9F58 30bbffeb
    ldr      r1, [r6, #0x8c]          @ 020C9F5C 8c1096e5
    mov      r3, r4                   @ 020C9F60 0430a0e1
    add      r2, r1, #0x200           @ 020C9F64 022c81e2
    ldrsh    r2, [r2, #0x1c]          @ 020C9F68 fc21d2e1
    cmp      r0, r2                   @ 020C9F6C 020050e1
    moveq    r3, r7                   @ 020C9F70 0730a001
    tst      r5, #1                   @ 020C9F74 010015e3
    bne      loc_020C9F84             @ 020C9F78 0100001a
    cmp      r3, #1                   @ 020C9F7C 010053e3
    bne      loc_020C9FE0             @ 020C9F80 1600001a
loc_020C9F84:
    add      r2, r1, #0x200           @ 020C9F84 022c81e2
    ldrsh    r0, [r2, #0x10]          @ 020C9F88 f001d2e1
    cmp      r0, #0                   @ 020C9F8C 000050e3
    ble      sub_020C9FF4             @ 020C9F90 170000da
    ldrsh    r3, [r2, #0x1a]          @ 020C9F94 fa31d2e1
    ldr      r5, [r1, #0x1c4]         @ 020C9F98 c45191e5
    mov      r0, #0x1c                @ 020C9F9C 1c00a0e3
    smlabb   r3, r3, r0, r5           @ 020C9FA0 835003e1
    ldrsh    r0, [r3, #4]             @ 020C9FA4 f400d3e1
    cmp      r0, #0                   @ 020C9FA8 000050e3
    ble      sub_020C9FD4             @ 020C9FAC 080000da
    ldrh     r0, [r3, #6]             @ 020C9FB0 b600d3e1
    tst      r0, #1                   @ 020C9FB4 010010e3
    bne      sub_020C9FD4             @ 020C9FB8 0500001a
    ldrsh    r2, [r2, #0x18]          @ 020C9FBC f821d2e1
    mov      r4, #1                   @ 020C9FC0 0140a0e3
    ldr      r0, [r1, #0x1cc]         @ 020C9FC4 cc0191e5
    mov      r1, r4                   @ 020C9FC8 0410a0e1
    bl       sub_020C7E30             @ 020C9FCC 97f7ffeb
    b        sub_020C9FF4             @ 020C9FD0 070000ea

@ ======================================================================
@ sub_020C9FD4  [arm]  addr=0x020C9FD4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8F60
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9FD4:
    .arm
    mov      r0, #3                   @ 020C9FD4 0300a0e3
    bl       sub_020B8F60             @ 020C9FD8 e0bbffeb
    b        sub_020C9FF4             @ 020C9FDC 040000ea
loc_020C9FE0:
    tst      r5, #2                   @ 020C9FE0 020015e3
    bne      loc_020C9FF0             @ 020C9FE4 0100001a
    cmp      r0, #6                   @ 020C9FE8 060050e3
    bne      sub_020C9FF4             @ 020C9FEC 0000001a
loc_020C9FF0:
    mov      r4, #1                   @ 020C9FF0 0140a0e3

@ ======================================================================
@ sub_020C9FF4  [arm]  addr=0x020C9FF4 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8314, sub_0208C1D4, sub_020C9D2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020C9FF4:
    .arm
    cmp      r4, #0                   @ 020C9FF4 000054e3
    beq      loc_020CA040             @ 020C9FF8 1000000a
    cmp      r4, #1                   @ 020C9FFC 010054e3
    bne      loc_020CA040             @ 020CA000 0e00001a
    bl       sub_020C8314             @ 020CA004 c2f8ffeb
    ldr      r0, [r6, #0x8c]          @ 020CA008 8c0096e5
    mov      r1, #0xd                 @ 020CA00C 0d10a0e3
    str      r1, [r0, #0x1d8]         @ 020CA010 d81180e5
    ldr      r0, [r6, #0x8c]          @ 020CA014 8c0096e5
    add      r0, r0, #0x200           @ 020CA018 020c80e2
    ldrsh    r0, [r0, #0x10]          @ 020CA01C f001d0e1
    cmp      r0, #0                   @ 020CA020 000050e3
    bne      loc_020CA030             @ 020CA024 0100001a
    mov      r0, #2                   @ 020CA028 0200a0e3
    bl       sub_0208C1D4             @ 020CA02C 6808ffeb
loc_020CA030:
    ldr      r1, [r6, #0x8c]          @ 020CA030 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020CA034 d40191e5
    orr      r0, r0, #4               @ 020CA038 040080e3
    str      r0, [r1, #0x1d4]         @ 020CA03C d40181e5
loc_020CA040:
    ldr      r2, [r6, #0x8c]          @ 020CA040 8c2096e5
    add      r0, r2, #0x200           @ 020CA044 020c82e2
    ldrsh    r1, [r0, #0x10]          @ 020CA048 f011d0e1
    cmp      r1, #0                   @ 020CA04C 000051e3
    pople    {r3, r4, r5, r6, r7, pc} @ 020CA050 f880bdd8
    ldr      r1, [r2, #0x1d4]         @ 020CA054 d41192e5
    tst      r1, #2                   @ 020CA058 020011e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020CA05C f880bd08
    ldrsh    r1, [r0, #0x18]          @ 020CA060 f811d0e1
    mov      r0, r6                   @ 020CA064 0600a0e1
    bl       sub_020C9D2C             @ 020CA068 2fffffeb
    ldr      r1, [r6, #0x8c]          @ 020CA06C 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020CA070 d40191e5
    bic      r0, r0, #2               @ 020CA074 0200c0e3
    str      r0, [r1, #0x1d4]         @ 020CA078 d40181e5
    pop      {r3, r4, r5, r6, r7, pc} @ 020CA07C f880bde8

@ ======================================================================
@ sub_020CA080  [arm]  addr=0x020CA080 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA080:
    .arm
    ldr      r2, [pc, #8]             @ 020CA080 08209fe5 | ptr 0x0213F8C8
    mov      r1, #0xa                 @ 020CA084 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA088 912020e0
    bx       lr                       @ 020CA08C 1eff2fe1
    .word    0x0213F8C8          @ 020CA090

@ ======================================================================
@ thunk_020CA094  [arm]  addr=0x020CA094 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA094:
    .arm
    ldr      r1, [pc, #4]             @ 020CA094 04109fe5 | ptr 0x0213F94C
    add      r0, r1, r0, lsl #4       @ 020CA098 000281e0
    bx       lr                       @ 020CA09C 1eff2fe1
    .word    0x0213F94C          @ 020CA0A0

@ ======================================================================
@ sub_020CA0A4  [arm]  addr=0x020CA0A4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA0A4:
    .arm
    ldr      r1, [pc, #8]             @ 020CA0A4 08109fe5 | ptr 0x0213F926
    lsl      r0, r0, #1               @ 020CA0A8 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA0AC f00091e1
    bx       lr                       @ 020CA0B0 1eff2fe1
    .word    0x0213F926          @ 020CA0B4

@ ======================================================================
@ thunk_020CA0B8  [arm]  addr=0x020CA0B8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA0B8:
    .arm
    ldr      r1, [pc, #4]             @ 020CA0B8 04109fe5 | ptr 0x0213F9BC
    add      r0, r1, r0, lsl #4       @ 020CA0BC 000281e0
    bx       lr                       @ 020CA0C0 1eff2fe1
    .word    0x0213F9BC          @ 020CA0C4

@ ======================================================================
@ sub_020CA0C8  [arm]  addr=0x020CA0C8 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA0C8:
    .arm
    ldr      r2, [pc, #8]             @ 020CA0C8 08209fe5 | ptr 0x0213F8EE
    mov      r1, #0xe                 @ 020CA0CC 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA0D0 912020e0
    bx       lr                       @ 020CA0D4 1eff2fe1
    .word    0x0213F8EE          @ 020CA0D8

@ ======================================================================
@ thunk_020CA0DC  [arm]  addr=0x020CA0DC size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA0DC:
    .arm
    ldr      r1, [pc, #4]             @ 020CA0DC 04109fe5 | ptr 0x0213F90A
    add      r0, r1, r0               @ 020CA0E0 000081e0
    bx       lr                       @ 020CA0E4 1eff2fe1
    .word    0x0213F90A          @ 020CA0E8
    .word    0xE59F2008          @ 020CA0EC
    .word    0xE3A01006          @ 020CA0F0
    .word    0xE0202091          @ 020CA0F4
    .word    0xE12FFF1E          @ 020CA0F8
    .word    0x0213F8D2          @ 020CA0FC

@ ======================================================================
@ sub_020CA100  [arm]  addr=0x020CA100 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA100:
    .arm
    ldr      r2, [pc, #8]             @ 020CA100 08209fe5 | ptr 0x0213FA50
    mov      r1, #0xa                 @ 020CA104 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA108 912020e0
    bx       lr                       @ 020CA10C 1eff2fe1
    .word    0x0213FA50          @ 020CA110

@ ======================================================================
@ thunk_020CA114  [arm]  addr=0x020CA114 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA114:
    .arm
    ldr      r1, [pc, #4]             @ 020CA114 04109fe5 | ptr 0x0213FA68
    add      r0, r1, r0, lsl #4       @ 020CA118 000281e0
    bx       lr                       @ 020CA11C 1eff2fe1
    .word    0x0213FA68          @ 020CA120

@ ======================================================================
@ sub_020CA124  [arm]  addr=0x020CA124 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA124:
    .arm
    ldr      r1, [pc, #8]             @ 020CA124 08109fe5 | ptr 0x0213FA4C
    lsl      r0, r0, #1               @ 020CA128 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA12C f00091e1
    bx       lr                       @ 020CA130 1eff2fe1
    .word    0x0213FA4C          @ 020CA134

@ ======================================================================
@ thunk_020CA138  [arm]  addr=0x020CA138 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA138:
    .arm
    ldr      r1, [pc, #4]             @ 020CA138 04109fe5 | ptr 0x0213FAB8
    add      r0, r1, r0, lsl #4       @ 020CA13C 000281e0
    bx       lr                       @ 020CA140 1eff2fe1
    .word    0x0213FAB8          @ 020CA144

@ ======================================================================
@ sub_020CA148  [arm]  addr=0x020CA148 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA148:
    .arm
    ldr      r2, [pc, #8]             @ 020CA148 08209fe5 | ptr 0x0213FA5A
    mov      r1, #0xe                 @ 020CA14C 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA150 912020e0
    bx       lr                       @ 020CA154 1eff2fe1
    .word    0x0213FA5A          @ 020CA158

@ ======================================================================
@ sub_020CA15C  [arm]  addr=0x020CA15C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA15C:
    .arm
    ldr      r2, [pc, #8]             @ 020CA15C 08209fe5 | ptr 0x0213FB30
    mov      r1, #0xa                 @ 020CA160 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA164 912020e0
    bx       lr                       @ 020CA168 1eff2fe1
    .word    0x0213FB30          @ 020CA16C

@ ======================================================================
@ thunk_020CA170  [arm]  addr=0x020CA170 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA170:
    .arm
    ldr      r1, [pc, #4]             @ 020CA170 04109fe5 | ptr 0x0213FB72
    add      r0, r1, r0, lsl #4       @ 020CA174 000281e0
    bx       lr                       @ 020CA178 1eff2fe1
    .word    0x0213FB72          @ 020CA17C

@ ======================================================================
@ sub_020CA180  [arm]  addr=0x020CA180 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020CA180:
    .arm
    ldr      r1, [pc, #8]             @ 020CA180 08109fe5 | ptr 0x0213FB92
    lsl      r0, r0, #1               @ 020CA184 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA188 f00091e1
    bx       lr                       @ 020CA18C 1eff2fe1
    .word    0x0213FB92          @ 020CA190

@ ======================================================================
@ sub_020CA194  [arm]  addr=0x020CA194 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA194:
    .arm
    ldr      r1, [pc, #8]             @ 020CA194 08109fe5 | ptr 0x0213FB28
    lsl      r0, r0, #1               @ 020CA198 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA19C f00091e1
    bx       lr                       @ 020CA1A0 1eff2fe1
    .word    0x0213FB28          @ 020CA1A4

@ ======================================================================
@ thunk_020CA1A8  [arm]  addr=0x020CA1A8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA1A8:
    .arm
    ldr      r1, [pc, #4]             @ 020CA1A8 04109fe5 | ptr 0x0213FB52
    add      r0, r1, r0, lsl #4       @ 020CA1AC 000281e0
    bx       lr                       @ 020CA1B0 1eff2fe1
    .word    0x0213FB52          @ 020CA1B4

@ ======================================================================
@ sub_020CA1B8  [arm]  addr=0x020CA1B8 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA1B8:
    .arm
    ldr      r2, [pc, #8]             @ 020CA1B8 08209fe5 | ptr 0x0213FBD0
    mov      r1, #0xe                 @ 020CA1BC 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA1C0 912020e0
    bx       lr                       @ 020CA1C4 1eff2fe1
    .word    0x0213FBD0          @ 020CA1C8

@ ======================================================================
@ thunk_020CA1CC  [arm]  addr=0x020CA1CC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA1CC:
    .arm
    ldr      r1, [pc, #4]             @ 020CA1CC 04109fe5 | ptr 0x0213FB3A
    add      r0, r1, r0               @ 020CA1D0 000081e0
    bx       lr                       @ 020CA1D4 1eff2fe1
    .word    0x0213FB3A          @ 020CA1D8

@ ======================================================================
@ sub_020CA1DC  [arm]  addr=0x020CA1DC size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA1DC:
    .arm
    ldr      r2, [pc, #8]             @ 020CA1DC 08209fe5 | ptr 0x0213FC18
    mov      r1, #0xa                 @ 020CA1E0 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA1E4 912020e0
    bx       lr                       @ 020CA1E8 1eff2fe1
    .word    0x0213FC18          @ 020CA1EC

@ ======================================================================
@ thunk_020CA1F0  [arm]  addr=0x020CA1F0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020CA1F0:
    .arm
    ldr      r1, [pc, #4]             @ 020CA1F0 04109fe5 | ptr 0x0213FD6C
    add      r0, r1, r0, lsl #4       @ 020CA1F4 000281e0
    bx       lr                       @ 020CA1F8 1eff2fe1
    .word    0x0213FD6C          @ 020CA1FC

@ ======================================================================
@ sub_020CA200  [arm]  addr=0x020CA200 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA200:
    .arm
    ldr      r1, [pc, #8]             @ 020CA200 08109fe5 | ptr 0x0213FC22
    lsl      r0, r0, #1               @ 020CA204 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA208 f00091e1
    bx       lr                       @ 020CA20C 1eff2fe1
    .word    0x0213FC22          @ 020CA210

@ ======================================================================
@ sub_020CA214  [arm]  addr=0x020CA214 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_020CA214:
    .arm
    ldr      r1, [pc, #8]             @ 020CA214 08109fe5 | ptr 0x0213FC70
    lsl      r0, r0, #1               @ 020CA218 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA21C f00091e1
    bx       lr                       @ 020CA220 1eff2fe1
    .word    0x0213FC70          @ 020CA224

@ ======================================================================
@ thunk_020CA228  [arm]  addr=0x020CA228 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA228:
    .arm
    ldr      r1, [pc, #4]             @ 020CA228 04109fe5 | ptr 0x0213FCBC
    add      r0, r1, r0, lsl #4       @ 020CA22C 000281e0
    bx       lr                       @ 020CA230 1eff2fe1
    .word    0x0213FCBC          @ 020CA234

@ ======================================================================
@ sub_020CA238  [arm]  addr=0x020CA238 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA238:
    .arm
    ldr      r2, [pc, #8]             @ 020CA238 08209fe5 | ptr 0x0213FC46
    mov      r1, #0xe                 @ 020CA23C 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA240 912020e0
    bx       lr                       @ 020CA244 1eff2fe1
    .word    0x0213FC46          @ 020CA248

@ ======================================================================
@ thunk_020CA24C  [arm]  addr=0x020CA24C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA24C:
    .arm
    ldr      r1, [pc, #4]             @ 020CA24C 04109fe5 | ptr 0x0213FC32
    add      r0, r1, r0               @ 020CA250 000081e0
    bx       lr                       @ 020CA254 1eff2fe1
    .word    0x0213FC32          @ 020CA258

@ ======================================================================
@ sub_020CA25C  [arm]  addr=0x020CA25C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA25C:
    .arm
    ldr      r2, [pc, #8]             @ 020CA25C 08209fe5 | ptr 0x0213FE3C
    mov      r1, #0xa                 @ 020CA260 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA264 912020e0
    bx       lr                       @ 020CA268 1eff2fe1
    .word    0x0213FE3C          @ 020CA26C

@ ======================================================================
@ thunk_020CA270  [arm]  addr=0x020CA270 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA270:
    .arm
    ldr      r1, [pc, #4]             @ 020CA270 04109fe5 | ptr 0x0213FE46
    add      r0, r1, r0, lsl #4       @ 020CA274 000281e0
    bx       lr                       @ 020CA278 1eff2fe1
    .word    0x0213FE46          @ 020CA27C

@ ======================================================================
@ sub_020CA280  [arm]  addr=0x020CA280 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020CA280:
    .arm
    ldr      r1, [pc, #8]             @ 020CA280 08109fe5 | ptr 0x0213FE66
    lsl      r0, r0, #1               @ 020CA284 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA288 f00091e1
    bx       lr                       @ 020CA28C 1eff2fe1
    .word    0x0213FE66          @ 020CA290

@ ======================================================================
@ thunk_020CA294  [arm]  addr=0x020CA294 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA294:
    .arm
    ldr      r1, [pc, #4]             @ 020CA294 04109fe5 | ptr 0x0213FEE8
    add      r0, r1, r0, lsl #4       @ 020CA298 000281e0
    bx       lr                       @ 020CA29C 1eff2fe1
    .word    0x0213FEE8          @ 020CA2A0

@ ======================================================================
@ sub_020CA2A4  [arm]  addr=0x020CA2A4 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA2A4:
    .arm
    ldr      r2, [pc, #8]             @ 020CA2A4 08209fe5 | ptr 0x0213FE86
    mov      r1, #0xe                 @ 020CA2A8 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA2AC 912020e0
    bx       lr                       @ 020CA2B0 1eff2fe1
    .word    0x0213FE86          @ 020CA2B4

@ ======================================================================
@ thunk_020CA2B8  [arm]  addr=0x020CA2B8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA2B8:
    .arm
    ldr      r1, [pc, #4]             @ 020CA2B8 04109fe5 | ptr 0x0213FEB0
    add      r0, r1, r0, lsl #1       @ 020CA2BC 800081e0
    bx       lr                       @ 020CA2C0 1eff2fe1
    .word    0x0213FEB0          @ 020CA2C4

@ ======================================================================
@ sub_020CA2C8  [arm]  addr=0x020CA2C8 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA2C8:
    .arm
    ldr      r2, [pc, #8]             @ 020CA2C8 08209fe5 | ptr 0x0213FF50
    mov      r1, #0xa                 @ 020CA2CC 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA2D0 912020e0
    bx       lr                       @ 020CA2D4 1eff2fe1
    .word    0x0213FF50          @ 020CA2D8

@ ======================================================================
@ thunk_020CA2DC  [arm]  addr=0x020CA2DC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_020CA2DC:
    .arm
    ldr      r1, [pc, #4]             @ 020CA2DC 04109fe5 | ptr 0x02140064
    add      r0, r1, r0, lsl #4       @ 020CA2E0 000281e0
    bx       lr                       @ 020CA2E4 1eff2fe1
    .word    0x02140064          @ 020CA2E8

@ ======================================================================
@ sub_020CA2EC  [arm]  addr=0x020CA2EC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020CA2EC:
    .arm
    ldr      r1, [pc, #8]             @ 020CA2EC 08109fe5 | ptr 0x0213FF98
    lsl      r0, r0, #1               @ 020CA2F0 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA2F4 f00091e1
    bx       lr                       @ 020CA2F8 1eff2fe1
    .word    0x0213FF98          @ 020CA2FC

@ ======================================================================
@ thunk_020CA300  [arm]  addr=0x020CA300 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA300:
    .arm
    ldr      r1, [pc, #4]             @ 020CA300 04109fe5 | ptr 0x0213FFF4
    add      r0, r1, r0, lsl #4       @ 020CA304 000281e0
    bx       lr                       @ 020CA308 1eff2fe1
    .word    0x0213FFF4          @ 020CA30C

@ ======================================================================
@ sub_020CA310  [arm]  addr=0x020CA310 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA310:
    .arm
    ldr      r2, [pc, #8]             @ 020CA310 08209fe5 | ptr 0x0213FF7A
    mov      r1, #0xe                 @ 020CA314 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA318 912020e0
    bx       lr                       @ 020CA31C 1eff2fe1
    .word    0x0213FF7A          @ 020CA320

@ ======================================================================
@ sub_020CA324  [arm]  addr=0x020CA324 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA324:
    .arm
    ldr      r2, [pc, #8]             @ 020CA324 08209fe5 | ptr 0x0213FF66
    mov      r1, #0xa                 @ 020CA328 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA32C 912020e0
    bx       lr                       @ 020CA330 1eff2fe1
    .word    0x0213FF66          @ 020CA334

@ ======================================================================
@ sub_020CA338  [arm]  addr=0x020CA338 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA338:
    .arm
    ldr      r2, [pc, #8]             @ 020CA338 08209fe5 | ptr 0x0213FF5A
    mov      r1, #6                   @ 020CA33C 0610a0e3
    mla      r0, r1, r0, r2           @ 020CA340 912020e0
    bx       lr                       @ 020CA344 1eff2fe1
    .word    0x0213FF5A          @ 020CA348

@ ======================================================================
@ thunk_020CA34C  [arm]  addr=0x020CA34C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA34C:
    .arm
    ldr      r1, [pc, #4]             @ 020CA34C 04109fe5 | ptr 0x0213FF48
    add      r0, r1, r0, lsl #1       @ 020CA350 800081e0
    bx       lr                       @ 020CA354 1eff2fe1
    .word    0x0213FF48          @ 020CA358

@ ======================================================================
@ sub_020CA35C  [arm]  addr=0x020CA35C size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA35C:
    .arm
    ldr      r2, [pc, #8]             @ 020CA35C 08209fe5 | ptr 0x02140118
    mov      r1, #0xa                 @ 020CA360 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA364 912020e0
    bx       lr                       @ 020CA368 1eff2fe1
    .word    0x02140118          @ 020CA36C

@ ======================================================================
@ thunk_020CA370  [arm]  addr=0x020CA370 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_020CA370:
    .arm
    ldr      r1, [pc, #4]             @ 020CA370 04109fe5 | ptr 0x021402A4
    add      r0, r1, r0, lsl #4       @ 020CA374 000281e0
    bx       lr                       @ 020CA378 1eff2fe1
    .word    0x021402A4          @ 020CA37C

@ ======================================================================
@ sub_020CA380  [arm]  addr=0x020CA380 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA380:
    .arm
    ldr      r1, [pc, #8]             @ 020CA380 08109fe5 | ptr 0x02140122
    lsl      r0, r0, #1               @ 020CA384 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA388 f00091e1
    bx       lr                       @ 020CA38C 1eff2fe1
    .word    0x02140122          @ 020CA390

@ ======================================================================
@ sub_020CA394  [arm]  addr=0x020CA394 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA394:
    .arm
    ldr      r1, [pc, #8]             @ 020CA394 08109fe5 | ptr 0x02140114
    lsl      r0, r0, #1               @ 020CA398 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA39C f00091e1
    bx       lr                       @ 020CA3A0 1eff2fe1
    .word    0x02140114          @ 020CA3A4

@ ======================================================================
@ thunk_020CA3A8  [arm]  addr=0x020CA3A8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA3A8:
    .arm
    ldr      r1, [pc, #4]             @ 020CA3A8 04109fe5 | ptr 0x02140204
    add      r0, r1, r0, lsl #4       @ 020CA3AC 000281e0
    bx       lr                       @ 020CA3B0 1eff2fe1
    .word    0x02140204          @ 020CA3B4

@ ======================================================================
@ sub_020CA3B8  [arm]  addr=0x020CA3B8 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA3B8:
    .arm
    ldr      r2, [pc, #8]             @ 020CA3B8 08209fe5 | ptr 0x0214012E
    mov      r1, #0xe                 @ 020CA3BC 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA3C0 912020e0
    bx       lr                       @ 020CA3C4 1eff2fe1
    .word    0x0214012E          @ 020CA3C8

@ ======================================================================
@ sub_020CA3CC  [arm]  addr=0x020CA3CC size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA3CC:
    .arm
    ldr      r2, [pc, #8]             @ 020CA3CC 08209fe5 | ptr 0x021401A8
    mov      r1, #0xa                 @ 020CA3D0 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA3D4 912020e0
    bx       lr                       @ 020CA3D8 1eff2fe1
    .word    0x021401A8          @ 020CA3DC

@ ======================================================================
@ sub_020CA3E0  [arm]  addr=0x020CA3E0 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA3E0:
    .arm
    ldr      r2, [pc, #8]             @ 020CA3E0 08209fe5 | ptr 0x0214014A
    mov      r1, #6                   @ 020CA3E4 0610a0e3
    mla      r0, r1, r0, r2           @ 020CA3E8 912020e0
    bx       lr                       @ 020CA3EC 1eff2fe1
    .word    0x0214014A          @ 020CA3F0

@ ======================================================================
@ thunk_020CA3F4  [arm]  addr=0x020CA3F4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA3F4:
    .arm
    ldr      r1, [pc, #4]             @ 020CA3F4 04109fe5 | ptr 0x0214016E
    add      r0, r1, r0, lsl #1       @ 020CA3F8 800081e0
    bx       lr                       @ 020CA3FC 1eff2fe1
    .word    0x0214016E          @ 020CA400

@ ======================================================================
@ sub_020CA404  [arm]  addr=0x020CA404 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA404:
    .arm
    ldr      r2, [pc, #8]             @ 020CA404 08209fe5 | ptr 0x021403E4
    mov      r1, #0xa                 @ 020CA408 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA40C 912020e0
    bx       lr                       @ 020CA410 1eff2fe1
    .word    0x021403E4          @ 020CA414

@ ======================================================================
@ thunk_020CA418  [arm]  addr=0x020CA418 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 6 known site(s)
@ ======================================================================
thunk_020CA418:
    .arm
    ldr      r1, [pc, #4]             @ 020CA418 04109fe5 | ptr 0x02140744
    add      r0, r1, r0, lsl #4       @ 020CA41C 000281e0
    bx       lr                       @ 020CA420 1eff2fe1
    .word    0x02140744          @ 020CA424

@ ======================================================================
@ sub_020CA428  [arm]  addr=0x020CA428 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_020CA428:
    .arm
    ldr      r1, [pc, #8]             @ 020CA428 08109fe5 | ptr 0x021405B0
    lsl      r0, r0, #1               @ 020CA42C 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA430 f00091e1
    bx       lr                       @ 020CA434 1eff2fe1
    .word    0x021405B0          @ 020CA438

@ ======================================================================
@ sub_020CA43C  [arm]  addr=0x020CA43C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020CA43C:
    .arm
    ldr      r1, [pc, #8]             @ 020CA43C 08109fe5 | ptr 0x02140418
    lsl      r0, r0, #1               @ 020CA440 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020CA444 f00091e1
    bx       lr                       @ 020CA448 1eff2fe1
    .word    0x02140418          @ 020CA44C

@ ======================================================================
@ thunk_020CA450  [arm]  addr=0x020CA450 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CA450:
    .arm
    ldr      r1, [pc, #4]             @ 020CA450 04109fe5 | ptr 0x021404D4
    ldrb     r0, [r1, r0]             @ 020CA454 0000d1e7
    bx       lr                       @ 020CA458 1eff2fe1
    .word    0x021404D4          @ 020CA45C

@ ======================================================================
@ thunk_020CA460  [arm]  addr=0x020CA460 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020CA460:
    .arm
    ldr      r1, [pc, #4]             @ 020CA460 04109fe5 | ptr 0x02140474
    add      r0, r1, r0, lsl #4       @ 020CA464 000281e0
    bx       lr                       @ 020CA468 1eff2fe1
    .word    0x02140474          @ 020CA46C

@ ======================================================================
@ sub_020CA470  [arm]  addr=0x020CA470 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_020CA470:
    .arm
    ldr      r2, [pc, #8]             @ 020CA470 08209fe5 | ptr 0x021406B8
    mov      r1, #0xe                 @ 020CA474 0e10a0e3
    mla      r0, r1, r0, r2           @ 020CA478 912020e0
    bx       lr                       @ 020CA47C 1eff2fe1
    .word    0x021406B8          @ 020CA480

@ ======================================================================
@ sub_020CA484  [arm]  addr=0x020CA484 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA484:
    .arm
    ldr      r2, [pc, #8]             @ 020CA484 08209fe5 | ptr 0x0214062C
    mov      r1, #0xa                 @ 020CA488 0a10a0e3
    mla      r0, r1, r0, r2           @ 020CA48C 912020e0
    bx       lr                       @ 020CA490 1eff2fe1
    .word    0x0214062C          @ 020CA494

@ ======================================================================
@ sub_020CA498  [arm]  addr=0x020CA498 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CA498:
    .arm
    ldr      r2, [pc, #8]             @ 020CA498 08209fe5 | ptr 0x02140538
    mov      r1, #6                   @ 020CA49C 0610a0e3
    mla      r0, r1, r0, r2           @ 020CA4A0 912020e0
    bx       lr                       @ 020CA4A4 1eff2fe1
    .word    0x02140538          @ 020CA4A8

@ ======================================================================
@ thunk_020CA4AC  [arm]  addr=0x020CA4AC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020CA4AC:
    .arm
    ldr      r1, [pc, #4]             @ 020CA4AC 04109fe5 | ptr 0x021403EE
    add      r0, r1, r0               @ 020CA4B0 000081e0
    bx       lr                       @ 020CA4B4 1eff2fe1
    .word    0x021403EE          @ 020CA4B8

@ ======================================================================
@ sub_020CA4BC  [arm]  addr=0x020CA4BC size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207B370, touch_get_flag, thunk_0207B3A0, thunk_0207B390, touch_get_x, touch_get_y, sub_020CA5B8, sub_020CA5A8
@   - Called from 12 known site(s)
@ ======================================================================
sub_020CA4BC:
    .arm
    push     {r4, r5, r6, lr}         @ 020CA4BC 70402de9
    mov      r4, r1                   @ 020CA4C0 0140a0e1
    mov      r5, r0                   @ 020CA4C4 0050a0e1
    cmp      r4, #3                   @ 020CA4C8 030054e3
    mov      r6, #0                   @ 020CA4CC 0060a0e3
    bne      loc_020CA4E8             @ 020CA4D0 0400001a
    bl       thunk_0207B370           @ 020CA4D4 a5c3feeb
    cmp      r0, #0                   @ 020CA4D8 000050e3
    addne    r0, r6, #1               @ 020CA4DC 01008612
    lslne    r0, r0, #0x10            @ 020CA4E0 0008a011
    asrne    r6, r0, #0x10            @ 020CA4E4 4068a011
loc_020CA4E8:
    cmp      r4, #2                   @ 020CA4E8 020054e3
    bne      loc_020CA504             @ 020CA4EC 0400001a
    bl       touch_get_flag           @ 020CA4F0 9ac3feeb
    cmp      r0, #0                   @ 020CA4F4 000050e3
    addne    r0, r6, #1               @ 020CA4F8 01008612
    lslne    r0, r0, #0x10            @ 020CA4FC 0008a011
    asrne    r6, r0, #0x10            @ 020CA500 4068a011
loc_020CA504:
    cmp      r4, #1                   @ 020CA504 010054e3
    bne      loc_020CA520             @ 020CA508 0400001a
    bl       thunk_0207B3A0           @ 020CA50C a3c3feeb
    cmp      r0, #0                   @ 020CA510 000050e3
    addne    r0, r6, #1               @ 020CA514 01008612
    lslne    r0, r0, #0x10            @ 020CA518 0008a011
    asrne    r6, r0, #0x10            @ 020CA51C 4068a011
loc_020CA520:
    cmp      r4, #0                   @ 020CA520 000054e3
    bne      loc_020CA53C             @ 020CA524 0400001a
    bl       thunk_0207B390           @ 020CA528 98c3feeb
    cmp      r0, #0                   @ 020CA52C 000050e3
    addne    r0, r6, #1               @ 020CA530 01008612
    lslne    r0, r0, #0x10            @ 020CA534 0008a011
    asrne    r6, r0, #0x10            @ 020CA538 4068a011
loc_020CA53C:
    cmp      r6, #0                   @ 020CA53C 000056e3
    beq      sub_020CA5B8             @ 020CA540 1c00000a
    bl       touch_get_x              @ 020CA544 99c3feeb
    lsl      r0, r0, #0x10            @ 020CA548 0008a0e1
    asr      r4, r0, #0x10            @ 020CA54C 4048a0e1
    bl       touch_get_y              @ 020CA550 9ac3feeb
    lsl      r0, r0, #0x10            @ 020CA554 0008a0e1
    asr      r6, r0, #0x10            @ 020CA558 4068a0e1
    mov      r0, #0                   @ 020CA55C 0000a0e3
loc_020CA560:
    lsl      r1, r0, #3               @ 020CA560 8011a0e1
    ldrsh    r2, [r5, r1]             @ 020CA564 f12095e1
    cmp      r2, #0                   @ 020CA568 000052e3
    blt      sub_020CA5B8             @ 020CA56C 110000ba
    cmp      r4, r2                   @ 020CA570 020054e1
    blt      sub_020CA5A8             @ 020CA574 0b0000ba
    add      r3, r5, r1               @ 020CA578 013085e0
    ldrsh    r1, [r3, #4]             @ 020CA57C f410d3e1
    add      r1, r2, r1               @ 020CA580 011082e0
    cmp      r4, r1                   @ 020CA584 010054e1
    bge      sub_020CA5A8             @ 020CA588 060000aa
    ldrsh    r2, [r3, #2]             @ 020CA58C f220d3e1
    cmp      r6, r2                   @ 020CA590 020056e1
    blt      sub_020CA5A8             @ 020CA594 030000ba
    ldrsh    r1, [r3, #6]             @ 020CA598 f610d3e1
    add      r1, r2, r1               @ 020CA59C 011082e0
    cmp      r6, r1                   @ 020CA5A0 010056e1
    poplt    {r4, r5, r6, pc}         @ 020CA5A4 7080bdb8

@ ======================================================================
@ sub_020CA5A8  [arm]  addr=0x020CA5A8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA5A8:
    .arm
    add      r0, r0, #1               @ 020CA5A8 010080e2
    lsl      r0, r0, #0x10            @ 020CA5AC 0008a0e1
    asr      r0, r0, #0x10            @ 020CA5B0 4008a0e1
    b        loc_020CA560             @ 020CA5B4 e9ffffea

@ ======================================================================
@ sub_020CA5B8  [arm]  addr=0x020CA5B8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA5B8:
    .arm
    mvn      r0, #0                   @ 020CA5B8 0000e0e3
    pop      {r4, r5, r6, pc}         @ 020CA5BC 7080bde8

@ ======================================================================
@ sub_020CA5C0  [arm]  addr=0x020CA5C0 size=0xB4  category=unknown
@   - Contains a loop
@   - Calls: thunk_0207B390, touch_get_x, touch_get_y, sub_020CA690, sub_02023F68, sub_020CA674
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA5C0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020CA5C0 f0472de9
    mov      sl, r0                   @ 020CA5C4 00a0a0e1
    mov      sb, r1                   @ 020CA5C8 0190a0e1
    mov      r8, r2                   @ 020CA5CC 0280a0e1
    mov      r7, r3                   @ 020CA5D0 0370a0e1
    ldr      r6, [sp, #0x20]          @ 020CA5D4 20609de5
    bl       thunk_0207B390           @ 020CA5D8 6cc3feeb
    cmp      r0, #0                   @ 020CA5DC 000050e3
    beq      loc_020CA6AC             @ 020CA5E0 3100000a
    bl       touch_get_x              @ 020CA5E4 71c3feeb
    lsl      r5, r0, #0x10            @ 020CA5E8 0058a0e1
    asr      r4, r5, #0x10            @ 020CA5EC 4548a0e1
    bl       touch_get_y              @ 020CA5F0 72c3feeb
    lsl      r0, r0, #0x10            @ 020CA5F4 0008a0e1
    cmp      sl, r5, asr #16          @ 020CA5F8 45085ae1
    asr      r5, r0, #0x10            @ 020CA5FC 4058a0e1
    addle    r0, sl, r8               @ 020CA600 08008ad0
    cmple    r4, r0                   @ 020CA604 000054d1
    bge      loc_020CA6AC             @ 020CA608 270000aa
    cmp      r5, sb                   @ 020CA60C 090055e1
    blt      sub_020CA690             @ 020CA610 1e0000ba
    add      r0, sb, r7               @ 020CA614 070089e0
    cmp      r5, r0                   @ 020CA618 000055e1
    bge      sub_020CA690             @ 020CA61C 1b0000aa
    add      r8, r6, #1               @ 020CA620 018086e2
    mov      r0, r7                   @ 020CA624 0700a0e1
    mov      r1, r8                   @ 020CA628 0810a0e1
    mov      r4, #0                   @ 020CA62C 0040a0e3
    bl       sub_02023F68             @ 020CA630 4c66fdeb
    mov      r1, r4                   @ 020CA634 0410a0e1
    cmp      r8, #0                   @ 020CA638 000058e3
    lsl      r2, r0, #0x10            @ 020CA63C 0028a0e1
    ble      sub_020CA674             @ 020CA640 0b0000da
    mov      r7, r8                   @ 020CA644 0870a0e1
loc_020CA648:
    add      r0, r4, sb               @ 020CA648 090084e0
    cmp      r5, r0                   @ 020CA64C 000055e1
    blt      sub_020CA674             @ 020CA650 070000ba
    add      r3, r4, r2, asr #16      @ 020CA654 423884e0
    add      r0, r1, #1               @ 020CA658 010081e2
    lsl      r1, r0, #0x10            @ 020CA65C 0018a0e1
    lsl      r0, r3, #0x10            @ 020CA660 0308a0e1
    cmp      r7, r1, asr #16          @ 020CA664 410857e1
    asr      r4, r0, #0x10            @ 020CA668 4048a0e1
    asr      r1, r1, #0x10            @ 020CA66C 4118a0e1
    bgt      loc_020CA648             @ 020CA670 f4ffffca

@ ======================================================================
@ sub_020CA674  [arm]  addr=0x020CA674 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA674:
    .arm
    sub      r0, r1, #1               @ 020CA674 010041e2
    lsl      r0, r0, #0x10            @ 020CA678 0008a0e1
    asrs     r0, r0, #0x10            @ 020CA67C 4008b0e1
    movmi    r0, #0                   @ 020CA680 0000a043
    cmp      r0, r6                   @ 020CA684 060050e1
    movgt    r0, r6                   @ 020CA688 0600a0c1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CA68C f087bde8

@ ======================================================================
@ sub_020CA690  [arm]  addr=0x020CA690 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA690:
    .arm
    cmp      r5, sb                   @ 020CA690 090055e1
    movlt    r0, #0                   @ 020CA694 0000a0b3
    poplt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CA698 f087bdb8
    add      r0, sb, r7               @ 020CA69C 070089e0
    cmp      r5, r0                   @ 020CA6A0 000055e1
    movgt    r0, r6                   @ 020CA6A4 0600a0c1
    popgt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CA6A8 f087bdc8
loc_020CA6AC:
    mvn      r0, #0                   @ 020CA6AC 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020CA6B0 f087bde8

@ ======================================================================
@ sub_020CA6B4  [arm]  addr=0x020CA6B4 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020CA6B4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CA6B4 f04f2de9
    sub      sp, sp, #0xc             @ 020CA6B8 0cd04de2
    ldr      r4, [pc, #0xbc]          @ 020CA6BC bc409fe5 | ptr 0x021409E4
    mov      sl, r0                   @ 020CA6C0 00a0a0e1
    ldrh     r8, [r4]                 @ 020CA6C4 b080d4e1
    ldrh     r6, [r4, #2]             @ 020CA6C8 b260d4e1
    ldrh     r7, [r4, #4]             @ 020CA6CC b470d4e1
    strh     r8, [sp]                 @ 020CA6D0 b080cde1
    strh     r6, [sp, #2]             @ 020CA6D4 b260cde1
    ldrh     r6, [r4, #6]             @ 020CA6D8 b660d4e1
    mov      sb, r1                   @ 020CA6DC 0190a0e1
    add      r5, sp, #0               @ 020CA6E0 00508de2
    strh     r7, [sp, #4]             @ 020CA6E4 b470cde1
    strh     r6, [sp, #6]             @ 020CA6E8 b660cde1
    ldrh     r1, [r4, #8]             @ 020CA6EC b810d4e1
    ldrh     r0, [r4, #0xa]           @ 020CA6F0 ba00d4e1
    mov      r8, r2                   @ 020CA6F4 0280a0e1
    mov      r7, r3                   @ 020CA6F8 0370a0e1
    strh     r1, [sp, #8]             @ 020CA6FC b810cde1
    strh     r0, [sp, #0xa]           @ 020CA700 ba00cde1
    mov      r6, #0                   @ 020CA704 0060a0e3
    mov      fp, #2                   @ 020CA708 02b0a0e3
    mov      r4, #1                   @ 020CA70C 0140a0e3

@ ======================================================================
@ sub_020CA710  [arm]  addr=0x020CA710 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207F60C, sub_020CA710
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA710:
    .arm
    tst      r8, r4, lsl r6           @ 020CA710 140618e1
    beq      loc_020CA748             @ 020CA714 0b00000a
    lsl      r0, r6, #1               @ 020CA718 8600a0e1
    add      r1, r0, #6               @ 020CA71C 061080e2
    cmp      r7, #0                   @ 020CA720 000057e3
    mov      r0, sl                   @ 020CA724 0a00a0e1
    add      r1, r1, sb, lsl #4       @ 020CA728 091281e0
    beq      loc_020CA73C             @ 020CA72C 0200000a
    mov      r2, fp                   @ 020CA730 0b20a0e1
    add      r3, sp, #4               @ 020CA734 04308de2
    b        loc_020CA760             @ 020CA738 080000ea
loc_020CA73C:
    mov      r2, #2                   @ 020CA73C 0220a0e3
    mov      r3, r5                   @ 020CA740 0530a0e1
    b        loc_020CA760             @ 020CA744 050000ea
loc_020CA748:
    lsl      r0, r6, #1               @ 020CA748 8600a0e1
    add      r1, r0, #6               @ 020CA74C 061080e2
    mov      r0, sl                   @ 020CA750 0a00a0e1
    add      r1, r1, sb, lsl #4       @ 020CA754 091281e0
    mov      r2, #2                   @ 020CA758 0220a0e3
    add      r3, sp, #8               @ 020CA75C 08308de2
loc_020CA760:
    bl       sub_0207F60C             @ 020CA760 a9d3feeb
    add      r0, r6, #1               @ 020CA764 010086e2
    lsl      r0, r0, #0x10            @ 020CA768 0008a0e1
    asr      r6, r0, #0x10            @ 020CA76C 4068a0e1
    cmp      r6, #5                   @ 020CA770 050056e3
    blt      sub_020CA710             @ 020CA774 e5ffffba
    add      sp, sp, #0xc             @ 020CA778 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CA77C f08fbde8
    .word    0x021409E4          @ 020CA780

@ ======================================================================
@ sub_020CA784  [arm]  addr=0x020CA784 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_020CA784:
    .arm
    cmp      r2, #0                   @ 020CA784 000052e3
    addne    r3, r1, #1               @ 020CA788 01308112
    cmpne    r0, r3                   @ 020CA78C 03005011
    bxge     lr                       @ 020CA790 1eff2fa1
    mvn      r1, #0                   @ 020CA794 0010e0e3

@ ======================================================================
@ sub_020CA798  [arm]  addr=0x020CA798 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA798
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA798:
    .arm
    str      r1, [r2, r0, lsl #2]     @ 020CA798 001182e7
    add      r0, r0, #1               @ 020CA79C 010080e2
    cmp      r0, r3                   @ 020CA7A0 030050e1
    blt      sub_020CA798             @ 020CA7A4 fbffffba
    bx       lr                       @ 020CA7A8 1eff2fe1

@ ======================================================================
@ sub_020CA7AC  [arm]  addr=0x020CA7AC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_020CA7AC:
    .arm
    push     {r4, lr}                 @ 020CA7AC 10402de9
    ldr      lr, [sp, #8]             @ 020CA7B0 08e09de5
    mov      r4, #0x65                @ 020CA7B4 6540a0e3
    strb     r2, [r0, #0x19]          @ 020CA7B8 1920c0e5
    strb     r1, [r0, #0x18]          @ 020CA7BC 1810c0e5
    str      r3, [r0, #0x10]          @ 020CA7C0 103080e5
    ldr      ip, [sp, #0xc]           @ 020CA7C4 0cc09de5
    stm      r0, {r4, lr}             @ 020CA7C8 104080e8
    str      ip, [r0, #8]             @ 020CA7CC 08c080e5
    pop      {r4, pc}                 @ 020CA7D0 1080bde8

@ ======================================================================
@ sub_020CA7D4  [arm]  addr=0x020CA7D4 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_create
@   - Called from 25 known site(s)
@ ======================================================================
sub_020CA7D4:
    .arm
    push     {r3, r4, lr}             @ 020CA7D4 18402de9
    sub      sp, sp, #4               @ 020CA7D8 04d04de2
    mov      r4, r0                   @ 020CA7DC 0040a0e1
    ldr      r0, [r4]                 @ 020CA7E0 000094e5
    ldr      lr, [sp, #0x14]          @ 020CA7E4 14e09de5
    cmn      r0, #1                   @ 020CA7E8 010070e3
    addne    sp, sp, #4               @ 020CA7EC 04d08d12
    popne    {r3, r4, pc}             @ 020CA7F0 1880bd18
    ldr      ip, [lr]                 @ 020CA7F4 00c09ee5
    mov      r0, r1                   @ 020CA7F8 0100a0e1
    orr      ip, ip, #0x20000         @ 020CA7FC 02c88ce3
    mov      r1, r2                   @ 020CA800 0210a0e1
    mov      r2, r3                   @ 020CA804 0320a0e1
    orr      ip, ip, #0x100           @ 020CA808 01cc8ce3
    ldrb     r3, [sp, #0x10]          @ 020CA80C 1030dde5
    str      ip, [lr]                 @ 020CA810 00c08ee5
    mov      ip, #0                   @ 020CA814 00c0a0e3
    strb     ip, [lr, #0x20]          @ 020CA818 20c0cee5
    str      lr, [sp]                 @ 020CA81C 00e08de5
    bl       obj_create               @ 020CA820 61e8feeb
    str      r0, [r4]                 @ 020CA824 000084e5
    add      sp, sp, #4               @ 020CA828 04d08de2
    pop      {r3, r4, pc}             @ 020CA82C 1880bde8

@ ======================================================================
@ sub_020CA830  [arm]  addr=0x020CA830 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_create
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CA830:
    .arm
    push     {r3, r4, lr}             @ 020CA830 18402de9
    sub      sp, sp, #4               @ 020CA834 04d04de2
    mov      r4, r0                   @ 020CA838 0040a0e1
    ldr      r0, [r4]                 @ 020CA83C 000094e5
    ldr      lr, [sp, #0x14]          @ 020CA840 14e09de5
    cmn      r0, #1                   @ 020CA844 010070e3
    addne    sp, sp, #4               @ 020CA848 04d08d12
    popne    {r3, r4, pc}             @ 020CA84C 1880bd18
    ldr      ip, [lr]                 @ 020CA850 00c09ee5
    mov      r0, r1                   @ 020CA854 0100a0e1
    mov      r1, r2                   @ 020CA858 0210a0e1
    mov      r2, r3                   @ 020CA85C 0320a0e1
    orr      ip, ip, #0x100           @ 020CA860 01cc8ce3
    ldrb     r3, [sp, #0x10]          @ 020CA864 1030dde5
    str      ip, [lr]                 @ 020CA868 00c08ee5
    mov      ip, #2                   @ 020CA86C 02c0a0e3
    strb     ip, [lr, #0x20]          @ 020CA870 20c0cee5
    str      lr, [sp]                 @ 020CA874 00e08de5
    bl       obj_create               @ 020CA878 4be8feeb
    str      r0, [r4]                 @ 020CA87C 000084e5
    add      sp, sp, #4               @ 020CA880 04d08de2
    pop      {r3, r4, pc}             @ 020CA884 1880bde8

@ ======================================================================
@ sub_020CA888  [arm]  addr=0x020CA888 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 21 known site(s)
@ ======================================================================
sub_020CA888:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CA888 f8402de9
    movs     r6, r2                   @ 020CA88C 0260b0e1
    mov      r7, r0                   @ 020CA890 0070a0e1
    addne    r5, r1, #1               @ 020CA894 01508112
    cmpne    r7, r5                   @ 020CA898 05005711
    popge    {r3, r4, r5, r6, r7, pc} @ 020CA89C f880bda8
    mvn      r4, #0                   @ 020CA8A0 0040e0e3

@ ======================================================================
@ sub_020CA8A4  [arm]  addr=0x020CA8A4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020CA8A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA8A4:
    .arm
    ldr      r0, [r6, r7, lsl #2]     @ 020CA8A4 070196e7
    cmp      r0, r4                   @ 020CA8A8 040050e1
    beq      loc_020CA8B8             @ 020CA8AC 0100000a
    bl       obj_destroy              @ 020CA8B0 3be9feeb
    str      r4, [r6, r7, lsl #2]     @ 020CA8B4 074186e7
loc_020CA8B8:
    add      r7, r7, #1               @ 020CA8B8 017087e2
    cmp      r7, r5                   @ 020CA8BC 050057e1
    blt      sub_020CA8A4             @ 020CA8C0 f7ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 020CA8C4 f880bde8

@ ======================================================================
@ sub_020CA8C8  [arm]  addr=0x020CA8C8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA8C8:
    .arm
    push     {r3, r4, r5, lr}         @ 020CA8C8 38402de9
    movs     r5, r0                   @ 020CA8CC 0050b0e1
    ldrne    r0, [r5]                 @ 020CA8D0 00009515
    mvnne    r4, #0                   @ 020CA8D4 0040e013
    cmpne    r0, r4                   @ 020CA8D8 04005011
    popeq    {r3, r4, r5, pc}         @ 020CA8DC 3880bd08
    bl       obj_destroy              @ 020CA8E0 2fe9feeb
    str      r4, [r5]                 @ 020CA8E4 004085e5
    pop      {r3, r4, r5, pc}         @ 020CA8E8 3880bde8

@ ======================================================================
@ sub_020CA8EC  [arm]  addr=0x020CA8EC size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_set_position
@   - Called from 6 known site(s)
@ ======================================================================
sub_020CA8EC:
    .arm
    push     {r3, lr}                 @ 020CA8EC 08402de9
    cmp      r0, #0                   @ 020CA8F0 000050e3
    ldrne    r0, [r0]                 @ 020CA8F4 00009015
    cmnne    r0, #1                   @ 020CA8F8 01007013
    popeq    {r3, pc}                 @ 020CA8FC 0880bd08
    bl       obj_set_position         @ 020CA900 57e9feeb
    pop      {r3, pc}                 @ 020CA904 0880bde8

@ ======================================================================
@ sub_020CA908  [arm]  addr=0x020CA908 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084E94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA908:
    .arm
    push     {r3, lr}                 @ 020CA908 08402de9
    mvn      r3, #0                   @ 020CA90C 0030e0e3
    str      r3, [r1]                 @ 020CA910 003081e5
    str      r3, [r2]                 @ 020CA914 003082e5
    cmp      r0, #0                   @ 020CA918 000050e3
    ldrne    r0, [r0]                 @ 020CA91C 00009015
    cmpne    r0, r3                   @ 020CA920 03005011
    popeq    {r3, pc}                 @ 020CA924 0880bd08
    bl       sub_02084E94             @ 020CA928 59e9feeb
    pop      {r3, pc}                 @ 020CA92C 0880bde8

@ ======================================================================
@ sub_020CA930  [arm]  addr=0x020CA930 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084F48, sub_02084F00
@   - Called from 23 known site(s)
@ ======================================================================
sub_020CA930:
    .arm
    push     {r3, r4, r5, lr}         @ 020CA930 38402de9
    movs     r5, r0                   @ 020CA934 0050b0e1
    ldrne    r0, [r5]                 @ 020CA938 00009515
    mov      r4, r1                   @ 020CA93C 0140a0e1
    cmnne    r0, #1                   @ 020CA940 01007013
    popeq    {r3, r4, r5, pc}         @ 020CA944 3880bd08
    bl       sub_02084F48             @ 020CA948 7ee9feeb
    cmp      r0, r4                   @ 020CA94C 040050e1
    popeq    {r3, r4, r5, pc}         @ 020CA950 3880bd08
    ldr      r0, [r5]                 @ 020CA954 000095e5
    mov      r1, r4                   @ 020CA958 0410a0e1
    bl       sub_02084F00             @ 020CA95C 67e9feeb
    pop      {r3, r4, r5, pc}         @ 020CA960 3880bde8

@ ======================================================================
@ sub_020CA964  [arm]  addr=0x020CA964 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, obj_flags_clear
@   - Called from 33 known site(s)
@ ======================================================================
sub_020CA964:
    .arm
    push     {r3, lr}                 @ 020CA964 08402de9
    cmp      r0, #0                   @ 020CA968 000050e3
    ldrne    r0, [r0]                 @ 020CA96C 00009015
    cmnne    r0, #1                   @ 020CA970 01007013
    popeq    {r3, pc}                 @ 020CA974 0880bd08
    cmp      r1, #0                   @ 020CA978 000051e3
    mov      r1, #2                   @ 020CA97C 0210a0e3
    bne      loc_020CA98C             @ 020CA980 0100001a
    bl       obj_flags_set            @ 020CA984 bee9feeb
    pop      {r3, pc}                 @ 020CA988 0880bde8
loc_020CA98C:
    bl       obj_flags_clear          @ 020CA98C c6e9feeb
    pop      {r3, pc}                 @ 020CA990 0880bde8

@ ======================================================================
@ sub_020CA994  [arm]  addr=0x020CA994 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02084ED8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CA994:
    .arm
    push     {r3, lr}                 @ 020CA994 08402de9
    cmp      r0, #0                   @ 020CA998 000050e3
    ldrne    r0, [r0]                 @ 020CA99C 00009015
    cmnne    r0, #1                   @ 020CA9A0 01007013
    popeq    {r3, pc}                 @ 020CA9A4 0880bd08
    bl       sub_02084ED8             @ 020CA9A8 4ae9feeb
    pop      {r3, pc}                 @ 020CA9AC 0880bde8

@ ======================================================================
@ sub_020CA9B0  [arm]  addr=0x020CA9B0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AC68
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CA9B0:
    .arm
    push     {r3, r4, r5, lr}         @ 020CA9B0 38402de9
    movs     r5, r0                   @ 020CA9B4 0050b0e1
    ldrne    r0, [r5]                 @ 020CA9B8 00009515
    mvnne    r4, #0                   @ 020CA9BC 0040e013
    cmpne    r0, r4                   @ 020CA9C0 04005011
    popeq    {r3, r4, r5, pc}         @ 020CA9C4 3880bd08
    bl       sub_0209AC68             @ 020CA9C8 a640ffeb
    str      r4, [r5]                 @ 020CA9CC 004085e5
    pop      {r3, r4, r5, pc}         @ 020CA9D0 3880bde8

@ ======================================================================
@ sub_020CA9D4  [arm]  addr=0x020CA9D4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208D7D4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CA9D4:
    .arm
    push     {r3, r4, r5, lr}         @ 020CA9D4 38402de9
    movs     r5, r0                   @ 020CA9D8 0050b0e1
    ldrne    r0, [r5]                 @ 020CA9DC 00009515
    mvnne    r4, #0                   @ 020CA9E0 0040e013
    cmpne    r0, r4                   @ 020CA9E4 04005011
    popeq    {r3, r4, r5, pc}         @ 020CA9E8 3880bd08
    bl       sub_0208D7D4             @ 020CA9EC 780bffeb
    str      r4, [r5]                 @ 020CA9F0 004085e5
    pop      {r3, r4, r5, pc}         @ 020CA9F4 3880bde8

@ ======================================================================
@ sub_020CA9F8  [arm]  addr=0x020CA9F8 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CA9F8:
    .arm
    push     {r4, r5, lr}             @ 020CA9F8 30402de9
    sub      sp, sp, #0x1c            @ 020CA9FC 1cd04de2
    ldr      r3, [pc, #0x108]         @ 020CAA00 08319fe5 | ptr 0x021409F0
    add      ip, sp, #0               @ 020CAA04 00c08de2
    mov      r5, r0                   @ 020CAA08 0050a0e1
    mov      r4, r1                   @ 020CAA0C 0140a0e1
    mov      r2, #0xc                 @ 020CAA10 0c20a0e3
loc_020CAA14:
    ldrb     r0, [r3, #1]             @ 020CAA14 0100d3e5
    ldrb     r1, [r3], #2             @ 020CAA18 0210d3e4
    subs     r2, r2, #1               @ 020CAA1C 012052e2
    strb     r0, [ip, #1]             @ 020CAA20 0100cce5
    strb     r1, [ip], #2             @ 020CAA24 0210cce4
    bne      loc_020CAA14             @ 020CAA28 f9ffff1a
    ldrb     r3, [r3]                 @ 020CAA2C 0030d3e5
    mov      r0, r4                   @ 020CAA30 0400a0e1
    mov      r1, #0                   @ 020CAA34 0010a0e3
    mov      r2, #8                   @ 020CAA38 0820a0e3
    strb     r3, [ip]                 @ 020CAA3C 0030cce5
    bl       mi_cpu_fill8             @ 020CAA40 50f5fceb
    cmp      r5, #0x63                @ 020CAA44 630055e3
    movgt    r5, #0x63                @ 020CAA48 6350a0c3
    cmp      r5, #0                   @ 020CAA4C 000055e3
    movlt    r5, #0                   @ 020CAA50 0050a0b3
    cmp      r5, #0xa                 @ 020CAA54 0a0055e3
    bge      loc_020CAAA0             @ 020CAA58 100000aa
    lsl      r1, r5, #1               @ 020CAA5C 8510a0e1
    add      r2, sp, #0               @ 020CAA60 00208de2
    add      r0, r1, #1               @ 020CAA64 010081e2
    ldrsb    lr, [sp, #0x14]          @ 020CAA68 d4e1dde1
    ldrsb    ip, [sp, #0x15]          @ 020CAA6C d5c1dde1
    ldrsb    r5, [sp, #0x16]          @ 020CAA70 d651dde1
    ldrsb    r3, [sp, #0x17]          @ 020CAA74 d731dde1
    ldrsb    r1, [r2, r1]             @ 020CAA78 d11092e1
    ldrsb    r0, [r2, r0]             @ 020CAA7C d00092e1
    add      sp, sp, #0x1c            @ 020CAA80 1cd08de2
    strb     lr, [r4]                 @ 020CAA84 00e0c4e5
    strb     ip, [r4, #1]             @ 020CAA88 01c0c4e5
    strb     r5, [r4, #2]             @ 020CAA8C 0250c4e5
    strb     r3, [r4, #3]             @ 020CAA90 0330c4e5
    strb     r1, [r4, #4]             @ 020CAA94 0410c4e5
    strb     r0, [r4, #5]             @ 020CAA98 0500c4e5
    pop      {r4, r5, pc}             @ 020CAA9C 3080bde8
loc_020CAAA0:
    ldr      ip, [pc, #0x6c]          @ 020CAAA0 6cc09fe5
    ldrsb    lr, [sp, #0x16]          @ 020CAAA4 d6e1dde1
    smull    r0, r1, ip, r5           @ 020CAAA8 9c05c1e0
    lsr      r3, r5, #0x1f            @ 020CAAAC a53fa0e1
    add      r1, r3, r1, asr #2       @ 020CAAB0 411183e0
    mov      r2, #0xa                 @ 020CAAB4 0a20a0e3
    smull    r1, r0, r2, r1           @ 020CAAB8 9211c0e0
    smull    r0, r2, ip, r5           @ 020CAABC 9c05c2e0
    sub      r1, r5, r1               @ 020CAAC0 011045e0
    add      r2, r3, r2, asr #2       @ 020CAAC4 422183e0
    lsl      r3, r2, #1               @ 020CAAC8 8230a0e1
    lsl      r1, r1, #1               @ 020CAACC 8110a0e1
    ldrsb    ip, [sp, #0x17]          @ 020CAAD0 d7c1dde1
    add      r5, sp, #0               @ 020CAAD4 00508de2
    add      r2, r3, #1               @ 020CAAD8 012083e2
    add      r0, r1, #1               @ 020CAADC 010081e2
    ldrsb    r3, [r5, r3]             @ 020CAAE0 d33095e1
    ldrsb    r2, [r5, r2]             @ 020CAAE4 d22095e1
    ldrsb    r1, [r5, r1]             @ 020CAAE8 d11095e1
    ldrsb    r0, [r5, r0]             @ 020CAAEC d00095e1
    strb     lr, [r4]                 @ 020CAAF0 00e0c4e5
    strb     ip, [r4, #1]             @ 020CAAF4 01c0c4e5
    strb     r3, [r4, #2]             @ 020CAAF8 0230c4e5
    strb     r2, [r4, #3]             @ 020CAAFC 0320c4e5
    strb     r1, [r4, #4]             @ 020CAB00 0410c4e5
    strb     r0, [r4, #5]             @ 020CAB04 0500c4e5
    add      sp, sp, #0x1c            @ 020CAB08 1cd08de2
    pop      {r4, r5, pc}             @ 020CAB0C 3080bde8
    .word    0x021409F0          @ 020CAB10
    .word    0x66666667          @ 020CAB14

@ ======================================================================
@ sub_020CAB18  [arm]  addr=0x020CAB18 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAB18:
    .arm
    mvn      r0, #0                   @ 020CAB18 0000e0e3
    mov      pc, lr                   @ 020CAB1C 0ef0a0e1
    .word    0xE59FE080          @ 020CAB20
    .word    0xE28DC000          @ 020CAB24
    .word    0xE3A030F2          @ 020CAB28
    .word    0xE5DE1001          @ 020CAB2C
    .word    0xE4DE2002          @ 020CAB30
    .word    0xE2533001          @ 020CAB34
    .word    0xE5CC1001          @ 020CAB38
    .word    0xE4CC2002          @ 020CAB3C
    .word    0x1AFFFFF9          @ 020CAB40
    .word    0xE5DE1000          @ 020CAB44
    .word    0xE1D040D0          @ 020CAB48
    .word    0xE3A0E000          @ 020CAB4C
    .word    0xE5CC1000          @ 020CAB50
    .word    0xE28D3000          @ 020CAB54
    .word    0xE1A0108E          @ 020CAB58
    .word    0xE19350D1          @ 020CAB5C
    .word    0xE083C08E          @ 020CAB60
    .word    0xE1540005          @ 020CAB64
    .word    0x01D020D1          @ 020CAB68
    .word    0x01DC10D1          @ 020CAB6C
    .word    0x01520001          @ 020CAB70
    .word    0x028DDF7A          @ 020CAB74
    .word    0x01A0000E          @ 020CAB78
    .word    0x08BD8038          @ 020CAB7C
    .word    0xE3550081          @ 020CAB80
    .word    0x01DC10D1          @ 020CAB84
    .word    0x03510040          @ 020CAB88
    .word    0x128E1001          @ 020CAB8C
    .word    0x11A01801          @ 020CAB90
    .word    0x11A0E841          @ 020CAB94
    .word    0x1AFFFFEE          @ 020CAB98
    .word    0xE3E00000          @ 020CAB9C
    .word    0xE28DDF7A          @ 020CABA0
    .word    0xE8BD8038          @ 020CABA4
    .word    0x02140A0C          @ 020CABA8

@ ======================================================================
@ strlen_020CABAC  [arm]  addr=0x020CABAC size=0x60  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_020CABAC:
    .arm
    mov      r3, #0                   @ 020CABAC 0030a0e3
loc_020CABB0:
    ldrb     ip, [r0, r3]             @ 020CABB0 03c0d0e7
    cmp      ip, #0xff                @ 020CABB4 ff005ce3
    ldrbeq   r2, [r1, r3]             @ 020CABB8 0320d107
    cmpeq    r2, #0xff                @ 020CABBC ff005203
    moveq    r0, #0                   @ 020CABC0 0000a003
    bxeq     lr                       @ 020CABC4 1eff2f01
    cmp      ip, #0xff                @ 020CABC8 ff005ce3
    mvneq    r0, #0                   @ 020CABCC 0000e003
    bxeq     lr                       @ 020CABD0 1eff2f01
    ldrb     r2, [r1, r3]             @ 020CABD4 0320d1e7
    cmp      r2, #0xff                @ 020CABD8 ff0052e3
    moveq    r0, #1                   @ 020CABDC 0100a003
    bxeq     lr                       @ 020CABE0 1eff2f01
    cmp      ip, r2                   @ 020CABE4 02005ce1
    mvnlo    r0, #0                   @ 020CABE8 0000e033
    bxlo     lr                       @ 020CABEC 1eff2f31
    movhi    r0, #1                   @ 020CABF0 0100a083
    bxhi     lr                       @ 020CABF4 1eff2f81
    add      r2, r3, #1               @ 020CABF8 012083e2
    lsl      r2, r2, #0x10            @ 020CABFC 0228a0e1
    asr      r3, r2, #0x10            @ 020CAC00 4238a0e1
    b        loc_020CABB0             @ 020CAC04 e9ffffea
    .word    0xE12FFF1E          @ 020CAC08

@ ======================================================================
@ sub_020CAC0C  [arm]  addr=0x020CAC0C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CAC80
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CAC0C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CAC0C f04f2de9
    sub      sp, sp, #0x94            @ 020CAC10 94d04de2
    mov      sl, r0                   @ 020CAC14 00a0a0e1
    mov      r0, r1                   @ 020CAC18 0100a0e1
    str      r1, [sp]                 @ 020CAC1C 00108de5
    cmp      r0, #0                   @ 020CAC20 000050e3
    mov      r7, #0                   @ 020CAC24 0070a0e3
    ble      sub_020CAC80             @ 020CAC28 140000da
    mov      r5, #0xff                @ 020CAC2C ff50a0e3
    mov      r6, r7                   @ 020CAC30 0760a0e1
    mov      r4, #0x8c                @ 020CAC34 8c40a0e3

@ ======================================================================
@ sub_020CAC38  [arm]  addr=0x020CAC38 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CAB18, sub_020CAC38
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAC38:
    .arm
    mla      sb, r7, r4, sl           @ 020CAC38 97a429e0
    mov      r8, r6                   @ 020CAC3C 0680a0e1
loc_020CAC40:
    lsl      r1, r8, #1               @ 020CAC40 8810a0e1
    ldrsb    r0, [sb, r1]             @ 020CAC44 d10099e1
    cmp      r0, #0                   @ 020CAC48 000050e3
    addeq    r0, sb, r8               @ 020CAC4C 08008900
    strbeq   r5, [r0, #0x60]          @ 020CAC50 6050c005
    beq      loc_020CAC70             @ 020CAC54 0500000a
    add      r0, sb, r1               @ 020CAC58 010089e0
    bl       sub_020CAB18             @ 020CAC5C adffffeb
    add      r1, sb, r8               @ 020CAC60 081089e0
    strb     r0, [r1, #0x60]          @ 020CAC64 6000c1e5
    add      r8, r8, #1               @ 020CAC68 018088e2
    b        loc_020CAC40             @ 020CAC6C f3ffffea
loc_020CAC70:
    ldr      r0, [sp]                 @ 020CAC70 00009de5
    add      r7, r7, #1               @ 020CAC74 017087e2
    cmp      r7, r0                   @ 020CAC78 000057e1
    blt      sub_020CAC38             @ 020CAC7C edffffba

@ ======================================================================
@ sub_020CAC80  [arm]  addr=0x020CAC80 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CAD28
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAC80:
    .arm
    ldr      r0, [sp]                 @ 020CAC80 00009de5
    mov      sb, #0                   @ 020CAC84 0090a0e3
    sub      r0, r0, #1               @ 020CAC88 010040e2
    str      r0, [sp, #4]             @ 020CAC8C 04008de5
    cmp      r0, #0                   @ 020CAC90 000050e3
    ble      sub_020CAD28             @ 020CAC94 230000da
    mov      r5, #0x8c                @ 020CAC98 8c50a0e3
    add      r6, sp, #8               @ 020CAC9C 08608de2
    mov      fp, r5                   @ 020CACA0 05b0a0e1

@ ======================================================================
@ sub_020CACA4  [arm]  addr=0x020CACA4 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CAD18, strlen_020CABAC, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CACA4:
    .arm
    ldr      r8, [sp, #4]             @ 020CACA4 04809de5
    mov      r0, r8                   @ 020CACA8 0800a0e1
    cmp      r0, sb                   @ 020CACAC 090050e1
    ble      sub_020CAD18             @ 020CACB0 180000da
loc_020CACB4:
    mul      r7, r8, fp               @ 020CACB4 980b07e0
    sub      r0, r7, #0x8c            @ 020CACB8 8c0047e2
    add      r0, sl, r0               @ 020CACBC 00008ae0
    add      r1, sl, r7               @ 020CACC0 07108ae0
    add      r0, r0, #0x60            @ 020CACC4 600080e2
    add      r1, r1, #0x60            @ 020CACC8 601081e2
    bl       strlen_020CABAC          @ 020CACCC b6ffffeb
    cmp      r0, #1                   @ 020CACD0 010050e3
    bne      loc_020CAD0C             @ 020CACD4 0c00001a
    mov      r1, r6                   @ 020CACD8 0610a0e1
    mov      r2, r5                   @ 020CACDC 0520a0e1
    add      r0, sl, r7               @ 020CACE0 07008ae0
    bl       mi_cpu_copy8             @ 020CACE4 05f5fceb
    sub      r4, r7, #0x8c            @ 020CACE8 8c4047e2
    mov      r2, r5                   @ 020CACEC 0520a0e1
    add      r1, sl, r7               @ 020CACF0 07108ae0
    add      r0, sl, r4               @ 020CACF4 04008ae0
    bl       mi_cpu_copy8             @ 020CACF8 00f5fceb
    add      r1, sl, r4               @ 020CACFC 04108ae0
    mov      r0, r6                   @ 020CAD00 0600a0e1
    mov      r2, r5                   @ 020CAD04 0520a0e1
    bl       mi_cpu_copy8             @ 020CAD08 fcf4fceb
loc_020CAD0C:
    sub      r8, r8, #1               @ 020CAD0C 018048e2
    cmp      r8, sb                   @ 020CAD10 090058e1
    bgt      loc_020CACB4             @ 020CAD14 e6ffffca

@ ======================================================================
@ sub_020CAD18  [arm]  addr=0x020CAD18 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CACA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAD18:
    .arm
    ldr      r0, [sp, #4]             @ 020CAD18 04009de5
    add      sb, sb, #1               @ 020CAD1C 019089e2
    cmp      sb, r0                   @ 020CAD20 000059e1
    blt      sub_020CACA4             @ 020CAD24 deffffba

@ ======================================================================
@ sub_020CAD28  [arm]  addr=0x020CAD28 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAD28:
    .arm
    ldr      r0, [sp]                 @ 020CAD28 00009de5
    mov      r2, #0                   @ 020CAD2C 0020a0e3
    cmp      r0, #0                   @ 020CAD30 000050e3
    addle    sp, sp, #0x94            @ 020CAD34 94d08dd2
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAD38 f08fbdd8
    mov      r1, #0x8c                @ 020CAD3C 8c10a0e3

@ ======================================================================
@ sub_020CAD40  [arm]  addr=0x020CAD40 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CAD40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAD40:
    .arm
    mla      r0, r2, r1, sl           @ 020CAD40 92a120e0
    strh     r2, [r0, #0x7c]          @ 020CAD44 bc27c0e1
    ldr      r0, [sp]                 @ 020CAD48 00009de5
    add      r2, r2, #1               @ 020CAD4C 012082e2
    cmp      r2, r0                   @ 020CAD50 000052e1
    blt      sub_020CAD40             @ 020CAD54 f9ffffba
    add      sp, sp, #0x94            @ 020CAD58 94d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAD5C f08fbde8

@ ======================================================================
@ sub_020CAD60  [arm]  addr=0x020CAD60 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CAD60:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CAD60 f84f2de9
    sub      sp, sp, #0x90            @ 020CAD64 90d04de2
    sub      r1, r1, #1               @ 020CAD68 011041e2
    mov      r4, r0                   @ 020CAD6C 0040a0e1
    mov      r0, r1                   @ 020CAD70 0100a0e1
    str      r1, [sp]                 @ 020CAD74 00108de5
    cmp      r0, #0                   @ 020CAD78 000050e3
    mov      sb, #0                   @ 020CAD7C 0090a0e3
    addle    sp, sp, #0x90            @ 020CAD80 90d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAD84 f88fbdd8
    mov      r6, #0x8c                @ 020CAD88 8c60a0e3
    add      r7, sp, #4               @ 020CAD8C 04708de2
    mov      fp, r6                   @ 020CAD90 06b0a0e1

@ ======================================================================
@ sub_020CAD94  [arm]  addr=0x020CAD94 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CAE08, sub_020CADFC, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAD94:
    .arm
    ldr      r8, [sp]                 @ 020CAD94 00809de5
    mov      r0, r8                   @ 020CAD98 0800a0e1
    cmp      r0, sb                   @ 020CAD9C 090050e1
    ble      sub_020CAE08             @ 020CADA0 180000da
loc_020CADA4:
    mul      r5, r8, fp               @ 020CADA4 980b05e0
    add      sl, r4, r5               @ 020CADA8 05a084e0
    ldr      ip, [sl, #-0x20]         @ 020CADAC 20c01ae5
    ldr      lr, [sl, #-0x1c]         @ 020CADB0 1ce01ae5
    ldr      r0, [sl, #0x70]          @ 020CADB4 70009ae5
    ldr      r2, [sl, #0x6c]          @ 020CADB8 6c209ae5
    cmp      lr, r0                   @ 020CADBC 00005ee1
    cmpeq    ip, r2                   @ 020CADC0 02005c01
    bls      sub_020CADFC             @ 020CADC4 0c00009a
    mov      r0, sl                   @ 020CADC8 0a00a0e1
    mov      r1, r7                   @ 020CADCC 0710a0e1
    mov      r2, r6                   @ 020CADD0 0620a0e1
    bl       mi_cpu_copy8             @ 020CADD4 c9f4fceb
    sub      r5, r5, #0x8c            @ 020CADD8 8c5045e2
    mov      r1, sl                   @ 020CADDC 0a10a0e1
    mov      r2, r6                   @ 020CADE0 0620a0e1
    add      r0, r4, r5               @ 020CADE4 050084e0
    bl       mi_cpu_copy8             @ 020CADE8 c4f4fceb
    add      r1, r4, r5               @ 020CADEC 051084e0
    mov      r0, r7                   @ 020CADF0 0700a0e1
    mov      r2, r6                   @ 020CADF4 0620a0e1
    bl       mi_cpu_copy8             @ 020CADF8 c0f4fceb

@ ======================================================================
@ sub_020CADFC  [arm]  addr=0x020CADFC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CADFC:
    .arm
    sub      r8, r8, #1               @ 020CADFC 018048e2
    cmp      r8, sb                   @ 020CAE00 090058e1
    bgt      loc_020CADA4             @ 020CAE04 e6ffffca

@ ======================================================================
@ sub_020CAE08  [arm]  addr=0x020CAE08 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CAD94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAE08:
    .arm
    ldr      r0, [sp]                 @ 020CAE08 00009de5
    add      sb, sb, #1               @ 020CAE0C 019089e2
    cmp      sb, r0                   @ 020CAE10 000059e1
    blt      sub_020CAD94             @ 020CAE14 deffffba
    add      sp, sp, #0x90            @ 020CAE18 90d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAE1C f88fbde8

@ ======================================================================
@ sub_020CAE20  [arm]  addr=0x020CAE20 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CAE20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CAE20 f84f2de9
    sub      sp, sp, #0x90            @ 020CAE24 90d04de2
    sub      r1, r1, #1               @ 020CAE28 011041e2
    mov      r4, r0                   @ 020CAE2C 0040a0e1
    mov      r0, r1                   @ 020CAE30 0100a0e1
    str      r1, [sp]                 @ 020CAE34 00108de5
    cmp      r0, #0                   @ 020CAE38 000050e3
    mov      sb, #0                   @ 020CAE3C 0090a0e3
    addle    sp, sp, #0x90            @ 020CAE40 90d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAE44 f88fbdd8
    mov      r6, #0x8c                @ 020CAE48 8c60a0e3
    add      r7, sp, #4               @ 020CAE4C 04708de2
    mov      fp, r6                   @ 020CAE50 06b0a0e1

@ ======================================================================
@ sub_020CAE54  [arm]  addr=0x020CAE54 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CAEC8, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAE54:
    .arm
    ldr      r8, [sp]                 @ 020CAE54 00809de5
    mov      r0, r8                   @ 020CAE58 0800a0e1
    cmp      r0, sb                   @ 020CAE5C 090050e1
    ble      sub_020CAEC8             @ 020CAE60 180000da
loc_020CAE64:
    mul      r5, r8, fp               @ 020CAE64 980b05e0
    add      sl, r4, r5               @ 020CAE68 05a084e0
    ldr      ip, [sl, #-0x20]         @ 020CAE6C 20c01ae5
    ldr      lr, [sl, #-0x1c]         @ 020CAE70 1ce01ae5
    ldr      r0, [sl, #0x70]          @ 020CAE74 70009ae5
    ldr      r2, [sl, #0x6c]          @ 020CAE78 6c209ae5
    cmp      lr, r0                   @ 020CAE7C 00005ee1
    cmpeq    ip, r2                   @ 020CAE80 02005c01
    bhs      loc_020CAEBC             @ 020CAE84 0c00002a
    mov      r0, sl                   @ 020CAE88 0a00a0e1
    mov      r1, r7                   @ 020CAE8C 0710a0e1
    mov      r2, r6                   @ 020CAE90 0620a0e1
    bl       mi_cpu_copy8             @ 020CAE94 99f4fceb
    sub      r5, r5, #0x8c            @ 020CAE98 8c5045e2
    mov      r1, sl                   @ 020CAE9C 0a10a0e1
    mov      r2, r6                   @ 020CAEA0 0620a0e1
    add      r0, r4, r5               @ 020CAEA4 050084e0
    bl       mi_cpu_copy8             @ 020CAEA8 94f4fceb
    add      r1, r4, r5               @ 020CAEAC 051084e0
    mov      r0, r7                   @ 020CAEB0 0700a0e1
    mov      r2, r6                   @ 020CAEB4 0620a0e1
    bl       mi_cpu_copy8             @ 020CAEB8 90f4fceb
loc_020CAEBC:
    sub      r8, r8, #1               @ 020CAEBC 018048e2
    cmp      r8, sb                   @ 020CAEC0 090058e1
    bgt      loc_020CAE64             @ 020CAEC4 e6ffffca

@ ======================================================================
@ sub_020CAEC8  [arm]  addr=0x020CAEC8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CAE54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CAEC8:
    .arm
    ldr      r0, [sp]                 @ 020CAEC8 00009de5
    add      sb, sb, #1               @ 020CAECC 019089e2
    cmp      sb, r0                   @ 020CAED0 000059e1
    blt      sub_020CAE54             @ 020CAED4 deffffba
    add      sp, sp, #0x90            @ 020CAED8 90d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CAEDC f88fbde8

@ ======================================================================
@ sub_020CAEE0  [arm]  addr=0x020CAEE0 size=0x1B0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CB090, save_digimon_find_slot, save_digimon_get, species_get_info
@   - Called from 2 known site(s)
@ ======================================================================
sub_020CAEE0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CAEE0 f84f2de9
    mov      r8, r1                   @ 020CAEE4 0180a0e1
    mov      sb, r0                   @ 020CAEE8 0090a0e1
    mov      r7, r2                   @ 020CAEEC 0270a0e1
    cmp      r8, #0                   @ 020CAEF0 000058e3
    mov      r5, #0                   @ 020CAEF4 0050a0e3
    ble      sub_020CB090             @ 020CAEF8 640000da
    mov      fp, r5                   @ 020CAEFC 05b0a0e1
    mvn      sl, #0                   @ 020CAF00 00a0e0e3
loc_020CAF04:
    mov      r0, #0x8c                @ 020CAF04 8c00a0e3
    mla      r6, r5, r0, sb           @ 020CAF08 959026e0
    ldr      r1, [r6, #0x78]          @ 020CAF0C 781096e5
    ldr      r0, [r6, #0x74]          @ 020CAF10 740096e5
    cmp      r1, #0                   @ 020CAF14 000051e3
    cmpeq    r0, #0                   @ 020CAF18 00005003
    streq    sl, [r6, #0x6c]          @ 020CAF1C 6ca08605
    moveq    r0, #0                   @ 020CAF20 0000a003
    streq    r0, [r6, #0x70]          @ 020CAF24 70008605
    beq      loc_020CB07C             @ 020CAF28 5300000a
    bl       save_digimon_find_slot   @ 020CAF2C b38bffeb
    bl       save_digimon_get         @ 020CAF30 cb8bffeb
    mov      r4, r0                   @ 020CAF34 0040a0e1
    ldrsh    r0, [r4, #0xc]           @ 020CAF38 fc00d4e1
    bl       species_get_info         @ 020CAF3C 2586ffeb
    cmp      r7, #5                   @ 020CAF40 050057e3
    addls    pc, pc, r7, lsl #2       @ 020CAF44 07f18f90
    b        loc_020CB07C             @ 020CAF48 4b0000ea
    .word    0xEA000004          @ 020CAF4C
    .word    0xEA000039          @ 020CAF50
    .word    0xEA00003D          @ 020CAF54
    .word    0xEA00003F          @ 020CAF58
    .word    0xEA000042          @ 020CAF5C
    .word    0xEA000045          @ 020CAF60
    .word    0xE3A00006          @ 020CAF64
    .word    0xE586006C          @ 020CAF68
    .word    0xE586B070          @ 020CAF6C
    .word    0xE5960074          @ 020CAF70
    .word    0xE5961078          @ 020CAF74
    .word    0xEBFF8D3B          @ 020CAF78
    .word    0xE3500001          @ 020CAF7C
    .word    0x0586B06C          @ 020CAF80
    .word    0x0586B070          @ 020CAF84
    .word    0xE5960074          @ 020CAF88
    .word    0xE5961078          @ 020CAF8C
    .word    0xE3A02000          @ 020CAF90
    .word    0xEBFF8D4A          @ 020CAF94
    .word    0xE3500001          @ 020CAF98
    .word    0x03A00001          @ 020CAF9C
    .word    0x0586006C          @ 020CAFA0
    .word    0x03A00000          @ 020CAFA4
    .word    0x05860070          @ 020CAFA8
    .word    0xE5960074          @ 020CAFAC
    .word    0xE5961078          @ 020CAFB0
    .word    0xE3A02001          @ 020CAFB4
    .word    0xEBFF8D41          @ 020CAFB8
    .word    0xE3500001          @ 020CAFBC
    .word    0x03A00002          @ 020CAFC0
    .word    0x0586006C          @ 020CAFC4
    .word    0x03A00000          @ 020CAFC8
    .word    0x05860070          @ 020CAFCC
    .word    0xE5960074          @ 020CAFD0
    .word    0xE5961078          @ 020CAFD4
    .word    0xE3A02002          @ 020CAFD8
    .word    0xEBFF8D38          @ 020CAFDC
    .word    0xE3500001          @ 020CAFE0
    .word    0x03A00003          @ 020CAFE4
    .word    0x0586006C          @ 020CAFE8
    .word    0x03A00000          @ 020CAFEC
    .word    0x05860070          @ 020CAFF0
    .word    0xE5960074          @ 020CAFF4
    .word    0xE5961078          @ 020CAFF8
    .word    0xE3A02003          @ 020CAFFC
    .word    0xEBFF8D2F          @ 020CB000
    .word    0xE3500001          @ 020CB004
    .word    0x03A00004          @ 020CB008
    .word    0x0586006C          @ 020CB00C
    .word    0x03A00000          @ 020CB010
    .word    0x05860070          @ 020CB014
    .word    0xE5960074          @ 020CB018
    .word    0xE5961078          @ 020CB01C
    .word    0xEBFF8D38          @ 020CB020
    .word    0xE3500001          @ 020CB024
    .word    0x03A00005          @ 020CB028
    .word    0x0586006C          @ 020CB02C
    .word    0x03A00000          @ 020CB030
    .word    0x05860070          @ 020CB034
    .word    0xEA00000F          @ 020CB038
    .word    0xE1D403DC          @ 020CB03C
    .word    0xE586006C          @ 020CB040
    .word    0xE1A00FC0          @ 020CB044
    .word    0xE5860070          @ 020CB048
    .word    0xEA00000A          @ 020CB04C
    .word    0xE5900000          @ 020CB050
    .word    0xE1D000D3          @ 020CB054
    .word    0xEAFFFFF8          @ 020CB058
    .word    0xE1A00006          @ 020CB05C
    .word    0xE284100E          @ 020CB060
    .word    0xEBFD3EF4          @ 020CB064
    .word    0xEA000003          @ 020CB068
    .word    0xE2861074          @ 020CB06C
    .word    0xE286006C          @ 020CB070
    .word    0xE891000C          @ 020CB074
    .word    0xE880000C          @ 020CB078
loc_020CB07C:
    add      r0, r5, #1               @ 020CB07C 010085e2
    lsl      r0, r0, #0x10            @ 020CB080 0008a0e1
    cmp      r8, r0, asr #16          @ 020CB084 400858e1
    asr      r5, r0, #0x10            @ 020CB088 4058a0e1
    bgt      loc_020CAF04             @ 020CB08C 9cffffca

@ ======================================================================
@ sub_020CB090  [arm]  addr=0x020CB090 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CB090:
    .arm
    cmp      r7, #5                   @ 020CB090 050057e3
    mov      r4, #0x8c                @ 020CB094 8c40a0e3
    addls    pc, pc, r7, lsl #2       @ 020CB098 07f18f90
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CB09C f88fbde8

