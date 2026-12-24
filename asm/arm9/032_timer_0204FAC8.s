@ FILE 032_timer_0204FAC8.s  addr=0x0204FAC8-0x020549C4  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ timer_0204FAC8  [arm]  addr=0x0204FAC8 size=0x54  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_0201260C, timer_0204E8FC, sub_0204E864
@   - Called from 1 known site(s)
@ ======================================================================
timer_0204FAC8:
    .arm
    push     {r3, lr}                 @ 0204FAC8 08402de9
    bl       thunk_0204E678           @ 0204FACC e9faffeb
    add      r1, r0, #0x1000          @ 0204FAD0 011a80e2
    ldrb     r0, [r1, #0x2dd]         @ 0204FAD4 dd02d1e5
    cmp      r0, #0                   @ 0204FAD8 000050e3
    popne    {r3, pc}                 @ 0204FADC 0880bd18
    mov      r2, #1                   @ 0204FAE0 0120a0e3
    ldr      r0, [pc, #0x2c]          @ 0204FAE4 2c009fe5 | func pointer
    strb     r2, [r1, #0x2dd]         @ 0204FAE8 dd22c1e5
    bl       sub_0201260C             @ 0204FAEC c60affeb
    cmp      r0, #2                   @ 0204FAF0 020050e3
    popeq    {r3, pc}                 @ 0204FAF4 0880bd08
    mov      r0, #0xb                 @ 0204FAF8 0b00a0e3
    bl       timer_0204E8FC           @ 0204FAFC 7efbffeb
    mov      r0, #7                   @ 0204FB00 0700a0e3
    mov      r1, #0                   @ 0204FB04 0010a0e3
    mov      r2, r1                   @ 0204FB08 0120a0e1
    add      r3, r0, #0x248           @ 0204FB0C 923f80e2
    bl       sub_0204E864             @ 0204FB10 53fbffeb
    pop      {r3, pc}                 @ 0204FB14 0880bde8
    .word    0x0205062C          @ 0204FB18 | func pointer -> timer_0205062C

@ ======================================================================
@ timer_0204FB1C  [arm]  addr=0x0204FB1C size=0x74  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204FB1C:
    .arm
    push     {r4, lr}                 @ 0204FB1C 10402de9
    mov      r4, r0                   @ 0204FB20 0040a0e1
    bl       thunk_0204E678           @ 0204FB24 d3faffeb
    ldrh     r1, [r4, #2]             @ 0204FB28 b210d4e1
    cmp      r1, #8                   @ 0204FB2C 080051e3
    ldrheq   r1, [r4, #4]             @ 0204FB30 b410d401
    cmpeq    r1, #0x16                @ 0204FB34 16005103
    ldrheq   r1, [r4, #6]             @ 0204FB38 b610d401
    cmpeq    r1, #0x25                @ 0204FB3C 25005103
    popne    {r4, pc}                 @ 0204FB40 1080bd18
    add      r0, r0, #0x1000          @ 0204FB44 010a80e2
    ldrb     r0, [r0, #0x2de]         @ 0204FB48 de02d0e5
    sub      r0, r0, #8               @ 0204FB4C 080040e2
    cmp      r0, #4                   @ 0204FB50 040050e3
    addls    pc, pc, r0, lsl #2       @ 0204FB54 00f18f90
    pop      {r4, pc}                 @ 0204FB58 1080bde8
    .word    0xEA000003          @ 0204FB5C
    .word    0xEA000005          @ 0204FB60
    .word    0xEA000006          @ 0204FB64
    .word    0xE8BD8010          @ 0204FB68
    .word    0xEA000002          @ 0204FB6C
    .word    0xE3A0000C          @ 0204FB70
    .word    0xEBFFFB60          @ 0204FB74
    .word    0xE8BD8010          @ 0204FB78
    .word    0xEBFFFFD1          @ 0204FB7C
    .word    0xE8BD8010          @ 0204FB80
    .word    0xE3A0000C          @ 0204FB84
    .word    0xEBFFFB5B          @ 0204FB88
    .word    0xE8BD8010          @ 0204FB8C

@ ======================================================================
@ timer_0204FB90  [arm]  addr=0x0204FB90 size=0x29C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204FB90:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0204FB90 78402de9
    sub      sp, sp, #4               @ 0204FB94 04d04de2
    mov      r6, r0                   @ 0204FB98 0060a0e1
    mov      r5, #0x14                @ 0204FB9C 1450a0e3
    bl       thunk_0204E678           @ 0204FBA0 b4faffeb
    ldrh     r1, [r6, #2]             @ 0204FBA4 b210d6e1
    mov      r4, r0                   @ 0204FBA8 0040a0e1
    cmp      r1, #4                   @ 0204FBAC 040051e3
    addls    pc, pc, r1, lsl #2       @ 0204FBB0 01f18f90
    b        loc_0204FDEC             @ 0204FBB4 8c0000ea
    .word    0xEA000003          @ 0204FBB8
    .word    0xEA00007C          @ 0204FBBC
    .word    0xEA000089          @ 0204FBC0
    .word    0xEA000088          @ 0204FBC4
    .word    0xEA000087          @ 0204FBC8
    .word    0xE1D600B0          @ 0204FBCC
    .word    0xE3500019          @ 0204FBD0
    .word    0xCA00000A          @ 0204FBD4
    .word    0xAA000038          @ 0204FBD8
    .word    0xE3500006          @ 0204FBDC
    .word    0x908FF100          @ 0204FBE0
    .word    0xEA00004F          @ 0204FBE4
    .word    0xEA00004E          @ 0204FBE8
    .word    0xEA00004D          @ 0204FBEC
    .word    0xEA00004C          @ 0204FBF0
    .word    0xEA000009          @ 0204FBF4
    .word    0xEA00000B          @ 0204FBF8
    .word    0xEA00001F          @ 0204FBFC
    .word    0xEA000027          @ 0204FC00
    .word    0xE350001D          @ 0204FC04
    .word    0xCA000001          @ 0204FC08
    .word    0x0A000027          @ 0204FC0C
    .word    0xEA000044          @ 0204FC10
    .word    0xE3500027          @ 0204FC14
    .word    0x0A00002F          @ 0204FC18
    .word    0xEA000041          @ 0204FC1C
    .word    0xE59F01FC          @ 0204FC20
    .word    0xEBFF0A37          @ 0204FC24
    .word    0xEA00003D          @ 0204FC28
    .word    0xEBFF063B          @ 0204FC2C
    .word    0xE3500000          @ 0204FC30
    .word    0x1A000008          @ 0204FC34
    .word    0xE3A00001          @ 0204FC38
    .word    0xEBFFFB2E          @ 0204FC3C
    .word    0xE3A00000          @ 0204FC40
    .word    0xE1A01000          @ 0204FC44
    .word    0xE1A02000          @ 0204FC48
    .word    0xE3A03FA9          @ 0204FC4C
    .word    0xEBFFFB03          @ 0204FC50
    .word    0xE28DD004          @ 0204FC54
    .word    0xE8BD8078          @ 0204FC58
    .word    0xE3A0000B          @ 0204FC5C
    .word    0xEBFFFB25          @ 0204FC60
    .word    0xE3A00007          @ 0204FC64
    .word    0xE3A01000          @ 0204FC68
    .word    0xE1A02001          @ 0204FC6C
    .word    0xE2603FAD          @ 0204FC70
    .word    0xEBFFFAFA          @ 0204FC74
    .word    0xE28DD004          @ 0204FC78
    .word    0xE8BD8078          @ 0204FC7C
    .word    0xE3A00003          @ 0204FC80
    .word    0xEBFFFB1C          @ 0204FC84
    .word    0xE3A00000          @ 0204FC88
    .word    0xE1A01000          @ 0204FC8C
    .word    0xE1A02000          @ 0204FC90
    .word    0xE3A03FAD          @ 0204FC94
    .word    0xEBFFFAF1          @ 0204FC98
    .word    0xE28DD004          @ 0204FC9C
    .word    0xE8BD8078          @ 0204FCA0
    .word    0xE59F0178          @ 0204FCA4
    .word    0xEBFF0A05          @ 0204FCA8
    .word    0xEA00001C          @ 0204FCAC
    .word    0xE59F016C          @ 0204FCB0
    .word    0xE3A01000          @ 0204FCB4
    .word    0xEBFF109D          @ 0204FCB8
    .word    0xEA000018          @ 0204FCBC
    .word    0xE2840A01          @ 0204FCC0
    .word    0xE5D01290          @ 0204FCC4
    .word    0xE5D02291          @ 0204FCC8
    .word    0xE59F0150          @ 0204FCCC
    .word    0xE2843D49          @ 0204FCD0
    .word    0xEBFF1040          @ 0204FCD4
    .word    0xEA000011          @ 0204FCD8
    .word    0xE2840A01          @ 0204FCDC
    .word    0xE59012D4          @ 0204FCE0
    .word    0xE3A02001          @ 0204FCE4
    .word    0xE2010703          @ 0204FCE8
    .word    0xE3500703          @ 0204FCEC
    .word    0xE2010803          @ 0204FCF0
    .word    0x13A02000          @ 0204FCF4
    .word    0xE3500803          @ 0204FCF8
    .word    0xE1A00802          @ 0204FCFC
    .word    0xE1A0C820          @ 0204FD00
    .word    0xE3A03001          @ 0204FD04
    .word    0xE2841E2E          @ 0204FD08
    .word    0xE59F0114          @ 0204FD0C
    .word    0x03A03000          @ 0204FD10
    .word    0xE2811A01          @ 0204FD14
    .word    0xE3A02000          @ 0204FD18
    .word    0xE58DC000          @ 0204FD1C
    .word    0xEBFF0B38          @ 0204FD20
    .word    0xE1A05000          @ 0204FD24
    .word    0xE3550002          @ 0204FD28
    .word    0x028DD004          @ 0204FD2C
    .word    0x08BD8078          @ 0204FD30
    .word    0xE3550003          @ 0204FD34
    .word    0x0A00000F          @ 0204FD38
    .word    0xE3550008          @ 0204FD3C
    .word    0x1A00000D          @ 0204FD40
    .word    0xE3A0000C          @ 0204FD44
    .word    0xEBFFFAEB          @ 0204FD48
    .word    0xE2840C12          @ 0204FD4C
    .word    0xE1D00DFA          @ 0204FD50
    .word    0xE3A02000          @ 0204FD54
    .word    0xE3A03E2F          @ 0204FD58
    .word    0xE3500005          @ 0204FD5C
    .word    0x02840E2E          @ 0204FD60
    .word    0x02801A01          @ 0204FD64
    .word    0x13A01000          @ 0204FD68
    .word    0xE3A00001          @ 0204FD6C
    .word    0xEBFFFABB          @ 0204FD70
    .word    0xE28DD004          @ 0204FD74
    .word    0xE8BD8078          @ 0204FD78
    .word    0xE3A0000B          @ 0204FD7C
    .word    0xEBFFFADD          @ 0204FD80
    .word    0xE2840C12          @ 0204FD84
    .word    0xE1D00DFA          @ 0204FD88
    .word    0xE3A02000          @ 0204FD8C
    .word    0xE3500005          @ 0204FD90
    .word    0x02840E2E          @ 0204FD94
    .word    0x02801A01          @ 0204FD98
    .word    0xE3A00007          @ 0204FD9C
    .word    0x13A01000          @ 0204FDA0
    .word    0xE2603C03          @ 0204FDA4
    .word    0xEBFFFAAD          @ 0204FDA8
    .word    0xE28DD004          @ 0204FDAC
    .word    0xE8BD8078          @ 0204FDB0
    .word    0xE3A0000C          @ 0204FDB4
    .word    0xEBFFFACF          @ 0204FDB8
    .word    0xE2840C12          @ 0204FDBC
    .word    0xE1D00DFA          @ 0204FDC0
    .word    0xE3A02000          @ 0204FDC4
    .word    0xE3500005          @ 0204FDC8
    .word    0x02840E2E          @ 0204FDCC
    .word    0x02801A01          @ 0204FDD0
    .word    0xE3A00001          @ 0204FDD4
    .word    0x13A01000          @ 0204FDD8
    .word    0xE2603E32          @ 0204FDDC
    .word    0xEBFFFA9F          @ 0204FDE0
    .word    0xE28DD004          @ 0204FDE4
    .word    0xE8BD8078          @ 0204FDE8
loc_0204FDEC:
    mov      r0, #0xb                 @ 0204FDEC 0b00a0e3
    bl       timer_0204E8FC           @ 0204FDF0 c1faffeb
    add      r0, r4, #0x1200          @ 0204FDF4 120c84e2
    ldrsh    r0, [r0, #0xda]          @ 0204FDF8 fa0dd0e1
    mov      r2, #0                   @ 0204FDFC 0020a0e3
    cmp      r0, #5                   @ 0204FE00 050050e3
    addeq    r0, r4, #0x2e0           @ 0204FE04 2e0e8402
    addeq    r1, r0, #0x1000          @ 0204FE08 011a8002
    mov      r0, #7                   @ 0204FE0C 0700a0e3
    movne    r1, #0                   @ 0204FE10 0010a013
    rsb      r3, r0, #0x330           @ 0204FE14 333e60e2
    bl       sub_0204E864             @ 0204FE18 91faffeb
    add      sp, sp, #4               @ 0204FE1C 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204FE20 7880bde8
    .word    0x0204FB90          @ 0204FE24 | func pointer -> timer_0204FB90
    .word    0x02050128          @ 0204FE28 | func pointer -> timer_02050128

@ ======================================================================
@ timer_0204FE2C  [arm]  addr=0x0204FE2C size=0x288  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_0204FE2C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0204FE2C f8432de9
    mov      r4, r0                   @ 0204FE30 0040a0e1
    mov      r5, #0                   @ 0204FE34 0050a0e3
    mov      r6, #0x14                @ 0204FE38 1460a0e3
    bl       thunk_0204E678           @ 0204FE3C 0dfaffeb
    ldrh     r1, [r4, #2]             @ 0204FE40 b210d4e1
    mov      r8, r0                   @ 0204FE44 0080a0e1
    cmp      r1, #4                   @ 0204FE48 040051e3
    addls    pc, pc, r1, lsl #2       @ 0204FE4C 01f18f90
    b        loc_0205007C             @ 0204FE50 890000ea
    .word    0xEA000003          @ 0204FE54
    .word    0xEA000085          @ 0204FE58
    .word    0xEA000086          @ 0204FE5C
    .word    0xEA000085          @ 0204FE60
    .word    0xEA000084          @ 0204FE64
    .word    0xE2880A01          @ 0204FE68
    .word    0xE5D002DE          @ 0204FE6C
    .word    0xE3500005          @ 0204FE70
    .word    0x1A000007          @ 0204FE74
    .word    0xE3A07006          @ 0204FE78
    .word    0xE1A00007          @ 0204FE7C
    .word    0xEBFFFA9D          @ 0204FE80
    .word    0xE1A00005          @ 0204FE84
    .word    0xE1A01000          @ 0204FE88
    .word    0xE1A02000          @ 0204FE8C
    .word    0xE2873D0D          @ 0204FE90
    .word    0xEBFFFA72          @ 0204FE94
    .word    0xE2880A01          @ 0204FE98
    .word    0xE5D002DE          @ 0204FE9C
    .word    0xE3500006          @ 0204FEA0
    .word    0x0A000004          @ 0204FEA4
    .word    0xE3500007          @ 0204FEA8
    .word    0x0A000055          @ 0204FEAC
    .word    0xE350000D          @ 0204FEB0
    .word    0x0A000056          @ 0204FEB4
    .word    0xEA000057          @ 0204FEB8
    .word    0xE2880C12          @ 0204FEBC
    .word    0xE3A01007          @ 0204FEC0
    .word    0xE1C01DBA          @ 0204FEC4
    .word    0xE1D400B8          @ 0204FEC8
    .word    0xE3500005          @ 0204FECC
    .word    0x1A000018          @ 0204FED0
    .word    0xE2881C22          @ 0204FED4
    .word    0xE2880A02          @ 0204FED8
    .word    0xE1D11AB4          @ 0204FEDC
    .word    0xE59002A0          @ 0204FEE0
    .word    0xEBFED88C          @ 0204FEE4
    .word    0xE3A09000          @ 0204FEE8
    .word    0xE3A07FD7          @ 0204FEEC
    .word    0xE3A06007          @ 0204FEF0
    .word    0xEA00000C          @ 0204FEF4
    .word    0xE0840089          @ 0204FEF8
    .word    0xE0842109          @ 0204FEFC
    .word    0xE1D015B0          @ 0204FF00
    .word    0xE5920010          @ 0204FF04
    .word    0xEBFFFB25          @ 0204FF08
    .word    0xE58D7000          @ 0204FF0C
    .word    0xE0840109          @ 0204FF10
    .word    0xE5902010          @ 0204FF14
    .word    0xE1A00006          @ 0204FF18
    .word    0xE1A01005          @ 0204FF1C
    .word    0xE1A03004          @ 0204FF20
    .word    0xEBFFFA5F          @ 0204FF24
    .word    0xE2899001          @ 0204FF28
    .word    0xE1D400BE          @ 0204FF2C
    .word    0xE1590000          @ 0204FF30
    .word    0xBAFFFFEF          @ 0204FF34
    .word    0xE2880A01          @ 0204FF38
    .word    0xE59012D4          @ 0204FF3C
    .word    0xE2010503          @ 0204FF40
    .word    0xE3500503          @ 0204FF44
    .word    0x1A000011          @ 0204FF48
    .word    0xE59F0148          @ 0204FF4C
    .word    0xE0010000          @ 0204FF50
    .word    0xEBFF2630          @ 0204FF54
    .word    0xE1B01000          @ 0204FF58
    .word    0x0A00000C          @ 0204FF5C
    .word    0xE2880A02          @ 0204FF60
    .word    0xE59002E4          @ 0204FF64
    .word    0xEBFF5081          @ 0204FF68
    .word    0xE3510000          @ 0204FF6C
    .word    0x1A000007          @ 0204FF70
    .word    0xE59F0124          @ 0204FF74
    .word    0xE3A01000          @ 0204FF78
    .word    0xE58D0000          @ 0204FF7C
    .word    0xE2880A02          @ 0204FF80
    .word    0xE59022E4          @ 0204FF84
    .word    0xE1A03001          @ 0204FF88
    .word    0xE3A00008          @ 0204FF8C
    .word    0xEBFFFA44          @ 0204FF90
    .word    0xE1D400BA          @ 0204FF94
    .word    0xE16F0F10          @ 0204FF98
    .word    0xE2600020          @ 0204FF9C
    .word    0xE1A00800          @ 0204FFA0
    .word    0xE1A00820          @ 0204FFA4
    .word    0xEBFFFA06          @ 0204FFA8
    .word    0xE59F20F0          @ 0204FFAC
    .word    0xE2881C22          @ 0204FFB0
    .word    0xE1A00012          @ 0204FFB4
    .word    0xE1A000C0          @ 0204FFB8
    .word    0xE1A00800          @ 0204FFBC
    .word    0xE1A00820          @ 0204FFC0
    .word    0xE1C10AB6          @ 0204FFC4
    .word    0xE2881C22          @ 0204FFC8
    .word    0xE2880A02          @ 0204FFCC
    .word    0xE1D11AB4          @ 0204FFD0
    .word    0xE59002A0          @ 0204FFD4
    .word    0xEBFED856          @ 0204FFD8
    .word    0xE2880FB9          @ 0204FFDC
    .word    0xE2803A02          @ 0204FFE0
    .word    0xE5930000          @ 0204FFE4
    .word    0xE2881E2A          @ 0204FFE8
    .word    0xE2802001          @ 0204FFEC
    .word    0xE59F00B0          @ 0204FFF0
    .word    0xE2811A02          @ 0204FFF4
    .word    0xE5832000          @ 0204FFF8
    .word    0xEBFF0A1C          @ 0204FFFC
    .word    0xE1A06000          @ 02050000
    .word    0xEA000004          @ 02050004
    .word    0xE59F009C          @ 02050008
    .word    0xEBFF0A6C          @ 0205000C
    .word    0xEAFFFFFA          @ 02050010
    .word    0xEBFFFEAB          @ 02050014
    .word    0xE8BD83F8          @ 02050018
    .word    0xE3560002          @ 0205001C
    .word    0x08BD83F8          @ 02050020
    .word    0xE3560003          @ 02050024
    .word    0x0A000009          @ 02050028
    .word    0xE3560008          @ 0205002C
    .word    0x1A000007          @ 02050030
    .word    0xE3A0000C          @ 02050034
    .word    0xEBFFFA2F          @ 02050038
    .word    0xE3A00001          @ 0205003C
    .word    0xE3A01000          @ 02050040
    .word    0xE1A02001          @ 02050044
    .word    0xE2803FE5          @ 02050048
    .word    0xEBFFFA04          @ 0205004C
    .word    0xE8BD83F8          @ 02050050
    .word    0xE3A0000B          @ 02050054
    .word    0xEBFFFA27          @ 02050058
    .word    0xE3A01000          @ 0205005C
    .word    0xE59F3048          @ 02050060
    .word    0xE1A02001          @ 02050064
    .word    0xE3A00007          @ 02050068
    .word    0xEBFFF9FC          @ 0205006C
    .word    0xE8BD83F8          @ 02050070
    .word    0xEBFFFE93          @ 02050074
    .word    0xE8BD83F8          @ 02050078
loc_0205007C:
    mov      r0, #0xb                 @ 0205007C 0b00a0e3
    bl       timer_0204E8FC           @ 02050080 1dfaffeb
    mov      r0, #7                   @ 02050084 0700a0e3
    mov      r1, #0                   @ 02050088 0010a0e3
    mov      r2, r1                   @ 0205008C 0120a0e1
    add      r3, r0, #0x3a8           @ 02050090 ea3f80e2
    bl       sub_0204E864             @ 02050094 f2f9ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02050098 f883bde8
    .word    0x00003FFE          @ 0205009C
    .word    0x0000036A          @ 020500A0
    .word    0x00000001          @ 020500A4
    .word    0x0204FE2C          @ 020500A8 | func pointer -> timer_0204FE2C
    .word    0x020500B4          @ 020500AC | func pointer -> timer_020500B4
    .word    0x0000039E          @ 020500B0

@ ======================================================================
@ timer_020500B4  [arm]  addr=0x020500B4 size=0x74  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_020500B4:
    .arm
    push     {r4, lr}                 @ 020500B4 10402de9
    ldrh     r0, [r0, #2]             @ 020500B8 b200d0e1
    cmp      r0, #4                   @ 020500BC 040050e3
    addls    pc, pc, r0, lsl #2       @ 020500C0 00f18f90
    b        loc_02050108             @ 020500C4 0f0000ea
    .word    0xEA000003          @ 020500C8
    .word    0xEA00000B          @ 020500CC
    .word    0xEA00000C          @ 020500D0
    .word    0xEA00000B          @ 020500D4
    .word    0xEA00000A          @ 020500D8
    .word    0xE3A04003          @ 020500DC
    .word    0xE1A00004          @ 020500E0
    .word    0xEBFFFA04          @ 020500E4
    .word    0xE3A00000          @ 020500E8
    .word    0xE1A01000          @ 020500EC
    .word    0xE1A02000          @ 020500F0
    .word    0xE2643FF2          @ 020500F4
    .word    0xEBFFF9D9          @ 020500F8
    .word    0xE8BD8010          @ 020500FC
    .word    0xEBFFFE70          @ 02050100
    .word    0xE8BD8010          @ 02050104
loc_02050108:
    mov      r0, #0xb                 @ 02050108 0b00a0e3
    bl       timer_0204E8FC           @ 0205010C faf9ffeb
    mov      r0, #7                   @ 02050110 0700a0e3
    mov      r1, #0                   @ 02050114 0010a0e3
    mov      r2, r1                   @ 02050118 0120a0e1
    rsb      r3, r0, #0x3dc           @ 0205011C f73f60e2
    bl       sub_0204E864             @ 02050120 cff9ffeb
    pop      {r4, pc}                 @ 02050124 1080bde8

@ ======================================================================
@ timer_02050128  [arm]  addr=0x02050128 size=0x228  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050128:
    .arm
    push     {r4, r5, r6, lr}         @ 02050128 70402de9
    mov      r5, r0                   @ 0205012C 0050a0e1
    mov      r6, #0                   @ 02050130 0060a0e3
    bl       thunk_0204E678           @ 02050134 4ff9ffeb
    ldrh     r1, [r5, #2]             @ 02050138 b210d5e1
    mov      r4, r0                   @ 0205013C 0040a0e1
    cmp      r1, #0xc                 @ 02050140 0c0051e3
    addls    pc, pc, r1, lsl #2       @ 02050144 01f18f90
    b        loc_02050320             @ 02050148 740000ea
    .word    0xEA00000B          @ 0205014C
    .word    0xEA00006B          @ 02050150
    .word    0xEA000071          @ 02050154
    .word    0xEA000070          @ 02050158
    .word    0xEA00006F          @ 0205015C
    .word    0xEA00006E          @ 02050160
    .word    0xEA000069          @ 02050164
    .word    0xEA00006C          @ 02050168
    .word    0xEA00006B          @ 0205016C
    .word    0xEA00006A          @ 02050170
    .word    0xEA000069          @ 02050174
    .word    0xEA000064          @ 02050178
    .word    0xEA000063          @ 0205017C
    .word    0xE1D500B8          @ 02050180
    .word    0xE3500009          @ 02050184
    .word    0xCA00000C          @ 02050188
    .word    0xE3500000          @ 0205018C
    .word    0xA08FF100          @ 02050190
    .word    0xEA000051          @ 02050194
    .word    0xEA000050          @ 02050198
    .word    0xEA00004F          @ 0205019C
    .word    0xEA00004E          @ 020501A0
    .word    0xEA00004D          @ 020501A4
    .word    0xEA00004C          @ 020501A8
    .word    0xEA00004B          @ 020501AC
    .word    0xE8BD8070          @ 020501B0
    .word    0xEA00001B          @ 020501B4
    .word    0xEA000003          @ 020501B8
    .word    0xEA000002          @ 020501BC
    .word    0xE350001A          @ 020501C0
    .word    0x08BD8070          @ 020501C4
    .word    0xEA000044          @ 020501C8
    .word    0xE2840A01          @ 020501CC
    .word    0xE5D002DE          @ 020501D0
    .word    0xE2400008          @ 020501D4
    .word    0xE3500004          @ 020501D8
    .word    0x908FF100          @ 020501DC
    .word    0xE8BD8070          @ 020501E0
    .word    0xEA000005          @ 020501E4
    .word    0xEA000007          @ 020501E8
    .word    0xEA000001          @ 020501EC
    .word    0xE8BD8070          @ 020501F0
    .word    0xEA000009          @ 020501F4
    .word    0xE2840C22          @ 020501F8
    .word    0xE1C06EB8          @ 020501FC
    .word    0xE3A0000C          @ 02050200
    .word    0xEBFFF9BC          @ 02050204
    .word    0xE8BD8070          @ 02050208
    .word    0xE2840C22          @ 0205020C
    .word    0xE1C06EB8          @ 02050210
    .word    0xE2840C12          @ 02050214
    .word    0xE3A01006          @ 02050218
    .word    0xE1C01DBA          @ 0205021C
    .word    0xEBFFFE28          @ 02050220
    .word    0xE8BD8070          @ 02050224
    .word    0xE2840A01          @ 02050228
    .word    0xE5D002DE          @ 0205022C
    .word    0xE350000C          @ 02050230
    .word    0x1A000003          @ 02050234
    .word    0xE3A00008          @ 02050238
    .word    0xEBFFF9AE          @ 0205023C
    .word    0xEBFFFE20          @ 02050240
    .word    0xE8BD8070          @ 02050244
    .word    0xE1D550BA          @ 02050248
    .word    0xE3550001          @ 0205024C
    .word    0x3A000020          @ 02050250
    .word    0xE59F00E8          @ 02050254
    .word    0xE1550000          @ 02050258
    .word    0x8A00001D          @ 0205025C
    .word    0xE59F00E0          @ 02050260
    .word    0xE2843C22          @ 02050264
    .word    0xE2841C06          @ 02050268
    .word    0xE3A02E62          @ 0205026C
    .word    0xE1C35EB8          @ 02050270
    .word    0xEBFF0B61          @ 02050274
    .word    0xE3500002          @ 02050278
    .word    0x08BD8070          @ 0205027C
    .word    0xE3500003          @ 02050280
    .word    0x0A00000A          @ 02050284
    .word    0xE3500008          @ 02050288
    .word    0x1A000008          @ 0205028C
    .word    0xE3A0000C          @ 02050290
    .word    0xEBFFF998          @ 02050294
    .word    0xE2840E2E          @ 02050298
    .word    0xE2801A01          @ 0205029C
    .word    0xE3A00001          @ 020502A0
    .word    0xE1A02006          @ 020502A4
    .word    0xE3A03E43          @ 020502A8
    .word    0xEBFFF96C          @ 020502AC
    .word    0xE8BD8070          @ 020502B0
    .word    0xE3A0000B          @ 020502B4
    .word    0xEBFFF98F          @ 020502B8
    .word    0xE2841E2E          @ 020502BC
    .word    0xE3A00007          @ 020502C0
    .word    0xE2811A01          @ 020502C4
    .word    0xE2603D11          @ 020502C8
    .word    0xE3A02000          @ 020502CC
    .word    0xEBFFF963          @ 020502D0
    .word    0xE8BD8070          @ 020502D4
    .word    0xEBFFFDFA          @ 020502D8
    .word    0xE8BD8070          @ 020502DC
    .word    0xE3A0000B          @ 020502E0
    .word    0xEBFFF984          @ 020502E4
    .word    0xE2841E2E          @ 020502E8
    .word    0xE3A00007          @ 020502EC
    .word    0xE1D520B8          @ 020502F0
    .word    0xE2811A01          @ 020502F4
    .word    0xE2803D11          @ 020502F8
    .word    0xEBFFF958          @ 020502FC
    .word    0xE8BD8070          @ 02050300
    .word    0xE1D510BE          @ 02050304
    .word    0xE2840C22          @ 02050308
    .word    0xE1C01EBA          @ 0205030C
    .word    0xE3A00008          @ 02050310
    .word    0xEBFFF978          @ 02050314
    .word    0xEBFFFDEA          @ 02050318
    .word    0xE8BD8070          @ 0205031C
loc_02050320:
    mov      r0, #0xb                 @ 02050320 0b00a0e3
    bl       timer_0204E8FC           @ 02050324 74f9ffeb
    add      r0, r4, #0x2e0           @ 02050328 2e0e84e2
    ldr      r3, [pc, #0x18]          @ 0205032C 18309fe5
    add      r1, r0, #0x1000          @ 02050330 011a80e2
    mov      r0, #7                   @ 02050334 0700a0e3
    mov      r2, #0                   @ 02050338 0020a0e3
    bl       sub_0204E864             @ 0205033C 48f9ffeb
    pop      {r4, r5, r6, pc}         @ 02050340 7080bde8
    .word    0x000007D7          @ 02050344
    .word    0x02050410          @ 02050348 | func pointer -> timer_02050410
    .word    0x0000045E          @ 0205034C

@ ======================================================================
@ timer_02050350  [arm]  addr=0x02050350 size=0xC0  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050350:
    .arm
    push     {r3, r4, r5, lr}         @ 02050350 38402de9
    mov      r4, r0                   @ 02050354 0040a0e1
    bl       thunk_0204E678           @ 02050358 c6f8ffeb
    ldrh     r1, [r4, #2]             @ 0205035C b210d4e1
    mov      r5, r0                   @ 02050360 0050a0e1
    cmp      r1, #4                   @ 02050364 040051e3
    addls    pc, pc, r1, lsl #2       @ 02050368 01f18f90
    b        loc_020503E4             @ 0205036C 1c0000ea
    .word    0xEA000003          @ 02050370
    .word    0xEA000016          @ 02050374
    .word    0xEA000019          @ 02050378
    .word    0xEA000014          @ 0205037C
    .word    0xEA000017          @ 02050380
    .word    0xE2850A01          @ 02050384
    .word    0xE5D002DE          @ 02050388
    .word    0xE350000C          @ 0205038C
    .word    0x1A000003          @ 02050390
    .word    0xE3A0000A          @ 02050394
    .word    0xEBFFF957          @ 02050398
    .word    0xEBFFFDC9          @ 0205039C
    .word    0xE8BD8038          @ 020503A0
    .word    0xE2851C22          @ 020503A4
    .word    0xE3A04000          @ 020503A8
    .word    0xE3A00003          @ 020503AC
    .word    0xE1C14EB8          @ 020503B0
    .word    0xEBFFF950          @ 020503B4
    .word    0xE2851E2E          @ 020503B8
    .word    0xE59F3044          @ 020503BC
    .word    0xE1A00004          @ 020503C0
    .word    0xE1A02004          @ 020503C4
    .word    0xE2811A01          @ 020503C8
    .word    0xEBFFF924          @ 020503CC
    .word    0xE8BD8038          @ 020503D0
    .word    0xE3A0000A          @ 020503D4
    .word    0xEBFFF947          @ 020503D8
    .word    0xEBFFFDB9          @ 020503DC
    .word    0xE8BD8038          @ 020503E0
loc_020503E4:
    mov      r0, #0xb                 @ 020503E4 0b00a0e3
    bl       timer_0204E8FC           @ 020503E8 43f9ffeb
    add      r0, r5, #0x2e0           @ 020503EC 2e0e85e2
    ldr      r3, [pc, #0x14]          @ 020503F0 14309fe5
    add      r1, r0, #0x1000          @ 020503F4 011a80e2
    mov      r0, #7                   @ 020503F8 0700a0e3
    mov      r2, #0                   @ 020503FC 0020a0e3
    bl       sub_0204E864             @ 02050400 17f9ffeb
    pop      {r3, r4, r5, pc}         @ 02050404 3880bde8
    .word    0x00000481          @ 02050408
    .word    0x00000493          @ 0205040C

@ ======================================================================
@ timer_02050410  [arm]  addr=0x02050410 size=0x108  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, timer_0204FAC8, sub_0204E864, sub_0204F48C, cache_mpu_0200611C, sub_0204F0B4
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050410:
    .arm
    push     {r3, r4, r5, lr}         @ 02050410 38402de9
    mov      r4, r0                   @ 02050414 0040a0e1
    bl       thunk_0204E678           @ 02050418 96f8ffeb
    ldrh     r1, [r4, #2]             @ 0205041C b210d4e1
    mov      r5, r0                   @ 02050420 0050a0e1
    cmp      r1, #0                   @ 02050424 000051e3
    bne      loc_020504EC             @ 02050428 2f00001a
    ldrh     r0, [r4, #4]             @ 0205042C b400d4e1
    cmp      r0, #0xe                 @ 02050430 0e0050e3
    beq      loc_02050444             @ 02050434 0200000a
    cmp      r0, #0xf                 @ 02050438 0f0050e3
    beq      loc_0205048C             @ 0205043C 1200000a
    b        loc_020504C8             @ 02050440 200000ea
loc_02050444:
    add      r0, r5, #0x1000          @ 02050444 010a85e2
    ldrb     r0, [r0, #0x2de]         @ 02050448 de02d0e5
    cmp      r0, #0xc                 @ 0205044C 0c0050e3
    bne      loc_02050464             @ 02050450 0300001a
    mov      r0, #8                   @ 02050454 0800a0e3
    bl       timer_0204E8FC           @ 02050458 27f9ffeb
    bl       timer_0204FAC8           @ 0205045C 99fdffeb
    pop      {r3, r4, r5, pc}         @ 02050460 3880bde8
loc_02050464:
    mov      r4, #9                   @ 02050464 0940a0e3
    mov      r0, r4                   @ 02050468 0400a0e1
    bl       timer_0204E8FC           @ 0205046C 22f9ffeb
    add      r1, r5, #0x2e0           @ 02050470 2e1e85e2
    mov      r0, #0                   @ 02050474 0000a0e3
    mov      r2, r0                   @ 02050478 0020a0e1
    add      r1, r1, #0x1000          @ 0205047C 011a81e2
    rsb      r3, r4, #0x4c0           @ 02050480 133d64e2
    bl       sub_0204E864             @ 02050484 f6f8ffeb
    pop      {r3, r4, r5, pc}         @ 02050488 3880bde8
loc_0205048C:
    ldr      r0, [r4, #8]             @ 0205048C 080094e5
    ldrh     r0, [r0, #0xe]           @ 02050490 be00d0e1
    asr      r0, r0, #8               @ 02050494 4004a0e1
    and      r0, r0, #0xff            @ 02050498 ff0000e2
    bl       sub_0204F48C             @ 0205049C fafbffeb
    ldr      r0, [r4, #8]             @ 020504A0 080094e5
    mov      r1, #0x620               @ 020504A4 621ea0e3
    bl       cache_mpu_0200611C       @ 020504A8 1bd7feeb
    ldr      r2, [r4, #8]             @ 020504AC 082094e5
    ldrh     r3, [r2, #6]             @ 020504B0 b630d2e1
    add      r0, r2, #0x1e            @ 020504B4 1e0082e2
    add      r1, r2, #0x18            @ 020504B8 181082e2
    add      r2, r2, #0x2c            @ 020504BC 2c2082e2
    bl       sub_0204F0B4             @ 020504C0 fbfaffeb
    pop      {r3, r4, r5, pc}         @ 020504C4 3880bde8
loc_020504C8:
    mov      r0, #0xb                 @ 020504C8 0b00a0e3
    bl       timer_0204E8FC           @ 020504CC 0af9ffeb
    add      r0, r5, #0x2e0           @ 020504D0 2e0e85e2
    add      r1, r0, #0x1000          @ 020504D4 011a80e2
    ldrh     r2, [r4, #4]             @ 020504D8 b420d4e1
    ldr      r3, [pc, #0x2c]          @ 020504DC 2c309fe5
    mov      r0, #7                   @ 020504E0 0700a0e3
    bl       sub_0204E864             @ 020504E4 def8ffeb
    pop      {r3, r4, r5, pc}         @ 020504E8 3880bde8
loc_020504EC:
    mov      r0, #0xb                 @ 020504EC 0b00a0e3
    bl       timer_0204E8FC           @ 020504F0 01f9ffeb
    add      r0, r5, #0x2e0           @ 020504F4 2e0e85e2
    ldr      r3, [pc, #0x14]          @ 020504F8 14309fe5
    add      r1, r0, #0x1000          @ 020504FC 011a80e2
    mov      r0, #7                   @ 02050500 0700a0e3
    mov      r2, #0                   @ 02050504 0020a0e3
    bl       sub_0204E864             @ 02050508 d5f8ffeb
    pop      {r3, r4, r5, pc}         @ 0205050C 3880bde8
    .word    0x000004C6          @ 02050510
    .word    0x000004D1          @ 02050514

@ ======================================================================
@ timer_02050518  [arm]  addr=0x02050518 size=0x114  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050518:
    .arm
    push     {r3, r4, r5, lr}         @ 02050518 38402de9
    mov      r4, r0                   @ 0205051C 0040a0e1
    bl       thunk_0204E678           @ 02050520 54f8ffeb
    ldrh     r1, [r4, #2]             @ 02050524 b210d4e1
    mov      r5, r0                   @ 02050528 0050a0e1
    cmp      r1, #4                   @ 0205052C 040051e3
    addls    pc, pc, r1, lsl #2       @ 02050530 01f18f90
    b        loc_020505FC             @ 02050534 300000ea
    .word    0xEA000003          @ 02050538
    .word    0xEA00002A          @ 0205053C
    .word    0xEA00002D          @ 02050540
    .word    0xEA000028          @ 02050544
    .word    0xEA00002B          @ 02050548
    .word    0xE2850A01          @ 0205054C
    .word    0xE5D002DE          @ 02050550
    .word    0xE350000C          @ 02050554
    .word    0x1A000003          @ 02050558
    .word    0xE3A0000A          @ 0205055C
    .word    0xEBFFF8E5          @ 02050560
    .word    0xEBFFFD57          @ 02050564
    .word    0xE8BD8038          @ 02050568
    .word    0xE3A04000          @ 0205056C
    .word    0xE59F00A8          @ 02050570
    .word    0xE1A01004          @ 02050574
    .word    0xEBFF0955          @ 02050578
    .word    0xE3500002          @ 0205057C
    .word    0x08BD8038          @ 02050580
    .word    0xE3500003          @ 02050584
    .word    0x0A00000A          @ 02050588
    .word    0xE3500008          @ 0205058C
    .word    0x1A00000C          @ 02050590
    .word    0xE3A0000C          @ 02050594
    .word    0xEBFFF8D7          @ 02050598
    .word    0xE2850E2E          @ 0205059C
    .word    0xE2801A01          @ 020505A0
    .word    0xE59F3078          @ 020505A4
    .word    0xE1A02004          @ 020505A8
    .word    0xE3A00001          @ 020505AC
    .word    0xEBFFF8AB          @ 020505B0
    .word    0xE8BD8038          @ 020505B4
    .word    0xE3A0000A          @ 020505B8
    .word    0xEBFFF8CE          @ 020505BC
    .word    0xEBFFFD40          @ 020505C0
    .word    0xE8BD8038          @ 020505C4
    .word    0xE3A0000B          @ 020505C8
    .word    0xEBFFF8CA          @ 020505CC
    .word    0xE2850E2E          @ 020505D0
    .word    0xE2801A01          @ 020505D4
    .word    0xE59F3048          @ 020505D8
    .word    0xE1A02004          @ 020505DC
    .word    0xE3A00007          @ 020505E0
    .word    0xEBFFF89E          @ 020505E4
    .word    0xE8BD8038          @ 020505E8
    .word    0xE3A0000A          @ 020505EC
    .word    0xEBFFF8C1          @ 020505F0
    .word    0xEBFFFD33          @ 020505F4
    .word    0xE8BD8038          @ 020505F8
loc_020505FC:
    mov      r0, #0xb                 @ 020505FC 0b00a0e3
    bl       timer_0204E8FC           @ 02050600 bdf8ffeb
    add      r1, r5, #0x2e0           @ 02050604 2e1e85e2
    mov      r0, #7                   @ 02050608 0700a0e3
    add      r1, r1, #0x1000          @ 0205060C 011a81e2
    rsb      r3, r0, #0x520           @ 02050610 523e60e2
    mov      r2, #0                   @ 02050614 0020a0e3
    bl       sub_0204E864             @ 02050618 91f8ffeb
    pop      {r3, r4, r5, pc}         @ 0205061C 3880bde8
    .word    0x02050350          @ 02050620 | func pointer -> timer_02050350
    .word    0x000004FA          @ 02050624
    .word    0x00000506          @ 02050628

@ ======================================================================
@ timer_0205062C  [arm]  addr=0x0205062C size=0x2F4  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, timer_0204E8FC, sub_0204E864
@   - Called from 0 known site(s)
@ ======================================================================
timer_0205062C:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0205062C 78402de9
    sub      sp, sp, #4               @ 02050630 04d04de2
    mov      r4, r0                   @ 02050634 0040a0e1
    mov      r5, #3                   @ 02050638 0350a0e3
    bl       thunk_0204E678           @ 0205063C 0df8ffeb
    ldrh     r1, [r4, #2]             @ 02050640 b210d4e1
    mov      r4, r0                   @ 02050644 0040a0e1
    cmp      r1, #0                   @ 02050648 000051e3
    bne      loc_020508D8             @ 0205064C a100001a
    add      r1, r4, #0x1000          @ 02050650 011a84e2
    mov      r6, #0                   @ 02050654 0060a0e3
    strb     r6, [r1, #0x2dd]         @ 02050658 dd62c1e5
    add      r0, r4, #0x2200          @ 0205065C 220c84e2
    strh     r6, [r0, #0xe8]          @ 02050660 b86ec0e1
    ldrb     r2, [r1, #0x2de]         @ 02050664 de22d1e5
    cmp      r2, #0xd                 @ 02050668 0d0052e3
    addls    pc, pc, r2, lsl #2       @ 0205066C 02f18f90
    b        loc_020508B0             @ 02050670 8e0000ea
    .word    0xEA00008D          @ 02050674
    .word    0xEA00008C          @ 02050678
    .word    0xEA00008B          @ 0205067C
    .word    0xEA00008A          @ 02050680
    .word    0xEA000089          @ 02050684
    .word    0xEA000007          @ 02050688
    .word    0xEA000006          @ 0205068C
    .word    0xEA00000E          @ 02050690
    .word    0xEA000016          @ 02050694
    .word    0xEA000055          @ 02050698
    .word    0xEA00005E          @ 0205069C
    .word    0xEA000082          @ 020506A0
    .word    0xEA000052          @ 020506A4
    .word    0xEA000065          @ 020506A8
    .word    0xE1A00005          @ 020506AC
    .word    0xEBFFF891          @ 020506B0
    .word    0xE59F3240          @ 020506B4
    .word    0xE1A01006          @ 020506B8
    .word    0xE1A02006          @ 020506BC
    .word    0xE3A00001          @ 020506C0
    .word    0xEBFFF866          @ 020506C4
    .word    0xE28DD004          @ 020506C8
    .word    0xE8BD8078          @ 020506CC
    .word    0xE1A00005          @ 020506D0
    .word    0xEBFFF888          @ 020506D4
    .word    0xE59F3220          @ 020506D8
    .word    0xE1A00006          @ 020506DC
    .word    0xE1A01006          @ 020506E0
    .word    0xE1A02006          @ 020506E4
    .word    0xEBFFF85D          @ 020506E8
    .word    0xE28DD004          @ 020506EC
    .word    0xE8BD8078          @ 020506F0
    .word    0xE1D05EBA          @ 020506F4
    .word    0xE1C06EBA          @ 020506F8
    .word    0xE3550012          @ 020506FC
    .word    0x1A000031          @ 02050700
    .word    0xE2840C13          @ 02050704
    .word    0xE1D021B0          @ 02050708
    .word    0xE2023024          @ 0205070C
    .word    0xE3530024          @ 02050710
    .word    0x0A00002C          @ 02050714
    .word    0xE3822024          @ 02050718
    .word    0xE1C021B0          @ 0205071C
    .word    0xE59112D4          @ 02050720
    .word    0xE3A03001          @ 02050724
    .word    0xE2010703          @ 02050728
    .word    0xE3500703          @ 0205072C
    .word    0xE2010803          @ 02050730
    .word    0x03A06001          @ 02050734
    .word    0xE3500803          @ 02050738
    .word    0xE1A00806          @ 0205073C
    .word    0xE1A06820          @ 02050740
    .word    0xE2841E2E          @ 02050744
    .word    0xE59F01B4          @ 02050748
    .word    0x03A03000          @ 0205074C
    .word    0xE2811A01          @ 02050750
    .word    0xE3A02000          @ 02050754
    .word    0xE58D6000          @ 02050758
    .word    0xEBFF08A9          @ 0205075C
    .word    0xE3500002          @ 02050760
    .word    0x028DD004          @ 02050764
    .word    0x08BD8078          @ 02050768
    .word    0xE3500003          @ 0205076C
    .word    0x0A00000B          @ 02050770
    .word    0xE3500008          @ 02050774
    .word    0x1A000009          @ 02050778
    .word    0xE3A0000C          @ 0205077C
    .word    0xEBFFF85D          @ 02050780
    .word    0xE2840E2E          @ 02050784
    .word    0xE2801A01          @ 02050788
    .word    0xE59F3174          @ 0205078C
    .word    0xE1A02005          @ 02050790
    .word    0xE3A00001          @ 02050794
    .word    0xEBFFF831          @ 02050798
    .word    0xE28DD004          @ 0205079C
    .word    0xE8BD8078          @ 020507A0
    .word    0xE3A0000B          @ 020507A4
    .word    0xEBFFF853          @ 020507A8
    .word    0xE2840E2E          @ 020507AC
    .word    0xE59F3154          @ 020507B0
    .word    0xE1A02005          @ 020507B4
    .word    0xE2801A01          @ 020507B8
    .word    0xE3A00007          @ 020507BC
    .word    0xEBFFF827          @ 020507C0
    .word    0xE28DD004          @ 020507C4
    .word    0xE8BD8078          @ 020507C8
    .word    0xE3A00003          @ 020507CC
    .word    0xEBFFF849          @ 020507D0
    .word    0xE2840E2E          @ 020507D4
    .word    0xE2801A01          @ 020507D8
    .word    0xE59F312C          @ 020507DC
    .word    0xE1A02005          @ 020507E0
    .word    0xE3A00001          @ 020507E4
    .word    0xEBFFF81D          @ 020507E8
    .word    0xE28DD004          @ 020507EC
    .word    0xE8BD8078          @ 020507F0
    .word    0xE1A00005          @ 020507F4
    .word    0xEBFFF83F          @ 020507F8
    .word    0xE2841E2E          @ 020507FC
    .word    0xE59F310C          @ 02050800
    .word    0xE1A00006          @ 02050804
    .word    0xE2811A01          @ 02050808
    .word    0xE3A02001          @ 0205080C
    .word    0xEBFFF813          @ 02050810
    .word    0xE28DD004          @ 02050814
    .word    0xE8BD8078          @ 02050818
    .word    0xE1A00005          @ 0205081C
    .word    0xEBFFF835          @ 02050820
    .word    0xE2841E2E          @ 02050824
    .word    0xE1A00006          @ 02050828
    .word    0xE1A02006          @ 0205082C
    .word    0xE2811A01          @ 02050830
    .word    0xE2853D16          @ 02050834
    .word    0xEBFFF809          @ 02050838
    .word    0xE28DD004          @ 0205083C
    .word    0xE8BD8078          @ 02050840
    .word    0xE59F00CC          @ 02050844
    .word    0xEBFF073F          @ 02050848
    .word    0xE3500002          @ 0205084C
    .word    0x028DD004          @ 02050850
    .word    0x08BD8078          @ 02050854
    .word    0xE3500003          @ 02050858
    .word    0x0A00000A          @ 0205085C
    .word    0xE3500008          @ 02050860
    .word    0x1A000008          @ 02050864
    .word    0xE3A0000C          @ 02050868
    .word    0xEBFFF822          @ 0205086C
    .word    0xE3A00001          @ 02050870
    .word    0xE1A01006          @ 02050874
    .word    0xE1A02006          @ 02050878
    .word    0xE2803E59          @ 0205087C
    .word    0xEBFFF7F7          @ 02050880
    .word    0xE28DD004          @ 02050884
    .word    0xE8BD8078          @ 02050888
    .word    0xE3A0000B          @ 0205088C
    .word    0xEBFFF819          @ 02050890
    .word    0xE3A01000          @ 02050894
    .word    0xE59F307C          @ 02050898
    .word    0xE1A02001          @ 0205089C
    .word    0xE3A00007          @ 020508A0
    .word    0xEBFFF7EE          @ 020508A4
    .word    0xE28DD004          @ 020508A8
    .word    0xE8BD8078          @ 020508AC
loc_020508B0:
    mov      r0, #0xb                 @ 020508B0 0b00a0e3
    bl       timer_0204E8FC           @ 020508B4 10f8ffeb
    add      r0, r4, #0x1000          @ 020508B8 010a84e2
    ldrb     r2, [r0, #0x2de]         @ 020508BC de22d0e5
    mov      r0, #7                   @ 020508C0 0700a0e3
    mov      r1, #0                   @ 020508C4 0010a0e3
    mov      r3, #0x5a0               @ 020508C8 5a3ea0e3
    bl       sub_0204E864             @ 020508CC e4f7ffeb
    add      sp, sp, #4               @ 020508D0 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020508D4 7880bde8
loc_020508D8:
    mov      r0, #0xb                 @ 020508D8 0b00a0e3
    bl       timer_0204E8FC           @ 020508DC 06f8ffeb
    mov      r0, #7                   @ 020508E0 0700a0e3
    mov      r1, #0                   @ 020508E4 0010a0e3
    mov      r2, r1                   @ 020508E8 0120a0e1
    add      r3, r0, #0x5a0           @ 020508EC 5a3e80e2
    bl       sub_0204E864             @ 020508F0 dbf7ffeb
    add      sp, sp, #4               @ 020508F4 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020508F8 7880bde8
    .word    0x0000053C          @ 020508FC
    .word    0x00000542          @ 02050900
    .word    0x02050128          @ 02050904 | func pointer -> timer_02050128
    .word    0x00000563          @ 02050908
    .word    0x0000056C          @ 0205090C
    .word    0x00000574          @ 02050910
    .word    0x0000057C          @ 02050914
    .word    0x0204FB90          @ 02050918 | func pointer -> timer_0204FB90
    .word    0x0000059A          @ 0205091C

@ ======================================================================
@ sub_02050920  [arm]  addr=0x02050920 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0204E678, sub_0204E5A0, sub_0204E7C8, sub_020121E8, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050920:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02050920 f0412de9
    mov      r8, r2                   @ 02050924 0280a0e1
    mov      r7, r0                   @ 02050928 0070a0e1
    mov      r6, r1                   @ 0205092C 0160a0e1
    mov      r4, #0                   @ 02050930 0040a0e3
    bl       thunk_0204E678           @ 02050934 4ff7ffeb
    mov      r5, r0                   @ 02050938 0050a0e1
    mov      r0, r8                   @ 0205093C 0800a0e1
    bl       sub_0204E5A0             @ 02050940 16f7ffeb
    add      r1, r5, #0x600           @ 02050944 061c85e2
    add      r0, r5, #0x2000          @ 02050948 020a85e2
    str      r1, [r0, #0x2a0]         @ 0205094C a01280e5
    add      r1, r5, #0x2200          @ 02050950 221c85e2
    mov      r2, #0x400               @ 02050954 012ba0e3
    mov      r0, r4                   @ 02050958 0400a0e1
    strh     r2, [r1, #0xa4]          @ 0205095C b42ac1e1
    bl       sub_0204E7C8             @ 02050960 98f7ffeb
    mov      r1, #1                   @ 02050964 0110a0e3
    lsl      r0, r1, r0               @ 02050968 1100a0e1
    asr      r1, r0, #1               @ 0205096C c010a0e1
    add      r0, r5, #0x2200          @ 02050970 220c85e2
    strh     r1, [r0, #0xa6]          @ 02050974 b61ac0e1
    add      r0, r5, #0x1200          @ 02050978 120c85e2
    ldrh     r0, [r0, #0xd8]          @ 0205097C b80dd0e1
    cmp      r0, #0                   @ 02050980 000050e3
    bne      loc_0205098C             @ 02050984 0000001a
    bl       sub_020121E8             @ 02050988 1606ffeb
loc_0205098C:
    add      r1, r5, #0x2200          @ 0205098C 221c85e2
    strh     r0, [r1, #0xa8]          @ 02050990 b80ac1e1
    add      r0, r5, #0x1000          @ 02050994 010a85e2
    ldr      r0, [r0, #0x2d4]         @ 02050998 d40290e5
    mov      r1, #1                   @ 0205099C 0110a0e3
    and      r0, r0, #0x300000        @ 020509A0 030600e2
    cmp      r0, #0x300000            @ 020509A4 030650e3
    moveq    r1, #0                   @ 020509A8 0010a003
    add      r0, r5, #0x2200          @ 020509AC 220c85e2
    strh     r1, [r0, #0xb0]          @ 020509B0 b01bc0e1
    cmp      r7, #0                   @ 020509B4 000057e3
    add      r1, r5, #0xaa            @ 020509B8 aa1085e2
    mov      r2, #6                   @ 020509BC 0620a0e3
    bne      loc_020509CC             @ 020509C0 0100001a
    ldr      r0, [pc, #0x78]          @ 020509C4 78009fe5 | ptr 0x0211C2AC
    b        loc_020509D0             @ 020509C8 000000ea
loc_020509CC:
    mov      r0, r7                   @ 020509CC 0700a0e1
loc_020509D0:
    add      r1, r1, #0x2200          @ 020509D0 221c81e2
    bl       mi_cpu_copy8             @ 020509D4 c9ddfeeb
    cmp      r6, #0                   @ 020509D8 000056e3
    ldrne    r0, [pc, #0x64]          @ 020509DC 64009f15 | ptr 0x0211C2B4
    add      r1, r5, #0x2b4           @ 020509E0 ad1f85e2
    cmpne    r6, r0                   @ 020509E4 00005611
    mov      r2, #0x20                @ 020509E8 2020a0e3
    bne      loc_02050A08             @ 020509EC 0500001a
    ldr      r0, [pc, #0x50]          @ 020509F0 50009fe5 | ptr 0x0211C2B4
    add      r1, r1, #0x2000          @ 020509F4 021a81e2
    bl       mi_cpu_copy8             @ 020509F8 c0ddfeeb
    add      r0, r5, #0x2200          @ 020509FC 220c85e2
    strh     r4, [r0, #0xb2]          @ 02050A00 b24bc0e1
    b        loc_02050A38             @ 02050A04 0b0000ea
loc_02050A08:
    mov      r0, r6                   @ 02050A08 0600a0e1
    add      r1, r1, #0x2000          @ 02050A0C 021a81e2
    bl       mi_cpu_copy8             @ 02050A10 baddfeeb
    mov      r1, #0                   @ 02050A14 0010a0e3

@ ======================================================================
@ sub_02050A18  [arm]  addr=0x02050A18 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050A18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050A18:
    .arm
    ldrb     r0, [r6, r1]             @ 02050A18 0100d6e7
    cmp      r0, #0                   @ 02050A1C 000050e3
    beq      loc_02050A30             @ 02050A20 0200000a
    add      r1, r1, #1               @ 02050A24 011081e2
    cmp      r1, #0x20                @ 02050A28 200051e3
    blt      sub_02050A18             @ 02050A2C f9ffffba
loc_02050A30:
    add      r0, r5, #0x2200          @ 02050A30 220c85e2
    strh     r1, [r0, #0xb2]          @ 02050A34 b21bc0e1
loc_02050A38:
    add      r0, r5, #0x2000          @ 02050A38 020a85e2
    str      r4, [r0, #0x2e4]         @ 02050A3C e44280e5
    pop      {r4, r5, r6, r7, r8, pc} @ 02050A40 f081bde8
    .word    0x0211C2AC          @ 02050A44
    .word    0x0211C2B4          @ 02050A48

@ ======================================================================
@ timer_02050A4C  [arm]  addr=0x02050A4C size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204F0D4, timer_0204E9A4, sub_020056FC
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050A4C:
    .arm
    push     {r3, r4, r5, lr}         @ 02050A4C 38402de9
    mov      r5, r0                   @ 02050A50 0050a0e1
    bl       thunk_0204F0D4           @ 02050A54 9ef9ffeb
    ldrh     r1, [r5]                 @ 02050A58 b010d5e1
    mov      r4, r0                   @ 02050A5C 0040a0e1
    cmp      r1, #0x12                @ 02050A60 120051e3
    popne    {r3, r4, r5, pc}         @ 02050A64 3880bd18
    ldrh     r0, [r5, #2]             @ 02050A68 b200d5e1
    strh     r0, [r4, #0x24]          @ 02050A6C b402c4e1
    ldrh     r0, [r5, #2]             @ 02050A70 b200d5e1
    cmp      r0, #0                   @ 02050A74 000050e3
    bne      loc_02050A80             @ 02050A78 0000001a
    bl       timer_0204E9A4           @ 02050A7C c8f7ffeb
loc_02050A80:
    add      r0, r4, #4               @ 02050A80 040084e2
    bl       sub_020056FC             @ 02050A84 1cd3feeb
    pop      {r3, r4, r5, pc}         @ 02050A88 3880bde8

@ ======================================================================
@ timer_02050A8C  [arm]  addr=0x02050A8C size=0x68  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0204F0D4, timer_0204E9A4, sub_0204F2B8
@   - Called from 0 known site(s)
@ ======================================================================
timer_02050A8C:
    .arm
    push     {r4, r5, r6, lr}         @ 02050A8C 70402de9
    mov      r5, r0                   @ 02050A90 0050a0e1
    bl       thunk_0204F0D4           @ 02050A94 8ef9ffeb
    ldrh     r1, [r5]                 @ 02050A98 b010d5e1
    mov      r4, r0                   @ 02050A9C 0040a0e1
    cmp      r1, #0x12                @ 02050AA0 120051e3
    popne    {r4, r5, r6, pc}         @ 02050AA4 7080bd18
    ldrh     r0, [r5, #2]             @ 02050AA8 b200d5e1
    strh     r0, [r4, #0x24]          @ 02050AAC b402c4e1
    ldrh     r0, [r5, #2]             @ 02050AB0 b200d5e1
    cmp      r0, #0                   @ 02050AB4 000050e3
    bne      loc_02050AC0             @ 02050AB8 0000001a
    bl       timer_0204E9A4           @ 02050ABC b8f7ffeb
loc_02050AC0:
    ldrh     r0, [r4, #0x24]          @ 02050AC0 b402d4e1
    mov      r5, #0                   @ 02050AC4 0050a0e3
    cmp      r0, #0                   @ 02050AC8 000050e3
    beq      loc_02050AD4             @ 02050ACC 0000000a
    mvn      r5, #4                   @ 02050AD0 0450e0e3
loc_02050AD4:
    ldr      r6, [r4, #0x2c]          @ 02050AD4 2c6094e5
    mov      r1, #0                   @ 02050AD8 0010a0e3
    add      r0, r4, #0xc             @ 02050ADC 0c0084e2
    str      r1, [r4, #0x2c]          @ 02050AE0 2c1084e5
    bl       sub_0204F2B8             @ 02050AE4 f3f9ffeb
    mov      r0, r5                   @ 02050AE8 0500a0e1
    blx      r6                       @ 02050AEC 36ff2fe1
    pop      {r4, r5, r6, pc}         @ 02050AF0 7080bde8

@ ======================================================================
@ thunk_02050AF4  [arm]  addr=0x02050AF4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02050AF4:
    .arm
    ldr      r1, [pc, #4]             @ 02050AF4 04109fe5
    str      r0, [r1, #0x48]          @ 02050AF8 480081e5
    bx       lr                       @ 02050AFC 1eff2fe1
    .word    0x02164F88          @ 02050B00

@ ======================================================================
@ sub_02050B04  [arm]  addr=0x02050B04 size=0xBC  category=unknown
@   - Contains a loop
@   - Calls: mi_cpu_fill8, sub_02005764
@   - Called from 2 known site(s)
@ ======================================================================
sub_02050B04:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02050B04 f8432de9
    ldr      r1, [pc, #0xe4]          @ 02050B08 e4109fe5
    ldr      r2, [pc, #0xe0]          @ 02050B0C e0209fe5
    ldr      r1, [r1, #0x50]          @ 02050B10 501091e5
    str      r0, [r2, #0x4c]          @ 02050B14 4c0082e5
    cmp      r1, #0                   @ 02050B18 000051e3
    mov      r1, #0                   @ 02050B1C 0010a0e3
    str      r1, [r2, #0x50]          @ 02050B20 501082e5
    str      r1, [r2, #0x10]          @ 02050B24 101082e5
    str      r1, [r2, #0x2c]          @ 02050B28 2c1082e5
    str      r1, [r2, #0x70]          @ 02050B2C 701082e5
    str      r1, [r2, #0x74]          @ 02050B30 741082e5
    mov      r5, #0                   @ 02050B34 0050a0e3
    mov      r3, #1                   @ 02050B38 0130a0e3
    moveq    r3, r5                   @ 02050B3C 0530a001
    str      r1, [r2, #0x1c]          @ 02050B40 1c1082e5
    cmp      r3, #0                   @ 02050B44 000053e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02050B48 f883bd08
    ldr      r0, [pc, #0xa4]          @ 02050B4C a4009fe5
    mov      r2, #0x60                @ 02050B50 6020a0e3
    bl       mi_cpu_fill8             @ 02050B54 0bddfeeb
    ldr      r0, [pc, #0x9c]          @ 02050B58 9c009fe5 | ptr 0x0215C1E0
    ldr      r4, [r0, #8]             @ 02050B5C 084090e5
    cmp      r4, #0                   @ 02050B60 000054e3
    beq      loc_02050BB0             @ 02050B64 1100000a
loc_02050B68:
    ldr      r1, [r4, #0xa4]          @ 02050B68 a41094e5
    cmp      r1, #0                   @ 02050B6C 000051e3
    ldrne    r0, [r1]                 @ 02050B70 00009115
    cmpne    r0, #0                   @ 02050B74 00005013
    beq      loc_02050BA4             @ 02050B78 0900000a
    ldrb     r0, [r1, #8]             @ 02050B7C 0800d1e5
    cmp      r0, #0xa                 @ 02050B80 0a0050e3
    cmpne    r0, #0xb                 @ 02050B84 0b005013
    strbne   r5, [r1, #8]             @ 02050B88 0850c115
    ldr      r0, [r1, #4]             @ 02050B8C 040091e5
    cmp      r0, #0                   @ 02050B90 000050e3
    beq      loc_02050BA4             @ 02050B94 0200000a
    str      r5, [r1, #4]             @ 02050B98 045081e5
    ldr      r0, [r1]                 @ 02050B9C 000091e5
    bl       sub_02005764             @ 02050BA0 efd2feeb
loc_02050BA4:
    ldr      r4, [r4, #0x68]          @ 02050BA4 684094e5
    cmp      r4, #0                   @ 02050BA8 000054e3
    bne      loc_02050B68             @ 02050BAC edffff1a
loc_02050BB0:
    ldr      r4, [pc, #0x48]          @ 02050BB0 48409fe5
    ldr      sb, [pc, #0x38]          @ 02050BB4 38909fe5
    mov      r6, #0                   @ 02050BB8 0060a0e3
    mov      r8, #0x38                @ 02050BBC 3880a0e3

@ ======================================================================
@ sub_02050BC0  [arm]  addr=0x02050BC0 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02050BC0, sub_02077044
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050BC0:
    .arm
    mla      r7, r6, r8, r4           @ 02050BC0 964827e0
    ldrh     r0, [r7, #4]             @ 02050BC4 b400d7e1
    cmp      r0, #0                   @ 02050BC8 000050e3
    beq      loc_02050BE0             @ 02050BCC 0300000a
    ldr      r0, [r7, #0x34]          @ 02050BD0 340097e5
    ldr      r1, [sb, #0x44]          @ 02050BD4 441099e5
    blx      r1                       @ 02050BD8 31ff2fe1
    strh     r5, [r7, #4]             @ 02050BDC b450c7e1
loc_02050BE0:
    add      r6, r6, #1               @ 02050BE0 016086e2
    cmp      r6, #8                   @ 02050BE4 080056e3
    blt      sub_02050BC0             @ 02050BE8 f4ffffba
    bl       sub_02077044             @ 02050BEC 149900eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02050BF0 f883bde8
    .word    0x02164F88          @ 02050BF4
    .word    0x021650A0          @ 02050BF8
    .word    0x0215C1E0          @ 02050BFC
    .word    0x02165780          @ 02050C00

@ ======================================================================
@ sub_02050C04  [arm]  addr=0x02050C04 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020057D4, sub_02005934
@   - Called from 2 known site(s)
@ ======================================================================
sub_02050C04:
    .arm
    push     {r3, lr}                 @ 02050C04 08402de9
    ldr      r0, [pc, #0x18]          @ 02050C08 18009fe5
    ldr      r0, [r0, #0x24]          @ 02050C0C 240090e5
    cmp      r0, #0                   @ 02050C10 000050e3
    bne      loc_02050C20             @ 02050C14 0100001a
    bl       sub_020057D4             @ 02050C18 edd2feeb
    pop      {r3, pc}                 @ 02050C1C 0880bde8
loc_02050C20:
    bl       sub_02005934             @ 02050C20 43d3feeb
    pop      {r3, pc}                 @ 02050C24 0880bde8
    .word    0x02164F88          @ 02050C28
    .word    0xE12FFF1E          @ 02050C2C
    .word    0xE3A00001          @ 02050C30
    .word    0xE12FFF1E          @ 02050C34

@ ======================================================================
@ sub_02050C38  [arm]  addr=0x02050C38 size=0x218  category=unknown
@   - References strings: "[SDK+UBIQUITOUS:CPS]"
@   - Uses multiply instructions
@   - Calls: thunk_02000B64, os_get_tick, sub_0200747C, sub_020053CC, sub_02005764, sub_02006BC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050C38:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02050C38 f0412de9
    sub      sp, sp, #8               @ 02050C3C 08d04de2
    mov      r4, r0                   @ 02050C40 0040a0e1
    ldr      r0, [pc, #0x1b0]         @ 02050C44 b0019fe5 | string "[SDK+UBIQUITOUS:CPS]"
    ldr      r5, [pc, #0x1b0]         @ 02050C48 b0519fe5
    bl       thunk_02000B64           @ 02050C4C c4bffeeb
    ldr      r1, [r4, #0x18]          @ 02050C50 181094e5
    ldr      r0, [r4, #0x14]          @ 02050C54 140094e5
    cmp      r1, #0                   @ 02050C58 000051e3
    cmpeq    r0, #0                   @ 02050C5C 00005003
    mov      r6, #0                   @ 02050C60 0060a0e3
    bne      loc_02050C6C             @ 02050C64 0000001a
    bl       os_get_tick              @ 02050C68 73d7feeb
loc_02050C6C:
    str      r0, [r5, #0x78]          @ 02050C6C 780085e5
    str      r1, [r5, #0x7c]          @ 02050C70 7c1085e5
    ldr      r0, [pc, #0x188]         @ 02050C74 88019fe5
    ldr      r1, [pc, #0x188]         @ 02050C78 88119fe5
    str      r0, [r5, #0x80]          @ 02050C7C 800085e5
    ldr      r0, [pc, #0x184]         @ 02050C80 84019fe5
    str      r1, [r5, #0x84]          @ 02050C84 841085e5
    str      r0, [r5, #0x88]          @ 02050C88 880085e5
    str      r6, [r5, #0x8c]          @ 02050C8C 8c6085e5
    ldr      r1, [r4, #4]             @ 02050C90 041094e5
    cmp      r1, #0                   @ 02050C94 000051e3
    ldrne    r0, [r4, #8]             @ 02050C98 08009415
    cmpne    r0, #0                   @ 02050C9C 00005013
    strne    r1, [r5, #0x14]          @ 02050CA0 14108515
    strne    r0, [r5, #0x44]          @ 02050CA4 44008515
    ldreq    r0, [pc, #0x160]         @ 02050CA8 60019f05 | ptr 0x02050C2C
    streq    r0, [r5, #0x14]          @ 02050CAC 14008505
    streq    r0, [r5, #0x44]          @ 02050CB0 44008505
    ldr      r0, [r4]                 @ 02050CB4 000094e5
    str      r0, [r5, #0xc]           @ 02050CB8 0c0085e5
    ldr      r0, [r4, #0x24]          @ 02050CBC 240094e5
    cmp      r0, #0                   @ 02050CC0 000050e3
    ldreq    r0, [pc, #0x148]         @ 02050CC4 48019f05
    strh     r0, [r5, #4]             @ 02050CC8 b400c5e1
    ldr      r0, [r4, #0x28]          @ 02050CCC 280094e5
    str      r0, [r5, #0x38]          @ 02050CD0 380085e5
    ldr      r0, [r4, #0x2c]          @ 02050CD4 2c0094e5
    str      r0, [r5, #0x24]          @ 02050CD8 240085e5
    ldr      r0, [r4, #0xc]           @ 02050CDC 0c0094e5
    cmp      r0, #0                   @ 02050CE0 000050e3
    ldreq    r0, [pc, #0x124]         @ 02050CE4 24019f05 | ptr 0x02050C2C
    str      r0, [r5, #0x28]          @ 02050CE8 280085e5
    ldr      r0, [r4, #0x10]          @ 02050CEC 100094e5
    cmp      r0, #0                   @ 02050CF0 000050e3
    ldreq    r0, [pc, #0x11c]         @ 02050CF4 1c019f05 | ptr 0x02050C30
    str      r0, [r5, #0x18]          @ 02050CF8 180085e5
    ldr      r0, [r4, #0x1c]          @ 02050CFC 1c0094e5
    str      r0, [r5, #0x20]          @ 02050D00 200085e5
    ldr      r0, [r4, #0x20]          @ 02050D04 200094e5
    mov      r4, #0                   @ 02050D08 0040a0e3
    str      r0, [r5, #0x5c]          @ 02050D0C 5c0085e5
    str      r4, [r5, #0x64]          @ 02050D10 644085e5
    str      r4, [r5, #0x60]          @ 02050D14 604085e5
    ldr      r2, [r5, #0x80]          @ 02050D18 802095e5
    ldr      r0, [r5, #0x78]          @ 02050D1C 780095e5
    ldr      r1, [r5, #0x7c]          @ 02050D20 7c1095e5
    umull    r6, r3, r2, r0           @ 02050D24 926083e0
    mla      r3, r2, r1, r3           @ 02050D28 923123e0
    ldr      r1, [r5, #0x84]          @ 02050D2C 841095e5
    ldr      r2, [r5, #0x88]          @ 02050D30 882095e5
    mla      r3, r1, r0, r3           @ 02050D34 913023e0
    ldr      r1, [r5, #0x8c]          @ 02050D38 8c1095e5
    adds     r6, r2, r6               @ 02050D3C 066092e0
    ldr      r0, [pc, #0xd4]          @ 02050D40 d4009fe5
    adc      r2, r1, r3               @ 02050D44 0320a1e0
    umull    r0, r1, r2, r0           @ 02050D48 920081e0
    str      r6, [r5, #0x78]          @ 02050D4C 786085e5
    str      r2, [r5, #0x7c]          @ 02050D50 7c2085e5
    add      r1, r1, #0x400           @ 02050D54 011b81e2
    ldr      r0, [pc, #0xc0]          @ 02050D58 c0009fe5
    strh     r1, [r5, #6]             @ 02050D5C b610c5e1
    bl       sub_0200747C             @ 02050D60 c5d9feeb
    strb     r4, [r5, #1]             @ 02050D64 0140c5e5
    mov      r8, #0x800               @ 02050D68 028ba0e3
    ldr      r7, [pc, #0xb0]          @ 02050D6C b0709fe5
    ldr      r5, [pc, #0xb0]          @ 02050D70 b0509fe5 | ptr 0x02150068
    str      r8, [sp]                 @ 02050D74 00808de5
    ldr      r2, [r5]                 @ 02050D78 002095e5
    ldr      r1, [pc, #0xa8]          @ 02050D7C a8109fe5 | func pointer
    str      r2, [sp, #4]             @ 02050D80 04208de5
    ldr      r3, [pc, #0xa4]          @ 02050D84 a4309fe5
    mov      r0, r7                   @ 02050D88 0700a0e1
    mov      r2, r4                   @ 02050D8C 0420a0e1
    bl       sub_020053CC             @ 02050D90 8dd1feeb
    str      r8, [sp]                 @ 02050D94 00808de5
    ldr      r0, [r5]                 @ 02050D98 000095e5
    ldr      r6, [pc, #0x90]          @ 02050D9C 90609fe5
    str      r0, [sp, #4]             @ 02050DA0 04008de5
    ldr      r1, [pc, #0x8c]          @ 02050DA4 8c109fe5 | func pointer
    ldr      r3, [pc, #0x8c]          @ 02050DA8 8c309fe5
    mov      r0, r6                   @ 02050DAC 0600a0e1
    mov      r2, r4                   @ 02050DB0 0420a0e1
    bl       sub_020053CC             @ 02050DB4 84d1feeb
    mov      r0, r7                   @ 02050DB8 0700a0e1
    bl       sub_02005764             @ 02050DBC 68d2feeb
    mov      r0, r6                   @ 02050DC0 0600a0e1
    bl       sub_02005764             @ 02050DC4 66d2feeb
    ldr      r0, [pc, #0x70]          @ 02050DC8 70009fe5
    bl       sub_02006BC0             @ 02050DCC 7bd7feeb
    str      r8, [sp]                 @ 02050DD0 00808de5
    ldr      r0, [r5]                 @ 02050DD4 000095e5
    ldr      r1, [pc, #0x64]          @ 02050DD8 64109fe5 | func pointer
    sub      r0, r0, #1               @ 02050DDC 010040e2
    str      r0, [sp, #4]             @ 02050DE0 04008de5
    ldr      r0, [pc, #0x5c]          @ 02050DE4 5c009fe5
    ldr      r3, [pc, #0x5c]          @ 02050DE8 5c309fe5
    mov      r2, r4                   @ 02050DEC 0420a0e1
    bl       sub_020053CC             @ 02050DF0 75d1feeb
    add      sp, sp, #8               @ 02050DF4 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02050DF8 f081bde8
    .word    0x02000BC4          @ 02050DFC | ptr to string "[SDK+UBIQUITOUS:CPS]"
    .word    0x02164F88          @ 02050E00
    .word    0x6C078965          @ 02050E04
    .word    0x5D588B65          @ 02050E08
    .word    0x00269EC3          @ 02050E0C
    .word    0x02050C2C          @ 02050E10
    .word    0x000005B4          @ 02050E14
    .word    0x02050C30          @ 02050E18
    .word    0x00000F88          @ 02050E1C
    .word    0x02164FF0          @ 02050E20
    .word    0x021653C0          @ 02050E24
    .word    0x02150068          @ 02050E28
    .word    0x0205412C          @ 02050E2C | func pointer -> timer_0205412C
    .word    0x02167140          @ 02050E30
    .word    0x02165300          @ 02050E34
    .word    0x02054EA8          @ 02050E38 | func pointer -> sub_02054EA8
    .word    0x02166940          @ 02050E3C
    .word    0x02165018          @ 02050E40
    .word    0x020553DC          @ 02050E44 | func pointer -> timer_020553DC
    .word    0x02165240          @ 02050E48
    .word    0x02166140          @ 02050E4C

@ ======================================================================
@ sub_02050E50  [arm]  addr=0x02050E50 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02005698, sub_02005764, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_02050E50:
    .arm
    push     {r4, r5, r6, lr}         @ 02050E50 70402de9
    bl       os_disable_irq           @ 02050E54 26d9feeb
    ldr      r4, [pc, #0x3c]          @ 02050E58 3c409fe5
    mov      r5, r0                   @ 02050E5C 0050a0e1
    mov      r0, r4                   @ 02050E60 0400a0e1
    bl       sub_02005698             @ 02050E64 0bd2feeb
    movs     r6, r0                   @ 02050E68 0060b0e1
    ldreq    r1, [pc, #0x2c]          @ 02050E6C 2c109f05
    ldreq    r0, [r1, #0x58]          @ 02050E70 58009105
    cmpeq    r0, #0                   @ 02050E74 00005003
    bne      loc_02050E8C             @ 02050E78 0300001a
    mov      r2, #1                   @ 02050E7C 0120a0e3
    mov      r0, r4                   @ 02050E80 0400a0e1
    str      r2, [r1, #0x58]          @ 02050E84 582081e5
    bl       sub_02005764             @ 02050E88 35d2feeb
loc_02050E8C:
    mov      r0, r5                   @ 02050E8C 0500a0e1
    bl       os_restore_irq           @ 02050E90 1cd9feeb
    mov      r0, r6                   @ 02050E94 0600a0e1
    pop      {r4, r5, r6, pc}         @ 02050E98 7080bde8
    .word    0x02165300          @ 02050E9C
    .word    0x02164F88          @ 02050EA0

@ ======================================================================
@ thunk_02050EA4  [arm]  addr=0x02050EA4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02050EA4:
    .arm
    ldr      r1, [pc, #4]             @ 02050EA4 04109fe5
    str      r0, [r1, #0x34]          @ 02050EA8 340081e5
    bx       lr                       @ 02050EAC 1eff2fe1
    .word    0x02164F88          @ 02050EB0

@ ======================================================================
@ sub_02050EB4  [arm]  addr=0x02050EB4 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050E50, sub_0200565C, sub_020055C8, timer_02006D64, os_disable_irq, sub_02005698, sub_02005764, os_restore_irq ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050EB4:
    .arm
    push     {r3, r4, r5, lr}         @ 02050EB4 38402de9
    bl       sub_02050E50             @ 02050EB8 e4ffffeb
    ldr      r0, [pc, #0x64]          @ 02050EBC 64009fe5
    bl       sub_0200565C             @ 02050EC0 e5d1feeb
    ldr      r0, [pc, #0x60]          @ 02050EC4 60009fe5
    bl       sub_020055C8             @ 02050EC8 bed1feeb
    ldr      r0, [pc, #0x5c]          @ 02050ECC 5c009fe5
    bl       timer_02006D64           @ 02050ED0 a3d7feeb
    bl       os_disable_irq           @ 02050ED4 06d9feeb
    ldr      r4, [pc, #0x54]          @ 02050ED8 54409fe5
    mov      r5, r0                   @ 02050EDC 0050a0e1
    mov      r0, r4                   @ 02050EE0 0400a0e1
    bl       sub_02005698             @ 02050EE4 ebd1feeb
    cmp      r0, #0                   @ 02050EE8 000050e3
    bne      loc_02050EF8             @ 02050EEC 0100001a
    mov      r0, r4                   @ 02050EF0 0400a0e1
    bl       sub_02005764             @ 02050EF4 1ad2feeb
loc_02050EF8:
    mov      r0, r5                   @ 02050EF8 0500a0e1
    bl       os_restore_irq           @ 02050EFC 01d9feeb
    ldr      r0, [pc, #0x2c]          @ 02050F00 2c009fe5
    bl       sub_0200565C             @ 02050F04 d4d1feeb
    mov      r5, #0                   @ 02050F08 0050a0e3
    ldr      r4, [pc, #0x24]          @ 02050F0C 24409fe5
    mov      r0, r5                   @ 02050F10 0500a0e1
    str      r5, [r4, #0x54]          @ 02050F14 545084e5
    bl       sub_02050B04             @ 02050F18 f9feffeb
    str      r5, [r4, #0x20]          @ 02050F1C 205084e5
    str      r5, [r4, #0x5c]          @ 02050F20 5c5084e5
    pop      {r3, r4, r5, pc}         @ 02050F24 3880bde8
    .word    0x02165300          @ 02050F28
    .word    0x021653C0          @ 02050F2C
    .word    0x02165018          @ 02050F30
    .word    0x02165240          @ 02050F34
    .word    0x02164F88          @ 02050F38

@ ======================================================================
@ sub_02050F3C  [arm]  addr=0x02050F3C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005884
@   - Called from 1 known site(s)
@ ======================================================================
sub_02050F3C:
    .arm
    push     {r4, lr}                 @ 02050F3C 10402de9
    mov      r4, r0                   @ 02050F40 0040a0e1
    ldr      r2, [pc, #0x1c]          @ 02050F44 1c209fe5 | ptr 0x02150068
    ldr      r0, [pc, #0x1c]          @ 02050F48 1c009fe5
    mov      r1, r4                   @ 02050F4C 0410a0e1
    str      r4, [r2]                 @ 02050F50 004082e5
    bl       sub_02005884             @ 02050F54 4ad2feeb
    ldr      r0, [pc, #0x10]          @ 02050F58 10009fe5
    mov      r1, r4                   @ 02050F5C 0410a0e1
    bl       sub_02005884             @ 02050F60 47d2feeb
    pop      {r4, pc}                 @ 02050F64 1080bde8
    .word    0x02150068          @ 02050F68
    .word    0x021653C0          @ 02050F6C
    .word    0x02165300          @ 02050F70

@ ======================================================================
@ sub_02050F74  [arm]  addr=0x02050F74 size=0x98  category=unknown
@   - Contains a loop
@   - Calls: sub_02051018, sub_0205100C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02050F74:
    .arm
    push     {r4, lr}                 @ 02050F74 10402de9
    ands     lr, r0, #3               @ 02050F78 03e010e2
    mov      r4, #0                   @ 02050F7C 0040a0e3
    beq      loc_02050FE4             @ 02050F80 1700000a
    bic      r3, r0, #3               @ 02050F84 0330c0e3
    cmp      lr, #1                   @ 02050F88 01005ee3
    add      r0, r3, #4               @ 02050F8C 040083e2
    ldr      ip, [r3]                 @ 02050F90 00c093e5
    beq      loc_02050FA4             @ 02050F94 0200000a
    cmp      lr, #2                   @ 02050F98 02005ee3
    beq      loc_02050FBC             @ 02050F9C 0600000a
    b        loc_02050FD8             @ 02050FA0 0c0000ea
loc_02050FA4:
    cmp      r1, #3                   @ 02050FA4 030051e3
    bic      r3, ip, #0xff            @ 02050FA8 ff30cce3
    addlo    r1, r1, #1               @ 02050FAC 01108132
    blo      sub_02051018             @ 02050FB0 1800003a
    sub      r1, r1, #3               @ 02050FB4 031041e2
    b        loc_02050FE0             @ 02050FB8 080000ea
loc_02050FBC:
    sub      r3, r4, #0x10000         @ 02050FBC 013844e2
    cmp      r1, #2                   @ 02050FC0 020051e3
    and      r3, ip, r3               @ 02050FC4 03300ce0
    addlo    r1, r1, #2               @ 02050FC8 02108132
    blo      sub_02051018             @ 02050FCC 1100003a
    sub      r1, r1, #2               @ 02050FD0 021041e2
    b        loc_02050FE0             @ 02050FD4 010000ea
loc_02050FD8:
    and      r3, ip, #0xff000000      @ 02050FD8 ff340ce2
    sub      r1, r1, #1               @ 02050FDC 011041e2
loc_02050FE0:
    mov      r4, r3                   @ 02050FE0 0340a0e1
loc_02050FE4:
    cmp      r1, #4                   @ 02050FE4 040051e3
    blo      sub_0205100C             @ 02050FE8 0700003a
loc_02050FEC:
    ldr      r3, [r0]                 @ 02050FEC 003090e5
    sub      r1, r1, #4               @ 02050FF0 041041e2
    add      r4, r4, r3               @ 02050FF4 034084e0
    cmp      r4, r3                   @ 02050FF8 030054e1
    addlo    r4, r4, #1               @ 02050FFC 01408432
    cmp      r1, #4                   @ 02051000 040051e3
    add      r0, r0, #4               @ 02051004 040080e2
    bhs      loc_02050FEC             @ 02051008 f7ffff2a

@ ======================================================================
@ sub_0205100C  [arm]  addr=0x0205100C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205100C:
    .arm
    cmp      r1, #0                   @ 0205100C 000051e3
    beq      loc_02051040             @ 02051010 0a00000a
    ldr      r3, [r0]                 @ 02051014 003090e5

@ ======================================================================
@ sub_02051018  [arm]  addr=0x02051018 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051018:
    .arm
    cmp      r1, #1                   @ 02051018 010051e3
    andeq    r3, r3, #0xff            @ 0205101C ff300302
    beq      loc_02051034             @ 02051020 0300000a
    cmp      r1, #2                   @ 02051024 020051e3
    lsleq    r0, r3, #0x10            @ 02051028 0308a001
    lsreq    r3, r0, #0x10            @ 0205102C 2038a001
    bicne    r3, r3, #0xff000000      @ 02051030 ff34c313
loc_02051034:
    add      r4, r4, r3               @ 02051034 034084e0
    cmp      r4, r3                   @ 02051038 030054e1
    addlo    r4, r4, #1               @ 0205103C 01408432
loc_02051040:
    lsl      r0, r4, #0x10            @ 02051040 0408a0e1
    lsr      r1, r4, #0x10            @ 02051044 2418a0e1
    add      r1, r1, r0, lsr #16      @ 02051048 201881e0
    lsl      r0, r1, #0x10            @ 0205104C 0108a0e1
    lsr      r1, r1, #0x10            @ 02051050 2118a0e1
    add      r1, r1, r0, lsr #16      @ 02051054 201881e0
    tst      lr, #1                   @ 02051058 01001ee3
    lsleq    r0, r1, #8               @ 0205105C 0104a001
    andeq    r0, r0, #0xff00          @ 02051060 ff0c0002
    addeq    r1, r0, r1, lsr #8       @ 02051064 21148000
    add      r1, r1, r2               @ 02051068 021081e0
    lsl      r0, r1, #0x10            @ 0205106C 0108a0e1
    lsr      r1, r1, #0x10            @ 02051070 2118a0e1
    add      r0, r1, r0, lsr #16      @ 02051074 200881e0
    pop      {r4, pc}                 @ 02051078 1080bde8

@ ======================================================================
@ sub_0205107C  [arm]  addr=0x0205107C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0205107C:
    .arm
    ldr      r1, [pc, #8]             @ 0205107C 08109fe5
    eors     r0, r0, r1               @ 02051080 010030e0
    moveq    r0, r1                   @ 02051084 0100a001
    bx       lr                       @ 02051088 1eff2fe1
    .word    0x0000FFFF          @ 0205108C

@ ======================================================================
@ sub_02051090  [arm]  addr=0x02051090 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050F74, sub_0205107C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02051090:
    .arm
    push     {r3, lr}                 @ 02051090 08402de9
    mov      r2, #0                   @ 02051094 0020a0e3
    bl       sub_02050F74             @ 02051098 b5ffffeb
    lsl      r0, r0, #0x10            @ 0205109C 0008a0e1
    lsr      r0, r0, #0x10            @ 020510A0 2008a0e1
    bl       sub_0205107C             @ 020510A4 f4ffffeb
    pop      {r3, pc}                 @ 020510A8 0880bde8

@ ======================================================================
@ sub_020510AC  [arm]  addr=0x020510AC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050F74
@   - Called from 2 known site(s)
@ ======================================================================
sub_020510AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020510AC 38402de9
    mov      r4, r2                   @ 020510B0 0240a0e1
    mov      r2, r3                   @ 020510B4 0320a0e1
    mov      r5, r1                   @ 020510B8 0150a0e1
    bl       sub_02050F74             @ 020510BC acffffeb
    mov      r2, r0                   @ 020510C0 0020a0e1
    add      r0, r4, #0xc             @ 020510C4 0c0084e2
    mov      r1, #8                   @ 020510C8 0810a0e3
    bl       sub_02050F74             @ 020510CC a8ffffeb
    add      r1, r0, r5               @ 020510D0 051080e0
    tst      r1, #0x10000             @ 020510D4 010811e3
    addne    r0, r1, #1               @ 020510D8 01008112
    lslne    r0, r0, #0x10            @ 020510DC 0008a011
    lsrne    r1, r0, #0x10            @ 020510E0 2018a011
    ldr      r0, [pc, #0xc]           @ 020510E4 0c009fe5
    cmp      r1, r0                   @ 020510E8 000051e1
    movne    r0, #1                   @ 020510EC 0100a013
    moveq    r0, #0                   @ 020510F0 0000a003
    pop      {r3, r4, r5, pc}         @ 020510F4 3880bde8
    .word    0x0000FFFF          @ 020510F8

@ ======================================================================
@ sub_020510FC  [arm]  addr=0x020510FC size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020510FC:
    .arm
    mov      ip, #1                   @ 020510FC 01c0a0e3
    sub      r1, ip, #2               @ 02051100 02104ce2
    cmp      r0, r1                   @ 02051104 010050e1
    subne    r1, ip, #0x81000000      @ 02051108 81144c12
    cmpne    r0, r1                   @ 0205110C 01005011
    beq      loc_02051130             @ 02051110 0600000a
    ldr      r1, [pc, #0x1c]          @ 02051114 1c109fe5
    ldr      r3, [r1, #0x10]          @ 02051118 103091e5
    ldr      r1, [r1, #0x50]          @ 0205111C 501091e5
    and      r2, r0, r3               @ 02051120 032000e0
    and      r0, r1, r3               @ 02051124 030001e0
    cmp      r2, r0                   @ 02051128 000052e1
    movne    ip, #0                   @ 0205112C 00c0a013
loc_02051130:
    mov      r0, ip                   @ 02051130 0c00a0e1
    bx       lr                       @ 02051134 1eff2fe1
    .word    0x02164F88          @ 02051138

@ ======================================================================
@ sub_0205113C  [arm]  addr=0x0205113C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020510FC
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205113C:
    .arm
    push     {r4, lr}                 @ 0205113C 10402de9
    mov      r4, r0                   @ 02051140 0040a0e1
    bl       sub_020510FC             @ 02051144 ecffffeb
    cmp      r0, #0                   @ 02051148 000050e3
    ldreq    r0, [pc, #8]             @ 0205114C 08009f05
    ldreq    r4, [r0, #0x2c]          @ 02051150 2c409005
    mov      r0, r4                   @ 02051154 0400a0e1
    pop      {r4, pc}                 @ 02051158 1080bde8
    .word    0x02164F88          @ 0205115C

@ ======================================================================
@ sub_02051160  [arm]  addr=0x02051160 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020510FC
@   - Called from 3 known site(s)
@ ======================================================================
sub_02051160:
    .arm
    push     {r3, r4, r5, lr}         @ 02051160 38402de9
    mov      r5, r0                   @ 02051164 0050a0e1
    mov      r4, #0                   @ 02051168 0040a0e3
    bl       sub_020510FC             @ 0205116C e2ffffeb
    cmp      r0, #0                   @ 02051170 000050e3
    beq      loc_02051190             @ 02051174 0500000a
    ldr      r0, [pc, #0x18]          @ 02051178 18009fe5
    ldr      r0, [r0, #0x10]          @ 0205117C 100090e5
    mvn      r1, r0                   @ 02051180 0010e0e1
    and      r0, r1, r5               @ 02051184 050001e0
    cmp      r1, r0                   @ 02051188 000051e1
    moveq    r4, #1                   @ 0205118C 0140a003
loc_02051190:
    mov      r0, r4                   @ 02051190 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02051194 3880bde8
    .word    0x02164F88          @ 02051198

@ ======================================================================
@ sub_0205119C  [arm]  addr=0x0205119C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_0205119C:
    .arm
    and      r0, r0, #0xf0000000      @ 0205119C 0f0200e2
    cmp      r0, #0xe0000000          @ 020511A0 0e0250e3
    moveq    r0, #1                   @ 020511A4 0100a003
    movne    r0, #0                   @ 020511A8 0000a013
    bx       lr                       @ 020511AC 1eff2fe1

@ ======================================================================
@ sub_020511B0  [arm]  addr=0x020511B0 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051160, sub_0205119C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020511B0:
    .arm
    push     {r4, r5, r6, lr}         @ 020511B0 70402de9
    ldr      r1, [pc, #0x6c]          @ 020511B4 6c109fe5
    mov      r4, #1                   @ 020511B8 0140a0e3
    ldr      r1, [r1, #0x50]          @ 020511BC 501091e5
    mov      r6, r0                   @ 020511C0 0060a0e1
    cmp      r1, #0                   @ 020511C4 000051e3
    mov      r0, r4                   @ 020511C8 0400a0e1
    cmpne    r6, r1                   @ 020511CC 01005611
    movne    r0, #0                   @ 020511D0 0000a013
    mov      r5, r4                   @ 020511D4 0450a0e1
    mov      r2, r4                   @ 020511D8 0420a0e1
    cmp      r0, #0                   @ 020511DC 000050e3
    bne      loc_020511F0             @ 020511E0 0200001a
    ldr      r0, [pc, #0x40]          @ 020511E4 40009fe5
    cmp      r6, r0                   @ 020511E8 000056e1
    movne    r2, #0                   @ 020511EC 0020a013
loc_020511F0:
    cmp      r2, #0                   @ 020511F0 000052e3
    bne      loc_02051208             @ 020511F4 0300001a
    mov      r0, r6                   @ 020511F8 0600a0e1
    bl       sub_02051160             @ 020511FC d7ffffeb
    cmp      r0, #0                   @ 02051200 000050e3
    moveq    r5, #0                   @ 02051204 0050a003
loc_02051208:
    cmp      r5, #0                   @ 02051208 000055e3
    bne      loc_02051220             @ 0205120C 0300001a
    mov      r0, r6                   @ 02051210 0600a0e1
    bl       sub_0205119C             @ 02051214 e0ffffeb
    cmp      r0, #0                   @ 02051218 000050e3
    moveq    r4, #0                   @ 0205121C 0040a003
loc_02051220:
    mov      r0, r4                   @ 02051220 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02051224 7080bde8
    .word    0x02164F88          @ 02051228
    .word    0x7F000001          @ 0205122C

@ ======================================================================
@ sub_02051230  [arm]  addr=0x02051230 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051230:
    .arm
    mov      ip, #0                   @ 02051230 00c0a0e3

@ ======================================================================
@ sub_02051234  [arm]  addr=0x02051234 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051234
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051234:
    .arm
    ldrh     r3, [r0], #2             @ 02051234 b230d0e0
    ldrh     r2, [r1], #2             @ 02051238 b220d1e0
    cmp      r3, r2                   @ 0205123C 020053e1
    movne    r0, #1                   @ 02051240 0100a013
    bxne     lr                       @ 02051244 1eff2f11
    add      ip, ip, #1               @ 02051248 01c08ce2
    cmp      ip, #3                   @ 0205124C 03005ce3
    blt      sub_02051234             @ 02051250 f7ffffba
    mov      r0, #0                   @ 02051254 0000a0e3
    bx       lr                       @ 02051258 1eff2fe1

@ ======================================================================
@ sub_0205125C  [arm]  addr=0x0205125C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008260, sub_0204F1A0
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205125C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205125C f8402de9
    mov      r7, r0                   @ 02051260 0070a0e1
    mov      r6, r1                   @ 02051264 0160a0e1
    mov      r5, r2                   @ 02051268 0250a0e1
    ldr      r0, [pc, #0x3c]          @ 0205126C 3c009fe5 | ptr 0x02150090
    add      r1, r7, #6               @ 02051270 061087e2
    mov      r2, #6                   @ 02051274 0620a0e3
    mov      r4, r3                   @ 02051278 0340a0e1
    bl       sub_02008260             @ 0205127C f7dbfeeb
    mov      r0, r7                   @ 02051280 0700a0e1
    mov      r3, r5                   @ 02051284 0530a0e1
    add      r1, r7, #6               @ 02051288 061087e2
    sub      r2, r6, #6               @ 0205128C 062046e2
    str      r4, [sp]                 @ 02051290 00408de5
    bl       sub_0204F1A0             @ 02051294 c1f7ffeb
    cmp      r0, #0                   @ 02051298 000050e3
    mov      r1, #1                   @ 0205129C 0110a0e3
    ldr      r0, [pc, #0xc]           @ 020512A0 0c009fe5
    movge    r1, #0                   @ 020512A4 0010a0a3
    strb     r1, [r0]                 @ 020512A8 0010c0e5
    pop      {r3, r4, r5, r6, r7, pc} @ 020512AC f880bde8
    .word    0x02150090          @ 020512B0
    .word    0x02164F88          @ 020512B4

@ ======================================================================
@ sub_020512B8  [arm]  addr=0x020512B8 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020513B8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020512B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020512B8 f8432de9
    ldr      ip, [pc, #0x1cc]         @ 020512BC ccc19fe5
    mov      r6, r0                   @ 020512C0 0060a0e1
    ldr      r7, [ip, #0x20]          @ 020512C4 20709ce5
    mov      r5, r2                   @ 020512C8 0250a0e1
    cmp      r7, #0                   @ 020512CC 000057e3
    ldrne    r0, [ip, #0x5c]          @ 020512D0 5c009c15
    mov      r4, r3                   @ 020512D4 0340a0e1
    cmpne    r0, #0                   @ 020512D8 00005013
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020512DC f883bd08
    ldr      r0, [sp, #0x24]          @ 020512E0 24009de5
    add      r0, r4, r0               @ 020512E4 000084e0
    cmp      r0, #8                   @ 020512E8 080050e3
    poplo    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020512EC f883bd38
    ldr      r2, [pc, #0x19c]         @ 020512F0 9c219fe5
    cmp      r0, r2                   @ 020512F4 020050e1
    pophi    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020512F8 f883bd88
    ldr      r2, [pc, #0x194]         @ 020512FC 94219fe5 | ptr 0x02150090
    ldrb     r8, [r5]                 @ 02051300 0080d5e5
    ldrb     r3, [r2]                 @ 02051304 0030d2e5
    cmp      r8, r3                   @ 02051308 030058e1
    ldrbeq   r8, [r5, #1]             @ 0205130C 0180d505
    ldrbeq   r3, [r2, #1]             @ 02051310 0130d205
    cmpeq    r8, r3                   @ 02051314 03005801
    ldrbeq   r3, [r5, #2]             @ 02051318 0230d505
    ldrbeq   r2, [r2, #2]             @ 0205131C 0220d205
    cmpeq    r3, r2                   @ 02051320 02005301
    ldrbeq   r2, [r5, #6]             @ 02051324 0620d505
    cmpeq    r2, #8                   @ 02051328 08005203
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205132C f883bd18
    ldrb     r2, [r5, #7]             @ 02051330 0720d5e5
    cmp      r2, #0                   @ 02051334 000052e3
    beq      loc_02051344             @ 02051338 0100000a
    cmp      r2, #6                   @ 0205133C 060052e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02051340 f883bd18
loc_02051344:
    add      r0, r0, #9               @ 02051344 090080e2
    bic      r0, r0, #1               @ 02051348 0100c0e3
    ldr      sb, [ip, #0x60]          @ 0205134C 60909ce5
    ldr      r8, [ip, #0x60]          @ 02051350 60809ce5
    ldr      r3, [ip, #0x64]          @ 02051354 64309ce5
    lsl      r0, r0, #0x10            @ 02051358 0008a0e1
    cmp      r8, r3                   @ 0205135C 030058e1
    lsr      r2, r0, #0x10            @ 02051360 2028a0e1
    add      r8, sb, r0, lsr #16      @ 02051364 208889e0
    bhs      loc_02051378             @ 02051368 0200002a
    ldr      r0, [ip, #0x64]          @ 0205136C 64009ce5
    cmp      r0, r8                   @ 02051370 080050e1
    popls    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02051374 f883bd98
loc_02051378:
    ldr      r0, [pc, #0x110]         @ 02051378 10019fe5
    ldr      r3, [r0, #0x5c]          @ 0205137C 5c3090e5
    cmp      r8, r3                   @ 02051380 030058e1
    bne      loc_0205139C             @ 02051384 0400001a
    ldr      r3, [r0, #0x64]          @ 02051388 643090e5
    mov      r8, #0                   @ 0205138C 0080a0e3
    cmp      r3, #0                   @ 02051390 000053e3
    bne      sub_020513B8             @ 02051394 0700001a
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02051398 f883bde8
loc_0205139C:
    ldr      r3, [r0, #0x5c]          @ 0205139C 5c3090e5
    cmp      r8, r3                   @ 020513A0 030058e1
    bls      sub_020513B8             @ 020513A4 0300009a
    ldr      r3, [r0, #0x64]          @ 020513A8 643090e5
    mov      r8, r2                   @ 020513AC 0280a0e1
    cmp      r3, r2                   @ 020513B0 020053e1
    popls    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020513B4 f883bd98

@ ======================================================================
@ sub_020513B8  [arm]  addr=0x020513B8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020513F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020513B8:
    .arm
    ldr      sb, [r0, #0x60]          @ 020513B8 609090e5
    ldr      r3, [r0, #0x5c]          @ 020513BC 5c3090e5
    add      sb, sb, r2               @ 020513C0 029089e0
    cmp      sb, r3                   @ 020513C4 030059e1
    bls      sub_020513F4             @ 020513C8 0900009a
    ldr      sb, [r0, #0x5c]          @ 020513CC 5c9090e5
    ldr      r3, [r0, #0x60]          @ 020513D0 603090e5
    sub      r3, sb, r3               @ 020513D4 033049e0
    cmp      r3, #2                   @ 020513D8 020053e3
    ldrhs    r0, [r0, #0x60]          @ 020513DC 60009025
    movhs    r3, #0                   @ 020513E0 0030a023
    strhhs   r3, [r7, r0]             @ 020513E4 b0308721
    ldr      r0, [pc, #0xa0]          @ 020513E8 a0009fe5
    mov      r3, #0                   @ 020513EC 0030a0e3
    str      r3, [r0, #0x60]          @ 020513F0 603080e5

@ ======================================================================
@ sub_020513F4  [arm]  addr=0x020513F4 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008260
@   - Called from 1 known site(s)
@ ======================================================================
sub_020513F4:
    .arm
    ldr      sb, [pc, #0x94]          @ 020513F4 94909fe5
    mov      r0, r1                   @ 020513F8 0100a0e1
    ldr      ip, [sb, #0x20]          @ 020513FC 20c099e5
    ldr      r3, [sb, #0x60]          @ 02051400 603099e5
    mov      r7, #6                   @ 02051404 0670a0e3
    strh     r2, [ip, r3]             @ 02051408 b3208ce1
    ldr      r3, [sb, #0x20]          @ 0205140C 203099e5
    ldr      r1, [sb, #0x60]          @ 02051410 601099e5
    mov      r2, r7                   @ 02051414 0720a0e1
    add      r1, r3, r1               @ 02051418 011083e0
    add      r1, r1, #2               @ 0205141C 021081e2
    bl       sub_02008260             @ 02051420 8edbfeeb
    ldr      r2, [sb, #0x20]          @ 02051424 202099e5
    ldr      r1, [sb, #0x60]          @ 02051428 601099e5
    mov      r0, r6                   @ 0205142C 0600a0e1
    add      r1, r2, r1               @ 02051430 011082e0
    mov      r2, r7                   @ 02051434 0720a0e1
    add      r1, r1, #8               @ 02051438 081081e2
    bl       sub_02008260             @ 0205143C 87dbfeeb
    ldr      r2, [sb, #0x20]          @ 02051440 202099e5
    ldr      r1, [sb, #0x60]          @ 02051444 601099e5
    add      r0, r5, #6               @ 02051448 060085e2
    add      r1, r2, r1               @ 0205144C 011082e0
    add      r1, r1, #0xe             @ 02051450 0e1081e2
    sub      r2, r4, #6               @ 02051454 062044e2
    bl       sub_02008260             @ 02051458 80dbfeeb
    ldr      r0, [sp, #0x20]          @ 0205145C 20009de5
    cmp      r0, #0                   @ 02051460 000050e3
    ldrne    r2, [sp, #0x24]          @ 02051464 24209d15
    cmpne    r2, #0                   @ 02051468 00005213
    beq      loc_02051488             @ 0205146C 0500000a
    ldr      r3, [sb, #0x20]          @ 02051470 203099e5
    ldr      r1, [sb, #0x60]          @ 02051474 601099e5
    add      r1, r3, r1               @ 02051478 011083e0
    add      r1, r1, #8               @ 0205147C 081081e2
    add      r1, r1, r4               @ 02051480 041081e0
    bl       sub_02008260             @ 02051484 75dbfeeb
loc_02051488:
    str      r8, [sb, #0x60]          @ 02051488 608089e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205148C f883bde8
    .word    0x02164F88          @ 02051490
    .word    0x000005E4          @ 02051494
    .word    0x02150090          @ 02051498

@ ======================================================================
@ sub_0205149C  [arm]  addr=0x0205149C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020512B8, sub_02005698, sub_02005764
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205149C:
    .arm
    push     {r4, lr}                 @ 0205149C 10402de9
    sub      sp, sp, #8               @ 020514A0 08d04de2
    mov      r4, #0                   @ 020514A4 0040a0e3
    str      r4, [sp]                 @ 020514A8 00408de5
    str      r4, [sp, #4]             @ 020514AC 04408de5
    bl       sub_020512B8             @ 020514B0 80ffffeb
    ldr      r4, [pc, #0x30]          @ 020514B4 30409fe5
    ldr      r0, [r4, #0x54]          @ 020514B8 540094e5
    cmp      r0, #0                   @ 020514BC 000050e3
    addeq    sp, sp, #8               @ 020514C0 08d08d02
    popeq    {r4, pc}                 @ 020514C4 1080bd08
    ldr      r0, [r4, #0x54]          @ 020514C8 540094e5
    bl       sub_02005698             @ 020514CC 71d0feeb
    cmp      r0, #0                   @ 020514D0 000050e3
    addne    sp, sp, #8               @ 020514D4 08d08d12
    popne    {r4, pc}                 @ 020514D8 1080bd18
    ldr      r0, [r4, #0x54]          @ 020514DC 540094e5
    bl       sub_02005764             @ 020514E0 9fd0feeb
    add      sp, sp, #8               @ 020514E4 08d08de2
    pop      {r4, pc}                 @ 020514E8 1080bde8
    .word    0x02164F88          @ 020514EC

@ ======================================================================
@ sub_020514F0  [arm]  addr=0x020514F0 size=0xCC  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020514F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020514F0 f8412de9
    sub      sp, sp, #4               @ 020514F4 04d04de2
    mov      r5, r0                   @ 020514F8 0050a0e1
    bl       os_disable_irq           @ 020514FC 7cd7feeb
    ldr      r7, [pc, #0xac]          @ 02051500 ac709fe5
    mov      r4, r0                   @ 02051504 0040a0e1
    ldr      r1, [r7, #0x64]          @ 02051508 641097e5
    ldr      r0, [r7, #0x60]          @ 0205150C 600097e5
    cmp      r1, r0                   @ 02051510 000051e1
    bne      loc_0205154C             @ 02051514 0c00001a
    ldr      r6, [pc, #0x98]          @ 02051518 98609fe5 | ptr 0x0215C1E0
    mov      r8, #0                   @ 0205151C 0080a0e3
loc_02051520:
    ldr      r1, [r6, #4]             @ 02051520 041096e5
    mov      r0, r8                   @ 02051524 0800a0e1
    str      r1, [sp]                 @ 02051528 00108de5
    ldr      r1, [sp]                 @ 0205152C 00109de5
    str      r1, [r7, #0x54]          @ 02051530 541087e5
    bl       sub_020056AC             @ 02051534 5cd0feeb
    str      r8, [r7, #0x54]          @ 02051538 548087e5
    ldr      r1, [r7, #0x64]          @ 0205153C 641097e5
    ldr      r0, [r7, #0x60]          @ 02051540 600097e5
    cmp      r1, r0                   @ 02051544 000051e1
    beq      loc_02051520             @ 02051548 f4ffff0a
loc_0205154C:
    mov      r0, r4                   @ 0205154C 0400a0e1
    bl       os_restore_irq           @ 02051550 6cd7feeb
    ldr      r0, [pc, #0x58]          @ 02051554 58009fe5
    mov      r3, #0                   @ 02051558 0030a0e3
    ldr      r6, [r0, #0x20]          @ 0205155C 206090e5
    mov      r1, r3                   @ 02051560 0310a0e1
loc_02051564:
    ldr      r4, [r0, #0x5c]          @ 02051564 5c4090e5
    ldr      r2, [r0, #0x64]          @ 02051568 642090e5
    sub      r2, r4, r2               @ 0205156C 022044e0
    cmp      r2, #2                   @ 02051570 020052e3
    strlo    r3, [r0, #0x64]          @ 02051574 64308035
    ldr      r2, [r0, #0x64]          @ 02051578 642090e5
    ldrh     r2, [r6, r2]             @ 0205157C b22096e1
    cmp      r2, #0                   @ 02051580 000052e3
    streq    r1, [r0, #0x64]          @ 02051584 64108005
    cmp      r2, #0                   @ 02051588 000052e3
    beq      loc_02051564             @ 0205158C f4ffff0a
    sub      r1, r2, #2               @ 02051590 021042e2
    ldr      r0, [pc, #0x18]          @ 02051594 18009fe5
    str      r1, [r5]                 @ 02051598 001085e5
    ldr      r1, [r0, #0x20]          @ 0205159C 201090e5
    ldr      r0, [r0, #0x64]          @ 020515A0 640090e5
    add      r0, r1, r0               @ 020515A4 000081e0
    add      r0, r0, #2               @ 020515A8 020080e2
    add      sp, sp, #4               @ 020515AC 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020515B0 f881bde8
    .word    0x02164F88          @ 020515B4
    .word    0x0215C1E0          @ 020515B8

@ ======================================================================
@ sub_020515BC  [arm]  addr=0x020515BC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020515BC:
    .arm
    push     {r3, lr}                 @ 020515BC 08402de9
    bl       os_disable_irq           @ 020515C0 4bd7feeb
    ldr      r1, [pc, #0x30]          @ 020515C4 30109fe5
    ldr      ip, [r1, #0x64]          @ 020515C8 64c091e5
    ldr      r3, [r1, #0x20]          @ 020515CC 203091e5
    ldr      r2, [r1, #0x64]          @ 020515D0 642091e5
    ldrh     r2, [r3, r2]             @ 020515D4 b22093e1
    add      r2, ip, r2               @ 020515D8 02208ce0
    str      r2, [r1, #0x64]          @ 020515DC 642081e5
    ldr      r3, [r1, #0x64]          @ 020515E0 643091e5
    ldr      r2, [r1, #0x5c]          @ 020515E4 5c2091e5
    cmp      r3, r2                   @ 020515E8 020053e1
    movhs    r2, #0                   @ 020515EC 0020a023
    strhs    r2, [r1, #0x64]          @ 020515F0 64208125
    bl       os_restore_irq           @ 020515F4 43d7feeb
    pop      {r3, pc}                 @ 020515F8 0880bde8
    .word    0x02164F88          @ 020515FC

@ ======================================================================
@ sub_02051600  [arm]  addr=0x02051600 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02051160, sub_0205119C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02051600:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02051600 f0412de9
    mov      r8, r0                   @ 02051604 0080a0e1
    bl       os_disable_irq           @ 02051608 39d7feeb
    ldr      r1, [pc, #0x9c]          @ 0205160C 9c109fe5
    mov      r5, r0                   @ 02051610 0050a0e1
    cmp      r8, r1                   @ 02051614 010058e1
    ldrne    r0, [pc, #0x94]          @ 02051618 94009f15
    mov      r4, #0                   @ 0205161C 0040a0e3
    ldrne    r0, [r0, #0x50]          @ 02051620 50009015
    cmpne    r8, r0                   @ 02051624 00005811
    ldreq    r4, [pc, #0x88]          @ 02051628 88409f05
    beq      loc_020516A0             @ 0205162C 1b00000a
    mov      r0, r8                   @ 02051630 0800a0e1
    bl       sub_02051160             @ 02051634 c9feffeb
    cmp      r0, #0                   @ 02051638 000050e3
    bne      loc_02051650             @ 0205163C 0300001a
    mov      r0, r8                   @ 02051640 0800a0e1
    bl       sub_0205119C             @ 02051644 d4feffeb
    cmp      r0, #0                   @ 02051648 000050e3
    beq      loc_02051658             @ 0205164C 0100000a
loc_02051650:
    ldr      r4, [pc, #0x64]          @ 02051650 64409fe5 | ptr 0x02150071
    b        loc_020516A0             @ 02051654 110000ea
loc_02051658:
    ldr      r2, [pc, #0x60]          @ 02051658 60209fe5
    mov      r3, r4                   @ 0205165C 0430a0e1
    mov      r0, #0xc                 @ 02051660 0c00a0e3

@ ======================================================================
@ timer_02051664  [arm]  addr=0x02051664 size=0x64  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: os_get_tick, timer_02051664, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
timer_02051664:
    .arm
    mul      r7, r3, r0               @ 02051664 930007e0
    ldr      r1, [r2, r7]             @ 02051668 071092e7
    add      r6, r2, r7               @ 0205166C 076082e0
    cmp      r8, r1                   @ 02051670 010058e1
    bne      loc_02051694             @ 02051674 0600001a
    bl       os_get_tick              @ 02051678 efd4feeb
    lsr      r2, r0, #0x10            @ 0205167C 2028a0e1
    ldr      r0, [pc, #0x3c]          @ 02051680 3c009fe5
    orr      r2, r2, r1, lsl #16      @ 02051684 012882e1
    strh     r2, [r0, r7]             @ 02051688 b72080e1
    add      r4, r6, #4               @ 0205168C 044086e2
    b        loc_020516A0             @ 02051690 020000ea
loc_02051694:
    add      r3, r3, #1               @ 02051694 013083e2
    cmp      r3, #8                   @ 02051698 080053e3
    blo      timer_02051664           @ 0205169C f0ffff3a
loc_020516A0:
    mov      r0, r5                   @ 020516A0 0500a0e1
    bl       os_restore_irq           @ 020516A4 17d7feeb
    mov      r0, r4                   @ 020516A8 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020516AC f081bde8
    .word    0x7F000001          @ 020516B0
    .word    0x02164F88          @ 020516B4
    .word    0x02164FF0          @ 020516B8
    .word    0x02150071          @ 020516BC
    .word    0x021650A0          @ 020516C0
    .word    0x021650AA          @ 020516C4

@ ======================================================================
@ sub_020516C8  [arm]  addr=0x020516C8 size=0x10C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02008260, sub_0205125C
@   - Called from 4 known site(s)
@ ======================================================================
sub_020516C8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020516C8 f0432de9
    sub      sp, sp, #0x2c            @ 020516CC 2cd04de2
    mov      r6, #0                   @ 020516D0 0060a0e3
    mov      r5, #0x2a                @ 020516D4 2a50a0e3
    add      r7, sp, #0               @ 020516D8 00708de2
    mov      r8, r0                   @ 020516DC 0080a0e1
    mov      r0, r7                   @ 020516E0 0700a0e1
    mov      r1, r6                   @ 020516E4 0610a0e1
    mov      r2, r5                   @ 020516E8 0520a0e1
    bl       mi_cpu_fill8             @ 020516EC 25dafeeb
    mov      r4, #6                   @ 020516F0 0640a0e3
    mov      r0, r7                   @ 020516F4 0700a0e1
    mov      r2, r4                   @ 020516F8 0420a0e1
    mov      r1, #0xff                @ 020516FC ff10a0e3
    bl       mi_cpu_fill8             @ 02051700 20dafeeb
    ldr      sb, [pc, #0xbc]          @ 02051704 bc909fe5
    add      r1, sp, #6               @ 02051708 06108de2
    mov      r0, sb                   @ 0205170C 0900a0e1
    mov      r2, r4                   @ 02051710 0420a0e1
    bl       sub_02008260             @ 02051714 d1dafeeb
    mov      r1, #1                   @ 02051718 0110a0e3
    ldr      r2, [pc, #0xa8]          @ 0205171C a8209fe5
    strb     r1, [sp, #0xf]           @ 02051720 0f10cde5
    strb     r1, [sp, #0x15]          @ 02051724 1510cde5
    mov      r1, #8                   @ 02051728 0810a0e3
    strb     r1, [sp, #0x10]          @ 0205172C 1010cde5
    add      r1, r4, #0x400           @ 02051730 011b84e2
    strh     r2, [sp, #0xc]           @ 02051734 bc20cde1
    strh     r1, [sp, #0x12]          @ 02051738 b211cde1
    mov      r0, sb                   @ 0205173C 0900a0e1
    mov      r2, r4                   @ 02051740 0420a0e1
    add      r1, sp, #0x16            @ 02051744 16108de2
    bl       sub_02008260             @ 02051748 c4dafeeb
    ldr      r2, [pc, #0x7c]          @ 0205174C 7c209fe5
    mov      r1, r5                   @ 02051750 0510a0e1
    lsr      r3, r8, #0x10            @ 02051754 2838a0e1
    ldr      r5, [r2, #0x50]          @ 02051758 505092e5
    lsl      r2, r3, #0x10            @ 0205175C 0328a0e1
    lsr      r4, r2, #0x10            @ 02051760 2248a0e1
    lsl      r2, r8, #0x10            @ 02051764 0828a0e1
    lsr      r3, r2, #0x10            @ 02051768 2238a0e1
    lsr      r2, r5, #0x10            @ 0205176C 2528a0e1
    lsl      r2, r2, #0x10            @ 02051770 0228a0e1
    mov      r0, r7                   @ 02051774 0700a0e1
    lsr      r7, r2, #0x10            @ 02051778 2278a0e1
    lsl      r2, r5, #0x10            @ 0205177C 0528a0e1
    lsr      r5, r2, #0x10            @ 02051780 2258a0e1
    lsl      r2, r7, #8               @ 02051784 0724a0e1
    orr      r2, r2, r7, asr #8       @ 02051788 472482e1
    strh     r2, [sp, #0x1c]          @ 0205178C bc21cde1
    lsl      r2, r5, #8               @ 02051790 0524a0e1
    orr      r2, r2, r5, asr #8       @ 02051794 452482e1
    strh     r2, [sp, #0x1e]          @ 02051798 be21cde1
    lsl      r2, r4, #8               @ 0205179C 0424a0e1
    orr      r2, r2, r4, asr #8       @ 020517A0 442482e1
    strh     r2, [sp, #0x26]          @ 020517A4 b622cde1
    lsl      r2, r3, #8               @ 020517A8 0324a0e1
    orr      r2, r2, r3, asr #8       @ 020517AC 432482e1
    strh     r2, [sp, #0x28]          @ 020517B0 b822cde1
    mov      r2, r6                   @ 020517B4 0620a0e1
    mov      r3, r6                   @ 020517B8 0630a0e1
    bl       sub_0205125C             @ 020517BC a6feffeb
    add      sp, sp, #0x2c            @ 020517C0 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020517C4 f083bde8
    .word    0x02164FF0          @ 020517C8
    .word    0x00000608          @ 020517CC
    .word    0x02164F88          @ 020517D0

@ ======================================================================
@ sub_020517D4  [arm]  addr=0x020517D4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020517D4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020517D4 f84f2de9
    mov      r8, #0                   @ 020517D8 0080a0e3
    ldr      r7, [pc, #0x7c]          @ 020517DC 7c709fe5 | ptr 0x02150078
    ldr      r4, [pc, #0x7c]          @ 020517E0 7c409fe5
    ldr      r5, [pc, #0x7c]          @ 020517E4 7c509fe5
    mov      sl, r0                   @ 020517E8 00a0a0e1
    mov      r6, #0x64                @ 020517EC 6460a0e3
    mov      fp, r8                   @ 020517F0 08b0a0e1

@ ======================================================================
@ sub_020517F4  [arm]  addr=0x020517F4 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020516C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020517F4:
    .arm
    mov      r0, sl                   @ 020517F4 0a00a0e1
    bl       sub_020516C8             @ 020517F8 b2ffffeb
    ldr      r1, [r7, r8, lsl #2]     @ 020517FC 081197e7
    mov      sb, fp                   @ 02051800 0b90a0e1
    umull    r0, r2, r1, r4           @ 02051804 910482e0
    lsrs     r2, r2, #5               @ 02051808 a222b0e1
    beq      loc_0205184C             @ 0205180C 0e00000a

@ ======================================================================
@ sub_02051810  [arm]  addr=0x02051810 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02005934, sub_02051600, sub_02051810, sub_020517F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051810:
    .arm
    ldr      r0, [r5, #0x50]          @ 02051810 500095e5
    cmp      r0, #0                   @ 02051814 000050e3
    moveq    r0, #0                   @ 02051818 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205181C f88fbd08
    mov      r0, r6                   @ 02051820 0600a0e1
    bl       sub_02005934             @ 02051824 42d0feeb
    mov      r0, sl                   @ 02051828 0a00a0e1
    bl       sub_02051600             @ 0205182C 73ffffeb
    cmp      r0, #0                   @ 02051830 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02051834 f88fbd18
    ldr      r1, [r7, r8, lsl #2]     @ 02051838 081197e7
    add      sb, sb, #1               @ 0205183C 019089e2
    umull    r0, r2, r1, r4           @ 02051840 910482e0
    cmp      sb, r2, lsr #5           @ 02051844 a20259e1
    blo      sub_02051810             @ 02051848 f0ffff3a
loc_0205184C:
    add      r8, r8, #1               @ 0205184C 018088e2
    cmp      r8, #6                   @ 02051850 060058e3
    blo      sub_020517F4             @ 02051854 e6ffff3a
    mov      r0, #0                   @ 02051858 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205185C f88fbde8
    .word    0x02150078          @ 02051860
    .word    0x51EB851F          @ 02051864
    .word    0x02164F88          @ 02051868

@ ======================================================================
@ timer_0205186C  [arm]  addr=0x0205186C size=0x68  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020510FC, sub_0205119C, os_get_tick
@   - Called from 2 known site(s)
@ ======================================================================
timer_0205186C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205186C f8402de9
    ldr      r3, [pc, #0x120]         @ 02051870 20319fe5
    mov      r4, r1                   @ 02051874 0140a0e1
    mov      r5, r0                   @ 02051878 0050a0e1
    cmp      r4, r3                   @ 0205187C 030054e1
    ldrne    r0, [pc, #0x114]         @ 02051880 14019f15
    mov      r7, r2                   @ 02051884 0270a0e1
    ldrne    r0, [r0, #0x50]          @ 02051888 50009015
    cmpne    r4, r0                   @ 0205188C 00005411
    popeq    {r3, r4, r5, r6, r7, pc} @ 02051890 f880bd08
    mov      r0, r4                   @ 02051894 0400a0e1
    bl       sub_020510FC             @ 02051898 17feffeb
    cmp      r0, #0                   @ 0205189C 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020518A0 f880bd08
    mov      r0, r4                   @ 020518A4 0400a0e1
    bl       sub_0205119C             @ 020518A8 3bfeffeb
    cmp      r0, #0                   @ 020518AC 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020518B0 f880bd18
    bl       os_get_tick              @ 020518B4 60d4feeb
    lsr      r0, r0, #0x10            @ 020518B8 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 020518BC 010880e1
    lsl      r0, r0, #0x10            @ 020518C0 0008a0e1
    lsr      r6, r0, #0x10            @ 020518C4 2068a0e1
    ldr      r2, [pc, #0xd0]          @ 020518C8 d0209fe5
    mov      r3, #0                   @ 020518CC 0030a0e3
    mov      r0, #0xc                 @ 020518D0 0c00a0e3

@ ======================================================================
@ sub_020518D4  [arm]  addr=0x020518D4 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02008260, sub_020518D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020518D4:
    .arm
    mul      lr, r3, r0               @ 020518D4 93000ee0
    ldr      r1, [r2, lr]             @ 020518D8 0e1092e7
    add      ip, r2, lr               @ 020518DC 0ec082e0
    cmp      r4, r1                   @ 020518E0 010054e1
    bne      loc_02051904             @ 020518E4 0600001a
    ldr      r3, [pc, #0xb4]          @ 020518E8 b4309fe5
    mov      r0, r5                   @ 020518EC 0500a0e1
    add      r1, ip, #4               @ 020518F0 04108ce2
    mov      r2, #6                   @ 020518F4 0620a0e3
    strh     r6, [r3, lr]             @ 020518F8 be6083e1
    bl       sub_02008260             @ 020518FC 57dafeeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02051900 f880bde8
loc_02051904:
    add      r3, r3, #1               @ 02051904 013083e2
    cmp      r3, #8                   @ 02051908 080053e3
    blo      sub_020518D4             @ 0205190C f0ffff3a
    cmp      r7, #0                   @ 02051910 000057e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02051914 f880bd08
    mov      r1, #0                   @ 02051918 0010a0e3
    ldr      lr, [pc, #0x7c]          @ 0205191C 7ce09fe5
    mov      r0, r1                   @ 02051920 0100a0e1
    mov      r2, r1                   @ 02051924 0120a0e1
    mov      r7, #0xc                 @ 02051928 0c70a0e3

@ ======================================================================
@ sub_0205192C  [arm]  addr=0x0205192C size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205192C, sub_02008260
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205192C:
    .arm
    mul      ip, r2, r7               @ 0205192C 92070ce0
    ldr      r3, [lr, ip]             @ 02051930 0c309ee7
    add      ip, lr, ip               @ 02051934 0cc08ee0
    cmp      r3, #0                   @ 02051938 000053e3
    moveq    r0, r2                   @ 0205193C 0200a001
    beq      loc_02051968             @ 02051940 0800000a
    ldrh     r3, [ip, #0xa]           @ 02051944 ba30dce1
    sub      r3, r6, r3               @ 02051948 033046e0
    lsl      r3, r3, #0x10            @ 0205194C 0338a0e1
    cmp      r1, r3, asr #16          @ 02051950 430851e1
    movlt    r0, r2                   @ 02051954 0200a0b1
    add      r2, r2, #1               @ 02051958 012082e2
    lsrlt    r1, r3, #0x10            @ 0205195C 2318a0b1
    cmp      r2, #8                   @ 02051960 080052e3
    blo      sub_0205192C             @ 02051964 f0ffff3a
loc_02051968:
    mov      r1, #0xc                 @ 02051968 0c10a0e3
    mul      r7, r0, r1               @ 0205196C 900107e0
    ldr      r3, [pc, #0x28]          @ 02051970 28309fe5
    mov      r0, r5                   @ 02051974 0500a0e1
    add      r1, r3, r7               @ 02051978 071083e0
    add      r1, r1, #4               @ 0205197C 041081e2
    mov      r2, #6                   @ 02051980 0620a0e3
    str      r4, [r3, r7]             @ 02051984 074083e7
    bl       sub_02008260             @ 02051988 34dafeeb
    ldr      r0, [pc, #0x10]          @ 0205198C 10009fe5
    strh     r6, [r0, r7]             @ 02051990 b76080e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02051994 f880bde8
    .word    0x7F000001          @ 02051998
    .word    0x02164F88          @ 0205199C
    .word    0x021650A0          @ 020519A0
    .word    0x021650AA          @ 020519A4

@ ======================================================================
@ sub_020519A8  [arm]  addr=0x020519A8 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205119C, sub_0205113C, sub_02051600, sub_020517D4, sub_02008260, sub_0205125C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020519A8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020519A8 f0412de9
    ldrh     r5, [sp, #0x1c]          @ 020519AC bc51dde1
    ldr      r4, [sp, #0x18]          @ 020519B0 18409de5
    mov      r8, r0                   @ 020519B4 0080a0e1
    lsl      r0, r5, #8               @ 020519B8 0504a0e1
    orr      ip, r0, r5, asr #8       @ 020519BC 45c480e1
    mov      r0, r4                   @ 020519C0 0400a0e1
    mov      r7, r1                   @ 020519C4 0170a0e1
    mov      r6, r2                   @ 020519C8 0260a0e1
    mov      r5, r3                   @ 020519CC 0350a0e1
    strh     ip, [r8, #-2]            @ 020519D0 b2c048e1
    bl       sub_0205119C             @ 020519D4 f0fdffeb
    cmp      r0, #0                   @ 020519D8 000050e3
    bne      loc_02051A1C             @ 020519DC 0e00001a
    mov      r0, r4                   @ 020519E0 0400a0e1
    bl       sub_0205113C             @ 020519E4 d4fdffeb
    movs     r4, r0                   @ 020519E8 0040b0e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 020519EC f081bd08
    bl       sub_02051600             @ 020519F0 02ffffeb
    cmp      r0, #0                   @ 020519F4 000050e3
    bne      loc_02051A04             @ 020519F8 0100001a
    mov      r0, r4                   @ 020519FC 0400a0e1
    bl       sub_020517D4             @ 02051A00 73ffffeb
loc_02051A04:
    cmp      r0, #0                   @ 02051A04 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02051A08 f081bd08
    sub      r1, r8, #0xe             @ 02051A0C 0e1048e2
    mov      r2, #6                   @ 02051A10 0620a0e3
    bl       sub_02008260             @ 02051A14 11dafeeb
    b        loc_02051A4C             @ 02051A18 0b0000ea
loc_02051A1C:
    lsr      r0, r4, #0x10            @ 02051A1C 2408a0e1
    and      r1, r0, #0x7f            @ 02051A20 7f1000e2
    lsr      r0, r4, #8               @ 02051A24 2404a0e1
    mov      ip, #1                   @ 02051A28 01c0a0e3
    mov      r3, #0                   @ 02051A2C 0030a0e3
    mov      r2, #0x5e                @ 02051A30 5e20a0e3
    strb     ip, [r8, #-0xe]          @ 02051A34 0ec048e5
    strb     r3, [r8, #-0xd]          @ 02051A38 0d3048e5
    strb     r2, [r8, #-0xc]          @ 02051A3C 0c2048e5
    strb     r1, [r8, #-0xb]          @ 02051A40 0b1048e5
    strb     r0, [r8, #-0xa]          @ 02051A44 0a0048e5
    strb     r4, [r8, #-9]            @ 02051A48 094048e5
loc_02051A4C:
    ldr      r0, [pc, #0x20]          @ 02051A4C 20009fe5
    sub      r1, r8, #8               @ 02051A50 081048e2
    mov      r2, #6                   @ 02051A54 0620a0e3
    bl       sub_02008260             @ 02051A58 00dafeeb
    mov      r2, r6                   @ 02051A5C 0620a0e1
    mov      r3, r5                   @ 02051A60 0530a0e1
    sub      r0, r8, #0xe             @ 02051A64 0e0048e2
    add      r1, r7, #0xe             @ 02051A68 0e1087e2
    bl       sub_0205125C             @ 02051A6C fafdffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02051A70 f081bde8
    .word    0x02164FF0          @ 02051A74

@ ======================================================================
@ sub_02051A78  [arm]  addr=0x02051A78 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051090, sub_020519A8, sub_0205119C, sub_02008260, os_disable_irq, sub_020512B8, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_02051A78:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02051A78 f0412de9
    sub      sp, sp, #8               @ 02051A7C 08d04de2
    mov      r7, r1                   @ 02051A80 0170a0e1
    ldr      r4, [sp, #0x24]          @ 02051A84 24409de5
    mov      r5, r3                   @ 02051A88 0350a0e1
    add      r1, r7, #0x14            @ 02051A8C 141087e2
    add      r1, r1, r5               @ 02051A90 051081e0
    lsl      r1, r1, #0x10            @ 02051A94 0118a0e1
    lsl      r3, r4, #0x10            @ 02051A98 0438a0e1
    lsr      r4, r1, #0x10            @ 02051A9C 2148a0e1
    lsr      r1, r3, #0x10            @ 02051AA0 2318a0e1
    mov      r8, r0                   @ 02051AA4 0080a0e1
    lsl      r3, r4, #8               @ 02051AA8 0434a0e1
    orr      ip, r3, r4, asr #8       @ 02051AAC 44c483e1
    lsl      r0, r1, #8               @ 02051AB0 0104a0e1
    orr      r4, r0, r1, asr #8       @ 02051AB4 414480e1
    mov      r3, #0                   @ 02051AB8 0030a0e3
    strh     r4, [r8, #-0xe]          @ 02051ABC be4048e1
    sub      r0, r8, #0x14            @ 02051AC0 140048e2
    mov      r1, #0x14                @ 02051AC4 1410a0e3
    mov      r6, r2                   @ 02051AC8 0260a0e1
    strh     ip, [r8, #-0x12]         @ 02051ACC b2c148e1
    strh     r3, [r8, #-0xa]          @ 02051AD0 ba3048e1
    ldr      r4, [sp, #0x20]          @ 02051AD4 20409de5
    bl       sub_02051090             @ 02051AD8 6cfdffeb
    lsl      r2, r0, #8               @ 02051ADC 0024a0e1
    ldr      r1, [pc, #0xa8]          @ 02051AE0 a8109fe5
    orr      r0, r2, r0, asr #8       @ 02051AE4 400482e1
    strh     r0, [r8, #-0xa]          @ 02051AE8 ba0048e1
    cmp      r4, r1                   @ 02051AEC 010054e1
    ldrne    r0, [pc, #0x9c]          @ 02051AF0 9c009f15
    ldrne    r0, [r0, #0x50]          @ 02051AF4 50009015
    cmpne    r4, r0                   @ 02051AF8 00005411
    beq      loc_02051B20             @ 02051AFC 0700000a
    mov      r2, r6                   @ 02051B00 0620a0e1
    mov      r3, r5                   @ 02051B04 0530a0e1
    str      r4, [sp]                 @ 02051B08 00408de5
    mov      ip, #0x800               @ 02051B0C 02cba0e3
    sub      r0, r8, #0x14            @ 02051B10 140048e2
    add      r1, r7, #0x14            @ 02051B14 141087e2
    str      ip, [sp, #4]             @ 02051B18 04c08de5
    bl       sub_020519A8             @ 02051B1C a1ffffeb
loc_02051B20:
    ldr      r0, [pc, #0x68]          @ 02051B20 68009fe5
    cmp      r4, r0                   @ 02051B24 000054e1
    ldrne    r0, [pc, #0x64]          @ 02051B28 64009f15
    ldrne    r0, [r0, #0x50]          @ 02051B2C 50009015
    cmpne    r4, r0                   @ 02051B30 00005411
    beq      loc_02051B4C             @ 02051B34 0400000a
    mov      r0, r4                   @ 02051B38 0400a0e1
    bl       sub_0205119C             @ 02051B3C 96fdffeb
    cmp      r0, #0                   @ 02051B40 000050e3
    addeq    sp, sp, #8               @ 02051B44 08d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 02051B48 f081bd08
loc_02051B4C:
    ldr      r0, [pc, #0x44]          @ 02051B4C 44009fe5 | ptr 0x02150090
    sub      r1, r8, #0x1c            @ 02051B50 1c1048e2
    mov      r2, #8                   @ 02051B54 0820a0e3
    bl       sub_02008260             @ 02051B58 c0d9feeb
    bl       os_disable_irq           @ 02051B5C e4d5feeb
    mov      r4, r0                   @ 02051B60 0040a0e1
    ldr      r0, [pc, #0x30]          @ 02051B64 30009fe5
    str      r6, [sp]                 @ 02051B68 00608de5
    mov      r1, r0                   @ 02051B6C 0010a0e1
    str      r5, [sp, #4]             @ 02051B70 04508de5
    sub      r2, r8, #0x1c            @ 02051B74 1c2048e2
    add      r3, r7, #0x1c            @ 02051B78 1c3087e2
    bl       sub_020512B8             @ 02051B7C cdfdffeb
    mov      r0, r4                   @ 02051B80 0400a0e1
    bl       os_restore_irq           @ 02051B84 dfd5feeb
    add      sp, sp, #8               @ 02051B88 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02051B8C f081bde8
    .word    0x7F000001          @ 02051B90
    .word    0x02164F88          @ 02051B94
    .word    0x02150090          @ 02051B98
    .word    0x02164FF0          @ 02051B9C

@ ======================================================================
@ sub_02051BA0  [arm]  addr=0x02051BA0 size=0x110  category=unknown
@   - Contains a loop
@   - Calls: sub_02051D0C, sub_02051CB0, sub_02051A78
@   - Called from 4 known site(s)
@ ======================================================================
sub_02051BA0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02051BA0 f84f2de9
    sub      sp, sp, #8               @ 02051BA4 08d04de2
    mov      sl, r0                   @ 02051BA8 00a0a0e1
    mov      r4, #0                   @ 02051BAC 0040a0e3
    mov      r0, #0x45                @ 02051BB0 4500a0e3
    ldr      r7, [pc, #0x1d4]         @ 02051BB4 d4719fe5
    strb     r4, [sl, #-0x13]         @ 02051BB8 13404ae5
    strb     r0, [sl, #-0x14]         @ 02051BBC 14004ae5
    ldrh     r0, [r7, #2]             @ 02051BC0 b200d7e1
    ldrb     r5, [sp, #0x34]          @ 02051BC4 3450dde5
    ldr      r6, [sp, #0x30]          @ 02051BC8 30609de5
    add      r0, r0, #1               @ 02051BCC 010080e2
    strh     r0, [r7, #2]             @ 02051BD0 b200c7e1
    ldrh     fp, [r7, #2]             @ 02051BD4 b2b0d7e1
    mov      r8, #0x80                @ 02051BD8 8080a0e3
    lsr      r0, r6, #0x10            @ 02051BDC 2608a0e1
    lsl      sb, fp, #8               @ 02051BE0 0b94a0e1
    orr      sb, sb, fp, asr #8       @ 02051BE4 4b9489e1
    strb     r5, [sl, #-0xb]          @ 02051BE8 0b504ae5
    lsl      r5, r0, #0x10            @ 02051BEC 0058a0e1
    strh     sb, [sl, #-0x10]         @ 02051BF0 b0914ae1
    strb     r8, [sl, #-0xc]          @ 02051BF4 0c804ae5
    ldr      r8, [r7, #0x50]          @ 02051BF8 508097e5
    lsr      fp, r5, #0x10            @ 02051BFC 25b8a0e1
    lsr      r0, r8, #0x10            @ 02051C00 2808a0e1
    lsl      r0, r0, #0x10            @ 02051C04 0008a0e1
    lsr      r8, r0, #0x10            @ 02051C08 2088a0e1
    lsl      r0, r8, #8               @ 02051C0C 0804a0e1
    orr      r0, r0, r8, asr #8       @ 02051C10 480480e1
    strh     r0, [sl, #-8]            @ 02051C14 b8004ae1
    ldr      r0, [r7, #0x50]          @ 02051C18 500097e5
    lsl      r7, r6, #0x10            @ 02051C1C 0678a0e1
    lsl      r0, r0, #0x10            @ 02051C20 0008a0e1
    lsr      r0, r0, #0x10            @ 02051C24 2008a0e1
    lsr      r8, r7, #0x10            @ 02051C28 2788a0e1
    lsl      r5, r0, #8               @ 02051C2C 0054a0e1
    lsl      r7, r8, #8               @ 02051C30 0874a0e1
    orr      ip, r7, r8, asr #8       @ 02051C34 48c487e1
    orr      r5, r5, r0, asr #8       @ 02051C38 405485e1
    lsl      sb, fp, #8               @ 02051C3C 0b94a0e1
    orr      r0, sb, fp, asr #8       @ 02051C40 4b0489e1
    ldr      fp, [pc, #0x148]         @ 02051C44 48b19fe5
    mov      sb, r1                   @ 02051C48 0190a0e1
    mov      r8, r2                   @ 02051C4C 0280a0e1
    mov      r7, r3                   @ 02051C50 0370a0e1
    strh     r5, [sl, #-6]            @ 02051C54 b6504ae1
    strh     r0, [sl, #-4]            @ 02051C58 b4004ae1
    strh     ip, [sl, #-2]            @ 02051C5C b2c04ae1
    cmp      sb, fp                   @ 02051C60 0b0059e1
    bls      sub_02051D0C             @ 02051C64 2800009a
    mov      r5, sl                   @ 02051C68 0a50a0e1
    bls      sub_02051CB0             @ 02051C6C 0f00009a
loc_02051C70:
    mov      r0, sl                   @ 02051C70 0a00a0e1
    mov      r1, #0                   @ 02051C74 0010a0e3
    mov      r2, r5                   @ 02051C78 0520a0e1
    mov      r3, fp                   @ 02051C7C 0b30a0e1
    str      r6, [sp]                 @ 02051C80 00608de5
    orr      ip, r4, #0x2000          @ 02051C84 02ca84e3
    str      ip, [sp, #4]             @ 02051C88 04c08de5
    bl       sub_02051A78             @ 02051C8C 79ffffeb
    add      r1, r4, #0xb9            @ 02051C90 b91084e2
    add      r0, r5, #0x1c8           @ 02051C94 720f85e2
    sub      sb, sb, fp               @ 02051C98 0b9049e0
    lsl      r1, r1, #0x10            @ 02051C9C 0118a0e1
    cmp      sb, fp                   @ 02051CA0 0b0059e1
    add      r5, r0, #0x400           @ 02051CA4 015b80e2
    lsr      r4, r1, #0x10            @ 02051CA8 2148a0e1
    bhi      loc_02051C70             @ 02051CAC efffff8a

@ ======================================================================
@ sub_02051CB0  [arm]  addr=0x02051CB0 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051A78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051CB0:
    .arm
    cmp      sb, #0                   @ 02051CB0 000059e3
    beq      sub_02051D0C             @ 02051CB4 1400000a
    cmp      r7, #0                   @ 02051CB8 000057e3
    mov      r1, #0                   @ 02051CBC 0010a0e3
    beq      loc_02051CE0             @ 02051CC0 0600000a
    mov      r2, r5                   @ 02051CC4 0520a0e1
    str      r6, [sp]                 @ 02051CC8 00608de5
    orr      r5, r4, #0x2000          @ 02051CCC 025a84e3
    mov      r0, sl                   @ 02051CD0 0a00a0e1
    mov      r3, sb                   @ 02051CD4 0930a0e1
    str      r5, [sp, #4]             @ 02051CD8 04508de5
    b        loc_02051CF4             @ 02051CDC 040000ea
loc_02051CE0:
    str      r6, [sp]                 @ 02051CE0 00608de5
    mov      r0, sl                   @ 02051CE4 0a00a0e1
    mov      r2, r5                   @ 02051CE8 0520a0e1
    mov      r3, sb                   @ 02051CEC 0930a0e1
    str      r4, [sp, #4]             @ 02051CF0 04408de5
loc_02051CF4:
    bl       sub_02051A78             @ 02051CF4 5fffffeb
    lsl      r0, sb, #0xd             @ 02051CF8 8906a0e1
    add      r0, r4, r0, lsr #16      @ 02051CFC 200884e0
    lsl      r0, r0, #0x10            @ 02051D00 0008a0e1
    lsr      r4, r0, #0x10            @ 02051D04 2048a0e1
    mov      sb, #0                   @ 02051D08 0090a0e3

@ ======================================================================
@ sub_02051D0C  [arm]  addr=0x02051D0C size=0x54  category=unknown
@   - Contains a loop
@   - Calls: sub_02051D60, sub_02051A78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051D0C:
    .arm
    ldr      fp, [pc, #0x80]          @ 02051D0C 80b09fe5
    add      r0, sb, r7               @ 02051D10 070089e0
    cmp      r0, fp                   @ 02051D14 0b0050e1
    bls      sub_02051D60             @ 02051D18 1000009a
loc_02051D1C:
    sub      r5, fp, sb               @ 02051D1C 09504be0
    mov      r1, sb                   @ 02051D20 0910a0e1
    mov      r0, sl                   @ 02051D24 0a00a0e1
    mov      r2, r8                   @ 02051D28 0820a0e1
    mov      r3, r5                   @ 02051D2C 0530a0e1
    str      r6, [sp]                 @ 02051D30 00608de5
    orr      sb, r4, #0x2000          @ 02051D34 029a84e3
    str      sb, [sp, #4]             @ 02051D38 04908de5
    bl       sub_02051A78             @ 02051D3C 4dffffeb
    add      r0, r4, #0xb9            @ 02051D40 b90084e2
    sub      r7, r7, r5               @ 02051D44 057047e0
    lsl      r0, r0, #0x10            @ 02051D48 0008a0e1
    mov      sb, #0                   @ 02051D4C 0090a0e3
    cmp      r7, fp                   @ 02051D50 0b0057e1
    add      r8, r8, r5               @ 02051D54 058088e0
    lsr      r4, r0, #0x10            @ 02051D58 2048a0e1
    bhi      loc_02051D1C             @ 02051D5C eeffff8a

@ ======================================================================
@ sub_02051D60  [arm]  addr=0x02051D60 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051A78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051D60:
    .arm
    adds     r0, sb, r7               @ 02051D60 070099e0
    addeq    sp, sp, #8               @ 02051D64 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02051D68 f88fbd08
    str      r6, [sp]                 @ 02051D6C 00608de5
    mov      r0, sl                   @ 02051D70 0a00a0e1
    mov      r1, sb                   @ 02051D74 0910a0e1
    mov      r2, r8                   @ 02051D78 0820a0e1
    mov      r3, r7                   @ 02051D7C 0730a0e1
    str      r4, [sp, #4]             @ 02051D80 04408de5
    bl       sub_02051A78             @ 02051D84 3bffffeb
    add      sp, sp, #8               @ 02051D88 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02051D8C f88fbde8
    .word    0x02164F88          @ 02051D90
    .word    0x000005C8          @ 02051D94

@ ======================================================================
@ sub_02051D98  [arm]  addr=0x02051D98 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050F74, sub_0205107C, sub_02051BA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051D98:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02051D98 f0412de9
    sub      sp, sp, #8               @ 02051D9C 08d04de2
    mov      r6, r2                   @ 02051DA0 0260a0e1
    ldr      r5, [r6, #0x58]          @ 02051DA4 585096e5
    mov      r4, #8                   @ 02051DA8 0840a0e3
    ldr      r3, [pc, #0x90]          @ 02051DAC 90309fe5
    ldr      r2, [pc, #0x90]          @ 02051DB0 90209fe5 | ptr 0x0215C1E0
    strh     r4, [r5, #0x22]          @ 02051DB4 b242c5e1
    ldr      r2, [r2, #4]             @ 02051DB8 042092e5
    ldrh     lr, [r3, #8]             @ 02051DBC b8e0d3e1
    mov      r8, r0                   @ 02051DC0 0080a0e1
    mov      r7, r1                   @ 02051DC4 0170a0e1
    add      ip, lr, #1               @ 02051DC8 01c08ee2
    strh     r2, [r5, #0x26]          @ 02051DCC b622c5e1
    mov      r2, #0                   @ 02051DD0 0020a0e3
    strh     r2, [r5, #0x24]          @ 02051DD4 b422c5e1
    strh     lr, [r6, #0xa]           @ 02051DD8 bae0c6e1
    mov      r1, r4                   @ 02051DDC 0410a0e1
    add      r0, r5, #0x22            @ 02051DE0 220085e2
    strh     ip, [r3, #8]             @ 02051DE4 b8c0c3e1
    strh     lr, [r5, #0x28]          @ 02051DE8 b8e2c5e1
    bl       sub_02050F74             @ 02051DEC 60fcffeb
    mov      r2, r0                   @ 02051DF0 0020a0e1
    mov      r0, r8                   @ 02051DF4 0800a0e1
    mov      r1, r7                   @ 02051DF8 0710a0e1
    bl       sub_02050F74             @ 02051DFC 5cfcffeb
    lsl      r0, r0, #0x10            @ 02051E00 0008a0e1
    lsr      r0, r0, #0x10            @ 02051E04 2008a0e1
    bl       sub_0205107C             @ 02051E08 9bfcffeb
    mov      r1, r4                   @ 02051E0C 0410a0e1
    mov      r2, r8                   @ 02051E10 0820a0e1
    mov      r3, r7                   @ 02051E14 0730a0e1
    lsl      r4, r0, #8               @ 02051E18 0044a0e1
    orr      r0, r4, r0, asr #8       @ 02051E1C 400484e1
    strh     r0, [r5, #0x24]          @ 02051E20 b402c5e1
    ldr      r4, [r6, #0x1c]          @ 02051E24 1c4096e5
    add      r0, r5, #0x22            @ 02051E28 220085e2
    str      r4, [sp]                 @ 02051E2C 00408de5
    mov      r4, #1                   @ 02051E30 0140a0e3
    str      r4, [sp, #4]             @ 02051E34 04408de5
    bl       sub_02051BA0             @ 02051E38 58ffffeb
    add      sp, sp, #8               @ 02051E3C 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02051E40 f081bde8
    .word    0x02164F88          @ 02051E44
    .word    0x0215C1E0          @ 02051E48

@ ======================================================================
@ sub_02051E4C  [arm]  addr=0x02051E4C size=0x13C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050F74, sub_0205107C, sub_02051BA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02051E4C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02051E4C f8402de9
    sub      sp, sp, #8               @ 02051E50 08d04de2
    ldr      r7, [pc, #0x128]         @ 02051E54 28719fe5
    mov      r5, r2                   @ 02051E58 0250a0e1
    ldr      r2, [r7, #0x50]          @ 02051E5C 502097e5
    mov      r6, r1                   @ 02051E60 0160a0e1
    lsr      r1, r2, #0x10            @ 02051E64 2218a0e1
    lsl      r1, r1, #0x10            @ 02051E68 0118a0e1
    lsr      r2, r1, #0x10            @ 02051E6C 2128a0e1
    ldr      r3, [r5, #0x58]          @ 02051E70 583095e5
    lsl      r1, r2, #8               @ 02051E74 0214a0e1
    add      r4, r3, #0x22            @ 02051E78 224083e2
    orr      r1, r1, r2, asr #8       @ 02051E7C 421481e1
    strh     r1, [r4, #-0xc]          @ 02051E80 bc1044e1
    ldr      r1, [r7, #0x50]          @ 02051E84 501097e5
    add      r2, r6, #8               @ 02051E88 082086e2
    lsl      r1, r1, #0x10            @ 02051E8C 0118a0e1
    lsr      r7, r1, #0x10            @ 02051E90 2178a0e1
    lsl      r1, r7, #8               @ 02051E94 0714a0e1
    orr      r1, r1, r7, asr #8       @ 02051E98 471481e1
    strh     r1, [r4, #-0xa]          @ 02051E9C ba1044e1
    ldr      r1, [r5, #0x1c]          @ 02051EA0 1c1095e5
    lsl      r2, r2, #0x10            @ 02051EA4 0228a0e1
    lsr      r1, r1, #0x10            @ 02051EA8 2118a0e1
    lsl      r1, r1, #0x10            @ 02051EAC 0118a0e1
    lsr      r7, r1, #0x10            @ 02051EB0 2178a0e1
    lsl      r1, r7, #8               @ 02051EB4 0714a0e1
    orr      r1, r1, r7, asr #8       @ 02051EB8 471481e1
    strh     r1, [r4, #-8]            @ 02051EBC b81044e1
    ldr      r1, [r5, #0x1c]          @ 02051EC0 1c1095e5
    lsr      r2, r2, #0x10            @ 02051EC4 2228a0e1
    lsl      r1, r1, #0x10            @ 02051EC8 0118a0e1
    lsr      r7, r1, #0x10            @ 02051ECC 2178a0e1
    lsl      r1, r7, #8               @ 02051ED0 0714a0e1
    orr      r7, r1, r7, asr #8       @ 02051ED4 477481e1
    lsl      r1, r2, #8               @ 02051ED8 0214a0e1
    strh     r7, [r4, #-6]            @ 02051EDC b67044e1
    mov      r7, #0x1100              @ 02051EE0 117ca0e3
    strh     r7, [r4, #-4]            @ 02051EE4 b47044e1
    orr      r1, r1, r2, asr #8       @ 02051EE8 421481e1
    strh     r1, [r4, #4]             @ 02051EEC b410c4e1
    ldrh     r1, [r4, #4]             @ 02051EF0 b410d4e1
    mov      r7, r0                   @ 02051EF4 0070a0e1
    sub      r0, r4, #0xc             @ 02051EF8 0c0044e2
    strh     r1, [r4, #-2]            @ 02051EFC b21044e1
    ldrh     lr, [r5, #0x18]          @ 02051F00 b8e1d5e1
    mov      r2, #0                   @ 02051F04 0020a0e3
    mov      r1, #0x14                @ 02051F08 1410a0e3
    lsl      ip, lr, #8               @ 02051F0C 0ec4a0e1
    orr      ip, ip, lr, asr #8       @ 02051F10 4ec48ce1
    strh     ip, [r4, #2]             @ 02051F14 b2c0c4e1
    ldrh     lr, [r5, #0xa]           @ 02051F18 bae0d5e1
    lsl      ip, lr, #8               @ 02051F1C 0ec4a0e1
    orr      ip, ip, lr, asr #8       @ 02051F20 4ec48ce1
    strh     ip, [r3, #0x22]          @ 02051F24 b2c2c3e1
    strh     r2, [r4, #6]             @ 02051F28 b620c4e1
    bl       sub_02050F74             @ 02051F2C 10fcffeb
    mov      r2, r0                   @ 02051F30 0020a0e1
    mov      r0, r7                   @ 02051F34 0700a0e1
    mov      r1, r6                   @ 02051F38 0610a0e1
    bl       sub_02050F74             @ 02051F3C 0cfcffeb
    lsl      r0, r0, #0x10            @ 02051F40 0008a0e1
    lsr      r0, r0, #0x10            @ 02051F44 2008a0e1
    bl       sub_0205107C             @ 02051F48 4bfcffeb
    mov      r2, r7                   @ 02051F4C 0720a0e1
    mov      r3, r6                   @ 02051F50 0630a0e1
    lsl      r1, r0, #8               @ 02051F54 0014a0e1
    orr      r0, r1, r0, asr #8       @ 02051F58 400481e1
    strh     r0, [r4, #6]             @ 02051F5C b600c4e1
    ldr      r1, [r5, #0x1c]          @ 02051F60 1c1095e5
    mov      r0, r4                   @ 02051F64 0400a0e1
    str      r1, [sp]                 @ 02051F68 00108de5
    mov      r1, #0x11                @ 02051F6C 1110a0e3
    str      r1, [sp, #4]             @ 02051F70 04108de5
    mov      r1, #8                   @ 02051F74 0810a0e3
    bl       sub_02051BA0             @ 02051F78 08ffffeb
    add      sp, sp, #8               @ 02051F7C 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02051F80 f880bde8
    .word    0x02164F88          @ 02051F84

@ ======================================================================
@ sub_02051F88  [arm]  addr=0x02051F88 size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq, sub_0205203C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02051F88:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02051F88 f04f2de9
    sub      sp, sp, #0x14            @ 02051F8C 14d04de2
    mov      fp, r3                   @ 02051F90 03b0a0e1
    mov      r8, r2                   @ 02051F94 0280a0e1
    str      r0, [sp, #8]             @ 02051F98 08008de5
    tst      fp, #5                   @ 02051F9C 05001be3
    ldrbeq   r0, [r8, #8]             @ 02051FA0 0800d805
    str      r1, [sp, #0xc]           @ 02051FA4 0c108de5
    cmpeq    r0, #0                   @ 02051FA8 00005003
    addeq    sp, sp, #0x14            @ 02051FAC 14d08d02
    moveq    r0, r1                   @ 02051FB0 0100a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02051FB4 f08fbd08
    ldr      r0, [pc, #0x454]         @ 02051FB8 54049fe5 | ptr 0x0215C1E0
    ldr      r1, [pc, #0x454]         @ 02051FBC 54149fe5
    ldr      r0, [r0, #4]             @ 02051FC0 040090e5
    cmp      r0, r1                   @ 02051FC4 010050e1
    ldreq    r7, [pc, #0x44c]         @ 02051FC8 4c749f05
    ldrne    r0, [r8, #0x58]          @ 02051FCC 58009815
    addne    r7, r0, #0x22            @ 02051FD0 22708012
    ands     r0, fp, #2               @ 02051FD4 02001be2
    str      r0, [sp, #0x10]          @ 02051FD8 10008de5
    movne    r4, #0x1c                @ 02051FDC 1c40a013
    bne      loc_020521C8             @ 02051FE0 7800001a
    tst      fp, #0x10                @ 02051FE4 10001be3
    ldrbne   r0, [r8, #0x33]          @ 02051FE8 3300d815
    cmpne    r0, #0                   @ 02051FEC 00005013
    ldrne    r0, [r8, #0x70]          @ 02051FF0 70009815
    cmpne    r0, #0                   @ 02051FF4 00005013
    beq      loc_020521C4             @ 02051FF8 7100000a
    mvn      r4, #0                   @ 02051FFC 0040e0e3
    mov      r5, r4                   @ 02052000 0450a0e1
    mov      r6, #0                   @ 02052004 0060a0e3
    bl       os_disable_irq           @ 02052008 b9d4feeb
loc_0205200C:
    mov      r1, #0xc                 @ 0205200C 0c10a0e3
    mla      sb, r4, r1, r8           @ 02052010 948129e0
    mov      lr, #0                   @ 02052014 00e0a0e3
    mov      r2, r1                   @ 02052018 0120a0e1
    b        loc_0205205C             @ 0205201C 0e0000ea
loc_02052020:
    cmp      r5, #0                   @ 02052020 000055e3
    blt      sub_0205203C             @ 02052024 040000ba
    mla      r3, r5, r2, r8           @ 02052028 958223e0
    ldr      ip, [r3, #0x78]          @ 0205202C 78c093e5
    ldr      r3, [sl, #0x78]          @ 02052030 78309ae5
    cmp      ip, r3                   @ 02052034 03005ce1
    bhs      loc_02052058             @ 02052038 0600002a

@ ======================================================================
@ sub_0205203C  [arm]  addr=0x0205203C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052054
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205203C:
    .arm
    cmp      r4, #0                   @ 0205203C 000054e3
    blt      sub_02052054             @ 02052040 030000ba
    ldr      sl, [sl, #0x78]          @ 02052044 78a09ae5
    ldr      r3, [sb, #0x78]          @ 02052048 783099e5
    cmp      sl, r3                   @ 0205204C 03005ae1
    bhs      loc_02052058             @ 02052050 0000002a

@ ======================================================================
@ sub_02052054  [arm]  addr=0x02052054 size=0xFC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02052150
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052054:
    .arm
    mov      r5, lr                   @ 02052054 0e50a0e1
loc_02052058:
    add      lr, lr, #1               @ 02052058 01e08ee2
loc_0205205C:
    cmp      lr, #4                   @ 0205205C 04005ee3
    bge      loc_02052074             @ 02052060 030000aa
    mla      sl, lr, r1, r8           @ 02052064 9e812ae0
    ldr      r3, [sl, #0x70]          @ 02052068 70309ae5
    cmp      r3, #0                   @ 0205206C 000053e3
    bne      loc_02052020             @ 02052070 eaffff1a
loc_02052074:
    cmp      r5, #0                   @ 02052074 000055e3
    blt      sub_02052150             @ 02052078 340000ba
    mov      r3, #0xc                 @ 0205207C 0c30a0e3
    mla      r2, r5, r3, r8           @ 02052080 958322e0
    ldr      sb, [r8, #0x24]          @ 02052084 249098e5
    ldr      r4, [r2, #0x70]          @ 02052088 704092e5
    ldr      r1, [r8, #0x50]          @ 0205208C 501098e5
    add      r4, sb, r4               @ 02052090 044089e0
    sub      r1, r4, r1               @ 02052094 011044e0
    lsr      r1, r1, #0x10            @ 02052098 2118a0e1
    lsl      r1, r1, #0x10            @ 0205209C 0118a0e1
    lsr      sb, r1, #0x10            @ 020520A0 2198a0e1
    lsl      r4, sb, #8               @ 020520A4 0944a0e1
    add      r1, r7, r6, lsl #3       @ 020520A8 861187e0
    orr      r4, r4, sb, asr #8       @ 020520AC 494484e1
    strh     r4, [r1, #0x18]          @ 020520B0 b841c1e1
    ldr      sl, [r8, #0x24]          @ 020520B4 24a098e5
    ldr      sb, [r2, #0x70]          @ 020520B8 709092e5
    ldr      r4, [r8, #0x50]          @ 020520BC 504098e5
    add      sb, sl, sb               @ 020520C0 09908ae0
    sub      r4, sb, r4               @ 020520C4 044049e0
    lsl      r4, r4, #0x10            @ 020520C8 0448a0e1
    lsr      sb, r4, #0x10            @ 020520CC 2498a0e1
    lsl      r4, sb, #8               @ 020520D0 0944a0e1
    orr      r4, r4, sb, asr #8       @ 020520D4 494484e1
    strh     r4, [r1, #0x1a]          @ 020520D8 ba41c1e1
    ldr      sl, [r8, #0x24]          @ 020520DC 24a098e5
    ldr      sb, [r2, #0x70]          @ 020520E0 709092e5
    ldr      r4, [r8, #0x50]          @ 020520E4 504098e5
    add      sb, sl, sb               @ 020520E8 09908ae0
    sub      sb, sb, r4               @ 020520EC 049049e0
    ldr      r4, [r2, #0x74]          @ 020520F0 744092e5
    add      r6, r6, #1               @ 020520F4 016086e2
    add      r4, sb, r4               @ 020520F8 044089e0
    lsr      r4, r4, #0x10            @ 020520FC 2448a0e1
    lsl      r4, r4, #0x10            @ 02052100 0448a0e1
    lsr      sb, r4, #0x10            @ 02052104 2498a0e1
    lsl      r4, sb, #8               @ 02052108 0944a0e1
    orr      r4, r4, sb, asr #8       @ 0205210C 494484e1
    strh     r4, [r1, #0x1c]          @ 02052110 bc41c1e1
    ldr      sb, [r8, #0x24]          @ 02052114 249098e5
    ldr      r4, [r2, #0x70]          @ 02052118 704092e5
    ldr      r2, [r2, #0x74]          @ 0205211C 742092e5
    add      sl, sb, r4               @ 02052120 04a089e0
    ldr      sb, [r8, #0x50]          @ 02052124 509098e5
    mov      r4, r5                   @ 02052128 0540a0e1
    sub      r5, sl, sb               @ 0205212C 09504ae0
    add      r2, r5, r2               @ 02052130 022085e0
    lsl      r2, r2, #0x10            @ 02052134 0228a0e1
    lsr      sb, r2, #0x10            @ 02052138 2298a0e1
    sub      r5, r3, #0xd             @ 0205213C 0d5043e2
    lsl      r2, sb, #8               @ 02052140 0924a0e1
    orr      r2, r2, sb, asr #8       @ 02052144 492482e1
    strh     r2, [r1, #0x1e]          @ 02052148 be21c1e1
    b        loc_0205200C             @ 0205214C aeffffea

@ ======================================================================
@ sub_02052150  [arm]  addr=0x02052150 size=0x2DC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, os_get_tick, sub_02050F74, sub_0205107C, sub_02051BA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052150:
    .arm
    bl       os_restore_irq           @ 02052150 6cd4feeb
    lsl      r0, r6, #3               @ 02052154 8601a0e1
    ldr      r1, [pc, #0x2c0]         @ 02052158 c0129fe5
    add      r2, r0, #2               @ 0205215C 022080e2
    orr      r2, r2, r1               @ 02052160 012082e1
    lsr      r1, r2, #0x10            @ 02052164 2218a0e1
    lsl      r1, r1, #0x10            @ 02052168 0118a0e1
    lsr      r4, r1, #0x10            @ 0205216C 2148a0e1
    lsl      r1, r2, #0x10            @ 02052170 0218a0e1
    lsl      r3, r4, #8               @ 02052174 0434a0e1
    orr      r3, r3, r4, asr #8       @ 02052178 443483e1
    lsr      r2, r1, #0x10            @ 0205217C 2128a0e1
    lsl      r1, r2, #8               @ 02052180 0214a0e1
    strh     r3, [r7, #0x14]          @ 02052184 b431c7e1
    orr      r1, r1, r2, asr #8       @ 02052188 421481e1
    strh     r1, [r7, #0x16]          @ 0205218C b611c7e1
    ldr      r1, [pc, #0x28c]         @ 02052190 8c129fe5
    ldrh     r2, [r8, #0x3a]          @ 02052194 ba23d8e1
    ldrh     r1, [r1, #4]             @ 02052198 b410d1e1
    add      r4, r0, #0x18            @ 0205219C 184080e2
    cmp      r2, r1                   @ 020521A0 010052e1
    movhs    r2, r1                   @ 020521A4 0120a021
    sub      r1, r2, #4               @ 020521A8 041042e2
    sub      r1, r1, r0               @ 020521AC 001041e0
    ldr      r0, [sp, #0xc]           @ 020521B0 0c009de5
    cmp      r0, r1                   @ 020521B4 010050e1
    bichi    r0, r1, #1               @ 020521B8 0100c183
    strhi    r0, [sp, #0xc]           @ 020521BC 0c008d85
    b        loc_020521C8             @ 020521C0 000000ea
loc_020521C4:
    mov      r4, #0x14                @ 020521C4 1440a0e3
loc_020521C8:
    ldr      r0, [pc, #0x254]         @ 020521C8 54029fe5
    ldr      r1, [sp, #0xc]           @ 020521CC 0c109de5
    ldr      r3, [r0, #0x50]          @ 020521D0 503090e5
    add      r1, r4, r1               @ 020521D4 011084e0
    lsl      r2, r1, #0x10            @ 020521D8 0128a0e1
    lsr      r1, r3, #0x10            @ 020521DC 2318a0e1
    lsl      r1, r1, #0x10            @ 020521E0 0118a0e1
    lsr      r3, r1, #0x10            @ 020521E4 2138a0e1
    lsl      r1, r3, #8               @ 020521E8 0314a0e1
    orr      r1, r1, r3, asr #8       @ 020521EC 431481e1
    strh     r1, [r7, #-0xc]          @ 020521F0 bc1047e1
    ldr      r1, [r0, #0x50]          @ 020521F4 501090e5
    lsr      r3, r2, #0x10            @ 020521F8 2238a0e1
    lsl      r1, r1, #0x10            @ 020521FC 0118a0e1
    lsr      r2, r1, #0x10            @ 02052200 2128a0e1
    lsl      r1, r2, #8               @ 02052204 0214a0e1
    orr      r1, r1, r2, asr #8       @ 02052208 421481e1
    strh     r1, [r7, #-0xa]          @ 0205220C ba1047e1
    ldr      r1, [r8, #0x1c]          @ 02052210 1c1098e5
    lsl      r2, r3, #8               @ 02052214 0324a0e1
    lsr      r1, r1, #0x10            @ 02052218 2118a0e1
    lsl      r1, r1, #0x10            @ 0205221C 0118a0e1
    lsr      r5, r1, #0x10            @ 02052220 2158a0e1
    lsl      r1, r5, #8               @ 02052224 0514a0e1
    orr      r1, r1, r5, asr #8       @ 02052228 451481e1
    strh     r1, [r7, #-8]            @ 0205222C b81047e1
    ldr      r1, [r8, #0x1c]          @ 02052230 1c1098e5
    mov      r5, #0x600               @ 02052234 065ca0e3
    lsl      r1, r1, #0x10            @ 02052238 0118a0e1
    lsr      r6, r1, #0x10            @ 0205223C 2168a0e1
    lsl      r1, r6, #8               @ 02052240 0614a0e1
    orr      r1, r1, r6, asr #8       @ 02052244 461481e1
    strh     r1, [r7, #-6]            @ 02052248 b61047e1
    orr      r1, r2, r3, asr #8       @ 0205224C 431482e1
    strh     r5, [r7, #-4]            @ 02052250 b45047e1
    strh     r1, [r7, #-2]            @ 02052254 b21047e1
    ldrh     r5, [r8, #0xa]           @ 02052258 ba50d8e1
    lsl      r3, r4, #2               @ 0205225C 0431a0e1
    mov      r2, #0                   @ 02052260 0020a0e3
    lsl      r1, r5, #8               @ 02052264 0514a0e1
    orr      r1, r1, r5, asr #8       @ 02052268 451481e1
    strh     r1, [r7]                 @ 0205226C b010c7e1
    ldr      r1, [sp, #0x10]          @ 02052270 10109de5
    ldrh     r5, [r8, #0x18]          @ 02052274 b851d8e1
    cmp      r1, #0                   @ 02052278 000051e3
    lsl      r1, r5, #8               @ 0205227C 0514a0e1
    orr      r1, r1, r5, asr #8       @ 02052280 451481e1
    strh     r1, [r7, #2]             @ 02052284 b210c7e1
    ldr      r1, [r8, #0x34]          @ 02052288 341098e5
    lsr      r1, r1, #0x10            @ 0205228C 2118a0e1
    lsl      r1, r1, #0x10            @ 02052290 0118a0e1
    lsr      r5, r1, #0x10            @ 02052294 2158a0e1
    lsl      r1, r5, #8               @ 02052298 0514a0e1
    orr      r1, r1, r5, asr #8       @ 0205229C 451481e1
    strh     r1, [r7, #4]             @ 020522A0 b410c7e1
    ldr      r1, [r8, #0x34]          @ 020522A4 341098e5
    lsl      r1, r1, #0x10            @ 020522A8 0118a0e1
    lsr      r5, r1, #0x10            @ 020522AC 2158a0e1
    lsl      r1, r5, #8               @ 020522B0 0514a0e1
    orr      r1, r1, r5, asr #8       @ 020522B4 451481e1
    strh     r1, [r7, #6]             @ 020522B8 b610c7e1
    ldr      r6, [r8, #0x24]          @ 020522BC 246098e5
    lsr      r1, r6, #0x10            @ 020522C0 2618a0e1
    lsl      r1, r1, #0x10            @ 020522C4 0118a0e1
    lsr      r5, r1, #0x10            @ 020522C8 2158a0e1
    lsl      r1, r5, #8               @ 020522CC 0514a0e1
    str      r6, [r8, #0x28]          @ 020522D0 286088e5
    orr      r1, r1, r5, asr #8       @ 020522D4 451481e1
    strh     r1, [r7, #8]             @ 020522D8 b810c7e1
    ldr      r6, [r8, #0x24]          @ 020522DC 246098e5
    lsl      r1, r6, #0x10            @ 020522E0 0618a0e1
    lsr      r5, r1, #0x10            @ 020522E4 2158a0e1
    lsl      r1, r5, #8               @ 020522E8 0514a0e1
    str      r6, [r8, #0x28]          @ 020522EC 286088e5
    orr      r1, r1, r5, asr #8       @ 020522F0 451481e1
    strh     r1, [r7, #0xa]           @ 020522F4 ba10c7e1
    strb     r3, [r7, #0xc]           @ 020522F8 0c30c7e5
    strb     fp, [r7, #0xd]           @ 020522FC 0db0c7e5
    ldr      r3, [r8, #0x48]          @ 02052300 483098e5
    ldr      r1, [r8, #0x50]          @ 02052304 501098e5
    sub      r1, r3, r1               @ 02052308 011043e0
    strh     r1, [r8, #0x30]          @ 0205230C b013c8e1
    ldrh     r3, [r8, #0x30]          @ 02052310 b033d8e1
    lsl      r1, r3, #8               @ 02052314 0314a0e1
    orr      r1, r1, r3, asr #8       @ 02052318 431481e1
    strh     r1, [r7, #0xe]           @ 0205231C be10c7e1
    strh     r2, [r7, #0x10]          @ 02052320 b021c7e1
    strh     r2, [r7, #0x12]          @ 02052324 b221c7e1
    beq      loc_02052378             @ 02052328 1200000a
    ldrh     r1, [r0, #4]             @ 0205232C b410d0e1
    ldr      r3, [pc, #0xf0]          @ 02052330 f0309fe5
    mov      r2, #0x204               @ 02052334 812fa0e3
    add      r1, r1, #0x2040000       @ 02052338 811781e2
    lsr      r1, r1, #0x10            @ 0205233C 2118a0e1
    lsl      r1, r1, #0x10            @ 02052340 0118a0e1
    lsr      r5, r1, #0x10            @ 02052344 2158a0e1
    lsl      r1, r5, #8               @ 02052348 0514a0e1
    orr      r1, r1, r5, asr #8       @ 0205234C 451481e1
    strh     r1, [r7, #0x14]          @ 02052350 b411c7e1
    ldrh     r0, [r0, #4]             @ 02052354 b400d0e1
    add      r0, r0, #0x2040000       @ 02052358 810780e2
    lsl      r0, r0, #0x10            @ 0205235C 0008a0e1
    lsr      r1, r0, #0x10            @ 02052360 2018a0e1
    lsl      r0, r1, #8               @ 02052364 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02052368 410480e1
    strh     r0, [r7, #0x16]          @ 0205236C b601c7e1
    strh     r3, [r7, #0x18]          @ 02052370 b831c7e1
    strh     r2, [r7, #0x1a]          @ 02052374 ba21c7e1
loc_02052378:
    tst      fp, #0x10                @ 02052378 10001be3
    mov      r0, #0                   @ 0205237C 0000a0e3
    beq      loc_02052390             @ 02052380 0200000a
    strb     r0, [r8, #0x32]          @ 02052384 3200c8e5
    bl       os_get_tick              @ 02052388 abd1feeb
    str      r0, [r8, #0x2c]          @ 0205238C 2c0088e5
loc_02052390:
    sub      r0, r7, #0xc             @ 02052390 0c0047e2
    add      r1, r4, #0xc             @ 02052394 0c1084e2
    mov      r2, #0                   @ 02052398 0020a0e3
    bl       sub_02050F74             @ 0205239C f4faffeb
    mov      r2, r0                   @ 020523A0 0020a0e1
    ldr      r0, [sp, #8]             @ 020523A4 08009de5
    ldr      r1, [sp, #0xc]           @ 020523A8 0c109de5
    bl       sub_02050F74             @ 020523AC f0faffeb
    lsl      r0, r0, #0x10            @ 020523B0 0008a0e1
    lsr      r0, r0, #0x10            @ 020523B4 2008a0e1
    bl       sub_0205107C             @ 020523B8 2ffbffeb
    lsl      r1, r0, #8               @ 020523BC 0014a0e1
    orr      r0, r1, r0, asr #8       @ 020523C0 400481e1
    strh     r0, [r7, #0x10]          @ 020523C4 b001c7e1
    ldr      r1, [r8, #0x34]          @ 020523C8 341098e5
    ldr      r0, [sp, #0xc]           @ 020523CC 0c009de5
    tst      fp, #3                   @ 020523D0 03001be3
    add      r0, r1, r0               @ 020523D4 000081e0
    str      r0, [r8, #0x34]          @ 020523D8 340088e5
    addne    r0, r0, #1               @ 020523DC 01008012
    strne    r0, [r8, #0x34]          @ 020523E0 34008815
    ldr      r5, [r8, #0x1c]          @ 020523E4 1c5098e5
    mov      r1, r4                   @ 020523E8 0410a0e1
    ldr      r2, [sp, #8]             @ 020523EC 08209de5
    ldr      r3, [sp, #0xc]           @ 020523F0 0c309de5
    mov      r0, r7                   @ 020523F4 0700a0e1
    str      r5, [sp]                 @ 020523F8 00508de5
    mov      r4, #6                   @ 020523FC 0640a0e3
    str      r4, [sp, #4]             @ 02052400 04408de5
    bl       sub_02051BA0             @ 02052404 e5fdffeb
    ldr      r0, [sp, #0xc]           @ 02052408 0c009de5
    add      sp, sp, #0x14            @ 0205240C 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02052410 f08fbde8
    .word    0x0215C1E0          @ 02052414
    .word    0x021653C0          @ 02052418
    .word    0x02165066          @ 0205241C
    .word    0x01010500          @ 02052420
    .word    0x02164F88          @ 02052424
    .word    0x00000101          @ 02052428

@ ======================================================================
@ sub_0205242C  [arm]  addr=0x0205242C size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008260, sub_0205125C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205242C:
    .arm
    push     {r4, r5, r6, lr}         @ 0205242C 70402de9
    mov      r6, r0                   @ 02052430 0060a0e1
    mov      r3, #0x200               @ 02052434 023ca0e3
    add      r0, r6, #8               @ 02052438 080086e2
    add      r1, r6, #0x12            @ 0205243C 121086e2
    mov      r2, #0xa                 @ 02052440 0a20a0e3
    strh     r3, [r6, #6]             @ 02052444 b630c6e1
    bl       sub_02008260             @ 02052448 84d7feeb
    ldr      r5, [pc, #0x80]          @ 0205244C 80509fe5
    mov      r4, #6                   @ 02052450 0640a0e3
    mov      r0, r5                   @ 02052454 0500a0e1
    mov      r2, r4                   @ 02052458 0420a0e1
    add      r1, r6, #8               @ 0205245C 081086e2
    bl       sub_02008260             @ 02052460 7ed7feeb
    ldr      r3, [pc, #0x6c]          @ 02052464 6c309fe5
    mov      r2, r4                   @ 02052468 0420a0e1
    ldr      r1, [r3, #0x50]          @ 0205246C 501093e5
    add      r0, r6, #0x12            @ 02052470 120086e2
    lsr      r1, r1, #0x10            @ 02052474 2118a0e1
    lsl      r1, r1, #0x10            @ 02052478 0118a0e1
    lsr      ip, r1, #0x10            @ 0205247C 21c8a0e1
    lsl      r1, ip, #8               @ 02052480 0c14a0e1
    orr      r1, r1, ip, asr #8       @ 02052484 4c1481e1
    strh     r1, [r6, #0xe]           @ 02052488 be10c6e1
    ldr      r3, [r3, #0x50]          @ 0205248C 503093e5
    sub      r1, r6, #0xe             @ 02052490 0e1046e2
    lsl      r3, r3, #0x10            @ 02052494 0338a0e1
    lsr      ip, r3, #0x10            @ 02052498 23c8a0e1
    lsl      r3, ip, #8               @ 0205249C 0c34a0e1
    orr      r3, r3, ip, asr #8       @ 020524A0 4c3483e1
    strh     r3, [r6, #0x10]          @ 020524A4 b031c6e1
    bl       sub_02008260             @ 020524A8 6cd7feeb
    mov      r0, r5                   @ 020524AC 0500a0e1
    mov      r2, r4                   @ 020524B0 0420a0e1
    sub      r1, r6, #8               @ 020524B4 081046e2
    bl       sub_02008260             @ 020524B8 68d7feeb
    sub      r0, r6, #0xe             @ 020524BC 0e0046e2
    mov      r1, #0x2a                @ 020524C0 2a10a0e3
    mov      r2, #0                   @ 020524C4 0020a0e3
    mov      r3, r2                   @ 020524C8 0230a0e1
    bl       sub_0205125C             @ 020524CC 62fbffeb
    pop      {r4, r5, r6, pc}         @ 020524D0 7080bde8
    .word    0x02164FF0          @ 020524D4
    .word    0x02164F88          @ 020524D8

@ ======================================================================
@ timer_020524DC  [arm]  addr=0x020524DC size=0x148  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02051230, timer_0205186C, sub_0205242C
@   - Called from 1 known site(s)
@ ======================================================================
timer_020524DC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020524DC f8402de9
    mov      r6, r0                   @ 020524E0 0060a0e1
    cmp      r1, #0x1c                @ 020524E4 1c0051e3
    poplo    {r3, r4, r5, r6, r7, pc} @ 020524E8 f880bd38
    ldr      r1, [pc, #0x124]         @ 020524EC 24119fe5
    add      r0, r6, #8               @ 020524F0 080086e2
    bl       sub_02051230             @ 020524F4 4dfbffeb
    cmp      r0, #0                   @ 020524F8 000050e3
    ldrne    r0, [pc, #0x118]         @ 020524FC 18019f15
    ldrne    r0, [r0, #0x50]          @ 02052500 50009015
    cmpne    r0, #0                   @ 02052504 00005013
    popeq    {r3, r4, r5, r6, r7, pc} @ 02052508 f880bd08
    ldrh     r0, [r6]                 @ 0205250C b000d6e1
    cmp      r0, #0x100               @ 02052510 010c50e3
    ldrheq   r0, [r6, #2]             @ 02052514 b200d601
    cmpeq    r0, #8                   @ 02052518 08005003
    ldrheq   r1, [r6, #4]             @ 0205251C b410d601
    ldreq    r0, [pc, #0xf8]          @ 02052520 f8009f05
    cmpeq    r1, r0                   @ 02052524 00005101
    popne    {r3, r4, r5, r6, r7, pc} @ 02052528 f880bd18
    ldrh     r1, [r6, #6]             @ 0205252C b610d6e1
    lsl      r0, r1, #8               @ 02052530 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02052534 410480e1
    lsl      r0, r0, #0x10            @ 02052538 0008a0e1
    lsr      r4, r0, #0x10            @ 0205253C 2048a0e1
    cmp      r4, #1                   @ 02052540 010054e3
    beq      loc_02052550             @ 02052544 0100000a
    cmp      r4, #2                   @ 02052548 020054e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0205254C f880bd18
loc_02052550:
    ldrh     r5, [r6, #0x10]          @ 02052550 b051d6e1
    ldrh     r3, [r6, #0xe]           @ 02052554 be30d6e1
    ldrh     lr, [r6, #0x1a]          @ 02052558 bae1d6e1
    lsl      r0, r5, #8               @ 0205255C 0504a0e1
    lsl      r1, r3, #8               @ 02052560 0314a0e1
    orr      r3, r1, r3, asr #8       @ 02052564 433481e1
    orr      r1, r0, r5, asr #8       @ 02052568 451480e1
    lsl      r0, r3, #0x10            @ 0205256C 0308a0e1
    lsl      r1, r1, #0x10            @ 02052570 0118a0e1
    ldrh     ip, [r6, #0x18]          @ 02052574 b8c1d6e1
    ldr      r2, [pc, #0x9c]          @ 02052578 9c209fe5
    lsr      r3, r0, #0x10            @ 0205257C 2038a0e1
    lsr      r1, r1, #0x10            @ 02052580 2118a0e1
    ldr      r0, [r2, #0x50]          @ 02052584 500092e5
    orr      r1, r1, r3, lsl #16      @ 02052588 031881e1
    lsl      r3, ip, #8               @ 0205258C 0c34a0e1
    lsl      r2, lr, #8               @ 02052590 0e24a0e1
    orr      ip, r3, ip, asr #8       @ 02052594 4cc483e1
    orr      r3, r2, lr, asr #8       @ 02052598 4e3482e1
    lsl      r2, ip, #0x10            @ 0205259C 0c28a0e1
    lsl      r3, r3, #0x10            @ 020525A0 0338a0e1
    lsr      ip, r2, #0x10            @ 020525A4 22c8a0e1
    lsr      r2, r3, #0x10            @ 020525A8 2328a0e1
    mov      r5, #1                   @ 020525AC 0150a0e3
    cmp      r1, r0                   @ 020525B0 000051e1
    movne    r5, #0                   @ 020525B4 0050a013
    orr      r2, r2, ip, lsl #16      @ 020525B8 0c2882e1
    mov      r7, #1                   @ 020525BC 0170a0e3
    cmp      r0, r2                   @ 020525C0 020050e1
    movne    r7, #0                   @ 020525C4 0070a013
    cmp      r5, #0                   @ 020525C8 000055e3
    bne      loc_020525DC             @ 020525CC 0200001a
    mov      r2, r7                   @ 020525D0 0720a0e1
    add      r0, r6, #8               @ 020525D4 080086e2
    bl       timer_0205186C           @ 020525D8 a3fcffeb
loc_020525DC:
    cmp      r4, #1                   @ 020525DC 010054e3
    bne      loc_020525F8             @ 020525E0 0400001a
    cmp      r7, #0                   @ 020525E4 000057e3
    beq      loc_020525F8             @ 020525E8 0200000a
    mov      r0, r6                   @ 020525EC 0600a0e1
    bl       sub_0205242C             @ 020525F0 8dffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020525F4 f880bde8
loc_020525F8:
    cmp      r4, #2                   @ 020525F8 020054e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020525FC f880bd18
    cmp      r7, #0                   @ 02052600 000057e3
    cmpne    r5, #0                   @ 02052604 00005513
    ldrne    r0, [pc, #0xc]           @ 02052608 0c009f15
    movne    r1, #1                   @ 0205260C 0110a013
    strbne   r1, [r0, #1]             @ 02052610 0110c015
    pop      {r3, r4, r5, r6, r7, pc} @ 02052614 f880bde8
    .word    0x02164FF0          @ 02052618
    .word    0x02164F88          @ 0205261C
    .word    0x00000406          @ 02052620

@ ======================================================================
@ sub_02052624  [arm]  addr=0x02052624 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205113C, sub_02051600, sub_020516C8, sub_02051BA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052624:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02052624 f8402de9
    sub      sp, sp, #8               @ 02052628 08d04de2
    mov      r6, r0                   @ 0205262C 0060a0e1
    ldrh     r4, [r6, #0xe]           @ 02052630 be40d6e1
    ldrh     r3, [r6, #0xc]           @ 02052634 bc30d6e1
    mov      r5, r1                   @ 02052638 0150a0e1
    lsl      r0, r4, #8               @ 0205263C 0404a0e1
    lsl      r1, r3, #8               @ 02052640 0314a0e1
    orr      r3, r1, r3, asr #8       @ 02052644 433481e1
    orr      r1, r0, r4, asr #8       @ 02052648 441480e1
    lsl      r0, r3, #0x10            @ 0205264C 0308a0e1
    lsl      r1, r1, #0x10            @ 02052650 0118a0e1
    lsr      r3, r0, #0x10            @ 02052654 2038a0e1
    lsr      r0, r1, #0x10            @ 02052658 2108a0e1
    orr      r0, r0, r3, lsl #16      @ 0205265C 030880e1
    mov      r4, r2                   @ 02052660 0240a0e1
    bl       sub_0205113C             @ 02052664 b4faffeb
    movs     r7, r0                   @ 02052668 0070b0e1
    addeq    sp, sp, #8               @ 0205266C 08d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 02052670 f880bd08
    bl       sub_02051600             @ 02052674 e1fbffeb
    cmp      r0, #0                   @ 02052678 000050e3
    bne      loc_02052690             @ 0205267C 0300001a
    mov      r0, r7                   @ 02052680 0700a0e1
    bl       sub_020516C8             @ 02052684 0ffcffeb
    add      sp, sp, #8               @ 02052688 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0205268C f880bde8
loc_02052690:
    ldrh     r0, [r5, #2]             @ 02052690 b200d5e1
    mov      r2, #0                   @ 02052694 0020a0e3
    strb     r2, [r5]                 @ 02052698 0020c5e5
    add      r0, r0, #8               @ 0205269C 080080e2
    add      r0, r0, r0, lsr #16      @ 020526A0 200880e0
    strh     r0, [r5, #2]             @ 020526A4 b200c5e1
    ldrh     ip, [r6, #0xe]           @ 020526A8 bec0d6e1
    ldrh     r6, [r6, #0xc]           @ 020526AC bc60d6e1
    mov      r0, r5                   @ 020526B0 0500a0e1
    lsl      r1, ip, #8               @ 020526B4 0c14a0e1
    lsl      r3, r6, #8               @ 020526B8 0634a0e1
    orr      r5, r3, r6, asr #8       @ 020526BC 465483e1
    orr      r3, r1, ip, asr #8       @ 020526C0 4c3481e1
    lsl      r1, r5, #0x10            @ 020526C4 0518a0e1
    lsl      r3, r3, #0x10            @ 020526C8 0338a0e1
    lsr      r5, r1, #0x10            @ 020526CC 2158a0e1
    lsr      r1, r3, #0x10            @ 020526D0 2318a0e1
    orr      r5, r1, r5, lsl #16      @ 020526D4 055881e1
    mov      r1, r4                   @ 020526D8 0410a0e1
    mov      r3, r2                   @ 020526DC 0230a0e1
    str      r5, [sp]                 @ 020526E0 00508de5
    mov      r4, #1                   @ 020526E4 0140a0e3
    str      r4, [sp, #4]             @ 020526E8 04408de5
    bl       sub_02051BA0             @ 020526EC 2bfdffeb
    add      sp, sp, #8               @ 020526F0 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020526F4 f880bde8

@ ======================================================================
@ sub_020526F8  [arm]  addr=0x020526F8 size=0x100  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02008260, sub_02005764, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020526F8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020526F8 f0412de9
    mov      r8, r0                   @ 020526FC 0080a0e1
    mov      r7, r1                   @ 02052700 0170a0e1
    mov      r6, r2                   @ 02052704 0260a0e1
    bl       os_disable_irq           @ 02052708 f9d2feeb
    ldr      r1, [pc, #0xe0]          @ 0205270C e0109fe5 | ptr 0x0215C1E0
    mov      r5, r0                   @ 02052710 0050a0e1
    ldr      r1, [r1, #8]             @ 02052714 081091e5
    cmp      r1, #0                   @ 02052718 000051e3
    beq      loc_020527E8             @ 0205271C 3100000a
loc_02052720:
    ldr      r4, [r1, #0xa4]          @ 02052720 a44091e5
    cmp      r4, #0                   @ 02052724 000054e3
    ldrne    r3, [r4]                 @ 02052728 00309415
    cmpne    r3, #0                   @ 0205272C 00005313
    beq      loc_020527DC             @ 02052730 2900000a
    ldrb     r0, [r4, #8]             @ 02052734 0800d4e5
    cmp      r0, #0xb                 @ 02052738 0b0050e3
    ldrheq   r2, [r7, #4]             @ 0205273C b420d701
    lsleq    r0, r3, #0x10            @ 02052740 0308a001
    cmpeq    r2, r0, lsr #16          @ 02052744 20085201
    ldrheq   r2, [r4, #0xa]           @ 02052748 ba20d401
    ldrheq   r0, [r7, #6]             @ 0205274C b600d701
    cmpeq    r2, r0                   @ 02052750 00005201
    ldreq    r0, [r4, #0x50]          @ 02052754 50009405
    cmpeq    r0, #0                   @ 02052758 00005003
    bne      loc_020527DC             @ 0205275C 1e00001a
    ldrh     lr, [r8, #0xe]           @ 02052760 bee0d8e1
    ldrh     ip, [r8, #0xc]           @ 02052764 bcc0d8e1
    ldr      r0, [r4, #0x1c]          @ 02052768 1c0094e5
    lsl      r2, lr, #8               @ 0205276C 0e24a0e1
    lsl      r3, ip, #8               @ 02052770 0c34a0e1
    orr      ip, r3, ip, asr #8       @ 02052774 4cc483e1
    orr      r3, r2, lr, asr #8       @ 02052778 4e3482e1
    lsl      r2, ip, #0x10            @ 0205277C 0c28a0e1
    lsl      r3, r3, #0x10            @ 02052780 0338a0e1
    lsr      ip, r2, #0x10            @ 02052784 22c8a0e1
    lsr      r2, r3, #0x10            @ 02052788 2328a0e1
    orr      r2, r2, ip, lsl #16      @ 0205278C 0c2882e1
    cmp      r0, r2                   @ 02052790 020050e1
    bne      loc_020527DC             @ 02052794 1000001a
    ldr      r1, [r4, #0x48]          @ 02052798 481094e5
    sub      r0, r6, #8               @ 0205279C 080046e2
    cmp      r0, r1                   @ 020527A0 010050e1
    strhi    r1, [r4, #0x50]          @ 020527A4 50108485
    strls    r0, [r4, #0x50]          @ 020527A8 50008495
    ldr      r1, [r4, #0x4c]          @ 020527AC 4c1094e5
    ldr      r2, [r4, #0x50]          @ 020527B0 502094e5
    add      r0, r7, #8               @ 020527B4 080087e2
    bl       sub_02008260             @ 020527B8 a8d6feeb
    ldr      r0, [r4, #4]             @ 020527BC 040094e5
    cmp      r0, #3                   @ 020527C0 030050e3
    bne      loc_020527E8             @ 020527C4 0700001a
    mov      r0, #0                   @ 020527C8 0000a0e3
    str      r0, [r4, #4]             @ 020527CC 040084e5
    ldr      r0, [r4]                 @ 020527D0 000094e5
    bl       sub_02005764             @ 020527D4 e2cbfeeb
    b        loc_020527E8             @ 020527D8 020000ea
loc_020527DC:
    ldr      r1, [r1, #0x68]          @ 020527DC 681091e5
    cmp      r1, #0                   @ 020527E0 000051e3
    bne      loc_02052720             @ 020527E4 cdffff1a
loc_020527E8:
    mov      r0, r5                   @ 020527E8 0500a0e1
    bl       os_restore_irq           @ 020527EC c5d2feeb
    pop      {r4, r5, r6, r7, r8, pc} @ 020527F0 f081bde8
    .word    0x0215C1E0          @ 020527F4

@ ======================================================================
@ sub_020527F8  [arm]  addr=0x020527F8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051160, sub_0205119C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020527F8:
    .arm
    push     {r3, r4, r5, lr}         @ 020527F8 38402de9
    movs     r5, r0                   @ 020527FC 0050b0e1
    mov      r4, r1                   @ 02052800 0140a0e1
    beq      loc_02052850             @ 02052804 1100000a
    bl       sub_02051160             @ 02052808 54faffeb
    cmp      r0, #0                   @ 0205280C 000050e3
    bne      loc_02052850             @ 02052810 0e00001a
    mov      r0, r5                   @ 02052814 0500a0e1
    bl       sub_0205119C             @ 02052818 5ffaffeb
    cmp      r0, #0                   @ 0205281C 000050e3
    bne      loc_02052850             @ 02052820 0a00001a
    cmp      r4, #0                   @ 02052824 000054e3
    beq      loc_02052850             @ 02052828 0800000a
    mov      r0, r4                   @ 0205282C 0400a0e1
    bl       sub_02051160             @ 02052830 4afaffeb
    cmp      r0, #0                   @ 02052834 000050e3
    bne      loc_02052850             @ 02052838 0400001a
    mov      r0, r4                   @ 0205283C 0400a0e1
    bl       sub_0205119C             @ 02052840 55faffeb
    cmp      r0, #0                   @ 02052844 000050e3
    moveq    r0, #1                   @ 02052848 0100a003
    popeq    {r3, r4, r5, pc}         @ 0205284C 3880bd08
loc_02052850:
    mov      r0, #0                   @ 02052850 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02052854 3880bde8

@ ======================================================================
@ sub_02052858  [arm]  addr=0x02052858 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02051090, sub_020527F8, sub_020526F8, sub_02052624
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052858:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02052858 f0412de9
    mov      r4, r2                   @ 0205285C 0240a0e1
    mov      r6, r0                   @ 02052860 0060a0e1
    mov      r5, r1                   @ 02052864 0150a0e1
    cmp      r4, #8                   @ 02052868 080054e3
    poplo    {r4, r5, r6, r7, r8, pc} @ 0205286C f081bd38
    mov      r0, r5                   @ 02052870 0500a0e1
    mov      r1, r4                   @ 02052874 0410a0e1
    bl       sub_02051090             @ 02052878 04faffeb
    ldr      r1, [pc, #0xa8]          @ 0205287C a8109fe5
    cmp      r0, r1                   @ 02052880 010050e1
    popne    {r4, r5, r6, r7, r8, pc} @ 02052884 f081bd18
    ldrh     r0, [r6, #0x12]          @ 02052888 b201d6e1
    ldrh     r8, [r6, #0x10]          @ 0205288C b081d6e1
    ldrh     r7, [r6, #0xe]           @ 02052890 be70d6e1
    ldrh     lr, [r6, #0xc]           @ 02052894 bce0d6e1
    lsl      r2, r8, #8               @ 02052898 0824a0e1
    orr      r2, r2, r8, asr #8       @ 0205289C 482482e1
    lsl      ip, lr, #8               @ 020528A0 0ec4a0e1
    lsl      r2, r2, #0x10            @ 020528A4 0228a0e1
    lsl      r3, r7, #8               @ 020528A8 0734a0e1
    orr      lr, ip, lr, asr #8       @ 020528AC 4ee48ce1
    lsl      r1, r0, #8               @ 020528B0 0014a0e1
    orr      ip, r3, r7, asr #8       @ 020528B4 47c483e1
    orr      r3, r1, r0, asr #8       @ 020528B8 403481e1
    lsl      r0, lr, #0x10            @ 020528BC 0e08a0e1
    lsl      r1, ip, #0x10            @ 020528C0 0c18a0e1
    lsr      ip, r0, #0x10            @ 020528C4 20c8a0e1
    lsr      r0, r1, #0x10            @ 020528C8 2108a0e1
    lsl      r3, r3, #0x10            @ 020528CC 0338a0e1
    lsr      r2, r2, #0x10            @ 020528D0 2228a0e1
    lsr      r1, r3, #0x10            @ 020528D4 2318a0e1
    orr      r0, r0, ip, lsl #16      @ 020528D8 0c0880e1
    orr      r1, r1, r2, lsl #16      @ 020528DC 021881e1
    bl       sub_020527F8             @ 020528E0 c4ffffeb
    cmp      r0, #0                   @ 020528E4 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020528E8 f081bd08
    ldrb     r0, [r5]                 @ 020528EC 0000d5e5
    cmp      r0, #0                   @ 020528F0 000050e3
    beq      loc_02052904             @ 020528F4 0200000a
    cmp      r0, #8                   @ 020528F8 080050e3
    beq      loc_02052918             @ 020528FC 0500000a
    pop      {r4, r5, r6, r7, r8, pc} @ 02052900 f081bde8
loc_02052904:
    mov      r0, r6                   @ 02052904 0600a0e1
    mov      r1, r5                   @ 02052908 0510a0e1
    mov      r2, r4                   @ 0205290C 0420a0e1
    bl       sub_020526F8             @ 02052910 78ffffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02052914 f081bde8
loc_02052918:
    mov      r0, r6                   @ 02052918 0600a0e1
    mov      r1, r5                   @ 0205291C 0510a0e1
    mov      r2, r4                   @ 02052920 0420a0e1
    bl       sub_02052624             @ 02052924 3effffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02052928 f081bde8
    .word    0x0000FFFF          @ 0205292C

@ ======================================================================
@ sub_02052930  [arm]  addr=0x02052930 size=0xD4  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052930:
    .arm
    push     {r4, r5, r6, lr}         @ 02052930 70402de9
    ldr      r2, [pc, #0xc4]          @ 02052934 c4209fe5 | ptr 0x0215C1E0
    ldr      ip, [r2, #8]             @ 02052938 08c092e5
    cmp      ip, #0                   @ 0205293C 00005ce3
    beq      loc_020529F8             @ 02052940 2c00000a
loc_02052944:
    ldr      r3, [ip, #0xa4]          @ 02052944 a4309ce5
    cmp      r3, #0                   @ 02052948 000053e3
    ldrne    r2, [r3]                 @ 0205294C 00209315
    cmpne    r2, #0                   @ 02052950 00005213
    beq      loc_020529EC             @ 02052954 2400000a
    ldrb     r2, [r3, #8]             @ 02052958 0820d3e5
    cmp      r2, #1                   @ 0205295C 010052e3
    bne      loc_020529EC             @ 02052960 2100001a
    ldrh     r5, [r1, #2]             @ 02052964 b250d1e1
    ldrh     r4, [r3, #0xa]           @ 02052968 ba40d3e1
    lsl      r2, r5, #8               @ 0205296C 0524a0e1
    orr      r2, r2, r5, asr #8       @ 02052970 452482e1
    lsl      r2, r2, #0x10            @ 02052974 0228a0e1
    cmp      r4, r2, lsr #16          @ 02052978 220854e1
    bne      loc_020529EC             @ 0205297C 1a00001a
    ldrh     r5, [r3, #0x18]          @ 02052980 b851d3e1
    cmp      r5, #0                   @ 02052984 000055e3
    beq      loc_020529A4             @ 02052988 0500000a
    ldrh     r4, [r1]                 @ 0205298C b040d1e1
    lsl      r2, r4, #8               @ 02052990 0424a0e1
    orr      r2, r2, r4, asr #8       @ 02052994 442482e1
    lsl      r2, r2, #0x10            @ 02052998 0228a0e1
    cmp      r5, r2, lsr #16          @ 0205299C 220855e1
    bne      loc_020529EC             @ 020529A0 1100001a
loc_020529A4:
    ldr      r2, [r3, #0x1c]          @ 020529A4 1c2093e5
    cmp      r2, #0                   @ 020529A8 000052e3
    beq      loc_020529E4             @ 020529AC 0c00000a
    ldrh     r6, [r0, #0xe]           @ 020529B0 be60d0e1
    ldrh     r5, [r0, #0xc]           @ 020529B4 bc50d0e1
    lsl      r4, r6, #8               @ 020529B8 0644a0e1
    lsl      lr, r5, #8               @ 020529BC 05e4a0e1
    orr      lr, lr, r5, asr #8       @ 020529C0 45e48ee1
    orr      r4, r4, r6, asr #8       @ 020529C4 464484e1
    lsl      lr, lr, #0x10            @ 020529C8 0ee8a0e1
    lsl      r4, r4, #0x10            @ 020529CC 0448a0e1
    lsr      lr, lr, #0x10            @ 020529D0 2ee8a0e1
    lsr      r4, r4, #0x10            @ 020529D4 2448a0e1
    orr      r4, r4, lr, lsl #16      @ 020529D8 0e4884e1
    cmp      r2, r4                   @ 020529DC 040052e1
    bne      loc_020529EC             @ 020529E0 0100001a
loc_020529E4:
    mov      r0, r3                   @ 020529E4 0300a0e1
    pop      {r4, r5, r6, pc}         @ 020529E8 7080bde8
loc_020529EC:
    ldr      ip, [ip, #0x68]          @ 020529EC 68c09ce5
    cmp      ip, #0                   @ 020529F0 00005ce3
    bne      loc_02052944             @ 020529F4 d2ffff1a
loc_020529F8:
    mov      r0, #0                   @ 020529F8 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020529FC 7080bde8
    .word    0x0215C1E0          @ 02052A00

@ ======================================================================
@ sub_02052A04  [arm]  addr=0x02052A04 size=0xB4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052A04:
    .arm
    push     {r4, r5, r6, lr}         @ 02052A04 70402de9
    ldrb     r4, [r2, #8]             @ 02052A08 0840d2e5
    mov      r3, #0                   @ 02052A0C 0030a0e3
    mov      r5, r3                   @ 02052A10 0350a0e1
    cmp      r4, #0xa                 @ 02052A14 0a0054e3
    cmpne    r4, #0xb                 @ 02052A18 0b005413
    movne    r5, #1                   @ 02052A1C 0150a013
    mov      ip, r3                   @ 02052A20 03c0a0e1
    mov      r6, r3                   @ 02052A24 0360a0e1
    cmp      r5, #0                   @ 02052A28 000055e3
    beq      loc_02052A4C             @ 02052A2C 0600000a
    ldrh     lr, [r1, #2]             @ 02052A30 b2e0d1e1
    ldrh     r5, [r2, #0xa]           @ 02052A34 ba50d2e1
    lsl      r4, lr, #8               @ 02052A38 0e44a0e1
    orr      r4, r4, lr, asr #8       @ 02052A3C 4e4484e1
    lsl      lr, r4, #0x10            @ 02052A40 04e8a0e1
    cmp      r5, lr, lsr #16          @ 02052A44 2e0855e1
    moveq    r6, #1                   @ 02052A48 0160a003
loc_02052A4C:
    cmp      r6, #0                   @ 02052A4C 000056e3
    beq      loc_02052A70             @ 02052A50 0600000a
    ldrh     lr, [r1]                 @ 02052A54 b0e0d1e1
    ldrh     r4, [r2, #0x18]          @ 02052A58 b841d2e1
    lsl      r1, lr, #8               @ 02052A5C 0e14a0e1
    orr      r1, r1, lr, asr #8       @ 02052A60 4e1481e1
    lsl      r1, r1, #0x10            @ 02052A64 0118a0e1
    cmp      r4, r1, lsr #16          @ 02052A68 210854e1
    moveq    ip, #1                   @ 02052A6C 01c0a003
loc_02052A70:
    cmp      ip, #0                   @ 02052A70 00005ce3
    beq      loc_02052AB0             @ 02052A74 0d00000a
    ldrh     lr, [r0, #0xc]           @ 02052A78 bce0d0e1
    ldrh     r4, [r0, #0xe]           @ 02052A7C be40d0e1
    ldr      ip, [r2, #0x1c]          @ 02052A80 1cc092e5
    lsl      r1, lr, #8               @ 02052A84 0e14a0e1
    lsl      r0, r4, #8               @ 02052A88 0404a0e1
    orr      r2, r1, lr, asr #8       @ 02052A8C 4e2481e1
    orr      r1, r0, r4, asr #8       @ 02052A90 441480e1
    lsl      r0, r2, #0x10            @ 02052A94 0208a0e1
    lsl      r1, r1, #0x10            @ 02052A98 0118a0e1
    lsr      r2, r0, #0x10            @ 02052A9C 2028a0e1
    lsr      r0, r1, #0x10            @ 02052AA0 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 02052AA4 020880e1
    cmp      ip, r0                   @ 02052AA8 00005ce1
    moveq    r3, #1                   @ 02052AAC 0130a003
loc_02052AB0:
    mov      r0, r3                   @ 02052AB0 0300a0e1
    pop      {r4, r5, r6, pc}         @ 02052AB4 7080bde8

@ ======================================================================
@ sub_02052AB8  [arm]  addr=0x02052AB8 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_02052A04
@   - Called from 5 known site(s)
@ ======================================================================
sub_02052AB8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02052AB8 f8402de9
    ldr      r2, [pc, #0x54]          @ 02052ABC 54209fe5 | ptr 0x0215C1E0
    mov      r7, r0                   @ 02052AC0 0070a0e1
    ldr      r5, [r2, #8]             @ 02052AC4 085092e5
    mov      r6, r1                   @ 02052AC8 0160a0e1
    cmp      r5, #0                   @ 02052ACC 000055e3
    beq      loc_02052B10             @ 02052AD0 0e00000a
loc_02052AD4:
    ldr      r4, [r5, #0xa4]          @ 02052AD4 a44095e5
    cmp      r4, #0                   @ 02052AD8 000054e3
    ldrne    r0, [r4]                 @ 02052ADC 00009415
    cmpne    r0, #0                   @ 02052AE0 00005013
    beq      loc_02052B04             @ 02052AE4 0600000a
    mov      r0, r7                   @ 02052AE8 0700a0e1
    mov      r1, r6                   @ 02052AEC 0610a0e1
    mov      r2, r4                   @ 02052AF0 0420a0e1
    bl       sub_02052A04             @ 02052AF4 c2ffffeb
    cmp      r0, #0                   @ 02052AF8 000050e3
    movne    r0, r4                   @ 02052AFC 0400a011
    popne    {r3, r4, r5, r6, r7, pc} @ 02052B00 f880bd18
loc_02052B04:
    ldr      r5, [r5, #0x68]          @ 02052B04 685095e5
    cmp      r5, #0                   @ 02052B08 000055e3
    bne      loc_02052AD4             @ 02052B0C f0ffff1a
loc_02052B10:
    mov      r0, #0                   @ 02052B10 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02052B14 f880bde8
    .word    0x0215C1E0          @ 02052B18

@ ======================================================================
@ memcpy_02052B1C  [arm]  addr=0x02052B1C size=0xE4  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_02052B1C:
    .arm
    push     {r3, lr}                 @ 02052B1C 08402de9
    mov      r2, #0x218               @ 02052B20 862fa0e3
    strh     r2, [r1, #0x3a]          @ 02052B24 ba23c1e1
    ldrb     r2, [r0, #0xc]           @ 02052B28 0c20d0e5
    add      r0, r0, #0x14            @ 02052B2C 140080e2
    and      r3, r2, #0xf0            @ 02052B30 f03002e2
    asr      r2, r3, #1               @ 02052B34 c320a0e1
    add      r2, r3, r2, lsr #30      @ 02052B38 222f83e0
    asr      r2, r2, #2               @ 02052B3C 4221a0e1
    sub      r2, r2, #0x14            @ 02052B40 142042e2
    cmp      r2, #0                   @ 02052B44 000052e3
    sub      lr, r2, #1               @ 02052B48 01e042e2
    pople    {r3, pc}                 @ 02052B4C 0880bdd8
    mov      r3, #1                   @ 02052B50 0130a0e3
loc_02052B54:
    ldrb     r2, [r0], #1             @ 02052B54 0120d0e4
    cmp      r2, #4                   @ 02052B58 040052e3
    addls    pc, pc, r2, lsl #2       @ 02052B5C 02f18f90
    b        loc_02052BD0             @ 02052B60 1a0000ea
    .word    0xEA000003          @ 02052B64
    .word    0xEA000020          @ 02052B68
    .word    0xEA000002          @ 02052B6C
    .word    0xEA000016          @ 02052B70
    .word    0xEA00000C          @ 02052B74
    .word    0xE8BD8008          @ 02052B78
    .word    0xE35E0002          @ 02052B7C
    .word    0xD8BD8008          @ 02052B80
    .word    0xE5D02000          @ 02052B84
    .word    0xE3520004          @ 02052B88
    .word    0x18BD8008          @ 02052B8C
    .word    0xE5D0C001          @ 02052B90
    .word    0xE5D02002          @ 02052B94
    .word    0xE2800003          @ 02052B98
    .word    0xE24EE003          @ 02052B9C
    .word    0xE182240C          @ 02052BA0
    .word    0xE1C123BA          @ 02052BA4
    .word    0xEA000010          @ 02052BA8
    .word    0xE35E0000          @ 02052BAC
    .word    0xD8BD8008          @ 02052BB0
    .word    0xE5D02000          @ 02052BB4
    .word    0xE3520002          @ 02052BB8
    .word    0x18BD8008          @ 02052BBC
    .word    0xE5C13033          @ 02052BC0
    .word    0xE2800001          @ 02052BC4
    .word    0xE24EE001          @ 02052BC8
    .word    0xEA000007          @ 02052BCC
loc_02052BD0:
    cmp      lr, #0                   @ 02052BD0 00005ee3
    pople    {r3, pc}                 @ 02052BD4 0880bdd8
    ldrb     r2, [r0]                 @ 02052BD8 0020d0e5
    cmp      r2, #2                   @ 02052BDC 020052e3
    poplo    {r3, pc}                 @ 02052BE0 0880bd38
    sub      r2, r2, #1               @ 02052BE4 012042e2
    sub      lr, lr, r2               @ 02052BE8 02e04ee0
    add      r0, r0, r2               @ 02052BEC 020080e0
    cmp      lr, #0                   @ 02052BF0 00005ee3
    sub      lr, lr, #1               @ 02052BF4 01e04ee2
    bgt      loc_02052B54             @ 02052BF8 d5ffffca
    pop      {r3, pc}                 @ 02052BFC 0880bde8

@ ======================================================================
@ sub_02052C00  [arm]  addr=0x02052C00 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205113C, sub_02051600
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052C00:
    .arm
    push     {r3, lr}                 @ 02052C00 08402de9
    bl       sub_0205113C             @ 02052C04 4cf9ffeb
    cmp      r0, #0                   @ 02052C08 000050e3
    moveq    r0, #1                   @ 02052C0C 0100a003
    popeq    {r3, pc}                 @ 02052C10 0880bd08
    bl       sub_02051600             @ 02052C14 79faffeb
    pop      {r3, pc}                 @ 02052C18 0880bde8

@ ======================================================================
@ sub_02052C1C  [arm]  addr=0x02052C1C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052C00, sub_02051F88, sub_0205113C, sub_020516C8
@   - Called from 4 known site(s)
@ ======================================================================
sub_02052C1C:
    .arm
    push     {r3, r4, r5, lr}         @ 02052C1C 38402de9
    mov      r5, r0                   @ 02052C20 0050a0e1
    ldr      r0, [r5, #0x1c]          @ 02052C24 1c0095e5
    mov      r4, r1                   @ 02052C28 0140a0e1
    bl       sub_02052C00             @ 02052C2C f3ffffeb
    cmp      r0, #0                   @ 02052C30 000050e3
    ldreq    r0, [pc, #0x34]          @ 02052C34 34009f05 | ptr 0x0215C1E0
    ldreq    r1, [pc, #0x34]          @ 02052C38 34109f05
    ldreq    r0, [r0, #4]             @ 02052C3C 04009005
    cmpeq    r0, r1                   @ 02052C40 01005001
    beq      loc_02052C60             @ 02052C44 0500000a
    mov      r0, #0                   @ 02052C48 0000a0e3
    mov      r1, r0                   @ 02052C4C 0010a0e1
    mov      r2, r5                   @ 02052C50 0520a0e1
    mov      r3, r4                   @ 02052C54 0430a0e1
    bl       sub_02051F88             @ 02052C58 cafcffeb
    pop      {r3, r4, r5, pc}         @ 02052C5C 3880bde8
loc_02052C60:
    ldr      r0, [r5, #0x1c]          @ 02052C60 1c0095e5
    bl       sub_0205113C             @ 02052C64 34f9ffeb
    bl       sub_020516C8             @ 02052C68 96faffeb
    pop      {r3, r4, r5, pc}         @ 02052C6C 3880bde8
    .word    0x0215C1E0          @ 02052C70
    .word    0x021653C0          @ 02052C74

@ ======================================================================
@ timer_02052C78  [arm]  addr=0x02052C78 size=0x90  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick, timer_020552EC, sub_02052C1C
@   - Called from 8 known site(s)
@ ======================================================================
timer_02052C78:
    .arm
    push     {r4, lr}                 @ 02052C78 10402de9
    mov      r4, r0                   @ 02052C7C 0040a0e1
    cmp      r1, #2                   @ 02052C80 020051e3
    beq      loc_02052CF4             @ 02052C84 1a00000a
    ldr      r2, [r4, #0x28]          @ 02052C88 282094e5
    ldr      r0, [r4, #0x24]          @ 02052C8C 240094e5
    cmp      r2, r0                   @ 02052C90 000052e1
    bne      loc_02052CB4             @ 02052C94 0600001a
    ldr      r2, [r4, #0x48]          @ 02052C98 482094e5
    ldr      r0, [r4, #0x50]          @ 02052C9C 500094e5
    ldrh     r3, [r4, #0x30]          @ 02052CA0 b033d4e1
    sub      r0, r2, r0               @ 02052CA4 000042e0
    lsl      r0, r0, #0x10            @ 02052CA8 0008a0e1
    cmp      r3, r0, lsr #16          @ 02052CAC 200853e1
    popeq    {r4, pc}                 @ 02052CB0 1080bd08
loc_02052CB4:
    cmp      r1, #1                   @ 02052CB4 010051e3
    beq      loc_02052CF4             @ 02052CB8 0d00000a
    ldrb     r0, [r4, #0x32]          @ 02052CBC 3200d4e5
    add      r1, r0, #1               @ 02052CC0 011080e2
    and      r0, r1, #0xff            @ 02052CC4 ff0001e2
    strb     r1, [r4, #0x32]          @ 02052CC8 3210c4e5
    cmp      r0, #2                   @ 02052CCC 020050e3
    bhs      loc_02052CF4             @ 02052CD0 0700002a
    bl       os_get_tick              @ 02052CD4 58cffeeb
    ldr      r2, [r4, #0x2c]          @ 02052CD8 2c2094e5
    ldr      r1, [pc, #0x20]          @ 02052CDC 20109fe5
    sub      r0, r0, r2               @ 02052CE0 020040e0
    cmp      r0, r1                   @ 02052CE4 010050e1
    bhs      loc_02052CF4             @ 02052CE8 0100002a
    bl       timer_020552EC           @ 02052CEC 7e0900eb
    pop      {r4, pc}                 @ 02052CF0 1080bde8
loc_02052CF4:
    mov      r0, r4                   @ 02052CF4 0400a0e1
    mov      r1, #0x10                @ 02052CF8 1010a0e3
    bl       sub_02052C1C             @ 02052CFC c6ffffeb
    pop      {r4, pc}                 @ 02052D00 1080bde8
    .word    0x0001991B          @ 02052D04

@ ======================================================================
@ thunk_02052D08  [arm]  addr=0x02052D08 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02052D08:
    .arm
    ldr      ip, [pc, #4]             @ 02052D08 04c09fe5 | func pointer
    mov      r1, #0x11                @ 02052D0C 1110a0e3
    bx       ip                       @ 02052D10 1cff2fe1
    .word    0x02052C1C          @ 02052D14 | func pointer -> sub_02052C1C

@ ======================================================================
@ sub_02052D18  [arm]  addr=0x02052D18 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02052C1C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02052D18:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02052D18 f0412de9
    ldr      r5, [pc, #0x10c]         @ 02052D1C 0c519fe5
    mov      r4, #0                   @ 02052D20 0040a0e3
    mov      r8, r0                   @ 02052D24 0080a0e1
    mov      r7, r1                   @ 02052D28 0170a0e1
    mov      r6, r2                   @ 02052D2C 0260a0e1
    mov      r0, r5                   @ 02052D30 0500a0e1
    mov      r1, r4                   @ 02052D34 0410a0e1
    mov      r2, #0xa0                @ 02052D38 a020a0e3
    bl       mi_cpu_fill8             @ 02052D3C 91d4feeb
    ldrh     r1, [r7, #2]             @ 02052D40 b210d7e1
    lsl      r0, r1, #8               @ 02052D44 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02052D48 410480e1
    strh     r0, [r5, #0xa]           @ 02052D4C ba00c5e1
    ldrh     r1, [r7]                 @ 02052D50 b010d7e1
    lsl      r0, r1, #8               @ 02052D54 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02052D58 410480e1
    strh     r0, [r5, #0x18]          @ 02052D5C b801c5e1
    ldrh     r3, [r8, #0xe]           @ 02052D60 be30d8e1
    ldrh     r2, [r8, #0xc]           @ 02052D64 bc20d8e1
    lsl      r0, r3, #8               @ 02052D68 0304a0e1
    lsl      r1, r2, #8               @ 02052D6C 0214a0e1
    orr      r2, r1, r2, asr #8       @ 02052D70 422481e1
    orr      r1, r0, r3, asr #8       @ 02052D74 431480e1
    lsl      r0, r2, #0x10            @ 02052D78 0208a0e1
    lsl      r1, r1, #0x10            @ 02052D7C 0118a0e1
    lsr      r2, r0, #0x10            @ 02052D80 2028a0e1
    lsr      r0, r1, #0x10            @ 02052D84 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 02052D88 020880e1
    str      r0, [r5, #0x1c]          @ 02052D8C 1c0085e5
    ldrb     r0, [r7, #0xd]           @ 02052D90 0d00d7e5
    tst      r0, #0x10                @ 02052D94 100010e3
    beq      loc_02052DDC             @ 02052D98 0f00000a
    ldrh     r4, [r7, #0xa]           @ 02052D9C ba40d7e1
    ldrh     r3, [r7, #8]             @ 02052DA0 b830d7e1
    mov      r0, r5                   @ 02052DA4 0500a0e1
    lsl      r1, r4, #8               @ 02052DA8 0414a0e1
    lsl      r2, r3, #8               @ 02052DAC 0324a0e1
    orr      r3, r2, r3, asr #8       @ 02052DB0 433482e1
    orr      r2, r1, r4, asr #8       @ 02052DB4 442481e1
    lsl      r1, r3, #0x10            @ 02052DB8 0318a0e1
    lsl      r2, r2, #0x10            @ 02052DBC 0228a0e1
    lsr      r3, r1, #0x10            @ 02052DC0 2138a0e1
    lsr      r1, r2, #0x10            @ 02052DC4 2218a0e1
    orr      r2, r1, r3, lsl #16      @ 02052DC8 032881e1
    mov      r1, #4                   @ 02052DCC 0410a0e3
    str      r2, [r5, #0x34]          @ 02052DD0 342085e5
    bl       sub_02052C1C             @ 02052DD4 90ffffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02052DD8 f081bde8
loc_02052DDC:
    str      r4, [r5, #0x34]          @ 02052DDC 344085e5
    ldrh     r2, [r7, #4]             @ 02052DE0 b420d7e1
    ldrh     r3, [r7, #6]             @ 02052DE4 b630d7e1
    tst      r0, #3                   @ 02052DE8 030010e3
    lsl      r1, r2, #8               @ 02052DEC 0214a0e1
    lsl      r0, r3, #8               @ 02052DF0 0304a0e1
    orr      r2, r1, r2, asr #8       @ 02052DF4 422481e1
    orr      r1, r0, r3, asr #8       @ 02052DF8 431480e1
    lsl      r0, r2, #0x10            @ 02052DFC 0208a0e1
    lsl      r1, r1, #0x10            @ 02052E00 0118a0e1
    lsr      r2, r0, #0x10            @ 02052E04 2028a0e1
    lsr      r0, r1, #0x10            @ 02052E08 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 02052E0C 020880e1
    add      r0, r6, r0               @ 02052E10 000086e0
    str      r0, [r5, #0x24]          @ 02052E14 240085e5
    addne    r0, r0, #1               @ 02052E18 01008012
    strne    r0, [r5, #0x24]          @ 02052E1C 24008515
    mov      r0, r5                   @ 02052E20 0500a0e1
    mov      r1, #0x14                @ 02052E24 1410a0e3
    bl       sub_02052C1C             @ 02052E28 7bffffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02052E2C f081bde8
    .word    0x021651A0          @ 02052E30

@ ======================================================================
@ timer_02052E34  [arm]  addr=0x02052E34 size=0xE8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick, memcpy_02052B1C, sub_02052C1C
@   - Called from 2 known site(s)
@ ======================================================================
timer_02052E34:
    .arm
    push     {r4, r5, r6, lr}         @ 02052E34 70402de9
    mov      r4, r2                   @ 02052E38 0240a0e1
    mov      r2, #3                   @ 02052E3C 0320a0e3
    mov      r6, r0                   @ 02052E40 0060a0e1
    mov      r5, r1                   @ 02052E44 0150a0e1
    strb     r2, [r4, #8]             @ 02052E48 0820c4e5
    bl       os_get_tick              @ 02052E4C facefeeb
    lsr      r0, r0, #0x10            @ 02052E50 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02052E54 010880e1
    str      r0, [r4, #0x10]          @ 02052E58 100084e5
    ldrh     ip, [r6, #0x12]          @ 02052E5C b2c1d6e1
    ldrh     r3, [r6, #0x10]          @ 02052E60 b031d6e1
    mov      r0, r5                   @ 02052E64 0500a0e1
    lsl      r1, ip, #8               @ 02052E68 0c14a0e1
    lsl      r2, r3, #8               @ 02052E6C 0324a0e1
    orr      r3, r2, r3, asr #8       @ 02052E70 433482e1
    orr      r2, r1, ip, asr #8       @ 02052E74 4c2481e1
    lsl      r1, r3, #0x10            @ 02052E78 0318a0e1
    lsl      r2, r2, #0x10            @ 02052E7C 0228a0e1
    lsr      r3, r1, #0x10            @ 02052E80 2138a0e1
    lsr      r1, r2, #0x10            @ 02052E84 2218a0e1
    orr      r1, r1, r3, lsl #16      @ 02052E88 031881e1
    str      r1, [r4, #0x14]          @ 02052E8C 141084e5
    ldrh     r3, [r5]                 @ 02052E90 b030d5e1
    mov      r1, r4                   @ 02052E94 0410a0e1
    lsl      r2, r3, #8               @ 02052E98 0324a0e1
    orr      r2, r2, r3, asr #8       @ 02052E9C 432482e1
    strh     r2, [r4, #0x18]          @ 02052EA0 b821c4e1
    ldrh     ip, [r6, #0xe]           @ 02052EA4 bec0d6e1
    ldrh     r6, [r6, #0xc]           @ 02052EA8 bc60d6e1
    lsl      r2, ip, #8               @ 02052EAC 0c24a0e1
    lsl      r3, r6, #8               @ 02052EB0 0634a0e1
    orr      r6, r3, r6, asr #8       @ 02052EB4 466483e1
    orr      r3, r2, ip, asr #8       @ 02052EB8 4c3482e1
    lsl      r2, r6, #0x10            @ 02052EBC 0628a0e1
    lsl      r3, r3, #0x10            @ 02052EC0 0338a0e1
    lsr      r6, r2, #0x10            @ 02052EC4 2268a0e1
    lsr      r2, r3, #0x10            @ 02052EC8 2328a0e1
    orr      r2, r2, r6, lsl #16      @ 02052ECC 062882e1
    str      r2, [r4, #0x1c]          @ 02052ED0 1c2084e5
    ldrh     r6, [r5, #6]             @ 02052ED4 b660d5e1
    ldrh     r5, [r5, #4]             @ 02052ED8 b450d5e1
    lsl      r2, r6, #8               @ 02052EDC 0624a0e1
    lsl      r3, r5, #8               @ 02052EE0 0534a0e1
    orr      r5, r3, r5, asr #8       @ 02052EE4 455483e1
    orr      r3, r2, r6, asr #8       @ 02052EE8 463482e1
    lsl      r2, r5, #0x10            @ 02052EEC 0528a0e1
    lsl      r3, r3, #0x10            @ 02052EF0 0338a0e1
    lsr      r5, r2, #0x10            @ 02052EF4 2258a0e1
    lsr      r2, r3, #0x10            @ 02052EF8 2328a0e1
    orr      r2, r2, r5, lsl #16      @ 02052EFC 052882e1
    add      r2, r2, #1               @ 02052F00 012082e2
    str      r2, [r4, #0x24]          @ 02052F04 242084e5
    bl       memcpy_02052B1C          @ 02052F08 03ffffeb
    mov      r0, r4                   @ 02052F0C 0400a0e1
    mov      r1, #0x12                @ 02052F10 1210a0e3
    bl       sub_02052C1C             @ 02052F14 40ffffeb
    pop      {r4, r5, r6, pc}         @ 02052F18 7080bde8

@ ======================================================================
@ timer_02052F1C  [arm]  addr=0x02052F1C size=0x78  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_02052AB8, timer_02052E34, sub_02052D18
@   - Called from 1 known site(s)
@ ======================================================================
timer_02052F1C:
    .arm
    push     {r4, r5, r6, lr}         @ 02052F1C 70402de9
    mov      r6, r0                   @ 02052F20 0060a0e1
    mov      r5, r1                   @ 02052F24 0150a0e1
    mov      r4, r2                   @ 02052F28 0240a0e1
    bl       sub_02052AB8             @ 02052F2C e1feffeb
    movs     r2, r0                   @ 02052F30 0020b0e1
    beq      loc_02052F8C             @ 02052F34 1400000a
    ldrb     r0, [r2, #8]             @ 02052F38 0800d2e5
    cmp      r0, #1                   @ 02052F3C 010050e3
    bne      loc_02052F54             @ 02052F40 0300001a
    mov      r0, r6                   @ 02052F44 0600a0e1
    mov      r1, r5                   @ 02052F48 0510a0e1
loc_02052F4C:
    bl       timer_02052E34           @ 02052F4C b8ffffeb
    b        loc_02052F84             @ 02052F50 0b0000ea
loc_02052F54:
    cmp      r0, #3                   @ 02052F54 030050e3
    bne      loc_02052F74             @ 02052F58 0500001a
    ldr      r1, [r2, #0x34]          @ 02052F5C 341092e5
    mov      r0, r6                   @ 02052F60 0600a0e1
    sub      r3, r1, #1               @ 02052F64 013041e2
    mov      r1, r5                   @ 02052F68 0510a0e1
    str      r3, [r2, #0x34]          @ 02052F6C 343082e5
    b        loc_02052F4C             @ 02052F70 f5ffffea
loc_02052F74:
    mov      r0, r6                   @ 02052F74 0600a0e1
    mov      r1, r5                   @ 02052F78 0510a0e1
    mov      r2, r4                   @ 02052F7C 0420a0e1
    bl       sub_02052D18             @ 02052F80 64ffffeb
loc_02052F84:
    mov      r0, #1                   @ 02052F84 0100a0e3
    pop      {r4, r5, r6, pc}         @ 02052F88 7080bde8
loc_02052F8C:
    mov      r0, #0                   @ 02052F8C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02052F90 7080bde8

@ ======================================================================
@ sub_02052F94  [arm]  addr=0x02052F94 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020527F8, timer_02052F1C, sub_02052930, timer_02052E34, sub_020057D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02052F94:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02052F94 f0412de9
    mov      r4, r0                   @ 02052F98 0040a0e1
    ldrh     r0, [r4, #0x12]          @ 02052F9C b201d4e1
    ldrh     r8, [r4, #0x10]          @ 02052FA0 b081d4e1
    ldrh     r7, [r4, #0xe]           @ 02052FA4 be70d4e1
    ldrh     r6, [r4, #0xc]           @ 02052FA8 bc60d4e1
    lsl      ip, r8, #8               @ 02052FAC 08c4a0e1
    orr      ip, ip, r8, asr #8       @ 02052FB0 48c48ce1
    lsl      r5, r6, #8               @ 02052FB4 0654a0e1
    lsl      ip, ip, #0x10            @ 02052FB8 0cc8a0e1
    lsl      lr, r7, #8               @ 02052FBC 07e4a0e1
    orr      r6, r5, r6, asr #8       @ 02052FC0 466485e1
    lsl      r3, r0, #8               @ 02052FC4 0034a0e1
    orr      r5, lr, r7, asr #8       @ 02052FC8 47548ee1
    orr      lr, r3, r0, asr #8       @ 02052FCC 40e483e1
    lsl      r0, r6, #0x10            @ 02052FD0 0608a0e1
    lsl      r3, r5, #0x10            @ 02052FD4 0538a0e1
    lsr      r5, r0, #0x10            @ 02052FD8 2058a0e1
    lsr      r0, r3, #0x10            @ 02052FDC 2308a0e1
    lsl      lr, lr, #0x10            @ 02052FE0 0ee8a0e1
    orr      r0, r0, r5, lsl #16      @ 02052FE4 050880e1
    lsr      ip, ip, #0x10            @ 02052FE8 2cc8a0e1
    lsr      r3, lr, #0x10            @ 02052FEC 2e38a0e1
    mov      r6, r1                   @ 02052FF0 0160a0e1
    orr      r1, r3, ip, lsl #16      @ 02052FF4 0c1883e1
    mov      r5, r2                   @ 02052FF8 0250a0e1
    bl       sub_020527F8             @ 02052FFC fdfdffeb
    cmp      r0, #0                   @ 02053000 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 02053004 f081bd08
    mov      r0, r4                   @ 02053008 0400a0e1
    mov      r1, r6                   @ 0205300C 0610a0e1
    mov      r2, r5                   @ 02053010 0520a0e1
    bl       timer_02052F1C           @ 02053014 c0ffffeb
    cmp      r0, #0                   @ 02053018 000050e3
    popne    {r4, r5, r6, r7, r8, pc} @ 0205301C f081bd18
    mov      r0, r4                   @ 02053020 0400a0e1
    mov      r1, r6                   @ 02053024 0610a0e1
    bl       sub_02052930             @ 02053028 40feffeb
    movs     r2, r0                   @ 0205302C 0020b0e1
    beq      loc_02053044             @ 02053030 0300000a
    mov      r0, r4                   @ 02053034 0400a0e1
    mov      r1, r6                   @ 02053038 0610a0e1
    bl       timer_02052E34           @ 0205303C 7cffffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02053040 f081bde8
loc_02053044:
    bl       sub_020057D4             @ 02053044 e2c9feeb
    mov      r0, r4                   @ 02053048 0400a0e1
    mov      r1, r6                   @ 0205304C 0610a0e1
    bl       sub_02052930             @ 02053050 36feffeb
    movs     r2, r0                   @ 02053054 0020b0e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 02053058 f081bd08
    mov      r0, r4                   @ 0205305C 0400a0e1
    mov      r1, r6                   @ 02053060 0610a0e1
    bl       timer_02052E34           @ 02053064 72ffffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02053068 f081bde8

@ ======================================================================
@ sub_0205306C  [arm]  addr=0x0205306C size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052AB8, sub_02052D18, sub_020057D4, memcpy_02052B1C, timer_02052C78, sub_02005764
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205306C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205306C f8402de9
    mov      r7, r0                   @ 02053070 0070a0e1
    mov      r5, r1                   @ 02053074 0150a0e1
    mov      r6, r2                   @ 02053078 0260a0e1
    bl       sub_02052AB8             @ 0205307C 8dfeffeb
    movs     r4, r0                   @ 02053080 0040b0e1
    beq      loc_02053094             @ 02053084 0200000a
    ldrb     r0, [r4, #8]             @ 02053088 0800d4e5
    cmp      r0, #2                   @ 0205308C 020050e3
    beq      loc_020530A8             @ 02053090 0400000a
loc_02053094:
    mov      r0, r7                   @ 02053094 0700a0e1
    mov      r1, r5                   @ 02053098 0510a0e1
    mov      r2, r6                   @ 0205309C 0620a0e1
    bl       sub_02052D18             @ 020530A0 1cffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020530A4 f880bde8
loc_020530A8:
    bl       sub_020057D4             @ 020530A8 c9c9feeb
    ldrh     ip, [r5, #6]             @ 020530AC b6c0d5e1
    ldrh     r3, [r5, #4]             @ 020530B0 b430d5e1
    mov      r0, r5                   @ 020530B4 0500a0e1
    lsl      r1, ip, #8               @ 020530B8 0c14a0e1
    lsl      r2, r3, #8               @ 020530BC 0324a0e1
    orr      r3, r2, r3, asr #8       @ 020530C0 433482e1
    orr      r2, r1, ip, asr #8       @ 020530C4 4c2481e1
    lsl      r1, r3, #0x10            @ 020530C8 0318a0e1
    lsl      r2, r2, #0x10            @ 020530CC 0228a0e1
    lsr      r3, r1, #0x10            @ 020530D0 2138a0e1
    lsr      r1, r2, #0x10            @ 020530D4 2218a0e1
    orr      r1, r1, r3, lsl #16      @ 020530D8 031881e1
    add      r1, r1, #1               @ 020530DC 011081e2
    str      r1, [r4, #0x24]          @ 020530E0 241084e5
    ldrh     lr, [r5, #0xa]           @ 020530E4 bae0d5e1
    ldrh     ip, [r5, #8]             @ 020530E8 b8c0d5e1
    mov      r1, r4                   @ 020530EC 0410a0e1
    lsl      r2, lr, #8               @ 020530F0 0e24a0e1
    lsl      r3, ip, #8               @ 020530F4 0c34a0e1
    orr      ip, r3, ip, asr #8       @ 020530F8 4cc483e1
    orr      r3, r2, lr, asr #8       @ 020530FC 4e3482e1
    lsl      r2, ip, #0x10            @ 02053100 0c28a0e1
    lsl      r3, r3, #0x10            @ 02053104 0338a0e1
    lsr      ip, r2, #0x10            @ 02053108 22c8a0e1
    lsr      r2, r3, #0x10            @ 0205310C 2328a0e1
    orr      r2, r2, ip, lsl #16      @ 02053110 0c2882e1
    str      r2, [r4, #0x3c]          @ 02053114 3c2084e5
    ldrh     r3, [r5, #0xe]           @ 02053118 be30d5e1
    lsl      r2, r3, #8               @ 0205311C 0324a0e1
    orr      r2, r2, r3, asr #8       @ 02053120 432482e1
    strh     r2, [r4, #0x38]          @ 02053124 b823c4e1
    bl       memcpy_02052B1C          @ 02053128 7bfeffeb
    mov      r0, r4                   @ 0205312C 0400a0e1
    mov      r1, #2                   @ 02053130 0210a0e3
    bl       timer_02052C78           @ 02053134 cffeffeb
    mov      r0, #4                   @ 02053138 0400a0e3
    strb     r0, [r4, #8]             @ 0205313C 0800c4e5
    ldr      r0, [r4, #4]             @ 02053140 040094e5
    cmp      r0, #1                   @ 02053144 010050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02053148 f880bd18
    mov      r0, #0                   @ 0205314C 0000a0e3
    str      r0, [r4, #4]             @ 02053150 040084e5
    ldr      r0, [r4]                 @ 02053154 000094e5
    bl       sub_02005764             @ 02053158 81c9feeb
    pop      {r3, r4, r5, r6, r7, pc} @ 0205315C f880bde8

@ ======================================================================
@ memcpy_02053160  [arm]  addr=0x02053160 size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02053160:
    .arm
    push     {r4, lr}                 @ 02053160 10402de9
    mov      lr, #0                   @ 02053164 00e0a0e3
    mov      ip, lr                   @ 02053168 0ec0a0e1
    mov      r2, #0xc                 @ 0205316C 0c20a0e3
    b        loc_02053184             @ 02053170 030000ea
loc_02053174:
    ldr      r3, [r4, #0x78]          @ 02053174 783094e5
    add      ip, ip, #1               @ 02053178 01c08ce2
    cmp      lr, r3                   @ 0205317C 03005ee1
    movlo    lr, r3                   @ 02053180 03e0a031
loc_02053184:
    cmp      ip, #3                   @ 02053184 03005ce3
    bge      loc_0205319C             @ 02053188 030000aa
    mla      r4, ip, r2, r0           @ 0205318C 9c0224e0
    ldr      r3, [r4, #0x70]          @ 02053190 703094e5
    cmp      r3, #0                   @ 02053194 000053e3
    bne      loc_02053174             @ 02053198 f5ffff1a
loc_0205319C:
    mov      r2, #0xc                 @ 0205319C 0c20a0e3
    mla      r0, r1, r2, r0           @ 020531A0 910220e0
    add      r1, lr, #1               @ 020531A4 01108ee2
    str      r1, [r0, #0x78]          @ 020531A8 781080e5
    pop      {r4, pc}                 @ 020531AC 1080bde8

@ ======================================================================
@ sub_020531B0  [arm]  addr=0x020531B0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020531FC, sub_02053260
@   - Called from 1 known site(s)
@ ======================================================================
sub_020531B0:
    .arm
    push     {r4, lr}                 @ 020531B0 10402de9
    mov      r4, r0                   @ 020531B4 0040a0e1
loc_020531B8:
    ldr      r2, [r4, #0x70]          @ 020531B8 702094e5
    cmp      r2, #0                   @ 020531BC 000052e3
    beq      sub_020531FC             @ 020531C0 0d00000a
    ldr      ip, [r4, #0x50]          @ 020531C4 50c094e5
    cmp      ip, r2                   @ 020531C8 02005ce1
    blo      sub_020531FC             @ 020531CC 0a00003a
    ldr      r0, [r4, #0x74]          @ 020531D0 740094e5
    mov      r1, #0                   @ 020531D4 0010a0e3
    add      r2, r2, r0               @ 020531D8 002082e0
    ldr      r3, [r4, #0x24]          @ 020531DC 243094e5
    sub      r0, r2, ip               @ 020531E0 0c0042e0
    add      r3, r3, r0               @ 020531E4 003083e0
    mov      r0, r4                   @ 020531E8 0400a0e1
    str      r3, [r4, #0x24]          @ 020531EC 243084e5
    str      r2, [r4, #0x50]          @ 020531F0 502084e5
    str      r1, [r4, #0x70]          @ 020531F4 701084e5
    bl       sub_02053260             @ 020531F8 180000eb

@ ======================================================================
@ sub_020531FC  [arm]  addr=0x020531FC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020531FC:
    .arm
    mov      lr, #0                   @ 020531FC 00e0a0e3
    mov      r0, #0xc                 @ 02053200 0c00a0e3

@ ======================================================================
@ sub_02053204  [arm]  addr=0x02053204 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02053250, sub_02053260
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053204:
    .arm
    mla      ip, lr, r0, r4           @ 02053204 9e402ce0
    ldr      r3, [ip, #0x70]          @ 02053208 70309ce5
    cmp      r3, #0                   @ 0205320C 000053e3
    ldrne    r2, [ip, #0x7c]          @ 02053210 7c209c15
    cmpne    r2, #0                   @ 02053214 00005213
    beq      sub_02053250             @ 02053218 0c00000a
    ldr      r1, [ip, #0x74]          @ 0205321C 74109ce5
    add      r1, r3, r1               @ 02053220 011083e0
    cmp      r1, r2                   @ 02053224 020051e1
    blo      sub_02053250             @ 02053228 0800003a
    ldr      r1, [ip, #0x80]          @ 0205322C 80109ce5
    mov      r0, r4                   @ 02053230 0400a0e1
    add      r1, r2, r1               @ 02053234 011082e0
    sub      r1, r1, r3               @ 02053238 031041e0
    str      r1, [ip, #0x74]          @ 0205323C 74108ce5
    mov      r1, #0                   @ 02053240 0010a0e3
    str      r1, [ip, #0x7c]          @ 02053244 7c108ce5
    bl       sub_02053260             @ 02053248 040000eb
    b        loc_020531B8             @ 0205324C d9ffffea

@ ======================================================================
@ sub_02053250  [arm]  addr=0x02053250 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02053204
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053250:
    .arm
    add      lr, lr, #1               @ 02053250 01e08ee2
    cmp      lr, #3                   @ 02053254 03005ee3
    blt      sub_02053204             @ 02053258 e9ffffba
    pop      {r4, pc}                 @ 0205325C 1080bde8

@ ======================================================================
@ sub_02053260  [arm]  addr=0x02053260 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02053260:
    .arm
    push     {r4, r5, r6, lr}         @ 02053260 70402de9
    mov      r5, #0                   @ 02053264 0050a0e3
    mov      r6, r0                   @ 02053268 0060a0e1
    mov      ip, r5                   @ 0205326C 05c0a0e1
    mov      r3, #0xc                 @ 02053270 0c30a0e3

@ ======================================================================
@ sub_02053274  [arm]  addr=0x02053274 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02053274
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053274:
    .arm
    mla      r4, r5, r3, r6           @ 02053274 956324e0
    ldr      r0, [r4, #0x70]          @ 02053278 700094e5
    add      r5, r5, #1               @ 0205327C 015085e2
    cmp      r0, #0                   @ 02053280 000050e3
    addeq    r0, r4, #0x7c            @ 02053284 7c008402
    addeq    lr, r4, #0x70            @ 02053288 70e08402
    ldmeq    r0, {r0, r1, r2}         @ 0205328C 07009008
    stmeq    lr, {r0, r1, r2}         @ 02053290 07008e08
    streq    ip, [r4, #0x7c]          @ 02053294 7cc08405
    cmp      r5, #3                   @ 02053298 030055e3
    blt      sub_02053274             @ 0205329C f4ffffba
    pop      {r4, r5, r6, pc}         @ 020532A0 7080bde8

@ ======================================================================
@ memcpy_020532A4  [arm]  addr=0x020532A4 size=0x50  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020532A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020532A4 38402de9
    mov      r4, r1                   @ 020532A8 0140a0e1
    mov      r5, r0                   @ 020532AC 0050a0e1
    cmp      r4, #2                   @ 020532B0 020054e3
    mov      lr, #2                   @ 020532B4 02e0a0e3
    bgt      loc_020532E0             @ 020532B8 080000ca
    mov      r3, #0xc                 @ 020532BC 0c30a0e3
loc_020532C0:
    mla      r1, lr, r3, r5           @ 020532C0 9e5321e0
    add      r0, r1, #0x70            @ 020532C4 700081e2
    sub      lr, lr, #1               @ 020532C8 01e04ee2
    add      ip, r1, #0x7c            @ 020532CC 7cc081e2
    ldm      r0, {r0, r1, r2}         @ 020532D0 070090e8
    stm      ip, {r0, r1, r2}         @ 020532D4 07008ce8
    cmp      lr, r4                   @ 020532D8 04005ee1
    bge      loc_020532C0             @ 020532DC f7ffffaa
loc_020532E0:
    mov      r0, #0xc                 @ 020532E0 0c00a0e3
    mla      r0, r4, r0, r5           @ 020532E4 945020e0
    mov      r1, #0                   @ 020532E8 0010a0e3
    str      r1, [r0, #0x70]          @ 020532EC 701080e5
    pop      {r3, r4, r5, pc}         @ 020532F0 3880bde8

@ ======================================================================
@ sub_020532F4  [arm]  addr=0x020532F4 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052AB8, sub_02052D18, os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020532F4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020532F4 f84f2de9
    mov      sl, r0                   @ 020532F8 00a0a0e1
    mov      r5, r1                   @ 020532FC 0150a0e1
    mov      r4, r2                   @ 02053300 0240a0e1
    mov      r7, #0                   @ 02053304 0070a0e3
    bl       sub_02052AB8             @ 02053308 eafdffeb
    movs     r6, r0                   @ 0205330C 0060b0e1
    bne      loc_02053328             @ 02053310 0400001a
    mov      r0, sl                   @ 02053314 0a00a0e1
    mov      r1, r5                   @ 02053318 0510a0e1
    mov      r2, r4                   @ 0205331C 0420a0e1
    bl       sub_02052D18             @ 02053320 7cfeffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053324 f88fbde8
loc_02053328:
    ldrh     r8, [r5, #0xa]           @ 02053328 ba80d5e1
    ldrh     r3, [r5, #8]             @ 0205332C b830d5e1
    ldr      r2, [r6, #0x3c]          @ 02053330 3c2096e5
    lsl      r0, r8, #8               @ 02053334 0804a0e1
    lsl      r1, r3, #8               @ 02053338 0314a0e1
    orr      r3, r1, r3, asr #8       @ 0205333C 433481e1
    orr      r1, r0, r8, asr #8       @ 02053340 481480e1
    lsl      r0, r3, #0x10            @ 02053344 0308a0e1
    lsl      r1, r1, #0x10            @ 02053348 0118a0e1
    lsr      r3, r0, #0x10            @ 0205334C 2038a0e1
    lsr      r0, r1, #0x10            @ 02053350 2108a0e1
    orr      r1, r0, r3, lsl #16      @ 02053354 031880e1
    sub      r0, r1, r2               @ 02053358 020041e0
    ldrb     r8, [r5, #0xd]           @ 0205335C 0d80d5e5
    cmp      r0, #0                   @ 02053360 000050e3
    strgt    r1, [r6, #0x3c]          @ 02053364 3c1086c5
    ldrh     r3, [r5, #6]             @ 02053368 b630d5e1
    ldrh     r2, [r5, #4]             @ 0205336C b420d5e1
    lsl      r0, r3, #8               @ 02053370 0304a0e1
    lsl      r1, r2, #8               @ 02053374 0214a0e1
    orr      r2, r1, r2, asr #8       @ 02053378 422481e1
    orr      r1, r0, r3, asr #8       @ 0205337C 431480e1
    lsl      r0, r2, #0x10            @ 02053380 0208a0e1
    lsl      r1, r1, #0x10            @ 02053384 0118a0e1
    lsr      r2, r0, #0x10            @ 02053388 2028a0e1
    lsr      r0, r1, #0x10            @ 0205338C 2108a0e1
    orr      sb, r0, r2, lsl #16      @ 02053390 029880e1
    bl       os_disable_irq           @ 02053394 d6cffeeb
    ldrb     r1, [r6, #8]             @ 02053398 0810d6e5
    str      r0, [sp]                 @ 0205339C 00008de5
    cmp      r1, #4                   @ 020533A0 040051e3
    bne      loc_02053554             @ 020533A4 6a00001a
    ldr      r2, [r6, #0x24]          @ 020533A8 242096e5
    cmp      r2, sb                   @ 020533AC 090052e1
    beq      loc_02053554             @ 020533B0 6700000a
    ldr      r1, [r6, #0x50]          @ 020533B4 501096e5
    add      r0, r1, sb               @ 020533B8 090081e0
    sub      r7, r0, r2               @ 020533BC 027040e0
    cmp      r1, r7                   @ 020533C0 070051e1
    ldrlo    r0, [r6, #0x48]          @ 020533C4 48009635
    cmplo    r7, r0                   @ 020533C8 00005731
    bhs      timer_0205353C           @ 020533CC 5a00002a
    sub      r0, r0, r7               @ 020533D0 070040e0
    cmp      r4, r0                   @ 020533D4 000054e1
    movhi    r4, r0                   @ 020533D8 0040a081
    cmp      r4, #0                   @ 020533DC 000054e3
    beq      timer_0205353C           @ 020533E0 5500000a
    add      sb, r7, r4               @ 020533E4 049087e0
    mov      r8, #0                   @ 020533E8 0080a0e3

@ ======================================================================
@ sub_020533EC  [arm]  addr=0x020533EC size=0x150  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02008260, memcpy_02053160, sub_020531B0, timer_0205353C, memcpy_020532A4, sub_020533EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020533EC:
    .arm
    mov      r0, #0xc                 @ 020533EC 0c00a0e3
    mul      fp, r8, r0               @ 020533F0 98000be0
    add      sl, r6, fp               @ 020533F4 0ba086e0
loc_020533F8:
    ldr      r2, [sl, #0x70]          @ 020533F8 70209ae5
    cmp      r2, #0                   @ 020533FC 000052e3
    bne      loc_02053444             @ 02053400 0f00001a
    ldrb     r0, [r5, #0xc]           @ 02053404 0c00d5e5
    ldr      r1, [r6, #0x4c]          @ 02053408 4c1096e5
    mov      r2, r4                   @ 0205340C 0420a0e1
    and      r0, r0, #0xf0            @ 02053410 f00000e2
    add      r0, r5, r0, lsr #2       @ 02053414 200185e0
    add      r1, r1, r7               @ 02053418 071081e0
    bl       sub_02008260             @ 0205341C 8fd3feeb
    add      r2, r6, fp               @ 02053420 0b2086e0
    str      r7, [r2, #0x70]          @ 02053424 707082e5
    mov      r0, r6                   @ 02053428 0600a0e1
    mov      r1, r8                   @ 0205342C 0810a0e1
    str      r4, [r2, #0x74]          @ 02053430 744082e5
loc_02053434:
    bl       memcpy_02053160          @ 02053434 49ffffeb
    mov      r0, r6                   @ 02053438 0600a0e1
    bl       sub_020531B0             @ 0205343C 5bffffeb
    b        timer_0205353C           @ 02053440 3d0000ea
loc_02053444:
    ldr      r0, [sl, #0x74]          @ 02053444 74009ae5
    cmp      r7, r2                   @ 02053448 020057e1
    add      r1, r2, r0               @ 0205344C 001082e0
    bhs      loc_020534A8             @ 02053450 1400002a
    cmp      r2, sb                   @ 02053454 090052e1
    bhi      loc_020534A8             @ 02053458 1200008a
    ldrb     r0, [r5, #0xc]           @ 0205345C 0c00d5e5
    add      r4, r6, #0x70            @ 02053460 704086e2
    ldr      r1, [r6, #0x4c]          @ 02053464 4c1096e5
    ldr      r2, [r4, fp]             @ 02053468 0b2094e7
    and      r0, r0, #0xf0            @ 0205346C f00000e2
    add      r0, r5, r0, lsr #2       @ 02053470 200185e0
    add      r1, r1, r7               @ 02053474 071081e0
    sub      r2, r2, r7               @ 02053478 072042e0
    bl       sub_02008260             @ 0205347C 77d3feeb
    add      r2, r6, #0x74            @ 02053480 742086e2
    ldr      r0, [r4, fp]             @ 02053484 0b0094e7
    ldr      r1, [r2, fp]             @ 02053488 0b1092e7
    sub      r0, r0, r7               @ 0205348C 070040e0
    add      r0, r1, r0               @ 02053490 000081e0
    str      r0, [r2, fp]             @ 02053494 0b0082e7
    mov      r0, r6                   @ 02053498 0600a0e1
    mov      r1, r8                   @ 0205349C 0810a0e1
    str      r7, [r4, fp]             @ 020534A0 0b7084e7
    b        loc_02053434             @ 020534A4 e2ffffea
loc_020534A8:
    cmp      r7, r1                   @ 020534A8 010057e1
    bhi      loc_02053508             @ 020534AC 1500008a
    cmp      r1, sb                   @ 020534B0 090051e1
    bhs      loc_02053508             @ 020534B4 1300002a
    ldrb     r0, [r5, #0xc]           @ 020534B8 0c00d5e5
    ldr      r3, [r6, #0x4c]          @ 020534BC 4c3096e5
    sub      r4, sb, r1               @ 020534C0 014049e0
    and      r0, r0, #0xf0            @ 020534C4 f00000e2
    add      r0, r5, r0, lsr #2       @ 020534C8 200185e0
    add      r0, r0, r1               @ 020534CC 010080e0
    mov      r2, r4                   @ 020534D0 0420a0e1
    sub      r0, r0, r7               @ 020534D4 070040e0
    add      r1, r3, r1               @ 020534D8 011083e0
    bl       sub_02008260             @ 020534DC 5fd3feeb
    add      r2, r6, #0x74            @ 020534E0 742086e2
    ldr      r1, [r2, fp]             @ 020534E4 0b1092e7
    mov      r0, r6                   @ 020534E8 0600a0e1
    add      r1, r1, r4               @ 020534EC 041081e0
    str      r1, [r2, fp]             @ 020534F0 0b1082e7
    bl       sub_020531B0             @ 020534F4 2dffffeb
    mov      r0, r6                   @ 020534F8 0600a0e1
    mov      r1, r8                   @ 020534FC 0810a0e1
    bl       memcpy_02053160          @ 02053500 16ffffeb
    b        timer_0205353C           @ 02053504 0c0000ea
loc_02053508:
    cmp      r2, r7                   @ 02053508 070052e1
    bhi      loc_02053518             @ 0205350C 0100008a
    cmp      sb, r1                   @ 02053510 010059e1
    bls      timer_0205353C           @ 02053514 0800009a
loc_02053518:
    cmp      r7, r2                   @ 02053518 020057e1
    bhs      loc_02053530             @ 0205351C 0300002a
    mov      r0, r6                   @ 02053520 0600a0e1
    mov      r1, r8                   @ 02053524 0810a0e1
    bl       memcpy_020532A4          @ 02053528 5dffffeb
    b        loc_020533F8             @ 0205352C b1ffffea
loc_02053530:
    add      r8, r8, #1               @ 02053530 018088e2
    cmp      r8, #4                   @ 02053534 040058e3
    blt      sub_020533EC             @ 02053538 abffffba

@ ======================================================================
@ timer_0205353C  [arm]  addr=0x0205353C size=0x2D8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, timer_02052C78, sub_020057D4
@   - Called from 1 known site(s)
@ ======================================================================
timer_0205353C:
    .arm
    ldr      r0, [sp]                 @ 0205353C 00009de5
    bl       os_restore_irq           @ 02053540 70cffeeb
    mov      r0, r6                   @ 02053544 0600a0e1
    mov      r1, #2                   @ 02053548 0210a0e3
    bl       timer_02052C78           @ 0205354C c9fdffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053550 f88fbde8
loc_02053554:
    ldrh     r1, [r5, #0xe]           @ 02053554 be10d5e1
    lsl      r0, r1, #8               @ 02053558 0104a0e1
    orr      r0, r0, r1, asr #8       @ 0205355C 410480e1
    strh     r0, [r6, #0x38]          @ 02053560 b803c6e1
    ldrb     r0, [r6, #8]             @ 02053564 0800d6e5
    cmp      r0, #9                   @ 02053568 090050e3
    addls    pc, pc, r0, lsl #2       @ 0205356C 00f18f90
    b        loc_020537E8             @ 02053570 9c0000ea
    .word    0xEA000008          @ 02053574
    .word    0xEA00009A          @ 02053578
    .word    0xEA000006          @ 0205357C
    .word    0xEA00000C          @ 02053580
    .word    0xEA000018          @ 02053584
    .word    0xEA000096          @ 02053588
    .word    0xEA00008E          @ 0205358C
    .word    0xEA000071          @ 02053590
    .word    0xEA000070          @ 02053594
    .word    0xEA00008B          @ 02053598
    .word    0xE59D0000          @ 0205359C
    .word    0xEBFECF58          @ 020535A0
    .word    0xE1A0000A          @ 020535A4
    .word    0xE1A01005          @ 020535A8
    .word    0xE1A02004          @ 020535AC
    .word    0xEBFFFDD8          @ 020535B0
    .word    0xEA000094          @ 020535B4
    .word    0xE3A00004          @ 020535B8
    .word    0xE5C60008          @ 020535BC
    .word    0xE5960004          @ 020535C0
    .word    0xE3500001          @ 020535C4
    .word    0x1A000002          @ 020535C8
    .word    0xE5867004          @ 020535CC
    .word    0xE5960000          @ 020535D0
    .word    0xEBFEC862          @ 020535D4
    .word    0xE3540000          @ 020535D8
    .word    0x1A000002          @ 020535DC
    .word    0xE59D0000          @ 020535E0
    .word    0xEBFECF47          @ 020535E4
    .word    0xEA000087          @ 020535E8
    .word    0xE5960040          @ 020535EC
    .word    0xE2800001          @ 020535F0
    .word    0xE5860040          @ 020535F4
    .word    0xE5961050          @ 020535F8
    .word    0xE5960048          @ 020535FC
    .word    0xE0400001          @ 02053600
    .word    0xE1540000          @ 02053604
    .word    0x83A09000          @ 02053608
    .word    0x81A04000          @ 0205360C
    .word    0x93A09001          @ 02053610
    .word    0xE3540000          @ 02053614
    .word    0x0A000033          @ 02053618
    .word    0xE5962070          @ 0205361C
    .word    0xE3520000          @ 02053620
    .word    0x0A00001A          @ 02053624
    .word    0xE0810004          @ 02053628
    .word    0xE1520000          @ 0205362C
    .word    0x8A000017          @ 02053630
    .word    0xE3180001          @ 02053634
    .word    0xE5D5000C          @ 02053638
    .word    0xE596304C          @ 0205363C
    .word    0x1A00000A          @ 02053640
    .word    0xE20000F0          @ 02053644
    .word    0xE0422001          @ 02053648
    .word    0xE0850120          @ 0205364C
    .word    0xE0831001          @ 02053650
    .word    0xEBFED301          @ 02053654
    .word    0xE5962070          @ 02053658
    .word    0xE5961074          @ 0205365C
    .word    0xE5960050          @ 02053660
    .word    0xE0821001          @ 02053664
    .word    0xE0414000          @ 02053668
    .word    0xEA000004          @ 0205366C
    .word    0xE20000F0          @ 02053670
    .word    0xE1A02004          @ 02053674
    .word    0xE0850120          @ 02053678
    .word    0xE0831001          @ 0205367C
    .word    0xEBFED2F6          @ 02053680
    .word    0xE1A00006          @ 02053684
    .word    0xE5867070          @ 02053688
    .word    0xEBFFFEF3          @ 0205368C
    .word    0xEA000006          @ 02053690
    .word    0xE5D5000C          @ 02053694
    .word    0xE596304C          @ 02053698
    .word    0xE1A02004          @ 0205369C
    .word    0xE20000F0          @ 020536A0
    .word    0xE0850120          @ 020536A4
    .word    0xE0831001          @ 020536A8
    .word    0xEBFED2EB          @ 020536AC
    .word    0xE5961050          @ 020536B0
    .word    0xE1A00006          @ 020536B4
    .word    0xE0811004          @ 020536B8
    .word    0xE5861050          @ 020536BC
    .word    0xE5961024          @ 020536C0
    .word    0xE3A05000          @ 020536C4
    .word    0xE0811004          @ 020536C8
    .word    0xE5861024          @ 020536CC
    .word    0xEBFFFEB6          @ 020536D0
    .word    0xE5960004          @ 020536D4
    .word    0xE3500002          @ 020536D8
    .word    0x1A000002          @ 020536DC
    .word    0xE5865004          @ 020536E0
    .word    0xE5960000          @ 020536E4
    .word    0xEBFEC81D          @ 020536E8
    .word    0xE3590000          @ 020536EC
    .word    0x0A000012          @ 020536F0
    .word    0xE3180001          @ 020536F4
    .word    0x0A000010          @ 020536F8
    .word    0xE5961024          @ 020536FC
    .word    0xE59D0000          @ 02053700
    .word    0xE2811001          @ 02053704
    .word    0xE5861024          @ 02053708
    .word    0xE3A01006          @ 0205370C
    .word    0xE5C61008          @ 02053710
    .word    0xEBFECEFB          @ 02053714
    .word    0xE1A00006          @ 02053718
    .word    0xEBFFFD79          @ 0205371C
    .word    0xE3540000          @ 02053720
    .word    0x05960004          @ 02053724
    .word    0x03500002          @ 02053728
    .word    0x1A000036          @ 0205372C
    .word    0xE5867004          @ 02053730
    .word    0xE5960000          @ 02053734
    .word    0xEBFEC809          @ 02053738
    .word    0xEA000032          @ 0205373C
    .word    0xE59D0000          @ 02053740
    .word    0xEBFECEEF          @ 02053744
    .word    0xE3540000          @ 02053748
    .word    0x0A00002E          @ 0205374C
    .word    0xE1A00006          @ 02053750
    .word    0xE3A01000          @ 02053754
    .word    0xEA00002A          @ 02053758
    .word    0xE3180001          @ 0205375C
    .word    0x0A00000D          @ 02053760
    .word    0xE5961024          @ 02053764
    .word    0xE2840001          @ 02053768
    .word    0xE0811000          @ 0205376C
    .word    0xE59D0000          @ 02053770
    .word    0xE5861024          @ 02053774
    .word    0xEBFECEE2          @ 02053778
    .word    0xE1A00006          @ 0205377C
    .word    0xE3A01002          @ 02053780
    .word    0xEBFFFD3B          @ 02053784
    .word    0xE5C67008          @ 02053788
    .word    0xE5960004          @ 0205378C
    .word    0xE3500002          @ 02053790
    .word    0x1A00001C          @ 02053794
    .word    0xEAFFFFE4          @ 02053798
    .word    0xE59D0000          @ 0205379C
    .word    0xE3A01008          @ 020537A0
    .word    0xE5C61008          @ 020537A4
    .word    0xEBFECED6          @ 020537A8
    .word    0xE3540000          @ 020537AC
    .word    0x0A000015          @ 020537B0
    .word    0xE5961024          @ 020537B4
    .word    0xE1A00006          @ 020537B8
    .word    0xE0812004          @ 020537BC
    .word    0xE3A01002          @ 020537C0
    .word    0xE5862024          @ 020537C4
    .word    0xEA00000E          @ 020537C8
    .word    0xE59D0000          @ 020537CC
    .word    0xE5C67008          @ 020537D0
    .word    0xEBFECECB          @ 020537D4
    .word    0xE5960004          @ 020537D8
    .word    0xE3500002          @ 020537DC
    .word    0x1A000009          @ 020537E0
    .word    0xEAFFFFD1          @ 020537E4
loc_020537E8:
    ldr      r0, [sp]                 @ 020537E8 00009de5
    bl       os_restore_irq           @ 020537EC c5cefeeb
    tst      r8, #1                   @ 020537F0 010018e3
    ldrne    r0, [r6, #0x24]          @ 020537F4 24009615
    mov      r1, #2                   @ 020537F8 0210a0e3
    addne    r0, r0, #1               @ 020537FC 01008012
    strne    r0, [r6, #0x24]          @ 02053800 24008615
    mov      r0, r6                   @ 02053804 0600a0e1
    bl       timer_02052C78           @ 02053808 1afdffeb
    bl       sub_020057D4             @ 0205380C f0c7feeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053810 f88fbde8

@ ======================================================================
@ sub_02053814  [arm]  addr=0x02053814 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052AB8, os_disable_irq, os_restore_irq, timer_02052C78, sub_02005764, thunk_02052D08, sub_02052D18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053814:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02053814 f8402de9
    mov      r7, r0                   @ 02053818 0070a0e1
    mov      r6, r1                   @ 0205381C 0160a0e1
    mov      r5, r2                   @ 02053820 0250a0e1
    bl       sub_02052AB8             @ 02053824 a3fcffeb
    movs     r4, r0                   @ 02053828 0040b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 0205382C f880bd08
    bl       os_disable_irq           @ 02053830 afcefeeb
    ldrb     r1, [r4, #8]             @ 02053834 0810d4e5
    cmp      r1, #4                   @ 02053838 040051e3
    beq      loc_020538BC             @ 0205383C 1e00000a
    cmp      r1, #7                   @ 02053840 070051e3
    beq      loc_02053854             @ 02053844 0200000a
    cmp      r1, #8                   @ 02053848 080051e3
    beq      loc_0205387C             @ 0205384C 0a00000a
    b        loc_020538E0             @ 02053850 220000ea
loc_02053854:
    ldr      r2, [r4, #0x24]          @ 02053854 242094e5
    mov      r1, #9                   @ 02053858 0910a0e3
    add      r2, r2, #1               @ 0205385C 012082e2
    str      r2, [r4, #0x24]          @ 02053860 242084e5
    strb     r1, [r4, #8]             @ 02053864 0810c4e5
    bl       os_restore_irq           @ 02053868 a6cefeeb
    mov      r0, r4                   @ 0205386C 0400a0e1
    mov      r1, #2                   @ 02053870 0210a0e3
    bl       timer_02052C78           @ 02053874 fffcffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02053878 f880bde8
loc_0205387C:
    ldr      r1, [r4, #0x24]          @ 0205387C 241094e5
    add      r1, r1, #1               @ 02053880 011081e2
    str      r1, [r4, #0x24]          @ 02053884 241084e5
    bl       os_restore_irq           @ 02053888 9ecefeeb
    mov      r0, r4                   @ 0205388C 0400a0e1
    mov      r1, #2                   @ 02053890 0210a0e3
    bl       timer_02052C78           @ 02053894 f7fcffeb
    mov      r1, #0                   @ 02053898 0010a0e3
    strb     r1, [r4, #8]             @ 0205389C 0810c4e5
    ldr      r0, [r4, #4]             @ 020538A0 040094e5
    cmp      r0, #2                   @ 020538A4 020050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020538A8 f880bd18
    str      r1, [r4, #4]             @ 020538AC 041084e5
    ldr      r0, [r4]                 @ 020538B0 000094e5
    bl       sub_02005764             @ 020538B4 aac7feeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020538B8 f880bde8
loc_020538BC:
    ldr      r2, [r4, #0x24]          @ 020538BC 242094e5
    mov      r1, #6                   @ 020538C0 0610a0e3
    add      r2, r2, #1               @ 020538C4 012082e2
    str      r2, [r4, #0x24]          @ 020538C8 242084e5
    strb     r1, [r4, #8]             @ 020538CC 0810c4e5
    bl       os_restore_irq           @ 020538D0 8ccefeeb
    mov      r0, r4                   @ 020538D4 0400a0e1
    bl       thunk_02052D08           @ 020538D8 0afdffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020538DC f880bde8
loc_020538E0:
    bl       os_restore_irq           @ 020538E0 88cefeeb
    mov      r0, r7                   @ 020538E4 0700a0e1
    mov      r1, r6                   @ 020538E8 0610a0e1
    mov      r2, r5                   @ 020538EC 0520a0e1
    bl       sub_02052D18             @ 020538F0 08fdffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020538F4 f880bde8

@ ======================================================================
@ sub_020538F8  [arm]  addr=0x020538F8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02052AB8, sub_020057D4, sub_02005764
@   - Called from 1 known site(s)
@ ======================================================================
sub_020538F8:
    .arm
    push     {r4, lr}                 @ 020538F8 10402de9
    bl       sub_02052AB8             @ 020538FC 6dfcffeb
    movs     r4, r0                   @ 02053900 0040b0e1
    popeq    {r4, pc}                 @ 02053904 1080bd08
    bl       sub_020057D4             @ 02053908 b1c7feeb
    mov      r1, #0                   @ 0205390C 0010a0e3
    strb     r1, [r4, #8]             @ 02053910 0810c4e5
    ldr      r0, [r4, #4]             @ 02053914 040094e5
    sub      r0, r0, #1               @ 02053918 010040e2
    cmp      r0, #1                   @ 0205391C 010050e3
    pophi    {r4, pc}                 @ 02053920 1080bd88
    str      r1, [r4, #4]             @ 02053924 041084e5
    ldr      r0, [r4]                 @ 02053928 000094e5
    bl       sub_02005764             @ 0205392C 8cc7feeb
    pop      {r4, pc}                 @ 02053930 1080bde8

@ ======================================================================
@ sub_02053934  [arm]  addr=0x02053934 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020510AC, sub_02053A44, sub_02052F94, sub_0205306C, sub_020532F4, sub_02053814
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053934:
    .arm
    push     {r4, r5, r6, lr}         @ 02053934 70402de9
    mov      r4, r2                   @ 02053938 0240a0e1
    mov      r6, r0                   @ 0205393C 0060a0e1
    mov      r5, r1                   @ 02053940 0150a0e1
    cmp      r4, #0x14                @ 02053944 140054e3
    poplo    {r4, r5, r6, pc}         @ 02053948 7080bd38
    ldrb     r0, [r5, #0xc]           @ 0205394C 0c00d5e5
    and      r0, r0, #0xf0            @ 02053950 f00000e2
    cmp      r0, #0x50                @ 02053954 500050e3
    poplt    {r4, r5, r6, pc}         @ 02053958 7080bdb8
    cmp      r4, r0, lsr #2           @ 0205395C 200154e1
    poplo    {r4, r5, r6, pc}         @ 02053960 7080bd38
    mov      r0, r5                   @ 02053964 0500a0e1
    mov      r1, r4                   @ 02053968 0410a0e1
    mov      r2, r6                   @ 0205396C 0620a0e1
    mov      r3, #6                   @ 02053970 0630a0e3
    bl       sub_020510AC             @ 02053974 ccf5ffeb
    cmp      r0, #0                   @ 02053978 000050e3
    popne    {r4, r5, r6, pc}         @ 0205397C 7080bd18
    ldrb     r0, [r5, #0xc]           @ 02053980 0c00d5e5
    ldrb     r2, [r5, #0xd]           @ 02053984 0d20d5e5
    and      r1, r0, #0xf0            @ 02053988 f01000e2
    and      r0, r2, #0x17            @ 0205398C 170002e2
    cmp      r0, #0x10                @ 02053990 100050e3
    sub      r4, r4, r1, lsr #2       @ 02053994 214144e0
    bgt      loc_020539C4             @ 02053998 090000ca
    cmp      r0, #0x10                @ 0205399C 100050e3
    bge      loc_02053A1C             @ 020539A0 1d0000aa
    cmp      r0, #2                   @ 020539A4 020050e3
    bgt      sub_02053A44             @ 020539A8 250000ca
    cmp      r0, #1                   @ 020539AC 010050e3
    blt      sub_02053A44             @ 020539B0 230000ba
    beq      loc_02053A30             @ 020539B4 1d00000a
    cmp      r0, #2                   @ 020539B8 020050e3
    beq      loc_020539E4             @ 020539BC 0800000a
    b        sub_02053A44             @ 020539C0 1f0000ea
loc_020539C4:
    cmp      r0, #0x12                @ 020539C4 120050e3
    bgt      sub_02053A44             @ 020539C8 1d0000ca
    cmp      r0, #0x11                @ 020539CC 110050e3
    blt      sub_02053A44             @ 020539D0 1b0000ba
    beq      loc_02053A1C             @ 020539D4 1000000a
    cmp      r0, #0x12                @ 020539D8 120050e3
    beq      loc_02053A00             @ 020539DC 0700000a
    b        sub_02053A44             @ 020539E0 170000ea
loc_020539E4:
    tst      r2, #0x28                @ 020539E4 280012e3
    popne    {r4, r5, r6, pc}         @ 020539E8 7080bd18
    mov      r0, r6                   @ 020539EC 0600a0e1
    mov      r1, r5                   @ 020539F0 0510a0e1
    mov      r2, r4                   @ 020539F4 0420a0e1
    bl       sub_02052F94             @ 020539F8 65fdffeb
    pop      {r4, r5, r6, pc}         @ 020539FC 7080bde8
loc_02053A00:
    tst      r2, #0x28                @ 02053A00 280012e3
    popne    {r4, r5, r6, pc}         @ 02053A04 7080bd18
    mov      r0, r6                   @ 02053A08 0600a0e1
    mov      r1, r5                   @ 02053A0C 0510a0e1
    mov      r2, r4                   @ 02053A10 0420a0e1
    bl       sub_0205306C             @ 02053A14 94fdffeb
    pop      {r4, r5, r6, pc}         @ 02053A18 7080bde8
loc_02053A1C:
    mov      r0, r6                   @ 02053A1C 0600a0e1
    mov      r1, r5                   @ 02053A20 0510a0e1
    mov      r2, r4                   @ 02053A24 0420a0e1
    bl       sub_020532F4             @ 02053A28 31feffeb
    pop      {r4, r5, r6, pc}         @ 02053A2C 7080bde8
loc_02053A30:
    mov      r0, r6                   @ 02053A30 0600a0e1
    mov      r1, r5                   @ 02053A34 0510a0e1
    mov      r2, r4                   @ 02053A38 0420a0e1
    bl       sub_02053814             @ 02053A3C 74ffffeb
    pop      {r4, r5, r6, pc}         @ 02053A40 7080bde8

@ ======================================================================
@ sub_02053A44  [arm]  addr=0x02053A44 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020538F8, sub_02052D18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053A44:
    .arm
    tst      r2, #4                   @ 02053A44 040012e3
    mov      r0, r6                   @ 02053A48 0600a0e1
    mov      r1, r5                   @ 02053A4C 0510a0e1
    beq      loc_02053A5C             @ 02053A50 0100000a
    bl       sub_020538F8             @ 02053A54 a7ffffeb
    pop      {r4, r5, r6, pc}         @ 02053A58 7080bde8
loc_02053A5C:
    mov      r2, r4                   @ 02053A5C 0420a0e1
    bl       sub_02052D18             @ 02053A60 acfcffeb
    pop      {r4, r5, r6, pc}         @ 02053A64 7080bde8

@ ======================================================================
@ sub_02053A68  [arm]  addr=0x02053A68 size=0x214  category=unknown
@   - Contains a loop
@   - Calls: sub_020510AC, os_disable_irq, sub_02008260, sub_02005764, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053A68:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02053A68 f8432de9
    mov      r6, r2                   @ 02053A6C 0260a0e1
    mov      r8, r0                   @ 02053A70 0080a0e1
    mov      r7, r1                   @ 02053A74 0170a0e1
    cmp      r6, #8                   @ 02053A78 080056e3
    poplo    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02053A7C f883bd38
    ldrh     r0, [r7, #6]             @ 02053A80 b600d7e1
    cmp      r0, #0                   @ 02053A84 000050e3
    beq      loc_02053AA8             @ 02053A88 0600000a
    mov      r0, r7                   @ 02053A8C 0700a0e1
    mov      r1, r6                   @ 02053A90 0610a0e1
    mov      r2, r8                   @ 02053A94 0820a0e1
    mov      r3, #0x11                @ 02053A98 1130a0e3
    bl       sub_020510AC             @ 02053A9C 82f5ffeb
    cmp      r0, #0                   @ 02053AA0 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02053AA4 f883bd18
loc_02053AA8:
    bl       os_disable_irq           @ 02053AA8 11cefeeb
    ldr      r1, [pc, #0x1c4]         @ 02053AAC c4119fe5 | ptr 0x0215C1E0
    mov      r5, r0                   @ 02053AB0 0050a0e1
    ldr      r1, [r1, #8]             @ 02053AB4 081091e5
    cmp      r1, #0                   @ 02053AB8 000051e3
    beq      loc_02053C6C             @ 02053ABC 6a00000a
    mvn      ip, #0                   @ 02053AC0 00c0e0e3
loc_02053AC4:
    ldr      r4, [r1, #0xa4]          @ 02053AC4 a44091e5
    cmp      r4, #0                   @ 02053AC8 000054e3
    ldrne    r0, [r4]                 @ 02053ACC 00009415
    cmpne    r0, #0                   @ 02053AD0 00005013
    beq      loc_02053C60             @ 02053AD4 6100000a
    ldrb     r0, [r4, #8]             @ 02053AD8 0800d4e5
    cmp      r0, #0xa                 @ 02053ADC 0a0050e3
    bne      loc_02053C60             @ 02053AE0 5e00001a
    ldrh     r3, [r7, #2]             @ 02053AE4 b230d7e1
    ldrh     r2, [r4, #0xa]           @ 02053AE8 ba20d4e1
    lsl      r0, r3, #8               @ 02053AEC 0304a0e1
    orr      r0, r0, r3, asr #8       @ 02053AF0 430480e1
    lsl      r0, r0, #0x10            @ 02053AF4 0008a0e1
    cmp      r2, r0, lsr #16          @ 02053AF8 200852e1
    bne      loc_02053C60             @ 02053AFC 5700001a
    ldrh     r3, [r4, #0x18]          @ 02053B00 b831d4e1
    cmp      r3, #0                   @ 02053B04 000053e3
    beq      loc_02053B24             @ 02053B08 0500000a
    ldrh     r2, [r7]                 @ 02053B0C b020d7e1
    lsl      r0, r2, #8               @ 02053B10 0204a0e1
    orr      r0, r0, r2, asr #8       @ 02053B14 420480e1
    lsl      r0, r0, #0x10            @ 02053B18 0008a0e1
    cmp      r3, r0, lsr #16          @ 02053B1C 200853e1
    bne      loc_02053C60             @ 02053B20 4e00001a
loc_02053B24:
    ldr      r0, [r4, #0x1c]          @ 02053B24 1c0094e5
    cmp      r0, #0                   @ 02053B28 000050e3
    cmpne    r0, ip                   @ 02053B2C 0c005011
    beq      loc_02053B68             @ 02053B30 0c00000a
    ldrh     sb, [r8, #0xe]           @ 02053B34 be90d8e1
    ldrh     lr, [r8, #0xc]           @ 02053B38 bce0d8e1
    lsl      r2, sb, #8               @ 02053B3C 0924a0e1
    lsl      r3, lr, #8               @ 02053B40 0e34a0e1
    orr      lr, r3, lr, asr #8       @ 02053B44 4ee483e1
    orr      r3, r2, sb, asr #8       @ 02053B48 493482e1
    lsl      r2, lr, #0x10            @ 02053B4C 0e28a0e1
    lsl      r3, r3, #0x10            @ 02053B50 0338a0e1
    lsr      lr, r2, #0x10            @ 02053B54 22e8a0e1
    lsr      r2, r3, #0x10            @ 02053B58 2328a0e1
    orr      r2, r2, lr, lsl #16      @ 02053B5C 0e2882e1
    cmp      r0, r2                   @ 02053B60 020050e1
    bne      loc_02053C60             @ 02053B64 3d00001a
loc_02053B68:
    ldrh     r3, [r8, #0x12]          @ 02053B68 b231d8e1
    ldrh     r2, [r8, #0x10]          @ 02053B6C b021d8e1
    lsl      r0, r3, #8               @ 02053B70 0304a0e1
    lsl      r1, r2, #8               @ 02053B74 0214a0e1
    orr      r2, r1, r2, asr #8       @ 02053B78 422481e1
    orr      r1, r0, r3, asr #8       @ 02053B7C 431480e1
    lsl      r0, r2, #0x10            @ 02053B80 0208a0e1
    lsl      r1, r1, #0x10            @ 02053B84 0118a0e1
    lsr      r2, r0, #0x10            @ 02053B88 2028a0e1
    lsr      r0, r1, #0x10            @ 02053B8C 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 02053B90 020880e1
    str      r0, [r4, #0x14]          @ 02053B94 140084e5
    ldr      r0, [r4, #0x1c]          @ 02053B98 1c0094e5
    cmp      r0, #0                   @ 02053B9C 000050e3
    bne      loc_02053BE4             @ 02053BA0 0f00001a
    ldrh     r3, [r8, #0xe]           @ 02053BA4 be30d8e1
    ldrh     r2, [r8, #0xc]           @ 02053BA8 bc20d8e1
    lsl      r0, r3, #8               @ 02053BAC 0304a0e1
    lsl      r1, r2, #8               @ 02053BB0 0214a0e1
    orr      r2, r1, r2, asr #8       @ 02053BB4 422481e1
    orr      r1, r0, r3, asr #8       @ 02053BB8 431480e1
    lsl      r0, r2, #0x10            @ 02053BBC 0208a0e1
    lsl      r1, r1, #0x10            @ 02053BC0 0118a0e1
    lsr      r2, r0, #0x10            @ 02053BC4 2028a0e1
    lsr      r0, r1, #0x10            @ 02053BC8 2108a0e1
    orr      r0, r0, r2, lsl #16      @ 02053BCC 020880e1
    str      r0, [r4, #0x1c]          @ 02053BD0 1c0084e5
    ldrh     r1, [r7]                 @ 02053BD4 b010d7e1
    lsl      r0, r1, #8               @ 02053BD8 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02053BDC 410480e1
    strh     r0, [r4, #0x18]          @ 02053BE0 b801c4e1
loc_02053BE4:
    ldr      r0, [r4, #0x50]          @ 02053BE4 500094e5
    cmp      r0, #0                   @ 02053BE8 000050e3
    bne      loc_02053C6C             @ 02053BEC 1e00001a
    ldr      r1, [r4, #0x48]          @ 02053BF0 481094e5
    sub      r0, r6, #8               @ 02053BF4 080046e2
    cmp      r0, r1                   @ 02053BF8 010050e1
    strhi    r1, [r4, #0x50]          @ 02053BFC 50108485
    strls    r0, [r4, #0x50]          @ 02053C00 50008495
    ldr      r1, [r4, #0x4c]          @ 02053C04 4c1094e5
    ldr      r2, [r4, #0x50]          @ 02053C08 502094e5
    add      r0, r7, #8               @ 02053C0C 080087e2
    bl       sub_02008260             @ 02053C10 92d1feeb
    ldr      r0, [r4, #4]             @ 02053C14 040094e5
    cmp      r0, #3                   @ 02053C18 030050e3
    bne      loc_02053C34             @ 02053C1C 0400001a
    mov      r0, #0                   @ 02053C20 0000a0e3
    str      r0, [r4, #4]             @ 02053C24 040084e5
    ldr      r0, [r4]                 @ 02053C28 000094e5
    bl       sub_02005764             @ 02053C2C ccc6feeb
    b        loc_02053C6C             @ 02053C30 0d0000ea
loc_02053C34:
    ldr      r3, [r4, #0x44]          @ 02053C34 443094e5
    cmp      r3, #0                   @ 02053C38 000053e3
    beq      loc_02053C6C             @ 02053C3C 0a00000a
    ldr      r0, [r4, #0x4c]          @ 02053C40 4c0094e5
    ldr      r1, [r4, #0x50]          @ 02053C44 501094e5
    mov      r2, r4                   @ 02053C48 0420a0e1
    blx      r3                       @ 02053C4C 33ff2fe1
    cmp      r0, #0                   @ 02053C50 000050e3
    movne    r0, #0                   @ 02053C54 0000a013
    strne    r0, [r4, #0x50]          @ 02053C58 50008415
    b        loc_02053C6C             @ 02053C5C 020000ea
loc_02053C60:
    ldr      r1, [r1, #0x68]          @ 02053C60 681091e5
    cmp      r1, #0                   @ 02053C64 000051e3
    bne      loc_02053AC4             @ 02053C68 95ffff1a
loc_02053C6C:
    mov      r0, r5                   @ 02053C6C 0500a0e1
    bl       os_restore_irq           @ 02053C70 a4cdfeeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02053C74 f883bde8
    .word    0x0215C1E0          @ 02053C78

@ ======================================================================
@ sub_02053C7C  [arm]  addr=0x02053C7C size=0x84  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053C7C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02053C7C f04f2de9
    sub      sp, sp, #0xc             @ 02053C80 0cd04de2
    mov      r6, #0                   @ 02053C84 0060a0e3
    mov      sl, r0                   @ 02053C88 00a0a0e1
    str      r6, [r1]                 @ 02053C8C 006081e5
    ldrh     r3, [sl, #6]             @ 02053C90 b630dae1
    str      r1, [sp]                 @ 02053C94 00108de5
    ldr      r2, [pc, #0x298]         @ 02053C98 98229fe5
    lsl      r1, r3, #8               @ 02053C9C 0314a0e1
    orr      r1, r1, r3, asr #8       @ 02053CA0 431481e1
    lsl      r1, r1, #0x10            @ 02053CA4 0118a0e1
    lsr      r1, r1, #0x10            @ 02053CA8 2118a0e1
    str      r1, [sp, #8]             @ 02053CAC 08108de5
    tst      r1, r2                   @ 02053CB0 020011e1
    addeq    sp, sp, #0xc             @ 02053CB4 0cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053CB8 f08fbd08
    ldrh     r3, [sl, #0xe]           @ 02053CBC be30dae1
    ldrh     r2, [sl, #0xc]           @ 02053CC0 bc20dae1
    ldrb     r4, [sl]                 @ 02053CC4 0040dae5
    lsl      r0, r3, #8               @ 02053CC8 0304a0e1
    lsl      r1, r2, #8               @ 02053CCC 0214a0e1
    orr      r2, r1, r2, asr #8       @ 02053CD0 422481e1
    orr      r1, r0, r3, asr #8       @ 02053CD4 431480e1
    lsl      r3, r4, #0x1c            @ 02053CD8 043ea0e1
    lsl      r0, r2, #0x10            @ 02053CDC 0208a0e1
    lsl      r1, r1, #0x10            @ 02053CE0 0118a0e1
    lsr      r2, r0, #0x10            @ 02053CE4 2028a0e1
    lsr      r1, r1, #0x10            @ 02053CE8 2118a0e1
    ldrh     r4, [sl, #4]             @ 02053CEC b440dae1
    ldr      r7, [pc, #0x244]         @ 02053CF0 44729fe5
    mov      r0, r6                   @ 02053CF4 0600a0e1
    lsr      r5, r3, #0x1a            @ 02053CF8 235da0e1
    orr      sb, r1, r2, lsl #16      @ 02053CFC 029881e1

@ ======================================================================
@ timer_02053D00  [arm]  addr=0x02053D00 size=0x90  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02053D00, timer_02053D90
@   - Called from 1 known site(s)
@ ======================================================================
timer_02053D00:
    .arm
    ldrh     r2, [r7, #4]             @ 02053D00 b420d7e1
    cmp      r2, #0                   @ 02053D04 000052e3
    beq      loc_02053D24             @ 02053D08 0500000a
    ldr      r1, [r7]                 @ 02053D0C 001097e5
    cmp      r1, sb                   @ 02053D10 090051e1
    bne      loc_02053D24             @ 02053D14 0200001a
    ldrh     r1, [r7, #6]             @ 02053D18 b610d7e1
    cmp      r1, r4                   @ 02053D1C 040051e1
    beq      loc_02053D40             @ 02053D20 0600000a
loc_02053D24:
    add      r0, r0, #1               @ 02053D24 010080e2
    cmp      r2, #0                   @ 02053D28 000052e3
    cmpeq    r6, #0                   @ 02053D2C 00005603
    moveq    r6, r7                   @ 02053D30 0760a001
    cmp      r0, #8                   @ 02053D34 080050e3
    add      r7, r7, #0x38            @ 02053D38 387087e2
    blo      timer_02053D00           @ 02053D3C efffff3a
loc_02053D40:
    ldrh     r2, [sl, #2]             @ 02053D40 b220dae1
    cmp      r0, #8                   @ 02053D44 080050e3
    ldr      r1, [pc, #0x1f0]         @ 02053D48 f0119fe5
    lsl      r0, r2, #8               @ 02053D4C 0204a0e1
    orr      r0, r0, r2, asr #8       @ 02053D50 420480e1
    lsl      r0, r0, #0x10            @ 02053D54 0008a0e1
    rsb      r0, r5, r0, lsr #16      @ 02053D58 200865e0
    str      r0, [sp, #4]             @ 02053D5C 04008de5
    ldr      r0, [sp, #8]             @ 02053D60 08009de5
    and      fp, r0, r1               @ 02053D64 01b000e0
    ldr      r0, [sp, #4]             @ 02053D68 04009de5
    add      r8, r0, fp, lsl #3       @ 02053D6C 8b8180e0
    bne      loc_02053DFC             @ 02053D70 2100001a
    cmp      r6, #0                   @ 02053D74 000056e3
    beq      loc_02053D84             @ 02053D78 0100000a
    cmp      r8, #0x1000              @ 02053D7C 010a58e3
    bls      timer_02053D90           @ 02053D80 0200009a
loc_02053D84:
    add      sp, sp, #0xc             @ 02053D84 0cd08de2
    mov      r0, #0                   @ 02053D88 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053D8C f08fbde8

@ ======================================================================
@ timer_02053D90  [arm]  addr=0x02053D90 size=0xA8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick, sub_02008260, sub_02053E38
@   - Called from 1 known site(s)
@ ======================================================================
timer_02053D90:
    .arm
    ldr      r1, [pc, #0x1ac]         @ 02053D90 ac119fe5
    add      r0, r5, #0xe             @ 02053D94 0e0085e2
    ldr      r1, [r1, #0x14]          @ 02053D98 141091e5
    add      r0, r0, #0x1000          @ 02053D9C 010a80e2
    mov      r7, r6                   @ 02053DA0 0670a0e1
    blx      r1                       @ 02053DA4 31ff2fe1
    cmp      r0, #0                   @ 02053DA8 000050e3
    str      r0, [r6, #0x34]          @ 02053DAC 340086e5
    addeq    sp, sp, #0xc             @ 02053DB0 0cd08d02
    mov      r0, #0                   @ 02053DB4 0000a0e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053DB8 f08fbd08
    str      sb, [r6]                 @ 02053DBC 009086e5
    strh     r4, [r6, #6]             @ 02053DC0 b640c6e1
    strh     r0, [r6, #8]             @ 02053DC4 b800c6e1
    bl       os_get_tick              @ 02053DC8 1bcbfeeb
    lsr      r0, r0, #0x10            @ 02053DCC 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02053DD0 010880e1
    str      r0, [r6, #0x2c]          @ 02053DD4 2c0086e5
    ldr      r1, [r6, #0x34]          @ 02053DD8 341096e5
    mov      r0, sl                   @ 02053DDC 0a00a0e1
    add      r1, r1, #0xe             @ 02053DE0 0e1081e2
    add      r1, r1, r5               @ 02053DE4 051081e0
    str      r1, [r6, #0x30]          @ 02053DE8 301086e5
    ldr      r1, [r6, #0x34]          @ 02053DEC 341096e5
    mov      r2, r5                   @ 02053DF0 0520a0e1
    add      r1, r1, #0xe             @ 02053DF4 0e1081e2
    bl       sub_02008260             @ 02053DF8 18d1feeb
loc_02053DFC:
    ldrh     r0, [r7, #4]             @ 02053DFC b400d7e1
    mov      r6, #0                   @ 02053E00 0060a0e3
    cmp      r0, #8                   @ 02053E04 080050e3
    beq      loc_02053E18             @ 02053E08 0200000a
    cmp      r8, #0x1000              @ 02053E0C 010a58e3
    mov      r4, r6                   @ 02053E10 0640a0e1
    bls      sub_02053E38             @ 02053E14 0700009a
loc_02053E18:
    ldr      r1, [pc, #0x124]         @ 02053E18 24119fe5
    strh     r6, [r7, #4]             @ 02053E1C b460c7e1
    ldr      r0, [r7, #0x34]          @ 02053E20 340097e5
    ldr      r1, [r1, #0x44]          @ 02053E24 441091e5
    blx      r1                       @ 02053E28 31ff2fe1
    add      sp, sp, #0xc             @ 02053E2C 0cd08de2
    mov      r0, r6                   @ 02053E30 0600a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053E34 f08fbde8

@ ======================================================================
@ sub_02053E38  [arm]  addr=0x02053E38 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008260, sub_02053EE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053E38:
    .arm
    ldr      r0, [sp, #4]             @ 02053E38 04009de5
    ldr      r2, [sp, #4]             @ 02053E3C 04209de5
    add      r1, r0, #7               @ 02053E40 071080e2
    ldr      r0, [sp, #8]             @ 02053E44 08009de5
    add      r3, fp, r1, lsr #3       @ 02053E48 a1318be0
    tst      r0, #0x2000              @ 02053E4C 020a10e3
    strheq   r8, [r7, #0xa]           @ 02053E50 ba80c701
    strheq   r3, [r7, #8]             @ 02053E54 b830c701
    ldrh     r1, [r7, #4]             @ 02053E58 b410d7e1
    add      r0, sl, r5               @ 02053E5C 05008ae0
    add      r1, r7, r1, lsl #1       @ 02053E60 811087e0
    strh     fp, [r1, #0xc]           @ 02053E64 bcb0c1e1
    ldrh     r1, [r7, #4]             @ 02053E68 b410d7e1
    add      r1, r7, r1, lsl #1       @ 02053E6C 811087e0
    strh     r3, [r1, #0x1c]          @ 02053E70 bc31c1e1
    ldrh     r1, [r7, #4]             @ 02053E74 b410d7e1
    add      r1, r1, #1               @ 02053E78 011081e2
    strh     r1, [r7, #4]             @ 02053E7C b410c7e1
    ldr      r1, [r7, #0x30]          @ 02053E80 301097e5
    add      r1, r1, fp, lsl #3       @ 02053E84 8b1181e0
    bl       sub_02008260             @ 02053E88 f4d0feeb
    ldrh     r3, [r7, #8]             @ 02053E8C b830d7e1
    cmp      r3, #0                   @ 02053E90 000053e3
    addeq    sp, sp, #0xc             @ 02053E94 0cd08d02
    moveq    r0, #0                   @ 02053E98 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053E9C f08fbd08
    ldrh     r2, [r7, #4]             @ 02053EA0 b420d7e1
    mov      r6, #0                   @ 02053EA4 0060a0e3
    mov      r5, r6                   @ 02053EA8 0650a0e1
    cmp      r2, #0                   @ 02053EAC 000052e3
    bls      sub_02053EE4             @ 02053EB0 0b00009a

@ ======================================================================
@ sub_02053EB4  [arm]  addr=0x02053EB4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02053EDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053EB4:
    .arm
    add      r1, r7, r5, lsl #1       @ 02053EB4 851087e0
    ldrh     r0, [r1, #0xc]           @ 02053EB8 bc00d1e1
    cmp      r0, r6                   @ 02053EBC 060050e1
    bhi      loc_02053ED8             @ 02053EC0 0400008a
    ldrh     r0, [r1, #0x1c]          @ 02053EC4 bc01d1e1
    cmp      r6, r0                   @ 02053EC8 000056e1
    movlo    r6, r0                   @ 02053ECC 0060a031
    movlo    r5, r4                   @ 02053ED0 0450a031
    blo      sub_02053EDC             @ 02053ED4 0000003a
loc_02053ED8:
    add      r5, r5, #1               @ 02053ED8 015085e2

@ ======================================================================
@ sub_02053EDC  [arm]  addr=0x02053EDC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02053EB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053EDC:
    .arm
    cmp      r5, r2                   @ 02053EDC 020055e1
    blo      sub_02053EB4             @ 02053EE0 f3ffff3a

@ ======================================================================
@ sub_02053EE4  [arm]  addr=0x02053EE4 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053EE4:
    .arm
    cmp      r6, r3                   @ 02053EE4 030056e1
    addlo    sp, sp, #0xc             @ 02053EE8 0cd08d32
    movlo    r0, #0                   @ 02053EEC 0000a033
    poplo    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053EF0 f08fbd38
    ldr      r3, [r7, #0x34]          @ 02053EF4 343097e5
    ldrh     r2, [r7, #0xa]           @ 02053EF8 ba20d7e1
    ldrb     r0, [r3, #0xe]           @ 02053EFC 0e00d3e5
    mov      r1, #1                   @ 02053F00 0110a0e3
    lsl      r0, r0, #0x1c            @ 02053F04 000ea0e1
    add      r0, r2, r0, lsr #26      @ 02053F08 200d82e0
    lsl      r0, r0, #0x10            @ 02053F0C 0008a0e1
    lsr      r2, r0, #0x10            @ 02053F10 2028a0e1
    lsl      r0, r2, #8               @ 02053F14 0204a0e1
    orr      r0, r0, r2, asr #8       @ 02053F18 420480e1
    strh     r0, [r3, #0x10]          @ 02053F1C b001c3e1
    ldr      r0, [sp]                 @ 02053F20 00009de5
    strh     r4, [r7, #4]             @ 02053F24 b440c7e1
    str      r1, [r0]                 @ 02053F28 001080e5
    add      r0, r3, #0xe             @ 02053F2C 0e0083e2
    add      sp, sp, #0xc             @ 02053F30 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02053F34 f08fbde8
    .word    0x00003FFF          @ 02053F38
    .word    0x02165780          @ 02053F3C
    .word    0x00001FFF          @ 02053F40
    .word    0x02164F88          @ 02053F44

@ ======================================================================
@ sub_02053F48  [arm]  addr=0x02053F48 size=0x1E4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020511B0, sub_02051090, timer_0205186C, sub_02053C7C, sub_02053A68, sub_02052858, sub_02053934
@   - Called from 1 known site(s)
@ ======================================================================
sub_02053F48:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02053F48 f8402de9
    mov      r4, r0                   @ 02053F4C 0040a0e1
    ldrh     r7, [r4, #0xe]           @ 02053F50 be70d4e1
    ldrh     r6, [r4, #0xc]           @ 02053F54 bc60d4e1
    ldrh     lr, [r4, #0x12]          @ 02053F58 b2e1d4e1
    ldrh     r5, [r4, #0x10]          @ 02053F5C b051d4e1
    lsl      r2, r6, #8               @ 02053F60 0624a0e1
    lsl      r3, lr, #8               @ 02053F64 0e34a0e1
    lsl      ip, r5, #8               @ 02053F68 05c4a0e1
    lsl      r0, r7, #8               @ 02053F6C 0704a0e1
    orr      r5, ip, r5, asr #8       @ 02053F70 45548ce1
    orr      lr, r3, lr, asr #8       @ 02053F74 4ee483e1
    orr      r3, r2, r6, asr #8       @ 02053F78 463482e1
    orr      ip, r0, r7, asr #8       @ 02053F7C 47c480e1
    lsl      r0, r5, #0x10            @ 02053F80 0508a0e1
    lsl      r2, lr, #0x10            @ 02053F84 0e28a0e1
    lsl      r3, r3, #0x10            @ 02053F88 0338a0e1
    lsl      ip, ip, #0x10            @ 02053F8C 0cc8a0e1
    lsr      lr, r0, #0x10            @ 02053F90 20e8a0e1
    lsr      r0, r2, #0x10            @ 02053F94 2208a0e1
    lsr      r3, r3, #0x10            @ 02053F98 2338a0e1
    lsr      r2, ip, #0x10            @ 02053F9C 2c28a0e1
    orr      r0, r0, lr, lsl #16      @ 02053FA0 0e0880e1
    orr      r2, r2, r3, lsl #16      @ 02053FA4 032882e1
    cmp      r0, r2                   @ 02053FA8 020050e1
    beq      loc_0205408C             @ 02053FAC 3600000a
    cmp      r1, #0x14                @ 02053FB0 140051e3
    poplo    {r3, r4, r5, r6, r7, pc} @ 02053FB4 f880bd38
    ldrb     r2, [r4]                 @ 02053FB8 0020d4e5
    and      ip, r2, #0xf             @ 02053FBC 0fc002e2
    cmp      ip, #5                   @ 02053FC0 05005ce3
    poplt    {r3, r4, r5, r6, r7, pc} @ 02053FC4 f880bdb8
    ldrh     r3, [r4, #2]             @ 02053FC8 b230d4e1
    lsl      r2, r3, #8               @ 02053FCC 0324a0e1
    orr      r2, r2, r3, asr #8       @ 02053FD0 432482e1
    lsl      r2, r2, #0x10            @ 02053FD4 0228a0e1
    lsr      r2, r2, #0x10            @ 02053FD8 2228a0e1
    cmp      r2, ip, lsl #2           @ 02053FDC 0c0152e1
    poplt    {r3, r4, r5, r6, r7, pc} @ 02053FE0 f880bdb8
    cmp      r1, r2                   @ 02053FE4 020051e1
    poplo    {r3, r4, r5, r6, r7, pc} @ 02053FE8 f880bd38
    bl       sub_020511B0             @ 02053FEC 6ff4ffeb
    cmp      r0, #0                   @ 02053FF0 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02053FF4 f880bd08
    ldrb     r1, [r4]                 @ 02053FF8 0010d4e5
    mov      r0, r4                   @ 02053FFC 0400a0e1
    lsl      r1, r1, #0x1c            @ 02054000 011ea0e1
    lsr      r1, r1, #0x1a            @ 02054004 211da0e1
    bl       sub_02051090             @ 02054008 20f4ffeb
    ldr      r1, [pc, #0x110]         @ 0205400C 10119fe5
    cmp      r0, r1                   @ 02054010 010050e1
    popne    {r3, r4, r5, r6, r7, pc} @ 02054014 f880bd18
    ldrh     ip, [r4, #0x12]          @ 02054018 b2c1d4e1
    ldrh     r3, [r4, #0x10]          @ 0205401C b031d4e1
    ldr      r2, [pc, #0x100]         @ 02054020 00219fe5
    lsl      r0, ip, #8               @ 02054024 0c04a0e1
    lsl      r1, r3, #8               @ 02054028 0314a0e1
    orr      r3, r1, r3, asr #8       @ 0205402C 433481e1
    orr      r1, r0, ip, asr #8       @ 02054030 4c1480e1
    lsl      r0, r3, #0x10            @ 02054034 0308a0e1
    lsl      r1, r1, #0x10            @ 02054038 0118a0e1
    lsr      r3, r0, #0x10            @ 0205403C 2038a0e1
    lsr      r0, r1, #0x10            @ 02054040 2108a0e1
    ldr      r1, [r2, #0x50]          @ 02054044 501092e5
    orr      r0, r0, r3, lsl #16      @ 02054048 030880e1
    cmp      r1, r0                   @ 0205404C 000051e1
    bne      loc_0205408C             @ 02054050 0d00001a
    ldrh     ip, [r4, #0xe]           @ 02054054 bec0d4e1
    ldrh     r3, [r4, #0xc]           @ 02054058 bc30d4e1
    sub      r0, r4, #8               @ 0205405C 080044e2
    lsl      r1, ip, #8               @ 02054060 0c14a0e1
    lsl      r2, r3, #8               @ 02054064 0324a0e1
    orr      r3, r2, r3, asr #8       @ 02054068 433482e1
    orr      r2, r1, ip, asr #8       @ 0205406C 4c2481e1
    lsl      r1, r3, #0x10            @ 02054070 0318a0e1
    lsl      r2, r2, #0x10            @ 02054074 0228a0e1
    lsr      r3, r1, #0x10            @ 02054078 2138a0e1
    lsr      r1, r2, #0x10            @ 0205407C 2218a0e1
    orr      r1, r1, r3, lsl #16      @ 02054080 031881e1
    mov      r2, #1                   @ 02054084 0120a0e3
    bl       timer_0205186C           @ 02054088 f7f5ffeb
loc_0205408C:
    add      r1, sp, #0               @ 0205408C 00108de2
    mov      r0, r4                   @ 02054090 0400a0e1
    bl       sub_02053C7C             @ 02054094 f8feffeb
    movs     r4, r0                   @ 02054098 0040b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 0205409C f880bd08
    ldrh     r2, [r4, #2]             @ 020540A0 b220d4e1
    ldrb     r3, [r4]                 @ 020540A4 0030d4e5
    ldrb     ip, [r4, #9]             @ 020540A8 09c0d4e5
    lsl      r1, r2, #8               @ 020540AC 0214a0e1
    orr      r1, r1, r2, asr #8       @ 020540B0 421481e1
    lsl      r1, r1, #0x10            @ 020540B4 0118a0e1
    lsl      r3, r3, #0x1c            @ 020540B8 033ea0e1
    lsr      r2, r1, #0x10            @ 020540BC 2128a0e1
    cmp      ip, #0x11                @ 020540C0 11005ce3
    add      r1, r4, r3, lsr #26      @ 020540C4 231d84e0
    sub      r2, r2, r3, lsr #26      @ 020540C8 232d42e0
    bne      loc_020540D8             @ 020540CC 0100001a
    bl       sub_02053A68             @ 020540D0 64feffeb
    b        loc_02054104             @ 020540D4 0a0000ea
loc_020540D8:
    ldr      r3, [pc, #0x48]          @ 020540D8 48309fe5
    ldr      r3, [r3, #0x50]          @ 020540DC 503093e5
    cmp      r3, #0                   @ 020540E0 000053e3
    beq      loc_02054104             @ 020540E4 0600000a
    cmp      ip, #1                   @ 020540E8 01005ce3
    bne      loc_020540F8             @ 020540EC 0100001a
    bl       sub_02052858             @ 020540F0 d8f9ffeb
    b        loc_02054104             @ 020540F4 020000ea
loc_020540F8:
    cmp      ip, #6                   @ 020540F8 06005ce3
    bne      loc_02054104             @ 020540FC 0000001a
    bl       sub_02053934             @ 02054100 0bfeffeb
loc_02054104:
    ldr      r0, [sp]                 @ 02054104 00009de5
    cmp      r0, #0                   @ 02054108 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0205410C f880bd08
    ldr      r1, [pc, #0x10]          @ 02054110 10109fe5
    sub      r0, r4, #0xe             @ 02054114 0e0044e2
    ldr      r1, [r1, #0x44]          @ 02054118 441091e5
    blx      r1                       @ 0205411C 31ff2fe1
    pop      {r3, r4, r5, r6, r7, pc} @ 02054120 f880bde8
    .word    0x0000FFFF          @ 02054124
    .word    0x02164F88          @ 02054128

@ ======================================================================
@ timer_0205412C  [arm]  addr=0x0205412C size=0x64  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020514F0, thunk_02054190, sub_02053F48, timer_020524DC
@   - Called from 0 known site(s)
@ ======================================================================
timer_0205412C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205412C 38402de9
    ldr      r5, [pc, #0x60]          @ 02054130 60509fe5
    add      r4, sp, #0               @ 02054134 00408de2
loc_02054138:
    mov      r0, r4                   @ 02054138 0400a0e1
    bl       sub_020514F0             @ 0205413C ebf4ffeb
    ldr      r3, [sp]                 @ 02054140 00309de5
    cmp      r3, #0x22                @ 02054144 220053e3
    bls      thunk_02054190           @ 02054148 1000009a
    ldrh     r2, [r0, #0xc]           @ 0205414C bc20d0e1
    lsl      r1, r2, #8               @ 02054150 0214a0e1
    orr      r1, r1, r2, asr #8       @ 02054154 421481e1
    lsl      r1, r1, #0x10            @ 02054158 0118a0e1
    lsr      r1, r1, #0x10            @ 0205415C 2118a0e1
    cmp      r1, #0x800               @ 02054160 020b51e3
    beq      loc_02054174             @ 02054164 0200000a
    cmp      r1, r5                   @ 02054168 050051e1
    beq      loc_02054184             @ 0205416C 0400000a
    b        thunk_02054190           @ 02054170 060000ea
loc_02054174:
    add      r0, r0, #0xe             @ 02054174 0e0080e2
    sub      r1, r3, #0xe             @ 02054178 0e1043e2
    bl       sub_02053F48             @ 0205417C 71ffffeb
    b        thunk_02054190           @ 02054180 020000ea
loc_02054184:
    add      r0, r0, #0xe             @ 02054184 0e0080e2
    sub      r1, r3, #0xe             @ 02054188 0e1043e2
    bl       timer_020524DC           @ 0205418C d2f8ffeb

@ ======================================================================
@ thunk_02054190  [arm]  addr=0x02054190 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Calls: sub_020515BC
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02054190:
    .arm
    bl       sub_020515BC             @ 02054190 09f5ffeb
    b        loc_02054138             @ 02054194 e7ffffea
    .word    0x00000806          @ 02054198

@ ======================================================================
@ sub_0205419C  [arm]  addr=0x0205419C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020541E0, strlen_020541E4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205419C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0205419C f0412de9
    ldr      r0, [pc, #0x90]          @ 020541A0 90009fe5 | ptr 0x0215C1E0
    ldr      r2, [pc, #0x90]          @ 020541A4 90209fe5
    ldr      r0, [r0, #8]             @ 020541A8 080090e5
    ldr      r1, [pc, #0x8c]          @ 020541AC 8c109fe5
    mov      r4, #0x400               @ 020541B0 014ba0e3
    mov      r3, #1                   @ 020541B4 0130a0e3
    mov      r5, #0                   @ 020541B8 0050a0e3
loc_020541BC:
    ldrh     ip, [r2, #6]             @ 020541BC b6c0d2e1
    mov      r6, r5                   @ 020541C0 0560a0e1
    add      ip, ip, #1               @ 020541C4 01c08ce2
    strh     ip, [r2, #6]             @ 020541C8 b6c0c2e1
    ldrh     ip, [r2, #6]             @ 020541CC b6c0d2e1
    cmp      ip, #0x400               @ 020541D0 010b5ce3
    blo      sub_020541E0             @ 020541D4 0100003a
    cmp      ip, r1                   @ 020541D8 01005ce1
    blo      strlen_020541E4          @ 020541DC 0000003a

@ ======================================================================
@ sub_020541E0  [arm]  addr=0x020541E0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020541E0:
    .arm
    strh     r4, [r2, #6]             @ 020541E0 b640c2e1

@ ======================================================================
@ strlen_020541E4  [arm]  addr=0x020541E4 size=0x60  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_020541E4:
    .arm
    mov      r7, r0                   @ 020541E4 0070a0e1
    cmp      r0, #0                   @ 020541E8 000050e3
    beq      loc_02054224             @ 020541EC 0c00000a
    ldrh     r8, [r2, #6]             @ 020541F0 b680d2e1
loc_020541F4:
    ldr      lr, [r7, #0xa4]          @ 020541F4 a4e097e5
    cmp      lr, #0                   @ 020541F8 00005ee3
    ldrne    ip, [lr]                 @ 020541FC 00c09e15
    cmpne    ip, #0                   @ 02054200 00005c13
    beq      loc_02054218             @ 02054204 0300000a
    ldrh     ip, [lr, #0xa]           @ 02054208 bac0dee1
    cmp      ip, r8                   @ 0205420C 08005ce1
    moveq    r6, r3                   @ 02054210 0360a001
    beq      loc_02054224             @ 02054214 0200000a
loc_02054218:
    ldr      r7, [r7, #0x68]          @ 02054218 687097e5
    cmp      r7, #0                   @ 0205421C 000057e3
    bne      loc_020541F4             @ 02054220 f3ffff1a
loc_02054224:
    cmp      r6, #0                   @ 02054224 000056e3
    bne      loc_020541BC             @ 02054228 e3ffff1a
    ldr      r0, [pc, #8]             @ 0205422C 08009fe5
    ldrh     r0, [r0, #6]             @ 02054230 b600d0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02054234 f081bde8
    .word    0x0215C1E0          @ 02054238
    .word    0x02164F88          @ 0205423C
    .word    0x00001388          @ 02054240

@ ======================================================================
@ sub_02054244  [arm]  addr=0x02054244 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02054244:
    .arm
    push     {r3, lr}                 @ 02054244 08402de9
    ldr      r1, [pc, #0x34]          @ 02054248 34109fe5
    ldr      ip, [r1, #0x80]          @ 0205424C 80c091e5
    ldr      r0, [r1, #0x78]          @ 02054250 780091e5
    ldr      r2, [r1, #0x7c]          @ 02054254 7c2091e5
    umull    lr, r3, ip, r0           @ 02054258 9ce083e0
    mla      r3, ip, r2, r3           @ 0205425C 9c3223e0
    ldr      r2, [r1, #0x84]          @ 02054260 842091e5
    ldr      ip, [r1, #0x88]          @ 02054264 88c091e5
    mla      r3, r2, r0, r3           @ 02054268 923023e0
    ldr      r0, [r1, #0x8c]          @ 0205426C 8c0091e5
    adds     r2, ip, lr               @ 02054270 0e209ce0
    str      r2, [r1, #0x78]          @ 02054274 782081e5
    adc      r0, r0, r3               @ 02054278 0300a0e0
    str      r0, [r1, #0x7c]          @ 0205427C 7c0081e5
    pop      {r3, pc}                 @ 02054280 0880bde8
    .word    0x02164F88          @ 02054284

@ ======================================================================
@ sub_02054288  [arm]  addr=0x02054288 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02054288:
    .arm
    ldr      r1, [pc, #8]             @ 02054288 08109fe5 | ptr 0x0215C1E0
    ldr      r1, [r1, #4]             @ 0205428C 041091e5
    str      r0, [r1, #0xa4]          @ 02054290 a40081e5
    bx       lr                       @ 02054294 1eff2fe1
    .word    0x0215C1E0          @ 02054298

@ ======================================================================
@ sub_0205429C  [arm]  addr=0x0205429C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205429C:
    .arm
    ldr      r0, [pc, #0xc]           @ 0205429C 0c009fe5 | ptr 0x0215C1E0
    mov      r1, #0                   @ 020542A0 0010a0e3
    ldr      r0, [r0, #4]             @ 020542A4 040090e5
    str      r1, [r0, #0xa4]          @ 020542A8 a41080e5
    bx       lr                       @ 020542AC 1eff2fe1
    .word    0x0215C1E0          @ 020542B0

@ ======================================================================
@ sub_020542B4  [arm]  addr=0x020542B4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020542B4:
    .arm
    ldr      r0, [pc, #0x1c]          @ 020542B4 1c009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 020542B8 040090e5
    ldr      r1, [r0, #0xa4]          @ 020542BC a41090e5
    cmp      r1, #0                   @ 020542C0 000051e3
    movne    r0, #0xa                 @ 020542C4 0a00a013
    strbne   r0, [r1, #8]             @ 020542C8 0800c115
    movne    r0, #0                   @ 020542CC 0000a013
    strne    r0, [r1, #0x50]          @ 020542D0 50008115
    bx       lr                       @ 020542D4 1eff2fe1
    .word    0x0215C1E0          @ 020542D8

@ ======================================================================
@ sub_020542DC  [arm]  addr=0x020542DC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205419C
@   - Called from 7 known site(s)
@ ======================================================================
sub_020542DC:
    .arm
    push     {r4, lr}                 @ 020542DC 10402de9
    ldr      r3, [pc, #0x48]          @ 020542E0 48309fe5 | ptr 0x0215C1E0
    ldr      r3, [r3, #4]             @ 020542E4 043093e5
    ldr      r4, [r3, #0xa4]          @ 020542E8 a44093e5
    cmp      r4, #0                   @ 020542EC 000054e3
    popeq    {r4, pc}                 @ 020542F0 1080bd08
    ldr      r3, [pc, #0x38]          @ 020542F4 38309fe5
    cmp      r2, r3                   @ 020542F8 030052e1
    ldreq    r2, [pc, #0x34]          @ 020542FC 34209f05
    ldreq    r2, [r2, #0x50]          @ 02054300 50209205
    cmp      r0, #0                   @ 02054304 000050e3
    strh     r1, [r4, #0x1a]          @ 02054308 ba11c4e1
    ldrh     r1, [r4, #0x1a]          @ 0205430C ba11d4e1
    strh     r1, [r4, #0x18]          @ 02054310 b811c4e1
    str      r2, [r4, #0x20]          @ 02054314 202084e5
    str      r2, [r4, #0x1c]          @ 02054318 1c2084e5
    strhne   r0, [r4, #0xa]           @ 0205431C ba00c411
    popne    {r4, pc}                 @ 02054320 1080bd18
    bl       sub_0205419C             @ 02054324 9cffffeb
    strh     r0, [r4, #0xa]           @ 02054328 ba00c4e1
    pop      {r4, pc}                 @ 0205432C 1080bde8
    .word    0x0215C1E0          @ 02054330
    .word    0x7F000001          @ 02054334
    .word    0x02164F88          @ 02054338

@ ======================================================================
@ sub_0205433C  [arm]  addr=0x0205433C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205433C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205433C 38402de9
    ldr      r0, [pc, #0x3c]          @ 02054340 3c009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054344 040090e5
    ldr      r5, [r0, #0xa4]          @ 02054348 a45090e5
    cmp      r5, #0                   @ 0205434C 000055e3
    popeq    {r3, r4, r5, pc}         @ 02054350 3880bd08
    mov      r4, #0                   @ 02054354 0040a0e3
    str      r0, [r5]                 @ 02054358 000085e5
    strb     r4, [r5, #8]             @ 0205435C 0840c5e5
    mov      r1, r4                   @ 02054360 0410a0e1
    str      r4, [r5, #0x50]          @ 02054364 504085e5
    add      r0, r5, #0x70            @ 02054368 700085e2
    mov      r2, #0x30                @ 0205436C 3020a0e3
    bl       mi_cpu_fill8             @ 02054370 04cffeeb
    str      r4, [r5, #0x6c]          @ 02054374 6c4085e5
    str      r4, [r5, #0x44]          @ 02054378 444085e5
    strb     r4, [r5, #0x33]          @ 0205437C 3340c5e5
    pop      {r3, r4, r5, pc}         @ 02054380 3880bde8
    .word    0x0215C1E0          @ 02054384

@ ======================================================================
@ sub_02054388  [arm]  addr=0x02054388 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 8 known site(s)
@ ======================================================================
sub_02054388:
    .arm
    ldr      r0, [pc, #0x14]          @ 02054388 14009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 0205438C 040090e5
    ldr      r1, [r0, #0xa4]          @ 02054390 a41090e5
    cmp      r1, #0                   @ 02054394 000051e3
    movne    r0, #0                   @ 02054398 0000a013
    strne    r0, [r1]                 @ 0205439C 00008115
    bx       lr                       @ 020543A0 1eff2fe1
    .word    0x0215C1E0          @ 020543A4
    .word    0xE59F100C          @ 020543A8
    .word    0xE5911004          @ 020543AC
    .word    0xE59110A4          @ 020543B0
    .word    0xE58010A4          @ 020543B4
    .word    0xE12FFF1E          @ 020543B8
    .word    0x0215C1E0          @ 020543BC
    .word    0xE59F1010          @ 020543C0
    .word    0xE5911004          @ 020543C4
    .word    0xE59110A4          @ 020543C8
    .word    0xE3510000          @ 020543CC
    .word    0x15810044          @ 020543D0
    .word    0xE12FFF1E          @ 020543D4
    .word    0x0215C1E0          @ 020543D8

@ ======================================================================
@ sub_020543DC  [arm]  addr=0x020543DC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02054244
@   - Called from 2 known site(s)
@ ======================================================================
sub_020543DC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020543DC f84f2de9
    mov      sl, r0                   @ 020543E0 00a0a0e1
    bl       sub_02054244             @ 020543E4 96ffffeb
    mov      r7, #0                   @ 020543E8 0070a0e3
    ldr      r4, [pc, #0x94]          @ 020543EC 94409fe5
    mov      r8, r0                   @ 020543F0 0080a0e1
    mov      r5, #1                   @ 020543F4 0150a0e3
    mov      fp, r7                   @ 020543F8 07b0a0e1
    mov      r6, #2                   @ 020543FC 0260a0e3

@ ======================================================================
@ sub_02054400  [arm]  addr=0x02054400 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_get_tick, sub_02052C1C, os_disable_irq, sub_020056AC, os_restore_irq, sub_02054400
@   - Called from 1 known site(s)
@ ======================================================================
sub_02054400:
    .arm
    str      r8, [sl, #0x34]          @ 02054400 34808ae5
    strb     r6, [sl, #8]             @ 02054404 0860cae5
    bl       os_get_tick              @ 02054408 8bc9feeb
    lsr      r2, r0, #0x10            @ 0205440C 2028a0e1
    orr      r2, r2, r1, lsl #16      @ 02054410 012882e1
    mov      r0, sl                   @ 02054414 0a00a0e1
    mov      r1, r6                   @ 02054418 0610a0e1
    str      r2, [sl, #0x10]          @ 0205441C 10208ae5
    bl       sub_02052C1C             @ 02054420 fdf9ffeb
    bl       os_disable_irq           @ 02054424 b2cbfeeb
    ldrb     r1, [sl, #8]             @ 02054428 0810dae5
    mov      sb, r0                   @ 0205442C 0090a0e1
    cmp      r1, #2                   @ 02054430 020051e3
    bne      loc_02054450             @ 02054434 0500001a
    ldr      r0, [r4, #0x50]          @ 02054438 500094e5
    cmp      r0, #0                   @ 0205443C 000050e3
    beq      loc_02054450             @ 02054440 0200000a
    mov      r0, fp                   @ 02054444 0b00a0e1
    str      r5, [sl, #4]             @ 02054448 04508ae5
    bl       sub_020056AC             @ 0205444C 96c4feeb
loc_02054450:
    mov      r0, sb                   @ 02054450 0900a0e1
    bl       os_restore_irq           @ 02054454 abcbfeeb
    ldrb     r0, [sl, #8]             @ 02054458 0800dae5
    cmp      r0, #4                   @ 0205445C 040050e3
    moveq    r0, #0                   @ 02054460 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02054464 f88fbd08
    ldr      r0, [r4, #0x50]          @ 02054468 500094e5
    cmp      r0, #0                   @ 0205446C 000050e3
    beq      loc_02054480             @ 02054470 0200000a
    add      r7, r7, #1               @ 02054474 017087e2
    cmp      r7, #3                   @ 02054478 030057e3
    blo      sub_02054400             @ 0205447C dfffff3a
loc_02054480:
    mov      r0, #1                   @ 02054480 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02054484 f88fbde8
    .word    0x02164F88          @ 02054488

@ ======================================================================
@ sub_0205448C  [arm]  addr=0x0205448C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02076A08, sub_020543DC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205448C:
    .arm
    push     {r3, lr}                 @ 0205448C 08402de9
    ldr      r0, [pc, #0x30]          @ 02054490 30009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054494 040090e5
    ldr      r0, [r0, #0xa4]          @ 02054498 a40090e5
    cmp      r0, #0                   @ 0205449C 000050e3
    beq      loc_020544C0             @ 020544A0 0600000a
    ldrb     r1, [r0, #9]             @ 020544A4 0910d0e5
    cmp      r1, #0                   @ 020544A8 000051e3
    beq      loc_020544B8             @ 020544AC 0100000a
    bl       sub_02076A08             @ 020544B0 548900eb
    pop      {r3, pc}                 @ 020544B4 0880bde8
loc_020544B8:
    bl       sub_020543DC             @ 020544B8 c7ffffeb
    pop      {r3, pc}                 @ 020544BC 0880bde8
loc_020544C0:
    mov      r0, #1                   @ 020544C0 0100a0e3
    pop      {r3, pc}                 @ 020544C4 0880bde8
    .word    0x0215C1E0          @ 020544C8

@ ======================================================================
@ sub_020544CC  [arm]  addr=0x020544CC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020057D4, os_disable_irq, os_restore_irq, thunk_02052D08, timer_02052C78
@   - Called from 1 known site(s)
@ ======================================================================
sub_020544CC:
    .arm
    push     {r4, lr}                 @ 020544CC 10402de9
    mov      r4, r0                   @ 020544D0 0040a0e1
    bl       sub_020057D4             @ 020544D4 bec4feeb
    bl       os_disable_irq           @ 020544D8 85cbfeeb
    ldrb     r2, [r4, #8]             @ 020544DC 0820d4e5
    add      r1, r2, #0xfd            @ 020544E0 fd1082e2
    and      r1, r1, #0xff            @ 020544E4 ff1001e2
    cmp      r1, #1                   @ 020544E8 010051e3
    bhi      loc_02054508             @ 020544EC 0500008a
    mov      r1, #7                   @ 020544F0 0710a0e3
    strb     r1, [r4, #8]             @ 020544F4 0810c4e5
    bl       os_restore_irq           @ 020544F8 82cbfeeb
    mov      r0, r4                   @ 020544FC 0400a0e1
    bl       thunk_02052D08           @ 02054500 00faffeb
    pop      {r4, pc}                 @ 02054504 1080bde8
loc_02054508:
    cmp      r2, #0                   @ 02054508 000052e3
    beq      loc_02054524             @ 0205450C 0400000a
    bl       os_restore_irq           @ 02054510 7ccbfeeb
    mov      r0, r4                   @ 02054514 0400a0e1
    mov      r1, #2                   @ 02054518 0210a0e3
    bl       timer_02052C78           @ 0205451C d5f9ffeb
    pop      {r4, pc}                 @ 02054520 1080bde8
loc_02054524:
    bl       os_restore_irq           @ 02054524 77cbfeeb
    pop      {r4, pc}                 @ 02054528 1080bde8

@ ======================================================================
@ timer_0205452C  [arm]  addr=0x0205452C size=0x3C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02076E78, sub_020544CC
@   - Called from 4 known site(s)
@ ======================================================================
timer_0205452C:
    .arm
    push     {r4, lr}                 @ 0205452C 10402de9
    ldr      r0, [pc, #0x2c]          @ 02054530 2c009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054534 040090e5
    ldr      r4, [r0, #0xa4]          @ 02054538 a44090e5
    cmp      r4, #0                   @ 0205453C 000054e3
    popeq    {r4, pc}                 @ 02054540 1080bd08
    ldrb     r0, [r4, #9]             @ 02054544 0900d4e5
    cmp      r0, #0                   @ 02054548 000050e3
    beq      loc_02054558             @ 0205454C 0100000a
    mov      r0, r4                   @ 02054550 0400a0e1
    bl       timer_02076E78           @ 02054554 478a00eb
loc_02054558:
    mov      r0, r4                   @ 02054558 0400a0e1
    bl       sub_020544CC             @ 0205455C daffffeb
    pop      {r4, pc}                 @ 02054560 1080bde8
    .word    0x0215C1E0          @ 02054564

@ ======================================================================
@ timer_02054568  [arm]  addr=0x02054568 size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02076EFC, os_get_tick
@   - Called from 4 known site(s)
@ ======================================================================
timer_02054568:
    .arm
    push     {r4, r5, r6, lr}         @ 02054568 70402de9
    ldr      r0, [pc, #0x74]          @ 0205456C 74009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054570 040090e5
    ldr      r4, [r0, #0xa4]          @ 02054574 a44090e5
    cmp      r4, #0                   @ 02054578 000054e3
    popeq    {r4, r5, r6, pc}         @ 0205457C 7080bd08
    ldrb     r0, [r4, #9]             @ 02054580 0900d4e5
    cmp      r0, #0                   @ 02054584 000050e3
    beq      loc_02054594             @ 02054588 0100000a
    mov      r0, r4                   @ 0205458C 0400a0e1
    bl       sub_02076EFC             @ 02054590 598a00eb
loc_02054594:
    bl       os_get_tick              @ 02054594 28c9feeb
    lsr      r6, r0, #0x10            @ 02054598 2068a0e1
    orr      r6, r6, r1, lsl #16      @ 0205459C 016886e1
    ldr      r5, [pc, #0x44]          @ 020545A0 44509fe5
    b        loc_020545AC             @ 020545A4 000000ea

@ ======================================================================
@ timer_020545A8  [arm]  addr=0x020545A8 size=0x48  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02050C04, os_get_tick, timer_020545A8
@   - Called from 1 known site(s)
@ ======================================================================
timer_020545A8:
    .arm
    bl       sub_02050C04             @ 020545A8 95f1ffeb
loc_020545AC:
    ldr      r0, [r5, #0x18]          @ 020545AC 180095e5
    blx      r0                       @ 020545B0 30ff2fe1
    cmp      r0, #0                   @ 020545B4 000050e3
    ldrbne   r0, [r4, #8]             @ 020545B8 0800d415
    cmpne    r0, #0                   @ 020545BC 00005013
    beq      loc_020545DC             @ 020545C0 0500000a
    bl       os_get_tick              @ 020545C4 1cc9feeb
    lsr      r0, r0, #0x10            @ 020545C8 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 020545CC 010880e1
    sub      r0, r0, r6               @ 020545D0 060040e0
    cmp      r0, #0x27                @ 020545D4 270050e3
    blt      timer_020545A8           @ 020545D8 f2ffffba
loc_020545DC:
    mov      r0, #0                   @ 020545DC 0000a0e3
    strb     r0, [r4, #8]             @ 020545E0 0800c4e5
    pop      {r4, r5, r6, pc}         @ 020545E4 7080bde8
    .word    0x0215C1E0          @ 020545E8
    .word    0x02164F88          @ 020545EC

@ ======================================================================
@ sub_020545F0  [arm]  addr=0x020545F0 size=0x54  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020545F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020545F0 f8432de9
    mov      r8, r1                   @ 020545F4 0180a0e1
    mov      sb, r0                   @ 020545F8 0090a0e1
    bl       os_disable_irq           @ 020545FC 3ccbfeeb
    ldr      r6, [r8, #0x50]          @ 02054600 506098e5
    mov      r7, r0                   @ 02054604 0070a0e1
    cmp      r6, #0                   @ 02054608 000056e3
    bne      loc_02054630             @ 0205460C 0700001a
    mov      r5, #3                   @ 02054610 0350a0e3
    mov      r4, #0                   @ 02054614 0040a0e3
loc_02054618:
    mov      r0, r4                   @ 02054618 0400a0e1
    str      r5, [r8, #4]             @ 0205461C 045088e5
    bl       sub_020056AC             @ 02054620 21c4feeb
    ldr      r6, [r8, #0x50]          @ 02054624 506098e5
    cmp      r6, #0                   @ 02054628 000056e3
    beq      loc_02054618             @ 0205462C f9ffff0a
loc_02054630:
    mov      r0, r7                   @ 02054630 0700a0e1
    bl       os_restore_irq           @ 02054634 33cbfeeb
    str      r6, [sb]                 @ 02054638 006089e5
    ldr      r0, [r8, #0x4c]          @ 0205463C 4c0098e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02054640 f883bde8

@ ======================================================================
@ sub_02054644  [arm]  addr=0x02054644 size=0x98  category=unknown
@   - Contains a loop
@   - Calls: timer_02052C78, os_disable_irq, sub_020056AC, os_restore_irq, sub_020057D4
@   - Called from 3 known site(s)
@ ======================================================================
sub_02054644:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02054644 f0412de9
    mov      r4, r1                   @ 02054648 0140a0e1
    ldrb     r1, [r4, #8]             @ 0205464C 0810d4e5
    mov      r5, r0                   @ 02054650 0050a0e1
    cmp      r1, #4                   @ 02054654 040051e3
    bne      loc_02054668             @ 02054658 0200001a
    mov      r0, r4                   @ 0205465C 0400a0e1
    mov      r1, #1                   @ 02054660 0110a0e3
    bl       timer_02052C78           @ 02054664 83f9ffeb
loc_02054668:
    ldr      r0, [r4, #0x50]          @ 02054668 500094e5
    cmp      r0, #0                   @ 0205466C 000050e3
    ldrbeq   r0, [r4, #8]             @ 02054670 0800d405
    cmpeq    r0, #4                   @ 02054674 04005003
    bne      loc_020546C0             @ 02054678 1000001a
    bl       os_disable_irq           @ 0205467C 1ccbfeeb
    mov      r8, r0                   @ 02054680 0080a0e1
    mov      r7, #2                   @ 02054684 0270a0e3
    mov      r6, #0                   @ 02054688 0060a0e3
    b        loc_0205469C             @ 0205468C 020000ea
loc_02054690:
    mov      r0, r6                   @ 02054690 0600a0e1
    str      r7, [r4, #4]             @ 02054694 047084e5
    bl       sub_020056AC             @ 02054698 03c4feeb
loc_0205469C:
    ldr      r0, [r4, #0x50]          @ 0205469C 500094e5
    cmp      r0, #0                   @ 020546A0 000050e3
    bne      loc_020546B4             @ 020546A4 0200001a
    ldrb     r0, [r4, #8]             @ 020546A8 0800d4e5
    cmp      r0, #4                   @ 020546AC 040050e3
    beq      loc_02054690             @ 020546B0 f6ffff0a
loc_020546B4:
    mov      r0, r8                   @ 020546B4 0800a0e1
    bl       os_restore_irq           @ 020546B8 12cbfeeb
    b        loc_020546C4             @ 020546BC 000000ea
loc_020546C0:
    bl       sub_020057D4             @ 020546C0 43c4feeb
loc_020546C4:
    ldr      r0, [r4, #0x50]          @ 020546C4 500094e5
    str      r0, [r5]                 @ 020546C8 000085e5
    cmp      r0, #0                   @ 020546CC 000050e3
    ldrne    r0, [r4, #0x4c]          @ 020546D0 4c009415
    moveq    r0, #0                   @ 020546D4 0000a003
    pop      {r4, r5, r6, r7, r8, pc} @ 020546D8 f081bde8

@ ======================================================================
@ timer_020546DC  [arm]  addr=0x020546DC size=0x64  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020545F0, timer_02076A5C, sub_02054644
@   - Called from 4 known site(s)
@ ======================================================================
timer_020546DC:
    .arm
    push     {r3, lr}                 @ 020546DC 08402de9
    ldr      r1, [pc, #0x54]          @ 020546E0 54109fe5 | ptr 0x0215C1E0
    ldr      r1, [r1, #4]             @ 020546E4 041091e5
    ldr      r1, [r1, #0xa4]          @ 020546E8 a41091e5
    cmp      r1, #0                   @ 020546EC 000051e3
    beq      loc_0205472C             @ 020546F0 0d00000a
    ldrb     r2, [r1, #8]             @ 020546F4 0820d1e5
    add      r2, r2, #0xf6            @ 020546F8 f62082e2
    and      r2, r2, #0xff            @ 020546FC ff2002e2
    cmp      r2, #1                   @ 02054700 010052e3
    bhi      loc_02054710             @ 02054704 0100008a
    bl       sub_020545F0             @ 02054708 b8ffffeb
    pop      {r3, pc}                 @ 0205470C 0880bde8
loc_02054710:
    ldrb     r2, [r1, #9]             @ 02054710 0920d1e5
    cmp      r2, #0                   @ 02054714 000052e3
    beq      loc_02054724             @ 02054718 0100000a
    bl       timer_02076A5C           @ 0205471C ce8800eb
    pop      {r3, pc}                 @ 02054720 0880bde8
loc_02054724:
    bl       sub_02054644             @ 02054724 c6ffffeb
    pop      {r3, pc}                 @ 02054728 0880bde8
loc_0205472C:
    mov      r1, #0                   @ 0205472C 0010a0e3
    str      r1, [r0]                 @ 02054730 001080e5
    mov      r0, r1                   @ 02054734 0100a0e1
    pop      {r3, pc}                 @ 02054738 0880bde8
    .word    0x0215C1E0          @ 0205473C

@ ======================================================================
@ timer_02054740  [arm]  addr=0x02054740 size=0x100  category=timer (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02008550, timer_02054840
@   - Called from 3 known site(s)
@ ======================================================================
timer_02054740:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02054740 f8432de9
    mov      r7, r1                   @ 02054744 0170a0e1
    mov      sb, r0                   @ 02054748 0090a0e1
    mov      r8, #0                   @ 0205474C 0080a0e3
    bl       os_disable_irq           @ 02054750 e7cafeeb
    ldr      r6, [r7, #0x50]          @ 02054754 506097e5
    ldr      r1, [r7, #0x48]          @ 02054758 481097e5
    mov      r4, r0                   @ 0205475C 0040a0e1
    cmp      r6, r1                   @ 02054760 010056e1
    mov      r5, r8                   @ 02054764 0850a0e1
    bne      loc_02054774             @ 02054768 0100001a
    cmp      sb, #0                   @ 0205476C 000059e3
    movne    r5, #1                   @ 02054770 0150a013
loc_02054774:
    cmp      sb, r6                   @ 02054774 060059e1
    strhs    r8, [r7, #0x50]          @ 02054778 50808725
    bhs      loc_02054794             @ 0205477C 0400002a
    ldr      r1, [r7, #0x4c]          @ 02054780 4c1097e5
    sub      r2, r6, sb               @ 02054784 092046e0
    add      r0, r1, sb               @ 02054788 090081e0
    str      r2, [r7, #0x50]          @ 0205478C 502087e5
    bl       sub_02008550             @ 02054790 6ecffeeb
loc_02054794:
    ldr      r2, [r7, #0x70]          @ 02054794 702097e5
    cmp      r2, #0                   @ 02054798 000052e3
    beq      loc_02054854             @ 0205479C 2c00000a
    ldr      r0, [r7, #0x50]          @ 020547A0 500097e5
    subs     r6, r6, r0               @ 020547A4 006056e0
    beq      loc_02054854             @ 020547A8 2900000a
    mov      r3, #0                   @ 020547AC 0030a0e3
    mov      r0, #0xc                 @ 020547B0 0c00a0e3
    b        loc_020547BC             @ 020547B4 000000ea
loc_020547B8:
    add      r3, r3, #1               @ 020547B8 013083e2
loc_020547BC:
    cmp      r3, #4                   @ 020547BC 040053e3
    bge      loc_020547D4             @ 020547C0 030000aa
    mla      r1, r3, r0, r7           @ 020547C4 937021e0
    ldr      r1, [r1, #0x70]          @ 020547C8 701091e5
    cmp      r1, #0                   @ 020547CC 000051e3
    bne      loc_020547B8             @ 020547D0 f8ffff1a
loc_020547D4:
    cmp      r2, r6                   @ 020547D4 060052e1
    bls      timer_02054840           @ 020547D8 1800009a
    sub      r1, r3, #1               @ 020547DC 011043e2
    mov      r0, #0xc                 @ 020547E0 0c00a0e3
    mla      r0, r1, r0, r7           @ 020547E4 917020e0
    ldr      ip, [r7, #0x4c]          @ 020547E8 4cc097e5
    ldr      r3, [r0, #0x70]          @ 020547EC 703090e5
    ldr      r1, [r0, #0x74]          @ 020547F0 741090e5
    add      r0, ip, r2               @ 020547F4 02008ce0
    add      r3, r3, r1               @ 020547F8 013083e0
    sub      r1, r0, r6               @ 020547FC 061040e0
    sub      r2, r3, r2               @ 02054800 022043e0
    bl       sub_02008550             @ 02054804 51cffeeb
    mov      r3, #0                   @ 02054808 0030a0e3
    mov      r0, #0xc                 @ 0205480C 0c00a0e3
    b        loc_02054824             @ 02054810 030000ea
loc_02054814:
    ldr      r1, [r2, #0x70]          @ 02054814 701092e5
    add      r3, r3, #1               @ 02054818 013083e2
    sub      r1, r1, r6               @ 0205481C 061041e0
    str      r1, [r2, #0x70]          @ 02054820 701082e5
loc_02054824:
    cmp      r3, #4                   @ 02054824 040053e3
    bge      loc_02054854             @ 02054828 090000aa
    mla      r2, r3, r0, r7           @ 0205482C 937022e0
    ldr      r1, [r2, #0x70]          @ 02054830 701092e5
    cmp      r1, #0                   @ 02054834 000051e3
    bne      loc_02054814             @ 02054838 f5ffff1a
    b        loc_02054854             @ 0205483C 040000ea

@ ======================================================================
@ timer_02054840  [arm]  addr=0x02054840 size=0x50  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, cache_mpu_020076A4, os_restore_irq, timer_02052C78
@   - Called from 1 known site(s)
@ ======================================================================
timer_02054840:
    .arm
    add      r0, r7, #0x70            @ 02054840 700087e2
    mov      r1, #0                   @ 02054844 0010a0e3
    mov      r2, #0x30                @ 02054848 3020a0e3
    bl       mi_cpu_fill8             @ 0205484C cdcdfeeb
    bl       cache_mpu_020076A4       @ 02054850 93cbfeeb
loc_02054854:
    mov      r0, r4                   @ 02054854 0400a0e1
    bl       os_restore_irq           @ 02054858 aacafeeb
    ldrb     r0, [r7, #8]             @ 0205485C 0800d7e5
    cmp      r0, #0xa                 @ 02054860 0a0050e3
    cmpne    r0, #0xb                 @ 02054864 0b005013
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02054868 f883bd08
    ldr      r0, [r7, #0x50]          @ 0205486C 500097e5
    cmp      r0, #0                   @ 02054870 000050e3
    beq      loc_02054880             @ 02054874 0100000a
    cmp      r5, #0                   @ 02054878 000055e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205487C f883bd08
loc_02054880:
    mov      r0, r7                   @ 02054880 0700a0e1
    mov      r1, #0                   @ 02054884 0010a0e3
    bl       timer_02052C78           @ 02054888 faf8ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205488C f883bde8

@ ======================================================================
@ timer_02054890  [arm]  addr=0x02054890 size=0x38  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02076B34, timer_02054740
@   - Called from 6 known site(s)
@ ======================================================================
timer_02054890:
    .arm
    push     {r3, lr}                 @ 02054890 08402de9
    ldr      r1, [pc, #0x28]          @ 02054894 28109fe5 | ptr 0x0215C1E0
    ldr      r1, [r1, #4]             @ 02054898 041091e5
    ldr      r1, [r1, #0xa4]          @ 0205489C a41091e5
    cmp      r1, #0                   @ 020548A0 000051e3
    popeq    {r3, pc}                 @ 020548A4 0880bd08
    ldrb     r2, [r1, #9]             @ 020548A8 0920d1e5
    cmp      r2, #0                   @ 020548AC 000052e3
    beq      loc_020548BC             @ 020548B0 0100000a
    bl       sub_02076B34             @ 020548B4 9e8800eb
    pop      {r3, pc}                 @ 020548B8 0880bde8
loc_020548BC:
    bl       timer_02054740           @ 020548BC 9fffffeb
    pop      {r3, pc}                 @ 020548C0 0880bde8
    .word    0x0215C1E0          @ 020548C4

@ ======================================================================
@ sub_020548C8  [arm]  addr=0x020548C8 size=0xC0  category=unknown
@   - Contains a loop
@   - Calls: sub_02051F88, sub_020057D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020548C8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020548C8 f84f2de9
    mov      r8, r2                   @ 020548CC 0280a0e1
    ldr      r6, [r8, #0x40]          @ 020548D0 406098e5
    movs     fp, r3                   @ 020548D4 03b0b0e1
    mov      sl, r0                   @ 020548D8 00a0a0e1
    movne    r5, #1                   @ 020548DC 0150a013
    lsl      r0, r6, #1               @ 020548E0 8600a0e1
    mov      sb, r1                   @ 020548E4 0190a0e1
    ldrheq   r5, [r8, #0x38]          @ 020548E8 b853d801
    add      r7, r0, #4               @ 020548EC 047080e2
    b        loc_02054968             @ 020548F0 1c0000ea
loc_020548F4:
    ldr      r0, [pc, #0x88]          @ 020548F4 88009fe5
    ldrh     r4, [r8, #0x3a]          @ 020548F8 ba43d8e1
    ldrh     r0, [r0, #4]             @ 020548FC b400d0e1
    ldr      r1, [r8, #0x40]          @ 02054900 401098e5
    cmp      r4, r5                   @ 02054904 050054e1
    movhs    r4, r5                   @ 02054908 0540a021
    cmp      r0, r4                   @ 0205490C 040050e1
    movlo    r4, r0                   @ 02054910 0040a031
    cmp      fp, #0                   @ 02054914 00005be3
    biceq    r4, r4, #1               @ 02054918 0140c403
    cmp      sb, r4                   @ 0205491C 040059e1
    sub      r0, r1, r6               @ 02054920 060041e0
    movlo    r4, sb                   @ 02054924 0940a031
    adds     r0, r7, r0               @ 02054928 000097e0
    moveq    r4, #0                   @ 0205492C 0040a003
    mov      r6, r1                   @ 02054930 0160a0e1
    sub      r7, r0, #1               @ 02054934 017040e2
    cmp      r4, #0                   @ 02054938 000054e3
    beq      loc_0205497C             @ 0205493C 0e00000a
    mov      r0, sl                   @ 02054940 0a00a0e1
    mov      r1, r4                   @ 02054944 0410a0e1
    mov      r2, r8                   @ 02054948 0820a0e1
    mov      r3, #0x18                @ 0205494C 1830a0e3
    bl       sub_02051F88             @ 02054950 8cf5ffeb
    mov      r4, r0                   @ 02054954 0040a0e1
    bl       sub_020057D4             @ 02054958 9dc3feeb
    sub      r5, r5, r4               @ 0205495C 045045e0
    add      sl, sl, r4               @ 02054960 04a08ae0
    sub      sb, sb, r4               @ 02054964 049049e0
loc_02054968:
    cmp      sb, #0                   @ 02054968 000059e3
    beq      loc_0205497C             @ 0205496C 0200000a
    ldrb     r0, [r8, #8]             @ 02054970 0800d8e5
    cmp      r0, #4                   @ 02054974 040050e3
    beq      loc_020548F4             @ 02054978 ddffff0a
loc_0205497C:
    mov      r0, r4                   @ 0205497C 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02054980 f88fbde8
    .word    0x02164F88          @ 02054984

@ ======================================================================
@ sub_02054988  [arm]  addr=0x02054988 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020548C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02054988:
    .arm
    push     {r3, r4, r5, lr}         @ 02054988 38402de9
    mov      r5, r2                   @ 0205498C 0250a0e1
    mov      r4, r3                   @ 02054990 0340a0e1
    ldr      r2, [sp, #0x10]          @ 02054994 10209de5
    ldr      r3, [sp, #0x14]          @ 02054998 14309de5
    bl       sub_020548C8             @ 0205499C c9ffffeb
    cmp      r0, #0                   @ 020549A0 000050e3
    cmpne    r4, #0                   @ 020549A4 00005413
    popeq    {r3, r4, r5, pc}         @ 020549A8 3880bd08
    ldr      r2, [sp, #0x10]          @ 020549AC 10209de5
    mov      r0, r5                   @ 020549B0 0500a0e1
    mov      r1, r4                   @ 020549B4 0410a0e1
    mov      r3, #0                   @ 020549B8 0030a0e3
    bl       sub_020548C8             @ 020549BC c1ffffeb
    pop      {r3, r4, r5, pc}         @ 020549C0 3880bde8

