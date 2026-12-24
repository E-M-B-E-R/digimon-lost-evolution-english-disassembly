@ FILE 013_gx3d_02026F58.s  addr=0x02026F58-0x02028FA8  category=gx3d
@ Mostly: 3D geometry/rendering engine setup and command submission. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02026F58  [arm]  addr=0x02026F58 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026F84
@   - Called from 2 known site(s)
@ ======================================================================
sub_02026F58:
    .arm
    push     {r3, lr}                 @ 02026F58 08402de9
    mov      r2, r1                   @ 02026F5C 0120a0e1
    mov      ip, #0                   @ 02026F60 00c0a0e3
    mov      r1, #0xff                @ 02026F64 ff10a0e3
    mov      r3, #1                   @ 02026F68 0130a0e3
    str      ip, [sp]                 @ 02026F6C 00c08de5
    bl       sub_02026F84             @ 02026F70 030000eb
    cmp      r0, #0                   @ 02026F74 000050e3
    moveq    r0, #1                   @ 02026F78 0100a003
    movne    r0, #0                   @ 02026F7C 0000a013
    pop      {r3, pc}                 @ 02026F80 0880bde8

@ ======================================================================
@ sub_02026F84  [arm]  addr=0x02026F84 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020268A0, sub_02027008, sub_02027274, sub_02026B84
@   - Called from 2 known site(s)
@ ======================================================================
sub_02026F84:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02026F84 f8402de9
    mov      r7, r1                   @ 02026F88 0170a0e1
    mov      r6, r2                   @ 02026F8C 0260a0e1
    mov      r5, r3                   @ 02026F90 0350a0e1
    bl       sub_020268A0             @ 02026F94 41feffeb
    movs     r4, r0                   @ 02026F98 0040b0e1
    moveq    r0, #2                   @ 02026F9C 0200a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02026FA0 f880bd08
    mov      r0, #0                   @ 02026FA4 0000a0e3
    str      r0, [sp]                 @ 02026FA8 00008de5
    ldrh     r0, [r4, #4]             @ 02026FAC b400d4e1
    mov      r1, r7                   @ 02026FB0 0710a0e1
    mov      r2, r6                   @ 02026FB4 0620a0e1
    mov      r3, r5                   @ 02026FB8 0530a0e1
    bl       sub_02027008             @ 02026FBC 110000eb
    cmp      r0, #0                   @ 02026FC0 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02026FC4 f880bd18
    tst      r7, #1                   @ 02026FC8 010017e3
    ldr      r0, [r4]                 @ 02026FCC 000094e5
    beq      loc_02026FF0             @ 02026FD0 0600000a
    mov      r1, r6                   @ 02026FD4 0610a0e1
    mov      r2, r5                   @ 02026FD8 0520a0e1
    bl       sub_02027274             @ 02026FDC a40000eb
    cmp      r0, #0                   @ 02026FE0 000050e3
    bne      loc_02026FF4             @ 02026FE4 0200001a
    mov      r0, #6                   @ 02026FE8 0600a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02026FEC f880bde8
loc_02026FF0:
    bl       sub_02026B84             @ 02026FF0 e3feffeb
loc_02026FF4:
    ldr      r1, [sp, #0x18]          @ 02026FF4 18109de5
    cmp      r1, #0                   @ 02026FF8 000051e3
    strne    r0, [r1]                 @ 02026FFC 00008115
    mov      r0, #0                   @ 02027000 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02027004 f880bde8

@ ======================================================================
@ sub_02027008  [arm]  addr=0x02027008 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026968, sub_020272E0, sub_02026B84
@   - Called from 3 known site(s)
@ ======================================================================
sub_02027008:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02027008 f84f2de9
    sub      sp, sp, #8               @ 0202700C 08d04de2
    mov      sl, r1                   @ 02027010 01a0a0e1
    mov      sb, r2                   @ 02027014 0290a0e1
    mov      fp, r3                   @ 02027018 03b0a0e1
    bl       sub_02026968             @ 0202701C 51feffeb
    movs     r5, r0                   @ 02027020 0050b0e1
    addeq    sp, sp, #8               @ 02027024 08d08d02
    moveq    r0, #4                   @ 02027028 0400a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202702C f88fbd08
    tst      sl, #2                   @ 02027030 02001ae3
    ldr      r0, [r5]                 @ 02027034 000095e5
    beq      loc_0202705C             @ 02027038 0700000a
    mov      r1, sb                   @ 0202703C 0910a0e1
    mov      r2, fp                   @ 02027040 0b20a0e1
    bl       sub_020272E0             @ 02027044 a50000eb
    movs     r6, r0                   @ 02027048 0060b0e1
    bne      loc_02027064             @ 0202704C 0400001a
    add      sp, sp, #8               @ 02027050 08d08de2
    mov      r0, #8                   @ 02027054 0800a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02027058 f88fbde8
loc_0202705C:
    bl       sub_02026B84             @ 0202705C c8feffeb
    mov      r6, r0                   @ 02027060 0060a0e1
loc_02027064:
    and      r8, sl, #4               @ 02027064 04800ae2
    mov      r7, #0                   @ 02027068 0070a0e3

@ ======================================================================
@ sub_0202706C  [arm]  addr=0x0202706C size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020269CC, sub_02027148, sub_020276D0, sub_020098EC, sub_0202706C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202706C:
    .arm
    add      r0, r5, r7, lsl #1       @ 0202706C 870085e0
    ldrh     r0, [r0, #4]             @ 02027070 b400d0e1
    ldr      r1, [pc, #0xc8]          @ 02027074 c8109fe5
    cmp      r0, r1                   @ 02027078 010050e1
    beq      loc_02027120             @ 0202707C 2700000a
    bl       sub_020269CC             @ 02027080 51feffeb
    movs     r4, r0                   @ 02027084 0040b0e1
    addeq    sp, sp, #8               @ 02027088 08d08d02
    moveq    r0, #5                   @ 0202708C 0500a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02027090 f88fbd08
    add      r0, sp, #4               @ 02027094 04008de2
    str      r0, [sp]                 @ 02027098 00008de5
    add      r0, r5, r7, lsl #1       @ 0202709C 870085e0
    ldrh     r0, [r0, #4]             @ 020270A0 b400d0e1
    mov      r1, sl                   @ 020270A4 0a10a0e1
    mov      r2, sb                   @ 020270A8 0920a0e1
    mov      r3, fp                   @ 020270AC 0b30a0e1
    bl       sub_02027148             @ 020270B0 240000eb
    cmp      r0, #0                   @ 020270B4 000050e3
    addne    sp, sp, #8               @ 020270B8 08d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020270BC f88fbd18
    ldr      r0, [r4]                 @ 020270C0 000094e5
    lsr      r0, r0, #0x18            @ 020270C4 200ca0e1
    tst      r0, #1                   @ 020270C8 010010e3
    cmpne    r8, #0                   @ 020270CC 00005813
    beq      loc_02027104             @ 020270D0 0b00000a
    str      sb, [sp]                 @ 020270D4 00908de5
    ldr      r1, [r4]                 @ 020270D8 001094e5
    ldr      r0, [sp, #4]             @ 020270DC 04009de5
    lsl      r3, r1, #8               @ 020270E0 0134a0e1
    mov      r1, r6                   @ 020270E4 0610a0e1
    mov      r2, r7                   @ 020270E8 0720a0e1
    lsr      r3, r3, #8               @ 020270EC 2334a0e1
    bl       sub_020276D0             @ 020270F0 760100eb
    cmp      r0, #0                   @ 020270F4 000050e3
    addeq    sp, sp, #8               @ 020270F8 08d08d02
    moveq    r0, #9                   @ 020270FC 0900a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02027100 f88fbd08
loc_02027104:
    cmp      r6, #0                   @ 02027104 000056e3
    ldrne    r2, [sp, #4]             @ 02027108 04209d15
    cmpne    r2, #0                   @ 0202710C 00005213
    beq      loc_02027120             @ 02027110 0200000a
    mov      r0, r6                   @ 02027114 0600a0e1
    mov      r1, r7                   @ 02027118 0710a0e1
    bl       sub_020098EC             @ 0202711C f289ffeb
loc_02027120:
    add      r7, r7, #1               @ 02027120 017087e2
    cmp      r7, #4                   @ 02027124 040057e3
    blt      sub_0202706C             @ 02027128 cfffffba
    ldr      r0, [sp, #0x30]          @ 0202712C 30009de5
    cmp      r0, #0                   @ 02027130 000050e3
    strne    r6, [r0]                 @ 02027134 00608015
    mov      r0, #0                   @ 02027138 0000a0e3
    add      sp, sp, #8               @ 0202713C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02027140 f88fbde8
    .word    0x0000FFFF          @ 02027144

@ ======================================================================
@ sub_02027148  [arm]  addr=0x02027148 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020269CC, sub_020273B8, sub_0202734C, sub_02026B84
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027148:
    .arm
    push     {r4, r5, r6, lr}         @ 02027148 70402de9
    mov      r6, r1                   @ 0202714C 0160a0e1
    mov      r5, r2                   @ 02027150 0250a0e1
    mov      r4, r3                   @ 02027154 0340a0e1
    bl       sub_020269CC             @ 02027158 1bfeffeb
    cmp      r0, #0                   @ 0202715C 000050e3
    moveq    r0, #5                   @ 02027160 0500a003
    popeq    {r4, r5, r6, pc}         @ 02027164 7080bd08
    tst      r6, #4                   @ 02027168 040016e3
    ldr      r0, [r0]                 @ 0202716C 000090e5
    beq      loc_020271B4             @ 02027170 0f00000a
    lsr      r1, r0, #0x18            @ 02027174 201ca0e1
    tst      r1, #1                   @ 02027178 010011e3
    lsl      r0, r0, #8               @ 0202717C 0004a0e1
    mov      r1, r5                   @ 02027180 0510a0e1
    beq      loc_02027198             @ 02027184 0300000a
    mov      r2, r4                   @ 02027188 0420a0e1
    lsr      r0, r0, #8               @ 0202718C 2004a0e1
    bl       sub_020273B8             @ 02027190 880000eb
    b        loc_020271A4             @ 02027194 020000ea
loc_02027198:
    mov      r2, r4                   @ 02027198 0420a0e1
    lsr      r0, r0, #8               @ 0202719C 2004a0e1
    bl       sub_0202734C             @ 020271A0 690000eb
loc_020271A4:
    cmp      r0, #0                   @ 020271A4 000050e3
    bne      loc_020271C0             @ 020271A8 0400001a
    mov      r0, #9                   @ 020271AC 0900a0e3
    pop      {r4, r5, r6, pc}         @ 020271B0 7080bde8
loc_020271B4:
    lsl      r0, r0, #8               @ 020271B4 0004a0e1
    lsr      r0, r0, #8               @ 020271B8 2004a0e1
    bl       sub_02026B84             @ 020271BC 70feffeb
loc_020271C0:
    ldr      r1, [sp, #0x10]          @ 020271C0 10109de5
    cmp      r1, #0                   @ 020271C4 000051e3
    strne    r0, [r1]                 @ 020271C8 00008115
    mov      r0, #0                   @ 020271CC 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020271D0 7080bde8

@ ======================================================================
@ sub_020271D4  [arm]  addr=0x020271D4 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026A94, sub_02026D30, sub_02026ABC, cache_mpu_02006138
@   - Called from 3 known site(s)
@ ======================================================================
sub_020271D4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020271D4 f8412de9
    sub      sp, sp, #4               @ 020271D8 04d04de2
    mov      r8, r0                   @ 020271DC 0080a0e1
    mov      r7, r1                   @ 020271E0 0170a0e1
    mov      r6, r2                   @ 020271E4 0260a0e1
    mov      r4, r3                   @ 020271E8 0340a0e1
    bl       sub_02026A94             @ 020271EC 28feffeb
    movs     r5, r0                   @ 020271F0 0050b0e1
    addeq    sp, sp, #4               @ 020271F4 04d08d02
    moveq    r0, #0                   @ 020271F8 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020271FC f881bd08
    ldr      r0, [sp, #0x20]          @ 02027200 20009de5
    cmp      r0, #0                   @ 02027204 000050e3
    addeq    sp, sp, #4               @ 02027208 04d08d02
    moveq    r0, #0                   @ 0202720C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02027210 f881bd08
    mov      r2, r7                   @ 02027214 0720a0e1
    mov      r3, r6                   @ 02027218 0630a0e1
    add      r1, r5, #0x20            @ 0202721C 201085e2
    str      r4, [sp]                 @ 02027220 00408de5
    bl       sub_02026D30             @ 02027224 c1feffeb
    movs     r4, r0                   @ 02027228 0040b0e1
    addeq    sp, sp, #4               @ 0202722C 04d08d02
    moveq    r0, #0                   @ 02027230 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02027234 f881bd08
    mov      r0, r8                   @ 02027238 0800a0e1
    mov      r1, r4                   @ 0202723C 0410a0e1
    mov      r2, r5                   @ 02027240 0520a0e1
    mov      r3, #0                   @ 02027244 0030a0e3
    bl       sub_02026ABC             @ 02027248 1bfeffeb
    cmp      r5, r0                   @ 0202724C 000055e1
    addne    sp, sp, #4               @ 02027250 04d08d12
    movne    r0, #0                   @ 02027254 0000a013
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 02027258 f881bd18
    mov      r0, r4                   @ 0202725C 0400a0e1
    mov      r1, r5                   @ 02027260 0510a0e1
    bl       cache_mpu_02006138       @ 02027264 b37bffeb
    mov      r0, r4                   @ 02027268 0400a0e1
    add      sp, sp, #4               @ 0202726C 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02027270 f881bde8

@ ======================================================================
@ sub_02027274  [arm]  addr=0x02027274 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026B84, thunk_02026890, sub_020271D4, sub_02026BAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027274:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02027274 f8402de9
    mov      r7, r0                   @ 02027278 0070a0e1
    mov      r6, r1                   @ 0202727C 0160a0e1
    mov      r5, r2                   @ 02027280 0250a0e1
    bl       sub_02026B84             @ 02027284 3efeffeb
    movs     r4, r0                   @ 02027288 0040b0e1
    bne      loc_020272D4             @ 0202728C 1000001a
    cmp      r5, #0                   @ 02027290 000055e3
    moveq    r2, #0                   @ 02027294 0020a003
    beq      loc_020272A4             @ 02027298 0100000a
    bl       thunk_02026890           @ 0202729C 7bfdffeb
    mov      r2, r0                   @ 020272A0 0020a0e1
loc_020272A4:
    ldr      r1, [pc, #0x30]          @ 020272A4 30109fe5 | func pointer
    mov      r0, r7                   @ 020272A8 0700a0e1
    mov      r3, r7                   @ 020272AC 0730a0e1
    str      r6, [sp]                 @ 020272B0 00608de5
    bl       sub_020271D4             @ 020272B4 c6ffffeb
    mov      r4, r0                   @ 020272B8 0040a0e1
    cmp      r5, #0                   @ 020272BC 000055e3
    cmpne    r4, #0                   @ 020272C0 00005413
    beq      loc_020272D4             @ 020272C4 0200000a
    mov      r0, r7                   @ 020272C8 0700a0e1
    mov      r1, r4                   @ 020272CC 0410a0e1
    bl       sub_02026BAC             @ 020272D0 35feffeb
loc_020272D4:
    mov      r0, r4                   @ 020272D4 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020272D8 f880bde8
    .word    0x02027518          @ 020272DC | func pointer -> sub_02027518

@ ======================================================================
@ sub_020272E0  [arm]  addr=0x020272E0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026B84, thunk_02026890, sub_020271D4, sub_02026BAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020272E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020272E0 f8402de9
    mov      r7, r0                   @ 020272E4 0070a0e1
    mov      r6, r1                   @ 020272E8 0160a0e1
    mov      r5, r2                   @ 020272EC 0250a0e1
    bl       sub_02026B84             @ 020272F0 23feffeb
    movs     r4, r0                   @ 020272F4 0040b0e1
    bne      loc_02027340             @ 020272F8 1000001a
    cmp      r5, #0                   @ 020272FC 000055e3
    moveq    r2, #0                   @ 02027300 0020a003
    beq      loc_02027310             @ 02027304 0100000a
    bl       thunk_02026890           @ 02027308 60fdffeb
    mov      r2, r0                   @ 0202730C 0020a0e1
loc_02027310:
    ldr      r1, [pc, #0x30]          @ 02027310 30109fe5 | func pointer
    mov      r0, r7                   @ 02027314 0700a0e1
    mov      r3, r7                   @ 02027318 0730a0e1
    str      r6, [sp]                 @ 0202731C 00608de5
    bl       sub_020271D4             @ 02027320 abffffeb
    mov      r4, r0                   @ 02027324 0040a0e1
    cmp      r5, #0                   @ 02027328 000055e3
    cmpne    r4, #0                   @ 0202732C 00005413
    beq      loc_02027340             @ 02027330 0200000a
    mov      r0, r7                   @ 02027334 0700a0e1
    mov      r1, r4                   @ 02027338 0410a0e1
    bl       sub_02026BAC             @ 0202733C 1afeffeb
loc_02027340:
    mov      r0, r4                   @ 02027340 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02027344 f880bde8
    .word    0x02027540          @ 02027348 | func pointer -> sub_02027540

@ ======================================================================
@ sub_0202734C  [arm]  addr=0x0202734C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026B84, thunk_02026890, sub_020271D4, sub_02026BAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202734C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202734C f8402de9
    mov      r7, r0                   @ 02027350 0070a0e1
    mov      r6, r1                   @ 02027354 0160a0e1
    mov      r5, r2                   @ 02027358 0250a0e1
    bl       sub_02026B84             @ 0202735C 08feffeb
    movs     r4, r0                   @ 02027360 0040b0e1
    bne      loc_020273AC             @ 02027364 1000001a
    cmp      r5, #0                   @ 02027368 000055e3
    moveq    r2, #0                   @ 0202736C 0020a003
    beq      loc_0202737C             @ 02027370 0100000a
    bl       thunk_02026890           @ 02027374 45fdffeb
    mov      r2, r0                   @ 02027378 0020a0e1
loc_0202737C:
    ldr      r1, [pc, #0x30]          @ 0202737C 30109fe5 | func pointer
    mov      r0, r7                   @ 02027380 0700a0e1
    mov      r3, r7                   @ 02027384 0730a0e1
    str      r6, [sp]                 @ 02027388 00608de5
    bl       sub_020271D4             @ 0202738C 90ffffeb
    mov      r4, r0                   @ 02027390 0040a0e1
    cmp      r5, #0                   @ 02027394 000055e3
    cmpne    r4, #0                   @ 02027398 00005413
    beq      loc_020273AC             @ 0202739C 0200000a
    mov      r0, r7                   @ 020273A0 0700a0e1
    mov      r1, r4                   @ 020273A4 0410a0e1
    bl       sub_02026BAC             @ 020273A8 fffdffeb
loc_020273AC:
    mov      r0, r4                   @ 020273AC 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020273B0 f880bde8
    .word    0x02027570          @ 020273B4 | func pointer -> sub_02027570

@ ======================================================================
@ sub_020273B8  [arm]  addr=0x020273B8 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026B84, sub_02026ABC, thunk_02026890, sub_02026D30, mi_cpu_copy8, mi_cpu_fill8, cache_mpu_02006138, sub_02026BAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020273B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020273B8 f8432de9
    mov      sb, r0                   @ 020273BC 0090a0e1
    mov      r8, r1                   @ 020273C0 0180a0e1
    mov      r7, r2                   @ 020273C4 0270a0e1
    bl       sub_02026B84             @ 020273C8 edfdffeb
    movs     r5, r0                   @ 020273CC 0050b0e1
    bne      loc_020274AC             @ 020273D0 3500001a
    ldr      r1, [pc, #0xd8]          @ 020273D4 d8109fe5
    mov      r0, sb                   @ 020273D8 0900a0e1
    mov      r2, #0x3c                @ 020273DC 3c20a0e3
    mov      r3, #0                   @ 020273E0 0030a0e3
    bl       sub_02026ABC             @ 020273E4 b4fdffeb
    cmp      r0, #0x3c                @ 020273E8 3c0050e3
    movne    r0, #0                   @ 020273EC 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020273F0 f883bd18
    ldr      r0, [pc, #0xbc]          @ 020273F4 bc009fe5
    cmp      r8, #0                   @ 020273F8 000058e3
    ldr      r0, [r0, #0x38]          @ 020273FC 380090e5
    lsl      r6, r0, #2               @ 02027400 0061a0e1
    lsl      r4, r6, #1               @ 02027404 8640a0e1
    moveq    r0, #0                   @ 02027408 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202740C f883bd08
    cmp      r7, #0                   @ 02027410 000057e3
    moveq    r3, #0                   @ 02027414 0030a003
    beq      loc_02027424             @ 02027418 0100000a
    bl       thunk_02026890           @ 0202741C 1bfdffeb
    mov      r3, r0                   @ 02027420 0030a0e1
loc_02027424:
    ldr      r2, [pc, #0x90]          @ 02027424 90209fe5 | func pointer
    mov      r0, r8                   @ 02027428 0800a0e1
    add      r1, r4, #0x5c            @ 0202742C 5c1084e2
    str      sb, [sp]                 @ 02027430 00908de5
    bl       sub_02026D30             @ 02027434 3dfeffeb
    movs     r5, r0                   @ 02027438 0050b0e1
    moveq    r0, #0                   @ 0202743C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02027440 f883bd08
    mov      r0, sb                   @ 02027444 0900a0e1
    mov      r1, r5                   @ 02027448 0510a0e1
    add      r2, r6, #0x3c            @ 0202744C 3c2086e2
    mov      r3, #0                   @ 02027450 0030a0e3
    bl       sub_02026ABC             @ 02027454 98fdffeb
    add      r1, r6, #0x3c            @ 02027458 3c1086e2
    cmp      r0, r1                   @ 0202745C 010050e1
    movne    r0, #0                   @ 02027460 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02027464 f883bd18
    ldr      r1, [r5, #0x38]          @ 02027468 381095e5
    add      r0, r5, #0x3c            @ 0202746C 3c0085e2
    mov      r2, r6                   @ 02027470 0620a0e1
    add      r1, r0, r1, lsl #2       @ 02027474 011180e0
    bl       mi_cpu_copy8             @ 02027478 2083ffeb
    mov      r2, r6                   @ 0202747C 0620a0e1
    add      r0, r5, #0x3c            @ 02027480 3c0085e2
    mov      r1, #0                   @ 02027484 0010a0e3
    bl       mi_cpu_fill8             @ 02027488 be82ffeb
    mov      r0, r5                   @ 0202748C 0500a0e1
    add      r1, r4, #0x3c            @ 02027490 3c1084e2
    bl       cache_mpu_02006138       @ 02027494 277bffeb
    cmp      r7, #0                   @ 02027498 000057e3
    beq      loc_020274AC             @ 0202749C 0200000a
    mov      r0, sb                   @ 020274A0 0900a0e1
    mov      r1, r5                   @ 020274A4 0510a0e1
    bl       sub_02026BAC             @ 020274A8 bffdffeb
loc_020274AC:
    mov      r0, r5                   @ 020274AC 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020274B0 f883bde8
    .word    0x02160A84          @ 020274B4
    .word    0x02160A84          @ 020274B8
    .word    0x020275A0          @ 020274BC | func pointer -> sub_020275A0

@ ======================================================================
@ sub_020274C0  [arm]  addr=0x020274C0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02026878, sub_02026B84, sub_02026BAC, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_020274C0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020274C0 f8402de9
    movs     r4, r1                   @ 020274C4 0140b0e1
    mov      r7, r0                   @ 020274C8 0070a0e1
    mov      r6, r2                   @ 020274CC 0260a0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 020274D0 f880bd08
    bl       os_disable_irq           @ 020274D4 867fffeb
    mov      r5, r0                   @ 020274D8 0050a0e1
    mov      r0, r4                   @ 020274DC 0400a0e1
    bl       sub_02026878             @ 020274E0 e4fcffeb
loc_020274E4:
    mov      r4, r0                   @ 020274E4 0040a0e1
    mov      r0, r6                   @ 020274E8 0600a0e1
    bl       sub_02026B84             @ 020274EC a4fdffeb
    cmp      r7, r0                   @ 020274F0 000057e1
    bne      loc_02027504             @ 020274F4 0200001a
    mov      r0, r6                   @ 020274F8 0600a0e1
    mov      r1, #0                   @ 020274FC 0010a0e3
    bl       sub_02026BAC             @ 02027500 a9fdffeb
loc_02027504:
    mov      r0, r4                   @ 02027504 0400a0e1
    bl       sub_02026878             @ 02027508 dafcffeb
    mov      r0, r5                   @ 0202750C 0500a0e1
    bl       os_restore_irq           @ 02027510 7c7fffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02027514 f880bde8

@ ======================================================================
@ sub_02027518  [arm]  addr=0x02027518 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020274C0, sub_02008E9C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02027518:
    .arm
    push     {r3, r4, r5, lr}         @ 02027518 38402de9
    mov      r4, r1                   @ 0202751C 0140a0e1
    mov      r1, r2                   @ 02027520 0210a0e1
    mov      r5, r0                   @ 02027524 0050a0e1
    mov      r2, r3                   @ 02027528 0320a0e1
    bl       sub_020274C0             @ 0202752C e3ffffeb
    mov      r0, r5                   @ 02027530 0500a0e1
    add      r1, r5, r4               @ 02027534 041085e0
    bl       sub_02008E9C             @ 02027538 5786ffeb
    pop      {r3, r4, r5, pc}         @ 0202753C 3880bde8

@ ======================================================================
@ sub_02027540  [arm]  addr=0x02027540 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020274C0, sub_02008EBC, sub_020099BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02027540:
    .arm
    push     {r3, r4, r5, lr}         @ 02027540 38402de9
    mov      r4, r1                   @ 02027544 0140a0e1
    mov      r1, r2                   @ 02027548 0210a0e1
    mov      r5, r0                   @ 0202754C 0050a0e1
    mov      r2, r3                   @ 02027550 0320a0e1
    bl       sub_020274C0             @ 02027554 d9ffffeb
    mov      r0, r5                   @ 02027558 0500a0e1
    add      r1, r5, r4               @ 0202755C 041085e0
    bl       sub_02008EBC             @ 02027560 5586ffeb
    mov      r0, r5                   @ 02027564 0500a0e1
    bl       sub_020099BC             @ 02027568 1389ffeb
    pop      {r3, r4, r5, pc}         @ 0202756C 3880bde8

@ ======================================================================
@ sub_02027570  [arm]  addr=0x02027570 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020274C0, sub_02008EDC, sub_02009A54
@   - Called from 0 known site(s)
@ ======================================================================
sub_02027570:
    .arm
    push     {r3, r4, r5, lr}         @ 02027570 38402de9
    mov      r4, r1                   @ 02027574 0140a0e1
    mov      r1, r2                   @ 02027578 0210a0e1
    mov      r5, r0                   @ 0202757C 0050a0e1
    mov      r2, r3                   @ 02027580 0320a0e1
    bl       sub_020274C0             @ 02027584 cdffffeb
    mov      r0, r5                   @ 02027588 0500a0e1
    add      r1, r5, r4               @ 0202758C 041085e0
    bl       sub_02008EDC             @ 02027590 5186ffeb
    mov      r0, r5                   @ 02027594 0500a0e1
    bl       sub_02009A54             @ 02027598 2d89ffeb
    pop      {r3, r4, r5, pc}         @ 0202759C 3880bde8

@ ======================================================================
@ sub_020275A0  [arm]  addr=0x020275A0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020274C0, sub_02009A54
@   - Called from 0 known site(s)
@ ======================================================================
sub_020275A0:
    .arm
    push     {r4, lr}                 @ 020275A0 10402de9
    mov      r1, r2                   @ 020275A4 0210a0e1
    mov      r4, r0                   @ 020275A8 0040a0e1
    mov      r2, r3                   @ 020275AC 0320a0e1
    bl       sub_020274C0             @ 020275B0 c2ffffeb
    mov      r0, r4                   @ 020275B4 0400a0e1
    bl       sub_02009A54             @ 020275B8 2589ffeb
    pop      {r4, pc}                 @ 020275BC 1080bde8

@ ======================================================================
@ sub_020275C0  [arm]  addr=0x020275C0 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009CA4, sub_02009C70, sub_02008EDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020275C0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020275C0 f8402de9
    mov      r5, r2                   @ 020275C4 0250a0e1
    mov      r7, r0                   @ 020275C8 0070a0e1
    mov      r4, r3                   @ 020275CC 0340a0e1
    mov      r6, r1                   @ 020275D0 0160a0e1
    mov      r0, r5                   @ 020275D4 0500a0e1
    mov      r1, r4                   @ 020275D8 0410a0e1
    bl       sub_02009CA4             @ 020275DC b089ffeb
    cmp      r7, r0                   @ 020275E0 000057e1
    bne      loc_020275F8             @ 020275E4 0300001a
    mov      r0, r5                   @ 020275E8 0500a0e1
    mov      r1, r4                   @ 020275EC 0410a0e1
    mov      r2, #0                   @ 020275F0 0020a0e3
    bl       sub_02009C70             @ 020275F4 9d89ffeb
loc_020275F8:
    mov      r0, r7                   @ 020275F8 0700a0e1
    add      r1, r7, r6               @ 020275FC 061087e0
    bl       sub_02008EDC             @ 02027600 3586ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02027604 f880bde8

@ ======================================================================
@ sub_02027608  [arm]  addr=0x02027608 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009CA4, thunk_02009C68, sub_02026D30, sub_02026ABC, cache_mpu_02006138, sub_02009C70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027608:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02027608 f8432de9
    mov      r8, r0                   @ 0202760C 0080a0e1
    mov      r7, r1                   @ 02027610 0170a0e1
    mov      r6, r2                   @ 02027614 0260a0e1
    mov      r5, r3                   @ 02027618 0350a0e1
    bl       sub_02009CA4             @ 0202761C a089ffeb
    cmp      r0, #0                   @ 02027620 000050e3
    movne    r0, #1                   @ 02027624 0100a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02027628 f883bd18
    mov      r0, r8                   @ 0202762C 0800a0e1
    bl       thunk_02009C68           @ 02027630 8c89ffeb
    ldr      r1, [r8, #0x38]          @ 02027634 381098e5
    sub      r0, r0, #1               @ 02027638 010040e2
    add      r1, r1, r7               @ 0202763C 071081e0
    add      r1, r8, r1, lsl #2       @ 02027640 011188e0
    cmp      r7, r0                   @ 02027644 000057e1
    ldrlo    r0, [r1, #0x40]          @ 02027648 40009135
    ldr      r4, [r1, #0x3c]          @ 0202764C 3c4091e5
    ldrhs    r0, [r8, #8]             @ 02027650 08009825
    cmp      r5, #0                   @ 02027654 000055e3
    sub      sb, r0, r4               @ 02027658 049040e0
    moveq    r0, #0                   @ 0202765C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02027660 f883bd08
    ldr      r2, [pc, #0x60]          @ 02027664 60209fe5 | func pointer
    mov      r0, r5                   @ 02027668 0500a0e1
    mov      r3, r8                   @ 0202766C 0830a0e1
    add      r1, sb, #0x20            @ 02027670 201089e2
    str      r7, [sp]                 @ 02027674 00708de5
    bl       sub_02026D30             @ 02027678 acfdffeb
    movs     r5, r0                   @ 0202767C 0050b0e1
    moveq    r0, #0                   @ 02027680 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02027684 f883bd08
    mov      r0, r6                   @ 02027688 0600a0e1
    mov      r1, r5                   @ 0202768C 0510a0e1
    mov      r2, sb                   @ 02027690 0920a0e1
    mov      r3, r4                   @ 02027694 0430a0e1
    bl       sub_02026ABC             @ 02027698 07fdffeb
    cmp      sb, r0                   @ 0202769C 000059e1
    movne    r0, #0                   @ 020276A0 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020276A4 f883bd18
    mov      r0, r5                   @ 020276A8 0500a0e1
    mov      r1, sb                   @ 020276AC 0910a0e1
    bl       cache_mpu_02006138       @ 020276B0 a07affeb
    mov      r0, r8                   @ 020276B4 0800a0e1
    mov      r1, r7                   @ 020276B8 0710a0e1
    mov      r2, r5                   @ 020276BC 0520a0e1
    bl       sub_02009C70             @ 020276C0 6a89ffeb
    mov      r0, #1                   @ 020276C4 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020276C8 f883bde8
    .word    0x020275C0          @ 020276CC | func pointer -> sub_020275C0

@ ======================================================================
@ sub_020276D0  [arm]  addr=0x020276D0 size=0xC0  category=unknown
@   - Contains a loop
@   - Calls: sub_02009A9C, sub_02009ABC, sub_02027608
@   - Called from 1 known site(s)
@ ======================================================================
sub_020276D0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020276D0 f8472de9
    sub      sp, sp, #0x1c            @ 020276D4 1cd04de2
    mov      r8, r0                   @ 020276D8 0080a0e1
    add      r0, sp, #0               @ 020276DC 00008de2
    mov      r7, r1                   @ 020276E0 0170a0e1
    mov      r6, r2                   @ 020276E4 0260a0e1
    mov      r5, r3                   @ 020276E8 0350a0e1
    ldr      r4, [sp, #0x40]          @ 020276EC 40409de5
    bl       sub_02009A9C             @ 020276F0 e988ffeb
    ldr      r1, [sp]                 @ 020276F4 00109de5
    ldr      r0, [sp, #4]             @ 020276F8 04009de5
    str      r1, [sp, #8]             @ 020276FC 08108de5
    str      r0, [sp, #0xc]           @ 02027700 0c008de5
    cmp      r7, #0                   @ 02027704 000057e3
    add      r2, sp, #8               @ 02027708 08208de2
    addeq    sp, sp, #0x1c            @ 0202770C 1cd08d02
    moveq    r0, #0                   @ 02027710 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02027714 f887bd08
    add      r1, sp, #0x10            @ 02027718 10108de2
    mov      r0, r7                   @ 0202771C 0700a0e1
    bl       sub_02009ABC             @ 02027720 e588ffeb
    cmp      r0, #0                   @ 02027724 000050e3
    beq      loc_02027784             @ 02027728 1500000a
    add      sl, sp, #0x10            @ 0202772C 10a08de2
    add      sb, sp, #8               @ 02027730 08908de2
loc_02027734:
    ldrb     r0, [sp, #0x10]          @ 02027734 1000dde5
    cmp      r0, #1                   @ 02027738 010050e3
    ldrheq   r0, [sp, #0x14]          @ 0202773C b401dd01
    cmpeq    r6, r0                   @ 02027740 00005601
    bne      loc_0202776C             @ 02027744 0800001a
    ldrh     r1, [sp, #0x12]          @ 02027748 b211dde1
    mov      r0, r8                   @ 0202774C 0800a0e1
    mov      r2, r5                   @ 02027750 0520a0e1
    mov      r3, r4                   @ 02027754 0430a0e1
    bl       sub_02027608             @ 02027758 aaffffeb
    cmp      r0, #0                   @ 0202775C 000050e3
    addeq    sp, sp, #0x1c            @ 02027760 1cd08d02
    moveq    r0, #0                   @ 02027764 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02027768 f887bd08
loc_0202776C:
    mov      r0, r7                   @ 0202776C 0700a0e1
    mov      r1, sl                   @ 02027770 0a10a0e1
    mov      r2, sb                   @ 02027774 0920a0e1
    bl       sub_02009ABC             @ 02027778 cf88ffeb
    cmp      r0, #0                   @ 0202777C 000050e3
    bne      loc_02027734             @ 02027780 ebffff1a
loc_02027784:
    mov      r0, #1                   @ 02027784 0100a0e3
    add      sp, sp, #0x1c            @ 02027788 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0202778C f887bde8

@ ======================================================================
@ sub_02027790  [arm]  addr=0x02027790 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02026890
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027790:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02027790 f0412de9
    mov      r4, r0                   @ 02027794 0040a0e1
    bl       thunk_02026890           @ 02027798 3cfcffeb
    mov      r6, #0                   @ 0202779C 0060a0e3
    mov      r5, r6                   @ 020277A0 0650a0e1

@ ======================================================================
@ sub_020277A4  [arm]  addr=0x020277A4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026A30, sub_0202585C, sub_0202587C, sub_02027818
@   - Called from 1 known site(s)
@ ======================================================================
sub_020277A4:
    .arm
    mov      r0, r6                   @ 020277A4 0600a0e1
    bl       sub_02026A30             @ 020277A8 a0fcffeb
    movs     r7, r0                   @ 020277AC 0070b0e1
    beq      sub_02027818             @ 020277B0 1800000a
    ldrb     r1, [r7]                 @ 020277B4 0010d7e5
    mov      r0, r6                   @ 020277B8 0600a0e1
    bl       sub_0202585C             @ 020277BC 26f8ffeb
    ldrh     r1, [r7, #2]             @ 020277C0 b210d7e1
    mov      r0, r6                   @ 020277C4 0600a0e1
    bl       sub_0202587C             @ 020277C8 2bf8ffeb
    ldr      r0, [r7, #4]             @ 020277CC 040097e5
    cmp      r0, #0                   @ 020277D0 000050e3
    cmpne    r4, #0                   @ 020277D4 00005413
    beq      sub_02027818             @ 020277D8 0e00000a
    ldrb     r0, [r7]                 @ 020277DC 0000d7e5
    mov      r8, r5                   @ 020277E0 0580a0e1
    cmp      r0, #0                   @ 020277E4 000050e3
    ble      sub_02027818             @ 020277E8 0a0000da

@ ======================================================================
@ sub_020277EC  [arm]  addr=0x020277EC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025894, sub_020277EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020277EC:
    .arm
    ldr      r2, [r7, #4]             @ 020277EC 042097e5
    mov      r0, r6                   @ 020277F0 0600a0e1
    mov      r1, r4                   @ 020277F4 0410a0e1
    bl       sub_02025894             @ 020277F8 25f8ffeb
    cmp      r0, #0                   @ 020277FC 000050e3
    moveq    r0, #0                   @ 02027800 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02027804 f081bd08
    ldrb     r0, [r7]                 @ 02027808 0000d7e5
    add      r8, r8, #1               @ 0202780C 018088e2
    cmp      r8, r0                   @ 02027810 000058e1
    blt      sub_020277EC             @ 02027814 f4ffffba

@ ======================================================================
@ sub_02027818  [arm]  addr=0x02027818 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020277A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027818:
    .arm
    add      r6, r6, #1               @ 02027818 016086e2
    cmp      r6, #0x20                @ 0202781C 200056e3
    blt      sub_020277A4             @ 02027820 dfffffba
    mov      r0, #1                   @ 02027824 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02027828 f081bde8

@ ======================================================================
@ sub_0202782C  [arm]  addr=0x0202782C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020268A0, sub_020278F4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202782C:
    .arm
    push     {r3, r4, r5, lr}         @ 0202782C 38402de9
    sub      sp, sp, #8               @ 02027830 08d04de2
    mov      r4, r1                   @ 02027834 0140a0e1
    mov      r5, r0                   @ 02027838 0050a0e1
    mov      r0, r4                   @ 0202783C 0400a0e1
    bl       sub_020268A0             @ 02027840 16fcffeb
    cmp      r0, #0                   @ 02027844 000050e3
    addeq    sp, sp, #8               @ 02027848 08d08d02
    moveq    r0, #0                   @ 0202784C 0000a003
    popeq    {r3, r4, r5, pc}         @ 02027850 3880bd08
    stm      sp, {r0, r4}             @ 02027854 11008de8
    ldrb     r1, [r0, #9]             @ 02027858 0910d0e5
    ldrh     r2, [r0, #4]             @ 0202785C b420d0e1
    ldrb     r3, [r0, #8]             @ 02027860 0830d0e5
    mov      r0, r5                   @ 02027864 0500a0e1
    bl       sub_020278F4             @ 02027868 210000eb
    add      sp, sp, #8               @ 0202786C 08d08de2
    pop      {r3, r4, r5, pc}         @ 02027870 3880bde8

@ ======================================================================
@ sub_02027874  [arm]  addr=0x02027874 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026904, sub_02026B84, sub_02027DB0, sub_020279F0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02027874:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02027874 f8402de9
    sub      sp, sp, #0x10            @ 02027878 10d04de2
    mov      r6, r1                   @ 0202787C 0160a0e1
    mov      r7, r0                   @ 02027880 0070a0e1
    mov      r0, r6                   @ 02027884 0600a0e1
    mov      r5, r2                   @ 02027888 0250a0e1
    bl       sub_02026904             @ 0202788C 1cfcffeb
    cmp      r0, #0                   @ 02027890 000050e3
    addeq    sp, sp, #0x10            @ 02027894 10d08d02
    moveq    r0, #0                   @ 02027898 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0202789C f880bd08
    ldr      r0, [r0]                 @ 020278A0 000090e5
    bl       sub_02026B84             @ 020278A4 b6fcffeb
    movs     r4, r0                   @ 020278A8 0040b0e1
    addeq    sp, sp, #0x10            @ 020278AC 10d08d02
    moveq    r0, #0                   @ 020278B0 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020278B4 f880bd08
    mov      r1, r5                   @ 020278B8 0510a0e1
    bl       sub_02027DB0             @ 020278BC 3b0100eb
    cmp      r0, #0                   @ 020278C0 000050e3
    addeq    sp, sp, #0x10            @ 020278C4 10d08d02
    moveq    r0, #0                   @ 020278C8 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 020278CC f880bd08
    stm      sp, {r0, r4, r6}         @ 020278D0 51008de8
    str      r5, [sp, #0xc]           @ 020278D4 0c508de5
    ldrb     r1, [r0, #9]             @ 020278D8 0910d0e5
    ldrh     r2, [r0, #4]             @ 020278DC b420d0e1
    ldrb     r3, [r0, #8]             @ 020278E0 0830d0e5
    mov      r0, r7                   @ 020278E4 0700a0e1
    bl       sub_020279F0             @ 020278E8 400000eb
    add      sp, sp, #0x10            @ 020278EC 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020278F0 f880bde8

@ ======================================================================
@ sub_020278F4  [arm]  addr=0x020278F4 size=0xFC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025CAC, sub_02025E14, sub_02027008, thunk_02025D44, sub_02026F84, sub_02025D50, sub_020259C8, sub_020259DC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020278F4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020278F4 f8412de9
    sub      sp, sp, #0xc             @ 020278F8 0cd04de2
    mov      r8, r2                   @ 020278FC 0280a0e1
    mov      r2, r3                   @ 02027900 0320a0e1
    ldr      r5, [sp, #0x28]          @ 02027904 28509de5
    mov      r6, r0                   @ 02027908 0060a0e1
    mov      r7, r1                   @ 0202790C 0170a0e1
    bl       sub_02025CAC             @ 02027910 e5f8ffeb
    movs     r4, r0                   @ 02027914 0040b0e1
    addeq    sp, sp, #0xc             @ 02027918 0cd08d02
    moveq    r0, #0                   @ 0202791C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02027920 f881bd08
    mov      r0, r7                   @ 02027924 0700a0e1
    mov      r1, r4                   @ 02027928 0410a0e1
    bl       sub_02025E14             @ 0202792C 38f9ffeb
    mov      r7, r0                   @ 02027930 0070a0e1
    add      ip, sp, #4               @ 02027934 04c08de2
    mov      r0, r8                   @ 02027938 0800a0e1
    mov      r2, r7                   @ 0202793C 0720a0e1
    mov      r1, #6                   @ 02027940 0610a0e3
    mov      r3, #0                   @ 02027944 0030a0e3
    str      ip, [sp]                 @ 02027948 00c08de5
    bl       sub_02027008             @ 0202794C adfdffeb
    cmp      r0, #0                   @ 02027950 000050e3
    beq      loc_0202796C             @ 02027954 0400000a
    mov      r0, r4                   @ 02027958 0400a0e1
    bl       thunk_02025D44           @ 0202795C f8f8ffeb
    add      sp, sp, #0xc             @ 02027960 0cd08de2
    mov      r0, #0                   @ 02027964 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02027968 f881bde8
loc_0202796C:
    ldr      r0, [sp, #0x2c]          @ 0202796C 2c009de5
    add      ip, sp, #8               @ 02027970 08c08de2
    mov      r2, r7                   @ 02027974 0720a0e1
    mov      r1, #1                   @ 02027978 0110a0e3
    mov      r3, #0                   @ 0202797C 0030a0e3
    str      ip, [sp]                 @ 02027980 00c08de5
    bl       sub_02026F84             @ 02027984 7efdffeb
    cmp      r0, #0                   @ 02027988 000050e3
    beq      loc_020279A4             @ 0202798C 0400000a
    mov      r0, r4                   @ 02027990 0400a0e1
    bl       thunk_02025D44           @ 02027994 eaf8ffeb
    add      sp, sp, #0xc             @ 02027998 0cd08de2
    mov      r0, #0                   @ 0202799C 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020279A0 f881bde8
loc_020279A4:
    ldr      r2, [sp, #8]             @ 020279A4 08209de5
    ldr      r3, [sp, #4]             @ 020279A8 04309de5
    ldr      r1, [r2, #0x18]          @ 020279AC 181092e5
    mov      r0, r4                   @ 020279B0 0400a0e1
    add      r1, r2, r1               @ 020279B4 011082e0
    mov      r2, #0                   @ 020279B8 0020a0e3
    bl       sub_02025D50             @ 020279BC e3f8ffeb
    ldrb     r1, [r5, #6]             @ 020279C0 0610d5e5
    mov      r0, r6                   @ 020279C4 0600a0e1
    bl       sub_020259C8             @ 020279C8 fef7ffeb
    ldrb     r1, [r5, #7]             @ 020279CC 0710d5e5
    mov      r0, r6                   @ 020279D0 0600a0e1
    bl       sub_020259DC             @ 020279D4 00f8ffeb
    ldr      r1, [sp, #0x2c]          @ 020279D8 2c109de5
    mov      r0, r6                   @ 020279DC 0600a0e1
    bl       sub_02025A1C             @ 020279E0 0df8ffeb
    mov      r0, #1                   @ 020279E4 0100a0e3
    add      sp, sp, #0xc             @ 020279E8 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020279EC f881bde8

@ ======================================================================
@ sub_020279F0  [arm]  addr=0x020279F0 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025CAC, sub_02025E14, sub_02027008, thunk_02025D44, sub_02025D50, sub_020259C8, sub_020259DC, sub_02025A40
@   - Called from 1 known site(s)
@ ======================================================================
sub_020279F0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020279F0 f0412de9
    sub      sp, sp, #8               @ 020279F4 08d04de2
    mov      r7, r2                   @ 020279F8 0270a0e1
    mov      r2, r3                   @ 020279FC 0320a0e1
    ldr      r6, [sp, #0x20]          @ 02027A00 20609de5
    mov      r4, r0                   @ 02027A04 0040a0e1
    mov      r8, r1                   @ 02027A08 0180a0e1
    bl       sub_02025CAC             @ 02027A0C a6f8ffeb
    movs     r5, r0                   @ 02027A10 0050b0e1
    addeq    sp, sp, #8               @ 02027A14 08d08d02
    moveq    r0, #0                   @ 02027A18 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02027A1C f081bd08
    mov      r0, r8                   @ 02027A20 0800a0e1
    mov      r1, r5                   @ 02027A24 0510a0e1
    bl       sub_02025E14             @ 02027A28 f9f8ffeb
    add      ip, sp, #4               @ 02027A2C 04c08de2
    mov      r2, r0                   @ 02027A30 0020a0e1
    mov      r0, r7                   @ 02027A34 0700a0e1
    mov      r1, #6                   @ 02027A38 0610a0e3
    mov      r3, #0                   @ 02027A3C 0030a0e3
    str      ip, [sp]                 @ 02027A40 00c08de5
    bl       sub_02027008             @ 02027A44 6ffdffeb
    cmp      r0, #0                   @ 02027A48 000050e3
    beq      loc_02027A64             @ 02027A4C 0400000a
    mov      r0, r5                   @ 02027A50 0500a0e1
    bl       thunk_02025D44           @ 02027A54 baf8ffeb
    add      sp, sp, #8               @ 02027A58 08d08de2
    mov      r0, #0                   @ 02027A5C 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02027A60 f081bde8
loc_02027A64:
    ldr      ip, [sp, #0x24]          @ 02027A64 24c09de5
    ldr      r2, [r6]                 @ 02027A68 002096e5
    ldr      r1, [ip, #0x18]          @ 02027A6C 18109ce5
    ldr      r3, [sp, #4]             @ 02027A70 04309de5
    mov      r0, r5                   @ 02027A74 0500a0e1
    add      r1, ip, r1               @ 02027A78 01108ce0
    bl       sub_02025D50             @ 02027A7C b3f8ffeb
    ldrb     r1, [r6, #6]             @ 02027A80 0610d6e5
    mov      r0, r4                   @ 02027A84 0400a0e1
    bl       sub_020259C8             @ 02027A88 cef7ffeb
    ldrb     r1, [r6, #7]             @ 02027A8C 0710d6e5
    mov      r0, r4                   @ 02027A90 0400a0e1
    bl       sub_020259DC             @ 02027A94 d0f7ffeb
    ldr      r1, [sp, #0x28]          @ 02027A98 28109de5
    ldr      r2, [sp, #0x2c]          @ 02027A9C 2c209de5
    mov      r0, r4                   @ 02027AA0 0400a0e1
    bl       sub_02025A40             @ 02027AA4 e5f7ffeb
    mov      r0, #1                   @ 02027AA8 0100a0e3
    add      sp, sp, #8               @ 02027AAC 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02027AB0 f081bde8

@ ======================================================================
@ sub_02027AB4  [arm]  addr=0x02027AB4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027AB4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02027AB4 f8402de9
    ldr      r7, [pc, #0xfc]          @ 02027AB8 fc709fe5
    ldr      r4, [pc, #0xfc]          @ 02027ABC fc409fe5 | ptr 0x0211B754
    mov      r5, #0                   @ 02027AC0 0050a0e3

@ ======================================================================
@ sub_02027AC4  [arm]  addr=0x02027AC4 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027BF0, sub_02026150, sub_02027E64, sub_02027E30, sub_020261C0, thunk_02027E7C, sub_02027AC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027AC4:
    .arm
    ldr      r1, [r7, #0x118]         @ 02027AC4 181197e5
    lsl      r0, r1, #0x1f            @ 02027AC8 810fa0e1
    asrs     r0, r0, #0x1f            @ 02027ACC c00fb0e1
    beq      loc_02027BA8             @ 02027AD0 3400000a
    ldr      r0, [r7, #0x11c]         @ 02027AD4 1c0197e5
    cmp      r0, #0                   @ 02027AD8 000050e3
    bne      loc_02027AEC             @ 02027ADC 0200001a
    mov      r0, r7                   @ 02027AE0 0700a0e1
    bl       sub_02027BF0             @ 02027AE4 410000eb
    b        loc_02027BA8             @ 02027AE8 2e0000ea
loc_02027AEC:
    lsl      r0, r1, #0x1d            @ 02027AEC 810ea0e1
    asrs     r0, r0, #0x1f            @ 02027AF0 c00fb0e1
    ldrne    r0, [r7, #0x120]         @ 02027AF4 20019715
    cmpne    r0, #0                   @ 02027AF8 00005013
    beq      loc_02027B18             @ 02027AFC 0500000a
    mov      r0, r7                   @ 02027B00 0700a0e1
    bl       sub_02026150             @ 02027B04 91f9ffeb
    ldr      r0, [r7, #0x118]         @ 02027B08 180197e5
    orr      r0, r0, #2               @ 02027B0C 020080e3
    bic      r0, r0, #4               @ 02027B10 0400c0e3
    str      r0, [r7, #0x118]         @ 02027B14 180187e5
loc_02027B18:
    ldr      r0, [r7, #0x118]         @ 02027B18 180197e5
    lsl      r0, r0, #0x1e            @ 02027B1C 000fa0e1
    asrs     r0, r0, #0x1f            @ 02027B20 c00fb0e1
    beq      loc_02027BA8             @ 02027B24 1f00000a
    add      r0, r7, #0xf0            @ 02027B28 f00087e2
    bl       sub_02027E64             @ 02027B2C cc0000eb
    ldr      r1, [r7, #0x15c]         @ 02027B30 5c1197e5
    add      r0, r7, #0xf0            @ 02027B34 f00087e2
    lsl      r1, r1, #1               @ 02027B38 8110a0e1
    ldrsh    r6, [r4, r1]             @ 02027B3C f16094e1
    bl       sub_02027E30             @ 02027B40 ba0000eb
    asr      r0, r0, #8               @ 02027B44 4004a0e1
    ldr      r1, [r7, #0x160]         @ 02027B48 601197e5
    lsl      r0, r0, #1               @ 02027B4C 8000a0e1
    lsl      r2, r1, #1               @ 02027B50 8120a0e1
    ldrsh    r1, [r4, r0]             @ 02027B54 f01094e1
    ldrsh    r2, [r4, r2]             @ 02027B58 f22094e1
    ldr      r0, [r7, #0x164]         @ 02027B5C 640197e5
    add      r1, r1, r6               @ 02027B60 061081e0
    add      r6, r2, r1               @ 02027B64 016082e0
    cmp      r6, r0                   @ 02027B68 000056e1
    beq      loc_02027B80             @ 02027B6C 0300000a
    mov      r0, r7                   @ 02027B70 0700a0e1
    mov      r1, r6                   @ 02027B74 0610a0e1
    bl       sub_020261C0             @ 02027B78 90f9ffeb
    str      r6, [r7, #0x164]         @ 02027B7C 646187e5
loc_02027B80:
    ldr      r0, [r7, #0x118]         @ 02027B80 180197e5
    lsl      r0, r0, #0x1c            @ 02027B84 000ea0e1
    asrs     r0, r0, #0x1f            @ 02027B88 c00fb0e1
    beq      loc_02027BA8             @ 02027B8C 0500000a
    add      r0, r7, #0xf0            @ 02027B90 f00087e2
    bl       thunk_02027E7C           @ 02027B94 b80000eb
    cmp      r0, #0                   @ 02027B98 000050e3
    beq      loc_02027BA8             @ 02027B9C 0100000a
    mov      r0, r7                   @ 02027BA0 0700a0e1
    bl       sub_02027BF0             @ 02027BA4 110000eb
loc_02027BA8:
    add      r5, r5, #1               @ 02027BA8 015085e2
    cmp      r5, #4                   @ 02027BAC 040055e3
    add      r7, r7, #0x17c           @ 02027BB0 5f7f87e2
    blt      sub_02027AC4             @ 02027BB4 c2ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 02027BB8 f880bde8
    .word    0x02160AF0          @ 02027BBC
    .word    0x0211B754          @ 02027BC0

@ ======================================================================
@ sub_02027BC4  [arm]  addr=0x02027BC4 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027BC4:
    .arm
    ldr      r2, [r0, #0x154]         @ 02027BC4 542190e5
    cmp      r2, #0                   @ 02027BC8 000052e3
    movne    r1, #0                   @ 02027BCC 0010a013
    strne    r1, [r2]                 @ 02027BD0 00108215
    strne    r1, [r0, #0x154]         @ 02027BD4 54118015
    ldr      r1, [r0, #0x118]         @ 02027BD8 181190e5
    bic      r2, r1, #1               @ 02027BDC 0120c1e3
    bic      r1, r2, #4               @ 02027BE0 0410c2e3
    bic      r1, r1, #2               @ 02027BE4 0210c1e3
    str      r1, [r0, #0x118]         @ 02027BE8 181180e5
    bx       lr                       @ 02027BEC 1eff2fe1

@ ======================================================================
@ sub_02027BF0  [arm]  addr=0x02027BF0 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, sub_020261A4, sub_02027C88, thunk_02005EDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027BF0:
    .arm
    push     {r4, lr}                 @ 02027BF0 10402de9
    mov      r4, r0                   @ 02027BF4 0040a0e1
    ldr      r0, [pc, #0x80]          @ 02027BF8 80009fe5
    bl       sub_02005E8C             @ 02027BFC a278ffeb
    ldr      r0, [pc, #0x7c]          @ 02027C00 7c009fe5
    ldr      r0, [r0, #4]             @ 02027C04 040090e5
    cmp      r0, #0                   @ 02027C08 000050e3
    beq      loc_02027C1C             @ 02027C0C 0200000a
    add      r0, r0, #0xc8            @ 02027C10 c80080e2
    add      r0, r0, #0x1000          @ 02027C14 010a80e2
    bl       sub_02005E8C             @ 02027C18 9b78ffeb
loc_02027C1C:
    ldr      r0, [r4, #0x118]         @ 02027C1C 180194e5
    lsl      r0, r0, #0x1e            @ 02027C20 000fa0e1
    asrs     r0, r0, #0x1f            @ 02027C24 c00fb0e1
    beq      loc_02027C34             @ 02027C28 0100000a
    mov      r0, r4                   @ 02027C2C 0400a0e1
    bl       sub_020261A4             @ 02027C30 5bf9ffeb
loc_02027C34:
    ldr      r0, [r4, #0x118]         @ 02027C34 180194e5
    lsl      r0, r0, #0x1f            @ 02027C38 800fa0e1
    asrs     r0, r0, #0x1f            @ 02027C3C c00fb0e1
    beq      loc_02027C50             @ 02027C40 0200000a
    ldr      r1, [r4, #0x178]         @ 02027C44 781194e5
    mov      r0, r4                   @ 02027C48 0400a0e1
    blx      r1                       @ 02027C4C 31ff2fe1
loc_02027C50:
    mov      r0, r4                   @ 02027C50 0400a0e1
    bl       sub_02027C88             @ 02027C54 0b0000eb
    ldr      r0, [pc, #0x20]          @ 02027C58 20009fe5
    bl       thunk_02005EDC           @ 02027C5C 9e78ffeb
    ldr      r0, [pc, #0x1c]          @ 02027C60 1c009fe5
    ldr      r0, [r0, #4]             @ 02027C64 040090e5
    cmp      r0, #0                   @ 02027C68 000050e3
    popeq    {r4, pc}                 @ 02027C6C 1080bd08
    add      r0, r0, #0xc8            @ 02027C70 c80080e2
    add      r0, r0, #0x1000          @ 02027C74 010a80e2
    bl       thunk_02005EDC           @ 02027C78 9778ffeb
    pop      {r4, pc}                 @ 02027C7C 1080bde8
    .word    0x021621A8          @ 02027C80
    .word    0x02160AC0          @ 02027C84

@ ======================================================================
@ sub_02027C88  [arm]  addr=0x02027C88 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027CF0, sub_02027D14, sub_02027BC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027C88:
    .arm
    push     {r4, lr}                 @ 02027C88 10402de9
    mov      r4, r0                   @ 02027C8C 0040a0e1
    ldr      r1, [r4, #0x118]         @ 02027C90 181194e5
    lsl      r1, r1, #0x1f            @ 02027C94 811fa0e1
    asrs     r1, r1, #0x1f            @ 02027C98 c11fb0e1
    popeq    {r4, pc}                 @ 02027C9C 1080bd08
    bl       sub_02027CF0             @ 02027CA0 120000eb
    ldr      r1, [r4, #0x170]         @ 02027CA4 701194e5
    mov      r0, r4                   @ 02027CA8 0400a0e1
    blx      r1                       @ 02027CAC 31ff2fe1
    ldr      r0, [pc, #0x30]          @ 02027CB0 30009fe5
    mov      r1, r4                   @ 02027CB4 0410a0e1
    bl       sub_02027D14             @ 02027CB8 150000eb
    ldr      r0, [pc, #0x28]          @ 02027CBC 28009fe5
    ldr      r0, [r0, #4]             @ 02027CC0 040090e5
    cmp      r0, #0                   @ 02027CC4 000050e3
    beq      loc_02027CDC             @ 02027CC8 0300000a
    add      r0, r0, #0xe0            @ 02027CCC e00080e2
    mov      r1, r4                   @ 02027CD0 0410a0e1
    add      r0, r0, #0x1000          @ 02027CD4 010a80e2
    bl       sub_02027D14             @ 02027CD8 0d0000eb
loc_02027CDC:
    mov      r0, r4                   @ 02027CDC 0400a0e1
    bl       sub_02027BC4             @ 02027CE0 b7ffffeb
    pop      {r4, pc}                 @ 02027CE4 1080bde8
    .word    0x021621C0          @ 02027CE8
    .word    0x02160AC0          @ 02027CEC

@ ======================================================================
@ sub_02027CF0  [arm]  addr=0x02027CF0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026128
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027CF0:
    .arm
    push     {r3, lr}                 @ 02027CF0 08402de9
    ldr      r1, [r0, #0x128]         @ 02027CF4 281190e5
    cmp      r1, #0                   @ 02027CF8 000051e3
    popeq    {r3, pc}                 @ 02027CFC 0880bd08
    subs     r1, r1, #1               @ 02027D00 011051e2
    str      r1, [r0, #0x128]         @ 02027D04 281180e5
    popne    {r3, pc}                 @ 02027D08 0880bd18
    bl       sub_02026128             @ 02027D0C 05f9ffeb
    pop      {r3, pc}                 @ 02027D10 0880bde8

@ ======================================================================
@ sub_02027D14  [arm]  addr=0x02027D14 size=0x70  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02028040, sub_02027FE0, sub_02027D84, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027D14:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02027D14 f0412de9
    mov      r8, r0                   @ 02027D18 0080a0e1
    mov      r7, r1                   @ 02027D1C 0170a0e1
    bl       os_disable_irq           @ 02027D20 737dffeb
    mov      r4, r0                   @ 02027D24 0040a0e1
    mov      r0, r8                   @ 02027D28 0800a0e1
    mov      r1, #0                   @ 02027D2C 0010a0e3
    bl       sub_02028040             @ 02027D30 c20000eb
    movs     r5, r0                   @ 02027D34 0050b0e1
    beq      loc_02027D78             @ 02027D38 0e00000a
loc_02027D3C:
    mov      r0, r8                   @ 02027D3C 0800a0e1
    mov      r1, r5                   @ 02027D40 0510a0e1
    bl       sub_02028040             @ 02027D44 bd0000eb
    ldr      r1, [r5, #8]             @ 02027D48 081095e5
    mov      r6, r0                   @ 02027D4C 0060a0e1
    cmp      r1, r7                   @ 02027D50 070051e1
    bne      loc_02027D6C             @ 02027D54 0400001a
    mov      r0, r8                   @ 02027D58 0800a0e1
    mov      r1, r5                   @ 02027D5C 0510a0e1
    bl       sub_02027FE0             @ 02027D60 9e0000eb
    mov      r0, r5                   @ 02027D64 0500a0e1
    bl       sub_02027D84             @ 02027D68 050000eb
loc_02027D6C:
    mov      r5, r6                   @ 02027D6C 0650a0e1
    cmp      r6, #0                   @ 02027D70 000056e3
    bne      loc_02027D3C             @ 02027D74 f0ffff1a
loc_02027D78:
    mov      r0, r4                   @ 02027D78 0400a0e1
    bl       os_restore_irq           @ 02027D7C 617dffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02027D80 f081bde8

@ ======================================================================
@ sub_02027D84  [arm]  addr=0x02027D84 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02027ED8, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027D84:
    .arm
    push     {r3, r4, r5, lr}         @ 02027D84 38402de9
    mov      r5, r0                   @ 02027D88 0050a0e1
    bl       os_disable_irq           @ 02027D8C 587dffeb
    mov      r4, r0                   @ 02027D90 0040a0e1
    ldr      r0, [pc, #0x10]          @ 02027D94 10009fe5
    mov      r1, r5                   @ 02027D98 0510a0e1
    bl       sub_02027ED8             @ 02027D9C 4d0000eb
    mov      r0, r4                   @ 02027DA0 0400a0e1
    bl       os_restore_irq           @ 02027DA4 577dffeb
    pop      {r3, r4, r5, pc}         @ 02027DA8 3880bde8
    .word    0x02160ACC          @ 02027DAC

@ ======================================================================
@ sub_02027DB0  [arm]  addr=0x02027DB0 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027DB0:
    .arm
    cmp      r1, #0                   @ 02027DB0 000051e3
    movlt    r0, #0                   @ 02027DB4 0000a0b3
    bxlt     lr                       @ 02027DB8 1eff2fb1
    ldr      r2, [r0, #0x1c]          @ 02027DBC 1c2090e5
    cmp      r1, r2                   @ 02027DC0 020051e1
    movhs    r0, #0                   @ 02027DC4 0000a023
    bxhs     lr                       @ 02027DC8 1eff2f21
    mov      r2, #0xc                 @ 02027DCC 0c20a0e3
    mul      r3, r1, r2               @ 02027DD0 910203e0
    add      ip, r0, #0x20            @ 02027DD4 20c080e2
    ldr      r1, [ip, r3]             @ 02027DD8 03109ce7
    sub      r0, r2, #0xd             @ 02027DDC 0d0042e2
    cmp      r1, r0                   @ 02027DE0 000051e1
    add      r0, ip, r3               @ 02027DE4 03008ce0
    moveq    r0, #0                   @ 02027DE8 0000a003
    bx       lr                       @ 02027DEC 1eff2fe1

@ ======================================================================
@ sub_02027DF0  [arm]  addr=0x02027DF0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027DF0:
    .arm
    mov      r1, #0                   @ 02027DF0 0010a0e3
    str      r1, [r0, #4]             @ 02027DF4 041080e5
    str      r1, [r0]                 @ 02027DF8 001080e5
    str      r1, [r0, #0xc]           @ 02027DFC 0c1080e5
    str      r1, [r0, #8]             @ 02027E00 081080e5
    bx       lr                       @ 02027E04 1eff2fe1

@ ======================================================================
@ sub_02027E08  [arm]  addr=0x02027E08 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E30
@   - Called from 2 known site(s)
@ ======================================================================
sub_02027E08:
    .arm
    push     {r4, r5, r6, lr}         @ 02027E08 70402de9
    mov      r6, r0                   @ 02027E0C 0060a0e1
    mov      r5, r1                   @ 02027E10 0150a0e1
    mov      r4, r2                   @ 02027E14 0240a0e1
    bl       sub_02027E30             @ 02027E18 040000eb
    stm      r6, {r0, r5}             @ 02027E1C 210086e8
    str      r4, [r6, #0xc]           @ 02027E20 0c4086e5
    mov      r0, #0                   @ 02027E24 0000a0e3
    str      r0, [r6, #8]             @ 02027E28 080086e5
    pop      {r4, r5, r6, pc}         @ 02027E2C 7080bde8

@ ======================================================================
@ sub_02027E30  [arm]  addr=0x02027E30 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02023F68
@   - Called from 4 known site(s)
@ ======================================================================
sub_02027E30:
    .arm
    push     {r4, lr}                 @ 02027E30 10402de9
    ldr      r1, [r0, #0xc]           @ 02027E34 0c1090e5
    ldr      r2, [r0, #8]             @ 02027E38 082090e5
    cmp      r2, r1                   @ 02027E3C 010052e1
    ldrge    r0, [r0, #4]             @ 02027E40 040090a5
    popge    {r4, pc}                 @ 02027E44 1080bda8
    ldr      r4, [r0]                 @ 02027E48 004090e5
    ldr      r0, [r0, #4]             @ 02027E4C 040090e5
    sub      r0, r0, r4               @ 02027E50 040040e0
    mul      r0, r2, r0               @ 02027E54 920000e0
    bl       sub_02023F68             @ 02027E58 42f0ffeb
    add      r0, r4, r0               @ 02027E5C 000084e0
    pop      {r4, pc}                 @ 02027E60 1080bde8

@ ======================================================================
@ sub_02027E64  [arm]  addr=0x02027E64 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02027E64:
    .arm
    ldr      r2, [r0, #8]             @ 02027E64 082090e5
    ldr      r1, [r0, #0xc]           @ 02027E68 0c1090e5
    cmp      r2, r1                   @ 02027E6C 010052e1
    addlt    r1, r2, #1               @ 02027E70 011082b2
    strlt    r1, [r0, #8]             @ 02027E74 081080b5
    .thumb
    vrhadd.u16 d14, d14, d31            @ 02027E78 1eff2fe1

@ ======================================================================
@ thunk_02027E7C  [thumb]  addr=0x02027E7C size=0x18  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_02027E7C:
    .thumb
    asrs     r0, r1, #0x20            @ 02027E7C 0810
    b        loc_020279A2             @ 02027E7E 90e5
    .word    0xE590000C          @ 02027E80
    .word    0xE1510000          @ 02027E84
    .word    0xA3A00001          @ 02027E88
    .word    0xB3A00000          @ 02027E8C
    .word    0xE12FFF1E          @ 02027E90

@ ======================================================================
@ sub_02027E94  [arm]  addr=0x02027E94 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02027E94:
    .arm
    mov      r2, #0                   @ 02027E94 0020a0e3
    str      r2, [r0]                 @ 02027E98 002080e5
    str      r2, [r0, #4]             @ 02027E9C 042080e5
    strh     r2, [r0, #8]             @ 02027EA0 b820c0e1
    strh     r1, [r0, #0xa]           @ 02027EA4 ba10c0e1
    bx       lr                       @ 02027EA8 1eff2fe1

@ ======================================================================
@ sub_02027EAC  [arm]  addr=0x02027EAC size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02027EAC:
    .arm
    ldrh     r3, [r0, #0xa]           @ 02027EAC ba30d0e1
    mov      r2, #0                   @ 02027EB0 0020a0e3
    add      ip, r1, r3               @ 02027EB4 03c081e0
    str      r2, [ip, #4]             @ 02027EB8 04208ce5
    str      r2, [r1, r3]             @ 02027EBC 032081e7
    str      r1, [r0]                 @ 02027EC0 001080e5
    str      r1, [r0, #4]             @ 02027EC4 041080e5
    ldrh     r1, [r0, #8]             @ 02027EC8 b810d0e1
    add      r1, r1, #1               @ 02027ECC 011081e2
    strh     r1, [r0, #8]             @ 02027ED0 b810c0e1
    bx       lr                       @ 02027ED4 1eff2fe1

@ ======================================================================
@ sub_02027ED8  [arm]  addr=0x02027ED8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027EAC
@   - Called from 11 known site(s)
@ ======================================================================
sub_02027ED8:
    .arm
    push     {r3, lr}                 @ 02027ED8 08402de9
    ldr      r2, [r0]                 @ 02027EDC 002090e5
    cmp      r2, #0                   @ 02027EE0 000052e3
    bne      loc_02027EF0             @ 02027EE4 0100001a
    bl       sub_02027EAC             @ 02027EE8 efffffeb
    pop      {r3, pc}                 @ 02027EEC 0880bde8
loc_02027EF0:
    ldrh     ip, [r0, #0xa]           @ 02027EF0 bac0d0e1
    ldr      r3, [r0, #4]             @ 02027EF4 043090e5
    mov      r2, #0                   @ 02027EF8 0020a0e3
    str      r3, [r1, ip]             @ 02027EFC 0c3081e7
    add      r3, r1, ip               @ 02027F00 0c3081e0
    str      r2, [r3, #4]             @ 02027F04 042083e5
    ldrh     r2, [r0, #0xa]           @ 02027F08 ba20d0e1
    ldr      r3, [r0, #4]             @ 02027F0C 043090e5
    add      r2, r3, r2               @ 02027F10 022083e0
    str      r1, [r2, #4]             @ 02027F14 041082e5
    str      r1, [r0, #4]             @ 02027F18 041080e5
    ldrh     r1, [r0, #8]             @ 02027F1C b810d0e1
    add      r1, r1, #1               @ 02027F20 011081e2
    strh     r1, [r0, #8]             @ 02027F24 b810c0e1
    pop      {r3, pc}                 @ 02027F28 0880bde8

@ ======================================================================
@ sub_02027F2C  [arm]  addr=0x02027F2C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027EAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02027F2C:
    .arm
    push     {r3, lr}                 @ 02027F2C 08402de9
    ldr      r2, [r0]                 @ 02027F30 002090e5
    cmp      r2, #0                   @ 02027F34 000052e3
    bne      loc_02027F44             @ 02027F38 0100001a
    bl       sub_02027EAC             @ 02027F3C daffffeb
    pop      {r3, pc}                 @ 02027F40 0880bde8
loc_02027F44:
    ldrh     r3, [r0, #0xa]           @ 02027F44 ba30d0e1
    mov      r2, #0                   @ 02027F48 0020a0e3
    str      r2, [r1, r3]             @ 02027F4C 032081e7
    ldr      r2, [r0]                 @ 02027F50 002090e5
    add      r3, r1, r3               @ 02027F54 033081e0
    str      r2, [r3, #4]             @ 02027F58 042083e5
    ldrh     r2, [r0, #0xa]           @ 02027F5C ba20d0e1
    ldr      r3, [r0]                 @ 02027F60 003090e5
    str      r1, [r3, r2]             @ 02027F64 021083e7
    str      r1, [r0]                 @ 02027F68 001080e5
    ldrh     r1, [r0, #8]             @ 02027F6C b810d0e1
    add      r1, r1, #1               @ 02027F70 011081e2
    strh     r1, [r0, #8]             @ 02027F74 b810c0e1
    pop      {r3, pc}                 @ 02027F78 0880bde8

@ ======================================================================
@ sub_02027F7C  [arm]  addr=0x02027F7C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027ED8, sub_02027F2C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02027F7C:
    .arm
    push     {r3, lr}                 @ 02027F7C 08402de9
    cmp      r1, #0                   @ 02027F80 000051e3
    bne      loc_02027F94             @ 02027F84 0200001a
    mov      r1, r2                   @ 02027F88 0210a0e1
    bl       sub_02027ED8             @ 02027F8C d1ffffeb
    pop      {r3, pc}                 @ 02027F90 0880bde8
loc_02027F94:
    ldr      r3, [r0]                 @ 02027F94 003090e5
    cmp      r1, r3                   @ 02027F98 030051e1
    bne      loc_02027FAC             @ 02027F9C 0200001a
    mov      r1, r2                   @ 02027FA0 0210a0e1
    bl       sub_02027F2C             @ 02027FA4 e0ffffeb
    pop      {r3, pc}                 @ 02027FA8 0880bde8
loc_02027FAC:
    ldrh     lr, [r0, #0xa]           @ 02027FAC bae0d0e1
    ldr      r3, [r1, lr]             @ 02027FB0 0e3091e7
    add      ip, r2, lr               @ 02027FB4 0ec082e0
    str      r3, [r2, lr]             @ 02027FB8 0e3082e7
    str      r1, [ip, #4]             @ 02027FBC 04108ce5
    add      r3, r3, lr               @ 02027FC0 0e3083e0
    str      r2, [r3, #4]             @ 02027FC4 042083e5
    ldrh     r3, [r0, #0xa]           @ 02027FC8 ba30d0e1
    str      r2, [r1, r3]             @ 02027FCC 032081e7
    ldrh     r1, [r0, #8]             @ 02027FD0 b810d0e1
    add      r1, r1, #1               @ 02027FD4 011081e2
    strh     r1, [r0, #8]             @ 02027FD8 b810c0e1
    pop      {r3, pc}                 @ 02027FDC 0880bde8

@ ======================================================================
@ sub_02027FE0  [arm]  addr=0x02027FE0 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 13 known site(s)
@ ======================================================================
sub_02027FE0:
    .arm
    push     {r3, lr}                 @ 02027FE0 08402de9
    ldrh     ip, [r0, #0xa]           @ 02027FE4 bac0d0e1
    ldr      r3, [r1, ip]             @ 02027FE8 0c3091e7
    add      lr, r1, ip               @ 02027FEC 0ce081e0
    cmp      r3, #0                   @ 02027FF0 000053e3
    ldreq    r1, [lr, #4]             @ 02027FF4 04109e05
    streq    r1, [r0]                 @ 02027FF8 00108005
    ldrne    r2, [lr, #4]             @ 02027FFC 04209e15
    addne    r1, r3, ip               @ 02028000 0c108310
    strne    r2, [r1, #4]             @ 02028004 04208115
    ldr      r3, [lr, #4]             @ 02028008 04309ee5
    cmp      r3, #0                   @ 0202800C 000053e3
    ldreq    r1, [lr]                 @ 02028010 00109e05
    streq    r1, [r0, #4]             @ 02028014 04108005
    ldrhne   r1, [r0, #0xa]           @ 02028018 ba10d011
    ldrne    r2, [lr]                 @ 0202801C 00209e15
    strne    r2, [r3, r1]             @ 02028020 01208317
    mov      r1, #0                   @ 02028024 0010a0e3
    str      r1, [lr]                 @ 02028028 00108ee5
    str      r1, [lr, #4]             @ 0202802C 04108ee5
    ldrh     r1, [r0, #8]             @ 02028030 b810d0e1
    sub      r1, r1, #1               @ 02028034 011041e2
    strh     r1, [r0, #8]             @ 02028038 b810c0e1
    pop      {r3, pc}                 @ 0202803C 0880bde8

@ ======================================================================
@ sub_02028040  [arm]  addr=0x02028040 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 17 known site(s)
@ ======================================================================
sub_02028040:
    .arm
    cmp      r1, #0                   @ 02028040 000051e3
    ldreq    r0, [r0]                 @ 02028044 00009005
    ldrhne   r0, [r0, #0xa]           @ 02028048 ba00d011
    addne    r0, r1, r0               @ 0202804C 00008110
    ldrne    r0, [r0, #4]             @ 02028050 04009015
    bx       lr                       @ 02028054 1eff2fe1

@ ======================================================================
@ sub_02028058  [arm]  addr=0x02028058 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02028058:
    .arm
    cmp      r1, #0                   @ 02028058 000051e3
    ldreq    r0, [r0, #4]             @ 0202805C 04009005
    ldrhne   r0, [r0, #0xa]           @ 02028060 ba00d011
    ldrne    r0, [r1, r0]             @ 02028064 00009117
    bx       lr                       @ 02028068 1eff2fe1

@ ======================================================================
@ sub_0202806C  [arm]  addr=0x0202806C size=0x68  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_0202806C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202806C:
    .arm
    push     {r4, r5, r6, lr}         @ 0202806C 70402de9
    mov      r5, r1                   @ 02028070 0150a0e1
    mov      r1, #0                   @ 02028074 0010a0e3
    mov      r6, r0                   @ 02028078 0060a0e1
    bl       sub_02028040             @ 0202807C efffffeb
    movs     r4, r0                   @ 02028080 0040b0e1
    beq      loc_020280CC             @ 02028084 1000000a
loc_02028088:
    ldr      r0, [r4, #0x18]          @ 02028088 180094e5
    cmp      r0, r5                   @ 0202808C 050050e1
    bhi      loc_020280B8             @ 02028090 0800008a
    ldr      r0, [r4, #0x1c]          @ 02028094 1c0094e5
    cmp      r5, r0                   @ 02028098 000055e1
    bhs      loc_020280B8             @ 0202809C 0500002a
    mov      r1, r5                   @ 020280A0 0510a0e1
    add      r0, r4, #0xc             @ 020280A4 0c0084e2
    bl       sub_0202806C             @ 020280A8 efffffeb
    cmp      r0, #0                   @ 020280AC 000050e3
    moveq    r0, r4                   @ 020280B0 0400a001
    pop      {r4, r5, r6, pc}         @ 020280B4 7080bde8
loc_020280B8:
    mov      r0, r6                   @ 020280B8 0600a0e1
    mov      r1, r4                   @ 020280BC 0410a0e1
    bl       sub_02028040             @ 020280C0 deffffeb
    movs     r4, r0                   @ 020280C4 0040b0e1
    bne      loc_02028088             @ 020280C8 eeffff1a
loc_020280CC:
    mov      r0, #0                   @ 020280CC 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020280D0 7080bde8

@ ======================================================================
@ sub_020280D4  [arm]  addr=0x020280D4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202806C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020280D4:
    .arm
    push     {r4, lr}                 @ 020280D4 10402de9
    ldr      r4, [pc, #0x18]          @ 020280D8 18409fe5
    mov      r1, r0                   @ 020280DC 0010a0e1
    mov      r0, r4                   @ 020280E0 0400a0e1
    bl       sub_0202806C             @ 020280E4 e0ffffeb
    cmp      r0, #0                   @ 020280E8 000050e3
    addne    r4, r0, #0xc             @ 020280EC 0c408012
    mov      r0, r4                   @ 020280F0 0400a0e1
    pop      {r4, pc}                 @ 020280F4 1080bde8
    .word    0x021621D0          @ 020280F8

@ ======================================================================
@ sub_020280FC  [arm]  addr=0x020280FC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E94, sub_020280D4, sub_02027ED8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020280FC:
    .arm
    push     {r4, lr}                 @ 020280FC 10402de9
    mov      r4, r0                   @ 02028100 0040a0e1
    ldrh     r0, [sp, #8]             @ 02028104 b800dde1
    str      r1, [r4]                 @ 02028108 001084e5
    mov      ip, #0                   @ 0202810C 00c0a0e3
    str      r2, [r4, #0x18]          @ 02028110 182084e5
    bic      r1, ip, #0xff            @ 02028114 ff10cce3
    and      r0, r0, #0xff            @ 02028118 ff0000e2
    orr      r2, r1, r0               @ 0202811C 002081e1
    str      r3, [r4, #0x1c]          @ 02028120 1c3084e5
    add      r0, r4, #0xc             @ 02028124 0c0084e2
    mov      r1, #4                   @ 02028128 0410a0e3
    str      r2, [r4, #0x20]          @ 0202812C 202084e5
    bl       sub_02027E94             @ 02028130 57ffffeb
    ldr      r0, [pc, #0x34]          @ 02028134 34009fe5
    ldr      r0, [r0]                 @ 02028138 000090e5
    cmp      r0, #0                   @ 0202813C 000050e3
    bne      loc_0202815C             @ 02028140 0500001a
    ldr      r0, [pc, #0x28]          @ 02028144 28009fe5
    mov      r1, #4                   @ 02028148 0410a0e3
    bl       sub_02027E94             @ 0202814C 50ffffeb
    ldr      r0, [pc, #0x18]          @ 02028150 18009fe5
    mov      r1, #1                   @ 02028154 0110a0e3
    str      r1, [r0]                 @ 02028158 001080e5
loc_0202815C:
    mov      r0, r4                   @ 0202815C 0400a0e1
    bl       sub_020280D4             @ 02028160 dbffffeb
    mov      r1, r4                   @ 02028164 0410a0e1
    bl       sub_02027ED8             @ 02028168 5affffeb
    pop      {r4, pc}                 @ 0202816C 1080bde8
    .word    0x021621CC          @ 02028170
    .word    0x021621D0          @ 02028174

@ ======================================================================
@ sub_02028178  [arm]  addr=0x02028178 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020280D4, sub_02027FE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02028178:
    .arm
    push     {r4, lr}                 @ 02028178 10402de9
    mov      r4, r0                   @ 0202817C 0040a0e1
    bl       sub_020280D4             @ 02028180 d3ffffeb
    mov      r1, r4                   @ 02028184 0410a0e1
    bl       sub_02027FE0             @ 02028188 94ffffeb
    pop      {r4, pc}                 @ 0202818C 1080bde8

@ ======================================================================
@ sub_02028190  [arm]  addr=0x02028190 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02028190:
    .arm
    ldrh     r2, [r1, #2]             @ 02028190 b220d1e1
    add      r3, r1, #0x10            @ 02028194 103081e2
    asr      r2, r2, #8               @ 02028198 4224a0e1
    and      r2, r2, #0x7f            @ 0202819C 7f2002e2
    lsl      r2, r2, #0x10            @ 020281A0 0228a0e1
    sub      r2, r1, r2, lsr #16      @ 020281A4 222841e0
    str      r2, [r0]                 @ 020281A8 002080e5
    ldr      r1, [r1, #4]             @ 020281AC 041091e5
    add      r1, r1, r3               @ 020281B0 031081e0
    str      r1, [r0, #4]             @ 020281B4 041080e5
    bx       lr                       @ 020281B8 1eff2fe1

@ ======================================================================
@ sub_020281BC  [arm]  addr=0x020281BC size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020281BC:
    .arm
    ldr      r2, [r1, #8]             @ 020281BC 082091e5
    ldr      r1, [r1, #0xc]           @ 020281C0 0c1091e5
    cmp      r2, #0                   @ 020281C4 000052e3
    strne    r1, [r2, #0xc]           @ 020281C8 0c108215
    streq    r1, [r0]                 @ 020281CC 00108005
    cmp      r1, #0                   @ 020281D0 000051e3
    strne    r2, [r1, #8]             @ 020281D4 08208115
    streq    r2, [r0, #4]             @ 020281D8 04208005
    mov      r0, r2                   @ 020281DC 0200a0e1
    bx       lr                       @ 020281E0 1eff2fe1

@ ======================================================================
@ sub_020281E4  [arm]  addr=0x020281E4 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020281E4:
    .arm
    str      r2, [r1, #8]             @ 020281E4 082081e5
    cmp      r2, #0                   @ 020281E8 000052e3
    ldrne    r3, [r2, #0xc]           @ 020281EC 0c309215
    strne    r1, [r2, #0xc]           @ 020281F0 0c108215
    ldreq    r3, [r0]                 @ 020281F4 00309005
    streq    r1, [r0]                 @ 020281F8 00108005
    str      r3, [r1, #0xc]           @ 020281FC 0c3081e5
    cmp      r3, #0                   @ 02028200 000053e3
    strne    r1, [r3, #8]             @ 02028204 08108315
    streq    r1, [r0, #4]             @ 02028208 04108005
    mov      r0, r1                   @ 0202820C 0100a0e1
    bx       lr                       @ 02028210 1eff2fe1

@ ======================================================================
@ sub_02028214  [arm]  addr=0x02028214 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02028214:
    .arm
    ldr      r3, [r0]                 @ 02028214 003090e5
    mov      r2, #0                   @ 02028218 0020a0e3
    strh     r1, [r3]                 @ 0202821C b010c3e1
    strh     r2, [r3, #2]             @ 02028220 b220c3e1
    ldr      r1, [r0, #4]             @ 02028224 041090e5
    add      r0, r3, #0x10            @ 02028228 100083e2
    sub      r0, r1, r0               @ 0202822C 000041e0
    stmib    r3, {r0, r2}             @ 02028230 050083e9
    mov      r0, r3                   @ 02028234 0300a0e1
    str      r2, [r3, #0xc]           @ 02028238 0c2083e5
    bx       lr                       @ 0202823C 1eff2fe1

@ ======================================================================
@ sub_02028240  [arm]  addr=0x02028240 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020280FC, sub_02028214
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028240:
    .arm
    push     {r3, r4, lr}             @ 02028240 18402de9
    sub      sp, sp, #0xc             @ 02028244 0cd04de2
    mov      r3, r1                   @ 02028248 0130a0e1
    mov      r4, r0                   @ 0202824C 0040a0e1
    str      r2, [sp]                 @ 02028250 00208de5
    ldr      r1, [pc, #0x50]          @ 02028254 50109fe5
    add      r2, r4, #0x38            @ 02028258 382084e2
    bl       sub_020280FC             @ 0202825C a6ffffeb
    mov      r0, #0                   @ 02028260 0000a0e3
    strh     r0, [r4, #0x34]          @ 02028264 b403c4e1
    bic      r0, r0, #1               @ 02028268 0100c0e3
    strh     r0, [r4, #0x36]          @ 0202826C b603c4e1
    ldr      r1, [r4, #0x18]          @ 02028270 181094e5
    add      r0, sp, #4               @ 02028274 04008de2
    str      r1, [sp, #4]             @ 02028278 04108de5
    ldr      r2, [r4, #0x1c]          @ 0202827C 1c2094e5
    ldr      r1, [pc, #0x28]          @ 02028280 28109fe5
    str      r2, [sp, #8]             @ 02028284 08208de5
    bl       sub_02028214             @ 02028288 e1ffffeb
    str      r0, [r4, #0x24]          @ 0202828C 240084e5
    str      r0, [r4, #0x28]          @ 02028290 280084e5
    mov      r1, #0                   @ 02028294 0010a0e3
    str      r1, [r4, #0x2c]          @ 02028298 2c1084e5
    mov      r0, r4                   @ 0202829C 0400a0e1
    str      r1, [r4, #0x30]          @ 020282A0 301084e5
    add      sp, sp, #0xc             @ 020282A4 0cd08de2
    pop      {r3, r4, pc}             @ 020282A8 1880bde8
    .word    0x45585048          @ 020282AC
    .word    0x00004652          @ 020282B0

@ ======================================================================
@ sub_020282B4  [arm]  addr=0x020282B4 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028190, sub_020281BC, sub_02028334, sub_02028214, sub_020281E4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020282B4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020282B4 f0412de9
    sub      sp, sp, #0x18            @ 020282B8 18d04de2
    mov      r7, r0                   @ 020282BC 0070a0e1
    add      r0, sp, #0x10            @ 020282C0 10008de2
    mov      r8, r1                   @ 020282C4 0180a0e1
    mov      r6, r2                   @ 020282C8 0260a0e1
    mov      r4, r3                   @ 020282CC 0340a0e1
    bl       sub_02028190             @ 020282D0 aeffffeb
    ldr      r3, [sp, #0x14]          @ 020282D4 14309de5
    sub      r5, r6, #0x10            @ 020282D8 105046e2
    add      r2, r4, r6               @ 020282DC 062084e0
    mov      r0, r7                   @ 020282E0 0700a0e1
    mov      r1, r8                   @ 020282E4 0810a0e1
    str      r5, [sp, #0x14]          @ 020282E8 14508de5
    str      r3, [sp, #0xc]           @ 020282EC 0c308de5
    str      r2, [sp, #8]             @ 020282F0 08208de5
    bl       sub_020281BC             @ 020282F4 b0ffffeb
    ldr      r2, [sp, #0x10]          @ 020282F8 10209de5
    ldr      r1, [sp, #0x14]          @ 020282FC 14109de5
    mov      r4, r0                   @ 02028300 0040a0e1
    sub      r0, r1, r2               @ 02028304 020041e0
    cmp      r0, #0x14                @ 02028308 140050e3
    strlo    r2, [sp, #0x14]          @ 0202830C 14208d35
    blo      sub_02028334             @ 02028310 0700003a
    ldr      r1, [pc, #0x110]         @ 02028314 10119fe5
    add      r0, sp, #0x10            @ 02028318 10008de2
    bl       sub_02028214             @ 0202831C bcffffeb
    mov      r1, r0                   @ 02028320 0010a0e1
    mov      r0, r7                   @ 02028324 0700a0e1
    mov      r2, r4                   @ 02028328 0420a0e1
    bl       sub_020281E4             @ 0202832C acffffeb
    mov      r4, r0                   @ 02028330 0040a0e1

@ ======================================================================
@ sub_02028334  [arm]  addr=0x02028334 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028368, sub_02028214, sub_020281E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028334:
    .arm
    ldr      r1, [sp, #0xc]           @ 02028334 0c109de5
    ldr      r0, [sp, #8]             @ 02028338 08009de5
    sub      r0, r1, r0               @ 0202833C 000041e0
    cmp      r0, #0x14                @ 02028340 140050e3
    strlo    r1, [sp, #8]             @ 02028344 08108d35
    blo      sub_02028368             @ 02028348 0600003a
    ldr      r1, [pc, #0xd8]          @ 0202834C d8109fe5
    add      r0, sp, #8               @ 02028350 08008de2
    bl       sub_02028214             @ 02028354 aeffffeb
    mov      r1, r0                   @ 02028358 0010a0e1
    mov      r0, r7                   @ 0202835C 0700a0e1
    mov      r2, r4                   @ 02028360 0420a0e1
    bl       sub_020281E4             @ 02028364 9effffeb

@ ======================================================================
@ sub_02028368  [arm]  addr=0x02028368 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, sub_02028214, sub_020281E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028368:
    .arm
    ldr      r0, [r7, #-4]            @ 02028368 040017e5
    ldr      r1, [sp, #0x14]          @ 0202836C 14109de5
    ldr      r2, [sp, #8]             @ 02028370 08209de5
    and      r0, r0, #0xff            @ 02028374 ff0000e2
    tst      r0, #1                   @ 02028378 010010e3
    sub      r2, r2, r1               @ 0202837C 012042e0
    beq      loc_0202838C             @ 02028380 0100000a
    mov      r0, #0                   @ 02028384 0000a0e3
    bl       sub_02007EC4             @ 02028388 cd7effeb
loc_0202838C:
    ldr      r2, [sp, #8]             @ 0202838C 08209de5
    ldr      r1, [pc, #0x98]          @ 02028390 98109fe5
    add      r0, sp, #0               @ 02028394 00008de2
    str      r5, [sp]                 @ 02028398 00508de5
    str      r2, [sp, #4]             @ 0202839C 04208de5
    bl       sub_02028214             @ 020283A0 9bffffeb
    mov      r1, r0                   @ 020283A4 0010a0e1
    ldrh     r3, [r1, #2]             @ 020283A8 b230d1e1
    ldrh     r2, [sp, #0x30]          @ 020283AC b023dde1
    add      r0, r7, #8               @ 020283B0 080087e2
    bic      r3, r3, #0x8000          @ 020283B4 0239c3e3
    strh     r3, [r1, #2]             @ 020283B8 b230c1e1
    ldrh     r3, [r1, #2]             @ 020283BC b230d1e1
    lsl      r2, r2, #0x1f            @ 020283C0 822fa0e1
    orr      r2, r3, r2, lsr #16      @ 020283C4 222883e1
    strh     r2, [r1, #2]             @ 020283C8 b220c1e1
    ldrh     r2, [r1, #2]             @ 020283CC b220d1e1
    ldr      r3, [sp, #0x14]          @ 020283D0 14309de5
    bic      r2, r2, #0x7f00          @ 020283D4 7f2cc2e3
    strh     r2, [r1, #2]             @ 020283D8 b220c1e1
    sub      r2, r1, r3               @ 020283DC 032041e0
    lsl      r2, r2, #0x10            @ 020283E0 0228a0e1
    lsr      r2, r2, #0x10            @ 020283E4 2228a0e1
    ldrh     r3, [r1, #2]             @ 020283E8 b230d1e1
    lsl      r2, r2, #0x19            @ 020283EC 822ca0e1
    orr      r2, r3, r2, lsr #17      @ 020283F0 a22883e1
    strh     r2, [r1, #2]             @ 020283F4 b220c1e1
    ldrh     r2, [r1, #2]             @ 020283F8 b220d1e1
    ldrh     r3, [r7, #0x10]          @ 020283FC b031d7e1
    bic      r2, r2, #0xff            @ 02028400 ff20c2e3
    strh     r2, [r1, #2]             @ 02028404 b220c1e1
    ldrh     r2, [r1, #2]             @ 02028408 b220d1e1
    and      r3, r3, #0xff            @ 0202840C ff3003e2
    orr      r2, r2, r3               @ 02028410 032082e1
    strh     r2, [r1, #2]             @ 02028414 b220c1e1
    ldr      r2, [r7, #0xc]           @ 02028418 0c2097e5
    bl       sub_020281E4             @ 0202841C 70ffffeb
    mov      r0, r6                   @ 02028420 0600a0e1
    add      sp, sp, #0x18            @ 02028424 18d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02028428 f081bde8
    .word    0x00004652          @ 0202842C
    .word    0x00005544          @ 02028430

@ ======================================================================
@ heap_alloc_front  [arm]  addr=0x02028434 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020284B8
@   - Called from 1 known site(s)
@ ======================================================================
heap_alloc_front:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02028434 f8432de9
    ldrh     r4, [r0, #0x36]          @ 02028438 b643d0e1
    mov      r3, r1                   @ 0202843C 0130a0e1
    ldr      ip, [r0, #0x24]          @ 02028440 24c090e5
    and      r1, r4, #1               @ 02028444 011004e2
    lsl      r1, r1, #0x10            @ 02028448 0118a0e1
    lsrs     r1, r1, #0x10            @ 0202844C 2118b0e1
    mov      r1, #0                   @ 02028450 0010a0e3
    moveq    r6, #1                   @ 02028454 0160a003
    movne    r6, #0                   @ 02028458 0060a013
    mov      r4, r1                   @ 0202845C 0140a0e1
    cmp      ip, #0                   @ 02028460 00005ce3
    sub      lr, r1, #1               @ 02028464 01e041e2
    beq      loc_020284C4             @ 02028468 1500000a
    sub      r2, r2, #1               @ 0202846C 012042e2
    mvn      r5, r2                   @ 02028470 0250e0e1
loc_02028474:
    add      r8, ip, #0x10            @ 02028474 10808ce2
    add      r7, r2, r8               @ 02028478 087082e0
    and      sb, r5, r7               @ 0202847C 079005e0
    sub      r7, sb, r8               @ 02028480 087049e0
    ldr      r8, [ip, #4]             @ 02028484 04809ce5
    add      r7, r3, r7               @ 02028488 077083e0
    cmp      r8, r7                   @ 0202848C 070058e1
    blo      sub_020284B8             @ 02028490 0800003a
    cmp      lr, r8                   @ 02028494 08005ee1
    bls      sub_020284B8             @ 02028498 0600009a
    mov      r1, ip                   @ 0202849C 0c10a0e1
    mov      lr, r8                   @ 020284A0 08e0a0e1
    mov      r4, sb                   @ 020284A4 0940a0e1
    cmp      r6, #0                   @ 020284A8 000056e3
    bne      loc_020284C4             @ 020284AC 0400001a
    cmp      r8, r3                   @ 020284B0 030058e1
    beq      loc_020284C4             @ 020284B4 0200000a

@ ======================================================================
@ sub_020284B8  [arm]  addr=0x020284B8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020282B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020284B8:
    .arm
    ldr      ip, [ip, #0xc]           @ 020284B8 0cc09ce5
    cmp      ip, #0                   @ 020284BC 00005ce3
    bne      loc_02028474             @ 020284C0 ebffff1a
loc_020284C4:
    cmp      r1, #0                   @ 020284C4 000051e3
    moveq    r0, #0                   @ 020284C8 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020284CC f883bd08
    mov      r5, #0                   @ 020284D0 0050a0e3
    mov      r2, r4                   @ 020284D4 0420a0e1
    add      r0, r0, #0x24            @ 020284D8 240080e2
    str      r5, [sp]                 @ 020284DC 00508de5
    bl       sub_020282B4             @ 020284E0 73ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020284E4 f883bde8

@ ======================================================================
@ heap_alloc_back  [arm]  addr=0x020284E8 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028568
@   - Called from 1 known site(s)
@ ======================================================================
heap_alloc_back:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020284E8 f8432de9
    ldrh     r4, [r0, #0x36]          @ 020284EC b643d0e1
    mov      r3, r1                   @ 020284F0 0130a0e1
    ldr      ip, [r0, #0x28]          @ 020284F4 28c090e5
    and      r1, r4, #1               @ 020284F8 011004e2
    lsl      r1, r1, #0x10            @ 020284FC 0118a0e1
    lsrs     r1, r1, #0x10            @ 02028500 2118b0e1
    mov      r1, #0                   @ 02028504 0010a0e3
    moveq    r5, #1                   @ 02028508 0150a003
    movne    r5, #0                   @ 0202850C 0050a013
    mov      r4, r1                   @ 02028510 0140a0e1
    cmp      ip, #0                   @ 02028514 00005ce3
    sub      lr, r1, #1               @ 02028518 01e041e2
    beq      loc_02028574             @ 0202851C 1400000a
    sub      r2, r2, #1               @ 02028520 012042e2
    mvn      r2, r2                   @ 02028524 0220e0e1
loc_02028528:
    ldr      r8, [ip, #4]             @ 02028528 04809ce5
    add      sb, ip, #0x10            @ 0202852C 10908ce2
    add      r6, r8, sb               @ 02028530 096088e0
    sub      r6, r6, r3               @ 02028534 036046e0
    and      r7, r2, r6               @ 02028538 067002e0
    subs     r6, r7, sb               @ 0202853C 096057e0
    bmi      sub_02028568             @ 02028540 0800004a
    cmp      lr, r8                   @ 02028544 08005ee1
    bls      sub_02028568             @ 02028548 0600009a
    mov      r1, ip                   @ 0202854C 0c10a0e1
    mov      lr, r8                   @ 02028550 08e0a0e1
    mov      r4, r7                   @ 02028554 0740a0e1
    cmp      r5, #0                   @ 02028558 000055e3
    bne      loc_02028574             @ 0202855C 0400001a
    cmp      r8, r3                   @ 02028560 030058e1
    beq      loc_02028574             @ 02028564 0200000a

@ ======================================================================
@ sub_02028568  [arm]  addr=0x02028568 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020282B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028568:
    .arm
    ldr      ip, [ip, #8]             @ 02028568 08c09ce5
    cmp      ip, #0                   @ 0202856C 00005ce3
    bne      loc_02028528             @ 02028570 ecffff1a
loc_02028574:
    cmp      r1, #0                   @ 02028574 000051e3
    moveq    r0, #0                   @ 02028578 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202857C f883bd08
    mov      r5, #1                   @ 02028580 0150a0e3
    mov      r2, r4                   @ 02028584 0420a0e1
    add      r0, r0, #0x24            @ 02028588 240080e2
    str      r5, [sp]                 @ 0202858C 00508de5
    bl       sub_020282B4             @ 02028590 47ffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02028594 f883bde8

@ ======================================================================
@ sub_02028598  [arm]  addr=0x02028598 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028600, sub_020281BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028598:
    .arm
    push     {r4, r5, r6, lr}         @ 02028598 70402de9
    sub      sp, sp, #8               @ 0202859C 08d04de2
    mov      r5, r1                   @ 020285A0 0150a0e1
    ldr      r2, [r5]                 @ 020285A4 002095e5
    ldr      r1, [r5, #4]             @ 020285A8 041095e5
    mov      r6, r0                   @ 020285AC 0060a0e1
    str      r2, [sp]                 @ 020285B0 00208de5
    str      r1, [sp, #4]             @ 020285B4 04108de5
    ldr      r1, [r6]                 @ 020285B8 001096e5
    mov      r4, #0                   @ 020285BC 0040a0e3
    cmp      r1, #0                   @ 020285C0 000051e3
    beq      loc_0202860C             @ 020285C4 1000000a
    ldr      r0, [r5]                 @ 020285C8 000095e5
loc_020285CC:
    cmp      r1, r0                   @ 020285CC 000051e1
    movlo    r4, r1                   @ 020285D0 0140a031
    blo      sub_02028600             @ 020285D4 0900003a
    ldr      r0, [r5, #4]             @ 020285D8 040095e5
    cmp      r1, r0                   @ 020285DC 000051e1
    bne      loc_0202860C             @ 020285E0 0900001a
    ldr      r2, [r1, #4]             @ 020285E4 042091e5
    add      r0, r1, #0x10            @ 020285E8 100081e2
    add      r2, r2, r0               @ 020285EC 002082e0
    mov      r0, r6                   @ 020285F0 0600a0e1
    str      r2, [sp, #4]             @ 020285F4 04208de5
    bl       sub_020281BC             @ 020285F8 effeffeb
    b        loc_0202860C             @ 020285FC 020000ea

@ ======================================================================
@ sub_02028600  [arm]  addr=0x02028600 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020281BC, sub_02028214, sub_020281E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028600:
    .arm
    ldr      r1, [r1, #0xc]           @ 02028600 0c1091e5
    cmp      r1, #0                   @ 02028604 000051e3
    bne      loc_020285CC             @ 02028608 efffff1a
loc_0202860C:
    cmp      r4, #0                   @ 0202860C 000054e3
    beq      loc_02028640             @ 02028610 0a00000a
    ldr      r2, [r4, #4]             @ 02028614 042094e5
    add      r1, r4, #0x10            @ 02028618 101084e2
    ldr      r0, [r5]                 @ 0202861C 000095e5
    add      r1, r2, r1               @ 02028620 011082e0
    cmp      r1, r0                   @ 02028624 000051e1
    bne      loc_02028640             @ 02028628 0400001a
    mov      r0, r6                   @ 0202862C 0600a0e1
    mov      r1, r4                   @ 02028630 0410a0e1
    str      r4, [sp]                 @ 02028634 00408de5
    bl       sub_020281BC             @ 02028638 dffeffeb
    mov      r4, r0                   @ 0202863C 0040a0e1
loc_02028640:
    ldr      r1, [sp, #4]             @ 02028640 04109de5
    ldr      r0, [sp]                 @ 02028644 00009de5
    sub      r0, r1, r0               @ 02028648 000041e0
    cmp      r0, #0x10                @ 0202864C 100050e3
    addlo    sp, sp, #8               @ 02028650 08d08d32
    movlo    r0, #0                   @ 02028654 0000a033
    poplo    {r4, r5, r6, pc}         @ 02028658 7080bd38
    ldr      r1, [pc, #0x20]          @ 0202865C 20109fe5
    add      r0, sp, #0               @ 02028660 00008de2
    bl       sub_02028214             @ 02028664 eafeffeb
    mov      r1, r0                   @ 02028668 0010a0e1
    mov      r0, r6                   @ 0202866C 0600a0e1
    mov      r2, r4                   @ 02028670 0420a0e1
    bl       sub_020281E4             @ 02028674 dafeffeb
    mov      r0, #1                   @ 02028678 0100a0e3
    add      sp, sp, #8               @ 0202867C 08d08de2
    pop      {r4, r5, r6, pc}         @ 02028680 7080bde8
    .word    0x00004652          @ 02028684

@ ======================================================================
@ sub_02028688  [arm]  addr=0x02028688 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028240
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028688:
    .arm
    push     {r3, lr}                 @ 02028688 08402de9
    add      r1, r1, r0               @ 0202868C 001081e0
    add      r0, r0, #3               @ 02028690 030080e2
    bic      r1, r1, #3               @ 02028694 0310c1e3
    bic      r0, r0, #3               @ 02028698 0300c0e3
    cmp      r0, r1                   @ 0202869C 010050e1
    bhi      loc_020286B0             @ 020286A0 0200008a
    sub      r3, r1, r0               @ 020286A4 003041e0
    cmp      r3, #0x4c                @ 020286A8 4c0053e3
    bhs      loc_020286B8             @ 020286AC 0100002a
loc_020286B0:
    mov      r0, #0                   @ 020286B0 0000a0e3
    pop      {r3, pc}                 @ 020286B4 0880bde8
loc_020286B8:
    bl       sub_02028240             @ 020286B8 e0feffeb
    pop      {r3, pc}                 @ 020286BC 0880bde8
    .word    0xE59FC000          @ 020286C0
    .word    0xE12FFF1C          @ 020286C4
    .word    0x02028178          @ 020286C8 | func pointer -> sub_02028178

@ ======================================================================
@ heap_alloc  [arm]  addr=0x020286CC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020286F0, heap_alloc_front
@   - Called from 95 known site(s)
@ ======================================================================
heap_alloc:
    .arm
    push     {r3, lr}                 @ 020286CC 08402de9
    cmp      r1, #0                   @ 020286D0 000051e3
    moveq    r1, #1                   @ 020286D4 0110a003
    add      r1, r1, #3               @ 020286D8 031081e2
    cmp      r2, #0                   @ 020286DC 000052e3
    bic      r1, r1, #3               @ 020286E0 0310c1e3
    blt      sub_020286F0             @ 020286E4 010000ba
    bl       heap_alloc_front         @ 020286E8 51ffffeb
    pop      {r3, pc}                 @ 020286EC 0880bde8

@ ======================================================================
@ sub_020286F0  [arm]  addr=0x020286F0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc_back
@   - Called from 1 known site(s)
@ ======================================================================
sub_020286F0:
    .arm
    rsb      r2, r2, #0               @ 020286F0 002062e2
    bl       heap_alloc_back          @ 020286F4 7bffffeb
    pop      {r3, pc}                 @ 020286F8 0880bde8

@ ======================================================================
@ heap_free  [arm]  addr=0x020286FC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028190, sub_020281BC, sub_02028598
@   - Called from 121 known site(s)
@ ======================================================================
heap_free:
    .arm
    push     {r3, r4, r5, lr}         @ 020286FC 38402de9
    sub      sp, sp, #8               @ 02028700 08d04de2
    sub      r4, r1, #0x10            @ 02028704 104041e2
    mov      r5, r0                   @ 02028708 0050a0e1
    add      r0, sp, #0               @ 0202870C 00008de2
    mov      r1, r4                   @ 02028710 0410a0e1
    bl       sub_02028190             @ 02028714 9dfeffeb
    mov      r1, r4                   @ 02028718 0410a0e1
    add      r0, r5, #0x2c            @ 0202871C 2c0085e2
    bl       sub_020281BC             @ 02028720 a5feffeb
    add      r1, sp, #0               @ 02028724 00108de2
    add      r0, r5, #0x24            @ 02028728 240085e2
    bl       sub_02028598             @ 0202872C 99ffffeb
    add      sp, sp, #8               @ 02028730 08d08de2
    pop      {r3, r4, r5, pc}         @ 02028734 3880bde8

@ ======================================================================
@ strlen_02028738  [arm]  addr=0x02028738 size=0x28  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_02028738:
    .arm
    ldr      r2, [r0, #0x24]          @ 02028738 242090e5
    mov      r0, #0                   @ 0202873C 0000a0e3
    cmp      r2, #0                   @ 02028740 000052e3
    bxeq     lr                       @ 02028744 1eff2f01
loc_02028748:
    ldr      r1, [r2, #4]             @ 02028748 041092e5
    ldr      r2, [r2, #0xc]           @ 0202874C 0c2092e5
    add      r0, r0, r1               @ 02028750 010080e0
    cmp      r2, #0                   @ 02028754 000052e3
    bne      loc_02028748             @ 02028758 faffff1a
    bx       lr                       @ 0202875C 1eff2fe1

@ ======================================================================
@ sub_02028760  [arm]  addr=0x02028760 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020280FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028760:
    .arm
    push     {r3, r4, lr}             @ 02028760 18402de9
    sub      sp, sp, #4               @ 02028764 04d04de2
    mov      r3, r1                   @ 02028768 0130a0e1
    mov      r4, r0                   @ 0202876C 0040a0e1
    str      r2, [sp]                 @ 02028770 00208de5
    ldr      r1, [pc, #0x28]          @ 02028774 28109fe5
    add      r2, r4, #0x30            @ 02028778 302084e2
    bl       sub_020280FC             @ 0202877C 5efeffeb
    ldr      r0, [r4, #0x18]          @ 02028780 180094e5
    mov      r1, #0                   @ 02028784 0010a0e3
    str      r0, [r4, #0x24]          @ 02028788 240084e5
    ldr      r2, [r4, #0x1c]          @ 0202878C 1c2094e5
    mov      r0, r4                   @ 02028790 0400a0e1
    str      r2, [r4, #0x28]          @ 02028794 282084e5
    str      r1, [r4, #0x2c]          @ 02028798 2c1084e5
    add      sp, sp, #4               @ 0202879C 04d08de2
    pop      {r3, r4, pc}             @ 020287A0 1880bde8
    .word    0x46524D48          @ 020287A4

@ ======================================================================
@ sub_020287A8  [arm]  addr=0x020287A8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020287A8:
    .arm
    push     {r4, r5, r6, lr}         @ 020287A8 70402de9
    mov      r4, r0                   @ 020287AC 0040a0e1
    ldr      r3, [r4]                 @ 020287B0 003094e5
    sub      r0, r2, #1               @ 020287B4 010042e2
    mvn      r2, r0                   @ 020287B8 0020e0e1
    add      r0, r0, r3               @ 020287BC 030080e0
    and      r5, r2, r0               @ 020287C0 005002e0
    ldr      r0, [r4, #4]             @ 020287C4 040094e5
    add      r6, r1, r5               @ 020287C8 056081e0
    cmp      r6, r0                   @ 020287CC 000056e1
    movhi    r0, #0                   @ 020287D0 0000a083
    pophi    {r4, r5, r6, pc}         @ 020287D4 7080bd88
    ldr      r0, [r4, #-4]            @ 020287D8 040014e5
    sub      r2, r6, r3               @ 020287DC 032046e0
    and      r0, r0, #0xff            @ 020287E0 ff0000e2
    tst      r0, #1                   @ 020287E4 010010e3
    beq      loc_020287F8             @ 020287E8 0200000a
    mov      r1, r3                   @ 020287EC 0310a0e1
    mov      r0, #0                   @ 020287F0 0000a0e3
    bl       sub_02007EC4             @ 020287F4 b27dffeb
loc_020287F8:
    mov      r0, r5                   @ 020287F8 0500a0e1
    str      r6, [r4]                 @ 020287FC 006084e5
    pop      {r4, r5, r6, pc}         @ 02028800 7080bde8

@ ======================================================================
@ sub_02028804  [arm]  addr=0x02028804 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028804:
    .arm
    push     {r3, r4, r5, lr}         @ 02028804 38402de9
    mov      r4, r0                   @ 02028808 0040a0e1
    ldr      r3, [r4, #4]             @ 0202880C 043094e5
    sub      r0, r2, #1               @ 02028810 010042e2
    mvn      r2, r0                   @ 02028814 0020e0e1
    sub      r1, r3, r1               @ 02028818 011043e0
    ldr      r0, [r4]                 @ 0202881C 000094e5
    and      r5, r2, r1               @ 02028820 015002e0
    cmp      r5, r0                   @ 02028824 000055e1
    movlo    r0, #0                   @ 02028828 0000a033
    poplo    {r3, r4, r5, pc}         @ 0202882C 3880bd38
    ldr      r0, [r4, #-4]            @ 02028830 040014e5
    sub      r2, r3, r5               @ 02028834 052043e0
    and      r0, r0, #0xff            @ 02028838 ff0000e2
    tst      r0, #1                   @ 0202883C 010010e3
    beq      loc_02028850             @ 02028840 0200000a
    mov      r1, r5                   @ 02028844 0510a0e1
    mov      r0, #0                   @ 02028848 0000a0e3
    bl       sub_02007EC4             @ 0202884C 9c7dffeb
loc_02028850:
    mov      r0, r5                   @ 02028850 0500a0e1
    str      r5, [r4, #4]             @ 02028854 045084e5
    pop      {r3, r4, r5, pc}         @ 02028858 3880bde8

@ ======================================================================
@ sub_0202885C  [arm]  addr=0x0202885C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202885C:
    .arm
    ldr      r2, [r0, #0x18]          @ 0202885C 182090e5
    mov      r1, #0                   @ 02028860 0010a0e3
    str      r2, [r0, #0x24]          @ 02028864 242080e5
    str      r1, [r0, #0x2c]          @ 02028868 2c1080e5
    bx       lr                       @ 0202886C 1eff2fe1

@ ======================================================================
@ memcpy_02028870  [arm]  addr=0x02028870 size=0x2C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02028870:
    .arm
    ldr      r2, [r0, #0x2c]          @ 02028870 2c2090e5
    cmp      r2, #0                   @ 02028874 000052e3
    beq      loc_02028890             @ 02028878 0400000a
loc_0202887C:
    ldr      r1, [r0, #0x1c]          @ 0202887C 1c1090e5
    str      r1, [r2, #8]             @ 02028880 081082e5
    ldr      r2, [r2, #0xc]           @ 02028884 0c2092e5
    cmp      r2, #0                   @ 02028888 000052e3
    bne      loc_0202887C             @ 0202888C faffff1a
loc_02028890:
    ldr      r1, [r0, #0x1c]          @ 02028890 1c1090e5
    str      r1, [r0, #0x28]          @ 02028894 281080e5
    bx       lr                       @ 02028898 1eff2fe1

@ ======================================================================
@ sub_0202889C  [arm]  addr=0x0202889C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028760
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202889C:
    .arm
    push     {r3, lr}                 @ 0202889C 08402de9
    add      r1, r1, r0               @ 020288A0 001081e0
    add      r0, r0, #3               @ 020288A4 030080e2
    bic      r1, r1, #3               @ 020288A8 0310c1e3
    bic      r0, r0, #3               @ 020288AC 0300c0e3
    cmp      r0, r1                   @ 020288B0 010050e1
    bhi      loc_020288C4             @ 020288B4 0200008a
    sub      r3, r1, r0               @ 020288B8 003041e0
    cmp      r3, #0x30                @ 020288BC 300053e3
    bhs      loc_020288CC             @ 020288C0 0100002a
loc_020288C4:
    mov      r0, #0                   @ 020288C4 0000a0e3
    pop      {r3, pc}                 @ 020288C8 0880bde8
loc_020288CC:
    bl       sub_02028760             @ 020288CC a3ffffeb
    pop      {r3, pc}                 @ 020288D0 0880bde8

@ ======================================================================
@ thunk_020288D4  [arm]  addr=0x020288D4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020288D4:
    .arm
    ldr      ip, [pc]                 @ 020288D4 00c09fe5 | func pointer
    bx       ip                       @ 020288D8 1cff2fe1
    .word    0x02028178          @ 020288DC | func pointer -> sub_02028178

@ ======================================================================
@ sub_020288E0  [arm]  addr=0x020288E0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028908, sub_020287A8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020288E0:
    .arm
    push     {r3, lr}                 @ 020288E0 08402de9
    cmp      r1, #0                   @ 020288E4 000051e3
    moveq    r1, #1                   @ 020288E8 0110a003
    add      r1, r1, #3               @ 020288EC 031081e2
    cmp      r2, #0                   @ 020288F0 000052e3
    bic      r1, r1, #3               @ 020288F4 0310c1e3
    add      r0, r0, #0x24            @ 020288F8 240080e2
    blt      sub_02028908             @ 020288FC 010000ba
    bl       sub_020287A8             @ 02028900 a8ffffeb
    pop      {r3, pc}                 @ 02028904 0880bde8

@ ======================================================================
@ sub_02028908  [arm]  addr=0x02028908 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028804
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028908:
    .arm
    rsb      r2, r2, #0               @ 02028908 002062e2
    bl       sub_02028804             @ 0202890C bcffffeb
    pop      {r3, pc}                 @ 02028910 0880bde8

@ ======================================================================
@ sub_02028914  [arm]  addr=0x02028914 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202885C, memcpy_02028870
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028914:
    .arm
    push     {r3, r4, r5, lr}         @ 02028914 38402de9
    mov      r4, r1                   @ 02028918 0140a0e1
    mov      r5, r0                   @ 0202891C 0050a0e1
    tst      r4, #1                   @ 02028920 010014e3
    beq      loc_0202892C             @ 02028924 0000000a
    bl       sub_0202885C             @ 02028928 cbffffeb
loc_0202892C:
    tst      r4, #2                   @ 0202892C 020014e3
    popeq    {r3, r4, r5, pc}         @ 02028930 3880bd08
    mov      r0, r5                   @ 02028934 0500a0e1
    bl       memcpy_02028870          @ 02028938 ccffffeb
    pop      {r3, r4, r5, pc}         @ 0202893C 3880bde8

@ ======================================================================
@ sub_02028940  [arm]  addr=0x02028940 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020287A8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02028940:
    .arm
    push     {r4, r5, r6, lr}         @ 02028940 70402de9
    mov      r6, r0                   @ 02028944 0060a0e1
    ldr      r4, [r6, #0x24]          @ 02028948 244096e5
    mov      r5, r1                   @ 0202894C 0150a0e1
    add      r0, r6, #0x24            @ 02028950 240086e2
    mov      r1, #0x10                @ 02028954 1010a0e3
    mov      r2, #4                   @ 02028958 0420a0e3
    bl       sub_020287A8             @ 0202895C 91ffffeb
    cmp      r0, #0                   @ 02028960 000050e3
    moveq    r0, #0                   @ 02028964 0000a003
    popeq    {r4, r5, r6, pc}         @ 02028968 7080bd08
    str      r5, [r0]                 @ 0202896C 005080e5
    str      r4, [r0, #4]             @ 02028970 044080e5
    ldr      r1, [r6, #0x28]          @ 02028974 281096e5
    str      r1, [r0, #8]             @ 02028978 081080e5
    ldr      r1, [r6, #0x2c]          @ 0202897C 2c1096e5
    str      r1, [r0, #0xc]           @ 02028980 0c1080e5
    str      r0, [r6, #0x2c]          @ 02028984 2c0086e5
    mov      r0, #1                   @ 02028988 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0202898C 7080bde8

@ ======================================================================
@ memcpy_02028990  [arm]  addr=0x02028990 size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_02028990:
    .arm
    ldr      r3, [r0, #0x2c]          @ 02028990 2c3090e5
    cmp      r1, #0                   @ 02028994 000051e3
    cmpne    r3, #0                   @ 02028998 00005313
    beq      loc_020289B4             @ 0202899C 0400000a
loc_020289A0:
    ldr      r2, [r3]                 @ 020289A0 002093e5
    cmp      r2, r1                   @ 020289A4 010052e1
    ldrne    r3, [r3, #0xc]           @ 020289A8 0c309315
    cmpne    r3, #0                   @ 020289AC 00005313
    bne      loc_020289A0             @ 020289B0 faffff1a
loc_020289B4:
    cmp      r3, #0                   @ 020289B4 000053e3
    moveq    r0, #0                   @ 020289B8 0000a003
    bxeq     lr                       @ 020289BC 1eff2f01
    ldr      r1, [r3, #4]             @ 020289C0 041093e5
    str      r1, [r0, #0x24]          @ 020289C4 241080e5
    ldr      r1, [r3, #8]             @ 020289C8 081093e5
    str      r1, [r0, #0x28]          @ 020289CC 281080e5
    ldr      r1, [r3, #0xc]           @ 020289D0 0c1093e5
    str      r1, [r0, #0x2c]          @ 020289D4 2c1080e5
    mov      r0, #1                   @ 020289D8 0100a0e3
    bx       lr                       @ 020289DC 1eff2fe1

@ ======================================================================
@ sub_020289E0  [arm]  addr=0x020289E0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020289E0:
    .arm
    ldr      r3, [r0, #0x60]          @ 020289E0 603090e5
    mov      ip, #0                   @ 020289E4 00c0a0e3
    ldrh     r2, [r3, #8]             @ 020289E8 b820d3e1
    cmp      r1, r2                   @ 020289EC 020051e1
    bhs      loc_02028A04             @ 020289F0 0300002a
    add      r1, r3, r1, lsl #3       @ 020289F4 811183e0
    ldr      r2, [r0, #0x64]          @ 020289F8 642090e5
    ldr      r0, [r1, #0xc]           @ 020289FC 0c0091e5
    add      ip, r2, r0               @ 02028A00 00c082e0
loc_02028A04:
    mov      r0, ip                   @ 02028A04 0c00a0e1
    bx       lr                       @ 02028A08 1eff2fe1

@ ======================================================================
@ sub_02028A0C  [arm]  addr=0x02028A0C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028A54
@   - Called from 0 known site(s)
@ ======================================================================
sub_02028A0C:
    .arm
    push     {r3, r4, r5, lr}         @ 02028A0C 38402de9
    mov      r5, r1                   @ 02028A10 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028A14 28109fe5
    bl       sub_02028E50             @ 02028A18 0c0100eb
    movs     r4, r0                   @ 02028A1C 0040b0e1
    moveq    r0, #0                   @ 02028A20 0000a003
    streq    r0, [r5]                 @ 02028A24 00008505
    popeq    {r3, r4, r5, pc}         @ 02028A28 3880bd08
    add      r0, r4, #8               @ 02028A2C 080084e2
    bl       sub_02028A54             @ 02028A30 070000eb
    add      r0, r4, #8               @ 02028A34 080084e2
    str      r0, [r5]                 @ 02028A38 000085e5
    mov      r0, #1                   @ 02028A3C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028A40 3880bde8
    .word    0x41424E4B          @ 02028A44

@ ======================================================================
@ thunk_02028A48  [arm]  addr=0x02028A48 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02028A48:
    .arm
    ldr      ip, [pc]                 @ 02028A48 00c09fe5 | func pointer
    bx       ip                       @ 02028A4C 1cff2fe1
    .word    0x02028A0C          @ 02028A50 | func pointer -> sub_02028A0C

@ ======================================================================
@ sub_02028A54  [arm]  addr=0x02028A54 size=0x8C  category=unknown
@   - Contains a loop
@   - Calls: sub_02028AF8, sub_02028AE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028A54:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02028A54 f8432de9
    ldr      r1, [r0, #4]             @ 02028A58 041090e5
    mov      ip, #0                   @ 02028A5C 00c0a0e3
    add      r1, r1, r0               @ 02028A60 001081e0
    str      r1, [r0, #4]             @ 02028A64 041080e5
    ldr      r1, [r0, #8]             @ 02028A68 081090e5
    add      r1, r1, r0               @ 02028A6C 001081e0
    str      r1, [r0, #8]             @ 02028A70 081080e5
    ldr      r1, [r0, #0xc]           @ 02028A74 0c1090e5
    add      r6, r1, r0               @ 02028A78 006081e0
    str      r6, [r0, #0xc]           @ 02028A7C 0c6080e5
    ldrh     r1, [r0]                 @ 02028A80 b010d0e1
    ldmib    r0, {r4, r5}             @ 02028A84 300090e9
    cmp      r1, #0                   @ 02028A88 000051e3
    bls      sub_02028AF8             @ 02028A8C 1900009a
    mov      r1, ip                   @ 02028A90 0c10a0e1
loc_02028A94:
    add      r2, r4, ip, lsl #4       @ 02028A94 0c2284e0
    ldr      r7, [r2, #0xc]           @ 02028A98 0c7092e5
    lsl      r3, ip, #4               @ 02028A9C 0c32a0e1
    add      r7, r5, r7               @ 02028AA0 077085e0
    str      r7, [r2, #0xc]           @ 02028AA4 0c7082e5
    ldrh     r7, [r4, r3]             @ 02028AA8 b37094e1
    mov      lr, r1                   @ 02028AAC 01e0a0e1
    cmp      r7, #0                   @ 02028AB0 000057e3
    bls      sub_02028AE0             @ 02028AB4 0900009a
loc_02028AB8:
    ldr      sb, [r2, #0xc]           @ 02028AB8 0c9092e5
    add      r7, lr, #1               @ 02028ABC 01708ee2
    ldr      r8, [sb, lr, lsl #3]     @ 02028AC0 8e8199e7
    lsl      r7, r7, #0x10            @ 02028AC4 0778a0e1
    add      r8, r6, r8               @ 02028AC8 088086e0
    str      r8, [sb, lr, lsl #3]     @ 02028ACC 8e8189e7
    ldrh     r8, [r4, r3]             @ 02028AD0 b38094e1
    lsr      lr, r7, #0x10            @ 02028AD4 27e8a0e1
    cmp      r8, r7, lsr #16          @ 02028AD8 270858e1
    bhi      loc_02028AB8             @ 02028ADC f5ffff8a

@ ======================================================================
@ sub_02028AE0  [arm]  addr=0x02028AE0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028AE0:
    .arm
    ldrh     r3, [r0]                 @ 02028AE0 b030d0e1
    add      r2, ip, #1               @ 02028AE4 01208ce2
    lsl      r2, r2, #0x10            @ 02028AE8 0228a0e1
    cmp      r3, r2, lsr #16          @ 02028AEC 220853e1
    lsr      ip, r2, #0x10            @ 02028AF0 22c8a0e1
    bhi      loc_02028A94             @ 02028AF4 e6ffff8a

@ ======================================================================
@ sub_02028AF8  [arm]  addr=0x02028AF8 size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028AF8:
    .arm
    ldr      r1, [r0, #0x14]          @ 02028AF8 141090e5
    cmp      r1, #0                   @ 02028AFC 000051e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02028B00 f883bd08
    add      r2, r1, r0               @ 02028B04 002081e0
    str      r2, [r0, #0x14]          @ 02028B08 142080e5
    add      r4, r2, #8               @ 02028B0C 084082e2
    ldr      r1, [r4, #4]             @ 02028B10 041094e5
    mov      r0, #0                   @ 02028B14 0000a0e3
    add      r1, r1, r4               @ 02028B18 041081e0
    str      r1, [r4, #4]             @ 02028B1C 041084e5
    ldrh     r1, [r2, #8]             @ 02028B20 b810d2e1
    cmp      r1, #0                   @ 02028B24 000051e3
    popls    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02028B28 f883bd98
    mov      r3, r0                   @ 02028B2C 0030a0e1
    mov      r7, r0                   @ 02028B30 0070a0e1

@ ======================================================================
@ sub_02028B34  [arm]  addr=0x02028B34 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028B8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028B34:
    .arm
    ldr      r6, [r4, #4]             @ 02028B34 046094e5
    mov      r1, r7                   @ 02028B38 0710a0e1
    add      r2, r6, r3               @ 02028B3C 032086e0
    ldr      r5, [r2, #4]             @ 02028B40 045092e5
    add      r5, r5, r4               @ 02028B44 045085e0
    str      r5, [r2, #4]             @ 02028B48 045082e5
    ldr      r5, [r2, #8]             @ 02028B4C 085092e5
    add      r5, r5, r4               @ 02028B50 045085e0
    str      r5, [r2, #8]             @ 02028B54 085082e5
    ldrh     r5, [r6, r3]             @ 02028B58 b35096e1
    cmp      r5, #0                   @ 02028B5C 000055e3
    bls      sub_02028B8C             @ 02028B60 0900009a
    mov      r8, r7                   @ 02028B64 0780a0e1

@ ======================================================================
@ sub_02028B68  [arm]  addr=0x02028B68 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028B68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028B68:
    .arm
    ldr      r6, [r2, #8]             @ 02028B68 086092e5
    add      r1, r1, #1               @ 02028B6C 011081e2
    ldr      r5, [r6, r8]             @ 02028B70 085096e7
    add      r5, r5, r4               @ 02028B74 045085e0
    str      r5, [r6, r8]             @ 02028B78 085086e7
    ldrh     r5, [r2]                 @ 02028B7C b050d2e1
    add      r8, r8, #4               @ 02028B80 048088e2
    cmp      r1, r5                   @ 02028B84 050051e1
    blo      sub_02028B68             @ 02028B88 f6ffff3a

@ ======================================================================
@ sub_02028B8C  [arm]  addr=0x02028B8C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028B34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028B8C:
    .arm
    ldrh     r1, [r4]                 @ 02028B8C b010d4e1
    add      r0, r0, #1               @ 02028B90 010080e2
    add      r3, r3, #0xc             @ 02028B94 0c3083e2
    cmp      r0, r1                   @ 02028B98 010050e1
    blo      sub_02028B34             @ 02028B9C e4ffff3a
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02028BA0 f883bde8

@ ======================================================================
@ sub_02028BA4  [arm]  addr=0x02028BA4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02028BA4:
    .arm
    ldrh     r2, [r0]                 @ 02028BA4 b020d0e1
    cmp      r2, r1                   @ 02028BA8 010052e1
    ldrhi    r0, [r0, #4]             @ 02028BAC 04009085
    addhi    r0, r0, r1, lsl #4       @ 02028BB0 01028080
    movls    r0, #0                   @ 02028BB4 0000a093
    bx       lr                       @ 02028BB8 1eff2fe1

@ ======================================================================
@ sub_02028BBC  [arm]  addr=0x02028BBC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028BBC:
    .arm
    ldrh     r1, [r0, #2]             @ 02028BBC b210d0e1
    tst      r1, #1                   @ 02028BC0 010011e3
    ldrh     r1, [r0]                 @ 02028BC4 b010d0e1
    ldrne    r0, [r0, #4]             @ 02028BC8 04009015
    addne    r0, r0, r1, lsl #4       @ 02028BCC 01028010
    ldreq    r0, [r0, #4]             @ 02028BD0 04009005
    addeq    r0, r0, r1, lsl #3       @ 02028BD4 81018000
    bx       lr                       @ 02028BD8 1eff2fe1

@ ======================================================================
@ thunk_02028BDC  [arm]  addr=0x02028BDC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02028BDC:
    .arm
    ldr      ip, [pc, #4]             @ 02028BDC 04c09fe5 | ptr 0x02028E98
    add      r0, r0, #8               @ 02028BE0 080080e2
    bx       ip                       @ 02028BE4 1cff2fe1
    .word    0x02028E98          @ 02028BE8

@ ======================================================================
@ sub_02028BEC  [arm]  addr=0x02028BEC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028C50
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028BEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02028BEC 38402de9
    mov      r5, r1                   @ 02028BF0 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028BF4 28109fe5
    bl       sub_02028E50             @ 02028BF8 940000eb
    movs     r4, r0                   @ 02028BFC 0040b0e1
    moveq    r0, #0                   @ 02028C00 0000a003
    streq    r0, [r5]                 @ 02028C04 00008505
    popeq    {r3, r4, r5, pc}         @ 02028C08 3880bd08
    add      r0, r4, #8               @ 02028C0C 080084e2
    bl       sub_02028C50             @ 02028C10 0e0000eb
    add      r0, r4, #8               @ 02028C14 080084e2
    str      r0, [r5]                 @ 02028C18 000085e5
    mov      r0, #1                   @ 02028C1C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028C20 3880bde8
    .word    0x4345424B          @ 02028C24

@ ======================================================================
@ sub_02028C28  [arm]  addr=0x02028C28 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02028C28:
    .arm
    ldrh     r2, [r0]                 @ 02028C28 b020d0e1
    cmp      r1, r2                   @ 02028C2C 020051e1
    movhs    r0, #0                   @ 02028C30 0000a023
    bxhs     lr                       @ 02028C34 1eff2f21
    ldrh     r2, [r0, #2]             @ 02028C38 b220d0e1
    ldr      r0, [r0, #4]             @ 02028C3C 040090e5
    tst      r2, #1                   @ 02028C40 010012e3
    addne    r0, r0, r1, lsl #4       @ 02028C44 01028010
    addeq    r0, r0, r1, lsl #3       @ 02028C48 81018000
    bx       lr                       @ 02028C4C 1eff2fe1

@ ======================================================================
@ sub_02028C50  [arm]  addr=0x02028C50 size=0x5C  category=unknown
@   - Contains a loop
@   - Calls: sub_02028BBC, sub_02028CAC, sub_02028C28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028C50:
    .arm
    push     {r4, r5, r6, lr}         @ 02028C50 70402de9
    mov      r5, r0                   @ 02028C54 0050a0e1
    ldr      r1, [r5, #4]             @ 02028C58 041095e5
    add      r1, r1, r5               @ 02028C5C 051081e0
    str      r1, [r5, #4]             @ 02028C60 041085e5
    bl       sub_02028BBC             @ 02028C64 d4ffffeb
    ldrh     r1, [r5]                 @ 02028C68 b010d5e1
    mov      r4, r0                   @ 02028C6C 0040a0e1
    mov      r6, #0                   @ 02028C70 0060a0e3
    cmp      r1, #0                   @ 02028C74 000051e3
    bls      sub_02028CAC             @ 02028C78 0b00009a
loc_02028C7C:
    mov      r0, r5                   @ 02028C7C 0500a0e1
    mov      r1, r6                   @ 02028C80 0610a0e1
    bl       sub_02028C28             @ 02028C84 e7ffffeb
    ldr      r2, [r0, #4]             @ 02028C88 042090e5
    add      r1, r6, #1               @ 02028C8C 011086e2
    add      r2, r2, r4               @ 02028C90 042082e0
    str      r2, [r0, #4]             @ 02028C94 042080e5
    lsl      r0, r1, #0x10            @ 02028C98 0108a0e1
    ldrh     r1, [r5]                 @ 02028C9C b010d5e1
    lsr      r6, r0, #0x10            @ 02028CA0 2068a0e1
    cmp      r1, r0, lsr #16          @ 02028CA4 200851e1
    bhi      loc_02028C7C             @ 02028CA8 f3ffff8a

@ ======================================================================
@ sub_02028CAC  [arm]  addr=0x02028CAC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02028BDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028CAC:
    .arm
    ldr      r0, [r5, #0xc]           @ 02028CAC 0c0095e5
    cmp      r0, #0                   @ 02028CB0 000050e3
    beq      loc_02028CD0             @ 02028CB4 0500000a
    add      r1, r0, r5               @ 02028CB8 051080e0
    str      r1, [r5, #0xc]           @ 02028CBC 0c1085e5
    ldr      r0, [r1, #4]             @ 02028CC0 040091e5
    add      r0, r0, r1               @ 02028CC4 010080e0
    str      r0, [r1, #4]             @ 02028CC8 040081e5
    str      r1, [r5, #0xc]           @ 02028CCC 0c1085e5
loc_02028CD0:
    ldr      r0, [r5, #0x14]          @ 02028CD0 140095e5
    cmp      r0, #0                   @ 02028CD4 000050e3
    popeq    {r4, r5, r6, pc}         @ 02028CD8 7080bd08
    add      r0, r0, r5               @ 02028CDC 050080e0
    str      r0, [r5, #0x14]          @ 02028CE0 140085e5
    bl       thunk_02028BDC           @ 02028CE4 bcffffeb
    pop      {r4, r5, r6, pc}         @ 02028CE8 7080bde8

@ ======================================================================
@ sub_02028CEC  [arm]  addr=0x02028CEC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028D28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028CEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02028CEC 38402de9
    mov      r5, r1                   @ 02028CF0 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028CF4 28109fe5
    bl       sub_02028E50             @ 02028CF8 540000eb
    movs     r4, r0                   @ 02028CFC 0040b0e1
    moveq    r0, #0                   @ 02028D00 0000a003
    streq    r0, [r5]                 @ 02028D04 00008505
    popeq    {r3, r4, r5, pc}         @ 02028D08 3880bd08
    add      r0, r4, #8               @ 02028D0C 080084e2
    bl       sub_02028D28             @ 02028D10 040000eb
    add      r0, r4, #8               @ 02028D14 080084e2
    str      r0, [r5]                 @ 02028D18 000085e5
    mov      r0, #1                   @ 02028D1C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028D20 3880bde8
    .word    0x43484152          @ 02028D24

@ ======================================================================
@ sub_02028D28  [arm]  addr=0x02028D28 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028D28:
    .arm
    ldr      r1, [r0, #0x14]          @ 02028D28 141090e5
    add      r1, r1, r0               @ 02028D2C 001081e0
    str      r1, [r0, #0x14]          @ 02028D30 141080e5
    bx       lr                       @ 02028D34 1eff2fe1

@ ======================================================================
@ sub_02028D38  [arm]  addr=0x02028D38 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028D74
@   - Called from 4 known site(s)
@ ======================================================================
sub_02028D38:
    .arm
    push     {r3, r4, r5, lr}         @ 02028D38 38402de9
    mov      r5, r1                   @ 02028D3C 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028D40 28109fe5
    bl       sub_02028E50             @ 02028D44 410000eb
    movs     r4, r0                   @ 02028D48 0040b0e1
    moveq    r0, #0                   @ 02028D4C 0000a003
    streq    r0, [r5]                 @ 02028D50 00008505
    popeq    {r3, r4, r5, pc}         @ 02028D54 3880bd08
    add      r0, r4, #8               @ 02028D58 080084e2
    bl       sub_02028D74             @ 02028D5C 040000eb
    add      r0, r4, #8               @ 02028D60 080084e2
    str      r0, [r5]                 @ 02028D64 000085e5
    mov      r0, #1                   @ 02028D68 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028D6C 3880bde8
    .word    0x43484152          @ 02028D70

@ ======================================================================
@ sub_02028D74  [arm]  addr=0x02028D74 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028D74:
    .arm
    ldr      r1, [r0, #0x14]          @ 02028D74 141090e5
    add      r1, r1, r0               @ 02028D78 001081e0
    str      r1, [r0, #0x14]          @ 02028D7C 141080e5
    bx       lr                       @ 02028D80 1eff2fe1

@ ======================================================================
@ sub_02028D84  [arm]  addr=0x02028D84 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028E0C
@   - Called from 4 known site(s)
@ ======================================================================
sub_02028D84:
    .arm
    push     {r3, r4, r5, lr}         @ 02028D84 38402de9
    mov      r5, r1                   @ 02028D88 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028D8C 28109fe5
    bl       sub_02028E50             @ 02028D90 2e0000eb
    movs     r4, r0                   @ 02028D94 0040b0e1
    moveq    r0, #0                   @ 02028D98 0000a003
    streq    r0, [r5]                 @ 02028D9C 00008505
    popeq    {r3, r4, r5, pc}         @ 02028DA0 3880bd08
    add      r0, r4, #8               @ 02028DA4 080084e2
    bl       sub_02028E0C             @ 02028DA8 170000eb
    add      r0, r4, #8               @ 02028DAC 080084e2
    str      r0, [r5]                 @ 02028DB0 000085e5
    mov      r0, #1                   @ 02028DB4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028DB8 3880bde8
    .word    0x504C5454          @ 02028DBC

@ ======================================================================
@ sub_02028DC0  [arm]  addr=0x02028DC0 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50, sub_02028DFC
@   - Called from 4 known site(s)
@ ======================================================================
sub_02028DC0:
    .arm
    push     {r3, r4, r5, lr}         @ 02028DC0 38402de9
    mov      r5, r1                   @ 02028DC4 0150a0e1
    ldr      r1, [pc, #0x28]          @ 02028DC8 28109fe5
    bl       sub_02028E50             @ 02028DCC 1f0000eb
    movs     r4, r0                   @ 02028DD0 0040b0e1
    moveq    r0, #0                   @ 02028DD4 0000a003
    streq    r0, [r5]                 @ 02028DD8 00008505
    popeq    {r3, r4, r5, pc}         @ 02028DDC 3880bd08
    add      r0, r4, #8               @ 02028DE0 080084e2
    bl       sub_02028DFC             @ 02028DE4 040000eb
    add      r0, r4, #8               @ 02028DE8 080084e2
    str      r0, [r5]                 @ 02028DEC 000085e5
    mov      r0, #1                   @ 02028DF0 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02028DF4 3880bde8
    .word    0x50434D50          @ 02028DF8

@ ======================================================================
@ sub_02028DFC  [arm]  addr=0x02028DFC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028DFC:
    .arm
    ldr      r1, [r0, #4]             @ 02028DFC 041090e5
    add      r1, r1, r0               @ 02028E00 001081e0
    str      r1, [r0, #4]             @ 02028E04 041080e5
    bx       lr                       @ 02028E08 1eff2fe1

@ ======================================================================
@ sub_02028E0C  [arm]  addr=0x02028E0C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028E0C:
    .arm
    ldr      r1, [r0, #0xc]           @ 02028E0C 0c1090e5
    add      r1, r1, r0               @ 02028E10 001081e0
    str      r1, [r0, #0xc]           @ 02028E14 0c1080e5
    bx       lr                       @ 02028E18 1eff2fe1

@ ======================================================================
@ sub_02028E1C  [arm]  addr=0x02028E1C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028E50
@   - Called from 3 known site(s)
@ ======================================================================
sub_02028E1C:
    .arm
    push     {r4, lr}                 @ 02028E1C 10402de9
    mov      r4, r1                   @ 02028E20 0140a0e1
    ldr      r1, [pc, #0x20]          @ 02028E24 20109fe5
    bl       sub_02028E50             @ 02028E28 080000eb
    cmp      r0, #0                   @ 02028E2C 000050e3
    moveq    r0, #0                   @ 02028E30 0000a003
    streq    r0, [r4]                 @ 02028E34 00008405
    popeq    {r4, pc}                 @ 02028E38 1080bd08
    add      r0, r0, #8               @ 02028E3C 080080e2
    str      r0, [r4]                 @ 02028E40 000084e5
    mov      r0, #1                   @ 02028E44 0100a0e3
    pop      {r4, pc}                 @ 02028E48 1080bde8
    .word    0x5343524E          @ 02028E4C

@ ======================================================================
@ sub_02028E50  [arm]  addr=0x02028E50 size=0x40  category=unknown
@   - Contains a loop
@   - Calls: thunk_02028E90
@   - Called from 8 known site(s)
@ ======================================================================
sub_02028E50:
    .arm
    ldrh     r2, [r0, #0xc]           @ 02028E50 bc20d0e1
    ldrh     ip, [r0, #0xe]           @ 02028E54 bec0d0e1
    mov      r3, #0                   @ 02028E58 0030a0e3
    add      r0, r0, r2               @ 02028E5C 020080e0
    cmp      ip, #0                   @ 02028E60 00005ce3
    bls      thunk_02028E90           @ 02028E64 0900009a
loc_02028E68:
    ldr      r2, [r0]                 @ 02028E68 002090e5
    cmp      r2, r1                   @ 02028E6C 010052e1
    bxeq     lr                       @ 02028E70 1eff2f01
    add      r2, r3, #1               @ 02028E74 012083e2
    lsl      r2, r2, #0x10            @ 02028E78 0228a0e1
    ldr      r3, [r0, #4]             @ 02028E7C 043090e5
    cmp      ip, r2, lsr #16          @ 02028E80 22085ce1
    add      r0, r0, r3               @ 02028E84 030080e0
    lsr      r3, r2, #0x10            @ 02028E88 2238a0e1
    bhi      loc_02028E68             @ 02028E8C f5ffff8a

@ ======================================================================
@ thunk_02028E90  [arm]  addr=0x02028E90 size=0x50  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02028E90:
    .arm
    mov      r0, #0                   @ 02028E90 0000a0e3
    bx       lr                       @ 02028E94 1eff2fe1
    .word    0xE5901004          @ 02028E98
    .word    0xE3A0C000          @ 02028E9C
    .word    0xE0811000          @ 02028EA0
    .word    0xE5801004          @ 02028EA4
    .word    0xE1D010B0          @ 02028EA8
    .word    0xE3510000          @ 02028EAC
    .word    0x912FFF1E          @ 02028EB0
    .word    0xE5903004          @ 02028EB4
    .word    0xE28C1001          @ 02028EB8
    .word    0xE793210C          @ 02028EBC
    .word    0xE1A01801          @ 02028EC0
    .word    0xE0802002          @ 02028EC4
    .word    0xE783210C          @ 02028EC8
    .word    0xE1D020B0          @ 02028ECC
    .word    0xE1A0C821          @ 02028ED0
    .word    0xE1520821          @ 02028ED4
    .word    0x8AFFFFF5          @ 02028ED8
    .word    0xE12FFF1E          @ 02028EDC

@ ======================================================================
@ gx3d_02028EE0  [arm]  addr=0x02028EE0 size=0xC8  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: gx3d_02001B88, gx3d_02001BEC
@   - Called from 2 known site(s)
@ ======================================================================
gx3d_02028EE0:
    .arm
    push     {r3, r4, r5, lr}         @ 02028EE0 38402de9
    sub      sp, sp, #0x38            @ 02028EE4 38d04de2
    ldr      r2, [pc, #0xa0]          @ 02028EE8 a0209fe5
    ldr      r1, [pc, #0xa0]          @ 02028EEC a0109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r2, #6               @ 02028EF0 0203a0e1
    str      r2, [r1]                 @ 02028EF4 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [sp]                 @ 02028EF8 00008de5
    mov      r1, #0x400000            @ 02028EFC 0115a0e3
    str      r1, [sp, #4]             @ 02028F00 04108de5
    mov      r0, #0                   @ 02028F04 0000a0e3
    str      r1, [sp, #8]             @ 02028F08 08108de5
    mov      r1, #1                   @ 02028F0C 0110a0e3
    str      r1, [sp, #0xc]           @ 02028F10 0c108de5
    mov      r2, r0                   @ 02028F14 0020a0e1
    mov      r1, #0xc0000             @ 02028F18 0317a0e3
    mov      r3, #0x100000            @ 02028F1C 0136a0e3
    str      r0, [sp, #0x10]          @ 02028F20 10008de5
    bl       gx3d_02001B88            @ 02028F24 1763ffeb
    ldr      r1, [pc, #0x68]          @ 02028F28 68109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r5, #0                   @ 02028F2C 0050a0e3
    ldr      r0, [pc, #0x64]          @ 02028F30 64009fe5 | ptr 0x0211BF5C
    str      r5, [r1]                 @ 02028F34 005081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      r4, sp, #0x2c            @ 02028F38 2c408de2
    ldr      ip, [pc, #0x5c]          @ 02028F3C 5cc09fe5 | ptr 0x0211BF68
    add      lr, sp, #0x20            @ 02028F40 20e08de2
    ldm      r0, {r0, r1, r2}         @ 02028F44 070090e8
    stm      lr, {r0, r1, r2}         @ 02028F48 07008ee8
    add      r3, sp, #0x14            @ 02028F4C 14308de2
    ldm      ip, {r0, r1, r2}         @ 02028F50 07009ce8
    stm      r3, {r0, r1, r2}         @ 02028F54 070083e8
    mov      r2, r3                   @ 02028F58 0320a0e1
    str      r5, [r4]                 @ 02028F5C 005084e5
    str      r5, [r4, #4]             @ 02028F60 045084e5
    str      r5, [r4, #8]             @ 02028F64 085084e5
    mov      r0, r4                   @ 02028F68 0400a0e1
    mov      r1, lr                   @ 02028F6C 0e10a0e1
    mov      r3, #1                   @ 02028F70 0130a0e3
    str      r5, [sp]                 @ 02028F74 00508de5
    bl       gx3d_02001BEC            @ 02028F78 1b63ffeb
    ldr      r0, [pc, #0x20]          @ 02028F7C 20009fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r1, #1                   @ 02028F80 0110a0e3
    str      r1, [r0]                 @ 02028F84 001080e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      sp, sp, #0x38            @ 02028F88 38d08de2
    pop      {r3, r4, r5, pc}         @ 02028F8C 3880bde8
    .word    0xBFFF0000          @ 02028F90
    .word    0x04000580          @ 02028F94 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x0400044C          @ 02028F98 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x0211BF5C          @ 02028F9C
    .word    0x0211BF68          @ 02028FA0
    .word    0x04000440          @ 02028FA4 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

