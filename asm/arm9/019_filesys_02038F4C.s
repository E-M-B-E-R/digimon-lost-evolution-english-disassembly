@ FILE 019_filesys_02038F4C.s  addr=0x02038F4C-0x0203C444  category=filesys
@ Mostly: ROM file-system access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ filesys_02038F4C  [arm]  addr=0x02038F4C size=0xA8  category=filesys
@   - References strings: "\authadd\" | "\sesskey\" | "\fromprofileid\"
@   - Calls: sub_0203B09C, sub_0203B0CC
@   - Called from 1 known site(s)
@ ======================================================================
filesys_02038F4C:
    .arm
    push     {r4, r5, r6, lr}         @ 02038F4C 70402de9
    mov      r6, r0                   @ 02038F50 0060a0e1
    ldr      r4, [r6]                 @ 02038F54 004096e5
    ldr      r2, [pc, #0x80]          @ 02038F58 80209fe5 | string "\authadd\"
    mov      r5, r1                   @ 02038F5C 0150a0e1
    add      r1, r4, #0x210           @ 02038F60 211e84e2
    bl       sub_0203B09C             @ 02038F64 4c0800eb
    ldr      r2, [pc, #0x74]          @ 02038F68 74209fe5 | string "\sesskey\"
    mov      r0, r6                   @ 02038F6C 0600a0e1
    add      r1, r4, #0x210           @ 02038F70 211e84e2
    bl       sub_0203B09C             @ 02038F74 480800eb
    ldr      r2, [r4, #0x198]         @ 02038F78 982194e5
    mov      r0, r6                   @ 02038F7C 0600a0e1
    add      r1, r4, #0x210           @ 02038F80 211e84e2
    bl       sub_0203B0CC             @ 02038F84 500800eb
    ldr      r2, [pc, #0x58]          @ 02038F88 58209fe5 | string "\fromprofileid\"
    mov      r0, r6                   @ 02038F8C 0600a0e1
    add      r1, r4, #0x210           @ 02038F90 211e84e2
    bl       sub_0203B09C             @ 02038F94 400800eb
    mov      r0, r6                   @ 02038F98 0600a0e1
    add      r1, r4, #0x210           @ 02038F9C 211e84e2
    ldr      r2, [r5]                 @ 02038FA0 002095e5
    bl       sub_0203B0CC             @ 02038FA4 480800eb
    mov      r0, r6                   @ 02038FA8 0600a0e1
    add      r1, r4, #0x210           @ 02038FAC 211e84e2
    ldr      r2, [pc, #0x34]          @ 02038FB0 34209fe5 | string "\sig\"
    bl       sub_0203B09C             @ 02038FB4 380800eb
    ldr      r2, [r5, #0x14]          @ 02038FB8 142095e5
    mov      r0, r6                   @ 02038FBC 0600a0e1
    add      r1, r4, #0x210           @ 02038FC0 211e84e2
    bl       sub_0203B09C             @ 02038FC4 340800eb
    mov      r0, r6                   @ 02038FC8 0600a0e1
    add      r1, r4, #0x210           @ 02038FCC 211e84e2
    ldr      r2, [pc, #0x18]          @ 02038FD0 18209fe5 | string "\final\"
    bl       sub_0203B09C             @ 02038FD4 300800eb
    mov      r0, #0                   @ 02038FD8 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02038FDC 7080bde8
    .word    0x0214CC30          @ 02038FE0 | ptr to string "\authadd\"
    .word    0x0214CC3C          @ 02038FE4 | ptr to string "\sesskey\"
    .word    0x0214CC48          @ 02038FE8 | ptr to string "\fromprofileid\"
    .word    0x0214CC58          @ 02038FEC | ptr to string "\sig\"
    .word    0x0214CC60          @ 02038FF0 | ptr to string "\final\"

@ ======================================================================
@ filesys_02038FF4  [arm]  addr=0x02038FF4 size=0xC60  category=filesys
@   - References strings: "\bm\" | "Unexpected data was received from the se" | "\date\"
@   - Contains a loop
@   - Calls: sub_020447D0, sub_02044AC8, sub_0203B9A8, sub_020201C0, timer_02035804, sub_02041800, sub_02044AEC, sub_02035FB4 ...
@   - Called from 1 known site(s)
@ ======================================================================
filesys_02038FF4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02038FF4 f84f2de9
    sub      sp, sp, #0x150           @ 02038FF8 15de4de2
    sub      sp, sp, #0x1000          @ 02038FFC 01da4de2
    add      r7, sp, #0x150           @ 02039000 157e8de2
    mov      r8, r1                   @ 02039004 0180a0e1
    mov      sb, r0                   @ 02039008 0090a0e1
    mov      sl, #0x1000              @ 0203900C 01aaa0e3
    ldr      r1, [pc, #0xbfc]         @ 02039010 fc1b9fe5 | string "\bm\"
    mov      r0, r8                   @ 02039014 0800a0e1
    mov      r2, r7                   @ 02039018 0720a0e1
    mov      r3, sl                   @ 0203901C 0a30a0e1
    ldr      r6, [sb]                 @ 02039020 006099e5
    bl       sub_020447D0             @ 02039024 e92d00eb
    cmp      r0, #0                   @ 02039028 000050e3
    bne      loc_02039068             @ 0203902C 0d00001a
    mov      r5, #1                   @ 02039030 0150a0e3
    ldr      r2, [pc, #0xbdc]         @ 02039034 dc2b9fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039038 0900a0e1
    mov      r1, r5                   @ 0203903C 0510a0e1
    bl       sub_02044AC8             @ 02039040 a02e00eb
    mov      r4, #3                   @ 02039044 0340a0e3
    mov      r0, sb                   @ 02039048 0900a0e1
    mov      r1, r4                   @ 0203904C 0410a0e1
    mov      r2, r5                   @ 02039050 0520a0e1
    bl       sub_0203B9A8             @ 02039054 530a00eb
    add      sp, sp, #0x150           @ 02039058 15de8de2
    add      sp, sp, #0x1000          @ 0203905C 01da8de2
    mov      r0, r4                   @ 02039060 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039064 f88fbde8
loc_02039068:
    mov      r0, r7                   @ 02039068 0700a0e1
    bl       sub_020201C0             @ 0203906C 539cffeb
    mov      r4, r0                   @ 02039070 0040a0e1
    ldr      r1, [pc, #0xba0]         @ 02039074 a01b9fe5 | ptr 0x0214CCA0
    mov      r0, r8                   @ 02039078 0800a0e1
    mov      r2, r7                   @ 0203907C 0720a0e1
    mov      r3, sl                   @ 02039080 0a30a0e1
    bl       sub_020447D0             @ 02039084 d12d00eb
    cmp      r0, #0                   @ 02039088 000050e3
    bne      loc_020390C8             @ 0203908C 0d00001a
    mov      r5, #1                   @ 02039090 0150a0e3
    ldr      r2, [pc, #0xb7c]         @ 02039094 7c2b9fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039098 0900a0e1
    mov      r1, r5                   @ 0203909C 0510a0e1
    bl       sub_02044AC8             @ 020390A0 882e00eb
    mov      r4, #3                   @ 020390A4 0340a0e3
    mov      r0, sb                   @ 020390A8 0900a0e1
    mov      r1, r4                   @ 020390AC 0410a0e1
    mov      r2, r5                   @ 020390B0 0520a0e1
    bl       sub_0203B9A8             @ 020390B4 3b0a00eb
    add      sp, sp, #0x150           @ 020390B8 15de8de2
    add      sp, sp, #0x1000          @ 020390BC 01da8de2
    mov      r0, r4                   @ 020390C0 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020390C4 f88fbde8
loc_020390C8:
    mov      r0, r7                   @ 020390C8 0700a0e1
    bl       sub_020201C0             @ 020390CC 3b9cffeb
    mov      r5, r0                   @ 020390D0 0050a0e1
    ldr      r1, [pc, #0xb44]         @ 020390D4 441b9fe5 | string "\date\"
    mov      r0, r8                   @ 020390D8 0800a0e1
    mov      r2, r7                   @ 020390DC 0720a0e1
    mov      r3, sl                   @ 020390E0 0a30a0e1
    bl       sub_020447D0             @ 020390E4 b92d00eb
    cmp      r0, #0                   @ 020390E8 000050e3
    beq      loc_020390FC             @ 020390EC 0200000a
    mov      r0, r7                   @ 020390F0 0700a0e1
    bl       sub_020201C0             @ 020390F4 319cffeb
    b        loc_02039104             @ 020390F8 010000ea
loc_020390FC:
    mov      r0, #0                   @ 020390FC 0000a0e3
    bl       timer_02035804           @ 02039100 bff1ffeb
loc_02039104:
    mov      r7, r0                   @ 02039104 0070a0e1
    cmp      r4, #0x64                @ 02039108 640054e3
    mov      sl, #0                   @ 0203910C 00a0a0e3
    mov      fp, #1                   @ 02039110 01b0a0e3
    bgt      loc_02039148             @ 02039114 0b0000ca
    cmp      r4, #0x64                @ 02039118 640054e3
    bge      loc_02039650             @ 0203911C 4b0100aa
    cmp      r4, #6                   @ 02039120 060054e3
    addls    pc, pc, r4, lsl #2       @ 02039124 04f18f90
    b        loc_02039C04             @ 02039128 b50200ea
    .word    0xEA0002B4          @ 0203912C
    .word    0xEA00000D          @ 02039130
    .word    0xEA000096          @ 02039134
    .word    0xEA0002B1          @ 02039138
    .word    0xEA000107          @ 0203913C
    .word    0xEA00004E          @ 02039140
    .word    0xEA000123          @ 02039144
loc_02039148:
    cmp      r4, #0x65                @ 02039148 650054e3
    add      r7, sp, #0x150           @ 0203914C 157e8de2
    bgt      loc_02039160             @ 02039150 020000ca
    cmp      r4, #0x65                @ 02039154 650054e3
    beq      loc_02039A10             @ 02039158 2c02000a
    b        loc_02039C04             @ 0203915C a80200ea
loc_02039160:
    cmp      r4, #0x66                @ 02039160 660054e3
    beq      loc_02039B9C             @ 02039164 8c02000a
    b        loc_02039C04             @ 02039168 a50200ea
    .word    0xE59611C0          @ 0203916C
    .word    0xE59601C4          @ 02039170
    .word    0xE58D1038          @ 02039174
    .word    0xE58D003C          @ 02039178
    .word    0xE3510000          @ 0203917C
    .word    0xE28D4038          @ 02039180
    .word    0x0A00029E          @ 02039184
    .word    0xE3A0000C          @ 02039188
    .word    0xEBFFF388          @ 0203918C
    .word    0xE1B0A000          @ 02039190
    .word    0x1A000006          @ 02039194
    .word    0xE59F1A84          @ 02039198
    .word    0xE1A00009          @ 0203919C
    .word    0xEB002E51          @ 020391A0
    .word    0xE28DDE15          @ 020391A4
    .word    0xE28DDA01          @ 020391A8
    .word    0xE1A0000B          @ 020391AC
    .word    0xE8BD8FF8          @ 020391B0
    .word    0xE59F1A6C          @ 020391B4
    .word    0xE1A00008          @ 020391B8
    .word    0xE28D2E15          @ 020391BC
    .word    0xE3A03A01          @ 020391C0
    .word    0xEB002D81          @ 020391C4
    .word    0xE3500000          @ 020391C8
    .word    0x1A00000D          @ 020391CC
    .word    0xE1A0500B          @ 020391D0
    .word    0xE59F2A3C          @ 020391D4
    .word    0xE1A00009          @ 020391D8
    .word    0xE1A01005          @ 020391DC
    .word    0xEB002E38          @ 020391E0
    .word    0xE3A04003          @ 020391E4
    .word    0xE1A00009          @ 020391E8
    .word    0xE1A01004          @ 020391EC
    .word    0xE1A02005          @ 020391F0
    .word    0xEB0009EB          @ 020391F4
    .word    0xE28DDE15          @ 020391F8
    .word    0xE28DDA01          @ 020391FC
    .word    0xE1A00004          @ 02039200
    .word    0xE8BD8FF8          @ 02039204
    .word    0xE28D0E15          @ 02039208
    .word    0xE3A06000          @ 0203920C
    .word    0xEBFF95F8          @ 02039210
    .word    0xE2800001          @ 02039214
    .word    0xEBFFF365          @ 02039218
    .word    0xE58A0008          @ 0203921C
    .word    0xE3500000          @ 02039220
    .word    0x1A000006          @ 02039224
    .word    0xE59F19F4          @ 02039228
    .word    0xE1A00009          @ 0203922C
    .word    0xEB002E2D          @ 02039230
    .word    0xE28DDE15          @ 02039234
    .word    0xE28DDA01          @ 02039238
    .word    0xE1A0000B          @ 0203923C
    .word    0xE8BD8FF8          @ 02039240
    .word    0xE28D1E15          @ 02039244
    .word    0xEBFF95F1          @ 02039248
    .word    0xE88A00A0          @ 0203924C
    .word    0xE1A00009          @ 02039250
    .word    0xE1A0300A          @ 02039254
    .word    0xE58D6000          @ 02039258
    .word    0xE3A01002          @ 0203925C
    .word    0xE58D1004          @ 02039260
    .word    0xE8940006          @ 02039264
    .word    0xEB0009EF          @ 02039268
    .word    0xE3500000          @ 0203926C
    .word    0x0A000263          @ 02039270
    .word    0xE28DDE15          @ 02039274
    .word    0xE28DDA01          @ 02039278
    .word    0xE8BD8FF8          @ 0203927C
    .word    0xE59611C8          @ 02039280
    .word    0xE59601CC          @ 02039284
    .word    0xE58D1008          @ 02039288
    .word    0xE58D000C          @ 0203928C
    .word    0xE3510000          @ 02039290
    .word    0xE28D4008          @ 02039294
    .word    0x0A000259          @ 02039298
    .word    0xE3A0000C          @ 0203929C
    .word    0xEBFFF343          @ 020392A0
    .word    0xE1B0A000          @ 020392A4
    .word    0x1A000006          @ 020392A8
    .word    0xE59F1970          @ 020392AC
    .word    0xE1A00009          @ 020392B0
    .word    0xEB002E0C          @ 020392B4
    .word    0xE28DDE15          @ 020392B8
    .word    0xE28DDA01          @ 020392BC
    .word    0xE1A0000B          @ 020392C0
    .word    0xE8BD8FF8          @ 020392C4
    .word    0xE59F1958          @ 020392C8
    .word    0xE1A00008          @ 020392CC
    .word    0xE28D2E15          @ 020392D0
    .word    0xE3A03A01          @ 020392D4
    .word    0xEB002D3C          @ 020392D8
    .word    0xE3500000          @ 020392DC
    .word    0x1A00000D          @ 020392E0
    .word    0xE1A0500B          @ 020392E4
    .word    0xE59F2928          @ 020392E8
    .word    0xE1A00009          @ 020392EC
    .word    0xE1A01005          @ 020392F0
    .word    0xEB002DF3          @ 020392F4
    .word    0xE3A04003          @ 020392F8
    .word    0xE1A00009          @ 020392FC
    .word    0xE1A01004          @ 02039300
    .word    0xE1A02005          @ 02039304
    .word    0xEB0009A6          @ 02039308
    .word    0xE28DDE15          @ 0203930C
    .word    0xE28DDA01          @ 02039310
    .word    0xE1A00004          @ 02039314
    .word    0xE8BD8FF8          @ 02039318
    .word    0xE28D0E15          @ 0203931C
    .word    0xE3A06000          @ 02039320
    .word    0xEBFF95B3          @ 02039324
    .word    0xE2800001          @ 02039328
    .word    0xEBFFF320          @ 0203932C
    .word    0xE58A0008          @ 02039330
    .word    0xE3500000          @ 02039334
    .word    0x1A000006          @ 02039338
    .word    0xE59F18E0          @ 0203933C
    .word    0xE1A00009          @ 02039340
    .word    0xEB002DE8          @ 02039344
    .word    0xE28DDE15          @ 02039348
    .word    0xE28DDA01          @ 0203934C
    .word    0xE1A0000B          @ 02039350
    .word    0xE8BD8FF8          @ 02039354
    .word    0xE28D1E15          @ 02039358
    .word    0xEBFF95AC          @ 0203935C
    .word    0xE88A00A0          @ 02039360
    .word    0xE1A00009          @ 02039364
    .word    0xE1A0300A          @ 02039368
    .word    0xE58D6000          @ 0203936C
    .word    0xE3A0100B          @ 02039370
    .word    0xE58D1004          @ 02039374
    .word    0xE8940006          @ 02039378
    .word    0xEB0009AA          @ 0203937C
    .word    0xE3500000          @ 02039380
    .word    0x0A00021E          @ 02039384
    .word    0xE28DDE15          @ 02039388
    .word    0xE28DDA01          @ 0203938C
    .word    0xE8BD8FF8          @ 02039390
    .word    0xE1A00009          @ 02039394
    .word    0xE1A01005          @ 02039398
    .word    0xEB002117          @ 0203939C
    .word    0xE1B04000          @ 020393A0
    .word    0x1A000006          @ 020393A4
    .word    0xE59F1874          @ 020393A8
    .word    0xE1A00009          @ 020393AC
    .word    0xEB002DCD          @ 020393B0
    .word    0xE28DDE15          @ 020393B4
    .word    0xE28DDA01          @ 020393B8
    .word    0xE1A0000B          @ 020393BC
    .word    0xE8BD8FF8          @ 020393C0
    .word    0xE59F185C          @ 020393C4
    .word    0xE1A00008          @ 020393C8
    .word    0xE28D2E15          @ 020393CC
    .word    0xE3A03A01          @ 020393D0
    .word    0xEB002CFD          @ 020393D4
    .word    0xE3500000          @ 020393D8
    .word    0x1A00000D          @ 020393DC
    .word    0xE1A0500B          @ 020393E0
    .word    0xE59F282C          @ 020393E4
    .word    0xE1A00009          @ 020393E8
    .word    0xE1A01005          @ 020393EC
    .word    0xEB002DB4          @ 020393F0
    .word    0xE3A04003          @ 020393F4
    .word    0xE1A00009          @ 020393F8
    .word    0xE1A01004          @ 020393FC
    .word    0xE1A02005          @ 02039400
    .word    0xEB000967          @ 02039404
    .word    0xE28DDE15          @ 02039408
    .word    0xE28DDA01          @ 0203940C
    .word    0xE1A00004          @ 02039410
    .word    0xE8BD8FF8          @ 02039414
    .word    0xE59F180C          @ 02039418
    .word    0xE28D0E15          @ 0203941C
    .word    0xE1A0800A          @ 02039420
    .word    0xEBFF962C          @ 02039424
    .word    0xE1B0A000          @ 02039428
    .word    0x1A00000C          @ 0203942C
    .word    0xE59F27E0          @ 02039430
    .word    0xE1A00009          @ 02039434
    .word    0xE1A0100B          @ 02039438
    .word    0xEB002DA1          @ 0203943C
    .word    0xE3A04003          @ 02039440
    .word    0xE1A00009          @ 02039444
    .word    0xE1A01004          @ 02039448
    .word    0xE1A0200B          @ 0203944C
    .word    0xEB000954          @ 02039450
    .word    0xE28DDE15          @ 02039454
    .word    0xE28DDA01          @ 02039458
    .word    0xE1A00004          @ 0203945C
    .word    0xE8BD8FF8          @ 02039460
    .word    0xE28A0008          @ 02039464
    .word    0xE5CA8000          @ 02039468
    .word    0xEBFF9561          @ 0203946C
    .word    0xE3500020          @ 02039470
    .word    0x0A00000C          @ 02039474
    .word    0xE59F2798          @ 02039478
    .word    0xE1A00009          @ 0203947C
    .word    0xE1A0100B          @ 02039480
    .word    0xEB002D8F          @ 02039484
    .word    0xE3A04003          @ 02039488
    .word    0xE1A00009          @ 0203948C
    .word    0xE1A01004          @ 02039490
    .word    0xE1A0200B          @ 02039494
    .word    0xEB000942          @ 02039498
    .word    0xE28DDE15          @ 0203949C
    .word    0xE28DDA01          @ 020394A0
    .word    0xE1A00004          @ 020394A4
    .word    0xE8BD8FF8          @ 020394A8
    .word    0xE5940014          @ 020394AC
    .word    0xEBFFF2CB          @ 020394B0
    .word    0xE5848014          @ 020394B4
    .word    0xE28A0008          @ 020394B8
    .word    0xEBFFF0DD          @ 020394BC
    .word    0xE5840014          @ 020394C0
    .word    0xE5940018          @ 020394C4
    .word    0xE28DA010          @ 020394C8
    .word    0xE2800001          @ 020394CC
    .word    0xE5840018          @ 020394D0
    .word    0xE59611B0          @ 020394D4
    .word    0xE59601B4          @ 020394D8
    .word    0xE58D1010          @ 020394DC
    .word    0xE58D0014          @ 020394E0
    .word    0xE3510000          @ 020394E4
    .word    0x0A0001C5          @ 020394E8
    .word    0xE59F673C          @ 020394EC
    .word    0xE1A00006          @ 020394F0
    .word    0xEBFFF2AE          @ 020394F4
    .word    0xE1B04000          @ 020394F8
    .word    0x1A000006          @ 020394FC
    .word    0xE59F171C          @ 02039500
    .word    0xE1A00009          @ 02039504
    .word    0xEB002D77          @ 02039508
    .word    0xE28DDE15          @ 0203950C
    .word    0xE28DDA01          @ 02039510
    .word    0xE1A0000B          @ 02039514
    .word    0xE8BD8FF8          @ 02039518
    .word    0xE28D1E15          @ 0203951C
    .word    0xE2840008          @ 02039520
    .word    0xE246200B          @ 02039524
    .word    0xEB002C69          @ 02039528
    .word    0xE88400A0          @ 0203952C
    .word    0xE1A00009          @ 02039530
    .word    0xE1A03004          @ 02039534
    .word    0xE58D8000          @ 02039538
    .word    0xE3A01006          @ 0203953C
    .word    0xE58D1004          @ 02039540
    .word    0xE89A0006          @ 02039544
    .word    0xEB000937          @ 02039548
    .word    0xE3500000          @ 0203954C
    .word    0x0A0001AB          @ 02039550
    .word    0xE28DDE15          @ 02039554
    .word    0xE28DDA01          @ 02039558
    .word    0xE8BD8FF8          @ 0203955C
    .word    0xE59611E0          @ 02039560
    .word    0xE59601E4          @ 02039564
    .word    0xE58D1018          @ 02039568
    .word    0xE58D001C          @ 0203956C
    .word    0xE3510000          @ 02039570
    .word    0xE28D4018          @ 02039574
    .word    0x0A0001A1          @ 02039578
    .word    0xE3A00008          @ 0203957C
    .word    0xEBFFF28B          @ 02039580
    .word    0xE1B03000          @ 02039584
    .word    0x1A000006          @ 02039588
    .word    0xE59F1690          @ 0203958C
    .word    0xE1A00009          @ 02039590
    .word    0xEB002D54          @ 02039594
    .word    0xE28DDE15          @ 02039598
    .word    0xE28DDA01          @ 0203959C
    .word    0xE1A0000B          @ 020395A0
    .word    0xE8BD8FF8          @ 020395A4
    .word    0xE88300A0          @ 020395A8
    .word    0xE1A00009          @ 020395AC
    .word    0xE58DA000          @ 020395B0
    .word    0xE3A0100A          @ 020395B4
    .word    0xE58D1004          @ 020395B8
    .word    0xE8940006          @ 020395BC
    .word    0xEB000919          @ 020395C0
    .word    0xE3500000          @ 020395C4
    .word    0x0A00018D          @ 020395C8
    .word    0xE28DDE15          @ 020395CC
    .word    0xE28DDA01          @ 020395D0
    .word    0xE8BD8FF8          @ 020395D4
    .word    0xE59611E8          @ 020395D8
    .word    0xE59601EC          @ 020395DC
    .word    0xE58D1020          @ 020395E0
    .word    0xE58D0024          @ 020395E4
    .word    0xE3510000          @ 020395E8
    .word    0xE28D4020          @ 020395EC
    .word    0x0A000183          @ 020395F0
    .word    0xE3A00008          @ 020395F4
    .word    0xEBFFF26D          @ 020395F8
    .word    0xE1B03000          @ 020395FC
    .word    0x1A000006          @ 02039600
    .word    0xE59F1618          @ 02039604
    .word    0xE1A00009          @ 02039608
    .word    0xEB002D36          @ 0203960C
    .word    0xE28DDE15          @ 02039610
    .word    0xE28DDA01          @ 02039614
    .word    0xE1A0000B          @ 02039618
    .word    0xE8BD8FF8          @ 0203961C
    .word    0xE88300A0          @ 02039620
    .word    0xE1A00009          @ 02039624
    .word    0xE58DA000          @ 02039628
    .word    0xE3A0100C          @ 0203962C
    .word    0xE58D1004          @ 02039630
    .word    0xE8940006          @ 02039634
    .word    0xEB0008FB          @ 02039638
    .word    0xE3500000          @ 0203963C
    .word    0x0A00016F          @ 02039640
    .word    0xE28DDE15          @ 02039644
    .word    0xE28DDA01          @ 02039648
    .word    0xE8BD8FF8          @ 0203964C
loc_02039650:
    mov      r0, sb                   @ 02039650 0900a0e1
    mov      r1, r5                   @ 02039654 0510a0e1
    bl       sub_02041800             @ 02039658 682000eb
    movs     r4, r0                   @ 0203965C 0040b0e1
    bne      loc_02039680             @ 02039660 0600001a
    ldr      r1, [pc, #0x5b8]         @ 02039664 b8159fe5 | string "Out of memory."
    mov      r0, sb                   @ 02039668 0900a0e1
    bl       sub_02044AEC             @ 0203966C 1e2d00eb
    add      sp, sp, #0x150           @ 02039670 15de8de2
    add      sp, sp, #0x1000          @ 02039674 01da8de2
    mov      r0, fp                   @ 02039678 0b00a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203967C f88fbde8
loc_02039680:
    ldr      r0, [r4, #8]             @ 02039680 080094e5
    cmp      r0, #0                   @ 02039684 000050e3
    bne      loc_02039718             @ 02039688 2200001a
    mov      r0, #0x1c                @ 0203968C 1c00a0e3
    bl       sub_02035FB4             @ 02039690 47f2ffeb
    str      r0, [r4, #8]             @ 02039694 080084e5
    cmp      r0, #0                   @ 02039698 000050e3
    bne      loc_020396BC             @ 0203969C 0600001a
    ldr      r1, [pc, #0x57c]         @ 020396A0 7c159fe5 | string "Out of memory."
    mov      r0, sb                   @ 020396A4 0900a0e1
    bl       sub_02044AEC             @ 020396A8 0f2d00eb
    add      sp, sp, #0x150           @ 020396AC 15de8de2
    add      sp, sp, #0x1000          @ 020396B0 01da8de2
    mov      r0, fp                   @ 020396B4 0b00a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020396B8 f88fbde8
loc_020396BC:
    mov      r1, #7                   @ 020396BC 0710a0e3
loc_020396C0:
    strb     sl, [r0]                 @ 020396C0 00a0c0e5
    strb     sl, [r0, #1]             @ 020396C4 01a0c0e5
    strb     sl, [r0, #2]             @ 020396C8 02a0c0e5
    strb     sl, [r0, #3]             @ 020396CC 03a0c0e5
    add      r0, r0, #4               @ 020396D0 040080e2
    subs     r1, r1, #1               @ 020396D4 011051e2
    mov      fp, #0                   @ 020396D8 00b0a0e3
    bne      loc_020396C0             @ 020396DC f7ffff1a
    ldr      r0, [r4, #0xc]           @ 020396E0 0c0094e5
    cmp      r0, #0                   @ 020396E4 000050e3
    ldreq    r1, [r6, #0x5d0]         @ 020396E8 d0159605
    addeq    r0, r1, #1               @ 020396EC 01008102
    streq    r0, [r6, #0x5d0]         @ 020396F0 d0058605
    ldreq    r0, [r4, #8]             @ 020396F4 08009405
    streq    r1, [r0]                 @ 020396F8 00108005
    beq      loc_02039718             @ 020396FC 0500000a
    ldr      r1, [r0]                 @ 02039700 001090e5
    ldr      r0, [r4, #8]             @ 02039704 080094e5
    str      r1, [r0]                 @ 02039708 001080e5
    ldr      r0, [r4, #0xc]           @ 0203970C 0c0094e5
    bl       sub_02041C08             @ 02039710 3c2100eb
    str      fp, [r4, #0xc]           @ 02039714 0cb084e5
loc_02039718:
    ldr      r1, [pc, #0x508]         @ 02039718 08159fe5 | string "\msg\"
    mov      r0, r8                   @ 0203971C 0800a0e1
    add      r2, sp, #0x150           @ 02039720 152e8de2
    mov      r3, #0x1000              @ 02039724 013aa0e3
    ldr      sl, [r4, #8]             @ 02039728 08a094e5
    bl       sub_020447D0             @ 0203972C 272c00eb
    cmp      r0, #0                   @ 02039730 000050e3
    bne      loc_02039770             @ 02039734 0d00001a
    mov      r5, #1                   @ 02039738 0150a0e3
    ldr      r2, [pc, #0x4d4]         @ 0203973C d4249fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039740 0900a0e1
    mov      r1, r5                   @ 02039744 0510a0e1
    bl       sub_02044AC8             @ 02039748 de2c00eb
    mov      r4, #3                   @ 0203974C 0340a0e3
    mov      r0, sb                   @ 02039750 0900a0e1
    mov      r1, r4                   @ 02039754 0410a0e1
    mov      r2, r5                   @ 02039758 0520a0e1
    bl       sub_0203B9A8             @ 0203975C 910800eb
    add      sp, sp, #0x150           @ 02039760 15de8de2
    add      sp, sp, #0x1000          @ 02039764 01da8de2
    mov      r0, r4                   @ 02039768 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203976C f88fbde8
loc_02039770:
    add      r4, sp, #0x40            @ 02039770 40408de2
    ldr      r1, [pc, #0x4b8]         @ 02039774 b8149fe5 | ptr 0x0214CCD0
    add      r0, sp, #0x150           @ 02039778 150e8de2
    mov      r2, r4                   @ 0203977C 0420a0e1
    mov      r3, #0x10                @ 02039780 1030a0e3
    bl       sub_020447D0             @ 02039784 112c00eb
    cmp      r0, #0                   @ 02039788 000050e3
    bne      loc_020397C8             @ 0203978C 0d00001a
    mov      r5, #1                   @ 02039790 0150a0e3
    ldr      r2, [pc, #0x47c]         @ 02039794 7c249fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039798 0900a0e1
    mov      r1, r5                   @ 0203979C 0510a0e1
    bl       sub_02044AC8             @ 020397A0 c82c00eb
    mov      r4, #3                   @ 020397A4 0340a0e3
    mov      r0, sb                   @ 020397A8 0900a0e1
    mov      r1, r4                   @ 020397AC 0410a0e1
    mov      r2, r5                   @ 020397B0 0520a0e1
    bl       sub_0203B9A8             @ 020397B4 7b0800eb
    add      sp, sp, #0x150           @ 020397B8 15de8de2
    add      sp, sp, #0x1000          @ 020397BC 01da8de2
    mov      r0, r4                   @ 020397C0 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020397C4 f88fbde8
loc_020397C8:
    mov      r0, r4                   @ 020397C8 0400a0e1
    bl       sub_020201C0             @ 020397CC 7b9affeb
    str      r0, [sl, #4]             @ 020397D0 04008ae5
    ldr      r0, [sl, #8]             @ 020397D4 08009ae5
    bl       sub_02035FE4             @ 020397D8 01f2ffeb
    mov      r4, #0                   @ 020397DC 0040a0e3
    ldr      r1, [pc, #0x450]         @ 020397E0 50149fe5 | string "/ss/"
    add      r0, sp, #0x150           @ 020397E4 150e8de2
    add      r2, sp, #0x50            @ 020397E8 50208de2
    mov      r3, #0x100               @ 020397EC 013ca0e3
    str      r4, [sl, #8]             @ 020397F0 08408ae5
    bl       sub_020447D0             @ 020397F4 f52b00eb
    cmp      r0, #0                   @ 020397F8 000050e3
    add      r8, sp, #0x50            @ 020397FC 50808de2
    strbeq   r4, [sp, #0x50]          @ 02039800 5040cd05
    mov      r0, r8                   @ 02039804 0800a0e1
    mov      r4, #0                   @ 02039808 0040a0e3
    bl       sub_02035838             @ 0203980C 09f0ffeb
    str      r0, [sl, #8]             @ 02039810 08008ae5
    cmp      r0, #0                   @ 02039814 000050e3
    bne      loc_02039838             @ 02039818 0600001a
    ldr      r1, [pc, #0x400]         @ 0203981C 00149fe5 | string "Out of memory."
    mov      r0, sb                   @ 02039820 0900a0e1
    bl       sub_02044AEC             @ 02039824 b02c00eb
    add      sp, sp, #0x150           @ 02039828 15de8de2
    add      sp, sp, #0x1000          @ 0203982C 01da8de2
    mov      r0, #1                   @ 02039830 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039834 f88fbde8
loc_02039838:
    ldr      r0, [sl, #0xc]           @ 02039838 0c009ae5
    bl       sub_02035FE4             @ 0203983C e8f1ffeb
    ldr      r1, [pc, #0x3f4]         @ 02039840 f4139fe5 | string "/ls/"
    add      r0, sp, #0x150           @ 02039844 150e8de2
    mov      r2, r8                   @ 02039848 0820a0e1
    mov      r3, #0x100               @ 0203984C 013ca0e3
    str      r4, [sl, #0xc]           @ 02039850 0c408ae5
    bl       sub_020447D0             @ 02039854 dd2b00eb
    cmp      r0, #0                   @ 02039858 000050e3
    strbeq   r4, [sp, #0x50]          @ 0203985C 5040cd05
    add      r0, sp, #0x50            @ 02039860 50008de2
    bl       sub_02035838             @ 02039864 f3efffeb
    str      r0, [sl, #0xc]           @ 02039868 0c008ae5
    cmp      r0, #0                   @ 0203986C 000050e3
    bne      loc_02039890             @ 02039870 0600001a
    ldr      r1, [pc, #0x3a8]         @ 02039874 a8139fe5 | string "Out of memory."
    mov      r0, sb                   @ 02039878 0900a0e1
    bl       sub_02044AEC             @ 0203987C 9a2c00eb
    add      sp, sp, #0x150           @ 02039880 15de8de2
    add      sp, sp, #0x1000          @ 02039884 01da8de2
    mov      r0, #1                   @ 02039888 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203988C f88fbde8
loc_02039890:
    ldr      r1, [pc, #0x3a8]         @ 02039890 a8139fe5 | string "/ip/"
    add      r0, sp, #0x150           @ 02039894 150e8de2
    add      r2, sp, #0x40            @ 02039898 40208de2
    mov      r3, #0x10                @ 0203989C 1030a0e3
    bl       sub_020447D0             @ 020398A0 ca2b00eb
    cmp      r0, #0                   @ 020398A4 000050e3
    moveq    r0, #0                   @ 020398A8 0000a003
    beq      loc_02039908             @ 020398AC 1500000a
    add      r0, sp, #0x40            @ 020398B0 40008de2
    bl       sub_020201C0             @ 020398B4 419affeb
    mov      r8, r0                   @ 020398B8 0080a0e1
    add      r0, sp, #0x40            @ 020398BC 40008de2
    bl       sub_020201C0             @ 020398C0 3e9affeb
    mov      fp, r0                   @ 020398C4 00b0a0e1
    add      r0, sp, #0x40            @ 020398C8 40008de2
    bl       sub_020201C0             @ 020398CC 3b9affeb
    mov      r4, r0                   @ 020398D0 0040a0e1
    add      r0, sp, #0x40            @ 020398D4 40008de2
    bl       sub_020201C0             @ 020398D8 389affeb
    lsr      r1, r4, #0x18            @ 020398DC 241ca0e1
    lsr      r0, r0, #8               @ 020398E0 2004a0e1
    lsl      r2, fp, #8               @ 020398E4 0b24a0e1
    and      r1, r1, #0xff            @ 020398E8 ff1001e2
    and      r0, r0, #0xff00          @ 020398EC ff0c00e2
    lsl      r3, r8, #0x18            @ 020398F0 083ca0e1
    orr      r0, r1, r0               @ 020398F4 000081e1
    and      r2, r2, #0xff0000        @ 020398F8 ff2802e2
    and      r1, r3, #0xff000000      @ 020398FC ff1403e2
    orr      r0, r2, r0               @ 02039900 000082e1
    orr      r0, r1, r0               @ 02039904 000081e1
loc_02039908:
    add      r4, sp, #0x40            @ 02039908 40408de2
    str      r0, [sl, #0x10]          @ 0203990C 10008ae5
    ldr      r1, [pc, #0x32c]         @ 02039910 2c139fe5 | ptr 0x0214CCEC
    add      r0, sp, #0x150           @ 02039914 150e8de2
    mov      r2, r4                   @ 02039918 0420a0e1
    mov      r3, #0x10                @ 0203991C 1030a0e3
    bl       sub_020447D0             @ 02039920 aa2b00eb
    cmp      r0, #0                   @ 02039924 000050e3
    moveq    r0, #0                   @ 02039928 0000a003
    beq      loc_02039954             @ 0203992C 0800000a
    mov      r0, r4                   @ 02039930 0400a0e1
    bl       sub_020201C0             @ 02039934 219affeb
    lsl      r0, r0, #0x10            @ 02039938 0008a0e1
    lsr      r0, r0, #0x10            @ 0203993C 2008a0e1
    asr      r1, r0, #8               @ 02039940 4014a0e1
    lsl      r0, r0, #8               @ 02039944 0004a0e1
    and      r1, r1, #0xff            @ 02039948 ff1001e2
    and      r0, r0, #0xff00          @ 0203994C ff0c00e2
    orr      r0, r1, r0               @ 02039950 000081e1
loc_02039954:
    add      r4, sp, #0x40            @ 02039954 40408de2
    strh     r0, [sl, #0x14]          @ 02039958 b401cae1
    ldr      r1, [pc, #0x2e4]         @ 0203995C e4129fe5 | string "/qm/"
    add      r0, sp, #0x150           @ 02039960 150e8de2
    mov      r2, r4                   @ 02039964 0420a0e1
    mov      r3, #0x10                @ 02039968 1030a0e3
    bl       sub_020447D0             @ 0203996C 972b00eb
    cmp      r0, #0                   @ 02039970 000050e3
    moveq    r0, #0                   @ 02039974 0000a003
    beq      loc_02039984             @ 02039978 0100000a
    mov      r0, r4                   @ 0203997C 0400a0e1
    bl       sub_020201C0             @ 02039980 0e9affeb
loc_02039984:
    str      r0, [sl, #0x18]          @ 02039984 18008ae5
    ldr      r1, [r6, #0x1b8]         @ 02039988 b81196e5
    ldr      r0, [r6, #0x1bc]         @ 0203998C bc0196e5
    str      r1, [sp, #0x28]          @ 02039990 28108de5
    str      r0, [sp, #0x2c]          @ 02039994 2c008de5
    cmp      r1, #0                   @ 02039998 000051e3
    mov      r6, #0                   @ 0203999C 0060a0e3
    add      r4, sp, #0x28            @ 020399A0 28408de2
    beq      loc_02039C04             @ 020399A4 9600000a
    mov      r0, #0xc                 @ 020399A8 0c00a0e3
    bl       sub_02035FB4             @ 020399AC 80f1ffeb
    movs     r3, r0                   @ 020399B0 0030b0e1
    bne      loc_020399D4             @ 020399B4 0600001a
    ldr      r1, [pc, #0x264]         @ 020399B8 64129fe5 | string "Out of memory."
    mov      r0, sb                   @ 020399BC 0900a0e1
    bl       sub_02044AEC             @ 020399C0 492c00eb
    add      sp, sp, #0x150           @ 020399C4 15de8de2
    add      sp, sp, #0x1000          @ 020399C8 01da8de2
    mov      r0, #1                   @ 020399CC 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020399D0 f88fbde8
loc_020399D4:
    str      r5, [r3]                 @ 020399D4 005083e5
    ldr      r0, [sl]                 @ 020399D8 00009ae5
    mov      r1, #5                   @ 020399DC 0510a0e3
    str      r0, [r3, #8]             @ 020399E0 080083e5
    str      r7, [r3, #4]             @ 020399E4 047083e5
    str      r6, [sp]                 @ 020399E8 00608de5
    str      r1, [sp, #4]             @ 020399EC 04108de5
    mov      r0, sb                   @ 020399F0 0900a0e1
    ldm      r4, {r1, r2}             @ 020399F4 060094e8
    bl       sub_0203BA2C             @ 020399F8 0b0800eb
    cmp      r0, #0                   @ 020399FC 000050e3
    beq      loc_02039C04             @ 02039A00 7f00000a
    add      sp, sp, #0x150           @ 02039A04 15de8de2
    add      sp, sp, #0x1000          @ 02039A08 01da8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039A0C f88fbde8
loc_02039A10:
    ldr      r1, [pc, #0x210]         @ 02039A10 10129fe5 | string "\msg\"
    mov      r0, r8                   @ 02039A14 0800a0e1
    mov      r2, r7                   @ 02039A18 0720a0e1
    mov      r3, #0x1000              @ 02039A1C 013aa0e3
    bl       sub_020447D0             @ 02039A20 6a2b00eb
    cmp      r0, #0                   @ 02039A24 000050e3
    mov      r4, #3                   @ 02039A28 0340a0e3
    bne      loc_02039A60             @ 02039A2C 0b00001a
    ldr      r2, [pc, #0x1e0]         @ 02039A30 e0219fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039A34 0900a0e1
    mov      r1, fp                   @ 02039A38 0b10a0e1
    bl       sub_02044AC8             @ 02039A3C 212c00eb
    mov      r0, sb                   @ 02039A40 0900a0e1
    mov      r1, r4                   @ 02039A44 0410a0e1
    mov      r2, fp                   @ 02039A48 0b20a0e1
    bl       sub_0203B9A8             @ 02039A4C d50700eb
    add      sp, sp, #0x150           @ 02039A50 15de8de2
    add      sp, sp, #0x1000          @ 02039A54 01da8de2
    mov      r0, r4                   @ 02039A58 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039A5C f88fbde8
loc_02039A60:
    ldr      r1, [pc, #0x1dc]         @ 02039A60 dc119fe5 | ptr 0x0214CCEC
    mov      r0, r7                   @ 02039A64 0700a0e1
    bl       memcpy_0201ECDC          @ 02039A68 9b94ffeb
    cmp      r0, #0                   @ 02039A6C 000050e3
    bne      loc_02039AA4             @ 02039A70 0b00001a
    ldr      r2, [pc, #0x19c]         @ 02039A74 9c219fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039A78 0900a0e1
    mov      r1, fp                   @ 02039A7C 0b10a0e1
    bl       sub_02044AC8             @ 02039A80 102c00eb
    mov      r0, sb                   @ 02039A84 0900a0e1
    mov      r1, r4                   @ 02039A88 0410a0e1
    mov      r2, fp                   @ 02039A8C 0b20a0e1
    bl       sub_0203B9A8             @ 02039A90 c40700eb
    add      sp, sp, #0x150           @ 02039A94 15de8de2
    add      sp, sp, #0x1000          @ 02039A98 01da8de2
    mov      r0, r4                   @ 02039A9C 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039AA0 f88fbde8
loc_02039AA4:
    ldrsb    r1, [r0, #3]             @ 02039AA4 d310d0e1
    cmp      r1, #0                   @ 02039AA8 000051e3
    bne      loc_02039AE0             @ 02039AAC 0b00001a
    ldr      r2, [pc, #0x160]         @ 02039AB0 60219fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039AB4 0900a0e1
    mov      r1, fp                   @ 02039AB8 0b10a0e1
    bl       sub_02044AC8             @ 02039ABC 012c00eb
    mov      r0, sb                   @ 02039AC0 0900a0e1
    mov      r1, r4                   @ 02039AC4 0410a0e1
    mov      r2, fp                   @ 02039AC8 0b20a0e1
    bl       sub_0203B9A8             @ 02039ACC b50700eb
    add      sp, sp, #0x150           @ 02039AD0 15de8de2
    add      sp, sp, #0x1000          @ 02039AD4 01da8de2
    mov      r0, r4                   @ 02039AD8 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039ADC f88fbde8
loc_02039AE0:
    add      r0, r0, #3               @ 02039AE0 030080e2
    bl       sub_020201C0             @ 02039AE4 b599ffeb
    mov      r4, r0                   @ 02039AE8 0040a0e1
    ldr      r1, [pc, #0x158]         @ 02039AEC 58119fe5 | ptr 0x0214CCF8
    mov      r0, r7                   @ 02039AF0 0700a0e1
    bl       memcpy_0201ECDC          @ 02039AF4 7894ffeb
    movs     r1, r0                   @ 02039AF8 0010b0e1
    strbeq   sl, [sp, #0x50]          @ 02039AFC 50a0cd05
    beq      loc_02039B14             @ 02039B00 0300000a
    add      r0, sp, #0x50            @ 02039B04 50008de2
    add      r1, r1, #3               @ 02039B08 031081e2
    mov      r2, #0x100               @ 02039B0C 012ca0e3
    bl       sub_020446D4             @ 02039B10 ef2a00eb
loc_02039B14:
    ldr      r1, [r6, #0x1d0]         @ 02039B14 d01196e5
    ldr      r0, [r6, #0x1d4]         @ 02039B18 d40196e5
    str      r1, [sp, #0x30]          @ 02039B1C 30108de5
    str      r0, [sp, #0x34]          @ 02039B20 34008de5
    cmp      r1, #0                   @ 02039B24 000051e3
    add      r7, sp, #0x30            @ 02039B28 30708de2
    beq      loc_02039C04             @ 02039B2C 3400000a
    mov      r0, #0x108               @ 02039B30 420fa0e3
    bl       sub_02035FB4             @ 02039B34 1ef1ffeb
    movs     r6, r0                   @ 02039B38 0060b0e1
    bne      loc_02039B5C             @ 02039B3C 0600001a
    ldr      r1, [pc, #0xdc]          @ 02039B40 dc109fe5 | string "Out of memory."
    mov      r0, sb                   @ 02039B44 0900a0e1
    bl       sub_02044AEC             @ 02039B48 e72b00eb
    add      sp, sp, #0x150           @ 02039B4C 15de8de2
    add      sp, sp, #0x1000          @ 02039B50 01da8de2
    mov      r0, #1                   @ 02039B54 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039B58 f88fbde8
loc_02039B5C:
    str      r5, [r6]                 @ 02039B5C 005086e5
    add      r1, sp, #0x50            @ 02039B60 50108de2
    add      r0, r6, #8               @ 02039B64 080086e2
    str      r4, [r6, #4]             @ 02039B68 044086e5
    bl       sub_0201EA14             @ 02039B6C a893ffeb
    str      sl, [sp]                 @ 02039B70 00a08de5
    mov      r0, sb                   @ 02039B74 0900a0e1
    mov      r3, r6                   @ 02039B78 0630a0e1
    str      sl, [sp, #4]             @ 02039B7C 04a08de5
    ldm      r7, {r1, r2}             @ 02039B80 060097e8
    bl       sub_0203BA2C             @ 02039B84 a80700eb
    cmp      r0, #0                   @ 02039B88 000050e3
    beq      loc_02039C04             @ 02039B8C 1c00000a
    add      sp, sp, #0x150           @ 02039B90 15de8de2
    add      sp, sp, #0x1000          @ 02039B94 01da8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039B98 f88fbde8
loc_02039B9C:
    ldr      r1, [pc, #0x84]          @ 02039B9C 84109fe5 | string "\msg\"
    add      r2, sp, #0x150           @ 02039BA0 152e8de2
    mov      r0, r8                   @ 02039BA4 0800a0e1
    mov      r3, #0x1000              @ 02039BA8 013aa0e3
    bl       sub_020447D0             @ 02039BAC 072b00eb
    cmp      r0, #0                   @ 02039BB0 000050e3
    bne      loc_02039BE8             @ 02039BB4 0b00001a
    ldr      r2, [pc, #0x58]          @ 02039BB8 58209fe5 | string "Unexpected data was received from the server."
    mov      r0, sb                   @ 02039BBC 0900a0e1
    mov      r1, fp                   @ 02039BC0 0b10a0e1
    bl       sub_02044AC8             @ 02039BC4 bf2b00eb
    mov      r0, sb                   @ 02039BC8 0900a0e1
    mov      r1, #3                   @ 02039BCC 0310a0e3
    mov      r2, fp                   @ 02039BD0 0b20a0e1
    bl       sub_0203B9A8             @ 02039BD4 730700eb
    add      sp, sp, #0x150           @ 02039BD8 15de8de2
    add      sp, sp, #0x1000          @ 02039BDC 01da8de2
    mov      r0, #3                   @ 02039BE0 0300a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039BE4 f88fbde8
loc_02039BE8:
    ldr      r3, [pc, #0x60]          @ 02039BE8 60309fe5 | ptr 0x0214CCFC
    str      sl, [sp]                 @ 02039BEC 00a08de5
    mov      r0, sb                   @ 02039BF0 0900a0e1
    mov      r1, r5                   @ 02039BF4 0510a0e1
    mov      r2, #0x67                @ 02039BF8 6720a0e3
    str      sl, [sp, #4]             @ 02039BFC 04a08de5
    bl       sub_0203A5F8             @ 02039C00 7c0200eb
loc_02039C04:
    mov      r0, #0                   @ 02039C04 0000a0e3
    add      sp, sp, #0x150           @ 02039C08 15de8de2
    add      sp, sp, #0x1000          @ 02039C0C 01da8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039C10 f88fbde8
    .word    0x0214CC68          @ 02039C14 | ptr to string "\bm\"
    .word    0x0214CC70          @ 02039C18 | ptr to string "Unexpected data was received from the server."
    .word    0x0214CCA0          @ 02039C1C
    .word    0x0214CCA4          @ 02039C20 | ptr to string "\date\"
    .word    0x0214CCAC          @ 02039C24 | ptr to string "Out of memory."
    .word    0x0214CCBC          @ 02039C28 | ptr to string "\msg\"
    .word    0x0214CCC4          @ 02039C2C | ptr to string "/signed/"
    .word    0x0000040C          @ 02039C30
    .word    0x0214CCD0          @ 02039C34
    .word    0x0214CCD4          @ 02039C38 | ptr to string "/ss/"
    .word    0x0214CCDC          @ 02039C3C | ptr to string "/ls/"
    .word    0x0214CCE4          @ 02039C40 | ptr to string "/ip/"
    .word    0x0214CCEC          @ 02039C44
    .word    0x0214CCF0          @ 02039C48 | ptr to string "/qm/"
    .word    0x0214CCF8          @ 02039C4C
    .word    0x0214CCFC          @ 02039C50

@ ======================================================================
@ filesys_02039C54  [arm]  addr=0x02039C54 size=0x8C4  category=filesys
@   - References strings: "\profile\" | "Unexpected data was received from the se" | "Out of memory."
@   - Calls: timer_02035804, sub_020447D0, sub_02044AC8, sub_0203B9A8, sub_020201C0, sub_02041800, sub_02044AEC, sub_02035FB4 ...
@   - Called from 1 known site(s)
@ ======================================================================
filesys_02039C54:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02039C54 f04f2de9
    sub      sp, sp, #0x14            @ 02039C58 14d04de2
    sub      sp, sp, #0x400           @ 02039C5C 01db4de2
    mov      sb, #0                   @ 02039C60 0090a0e3
    mov      r7, r0                   @ 02039C64 0070a0e1
    mov      r0, sb                   @ 02039C68 0900a0e1
    mov      r6, r1                   @ 02039C6C 0160a0e1
    ldr      r4, [r7]                 @ 02039C70 004097e5
    bl       timer_02035804           @ 02039C74 e2eeffeb
    add      r5, sp, #0x14            @ 02039C78 14508de2
    mov      fp, r0                   @ 02039C7C 00b0a0e1
    ldr      r1, [pc, #0x848]         @ 02039C80 48189fe5 | string "\profile\"
    mov      r0, r6                   @ 02039C84 0600a0e1
    mov      r2, r5                   @ 02039C88 0520a0e1
    mov      r3, #0x400               @ 02039C8C 013ba0e3
    bl       sub_020447D0             @ 02039C90 ce2a00eb
    cmp      r0, #0                   @ 02039C94 000050e3
    bne      loc_02039CD4             @ 02039C98 0d00001a
    mov      r5, #1                   @ 02039C9C 0150a0e3
    ldr      r2, [pc, #0x82c]         @ 02039CA0 2c289fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 02039CA4 0700a0e1
    mov      r1, r5                   @ 02039CA8 0510a0e1
    bl       sub_02044AC8             @ 02039CAC 852b00eb
    mov      r4, #3                   @ 02039CB0 0340a0e3
    mov      r0, r7                   @ 02039CB4 0700a0e1
    mov      r1, r4                   @ 02039CB8 0410a0e1
    mov      r2, r5                   @ 02039CBC 0520a0e1
    bl       sub_0203B9A8             @ 02039CC0 380700eb
    add      sp, sp, #0x14            @ 02039CC4 14d08de2
    add      sp, sp, #0x400           @ 02039CC8 01db8de2
    mov      r0, r4                   @ 02039CCC 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039CD0 f08fbde8
loc_02039CD4:
    mov      r0, r5                   @ 02039CD4 0500a0e1
    bl       sub_020201C0             @ 02039CD8 3899ffeb
    str      r0, [sp, #8]             @ 02039CDC 08008de5
    ldr      r1, [sp, #8]             @ 02039CE0 08109de5
    mov      r0, r7                   @ 02039CE4 0700a0e1
    bl       sub_02041800             @ 02039CE8 c41e00eb
    movs     r8, r0                   @ 02039CEC 0080b0e1
    bne      loc_02039D10             @ 02039CF0 0600001a
    ldr      r1, [pc, #0x7dc]         @ 02039CF4 dc179fe5 | string "Out of memory."
    mov      r0, r7                   @ 02039CF8 0700a0e1
    bl       sub_02044AEC             @ 02039CFC 7a2b00eb
    add      sp, sp, #0x14            @ 02039D00 14d08de2
    add      sp, sp, #0x400           @ 02039D04 01db8de2
    mov      r0, #1                   @ 02039D08 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039D0C f08fbde8
loc_02039D10:
    ldr      r5, [r8, #0xc]           @ 02039D10 0c5098e5
    cmp      r5, #0                   @ 02039D14 000055e3
    bne      loc_02039DDC             @ 02039D18 2f00001a
    mov      r5, #0x3c                @ 02039D1C 3c50a0e3
    mov      r0, r5                   @ 02039D20 0500a0e1
    bl       sub_02035FB4             @ 02039D24 a2f0ffeb
    str      r0, [r8, #0xc]           @ 02039D28 0c0088e5
    cmp      r0, #0                   @ 02039D2C 000050e3
    bne      loc_02039D50             @ 02039D30 0600001a
    ldr      r1, [pc, #0x79c]         @ 02039D34 9c179fe5 | string "Out of memory."
    mov      r0, r7                   @ 02039D38 0700a0e1
    bl       sub_02044AEC             @ 02039D3C 6a2b00eb
    add      sp, sp, #0x14            @ 02039D40 14d08de2
    add      sp, sp, #0x400           @ 02039D44 01db8de2
    mov      r0, #1                   @ 02039D48 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039D4C f08fbde8
loc_02039D50:
    mov      r1, sb                   @ 02039D50 0910a0e1
    mov      r2, r5                   @ 02039D54 0520a0e1
    bl       sub_0201C62C             @ 02039D58 338affeb
    ldr      r0, [r8, #8]             @ 02039D5C 080098e5
    cmp      r0, #0                   @ 02039D60 000050e3
    ldreq    r1, [r4, #0x5d0]         @ 02039D64 d0159405
    addeq    r0, r1, #1               @ 02039D68 01008102
    streq    r0, [r4, #0x5d0]         @ 02039D6C d0058405
    ldreq    r0, [r8, #0xc]           @ 02039D70 0c009805
    streq    r1, [r0]                 @ 02039D74 00108005
    beq      loc_02039D94             @ 02039D78 0500000a
    ldr      r1, [r0]                 @ 02039D7C 001090e5
    ldr      r0, [r8, #0xc]           @ 02039D80 0c0098e5
    str      r1, [r0]                 @ 02039D84 001080e5
    ldr      r0, [r8, #8]             @ 02039D88 080098e5
    bl       sub_02041BD8             @ 02039D8C 911f00eb
    str      sb, [r8, #8]             @ 02039D90 089088e5
loc_02039D94:
    mov      sb, #1                   @ 02039D94 0190a0e3
    ldr      r2, [pc, #0x73c]         @ 02039D98 3c279fe5 | func pointer
    mov      r1, sb                   @ 02039D9C 0910a0e1
    mov      r0, #8                   @ 02039DA0 0800a0e3
    bl       sub_02033B54             @ 02039DA4 6ae7ffeb
    ldr      r1, [r8, #0xc]           @ 02039DA8 0c1098e5
    str      r0, [r1, #0x38]          @ 02039DAC 380081e5
    ldr      r5, [r8, #0xc]           @ 02039DB0 0c5098e5
    ldr      r0, [r5, #0x38]          @ 02039DB4 380095e5
    cmp      r0, #0                   @ 02039DB8 000050e3
    bne      loc_02039DDC             @ 02039DBC 0600001a
    ldr      r1, [pc, #0x710]         @ 02039DC0 10179fe5 | string "Out of memory."
    mov      r0, r7                   @ 02039DC4 0700a0e1
    bl       sub_02044AEC             @ 02039DC8 472b00eb
    add      sp, sp, #0x14            @ 02039DCC 14d08de2
    add      sp, sp, #0x400           @ 02039DD0 01db8de2
    mov      r0, sb                   @ 02039DD4 0900a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039DD8 f08fbde8
loc_02039DDC:
    ldr      r1, [pc, #0x6fc]         @ 02039DDC fc169fe5 | string "\state\"
    mov      r0, r6                   @ 02039DE0 0600a0e1
    add      r2, sp, #0x14            @ 02039DE4 14208de2
    mov      r3, #0x400               @ 02039DE8 013ba0e3
    bl       sub_020447D0             @ 02039DEC 772a00eb
    cmp      r0, #0                   @ 02039DF0 000050e3
    bne      loc_02039E30             @ 02039DF4 0d00001a
    mov      r5, #1                   @ 02039DF8 0150a0e3
    ldr      r2, [pc, #0x6d0]         @ 02039DFC d0269fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 02039E00 0700a0e1
    mov      r1, r5                   @ 02039E04 0510a0e1
    bl       sub_02044AC8             @ 02039E08 2e2b00eb
    mov      r4, #3                   @ 02039E0C 0340a0e3
    mov      r0, r7                   @ 02039E10 0700a0e1
    mov      r1, r4                   @ 02039E14 0410a0e1
    mov      r2, r5                   @ 02039E18 0520a0e1
    bl       sub_0203B9A8             @ 02039E1C e10600eb
    add      sp, sp, #0x14            @ 02039E20 14d08de2
    add      sp, sp, #0x400           @ 02039E24 01db8de2
    mov      r0, r4                   @ 02039E28 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039E2C f08fbde8
loc_02039E30:
    add      r0, sp, #0x14            @ 02039E30 14008de2
    bl       sub_020201C0             @ 02039E34 e198ffeb
    str      r0, [r5, #4]             @ 02039E38 040085e5
    ldr      r1, [pc, #0x6a0]         @ 02039E3C a0169fe5 | string "\bip\"
    mov      r0, r6                   @ 02039E40 0600a0e1
    add      r2, sp, #0x14            @ 02039E44 14208de2
    mov      r3, #0x400               @ 02039E48 013ba0e3
    bl       sub_020447D0             @ 02039E4C 5f2a00eb
    cmp      r0, #0                   @ 02039E50 000050e3
    bne      loc_02039E90             @ 02039E54 0d00001a
    mov      r5, #1                   @ 02039E58 0150a0e3
    ldr      r2, [pc, #0x670]         @ 02039E5C 70269fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 02039E60 0700a0e1
    mov      r1, r5                   @ 02039E64 0510a0e1
    bl       sub_02044AC8             @ 02039E68 162b00eb
    mov      r4, #3                   @ 02039E6C 0340a0e3
    mov      r0, r7                   @ 02039E70 0700a0e1
    mov      r1, r4                   @ 02039E74 0410a0e1
    mov      r2, r5                   @ 02039E78 0520a0e1
    bl       sub_0203B9A8             @ 02039E7C c90600eb
    add      sp, sp, #0x14            @ 02039E80 14d08de2
    add      sp, sp, #0x400           @ 02039E84 01db8de2
    mov      r0, r4                   @ 02039E88 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039E8C f08fbde8
loc_02039E90:
    add      r0, sp, #0x14            @ 02039E90 14008de2
    bl       sub_020201C0             @ 02039E94 c998ffeb
    mov      sl, r0                   @ 02039E98 00a0a0e1
    add      r0, sp, #0x14            @ 02039E9C 14008de2
    bl       sub_020201C0             @ 02039EA0 c698ffeb
    mov      sb, r0                   @ 02039EA4 0090a0e1
    add      r0, sp, #0x14            @ 02039EA8 14008de2
    bl       sub_020201C0             @ 02039EAC c398ffeb
    mov      r8, r0                   @ 02039EB0 0080a0e1
    add      r0, sp, #0x14            @ 02039EB4 14008de2
    bl       sub_020201C0             @ 02039EB8 c098ffeb
    lsl      r1, sl, #0x18            @ 02039EBC 0a1ca0e1
    lsr      r3, r8, #0x18            @ 02039EC0 283ca0e1
    lsr      r0, r0, #8               @ 02039EC4 2004a0e1
    and      r2, r1, #0xff000000      @ 02039EC8 ff2401e2
    lsl      r1, sb, #8               @ 02039ECC 0914a0e1
    and      r3, r3, #0xff            @ 02039ED0 ff3003e2
    and      r0, r0, #0xff00          @ 02039ED4 ff0c00e2
    orr      r0, r3, r0               @ 02039ED8 000083e1
    and      r1, r1, #0xff0000        @ 02039EDC ff1801e2
    orr      r0, r1, r0               @ 02039EE0 000081e1
    orr      r0, r2, r0               @ 02039EE4 000082e1
    str      r0, [r5, #0x1c]          @ 02039EE8 1c0085e5
    ldr      r1, [pc, #0x5f4]         @ 02039EEC f4159fe5 | string "\bport\"
    mov      r0, r6                   @ 02039EF0 0600a0e1
    add      r2, sp, #0x14            @ 02039EF4 14208de2
    mov      r3, #0x400               @ 02039EF8 013ba0e3
    bl       sub_020447D0             @ 02039EFC 332a00eb
    cmp      r0, #0                   @ 02039F00 000050e3
    bne      loc_02039F40             @ 02039F04 0d00001a
    mov      r5, #1                   @ 02039F08 0150a0e3
    ldr      r2, [pc, #0x5c0]         @ 02039F0C c0259fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 02039F10 0700a0e1
    mov      r1, r5                   @ 02039F14 0510a0e1
    bl       sub_02044AC8             @ 02039F18 ea2a00eb
    mov      r4, #3                   @ 02039F1C 0340a0e3
    mov      r0, r7                   @ 02039F20 0700a0e1
    mov      r1, r4                   @ 02039F24 0410a0e1
    mov      r2, r5                   @ 02039F28 0520a0e1
    bl       sub_0203B9A8             @ 02039F2C 9d0600eb
    add      sp, sp, #0x14            @ 02039F30 14d08de2
    add      sp, sp, #0x400           @ 02039F34 01db8de2
    mov      r0, r4                   @ 02039F38 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039F3C f08fbde8
loc_02039F40:
    add      r0, sp, #0x14            @ 02039F40 14008de2
    bl       sub_020201C0             @ 02039F44 9d98ffeb
    strh     r0, [r5, #0x20]          @ 02039F48 b002c5e1
    ldr      r1, [pc, #0x598]         @ 02039F4C 98159fe5 | string "\hostip\"
    mov      r0, r6                   @ 02039F50 0600a0e1
    add      r2, sp, #0x14            @ 02039F54 14208de2
    mov      r3, #0x400               @ 02039F58 013ba0e3
    bl       sub_020447D0             @ 02039F5C 1b2a00eb
    cmp      r0, #0                   @ 02039F60 000050e3
    bne      loc_02039FA0             @ 02039F64 0d00001a
    mov      r5, #1                   @ 02039F68 0150a0e3
    ldr      r2, [pc, #0x560]         @ 02039F6C 60259fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 02039F70 0700a0e1
    mov      r1, r5                   @ 02039F74 0510a0e1
    bl       sub_02044AC8             @ 02039F78 d22a00eb
    mov      r4, #3                   @ 02039F7C 0340a0e3
    mov      r0, r7                   @ 02039F80 0700a0e1
    mov      r1, r4                   @ 02039F84 0410a0e1
    mov      r2, r5                   @ 02039F88 0520a0e1
    bl       sub_0203B9A8             @ 02039F8C 850600eb
    add      sp, sp, #0x14            @ 02039F90 14d08de2
    add      sp, sp, #0x400           @ 02039F94 01db8de2
    mov      r0, r4                   @ 02039F98 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02039F9C f08fbde8
loc_02039FA0:
    add      r0, sp, #0x14            @ 02039FA0 14008de2
    bl       sub_020201C0             @ 02039FA4 8598ffeb
    mov      sl, r0                   @ 02039FA8 00a0a0e1
    add      r0, sp, #0x14            @ 02039FAC 14008de2
    bl       sub_020201C0             @ 02039FB0 8298ffeb
    mov      sb, r0                   @ 02039FB4 0090a0e1
    add      r0, sp, #0x14            @ 02039FB8 14008de2
    bl       sub_020201C0             @ 02039FBC 7f98ffeb
    mov      r8, r0                   @ 02039FC0 0080a0e1
    add      r0, sp, #0x14            @ 02039FC4 14008de2
    bl       sub_020201C0             @ 02039FC8 7c98ffeb
    lsl      r1, sl, #0x18            @ 02039FCC 0a1ca0e1
    lsr      r3, r8, #0x18            @ 02039FD0 283ca0e1
    lsr      r0, r0, #8               @ 02039FD4 2004a0e1
    and      r2, r1, #0xff000000      @ 02039FD8 ff2401e2
    lsl      r1, sb, #8               @ 02039FDC 0914a0e1
    and      r3, r3, #0xff            @ 02039FE0 ff3003e2
    and      r0, r0, #0xff00          @ 02039FE4 ff0c00e2
    orr      r0, r3, r0               @ 02039FE8 000083e1
    and      r1, r1, #0xff0000        @ 02039FEC ff1801e2
    orr      r0, r1, r0               @ 02039FF0 000081e1
    orr      r0, r2, r0               @ 02039FF4 000082e1
    str      r0, [r5, #0x24]          @ 02039FF8 240085e5
    ldr      r1, [pc, #0x4ec]         @ 02039FFC ec149fe5 | string "\hprivip\"
    mov      r0, r6                   @ 0203A000 0600a0e1
    add      r2, sp, #0x14            @ 0203A004 14208de2
    mov      r3, #0x400               @ 0203A008 013ba0e3
    bl       sub_020447D0             @ 0203A00C ef2900eb
    cmp      r0, #0                   @ 0203A010 000050e3
    bne      loc_0203A050             @ 0203A014 0d00001a
    mov      r5, #1                   @ 0203A018 0150a0e3
    ldr      r2, [pc, #0x4b0]         @ 0203A01C b0249fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A020 0700a0e1
    mov      r1, r5                   @ 0203A024 0510a0e1
    bl       sub_02044AC8             @ 0203A028 a62a00eb
    mov      r4, #3                   @ 0203A02C 0340a0e3
    mov      r0, r7                   @ 0203A030 0700a0e1
    mov      r1, r4                   @ 0203A034 0410a0e1
    mov      r2, r5                   @ 0203A038 0520a0e1
    bl       sub_0203B9A8             @ 0203A03C 590600eb
    add      sp, sp, #0x14            @ 0203A040 14d08de2
    add      sp, sp, #0x400           @ 0203A044 01db8de2
    mov      r0, r4                   @ 0203A048 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A04C f08fbde8
loc_0203A050:
    add      r0, sp, #0x14            @ 0203A050 14008de2
    bl       sub_020201C0             @ 0203A054 5998ffeb
    mov      sl, r0                   @ 0203A058 00a0a0e1
    add      r0, sp, #0x14            @ 0203A05C 14008de2
    bl       sub_020201C0             @ 0203A060 5698ffeb
    mov      sb, r0                   @ 0203A064 0090a0e1
    add      r0, sp, #0x14            @ 0203A068 14008de2
    bl       sub_020201C0             @ 0203A06C 5398ffeb
    mov      r8, r0                   @ 0203A070 0080a0e1
    add      r0, sp, #0x14            @ 0203A074 14008de2
    bl       sub_020201C0             @ 0203A078 5098ffeb
    lsl      r1, sl, #0x18            @ 0203A07C 0a1ca0e1
    lsr      r3, r8, #0x18            @ 0203A080 283ca0e1
    lsr      r0, r0, #8               @ 0203A084 2004a0e1
    and      r2, r1, #0xff000000      @ 0203A088 ff2401e2
    lsl      r1, sb, #8               @ 0203A08C 0914a0e1
    and      r3, r3, #0xff            @ 0203A090 ff3003e2
    and      r0, r0, #0xff00          @ 0203A094 ff0c00e2
    orr      r0, r3, r0               @ 0203A098 000083e1
    and      r1, r1, #0xff0000        @ 0203A09C ff1801e2
    orr      r0, r1, r0               @ 0203A0A0 000081e1
    orr      r0, r2, r0               @ 0203A0A4 000082e1
    str      r0, [r5, #0x28]          @ 0203A0A8 280085e5
    ldr      r1, [pc, #0x440]         @ 0203A0AC 40149fe5 | string "\qport\"
    mov      r0, r6                   @ 0203A0B0 0600a0e1
    add      r2, sp, #0x14            @ 0203A0B4 14208de2
    mov      r3, #0x400               @ 0203A0B8 013ba0e3
    bl       sub_020447D0             @ 0203A0BC c32900eb
    cmp      r0, #0                   @ 0203A0C0 000050e3
    bne      loc_0203A100             @ 0203A0C4 0d00001a
    mov      r5, #1                   @ 0203A0C8 0150a0e3
    ldr      r2, [pc, #0x400]         @ 0203A0CC 00249fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A0D0 0700a0e1
    mov      r1, r5                   @ 0203A0D4 0510a0e1
    bl       sub_02044AC8             @ 0203A0D8 7a2a00eb
    mov      r4, #3                   @ 0203A0DC 0340a0e3
    mov      r0, r7                   @ 0203A0E0 0700a0e1
    mov      r1, r4                   @ 0203A0E4 0410a0e1
    mov      r2, r5                   @ 0203A0E8 0520a0e1
    bl       sub_0203B9A8             @ 0203A0EC 2d0600eb
    add      sp, sp, #0x14            @ 0203A0F0 14d08de2
    add      sp, sp, #0x400           @ 0203A0F4 01db8de2
    mov      r0, r4                   @ 0203A0F8 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A0FC f08fbde8
loc_0203A100:
    add      r0, sp, #0x14            @ 0203A100 14008de2
    bl       sub_020201C0             @ 0203A104 2d98ffeb
    strh     r0, [r5, #0x2c]          @ 0203A108 bc02c5e1
    ldr      r1, [pc, #0x3e4]         @ 0203A10C e4139fe5 | string "\hport\"
    mov      r0, r6                   @ 0203A110 0600a0e1
    add      r2, sp, #0x14            @ 0203A114 14208de2
    mov      r3, #0x400               @ 0203A118 013ba0e3
    bl       sub_020447D0             @ 0203A11C ab2900eb
    cmp      r0, #0                   @ 0203A120 000050e3
    bne      loc_0203A160             @ 0203A124 0d00001a
    mov      r5, #1                   @ 0203A128 0150a0e3
    ldr      r2, [pc, #0x3a0]         @ 0203A12C a0239fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A130 0700a0e1
    mov      r1, r5                   @ 0203A134 0510a0e1
    bl       sub_02044AC8             @ 0203A138 622a00eb
    mov      r4, #3                   @ 0203A13C 0340a0e3
    mov      r0, r7                   @ 0203A140 0700a0e1
    mov      r1, r4                   @ 0203A144 0410a0e1
    mov      r2, r5                   @ 0203A148 0520a0e1
    bl       sub_0203B9A8             @ 0203A14C 150600eb
    add      sp, sp, #0x14            @ 0203A150 14d08de2
    add      sp, sp, #0x400           @ 0203A154 01db8de2
    mov      r0, r4                   @ 0203A158 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A15C f08fbde8
loc_0203A160:
    add      r0, sp, #0x14            @ 0203A160 14008de2
    bl       sub_020201C0             @ 0203A164 1598ffeb
    strh     r0, [r5, #0x2e]          @ 0203A168 be02c5e1
    ldr      r1, [pc, #0x388]         @ 0203A16C 88139fe5 | string "\sessflags\"
    mov      r0, r6                   @ 0203A170 0600a0e1
    add      r2, sp, #0x14            @ 0203A174 14208de2
    mov      r3, #0x400               @ 0203A178 013ba0e3
    bl       sub_020447D0             @ 0203A17C 932900eb
    cmp      r0, #0                   @ 0203A180 000050e3
    bne      loc_0203A1C0             @ 0203A184 0d00001a
    mov      r5, #1                   @ 0203A188 0150a0e3
    ldr      r2, [pc, #0x340]         @ 0203A18C 40239fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A190 0700a0e1
    mov      r1, r5                   @ 0203A194 0510a0e1
    bl       sub_02044AC8             @ 0203A198 4a2a00eb
    mov      r4, #3                   @ 0203A19C 0340a0e3
    mov      r0, r7                   @ 0203A1A0 0700a0e1
    mov      r1, r4                   @ 0203A1A4 0410a0e1
    mov      r2, r5                   @ 0203A1A8 0520a0e1
    bl       sub_0203B9A8             @ 0203A1AC fd0500eb
    add      sp, sp, #0x14            @ 0203A1B0 14d08de2
    add      sp, sp, #0x400           @ 0203A1B4 01db8de2
    mov      r0, r4                   @ 0203A1B8 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A1BC f08fbde8
loc_0203A1C0:
    add      r0, sp, #0x14            @ 0203A1C0 14008de2
    bl       sub_020201C0             @ 0203A1C4 fd97ffeb
    str      r0, [r5, #0x18]          @ 0203A1C8 180085e5
    ldr      r0, [r5, #8]             @ 0203A1CC 080095e5
    bl       sub_02035FE4             @ 0203A1D0 83efffeb
    mov      r8, #0                   @ 0203A1D4 0080a0e3
    ldr      r1, [pc, #0x320]         @ 0203A1D8 20139fe5 | string "\rstatus\"
    mov      r0, r6                   @ 0203A1DC 0600a0e1
    add      r2, sp, #0x14            @ 0203A1E0 14208de2
    mov      r3, #0x400               @ 0203A1E4 013ba0e3
    str      r8, [r5, #8]             @ 0203A1E8 088085e5
    bl       sub_020447D0             @ 0203A1EC 772900eb
    cmp      r0, #0                   @ 0203A1F0 000050e3
    bne      loc_0203A230             @ 0203A1F4 0d00001a
    mov      r5, #1                   @ 0203A1F8 0150a0e3
    ldr      r2, [pc, #0x2d0]         @ 0203A1FC d0229fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A200 0700a0e1
    mov      r1, r5                   @ 0203A204 0510a0e1
    bl       sub_02044AC8             @ 0203A208 2e2a00eb
    mov      r4, #3                   @ 0203A20C 0340a0e3
    mov      r0, r7                   @ 0203A210 0700a0e1
    mov      r1, r4                   @ 0203A214 0410a0e1
    mov      r2, r5                   @ 0203A218 0520a0e1
    bl       sub_0203B9A8             @ 0203A21C e10500eb
    add      sp, sp, #0x14            @ 0203A220 14d08de2
    add      sp, sp, #0x400           @ 0203A224 01db8de2
    mov      r0, r4                   @ 0203A228 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A22C f08fbde8
loc_0203A230:
    add      r0, sp, #0x14            @ 0203A230 14008de2
    bl       sub_02035838             @ 0203A234 7fedffeb
    str      r0, [r5, #8]             @ 0203A238 080085e5
    ldr      r0, [r5, #0xc]           @ 0203A23C 0c0095e5
    bl       sub_02035FE4             @ 0203A240 67efffeb
    ldr      r1, [pc, #0x2b8]         @ 0203A244 b8129fe5 | string "\gameType\"
    mov      r0, r6                   @ 0203A248 0600a0e1
    add      r2, sp, #0x14            @ 0203A24C 14208de2
    mov      r3, #0x400               @ 0203A250 013ba0e3
    str      r8, [r5, #0xc]           @ 0203A254 0c8085e5
    bl       sub_020447D0             @ 0203A258 5c2900eb
    cmp      r0, #0                   @ 0203A25C 000050e3
    bne      loc_0203A29C             @ 0203A260 0d00001a
    mov      r5, #1                   @ 0203A264 0150a0e3
    ldr      r2, [pc, #0x264]         @ 0203A268 64229fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A26C 0700a0e1
    mov      r1, r5                   @ 0203A270 0510a0e1
    bl       sub_02044AC8             @ 0203A274 132a00eb
    mov      r4, #3                   @ 0203A278 0340a0e3
    mov      r0, r7                   @ 0203A27C 0700a0e1
    mov      r1, r4                   @ 0203A280 0410a0e1
    mov      r2, r5                   @ 0203A284 0520a0e1
    bl       sub_0203B9A8             @ 0203A288 c60500eb
    add      sp, sp, #0x14            @ 0203A28C 14d08de2
    add      sp, sp, #0x400           @ 0203A290 01db8de2
    mov      r0, r4                   @ 0203A294 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A298 f08fbde8
loc_0203A29C:
    add      r0, sp, #0x14            @ 0203A29C 14008de2
    bl       sub_02035838             @ 0203A2A0 64edffeb
    str      r0, [r5, #0xc]           @ 0203A2A4 0c0085e5
    ldr      r0, [r5, #0x10]          @ 0203A2A8 100095e5
    bl       sub_02035FE4             @ 0203A2AC 4cefffeb
    ldr      r1, [pc, #0x250]         @ 0203A2B0 50129fe5 | string "\gameVnt\"
    mov      r0, r6                   @ 0203A2B4 0600a0e1
    add      r2, sp, #0x14            @ 0203A2B8 14208de2
    mov      r3, #0x400               @ 0203A2BC 013ba0e3
    str      r8, [r5, #0x10]          @ 0203A2C0 108085e5
    bl       sub_020447D0             @ 0203A2C4 412900eb
    cmp      r0, #0                   @ 0203A2C8 000050e3
    bne      loc_0203A308             @ 0203A2CC 0d00001a
    mov      r5, #1                   @ 0203A2D0 0150a0e3
    ldr      r2, [pc, #0x1f8]         @ 0203A2D4 f8219fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A2D8 0700a0e1
    mov      r1, r5                   @ 0203A2DC 0510a0e1
    bl       sub_02044AC8             @ 0203A2E0 f82900eb
    mov      r4, #3                   @ 0203A2E4 0340a0e3
    mov      r0, r7                   @ 0203A2E8 0700a0e1
    mov      r1, r4                   @ 0203A2EC 0410a0e1
    mov      r2, r5                   @ 0203A2F0 0520a0e1
    bl       sub_0203B9A8             @ 0203A2F4 ab0500eb
    add      sp, sp, #0x14            @ 0203A2F8 14d08de2
    add      sp, sp, #0x400           @ 0203A2FC 01db8de2
    mov      r0, r4                   @ 0203A300 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A304 f08fbde8
loc_0203A308:
    add      r0, sp, #0x14            @ 0203A308 14008de2
    bl       sub_02035838             @ 0203A30C 49edffeb
    str      r0, [r5, #0x10]          @ 0203A310 100085e5
    ldr      r0, [r5, #0x14]          @ 0203A314 140095e5
    bl       sub_02035FE4             @ 0203A318 31efffeb
    ldr      r1, [pc, #0x1e8]         @ 0203A31C e8119fe5 | string "\gameMn\"
    mov      r0, r6                   @ 0203A320 0600a0e1
    add      r2, sp, #0x14            @ 0203A324 14208de2
    mov      r3, #0x400               @ 0203A328 013ba0e3
    str      r8, [r5, #0x14]          @ 0203A32C 148085e5
    bl       sub_020447D0             @ 0203A330 262900eb
    cmp      r0, #0                   @ 0203A334 000050e3
    bne      loc_0203A374             @ 0203A338 0d00001a
    mov      r5, #1                   @ 0203A33C 0150a0e3
    ldr      r2, [pc, #0x18c]         @ 0203A340 8c219fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A344 0700a0e1
    mov      r1, r5                   @ 0203A348 0510a0e1
    bl       sub_02044AC8             @ 0203A34C dd2900eb
    mov      r4, #3                   @ 0203A350 0340a0e3
    mov      r0, r7                   @ 0203A354 0700a0e1
    mov      r1, r4                   @ 0203A358 0410a0e1
    mov      r2, r5                   @ 0203A35C 0520a0e1
    bl       sub_0203B9A8             @ 0203A360 900500eb
    add      sp, sp, #0x14            @ 0203A364 14d08de2
    add      sp, sp, #0x400           @ 0203A368 01db8de2
    mov      r0, r4                   @ 0203A36C 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A370 f08fbde8
loc_0203A374:
    add      r0, sp, #0x14            @ 0203A374 14008de2
    bl       sub_02035838             @ 0203A378 2eedffeb
    str      r0, [r5, #0x14]          @ 0203A37C 140085e5
    ldr      r1, [pc, #0x188]         @ 0203A380 88119fe5 | string "\product\"
    mov      r0, r6                   @ 0203A384 0600a0e1
    add      r2, sp, #0x14            @ 0203A388 14208de2
    mov      r3, #0x400               @ 0203A38C 013ba0e3
    bl       sub_020447D0             @ 0203A390 0e2900eb
    cmp      r0, #0                   @ 0203A394 000050e3
    bne      loc_0203A3D4             @ 0203A398 0d00001a
    mov      r5, #1                   @ 0203A39C 0150a0e3
    ldr      r2, [pc, #0x12c]         @ 0203A3A0 2c219fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A3A4 0700a0e1
    mov      r1, r5                   @ 0203A3A8 0510a0e1
    bl       sub_02044AC8             @ 0203A3AC c52900eb
    mov      r4, #3                   @ 0203A3B0 0340a0e3
    mov      r0, r7                   @ 0203A3B4 0700a0e1
    mov      r1, r4                   @ 0203A3B8 0410a0e1
    mov      r2, r5                   @ 0203A3BC 0520a0e1
    bl       sub_0203B9A8             @ 0203A3C0 780500eb
    add      sp, sp, #0x14            @ 0203A3C4 14d08de2
    add      sp, sp, #0x400           @ 0203A3C8 01db8de2
    mov      r0, r4                   @ 0203A3CC 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A3D0 f08fbde8
loc_0203A3D4:
    add      r0, sp, #0x14            @ 0203A3D4 14008de2
    bl       sub_020201C0             @ 0203A3D8 7897ffeb
    str      r0, [r5, #0x34]          @ 0203A3DC 340085e5
    ldr      r1, [pc, #0x12c]         @ 0203A3E0 2c119fe5 | string "\qmodeflags\"
    mov      r0, r6                   @ 0203A3E4 0600a0e1
    mov      r3, #0x400               @ 0203A3E8 013ba0e3
    add      r2, sp, #0x14            @ 0203A3EC 14208de2
    bl       sub_020447D0             @ 0203A3F0 f62800eb
    cmp      r0, #0                   @ 0203A3F4 000050e3
    bne      loc_0203A434             @ 0203A3F8 0d00001a
    mov      r5, #1                   @ 0203A3FC 0150a0e3
    ldr      r2, [pc, #0xcc]          @ 0203A400 cc209fe5 | string "Unexpected data was received from the server."
    mov      r0, r7                   @ 0203A404 0700a0e1
    mov      r1, r5                   @ 0203A408 0510a0e1
    bl       sub_02044AC8             @ 0203A40C ad2900eb
    mov      r4, #3                   @ 0203A410 0340a0e3
    mov      r0, r7                   @ 0203A414 0700a0e1
    mov      r1, r4                   @ 0203A418 0410a0e1
    mov      r2, r5                   @ 0203A41C 0520a0e1
    bl       sub_0203B9A8             @ 0203A420 600500eb
    add      sp, sp, #0x14            @ 0203A424 14d08de2
    add      sp, sp, #0x400           @ 0203A428 01db8de2
    mov      r0, r4                   @ 0203A42C 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A430 f08fbde8
loc_0203A434:
    add      r0, sp, #0x14            @ 0203A434 14008de2
    bl       sub_020201C0             @ 0203A438 6097ffeb
    str      r0, [r5, #0x30]          @ 0203A43C 300085e5
    ldr      r1, [r4, #0x1b8]         @ 0203A440 b81194e5
    ldr      r0, [r4, #0x1bc]         @ 0203A444 bc0194e5
    str      r1, [sp, #0xc]           @ 0203A448 0c108de5
    str      r0, [sp, #0x10]          @ 0203A44C 10008de5
    cmp      r1, #0                   @ 0203A450 000051e3
    add      r4, sp, #0xc             @ 0203A454 0c408de2
    beq      loc_0203A4C0             @ 0203A458 1800000a
    mov      r0, #0xc                 @ 0203A45C 0c00a0e3
    bl       sub_02035FB4             @ 0203A460 d3eeffeb
    movs     r3, r0                   @ 0203A464 0030b0e1
    bne      loc_0203A488             @ 0203A468 0600001a
    ldr      r1, [pc, #0x64]          @ 0203A46C 64109fe5 | string "Out of memory."
    mov      r0, r7                   @ 0203A470 0700a0e1
    bl       sub_02044AEC             @ 0203A474 9c2900eb
    add      sp, sp, #0x14            @ 0203A478 14d08de2
    add      sp, sp, #0x400           @ 0203A47C 01db8de2
    mov      r0, #1                   @ 0203A480 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A484 f08fbde8
loc_0203A488:
    str      fp, [r3, #4]             @ 0203A488 04b083e5
    ldr      r1, [r5]                 @ 0203A48C 001095e5
    mov      r0, r7                   @ 0203A490 0700a0e1
    str      r1, [r3, #8]             @ 0203A494 081083e5
    ldr      r1, [sp, #8]             @ 0203A498 08109de5
    str      r1, [r3]                 @ 0203A49C 001083e5
    str      r8, [sp]                 @ 0203A4A0 00808de5
    str      r8, [sp, #4]             @ 0203A4A4 04808de5
    ldm      r4, {r1, r2}             @ 0203A4A8 060094e8
    bl       sub_0203BA2C             @ 0203A4AC 5e0500eb
    cmp      r0, #0                   @ 0203A4B0 000050e3
    addne    sp, sp, #0x14            @ 0203A4B4 14d08d12
    addne    sp, sp, #0x400           @ 0203A4B8 01db8d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A4BC f08fbd18
loc_0203A4C0:
    mov      r0, #0                   @ 0203A4C0 0000a0e3
    add      sp, sp, #0x14            @ 0203A4C4 14d08de2
    add      sp, sp, #0x400           @ 0203A4C8 01db8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A4CC f08fbde8
    .word    0x0214CD00          @ 0203A4D0 | ptr to string "\profile\"
    .word    0x0214CC70          @ 0203A4D4 | ptr to string "Unexpected data was received from the server."
    .word    0x0214CCAC          @ 0203A4D8 | ptr to string "Out of memory."
    .word    0x0203F300          @ 0203A4DC | func pointer -> sub_0203F300
    .word    0x0214CD0C          @ 0203A4E0 | ptr to string "\state\"
    .word    0x0214CD14          @ 0203A4E4 | ptr to string "\bip\"
    .word    0x0214CD1C          @ 0203A4E8 | ptr to string "\bport\"
    .word    0x0214CD24          @ 0203A4EC | ptr to string "\hostip\"
    .word    0x0214CD30          @ 0203A4F0 | ptr to string "\hprivip\"
    .word    0x0214CD3C          @ 0203A4F4 | ptr to string "\qport\"
    .word    0x0214CD44          @ 0203A4F8 | ptr to string "\hport\"
    .word    0x0214CD4C          @ 0203A4FC | ptr to string "\sessflags\"
    .word    0x0214CD58          @ 0203A500 | ptr to string "\rstatus\"
    .word    0x0214CD64          @ 0203A504 | ptr to string "\gameType\"
    .word    0x0214CD70          @ 0203A508 | ptr to string "\gameVnt\"
    .word    0x0214CD7C          @ 0203A50C | ptr to string "\gameMn\"
    .word    0x0214CD88          @ 0203A510 | ptr to string "\product\"
    .word    0x0214CD94          @ 0203A514 | ptr to string "\qmodeflags\"

@ ======================================================================
@ sub_0203A518  [arm]  addr=0x0203A518 size=0xE0  category=unknown
@   - References strings: "\bm\" | "\sesskey\" | "\msg\"
@   - Calls: sub_020446D4, sub_0203B09C, sub_0203B0CC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203A518:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0203A518 f0412de9
    sub      sp, sp, #0xdb0           @ 0203A51C dbde4de2
    mov      r8, r0                   @ 0203A520 0080a0e1
    add      r4, sp, #0               @ 0203A524 00408de2
    mov      r6, r2                   @ 0203A528 0260a0e1
    mov      r7, r1                   @ 0203A52C 0170a0e1
    ldr      r2, [pc, #0xa8]          @ 0203A530 a8209fe5
    mov      r0, r4                   @ 0203A534 0400a0e1
    mov      r1, r3                   @ 0203A538 0310a0e1
    ldr      r5, [r8]                 @ 0203A53C 005098e5
    bl       sub_020446D4             @ 0203A540 632800eb
    ldr      r2, [pc, #0x98]          @ 0203A544 98209fe5 | string "\bm\"
    mov      r0, r8                   @ 0203A548 0800a0e1
    add      r1, r5, #0x210           @ 0203A54C 211e85e2
    bl       sub_0203B09C             @ 0203A550 d10200eb
    mov      r2, r6                   @ 0203A554 0620a0e1
    mov      r0, r8                   @ 0203A558 0800a0e1
    add      r1, r5, #0x210           @ 0203A55C 211e85e2
    bl       sub_0203B0CC             @ 0203A560 d90200eb
    ldr      r2, [pc, #0x7c]          @ 0203A564 7c209fe5 | string "\sesskey\"
    mov      r0, r8                   @ 0203A568 0800a0e1
    add      r1, r5, #0x210           @ 0203A56C 211e85e2
    bl       sub_0203B09C             @ 0203A570 c90200eb
    ldr      r2, [r5, #0x198]         @ 0203A574 982195e5
    mov      r0, r8                   @ 0203A578 0800a0e1
    add      r1, r5, #0x210           @ 0203A57C 211e85e2
    bl       sub_0203B0CC             @ 0203A580 d10200eb
    ldr      r2, [pc, #0x60]          @ 0203A584 60209fe5 | ptr 0x0214CDA4
    mov      r0, r8                   @ 0203A588 0800a0e1
    add      r1, r5, #0x210           @ 0203A58C 211e85e2
    bl       sub_0203B09C             @ 0203A590 c10200eb
    mov      r2, r7                   @ 0203A594 0720a0e1
    mov      r0, r8                   @ 0203A598 0800a0e1
    add      r1, r5, #0x210           @ 0203A59C 211e85e2
    bl       sub_0203B0CC             @ 0203A5A0 c90200eb
    ldr      r2, [pc, #0x44]          @ 0203A5A4 44209fe5 | string "\msg\"
    mov      r0, r8                   @ 0203A5A8 0800a0e1
    add      r1, r5, #0x210           @ 0203A5AC 211e85e2
    bl       sub_0203B09C             @ 0203A5B0 b90200eb
    mov      r2, r4                   @ 0203A5B4 0420a0e1
    mov      r0, r8                   @ 0203A5B8 0800a0e1
    add      r1, r5, #0x210           @ 0203A5BC 211e85e2
    bl       sub_0203B09C             @ 0203A5C0 b50200eb
    ldr      r2, [pc, #0x28]          @ 0203A5C4 28209fe5 | string "\final\"
    mov      r0, r8                   @ 0203A5C8 0800a0e1
    add      r1, r5, #0x210           @ 0203A5CC 211e85e2
    bl       sub_0203B09C             @ 0203A5D0 b10200eb
    mov      r0, #0                   @ 0203A5D4 0000a0e3
    add      sp, sp, #0xdb0           @ 0203A5D8 dbde8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0203A5DC f081bde8
    .word    0x00000DAD          @ 0203A5E0
    .word    0x0214CC68          @ 0203A5E4 | ptr to string "\bm\"
    .word    0x0214CC3C          @ 0203A5E8 | ptr to string "\sesskey\"
    .word    0x0214CDA4          @ 0203A5EC
    .word    0x0214CCBC          @ 0203A5F0 | ptr to string "\msg\"
    .word    0x0214CC60          @ 0203A5F4 | ptr to string "\final\"

@ ======================================================================
@ sub_0203A5F8  [arm]  addr=0x0203A5F8 size=0x16C  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_02040BE4, sub_020418B8, sub_0203A518, timer_02040C7C, sub_02040D0C, sub_02040D74, sub_020413B0, sub_02040E7C
@   - Called from 4 known site(s)
@ ======================================================================
sub_0203A5F8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0203A5F8 f8432de9
    mov      r8, r0                   @ 0203A5FC 0080a0e1
    mov      r7, r1                   @ 0203A600 0170a0e1
    mov      r6, r2                   @ 0203A604 0260a0e1
    mov      r5, r3                   @ 0203A608 0350a0e1
    bl       strlen_02040BE4          @ 0203A60C 741900eb
    movs     r4, r0                   @ 0203A610 0040b0e1
    bne      loc_0203A6C8             @ 0203A614 2b00001a
    add      r2, sp, #0               @ 0203A618 00208de2
    mov      r0, r8                   @ 0203A61C 0800a0e1
    mov      r1, r7                   @ 0203A620 0710a0e1
    bl       sub_020418B8             @ 0203A624 a31c00eb
    cmp      r0, #0                   @ 0203A628 000050e3
    ldrne    r0, [sp]                 @ 0203A62C 00009d15
    ldrne    r0, [r0, #0xc]           @ 0203A630 0c009015
    cmpne    r0, #0                   @ 0203A634 00005013
    beq      loc_0203A648             @ 0203A638 0200000a
    ldrh     r0, [r0, #0x20]          @ 0203A63C b002d0e1
    cmp      r0, #0                   @ 0203A640 000050e3
    bne      loc_0203A670             @ 0203A644 0900001a
loc_0203A648:
    ldr      r0, [sp, #0x20]          @ 0203A648 20009de5
    cmp      r0, #0xb00               @ 0203A64C 0b0c50e3
    moveq    r0, #3                   @ 0203A650 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A654 f883bd08
    mov      r0, r8                   @ 0203A658 0800a0e1
    mov      r1, r7                   @ 0203A65C 0710a0e1
    mov      r2, r6                   @ 0203A660 0620a0e1
    mov      r3, r5                   @ 0203A664 0530a0e1
    bl       sub_0203A518             @ 0203A668 aaffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A66C f883bde8
loc_0203A670:
    mov      sb, #1                   @ 0203A670 0190a0e3
    mov      r0, r8                   @ 0203A674 0800a0e1
    mov      r1, r7                   @ 0203A678 0710a0e1
    mov      r2, sb                   @ 0203A67C 0920a0e1
    bl       timer_02040C7C           @ 0203A680 7d1900eb
    movs     r4, r0                   @ 0203A684 0040b0e1
    moveq    r0, sb                   @ 0203A688 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A68C f883bd08
    ldr      r0, [sp]                 @ 0203A690 00009de5
    mov      r1, r4                   @ 0203A694 0410a0e1
    ldr      r0, [r0, #0x1c]          @ 0203A698 1c0090e5
    cmp      r0, #0                   @ 0203A69C 000050e3
    mov      r0, r8                   @ 0203A6A0 0800a0e1
    bne      loc_0203A6B8             @ 0203A6A4 0300001a
    bl       sub_02040D0C             @ 0203A6A8 971900eb
    cmp      r0, #0                   @ 0203A6AC 000050e3
    beq      loc_0203A730             @ 0203A6B0 1e00000a
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A6B4 f883bde8
loc_0203A6B8:
    bl       sub_02040D74             @ 0203A6B8 ad1900eb
    cmp      r0, #0                   @ 0203A6BC 000050e3
    beq      loc_0203A730             @ 0203A6C0 1a00000a
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A6C4 f883bde8
loc_0203A6C8:
    ldr      r0, [r4]                 @ 0203A6C8 000094e5
    cmp      r0, #0x6a                @ 0203A6CC 6a0050e3
    bne      loc_0203A730             @ 0203A6D0 1600001a
    add      r2, sp, #0               @ 0203A6D4 00208de2
    mov      r0, r8                   @ 0203A6D8 0800a0e1
    mov      r1, r7                   @ 0203A6DC 0710a0e1
    bl       sub_020418B8             @ 0203A6E0 741c00eb
    cmp      r0, #0                   @ 0203A6E4 000050e3
    beq      loc_0203A730             @ 0203A6E8 1000000a
    ldr      r0, [sp]                 @ 0203A6EC 00009de5
    ldr      r1, [r0, #0xc]           @ 0203A6F0 0c1090e5
    cmp      r1, #0                   @ 0203A6F4 000051e3
    movne    r0, #0                   @ 0203A6F8 0000a013
    strhne   r0, [r1, #0x20]          @ 0203A6FC b002c111
    ldr      r0, [sp, #0x20]          @ 0203A700 20009de5
    cmp      r0, #0xb00               @ 0203A704 0b0c50e3
    moveq    r0, #3                   @ 0203A708 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A70C f883bd08
    cmp      r6, #0x64                @ 0203A710 640056e3
    bge      loc_0203A730             @ 0203A714 050000aa
    mov      r0, r8                   @ 0203A718 0800a0e1
    mov      r1, r7                   @ 0203A71C 0710a0e1
    mov      r2, r6                   @ 0203A720 0620a0e1
    mov      r3, r5                   @ 0203A724 0530a0e1
    bl       sub_0203A518             @ 0203A728 7affffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A72C f883bde8
loc_0203A730:
    ldr      r1, [sp, #0x24]          @ 0203A730 24109de5
    cmp      r1, #0                   @ 0203A734 000051e3
    beq      loc_0203A744             @ 0203A738 0100000a
    mov      r0, r4                   @ 0203A73C 0400a0e1
    bl       sub_020413B0             @ 0203A740 1a1b00eb
loc_0203A744:
    mov      r0, r8                   @ 0203A744 0800a0e1
    mov      r1, r4                   @ 0203A748 0410a0e1
    mov      r2, r6                   @ 0203A74C 0620a0e1
    mov      r3, r5                   @ 0203A750 0530a0e1
    bl       sub_02040E7C             @ 0203A754 c81900eb
    cmp      r0, #0                   @ 0203A758 000050e3
    moveq    r0, #0                   @ 0203A75C 0000a003
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203A760 f883bde8

@ ======================================================================
@ format_0203A764  [arm]  addr=0x0203A764 size=0x94  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_0203F574, sub_0203A5F8, sub_0201EB5C, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
format_0203A764:
    .arm
    push     {r4, r5, lr}             @ 0203A764 30402de9
    sub      sp, sp, #0xc             @ 0203A768 0cd04de2
    mov      r4, r1                   @ 0203A76C 0140a0e1
    add      r1, sp, #8               @ 0203A770 08108de2
    mov      r5, r0                   @ 0203A774 0050a0e1
    bl       format_0203F574          @ 0203A778 7d1300eb
    cmp      r0, #0                   @ 0203A77C 000050e3
    addne    sp, sp, #0xc             @ 0203A780 0cd08d12
    popne    {r4, r5, pc}             @ 0203A784 3080bd18
    ldr      r0, [sp, #8]             @ 0203A788 08009de5
    mov      r2, #0x69                @ 0203A78C 6920a0e3
    cmp      r0, #0                   @ 0203A790 000050e3
    ldreq    r0, [pc, #0x58]          @ 0203A794 58009f05 | ptr 0x0214CDA8
    streq    r0, [sp, #8]             @ 0203A798 08008d05
    mov      r0, #0xb00               @ 0203A79C 0b0ca0e3
    str      r0, [sp]                 @ 0203A7A0 00008de5
    mov      r0, #0                   @ 0203A7A4 0000a0e3
    str      r0, [sp, #4]             @ 0203A7A8 04008de5
    ldr      r1, [r4, #0x10]          @ 0203A7AC 101094e5
    ldr      r3, [sp, #8]             @ 0203A7B0 08309de5
    mov      r0, r5                   @ 0203A7B4 0500a0e1
    bl       sub_0203A5F8             @ 0203A7B8 8effffeb
    cmp      r0, #0                   @ 0203A7BC 000050e3
    addne    sp, sp, #0xc             @ 0203A7C0 0cd08d12
    popne    {r4, r5, pc}             @ 0203A7C4 3080bd18
    ldr      r4, [sp, #8]             @ 0203A7C8 08409de5
    ldr      r1, [pc, #0x20]          @ 0203A7CC 20109fe5 | ptr 0x0214CDA8
    mov      r0, r4                   @ 0203A7D0 0400a0e1
    bl       sub_0201EB5C             @ 0203A7D4 e090ffeb
    cmp      r0, #0                   @ 0203A7D8 000050e3
    beq      loc_0203A7E8             @ 0203A7DC 0100000a
    mov      r0, r4                   @ 0203A7E0 0400a0e1
    bl       sub_02035FE4             @ 0203A7E4 feedffeb
loc_0203A7E8:
    mov      r0, #0                   @ 0203A7E8 0000a0e3
    add      sp, sp, #0xc             @ 0203A7EC 0cd08de2
    pop      {r4, r5, pc}             @ 0203A7F0 3080bde8
    .word    0x0214CDA8          @ 0203A7F4

@ ======================================================================
@ sub_0203A7F8  [arm]  addr=0x0203A7F8 size=0x260  category=unknown
@   - References strings: "Invalid profile." | "keys" | "Error reading keys reply message"
@   - Contains a loop
@   - Calls: sub_020418B8, sub_02044AEC, sub_0201EB5C, sub_02035FB4, sub_0203BA2C, sub_02044954, sub_02044AC8, sub_0203B9A8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203A7F8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203A7F8 f04f2de9
    sub      sp, sp, #0x3c            @ 0203A7FC 3cd04de2
    sub      sp, sp, #0x800           @ 0203A800 02db4de2
    str      r1, [sp, #8]             @ 0203A804 08108de5
    str      r2, [sp, #0xc]           @ 0203A808 0c208de5
    ldr      r1, [r1, #0x10]          @ 0203A80C 101091e5
    add      r2, sp, #0x38            @ 0203A810 38208de2
    mov      sl, r0                   @ 0203A814 00a0a0e1
    mov      r5, #0                   @ 0203A818 0050a0e3
    bl       sub_020418B8             @ 0203A81C 251c00eb
    cmp      r0, #0                   @ 0203A820 000050e3
    bne      loc_0203A844             @ 0203A824 0600001a
    ldr      r1, [pc, #0x3f0]         @ 0203A828 f0139fe5 | string "Invalid profile."
    mov      r0, sl                   @ 0203A82C 0a00a0e1
    bl       sub_02044AEC             @ 0203A830 ad2800eb
    add      sp, sp, #0x3c            @ 0203A834 3cd08de2
    add      sp, sp, #0x800           @ 0203A838 02db8de2
    mov      r0, #2                   @ 0203A83C 0200a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A840 f08fbde8
loc_0203A844:
    ldr      r1, [pc, #0x3d8]         @ 0203A844 d8139fe5 | ptr 0x0214CDA8
    ldr      r0, [sp, #0xc]           @ 0203A848 0c009de5
    bl       sub_0201EB5C             @ 0203A84C c290ffeb
    cmp      r0, #0                   @ 0203A850 000050e3
    bne      loc_0203A900             @ 0203A854 2900001a
    ldr      r0, [sp, #8]             @ 0203A858 08009de5
    ldr      r4, [r0, #0x44]          @ 0203A85C 444090e5
    cmp      r4, #0                   @ 0203A860 000054e3
    beq      loc_0203A880             @ 0203A864 0500000a
loc_0203A868:
    ldr      r0, [r4, #0x10]          @ 0203A868 100094e5
    cmp      r0, #0x68                @ 0203A86C 680050e3
    beq      loc_0203A880             @ 0203A870 0200000a
    ldr      r4, [r4, #0xc]           @ 0203A874 0c4094e5
    cmp      r4, #0                   @ 0203A878 000054e3
    bne      loc_0203A868             @ 0203A87C f9ffff1a
loc_0203A880:
    cmp      r4, #0                   @ 0203A880 000054e3
    addeq    sp, sp, #0x3c            @ 0203A884 3cd08d02
    addeq    sp, sp, #0x800           @ 0203A888 02db8d02
    moveq    r0, #0                   @ 0203A88C 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A890 f08fbd08
    ldr      r0, [r4, #0x10]          @ 0203A894 100094e5
    cmp      r0, #0x68                @ 0203A898 680050e3
    bne      loc_0203AC10             @ 0203A89C db00001a
    ldr      r0, [r4, #8]             @ 0203A8A0 080094e5
    cmp      r0, #0                   @ 0203A8A4 000050e3
    beq      loc_0203AC10             @ 0203A8A8 d800000a
    mov      r0, #0x10                @ 0203A8AC 1000a0e3
    bl       sub_02035FB4             @ 0203A8B0 bfedffeb
    ldmib    r4, {r2, r6}             @ 0203A8B4 440094e9
    mov      r3, r0                   @ 0203A8B8 0030a0e1
    str      r5, [r3, #4]             @ 0203A8BC 045083e5
    str      r5, [r3, #0xc]           @ 0203A8C0 0c5083e5
    ldr      r0, [sp, #8]             @ 0203A8C4 08009de5
    str      r5, [r3, #8]             @ 0203A8C8 085083e5
    ldr      r0, [r0, #0x10]          @ 0203A8CC 100090e5
    add      r1, sp, #0x30            @ 0203A8D0 30108de2
    str      r0, [r3]                 @ 0203A8D4 000083e5
    str      r5, [sp]                 @ 0203A8D8 00508de5
    mov      r0, sl                   @ 0203A8DC 0a00a0e1
    str      r6, [sp, #0x30]          @ 0203A8E0 30608de5
    str      r2, [sp, #0x34]          @ 0203A8E4 34208de5
    str      r5, [sp, #4]             @ 0203A8E8 04508de5
    ldm      r1, {r1, r2}             @ 0203A8EC 060091e8
    bl       sub_0203BA2C             @ 0203A8F0 4d0400eb
    ldr      r0, [sp, #8]             @ 0203A8F4 08009de5
    mov      r1, r4                   @ 0203A8F8 0410a0e1
    b        loc_0203AC0C             @ 0203A8FC c20000ea
loc_0203A900:
    add      r6, sp, #0x600           @ 0203A900 066c8de2
    mov      sb, r5                   @ 0203A904 0590a0e1
    add      r6, r6, #0x3c            @ 0203A908 3c6086e2
    add      r7, sp, #0x400           @ 0203A90C 017b8de2
    ldr      r1, [sp, #0xc]           @ 0203A910 0c109de5
    add      r7, r7, #0x3c            @ 0203A914 3c7087e2
    mov      r0, sl                   @ 0203A918 0a00a0e1
    add      r2, sp, #0x28            @ 0203A91C 28208de2
    mov      r3, r6                   @ 0203A920 0630a0e1
    str      sb, [sp, #0x2c]          @ 0203A924 2c908de5
    str      sb, [sp, #0x28]          @ 0203A928 28908de5
    str      sb, [sp, #0x24]          @ 0203A92C 24908de5
    str      r7, [sp]                 @ 0203A930 00708de5
    bl       sub_02044954             @ 0203A934 062800eb
    ldr      r1, [pc, #0x2e8]         @ 0203A938 e8129fe5 | string "keys"
    mov      r0, r6                   @ 0203A93C 0600a0e1
    bl       sub_0201EB5C             @ 0203A940 8590ffeb
    cmp      r0, #0                   @ 0203A944 000050e3
    beq      loc_0203A980             @ 0203A948 0c00000a
    ldr      r2, [pc, #0x2d8]         @ 0203A94C d8229fe5 | string "Error reading keys reply message"
    mov      r0, sl                   @ 0203A950 0a00a0e1
    mov      r1, #1                   @ 0203A954 0110a0e3
    bl       sub_02044AC8             @ 0203A958 5a2800eb
    mov      r4, #3                   @ 0203A95C 0340a0e3
    mov      r0, sl                   @ 0203A960 0a00a0e1
    mov      r1, r4                   @ 0203A964 0410a0e1
    mov      r2, sb                   @ 0203A968 0920a0e1
    bl       sub_0203B9A8             @ 0203A96C 0d0400eb
    add      sp, sp, #0x3c            @ 0203A970 3cd08de2
    add      sp, sp, #0x800           @ 0203A974 02db8de2
    mov      r0, r4                   @ 0203A978 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A97C f08fbde8
loc_0203A980:
    mov      r0, r7                   @ 0203A980 0700a0e1
    mov      r4, r5                   @ 0203A984 0540a0e1
    bl       sub_020201C0             @ 0203A988 0c96ffeb
    movs     r8, r0                   @ 0203A98C 0080b0e1
    bne      loc_0203AA2C             @ 0203A990 2500001a
    ldr      r0, [sp, #8]             @ 0203A994 08009de5
    ldr      r5, [r0, #0x44]          @ 0203A998 445090e5
    cmp      r5, #0                   @ 0203A99C 000055e3
    beq      loc_0203A9BC             @ 0203A9A0 0500000a
loc_0203A9A4:
    ldr      r0, [r5, #0x10]          @ 0203A9A4 100095e5
    cmp      r0, #0x68                @ 0203A9A8 680050e3
    beq      loc_0203A9BC             @ 0203A9AC 0200000a
    ldr      r5, [r5, #0xc]           @ 0203A9B0 0c5095e5
    cmp      r5, #0                   @ 0203A9B4 000055e3
    bne      loc_0203A9A4             @ 0203A9B8 f9ffff1a
loc_0203A9BC:
    cmp      r5, #0                   @ 0203A9BC 000055e3
    addeq    sp, sp, #0x3c            @ 0203A9C0 3cd08d02
    addeq    sp, sp, #0x800           @ 0203A9C4 02db8d02
    moveq    r0, #0                   @ 0203A9C8 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203A9CC f08fbd08
    ldr      r0, [r5, #0x10]          @ 0203A9D0 100095e5
    cmp      r0, #0x68                @ 0203A9D4 680050e3
    bne      loc_0203AC10             @ 0203A9D8 8c00001a
    ldr      r0, [r5, #8]             @ 0203A9DC 080095e5
    cmp      r0, #0                   @ 0203A9E0 000050e3
    beq      loc_0203AC10             @ 0203A9E4 8900000a
    mov      r0, #0x10                @ 0203A9E8 1000a0e3
    bl       sub_02035FB4             @ 0203A9EC 70edffeb
    ldmib    r5, {r2, r6}             @ 0203A9F0 440095e9
    mov      r3, r0                   @ 0203A9F4 0030a0e1
    str      r4, [r3, #4]             @ 0203A9F8 044083e5
    str      r4, [r3, #0xc]           @ 0203A9FC 0c4083e5
    ldr      r0, [sp, #8]             @ 0203AA00 08009de5
    str      r4, [r3, #8]             @ 0203AA04 084083e5
    ldr      r0, [r0, #0x10]          @ 0203AA08 100090e5
    add      r1, sp, #0x1c            @ 0203AA0C 1c108de2
    str      r0, [r3]                 @ 0203AA10 000083e5
    str      r4, [sp]                 @ 0203AA14 00408de5
    mov      r0, sl                   @ 0203AA18 0a00a0e1
    str      r6, [sp, #0x1c]          @ 0203AA1C 1c608de5
    str      r2, [sp, #0x20]          @ 0203AA20 20208de5
    str      r4, [sp, #4]             @ 0203AA24 04408de5
    b        loc_0203ABFC             @ 0203AA28 730000ea
loc_0203AA2C:
    lsl      r4, r8, #2               @ 0203AA2C 0841a0e1
    mov      r0, r4                   @ 0203AA30 0400a0e1
    bl       sub_02035FB4             @ 0203AA34 5eedffeb
    str      r0, [sp, #0x10]          @ 0203AA38 10008de5
    mov      r0, r4                   @ 0203AA3C 0400a0e1
    bl       sub_02035FB4             @ 0203AA40 5bedffeb
    mov      fp, r0                   @ 0203AA44 00b0a0e1
    cmp      r8, #0                   @ 0203AA48 000058e3
    ble      sub_0203AB5C             @ 0203AA4C 420000da
    add      r5, sp, #0x23c           @ 0203AA50 8f5f8de2
    add      r4, sp, #0x3c            @ 0203AA54 3c408de2

@ ======================================================================
@ sub_0203AA58  [arm]  addr=0x0203AA58 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02044954, strlen_0201E9F8, sub_02035A6C, sub_02035838, sub_0203F4DC, sub_0203F3AC, sub_0203F434, sub_0203AA58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203AA58:
    .arm
    ldr      r1, [sp, #0xc]           @ 0203AA58 0c109de5
    mov      r0, sl                   @ 0203AA5C 0a00a0e1
    add      r2, sp, #0x28            @ 0203AA60 28208de2
    mov      r3, r6                   @ 0203AA64 0630a0e1
    str      r7, [sp]                 @ 0203AA68 00708de5
    bl       sub_02044954             @ 0203AA6C b82700eb
    mov      r0, r6                   @ 0203AA70 0600a0e1
    bl       strlen_0201E9F8          @ 0203AA74 df8fffeb
    mov      r1, #2                   @ 0203AA78 0210a0e3
    str      r1, [sp]                 @ 0203AA7C 00108de5
    mov      r2, r0                   @ 0203AA80 0020a0e1
    mov      r0, r6                   @ 0203AA84 0600a0e1
    mov      r1, r5                   @ 0203AA88 0510a0e1
    add      r3, sp, #0x2c            @ 0203AA8C 2c308de2
    bl       sub_02035A6C             @ 0203AA90 f5ebffeb
    ldr      r2, [sp, #0x2c]          @ 0203AA94 2c209de5
    mov      r1, #0                   @ 0203AA98 0010a0e3
    mov      r0, r7                   @ 0203AA9C 0700a0e1
    strb     r1, [r5, r2]             @ 0203AAA0 0210c5e7
    bl       strlen_0201E9F8          @ 0203AAA4 d38fffeb
    mov      r1, #2                   @ 0203AAA8 0210a0e3
    str      r1, [sp]                 @ 0203AAAC 00108de5
    mov      r2, r0                   @ 0203AAB0 0020a0e1
    mov      r0, r7                   @ 0203AAB4 0700a0e1
    mov      r1, r4                   @ 0203AAB8 0410a0e1
    add      r3, sp, #0x2c            @ 0203AABC 2c308de2
    bl       sub_02035A6C             @ 0203AAC0 e9ebffeb
    ldr      r2, [sp, #0x2c]          @ 0203AAC4 2c209de5
    mov      r1, #0                   @ 0203AAC8 0010a0e3
    mov      r0, r5                   @ 0203AACC 0500a0e1
    strb     r1, [r4, r2]             @ 0203AAD0 0210c4e7
    bl       sub_02035838             @ 0203AAD4 57ebffeb
    ldr      r1, [sp, #0x10]          @ 0203AAD8 10109de5
    str      r0, [r1, sb, lsl #2]     @ 0203AADC 090181e7
    mov      r0, r4                   @ 0203AAE0 0400a0e1
    bl       sub_02035838             @ 0203AAE4 53ebffeb
    str      r0, [fp, sb, lsl #2]     @ 0203AAE8 09018be7
    ldr      r1, [sp, #0x38]          @ 0203AAEC 38109de5
    mov      r0, sl                   @ 0203AAF0 0a00a0e1
    ldr      r1, [r1, #0xc]           @ 0203AAF4 0c1091e5
    mov      r2, r5                   @ 0203AAF8 0520a0e1
    ldr      r1, [r1, #0x38]          @ 0203AAFC 381091e5
    add      r3, sp, #0x24            @ 0203AB00 24308de2
    bl       sub_0203F4DC             @ 0203AB04 741200eb
    cmp      r0, #0                   @ 0203AB08 000050e3
    ldreq    r0, [sp, #0x24]          @ 0203AB0C 24009d05
    cmpeq    r0, #0                   @ 0203AB10 00005003
    mov      r0, sl                   @ 0203AB14 0a00a0e1
    bne      loc_0203AB38             @ 0203AB18 0600001a
    ldr      r1, [sp, #0x38]          @ 0203AB1C 38109de5
    mov      r2, r5                   @ 0203AB20 0520a0e1
    ldr      r1, [r1, #0xc]           @ 0203AB24 0c1091e5
    mov      r3, r4                   @ 0203AB28 0430a0e1
    ldr      r1, [r1, #0x38]          @ 0203AB2C 381091e5
    bl       sub_0203F3AC             @ 0203AB30 1d1200eb
    b        loc_0203AB50             @ 0203AB34 050000ea
loc_0203AB38:
    ldr      r1, [sp, #0x38]          @ 0203AB38 38109de5
    mov      r2, r5                   @ 0203AB3C 0520a0e1
    ldr      r1, [r1, #0xc]           @ 0203AB40 0c1091e5
    mov      r3, r4                   @ 0203AB44 0430a0e1
    ldr      r1, [r1, #0x38]          @ 0203AB48 381091e5
    bl       sub_0203F434             @ 0203AB4C 381200eb
loc_0203AB50:
    add      sb, sb, #1               @ 0203AB50 019089e2
    cmp      sb, r8                   @ 0203AB54 080059e1
    blt      sub_0203AA58             @ 0203AB58 beffffba

@ ======================================================================
@ sub_0203AB5C  [arm]  addr=0x0203AB5C size=0xD4  category=unknown
@   - Contains a loop
@   - Calls: sub_02035FB4, sub_0203BA2C, sub_0204142C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203AB5C:
    .arm
    ldr      r0, [sp, #8]             @ 0203AB5C 08009de5
    mov      r4, #0                   @ 0203AB60 0040a0e3
    ldr      r5, [r0, #0x44]          @ 0203AB64 445090e5
    cmp      r5, #0                   @ 0203AB68 000055e3
    beq      loc_0203AB88             @ 0203AB6C 0500000a
loc_0203AB70:
    ldr      r0, [r5, #0x10]          @ 0203AB70 100095e5
    cmp      r0, #0x68                @ 0203AB74 680050e3
    beq      loc_0203AB88             @ 0203AB78 0200000a
    ldr      r5, [r5, #0xc]           @ 0203AB7C 0c5095e5
    cmp      r5, #0                   @ 0203AB80 000055e3
    bne      loc_0203AB70             @ 0203AB84 f9ffff1a
loc_0203AB88:
    cmp      r5, #0                   @ 0203AB88 000055e3
    addeq    sp, sp, #0x3c            @ 0203AB8C 3cd08d02
    addeq    sp, sp, #0x800           @ 0203AB90 02db8d02
    moveq    r0, #0                   @ 0203AB94 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203AB98 f08fbd08
    ldr      r0, [r5, #0x10]          @ 0203AB9C 100095e5
    cmp      r0, #0x68                @ 0203ABA0 680050e3
    bne      loc_0203AC10             @ 0203ABA4 1900001a
    ldr      r0, [r5, #8]             @ 0203ABA8 080095e5
    cmp      r0, #0                   @ 0203ABAC 000050e3
    beq      loc_0203AC10             @ 0203ABB0 1600000a
    mov      r0, #0x10                @ 0203ABB4 1000a0e3
    bl       sub_02035FB4             @ 0203ABB8 fdecffeb
    ldr      r1, [r5, #8]             @ 0203ABBC 081095e5
    ldr      r2, [r5, #4]             @ 0203ABC0 042095e5
    mov      r3, r0                   @ 0203ABC4 0030a0e1
    ldr      r0, [sp, #0x10]          @ 0203ABC8 10009de5
    str      r8, [r3, #0xc]           @ 0203ABCC 0c8083e5
    stmib    r3, {r0, fp}             @ 0203ABD0 010883e9
    ldr      r0, [sp, #8]             @ 0203ABD4 08009de5
    str      r2, [sp, #0x18]          @ 0203ABD8 18208de5
    ldr      r0, [r0, #0x10]          @ 0203ABDC 100090e5
    str      r1, [sp, #0x14]          @ 0203ABE0 14108de5
    str      r0, [r3]                 @ 0203ABE4 000083e5
    str      r4, [sp]                 @ 0203ABE8 00408de5
    mov      r2, #0xe                 @ 0203ABEC 0e20a0e3
    add      r1, sp, #0x14            @ 0203ABF0 14108de2
    mov      r0, sl                   @ 0203ABF4 0a00a0e1
    str      r2, [sp, #4]             @ 0203ABF8 04208de5
loc_0203ABFC:
    ldm      r1, {r1, r2}             @ 0203ABFC 060091e8
    bl       sub_0203BA2C             @ 0203AC00 890300eb
    ldr      r0, [sp, #8]             @ 0203AC04 08009de5
    mov      r1, r5                   @ 0203AC08 0510a0e1
loc_0203AC0C:
    bl       sub_0204142C             @ 0203AC0C 061a00eb
loc_0203AC10:
    mov      r0, #0                   @ 0203AC10 0000a0e3
    add      sp, sp, #0x3c            @ 0203AC14 3cd08de2
    add      sp, sp, #0x800           @ 0203AC18 02db8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203AC1C f08fbde8
    .word    0x0214CDAC          @ 0203AC20 | ptr to string "Invalid profile."
    .word    0x0214CDA8          @ 0203AC24
    .word    0x0214CDC0          @ 0203AC28 | ptr to string "keys"
    .word    0x0214CDC8          @ 0203AC2C | ptr to string "Error reading keys reply message"

@ ======================================================================
@ sub_0203AC30  [arm]  addr=0x0203AC30 size=0x108  category=unknown
@   - References strings: "Invalid profile."
@   - Calls: sub_020418B8, sub_02044AEC, filesys_02038F4C, sub_02035FE4, sub_02041C5C, sub_02041A40
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203AC30:
    .arm
    push     {r3, r4, r5, lr}         @ 0203AC30 38402de9
    mov      r4, r0                   @ 0203AC34 0040a0e1
    add      r2, sp, #0               @ 0203AC38 00208de2
    ldr      r5, [r4]                 @ 0203AC3C 005094e5
    bl       sub_020418B8             @ 0203AC40 1c1b00eb
    cmp      r0, #0                   @ 0203AC44 000050e3
    bne      loc_0203AC60             @ 0203AC48 0400001a
    ldr      r1, [pc, #0xa4]          @ 0203AC4C a4109fe5 | string "Invalid profile."
    mov      r0, r4                   @ 0203AC50 0400a0e1
    bl       sub_02044AEC             @ 0203AC54 a42700eb
    mov      r0, #2                   @ 0203AC58 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0203AC5C 3880bde8
loc_0203AC60:
    ldr      r1, [sp]                 @ 0203AC60 00109de5
    ldr      r0, [r1, #0x14]          @ 0203AC64 140091e5
    cmp      r0, #0                   @ 0203AC68 000050e3
    bne      loc_0203AC84             @ 0203AC6C 0400001a
    ldr      r1, [pc, #0x80]          @ 0203AC70 80109fe5 | string "Invalid profile."
    mov      r0, r4                   @ 0203AC74 0400a0e1
    bl       sub_02044AEC             @ 0203AC78 9b2700eb
    mov      r0, #2                   @ 0203AC7C 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0203AC80 3880bde8
loc_0203AC84:
    mov      r0, r4                   @ 0203AC84 0400a0e1
    bl       filesys_02038F4C         @ 0203AC88 aff8ffeb
    cmp      r0, #0                   @ 0203AC8C 000050e3
    popne    {r3, r4, r5, pc}         @ 0203AC90 3880bd18
    ldr      r1, [sp]                 @ 0203AC94 00109de5
    ldr      r0, [r1, #0x18]          @ 0203AC98 180091e5
    sub      r0, r0, #1               @ 0203AC9C 010040e2
    str      r0, [r1, #0x18]          @ 0203ACA0 180081e5
    ldr      r0, [r5, #0x100]         @ 0203ACA4 000195e5
    cmp      r0, #0                   @ 0203ACA8 000050e3
    bne      loc_0203ACF0             @ 0203ACAC 0f00001a
    ldr      r1, [sp]                 @ 0203ACB0 00109de5
    ldr      r0, [r1, #0x18]          @ 0203ACB4 180091e5
    cmp      r0, #0                   @ 0203ACB8 000050e3
    bgt      loc_0203ACF0             @ 0203ACBC 0b0000ca
    ldr      r0, [r1, #0x14]          @ 0203ACC0 140091e5
    bl       sub_02035FE4             @ 0203ACC4 c6ecffeb
    ldr      r0, [sp]                 @ 0203ACC8 00009de5
    mov      r1, #0                   @ 0203ACCC 0010a0e3
    str      r1, [r0, #0x14]          @ 0203ACD0 141080e5
    ldr      r0, [sp]                 @ 0203ACD4 00009de5
    bl       sub_02041C5C             @ 0203ACD8 df1b00eb
    cmp      r0, #0                   @ 0203ACDC 000050e3
    beq      loc_0203ACF0             @ 0203ACE0 0200000a
    ldr      r1, [sp]                 @ 0203ACE4 00109de5
    mov      r0, r4                   @ 0203ACE8 0400a0e1
    bl       sub_02041A40             @ 0203ACEC 531b00eb
loc_0203ACF0:
    mov      r0, #0                   @ 0203ACF0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0203ACF4 3880bde8
    .word    0x0214CDAC          @ 0203ACF8 | ptr to string "Invalid profile."
    .word    0xE5913008          @ 0203ACFC
    .word    0xE3530000          @ 0203AD00
    .word    0x15930000          @ 0203AD04
    .word    0x11500002          @ 0203AD08
    .word    0xC2400001          @ 0203AD0C
    .word    0xC5830000          @ 0203AD10
    .word    0xCA000005          @ 0203AD14
    .word    0xE591100C          @ 0203AD18
    .word    0xE3510000          @ 0203AD1C
    .word    0x15910000          @ 0203AD20
    .word    0x11500002          @ 0203AD24
    .word    0xC2400001          @ 0203AD28
    .word    0xC5810000          @ 0203AD2C
    .word    0xE3A00001          @ 0203AD30
    .word    0xE12FFF1E          @ 0203AD34

@ ======================================================================
@ sub_0203AD38  [arm]  addr=0x0203AD38 size=0x244  category=unknown
@   - References strings: "Invalid profile." | "\delbuddy\" | "\sesskey\"
@   - Calls: sub_020418B8, sub_02044AEC, sub_0203B09C, sub_0203B0CC, sub_02035FE4, sub_02041C5C, sub_02041A40, sub_02041B18 ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203AD38:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0203AD38 f8402de9
    mov      r4, r2                   @ 0203AD3C 0240a0e1
    mov      r7, r0                   @ 0203AD40 0070a0e1
    add      r2, sp, #0               @ 0203AD44 00208de2
    ldr      r5, [r7]                 @ 0203AD48 005097e5
    bl       sub_020418B8             @ 0203AD4C d91a00eb
    cmp      r0, #0                   @ 0203AD50 000050e3
    bne      loc_0203AD6C             @ 0203AD54 0400001a
    ldr      r1, [pc, #0x204]         @ 0203AD58 04129fe5 | string "Invalid profile."
    mov      r0, r7                   @ 0203AD5C 0700a0e1
    bl       sub_02044AEC             @ 0203AD60 612700eb
    mov      r0, #2                   @ 0203AD64 0200a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0203AD68 f880bde8
loc_0203AD6C:
    cmp      r4, #1                   @ 0203AD6C 010054e3
    bne      loc_0203ADD8             @ 0203AD70 1800001a
    ldr      r2, [pc, #0x1ec]         @ 0203AD74 ec219fe5 | string "\delbuddy\"
    mov      r0, r7                   @ 0203AD78 0700a0e1
    add      r1, r5, #0x210           @ 0203AD7C 211e85e2
    bl       sub_0203B09C             @ 0203AD80 c50000eb
    ldr      r2, [pc, #0x1e0]         @ 0203AD84 e0219fe5 | string "\sesskey\"
    mov      r0, r7                   @ 0203AD88 0700a0e1
    add      r1, r5, #0x210           @ 0203AD8C 211e85e2
    bl       sub_0203B09C             @ 0203AD90 c10000eb
    ldr      r2, [r5, #0x198]         @ 0203AD94 982195e5
    mov      r0, r7                   @ 0203AD98 0700a0e1
    add      r1, r5, #0x210           @ 0203AD9C 211e85e2
    bl       sub_0203B0CC             @ 0203ADA0 c90000eb
    ldr      r2, [pc, #0x1c4]         @ 0203ADA4 c4219fe5 | string "\delprofileid\"
    mov      r0, r7                   @ 0203ADA8 0700a0e1
    add      r1, r5, #0x210           @ 0203ADAC 211e85e2
    bl       sub_0203B09C             @ 0203ADB0 b90000eb
    mov      r0, r7                   @ 0203ADB4 0700a0e1
    add      r1, r5, #0x210           @ 0203ADB8 211e85e2
    ldr      r2, [sp]                 @ 0203ADBC 00209de5
    ldr      r2, [r2]                 @ 0203ADC0 002092e5
    bl       sub_0203B0CC             @ 0203ADC4 c00000eb
    mov      r0, r7                   @ 0203ADC8 0700a0e1
    add      r1, r5, #0x210           @ 0203ADCC 211e85e2
    ldr      r2, [pc, #0x19c]         @ 0203ADD0 9c219fe5 | string "\final\"
    bl       sub_0203B09C             @ 0203ADD4 b00000eb
loc_0203ADD8:
    ldr      r0, [sp]                 @ 0203ADD8 00009de5
    ldr      r1, [r0, #8]             @ 0203ADDC 081090e5
    cmp      r1, #0                   @ 0203ADE0 000051e3
    beq      loc_0203AE6C             @ 0203ADE4 2000000a
    ldr      r0, [r1, #8]             @ 0203ADE8 080091e5
    ldr      r6, [r1]                 @ 0203ADEC 006091e5
    bl       sub_02035FE4             @ 0203ADF0 7becffeb
    ldr      r0, [sp]                 @ 0203ADF4 00009de5
    mov      r4, #0                   @ 0203ADF8 0040a0e3
    ldr      r0, [r0, #8]             @ 0203ADFC 080090e5
    str      r4, [r0, #8]             @ 0203AE00 084080e5
    ldr      r0, [sp]                 @ 0203AE04 00009de5
    ldr      r0, [r0, #8]             @ 0203AE08 080090e5
    ldr      r0, [r0, #0xc]           @ 0203AE0C 0c0090e5
    bl       sub_02035FE4             @ 0203AE10 73ecffeb
    ldr      r0, [sp]                 @ 0203AE14 00009de5
    ldr      r0, [r0, #8]             @ 0203AE18 080090e5
    str      r4, [r0, #0xc]           @ 0203AE1C 0c4080e5
    ldr      r0, [sp]                 @ 0203AE20 00009de5
    ldr      r0, [r0, #8]             @ 0203AE24 080090e5
    bl       sub_02035FE4             @ 0203AE28 6decffeb
    ldr      r0, [sp]                 @ 0203AE2C 00009de5
    str      r4, [r0, #8]             @ 0203AE30 084080e5
    ldr      r0, [sp]                 @ 0203AE34 00009de5
    bl       sub_02041C5C             @ 0203AE38 871b00eb
    cmp      r0, #0                   @ 0203AE3C 000050e3
    beq      loc_0203AE50             @ 0203AE40 0200000a
    ldr      r1, [sp]                 @ 0203AE44 00109de5
    mov      r0, r7                   @ 0203AE48 0700a0e1
    bl       sub_02041A40             @ 0203AE4C fb1a00eb
loc_0203AE50:
    ldr      r0, [r5, #0x5d0]         @ 0203AE50 d00595e5
    ldr      r1, [pc, #0x11c]         @ 0203AE54 1c119fe5 | ptr 0x0203ACFC
    sub      r3, r0, #1               @ 0203AE58 013040e2
    mov      r0, r7                   @ 0203AE5C 0700a0e1
    mov      r2, r6                   @ 0203AE60 0620a0e1
    str      r3, [r5, #0x5d0]         @ 0203AE64 d03585e5
    bl       sub_02041B18             @ 0203AE68 2a1b00eb
loc_0203AE6C:
    ldr      r0, [sp]                 @ 0203AE6C 00009de5
    ldr      r1, [r0, #0xc]           @ 0203AE70 0c1090e5
    cmp      r1, #0                   @ 0203AE74 000051e3
    beq      loc_0203AF5C             @ 0203AE78 3700000a
    ldr      r0, [r1, #8]             @ 0203AE7C 080091e5
    ldr      r6, [r1]                 @ 0203AE80 006091e5
    bl       sub_02035FE4             @ 0203AE84 56ecffeb
    ldr      r0, [sp]                 @ 0203AE88 00009de5
    mov      r4, #0                   @ 0203AE8C 0040a0e3
    ldr      r0, [r0, #0xc]           @ 0203AE90 0c0090e5
    str      r4, [r0, #8]             @ 0203AE94 084080e5
    ldr      r0, [sp]                 @ 0203AE98 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AE9C 0c0090e5
    ldr      r0, [r0, #0xc]           @ 0203AEA0 0c0090e5
    bl       sub_02035FE4             @ 0203AEA4 4eecffeb
    ldr      r0, [sp]                 @ 0203AEA8 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AEAC 0c0090e5
    str      r4, [r0, #0xc]           @ 0203AEB0 0c4080e5
    ldr      r0, [sp]                 @ 0203AEB4 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AEB8 0c0090e5
    ldr      r0, [r0, #0x10]          @ 0203AEBC 100090e5
    bl       sub_02035FE4             @ 0203AEC0 47ecffeb
    ldr      r0, [sp]                 @ 0203AEC4 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AEC8 0c0090e5
    str      r4, [r0, #0x10]          @ 0203AECC 104080e5
    ldr      r0, [sp]                 @ 0203AED0 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AED4 0c0090e5
    ldr      r0, [r0, #0x14]          @ 0203AED8 140090e5
    bl       sub_02035FE4             @ 0203AEDC 40ecffeb
    ldr      r0, [sp]                 @ 0203AEE0 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AEE4 0c0090e5
    str      r4, [r0, #0x14]          @ 0203AEE8 144080e5
    ldr      r0, [sp]                 @ 0203AEEC 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AEF0 0c0090e5
    bl       sub_02035FE4             @ 0203AEF4 3aecffeb
    ldr      r0, [sp]                 @ 0203AEF8 00009de5
    str      r4, [r0, #0xc]           @ 0203AEFC 0c4080e5
    ldr      r0, [sp]                 @ 0203AF00 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AF04 0c0090e5
    ldr      r0, [r0, #0x38]          @ 0203AF08 380090e5
    cmp      r0, #0                   @ 0203AF0C 000050e3
    beq      loc_0203AF24             @ 0203AF10 0300000a
    bl       sub_02033BA8             @ 0203AF14 23e3ffeb
    ldr      r0, [sp]                 @ 0203AF18 00009de5
    ldr      r0, [r0, #0xc]           @ 0203AF1C 0c0090e5
    str      r4, [r0, #0x38]          @ 0203AF20 384080e5
loc_0203AF24:
    ldr      r0, [sp]                 @ 0203AF24 00009de5
    bl       sub_02041C5C             @ 0203AF28 4b1b00eb
    cmp      r0, #0                   @ 0203AF2C 000050e3
    beq      loc_0203AF40             @ 0203AF30 0200000a
    ldr      r1, [sp]                 @ 0203AF34 00109de5
    mov      r0, r7                   @ 0203AF38 0700a0e1
    bl       sub_02041A40             @ 0203AF3C bf1a00eb
loc_0203AF40:
    ldr      r0, [r5, #0x5d0]         @ 0203AF40 d00595e5
    ldr      r1, [pc, #0x2c]          @ 0203AF44 2c109fe5 | ptr 0x0203ACFC
    sub      r3, r0, #1               @ 0203AF48 013040e2
    mov      r0, r7                   @ 0203AF4C 0700a0e1
    mov      r2, r6                   @ 0203AF50 0620a0e1
    str      r3, [r5, #0x5d0]         @ 0203AF54 d03585e5
    bl       sub_02041B18             @ 0203AF58 ee1a00eb
loc_0203AF5C:
    mov      r0, #0                   @ 0203AF5C 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0203AF60 f880bde8
    .word    0x0214CDAC          @ 0203AF64 | ptr to string "Invalid profile."
    .word    0x0214CDEC          @ 0203AF68 | ptr to string "\delbuddy\"
    .word    0x0214CC3C          @ 0203AF6C | ptr to string "\sesskey\"
    .word    0x0214CDF8          @ 0203AF70 | ptr to string "\delprofileid\"
    .word    0x0214CC60          @ 0203AF74 | ptr to string "\final\"
    .word    0x0203ACFC          @ 0203AF78

@ ======================================================================
@ sub_0203AF7C  [arm]  addr=0x0203AF7C size=0x7C  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_02035FCC, sub_02044AEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203AF7C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0203AF7C f0412de9
    mov      r4, r1                   @ 0203AF80 0140a0e1
    ldr      r5, [r4, #8]             @ 0203AF84 085094e5
    ldr      r6, [r4, #4]             @ 0203AF88 046094e5
    mov      r8, r0                   @ 0203AF8C 0080a0e1
    mov      r7, r2                   @ 0203AF90 0270a0e1
    cmp      r6, r5                   @ 0203AF94 050056e1
    ldr      r0, [r4]                 @ 0203AF98 000094e5
    bne      loc_0203AFC8             @ 0203AF9C 0900001a
    add      r6, r6, #0x800           @ 0203AFA0 026b86e2
    add      r1, r6, #1               @ 0203AFA4 011086e2
    bl       sub_02035FCC             @ 0203AFA8 07ecffeb
    cmp      r0, #0                   @ 0203AFAC 000050e3
    bne      loc_0203AFC8             @ 0203AFB0 0400001a
    ldr      r1, [pc, #0x38]          @ 0203AFB4 38109fe5 | string "Out of memory."
    mov      r0, r8                   @ 0203AFB8 0800a0e1
    bl       sub_02044AEC             @ 0203AFBC ca2600eb
    mov      r0, #1                   @ 0203AFC0 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0203AFC4 f081bde8
loc_0203AFC8:
    strb     r7, [r0, r5]             @ 0203AFC8 0570c0e7
    add      r1, r5, #1               @ 0203AFCC 011085e2
    mov      r2, #0                   @ 0203AFD0 0020a0e3
    strb     r2, [r0, r1]             @ 0203AFD4 0120c0e7
    ldr      r1, [r4, #8]             @ 0203AFD8 081094e5
    str      r0, [r4]                 @ 0203AFDC 000084e5
    add      r1, r1, #1               @ 0203AFE0 011081e2
    mov      r0, r2                   @ 0203AFE4 0200a0e1
    str      r1, [r4, #8]             @ 0203AFE8 081084e5
    str      r6, [r4, #4]             @ 0203AFEC 046084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0203AFF0 f081bde8
    .word    0x0214CE08          @ 0203AFF4 | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203AFF8  [arm]  addr=0x0203AFF8 size=0xA4  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_02035FCC, sub_02044AEC, memcpy_0201C5C0
@   - Called from 3 known site(s)
@ ======================================================================
sub_0203AFF8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0203AFF8 f0472de9
    movs     r8, r2                   @ 0203AFFC 0280b0e1
    mov      sl, r0                   @ 0203B000 00a0a0e1
    mov      sb, r1                   @ 0203B004 0190a0e1
    mov      r7, r3                   @ 0203B008 0370a0e1
    moveq    r0, #0                   @ 0203B00C 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B010 f087bd08
    ldr      r4, [sb, #8]             @ 0203B014 084099e5
    ldr      r5, [sb, #4]             @ 0203B018 045099e5
    ldr      r6, [sb]                 @ 0203B01C 006099e5
    sub      r0, r5, r4               @ 0203B020 040045e0
    cmp      r0, r7                   @ 0203B024 070050e1
    bge      loc_0203B064             @ 0203B028 0d0000aa
    mov      r0, #0x800               @ 0203B02C 020ba0e3
    cmp      r7, #0x800               @ 0203B030 020b57e3
    movge    r0, r7                   @ 0203B034 0700a0a1
    add      r5, r5, r0               @ 0203B038 005085e0
    mov      r0, r6                   @ 0203B03C 0600a0e1
    add      r1, r5, #1               @ 0203B040 011085e2
    bl       sub_02035FCC             @ 0203B044 e0ebffeb
    movs     r6, r0                   @ 0203B048 0060b0e1
    bne      loc_0203B064             @ 0203B04C 0400001a
    ldr      r1, [pc, #0x40]          @ 0203B050 40109fe5 | string "Out of memory."
    mov      r0, sl                   @ 0203B054 0a00a0e1
    bl       sub_02044AEC             @ 0203B058 a32600eb
    mov      r0, #1                   @ 0203B05C 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B060 f087bde8
loc_0203B064:
    mov      r1, r8                   @ 0203B064 0810a0e1
    mov      r2, r7                   @ 0203B068 0720a0e1
    add      r0, r6, r4               @ 0203B06C 040086e0
    bl       memcpy_0201C5C0          @ 0203B070 5285ffeb
    add      r1, r4, r7               @ 0203B074 071084e0
    mov      r0, #0                   @ 0203B078 0000a0e3
    strb     r0, [r6, r1]             @ 0203B07C 0100c6e7
    ldr      r1, [sb, #8]             @ 0203B080 081099e5
    str      r5, [sb, #4]             @ 0203B084 045089e5
    add      r1, r1, r7               @ 0203B088 071081e0
    str      r1, [sb, #8]             @ 0203B08C 081089e5
    str      r6, [sb]                 @ 0203B090 006089e5
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B094 f087bde8
    .word    0x0214CE08          @ 0203B098 | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203B09C  [arm]  addr=0x0203B09C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, sub_0203AFF8
@   - Called from 22 known site(s)
@ ======================================================================
sub_0203B09C:
    .arm
    push     {r4, r5, r6, lr}         @ 0203B09C 70402de9
    mov      r4, r2                   @ 0203B0A0 0240a0e1
    mov      r6, r0                   @ 0203B0A4 0060a0e1
    mov      r5, r1                   @ 0203B0A8 0150a0e1
    mov      r0, r4                   @ 0203B0AC 0400a0e1
    bl       strlen_0201E9F8          @ 0203B0B0 508effeb
    mov      r3, r0                   @ 0203B0B4 0030a0e1
    mov      r0, r6                   @ 0203B0B8 0600a0e1
    mov      r1, r5                   @ 0203B0BC 0510a0e1
    mov      r2, r4                   @ 0203B0C0 0420a0e1
    bl       sub_0203AFF8             @ 0203B0C4 cbffffeb
    pop      {r4, r5, r6, pc}         @ 0203B0C8 7080bde8

@ ======================================================================
@ sub_0203B0CC  [arm]  addr=0x0203B0CC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F4C, sub_0203B09C
@   - Called from 16 known site(s)
@ ======================================================================
sub_0203B0CC:
    .arm
    push     {r4, r5, r6, lr}         @ 0203B0CC 70402de9
    sub      sp, sp, #0x10            @ 0203B0D0 10d04de2
    mov      r5, r1                   @ 0203B0D4 0150a0e1
    add      r4, sp, #0               @ 0203B0D8 00408de2
    mov      r6, r0                   @ 0203B0DC 0060a0e1
    ldr      r1, [pc, #0x1c]          @ 0203B0E0 1c109fe5 | ptr 0x0214CE18
    mov      r0, r4                   @ 0203B0E4 0400a0e1
    bl       sub_02004F4C             @ 0203B0E8 9727ffeb
    mov      r0, r6                   @ 0203B0EC 0600a0e1
    mov      r1, r5                   @ 0203B0F0 0510a0e1
    mov      r2, r4                   @ 0203B0F4 0420a0e1
    bl       sub_0203B09C             @ 0203B0F8 e7ffffeb
    add      sp, sp, #0x10            @ 0203B0FC 10d08de2
    pop      {r4, r5, r6, pc}         @ 0203B100 7080bde8
    .word    0x0214CE18          @ 0203B104

@ ======================================================================
@ format_0203B108  [arm]  addr=0x0203B108 size=0x16C  category=format
@   - References strings: "There was an error sending on a socket." | "SENDXXXX(%s): Connection closed\n" | "SENT%04d(%s): %s\n"
@   - Calls: sub_02035420, thunk_020354D0, sub_02044AC8, sub_0203B9A8, sub_02035E3C, sub_02035FB4, memcpy_0201C5C0, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
format_0203B108:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203B108 f04f2de9
    sub      sp, sp, #0xc             @ 0203B10C 0cd04de2
    mov      fp, r2                   @ 0203B110 02b0a0e1
    mov      sb, r1                   @ 0203B114 0190a0e1
    mov      sl, r0                   @ 0203B118 00a0a0e1
    mov      r5, #0                   @ 0203B11C 0050a0e3
    mov      r2, r3                   @ 0203B120 0320a0e1
    mov      r0, sb                   @ 0203B124 0900a0e1
    mov      r1, fp                   @ 0203B128 0b10a0e1
    mov      r3, r5                   @ 0203B12C 0530a0e1
    ldr      r8, [sp, #0x30]          @ 0203B130 30809de5
    ldr      r7, [sp, #0x34]          @ 0203B134 34709de5
    ldr      r6, [sp, #0x38]          @ 0203B138 38609de5
    bl       sub_02035420             @ 0203B13C b7e8ffeb
    mov      r4, r0                   @ 0203B140 0040a0e1
    sub      r0, r5, #1               @ 0203B144 010045e2
    cmp      r4, r0                   @ 0203B148 000054e1
    bne      loc_0203B1D0             @ 0203B14C 1f00001a
    mov      r0, sb                   @ 0203B150 0900a0e1
    bl       thunk_020354D0           @ 0203B154 dde8ffeb
    sub      r1, r5, #6               @ 0203B158 061045e2
    cmp      r0, r1                   @ 0203B15C 010050e1
    subne    r1, r5, #0x1a            @ 0203B160 1a104512
    cmpne    r0, r1                   @ 0203B164 01005011
    subne    r1, r5, #0x4c            @ 0203B168 4c104512
    cmpne    r0, r1                   @ 0203B16C 01005011
    beq      loc_0203B1C0             @ 0203B170 1200000a
    ldrsb    r0, [r6]                 @ 0203B174 d000d6e1
    cmp      r0, #0x50                @ 0203B178 500050e3
    ldrsbeq  r0, [r6, #1]             @ 0203B17C d100d601
    cmpeq    r0, #0x52                @ 0203B180 52005003
    addeq    sp, sp, #0xc             @ 0203B184 0cd08d02
    moveq    r0, #3                   @ 0203B188 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B18C f08fbd08
    ldr      r2, [pc, #0xcc]          @ 0203B190 cc209fe5 | string "There was an error sending on a socket."
    mov      r0, sl                   @ 0203B194 0a00a0e1
    mov      r1, #5                   @ 0203B198 0510a0e3
    bl       sub_02044AC8             @ 0203B19C 492600eb
    mov      r4, #3                   @ 0203B1A0 0340a0e3
    mov      r0, sl                   @ 0203B1A4 0a00a0e1
    mov      r1, r4                   @ 0203B1A8 0410a0e1
    mov      r2, #0                   @ 0203B1AC 0020a0e3
    bl       sub_0203B9A8             @ 0203B1B0 fc0100eb
    add      sp, sp, #0xc             @ 0203B1B4 0cd08de2
    mov      r0, r4                   @ 0203B1B8 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B1BC f08fbde8
loc_0203B1C0:
    mov      r0, #0                   @ 0203B1C0 0000a0e3
    str      r0, [r7]                 @ 0203B1C4 000087e5
    str      r0, [r8]                 @ 0203B1C8 000088e5
    b        loc_0203B258             @ 0203B1CC 210000ea
loc_0203B1D0:
    cmp      r4, #0                   @ 0203B1D0 000054e3
    bne      loc_0203B200             @ 0203B1D4 0900001a
    mov      r4, #1                   @ 0203B1D8 0140a0e3
    ldr      r3, [pc, #0x84]          @ 0203B1DC 84309fe5 | string "SENDXXXX(%s): Connection closed\n"
    mov      r0, r4                   @ 0203B1E0 0400a0e1
    mov      r1, r5                   @ 0203B1E4 0510a0e1
    str      r6, [sp]                 @ 0203B1E8 00608de5
    mov      r2, #0x10                @ 0203B1EC 1020a0e3
    bl       sub_02035E3C             @ 0203B1F0 11ebffeb
    str      r5, [r7]                 @ 0203B1F4 005087e5
    str      r4, [r8]                 @ 0203B1F8 004088e5
    b        loc_0203B258             @ 0203B1FC 150000ea
loc_0203B200:
    add      r0, r4, #1               @ 0203B200 010084e2
    bl       sub_02035FB4             @ 0203B204 6aebffeb
    mov      r1, fp                   @ 0203B208 0b10a0e1
    mov      r2, r4                   @ 0203B20C 0420a0e1
    mov      sb, r0                   @ 0203B210 0090a0e1
    bl       memcpy_0201C5C0          @ 0203B214 e984ffeb
    ldr      r1, [pc, #0x4c]          @ 0203B218 4c109fe5
    strb     r5, [sb, r4]             @ 0203B21C 0450c9e7
    ldr      r2, [r1]                 @ 0203B220 002091e5
    ldr      r3, [pc, #0x44]          @ 0203B224 44309fe5 | string "SENT%04d(%s): %s\n"
    stm      sp, {r2, r6}             @ 0203B228 44008de8
    add      r2, r2, #1               @ 0203B22C 012082e2
    str      r2, [r1]                 @ 0203B230 002081e5
    mov      r0, #1                   @ 0203B234 0100a0e3
    mov      r1, r5                   @ 0203B238 0510a0e1
    mov      r2, #0x20                @ 0203B23C 2020a0e3
    str      sb, [sp, #8]             @ 0203B240 08908de5
    bl       sub_02035E3C             @ 0203B244 fceaffeb
    mov      r0, sb                   @ 0203B248 0900a0e1
    bl       sub_02035FE4             @ 0203B24C 64ebffeb
    str      r4, [r7]                 @ 0203B250 004087e5
    str      r5, [r8]                 @ 0203B254 005088e5
loc_0203B258:
    mov      r0, #0                   @ 0203B258 0000a0e3
    add      sp, sp, #0xc             @ 0203B25C 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B260 f08fbde8
    .word    0x0214CE1C          @ 0203B264 | ptr to string "There was an error sending on a socket."
    .word    0x0214CE44          @ 0203B268 | ptr to string "SENDXXXX(%s): Connection closed\n"
    .word    0x02164404          @ 0203B26C
    .word    0x0214CE68          @ 0203B270 | ptr to string "SENT%04d(%s): %s\n"

@ ======================================================================
@ thunk_0203B274  [arm]  addr=0x0203B274 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0203B274:
    .arm
    mov      r0, #0                   @ 0203B274 0000a0e3
    bx       lr                       @ 0203B278 1eff2fe1

@ ======================================================================
@ wifi_net_0203B27C  [arm]  addr=0x0203B27C size=0xD0  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_02033BF0, wifi_net_0203787C, wifi_net_020372D8, wifi_net_0203B34C
@   - Called from 2 known site(s)
@ ======================================================================
wifi_net_0203B27C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0203B27C f0472de9
    sub      sp, sp, #8               @ 0203B280 08d04de2
    mov      sl, r0                   @ 0203B284 00a0a0e1
    mov      r4, #0                   @ 0203B288 0040a0e3
    movs     r7, r3                   @ 0203B28C 0370b0e1
    ldr      r5, [sl]                 @ 0203B290 00509ae5
    mov      sb, r1                   @ 0203B294 0190a0e1
    mov      r8, r2                   @ 0203B298 0280a0e1
    mov      r6, r4                   @ 0203B29C 0460a0e1
    addeq    sp, sp, #8               @ 0203B2A0 08d08d02
    moveq    r0, r4                   @ 0203B2A4 0400a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B2A8 f087bd08
    ldr      r1, [sb, #0x34]          @ 0203B2AC 341099e5
    ldr      r0, [sb, #0x38]          @ 0203B2B0 380099e5
    subs     r0, r1, r0               @ 0203B2B4 000051e0
    bne      wifi_net_0203B34C        @ 0203B2B8 2300001a
    ldr      r0, [sb, #0x3c]          @ 0203B2BC 3c0099e5
    bl       thunk_02033BF0           @ 0203B2C0 4ae2ffeb
    cmp      r0, #0                   @ 0203B2C4 000050e3
    bne      wifi_net_0203B34C        @ 0203B2C8 1f00001a
    ldrh     r1, [sb, #0xc]           @ 0203B2CC bc10d9e1
    ldr      r0, [sb, #8]             @ 0203B2D0 080099e5
    bl       wifi_net_0203787C        @ 0203B2D4 68f1ffeb
    sub      r0, r0, #0x17            @ 0203B2D8 170040e2
    cmp      r7, r0                   @ 0203B2DC 000057e1
    bgt      loc_0203B310             @ 0203B2E0 0a0000ca
    str      r7, [sp]                 @ 0203B2E4 00708de5
    mov      r0, #1                   @ 0203B2E8 0100a0e3
    str      r0, [sp, #4]             @ 0203B2EC 04008de5
    ldrh     r1, [sb, #0xc]           @ 0203B2F0 bc10d9e1
    ldr      r0, [sb, #8]             @ 0203B2F4 080099e5
    mov      r3, r8                   @ 0203B2F8 0830a0e1
    add      r2, r5, #0x220           @ 0203B2FC 222e85e2
    bl       wifi_net_020372D8        @ 0203B300 f4efffeb
    mov      r6, r7                   @ 0203B304 0760a0e1
    mov      r7, r4                   @ 0203B308 0470a0e1
    b        wifi_net_0203B34C        @ 0203B30C 0e0000ea
loc_0203B310:
    ldrh     r1, [sb, #0xc]           @ 0203B310 bc10d9e1
    ldr      r0, [sb, #8]             @ 0203B314 080099e5
    bl       wifi_net_0203787C        @ 0203B318 57f1ffeb
    cmp      r0, #0x17                @ 0203B31C 170050e3
    bls      wifi_net_0203B34C        @ 0203B320 0900009a
    sub      r6, r0, #0x17            @ 0203B324 176040e2
    str      r6, [sp]                 @ 0203B328 00608de5
    mov      r0, #1                   @ 0203B32C 0100a0e3
    str      r0, [sp, #4]             @ 0203B330 04008de5
    ldrh     r1, [sb, #0xc]           @ 0203B334 bc10d9e1
    ldr      r0, [sb, #8]             @ 0203B338 080099e5
    mov      r3, r8                   @ 0203B33C 0830a0e1
    add      r2, r5, #0x220           @ 0203B340 222e85e2
    bl       wifi_net_020372D8        @ 0203B344 e3efffeb
    sub      r7, r7, r6               @ 0203B348 067047e0

@ ======================================================================
@ wifi_net_0203B34C  [arm]  addr=0x0203B34C size=0x34  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0203AFF8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0203B34C:
    .arm
    cmp      r7, #0                   @ 0203B34C 000057e3
    beq      loc_0203B374             @ 0203B350 0700000a
    mov      r0, sl                   @ 0203B354 0a00a0e1
    mov      r3, r7                   @ 0203B358 0730a0e1
    add      r1, sb, #0x2c            @ 0203B35C 2c1089e2
    add      r2, r8, r6               @ 0203B360 062088e0
    bl       sub_0203AFF8             @ 0203B364 23ffffeb
    cmp      r0, #0                   @ 0203B368 000050e3
    addne    sp, sp, #8               @ 0203B36C 08d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B370 f087bd18
loc_0203B374:
    mov      r0, #0                   @ 0203B374 0000a0e3
    add      sp, sp, #8               @ 0203B378 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B37C f087bde8

@ ======================================================================
@ wifi_net_0203B380  [arm]  addr=0x0203B380 size=0x30  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, wifi_net_0203B27C
@   - Called from 3 known site(s)
@ ======================================================================
wifi_net_0203B380:
    .arm
    push     {r4, r5, r6, lr}         @ 0203B380 70402de9
    mov      r4, r2                   @ 0203B384 0240a0e1
    mov      r6, r0                   @ 0203B388 0060a0e1
    mov      r5, r1                   @ 0203B38C 0150a0e1
    mov      r0, r4                   @ 0203B390 0400a0e1
    bl       strlen_0201E9F8          @ 0203B394 978dffeb
    mov      r3, r0                   @ 0203B398 0030a0e1
    mov      r0, r6                   @ 0203B39C 0600a0e1
    mov      r1, r5                   @ 0203B3A0 0510a0e1
    mov      r2, r4                   @ 0203B3A4 0420a0e1
    bl       wifi_net_0203B27C        @ 0203B3A8 b3ffffeb
    pop      {r4, r5, r6, pc}         @ 0203B3AC 7080bde8

@ ======================================================================
@ sub_0203B3B0  [arm]  addr=0x0203B3B0 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203B3B0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203B3B0 f04f2de9
    sub      sp, sp, #0x2c            @ 0203B3B4 2cd04de2
    str      r0, [sp, #0xc]           @ 0203B3B8 0c008de5
    mvn      r0, #0                   @ 0203B3BC 0000e0e3
    str      r0, [sp, #0x1c]          @ 0203B3C0 1c008de5
    sub      r0, r0, #0x4b            @ 0203B3C4 4b0040e2
    str      r0, [sp, #0x28]          @ 0203B3C8 28008de5
    ldr      r0, [sp, #0x1c]          @ 0203B3CC 1c009de5
    mov      sb, #0                   @ 0203B3D0 0090a0e3
    sub      r0, r0, #0x19            @ 0203B3D4 190040e2
    str      r0, [sp, #0x24]          @ 0203B3D8 24008de5
    ldr      r0, [sp, #0x1c]          @ 0203B3DC 1c009de5
    ldr      sl, [sp, #0x54]          @ 0203B3E0 54a09de5
    sub      r0, r0, #5               @ 0203B3E4 050040e2
    ldr      r6, [r2, #8]             @ 0203B3E8 086092e5
    ldm      r2, {r5, r7}             @ 0203B3EC a00092e8
    str      r2, [sp, #0x10]          @ 0203B3F0 10208de5
    mov      fp, r1                   @ 0203B3F4 01b0a0e1
    str      r3, [sp, #0x14]          @ 0203B3F8 14308de5
    str      sb, [sp, #0x18]          @ 0203B3FC 18908de5
    str      r0, [sp, #0x20]          @ 0203B400 20008de5

@ ======================================================================
@ filesys_0203B404  [arm]  addr=0x0203B404 size=0x44  category=filesys (inferred)
@   - References strings: "Out of memory."
@   - Calls: filesys_0203B448, sub_02035FCC, sub_02044AEC
@   - Called from 1 known site(s)
@ ======================================================================
filesys_0203B404:
    .arm
    add      r0, r6, #0x800           @ 0203B404 020b86e2
    cmp      r0, r7                   @ 0203B408 070050e1
    ble      filesys_0203B448         @ 0203B40C 0d0000da
    mov      r7, r0                   @ 0203B410 0070a0e1
    add      r1, r0, #1               @ 0203B414 011080e2
    mov      r0, r5                   @ 0203B418 0500a0e1
    bl       sub_02035FCC             @ 0203B41C eaeaffeb
    movs     r5, r0                   @ 0203B420 0050b0e1
    bne      loc_0203B440             @ 0203B424 0500001a
    ldr      r1, [pc, #0x174]         @ 0203B428 74119fe5 | string "Out of memory."
    ldr      r0, [sp, #0xc]           @ 0203B42C 0c009de5
    bl       sub_02044AEC             @ 0203B430 ad2500eb
    add      sp, sp, #0x2c            @ 0203B434 2cd08de2
    mov      r0, #1                   @ 0203B438 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B43C f08fbde8
loc_0203B440:
    ldr      r0, [sp, #0x10]          @ 0203B440 10009de5
    stm      r0, {r5, r7}             @ 0203B444 a00080e8

@ ======================================================================
@ filesys_0203B448  [arm]  addr=0x0203B448 size=0x174  category=filesys
@   - References strings: "There was an error reading from a socket" | "RECVXXXX(%s): Connection closed\n" | "RECV%04d(%s): %s\n"
@   - Calls: sub_020353DC, thunk_020354D0, sub_02044AEC, sub_02035E3C, sub_02035FB4, memcpy_0201C5C0, sub_02035FE4, filesys_0203B404
@   - Called from 1 known site(s)
@ ======================================================================
filesys_0203B448:
    .arm
    mov      r0, fp                   @ 0203B448 0b00a0e1
    add      r1, r5, r6               @ 0203B44C 061085e0
    sub      r2, r7, r6               @ 0203B450 062047e0
    mov      r3, #0                   @ 0203B454 0030a0e3
    bl       sub_020353DC             @ 0203B458 dfe7ffeb
    mov      r8, r0                   @ 0203B45C 0080a0e1
    ldr      r0, [sp, #0x1c]          @ 0203B460 1c009de5
    cmp      r8, r0                   @ 0203B464 000058e1
    bne      loc_0203B4A8             @ 0203B468 0e00001a
    mov      r0, fp                   @ 0203B46C 0b00a0e1
    bl       thunk_020354D0           @ 0203B470 16e8ffeb
    ldr      r1, [sp, #0x20]          @ 0203B474 20109de5
    cmp      r0, r1                   @ 0203B478 010050e1
    ldrne    r1, [sp, #0x24]          @ 0203B47C 24109d15
    cmpne    r0, r1                   @ 0203B480 01005011
    ldrne    r1, [sp, #0x28]          @ 0203B484 28109d15
    cmpne    r0, r1                   @ 0203B488 01005011
    beq      loc_0203B534             @ 0203B48C 2800000a
    ldr      r1, [pc, #0x110]         @ 0203B490 10119fe5 | string "There was an error reading from a socket."
    ldr      r0, [sp, #0xc]           @ 0203B494 0c009de5
    bl       sub_02044AEC             @ 0203B498 932500eb
    add      sp, sp, #0x2c            @ 0203B49C 2cd08de2
    mov      r0, #3                   @ 0203B4A0 0300a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B4A4 f08fbde8
loc_0203B4A8:
    cmp      r8, #0                   @ 0203B4A8 000058e3
    bne      loc_0203B4D0             @ 0203B4AC 0700001a
    ldr      r3, [pc, #0xf4]          @ 0203B4B0 f4309fe5 | string "RECVXXXX(%s): Connection closed\n"
    mov      r0, #1                   @ 0203B4B4 0100a0e3
    mov      r1, #0                   @ 0203B4B8 0010a0e3
    mov      r2, #0x10                @ 0203B4BC 1020a0e3
    str      sl, [sp]                 @ 0203B4C0 00a08de5
    str      r0, [sp, #0x18]          @ 0203B4C4 18008de5
    bl       sub_02035E3C             @ 0203B4C8 5beaffeb
    b        loc_0203B534             @ 0203B4CC 180000ea
loc_0203B4D0:
    add      r0, r8, #1               @ 0203B4D0 010088e2
    bl       sub_02035FB4             @ 0203B4D4 b6eaffeb
    add      r1, r5, r6               @ 0203B4D8 061085e0
    mov      r2, r8                   @ 0203B4DC 0820a0e1
    mov      r4, r0                   @ 0203B4E0 0040a0e1
    bl       memcpy_0201C5C0          @ 0203B4E4 3584ffeb
    mov      r0, #0                   @ 0203B4E8 0000a0e3
    strb     r0, [r4, r8]             @ 0203B4EC 0800c4e7
    ldr      r0, [pc, #0xb8]          @ 0203B4F0 b8009fe5
    ldr      r3, [pc, #0xb8]          @ 0203B4F4 b8309fe5 | string "RECV%04d(%s): %s\n"
    ldr      r1, [r0, #4]             @ 0203B4F8 041090e5
    mov      r0, #1                   @ 0203B4FC 0100a0e3
    str      r1, [sp]                 @ 0203B500 00108de5
    add      r2, r1, #1               @ 0203B504 012081e2
    ldr      r1, [pc, #0xa0]          @ 0203B508 a0109fe5
    str      sl, [sp, #4]             @ 0203B50C 04a08de5
    str      r2, [r1, #4]             @ 0203B510 042081e5
    mov      r1, #0                   @ 0203B514 0010a0e3
    mov      r2, #0x20                @ 0203B518 2020a0e3
    str      r4, [sp, #8]             @ 0203B51C 08408de5
    bl       sub_02035E3C             @ 0203B520 45eaffeb
    mov      r0, r4                   @ 0203B524 0400a0e1
    bl       sub_02035FE4             @ 0203B528 adeaffeb
    add      r6, r6, r8               @ 0203B52C 086086e0
    add      sb, sb, r8               @ 0203B530 089089e0
loc_0203B534:
    mov      r0, #0                   @ 0203B534 0000a0e3
    cmp      r8, #0                   @ 0203B538 000058e3
    strb     r0, [r5, r6]             @ 0203B53C 0600c5e7
    ldrge    r0, [sp, #0x18]          @ 0203B540 18009da5
    cmpge    r0, #0                   @ 0203B544 000050a3
    bne      loc_0203B554             @ 0203B548 0100001a
    cmp      sb, #0x20000             @ 0203B54C 020859e3
    blt      filesys_0203B404         @ 0203B550 abffffba
loc_0203B554:
    cmp      sb, #0                   @ 0203B554 000059e3
    beq      loc_0203B578             @ 0203B558 0600000a
    ldr      r3, [pc, #0x54]          @ 0203B55C 54309fe5 | string "RECVTOTL(%s): %d\n"
    str      sl, [sp]                 @ 0203B560 00a08de5
    mov      r0, #1                   @ 0203B564 0100a0e3
    mov      r1, #0                   @ 0203B568 0010a0e3
    mov      r2, #0x20                @ 0203B56C 2020a0e3
    str      sb, [sp, #4]             @ 0203B570 04908de5
    bl       sub_02035E3C             @ 0203B574 30eaffeb
loc_0203B578:
    ldr      r0, [sp, #0x10]          @ 0203B578 10009de5
    ldr      r1, [sp, #0x50]          @ 0203B57C 50109de5
    str      r6, [r0, #8]             @ 0203B580 086080e5
    stm      r0, {r5, r7}             @ 0203B584 a00080e8
    ldr      r0, [sp, #0x14]          @ 0203B588 14009de5
    str      sb, [r0]                 @ 0203B58C 009080e5
    ldr      r0, [sp, #0x18]          @ 0203B590 18009de5
    str      r0, [r1]                 @ 0203B594 000081e5
    mov      r0, #0                   @ 0203B598 0000a0e3
    add      sp, sp, #0x2c            @ 0203B59C 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B5A0 f08fbde8
    .word    0x0214CE08          @ 0203B5A4 | ptr to string "Out of memory."
    .word    0x0214CE7C          @ 0203B5A8 | ptr to string "There was an error reading from a socket."
    .word    0x0214CEA8          @ 0203B5AC | ptr to string "RECVXXXX(%s): Connection closed\n"
    .word    0x02164404          @ 0203B5B0
    .word    0x0214CECC          @ 0203B5B4 | ptr to string "RECV%04d(%s): %s\n"
    .word    0x0214CEE0          @ 0203B5B8 | ptr to string "RECVTOTL(%s): %d\n"

@ ======================================================================
@ format_0203B5BC  [arm]  addr=0x0203B5BC size=0xC8  category=format (inferred)
@   - Contains a loop
@   - Calls: format_0203B108, sub_0203B684, sub_0201C5E0
@   - Called from 3 known site(s)
@ ======================================================================
format_0203B5BC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203B5BC f04f2de9
    sub      sp, sp, #0x1c            @ 0203B5C0 1cd04de2
    mov      sl, r0                   @ 0203B5C4 00a0a0e1
    mov      r0, r2                   @ 0203B5C8 0200a0e1
    ldr      fp, [r2, #8]             @ 0203B5CC 08b092e5
    ldr      r7, [r2, #0xc]           @ 0203B5D0 0c7092e5
    ldr      r8, [sp, #0x44]          @ 0203B5D4 44809de5
    ldr      r6, [r0]                 @ 0203B5D8 006090e5
    str      r2, [sp, #0xc]           @ 0203B5DC 0c208de5
    mov      sb, r1                   @ 0203B5E0 0190a0e1
    str      r3, [sp, #0x10]          @ 0203B5E4 10308de5
    subs     r5, fp, r7               @ 0203B5E8 07505be0
    mov      r4, #0                   @ 0203B5EC 0040a0e3
    addeq    sp, sp, #0x1c            @ 0203B5F0 1cd08d02
    moveq    r0, r4                   @ 0203B5F4 0400a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B5F8 f08fbd08
loc_0203B5FC:
    add      r0, sp, #0x18            @ 0203B5FC 18008de2
    str      r0, [sp]                 @ 0203B600 00008de5
    add      r1, r7, r4               @ 0203B604 041087e0
    add      r0, sp, #0x14            @ 0203B608 14008de2
    str      r0, [sp, #4]             @ 0203B60C 04008de5
    add      r2, r6, r1               @ 0203B610 012086e0
    mov      r0, sl                   @ 0203B614 0a00a0e1
    mov      r1, sb                   @ 0203B618 0910a0e1
    mov      r3, r5                   @ 0203B61C 0530a0e1
    str      r8, [sp, #8]             @ 0203B620 08808de5
    bl       format_0203B108          @ 0203B624 b7feffeb
    cmp      r0, #0                   @ 0203B628 000050e3
    addne    sp, sp, #0x1c            @ 0203B62C 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B630 f08fbd18
    ldr      r0, [sp, #0x14]          @ 0203B634 14009de5
    cmp      r0, #0                   @ 0203B638 000050e3
    addne    r4, r4, r0               @ 0203B63C 00408410
    subne    r5, r5, r0               @ 0203B640 00504510
    cmp      r0, #0                   @ 0203B644 000050e3
    beq      loc_0203B654             @ 0203B648 0100000a
    cmp      r5, #0                   @ 0203B64C 000055e3
    bne      loc_0203B5FC             @ 0203B650 e9ffff1a
loc_0203B654:
    ldr      r0, [sp, #0x40]          @ 0203B654 40009de5
    cmp      r0, #0                   @ 0203B658 000050e3
    beq      loc_0203B680             @ 0203B65C 0700000a
    cmp      r4, #0                   @ 0203B660 000054e3
    ble      sub_0203B684             @ 0203B664 060000da
    mov      r0, r6                   @ 0203B668 0600a0e1
    add      r1, r6, r4               @ 0203B66C 041086e0
    add      r2, r5, #1               @ 0203B670 012085e2
    bl       sub_0201C5E0             @ 0203B674 d983ffeb
    sub      fp, fp, r4               @ 0203B678 04b04be0
    b        sub_0203B684             @ 0203B67C 000000ea
loc_0203B680:
    add      r7, r7, r4               @ 0203B680 047087e0

@ ======================================================================
@ sub_0203B684  [arm]  addr=0x0203B684 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203B684:
    .arm
    ldr      r0, [sp, #0xc]           @ 0203B684 0c009de5
    str      fp, [r0, #8]             @ 0203B688 08b080e5
    str      r7, [r0, #0xc]           @ 0203B68C 0c7080e5
    ldr      r0, [sp, #0x10]          @ 0203B690 10009de5
    cmp      r0, #0                   @ 0203B694 000050e3
    ldrne    r1, [sp, #0x18]          @ 0203B698 18109d15
    strne    r1, [r0]                 @ 0203B69C 00108015
    mov      r0, #0                   @ 0203B6A0 0000a0e3
    add      sp, sp, #0x1c            @ 0203B6A4 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B6A8 f08fbde8

@ ======================================================================
@ wifi_net_0203B6AC  [arm]  addr=0x0203B6AC size=0xE8  category=wifi_net (inferred)
@   - Contains a loop
@   - Calls: wifi_net_0203787C, wifi_net_020372D8, wifi_net_0203B794
@   - Called from 4 known site(s)
@ ======================================================================
wifi_net_0203B6AC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203B6AC f04f2de9
    sub      sp, sp, #0x14            @ 0203B6B0 14d04de2
    str      r3, [sp, #8]             @ 0203B6B4 08308de5
    ldr      r3, [r3, #8]             @ 0203B6B8 083093e5
    mov      r8, #0                   @ 0203B6BC 0080a0e3
    str      r3, [sp, #0xc]           @ 0203B6C0 0c308de5
    ldr      r3, [sp, #8]             @ 0203B6C4 08309de5
    mov      sl, r1                   @ 0203B6C8 01a0a0e1
    ldr      fp, [r0]                 @ 0203B6CC 00b090e5
    mov      r0, r3                   @ 0203B6D0 0300a0e1
    ldr      r6, [r3, #0xc]           @ 0203B6D4 0c6093e5
    ldr      r1, [sp, #0xc]           @ 0203B6D8 0c109de5
    ldr      r5, [r0]                 @ 0203B6DC 005090e5
    subs     r4, r1, r6               @ 0203B6E0 064051e0
    ldr      r1, [sp, #0x38]          @ 0203B6E4 38109de5
    mov      sb, r2                   @ 0203B6E8 0290a0e1
    str      r1, [sp, #0x38]          @ 0203B6EC 38108de5
    mov      r7, r8                   @ 0203B6F0 0870a0e1
    addeq    sp, sp, #0x14            @ 0203B6F4 14d08d02
    moveq    r0, r8                   @ 0203B6F8 0800a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B6FC f08fbd08
    mov      r0, sl                   @ 0203B700 0a00a0e1
    mov      r1, sb                   @ 0203B704 0910a0e1
    bl       wifi_net_0203787C        @ 0203B708 5bf0ffeb
    sub      r0, r0, #0x17            @ 0203B70C 170040e2
    cmp      r4, r0                   @ 0203B710 000054e1
    bgt      loc_0203B744             @ 0203B714 0a0000ca
    mov      r0, sl                   @ 0203B718 0a00a0e1
    mov      r1, sb                   @ 0203B71C 0910a0e1
    str      r4, [sp]                 @ 0203B720 00408de5
    mov      r7, #1                   @ 0203B724 0170a0e3
    add      r2, fp, #0x220           @ 0203B728 222e8be2
    add      r3, r5, r6               @ 0203B72C 063085e0
    str      r7, [sp, #4]             @ 0203B730 04708de5
    bl       wifi_net_020372D8        @ 0203B734 e7eeffeb
    mov      r7, r4                   @ 0203B738 0470a0e1
    mov      r4, r8                   @ 0203B73C 0840a0e1
    b        wifi_net_0203B794        @ 0203B740 130000ea
loc_0203B744:
    mov      r0, sl                   @ 0203B744 0a00a0e1
    mov      r1, sb                   @ 0203B748 0910a0e1
    bl       wifi_net_0203787C        @ 0203B74C 4af0ffeb
    sub      r8, r0, #0x17            @ 0203B750 178040e2
    cmp      r8, #0x17                @ 0203B754 170058e3
    bls      wifi_net_0203B794        @ 0203B758 0d00009a
    add      r1, r6, r7               @ 0203B75C 071086e0
    add      r3, r5, r1               @ 0203B760 013085e0
    str      r8, [sp]                 @ 0203B764 00808de5
    mov      r1, #1                   @ 0203B768 0110a0e3
    str      r1, [sp, #4]             @ 0203B76C 04108de5
    mov      r0, sl                   @ 0203B770 0a00a0e1
    mov      r1, sb                   @ 0203B774 0910a0e1
    add      r2, fp, #0x220           @ 0203B778 222e8be2
    bl       wifi_net_020372D8        @ 0203B77C d5eeffeb
    cmp      r0, #8                   @ 0203B780 080050e3
    beq      wifi_net_0203B794        @ 0203B784 0200000a
    add      r7, r7, r8               @ 0203B788 087087e0
    subs     r4, r4, r8               @ 0203B78C 084054e0
    bne      loc_0203B744             @ 0203B790 ebffff1a

@ ======================================================================
@ wifi_net_0203B794  [arm]  addr=0x0203B794 size=0x80  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0201C5E0, wifi_net_02036F94
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0203B794:
    .arm
    ldr      r0, [sp, #0x3c]          @ 0203B794 3c009de5
    cmp      r0, #0                   @ 0203B798 000050e3
    beq      loc_0203B7C8             @ 0203B79C 0900000a
    cmp      r7, #0                   @ 0203B7A0 000057e3
    beq      loc_0203B7CC             @ 0203B7A4 0800000a
    mov      r0, r5                   @ 0203B7A8 0500a0e1
    add      r1, r5, r7               @ 0203B7AC 071085e0
    add      r2, r4, #1               @ 0203B7B0 012084e2
    bl       sub_0201C5E0             @ 0203B7B4 8983ffeb
    ldr      r0, [sp, #0xc]           @ 0203B7B8 0c009de5
    sub      r0, r0, r7               @ 0203B7BC 070040e0
    str      r0, [sp, #0xc]           @ 0203B7C0 0c008de5
    b        loc_0203B7CC             @ 0203B7C4 000000ea
loc_0203B7C8:
    add      r6, r6, r7               @ 0203B7C8 076086e0
loc_0203B7CC:
    ldr      r3, [sp, #8]             @ 0203B7CC 08309de5
    ldr      r4, [sp, #0xc]           @ 0203B7D0 0c409de5
    add      r2, sp, #0x10            @ 0203B7D4 10208de2
    mov      r0, sl                   @ 0203B7D8 0a00a0e1
    mov      r1, sb                   @ 0203B7DC 0910a0e1
    str      r4, [r3, #8]             @ 0203B7E0 084083e5
    str      r6, [r3, #0xc]           @ 0203B7E4 0c6083e5
    bl       wifi_net_02036F94        @ 0203B7E8 e9edffeb
    ldr      r0, [sp, #0x10]          @ 0203B7EC 10009de5
    cmp      r0, #3                   @ 0203B7F0 030050e3
    ldreq    r0, [sp, #0x38]          @ 0203B7F4 38009d05
    moveq    r1, #1                   @ 0203B7F8 0110a003
    ldrne    r0, [sp, #0x38]          @ 0203B7FC 38009d15
    movne    r1, #0                   @ 0203B800 0010a013
    str      r1, [r0]                 @ 0203B804 001080e5
    mov      r0, #0                   @ 0203B808 0000a0e3
    add      sp, sp, #0x14            @ 0203B80C 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203B810 f08fbde8

@ ======================================================================
@ sub_0203B814  [arm]  addr=0x0203B814 size=0x128  category=unknown
@   - References strings: "\msg\" | "\len\"
@   - Calls: strlen_0201ECA4, strlen_0201EC70, sub_020447D0, sub_020201C0, sub_0203B93C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203B814:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0203B814 f0472de9
    sub      sp, sp, #0x10            @ 0203B818 10d04de2
    mov      r7, r2                   @ 0203B81C 0270a0e1
    mov      sb, #0                   @ 0203B820 0090a0e3
    mov      r8, r1                   @ 0203B824 0180a0e1
    str      sb, [r7]                 @ 0203B828 009087e5
    ldr      r0, [r8, #8]             @ 0203B82C 080098e5
    mov      r6, r3                   @ 0203B830 0360a0e1
    cmp      r0, #5                   @ 0203B834 050050e3
    addlt    sp, sp, #0x10            @ 0203B838 10d08db2
    movlt    r0, sb                   @ 0203B83C 0900a0b1
    poplt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B840 f087bdb8
    mov      r5, #0xa                 @ 0203B844 0a50a0e3
    ldr      r0, [r8]                 @ 0203B848 000098e5
    mov      r1, r5                   @ 0203B84C 0510a0e1
    bl       strlen_0201ECA4          @ 0203B850 138dffeb
    movs     r4, r0                   @ 0203B854 0040b0e1
    beq      loc_0203B940             @ 0203B858 3800000a
    ldr      r1, [pc, #0xe8]          @ 0203B85C e8109fe5 | string "\msg\"
    sub      r0, r4, #5               @ 0203B860 050044e2
    mov      r2, #5                   @ 0203B864 0520a0e3
    bl       strlen_0201EC70          @ 0203B868 008dffeb
    cmp      r0, #0                   @ 0203B86C 000050e3
    addne    sp, sp, #0x10            @ 0203B870 10d08d12
    movne    r0, #3                   @ 0203B874 0300a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B878 f087bd18
    strb     sb, [r4]                 @ 0203B87C 0090c4e5
    add      sl, sp, #0               @ 0203B880 00a08de2
    mov      sb, #0x10                @ 0203B884 1090a0e3
    ldr      r0, [r8]                 @ 0203B888 000098e5
    ldr      r1, [pc, #0xbc]          @ 0203B88C bc109fe5 | ptr 0x0214CEFC
    mov      r2, sl                   @ 0203B890 0a20a0e1
    mov      r3, sb                   @ 0203B894 0930a0e1
    bl       sub_020447D0             @ 0203B898 cc2300eb
    cmp      r0, #0                   @ 0203B89C 000050e3
    addeq    sp, sp, #0x10            @ 0203B8A0 10d08d02
    moveq    r0, #3                   @ 0203B8A4 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B8A8 f087bd08
    mov      r0, sl                   @ 0203B8AC 0a00a0e1
    bl       sub_020201C0             @ 0203B8B0 4292ffeb
    str      r0, [r6]                 @ 0203B8B4 000086e5
    ldr      r0, [r8]                 @ 0203B8B8 000098e5
    ldr      r1, [pc, #0x90]          @ 0203B8BC 90109fe5 | string "\len\"
    mov      r2, sl                   @ 0203B8C0 0a20a0e1
    mov      r3, sb                   @ 0203B8C4 0930a0e1
    bl       sub_020447D0             @ 0203B8C8 c02300eb
    cmp      r0, #0                   @ 0203B8CC 000050e3
    addeq    sp, sp, #0x10            @ 0203B8D0 10d08d02
    moveq    r0, #3                   @ 0203B8D4 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B8D8 f087bd08
    mov      r0, sl                   @ 0203B8DC 0a00a0e1
    bl       sub_020201C0             @ 0203B8E0 3692ffeb
    ldr      r2, [r8]                 @ 0203B8E4 002098e5
    add      r1, r0, #1               @ 0203B8E8 011080e2
    sub      r2, r4, r2               @ 0203B8EC 022044e0
    ldr      r3, [r8, #8]             @ 0203B8F0 083098e5
    add      r2, r1, r2               @ 0203B8F4 022081e0
    cmp      r3, r2                   @ 0203B8F8 020053e1
    ble      sub_0203B93C             @ 0203B8FC 0e0000da
    ldrsb    r2, [r4, r1]             @ 0203B900 d12094e1
    cmp      r2, #0                   @ 0203B904 000052e3
    addne    sp, sp, #0x10            @ 0203B908 10d08d12
    movne    r0, #3                   @ 0203B90C 0300a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B910 f087bd18
    add      r3, r4, #1               @ 0203B914 013084e2
    ldr      r2, [sp, #0x30]          @ 0203B918 30209de5
    str      r3, [r7]                 @ 0203B91C 003087e5
    str      r0, [r2]                 @ 0203B920 000082e5
    ldr      r0, [r8]                 @ 0203B924 000098e5
    sub      r0, r4, r0               @ 0203B928 000044e0
    add      r0, r1, r0               @ 0203B92C 000081e0
    add      r0, r0, #1               @ 0203B930 010080e2
    str      r0, [r8, #0xc]           @ 0203B934 0c0088e5
    b        loc_0203B940             @ 0203B938 000000ea

@ ======================================================================
@ sub_0203B93C  [arm]  addr=0x0203B93C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203B93C:
    .arm
    strb     r5, [r4]                 @ 0203B93C 0050c4e5
loc_0203B940:
    mov      r0, #0                   @ 0203B940 0000a0e3
    add      sp, sp, #0x10            @ 0203B944 10d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203B948 f087bde8
    .word    0x0214CEF4          @ 0203B94C | ptr to string "\msg\"
    .word    0x0214CEFC          @ 0203B950
    .word    0x0214CF00          @ 0203B954 | ptr to string "\len\"

@ ======================================================================
@ sub_0203B958  [arm]  addr=0x0203B958 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C5E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203B958:
    .arm
    push     {r4, lr}                 @ 0203B958 10402de9
    movs     r4, r1                   @ 0203B95C 0140b0e1
    ldrne    r0, [r4]                 @ 0203B960 00009415
    cmpne    r0, #0                   @ 0203B964 00005013
    ldrne    r3, [r4, #0xc]           @ 0203B968 0c309415
    cmpne    r3, #0                   @ 0203B96C 00005313
    moveq    r0, #0                   @ 0203B970 0000a003
    popeq    {r4, pc}                 @ 0203B974 1080bd08
    ldr      r1, [r4, #8]             @ 0203B978 081094e5
    subs     r2, r1, r3               @ 0203B97C 032051e0
    str      r2, [r4, #8]             @ 0203B980 082084e5
    beq      loc_0203B990             @ 0203B984 0100000a
    add      r1, r0, r3               @ 0203B988 031080e0
    bl       sub_0201C5E0             @ 0203B98C 1383ffeb
loc_0203B990:
    ldr      r2, [r4]                 @ 0203B990 002094e5
    ldr      r1, [r4, #8]             @ 0203B994 081094e5
    mov      r0, #0                   @ 0203B998 0000a0e3
    strb     r0, [r2, r1]             @ 0203B99C 0100c2e7
    str      r0, [r4, #0xc]           @ 0203B9A0 0c0084e5
    pop      {r4, pc}                 @ 0203B9A4 1080bde8

@ ======================================================================
@ sub_0203B9A8  [arm]  addr=0x0203B9A8 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FB4, sub_0203BA2C
@   - Called from 25 known site(s)
@ ======================================================================
sub_0203B9A8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0203B9A8 f8402de9
    sub      sp, sp, #0x10            @ 0203B9AC 10d04de2
    mov      r4, r0                   @ 0203B9B0 0040a0e1
    mov      r6, r2                   @ 0203B9B4 0260a0e1
    cmp      r6, #1                   @ 0203B9B8 010056e3
    ldr      r5, [r4]                 @ 0203B9BC 005094e5
    moveq    r0, #1                   @ 0203B9C0 0100a003
    streq    r0, [r5, #0x5bc]         @ 0203B9C4 bc058505
    mov      r7, r1                   @ 0203B9C8 0170a0e1
    ldr      r1, [r5, #0x1a8]         @ 0203B9CC a81195e5
    ldr      r0, [r5, #0x1ac]         @ 0203B9D0 ac0195e5
    str      r1, [sp, #8]             @ 0203B9D4 08108de5
    str      r0, [sp, #0xc]           @ 0203B9D8 0c008de5
    cmp      r1, #0                   @ 0203B9DC 000051e3
    addeq    sp, sp, #0x10            @ 0203B9E0 10d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0203B9E4 f880bd08
    mov      r0, #0x10                @ 0203B9E8 1000a0e3
    bl       sub_02035FB4             @ 0203B9EC 70e9ffeb
    movs     r3, r0                   @ 0203B9F0 0030b0e1
    strne    r7, [r3]                 @ 0203B9F4 00708315
    strne    r6, [r3, #0xc]           @ 0203B9F8 0c608315
    ldrne    r0, [r5, #0x5b8]         @ 0203B9FC b8059515
    mov      r2, #0                   @ 0203BA00 0020a0e3
    stmibne  r3, {r0, r5}             @ 0203BA04 21008319
    str      r2, [sp]                 @ 0203BA08 00208de5
    mov      r2, #1                   @ 0203BA0C 0120a0e3
    add      r1, sp, #8               @ 0203BA10 08108de2
    str      r2, [sp, #4]             @ 0203BA14 04208de5
    mov      r0, r4                   @ 0203BA18 0400a0e1
    ldm      r1, {r1, r2}             @ 0203BA1C 060091e8
    bl       sub_0203BA2C             @ 0203BA20 010000eb
    add      sp, sp, #0x10            @ 0203BA24 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0203BA28 f880bde8

@ ======================================================================
@ sub_0203BA2C  [arm]  addr=0x0203BA2C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 16 known site(s)
@ ======================================================================
sub_0203BA2C:
    .arm
    push     {r0, r1, r2, r3}         @ 0203BA2C 0f002de9

@ ======================================================================
@ sub_0203BA30  [arm]  addr=0x0203BA30 size=0xA0  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_02035FB4, sub_02044AEC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203BA30:
    .arm
    push     {r4, r5, r6, lr}         @ 0203BA30 70402de9
    mov      r6, r0                   @ 0203BA34 0060a0e1
    mov      r0, #0x18                @ 0203BA38 1800a0e3
    mov      r5, r3                   @ 0203BA3C 0350a0e1
    ldr      r4, [r6]                 @ 0203BA40 004096e5
    bl       sub_02035FB4             @ 0203BA44 5ae9ffeb
    cmp      r0, #0                   @ 0203BA48 000050e3
    bne      loc_0203BA6C             @ 0203BA4C 0600001a
    ldr      r1, [pc, #0x74]          @ 0203BA50 74109fe5 | string "Out of memory."
    mov      r0, r6                   @ 0203BA54 0600a0e1
    bl       sub_02044AEC             @ 0203BA58 232400eb
    mov      r0, #1                   @ 0203BA5C 0100a0e3
    pop      {r4, r5, r6, lr}         @ 0203BA60 7040bde8
    add      sp, sp, #0x10            @ 0203BA64 10d08de2
    bx       lr                       @ 0203BA68 1eff2fe1
loc_0203BA6C:
    ldr      r1, [sp, #0x14]          @ 0203BA6C 14109de5
    ldr      r2, [sp, #0x18]          @ 0203BA70 18209de5
    str      r1, [r0]                 @ 0203BA74 001080e5
    ldr      r1, [sp, #0x20]          @ 0203BA78 20109de5
    stmib    r0, {r2, r5}             @ 0203BA7C 240080e9
    cmp      r1, #0                   @ 0203BA80 000051e3
    ldrne    r1, [r1, #0x18]          @ 0203BA84 18109115
    ldr      r2, [sp, #0x24]          @ 0203BA88 24209de5
    moveq    r1, #0                   @ 0203BA8C 0010a003
    str      r1, [r0, #0x10]          @ 0203BA90 101080e5
    mov      r1, #0                   @ 0203BA94 0010a0e3
    str      r2, [r0, #0xc]           @ 0203BA98 0c2080e5
    str      r1, [r0, #0x14]          @ 0203BA9C 141080e5
    ldr      r1, [r4, #0x5d8]         @ 0203BAA0 d81594e5
    cmp      r1, #0                   @ 0203BAA4 000051e3
    streq    r0, [r4, #0x5d8]         @ 0203BAA8 d8058405
    ldr      r1, [r4, #0x5dc]         @ 0203BAAC dc1594e5
    cmp      r1, #0                   @ 0203BAB0 000051e3
    strne    r0, [r1, #0x14]          @ 0203BAB4 14008115
    str      r0, [r4, #0x5dc]         @ 0203BAB8 dc0584e5
    mov      r0, #0                   @ 0203BABC 0000a0e3
    pop      {r4, r5, r6, lr}         @ 0203BAC0 7040bde8
    add      sp, sp, #0x10            @ 0203BAC4 10d08de2
    bx       lr                       @ 0203BAC8 1eff2fe1
    .word    0x0214CF08          @ 0203BACC | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203BAD0  [arm]  addr=0x0203BAD0 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_02035FE4, sub_0203BB74
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BAD0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0203BAD0 f8402de9
    mov      r7, r1                   @ 0203BAD4 0170a0e1
    ldr      r1, [r7, #8]             @ 0203BAD8 081097e5
    ldr      r2, [r7, #4]             @ 0203BADC 042097e5
    ldr      r3, [r7]                 @ 0203BAE0 003097e5
    mov      r5, r0                   @ 0203BAE4 0050a0e1
    mov      r4, #0                   @ 0203BAE8 0040a0e3
    blx      r3                       @ 0203BAEC 33ff2fe1
    ldr      r0, [r7, #0xc]           @ 0203BAF0 0c0097e5
    cmp      r0, #2                   @ 0203BAF4 020050e3
    bne      loc_0203BB14             @ 0203BAF8 0500001a
loc_0203BAFC:
    ldr      r0, [r7, #8]             @ 0203BAFC 080097e5
    ldr      r0, [r0, #8]             @ 0203BB00 080090e5
    bl       sub_02035FE4             @ 0203BB04 36e9ffeb
    ldr      r0, [r7, #8]             @ 0203BB08 080097e5
    str      r4, [r0, #8]             @ 0203BB0C 084080e5
    b        loc_0203BCE0             @ 0203BB10 720000ea
loc_0203BB14:
    cmp      r0, #0xb                 @ 0203BB14 0b0050e3
    bne      loc_0203BB20             @ 0203BB18 0000001a
    b        loc_0203BAFC             @ 0203BB1C f6ffffea
loc_0203BB20:
    cmp      r0, #3                   @ 0203BB20 030050e3
    bne      loc_0203BB90             @ 0203BB24 1900001a
    ldr      r6, [r7, #8]             @ 0203BB28 086097e5
    mov      r5, r4                   @ 0203BB2C 0450a0e1
    ldr      r0, [r6, #0x38]          @ 0203BB30 380096e5
    cmp      r0, #0                   @ 0203BB34 000050e3
    ble      sub_0203BB74             @ 0203BB38 0d0000da

@ ======================================================================
@ sub_0203BB3C  [arm]  addr=0x0203BB3C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_0203BB3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BB3C:
    .arm
    ldr      r0, [r6, #0x3c]          @ 0203BB3C 3c0096e5
    ldr      r0, [r0, r5, lsl #2]     @ 0203BB40 050190e7
    bl       sub_02035FE4             @ 0203BB44 26e9ffeb
    ldr      r0, [r6, #0x3c]          @ 0203BB48 3c0096e5
    str      r4, [r0, r5, lsl #2]     @ 0203BB4C 054180e7
    ldr      r0, [r6, #0x40]          @ 0203BB50 400096e5
    ldr      r0, [r0, r5, lsl #2]     @ 0203BB54 050190e7
    bl       sub_02035FE4             @ 0203BB58 21e9ffeb
    ldr      r0, [r6, #0x40]          @ 0203BB5C 400096e5
    str      r4, [r0, r5, lsl #2]     @ 0203BB60 054180e7
    ldr      r0, [r6, #0x38]          @ 0203BB64 380096e5
    add      r5, r5, #1               @ 0203BB68 015085e2
    cmp      r5, r0                   @ 0203BB6C 000055e1
    blt      sub_0203BB3C             @ 0203BB70 f1ffffba

@ ======================================================================
@ sub_0203BB74  [arm]  addr=0x0203BB74 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_0203BC2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BB74:
    .arm
    ldr      r0, [r6, #0x3c]          @ 0203BB74 3c0096e5
    bl       sub_02035FE4             @ 0203BB78 19e9ffeb
    str      r4, [r6, #0x3c]          @ 0203BB7C 3c4086e5
    ldr      r0, [r6, #0x40]          @ 0203BB80 400096e5
    bl       sub_02035FE4             @ 0203BB84 16e9ffeb
    str      r4, [r6, #0x40]          @ 0203BB88 404086e5
    b        loc_0203BCE0             @ 0203BB8C 530000ea
loc_0203BB90:
    cmp      r0, #4                   @ 0203BB90 040050e3
    bne      loc_0203BBAC             @ 0203BB94 0400001a
    ldr      r5, [r7, #8]             @ 0203BB98 085097e5
    ldr      r0, [r5, #0xc]           @ 0203BB9C 0c0095e5
    bl       sub_02035FE4             @ 0203BBA0 0fe9ffeb
    str      r4, [r5, #0xc]           @ 0203BBA4 0c4085e5
    b        loc_0203BCE0             @ 0203BBA8 4c0000ea
loc_0203BBAC:
    cmp      r0, #7                   @ 0203BBAC 070050e3
    bne      loc_0203BBD0             @ 0203BBB0 0600001a
    ldr      r5, [r7, #8]             @ 0203BBB4 085097e5
    ldr      r0, [r5, #0x10]          @ 0203BBB8 100095e5
    cmp      r0, #0                   @ 0203BBBC 000050e3
    beq      loc_0203BCE0             @ 0203BBC0 4600000a
    bl       sub_02035FE4             @ 0203BBC4 06e9ffeb
    str      r4, [r5, #0x10]          @ 0203BBC8 104085e5
    b        loc_0203BCE0             @ 0203BBCC 430000ea
loc_0203BBD0:
    cmp      r0, #8                   @ 0203BBD0 080050e3
    bne      loc_0203BBEC             @ 0203BBD4 0400001a
    ldr      r5, [r7, #8]             @ 0203BBD8 085097e5
    ldr      r0, [r5, #8]             @ 0203BBDC 080095e5
    cmp      r0, #0                   @ 0203BBE0 000050e3
    beq      loc_0203BCE0             @ 0203BBE4 3d00000a
loc_0203BBE8:
    b        loc_0203BCD8             @ 0203BBE8 3a0000ea
loc_0203BBEC:
    cmp      r0, #9                   @ 0203BBEC 090050e3
    bne      loc_0203BC30             @ 0203BBF0 0e00001a
    ldr      r5, [r7, #8]             @ 0203BBF4 085097e5
    mov      r6, r4                   @ 0203BBF8 0460a0e1
    ldr      r0, [r5, #4]             @ 0203BBFC 040095e5
    cmp      r0, #0                   @ 0203BC00 000050e3
    ble      sub_0203BC2C             @ 0203BC04 080000da

@ ======================================================================
@ sub_0203BC08  [arm]  addr=0x0203BC08 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_0203BC08
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BC08:
    .arm
    ldr      r0, [r5, #8]             @ 0203BC08 080095e5
    ldr      r0, [r0, r6, lsl #2]     @ 0203BC0C 060190e7
    bl       sub_02035FE4             @ 0203BC10 f3e8ffeb
    ldr      r0, [r5, #8]             @ 0203BC14 080095e5
    str      r4, [r0, r6, lsl #2]     @ 0203BC18 064180e7
    ldr      r0, [r5, #4]             @ 0203BC1C 040095e5
    add      r6, r6, #1               @ 0203BC20 016086e2
    cmp      r6, r0                   @ 0203BC24 000056e1
    blt      sub_0203BC08             @ 0203BC28 f6ffffba

@ ======================================================================
@ sub_0203BC2C  [arm]  addr=0x0203BC2C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203AD38, sub_0203BCC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BC2C:
    .arm
    b        loc_0203BCD4             @ 0203BC2C 280000ea
loc_0203BC30:
    cmp      r0, #0xc                 @ 0203BC30 0c0050e3
    bne      loc_0203BC50             @ 0203BC34 0500001a
    ldr      r1, [r7, #8]             @ 0203BC38 081097e5
    mov      r0, r5                   @ 0203BC3C 0500a0e1
    ldr      r1, [r1]                 @ 0203BC40 001091e5
    mov      r2, r4                   @ 0203BC44 0420a0e1
    bl       sub_0203AD38             @ 0203BC48 3afcffeb
    b        loc_0203BCE0             @ 0203BC4C 230000ea
loc_0203BC50:
    cmp      r0, #0xd                 @ 0203BC50 0d0050e3
    bne      loc_0203BC6C             @ 0203BC54 0400001a
    ldr      r5, [r7, #8]             @ 0203BC58 085097e5
    ldr      r0, [r5, #8]             @ 0203BC5C 080095e5
    cmp      r0, #0                   @ 0203BC60 000050e3
    beq      loc_0203BCE0             @ 0203BC64 1d00000a
    b        loc_0203BBE8             @ 0203BC68 deffffea
loc_0203BC6C:
    cmp      r0, #0xe                 @ 0203BC6C 0e0050e3
    bne      loc_0203BCE0             @ 0203BC70 1a00001a
    ldr      r5, [r7, #8]             @ 0203BC74 085097e5
    ldr      r0, [r5, #0xc]           @ 0203BC78 0c0095e5
    cmp      r0, #0                   @ 0203BC7C 000050e3
    beq      loc_0203BCE0             @ 0203BC80 1600000a
    cmp      r0, #0                   @ 0203BC84 000050e3
    mov      r6, r4                   @ 0203BC88 0460a0e1
    ble      sub_0203BCC8             @ 0203BC8C 0d0000da

@ ======================================================================
@ sub_0203BC90  [arm]  addr=0x0203BC90 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_0203BC90
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BC90:
    .arm
    ldr      r0, [r5, #4]             @ 0203BC90 040095e5
    ldr      r0, [r0, r6, lsl #2]     @ 0203BC94 060190e7
    bl       sub_02035FE4             @ 0203BC98 d1e8ffeb
    ldr      r0, [r5, #4]             @ 0203BC9C 040095e5
    str      r4, [r0, r6, lsl #2]     @ 0203BCA0 064180e7
    ldr      r0, [r5, #8]             @ 0203BCA4 080095e5
    ldr      r0, [r0, r6, lsl #2]     @ 0203BCA8 060190e7
    bl       sub_02035FE4             @ 0203BCAC cce8ffeb
    ldr      r0, [r5, #8]             @ 0203BCB0 080095e5
    str      r4, [r0, r6, lsl #2]     @ 0203BCB4 064180e7
    ldr      r0, [r5, #0xc]           @ 0203BCB8 0c0095e5
    add      r6, r6, #1               @ 0203BCBC 016086e2
    cmp      r6, r0                   @ 0203BCC0 000056e1
    blt      sub_0203BC90             @ 0203BCC4 f1ffffba

@ ======================================================================
@ sub_0203BCC8  [arm]  addr=0x0203BCC8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BCC8:
    .arm
    ldr      r0, [r5, #4]             @ 0203BCC8 040095e5
    bl       sub_02035FE4             @ 0203BCCC c4e8ffeb
    str      r4, [r5, #4]             @ 0203BCD0 044085e5
loc_0203BCD4:
    ldr      r0, [r5, #8]             @ 0203BCD4 080095e5
loc_0203BCD8:
    bl       sub_02035FE4             @ 0203BCD8 c1e8ffeb
    str      r4, [r5, #8]             @ 0203BCDC 084085e5
loc_0203BCE0:
    ldr      r0, [r7, #8]             @ 0203BCE0 080097e5
    bl       sub_02035FE4             @ 0203BCE4 bee8ffeb
    mov      r0, r7                   @ 0203BCE8 0700a0e1
    str      r4, [r7, #8]             @ 0203BCEC 084087e5
    bl       sub_02035FE4             @ 0203BCF0 bbe8ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 0203BCF4 f880bde8

@ ======================================================================
@ sub_0203BCF8  [arm]  addr=0x0203BCF8 size=0xEC  category=unknown
@   - Contains a loop
@   - Calls: sub_0203BAD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BCF8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0203BCF8 f0472de9
    mov      sl, r0                   @ 0203BCFC 00a0a0e1
    movs     sb, r1                   @ 0203BD00 0190b0e1
    ldr      r4, [sl]                 @ 0203BD04 00409ae5
    beq      loc_0203BD98             @ 0203BD08 2200000a
    ldr      r5, [r4, #0x5d8]         @ 0203BD0C d85594e5
    ldr      r6, [r4, #0x5dc]         @ 0203BD10 dc6594e5
    mov      r7, #0                   @ 0203BD14 0070a0e3
    str      r7, [r4, #0x5d8]         @ 0203BD18 d87584e5
    mov      r1, r5                   @ 0203BD1C 0510a0e1
    str      r7, [r4, #0x5dc]         @ 0203BD20 dc7584e5
    cmp      r5, #0                   @ 0203BD24 000055e3
    beq      loc_0203BD78             @ 0203BD28 1200000a
loc_0203BD2C:
    ldr      r0, [r1, #0x10]          @ 0203BD2C 100091e5
    ldr      r8, [r1, #0x14]          @ 0203BD30 148091e5
    cmp      r0, sb                   @ 0203BD34 090050e1
    beq      loc_0203BD48             @ 0203BD38 0200000a
    ldr      r0, [r1, #0xc]           @ 0203BD3C 0c0091e5
    cmp      r0, #1                   @ 0203BD40 010050e3
    bne      loc_0203BD68             @ 0203BD44 0700001a
loc_0203BD48:
    mov      r0, sl                   @ 0203BD48 0a00a0e1
    cmp      r7, #0                   @ 0203BD4C 000057e3
    strne    r8, [r7, #0x14]          @ 0203BD50 14808715
    moveq    r5, r8                   @ 0203BD54 0850a001
    cmp      r6, r1                   @ 0203BD58 010056e1
    moveq    r6, r7                   @ 0203BD5C 0760a001
    bl       sub_0203BAD0             @ 0203BD60 5affffeb
    b        loc_0203BD6C             @ 0203BD64 000000ea
loc_0203BD68:
    mov      r7, r1                   @ 0203BD68 0170a0e1
loc_0203BD6C:
    mov      r1, r8                   @ 0203BD6C 0810a0e1
    cmp      r8, #0                   @ 0203BD70 000058e3
    bne      loc_0203BD2C             @ 0203BD74 ecffff1a
loc_0203BD78:
    ldr      r0, [r4, #0x5d8]         @ 0203BD78 d80594e5
    cmp      r0, #0                   @ 0203BD7C 000050e3
    ldrne    r0, [r4, #0x5dc]         @ 0203BD80 dc059415
    strne    r5, [r0, #0x14]          @ 0203BD84 14508015
    streq    r5, [r4, #0x5d8]         @ 0203BD88 d8558405
    str      r6, [r4, #0x5dc]         @ 0203BD8C dc6584e5
    mov      r0, #0                   @ 0203BD90 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203BD94 f087bde8
loc_0203BD98:
    ldr      r1, [r4, #0x5d8]         @ 0203BD98 d81594e5
    cmp      r1, #0                   @ 0203BD9C 000051e3
    beq      loc_0203BDDC             @ 0203BDA0 0d00000a
    mov      r5, #0                   @ 0203BDA4 0050a0e3
loc_0203BDA8:
    str      r5, [r4, #0x5d8]         @ 0203BDA8 d85584e5
    str      r5, [r4, #0x5dc]         @ 0203BDAC dc5584e5
    cmp      r1, #0                   @ 0203BDB0 000051e3
    beq      loc_0203BDD0             @ 0203BDB4 0500000a
loc_0203BDB8:
    ldr      r6, [r1, #0x14]          @ 0203BDB8 146091e5
    mov      r0, sl                   @ 0203BDBC 0a00a0e1
    bl       sub_0203BAD0             @ 0203BDC0 42ffffeb
    mov      r1, r6                   @ 0203BDC4 0610a0e1
    cmp      r6, #0                   @ 0203BDC8 000056e3
    bne      loc_0203BDB8             @ 0203BDCC f9ffff1a
loc_0203BDD0:
    ldr      r1, [r4, #0x5d8]         @ 0203BDD0 d81594e5
    cmp      r1, #0                   @ 0203BDD4 000051e3
    bne      loc_0203BDA8             @ 0203BDD8 f2ffff1a
loc_0203BDDC:
    mov      r0, #0                   @ 0203BDDC 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203BDE0 f087bde8

@ ======================================================================
@ sub_0203BDE4  [arm]  addr=0x0203BDE4 size=0x24  category=unknown
@   - References strings: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmn"
@   - Calls: sub_0203BE38
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BDE4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0203BDE4 f8432de9
    mov      r8, r1                   @ 0203BDE8 0180a0e1
    mov      sb, r0                   @ 0203BDEC 0090a0e1
    cmp      r8, #0                   @ 0203BDF0 000058e3
    mov      r7, #0                   @ 0203BDF4 0070a0e3
    ble      sub_0203BE38             @ 0203BDF8 0e0000da
    ldr      r6, [pc, #0x40]          @ 0203BDFC 40609fe5 | string "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuv"
    ldr      r5, [pc, #0x40]          @ 0203BE00 40509fe5
    mov      r4, #0x3e                @ 0203BE04 3e40a0e3

@ ======================================================================
@ sub_0203BE08  [arm]  addr=0x0203BE08 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201E910, sub_0203BE08
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BE08:
    .arm
    bl       sub_0201E910             @ 0203BE08 c08affeb
    umull    r1, r2, r0, r5           @ 0203BE0C 901582e0
    sub      r1, r0, r2               @ 0203BE10 021040e0
    add      r2, r2, r1, lsr #1       @ 0203BE14 a12082e0
    lsr      r2, r2, #5               @ 0203BE18 a222a0e1
    umull    r1, r2, r4, r2           @ 0203BE1C 941282e0
    sub      r2, r0, r1               @ 0203BE20 012040e0
    ldrsb    r0, [r6, r2]             @ 0203BE24 d20096e1
    strb     r0, [sb, r7]             @ 0203BE28 0700c9e7
    add      r7, r7, #1               @ 0203BE2C 017087e2
    cmp      r7, r8                   @ 0203BE30 080057e1
    blt      sub_0203BE08             @ 0203BE34 f3ffffba

@ ======================================================================
@ sub_0203BE38  [arm]  addr=0x0203BE38 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203BE38:
    .arm
    mov      r0, #0                   @ 0203BE38 0000a0e3
    strb     r0, [sb, r7]             @ 0203BE3C 0700c9e7
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203BE40 f883bde8
    .word    0x0214CF58          @ 0203BE44 | ptr to string "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuv"
    .word    0x08421085          @ 0203BE48

@ ======================================================================
@ wifi_net_0203BE4C  [arm]  addr=0x0203BE4C size=0x9C  category=wifi_net
@   - References strings: "gamespygp" | "Initializing UDP Layer\n" | "Port %d failed, trying next port\n"
@   - Calls: memcpy_0201EADC, wifi_net_02036DD0, sub_02035E3C, wifi_net_02036DE0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0203BE4C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203BE4C f84f2de9
    sub      sp, sp, #0x28            @ 0203BE50 28d04de2
    mov      sl, r0                   @ 0203BE54 00a0a0e1
    ldr      r8, [sl]                 @ 0203BE58 00809ae5
    str      r1, [sp, #0x1c]          @ 0203BE5C 1c108de5
    ldr      r1, [pc, #0x388]         @ 0203BE60 88139fe5 | string "gamespygp"
    add      r0, r8, #0x220           @ 0203BE64 220e88e2
    mov      r2, #0x10                @ 0203BE68 1020a0e3
    mov      r4, #0                   @ 0203BE6C 0040a0e3
    mov      r7, #1                   @ 0203BE70 0170a0e3
    bl       memcpy_0201EADC          @ 0203BE74 188bffeb
    bl       wifi_net_02036DD0        @ 0203BE78 d4ebffeb
    cmp      r0, #0                   @ 0203BE7C 000050e3
    mov      r2, #8                   @ 0203BE80 0820a0e3
    bne      loc_0203BFB0             @ 0203BE84 4900001a
    ldr      r3, [pc, #0x364]         @ 0203BE88 64339fe5 | string "Initializing UDP Layer\n"
    mov      r1, r4                   @ 0203BE8C 0410a0e1
    mov      r0, r7                   @ 0203BE90 0700a0e1
    ldr      sb, [pc, #0x35c]         @ 0203BE94 5c939fe5
    bl       sub_02035E3C             @ 0203BE98 e7e7ffeb
    str      r4, [sp]                 @ 0203BE9C 00408de5
    str      r4, [sp, #4]             @ 0203BEA0 04408de5
    str      r4, [sp, #8]             @ 0203BEA4 08408de5
    str      r4, [sp, #0xc]           @ 0203BEA8 0c408de5
    str      r4, [sp, #0x10]          @ 0203BEAC 10408de5
    str      r4, [sp, #0x14]          @ 0203BEB0 14408de5
    mov      r0, sb                   @ 0203BEB4 0900a0e1
    mov      r1, r4                   @ 0203BEB8 0410a0e1
    mov      r2, r4                   @ 0203BEBC 0420a0e1
    mov      r3, r4                   @ 0203BEC0 0430a0e1
    str      r4, [sp, #0x18]          @ 0203BEC4 18408de5
    bl       wifi_net_02036DE0        @ 0203BEC8 c4ebffeb
    cmp      r0, #0                   @ 0203BECC 000050e3
    beq      loc_0203BF9C             @ 0203BED0 3100000a
    mov      r6, r4                   @ 0203BED4 0460a0e1
    add      r4, sb, #0x64            @ 0203BED8 644089e2
    mov      r5, #0x10                @ 0203BEDC 1050a0e3
    ldr      fp, [pc, #0x314]         @ 0203BEE0 14b39fe5 | string "Port %d failed, trying next port\n"
    b        loc_0203BF3C             @ 0203BEE4 140000ea

@ ======================================================================
@ wifi_net_0203BEE8  [arm]  addr=0x0203BEE8 size=0x350  category=wifi_net
@   - References strings: "Tryed all 100 ports after default port, " | "There was error starting the UDP layer." | "UDP Layer already initialized, using exi"
@   - Calls: sub_02035E3C, wifi_net_02036DE0, wifi_net_0203BEE8, sub_02044AC8, sub_0203B9A8, wifi_net_02037510, wifi_net_0203754C, sub_02035304 ...
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0203BEE8:
    .arm
    mov      r0, r7                   @ 0203BEE8 0700a0e1
    mov      r1, r6                   @ 0203BEEC 0610a0e1
    mov      r2, r5                   @ 0203BEF0 0520a0e1
    mov      r3, fp                   @ 0203BEF4 0b30a0e1
    str      sb, [sp]                 @ 0203BEF8 00908de5
    bl       sub_02035E3C             @ 0203BEFC cee7ffeb
    str      r6, [sp]                 @ 0203BF00 00608de5
    str      r6, [sp, #4]             @ 0203BF04 04608de5
    str      r6, [sp, #8]             @ 0203BF08 08608de5
    add      r0, sb, #1               @ 0203BF0C 010089e2
    lsl      r0, r0, #0x10            @ 0203BF10 0008a0e1
    lsr      sb, r0, #0x10            @ 0203BF14 2098a0e1
    str      r6, [sp, #0xc]           @ 0203BF18 0c608de5
    str      r6, [sp, #0x10]          @ 0203BF1C 10608de5
    str      r6, [sp, #0x14]          @ 0203BF20 14608de5
    str      r6, [sp, #0x18]          @ 0203BF24 18608de5
    mov      r0, sb                   @ 0203BF28 0900a0e1
    mov      r1, r6                   @ 0203BF2C 0610a0e1
    mov      r2, r6                   @ 0203BF30 0620a0e1
    mov      r3, r6                   @ 0203BF34 0630a0e1
    bl       wifi_net_02036DE0        @ 0203BF38 a8ebffeb
loc_0203BF3C:
    cmp      r0, #0                   @ 0203BF3C 000050e3
    beq      loc_0203BF4C             @ 0203BF40 0100000a
    cmp      sb, r4                   @ 0203BF44 040059e1
    blo      wifi_net_0203BEE8        @ 0203BF48 e6ffff3a
loc_0203BF4C:
    cmp      r0, #0                   @ 0203BF4C 000050e3
    mov      r4, #3                   @ 0203BF50 0340a0e3
    mov      r5, #1                   @ 0203BF54 0150a0e3
    beq      loc_0203BF9C             @ 0203BF58 0f00000a
    ldr      r3, [pc, #0x29c]         @ 0203BF5C 9c329fe5 | string "Tryed all 100 ports after default port, giving u"
    mov      r0, r5                   @ 0203BF60 0500a0e1
    mov      r2, r5                   @ 0203BF64 0520a0e1
    mov      r1, #0                   @ 0203BF68 0010a0e3
    bl       sub_02035E3C             @ 0203BF6C b2e7ffeb
    ldr      r2, [pc, #0x28c]         @ 0203BF70 8c229fe5 | string "There was error starting the UDP layer."
    mov      r0, sl                   @ 0203BF74 0a00a0e1
    mov      r1, #8                   @ 0203BF78 0810a0e3
    bl       sub_02044AC8             @ 0203BF7C d12200eb
    mov      r0, sl                   @ 0203BF80 0a00a0e1
    mov      r1, r4                   @ 0203BF84 0410a0e1
    mov      r2, r5                   @ 0203BF88 0520a0e1
    bl       sub_0203B9A8             @ 0203BF8C 85feffeb
    add      sp, sp, #0x28            @ 0203BF90 28d08de2
    mov      r0, r4                   @ 0203BF94 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203BF98 f88fbde8
loc_0203BF9C:
    ldr      r0, [r8, #0x10c]         @ 0203BF9C 0c0198e5
    cmp      r0, #0                   @ 0203BFA0 000050e3
    addeq    r0, r8, #0x200           @ 0203BFA4 020c8802
    strheq   sb, [r0, #0x30]          @ 0203BFA8 b093c001
    b        loc_0203BFCC             @ 0203BFAC 060000ea
loc_0203BFB0:
    ldr      r3, [pc, #0x250]         @ 0203BFB0 50329fe5 | string "UDP Layer already initialized, using existing po"
    mov      r0, r7                   @ 0203BFB4 0700a0e1
    mov      r1, r4                   @ 0203BFB8 0410a0e1
    bl       sub_02035E3C             @ 0203BFBC 9ee7ffeb
    bl       wifi_net_02037510        @ 0203BFC0 52edffeb
    add      r1, r8, #0x200           @ 0203BFC4 021c88e2
    strh     r0, [r1, #0x30]          @ 0203BFC8 b003c1e1
loc_0203BFCC:
    ldr      r0, [pc, #0x238]         @ 0203BFCC 38029fe5 | func pointer
    ldr      r1, [pc, #0x238]         @ 0203BFD0 38129fe5 | ptr 0x020413AC
    str      r0, [sp]                 @ 0203BFD4 00008de5
    ldr      r0, [pc, #0x234]         @ 0203BFD8 34029fe5 | func pointer
    str      r1, [sp, #4]             @ 0203BFDC 04108de5
    str      r0, [sp, #8]             @ 0203BFE0 08008de5
    mov      r4, #0                   @ 0203BFE4 0040a0e3
    add      r0, r8, #0x220           @ 0203BFE8 220e88e2
    ldr      r3, [pc, #0x224]         @ 0203BFEC 24329fe5 | func pointer
    mov      r2, r4                   @ 0203BFF0 0420a0e1
    mov      r1, r0                   @ 0203BFF4 0010a0e1
    str      sl, [sp, #0xc]           @ 0203BFF8 0ca08de5
    mov      sb, #1                   @ 0203BFFC 0190a0e3
    bl       wifi_net_0203754C        @ 0203C000 51edffeb
    cmp      r0, #0                   @ 0203C004 000050e3
    beq      loc_0203C03C             @ 0203C008 0b00000a
    ldr      r2, [pc, #0x208]         @ 0203C00C 08229fe5 | string "There was an error starting the UDP Layer."
    mov      r0, sl                   @ 0203C010 0a00a0e1
    mov      r1, #8                   @ 0203C014 0810a0e3
    bl       sub_02044AC8             @ 0203C018 aa2200eb
    mov      r4, #3                   @ 0203C01C 0340a0e3
    mov      r0, sl                   @ 0203C020 0a00a0e1
    mov      r1, r4                   @ 0203C024 0410a0e1
    mov      r2, sb                   @ 0203C028 0920a0e1
    bl       sub_0203B9A8             @ 0203C02C 5dfeffeb
    add      sp, sp, #0x28            @ 0203C030 28d08de2
    mov      r0, r4                   @ 0203C034 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C038 f88fbde8
loc_0203C03C:
    ldr      r0, [r8, #0x10c]         @ 0203C03C 0c0198e5
    mov      r5, #2                   @ 0203C040 0250a0e3
    cmp      r0, #0                   @ 0203C044 000050e3
    addne    r0, r8, #0x200           @ 0203C048 020c8812
    strhne   r4, [r0, #0x30]          @ 0203C04C b043c011
    mov      r0, r5                   @ 0203C050 0500a0e1
    mov      r1, sb                   @ 0203C054 0910a0e1
    mov      r2, r4                   @ 0203C058 0420a0e1
    bl       sub_02035304             @ 0203C05C a8e4ffeb
    sub      r1, r4, #1               @ 0203C060 011044e2
    str      r0, [r8, #0x1f0]         @ 0203C064 f00188e5
    cmp      r0, r1                   @ 0203C068 010050e1
    bne      loc_0203C0A0             @ 0203C06C 0b00001a
    ldr      r2, [pc, #0x1a8]         @ 0203C070 a8219fe5 | string "There was an error creating a socket."
    mov      r0, sl                   @ 0203C074 0a00a0e1
    mov      r1, #5                   @ 0203C078 0510a0e3
    bl       sub_02044AC8             @ 0203C07C 912200eb
    mov      r4, #3                   @ 0203C080 0340a0e3
    mov      r0, sl                   @ 0203C084 0a00a0e1
    mov      r1, r4                   @ 0203C088 0410a0e1
    mov      r2, sb                   @ 0203C08C 0920a0e1
    bl       sub_0203B9A8             @ 0203C090 44feffeb
    add      sp, sp, #0x28            @ 0203C094 28d08de2
    mov      r0, r4                   @ 0203C098 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C09C f88fbde8
loc_0203C0A0:
    mov      r1, r4                   @ 0203C0A0 0410a0e1
    mov      r6, #3                   @ 0203C0A4 0360a0e3
    bl       sub_020355CC             @ 0203C0A8 47e5ffeb
    cmp      r0, #0                   @ 0203C0AC 000050e3
    bne      loc_0203C0E4             @ 0203C0B0 0b00001a
    ldr      r2, [pc, #0x168]         @ 0203C0B4 68219fe5 | string "There was an error making a socket non-blocking."
    mov      r0, sl                   @ 0203C0B8 0a00a0e1
    mov      r1, #5                   @ 0203C0BC 0510a0e3
    bl       sub_02044AC8             @ 0203C0C0 802200eb
    mov      r4, r6                   @ 0203C0C4 0640a0e1
    mov      r0, sl                   @ 0203C0C8 0a00a0e1
    mov      r1, r4                   @ 0203C0CC 0410a0e1
    mov      r2, sb                   @ 0203C0D0 0920a0e1
    bl       sub_0203B9A8             @ 0203C0D4 33feffeb
    add      sp, sp, #0x28            @ 0203C0D8 28d08de2
    mov      r0, r4                   @ 0203C0DC 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C0E0 f88fbde8
loc_0203C0E4:
    ldr      r7, [pc, #0x13c]         @ 0203C0E4 3c719fe5 | string "gpcm.gs.nintendowifi.net"
    add      r1, sp, #0x20            @ 0203C0E8 20108de2
    str      r4, [r1]                 @ 0203C0EC 004081e5
    strb     r5, [sp, #0x21]          @ 0203C0F0 2150cde5
    mov      r0, r7                   @ 0203C0F4 0700a0e1
    str      r4, [r1, #4]             @ 0203C0F8 044081e5
    mov      r5, #8                   @ 0203C0FC 0850a0e3
    bl       sub_020354B4             @ 0203C100 ebe4ffeb
    sub      r1, r4, #1               @ 0203C104 011044e2
    cmp      r0, r1                   @ 0203C108 010050e1
    mov      r0, r7                   @ 0203C10C 0700a0e1
    bne      loc_0203C15C             @ 0203C110 1100001a
    bl       sub_02073814             @ 0203C114 bedd00eb
    cmp      r0, #0                   @ 0203C118 000050e3
    bne      loc_0203C14C             @ 0203C11C 0a00001a
    ldr      r2, [pc, #0x104]         @ 0203C120 04219fe5 | string "Could not resolve connection mananger host name."
    mov      r0, sl                   @ 0203C124 0a00a0e1
    mov      r1, #5                   @ 0203C128 0510a0e3
    bl       sub_02044AC8             @ 0203C12C 652200eb
    mov      r0, sl                   @ 0203C130 0a00a0e1
    mov      r1, r6                   @ 0203C134 0610a0e1
    mov      r2, sb                   @ 0203C138 0920a0e1
    bl       sub_0203B9A8             @ 0203C13C 19feffeb
    add      sp, sp, #0x28            @ 0203C140 28d08de2
    mov      r0, r6                   @ 0203C144 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C148 f88fbde8
loc_0203C14C:
    ldr      r0, [r0, #0xc]           @ 0203C14C 0c0090e5
    ldr      r0, [r0]                 @ 0203C150 000090e5
    ldr      r0, [r0]                 @ 0203C154 000090e5
    b        loc_0203C160             @ 0203C158 000000ea
loc_0203C15C:
    bl       sub_020354B4             @ 0203C15C d4e4ffeb
loc_0203C160:
    str      r0, [sp, #0x24]          @ 0203C160 24008de5
    ldr      r0, [pc, #0xc4]          @ 0203C164 c4009fe5
    add      r1, sp, #0x20            @ 0203C168 20108de2
    strh     r0, [sp, #0x22]          @ 0203C16C b202cde1
    ldr      r0, [r8, #0x1f0]         @ 0203C170 f00198e5
    mov      r2, r5                   @ 0203C174 0520a0e1
    bl       sub_02035398             @ 0203C178 86e4ffeb
    sub      r1, r5, #9               @ 0203C17C 091045e2
    cmp      r0, r1                   @ 0203C180 010050e1
    bne      loc_0203C1D8             @ 0203C184 1300001a
    ldr      r0, [r8, #0x1f0]         @ 0203C188 f00198e5
    bl       thunk_020354D0           @ 0203C18C cfe4ffeb
    sub      r1, r5, #0xe             @ 0203C190 0e1045e2
    cmp      r0, r1                   @ 0203C194 010050e1
    subne    r1, r5, #0x22            @ 0203C198 22104512
    cmpne    r0, r1                   @ 0203C19C 01005011
    subne    r1, r5, #0x54            @ 0203C1A0 54104512
    cmpne    r0, r1                   @ 0203C1A4 01005011
    beq      loc_0203C1D8             @ 0203C1A8 0a00000a
    ldr      r2, [pc, #0x80]          @ 0203C1AC 80209fe5 | string "There was an error connecting a socket."
    mov      r0, sl                   @ 0203C1B0 0a00a0e1
    mov      r1, #5                   @ 0203C1B4 0510a0e3
    bl       sub_02044AC8             @ 0203C1B8 422200eb
    mov      r0, sl                   @ 0203C1BC 0a00a0e1
    mov      r1, r6                   @ 0203C1C0 0610a0e1
    mov      r2, #1                   @ 0203C1C4 0120a0e3
    bl       sub_0203B9A8             @ 0203C1C8 f6fdffeb
    add      sp, sp, #0x28            @ 0203C1CC 28d08de2
    mov      r0, r6                   @ 0203C1D0 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C1D4 f88fbde8
loc_0203C1D8:
    ldr      r0, [sp, #0x1c]          @ 0203C1D8 1c009de5
    str      sb, [r0, #0x14]          @ 0203C1DC 149080e5
    str      sb, [r8, #0x1f4]         @ 0203C1E0 f49188e5
    mov      r0, #0                   @ 0203C1E4 0000a0e3
    add      sp, sp, #0x28            @ 0203C1E8 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203C1EC f88fbde8
    .word    0x0214CF98          @ 0203C1F0 | ptr to string "gamespygp"
    .word    0x0214CFA4          @ 0203C1F4 | ptr to string "Initializing UDP Layer\n"
    .word    0x00001964          @ 0203C1F8
    .word    0x0214CFBC          @ 0203C1FC | ptr to string "Port %d failed, trying next port\n"
    .word    0x0214CFE0          @ 0203C200 | ptr to string "Tryed all 100 ports after default port, giving u"
    .word    0x0214D014          @ 0203C204 | ptr to string "There was error starting the UDP layer."
    .word    0x0214D03C          @ 0203C208 | ptr to string "UDP Layer already initialized, using existing po"
    .word    0x02041120          @ 0203C20C | func pointer -> format_02041120
    .word    0x020413AC          @ 0203C210
    .word    0x02041188          @ 0203C214 | func pointer -> format_02041188
    .word    0x020412E4          @ 0203C218 | func pointer -> format_020412E4
    .word    0x0214D074          @ 0203C21C | ptr to string "There was an error starting the UDP Layer."
    .word    0x0214D0A0          @ 0203C220 | ptr to string "There was an error creating a socket."
    .word    0x0214D0C8          @ 0203C224 | ptr to string "There was an error making a socket non-blocking."
    .word    0x0214CF18          @ 0203C228 | ptr to string "gpcm.gs.nintendowifi.net"
    .word    0x0214D0FC          @ 0203C22C | ptr to string "Could not resolve connection mananger host name."
    .word    0x0000CC74          @ 0203C230
    .word    0x0214D130          @ 0203C234 | ptr to string "There was an error connecting a socket."

@ ======================================================================
@ sub_0203C238  [arm]  addr=0x0203C238 size=0x20C  category=unknown
@   - References strings: "Invalid connection." | "Out of memory."
@   - Calls: sub_020387E0, sub_02044AEC, sub_020446D4, sub_0203586C, sub_02035FB4, sub_0201C62C, sub_0203FC40, wifi_net_0203BE4C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203C238:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0203C238 f0472de9
    sub      sp, sp, #0x10            @ 0203C23C 10d04de2
    mov      r4, r0                   @ 0203C240 0040a0e1
    ldr      r7, [r4]                 @ 0203C244 007094e5
    mov      sl, r1                   @ 0203C248 01a0a0e1
    ldr      r1, [r7, #0x1f4]         @ 0203C24C f41197e5
    mov      sb, r2                   @ 0203C250 0290a0e1
    mov      r8, r3                   @ 0203C254 0380a0e1
    cmp      r1, #4                   @ 0203C258 040051e3
    bne      loc_0203C270             @ 0203C25C 0300001a
    bl       sub_020387E0             @ 0203C260 5ef1ffeb
    cmp      r0, #0                   @ 0203C264 000050e3
    addne    sp, sp, #0x10            @ 0203C268 10d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C26C f087bd18
loc_0203C270:
    ldr      r0, [r7, #0x1f4]         @ 0203C270 f40197e5
    cmp      r0, #0                   @ 0203C274 000050e3
    beq      loc_0203C294             @ 0203C278 0500000a
    ldr      r1, [pc, #0x1b8]         @ 0203C27C b8119fe5 | string "Invalid connection."
    mov      r0, r4                   @ 0203C280 0400a0e1
    bl       sub_02044AEC             @ 0203C284 182200eb
    add      sp, sp, #0x10            @ 0203C288 10d08de2
    mov      r0, #2                   @ 0203C28C 0200a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C290 f087bde8
loc_0203C294:
    mov      r5, #0x1f                @ 0203C294 1f50a0e3
    mov      r6, #1                   @ 0203C298 0160a0e3
    mov      r1, sl                   @ 0203C29C 0a10a0e1
    mov      r2, r5                   @ 0203C2A0 0520a0e1
    add      r0, r7, #0x110           @ 0203C2A4 110e87e2
    str      r6, [r7, #0x10c]         @ 0203C2A8 0c6187e5
    bl       sub_020446D4             @ 0203C2AC 082100eb
    add      r0, r7, #0x2f            @ 0203C2B0 2f0087e2
    mov      r1, sb                   @ 0203C2B4 0910a0e1
    add      r0, r0, #0x100           @ 0203C2B8 010c80e2
    mov      r2, #0x15                @ 0203C2BC 1520a0e3
    bl       sub_020446D4             @ 0203C2C0 032100eb
    mov      r1, r8                   @ 0203C2C4 0810a0e1
    add      r0, r7, #0x144           @ 0203C2C8 510f87e2
    mov      r2, #0x33                @ 0203C2CC 3320a0e3
    bl       sub_020446D4             @ 0203C2D0 ff2000eb
    add      r0, r7, #0x77            @ 0203C2D4 770087e2
    ldr      r1, [sp, #0x30]          @ 0203C2D8 30109de5
    add      r0, r0, #0x100           @ 0203C2DC 010c80e2
    mov      r2, r5                   @ 0203C2E0 0520a0e1
    bl       sub_020446D4             @ 0203C2E4 fa2000eb
    add      r0, r7, #0x144           @ 0203C2E8 510f87e2
    bl       sub_0203586C             @ 0203C2EC 5ee5ffeb
    mov      r7, #0x308               @ 0203C2F0 c27fa0e3
    mov      r0, r7                   @ 0203C2F4 0700a0e1
    bl       sub_02035FB4             @ 0203C2F8 2de7ffeb
    movs     r5, r0                   @ 0203C2FC 0050b0e1
    bne      loc_0203C31C             @ 0203C300 0500001a
    ldr      r1, [pc, #0x134]         @ 0203C304 34119fe5 | string "Out of memory."
    mov      r0, r4                   @ 0203C308 0400a0e1
    bl       sub_02044AEC             @ 0203C30C f62100eb
    add      sp, sp, #0x10            @ 0203C310 10d08de2
    mov      r0, r6                   @ 0203C314 0600a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C318 f087bde8
loc_0203C31C:
    mov      r2, r7                   @ 0203C31C 0720a0e1
    mov      r1, #0                   @ 0203C320 0010a0e3
    bl       sub_0201C62C             @ 0203C324 c080ffeb
    ldr      r0, [sp, #0x44]          @ 0203C328 44009de5
    ldr      r1, [sp, #0x34]          @ 0203C32C 34109de5
    str      r0, [r5, #0x304]         @ 0203C330 040385e5
    ldrsb    r0, [r1]                 @ 0203C334 d000d1e1
    cmp      r0, #0                   @ 0203C338 000050e3
    ldrne    r0, [sp, #0x38]          @ 0203C33C 38009d15
    ldrsbne  r0, [r0]                 @ 0203C340 d000d011
    cmpne    r0, #0                   @ 0203C344 00005013
    beq      loc_0203C370             @ 0203C348 0800000a
    mov      r6, #0x100               @ 0203C34C 016ca0e3
    mov      r2, r6                   @ 0203C350 0620a0e1
    add      r0, r5, #0xc2            @ 0203C354 c20085e2
    bl       sub_020446D4             @ 0203C358 dd2000eb
    add      r0, r5, #0xc2            @ 0203C35C c20085e2
    ldr      r1, [sp, #0x38]          @ 0203C360 38109de5
    mov      r2, r6                   @ 0203C364 0620a0e1
    add      r0, r0, #0x100           @ 0203C368 010c80e2
    bl       sub_020446D4             @ 0203C36C d82000eb
loc_0203C370:
    ldr      r1, [sp, #0x3c]          @ 0203C370 3c109de5
    cmp      r1, #0                   @ 0203C374 000051e3
    beq      loc_0203C38C             @ 0203C378 0300000a
    add      r0, r5, #0xc2            @ 0203C37C c20085e2
    add      r0, r0, #0x200           @ 0203C380 020c80e2
    mov      r2, #0x41                @ 0203C384 4120a0e3
    bl       sub_020446D4             @ 0203C388 d12000eb
loc_0203C38C:
    ldr      r1, [sp, #0x48]          @ 0203C38C 48109de5
    ldr      r0, [sp, #0x4c]          @ 0203C390 4c009de5
    str      r1, [sp]                 @ 0203C394 00108de5
    mov      r6, #0                   @ 0203C398 0060a0e3
    str      r0, [sp, #4]             @ 0203C39C 04008de5
    ldr      r7, [sp, #0x50]          @ 0203C3A0 50709de5
    add      r3, sp, #0xc             @ 0203C3A4 0c308de2
    mov      r0, r4                   @ 0203C3A8 0400a0e1
    mov      r1, r6                   @ 0203C3AC 0610a0e1
    mov      r2, r5                   @ 0203C3B0 0520a0e1
    str      r7, [sp, #8]             @ 0203C3B4 08708de5
    bl       sub_0203FC40             @ 0203C3B8 200e00eb
    cmp      r0, #0                   @ 0203C3BC 000050e3
    addne    sp, sp, #0x10            @ 0203C3C0 10d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C3C4 f087bd18
    ldr      r1, [sp, #0xc]           @ 0203C3C8 0c109de5
    mov      r0, r4                   @ 0203C3CC 0400a0e1
    bl       wifi_net_0203BE4C        @ 0203C3D0 9dfeffeb
    movs     r5, r0                   @ 0203C3D4 0050b0e1
    beq      loc_0203C408             @ 0203C3D8 0a00000a
    ldr      r1, [sp, #0xc]           @ 0203C3DC 0c109de5
    mov      r0, r4                   @ 0203C3E0 0400a0e1
    str      r5, [r1, #0x1c]          @ 0203C3E4 1c5081e5
    ldr      r1, [sp, #0xc]           @ 0203C3E8 0c109de5
    bl       sub_0203F8B4             @ 0203C3EC 300d00eb
    mov      r0, r4                   @ 0203C3F0 0400a0e1
    mov      r1, r6                   @ 0203C3F4 0610a0e1
    bl       sub_0203D380             @ 0203C3F8 e00300eb
    add      sp, sp, #0x10            @ 0203C3FC 10d08de2
    mov      r0, r5                   @ 0203C400 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C404 f087bde8
loc_0203C408:
    ldr      r1, [sp, #0xc]           @ 0203C408 0c109de5
    ldr      r0, [r1, #8]             @ 0203C40C 080091e5
    cmp      r0, #0                   @ 0203C410 000050e3
    beq      loc_0203C430             @ 0203C414 0500000a
    ldr      r1, [r1, #0x18]          @ 0203C418 181091e5
    mov      r0, r4                   @ 0203C41C 0400a0e1
    bl       sub_02038DD8             @ 0203C420 6cf2ffeb
    cmp      r0, #0                   @ 0203C424 000050e3
    addne    sp, sp, #0x10            @ 0203C428 10d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C42C f087bd18
loc_0203C430:
    mov      r0, #0                   @ 0203C430 0000a0e3
    add      sp, sp, #0x10            @ 0203C434 10d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0203C438 f087bde8
    .word    0x0214D158          @ 0203C43C | ptr to string "Invalid connection."
    .word    0x0214D16C          @ 0203C440 | ptr to string "Out of memory."

