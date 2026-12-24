@ FILE 087_display_020EFB80.s  addr=0x020EFB80-0x020F0C64  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_020EFB80  [arm]  addr=0x020EFB80 size=0x30  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_get_current, msg_free_slot, display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
display_020EFB80:
    .arm
    push     {r3, lr}                 @ 020EFB80 08402de9
    bl       task_get_current         @ 020EFB84 6d25feeb
    ldr      r1, [r0, #0x20]          @ 020EFB88 201090e5
    tst      r1, #4                   @ 020EFB8C 040011e3
    beq      loc_020EFB9C             @ 020EFB90 0100000a
    ldr      r0, [r0, #0x1c]          @ 020EFB94 1c0090e5
    bl       msg_free_slot            @ 020EFB98 1ed7feeb
loc_020EFB9C:
    bl       display_02083B54         @ 020EFB9C ec4ffeeb
    ldr      r0, [pc, #8]             @ 020EFBA0 08009fe5
    mov      r1, #0                   @ 020EFBA4 0010a0e3
    str      r1, [r0]                 @ 020EFBA8 001080e5
    pop      {r3, pc}                 @ 020EFBAC 0880bde8

@ ======================================================================
@ sub_020EFBB0  [thumb]  addr=0x020EFBB0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EFBB0:
    .thumb
    push     {r3, r4, r6, lr}         @ 020EFBB0 58b5
    lsls     r3, r4, #8               @ 020EFBB2 2302

@ ======================================================================
@ thunk_020EFBB4  [thumb]  addr=0x020EFBB4 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EFBB4:
    .thumb
    ands     r0, r1                   @ 020EFBB4 0840
    push.w   {r2, r4}                 @ 020EFBB6 2de91400
    b        loc_020EF6FC             @ 020EFBBA 9fe5
    .word    0xE5900000          @ 020EFBBC
    .word    0xE3500000          @ 020EFBC0
    .word    0x03A00000          @ 020EFBC4
    .word    0x08BD8008          @ 020EFBC8
    .word    0xEBFE2562          @ 020EFBCC
    .word    0xE8BD8008          @ 020EFBD0

@ ======================================================================
@ sub_020EFBD4  [thumb]  addr=0x020EFBD4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EFBD4:
    .thumb
    push     {r2, r3, r4, r6, lr}     @ 020EFBD4 5cb5
    lsls     r3, r4, #8               @ 020EFBD6 2302

@ ======================================================================
@ thunk_020EFBD8  [thumb]  addr=0x020EFBD8 size=0x9C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EFBD8:
    .thumb
    lsrs     r0, r7                   @ 020EFBD8 f840
    push.w   {r4, r7, ip, lr}         @ 020EFBDA 2de99050
    b        loc_020EF720             @ 020EFBDE 9fe5
    .word    0xE5950000          @ 020EFBE0
    .word    0xE3500000          @ 020EFBE4
    .word    0x13A00000          @ 020EFBE8
    .word    0x18BD80F8          @ 020EFBEC
    .word    0xE3A0000A          @ 020EFBF0
    .word    0xEBFE4FC4          @ 020EFBF4
    .word    0xE59F0078          @ 020EFBF8
    .word    0xE59F1078          @ 020EFBFC
    .word    0xE3A02C02          @ 020EFC00
    .word    0xEBFE250D          @ 020EFC04
    .word    0xE1A04000          @ 020EFC08
    .word    0xE5940014          @ 020EFC0C
    .word    0xE3A07001          @ 020EFC10
    .word    0xE3A06008          @ 020EFC14
    .word    0xE5850000          @ 020EFC18
    .word    0xE3A05000          @ 020EFC1C
    .word    0xE5845020          @ 020EFC20
    .word    0xE5845028          @ 020EFC24
    .word    0xE1A00007          @ 020EFC28
    .word    0xE1A01006          @ 020EFC2C
    .word    0xE5845024          @ 020EFC30
    .word    0xEBFED745          @ 020EFC34
    .word    0xE2461009          @ 020EFC38
    .word    0xE584001C          @ 020EFC3C
    .word    0xE1500001          @ 020EFC40
    .word    0x1A000008          @ 020EFC44
    .word    0xEBFED75E          @ 020EFC48
    .word    0xE1A01007          @ 020EFC4C
    .word    0xE1A02006          @ 020EFC50
    .word    0xE1A03005          @ 020EFC54
    .word    0xE584001C          @ 020EFC58
    .word    0xEBFED67D          @ 020EFC5C
    .word    0xE5940020          @ 020EFC60
    .word    0xE3800004          @ 020EFC64
    .word    0xE5840020          @ 020EFC68
    .word    0xE3A00001          @ 020EFC6C
    .word    0xE8BD80F8          @ 020EFC70

@ ======================================================================
@ sub_020EFC74  [thumb]  addr=0x020EFC74 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EFC74:
    .thumb
    push     {r2, r3, r4, r6, lr}     @ 020EFC74 5cb5
    lsls     r3, r4, #8               @ 020EFC76 2302
    ldc2l    p2, c0, [r8], {0xe}      @ 020EFC78 d8fc0e02
    lsls     r4, r1, #7               @ 020EFC7C cc01
    lsls     r7, r1, #8               @ 020EFC7E 0f02

@ ======================================================================
@ sub_020EFC80  [thumb]  addr=0x020EFC80 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EFC80:
    .thumb
    ands     r0, r1                   @ 020EFC80 0840
    .hword   0xE92D              @ 020EFC82
    .word    0xEBFFFFCA          @ 020EFC84
    .word    0xE3500000          @ 020EFC88
    .word    0x15900028          @ 020EFC8C
    .word    0x03E00000          @ 020EFC90
    .word    0xE8BD8008          @ 020EFC94

@ ======================================================================
@ sub_020EFC98  [arm]  addr=0x020EFC98 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EFBB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EFC98:
    .arm
    push     {r3, lr}                 @ 020EFC98 08402de9
    bl       thunk_020EFBB4           @ 020EFC9C c4ffffeb
    cmp      r0, #0                   @ 020EFCA0 000050e3
    moveq    r0, #0                   @ 020EFCA4 0000a003
    ldrne    r1, [r0, #0x20]          @ 020EFCA8 20109015
    orrne    r1, r1, #1               @ 020EFCAC 01108113
    strne    r1, [r0, #0x20]          @ 020EFCB0 20108015
    movne    r0, #1                   @ 020EFCB4 0100a013
    pop      {r3, pc}                 @ 020EFCB8 0880bde8

@ ======================================================================
@ sub_020EFCBC  [arm]  addr=0x020EFCBC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EFCBC:
    .arm
    ldr      r0, [pc, #0x10]          @ 020EFCBC 10009fe5
    ldr      r0, [r0]                 @ 020EFCC0 000090e5
    cmp      r0, #0                   @ 020EFCC4 000050e3
    moveq    r0, #1                   @ 020EFCC8 0100a003
    movne    r0, #0                   @ 020EFCCC 0000a013
    bx       lr                       @ 020EFCD0 1eff2fe1

@ ======================================================================
@ sub_020EFCD4  [thumb]  addr=0x020EFCD4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EFCD4:
    .thumb
    push     {r2, r3, r4, r6, lr}     @ 020EFCD4 5cb5
    lsls     r3, r4, #8               @ 020EFCD6 2302

@ ======================================================================
@ sub_020EFCD8  [thumb]  addr=0x020EFCD8 size=0x4F4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EFCD8:
    .thumb
    mvns     r0, r7                   @ 020EFCD8 f843
    .hword   0xE92D              @ 020EFCDA
    .word    0xE24DD010          @ 020EFCDC
    .word    0xE3A05001          @ 020EFCE0
    .word    0xE3A04000          @ 020EFCE4
    .word    0xE3A08003          @ 020EFCE8
    .word    0xEBFE2513          @ 020EFCEC
    .word    0xE59F14B8          @ 020EFCF0
    .word    0xE1A07000          @ 020EFCF4
    .word    0xE5912004          @ 020EFCF8
    .word    0xE5911000          @ 020EFCFC
    .word    0xE58D200C          @ 020EFD00
    .word    0xE58D1008          @ 020EFD04
    .word    0xE5971024          @ 020EFD08
    .word    0xE59F64A0          @ 020EFD0C
    .word    0xE28D9008          @ 020EFD10
    .word    0xE1510006          @ 020EFD14
    .word    0xCA00001C          @ 020EFD18
    .word    0xAA00009C          @ 020EFD1C
    .word    0xE3510E4B          @ 020EFD20
    .word    0xCA00000C          @ 020EFD24
    .word    0xAA000061          @ 020EFD28
    .word    0xE3510FFA          @ 020EFD2C
    .word    0xCA000004          @ 020EFD30
    .word    0xAA000041          @ 020EFD34
    .word    0xE3510000          @ 020EFD38
    .word    0x0A000039          @ 020EFD3C
    .word    0xE28DD010          @ 020EFD40
    .word    0xE8BD83F8          @ 020EFD44
loc_020EFD48:
    lsls     r0, r5, #0x11            @ 020EFD48 6804
    b        loc_020EF88C             @ 020EFD4A 9fe5
    .word    0xE1510000          @ 020EFD4C
    .word    0x0A000049          @ 020EFD50
    .word    0xE28DD010          @ 020EFD54
    .word    0xE8BD83F8          @ 020EFD58
    .word    0xE3510E7D          @ 020EFD5C
    .word    0xCA000005          @ 020EFD60
    .word    0xAA000071          @ 020EFD64
    .word    0xE59F044C          @ 020EFD68
loc_020EFD6C:
    movs     r0, r0                   @ 020EFD6C 0000
    b        loc_020F0014             @ 020EFD6E 51e1
    .word    0x0A00005A          @ 020EFD70
    .word    0xE28DD010          @ 020EFD74
    .word    0xE8BD83F8          @ 020EFD78
    .word    0xE2460FE1          @ 020EFD7C
    .word    0xE1510000          @ 020EFD80
    .word    0x0A000078          @ 020EFD84
    .word    0xE28DD010          @ 020EFD88
    .word    0xE8BD83F8          @ 020EFD8C
    .word    0xE3510EFA          @ 020EFD90
    .word    0xCA00000D          @ 020EFD94
    .word    0xAA0000BD          @ 020EFD98
    .word    0xE3510D32          @ 020EFD9C
    .word    0xCA000005          @ 020EFDA0
    .word    0xAA000098          @ 020EFDA4
    .word    0xE2860064          @ 020EFDA8
    .word    0xE1510000          @ 020EFDAC
    .word    0x0A000087          @ 020EFDB0
    .word    0xE28DD010          @ 020EFDB4
    .word    0xE8BD83F8          @ 020EFDB8
    .word    0xE2860F4B          @ 020EFDBC
    .word    0xE1510000          @ 020EFDC0
    .hword   0x009B              @ 020EFDC4
loc_020EFDC6:
    lsrs     r0, r0, #8               @ 020EFDC6 000a
    beq      loc_020EFDEC             @ 020EFDC8 10d0
    b        loc_020F02E8             @ 020EFDCA 8de2
    .word    0xE8BD83F8          @ 020EFDCC
    .word    0xE2862E4B          @ 020EFDD0
    .word    0xE1510002          @ 020EFDD4
    .word    0xCA000007          @ 020EFDD8
    .word    0xE1A00002          @ 020EFDDC
    .word    0xE1510000          @ 020EFDE0
    .word    0xAA0000CA          @ 020EFDE4
    .word    0xE59F43D0          @ 020EFDE8
loc_020EFDEC:
    movs     r4, r0                   @ 020EFDEC 0400
    b        loc_020F0094             @ 020EFDEE 51e1
    .word    0x0A0000B9          @ 020EFDF0
    .word    0xE28DD010          @ 020EFDF4
    .word    0xE8BD83F8          @ 020EFDF8
    .word    0xE59F23C0          @ 020EFDFC
    .hword   0x0002              @ 020EFE00
loc_020EFE02:
    b        loc_020F00A8             @ 020EFE02 51e1
    .word    0xCA000002          @ 020EFE04
    .word    0x0A0000CC          @ 020EFE08
    .word    0xE28DD010          @ 020EFE0C
    .word    0xE8BD83F8          @ 020EFE10
    .word    0xE59F23AC          @ 020EFE14
    .word    0xE1510002          @ 020EFE18
    .word    0x0A0000DB          @ 020EFE1C
    .word    0xE28DD010          @ 020EFE20
    .word    0xE8BD83F8          @ 020EFE24
    .word    0xE2870030          @ 020EFE28
    .word    0xEB0062A2          @ 020EFE2C
    .word    0xE3A00FFA          @ 020EFE30
    .word    0xE28DD010          @ 020EFE34
    .word    0xE5870024          @ 020EFE38
    .word    0xE8BD83F8          @ 020EFE3C
    .word    0xE597001C          @ 020EFE40
    .word    0xE2871030          @ 020EFE44
    .word    0xEB0062A3          @ 020EFE48
    .word    0xE1A00009          @ 020EFE4C
    .word    0xE1A01009          @ 020EFE50
    .word    0xEB00038F          @ 020EFE54
    .word    0xE1A01004          @ 020EFE58
    .word    0xE1A02001          @ 020EFE5C
    .word    0xE2413001          @ 020EFE60
    .word    0xE1A00008          @ 020EFE64
    .word    0xEBFE265F          @ 020EFE68
    .word    0xE59F0344          @ 020EFE6C
    .word    0xE28DD010          @ 020EFE70
    .word    0xE5870024          @ 020EFE74
    .word    0xE8BD83F8          @ 020EFE78
    .word    0xEB0062B0          @ 020EFE7C
    .word    0xE3500000          @ 020EFE80
    .word    0x028DD010          @ 020EFE84
    .word    0xE587002C          @ 020EFE88
    .word    0x08BD83F8          @ 020EFE8C
    .word    0xE1A02004          @ 020EFE90
    .word    0xE2423001          @ 020EFE94
    .word    0xE1A00008          @ 020EFE98
    .word    0xE1A01005          @ 020EFE9C
    .word    0xEBFE2651          @ 020EFEA0
    .word    0xE3A00E4B          @ 020EFEA4
    .word    0xE28DD010          @ 020EFEA8
    .word    0xE5870024          @ 020EFEAC
    .word    0xE8BD83F8          @ 020EFEB0
    .word    0xE1A00008          @ 020EFEB4
    .word    0xEBFE2698          @ 020EFEB8
    .word    0xE3500000          @ 020EFEBC
    .word    0x028DD010          @ 020EFEC0
    .word    0x08BD83F8          @ 020EFEC4
    .word    0xEB0062A3          @ 020EFEC8
    .word    0xEB00039F          @ 020EFECC
    .word    0xE59F02E4          @ 020EFED0
    .word    0xE28DD010          @ 020EFED4
    .word    0xE5870024          @ 020EFED8
    .word    0xE8BD83F8          @ 020EFEDC
    .word    0xEB0062A6          @ 020EFEE0
    .word    0xE3500000          @ 020EFEE4
    .word    0x028DD010          @ 020EFEE8
    .word    0x08BD83F8          @ 020EFEEC
    .word    0xE597002C          @ 020EFEF0
    .word    0xE3500002          @ 020EFEF4
    .word    0x03A00E7D          @ 020EFEF8
    .word    0x028DD010          @ 020EFEFC
    .word    0x05870024          @ 020EFF00
    .word    0x08BD83F8          @ 020EFF04
    .word    0xE3500003          @ 020EFF08
    .word    0x159F02B4          @ 020EFF0C
    .word    0x128DD010          @ 020EFF10
    .word    0x15870024          @ 020EFF14
    .word    0x18BD83F8          @ 020EFF18
    .word    0xE2870040          @ 020EFF1C
    .word    0xEB006836          @ 020EFF20
    .word    0xE28DD010          @ 020EFF24
    .word    0xE5876024          @ 020EFF28
    .word    0xE8BD83F8          @ 020EFF2C
    .word    0xEBFE4F07          @ 020EFF30
    .word    0xE58D5000          @ 020EFF34
    .word    0xE5970030          @ 020EFF38
    .word    0xEB00739B          @ 020EFF3C
    .word    0xE59D1000          @ 020EFF40
    .word    0xE1CD00B4          @ 020EFF44
    .word    0xE3811010          @ 020EFF48
    .word    0xE28D0000          @ 020EFF4C
    .word    0xE58D1000          @ 020EFF50
    .word    0xE1CD80B6          @ 020EFF54
    .word    0xEBFFCA3F          @ 020EFF58
    .word    0xE2460FE1          @ 020EFF5C
    .word    0xE28DD010          @ 020EFF60
    .word    0xE5870024          @ 020EFF64
    .word    0xE8BD83F8          @ 020EFF68
    .word    0xEBFFCB4F          @ 020EFF6C
    .word    0xE3500000          @ 020EFF70
    .word    0x028DD010          @ 020EFF74
    .word    0x08BD83F8          @ 020EFF78
    .word    0xE3A0000A          @ 020EFF7C
    .word    0xEBFE4EE1          @ 020EFF80
    .word    0xE3A00FFA          @ 020EFF84
    .word    0xE28DD010          @ 020EFF88
    .word    0xE5870024          @ 020EFF8C
    .word    0xE8BD83F8          @ 020EFF90
    .word    0xE597001C          @ 020EFF94
    .word    0xE2871040          @ 020EFF98
    .word    0xE1A02005          @ 020EFF9C
    .word    0xEB00681D          @ 020EFFA0
    .word    0xE1A00009          @ 020EFFA4
    .word    0xE1A01009          @ 020EFFA8
    .word    0xEB000339          @ 020EFFAC
    .word    0xE1A01004          @ 020EFFB0
    .word    0xE1A02001          @ 020EFFB4
    .word    0xE2413001          @ 020EFFB8
    .word    0xE1A00008          @ 020EFFBC
    .word    0xEBFE2609          @ 020EFFC0
    .word    0xE2860064          @ 020EFFC4
    .word    0xE28DD010          @ 020EFFC8
    .word    0xE5870024          @ 020EFFCC
    .word    0xE8BD83F8          @ 020EFFD0
    .word    0xEB006832          @ 020EFFD4
    .word    0xE3500000          @ 020EFFD8
    .word    0x028DD010          @ 020EFFDC
    .word    0xE587002C          @ 020EFFE0
    .word    0x08BD83F8          @ 020EFFE4
    .word    0xE1A02004          @ 020EFFE8
    .word    0xE2423001          @ 020EFFEC
    .word    0xE1A00008          @ 020EFFF0
    .word    0xE1A01005          @ 020EFFF4
    .word    0xEBFE25FB          @ 020EFFF8
    .word    0xE3A00D32          @ 020EFFFC
    .word    0xE28DD010          @ 020F0000
    .word    0xE5870024          @ 020F0004
    .word    0xE8BD83F8          @ 020F0008
    .word    0xE1A00008          @ 020F000C
    .word    0xEBFE2642          @ 020F0010
loc_020F0014:
    movs     r0, r0                   @ 020F0014 0000
    b        loc_020F06BA             @ 020F0016 50e3
    .word    0x028DD010          @ 020F0018
    .word    0x08BD83F8          @ 020F001C
    .word    0xEB006825          @ 020F0020
    .word    0xEB000349          @ 020F0024
    .word    0xE2860F4B          @ 020F0028
    .word    0xE28DD010          @ 020F002C
    .word    0xE5870024          @ 020F0030
    .word    0xE8BD83F8          @ 020F0034
    .word    0xEB006828          @ 020F0038
    .word    0xE3500000          @ 020F003C
    .word    0x028DD010          @ 020F0040
    .word    0x08BD83F8          @ 020F0044
    .word    0xE597002C          @ 020F0048
    .word    0xE3500001          @ 020F004C
    .word    0x03A00FFA          @ 020F0050
    .word    0x028DD010          @ 020F0054
    .word    0x05870024          @ 020F0058
    .word    0x08BD83F8          @ 020F005C
    .word    0xE3500002          @ 020F0060
    .word    0x13A00E7D          @ 020F0064
    .word    0x128DD010          @ 020F0068
    .word    0x15870024          @ 020F006C
    .word    0x18BD83F8          @ 020F0070
    .word    0xE5971040          @ 020F0074
    .word    0xE2870050          @ 020F0078
    .word    0xEB005B1F          @ 020F007C
    .word    0xEBFE700D          @ 020F0080
    .word    0xE3A00EFA          @ 020F0084
    .word    0xE28DD010          @ 020F0088
    .word    0xE5870024          @ 020F008C
    .word    0xE8BD83F8          @ 020F0090
loc_020F0094:
    ldr      r6, [pc, #0x2b8]         @ 020F0094 ae4e
    .hword   0xEBFE              @ 020F0096
    .word    0xE3A00005          @ 020F0098
    .word    0xEBFE4E9A          @ 020F009C
    .word    0xE597001C          @ 020F00A0
    .word    0xE5972030          @ 020F00A4
loc_020F00A8:
    asrs     r0, r2, #1               @ 020F00A8 5010
    b        loc_020F05BC             @ 020F00AA 87e2
    .word    0xEB005B1E          @ 020F00AC
    .word    0xE3A0002B          @ 020F00B0
    .word    0xEBFE6FC9          @ 020F00B4
    .word    0xE1A01004          @ 020F00B8
    .word    0xE1A00008          @ 020F00BC
    .word    0xE1A02001          @ 020F00C0
    .word    0xE2413001          @ 020F00C4
    .word    0xEBFE25C7          @ 020F00C8
    .word    0xE59F00EC          @ 020F00CC
    .word    0xE28DD010          @ 020F00D0
    .word    0xE5870024          @ 020F00D4
    .word    0xE8BD83F8          @ 020F00D8
    .word    0xEB005B38          @ 020F00DC
    .word    0xE3500000          @ 020F00E0
    .word    0x028DD010          @ 020F00E4
    .word    0xE587002C          @ 020F00E8
    .word    0x08BD83F8          @ 020F00EC
    .word    0xE3A02000          @ 020F00F0
    .word    0xE2423001          @ 020F00F4
    .word    0xE1A00008          @ 020F00F8
    .word    0xE1A01005          @ 020F00FC
    .word    0xEBFE25B9          @ 020F0100
    .word    0xE2840064          @ 020F0104
    .word    0xE28DD010          @ 020F0108
    .word    0xE5870024          @ 020F010C
    .word    0xE8BD83F8          @ 020F0110
    .word    0xE1A00008          @ 020F0114
    .word    0xEBFE2600          @ 020F0118
    .word    0xE3500000          @ 020F011C
    .word    0x028DD010          @ 020F0120
    .word    0x08BD83F8          @ 020F0124
    .word    0xEB005B2B          @ 020F0128
    .word    0xEBFE6FE2          @ 020F012C
    .word    0xE59F008C          @ 020F0130
    .word    0xE28DD010          @ 020F0134
    .word    0xE5870024          @ 020F0138
    .word    0xE8BD83F8          @ 020F013C
    .word    0xEB005B2E          @ 020F0140
    .word    0xE3500000          @ 020F0144
    .word    0x028DD010          @ 020F0148
    .word    0x08BD83F8          @ 020F014C
    .word    0xEBFE4E7F          @ 020F0150
    .word    0xE3A0000A          @ 020F0154
    .word    0xEBFE4E6B          @ 020F0158
    .word    0xE1A00004          @ 020F015C
    .word    0xEBFE6F9E          @ 020F0160
    .word    0xE597002C          @ 020F0164
    .word    0xE3500001          @ 020F0168
    .word    0x028DD010          @ 020F016C
    .word    0x05876024          @ 020F0170
    .word    0x08BD83F8          @ 020F0174
    .word    0xE3500002          @ 020F0178
    .word    0x05874024          @ 020F017C
    .word    0x13A00FFA          @ 020F0180
    .word    0xE28DD010          @ 020F0184
    .word    0x15870024          @ 020F0188
    .word    0xE8BD83F8          @ 020F018C
    .word    0xE5875028          @ 020F0190
    .word    0xE5971020          @ 020F0194
    .word    0xE3110001          @ 020F0198
    .word    0x028DD010          @ 020F019C
loc_020F01A0:
    strh     r0, [r7, #0x1e]          @ 020F01A0 f883
    lsrs     r5, r7, #2               @ 020F01A2 bd08
    movs     r3, #0xdb                @ 020F01A4 db23
    .hword   0xEBFE              @ 020F01A6
    .word    0xE28DD010          @ 020F01A8
    .word    0xE8BD83F8          @ 020F01AC
    .word    0x02144A50          @ 020F01B0
    .word    0x00000BB8          @ 020F01B4
    .word    0x0000044C          @ 020F01B8
    .word    0x00000514          @ 020F01BC
    .word    0x00001004          @ 020F01C0
loc_020F01C4:
    asrs     r4, r1, #3               @ 020F01C4 cc10
    movs     r0, r0                   @ 020F01C6 0000
loc_020F01C8:
    movs     r3, #0x28                @ 020F01C8 2823
    movs     r0, r0                   @ 020F01CA 0000

@ ======================================================================
@ sub_020F01CC  [thumb]  addr=0x020F01CC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F01CC:
    .thumb
    ands     r0, r1                   @ 020F01CC 0840
    .hword   0xE92D              @ 020F01CE
    .word    0xEBFE23DA          @ 020F01D0
    .word    0xE5901020          @ 020F01D4
    .word    0xE3110004          @ 020F01D8
    .word    0x0A000001          @ 020F01DC
    .word    0xE590001C          @ 020F01E0
    .word    0xEBFED58B          @ 020F01E4
    .word    0xEBFE4E59          @ 020F01E8
    .word    0xE59F0008          @ 020F01EC
    .word    0xE3A01000          @ 020F01F0
    .word    0xE5801000          @ 020F01F4
    .word    0xE8BD8008          @ 020F01F8

@ ======================================================================
@ sub_020F01FC  [thumb]  addr=0x020F01FC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F01FC:
    .thumb
    push     {r2, r3, r4, r6, lr}     @ 020F01FC 5cb5
    lsls     r3, r4, #8               @ 020F01FE 2302

@ ======================================================================
@ thunk_020F0200  [thumb]  addr=0x020F0200 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F0200:
    .thumb
    ands     r0, r1                   @ 020F0200 0840
    push.w   {r2, r4}                 @ 020F0202 2de91400
    b        loc_020EFD48             @ 020F0206 9fe5
    .word    0xE5900000          @ 020F0208
    .word    0xE3500000          @ 020F020C
    .word    0x03A00000          @ 020F0210
    .word    0x08BD8008          @ 020F0214
    .word    0xEBFE23CF          @ 020F0218
    .word    0xE8BD8008          @ 020F021C

@ ======================================================================
@ sub_020F0220  [thumb]  addr=0x020F0220 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0220:
    .thumb
    push     {r5, r6, lr}             @ 020F0220 60b5
    lsls     r3, r4, #8               @ 020F0222 2302

@ ======================================================================
@ sub_020F0224  [thumb]  addr=0x020F0224 size=0xB8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F0224:
    .thumb
    lsrs     r0, r7                   @ 020F0224 f840
    push.w   {r5, r7, ip, lr}         @ 020F0226 2de9a050
    b        loc_020EFD6C             @ 020F022A 9fe5
    .word    0xE5950000          @ 020F022C
    .word    0xE3500000          @ 020F0230
    .word    0x13A00000          @ 020F0234
    .word    0x18BD80F8          @ 020F0238
    .word    0xE3A0000A          @ 020F023C
    .word    0xEBFE4E31          @ 020F0240
    .word    0xE59F0088          @ 020F0244
    .word    0xE59F1088          @ 020F0248
    .word    0xE3A02C02          @ 020F024C
    .word    0xEBFE237A          @ 020F0250
    .word    0xE1A04000          @ 020F0254
    .word    0xE5940014          @ 020F0258
    .word    0xE3A07000          @ 020F025C
    .word    0xE5850000          @ 020F0260
    .word    0xE5847020          @ 020F0264
    .word    0xE5847024          @ 020F0268
    .word    0xE2470001          @ 020F026C
    .word    0xE5840028          @ 020F0270
    .word    0xE2840030          @ 020F0274
    .word    0xE584702C          @ 020F0278
    .word    0xEB00545E          @ 020F027C
    .word    0xE3A06001          @ 020F0280
    .word    0xE3A05008          @ 020F0284
    .word    0xE1A00006          @ 020F0288
    .word    0xE1A01005          @ 020F028C
    .word    0xEBFED5AE          @ 020F0290
    .word    0xE2451009          @ 020F0294
    .word    0xE584001C          @ 020F0298
    .word    0xE1500001          @ 020F029C
    .word    0x1A000008          @ 020F02A0
    .word    0xEBFED5C7          @ 020F02A4
    .word    0xE1A01006          @ 020F02A8
    .word    0xE1A02005          @ 020F02AC
    .word    0xE1A03007          @ 020F02B0
    .word    0xE584001C          @ 020F02B4
    .word    0xEBFED4E6          @ 020F02B8
    .word    0xE5940020          @ 020F02BC
    .word    0xE3800004          @ 020F02C0
    .word    0xE5840020          @ 020F02C4
    .word    0xE3A00001          @ 020F02C8
loc_020F02CC:
    strh     r0, [r7, #6]             @ 020F02CC f880
    pop.w    {r5, r6, r8, sl, ip, sp, pc} @ 020F02CE bde860b5
    lsls     r3, r4, #8               @ 020F02D2 2302
    lsls     r4, r6, #0xc             @ 020F02D4 3403
    lsls     r7, r1, #8               @ 020F02D6 0f02
    lsls     r4, r4, #0x18            @ 020F02D8 2406
    lsls     r7, r1, #8               @ 020F02DA 0f02

@ ======================================================================
@ sub_020F02DC  [thumb]  addr=0x020F02DC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F0200
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F02DC:
    .thumb
    ands     r0, r1                   @ 020F02DC 0840
    .hword   0xE92D              @ 020F02DE
    .word    0xEBFFFFC6          @ 020F02E0
    .word    0xE3500000          @ 020F02E4
loc_020F02E8:
    movs     r4, r4                   @ 020F02E8 2400
    asrs     r0, r2, #0x16            @ 020F02EA 9015
    movs     r0, r0                   @ 020F02EC 0000
    lsls     r0, r4, #0xf             @ 020F02EE e003
    strh     r0, [r1]                 @ 020F02F0 0880
    pop.w    {r3, lr}                 @ 020F02F2 bde80840
    .byte    0x2D                @ 020F02F6
    .byte    0xE9                @ 020F02F7
    .arm
    bl       thunk_020F0200           @ 020F02F8 c0ffffeb
    cmp      r0, #0                   @ 020F02FC 000050e3
    moveq    r0, #0                   @ 020F0300 0000a003
    ldrne    r1, [r0, #0x20]          @ 020F0304 20109015
    orrne    r1, r1, #1               @ 020F0308 01108113
    strne    r1, [r0, #0x20]          @ 020F030C 20108015
    movne    r0, #1                   @ 020F0310 0100a013
    pop      {r3, pc}                 @ 020F0314 0880bde8

@ ======================================================================
@ sub_020F0318  [arm]  addr=0x020F0318 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F0318:
    .arm
    ldr      r0, [pc, #0x10]          @ 020F0318 10009fe5
    ldr      r0, [r0]                 @ 020F031C 000090e5
    cmp      r0, #0                   @ 020F0320 000050e3
    moveq    r0, #1                   @ 020F0324 0100a003
    movne    r0, #0                   @ 020F0328 0000a013
    bx       lr                       @ 020F032C 1eff2fe1

@ ======================================================================
@ sub_020F0330  [thumb]  addr=0x020F0330 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0330:
    .thumb
    push     {r5, r6, lr}             @ 020F0330 60b5
    lsls     r3, r4, #8               @ 020F0332 2302

@ ======================================================================
@ sub_020F0334  [thumb]  addr=0x020F0334 size=0x2F0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0334:
    .thumb
    lsrs     r0, r7                   @ 020F0334 f840
    .hword   0xE92D              @ 020F0336
    .word    0xE24DD010          @ 020F0338
    .word    0xEBFE237F          @ 020F033C
    .word    0xE59F12CC          @ 020F0340
    .word    0xE1A05000          @ 020F0344
    .word    0xE5910004          @ 020F0348
    .word    0xE5911000          @ 020F034C
    .word    0xE58D000C          @ 020F0350
    .word    0xE58D1008          @ 020F0354
    .word    0xE3A06000          @ 020F0358
    .word    0xE3A04004          @ 020F035C
    .word    0xE595302C          @ 020F0360
    .word    0xE59F22AC          @ 020F0364
    .word    0xE1A00006          @ 020F0368
    .word    0xE1A01004          @ 020F036C
    .word    0xE28D7008          @ 020F0370
    .word    0xEBFE2C24          @ 020F0374
    .word    0xE595102C          @ 020F0378
    .word    0xE3510FFA          @ 020F037C
    .word    0xCA000010          @ 020F0380
    .word    0xAA000065          @ 020F0384
    .word    0xE3510064          @ 020F0388
    .word    0xCA000004          @ 020F038C
    .word    0xAA00002E          @ 020F0390
    .word    0xE3510000          @ 020F0394
    .word    0x0A00001D          @ 020F0398
    .word    0xE28DD010          @ 020F039C
    .word    0xE8BD80F8          @ 020F03A0
    .word    0xE35100C8          @ 020F03A4
    .word    0xCA000002          @ 020F03A8
    .word    0x0A000035          @ 020F03AC
    .word    0xE28DD010          @ 020F03B0
    .word    0xE8BD80F8          @ 020F03B4
    .word    0xE3510F4B          @ 020F03B8
    .word    0x0A00003C          @ 020F03BC
    .word    0xE28DD010          @ 020F03C0
    .word    0xE8BD80F8          @ 020F03C4
    .word    0xE3510E7D          @ 020F03C8
    .word    0xCA000005          @ 020F03CC
    .word    0xAA00006D          @ 020F03D0
    .word    0xE2640E45          @ 020F03D4
    .word    0xE1510000          @ 020F03D8
    .word    0x0A00005C          @ 020F03DC
    .word    0xE28DD010          @ 020F03E0
    .word    0xE8BD80F8          @ 020F03E4
    .word    0xE2840E83          @ 020F03E8
    .word    0xE1510000          @ 020F03EC
    .word    0xCA000002          @ 020F03F0
    .word    0x0A000073          @ 020F03F4
    .word    0xE28DD010          @ 020F03F8
    .word    0xE8BD80F8          @ 020F03FC
    .word    0xE59F0214          @ 020F0400
    .word    0xE1510000          @ 020F0404
    .word    0x0A000077          @ 020F0408
    .word    0xE28DD010          @ 020F040C
    .word    0xE8BD80F8          @ 020F0410
    .word    0xE595001C          @ 020F0414
    .word    0xE2851030          @ 020F0418
    .word    0xEB0053FE          @ 020F041C
    .word    0xE1A00007          @ 020F0420
    .word    0xE1A01007          @ 020F0424
    .word    0xEB00021A          @ 020F0428
    .word    0xE3A00003          @ 020F042C
    .word    0xE1A01006          @ 020F0430
    .word    0xE1A02006          @ 020F0434
    .word    0xE2403004          @ 020F0438
    .word    0xEBFE24EA          @ 020F043C
    .word    0xE3A00064          @ 020F0440
    .word    0xE28DD010          @ 020F0444
    .word    0xE585002C          @ 020F0448
    .word    0xE8BD80F8          @ 020F044C
    .word    0xEB00540B          @ 020F0450
    .word    0xE3500000          @ 020F0454
    .word    0x028DD010          @ 020F0458
    .word    0xE5850028          @ 020F045C
    .word    0x08BD80F8          @ 020F0460
    .word    0xE3A01001          @ 020F0464
    .word    0xE1A02006          @ 020F0468
    .word    0xE2413002          @ 020F046C
    .word    0xE3A00003          @ 020F0470
    .word    0xEBFE24DC          @ 020F0474
    .word    0xE3A000C8          @ 020F0478
    .word    0xE28DD010          @ 020F047C
    .word    0xE585002C          @ 020F0480
    .word    0xE8BD80F8          @ 020F0484
    .word    0xE3A00003          @ 020F0488
    .word    0xEBFE2523          @ 020F048C
    .word    0xE3500000          @ 020F0490
    .word    0x028DD010          @ 020F0494
    .word    0x08BD80F8          @ 020F0498
    .word    0xEB0053FE          @ 020F049C
    .word    0xEB00022A          @ 020F04A0
    .word    0xE3A00F4B          @ 020F04A4
    .word    0xE28DD010          @ 020F04A8
    .word    0xE585002C          @ 020F04AC
    .word    0xE8BD80F8          @ 020F04B0
    .word    0xEB005401          @ 020F04B4
    .word    0xE3500000          @ 020F04B8
    .word    0x028DD010          @ 020F04BC
    .word    0x08BD80F8          @ 020F04C0
    .word    0xE5950028          @ 020F04C4
    .word    0xE3500001          @ 020F04C8
    .word    0x059F0148          @ 020F04CC
    .word    0x028DD010          @ 020F04D0
    .word    0x0585002C          @ 020F04D4
    .word    0x08BD80F8          @ 020F04D8
    .word    0xE3500003          @ 020F04DC
    .word    0x03A00FFA          @ 020F04E0
    .word    0x028DD010          @ 020F04E4
    .word    0x0585002C          @ 020F04E8
    .word    0x08BD80F8          @ 020F04EC
    .word    0xE3500004          @ 020F04F0
    .word    0x03A00FFA          @ 020F04F4
    .word    0x028DD010          @ 020F04F8
    .word    0x0585002C          @ 020F04FC
    .word    0x08BD80F8          @ 020F0500
    .word    0xE3500002          @ 020F0504
    .word    0x03A00E7D          @ 020F0508
    .word    0x0585002C          @ 020F050C
    .word    0x159F0104          @ 020F0510
    .word    0xE28DD010          @ 020F0514
    .word    0x1585002C          @ 020F0518
    .word    0xE8BD80F8          @ 020F051C
    .word    0xEBFE6EE5          @ 020F0520
    .word    0xEBFFF0A7          @ 020F0524
    .word    0xEBFE4D89          @ 020F0528
    .word    0xE5950028          @ 020F052C
    .word    0xE3500004          @ 020F0530
    .word    0x03A06601          @ 020F0534
    .word    0xE5950030          @ 020F0538
    .word    0xE1A01006          @ 020F053C
    .word    0xEB059582          @ 020F0540
    .word    0xE59F00D4          @ 020F0544
    .word    0xE28DD010          @ 020F0548
    .word    0xE585002C          @ 020F054C
    .word    0xE8BD80F8          @ 020F0550
    .word    0xEB059BC9          @ 020F0554
    .word    0xE3500000          @ 020F0558
    .word    0x028DD010          @ 020F055C
    .word    0x08BD80F8          @ 020F0560
    .word    0xE3A0000A          @ 020F0564
    .word    0xEBFE4D67          @ 020F0568
    .word    0xEBFFF07B          @ 020F056C
    .word    0xE2850030          @ 020F0570
    .word    0xEB0053A0          @ 020F0574
    .word    0xE1A00006          @ 020F0578
    .word    0xEBFE6E97          @ 020F057C
    .word    0xE28DD010          @ 020F0580
    .word    0xE585602C          @ 020F0584
    .word    0xE8BD80F8          @ 020F0588
    .word    0xEBFE4D70          @ 020F058C
    .word    0xE3A0000F          @ 020F0590
    .word    0xE58D0000          @ 020F0594
    .word    0xE5953030          @ 020F0598
    .word    0xE3802010          @ 020F059C
    .word    0xE3A01002          @ 020F05A0
    .word    0xE28D0000          @ 020F05A4
    .word    0xE1CD30B4          @ 020F05A8
    .word    0xE58D2000          @ 020F05AC
    .word    0xE1CD10B6          @ 020F05B0
    .word    0xEBFFC8A8          @ 020F05B4
    .word    0xE2840E83          @ 020F05B8
loc_020F05BC:
    beq      loc_020F05E0             @ 020F05BC 10d0
    b        loc_020F0ADC             @ 020F05BE 8de2
    .word    0xE585002C          @ 020F05C0
    .word    0xE8BD80F8          @ 020F05C4
    .word    0xEBFFC9B8          @ 020F05C8
    .word    0xE3500000          @ 020F05CC
    .word    0x028DD010          @ 020F05D0
    .word    0x08BD80F8          @ 020F05D4
    .word    0xE3A0000A          @ 020F05D8
    .word    0xEBFE4D4A          @ 020F05DC
loc_020F05E0:
    beq      loc_020F0604             @ 020F05E0 10d0
    b        loc_020F0B00             @ 020F05E2 8de2
    .word    0xE585602C          @ 020F05E4
    .word    0xE8BD80F8          @ 020F05E8
    .word    0xE3A00001          @ 020F05EC
    .word    0xE5850024          @ 020F05F0
    .word    0xE5950020          @ 020F05F4
    .word    0xE3100001          @ 020F05F8
    .word    0x028DD010          @ 020F05FC
    .word    0x08BD80F8          @ 020F0600
loc_020F0604:
    movs     r5, r0                   @ 020F0604 0500
    b        loc_020F094A             @ 020F0606 a0e1
    .word    0xEBFE22C2          @ 020F0608
    .word    0xE28DD010          @ 020F060C
    .word    0xE8BD80F8          @ 020F0610
    .word    0x02144A58          @ 020F0614
    .word    0x0215B060          @ 020F0618 | ptr to string "RepairStep=%d"
    .word    0x00002328          @ 020F061C
    .word    0x0000044C          @ 020F0620

@ ======================================================================
@ display_020F0624  [arm]  addr=0x020F0624 size=0x30  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_get_current, msg_free_slot, display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
display_020F0624:
    .arm
    push     {r3, lr}                 @ 020F0624 08402de9
    bl       task_get_current         @ 020F0628 c422feeb
    ldr      r1, [r0, #0x20]          @ 020F062C 201090e5
    tst      r1, #4                   @ 020F0630 040011e3
    beq      loc_020F0640             @ 020F0634 0100000a
    ldr      r0, [r0, #0x1c]          @ 020F0638 1c0090e5
    bl       msg_free_slot            @ 020F063C 75d4feeb
loc_020F0640:
    bl       display_02083B54         @ 020F0640 434dfeeb
    ldr      r0, [pc, #8]             @ 020F0644 08009fe5
    mov      r1, #0                   @ 020F0648 0010a0e3
    str      r1, [r0]                 @ 020F064C 001080e5
    pop      {r3, pc}                 @ 020F0650 0880bde8

@ ======================================================================
@ sub_020F0654  [thumb]  addr=0x020F0654 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0654:
    .thumb
    push     {r5, r6, lr}             @ 020F0654 60b5
    lsls     r3, r4, #8               @ 020F0656 2302

@ ======================================================================
@ thunk_020F0658  [thumb]  addr=0x020F0658 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F0658:
    .thumb
    ands     r0, r1                   @ 020F0658 0840
    push.w   {r2, r4}                 @ 020F065A 2de91400
    b        loc_020F01A0             @ 020F065E 9fe5
    .word    0xE5900000          @ 020F0660
    .word    0xE3500000          @ 020F0664
    .word    0x03A00000          @ 020F0668
    .word    0x08BD8008          @ 020F066C
    .word    0xEBFE22B9          @ 020F0670
    .word    0xE8BD8008          @ 020F0674

@ ======================================================================
@ sub_020F0678  [thumb]  addr=0x020F0678 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0678:
    .thumb
    push     {r2, r5, r6, lr}         @ 020F0678 64b5
    lsls     r3, r4, #8               @ 020F067A 2302

@ ======================================================================
@ sub_020F067C  [thumb]  addr=0x020F067C size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F067C:
    .thumb
    lsrs     r0, r7                   @ 020F067C f840
    push.w   {r3, r4, r7, ip, lr}     @ 020F067E 2de99850
    b        loc_020F01C4             @ 020F0682 9fe5
    .word    0xE5950000          @ 020F0684
    .word    0xE3500000          @ 020F0688
    .word    0x13A00000          @ 020F068C
    .word    0x18BD80F8          @ 020F0690
    .word    0xE3A0000A          @ 020F0694
    .word    0xEBFE4D1B          @ 020F0698
    .word    0xE59F0080          @ 020F069C
    .word    0xE59F1080          @ 020F06A0
    .word    0xE3A02C02          @ 020F06A4
    .word    0xEBFE2264          @ 020F06A8
    .word    0xE1A04000          @ 020F06AC
    .word    0xE5940014          @ 020F06B0
    .word    0xE3A07000          @ 020F06B4
    .hword   0x0000              @ 020F06B8
loc_020F06BA:
    b        loc_020F01C8             @ 020F06BA 85e5
    .word    0xE5847020          @ 020F06BC
    .word    0xE5847024          @ 020F06C0
    .word    0xE2840030          @ 020F06C4
    .word    0xE5847028          @ 020F06C8
    .word    0xEB00664B          @ 020F06CC
    .word    0xE3A06001          @ 020F06D0
    .word    0xE3A05008          @ 020F06D4
    .word    0xE1A00006          @ 020F06D8
    .word    0xE1A01005          @ 020F06DC
    .word    0xEBFED49A          @ 020F06E0
    .word    0xE2451009          @ 020F06E4
    .word    0xE584001C          @ 020F06E8
    .word    0xE1500001          @ 020F06EC
    .word    0x1A000008          @ 020F06F0
    .word    0xEBFED4B3          @ 020F06F4
    .word    0xE1A01006          @ 020F06F8
    .word    0xE1A02005          @ 020F06FC
    .word    0xE1A03007          @ 020F0700
    .word    0xE584001C          @ 020F0704
    .word    0xEBFED3D2          @ 020F0708
    .word    0xE5940020          @ 020F070C
    .hword   0x0004              @ 020F0710
loc_020F0712:
    b        loc_020F0E16             @ 020F0712 80e3
    .word    0xE5840020          @ 020F0714
    .word    0xE3A00001          @ 020F0718
    .word    0xE8BD80F8          @ 020F071C

@ ======================================================================
@ sub_020F0720  [thumb]  addr=0x020F0720 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0720:
    .thumb
    push     {r2, r5, r6, lr}         @ 020F0720 64b5
    lsls     r3, r4, #8               @ 020F0722 2302
    lsls     r4, r0, #0x1e            @ 020F0724 8407
    lsls     r7, r1, #8               @ 020F0726 0f02
    lsrs     r4, r4, #0x11            @ 020F0728 640c
    lsls     r7, r1, #8               @ 020F072A 0f02

@ ======================================================================
@ sub_020F072C  [thumb]  addr=0x020F072C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F072C:
    .thumb
    ands     r0, r1                   @ 020F072C 0840
    .hword   0xE92D              @ 020F072E
    .word    0xEBFFFFC8          @ 020F0730
    .word    0xE3500000          @ 020F0734
    .word    0x15900024          @ 020F0738
    .word    0x03E00000          @ 020F073C
    .word    0xE8BD8008          @ 020F0740

@ ======================================================================
@ sub_020F0744  [arm]  addr=0x020F0744 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F0658
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0744:
    .arm
    push     {r3, lr}                 @ 020F0744 08402de9
    bl       thunk_020F0658           @ 020F0748 c2ffffeb
    cmp      r0, #0                   @ 020F074C 000050e3
    moveq    r0, #0                   @ 020F0750 0000a003
    ldrne    r1, [r0, #0x20]          @ 020F0754 20109015
    orrne    r1, r1, #1               @ 020F0758 01108113
    strne    r1, [r0, #0x20]          @ 020F075C 20108015
    movne    r0, #1                   @ 020F0760 0100a013
    pop      {r3, pc}                 @ 020F0764 0880bde8
    .word    0xE59F0010          @ 020F0768
    .word    0xE5900000          @ 020F076C
    .word    0xE3500000          @ 020F0770
    .word    0x03A00001          @ 020F0774
    .word    0x13A00000          @ 020F0778
    .word    0xE12FFF1E          @ 020F077C

@ ======================================================================
@ sub_020F0780  [thumb]  addr=0x020F0780 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0780:
    .thumb
    push     {r2, r5, r6, lr}         @ 020F0780 64b5
    lsls     r3, r4, #8               @ 020F0782 2302

@ ======================================================================
@ memset_020F0784  [thumb]  addr=0x020F0784 size=0x4E0  category=memset
@   - Small leaf loop that only stores memory (memset/fill-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memset_020F0784:
    .thumb
    blx      pc                       @ 020F0784 f847
    .hword   0xE92D              @ 020F0786
    .word    0xE24DD0D4          @ 020F0788
    .word    0xE3A04001          @ 020F078C
    .word    0xE3A05003          @ 020F0790
    .word    0xE3A07000          @ 020F0794
    .word    0xEBFE2268          @ 020F0798
    .word    0xE59F14A8          @ 020F079C
    .word    0xE1A08000          @ 020F07A0
loc_020F07A4:
    movs     r0, #4                   @ 020F07A4 0420
    b        loc_020F02CC             @ 020F07A6 91e5
    .word    0xE5911000          @ 020F07A8
    .word    0xE58D2064          @ 020F07AC
    .word    0xE58D1060          @ 020F07B0
    .word    0xE5981028          @ 020F07B4
    .word    0xE28D6060          @ 020F07B8
    .word    0xE3510E7D          @ 020F07BC
    .word    0xCA000018          @ 020F07C0
    .word    0xAA000075          @ 020F07C4
    .word    0xE59F4480          @ 020F07C8
    .word    0xE1510004          @ 020F07CC
    .word    0xCA00000A          @ 020F07D0
    .word    0xAA000041          @ 020F07D4
    .word    0xE3510000          @ 020F07D8
    .word    0xCA000003          @ 020F07DC
    .word    0x03A00FFA          @ 020F07E0
    .word    0xE28DD0D4          @ 020F07E4
    .word    0x05880028          @ 020F07E8
    .word    0xE8BD87F8          @ 020F07EC
    .word    0xE3510FFA          @ 020F07F0
loc_020F07F4:
    movs     r2, r5                   @ 020F07F4 2a00
    lsrs     r0, r0, #8               @ 020F07F6 000a
    beq      loc_020F07A4             @ 020F07F8 d4d0
    b        loc_020F0D18             @ 020F07FA 8de2
    .word    0xE8BD87F8          @ 020F07FC
    .word    0xE3510E4B          @ 020F0800
    .word    0xCA000002          @ 020F0804
    .word    0x0A000042          @ 020F0808
    .word    0xE28DD0D4          @ 020F080C
    .word    0xE8BD87F8          @ 020F0810
    .word    0xE28400C8          @ 020F0814
    .word    0xE1510000          @ 020F0818
    .word    0x0A000048          @ 020F081C
    .word    0xE28DD0D4          @ 020F0820
    .word    0xE8BD87F8          @ 020F0824
    .word    0xE59F6424          @ 020F0828
    .word    0xE1510006          @ 020F082C
    .word    0xCA00000B          @ 020F0830
    .word    0xAA000081          @ 020F0834
    .word    0xE24600C8          @ 020F0838
    .word    0xE1510000          @ 020F083C
    .word    0xCA000002          @ 020F0840
    .word    0x0A000066          @ 020F0844
loc_020F0848:
    beq      loc_020F07F4             @ 020F0848 d4d0
    b        loc_020F0D68             @ 020F084A 8de2
    .word    0xE8BD87F8          @ 020F084C
    .word    0xE2460064          @ 020F0850
    .word    0xE1510000          @ 020F0854
    .word    0x0A00006F          @ 020F0858
    .word    0xE28DD0D4          @ 020F085C
    .word    0xE8BD87F8          @ 020F0860
    .word    0xE2862E32          @ 020F0864
    .word    0xE1510002          @ 020F0868
    .word    0xCA000007          @ 020F086C
    .word    0xE1A00002          @ 020F0870
    .word    0xE1510000          @ 020F0874
    .word    0xAA0000E1          @ 020F0878
    .word    0xE2860FAF          @ 020F087C
    .word    0xE1510000          @ 020F0880
    .word    0x0A00008C          @ 020F0884
    .word    0xE28DD0D4          @ 020F0888
    .word    0xE8BD87F8          @ 020F088C
    .word    0xE59F23C0          @ 020F0890
    .word    0xE1510002          @ 020F0894
loc_020F0898:
    lsls     r3, r4, #3               @ 020F0898 e300
    lsrs     r0, r0, #8               @ 020F089A 000a
    beq      loc_020F0848             @ 020F089C d4d0
    b        sub_020F0DBC             @ 020F089E 8de2
    .word    0xE8BD87F8          @ 020F08A0
    .word    0xE598001C          @ 020F08A4
    .word    0xE1A02007          @ 020F08A8
    .word    0xE2881030          @ 020F08AC
    .word    0xEB0065D9          @ 020F08B0
    .word    0xE1A00006          @ 020F08B4
loc_020F08B8:
    asrs     r6, r0, #0x20            @ 020F08B8 0610
    b        loc_020F0BFE             @ 020F08BA a0e1
    .word    0xEB0000F5          @ 020F08BC
loc_020F08C0:
    movs     r5, r0                   @ 020F08C0 0500
    b        loc_020F0C06             @ 020F08C2 a0e1
    .word    0xE1A01007          @ 020F08C4
    .word    0xE1A02007          @ 020F08C8
    .word    0xE2403004          @ 020F08CC
    .word    0xEBFE23C5          @ 020F08D0
    .word    0xE28DD0D4          @ 020F08D4
    .word    0xE5884028          @ 020F08D8
    .word    0xE8BD87F8          @ 020F08DC
    .word    0xEB0065EF          @ 020F08E0
    .word    0xE3500000          @ 020F08E4
    .word    0x028DD0D4          @ 020F08E8
    .word    0xE588002C          @ 020F08EC
    .word    0x08BD87F8          @ 020F08F0
    .word    0xE1A02007          @ 020F08F4
    .word    0xE2423001          @ 020F08F8
    .word    0xE1A00005          @ 020F08FC
    .word    0xE3A01001          @ 020F0900
loc_020F0904:
    movs     r3, #0xb8                @ 020F0904 b823
    .hword   0xEBFE              @ 020F0906
    .word    0xE3A00E4B          @ 020F0908
    .word    0xE28DD0D4          @ 020F090C
    .word    0xE5880028          @ 020F0910
    .word    0xE8BD87F8          @ 020F0914
    .word    0xE1A00005          @ 020F0918
    .word    0xEBFE23FF          @ 020F091C
    .hword   0x0000              @ 020F0920
loc_020F0922:
    b        loc_020F0FC6             @ 020F0922 50e3
    .word    0x028DD0D4          @ 020F0924
    .word    0x08BD87F8          @ 020F0928
    .word    0xEB0065E2          @ 020F092C
    .word    0xEB000106          @ 020F0930
    .word    0xE28400C8          @ 020F0934
    .word    0xE28DD0D4          @ 020F0938
    .word    0xE5880028          @ 020F093C
    .word    0xE8BD87F8          @ 020F0940
    .word    0xEB0065E5          @ 020F0944
    .hword   0x0000              @ 020F0948
loc_020F094A:
    b        loc_020F0FEE             @ 020F094A 50e3
    .word    0x028DD0D4          @ 020F094C
    .word    0x08BD87F8          @ 020F0950
    .word    0xE598002C          @ 020F0954
    .word    0xE3500001          @ 020F0958
    .word    0x059F02F4          @ 020F095C
    .word    0x028DD0D4          @ 020F0960
    .word    0x05880028          @ 020F0964
    .word    0x08BD87F8          @ 020F0968
    .word    0xE3500002          @ 020F096C
    .word    0x159F02E0          @ 020F0970
    .word    0x128DD0D4          @ 020F0974
    .word    0x15880028          @ 020F0978
    .word    0x18BD87F8          @ 020F097C
    .word    0xE5981030          @ 020F0980
    .word    0xE2880044          @ 020F0984
    .word    0xEB00624D          @ 020F0988
    .word    0xEBFE6DCA          @ 020F098C
    .word    0xE3A00E7D          @ 020F0990
    .word    0xE28DD0D4          @ 020F0994
    .word    0xE5880028          @ 020F0998
    .word    0xE8BD87F8          @ 020F099C
    .word    0xEBFE4C6B          @ 020F09A0
    .word    0xE3A00005          @ 020F09A4
    .word    0xEBFE4C57          @ 020F09A8
    .word    0xE598001C          @ 020F09AC
    .word    0xE2881044          @ 020F09B0
    .word    0xEB00624D          @ 020F09B4
    .word    0xE3A0002B          @ 020F09B8
    .word    0xEBFE6D87          @ 020F09BC
    .word    0xE1A01007          @ 020F09C0
    .word    0xE1A00005          @ 020F09C4
loc_020F09C8:
    movs     r0, #1                   @ 020F09C8 0120
    b        loc_020F0D0E             @ 020F09CA a0e1
    .word    0xE2413001          @ 020F09CC
    .word    0xEBFE2385          @ 020F09D0
    .word    0xE59F0280          @ 020F09D4
    .word    0xE28DD0D4          @ 020F09D8
    .word    0xE5880028          @ 020F09DC
    .word    0xE8BD87F8          @ 020F09E0
    .word    0xEB00625E          @ 020F09E4
    .word    0xE3500000          @ 020F09E8
    .word    0x028DD0D4          @ 020F09EC
    .word    0xE588002C          @ 020F09F0
    .word    0x08BD87F8          @ 020F09F4
    .word    0xE1A02007          @ 020F09F8
    .word    0xE2423001          @ 020F09FC
    .word    0xE1A00005          @ 020F0A00
    .word    0xE1A01004          @ 020F0A04
    .word    0xEBFE2377          @ 020F0A08
    .word    0xE2460064          @ 020F0A0C
    .word    0xE28DD0D4          @ 020F0A10
    .word    0xE5880028          @ 020F0A14
    .word    0xE8BD87F8          @ 020F0A18
    .word    0xE1A00005          @ 020F0A1C
    .word    0xEBFE23BE          @ 020F0A20
    .word    0xE3500000          @ 020F0A24
    .word    0x028DD0D4          @ 020F0A28
    .word    0x08BD87F8          @ 020F0A2C
    .word    0xEB006251          @ 020F0A30
    .word    0xE28DD0D4          @ 020F0A34
    .word    0xE5886028          @ 020F0A38
    .word    0xE8BD87F8          @ 020F0A3C
    .word    0xEB006256          @ 020F0A40
    .word    0xE3500000          @ 020F0A44
    .word    0x028DD0D4          @ 020F0A48
    .word    0x08BD87F8          @ 020F0A4C
    .word    0xEBFE4C3F          @ 020F0A50
    .word    0xE3A0000A          @ 020F0A54
    .word    0xEBFE4C2B          @ 020F0A58
    .word    0xE598002C          @ 020F0A5C
    .word    0xE3500001          @ 020F0A60
    .word    0x1A000006          @ 020F0A64
    .word    0xEBFE6D93          @ 020F0A68
    .word    0xE1A00007          @ 020F0A6C
    .word    0xEBFE6D5A          @ 020F0A70
    .word    0xE3A00FFA          @ 020F0A74
    .word    0xE28DD0D4          @ 020F0A78
    .word    0xE5880028          @ 020F0A7C
    .word    0xE8BD87F8          @ 020F0A80
    .word    0xE3500002          @ 020F0A84
    .word    0x1A000004          @ 020F0A88
    .word    0xEBFE6D8A          @ 020F0A8C
    .word    0xE2860FAF          @ 020F0A90
    .word    0xE28DD0D4          @ 020F0A94
    .word    0xE5880028          @ 020F0A98
    .word    0xE8BD87F8          @ 020F0A9C
    .word    0xE3500003          @ 020F0AA0
    .word    0x03A00E7D          @ 020F0AA4
    .word    0x05880028          @ 020F0AA8
    .word    0x13A00FFA          @ 020F0AAC
    .word    0xE28DD0D4          @ 020F0AB0
    .word    0x15880028          @ 020F0AB4
    .word    0xE8BD87F8          @ 020F0AB8
    .word    0xEBFE4C24          @ 020F0ABC
    .word    0xE1C875B0          @ 020F0AC0
    .word    0xE2471002          @ 020F0AC4
    .word    0xE588104C          @ 020F0AC8
    .word    0xE1D804FA          @ 020F0ACC
    .word    0xE288904C          @ 020F0AD0
    .word    0xE2883054          @ 020F0AD4
    .word    0xE1C805B2          @ 020F0AD8
loc_020F0ADC:
    strb     r4, [r6, r6]             @ 020F0ADC b455
    b        loc_020F0E72             @ 020F0ADE c8e1
    .word    0xE1C875B6          @ 020F0AE0
    .word    0xE1C875BC          @ 020F0AE4
    .word    0xE5881058          @ 020F0AE8
    .word    0xE1D804FA          @ 020F0AEC
    .word    0xE2882050          @ 020F0AF0
    .word    0xE2881052          @ 020F0AF4
    .word    0xE1C805BE          @ 020F0AF8
    .word    0xE1C856B0          @ 020F0AFC
loc_020F0B00:
    lsls     r6, r2, #1               @ 020F0B00 5600
loc_020F0B02:
    b        loc_020F1016             @ 020F0B02 88e2
    .word    0xE24DE00C          @ 020F0B04
    .word    0xE3A0A002          @ 020F0B08
    .word    0xE3A0503A          @ 020F0B0C
    .word    0xE58D507C          @ 020F0B10
    .word    0xE28DC068          @ 020F0B14
    .word    0xE1A0600E          @ 020F0B18
    .word    0xE1C876B2          @ 020F0B1C
    .word    0xE58D4068          @ 020F0B20
    .word    0xE58DA06C          @ 020F0B24
    .word    0xE58D7070          @ 020F0B28
    .word    0xE58D7074          @ 020F0B2C
    .word    0xE58D7078          @ 020F0B30
    .word    0xE58D9084          @ 020F0B34
    .word    0xE58D3088          @ 020F0B38
    .word    0xE58D208C          @ 020F0B3C
    .word    0xE58D1090          @ 020F0B40
    .word    0xE58D0094          @ 020F0B44
    .word    0xE3A05006          @ 020F0B48
    .word    0xE8BC000F          @ 020F0B4C
    .word    0xE8A6000F          @ 020F0B50
    .word    0xE2555001          @ 020F0B54
    .word    0xE3A04000          @ 020F0B58
    .word    0x1AFFFFFA          @ 020F0B5C
    .word    0xE89C0007          @ 020F0B60
    .word    0xE8860007          @ 020F0B64
    .word    0xE1A00004          @ 020F0B68
    .word    0xE89E000E          @ 020F0B6C
    .word    0xEBFF27D6          @ 020F0B70
    .word    0xE288C058          @ 020F0B74
    .word    0xE2883060          @ 020F0B78
    .word    0xE288205C          @ 020F0B7C
    .word    0xE288105E          @ 020F0B80
    .word    0xE2880062          @ 020F0B84
    .word    0xE3A05002          @ 020F0B88
    .word    0xE3A0E03B          @ 020F0B8C
    .word    0xE24D700C          @ 020F0B90
    .word    0xE58D506C          @ 020F0B94
    .word    0xE28D6068          @ 020F0B98
    .word    0xE1A05007          @ 020F0B9C
    .word    0xE58DE07C          @ 020F0BA0
    .word    0xE58D4068          @ 020F0BA4
    .word    0xE58D4070          @ 020F0BA8
    .word    0xE58D4074          @ 020F0BAC
    .word    0xE58D4078          @ 020F0BB0
    .word    0xE58DC084          @ 020F0BB4
    .word    0xE58D3088          @ 020F0BB8
    .word    0xE58D208C          @ 020F0BBC
    .word    0xE58D1090          @ 020F0BC0
    .word    0xE58D0094          @ 020F0BC4
    .word    0xE3A04006          @ 020F0BC8
    .word    0xE8B6000F          @ 020F0BCC
    .word    0xE8A5000F          @ 020F0BD0
    .word    0xE2544001          @ 020F0BD4
    .word    0x1AFFFFFB          @ 020F0BD8
    .word    0xE8960007          @ 020F0BDC
    .word    0xE8850007          @ 020F0BE0
    .word    0xE897000E          @ 020F0BE4
    .word    0xE3A00001          @ 020F0BE8
    .word    0xEBFF27B7          @ 020F0BEC
    .word    0xEBFF27A0          @ 020F0BF0
    .word    0xE59F0064          @ 020F0BF4
    .word    0xE28DD0D4          @ 020F0BF8
    .hword   0x0028              @ 020F0BFC
loc_020F0BFE:
    b        loc_020F0712             @ 020F0BFE 88e5
    .word    0xE8BD87F8          @ 020F0C00
    .word    0xEBFF27AA          @ 020F0C04
    .word    0xE3500000          @ 020F0C08
    .word    0x028DD0D4          @ 020F0C0C
    .word    0x08BD87F8          @ 020F0C10
    .word    0xE3A0000A          @ 020F0C14
    .word    0xEBFE4BBB          @ 020F0C18
    .word    0xE3A00E7D          @ 020F0C1C
    .word    0xE28DD0D4          @ 020F0C20
    .word    0xE5880028          @ 020F0C24
    .word    0xE8BD87F8          @ 020F0C28
    .word    0xE5884024          @ 020F0C2C
    .word    0xE5981020          @ 020F0C30
    .word    0xE3110001          @ 020F0C34
    .word    0x028DD0D4          @ 020F0C38
    .word    0x08BD87F8          @ 020F0C3C
    .word    0xEBFE2134          @ 020F0C40
    .word    0xE28DD0D4          @ 020F0C44
    .word    0xE8BD87F8          @ 020F0C48
    .word    0x02144A60          @ 020F0C4C
    .word    0x0000044C          @ 020F0C50
    .word    0x000008FC          @ 020F0C54
    .word    0x00002328          @ 020F0C58
    .word    0x00000834          @ 020F0C5C
    .word    0x00000C1C          @ 020F0C60

