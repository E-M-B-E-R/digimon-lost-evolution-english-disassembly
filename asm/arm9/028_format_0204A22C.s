@ FILE 028_format_0204A22C.s  addr=0x0204A22C-0x0204B49C  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ thunk_0204A22C  [arm]  addr=0x0204A22C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0204A22C:
    .arm
    ldr      ip, [pc]                 @ 0204A22C 00c09fe5 | func pointer
    bx       ip                       @ 0204A230 1cff2fe1
    .word    0x02049E0C          @ 0204A234 | func pointer -> format_02049E0C

@ ======================================================================
@ sub_0204A238  [arm]  addr=0x0204A238 size=0x220  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0201C338
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A238:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0204A238 f0412de9
    mov      r8, r0                   @ 0204A23C 0080a0e1
    ldr      r2, [r8, #0x9c]          @ 0204A240 9c2098e5
    mov      r0, #4                   @ 0204A244 0400a0e3
    str      r0, [r8, #0x88]          @ 0204A248 880088e5
    cmp      r2, #0                   @ 0204A24C 000052e3
    ldrne    r0, [r8, #0xac]          @ 0204A250 ac009815
    mov      r1, #6                   @ 0204A254 0610a0e3
    cmpne    r0, #0                   @ 0204A258 00005013
    ldrne    r0, [r8, #0xbc]          @ 0204A25C bc009815
    mov      r5, #1                   @ 0204A260 0150a0e3
    cmpne    r0, #0                   @ 0204A264 00005013
    mov      r4, #0                   @ 0204A268 0040a0e3
    str      r1, [r8, #0x8c]          @ 0204A26C 8c1088e5
    str      r5, [r8, #0xd4]          @ 0204A270 d45088e5
    moveq    r0, #0                   @ 0204A274 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0204A278 f081bd08
    ldr      r6, [r8, #0x84]          @ 0204A27C 846098e5
    cmp      r6, #0                   @ 0204A280 000056e3
    ldreq    r0, [r8, #0x80]          @ 0204A284 80009805
    cmpeq    r0, #0                   @ 0204A288 00005003
    ldreq    r0, [r8, #0x94]          @ 0204A28C 94009805
    cmpeq    r2, r0                   @ 0204A290 00005201
    streq    r4, [r8, #0x8c]          @ 0204A294 8c408805
    beq      loc_0204A3C0             @ 0204A298 4800000a
    ldr      r0, [r8, #0x94]          @ 0204A29C 940098e5
    cmp      r2, r0                   @ 0204A2A0 000052e1
    streq    r5, [r8, #0x8c]          @ 0204A2A4 8c508805
    beq      loc_0204A3C0             @ 0204A2A8 4400000a
    ldr      r7, [r8, #0x80]          @ 0204A2AC 807098e5
    cmp      r7, #0                   @ 0204A2B0 000057e3
    cmpeq    r6, #0                   @ 0204A2B4 00005603
    bne      loc_0204A2E0             @ 0204A2B8 0800001a
    ldrh     r1, [r8, #0xc0]          @ 0204A2BC b01cd8e1
    ldrh     r0, [r8, #0xb0]          @ 0204A2C0 b00bd8e1
    sub      r0, r1, r0               @ 0204A2C4 000041e0
    bl       thunk_0201C338           @ 0204A2C8 1a48ffeb
    cmp      r0, #1                   @ 0204A2CC 010050e3
    movge    r0, #5                   @ 0204A2D0 0500a0a3
    strge    r0, [r8, #0x8c]          @ 0204A2D4 8c0088a5
    strge    r4, [r8, #0x88]          @ 0204A2D8 884088a5
    bge      loc_0204A3C0             @ 0204A2DC 370000aa
loc_0204A2E0:
    cmp      r7, #0                   @ 0204A2E0 000057e3
    beq      loc_0204A318             @ 0204A2E4 0b00000a
    cmp      r6, #0                   @ 0204A2E8 000056e3
    bne      loc_0204A318             @ 0204A2EC 0900001a
    ldrh     r1, [r8, #0xc0]          @ 0204A2F0 b01cd8e1
    ldrh     r0, [r8, #0xb0]          @ 0204A2F4 b00bd8e1
    sub      r0, r1, r0               @ 0204A2F8 000041e0
    bl       thunk_0201C338           @ 0204A2FC 0d48ffeb
    cmp      r0, #1                   @ 0204A300 010050e3
    movge    r1, #5                   @ 0204A304 0510a0a3
    movge    r0, #2                   @ 0204A308 0200a0a3
    strge    r1, [r8, #0x8c]          @ 0204A30C 8c1088a5
    strge    r0, [r8, #0x88]          @ 0204A310 880088a5
    bge      loc_0204A3C0             @ 0204A314 290000aa
loc_0204A318:
    cmp      r7, #0                   @ 0204A318 000057e3
    bne      loc_0204A350             @ 0204A31C 0b00001a
    cmp      r6, #0                   @ 0204A320 000056e3
    beq      loc_0204A350             @ 0204A324 0900000a
    ldrh     r1, [r8, #0xc0]          @ 0204A328 b01cd8e1
    ldrh     r0, [r8, #0xb0]          @ 0204A32C b00bd8e1
    sub      r0, r1, r0               @ 0204A330 000041e0
    bl       thunk_0201C338           @ 0204A334 ff47ffeb
    cmp      r0, #1                   @ 0204A338 010050e3
    movge    r1, #5                   @ 0204A33C 0510a0a3
    movge    r0, #3                   @ 0204A340 0300a0a3
    strge    r1, [r8, #0x8c]          @ 0204A344 8c1088a5
    strge    r0, [r8, #0x88]          @ 0204A348 880088a5
    bge      loc_0204A3C0             @ 0204A34C 1b0000aa
loc_0204A350:
    cmp      r7, #0                   @ 0204A350 000057e3
    cmpne    r6, #0                   @ 0204A354 00005613
    beq      loc_0204A380             @ 0204A358 0800000a
    ldrh     r1, [r8, #0xc0]          @ 0204A35C b01cd8e1
    ldrh     r0, [r8, #0xb0]          @ 0204A360 b00bd8e1
    sub      r0, r1, r0               @ 0204A364 000041e0
    bl       thunk_0201C338           @ 0204A368 f247ffeb
    cmp      r0, #1                   @ 0204A36C 010050e3
    movge    r0, #5                   @ 0204A370 0500a0a3
    strge    r0, [r8, #0x8c]          @ 0204A374 8c0088a5
    strge    r5, [r8, #0x88]          @ 0204A378 885088a5
    bge      loc_0204A3C0             @ 0204A37C 0f0000aa
loc_0204A380:
    cmp      r6, #0                   @ 0204A380 000056e3
    movne    r0, #4                   @ 0204A384 0400a013
    strne    r0, [r8, #0x8c]          @ 0204A388 8c008815
    bne      loc_0204A3C0             @ 0204A38C 0b00001a
    cmp      r7, #0                   @ 0204A390 000057e3
    beq      loc_0204A3A8             @ 0204A394 0300000a
    cmp      r6, #0                   @ 0204A398 000056e3
    moveq    r0, #3                   @ 0204A39C 0300a003
    streq    r0, [r8, #0x8c]          @ 0204A3A0 8c008805
    beq      loc_0204A3C0             @ 0204A3A4 0500000a
loc_0204A3A8:
    cmp      r7, #0                   @ 0204A3A8 000057e3
    cmpeq    r6, #0                   @ 0204A3AC 00005603
    moveq    r0, #2                   @ 0204A3B0 0200a003
    streq    r0, [r8, #0x8c]          @ 0204A3B4 8c008805
    movne    r0, #6                   @ 0204A3B8 0600a013
    strne    r0, [r8, #0x8c]          @ 0204A3BC 8c008815
loc_0204A3C0:
    ldrh     r3, [r8, #0x98]          @ 0204A3C0 b839d8e1
    ldrh     r2, [r8, #0xa0]          @ 0204A3C4 b02ad8e1
    cmp      r2, r3                   @ 0204A3C8 030052e1
    ldrheq   r1, [r8, #0xb0]          @ 0204A3CC b01bd801
    ldrheq   r0, [r8, #0xa8]          @ 0204A3D0 b80ad801
    cmpeq    r1, r0                   @ 0204A3D4 00005101
    ldrheq   r1, [r8, #0xc0]          @ 0204A3D8 b01cd801
    ldrheq   r0, [r8, #0xb8]          @ 0204A3DC b80bd801
    cmpeq    r1, r0                   @ 0204A3E0 00005101
    streq    r5, [r8, #0x90]          @ 0204A3E4 90508805
    beq      loc_0204A43C             @ 0204A3E8 1300000a
    ldrh     r1, [r8, #0xb0]          @ 0204A3EC b01bd8e1
    cmp      r2, r1                   @ 0204A3F0 010052e1
    ldrheq   r0, [r8, #0xc0]          @ 0204A3F4 b00cd801
    cmpeq    r1, r0                   @ 0204A3F8 00005101
    moveq    r0, #2                   @ 0204A3FC 0200a003
    streq    r0, [r8, #0x90]          @ 0204A400 90008805
    beq      loc_0204A43C             @ 0204A404 0c00000a
    cmp      r2, r3                   @ 0204A408 030052e1
    ldrheq   r0, [r8, #0xc0]          @ 0204A40C b00cd801
    subeq    r0, r0, r1               @ 0204A410 01004000
    cmpeq    r0, #1                   @ 0204A414 01005003
    moveq    r0, #4                   @ 0204A418 0400a003
    streq    r0, [r8, #0x90]          @ 0204A41C 90008805
    beq      loc_0204A43C             @ 0204A420 0500000a
    ldrh     r0, [r8, #0xc0]          @ 0204A424 b00cd8e1
    sub      r0, r0, r1               @ 0204A428 010040e0
    cmp      r0, #1                   @ 0204A42C 010050e3
    moveq    r0, #3                   @ 0204A430 0300a003
    streq    r0, [r8, #0x90]          @ 0204A434 90008805
    strne    r4, [r8, #0x90]          @ 0204A438 90408815
loc_0204A43C:
    ldrh     r1, [r8, #0xd0]          @ 0204A43C b01dd8e1
    cmp      r1, #0                   @ 0204A440 000051e3
    ldrhne   r0, [r8, #0xa0]          @ 0204A444 b00ad811
    cmpne    r0, r1                   @ 0204A448 01005011
    strne    r4, [r8, #0xd4]          @ 0204A44C d4408815
    mov      r0, #1                   @ 0204A450 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0204A454 f081bde8

@ ======================================================================
@ sub_0204A458  [arm]  addr=0x0204A458 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0, sub_0204A4B0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204A458:
    .arm
    push     {r4, r5, r6, lr}         @ 0204A458 70402de9
    ldr      r4, [pc, #0x54]          @ 0204A45C 54409fe5
    mov      r6, r0                   @ 0204A460 0060a0e1
    ldr      r0, [r4]                 @ 0204A464 000094e5
    cmp      r0, #0                   @ 0204A468 000050e3
    moveq    r0, #0                   @ 0204A46C 0000a003
    popeq    {r4, r5, r6, pc}         @ 0204A470 7080bd08
    mov      r5, #0                   @ 0204A474 0050a0e3
    bl       thunk_02033BF0           @ 0204A478 dca5ffeb
    cmp      r0, #0                   @ 0204A47C 000050e3
    ble      sub_0204A4B0             @ 0204A480 0a0000da

@ ======================================================================
@ sub_0204A484  [arm]  addr=0x0204A484 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, thunk_02033BF0, sub_0204A484
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A484:
    .arm
    ldr      r0, [r4]                 @ 0204A484 000094e5
    mov      r1, r5                   @ 0204A488 0510a0e1
    bl       sub_02033BF8             @ 0204A48C d9a5ffeb
    ldr      r1, [r0, #8]             @ 0204A490 081090e5
    cmp      r1, r6                   @ 0204A494 060051e1
    popeq    {r4, r5, r6, pc}         @ 0204A498 7080bd08
    ldr      r0, [r4]                 @ 0204A49C 000094e5
    add      r5, r5, #1               @ 0204A4A0 015085e2
    bl       thunk_02033BF0           @ 0204A4A4 d1a5ffeb
    cmp      r5, r0                   @ 0204A4A8 000055e1
    blt      sub_0204A484             @ 0204A4AC f4ffffba

@ ======================================================================
@ sub_0204A4B0  [arm]  addr=0x0204A4B0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A4B0:
    .arm
    mov      r0, #0                   @ 0204A4B0 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0204A4B4 7080bde8
    .word    0x02164AD8          @ 0204A4B8

@ ======================================================================
@ sub_0204A4BC  [arm]  addr=0x0204A4BC size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033B54, sub_02033C24, thunk_02033BF0, sub_02033BF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A4BC:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0204A4BC 78402de9
    sub      sp, sp, #0x54            @ 0204A4C0 54d04de2
    mov      r0, #0                   @ 0204A4C4 0000a0e3
    add      r5, sp, #0               @ 0204A4C8 00508de2
    mov      r1, r0                   @ 0204A4CC 0010a0e1
    mov      r2, r0                   @ 0204A4D0 0020a0e1
    mov      r3, r0                   @ 0204A4D4 0030a0e1
    stm      r5!, {r0, r1, r2, r3}    @ 0204A4D8 0f00a5e8
    stm      r5!, {r0, r1, r2, r3}    @ 0204A4DC 0f00a5e8
    stm      r5!, {r0, r1, r2, r3}    @ 0204A4E0 0f00a5e8
    stm      r5!, {r0, r1, r2, r3}    @ 0204A4E4 0f00a5e8
    stm      r5!, {r0, r1, r2, r3}    @ 0204A4E8 0f00a5e8
    ldr      r4, [pc, #0x54]          @ 0204A4EC 54409fe5
    str      r0, [r5]                 @ 0204A4F0 000085e5
    ldr      r0, [r4]                 @ 0204A4F4 000094e5
    mov      r6, r0                   @ 0204A4F8 0060a0e1
    mov      r5, r0                   @ 0204A4FC 0050a0e1
    cmp      r0, #0                   @ 0204A500 000050e3
    bne      loc_0204A520             @ 0204A504 0500001a
    mov      r0, #0x54                @ 0204A508 5400a0e3
    mov      r1, #4                   @ 0204A50C 0410a0e3
    bl       sub_02033B54             @ 0204A510 8fa5ffeb
    mov      r5, r0                   @ 0204A514 0050a0e1
    mov      r6, r5                   @ 0204A518 0560a0e1
    str      r5, [r4]                 @ 0204A51C 005084e5
loc_0204A520:
    add      r1, sp, #0               @ 0204A520 00108de2
    bl       sub_02033C24             @ 0204A524 bea5ffeb
    mov      r0, r6                   @ 0204A528 0600a0e1
    bl       thunk_02033BF0           @ 0204A52C afa5ffeb
    mov      r1, r0                   @ 0204A530 0010a0e1
    mov      r0, r5                   @ 0204A534 0500a0e1
    sub      r1, r1, #1               @ 0204A538 011041e2
    bl       sub_02033BF8             @ 0204A53C ada5ffeb
    add      sp, sp, #0x54            @ 0204A540 54d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204A544 7880bde8
    .word    0x02164AD8          @ 0204A548

@ ======================================================================
@ sub_0204A54C  [arm]  addr=0x0204A54C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204A54C:
    .arm
    push     {r4, r5, r6, lr}         @ 0204A54C 70402de9
    ldr      r4, [pc, #0x54]          @ 0204A550 54409fe5
    mov      r6, r0                   @ 0204A554 0060a0e1
    ldr      r0, [r4]                 @ 0204A558 000094e5
    mov      r5, #0                   @ 0204A55C 0050a0e3
    bl       thunk_02033BF0           @ 0204A560 a2a5ffeb
    cmp      r0, #0                   @ 0204A564 000050e3
    pople    {r4, r5, r6, pc}         @ 0204A568 7080bdd8

@ ======================================================================
@ sub_0204A56C  [arm]  addr=0x0204A56C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BF8, thunk_02033D14, thunk_02033BF0, sub_0204A56C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A56C:
    .arm
    ldr      r0, [r4]                 @ 0204A56C 000094e5
    mov      r1, r5                   @ 0204A570 0510a0e1
    bl       sub_02033BF8             @ 0204A574 9fa5ffeb
    cmp      r6, r0                   @ 0204A578 000056e1
    bne      loc_0204A594             @ 0204A57C 0400001a
    ldr      r0, [pc, #0x24]          @ 0204A580 24009fe5
    mov      r1, r5                   @ 0204A584 0510a0e1
    ldr      r0, [r0]                 @ 0204A588 000090e5
    bl       thunk_02033D14           @ 0204A58C e0a5ffeb
    pop      {r4, r5, r6, pc}         @ 0204A590 7080bde8
loc_0204A594:
    ldr      r0, [r4]                 @ 0204A594 000094e5
    add      r5, r5, #1               @ 0204A598 015085e2
    bl       thunk_02033BF0           @ 0204A59C 93a5ffeb
    cmp      r5, r0                   @ 0204A5A0 000055e1
    blt      sub_0204A56C             @ 0204A5A4 f0ffffba
    pop      {r4, r5, r6, pc}         @ 0204A5A8 7080bde8
    .word    0x02164AD8          @ 0204A5AC

@ ======================================================================
@ sub_0204A5B0  [arm]  addr=0x0204A5B0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BA8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204A5B0:
    .arm
    push     {r4, lr}                 @ 0204A5B0 10402de9
    ldr      r4, [pc, #0x18]          @ 0204A5B4 18409fe5
    ldr      r0, [r4]                 @ 0204A5B8 000094e5
    cmp      r0, #0                   @ 0204A5BC 000050e3
    popeq    {r4, pc}                 @ 0204A5C0 1080bd08
    bl       sub_02033BA8             @ 0204A5C4 77a5ffeb
    mov      r0, #0                   @ 0204A5C8 0000a0e3
    str      r0, [r4]                 @ 0204A5CC 000084e5
    pop      {r4, pc}                 @ 0204A5D0 1080bde8
    .word    0x02164AD8          @ 0204A5D4

@ ======================================================================
@ sub_0204A5D8  [arm]  addr=0x0204A5D8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A5D8:
    .arm
    push     {r3, lr}                 @ 0204A5D8 08402de9
    ldr      r1, [pc, #0x14]          @ 0204A5DC 14109fe5 | ptr 0x0214E324
    mov      r2, #6                   @ 0204A5E0 0620a0e3
    bl       strlen_0201C66C          @ 0204A5E4 2048ffeb
    cmp      r0, #0                   @ 0204A5E8 000050e3
    moveq    r0, #1                   @ 0204A5EC 0100a003
    movne    r0, #0                   @ 0204A5F0 0000a013
    pop      {r3, pc}                 @ 0204A5F4 0880bde8
    .word    0x0214E324          @ 0204A5F8

@ ======================================================================
@ sub_0204A5FC  [arm]  addr=0x0204A5FC size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035434
@   - Called from 5 known site(s)
@ ======================================================================
sub_0204A5FC:
    .arm
    push     {r3, lr}                 @ 0204A5FC 08402de9
    sub      sp, sp, #0x10            @ 0204A600 10d04de2
    asr      ip, r2, #8               @ 0204A604 42c4a0e1
    lsl      r2, r2, #8               @ 0204A608 0224a0e1
    str      r1, [sp, #0xc]           @ 0204A60C 0c108de5
    mov      r1, r3                   @ 0204A610 0310a0e1
    and      r3, ip, #0xff            @ 0204A614 ff300ce2
    and      r2, r2, #0xff00          @ 0204A618 ff2c02e2
    orr      r2, r3, r2               @ 0204A61C 022083e1
    mov      lr, #2                   @ 0204A620 02e0a0e3
    strh     r2, [sp, #0xa]           @ 0204A624 ba20cde1
    add      r3, sp, #8               @ 0204A628 08308de2
    strb     lr, [sp, #9]             @ 0204A62C 09e0cde5
    str      r3, [sp]                 @ 0204A630 00308de5
    mov      ip, #8                   @ 0204A634 08c0a0e3
    ldr      r2, [sp, #0x18]          @ 0204A638 18209de5
    mov      r3, #0                   @ 0204A63C 0030a0e3
    str      ip, [sp, #4]             @ 0204A640 04c08de5
    bl       sub_02035434             @ 0204A644 7aabffeb
    add      sp, sp, #0x10            @ 0204A648 10d08de2
    pop      {r3, pc}                 @ 0204A64C 0880bde8

@ ======================================================================
@ sub_0204A650  [arm]  addr=0x0204A650 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_020356E4, sub_02035764
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A650:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0204A650 f8402de9
    mov      r7, #0                   @ 0204A654 0070a0e3
    bl       sub_020356E4             @ 0204A658 21acffeb
    movs     r6, r0                   @ 0204A65C 0060b0e1
    moveq    r0, r7                   @ 0204A660 0700a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 0204A664 f880bd08
    ldr      r4, [pc, #0x40]          @ 0204A668 40409fe5
    mov      r5, r7                   @ 0204A66C 0750a0e1
loc_0204A670:
    ldr      r0, [r6, #0xc]           @ 0204A670 0c0096e5
    ldr      r0, [r0, r5, lsl #2]     @ 0204A674 050190e7
    cmp      r0, #0                   @ 0204A678 000050e3
    beq      loc_0204A6A8             @ 0204A67C 0900000a
    ldr      r1, [r0]                 @ 0204A680 001090e5
    cmp      r1, r4                   @ 0204A684 040051e1
    beq      loc_0204A6A0             @ 0204A688 0400000a
    mov      r7, r1                   @ 0204A68C 0170a0e1
    bl       sub_02035764             @ 0204A690 33acffeb
    cmp      r0, #0                   @ 0204A694 000050e3
    movne    r0, r7                   @ 0204A698 0700a011
    popne    {r3, r4, r5, r6, r7, pc} @ 0204A69C f880bd18
loc_0204A6A0:
    add      r5, r5, #1               @ 0204A6A0 015085e2
    b        loc_0204A670             @ 0204A6A4 f1ffffea
loc_0204A6A8:
    mov      r0, r7                   @ 0204A6A8 0700a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0204A6AC f880bde8
    .word    0x0100007F          @ 0204A6B0

@ ======================================================================
@ sub_0204A6B4  [arm]  addr=0x0204A6B4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035488
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204A6B4:
    .arm
    push     {r3, r4, lr}             @ 0204A6B4 18402de9
    sub      sp, sp, #0xc             @ 0204A6B8 0cd04de2
    mov      r4, #8                   @ 0204A6BC 0840a0e3
    add      r1, sp, #4               @ 0204A6C0 04108de2
    add      r2, sp, #0               @ 0204A6C4 00208de2
    str      r4, [sp]                 @ 0204A6C8 00408de5
    bl       sub_02035488             @ 0204A6CC 6dabffeb
    sub      r1, r4, #9               @ 0204A6D0 091044e2
    cmp      r0, r1                   @ 0204A6D4 010050e1
    moveq    r0, #0                   @ 0204A6D8 0000a003
    ldrhne   r0, [sp, #6]             @ 0204A6DC b600dd11
    add      sp, sp, #0xc             @ 0204A6E0 0cd08de2
    pop      {r3, r4, pc}             @ 0204A6E4 1880bde8

@ ======================================================================
@ format_0204A6E8  [arm]  addr=0x0204A6E8 size=0x194  category=format
@   - References strings: "Sending REPORT to %s:%d (result: %d)\n"
@   - Calls: strlen_0201E9F8, memcpy_0201C5C0, sub_02073C60, sub_02035E3C, sub_0204A5FC
@   - Called from 2 known site(s)
@ ======================================================================
format_0204A6E8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204A6E8 f84f2de9
    sub      sp, sp, #0x58            @ 0204A6EC 58d04de2
    ldr      r1, [pc, #0x164]         @ 0204A6F0 64119fe5 | ptr 0x0214E324
    mov      r2, #3                   @ 0204A6F4 0320a0e3
    ldrb     sb, [r1]                 @ 0204A6F8 0090d1e5
    ldrb     r8, [r1, #1]             @ 0204A6FC 0180d1e5
    add      sl, sp, #0xc             @ 0204A700 0ca08de2
    ldrb     r7, [r1, #2]             @ 0204A704 0270d1e5
    ldrb     r6, [r1, #3]             @ 0204A708 0360d1e5
    ldrb     r5, [r1, #4]             @ 0204A70C 0450d1e5
    ldrb     r3, [r1, #5]             @ 0204A710 0530d1e5
    mov      r1, #0xd                 @ 0204A714 0d10a0e3
    strb     sb, [sl]                 @ 0204A718 0090cae5
    mov      r4, r0                   @ 0204A71C 0040a0e1
    strb     r8, [sl, #1]             @ 0204A720 0180cae5
    strb     r7, [sl, #2]             @ 0204A724 0270cae5
    strb     r6, [sl, #3]             @ 0204A728 0360cae5
    strb     r5, [sl, #4]             @ 0204A72C 0450cae5
    strb     r3, [sl, #5]             @ 0204A730 0530cae5
    strb     r2, [sp, #0x12]          @ 0204A734 1220cde5
    strb     r1, [sp, #0x13]          @ 0204A738 1310cde5
    ldr      r3, [r4, #8]             @ 0204A73C 083094e5
    ldr      fp, [pc, #0x118]         @ 0204A740 18b19fe5
    lsr      r1, r3, #0x18            @ 0204A744 231ca0e1
    lsr      r0, r3, #8               @ 0204A748 2304a0e1
    lsl      r2, r3, #8               @ 0204A74C 0324a0e1
    and      r1, r1, #0xff            @ 0204A750 ff1001e2
    and      r0, r0, #0xff00          @ 0204A754 ff0c00e2
    lsl      r3, r3, #0x18            @ 0204A758 033ca0e1
    orr      r0, r1, r0               @ 0204A75C 000081e1
    and      r2, r2, #0xff0000        @ 0204A760 ff2802e2
    and      r1, r3, #0xff000000      @ 0204A764 ff1403e2
    orr      r0, r2, r0               @ 0204A768 000082e1
    orr      r0, r1, r0               @ 0204A76C 000081e1
    ldr      r1, [pc, #0xec]          @ 0204A770 ec109fe5 | ptr 0x0214E318
    str      r0, [sp, #0x14]          @ 0204A774 14008de5
    ldr      r0, [r4, #0xc]           @ 0204A778 0c0094e5
    ldrb     r8, [r1]                 @ 0204A77C 0080d1e5
    strb     r0, [sp, #0x19]          @ 0204A780 1900cde5
    ldr      r0, [r4, #0x44]          @ 0204A784 440094e5
    add      sb, sp, #0x1b            @ 0204A788 1b908de2
    cmp      r0, #0                   @ 0204A78C 000050e3
    ldr      r0, [pc, #0xd0]          @ 0204A790 d0009fe5
    ldrb     r7, [r1, #1]             @ 0204A794 0170d1e5
    ldrb     r6, [r1, #2]             @ 0204A798 0260d1e5
    ldrb     r5, [r1, #3]             @ 0204A79C 0350d1e5
    mov      sl, #1                   @ 0204A7A0 01a0a0e3
    movne    sl, #0                   @ 0204A7A4 00a0a013
    ldrb     ip, [r0]                 @ 0204A7A8 00c0d0e5
    add      lr, sp, #0x1f            @ 0204A7AC 1fe08de2
    ldrb     r3, [r0, #1]             @ 0204A7B0 0130d0e5
    ldrb     r2, [r0, #2]             @ 0204A7B4 0220d0e5
    ldrb     r1, [r0, #3]             @ 0204A7B8 0310d0e5
    mov      r0, fp                   @ 0204A7BC 0b00a0e1
    strb     sl, [sp, #0x1a]          @ 0204A7C0 1aa0cde5
    strb     r8, [sb]                 @ 0204A7C4 0080c9e5
    strb     r7, [sb, #1]             @ 0204A7C8 0170c9e5
    strb     r6, [sb, #2]             @ 0204A7CC 0260c9e5
    strb     r5, [sb, #3]             @ 0204A7D0 0350c9e5
    strb     ip, [lr]                 @ 0204A7D4 00c0cee5
    strb     r3, [lr, #1]             @ 0204A7D8 0130cee5
    strb     r2, [lr, #2]             @ 0204A7DC 0220cee5
    strb     r1, [lr, #3]             @ 0204A7E0 0310cee5
    bl       strlen_0201E9F8          @ 0204A7E4 8350ffeb
    cmp      r0, #0                   @ 0204A7E8 000050e3
    beq      loc_0204A800             @ 0204A7EC 0300000a
    add      r0, sp, #0x23            @ 0204A7F0 23008de2
    mov      r1, fp                   @ 0204A7F4 0b10a0e1
    mov      r2, #0x32                @ 0204A7F8 3220a0e3
    bl       memcpy_0201C5C0          @ 0204A7FC 6f47ffeb
loc_0204A800:
    ldr      r0, [pc, #0x64]          @ 0204A800 64009fe5
    ldr      r0, [r0]                 @ 0204A804 000090e5
    bl       sub_02073C60             @ 0204A808 14a500eb
    str      r0, [sp]                 @ 0204A80C 00008de5
    ldr      r6, [pc, #0x58]          @ 0204A810 58609fe5
    ldr      r3, [pc, #0x58]          @ 0204A814 58309fe5 | string "Sending REPORT to %s:%d (result: %d)\n"
    str      r6, [sp, #4]             @ 0204A818 04608de5
    ldrb     r5, [sp, #0x1a]          @ 0204A81C 1a50dde5
    mov      r0, #7                   @ 0204A820 0700a0e3
    mov      r1, #0                   @ 0204A824 0010a0e3
    mov      r2, #8                   @ 0204A828 0820a0e3
    str      r5, [sp, #8]             @ 0204A82C 08508de5
    bl       sub_02035E3C             @ 0204A830 81adffeb
    mov      r0, #0x49                @ 0204A834 4900a0e3
    str      r0, [sp]                 @ 0204A838 00008de5
    ldr      r1, [pc, #0x34]          @ 0204A83C 34109fe5
    ldr      r0, [r4]                 @ 0204A840 000094e5
    ldr      r1, [r1, #0x28]          @ 0204A844 281091e5
    add      r3, sp, #0xc             @ 0204A848 0c308de2
    mov      r2, r6                   @ 0204A84C 0620a0e1
    bl       sub_0204A5FC             @ 0204A850 69ffffeb
    add      sp, sp, #0x58            @ 0204A854 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204A858 f88fbde8
    .word    0x0214E324          @ 0204A85C
    .word    0x021642F0          @ 0204A860
    .word    0x0214E318          @ 0204A864
    .word    0x02164AE0          @ 0204A868
    .word    0x02164B00          @ 0204A86C
    .word    0x00006CFD          @ 0204A870
    .word    0x0214E32C          @ 0204A874 | ptr to string "Sending REPORT to %s:%d (result: %d)\n"
    .word    0x02164AD8          @ 0204A878

@ ======================================================================
@ format_0204A87C  [arm]  addr=0x0204A87C size=0xA0  category=format (inferred)
@   - Contains a loop
@   - Calls: format_0204B110, format_0204A6E8, timer_020358B4
@   - Called from 4 known site(s)
@ ======================================================================
format_0204A87C:
    .arm
    push     {r3, r4, r5, lr}         @ 0204A87C 38402de9
    mov      r4, r0                   @ 0204A880 0040a0e1
    str      r1, [r4, #0x44]          @ 0204A884 441084e5
    str      r2, [r4, #0x48]          @ 0204A888 482084e5
    cmp      r3, #0                   @ 0204A88C 000053e3
    beq      loc_0204A8B8             @ 0204A890 0800000a
    add      ip, r4, #0x4c            @ 0204A894 4cc084e2
    mov      r5, #4                   @ 0204A898 0450a0e3
loc_0204A89C:
    ldrb     r2, [r3]                 @ 0204A89C 0020d3e5
    ldrb     r0, [r3, #1]             @ 0204A8A0 0100d3e5
    add      r3, r3, #2               @ 0204A8A4 023083e2
    subs     r5, r5, #1               @ 0204A8A8 015055e2
    strb     r0, [ip, #1]             @ 0204A8AC 0100cce5
    strb     r2, [ip], #2             @ 0204A8B0 0220cce4
    bne      loc_0204A89C             @ 0204A8B4 f8ffff1a
loc_0204A8B8:
    sub      r0, r1, #1               @ 0204A8B8 010041e2
    cmp      r0, #1                   @ 0204A8BC 010050e3
    bhi      loc_0204A8F0             @ 0204A8C0 0a00008a
    ldr      r0, [r4, #0x44]          @ 0204A8C4 440094e5
    mov      ip, #3                   @ 0204A8C8 03c0a0e3
    ldr      r1, [r4, #0x48]          @ 0204A8CC 481094e5
    ldr      r3, [r4, #0x40]          @ 0204A8D0 403094e5
    ldr      r5, [r4, #0x3c]          @ 0204A8D4 3c5094e5
    add      r2, r4, #0x4c            @ 0204A8D8 4c2084e2
    str      ip, [r4, #0x10]          @ 0204A8DC 10c084e5
    blx      r5                       @ 0204A8E0 35ff2fe1
    ldr      r0, [r4, #8]             @ 0204A8E4 080094e5
    bl       format_0204B110          @ 0204A8E8 080200eb
    pop      {r3, r4, r5, pc}         @ 0204A8EC 3880bde8
loc_0204A8F0:
    mov      r0, r4                   @ 0204A8F0 0400a0e1
    bl       format_0204A6E8          @ 0204A8F4 7bffffeb
    mov      r5, #5                   @ 0204A8F8 0550a0e3
    str      r5, [r4, #0x10]          @ 0204A8FC 105084e5
    bl       timer_020358B4           @ 0204A900 ebabffeb
    add      r1, r0, #0x3e8           @ 0204A904 fa1f80e2
    mov      r0, #0                   @ 0204A908 0000a0e3
    str      r1, [r4, #0x2c]          @ 0204A90C 2c1084e5
    str      r0, [r4, #0x24]          @ 0204A910 240084e5
    str      r5, [r4, #0x28]          @ 0204A914 285084e5
    pop      {r3, r4, r5, pc}         @ 0204A918 3880bde8

@ ======================================================================
@ format_0204A91C  [arm]  addr=0x0204A91C size=0x344  category=format
@   - References strings: "Sending INIT (GP) to %s:%d...\n" | "Sending INIT (NN1) to %s:%d...\n" | "Sending INIT (NN2) to %s:%d...\n"
@   - Calls: sub_0204A650, sub_0201EA14, strlen_0201E9F8, sub_02073C60, sub_02035E3C, sub_0204A5FC, sub_0204A6B4, timer_020358B4
@   - Called from 2 known site(s)
@ ======================================================================
format_0204A91C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204A91C f8432de9
    sub      sp, sp, #0x60            @ 0204A920 60d04de2
    ldr      r2, [pc, #0x308]         @ 0204A924 08239fe5 | ptr 0x0214E324
    mov      r1, #0                   @ 0204A928 0010a0e3
    ldrb     ip, [r2]                 @ 0204A92C 00c0d2e5
    ldrb     sb, [r2, #1]             @ 0204A930 0190d2e5
    add      r6, sp, #8               @ 0204A934 08608de2
    ldrb     r8, [r2, #2]             @ 0204A938 0280d2e5
    ldrb     r4, [r2, #4]             @ 0204A93C 0440d2e5
    ldrb     r3, [r2, #5]             @ 0204A940 0530d2e5
    ldrb     r5, [r2, #3]             @ 0204A944 0350d2e5
    mov      r2, #3                   @ 0204A948 0320a0e3
    mov      r7, r0                   @ 0204A94C 0070a0e1
    strb     ip, [r6]                 @ 0204A950 00c0c6e5
    strb     sb, [r6, #1]             @ 0204A954 0190c6e5
    strb     r8, [r6, #2]             @ 0204A958 0280c6e5
    strb     r4, [r6, #4]             @ 0204A95C 0440c6e5
    strb     r3, [r6, #5]             @ 0204A960 0530c6e5
    strb     r2, [r6, #6]             @ 0204A964 0620c6e5
    strb     r1, [r6, #7]             @ 0204A968 0710c6e5
    strb     r5, [r6, #3]             @ 0204A96C 0350c6e5
    ldr      r5, [r7, #8]             @ 0204A970 085097e5
    sub      r0, r1, #1               @ 0204A974 010041e2
    lsr      r3, r5, #0x18            @ 0204A978 253ca0e1
    lsr      r2, r5, #8               @ 0204A97C 2524a0e1
    lsl      r4, r5, #8               @ 0204A980 0544a0e1
    and      r3, r3, #0xff            @ 0204A984 ff3003e2
    and      r2, r2, #0xff00          @ 0204A988 ff2c02e2
    lsl      r5, r5, #0x18            @ 0204A98C 055ca0e1
    orr      r2, r3, r2               @ 0204A990 022083e1
    and      r4, r4, #0xff0000        @ 0204A994 ff4804e2
    orr      r2, r4, r2               @ 0204A998 022084e1
    and      r3, r5, #0xff000000      @ 0204A99C ff3405e2
    orr      r2, r3, r2               @ 0204A9A0 022083e1
    str      r2, [r6, #8]             @ 0204A9A4 082086e5
    ldr      r2, [r7, #0xc]           @ 0204A9A8 0c2097e5
    mov      r4, r1                   @ 0204A9AC 0140a0e1
    strb     r2, [r6, #0xd]           @ 0204A9B0 0d20c6e5
    ldr      r2, [r7, #4]             @ 0204A9B4 042097e5
    cmp      r2, r0                   @ 0204A9B8 000052e1
    movne    r1, #1                   @ 0204A9BC 0110a013
    strb     r1, [r6, #0xe]           @ 0204A9C0 0e10c6e5
    bl       sub_0204A650             @ 0204A9C4 21ffffeb
    mov      sb, r0                   @ 0204A9C8 0090a0e1
    bl       sub_0204A650             @ 0204A9CC 1fffffeb
    mov      r8, r0                   @ 0204A9D0 0080a0e1
    bl       sub_0204A650             @ 0204A9D4 1dffffeb
    mov      r5, r0                   @ 0204A9D8 0050a0e1
    bl       sub_0204A650             @ 0204A9DC 1bffffeb
    lsl      r2, r8, #8               @ 0204A9E0 0824a0e1
    and      r3, r2, #0xff0000        @ 0204A9E4 ff3802e2
    lsr      r2, r5, #0x18            @ 0204A9E8 252ca0e1
    lsr      r0, r0, #8               @ 0204A9EC 2004a0e1
    lsl      r1, sb, #0x18            @ 0204A9F0 091ca0e1
    and      r2, r2, #0xff            @ 0204A9F4 ff2002e2
    and      r0, r0, #0xff00          @ 0204A9F8 ff0c00e2
    orr      r0, r2, r0               @ 0204A9FC 000082e1
    and      r1, r1, #0xff000000      @ 0204AA00 ff1401e2
    orr      r0, r3, r0               @ 0204AA04 000083e1
    orr      r1, r1, r0               @ 0204AA08 001081e1
    lsr      r0, r1, #0x18            @ 0204AA0C 210ca0e1
    strb     r0, [sp, #0x17]          @ 0204AA10 1700cde5
    lsr      r0, r1, #0x10            @ 0204AA14 2108a0e1
    strb     r0, [sp, #0x18]          @ 0204AA18 1800cde5
    lsr      r0, r1, #8               @ 0204AA1C 2104a0e1
    strb     r0, [sp, #0x19]          @ 0204AA20 1900cde5
    ldr      r5, [pc, #0x20c]         @ 0204AA24 0c529fe5
    strb     r1, [sp, #0x1a]          @ 0204AA28 1a10cde5
    add      r0, sp, #0x1d            @ 0204AA2C 1d008de2
    mov      r1, r5                   @ 0204AA30 0510a0e1
    strb     r4, [sp, #0x1b]          @ 0204AA34 1b40cde5
    strb     r4, [sp, #0x1c]          @ 0204AA38 1c40cde5
    bl       sub_0201EA14             @ 0204AA3C f44fffeb
    mov      r0, r5                   @ 0204AA40 0500a0e1
    bl       strlen_0201E9F8          @ 0204AA44 eb4fffeb
    ldrb     r1, [r6, #0xe]           @ 0204AA48 0e10d6e5
    add      r5, r0, #0x16            @ 0204AA4C 165080e2
    cmp      r1, #0                   @ 0204AA50 000051e3
    beq      loc_0204AAB0             @ 0204AA54 1500000a
    ldr      r0, [r7, #0x14]          @ 0204AA58 140097e5
    cmp      r0, #0                   @ 0204AA5C 000050e3
    bne      loc_0204AAB0             @ 0204AA60 1200001a
    ldr      r0, [pc, #0x1d0]         @ 0204AA64 d0019fe5
    strb     r4, [r6, #0xc]           @ 0204AA68 0c40c6e5
    ldr      r0, [r0]                 @ 0204AA6C 000090e5
    bl       sub_02073C60             @ 0204AA70 7aa400eb
    str      r0, [sp]                 @ 0204AA74 00008de5
    ldr      r8, [pc, #0x1c0]         @ 0204AA78 c0819fe5
    ldr      r3, [pc, #0x1c0]         @ 0204AA7C c0319fe5 | string "Sending INIT (GP) to %s:%d...\n"
    mov      r1, r4                   @ 0204AA80 0410a0e1
    mov      r0, #7                   @ 0204AA84 0700a0e3
    mov      r2, #8                   @ 0204AA88 0820a0e3
    str      r8, [sp, #4]             @ 0204AA8C 04808de5
    bl       sub_02035E3C             @ 0204AA90 e9acffeb
    str      r5, [sp]                 @ 0204AA94 00508de5
    ldr      r1, [pc, #0x1a8]         @ 0204AA98 a8119fe5
    ldr      r0, [r7, #4]             @ 0204AA9C 040097e5
    ldr      r1, [r1, #0x28]          @ 0204AAA0 281091e5
    mov      r2, r8                   @ 0204AAA4 0820a0e1
    mov      r3, r6                   @ 0204AAA8 0630a0e1
    bl       sub_0204A5FC             @ 0204AAAC d2feffeb
loc_0204AAB0:
    ldr      r0, [r7, #0x18]          @ 0204AAB0 180097e5
    cmp      r0, #0                   @ 0204AAB4 000050e3
    bne      loc_0204AB0C             @ 0204AAB8 1300001a
    ldr      r0, [pc, #0x178]         @ 0204AABC 78019fe5
    mov      r1, #1                   @ 0204AAC0 0110a0e3
    ldr      r0, [r0]                 @ 0204AAC4 000090e5
    strb     r1, [r6, #0xc]           @ 0204AAC8 0c10c6e5
    bl       sub_02073C60             @ 0204AACC 63a400eb
    str      r0, [sp]                 @ 0204AAD0 00008de5
    ldr      r4, [pc, #0x164]         @ 0204AAD4 64419fe5
    ldr      r3, [pc, #0x16c]         @ 0204AAD8 6c319fe5 | string "Sending INIT (NN1) to %s:%d...\n"
    mov      r0, #7                   @ 0204AADC 0700a0e3
    mov      r1, #0                   @ 0204AAE0 0010a0e3
    mov      r2, #8                   @ 0204AAE4 0820a0e3
    str      r4, [sp, #4]             @ 0204AAE8 04408de5
    bl       sub_02035E3C             @ 0204AAEC d2acffeb
    str      r5, [sp]                 @ 0204AAF0 00508de5
    ldr      r1, [pc, #0x14c]         @ 0204AAF4 4c119fe5
    ldr      r0, [r7]                 @ 0204AAF8 000097e5
    ldr      r1, [r1, #0x28]          @ 0204AAFC 281091e5
    mov      r2, r4                   @ 0204AB00 0420a0e1
    mov      r3, r6                   @ 0204AB04 0630a0e1
    bl       sub_0204A5FC             @ 0204AB08 bbfeffeb
loc_0204AB0C:
    ldrb     r0, [r6, #0xe]           @ 0204AB0C 0e00d6e5
    cmp      r0, #0                   @ 0204AB10 000050e3
    ldrne    r8, [r7, #4]             @ 0204AB14 04809715
    ldreq    r8, [r7]                 @ 0204AB18 00809705
    cmp      r0, #0                   @ 0204AB1C 000050e3
    ldrne    r0, [r7, #4]             @ 0204AB20 04009715
    ldreq    r0, [r7]                 @ 0204AB24 00009705
    bl       sub_0204A6B4             @ 0204AB28 e1feffeb
    mov      r4, r0                   @ 0204AB2C 0040a0e1
    mov      r0, r8                   @ 0204AB30 0800a0e1
    bl       sub_0204A6B4             @ 0204AB34 defeffeb
    asr      r1, r4, #8               @ 0204AB38 4414a0e1
    lsl      r0, r0, #8               @ 0204AB3C 0004a0e1
    and      r1, r1, #0xff            @ 0204AB40 ff1001e2
    and      r0, r0, #0xff00          @ 0204AB44 ff0c00e2
    orr      r0, r1, r0               @ 0204AB48 000081e1
    lsl      r0, r0, #0x10            @ 0204AB4C 0008a0e1
    lsr      r1, r0, #0x10            @ 0204AB50 2018a0e1
    asr      r0, r1, #8               @ 0204AB54 4104a0e1
    strb     r1, [sp, #0x1c]          @ 0204AB58 1c10cde5
    strb     r0, [sp, #0x1b]          @ 0204AB5C 1b00cde5
    ldr      r0, [r7, #0x1c]          @ 0204AB60 1c0097e5
    cmp      r0, #0                   @ 0204AB64 000050e3
    bne      loc_0204ABBC             @ 0204AB68 1300001a
    ldr      r0, [pc, #0xdc]          @ 0204AB6C dc009fe5
    mov      r1, #2                   @ 0204AB70 0210a0e3
    ldr      r0, [r0]                 @ 0204AB74 000090e5
    strb     r1, [r6, #0xc]           @ 0204AB78 0c10c6e5
    bl       sub_02073C60             @ 0204AB7C 37a400eb
    str      r0, [sp]                 @ 0204AB80 00008de5
    ldr      r4, [pc, #0xb4]          @ 0204AB84 b4409fe5
    ldr      r3, [pc, #0xc4]          @ 0204AB88 c4309fe5 | string "Sending INIT (NN2) to %s:%d...\n"
    mov      r0, #7                   @ 0204AB8C 0700a0e3
    mov      r1, #0                   @ 0204AB90 0010a0e3
    mov      r2, #8                   @ 0204AB94 0820a0e3
    str      r4, [sp, #4]             @ 0204AB98 04408de5
    bl       sub_02035E3C             @ 0204AB9C a6acffeb
    str      r5, [sp]                 @ 0204ABA0 00508de5
    ldr      r1, [pc, #0x9c]          @ 0204ABA4 9c109fe5
    ldr      r0, [r7]                 @ 0204ABA8 000097e5
    ldr      r1, [r1, #0x24]          @ 0204ABAC 241091e5
    mov      r2, r4                   @ 0204ABB0 0420a0e1
    mov      r3, r6                   @ 0204ABB4 0630a0e1
    bl       sub_0204A5FC             @ 0204ABB8 8ffeffeb
loc_0204ABBC:
    ldr      r0, [r7, #0x20]          @ 0204ABBC 200097e5
    cmp      r0, #0                   @ 0204ABC0 000050e3
    bne      loc_0204AC18             @ 0204ABC4 1300001a
    ldr      r0, [pc, #0x88]          @ 0204ABC8 88009fe5
    mov      r4, #3                   @ 0204ABCC 0340a0e3
    ldr      r0, [r0]                 @ 0204ABD0 000090e5
    strb     r4, [r6, #0xc]           @ 0204ABD4 0c40c6e5
    bl       sub_02073C60             @ 0204ABD8 20a400eb
    str      r0, [sp]                 @ 0204ABDC 00008de5
    rsb      r4, r4, #0x6d00          @ 0204ABE0 6d4c64e2
    ldr      r3, [pc, #0x70]          @ 0204ABE4 70309fe5 | string "Sending INIT (NN3) to %s:%d...\n"
    mov      r0, #7                   @ 0204ABE8 0700a0e3
    mov      r1, #0                   @ 0204ABEC 0010a0e3
    mov      r2, #8                   @ 0204ABF0 0820a0e3
    str      r4, [sp, #4]             @ 0204ABF4 04408de5
    bl       sub_02035E3C             @ 0204ABF8 8facffeb
    str      r5, [sp]                 @ 0204ABFC 00508de5
    ldr      r1, [pc, #0x40]          @ 0204AC00 40109fe5
    ldr      r0, [r7]                 @ 0204AC04 000097e5
    ldr      r1, [r1, #0x20]          @ 0204AC08 201091e5
    mov      r2, r4                   @ 0204AC0C 0420a0e1
    mov      r3, r6                   @ 0204AC10 0630a0e1
    bl       sub_0204A5FC             @ 0204AC14 78feffeb
loc_0204AC18:
    bl       timer_020358B4           @ 0204AC18 25abffeb
    add      r1, r0, #0x1f4           @ 0204AC1C 7d1f80e2
    mov      r0, #0xa                 @ 0204AC20 0a00a0e3
    str      r1, [r7, #0x2c]          @ 0204AC24 2c1087e5
    str      r0, [r7, #0x28]          @ 0204AC28 280087e5
    add      sp, sp, #0x60            @ 0204AC2C 60d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0204AC30 f883bde8
    .word    0x0214E324          @ 0204AC34
    .word    0x021642F0          @ 0204AC38
    .word    0x02164B00          @ 0204AC3C
    .word    0x00006CFD          @ 0204AC40
    .word    0x0214E354          @ 0204AC44 | ptr to string "Sending INIT (GP) to %s:%d...\n"
    .word    0x02164AD8          @ 0204AC48
    .word    0x0214E374          @ 0204AC4C | ptr to string "Sending INIT (NN1) to %s:%d...\n"
    .word    0x02164AFC          @ 0204AC50
    .word    0x0214E394          @ 0204AC54 | ptr to string "Sending INIT (NN2) to %s:%d...\n"
    .word    0x02164AF8          @ 0204AC58
    .word    0x0214E3B4          @ 0204AC5C | ptr to string "Sending INIT (NN3) to %s:%d...\n"

@ ======================================================================
@ format_0204AC60  [arm]  addr=0x0204AC60 size=0x158  category=format
@   - References strings: "Sending PING to %s:%d (got remote data: "
@   - Calls: sub_02073C60, sub_02035E3C, sub_0204A5FC, timer_020358B4
@   - Called from 3 known site(s)
@ ======================================================================
format_0204AC60:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0204AC60 f0412de9
    sub      sp, sp, #0x58            @ 0204AC64 58d04de2
    ldr      r1, [pc, #0x140]         @ 0204AC68 40119fe5 | ptr 0x0214E324
    mov      r2, #3                   @ 0204AC6C 0320a0e3
    ldrb     r7, [r1]                 @ 0204AC70 0070d1e5
    ldrb     r6, [r1, #1]             @ 0204AC74 0160d1e5
    add      r8, sp, #0xc             @ 0204AC78 0c808de2
    ldrb     lr, [r1, #2]             @ 0204AC7C 02e0d1e5
    ldrb     ip, [r1, #3]             @ 0204AC80 03c0d1e5
    ldrb     r5, [r1, #4]             @ 0204AC84 0450d1e5
    ldrb     r3, [r1, #5]             @ 0204AC88 0530d1e5
    mov      r1, #7                   @ 0204AC8C 0710a0e3
    mov      r4, r0                   @ 0204AC90 0040a0e1
    strb     r7, [r8]                 @ 0204AC94 0070c8e5
    strb     r6, [r8, #1]             @ 0204AC98 0160c8e5
    strb     lr, [r8, #2]             @ 0204AC9C 02e0c8e5
    strb     ip, [r8, #3]             @ 0204ACA0 03c0c8e5
    strb     r5, [r8, #4]             @ 0204ACA4 0450c8e5
    strb     r2, [sp, #0x12]          @ 0204ACA8 1220cde5
    strb     r1, [sp, #0x13]          @ 0204ACAC 1310cde5
    strb     r3, [r8, #5]             @ 0204ACB0 0530c8e5
    ldr      r3, [r4, #8]             @ 0204ACB4 083094e5
    lsr      r1, r3, #0x18            @ 0204ACB8 231ca0e1
    lsr      r0, r3, #8               @ 0204ACBC 2304a0e1
    lsl      r2, r3, #8               @ 0204ACC0 0324a0e1
    and      r1, r1, #0xff            @ 0204ACC4 ff1001e2
    and      r0, r0, #0xff00          @ 0204ACC8 ff0c00e2
    lsl      r3, r3, #0x18            @ 0204ACCC 033ca0e1
    orr      r0, r1, r0               @ 0204ACD0 000081e1
    and      r2, r2, #0xff0000        @ 0204ACD4 ff2802e2
    and      r1, r3, #0xff000000      @ 0204ACD8 ff1403e2
    orr      r0, r2, r0               @ 0204ACDC 000082e1
    orr      r0, r1, r0               @ 0204ACE0 000081e1
    str      r0, [sp, #0x14]          @ 0204ACE4 14008de5
    ldr      r0, [r4, #0x30]          @ 0204ACE8 300094e5
    str      r0, [sp, #0x18]          @ 0204ACEC 18008de5
    ldrh     r0, [r4, #0x34]          @ 0204ACF0 b403d4e1
    asr      r1, r0, #8               @ 0204ACF4 4014a0e1
    lsl      r0, r0, #8               @ 0204ACF8 0004a0e1
    and      r1, r1, #0xff            @ 0204ACFC ff1001e2
    and      r0, r0, #0xff00          @ 0204AD00 ff0c00e2
    orr      r0, r1, r0               @ 0204AD04 000081e1
    strh     r0, [sp, #0x1c]          @ 0204AD08 bc01cde1
    ldrb     r0, [r4, #0x36]          @ 0204AD0C 3600d4e5
    strb     r0, [sp, #0x1e]          @ 0204AD10 1e00cde5
    ldr      r0, [r4, #0x10]          @ 0204AD14 100094e5
    cmp      r0, #2                   @ 0204AD18 020050e3
    movne    r0, #1                   @ 0204AD1C 0100a013
    moveq    r0, #0                   @ 0204AD20 0000a003
    strb     r0, [sp, #0x1f]          @ 0204AD24 1f00cde5
    ldr      r0, [r4, #0x30]          @ 0204AD28 300094e5
    bl       sub_02073C60             @ 0204AD2C cba300eb
    str      r0, [sp]                 @ 0204AD30 00008de5
    ldrh     r0, [r4, #0x34]          @ 0204AD34 b403d4e1
    mov      r5, #8                   @ 0204AD38 0850a0e3
    ldr      r3, [pc, #0x70]          @ 0204AD3C 70309fe5 | string "Sending PING to %s:%d (got remote data: %d)\n"
    str      r0, [sp, #4]             @ 0204AD40 04008de5
    ldrb     r1, [r4, #0x36]          @ 0204AD44 3610d4e5
    mov      r2, r5                   @ 0204AD48 0520a0e1
    mov      r0, #7                   @ 0204AD4C 0700a0e3
    str      r1, [sp, #8]             @ 0204AD50 08108de5
    mov      r1, #0                   @ 0204AD54 0010a0e3
    bl       sub_02035E3C             @ 0204AD58 37acffeb
    ldr      r0, [r4, #4]             @ 0204AD5C 040094e5
    sub      r1, r5, #9               @ 0204AD60 091045e2
    cmp      r0, r1                   @ 0204AD64 010050e1
    ldreq    r0, [r4]                 @ 0204AD68 00009405
    mov      r1, #0x14                @ 0204AD6C 1410a0e3
    str      r1, [sp]                 @ 0204AD70 00108de5
    ldrh     r2, [r4, #0x34]          @ 0204AD74 b423d4e1
    ldr      r1, [r4, #0x30]          @ 0204AD78 301094e5
    add      r3, sp, #0xc             @ 0204AD7C 0c308de2
    bl       sub_0204A5FC             @ 0204AD80 1dfeffeb
    bl       timer_020358B4           @ 0204AD84 caaaffeb
    add      r2, r0, #0x2bc           @ 0204AD88 af2f80e2
    ldrb     r1, [r4, #0x36]          @ 0204AD8C 3610d4e5
    mov      r0, #0xc                 @ 0204AD90 0c00a0e3
    str      r0, [r4, #0x28]          @ 0204AD94 280084e5
    cmp      r1, #0                   @ 0204AD98 000051e3
    movne    r0, #1                   @ 0204AD9C 0100a013
    str      r2, [r4, #0x2c]          @ 0204ADA0 2c2084e5
    strbne   r0, [r4, #0x37]          @ 0204ADA4 3700c415
    add      sp, sp, #0x58            @ 0204ADA8 58d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0204ADAC f081bde8
    .word    0x0214E324          @ 0204ADB0
    .word    0x0214E3D4          @ 0204ADB4 | ptr to string "Sending PING to %s:%d (got remote data: %d)\n"

@ ======================================================================
@ timer_0204ADB8  [arm]  addr=0x0204ADB8 size=0x108  category=timer (inferred)
@   - Contains a loop
@   - Calls: timer_020358B4, thunk_0204A22C, sub_0204A238, sub_02035318
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204ADB8:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0204ADB8 f0402de9
    sub      sp, sp, #0xcc            @ 0204ADBC ccd04de2
    mov      r4, #1                   @ 0204ADC0 0140a0e3
    mov      r5, r0                   @ 0204ADC4 0050a0e1
    sub      r0, r4, #2               @ 0204ADC8 020044e2
    cmp      r5, r0                   @ 0204ADCC 000055e1
    beq      loc_0204AEA4             @ 0204ADD0 3300000a
    bl       timer_020358B4           @ 0204ADD4 b6aaffeb
    ldr      r2, [pc, #0xd0]          @ 0204ADD8 d0209fe5
    ldr      r1, [pc, #0xd0]          @ 0204ADDC d0109fe5
    ldr      r2, [r2, #0x10]          @ 0204ADE0 102092e5
    sub      r0, r0, r2               @ 0204ADE4 020040e0
    cmp      r0, r1                   @ 0204ADE8 010050e1
    movhs    r4, #0                   @ 0204ADEC 0040a023
    bhs      loc_0204AE04             @ 0204ADF0 0300002a
    ldr      r1, [pc, #0xbc]          @ 0204ADF4 bc109fe5
    mov      r0, r5                   @ 0204ADF8 0500a0e1
    bl       thunk_0204A22C           @ 0204ADFC 0afdffeb
    mov      r4, r0                   @ 0204AE00 0040a0e1
loc_0204AE04:
    cmp      r4, #0                   @ 0204AE04 000054e3
    bne      loc_0204AEA4             @ 0204AE08 2500001a
    ldr      r6, [pc, #0xa4]          @ 0204AE0C a4609fe5
    mov      r0, r6                   @ 0204AE10 0600a0e1
    bl       sub_0204A238             @ 0204AE14 07fdffeb
    sub      lr, sp, #0xc             @ 0204AE18 0ce04de2
    mov      r7, r0                   @ 0204AE1C 0070a0e1
    mov      ip, lr                   @ 0204AE20 0ec0a0e1
    mov      r5, #0xd                 @ 0204AE24 0d50a0e3
loc_0204AE28:
    ldm      r6!, {r0, r1, r2, r3}    @ 0204AE28 0f00b6e8
    stm      ip!, {r0, r1, r2, r3}    @ 0204AE2C 0f00ace8
    subs     r5, r5, #1               @ 0204AE30 015055e2
    bne      loc_0204AE28             @ 0204AE34 fbffff1a
    ldm      r6, {r0, r1}             @ 0204AE38 030096e8
    stm      ip, {r0, r1}             @ 0204AE3C 03008ce8
    ldr      r5, [pc, #0x68]          @ 0204AE40 68509fe5
    mov      r0, r7                   @ 0204AE44 0700a0e1
    ldr      ip, [r5, #0xc]           @ 0204AE48 0cc095e5
    ldm      lr, {r1, r2, r3}         @ 0204AE4C 0e009ee8
    blx      ip                       @ 0204AE50 3cff2fe1
    ldr      r1, [pc, #0x5c]          @ 0204AE54 5c109fe5
    ldr      r0, [pc, #0x5c]          @ 0204AE58 5c009fe5 | ptr 0x0214E318
    ldr      r2, [r1, #0x8c]          @ 0204AE5C 8c2091e5
    str      r2, [r0]                 @ 0204AE60 002080e5
    ldr      r1, [r1, #0x90]          @ 0204AE64 901091e5
    str      r1, [r5, #8]             @ 0204AE68 081085e5
    ldr      r0, [r0, #8]             @ 0204AE6C 080090e5
    cmn      r0, #1                   @ 0204AE70 010070e3
    beq      loc_0204AE7C             @ 0204AE74 0000000a
    bl       sub_02035318             @ 0204AE78 26a9ffeb
loc_0204AE7C:
    ldr      r0, [pc, #0x38]          @ 0204AE7C 38009fe5 | ptr 0x0214E318
    mvn      r1, #0                   @ 0204AE80 0010e0e3
    str      r1, [r0, #8]             @ 0204AE84 081080e5
    ldr      r0, [r0, #4]             @ 0204AE88 040090e5
    cmp      r0, r1                   @ 0204AE8C 010050e1
    beq      loc_0204AE98             @ 0204AE90 0000000a
    bl       sub_02035318             @ 0204AE94 1fa9ffeb
loc_0204AE98:
    ldr      r0, [pc, #0x1c]          @ 0204AE98 1c009fe5 | ptr 0x0214E318
    mvn      r1, #0                   @ 0204AE9C 0010e0e3
    str      r1, [r0, #4]             @ 0204AEA0 041080e5
loc_0204AEA4:
    mov      r0, r4                   @ 0204AEA4 0400a0e1
    add      sp, sp, #0xcc            @ 0204AEA8 ccd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0204AEAC f080bde8
    .word    0x02164AD8          @ 0204AEB0
    .word    0x00002710          @ 0204AEB4
    .word    0x02164B04          @ 0204AEB8
    .word    0x0214E318          @ 0204AEBC

@ ======================================================================
@ sub_0204AEC0  [arm]  addr=0x0204AEC0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020354B4, sub_02073814
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204AEC0:
    .arm
    push     {r4, lr}                 @ 0204AEC0 10402de9
    mov      r4, r0                   @ 0204AEC4 0040a0e1
    bl       sub_020354B4             @ 0204AEC8 79a9ffeb
    cmn      r0, #1                   @ 0204AECC 010070e3
    popne    {r4, pc}                 @ 0204AED0 1080bd18
    mov      r0, r4                   @ 0204AED4 0400a0e1
    bl       sub_02073814             @ 0204AED8 4da200eb
    cmp      r0, #0                   @ 0204AEDC 000050e3
    moveq    r0, #0                   @ 0204AEE0 0000a003
    ldrne    r0, [r0, #0xc]           @ 0204AEE4 0c009015
    ldrne    r0, [r0]                 @ 0204AEE8 00009015
    ldrne    r0, [r0]                 @ 0204AEEC 00009015
    pop      {r4, pc}                 @ 0204AEF0 1080bde8

@ ======================================================================
@ format_0204AEF4  [arm]  addr=0x0204AEF4 size=0x44  category=format
@   - References strings: "%s.%s"
@   - Calls: sub_02004F8C, sub_0204AEC0
@   - Called from 1 known site(s)
@ ======================================================================
format_0204AEF4:
    .arm
    push     {r3, r4, lr}             @ 0204AEF4 18402de9
    sub      sp, sp, #0x44            @ 0204AEF8 44d04de2
    movs     r4, r0                   @ 0204AEFC 0040b0e1
    bne      loc_0204AF20             @ 0204AF00 0600001a
    add      r4, sp, #4               @ 0204AF04 04408de2
    str      r1, [sp]                 @ 0204AF08 00108de5
    ldr      r2, [pc, #0x1c]          @ 0204AF0C 1c209fe5 | string "%s.%s"
    ldr      r3, [pc, #0x1c]          @ 0204AF10 1c309fe5
    mov      r0, r4                   @ 0204AF14 0400a0e1
    mov      r1, #0x40                @ 0204AF18 4010a0e3
    bl       sub_02004F8C             @ 0204AF1C 1ae8feeb
loc_0204AF20:
    mov      r0, r4                   @ 0204AF20 0400a0e1
    bl       sub_0204AEC0             @ 0204AF24 e5ffffeb
    add      sp, sp, #0x44            @ 0204AF28 44d08de2
    pop      {r3, r4, pc}             @ 0204AF2C 1880bde8
    .word    0x0214E404          @ 0204AF30 | ptr to string "%s.%s"
    .word    0x021642F0          @ 0204AF34

@ ======================================================================
@ wifi_net_0204AF38  [arm]  addr=0x0204AF38 size=0x9C  category=wifi_net
@   - References strings: "natneg1.gs.nintendowifi.net" | "natneg2.gs.nintendowifi.net" | "natneg3.gs.nintendowifi.net"
@   - Calls: format_0204AEF4
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0204AF38:
    .arm
    push     {r4, lr}                 @ 0204AF38 10402de9
    ldr      r4, [pc, #0x80]          @ 0204AF3C 80409fe5
    ldr      r0, [r4, #0x28]          @ 0204AF40 280094e5
    cmp      r0, #0                   @ 0204AF44 000050e3
    bne      loc_0204AF5C             @ 0204AF48 0300001a
    ldr      r0, [r4, #4]             @ 0204AF4C 040094e5
    ldr      r1, [pc, #0x70]          @ 0204AF50 70109fe5 | string "natneg1.gs.nintendowifi.net"
    bl       format_0204AEF4          @ 0204AF54 e6ffffeb
    str      r0, [r4, #0x28]          @ 0204AF58 280084e5
loc_0204AF5C:
    ldr      r4, [pc, #0x60]          @ 0204AF5C 60409fe5
    ldr      r0, [r4, #0x24]          @ 0204AF60 240094e5
    cmp      r0, #0                   @ 0204AF64 000050e3
    bne      loc_0204AF7C             @ 0204AF68 0300001a
    ldr      r0, [r4, #0x18]          @ 0204AF6C 180094e5
    ldr      r1, [pc, #0x54]          @ 0204AF70 54109fe5 | string "natneg2.gs.nintendowifi.net"
    bl       format_0204AEF4          @ 0204AF74 deffffeb
    str      r0, [r4, #0x24]          @ 0204AF78 240084e5
loc_0204AF7C:
    ldr      r4, [pc, #0x40]          @ 0204AF7C 40409fe5
    ldr      r0, [r4, #0x20]          @ 0204AF80 200094e5
    cmp      r0, #0                   @ 0204AF84 000050e3
    bne      loc_0204AF9C             @ 0204AF88 0300001a
    ldr      r0, [r4, #0x14]          @ 0204AF8C 140094e5
    ldr      r1, [pc, #0x38]          @ 0204AF90 38109fe5 | string "natneg3.gs.nintendowifi.net"
    bl       format_0204AEF4          @ 0204AF94 d6ffffeb
    str      r0, [r4, #0x20]          @ 0204AF98 200084e5
loc_0204AF9C:
    ldr      r0, [pc, #0x20]          @ 0204AF9C 20009fe5
    ldr      r1, [r0, #0x28]          @ 0204AFA0 281090e5
    cmp      r1, #0                   @ 0204AFA4 000051e3
    ldrne    r1, [r0, #0x24]          @ 0204AFA8 24109015
    cmpne    r1, #0                   @ 0204AFAC 00005113
    ldrne    r0, [r0, #0x20]          @ 0204AFB0 20009015
    cmpne    r0, #0                   @ 0204AFB4 00005013
    moveq    r0, #0                   @ 0204AFB8 0000a003
    movne    r0, #1                   @ 0204AFBC 0100a013
    pop      {r4, pc}                 @ 0204AFC0 1080bde8
    .word    0x02164AD8          @ 0204AFC4
    .word    0x0214E40C          @ 0204AFC8 | ptr to string "natneg1.gs.nintendowifi.net"
    .word    0x0214E428          @ 0204AFCC | ptr to string "natneg2.gs.nintendowifi.net"
    .word    0x0214E444          @ 0204AFD0 | ptr to string "natneg3.gs.nintendowifi.net"

@ ======================================================================
@ format_0204AFD4  [arm]  addr=0x0204AFD4 size=0x13C  category=format
@   - References strings: "Negotiate Socket: %d\n"
@   - Calls: wifi_net_0204AF38, sub_0204A4BC, sub_02035304, sub_0204A54C, format_0204A91C, sub_02035488, sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
format_0204AFD4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0204AFD4 f0412de9
    sub      sp, sp, #0x10            @ 0204AFD8 10d04de2
    ldr      r4, [pc, #0x124]         @ 0204AFDC 24419fe5
    mov      r8, r0                   @ 0204AFE0 0080a0e1
    ldr      r0, [r4]                 @ 0204AFE4 000094e5
    mov      r7, r1                   @ 0204AFE8 0170a0e1
    cmp      r0, #1                   @ 0204AFEC 010050e3
    mov      r4, r2                   @ 0204AFF0 0240a0e1
    mov      r5, r3                   @ 0204AFF4 0350a0e1
    addne    sp, sp, #0x10            @ 0204AFF8 10d08d12
    movne    r0, #2                   @ 0204AFFC 0200a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0204B000 f081bd18
    bl       wifi_net_0204AF38        @ 0204B004 cbffffeb
    cmp      r0, #0                   @ 0204B008 000050e3
    addeq    sp, sp, #0x10            @ 0204B00C 10d08d02
    moveq    r0, #3                   @ 0204B010 0300a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0204B014 f081bd08
    bl       sub_0204A4BC             @ 0204B018 27fdffeb
    movs     r6, r0                   @ 0204B01C 0060b0e1
    addeq    sp, sp, #0x10            @ 0204B020 10d08d02
    moveq    r0, #1                   @ 0204B024 0100a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0204B028 f081bd08
    str      r8, [r6, #4]             @ 0204B02C 048086e5
    str      r4, [r6, #0xc]           @ 0204B030 0c4086e5
    str      r7, [r6, #8]             @ 0204B034 087086e5
    str      r5, [r6, #0x38]          @ 0204B038 385086e5
    ldr      r0, [sp, #0x28]          @ 0204B03C 28009de5
    mov      r4, #2                   @ 0204B040 0240a0e3
    mov      r5, #0                   @ 0204B044 0050a0e3
    str      r0, [r6, #0x3c]          @ 0204B048 3c0086e5
    ldr      r3, [sp, #0x2c]          @ 0204B04C 2c309de5
    mov      r0, r4                   @ 0204B050 0400a0e1
    mov      r1, r4                   @ 0204B054 0410a0e1
    mov      r2, r5                   @ 0204B058 0520a0e1
    str      r3, [r6, #0x40]          @ 0204B05C 403086e5
    bl       sub_02035304             @ 0204B060 a7a8ffeb
    str      r0, [r6]                 @ 0204B064 000086e5
    str      r5, [r6, #0x24]          @ 0204B068 245086e5
    strb     r5, [r6, #0x36]          @ 0204B06C 3650c6e5
    strb     r5, [r6, #0x37]          @ 0204B070 3750c6e5
    str      r5, [r6, #0x30]          @ 0204B074 305086e5
    strh     r5, [r6, #0x34]          @ 0204B078 b453c6e1
    mov      r2, #5                   @ 0204B07C 0520a0e3
    str      r5, [r6, #0x28]          @ 0204B080 285086e5
    sub      r1, r2, #6               @ 0204B084 061042e2
    cmp      r0, r1                   @ 0204B088 010050e1
    str      r2, [r6, #0x44]          @ 0204B08C 442086e5
    mov      r0, r6                   @ 0204B090 0600a0e1
    bne      loc_0204B0A8             @ 0204B094 0300001a
    bl       sub_0204A54C             @ 0204B098 2bfdffeb
    add      sp, sp, #0x10            @ 0204B09C 10d08de2
    mov      r0, r4                   @ 0204B0A0 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 0204B0A4 f081bde8
loc_0204B0A8:
    bl       format_0204A91C          @ 0204B0A8 1bfeffeb
    mov      r4, #8                   @ 0204B0AC 0840a0e3
    str      r4, [sp, #4]             @ 0204B0B0 04408de5
    ldr      r0, [r6]                 @ 0204B0B4 000096e5
    add      r1, sp, #8               @ 0204B0B8 08108de2
    add      r2, sp, #4               @ 0204B0BC 04208de2
    bl       sub_02035488             @ 0204B0C0 f0a8ffeb
    ldrh     r6, [sp, #0xa]           @ 0204B0C4 ba60dde1
    ldr      r3, [pc, #0x3c]          @ 0204B0C8 3c309fe5 | string "Negotiate Socket: %d\n"
    mov      r1, r5                   @ 0204B0CC 0510a0e1
    asr      r0, r6, #8               @ 0204B0D0 4604a0e1
    and      r2, r0, #0xff            @ 0204B0D4 ff2000e2
    lsl      r0, r6, #8               @ 0204B0D8 0604a0e1
    and      r0, r0, #0xff00          @ 0204B0DC ff0c00e2
    orr      r0, r2, r0               @ 0204B0E0 000082e1
    lsl      r0, r0, #0x10            @ 0204B0E4 0008a0e1
    lsr      r6, r0, #0x10            @ 0204B0E8 2068a0e1
    mov      r2, r4                   @ 0204B0EC 0420a0e1
    mov      r0, #7                   @ 0204B0F0 0700a0e3
    str      r6, [sp]                 @ 0204B0F4 00608de5
    bl       sub_02035E3C             @ 0204B0F8 4fabffeb
    mov      r0, r5                   @ 0204B0FC 0500a0e1
    add      sp, sp, #0x10            @ 0204B100 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0204B104 f081bde8
    .word    0x021642EC          @ 0204B108
    .word    0x0214E460          @ 0204B10C | ptr to string "Negotiate Socket: %d\n"

@ ======================================================================
@ format_0204B110  [arm]  addr=0x0204B110 size=0x34  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0204A458, sub_02035318
@   - Called from 8 known site(s)
@ ======================================================================
format_0204B110:
    .arm
    push     {r4, lr}                 @ 0204B110 10402de9
    bl       sub_0204A458             @ 0204B114 cffcffeb
    movs     r4, r0                   @ 0204B118 0040b0e1
    popeq    {r4, pc}                 @ 0204B11C 1080bd08
    ldr      r0, [r4]                 @ 0204B120 000094e5
    cmn      r0, #1                   @ 0204B124 010070e3
    beq      loc_0204B130             @ 0204B128 0000000a
    bl       sub_02035318             @ 0204B12C 79a8ffeb
loc_0204B130:
    mvn      r0, #0                   @ 0204B130 0000e0e3
    str      r0, [r4]                 @ 0204B134 000084e5
    mov      r0, #4                   @ 0204B138 0400a0e3
    str      r0, [r4, #0x10]          @ 0204B13C 100084e5
    pop      {r4, pc}                 @ 0204B140 1080bde8

@ ======================================================================
@ format_0204B144  [arm]  addr=0x0204B144 size=0x1A4  category=format
@   - References strings: "Removing canceled negotiator\n" | "RECV SOCKET ERROR: %d\n" | "RETRY FAILED...\n"
@   - Contains a loop
@   - Calls: timer_0204ADB8, sub_02035E3C, sub_0204A54C, sub_0203567C, sub_020353F0, thunk_020354D0, format_0204B9F4, timer_020358B4 ...
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B144:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0204B144 f04f2de9
    sub      sp, sp, #0x1c            @ 0204B148 1cd04de2
    ldr      r6, [pc, #0x328]         @ 0204B14C 28639fe5
    mov      fp, #8                   @ 0204B150 08b0a0e3
    ldr      r1, [r6, #0x1c]          @ 0204B154 1c1096e5
    mov      sl, r0                   @ 0204B158 00a0a0e1
    str      fp, [sp, #0x10]          @ 0204B15C 10b08de5
    cmp      r1, #0                   @ 0204B160 000051e3
    mov      r5, #0                   @ 0204B164 0050a0e3
    beq      loc_0204B188             @ 0204B168 0600000a
    ldr      r4, [pc, #0x30c]         @ 0204B16C 0c439fe5 | ptr 0x0214E318
    ldr      r0, [r4, #8]             @ 0204B170 080094e5
    bl       timer_0204ADB8           @ 0204B174 0fffffeb
    str      r0, [r6, #0x1c]          @ 0204B178 1c0086e5
    ldr      r0, [r4, #4]             @ 0204B17C 040094e5
    bl       timer_0204ADB8           @ 0204B180 0cffffeb
    str      r0, [r6, #0x1c]          @ 0204B184 1c0086e5
loc_0204B188:
    cmp      sl, #0                   @ 0204B188 00005ae3
    addeq    sp, sp, #0x1c            @ 0204B18C 1cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B190 f08fbd08
    ldr      r0, [sl, #0x10]          @ 0204B194 10009ae5
    cmp      r0, #4                   @ 0204B198 040050e3
    bne      loc_0204B1C4             @ 0204B19C 0800001a
    ldr      r3, [pc, #0x2dc]         @ 0204B1A0 dc329fe5 | string "Removing canceled negotiator\n"
    mov      r0, #7                   @ 0204B1A4 0700a0e3
    mov      r1, #2                   @ 0204B1A8 0210a0e3
    mov      r2, #8                   @ 0204B1AC 0820a0e3
    bl       sub_02035E3C             @ 0204B1B0 21abffeb
    mov      r0, sl                   @ 0204B1B4 0a00a0e1
    bl       sub_0204A54C             @ 0204B1B8 e3fcffeb
    add      sp, sp, #0x1c            @ 0204B1BC 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B1C0 f08fbde8
loc_0204B1C4:
    ldr      r0, [sl]                 @ 0204B1C4 00009ae5
    mvn      r4, #0                   @ 0204B1C8 0040e0e3
    cmp      r0, r4                   @ 0204B1CC 040050e1
    beq      loc_0204B268             @ 0204B1D0 2400000a
    bl       sub_0203567C             @ 0204B1D4 28a9ffeb
    cmp      r0, #0                   @ 0204B1D8 000050e3
    beq      loc_0204B268             @ 0204B1DC 2100000a
    ldr      r7, [pc, #0x2a0]         @ 0204B1E0 a0729fe5
    add      sb, sp, #0x14            @ 0204B1E4 14908de2
    add      r8, sp, #0x10            @ 0204B1E8 10808de2
    mov      r6, #0x200               @ 0204B1EC 026ca0e3
loc_0204B1F0:
    str      sb, [sp]                 @ 0204B1F0 00908de5
    str      r8, [sp, #4]             @ 0204B1F4 04808de5
    ldr      r0, [sl]                 @ 0204B1F8 00009ae5
    mov      r1, r7                   @ 0204B1FC 0710a0e1
    mov      r2, r6                   @ 0204B200 0620a0e1
    mov      r3, r5                   @ 0204B204 0530a0e1
    bl       sub_020353F0             @ 0204B208 78a8ffeb
    mov      r1, r0                   @ 0204B20C 0010a0e1
    cmp      r1, r4                   @ 0204B210 040051e1
    bne      loc_0204B23C             @ 0204B214 0800001a
    ldr      r0, [sl]                 @ 0204B218 00009ae5
    bl       thunk_020354D0           @ 0204B21C aba8ffeb
    str      r0, [sp]                 @ 0204B220 00008de5
    ldr      r3, [pc, #0x260]         @ 0204B224 60329fe5 | string "RECV SOCKET ERROR: %d\n"
    mov      r1, r5                   @ 0204B228 0510a0e1
    mov      r0, #7                   @ 0204B22C 0700a0e3
    mov      r2, #8                   @ 0204B230 0820a0e3
    bl       sub_02035E3C             @ 0204B234 00abffeb
    b        loc_0204B268             @ 0204B238 0a0000ea
loc_0204B23C:
    mov      r0, r7                   @ 0204B23C 0700a0e1
    mov      r2, sb                   @ 0204B240 0920a0e1
    bl       format_0204B9F4          @ 0204B244 ea0100eb
    ldr      r0, [sl, #0x10]          @ 0204B248 10009ae5
    cmp      r0, #4                   @ 0204B24C 040050e3
    ldrne    r0, [sl]                 @ 0204B250 00009a15
    cmpne    r0, r4                   @ 0204B254 04005011
    beq      loc_0204B268             @ 0204B258 0200000a
    bl       sub_0203567C             @ 0204B25C 06a9ffeb
    cmp      r0, #0                   @ 0204B260 000050e3
    bne      loc_0204B1F0             @ 0204B264 e1ffff1a
loc_0204B268:
    ldr      r0, [sl, #0x10]          @ 0204B268 10009ae5
    cmp      r0, #0                   @ 0204B26C 000050e3
    beq      loc_0204B27C             @ 0204B270 0100000a
    cmp      r0, #2                   @ 0204B274 020050e3
    bne      timer_0204B320           @ 0204B278 2800001a
loc_0204B27C:
    bl       timer_020358B4           @ 0204B27C 8ca9ffeb
    ldr      r1, [sl, #0x2c]          @ 0204B280 2c109ae5
    cmp      r0, r1                   @ 0204B284 010050e1
    bls      timer_0204B320           @ 0204B288 2400009a
    ldr      r1, [sl, #0x24]          @ 0204B28C 24109ae5
    ldr      r0, [sl, #0x28]          @ 0204B290 28009ae5
    cmp      r1, r0                   @ 0204B294 000051e1
    ble      format_0204B2E8          @ 0204B298 120000da
    ldr      r3, [pc, #0x1ec]         @ 0204B29C ec319fe5 | string "RETRY FAILED...\n"
    mov      r1, r5                   @ 0204B2A0 0510a0e1
    mov      r0, #7                   @ 0204B2A4 0700a0e3
    mov      r2, #8                   @ 0204B2A8 0820a0e3
    bl       sub_02035E3C             @ 0204B2AC e2aaffeb
    ldr      r0, [sl, #0x10]          @ 0204B2B0 10009ae5
    cmp      r0, #0                   @ 0204B2B4 000050e3
    bne      loc_0204B2D4             @ 0204B2B8 0500001a
    mov      r1, #2                   @ 0204B2BC 0210a0e3
    mov      r0, sl                   @ 0204B2C0 0a00a0e1
    mov      r3, r5                   @ 0204B2C4 0530a0e1
    sub      r2, r1, #3               @ 0204B2C8 032041e2
loc_0204B2CC:
    bl       format_0204A87C          @ 0204B2CC 6afdffeb
    b        timer_0204B320           @ 0204B2D0 120000ea
loc_0204B2D4:
    mov      r1, #3                   @ 0204B2D4 0310a0e3
    mov      r0, sl                   @ 0204B2D8 0a00a0e1
    mov      r3, r5                   @ 0204B2DC 0530a0e1
    sub      r2, r1, #4               @ 0204B2E0 042041e2
    b        loc_0204B2CC             @ 0204B2E4 f8ffffea

@ ======================================================================
@ format_0204B2E8  [arm]  addr=0x0204B2E8 size=0x38  category=format (inferred)
@   - References strings: "[retry]\n"
@   - Calls: format_0204A91C, format_0204AC60, sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
format_0204B2E8:
    .arm
    ldr      r0, [sl, #0x10]          @ 0204B2E8 10009ae5
    add      r1, r1, #1               @ 0204B2EC 011081e2
    cmp      r0, #0                   @ 0204B2F0 000050e3
    str      r1, [sl, #0x24]          @ 0204B2F4 24108ae5
    mov      r0, sl                   @ 0204B2F8 0a00a0e1
    bne      loc_0204B308             @ 0204B2FC 0100001a
    bl       format_0204A91C          @ 0204B300 85fdffeb
    b        loc_0204B30C             @ 0204B304 000000ea
loc_0204B308:
    bl       format_0204AC60          @ 0204B308 54feffeb
loc_0204B30C:
    ldr      r3, [pc, #0x180]         @ 0204B30C 80319fe5 | string "[retry]\n"
    mov      r0, #7                   @ 0204B310 0700a0e3
    mov      r1, #0                   @ 0204B314 0010a0e3
    mov      r2, #8                   @ 0204B318 0820a0e3
    bl       sub_02035E3C             @ 0204B31C c6aaffeb

@ ======================================================================
@ timer_0204B320  [arm]  addr=0x0204B320 size=0x70  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4, timer_0204B390, format_0204A87C
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204B320:
    .arm
    ldr      r0, [sl, #0x10]          @ 0204B320 10009ae5
    cmp      r0, #3                   @ 0204B324 030050e3
    bne      timer_0204B390           @ 0204B328 1800001a
    bl       timer_020358B4           @ 0204B32C 60a9ffeb
    ldr      r1, [sl, #0x2c]          @ 0204B330 2c109ae5
    cmp      r0, r1                   @ 0204B334 010050e1
    bls      timer_0204B390           @ 0204B338 1400009a
    mov      r0, #2                   @ 0204B33C 0200a0e3
    strb     r0, [sp, #9]             @ 0204B340 0900cde5
    ldrh     r1, [sl, #0x34]          @ 0204B344 b413dae1
    sub      r0, r0, #3               @ 0204B348 030040e2
    add      r3, sp, #8               @ 0204B34C 08308de2
    asr      r2, r1, #8               @ 0204B350 4124a0e1
    lsl      r1, r1, #8               @ 0204B354 0114a0e1
    and      r2, r2, #0xff            @ 0204B358 ff2002e2
    and      r1, r1, #0xff00          @ 0204B35C ff1c01e2
    orr      r1, r2, r1               @ 0204B360 011082e1
    strh     r1, [sp, #0xa]           @ 0204B364 ba10cde1
    ldr      r1, [sl, #0x30]          @ 0204B368 30109ae5
    str      r1, [sp, #0xc]           @ 0204B36C 0c108de5
    ldr      r2, [sl, #4]             @ 0204B370 04209ae5
    mov      r1, #0                   @ 0204B374 0010a0e3
    cmp      r2, r0                   @ 0204B378 000052e1
    bne      loc_0204B388             @ 0204B37C 0100001a
    ldr      r2, [sl]                 @ 0204B380 00209ae5
    b        loc_0204B388             @ 0204B384 ffffffea
loc_0204B388:
    mov      r0, sl                   @ 0204B388 0a00a0e1
    bl       format_0204A87C          @ 0204B38C 3afdffeb

@ ======================================================================
@ timer_0204B390  [arm]  addr=0x0204B390 size=0x30  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020358B4, timer_0204B3C0, format_0204A87C
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204B390:
    .arm
    ldr      r0, [sl, #0x10]          @ 0204B390 10009ae5
    cmp      r0, #1                   @ 0204B394 010050e3
    bne      timer_0204B3C0           @ 0204B398 0800001a
    bl       timer_020358B4           @ 0204B39C 44a9ffeb
    ldr      r1, [sl, #0x2c]          @ 0204B3A0 2c109ae5
    cmp      r0, r1                   @ 0204B3A4 010050e1
    bls      timer_0204B3C0           @ 0204B3A8 0400009a
    mov      r1, #1                   @ 0204B3AC 0110a0e3
    mov      r0, sl                   @ 0204B3B0 0a00a0e1
    sub      r2, r1, #2               @ 0204B3B4 022041e2
    mov      r3, #0                   @ 0204B3B8 0030a0e3
    bl       format_0204A87C          @ 0204B3BC 2efdffeb

@ ======================================================================
@ timer_0204B3C0  [arm]  addr=0x0204B3C0 size=0x80  category=timer (inferred)
@   - References strings: "REPORT retry FAILED...\n"
@   - Calls: timer_020358B4, sub_0204B440, sub_02035E3C, format_0204B110
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204B3C0:
    .arm
    ldr      r0, [sl, #0x10]          @ 0204B3C0 10009ae5
    cmp      r0, #5                   @ 0204B3C4 050050e3
    addne    sp, sp, #0x1c            @ 0204B3C8 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B3CC f08fbd18
    bl       timer_020358B4           @ 0204B3D0 37a9ffeb
    ldr      r1, [sl, #0x2c]          @ 0204B3D4 2c109ae5
    cmp      r0, r1                   @ 0204B3D8 010050e1
    addls    sp, sp, #0x1c            @ 0204B3DC 1cd08d92
    popls    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B3E0 f08fbd98
    ldr      r1, [sl, #0x24]          @ 0204B3E4 24109ae5
    ldr      r0, [sl, #0x28]          @ 0204B3E8 28009ae5
    cmp      r1, r0                   @ 0204B3EC 000051e1
    ble      sub_0204B440             @ 0204B3F0 120000da
    ldr      r3, [pc, #0x9c]          @ 0204B3F4 9c309fe5 | string "REPORT retry FAILED...\n"
    mov      r2, fp                   @ 0204B3F8 0b20a0e1
    mov      r0, #7                   @ 0204B3FC 0700a0e3
    mov      r1, #0                   @ 0204B400 0010a0e3
    bl       sub_02035E3C             @ 0204B404 8caaffeb
    ldr      r0, [sl, #0x44]          @ 0204B408 44009ae5
    ldr      r1, [sl, #0x48]          @ 0204B40C 48109ae5
    ldr      r3, [sl, #0x40]          @ 0204B410 40309ae5
    ldr      r4, [sl, #0x3c]          @ 0204B414 3c409ae5
    add      r2, sl, #0x4c            @ 0204B418 4c208ae2
    blx      r4                       @ 0204B41C 34ff2fe1
    ldr      r1, [sl, #4]             @ 0204B420 04109ae5
    sub      r0, fp, #9               @ 0204B424 09004be2
    cmp      r1, r0                   @ 0204B428 000051e1
    streq    r0, [sl]                 @ 0204B42C 00008a05
    ldr      r0, [sl, #8]             @ 0204B430 08009ae5
    bl       format_0204B110          @ 0204B434 35ffffeb
    add      sp, sp, #0x1c            @ 0204B438 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B43C f08fbde8

@ ======================================================================
@ sub_0204B440  [arm]  addr=0x0204B440 size=0x5C  category=unknown
@   - References strings: "[retry]\n"
@   - Calls: format_0204A6E8, timer_020358B4, sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204B440:
    .arm
    mov      r0, sl                   @ 0204B440 0a00a0e1
    bl       format_0204A6E8          @ 0204B444 a7fcffeb
    ldr      r0, [sl, #0x24]          @ 0204B448 24009ae5
    add      r0, r0, #1               @ 0204B44C 010080e2
    str      r0, [sl, #0x24]          @ 0204B450 24008ae5
    bl       timer_020358B4           @ 0204B454 16a9ffeb
    add      r4, r0, #0x3e8           @ 0204B458 fa4f80e2
    ldr      r3, [pc, #0x30]          @ 0204B45C 30309fe5 | string "[retry]\n"
    mov      r0, #7                   @ 0204B460 0700a0e3
    mov      r1, #0                   @ 0204B464 0010a0e3
    mov      r2, #8                   @ 0204B468 0820a0e3
    str      r4, [sl, #0x2c]          @ 0204B46C 2c408ae5
    bl       sub_02035E3C             @ 0204B470 71aaffeb
    add      sp, sp, #0x1c            @ 0204B474 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204B478 f08fbde8
    .word    0x02164AD8          @ 0204B47C
    .word    0x0214E318          @ 0204B480
    .word    0x0214E478          @ 0204B484 | ptr to string "Removing canceled negotiator\n"
    .word    0x02164BDC          @ 0204B488
    .word    0x0214E498          @ 0204B48C | ptr to string "RECV SOCKET ERROR: %d\n"
    .word    0x0214E4B0          @ 0204B490 | ptr to string "RETRY FAILED...\n"
    .word    0x0214E4C4          @ 0204B494 | ptr to string "[retry]\n"
    .word    0x0214E4D0          @ 0204B498 | ptr to string "REPORT retry FAILED...\n"

