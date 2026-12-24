@ FILE 095_cache_mpu_0210A01C.s  addr=0x0210A01C-0x0210A964  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ cache_mpu_0210A01C  [arm]  addr=0x0210A01C size=0x88  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_0210A01C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0210A01C f8402de9
    ldr      r4, [pc, #0x70]          @ 0210A020 70409fe5
    mov      r7, r0                   @ 0210A024 0070a0e1
    ldr      r0, [r4]                 @ 0210A028 000094e5
    mov      r6, r1                   @ 0210A02C 0160a0e1
    cmp      r0, #0                   @ 0210A030 000050e3
    mov      r5, r2                   @ 0210A034 0250a0e1
    movne    r0, #0                   @ 0210A038 0000a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0210A03C f880bd18
    ldr      r0, [pc, #0x54]          @ 0210A040 54009fe5 | func pointer
    ldr      r1, [pc, #0x54]          @ 0210A044 54109fe5 | ptr 0x0210A350
    mov      r2, #0x200               @ 0210A048 022ca0e3
    bl       cache_mpu_02079040       @ 0210A04C fbbbfdeb
    ldr      r2, [r0, #0x14]          @ 0210A050 142090e5
    mov      r1, #0                   @ 0210A054 0010a0e3
    str      r2, [r4]                 @ 0210A058 002084e5
    str      r1, [r0, #0x2c]          @ 0210A05C 2c1080e5
    str      r1, [r0, #0x30]          @ 0210A060 301080e5
    str      r1, [r0, #0x28]          @ 0210A064 281080e5
    str      r6, [r0, #0x24]          @ 0210A068 246080e5
    str      r7, [r0, #0x1c]          @ 0210A06C 1c7080e5
    str      r1, [r0, #0x20]          @ 0210A070 201080e5
    cmp      r5, #1                   @ 0210A074 010055e3
    ldreq    r1, [r0, #0x20]          @ 0210A078 20109005
    orreq    r1, r1, #4               @ 0210A07C 04108103
    streq    r1, [r0, #0x20]          @ 0210A080 20108005
    mov      r1, #0                   @ 0210A084 0010a0e3
    str      r1, [r0, #0x40]          @ 0210A088 401080e5
    str      r1, [r0, #0x48]          @ 0210A08C 481080e5
    mov      r0, #1                   @ 0210A090 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A094 f880bde8
    .word    0x0223BB74          @ 0210A098
    .word    0x0210A0FC          @ 0210A09C | func pointer -> sub_0210A0FC
    .word    0x0210A350          @ 0210A0A0

@ ======================================================================
@ sub_0210A0A4  [arm]  addr=0x0210A0A4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02109FDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210A0A4:
    .arm
    push     {r3, lr}                 @ 0210A0A4 08402de9
    bl       sub_02109FDC             @ 0210A0A8 cbffffeb
    cmp      r0, #0                   @ 0210A0AC 000050e3
    ldrne    r0, [r0, #0x2c]          @ 0210A0B0 2c009015
    mvneq    r0, #0                   @ 0210A0B4 0000e003
    pop      {r3, pc}                 @ 0210A0B8 0880bde8

@ ======================================================================
@ sub_0210A0BC  [arm]  addr=0x0210A0BC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02109FDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210A0BC:
    .arm
    push     {r3, lr}                 @ 0210A0BC 08402de9
    bl       sub_02109FDC             @ 0210A0C0 c5ffffeb
    cmp      r0, #0                   @ 0210A0C4 000050e3
    moveq    r0, #0                   @ 0210A0C8 0000a003
    ldrne    r1, [r0, #0x20]          @ 0210A0CC 20109015
    orrne    r1, r1, #1               @ 0210A0D0 01108113
    strne    r1, [r0, #0x20]          @ 0210A0D4 20108015
    movne    r0, #1                   @ 0210A0D8 0100a013
    pop      {r3, pc}                 @ 0210A0DC 0880bde8
    .word    0xE59F0010          @ 0210A0E0
    .word    0xE5900000          @ 0210A0E4
    .word    0xE3500000          @ 0210A0E8
    .word    0x03A00001          @ 0210A0EC
    .word    0x13A00000          @ 0210A0F0
    .word    0xE12FFF1E          @ 0210A0F4
    .word    0x0223BB74          @ 0210A0F8

@ ======================================================================
@ sub_0210A0FC  [arm]  addr=0x0210A0FC size=0x268  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_0210A364, sub_0210A574, cache_mpu_02106774, sub_02079920, thunk_020930A8, sub_020931C0, sub_0210A634 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210A0FC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0210A0FC f8402de9
    sub      sp, sp, #0x10            @ 0210A100 10d04de2
    bl       task_get_current         @ 0210A104 0dbcfdeb
    mov      r4, r0                   @ 0210A108 0040a0e1
    ldr      r1, [r4, #0x28]          @ 0210A10C 281094e5
    ldr      r5, [pc, #0x230]         @ 0210A110 30529fe5
    cmp      r1, r5                   @ 0210A114 050051e1
    bgt      loc_0210A144             @ 0210A118 090000ca
    bge      loc_0210A1E0             @ 0210A11C 2f0000aa
    cmp      r1, #0                   @ 0210A120 000051e3
    bgt      loc_0210A134             @ 0210A124 020000ca
    beq      loc_0210A170             @ 0210A128 1000000a
    add      sp, sp, #0x10            @ 0210A12C 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A130 f880bde8
loc_0210A134:
    cmp      r1, #0x3e8               @ 0210A134 fa0f51e3
    beq      loc_0210A1C0             @ 0210A138 2000000a
    add      sp, sp, #0x10            @ 0210A13C 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A140 f880bde8
loc_0210A144:
    ldr      r5, [pc, #0x200]         @ 0210A144 00529fe5
    cmp      r1, r5                   @ 0210A148 050051e1
    bgt      loc_0210A15C             @ 0210A14C 020000ca
    beq      loc_0210A2F0             @ 0210A150 6600000a
    add      sp, sp, #0x10            @ 0210A154 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A158 f880bde8
loc_0210A15C:
    add      r0, r5, #0x64            @ 0210A15C 640085e2
    cmp      r1, r0                   @ 0210A160 000051e1
    beq      loc_0210A320             @ 0210A164 6d00000a
    add      sp, sp, #0x10            @ 0210A168 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A16C f880bde8
loc_0210A170:
    bl       sub_0210A364             @ 0210A170 7b0000eb
    mov      r0, r4                   @ 0210A174 0400a0e1
    bl       sub_0210A574             @ 0210A178 fd0000eb
    mov      r2, #0                   @ 0210A17C 0020a0e3
    mov      r3, #2                   @ 0210A180 0230a0e3
    mov      r5, #1                   @ 0210A184 0150a0e3
    mov      r1, #0xe                 @ 0210A188 0e10a0e3
    add      r0, sp, #0               @ 0210A18C 00008de2
    str      r5, [sp]                 @ 0210A190 00508de5
    str      r3, [sp, #4]             @ 0210A194 04308de5
    strb     r2, [sp, #8]             @ 0210A198 0820cde5
    strb     r3, [sp, #9]             @ 0210A19C 0930cde5
    strb     r2, [sp, #0xa]           @ 0210A1A0 0a20cde5
    strb     r1, [sp, #0xb]           @ 0210A1A4 0b10cde5
    strb     r2, [sp, #0xc]           @ 0210A1A8 0c20cde5
    bl       cache_mpu_02106774       @ 0210A1AC 70f1ffeb
    mov      r0, #0x3e8               @ 0210A1B0 fa0fa0e3
    add      sp, sp, #0x10            @ 0210A1B4 10d08de2
    str      r0, [r4, #0x28]          @ 0210A1B8 280084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A1BC f880bde8
loc_0210A1C0:
    mov      r0, #3                   @ 0210A1C0 0300a0e3
    bl       sub_02079920             @ 0210A1C4 d5bdfdeb
    cmp      r0, #0                   @ 0210A1C8 000050e3
    addeq    sp, sp, #0x10            @ 0210A1CC 10d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0210A1D0 f880bd08
    mov      r0, #0                   @ 0210A1D4 0000a0e3
    bl       thunk_020930A8           @ 0210A1D8 b223feeb
    str      r5, [r4, #0x28]          @ 0210A1DC 285084e5
loc_0210A1E0:
    bl       sub_020931C0             @ 0210A1E0 f623feeb
    mov      r5, r0                   @ 0210A1E4 0050a0e1
    ldr      r1, [r4, #0x24]          @ 0210A1E8 241094e5
    add      r0, r4, #0x44            @ 0210A1EC 440084e2
    bl       sub_0210A634             @ 0210A1F0 0f0100eb
    bl       thunk_0207B370           @ 0210A1F4 5dc4fdeb
    cmp      r0, #0                   @ 0210A1F8 000050e3
    beq      loc_0210A23C             @ 0210A1FC 0e00000a
    bl       touch_get_x              @ 0210A200 6ac4fdeb
    mov      r7, r0                   @ 0210A204 0070a0e1
    bl       touch_get_y              @ 0210A208 6cc4fdeb
    mov      r3, r0                   @ 0210A20C 0030a0e1
    mov      r6, #0                   @ 0210A210 0060a0e3
    ldr      r0, [r4, #0x3c]          @ 0210A214 3c0094e5
    mov      r2, r7                   @ 0210A218 0720a0e1
    mov      r1, r6                   @ 0210A21C 0610a0e1
    bl       sub_020E00F0             @ 0210A220 b257ffeb
    sub      r1, r6, #1               @ 0210A224 011046e2
    cmp      r0, r1                   @ 0210A228 010050e1
    beq      loc_0210A23C             @ 0210A22C 0200000a
    mov      r0, #2                   @ 0210A230 0200a0e3
    sub      r5, r6, #2               @ 0210A234 025046e2
    bl       sub_0208C1D4             @ 0210A238 e507feeb
loc_0210A23C:
    bl       thunk_0207A3B0           @ 0210A23C 5bc0fdeb
    tst      r0, #0xf0                @ 0210A240 f00010e3
    bne      loc_0210A254             @ 0210A244 0200001a
    bl       sub_020936E4             @ 0210A248 2525feeb
    cmp      r0, #0                   @ 0210A24C 000050e3
    beq      loc_0210A260             @ 0210A250 0200000a
loc_0210A254:
    mov      r0, #0                   @ 0210A254 0000a0e3
    str      r0, [r4, #0x4c]          @ 0210A258 4c0084e5
    b        loc_0210A270             @ 0210A25C 030000ea
loc_0210A260:
    ldr      r0, [r4, #0x4c]          @ 0210A260 4c0094e5
    cmp      r0, #0xf                 @ 0210A264 0f0050e3
    addlt    r0, r0, #1               @ 0210A268 010080b2
    strlt    r0, [r4, #0x4c]          @ 0210A26C 4c0084b5
    .thumb
loc_0210A270:
    movs     r3, r0                   @ 0210A270 0300
    b        loc_0210A960             @ 0210A272 75e3
    .word    0x13A0000F          @ 0210A274
    .word    0x1584004C          @ 0210A278
    .word    0xEBFFF153          @ 0210A27C
    .word    0xE3500000          @ 0210A280
    .word    0x0A000009          @ 0210A284
    .word    0xE594004C          @ 0210A288
    .word    0xE350000F          @ 0210A28C
    .word    0x1A000006          @ 0210A290
    .word    0xE5940024          @ 0210A294
    .word    0xE5941038          @ 0210A298
    .word    0xE5900000          @ 0210A29C
    .word    0xE1510000          @ 0210A2A0
    .word    0x0A000001          @ 0210A2A4
    .word    0xE5840038          @ 0210A2A8
    .word    0xEBFFF15D          @ 0210A2AC
    .word    0xE3750003          @ 0210A2B0
    .word    0x028DD010          @ 0210A2B4
    .word    0x08BD80F8          @ 0210A2B8
    .word    0xE3A06001          @ 0210A2BC
    .word    0xE1A00006          @ 0210A2C0
    .word    0xEBFE2377          @ 0210A2C4
    .word    0xE2460003          @ 0210A2C8
    .word    0xE1550000          @ 0210A2CC
    .word    0xE59F0074          @ 0210A2D0
    .word    0x05846030          @ 0210A2D4
    .word    0x05840028          @ 0210A2D8
    .word    0x13A01002          @ 0210A2DC
    .word    0x15841030          @ 0210A2E0
    .word    0xE28DD010          @ 0210A2E4
    .word    0x15840028          @ 0210A2E8
    .word    0xE8BD80F8          @ 0210A2EC
    .arm
loc_0210A2F0:
    ldr      r1, [r4, #0x30]          @ 0210A2F0 301094e5
    str      r1, [r4, #0x2c]          @ 0210A2F4 2c1084e5
    ldr      r1, [r4, #0x20]          @ 0210A2F8 201094e5
    tst      r1, #1                   @ 0210A2FC 010011e3
    addeq    sp, sp, #0x10            @ 0210A300 10d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0210A304 f880bd08
    bl       sub_0210A61C             @ 0210A308 c30000eb
    bl       sub_021067E8             @ 0210A30C 35f1ffeb
    add      r0, r5, #0x64            @ 0210A310 640085e2
    add      sp, sp, #0x10            @ 0210A314 10d08de2
    str      r0, [r4, #0x28]          @ 0210A318 280084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A31C f880bde8
loc_0210A320:
    bl       sub_0210680C             @ 0210A320 39f1ffeb
    cmp      r0, #0                   @ 0210A324 000050e3
    addeq    sp, sp, #0x10            @ 0210A328 10d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0210A32C f880bd08
    mov      r0, r4                   @ 0210A330 0400a0e1
    bl       sub_0210A4F8             @ 0210A334 6f0000eb
    mov      r0, r4                   @ 0210A338 0400a0e1
    bl       sub_02079118             @ 0210A33C 75bbfdeb
    add      sp, sp, #0x10            @ 0210A340 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A344 f880bde8
    .word    0x0000044C          @ 0210A348
    .word    0x00002328          @ 0210A34C
    .word    0xE59F0008          @ 0210A350
    .word    0xE3A01000          @ 0210A354
    .word    0xE5801000          @ 0210A358
    .word    0xE12FFF1E          @ 0210A35C
    .word    0x0223BB74          @ 0210A360

@ ======================================================================
@ sub_0210A364  [arm]  addr=0x0210A364 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_create, heap_alloc
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A364:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210A364 f8432de9
    sub      sp, sp, #0x30            @ 0210A368 30d04de2
    mov      r5, #0                   @ 0210A36C 0050a0e3
    mov      r2, #0x41                @ 0210A370 4120a0e3
    mov      r1, #1                   @ 0210A374 0110a0e3
    mov      r8, r0                   @ 0210A378 0080a0e1
    str      r2, [sp, #0xc]           @ 0210A37C 0c208de5
    str      r5, [sp, #0x10]          @ 0210A380 10508de5
    str      r5, [sp, #0x14]          @ 0210A384 14508de5
    strb     r1, [sp, #0x25]          @ 0210A388 2510cde5
    ldr      r1, [r8, #0x20]          @ 0210A38C 201098e5
    add      r4, sp, #0xc             @ 0210A390 0c408de2
    tst      r1, #4                   @ 0210A394 040011e3
    mov      r0, #0x18                @ 0210A398 1800a0e3
    movne    r0, #0x17                @ 0210A39C 1700a013
    mov      r3, r5                   @ 0210A3A0 0530a0e1
    mov      r1, #1                   @ 0210A3A4 0110a0e3
    mov      r2, #0xf                 @ 0210A3A8 0f20a0e3
    str      r4, [sp]                 @ 0210A3AC 00408de5
    bl       obj_create               @ 0210A3B0 7de9fdeb
    sub      r3, r5, #1               @ 0210A3B4 013045e2
    mov      r2, #0x23                @ 0210A3B8 2320a0e3
    strh     r2, [r8, #0x44]          @ 0210A3BC b424c8e1
    ldr      r1, [pc, #0x128]         @ 0210A3C0 28119fe5
    str      r3, [r8, #0x38]          @ 0210A3C4 383088e5
    str      r0, [r8, #0x34]          @ 0210A3C8 340088e5
    ldr      r0, [r1]                 @ 0210A3CC 000091e5
    mov      r1, #0xd2                @ 0210A3D0 d210a0e3
    mov      r2, #4                   @ 0210A3D4 0420a0e3
    bl       heap_alloc               @ 0210A3D8 bb78fceb
    movs     r4, r0                   @ 0210A3DC 0040b0e1
    beq      loc_0210A3E8             @ 0210A3E0 0000000a
    .thumb
    itete    mi                       @ 0210A3E4 4bbf
    .hword   0xEBFD              @ 0210A3E6
    .arm
loc_0210A3E8:
    str      r4, [r8, #0x48]          @ 0210A3E8 484088e5
    mov      r6, #0                   @ 0210A3EC 0060a0e3
    mov      r4, #0x23                @ 0210A3F0 2340a0e3
    mov      sb, #6                   @ 0210A3F4 0690a0e3

@ ======================================================================
@ sub_0210A3F8  [arm]  addr=0x0210A3F8 size=0x100  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CF544, species_get_info, sub_02106018, sub_0210A3F8, sub_020ECC44, msg_get_string, sub_020ECEE0, sub_020DFEAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A3F8:
    .arm
    mul      r7, r6, sb               @ 0210A3F8 960907e0
    ldr      r1, [r8, #0x48]          @ 0210A3FC 481098e5
    mov      r0, r6                   @ 0210A400 0600a0e1
    strh     r6, [r1, r7]             @ 0210A404 b76081e1
    ldr      r1, [r8, #0x48]          @ 0210A408 481098e5
    add      r1, r1, r7               @ 0210A40C 071081e0
    strh     r5, [r1, #2]             @ 0210A410 b250c1e1
    ldr      r1, [r8, #0x48]          @ 0210A414 481098e5
    add      r1, r1, r7               @ 0210A418 071081e0
    strh     r4, [r1, #4]             @ 0210A41C b440c1e1
    bl       sub_020CF544             @ 0210A420 4714ffeb
    ldr      r1, [r8, #0x48]          @ 0210A424 481098e5
    ldrsh    r2, [r0, #4]             @ 0210A428 f420d0e1
    add      r1, r1, r7               @ 0210A42C 071081e0
    strh     r2, [r1, #2]             @ 0210A430 b220c1e1
    ldrsh    r0, [r0, #8]             @ 0210A434 f800d0e1
    bl       species_get_info         @ 0210A438 e688feeb
    cmp      r0, #0                   @ 0210A43C 000050e3
    ldrne    r0, [r0]                 @ 0210A440 00009015
    cmpne    r0, #0                   @ 0210A444 00005013
    beq      loc_0210A464             @ 0210A448 0500000a
    ldrsb    r0, [r0, #3]             @ 0210A44C d300d0e1
    mov      r1, r5                   @ 0210A450 0510a0e1
    bl       sub_02106018             @ 0210A454 efeeffeb
    ldr      r1, [r8, #0x48]          @ 0210A458 481098e5
    add      r1, r1, r7               @ 0210A45C 071081e0
    strh     r0, [r1, #4]             @ 0210A460 b400c1e1
loc_0210A464:
    add      r6, r6, #1               @ 0210A464 016086e2
    cmp      r6, #0x23                @ 0210A468 230056e3
    blt      sub_0210A3F8             @ 0210A46C e1ffffba
    mvn      r0, #0                   @ 0210A470 0000e0e3
    str      r0, [sp]                 @ 0210A474 00008de5
    mov      r4, #1                   @ 0210A478 0140a0e3
    mov      r0, #3                   @ 0210A47C 0300a0e3
    str      r0, [sp, #4]             @ 0210A480 04008de5
    mov      r0, r5                   @ 0210A484 0500a0e1
    mov      r1, r4                   @ 0210A488 0410a0e1
    mov      r2, r4                   @ 0210A48C 0420a0e1
    mov      r3, r5                   @ 0210A490 0530a0e1
    str      r5, [sp, #8]             @ 0210A494 08508de5
    bl       sub_020ECC44             @ 0210A498 e989ffeb
    str      r0, [r8, #0x40]          @ 0210A49C 400088e5
    ldrh     r2, [r0, #0x12]          @ 0210A4A0 b221d0e1
    mov      r1, #0x4b                @ 0210A4A4 4b10a0e3
    orr      r2, r2, #3               @ 0210A4A8 032082e3
    strh     r2, [r0, #0x12]          @ 0210A4AC b221c0e1
    ldr      r0, [r8, #0x1c]          @ 0210A4B0 1c0098e5
    bl       msg_get_string           @ 0210A4B4 ec6cfeeb
    mov      r1, r0                   @ 0210A4B8 0010a0e1
    ldr      r0, [r8, #0x40]          @ 0210A4BC 400098e5
    bl       sub_020ECEE0             @ 0210A4C0 868affeb
    mov      r2, r4                   @ 0210A4C4 0420a0e1
    mov      r4, #0xf                 @ 0210A4C8 0f40a0e3
    ldr      r1, [pc, #0x20]          @ 0210A4CC 20109fe5 | ptr 0x021454F8
    mov      r0, r5                   @ 0210A4D0 0500a0e1
    mov      r3, r4                   @ 0210A4D4 0430a0e1
    str      r5, [sp]                 @ 0210A4D8 00508de5
    bl       sub_020DFEAC             @ 0210A4DC 7256ffeb
    str      r0, [r8, #0x3c]          @ 0210A4E0 3c0088e5
    str      r4, [r8, #0x4c]          @ 0210A4E4 4c4088e5
    add      sp, sp, #0x30            @ 0210A4E8 30d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210A4EC f883bde8
    .word    0x02173614          @ 0210A4F0
    .word    0x021454F8          @ 0210A4F4

@ ======================================================================
@ sub_0210A4F8  [arm]  addr=0x0210A4F8 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020ECE34, alloc_count_dec, heap_free, sub_020DFFD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A4F8:
    .arm
    push     {r3, r4, r5, lr}         @ 0210A4F8 38402de9
    mov      r5, r0                   @ 0210A4FC 0050a0e1
    ldr      r0, [r5, #0x34]          @ 0210A500 340095e5
    mvn      r4, #0                   @ 0210A504 0040e0e3
    cmp      r0, r4                   @ 0210A508 040050e1
    beq      loc_0210A518             @ 0210A50C 0100000a
    bl       obj_destroy              @ 0210A510 23eafdeb
    str      r4, [r5, #0x34]          @ 0210A514 344085e5
loc_0210A518:
    ldr      r0, [r5, #0x40]          @ 0210A518 400095e5
    cmp      r0, #0                   @ 0210A51C 000050e3
    beq      loc_0210A530             @ 0210A520 0200000a
    bl       sub_020ECE34             @ 0210A524 428affeb
    mov      r0, #0                   @ 0210A528 0000a0e3
    str      r0, [r5, #0x40]          @ 0210A52C 400085e5
loc_0210A530:
    ldr      r4, [r5, #0x48]          @ 0210A530 484095e5
    cmp      r4, #0                   @ 0210A534 000054e3
    beq      loc_0210A55C             @ 0210A538 0700000a
    beq      loc_0210A544             @ 0210A53C 0000000a
    bl       alloc_count_dec          @ 0210A540 fabefdeb
loc_0210A544:
    ldr      r0, [pc, #0x24]          @ 0210A544 24009fe5
    mov      r1, r4                   @ 0210A548 0410a0e1
    ldr      r0, [r0]                 @ 0210A54C 000090e5
    bl       heap_free                @ 0210A550 6978fceb
    mov      r0, #0                   @ 0210A554 0000a0e3
    str      r0, [r5, #0x48]          @ 0210A558 480085e5
loc_0210A55C:
    ldr      r0, [r5, #0x3c]          @ 0210A55C 3c0095e5
    bl       sub_020DFFD8             @ 0210A560 9c56ffeb
    mvn      r0, #0                   @ 0210A564 0000e0e3
    str      r0, [r5, #0x3c]          @ 0210A568 3c0085e5
    pop      {r3, r4, r5, pc}         @ 0210A56C 3880bde8
    .word    0x02173614          @ 0210A570

@ ======================================================================
@ sub_0210A574  [arm]  addr=0x0210A574 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02092E88, sub_02092ECC, sub_02092EF8, thunk_020930A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A574:
    .arm
    push     {r3, r4, r5, lr}         @ 0210A574 38402de9
    sub      sp, sp, #0x48            @ 0210A578 48d04de2
    mov      r5, #0x200               @ 0210A57C 025ca0e3
    mov      r4, r0                   @ 0210A580 0040a0e1
    mov      r0, r5                   @ 0210A584 0500a0e1
    bl       sub_02092E88             @ 0210A588 3e22feeb
    mov      r3, #0                   @ 0210A58C 0030a0e3
    mov      r0, #2                   @ 0210A590 0200a0e3
    ldr      r2, [pc, #0x7c]          @ 0210A594 7c209fe5 | func pointer
    add      r1, r4, #0x44            @ 0210A598 441084e2
    strh     r5, [sp, #0x18]          @ 0210A59C b851cde1
    str      r3, [sp]                 @ 0210A5A0 00308de5
    str      r2, [sp, #4]             @ 0210A5A4 04208de5
    str      r3, [sp, #8]             @ 0210A5A8 08308de5
    str      r3, [sp, #0x10]          @ 0210A5AC 10308de5
    str      r0, [sp, #0x14]          @ 0210A5B0 14008de5
    strh     r0, [sp, #0x20]          @ 0210A5B4 b002cde1
    strh     r3, [sp, #0x1a]          @ 0210A5B8 ba31cde1
    strh     r3, [sp, #0x1c]          @ 0210A5BC bc31cde1
    str      r1, [sp, #0xc]           @ 0210A5C0 0c108de5
    ldrsh    r1, [r4, #0x44]          @ 0210A5C4 f414d4e1
    mov      r5, #1                   @ 0210A5C8 0150a0e3
    mov      r0, #4                   @ 0210A5CC 0400a0e3
    strh     r0, [sp, #0x26]          @ 0210A5D0 b602cde1
    strh     r1, [sp, #0x22]          @ 0210A5D4 b212cde1
    strh     r5, [sp, #0x24]          @ 0210A5D8 b452cde1
    ldr      r2, [r4, #0x24]          @ 0210A5DC 242094e5
    add      r0, sp, #0               @ 0210A5E0 00008de2
    ldrsh    r1, [r2, #0xa]           @ 0210A5E4 fa10d2e1
    strh     r1, [sp, #0x28]          @ 0210A5E8 b812cde1
    ldrsh    r1, [r2, #0xc]           @ 0210A5EC fc10d2e1
    strh     r1, [sp, #0x2a]          @ 0210A5F0 ba12cde1
    strh     r5, [sp, #0x2c]          @ 0210A5F4 bc52cde1
    strh     r5, [sp, #0x34]          @ 0210A5F8 b453cde1
    str      r3, [sp, #0x30]          @ 0210A5FC 30308de5
    bl       sub_02092ECC             @ 0210A600 3122feeb
    bl       sub_02092EF8             @ 0210A604 3b22feeb
    mov      r0, r5                   @ 0210A608 0500a0e1
    bl       thunk_020930A8           @ 0210A60C a522feeb
    add      sp, sp, #0x48            @ 0210A610 48d08de2
    pop      {r3, r4, r5, pc}         @ 0210A614 3880bde8
    .word    0x0210A6A0          @ 0210A618 | func pointer -> sub_0210A6A0

@ ======================================================================
@ sub_0210A61C  [arm]  addr=0x0210A61C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020930E4, thunk_02092F3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A61C:
    .arm
    push     {r3, lr}                 @ 0210A61C 08402de9
    bl       thunk_020930E4           @ 0210A620 af22feeb
    cmp      r0, #0                   @ 0210A624 000050e3
    popeq    {r3, pc}                 @ 0210A628 0880bd08
    bl       thunk_02092F3C           @ 0210A62C 4222feeb
    pop      {r3, pc}                 @ 0210A630 0880bde8

@ ======================================================================
@ sub_0210A634  [arm]  addr=0x0210A634 size=0x6C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0209310C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A634:
    .arm
    push     {r3, r4, r5, lr}         @ 0210A634 38402de9
    mov      r5, r0                   @ 0210A638 0050a0e1
    ldrsh    r0, [r5]                 @ 0210A63C f000d5e1
    mov      r4, r1                   @ 0210A640 0140a0e1
    cmp      r0, #0                   @ 0210A644 000050e3
    bne      loc_0210A66C             @ 0210A648 0700001a
    mov      r0, #0                   @ 0210A64C 0000a0e3
    mvn      r1, #0                   @ 0210A650 0010e0e3
    str      r1, [r4]                 @ 0210A654 001084e5
    strh     r0, [r4, #8]             @ 0210A658 b800c4e1
    strh     r0, [r4, #0xc]           @ 0210A65C bc00c4e1
    strh     r0, [r4, #0xa]           @ 0210A660 ba00c4e1
    strh     r0, [r4, #0xe]           @ 0210A664 be00c4e1
    pop      {r3, r4, r5, pc}         @ 0210A668 3880bde8
loc_0210A66C:
    add      r0, r4, #0xe             @ 0210A66C 0e0084e2
    add      r1, r4, #0xc             @ 0210A670 0c1084e2
    add      r2, r4, #0xa             @ 0210A674 0a2084e2
    bl       sub_0209310C             @ 0210A678 a322feeb
    ldrsh    r2, [r4, #0xc]           @ 0210A67C fc20d4e1
    ldrsh    r1, [r4, #0xa]           @ 0210A680 fa10d4e1
    mov      r0, #6                   @ 0210A684 0600a0e3
    ldr      r3, [r5, #4]             @ 0210A688 043095e5
    add      r1, r2, r1               @ 0210A68C 011082e0
    mul      r0, r1, r0               @ 0210A690 910000e0
    ldrsh    r0, [r3, r0]             @ 0210A694 f00093e1
    str      r0, [r4]                 @ 0210A698 000084e5
    pop      {r3, r4, r5, pc}         @ 0210A69C 3880bde8

@ ======================================================================
@ sub_0210A6A0  [arm]  addr=0x0210A6A0 size=0x9C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02093754, sub_0209310C, thunk_0209320C, sub_02106474, sub_02093398
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210A6A0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0210A6A0 f0432de9
    sub      sp, sp, #0xc             @ 0210A6A4 0cd04de2
    bl       sub_02093754             @ 0210A6A8 2924feeb
    mov      r7, r0                   @ 0210A6AC 0070a0e1
    add      r0, sp, #8               @ 0210A6B0 08008de2
    add      r1, sp, #6               @ 0210A6B4 06108de2
    add      r2, sp, #4               @ 0210A6B8 04208de2
    bl       sub_0209310C             @ 0210A6BC 9222feeb
    ldrsh    r0, [sp, #8]             @ 0210A6C0 f800dde1
    mov      r6, #0                   @ 0210A6C4 0060a0e3
    cmp      r0, #0                   @ 0210A6C8 000050e3
    addle    sp, sp, #0xc             @ 0210A6CC 0cd08dd2
    pople    {r4, r5, r6, r7, r8, sb, pc} @ 0210A6D0 f083bdd8
    mov      r5, r6                   @ 0210A6D4 0650a0e1
    mov      r4, #0x18                @ 0210A6D8 1840a0e3
    mov      r8, #6                   @ 0210A6DC 0680a0e3
loc_0210A6E0:
    ldrsh    r1, [sp, #6]             @ 0210A6E0 f610dde1
    ldr      r2, [r7, #4]             @ 0210A6E4 042097e5
    mov      r0, r6                   @ 0210A6E8 0600a0e1
    add      r1, r6, r1               @ 0210A6EC 011086e0
    mla      sb, r1, r8, r2           @ 0210A6F0 912829e0
    ldrsh    r1, [sb, #4]             @ 0210A6F4 f410d9e1
    bl       thunk_0209320C           @ 0210A6F8 c322feeb
    ldrsh    r0, [sb, #2]             @ 0210A6FC f200d9e1
    bl       sub_02106474             @ 0210A700 5befffeb
    str      r0, [sp]                 @ 0210A704 00008de5
    mov      r0, r6                   @ 0210A708 0600a0e1
    mov      r1, r5                   @ 0210A70C 0510a0e1
    mov      r2, r4                   @ 0210A710 0420a0e1
    mov      r3, r5                   @ 0210A714 0530a0e1
    bl       sub_02093398             @ 0210A718 1e23feeb
    add      r0, r6, #1               @ 0210A71C 010086e2
    lsl      r0, r0, #0x10            @ 0210A720 0008a0e1
    asr      r6, r0, #0x10            @ 0210A724 4068a0e1
    ldrsh    r1, [sp, #8]             @ 0210A728 f810dde1
    cmp      r1, r0, asr #16          @ 0210A72C 400851e1
    bgt      loc_0210A6E0             @ 0210A730 eaffffca
    add      sp, sp, #0xc             @ 0210A734 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0210A738 f083bde8

@ ======================================================================
@ sub_0210A73C  [arm]  addr=0x0210A73C size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF544, heap_alloc, alloc_count_inc, mi_cpu_fill8, sub_0210A94C, sub_0210AB7C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210A73C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0210A73C f8402de9
    mov      r7, r0                   @ 0210A740 0070a0e1
    mov      r6, r1                   @ 0210A744 0160a0e1
    bl       sub_020CF544             @ 0210A748 7d13ffeb
    movs     r4, r0                   @ 0210A74C 0040b0e1
    ldrne    r0, [r4]                 @ 0210A750 00009415
    cmpne    r0, #0                   @ 0210A754 00005013
    moveq    r0, #0                   @ 0210A758 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0210A75C f880bd08
    ldr      r0, [pc, #0x4c]          @ 0210A760 4c009fe5
    mov      r1, #0x21c               @ 0210A764 871fa0e3
    ldr      r0, [r0]                 @ 0210A768 000090e5
    mov      r2, #4                   @ 0210A76C 0420a0e3
    bl       heap_alloc               @ 0210A770 d577fceb
    movs     r5, r0                   @ 0210A774 0050b0e1
    beq      loc_0210A780             @ 0210A778 0000000a
    bl       alloc_count_inc          @ 0210A77C 65befdeb
loc_0210A780:
    mov      r0, r5                   @ 0210A780 0500a0e1
    mov      r1, #0                   @ 0210A784 0010a0e3
    mov      r2, #0x21c               @ 0210A788 872fa0e3
    bl       mi_cpu_fill8             @ 0210A78C fdf5fbeb
    str      r7, [r5]                 @ 0210A790 007085e5
    str      r6, [r5, #4]             @ 0210A794 046085e5
    mov      r0, r5                   @ 0210A798 0500a0e1
    str      r4, [r5, #8]             @ 0210A79C 084085e5
    bl       sub_0210A94C             @ 0210A7A0 690000eb
    mov      r0, r5                   @ 0210A7A4 0500a0e1
    bl       sub_0210AB7C             @ 0210A7A8 f30000eb
    mov      r0, r5                   @ 0210A7AC 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0210A7B0 f880bde8
    .word    0x02173614          @ 0210A7B4

@ ======================================================================
@ sub_0210A7B8  [arm]  addr=0x0210A7B8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210A7B8:
    .arm
    push     {r4, lr}                 @ 0210A7B8 10402de9
    movs     r4, r0                   @ 0210A7BC 0040b0e1
    moveq    r0, #0                   @ 0210A7C0 0000a003
    popeq    {r4, pc}                 @ 0210A7C4 1080bd08
    cmp      r4, #0                   @ 0210A7C8 000054e3
    beq      loc_0210A7D4             @ 0210A7CC 0000000a
    bl       alloc_count_dec          @ 0210A7D0 56befdeb
loc_0210A7D4:
    ldr      r0, [pc, #0x10]          @ 0210A7D4 10009fe5
    mov      r1, r4                   @ 0210A7D8 0410a0e1
    ldr      r0, [r0]                 @ 0210A7DC 000090e5
    bl       heap_free                @ 0210A7E0 c577fceb
    mov      r0, #1                   @ 0210A7E4 0100a0e3
    pop      {r4, pc}                 @ 0210A7E8 1080bde8
    .word    0x02173614          @ 0210A7EC

@ ======================================================================
@ sub_0210A7F0  [arm]  addr=0x0210A7F0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210A7F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210A7F0 f84f2de9
    sub      sp, sp, #8               @ 0210A7F4 08d04de2
    mov      r2, #0                   @ 0210A7F8 0020a0e3
    str      r2, [sp]                 @ 0210A7FC 00208de5
    mov      sl, r0                   @ 0210A800 00a0a0e1
    mov      sb, r1                   @ 0210A804 0190a0e1
    mov      r7, r2                   @ 0210A808 0270a0e1
    mov      r5, #2                   @ 0210A80C 0250a0e3
    mov      r4, #4                   @ 0210A810 0440a0e3
    add      r6, sp, #6               @ 0210A814 06608de2
    add      fp, sp, #4               @ 0210A818 04b08de2

@ ======================================================================
@ sub_0210A81C  [arm]  addr=0x0210A81C size=0x130  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210B094, sub_0210AD3C, sub_0210AFCC, sub_0210A81C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A81C:
    .arm
    add      r0, sl, r7, lsl #1       @ 0210A81C 87008ae0
    add      r0, r0, #0x100           @ 0210A820 010c80e2
    ldrh     r0, [r0, #0x74]          @ 0210A824 b407d0e1
    tst      r0, #1                   @ 0210A828 010010e3
    beq      loc_0210A934             @ 0210A82C 4000000a
    mov      r0, r7                   @ 0210A830 0700a0e1
    mov      r1, r6                   @ 0210A834 0610a0e1
    mov      r2, fp                   @ 0210A838 0b20a0e1
    bl       sub_0210B094             @ 0210A83C 140200eb
    cmp      r0, #0                   @ 0210A840 000050e3
    beq      loc_0210A934             @ 0210A844 3a00000a
    mov      r0, sl                   @ 0210A848 0a00a0e1
    mov      r1, r6                   @ 0210A84C 0610a0e1
    mov      r2, fp                   @ 0210A850 0b20a0e1
    bl       sub_0210AD3C             @ 0210A854 380100eb
    cmp      r0, #0                   @ 0210A858 000050e3
    beq      loc_0210A934             @ 0210A85C 3400000a
    add      r0, sl, r7, lsl #1       @ 0210A860 87008ae0
    add      r0, r0, #0x100           @ 0210A864 010c80e2
    ldrh     r8, [r0, #0x74]          @ 0210A868 b487d0e1
    mov      r1, r5                   @ 0210A86C 0510a0e1
    mov      r2, r4                   @ 0210A870 0420a0e1
    mov      r0, r8                   @ 0210A874 0800a0e1
    mov      r3, sb                   @ 0210A878 0930a0e1
    bl       sub_0210AFCC             @ 0210A87C d20100eb
    add      r1, sl, r7, lsl #1       @ 0210A880 87108ae0
    add      r1, r1, #0x100           @ 0210A884 011c81e2
    strh     r0, [r1, #0x74]          @ 0210A888 b407c1e1
    ldrsb    ip, [sp, #7]             @ 0210A88C d7c0dde1
    mov      r2, #0x3c                @ 0210A890 3c20a0e3
    ldrsb    r0, [sp, #6]             @ 0210A894 d600dde1
    mla      r3, ip, r2, sl           @ 0210A898 9ca223e0
    mov      r2, #0xc                 @ 0210A89C 0c20a0e3
    mla      r2, r0, r2, r3           @ 0210A8A0 903222e0
    ldrh     r0, [r2, #0xc]           @ 0210A8A4 bc00d2e1
    mov      r1, r5                   @ 0210A8A8 0510a0e1
    mov      r2, r4                   @ 0210A8AC 0420a0e1
    mov      r3, sb                   @ 0210A8B0 0930a0e1
    bl       sub_0210AFCC             @ 0210A8B4 c40100eb
    ldrsb    ip, [sp, #7]             @ 0210A8B8 d7c0dde1
    mov      r2, #0x3c                @ 0210A8BC 3c20a0e3
    ldrsb    r3, [sp, #6]             @ 0210A8C0 d630dde1
    mla      r2, ip, r2, sl           @ 0210A8C4 9ca222e0
    mov      ip, #0xc                 @ 0210A8C8 0cc0a0e3
    mla      r2, r3, ip, r2           @ 0210A8CC 932c22e0
    strh     r0, [r2, #0xc]           @ 0210A8D0 bc00c2e1
    ldrsb    ip, [sp, #5]             @ 0210A8D4 d5c0dde1
    mov      r0, #0x3c                @ 0210A8D8 3c00a0e3
    ldrsb    r3, [sp, #4]             @ 0210A8DC d430dde1
    mla      r0, ip, r0, sl           @ 0210A8E0 9ca020e0
    mov      ip, #0xc                 @ 0210A8E4 0cc0a0e3
    mla      r0, r3, ip, r0           @ 0210A8E8 930c20e0
    ldrh     r0, [r0, #0xc]           @ 0210A8EC bc00d0e1
    mov      r1, r5                   @ 0210A8F0 0510a0e1
    mov      r2, r4                   @ 0210A8F4 0420a0e1
    mov      r3, sb                   @ 0210A8F8 0930a0e1
    bl       sub_0210AFCC             @ 0210A8FC b20100eb
    ldrsb    ip, [sp, #5]             @ 0210A900 d5c0dde1
    mov      r2, #0x3c                @ 0210A904 3c20a0e3
    ldrsb    r3, [sp, #4]             @ 0210A908 d430dde1
    mla      r2, ip, r2, sl           @ 0210A90C 9ca222e0
    mov      ip, #0xc                 @ 0210A910 0cc0a0e3
    mla      r2, r3, ip, r2           @ 0210A914 932c22e0
    add      r1, sl, r7, lsl #1       @ 0210A918 87108ae0
    strh     r0, [r2, #0xc]           @ 0210A91C bc00c2e1
    add      r0, r1, #0x100           @ 0210A920 010c81e2
    ldrh     r0, [r0, #0x74]          @ 0210A924 b407d0e1
    cmp      r8, r0                   @ 0210A928 000058e1
    movne    r0, #1                   @ 0210A92C 0100a013
    strne    r0, [sp]                 @ 0210A930 00008d15
loc_0210A934:
    add      r7, r7, #1               @ 0210A934 017087e2
    cmp      r7, #0x53                @ 0210A938 530057e3
    blt      sub_0210A81C             @ 0210A93C b6ffffba
    ldr      r0, [sp]                 @ 0210A940 00009de5
    add      sp, sp, #8               @ 0210A944 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210A948 f88fbde8

@ ======================================================================
@ sub_0210A94C  [arm]  addr=0x0210A94C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210A94C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210A94C f84f2de9
    mov      fp, r0                   @ 0210A950 00b0a0e1
    mov      sl, #0                   @ 0210A954 00a0a0e3
    mov      r1, sl                   @ 0210A958 0a10a0e1
    add      r0, fp, #0xc             @ 0210A95C 0c008be2
    .thumb
loc_0210A960:
    cmp      r7, #0x5a                @ 0210A960 5a2f
    b        loc_0210B0A6             @ 0210A962 a0e3

