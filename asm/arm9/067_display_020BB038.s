@ FILE 067_display_020BB038.s  addr=0x020BB038-0x020BFCB0  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_020BB038  [arm]  addr=0x020BB038 size=0x4C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0207B41C, display_02083B54, sub_020BB294
@   - Called from 0 known site(s)
@ ======================================================================
display_020BB038:
    .arm
    push     {r3, lr}                 @ 020BB038 08402de9
    ldr      r0, [pc, #0x38]          @ 020BB03C 38009fe5
    ldr      r0, [r0]                 @ 020BB040 000090e5
    tst      r0, #0x10                @ 020BB044 100010e3
    beq      loc_020BB050             @ 020BB048 0000000a
    bl       thunk_0207B41C           @ 020BB04C f200ffeb
loc_020BB050:
    ldr      r0, [pc, #0x24]          @ 020BB050 24009fe5
    ldr      r0, [r0, #0x90]          @ 020BB054 900090e5
    ldrh     r0, [r0]                 @ 020BB058 b000d0e1
    tst      r0, #0x800               @ 020BB05C 020b10e3
    bne      loc_020BB068             @ 020BB060 0000001a
    bl       display_02083B54         @ 020BB064 ba22ffeb
loc_020BB068:
    ldr      r0, [pc, #0x10]          @ 020BB068 10009fe5
    mov      r1, #0                   @ 020BB06C 0010a0e3
    str      r1, [r0, #4]             @ 020BB070 041080e5
    bl       sub_020BB294             @ 020BB074 860000eb
    pop      {r3, pc}                 @ 020BB078 0880bde8
    .word    0x0223AEF8          @ 020BB07C
    .word    0x0223AEA4          @ 020BB080

@ ======================================================================
@ sub_020BB084  [arm]  addr=0x020BB084 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020C8368
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BB084:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BB084 f0472de9
    sub      sp, sp, #0x78            @ 020BB088 78d04de2
    mov      sl, r0                   @ 020BB08C 00a0a0e1
    mov      r0, #0x6c                @ 020BB090 6c00a0e3
    mul      r8, sl, r0               @ 020BB094 9a0008e0
    ldr      r6, [pc, #0xbc]          @ 020BB098 bc609fe5
    ldr      r2, [pc, #0xbc]          @ 020BB09C bc209fe5
    ldr      r3, [pc, #0xbc]          @ 020BB0A0 bc309fe5
    str      r1, [r6, r8]             @ 020BB0A4 081086e7
    add      r1, r3, sl, lsl #2       @ 020BB0A8 0a1183e0
    ldr      r4, [pc, #0xb4]          @ 020BB0AC b4409fe5
    ldr      r0, [pc, #0xb4]          @ 020BB0B0 b4009fe5
    str      r1, [r4, r8]             @ 020BB0B4 081084e7
    ldr      r3, [pc, #0xb0]          @ 020BB0B8 b0309fe5
    add      r4, r0, sl, lsl #1       @ 020BB0BC 8a4080e0
    add      r5, sp, #0x60            @ 020BB0C0 60508de2
    ldr      r1, [pc, #0xa8]          @ 020BB0C4 a8109fe5
    mov      r0, r5                   @ 020BB0C8 0500a0e1
    str      r4, [r3, r8]             @ 020BB0CC 084083e7
    add      r2, r2, sl, lsl #1       @ 020BB0D0 8a2082e0
    str      r2, [r1, r8]             @ 020BB0D4 082081e7
    bl       sub_020C8368             @ 020BB0D8 a23400eb
    ldr      r0, [pc, #0x94]          @ 020BB0DC 94009fe5
    mov      sb, #0                   @ 020BB0E0 0090a0e3
    add      r7, r0, r8               @ 020BB0E4 087080e0
    mov      r4, sb                   @ 020BB0E8 0940a0e1

@ ======================================================================
@ sub_020BB0EC  [arm]  addr=0x020BB0EC size=0x94  category=unknown
@   - Contains a loop
@   - Calls: digimon_uid_valid, sub_020BB0EC, sub_020BB588
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB0EC:
    .arm
    ldr      r6, [r5, sb, lsl #2]     @ 020BB0EC 096195e7
    mov      r0, r6                   @ 020BB0F0 0600a0e1
    bl       digimon_uid_valid        @ 020BB0F4 63cbffeb
    cmp      r0, #0                   @ 020BB0F8 000050e3
    add      r0, sb, #1               @ 020BB0FC 010089e2
    lsl      r0, r0, #0x10            @ 020BB100 0008a0e1
    add      r1, r7, sb, lsl #2       @ 020BB104 091187e0
    moveq    r6, r4                   @ 020BB108 0460a001
    asr      sb, r0, #0x10            @ 020BB10C 4098a0e1
    str      r6, [r1, #0x58]          @ 020BB110 586081e5
    cmp      sb, #6                   @ 020BB114 060059e3
    blt      sub_020BB0EC             @ 020BB118 f3ffffba
    ldr      r0, [pc, #0x58]          @ 020BB11C 58009fe5
    sub      r7, sp, #0xc             @ 020BB120 0c704de2
    mov      r5, r7                   @ 020BB124 0750a0e1
    add      r6, r0, r8               @ 020BB128 086080e0
    mov      r4, #6                   @ 020BB12C 0640a0e3
loc_020BB130:
    ldm      r6!, {r0, r1, r2, r3}    @ 020BB130 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 020BB134 0f00a5e8
    subs     r4, r4, #1               @ 020BB138 014054e2
    bne      loc_020BB130             @ 020BB13C fbffff1a
    ldm      r6, {r0, r1, r2}         @ 020BB140 070096e8
    stm      r5, {r0, r1, r2}         @ 020BB144 070085e8
    mov      r0, sl                   @ 020BB148 0a00a0e1
    ldm      r7, {r1, r2, r3}         @ 020BB14C 0e0097e8
    bl       sub_020BB588             @ 020BB150 0c0100eb
    add      sp, sp, #0x78            @ 020BB154 78d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BB158 f087bde8
    .word    0x0223AF10          @ 020BB15C
    .word    0x0223AFD8          @ 020BB160
    .word    0x0223AFDC          @ 020BB164
    .word    0x0223AF2C          @ 020BB168
    .word    0x0223AFD4          @ 020BB16C
    .word    0x0223AF30          @ 020BB170
    .word    0x0223AF34          @ 020BB174
    .word    0x0223AEF8          @ 020BB178
    .word    0x0223AEFC          @ 020BB17C

@ ======================================================================
@ sub_020BB180  [arm]  addr=0x020BB180 size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBA38, sub_020BBA1C, task_find_by_id, sub_02079118, task_get_current, sub_020BB084
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BB180:
    .arm
    push     {r4, r5, r6, lr}         @ 020BB180 70402de9
    ldr      r1, [pc, #0x100]         @ 020BB184 00119fe5
    ldr      r2, [r1]                 @ 020BB188 002091e5
    tst      r2, #2                   @ 020BB18C 020012e3
    bne      loc_020BB1B4             @ 020BB190 0700001a
    ldr      r0, [r1, #0x8c]          @ 020BB194 8c0091e5
    ldr      r0, [r0]                 @ 020BB198 000090e5
    cmn      r0, #2                   @ 020BB19C 020070e3
    beq      loc_020BB1B4             @ 020BB1A0 0300000a
    orr      r2, r2, #2               @ 020BB1A4 022082e3
    mov      r0, #1                   @ 020BB1A8 0100a0e3
    str      r2, [r1]                 @ 020BB1AC 002081e5
    bl       sub_020BBA38             @ 020BB1B0 200200eb
loc_020BB1B4:
    ldr      r6, [pc, #0xd0]          @ 020BB1B4 d0609fe5
    ldr      r0, [r6]                 @ 020BB1B8 000096e5
    tst      r0, #1                   @ 020BB1BC 010010e3
    bne      loc_020BB1EC             @ 020BB1C0 0900001a
    mov      r0, #1                   @ 020BB1C4 0100a0e3
    bl       sub_020BBA1C             @ 020BB1C8 130200eb
    cmp      r0, #1                   @ 020BB1CC 010050e3
    popne    {r4, r5, r6, pc}         @ 020BB1D0 7080bd18
    ldr      r1, [r6]                 @ 020BB1D4 001096e5
    mov      r0, #0                   @ 020BB1D8 0000a0e3
    orr      r1, r1, #1               @ 020BB1DC 011081e3
    str      r1, [r6]                 @ 020BB1E0 001086e5
    bl       sub_020BBA38             @ 020BB1E4 130200eb
    pop      {r4, r5, r6, pc}         @ 020BB1E8 7080bde8
loc_020BB1EC:
    mov      r5, #0                   @ 020BB1EC 0050a0e3
    mov      r0, r5                   @ 020BB1F0 0500a0e1
    bl       sub_020BBA1C             @ 020BB1F4 080200eb
    cmp      r0, #1                   @ 020BB1F8 010050e3
    popne    {r4, r5, r6, pc}         @ 020BB1FC 7080bd18
    ldr      r1, [r6]                 @ 020BB200 001096e5
    sub      r0, r5, #1               @ 020BB204 010045e2
    bic      r1, r1, #1               @ 020BB208 0110c1e3
    bic      r1, r1, #2               @ 020BB20C 0210c1e3
    str      r1, [r6]                 @ 020BB210 001086e5
    ldr      r1, [r6, #0x8c]          @ 020BB214 8c1096e5
    ldr      r1, [r1]                 @ 020BB218 001091e5
    cmp      r1, r0                   @ 020BB21C 000051e1
    bne      loc_020BB24C             @ 020BB220 0900001a
    ldr      r0, [pc, #0x64]          @ 020BB224 64009fe5
    ldr      r0, [r0, #4]             @ 020BB228 040090e5
    cmp      r0, #0                   @ 020BB22C 000050e3
    beq      loc_020BB240             @ 020BB230 0200000a
    bl       task_find_by_id          @ 020BB234 c8f7feeb
    bl       sub_02079118             @ 020BB238 b6f7feeb
    pop      {r4, r5, r6, pc}         @ 020BB23C 7080bde8
loc_020BB240:
    bl       task_get_current         @ 020BB240 bef7feeb
    bl       sub_02079118             @ 020BB244 b3f7feeb
    pop      {r4, r5, r6, pc}         @ 020BB248 7080bde8
loc_020BB24C:
    lsl      r1, r1, #0x10            @ 020BB24C 0118a0e1
    mov      r4, #1                   @ 020BB250 0140a0e3
    mov      r0, r4                   @ 020BB254 0400a0e1
    asr      r1, r1, #0x10            @ 020BB258 4118a0e1
    bl       sub_020BB084             @ 020BB25C 88ffffeb
    ldr      r1, [r6, #0x8c]          @ 020BB260 8c1096e5
    mov      r0, r5                   @ 020BB264 0500a0e1
    ldr      r1, [r1]                 @ 020BB268 001091e5
    sub      r1, r1, #1               @ 020BB26C 011041e2
    lsl      r1, r1, #0x10            @ 020BB270 0118a0e1
    asr      r1, r1, #0x10            @ 020BB274 4118a0e1
    bl       sub_020BB084             @ 020BB278 81ffffeb
    ldr      r0, [r6, #0x8c]          @ 020BB27C 8c0096e5
    sub      r1, r4, #3               @ 020BB280 031044e2
    str      r1, [r0]                 @ 020BB284 001080e5
    pop      {r4, r5, r6, pc}         @ 020BB288 7080bde8
    .word    0x0223AEF8          @ 020BB28C
    .word    0x0223AEA4          @ 020BB290

@ ======================================================================
@ sub_020BB294  [arm]  addr=0x020BB294 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F3220, sub_020BAD10
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB294:
    .arm
    push     {r4, r5, r6, lr}         @ 020BB294 70402de9
    ldr      r4, [pc, #0xa4]          @ 020BB298 a4409fe5
    ldr      r0, [r4, #0x90]          @ 020BB29C 900094e5
    ldrh     r0, [r0]                 @ 020BB2A0 b000d0e1
    tst      r0, #0x4000              @ 020BB2A4 010910e3
    popeq    {r4, r5, r6, pc}         @ 020BB2A8 7080bd08
    ldr      r1, [r4, #0x94]          @ 020BB2AC 941094e5
    ldr      r0, [pc, #0x90]          @ 020BB2B0 90009fe5
    ldrsh    r1, [r1]                 @ 020BB2B4 f010d1e1
    ldr      r6, [r0, r1, lsl #2]     @ 020BB2B8 016190e7
    ldm      r6, {r0, r1}             @ 020BB2BC 030096e8
    bl       sub_020F3220             @ 020BB2C0 d6df00eb
    ldr      r0, [pc, #0x80]          @ 020BB2C4 80009fe5
    ldm      r6, {r2, r3}             @ 020BB2C8 0c0096e8
    mov      r5, #1                   @ 020BB2CC 0150a0e3
    stm      r0, {r2, r3}             @ 020BB2D0 0c0080e8
    mov      r0, r5                   @ 020BB2D4 0500a0e1
    bl       sub_020BAD10             @ 020BB2D8 8cfeffeb
    ldr      r3, [r4, #0x90]          @ 020BB2DC 903094e5
    rsb      r1, r5, #0xc000          @ 020BB2E0 031965e2
    ldrh     r2, [r3]                 @ 020BB2E4 b020d3e1
    ldr      lr, [pc, #0x60]          @ 020BB2E8 60e09fe5
    mov      r0, #0                   @ 020BB2EC 0000a0e3
    and      r1, r2, r1               @ 020BB2F0 011002e0
    strh     r1, [r3]                 @ 020BB2F4 b010c3e1
    mov      r1, #0x6c                @ 020BB2F8 6c10a0e3

@ ======================================================================
@ sub_020BB2FC  [arm]  addr=0x020BB2FC size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020BB2FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB2FC:
    .arm
    mla      r5, r0, r1, r4           @ 020BB2FC 904125e0
    ldr      r2, [r5, #0x20]          @ 020BB300 202095e5
    ldr      r3, [r5, #0x24]          @ 020BB304 243095e5
    str      r2, [lr, r0, lsl #2]     @ 020BB308 00218ee7
    add      ip, lr, r0, lsl #2       @ 020BB30C 00c18ee0
    add      r0, r0, #1               @ 020BB310 010080e2
    lsl      r0, r0, #0x10            @ 020BB314 0008a0e1
    asr      r0, r0, #0x10            @ 020BB318 4008a0e1
    ldr      r2, [r5, #0x28]          @ 020BB31C 282095e5
    str      r3, [ip, #0x18]          @ 020BB320 18308ce5
    ldr      r3, [r5, #0x2c]          @ 020BB324 2c3095e5
    str      r2, [ip, #8]             @ 020BB328 08208ce5
    ldr      r2, [r5, #0x30]          @ 020BB32C 302095e5
    str      r3, [ip, #0x10]          @ 020BB330 10308ce5
    str      r2, [ip, #0x20]          @ 020BB334 20208ce5
    cmp      r0, #2                   @ 020BB338 020050e3
    blt      sub_020BB2FC             @ 020BB33C eeffffba
    pop      {r4, r5, r6, pc}         @ 020BB340 7080bde8
    .word    0x0223AEF8          @ 020BB344
    .word    0x0223AFBC          @ 020BB348
    .word    0x0223AEAC          @ 020BB34C
    .word    0x0223AED0          @ 020BB350

@ ======================================================================
@ thunk_020BB354  [arm]  addr=0x020BB354 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020BB354:
    .arm
    bx       lr                       @ 020BB354 1eff2fe1

@ ======================================================================
@ sub_020BB358  [arm]  addr=0x020BB358 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8368
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB358:
    .arm
    push     {r4, r5, r6, lr}         @ 020BB358 70402de9
    sub      sp, sp, #0x18            @ 020BB35C 18d04de2
    add      r4, sp, #0               @ 020BB360 00408de2
    mov      r6, r0                   @ 020BB364 0060a0e1
    mov      r0, r4                   @ 020BB368 0400a0e1
    mov      r5, r1                   @ 020BB36C 0150a0e1
    bl       sub_020C8368             @ 020BB370 fc3300eb
    mov      r0, #0                   @ 020BB374 0000a0e3

@ ======================================================================
@ sub_020BB378  [arm]  addr=0x020BB378 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB378
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB378:
    .arm
    ldr      r2, [r4, r0, lsl #2]     @ 020BB378 002194e7
    cmp      r2, #0                   @ 020BB37C 000052e3
    beq      loc_020BB39C             @ 020BB380 0500000a
    ldr      r1, [r2, #4]             @ 020BB384 041092e5
    ldr      r2, [r2]                 @ 020BB388 002092e5
    cmp      r5, r1                   @ 020BB38C 010055e1
    cmpeq    r6, r2                   @ 020BB390 02005601
    addeq    sp, sp, #0x18            @ 020BB394 18d08d02
    popeq    {r4, r5, r6, pc}         @ 020BB398 7080bd08
loc_020BB39C:
    add      r0, r0, #1               @ 020BB39C 010080e2
    lsl      r0, r0, #0x10            @ 020BB3A0 0008a0e1
    asr      r0, r0, #0x10            @ 020BB3A4 4008a0e1
    cmp      r0, #6                   @ 020BB3A8 060050e3
    blt      sub_020BB378             @ 020BB3AC f1ffffba
    mov      r0, #0                   @ 020BB3B0 0000a0e3
    add      sp, sp, #0x18            @ 020BB3B4 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BB3B8 7080bde8

@ ======================================================================
@ sub_020BB3BC  [arm]  addr=0x020BB3BC size=0x194  category=unknown
@   - Contains a loop
@   - Calls: sub_020BB358, sub_020BAAD0, sub_020BAA78, sub_020BAD10
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB3BC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020BB3BC f0432de9
    sub      sp, sp, #0xcc            @ 020BB3C0 ccd04de2
    ldr      r4, [pc, #0x17c]         @ 020BB3C4 7c419fe5
    ldr      r0, [r4, #8]             @ 020BB3C8 080094e5
    ldr      r1, [r4, #0xc]           @ 020BB3CC 0c1094e5
    bl       sub_020BB358             @ 020BB3D0 e0ffffeb
    ldr      r2, [r4, #0x34]          @ 020BB3D4 342094e5
    mvn      r5, #1                   @ 020BB3D8 0150e0e3
    strh     r0, [r2]                 @ 020BB3DC b000c2e1
    ldr      r2, [r4, #0x38]          @ 020BB3E0 382094e5
    mov      r1, #0                   @ 020BB3E4 0010a0e3
    strh     r0, [r2]                 @ 020BB3E8 b000c2e1
    ldr      r0, [r4, #0x2c]          @ 020BB3EC 2c0094e5
    add      r3, r5, #1               @ 020BB3F0 013085e2
    str      r5, [r0]                 @ 020BB3F4 005080e5
    ldr      r0, [r4, #0x30]          @ 020BB3F8 300094e5
    mov      r2, #1                   @ 020BB3FC 0120a0e3
    str      r5, [r0]                 @ 020BB400 005080e5
    ldr      r0, [r4, #0x3c]          @ 020BB404 3c0094e5
    mov      sb, #4                   @ 020BB408 0490a0e3
    strh     r3, [r0]                 @ 020BB40C b030c0e1
    ldr      r0, [r4, #0x40]          @ 020BB410 400094e5
    sub      r7, sp, #0xc             @ 020BB414 0c704de2
    strh     r3, [r0]                 @ 020BB418 b030c0e1
    ldr      r0, [r4, #0x44]          @ 020BB41C 440094e5
    mov      lr, #2                   @ 020BB420 02e0a0e3
    strh     r2, [r0]                 @ 020BB424 b020c0e1
    ldr      r0, [r4, #0x48]          @ 020BB428 480094e5
    str      r2, [sp, #0x60]          @ 020BB42C 60208de5
    strh     r2, [r0]                 @ 020BB430 b020c0e1
    ldr      r0, [r4, #0x4c]          @ 020BB434 4c0094e5
    add      r6, sp, #0x60            @ 020BB438 60608de2
    strh     r1, [r0]                 @ 020BB43C b010c0e1
    ldr      r0, [r4, #0x50]          @ 020BB440 500094e5
    mov      r5, r7                   @ 020BB444 0750a0e1
    strh     sb, [r0]                 @ 020BB448 b090c0e1
    ldr      ip, [r4, #0x2c]          @ 020BB44C 2cc094e5
    ldr      r8, [r4, #0x44]          @ 020BB450 448094e5
    ldr      r3, [r4, #0x34]          @ 020BB454 343094e5
    ldr      r2, [r4, #0x3c]          @ 020BB458 3c2094e5
    ldr      r0, [r4, #0x4c]          @ 020BB45C 4c0094e5
    str      lr, [sp, #0x64]          @ 020BB460 64e08de5
    str      r1, [sp, #0x68]          @ 020BB464 68108de5
    str      r1, [sp, #0x6c]          @ 020BB468 6c108de5
    str      r1, [sp, #0x70]          @ 020BB46C 70108de5
    str      sb, [sp, #0x74]          @ 020BB470 74908de5
    str      ip, [sp, #0x7c]          @ 020BB474 7cc08de5
    str      r8, [sp, #0x80]          @ 020BB478 80808de5
    str      r3, [sp, #0x84]          @ 020BB47C 84308de5
    str      r2, [sp, #0x88]          @ 020BB480 88208de5
    str      r0, [sp, #0x8c]          @ 020BB484 8c008de5
    mov      r4, #6                   @ 020BB488 0640a0e3
loc_020BB48C:
    ldm      r6!, {r0, r1, r2, r3}    @ 020BB48C 0f00b6e8
    stm      r5!, {r0, r1, r2, r3}    @ 020BB490 0f00a5e8
    subs     r4, r4, #1               @ 020BB494 014054e2
    bne      loc_020BB48C             @ 020BB498 fbffff1a
    mov      r4, #0                   @ 020BB49C 0040a0e3
    ldm      r6, {r0, r1, r2}         @ 020BB4A0 070096e8
    stm      r5, {r0, r1, r2}         @ 020BB4A4 070085e8
    mov      r0, r4                   @ 020BB4A8 0400a0e1
    ldm      r7, {r1, r2, r3}         @ 020BB4AC 0e0097e8
    bl       sub_020BAAD0             @ 020BB4B0 86fdffeb
    ldr      r0, [pc, #0x8c]          @ 020BB4B4 8c009fe5
    sub      r5, sp, #0xc             @ 020BB4B8 0c504de2
    ldr      r6, [r0, #0x30]          @ 020BB4BC 306090e5
    ldr      r3, [r0, #0x48]          @ 020BB4C0 483090e5
    ldr      r2, [r0, #0x38]          @ 020BB4C4 382090e5
    ldr      r1, [r0, #0x40]          @ 020BB4C8 401090e5
    ldr      r0, [r0, #0x50]          @ 020BB4CC 500090e5
    mov      r8, #2                   @ 020BB4D0 0280a0e3
    mov      r7, #5                   @ 020BB4D4 0570a0e3
    add      lr, sp, #0x60            @ 020BB4D8 60e08de2
    mov      ip, r5                   @ 020BB4DC 05c0a0e1
    str      r8, [sp, #0x64]          @ 020BB4E0 64808de5
    str      r4, [sp, #0x60]          @ 020BB4E4 60408de5
    str      r4, [sp, #0x68]          @ 020BB4E8 68408de5
    str      r4, [sp, #0x6c]          @ 020BB4EC 6c408de5
    str      r4, [sp, #0x70]          @ 020BB4F0 70408de5
    str      r7, [sp, #0x74]          @ 020BB4F4 74708de5
    str      r6, [sp, #0x7c]          @ 020BB4F8 7c608de5
    str      r3, [sp, #0x80]          @ 020BB4FC 80308de5
    str      r2, [sp, #0x84]          @ 020BB500 84208de5
    str      r1, [sp, #0x88]          @ 020BB504 88108de5
    str      r0, [sp, #0x8c]          @ 020BB508 8c008de5
    mov      r4, #6                   @ 020BB50C 0640a0e3
loc_020BB510:
    ldm      lr!, {r0, r1, r2, r3}    @ 020BB510 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 020BB514 0f00ace8
    subs     r4, r4, #1               @ 020BB518 014054e2
    bne      loc_020BB510             @ 020BB51C fbffff1a
    ldm      lr, {r0, r1, r2}         @ 020BB520 07009ee8
    stm      ip, {r0, r1, r2}         @ 020BB524 07008ce8
    mov      r0, #1                   @ 020BB528 0100a0e3
    ldm      r5, {r1, r2, r3}         @ 020BB52C 0e0095e8
    bl       sub_020BAAD0             @ 020BB530 66fdffeb
    bl       sub_020BAA78             @ 020BB534 4ffdffeb
    mov      r0, #0                   @ 020BB538 0000a0e3
    bl       sub_020BAD10             @ 020BB53C f3fdffeb
    add      sp, sp, #0xcc            @ 020BB540 ccd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020BB544 f083bde8
    .word    0x0223AEA4          @ 020BB548
    .word    0xE12FFF1E          @ 020BB54C

@ ======================================================================
@ sub_020BB550  [arm]  addr=0x020BB550 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB550:
    .arm
    push     {r3, lr}                 @ 020BB550 08402de9
    ldr      r2, [pc, #8]             @ 020BB554 08209fe5 | ptr 0x0215A38C
    ldr      r1, [r2, r1, lsl #2]     @ 020BB558 011192e7
    blx      r1                       @ 020BB55C 31ff2fe1
    pop      {r3, pc}                 @ 020BB560 0880bde8
    .word    0x0215A38C          @ 020BB564

@ ======================================================================
@ sub_020BB568  [arm]  addr=0x020BB568 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BB568:
    .arm
    push     {r3, lr}                 @ 020BB568 08402de9
    sub      r2, r1, #1               @ 020BB56C 012041e2
    ldr      r1, [pc, #0xc]           @ 020BB570 0c109fe5 | ptr 0x0215A70C
    add      r0, r2, r0, lsl #1       @ 020BB574 800082e0
    ldr      r0, [r1, r0, lsl #2]     @ 020BB578 000191e7
    blx      r0                       @ 020BB57C 30ff2fe1
    pop      {r3, pc}                 @ 020BB580 0880bde8
    .word    0x0215A70C          @ 020BB584

@ ======================================================================
@ sub_020BB588  [arm]  addr=0x020BB588 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020BB588:
    .arm
    push     {r0, r1, r2, r3}         @ 020BB588 0f002de9

@ ======================================================================
@ sub_020BB58C  [arm]  addr=0x020BB58C size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BB58C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BB58C f0472de9
    ldr      r1, [pc, #0x470]         @ 020BB590 70149fe5
    mov      r4, r0                   @ 020BB594 0040a0e1
    ldr      r0, [r1, r4, lsl #2]     @ 020BB598 040191e7
    cmp      r0, #0                   @ 020BB59C 000050e3
    mvnne    r0, #0                   @ 020BB5A0 0000e013
    popne    {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BB5A4 f047bd18
    addne    sp, sp, #0x10            @ 020BB5A8 10d08d12
    bxne     lr                       @ 020BB5AC 1eff2f11
    ldr      r0, [pc, #0x454]         @ 020BB5B0 54049fe5 | func pointer
    mov      r1, #0x200               @ 020BB5B4 021ca0e3
    bl       task_create              @ 020BB5B8 9bf6feeb
    mov      r8, r0                   @ 020BB5BC 0080a0e1
    ldr      r1, [sp, #0x24]          @ 020BB5C0 24109de5
    str      r4, [r8, #0x1c]          @ 020BB5C4 1c4088e5
    str      r1, [r8, #0x20]          @ 020BB5C8 201088e5
    ldr      r0, [sp, #0x28]          @ 020BB5CC 28009de5
    ldr      r1, [sp, #0x2c]          @ 020BB5D0 2c109de5
    str      r0, [r8, #0x24]          @ 020BB5D4 240088e5
    str      r1, [r8, #0x28]          @ 020BB5D8 281088e5
    ldr      r0, [sp, #0x30]          @ 020BB5DC 30009de5
    ldr      r1, [sp, #0x34]          @ 020BB5E0 34109de5
    str      r0, [r8, #0x2c]          @ 020BB5E4 2c0088e5
    str      r1, [r8, #0x30]          @ 020BB5E8 301088e5
    ldr      r0, [sp, #0x38]          @ 020BB5EC 38009de5
    ldrsh    r1, [sp, #0x3c]          @ 020BB5F0 fc13dde1
    str      r0, [r8, #0x34]          @ 020BB5F4 340088e5
    ldrsh    r0, [sp, #0x3e]          @ 020BB5F8 fe03dde1
    strh     r1, [r8, #0x38]          @ 020BB5FC b813c8e1
    ldr      r1, [sp, #0x40]          @ 020BB600 40109de5
    strh     r0, [r8, #0x3a]          @ 020BB604 ba03c8e1
    str      r1, [r8, #0x3c]          @ 020BB608 3c1088e5
    ldr      r0, [sp, #0x44]          @ 020BB60C 44009de5
    ldr      r1, [sp, #0x48]          @ 020BB610 48109de5
    str      r0, [r8, #0x40]          @ 020BB614 400088e5
    str      r1, [r8, #0x44]          @ 020BB618 441088e5
    ldr      r0, [sp, #0x4c]          @ 020BB61C 4c009de5
    ldr      r1, [sp, #0x50]          @ 020BB620 50109de5
    str      r0, [r8, #0x48]          @ 020BB624 480088e5
    str      r1, [r8, #0x4c]          @ 020BB628 4c1088e5
    ldr      r0, [sp, #0x54]          @ 020BB62C 54009de5
    ldr      r1, [sp, #0x58]          @ 020BB630 58109de5
    str      r0, [r8, #0x50]          @ 020BB634 500088e5
    str      r1, [r8, #0x54]          @ 020BB638 541088e5
    ldr      r0, [sp, #0x5c]          @ 020BB63C 5c009de5
    ldr      r1, [sp, #0x60]          @ 020BB640 60109de5
    str      r0, [r8, #0x58]          @ 020BB644 580088e5
    str      r1, [r8, #0x5c]          @ 020BB648 5c1088e5
    ldr      r0, [sp, #0x74]          @ 020BB64C 74009de5
    ldr      r1, [sp, #0x64]          @ 020BB650 64109de5
    str      r0, [r8, #0x70]          @ 020BB654 700088e5
    str      r1, [r8, #0x60]          @ 020BB658 601088e5
    ldr      r0, [sp, #0x68]          @ 020BB65C 68009de5
    ldr      r1, [sp, #0x6c]          @ 020BB660 6c109de5
    str      r0, [r8, #0x64]          @ 020BB664 640088e5
    ldr      r0, [sp, #0x70]          @ 020BB668 70009de5
    str      r1, [r8, #0x68]          @ 020BB66C 681088e5
    str      r0, [r8, #0x6c]          @ 020BB670 6c0088e5
    mov      r5, #0                   @ 020BB674 0050a0e3
    add      r3, sp, #0x24            @ 020BB678 24308de2

@ ======================================================================
@ sub_020BB67C  [arm]  addr=0x020BB67C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB67C, heap_alloc, alloc_count_inc
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB67C:
    .arm
    add      r2, r3, r5, lsl #2       @ 020BB67C 052183e0
    add      r0, r5, #1               @ 020BB680 010085e2
    lsl      r0, r0, #0x10            @ 020BB684 0008a0e1
    add      r1, r8, r5, lsl #2       @ 020BB688 051188e0
    ldr      r2, [r2, #0x54]          @ 020BB68C 542092e5
    asr      r5, r0, #0x10            @ 020BB690 4058a0e1
    str      r2, [r1, #0x74]          @ 020BB694 742081e5
    cmp      r5, #6                   @ 020BB698 060055e3
    blt      sub_020BB67C             @ 020BB69C f6ffffba
    ldr      r0, [pc, #0x368]         @ 020BB6A0 68039fe5
    mov      r1, #0x228               @ 020BB6A4 8a1fa0e3
    ldr      r0, [r0]                 @ 020BB6A8 000090e5
    mov      r2, #4                   @ 020BB6AC 0420a0e3
    bl       heap_alloc               @ 020BB6B0 05b4fdeb
    movs     r5, r0                   @ 020BB6B4 0050b0e1
    beq      loc_020BB6C0             @ 020BB6B8 0000000a
    bl       alloc_count_inc          @ 020BB6BC 95fafeeb
loc_020BB6C0:
    str      r5, [r8, #0x8c]          @ 020BB6C0 8c5088e5
    ldr      r5, [pc, #0x344]         @ 020BB6C4 44539fe5
    mov      sl, #0                   @ 020BB6C8 00a0a0e3
    mov      r7, #0x50                @ 020BB6CC 5070a0e3
    mov      r6, #4                   @ 020BB6D0 0460a0e3

@ ======================================================================
@ sub_020BB6D4  [arm]  addr=0x020BB6D4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020BB6D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB6D4:
    .arm
    ldr      r0, [r5]                 @ 020BB6D4 000095e5
    mov      r1, r7                   @ 020BB6D8 0710a0e1
    mov      r2, r6                   @ 020BB6DC 0620a0e1
    bl       heap_alloc               @ 020BB6E0 f9b3fdeb
    movs     sb, r0                   @ 020BB6E4 0090b0e1
    beq      loc_020BB6F0             @ 020BB6E8 0000000a
    bl       alloc_count_inc          @ 020BB6EC 89fafeeb
loc_020BB6F0:
    add      r0, sl, #1               @ 020BB6F0 01008ae2
    ldr      r1, [r8, #0x8c]          @ 020BB6F4 8c1098e5
    lsl      r0, r0, #0x10            @ 020BB6F8 0008a0e1
    str      sb, [r1, sl, lsl #2]     @ 020BB6FC 0a9181e7
    asr      sl, r0, #0x10            @ 020BB700 40a8a0e1
    cmp      sl, #0xa                 @ 020BB704 0a005ae3
    blt      sub_020BB6D4             @ 020BB708 f1ffffba
    mov      r2, #0                   @ 020BB70C 0020a0e3
    mov      r3, r2                   @ 020BB710 0230a0e1

@ ======================================================================
@ sub_020BB714  [arm]  addr=0x020BB714 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB714
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB714:
    .arm
    add      r0, r2, #1               @ 020BB714 010082e2
    ldr      r1, [r8, #0x8c]          @ 020BB718 8c1098e5
    lsl      r0, r0, #0x10            @ 020BB71C 0008a0e1
    add      r1, r1, r2, lsl #2       @ 020BB720 021181e0
    asr      r2, r0, #0x10            @ 020BB724 4028a0e1
    str      r3, [r1, #0xf4]          @ 020BB728 f43081e5
    cmp      r2, #0xc                 @ 020BB72C 0c0052e3
    blt      sub_020BB714             @ 020BB730 f7ffffba
    mov      r2, #0                   @ 020BB734 0020a0e3

@ ======================================================================
@ sub_020BB738  [arm]  addr=0x020BB738 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB738
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB738:
    .arm
    add      r0, r3, #1               @ 020BB738 010083e2
    ldr      r1, [r8, #0x8c]          @ 020BB73C 8c1098e5
    lsl      r0, r0, #0x10            @ 020BB740 0008a0e1
    add      r1, r1, r3, lsl #2       @ 020BB744 031181e0
    asr      r3, r0, #0x10            @ 020BB748 4038a0e1
    str      r2, [r1, #0x124]         @ 020BB74C 242181e5
    cmp      r3, #0x18                @ 020BB750 180053e3
    blt      sub_020BB738             @ 020BB754 f7ffffba
    mov      r3, #0                   @ 020BB758 0030a0e3

@ ======================================================================
@ sub_020BB75C  [arm]  addr=0x020BB75C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB75C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB75C:
    .arm
    add      r0, r2, #1               @ 020BB75C 010082e2
    ldr      r1, [r8, #0x8c]          @ 020BB760 8c1098e5
    lsl      r0, r0, #0x10            @ 020BB764 0008a0e1
    add      r1, r1, r2, lsl #2       @ 020BB768 021181e0
    asr      r2, r0, #0x10            @ 020BB76C 4028a0e1
    str      r3, [r1, #0x184]         @ 020BB770 843181e5
    cmp      r2, #2                   @ 020BB774 020052e3
    blt      sub_020BB75C             @ 020BB778 f7ffffba
    mov      r1, #0                   @ 020BB77C 0010a0e3

@ ======================================================================
@ sub_020BB780  [arm]  addr=0x020BB780 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB780
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB780:
    .arm
    add      r0, r3, #1               @ 020BB780 010083e2
    ldr      r2, [r8, #0x8c]          @ 020BB784 8c2098e5
    lsl      r0, r0, #0x10            @ 020BB788 0008a0e1
    add      r2, r2, r3, lsl #2       @ 020BB78C 032182e0
    asr      r3, r0, #0x10            @ 020BB790 4038a0e1
    str      r1, [r2, #0x18c]         @ 020BB794 8c1182e5
    cmp      r3, #4                   @ 020BB798 040053e3
    blt      sub_020BB780             @ 020BB79C f7ffffba
    ldr      r0, [r8, #0x8c]          @ 020BB7A0 8c0098e5
    mvn      r2, #1                   @ 020BB7A4 0120e0e3
    str      r1, [r0, #0x1c4]         @ 020BB7A8 c41180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7AC 8c0098e5
    str      r1, [r0, #0x1c8]         @ 020BB7B0 c81180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7B4 8c0098e5
    str      r1, [r0, #0x1cc]         @ 020BB7B8 cc1180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7BC 8c0098e5
    str      r1, [r0, #0x1d4]         @ 020BB7C0 d41180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7C4 8c0098e5
    str      r2, [r0, #0x1d8]         @ 020BB7C8 d82180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7CC 8c0098e5
    str      r1, [r0, #0x1dc]         @ 020BB7D0 dc1180e5
    ldr      r0, [r8, #0x8c]          @ 020BB7D4 8c0098e5
    add      r0, r0, #0x100           @ 020BB7D8 010c80e2
    strh     r1, [r0, #0xe8]          @ 020BB7DC b81ec0e1
    ldr      r0, [r8, #0x8c]          @ 020BB7E0 8c0098e5
    add      r0, r0, #0x100           @ 020BB7E4 010c80e2
    strh     r1, [r0, #0xea]          @ 020BB7E8 ba1ec0e1
    ldr      r0, [r8, #0x8c]          @ 020BB7EC 8c0098e5
    add      r0, r0, #0x100           @ 020BB7F0 010c80e2
    strh     r1, [r0, #0xec]          @ 020BB7F4 bc1ec0e1
    ldr      r0, [r8, #0x8c]          @ 020BB7F8 8c0098e5
    add      r0, r0, #0x100           @ 020BB7FC 010c80e2
    strh     r1, [r0, #0xee]          @ 020BB800 be1ec0e1
    mov      r0, #0                   @ 020BB804 0000a0e3

@ ======================================================================
@ sub_020BB808  [arm]  addr=0x020BB808 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB808
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB808:
    .arm
    ldr      r2, [r8, #0x8c]          @ 020BB808 8c2098e5
    add      r3, r1, #1               @ 020BB80C 013081e2
    add      r2, r2, r1, lsl #1       @ 020BB810 812082e0
    add      r2, r2, #0x100           @ 020BB814 012c82e2
    strh     r0, [r2, #0xf0]          @ 020BB818 b00fc2e1
    ldr      r2, [r8, #0x8c]          @ 020BB81C 8c2098e5
    lsl      r3, r3, #0x10            @ 020BB820 0338a0e1
    add      r1, r2, r1, lsl #1       @ 020BB824 811082e0
    add      r2, r1, #0x200           @ 020BB828 022c81e2
    asr      r1, r3, #0x10            @ 020BB82C 4318a0e1
    strh     r0, [r2]                 @ 020BB830 b000c2e1
    cmp      r1, #8                   @ 020BB834 080051e3
    blt      sub_020BB808             @ 020BB838 f2ffffba
    ldr      r1, [r8, #0x8c]          @ 020BB83C 8c1098e5
    mov      r5, #0                   @ 020BB840 0050a0e3
    add      r1, r1, #0x200           @ 020BB844 021c81e2
    strh     r0, [r1, #0x10]          @ 020BB848 b001c1e1
    ldr      r1, [r8, #0x8c]          @ 020BB84C 8c1098e5
    add      r1, r1, #0x200           @ 020BB850 021c81e2
    strh     r0, [r1, #0x12]          @ 020BB854 b201c1e1
    ldr      r1, [r8, #0x8c]          @ 020BB858 8c1098e5
    add      r1, r1, #0x200           @ 020BB85C 021c81e2
    strh     r0, [r1, #0x14]          @ 020BB860 b401c1e1
    ldr      r1, [r8, #0x8c]          @ 020BB864 8c1098e5
    add      r1, r1, #0x200           @ 020BB868 021c81e2
    strh     r0, [r1, #0x16]          @ 020BB86C b601c1e1

@ ======================================================================
@ sub_020BB870  [arm]  addr=0x020BB870 size=0x1AC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BB870, sub_020B8370, sub_02080E98, sub_02080EAC, sub_020C82E4, sub_020BB550
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BB870:
    .arm
    ldr      r2, [r8, #0x8c]          @ 020BB870 8c2098e5
    add      r1, r0, #1               @ 020BB874 011080e2
    add      r2, r2, r0, lsl #1       @ 020BB878 802082e0
    lsl      r0, r1, #0x10            @ 020BB87C 0108a0e1
    add      r1, r2, #0x200           @ 020BB880 021c82e2
    asr      r0, r0, #0x10            @ 020BB884 4008a0e1
    strh     r5, [r1, #0x18]          @ 020BB888 b851c1e1
    cmp      r0, #4                   @ 020BB88C 040050e3
    blt      sub_020BB870             @ 020BB890 f6ffffba
    ldr      r0, [r8, #0x8c]          @ 020BB894 8c0098e5
    ldr      r1, [pc, #0x174]         @ 020BB898 74119fe5 | func pointer
    str      r5, [r0, #0x220]         @ 020BB89C 205280e5
    ldr      r2, [r8, #0x8c]          @ 020BB8A0 8c2098e5
    ldr      r0, [pc, #0x15c]         @ 020BB8A4 5c019fe5
    str      r5, [r2, #0x224]         @ 020BB8A8 245282e5
    str      r1, [r8, #0x10]          @ 020BB8AC 101088e5
    ldr      r2, [r8, #0x14]          @ 020BB8B0 142098e5
    mov      r1, r5                   @ 020BB8B4 0510a0e1
    str      r2, [r0, r4, lsl #2]     @ 020BB8B8 042180e7
    ldr      r0, [r8, #0x20]          @ 020BB8BC 200098e5
    bl       sub_020B8370             @ 020BB8C0 aaf2ffeb
    mov      r6, #1                   @ 020BB8C4 0160a0e3
    ldr      r0, [r8, #0x20]          @ 020BB8C8 200098e5
    mov      r1, r6                   @ 020BB8CC 0610a0e1
    bl       sub_020B8370             @ 020BB8D0 a6f2ffeb
    ldr      r0, [r8, #0x20]          @ 020BB8D4 200098e5
    mov      r1, #2                   @ 020BB8D8 0210a0e3
    bl       sub_020B8370             @ 020BB8DC a3f2ffeb
    ldr      r0, [r8, #0x24]          @ 020BB8E0 240098e5
    cmp      r0, #1                   @ 020BB8E4 010050e3
    ldr      r0, [r8, #0x20]          @ 020BB8E8 200098e5
    bne      loc_020BB958             @ 020BB8EC 1900001a
    cmp      r0, #0                   @ 020BB8F0 000050e3
    bne      loc_020BB904             @ 020BB8F4 0200001a
    mov      r0, r5                   @ 020BB8F8 0500a0e1
    bl       sub_02080E98             @ 020BB8FC 6515ffeb
    b        loc_020BB914             @ 020BB900 030000ea
loc_020BB904:
    cmp      r0, #1                   @ 020BB904 010050e3
    bne      loc_020BB918             @ 020BB908 0200001a
    mov      r0, r5                   @ 020BB90C 0500a0e1
    bl       sub_02080EAC             @ 020BB910 6515ffeb
loc_020BB914:
    mov      r5, r0                   @ 020BB914 0050a0e1
loc_020BB918:
    ldr      r0, [r8, #0x8c]          @ 020BB918 8c0098e5
    str      r5, [r0, #0xe8]          @ 020BB91C e85080e5
    ldr      r0, [r8, #0x20]          @ 020BB920 200098e5
    cmp      r0, #0                   @ 020BB924 000050e3
    bne      loc_020BB938             @ 020BB928 0200001a
    mov      r0, #1                   @ 020BB92C 0100a0e3
    bl       sub_02080E98             @ 020BB930 5815ffeb
    b        loc_020BB94C             @ 020BB934 040000ea
loc_020BB938:
    cmp      r0, #1                   @ 020BB938 010050e3
    movne    r0, #0                   @ 020BB93C 0000a013
    bne      loc_020BB94C             @ 020BB940 0100001a
    mov      r0, #1                   @ 020BB944 0100a0e3
    bl       sub_02080EAC             @ 020BB948 5715ffeb
loc_020BB94C:
    ldr      r1, [r8, #0x8c]          @ 020BB94C 8c1098e5
    str      r0, [r1, #0xec]          @ 020BB950 ec0081e5
    b        loc_020BB9BC             @ 020BB954 180000ea
loc_020BB958:
    cmp      r0, #0                   @ 020BB958 000050e3
    bne      loc_020BB96C             @ 020BB95C 0200001a
    mov      r0, r6                   @ 020BB960 0600a0e1
    bl       sub_02080E98             @ 020BB964 4b15ffeb
    b        loc_020BB97C             @ 020BB968 030000ea
loc_020BB96C:
    cmp      r0, #1                   @ 020BB96C 010050e3
    bne      loc_020BB980             @ 020BB970 0200001a
    mov      r0, r6                   @ 020BB974 0600a0e1
    bl       sub_02080EAC             @ 020BB978 4b15ffeb
loc_020BB97C:
    mov      r5, r0                   @ 020BB97C 0050a0e1
loc_020BB980:
    ldr      r0, [r8, #0x8c]          @ 020BB980 8c0098e5
    str      r5, [r0, #0xec]          @ 020BB984 ec5080e5
    ldr      r0, [r8, #0x20]          @ 020BB988 200098e5
    cmp      r0, #0                   @ 020BB98C 000050e3
    bne      loc_020BB9A0             @ 020BB990 0200001a
    mov      r0, #2                   @ 020BB994 0200a0e3
    bl       sub_02080E98             @ 020BB998 3e15ffeb
    b        loc_020BB9B4             @ 020BB99C 040000ea
loc_020BB9A0:
    cmp      r0, #1                   @ 020BB9A0 010050e3
    movne    r0, #0                   @ 020BB9A4 0000a013
    bne      loc_020BB9B4             @ 020BB9A8 0100001a
    mov      r0, #2                   @ 020BB9AC 0200a0e3
    bl       sub_02080EAC             @ 020BB9B0 3d15ffeb
loc_020BB9B4:
    ldr      r1, [r8, #0x8c]          @ 020BB9B4 8c1098e5
    str      r0, [r1, #0xf0]          @ 020BB9B8 f00081e5
loc_020BB9BC:
    ldr      r0, [r8, #0x40]          @ 020BB9BC 400098e5
    ldrh     r0, [r0]                 @ 020BB9C0 b000d0e1
    tst      r0, #0x40                @ 020BB9C4 400010e3
    bne      loc_020BB9D8             @ 020BB9C8 0200001a
    lsl      r0, r4, #0x10            @ 020BB9CC 0408a0e1
    asr      r0, r0, #0x10            @ 020BB9D0 4008a0e1
    bl       sub_020C82E4             @ 020BB9D4 423200eb
loc_020BB9D8:
    ldr      r3, [r8, #0x40]          @ 020BB9D8 403098e5
    ldr      r1, [pc, #0x34]          @ 020BB9DC 34109fe5
    ldrh     r2, [r3]                 @ 020BB9E0 b020d3e1
    mov      r0, r8                   @ 020BB9E4 0800a0e1
    and      r1, r2, r1               @ 020BB9E8 011002e0
    strh     r1, [r3]                 @ 020BB9EC b010c3e1
    ldr      r1, [r8, #0x34]          @ 020BB9F0 341098e5
    bl       sub_020BB550             @ 020BB9F4 d5feffeb
    mov      r0, #0                   @ 020BB9F8 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BB9FC f047bde8
    add      sp, sp, #0x10            @ 020BBA00 10d08de2
    bx       lr                       @ 020BBA04 1eff2fe1
    .word    0x0223AFE4          @ 020BBA08
    .word    0x020BBAC0          @ 020BBA0C | func pointer -> sub_020BBAC0
    .word    0x02173614          @ 020BBA10
    .word    0x020BBAF4          @ 020BBA14 | func pointer -> sub_020BBAF4
    .word    0x0000FFBF          @ 020BBA18

@ ======================================================================
@ sub_020BBA1C  [arm]  addr=0x020BBA1C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020BBA1C:
    .arm
    ldr      r1, [pc, #0x10]          @ 020BBA1C 10109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020BBA20 000191e7
    cmp      r0, #0                   @ 020BBA24 000050e3
    moveq    r0, #1                   @ 020BBA28 0100a003
    movne    r0, #0                   @ 020BBA2C 0000a013
    bx       lr                       @ 020BBA30 1eff2fe1
    .word    0x0223AFE4          @ 020BBA34

@ ======================================================================
@ sub_020BBA38  [arm]  addr=0x020BBA38 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BBA38:
    .arm
    push     {r3, lr}                 @ 020BBA38 08402de9
    ldr      r1, [pc, #0xc]           @ 020BBA3C 0c109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020BBA40 000191e7
    bl       task_find_by_id          @ 020BBA44 c4f5feeb
    bl       sub_02079118             @ 020BBA48 b2f5feeb
    pop      {r3, pc}                 @ 020BBA4C 0880bde8
    .word    0x0223AFE4          @ 020BBA50

@ ======================================================================
@ sub_020BBA54  [arm]  addr=0x020BBA54 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 27 known site(s)
@ ======================================================================
sub_020BBA54:
    .arm
    push     {r0, r1, r2, r3}         @ 020BBA54 0f002de9

@ ======================================================================
@ sub_020BBA58  [arm]  addr=0x020BBA58 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BBA58:
    .arm
    push     {r3, lr}                 @ 020BBA58 08402de9
    ldr      r1, [pc, #0x3c]          @ 020BBA5C 3c109fe5
    ldr      r0, [r1, r0, lsl #2]     @ 020BBA60 000191e7
    bl       task_find_by_id          @ 020BBA64 bcf5feeb
    add      r1, sp, #0xc             @ 020BBA68 0c108de2
    mov      ip, r0                   @ 020BBA6C 00c0a0e1
    sub      lr, sp, #0xc             @ 020BBA70 0ce04de2
    ldm      r1, {r0, r1, r2, r3}     @ 020BBA74 0f0091e8
    stm      lr, {r0, r1, r2, r3}     @ 020BBA78 0f008ee8
    ldr      r2, [ip, #0x34]          @ 020BBA7C 34209ce5
    ldr      r1, [pc, #0x1c]          @ 020BBA80 1c109fe5 | ptr 0x0215A54C
    mov      r0, ip                   @ 020BBA84 0c00a0e1
    ldr      ip, [r1, r2, lsl #2]     @ 020BBA88 02c191e7
    ldm      lr, {r1, r2, r3}         @ 020BBA8C 0e009ee8
    blx      ip                       @ 020BBA90 3cff2fe1
    pop      {r3, lr}                 @ 020BBA94 0840bde8
    add      sp, sp, #0x10            @ 020BBA98 10d08de2
    bx       lr                       @ 020BBA9C 1eff2fe1
    .word    0x0223AFE4          @ 020BBAA0
    .word    0x0215A54C          @ 020BBAA4

@ ======================================================================
@ sub_020BBAA8  [arm]  addr=0x020BBAA8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_020BBAA8:
    .arm
    ldr      r1, [pc, #8]             @ 020BBAA8 08109fe5
    ldr      ip, [pc, #8]             @ 020BBAAC 08c09fe5 | func pointer
    ldr      r0, [r1, r0, lsl #2]     @ 020BBAB0 000191e7
    bx       ip                       @ 020BBAB4 1cff2fe1
    .word    0x0223AFE4          @ 020BBAB8
    .word    0x0207915C          @ 020BBABC | func pointer -> task_find_by_id

@ ======================================================================
@ sub_020BBAC0  [arm]  addr=0x020BBAC0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020BB568, sub_020BBE2C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BBAC0:
    .arm
    push     {r4, lr}                 @ 020BBAC0 10402de9
    bl       task_get_current         @ 020BBAC4 9df5feeb
    mov      r4, r0                   @ 020BBAC8 0040a0e1
    ldr      r0, [r4, #0x34]          @ 020BBACC 340094e5
    mov      r1, #1                   @ 020BBAD0 0110a0e3
    bl       sub_020BB568             @ 020BBAD4 a3feffeb
    ldr      r2, [r4, #0x8c]          @ 020BBAD8 8c2094e5
    mov      r0, r4                   @ 020BBADC 0400a0e1
    ldr      r1, [r2, #0x1dc]         @ 020BBAE0 dc1192e5
    add      r1, r1, #1               @ 020BBAE4 011081e2
    str      r1, [r2, #0x1dc]         @ 020BBAE8 dc1182e5
    bl       sub_020BBE2C             @ 020BBAEC ce0000eb
    pop      {r4, pc}                 @ 020BBAF0 1080bde8

@ ======================================================================
@ sub_020BBAF4  [arm]  addr=0x020BBAF4 size=0x2B4  category=unknown
@   - Contains a loop
@   - Calls: task_get_current, sub_020BB568, sub_020C8050, gfx_draw_clipped, sub_02080EC0, sub_02080ED8, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BBAF4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020BBAF4 f0412de9
    sub      sp, sp, #0x10            @ 020BBAF8 10d04de2
    ldr      r4, [pc, #0x31c]         @ 020BBAFC 1c439fe5
    mov      r5, #0                   @ 020BBB00 0050a0e3
    bl       task_get_current         @ 020BBB04 8df5feeb
    mov      r6, r0                   @ 020BBB08 0060a0e1
    ldr      r0, [r6, #0x34]          @ 020BBB0C 340096e5
    mov      r1, #2                   @ 020BBB10 0210a0e3
    bl       sub_020BB568             @ 020BBB14 93feffeb
    ldr      r0, [r6, #0x40]          @ 020BBB18 400096e5
    ldrh     r0, [r0]                 @ 020BBB1C b000d0e1
    tst      r0, #0x80                @ 020BBB20 800010e3
    bne      loc_020BBB58             @ 020BBB24 0b00001a
    ldr      r0, [r6, #0x3c]          @ 020BBB28 3c0096e5
    ldr      r2, [r6, #0x34]          @ 020BBB2C 342096e5
    ldr      r1, [r0]                 @ 020BBB30 001090e5
    lsl      r0, r2, #0x10            @ 020BBB34 0208a0e1
    lsl      r1, r1, #0x10            @ 020BBB38 0118a0e1
    add      r2, sp, #0xc             @ 020BBB3C 0c208de2
    asr      r0, r0, #0x10            @ 020BBB40 4008a0e1
    asr      r1, r1, #0x10            @ 020BBB44 4118a0e1
    bl       sub_020C8050             @ 020BBB48 403100eb
    ldrsh    r1, [sp, #0xe]           @ 020BBB4C fe10dde1
    ldr      r0, [r6, #0x4c]          @ 020BBB50 4c0096e5
    strh     r1, [r0]                 @ 020BBB54 b010c0e1
loc_020BBB58:
    ldr      r2, [r6, #0x40]          @ 020BBB58 402096e5
    ldr      r0, [pc, #0x2c0]         @ 020BBB5C c0029fe5
    ldrh     r1, [r2]                 @ 020BBB60 b010d2e1
    and      r0, r1, r0               @ 020BBB64 000001e0
    strh     r0, [r2]                 @ 020BBB68 b000c2e1
    ldr      r0, [r6, #0x40]          @ 020BBB6C 400096e5
    ldrh     r0, [r0]                 @ 020BBB70 b000d0e1
    tst      r0, #0x1000              @ 020BBB74 010a10e3
    bne      loc_020BBC04             @ 020BBB78 2100001a
    ldr      r0, [r6, #0x24]          @ 020BBB7C 240096e5
    mov      r7, #0x20                @ 020BBB80 2070a0e3
    str      r7, [sp]                 @ 020BBB84 00708de5
    str      r7, [sp, #4]             @ 020BBB88 04708de5
    cmp      r0, #1                   @ 020BBB8C 010050e3
    str      r5, [sp, #8]             @ 020BBB90 08508de5
    bne      loc_020BBBD0             @ 020BBB94 0d00001a
    ldr      r0, [r6, #0x20]          @ 020BBB98 200096e5
    mov      r1, r5                   @ 020BBB9C 0510a0e1
    mov      r2, r5                   @ 020BBBA0 0520a0e1
    mov      r3, r5                   @ 020BBBA4 0530a0e1
    bl       gfx_draw_clipped         @ 020BBBA8 5106ffeb
    str      r7, [sp]                 @ 020BBBAC 00708de5
    str      r7, [sp, #4]             @ 020BBBB0 04708de5
    str      r5, [sp, #8]             @ 020BBBB4 08508de5
    ldr      r0, [r6, #0x20]          @ 020BBBB8 200096e5
    mov      r2, r5                   @ 020BBBBC 0520a0e1
    mov      r3, r5                   @ 020BBBC0 0530a0e1
    mov      r1, #1                   @ 020BBBC4 0110a0e3
    bl       gfx_draw_clipped         @ 020BBBC8 4906ffeb
    b        loc_020BBC04             @ 020BBBCC 0c0000ea
loc_020BBBD0:
    ldr      r0, [r6, #0x20]          @ 020BBBD0 200096e5
    mov      r2, r5                   @ 020BBBD4 0520a0e1
    mov      r3, r5                   @ 020BBBD8 0530a0e1
    mov      r1, #1                   @ 020BBBDC 0110a0e3
    bl       gfx_draw_clipped         @ 020BBBE0 4306ffeb
    str      r7, [sp]                 @ 020BBBE4 00708de5
    str      r7, [sp, #4]             @ 020BBBE8 04708de5
    str      r5, [sp, #8]             @ 020BBBEC 08508de5
    ldr      r0, [r6, #0x20]          @ 020BBBF0 200096e5
    mov      r2, r5                   @ 020BBBF4 0520a0e1
    mov      r3, r5                   @ 020BBBF8 0530a0e1
    mov      r1, #2                   @ 020BBBFC 0210a0e3
    bl       gfx_draw_clipped         @ 020BBC00 3b06ffeb
loc_020BBC04:
    ldr      r0, [r6, #0x40]          @ 020BBC04 400096e5
    ldrh     r0, [r0]                 @ 020BBC08 b000d0e1
    tst      r0, #1                   @ 020BBC0C 010010e3
    beq      loc_020BBC34             @ 020BBC10 0700000a
    mov      r0, #0x20                @ 020BBC14 2000a0e3
    mov      r2, #0                   @ 020BBC18 0020a0e3
    str      r0, [sp]                 @ 020BBC1C 00008de5
    stmib    sp, {r0, r2}             @ 020BBC20 05008de9
    ldr      r0, [r6, #0x20]          @ 020BBC24 200096e5
    mov      r3, r2                   @ 020BBC28 0230a0e1
    mov      r1, #3                   @ 020BBC2C 0310a0e3
    bl       gfx_draw_clipped         @ 020BBC30 2f06ffeb
loc_020BBC34:
    ldr      r0, [r6, #0x24]          @ 020BBC34 240096e5
    ldr      r1, [r6, #0x8c]          @ 020BBC38 8c1096e5
    cmp      r0, #1                   @ 020BBC3C 010050e3
    ldr      r0, [r6, #0x20]          @ 020BBC40 200096e5
    bne      loc_020BBCA0             @ 020BBC44 1500001a
    ldr      r1, [r1, #0xe8]          @ 020BBC48 e81091e5
    cmp      r0, #0                   @ 020BBC4C 000050e3
    bne      loc_020BBC60             @ 020BBC50 0200001a
    mov      r0, #0                   @ 020BBC54 0000a0e3
    bl       sub_02080EC0             @ 020BBC58 9814ffeb
    b        loc_020BBC70             @ 020BBC5C 030000ea
loc_020BBC60:
    cmp      r0, #1                   @ 020BBC60 010050e3
    bne      loc_020BBC70             @ 020BBC64 0100001a
    mov      r0, #0                   @ 020BBC68 0000a0e3
    bl       sub_02080ED8             @ 020BBC6C 9914ffeb
loc_020BBC70:
    ldr      r1, [r6, #0x8c]          @ 020BBC70 8c1096e5
    ldr      r0, [r6, #0x20]          @ 020BBC74 200096e5
    ldr      r1, [r1, #0xec]          @ 020BBC78 ec1091e5
    cmp      r0, #0                   @ 020BBC7C 000050e3
    bne      loc_020BBC90             @ 020BBC80 0200001a
    mov      r0, #1                   @ 020BBC84 0100a0e3
loc_020BBC88:
    bl       sub_02080EC0             @ 020BBC88 8c14ffeb
    b        loc_020BBCF4             @ 020BBC8C 180000ea
loc_020BBC90:
    cmp      r0, #1                   @ 020BBC90 010050e3
    bne      loc_020BBCF4             @ 020BBC94 1600001a
    mov      r0, #1                   @ 020BBC98 0100a0e3
    b        loc_020BBCF0             @ 020BBC9C 130000ea
loc_020BBCA0:
    ldr      r1, [r1, #0xec]          @ 020BBCA0 ec1091e5
    cmp      r0, #0                   @ 020BBCA4 000050e3
    bne      loc_020BBCB8             @ 020BBCA8 0200001a
    mov      r0, #1                   @ 020BBCAC 0100a0e3
    bl       sub_02080EC0             @ 020BBCB0 8214ffeb
    b        loc_020BBCC8             @ 020BBCB4 030000ea
loc_020BBCB8:
    cmp      r0, #1                   @ 020BBCB8 010050e3
    bne      loc_020BBCC8             @ 020BBCBC 0100001a
    mov      r0, #1                   @ 020BBCC0 0100a0e3
    bl       sub_02080ED8             @ 020BBCC4 8314ffeb
loc_020BBCC8:
    ldr      r1, [r6, #0x8c]          @ 020BBCC8 8c1096e5
    ldr      r0, [r6, #0x20]          @ 020BBCCC 200096e5
    ldr      r1, [r1, #0xf0]          @ 020BBCD0 f01091e5
    cmp      r0, #0                   @ 020BBCD4 000050e3
    bne      loc_020BBCE4             @ 020BBCD8 0100001a
    mov      r0, #2                   @ 020BBCDC 0200a0e3
    b        loc_020BBC88             @ 020BBCE0 e8ffffea
loc_020BBCE4:
    cmp      r0, #1                   @ 020BBCE4 010050e3
    bne      loc_020BBCF4             @ 020BBCE8 0100001a
    mov      r0, #2                   @ 020BBCEC 0200a0e3
loc_020BBCF0:
    bl       sub_02080ED8             @ 020BBCF0 7814ffeb
loc_020BBCF4:
    ldr      r0, [r6, #0x8c]          @ 020BBCF4 8c0096e5
    ldr      r7, [r0, #0x220]         @ 020BBCF8 207290e5
    cmp      r7, #0                   @ 020BBCFC 000057e3
    beq      loc_020BBD20             @ 020BBD00 0600000a
    beq      loc_020BBD0C             @ 020BBD04 0000000a
    bl       alloc_count_dec          @ 020BBD08 08f9feeb
loc_020BBD0C:
    ldr      r0, [r4]                 @ 020BBD0C 000094e5
    mov      r1, r7                   @ 020BBD10 0710a0e1
    bl       heap_free                @ 020BBD14 78b2fdeb
    ldr      r0, [r6, #0x8c]          @ 020BBD18 8c0096e5
    str      r5, [r0, #0x220]         @ 020BBD1C 205280e5
loc_020BBD20:
    ldr      r0, [r6, #0x8c]          @ 020BBD20 8c0096e5
    ldr      r7, [r0, #0x224]         @ 020BBD24 247290e5
    cmp      r7, #0                   @ 020BBD28 000057e3
    beq      loc_020BBD4C             @ 020BBD2C 0600000a
    beq      loc_020BBD38             @ 020BBD30 0000000a
    bl       alloc_count_dec          @ 020BBD34 fdf8feeb
loc_020BBD38:
    ldr      r0, [r4]                 @ 020BBD38 000094e5
    mov      r1, r7                   @ 020BBD3C 0710a0e1
    bl       heap_free                @ 020BBD40 6db2fdeb
    ldr      r0, [r6, #0x8c]          @ 020BBD44 8c0096e5
    str      r5, [r0, #0x224]         @ 020BBD48 245280e5
loc_020BBD4C:
    ldr      r0, [r6, #0x8c]          @ 020BBD4C 8c0096e5
    ldr      r7, [r0, #0x1c4]         @ 020BBD50 c47190e5
    cmp      r7, #0                   @ 020BBD54 000057e3
    beq      loc_020BBD78             @ 020BBD58 0600000a
    beq      loc_020BBD64             @ 020BBD5C 0000000a
    bl       alloc_count_dec          @ 020BBD60 f2f8feeb
loc_020BBD64:
    ldr      r0, [r4]                 @ 020BBD64 000094e5
    mov      r1, r7                   @ 020BBD68 0710a0e1
    bl       heap_free                @ 020BBD6C 62b2fdeb
    ldr      r0, [r6, #0x8c]          @ 020BBD70 8c0096e5
    str      r5, [r0, #0x1c4]         @ 020BBD74 c45180e5
loc_020BBD78:
    ldr      r0, [r6, #0x8c]          @ 020BBD78 8c0096e5
    ldr      r7, [r0, #0x1c8]         @ 020BBD7C c87190e5
    cmp      r7, #0                   @ 020BBD80 000057e3
    beq      loc_020BBDA4             @ 020BBD84 0600000a
    beq      loc_020BBD90             @ 020BBD88 0000000a
    bl       alloc_count_dec          @ 020BBD8C e7f8feeb
loc_020BBD90:
    ldr      r0, [r4]                 @ 020BBD90 000094e5
    mov      r1, r7                   @ 020BBD94 0710a0e1
    bl       heap_free                @ 020BBD98 57b2fdeb
    ldr      r0, [r6, #0x8c]          @ 020BBD9C 8c0096e5
    str      r5, [r0, #0x1c8]         @ 020BBDA0 c85180e5
loc_020BBDA4:
    mov      r7, #0                   @ 020BBDA4 0070a0e3

@ ======================================================================
@ sub_020BBDA8  [arm]  addr=0x020BBDA8 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free, sub_020BBDA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BBDA8:
    .arm
    ldr      r0, [r6, #0x8c]          @ 020BBDA8 8c0096e5
    ldr      r8, [r0, r7, lsl #2]     @ 020BBDAC 078190e7
    cmp      r8, #0                   @ 020BBDB0 000058e3
    beq      loc_020BBDBC             @ 020BBDB4 0000000a
    bl       alloc_count_dec          @ 020BBDB8 dcf8feeb
loc_020BBDBC:
    ldr      r0, [r4]                 @ 020BBDBC 000094e5
    mov      r1, r8                   @ 020BBDC0 0810a0e1
    bl       heap_free                @ 020BBDC4 4cb2fdeb
    add      r0, r7, #1               @ 020BBDC8 010087e2
    ldr      r1, [r6, #0x8c]          @ 020BBDCC 8c1096e5
    lsl      r0, r0, #0x10            @ 020BBDD0 0008a0e1
    str      r5, [r1, r7, lsl #2]     @ 020BBDD4 075181e7
    asr      r7, r0, #0x10            @ 020BBDD8 4078a0e1
    cmp      r7, #0xa                 @ 020BBDDC 0a0057e3
    blt      sub_020BBDA8             @ 020BBDE0 f0ffffba
    ldr      r7, [r6, #0x8c]          @ 020BBDE4 8c7096e5
    cmp      r7, #0                   @ 020BBDE8 000057e3
    beq      loc_020BBDF4             @ 020BBDEC 0000000a
    bl       alloc_count_dec          @ 020BBDF0 cef8feeb
loc_020BBDF4:
    ldr      r0, [r4]                 @ 020BBDF4 000094e5
    mov      r1, r7                   @ 020BBDF8 0710a0e1
    bl       heap_free                @ 020BBDFC 3eb2fdeb
    str      r5, [r6, #0x8c]          @ 020BBE00 8c5086e5
    ldr      r2, [r6, #0x1c]          @ 020BBE04 1c2096e5
    ldr      r1, [pc, #0x18]          @ 020BBE08 18109fe5
    sub      r0, r5, #1               @ 020BBE0C 010045e2
    str      r5, [r1, r2, lsl #2]     @ 020BBE10 025181e7
    str      r0, [r6, #0x1c]          @ 020BBE14 1c0086e5
    add      sp, sp, #0x10            @ 020BBE18 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020BBE1C f081bde8
    .word    0x02173614          @ 020BBE20
    .word    0x0000FF7F          @ 020BBE24
    .word    0x0223AFE4          @ 020BBE28

@ ======================================================================
@ sub_020BBE2C  [arm]  addr=0x020BBE2C size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BBE2C:
    .arm
    ldr      r3, [r0, #0x8c]          @ 020BBE2C 8c3090e5
    ldr      r1, [r0, #0x3c]          @ 020BBE30 3c1090e5
    ldr      r2, [r3, #0x1d4]         @ 020BBE34 d42193e5
    bic      r2, r2, #0x10000000      @ 020BBE38 0122c2e3
    str      r2, [r3, #0x1d4]         @ 020BBE3C d42183e5
    ldr      r2, [r0, #0x8c]          @ 020BBE40 8c2090e5
    add      r2, r2, #0x200           @ 020BBE44 022c82e2
    ldrsh    r3, [r2, #0x16]          @ 020BBE48 f631d2e1
    sub      r3, r3, #1               @ 020BBE4C 013043e2
    strh     r3, [r2, #0x16]          @ 020BBE50 b631c2e1
    ldr      r2, [r0, #0x8c]          @ 020BBE54 8c2090e5
    add      r2, r2, #0x200           @ 020BBE58 022c82e2
    ldrsh    r3, [r2, #0x16]          @ 020BBE5C f631d2e1
    cmp      r3, #0                   @ 020BBE60 000053e3
    movle    r3, #0                   @ 020BBE64 0030a0d3
    strhle   r3, [r2, #0x16]          @ 020BBE68 b631c2d1
    ldr      r3, [r0, #0x8c]          @ 020BBE6C 8c3090e5
    ldr      r2, [r3, #0x1d8]         @ 020BBE70 d82193e5
    cmn      r2, #2                   @ 020BBE74 020072e3
    bxeq     lr                       @ 020BBE78 1eff2f01
    add      r0, r3, #0x200           @ 020BBE7C 020c83e2
    ldrsh    r0, [r0, #0x16]          @ 020BBE80 f601d0e1
    cmp      r0, #0                   @ 020BBE84 000050e3
    streq    r2, [r1]                 @ 020BBE88 00208105
    ldrne    r0, [r3, #0x1d4]         @ 020BBE8C d4019315
    orrne    r0, r0, #0x10000000      @ 020BBE90 01028013
    strne    r0, [r3, #0x1d4]         @ 020BBE94 d4018315
    bx       lr                       @ 020BBE98 1eff2fe1

@ ======================================================================
@ sub_020BBE9C  [arm]  addr=0x020BBE9C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA100, sub_020C7E50, sub_020CA148, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BBE9C:
    .arm
    push     {r4, r5, r6, lr}         @ 020BBE9C 70402de9
    sub      sp, sp, #8               @ 020BBEA0 08d04de2
    mov      r5, r0                   @ 020BBEA4 0050a0e1
    ldr      r0, [r5, #0x44]          @ 020BBEA8 440095e5
    mov      r4, #0                   @ 020BBEAC 0040a0e3
    ldrsh    r2, [r0]                 @ 020BBEB0 f020d0e1
    ldr      r1, [r5, #0x8c]          @ 020BBEB4 8c1095e5
    mov      r0, r4                   @ 020BBEB8 0400a0e1
    add      r2, r5, r2, lsl #2       @ 020BBEBC 022185e0
    ldr      r2, [r2, #0x74]          @ 020BBEC0 742092e5
    str      r2, [r1, #0x1cc]         @ 020BBEC4 cc2181e5
    bl       sub_020CA100             @ 020BBEC8 8c3800eb
    mov      r6, #1                   @ 020BBECC 0160a0e3
    mov      r1, r0                   @ 020BBED0 0010a0e1
    mov      r0, r5                   @ 020BBED4 0500a0e1
    mov      r2, r6                   @ 020BBED8 0620a0e1
    bl       sub_020C7E50             @ 020BBEDC db2f00eb
    mov      r0, r4                   @ 020BBEE0 0400a0e1
    bl       sub_020CA148             @ 020BBEE4 973800eb
    sub      r1, r6, #2               @ 020BBEE8 021046e2
    str      r1, [sp]                 @ 020BBEEC 00108de5
    str      r1, [sp, #4]             @ 020BBEF0 04108de5
    ldr      r1, [r5, #0x20]          @ 020BBEF4 201095e5
    ldr      r2, [r5, #0x24]          @ 020BBEF8 242095e5
    lsl      r1, r1, #0x10            @ 020BBEFC 0118a0e1
    asr      r1, r1, #0x10            @ 020BBF00 4118a0e1
    lsl      r2, r2, #0x10            @ 020BBF04 0228a0e1
    asr      r2, r2, #0x10            @ 020BBF08 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020BBF0C 283095e5
    lsl      r3, r3, #0x10            @ 020BBF10 0338a0e1
    asr      r3, r3, #0x10            @ 020BBF14 4338a0e1
    bl       sub_020B802C             @ 020BBF18 43f0ffeb
    mov      r0, r4                   @ 020BBF1C 0400a0e1
    bl       resource_ref_acquire     @ 020BBF20 8133ffeb
    mov      r0, #3                   @ 020BBF24 0300a0e3
    bl       resource_ref_acquire     @ 020BBF28 7f33ffeb

@ ======================================================================
@ sub_020BBF2C  [arm]  addr=0x020BBF2C size=0x130  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA138, sub_020B8320, sub_020BBF2C, sub_020C83D8, sub_020C6B4C, thunk_020CA114, sub_020C6D20, msg_alloc_slot ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BBF2C:
    .arm
    mov      r0, r4                   @ 020BBF2C 0400a0e1
    bl       thunk_020CA138           @ 020BBF30 803800eb
    ldr      r2, [r5, #0x28]          @ 020BBF34 282095e5
    mov      r1, r0                   @ 020BBF38 0010a0e1
    lsl      r0, r2, #0x10            @ 020BBF3C 0208a0e1
    asr      r0, r0, #0x10            @ 020BBF40 4008a0e1
    str      r0, [sp]                 @ 020BBF44 00008de5
    ldr      r0, [r5, #0x24]          @ 020BBF48 240095e5
    ldr      r6, [r5, #0x8c]          @ 020BBF4C 8c6095e5
    ldr      r2, [r5, #0x20]          @ 020BBF50 202095e5
    sub      r0, r0, #1               @ 020BBF54 010040e2
    lsl      r2, r2, #0x10            @ 020BBF58 0228a0e1
    lsl      r3, r0, #0x10            @ 020BBF5C 0038a0e1
    ldr      r0, [r6, r4, lsl #2]     @ 020BBF60 040196e7
    asr      r2, r2, #0x10            @ 020BBF64 4228a0e1
    asr      r3, r3, #0x10            @ 020BBF68 4338a0e1
    bl       sub_020B8320             @ 020BBF6C ebf0ffeb
    add      r0, r4, #1               @ 020BBF70 010084e2
    lsl      r0, r0, #0x10            @ 020BBF74 0008a0e1
    asr      r4, r0, #0x10            @ 020BBF78 4048a0e1
    cmp      r4, #7                   @ 020BBF7C 070054e3
    blt      sub_020BBF2C             @ 020BBF80 e9ffffba
    mov      r0, r5                   @ 020BBF84 0500a0e1
    mov      r1, #3                   @ 020BBF88 0310a0e3
    mov      r2, #7                   @ 020BBF8C 0720a0e3
    bl       sub_020C83D8             @ 020BBF90 103100eb
    mov      r6, #0                   @ 020BBF94 0060a0e3
    mov      r0, r5                   @ 020BBF98 0500a0e1
    mov      r1, r6                   @ 020BBF9C 0610a0e1
    bl       sub_020C6B4C             @ 020BBFA0 e92a00eb
    mov      r0, r6                   @ 020BBFA4 0600a0e1
    bl       thunk_020CA114           @ 020BBFA8 593800eb
    mov      r1, r0                   @ 020BBFAC 0010a0e1
    mov      r0, r5                   @ 020BBFB0 0500a0e1
    mov      r2, #5                   @ 020BBFB4 0520a0e3
    bl       sub_020C6D20             @ 020BBFB8 582b00eb
    bl       msg_alloc_slot           @ 020BBFBC 81a6ffeb
    ldr      r2, [r5, #0x8c]          @ 020BBFC0 8c2095e5
    mov      r1, r6                   @ 020BBFC4 0610a0e1
    str      r0, [r2, #0x18c]         @ 020BBFC8 8c0182e5
    ldr      r0, [r5, #0x8c]          @ 020BBFCC 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020BBFD0 8c0190e5
    bl       msg_setup_pack4          @ 020BBFD4 5e2901eb
    mov      r0, r5                   @ 020BBFD8 0500a0e1
    mov      r4, #1                   @ 020BBFDC 0140a0e3
    mov      r1, r4                   @ 020BBFE0 0410a0e1
    bl       format_020C80DC          @ 020BBFE4 3c3000eb
    mov      r0, r6                   @ 020BBFE8 0600a0e1
    bl       sub_020CA124             @ 020BBFEC 4c3800eb
    mov      r2, r0                   @ 020BBFF0 0020a0e1
    mov      r0, r5                   @ 020BBFF4 0500a0e1
    mov      r1, r4                   @ 020BBFF8 0410a0e1
    bl       sub_020C8144             @ 020BBFFC 503000eb
    sub      r3, r4, #2               @ 020BC000 023044e2
    ldr      r2, [r5, #0x8c]          @ 020BC004 8c2095e5
    mov      r1, r6                   @ 020BC008 0610a0e1
    ldr      r4, [r2, #0x18]          @ 020BC00C 184092e5
    mov      r2, r6                   @ 020BC010 0620a0e1
    str      r3, [sp]                 @ 020BC014 00308de5
    mov      r3, r6                   @ 020BC018 0630a0e1
    str      r0, [sp, #4]             @ 020BC01C 04008de5
    mov      r0, r4                   @ 020BC020 0400a0e1
    bl       sub_0208927C             @ 020BC024 9434ffeb
    mov      r0, r4                   @ 020BC028 0400a0e1
    bl       sub_020892A4             @ 020BC02C 9c34ffeb
    mov      r0, r5                   @ 020BC030 0500a0e1
    bl       sub_020C879C             @ 020BC034 d83100eb
    mov      r0, r5                   @ 020BC038 0500a0e1
    ldr      r1, [r5, #0x8c]          @ 020BC03C 8c1095e5
    ldr      r1, [r1, #0x1cc]         @ 020BC040 cc1191e5
    bl       sub_020BC108             @ 020BC044 2f0000eb
    add      sp, sp, #8               @ 020BC048 08d08de2
    pop      {r4, r5, r6, pc}         @ 020BC04C 7080bde8
    .word    0xE59FC000          @ 020BC050
    .word    0xE12FFF1C          @ 020BC054
    .word    0x02079140          @ 020BC058 | func pointer -> task_get_current

@ ======================================================================
@ sub_020BC05C  [arm]  addr=0x020BC05C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BC05C:
    .arm
    push     {r3, r4, r5, lr}         @ 020BC05C 38402de9
    bl       task_get_current         @ 020BC060 36f4feeb
    mov      r5, r0                   @ 020BC064 0050a0e1
    mov      r4, #0                   @ 020BC068 0040a0e3

@ ======================================================================
@ sub_020BC06C  [arm]  addr=0x020BC06C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BC06C, resource_ref_release, sub_020C6B4C, msg_free_slot, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC06C:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020BC06C 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BC070 040190e7
    bl       sub_020B8308             @ 020BC074 a3f0ffeb
    add      r0, r4, #1               @ 020BC078 010084e2
    lsl      r0, r0, #0x10            @ 020BC07C 0008a0e1
    asr      r4, r0, #0x10            @ 020BC080 4048a0e1
    cmp      r4, #7                   @ 020BC084 070054e3
    blt      sub_020BC06C             @ 020BC088 f7ffffba
    mov      r0, #0                   @ 020BC08C 0000a0e3
    bl       resource_ref_release     @ 020BC090 4333ffeb
    mov      r0, #3                   @ 020BC094 0300a0e3
    bl       resource_ref_release     @ 020BC098 4133ffeb
    mov      r4, #1                   @ 020BC09C 0140a0e3
    mov      r0, r5                   @ 020BC0A0 0500a0e1
    mov      r1, r4                   @ 020BC0A4 0410a0e1
    bl       sub_020C6B4C             @ 020BC0A8 a72a00eb
    ldr      r0, [r5, #0x8c]          @ 020BC0AC 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020BC0B0 8c0190e5
    bl       msg_free_slot            @ 020BC0B4 4d2901eb
    mov      r0, r5                   @ 020BC0B8 0500a0e1
    mov      r1, r4                   @ 020BC0BC 0410a0e1
    bl       sub_020C7EFC             @ 020BC0C0 8d2f00eb
    mov      r0, r5                   @ 020BC0C4 0500a0e1
    mov      r1, r4                   @ 020BC0C8 0410a0e1
    bl       sub_020C812C             @ 020BC0CC 163000eb
    pop      {r3, r4, r5, pc}         @ 020BC0D0 3880bde8
    .word    0xE92D000F          @ 020BC0D4

@ ======================================================================
@ sub_020BC0D8  [arm]  addr=0x020BC0D8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BC108
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BC0D8:
    .arm
    push     {r3, lr}                 @ 020BC0D8 08402de9
    ldr      r1, [sp, #0xc]           @ 020BC0DC 0c109de5
    cmp      r1, #0xa                 @ 020BC0E0 0a0051e3
    popne    {r3, lr}                 @ 020BC0E4 0840bd18
    addne    sp, sp, #0x10            @ 020BC0E8 10d08d12
    bxne     lr                       @ 020BC0EC 1eff2f11
    ldr      r1, [r0, #0x8c]          @ 020BC0F0 8c1090e5
    ldr      r1, [r1, #0x1cc]         @ 020BC0F4 cc1191e5
    bl       sub_020BC108             @ 020BC0F8 020000eb
    pop      {r3, lr}                 @ 020BC0FC 0840bde8
    add      sp, sp, #0x10            @ 020BC100 10d08de2
    bx       lr                       @ 020BC104 1eff2fe1

@ ======================================================================
@ sub_020BC108  [arm]  addr=0x020BC108 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BC108:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BC108 f04f2de9
    sub      sp, sp, #0x24            @ 020BC10C 24d04de2
    mov      r5, #0                   @ 020BC110 0050a0e3
    mov      sl, r0                   @ 020BC114 00a0a0e1
    mov      sb, r1                   @ 020BC118 0190a0e1
    mov      r4, r5                   @ 020BC11C 0540a0e1

@ ======================================================================
@ sub_020BC120  [arm]  addr=0x020BC120 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020BC120
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC120:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BC120 8c009ae5
    ldr      r0, [r0, r4, lsl #2]     @ 020BC124 040190e7
    bl       sub_020892D0             @ 020BC128 6834ffeb
    add      r0, r4, #1               @ 020BC12C 010084e2
    lsl      r0, r0, #0x10            @ 020BC130 0008a0e1
    asr      r4, r0, #0x10            @ 020BC134 4048a0e1
    cmp      r4, #6                   @ 020BC138 060054e3
    blt      sub_020BC120             @ 020BC13C f7ffffba
    mov      r6, #0                   @ 020BC140 0060a0e3
    mov      r4, #2                   @ 020BC144 0240a0e3

@ ======================================================================
@ sub_020BC148  [arm]  addr=0x020BC148 size=0x1A8  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020BC148, sub_0208927C, sub_020892A4, sub_020AC8E4, sub_02106474, format_0210659C, sub_02090718
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC148:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BC148 8c009ae5
    mov      r1, r4                   @ 020BC14C 0410a0e1
    add      r0, r0, r6, lsl #2       @ 020BC150 060180e0
    ldr      r0, [r0, #0x2c]          @ 020BC154 2c0090e5
    bl       obj_flags_set            @ 020BC158 c923ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC15C 8c009ae5
    mov      r1, r4                   @ 020BC160 0410a0e1
    add      r0, r0, r6, lsl #2       @ 020BC164 060180e0
    ldr      r0, [r0, #0x34]          @ 020BC168 340090e5
    bl       obj_flags_set            @ 020BC16C c423ffeb
    add      r0, r6, #1               @ 020BC170 010086e2
    lsl      r0, r0, #0x10            @ 020BC174 0008a0e1
    asr      r6, r0, #0x10            @ 020BC178 4068a0e1
    cmp      r6, #2                   @ 020BC17C 020056e3
    blt      sub_020BC148             @ 020BC180 f0ffffba
    cmp      sb, #0                   @ 020BC184 000059e3
    addeq    sp, sp, #0x24            @ 020BC188 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BC18C f08fbd08
    ldrsh    r0, [sb, #0x4e]          @ 020BC190 fe04d9e1
    mvn      r4, #0                   @ 020BC194 0040e0e3
    cmp      r0, r4                   @ 020BC198 040050e1
    bne      loc_020BC230             @ 020BC19C 2300001a
    ldr      r0, [sl, #0x8c]          @ 020BC1A0 8c009ae5
    ldr      r6, [pc, #0x390]         @ 020BC1A4 90639fe5 | ptr 0x0215AA8C
    ldr      r7, [r0, #0x10]          @ 020BC1A8 107090e5
    mov      r1, r5                   @ 020BC1AC 0510a0e1
    mov      r0, r7                   @ 020BC1B0 0700a0e1
    mov      r2, r5                   @ 020BC1B4 0520a0e1
    mov      r3, r5                   @ 020BC1B8 0530a0e1
    stm      sp, {r4, r6}             @ 020BC1BC 50008de8
    bl       sub_0208927C             @ 020BC1C0 2d34ffeb
    mov      r0, r7                   @ 020BC1C4 0700a0e1
    bl       sub_020892A4             @ 020BC1C8 3534ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC1CC 8c009ae5
    ldr      r2, [pc, #0x368]         @ 020BC1D0 68239fe5 | ptr 0x0215AA90
    ldr      r6, [r0]                 @ 020BC1D4 006090e5
    mov      r1, r5                   @ 020BC1D8 0510a0e1
    str      r4, [sp]                 @ 020BC1DC 00408de5
    str      r2, [sp, #4]             @ 020BC1E0 04208de5
    mov      r0, r6                   @ 020BC1E4 0600a0e1
    mov      r2, r5                   @ 020BC1E8 0520a0e1
    mov      r3, r5                   @ 020BC1EC 0530a0e1
    bl       sub_0208927C             @ 020BC1F0 2134ffeb
    mov      r0, r6                   @ 020BC1F4 0600a0e1
    bl       sub_020892A4             @ 020BC1F8 2934ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC1FC 8c009ae5
    ldr      r3, [pc, #0x33c]         @ 020BC200 3c339fe5 | ptr 0x0215AA94
    ldr      r6, [r0, #4]             @ 020BC204 046090e5
    mov      r1, r5                   @ 020BC208 0510a0e1
    str      r4, [sp]                 @ 020BC20C 00408de5
    str      r3, [sp, #4]             @ 020BC210 04308de5
    mov      r2, r5                   @ 020BC214 0520a0e1
    mov      r3, r5                   @ 020BC218 0530a0e1
    mov      r0, r6                   @ 020BC21C 0600a0e1
    bl       sub_0208927C             @ 020BC220 1534ffeb
    mov      r0, r6                   @ 020BC224 0600a0e1
    bl       sub_020892A4             @ 020BC228 1d34ffeb
    b        loc_020BC35C             @ 020BC22C 4a0000ea
loc_020BC230:
    bl       sub_020AC8E4             @ 020BC230 abc1ffeb
    mov      r5, r0                   @ 020BC234 0050a0e1
    ldrsh    r0, [r5, #4]             @ 020BC238 f400d5e1
    bl       sub_02106474             @ 020BC23C 8c2801eb
    ldr      r1, [sl, #0x8c]          @ 020BC240 8c109ae5
    mov      fp, r0                   @ 020BC244 00b0a0e1
    ldr      r0, [r1, #0x18c]         @ 020BC248 8c0191e5
    ldrsh    r1, [r5, #6]             @ 020BC24C f610d5e1
    bl       format_0210659C          @ 020BC250 d12801eb
    ldr      r1, [sl, #0x8c]          @ 020BC254 8c109ae5
    ldr      r7, [r1, #0x224]         @ 020BC258 247291e5
    mov      r1, r7                   @ 020BC25C 0710a0e1
    add      r2, r7, #0x40            @ 020BC260 402087e2
    bl       sub_02090718             @ 020BC264 2b51ffeb
    mov      r8, #0                   @ 020BC268 0080a0e3
    ldr      r0, [sl, #0x8c]          @ 020BC26C 8c009ae5
    mov      r1, r8                   @ 020BC270 0810a0e1
    ldr      r6, [r0, #0x10]          @ 020BC274 106090e5
    mov      r2, r8                   @ 020BC278 0820a0e1
    stm      sp, {r4, fp}             @ 020BC27C 10088de8
    mov      r0, r6                   @ 020BC280 0600a0e1
    mov      r3, r8                   @ 020BC284 0830a0e1
    bl       sub_0208927C             @ 020BC288 fb33ffeb
    mov      r0, r6                   @ 020BC28C 0600a0e1
    bl       sub_020892A4             @ 020BC290 0334ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC294 8c009ae5
    mov      r1, r8                   @ 020BC298 0810a0e1
    ldr      r6, [r0]                 @ 020BC29C 006090e5
    mov      r2, r8                   @ 020BC2A0 0820a0e1
    stm      sp, {r4, r7}             @ 020BC2A4 90008de8
    mov      r0, r6                   @ 020BC2A8 0600a0e1
    mov      r3, r8                   @ 020BC2AC 0830a0e1
    bl       sub_0208927C             @ 020BC2B0 f133ffeb
    mov      r0, r6                   @ 020BC2B4 0600a0e1
    bl       sub_020892A4             @ 020BC2B8 f933ffeb
    ldr      r2, [sl, #0x8c]          @ 020BC2BC 8c209ae5
    add      r0, r7, #0x40            @ 020BC2C0 400087e2
    ldr      r6, [r2, #4]             @ 020BC2C4 046092e5
    mov      r1, r8                   @ 020BC2C8 0810a0e1
    str      r4, [sp]                 @ 020BC2CC 00408de5
    str      r0, [sp, #4]             @ 020BC2D0 04008de5
    mov      r2, r8                   @ 020BC2D4 0820a0e1
    mov      r0, r6                   @ 020BC2D8 0600a0e1
    mov      r3, r8                   @ 020BC2DC 0830a0e1
    bl       sub_0208927C             @ 020BC2E0 e533ffeb
    mov      r0, r6                   @ 020BC2E4 0600a0e1
    bl       sub_020892A4             @ 020BC2E8 ed33ffeb
    mov      r4, #2                   @ 020BC2EC 0240a0e3

@ ======================================================================
@ sub_020BC2F0  [arm]  addr=0x020BC2F0 size=0x1D8  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, sub_020BC2F0, sub_020C8200, sub_02084F00, sub_020C6E30, sub_0208927C, sub_020892A4, sub_020AC8E4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC2F0:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BC2F0 8c009ae5
    mov      r1, r4                   @ 020BC2F4 0410a0e1
    add      r0, r0, r8, lsl #2       @ 020BC2F8 080180e0
    ldr      r0, [r0, #0x2c]          @ 020BC2FC 2c0090e5
    bl       obj_flags_clear          @ 020BC300 6923ffeb
    add      r0, r8, #1               @ 020BC304 010088e2
    lsl      r0, r0, #0x10            @ 020BC308 0008a0e1
    asr      r8, r0, #0x10            @ 020BC30C 4088a0e1
    cmp      r8, #2                   @ 020BC310 020058e3
    blt      sub_020BC2F0             @ 020BC314 f5ffffba
    ldr      r0, [r5, #0xc]           @ 020BC318 0c0095e5
    ldrsh    r0, [r0]                 @ 020BC31C f000d0e1
    bl       sub_020C8200             @ 020BC320 b62f00eb
    mov      r1, r0                   @ 020BC324 0010a0e1
    cmn      r1, #1                   @ 020BC328 010071e3
    beq      loc_020BC33C             @ 020BC32C 0200000a
    ldr      r0, [sl, #0x8c]          @ 020BC330 8c009ae5
    ldr      r0, [r0, #0x2c]          @ 020BC334 2c0090e5
    bl       sub_02084F00             @ 020BC338 f022ffeb
loc_020BC33C:
    ldrsb    r1, [r5, #2]             @ 020BC33C d210d5e1
    add      r2, sp, #8               @ 020BC340 08208de2
    mov      r0, #7                   @ 020BC344 0700a0e3
    bl       sub_020C6E30             @ 020BC348 b82a00eb
    ldr      r0, [sl, #0x8c]          @ 020BC34C 8c009ae5
    ldrh     r1, [sp, #0x20]          @ 020BC350 b012dde1
    ldr      r0, [r0, #0x30]          @ 020BC354 300090e5
    bl       sub_02084F00             @ 020BC358 e822ffeb
loc_020BC35C:
    ldrsh    r0, [sb, #0x50]          @ 020BC35C f005d9e1
    mvn      r5, #0                   @ 020BC360 0050e0e3
    mov      r4, #0                   @ 020BC364 0040a0e3
    cmp      r0, r5                   @ 020BC368 050050e1
    bne      loc_020BC404             @ 020BC36C 2400001a
    ldr      r0, [sl, #0x8c]          @ 020BC370 8c009ae5
    ldr      r6, [pc, #0x1cc]         @ 020BC374 cc619fe5 | ptr 0x0215AA98
    ldr      r7, [r0, #0x14]          @ 020BC378 147090e5
    mov      r1, r4                   @ 020BC37C 0410a0e1
    mov      r0, r7                   @ 020BC380 0700a0e1
    mov      r2, r4                   @ 020BC384 0420a0e1
    mov      r3, r4                   @ 020BC388 0430a0e1
    stm      sp, {r5, r6}             @ 020BC38C 60008de8
    bl       sub_0208927C             @ 020BC390 b933ffeb
    mov      r0, r7                   @ 020BC394 0700a0e1
    bl       sub_020892A4             @ 020BC398 c133ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC39C 8c009ae5
    ldr      r2, [pc, #0x1a4]         @ 020BC3A0 a4219fe5 | ptr 0x0215AA9C
    ldr      r6, [r0, #8]             @ 020BC3A4 086090e5
    mov      r1, r4                   @ 020BC3A8 0410a0e1
    str      r5, [sp]                 @ 020BC3AC 00508de5
    str      r2, [sp, #4]             @ 020BC3B0 04208de5
    mov      r0, r6                   @ 020BC3B4 0600a0e1
    mov      r2, r4                   @ 020BC3B8 0420a0e1
    mov      r3, r4                   @ 020BC3BC 0430a0e1
    bl       sub_0208927C             @ 020BC3C0 ad33ffeb
    mov      r0, r6                   @ 020BC3C4 0600a0e1
    bl       sub_020892A4             @ 020BC3C8 b533ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC3CC 8c009ae5
    ldr      r2, [pc, #0x178]         @ 020BC3D0 78219fe5 | ptr 0x0215AAA0
    ldr      r6, [r0, #0xc]           @ 020BC3D4 0c6090e5
    mov      r1, r4                   @ 020BC3D8 0410a0e1
    str      r5, [sp]                 @ 020BC3DC 00508de5
    str      r2, [sp, #4]             @ 020BC3E0 04208de5
    mov      r0, r6                   @ 020BC3E4 0600a0e1
    mov      r2, r4                   @ 020BC3E8 0420a0e1
    mov      r3, r4                   @ 020BC3EC 0430a0e1
    bl       sub_0208927C             @ 020BC3F0 a133ffeb
    mov      r0, r6                   @ 020BC3F4 0600a0e1
    bl       sub_020892A4             @ 020BC3F8 a933ffeb
    add      sp, sp, #0x24            @ 020BC3FC 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BC400 f08fbde8
loc_020BC404:
    bl       sub_020AC8E4             @ 020BC404 36c1ffeb
    mov      r7, r0                   @ 020BC408 0070a0e1
    ldrsh    r0, [r7, #4]             @ 020BC40C f400d7e1
    bl       sub_02106474             @ 020BC410 172801eb
    ldr      r2, [sl, #0x8c]          @ 020BC414 8c209ae5
    mov      r4, r0                   @ 020BC418 0040a0e1
    ldrsh    r1, [r7, #6]             @ 020BC41C f610d7e1
    ldr      r0, [r2, #0x18c]         @ 020BC420 8c0192e5
    bl       format_0210659C          @ 020BC424 5c2801eb
    ldr      r1, [sl, #0x8c]          @ 020BC428 8c109ae5
    ldr      r8, [r1, #0x224]         @ 020BC42C 248291e5
    mov      r1, r8                   @ 020BC430 0810a0e1
    add      r2, r8, #0x40            @ 020BC434 402088e2
    bl       sub_02090718             @ 020BC438 b650ffeb
    mov      r6, #0                   @ 020BC43C 0060a0e3
    ldr      r0, [sl, #0x8c]          @ 020BC440 8c009ae5
    mov      r1, r6                   @ 020BC444 0610a0e1
    ldr      sb, [r0, #0x14]          @ 020BC448 149090e5
    mov      r2, r6                   @ 020BC44C 0620a0e1
    str      r5, [sp]                 @ 020BC450 00508de5
    mov      r0, sb                   @ 020BC454 0900a0e1
    mov      r3, r6                   @ 020BC458 0630a0e1
    str      r4, [sp, #4]             @ 020BC45C 04408de5
    bl       sub_0208927C             @ 020BC460 8533ffeb
    mov      r0, sb                   @ 020BC464 0900a0e1
    bl       sub_020892A4             @ 020BC468 8d33ffeb
    ldr      r0, [sl, #0x8c]          @ 020BC46C 8c009ae5
    mov      r1, r6                   @ 020BC470 0610a0e1
    ldr      r4, [r0, #8]             @ 020BC474 084090e5
    mov      r2, r6                   @ 020BC478 0620a0e1
    stm      sp, {r5, r8}             @ 020BC47C 20018de8
    mov      r0, r4                   @ 020BC480 0400a0e1
    mov      r3, r6                   @ 020BC484 0630a0e1
    bl       sub_0208927C             @ 020BC488 7b33ffeb
    mov      r0, r4                   @ 020BC48C 0400a0e1
    bl       sub_020892A4             @ 020BC490 8333ffeb
    ldr      r2, [sl, #0x8c]          @ 020BC494 8c209ae5
    add      r0, r8, #0x40            @ 020BC498 400088e2
    ldr      r4, [r2, #0xc]           @ 020BC49C 0c4092e5
    mov      r1, r6                   @ 020BC4A0 0610a0e1
    str      r5, [sp]                 @ 020BC4A4 00508de5
    str      r0, [sp, #4]             @ 020BC4A8 04008de5
    mov      r2, r6                   @ 020BC4AC 0620a0e1
    mov      r0, r4                   @ 020BC4B0 0400a0e1
    mov      r3, r6                   @ 020BC4B4 0630a0e1
    bl       sub_0208927C             @ 020BC4B8 6f33ffeb
    mov      r0, r4                   @ 020BC4BC 0400a0e1
    bl       sub_020892A4             @ 020BC4C0 7733ffeb
    mov      r4, #2                   @ 020BC4C4 0240a0e3

@ ======================================================================
@ sub_020BC4C8  [arm]  addr=0x020BC4C8 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, sub_020BC4C8, sub_020C8200, sub_02084F00, sub_020C6E30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC4C8:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BC4C8 8c009ae5
    mov      r1, r4                   @ 020BC4CC 0410a0e1
    add      r0, r0, r6, lsl #2       @ 020BC4D0 060180e0
    ldr      r0, [r0, #0x34]          @ 020BC4D4 340090e5
    bl       obj_flags_clear          @ 020BC4D8 f322ffeb
    add      r0, r6, #1               @ 020BC4DC 010086e2
    lsl      r0, r0, #0x10            @ 020BC4E0 0008a0e1
    asr      r6, r0, #0x10            @ 020BC4E4 4068a0e1
    cmp      r6, #2                   @ 020BC4E8 020056e3
    blt      sub_020BC4C8             @ 020BC4EC f5ffffba
    ldr      r0, [r7, #0xc]           @ 020BC4F0 0c0097e5
    ldrsh    r0, [r0]                 @ 020BC4F4 f000d0e1
    bl       sub_020C8200             @ 020BC4F8 402f00eb
    mov      r1, r0                   @ 020BC4FC 0010a0e1
    cmn      r1, #1                   @ 020BC500 010071e3
    beq      loc_020BC514             @ 020BC504 0200000a
    ldr      r0, [sl, #0x8c]          @ 020BC508 8c009ae5
    ldr      r0, [r0, #0x34]          @ 020BC50C 340090e5
    bl       sub_02084F00             @ 020BC510 7a22ffeb
loc_020BC514:
    ldrsb    r1, [r7, #2]             @ 020BC514 d210d7e1
    add      r2, sp, #8               @ 020BC518 08208de2
    mov      r0, #7                   @ 020BC51C 0700a0e3
    bl       sub_020C6E30             @ 020BC520 422a00eb
    ldr      r0, [sl, #0x8c]          @ 020BC524 8c009ae5
    ldrh     r1, [sp, #0x20]          @ 020BC528 b012dde1
    ldr      r0, [r0, #0x38]          @ 020BC52C 380090e5
    bl       sub_02084F00             @ 020BC530 7222ffeb
    add      sp, sp, #0x24            @ 020BC534 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BC538 f08fbde8
    .word    0x0215AA8C          @ 020BC53C
    .word    0x0215AA90          @ 020BC540
    .word    0x0215AA94          @ 020BC544
    .word    0x0215AA98          @ 020BC548
    .word    0x0215AA9C          @ 020BC54C
    .word    0x0215AAA0          @ 020BC550

@ ======================================================================
@ sub_020BC554  [arm]  addr=0x020BC554 size=0x354  category=unknown
@   - Contains a loop
@   - Calls: sub_020C880C, sub_020CA15C, sub_020C7E50, sub_020CA1B8, sub_020B802C, resource_ref_acquire, thunk_020CA1A8, sub_020B8320 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BC554:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BC554 f0472de9
    sub      sp, sp, #8               @ 020BC558 08d04de2
    mov      r4, r0                   @ 020BC55C 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020BC560 8c0094e5
    mov      r7, #0                   @ 020BC564 0070a0e3
    str      r7, [r0, #0x1d4]         @ 020BC568 d47180e5
    ldr      r0, [r4, #0x8c]          @ 020BC56C 8c0094e5
    add      r0, r0, #0x200           @ 020BC570 020c80e2
    strh     r7, [r0, #0x1c]          @ 020BC574 bc71c0e1
    ldr      r0, [r4, #0x8c]          @ 020BC578 8c0094e5
    add      r0, r0, #0x200           @ 020BC57C 020c80e2
    strh     r7, [r0, #0x1e]          @ 020BC580 be71c0e1
    ldr      r1, [r4, #0x8c]          @ 020BC584 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BC588 d40191e5
    orr      r0, r0, #4               @ 020BC58C 040080e3
    str      r0, [r1, #0x1d4]         @ 020BC590 d40181e5
    ldr      r1, [r4, #0x4c]          @ 020BC594 4c1094e5
    ldr      r0, [r4, #0x8c]          @ 020BC598 8c0094e5
    ldrsh    r1, [r1]                 @ 020BC59C f010d1e1
    add      r0, r0, #0x100           @ 020BC5A0 010c80e2
    strh     r1, [r0, #0xea]          @ 020BC5A4 ba1ec0e1
    ldr      r0, [r4, #0x40]          @ 020BC5A8 400094e5
    ldrh     r0, [r0]                 @ 020BC5AC b000d0e1
    tst      r0, #0x100               @ 020BC5B0 010c10e3
    beq      loc_020BC5D4             @ 020BC5B4 0600000a
    ldr      r1, [r4, #0x8c]          @ 020BC5B8 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BC5BC d40191e5
    orr      r0, r0, #0x100           @ 020BC5C0 010c80e3
loc_020BC5C4:
    str      r0, [r1, #0x1d4]         @ 020BC5C4 d40181e5
    ldr      r0, [r4, #0x8c]          @ 020BC5C8 8c0094e5
    str      r7, [r0, #0x1cc]         @ 020BC5CC cc7180e5
    b        loc_020BC664             @ 020BC5D0 230000ea
loc_020BC5D4:
    tst      r0, #4                   @ 020BC5D4 040010e3
    beq      loc_020BC5EC             @ 020BC5D8 0300000a
    ldr      r1, [r4, #0x8c]          @ 020BC5DC 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BC5E0 d40191e5
    orr      r0, r0, #0x300           @ 020BC5E4 030c80e3
    b        loc_020BC5C4             @ 020BC5E8 f5ffffea
loc_020BC5EC:
    tst      r0, #0x10                @ 020BC5EC 100010e3
    beq      loc_020BC604             @ 020BC5F0 0300000a
    ldr      r1, [r4, #0x8c]          @ 020BC5F4 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BC5F8 d40191e5
    orr      r0, r0, #0x10000         @ 020BC5FC 010880e3
    b        loc_020BC618             @ 020BC600 040000ea
loc_020BC604:
    tst      r0, #0x20                @ 020BC604 200010e3
    beq      loc_020BC64C             @ 020BC608 0f00000a
    ldr      r1, [r4, #0x8c]          @ 020BC60C 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BC610 d40191e5
    orr      r0, r0, #0x30000         @ 020BC614 030880e3
loc_020BC618:
    str      r0, [r1, #0x1d4]         @ 020BC618 d40181e5
    ldr      r1, [r4, #0x5c]          @ 020BC61C 5c1094e5
    ldr      r0, [r4, #0x8c]          @ 020BC620 8c0094e5
    str      r1, [r0, #0x1cc]         @ 020BC624 cc1180e5
    ldr      r0, [r4, #0x8c]          @ 020BC628 8c0094e5
    ldr      r0, [r0, #0x1cc]         @ 020BC62C cc0190e5
    bl       sub_020C880C             @ 020BC630 753000eb
    cmp      r0, #1                   @ 020BC634 010050e3
    ldreq    r1, [r4, #0x8c]          @ 020BC638 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BC63C d4019105
    orreq    r0, r0, #0x40000         @ 020BC640 01078003
    streq    r0, [r1, #0x1d4]         @ 020BC644 d4018105
    b        loc_020BC664             @ 020BC648 050000ea
loc_020BC64C:
    ldr      r1, [r4, #0x44]          @ 020BC64C 441094e5
    ldr      r0, [r4, #0x8c]          @ 020BC650 8c0094e5
    ldrsh    r1, [r1]                 @ 020BC654 f010d1e1
    add      r1, r4, r1, lsl #2       @ 020BC658 011184e0
    ldr      r1, [r1, #0x74]          @ 020BC65C 741091e5
    str      r1, [r0, #0x1cc]         @ 020BC660 cc1180e5
loc_020BC664:
    mov      r0, r7                   @ 020BC664 0700a0e1
    bl       sub_020CA15C             @ 020BC668 bb3600eb
    mov      r5, #1                   @ 020BC66C 0150a0e3
    mov      r1, r0                   @ 020BC670 0010a0e1
    mov      r0, r4                   @ 020BC674 0400a0e1
    mov      r2, r5                   @ 020BC678 0520a0e1
    bl       sub_020C7E50             @ 020BC67C f32d00eb
    mov      r0, r7                   @ 020BC680 0700a0e1
    bl       sub_020CA1B8             @ 020BC684 cb3600eb
    sub      r1, r5, #2               @ 020BC688 021045e2
    str      r1, [sp]                 @ 020BC68C 00108de5
    str      r1, [sp, #4]             @ 020BC690 04108de5
    ldr      r1, [r4, #0x20]          @ 020BC694 201094e5
    ldr      r2, [r4, #0x24]          @ 020BC698 242094e5
    ldr      r3, [r4, #0x28]          @ 020BC69C 283094e5
    lsl      r1, r1, #0x10            @ 020BC6A0 0118a0e1
    lsl      r2, r2, #0x10            @ 020BC6A4 0228a0e1
    lsl      r3, r3, #0x10            @ 020BC6A8 0338a0e1
    asr      r1, r1, #0x10            @ 020BC6AC 4118a0e1
    asr      r2, r2, #0x10            @ 020BC6B0 4228a0e1
    asr      r3, r3, #0x10            @ 020BC6B4 4338a0e1
    bl       sub_020B802C             @ 020BC6B8 5beeffeb
    ldr      r0, [r4, #0x8c]          @ 020BC6BC 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020BC6C0 d40190e5
    tst      r0, #0x100               @ 020BC6C4 010c10e3
    bne      loc_020BC6D4             @ 020BC6C8 0100001a
    tst      r0, #0x10000             @ 020BC6CC 010810e3
    beq      loc_020BC6D8             @ 020BC6D0 0000000a
loc_020BC6D4:
    mov      r5, #2                   @ 020BC6D4 0250a0e3
loc_020BC6D8:
    tst      r0, #0x20000             @ 020BC6D8 020810e3
    movne    r5, #3                   @ 020BC6DC 0350a013
    tst      r0, #0x40000             @ 020BC6E0 010710e3
    movne    r5, #4                   @ 020BC6E4 0450a013
    mov      r0, r5                   @ 020BC6E8 0500a0e1
    bl       sub_020CA1B8             @ 020BC6EC b13600eb
    mvn      r1, #0                   @ 020BC6F0 0010e0e3
    str      r1, [sp]                 @ 020BC6F4 00108de5
    str      r1, [sp, #4]             @ 020BC6F8 04108de5
    ldr      r1, [r4, #0x20]          @ 020BC6FC 201094e5
    ldr      r2, [r4, #0x24]          @ 020BC700 242094e5
    ldr      r3, [r4, #0x28]          @ 020BC704 283094e5
    lsl      r1, r1, #0x10            @ 020BC708 0118a0e1
    lsl      r2, r2, #0x10            @ 020BC70C 0228a0e1
    lsl      r3, r3, #0x10            @ 020BC710 0338a0e1
    asr      r1, r1, #0x10            @ 020BC714 4118a0e1
    asr      r2, r2, #0x10            @ 020BC718 4228a0e1
    asr      r3, r3, #0x10            @ 020BC71C 4338a0e1
    bl       sub_020B802C             @ 020BC720 41eeffeb
    mov      r0, r7                   @ 020BC724 0700a0e1
    bl       resource_ref_acquire     @ 020BC728 7f31ffeb
    mov      r0, r7                   @ 020BC72C 0700a0e1
    bl       thunk_020CA1A8           @ 020BC730 9c3600eb
    mov      r1, r0                   @ 020BC734 0010a0e1
    ldr      r0, [r4, #0x28]          @ 020BC738 280094e5
    lsl      r0, r0, #0x10            @ 020BC73C 0008a0e1
    asr      r0, r0, #0x10            @ 020BC740 4008a0e1
    str      r0, [sp]                 @ 020BC744 00008de5
    ldr      r3, [r4, #0x24]          @ 020BC748 243094e5
    ldr      r0, [r4, #0x8c]          @ 020BC74C 8c0094e5
    ldr      r2, [r4, #0x20]          @ 020BC750 202094e5
    sub      r3, r3, #1               @ 020BC754 013043e2
    lsl      r2, r2, #0x10            @ 020BC758 0228a0e1
    lsl      r3, r3, #0x10            @ 020BC75C 0338a0e1
    ldr      r0, [r0]                 @ 020BC760 000090e5
    asr      r2, r2, #0x10            @ 020BC764 4228a0e1
    asr      r3, r3, #0x10            @ 020BC768 4338a0e1
    bl       sub_020B8320             @ 020BC76C ebeeffeb
    ldr      r0, [r4, #0x8c]          @ 020BC770 8c0094e5
    ldr      r0, [r0]                 @ 020BC774 000090e5
    bl       sub_020892D0             @ 020BC778 d432ffeb
    mov      r6, #1                   @ 020BC77C 0160a0e3
    mov      r0, r6                   @ 020BC780 0600a0e1
    bl       thunk_020CA1A8           @ 020BC784 873600eb
    mov      r1, r0                   @ 020BC788 0010a0e1
    ldr      r0, [r4, #0x28]          @ 020BC78C 280094e5
    lsl      r0, r0, #0x10            @ 020BC790 0008a0e1
    asr      r0, r0, #0x10            @ 020BC794 4008a0e1
    str      r0, [sp]                 @ 020BC798 00008de5
    ldr      r3, [r4, #0x24]          @ 020BC79C 243094e5
    ldr      r0, [r4, #0x8c]          @ 020BC7A0 8c0094e5
    ldr      r2, [r4, #0x20]          @ 020BC7A4 202094e5
    sub      r3, r3, #1               @ 020BC7A8 013043e2
    lsl      r2, r2, #0x10            @ 020BC7AC 0228a0e1
    lsl      r3, r3, #0x10            @ 020BC7B0 0338a0e1
    ldr      r0, [r0, #4]             @ 020BC7B4 040090e5
    asr      r2, r2, #0x10            @ 020BC7B8 4228a0e1
    asr      r3, r3, #0x10            @ 020BC7BC 4338a0e1
    bl       sub_020B8320             @ 020BC7C0 d6eeffeb
    ldr      r0, [r4, #0x8c]          @ 020BC7C4 8c0094e5
    ldr      r0, [r0, #4]             @ 020BC7C8 040090e5
    bl       sub_020892D0             @ 020BC7CC bf32ffeb
    mov      r0, r4                   @ 020BC7D0 0400a0e1
    mov      r1, r7                   @ 020BC7D4 0710a0e1
    bl       sub_020C6B4C             @ 020BC7D8 db2800eb
    mov      r0, r7                   @ 020BC7DC 0700a0e1
    bl       thunk_020CA170           @ 020BC7E0 623600eb
    mov      r5, #2                   @ 020BC7E4 0250a0e3
    mov      r1, r0                   @ 020BC7E8 0010a0e1
    mov      r0, r4                   @ 020BC7EC 0400a0e1
    mov      r2, r5                   @ 020BC7F0 0520a0e1
    bl       sub_020C6D20             @ 020BC7F4 492900eb
    mov      r0, r4                   @ 020BC7F8 0400a0e1
    mov      r1, r6                   @ 020BC7FC 0610a0e1
    bl       format_020C80DC          @ 020BC800 352e00eb
    ldr      r0, [r4, #0x34]          @ 020BC804 340094e5
    mov      r8, r7                   @ 020BC808 0780a0e1
    mov      sb, #8                   @ 020BC80C 0890a0e3
    cmp      r0, #0xd                 @ 020BC810 0d0050e3
    bne      loc_020BC850             @ 020BC814 0d00001a
    mov      r0, r4                   @ 020BC818 0400a0e1
    mov      r1, r6                   @ 020BC81C 0610a0e1
    mov      r8, r6                   @ 020BC820 0680a0e1
    bl       sub_020C76A8             @ 020BC824 9f2b00eb
    ldr      r2, [r4, #0x8c]          @ 020BC828 8c2094e5
    mov      r1, r5                   @ 020BC82C 0510a0e1
    add      r2, r2, #0x200           @ 020BC830 022c82e2
    strh     r0, [r2, #0x1c]          @ 020BC834 bc01c2e1
    mov      r0, r4                   @ 020BC838 0400a0e1
    bl       sub_020C76A8             @ 020BC83C 992b00eb
    ldr      r1, [r4, #0x8c]          @ 020BC840 8c1094e5
    mov      sb, r7                   @ 020BC844 0790a0e1
    add      r1, r1, #0x200           @ 020BC848 021c81e2
    strh     r0, [r1, #0x1e]          @ 020BC84C be01c1e1
loc_020BC850:
    lsl      r0, r8, #1               @ 020BC850 8800a0e1
    bl       sub_020CA180             @ 020BC854 493600eb
    mov      r5, #1                   @ 020BC858 0150a0e3
    mov      r2, r0                   @ 020BC85C 0020a0e1
    mov      r0, r4                   @ 020BC860 0400a0e1
    mov      r1, r5                   @ 020BC864 0510a0e1
    bl       sub_020C8144             @ 020BC868 352e00eb
    mov      r8, #0                   @ 020BC86C 0080a0e3
    ldr      r1, [r4, #0x8c]          @ 020BC870 8c1094e5
    sub      r6, r5, #2               @ 020BC874 026045e2
    ldr      r5, [r1]                 @ 020BC878 005091e5
    mov      r2, sb                   @ 020BC87C 0920a0e1
    str      r6, [sp]                 @ 020BC880 00608de5
    str      r0, [sp, #4]             @ 020BC884 04008de5
    mov      r0, r5                   @ 020BC888 0500a0e1
    mov      r1, r8                   @ 020BC88C 0810a0e1
    mov      r3, r8                   @ 020BC890 0830a0e1
    bl       sub_0208927C             @ 020BC894 7832ffeb
    mov      r0, r5                   @ 020BC898 0500a0e1
    bl       sub_020892A4             @ 020BC89C 8032ffeb
    mov      r5, #1                   @ 020BC8A0 0150a0e3
    mov      sb, #0x18                @ 020BC8A4 1890a0e3

@ ======================================================================
@ sub_020BC8A8  [arm]  addr=0x020BC8A8 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA180, sub_020C8144, sub_0208927C, sub_020892A4, sub_020BC8A8, sub_020BCDA0, sub_020BD014
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC8A8:
    .arm
    add      r0, r8, #2               @ 020BC8A8 020088e2
    lsl      r0, r0, #1               @ 020BC8AC 8000a0e1
    bl       sub_020CA180             @ 020BC8B0 323600eb
    mov      r2, r0                   @ 020BC8B4 0020a0e1
    mov      r0, r4                   @ 020BC8B8 0400a0e1
    mov      r1, r5                   @ 020BC8BC 0510a0e1
    bl       sub_020C8144             @ 020BC8C0 1f2e00eb
    ldr      r2, [r4, #0x8c]          @ 020BC8C4 8c2094e5
    mov      r1, r7                   @ 020BC8C8 0710a0e1
    ldr      sl, [r2, #4]             @ 020BC8CC 04a092e5
    mul      r2, r8, sb               @ 020BC8D0 980902e0
    str      r6, [sp]                 @ 020BC8D4 00608de5
    str      r0, [sp, #4]             @ 020BC8D8 04008de5
    mov      r0, sl                   @ 020BC8DC 0a00a0e1
    mov      r3, r7                   @ 020BC8E0 0730a0e1
    bl       sub_0208927C             @ 020BC8E4 6432ffeb
    mov      r0, sl                   @ 020BC8E8 0a00a0e1
    bl       sub_020892A4             @ 020BC8EC 6c32ffeb
    add      r0, r8, #1               @ 020BC8F0 010088e2
    lsl      r0, r0, #0x10            @ 020BC8F4 0008a0e1
    asr      r8, r0, #0x10            @ 020BC8F8 4088a0e1
    cmp      r8, #5                   @ 020BC8FC 050058e3
    blt      sub_020BC8A8             @ 020BC900 e8ffffba
    ldr      r0, [r4, #0x34]          @ 020BC904 340094e5
    cmp      r0, #0xd                 @ 020BC908 0d0050e3
    addne    sp, sp, #8               @ 020BC90C 08d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BC910 f087bd18
    mov      r0, r4                   @ 020BC914 0400a0e1
    mov      r1, r7                   @ 020BC918 0710a0e1
    bl       sub_020BCDA0             @ 020BC91C 1f0100eb
    mov      r0, r4                   @ 020BC920 0400a0e1
    bl       sub_020BD014             @ 020BC924 ba0100eb
    add      sp, sp, #8               @ 020BC928 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BC92C f087bde8

@ ======================================================================
@ sub_020BC930  [arm]  addr=0x020BC930 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020BCE50, sub_020BC9AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BC930:
    .arm
    push     {r3, lr}                 @ 020BC930 08402de9
    bl       task_get_current         @ 020BC934 01f2feeb
    ldr      r1, [r0, #0x34]          @ 020BC938 341090e5
    cmp      r1, #0xd                 @ 020BC93C 0d0051e3
    bne      loc_020BC94C             @ 020BC940 0100001a
    bl       sub_020BCE50             @ 020BC944 410100eb
    pop      {r3, pc}                 @ 020BC948 0880bde8
loc_020BC94C:
    bl       sub_020BC9AC             @ 020BC94C 160000eb
    pop      {r3, pc}                 @ 020BC950 0880bde8

@ ======================================================================
@ sub_020BC954  [arm]  addr=0x020BC954 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020B8308, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BC954:
    .arm
    push     {r3, r4, r5, lr}         @ 020BC954 38402de9
    bl       task_get_current         @ 020BC958 f8f1feeb
    mov      r5, r0                   @ 020BC95C 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020BC960 8c0095e5
    ldr      r0, [r0]                 @ 020BC964 000090e5
    bl       sub_020B8308             @ 020BC968 66eeffeb
    ldr      r0, [r5, #0x8c]          @ 020BC96C 8c0095e5
    ldr      r0, [r0, #4]             @ 020BC970 040090e5
    bl       sub_020B8308             @ 020BC974 63eeffeb
    mov      r0, #0                   @ 020BC978 0000a0e3
    bl       resource_ref_release     @ 020BC97C 0831ffeb
    mov      r4, #1                   @ 020BC980 0140a0e3
    mov      r0, r5                   @ 020BC984 0500a0e1
    mov      r1, r4                   @ 020BC988 0410a0e1
    bl       sub_020C6B4C             @ 020BC98C 6e2800eb
    mov      r0, r5                   @ 020BC990 0500a0e1
    mov      r1, r4                   @ 020BC994 0410a0e1
    bl       sub_020C7EFC             @ 020BC998 572d00eb
    mov      r0, r5                   @ 020BC99C 0500a0e1
    mov      r1, r4                   @ 020BC9A0 0410a0e1
    bl       sub_020C812C             @ 020BC9A4 e02d00eb
    pop      {r3, r4, r5, pc}         @ 020BC9A8 3880bde8

@ ======================================================================
@ sub_020BC9AC  [arm]  addr=0x020BC9AC size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA1CC, sub_020B8C20, sub_020BCAC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BC9AC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020BC9AC f0412de9
    sub      sp, sp, #8               @ 020BC9B0 08d04de2
    mov      r6, r0                   @ 020BC9B4 0060a0e1
    ldr      r1, [r6, #0x8c]          @ 020BC9B8 8c1096e5
    mov      r4, #0                   @ 020BC9BC 0040a0e3
    ldr      r0, [r1, #0x1d4]         @ 020BC9C0 d40191e5
    tst      r0, #0x10000000          @ 020BC9C4 010210e3
    addne    sp, sp, #8               @ 020BC9C8 08d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020BC9CC f081bd18
    add      r0, r1, #0x100           @ 020BC9D0 010c81e2
    ldrsh    r0, [r0, #0xea]          @ 020BC9D4 fa0ed0e1
    strh     r0, [sp]                 @ 020BC9D8 b000cde1
    bl       thunk_0207A3C0           @ 020BC9DC 77f6feeb
    mov      r5, r0                   @ 020BC9E0 0050a0e1
    bl       thunk_0207A3F0           @ 020BC9E4 81f6feeb
    mov      r8, r0                   @ 020BC9E8 0080a0e1
    mov      r0, r4                   @ 020BC9EC 0400a0e1
    bl       thunk_020CA1CC           @ 020BC9F0 f53500eb
    mov      r7, #6                   @ 020BC9F4 0670a0e3
    mov      r1, r0                   @ 020BC9F8 0010a0e1
    mov      r0, r4                   @ 020BC9FC 0400a0e1
    mov      r2, r7                   @ 020BCA00 0720a0e1
    bl       sub_020B8C20             @ 020BCA04 85f0ffeb
    mov      r0, r4                   @ 020BCA08 0400a0e1
    bl       thunk_020CA1CC           @ 020BCA0C ee3500eb
    mov      r1, r0                   @ 020BCA10 0010a0e1
    mov      r2, r7                   @ 020BCA14 0720a0e1
    mov      r0, #1                   @ 020BCA18 0100a0e3
    bl       sub_020B8C20             @ 020BCA1C 7ff0ffeb
    ldr      r2, [r6, #0x8c]          @ 020BCA20 8c2096e5
    ldr      r1, [r2, #0x1d4]         @ 020BCA24 d41192e5
    tst      r1, #2                   @ 020BCA28 020011e3
    bne      loc_020BCC4C             @ 020BCA2C 8600001a
    tst      r8, #0x40                @ 020BCA30 400018e3
    beq      loc_020BCA60             @ 020BCA34 0900000a
    add      r1, r2, #0x100           @ 020BCA38 011c82e2
    ldrsh    r2, [r1, #0xea]          @ 020BCA3C fa2ed1e1
    sub      r2, r2, #1               @ 020BCA40 012042e2
    strh     r2, [r1, #0xea]          @ 020BCA44 ba2ec1e1
    ldr      r1, [r6, #0x8c]          @ 020BCA48 8c1096e5
    add      r1, r1, #0x100           @ 020BCA4C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020BCA50 fa2ed1e1
    cmp      r2, #0                   @ 020BCA54 000052e3
    strhle   r4, [r1, #0xea]          @ 020BCA58 ba4ec1d1
    b        loc_020BCA90             @ 020BCA5C 0b0000ea
loc_020BCA60:
    tst      r8, #0x80                @ 020BCA60 800018e3
    beq      loc_020BCA90             @ 020BCA64 0900000a
    add      r1, r2, #0x100           @ 020BCA68 011c82e2
    ldrsh    r2, [r1, #0xea]          @ 020BCA6C fa2ed1e1
    add      r2, r2, #1               @ 020BCA70 012082e2
    strh     r2, [r1, #0xea]          @ 020BCA74 ba2ec1e1
    ldr      r1, [r6, #0x8c]          @ 020BCA78 8c1096e5
    add      r1, r1, #0x100           @ 020BCA7C 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020BCA80 fa2ed1e1
    cmp      r2, #4                   @ 020BCA84 040052e3
    movge    r2, #4                   @ 020BCA88 0420a0a3
    strhge   r2, [r1, #0xea]          @ 020BCA8C ba2ec1a1
loc_020BCA90:
    cmp      r0, #0                   @ 020BCA90 000050e3
    mov      r3, #0                   @ 020BCA94 0030a0e3
    blt      sub_020BCAC8             @ 020BCA98 0a0000ba
    cmp      r0, #4                   @ 020BCA9C 040050e3
    bgt      sub_020BCAC8             @ 020BCAA0 080000ca
    ldr      r1, [r6, #0x8c]          @ 020BCAA4 8c1096e5
    ldrsh    r2, [sp]                 @ 020BCAA8 f020dde1
    add      r1, r1, #0x100           @ 020BCAAC 011c81e2
    strh     r0, [r1, #0xea]          @ 020BCAB0 ba0ec1e1
    ldr      r1, [r6, #0x8c]          @ 020BCAB4 8c1096e5
    add      r1, r1, #0x100           @ 020BCAB8 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BCABC fa1ed1e1
    cmp      r2, r1                   @ 020BCAC0 010052e1
    moveq    r3, #1                   @ 020BCAC4 0130a003

@ ======================================================================
@ sub_020BCAC8  [arm]  addr=0x020BCAC8 size=0x260  category=unknown
@   - Contains a loop
@   - Calls: sub_020BCDA0, sub_0208C1D4, sub_020B8F60, sub_020C832C, sub_0208C0D0, sub_020C8314, sub_020C7F3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BCAC8:
    .arm
    tst      r5, #1                   @ 020BCAC8 010015e3
    bne      loc_020BCAD8             @ 020BCACC 0100001a
    cmp      r3, #1                   @ 020BCAD0 010053e3
    bne      loc_020BCB70             @ 020BCAD4 2500001a
loc_020BCAD8:
    ldr      r2, [r6, #0x8c]          @ 020BCAD8 8c2096e5
    mov      r1, #0                   @ 020BCADC 0010a0e3
    ldr      r0, [r2, #0x1d4]         @ 020BCAE0 d40192e5
    tst      r0, #0x40000             @ 020BCAE4 010710e3
    beq      loc_020BCB00             @ 020BCAE8 0400000a
    add      r0, r2, #0x100           @ 020BCAEC 010c82e2
    ldrsh    r0, [r0, #0xea]          @ 020BCAF0 fa0ed0e1
    cmp      r0, #0                   @ 020BCAF4 000050e3
    subne    r1, r1, #1               @ 020BCAF8 01104112
    b        loc_020BCB40             @ 020BCAFC 0f0000ea
loc_020BCB00:
    tst      r0, #0x20000             @ 020BCB00 020810e3
    beq      loc_020BCB1C             @ 020BCB04 0400000a
    add      r0, r2, #0x100           @ 020BCB08 010c82e2
    ldrsh    r0, [r0, #0xea]          @ 020BCB0C fa0ed0e1
    cmp      r0, #2                   @ 020BCB10 020050e3
    subeq    r1, r1, #1               @ 020BCB14 01104102
    b        loc_020BCB40             @ 020BCB18 080000ea
loc_020BCB1C:
    tst      r0, #0x100               @ 020BCB1C 010c10e3
    bne      loc_020BCB2C             @ 020BCB20 0100001a
    tst      r0, #0x10000             @ 020BCB24 010810e3
    beq      loc_020BCB40             @ 020BCB28 0400000a
loc_020BCB2C:
    add      r0, r2, #0x100           @ 020BCB2C 010c82e2
    ldrsh    r0, [r0, #0xea]          @ 020BCB30 fa0ed0e1
    cmp      r0, #2                   @ 020BCB34 020050e3
    cmpne    r0, #4                   @ 020BCB38 04005013
    mvneq    r1, #0                   @ 020BCB3C 0010e003
loc_020BCB40:
    cmp      r1, #0                   @ 020BCB40 000051e3
    bne      loc_020BCB64             @ 020BCB44 0600001a
    mov      r4, #1                   @ 020BCB48 0140a0e3
    mov      r0, r6                   @ 020BCB4C 0600a0e1
    mov      r1, r4                   @ 020BCB50 0410a0e1
    bl       sub_020BCDA0             @ 020BCB54 910000eb
    mov      r0, r4                   @ 020BCB58 0400a0e1
loc_020BCB5C:
    bl       sub_0208C1D4             @ 020BCB5C 9c3dffeb
    b        loc_020BCCF8             @ 020BCB60 640000ea
loc_020BCB64:
    mov      r0, #3                   @ 020BCB64 0300a0e3
    bl       sub_020B8F60             @ 020BCB68 fcf0ffeb
    b        loc_020BCCF8             @ 020BCB6C 610000ea
loc_020BCB70:
    tst      r5, #2                   @ 020BCB70 020015e3
    bne      loc_020BCB80             @ 020BCB74 0100001a
    cmp      r0, #5                   @ 020BCB78 050050e3
    bne      loc_020BCCF8             @ 020BCB7C 5d00001a
loc_020BCB80:
    ldr      r0, [r6, #0x8c]          @ 020BCB80 8c0096e5
    ldr      r0, [r0, #0x1d4]         @ 020BCB84 d40190e5
    tst      r0, #0x100               @ 020BCB88 010c10e3
    beq      loc_020BCC00             @ 020BCB8C 1b00000a
    tst      r0, #0x200               @ 020BCB90 020c10e3
    beq      loc_020BCBC4             @ 020BCB94 0a00000a
    bl       sub_020C832C             @ 020BCB98 e32d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCB9C 8c0096e5
    mvn      r1, #0                   @ 020BCBA0 0010e0e3
    str      r1, [r0, #0x1d8]         @ 020BCBA4 d81180e5
    ldr      r0, [r6, #0x40]          @ 020BCBA8 400096e5
    ldrh     r0, [r0]                 @ 020BCBAC b000d0e1
    tst      r0, #8                   @ 020BCBB0 080010e3
    bne      loc_020BCBD4             @ 020BCBB4 0600001a
    mov      r0, #4                   @ 020BCBB8 0400a0e3
    bl       sub_0208C0D0             @ 020BCBBC 433dffeb
    b        loc_020BCBD4             @ 020BCBC0 030000ea
loc_020BCBC4:
    bl       sub_020C8314             @ 020BCBC4 d22d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCBC8 8c0096e5
    mov      r1, #0x3b                @ 020BCBCC 3b10a0e3
    str      r1, [r0, #0x1d8]         @ 020BCBD0 d81180e5
loc_020BCBD4:
    ldr      r0, [r6, #0x1c]          @ 020BCBD4 1c0096e5
    mov      r1, #2                   @ 020BCBD8 0210a0e3
    lsl      r0, r0, #0x10            @ 020BCBDC 0008a0e1
    asr      r0, r0, #0x10            @ 020BCBE0 4008a0e1
    bl       sub_020C7F3C             @ 020BCBE4 d42c00eb
    ldr      r0, [r6, #0x1c]          @ 020BCBE8 1c0096e5
    mov      r1, #3                   @ 020BCBEC 0310a0e3
    lsl      r0, r0, #0x10            @ 020BCBF0 0008a0e1
    asr      r0, r0, #0x10            @ 020BCBF4 4008a0e1
    bl       sub_020C7F3C             @ 020BCBF8 cf2c00eb
    b        loc_020BCC44             @ 020BCBFC 100000ea
loc_020BCC00:
    tst      r0, #0x10000             @ 020BCC00 010810e3
    beq      loc_020BCC34             @ 020BCC04 0a00000a
    bl       sub_020C832C             @ 020BCC08 c72d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCC0C 8c0096e5
    mvn      r1, #0                   @ 020BCC10 0010e0e3
    str      r1, [r0, #0x1d8]         @ 020BCC14 d81180e5
    ldr      r0, [r6, #0x40]          @ 020BCC18 400096e5
    ldrh     r0, [r0]                 @ 020BCC1C b000d0e1
    tst      r0, #8                   @ 020BCC20 080010e3
    bne      loc_020BCC44             @ 020BCC24 0600001a
    mov      r0, #4                   @ 020BCC28 0400a0e3
    bl       sub_0208C0D0             @ 020BCC2C 273dffeb
    b        loc_020BCC44             @ 020BCC30 030000ea
loc_020BCC34:
    bl       sub_020C8314             @ 020BCC34 b62d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCC38 8c0096e5
    mov      r1, #1                   @ 020BCC3C 0110a0e3
    str      r1, [r0, #0x1d8]         @ 020BCC40 d81180e5
loc_020BCC44:
    mov      r0, #2                   @ 020BCC44 0200a0e3
    b        loc_020BCB5C             @ 020BCC48 c3ffffea
loc_020BCC4C:
    mov      r4, #2                   @ 020BCC4C 0240a0e3
    mov      r0, r6                   @ 020BCC50 0600a0e1
    mov      r1, r4                   @ 020BCC54 0410a0e1
    bl       sub_020BCDA0             @ 020BCC58 500000eb
    cmp      r0, #1                   @ 020BCC5C 010050e3
    bne      loc_020BCCF8             @ 020BCC60 2400001a
    ldr      r0, [r6, #0x8c]          @ 020BCC64 8c0096e5
    add      r0, r0, #0x100           @ 020BCC68 010c80e2
    ldrsh    r0, [r0, #0xea]          @ 020BCC6C fa0ed0e1
    cmp      r0, #0                   @ 020BCC70 000050e3
    bne      loc_020BCC88             @ 020BCC74 0300001a
    bl       sub_020C8314             @ 020BCC78 a52d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCC7C 8c0096e5
    mov      r1, #7                   @ 020BCC80 0710a0e3
    b        loc_020BCCF4             @ 020BCC84 1a0000ea
loc_020BCC88:
    cmp      r0, #1                   @ 020BCC88 010050e3
    bne      loc_020BCCA0             @ 020BCC8C 0300001a
    bl       sub_020C8314             @ 020BCC90 9f2d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCC94 8c0096e5
    mov      r1, #9                   @ 020BCC98 0910a0e3
    b        loc_020BCCF4             @ 020BCC9C 140000ea
loc_020BCCA0:
    cmp      r0, #2                   @ 020BCCA0 020050e3
    bne      loc_020BCCB8             @ 020BCCA4 0300001a
    bl       sub_020C8314             @ 020BCCA8 992d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCCAC 8c0096e5
    mov      r1, #0xd                 @ 020BCCB0 0d10a0e3
    b        loc_020BCCF4             @ 020BCCB4 0e0000ea
loc_020BCCB8:
    cmp      r0, #3                   @ 020BCCB8 030050e3
    bne      loc_020BCCD0             @ 020BCCBC 0300001a
    bl       sub_020C8314             @ 020BCCC0 932d00eb
    ldr      r0, [r6, #0x8c]          @ 020BCCC4 8c0096e5
    mov      r1, #0x13                @ 020BCCC8 1310a0e3
    b        loc_020BCCF4             @ 020BCCCC 080000ea
loc_020BCCD0:
    cmp      r0, #4                   @ 020BCCD0 040050e3
    bne      loc_020BCCF8             @ 020BCCD4 0700001a
    bl       sub_020C832C             @ 020BCCD8 932d00eb
    ldr      r2, [r6, #0x40]          @ 020BCCDC 402096e5
    sub      r1, r4, #3               @ 020BCCE0 031044e2
    ldrh     r0, [r2]                 @ 020BCCE4 b000d2e1
    orr      r0, r0, #0x4000          @ 020BCCE8 010980e3
    strh     r0, [r2]                 @ 020BCCEC b000c2e1
    ldr      r0, [r6, #0x8c]          @ 020BCCF0 8c0096e5
loc_020BCCF4:
    str      r1, [r0, #0x1d8]         @ 020BCCF4 d81180e5
loc_020BCCF8:
    ldr      r2, [r6, #0x8c]          @ 020BCCF8 8c2096e5
    ldrsh    r1, [sp]                 @ 020BCCFC f010dde1
    add      r0, r2, #0x100           @ 020BCD00 010c82e2
    ldrsh    r0, [r0, #0xea]          @ 020BCD04 fa0ed0e1
    cmp      r1, r0                   @ 020BCD08 000051e1
    bne      loc_020BCD20             @ 020BCD0C 0300001a
    ldr      r0, [r2, #0x1d4]         @ 020BCD10 d40192e5
    tst      r0, #4                   @ 020BCD14 040010e3
    addeq    sp, sp, #8               @ 020BCD18 08d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 020BCD1C f081bd08
loc_020BCD20:
    mov      r5, #0                   @ 020BCD20 0050a0e3
    add      r4, sp, #0               @ 020BCD24 00408de2

@ ======================================================================
@ sub_020BCD28  [arm]  addr=0x020BCD28 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CA194, sub_020BCD28, obj_set_position, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BCD28:
    .arm
    mov      r0, r5                   @ 020BCD28 0500a0e1
    bl       sub_020CA194             @ 020BCD2C 183500eb
    add      r1, r5, #1               @ 020BCD30 011085e2
    lsl      r2, r5, #1               @ 020BCD34 8520a0e1
    lsl      r1, r1, #0x10            @ 020BCD38 0118a0e1
    asr      r5, r1, #0x10            @ 020BCD3C 4158a0e1
    strh     r0, [r4, r2]             @ 020BCD40 b20084e1
    cmp      r5, #4                   @ 020BCD44 040055e3
    blt      sub_020BCD28             @ 020BCD48 f6ffffba
    ldr      r5, [r6, #0x8c]          @ 020BCD4C 8c5096e5
    ldrsh    r4, [sp, #2]             @ 020BCD50 f240dde1
    add      r0, r5, #0x100           @ 020BCD54 010c85e2
    ldrsh    r3, [r0, #0xea]          @ 020BCD58 fa3ed0e1
    ldrsh    r2, [sp, #6]             @ 020BCD5C f620dde1
    ldrsh    r1, [sp]                 @ 020BCD60 f010dde1
    ldr      r0, [r5, #0x28]          @ 020BCD64 280095e5
    smlabb   r2, r3, r2, r4           @ 020BCD68 834202e1
    bl       obj_set_position         @ 020BCD6C 3c20ffeb
    ldr      r0, [r6, #0x8c]          @ 020BCD70 8c0096e5
    ldr      r0, [r0, #0x1d4]         @ 020BCD74 d40190e5
    tst      r0, #4                   @ 020BCD78 040010e3
    bne      loc_020BCD88             @ 020BCD7C 0100001a
    mov      r0, #0                   @ 020BCD80 0000a0e3
    bl       sub_0208C1D4             @ 020BCD84 123dffeb
loc_020BCD88:
    ldr      r1, [r6, #0x8c]          @ 020BCD88 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020BCD8C d40191e5
    bic      r0, r0, #4               @ 020BCD90 0400c0e3
    str      r0, [r1, #0x1d4]         @ 020BCD94 d40181e5
    add      sp, sp, #8               @ 020BCD98 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020BCD9C f081bde8

@ ======================================================================
@ sub_020BCDA0  [arm]  addr=0x020BCDA0 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_02084F00, sub_02084F48, sub_020850D8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BCDA0:
    .arm
    push     {r4, r5, r6, lr}         @ 020BCDA0 70402de9
    mov      r5, r0                   @ 020BCDA4 0050a0e1
    cmp      r1, #0                   @ 020BCDA8 000051e3
    mov      r4, #0                   @ 020BCDAC 0040a0e3
    bne      loc_020BCDD8             @ 020BCDB0 0800001a
    ldr      r2, [r5, #0x8c]          @ 020BCDB4 8c2095e5
    mov      r1, #2                   @ 020BCDB8 0210a0e3
    ldr      r0, [r2, #0x1d4]         @ 020BCDBC d40192e5
    orr      r0, r0, #1               @ 020BCDC0 010080e3
    str      r0, [r2, #0x1d4]         @ 020BCDC4 d40182e5
    ldr      r0, [r5, #0x8c]          @ 020BCDC8 8c0095e5
    ldr      r0, [r0, #0x28]          @ 020BCDCC 280090e5
    bl       obj_flags_set            @ 020BCDD0 ab20ffeb
    b        loc_020BCE48             @ 020BCDD4 1b0000ea
loc_020BCDD8:
    cmp      r1, #1                   @ 020BCDD8 010051e3
    bne      loc_020BCE04             @ 020BCDDC 0800001a
    ldr      r2, [r5, #0x8c]          @ 020BCDE0 8c2095e5
    mov      r1, #1                   @ 020BCDE4 0110a0e3
    ldr      r0, [r2, #0x1d4]         @ 020BCDE8 d40192e5
    orr      r0, r0, #2               @ 020BCDEC 020080e3
    str      r0, [r2, #0x1d4]         @ 020BCDF0 d40182e5
    ldr      r0, [r5, #0x8c]          @ 020BCDF4 8c0095e5
    ldr      r0, [r0, #0x28]          @ 020BCDF8 280090e5
    bl       sub_02084F00             @ 020BCDFC 3f20ffeb
    b        loc_020BCE48             @ 020BCE00 100000ea
loc_020BCE04:
    cmp      r1, #2                   @ 020BCE04 020051e3
    bne      loc_020BCE48             @ 020BCE08 0e00001a
    ldr      r0, [r5, #0x8c]          @ 020BCE0C 8c0095e5
    ldr      r0, [r0, #0x28]          @ 020BCE10 280090e5
    bl       sub_02084F48             @ 020BCE14 4b20ffeb
    ldr      r1, [r5, #0x8c]          @ 020BCE18 8c1095e5
    mov      r6, r0                   @ 020BCE1C 0060a0e1
    ldr      r0, [r1, #0x28]          @ 020BCE20 280091e5
    bl       sub_020850D8             @ 020BCE24 ab20ffeb
    cmp      r6, #1                   @ 020BCE28 010056e3
    bne      loc_020BCE48             @ 020BCE2C 0500001a
    tst      r0, #0x40                @ 020BCE30 400010e3
    ldrne    r1, [r5, #0x8c]          @ 020BCE34 8c109515
    movne    r4, #1                   @ 020BCE38 0140a013
    ldrne    r0, [r1, #0x1d4]         @ 020BCE3C d4019115
    bicne    r0, r0, #2               @ 020BCE40 0200c013
    strne    r0, [r1, #0x1d4]         @ 020BCE44 d4018115
loc_020BCE48:
    mov      r0, r4                   @ 020BCE48 0400a0e1
    pop      {r4, r5, r6, pc}         @ 020BCE4C 7080bde8

@ ======================================================================
@ sub_020BCE50  [arm]  addr=0x020BCE50 size=0x1C4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AB68, sub_020C6660, sub_020C8314, sub_020C79BC, sub_020C7E30, sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BCE50:
    .arm
    push     {r4, r5, r6, lr}         @ 020BCE50 70402de9
    sub      sp, sp, #0x18            @ 020BCE54 18d04de2
    mov      r5, r0                   @ 020BCE58 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020BCE5C 8c0095e5
    ldr      r0, [r0, #0x1d4]         @ 020BCE60 d40190e5
    tst      r0, #0x10000000          @ 020BCE64 010210e3
    addne    sp, sp, #0x18            @ 020BCE68 18d08d12
    popne    {r4, r5, r6, pc}         @ 020BCE6C 7080bd18
    tst      r0, #0x10                @ 020BCE70 100010e3
    addeq    sp, sp, #0x18            @ 020BCE74 18d08d02
    popeq    {r4, r5, r6, pc}         @ 020BCE78 7080bd08
    bl       sub_0209AB68             @ 020BCE7C 3977ffeb
    cmp      r0, #1                   @ 020BCE80 010050e3
    addne    sp, sp, #0x18            @ 020BCE84 18d08d12
    popne    {r4, r5, r6, pc}         @ 020BCE88 7080bd18
    ldr      r2, [r5, #0x8c]          @ 020BCE8C 8c2095e5
    mov      r4, #1                   @ 020BCE90 0140a0e3
    ldr      r1, [r2, #0x1d4]         @ 020BCE94 d41192e5
    mov      r0, r4                   @ 020BCE98 0400a0e1
    bic      r1, r1, #0x10            @ 020BCE9C 1010c1e3
    str      r1, [r2, #0x1d4]         @ 020BCEA0 d41182e5
    ldr      r1, [r5, #0x8c]          @ 020BCEA4 8c1095e5
    ldr      r1, [r1, #0x2c]          @ 020BCEA8 2c1091e5
    bl       sub_020C6660             @ 020BCEAC eb2500eb
    ldr      r0, [r5, #0x8c]          @ 020BCEB0 8c0095e5
    ldr      r1, [r0, #0x1d0]         @ 020BCEB4 d01190e5
    cmp      r1, #0                   @ 020BCEB8 000051e3
    bne      loc_020BCED8             @ 020BCEBC 0500001a
    bl       sub_020C8314             @ 020BCEC0 132d00eb
    ldr      r0, [r5, #0x8c]          @ 020BCEC4 8c0095e5
    mov      r1, #0xf                 @ 020BCEC8 0f10a0e3
    str      r1, [r0, #0x1d8]         @ 020BCECC d81180e5
    add      sp, sp, #0x18            @ 020BCED0 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BCED4 7080bde8
loc_020BCED8:
    cmp      r1, #1                   @ 020BCED8 010051e3
    bne      loc_020BCEF8             @ 020BCEDC 0500001a
    bl       sub_020C8314             @ 020BCEE0 0b2d00eb
    ldr      r0, [r5, #0x8c]          @ 020BCEE4 8c0095e5
    mov      r1, #0x11                @ 020BCEE8 1110a0e3
    str      r1, [r0, #0x1d8]         @ 020BCEEC d81180e5
    add      sp, sp, #0x18            @ 020BCEF0 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BCEF4 7080bde8
loc_020BCEF8:
    cmp      r1, #2                   @ 020BCEF8 020051e3
    bne      loc_020BCF50             @ 020BCEFC 1300001a
    ldr      r1, [r0, #0x1cc]         @ 020BCF00 cc1190e5
    add      r2, sp, #4               @ 020BCF04 04208de2
    mov      r0, r5                   @ 020BCF08 0500a0e1
    bl       sub_020C79BC             @ 020BCF0C aa2a00eb
    ldr      r0, [r5, #0x8c]          @ 020BCF10 8c0095e5
    ldrsh    r2, [sp, #4]             @ 020BCF14 f420dde1
    ldr      r0, [r0, #0x1cc]         @ 020BCF18 cc0190e5
    mov      r1, #0                   @ 020BCF1C 0010a0e3
    bl       sub_020C7E30             @ 020BCF20 c22b00eb
    ldr      r0, [r5, #0x8c]          @ 020BCF24 8c0095e5
    ldrsh    r2, [sp, #6]             @ 020BCF28 f620dde1
    ldr      r0, [r0, #0x1cc]         @ 020BCF2C cc0190e5
    mov      r1, r4                   @ 020BCF30 0410a0e1
    bl       sub_020C7E30             @ 020BCF34 bd2b00eb
    bl       sub_020C8314             @ 020BCF38 f52c00eb
    ldr      r0, [r5, #0x8c]          @ 020BCF3C 8c0095e5
    mov      r1, #0xd                 @ 020BCF40 0d10a0e3
    str      r1, [r0, #0x1d8]         @ 020BCF44 d81180e5
    add      sp, sp, #0x18            @ 020BCF48 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BCF4C 7080bde8
loc_020BCF50:
    cmp      r1, #3                   @ 020BCF50 030051e3
    bne      loc_020BCFC8             @ 020BCF54 1b00001a
    mov      r1, #0                   @ 020BCF58 0010a0e3
    sub      r6, r1, #1               @ 020BCF5C 016041e2
    ldr      r0, [r0, #0x1cc]         @ 020BCF60 cc0190e5
    mov      r2, r6                   @ 020BCF64 0620a0e1
    bl       sub_020C7E30             @ 020BCF68 b02b00eb
    ldr      r0, [r5, #0x8c]          @ 020BCF6C 8c0095e5
    mov      r1, r4                   @ 020BCF70 0410a0e1
    ldr      r0, [r0, #0x1cc]         @ 020BCF74 cc0190e5
    mov      r2, r6                   @ 020BCF78 0620a0e1
    bl       sub_020C7E30             @ 020BCF7C ab2b00eb
    ldr      r0, [r5, #0x1c]          @ 020BCF80 1c0095e5
    mov      r1, #0xa                 @ 020BCF84 0a10a0e3
    rsb      r2, r0, #1               @ 020BCF88 012060e2
    add      r0, sp, #8               @ 020BCF8C 08008de2
    strh     r2, [sp, #4]             @ 020BCF90 b420cde1
    str      r1, [sp, #8]             @ 020BCF94 08108de5
    sub      r4, sp, #0xc             @ 020BCF98 0c404de2
    ldm      r0, {r0, r1, r2, r3}     @ 020BCF9C 0f0090e8
    stm      r4, {r0, r1, r2, r3}     @ 020BCFA0 0f0084e8
    ldrsh    r0, [sp, #4]             @ 020BCFA4 f400dde1
    ldm      r4, {r1, r2, r3}         @ 020BCFA8 0e0094e8
    bl       sub_020BBA54             @ 020BCFAC a8faffeb
    bl       sub_020C8314             @ 020BCFB0 d72c00eb
    ldr      r0, [r5, #0x8c]          @ 020BCFB4 8c0095e5
    mov      r1, #0xd                 @ 020BCFB8 0d10a0e3
    str      r1, [r0, #0x1d8]         @ 020BCFBC d81180e5
    add      sp, sp, #0x18            @ 020BCFC0 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BCFC4 7080bde8
loc_020BCFC8:
    cmp      r1, #4                   @ 020BCFC8 040051e3
    bne      loc_020BCFE8             @ 020BCFCC 0500001a
    bl       sub_020C8314             @ 020BCFD0 cf2c00eb
    ldr      r0, [r5, #0x8c]          @ 020BCFD4 8c0095e5
    mov      r1, #5                   @ 020BCFD8 0510a0e3
    str      r1, [r0, #0x1d8]         @ 020BCFDC d81180e5
    add      sp, sp, #0x18            @ 020BCFE0 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BCFE4 7080bde8
loc_020BCFE8:
    ldr      r0, [pc, #0x20]          @ 020BCFE8 20009fe5
    cmp      r1, r0                   @ 020BCFEC 000051e1
    addne    sp, sp, #0x18            @ 020BCFF0 18d08d12
    popne    {r4, r5, r6, pc}         @ 020BCFF4 7080bd18
    bl       sub_020C8314             @ 020BCFF8 c52c00eb
    ldr      r0, [r5, #0x8c]          @ 020BCFFC 8c0095e5
    mov      r1, #5                   @ 020BD000 0510a0e3
    str      r1, [r0, #0x1d8]         @ 020BD004 d81180e5
    add      sp, sp, #0x18            @ 020BD008 18d08de2
    pop      {r4, r5, r6, pc}         @ 020BD00C 7080bde8
    .word    0x0000270F          @ 020BD010

@ ======================================================================
@ sub_020BD014  [arm]  addr=0x020BD014 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C7B44
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD014:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020BD014 f8412de9
    sub      sp, sp, #0x3c            @ 020BD018 3cd04de2
    mov      r7, r0                   @ 020BD01C 0070a0e1
    ldr      r0, [r7, #0x8c]          @ 020BD020 8c0097e5
    add      r1, sp, #0xc             @ 020BD024 0c108de2
    ldr      r0, [r0, #0x1cc]         @ 020BD028 cc0190e5
    mov      r6, #0                   @ 020BD02C 0060a0e3
    bl       sub_020C7B44             @ 020BD030 c32a00eb
    sub      r1, r6, #1               @ 020BD034 011046e2
    cmp      r0, r1                   @ 020BD038 010050e1
    addeq    sp, sp, #0x3c            @ 020BD03C 3cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020BD040 f881bd08
    mov      r5, r6                   @ 020BD044 0650a0e1
    mov      r4, #1                   @ 020BD048 0140a0e3
    add      r8, sp, #0x24            @ 020BD04C 24808de2

@ ======================================================================
@ sub_020BD050  [arm]  addr=0x020BD050 size=0x10C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA180, sub_020C8144, sub_020BD050, sub_020C651C, sub_020C6660
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD050:
    .arm
    add      r0, r5, #7               @ 020BD050 070085e2
    lsl      r0, r0, #1               @ 020BD054 8000a0e1
    bl       sub_020CA180             @ 020BD058 483400eb
    mov      r2, r0                   @ 020BD05C 0020a0e1
    mov      r0, r7                   @ 020BD060 0700a0e1
    mov      r1, r4                   @ 020BD064 0410a0e1
    bl       sub_020C8144             @ 020BD068 352c00eb
    add      r1, r5, #1               @ 020BD06C 011085e2
    lsl      r1, r1, #0x10            @ 020BD070 0118a0e1
    str      r0, [r8, r5, lsl #2]     @ 020BD074 050188e7
    asr      r5, r1, #0x10            @ 020BD078 4158a0e1
    cmp      r5, #6                   @ 020BD07C 060055e3
    blt      sub_020BD050             @ 020BD080 f2ffffba
    ldrsh    r0, [sp, #0xc]           @ 020BD084 fc00dde1
    cmn      r0, #1                   @ 020BD088 010070e3
    beq      loc_020BD0AC             @ 020BD08C 0600000a
    mov      r0, #0x1a                @ 020BD090 1a00a0e3
    bl       sub_020CA180             @ 020BD094 393400eb
    mov      r2, r0                   @ 020BD098 0020a0e1
    mov      r0, r7                   @ 020BD09C 0700a0e1
    mov      r1, r4                   @ 020BD0A0 0410a0e1
    bl       sub_020C8144             @ 020BD0A4 262c00eb
    str      r0, [sp, #0x28]          @ 020BD0A8 28008de5
loc_020BD0AC:
    ldrsh    r0, [sp, #0xe]           @ 020BD0AC fe00dde1
    cmn      r0, #1                   @ 020BD0B0 010070e3
    beq      loc_020BD0D4             @ 020BD0B4 0600000a
    mov      r0, #0x1c                @ 020BD0B8 1c00a0e3
    bl       sub_020CA180             @ 020BD0BC 2f3400eb
    mov      r2, r0                   @ 020BD0C0 0020a0e1
    mov      r0, r7                   @ 020BD0C4 0700a0e1
    mov      r1, #1                   @ 020BD0C8 0110a0e3
    bl       sub_020C8144             @ 020BD0CC 1c2c00eb
    str      r0, [sp, #0x2c]          @ 020BD0D0 2c008de5
loc_020BD0D4:
    ldr      r2, [r7, #0x8c]          @ 020BD0D4 8c2097e5
    mov      r4, #0                   @ 020BD0D8 0040a0e3
    add      r0, r2, #0x200           @ 020BD0DC 020c82e2
    ldrsh    r1, [r0, #0x1c]          @ 020BD0E0 fc11d0e1
    add      r3, sp, #0x28            @ 020BD0E4 28308de2
    cmp      r1, #0                   @ 020BD0E8 000051e3
    ldrsheq  r0, [r0, #0x1e]          @ 020BD0EC fe01d001
    ldrsh    r1, [sp, #0xc]           @ 020BD0F0 fc10dde1
    cmpeq    r0, #0                   @ 020BD0F4 00005003
    mvn      r0, #0                   @ 020BD0F8 0000e0e3
    orreq    r6, r6, #0x2000          @ 020BD0FC 026a8603
    cmp      r1, r0                   @ 020BD100 000051e1
    ldrsheq  r1, [sp, #0xe]           @ 020BD104 fe10dd01
    cmpeq    r1, r0                   @ 020BD108 00005101
    orreq    r6, r6, #0x4000          @ 020BD10C 01698603
    orr      r0, r6, #0x10000         @ 020BD110 010886e3
    str      r0, [sp]                 @ 020BD114 00008de5
    str      r4, [sp, #4]             @ 020BD118 04408de5
    ldr      r0, [r2, #0x2c]          @ 020BD11C 2c0092e5
    mov      r1, #5                   @ 020BD120 0510a0e3
    str      r0, [sp, #8]             @ 020BD124 08008de5
    ldr      r2, [sp, #0x24]          @ 020BD128 24209de5
    mov      r0, r7                   @ 020BD12C 0700a0e1
    bl       sub_020C651C             @ 020BD130 f92400eb
    ldr      r2, [r7, #0x8c]          @ 020BD134 8c2097e5
    mov      r0, r4                   @ 020BD138 0400a0e1
    ldr      r1, [r2, #0x1d4]         @ 020BD13C d41192e5
    orr      r1, r1, #0x10            @ 020BD140 101081e3
    str      r1, [r2, #0x1d4]         @ 020BD144 d41182e5
    ldr      r1, [r7, #0x8c]          @ 020BD148 8c1097e5
    ldr      r1, [r1, #0x2c]          @ 020BD14C 2c1091e5
    bl       sub_020C6660             @ 020BD150 422500eb
    add      sp, sp, #0x3c            @ 020BD154 3cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020BD158 f881bde8

@ ======================================================================
@ sub_020BD15C  [arm]  addr=0x020BD15C size=0x10C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA1DC, sub_020C7E50, sub_020CA238, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BD15C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020BD15C f0412de9
    sub      sp, sp, #8               @ 020BD160 08d04de2
    mov      r7, r0                   @ 020BD164 0070a0e1
    ldr      r0, [r7, #0x40]          @ 020BD168 400097e5
    mov      r4, #0                   @ 020BD16C 0040a0e3
    ldrh     r0, [r0]                 @ 020BD170 b000d0e1
    tst      r0, #0x100               @ 020BD174 010c10e3
    bne      loc_020BD184             @ 020BD178 0100001a
    tst      r0, #4                   @ 020BD17C 040010e3
    beq      loc_020BD1A4             @ 020BD180 0700000a
loc_020BD184:
    ldr      r0, [r7, #0x8c]          @ 020BD184 8c0097e5
    mov      r6, #1                   @ 020BD188 0160a0e3
    str      r4, [r0, #0x1cc]         @ 020BD18C cc4180e5
    ldr      r1, [r7, #0x48]          @ 020BD190 481097e5
    ldr      r0, [r7, #0x8c]          @ 020BD194 8c0097e5
    ldrsh    r1, [r1]                 @ 020BD198 f010d1e1
    add      r0, r0, #0x200           @ 020BD19C 020c80e2
    b        loc_020BD1F8             @ 020BD1A0 140000ea
loc_020BD1A4:
    tst      r0, #0x10                @ 020BD1A4 100010e3
    bne      loc_020BD1B4             @ 020BD1A8 0100001a
    tst      r0, #0x20                @ 020BD1AC 200010e3
    beq      loc_020BD1D0             @ 020BD1B0 0600000a
loc_020BD1B4:
    ldr      r1, [r7, #0x5c]          @ 020BD1B4 5c1097e5
    ldr      r0, [r7, #0x8c]          @ 020BD1B8 8c0097e5
    mov      r6, #0                   @ 020BD1BC 0060a0e3
    str      r1, [r0, #0x1cc]         @ 020BD1C0 cc1180e5
    ldr      r0, [r7, #0x8c]          @ 020BD1C4 8c0097e5
    sub      r1, r6, #1               @ 020BD1C8 011046e2
    b        loc_020BD1F4             @ 020BD1CC 080000ea
loc_020BD1D0:
    ldr      r0, [r7, #0x44]          @ 020BD1D0 440097e5
    mov      r6, r4                   @ 020BD1D4 0460a0e1
    ldrsh    r2, [r0]                 @ 020BD1D8 f020d0e1
    ldr      r0, [r7, #0x8c]          @ 020BD1DC 8c0097e5
    sub      r1, r6, #1               @ 020BD1E0 011046e2
    add      r2, r7, r2, lsl #2       @ 020BD1E4 022187e0
    ldr      r2, [r2, #0x74]          @ 020BD1E8 742092e5
    str      r2, [r0, #0x1cc]         @ 020BD1EC cc2180e5
    ldr      r0, [r7, #0x8c]          @ 020BD1F0 8c0097e5
loc_020BD1F4:
    add      r0, r0, #0x200           @ 020BD1F4 020c80e2
loc_020BD1F8:
    strh     r1, [r0, #0x1a]          @ 020BD1F8 ba11c0e1
    mov      r5, #0                   @ 020BD1FC 0050a0e3
    mov      r0, r5                   @ 020BD200 0500a0e1
    bl       sub_020CA1DC             @ 020BD204 f43300eb
    mov      r8, #1                   @ 020BD208 0180a0e3
    mov      r1, r0                   @ 020BD20C 0010a0e1
    mov      r0, r7                   @ 020BD210 0700a0e1
    mov      r2, r8                   @ 020BD214 0820a0e1
    bl       sub_020C7E50             @ 020BD218 0c2b00eb
    mov      r0, r5                   @ 020BD21C 0500a0e1
    bl       sub_020CA238             @ 020BD220 043400eb
    sub      r1, r8, #2               @ 020BD224 021048e2
    str      r1, [sp]                 @ 020BD228 00108de5
    str      r1, [sp, #4]             @ 020BD22C 04108de5
    ldr      r1, [r7, #0x20]          @ 020BD230 201097e5
    ldr      r2, [r7, #0x24]          @ 020BD234 242097e5
    ldr      r3, [r7, #0x28]          @ 020BD238 283097e5
    lsl      r1, r1, #0x10            @ 020BD23C 0118a0e1
    lsl      r2, r2, #0x10            @ 020BD240 0228a0e1
    lsl      r3, r3, #0x10            @ 020BD244 0338a0e1
    asr      r1, r1, #0x10            @ 020BD248 4118a0e1
    asr      r2, r2, #0x10            @ 020BD24C 4228a0e1
    asr      r3, r3, #0x10            @ 020BD250 4338a0e1
    bl       sub_020B802C             @ 020BD254 74ebffeb
    mov      r0, r5                   @ 020BD258 0500a0e1
    bl       resource_ref_acquire     @ 020BD25C b22effeb
    mov      r0, #3                   @ 020BD260 0300a0e3
    bl       resource_ref_acquire     @ 020BD264 b02effeb

@ ======================================================================
@ sub_020BD268  [arm]  addr=0x020BD268 size=0x148  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA228, sub_020B8320, sub_020892D0, sub_020BD268, sub_020C83D8, msg_alloc_slot, msg_setup_pack4, sub_020C6B4C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD268:
    .arm
    add      r0, r5, #4               @ 020BD268 040085e2
    bl       thunk_020CA228           @ 020BD26C ed3300eb
    ldr      r2, [r7, #0x28]          @ 020BD270 282097e5
    mov      r1, r0                   @ 020BD274 0010a0e1
    lsl      r0, r2, #0x10            @ 020BD278 0208a0e1
    asr      r0, r0, #0x10            @ 020BD27C 4008a0e1
    str      r0, [sp]                 @ 020BD280 00008de5
    ldr      r0, [r7, #0x24]          @ 020BD284 240097e5
    ldr      r2, [r7, #0x20]          @ 020BD288 202097e5
    sub      r0, r0, #1               @ 020BD28C 010040e2
    lsl      r2, r2, #0x10            @ 020BD290 0228a0e1
    lsl      r3, r0, #0x10            @ 020BD294 0038a0e1
    ldr      r8, [r7, #0x8c]          @ 020BD298 8c8097e5
    asr      r2, r2, #0x10            @ 020BD29C 4228a0e1
    ldr      r0, [r8, r5, lsl #2]     @ 020BD2A0 050198e7
    asr      r3, r3, #0x10            @ 020BD2A4 4338a0e1
    bl       sub_020B8320             @ 020BD2A8 1cecffeb
    ldr      r0, [r7, #0x8c]          @ 020BD2AC 8c0097e5
    ldr      r0, [r0, r5, lsl #2]     @ 020BD2B0 050190e7
    bl       sub_020892D0             @ 020BD2B4 0530ffeb
    add      r0, r5, #1               @ 020BD2B8 010085e2
    lsl      r0, r0, #0x10            @ 020BD2BC 0008a0e1
    asr      r5, r0, #0x10            @ 020BD2C0 4058a0e1
    cmp      r5, #7                   @ 020BD2C4 070055e3
    blt      sub_020BD268             @ 020BD2C8 e6ffffba
    mov      r5, #3                   @ 020BD2CC 0350a0e3
    mov      r0, r7                   @ 020BD2D0 0700a0e1
    mov      r1, r5                   @ 020BD2D4 0510a0e1
    mov      r2, #7                   @ 020BD2D8 0720a0e3
    bl       sub_020C83D8             @ 020BD2DC 3d2c00eb
    bl       msg_alloc_slot           @ 020BD2E0 b8a1ffeb
    ldr      r1, [r7, #0x8c]          @ 020BD2E4 8c1097e5
    str      r0, [r1, #0x18c]         @ 020BD2E8 8c0181e5
    ldr      r0, [r7, #0x8c]          @ 020BD2EC 8c0097e5
    mov      r1, r4                   @ 020BD2F0 0410a0e1
    ldr      r0, [r0, #0x18c]         @ 020BD2F4 8c0190e5
    bl       msg_setup_pack4          @ 020BD2F8 952401eb
    mov      r0, r7                   @ 020BD2FC 0700a0e1
    mov      r1, r4                   @ 020BD300 0410a0e1
    bl       sub_020C6B4C             @ 020BD304 102600eb
    mov      r0, #0xa                 @ 020BD308 0a00a0e3
    bl       thunk_020CA1F0           @ 020BD30C b73300eb
    mov      r1, r0                   @ 020BD310 0010a0e1
    mov      r2, r5                   @ 020BD314 0520a0e1
    mov      r0, r7                   @ 020BD318 0700a0e1
    bl       sub_020C6D20             @ 020BD31C 7f2600eb
    mov      r8, #1                   @ 020BD320 0180a0e3
    mov      r0, r7                   @ 020BD324 0700a0e1
    mov      r1, r8                   @ 020BD328 0810a0e1
    bl       format_020C80DC          @ 020BD32C 6a2b00eb
    mov      r5, #0xc                 @ 020BD330 0c50a0e3
    mov      r0, r5                   @ 020BD334 0500a0e1
    bl       sub_020CA214             @ 020BD338 b53300eb
    mov      r2, r0                   @ 020BD33C 0020a0e1
    mov      r1, r8                   @ 020BD340 0810a0e1
    mov      r0, r7                   @ 020BD344 0700a0e1
    bl       sub_020C8144             @ 020BD348 7d2b00eb
    ldr      r2, [r7, #0x8c]          @ 020BD34C 8c2097e5
    sub      r3, r5, #0xd             @ 020BD350 0d3045e2
    ldr      r5, [r2, #0xc]           @ 020BD354 0c5092e5
    mov      r1, r4                   @ 020BD358 0410a0e1
    str      r3, [sp]                 @ 020BD35C 00308de5
    str      r0, [sp, #4]             @ 020BD360 04008de5
    mov      r2, r4                   @ 020BD364 0420a0e1
    mov      r0, r5                   @ 020BD368 0500a0e1
    mov      r3, r4                   @ 020BD36C 0430a0e1
    bl       sub_0208927C             @ 020BD370 c12fffeb
    mov      r0, r5                   @ 020BD374 0500a0e1
    bl       sub_020892A4             @ 020BD378 c92fffeb
    ldr      r3, [r7, #0x8c]          @ 020BD37C 8c3097e5
    mov      r1, r6                   @ 020BD380 0610a0e1
    str      r4, [sp]                 @ 020BD384 00408de5
    ldr      r2, [r3, #0x1cc]         @ 020BD388 cc2193e5
    add      r3, r3, #0x200           @ 020BD38C 023c83e2
    ldrsh    r3, [r3, #0x1a]          @ 020BD390 fa31d3e1
    mov      r0, r7                   @ 020BD394 0700a0e1
    bl       sub_020BD500             @ 020BD398 580000eb
    add      sp, sp, #8               @ 020BD39C 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020BD3A0 f081bde8
    .word    0xE59FC000          @ 020BD3A4
    .word    0xE12FFF1C          @ 020BD3A8
    .word    0x02079140          @ 020BD3AC | func pointer -> task_get_current

@ ======================================================================
@ sub_020BD3B0  [arm]  addr=0x020BD3B0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BD3B0:
    .arm
    push     {r3, r4, r5, lr}         @ 020BD3B0 38402de9
    bl       task_get_current         @ 020BD3B4 61effeeb
    mov      r5, r0                   @ 020BD3B8 0050a0e1
    mov      r4, #0                   @ 020BD3BC 0040a0e3

@ ======================================================================
@ sub_020BD3C0  [arm]  addr=0x020BD3C0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BD3C0, resource_ref_release, msg_free_slot, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD3C0:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020BD3C0 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BD3C4 040190e7
    bl       sub_020B8308             @ 020BD3C8 ceebffeb
    add      r0, r4, #1               @ 020BD3CC 010084e2
    lsl      r0, r0, #0x10            @ 020BD3D0 0008a0e1
    asr      r4, r0, #0x10            @ 020BD3D4 4048a0e1
    cmp      r4, #7                   @ 020BD3D8 070054e3
    blt      sub_020BD3C0             @ 020BD3DC f7ffffba
    mov      r0, #0                   @ 020BD3E0 0000a0e3
    bl       resource_ref_release     @ 020BD3E4 6e2effeb
    mov      r0, #3                   @ 020BD3E8 0300a0e3
    bl       resource_ref_release     @ 020BD3EC 6c2effeb
    ldr      r0, [r5, #0x8c]          @ 020BD3F0 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020BD3F4 8c0190e5
    bl       msg_free_slot            @ 020BD3F8 7c2401eb
    mov      r4, #1                   @ 020BD3FC 0140a0e3
    mov      r0, r5                   @ 020BD400 0500a0e1
    mov      r1, r4                   @ 020BD404 0410a0e1
    bl       sub_020C6B4C             @ 020BD408 cf2500eb
    mov      r0, r5                   @ 020BD40C 0500a0e1
    mov      r1, r4                   @ 020BD410 0410a0e1
    bl       sub_020C7EFC             @ 020BD414 b82a00eb
    mov      r0, r5                   @ 020BD418 0500a0e1
    mov      r1, r4                   @ 020BD41C 0410a0e1
    bl       sub_020C812C             @ 020BD420 412b00eb
    pop      {r3, r4, r5, pc}         @ 020BD424 3880bde8
    .word    0xE92D000F          @ 020BD428

@ ======================================================================
@ sub_020BD42C  [arm]  addr=0x020BD42C size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BD500
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BD42C:
    .arm
    push     {r3, lr}                 @ 020BD42C 08402de9
    ldr      r1, [sp, #0xc]           @ 020BD430 0c109de5
    cmp      r1, #0xe                 @ 020BD434 0e0051e3
    popne    {r3, lr}                 @ 020BD438 0840bd18
    addne    sp, sp, #0x10            @ 020BD43C 10d08d12
    bxne     lr                       @ 020BD440 1eff2f11
    ldr      r1, [r0, #0x40]          @ 020BD444 401090e5
    ldrh     r1, [r1]                 @ 020BD448 b010d1e1
    tst      r1, #0x100               @ 020BD44C 010c11e3
    bne      loc_020BD45C             @ 020BD450 0100001a
    tst      r1, #4                   @ 020BD454 040011e3
    beq      loc_020BD480             @ 020BD458 0800000a
loc_020BD45C:
    ldr      r1, [r0, #0x8c]          @ 020BD45C 8c1090e5
    mov      r2, #0                   @ 020BD460 0020a0e3
    str      r2, [r1, #0x1cc]         @ 020BD464 cc2181e5
    ldr      r2, [r0, #0x48]          @ 020BD468 482090e5
    ldr      r1, [r0, #0x8c]          @ 020BD46C 8c1090e5
    ldrsh    r3, [r2]                 @ 020BD470 f030d2e1
    add      r2, r1, #0x200           @ 020BD474 022c81e2
    mov      r1, #1                   @ 020BD478 0110a0e3
    b        loc_020BD4D4             @ 020BD47C 140000ea
loc_020BD480:
    tst      r1, #0x10                @ 020BD480 100011e3
    bne      loc_020BD490             @ 020BD484 0100001a
    tst      r1, #0x20                @ 020BD488 200011e3
    beq      loc_020BD4AC             @ 020BD48C 0600000a
loc_020BD490:
    ldr      r3, [r0, #0x5c]          @ 020BD490 5c3090e5
    ldr      r2, [r0, #0x8c]          @ 020BD494 8c2090e5
    mov      r1, #0                   @ 020BD498 0010a0e3
    str      r3, [r2, #0x1cc]         @ 020BD49C cc3182e5
    ldr      r2, [r0, #0x8c]          @ 020BD4A0 8c2090e5
    sub      r3, r1, #1               @ 020BD4A4 013041e2
    b        loc_020BD4D0             @ 020BD4A8 080000ea
loc_020BD4AC:
    ldr      r2, [r0, #0x44]          @ 020BD4AC 442090e5
    mov      r1, #0                   @ 020BD4B0 0010a0e3
    ldrsh    ip, [r2]                 @ 020BD4B4 f0c0d2e1
    ldr      r2, [r0, #0x8c]          @ 020BD4B8 8c2090e5
    sub      r3, r1, #1               @ 020BD4BC 013041e2
    add      ip, r0, ip, lsl #2       @ 020BD4C0 0cc180e0
    ldr      ip, [ip, #0x74]          @ 020BD4C4 74c09ce5
    str      ip, [r2, #0x1cc]         @ 020BD4C8 ccc182e5
    ldr      r2, [r0, #0x8c]          @ 020BD4CC 8c2090e5
loc_020BD4D0:
    add      r2, r2, #0x200           @ 020BD4D0 022c82e2
loc_020BD4D4:
    strh     r3, [r2, #0x1a]          @ 020BD4D4 ba31c2e1
    ldrsh    r2, [sp, #0x14]          @ 020BD4D8 f421dde1
    ldr      ip, [r0, #0x8c]          @ 020BD4DC 8cc090e5
    str      r2, [sp]                 @ 020BD4E0 00208de5
    add      r2, ip, #0x200           @ 020BD4E4 022c8ce2
    ldrsh    r3, [r2, #0x1a]          @ 020BD4E8 fa31d2e1
    ldr      r2, [ip, #0x1cc]         @ 020BD4EC cc219ce5
    bl       sub_020BD500             @ 020BD4F0 020000eb
    pop      {r3, lr}                 @ 020BD4F4 0840bde8
    add      sp, sp, #0x10            @ 020BD4F8 10d08de2
    bx       lr                       @ 020BD4FC 1eff2fe1

@ ======================================================================
@ sub_020BD500  [arm]  addr=0x020BD500 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BD500:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BD500 f04f2de9
    sub      sp, sp, #0x24            @ 020BD504 24d04de2
    movs     sb, r1                   @ 020BD508 0190b0e1
    mov      sl, r0                   @ 020BD50C 00a0a0e1
    mov      r6, r2                   @ 020BD510 0260a0e1
    mov      r8, r3                   @ 020BD514 0380a0e1
    ldr      r7, [sp, #0x48]          @ 020BD518 48709de5
    mvn      r4, #0                   @ 020BD51C 0040e0e3
    bne      loc_020BD530             @ 020BD520 0200001a
    cmp      r6, #0                   @ 020BD524 000056e3
    addeq    sp, sp, #0x24            @ 020BD528 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BD52C f08fbd08
loc_020BD530:
    cmp      sb, #1                   @ 020BD530 010059e3
    bne      loc_020BD544             @ 020BD534 0200001a
    cmp      r8, r4                   @ 020BD538 040058e1
    addeq    sp, sp, #0x24            @ 020BD53C 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BD540 f08fbd08
loc_020BD544:
    mov      r5, #0                   @ 020BD544 0050a0e3

@ ======================================================================
@ sub_020BD548  [arm]  addr=0x020BD548 size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020BD548, species_get_info, sub_020AC828, sub_020AD768, sub_02106474, sub_020CA214, sub_0208927C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD548:
    .arm
    cmp      r5, #3                   @ 020BD548 030055e3
    beq      loc_020BD55C             @ 020BD54C 0200000a
    ldr      r0, [sl, #0x8c]          @ 020BD550 8c009ae5
    ldr      r0, [r0, r5, lsl #2]     @ 020BD554 050190e7
    bl       sub_020892D0             @ 020BD558 5c2fffeb
loc_020BD55C:
    add      r0, r5, #1               @ 020BD55C 010085e2
    lsl      r0, r0, #0x10            @ 020BD560 0008a0e1
    asr      r5, r0, #0x10            @ 020BD564 4058a0e1
    cmp      r5, #7                   @ 020BD568 070055e3
    blt      sub_020BD548             @ 020BD56C f5ffffba
    cmp      sb, #0                   @ 020BD570 000059e3
    ldrsheq  r8, [r6, #0xc]           @ 020BD574 fc80d601
    cmp      sb, #0                   @ 020BD578 000059e3
    bne      loc_020BD598             @ 020BD57C 0500001a
    add      r0, r6, r7, lsl #1       @ 020BD580 870086e0
    ldrsh    r0, [r0, #0x46]          @ 020BD584 f604d0e1
    cmp      r0, r4                   @ 020BD588 040050e1
    addeq    sp, sp, #0x24            @ 020BD58C 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BD590 f08fbd08
    b        loc_020BD5B8             @ 020BD594 070000ea
loc_020BD598:
    mov      r0, r8                   @ 020BD598 0800a0e1
    bl       species_get_info         @ 020BD59C 8dbcffeb
    ldr      r0, [r0]                 @ 020BD5A0 000090e5
    add      r0, r0, r7, lsl #1       @ 020BD5A4 870080e0
    ldrsh    r0, [r0, #0x1e]          @ 020BD5A8 fe01d0e1
    cmp      r0, r4                   @ 020BD5AC 040050e1
    addeq    sp, sp, #0x24            @ 020BD5B0 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BD5B4 f08fbd08
loc_020BD5B8:
    bl       sub_020AC828             @ 020BD5B8 9abcffeb
    mov      r6, r0                   @ 020BD5BC 0060a0e1
    ldr      r0, [sl, #0x8c]          @ 020BD5C0 8c009ae5
    mov      sb, #5                   @ 020BD5C4 0590a0e3
    add      r0, r0, #0x200           @ 020BD5C8 020c80e2
    strh     sb, [r0, #0x1c]          @ 020BD5CC bc91c0e1
    ldr      r0, [sl, #0x40]          @ 020BD5D0 40009ae5
    mov      r5, #0                   @ 020BD5D4 0050a0e3
    ldrh     r0, [r0]                 @ 020BD5D8 b000d0e1
    tst      r0, #0x100               @ 020BD5DC 010c10e3
    beq      loc_020BD650             @ 020BD5E0 1a00000a
    mov      r0, r8                   @ 020BD5E4 0800a0e1
    bl       sub_020AD768             @ 020BD5E8 5ec0ffeb
    ldr      r1, [sl, #0x8c]          @ 020BD5EC 8c109ae5
    cmp      r7, #1                   @ 020BD5F0 010057e3
    add      r1, r1, #0x200           @ 020BD5F4 021c81e2
    strh     r0, [r1, #0x1c]          @ 020BD5F8 bc01c1e1
    bne      loc_020BD614             @ 020BD5FC 0400001a
    ldr      r0, [sl, #0x8c]          @ 020BD600 8c009ae5
    add      r0, r0, #0x200           @ 020BD604 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BD608 fc01d0e1
    cmp      r0, #1                   @ 020BD60C 010050e3
    b        loc_020BD62C             @ 020BD610 050000ea
loc_020BD614:
    cmp      r7, #2                   @ 020BD614 020057e3
    bne      loc_020BD634             @ 020BD618 0500001a
    ldr      r0, [sl, #0x8c]          @ 020BD61C 8c009ae5
    add      r0, r0, #0x200           @ 020BD620 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BD624 fc01d0e1
    cmp      r0, #3                   @ 020BD628 030050e3
loc_020BD62C:
    sublt    r5, sb, #6               @ 020BD62C 065049b2
    b        loc_020BD650             @ 020BD630 060000ea
loc_020BD634:
    cmp      r7, #3                   @ 020BD634 030057e3
    bne      loc_020BD650             @ 020BD638 0400001a
    ldr      r0, [sl, #0x8c]          @ 020BD63C 8c009ae5
    add      r0, r0, #0x200           @ 020BD640 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BD644 fc01d0e1
    cmp      r0, #5                   @ 020BD648 050050e3
    subne    r5, sb, #6               @ 020BD64C 06504912
loc_020BD650:
    cmp      r5, #0                   @ 020BD650 000055e3
    bne      loc_020BD684             @ 020BD654 0a00001a
    ldr      r0, [r6]                 @ 020BD658 000096e5
    ldrsh    r0, [r0, #0x1a]          @ 020BD65C fa01d0e1
    bl       sub_02106474             @ 020BD660 832301eb
    ldr      r2, [sl, #0x8c]          @ 020BD664 8c209ae5
    mov      r1, #0                   @ 020BD668 0010a0e3
    ldr      r7, [r2, #0x10]          @ 020BD66C 107092e5
    mov      r2, r1                   @ 020BD670 0120a0e1
    str      r4, [sp]                 @ 020BD674 00408de5
    str      r0, [sp, #4]             @ 020BD678 04008de5
    mov      r0, r7                   @ 020BD67C 0700a0e1
    b        loc_020BD6B4             @ 020BD680 0b0000ea
loc_020BD684:
    mov      r7, #0x22                @ 020BD684 2270a0e3
    mov      r0, r7                   @ 020BD688 0700a0e1
    bl       sub_020CA214             @ 020BD68C e03200eb
    bl       sub_02106474             @ 020BD690 772301eb
    mov      r1, #0                   @ 020BD694 0010a0e3
    ldr      r2, [sl, #0x8c]          @ 020BD698 8c209ae5
    sub      r3, r7, #0x23            @ 020BD69C 233047e2
    ldr      r7, [r2, #0x10]          @ 020BD6A0 107092e5
    mov      r2, r1                   @ 020BD6A4 0120a0e1
    str      r3, [sp]                 @ 020BD6A8 00308de5
    str      r0, [sp, #4]             @ 020BD6AC 04008de5
    mov      r0, r7                   @ 020BD6B0 0700a0e1
loc_020BD6B4:
    mov      r3, r1                   @ 020BD6B4 0130a0e1
    bl       sub_0208927C             @ 020BD6B8 ef2effeb
    mov      r0, r7                   @ 020BD6BC 0700a0e1
    bl       sub_020892A4             @ 020BD6C0 f72effeb
    mov      sb, #0                   @ 020BD6C4 0090a0e3
    mov      fp, #1                   @ 020BD6C8 01b0a0e3
    mov      r8, sb                   @ 020BD6CC 0980a0e1

@ ======================================================================
@ sub_020BD6D0  [arm]  addr=0x020BD6D0 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA214, sub_020C8144, sub_0208927C, sub_020892A4, sub_020BD6D0, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD6D0:
    .arm
    lsl      r0, sb, #1               @ 020BD6D0 8900a0e1
    bl       sub_020CA214             @ 020BD6D4 ce3200eb
    mov      r2, r0                   @ 020BD6D8 0020a0e1
    mov      r0, sl                   @ 020BD6DC 0a00a0e1
    mov      r1, fp                   @ 020BD6E0 0b10a0e1
    bl       sub_020C8144             @ 020BD6E4 962a00eb
    ldr      r2, [sl, #0x8c]          @ 020BD6E8 8c209ae5
    mov      r1, r8                   @ 020BD6EC 0810a0e1
    ldr      r7, [r2]                 @ 020BD6F0 007092e5
    lsl      r2, sb, #4               @ 020BD6F4 0922a0e1
    str      r4, [sp]                 @ 020BD6F8 00408de5
    str      r0, [sp, #4]             @ 020BD6FC 04008de5
    mov      r0, r7                   @ 020BD700 0700a0e1
    mov      r3, r8                   @ 020BD704 0830a0e1
    bl       sub_0208927C             @ 020BD708 db2effeb
    mov      r0, r7                   @ 020BD70C 0700a0e1
    bl       sub_020892A4             @ 020BD710 e32effeb
    add      r0, sb, #1               @ 020BD714 010089e2
    lsl      r0, r0, #0x10            @ 020BD718 0008a0e1
    asr      sb, r0, #0x10            @ 020BD71C 4098a0e1
    cmp      sb, #3                   @ 020BD720 030059e3
    blt      sub_020BD6D0             @ 020BD724 e9ffffba
    cmp      r5, #0                   @ 020BD728 000055e3
    mvn      r4, #0                   @ 020BD72C 0040e0e3
    mov      r2, #0                   @ 020BD730 0020a0e3
    bne      loc_020BD770             @ 020BD734 0d00001a
    ldr      r0, [r6]                 @ 020BD738 000096e5
    mov      r3, #0x10                @ 020BD73C 1030a0e3
    ldrsh    r1, [r0, #8]             @ 020BD740 f810d0e1
    cmp      r1, #0                   @ 020BD744 000051e3
    rsblt    r0, r1, #0               @ 020BD748 000061b2
    lsllt    r0, r0, #0x10            @ 020BD74C 0008a0b1
    asrlt    r1, r0, #0x10            @ 020BD750 4018a0b1
    mov      r0, #8                   @ 020BD754 0800a0e3
    stm      sp, {r0, r2}             @ 020BD758 05008de8
    ldr      r0, [sl, #0x8c]          @ 020BD75C 8c009ae5
    mov      r2, #0x18                @ 020BD760 1820a0e3
    ldr      r0, [r0, #0x14]          @ 020BD764 140090e5
    bl       sub_020B8598             @ 020BD768 8aebffeb
    b        loc_020BD7A4             @ 020BD76C 0c0000ea
loc_020BD770:
    mov      r7, #0x10                @ 020BD770 1070a0e3

@ ======================================================================
@ sub_020BD774  [arm]  addr=0x020BD774 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BD774, sub_020C81B0, sub_02106474, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD774:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BD774 8c009ae5
    lsl      r2, r8, #0x13            @ 020BD778 8829a0e1
    ldr      r0, [r0, #0x14]          @ 020BD77C 140090e5
    mov      r1, r7                   @ 020BD780 0710a0e1
    mov      r3, r7                   @ 020BD784 0730a0e1
    asr      r2, r2, #0x10            @ 020BD788 4228a0e1
    bl       sub_020B8868             @ 020BD78C 35ecffeb
    add      r0, r8, #1               @ 020BD790 010088e2
    lsl      r0, r0, #0x10            @ 020BD794 0008a0e1
    asr      r8, r0, #0x10            @ 020BD798 4088a0e1
    cmp      r8, #4                   @ 020BD79C 040058e3
    blt      sub_020BD774             @ 020BD7A0 f3ffffba
loc_020BD7A4:
    ldr      r0, [r6]                 @ 020BD7A4 000096e5
    mov      r7, #0x10                @ 020BD7A8 1070a0e3
    ldrsb    r0, [r0, #5]             @ 020BD7AC d500d0e1
    bl       sub_020C81B0             @ 020BD7B0 7e2a00eb
    cmp      r0, r4                   @ 020BD7B4 040050e1
    beq      loc_020BD830             @ 020BD7B8 1c00000a
    cmp      r5, #0                   @ 020BD7BC 000055e3
    bne      loc_020BD7F8             @ 020BD7C0 0c00001a
    bl       sub_02106474             @ 020BD7C4 2a2301eb
    ldr      r2, [sl, #0x8c]          @ 020BD7C8 8c209ae5
    mov      r1, #0                   @ 020BD7CC 0010a0e3
    ldr      r7, [r2, #0x14]          @ 020BD7D0 147092e5
    mov      r3, r1                   @ 020BD7D4 0130a0e1
    str      r4, [sp]                 @ 020BD7D8 00408de5
    str      r0, [sp, #4]             @ 020BD7DC 04008de5
    mov      r0, r7                   @ 020BD7E0 0700a0e1
    mov      r2, #0x20                @ 020BD7E4 2020a0e3
    bl       sub_0208927C             @ 020BD7E8 a32effeb
    mov      r0, r7                   @ 020BD7EC 0700a0e1
    bl       sub_020892A4             @ 020BD7F0 ab2effeb
    b        loc_020BD830             @ 020BD7F4 0d0000ea
loc_020BD7F8:
    mov      r8, #0                   @ 020BD7F8 0080a0e3
    mov      r4, #0x20                @ 020BD7FC 2040a0e3

@ ======================================================================
@ sub_020BD800  [arm]  addr=0x020BD800 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BD800, sub_020C6E30, obj_destroy, thunk_020CA1F0, sub_020CA214, sub_020B806C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD800:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BD800 8c009ae5
    lsl      r2, r8, #0x13            @ 020BD804 8829a0e1
    ldr      r0, [r0, #0x14]          @ 020BD808 140090e5
    mov      r1, r7                   @ 020BD80C 0710a0e1
    mov      r3, r4                   @ 020BD810 0430a0e1
    asr      r2, r2, #0x10            @ 020BD814 4228a0e1
    bl       sub_020B8868             @ 020BD818 12ecffeb
    add      r0, r8, #1               @ 020BD81C 010088e2
    lsl      r0, r0, #0x10            @ 020BD820 0008a0e1
    asr      r8, r0, #0x10            @ 020BD824 4088a0e1
    cmp      r8, #4                   @ 020BD828 040058e3
    blt      sub_020BD800             @ 020BD82C f3ffffba
loc_020BD830:
    cmp      r5, #0                   @ 020BD830 000055e3
    mvn      r4, #0                   @ 020BD834 0040e0e3
    bne      loc_020BD884             @ 020BD838 1100001a
    ldr      r0, [r6]                 @ 020BD83C 000096e5
    add      r2, sp, #8               @ 020BD840 08208de2
    ldrsb    r1, [r0, #4]             @ 020BD844 d410d0e1
    mov      r0, #4                   @ 020BD848 0400a0e3
    bl       sub_020C6E30             @ 020BD84C 772500eb
    ldr      r0, [sl, #0x8c]          @ 020BD850 8c009ae5
    ldr      r0, [r0, #0x28]          @ 020BD854 280090e5
    bl       obj_destroy              @ 020BD858 511dffeb
    mov      r0, #0xa                 @ 020BD85C 0a00a0e3
    bl       thunk_020CA1F0           @ 020BD860 623200eb
    ldr      r1, [sl, #0x20]          @ 020BD864 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020BD868 2c209ae5
    lsl      r1, r1, #0x10            @ 020BD86C 0118a0e1
    lsl      r2, r2, #0x10            @ 020BD870 0228a0e1
    asr      r1, r1, #0x10            @ 020BD874 4118a0e1
    asr      r2, r2, #0x10            @ 020BD878 4228a0e1
    ldrsh    r3, [sp, #0x1c]          @ 020BD87C fc31dde1
    b        loc_020BD8C0             @ 020BD880 0e0000ea
loc_020BD884:
    mov      r0, #0x24                @ 020BD884 2400a0e3
    bl       sub_020CA214             @ 020BD888 613200eb
    ldr      r1, [sl, #0x8c]          @ 020BD88C 8c109ae5
    mov      r7, r0                   @ 020BD890 0070a0e1
    ldr      r0, [r1, #0x28]          @ 020BD894 280091e5
    bl       obj_destroy              @ 020BD898 411dffeb
    mov      r0, #0xa                 @ 020BD89C 0a00a0e3
    bl       thunk_020CA1F0           @ 020BD8A0 523200eb
    ldr      r1, [sl, #0x20]          @ 020BD8A4 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020BD8A8 2c209ae5
    lsl      r1, r1, #0x10            @ 020BD8AC 0118a0e1
    lsl      r2, r2, #0x10            @ 020BD8B0 0228a0e1
    mov      r3, r7                   @ 020BD8B4 0730a0e1
    asr      r1, r1, #0x10            @ 020BD8B8 4118a0e1
    asr      r2, r2, #0x10            @ 020BD8BC 4228a0e1
loc_020BD8C0:
    bl       sub_020B806C             @ 020BD8C0 e9e9ffeb
    ldr      r1, [sl, #0x8c]          @ 020BD8C4 8c109ae5
    mov      sb, #0                   @ 020BD8C8 0090a0e3
    str      r0, [r1, #0x28]          @ 020BD8CC 280081e5
    mov      fp, #1                   @ 020BD8D0 01b0a0e3
    mov      r8, sb                   @ 020BD8D4 0980a0e1

@ ======================================================================
@ sub_020BD8D8  [arm]  addr=0x020BD8D8 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA214, sub_020C8144, sub_0208927C, sub_020892A4, sub_020BD8D8, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD8D8:
    .arm
    add      r0, sb, #3               @ 020BD8D8 030089e2
    lsl      r0, r0, #1               @ 020BD8DC 8000a0e1
    bl       sub_020CA214             @ 020BD8E0 4b3200eb
    mov      r2, r0                   @ 020BD8E4 0020a0e1
    mov      r0, sl                   @ 020BD8E8 0a00a0e1
    mov      r1, fp                   @ 020BD8EC 0b10a0e1
    bl       sub_020C8144             @ 020BD8F0 132a00eb
    ldr      r2, [sl, #0x8c]          @ 020BD8F4 8c209ae5
    mov      r1, r8                   @ 020BD8F8 0810a0e1
    ldr      r7, [r2, #4]             @ 020BD8FC 047092e5
    lsl      r2, sb, #4               @ 020BD900 0922a0e1
    str      r4, [sp]                 @ 020BD904 00408de5
    str      r0, [sp, #4]             @ 020BD908 04008de5
    mov      r0, r7                   @ 020BD90C 0700a0e1
    mov      r3, r8                   @ 020BD910 0830a0e1
    bl       sub_0208927C             @ 020BD914 582effeb
    mov      r0, r7                   @ 020BD918 0700a0e1
    bl       sub_020892A4             @ 020BD91C 602effeb
    add      r0, sb, #1               @ 020BD920 010089e2
    lsl      r0, r0, #0x10            @ 020BD924 0008a0e1
    asr      sb, r0, #0x10            @ 020BD928 4098a0e1
    cmp      sb, #3                   @ 020BD92C 030059e3
    blt      sub_020BD8D8             @ 020BD930 e8ffffba
    cmp      r5, #0                   @ 020BD934 000055e3
    mov      r4, #0                   @ 020BD938 0040a0e3
    bne      loc_020BD968             @ 020BD93C 0900001a
    mov      r0, #8                   @ 020BD940 0800a0e3
    stm      sp, {r0, r8}             @ 020BD944 01018de8
    ldr      r0, [r6]                 @ 020BD948 000096e5
    ldr      r2, [sl, #0x8c]          @ 020BD94C 8c209ae5
    ldrsh    r1, [r0, #2]             @ 020BD950 f210d0e1
    ldr      r0, [r2, #0x18]          @ 020BD954 180092e5
    mov      r2, #0x18                @ 020BD958 1820a0e3
    mov      r3, #0x10                @ 020BD95C 1030a0e3
    bl       sub_020B8598             @ 020BD960 0cebffeb
    b        loc_020BD99C             @ 020BD964 0c0000ea
loc_020BD968:
    mov      r7, #0x10                @ 020BD968 1070a0e3

@ ======================================================================
@ sub_020BD96C  [arm]  addr=0x020BD96C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BD96C, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD96C:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BD96C 8c009ae5
    lsl      r2, r8, #0x13            @ 020BD970 8829a0e1
    ldr      r0, [r0, #0x18]          @ 020BD974 180090e5
    mov      r1, r7                   @ 020BD978 0710a0e1
    mov      r3, r7                   @ 020BD97C 0730a0e1
    asr      r2, r2, #0x10            @ 020BD980 4228a0e1
    bl       sub_020B8868             @ 020BD984 b7ebffeb
    add      r0, r8, #1               @ 020BD988 010088e2
    lsl      r0, r0, #0x10            @ 020BD98C 0008a0e1
    asr      r8, r0, #0x10            @ 020BD990 4088a0e1
    cmp      r8, #4                   @ 020BD994 040058e3
    blt      sub_020BD96C             @ 020BD998 f3ffffba
loc_020BD99C:
    cmp      r5, #0                   @ 020BD99C 000055e3
    mov      r7, #0x10                @ 020BD9A0 1070a0e3
    bne      loc_020BD9D0             @ 020BD9A4 0900001a
    mov      r0, #8                   @ 020BD9A8 0800a0e3
    stm      sp, {r0, r4}             @ 020BD9AC 11008de8
    ldr      r0, [r6]                 @ 020BD9B0 000096e5
    ldr      r2, [sl, #0x8c]          @ 020BD9B4 8c209ae5
    ldrsb    r1, [r0]                 @ 020BD9B8 d010d0e1
    ldr      r0, [r2, #0x18]          @ 020BD9BC 180092e5
    mov      r2, #0x18                @ 020BD9C0 1820a0e3
    mov      r3, #0x20                @ 020BD9C4 2030a0e3
    bl       sub_020B8598             @ 020BD9C8 f2eaffeb
    b        loc_020BDA10             @ 020BD9CC 0f0000ea
loc_020BD9D0:
    mov      r8, #0                   @ 020BD9D0 0080a0e3
    mov      r4, #0x20                @ 020BD9D4 2040a0e3

@ ======================================================================
@ sub_020BD9D8  [arm]  addr=0x020BD9D8 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BD9D8, format_0210659C, sub_0208927C, sub_020CA214, sub_02106474, sub_020892A4, sub_020C7C00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BD9D8:
    .arm
    lsl      r0, r8, #3               @ 020BD9D8 8801a0e1
    ldr      r1, [sl, #0x8c]          @ 020BD9DC 8c109ae5
    add      r0, r0, #0x10            @ 020BD9E0 100080e2
    lsl      r2, r0, #0x10            @ 020BD9E4 0028a0e1
    ldr      r0, [r1, #0x18]          @ 020BD9E8 180091e5
    mov      r1, r7                   @ 020BD9EC 0710a0e1
    mov      r3, r4                   @ 020BD9F0 0430a0e1
    asr      r2, r2, #0x10            @ 020BD9F4 4228a0e1
    bl       sub_020B8868             @ 020BD9F8 9aebffeb
    add      r0, r8, #1               @ 020BD9FC 010088e2
    lsl      r0, r0, #0x10            @ 020BDA00 0008a0e1
    asr      r8, r0, #0x10            @ 020BDA04 4088a0e1
    cmp      r8, #2                   @ 020BDA08 020058e3
    blt      sub_020BD9D8             @ 020BDA0C f1ffffba
loc_020BDA10:
    cmp      r5, #0                   @ 020BDA10 000055e3
    mvn      r4, #0                   @ 020BDA14 0040e0e3
    bne      loc_020BDA5C             @ 020BDA18 0f00001a
    ldr      r0, [r6]                 @ 020BDA1C 000096e5
    ldr      r2, [sl, #0x8c]          @ 020BDA20 8c209ae5
    ldrsh    r1, [r0, #0x1c]          @ 020BDA24 fc11d0e1
    ldr      r0, [r2, #0x18c]         @ 020BDA28 8c0192e5
    bl       format_0210659C          @ 020BDA2C da2201eb
    ldr      r2, [sl, #0x8c]          @ 020BDA30 8c209ae5
    mov      r1, #0                   @ 020BDA34 0010a0e3
    ldr      r7, [r2, #8]             @ 020BDA38 087092e5
    mov      r2, r1                   @ 020BDA3C 0120a0e1
    str      r4, [sp]                 @ 020BDA40 00408de5
    str      r0, [sp, #4]             @ 020BDA44 04008de5
    mov      r0, r7                   @ 020BDA48 0700a0e1
    mov      r3, r1                   @ 020BDA4C 0130a0e1
    bl       sub_0208927C             @ 020BDA50 092effeb
    mov      r0, r7                   @ 020BDA54 0700a0e1
    b        loc_020BDA98             @ 020BDA58 0e0000ea
loc_020BDA5C:
    mov      r4, #0x22                @ 020BDA5C 2240a0e3
    mov      r0, r4                   @ 020BDA60 0400a0e1
    bl       sub_020CA214             @ 020BDA64 ea3100eb
    bl       sub_02106474             @ 020BDA68 812201eb
    mov      r1, #0                   @ 020BDA6C 0010a0e3
    ldr      r2, [sl, #0x8c]          @ 020BDA70 8c209ae5
    sub      r3, r4, #0x23            @ 020BDA74 233044e2
    ldr      r4, [r2, #8]             @ 020BDA78 084092e5
    mov      r2, r1                   @ 020BDA7C 0120a0e1
    str      r3, [sp]                 @ 020BDA80 00308de5
    str      r0, [sp, #4]             @ 020BDA84 04008de5
    mov      r0, r4                   @ 020BDA88 0400a0e1
    mov      r3, r1                   @ 020BDA8C 0130a0e1
    bl       sub_0208927C             @ 020BDA90 f92dffeb
    mov      r0, r4                   @ 020BDA94 0400a0e1
loc_020BDA98:
    bl       sub_020892A4             @ 020BDA98 012effeb
    cmp      r5, #0                   @ 020BDA9C 000055e3
    mov      r0, sl                   @ 020BDAA0 0a00a0e1
    mov      r2, #2                   @ 020BDAA4 0220a0e3
    bne      loc_020BDABC             @ 020BDAA8 0300001a
    mov      r1, r6                   @ 020BDAAC 0610a0e1
    bl       sub_020C7C00             @ 020BDAB0 522800eb
    add      sp, sp, #0x24            @ 020BDAB4 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BDAB8 f08fbde8
loc_020BDABC:
    mov      r1, #0                   @ 020BDABC 0010a0e3
    bl       sub_020C7C00             @ 020BDAC0 4e2800eb
    add      sp, sp, #0x24            @ 020BDAC4 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BDAC8 f08fbde8

@ ======================================================================
@ sub_020BDACC  [arm]  addr=0x020BDACC size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA1DC, sub_020C7E50
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BDACC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BDACC f84f2de9
    sub      sp, sp, #8               @ 020BDAD0 08d04de2
    mov      r6, r0                   @ 020BDAD4 0060a0e1
    ldr      r0, [r6, #0x8c]          @ 020BDAD8 8c0096e5
    mov      r7, #0                   @ 020BDADC 0070a0e3
    str      r7, [r0, #0x1d4]         @ 020BDAE0 d47180e5
    ldr      r0, [r6, #0x8c]          @ 020BDAE4 8c0096e5
    mov      r1, r7                   @ 020BDAE8 0710a0e1
    add      r0, r0, #0x100           @ 020BDAEC 010c80e2
    strh     r7, [r0, #0xe8]          @ 020BDAF0 b87ec0e1
    ldr      r0, [r6, #0x8c]          @ 020BDAF4 8c0096e5
    add      r0, r0, #0x100           @ 020BDAF8 010c80e2
    strh     r7, [r0, #0xea]          @ 020BDAFC ba7ec0e1
    ldr      r0, [r6, #0x8c]          @ 020BDB00 8c0096e5
    add      r0, r0, #0x100           @ 020BDB04 010c80e2
    strh     r7, [r0, #0xec]          @ 020BDB08 bc7ec0e1
    ldr      r0, [r6, #0x8c]          @ 020BDB0C 8c0096e5
    add      r0, r0, #0x100           @ 020BDB10 010c80e2
    strh     r7, [r0, #0xee]          @ 020BDB14 be7ec0e1
    ldr      r0, [r6, #0x40]          @ 020BDB18 400096e5
    ldrh     r0, [r0]                 @ 020BDB1C b000d0e1
    tst      r0, #0x100               @ 020BDB20 010c10e3
    bne      loc_020BDB30             @ 020BDB24 0100001a
    tst      r0, #4                   @ 020BDB28 040010e3
    beq      loc_020BDB5C             @ 020BDB2C 0a00000a
loc_020BDB30:
    ldr      r2, [r6, #0x8c]          @ 020BDB30 8c2096e5
    mov      sl, #1                   @ 020BDB34 01a0a0e3
    ldr      r0, [r2, #0x1d4]         @ 020BDB38 d40192e5
    orr      r0, r0, #0x100           @ 020BDB3C 010c80e3
    str      r0, [r2, #0x1d4]         @ 020BDB40 d40182e5
    ldr      r0, [r6, #0x8c]          @ 020BDB44 8c0096e5
    str      r1, [r0, #0x1cc]         @ 020BDB48 cc1180e5
    ldr      r1, [r6, #0x48]          @ 020BDB4C 481096e5
    ldr      r0, [r6, #0x8c]          @ 020BDB50 8c0096e5
    ldrsh    r1, [r1]                 @ 020BDB54 f010d1e1
    b        loc_020BDBB4             @ 020BDB58 150000ea
loc_020BDB5C:
    tst      r0, #0x10                @ 020BDB5C 100010e3
    bne      loc_020BDB6C             @ 020BDB60 0100001a
    tst      r0, #0x20                @ 020BDB64 200010e3
    beq      loc_020BDB90             @ 020BDB68 0800000a
loc_020BDB6C:
    ldr      r2, [r6, #0x8c]          @ 020BDB6C 8c2096e5
    mov      sl, #0                   @ 020BDB70 00a0a0e3
    ldr      r0, [r2, #0x1d4]         @ 020BDB74 d40192e5
    sub      r1, sl, #1               @ 020BDB78 01104ae2
    orr      r0, r0, #0x200           @ 020BDB7C 020c80e3
    str      r0, [r2, #0x1d4]         @ 020BDB80 d40182e5
    ldr      r2, [r6, #0x5c]          @ 020BDB84 5c2096e5
    ldr      r0, [r6, #0x8c]          @ 020BDB88 8c0096e5
    b        loc_020BDBAC             @ 020BDB8C 060000ea
loc_020BDB90:
    ldr      r1, [r6, #0x44]          @ 020BDB90 441096e5
    ldr      r0, [r6, #0x8c]          @ 020BDB94 8c0096e5
    ldrsh    r2, [r1]                 @ 020BDB98 f020d1e1
    sub      r1, r7, #1               @ 020BDB9C 011047e2
    mov      sl, r7                   @ 020BDBA0 07a0a0e1
    add      r2, r6, r2, lsl #2       @ 020BDBA4 022186e0
    ldr      r2, [r2, #0x74]          @ 020BDBA8 742092e5
loc_020BDBAC:
    str      r2, [r0, #0x1cc]         @ 020BDBAC cc2180e5
    ldr      r0, [r6, #0x8c]          @ 020BDBB0 8c0096e5
loc_020BDBB4:
    add      r0, r0, #0x200           @ 020BDBB4 020c80e2
    strh     r1, [r0, #0x1a]          @ 020BDBB8 ba11c0e1
    mov      r5, #0                   @ 020BDBBC 0050a0e3
    mov      r0, r5                   @ 020BDBC0 0500a0e1
    bl       sub_020CA1DC             @ 020BDBC4 843100eb
    mov      r1, r0                   @ 020BDBC8 0010a0e1
    mov      r0, r6                   @ 020BDBCC 0600a0e1
    mov      r2, #1                   @ 020BDBD0 0120a0e3
    bl       sub_020C7E50             @ 020BDBD4 9d2800eb
    mvn      r4, #0                   @ 020BDBD8 0040e0e3

@ ======================================================================
@ sub_020BDBDC  [arm]  addr=0x020BDBDC size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA238, sub_020B802C, sub_020BDBDC, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDBDC:
    .arm
    add      r0, r5, #1               @ 020BDBDC 010085e2
    mov      fp, #1                   @ 020BDBE0 01b0a0e3
    bl       sub_020CA238             @ 020BDBE4 933100eb
    str      r4, [sp]                 @ 020BDBE8 00408de5
    str      r4, [sp, #4]             @ 020BDBEC 04408de5
    ldr      r1, [r6, #0x20]          @ 020BDBF0 201096e5
    ldr      r2, [r6, #0x24]          @ 020BDBF4 242096e5
    ldr      r3, [r6, #0x28]          @ 020BDBF8 283096e5
    lsl      r1, r1, #0x10            @ 020BDBFC 0118a0e1
    lsl      r2, r2, #0x10            @ 020BDC00 0228a0e1
    lsl      r3, r3, #0x10            @ 020BDC04 0338a0e1
    asr      r1, r1, #0x10            @ 020BDC08 4118a0e1
    asr      r2, r2, #0x10            @ 020BDC0C 4228a0e1
    asr      r3, r3, #0x10            @ 020BDC10 4338a0e1
    bl       sub_020B802C             @ 020BDC14 04e9ffeb
    add      r0, r5, #1               @ 020BDC18 010085e2
    lsl      r0, r0, #0x10            @ 020BDC1C 0008a0e1
    asr      r5, r0, #0x10            @ 020BDC20 4058a0e1
    cmp      r5, #2                   @ 020BDC24 020055e3
    blt      sub_020BDBDC             @ 020BDC28 ebffffba
    mov      r4, #0                   @ 020BDC2C 0040a0e3
    mov      r0, r4                   @ 020BDC30 0400a0e1
    bl       resource_ref_acquire     @ 020BDC34 3c2cffeb

@ ======================================================================
@ sub_020BDC38  [arm]  addr=0x020BDC38 size=0x144  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA228, sub_020B8320, sub_020892D0, sub_020BDC38, sub_020C6B4C, thunk_020CA1F0, sub_020C6D20, format_020C80DC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDC38:
    .arm
    mov      r0, r4                   @ 020BDC38 0400a0e1
    bl       thunk_020CA228           @ 020BDC3C 793100eb
    ldr      r2, [r6, #0x28]          @ 020BDC40 282096e5
    mov      r1, r0                   @ 020BDC44 0010a0e1
    lsl      r0, r2, #0x10            @ 020BDC48 0208a0e1
    asr      r0, r0, #0x10            @ 020BDC4C 4008a0e1
    str      r0, [sp]                 @ 020BDC50 00008de5
    ldr      r3, [r6, #0x24]          @ 020BDC54 243096e5
    ldr      r0, [r6, #0x8c]          @ 020BDC58 8c0096e5
    ldr      r2, [r6, #0x20]          @ 020BDC5C 202096e5
    sub      r3, r3, #1               @ 020BDC60 013043e2
    lsl      r2, r2, #0x10            @ 020BDC64 0228a0e1
    lsl      r3, r3, #0x10            @ 020BDC68 0338a0e1
    ldr      r0, [r0, r4, lsl #2]     @ 020BDC6C 040190e7
    asr      r2, r2, #0x10            @ 020BDC70 4228a0e1
    asr      r3, r3, #0x10            @ 020BDC74 4338a0e1
    bl       sub_020B8320             @ 020BDC78 a8e9ffeb
    ldr      r0, [r6, #0x8c]          @ 020BDC7C 8c0096e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BDC80 040190e7
    bl       sub_020892D0             @ 020BDC84 912dffeb
    add      r0, r4, #1               @ 020BDC88 010084e2
    lsl      r0, r0, #0x10            @ 020BDC8C 0008a0e1
    asr      r4, r0, #0x10            @ 020BDC90 4048a0e1
    cmp      r4, #4                   @ 020BDC94 040054e3
    blt      sub_020BDC38             @ 020BDC98 e6ffffba
    ldr      r0, [r6, #0x34]          @ 020BDC9C 340096e5
    ldr      r1, [r6, #0x4c]          @ 020BDCA0 4c1096e5
    cmp      r0, #0xb                 @ 020BDCA4 0b0050e3
    ldr      r0, [r6, #0x8c]          @ 020BDCA8 8c0096e5
    mov      r4, #0                   @ 020BDCAC 0040a0e3
    ldrsh    r1, [r1]                 @ 020BDCB0 f010d1e1
    add      r0, r0, #0x100           @ 020BDCB4 010c80e2
    bne      loc_020BDCE0             @ 020BDCB8 0800001a
    strh     r1, [r0, #0xee]          @ 020BDCBC be1ec0e1
    ldr      r0, [r6, #0x8c]          @ 020BDCC0 8c0096e5
    mov      r7, #1                   @ 020BDCC4 0170a0e3
    add      r0, r0, #0x100           @ 020BDCC8 010c80e2
    ldrsh    r1, [r0, #0xee]          @ 020BDCCC fe1ed0e1
    mov      r4, #8                   @ 020BDCD0 0840a0e3
    cmp      r1, #0                   @ 020BDCD4 000051e3
    strheq   r7, [r0, #0xea]          @ 020BDCD8 ba7ec001
    b        loc_020BDCE4             @ 020BDCDC 000000ea
loc_020BDCE0:
    strh     r1, [r0, #0xea]          @ 020BDCE0 ba1ec0e1
loc_020BDCE4:
    ldr      r0, [r6, #0x8c]          @ 020BDCE4 8c0096e5
    mov      r5, #0                   @ 020BDCE8 0050a0e3
    ldr      r0, [r0, #0x1d4]         @ 020BDCEC d40190e5
    mov      r1, r5                   @ 020BDCF0 0510a0e1
    tst      r0, #0x300               @ 020BDCF4 030c10e3
    mov      r0, r6                   @ 020BDCF8 0600a0e1
    movne    r7, #2                   @ 020BDCFC 0270a013
    movne    r4, #8                   @ 020BDD00 0840a013
    bl       sub_020C6B4C             @ 020BDD04 902300eb
    mov      r0, r5                   @ 020BDD08 0500a0e1
    bl       thunk_020CA1F0           @ 020BDD0C 373100eb
    mov      r1, r0                   @ 020BDD10 0010a0e1
    mov      r0, r6                   @ 020BDD14 0600a0e1
    mov      r2, #0xa                 @ 020BDD18 0a20a0e3
    bl       sub_020C6D20             @ 020BDD1C ff2300eb
    mov      r0, r6                   @ 020BDD20 0600a0e1
    mov      r1, fp                   @ 020BDD24 0b10a0e1
    bl       format_020C80DC          @ 020BDD28 eb2800eb
    add      r0, r7, #0xe             @ 020BDD2C 0e0087e2
    lsl      r0, r0, #1               @ 020BDD30 8000a0e1
    bl       sub_020CA214             @ 020BDD34 363100eb
    mov      r2, r0                   @ 020BDD38 0020a0e1
    mov      r0, r6                   @ 020BDD3C 0600a0e1
    mov      r1, fp                   @ 020BDD40 0b10a0e1
    bl       sub_020C8144             @ 020BDD44 fe2800eb
    ldr      r1, [r6, #0x8c]          @ 020BDD48 8c1096e5
    mov      r2, r4                   @ 020BDD4C 0420a0e1
    ldr      r4, [r1, #8]             @ 020BDD50 084091e5
    sub      sb, fp, #2               @ 020BDD54 02904be2
    str      sb, [sp]                 @ 020BDD58 00908de5
    str      r0, [sp, #4]             @ 020BDD5C 04008de5
    mov      r1, r5                   @ 020BDD60 0510a0e1
    mov      r0, r4                   @ 020BDD64 0400a0e1
    mov      r3, r5                   @ 020BDD68 0530a0e1
    bl       sub_0208927C             @ 020BDD6C 422dffeb
    mov      r0, r4                   @ 020BDD70 0400a0e1
    bl       sub_020892A4             @ 020BDD74 4a2dffeb
    mov      r4, r5                   @ 020BDD78 0540a0e1

@ ======================================================================
@ sub_020BDD7C  [arm]  addr=0x020BDD7C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA200, sub_020CA214, sub_020C8144, sub_0208927C, sub_020892A4, sub_020BDD7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDD7C:
    .arm
    lsl      r7, r5, #1               @ 020BDD7C 8570a0e1
    mov      r0, r7                   @ 020BDD80 0700a0e1
    bl       sub_020CA200             @ 020BDD84 1d3100eb
    mov      r8, r0                   @ 020BDD88 0080a0e1
    add      r0, r7, #1               @ 020BDD8C 010087e2
    bl       sub_020CA200             @ 020BDD90 1a3100eb
    mov      r7, r0                   @ 020BDD94 0070a0e1
    add      r0, r5, #7               @ 020BDD98 070085e2
    lsl      r0, r0, #1               @ 020BDD9C 8000a0e1
    bl       sub_020CA214             @ 020BDDA0 1b3100eb
    mov      r2, r0                   @ 020BDDA4 0020a0e1
    mov      r0, r6                   @ 020BDDA8 0600a0e1
    mov      r1, fp                   @ 020BDDAC 0b10a0e1
    bl       sub_020C8144             @ 020BDDB0 e32800eb
    mov      r1, r8                   @ 020BDDB4 0810a0e1
    mov      r2, r7                   @ 020BDDB8 0720a0e1
    ldr      r7, [r6, #0x8c]          @ 020BDDBC 8c7096e5
    mov      r3, r4                   @ 020BDDC0 0430a0e1
    ldr      r7, [r7, #0xc]           @ 020BDDC4 0c7097e5
    str      sb, [sp]                 @ 020BDDC8 00908de5
    str      r0, [sp, #4]             @ 020BDDCC 04008de5
    mov      r0, r7                   @ 020BDDD0 0700a0e1
    bl       sub_0208927C             @ 020BDDD4 282dffeb
    mov      r0, r7                   @ 020BDDD8 0700a0e1
    bl       sub_020892A4             @ 020BDDDC 302dffeb
    add      r0, r5, #1               @ 020BDDE0 010085e2
    lsl      r0, r0, #0x10            @ 020BDDE4 0008a0e1
    asr      r5, r0, #0x10            @ 020BDDE8 4058a0e1
    cmp      r5, #4                   @ 020BDDEC 040055e3
    blt      sub_020BDD7C             @ 020BDDF0 e1ffffba

@ ======================================================================
@ sub_020BDDF4  [arm]  addr=0x020BDDF4 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BDEF0, sub_020BDDF4, sub_020C7D3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDDF4:
    .arm
    ldr      r2, [r6, #0x8c]          @ 020BDDF4 8c2096e5
    mov      r0, r6                   @ 020BDDF8 0600a0e1
    str      r4, [sp]                 @ 020BDDFC 00408de5
    add      r1, r2, #0x200           @ 020BDE00 021c82e2
    ldrsh    r3, [r1, #0x1a]          @ 020BDE04 fa31d1e1
    ldr      r2, [r2, #0x1cc]         @ 020BDE08 cc2192e5
    mov      r1, sl                   @ 020BDE0C 0a10a0e1
    bl       sub_020BDEF0             @ 020BDE10 360000eb
    add      r0, r4, #1               @ 020BDE14 010084e2
    lsl      r0, r0, #0x10            @ 020BDE18 0008a0e1
    asr      r4, r0, #0x10            @ 020BDE1C 4048a0e1
    cmp      r4, #4                   @ 020BDE20 040054e3
    blt      sub_020BDDF4             @ 020BDE24 f2ffffba
    ldr      r2, [r6, #0x8c]          @ 020BDE28 8c2096e5
    mov      r1, sl                   @ 020BDE2C 0a10a0e1
    add      r0, r2, #0x200           @ 020BDE30 020c82e2
    ldrsh    r3, [r0, #0x1a]          @ 020BDE34 fa31d0e1
    ldr      r2, [r2, #0x1cc]         @ 020BDE38 cc2192e5
    mov      r0, #0                   @ 020BDE3C 0000a0e3
    bl       sub_020C7D3C             @ 020BDE40 bd2700eb
    ldr      r1, [r6, #0x8c]          @ 020BDE44 8c1096e5
    add      r1, r1, #0x200           @ 020BDE48 021c81e2
    strh     r0, [r1, #0x18]          @ 020BDE4C b801c1e1
    ldr      r1, [r6, #0x8c]          @ 020BDE50 8c1096e5
    ldr      r0, [r1, #0x1d4]         @ 020BDE54 d40191e5
    orr      r0, r0, #2               @ 020BDE58 020080e3
    str      r0, [r1, #0x1d4]         @ 020BDE5C d40181e5
    add      sp, sp, #8               @ 020BDE60 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BDE64 f88fbde8

@ ======================================================================
@ sub_020BDE68  [arm]  addr=0x020BDE68 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020BE2C4, sub_020BE5B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BDE68:
    .arm
    push     {r3, lr}                 @ 020BDE68 08402de9
    bl       task_get_current         @ 020BDE6C b3ecfeeb
    ldr      r1, [r0, #0x34]          @ 020BDE70 341090e5
    cmp      r1, #9                   @ 020BDE74 090051e3
    bne      loc_020BDE84             @ 020BDE78 0100001a
    bl       sub_020BE2C4             @ 020BDE7C 100100eb
    pop      {r3, pc}                 @ 020BDE80 0880bde8
loc_020BDE84:
    bl       sub_020BE5B4             @ 020BDE84 ca0100eb
    pop      {r3, pc}                 @ 020BDE88 0880bde8

@ ======================================================================
@ sub_020BDE8C  [arm]  addr=0x020BDE8C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BDE8C:
    .arm
    push     {r3, r4, r5, lr}         @ 020BDE8C 38402de9
    bl       task_get_current         @ 020BDE90 aaecfeeb
    mov      r5, r0                   @ 020BDE94 0050a0e1
    mov      r4, #0                   @ 020BDE98 0040a0e3

@ ======================================================================
@ sub_020BDE9C  [arm]  addr=0x020BDE9C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BDE9C, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDE9C:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020BDE9C 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BDEA0 040190e7
    bl       sub_020B8308             @ 020BDEA4 17e9ffeb
    add      r0, r4, #1               @ 020BDEA8 010084e2
    lsl      r0, r0, #0x10            @ 020BDEAC 0008a0e1
    asr      r4, r0, #0x10            @ 020BDEB0 4048a0e1
    cmp      r4, #4                   @ 020BDEB4 040054e3
    blt      sub_020BDE9C             @ 020BDEB8 f7ffffba
    mov      r0, #0                   @ 020BDEBC 0000a0e3
    bl       resource_ref_release     @ 020BDEC0 b72bffeb
    mov      r4, #1                   @ 020BDEC4 0140a0e3
    mov      r0, r5                   @ 020BDEC8 0500a0e1
    mov      r1, r4                   @ 020BDECC 0410a0e1
    bl       sub_020C6B4C             @ 020BDED0 1d2300eb
    mov      r0, r5                   @ 020BDED4 0500a0e1
    mov      r1, r4                   @ 020BDED8 0410a0e1
    bl       sub_020C7EFC             @ 020BDEDC 062800eb
    mov      r0, r5                   @ 020BDEE0 0500a0e1
    mov      r1, r4                   @ 020BDEE4 0410a0e1
    bl       sub_020C812C             @ 020BDEE8 8f2800eb
    pop      {r3, r4, r5, pc}         @ 020BDEEC 3880bde8

@ ======================================================================
@ sub_020BDEF0  [arm]  addr=0x020BDEF0 size=0x2D8  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_flags_set, species_get_info, sub_020AC828, sub_020AD768, msg_get_string, sub_020CA214, sub_02106474, sub_0208927C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BDEF0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BDEF0 f04f2de9
    sub      sp, sp, #0x24            @ 020BDEF4 24d04de2
    mov      sl, r0                   @ 020BDEF8 00a0a0e1
    ldr      sb, [sp, #0x48]          @ 020BDEFC 48909de5
    ldr      r0, [sl, #0x8c]          @ 020BDF00 8c009ae5
    mov      r4, #2                   @ 020BDF04 0240a0e3
    add      r0, r0, sb, lsl #2       @ 020BDF08 090180e0
    mov      r7, r1                   @ 020BDF0C 0170a0e1
    ldr      r0, [r0, #0x28]          @ 020BDF10 280090e5
    mov      r1, r4                   @ 020BDF14 0410a0e1
    mov      r5, r2                   @ 020BDF18 0250a0e1
    mov      r6, r3                   @ 020BDF1C 0360a0e1
    bl       obj_flags_set            @ 020BDF20 571cffeb
    ldr      r1, [sl, #0x8c]          @ 020BDF24 8c109ae5
    add      r0, sb, #4               @ 020BDF28 040089e2
    add      r0, r1, r0, lsl #2       @ 020BDF2C 000181e0
    ldr      r0, [r0, #0x28]          @ 020BDF30 280090e5
    mov      r1, r4                   @ 020BDF34 0410a0e1
    bl       obj_flags_set            @ 020BDF38 511cffeb
    cmp      r7, #0                   @ 020BDF3C 000057e3
    ldrsheq  r6, [r5, #0xc]           @ 020BDF40 fc60d501
    cmp      r7, #0                   @ 020BDF44 000057e3
    bne      loc_020BDF64             @ 020BDF48 0500001a
    add      r0, r5, sb, lsl #1       @ 020BDF4C 890085e0
    ldrsh    r0, [r0, #0x46]          @ 020BDF50 f604d0e1
    cmn      r0, #1                   @ 020BDF54 010070e3
    addeq    sp, sp, #0x24            @ 020BDF58 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BDF5C f08fbd08
    b        loc_020BDF84             @ 020BDF60 070000ea
loc_020BDF64:
    mov      r0, r6                   @ 020BDF64 0600a0e1
    bl       species_get_info         @ 020BDF68 1abaffeb
    ldr      r0, [r0]                 @ 020BDF6C 000090e5
    add      r0, r0, sb, lsl #1       @ 020BDF70 890080e0
    ldrsh    r0, [r0, #0x1e]          @ 020BDF74 fe01d0e1
    cmn      r0, #1                   @ 020BDF78 010070e3
    addeq    sp, sp, #0x24            @ 020BDF7C 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BDF80 f08fbd08
loc_020BDF84:
    bl       sub_020AC828             @ 020BDF84 27baffeb
    mov      r7, r0                   @ 020BDF88 0070a0e1
    ldr      r0, [sl, #0x8c]          @ 020BDF8C 8c009ae5
    mov      r4, #5                   @ 020BDF90 0540a0e3
    add      r0, r0, #0x200           @ 020BDF94 020c80e2
    strh     r4, [r0, #0x1c]          @ 020BDF98 bc41c0e1
    ldr      r0, [sl, #0x40]          @ 020BDF9C 40009ae5
    mov      r5, #0                   @ 020BDFA0 0050a0e3
    ldrh     r0, [r0]                 @ 020BDFA4 b000d0e1
    tst      r0, #0x100               @ 020BDFA8 010c10e3
    beq      loc_020BE01C             @ 020BDFAC 1a00000a
    mov      r0, r6                   @ 020BDFB0 0600a0e1
    bl       sub_020AD768             @ 020BDFB4 ebbdffeb
    ldr      r1, [sl, #0x8c]          @ 020BDFB8 8c109ae5
    cmp      sb, #1                   @ 020BDFBC 010059e3
    add      r1, r1, #0x200           @ 020BDFC0 021c81e2
    strh     r0, [r1, #0x1c]          @ 020BDFC4 bc01c1e1
    bne      loc_020BDFE0             @ 020BDFC8 0400001a
    ldr      r0, [sl, #0x8c]          @ 020BDFCC 8c009ae5
    add      r0, r0, #0x200           @ 020BDFD0 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BDFD4 fc01d0e1
    cmp      r0, #1                   @ 020BDFD8 010050e3
    b        loc_020BDFF8             @ 020BDFDC 050000ea
loc_020BDFE0:
    cmp      sb, #2                   @ 020BDFE0 020059e3
    bne      loc_020BE000             @ 020BDFE4 0500001a
    ldr      r0, [sl, #0x8c]          @ 020BDFE8 8c009ae5
    add      r0, r0, #0x200           @ 020BDFEC 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BDFF0 fc01d0e1
    cmp      r0, #3                   @ 020BDFF4 030050e3
loc_020BDFF8:
    sublt    r5, r4, #6               @ 020BDFF8 065044b2
    b        loc_020BE01C             @ 020BDFFC 060000ea
loc_020BE000:
    cmp      sb, #3                   @ 020BE000 030059e3
    bne      loc_020BE01C             @ 020BE004 0400001a
    ldr      r0, [sl, #0x8c]          @ 020BE008 8c009ae5
    add      r0, r0, #0x200           @ 020BE00C 020c80e2
    ldrsh    r0, [r0, #0x1c]          @ 020BE010 fc01d0e1
    cmp      r0, #5                   @ 020BE014 050050e3
    subne    r5, r4, #6               @ 020BE018 06504412
loc_020BE01C:
    cmp      r5, #0                   @ 020BE01C 000055e3
    bne      loc_020BE050             @ 020BE020 0a00001a
    ldr      r1, [r7]                 @ 020BE024 001097e5
    mov      r0, #7                   @ 020BE028 0700a0e3
    ldrsh    r1, [r1, #0x1a]          @ 020BE02C fa11d1e1
    bl       msg_get_string           @ 020BE030 0d9effeb
    mov      r2, #0x18                @ 020BE034 1820a0e3
    mul      r8, sb, r2               @ 020BE038 990208e0
    ldr      r3, [sl, #0x8c]          @ 020BE03C 8c309ae5
    mov      r1, #0                   @ 020BE040 0010a0e3
    ldr      r4, [r3]                 @ 020BE044 004093e5
    sub      r2, r2, #0x19            @ 020BE048 192042e2
    b        loc_020BE074             @ 020BE04C 080000ea
loc_020BE050:
    mov      r0, #0x22                @ 020BE050 2200a0e3
    bl       sub_020CA214             @ 020BE054 6e3000eb
    bl       sub_02106474             @ 020BE058 052101eb
    mov      r1, #0x18                @ 020BE05C 1810a0e3
    mul      r8, sb, r1               @ 020BE060 990108e0
    ldr      r3, [sl, #0x8c]          @ 020BE064 8c309ae5
    sub      r2, r1, #0x19            @ 020BE068 192041e2
    ldr      r4, [r3]                 @ 020BE06C 004093e5
    mov      r1, #0                   @ 020BE070 0010a0e3
loc_020BE074:
    str      r2, [sp]                 @ 020BE074 00208de5
    str      r0, [sp, #4]             @ 020BE078 04008de5
    mov      r0, r4                   @ 020BE07C 0400a0e1
    mov      r2, r8                   @ 020BE080 0820a0e1
    mov      r3, r1                   @ 020BE084 0130a0e1
    bl       sub_0208927C             @ 020BE088 7b2cffeb
    mov      r0, r4                   @ 020BE08C 0400a0e1
    bl       sub_020892A4             @ 020BE090 832cffeb
    cmp      r5, #0                   @ 020BE094 000055e3
    bne      loc_020BE108             @ 020BE098 1a00001a
    ldr      r0, [r7]                 @ 020BE09C 000097e5
    add      r2, sp, #8               @ 020BE0A0 08208de2
    ldrsb    r1, [r0, #4]             @ 020BE0A4 d410d0e1
    mov      r0, #4                   @ 020BE0A8 0400a0e3
    bl       sub_020C6E30             @ 020BE0AC 5f2300eb
    ldr      r0, [sl, #0x8c]          @ 020BE0B0 8c009ae5
    add      r4, sb, #4               @ 020BE0B4 044089e2
    add      r0, r0, r4, lsl #2       @ 020BE0B8 040180e0
    ldr      r0, [r0, #0x28]          @ 020BE0BC 280090e5
    bl       obj_destroy              @ 020BE0C0 371bffeb
    mov      r0, r4                   @ 020BE0C4 0400a0e1
    bl       thunk_020CA1F0           @ 020BE0C8 483000eb
    ldr      r1, [sl, #0x20]          @ 020BE0CC 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020BE0D0 2c209ae5
    lsl      r1, r1, #0x10            @ 020BE0D4 0118a0e1
    lsl      r2, r2, #0x10            @ 020BE0D8 0228a0e1
    ldrsh    r3, [sp, #0x1c]          @ 020BE0DC fc31dde1
    asr      r1, r1, #0x10            @ 020BE0E0 4118a0e1
    asr      r2, r2, #0x10            @ 020BE0E4 4228a0e1
    bl       sub_020B806C             @ 020BE0E8 dfe7ffeb
    ldr      r2, [sl, #0x8c]          @ 020BE0EC 8c209ae5
    mov      r1, #2                   @ 020BE0F0 0210a0e3
    add      r2, r2, r4, lsl #2       @ 020BE0F4 042182e0
    str      r0, [r2, #0x28]          @ 020BE0F8 280082e5
    ldr      r0, [sl, #0x8c]          @ 020BE0FC 8c009ae5
    add      r0, r0, r4, lsl #2       @ 020BE100 040180e0
    b        loc_020BE168             @ 020BE104 170000ea
loc_020BE108:
    mov      r0, #0x24                @ 020BE108 2400a0e3
    bl       sub_020CA214             @ 020BE10C 403000eb
    ldr      r1, [sl, #0x8c]          @ 020BE110 8c109ae5
    add      r6, sb, #4               @ 020BE114 046089e2
    add      r1, r1, r6, lsl #2       @ 020BE118 061181e0
    mov      r4, r0                   @ 020BE11C 0040a0e1
    ldr      r0, [r1, #0x28]          @ 020BE120 280091e5
    bl       obj_destroy              @ 020BE124 1e1bffeb
    mov      r0, r6                   @ 020BE128 0600a0e1
    bl       thunk_020CA1F0           @ 020BE12C 2f3000eb
    mov      r3, r4                   @ 020BE130 0430a0e1
    ldr      r1, [sl, #0x20]          @ 020BE134 20109ae5
    ldr      r2, [sl, #0x2c]          @ 020BE138 2c209ae5
    lsl      r1, r1, #0x10            @ 020BE13C 0118a0e1
    asr      r1, r1, #0x10            @ 020BE140 4118a0e1
    lsl      r2, r2, #0x10            @ 020BE144 0228a0e1
    asr      r2, r2, #0x10            @ 020BE148 4228a0e1
    bl       sub_020B806C             @ 020BE14C c6e7ffeb
    ldr      r2, [sl, #0x8c]          @ 020BE150 8c209ae5
    mov      r1, #2                   @ 020BE154 0210a0e3
    add      r2, r2, r6, lsl #2       @ 020BE158 062182e0
    str      r0, [r2, #0x28]          @ 020BE15C 280082e5
    ldr      r0, [sl, #0x8c]          @ 020BE160 8c009ae5
    add      r0, r0, r6, lsl #2       @ 020BE164 060180e0
loc_020BE168:
    ldr      r0, [r0, #0x28]          @ 020BE168 280090e5
    bl       obj_flags_clear          @ 020BE16C ce1bffeb
    cmp      r5, #0                   @ 020BE170 000055e3
    mov      r2, #0                   @ 020BE174 0020a0e3
    bne      loc_020BE1B8             @ 020BE178 0e00001a
    ldr      r0, [r7]                 @ 020BE17C 000097e5
    ldrsh    r1, [r0, #8]             @ 020BE180 f810d0e1
    cmp      r1, #0                   @ 020BE184 000051e3
    rsblt    r0, r1, #0               @ 020BE188 000061b2
    lsllt    r0, r0, #0x10            @ 020BE18C 0008a0b1
    asrlt    r1, r0, #0x10            @ 020BE190 4018a0b1
    mov      r0, #8                   @ 020BE194 0800a0e3
    stm      sp, {r0, r2}             @ 020BE198 05008de8
    ldr      r0, [sl, #0x8c]          @ 020BE19C 8c009ae5
    lsl      r2, r8, #0x10            @ 020BE1A0 0828a0e1
    asr      r3, r2, #0x10            @ 020BE1A4 4238a0e1
    ldr      r0, [r0, #4]             @ 020BE1A8 040090e5
    mov      r2, #0x18                @ 020BE1AC 1820a0e3
    bl       sub_020B8598             @ 020BE1B0 f8e8ffeb
    b        loc_020BE1F8             @ 020BE1B4 0f0000ea
loc_020BE1B8:
    lsl      r0, r8, #0x10            @ 020BE1B8 0808a0e1
    mov      r6, r2                   @ 020BE1BC 0260a0e1
    asr      r4, r0, #0x10            @ 020BE1C0 4048a0e1
    mov      fp, #0x10                @ 020BE1C4 10b0a0e3

@ ======================================================================
@ sub_020BE1C8  [arm]  addr=0x020BE1C8 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BE1C8, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE1C8:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020BE1C8 8c009ae5
    lsl      r2, r6, #0x13            @ 020BE1CC 8629a0e1
    ldr      r0, [r0, #4]             @ 020BE1D0 040090e5
    mov      r1, fp                   @ 020BE1D4 0b10a0e1
    mov      r3, r4                   @ 020BE1D8 0430a0e1
    asr      r2, r2, #0x10            @ 020BE1DC 4228a0e1
    bl       sub_020B8868             @ 020BE1E0 a0e9ffeb
    add      r0, r6, #1               @ 020BE1E4 010086e2
    lsl      r0, r0, #0x10            @ 020BE1E8 0008a0e1
    asr      r6, r0, #0x10            @ 020BE1EC 4068a0e1
    cmp      r6, #4                   @ 020BE1F0 040056e3
    blt      sub_020BE1C8             @ 020BE1F4 f3ffffba
loc_020BE1F8:
    cmp      r5, #0                   @ 020BE1F8 000055e3
    mov      r0, #0                   @ 020BE1FC 0000a0e3
    bne      loc_020BE234             @ 020BE200 0b00001a
    mov      r1, #8                   @ 020BE204 0810a0e3
    str      r1, [sp]                 @ 020BE208 00108de5
    str      r0, [sp, #4]             @ 020BE20C 04008de5
    ldr      r0, [r7]                 @ 020BE210 000097e5
    ldr      r3, [sl, #0x8c]          @ 020BE214 8c309ae5
    ldrsh    r1, [r0, #2]             @ 020BE218 f210d0e1
    lsl      r2, r8, #0x10            @ 020BE21C 0828a0e1
    ldr      r0, [r3, #4]             @ 020BE220 040093e5
    asr      r3, r2, #0x10            @ 020BE224 4238a0e1
    mov      r2, #0x60                @ 020BE228 6020a0e3
    bl       sub_020B8598             @ 020BE22C d9e8ffeb
    b        loc_020BE27C             @ 020BE230 110000ea
loc_020BE234:
    mov      r4, r0                   @ 020BE234 0040a0e1
    lsl      r0, r8, #0x10            @ 020BE238 0808a0e1
    asr      r6, r0, #0x10            @ 020BE23C 4068a0e1
    mov      r8, #0x10                @ 020BE240 1080a0e3

@ ======================================================================
@ sub_020BE244  [arm]  addr=0x020BE244 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8868, sub_020BE244, obj_flags_clear, sub_020C7C00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE244:
    .arm
    lsl      r0, r4, #3               @ 020BE244 8401a0e1
    ldr      r1, [sl, #0x8c]          @ 020BE248 8c109ae5
    add      r0, r0, #0x48            @ 020BE24C 480080e2
    lsl      r2, r0, #0x10            @ 020BE250 0028a0e1
    ldr      r0, [r1, #4]             @ 020BE254 040091e5
    mov      r1, r8                   @ 020BE258 0810a0e1
    mov      r3, r6                   @ 020BE25C 0630a0e1
    asr      r2, r2, #0x10            @ 020BE260 4228a0e1
    bl       sub_020B8868             @ 020BE264 7fe9ffeb
    add      r0, r4, #1               @ 020BE268 010084e2
    lsl      r0, r0, #0x10            @ 020BE26C 0008a0e1
    asr      r4, r0, #0x10            @ 020BE270 4048a0e1
    cmp      r4, #4                   @ 020BE274 040054e3
    blt      sub_020BE244             @ 020BE278 f1ffffba
loc_020BE27C:
    ldr      r0, [sl, #0x8c]          @ 020BE27C 8c009ae5
    mov      r1, #2                   @ 020BE280 0210a0e3
    add      r0, r0, sb, lsl #2       @ 020BE284 090180e0
    ldr      r0, [r0, #0x28]          @ 020BE288 280090e5
    bl       obj_flags_clear          @ 020BE28C 861bffeb
    cmp      r5, #0                   @ 020BE290 000055e3
    mov      r0, sl                   @ 020BE294 0a00a0e1
    bne      loc_020BE2B0             @ 020BE298 0400001a
    mov      r1, r7                   @ 020BE29C 0710a0e1
    mov      r2, sb                   @ 020BE2A0 0920a0e1
    bl       sub_020C7C00             @ 020BE2A4 552600eb
    add      sp, sp, #0x24            @ 020BE2A8 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE2AC f08fbde8
loc_020BE2B0:
    mov      r2, sb                   @ 020BE2B0 0920a0e1
    mov      r1, #0                   @ 020BE2B4 0010a0e3
    bl       sub_020C7C00             @ 020BE2B8 502600eb
    add      sp, sp, #0x24            @ 020BE2BC 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE2C0 f08fbde8

@ ======================================================================
@ sub_020BE2C4  [arm]  addr=0x020BE2C4 size=0x1B8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, sub_0209AB68, sub_020C6660, sub_020C8314, thunk_020CA24C, sub_020B8C20, sub_020BE47C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE2C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020BE2C4 f8432de9
    sub      sp, sp, #0x18            @ 020BE2C8 18d04de2
    mov      r4, r0                   @ 020BE2CC 0040a0e1
    ldr      r1, [r4, #0x8c]          @ 020BE2D0 8c1094e5
    mov      r6, #0                   @ 020BE2D4 0060a0e3
    ldr      r0, [r1, #0x1d4]         @ 020BE2D8 d40191e5
    tst      r0, #0x10000000          @ 020BE2DC 010210e3
    addne    sp, sp, #0x18            @ 020BE2E0 18d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BE2E4 f883bd18
    add      r0, r1, #0x100           @ 020BE2E8 010c81e2
    ldrsh    sb, [r0, #0xea]          @ 020BE2EC fa9ed0e1
    bl       thunk_0207A3C0           @ 020BE2F0 32f0feeb
    mov      r8, r0                   @ 020BE2F4 0080a0e1
    bl       thunk_0207A3F0           @ 020BE2F8 3cf0feeb
    ldr      r2, [r4, #0x8c]          @ 020BE2FC 8c2094e5
    ldr      r1, [r2, #0x1d4]         @ 020BE300 d41192e5
    tst      r1, #1                   @ 020BE304 010011e3
    beq      loc_020BE398             @ 020BE308 2200000a
    bl       sub_0209AB68             @ 020BE30C 1572ffeb
    cmp      r0, #1                   @ 020BE310 010050e3
    bne      loc_020BE4EC             @ 020BE314 7400001a
    ldr      r2, [r4, #0x8c]          @ 020BE318 8c2094e5
    mov      r0, #1                   @ 020BE31C 0100a0e3
    ldr      r1, [r2, #0x1d4]         @ 020BE320 d41192e5
    bic      r1, r1, #1               @ 020BE324 0110c1e3
    str      r1, [r2, #0x1d4]         @ 020BE328 d41182e5
    ldr      r1, [r4, #0x8c]          @ 020BE32C 8c1094e5
    ldr      r1, [r1, #0x48]          @ 020BE330 481091e5
    bl       sub_020C6660             @ 020BE334 c92000eb
    ldr      r0, [r4, #0x8c]          @ 020BE338 8c0094e5
    ldr      r0, [r0, #0x1d0]         @ 020BE33C d00190e5
    cmp      r0, #0                   @ 020BE340 000050e3
    bne      loc_020BE358             @ 020BE344 0300001a
    bl       sub_020C8314             @ 020BE348 f12700eb
    ldr      r0, [r4, #0x8c]          @ 020BE34C 8c0094e5
    mov      r1, #0xb                 @ 020BE350 0b10a0e3
    b        loc_020BE36C             @ 020BE354 040000ea
loc_020BE358:
    cmp      r0, #1                   @ 020BE358 010050e3
    bne      loc_020BE4EC             @ 020BE35C 6200001a
    bl       sub_020C8314             @ 020BE360 eb2700eb
    ldr      r0, [r4, #0x8c]          @ 020BE364 8c0094e5
    mov      r1, #0x39                @ 020BE368 3910a0e3
loc_020BE36C:
    str      r1, [r0, #0x1d8]         @ 020BE36C d81180e5
    ldr      r1, [r4, #0x40]          @ 020BE370 401094e5
    ldrh     r0, [r1]                 @ 020BE374 b000d1e1
    orr      r0, r0, #0x80            @ 020BE378 800080e3
    strh     r0, [r1]                 @ 020BE37C b000c1e1
    ldr      r0, [r4, #0x8c]          @ 020BE380 8c0094e5
    ldr      r1, [r4, #0x4c]          @ 020BE384 4c1094e5
    add      r0, r0, #0x100           @ 020BE388 010c80e2
    ldrsh    r0, [r0, #0xea]          @ 020BE38C fa0ed0e1
    strh     r0, [r1]                 @ 020BE390 b000c1e1
    b        loc_020BE4EC             @ 020BE394 540000ea
loc_020BE398:
    tst      r0, #0x40                @ 020BE398 400010e3
    beq      loc_020BE3C8             @ 020BE39C 0900000a
    add      r0, r2, #0x100           @ 020BE3A0 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020BE3A4 fa1ed0e1
    sub      r1, r1, #1               @ 020BE3A8 011041e2
    strh     r1, [r0, #0xea]          @ 020BE3AC ba1ec0e1
    ldr      r0, [r4, #0x8c]          @ 020BE3B0 8c0094e5
    add      r0, r0, #0x100           @ 020BE3B4 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BE3B8 fa1ed0e1
    cmp      r1, #0                   @ 020BE3BC 000051e3
    strhle   r6, [r0, #0xea]          @ 020BE3C0 ba6ec0d1
    b        loc_020BE400             @ 020BE3C4 0d0000ea
loc_020BE3C8:
    tst      r0, #0x80                @ 020BE3C8 800010e3
    beq      loc_020BE400             @ 020BE3CC 0b00000a
    add      r0, r2, #0x100           @ 020BE3D0 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020BE3D4 fa1ed0e1
    add      r1, r1, #1               @ 020BE3D8 011081e2
    strh     r1, [r0, #0xea]          @ 020BE3DC ba1ec0e1
    ldr      r1, [r4, #0x8c]          @ 020BE3E0 8c1094e5
    add      r0, r1, #0x200           @ 020BE3E4 020c81e2
    ldrsh    r2, [r0, #0x18]          @ 020BE3E8 f821d0e1
    add      r1, r1, #0x100           @ 020BE3EC 011c81e2
    ldrsh    r0, [r1, #0xea]          @ 020BE3F0 fa0ed1e1
    sub      r2, r2, #1               @ 020BE3F4 012042e2
    cmp      r0, r2                   @ 020BE3F8 020050e1
    strhge   r2, [r1, #0xea]          @ 020BE3FC ba2ec1a1
loc_020BE400:
    mov      r7, #0                   @ 020BE400 0070a0e3
    mov      r0, r7                   @ 020BE404 0700a0e1
    bl       thunk_020CA24C           @ 020BE408 8f2f00eb
    mov      r5, #5                   @ 020BE40C 0550a0e3
    mov      r1, r0                   @ 020BE410 0010a0e1
    mov      r0, r7                   @ 020BE414 0700a0e1
    mov      r2, r5                   @ 020BE418 0520a0e1
    bl       sub_020B8C20             @ 020BE41C ffe9ffeb
    mov      r0, r7                   @ 020BE420 0700a0e1
    bl       thunk_020CA24C           @ 020BE424 882f00eb
    mov      r2, r5                   @ 020BE428 0520a0e1
    mov      r1, r0                   @ 020BE42C 0010a0e1
    mov      r5, #1                   @ 020BE430 0150a0e3
    mov      r0, r5                   @ 020BE434 0500a0e1
    bl       sub_020B8C20             @ 020BE438 f8e9ffeb
    cmp      r0, #0                   @ 020BE43C 000050e3
    blt      sub_020BE47C             @ 020BE440 0d0000ba
    ldr      r2, [r4, #0x8c]          @ 020BE444 8c2094e5
    add      r1, r2, #0x200           @ 020BE448 021c82e2
    ldrsh    r1, [r1, #0x18]          @ 020BE44C f811d1e1
    sub      r1, r1, #1               @ 020BE450 011041e2
    lsl      r1, r1, #0x10            @ 020BE454 0118a0e1
    cmp      r0, r1, asr #16          @ 020BE458 410850e1
    bgt      sub_020BE47C             @ 020BE45C 060000ca
    add      r1, r2, #0x100           @ 020BE460 011c82e2
    strh     r0, [r1, #0xea]          @ 020BE464 ba0ec1e1
    ldr      r1, [r4, #0x8c]          @ 020BE468 8c1094e5
    add      r1, r1, #0x100           @ 020BE46C 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BE470 fa1ed1e1
    cmp      sb, r1                   @ 020BE474 010059e1
    moveq    r7, r5                   @ 020BE478 0570a001

@ ======================================================================
@ sub_020BE47C  [arm]  addr=0x020BE47C size=0x138  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BE960, sub_020C8314, sub_0208C1D4, sub_020C6800, sub_020C6868, sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE47C:
    .arm
    tst      r8, #1                   @ 020BE47C 010018e3
    bne      loc_020BE48C             @ 020BE480 0100001a
    cmp      r7, #1                   @ 020BE484 010057e3
    bne      loc_020BE4B0             @ 020BE488 0800001a
loc_020BE48C:
    ldr      r0, [r4, #0x8c]          @ 020BE48C 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020BE490 d40190e5
    tst      r0, #0x100               @ 020BE494 010c10e3
    bne      loc_020BE4C4             @ 020BE498 0900001a
    tst      r0, #0x200               @ 020BE49C 020c10e3
    bne      loc_020BE4C4             @ 020BE4A0 0700001a
    mov      r0, r4                   @ 020BE4A4 0400a0e1
    bl       sub_020BE960             @ 020BE4A8 2c0100eb
    b        loc_020BE4C4             @ 020BE4AC 040000ea
loc_020BE4B0:
    tst      r8, #2                   @ 020BE4B0 020018e3
    bne      loc_020BE4C0             @ 020BE4B4 0100001a
    cmp      r0, #4                   @ 020BE4B8 040050e3
    bne      loc_020BE4C4             @ 020BE4BC 0000001a
loc_020BE4C0:
    mov      r6, #1                   @ 020BE4C0 0160a0e3
loc_020BE4C4:
    cmp      r6, #0                   @ 020BE4C4 000056e3
    beq      loc_020BE4EC             @ 020BE4C8 0700000a
    cmp      r6, #1                   @ 020BE4CC 010056e3
    bne      loc_020BE4EC             @ 020BE4D0 0500001a
    bl       sub_020C8314             @ 020BE4D4 8e2700eb
    ldr      r1, [r4, #0x8c]          @ 020BE4D8 8c1094e5
    mov      r2, #5                   @ 020BE4DC 0520a0e3
    mov      r0, #2                   @ 020BE4E0 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020BE4E4 d82181e5
    bl       sub_0208C1D4             @ 020BE4E8 3937ffeb
loc_020BE4EC:
    ldr      r1, [r4, #0x8c]          @ 020BE4EC 8c1094e5
    mov      r0, r4                   @ 020BE4F0 0400a0e1
    add      r1, r1, #0x100           @ 020BE4F4 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BE4F8 fa1ed1e1
    bl       sub_020C6800             @ 020BE4FC bf2000eb
    ldr      r1, [r4, #0x8c]          @ 020BE500 8c1094e5
    add      r0, r1, #0x100           @ 020BE504 010c81e2
    ldrsh    r6, [r0, #0xea]          @ 020BE508 fa6ed0e1
    cmp      sb, r6                   @ 020BE50C 060059e1
    bne      loc_020BE524             @ 020BE510 0300001a
    ldr      r0, [r1, #0x1d4]         @ 020BE514 d40191e5
    tst      r0, #2                   @ 020BE518 020010e3
    addeq    sp, sp, #0x18            @ 020BE51C 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BE520 f883bd08
loc_020BE524:
    mov      r5, #0                   @ 020BE524 0050a0e3
    cmp      sb, #1                   @ 020BE528 010059e3
    str      r5, [sp]                 @ 020BE52C 00508de5
    mov      r2, #0                   @ 020BE530 0020a0e3
    cmpne    sb, #3                   @ 020BE534 03005913
    moveq    r2, #2                   @ 020BE538 0220a003
    mov      r0, r4                   @ 020BE53C 0400a0e1
    mov      r1, sb                   @ 020BE540 0910a0e1
    mov      r3, r5                   @ 020BE544 0530a0e1
    str      r5, [sp, #4]             @ 020BE548 04508de5
    bl       sub_020C6868             @ 020BE54C c52000eb
    mov      r1, #0xe                 @ 020BE550 0e10a0e3
    strh     r6, [sp, #0x10]          @ 020BE554 b061cde1
    add      r0, sp, #8               @ 020BE558 08008de2
    str      r1, [sp, #8]             @ 020BE55C 08108de5
    sub      r6, sp, #0xc             @ 020BE560 0c604de2
    ldm      r0, {r0, r1, r2, r3}     @ 020BE564 0f0090e8
    stm      r6, {r0, r1, r2, r3}     @ 020BE568 0f0086e8
    ldr      r0, [r4, #0x1c]          @ 020BE56C 1c0094e5
    ldm      r6, {r1, r2, r3}         @ 020BE570 0e0096e8
    rsb      r0, r0, #1               @ 020BE574 010060e2
    lsl      r0, r0, #0x10            @ 020BE578 0008a0e1
    asr      r0, r0, #0x10            @ 020BE57C 4008a0e1
    bl       sub_020BBA54             @ 020BE580 33f5ffeb
    ldr      r0, [r4, #0x8c]          @ 020BE584 8c0094e5
    ldr      r0, [r0, #0x1d4]         @ 020BE588 d40190e5
    tst      r0, #2                   @ 020BE58C 020010e3
    bne      loc_020BE59C             @ 020BE590 0100001a
    mov      r0, r5                   @ 020BE594 0500a0e1
    bl       sub_0208C1D4             @ 020BE598 0d37ffeb
loc_020BE59C:
    ldr      r1, [r4, #0x8c]          @ 020BE59C 8c1094e5
    ldr      r0, [r1, #0x1d4]         @ 020BE5A0 d40191e5
    bic      r0, r0, #2               @ 020BE5A4 0200c0e3
    str      r0, [r1, #0x1d4]         @ 020BE5A8 d40181e5
    add      sp, sp, #0x18            @ 020BE5AC 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BE5B0 f883bde8

@ ======================================================================
@ sub_020BE5B4  [arm]  addr=0x020BE5B4 size=0x3AC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA24C, sub_020B8C20, sub_020BEB18, sub_020C8314, sub_0208C1D4, sub_020C6800 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE5B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BE5B4 f84f2de9
    sub      sp, sp, #0x18            @ 020BE5B8 18d04de2
    mov      sl, r0                   @ 020BE5BC 00a0a0e1
    ldr      r1, [sl, #0x8c]          @ 020BE5C0 8c109ae5
    mov      r4, #0                   @ 020BE5C4 0040a0e3
    ldr      r0, [r1, #0x1d4]         @ 020BE5C8 d40191e5
    mov      fp, #1                   @ 020BE5CC 01b0a0e3
    tst      r0, #0x10000000          @ 020BE5D0 010210e3
    mov      r5, r4                   @ 020BE5D4 0450a0e1
    addne    sp, sp, #0x18            @ 020BE5D8 18d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE5DC f88fbd18
    add      r0, r1, #0x100           @ 020BE5E0 010c81e2
    ldrsh    r8, [r0, #0xea]          @ 020BE5E4 fa8ed0e1
    bl       thunk_0207A3C0           @ 020BE5E8 74effeeb
    mov      r6, r0                   @ 020BE5EC 0060a0e1
    bl       thunk_0207A3F0           @ 020BE5F0 7eeffeeb
    ldr      r2, [sl, #0x8c]          @ 020BE5F4 8c209ae5
    add      r1, r2, #0x200           @ 020BE5F8 021c82e2
    ldrsh    r1, [r1, #0x18]          @ 020BE5FC f811d1e1
    cmp      r1, #1                   @ 020BE600 010051e3
    beq      loc_020BE7A8             @ 020BE604 6700000a
    tst      r0, #0x40                @ 020BE608 400010e3
    beq      loc_020BE674             @ 020BE60C 1800000a
    add      r0, r2, #0x100           @ 020BE610 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020BE614 fa1ed0e1
    sub      r1, r1, #1               @ 020BE618 011041e2
    strh     r1, [r0, #0xea]          @ 020BE61C ba1ec0e1
    ldr      r0, [sl, #0x8c]          @ 020BE620 8c009ae5
    add      r0, r0, #0x100           @ 020BE624 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BE628 fa1ed0e1
    cmp      r1, #0                   @ 020BE62C 000051e3
    strhle   r5, [r0, #0xea]          @ 020BE630 ba5ec0d1
    ldr      r0, [sl, #0x8c]          @ 020BE634 8c009ae5
    add      r0, r0, #0x100           @ 020BE638 010c80e2
    ldrsh    r2, [r0, #0xea]          @ 020BE63C fa2ed0e1
    ldrsh    r1, [r0, #0xee]          @ 020BE640 fe1ed0e1
    cmp      r2, r1                   @ 020BE644 010052e1
    bne      loc_020BE6F4             @ 020BE648 2900001a
    sub      r1, r2, #1               @ 020BE64C 011042e2
    strh     r1, [r0, #0xea]          @ 020BE650 ba1ec0e1
    ldr      r0, [sl, #0x8c]          @ 020BE654 8c009ae5
    add      r0, r0, #0x100           @ 020BE658 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BE65C fa1ed0e1
    cmp      r1, #0                   @ 020BE660 000051e3
    ldrshlt  r1, [r0, #0xee]          @ 020BE664 fe1ed0b1
    addlt    r1, r1, #1               @ 020BE668 011081b2
    strhlt   r1, [r0, #0xea]          @ 020BE66C ba1ec0b1
    b        loc_020BE6F4             @ 020BE670 1f0000ea
loc_020BE674:
    tst      r0, #0x80                @ 020BE674 800010e3
    beq      loc_020BE6F4             @ 020BE678 1d00000a
    add      r0, r2, #0x100           @ 020BE67C 010c82e2
    ldrsh    r1, [r0, #0xea]          @ 020BE680 fa1ed0e1
    add      r1, r1, #1               @ 020BE684 011081e2
    strh     r1, [r0, #0xea]          @ 020BE688 ba1ec0e1
    ldr      r1, [sl, #0x8c]          @ 020BE68C 8c109ae5
    add      r0, r1, #0x200           @ 020BE690 020c81e2
    ldrsh    r2, [r0, #0x18]          @ 020BE694 f821d0e1
    add      r1, r1, #0x100           @ 020BE698 011c81e2
    ldrsh    r0, [r1, #0xea]          @ 020BE69C fa0ed1e1
    sub      r2, r2, #1               @ 020BE6A0 012042e2
    cmp      r0, r2                   @ 020BE6A4 020050e1
    strhge   r2, [r1, #0xea]          @ 020BE6A8 ba2ec1a1
    ldr      r0, [sl, #0x8c]          @ 020BE6AC 8c009ae5
    add      r0, r0, #0x100           @ 020BE6B0 010c80e2
    ldrsh    r2, [r0, #0xea]          @ 020BE6B4 fa2ed0e1
    ldrsh    r1, [r0, #0xee]          @ 020BE6B8 fe1ed0e1
    cmp      r2, r1                   @ 020BE6BC 010052e1
    bne      loc_020BE6F4             @ 020BE6C0 0b00001a
    add      r1, r2, #1               @ 020BE6C4 011082e2
    strh     r1, [r0, #0xea]          @ 020BE6C8 ba1ec0e1
    ldr      r0, [sl, #0x8c]          @ 020BE6CC 8c009ae5
    add      r1, r0, #0x200           @ 020BE6D0 021c80e2
    add      r0, r0, #0x100           @ 020BE6D4 010c80e2
    ldrsh    r1, [r1, #0x18]          @ 020BE6D8 f811d1e1
    ldrsh    r2, [r0, #0xea]          @ 020BE6DC fa2ed0e1
    sub      r1, r1, #1               @ 020BE6E0 011041e2
    cmp      r2, r1                   @ 020BE6E4 010052e1
    ldrshgt  r1, [r0, #0xee]          @ 020BE6E8 fe1ed0c1
    subgt    r1, r1, #1               @ 020BE6EC 011041c2
    strhgt   r1, [r0, #0xea]          @ 020BE6F0 ba1ec0c1
loc_020BE6F4:
    mov      r7, #0                   @ 020BE6F4 0070a0e3
    mov      r0, r7                   @ 020BE6F8 0700a0e1
    bl       thunk_020CA24C           @ 020BE6FC d22e00eb
    mov      sb, #5                   @ 020BE700 0590a0e3
    mov      r1, r0                   @ 020BE704 0010a0e1
    mov      r0, r7                   @ 020BE708 0700a0e1
    mov      r2, sb                   @ 020BE70C 0920a0e1
    bl       sub_020B8C20             @ 020BE710 42e9ffeb
    mov      r0, r7                   @ 020BE714 0700a0e1
    bl       thunk_020CA24C           @ 020BE718 cb2e00eb
    mov      r1, r0                   @ 020BE71C 0010a0e1
    mov      r2, sb                   @ 020BE720 0920a0e1
    mov      r0, fp                   @ 020BE724 0b00a0e1
    bl       sub_020B8C20             @ 020BE728 3ce9ffeb
    movs     sb, r0                   @ 020BE72C 0090b0e1
    bmi      loc_020BE778             @ 020BE730 1000004a
    ldr      r1, [sl, #0x8c]          @ 020BE734 8c109ae5
    add      r0, r1, #0x200           @ 020BE738 020c81e2
    ldrsh    r0, [r0, #0x18]          @ 020BE73C f801d0e1
    sub      r0, r0, #1               @ 020BE740 010040e2
    lsl      r0, r0, #0x10            @ 020BE744 0008a0e1
    cmp      sb, r0, asr #16          @ 020BE748 400859e1
    bgt      loc_020BE778             @ 020BE74C 090000ca
    add      r0, r1, #0x100           @ 020BE750 010c81e2
    ldrsh    r1, [r0, #0xee]          @ 020BE754 fe1ed0e1
    cmp      sb, r1                   @ 020BE758 010059e1
    beq      loc_020BE778             @ 020BE75C 0500000a
    strh     sb, [r0, #0xea]          @ 020BE760 ba9ec0e1
    ldr      r0, [sl, #0x8c]          @ 020BE764 8c009ae5
    add      r0, r0, #0x100           @ 020BE768 010c80e2
    ldrsh    r0, [r0, #0xea]          @ 020BE76C fa0ed0e1
    cmp      r8, r0                   @ 020BE770 000058e1
    moveq    r7, fp                   @ 020BE774 0b70a001
loc_020BE778:
    tst      r6, #1                   @ 020BE778 010016e3
    bne      loc_020BE788             @ 020BE77C 0100001a
    cmp      r7, #1                   @ 020BE780 010057e3
    bne      loc_020BE7C4             @ 020BE784 0e00001a
loc_020BE788:
    ldr      r1, [sl, #0x8c]          @ 020BE788 8c109ae5
    mov      r0, sl                   @ 020BE78C 0a00a0e1
    add      r2, r1, #0x100           @ 020BE790 012c81e2
    ldrsh    r1, [r2, #0xea]          @ 020BE794 fa1ed2e1
    ldrsh    r2, [r2, #0xee]          @ 020BE798 fe2ed2e1
    bl       sub_020BEB18             @ 020BE79C dd0000eb
    mov      r5, #2                   @ 020BE7A0 0250a0e3
    b        loc_020BE7C4             @ 020BE7A4 060000ea
loc_020BE7A8:
    mov      r0, r5                   @ 020BE7A8 0500a0e1
    bl       thunk_020CA24C           @ 020BE7AC a62e00eb
    mov      r1, r0                   @ 020BE7B0 0010a0e1
    mov      r0, fp                   @ 020BE7B4 0b00a0e1
    mov      r2, #5                   @ 020BE7B8 0520a0e3
    bl       sub_020B8C20             @ 020BE7BC 17e9ffeb
    mov      sb, r0                   @ 020BE7C0 0090a0e1
loc_020BE7C4:
    tst      r6, #2                   @ 020BE7C4 020016e3
    bne      loc_020BE7D4             @ 020BE7C8 0100001a
    cmp      sb, #4                   @ 020BE7CC 040059e3
    bne      loc_020BE7DC             @ 020BE7D0 0100001a
loc_020BE7D4:
    cmp      r5, #0                   @ 020BE7D4 000055e3
    moveq    r5, #1                   @ 020BE7D8 0150a003
loc_020BE7DC:
    cmp      r5, #0                   @ 020BE7DC 000055e3
    beq      loc_020BE848             @ 020BE7E0 1800000a
    cmp      r5, #1                   @ 020BE7E4 010055e3
    bne      loc_020BE804             @ 020BE7E8 0500001a
    bl       sub_020C8314             @ 020BE7EC c82600eb
    ldr      r1, [sl, #0x8c]          @ 020BE7F0 8c109ae5
    mov      r2, #9                   @ 020BE7F4 0920a0e3
    mov      r0, #2                   @ 020BE7F8 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020BE7FC d82181e5
    b        loc_020BE844             @ 020BE800 0f0000ea
loc_020BE804:
    cmp      r5, #2                   @ 020BE804 020055e3
    bne      loc_020BE848             @ 020BE808 0e00001a
    bl       sub_020C8314             @ 020BE80C c02600eb
    ldr      r0, [sl, #0x8c]          @ 020BE810 8c009ae5
    mov      r1, #9                   @ 020BE814 0910a0e3
    str      r1, [r0, #0x1d8]         @ 020BE818 d81180e5
    ldr      r2, [sl, #0x40]          @ 020BE81C 40209ae5
    mov      r0, #1                   @ 020BE820 0100a0e3
    ldrh     r1, [r2]                 @ 020BE824 b010d2e1
    orr      r1, r1, #0x80            @ 020BE828 801081e3
    strh     r1, [r2]                 @ 020BE82C b010c2e1
    ldr      r1, [sl, #0x8c]          @ 020BE830 8c109ae5
    ldr      r2, [sl, #0x4c]          @ 020BE834 4c209ae5
    add      r1, r1, #0x100           @ 020BE838 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BE83C fa1ed1e1
    strh     r1, [r2]                 @ 020BE840 b010c2e1
loc_020BE844:
    bl       sub_0208C1D4             @ 020BE844 6236ffeb
loc_020BE848:
    ldr      r1, [sl, #0x8c]          @ 020BE848 8c109ae5
    mov      r0, sl                   @ 020BE84C 0a00a0e1
    add      r1, r1, #0x100           @ 020BE850 011c81e2
    ldrsh    r1, [r1, #0xee]          @ 020BE854 fe1ed1e1
    bl       sub_020C6800             @ 020BE858 e81f00eb
    mov      r3, #0                   @ 020BE85C 0030a0e3
    str      r3, [sp]                 @ 020BE860 00308de5
    mov      r0, #0x1f                @ 020BE864 1f00a0e3
    str      r0, [sp, #4]             @ 020BE868 04008de5
    ldr      r1, [sl, #0x8c]          @ 020BE86C 8c109ae5
    mov      r0, sl                   @ 020BE870 0a00a0e1
    add      r1, r1, #0x100           @ 020BE874 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BE878 fa1ed1e1
    mov      r2, #1                   @ 020BE87C 0120a0e3
    bl       sub_020C6868             @ 020BE880 f81f00eb
    ldr      r2, [sl, #0x8c]          @ 020BE884 8c209ae5
    add      r0, r2, #0x200           @ 020BE888 020c82e2
    ldrsh    r1, [r0, #0x18]          @ 020BE88C f811d0e1
    add      r0, r2, #0x100           @ 020BE890 010c82e2
    ldrsh    r5, [r0, #0xea]          @ 020BE894 fa5ed0e1
    cmp      r1, #1                   @ 020BE898 010051e3
    addeq    sp, sp, #0x18            @ 020BE89C 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE8A0 f88fbd08
    cmp      r8, r5                   @ 020BE8A4 050058e1
    bne      loc_020BE8BC             @ 020BE8A8 0300001a
    ldr      r0, [r2, #0x1d4]         @ 020BE8AC d40192e5
    tst      r0, #2                   @ 020BE8B0 020010e3
    addeq    sp, sp, #0x18            @ 020BE8B4 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE8B8 f88fbd08
loc_020BE8BC:
    str      r4, [sp]                 @ 020BE8BC 00408de5
    cmp      r8, #1                   @ 020BE8C0 010058e3
    mov      r2, #0                   @ 020BE8C4 0020a0e3
    cmpne    r8, #3                   @ 020BE8C8 03005813
    moveq    r2, #2                   @ 020BE8CC 0220a003
    mov      r0, sl                   @ 020BE8D0 0a00a0e1
    mov      r1, r8                   @ 020BE8D4 0810a0e1
    mov      r3, r4                   @ 020BE8D8 0430a0e1
    str      r4, [sp, #4]             @ 020BE8DC 04408de5
    bl       sub_020C6868             @ 020BE8E0 e01f00eb
    ldr      r1, [sl, #0x8c]          @ 020BE8E4 8c109ae5
    mov      r0, sl                   @ 020BE8E8 0a00a0e1
    add      r2, r1, #0x100           @ 020BE8EC 012c81e2
    ldrsh    r1, [r2, #0xee]          @ 020BE8F0 fe1ed2e1
    ldrsh    r2, [r2, #0xea]          @ 020BE8F4 fa2ed2e1
    bl       sub_020BEAA8             @ 020BE8F8 6a0000eb
    mov      r1, #0xe                 @ 020BE8FC 0e10a0e3
    strh     r5, [sp, #0x10]          @ 020BE900 b051cde1
    add      r0, sp, #8               @ 020BE904 08008de2
    str      r1, [sp, #8]             @ 020BE908 08108de5
    sub      r5, sp, #0xc             @ 020BE90C 0c504de2
    ldm      r0, {r0, r1, r2, r3}     @ 020BE910 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 020BE914 0f0085e8
    ldr      r0, [sl, #0x1c]          @ 020BE918 1c009ae5
    ldm      r5, {r1, r2, r3}         @ 020BE91C 0e0095e8
    rsb      r0, r0, #1               @ 020BE920 010060e2
    lsl      r0, r0, #0x10            @ 020BE924 0008a0e1
    asr      r0, r0, #0x10            @ 020BE928 4008a0e1
    bl       sub_020BBA54             @ 020BE92C 48f4ffeb
    ldr      r0, [sl, #0x8c]          @ 020BE930 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020BE934 d40190e5
    tst      r0, #2                   @ 020BE938 020010e3
    bne      loc_020BE948             @ 020BE93C 0100001a
    mov      r0, r4                   @ 020BE940 0400a0e1
    bl       sub_0208C1D4             @ 020BE944 2236ffeb
loc_020BE948:
    ldr      r1, [sl, #0x8c]          @ 020BE948 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020BE94C d40191e5
    bic      r0, r0, #2               @ 020BE950 0200c0e3
    str      r0, [r1, #0x1d4]         @ 020BE954 d40181e5
    add      sp, sp, #0x18            @ 020BE958 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BE95C f88fbde8

@ ======================================================================
@ sub_020BE960  [arm]  addr=0x020BE960 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020AC828, sub_02106474
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE960:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020BE960 f8412de9
    sub      sp, sp, #0x1c            @ 020BE964 1cd04de2
    mov      r8, r0                   @ 020BE968 0080a0e1
    ldr      r1, [r8, #0x8c]          @ 020BE96C 8c1098e5
    mov      r7, #0                   @ 020BE970 0070a0e3
    ldr      r0, [r1, #0x1d4]         @ 020BE974 d40191e5
    tst      r0, #0x100               @ 020BE978 010c10e3
    beq      loc_020BE9B8             @ 020BE97C 0d00000a
    add      r0, r1, #0x200           @ 020BE980 020c81e2
    ldrsh    r0, [r0, #0x1a]          @ 020BE984 fa01d0e1
    bl       species_get_info         @ 020BE988 92b7ffeb
    ldr      r1, [r8, #0x8c]          @ 020BE98C 8c1098e5
    ldr      r2, [r0]                 @ 020BE990 002090e5
    add      r0, r1, #0x100           @ 020BE994 010c81e2
    ldrsh    r0, [r0, #0xea]          @ 020BE998 fa0ed0e1
    sub      r1, r7, #1               @ 020BE99C 011047e2
    add      r0, r2, r0, lsl #1       @ 020BE9A0 800082e0
    ldrsh    r0, [r0, #0x1e]          @ 020BE9A4 fe01d0e1
    cmp      r0, r1                   @ 020BE9A8 010050e1
    addeq    sp, sp, #0x1c            @ 020BE9AC 1cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020BE9B0 f881bd08
    b        loc_020BE9DC             @ 020BE9B4 080000ea
loc_020BE9B8:
    add      r0, r1, #0x100           @ 020BE9B8 010c81e2
    ldrsh    r0, [r0, #0xea]          @ 020BE9BC fa0ed0e1
    ldr      r2, [r1, #0x1cc]         @ 020BE9C0 cc2191e5
    sub      r1, r7, #1               @ 020BE9C4 011047e2
    add      r0, r2, r0, lsl #1       @ 020BE9C8 800082e0
    ldrsh    r0, [r0, #0x46]          @ 020BE9CC f604d0e1
    cmp      r0, r1                   @ 020BE9D0 010050e1
    addeq    sp, sp, #0x1c            @ 020BE9D4 1cd08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020BE9D8 f881bd08
loc_020BE9DC:
    bl       sub_020AC828             @ 020BE9DC 91b7ffeb
    ldr      r0, [r0]                 @ 020BE9E0 000090e5
    ldrsh    r0, [r0, #0x1a]          @ 020BE9E4 fa01d0e1
    bl       sub_02106474             @ 020BE9E8 a11e01eb
    str      r0, [sp, #0xc]           @ 020BE9EC 0c008de5
    mov      r6, #0                   @ 020BE9F0 0060a0e3
    mov      r5, #1                   @ 020BE9F4 0150a0e3
    add      r4, sp, #0xc             @ 020BE9F8 0c408de2

@ ======================================================================
@ sub_020BE9FC  [arm]  addr=0x020BE9FC size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA214, sub_020C8144, sub_020BE9FC, sub_020C651C, sub_020C6660
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BE9FC:
    .arm
    add      r0, r6, #0xb             @ 020BE9FC 0b0086e2
    lsl      r0, r0, #1               @ 020BEA00 8000a0e1
    bl       sub_020CA214             @ 020BEA04 022e00eb
    mov      r2, r0                   @ 020BEA08 0020a0e1
    mov      r0, r8                   @ 020BEA0C 0800a0e1
    mov      r1, r5                   @ 020BEA10 0510a0e1
    bl       sub_020C8144             @ 020BEA14 ca2500eb
    add      r1, r6, #1               @ 020BEA18 011086e2
    add      r2, r4, r6, lsl #2       @ 020BEA1C 062184e0
    lsl      r1, r1, #0x10            @ 020BEA20 0118a0e1
    asr      r6, r1, #0x10            @ 020BEA24 4168a0e1
    str      r0, [r2, #4]             @ 020BEA28 040082e5
    cmp      r6, #3                   @ 020BEA2C 030056e3
    blt      sub_020BE9FC             @ 020BEA30 f1ffffba
    ldr      r1, [r8, #0x8c]          @ 020BEA34 8c1098e5
    mov      r4, #0                   @ 020BEA38 0040a0e3
    add      r0, r1, #0x200           @ 020BEA3C 020c81e2
    ldrsh    r0, [r0, #0x18]          @ 020BEA40 f801d0e1
    add      r3, sp, #0x10            @ 020BEA44 10308de2
    cmp      r0, #1                   @ 020BEA48 010050e3
    ldr      r0, [r1, #0x1d4]         @ 020BEA4C d40191e5
    orrle    r7, r7, #0x800           @ 020BEA50 027b87d3
    tst      r0, #0x100               @ 020BEA54 010c10e3
    orrne    r7, r7, #0x800           @ 020BEA58 027b8713
    orr      r0, r7, #0x10000         @ 020BEA5C 010887e3
    str      r0, [sp]                 @ 020BEA60 00008de5
    str      r4, [sp, #4]             @ 020BEA64 04408de5
    ldr      r0, [r1, #0x48]          @ 020BEA68 480091e5
    mov      r1, #3                   @ 020BEA6C 0310a0e3
    str      r0, [sp, #8]             @ 020BEA70 08008de5
    ldr      r2, [sp, #0xc]           @ 020BEA74 0c209de5
    mov      r0, r8                   @ 020BEA78 0800a0e1
    bl       sub_020C651C             @ 020BEA7C a61e00eb
    ldr      r2, [r8, #0x8c]          @ 020BEA80 8c2098e5
    mov      r0, r4                   @ 020BEA84 0400a0e1
    ldr      r1, [r2, #0x1d4]         @ 020BEA88 d41192e5
    orr      r1, r1, #1               @ 020BEA8C 011081e3
    str      r1, [r2, #0x1d4]         @ 020BEA90 d41182e5
    ldr      r1, [r8, #0x8c]          @ 020BEA94 8c1098e5
    ldr      r1, [r1, #0x48]          @ 020BEA98 481091e5
    bl       sub_020C6660             @ 020BEA9C ef1e00eb
    add      sp, sp, #0x1c            @ 020BEAA0 1cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020BEAA4 f881bde8

@ ======================================================================
@ sub_020BEAA8  [arm]  addr=0x020BEAA8 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_set_position, sub_02084F00, obj_flags_clear
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEAA8:
    .arm
    push     {r3, r4, r5, lr}         @ 020BEAA8 38402de9
    mov      r4, r0                   @ 020BEAAC 0040a0e1
    cmp      r2, r1                   @ 020BEAB0 010052e1
    subgt    r0, r2, r1               @ 020BEAB4 010042c0
    lslgt    r0, r0, #0x10            @ 020BEAB8 0008a0c1
    asrgt    r5, r0, #0x10            @ 020BEABC 4058a0c1
    bgt      loc_020BEAD8             @ 020BEAC0 040000ca
    cmp      r1, r2                   @ 020BEAC4 020051e1
    subgt    r0, r1, r2               @ 020BEAC8 020041c0
    lslgt    r0, r0, #0x10            @ 020BEACC 0008a0c1
    movgt    r1, r2                   @ 020BEAD0 0210a0c1
    asrgt    r5, r0, #0x10            @ 020BEAD4 4058a0c1
loc_020BEAD8:
    ldr      r2, [r4, #0x8c]          @ 020BEAD8 8c2094e5
    mov      r0, #0x18                @ 020BEADC 1800a0e3
    smulbb   r1, r1, r0               @ 020BEAE0 810061e1
    ldr      r0, [r2, #0x4c]          @ 020BEAE4 4c0092e5
    add      r2, r1, #0x50            @ 020BEAE8 502081e2
    mov      r1, #0x10                @ 020BEAEC 1010a0e3
    bl       obj_set_position         @ 020BEAF0 db18ffeb
    ldr      r0, [r4, #0x8c]          @ 020BEAF4 8c0094e5
    sub      r1, r5, #1               @ 020BEAF8 011045e2
    ldr      r0, [r0, #0x4c]          @ 020BEAFC 4c0090e5
    bl       sub_02084F00             @ 020BEB00 fe18ffeb
    ldr      r0, [r4, #0x8c]          @ 020BEB04 8c0094e5
    mov      r1, #2                   @ 020BEB08 0210a0e3
    ldr      r0, [r0, #0x4c]          @ 020BEB0C 4c0090e5
    bl       obj_flags_clear          @ 020BEB10 6519ffeb
    pop      {r3, r4, r5, pc}         @ 020BEB14 3880bde8

@ ======================================================================
@ sub_020BEB18  [arm]  addr=0x020BEB18 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEB18:
    .arm
    push     {r3, lr}                 @ 020BEB18 08402de9
    ldr      r0, [r0, #0x8c]          @ 020BEB1C 8c0090e5
    ldr      lr, [r0, #0x1cc]         @ 020BEB20 cce190e5
    cmp      lr, #0                   @ 020BEB24 00005ee3
    addne    ip, lr, r1, lsl #1       @ 020BEB28 81c08e10
    ldrshne  r3, [ip, #0x46]          @ 020BEB2C f634dc11
    mvnne    r0, #0                   @ 020BEB30 0000e013
    cmpne    r3, r0                   @ 020BEB34 00005311
    addne    r2, lr, r2, lsl #1       @ 020BEB38 82208e10
    ldrshne  r1, [r2, #0x46]          @ 020BEB3C f614d211
    cmpne    r1, r0                   @ 020BEB40 00005111
    strhne   r1, [ip, #0x46]          @ 020BEB44 b614cc11
    strhne   r3, [r2, #0x46]          @ 020BEB48 b634c211
    pop      {r3, pc}                 @ 020BEB4C 0880bde8

@ ======================================================================
@ sub_020BEB50  [arm]  addr=0x020BEB50 size=0x10C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA25C, sub_020C7E50, sub_020CA2A4, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BEB50:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020BEB50 f0412de9
    sub      sp, sp, #8               @ 020BEB54 08d04de2
    mov      r7, r0                   @ 020BEB58 0070a0e1
    ldr      r0, [r7, #0x40]          @ 020BEB5C 400097e5
    mov      r4, #0                   @ 020BEB60 0040a0e3
    ldrh     r0, [r0]                 @ 020BEB64 b000d0e1
    tst      r0, #0x100               @ 020BEB68 010c10e3
    bne      loc_020BEB78             @ 020BEB6C 0100001a
    tst      r0, #4                   @ 020BEB70 040010e3
    beq      loc_020BEB98             @ 020BEB74 0700000a
loc_020BEB78:
    ldr      r0, [r7, #0x8c]          @ 020BEB78 8c0097e5
    mov      r6, #1                   @ 020BEB7C 0160a0e3
    str      r4, [r0, #0x1cc]         @ 020BEB80 cc4180e5
    ldr      r1, [r7, #0x48]          @ 020BEB84 481097e5
    ldr      r0, [r7, #0x8c]          @ 020BEB88 8c0097e5
    ldrsh    r1, [r1]                 @ 020BEB8C f010d1e1
    add      r0, r0, #0x200           @ 020BEB90 020c80e2
    b        loc_020BEBEC             @ 020BEB94 140000ea
loc_020BEB98:
    tst      r0, #0x10                @ 020BEB98 100010e3
    bne      loc_020BEBA8             @ 020BEB9C 0100001a
    tst      r0, #0x20                @ 020BEBA0 200010e3
    beq      loc_020BEBC4             @ 020BEBA4 0600000a
loc_020BEBA8:
    ldr      r1, [r7, #0x5c]          @ 020BEBA8 5c1097e5
    ldr      r0, [r7, #0x8c]          @ 020BEBAC 8c0097e5
    mov      r6, #0                   @ 020BEBB0 0060a0e3
    str      r1, [r0, #0x1cc]         @ 020BEBB4 cc1180e5
    ldr      r0, [r7, #0x8c]          @ 020BEBB8 8c0097e5
    sub      r1, r6, #1               @ 020BEBBC 011046e2
    b        loc_020BEBE8             @ 020BEBC0 080000ea
loc_020BEBC4:
    ldr      r0, [r7, #0x44]          @ 020BEBC4 440097e5
    mov      r6, r4                   @ 020BEBC8 0460a0e1
    ldrsh    r2, [r0]                 @ 020BEBCC f020d0e1
    ldr      r0, [r7, #0x8c]          @ 020BEBD0 8c0097e5
    sub      r1, r6, #1               @ 020BEBD4 011046e2
    add      r2, r7, r2, lsl #2       @ 020BEBD8 022187e0
    ldr      r2, [r2, #0x74]          @ 020BEBDC 742092e5
    str      r2, [r0, #0x1cc]         @ 020BEBE0 cc2180e5
    ldr      r0, [r7, #0x8c]          @ 020BEBE4 8c0097e5
loc_020BEBE8:
    add      r0, r0, #0x200           @ 020BEBE8 020c80e2
loc_020BEBEC:
    strh     r1, [r0, #0x1a]          @ 020BEBEC ba11c0e1
    mov      r5, #0                   @ 020BEBF0 0050a0e3
    mov      r0, r5                   @ 020BEBF4 0500a0e1
    bl       sub_020CA25C             @ 020BEBF8 972d00eb
    mov      r8, #1                   @ 020BEBFC 0180a0e3
    mov      r1, r0                   @ 020BEC00 0010a0e1
    mov      r0, r7                   @ 020BEC04 0700a0e1
    mov      r2, r8                   @ 020BEC08 0820a0e1
    bl       sub_020C7E50             @ 020BEC0C 8f2400eb
    mov      r0, r5                   @ 020BEC10 0500a0e1
    bl       sub_020CA2A4             @ 020BEC14 a22d00eb
    sub      r1, r8, #2               @ 020BEC18 021048e2
    str      r1, [sp]                 @ 020BEC1C 00108de5
    str      r1, [sp, #4]             @ 020BEC20 04108de5
    ldr      r1, [r7, #0x20]          @ 020BEC24 201097e5
    ldr      r2, [r7, #0x24]          @ 020BEC28 242097e5
    ldr      r3, [r7, #0x28]          @ 020BEC2C 283097e5
    lsl      r1, r1, #0x10            @ 020BEC30 0118a0e1
    lsl      r2, r2, #0x10            @ 020BEC34 0228a0e1
    lsl      r3, r3, #0x10            @ 020BEC38 0338a0e1
    asr      r1, r1, #0x10            @ 020BEC3C 4118a0e1
    asr      r2, r2, #0x10            @ 020BEC40 4228a0e1
    asr      r3, r3, #0x10            @ 020BEC44 4338a0e1
    bl       sub_020B802C             @ 020BEC48 f7e4ffeb
    mov      r0, r5                   @ 020BEC4C 0500a0e1
    bl       resource_ref_acquire     @ 020BEC50 3528ffeb
    mov      r0, #3                   @ 020BEC54 0300a0e3
    bl       resource_ref_acquire     @ 020BEC58 3328ffeb

@ ======================================================================
@ sub_020BEC5C  [arm]  addr=0x020BEC5C size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA294, sub_020B8320, sub_020892D0, sub_020BEC5C, sub_020C83D8, sub_020C6B4C, thunk_020CA270, sub_020C6D20 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEC5C:
    .arm
    add      r0, r5, #3               @ 020BEC5C 030085e2
    bl       thunk_020CA294           @ 020BEC60 8b2d00eb
    ldr      r2, [r7, #0x28]          @ 020BEC64 282097e5
    mov      r1, r0                   @ 020BEC68 0010a0e1
    lsl      r0, r2, #0x10            @ 020BEC6C 0208a0e1
    asr      r0, r0, #0x10            @ 020BEC70 4008a0e1
    str      r0, [sp]                 @ 020BEC74 00008de5
    ldr      r0, [r7, #0x24]          @ 020BEC78 240097e5
    ldr      r2, [r7, #0x20]          @ 020BEC7C 202097e5
    sub      r0, r0, #1               @ 020BEC80 010040e2
    lsl      r2, r2, #0x10            @ 020BEC84 0228a0e1
    lsl      r3, r0, #0x10            @ 020BEC88 0038a0e1
    ldr      ip, [r7, #0x8c]          @ 020BEC8C 8cc097e5
    asr      r2, r2, #0x10            @ 020BEC90 4228a0e1
    ldr      r0, [ip, r5, lsl #2]     @ 020BEC94 05019ce7
    asr      r3, r3, #0x10            @ 020BEC98 4338a0e1
    bl       sub_020B8320             @ 020BEC9C 9fe5ffeb
    ldr      r0, [r7, #0x8c]          @ 020BECA0 8c0097e5
    ldr      r0, [r0, r5, lsl #2]     @ 020BECA4 050190e7
    bl       sub_020892D0             @ 020BECA8 8829ffeb
    add      r0, r5, #1               @ 020BECAC 010085e2
    lsl      r0, r0, #0x10            @ 020BECB0 0008a0e1
    asr      r5, r0, #0x10            @ 020BECB4 4058a0e1
    cmp      r5, #3                   @ 020BECB8 030055e3
    blt      sub_020BEC5C             @ 020BECBC e6ffffba
    mov      r0, r7                   @ 020BECC0 0700a0e1
    mov      r1, #3                   @ 020BECC4 0310a0e3
    mov      r2, #7                   @ 020BECC8 0720a0e3
    bl       sub_020C83D8             @ 020BECCC c12500eb
    mov      r0, r7                   @ 020BECD0 0700a0e1
    mov      r1, r4                   @ 020BECD4 0410a0e1
    bl       sub_020C6B4C             @ 020BECD8 9b1f00eb
    mov      r0, r4                   @ 020BECDC 0400a0e1
    bl       thunk_020CA270           @ 020BECE0 622d00eb
    mov      r5, #1                   @ 020BECE4 0150a0e3
    mov      r1, r0                   @ 020BECE8 0010a0e1
    mov      r0, r7                   @ 020BECEC 0700a0e1
    mov      r2, r5                   @ 020BECF0 0520a0e1
    bl       sub_020C6D20             @ 020BECF4 092000eb
    bl       msg_alloc_slot           @ 020BECF8 329bffeb
    ldr      r2, [r7, #0x8c]          @ 020BECFC 8c2097e5
    mov      r1, r4                   @ 020BED00 0410a0e1
    str      r0, [r2, #0x18c]         @ 020BED04 8c0182e5
    ldr      r0, [r7, #0x8c]          @ 020BED08 8c0097e5
    ldr      r0, [r0, #0x18c]         @ 020BED0C 8c0190e5
    bl       msg_setup_pack4          @ 020BED10 0f1e01eb
    mov      r0, r7                   @ 020BED14 0700a0e1
    mov      r1, r5                   @ 020BED18 0510a0e1
    bl       format_020C80DC          @ 020BED1C ee2400eb
    mov      r0, r4                   @ 020BED20 0400a0e1
    bl       sub_020CA280             @ 020BED24 552d00eb
    mov      r2, r0                   @ 020BED28 0020a0e1
    mov      r0, r7                   @ 020BED2C 0700a0e1
    mov      r1, r5                   @ 020BED30 0510a0e1
    bl       sub_020C8144             @ 020BED34 022500eb
    ldr      r2, [r7, #0x8c]          @ 020BED38 8c2097e5
    sub      r3, r5, #2               @ 020BED3C 023045e2
    ldr      r5, [r2, #8]             @ 020BED40 085092e5
    mov      r1, r4                   @ 020BED44 0410a0e1
    str      r3, [sp]                 @ 020BED48 00308de5
    str      r0, [sp, #4]             @ 020BED4C 04008de5
    mov      r2, r4                   @ 020BED50 0420a0e1
    mov      r0, r5                   @ 020BED54 0500a0e1
    mov      r3, r4                   @ 020BED58 0430a0e1
    bl       sub_0208927C             @ 020BED5C 4629ffeb
    mov      r0, r5                   @ 020BED60 0500a0e1
    bl       sub_020892A4             @ 020BED64 4e29ffeb
    ldr      r3, [r7, #0x8c]          @ 020BED68 8c3097e5
    mov      r1, r6                   @ 020BED6C 0610a0e1
    str      r4, [sp]                 @ 020BED70 00408de5
    ldr      r2, [r3, #0x1cc]         @ 020BED74 cc2193e5
    add      r3, r3, #0x200           @ 020BED78 023c83e2
    ldrsh    r3, [r3, #0x1a]          @ 020BED7C fa31d3e1
    mov      r0, r7                   @ 020BED80 0700a0e1
    bl       sub_020BEE7C             @ 020BED84 3c0000eb
    add      sp, sp, #8               @ 020BED88 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020BED8C f081bde8
    .word    0xE59FC000          @ 020BED90
    .word    0xE12FFF1C          @ 020BED94
    .word    0x02079140          @ 020BED98 | func pointer -> task_get_current

@ ======================================================================
@ sub_020BED9C  [arm]  addr=0x020BED9C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BED9C:
    .arm
    push     {r3, r4, r5, lr}         @ 020BED9C 38402de9
    bl       task_get_current         @ 020BEDA0 e6e8feeb
    mov      r5, r0                   @ 020BEDA4 0050a0e1
    mov      r4, #0                   @ 020BEDA8 0040a0e3

@ ======================================================================
@ sub_020BEDAC  [arm]  addr=0x020BEDAC size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BEDAC, resource_ref_release, sub_020C6B4C, msg_free_slot, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEDAC:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020BEDAC 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BEDB0 040190e7
    bl       sub_020B8308             @ 020BEDB4 53e5ffeb
    add      r0, r4, #1               @ 020BEDB8 010084e2
    lsl      r0, r0, #0x10            @ 020BEDBC 0008a0e1
    asr      r4, r0, #0x10            @ 020BEDC0 4048a0e1
    cmp      r4, #3                   @ 020BEDC4 030054e3
    blt      sub_020BEDAC             @ 020BEDC8 f7ffffba
    mov      r0, #0                   @ 020BEDCC 0000a0e3
    bl       resource_ref_release     @ 020BEDD0 f327ffeb
    mov      r0, #3                   @ 020BEDD4 0300a0e3
    bl       resource_ref_release     @ 020BEDD8 f127ffeb
    mov      r4, #1                   @ 020BEDDC 0140a0e3
    mov      r0, r5                   @ 020BEDE0 0500a0e1
    mov      r1, r4                   @ 020BEDE4 0410a0e1
    bl       sub_020C6B4C             @ 020BEDE8 571f00eb
    ldr      r0, [r5, #0x8c]          @ 020BEDEC 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020BEDF0 8c0190e5
    bl       msg_free_slot            @ 020BEDF4 fd1d01eb
    mov      r0, r5                   @ 020BEDF8 0500a0e1
    mov      r1, r4                   @ 020BEDFC 0410a0e1
    bl       sub_020C7EFC             @ 020BEE00 3d2400eb
    mov      r0, r5                   @ 020BEE04 0500a0e1
    mov      r1, r4                   @ 020BEE08 0410a0e1
    bl       sub_020C812C             @ 020BEE0C c62400eb
    pop      {r3, r4, r5, pc}         @ 020BEE10 3880bde8
    .word    0xE92D000F          @ 020BEE14

@ ======================================================================
@ sub_020BEE18  [arm]  addr=0x020BEE18 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BEE7C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BEE18:
    .arm
    push     {r3, lr}                 @ 020BEE18 08402de9
    ldr      r1, [sp, #0xc]           @ 020BEE1C 0c109de5
    cmp      r1, #0xb                 @ 020BEE20 0b0051e3
    popne    {r3, lr}                 @ 020BEE24 0840bd18
    addne    sp, sp, #0x10            @ 020BEE28 10d08d12
    bxne     lr                       @ 020BEE2C 1eff2f11
    ldr      r1, [r0, #0x40]          @ 020BEE30 401090e5
    ldrh     r1, [r1]                 @ 020BEE34 b010d1e1
    tst      r1, #0x100               @ 020BEE38 010c11e3
    bne      loc_020BEE48             @ 020BEE3C 0100001a
    tst      r1, #4                   @ 020BEE40 040011e3
    beq      loc_020BEE50             @ 020BEE44 0100000a
loc_020BEE48:
    mov      r1, #1                   @ 020BEE48 0110a0e3
    b        loc_020BEE54             @ 020BEE4C 000000ea
loc_020BEE50:
    mov      r1, #0                   @ 020BEE50 0010a0e3
loc_020BEE54:
    ldrsh    r2, [sp, #0x14]          @ 020BEE54 f421dde1
    ldr      ip, [r0, #0x8c]          @ 020BEE58 8cc090e5
    str      r2, [sp]                 @ 020BEE5C 00208de5
    add      r2, ip, #0x200           @ 020BEE60 022c8ce2
    ldrsh    r3, [r2, #0x1a]          @ 020BEE64 fa31d2e1
    ldr      r2, [ip, #0x1cc]         @ 020BEE68 cc219ce5
    bl       sub_020BEE7C             @ 020BEE6C 020000eb
    pop      {r3, lr}                 @ 020BEE70 0840bde8
    add      sp, sp, #0x10            @ 020BEE74 10d08de2
    bx       lr                       @ 020BEE78 1eff2fe1

@ ======================================================================
@ sub_020BEE7C  [arm]  addr=0x020BEE7C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020BEE7C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BEE7C f0472de9
    sub      sp, sp, #8               @ 020BEE80 08d04de2
    mov      sb, r0                   @ 020BEE84 0090a0e1
    mov      r8, r3                   @ 020BEE88 0380a0e1
    cmp      r1, #0                   @ 020BEE8C 000051e3
    bne      loc_020BEEA8             @ 020BEE90 0400001a
    cmp      r2, #0                   @ 020BEE94 000052e3
    addeq    sp, sp, #8               @ 020BEE98 08d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BEE9C f087bd08
    ldrsh    r8, [r2, #0xc]           @ 020BEEA0 fc80d2e1
    b        loc_020BEEB4             @ 020BEEA4 020000ea
loc_020BEEA8:
    cmn      r8, #1                   @ 020BEEA8 010078e3
    addeq    sp, sp, #8               @ 020BEEAC 08d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BEEB0 f087bd08
loc_020BEEB4:
    mov      r6, #0                   @ 020BEEB4 0060a0e3
    ldr      r7, [pc, #0x78]          @ 020BEEB8 78709fe5 | ptr 0x0215AAA4
    mvn      r5, #0                   @ 020BEEBC 0050e0e3
    mov      r4, r6                   @ 020BEEC0 0640a0e1

@ ======================================================================
@ sub_020BEEC4  [arm]  addr=0x020BEEC4 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_0208927C, sub_020892A4, sub_020BEEC4, sub_020BEF3C, sub_020BF004
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEEC4:
    .arm
    ldr      r0, [sb, #0x8c]          @ 020BEEC4 8c0099e5
    ldr      r0, [r0, r6, lsl #2]     @ 020BEEC8 060190e7
    bl       sub_020892D0             @ 020BEECC ff28ffeb
    ldr      r0, [sb, #0x8c]          @ 020BEED0 8c0099e5
    mov      r1, r4                   @ 020BEED4 0410a0e1
    ldr      sl, [r0, r6, lsl #2]     @ 020BEED8 06a190e7
    mov      r2, r4                   @ 020BEEDC 0420a0e1
    mov      r0, sl                   @ 020BEEE0 0a00a0e1
    mov      r3, r4                   @ 020BEEE4 0430a0e1
    stm      sp, {r5, r7}             @ 020BEEE8 a0008de8
    bl       sub_0208927C             @ 020BEEEC e228ffeb
    mov      r0, sl                   @ 020BEEF0 0a00a0e1
    bl       sub_020892A4             @ 020BEEF4 ea28ffeb
    add      r0, r6, #1               @ 020BEEF8 010086e2
    lsl      r0, r0, #0x10            @ 020BEEFC 0008a0e1
    asr      r6, r0, #0x10            @ 020BEF00 4068a0e1
    cmp      r6, #2                   @ 020BEF04 020056e3
    blt      sub_020BEEC4             @ 020BEF08 edffffba
    ldrsh    r2, [sp, #0x28]          @ 020BEF0C f822dde1
    mov      r0, sb                   @ 020BEF10 0900a0e1
    mov      r1, r8                   @ 020BEF14 0810a0e1
    cmp      r2, #4                   @ 020BEF18 040052e3
    bge      loc_020BEF2C             @ 020BEF1C 020000aa
    bl       sub_020BEF3C             @ 020BEF20 050000eb
    add      sp, sp, #8               @ 020BEF24 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BEF28 f087bde8
loc_020BEF2C:
    bl       sub_020BF004             @ 020BEF2C 340000eb
    add      sp, sp, #8               @ 020BEF30 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020BEF34 f087bde8
    .word    0x0215AAA4          @ 020BEF38

@ ======================================================================
@ sub_020BEF3C  [arm]  addr=0x020BEF3C size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020AC878, sub_02106474, sub_0208927C, sub_020892A4, format_0210659C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BEF3C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020BEF3C f0412de9
    sub      sp, sp, #8               @ 020BEF40 08d04de2
    mov      r4, r0                   @ 020BEF44 0040a0e1
    mov      r0, r1                   @ 020BEF48 0100a0e1
    mov      r5, r2                   @ 020BEF4C 0250a0e1
    bl       species_get_info         @ 020BEF50 20b6ffeb
    ldr      r0, [r0]                 @ 020BEF54 000090e5
    mvn      r6, #0                   @ 020BEF58 0060e0e3
    add      r0, r0, r5, lsl #1       @ 020BEF5C 850080e0
    ldrsh    r0, [r0, #0x16]          @ 020BEF60 f601d0e1
    cmp      r0, r6                   @ 020BEF64 060050e1
    addeq    sp, sp, #8               @ 020BEF68 08d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 020BEF6C f081bd08
    bl       sub_020AC878             @ 020BEF70 40b6ffeb
    movs     r7, r0                   @ 020BEF74 0070b0e1
    addeq    sp, sp, #8               @ 020BEF78 08d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 020BEF7C f081bd08
    ldr      r0, [r7]                 @ 020BEF80 000097e5
    ldrsh    r0, [r0, #6]             @ 020BEF84 f600d0e1
    bl       sub_02106474             @ 020BEF88 391d01eb
    ldr      r1, [r4, #0x8c]          @ 020BEF8C 8c1094e5
    mov      r5, #0                   @ 020BEF90 0050a0e3
    ldr      r8, [r1]                 @ 020BEF94 008091e5
    mov      r1, r5                   @ 020BEF98 0510a0e1
    str      r6, [sp]                 @ 020BEF9C 00608de5
    str      r0, [sp, #4]             @ 020BEFA0 04008de5
    mov      r0, r8                   @ 020BEFA4 0800a0e1
    mov      r2, r5                   @ 020BEFA8 0520a0e1
    mov      r3, r5                   @ 020BEFAC 0530a0e1
    bl       sub_0208927C             @ 020BEFB0 b128ffeb
    mov      r0, r8                   @ 020BEFB4 0800a0e1
    bl       sub_020892A4             @ 020BEFB8 b928ffeb
    ldr      r0, [r7]                 @ 020BEFBC 000097e5
    ldr      r2, [r4, #0x8c]          @ 020BEFC0 8c2094e5
    ldrsh    r1, [r0, #8]             @ 020BEFC4 f810d0e1
    ldr      r0, [r2, #0x18c]         @ 020BEFC8 8c0192e5
    bl       format_0210659C          @ 020BEFCC 721d01eb
    ldr      r2, [r4, #0x8c]          @ 020BEFD0 8c2094e5
    mov      r1, r5                   @ 020BEFD4 0510a0e1
    ldr      r4, [r2, #4]             @ 020BEFD8 044092e5
    mov      r2, r5                   @ 020BEFDC 0520a0e1
    str      r6, [sp]                 @ 020BEFE0 00608de5
    mov      r3, r5                   @ 020BEFE4 0530a0e1
    str      r0, [sp, #4]             @ 020BEFE8 04008de5
    mov      r0, r4                   @ 020BEFEC 0400a0e1
    bl       sub_0208927C             @ 020BEFF0 a128ffeb
    mov      r0, r4                   @ 020BEFF4 0400a0e1
    bl       sub_020892A4             @ 020BEFF8 a928ffeb
    add      sp, sp, #8               @ 020BEFFC 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020BF000 f081bde8

@ ======================================================================
@ sub_020BF004  [arm]  addr=0x020BF004 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF004:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020BF004 f8412de9
    sub      sp, sp, #0x24            @ 020BF008 24d04de2
    mov      r7, r0                   @ 020BF00C 0070a0e1
    mov      r0, r1                   @ 020BF010 0100a0e1
    mov      r4, r2                   @ 020BF014 0240a0e1

@ ======================================================================
@ sub_020BF018  [thumb]  addr=0x020BF018 size=0x174  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BF018:
    .thumb
    push     {r1, r2, r3, r5, r6, r7, lr} @ 020BF018 eeb5
    .hword   0xEBFF              @ 020BF01A
    .word    0xE1A06000          @ 020BF01C
    .word    0xE3540004          @ 020BF020
    .word    0xE5960000          @ 020BF024
    .word    0x1A000026          @ 020BF028
    .word    0xE1D001F4          @ 020BF02C
    .word    0xEBFFB610          @ 020BF030
    .word    0xE1B06000          @ 020BF034
    .word    0x028DD024          @ 020BF038
    .word    0x08BD81F8          @ 020BF03C
    .word    0xE5960000          @ 020BF040
    .word    0xE1D000F6          @ 020BF044
    .word    0xEB011D09          @ 020BF048
    .word    0xE597108C          @ 020BF04C
    .word    0xE3A04000          @ 020BF050
    .word    0xE5918000          @ 020BF054
    .word    0xE3E05000          @ 020BF058
    .word    0xE58D5000          @ 020BF05C
    .word    0xE58D0004          @ 020BF060
    .word    0xE1A00008          @ 020BF064
    .word    0xE1A01004          @ 020BF068
    .word    0xE1A02004          @ 020BF06C
    .word    0xE1A03004          @ 020BF070
    .word    0xEBFF2880          @ 020BF074
    .word    0xE1A00008          @ 020BF078
    .word    0xEBFF2888          @ 020BF07C
    .word    0xE5960000          @ 020BF080
    .word    0xE597208C          @ 020BF084
    .word    0xE1D010F8          @ 020BF088
    .word    0xE592018C          @ 020BF08C
    .word    0xEB011D41          @ 020BF090
    .word    0xE597208C          @ 020BF094
    .word    0xE1A01004          @ 020BF098
    .word    0xE5926004          @ 020BF09C
    .word    0xE1A02004          @ 020BF0A0
    .word    0xE58D5000          @ 020BF0A4
    .word    0xE58D0004          @ 020BF0A8
    .word    0xE1A03004          @ 020BF0AC
    .word    0xE1A00006          @ 020BF0B0
    .word    0xEBFF2870          @ 020BF0B4
    .word    0xE1A00006          @ 020BF0B8
    .word    0xEBFF2878          @ 020BF0BC
    .word    0xE28DD024          @ 020BF0C0
    .word    0xE8BD81F8          @ 020BF0C4
    .word    0xE1D011B2          @ 020BF0C8
    .word    0xE3A05006          @ 020BF0CC
    .word    0xE28D2008          @ 020BF0D0
    .word    0xE1A01C01          @ 020BF0D4
    .word    0xE1A00005          @ 020BF0D8
    .word    0xE1A01DA1          @ 020BF0DC
    .word    0xEB001F52          @ 020BF0E0
    .word    0xE2451007          @ 020BF0E4
    .word    0xE1500001          @ 020BF0E8
    .word    0x028DD024          @ 020BF0EC
    .word    0x08BD81F8          @ 020BF0F0
    .word    0xE1DD01B8          @ 020BF0F4
    .word    0xEB011CDD          @ 020BF0F8
    .word    0xE597108C          @ 020BF0FC
    .word    0xE3A04000          @ 020BF100
    .word    0xE5918000          @ 020BF104
    .word    0xE2455007          @ 020BF108
    .word    0xE58D5000          @ 020BF10C
    .word    0xE58D0004          @ 020BF110
    .word    0xE1A00008          @ 020BF114
    .word    0xE1A01004          @ 020BF118
    .word    0xE1A02004          @ 020BF11C
    .word    0xE1A03004          @ 020BF120
    .word    0xEBFF2854          @ 020BF124
    .word    0xE1A00008          @ 020BF128
    .word    0xEBFF285C          @ 020BF12C
    .word    0xE5960000          @ 020BF130
    .word    0xE1D001B2          @ 020BF134
    .word    0xE1A00C00          @ 020BF138
    .word    0xE1B00DA0          @ 020BF13C
    .word    0x028DD024          @ 020BF140
    .word    0x08BD81F8          @ 020BF144
    .word    0xE1DD21BA          @ 020BF148
    .word    0xE1A00007          @ 020BF14C
    .word    0xE3A01001          @ 020BF150
    .word    0xEB0023FA          @ 020BF154
    .word    0xE597208C          @ 020BF158
    .word    0xE1A01004          @ 020BF15C
    .word    0xE5926004          @ 020BF160
    .word    0xE1A02004          @ 020BF164
    .word    0xE58D5000          @ 020BF168
    .word    0xE58D0004          @ 020BF16C
    .word    0xE1A00006          @ 020BF170
    .word    0xE1A03004          @ 020BF174
    .word    0xEBFF283F          @ 020BF178
    .word    0xE1A00006          @ 020BF17C
    .word    0xEBFF2847          @ 020BF180
    .word    0xE28DD024          @ 020BF184
    .word    0xE8BD81F8          @ 020BF188

@ ======================================================================
@ sub_020BF18C  [arm]  addr=0x020BF18C size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA25C, sub_020C7E50
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BF18C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020BF18C f8432de9
    sub      sp, sp, #8               @ 020BF190 08d04de2
    mov      r7, r0                   @ 020BF194 0070a0e1
    ldr      r0, [r7, #0x8c]          @ 020BF198 8c0097e5
    mov      r6, #0                   @ 020BF19C 0060a0e3
    add      r0, r0, #0x100           @ 020BF1A0 010c80e2
    strh     r6, [r0, #0xe8]          @ 020BF1A4 b86ec0e1
    ldr      r0, [r7, #0x8c]          @ 020BF1A8 8c0097e5
    mov      r3, #0x31                @ 020BF1AC 3130a0e3
    add      r0, r0, #0x100           @ 020BF1B0 010c80e2
    strh     r6, [r0, #0xea]          @ 020BF1B4 ba6ec0e1
    ldr      r0, [r7, #0x8c]          @ 020BF1B8 8c0097e5
    mov      r1, r6                   @ 020BF1BC 0610a0e1
    add      r0, r0, #0x200           @ 020BF1C0 020c80e2
    strh     r3, [r0, #0x1c]          @ 020BF1C4 bc31c0e1
    ldr      r0, [r7, #0x40]          @ 020BF1C8 400097e5
    ldrh     r0, [r0]                 @ 020BF1CC b000d0e1
    tst      r0, #0x100               @ 020BF1D0 010c10e3
    bne      loc_020BF1E0             @ 020BF1D4 0100001a
    tst      r0, #4                   @ 020BF1D8 040010e3
    beq      loc_020BF200             @ 020BF1DC 0700000a
loc_020BF1E0:
    ldr      r0, [r7, #0x8c]          @ 020BF1E0 8c0097e5
    mov      r6, #1                   @ 020BF1E4 0160a0e3
    str      r1, [r0, #0x1cc]         @ 020BF1E8 cc1180e5
    ldr      r1, [r7, #0x48]          @ 020BF1EC 481097e5
    ldr      r0, [r7, #0x8c]          @ 020BF1F0 8c0097e5
    ldrsh    r1, [r1]                 @ 020BF1F4 f010d1e1
    add      r0, r0, #0x200           @ 020BF1F8 020c80e2
    b        loc_020BF250             @ 020BF1FC 130000ea
loc_020BF200:
    tst      r0, #0x10                @ 020BF200 100010e3
    bne      loc_020BF210             @ 020BF204 0100001a
    tst      r0, #0x20                @ 020BF208 200010e3
    beq      loc_020BF22C             @ 020BF20C 0600000a
loc_020BF210:
    ldr      r1, [r7, #0x5c]          @ 020BF210 5c1097e5
    ldr      r0, [r7, #0x8c]          @ 020BF214 8c0097e5
    mov      r6, #0                   @ 020BF218 0060a0e3
    str      r1, [r0, #0x1cc]         @ 020BF21C cc1180e5
    ldr      r0, [r7, #0x8c]          @ 020BF220 8c0097e5
    sub      r1, r6, #1               @ 020BF224 011046e2
    b        loc_020BF24C             @ 020BF228 070000ea
loc_020BF22C:
    ldr      r1, [r7, #0x44]          @ 020BF22C 441097e5
    ldr      r0, [r7, #0x8c]          @ 020BF230 8c0097e5
    ldrsh    r2, [r1]                 @ 020BF234 f020d1e1
    sub      r1, r3, #0x32            @ 020BF238 321043e2
    add      r2, r7, r2, lsl #2       @ 020BF23C 022187e0
    ldr      r2, [r2, #0x74]          @ 020BF240 742092e5
    str      r2, [r0, #0x1cc]         @ 020BF244 cc2180e5
    ldr      r0, [r7, #0x8c]          @ 020BF248 8c0097e5
loc_020BF24C:
    add      r0, r0, #0x200           @ 020BF24C 020c80e2
loc_020BF250:
    strh     r1, [r0, #0x1a]          @ 020BF250 ba11c0e1
    mov      r5, #0                   @ 020BF254 0050a0e3
    mov      r0, r5                   @ 020BF258 0500a0e1
    bl       sub_020CA25C             @ 020BF25C fe2b00eb
    mov      r1, r0                   @ 020BF260 0010a0e1
    mov      r0, r7                   @ 020BF264 0700a0e1
    mov      r2, #1                   @ 020BF268 0120a0e3
    bl       sub_020C7E50             @ 020BF26C f72200eb
    mvn      r4, #0                   @ 020BF270 0040e0e3

@ ======================================================================
@ sub_020BF274  [arm]  addr=0x020BF274 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA2A4, sub_020B802C, sub_020BF274, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF274:
    .arm
    add      r0, r5, #1               @ 020BF274 010085e2
    bl       sub_020CA2A4             @ 020BF278 092c00eb
    str      r4, [sp]                 @ 020BF27C 00408de5
    str      r4, [sp, #4]             @ 020BF280 04408de5
    ldr      r1, [r7, #0x20]          @ 020BF284 201097e5
    ldr      r2, [r7, #0x24]          @ 020BF288 242097e5
    ldr      r3, [r7, #0x28]          @ 020BF28C 283097e5
    lsl      r1, r1, #0x10            @ 020BF290 0118a0e1
    lsl      r2, r2, #0x10            @ 020BF294 0228a0e1
    lsl      r3, r3, #0x10            @ 020BF298 0338a0e1
    asr      r1, r1, #0x10            @ 020BF29C 4118a0e1
    asr      r2, r2, #0x10            @ 020BF2A0 4228a0e1
    asr      r3, r3, #0x10            @ 020BF2A4 4338a0e1
    bl       sub_020B802C             @ 020BF2A8 5fe3ffeb
    add      r0, r5, #1               @ 020BF2AC 010085e2
    lsl      r0, r0, #0x10            @ 020BF2B0 0008a0e1
    asr      r5, r0, #0x10            @ 020BF2B4 4058a0e1
    cmp      r5, #2                   @ 020BF2B8 020055e3
    blt      sub_020BF274             @ 020BF2BC ecffffba
    mov      r4, #0                   @ 020BF2C0 0040a0e3
    mov      r0, r4                   @ 020BF2C4 0400a0e1
    bl       resource_ref_acquire     @ 020BF2C8 9726ffeb
    mov      r0, #3                   @ 020BF2CC 0300a0e3
    bl       resource_ref_acquire     @ 020BF2D0 9526ffeb

@ ======================================================================
@ sub_020BF2D4  [arm]  addr=0x020BF2D4 size=0x1D4  category=unknown
@   - Contains a loop
@   - Calls: thunk_020CA294, sub_020B8320, sub_020892D0, sub_020BF2D4, sub_020C83D8, sub_020C6B4C, thunk_020CA270, sub_020C6D20 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF2D4:
    .arm
    mov      r0, r4                   @ 020BF2D4 0400a0e1
    bl       thunk_020CA294           @ 020BF2D8 ed2b00eb
    ldr      r2, [r7, #0x28]          @ 020BF2DC 282097e5
    mov      r1, r0                   @ 020BF2E0 0010a0e1
    lsl      r0, r2, #0x10            @ 020BF2E4 0208a0e1
    asr      r0, r0, #0x10            @ 020BF2E8 4008a0e1
    str      r0, [sp]                 @ 020BF2EC 00008de5
    ldr      r0, [r7, #0x24]          @ 020BF2F0 240097e5
    ldr      r5, [r7, #0x8c]          @ 020BF2F4 8c5097e5
    ldr      r2, [r7, #0x20]          @ 020BF2F8 202097e5
    sub      r0, r0, #1               @ 020BF2FC 010040e2
    lsl      r2, r2, #0x10            @ 020BF300 0228a0e1
    lsl      r3, r0, #0x10            @ 020BF304 0038a0e1
    ldr      r0, [r5, r4, lsl #2]     @ 020BF308 040195e7
    asr      r2, r2, #0x10            @ 020BF30C 4228a0e1
    asr      r3, r3, #0x10            @ 020BF310 4338a0e1
    bl       sub_020B8320             @ 020BF314 01e4ffeb
    ldr      r0, [r7, #0x8c]          @ 020BF318 8c0097e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BF31C 040190e7
    bl       sub_020892D0             @ 020BF320 ea27ffeb
    add      r0, r4, #1               @ 020BF324 010084e2
    lsl      r0, r0, #0x10            @ 020BF328 0008a0e1
    asr      r4, r0, #0x10            @ 020BF32C 4048a0e1
    cmp      r4, #3                   @ 020BF330 030054e3
    blt      sub_020BF2D4             @ 020BF334 e6ffffba
    mov      r0, r7                   @ 020BF338 0700a0e1
    mov      r1, #3                   @ 020BF33C 0310a0e3
    mov      r2, #7                   @ 020BF340 0720a0e3
    bl       sub_020C83D8             @ 020BF344 232400eb
    mov      r5, #0                   @ 020BF348 0050a0e3
    mov      r0, r7                   @ 020BF34C 0700a0e1
    mov      r1, r5                   @ 020BF350 0510a0e1
    bl       sub_020C6B4C             @ 020BF354 fc1d00eb
    mov      r4, #1                   @ 020BF358 0140a0e3
    mov      r0, r4                   @ 020BF35C 0400a0e1
    bl       thunk_020CA270           @ 020BF360 c22b00eb
    mov      r1, r0                   @ 020BF364 0010a0e1
    mov      r0, r7                   @ 020BF368 0700a0e1
    mov      r2, r4                   @ 020BF36C 0420a0e1
    bl       sub_020C6D20             @ 020BF370 6a1e00eb
    mov      r0, r7                   @ 020BF374 0700a0e1
    mov      r1, r4                   @ 020BF378 0410a0e1
    bl       format_020C80DC          @ 020BF37C 562300eb
    mov      r8, #0xa                 @ 020BF380 0a80a0e3
    mov      r0, r8                   @ 020BF384 0800a0e1
    bl       sub_020CA280             @ 020BF388 bc2b00eb
    mov      r2, r0                   @ 020BF38C 0020a0e1
    mov      r0, r7                   @ 020BF390 0700a0e1
    mov      r1, r4                   @ 020BF394 0410a0e1
    bl       sub_020C8144             @ 020BF398 692300eb
    sub      r8, r8, #0xb             @ 020BF39C 0b8048e2
    ldr      r2, [r7, #0x8c]          @ 020BF3A0 8c2097e5
    mov      r1, r5                   @ 020BF3A4 0510a0e1
    ldr      sb, [r2]                 @ 020BF3A8 009092e5
    mov      r2, #0x48                @ 020BF3AC 4820a0e3
    str      r8, [sp]                 @ 020BF3B0 00808de5
    str      r0, [sp, #4]             @ 020BF3B4 04008de5
    mov      r0, sb                   @ 020BF3B8 0900a0e1
    mov      r3, r5                   @ 020BF3BC 0530a0e1
    bl       sub_0208927C             @ 020BF3C0 ad27ffeb
    mov      r0, sb                   @ 020BF3C4 0900a0e1
    bl       sub_020892A4             @ 020BF3C8 b527ffeb
    mov      r0, #0xc                 @ 020BF3CC 0c00a0e3
    bl       sub_020CA280             @ 020BF3D0 aa2b00eb
    mov      r2, r0                   @ 020BF3D4 0020a0e1
    mov      r0, r7                   @ 020BF3D8 0700a0e1
    mov      r1, r4                   @ 020BF3DC 0410a0e1
    bl       sub_020C8144             @ 020BF3E0 572300eb
    ldr      r2, [r7, #0x8c]          @ 020BF3E4 8c2097e5
    mov      r1, r5                   @ 020BF3E8 0510a0e1
    ldr      sb, [r2]                 @ 020BF3EC 009092e5
    mov      r2, #0x60                @ 020BF3F0 6020a0e3
    str      r8, [sp]                 @ 020BF3F4 00808de5
    str      r0, [sp, #4]             @ 020BF3F8 04008de5
    mov      r0, sb                   @ 020BF3FC 0900a0e1
    mov      r3, r5                   @ 020BF400 0530a0e1
    bl       sub_0208927C             @ 020BF404 9c27ffeb
    mov      r0, sb                   @ 020BF408 0900a0e1
    bl       sub_020892A4             @ 020BF40C a427ffeb
    mov      r0, #0xe                 @ 020BF410 0e00a0e3
    bl       sub_020CA280             @ 020BF414 992b00eb
    mov      r2, r0                   @ 020BF418 0020a0e1
    mov      r0, r7                   @ 020BF41C 0700a0e1
    mov      r1, r4                   @ 020BF420 0410a0e1
    bl       sub_020C8144             @ 020BF424 462300eb
    ldr      r2, [r7, #0x8c]          @ 020BF428 8c2097e5
    mov      r1, r5                   @ 020BF42C 0510a0e1
    ldr      sb, [r2, #8]             @ 020BF430 089092e5
    mov      r2, r5                   @ 020BF434 0520a0e1
    str      r8, [sp]                 @ 020BF438 00808de5
    str      r0, [sp, #4]             @ 020BF43C 04008de5
    mov      r0, sb                   @ 020BF440 0900a0e1
    mov      r3, r5                   @ 020BF444 0530a0e1
    bl       sub_0208927C             @ 020BF448 8b27ffeb
    mov      r0, sb                   @ 020BF44C 0900a0e1
    bl       sub_020892A4             @ 020BF450 9327ffeb
    mov      r0, r4                   @ 020BF454 0400a0e1
    ldr      r3, [r7, #0x8c]          @ 020BF458 8c3097e5
    mov      r1, r6                   @ 020BF45C 0610a0e1
    ldr      r2, [r3, #0x1cc]         @ 020BF460 cc2193e5
    add      r3, r3, #0x200           @ 020BF464 023c83e2
    ldrsh    r3, [r3, #0x1a]          @ 020BF468 fa31d3e1
    bl       sub_020C7D3C             @ 020BF46C 322200eb
    cmp      r0, #0                   @ 020BF470 000050e3
    ble      sub_020BF4A8             @ 020BF474 0b0000da
loc_020BF478:
    ldr      r2, [r7, #0x8c]          @ 020BF478 8c2097e5
    lsl      r1, r4, r5               @ 020BF47C 1415a0e1
    add      r2, r2, #0x200           @ 020BF480 022c82e2
    ldrsh    ip, [r2, #0x1c]          @ 020BF484 fcc1d2e1
    lsl      r1, r1, #0x10            @ 020BF488 0118a0e1
    add      r3, r5, #1               @ 020BF48C 013085e2
    lsl      r3, r3, #0x10            @ 020BF490 0338a0e1
    orr      r1, ip, r1, asr #16      @ 020BF494 41188ce1
    strh     r1, [r2, #0x1c]          @ 020BF498 bc11c2e1
    cmp      r0, r3, asr #16          @ 020BF49C 430850e1
    asr      r5, r3, #0x10            @ 020BF4A0 4358a0e1
    bgt      loc_020BF478             @ 020BF4A4 f3ffffca

@ ======================================================================
@ sub_020BF4A8  [arm]  addr=0x020BF4A8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BF548
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF4A8:
    .arm
    ldr      r2, [r7, #0x8c]          @ 020BF4A8 8c2097e5
    mov      r0, r7                   @ 020BF4AC 0700a0e1
    add      r1, r2, #0x200           @ 020BF4B0 021c82e2
    ldrsh    r3, [r1, #0x1a]          @ 020BF4B4 fa31d1e1
    ldr      r2, [r2, #0x1cc]         @ 020BF4B8 cc2192e5
    mov      r1, r6                   @ 020BF4BC 0610a0e1
    bl       sub_020BF548             @ 020BF4C0 200000eb
    add      sp, sp, #8               @ 020BF4C4 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BF4C8 f883bde8

@ ======================================================================
@ sub_020BF4CC  [arm]  addr=0x020BF4CC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020BF6F8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BF4CC:
    .arm
    push     {r3, lr}                 @ 020BF4CC 08402de9
    bl       task_get_current         @ 020BF4D0 1ae7feeb
    bl       sub_020BF6F8             @ 020BF4D4 870000eb
    pop      {r3, pc}                 @ 020BF4D8 0880bde8

@ ======================================================================
@ sub_020BF4DC  [arm]  addr=0x020BF4DC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BF4DC:
    .arm
    push     {r3, r4, r5, lr}         @ 020BF4DC 38402de9
    bl       task_get_current         @ 020BF4E0 16e7feeb
    mov      r5, r0                   @ 020BF4E4 0050a0e1
    mov      r4, #0                   @ 020BF4E8 0040a0e3

@ ======================================================================
@ sub_020BF4EC  [arm]  addr=0x020BF4EC size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020BF4EC, resource_ref_release, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF4EC:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020BF4EC 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020BF4F0 040190e7
    bl       sub_020B8308             @ 020BF4F4 83e3ffeb
    add      r0, r4, #1               @ 020BF4F8 010084e2
    lsl      r0, r0, #0x10            @ 020BF4FC 0008a0e1
    asr      r4, r0, #0x10            @ 020BF500 4048a0e1
    cmp      r4, #3                   @ 020BF504 030054e3
    blt      sub_020BF4EC             @ 020BF508 f7ffffba
    mov      r0, #0                   @ 020BF50C 0000a0e3
    bl       resource_ref_release     @ 020BF510 2326ffeb
    mov      r0, #3                   @ 020BF514 0300a0e3
    bl       resource_ref_release     @ 020BF518 2126ffeb
    mov      r4, #1                   @ 020BF51C 0140a0e3
    mov      r0, r5                   @ 020BF520 0500a0e1
    mov      r1, r4                   @ 020BF524 0410a0e1
    bl       sub_020C6B4C             @ 020BF528 871d00eb
    mov      r0, r5                   @ 020BF52C 0500a0e1
    mov      r1, r4                   @ 020BF530 0410a0e1
    bl       sub_020C7EFC             @ 020BF534 702200eb
    mov      r0, r5                   @ 020BF538 0500a0e1
    mov      r1, r4                   @ 020BF53C 0410a0e1
    bl       sub_020C812C             @ 020BF540 f92200eb
    pop      {r3, r4, r5, pc}         @ 020BF544 3880bde8

@ ======================================================================
@ sub_020BF548  [arm]  addr=0x020BF548 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF548:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020BF548 f04f2de9
    sub      sp, sp, #0x24            @ 020BF54C 24d04de2
    mov      sl, r0                   @ 020BF550 00a0a0e1
    cmp      r1, #0                   @ 020BF554 000051e3
    bne      loc_020BF56C             @ 020BF558 0300001a
    cmp      r2, #0                   @ 020BF55C 000052e3
    addeq    sp, sp, #0x24            @ 020BF560 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BF564 f08fbd08
    ldrsh    r3, [r2, #0xc]           @ 020BF568 fc30d2e1
loc_020BF56C:
    mov      r0, r3                   @ 020BF56C 0300a0e1
    bl       species_get_info         @ 020BF570 98b4ffeb
    mov      r6, #0                   @ 020BF574 0060a0e3
    mov      r7, r0                   @ 020BF578 0070a0e1
    mvn      r5, #0                   @ 020BF57C 0050e0e3
    mov      r4, r6                   @ 020BF580 0640a0e1
    mov      fp, #1                   @ 020BF584 01b0a0e3

@ ======================================================================
@ sub_020BF588  [arm]  addr=0x020BF588 size=0x170  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC878, sub_02106474, sub_0208927C, sub_020892A4, sub_020CA280, sub_020C8144, sub_020BF588, sub_020C6E30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF588:
    .arm
    ldr      r0, [r7]                 @ 020BF588 000097e5
    add      r0, r0, r6, lsl #1       @ 020BF58C 860080e0
    ldrsh    r0, [r0, #0x16]          @ 020BF590 f601d0e1
    cmp      r0, r5                   @ 020BF594 050050e1
    beq      loc_020BF624             @ 020BF598 2100000a
    bl       sub_020AC878             @ 020BF59C b5b4ffeb
    ldr      r0, [r0]                 @ 020BF5A0 000090e5
    ldrsh    r0, [r0, #6]             @ 020BF5A4 f600d0e1
    bl       sub_02106474             @ 020BF5A8 b11b01eb
    ldr      r1, [sl, #0x8c]          @ 020BF5AC 8c109ae5
    lsl      sb, r6, #4               @ 020BF5B0 0692a0e1
    ldr      r8, [r1, #4]             @ 020BF5B4 048091e5
    mov      r1, r4                   @ 020BF5B8 0410a0e1
    str      r5, [sp]                 @ 020BF5BC 00508de5
    str      r0, [sp, #4]             @ 020BF5C0 04008de5
    mov      r0, r8                   @ 020BF5C4 0800a0e1
    mov      r2, sb                   @ 020BF5C8 0920a0e1
    mov      r3, r4                   @ 020BF5CC 0430a0e1
    bl       sub_0208927C             @ 020BF5D0 2927ffeb
    mov      r0, r8                   @ 020BF5D4 0800a0e1
    bl       sub_020892A4             @ 020BF5D8 3127ffeb
    add      r0, r6, #1               @ 020BF5DC 010086e2
    lsl      r0, r0, #1               @ 020BF5E0 8000a0e1
    bl       sub_020CA280             @ 020BF5E4 252b00eb
    mov      r2, r0                   @ 020BF5E8 0020a0e1
    mov      r0, sl                   @ 020BF5EC 0a00a0e1
    mov      r1, fp                   @ 020BF5F0 0b10a0e1
    bl       sub_020C8144             @ 020BF5F4 d22200eb
    mov      r2, sb                   @ 020BF5F8 0920a0e1
    ldr      r3, [sl, #0x8c]          @ 020BF5FC 8c309ae5
    mov      r1, r4                   @ 020BF600 0410a0e1
    ldr      r8, [r3]                 @ 020BF604 008093e5
    mov      r3, r4                   @ 020BF608 0430a0e1
    str      r5, [sp]                 @ 020BF60C 00508de5
    str      r0, [sp, #4]             @ 020BF610 04008de5
    mov      r0, r8                   @ 020BF614 0800a0e1
    bl       sub_0208927C             @ 020BF618 1727ffeb
    mov      r0, r8                   @ 020BF61C 0800a0e1
    bl       sub_020892A4             @ 020BF620 1f27ffeb
loc_020BF624:
    add      r0, r6, #1               @ 020BF624 010086e2
    lsl      r0, r0, #0x10            @ 020BF628 0008a0e1
    asr      r6, r0, #0x10            @ 020BF62C 4068a0e1
    cmp      r6, #4                   @ 020BF630 040056e3
    blt      sub_020BF588             @ 020BF634 d3ffffba
    ldr      r0, [r7]                 @ 020BF638 000097e5
    ldrsh    r0, [r0, #0x14]          @ 020BF63C f401d0e1
    bl       sub_020AC878             @ 020BF640 8cb4ffeb
    cmp      r0, #0                   @ 020BF644 000050e3
    beq      loc_020BF688             @ 020BF648 0e00000a
    ldr      r0, [r0]                 @ 020BF64C 000090e5
    ldrsh    r0, [r0, #6]             @ 020BF650 f600d0e1
    bl       sub_02106474             @ 020BF654 861b01eb
    ldr      r2, [sl, #0x8c]          @ 020BF658 8c209ae5
    mov      r1, #0                   @ 020BF65C 0010a0e3
    ldr      r4, [r2, #4]             @ 020BF660 044092e5
    mvn      r2, #0                   @ 020BF664 0020e0e3
    str      r2, [sp]                 @ 020BF668 00208de5
    str      r0, [sp, #4]             @ 020BF66C 04008de5
    mov      r0, r4                   @ 020BF670 0400a0e1
    mov      r3, r1                   @ 020BF674 0130a0e1
    mov      r2, #0x48                @ 020BF678 4820a0e3
    bl       sub_0208927C             @ 020BF67C fe26ffeb
    mov      r0, r4                   @ 020BF680 0400a0e1
    bl       sub_020892A4             @ 020BF684 0627ffeb
loc_020BF688:
    ldr      r0, [r7]                 @ 020BF688 000097e5
    mov      r4, #6                   @ 020BF68C 0640a0e3
    ldrh     r1, [r0, #0x12]          @ 020BF690 b211d0e1
    add      r2, sp, #8               @ 020BF694 08208de2
    mov      r0, r4                   @ 020BF698 0400a0e1
    lsl      r1, r1, #0x18            @ 020BF69C 011ca0e1
    lsr      r1, r1, #0x1b            @ 020BF6A0 a11da0e1
    bl       sub_020C6E30             @ 020BF6A4 e11d00eb
    sub      r1, r4, #7               @ 020BF6A8 071044e2
    cmp      r0, r1                   @ 020BF6AC 010050e1
    addeq    sp, sp, #0x24            @ 020BF6B0 24d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BF6B4 f08fbd08
    ldrh     r0, [sp, #0x18]          @ 020BF6B8 b801dde1
    bl       sub_02106474             @ 020BF6BC 6c1b01eb
    ldr      r2, [sl, #0x8c]          @ 020BF6C0 8c209ae5
    mov      r1, #0                   @ 020BF6C4 0010a0e3
    ldr      r5, [r2, #4]             @ 020BF6C8 045092e5
    sub      r2, r4, #7               @ 020BF6CC 072044e2
    str      r2, [sp]                 @ 020BF6D0 00208de5
    str      r0, [sp, #4]             @ 020BF6D4 04008de5
    mov      r0, r5                   @ 020BF6D8 0500a0e1
    mov      r3, r1                   @ 020BF6DC 0130a0e1
    mov      r2, #0x60                @ 020BF6E0 6020a0e3
    bl       sub_0208927C             @ 020BF6E4 e426ffeb
    mov      r0, r5                   @ 020BF6E8 0500a0e1
    bl       sub_020892A4             @ 020BF6EC ec26ffeb
    add      sp, sp, #0x24            @ 020BF6F0 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020BF6F4 f08fbde8

@ ======================================================================
@ sub_020BF6F8  [arm]  addr=0x020BF6F8 size=0x12C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_0207A3F0, thunk_020CA2B8, sub_020B8B0C, sub_020BF90C, sub_020BF824, sub_020BF9E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF6F8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020BF6F8 f8432de9
    sub      sp, sp, #0x18            @ 020BF6FC 18d04de2
    mov      r8, r0                   @ 020BF700 0080a0e1
    ldr      r1, [r8, #0x8c]          @ 020BF704 8c1098e5
    mov      r4, #0                   @ 020BF708 0040a0e3
    ldr      r0, [r1, #0x1d4]         @ 020BF70C d40191e5
    tst      r0, #0x10000000          @ 020BF710 010210e3
    addne    sp, sp, #0x18            @ 020BF714 18d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BF718 f883bd18
    add      r0, r1, #0x100           @ 020BF71C 010c81e2
    ldrsh    r6, [r0, #0xea]          @ 020BF720 fa6ed0e1
    bl       thunk_0207A3C0           @ 020BF724 25ebfeeb
    mov      r5, r0                   @ 020BF728 0050a0e1
    bl       thunk_0207A3F0           @ 020BF72C 2febfeeb
    mov      sb, r0                   @ 020BF730 0090a0e1
    mov      r0, r4                   @ 020BF734 0400a0e1
    bl       thunk_020CA2B8           @ 020BF738 de2a00eb
    mov      r1, r0                   @ 020BF73C 0010a0e1
    mov      r0, r4                   @ 020BF740 0400a0e1
    mov      r7, #7                   @ 020BF744 0770a0e3
    mov      r2, r7                   @ 020BF748 0720a0e1
    bl       sub_020B8B0C             @ 020BF74C eee4ffeb
    mov      r0, r4                   @ 020BF750 0400a0e1
    bl       thunk_020CA2B8           @ 020BF754 d72a00eb
    mov      r2, r7                   @ 020BF758 0720a0e1
    mov      r1, r0                   @ 020BF75C 0010a0e1
    mov      r0, #1                   @ 020BF760 0100a0e3
    bl       sub_020B8B0C             @ 020BF764 e8e4ffeb
    mov      r7, r0                   @ 020BF768 0070a0e1
    tst      sb, #0x40                @ 020BF76C 400019e3
    beq      loc_020BF7A0             @ 020BF770 0a00000a
    ldr      r0, [r8, #0x8c]          @ 020BF774 8c0098e5
    add      r0, r0, #0x100           @ 020BF778 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BF77C fa1ed0e1
    sub      r1, r1, #1               @ 020BF780 011041e2
    strh     r1, [r0, #0xea]          @ 020BF784 ba1ec0e1
    ldr      r0, [r8, #0x8c]          @ 020BF788 8c0098e5
    add      r0, r0, #0x100           @ 020BF78C 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BF790 fa1ed0e1
    cmp      r1, #0                   @ 020BF794 000051e3
    strhlt   r4, [r0, #0xea]          @ 020BF798 ba4ec0b1
    b        loc_020BF7D4             @ 020BF79C 0c0000ea
loc_020BF7A0:
    tst      sb, #0x80                @ 020BF7A0 800019e3
    beq      loc_020BF7D4             @ 020BF7A4 0a00000a
    ldr      r0, [r8, #0x8c]          @ 020BF7A8 8c0098e5
    add      r0, r0, #0x100           @ 020BF7AC 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BF7B0 fa1ed0e1
    add      r1, r1, #1               @ 020BF7B4 011081e2
    strh     r1, [r0, #0xea]          @ 020BF7B8 ba1ec0e1
    ldr      r0, [r8, #0x8c]          @ 020BF7BC 8c0098e5
    add      r0, r0, #0x100           @ 020BF7C0 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BF7C4 fa1ed0e1
    cmp      r1, #5                   @ 020BF7C8 050051e3
    movge    r1, #5                   @ 020BF7CC 0510a0a3
    strhge   r1, [r0, #0xea]          @ 020BF7D0 ba1ec0a1
loc_020BF7D4:
    ldr      r1, [r8, #0x8c]          @ 020BF7D4 8c1098e5
    mov      r0, r8                   @ 020BF7D8 0800a0e1
    add      r1, r1, #0x100           @ 020BF7DC 011c81e2
    ldrsh    r2, [r1, #0xea]          @ 020BF7E0 fa2ed1e1
    mov      r1, r6                   @ 020BF7E4 0610a0e1
    bl       sub_020BF90C             @ 020BF7E8 470000eb
    ldr      r1, [r8, #0x8c]          @ 020BF7EC 8c1098e5
    cmp      r7, #0                   @ 020BF7F0 000057e3
    add      r1, r1, #0x100           @ 020BF7F4 011c81e2
    strh     r0, [r1, #0xea]          @ 020BF7F8 ba0ec1e1
    blt      sub_020BF824             @ 020BF7FC 080000ba
    cmp      r7, #5                   @ 020BF800 050057e3
    bgt      sub_020BF824             @ 020BF804 060000ca
    mov      r0, r8                   @ 020BF808 0800a0e1
    mov      r1, r7                   @ 020BF80C 0710a0e1
    bl       sub_020BF9E0             @ 020BF810 720000eb
    cmp      r0, #1                   @ 020BF814 010050e3
    ldreq    r0, [r8, #0x8c]          @ 020BF818 8c009805
    addeq    r0, r0, #0x100           @ 020BF81C 010c8002
    strheq   r7, [r0, #0xea]          @ 020BF820 ba7ec001

@ ======================================================================
@ sub_020BF824  [arm]  addr=0x020BF824 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020C8314, sub_0208C1D4, sub_020C6800, sub_020C6868, sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF824:
    .arm
    tst      r5, #2                   @ 020BF824 020015e3
    bne      loc_020BF834             @ 020BF828 0100001a
    cmp      r7, #6                   @ 020BF82C 060057e3
    bne      loc_020BF838             @ 020BF830 0000001a
loc_020BF834:
    mov      r4, #1                   @ 020BF834 0140a0e3
loc_020BF838:
    cmp      r4, #0                   @ 020BF838 000054e3
    beq      loc_020BF860             @ 020BF83C 0700000a
    cmp      r4, #1                   @ 020BF840 010054e3
    bne      loc_020BF860             @ 020BF844 0500001a
    bl       sub_020C8314             @ 020BF848 b12200eb
    ldr      r1, [r8, #0x8c]          @ 020BF84C 8c1098e5
    mov      r2, #5                   @ 020BF850 0520a0e3
    mov      r0, #2                   @ 020BF854 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020BF858 d82181e5
    bl       sub_0208C1D4             @ 020BF85C 5c32ffeb
loc_020BF860:
    ldr      r1, [r8, #0x8c]          @ 020BF860 8c1098e5
    mov      r0, r8                   @ 020BF864 0800a0e1
    add      r1, r1, #0x100           @ 020BF868 011c81e2
    ldrsh    r1, [r1, #0xea]          @ 020BF86C fa1ed1e1
    bl       sub_020C6800             @ 020BF870 e21b00eb
    ldr      r0, [r8, #0x8c]          @ 020BF874 8c0098e5
    add      r0, r0, #0x100           @ 020BF878 010c80e2
    ldrsh    r0, [r0, #0xea]          @ 020BF87C fa0ed0e1
    cmp      r6, r0                   @ 020BF880 000056e1
    addeq    sp, sp, #0x18            @ 020BF884 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BF888 f883bd08
    mov      r4, #0                   @ 020BF88C 0040a0e3
    str      r4, [sp]                 @ 020BF890 00408de5
    cmp      r6, #1                   @ 020BF894 010056e3
    cmpne    r6, #3                   @ 020BF898 03005613
    mov      r2, #0                   @ 020BF89C 0020a0e3
    cmpne    r6, #5                   @ 020BF8A0 05005613
    moveq    r2, #2                   @ 020BF8A4 0220a003
    mov      r0, r8                   @ 020BF8A8 0800a0e1
    mov      r1, r6                   @ 020BF8AC 0610a0e1
    mov      r3, r4                   @ 020BF8B0 0430a0e1
    str      r4, [sp, #4]             @ 020BF8B4 04408de5
    bl       sub_020C6868             @ 020BF8B8 ea1b00eb
    ldr      r0, [r8, #0x8c]          @ 020BF8BC 8c0098e5
    mov      r2, #0xb                 @ 020BF8C0 0b20a0e3
    add      r0, r0, #0x100           @ 020BF8C4 010c80e2
    ldrsh    r1, [r0, #0xea]          @ 020BF8C8 fa1ed0e1
    add      r0, sp, #8               @ 020BF8CC 08008de2
    sub      r5, sp, #0xc             @ 020BF8D0 0c504de2
    str      r2, [sp, #8]             @ 020BF8D4 08208de5
    strh     r1, [sp, #0x10]          @ 020BF8D8 b011cde1
    ldm      r0, {r0, r1, r2, r3}     @ 020BF8DC 0f0090e8
    stm      r5, {r0, r1, r2, r3}     @ 020BF8E0 0f0085e8
    ldr      r0, [r8, #0x1c]          @ 020BF8E4 1c0098e5
    ldm      r5, {r1, r2, r3}         @ 020BF8E8 0e0095e8
    rsb      r0, r0, #1               @ 020BF8EC 010060e2
    lsl      r0, r0, #0x10            @ 020BF8F0 0008a0e1
    asr      r0, r0, #0x10            @ 020BF8F4 4008a0e1
    bl       sub_020BBA54             @ 020BF8F8 55f0ffeb
    mov      r0, r4                   @ 020BF8FC 0400a0e1
    bl       sub_0208C1D4             @ 020BF900 3332ffeb
    add      sp, sp, #0x18            @ 020BF904 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020BF908 f883bde8

@ ======================================================================
@ sub_020BF90C  [arm]  addr=0x020BF90C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BF98C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF90C:
    .arm
    cmp      r1, r2                   @ 020BF90C 020051e1
    moveq    r0, r1                   @ 020BF910 0100a001
    bxeq     lr                       @ 020BF914 1eff2f01
    sub      r1, r2, r1               @ 020BF918 011042e0
    lsl      r1, r1, #0x10            @ 020BF91C 0118a0e1
    asr      r1, r1, #0x10            @ 020BF920 4118a0e1
    cmp      r1, #0                   @ 020BF924 000051e3
    ble      sub_020BF98C             @ 020BF928 170000da
    sub      r1, r2, #4               @ 020BF92C 041042e2
    lsl      r1, r1, #0x10            @ 020BF930 0118a0e1
    asr      r1, r1, #0x10            @ 020BF934 4118a0e1
    lsl      r1, r1, #0x10            @ 020BF938 0118a0e1
    lsr      r1, r1, #0x10            @ 020BF93C 2118a0e1
    cmp      r1, #1                   @ 020BF940 010051e3
    movls    r0, r2                   @ 020BF944 0200a091
    bxls     lr                       @ 020BF948 1eff2f91
    ldr      r0, [r0, #0x8c]          @ 020BF94C 8c0090e5
    mov      r3, #0                   @ 020BF950 0030a0e3
    add      r0, r0, #0x200           @ 020BF954 020c80e2
    ldrsh    ip, [r0, #0x1c]          @ 020BF958 fcc1d0e1
    mov      r1, #1                   @ 020BF95C 0110a0e3

@ ======================================================================
@ sub_020BF960  [arm]  addr=0x020BF960 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BF960
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF960:
    .arm
    add      r0, r2, r3               @ 020BF960 030082e0
    tst      ip, r1, lsl r0           @ 020BF964 11001ce1
    lslne    r0, r0, #0x10            @ 020BF968 0008a011
    asrne    r0, r0, #0x10            @ 020BF96C 4008a011
    bxne     lr                       @ 020BF970 1eff2f11
    add      r0, r3, #1               @ 020BF974 010083e2
    lsl      r0, r0, #0x10            @ 020BF978 0008a0e1
    asr      r3, r0, #0x10            @ 020BF97C 4038a0e1
    cmp      r3, #4                   @ 020BF980 040053e3
    blt      sub_020BF960             @ 020BF984 f5ffffba
    b        loc_020BF9D8             @ 020BF988 120000ea

@ ======================================================================
@ sub_020BF98C  [arm]  addr=0x020BF98C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF98C:
    .arm
    cmp      r2, #0                   @ 020BF98C 000052e3
    cmpne    r2, #4                   @ 020BF990 04005213
    moveq    r0, r2                   @ 020BF994 0200a001
    bxeq     lr                       @ 020BF998 1eff2f01
    ldr      r0, [r0, #0x8c]          @ 020BF99C 8c0090e5
    mov      ip, #0                   @ 020BF9A0 00c0a0e3
    add      r0, r0, #0x200           @ 020BF9A4 020c80e2
    ldrsh    r3, [r0, #0x1c]          @ 020BF9A8 fc31d0e1
    mov      r1, #1                   @ 020BF9AC 0110a0e3

@ ======================================================================
@ sub_020BF9B0  [arm]  addr=0x020BF9B0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BF9B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF9B0:
    .arm
    sub      r0, r2, ip               @ 020BF9B0 0c0042e0
    tst      r3, r1, lsl r0           @ 020BF9B4 110013e1
    lslne    r0, r0, #0x10            @ 020BF9B8 0008a011
    asrne    r0, r0, #0x10            @ 020BF9BC 4008a011
    bxne     lr                       @ 020BF9C0 1eff2f11
    add      r0, ip, #1               @ 020BF9C4 01008ce2
    lsl      r0, r0, #0x10            @ 020BF9C8 0008a0e1
    asr      ip, r0, #0x10            @ 020BF9CC 40c8a0e1
    cmp      ip, #4                   @ 020BF9D0 04005ce3
    blt      sub_020BF9B0             @ 020BF9D4 f5ffffba
loc_020BF9D8:
    mov      r0, #0                   @ 020BF9D8 0000a0e3
    bx       lr                       @ 020BF9DC 1eff2fe1

@ ======================================================================
@ sub_020BF9E0  [arm]  addr=0x020BF9E0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020BFA08
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BF9E0:
    .arm
    cmp      r1, #0                   @ 020BF9E0 000051e3
    blt      thunk_020BFA08           @ 020BF9E4 070000ba
    cmp      r1, #5                   @ 020BF9E8 050051e3
    bgt      thunk_020BFA08           @ 020BF9EC 050000ca
    ldr      r2, [r0, #0x8c]          @ 020BF9F0 8c2090e5
    mov      r0, #1                   @ 020BF9F4 0100a0e3
    add      r2, r2, #0x200           @ 020BF9F8 022c82e2
    ldrsh    r2, [r2, #0x1c]          @ 020BF9FC fc21d2e1
    tst      r2, r0, lsl r1           @ 020BFA00 100112e1
    bxne     lr                       @ 020BFA04 1eff2f11

@ ======================================================================
@ thunk_020BFA08  [arm]  addr=0x020BFA08 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020BFA08:
    .arm
    mov      r0, #0                   @ 020BFA08 0000a0e3
    bx       lr                       @ 020BFA0C 1eff2fe1

@ ======================================================================
@ sub_020BFA10  [arm]  addr=0x020BFA10 size=0x1BC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA2C8, sub_020C7E50, sub_020CA310, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020BFA10:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020BFA10 f0472de9
    sub      sp, sp, #8               @ 020BFA14 08d04de2
    mov      r4, r0                   @ 020BFA18 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020BFA1C 8c0094e5
    mov      r7, #0                   @ 020BFA20 0070a0e3
    str      r7, [r0, #0x1d4]         @ 020BFA24 d47180e5
    ldr      r0, [r4, #0x40]          @ 020BFA28 400094e5
    mov      r1, r7                   @ 020BFA2C 0710a0e1
    ldrh     r0, [r0]                 @ 020BFA30 b000d0e1
    tst      r0, #0x100               @ 020BFA34 010c10e3
    bne      loc_020BFA44             @ 020BFA38 0100001a
    tst      r0, #4                   @ 020BFA3C 040010e3
    beq      loc_020BFA64             @ 020BFA40 0700000a
loc_020BFA44:
    ldr      r0, [r4, #0x8c]          @ 020BFA44 8c0094e5
    mov      r7, #1                   @ 020BFA48 0170a0e3
    str      r1, [r0, #0x1cc]         @ 020BFA4C cc1180e5
    ldr      r1, [r4, #0x48]          @ 020BFA50 481094e5
    ldr      r0, [r4, #0x8c]          @ 020BFA54 8c0094e5
    ldrsh    r1, [r1]                 @ 020BFA58 f010d1e1
    add      r0, r0, #0x200           @ 020BFA5C 020c80e2
    b        loc_020BFAB4             @ 020BFA60 130000ea
loc_020BFA64:
    tst      r0, #0x10                @ 020BFA64 100010e3
    bne      loc_020BFA74             @ 020BFA68 0100001a
    tst      r0, #0x20                @ 020BFA6C 200010e3
    beq      loc_020BFA90             @ 020BFA70 0600000a
loc_020BFA74:
    ldr      r1, [r4, #0x5c]          @ 020BFA74 5c1094e5
    ldr      r0, [r4, #0x8c]          @ 020BFA78 8c0094e5
    mov      r7, #0                   @ 020BFA7C 0070a0e3
    str      r1, [r0, #0x1cc]         @ 020BFA80 cc1180e5
    ldr      r0, [r4, #0x8c]          @ 020BFA84 8c0094e5
    sub      r1, r7, #1               @ 020BFA88 011047e2
    b        loc_020BFAB0             @ 020BFA8C 070000ea
loc_020BFA90:
    ldr      r1, [r4, #0x44]          @ 020BFA90 441094e5
    ldr      r0, [r4, #0x8c]          @ 020BFA94 8c0094e5
    ldrsh    r2, [r1]                 @ 020BFA98 f020d1e1
    sub      r1, r7, #1               @ 020BFA9C 011047e2
    add      r2, r4, r2, lsl #2       @ 020BFAA0 022184e0
    ldr      r2, [r2, #0x74]          @ 020BFAA4 742092e5
    str      r2, [r0, #0x1cc]         @ 020BFAA8 cc2180e5
    ldr      r0, [r4, #0x8c]          @ 020BFAAC 8c0094e5
loc_020BFAB0:
    add      r0, r0, #0x200           @ 020BFAB0 020c80e2
loc_020BFAB4:
    strh     r1, [r0, #0x1a]          @ 020BFAB4 ba11c0e1
    ldr      r0, [r4, #0x34]          @ 020BFAB8 340094e5
    mov      r5, #0                   @ 020BFABC 0050a0e3
    cmp      r0, #0x48                @ 020BFAC0 480050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFAC4 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFAC8 d4019105
    orreq    r0, r0, #1               @ 020BFACC 01008003
    streq    r0, [r1, #0x1d4]         @ 020BFAD0 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFAD4 340094e5
    cmp      r0, #0x4c                @ 020BFAD8 4c0050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFADC 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFAE0 d4019105
    orreq    r0, r0, #2               @ 020BFAE4 02008003
    streq    r0, [r1, #0x1d4]         @ 020BFAE8 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFAEC 340094e5
    cmp      r0, #0x50                @ 020BFAF0 500050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFAF4 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFAF8 d4019105
    orreq    r0, r0, #4               @ 020BFAFC 04008003
    streq    r0, [r1, #0x1d4]         @ 020BFB00 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFB04 340094e5
    cmp      r0, #0x54                @ 020BFB08 540050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFB0C 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFB10 d4019105
    orreq    r0, r0, #8               @ 020BFB14 08008003
    streq    r0, [r1, #0x1d4]         @ 020BFB18 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFB1C 340094e5
    cmp      r0, #0x5a                @ 020BFB20 5a0050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFB24 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFB28 d4019105
    orreq    r0, r0, #0x10            @ 020BFB2C 10008003
    streq    r0, [r1, #0x1d4]         @ 020BFB30 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFB34 340094e5
    cmp      r0, #0x5e                @ 020BFB38 5e0050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFB3C 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFB40 d4019105
    orreq    r0, r0, #0x20            @ 020BFB44 20008003
    streq    r0, [r1, #0x1d4]         @ 020BFB48 d4018105
    ldr      r0, [r4, #0x34]          @ 020BFB4C 340094e5
    cmp      r0, #0x6e                @ 020BFB50 6e0050e3
    ldreq    r1, [r4, #0x8c]          @ 020BFB54 8c109405
    ldreq    r0, [r1, #0x1d4]         @ 020BFB58 d4019105
    orreq    r0, r0, #0x40            @ 020BFB5C 40008003
    streq    r0, [r1, #0x1d4]         @ 020BFB60 d4018105
    mov      r0, r5                   @ 020BFB64 0500a0e1
    bl       sub_020CA2C8             @ 020BFB68 d62900eb
    mov      r6, #1                   @ 020BFB6C 0160a0e3
    mov      r1, r0                   @ 020BFB70 0010a0e1
    mov      r0, r4                   @ 020BFB74 0400a0e1
    mov      r2, r6                   @ 020BFB78 0620a0e1
    bl       sub_020C7E50             @ 020BFB7C b32000eb
    mov      r0, r5                   @ 020BFB80 0500a0e1
    bl       sub_020CA310             @ 020BFB84 e12900eb
    sub      r1, r6, #2               @ 020BFB88 021046e2
    str      r1, [sp]                 @ 020BFB8C 00108de5
    str      r1, [sp, #4]             @ 020BFB90 04108de5
    ldr      r1, [r4, #0x20]          @ 020BFB94 201094e5
    ldr      r2, [r4, #0x24]          @ 020BFB98 242094e5
    ldr      r3, [r4, #0x28]          @ 020BFB9C 283094e5
    lsl      r1, r1, #0x10            @ 020BFBA0 0118a0e1
    lsl      r2, r2, #0x10            @ 020BFBA4 0228a0e1
    lsl      r3, r3, #0x10            @ 020BFBA8 0338a0e1
    asr      r1, r1, #0x10            @ 020BFBAC 4118a0e1
    asr      r2, r2, #0x10            @ 020BFBB0 4228a0e1
    asr      r3, r3, #0x10            @ 020BFBB4 4338a0e1
    bl       sub_020B802C             @ 020BFBB8 1be1ffeb
    mov      r0, r5                   @ 020BFBBC 0500a0e1
    bl       resource_ref_acquire     @ 020BFBC0 5924ffeb
    mov      r0, #3                   @ 020BFBC4 0300a0e3
    bl       resource_ref_acquire     @ 020BFBC8 5724ffeb

@ ======================================================================
@ sub_020BFBCC  [arm]  addr=0x020BFBCC size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CA300, sub_020B8320, sub_020892D0, sub_020BFBCC, sub_020C6B4C, thunk_020CA2DC, sub_020C6D20
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFBCC:
    .arm
    add      r0, r5, #3               @ 020BFBCC 030085e2
    bl       thunk_020CA300           @ 020BFBD0 ca2900eb
    ldr      r2, [r4, #0x28]          @ 020BFBD4 282094e5
    mov      r1, r0                   @ 020BFBD8 0010a0e1
    lsl      r0, r2, #0x10            @ 020BFBDC 0208a0e1
    asr      r0, r0, #0x10            @ 020BFBE0 4008a0e1
    str      r0, [sp]                 @ 020BFBE4 00008de5
    ldr      r0, [r4, #0x24]          @ 020BFBE8 240094e5
    ldr      r6, [r4, #0x8c]          @ 020BFBEC 8c6094e5
    ldr      r2, [r4, #0x20]          @ 020BFBF0 202094e5
    sub      r0, r0, #1               @ 020BFBF4 010040e2
    lsl      r2, r2, #0x10            @ 020BFBF8 0228a0e1
    lsl      r3, r0, #0x10            @ 020BFBFC 0038a0e1
    ldr      r0, [r6, r5, lsl #2]     @ 020BFC00 050196e7
    asr      r2, r2, #0x10            @ 020BFC04 4228a0e1
    asr      r3, r3, #0x10            @ 020BFC08 4338a0e1
    bl       sub_020B8320             @ 020BFC0C c3e1ffeb
    ldr      r0, [r4, #0x8c]          @ 020BFC10 8c0094e5
    ldr      r0, [r0, r5, lsl #2]     @ 020BFC14 050190e7
    bl       sub_020892D0             @ 020BFC18 ac25ffeb
    add      r0, r5, #1               @ 020BFC1C 010085e2
    lsl      r0, r0, #0x10            @ 020BFC20 0008a0e1
    asr      r5, r0, #0x10            @ 020BFC24 4058a0e1
    cmp      r5, #4                   @ 020BFC28 040055e3
    blt      sub_020BFBCC             @ 020BFC2C e6ffffba
    mov      r6, #0                   @ 020BFC30 0060a0e3
    mov      r0, r4                   @ 020BFC34 0400a0e1
    mov      r1, r6                   @ 020BFC38 0610a0e1
    bl       sub_020C6B4C             @ 020BFC3C c21b00eb
    mov      r0, r6                   @ 020BFC40 0600a0e1
    bl       thunk_020CA2DC           @ 020BFC44 a42900eb
    mov      r1, r0                   @ 020BFC48 0010a0e1
    mov      r0, r4                   @ 020BFC4C 0400a0e1
    mov      r2, #6                   @ 020BFC50 0620a0e3
    bl       sub_020C6D20             @ 020BFC54 311c00eb
    mvn      r5, #0                   @ 020BFC58 0050e0e3

@ ======================================================================
@ sub_020BFC5C  [arm]  addr=0x020BFC5C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA324, sub_020B8DA8, sub_020BFC5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020BFC5C:
    .arm
    mov      r0, r6                   @ 020BFC5C 0600a0e1
    bl       sub_020CA324             @ 020BFC60 af2900eb
    str      r5, [sp]                 @ 020BFC64 00508de5
    ldr      r1, [r4, #0x20]          @ 020BFC68 201094e5
    ldr      r2, [r4, #0x2c]          @ 020BFC6C 2c2094e5
    lsl      r1, r1, #0x10            @ 020BFC70 0118a0e1
    lsl      r2, r2, #0x10            @ 020BFC74 0228a0e1
    mov      r3, r5                   @ 020BFC78 0530a0e1
    asr      r1, r1, #0x10            @ 020BFC7C 4118a0e1
    asr      r2, r2, #0x10            @ 020BFC80 4228a0e1
    bl       sub_020B8DA8             @ 020BFC84 47e4ffeb
    add      r1, r6, #1               @ 020BFC88 011086e2
    ldr      r2, [r4, #0x8c]          @ 020BFC8C 8c2094e5
    lsl      r1, r1, #0x10            @ 020BFC90 0118a0e1
    add      r2, r2, r6, lsl #2       @ 020BFC94 062182e0
    asr      r6, r1, #0x10            @ 020BFC98 4168a0e1
    str      r0, [r2, #0xf4]          @ 020BFC9C f40082e5
    cmp      r6, #2                   @ 020BFCA0 020056e3
    blt      sub_020BFC5C             @ 020BFCA4 ecffffba
    mov      r5, #0                   @ 020BFCA8 0050a0e3
    mov      r8, r5                   @ 020BFCAC 0580a0e1

