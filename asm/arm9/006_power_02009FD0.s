@ FILE 006_power_02009FD0.s  addr=0x02009FD0-0x0200AEDC  category=power
@ Mostly: Power control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ power_02009FD0  [arm]  addr=0x02009FD0 size=0x28  category=power
@   - Accesses hardware: POSTFLG/POWCNT
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
power_02009FD0:
    .arm
    sub      r3, r0, #9               @ 02009FD0 093040e2
    cmp      r3, #0x1a                @ 02009FD4 1a0053e3
    mov      r0, #0                   @ 02009FD8 0000a0e3
    bxhi     lr                       @ 02009FDC 1eff2f81
    ldr      r1, [pc, #0xc]           @ 02009FE0 0c109fe5 | HW: POSTFLG/POWCNT
    mov      r2, #1                   @ 02009FE4 0120a0e3
    tst      r1, r2, lsl r3           @ 02009FE8 120311e1
    movne    r0, r2                   @ 02009FEC 0200a011
    bx       lr                       @ 02009FF0 1eff2fe1
    .word    0x0400030F          @ 02009FF4 | HW: POSTFLG/POWCNT

@ ======================================================================
@ power_02009FF8  [arm]  addr=0x02009FF8 size=0xA4  category=power (inferred)
@   - Contains a loop
@   - Calls: os_disable_irq, power_02009FD0, sub_020056FC, os_restore_irq
@   - Called from 6 known site(s)
@ ======================================================================
power_02009FF8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02009FF8 f0412de9
    mov      r7, r0                   @ 02009FFC 0070a0e1
    mov      r6, r1                   @ 0200A000 0160a0e1
    bl       os_disable_irq           @ 0200A004 baf4ffeb
    ldr      r5, [r7, #8]             @ 0200A008 085097e5
    mov      r4, r0                   @ 0200A00C 0040a0e1
    cmp      r5, #0                   @ 0200A010 000055e3
    beq      loc_0200A050             @ 0200A014 0d00000a
    ldr      r0, [r5, #8]             @ 0200A018 080095e5
    add      r1, r5, #8               @ 0200A01C 081085e2
    cmp      r0, #0                   @ 0200A020 000050e3
    beq      loc_0200A048             @ 0200A024 0700000a
loc_0200A028:
    cmp      r0, r7                   @ 0200A028 070050e1
    ldreq    r0, [r7]                 @ 0200A02C 00009705
    streq    r0, [r1]                 @ 0200A030 00008105
    beq      loc_0200A048             @ 0200A034 0300000a
    mov      r1, r0                   @ 0200A038 0010a0e1
    ldr      r0, [r0]                 @ 0200A03C 000090e5
    cmp      r0, #0                   @ 0200A040 000050e3
    bne      loc_0200A028             @ 0200A044 f7ffff1a
loc_0200A048:
    mov      r0, #0                   @ 0200A048 0000a0e3
    str      r0, [r7]                 @ 0200A04C 000087e5
loc_0200A050:
    ldr      r0, [r7, #0xc]           @ 0200A050 0c0097e5
    lsr      r0, r0, #8               @ 0200A054 2004a0e1
    and      r8, r0, #0xff            @ 0200A058 ff8000e2
    mov      r0, r8                   @ 0200A05C 0800a0e1
    bl       power_02009FD0           @ 0200A060 daffffeb
    cmp      r0, #0                   @ 0200A064 000050e3
    bne      loc_0200A078             @ 0200A068 0200001a
    cmp      r5, #0                   @ 0200A06C 000055e3
    strne    r8, [r5, #0x18]          @ 0200A070 18808515
    strne    r6, [r5, #0x1c]          @ 0200A074 1c608515
loc_0200A078:
    ldr      r1, [r7, #0xc]           @ 0200A078 0c1097e5
    add      r0, r7, #0x18            @ 0200A07C 180087e2
    bic      r1, r1, #0xcf            @ 0200A080 cf10c1e3
    str      r6, [r7, #0x14]          @ 0200A084 146087e5
    str      r1, [r7, #0xc]           @ 0200A088 0c1087e5
    bl       sub_020056FC             @ 0200A08C 9aedffeb
    mov      r0, r4                   @ 0200A090 0400a0e1
    bl       os_restore_irq           @ 0200A094 9bf4ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 0200A098 f081bde8

@ ======================================================================
@ power_0200A09C  [arm]  addr=0x0200A09C size=0x58  category=power (inferred)
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
power_0200A09C:
    .arm
    push     {r3, r4, r5, lr}         @ 0200A09C 38402de9
    mov      r5, r0                   @ 0200A0A0 0050a0e1
    cmp      r1, #0x100               @ 0200A0A4 010c51e3
    bne      loc_0200A0EC             @ 0200A0A8 0f00001a
    bl       os_disable_irq           @ 0200A0AC 90f4ffeb
    ldr      r1, [r5, #0xc]           @ 0200A0B0 0c1095e5
    mov      r4, r0                   @ 0200A0B4 0040a0e1
    tst      r1, #8                   @ 0200A0B8 080011e3
    bne      loc_0200A0D4             @ 0200A0BC 0400001a
loc_0200A0C0:
    add      r0, r5, #0x18            @ 0200A0C0 180085e2
    bl       sub_020056AC             @ 0200A0C4 78edffeb
    ldr      r0, [r5, #0xc]           @ 0200A0C8 0c0095e5
    tst      r0, #8                   @ 0200A0CC 080010e3
    beq      loc_0200A0C0             @ 0200A0D0 faffff0a
loc_0200A0D4:
    mov      r0, r4                   @ 0200A0D4 0400a0e1
    bl       os_restore_irq           @ 0200A0D8 8af4ffeb
    ldr      r0, [r5, #0xc]           @ 0200A0DC 0c0095e5
    ldr      r1, [r5, #0x14]          @ 0200A0E0 141095e5
    bic      r0, r0, #8               @ 0200A0E4 0800c0e3
    str      r0, [r5, #0xc]           @ 0200A0E8 0c0085e5
loc_0200A0EC:
    mov      r0, r1                   @ 0200A0EC 0100a0e1
    pop      {r3, r4, r5, pc}         @ 0200A0F0 3880bde8

@ ======================================================================
@ power_0200A0F4  [arm]  addr=0x0200A0F4 size=0x380  category=power (inferred)
@   - General logic (not yet identified)
@   - Calls: power_02009FD0, power_0200A09C, power_02009FF8
@   - Called from 5 known site(s)
@ ======================================================================
power_0200A0F4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0200A0F4 78402de9
    sub      sp, sp, #4               @ 0200A0F8 04d04de2
    mov      r5, r0                   @ 0200A0FC 0050a0e1
    ldr      r0, [r5, #8]             @ 0200A100 080095e5
    mov      r4, r1                   @ 0200A104 0140a0e1
    cmp      r4, #0x23                @ 0200A108 230054e3
    ldr      ip, [r0, #0x24]          @ 0200A10C 24c090e5
    movhs    r6, #4                   @ 0200A110 0460a023
    bhs      loc_0200A424             @ 0200A114 c200002a
    ldr      r1, [ip, r4, lsl #2]     @ 0200A118 04119ce7
    cmp      r1, #0                   @ 0200A11C 000051e3
    moveq    r6, #4                   @ 0200A120 0460a003
    beq      loc_0200A424             @ 0200A124 be00000a
    cmp      r4, #0x22                @ 0200A128 220054e3
    addls    pc, pc, r4, lsl #2       @ 0200A12C 04f18f90
    b        loc_0200A420             @ 0200A130 ba0000ea
    .word    0xEA000021          @ 0200A134
    .word    0xEA000025          @ 0200A138
    .word    0xEA000027          @ 0200A13C
    .word    0xEA00002C          @ 0200A140
    .word    0xEA000032          @ 0200A144
    .word    0xEA000038          @ 0200A148
    .word    0xEA00003E          @ 0200A14C
    .word    0xEA000040          @ 0200A150
    .word    0xEA000045          @ 0200A154
    .word    0xEA000047          @ 0200A158
    .word    0xEA00004B          @ 0200A15C
    .word    0xEA00004F          @ 0200A160
    .word    0xEA000053          @ 0200A164
    .word    0xEA000057          @ 0200A168
    .word    0xEA00005D          @ 0200A16C
    .word    0xEA000060          @ 0200A170
    .word    0xEA000062          @ 0200A174
    .word    0xEA000064          @ 0200A178
    .word    0xEA000068          @ 0200A17C
    .word    0xEA00006C          @ 0200A180
    .word    0xEA00006F          @ 0200A184
    .word    0xEA000071          @ 0200A188
    .word    0xEA000075          @ 0200A18C
    .word    0xEA00007A          @ 0200A190
    .word    0xEA00007C          @ 0200A194
    .word    0xEA00007E          @ 0200A198
    .word    0xEA000081          @ 0200A19C
    .word    0xEA000083          @ 0200A1A0
    .word    0xEA000088          @ 0200A1A4
    .word    0xEA00009C          @ 0200A1A8
    .word    0xEA00008A          @ 0200A1AC
    .word    0xEA00008B          @ 0200A1B0
    .word    0xEA00008D          @ 0200A1B4
    .word    0xEA000093          @ 0200A1B8
    .word    0xEA000094          @ 0200A1BC
    .word    0xE5953010          @ 0200A1C0
    .word    0xE59CC000          @ 0200A1C4
    .word    0xE4932004          @ 0200A1C8
    .word    0xE1A01005          @ 0200A1CC
    .word    0xEA000006          @ 0200A1D0
    .word    0xE5953010          @ 0200A1D4
    .word    0xE59CC004          @ 0200A1D8
    .word    0xEAFFFFF9          @ 0200A1DC
    .word    0xE5951010          @ 0200A1E0
    .word    0xE59CC008          @ 0200A1E4
    .word    0xE891000C          @ 0200A1E8
    .word    0xE1A01005          @ 0200A1EC
    .word    0xE12FFF3C          @ 0200A1F0
    .word    0xEA000004          @ 0200A1F4
    .word    0xE5951010          @ 0200A1F8
    .word    0xE59C300C          @ 0200A1FC
    .word    0xE5912000          @ 0200A200
    .word    0xE1A01005          @ 0200A204
    .word    0xE12FFF33          @ 0200A208
    .word    0xE1A06000          @ 0200A20C
    .word    0xEA000083          @ 0200A210
    .word    0xE5952010          @ 0200A214
    .word    0xE592100C          @ 0200A218
    .word    0xE2823008          @ 0200A21C
    .word    0xE58D1000          @ 0200A220
    .word    0xE8920006          @ 0200A224
    .word    0xE59CC010          @ 0200A228
    .word    0xEAFFFFE7          @ 0200A22C
    .word    0xE5953010          @ 0200A230
    .word    0xE1A01005          @ 0200A234
    .word    0xE2832008          @ 0200A238
    .word    0xE58D2000          @ 0200A23C
    .word    0xE893000C          @ 0200A240
    .word    0xE59CC014          @ 0200A244
    .word    0xEAFFFFE0          @ 0200A248
    .word    0xE5951010          @ 0200A24C
    .word    0xE59CC018          @ 0200A250
    .word    0xEAFFFFE3          @ 0200A254
    .word    0xE5953010          @ 0200A258
    .word    0xE1A01005          @ 0200A25C
    .word    0xE58D3000          @ 0200A260
    .word    0xE993000C          @ 0200A264
    .word    0xE59CC01C          @ 0200A268
    .word    0xEAFFFFD7          @ 0200A26C
    .word    0xE59C2020          @ 0200A270
    .word    0xE1A01005          @ 0200A274
    .word    0xEA000030          @ 0200A278
    .word    0xE59C1024          @ 0200A27C
    .word    0xE12FFF31          @ 0200A280
    .word    0xE28DD004          @ 0200A284
    .word    0xE3A00000          @ 0200A288
    .word    0xE8BD8078          @ 0200A28C
    .word    0xE59C1028          @ 0200A290
    .word    0xE12FFF31          @ 0200A294
    .word    0xE28DD004          @ 0200A298
    .word    0xE3A00000          @ 0200A29C
    .word    0xE8BD8078          @ 0200A2A0
    .word    0xE59C102C          @ 0200A2A4
    .word    0xE12FFF31          @ 0200A2A8
    .word    0xE28DD004          @ 0200A2AC
    .word    0xE3A00000          @ 0200A2B0
    .word    0xE8BD8078          @ 0200A2B4
    .word    0xE59C1030          @ 0200A2B8
    .word    0xE12FFF31          @ 0200A2BC
    .word    0xE28DD004          @ 0200A2C0
    .word    0xE3A00000          @ 0200A2C4
    .word    0xE8BD8078          @ 0200A2C8
    .word    0xE5953010          @ 0200A2CC
    .word    0xE1A01005          @ 0200A2D0
    .word    0xE5932008          @ 0200A2D4
    .word    0xE58D2000          @ 0200A2D8
    .word    0xE893000C          @ 0200A2DC
    .word    0xE59CC034          @ 0200A2E0
    .word    0xEAFFFFB9          @ 0200A2E4
    .word    0xE5952010          @ 0200A2E8
    .word    0xE59CC038          @ 0200A2EC
    .word    0xE5923004          @ 0200A2F0
    .word    0xEAFFFFB4          @ 0200A2F4
    .word    0xE5952010          @ 0200A2F8
    .word    0xE59C303C          @ 0200A2FC
    .word    0xEAFFFFBF          @ 0200A300
    .word    0xE5952010          @ 0200A304
    .word    0xE59C3040          @ 0200A308
    .word    0xEAFFFFFB          @ 0200A30C
    .word    0xE59C1044          @ 0200A310
    .word    0xE12FFF31          @ 0200A314
    .word    0xE28DD004          @ 0200A318
    .word    0xE3A00000          @ 0200A31C
    .word    0xE8BD8078          @ 0200A320
    .word    0xE59C1048          @ 0200A324
    .word    0xE12FFF31          @ 0200A328
    .word    0xE28DD004          @ 0200A32C
    .word    0xE3A00000          @ 0200A330
    .word    0xE8BD8078          @ 0200A334
    .word    0xE5951010          @ 0200A338
    .word    0xE59C204C          @ 0200A33C
    .word    0xE12FFF32          @ 0200A340
    .word    0xEAFFFFAA          @ 0200A344
    .word    0xE5953010          @ 0200A348
    .word    0xE59CC050          @ 0200A34C
    .word    0xEA000012          @ 0200A350
    .word    0xE5952010          @ 0200A354
    .word    0xE59C3054          @ 0200A358
    .word    0xE8920006          @ 0200A35C
    .word    0xE12FFF33          @ 0200A360
    .word    0xEAFFFFA2          @ 0200A364
    .word    0xE5953010          @ 0200A368
    .word    0xE593100C          @ 0200A36C
    .word    0xE58D1000          @ 0200A370
    .word    0xE893000E          @ 0200A374
    .word    0xE59CC058          @ 0200A378
    .word    0xEAFFFF93          @ 0200A37C
    .word    0xE5953010          @ 0200A380
    .word    0xE59CC05C          @ 0200A384
    .word    0xEA000004          @ 0200A388
    .word    0xE5953010          @ 0200A38C
    .word    0xE59CC060          @ 0200A390
    .word    0xEA000001          @ 0200A394
    .word    0xE5953010          @ 0200A398
    .word    0xE59CC064          @ 0200A39C
    .word    0xE893000E          @ 0200A3A0
    .word    0xEAFFFF89          @ 0200A3A4
    .word    0xE5952010          @ 0200A3A8
    .word    0xE59C3068          @ 0200A3AC
    .word    0xEAFFFFE9          @ 0200A3B0
    .word    0xE5953010          @ 0200A3B4
    .word    0xE593100C          @ 0200A3B8
    .word    0xE58D1000          @ 0200A3BC
    .word    0xE893000E          @ 0200A3C0
    .word    0xE59CC06C          @ 0200A3C4
    .word    0xEAFFFF80          @ 0200A3C8
    .word    0xE5951010          @ 0200A3CC
    .word    0xE59C2070          @ 0200A3D0
    .word    0xE5911000          @ 0200A3D4
    .word    0xEAFFFFD8          @ 0200A3D8
    .word    0xE59C2078          @ 0200A3DC
    .word    0xEAFFFFA3          @ 0200A3E0
    .word    0xE5951010          @ 0200A3E4
    .word    0xE59C307C          @ 0200A3E8
    .word    0xEAFFFF83          @ 0200A3EC
    .word    0xE5953010          @ 0200A3F0
    .word    0xE1A01005          @ 0200A3F4
    .word    0xE5932008          @ 0200A3F8
    .word    0xE58D2000          @ 0200A3FC
    .word    0xE893000C          @ 0200A400
    .word    0xE59CC080          @ 0200A404
    .word    0xEAFFFF70          @ 0200A408
    .word    0xE59C2084          @ 0200A40C
    .word    0xEAFFFF97          @ 0200A410
    .word    0xE5951010          @ 0200A414
    .word    0xE59CC088          @ 0200A418
    .word    0xEAFFFF71          @ 0200A41C
loc_0200A420:
    mov      r6, #4                   @ 0200A420 0460a0e3
loc_0200A424:
    mov      r0, r4                   @ 0200A424 0400a0e1
    bl       power_02009FD0           @ 0200A428 e8feffeb
    cmp      r0, #0                   @ 0200A42C 000050e3
    bne      loc_0200A468             @ 0200A430 0c00001a
    ldr      r0, [r5, #0xc]           @ 0200A434 0c0095e5
    tst      r0, #4                   @ 0200A438 040010e3
    beq      loc_0200A454             @ 0200A43C 0400000a
    mov      r0, r5                   @ 0200A440 0500a0e1
    mov      r1, r6                   @ 0200A444 0610a0e1
    bl       power_0200A09C           @ 0200A448 13ffffeb
    mov      r6, r0                   @ 0200A44C 0060a0e1
    b        loc_0200A468             @ 0200A450 040000ea
loc_0200A454:
    cmp      r6, #0x100               @ 0200A454 010c56e3
    beq      loc_0200A468             @ 0200A458 0200000a
    mov      r0, r5                   @ 0200A45C 0500a0e1
    mov      r1, r6                   @ 0200A460 0610a0e1
    bl       power_02009FF8           @ 0200A464 e3feffeb
loc_0200A468:
    mov      r0, r6                   @ 0200A468 0600a0e1
    add      sp, sp, #4               @ 0200A46C 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0200A470 7880bde8

@ ======================================================================
@ sub_0200A474  [arm]  addr=0x0200A474 size=0x1A0  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, power_02009FF8, os_restore_irq, power_0200A0F4, sub_020056FC, sub_0200B2EC
@   - Called from 5 known site(s)
@ ======================================================================
sub_0200A474:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0200A474 f84f2de9
    sub      sp, sp, #0x48            @ 0200A478 48d04de2
    mov      sl, r0                   @ 0200A47C 00a0a0e1
    mov      sb, r1                   @ 0200A480 0190a0e1
    mov      r7, #0                   @ 0200A484 0070a0e3
    bl       os_disable_irq           @ 0200A488 99f3ffeb
    ldr      r1, [sl, #0x14]          @ 0200A48C 14109ae5
    mov      fp, r0                   @ 0200A490 00b0a0e1
    tst      r1, #0x20                @ 0200A494 200011e3
    bicne    r1, r1, #0x20            @ 0200A498 2010c113
    ldrne    r0, [sl, #8]             @ 0200A49C 08009a15
    strne    r1, [sl, #0x14]          @ 0200A4A0 14108a15
    cmpne    r0, #0                   @ 0200A4A4 00005013
    beq      loc_0200A4F0             @ 0200A4A8 1000000a
    mov      r5, r7                   @ 0200A4AC 0750a0e1
    mov      r6, #1                   @ 0200A4B0 0160a0e3
    mov      r4, #3                   @ 0200A4B4 0340a0e3
loc_0200A4B8:
    ldr      r1, [r0, #0xc]           @ 0200A4B8 0c1090e5
    ldr      r8, [r0]                 @ 0200A4BC 008090e5
    tst      r1, #2                   @ 0200A4C0 020011e3
    movne    r1, r6                   @ 0200A4C4 0610a011
    moveq    r1, r5                   @ 0200A4C8 0510a001
    cmp      r1, #0                   @ 0200A4CC 000051e3
    beq      loc_0200A4E4             @ 0200A4D0 0300000a
    mov      r1, r4                   @ 0200A4D4 0410a0e1
    bl       power_02009FF8           @ 0200A4D8 c6feffeb
    cmp      r8, #0                   @ 0200A4DC 000058e3
    ldreq    r8, [sl, #8]             @ 0200A4E0 08809a05
loc_0200A4E4:
    mov      r0, r8                   @ 0200A4E4 0800a0e1
    cmp      r8, #0                   @ 0200A4E8 000058e3
    bne      loc_0200A4B8             @ 0200A4EC f1ffff1a
loc_0200A4F0:
    mov      r0, fp                   @ 0200A4F0 0b00a0e1
    bl       os_restore_irq           @ 0200A4F4 83f3ffeb
    bl       os_disable_irq           @ 0200A4F8 7df3ffeb
    ldr      r1, [sl, #0x14]          @ 0200A4FC 14109ae5
    mov      r4, r0                   @ 0200A500 0040a0e1
    tst      r1, #0x40                @ 0200A504 400011e3
    bne      loc_0200A5A8             @ 0200A508 2600001a
    tst      r1, #8                   @ 0200A50C 080011e3
    bne      loc_0200A5A8             @ 0200A510 2400001a
    ldr      r0, [sl, #8]             @ 0200A514 08009ae5
    cmp      r0, #0                   @ 0200A518 000050e3
    beq      loc_0200A5A8             @ 0200A51C 2100000a
    cmp      sb, #0                   @ 0200A520 000059e3
    beq      loc_0200A534             @ 0200A524 0200000a
    tst      r1, #0x10                @ 0200A528 100011e3
    moveq    r5, #1                   @ 0200A52C 0150a003
    beq      loc_0200A538             @ 0200A530 0000000a
loc_0200A534:
    mov      r5, #0                   @ 0200A534 0050a0e3
loc_0200A538:
    cmp      r5, #0                   @ 0200A538 000055e3
    ldrne    r0, [sl, #0x14]          @ 0200A53C 14009a15
    orrne    r0, r0, #0x10            @ 0200A540 10008013
    strne    r0, [sl, #0x14]          @ 0200A544 14008a15
    mov      r0, r4                   @ 0200A548 0400a0e1
    bl       os_restore_irq           @ 0200A54C 6df3ffeb
    cmp      r5, #0                   @ 0200A550 000055e3
    beq      loc_0200A564             @ 0200A554 0200000a
    ldr      r0, [sl, #8]             @ 0200A558 08009ae5
    mov      r1, #9                   @ 0200A55C 0910a0e3
    bl       power_0200A0F4           @ 0200A560 e3feffeb
loc_0200A564:
    bl       os_disable_irq           @ 0200A564 62f3ffeb
    cmp      sb, #0                   @ 0200A568 000059e3
    cmpeq    r5, #0                   @ 0200A56C 00005503
    ldrne    r7, [sl, #8]             @ 0200A570 08709a15
    mov      r4, r0                   @ 0200A574 0040a0e1
    ldrne    r0, [r7, #0xc]           @ 0200A578 0c009715
    orrne    r0, r0, #0x40            @ 0200A57C 40008013
    strne    r0, [r7, #0xc]           @ 0200A580 0c008715
    cmp      sb, #0                   @ 0200A584 000059e3
    beq      loc_0200A5A4             @ 0200A588 0500000a
    ldr      r0, [r7, #0xc]           @ 0200A58C 0c0097e5
    tst      r0, #4                   @ 0200A590 040010e3
    beq      loc_0200A5A4             @ 0200A594 0200000a
    add      r0, r7, #0x18            @ 0200A598 180087e2
    bl       sub_020056FC             @ 0200A59C 56ecffeb
    mov      r7, #0                   @ 0200A5A0 0070a0e3
loc_0200A5A4:
    b        loc_0200A600             @ 0200A5A4 150000ea
loc_0200A5A8:
    cmp      sb, #0                   @ 0200A5A8 000059e3
    beq      loc_0200A600             @ 0200A5AC 1300000a
    tst      r1, #0x10                @ 0200A5B0 100011e3
    beq      loc_0200A5E0             @ 0200A5B4 0900000a
    add      r5, sp, #0               @ 0200A5B8 00508de2
    mov      r0, r5                   @ 0200A5BC 0500a0e1
    bl       sub_0200B2EC             @ 0200A5C0 490300eb
    str      sl, [sp, #8]             @ 0200A5C4 08a08de5
    ldr      r1, [sl, #0x14]          @ 0200A5C8 14109ae5
    mov      r0, r5                   @ 0200A5CC 0500a0e1
    bic      r2, r1, #0x10            @ 0200A5D0 1020c1e3
    mov      r1, #0xa                 @ 0200A5D4 0a10a0e3
    str      r2, [sl, #0x14]          @ 0200A5D8 14208ae5
    bl       power_0200A0F4           @ 0200A5DC c4feffeb
loc_0200A5E0:
    ldr      r0, [sl, #0x14]          @ 0200A5E0 14009ae5
    tst      r0, #0x40                @ 0200A5E4 400010e3
    beq      loc_0200A600             @ 0200A5E8 0400000a
    bic      r0, r0, #0x40            @ 0200A5EC 4000c0e3
    orr      r1, r0, #8               @ 0200A5F0 081080e3
    add      r0, sl, #0xc             @ 0200A5F4 0c008ae2
    str      r1, [sl, #0x14]          @ 0200A5F8 14108ae5
    bl       sub_020056FC             @ 0200A5FC 3eecffeb
loc_0200A600:
    mov      r0, r4                   @ 0200A600 0400a0e1
    bl       os_restore_irq           @ 0200A604 3ff3ffeb
    mov      r0, r7                   @ 0200A608 0700a0e1
    add      sp, sp, #0x48            @ 0200A60C 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0200A610 f88fbde8

@ ======================================================================
@ sub_0200A614  [arm]  addr=0x0200A614 size=0x84  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056FC, os_restore_irq, power_0200A0F4, sub_0200A474
@   - Called from 4 known site(s)
@ ======================================================================
sub_0200A614:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0200A614 f0412de9
    movs     r5, r0                   @ 0200A618 0050b0e1
    ldr      r4, [r5, #8]             @ 0200A61C 084095e5
    popeq    {r4, r5, r6, r7, r8, pc} @ 0200A620 f081bd08
    mov      r7, #0                   @ 0200A624 0070a0e3
    mov      r6, #1                   @ 0200A628 0160a0e3
loc_0200A62C:
    bl       os_disable_irq           @ 0200A62C 30f3ffeb
    ldr      r1, [r5, #0xc]           @ 0200A630 0c1095e5
    mov      r8, r0                   @ 0200A634 0080a0e1
    orr      r0, r1, #0x40            @ 0200A638 400081e3
    str      r0, [r5, #0xc]           @ 0200A63C 0c0085e5
    tst      r0, #4                   @ 0200A640 040010e3
    beq      loc_0200A654             @ 0200A644 0200000a
    add      r0, r5, #0x18            @ 0200A648 180085e2
    bl       sub_020056FC             @ 0200A64C 2aecffeb
    mov      r5, r7                   @ 0200A650 0750a0e1
loc_0200A654:
    mov      r0, r8                   @ 0200A654 0800a0e1
    bl       os_restore_irq           @ 0200A658 2af3ffeb
    cmp      r5, #0                   @ 0200A65C 000055e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 0200A660 f081bd08
    ldr      r1, [r5, #0xc]           @ 0200A664 0c1095e5
    mov      r0, r5                   @ 0200A668 0500a0e1
    lsr      r1, r1, #8               @ 0200A66C 2114a0e1
    and      r1, r1, #0xff            @ 0200A670 ff1001e2
    bl       power_0200A0F4           @ 0200A674 9efeffeb
    cmp      r0, #0x100               @ 0200A678 010c50e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 0200A67C f081bd08
    mov      r0, r4                   @ 0200A680 0400a0e1
    mov      r1, r6                   @ 0200A684 0610a0e1
    bl       sub_0200A474             @ 0200A688 79ffffeb
    movs     r5, r0                   @ 0200A68C 0050b0e1
    bne      loc_0200A62C             @ 0200A690 e5ffff1a
    pop      {r4, r5, r6, r7, r8, pc} @ 0200A694 f081bde8

@ ======================================================================
@ sub_0200A698  [arm]  addr=0x0200A698 size=0x84  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq, power_0200A0F4, power_02009FF8, sub_0200A474, sub_0200A614
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200A698:
    .arm
    push     {r3, r4, r5, lr}         @ 0200A698 38402de9
    mov      r5, r0                   @ 0200A69C 0050a0e1
    bl       os_disable_irq           @ 0200A6A0 13f3ffeb
    mov      r4, r0                   @ 0200A6A4 0040a0e1
    b        loc_0200A6B4             @ 0200A6A8 010000ea
loc_0200A6AC:
    add      r0, r5, #0x18            @ 0200A6AC 180085e2
    bl       sub_020056AC             @ 0200A6B0 fdebffeb
loc_0200A6B4:
    ldr      r0, [r5, #0xc]           @ 0200A6B4 0c0095e5
    tst      r0, #0x40                @ 0200A6B8 400010e3
    bne      loc_0200A6C8             @ 0200A6BC 0100001a
    tst      r0, #1                   @ 0200A6C0 010010e3
    bne      loc_0200A6AC             @ 0200A6C4 f8ffff1a
loc_0200A6C8:
    mov      r0, r4                   @ 0200A6C8 0400a0e1
    bl       os_restore_irq           @ 0200A6CC 0df3ffeb
    ldr      r0, [r5, #0xc]           @ 0200A6D0 0c0095e5
    tst      r0, #0x40                @ 0200A6D4 400010e3
    popeq    {r3, r4, r5, pc}         @ 0200A6D8 3880bd08
    ldr      r1, [r5, #0xc]           @ 0200A6DC 0c1095e5
    mov      r0, r5                   @ 0200A6E0 0500a0e1
    lsr      r1, r1, #8               @ 0200A6E4 2114a0e1
    and      r1, r1, #0xff            @ 0200A6E8 ff1001e2
    ldr      r4, [r5, #8]             @ 0200A6EC 084095e5
    bl       power_0200A0F4           @ 0200A6F0 7ffeffeb
    mov      r1, r0                   @ 0200A6F4 0010a0e1
    mov      r0, r5                   @ 0200A6F8 0500a0e1
    bl       power_02009FF8           @ 0200A6FC 3dfeffeb
    mov      r0, r4                   @ 0200A700 0400a0e1
    mov      r1, #1                   @ 0200A704 0110a0e3
    bl       sub_0200A474             @ 0200A708 59ffffeb
    cmp      r0, #0                   @ 0200A70C 000050e3
    popeq    {r3, r4, r5, pc}         @ 0200A710 3880bd08
    bl       sub_0200A614             @ 0200A714 beffffeb
    pop      {r3, r4, r5, pc}         @ 0200A718 3880bde8

@ ======================================================================
@ sub_0200A71C  [arm]  addr=0x0200A71C size=0x138  category=unknown
@   - Contains a loop
@   - Calls: cache_mpu_020076A4, os_disable_irq, power_02009FF8, os_restore_irq, sub_0200A474, sub_0200A698, sub_0200A614
@   - Called from 10 known site(s)
@ ======================================================================
sub_0200A71C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0200A71C f8432de9
    mov      sb, r0                   @ 0200A720 0090a0e1
    ldr      r0, [sb, #0xc]           @ 0200A724 0c0099e5
    mov      r6, #0                   @ 0200A728 0060a0e3
    tst      r0, #1                   @ 0200A72C 010010e3
    mov      r7, r6                   @ 0200A730 0670a0e1
    movne    r0, #1                   @ 0200A734 0100a013
    moveq    r0, r7                   @ 0200A738 0700a001
    mov      r5, r1                   @ 0200A73C 0150a0e1
    mov      r8, r2                   @ 0200A740 0280a0e1
    ldr      r4, [sb, #8]             @ 0200A744 084099e5
    cmp      r0, #0                   @ 0200A748 000050e3
    beq      loc_0200A754             @ 0200A74C 0000000a
    bl       cache_mpu_020076A4       @ 0200A750 d3f3ffeb
loc_0200A754:
    cmp      r4, #0                   @ 0200A754 000054e3
    moveq    r0, #6                   @ 0200A758 0600a003
    streq    r0, [sb, #0x14]          @ 0200A75C 14008905
    moveq    r0, #0                   @ 0200A760 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0200A764 f883bd08
    ldr      r0, [sb, #0xc]           @ 0200A768 0c0099e5
    mov      r1, #2                   @ 0200A76C 0210a0e3
    bic      r0, r0, #0xff00          @ 0200A770 ff0cc0e3
    orr      r0, r0, r5, lsl #8       @ 0200A774 050480e1
    orr      r0, r0, #1               @ 0200A778 010080e3
    str      r0, [sb, #0xc]           @ 0200A77C 0c0089e5
    cmp      r8, #0                   @ 0200A780 000058e3
    orrne    r0, r0, #4               @ 0200A784 04008013
    str      r1, [sb, #0x14]          @ 0200A788 141089e5
    str      r6, [sb]                 @ 0200A78C 006089e5
    strne    r0, [sb, #0xc]           @ 0200A790 0c008915
    bl       os_disable_irq           @ 0200A794 d6f2ffeb
    ldr      r1, [r4, #0x14]          @ 0200A798 141094e5
    mov      r5, r0                   @ 0200A79C 0050a0e1
    tst      r1, #0x80                @ 0200A7A0 800011e3
    beq      loc_0200A7B8             @ 0200A7A4 0300000a
    mov      r0, sb                   @ 0200A7A8 0900a0e1
    mov      r1, #3                   @ 0200A7AC 0310a0e3
    bl       power_02009FF8           @ 0200A7B0 10feffeb
    b        loc_0200A7DC             @ 0200A7B4 080000ea
loc_0200A7B8:
    ldr      r1, [r4, #8]             @ 0200A7B8 081094e5
    add      r0, r4, #8               @ 0200A7BC 080084e2
    cmp      r1, #0                   @ 0200A7C0 000051e3
    beq      loc_0200A7D8             @ 0200A7C4 0300000a
loc_0200A7C8:
    mov      r0, r1                   @ 0200A7C8 0100a0e1
    ldr      r1, [r1]                 @ 0200A7CC 001091e5
    cmp      r1, #0                   @ 0200A7D0 000051e3
    bne      loc_0200A7C8             @ 0200A7D4 fbffff1a
loc_0200A7D8:
    str      sb, [r0]                 @ 0200A7D8 009080e5
loc_0200A7DC:
    ldr      r0, [r4, #8]             @ 0200A7DC 080094e5
    mov      r6, #0                   @ 0200A7E0 0060a0e3
    cmp      r0, sb                   @ 0200A7E4 090050e1
    bne      loc_0200A7F8             @ 0200A7E8 0200001a
    ldr      r0, [r4, #0x14]          @ 0200A7EC 140094e5
    tst      r0, #0x10                @ 0200A7F0 100010e3
    moveq    r6, #1                   @ 0200A7F4 0160a003
loc_0200A7F8:
    mov      r0, r5                   @ 0200A7F8 0500a0e1
    bl       os_restore_irq           @ 0200A7FC c1f2ffeb
    ldr      r0, [sb, #0x14]          @ 0200A800 140099e5
    cmp      r0, #3                   @ 0200A804 030050e3
    beq      loc_0200A84C             @ 0200A808 0f00000a
    mov      r0, r4                   @ 0200A80C 0400a0e1
    mov      r1, r6                   @ 0200A810 0610a0e1
    bl       sub_0200A474             @ 0200A814 16ffffeb
    cmp      r8, #0                   @ 0200A818 000058e3
    beq      loc_0200A83C             @ 0200A81C 0600000a
    mov      r0, sb                   @ 0200A820 0900a0e1
    bl       sub_0200A698             @ 0200A824 9bffffeb
    ldr      r0, [sb, #0x14]          @ 0200A828 140099e5
    mov      r7, #1                   @ 0200A82C 0170a0e3
    cmp      r0, #0                   @ 0200A830 000050e3
    movne    r7, #0                   @ 0200A834 0070a013
    b        loc_0200A84C             @ 0200A838 030000ea
loc_0200A83C:
    cmp      r0, #0                   @ 0200A83C 000050e3
    beq      loc_0200A848             @ 0200A840 0000000a
    bl       sub_0200A614             @ 0200A844 72ffffeb
loc_0200A848:
    mov      r7, #1                   @ 0200A848 0170a0e3
loc_0200A84C:
    mov      r0, r7                   @ 0200A84C 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0200A850 f883bde8

@ ======================================================================
@ sub_0200A854  [arm]  addr=0x0200A854 size=0x8C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_0200AECC, sub_0201AE1C, os_restore_irq
@   - Called from 5 known site(s)
@ ======================================================================
sub_0200A854:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200A854 f0472de9
    mov      sb, r0                   @ 0200A858 0090a0e1
    mov      r8, r1                   @ 0200A85C 0180a0e1
    bl       os_disable_irq           @ 0200A860 a3f2ffeb
    ldr      r1, [pc, #0x70]          @ 0200A864 70109fe5
    mov      r6, r0                   @ 0200A868 0060a0e1
    ldr      r7, [r1]                 @ 0200A86C 007091e5
    cmp      r7, #0                   @ 0200A870 000057e3
    beq      loc_0200A8CC             @ 0200A874 1400000a
    mov      r4, #0                   @ 0200A878 0040a0e3
    mov      r5, #1                   @ 0200A87C 0150a0e3
loc_0200A880:
    ldr      r0, [r7, #0x14]          @ 0200A880 140097e5
    tst      r0, #2                   @ 0200A884 020010e3
    movne    r0, r5                   @ 0200A888 0500a011
    moveq    r0, r4                   @ 0200A88C 0400a001
    cmp      r0, #0                   @ 0200A890 000050e3
    beq      loc_0200A8C0             @ 0200A894 0900000a
    mov      r0, r7                   @ 0200A898 0700a0e1
    bl       sub_0200AECC             @ 0200A89C 8a0100eb
    mov      r1, sb                   @ 0200A8A0 0910a0e1
    mov      r2, r8                   @ 0200A8A4 0820a0e1
    mov      sl, r0                   @ 0200A8A8 00a0a0e1
    bl       sub_0201AE1C             @ 0200A8AC 5a4100eb
    cmp      r0, #0                   @ 0200A8B0 000050e3
    ldrsbeq  r0, [r8, sl]             @ 0200A8B4 da009801
    cmpeq    r0, #0                   @ 0200A8B8 00005003
    beq      loc_0200A8CC             @ 0200A8BC 0200000a
loc_0200A8C0:
    ldr      r7, [r7, #4]             @ 0200A8C0 047097e5
    cmp      r7, #0                   @ 0200A8C4 000057e3
    bne      loc_0200A880             @ 0200A8C8 ecffff1a
loc_0200A8CC:
    mov      r0, r6                   @ 0200A8CC 0600a0e1
    bl       os_restore_irq           @ 0200A8D0 8cf2ffeb
    mov      r0, r7                   @ 0200A8D4 0700a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0200A8D8 f087bde8
    .word    0x0215E108          @ 0200A8DC

@ ======================================================================
@ sub_0200A8E0  [arm]  addr=0x0200A8E0 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200AA14, sub_0201AC70, sub_0200B2EC, sub_0200A71C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200A8E0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0200A8E0 f8432de9
    sub      sp, sp, #0x160           @ 0200A8E4 16de4de2
    add      r8, sp, #0x5c            @ 0200A8E8 5c808de2
    mov      r4, #0                   @ 0200A8EC 0040a0e3
    add      r1, sp, #0               @ 0200A8F0 00108de2
    mov      r2, r8                   @ 0200A8F4 0820a0e1
    str      r4, [sp]                 @ 0200A8F8 00408de5
    bl       sub_0200AA14             @ 0200A8FC 440000eb
    movs     r7, r0                   @ 0200A900 0070b0e1
    beq      loc_0200A9A0             @ 0200A904 2500000a
    ldr      sb, [pc, #0x9c]          @ 0200A908 9c909fe5
    ldr      r6, [pc, #0x9c]          @ 0200A90C 9c609fe5
    str      r7, [sb, #4]             @ 0200A910 047089e5
    strh     r4, [sb, #8]             @ 0200A914 b840c9e1
    strh     r4, [sb, #0xa]           @ 0200A918 ba40c9e1
    mov      r5, #0x104               @ 0200A91C 415fa0e3
    mov      r0, r6                   @ 0200A920 0600a0e1
    mov      r1, r8                   @ 0200A924 0810a0e1
    mov      r2, r5                   @ 0200A928 0520a0e1
    str      r4, [sb, #0xc]           @ 0200A92C 0c4089e5
    bl       sub_0201AC70             @ 0200A930 ce4000eb
    ldr      r0, [r7, #0x24]          @ 0200A934 240097e5
    ldr      r0, [r0, #0x10]          @ 0200A938 100090e5
    cmp      r0, #0                   @ 0200A93C 000050e3
    beq      loc_0200A99C             @ 0200A940 1500000a
    add      r4, sp, #0x14            @ 0200A944 14408de2
    mov      r0, r4                   @ 0200A948 0400a0e1
    bl       sub_0200B2EC             @ 0200A94C 660200eb
    ldr      r3, [sp]                 @ 0200A950 00309de5
    add      ip, sp, #4               @ 0200A954 04c08de2
    mov      r2, #1                   @ 0200A958 0120a0e3
    mov      r0, r4                   @ 0200A95C 0400a0e1
    mov      r1, #4                   @ 0200A960 0410a0e3
    str      r7, [sp, #0x1c]          @ 0200A964 1c708de5
    str      ip, [sp, #0x24]          @ 0200A968 24c08de5
    str      r3, [sp, #4]             @ 0200A96C 04308de5
    str      r8, [sp, #8]             @ 0200A970 08808de5
    str      r2, [sp, #0x10]          @ 0200A974 10208de5
    bl       sub_0200A71C             @ 0200A978 67ffffeb
    cmp      r0, #0                   @ 0200A97C 000050e3
    beq      loc_0200A99C             @ 0200A980 0500000a
    ldr      r3, [sp, #0xc]           @ 0200A984 0c309de5
    mov      r0, r6                   @ 0200A988 0600a0e1
    mov      r1, r8                   @ 0200A98C 0810a0e1
    mov      r2, r5                   @ 0200A990 0520a0e1
    strh     r3, [sb, #8]             @ 0200A994 b830c9e1
    bl       sub_0201AC70             @ 0200A998 b44000eb
loc_0200A99C:
    mov      r4, #1                   @ 0200A99C 0140a0e3
loc_0200A9A0:
    mov      r0, r4                   @ 0200A9A0 0400a0e1
    add      sp, sp, #0x160           @ 0200A9A4 16de8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0200A9A8 f883bde8
    .word    0x0215E108          @ 0200A9AC
    .word    0x0215E218          @ 0200A9B0

@ ======================================================================
@ memcpy_0200A9B4  [arm]  addr=0x0200A9B4 size=0x60  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0200A9B4:
    .arm
    push     {r3, lr}                 @ 0200A9B4 08402de9
    sub      lr, r1, #1               @ 0200A9B8 01e041e2
    cmp      lr, r3                   @ 0200A9BC 03005ee1
    movge    lr, r3                   @ 0200A9C0 03e0a0a1
    mov      ip, #0                   @ 0200A9C4 00c0a0e3
    b        loc_0200A9D4             @ 0200A9C8 010000ea
loc_0200A9CC:
    strb     r1, [r0, ip]             @ 0200A9CC 0c10c0e7
    add      ip, ip, #1               @ 0200A9D0 01c08ce2
loc_0200A9D4:
    cmp      ip, lr                   @ 0200A9D4 0e005ce1
    bge      loc_0200A9E8             @ 0200A9D8 020000aa
    ldrsb    r1, [r2, ip]             @ 0200A9DC dc1092e1
    cmp      r1, #0                   @ 0200A9E0 000051e3
    bne      loc_0200A9CC             @ 0200A9E4 f8ffff1a
loc_0200A9E8:
    cmp      ip, r3                   @ 0200A9E8 03005ce1
    bge      loc_0200AA04             @ 0200A9EC 040000aa
    ldrsb    r1, [r2, ip]             @ 0200A9F0 dc1092e1
    cmp      r1, #0                   @ 0200A9F4 000051e3
    ldrne    r1, [sp, #8]             @ 0200A9F8 08109d15
    movne    r2, #1                   @ 0200A9FC 0120a013
    strne    r2, [r1]                 @ 0200AA00 00208115
loc_0200AA04:
    mov      r1, #0                   @ 0200AA04 0010a0e3
    strb     r1, [r0, ip]             @ 0200AA08 0c10c0e7
    mov      r0, ip                   @ 0200AA0C 0c00a0e1
    pop      {r3, pc}                 @ 0200AA10 0880bde8

@ ======================================================================
@ sub_0200AA14  [arm]  addr=0x0200AA14 size=0x2E8  category=unknown
@   - Contains a loop
@   - Calls: memcpy_0200A9B4, sub_0200A854, sub_0200B274, sub_0200B2A8
@   - Called from 3 known site(s)
@ ======================================================================
sub_0200AA14:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0200AA14 f04f2de9
    sub      sp, sp, #0xc             @ 0200AA18 0cd04de2
    ldr      r3, [pc, #0x2cc]         @ 0200AA1C cc329fe5
    mov      r6, #0                   @ 0200AA20 0060a0e3
    ldr      r4, [r3, #4]             @ 0200AA24 044093e5
    mov      r7, r1                   @ 0200AA28 0170a0e1
    mov      sl, r0                   @ 0200AA2C 00a0a0e1
    mov      sb, r2                   @ 0200AA30 0290a0e1
    str      r6, [sp, #8]             @ 0200AA34 08608de5
    cmp      r4, #0                   @ 0200AA38 000054e3
    mov      r1, #1                   @ 0200AA3C 0110a0e3
    mov      r5, r6                   @ 0200AA40 0650a0e1
    bne      loc_0200AA64             @ 0200AA44 0600001a
    ldr      r2, [r3]                 @ 0200AA48 002093e5
    ldr      r0, [pc, #0x2a0]         @ 0200AA4C a0029fe5
    str      r2, [r3, #4]             @ 0200AA50 042083e5
    strh     r6, [r3, #8]             @ 0200AA54 b860c3e1
    str      r6, [r3, #0xc]           @ 0200AA58 0c6083e5
    strh     r6, [r3, #0xa]           @ 0200AA5C ba60c3e1
    strb     r6, [r0]                 @ 0200AA60 0060c0e5
loc_0200AA64:
    ldrb     r0, [sl]                 @ 0200AA64 0000dae5
    cmp      r0, #0x2f                @ 0200AA68 2f0050e3
    beq      loc_0200AA78             @ 0200AA6C 0100000a
    cmp      r0, #0x5c                @ 0200AA70 5c0050e3
    bne      loc_0200AA90             @ 0200AA74 0500001a
loc_0200AA78:
    ldr      r0, [pc, #0x270]         @ 0200AA78 70029fe5
    cmp      r7, #0                   @ 0200AA7C 000057e3
    ldr      r0, [r0, #4]             @ 0200AA80 040090e5
    add      sl, sl, #1               @ 0200AA84 01a08ae2
    str      r0, [sp, #4]             @ 0200AA88 04008de5
    b        loc_0200AB58             @ 0200AA8C 310000ea
loc_0200AA90:
    mov      r4, #0                   @ 0200AA90 0040a0e3
loc_0200AA94:
    ldrb     r0, [sl, r4]             @ 0200AA94 0400dae7
    cmp      r0, #0                   @ 0200AA98 000050e3
    cmpne    r0, #0x2f                @ 0200AA9C 2f005013
    beq      loc_0200AAAC             @ 0200AAA0 0100000a
    cmp      r0, #0x5c                @ 0200AAA4 5c0050e3
    bne      loc_0200AB28             @ 0200AAA8 1e00001a
loc_0200AAAC:
    ldr      r1, [pc, #0x23c]         @ 0200AAAC 3c129fe5
    cmp      r7, #0                   @ 0200AAB0 000057e3
    ldr      r0, [r1, #4]             @ 0200AAB4 040091e5
    str      r0, [sp, #4]             @ 0200AAB8 04008de5
    ldrhne   r0, [r1, #8]             @ 0200AABC b800d111
    strne    r0, [r7]                 @ 0200AAC0 00008715
    cmp      sb, #0                   @ 0200AAC4 000059e3
    beq      loc_0200AB80             @ 0200AAC8 2c00000a
    ldr      r0, [pc, #0x21c]         @ 0200AACC 1c029fe5
    ldrh     r0, [r0, #8]             @ 0200AAD0 b800d0e1
    cmp      r0, #0                   @ 0200AAD4 000050e3
    bne      loc_0200AB80             @ 0200AAD8 2800001a
    ldr      r2, [pc, #0x210]         @ 0200AADC 10229fe5
    ldrsb    r0, [r2]                 @ 0200AAE0 d000d2e1
    cmp      r0, #0                   @ 0200AAE4 000050e3
    beq      loc_0200AB80             @ 0200AAE8 2400000a
    mov      r1, #0x104               @ 0200AAEC 411fa0e3
    add      r4, sp, #8               @ 0200AAF0 08408de2
    mov      r0, sb                   @ 0200AAF4 0900a0e1
    mov      r3, r1                   @ 0200AAF8 0130a0e1
    str      r4, [sp]                 @ 0200AAFC 00408de5
    bl       memcpy_0200A9B4          @ 0200AB00 abffffeb
    add      r6, r6, r0               @ 0200AB04 006086e0
    ldr      r2, [pc, #0x1e8]         @ 0200AB08 e8219fe5 | ptr 0x02146140
    add      r0, sb, r6               @ 0200AB0C 060089e0
    rsb      r1, r6, #0x104           @ 0200AB10 411f66e2
    mov      r3, #1                   @ 0200AB14 0130a0e3
    str      r4, [sp]                 @ 0200AB18 00408de5
    bl       memcpy_0200A9B4          @ 0200AB1C a4ffffeb
    add      r6, r6, r0               @ 0200AB20 006086e0
    b        loc_0200AB80             @ 0200AB24 150000ea
loc_0200AB28:
    cmp      r0, #0x3a                @ 0200AB28 3a0050e3
    bne      loc_0200AB60             @ 0200AB2C 0b00001a
    mov      r0, sl                   @ 0200AB30 0a00a0e1
    mov      r1, r4                   @ 0200AB34 0410a0e1
    bl       sub_0200A854             @ 0200AB38 45ffffeb
    add      r1, r4, #1               @ 0200AB3C 011084e2
    ldrb     r1, [sl, r1]!            @ 0200AB40 0110fae7
    str      r0, [sp, #4]             @ 0200AB44 04008de5
    cmp      r1, #0x2f                @ 0200AB48 2f0051e3
    cmpne    r1, #0x5c                @ 0200AB4C 5c005113
    addeq    sl, sl, #1               @ 0200AB50 01a08a02
    cmp      r7, #0                   @ 0200AB54 000057e3
loc_0200AB58:
    strne    r5, [r7]                 @ 0200AB58 00508715
    b        loc_0200AB80             @ 0200AB5C 070000ea
loc_0200AB60:
    eor      r0, r0, #0x20            @ 0200AB60 200020e2
    sub      r0, r0, #0xa1            @ 0200AB64 a10040e2
    cmp      r0, #0x3c                @ 0200AB68 3c0050e3
    mov      r2, r1                   @ 0200AB6C 0120a0e1
    movhs    r2, r5                   @ 0200AB70 0520a021
    add      r0, r4, #1               @ 0200AB74 010084e2
    add      r4, r0, r2               @ 0200AB78 024080e0
    b        loc_0200AA94             @ 0200AB7C c4ffffea
loc_0200AB80:
    cmp      sb, #0                   @ 0200AB80 000059e3
    mov      r4, #1                   @ 0200AB84 0140a0e3
    beq      loc_0200ACD4             @ 0200AB88 5100000a
    ldr      r0, [sp, #8]             @ 0200AB8C 08009de5
    mov      r7, #0                   @ 0200AB90 0070a0e3
    cmp      r0, #0                   @ 0200AB94 000050e3
    bne      loc_0200ACC4             @ 0200AB98 4900001a
    add      fp, sp, #8               @ 0200AB9C 08b08de2
loc_0200ABA0:
    add      r0, sl, r7               @ 0200ABA0 07008ae0
    ldrsb    r8, [sl, r7]             @ 0200ABA4 d7809ae1
    cmp      r8, #0                   @ 0200ABA8 000058e3
    beq      loc_0200AC14             @ 0200ABAC 1800000a
    and      r1, r8, #0xff            @ 0200ABB0 ff1008e2
    cmp      r1, #0x2f                @ 0200ABB4 2f0051e3
    mov      r2, r4                   @ 0200ABB8 0420a0e1
    cmpne    r1, #0x5c                @ 0200ABBC 5c005113
    movne    r2, r5                   @ 0200ABC0 0520a011
    cmp      r2, #0                   @ 0200ABC4 000052e3
    bne      loc_0200AC14             @ 0200ABC8 1100001a
    and      r1, r8, #0xff            @ 0200ABCC ff1008e2
    eor      r1, r1, #0x20            @ 0200ABD0 201021e2
    sub      r1, r1, #0xa1            @ 0200ABD4 a11041e2
    cmp      r1, #0x3c                @ 0200ABD8 3c0051e3
    mov      r1, r5                   @ 0200ABDC 0510a0e1
    bhs      loc_0200AC00             @ 0200ABE0 0600002a
    ldrsb    r0, [r0, #1]             @ 0200ABE4 d100d0e1
    cmp      r0, #0x7f                @ 0200ABE8 7f0050e3
    beq      loc_0200AC00             @ 0200ABEC 0300000a
    sub      r0, r0, #0x40            @ 0200ABF0 400040e2
    and      r0, r0, #0xff            @ 0200ABF4 ff0000e2
    cmp      r0, #0xbc                @ 0200ABF8 bc0050e3
    movls    r1, r4                   @ 0200ABFC 0410a091
loc_0200AC00:
    mov      r0, #2                   @ 0200AC00 0200a0e3
    cmp      r1, #0                   @ 0200AC04 000051e3
    moveq    r0, r4                   @ 0200AC08 0400a001
    add      r7, r7, r0               @ 0200AC0C 007087e0
    b        loc_0200ACB8             @ 0200AC10 280000ea
loc_0200AC14:
    cmp      r7, #0                   @ 0200AC14 000057e3
    beq      loc_0200ACA4             @ 0200AC18 2100000a
    cmp      r7, #1                   @ 0200AC1C 010057e3
    bne      loc_0200AC30             @ 0200AC20 0200001a
    ldrsb    r0, [sl]                 @ 0200AC24 d000dae1
    cmp      r0, #0x2e                @ 0200AC28 2e0050e3
    beq      loc_0200ACA4             @ 0200AC2C 1c00000a
loc_0200AC30:
    cmp      r7, #2                   @ 0200AC30 020057e3
    ldrsbeq  r0, [sl]                 @ 0200AC34 d000da01
    cmpeq    r0, #0x2e                @ 0200AC38 2e005003
    ldrsbeq  r0, [sl, #1]             @ 0200AC3C d100da01
    cmpeq    r0, #0x2e                @ 0200AC40 2e005003
    bne      loc_0200AC64             @ 0200AC44 0600001a
    cmp      r6, #0                   @ 0200AC48 000056e3
    subgt    r6, r6, #1               @ 0200AC4C 016046c2
    mov      r0, sb                   @ 0200AC50 0900a0e1
    mov      r1, r6                   @ 0200AC54 0610a0e1
    bl       sub_0200B274             @ 0200AC58 850100eb
    add      r6, r0, #1               @ 0200AC5C 016080e2
    b        loc_0200ACA4             @ 0200AC60 0f0000ea
loc_0200AC64:
    str      fp, [sp]                 @ 0200AC64 00b08de5
    add      r0, sb, r6               @ 0200AC68 060089e0
    rsb      r1, r6, #0x104           @ 0200AC6C 411f66e2
    mov      r2, sl                   @ 0200AC70 0a20a0e1
    mov      r3, r7                   @ 0200AC74 0730a0e1
    bl       memcpy_0200A9B4          @ 0200AC78 4dffffeb
    add      r6, r6, r0               @ 0200AC7C 006086e0
    cmp      r8, #0                   @ 0200AC80 000058e3
    beq      loc_0200ACA4             @ 0200AC84 0600000a
    ldr      r2, [pc, #0x68]          @ 0200AC88 68209fe5 | ptr 0x02146140
    add      r0, sb, r6               @ 0200AC8C 060089e0
    rsb      r1, r6, #0x104           @ 0200AC90 411f66e2
    mov      r3, r4                   @ 0200AC94 0430a0e1
    str      fp, [sp]                 @ 0200AC98 00b08de5
    bl       memcpy_0200A9B4          @ 0200AC9C 44ffffeb
    add      r6, r6, r0               @ 0200ACA0 006086e0
loc_0200ACA4:
    cmp      r8, #0                   @ 0200ACA4 000058e3
    beq      loc_0200ACC4             @ 0200ACA8 0500000a
    add      r0, r7, #1               @ 0200ACAC 010087e2
    add      sl, sl, r0               @ 0200ACB0 00a08ae0
    mov      r7, r5                   @ 0200ACB4 0570a0e1
loc_0200ACB8:
    ldr      r0, [sp, #8]             @ 0200ACB8 08009de5
    cmp      r0, #0                   @ 0200ACBC 000050e3
    beq      loc_0200ABA0             @ 0200ACC0 b6ffff0a
loc_0200ACC4:
    mov      r1, #0                   @ 0200ACC4 0010a0e3
    mov      r0, sb                   @ 0200ACC8 0900a0e1
    strb     r1, [sb, r6]             @ 0200ACCC 0610c9e7
    bl       sub_0200B2A8             @ 0200ACD0 740100eb
loc_0200ACD4:
    ldr      r0, [sp, #8]             @ 0200ACD4 08009de5
    cmp      r0, #0                   @ 0200ACD8 000050e3
    movne    r0, #0                   @ 0200ACDC 0000a013
    strne    r0, [sp, #4]             @ 0200ACE0 04008d15
    ldr      r0, [sp, #4]             @ 0200ACE4 04009de5
    add      sp, sp, #0xc             @ 0200ACE8 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0200ACEC f08fbde8
    .word    0x0215E108          @ 0200ACF0
    .word    0x0215E218          @ 0200ACF4
    .word    0x02146140          @ 0200ACF8

@ ======================================================================
@ sub_0200ACFC  [arm]  addr=0x0200ACFC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200ACFC:
    .arm
    push     {r3, r4, r5, lr}         @ 0200ACFC 38402de9
    mov      r4, #0                   @ 0200AD00 0040a0e3
    mov      r1, r4                   @ 0200AD04 0410a0e1
    mov      r2, #0x5c                @ 0200AD08 5c20a0e3
    mov      r5, r0                   @ 0200AD0C 0050a0e1
    bl       mi_cpu_fill8             @ 0200AD10 9cf4ffeb
    str      r4, [r5, #0x10]          @ 0200AD14 104085e5
    str      r4, [r5, #0xc]           @ 0200AD18 0c4085e5
    pop      {r3, r4, r5, pc}         @ 0200AD1C 3880bde8

@ ======================================================================
@ sub_0200AD20  [arm]  addr=0x0200AD20 size=0x9C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_0200A854, sub_0201AC70, cache_mpu_0200ADBC, cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200AD20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0200AD20 f8432de9
    mov      r7, r1                   @ 0200AD24 0170a0e1
    mov      r6, r2                   @ 0200AD28 0260a0e1
    mov      r8, r0                   @ 0200AD2C 0080a0e1
    mov      r5, #0                   @ 0200AD30 0050a0e3
    bl       os_disable_irq           @ 0200AD34 6ef1ffeb
    mov      r4, r0                   @ 0200AD38 0040a0e1
    mov      r0, r7                   @ 0200AD3C 0700a0e1
    mov      r1, r6                   @ 0200AD40 0610a0e1
    bl       sub_0200A854             @ 0200AD44 c2feffeb
    cmp      r0, #0                   @ 0200AD48 000050e3
    bne      loc_0200AE04             @ 0200AD4C 2c00001a
    ldr      r0, [pc, #0xbc]          @ 0200AD50 bc009fe5
    ldr      r1, [pc, #0xbc]          @ 0200AD54 bc109fe5
    ldr      r0, [r0]                 @ 0200AD58 000090e5
    cmp      r0, #0                   @ 0200AD5C 000050e3
    beq      loc_0200AD74             @ 0200AD60 0300000a
loc_0200AD64:
    add      r1, r0, #4               @ 0200AD64 041080e2
    ldr      r0, [r0, #4]             @ 0200AD68 040090e5
    cmp      r0, #0                   @ 0200AD6C 000050e3
    bne      loc_0200AD64             @ 0200AD70 fbffff1a
loc_0200AD74:
    str      r8, [r1]                 @ 0200AD74 008081e5
    cmp      r6, #3                   @ 0200AD78 030056e3
    bhi      loc_0200AD9C             @ 0200AD7C 0600008a
    mov      r3, #0                   @ 0200AD80 0030a0e3
    mov      r0, r8                   @ 0200AD84 0800a0e1
    mov      r1, r7                   @ 0200AD88 0710a0e1
    add      r2, r6, #1               @ 0200AD8C 012086e2
    str      r3, [r8]                 @ 0200AD90 003088e5
    bl       sub_0201AC70             @ 0200AD94 b53f00eb
    b        loc_0200ADF4             @ 0200AD98 150000ea
loc_0200AD9C:
    cmp      r6, #0xf                 @ 0200AD9C 0f0056e3
    bhi      loc_0200ADF0             @ 0200ADA0 1200008a
    ldr      sb, [pc, #0x70]          @ 0200ADA4 70909fe5
    mov      r5, #0                   @ 0200ADA8 0050a0e3
loc_0200ADAC:
    cmp      r5, #0x10                @ 0200ADAC 100055e3
    blt      cache_mpu_0200ADBC       @ 0200ADB0 010000ba
    bl       cache_mpu_020076A4       @ 0200ADB4 3af2ffeb
    b        loc_0200ADE8             @ 0200ADB8 0a0000ea

@ ======================================================================
@ cache_mpu_0200ADBC  [arm]  addr=0x0200ADBC size=0x64  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0201AC70, cache_mpu_020076A4, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200ADBC:
    .arm
    lsl      r1, r5, #4               @ 0200ADBC 0512a0e1
    ldrsb    r0, [sb, r1]             @ 0200ADC0 d10099e1
    cmp      r0, #0                   @ 0200ADC4 000050e3
    bne      loc_0200ADE8             @ 0200ADC8 0600001a
    add      r5, sb, r1               @ 0200ADCC 015089e0
    mov      r0, r5                   @ 0200ADD0 0500a0e1
    mov      r1, r7                   @ 0200ADD4 0710a0e1
    add      r2, r6, #1               @ 0200ADD8 012086e2
    bl       sub_0201AC70             @ 0200ADDC a33f00eb
    str      r5, [r8]                 @ 0200ADE0 005088e5
    b        loc_0200ADF4             @ 0200ADE4 020000ea
loc_0200ADE8:
    add      r5, r5, #1               @ 0200ADE8 015085e2
    b        loc_0200ADAC             @ 0200ADEC eeffffea
loc_0200ADF0:
    bl       cache_mpu_020076A4       @ 0200ADF0 2bf2ffeb
loc_0200ADF4:
    ldr      r0, [r8, #0x14]          @ 0200ADF4 140098e5
    mov      r5, #1                   @ 0200ADF8 0150a0e3
    orr      r0, r0, #1               @ 0200ADFC 010080e3
    str      r0, [r8, #0x14]          @ 0200AE00 140088e5
loc_0200AE04:
    mov      r0, r4                   @ 0200AE04 0400a0e1
    bl       os_restore_irq           @ 0200AE08 3ef1ffeb
    mov      r0, r5                   @ 0200AE0C 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0200AE10 f883bde8
    .word    0x0215E108          @ 0200AE14
    .word    0x0215E108          @ 0200AE18
    .word    0x0215E118          @ 0200AE1C

@ ======================================================================
@ cache_mpu_0200AE20  [arm]  addr=0x0200AE20 size=0xAC  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: cache_mpu_020076A4, os_disable_irq, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_0200AE20:
    .arm
    push     {r4, lr}                 @ 0200AE20 10402de9
    ldr      r1, [pc, #0x98]          @ 0200AE24 98109fe5
    mov      r4, r0                   @ 0200AE28 0040a0e1
    ldr      r0, [r1]                 @ 0200AE2C 000091e5
    cmp      r4, r0                   @ 0200AE30 000054e1
    bne      loc_0200AE3C             @ 0200AE34 0000001a
    bl       cache_mpu_020076A4       @ 0200AE38 19f2ffeb
loc_0200AE3C:
    ldr      r0, [r4]                 @ 0200AE3C 000094e5
    cmp      r0, #0                   @ 0200AE40 000050e3
    popeq    {r4, pc}                 @ 0200AE44 1080bd08
    bl       os_disable_irq           @ 0200AE48 29f1ffeb
    ldr      r1, [pc, #0x70]          @ 0200AE4C 70109fe5
    ldr      r2, [pc, #0x70]          @ 0200AE50 70209fe5
    ldr      r1, [r1]                 @ 0200AE54 001091e5
    cmp      r1, #0                   @ 0200AE58 000051e3
    beq      loc_0200AE80             @ 0200AE5C 0700000a
loc_0200AE60:
    cmp      r1, r4                   @ 0200AE60 040051e1
    ldreq    r1, [r1, #4]             @ 0200AE64 04109105
    streq    r1, [r2]                 @ 0200AE68 00108205
    beq      loc_0200AE80             @ 0200AE6C 0300000a
    add      r2, r1, #4               @ 0200AE70 042081e2
    ldr      r1, [r1, #4]             @ 0200AE74 041091e5
    cmp      r1, #0                   @ 0200AE78 000051e3
    bne      loc_0200AE60             @ 0200AE7C f7ffff1a
loc_0200AE80:
    ldrsb    r1, [r4, #3]             @ 0200AE80 d310d4e1
    mov      r3, #0                   @ 0200AE84 0030a0e3
    cmp      r1, #0                   @ 0200AE88 000051e3
    ldrne    r1, [r4]                 @ 0200AE8C 00109415
    movne    r2, #0                   @ 0200AE90 0020a013
    strbne   r2, [r1]                 @ 0200AE94 0020c115
    ldr      r1, [r4, #0x14]          @ 0200AE98 141094e5
    str      r3, [r4]                 @ 0200AE9C 003084e5
    bic      r2, r1, #1               @ 0200AEA0 0120c1e3
    ldr      r1, [pc, #0x18]          @ 0200AEA4 18109fe5
    str      r3, [r4, #4]             @ 0200AEA8 043084e5
    str      r2, [r4, #0x14]          @ 0200AEAC 142084e5
    ldr      r2, [r1, #4]             @ 0200AEB0 042091e5
    cmp      r2, r4                   @ 0200AEB4 040052e1
    streq    r3, [r1, #4]             @ 0200AEB8 04308105
    bl       os_restore_irq           @ 0200AEBC 11f1ffeb
    pop      {r4, pc}                 @ 0200AEC0 1080bde8
    .word    0x0215E108          @ 0200AEC4
    .word    0x0215E108          @ 0200AEC8

@ ======================================================================
@ sub_0200AECC  [arm]  addr=0x0200AECC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200AECC:
    .arm
    ldrsb    r1, [r0, #3]             @ 0200AECC d310d0e1
    cmp      r1, #0                   @ 0200AED0 000051e3
    ldrne    r0, [r0]                 @ 0200AED4 00009015
    bx       lr                       @ 0200AED8 1eff2fe1

