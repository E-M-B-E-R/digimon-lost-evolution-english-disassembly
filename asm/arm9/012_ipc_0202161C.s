@ FILE 012_ipc_0202161C.s  addr=0x0202161C-0x02026F58  category=ipc
@ Mostly: Inter-processor communication (ARM9<->ARM7 FIFO/sync). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0202161C  [arm]  addr=0x0202161C size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022B90, sub_0202170C, sub_020216F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202161C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202161C f04f2de9
    sub      sp, sp, #0x7c            @ 02021620 7cd04de2
    ldr      r8, [sp, #0xac]          @ 02021624 ac809de5
    ldr      r6, [sp, #0xa4]          @ 02021628 a4609de5
    ldr      r0, [sp, #0xa8]          @ 0202162C a8009de5
    bic      sb, r8, #0x80000000      @ 02021630 0291c8e3
    orrs     r1, sb, r0               @ 02021634 001099e1
    ldr      r7, [sp, #0xa0]          @ 02021638 a0709de5
    bic      r4, r6, #0x80000000      @ 0202163C 0241c6e3
    addeq    sp, sp, #0x7c            @ 02021640 7cd08d02
    moveq    r0, #0                   @ 02021644 0000a003
    ldreq    r1, [pc, #0x564]         @ 02021648 64159f05
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202164C f04fbd08
    addeq    sp, sp, #0x10            @ 02021650 10d08d02
    bxeq     lr                       @ 02021654 1eff2f01
    ldr      r1, [pc, #0x558]         @ 02021658 58159fe5
    cmp      r4, r1                   @ 0202165C 010054e1
    bgt      loc_02021688             @ 02021660 080000ca
    bne      loc_02021670             @ 02021664 0100001a
    cmp      r7, #0                   @ 02021668 000057e3
    bne      loc_02021688             @ 0202166C 0500001a
loc_02021670:
    ldr      r1, [pc, #0x540]         @ 02021670 40159fe5
    cmp      sb, r1                   @ 02021674 010059e1
    bgt      loc_02021688             @ 02021678 020000ca
    bne      loc_020216AC             @ 0202167C 0a00001a
    cmp      r0, #0                   @ 02021680 000050e3
    beq      loc_020216AC             @ 02021684 0800000a
loc_02021688:
    ldr      r0, [sp, #0xa0]          @ 02021688 a0009de5
    ldr      r1, [sp, #0xa4]          @ 0202168C a4109de5
    ldr      r2, [sp, #0xa8]          @ 02021690 a8209de5
    ldr      r3, [sp, #0xac]          @ 02021694 ac309de5
    bl       sub_02022B90             @ 02021698 3c0500eb
    add      sp, sp, #0x7c            @ 0202169C 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020216A0 f04fbde8
    add      sp, sp, #0x10            @ 020216A4 10d08de2
    bx       lr                       @ 020216A8 1eff2fe1
loc_020216AC:
    cmp      r6, #0                   @ 020216AC 000056e3
    mov      r5, #0                   @ 020216B0 0050a0e3
    bge      sub_0202170C             @ 020216B4 140000aa
    ldr      r1, [pc, #0x4fc]         @ 020216B8 fc149fe5
    cmp      sb, r1                   @ 020216BC 010059e1
    movge    r5, #2                   @ 020216C0 0250a0a3
    bge      sub_0202170C             @ 020216C4 100000aa
    sub      r1, r1, #0x3500000       @ 020216C8 351641e2
    cmp      sb, r1                   @ 020216CC 010059e1
    blt      sub_0202170C             @ 020216D0 0d0000ba
    ldr      r1, [pc, #0x4e4]         @ 020216D4 e4149fe5
    add      r1, r1, sb, asr #20      @ 020216D8 491a81e0
    cmp      r1, #0x14                @ 020216DC 140051e3
    ble      sub_020216F4             @ 020216E0 030000da
    rsb      r2, r1, #0x34            @ 020216E4 342061e2
    lsr      r1, r0, r2               @ 020216E8 3012a0e1
    cmp      r0, r1, lsl r2           @ 020216EC 110250e1
    b        loc_02021704             @ 020216F0 030000ea

@ ======================================================================
@ sub_020216F4  [arm]  addr=0x020216F4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020216F4:
    .arm
    cmp      r0, #0                   @ 020216F4 000050e3
    rsbeq    r2, r1, #0x14            @ 020216F8 14206102
    asreq    r1, sb, r2               @ 020216FC 5912a001
    cmpeq    sb, r1, lsl r2           @ 02021700 11025901
loc_02021704:
    andeq    r1, r1, #1               @ 02021704 01100102
    rsbeq    r5, r1, #2               @ 02021708 02506102

@ ======================================================================
@ sub_0202170C  [arm]  addr=0x0202170C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_02021784
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202170C:
    .arm
    cmp      r0, #0                   @ 0202170C 000050e3
    bne      sub_02021868             @ 02021710 5400001a
    ldr      r1, [pc, #0x49c]         @ 02021714 9c149fe5
    cmp      sb, r1                   @ 02021718 010059e1
    bne      loc_020217C0             @ 0202171C 2700001a
    add      r0, r4, #0x100000        @ 02021720 010684e2
    add      r0, r0, #0xc0000000      @ 02021724 030180e2
    orrs     r0, r0, r7               @ 02021728 070090e1
    bne      loc_02021754             @ 0202172C 0800001a
    ldr      r0, [sp, #0xa8]          @ 02021730 a8009de5
    ldr      r1, [sp, #0xac]          @ 02021734 ac109de5
    mov      r2, r0                   @ 02021738 0020a0e1
    mov      r3, r1                   @ 0202173C 0130a0e1
    bl       sub_02022EC0             @ 02021740 de0500eb
    add      sp, sp, #0x7c            @ 02021744 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021748 f04fbde8
    add      sp, sp, #0x10            @ 0202174C 10d08de2
    bx       lr                       @ 02021750 1eff2fe1
loc_02021754:
    sub      r0, r1, #0x40000000      @ 02021754 010141e2
    cmp      r4, r0                   @ 02021758 000054e1
    blt      sub_02021784             @ 0202175C 080000ba
    cmp      r8, #0                   @ 02021760 000058e3
    ldrge    r0, [sp, #0xa8]          @ 02021764 a8009da5
    ldrge    r1, [sp, #0xac]          @ 02021768 ac109da5
    movlt    r0, #0                   @ 0202176C 0000a0b3
    add      sp, sp, #0x7c            @ 02021770 7cd08de2
    movlt    r1, r0                   @ 02021774 0010a0b1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021778 f04fbde8
    add      sp, sp, #0x10            @ 0202177C 10d08de2
    bx       lr                       @ 02021780 1eff2fe1

@ ======================================================================
@ sub_02021784  [arm]  addr=0x02021784 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_0202513C, sub_02023274, sub_02021868, sub_02024458
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021784:
    .arm
    cmp      r8, #0                   @ 02021784 000058e3
    mov      r0, #0                   @ 02021788 0000a0e3
    addge    sp, sp, #0x7c            @ 0202178C 7cd08da2
    movge    r1, r0                   @ 02021790 0010a0a1
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021794 f04fbda8
    addge    sp, sp, #0x10            @ 02021798 10d08da2
    bxge     lr                       @ 0202179C 1eff2fa1
    ldr      r2, [sp, #0xa8]          @ 020217A0 a8209de5
    ldr      r3, [sp, #0xac]          @ 020217A4 ac309de5
    mov      r1, r0                   @ 020217A8 0010a0e1
    bl       sub_02022EC0             @ 020217AC c30500eb
    add      sp, sp, #0x7c            @ 020217B0 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020217B4 f04fbde8
    add      sp, sp, #0x10            @ 020217B8 10d08de2
    bx       lr                       @ 020217BC 1eff2fe1
loc_020217C0:
    sub      r0, r1, #0x40000000      @ 020217C0 010141e2
    cmp      sb, r0                   @ 020217C4 000059e1
    bne      loc_0202180C             @ 020217C8 0f00001a
    cmp      r8, #0                   @ 020217CC 000058e3
    ldrge    r0, [sp, #0xa0]          @ 020217D0 a0009da5
    ldrge    r1, [sp, #0xa4]          @ 020217D4 a4109da5
    addge    sp, sp, #0x7c            @ 020217D8 7cd08da2
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020217DC f04fbda8
    addge    sp, sp, #0x10            @ 020217E0 10d08da2
    bxge     lr                       @ 020217E4 1eff2fa1
    ldr      r2, [sp, #0xa0]          @ 020217E8 a0209de5
    ldr      r3, [sp, #0xa4]          @ 020217EC a4309de5
    sub      r1, r1, #0x40000000      @ 020217F0 011141e2
    mov      r0, #0                   @ 020217F4 0000a0e3
    bl       sub_0202513C             @ 020217F8 4f0e00eb
    add      sp, sp, #0x7c            @ 020217FC 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021800 f04fbde8
    add      sp, sp, #0x10            @ 02021804 10d08de2
    bx       lr                       @ 02021808 1eff2fe1
loc_0202180C:
    cmp      r8, #0x40000000          @ 0202180C 010158e3
    bne      loc_02021838             @ 02021810 0800001a
    ldr      r0, [sp, #0xa0]          @ 02021814 a0009de5
    ldr      r1, [sp, #0xa4]          @ 02021818 a4109de5
    mov      r2, r0                   @ 0202181C 0020a0e1
    mov      r3, r1                   @ 02021820 0130a0e1
    bl       sub_02023274             @ 02021824 920600eb
    add      sp, sp, #0x7c            @ 02021828 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202182C f04fbde8
    add      sp, sp, #0x10            @ 02021830 10d08de2
    bx       lr                       @ 02021834 1eff2fe1
loc_02021838:
    ldr      r0, [pc, #0x384]         @ 02021838 84039fe5
    cmp      r8, r0                   @ 0202183C 000058e1
    bne      sub_02021868             @ 02021840 0800001a
    cmp      r6, #0                   @ 02021844 000056e3
    blt      sub_02021868             @ 02021848 060000ba
    ldr      r0, [sp, #0xa0]          @ 0202184C a0009de5
    ldr      r1, [sp, #0xa4]          @ 02021850 a4109de5
    bl       sub_02024458             @ 02021854 ff0a00eb
    add      sp, sp, #0x7c            @ 02021858 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202185C f04fbde8
    add      sp, sp, #0x10            @ 02021860 10d08de2
    bx       lr                       @ 02021864 1eff2fe1

@ ======================================================================
@ sub_02021868  [arm]  addr=0x02021868 size=0x1A8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020227CC, sub_0202513C, sub_02022EC0, strlen_02023C2C, sub_02021C98, sub_02021A10
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021868:
    .arm
    ldr      r0, [sp, #0xa0]          @ 02021868 a0009de5
    ldr      r1, [sp, #0xa4]          @ 0202186C a4109de5
    bl       sub_020227CC             @ 02021870 d50300eb
    str      r0, [sp, #0x6c]          @ 02021874 6c008de5
    str      r1, [sp, #0x70]          @ 02021878 70108de5
    cmp      r7, #0                   @ 0202187C 000057e3
    bne      loc_02021968             @ 02021880 3800001a
    ldr      r0, [pc, #0x32c]         @ 02021884 2c039fe5
    cmp      r4, r0                   @ 02021888 000054e1
    cmpne    r4, #0                   @ 0202188C 00005413
    beq      loc_020218A0             @ 02021890 0200000a
    sub      r0, r0, #0x40000000      @ 02021894 010140e2
    cmp      r4, r0                   @ 02021898 000054e1
    bne      loc_02021968             @ 0202189C 3100001a
loc_020218A0:
    ldr      r2, [sp, #0x6c]          @ 020218A0 6c209de5
    ldr      r3, [sp, #0x70]          @ 020218A4 70309de5
    str      r2, [sp, #0x74]          @ 020218A8 74208de5
    str      r3, [sp, #0x78]          @ 020218AC 78308de5
    cmp      r8, #0                   @ 020218B0 000058e3
    bge      loc_020218CC             @ 020218B4 040000aa
    ldr      r1, [pc, #0x2f4]         @ 020218B8 f4129fe5
    mov      r0, #0                   @ 020218BC 0000a0e3
    bl       sub_0202513C             @ 020218C0 1d0e00eb
    str      r0, [sp, #0x74]          @ 020218C4 74008de5
    str      r1, [sp, #0x78]          @ 020218C8 78108de5
loc_020218CC:
    cmp      r6, #0                   @ 020218CC 000056e3
    bge      loc_02021950             @ 020218D0 1e0000aa
    add      r0, r4, #0x100000        @ 020218D4 010684e2
    add      r0, r0, #0xc0000000      @ 020218D8 030180e2
    orrs     r0, r0, r5               @ 020218DC 050090e1
    bne      loc_0202192C             @ 020218E0 1100001a
    ldr      r0, [sp, #0x74]          @ 020218E4 74009de5
    ldr      r1, [sp, #0x78]          @ 020218E8 78109de5
    mov      r2, r0                   @ 020218EC 0020a0e1
    mov      r3, r1                   @ 020218F0 0130a0e1
    bl       sub_02022EC0             @ 020218F4 710500eb
    mov      r4, r0                   @ 020218F8 0040a0e1
    mov      r5, r1                   @ 020218FC 0150a0e1
    ldr      r0, [sp, #0x74]          @ 02021900 74009de5
    ldr      r1, [sp, #0x78]          @ 02021904 78109de5
    mov      r2, r0                   @ 02021908 0020a0e1
    mov      r3, r1                   @ 0202190C 0130a0e1
    bl       sub_02022EC0             @ 02021910 6a0500eb
    mov      r2, r0                   @ 02021914 0020a0e1
    mov      r3, r1                   @ 02021918 0130a0e1
    mov      r0, r4                   @ 0202191C 0400a0e1
    mov      r1, r5                   @ 02021920 0510a0e1
    bl       sub_0202513C             @ 02021924 040e00eb
    b        loc_02021948             @ 02021928 060000ea
loc_0202192C:
    cmp      r5, #1                   @ 0202192C 010055e3
    bne      loc_02021950             @ 02021930 0600001a
    mov      r0, #0                   @ 02021934 0000a0e3
    ldr      r2, [sp, #0x74]          @ 02021938 74209de5
    ldr      r3, [sp, #0x78]          @ 0202193C 78309de5
    mov      r1, r0                   @ 02021940 0010a0e1
    bl       sub_02022EC0             @ 02021944 5d0500eb
loc_02021948:
    str      r0, [sp, #0x74]          @ 02021948 74008de5
    str      r1, [sp, #0x78]          @ 0202194C 78108de5
loc_02021950:
    ldr      r0, [sp, #0x74]          @ 02021950 74009de5
    ldr      r1, [sp, #0x78]          @ 02021954 78109de5
    add      sp, sp, #0x7c            @ 02021958 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202195C f04fbde8
    add      sp, sp, #0x10            @ 02021960 10d08de2
    bx       lr                       @ 02021964 1eff2fe1
loc_02021968:
    asr      r0, r6, #0x1f            @ 02021968 c60fa0e1
    add      r7, r0, #1               @ 0202196C 017080e2
    orrs     r0, r7, r5               @ 02021970 050097e1
    bne      loc_020219A0             @ 02021974 0900001a
    ldr      r0, [pc, #0x248]         @ 02021978 48029fe5 | ptr 0x0214BDA0
    ldr      r1, [pc, #0x248]         @ 0202197C 48129fe5
    ldr      r0, [r0]                 @ 02021980 000090e5
    mov      r2, #0x21                @ 02021984 2120a0e3
    str      r2, [r1]                 @ 02021988 002081e5
    bl       strlen_02023C2C          @ 0202198C a60800eb
    add      sp, sp, #0x7c            @ 02021990 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021994 f04fbde8
    add      sp, sp, #0x10            @ 02021998 10d08de2
    bx       lr                       @ 0202199C 1eff2fe1
loc_020219A0:
    ldr      r3, [pc, #0x228]         @ 020219A0 28329fe5
    cmp      sb, r3                   @ 020219A4 030059e1
    ble      sub_02021C98             @ 020219A8 ba0000da
    add      r0, r3, #0x2100000       @ 020219AC 210683e2
    cmp      sb, r0                   @ 020219B0 000059e1
    ble      sub_02021A10             @ 020219B4 150000da
    ldr      r1, [pc, #0x214]         @ 020219B8 14129fe5
    cmp      r4, r1                   @ 020219BC 010054e1
    bgt      loc_020219E4             @ 020219C0 070000ca
    add      r1, r1, #0x40000001      @ 020219C4 051181e2
    mov      r0, #0                   @ 020219C8 0000a0e3
    cmp      r8, #0                   @ 020219CC 000058e3
    add      sp, sp, #0x7c            @ 020219D0 7cd08de2
    movge    r1, r0                   @ 020219D4 0010a0a1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020219D8 f04fbde8
    add      sp, sp, #0x10            @ 020219DC 10d08de2
    bx       lr                       @ 020219E0 1eff2fe1
loc_020219E4:
    add      r0, r1, #1               @ 020219E4 010081e2
    cmp      r4, r0                   @ 020219E8 000054e1
    blt      sub_02021A10             @ 020219EC 070000ba
    add      r1, r1, #0x40000001      @ 020219F0 051181e2
    mov      r0, #0                   @ 020219F4 0000a0e3
    cmp      r8, #0                   @ 020219F8 000058e3
    add      sp, sp, #0x7c            @ 020219FC 7cd08de2
    movle    r1, r0                   @ 02021A00 0010a0d1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021A04 f04fbde8
    add      sp, sp, #0x10            @ 02021A08 10d08de2
    bx       lr                       @ 02021A0C 1eff2fe1

@ ======================================================================
@ sub_02021A10  [arm]  addr=0x02021A10 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02021A68
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021A10:
    .arm
    ldr      r3, [pc, #0x1bc]         @ 02021A10 bc319fe5
    cmp      r4, r3                   @ 02021A14 030054e1
    bge      loc_02021A3C             @ 02021A18 070000aa
    add      r1, r3, #0x40000001      @ 02021A1C 051183e2
    mov      r0, #0                   @ 02021A20 0000a0e3
    cmp      r8, #0                   @ 02021A24 000058e3
    add      sp, sp, #0x7c            @ 02021A28 7cd08de2
    movge    r1, r0                   @ 02021A2C 0010a0a1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021A30 f04fbde8
    add      sp, sp, #0x10            @ 02021A34 10d08de2
    bx       lr                       @ 02021A38 1eff2fe1
loc_02021A3C:
    add      r0, r3, #1               @ 02021A3C 010083e2
    cmp      r4, r0                   @ 02021A40 000054e1
    ble      sub_02021A68             @ 02021A44 070000da
    add      r1, r3, #0x40000001      @ 02021A48 051183e2
    mov      r0, #0                   @ 02021A4C 0000a0e3
    cmp      r8, #0                   @ 02021A50 000058e3
    add      sp, sp, #0x7c            @ 02021A54 7cd08de2
    movle    r1, r0                   @ 02021A58 0010a0d1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02021A5C f04fbde8
    add      sp, sp, #0x10            @ 02021A60 10d08de2
    bx       lr                       @ 02021A64 1eff2fe1

@ ======================================================================
@ sub_02021A68  [arm]  addr=0x02021A68 size=0x230  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02022EC0, sub_02023274, sub_02022B90
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021A68:
    .arm
    ldr      r0, [sp, #0xa0]          @ 02021A68 a0009de5
    ldr      r1, [sp, #0xa4]          @ 02021A6C a4109de5
    mov      r2, #0                   @ 02021A70 0020a0e3
    add      r3, r3, #1               @ 02021A74 013083e2
    bl       sub_02022EC0             @ 02021A78 100500eb
    mov      r2, r0                   @ 02021A7C 0020a0e1
    mov      r3, r1                   @ 02021A80 0130a0e1
    str      r0, [sp, #0x4c]          @ 02021A84 4c008de5
    str      r1, [sp, #0x50]          @ 02021A88 50108de5
    bl       sub_02023274             @ 02021A8C f80500eb
    mov      r6, r0                   @ 02021A90 0060a0e1
    ldr      r4, [pc, #0x13c]         @ 02021A94 3c419fe5
    mov      r8, r1                   @ 02021A98 0180a0e1
    ldr      r2, [sp, #0x4c]          @ 02021A9C 4c209de5
    ldr      r3, [sp, #0x50]          @ 02021AA0 50309de5
    mov      r0, #0                   @ 02021AA4 0000a0e3
    mov      r1, r4                   @ 02021AA8 0410a0e1
    bl       sub_02023274             @ 02021AAC f00500eb
    mov      r2, r0                   @ 02021AB0 0020a0e1
    ldr      r0, [pc, #0x120]         @ 02021AB4 20019fe5
    mov      r3, r1                   @ 02021AB8 0130a0e1
    sub      r1, r0, #0x15800000      @ 02021ABC 561540e2
    bl       sub_02022EC0             @ 02021AC0 fe0400eb
    mov      r2, r0                   @ 02021AC4 0020a0e1
    mov      r3, r1                   @ 02021AC8 0130a0e1
    ldr      r0, [sp, #0x4c]          @ 02021ACC 4c009de5
    ldr      r1, [sp, #0x50]          @ 02021AD0 50109de5
    bl       sub_02023274             @ 02021AD4 e60500eb
    mov      r2, r0                   @ 02021AD8 0020a0e1
    mov      r3, r1                   @ 02021ADC 0130a0e1
    add      r1, r4, #0x100000        @ 02021AE0 011684e2
    mov      r0, #0                   @ 02021AE4 0000a0e3
    bl       sub_02022EC0             @ 02021AE8 f40400eb
    mov      r2, r0                   @ 02021AEC 0020a0e1
    mov      r3, r1                   @ 02021AF0 0130a0e1
    mov      r0, r6                   @ 02021AF4 0600a0e1
    mov      r1, r8                   @ 02021AF8 0810a0e1
    bl       sub_02023274             @ 02021AFC dc0500eb
    mov      r6, r0                   @ 02021B00 0060a0e1
    ldr      sb, [pc, #0xd4]          @ 02021B04 d4909fe5
    mov      sl, r1                   @ 02021B08 01a0a0e1
    ldr      r2, [sp, #0x4c]          @ 02021B0C 4c209de5
    ldr      r3, [sp, #0x50]          @ 02021B10 50309de5
    mov      r0, #0x60000000          @ 02021B14 0602a0e3
    mov      r1, sb                   @ 02021B18 0910a0e1
    bl       sub_02023274             @ 02021B1C d40500eb
    mov      r8, r0                   @ 02021B20 0080a0e1
    mov      r4, r1                   @ 02021B24 0140a0e1
    ldr      r0, [pc, #0xb4]          @ 02021B28 b4009fe5
    ldr      r1, [pc, #0xb4]          @ 02021B2C b4109fe5
    ldr      r2, [sp, #0x4c]          @ 02021B30 4c209de5
    ldr      r3, [sp, #0x50]          @ 02021B34 50309de5
    bl       sub_02023274             @ 02021B38 cd0500eb
    mov      r2, r6                   @ 02021B3C 0620a0e1
    mov      r6, r0                   @ 02021B40 0060a0e1
    mov      r3, sl                   @ 02021B44 0a30a0e1
    mov      sl, r1                   @ 02021B48 01a0a0e1
    ldr      r0, [pc, #0x98]          @ 02021B4C 98009fe5
    mov      r1, sb                   @ 02021B50 0910a0e1
    bl       sub_02023274             @ 02021B54 c60500eb
    mov      r2, r0                   @ 02021B58 0020a0e1
    mov      r3, r1                   @ 02021B5C 0130a0e1
    mov      r0, r6                   @ 02021B60 0600a0e1
    mov      r1, sl                   @ 02021B64 0a10a0e1
    bl       sub_02022EC0             @ 02021B68 d40400eb
    mov      r6, r0                   @ 02021B6C 0060a0e1
    mov      sb, r1                   @ 02021B70 0190a0e1
    mov      r0, r8                   @ 02021B74 0800a0e1
    mov      r1, r4                   @ 02021B78 0410a0e1
    mov      r2, r6                   @ 02021B7C 0620a0e1
    mov      r3, sb                   @ 02021B80 0930a0e1
    bl       sub_02022B90             @ 02021B84 010400eb
    mov      r0, #0                   @ 02021B88 0000a0e3
    mov      r2, r8                   @ 02021B8C 0820a0e1
    mov      r3, r4                   @ 02021B90 0430a0e1
    str      r1, [sp, #0x58]          @ 02021B94 58108de5
    str      r0, [sp, #0x54]          @ 02021B98 54008de5
    bl       sub_02022EC0             @ 02021B9C c70400eb
    mov      r2, r0                   @ 02021BA0 0020a0e1
    mov      r3, r1                   @ 02021BA4 0130a0e1
    mov      r0, r6                   @ 02021BA8 0600a0e1
    mov      r1, sb                   @ 02021BAC 0910a0e1
    b        loc_020221DC             @ 02021BB0 890100ea
    .word    0x3FF00000          @ 02021BB4
    .word    0x7FF00000          @ 02021BB8
    .thumb
loc_02021BBC:
    movs     r0, r0                   @ 02021BBC 0000
    muls     r0, r0, r0               @ 02021BBE 4043
    .word    0xFFFFFC01          @ 02021BC0
    .word    0x3FE00000          @ 02021BC4
    .word    0x0214BDA0          @ 02021BC8
    .word    0x02160034          @ 02021BCC
    .word    0x41E00000          @ 02021BD0
    .word    0x3FEFFFFF          @ 02021BD4
    .word    0x3FD00000          @ 02021BD8
    .word    0x55555555          @ 02021BDC
    .word    0x3FF71547          @ 02021BE0
    .word    0xF85DDF44          @ 02021BE4
    .word    0x3E54AE0B          @ 02021BE8
    .word    0x652B82FE          @ 02021BEC
    .word    0x0003988E          @ 02021BF0
    .word    0x000BB67A          @ 02021BF4
    .word    0x0211BF2C          @ 02021BF8
    .word    0x4A454EEF          @ 02021BFC
    .word    0x3FCA7E28          @ 02021C00
    .word    0x93C9DB65          @ 02021C04
    .word    0x3FCD864A          @ 02021C08
    .word    0xA91D4101          @ 02021C0C
    .word    0x3FD17460          @ 02021C10
    .word    0x518F264D          @ 02021C14
    .word    0x3FD55555          @ 02021C18
    .word    0xDB6FABFF          @ 02021C1C
    .word    0x3FDB6DB6          @ 02021C20
    .word    0x33333303          @ 02021C24
    .word    0x3FE33333          @ 02021C28
    .word    0x3FEEC709          @ 02021C2C
    .word    0x145B01F5          @ 02021C30
    .word    0xBE3E2FE0          @ 02021C34
    .word    0xDC3A03FD          @ 02021C38
    .word    0x0211BF3C          @ 02021C3C
    .word    0x0211BF1C          @ 02021C40
    .word    0x40900000          @ 02021C44
    .word    0x8800759C          @ 02021C48
    .word    0x7E37E43C          @ 02021C4C
    .word    0x3C971547          @ 02021C50
    .word    0x3F6F3400          @ 02021C54
    .word    0xC2F8F359          @ 02021C58
    .word    0x01A56E1F          @ 02021C5C
    .word    0x3FE62E43          @ 02021C60
    .word    0xFEFA39EF          @ 02021C64
    .word    0x0CA86C39          @ 02021C68
    .word    0xBE205C61          @ 02021C6C
    .word    0x72BEA4D0          @ 02021C70
    .word    0x3E663769          @ 02021C74
    .word    0xC5D26BF1          @ 02021C78
    .word    0xBEBBBD41          @ 02021C7C
    .word    0xAF25DE2C          @ 02021C80
    .word    0x3F11566A          @ 02021C84
    .word    0x16BEBD93          @ 02021C88
    .word    0xBF66C16C          @ 02021C8C
    .word    0x5555553E          @ 02021C90
    .word    0x3FC55555          @ 02021C94

@ ======================================================================
@ sub_02021C98  [arm]  addr=0x02021C98 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023274, sub_02021D08
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021C98:
    .arm
    cmp      r4, #0x100000            @ 02021C98 010654e3
    mov      r6, #0                   @ 02021C9C 0060a0e3
    bge      loc_02021CC8             @ 02021CA0 080000aa
    ldr      r0, [sp, #0x6c]          @ 02021CA4 6c009de5
    ldr      r1, [sp, #0x70]          @ 02021CA8 70109de5
    mov      r2, r6                   @ 02021CAC 0620a0e1
    add      r3, r3, #0x1600000       @ 02021CB0 163683e2
    bl       sub_02023274             @ 02021CB4 6e0500eb
    mov      r4, r1                   @ 02021CB8 0140a0e1
    str      r0, [sp, #0x6c]          @ 02021CBC 6c008de5
    str      r4, [sp, #0x70]          @ 02021CC0 70408de5
    sub      r6, r6, #0x35            @ 02021CC4 356046e2
loc_02021CC8:
    ldr      r0, [pc, #-0x110]        @ 02021CC8 10011fe5
    ldr      r1, [pc, #-0xe4]         @ 02021CCC e4101fe5
    and      r2, r4, r0, lsr #12      @ 02021CD0 202604e0
    add      r3, r0, r4, asr #20      @ 02021CD4 443a80e0
    orr      sb, r2, #0xff00000       @ 02021CD8 ff9682e3
    cmp      r2, r1                   @ 02021CDC 010052e1
    add      r6, r6, r3               @ 02021CE0 036086e0
    orr      sb, sb, #0x30000000      @ 02021CE4 039289e3
    movle    r8, #0                   @ 02021CE8 0080a0d3
    ble      sub_02021D08             @ 02021CEC 050000da
    ldr      r0, [pc, #-0x104]        @ 02021CF0 04011fe5
    cmp      r2, r0                   @ 02021CF4 000052e1
    movlt    r8, #1                   @ 02021CF8 0180a0b3
    addge    r6, r6, #1               @ 02021CFC 016086a2
    subge    sb, sb, #0x100000        @ 02021D00 019649a2
    movge    r8, #0                   @ 02021D04 0080a0a3

@ ======================================================================
@ sub_02021D08  [arm]  addr=0x02021D08 size=0x470  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_02022B90, sub_0202513C, sub_02023274, sub_020236DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02021D08:
    .arm
    ldr      r1, [pc, #-0x118]        @ 02021D08 18111fe5 | ptr 0x0211BF2C
    ldr      r0, [sp, #0x6c]          @ 02021D0C 6c009de5
    add      r1, r1, r8, lsl #3       @ 02021D10 881181e0
    ldm      r1, {r2, r3}             @ 02021D14 0c0091e8
    mov      r1, sb                   @ 02021D18 0910a0e1
    str      sb, [sp, #0x70]          @ 02021D1C 70908de5
    bl       sub_02022EC0             @ 02021D20 660400eb
    ldr      r2, [pc, #-0x134]        @ 02021D24 34211fe5 | ptr 0x0211BF2C
    mov      sl, r0                   @ 02021D28 00a0a0e1
    add      r3, r2, r8, lsl #3       @ 02021D2C 883182e0
    mov      r4, r1                   @ 02021D30 0140a0e1
    ldr      r0, [sp, #0x6c]          @ 02021D34 6c009de5
    mov      r1, sb                   @ 02021D38 0910a0e1
    ldm      r3, {r2, r3}             @ 02021D3C 0c0093e8
    bl       sub_02022B90             @ 02021D40 920300eb
    mov      r3, r1                   @ 02021D44 0130a0e1
    mov      r2, r0                   @ 02021D48 0020a0e1
    ldr      r1, [pc, #-0x1a0]        @ 02021D4C a0111fe5
    mov      r0, #0                   @ 02021D50 0000a0e3
    bl       sub_0202513C             @ 02021D54 f80c00eb
    str      r1, [sp, #0x24]          @ 02021D58 24108de5
    mov      fp, r0                   @ 02021D5C 00b0a0e1
    ldr      r3, [sp, #0x24]          @ 02021D60 24309de5
    mov      r0, sl                   @ 02021D64 0a00a0e1
    mov      r1, r4                   @ 02021D68 0410a0e1
    mov      r2, fp                   @ 02021D6C 0b20a0e1
    bl       sub_02023274             @ 02021D70 3f0500eb
    asr      r2, sb, #1               @ 02021D74 c920a0e1
    mov      sb, #0                   @ 02021D78 0090a0e3
    orr      r2, r2, #0x20000000      @ 02021D7C 022282e3
    ldr      r3, [pc, #-0x190]        @ 02021D80 90311fe5 | ptr 0x0211BF2C
    mov      ip, sb                   @ 02021D84 09c0a0e1
    str      sb, [sp, #0x44]          @ 02021D88 44908de5
    str      r0, [sp, #0x28]          @ 02021D8C 28008de5
    mov      sb, r1                   @ 02021D90 0190a0e1
    add      r2, r2, #0x80000         @ 02021D94 022782e2
    add      r1, r2, r8, lsl #18      @ 02021D98 081982e0
    add      r3, r3, r8, lsl #3       @ 02021D9C 883183e0
    mov      r0, ip                   @ 02021DA0 0c00a0e1
    str      ip, [sp, #0x3c]          @ 02021DA4 3cc08de5
    str      sb, [sp, #0x48]          @ 02021DA8 48908de5
    str      r1, [sp, #0x40]          @ 02021DAC 40108de5
    ldm      r3, {r2, r3}             @ 02021DB0 0c0093e8
    bl       sub_02022EC0             @ 02021DB4 410400eb
    mov      r2, r0                   @ 02021DB8 0020a0e1
    mov      r3, r1                   @ 02021DBC 0130a0e1
    ldr      r0, [sp, #0x6c]          @ 02021DC0 6c009de5
    ldr      r1, [sp, #0x70]          @ 02021DC4 70109de5
    bl       sub_02022EC0             @ 02021DC8 3c0400eb
    str      r0, [sp, #0x2c]          @ 02021DCC 2c008de5
    str      r1, [sp, #0x1c]          @ 02021DD0 1c108de5
    ldr      r0, [sp, #0x44]          @ 02021DD4 44009de5
    ldr      r2, [sp, #0x3c]          @ 02021DD8 3c209de5
    ldr      r3, [sp, #0x40]          @ 02021DDC 40309de5
    mov      r1, sb                   @ 02021DE0 0910a0e1
    bl       sub_02023274             @ 02021DE4 220500eb
    mov      r2, r0                   @ 02021DE8 0020a0e1
    mov      r3, r1                   @ 02021DEC 0130a0e1
    mov      r0, sl                   @ 02021DF0 0a00a0e1
    mov      r1, r4                   @ 02021DF4 0410a0e1
    bl       sub_02022EC0             @ 02021DF8 300400eb
    mov      sl, r0                   @ 02021DFC 00a0a0e1
    mov      r4, r1                   @ 02021E00 0140a0e1
    ldr      r2, [sp, #0x2c]          @ 02021E04 2c209de5
    ldr      r3, [sp, #0x1c]          @ 02021E08 1c309de5
    ldr      r0, [sp, #0x44]          @ 02021E0C 44009de5
    mov      r1, sb                   @ 02021E10 0910a0e1
    bl       sub_02023274             @ 02021E14 160500eb
    mov      r2, r0                   @ 02021E18 0020a0e1
    mov      r3, r1                   @ 02021E1C 0130a0e1
    mov      r0, sl                   @ 02021E20 0a00a0e1
    mov      r1, r4                   @ 02021E24 0410a0e1
    bl       sub_02022EC0             @ 02021E28 240400eb
    mov      r3, r1                   @ 02021E2C 0130a0e1
    mov      r2, r0                   @ 02021E30 0020a0e1
    ldr      r1, [sp, #0x24]          @ 02021E34 24109de5
    mov      r0, fp                   @ 02021E38 0b00a0e1
    bl       sub_02023274             @ 02021E3C 0c0500eb
    str      r0, [sp, #0x30]          @ 02021E40 30008de5
    ldr      r0, [sp, #0x28]          @ 02021E44 28009de5
    str      r1, [sp, #0x14]          @ 02021E48 14108de5
    mov      r1, sb                   @ 02021E4C 0910a0e1
    mov      r2, r0                   @ 02021E50 0020a0e1
    mov      r3, sb                   @ 02021E54 0930a0e1
    bl       sub_02023274             @ 02021E58 050500eb
    mov      r4, r0                   @ 02021E5C 0040a0e1
    mov      sl, r1                   @ 02021E60 01a0a0e1
    mov      r2, r4                   @ 02021E64 0420a0e1
    mov      r3, sl                   @ 02021E68 0a30a0e1
    bl       sub_02023274             @ 02021E6C 000500eb
    str      r0, [sp, #0x34]          @ 02021E70 34008de5
    mov      fp, r1                   @ 02021E74 01b0a0e1
    ldr      r0, [pc, #-0x284]        @ 02021E78 84021fe5
    ldr      r1, [pc, #-0x284]        @ 02021E7C 84121fe5
    mov      r2, r4                   @ 02021E80 0420a0e1
    mov      r3, sl                   @ 02021E84 0a30a0e1
    bl       sub_02023274             @ 02021E88 f90400eb
    mov      r2, r0                   @ 02021E8C 0020a0e1
    mov      r3, r1                   @ 02021E90 0130a0e1
    ldr      r0, [pc, #-0x298]        @ 02021E94 98021fe5
    ldr      r1, [pc, #-0x298]        @ 02021E98 98121fe5
    bl       sub_02022B90             @ 02021E9C 3b0300eb
    mov      r2, r0                   @ 02021EA0 0020a0e1
    mov      r3, r1                   @ 02021EA4 0130a0e1
    mov      r0, r4                   @ 02021EA8 0400a0e1
    mov      r1, sl                   @ 02021EAC 0a10a0e1
    bl       sub_02023274             @ 02021EB0 ef0400eb
    mov      r2, r0                   @ 02021EB4 0020a0e1
    mov      r3, r1                   @ 02021EB8 0130a0e1
    ldr      r0, [pc, #-0x2b8]        @ 02021EBC b8021fe5
    ldr      r1, [pc, #-0x2b8]        @ 02021EC0 b8121fe5
    bl       sub_02022B90             @ 02021EC4 310300eb
    mov      r2, r0                   @ 02021EC8 0020a0e1
    mov      r3, r1                   @ 02021ECC 0130a0e1
    mov      r0, r4                   @ 02021ED0 0400a0e1
    mov      r1, sl                   @ 02021ED4 0a10a0e1
    bl       sub_02023274             @ 02021ED8 e50400eb
    mov      r2, r0                   @ 02021EDC 0020a0e1
    mov      r3, r1                   @ 02021EE0 0130a0e1
    ldr      r0, [pc, #-0x2d8]        @ 02021EE4 d8021fe5
    ldr      r1, [pc, #-0x2d8]        @ 02021EE8 d8121fe5
    bl       sub_02022B90             @ 02021EEC 270300eb
    mov      r2, r0                   @ 02021EF0 0020a0e1
    mov      r3, r1                   @ 02021EF4 0130a0e1
    mov      r0, r4                   @ 02021EF8 0400a0e1
    mov      r1, sl                   @ 02021EFC 0a10a0e1
    bl       sub_02023274             @ 02021F00 db0400eb
    mov      r2, r0                   @ 02021F04 0020a0e1
    mov      r3, r1                   @ 02021F08 0130a0e1
    ldr      r0, [pc, #-0x2f8]        @ 02021F0C f8021fe5
    ldr      r1, [pc, #-0x2f8]        @ 02021F10 f8121fe5
    bl       sub_02022B90             @ 02021F14 1d0300eb
    mov      r2, r0                   @ 02021F18 0020a0e1
    mov      r3, r1                   @ 02021F1C 0130a0e1
    mov      r0, r4                   @ 02021F20 0400a0e1
    mov      r1, sl                   @ 02021F24 0a10a0e1
    bl       sub_02023274             @ 02021F28 d10400eb
    mov      r2, r0                   @ 02021F2C 0020a0e1
    mov      r3, r1                   @ 02021F30 0130a0e1
    ldr      r0, [pc, #-0x318]        @ 02021F34 18031fe5
    ldr      r1, [pc, #-0x318]        @ 02021F38 18131fe5
    bl       sub_02022B90             @ 02021F3C 130300eb
    mov      r2, r0                   @ 02021F40 0020a0e1
    mov      r3, r1                   @ 02021F44 0130a0e1
    ldr      r0, [sp, #0x34]          @ 02021F48 34009de5
    mov      r1, fp                   @ 02021F4C 0b10a0e1
    bl       sub_02023274             @ 02021F50 c70400eb
    mov      r4, r0                   @ 02021F54 0040a0e1
    mov      sl, r1                   @ 02021F58 01a0a0e1
    ldr      r0, [sp, #0x44]          @ 02021F5C 44009de5
    ldr      r2, [sp, #0x28]          @ 02021F60 28209de5
    mov      r1, sb                   @ 02021F64 0910a0e1
    mov      r3, sb                   @ 02021F68 0930a0e1
    bl       sub_02022B90             @ 02021F6C 070300eb
    mov      r2, r0                   @ 02021F70 0020a0e1
    mov      r3, r1                   @ 02021F74 0130a0e1
    ldr      r0, [sp, #0x30]          @ 02021F78 30009de5
    ldr      r1, [sp, #0x14]          @ 02021F7C 14109de5
    bl       sub_02023274             @ 02021F80 bb0400eb
    mov      r2, r0                   @ 02021F84 0020a0e1
    mov      r3, r1                   @ 02021F88 0130a0e1
    mov      r0, r4                   @ 02021F8C 0400a0e1
    mov      r1, sl                   @ 02021F90 0a10a0e1
    bl       sub_02022B90             @ 02021F94 fd0200eb
    mov      r4, r0                   @ 02021F98 0040a0e1
    ldr      r0, [sp, #0x44]          @ 02021F9C 44009de5
    mov      sl, r1                   @ 02021FA0 01a0a0e1
    mov      r1, sb                   @ 02021FA4 0910a0e1
    mov      r2, r0                   @ 02021FA8 0020a0e1
    mov      r3, r1                   @ 02021FAC 0130a0e1
    bl       sub_02023274             @ 02021FB0 af0400eb
    str      r1, [sp, #0xc]           @ 02021FB4 0c108de5
    mov      fp, r0                   @ 02021FB8 00b0a0e1
    ldr      r1, [pc, #-0x410]        @ 02021FBC 10141fe5
    ldr      r3, [sp, #0xc]           @ 02021FC0 0c309de5
    mov      r0, #0                   @ 02021FC4 0000a0e3
    add      r1, r1, #0x180000        @ 02021FC8 061781e2
    mov      r2, fp                   @ 02021FCC 0b20a0e1
    bl       sub_02022B90             @ 02021FD0 ee0200eb
    mov      r2, r4                   @ 02021FD4 0420a0e1
    mov      r3, sl                   @ 02021FD8 0a30a0e1
    bl       sub_02022B90             @ 02021FDC eb0200eb
    ldr      r0, [pc, #-0x434]        @ 02021FE0 34041fe5
    str      r1, [sp, #0x40]          @ 02021FE4 40108de5
    add      r3, r0, #0x180000        @ 02021FE8 063780e2
    mov      r0, #0                   @ 02021FEC 0000a0e3
    mov      r2, r0                   @ 02021FF0 0020a0e1
    str      r0, [sp, #0x3c]          @ 02021FF4 3c008de5
    bl       sub_02022EC0             @ 02021FF8 b00300eb
    ldr      r3, [sp, #0xc]           @ 02021FFC 0c309de5
    mov      r2, fp                   @ 02022000 0b20a0e1
    bl       sub_02022EC0             @ 02022004 ad0300eb
    mov      r2, r0                   @ 02022008 0020a0e1
    mov      r3, r1                   @ 0202200C 0130a0e1
    mov      r0, r4                   @ 02022010 0400a0e1
    mov      r1, sl                   @ 02022014 0a10a0e1
    bl       sub_02022EC0             @ 02022018 a80300eb
    str      r0, [sp, #0x38]          @ 0202201C 38008de5
    str      r1, [sp, #4]             @ 02022020 04108de5
    ldr      r0, [sp, #0x44]          @ 02022024 44009de5
    ldr      r2, [sp, #0x3c]          @ 02022028 3c209de5
    ldr      r3, [sp, #0x40]          @ 0202202C 40309de5
    mov      r1, sb                   @ 02022030 0910a0e1
    bl       sub_02023274             @ 02022034 8e0400eb
    mov      r4, r0                   @ 02022038 0040a0e1
    mov      sl, r1                   @ 0202203C 01a0a0e1
    ldr      r0, [sp, #0x30]          @ 02022040 30009de5
    ldr      r1, [sp, #0x14]          @ 02022044 14109de5
    ldr      r2, [sp, #0x3c]          @ 02022048 3c209de5
    ldr      r3, [sp, #0x40]          @ 0202204C 40309de5
    bl       sub_02023274             @ 02022050 870400eb
    mov      r3, sb                   @ 02022054 0930a0e1
    mov      fp, r0                   @ 02022058 00b0a0e1
    mov      sb, r1                   @ 0202205C 0190a0e1
    ldr      r2, [sp, #0x28]          @ 02022060 28209de5
    ldr      r0, [sp, #0x38]          @ 02022064 38009de5
    ldr      r1, [sp, #4]             @ 02022068 04109de5
    bl       sub_02023274             @ 0202206C 800400eb
    mov      r2, r0                   @ 02022070 0020a0e1
    mov      r3, r1                   @ 02022074 0130a0e1
    mov      r0, fp                   @ 02022078 0b00a0e1
    mov      r1, sb                   @ 0202207C 0910a0e1
    bl       sub_02022B90             @ 02022080 c20200eb
    mov      sb, r0                   @ 02022084 0090a0e1
    mov      fp, r1                   @ 02022088 01b0a0e1
    mov      r0, r4                   @ 0202208C 0400a0e1
    mov      r1, sl                   @ 02022090 0a10a0e1
    mov      r2, sb                   @ 02022094 0920a0e1
    mov      r3, fp                   @ 02022098 0b30a0e1
    bl       sub_02022B90             @ 0202209C bb0200eb
    mov      r0, #0                   @ 020220A0 0000a0e3
    mov      r2, r4                   @ 020220A4 0420a0e1
    mov      r3, sl                   @ 020220A8 0a30a0e1
    str      r1, [sp, #0x68]          @ 020220AC 68108de5
    str      r0, [sp, #0x64]          @ 020220B0 64008de5
    bl       sub_02022EC0             @ 020220B4 810300eb
    mov      r2, r0                   @ 020220B8 0020a0e1
    mov      r3, r1                   @ 020220BC 0130a0e1
    mov      r0, sb                   @ 020220C0 0900a0e1
    mov      r1, fp                   @ 020220C4 0b10a0e1
    bl       sub_02022EC0             @ 020220C8 7c0300eb
    mov      sb, r1                   @ 020220CC 0190a0e1
    mov      fp, r0                   @ 020220D0 00b0a0e1
    ldr      r2, [sp, #0x64]          @ 020220D4 64209de5
    ldr      r1, [pc, #-0x4b4]        @ 020220D8 b4141fe5
    ldr      r3, [sp, #0x68]          @ 020220DC 68309de5
    mov      r0, #0xe0000000          @ 020220E0 0e02a0e3
    bl       sub_02023274             @ 020220E4 620400eb
    mov      r4, r0                   @ 020220E8 0040a0e1
    mov      sl, r1                   @ 020220EC 01a0a0e1
    ldr      r0, [pc, #-0x4c8]        @ 020220F0 c8041fe5
    ldr      r1, [pc, #-0x4c8]        @ 020220F4 c8141fe5
    ldr      r2, [sp, #0x64]          @ 020220F8 64209de5
    ldr      r3, [sp, #0x68]          @ 020220FC 68309de5
    bl       sub_02023274             @ 02022100 5b0400eb
    mov      r2, fp                   @ 02022104 0b20a0e1
    mov      r3, sb                   @ 02022108 0930a0e1
    mov      fp, r0                   @ 0202210C 00b0a0e1
    mov      sb, r1                   @ 02022110 0190a0e1
    ldr      r1, [pc, #-0x4f0]        @ 02022114 f0141fe5
    ldr      r0, [pc, #-0x4e8]        @ 02022118 e8041fe5
    bl       sub_02023274             @ 0202211C 540400eb
    mov      r2, r0                   @ 02022120 0020a0e1
    mov      r3, r1                   @ 02022124 0130a0e1
    mov      r0, fp                   @ 02022128 0b00a0e1
    mov      r1, sb                   @ 0202212C 0910a0e1
    bl       sub_02022B90             @ 02022130 960200eb
    mov      r2, r0                   @ 02022134 0020a0e1
    ldr      r0, [pc, #-0x504]        @ 02022138 04051fe5 | ptr 0x0211BF3C
    mov      r3, r1                   @ 0202213C 0130a0e1
    add      r1, r0, r8, lsl #3       @ 02022140 881180e0
    ldm      r1, {r0, r1}             @ 02022144 030091e8
    bl       sub_02022B90             @ 02022148 900200eb
    mov      sb, r0                   @ 0202214C 0090a0e1
    mov      r0, r6                   @ 02022150 0600a0e1
    mov      r6, r1                   @ 02022154 0160a0e1
    bl       sub_020236DC             @ 02022158 5f0500eb
    str      r0, [sp, #0x4c]          @ 0202215C 4c008de5
    str      r1, [sp, #0x50]          @ 02022160 50108de5
    mov      r0, r4                   @ 02022164 0400a0e1
    mov      r1, sl                   @ 02022168 0a10a0e1
    mov      r2, sb                   @ 0202216C 0920a0e1
    mov      r3, r6                   @ 02022170 0630a0e1
    bl       sub_02022B90             @ 02022174 850200eb

@ ======================================================================
@ sub_02022178  [thumb]  addr=0x02022178 size=0x20C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022EC0, sub_02023274, sub_02022B90, sub_02022384, sub_02023758, sub_02022448
@   - Called from 0 known site(s)
@ ======================================================================
sub_02022178:
    .thumb
    push     {r6, lr}                 @ 02022178 40b5
    b        loc_02021BBC             @ 0202217A 1fe5
    .word    0xE08B3188          @ 0202217C
    .word    0xE893000C          @ 02022180
    .word    0xEB000281          @ 02022184
    .word    0xE1A02000          @ 02022188
    .word    0xE1A03001          @ 0202218C
    .word    0xE59D004C          @ 02022190
    .word    0xE59D1050          @ 02022194
    .word    0xEB00027C          @ 02022198
    .word    0xE3A00000          @ 0202219C
    .word    0xE59D204C          @ 020221A0
    .word    0xE59D3050          @ 020221A4
    .word    0xE58D1058          @ 020221A8
    .word    0xE58D0054          @ 020221AC
    .word    0xEB000342          @ 020221B0
    .word    0xE08B3188          @ 020221B4
    .word    0xE893000C          @ 020221B8
    .word    0xEB00033F          @ 020221BC
    .word    0xE1A02004          @ 020221C0
    .word    0xE1A0300A          @ 020221C4
    .word    0xEB00033C          @ 020221C8
    .word    0xE1A02000          @ 020221CC
    .word    0xE1A03001          @ 020221D0
    .word    0xE1A00009          @ 020221D4
    .word    0xE1A01006          @ 020221D8
    .arm
loc_020221DC:
    bl       sub_02022EC0             @ 020221DC 370300eb
    mov      r4, r0                   @ 020221E0 0040a0e1
    mov      r6, r1                   @ 020221E4 0160a0e1
    sub      r0, r5, #1               @ 020221E8 010045e2
    orrs     r0, r7, r0               @ 020221EC 000097e1
    ldr      r1, [sp, #0xac]          @ 020221F0 ac109de5
    ldr      r7, [pc, #-0x648]        @ 020221F4 48761fe5
    mov      r2, #0                   @ 020221F8 0020a0e3
    ldr      r0, [sp, #0xa8]          @ 020221FC a8009de5
    mov      r3, r1                   @ 02022200 0130a0e1
    mov      r8, #0                   @ 02022204 0080a0e3
    subeq    r7, r7, #0x80000000      @ 02022208 02714702
    str      r1, [sp, #0x60]          @ 0202220C 60108de5
    str      r2, [sp, #0x5c]          @ 02022210 5c208de5
    bl       sub_02022EC0             @ 02022214 290300eb
    mov      r2, r0                   @ 02022218 0020a0e1
    mov      r3, r1                   @ 0202221C 0130a0e1
    ldr      r0, [sp, #0x54]          @ 02022220 54009de5
    ldr      r1, [sp, #0x58]          @ 02022224 58109de5
    bl       sub_02023274             @ 02022228 110400eb
    mov      r5, r0                   @ 0202222C 0050a0e1
    mov      sb, r1                   @ 02022230 0190a0e1
    ldr      r0, [sp, #0xa8]          @ 02022234 a8009de5
    ldr      r1, [sp, #0xac]          @ 02022238 ac109de5
    mov      r2, r4                   @ 0202223C 0420a0e1
    mov      r3, r6                   @ 02022240 0630a0e1
    bl       sub_02023274             @ 02022244 0a0400eb
    mov      r2, r0                   @ 02022248 0020a0e1
    mov      r3, r1                   @ 0202224C 0130a0e1
    mov      r0, r5                   @ 02022250 0500a0e1
    mov      r1, sb                   @ 02022254 0910a0e1
    bl       sub_02022B90             @ 02022258 4c0200eb
    mov      r5, r0                   @ 0202225C 0050a0e1
    mov      sb, r1                   @ 02022260 0190a0e1
    ldr      r0, [sp, #0x5c]          @ 02022264 5c009de5
    ldr      r1, [sp, #0x60]          @ 02022268 60109de5
    ldr      r2, [sp, #0x54]          @ 0202226C 54209de5
    ldr      r3, [sp, #0x58]          @ 02022270 58309de5
    bl       sub_02023274             @ 02022274 fe0300eb
    mov      r2, r0                   @ 02022278 0020a0e1
    mov      r3, r1                   @ 0202227C 0130a0e1
    mov      r0, r5                   @ 02022280 0500a0e1
    mov      r1, sb                   @ 02022284 0910a0e1
    str      r2, [sp, #0x64]          @ 02022288 64208de5
    str      r3, [sp, #0x68]          @ 0202228C 68308de5
    bl       sub_02022B90             @ 02022290 3e0200eb
    mov      r4, r1                   @ 02022294 0140a0e1
    ldr      r2, [pc, #-0x65c]        @ 02022298 5c261fe5
    str      r0, [sp, #0x74]          @ 0202229C 74008de5
    str      r4, [sp, #0x78]          @ 020222A0 78408de5
    cmp      r4, r2                   @ 020222A4 020054e1
    blt      sub_02022384             @ 020222A8 350000ba
    add      r1, r4, #0xf700000       @ 020222AC f71684e2
    add      r1, r1, #0xb0000000      @ 020222B0 0b1281e2
    orrs     r0, r1, r0               @ 020222B4 000091e1
    beq      loc_020222FC             @ 020222B8 0f00000a
    ldr      r5, [pc, #-0x67c]        @ 020222BC 7c561fe5
    ldr      r4, [pc, #-0x67c]        @ 020222C0 7c461fe5
    mov      r0, r5                   @ 020222C4 0500a0e1
    mov      r1, r4                   @ 020222C8 0410a0e1
    mov      r2, r8                   @ 020222CC 0820a0e1
    mov      r3, r7                   @ 020222D0 0730a0e1
    bl       sub_02023274             @ 020222D4 e60300eb
    mov      r2, r0                   @ 020222D8 0020a0e1
    mov      r3, r1                   @ 020222DC 0130a0e1
    mov      r0, r5                   @ 020222E0 0500a0e1
    mov      r1, r4                   @ 020222E4 0410a0e1
    bl       sub_02023274             @ 020222E8 e10300eb
    add      sp, sp, #0x7c            @ 020222EC 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020222F0 f04fbde8
    add      sp, sp, #0x10            @ 020222F4 10d08de2
    bx       lr                       @ 020222F8 1eff2fe1
loc_020222FC:
    ldr      r0, [pc, #-0x718]        @ 020222FC 18071fe5
    ldr      r1, [pc, #-0x6b8]        @ 02022300 b8161fe5
    mov      r2, r5                   @ 02022304 0520a0e1
    mov      r3, sb                   @ 02022308 0930a0e1
    bl       sub_02022B90             @ 0202230C 1f0200eb
    mov      r6, r0                   @ 02022310 0060a0e1
    mov      sl, r1                   @ 02022314 01a0a0e1
    ldr      r0, [sp, #0x74]          @ 02022318 74009de5
    ldr      r2, [sp, #0x64]          @ 0202231C 64209de5
    ldr      r3, [sp, #0x68]          @ 02022320 68309de5
    mov      r1, r4                   @ 02022324 0410a0e1
    bl       sub_02022EC0             @ 02022328 e40200eb
    mov      r2, r0                   @ 0202232C 0020a0e1
    mov      r3, r1                   @ 02022330 0130a0e1
    mov      r0, r6                   @ 02022334 0600a0e1
    mov      r1, sl                   @ 02022338 0a10a0e1
    bl       sub_02023758             @ 0202233C 050500eb
    bls      sub_02022448             @ 02022340 4000009a
    ldr      r5, [pc, #-0x704]        @ 02022344 04571fe5
    ldr      r4, [pc, #-0x704]        @ 02022348 04471fe5
    mov      r0, r5                   @ 0202234C 0500a0e1
    mov      r1, r4                   @ 02022350 0410a0e1
    mov      r2, r8                   @ 02022354 0820a0e1
    mov      r3, r7                   @ 02022358 0730a0e1
    bl       sub_02023274             @ 0202235C c40300eb
    mov      r2, r0                   @ 02022360 0020a0e1
    mov      r3, r1                   @ 02022364 0130a0e1
    mov      r0, r5                   @ 02022368 0500a0e1
    mov      r1, r4                   @ 0202236C 0410a0e1
    bl       sub_02023274             @ 02022370 bf0300eb
    add      sp, sp, #0x7c            @ 02022374 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02022378 f04fbde8
    add      sp, sp, #0x10            @ 0202237C 10d08de2
    bx       lr                       @ 02022380 1eff2fe1

@ ======================================================================
@ sub_02022384  [arm]  addr=0x02022384 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022448, sub_02023274, sub_02022EC0, sub_020237F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022384:
    .arm
    bic      r3, r4, #0x80000000      @ 02022384 0231c4e3
    add      r2, r2, #0xcc00          @ 02022388 332b82e2
    cmp      r3, r2                   @ 0202238C 020053e1
    blt      sub_02022448             @ 02022390 2c0000ba
    ldr      r2, [pc, #-0x748]        @ 02022394 48271fe5
    add      r2, r4, r2               @ 02022398 022084e0
    orrs     r2, r2, r0               @ 0202239C 002092e1
    beq      loc_020223E4             @ 020223A0 0f00000a
    ldr      r5, [pc, #-0x754]        @ 020223A4 54571fe5
    ldr      r4, [pc, #-0x754]        @ 020223A8 54471fe5
    mov      r0, r5                   @ 020223AC 0500a0e1
    mov      r1, r4                   @ 020223B0 0410a0e1
    mov      r2, r8                   @ 020223B4 0820a0e1
    mov      r3, r7                   @ 020223B8 0730a0e1
    bl       sub_02023274             @ 020223BC ac0300eb
    mov      r2, r0                   @ 020223C0 0020a0e1
    mov      r3, r1                   @ 020223C4 0130a0e1
    mov      r0, r5                   @ 020223C8 0500a0e1
    mov      r1, r4                   @ 020223CC 0410a0e1
    bl       sub_02023274             @ 020223D0 a70300eb
    add      sp, sp, #0x7c            @ 020223D4 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020223D8 f04fbde8
    add      sp, sp, #0x10            @ 020223DC 10d08de2
    bx       lr                       @ 020223E0 1eff2fe1
loc_020223E4:
    ldr      r2, [sp, #0x64]          @ 020223E4 64209de5
    ldr      r3, [sp, #0x68]          @ 020223E8 68309de5
    bl       sub_02022EC0             @ 020223EC b30200eb
    mov      r2, r0                   @ 020223F0 0020a0e1
    mov      r3, r1                   @ 020223F4 0130a0e1
    mov      r0, r5                   @ 020223F8 0500a0e1
    mov      r1, sb                   @ 020223FC 0910a0e1
    bl       sub_020237F0             @ 02022400 fa0400eb
    bhi      sub_02022448             @ 02022404 0f00008a
    ldr      r5, [pc, #-0x7b8]        @ 02022408 b8571fe5
    ldr      r4, [pc, #-0x7b8]        @ 0202240C b8471fe5
    mov      r0, r5                   @ 02022410 0500a0e1
    mov      r1, r4                   @ 02022414 0410a0e1
    mov      r2, r8                   @ 02022418 0820a0e1
    mov      r3, r7                   @ 0202241C 0730a0e1
    bl       sub_02023274             @ 02022420 930300eb
    mov      r2, r0                   @ 02022424 0020a0e1
    mov      r3, r1                   @ 02022428 0130a0e1
    mov      r0, r5                   @ 0202242C 0500a0e1
    mov      r1, r4                   @ 02022430 0410a0e1
    bl       sub_02023274             @ 02022434 8e0300eb
    add      sp, sp, #0x7c            @ 02022438 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202243C f04fbde8
    add      sp, sp, #0x10            @ 02022440 10d08de2
    bx       lr                       @ 02022444 1eff2fe1

@ ======================================================================
@ sub_02022448  [arm]  addr=0x02022448 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020224C4, sub_02022EC0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02022448:
    .arm
    ldr      r0, [pc, #-0x890]        @ 02022448 90081fe5
    bic      r3, r4, #0x80000000      @ 0202244C 0231c4e3
    ldr      r1, [pc, #-0x894]        @ 02022450 94181fe5
    add      r2, r0, r3, asr #20      @ 02022454 432a80e0
    cmp      r3, r1                   @ 02022458 010053e1
    mov      r6, #0                   @ 0202245C 0060a0e3
    ble      sub_020224C4             @ 02022460 170000da
    mov      r1, #0x100000            @ 02022464 0116a0e3
    add      r2, r2, #1               @ 02022468 012082e2
    add      r2, r4, r1, asr r2       @ 0202246C 512284e0
    bic      r3, r2, #0x80000000      @ 02022470 0231c2e3
    add      r0, r0, r3, asr #20      @ 02022474 430a80e0
    sub      r3, r1, #1               @ 02022478 013041e2
    mvn      r3, r3, asr r0           @ 0202247C 5330e0e1
    sub      r1, r1, #1               @ 02022480 011041e2
    and      r1, r2, r1               @ 02022484 011002e0
    and      r2, r2, r3               @ 02022488 032002e0
    str      r2, [sp, #0x50]          @ 0202248C 50208de5
    str      r6, [sp, #0x4c]          @ 02022490 4c608de5
    orr      r1, r1, #0x100000        @ 02022494 011681e3
    rsb      r0, r0, #0x14            @ 02022498 140060e2
    asr      r6, r1, r0               @ 0202249C 5160a0e1
    cmp      r4, #0                   @ 020224A0 000054e3
    ldr      r0, [sp, #0x64]          @ 020224A4 64009de5
    ldr      r1, [sp, #0x68]          @ 020224A8 68109de5
    ldr      r2, [sp, #0x4c]          @ 020224AC 4c209de5
    ldr      r3, [sp, #0x50]          @ 020224B0 50309de5
    rsblt    r6, r6, #0               @ 020224B4 006066b2
    bl       sub_02022EC0             @ 020224B8 800200eb
    str      r0, [sp, #0x64]          @ 020224BC 64008de5
    str      r1, [sp, #0x68]          @ 020224C0 68108de5

@ ======================================================================
@ sub_020224C4  [arm]  addr=0x020224C4 size=0x2E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022B90, sub_02023274, sub_02022EC0, sub_0202513C, sub_020215EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020224C4:
    .arm
    ldr      r2, [sp, #0x64]          @ 020224C4 64209de5
    ldr      r3, [sp, #0x68]          @ 020224C8 68309de5
    mov      r0, r5                   @ 020224CC 0500a0e1
    mov      r1, sb                   @ 020224D0 0910a0e1
    bl       sub_02022B90             @ 020224D4 ad0100eb
    mov      r0, #0                   @ 020224D8 0000a0e3
    mov      r3, r1                   @ 020224DC 0130a0e1
    ldr      fp, [pc, #-0x888]        @ 020224E0 88b81fe5
    mov      r2, r0                   @ 020224E4 0020a0e1
    mov      r1, fp                   @ 020224E8 0b10a0e1
    str      r3, [sp, #0x50]          @ 020224EC 50308de5
    str      r2, [sp, #0x4c]          @ 020224F0 4c208de5
    bl       sub_02023274             @ 020224F4 5e0300eb
    mov      r4, r0                   @ 020224F8 0040a0e1
    mov      sl, r1                   @ 020224FC 01a0a0e1
    ldr      r0, [sp, #0x4c]          @ 02022500 4c009de5
    ldr      r1, [sp, #0x50]          @ 02022504 50109de5
    ldr      r2, [sp, #0x64]          @ 02022508 64209de5
    ldr      r3, [sp, #0x68]          @ 0202250C 68309de5
    bl       sub_02022EC0             @ 02022510 6a0200eb
    mov      r2, r0                   @ 02022514 0020a0e1
    mov      r3, r1                   @ 02022518 0130a0e1
    mov      r0, r5                   @ 0202251C 0500a0e1
    mov      r1, sb                   @ 02022520 0910a0e1
    bl       sub_02022EC0             @ 02022524 650200eb
    mov      r2, r0                   @ 02022528 0020a0e1
    mov      r3, r1                   @ 0202252C 0130a0e1
    ldr      r0, [pc, #-0x8d4]        @ 02022530 d4081fe5
    sub      r1, fp, #1               @ 02022534 01104be2
    bl       sub_02023274             @ 02022538 4d0300eb
    mov      r5, r0                   @ 0202253C 0050a0e1
    mov      sb, r1                   @ 02022540 0190a0e1
    ldr      r0, [pc, #-0x8e4]        @ 02022544 e4081fe5
    ldr      r1, [pc, #-0x8e4]        @ 02022548 e4181fe5
    ldr      r2, [sp, #0x4c]          @ 0202254C 4c209de5
    ldr      r3, [sp, #0x50]          @ 02022550 50309de5
    bl       sub_02023274             @ 02022554 460300eb
    mov      r2, r0                   @ 02022558 0020a0e1
    mov      r3, r1                   @ 0202255C 0130a0e1
    mov      r0, r5                   @ 02022560 0500a0e1
    mov      r1, sb                   @ 02022564 0910a0e1
    bl       sub_02022B90             @ 02022568 880100eb
    mov      r5, r0                   @ 0202256C 0050a0e1
    mov      sb, r1                   @ 02022570 0190a0e1
    mov      r0, r4                   @ 02022574 0400a0e1
    mov      r1, sl                   @ 02022578 0a10a0e1
    mov      r2, r5                   @ 0202257C 0520a0e1
    mov      r3, sb                   @ 02022580 0930a0e1
    bl       sub_02022B90             @ 02022584 810100eb
    mov      r2, r4                   @ 02022588 0420a0e1
    mov      r3, sl                   @ 0202258C 0a30a0e1
    str      r0, [sp, #0x74]          @ 02022590 74008de5
    str      r1, [sp, #0x78]          @ 02022594 78108de5
    bl       sub_02022EC0             @ 02022598 480200eb
    mov      r2, r0                   @ 0202259C 0020a0e1
    mov      r3, r1                   @ 020225A0 0130a0e1
    mov      r0, r5                   @ 020225A4 0500a0e1
    mov      r1, sb                   @ 020225A8 0910a0e1
    bl       sub_02022EC0             @ 020225AC 430200eb
    mov      r5, r0                   @ 020225B0 0050a0e1
    mov      sb, r1                   @ 020225B4 0190a0e1
    ldr      r0, [sp, #0x74]          @ 020225B8 74009de5
    ldr      r1, [sp, #0x78]          @ 020225BC 78109de5
    mov      r2, r0                   @ 020225C0 0020a0e1
    mov      r3, r1                   @ 020225C4 0130a0e1
    bl       sub_02023274             @ 020225C8 290300eb
    mov      r2, r0                   @ 020225CC 0020a0e1
    mov      r3, r1                   @ 020225D0 0130a0e1
    ldr      r0, [pc, #-0x96c]        @ 020225D4 6c091fe5
    ldr      r1, [pc, #-0x96c]        @ 020225D8 6c191fe5
    str      r2, [sp, #0x4c]          @ 020225DC 4c208de5
    str      r3, [sp, #0x50]          @ 020225E0 50308de5
    bl       sub_02023274             @ 020225E4 220300eb
    mov      r2, r0                   @ 020225E8 0020a0e1
    mov      r3, r1                   @ 020225EC 0130a0e1
    ldr      r0, [pc, #-0x980]        @ 020225F0 80091fe5
    ldr      r1, [pc, #-0x980]        @ 020225F4 80191fe5
    bl       sub_02022B90             @ 020225F8 640100eb
    mov      r2, r0                   @ 020225FC 0020a0e1
    mov      r3, r1                   @ 02022600 0130a0e1
    ldr      r0, [sp, #0x4c]          @ 02022604 4c009de5
    ldr      r1, [sp, #0x50]          @ 02022608 50109de5
    bl       sub_02023274             @ 0202260C 180300eb
    mov      r2, r0                   @ 02022610 0020a0e1
    mov      r3, r1                   @ 02022614 0130a0e1
    ldr      r0, [pc, #-0x9a0]        @ 02022618 a0091fe5
    ldr      r1, [pc, #-0x9a0]        @ 0202261C a0191fe5
    bl       sub_02022B90             @ 02022620 5a0100eb
    mov      r2, r0                   @ 02022624 0020a0e1
    mov      r3, r1                   @ 02022628 0130a0e1
    ldr      r0, [sp, #0x4c]          @ 0202262C 4c009de5
    ldr      r1, [sp, #0x50]          @ 02022630 50109de5
    bl       sub_02023274             @ 02022634 0e0300eb
    mov      r2, r0                   @ 02022638 0020a0e1
    mov      r3, r1                   @ 0202263C 0130a0e1
    ldr      r0, [pc, #-0x9c0]        @ 02022640 c0091fe5
    ldr      r1, [pc, #-0x9c0]        @ 02022644 c0191fe5
    bl       sub_02022B90             @ 02022648 500100eb
    mov      r2, r0                   @ 0202264C 0020a0e1
    mov      r3, r1                   @ 02022650 0130a0e1
    ldr      r0, [sp, #0x4c]          @ 02022654 4c009de5
    ldr      r1, [sp, #0x50]          @ 02022658 50109de5
    bl       sub_02023274             @ 0202265C 040300eb
    mov      r2, r0                   @ 02022660 0020a0e1
    mov      r3, r1                   @ 02022664 0130a0e1
    ldr      r0, [pc, #-0x9e0]        @ 02022668 e0091fe5
    ldr      r1, [pc, #-0x9e0]        @ 0202266C e0191fe5
    bl       sub_02022B90             @ 02022670 460100eb
    mov      r2, r0                   @ 02022674 0020a0e1
    mov      r3, r1                   @ 02022678 0130a0e1
    ldr      r0, [sp, #0x4c]          @ 0202267C 4c009de5
    ldr      r1, [sp, #0x50]          @ 02022680 50109de5
    bl       sub_02023274             @ 02022684 fa0200eb
    mov      r2, r0                   @ 02022688 0020a0e1
    mov      r3, r1                   @ 0202268C 0130a0e1
    ldr      r0, [sp, #0x74]          @ 02022690 74009de5
    ldr      r1, [sp, #0x78]          @ 02022694 78109de5
    bl       sub_02022EC0             @ 02022698 080200eb
    mov      r2, r0                   @ 0202269C 0020a0e1
    mov      r3, r1                   @ 020226A0 0130a0e1
    ldr      r0, [sp, #0x74]          @ 020226A4 74009de5
    ldr      r1, [sp, #0x78]          @ 020226A8 78109de5
    str      r2, [sp, #0x54]          @ 020226AC 54208de5
    str      r3, [sp, #0x58]          @ 020226B0 58308de5
    bl       sub_02023274             @ 020226B4 ee0200eb
    mov      r4, r0                   @ 020226B8 0040a0e1
    mov      sl, r1                   @ 020226BC 01a0a0e1
    mov      fp, #0x40000000          @ 020226C0 01b1a0e3
    ldr      r0, [sp, #0x54]          @ 020226C4 54009de5
    ldr      r1, [sp, #0x58]          @ 020226C8 58109de5
    mov      r2, #0                   @ 020226CC 0020a0e3
    mov      r3, fp                   @ 020226D0 0b30a0e1
    bl       sub_02022EC0             @ 020226D4 f90100eb
    mov      r2, r0                   @ 020226D8 0020a0e1
    mov      r3, r1                   @ 020226DC 0130a0e1
    mov      r0, r4                   @ 020226E0 0400a0e1
    mov      r1, sl                   @ 020226E4 0a10a0e1
    bl       sub_0202513C             @ 020226E8 930a00eb
    mov      r4, r0                   @ 020226EC 0040a0e1
    mov      sl, r1                   @ 020226F0 01a0a0e1
    ldr      r0, [sp, #0x74]          @ 020226F4 74009de5
    ldr      r1, [sp, #0x78]          @ 020226F8 78109de5
    mov      r2, r5                   @ 020226FC 0520a0e1
    mov      r3, sb                   @ 02022700 0930a0e1
    bl       sub_02023274             @ 02022704 da0200eb
    mov      r2, r0                   @ 02022708 0020a0e1
    mov      r3, r1                   @ 0202270C 0130a0e1
    mov      r0, r5                   @ 02022710 0500a0e1
    mov      r1, sb                   @ 02022714 0910a0e1
    bl       sub_02022B90             @ 02022718 1c0100eb
    mov      r2, r0                   @ 0202271C 0020a0e1
    mov      r3, r1                   @ 02022720 0130a0e1
    mov      r0, r4                   @ 02022724 0400a0e1
    mov      r1, sl                   @ 02022728 0a10a0e1
    bl       sub_02022EC0             @ 0202272C e30100eb
    ldr      r2, [sp, #0x74]          @ 02022730 74209de5
    ldr      r3, [sp, #0x78]          @ 02022734 78309de5
    bl       sub_02022EC0             @ 02022738 e00100eb
    mov      r2, r0                   @ 0202273C 0020a0e1
    mov      r3, r1                   @ 02022740 0130a0e1
    mov      r0, #0                   @ 02022744 0000a0e3
    sub      r1, fp, #0x100000        @ 02022748 01164be2
    bl       sub_02022EC0             @ 0202274C db0100eb
    add      r3, r1, r6, lsl #20      @ 02022750 063a81e0
    asr      r2, r3, #0x14            @ 02022754 432aa0e1
    str      r0, [sp, #0x74]          @ 02022758 74008de5
    cmp      r2, #0                   @ 0202275C 000052e3
    str      r1, [sp, #0x78]          @ 02022760 78108de5
    addgt    r0, sp, #0x74            @ 02022764 74008dc2
    strgt    r3, [r0, #4]             @ 02022768 043080c5
    bgt      loc_02022780             @ 0202276C 030000ca
    mov      r2, r6                   @ 02022770 0620a0e1
    bl       sub_020215EC             @ 02022774 9cfbffeb
    str      r0, [sp, #0x74]          @ 02022778 74008de5
    str      r1, [sp, #0x78]          @ 0202277C 78108de5
loc_02022780:
    ldr      r2, [sp, #0x74]          @ 02022780 74209de5
    ldr      r3, [sp, #0x78]          @ 02022784 78309de5
    mov      r0, r8                   @ 02022788 0800a0e1
    mov      r1, r7                   @ 0202278C 0710a0e1
    bl       sub_02023274             @ 02022790 b70200eb
    add      sp, sp, #0x7c            @ 02022794 7cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02022798 f04fbde8
    add      sp, sp, #0x10            @ 0202279C 10d08de2
    bx       lr                       @ 020227A0 1eff2fe1

@ ======================================================================
@ sub_020227A4  [arm]  addr=0x020227A4 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020227A4:
    .arm
    push     {r0, r1, r2, r3}         @ 020227A4 0f002de9
    ldr      r1, [sp, #4]             @ 020227A8 04109de5
    ldr      r0, [sp, #0xc]           @ 020227AC 0c009de5
    bic      r1, r1, #0x80000000      @ 020227B0 0211c1e3
    and      r0, r0, #0x80000000      @ 020227B4 020100e2
    orr      r1, r1, r0               @ 020227B8 001081e1
    ldr      r0, [sp]                 @ 020227BC 00009de5
    str      r1, [sp, #4]             @ 020227C0 04108de5
    add      sp, sp, #0x10            @ 020227C4 10d08de2
    bx       lr                       @ 020227C8 1eff2fe1

@ ======================================================================
@ sub_020227CC  [arm]  addr=0x020227CC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020227CC:
    .arm
    push     {r0, r1, r2, r3}         @ 020227CC 0f002de9
    add      r2, sp, #0               @ 020227D0 00208de2
    ldr      r1, [r2, #4]             @ 020227D4 041092e5
    ldr      r0, [sp]                 @ 020227D8 00009de5
    bic      r1, r1, #0x80000000      @ 020227DC 0211c1e3
    str      r1, [r2, #4]             @ 020227E0 041082e5
    add      sp, sp, #0x10            @ 020227E4 10d08de2
    bx       lr                       @ 020227E8 1eff2fe1

@ ======================================================================
@ sub_020227EC  [arm]  addr=0x020227EC size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023274
@   - Called from 2 known site(s)
@ ======================================================================
sub_020227EC:
    .arm
    push     {r0, r1, r2, r3}         @ 020227EC 0f002de9
    push     {r3, r4, r5, lr}         @ 020227F0 38402de9
    ldr      r1, [sp, #0x14]          @ 020227F4 14109de5
    ldr      r0, [pc, #0x9c]          @ 020227F8 9c009fe5
    bic      r3, r1, #0x80000000      @ 020227FC 0231c1e3
    mov      r4, r2                   @ 02022800 0240a0e1
    mov      r5, #0                   @ 02022804 0050a0e3
    str      r5, [r4]                 @ 02022808 005084e5
    cmp      r3, r0                   @ 0202280C 000053e1
    ldr      r0, [sp, #0x10]          @ 02022810 10009de5
    bge      loc_02022820             @ 02022814 010000aa
    orrs     r0, r3, r0               @ 02022818 000093e1
    bne      loc_02022834             @ 0202281C 0400001a
loc_02022820:
    ldr      r0, [sp, #0x10]          @ 02022820 10009de5
    ldr      r1, [sp, #0x14]          @ 02022824 14109de5
    pop      {r3, r4, r5, lr}         @ 02022828 3840bde8
    add      sp, sp, #0x10            @ 0202282C 10d08de2
    bx       lr                       @ 02022830 1eff2fe1
loc_02022834:
    cmp      r3, #0x100000            @ 02022834 010653e3
    bge      loc_02022864             @ 02022838 090000aa
    ldr      r0, [sp, #0x10]          @ 0202283C 10009de5
    ldr      r1, [sp, #0x14]          @ 02022840 14109de5
    ldr      r3, [pc, #0x54]          @ 02022844 54309fe5
    mov      r2, r5                   @ 02022848 0520a0e1
    bl       sub_02023274             @ 0202284C 880200eb
    sub      r2, r5, #0x36            @ 02022850 362045e2
    str      r0, [sp, #0x10]          @ 02022854 10008de5
    str      r1, [sp, #0x14]          @ 02022858 14108de5
    str      r2, [r4]                 @ 0202285C 002084e5
    bic      r3, r1, #0x80000000      @ 02022860 0231c1e3
loc_02022864:
    ldr      r2, [pc, #0x38]          @ 02022864 38209fe5
    ldr      r0, [pc, #0x38]          @ 02022868 38009fe5
    and      r1, r1, r2               @ 0202286C 021001e0
    orr      r1, r1, #0xfe00000       @ 02022870 fe1681e3
    orr      r1, r1, #0x30000000      @ 02022874 031281e3
    ldr      r2, [r4]                 @ 02022878 002094e5
    add      r0, r0, r3, asr #20      @ 0202287C 430a80e0
    add      r2, r2, r0               @ 02022880 002082e0
    ldr      r0, [sp, #0x10]          @ 02022884 10009de5
    str      r2, [r4]                 @ 02022888 002084e5
    str      r1, [sp, #0x14]          @ 0202288C 14108de5
    pop      {r3, r4, r5, lr}         @ 02022890 3840bde8
    add      sp, sp, #0x10            @ 02022894 10d08de2
    bx       lr                       @ 02022898 1eff2fe1
    .word    0x7FF00000          @ 0202289C
    .word    0x43500000          @ 020228A0
    .word    0x800FFFFF          @ 020228A4
    .word    0xFFFFFC02          @ 020228A8

@ ======================================================================
@ sub_020228AC  [arm]  addr=0x020228AC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201C470, sub_020228E8, sub_02023930
@   - Called from 3 known site(s)
@ ======================================================================
sub_020228AC:
    .arm
    push     {r0, r1, r2, r3}         @ 020228AC 0f002de9
    push     {r4, r5, r6, lr}         @ 020228B0 70402de9
    ldr      r0, [sp, #0x10]          @ 020228B4 10009de5
    ldr      r1, [sp, #0x14]          @ 020228B8 14109de5
    mov      r4, r2                   @ 020228BC 0240a0e1
    bl       sub_0201C470             @ 020228C0 eae6ffeb
    cmp      r0, #2                   @ 020228C4 020050e3
    ble      sub_020228E8             @ 020228C8 060000da
    mov      r6, #0                   @ 020228CC 0060a0e3
    ldr      r2, [sp, #0x10]          @ 020228D0 10209de5
    ldr      r3, [sp, #0x14]          @ 020228D4 14309de5
    mov      r0, r6                   @ 020228D8 0600a0e1
    mov      r1, r6                   @ 020228DC 0610a0e1
    bl       sub_02023930             @ 020228E0 120400eb
    bne      loc_020228FC             @ 020228E4 0400001a

@ ======================================================================
@ sub_020228E8  [arm]  addr=0x020228E8 size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023274, sub_02022B90, sub_020229FC, sub_020227A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020228E8:
    .arm
    ldr      r0, [sp, #0x10]          @ 020228E8 10009de5
    ldr      r1, [sp, #0x14]          @ 020228EC 14109de5
    pop      {r4, r5, r6, lr}         @ 020228F0 7040bde8
    add      sp, sp, #0x10            @ 020228F4 10d08de2
    bx       lr                       @ 020228F8 1eff2fe1
loc_020228FC:
    ldr      r3, [sp, #0x14]          @ 020228FC 14309de5
    ldr      r5, [pc, #0x1d8]         @ 02022900 d8519fe5
    ldr      r1, [sp, #0x10]          @ 02022904 10109de5
    and      r0, r3, r5               @ 02022908 050003e0
    asrs     ip, r0, #0x14            @ 0202290C 40cab0e1
    bne      loc_02022984             @ 02022910 1b00001a
    bic      r0, r3, #0x80000000      @ 02022914 0201c3e3
    orrs     r0, r1, r0               @ 02022918 000091e1
    ldreq    r0, [sp, #0x10]          @ 0202291C 10009d05
    ldreq    r1, [sp, #0x14]          @ 02022920 14109d05
    popeq    {r4, r5, r6, lr}         @ 02022924 7040bd08
    addeq    sp, sp, #0x10            @ 02022928 10d08d02
    bxeq     lr                       @ 0202292C 1eff2f01
    ldr      r0, [sp, #0x10]          @ 02022930 10009de5
    ldr      r1, [sp, #0x14]          @ 02022934 14109de5
    ldr      r3, [pc, #0x1a4]         @ 02022938 a4319fe5
    mov      r2, r6                   @ 0202293C 0620a0e1
    bl       sub_02023274             @ 02022940 4b0200eb
    mov      r3, r1                   @ 02022944 0130a0e1
    and      r5, r3, r5               @ 02022948 055003e0
    ldr      r1, [pc, #0x194]         @ 0202294C 94119fe5
    mov      r2, r0                   @ 02022950 0020a0e1
    asr      r0, r5, #0x14            @ 02022954 450aa0e1
    str      r2, [sp, #0x10]          @ 02022958 10208de5
    str      r3, [sp, #0x14]          @ 0202295C 14308de5
    cmp      r4, r1                   @ 02022960 010054e1
    sub      ip, r0, #0x36            @ 02022964 36c040e2
    bge      loc_02022984             @ 02022968 050000aa
    ldr      r0, [pc, #0x178]         @ 0202296C 78019fe5
    ldr      r1, [pc, #0x178]         @ 02022970 78119fe5
    bl       sub_02023274             @ 02022974 3e0200eb
    pop      {r4, r5, r6, lr}         @ 02022978 7040bde8
    add      sp, sp, #0x10            @ 0202297C 10d08de2
    bx       lr                       @ 02022980 1eff2fe1
loc_02022984:
    ldr      r0, [pc, #0x168]         @ 02022984 68019fe5
    cmp      ip, r0                   @ 02022988 00005ce1
    bne      loc_020229B0             @ 0202298C 0700001a
    ldr      r0, [sp, #0x10]          @ 02022990 10009de5
    ldr      r1, [sp, #0x14]          @ 02022994 14109de5
    mov      r2, r0                   @ 02022998 0020a0e1
    mov      r3, r1                   @ 0202299C 0130a0e1
    bl       sub_02022B90             @ 020229A0 7a0000eb
    pop      {r4, r5, r6, lr}         @ 020229A4 7040bde8
    add      sp, sp, #0x10            @ 020229A8 10d08de2
    bx       lr                       @ 020229AC 1eff2fe1
loc_020229B0:
    add      r2, ip, r4               @ 020229B0 04208ce0
    sub      r0, r0, #1               @ 020229B4 010040e2
    cmp      r2, r0                   @ 020229B8 000052e1
    ble      sub_020229FC             @ 020229BC 0e0000da
    ldr      r5, [pc, #0x130]         @ 020229C0 30519fe5
    ldr      r4, [pc, #0x130]         @ 020229C4 30419fe5
    ldr      r2, [sp, #0x10]          @ 020229C8 10209de5
    ldr      r3, [sp, #0x14]          @ 020229CC 14309de5
    mov      r0, r5                   @ 020229D0 0500a0e1
    mov      r1, r4                   @ 020229D4 0410a0e1
    bl       sub_020227A4             @ 020229D8 71ffffeb
    mov      r2, r0                   @ 020229DC 0020a0e1
    mov      r3, r1                   @ 020229E0 0130a0e1
    mov      r0, r5                   @ 020229E4 0500a0e1
    mov      r1, r4                   @ 020229E8 0410a0e1
    bl       sub_02023274             @ 020229EC 200200eb
    pop      {r4, r5, r6, lr}         @ 020229F0 7040bde8
    add      sp, sp, #0x10            @ 020229F4 10d08de2
    bx       lr                       @ 020229F8 1eff2fe1

@ ======================================================================
@ sub_020229FC  [arm]  addr=0x020229FC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022A24
@   - Called from 1 known site(s)
@ ======================================================================
sub_020229FC:
    .arm
    cmp      r2, #0                   @ 020229FC 000052e3
    ble      sub_02022A24             @ 02022A00 070000da
    ldr      r1, [pc, #0xf4]          @ 02022A04 f4109fe5
    ldr      r0, [sp, #0x10]          @ 02022A08 10009de5
    and      r1, r3, r1               @ 02022A0C 011003e0
    orr      r1, r1, r2, lsl #20      @ 02022A10 021a81e1
    str      r1, [sp, #0x14]          @ 02022A14 14108de5
    pop      {r4, r5, r6, lr}         @ 02022A18 7040bde8
    add      sp, sp, #0x10            @ 02022A1C 10d08de2
    bx       lr                       @ 02022A20 1eff2fe1

@ ======================================================================
@ sub_02022A24  [arm]  addr=0x02022A24 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022A74, sub_020227A4, sub_02023274
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022A24:
    .arm
    cmn      r2, #0x36                @ 02022A24 360072e3
    bgt      loc_02022AB0             @ 02022A28 200000ca
    ldr      r0, [pc, #0xd0]          @ 02022A2C d0009fe5
    cmp      r4, r0                   @ 02022A30 000054e1
    ble      sub_02022A74             @ 02022A34 0e0000da
    ldr      r5, [pc, #0xb8]          @ 02022A38 b8509fe5
    ldr      r4, [pc, #0xb8]          @ 02022A3C b8409fe5
    ldr      r2, [sp, #0x10]          @ 02022A40 10209de5
    ldr      r3, [sp, #0x14]          @ 02022A44 14309de5
    mov      r0, r5                   @ 02022A48 0500a0e1
    mov      r1, r4                   @ 02022A4C 0410a0e1
    bl       sub_020227A4             @ 02022A50 53ffffeb
    mov      r2, r0                   @ 02022A54 0020a0e1
    mov      r3, r1                   @ 02022A58 0130a0e1
    mov      r0, r5                   @ 02022A5C 0500a0e1
    mov      r1, r4                   @ 02022A60 0410a0e1
    bl       sub_02023274             @ 02022A64 020200eb
    pop      {r4, r5, r6, lr}         @ 02022A68 7040bde8
    add      sp, sp, #0x10            @ 02022A6C 10d08de2
    bx       lr                       @ 02022A70 1eff2fe1

@ ======================================================================
@ sub_02022A74  [arm]  addr=0x02022A74 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020227A4, sub_02023274
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022A74:
    .arm
    ldr      r5, [pc, #0x70]          @ 02022A74 70509fe5
    ldr      r4, [pc, #0x70]          @ 02022A78 70409fe5
    ldr      r2, [sp, #0x10]          @ 02022A7C 10209de5
    ldr      r3, [sp, #0x14]          @ 02022A80 14309de5
    mov      r0, r5                   @ 02022A84 0500a0e1
    mov      r1, r4                   @ 02022A88 0410a0e1
    bl       sub_020227A4             @ 02022A8C 44ffffeb
    mov      r2, r0                   @ 02022A90 0020a0e1
    mov      r3, r1                   @ 02022A94 0130a0e1
    mov      r0, r5                   @ 02022A98 0500a0e1
    mov      r1, r4                   @ 02022A9C 0410a0e1
    bl       sub_02023274             @ 02022AA0 f30100eb
    pop      {r4, r5, r6, lr}         @ 02022AA4 7040bde8
    add      sp, sp, #0x10            @ 02022AA8 10d08de2
    bx       lr                       @ 02022AAC 1eff2fe1
loc_02022AB0:
    ldr      r0, [pc, #0x48]          @ 02022AB0 48009fe5
    add      r1, r2, #0x36            @ 02022AB4 361082e2
    and      r0, r3, r0               @ 02022AB8 000003e0
    orr      r3, r0, r1, lsl #20      @ 02022ABC 013a80e1
    ldr      r2, [sp, #0x10]          @ 02022AC0 10209de5
    ldr      r1, [pc, #0x3c]          @ 02022AC4 3c109fe5
    mov      r0, #0                   @ 02022AC8 0000a0e3
    str      r3, [sp, #0x14]          @ 02022ACC 14308de5
    bl       sub_02023274             @ 02022AD0 e70100eb
    pop      {r4, r5, r6, lr}         @ 02022AD4 7040bde8
    add      sp, sp, #0x10            @ 02022AD8 10d08de2
    bx       lr                       @ 02022ADC 1eff2fe1
    .word    0x7FF00000          @ 02022AE0
    .word    0x43500000          @ 02022AE4
    .word    0xFFFF3CB0          @ 02022AE8
    .word    0xC2F8F359          @ 02022AEC
    .word    0x01A56E1F          @ 02022AF0
    .word    0x000007FF          @ 02022AF4
    .word    0x8800759C          @ 02022AF8
    .word    0x7E37E43C          @ 02022AFC
    .word    0x800FFFFF          @ 02022B00
    .word    0x0000C350          @ 02022B04
    .word    0x3C900000          @ 02022B08

@ ======================================================================
@ thunk_02022B0C  [arm]  addr=0x02022B0C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02022B0C:
    .arm
    ldr      ip, [pc]                 @ 02022B0C 00c09fe5 | ptr 0x02021618
    bx       ip                       @ 02022B10 1cff2fe1
    .word    0x02021618          @ 02022B14

@ ======================================================================
@ sub_02022B18  [arm]  addr=0x02022B18 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022B34
@   - Called from 0 known site(s)
@ ======================================================================
sub_02022B18:
    .arm
    push     {r3, lr}                 @ 02022B18 08402de9
    ldr      r3, [pc, #0x50]          @ 02022B1C 50309fe5 | ptr 0x0211BD08
loc_02022B20:
    ldrb     r2, [r0], #1             @ 02022B20 0120d0e4
    cmp      r2, #0                   @ 02022B24 000052e3
    blt      sub_02022B34             @ 02022B28 010000ba
    cmp      r2, #0x80                @ 02022B2C 800052e3
    ldrblt   r2, [r3, r2]             @ 02022B30 0220d3b7

@ ======================================================================
@ sub_02022B34  [arm]  addr=0x02022B34 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022B4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022B34:
    .arm
    ldrb     lr, [r1], #1             @ 02022B34 01e0d1e4
    and      ip, r2, #0xff            @ 02022B38 ffc002e2
    cmp      lr, #0                   @ 02022B3C 00005ee3
    blt      sub_02022B4C             @ 02022B40 010000ba
    cmp      lr, #0x80                @ 02022B44 80005ee3
    ldrblt   lr, [r3, lr]             @ 02022B48 0ee0d3b7

@ ======================================================================
@ sub_02022B4C  [arm]  addr=0x02022B4C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022B4C:
    .arm
    and      r2, lr, #0xff            @ 02022B4C ff200ee2
    cmp      ip, r2                   @ 02022B50 02005ce1
    mvnlo    r0, #0                   @ 02022B54 0000e033
    poplo    {r3, pc}                 @ 02022B58 0880bd38
    movhi    r0, #1                   @ 02022B5C 0100a083
    pophi    {r3, pc}                 @ 02022B60 0880bd88
    cmp      ip, #0                   @ 02022B64 00005ce3
    bne      loc_02022B20             @ 02022B68 ecffff1a
    mov      r0, #0                   @ 02022B6C 0000a0e3
    pop      {r3, pc}                 @ 02022B70 0880bde8
    .word    0x0211BD08          @ 02022B74

@ ======================================================================
@ thunk_02022B78  [arm]  addr=0x02022B78 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02022B78:
    .arm
    ldr      ip, [pc]                 @ 02022B78 00c09fe5 | func pointer
    bx       ip                       @ 02022B7C 1cff2fe1
    .word    0x0201C344          @ 02022B80 | func pointer -> sub_0201C344

@ ======================================================================
@ thunk_02022B84  [arm]  addr=0x02022B84 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02022B84:
    .arm
    ldr      ip, [pc]                 @ 02022B84 00c09fe5 | func pointer
    bx       ip                       @ 02022B88 1cff2fe1
    .word    0x02022B18          @ 02022B8C | func pointer -> sub_02022B18

@ ======================================================================
@ sub_02022B90  [arm]  addr=0x02022B90 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022C30, sub_02022C74
@   - Called from 9 known site(s)
@ ======================================================================
sub_02022B90:
    .arm
    push     {r4, lr}                 @ 02022B90 10402de9
    eors     ip, r1, r3               @ 02022B94 03c031e0
    eormi    r3, r3, #0x80000000      @ 02022B98 02312342
    bmi      loc_02022ED0             @ 02022B9C cb00004a
loc_02022BA0:
    subs     ip, r0, r2               @ 02022BA0 02c050e0
    sbcs     lr, r1, r3               @ 02022BA4 03e0d1e0
    bhs      loc_02022BBC             @ 02022BA8 0300002a
    adds     r2, r2, ip               @ 02022BAC 0c2092e0
    adc      r3, r3, lr               @ 02022BB0 0e30a3e0
    subs     r0, r0, ip               @ 02022BB4 0c0050e0
    sbc      r1, r1, lr               @ 02022BB8 0e10c1e0
loc_02022BBC:
    mov      lr, #0x80000000          @ 02022BBC 02e1a0e3
    lsr      ip, r1, #0x14            @ 02022BC0 21caa0e1
    orr      r1, lr, r1, lsl #11      @ 02022BC4 81158ee1
    orr      r1, r1, r0, lsr #21      @ 02022BC8 a01a81e1
    lsl      r0, r0, #0xb             @ 02022BCC 8005a0e1
    lsls     r4, ip, #0x15            @ 02022BD0 8c4ab0e1
    cmnne    r4, #0x200000            @ 02022BD4 02067413
    beq      loc_02022CB8             @ 02022BD8 3600000a
    lsr      r4, r3, #0x14            @ 02022BDC 234aa0e1
    orr      r3, lr, r3, lsl #11      @ 02022BE0 83358ee1
    orr      r3, r3, r2, lsr #21      @ 02022BE4 a23a83e1
    lsl      r2, r2, #0xb             @ 02022BE8 8225a0e1
    lsls     lr, r4, #0x15            @ 02022BEC 84eab0e1
    beq      loc_02022D00             @ 02022BF0 4200000a
loc_02022BF4:
    subs     r4, ip, r4               @ 02022BF4 04405ce0
    beq      loc_02022C4C             @ 02022BF8 1300000a
    cmp      r4, #0x20                @ 02022BFC 200054e3
    ble      sub_02022C30             @ 02022C00 0a0000da
    cmp      r4, #0x38                @ 02022C04 380054e3
    movge    r4, #0x3f                @ 02022C08 3f40a0a3
    sub      r4, r4, #0x20            @ 02022C0C 204044e2
    rsb      lr, r4, #0x20            @ 02022C10 20e064e2
    orrs     lr, r2, r3, lsl lr       @ 02022C14 13ee92e1
    lsr      r2, r3, r4               @ 02022C18 3324a0e1
    orrne    r2, r2, #1               @ 02022C1C 01208213
    adds     r0, r0, r2               @ 02022C20 020090e0
    adcs     r1, r1, #0               @ 02022C24 0010b1e2
    blo      sub_02022C74             @ 02022C28 1100003a
    b        loc_02022C58             @ 02022C2C 090000ea

@ ======================================================================
@ sub_02022C30  [arm]  addr=0x02022C30 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022C74
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022C30:
    .arm
    rsb      lr, r4, #0x20            @ 02022C30 20e064e2
    lsls     lr, r2, lr               @ 02022C34 12eeb0e1
    rsb      lr, r4, #0x20            @ 02022C38 20e064e2
    lsr      r2, r2, r4               @ 02022C3C 3224a0e1
    orr      r2, r2, r3, lsl lr       @ 02022C40 132e82e1
    lsr      r3, r3, r4               @ 02022C44 3334a0e1
    orrne    r2, r2, #1               @ 02022C48 01208213
loc_02022C4C:
    adds     r0, r0, r2               @ 02022C4C 020090e0
    adcs     r1, r1, r3               @ 02022C50 0310b1e0
    blo      sub_02022C74             @ 02022C54 0600003a
loc_02022C58:
    add      ip, ip, #1               @ 02022C58 01c08ce2
    and      r4, r0, #1               @ 02022C5C 014000e2
    rrxs     r1, r1                   @ 02022C60 6110b0e1
    orr      r0, r4, r0, rrx          @ 02022C64 600084e1
    lsl      lr, ip, #0x15            @ 02022C68 8ceaa0e1
    cmn      lr, #0x200000            @ 02022C6C 02067ee3
    beq      loc_02022E84             @ 02022C70 8300000a

@ ======================================================================
@ sub_02022C74  [arm]  addr=0x02022C74 size=0x160  category=unknown
@   - Contains a loop
@   - Calls: sub_02022DD4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02022C74:
    .arm
    lsls     r2, r0, #0x15            @ 02022C74 802ab0e1
    lsr      r0, r0, #0xb             @ 02022C78 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02022C7C 810a80e1
    add      r1, r1, r1               @ 02022C80 011081e0
    lsr      r1, r1, #0xc             @ 02022C84 2116a0e1
    orr      r1, r1, ip, lsl #20      @ 02022C88 0c1a81e1
    tst      r2, #0x80000000          @ 02022C8C 020112e3
    popeq    {r4, lr}                 @ 02022C90 1040bd08
    bxeq     lr                       @ 02022C94 1eff2f01
    lsls     r2, r2, #1               @ 02022C98 8220b0e1
    andseq   r2, r0, #1               @ 02022C9C 01201002
    popeq    {r4, lr}                 @ 02022CA0 1040bd08
    bxeq     lr                       @ 02022CA4 1eff2f01
    adds     r0, r0, #1               @ 02022CA8 010090e2
    adc      r1, r1, #0               @ 02022CAC 0010a1e2
    pop      {r4, lr}                 @ 02022CB0 1040bde8
    bx       lr                       @ 02022CB4 1eff2fe1
loc_02022CB8:
    cmp      ip, #0x800               @ 02022CB8 020b5ce3
    movge    lr, #0x80000000          @ 02022CBC 02e1a0a3
    movlt    lr, #0                   @ 02022CC0 00e0a0b3
    bics     ip, ip, #0x800           @ 02022CC4 02cbdce3
    beq      loc_02022D24             @ 02022CC8 1500000a
    orrs     r4, r0, r1, lsl #1       @ 02022CCC 814090e1
    bne      loc_02022E60             @ 02022CD0 6200001a
    lsr      r4, r3, #0x14            @ 02022CD4 234aa0e1
    lsl      r3, r3, #0xb             @ 02022CD8 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02022CDC a23a83e1
    lsl      r2, r2, #0xb             @ 02022CE0 8225a0e1
    lsls     r4, r4, #0x15            @ 02022CE4 844ab0e1
    beq      loc_02022E4C             @ 02022CE8 5700000a
    cmn      r4, #0x200000            @ 02022CEC 020674e3
    bne      loc_02022E4C             @ 02022CF0 5500001a
    orrs     r4, r2, r3, lsl #1       @ 02022CF4 834092e1
    beq      loc_02022E4C             @ 02022CF8 5300000a
    b        loc_02022E60             @ 02022CFC 570000ea
loc_02022D00:
    cmp      r4, #0x800               @ 02022D00 020b54e3
    movge    lr, #0x80000000          @ 02022D04 02e1a0a3
    movlt    lr, #0                   @ 02022D08 00e0a0b3
    bic      ip, ip, #0x800           @ 02022D0C 02cbcce3
    bics     r4, r4, #0x800           @ 02022D10 024bd4e3
    beq      loc_02022D90             @ 02022D14 1d00000a
    orrs     r4, r2, r3, lsl #1       @ 02022D18 834092e1
    bne      loc_02022E60             @ 02022D1C 4f00001a
    b        loc_02022E4C             @ 02022D20 490000ea
loc_02022D24:
    orrs     r4, r0, r1, lsl #1       @ 02022D24 814090e1
    beq      loc_02022D64             @ 02022D28 0d00000a
    mov      ip, #1                   @ 02022D2C 01c0a0e3
    bic      r1, r1, #0x80000000      @ 02022D30 0211c1e3
    lsr      r4, r3, #0x14            @ 02022D34 234aa0e1
    lsl      r3, r3, #0xb             @ 02022D38 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02022D3C a23a83e1
    lsl      r2, r2, #0xb             @ 02022D40 8225a0e1
    lsls     r4, r4, #0x15            @ 02022D44 844ab0e1
    cmnne    r4, #0x200000            @ 02022D48 02067413
    lsr      r4, r4, #0x15            @ 02022D4C a44aa0e1
    orr      r4, r4, lr, lsr #20      @ 02022D50 2e4a84e1
    beq      loc_02022D00             @ 02022D54 e9ffff0a
    orr      r3, r3, #0x80000000      @ 02022D58 023183e3
    orr      ip, ip, lr, lsr #20      @ 02022D5C 2eca8ce1
    b        loc_02022BF4             @ 02022D60 a3ffffea
loc_02022D64:
    lsr      ip, r3, #0x14            @ 02022D64 23caa0e1
    lsl      r1, r3, #0xb             @ 02022D68 8315a0e1
    orr      r1, r1, r2, lsr #21      @ 02022D6C a21a81e1
    lsl      r0, r2, #0xb             @ 02022D70 8205a0e1
    lsls     r4, ip, #0x15            @ 02022D74 8c4ab0e1
    beq      loc_02022E18             @ 02022D78 2600000a
    cmn      r4, #0x200000            @ 02022D7C 020674e3
    bne      loc_02022E18             @ 02022D80 2400001a
    orrs     r4, r0, r1, lsl #1       @ 02022D84 814090e1
    beq      loc_02022E4C             @ 02022D88 2f00000a
    b        loc_02022E64             @ 02022D8C 340000ea
loc_02022D90:
    orrs     r4, r2, r3, lsl #1       @ 02022D90 834092e1
    beq      loc_02022E28             @ 02022D94 2300000a
    mov      r4, #1                   @ 02022D98 0140a0e3
    bic      r3, r3, #0x80000000      @ 02022D9C 0231c3e3
    cmp      r1, #0                   @ 02022DA0 000051e3
    bpl      loc_02022DB4             @ 02022DA4 0200005a
    orr      ip, ip, lr, lsr #20      @ 02022DA8 2eca8ce1
    orr      r4, r4, lr, lsr #20      @ 02022DAC 2e4a84e1
    b        loc_02022BF4             @ 02022DB0 8fffffea
loc_02022DB4:
    adds     r0, r0, r2               @ 02022DB4 020090e0
    adcs     r1, r1, r3               @ 02022DB8 0310b1e0
    blo      sub_02022DD4             @ 02022DBC 0400003a
    add      ip, ip, #1               @ 02022DC0 01c08ce2
    and      r4, r0, #1               @ 02022DC4 014000e2
    rrxs     r1, r1                   @ 02022DC8 6110b0e1
    rrx      r0, r0                   @ 02022DCC 6000a0e1
    orr      r0, r0, r4               @ 02022DD0 040080e1

@ ======================================================================
@ sub_02022DD4  [arm]  addr=0x02022DD4 size=0xEC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022DD4:
    .arm
    cmp      r1, #0                   @ 02022DD4 000051e3
    subsge   ip, ip, #1               @ 02022DD8 01c05ca2
    lsls     r2, r0, #0x15            @ 02022DDC 802ab0e1
    lsr      r0, r0, #0xb             @ 02022DE0 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02022DE4 810a80e1
    add      r1, r1, r1               @ 02022DE8 011081e0
    orr      r1, lr, r1, lsr #12      @ 02022DEC 21168ee1
    orr      r1, r1, ip, lsl #20      @ 02022DF0 0c1a81e1
    popeq    {r4, lr}                 @ 02022DF4 1040bd08
    bxeq     lr                       @ 02022DF8 1eff2f01
    tst      r2, #0x80000000          @ 02022DFC 020112e3
    popeq    {r4, lr}                 @ 02022E00 1040bd08
    bxeq     lr                       @ 02022E04 1eff2f01
    lsls     r2, r2, #1               @ 02022E08 8220b0e1
    andseq   r2, r0, #1               @ 02022E0C 01201002
    popeq    {r4, lr}                 @ 02022E10 1040bd08
    bxeq     lr                       @ 02022E14 1eff2f01
loc_02022E18:
    mov      r1, r3                   @ 02022E18 0310a0e1
    mov      r0, r2                   @ 02022E1C 0200a0e1
    pop      {r4, lr}                 @ 02022E20 1040bde8
    bx       lr                       @ 02022E24 1eff2fe1
loc_02022E28:
    cmp      r1, #0                   @ 02022E28 000051e3
    subsge   ip, ip, #1               @ 02022E2C 01c05ca2
    lsr      r0, r0, #0xb             @ 02022E30 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02022E34 810a80e1
    add      r1, r1, r1               @ 02022E38 011081e0
    orr      r1, lr, r1, lsr #12      @ 02022E3C 21168ee1
    orr      r1, r1, ip, lsl #20      @ 02022E40 0c1a81e1
    pop      {r4, lr}                 @ 02022E44 1040bde8
    bx       lr                       @ 02022E48 1eff2fe1
loc_02022E4C:
    ldr      r1, [pc, #0x50]          @ 02022E4C 50109fe5
    orr      r1, lr, r1               @ 02022E50 01108ee1
    mov      r0, #0                   @ 02022E54 0000a0e3
    pop      {r4, lr}                 @ 02022E58 1040bde8
    bx       lr                       @ 02022E5C 1eff2fe1
loc_02022E60:
    mov      r1, r3                   @ 02022E60 0310a0e1
loc_02022E64:
    mvn      r0, #0                   @ 02022E64 0000e0e3
    bic      r1, r0, #0x80000000      @ 02022E68 0211c0e3
    pop      {r4, lr}                 @ 02022E6C 1040bde8
    bx       lr                       @ 02022E70 1eff2fe1
    .word    0xE3E00000          @ 02022E74
    .word    0xE3C01102          @ 02022E78
    .word    0xE8BD4010          @ 02022E7C
    .word    0xE12FFF1E          @ 02022E80
loc_02022E84:
    cmp      ip, #0x800               @ 02022E84 020b5ce3
    movge    lr, #0x80000000          @ 02022E88 02e1a0a3
    movlt    lr, #0                   @ 02022E8C 00e0a0b3
    ldr      r1, [pc, #0xc]           @ 02022E90 0c109fe5
    orr      r1, lr, r1               @ 02022E94 01108ee1
    mov      r0, #0                   @ 02022E98 0000a0e3
    pop      {r4, lr}                 @ 02022E9C 1040bde8
    bx       lr                       @ 02022EA0 1eff2fe1
    .word    0x7FF00000          @ 02022EA4
    .word    0xE0211003          @ 02022EA8
    .word    0xE0213003          @ 02022EAC
    .word    0xE0211003          @ 02022EB0
    .word    0xE0200002          @ 02022EB4
    .word    0xE0202002          @ 02022EB8
    .word    0xE0200002          @ 02022EBC

@ ======================================================================
@ sub_02022EC0  [arm]  addr=0x02022EC0 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02022F64
@   - Called from 16 known site(s)
@ ======================================================================
sub_02022EC0:
    .arm
    push     {r4, lr}                 @ 02022EC0 10402de9
    eors     ip, r1, r3               @ 02022EC4 03c031e0
    eormi    r3, r3, #0x80000000      @ 02022EC8 02312342
    bmi      loc_02022BA0             @ 02022ECC 33ffff4a
loc_02022ED0:
    subs     ip, r0, r2               @ 02022ED0 02c050e0
    sbcs     lr, r1, r3               @ 02022ED4 03e0d1e0
    bhs      loc_02022EF0             @ 02022ED8 0400002a
    eor      lr, lr, #0x80000000      @ 02022EDC 02e12ee2
    adds     r2, r2, ip               @ 02022EE0 0c2092e0
    adc      r3, r3, lr               @ 02022EE4 0e30a3e0
    subs     r0, r0, ip               @ 02022EE8 0c0050e0
    sbc      r1, r1, lr               @ 02022EEC 0e10c1e0
loc_02022EF0:
    mov      lr, #0x80000000          @ 02022EF0 02e1a0e3
    lsr      ip, r1, #0x14            @ 02022EF4 21caa0e1
    orr      r1, lr, r1, lsl #11      @ 02022EF8 81158ee1
    orr      r1, r1, r0, lsr #21      @ 02022EFC a01a81e1
    lsl      r0, r0, #0xb             @ 02022F00 8005a0e1
    lsls     r4, ip, #0x15            @ 02022F04 8c4ab0e1
    cmnne    r4, #0x200000            @ 02022F08 02067413
    beq      loc_020230F4             @ 02022F0C 7800000a
    lsr      r4, r3, #0x14            @ 02022F10 234aa0e1
    orr      r3, lr, r3, lsl #11      @ 02022F14 83358ee1
    orr      r3, r3, r2, lsr #21      @ 02022F18 a23a83e1
    lsl      r2, r2, #0xb             @ 02022F1C 8225a0e1
    lsls     lr, r4, #0x15            @ 02022F20 84eab0e1
    beq      loc_0202313C             @ 02022F24 8400000a
loc_02022F28:
    subs     r4, ip, r4               @ 02022F28 04405ce0
    beq      loc_02022FD0             @ 02022F2C 2700000a
    cmp      r4, #0x20                @ 02022F30 200054e3
    ble      sub_02022F64             @ 02022F34 0a0000da
    cmp      r4, #0x38                @ 02022F38 380054e3
    movge    r4, #0x3f                @ 02022F3C 3f40a0a3
    sub      r4, r4, #0x20            @ 02022F40 204044e2
    rsb      lr, r4, #0x20            @ 02022F44 20e064e2
    orrs     lr, r2, r3, lsl lr       @ 02022F48 13ee92e1
    lsr      r2, r3, r4               @ 02022F4C 3324a0e1
    orrne    r2, r2, #1               @ 02022F50 01208213
    subs     r0, r0, r2               @ 02022F54 020050e0
    sbcs     r1, r1, #0               @ 02022F58 0010d1e2
    bmi      loc_02022F8C             @ 02022F5C 0a00004a
    b        loc_0202307C             @ 02022F60 450000ea

@ ======================================================================
@ sub_02022F64  [arm]  addr=0x02022F64 size=0x310  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_02022F64:
    .arm
    rsb      lr, r4, #0x20            @ 02022F64 20e064e2
    lsls     lr, r2, lr               @ 02022F68 12eeb0e1
    rsb      lr, r4, #0x20            @ 02022F6C 20e064e2
    lsr      r2, r2, r4               @ 02022F70 3224a0e1
    orr      r2, r2, r3, lsl lr       @ 02022F74 132e82e1
    lsr      r3, r3, r4               @ 02022F78 3334a0e1
    orrne    r2, r2, #1               @ 02022F7C 01208213
    subs     r0, r0, r2               @ 02022F80 020050e0
    sbcs     r1, r1, r3               @ 02022F84 0310d1e0
    bpl      loc_0202307C             @ 02022F88 3b00005a
loc_02022F8C:
    lsls     r2, r0, #0x15            @ 02022F8C 802ab0e1
    lsr      r0, r0, #0xb             @ 02022F90 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02022F94 810a80e1
    add      r1, r1, r1               @ 02022F98 011081e0
    lsr      r1, r1, #0xc             @ 02022F9C 2116a0e1
    orr      r1, r1, ip, lsl #20      @ 02022FA0 0c1a81e1
    tst      r2, #0x80000000          @ 02022FA4 020112e3
    popeq    {r4, lr}                 @ 02022FA8 1040bd08
    bxeq     lr                       @ 02022FAC 1eff2f01
    lsls     r2, r2, #1               @ 02022FB0 8220b0e1
    andseq   r2, r0, #1               @ 02022FB4 01201002
    popeq    {r4, lr}                 @ 02022FB8 1040bd08
    bxeq     lr                       @ 02022FBC 1eff2f01
    adds     r0, r0, #1               @ 02022FC0 010090e2
    adc      r1, r1, #0               @ 02022FC4 0010a1e2
    pop      {r4, lr}                 @ 02022FC8 1040bde8
    bx       lr                       @ 02022FCC 1eff2fe1
loc_02022FD0:
    subs     r0, r0, r2               @ 02022FD0 020050e0
    sbc      r1, r1, r3               @ 02022FD4 0310c1e0
    orrs     lr, r1, r0               @ 02022FD8 00e091e1
    beq      loc_02023260             @ 02022FDC 9f00000a
    lsl      lr, ip, #0x14            @ 02022FE0 0ceaa0e1
    and      lr, lr, #0x80000000      @ 02022FE4 02e10ee2
    bic      ip, ip, #0x800           @ 02022FE8 02cbcce3
    cmp      r1, #0                   @ 02022FEC 000051e3
    bmi      loc_02023058             @ 02022FF0 1800004a
    bne      loc_02023008             @ 02022FF4 0300001a
    sub      ip, ip, #0x20            @ 02022FF8 20c04ce2
    movs     r1, r0                   @ 02022FFC 0010b0e1
    mov      r0, #0                   @ 02023000 0000a0e3
    bmi      loc_02023024             @ 02023004 0600004a
loc_02023008:
    clz      r4, r1                   @ 02023008 114f6fe1
    lsls     r1, r1, r4               @ 0202300C 1114b0e1
    rsb      r4, r4, #0x20            @ 02023010 204064e2
    orr      r1, r1, r0, lsr r4       @ 02023014 301481e1
    rsb      r4, r4, #0x20            @ 02023018 204064e2
    lsl      r0, r0, r4               @ 0202301C 1004a0e1
    sub      ip, ip, r4               @ 02023020 04c04ce0
loc_02023024:
    cmp      ip, #0                   @ 02023024 00005ce3
    bgt      loc_02023060             @ 02023028 0c0000ca
    rsb      ip, ip, #0xc             @ 0202302C 0cc06ce2
    cmp      ip, #0x20                @ 02023030 20005ce3
    movge    r0, r1                   @ 02023034 0100a0a1
    movge    r1, #0                   @ 02023038 0010a0a3
    subge    ip, ip, #0x20            @ 0202303C 20c04ca2
    rsb      r4, ip, #0x20            @ 02023040 20406ce2
    lsr      r0, r0, ip               @ 02023044 300ca0e1
    orr      r0, r0, r1, lsl r4       @ 02023048 110480e1
    orr      r1, lr, r1, lsr ip       @ 0202304C 311c8ee1
    pop      {r4, lr}                 @ 02023050 1040bde8
    bx       lr                       @ 02023054 1eff2fe1
loc_02023058:
    cmp      r1, #0                   @ 02023058 000051e3
    subsge   ip, ip, #1               @ 0202305C 01c05ca2
loc_02023060:
    lsr      r0, r0, #0xb             @ 02023060 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02023064 810a80e1
    add      r1, r1, r1               @ 02023068 011081e0
    orr      r1, lr, r1, lsr #12      @ 0202306C 21168ee1
    orr      r1, r1, ip, lsl #20      @ 02023070 0c1a81e1
    pop      {r4, lr}                 @ 02023074 1040bde8
    bx       lr                       @ 02023078 1eff2fe1
loc_0202307C:
    lsl      lr, ip, #0x14            @ 0202307C 0ceaa0e1
    and      lr, lr, #0x80000000      @ 02023080 02e10ee2
    bic      ip, ip, #0x800           @ 02023084 02cbcce3
    cmp      r1, #0                   @ 02023088 000051e3
    bne      loc_020230A0             @ 0202308C 0300001a
    sub      ip, ip, #0x20            @ 02023090 20c04ce2
    movs     r1, r0                   @ 02023094 0010b0e1
    mov      r0, #0                   @ 02023098 0000a0e3
    bmi      loc_020230BC             @ 0202309C 0600004a
loc_020230A0:
    clz      r4, r1                   @ 020230A0 114f6fe1
    lsls     r1, r1, r4               @ 020230A4 1114b0e1
    rsb      r4, r4, #0x20            @ 020230A8 204064e2
    orr      r1, r1, r0, lsr r4       @ 020230AC 301481e1
    rsb      r4, r4, #0x20            @ 020230B0 204064e2
    lsl      r0, r0, r4               @ 020230B4 1004a0e1
    sub      ip, ip, r4               @ 020230B8 04c04ce0
loc_020230BC:
    cmp      ip, #0                   @ 020230BC 00005ce3
    orrgt    ip, ip, lr, lsr #20      @ 020230C0 2eca8cc1
    bgt      loc_02022F8C             @ 020230C4 b0ffffca
    rsb      ip, ip, #0xc             @ 020230C8 0cc06ce2
    cmp      ip, #0x20                @ 020230CC 20005ce3
    movge    r0, r1                   @ 020230D0 0100a0a1
    movge    r1, #0                   @ 020230D4 0010a0a3
    subge    ip, ip, #0x20            @ 020230D8 20c04ca2
    rsb      r4, ip, #0x20            @ 020230DC 20406ce2
    lsr      r0, r0, ip               @ 020230E0 300ca0e1
    orr      r0, r0, r1, lsl r4       @ 020230E4 110480e1
    orr      r1, lr, r1, lsr ip       @ 020230E8 311c8ee1
    pop      {r4, lr}                 @ 020230EC 1040bde8
    bx       lr                       @ 020230F0 1eff2fe1
loc_020230F4:
    cmp      ip, #0x800               @ 020230F4 020b5ce3
    movge    lr, #0x80000000          @ 020230F8 02e1a0a3
    movlt    lr, #0                   @ 020230FC 00e0a0b3
    bics     ip, ip, #0x800           @ 02023100 02cbdce3
    beq      loc_02023160             @ 02023104 1500000a
    orrs     r4, r0, r1, lsl #1       @ 02023108 814090e1
    bne      loc_0202323C             @ 0202310C 4a00001a
    lsr      r4, r3, #0x14            @ 02023110 234aa0e1
    lsl      r3, r3, #0xb             @ 02023114 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02023118 a23a83e1
    lsl      r2, r2, #0xb             @ 0202311C 8225a0e1
    lsls     r4, r4, #0x15            @ 02023120 844ab0e1
    beq      loc_02023228             @ 02023124 3f00000a
    cmn      r4, #0x200000            @ 02023128 020674e3
    bne      loc_02023228             @ 0202312C 3d00001a
    orrs     r4, r2, r3, lsl #1       @ 02023130 834092e1
    beq      loc_02023250             @ 02023134 4500000a
    b        loc_0202323C             @ 02023138 3f0000ea
loc_0202313C:
    cmp      r4, #0x800               @ 0202313C 020b54e3
    movge    lr, #0x80000000          @ 02023140 02e1a0a3
    movlt    lr, #0                   @ 02023144 00e0a0b3
    bic      ip, ip, #0x800           @ 02023148 02cbcce3
    bics     r4, r4, #0x800           @ 0202314C 024bd4e3
    beq      loc_020231D8             @ 02023150 2000000a
    orrs     r4, r2, r3, lsl #1       @ 02023154 834092e1
    bne      loc_0202323C             @ 02023158 3700001a
    b        loc_02023228             @ 0202315C 310000ea
loc_02023160:
    orrs     r4, r0, r1, lsl #1       @ 02023160 814090e1
    beq      loc_020231A0             @ 02023164 0d00000a
    mov      ip, #1                   @ 02023168 01c0a0e3
    bic      r1, r1, #0x80000000      @ 0202316C 0211c1e3
    lsr      r4, r3, #0x14            @ 02023170 234aa0e1
    lsl      r3, r3, #0xb             @ 02023174 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02023178 a23a83e1
    lsl      r2, r2, #0xb             @ 0202317C 8225a0e1
    lsls     r4, r4, #0x15            @ 02023180 844ab0e1
    cmnne    r4, #0x200000            @ 02023184 02067413
    lsr      r4, r4, #0x15            @ 02023188 a44aa0e1
    orr      r4, r4, lr, lsr #20      @ 0202318C 2e4a84e1
    beq      loc_0202313C             @ 02023190 e9ffff0a
    orr      r3, r3, #0x80000000      @ 02023194 023183e3
    orr      ip, ip, lr, lsr #20      @ 02023198 2eca8ce1
    b        loc_02022F28             @ 0202319C 61ffffea
loc_020231A0:
    lsr      ip, r3, #0x14            @ 020231A0 23caa0e1
    lsl      r1, r3, #0xb             @ 020231A4 8315a0e1
    orr      r1, r1, r2, lsr #21      @ 020231A8 a21a81e1
    lsl      r0, r2, #0xb             @ 020231AC 8205a0e1
    lsls     r4, ip, #0x15            @ 020231B0 8c4ab0e1
    beq      loc_020231CC             @ 020231B4 0400000a
    cmn      r4, #0x200000            @ 020231B8 020674e3
    bne      loc_020231F4             @ 020231BC 0c00001a
    orrs     r4, r0, r1, lsl #1       @ 020231C0 814090e1
    bne      loc_02023240             @ 020231C4 1d00001a
    b        loc_02023228             @ 020231C8 160000ea
loc_020231CC:
    orrs     r4, r0, r1, lsl #1       @ 020231CC 814090e1
    beq      loc_02023260             @ 020231D0 2200000a
    b        loc_020231F4             @ 020231D4 060000ea
loc_020231D8:
    orrs     r4, r2, r3, lsl #1       @ 020231D8 834092e1
    beq      loc_02023204             @ 020231DC 0800000a
    mov      r4, #1                   @ 020231E0 0140a0e3
    bic      r3, r3, #0x80000000      @ 020231E4 0231c3e3
    orr      ip, ip, lr, lsr #20      @ 020231E8 2eca8ce1
    orr      r4, r4, lr, lsr #20      @ 020231EC 2e4a84e1
    b        loc_02022F28             @ 020231F0 4cffffea
loc_020231F4:
    mov      r1, r3                   @ 020231F4 0310a0e1
    mov      r0, r2                   @ 020231F8 0200a0e1
    pop      {r4, lr}                 @ 020231FC 1040bde8
    bx       lr                       @ 02023200 1eff2fe1
loc_02023204:
    cmp      r1, #0                   @ 02023204 000051e3
    subsge   ip, ip, #1               @ 02023208 01c05ca2
    lsr      r0, r0, #0xb             @ 0202320C a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02023210 810a80e1
    add      r1, r1, r1               @ 02023214 011081e0
    orr      r1, lr, r1, lsr #12      @ 02023218 21168ee1
    orr      r1, r1, ip, lsl #20      @ 0202321C 0c1a81e1
    pop      {r4, lr}                 @ 02023220 1040bde8
    bx       lr                       @ 02023224 1eff2fe1
loc_02023228:
    ldr      r1, [pc, #0x40]          @ 02023228 40109fe5
    orr      r1, lr, r1               @ 0202322C 01108ee1
    mov      r0, #0                   @ 02023230 0000a0e3
    pop      {r4, lr}                 @ 02023234 1040bde8
    bx       lr                       @ 02023238 1eff2fe1
loc_0202323C:
    mov      r1, r3                   @ 0202323C 0310a0e1
loc_02023240:
    mvn      r0, #0                   @ 02023240 0000e0e3
    bic      r1, r0, #0x80000000      @ 02023244 0211c0e3
    pop      {r4, lr}                 @ 02023248 1040bde8
    bx       lr                       @ 0202324C 1eff2fe1
loc_02023250:
    mvn      r0, #0                   @ 02023250 0000e0e3
    bic      r1, r0, #0x80000000      @ 02023254 0211c0e3
    pop      {r4, lr}                 @ 02023258 1040bde8
    bx       lr                       @ 0202325C 1eff2fe1
loc_02023260:
    mov      r1, #0                   @ 02023260 0010a0e3
    mov      r0, #0                   @ 02023264 0000a0e3
    pop      {r4, lr}                 @ 02023268 1040bde8
    bx       lr                       @ 0202326C 1eff2fe1
    .word    0x7FF00000          @ 02023270

@ ======================================================================
@ sub_02023274  [arm]  addr=0x02023274 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02023314
@   - Called from 14 known site(s)
@ ======================================================================
sub_02023274:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02023274 f0402de9
    eor      lr, r1, r3               @ 02023278 03e021e0
    and      lr, lr, #0x80000000      @ 0202327C 02e10ee2
    lsr      ip, r1, #0x14            @ 02023280 21caa0e1
    lsl      r1, r1, #0xb             @ 02023284 8115a0e1
    orr      r1, r1, r0, lsr #21      @ 02023288 a01a81e1
    lsl      r0, r0, #0xb             @ 0202328C 8005a0e1
    lsls     r6, ip, #0x15            @ 02023290 8c6ab0e1
    cmnne    r6, #0x200000            @ 02023294 02067613
    beq      loc_0202337C             @ 02023298 3700000a
    orr      r1, r1, #0x80000000      @ 0202329C 021181e3
    bic      ip, ip, #0x800           @ 020232A0 02cbcce3
    lsr      r4, r3, #0x14            @ 020232A4 234aa0e1
    lsl      r3, r3, #0xb             @ 020232A8 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 020232AC a23a83e1
    lsl      r2, r2, #0xb             @ 020232B0 8225a0e1
    lsls     r5, r4, #0x15            @ 020232B4 845ab0e1
    cmnne    r5, #0x200000            @ 020232B8 02067513
    beq      loc_020233C4             @ 020232BC 4000000a
    orr      r3, r3, #0x80000000      @ 020232C0 023183e3
    bic      r4, r4, #0x800           @ 020232C4 024bc4e3
loc_020232C8:
    add      ip, r4, ip               @ 020232C8 0cc084e0
    umull    r5, r4, r0, r2           @ 020232CC 905284e0
    umull    r7, r6, r0, r3           @ 020232D0 907386e0
    adds     r4, r7, r4               @ 020232D4 044097e0
    adc      r6, r6, #0               @ 020232D8 0060a6e2
    umull    r7, r0, r1, r2           @ 020232DC 917280e0
    adds     r4, r7, r4               @ 020232E0 044097e0
    adcs     r0, r0, r6               @ 020232E4 0600b0e0
    umull    r7, r2, r1, r3           @ 020232E8 917382e0
    adc      r1, r2, #0               @ 020232EC 0010a2e2
    adds     r0, r0, r7               @ 020232F0 070090e0
    adc      r1, r1, #0               @ 020232F4 0010a1e2
    orrs     r4, r4, r5               @ 020232F8 054094e1
    orrne    r0, r0, #1               @ 020232FC 01008013
    cmp      r1, #0                   @ 02023300 000051e3
    blt      sub_02023314             @ 02023304 020000ba
    sub      ip, ip, #1               @ 02023308 01c04ce2
    adds     r0, r0, r0               @ 0202330C 000090e0
    adc      r1, r1, r1               @ 02023310 0110a1e0

@ ======================================================================
@ sub_02023314  [arm]  addr=0x02023314 size=0x2C4  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023314:
    .arm
    add      ip, ip, #2               @ 02023314 02c08ce2
    subs     ip, ip, #0x400           @ 02023318 01cb5ce2
    bmi      loc_020234B0             @ 0202331C 6300004a
    beq      loc_020234B0             @ 02023320 6200000a
    lsl      r6, ip, #0x14            @ 02023324 0c6aa0e1
    cmn      r6, #0x100000            @ 02023328 010676e3
    bmi      loc_020235B0             @ 0202332C 9f00004a
    lsls     r2, r0, #0x15            @ 02023330 802ab0e1
    lsr      r0, r0, #0xb             @ 02023334 a005a0e1
    orr      r0, r0, r1, lsl #21      @ 02023338 810a80e1
    add      r1, r1, r1               @ 0202333C 011081e0
    orr      r1, lr, r1, lsr #12      @ 02023340 21168ee1
    orr      r1, r1, ip, lsl #20      @ 02023344 0c1a81e1
    popeq    {r4, r5, r6, r7, lr}     @ 02023348 f040bd08
    bxeq     lr                       @ 0202334C 1eff2f01
    tst      r2, #0x80000000          @ 02023350 020112e3
    popeq    {r4, r5, r6, r7, lr}     @ 02023354 f040bd08
    bxeq     lr                       @ 02023358 1eff2f01
    lsls     r2, r2, #1               @ 0202335C 8220b0e1
    andseq   r2, r0, #1               @ 02023360 01201002
    popeq    {r4, r5, r6, r7, lr}     @ 02023364 f040bd08
    bxeq     lr                       @ 02023368 1eff2f01
    adds     r0, r0, #1               @ 0202336C 010090e2
    adc      r1, r1, #0               @ 02023370 0010a1e2
    pop      {r4, r5, r6, r7, lr}     @ 02023374 f040bde8
    bx       lr                       @ 02023378 1eff2fe1
loc_0202337C:
    bics     ip, ip, #0x800           @ 0202337C 02cbdce3
    beq      loc_020233D8             @ 02023380 1400000a
    orrs     r6, r0, r1, lsl #1       @ 02023384 816090e1
    bne      loc_02023564             @ 02023388 7500001a
    lsr      r4, r3, #0x14            @ 0202338C 234aa0e1
    lsl      r3, r3, #0xb             @ 02023390 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02023394 a23a83e1
    lsl      r2, r2, #0xb             @ 02023398 8225a0e1
    lsls     r5, r4, #0x15            @ 0202339C 845ab0e1
    beq      loc_020233B8             @ 020233A0 0400000a
    cmn      r5, #0x200000            @ 020233A4 020675e3
    bne      loc_02023550             @ 020233A8 6800001a
    orrs     r5, r2, r3, lsl #1       @ 020233AC 835092e1
    beq      loc_02023550             @ 020233B0 6600000a
    b        loc_02023564             @ 020233B4 6a0000ea
loc_020233B8:
    orrs     r5, r3, r2               @ 020233B8 025093e1
    beq      loc_02023578             @ 020233BC 6d00000a
    b        loc_02023550             @ 020233C0 620000ea
loc_020233C4:
    bics     r4, r4, #0x800           @ 020233C4 024bd4e3
    beq      loc_0202346C             @ 020233C8 2700000a
    orrs     r6, r2, r3, lsl #1       @ 020233CC 836092e1
    bne      loc_02023564             @ 020233D0 6300001a
    b        loc_02023550             @ 020233D4 5d0000ea
loc_020233D8:
    orrs     r6, r0, r1, lsl #1       @ 020233D8 816090e1
    beq      loc_02023440             @ 020233DC 1700000a
    mov      ip, #1                   @ 020233E0 01c0a0e3
    cmp      r1, #0                   @ 020233E4 000051e3
    bne      loc_020233FC             @ 020233E8 0300001a
    sub      ip, ip, #0x20            @ 020233EC 20c04ce2
    movs     r1, r0                   @ 020233F0 0010b0e1
    mov      r0, #0                   @ 020233F4 0000a0e3
    bmi      loc_02023418             @ 020233F8 0600004a
loc_020233FC:
    clz      r6, r1                   @ 020233FC 116f6fe1
    lsls     r1, r1, r6               @ 02023400 1116b0e1
    rsb      r6, r6, #0x20            @ 02023404 206066e2
    orr      r1, r1, r0, lsr r6       @ 02023408 301681e1
    rsb      r6, r6, #0x20            @ 0202340C 206066e2
    lsl      r0, r0, r6               @ 02023410 1006a0e1
    sub      ip, ip, r6               @ 02023414 06c04ce0
loc_02023418:
    lsr      r4, r3, #0x14            @ 02023418 234aa0e1
    lsl      r3, r3, #0xb             @ 0202341C 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02023420 a23a83e1
    lsl      r2, r2, #0xb             @ 02023424 8225a0e1
    lsls     r5, r4, #0x15            @ 02023428 845ab0e1
    cmnne    r5, #0x200000            @ 0202342C 02067513
    beq      loc_020233C4             @ 02023430 e3ffff0a
    orr      r3, r3, #0x80000000      @ 02023434 023183e3
    bic      r4, r4, #0x800           @ 02023438 024bc4e3
    b        loc_020232C8             @ 0202343C a1ffffea
loc_02023440:
    lsr      r4, r3, #0x14            @ 02023440 234aa0e1
    lsl      r3, r3, #0xb             @ 02023444 8335a0e1
    orr      r3, r3, r2, lsr #21      @ 02023448 a23a83e1
    lsl      r2, r2, #0xb             @ 0202344C 8225a0e1
    lsls     r5, r4, #0x15            @ 02023450 845ab0e1
    beq      loc_020235C4             @ 02023454 5a00000a
    cmn      r5, #0x200000            @ 02023458 020675e3
    bne      loc_020235C4             @ 0202345C 5800001a
    orrs     r6, r2, r3, lsl #1       @ 02023460 836092e1
    beq      loc_02023578             @ 02023464 4300000a
    b        loc_02023564             @ 02023468 3d0000ea
loc_0202346C:
    orrs     r5, r2, r3, lsl #1       @ 0202346C 835092e1
    beq      loc_020235C4             @ 02023470 5300000a
    mov      r4, #1                   @ 02023474 0140a0e3
    cmp      r3, #0                   @ 02023478 000053e3
    bne      loc_02023490             @ 0202347C 0300001a
    sub      r4, r4, #0x20            @ 02023480 204044e2
    movs     r3, r2                   @ 02023484 0230b0e1
    mov      r2, #0                   @ 02023488 0020a0e3
    bmi      loc_020232C8             @ 0202348C 8dffff4a
loc_02023490:
    clz      r6, r3                   @ 02023490 136f6fe1
    lsls     r3, r3, r6               @ 02023494 1336b0e1
    rsb      r6, r6, #0x20            @ 02023498 206066e2
    orr      r3, r3, r2, lsr r6       @ 0202349C 323683e1
    rsb      r6, r6, #0x20            @ 020234A0 206066e2
    lsl      r2, r2, r6               @ 020234A4 1226a0e1
    sub      r4, r4, r6               @ 020234A8 064044e0
    b        loc_020232C8             @ 020234AC 85ffffea
loc_020234B0:
    cmn      ip, #0x34                @ 020234B0 34007ce3
    beq      loc_02023548             @ 020234B4 2300000a
    bmi      loc_020235A0             @ 020234B8 3800004a
    mov      r2, r1                   @ 020234BC 0120a0e1
    mov      r3, r0                   @ 020234C0 0030a0e1
    add      r4, ip, #0x34            @ 020234C4 34408ce2
    cmp      r4, #0x20                @ 020234C8 200054e3
    movge    r2, r3                   @ 020234CC 0320a0a1
    movge    r3, #0                   @ 020234D0 0030a0a3
    subge    r4, r4, #0x20            @ 020234D4 204044a2
    rsb      r5, r4, #0x20            @ 020234D8 205064e2
    lsl      r2, r2, r4               @ 020234DC 1224a0e1
    orr      r2, r2, r3, lsr r5       @ 020234E0 332582e1
    lsls     r3, r3, r4               @ 020234E4 1334b0e1
    orrne    r2, r2, #1               @ 020234E8 01208213
    rsb      ip, ip, #0xc             @ 020234EC 0cc06ce2
    cmp      ip, #0x20                @ 020234F0 20005ce3
    movge    r0, r1                   @ 020234F4 0100a0a1
    movge    r1, #0                   @ 020234F8 0010a0a3
    subge    ip, ip, #0x20            @ 020234FC 20c04ca2
    rsb      r4, ip, #0x20            @ 02023500 20406ce2
    lsr      r0, r0, ip               @ 02023504 300ca0e1
    orr      r0, r0, r1, lsl r4       @ 02023508 110480e1
    orr      r1, lr, r1, lsr ip       @ 0202350C 311c8ee1
    cmp      r2, #0                   @ 02023510 000052e3
    popeq    {r4, r5, r6, r7, lr}     @ 02023514 f040bd08
    bxeq     lr                       @ 02023518 1eff2f01
    tst      r2, #0x80000000          @ 0202351C 020112e3
    popeq    {r4, r5, r6, r7, lr}     @ 02023520 f040bd08
    bxeq     lr                       @ 02023524 1eff2f01
    lsls     r2, r2, #1               @ 02023528 8220b0e1
    andseq   r2, r0, #1               @ 0202352C 01201002
    popeq    {r4, r5, r6, r7, lr}     @ 02023530 f040bd08
    bxeq     lr                       @ 02023534 1eff2f01
    adds     r0, r0, #1               @ 02023538 010090e2
    adc      r1, r1, #0               @ 0202353C 0010a1e2
    pop      {r4, r5, r6, r7, lr}     @ 02023540 f040bde8
    bx       lr                       @ 02023544 1eff2fe1
loc_02023548:
    orr      r0, r0, r1, lsl #1       @ 02023548 810080e1
    b        loc_02023588             @ 0202354C 0d0000ea
loc_02023550:
    ldr      r1, [pc, #0x7c]          @ 02023550 7c109fe5
    orr      r1, lr, r1               @ 02023554 01108ee1
    mov      r0, #0                   @ 02023558 0000a0e3
    pop      {r4, r5, r6, r7, lr}     @ 0202355C f040bde8
    bx       lr                       @ 02023560 1eff2fe1
loc_02023564:
    mov      r1, r3                   @ 02023564 0310a0e1
    mvn      r0, #0                   @ 02023568 0000e0e3
    bic      r1, r0, #0x80000000      @ 0202356C 0211c0e3
    pop      {r4, r5, r6, r7, lr}     @ 02023570 f040bde8
    bx       lr                       @ 02023574 1eff2fe1
loc_02023578:
    mvn      r0, #0                   @ 02023578 0000e0e3
    bic      r1, r0, #0x80000000      @ 0202357C 0211c0e3
    pop      {r4, r5, r6, r7, lr}     @ 02023580 f040bde8
    bx       lr                       @ 02023584 1eff2fe1
loc_02023588:
    movs     r2, r0                   @ 02023588 0020b0e1
    mov      r1, lr                   @ 0202358C 0e10a0e1
    mov      r0, #0                   @ 02023590 0000a0e3
    addne    r0, r0, #1               @ 02023594 01008012
    pop      {r4, r5, r6, r7, lr}     @ 02023598 f040bde8
    bx       lr                       @ 0202359C 1eff2fe1
loc_020235A0:
    mov      r1, lr                   @ 020235A0 0e10a0e1
    mov      r0, #0                   @ 020235A4 0000a0e3
    pop      {r4, r5, r6, r7, lr}     @ 020235A8 f040bde8
    bx       lr                       @ 020235AC 1eff2fe1
loc_020235B0:
    ldr      r1, [pc, #0x1c]          @ 020235B0 1c109fe5
    orr      r1, lr, r1               @ 020235B4 01108ee1
    mov      r0, #0                   @ 020235B8 0000a0e3
    pop      {r4, r5, r6, r7, lr}     @ 020235BC f040bde8
    bx       lr                       @ 020235C0 1eff2fe1
loc_020235C4:
    mov      r1, lr                   @ 020235C4 0e10a0e1
    mov      r0, #0                   @ 020235C8 0000a0e3
    pop      {r4, r5, r6, r7, lr}     @ 020235CC f040bde8
    bx       lr                       @ 020235D0 1eff2fe1
    .word    0x7FF00000          @ 020235D4

@ ======================================================================
@ sub_020235D8  [arm]  addr=0x020235D8 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023660
@   - Called from 3 known site(s)
@ ======================================================================
sub_020235D8:
    .arm
    and      r2, r1, #0x80000000      @ 020235D8 022101e2
    lsr      ip, r1, #0x14            @ 020235DC 21caa0e1
    bics     ip, ip, #0x800           @ 020235E0 02cbdce3
    beq      loc_02023650             @ 020235E4 1900000a
    lsl      r3, ip, #0x15            @ 020235E8 8c3aa0e1
    cmn      r3, #0x200000            @ 020235EC 020673e3
    bhs      loc_02023634             @ 020235F0 0f00002a
    subs     ip, ip, #0x380           @ 020235F4 0ecd5ce2
    bls      sub_02023660             @ 020235F8 1800009a
    cmp      ip, #0xff                @ 020235FC ff005ce3
    bge      loc_020236D0             @ 02023600 320000aa
    lsl      r1, r1, #0xc             @ 02023604 0116a0e1
    orr      r3, r2, r1, lsr #9       @ 02023608 a13482e1
    orr      r3, r3, r0, lsr #29      @ 0202360C a03e83e1
    lsls     r1, r0, #3               @ 02023610 8011b0e1
    orr      r0, r3, ip, lsl #23      @ 02023614 8c0b83e1
    bxeq     lr                       @ 02023618 1eff2f01
    tst      r1, #0x80000000          @ 0202361C 020111e3
    bxeq     lr                       @ 02023620 1eff2f01
    lsls     r1, r1, #1               @ 02023624 8110b0e1
    andseq   r1, r0, #1               @ 02023628 01101002
    addne    r0, r0, #1               @ 0202362C 01008012
    bx       lr                       @ 02023630 1eff2fe1
loc_02023634:
    orrs     r3, r0, r1, lsl #12      @ 02023634 013690e1
    bne      loc_02023648             @ 02023638 0200001a
    mov      r0, #0xff000000          @ 0202363C ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02023640 a00082e1
    bx       lr                       @ 02023644 1eff2fe1
loc_02023648:
    mvn      r0, #0x80000000          @ 02023648 0201e0e3
    bx       lr                       @ 0202364C 1eff2fe1
loc_02023650:
    orrs     r3, r0, r1, lsl #12      @ 02023650 013690e1
    bne      loc_020236C8             @ 02023654 1b00001a
    mov      r0, r2                   @ 02023658 0200a0e1
    bx       lr                       @ 0202365C 1eff2fe1

@ ======================================================================
@ sub_02023660  [arm]  addr=0x02023660 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023660:
    .arm
    cmn      ip, #0x17                @ 02023660 17007ce3
    beq      loc_020236B4             @ 02023664 1200000a
    bmi      loc_020236C8             @ 02023668 1600004a
    lsl      r1, r1, #0xb             @ 0202366C 8115a0e1
    orr      r1, r1, #0x80000000      @ 02023670 021181e3
    lsr      r3, r1, #8               @ 02023674 2134a0e1
    orr      r3, r3, r0, lsr #29      @ 02023678 a03e83e1
    rsb      ip, ip, #1               @ 0202367C 01c06ce2
    lsls     r1, r0, #3               @ 02023680 8011b0e1
    orr      r0, r2, r3, lsr ip       @ 02023684 330c82e1
    rsb      ip, ip, #0x20            @ 02023688 20c06ce2
    lsl      r3, r3, ip               @ 0202368C 133ca0e1
    orrne    r3, r3, #1               @ 02023690 01308313
    movs     r1, r3                   @ 02023694 0310b0e1
    bxeq     lr                       @ 02023698 1eff2f01
    tst      r1, #0x80000000          @ 0202369C 020111e3
    bxeq     lr                       @ 020236A0 1eff2f01
    lsls     r1, r1, #1               @ 020236A4 8110b0e1
    andseq   r1, r0, #1               @ 020236A8 01101002
    addne    r0, r0, #1               @ 020236AC 01008012
    bx       lr                       @ 020236B0 1eff2fe1
loc_020236B4:
    orr      r0, r0, r1, lsl #12      @ 020236B4 010680e1
    movs     r1, r0                   @ 020236B8 0010b0e1
    mov      r0, r2                   @ 020236BC 0200a0e1
    addne    r0, r0, #1               @ 020236C0 01008012
    bx       lr                       @ 020236C4 1eff2fe1
loc_020236C8:
    mov      r0, r2                   @ 020236C8 0200a0e1
    bx       lr                       @ 020236CC 1eff2fe1
loc_020236D0:
    mov      r0, #0xff000000          @ 020236D0 ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 020236D4 a00082e1
    bx       lr                       @ 020236D8 1eff2fe1

@ ======================================================================
@ sub_020236DC  [arm]  addr=0x020236DC size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020236DC:
    .arm
    ands     r2, r0, #0x80000000      @ 020236DC 022110e2
    rsbmi    r0, r0, #0               @ 020236E0 00006042
    cmp      r0, #0                   @ 020236E4 000050e3
    mov      r1, #0                   @ 020236E8 0010a0e3
    bxeq     lr                       @ 020236EC 1eff2f01
    mov      r3, #0x400               @ 020236F0 013ba0e3
    add      r3, r3, #0x1e            @ 020236F4 1e3083e2
    clz      ip, r0                   @ 020236F8 10cf6fe1
    lsls     r0, r0, ip               @ 020236FC 100cb0e1
    sub      r3, r3, ip               @ 02023700 0c3043e0
    movs     r1, r0                   @ 02023704 0010b0e1
    lsl      r0, r1, #0x15            @ 02023708 810aa0e1
    add      r1, r1, r1               @ 0202370C 011081e0
    orr      r1, r2, r1, lsr #12      @ 02023710 211682e1
    orr      r1, r1, r3, lsl #20      @ 02023714 031a81e1
    bx       lr                       @ 02023718 1eff2fe1

@ ======================================================================
@ sub_0202371C  [arm]  addr=0x0202371C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202371C:
    .arm
    cmp      r0, #0                   @ 0202371C 000050e3
    mov      r1, #0                   @ 02023720 0010a0e3
    bxeq     lr                       @ 02023724 1eff2f01
    mov      r3, #0x400               @ 02023728 013ba0e3
    add      r3, r3, #0x1e            @ 0202372C 1e3083e2
    bmi      loc_02023740             @ 02023730 0200004a
    clz      ip, r0                   @ 02023734 10cf6fe1
    lsls     r0, r0, ip               @ 02023738 100cb0e1
    sub      r3, r3, ip               @ 0202373C 0c3043e0
loc_02023740:
    mov      r1, r0                   @ 02023740 0010a0e1
    lsl      r0, r1, #0x15            @ 02023744 810aa0e1
    add      r1, r1, r1               @ 02023748 011081e0
    lsr      r1, r1, #0xc             @ 0202374C 2116a0e1
    orr      r1, r1, r3, lsl #20      @ 02023750 031a81e1
    bx       lr                       @ 02023754 1eff2fe1

@ ======================================================================
@ sub_02023758  [arm]  addr=0x02023758 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023758:
    .arm
    mov      ip, #0x200000            @ 02023758 02c6a0e3
    cmn      ip, r1, lsl #1           @ 0202375C 81007ce1
    bhs      loc_020237CC             @ 02023760 1900002a
    cmn      ip, r3, lsl #1           @ 02023764 83007ce1
    bhs      loc_020237E0             @ 02023768 1c00002a

@ ======================================================================
@ sub_0202376C  [arm]  addr=0x0202376C size=0x84  category=unknown
@   - Contains a loop
@   - Calls: sub_0202376C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202376C:
    .arm
    orrs     ip, r3, r1               @ 0202376C 01c093e1
    bmi      loc_0202379C             @ 02023770 0900004a
    cmp      r1, r3                   @ 02023774 030051e1
    cmpeq    r0, r2                   @ 02023778 02005001
    movhi    r0, #1                   @ 0202377C 0100a083
    movls    r0, #0                   @ 02023780 0000a093
    bx       lr                       @ 02023784 1eff2fe1
loc_02023788:
    mov      r0, #0                   @ 02023788 0000a0e3
    mrs      ip, apsr                 @ 0202378C 00c00fe1
    bic      ip, ip, #0x20000000      @ 02023790 02c2cce3
    msr      apsr_nzcvq, ip           @ 02023794 0cf028e1
    bx       lr                       @ 02023798 1eff2fe1
loc_0202379C:
    orr      ip, r0, ip, lsl #1       @ 0202379C 8cc080e1
    orrs     ip, ip, r2               @ 020237A0 02c09ce1
    moveq    r0, #0                   @ 020237A4 0000a003
    mrs      ip, apsr                 @ 020237A8 00c00fe1
    bic      ip, ip, #0x20000000      @ 020237AC 02c2cce3
    msr      apsr_nzcvq, ip           @ 020237B0 0cf028e1
    bxeq     lr                       @ 020237B4 1eff2f01
    cmp      r3, r1                   @ 020237B8 010053e1
    cmpeq    r2, r0                   @ 020237BC 00005201
    movhi    r0, #1                   @ 020237C0 0100a083
    movls    r0, #0                   @ 020237C4 0000a093
    bx       lr                       @ 020237C8 1eff2fe1
loc_020237CC:
    bne      loc_02023788             @ 020237CC edffff1a
    cmp      r0, #0                   @ 020237D0 000050e3
    bhi      loc_02023788             @ 020237D4 ebffff8a
    cmn      ip, r3, lsl #1           @ 020237D8 83007ce1
    blo      sub_0202376C             @ 020237DC e2ffff3a
loc_020237E0:
    bne      loc_02023788             @ 020237E0 e8ffff1a
    cmp      r2, #0                   @ 020237E4 000052e3
    bhi      loc_02023788             @ 020237E8 e6ffff8a
    b        sub_0202376C             @ 020237EC deffffea

@ ======================================================================
@ sub_020237F0  [arm]  addr=0x020237F0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020237F0:
    .arm
    mov      ip, #0x200000            @ 020237F0 02c6a0e3
    cmn      ip, r1, lsl #1           @ 020237F4 81007ce1
    bhs      loc_02023870             @ 020237F8 1c00002a
    cmn      ip, r3, lsl #1           @ 020237FC 83007ce1
    bhs      loc_02023884             @ 02023800 1f00002a

@ ======================================================================
@ sub_02023804  [arm]  addr=0x02023804 size=0x90  category=unknown
@   - Contains a loop
@   - Calls: sub_02023804
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023804:
    .arm
    orrs     ip, r3, r1               @ 02023804 01c093e1
    bmi      loc_02023838             @ 02023808 0a00004a
    cmp      r1, r3                   @ 0202380C 030051e1
    cmpeq    r0, r2                   @ 02023810 02005001
    movls    r0, #1                   @ 02023814 0100a093
    movhi    r0, #0                   @ 02023818 0000a083
    bx       lr                       @ 0202381C 1eff2fe1
loc_02023820:
    mov      r0, #0                   @ 02023820 0000a0e3
    mrs      ip, apsr                 @ 02023824 00c00fe1
    bic      ip, ip, #0x40000000      @ 02023828 01c1cce3
    orr      ip, ip, #0x20000000      @ 0202382C 02c28ce3
    msr      apsr_nzcvq, ip           @ 02023830 0cf028e1
    bx       lr                       @ 02023834 1eff2fe1
loc_02023838:
    orr      ip, r0, ip, lsl #1       @ 02023838 8cc080e1
    orrs     ip, ip, r2               @ 0202383C 02c09ce1
    moveq    r0, #1                   @ 02023840 0100a003
    bne      loc_0202385C             @ 02023844 0400001a
    mrs      ip, apsr                 @ 02023848 00c00fe1
    bic      ip, ip, #0x20000000      @ 0202384C 02c2cce3
    orr      ip, ip, #0x40000000      @ 02023850 01c18ce3
    msr      apsr_nzcvq, ip           @ 02023854 0cf028e1
    bxeq     lr                       @ 02023858 1eff2f01
loc_0202385C:
    cmp      r3, r1                   @ 0202385C 010053e1
    cmpeq    r2, r0                   @ 02023860 00005201
    movls    r0, #1                   @ 02023864 0100a093
    movhi    r0, #0                   @ 02023868 0000a083
    bx       lr                       @ 0202386C 1eff2fe1
loc_02023870:
    bne      loc_02023820             @ 02023870 eaffff1a
    cmp      r0, #0                   @ 02023874 000050e3
    bhi      loc_02023820             @ 02023878 e8ffff8a
    cmn      ip, r3, lsl #1           @ 0202387C 83007ce1
    blo      sub_02023804             @ 02023880 dfffff3a
loc_02023884:
    bne      loc_02023820             @ 02023884 e5ffff1a
    cmp      r2, #0                   @ 02023888 000052e3
    bhi      loc_02023820             @ 0202388C e3ffff8a
    b        sub_02023804             @ 02023890 dbffffea

@ ======================================================================
@ sub_02023894  [arm]  addr=0x02023894 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023894:
    .arm
    mov      ip, #0x200000            @ 02023894 02c6a0e3
    cmn      ip, r1, lsl #1           @ 02023898 81007ce1
    bhs      loc_0202390C             @ 0202389C 1a00002a
    cmn      ip, r3, lsl #1           @ 020238A0 83007ce1
    bhs      loc_02023920             @ 020238A4 1d00002a

@ ======================================================================
@ sub_020238A8  [arm]  addr=0x020238A8 size=0x88  category=unknown
@   - Contains a loop
@   - Calls: sub_020238A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020238A8:
    .arm
    orrs     ip, r3, r1               @ 020238A8 01c093e1
    bmi      loc_020238D8             @ 020238AC 0900004a
    cmp      r1, r3                   @ 020238B0 030051e1
    cmpeq    r0, r2                   @ 020238B4 02005001
    movlo    r0, #1                   @ 020238B8 0100a033
    movhs    r0, #0                   @ 020238BC 0000a023
    bx       lr                       @ 020238C0 1eff2fe1
loc_020238C4:
    mov      r0, #0                   @ 020238C4 0000a0e3
    mrs      ip, apsr                 @ 020238C8 00c00fe1
    orr      ip, ip, #0x20000000      @ 020238CC 02c28ce3
    msr      apsr_nzcvq, ip           @ 020238D0 0cf028e1
    bx       lr                       @ 020238D4 1eff2fe1
loc_020238D8:
    orr      ip, r0, ip, lsl #1       @ 020238D8 8cc080e1
    orrs     ip, ip, r2               @ 020238DC 02c09ce1
    moveq    r0, #0                   @ 020238E0 0000a003
    bne      loc_020238F8             @ 020238E4 0300001a
    mrs      ip, apsr                 @ 020238E8 00c00fe1
    orr      ip, ip, #0x20000000      @ 020238EC 02c28ce3
    msr      apsr_nzcvq, ip           @ 020238F0 0cf028e1
    bxeq     lr                       @ 020238F4 1eff2f01
loc_020238F8:
    cmp      r3, r1                   @ 020238F8 010053e1
    cmpeq    r2, r0                   @ 020238FC 00005201
    movlo    r0, #1                   @ 02023900 0100a033
    movhs    r0, #0                   @ 02023904 0000a023
    bx       lr                       @ 02023908 1eff2fe1
loc_0202390C:
    bne      loc_020238C4             @ 0202390C ecffff1a
    cmp      r0, #0                   @ 02023910 000050e3
    bhi      loc_020238C4             @ 02023914 eaffff8a
    cmn      ip, r3, lsl #1           @ 02023918 83007ce1
    blo      sub_020238A8             @ 0202391C e1ffff3a
loc_02023920:
    bne      loc_020238C4             @ 02023920 e7ffff1a
    cmp      r2, #0                   @ 02023924 000052e3
    bhi      loc_020238C4             @ 02023928 e5ffff8a
    b        sub_020238A8             @ 0202392C ddffffea

@ ======================================================================
@ sub_02023930  [arm]  addr=0x02023930 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02023930:
    .arm
    mov      ip, #0x200000            @ 02023930 02c6a0e3
    cmn      ip, r1, lsl #1           @ 02023934 81007ce1
    bhs      loc_02023998             @ 02023938 1600002a
    cmn      ip, r3, lsl #1           @ 0202393C 83007ce1
    bhs      loc_020239AC             @ 02023940 1900002a

@ ======================================================================
@ sub_02023944  [arm]  addr=0x02023944 size=0x78  category=unknown
@   - Contains a loop
@   - Calls: sub_02023944
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023944:
    .arm
    orrs     ip, r3, r1               @ 02023944 01c093e1
    bmi      loc_02023974             @ 02023948 0900004a
    cmp      r1, r3                   @ 0202394C 030051e1
    cmpeq    r0, r2                   @ 02023950 02005001
    moveq    r0, #1                   @ 02023954 0100a003
    movne    r0, #0                   @ 02023958 0000a013
    bx       lr                       @ 0202395C 1eff2fe1
loc_02023960:
    mov      r0, #0                   @ 02023960 0000a0e3
    mrs      ip, apsr                 @ 02023964 00c00fe1
    bic      ip, ip, #0x40000000      @ 02023968 01c1cce3
    msr      apsr_nzcvq, ip           @ 0202396C 0cf028e1
    bx       lr                       @ 02023970 1eff2fe1
loc_02023974:
    orr      ip, r0, ip, lsl #1       @ 02023974 8cc080e1
    orrs     ip, ip, r2               @ 02023978 02c09ce1
    moveq    r0, #1                   @ 0202397C 0100a003
    bxeq     lr                       @ 02023980 1eff2f01
    cmp      r3, r1                   @ 02023984 010053e1
    cmpeq    r2, r0                   @ 02023988 00005201
    moveq    r0, #1                   @ 0202398C 0100a003
    movne    r0, #0                   @ 02023990 0000a013
    bx       lr                       @ 02023994 1eff2fe1
loc_02023998:
    bne      loc_02023960             @ 02023998 f0ffff1a
    cmp      r0, #0                   @ 0202399C 000050e3
    bhi      loc_02023960             @ 020239A0 eeffff8a
    cmn      ip, r3, lsl #1           @ 020239A4 83007ce1
    blo      sub_02023944             @ 020239A8 e5ffff3a
loc_020239AC:
    bne      loc_02023960             @ 020239AC ebffff1a
    cmp      r2, #0                   @ 020239B0 000052e3
    bhi      loc_02023960             @ 020239B4 e9ffff8a
    b        sub_02023944             @ 020239B8 e1ffffea

@ ======================================================================
@ sub_020239BC  [arm]  addr=0x020239BC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020239BC:
    .arm
    mov      ip, #0x200000            @ 020239BC 02c6a0e3
    cmn      ip, r1, lsl #1           @ 020239C0 81007ce1
    bhs      loc_02023A24             @ 020239C4 1600002a
    cmn      ip, r3, lsl #1           @ 020239C8 83007ce1
    bhs      loc_02023A38             @ 020239CC 1900002a

@ ======================================================================
@ sub_020239D0  [arm]  addr=0x020239D0 size=0xD4  category=unknown
@   - Contains a loop
@   - Calls: sub_020239D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020239D0:
    .arm
    orrs     ip, r3, r1               @ 020239D0 01c093e1
    bmi      loc_02023A00             @ 020239D4 0900004a
    cmp      r1, r3                   @ 020239D8 030051e1
    cmpeq    r0, r2                   @ 020239DC 02005001
    movne    r0, #1                   @ 020239E0 0100a013
    moveq    r0, #0                   @ 020239E4 0000a003
    bx       lr                       @ 020239E8 1eff2fe1
loc_020239EC:
    mov      r0, #1                   @ 020239EC 0100a0e3
    mrs      ip, apsr                 @ 020239F0 00c00fe1
    bic      ip, ip, #0x40000000      @ 020239F4 01c1cce3
    msr      apsr_nzcvq, ip           @ 020239F8 0cf028e1
    bx       lr                       @ 020239FC 1eff2fe1
loc_02023A00:
    orr      ip, r0, ip, lsl #1       @ 02023A00 8cc080e1
    orrs     ip, ip, r2               @ 02023A04 02c09ce1
    moveq    r0, #0                   @ 02023A08 0000a003
    bxeq     lr                       @ 02023A0C 1eff2f01
    cmp      r3, r1                   @ 02023A10 010053e1
    cmpeq    r2, r0                   @ 02023A14 00005201
    movne    r0, #1                   @ 02023A18 0100a013
    moveq    r0, #0                   @ 02023A1C 0000a003
    bx       lr                       @ 02023A20 1eff2fe1
loc_02023A24:
    bne      loc_020239EC             @ 02023A24 f0ffff1a
    cmp      r0, #0                   @ 02023A28 000050e3
    bhi      loc_020239EC             @ 02023A2C eeffff8a
    cmn      ip, r3, lsl #1           @ 02023A30 83007ce1
    blo      sub_020239D0             @ 02023A34 e5ffff3a
loc_02023A38:
    bne      loc_020239EC             @ 02023A38 ebffff1a
    cmp      r2, #0                   @ 02023A3C 000052e3
    bhi      loc_020239EC             @ 02023A40 e9ffff8a
    b        sub_020239D0             @ 02023A44 e1ffffea
    .word    0xE3A034FF          @ 02023A48
    .word    0xE1530080          @ 02023A4C
    .word    0x21530081          @ 02023A50
    .word    0x3A00000D          @ 02023A54
    .word    0xE3500000          @ 02023A58
    .word    0x43C00102          @ 02023A5C
    .word    0x42600000          @ 02023A60
    .word    0xE3510000          @ 02023A64
    .word    0x43C11102          @ 02023A68
    .word    0x42611000          @ 02023A6C
    .word    0xE1500001          @ 02023A70
    .word    0xA3A00001          @ 02023A74
    .word    0xB3A00000          @ 02023A78
    .word    0xE10FC000          @ 02023A7C
    .word    0xB3CCC202          @ 02023A80
    .word    0xA38CC202          @ 02023A84
    .word    0xE128F00C          @ 02023A88
    .word    0xE12FFF1E          @ 02023A8C
    .word    0xE3A00000          @ 02023A90
    .word    0xE10FC000          @ 02023A94
    .word    0xE3CCC202          @ 02023A98
    .word    0xE128F00C          @ 02023A9C
    .word    0xE12FFF1E          @ 02023AA0

@ ======================================================================
@ sub_02023AA4  [arm]  addr=0x02023AA4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023AEC
@   - Called from 4 known site(s)
@ ======================================================================
sub_02023AA4:
    .arm
    mov      r3, #0xff000000          @ 02023AA4 ff34a0e3
    cmp      r3, r0, lsl #1           @ 02023AA8 800053e1
    cmphs    r3, r1, lsl #1           @ 02023AAC 81005321
    blo      sub_02023AEC             @ 02023AB0 0d00003a
    cmp      r0, #0                   @ 02023AB4 000050e3
    bicmi    r0, r0, #0x80000000      @ 02023AB8 0201c043
    rsbmi    r0, r0, #0               @ 02023ABC 00006042
    cmp      r1, #0                   @ 02023AC0 000051e3
    bicmi    r1, r1, #0x80000000      @ 02023AC4 0211c143
    rsbmi    r1, r1, #0               @ 02023AC8 00106142
    cmp      r0, r1                   @ 02023ACC 010050e1
    movgt    r0, #1                   @ 02023AD0 0100a0c3
    movle    r0, #0                   @ 02023AD4 0000a0d3
    mrs      ip, apsr                 @ 02023AD8 00c00fe1
    bicle    ip, ip, #0x20000000      @ 02023ADC 02c2ccd3
    orrgt    ip, ip, #0x20000000      @ 02023AE0 02c28cc3
    msr      apsr_nzcvq, ip           @ 02023AE4 0cf028e1
    bx       lr                       @ 02023AE8 1eff2fe1

@ ======================================================================
@ sub_02023AEC  [arm]  addr=0x02023AEC size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023AEC:
    .arm
    mov      r0, #0                   @ 02023AEC 0000a0e3
    mrs      ip, apsr                 @ 02023AF0 00c00fe1
    bic      ip, ip, #0x20000000      @ 02023AF4 02c2cce3
    msr      apsr_nzcvq, ip           @ 02023AF8 0cf028e1
    bx       lr                       @ 02023AFC 1eff2fe1
    .word    0xE3A034FF          @ 02023B00
    .word    0xE1530080          @ 02023B04
    .word    0x21530081          @ 02023B08
    .word    0x3A00000F          @ 02023B0C
    .word    0xE3500000          @ 02023B10
    .word    0x43C00102          @ 02023B14
    .word    0x42600000          @ 02023B18
    .word    0xE3510000          @ 02023B1C
    .word    0x43C11102          @ 02023B20
    .word    0x42611000          @ 02023B24
    .word    0xE1500001          @ 02023B28
    .word    0xD3A00001          @ 02023B2C
    .word    0xC3A00000          @ 02023B30
    .word    0xE10FC000          @ 02023B34
    .word    0xC38CC202          @ 02023B38
    .word    0xC3CCC101          @ 02023B3C
    .word    0xD3CCC202          @ 02023B40
    .word    0xD38CC101          @ 02023B44
    .word    0xE128F00C          @ 02023B48
    .word    0xE12FFF1E          @ 02023B4C
    .word    0xE3A00000          @ 02023B50
    .word    0xE10FC000          @ 02023B54
    .word    0xE3CCC101          @ 02023B58
    .word    0xE38CC202          @ 02023B5C
    .word    0xE128F00C          @ 02023B60
    .word    0xE12FFF1E          @ 02023B64

@ ======================================================================
@ sub_02023B68  [arm]  addr=0x02023B68 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023BB0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023B68:
    .arm
    mov      r3, #0xff000000          @ 02023B68 ff34a0e3
    cmp      r3, r0, lsl #1           @ 02023B6C 800053e1
    cmphs    r3, r1, lsl #1           @ 02023B70 81005321
    blo      sub_02023BB0             @ 02023B74 0d00003a
    cmp      r0, #0                   @ 02023B78 000050e3
    bicmi    r0, r0, #0x80000000      @ 02023B7C 0201c043
    rsbmi    r0, r0, #0               @ 02023B80 00006042
    cmp      r1, #0                   @ 02023B84 000051e3
    bicmi    r1, r1, #0x80000000      @ 02023B88 0211c143
    rsbmi    r1, r1, #0               @ 02023B8C 00106142
    cmp      r0, r1                   @ 02023B90 010050e1
    movlt    r0, #1                   @ 02023B94 0100a0b3
    movge    r0, #0                   @ 02023B98 0000a0a3
    mrs      ip, apsr                 @ 02023B9C 00c00fe1
    orrge    ip, ip, #0x20000000      @ 02023BA0 02c28ca3
    biclt    ip, ip, #0x20000000      @ 02023BA4 02c2ccb3
    msr      apsr_nzcvq, ip           @ 02023BA8 0cf028e1
    bx       lr                       @ 02023BAC 1eff2fe1

@ ======================================================================
@ sub_02023BB0  [arm]  addr=0x02023BB0 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023BB0:
    .arm
    mov      r0, #0                   @ 02023BB0 0000a0e3
    mrs      ip, apsr                 @ 02023BB4 00c00fe1
    orr      ip, ip, #0x20000000      @ 02023BB8 02c28ce3
    msr      apsr_nzcvq, ip           @ 02023BBC 0cf028e1
    bx       lr                       @ 02023BC0 1eff2fe1
    .word    0xE3A034FF          @ 02023BC4
    .word    0xE1530080          @ 02023BC8
    .word    0x3A000011          @ 02023BCC
    .word    0xE1530081          @ 02023BD0
    .word    0x3A00000F          @ 02023BD4
    .word    0xE1803001          @ 02023BD8
    .word    0xE1B03083          @ 02023BDC
    .word    0x03A00001          @ 02023BE0
    .word    0x1A000003          @ 02023BE4
    .word    0xE10FC000          @ 02023BE8
    .word    0xE38CC101          @ 02023BEC
    .word    0xE128F00C          @ 02023BF0
    .word    0xE12FFF1E          @ 02023BF4
    .word    0xE1500001          @ 02023BF8
    .word    0x03A00001          @ 02023BFC
    .word    0x13A00000          @ 02023C00
    .word    0xE10FC000          @ 02023C04
    .word    0x038CC101          @ 02023C08
    .word    0x13CCC101          @ 02023C0C
    .word    0xE128F00C          @ 02023C10
    .word    0xE12FFF1E          @ 02023C14
    .word    0xE3A00000          @ 02023C18
    .word    0xE10FC000          @ 02023C1C
    .word    0xE3CCC101          @ 02023C20
    .word    0xE128F00C          @ 02023C24
    .word    0xE12FFF1E          @ 02023C28

@ ======================================================================
@ strlen_02023C2C  [arm]  addr=0x02023C2C size=0x84  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
strlen_02023C2C:
    .arm
    and      r2, r0, #0x80000000      @ 02023C2C 022100e2
    lsr      ip, r0, #0x17            @ 02023C30 a0cba0e1
    lsl      r3, r0, #9               @ 02023C34 8034a0e1
    ands     ip, ip, #0xff            @ 02023C38 ffc01ce2
    beq      loc_02023C5C             @ 02023C3C 0600000a
    cmp      ip, #0xff                @ 02023C40 ff005ce3
    beq      loc_02023C88             @ 02023C44 0f00000a
loc_02023C48:
    add      ip, ip, #0x380           @ 02023C48 0ecd8ce2
    lsl      r0, r3, #0x14            @ 02023C4C 030aa0e1
    orr      r1, r2, r3, lsr #12      @ 02023C50 231682e1
    orr      r1, r1, ip, lsl #20      @ 02023C54 0c1a81e1
    bx       lr                       @ 02023C58 1eff2fe1
loc_02023C5C:
    cmp      r3, #0                   @ 02023C5C 000053e3
    bne      loc_02023C70             @ 02023C60 0200001a
    mov      r1, r2                   @ 02023C64 0210a0e1
    mov      r0, #0                   @ 02023C68 0000a0e3
    bx       lr                       @ 02023C6C 1eff2fe1
loc_02023C70:
    lsr      r3, r3, #1               @ 02023C70 a330a0e1
    clz      ip, r3                   @ 02023C74 13cf6fe1
    lsls     r3, r3, ip               @ 02023C78 133cb0e1
    rsb      ip, ip, #1               @ 02023C7C 01c06ce2
    add      r3, r3, r3               @ 02023C80 033083e0
    b        loc_02023C48             @ 02023C84 efffffea
loc_02023C88:
    cmp      r3, #0                   @ 02023C88 000053e3
    bhi      loc_02023CA0             @ 02023C8C 0300008a
    ldr      r1, [pc, #0x14]          @ 02023C90 14109fe5
    orr      r1, r1, r2               @ 02023C94 021081e1
    mov      r0, #0                   @ 02023C98 0000a0e3
    bx       lr                       @ 02023C9C 1eff2fe1
loc_02023CA0:
    mvn      r0, #0                   @ 02023CA0 0000e0e3
    bic      r1, r0, #0x80000000      @ 02023CA4 0211c0e3
    bx       lr                       @ 02023CA8 1eff2fe1
    .word    0x7FF00000          @ 02023CAC

@ ======================================================================
@ sub_02023CB0  [arm]  addr=0x02023CB0 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023CB0:
    .arm
    ands     r2, r0, #0x80000000      @ 02023CB0 022110e2
    rsbmi    r0, r0, #0               @ 02023CB4 00006042
    cmp      r0, #0                   @ 02023CB8 000050e3
    bxeq     lr                       @ 02023CBC 1eff2f01
    clz      r3, r0                   @ 02023CC0 103f6fe1
    lsls     r0, r0, r3               @ 02023CC4 1003b0e1
    rsb      r3, r3, #0x9e            @ 02023CC8 9e3063e2
    ands     r1, r0, #0xff            @ 02023CCC ff1010e2
    add      r0, r0, r0               @ 02023CD0 000080e0
    orr      r0, r2, r0, lsr #9       @ 02023CD4 a00482e1
    orr      r0, r0, r3, lsl #23      @ 02023CD8 830b80e1
    bxeq     lr                       @ 02023CDC 1eff2f01
    tst      r1, #0x80                @ 02023CE0 800011e3
    bxeq     lr                       @ 02023CE4 1eff2f01
    ands     r3, r1, #0x7f            @ 02023CE8 7f3011e2
    andseq   r3, r0, #1               @ 02023CEC 01301002
    addne    r0, r0, #1               @ 02023CF0 01008012
    bx       lr                       @ 02023CF4 1eff2fe1

@ ======================================================================
@ sub_02023CF8  [arm]  addr=0x02023CF8 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023CF8:
    .arm
    cmp      r0, #0                   @ 02023CF8 000050e3
    bxeq     lr                       @ 02023CFC 1eff2f01
    mov      r3, #0x9e                @ 02023D00 9e30a0e3
    bmi      loc_02023D14             @ 02023D04 0200004a
    clz      ip, r0                   @ 02023D08 10cf6fe1
    lsls     r0, r0, ip               @ 02023D0C 100cb0e1
    sub      r3, r3, ip               @ 02023D10 0c3043e0
loc_02023D14:
    ands     r2, r0, #0xff            @ 02023D14 ff2010e2
    add      r0, r0, r0               @ 02023D18 000080e0
    lsr      r0, r0, #9               @ 02023D1C a004a0e1
    orr      r0, r0, r3, lsl #23      @ 02023D20 830b80e1
    bxeq     lr                       @ 02023D24 1eff2f01
    tst      r2, #0x80                @ 02023D28 800012e3
    bxeq     lr                       @ 02023D2C 1eff2f01
    ands     r1, r2, #0x7f            @ 02023D30 7f1012e2
    andseq   r1, r0, #1               @ 02023D34 01101002
    addne    r0, r0, #1               @ 02023D38 01008012
    bx       lr                       @ 02023D3C 1eff2fe1

@ ======================================================================
@ sub_02023D40  [arm]  addr=0x02023D40 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023D40:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02023D40 f0582de9
    mov      r4, r1                   @ 02023D44 0140a0e1
    orr      r4, r4, #1               @ 02023D48 014084e3
    b        loc_02023D60             @ 02023D4C 030000ea

@ ======================================================================
@ sub_02023D50  [arm]  addr=0x02023D50 size=0xC0  category=unknown
@   - Contains a loop
@   - Calls: sub_02023F68, sub_02023E10
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023D50:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02023D50 f0582de9
    eor      r4, r1, r3               @ 02023D54 034021e0
    asr      r4, r4, #1               @ 02023D58 c440a0e1
    lsl      r4, r4, #1               @ 02023D5C 8440a0e1
loc_02023D60:
    orrs     r5, r3, r2               @ 02023D60 025093e1
    bne      loc_02023D70             @ 02023D64 0100001a
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023D68 f058bde8
    bx       lr                       @ 02023D6C 1eff2fe1
loc_02023D70:
    lsr      r5, r0, #0x1f            @ 02023D70 a05fa0e1
    add      r5, r5, r1               @ 02023D74 015085e0
    lsr      r6, r2, #0x1f            @ 02023D78 a26fa0e1
    add      r6, r6, r3               @ 02023D7C 036086e0
    orrs     r6, r5, r6               @ 02023D80 066095e1
    bne      loc_02023DA4             @ 02023D84 0600001a
    mov      r1, r2                   @ 02023D88 0210a0e1
    bl       sub_02023F68             @ 02023D8C 750000eb
    ands     r4, r4, #1               @ 02023D90 014014e2
    movne    r0, r1                   @ 02023D94 0100a011
    asr      r1, r0, #0x1f            @ 02023D98 c01fa0e1
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023D9C f058bde8
    bx       lr                       @ 02023DA0 1eff2fe1
loc_02023DA4:
    cmp      r1, #0                   @ 02023DA4 000051e3
    bge      loc_02023DB4             @ 02023DA8 010000aa
    rsbs     r0, r0, #0               @ 02023DAC 000070e2
    rsc      r1, r1, #0               @ 02023DB0 0010e1e2
loc_02023DB4:
    cmp      r3, #0                   @ 02023DB4 000053e3
    bge      loc_02023DC4             @ 02023DB8 010000aa
    rsbs     r2, r2, #0               @ 02023DBC 002072e2
    rsc      r3, r3, #0               @ 02023DC0 0030e3e2
loc_02023DC4:
    orrs     r5, r1, r0               @ 02023DC4 005091e1
    beq      loc_02023EE8             @ 02023DC8 4600000a
    mov      r5, #0                   @ 02023DCC 0050a0e3
    mov      r6, #1                   @ 02023DD0 0160a0e3
    cmp      r3, #0                   @ 02023DD4 000053e3
    bmi      loc_02023DF0             @ 02023DD8 0400004a
loc_02023DDC:
    add      r5, r5, #1               @ 02023DDC 015085e2
    adds     r2, r2, r2               @ 02023DE0 022092e0
    adcs     r3, r3, r3               @ 02023DE4 0330b3e0
    bpl      loc_02023DDC             @ 02023DE8 fbffff5a
    add      r6, r6, r5               @ 02023DEC 056086e0
loc_02023DF0:
    cmp      r1, #0                   @ 02023DF0 000051e3
    blt      sub_02023E10             @ 02023DF4 050000ba
loc_02023DF8:
    cmp      r6, #1                   @ 02023DF8 010056e3
    beq      sub_02023E10             @ 02023DFC 0300000a
    sub      r6, r6, #1               @ 02023E00 016046e2
    adds     r0, r0, r0               @ 02023E04 000090e0
    adcs     r1, r1, r1               @ 02023E08 0110b1e0
    bpl      loc_02023DF8             @ 02023E0C f9ffff5a

@ ======================================================================
@ sub_02023E10  [arm]  addr=0x02023E10 size=0xC8  category=unknown
@   - Contains a loop
@   - Calls: sub_02023ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02023E10:
    .arm
    mov      r7, #0                   @ 02023E10 0070a0e3
    mov      ip, #0                   @ 02023E14 00c0a0e3
    mov      fp, #0                   @ 02023E18 00b0a0e3
    b        loc_02023E38             @ 02023E1C 050000ea
loc_02023E20:
    orr      ip, ip, #1               @ 02023E20 01c08ce3
    subs     r6, r6, #1               @ 02023E24 016056e2
    beq      loc_02023E90             @ 02023E28 1800000a
    adds     r0, r0, r0               @ 02023E2C 000090e0
    adcs     r1, r1, r1               @ 02023E30 0110b1e0
    adcs     r7, r7, r7               @ 02023E34 0770b7e0
loc_02023E38:
    subs     r0, r0, r2               @ 02023E38 020050e0
    sbcs     r1, r1, r3               @ 02023E3C 0310d1e0
    sbcs     r7, r7, #0               @ 02023E40 0070d7e2
    adds     ip, ip, ip               @ 02023E44 0cc09ce0
    adc      fp, fp, fp               @ 02023E48 0bb0abe0
    cmp      r7, #0                   @ 02023E4C 000057e3
    bge      loc_02023E20             @ 02023E50 f2ffffaa
loc_02023E54:
    subs     r6, r6, #1               @ 02023E54 016056e2
    beq      loc_02023E88             @ 02023E58 0a00000a
    adds     r0, r0, r0               @ 02023E5C 000090e0
    adcs     r1, r1, r1               @ 02023E60 0110b1e0
    adc      r7, r7, r7               @ 02023E64 0770a7e0
    adds     r0, r0, r2               @ 02023E68 020090e0
    adcs     r1, r1, r3               @ 02023E6C 0310b1e0
    adc      r7, r7, #0               @ 02023E70 0070a7e2
    adds     ip, ip, ip               @ 02023E74 0cc09ce0
    adc      fp, fp, fp               @ 02023E78 0bb0abe0
    cmp      r7, #0                   @ 02023E7C 000057e3
    bge      loc_02023E20             @ 02023E80 e6ffffaa
    b        loc_02023E54             @ 02023E84 f2ffffea
loc_02023E88:
    adds     r0, r0, r2               @ 02023E88 020090e0
    adc      r1, r1, r3               @ 02023E8C 0310a1e0
loc_02023E90:
    ands     r7, r4, #1               @ 02023E90 017014e2
    moveq    r0, ip                   @ 02023E94 0c00a001
    moveq    r1, fp                   @ 02023E98 0b10a001
    beq      loc_02023EC8             @ 02023E9C 0900000a
    subs     r7, r5, #0x20            @ 02023EA0 207055e2
    lsrge    r0, r1, r7               @ 02023EA4 3107a0a1
    bge      loc_02023EEC             @ 02023EA8 0f0000aa
    rsb      r7, r5, #0x20            @ 02023EAC 207065e2
    lsr      r0, r0, r5               @ 02023EB0 3005a0e1
    orr      r0, r0, r1, lsl r7       @ 02023EB4 110780e1
    lsr      r1, r1, r5               @ 02023EB8 3115a0e1
    b        loc_02023EC8             @ 02023EBC 010000ea
    .word    0xE1A00731          @ 02023EC0
    .word    0xE3A01000          @ 02023EC4
loc_02023EC8:
    cmp      r4, #0                   @ 02023EC8 000054e3
    blt      sub_02023ED8             @ 02023ECC 010000ba
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023ED0 f058bde8
    bx       lr                       @ 02023ED4 1eff2fe1

@ ======================================================================
@ sub_02023ED8  [arm]  addr=0x02023ED8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023ED8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023ED8:
    .arm
    rsbs     r0, r0, #0               @ 02023ED8 000070e2
    rsc      r1, r1, #0               @ 02023EDC 0010e1e2
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023EE0 f058bde8
    bx       lr                       @ 02023EE4 1eff2fe1
loc_02023EE8:
    mov      r0, #0                   @ 02023EE8 0000a0e3
loc_02023EEC:
    mov      r1, #0                   @ 02023EEC 0010a0e3
    cmp      r4, #0                   @ 02023EF0 000054e3
    blt      sub_02023ED8             @ 02023EF4 f7ffffba
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023EF8 f058bde8
    bx       lr                       @ 02023EFC 1eff2fe1

@ ======================================================================
@ thunk_02023F00  [arm]  addr=0x02023F00 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 25 known site(s)
@ ======================================================================
thunk_02023F00:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02023F00 f0582de9
    mov      r4, #0                   @ 02023F04 0040a0e3
    b        loc_02023F14             @ 02023F08 010000ea

@ ======================================================================
@ sub_02023F0C  [arm]  addr=0x02023F0C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202417C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02023F0C:
    .arm
    push     {r4, r5, r6, r7, fp, ip, lr} @ 02023F0C f0582de9
    mov      r4, #1                   @ 02023F10 0140a0e3
loc_02023F14:
    orrs     r5, r3, r2               @ 02023F14 025093e1
    bne      loc_02023F24             @ 02023F18 0100001a
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023F1C f058bde8
    bx       lr                       @ 02023F20 1eff2fe1
loc_02023F24:
    orrs     r5, r1, r3               @ 02023F24 035091e1
    bne      loc_02023DC4             @ 02023F28 a5ffff1a
    mov      r1, r2                   @ 02023F2C 0210a0e1
    bl       sub_0202417C             @ 02023F30 910000eb
    cmp      r4, #0                   @ 02023F34 000054e3
    movne    r0, r1                   @ 02023F38 0100a011
    mov      r1, #0                   @ 02023F3C 0010a0e3
    pop      {r4, r5, r6, r7, fp, ip, lr} @ 02023F40 f058bde8
    bx       lr                       @ 02023F44 1eff2fe1

@ ======================================================================
@ sub_02023F48  [arm]  addr=0x02023F48 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02023F48:
    .arm
    push     {r4, r5, lr}             @ 02023F48 30402de9
    umull    r5, r4, r0, r2           @ 02023F4C 905284e0
    mla      r4, r0, r3, r4           @ 02023F50 904324e0
    mla      r4, r2, r1, r4           @ 02023F54 924124e0
    mov      r1, r4                   @ 02023F58 0410a0e1
    mov      r0, r5                   @ 02023F5C 0500a0e1
    pop      {r4, r5, lr}             @ 02023F60 3040bde8
    bx       lr                       @ 02023F64 1eff2fe1

@ ======================================================================
@ sub_02023F68  [arm]  addr=0x02023F68 size=0x1F8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02024160
@   - Called from 30 known site(s)
@ ======================================================================
sub_02023F68:
    .arm
    eor      ip, r0, r1               @ 02023F68 01c020e0
    and      ip, ip, #0x80000000      @ 02023F6C 02c10ce2
    cmp      r0, #0                   @ 02023F70 000050e3
    rsblt    r0, r0, #0               @ 02023F74 000060b2
    addlt    ip, ip, #1               @ 02023F78 01c08cb2
    cmp      r1, #0                   @ 02023F7C 000051e3
    rsblt    r1, r1, #0               @ 02023F80 001061b2
    beq      sub_02024160             @ 02023F84 7500000a
    cmp      r0, r1                   @ 02023F88 010050e1
    movlo    r1, r0                   @ 02023F8C 0010a031
    movlo    r0, #0                   @ 02023F90 0000a033
    blo      sub_02024160             @ 02023F94 7100003a
    mov      r2, #0x1c                @ 02023F98 1c20a0e3
    lsr      r3, r0, #4               @ 02023F9C 2032a0e1
    cmp      r1, r3, lsr #12          @ 02023FA0 230651e1
    suble    r2, r2, #0x10            @ 02023FA4 102042d2
    lsrle    r3, r3, #0x10            @ 02023FA8 2338a0d1
    cmp      r1, r3, lsr #4           @ 02023FAC 230251e1
    suble    r2, r2, #8               @ 02023FB0 082042d2
    lsrle    r3, r3, #8               @ 02023FB4 2334a0d1
    cmp      r1, r3                   @ 02023FB8 030051e1
    suble    r2, r2, #4               @ 02023FBC 042042d2
    lsrle    r3, r3, #4               @ 02023FC0 2332a0d1
    lsl      r0, r0, r2               @ 02023FC4 1002a0e1
    rsb      r1, r1, #0               @ 02023FC8 001061e2
    adds     r0, r0, r0               @ 02023FCC 000090e0
    add      r2, r2, r2, lsl #1       @ 02023FD0 822082e0
    add      pc, pc, r2, lsl #2       @ 02023FD4 02f18fe0
    .word    0xE1A00000          @ 02023FD8
    .word    0xE0B13083          @ 02023FDC
    .word    0x30433001          @ 02023FE0
    .word    0xE0B00000          @ 02023FE4
    .word    0xE0B13083          @ 02023FE8
    .word    0x30433001          @ 02023FEC
    .word    0xE0B00000          @ 02023FF0
    .word    0xE0B13083          @ 02023FF4
    .word    0x30433001          @ 02023FF8
    .word    0xE0B00000          @ 02023FFC
    .word    0xE0B13083          @ 02024000
    .word    0x30433001          @ 02024004
    .word    0xE0B00000          @ 02024008
    .word    0xE0B13083          @ 0202400C
    .word    0x30433001          @ 02024010
    .word    0xE0B00000          @ 02024014
    .word    0xE0B13083          @ 02024018
    .word    0x30433001          @ 0202401C
    .word    0xE0B00000          @ 02024020
    .word    0xE0B13083          @ 02024024
    .word    0x30433001          @ 02024028
    .word    0xE0B00000          @ 0202402C
    .word    0xE0B13083          @ 02024030
    .word    0x30433001          @ 02024034
    .word    0xE0B00000          @ 02024038
    .word    0xE0B13083          @ 0202403C
    .word    0x30433001          @ 02024040
    .word    0xE0B00000          @ 02024044
    .word    0xE0B13083          @ 02024048
    .word    0x30433001          @ 0202404C
    .word    0xE0B00000          @ 02024050
    .word    0xE0B13083          @ 02024054
    .word    0x30433001          @ 02024058
    .word    0xE0B00000          @ 0202405C
    .word    0xE0B13083          @ 02024060
    .word    0x30433001          @ 02024064
    .word    0xE0B00000          @ 02024068
    .word    0xE0B13083          @ 0202406C
    .word    0x30433001          @ 02024070
    .word    0xE0B00000          @ 02024074
    .word    0xE0B13083          @ 02024078
    .word    0x30433001          @ 0202407C
    .word    0xE0B00000          @ 02024080
    .word    0xE0B13083          @ 02024084
    .word    0x30433001          @ 02024088
    .word    0xE0B00000          @ 0202408C
    .word    0xE0B13083          @ 02024090
    .word    0x30433001          @ 02024094
    .word    0xE0B00000          @ 02024098
    .word    0xE0B13083          @ 0202409C
    .word    0x30433001          @ 020240A0
    .word    0xE0B00000          @ 020240A4
    .word    0xE0B13083          @ 020240A8
    .word    0x30433001          @ 020240AC
    .word    0xE0B00000          @ 020240B0
    .word    0xE0B13083          @ 020240B4
    .word    0x30433001          @ 020240B8
    .word    0xE0B00000          @ 020240BC
    .word    0xE0B13083          @ 020240C0
    .word    0x30433001          @ 020240C4
    .word    0xE0B00000          @ 020240C8
    .word    0xE0B13083          @ 020240CC
    .word    0x30433001          @ 020240D0
    .word    0xE0B00000          @ 020240D4
    .word    0xE0B13083          @ 020240D8
    .word    0x30433001          @ 020240DC
    .word    0xE0B00000          @ 020240E0
    .word    0xE0B13083          @ 020240E4
    .word    0x30433001          @ 020240E8
    .word    0xE0B00000          @ 020240EC
    .word    0xE0B13083          @ 020240F0
    .word    0x30433001          @ 020240F4
    .word    0xE0B00000          @ 020240F8
    .word    0xE0B13083          @ 020240FC
    .word    0x30433001          @ 02024100
    .word    0xE0B00000          @ 02024104
    .word    0xE0B13083          @ 02024108
    .word    0x30433001          @ 0202410C
    .word    0xE0B00000          @ 02024110
    .word    0xE0B13083          @ 02024114
    .word    0x30433001          @ 02024118
    .word    0xE0B00000          @ 0202411C
    .word    0xE0B13083          @ 02024120
    .word    0x30433001          @ 02024124
    .word    0xE0B00000          @ 02024128
    .word    0xE0B13083          @ 0202412C
    .word    0x30433001          @ 02024130
    .word    0xE0B00000          @ 02024134
    .word    0xE0B13083          @ 02024138
    .word    0x30433001          @ 0202413C
    .word    0xE0B00000          @ 02024140
    .word    0xE0B13083          @ 02024144
    .word    0x30433001          @ 02024148
    .word    0xE0B00000          @ 0202414C
    .word    0xE0B13083          @ 02024150
    .word    0x30433001          @ 02024154
    .word    0xE0B00000          @ 02024158
    .word    0xE1A01003          @ 0202415C

@ ======================================================================
@ sub_02024160  [arm]  addr=0x02024160 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024160:
    .arm
    ands     r3, ip, #0x80000000      @ 02024160 02311ce2
    rsbne    r0, r0, #0               @ 02024164 00006012
    ands     r3, ip, #1               @ 02024168 01301ce2
    rsbne    r1, r1, #0               @ 0202416C 00106112
    bx       lr                       @ 02024170 1eff2fe1

@ ======================================================================
@ sub_02024174  [arm]  addr=0x02024174 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 15 known site(s)
@ ======================================================================
sub_02024174:
    .arm
    cmp      r1, #0                   @ 02024174 000051e3
    bxeq     lr                       @ 02024178 1eff2f01

@ ======================================================================
@ sub_0202417C  [arm]  addr=0x0202417C size=0x1DC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202417C:
    .arm
    cmp      r0, r1                   @ 0202417C 010050e1
    movlo    r1, r0                   @ 02024180 0010a031
    movlo    r0, #0                   @ 02024184 0000a033
    bxlo     lr                       @ 02024188 1eff2f31
    mov      r2, #0x1c                @ 0202418C 1c20a0e3
    lsr      r3, r0, #4               @ 02024190 2032a0e1
    cmp      r1, r3, lsr #12          @ 02024194 230651e1
    suble    r2, r2, #0x10            @ 02024198 102042d2
    lsrle    r3, r3, #0x10            @ 0202419C 2338a0d1
    cmp      r1, r3, lsr #4           @ 020241A0 230251e1
    suble    r2, r2, #8               @ 020241A4 082042d2
    lsrle    r3, r3, #8               @ 020241A8 2334a0d1
    cmp      r1, r3                   @ 020241AC 030051e1
    suble    r2, r2, #4               @ 020241B0 042042d2
    lsrle    r3, r3, #4               @ 020241B4 2332a0d1
    lsl      r0, r0, r2               @ 020241B8 1002a0e1
    rsb      r1, r1, #0               @ 020241BC 001061e2
    adds     r0, r0, r0               @ 020241C0 000090e0
    add      r2, r2, r2, lsl #1       @ 020241C4 822082e0
    add      pc, pc, r2, lsl #2       @ 020241C8 02f18fe0
    .word    0xE1A00000          @ 020241CC
    .word    0xE0B13083          @ 020241D0
    .word    0x30433001          @ 020241D4
    .word    0xE0B00000          @ 020241D8
    .word    0xE0B13083          @ 020241DC
    .word    0x30433001          @ 020241E0
    .word    0xE0B00000          @ 020241E4
    .word    0xE0B13083          @ 020241E8
    .word    0x30433001          @ 020241EC
    .word    0xE0B00000          @ 020241F0
    .word    0xE0B13083          @ 020241F4
    .word    0x30433001          @ 020241F8
    .word    0xE0B00000          @ 020241FC
    .word    0xE0B13083          @ 02024200
    .word    0x30433001          @ 02024204
    .word    0xE0B00000          @ 02024208
    .word    0xE0B13083          @ 0202420C
    .word    0x30433001          @ 02024210
    .word    0xE0B00000          @ 02024214
    .word    0xE0B13083          @ 02024218
    .word    0x30433001          @ 0202421C
    .word    0xE0B00000          @ 02024220
    .word    0xE0B13083          @ 02024224
    .word    0x30433001          @ 02024228
    .word    0xE0B00000          @ 0202422C
    .word    0xE0B13083          @ 02024230
    .word    0x30433001          @ 02024234
    .word    0xE0B00000          @ 02024238
    .word    0xE0B13083          @ 0202423C
    .word    0x30433001          @ 02024240
    .word    0xE0B00000          @ 02024244
    .word    0xE0B13083          @ 02024248
    .word    0x30433001          @ 0202424C
    .word    0xE0B00000          @ 02024250
    .word    0xE0B13083          @ 02024254
    .word    0x30433001          @ 02024258
    .word    0xE0B00000          @ 0202425C
    .word    0xE0B13083          @ 02024260
    .word    0x30433001          @ 02024264
    .word    0xE0B00000          @ 02024268
    .word    0xE0B13083          @ 0202426C
    .word    0x30433001          @ 02024270
    .word    0xE0B00000          @ 02024274
    .word    0xE0B13083          @ 02024278
    .word    0x30433001          @ 0202427C
    .word    0xE0B00000          @ 02024280
    .word    0xE0B13083          @ 02024284
    .word    0x30433001          @ 02024288
    .word    0xE0B00000          @ 0202428C
    .word    0xE0B13083          @ 02024290
    .word    0x30433001          @ 02024294
    .word    0xE0B00000          @ 02024298
    .word    0xE0B13083          @ 0202429C
    .word    0x30433001          @ 020242A0
    .word    0xE0B00000          @ 020242A4
    .word    0xE0B13083          @ 020242A8
    .word    0x30433001          @ 020242AC
    .word    0xE0B00000          @ 020242B0
    .word    0xE0B13083          @ 020242B4
    .word    0x30433001          @ 020242B8
    .word    0xE0B00000          @ 020242BC
    .word    0xE0B13083          @ 020242C0
    .word    0x30433001          @ 020242C4
    .word    0xE0B00000          @ 020242C8
    .word    0xE0B13083          @ 020242CC
    .word    0x30433001          @ 020242D0
    .word    0xE0B00000          @ 020242D4
    .word    0xE0B13083          @ 020242D8
    .word    0x30433001          @ 020242DC
    .word    0xE0B00000          @ 020242E0
    .word    0xE0B13083          @ 020242E4
    .word    0x30433001          @ 020242E8
    .word    0xE0B00000          @ 020242EC
    .word    0xE0B13083          @ 020242F0
    .word    0x30433001          @ 020242F4
    .word    0xE0B00000          @ 020242F8
    .word    0xE0B13083          @ 020242FC
    .word    0x30433001          @ 02024300
    .word    0xE0B00000          @ 02024304
    .word    0xE0B13083          @ 02024308
    .word    0x30433001          @ 0202430C
    .word    0xE0B00000          @ 02024310
    .word    0xE0B13083          @ 02024314
    .word    0x30433001          @ 02024318
    .word    0xE0B00000          @ 0202431C
    .word    0xE0B13083          @ 02024320
    .word    0x30433001          @ 02024324
    .word    0xE0B00000          @ 02024328
    .word    0xE0B13083          @ 0202432C
    .word    0x30433001          @ 02024330
    .word    0xE0B00000          @ 02024334
    .word    0xE0B13083          @ 02024338
    .word    0x30433001          @ 0202433C
    .word    0xE0B00000          @ 02024340
    .word    0xE0B13083          @ 02024344
    .word    0x30433001          @ 02024348
    .word    0xE0B00000          @ 0202434C
    .word    0xE1A01003          @ 02024350
    .word    0xE12FFF1E          @ 02024354

@ ======================================================================
@ sub_02024358  [arm]  addr=0x02024358 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02024380
@   - Called from 2 known site(s)
@ ======================================================================
sub_02024358:
    .arm
    bic      r1, r0, #0x80000000      @ 02024358 0211c0e3
    mov      r2, #0x9e                @ 0202435C 9e20a0e3
    subs     r2, r2, r1, lsr #23      @ 02024360 a12b52e0
    ble      thunk_02024380           @ 02024364 050000da
    lsl      r1, r1, #8               @ 02024368 0114a0e1
    orr      r1, r1, #0x80000000      @ 0202436C 021181e3
    cmp      r0, #0                   @ 02024370 000050e3
    lsr      r0, r1, r2               @ 02024374 3102a0e1
    rsbmi    r0, r0, #0               @ 02024378 00006042
    bx       lr                       @ 0202437C 1eff2fe1

@ ======================================================================
@ thunk_02024380  [arm]  addr=0x02024380 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02024380:
    .arm
    mvn      r0, r0, asr #31          @ 02024380 c00fe0e1
    add      r0, r0, #0x80000000      @ 02024384 020180e2
    bx       lr                       @ 02024388 1eff2fe1

@ ======================================================================
@ sub_0202438C  [arm]  addr=0x0202438C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020243C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202438C:
    .arm
    tst      r0, #0x80000000          @ 0202438C 020110e3
    bne      loc_020243B0             @ 02024390 0600001a
    mov      r1, #0x9e                @ 02024394 9e10a0e3
    subs     r1, r1, r0, lsr #23      @ 02024398 a01b51e0
    blt      thunk_020243C4           @ 0202439C 080000ba
    lsl      r2, r0, #8               @ 020243A0 0024a0e1
    orr      r0, r2, #0x80000000      @ 020243A4 020182e3
    lsr      r0, r0, r1               @ 020243A8 3001a0e1
    bx       lr                       @ 020243AC 1eff2fe1
loc_020243B0:
    mov      r2, #0xff000000          @ 020243B0 ff24a0e3
    cmp      r2, r0, lsl #1           @ 020243B4 800052e1
    movhs    r0, #0                   @ 020243B8 0000a023
    mvnlo    r0, #0                   @ 020243BC 0000e033
    bx       lr                       @ 020243C0 1eff2fe1

@ ======================================================================
@ thunk_020243C4  [arm]  addr=0x020243C4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020243C4:
    .arm
    mvn      r0, #0                   @ 020243C4 0000e0e3
    bx       lr                       @ 020243C8 1eff2fe1

@ ======================================================================
@ sub_020243CC  [arm]  addr=0x020243CC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02024448, sub_0202440C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020243CC:
    .arm
    tst      r1, #0x80000000          @ 020243CC 020111e3
    bne      loc_02024430             @ 020243D0 1600001a
    ldr      r2, [pc, #0x78]          @ 020243D4 78209fe5
    subs     r2, r2, r1, lsr #20      @ 020243D8 212a52e0
    blt      thunk_02024448           @ 020243DC 190000ba
    cmp      r2, #0x40                @ 020243E0 400052e3
    bge      loc_02024424             @ 020243E4 0e0000aa
    lsl      ip, r1, #0xb             @ 020243E8 81c5a0e1
    orr      ip, ip, #0x80000000      @ 020243EC 02c18ce3
    orr      ip, ip, r0, lsr #21      @ 020243F0 a0ca8ce1
    cmp      r2, #0x20                @ 020243F4 200052e3
    ble      sub_0202440C             @ 020243F8 030000da
    sub      r2, r2, #0x20            @ 020243FC 202042e2
    mov      r1, #0                   @ 02024400 0010a0e3
    lsr      r0, ip, r2               @ 02024404 3c02a0e1
    bx       lr                       @ 02024408 1eff2fe1

@ ======================================================================
@ sub_0202440C  [arm]  addr=0x0202440C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202440C:
    .arm
    lsl      r3, r0, #0xb             @ 0202440C 8035a0e1
    lsr      r1, ip, r2               @ 02024410 3c12a0e1
    lsr      r0, r3, r2               @ 02024414 3302a0e1
    rsb      r2, r2, #0x20            @ 02024418 202062e2
    orr      r0, r0, ip, lsl r2       @ 0202441C 1c0280e1
    bx       lr                       @ 02024420 1eff2fe1
loc_02024424:
    mov      r1, #0                   @ 02024424 0010a0e3
    mov      r0, #0                   @ 02024428 0000a0e3
    bx       lr                       @ 0202442C 1eff2fe1
loc_02024430:
    cmn      r1, #0x100000            @ 02024430 010671e3
    cmpeq    r0, #0                   @ 02024434 00005003
    bhi      thunk_02024448           @ 02024438 0200008a
    mov      r1, #0                   @ 0202443C 0010a0e3
    mov      r0, #0                   @ 02024440 0000a0e3
    bx       lr                       @ 02024444 1eff2fe1

@ ======================================================================
@ thunk_02024448  [arm]  addr=0x02024448 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02024448:
    .arm
    mvn      r1, #0                   @ 02024448 0010e0e3
    mvn      r0, #0                   @ 0202444C 0000e0e3
    bx       lr                       @ 02024450 1eff2fe1
    .word    0x0000043E          @ 02024454

@ ======================================================================
@ sub_02024458  [arm]  addr=0x02024458 size=0x90  category=unknown
@   - Contains a loop
@   - Calls: sub_020244E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024458:
    .arm
    push     {r4, r5, r6, lr}         @ 02024458 70402de9
    ldr      r2, [pc, #0x184]         @ 0202445C 84219fe5
    cmp      r1, r2                   @ 02024460 020051e1
    bhs      loc_020245A4             @ 02024464 4e00002a
    lsrs     ip, r1, #0x14            @ 02024468 21cab0e1
    beq      loc_02024550             @ 0202446C 3700000a
    bic      r1, r1, r2               @ 02024470 0210c1e1
    orr      r1, r1, #0x100000        @ 02024474 011681e3
loc_02024478:
    asrs     ip, ip, #1               @ 02024478 ccc0b0e1
    bhs      loc_0202448C             @ 0202447C 0200002a
    sub      ip, ip, #1               @ 02024480 01c04ce2
    lsls     r0, r0, #1               @ 02024484 8000b0e1
    adc      r1, r1, r1               @ 02024488 0110a1e0
loc_0202448C:
    lsls     r3, r0, #1               @ 0202448C 8030b0e1
    adc      r1, r1, r1               @ 02024490 0110a1e0
    mov      r2, #0                   @ 02024494 0020a0e3
    mov      r4, #0                   @ 02024498 0040a0e3
    mov      lr, #0x200000            @ 0202449C 02e6a0e3
loc_020244A0:
    add      r6, r4, lr               @ 020244A0 0e6084e0
    cmp      r6, r1                   @ 020244A4 010056e1
    addle    r4, r6, lr               @ 020244A8 0e4086d0
    suble    r1, r1, r6               @ 020244AC 061041d0
    addle    r2, r2, lr               @ 020244B0 0e2082d0
    lsls     r3, r3, #1               @ 020244B4 8330b0e1
    adc      r1, r1, r1               @ 020244B8 0110a1e0
    lsrs     lr, lr, #1               @ 020244BC aee0b0e1
    bne      loc_020244A0             @ 020244C0 f6ffff1a
    mov      r0, #0                   @ 020244C4 0000a0e3
    mov      r5, #0                   @ 020244C8 0050a0e3
    cmp      r1, r4                   @ 020244CC 040051e1
    cmpeq    r3, #0x80000000          @ 020244D0 02015303
    blo      sub_020244E8             @ 020244D4 0300003a
    subs     r3, r3, #0x80000000      @ 020244D8 023153e2
    sbc      r1, r1, r4               @ 020244DC 0410c1e0
    add      r4, r4, #1               @ 020244E0 014084e2
    mov      r0, #0x80000000          @ 020244E4 0201a0e3

@ ======================================================================
@ sub_020244E8  [arm]  addr=0x020244E8 size=0x10C  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_020244E8:
    .arm
    lsls     r3, r3, #1               @ 020244E8 8330b0e1
    adc      r1, r1, r1               @ 020244EC 0110a1e0
    mov      lr, #0x40000000          @ 020244F0 01e1a0e3
loc_020244F4:
    add      r6, r5, lr               @ 020244F4 0e6085e0
    cmp      r4, r1                   @ 020244F8 010054e1
    cmpeq    r6, r3                   @ 020244FC 03005601
    bhi      loc_02024514             @ 02024500 0300008a
    add      r5, r6, lr               @ 02024504 0e5086e0
    subs     r3, r3, r6               @ 02024508 063053e0
    sbc      r1, r1, r4               @ 0202450C 0410c1e0
    add      r0, r0, lr               @ 02024510 0e0080e0
loc_02024514:
    lsls     r3, r3, #1               @ 02024514 8330b0e1
    adc      r1, r1, r1               @ 02024518 0110a1e0
    lsrs     lr, lr, #1               @ 0202451C aee0b0e1
    bne      loc_020244F4             @ 02024520 f3ffff1a
    orrs     r1, r1, r3               @ 02024524 031091e1
    biceq    r0, r0, #1               @ 02024528 0100c003
    lsrs     r1, r2, #1               @ 0202452C a210b0e1
    rrxs     r0, r0                   @ 02024530 6000b0e1
    adcs     r0, r0, #0               @ 02024534 0000b0e2
    adc      r1, r1, #0               @ 02024538 0010a1e2
    add      r1, r1, #0x20000000      @ 0202453C 021281e2
    sub      r1, r1, #0x100000        @ 02024540 011641e2
    add      r1, r1, ip, lsl #20      @ 02024544 0c1a81e0
    pop      {r4, r5, r6, lr}         @ 02024548 7040bde8
    bx       lr                       @ 0202454C 1eff2fe1
loc_02024550:
    cmp      r1, #0                   @ 02024550 000051e3
    bne      loc_02024580             @ 02024554 0900001a
    cmp      r0, #0                   @ 02024558 000050e3
    popeq    {r4, r5, r6, lr}         @ 0202455C 7040bd08
    bxeq     lr                       @ 02024560 1eff2f01
    mvn      ip, #0x13                @ 02024564 13c0e0e3
    clz      r5, r0                   @ 02024568 105f6fe1
    lsls     r0, r0, r5               @ 0202456C 1005b0e1
    sub      ip, ip, r5               @ 02024570 05c04ce0
    lsr      r1, r0, #0xb             @ 02024574 a015a0e1
    lsl      r0, r0, #0x15            @ 02024578 800aa0e1
    b        loc_02024478             @ 0202457C bdffffea
loc_02024580:
    clz      r2, r1                   @ 02024580 112f6fe1
    lsls     r1, r1, r2               @ 02024584 1112b0e1
    rsb      r2, r2, #0x2b            @ 02024588 2b2062e2
    lsr      r1, r1, #0xb             @ 0202458C a115a0e1
    orr      r1, r1, r0, lsr r2       @ 02024590 301281e1
    rsb      r2, r2, #0x20            @ 02024594 202062e2
    lsl      r0, r0, r2               @ 02024598 1002a0e1
    rsb      ip, r2, #1               @ 0202459C 01c062e2
    b        loc_02024478             @ 020245A0 b4ffffea
loc_020245A4:
    tst      r1, #0x80000000          @ 020245A4 020111e3
    beq      loc_020245C0             @ 020245A8 0400000a
    bics     r3, r1, #0x80000000      @ 020245AC 0231d1e3
    cmpeq    r0, #0                   @ 020245B0 00005003
    popeq    {r4, r5, r6, lr}         @ 020245B4 7040bd08
    bxeq     lr                       @ 020245B8 1eff2f01
    b        loc_020245CC             @ 020245BC 020000ea
loc_020245C0:
    orrs     r2, r0, r1, lsl #12      @ 020245C0 012690e1
    popeq    {r4, r5, r6, lr}         @ 020245C4 7040bd08
    bxeq     lr                       @ 020245C8 1eff2f01
loc_020245CC:
    ldr      r2, [pc, #0x18]          @ 020245CC 18209fe5
    orr      r1, r1, r2               @ 020245D0 021081e1
    ldr      r3, [pc, #0x14]          @ 020245D4 14309fe5
    mov      r4, #0x21                @ 020245D8 2140a0e3
    str      r4, [r3]                 @ 020245DC 004083e5
    pop      {r4, r5, r6, lr}         @ 020245E0 7040bde8
    bx       lr                       @ 020245E4 1eff2fe1
    .word    0x7FF00000          @ 020245E8
    .word    0x7FF80000          @ 020245EC
    .word    0x02160034          @ 020245F0

@ ======================================================================
@ sub_020245F4  [arm]  addr=0x020245F4 size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_020245F4:
    .arm
    stmdb    sp!, {lr}                @ 020245F4 00402de9
    mov      r2, #0xff                @ 020245F8 ff20a0e3
    cmp      r0, r2, lsl #23          @ 020245FC 820b50e1
    bhs      loc_02024698             @ 02024600 2400002a
    lsrs     ip, r0, #0x17            @ 02024604 a0cbb0e1
    beq      loc_02024678             @ 02024608 1a00000a
    bic      r0, r0, r2, lsl #23      @ 0202460C 820bc0e1
    orr      r0, r0, #0x800000        @ 02024610 020580e3
loc_02024614:
    asrs     ip, ip, #1               @ 02024614 ccc0b0e1
    bhs      loc_02024624             @ 02024618 0100002a
    sub      ip, ip, #1               @ 0202461C 01c04ce2
    lsl      r0, r0, #1               @ 02024620 8000a0e1
loc_02024624:
    lsls     r1, r0, #1               @ 02024624 8010b0e1
    mov      r0, #0                   @ 02024628 0000a0e3
    mov      r2, #0                   @ 0202462C 0020a0e3
    mov      lr, #0x1000000           @ 02024630 01e4a0e3
loc_02024634:
    add      r3, r2, lr               @ 02024634 0e3082e0
    cmp      r3, r1                   @ 02024638 010053e1
    addle    r2, r3, lr               @ 0202463C 0e2083d0
    suble    r1, r1, r3               @ 02024640 031041d0
    addle    r0, r0, lr               @ 02024644 0e0080d0
    lsl      r1, r1, #1               @ 02024648 8110a0e1
    lsrs     lr, lr, #1               @ 0202464C aee0b0e1
    bne      loc_02024634             @ 02024650 f7ffff1a
    cmp      r1, #0                   @ 02024654 000051e3
    biceq    r0, r0, #1               @ 02024658 0100c003
    lsrs     r0, r0, #1               @ 0202465C a000b0e1
    adc      r0, r0, #0               @ 02024660 0000a0e2
    add      r0, r0, #0x20000000      @ 02024664 020280e2
    sub      r0, r0, #0x800000        @ 02024668 020540e2
    add      r0, r0, ip, lsl #23      @ 0202466C 8c0b80e0
    ldm      sp!, {lr}                @ 02024670 0040bde8
    bx       lr                       @ 02024674 1eff2fe1
loc_02024678:
    cmp      r0, #0                   @ 02024678 000050e3
    ldmeq    sp!, {lr}                @ 0202467C 0040bd08
    bxeq     lr                       @ 02024680 1eff2f01
    clz      ip, r0                   @ 02024684 10cf6fe1
    lsls     r0, r0, ip               @ 02024688 100cb0e1
    rsb      ip, ip, #9               @ 0202468C 09c06ce2
    lsr      r0, r0, #8               @ 02024690 2004a0e1
    b        loc_02024614             @ 02024694 deffffea
loc_02024698:
    ldmeq    sp!, {lr}                @ 02024698 0040bd08
    bxeq     lr                       @ 0202469C 1eff2f01
    tst      r0, #0x80000000          @ 020246A0 020110e3
    beq      loc_020246B4             @ 020246A4 0200000a
    bics     r3, r0, #0x80000000      @ 020246A8 0231d0e3
    ldmeq    sp!, {lr}                @ 020246AC 0040bd08
    bxeq     lr                       @ 020246B0 1eff2f01
loc_020246B4:
    ldr      r2, [pc, #0x14]          @ 020246B4 14209fe5
    orr      r0, r0, r2               @ 020246B8 020080e1
    ldr      r3, [pc, #0x10]          @ 020246BC 10309fe5
    mov      r4, #0x21                @ 020246C0 2140a0e3
    str      r4, [r3]                 @ 020246C4 004083e5
    ldm      sp!, {lr}                @ 020246C8 0040bde8
    bx       lr                       @ 020246CC 1eff2fe1
    .word    0x7FC00000          @ 020246D0
    .word    0x02160034          @ 020246D4

@ ======================================================================
@ sub_020246D8  [arm]  addr=0x020246D8 size=0x198  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02024870, thunk_020248B0
@   - Called from 5 known site(s)
@ ======================================================================
sub_020246D8:
    .arm
    eor      r2, r0, r1               @ 020246D8 012020e0
    and      r2, r2, #0x80000000      @ 020246DC 022102e2
    mov      ip, #0xff                @ 020246E0 ffc0a0e3
    ands     r3, ip, r0, lsr #23      @ 020246E4 a03b1ce0
    lsl      r0, r0, #8               @ 020246E8 0004a0e1
    cmpne    r3, #0xff                @ 020246EC ff005313
    beq      loc_02024754             @ 020246F0 1700000a
    orr      r0, r0, #0x80000000      @ 020246F4 020180e3
    ands     ip, ip, r1, lsr #23      @ 020246F8 a1cb1ce0
    lsl      r1, r1, #8               @ 020246FC 0114a0e1
    cmpne    ip, #0xff                @ 02024700 ff005c13
    beq      loc_02024794             @ 02024704 2200000a
    orr      r1, r1, #0x80000000      @ 02024708 021181e3
loc_0202470C:
    add      ip, r3, ip               @ 0202470C 0cc083e0
    umull    r1, r3, r0, r1           @ 02024710 901183e0
    movs     r0, r3                   @ 02024714 0300b0e1
    addpl    r0, r0, r0               @ 02024718 00008050
    subpl    ip, ip, #1               @ 0202471C 01c04c52
    subs     ip, ip, #0x7f            @ 02024720 7fc05ce2
    bmi      loc_02024820             @ 02024724 3d00004a
    cmp      ip, #0xfe                @ 02024728 fe005ce3
    bge      loc_0202488C             @ 0202472C 560000aa
    ands     r3, r0, #0xff            @ 02024730 ff3010e2
    orr      r0, r2, r0, lsr #8       @ 02024734 200482e1
    add      r0, r0, ip, lsl #23      @ 02024738 8c0b80e0
    tst      r3, #0x80                @ 0202473C 800013e3
    bxeq     lr                       @ 02024740 1eff2f01
    orrs     r1, r1, r3, lsl #25      @ 02024744 831c91e1
    andseq   r3, r0, #1               @ 02024748 01301002
    addne    r0, r0, #1               @ 0202474C 01008012
    bx       lr                       @ 02024750 1eff2fe1
loc_02024754:
    cmp      r3, #0                   @ 02024754 000053e3
    beq      loc_020247A8             @ 02024758 1200000a
    lsls     r0, r0, #1               @ 0202475C 8000b0e1
    bne      loc_0202487C             @ 02024760 4500001a
    lsr      ip, r1, #0x17            @ 02024764 a1cba0e1
    lsl      r1, r1, #9               @ 02024768 8114a0e1
    ands     ip, ip, #0xff            @ 0202476C ffc01ce2
    beq      loc_02024788             @ 02024770 0400000a
    cmp      ip, #0xff                @ 02024774 ff005ce3
    blt      sub_02024870             @ 02024778 3c0000ba
    cmp      r1, #0                   @ 0202477C 000051e3
    beq      sub_02024870             @ 02024780 3a00000a
    b        loc_0202487C             @ 02024784 3c0000ea
loc_02024788:
    cmp      r1, #0                   @ 02024788 000051e3
    beq      loc_02024884             @ 0202478C 3c00000a
    b        sub_02024870             @ 02024790 360000ea
loc_02024794:
    cmp      ip, #0                   @ 02024794 00005ce3
    beq      loc_02024804             @ 02024798 1900000a
loc_0202479C:
    lsls     r1, r1, #1               @ 0202479C 8110b0e1
    bne      loc_0202487C             @ 020247A0 3500001a
    b        sub_02024870             @ 020247A4 310000ea
loc_020247A8:
    lsls     r0, r0, #1               @ 020247A8 8000b0e1
    beq      loc_020247E0             @ 020247AC 0b00000a
    lsr      r0, r0, #1               @ 020247B0 a000a0e1
    clz      r3, r0                   @ 020247B4 103f6fe1
    lsls     r0, r0, r3               @ 020247B8 1003b0e1
    rsb      r3, r3, #1               @ 020247BC 013063e2
    lsr      ip, r1, #0x17            @ 020247C0 a1cba0e1
    lsl      r1, r1, #8               @ 020247C4 0114a0e1
    ands     ip, ip, #0xff            @ 020247C8 ffc01ce2
    beq      loc_02024804             @ 020247CC 0c00000a
    cmp      ip, #0xff                @ 020247D0 ff005ce3
    beq      loc_0202479C             @ 020247D4 f0ffff0a
    orr      r1, r1, #0x80000000      @ 020247D8 021181e3
    b        loc_0202470C             @ 020247DC caffffea
loc_020247E0:
    lsr      ip, r1, #0x17            @ 020247E0 a1cba0e1
    lsl      r1, r1, #9               @ 020247E4 8114a0e1
    ands     ip, ip, #0xff            @ 020247E8 ffc01ce2
    beq      thunk_020248B0           @ 020247EC 2f00000a
    cmp      ip, #0xff                @ 020247F0 ff005ce3
    blt      thunk_020248B0           @ 020247F4 2d0000ba
    cmp      r1, #0                   @ 020247F8 000051e3
    beq      loc_02024884             @ 020247FC 2000000a
    b        loc_0202487C             @ 02024800 1d0000ea
loc_02024804:
    lsls     r1, r1, #1               @ 02024804 8110b0e1
    beq      thunk_020248B0           @ 02024808 2800000a
    lsr      r1, r1, #1               @ 0202480C a110a0e1
    clz      ip, r1                   @ 02024810 11cf6fe1
    lsls     r1, r1, ip               @ 02024814 111cb0e1
    rsb      ip, ip, #1               @ 02024818 01c06ce2
    b        loc_0202470C             @ 0202481C baffffea
loc_02024820:
    cmn      ip, #0x18                @ 02024820 18007ce3
    beq      loc_02024868             @ 02024824 0f00000a
    bmi      loc_020248A8             @ 02024828 1e00004a
    cmp      r1, #0                   @ 0202482C 000051e3
    orrne    r0, r0, #1               @ 02024830 01008013
    mov      r3, r0                   @ 02024834 0030a0e1
    lsr      r0, r0, #8               @ 02024838 2004a0e1
    rsb      ip, ip, #0               @ 0202483C 00c06ce2
    orr      r0, r2, r0, lsr ip       @ 02024840 300c82e1
    rsb      ip, ip, #0x18            @ 02024844 18c06ce2
    lsls     r1, r3, ip               @ 02024848 131cb0e1
    bxeq     lr                       @ 0202484C 1eff2f01
    tst      r1, #0x80000000          @ 02024850 020111e3
    bxeq     lr                       @ 02024854 1eff2f01
    lsls     r1, r1, #1               @ 02024858 8110b0e1
    andseq   r1, r0, #1               @ 0202485C 01101002
    addne    r0, r0, #1               @ 02024860 01008012
    bx       lr                       @ 02024864 1eff2fe1
loc_02024868:
    lsl      r0, r0, #1               @ 02024868 8000a0e1
    b        loc_02024898             @ 0202486C 090000ea

@ ======================================================================
@ sub_02024870  [arm]  addr=0x02024870 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024870:
    .arm
    mov      r0, #0xff000000          @ 02024870 ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02024874 a00082e1
    bx       lr                       @ 02024878 1eff2fe1
loc_0202487C:
    mvn      r0, #0x80000000          @ 0202487C 0201e0e3
    bx       lr                       @ 02024880 1eff2fe1
loc_02024884:
    mvn      r0, #0x80000000          @ 02024884 0201e0e3
    bx       lr                       @ 02024888 1eff2fe1
loc_0202488C:
    mov      r0, #0xff000000          @ 0202488C ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02024890 a00082e1
    bx       lr                       @ 02024894 1eff2fe1
loc_02024898:
    movs     r1, r0                   @ 02024898 0010b0e1
    mov      r0, r2                   @ 0202489C 0200a0e1
    addne    r0, r0, #1               @ 020248A0 01008012
    bx       lr                       @ 020248A4 1eff2fe1
loc_020248A8:
    mov      r0, r2                   @ 020248A8 0200a0e1
    bx       lr                       @ 020248AC 1eff2fe1

@ ======================================================================
@ thunk_020248B0  [arm]  addr=0x020248B0 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020248B0:
    .arm
    mov      r0, r2                   @ 020248B0 0200a0e1
    bx       lr                       @ 020248B4 1eff2fe1

@ ======================================================================
@ sub_020248B8  [arm]  addr=0x020248B8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02024930
@   - Called from 3 known site(s)
@ ======================================================================
sub_020248B8:
    .arm
    eors     r2, r0, r1               @ 020248B8 012030e0
    eormi    r1, r1, #0x80000000      @ 020248BC 02112142
    bmi      loc_02024AF4             @ 020248C0 8b00004a
loc_020248C4:
    subs     ip, r0, r1               @ 020248C4 01c050e0
    sublo    r0, r0, ip               @ 020248C8 0c004030
    addlo    r1, r1, ip               @ 020248CC 0c108130
    mov      r2, #0x80000000          @ 020248D0 0221a0e3
    lsr      r3, r0, #0x17            @ 020248D4 a03ba0e1
    orr      r0, r2, r0, lsl #8       @ 020248D8 000482e1
    ands     ip, r3, #0xff            @ 020248DC ffc013e2
    cmpne    ip, #0xff                @ 020248E0 ff005c13
    beq      loc_02024958             @ 020248E4 1b00000a
    lsr      ip, r1, #0x17            @ 020248E8 a1cba0e1
    orr      r1, r2, r1, lsl #8       @ 020248EC 011482e1
    ands     r2, ip, #0xff            @ 020248F0 ff201ce2
    beq      loc_02024998             @ 020248F4 2700000a
loc_020248F8:
    subs     ip, r3, ip               @ 020248F8 0cc053e0
    beq      loc_02024910             @ 020248FC 0300000a
    rsb      r2, ip, #0x20            @ 02024900 20206ce2
    lsls     r2, r1, r2               @ 02024904 1122b0e1
    lsr      r1, r1, ip               @ 02024908 311ca0e1
    orrne    r1, r1, #1               @ 0202490C 01108113
loc_02024910:
    adds     r0, r0, r1               @ 02024910 010090e0
    blo      sub_02024930             @ 02024914 0500003a
    and      r1, r0, #1               @ 02024918 011000e2
    orr      r0, r1, r0, rrx          @ 0202491C 600081e1
    add      r3, r3, #1               @ 02024920 013083e2
    and      r2, r3, #0xff            @ 02024924 ff2003e2
    cmp      r2, #0xff                @ 02024928 ff0052e3
    beq      loc_02024AA0             @ 0202492C 5b00000a

@ ======================================================================
@ sub_02024930  [arm]  addr=0x02024930 size=0x11C  category=unknown
@   - Contains a loop
@   - Calls: sub_02024AC0, sub_02024A80, sub_02024A4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024930:
    .arm
    ands     r1, r0, #0xff            @ 02024930 ff1010e2
    add      r0, r0, r0               @ 02024934 000080e0
    lsr      r0, r0, #9               @ 02024938 a004a0e1
    orr      r0, r0, r3, lsl #23      @ 0202493C 830b80e1
    tst      r1, #0x80                @ 02024940 800011e3
    bxeq     lr                       @ 02024944 1eff2f01
    ands     r1, r1, #0x7f            @ 02024948 7f1011e2
    andseq   r1, r0, #1               @ 0202494C 01101002
    addne    r0, r0, #1               @ 02024950 01008012
    bx       lr                       @ 02024954 1eff2fe1
loc_02024958:
    cmp      r3, #0x100               @ 02024958 010c53e3
    movge    r2, #0x80000000          @ 0202495C 0221a0a3
    movlt    r2, #0                   @ 02024960 0020a0b3
    ands     r3, r3, #0xff            @ 02024964 ff3013e2
    beq      loc_020249BC             @ 02024968 1300000a
    lsls     r0, r0, #1               @ 0202496C 8000b0e1
    bne      loc_02024ACC             @ 02024970 5500001a
    lsr      ip, r1, #0x17            @ 02024974 a1cba0e1
    lsl      r1, r1, #9               @ 02024978 8114a0e1
    ands     ip, ip, #0xff            @ 0202497C ffc01ce2
    beq      sub_02024AC0             @ 02024980 4e00000a
    cmp      ip, #0xff                @ 02024984 ff005ce3
    blt      sub_02024AC0             @ 02024988 4c0000ba
    cmp      r1, #0                   @ 0202498C 000051e3
    beq      sub_02024AC0             @ 02024990 4a00000a
    b        loc_02024ACC             @ 02024994 4c0000ea
loc_02024998:
    cmp      r3, #0x100               @ 02024998 010c53e3
    movge    r2, #0x80000000          @ 0202499C 0221a0a3
    movlt    r2, #0                   @ 020249A0 0020a0b3
    and      r3, r3, #0xff            @ 020249A4 ff3003e2
    ands     ip, ip, #0xff            @ 020249A8 ffc01ce2
    beq      loc_02024A18             @ 020249AC 1900000a
loc_020249B0:
    lsls     r1, r1, #1               @ 020249B0 8110b0e1
    bne      loc_02024ACC             @ 020249B4 4400001a
    b        sub_02024AC0             @ 020249B8 400000ea
loc_020249BC:
    lsls     r0, r0, #1               @ 020249BC 8000b0e1
    beq      loc_020249F4             @ 020249C0 0b00000a
    mov      r3, #1                   @ 020249C4 0130a0e3
    lsr      r0, r0, #1               @ 020249C8 a000a0e1
    lsr      ip, r1, #0x17            @ 020249CC a1cba0e1
    lsl      r1, r1, #8               @ 020249D0 0114a0e1
    ands     ip, ip, #0xff            @ 020249D4 ffc01ce2
    beq      loc_02024A18             @ 020249D8 0e00000a
    cmp      ip, #0xff                @ 020249DC ff005ce3
    beq      loc_020249B0             @ 020249E0 f2ffff0a
    orr      r1, r1, #0x80000000      @ 020249E4 021181e3
    orr      r3, r3, r2, lsr #23      @ 020249E8 a23b83e1
    orr      ip, ip, r2, lsr #23      @ 020249EC a2cb8ce1
    b        loc_020248F8             @ 020249F0 c0ffffea
loc_020249F4:
    lsr      r3, r1, #0x17            @ 020249F4 a13ba0e1
    lsl      r0, r1, #9               @ 020249F8 8104a0e1
    ands     r3, r3, #0xff            @ 020249FC ff3013e2
    beq      sub_02024A80             @ 02024A00 1e00000a
    cmp      r3, #0xff                @ 02024A04 ff0053e3
    blt      sub_02024A80             @ 02024A08 1c0000ba
    cmp      r0, #0                   @ 02024A0C 000050e3
    beq      sub_02024AC0             @ 02024A10 2a00000a
    b        loc_02024AB8             @ 02024A14 270000ea
loc_02024A18:
    lsls     r1, r1, #1               @ 02024A18 8110b0e1
    beq      loc_02024A88             @ 02024A1C 1900000a
    lsr      r1, r1, #1               @ 02024A20 a110a0e1
    mov      ip, #1                   @ 02024A24 01c0a0e3
    orr      r3, r3, r2, lsr #23      @ 02024A28 a23b83e1
    orr      ip, ip, r2, lsr #23      @ 02024A2C a2cb8ce1
    cmp      r0, #0                   @ 02024A30 000050e3
    bmi      loc_020248F8             @ 02024A34 afffff4a
    adds     r0, r0, r1               @ 02024A38 010090e0
    blo      sub_02024A4C             @ 02024A3C 0200003a
    and      r1, r0, #1               @ 02024A40 011000e2
    orr      r0, r1, r0, rrx          @ 02024A44 600081e1
    add      ip, ip, #1               @ 02024A48 01c08ce2

@ ======================================================================
@ sub_02024A4C  [arm]  addr=0x02024A4C size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024A4C:
    .arm
    cmp      r0, #0                   @ 02024A4C 000050e3
    subge    ip, ip, #1               @ 02024A50 01c04ca2
    ands     r1, r0, #0xff            @ 02024A54 ff1010e2
    add      r0, r0, r0               @ 02024A58 000080e0
    lsr      r0, r0, #9               @ 02024A5C a004a0e1
    orr      r0, r0, ip, lsl #23      @ 02024A60 8c0b80e1
    bxeq     lr                       @ 02024A64 1eff2f01
    tst      r1, #0x80                @ 02024A68 800011e3
    bxeq     lr                       @ 02024A6C 1eff2f01
    ands     r1, r1, #0x7f            @ 02024A70 7f1011e2
    andseq   r1, r0, #1               @ 02024A74 01101002
    addne    r0, r0, #1               @ 02024A78 01008012
    bx       lr                       @ 02024A7C 1eff2fe1

@ ======================================================================
@ sub_02024A80  [arm]  addr=0x02024A80 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024A80:
    .arm
    mov      r0, r1                   @ 02024A80 0100a0e1
    bx       lr                       @ 02024A84 1eff2fe1
loc_02024A88:
    cmp      r0, #0                   @ 02024A88 000050e3
    subsge   r3, r3, #1               @ 02024A8C 013053a2
    add      r0, r0, r0               @ 02024A90 000080e0
    orr      r0, r2, r0, lsr #9       @ 02024A94 a00482e1
    orr      r0, r0, r3, lsl #23      @ 02024A98 830b80e1
    bx       lr                       @ 02024A9C 1eff2fe1
loc_02024AA0:
    cmp      r3, #0x100               @ 02024AA0 010c53e3
    movge    r2, #0x80000000          @ 02024AA4 0221a0a3
    movlt    r2, #0                   @ 02024AA8 0020a0b3
    mov      r0, #0xff000000          @ 02024AAC ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02024AB0 a00082e1
    bx       lr                       @ 02024AB4 1eff2fe1
loc_02024AB8:
    mvn      r0, #0x80000000          @ 02024AB8 0201e0e3
    bx       lr                       @ 02024ABC 1eff2fe1

@ ======================================================================
@ sub_02024AC0  [arm]  addr=0x02024AC0 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024AC0:
    .arm
    mov      r0, #0xff000000          @ 02024AC0 ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02024AC4 a00082e1
    bx       lr                       @ 02024AC8 1eff2fe1
loc_02024ACC:
    mvn      r0, #0x80000000          @ 02024ACC 0201e0e3
    bx       lr                       @ 02024AD0 1eff2fe1
    .word    0xE3E00102          @ 02024AD4
    .word    0xE12FFF1E          @ 02024AD8
    .word    0xE0200001          @ 02024ADC
    .word    0xE0201001          @ 02024AE0
    .word    0xE0200001          @ 02024AE4

@ ======================================================================
@ sub_02024AE8  [arm]  addr=0x02024AE8 size=0x214  category=unknown
@   - Contains a loop
@   - Calls: sub_02024D44, sub_02024CFC
@   - Called from 4 known site(s)
@ ======================================================================
sub_02024AE8:
    .arm
    eors     r2, r0, r1               @ 02024AE8 012030e0
    eormi    r1, r1, #0x80000000      @ 02024AEC 02112142
    bmi      loc_020248C4             @ 02024AF0 73ffff4a
loc_02024AF4:
    subs     ip, r0, r1               @ 02024AF4 01c050e0
    eorlo    ip, ip, #0x80000000      @ 02024AF8 02c12c32
    sublo    r0, r0, ip               @ 02024AFC 0c004030
    addlo    r1, r1, ip               @ 02024B00 0c108130
    mov      r2, #0x80000000          @ 02024B04 0221a0e3
    lsr      r3, r0, #0x17            @ 02024B08 a03ba0e1
    orr      r0, r2, r0, lsl #8       @ 02024B0C 000482e1
    ands     ip, r3, #0xff            @ 02024B10 ffc013e2
    cmpne    ip, #0xff                @ 02024B14 ff005c13
    beq      loc_02024C10             @ 02024B18 3c00000a
    lsr      ip, r1, #0x17            @ 02024B1C a1cba0e1
    orr      r1, r2, r1, lsl #8       @ 02024B20 011482e1
    ands     r2, ip, #0xff            @ 02024B24 ff201ce2
    beq      loc_02024C50             @ 02024B28 4800000a
loc_02024B2C:
    subs     ip, r3, ip               @ 02024B2C 0cc053e0
    beq      loc_02024B74             @ 02024B30 0f00000a
    rsb      r2, ip, #0x20            @ 02024B34 20206ce2
    lsls     r2, r1, r2               @ 02024B38 1122b0e1
    lsr      r1, r1, ip               @ 02024B3C 311ca0e1
    orrne    r1, r1, #1               @ 02024B40 01108113
    subs     r0, r0, r1               @ 02024B44 010050e0
    bpl      loc_02024BB8             @ 02024B48 1a00005a
    ands     r1, r0, #0xff            @ 02024B4C ff1010e2
    add      r0, r0, r0               @ 02024B50 000080e0
    lsr      r0, r0, #9               @ 02024B54 a004a0e1
    orr      r0, r0, r3, lsl #23      @ 02024B58 830b80e1
    tst      r1, #0x80                @ 02024B5C 800011e3
    bxeq     lr                       @ 02024B60 1eff2f01
    ands     r1, r1, #0x7f            @ 02024B64 7f1011e2
    andseq   r1, r0, #1               @ 02024B68 01101002
    addne    r0, r0, #1               @ 02024B6C 01008012
    bx       lr                       @ 02024B70 1eff2fe1
loc_02024B74:
    subs     r0, r0, r1               @ 02024B74 010050e0
    beq      loc_02024D1C             @ 02024B78 6700000a
    lsl      r2, r3, #0x17            @ 02024B7C 832ba0e1
    and      r2, r2, #0x80000000      @ 02024B80 022102e2
    bic      r3, r3, #0x100           @ 02024B84 013cc3e3
    clz      ip, r0                   @ 02024B88 10cf6fe1
    lsls     r0, r0, ip               @ 02024B8C 100cb0e1
    sub      r3, r3, ip               @ 02024B90 0c3043e0
    cmp      r3, #0                   @ 02024B94 000053e3
    bgt      loc_02024BA8             @ 02024B98 020000ca
    rsb      r3, r3, #9               @ 02024B9C 093063e2
    orr      r0, r2, r0, lsr r3       @ 02024BA0 300382e1
    bx       lr                       @ 02024BA4 1eff2fe1
loc_02024BA8:
    add      r0, r0, r0               @ 02024BA8 000080e0
    orr      r0, r2, r0, lsr #9       @ 02024BAC a00482e1
    orr      r0, r0, r3, lsl #23      @ 02024BB0 830b80e1
    bx       lr                       @ 02024BB4 1eff2fe1
loc_02024BB8:
    lsl      r2, r3, #0x17            @ 02024BB8 832ba0e1
    and      r2, r2, #0x80000000      @ 02024BBC 022102e2
    bic      r3, r3, #0x100           @ 02024BC0 013cc3e3
    clz      ip, r0                   @ 02024BC4 10cf6fe1
    lsls     r0, r0, ip               @ 02024BC8 100cb0e1
    sub      r3, r3, ip               @ 02024BCC 0c3043e0
    cmp      r3, #0                   @ 02024BD0 000053e3
    bgt      loc_02024BE4             @ 02024BD4 020000ca
    rsb      r3, r3, #9               @ 02024BD8 093063e2
    orr      r0, r2, r0, lsr r3       @ 02024BDC 300382e1
    bx       lr                       @ 02024BE0 1eff2fe1
loc_02024BE4:
    ands     r1, r0, #0xff            @ 02024BE4 ff1010e2
    add      r0, r0, r0               @ 02024BE8 000080e0
    orr      r0, r2, r0, lsr #9       @ 02024BEC a00482e1
    orr      r0, r0, r3, lsl #23      @ 02024BF0 830b80e1
    bxeq     lr                       @ 02024BF4 1eff2f01
    tst      r1, #0x80                @ 02024BF8 800011e3
    bxeq     lr                       @ 02024BFC 1eff2f01
    ands     r1, r1, #0x7f            @ 02024C00 7f1011e2
    andseq   r1, r0, #1               @ 02024C04 01101002
    addne    r0, r0, #1               @ 02024C08 01008012
    bx       lr                       @ 02024C0C 1eff2fe1
loc_02024C10:
    cmp      r3, #0x100               @ 02024C10 010c53e3
    movge    r2, #0x80000000          @ 02024C14 0221a0a3
    movlt    r2, #0                   @ 02024C18 0020a0b3
    ands     r3, r3, #0xff            @ 02024C1C ff3013e2
    beq      loc_02024C78             @ 02024C20 1400000a
    lsls     r0, r0, #1               @ 02024C24 8000b0e1
    bne      loc_02024D50             @ 02024C28 4800001a
    lsr      ip, r1, #0x17            @ 02024C2C a1cba0e1
    lsl      r1, r1, #9               @ 02024C30 8114a0e1
    ands     ip, ip, #0xff            @ 02024C34 ffc01ce2
    beq      sub_02024D44             @ 02024C38 4100000a
    cmp      ip, #0xff                @ 02024C3C ff005ce3
    blt      sub_02024D44             @ 02024C40 3f0000ba
    cmp      r1, #0                   @ 02024C44 000051e3
    beq      loc_02024D58             @ 02024C48 4200000a
    b        loc_02024D50             @ 02024C4C 3f0000ea
loc_02024C50:
    cmp      ip, #0x100               @ 02024C50 010c5ce3
    movge    r2, #0x80000000          @ 02024C54 0221a0a3
    movlt    r2, #0                   @ 02024C58 0020a0b3
    and      r3, r3, #0xff            @ 02024C5C ff3003e2
    ands     ip, ip, #0xff            @ 02024C60 ffc01ce2
    beq      loc_02024CE0             @ 02024C64 1d00000a
loc_02024C68:
    eor      r2, r2, #0x80000000      @ 02024C68 022122e2
    lsls     r1, r1, #1               @ 02024C6C 8110b0e1
    bne      loc_02024D50             @ 02024C70 3600001a
    b        sub_02024D44             @ 02024C74 320000ea
loc_02024C78:
    lsls     r0, r0, #1               @ 02024C78 8000b0e1
    beq      loc_02024CB0             @ 02024C7C 0b00000a
    lsr      r0, r0, #1               @ 02024C80 a000a0e1
    mov      r3, #1                   @ 02024C84 0130a0e3
    lsr      ip, r1, #0x17            @ 02024C88 a1cba0e1
    lsl      r1, r1, #8               @ 02024C8C 0114a0e1
    ands     ip, ip, #0xff            @ 02024C90 ffc01ce2
    beq      loc_02024CE0             @ 02024C94 1100000a
    cmp      ip, #0xff                @ 02024C98 ff005ce3
    beq      loc_02024C68             @ 02024C9C f1ffff0a
    orr      r1, r1, #0x80000000      @ 02024CA0 021181e3
    orr      r3, r3, r2, lsr #23      @ 02024CA4 a23b83e1
    orr      ip, ip, r2, lsr #23      @ 02024CA8 a2cb8ce1
    b        loc_02024B2C             @ 02024CAC 9effffea
loc_02024CB0:
    lsr      r3, r1, #0x17            @ 02024CB0 a13ba0e1
    lsl      r0, r1, #9               @ 02024CB4 8104a0e1
    ands     r2, r3, #0xff            @ 02024CB8 ff2013e2
    beq      loc_02024CD4             @ 02024CBC 0400000a
    cmp      r2, #0xff                @ 02024CC0 ff0052e3
    blt      sub_02024CFC             @ 02024CC4 0c0000ba
    cmp      r0, #0                   @ 02024CC8 000050e3
    bne      loc_02024D3C             @ 02024CCC 1a00001a
    b        sub_02024D44             @ 02024CD0 1b0000ea
loc_02024CD4:
    cmp      r0, #0                   @ 02024CD4 000050e3
    beq      loc_02024D1C             @ 02024CD8 0f00000a
    b        sub_02024CFC             @ 02024CDC 060000ea
loc_02024CE0:
    lsls     r1, r1, #1               @ 02024CE0 8110b0e1
    beq      loc_02024D04             @ 02024CE4 0600000a
    lsr      r1, r1, #1               @ 02024CE8 a110a0e1
    mov      ip, #1                   @ 02024CEC 01c0a0e3
    orr      ip, ip, r2, lsr #23      @ 02024CF0 a2cb8ce1
    orr      r3, r3, r2, lsr #23      @ 02024CF4 a23b83e1
    b        loc_02024B2C             @ 02024CF8 8bffffea

@ ======================================================================
@ sub_02024CFC  [arm]  addr=0x02024CFC size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024CFC:
    .arm
    mov      r0, r1                   @ 02024CFC 0100a0e1
    bx       lr                       @ 02024D00 1eff2fe1
loc_02024D04:
    cmp      r0, #0                   @ 02024D04 000050e3
    subsge   r3, r3, #1               @ 02024D08 013053a2
    add      r0, r0, r0               @ 02024D0C 000080e0
    orr      r0, r2, r0, lsr #9       @ 02024D10 a00482e1
    orr      r0, r0, r3, lsl #23      @ 02024D14 830b80e1
    bx       lr                       @ 02024D18 1eff2fe1
loc_02024D1C:
    mov      r0, #0                   @ 02024D1C 0000a0e3
    bx       lr                       @ 02024D20 1eff2fe1
    .word    0xE3500000          @ 02024D24
    .word    0xA2533001          @ 02024D28
    .word    0xE0800000          @ 02024D2C
    .word    0xE1A004A0          @ 02024D30
    .word    0xE1800B83          @ 02024D34
    .word    0xE12FFF1E          @ 02024D38
loc_02024D3C:
    mvn      r0, #0x80000000          @ 02024D3C 0201e0e3
    bx       lr                       @ 02024D40 1eff2fe1

@ ======================================================================
@ sub_02024D44  [arm]  addr=0x02024D44 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02024D44:
    .arm
    mov      r0, #0xff000000          @ 02024D44 ff04a0e3
    orr      r0, r2, r0, lsr #1       @ 02024D48 a00082e1
    bx       lr                       @ 02024D4C 1eff2fe1
loc_02024D50:
    mvn      r0, #0x80000000          @ 02024D50 0201e0e3
    bx       lr                       @ 02024D54 1eff2fe1
loc_02024D58:
    mvn      r0, #0x80000000          @ 02024D58 0201e0e3
    bx       lr                       @ 02024D5C 1eff2fe1
    .word    0xE0200001          @ 02024D60
    .word    0xE0201001          @ 02024D64
    .word    0xE0200001          @ 02024D68

@ ======================================================================
@ sub_02024D6C  [arm]  addr=0x02024D6C size=0x11C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02024D6C:
    .arm
    stmdb    sp!, {lr}                @ 02024D6C 00402de9
    mov      ip, #0xff                @ 02024D70 ffc0a0e3
    ands     r3, ip, r0, lsr #23      @ 02024D74 a03b1ce0
    cmpne    r3, #0xff                @ 02024D78 ff005313
    beq      loc_02024F40             @ 02024D7C 6f00000a
    ands     ip, ip, r1, lsr #23      @ 02024D80 a1cb1ce0
    cmpne    ip, #0xff                @ 02024D84 ff005c13
    beq      loc_02024F7C             @ 02024D88 7b00000a
    orr      r1, r1, #0x800000        @ 02024D8C 021581e3
    orr      r0, r0, #0x800000        @ 02024D90 020580e3
    bic      r2, r0, #0xff000000      @ 02024D94 ff24c0e3
    bic      lr, r1, #0xff000000      @ 02024D98 ffe4c1e3
loc_02024D9C:
    cmp      r2, lr                   @ 02024D9C 0e0052e1
    lsllo    r2, r2, #1               @ 02024DA0 8220a031
    sublo    r3, r3, #1               @ 02024DA4 01304332
    teq      r0, r1                   @ 02024DA8 010030e1
    sub      r0, pc, #0x94            @ 02024DAC 94004fe2
    ldrb     r1, [r0, lr, lsr #15]    @ 02024DB0 ae17d0e7
    rsb      lr, lr, #0               @ 02024DB4 00e06ee2
    asr      r0, lr, #1               @ 02024DB8 ce00a0e1
    mul      r0, r1, r0               @ 02024DBC 910000e0
    add      r0, r0, #0x80000000      @ 02024DC0 020180e2
    lsr      r0, r0, #6               @ 02024DC4 2003a0e1
    mul      r0, r1, r0               @ 02024DC8 910000e0
    lsr      r0, r0, #0xe             @ 02024DCC 2007a0e1
    mul      r1, lr, r0               @ 02024DD0 9e0001e0
    sub      ip, r3, ip               @ 02024DD4 0cc043e0
    lsr      r1, r1, #0xc             @ 02024DD8 2116a0e1
    mul      r1, r0, r1               @ 02024DDC 900101e0
    lsl      r0, r0, #0xe             @ 02024DE0 0007a0e1
    add      r0, r0, r1, lsr #15      @ 02024DE4 a10780e0
    umull    r1, r0, r2, r0           @ 02024DE8 921080e0
    mov      r3, r0                   @ 02024DEC 0030a0e1
    orrmi    r0, r0, #0x80000000      @ 02024DF0 02018043
    adds     ip, ip, #0x7e            @ 02024DF4 7ec09ce2
    bmi      loc_02025044             @ 02024DF8 9100004a
    cmp      ip, #0xfe                @ 02024DFC fe005ce3
    bge      loc_020250F8             @ 02024E00 bc0000aa
    add      r0, r0, ip, lsl #23      @ 02024E04 8c0b80e0
    lsr      ip, r1, #0x1c            @ 02024E08 21cea0e1
    cmp      ip, #7                   @ 02024E0C 07005ce3
    beq      loc_02024F20             @ 02024E10 4200000a
    add      r0, r0, r1, lsr #31      @ 02024E14 a10f80e0
    ldm      sp!, {lr}                @ 02024E18 0040bde8
    bx       lr                       @ 02024E1C 1eff2fe1
    .word    0xFDFEFFFF          @ 02024E20
    .word    0xF9FAFBFC          @ 02024E24
    .word    0xF5F6F7F8          @ 02024E28
    .word    0xF1F2F3F4          @ 02024E2C
    .word    0xEEEFF0F0          @ 02024E30
    .word    0xEAEBECED          @ 02024E34
    .word    0xE7E8E9EA          @ 02024E38
    .word    0xE4E5E6E6          @ 02024E3C
    .word    0xE1E2E2E3          @ 02024E40
    .word    0xDEDFDFE0          @ 02024E44
    .word    0xDBDCDCDD          @ 02024E48
    .word    0xD8D9D9DA          @ 02024E4C
    .word    0xD5D6D7D7          @ 02024E50
    .word    0xD2D3D4D4          @ 02024E54
    .word    0xD0D0D1D2          @ 02024E58
    .word    0xCDCECECF          @ 02024E5C
    .word    0xCBCBCCCC          @ 02024E60
    .word    0xC8C9C9CA          @ 02024E64
    .word    0xC6C6C7C8          @ 02024E68
    .word    0xC3C4C5C5          @ 02024E6C
    .word    0xC1C2C2C3          @ 02024E70
    .word    0xBFBFC0C0          @ 02024E74
    .word    0xBDBDBEBE          @ 02024E78
    .word    0xBABBBCBC          @ 02024E7C
    .word    0xB8B9B9BA          @ 02024E80
    .word    0xB6B7B7B8          @ 02024E84

@ ======================================================================
@ sub_02024E88  [thumb]  addr=0x02024E88 size=0x248  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020250D0, thunk_02025118
@   - Called from 0 known site(s)
@ ======================================================================
sub_02024E88:
    .thumb
    push     {r1, r2, r4, r5, r7, lr} @ 02024E88 b6b5
    push     {r0, r2, r4, r5, r7}     @ 02024E8A b5b4
    cbz      r4, #0x2024efc           @ 02024E8C b4b3
    uxth     r3, r6                   @ 02024E8E b3b2
    cbz      r2, #0x2024ec0           @ 02024E90 b2b1
    sub      sp, #0xc4                @ 02024E92 b1b0
    add      r7, sp, #0x2c0           @ 02024E94 b0af
    add      r7, sp, #0x2bc           @ 02024E96 afaf
    add      r6, sp, #0x2b8           @ 02024E98 aeae
    add      r5, sp, #0x2b4           @ 02024E9A adad
    add      r4, sp, #0x2b0           @ 02024E9C acac
    add      r3, sp, #0x2ac           @ 02024E9E abab
    add      r2, sp, #0x2a8           @ 02024EA0 aaaa
    add      r1, sp, #0x2a8           @ 02024EA2 aaa9
    add      r0, sp, #0x2a4           @ 02024EA4 a9a8
    adr      r7, #0x2a0               @ 02024EA6 a8a7
    adr      r7, #0x29c               @ 02024EA8 a7a7
    adr      r6, #0x298               @ 02024EAA a6a6
    adr      r5, #0x294               @ 02024EAC a5a5
    adr      r4, #0x290               @ 02024EAE a4a4
    adr      r3, #0x290               @ 02024EB0 a4a3
    adr      r2, #0x28c               @ 02024EB2 a3a2
    adr      r2, #0x288               @ 02024EB4 a2a2
    adr      r1, #0x284               @ 02024EB6 a1a1
    adr      r0, #0x280               @ 02024EB8 a0a0
    ldr      r7, [sp, #0x280]         @ 02024EBA a09f
    ldr      r6, [sp, #0x27c]         @ 02024EBC 9f9e
    ldr      r6, [sp, #0x278]         @ 02024EBE 9e9e
    ldr      r5, [sp, #0x274]         @ 02024EC0 9d9d
    ldr      r4, [sp, #0x274]         @ 02024EC2 9d9c
    ldr      r3, [sp, #0x270]         @ 02024EC4 9c9b
    ldr      r3, [sp, #0x26c]         @ 02024EC6 9b9b
    ldr      r2, [sp, #0x268]         @ 02024EC8 9a9a
    ldr      r1, [sp, #0x268]         @ 02024ECA 9a99
    ldr      r1, [sp, #0x264]         @ 02024ECC 9999
    ldr      r0, [sp, #0x260]         @ 02024ECE 9898
    str      r7, [sp, #0x260]         @ 02024ED0 9897
    str      r6, [sp, #0x25c]         @ 02024ED2 9796
    str      r6, [sp, #0x258]         @ 02024ED4 9696
    str      r5, [sp, #0x254]         @ 02024ED6 9595
    str      r4, [sp, #0x254]         @ 02024ED8 9594
    str      r4, [sp, #0x250]         @ 02024EDA 9494
    str      r3, [sp, #0x24c]         @ 02024EDC 9393
    str      r2, [sp, #0x24c]         @ 02024EDE 9392
    str      r2, [sp, #0x248]         @ 02024EE0 9292
    str      r1, [sp, #0x244]         @ 02024EE2 9191
    str      r1, [sp, #0x244]         @ 02024EE4 9191
    str      r0, [sp, #0x240]         @ 02024EE6 9090
    ldrh     r0, [r2, #0x3c]          @ 02024EE8 908f
    ldrh     r7, [r1, #0x3c]          @ 02024EEA 8f8f
    ldrh     r6, [r1, #0x34]          @ 02024EEC 8e8e
    ldrh     r6, [r1, #0x2c]          @ 02024EEE 8e8d
    ldrh     r5, [r1, #0x2c]          @ 02024EF0 8d8d
    ldrh     r4, [r1, #0x24]          @ 02024EF2 8c8c
    ldrh     r4, [r1, #0x24]          @ 02024EF4 8c8c
    ldrh     r3, [r1, #0x1c]          @ 02024EF6 8b8b
    ldrh     r3, [r1, #0x14]          @ 02024EF8 8b8a
    ldrh     r2, [r1, #0x14]          @ 02024EFA 8a8a
    ldrh     r2, [r1, #0xc]           @ 02024EFC 8a89
    ldrh     r1, [r1, #0xc]           @ 02024EFE 8989
    ldrh     r0, [r1, #4]             @ 02024F00 8888
    ldrh     r0, [r1, #4]             @ 02024F02 8888
    strh     r7, [r0, #0x3c]          @ 02024F04 8787
    strh     r7, [r0, #0x34]          @ 02024F06 8786
    strh     r6, [r0, #0x34]          @ 02024F08 8686
    strh     r6, [r0, #0x2c]          @ 02024F0A 8685
    strh     r5, [r0, #0x2c]          @ 02024F0C 8585
    strh     r5, [r0, #0x24]          @ 02024F0E 8584
    strh     r4, [r0, #0x24]          @ 02024F10 8484
    strh     r3, [r0, #0x1c]          @ 02024F12 8383
    strh     r3, [r0, #0x1c]          @ 02024F14 8383
    strh     r2, [r0, #0x14]          @ 02024F16 8282
    strh     r2, [r0, #0x14]          @ 02024F18 8282
    strh     r1, [r0, #0xc]           @ 02024F1A 8181
    strh     r1, [r0, #0xc]           @ 02024F1C 8181
    strh     r0, [r0, #4]             @ 02024F1E 8080
loc_02024F20:
    asrs     r3, r0, #2               @ 02024F20 8310
    b        loc_02025266             @ 02024F22 a0e1
    .word    0xE2811001          @ 02024F24
    .word    0xE26EE000          @ 02024F28
    .word    0xE001019E          @ 02024F2C
    .word    0xE1510C02          @ 02024F30
    .word    0x42800001          @ 02024F34
    .word    0xE8BD4000          @ 02024F38
    .word    0xE12FFF1E          @ 02024F3C
    .arm
loc_02024F40:
    eor      lr, r0, r1               @ 02024F40 01e020e0
    and      lr, lr, #0x80000000      @ 02024F44 02e10ee2
    cmp      r3, #0                   @ 02024F48 000053e3
    beq      loc_02024F98             @ 02024F4C 1100000a
    lsls     r0, r0, #9               @ 02024F50 8004b0e1
    bne      loc_020250E0             @ 02024F54 6100001a
    lsr      ip, r1, #0x17            @ 02024F58 a1cba0e1
    lsl      r1, r1, #9               @ 02024F5C 8114a0e1
    ands     ip, ip, #0xff            @ 02024F60 ffc01ce2
    beq      sub_020250D0             @ 02024F64 5900000a
    cmp      ip, #0xff                @ 02024F68 ff005ce3
    blt      sub_020250D0             @ 02024F6C 570000ba
    cmp      r1, #0                   @ 02024F70 000051e3
    beq      loc_020250EC             @ 02024F74 5c00000a
    b        loc_020250C8             @ 02024F78 520000ea
loc_02024F7C:
    eor      lr, r0, r1               @ 02024F7C 01e020e0
    and      lr, lr, #0x80000000      @ 02024F80 02e10ee2
    cmp      ip, #0                   @ 02024F84 00005ce3
    beq      loc_02024FFC             @ 02024F88 1b00000a
loc_02024F8C:
    lsls     r1, r1, #9               @ 02024F8C 8114b0e1
    bne      loc_020250C8             @ 02024F90 4c00001a
    b        thunk_02025118           @ 02024F94 5f0000ea
loc_02024F98:
    lsls     r2, r0, #9               @ 02024F98 8024b0e1
    beq      loc_02024FCC             @ 02024F9C 0a00000a
    clz      r3, r2                   @ 02024FA0 123f6fe1
    lsls     r2, r2, r3               @ 02024FA4 1223b0e1
    rsb      r3, r3, #0               @ 02024FA8 003063e2
    lsr      r2, r2, #8               @ 02024FAC 2224a0e1
    ands     ip, ip, r1, lsr #23      @ 02024FB0 a1cb1ce0
    beq      loc_02025024             @ 02024FB4 1a00000a
    cmp      ip, #0xff                @ 02024FB8 ff005ce3
    beq      loc_02024F8C             @ 02024FBC f2ffff0a
    orr      r1, r1, #0x800000        @ 02024FC0 021581e3
    bic      lr, r1, #0xff000000      @ 02024FC4 ffe4c1e3
    b        loc_02024D9C             @ 02024FC8 73ffffea
loc_02024FCC:
    lsr      ip, r1, #0x17            @ 02024FCC a1cba0e1
    lsl      r1, r1, #9               @ 02024FD0 8114a0e1
    ands     ip, ip, #0xff            @ 02024FD4 ffc01ce2
    beq      loc_02024FF0             @ 02024FD8 0400000a
    cmp      ip, #0xff                @ 02024FDC ff005ce3
    blt      thunk_02025118           @ 02024FE0 4c0000ba
    cmp      r1, #0                   @ 02024FE4 000051e3
    beq      thunk_02025118           @ 02024FE8 4a00000a
    b        loc_020250C8             @ 02024FEC 350000ea
loc_02024FF0:
    cmp      r1, #0                   @ 02024FF0 000051e3
    beq      loc_020250EC             @ 02024FF4 3c00000a
    b        thunk_02025118           @ 02024FF8 460000ea
loc_02024FFC:
    lsls     ip, r1, #9               @ 02024FFC 81c4b0e1
    beq      sub_020250D0             @ 02025000 3200000a
    mov      lr, ip                   @ 02025004 0ce0a0e1
    clz      ip, lr                   @ 02025008 1ecf6fe1
    lsls     lr, lr, ip               @ 0202500C 1eecb0e1
    rsb      ip, ip, #0               @ 02025010 00c06ce2
    lsr      lr, lr, #8               @ 02025014 2ee4a0e1
    orr      r0, r0, #0x800000        @ 02025018 020580e3
    bic      r2, r0, #0xff000000      @ 0202501C ff24c0e3
    b        loc_02024D9C             @ 02025020 5dffffea
loc_02025024:
    lsls     ip, r1, #9               @ 02025024 81c4b0e1
    beq      sub_020250D0             @ 02025028 2800000a
    mov      lr, ip                   @ 0202502C 0ce0a0e1
    clz      ip, lr                   @ 02025030 1ecf6fe1
    lsls     lr, lr, ip               @ 02025034 1eecb0e1
    rsb      ip, ip, #0               @ 02025038 00c06ce2
    lsr      lr, lr, #8               @ 0202503C 2ee4a0e1
    b        loc_02024D9C             @ 02025040 55ffffea
loc_02025044:
    and      r0, r0, #0x80000000      @ 02025044 020100e2
    cmn      ip, #0x18                @ 02025048 18007ce3
    beq      loc_020250B8             @ 0202504C 1900000a
    bmi      loc_02025110             @ 02025050 2e00004a
    add      r1, ip, #0x17            @ 02025054 17108ce2
    lsl      r2, r2, r1               @ 02025058 1221a0e1
    rsb      ip, ip, #0               @ 0202505C 00c06ce2
    lsr      r3, r3, ip               @ 02025060 333ca0e1
    orr      r0, r0, r3               @ 02025064 030080e1
    rsb      lr, lr, #0               @ 02025068 00e06ee2
    mul      r1, lr, r3               @ 0202506C 9e0301e0
    cmp      r1, r2                   @ 02025070 020051e1
    ldmeq    sp!, {lr}                @ 02025074 0040bd08
    bxeq     lr                       @ 02025078 1eff2f01
    add      r1, r1, lr               @ 0202507C 0e1081e0
    cmp      r1, r2                   @ 02025080 020051e1
    beq      loc_020250AC             @ 02025084 0800000a
    addmi    r0, r0, #1               @ 02025088 01008042
    subpl    r1, r1, lr               @ 0202508C 0e104150
    add      r1, lr, r1, lsl #1       @ 02025090 81108ee0
    cmp      r1, r2, lsl #1           @ 02025094 820051e1
    and      r3, r0, #1               @ 02025098 013000e2
    addmi    r0, r0, #1               @ 0202509C 01008042
    addeq    r0, r0, r3               @ 020250A0 03008000
    ldm      sp!, {lr}                @ 020250A4 0040bde8
    bx       lr                       @ 020250A8 1eff2fe1
loc_020250AC:
    add      r0, r0, #1               @ 020250AC 010080e2
    ldm      sp!, {lr}                @ 020250B0 0040bde8
    bx       lr                       @ 020250B4 1eff2fe1
loc_020250B8:
    cmn      r2, lr                   @ 020250B8 0e0072e1
    addne    r0, r0, #1               @ 020250BC 01008012
    ldm      sp!, {lr}                @ 020250C0 0040bde8
    bx       lr                       @ 020250C4 1eff2fe1
loc_020250C8:
    mov      r0, r1                   @ 020250C8 0100a0e1
    b        loc_020250E0             @ 020250CC 030000ea

@ ======================================================================
@ sub_020250D0  [arm]  addr=0x020250D0 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020250D0:
    .arm
    mov      r0, #0xff000000          @ 020250D0 ff04a0e3
    orr      r0, lr, r0, lsr #1       @ 020250D4 a0008ee1
    ldm      sp!, {lr}                @ 020250D8 0040bde8
    bx       lr                       @ 020250DC 1eff2fe1
loc_020250E0:
    mvn      r0, #0x80000000          @ 020250E0 0201e0e3
    ldm      sp!, {lr}                @ 020250E4 0040bde8
    bx       lr                       @ 020250E8 1eff2fe1
loc_020250EC:
    mvn      r0, #0x80000000          @ 020250EC 0201e0e3
    ldm      sp!, {lr}                @ 020250F0 0040bde8
    bx       lr                       @ 020250F4 1eff2fe1
loc_020250F8:
    tst      r0, #0x80000000          @ 020250F8 020110e3
    mov      r0, #0xff000000          @ 020250FC ff04a0e3
    asrne    r0, r0, #1               @ 02025100 c000a011
    lsreq    r0, r0, #1               @ 02025104 a000a001
    ldm      sp!, {lr}                @ 02025108 0040bde8
    bx       lr                       @ 0202510C 1eff2fe1
loc_02025110:
    ldm      sp!, {lr}                @ 02025110 0040bde8
    bx       lr                       @ 02025114 1eff2fe1

@ ======================================================================
@ thunk_02025118  [arm]  addr=0x02025118 size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02025118:
    .arm
    mov      r0, lr                   @ 02025118 0e00a0e1
    ldm      sp!, {lr}                @ 0202511C 0040bde8
    bx       lr                       @ 02025120 1eff2fe1
    .word    0xE0211003          @ 02025124
    .word    0xE0213003          @ 02025128
    .word    0xE0211003          @ 0202512C
    .word    0xE0200002          @ 02025130
    .word    0xE0202002          @ 02025134
    .word    0xE0200002          @ 02025138

@ ======================================================================
@ sub_0202513C  [arm]  addr=0x0202513C size=0x1A0  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
sub_0202513C:
    .arm
    push     {r4, r5, r6, lr}         @ 0202513C 70402de9
    ldr      lr, [pc, #0x534]         @ 02025140 34e59fe5
    eor      r4, r1, r3               @ 02025144 034021e0
    ands     ip, lr, r1, lsr #19      @ 02025148 a1c91ee0
    cmpne    ip, lr                   @ 0202514C 0e005c11
    beq      loc_020254E8             @ 02025150 e400000a
    bic      r1, r1, lr, lsl #20      @ 02025154 0e1ac1e1
    orr      r1, r1, #0x100000        @ 02025158 011681e3
    add      ip, ip, r4, lsr #31      @ 0202515C a4cf8ce0
loc_02025160:
    ands     r4, lr, r3, lsr #19      @ 02025160 a3491ee0
    cmpne    r4, lr                   @ 02025164 0e005411
    beq      loc_02025580             @ 02025168 0401000a
    bic      r3, r3, lr, lsl #20      @ 0202516C 0e3ac3e1
    orr      r3, r3, #0x100000        @ 02025170 013683e3
loc_02025174:
    sub      ip, ip, r4               @ 02025174 04c04ce0
    cmp      r1, r3                   @ 02025178 030051e1
    cmpeq    r0, r2                   @ 0202517C 02005001
    bhs      loc_02025190             @ 02025180 0200002a
    adds     r0, r0, r0               @ 02025184 000090e0
    adc      r1, r1, r1               @ 02025188 0110a1e0
    sub      ip, ip, #2               @ 0202518C 02c04ce2
loc_02025190:
    sub      r4, pc, #0x24            @ 02025190 24404fe2
    ldrb     lr, [r4, r3, lsr #12]    @ 02025194 23e6d4e7
    rsbs     r2, r2, #0               @ 02025198 002072e2
    rsc      r3, r3, #0               @ 0202519C 0030e3e2
    mov      r4, #0x20000000          @ 020251A0 0242a0e3
    mla      r5, lr, r3, r4           @ 020251A4 9e4325e0
    lsl      r6, r3, #0xa             @ 020251A8 0365a0e1
    lsr      r5, r5, #7               @ 020251AC a553a0e1
    mul      lr, r5, lr               @ 020251B0 950e0ee0
    orr      r6, r6, r2, lsr #22      @ 020251B4 226b86e1
    lsr      lr, lr, #0xd             @ 020251B8 aee6a0e1
    mul      r5, lr, r6               @ 020251BC 9e0605e0
    lsl      r6, r1, #0xa             @ 020251C0 0165a0e1
    orr      r6, r6, r0, lsr #22      @ 020251C4 206b86e1
    lsr      r5, r5, #0x10            @ 020251C8 2558a0e1
    mul      r5, lr, r5               @ 020251CC 9e0505e0
    lsl      lr, lr, #0xe             @ 020251D0 0ee7a0e1
    add      lr, lr, r5, lsr #16      @ 020251D4 25e88ee0
    umull    r5, r6, lr, r6           @ 020251D8 9e5686e0
    umull    r4, r5, r6, r2           @ 020251DC 964285e0
    mla      r5, r3, r6, r5           @ 020251E0 935625e0
    lsr      r4, r4, #0x1a            @ 020251E4 244da0e1
    orr      r4, r4, r5, lsl #6       @ 020251E8 054384e1
    add      r4, r4, r0, lsl #2       @ 020251EC 004184e0
    umull    lr, r5, r4, lr           @ 020251F0 94ee85e0
    mov      r4, #0                   @ 020251F4 0040a0e3
    adds     r5, r5, r6, lsl #24      @ 020251F8 065c95e0
    adc      r4, r4, r6, lsr #8       @ 020251FC 2644a4e0
    cmp      ip, #0x800               @ 02025200 020b5ce3
    bge      loc_02025374             @ 02025204 5a0000aa
    add      ip, ip, #0x7f0           @ 02025208 7fce8ce2
    adds     ip, ip, #0xc             @ 0202520C 0cc09ce2
    bmi      loc_0202538C             @ 02025210 5d00004a
    orr      r1, r4, ip, lsl #31      @ 02025214 8c1f84e1
    bic      ip, ip, #1               @ 02025218 01c0cce3
    .thumb
loc_0202521C:
    adds     r4, r1, r6               @ 0202521C 8c19
    b        loc_02025324             @ 0202521E 81e0
    .word    0xE31E0102          @ 02025220
    .word    0x1A00000E          @ 02025224
    .word    0xE2722000          @ 02025228
    .word    0xE1A04084          @ 0202522C
    .word    0xE0844FA5          @ 02025230
    .word    0xE00E0492          @ 02025234
    .word    0xE3A06000          @ 02025238
    .word    0xE1A04085          @ 0202523C
    .word    0xE3844001          @ 02025240
    .word    0xE0AE6294          @ 02025244
    .word    0xE2E33000          @ 02025248
    .word    0xE02EE394          @ 0202524C
    .word    0xE15E0A80          @ 02025250
    .word    0x4A000002          @ 02025254
    .word    0xE1A00005          @ 02025258
    .word    0xE8BD4070          @ 0202525C
    .word    0xE12FFF1E          @ 02025260
    .hword   0x0001              @ 02025264
loc_02025266:
    b        loc_02025794             @ 02025266 95e2
    .word    0xE2A11000          @ 02025268
    .word    0xE8BD4070          @ 0202526C
    .word    0xE12FFF1E          @ 02025270
    .word    0xFDFEFFFF          @ 02025274
    .word    0xF9FAFBFC          @ 02025278
    .word    0xF5F6F7F8          @ 0202527C
    .word    0xF1F2F3F4          @ 02025280
    .word    0xEEEFF0F0          @ 02025284
    .word    0xEAEBECED          @ 02025288
    .word    0xE7E8E9EA          @ 0202528C
    .word    0xE4E5E6E6          @ 02025290
    .word    0xE1E2E2E3          @ 02025294
    .word    0xDEDFDFE0          @ 02025298
    .word    0xDBDCDCDD          @ 0202529C
    .word    0xD8D9D9DA          @ 020252A0
    .word    0xD5D6D7D7          @ 020252A4
    .word    0xD2D3D4D4          @ 020252A8
    .word    0xD0D0D1D2          @ 020252AC
    .word    0xCDCECECF          @ 020252B0
    .word    0xCBCBCCCC          @ 020252B4
    .word    0xC8C9C9CA          @ 020252B8
    .word    0xC6C6C7C8          @ 020252BC
    .word    0xC3C4C5C5          @ 020252C0
    .word    0xC1C2C2C3          @ 020252C4
    .word    0xBFBFC0C0          @ 020252C8
    .word    0xBDBDBEBE          @ 020252CC
    .word    0xBABBBCBC          @ 020252D0
    .word    0xB8B9B9BA          @ 020252D4
    .word    0xB6B7B7B8          @ 020252D8

@ ======================================================================
@ sub_020252DC  [thumb]  addr=0x020252DC size=0x1BC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020254A8, sub_02025498
@   - Called from 0 known site(s)
@ ======================================================================
sub_020252DC:
    .thumb
    push     {r1, r2, r4, r5, r7, lr} @ 020252DC b6b5
    push     {r0, r2, r4, r5, r7}     @ 020252DE b5b4
    cbz      r4, #0x2025350           @ 020252E0 b4b3
    uxth     r3, r6                   @ 020252E2 b3b2
    cbz      r2, #0x2025314           @ 020252E4 b2b1
    sub      sp, #0xc4                @ 020252E6 b1b0
    add      r7, sp, #0x2c0           @ 020252E8 b0af
    add      r7, sp, #0x2bc           @ 020252EA afaf
    add      r6, sp, #0x2b8           @ 020252EC aeae
    add      r5, sp, #0x2b4           @ 020252EE adad
    add      r4, sp, #0x2b0           @ 020252F0 acac
    add      r3, sp, #0x2ac           @ 020252F2 abab
    add      r2, sp, #0x2a8           @ 020252F4 aaaa
    add      r1, sp, #0x2a8           @ 020252F6 aaa9
    add      r0, sp, #0x2a4           @ 020252F8 a9a8
    adr      r7, #0x2a0               @ 020252FA a8a7
    adr      r7, #0x29c               @ 020252FC a7a7
    adr      r6, #0x298               @ 020252FE a6a6
    adr      r5, #0x294               @ 02025300 a5a5
    adr      r4, #0x290               @ 02025302 a4a4
    adr      r3, #0x290               @ 02025304 a4a3
    adr      r2, #0x28c               @ 02025306 a3a2
    adr      r2, #0x288               @ 02025308 a2a2
    adr      r1, #0x284               @ 0202530A a1a1
    adr      r0, #0x280               @ 0202530C a0a0
    ldr      r7, [sp, #0x280]         @ 0202530E a09f
    ldr      r6, [sp, #0x27c]         @ 02025310 9f9e
    ldr      r6, [sp, #0x278]         @ 02025312 9e9e
    ldr      r5, [sp, #0x274]         @ 02025314 9d9d
    ldr      r4, [sp, #0x274]         @ 02025316 9d9c
    ldr      r3, [sp, #0x270]         @ 02025318 9c9b
    ldr      r3, [sp, #0x26c]         @ 0202531A 9b9b
    ldr      r2, [sp, #0x268]         @ 0202531C 9a9a
    ldr      r1, [sp, #0x268]         @ 0202531E 9a99
    ldr      r1, [sp, #0x264]         @ 02025320 9999
    ldr      r0, [sp, #0x260]         @ 02025322 9898
loc_02025324:
    str      r7, [sp, #0x260]         @ 02025324 9897
    str      r6, [sp, #0x25c]         @ 02025326 9796
    str      r6, [sp, #0x258]         @ 02025328 9696
    str      r5, [sp, #0x254]         @ 0202532A 9595
    str      r4, [sp, #0x254]         @ 0202532C 9594
    str      r4, [sp, #0x250]         @ 0202532E 9494
    str      r3, [sp, #0x24c]         @ 02025330 9393
    str      r2, [sp, #0x24c]         @ 02025332 9392
    str      r2, [sp, #0x248]         @ 02025334 9292
    str      r1, [sp, #0x244]         @ 02025336 9191
    str      r1, [sp, #0x244]         @ 02025338 9191
    str      r0, [sp, #0x240]         @ 0202533A 9090
    ldrh     r0, [r2, #0x3c]          @ 0202533C 908f
    ldrh     r7, [r1, #0x3c]          @ 0202533E 8f8f
    ldrh     r6, [r1, #0x34]          @ 02025340 8e8e
    ldrh     r6, [r1, #0x2c]          @ 02025342 8e8d
    ldrh     r5, [r1, #0x2c]          @ 02025344 8d8d
    ldrh     r4, [r1, #0x24]          @ 02025346 8c8c
    ldrh     r4, [r1, #0x24]          @ 02025348 8c8c
    ldrh     r3, [r1, #0x1c]          @ 0202534A 8b8b
    ldrh     r3, [r1, #0x14]          @ 0202534C 8b8a
    ldrh     r2, [r1, #0x14]          @ 0202534E 8a8a
    ldrh     r2, [r1, #0xc]           @ 02025350 8a89
    ldrh     r1, [r1, #0xc]           @ 02025352 8989
    ldrh     r0, [r1, #4]             @ 02025354 8888
    ldrh     r0, [r1, #4]             @ 02025356 8888
    strh     r7, [r0, #0x3c]          @ 02025358 8787
    strh     r7, [r0, #0x34]          @ 0202535A 8786
    strh     r6, [r0, #0x34]          @ 0202535C 8686
    strh     r6, [r0, #0x2c]          @ 0202535E 8685
    strh     r5, [r0, #0x2c]          @ 02025360 8585
    strh     r5, [r0, #0x24]          @ 02025362 8584
    strh     r4, [r0, #0x24]          @ 02025364 8484
    strh     r3, [r0, #0x1c]          @ 02025366 8383
    strh     r3, [r0, #0x1c]          @ 02025368 8383
    strh     r2, [r0, #0x14]          @ 0202536A 8282
    strh     r2, [r0, #0x14]          @ 0202536C 8282
    strh     r1, [r0, #0xc]           @ 0202536E 8181
    strh     r1, [r0, #0xc]           @ 02025370 8181
    strh     r0, [r0, #4]             @ 02025372 8080
loc_02025374:
    subs     r4, r1, #6               @ 02025374 8c1f
    b        loc_020256DA             @ 02025376 b0e1
    .word    0xE381147F          @ 02025378
    .word    0xE381160F          @ 0202537C
    .word    0xE3A00000          @ 02025380
    .word    0xE8BD4070          @ 02025384
    .word    0xE12FFF1E          @ 02025388
    .arm
loc_0202538C:
    mvn      r6, ip, asr #1           @ 0202538C cc60e0e1
    cmp      r6, #0x34                @ 02025390 340056e3
    bgt      loc_020254D8             @ 02025394 4f0000ca
    beq      loc_020254B4             @ 02025398 4500000a
    cmp      r6, #0x14                @ 0202539C 140056e3
    bge      loc_020253D4             @ 020253A0 0b0000aa
    rsb      r6, r6, #0x13            @ 020253A4 136066e2
    lsl      lr, r0, r6               @ 020253A8 10e6a0e1
    rsb      r6, r6, #0x14            @ 020253AC 146066e2
    lsr      r0, r5, r6               @ 020253B0 3506a0e1
    rsb      r6, r6, #0x20            @ 020253B4 206066e2
    orr      r0, r0, r4, lsl r6       @ 020253B8 140680e1
    rsb      r6, r6, #0x20            @ 020253BC 206066e2
    lsr      r4, r4, r6               @ 020253C0 3446a0e1
    orr      r1, r4, ip, lsl #31      @ 020253C4 8c1f84e1
    mov      ip, lr                   @ 020253C8 0ec0a0e1
    mov      lr, #0                   @ 020253CC 00e0a0e3
    b        loc_02025404             @ 020253D0 0b0000ea
loc_020253D4:
    rsb      r6, r6, #0x33            @ 020253D4 336066e2
    lsl      lr, r1, r6               @ 020253D8 11e6a0e1
    lsl      r1, ip, #0x1f            @ 020253DC 8c1fa0e1
    rsb      r6, r6, #0x20            @ 020253E0 206066e2
    orr      ip, lr, r0, lsr r6       @ 020253E4 30c68ee1
    rsb      r6, r6, #0x20            @ 020253E8 206066e2
    lsl      lr, r0, r6               @ 020253EC 10e6a0e1
    lsr      r5, r5, #0x15            @ 020253F0 a55aa0e1
    orr      r5, r5, r4, lsl #11      @ 020253F4 845585e1
    rsb      r6, r6, #0x1f            @ 020253F8 1f6066e2
    lsr      r0, r5, r6               @ 020253FC 3506a0e1
    mov      r4, #0                   @ 02025400 0040a0e3
loc_02025404:
    rsbs     r2, r2, #0               @ 02025404 002072e2
    mul      r4, r2, r4               @ 02025408 920404e0
    mov      r5, #0                   @ 0202540C 0050a0e3
    umlal    r5, r4, r2, r0           @ 02025410 9250a4e0
    rsc      r3, r3, #0               @ 02025414 0030e3e2
    mla      r4, r0, r3, r4           @ 02025418 904324e0
    cmp      r4, ip                   @ 0202541C 0c0054e1
    cmpeq    r5, lr                   @ 02025420 0e005501
    popeq    {r4, r5, r6, lr}         @ 02025424 7040bd08
    bxeq     lr                       @ 02025428 1eff2f01
    adds     r5, r5, r2               @ 0202542C 025095e0
    adc      r4, r4, r3               @ 02025430 0340a4e0
    cmp      r4, ip                   @ 02025434 0c0054e1
    bmi      sub_020254A8             @ 02025438 1a00004a
    bne      loc_0202544C             @ 0202543C 0200001a
    cmp      r5, lr                   @ 02025440 0e0055e1
    beq      sub_02025498             @ 02025444 1300000a
    blo      sub_020254A8             @ 02025448 1600003a
loc_0202544C:
    subs     r5, r5, r2               @ 0202544C 025055e0
    sbc      r4, r4, r3               @ 02025450 0340c4e0
loc_02025454:
    adds     r5, r5, r5               @ 02025454 055095e0
    adc      r4, r4, r4               @ 02025458 0440a4e0
    adds     r5, r5, r2               @ 0202545C 025095e0
    adc      r4, r4, r3               @ 02025460 0340a4e0
    adds     lr, lr, lr               @ 02025464 0ee09ee0
    adc      ip, ip, ip               @ 02025468 0cc0ace0
    cmp      r4, ip                   @ 0202546C 0c0054e1
    bmi      sub_02025498             @ 02025470 0800004a
    popne    {r4, r5, r6, lr}         @ 02025474 7040bd18
    bxne     lr                       @ 02025478 1eff2f11
    cmp      r5, lr                   @ 0202547C 0e0055e1
    blo      sub_02025498             @ 02025480 0400003a
    popne    {r4, r5, r6, lr}         @ 02025484 7040bd18
    bxne     lr                       @ 02025488 1eff2f11
    tst      r0, #1                   @ 0202548C 010010e3
    popeq    {r4, r5, r6, lr}         @ 02025490 7040bd08
    bxeq     lr                       @ 02025494 1eff2f01

@ ======================================================================
@ sub_02025498  [arm]  addr=0x02025498 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025498:
    .arm
    adds     r0, r0, #1               @ 02025498 010090e2
    adc      r1, r1, #0               @ 0202549C 0010a1e2
    pop      {r4, r5, r6, lr}         @ 020254A0 7040bde8
    bx       lr                       @ 020254A4 1eff2fe1

@ ======================================================================
@ sub_020254A8  [arm]  addr=0x020254A8 size=0x1D8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020254A8:
    .arm
    adds     r0, r0, #1               @ 020254A8 010090e2
    adc      r1, r1, #0               @ 020254AC 0010a1e2
    b        loc_02025454             @ 020254B0 e7ffffea
loc_020254B4:
    rsbs     r2, r2, #0               @ 020254B4 002072e2
    rsc      r3, r3, #0               @ 020254B8 0030e3e2
    cmp      r1, r3                   @ 020254BC 030051e1
    cmpeq    r0, r2                   @ 020254C0 02005001
    lsl      r1, ip, #0x1f            @ 020254C4 8c1fa0e1
    mov      r0, #0                   @ 020254C8 0000a0e3
    movne    r0, #1                   @ 020254CC 0100a013
    pop      {r4, r5, r6, lr}         @ 020254D0 7040bde8
    bx       lr                       @ 020254D4 1eff2fe1
loc_020254D8:
    lsl      r1, ip, #0x1f            @ 020254D8 8c1fa0e1
    mov      r0, #0                   @ 020254DC 0000a0e3
    pop      {r4, r5, r6, lr}         @ 020254E0 7040bde8
    bx       lr                       @ 020254E4 1eff2fe1
loc_020254E8:
    orrs     r5, r0, r1, lsl #1       @ 020254E8 815090e1
    beq      loc_0202560C             @ 020254EC 4600000a
    cmp      ip, lr                   @ 020254F0 0e005ce1
    beq      loc_02025550             @ 020254F4 1500000a
    lsls     r1, r1, #0xc             @ 020254F8 0116b0e1
    beq      loc_0202552C             @ 020254FC 0a00000a
    clz      r5, r1                   @ 02025500 115f6fe1
    lsls     r1, r1, r5               @ 02025504 1115b0e1
    sub      ip, ip, r5               @ 02025508 05c04ce0
    add      r5, ip, #0x1f            @ 0202550C 1f508ce2
    lsr      r1, r1, #0xb             @ 02025510 a115a0e1
    orr      r1, r1, r0, lsr r5       @ 02025514 301581e1
    rsb      r5, r5, #0x20            @ 02025518 205065e2
    lsl      r0, r0, r5               @ 0202551C 1005a0e1
    lsl      ip, ip, #1               @ 02025520 8cc0a0e1
    orr      ip, ip, r4, lsr #31      @ 02025524 a4cf8ce1
    b        loc_02025160             @ 02025528 0cffffea
loc_0202552C:
    mvn      ip, #0x13                @ 0202552C 13c0e0e3
    clz      r5, r0                   @ 02025530 105f6fe1
    lsls     r0, r0, r5               @ 02025534 1005b0e1
    sub      ip, ip, r5               @ 02025538 05c04ce0
    lsr      r1, r0, #0xb             @ 0202553C a015a0e1
    lsl      r0, r0, #0x15            @ 02025540 800aa0e1
    lsl      ip, ip, #1               @ 02025544 8cc0a0e1
    orr      ip, ip, r4, lsr #31      @ 02025548 a4cf8ce1
    b        loc_02025160             @ 0202554C 03ffffea
loc_02025550:
    orrs     r5, r0, r1, lsl #12      @ 02025550 015690e1
    bne      loc_02025634             @ 02025554 3600001a
    bic      r5, r3, #0x80000000      @ 02025558 0251c3e3
    cmp      r5, lr, lsl #19          @ 0202555C 8e0955e1
    bhs      loc_02025574             @ 02025560 0300002a
    and      r5, r3, #0x80000000      @ 02025564 025103e2
    eor      r1, r5, r1               @ 02025568 011025e0
    pop      {r4, r5, r6, lr}         @ 0202556C 7040bde8
    bx       lr                       @ 02025570 1eff2fe1
loc_02025574:
    orrs     r5, r2, r3, lsl #12      @ 02025574 035692e1
    bne      loc_02025654             @ 02025578 3500001a
    b        loc_0202566C             @ 0202557C 3a0000ea
loc_02025580:
    orrs     r5, r2, r3, lsl #1       @ 02025580 835092e1
    beq      loc_020255F8             @ 02025584 1b00000a
    cmp      r4, lr                   @ 02025588 0e0054e1
    beq      loc_020255E0             @ 0202558C 1300000a
    lsls     r3, r3, #0xc             @ 02025590 0336b0e1
    beq      loc_020255C0             @ 02025594 0900000a
    clz      r5, r3                   @ 02025598 135f6fe1
    lsls     r3, r3, r5               @ 0202559C 1335b0e1
    sub      r4, r4, r5               @ 020255A0 054044e0
    add      r5, r4, #0x1f            @ 020255A4 1f5084e2
    lsr      r3, r3, #0xb             @ 020255A8 a335a0e1
    orr      r3, r3, r2, lsr r5       @ 020255AC 323583e1
    rsb      r5, r5, #0x20            @ 020255B0 205065e2
    lsl      r2, r2, r5               @ 020255B4 1225a0e1
    lsl      r4, r4, #1               @ 020255B8 8440a0e1
    b        loc_02025174             @ 020255BC ecfeffea
loc_020255C0:
    mvn      r4, #0x13                @ 020255C0 1340e0e3
    clz      r5, r2                   @ 020255C4 125f6fe1
    lsls     r2, r2, r5               @ 020255C8 1225b0e1
    sub      r4, r4, r5               @ 020255CC 054044e0
    lsr      r3, r2, #0xb             @ 020255D0 a235a0e1
    lsl      r2, r2, #0x15            @ 020255D4 822aa0e1
    lsl      r4, r4, #1               @ 020255D8 8440a0e1
    b        loc_02025174             @ 020255DC e4feffea
loc_020255E0:
    orrs     r5, r2, r3, lsl #12      @ 020255E0 035692e1
    bne      loc_02025654             @ 020255E4 1a00001a
    lsl      r1, ip, #0x1f            @ 020255E8 8c1fa0e1
    mov      r0, #0                   @ 020255EC 0000a0e3
    pop      {r4, r5, r6, lr}         @ 020255F0 7040bde8
    bx       lr                       @ 020255F4 1eff2fe1
loc_020255F8:
    lsl      r1, ip, #0x1f            @ 020255F8 8c1fa0e1
    orr      r1, r1, lr, lsl #19      @ 020255FC 8e1981e1
    mov      r0, #0                   @ 02025600 0000a0e3
    pop      {r4, r5, r6, lr}         @ 02025604 7040bde8
    bx       lr                       @ 02025608 1eff2fe1
loc_0202560C:
    orrs     r5, r2, r3, lsl #1       @ 0202560C 835092e1
    beq      loc_0202566C             @ 02025610 1500000a
    bic      r5, r3, #0x80000000      @ 02025614 0251c3e3
    cmp      r5, lr, lsl #19          @ 02025618 8e0955e1
    cmpeq    r2, #0                   @ 0202561C 00005203
    bhi      loc_02025654             @ 02025620 0b00008a
    eor      r1, r1, r3               @ 02025624 031021e0
    and      r1, r1, #0x80000000      @ 02025628 021101e2
    pop      {r4, r5, r6, lr}         @ 0202562C 7040bde8
    bx       lr                       @ 02025630 1eff2fe1
loc_02025634:
    tst      r1, #0x80000             @ 02025634 020711e3
    beq      loc_0202566C             @ 02025638 0b00000a
    bic      r5, r3, #0x80000000      @ 0202563C 0251c3e3
    cmp      r5, lr, lsl #19          @ 02025640 8e0955e1
    cmpeq    r2, #0                   @ 02025644 00005203
    bhi      loc_02025654             @ 02025648 0100008a
    pop      {r4, r5, r6, lr}         @ 0202564C 7040bde8
    bx       lr                       @ 02025650 1eff2fe1
loc_02025654:
    tst      r3, #0x80000             @ 02025654 020713e3
    beq      loc_0202566C             @ 02025658 0300000a
    mov      r1, r3                   @ 0202565C 0310a0e1
    mov      r0, r2                   @ 02025660 0200a0e1
    pop      {r4, r5, r6, lr}         @ 02025664 7040bde8
    bx       lr                       @ 02025668 1eff2fe1
loc_0202566C:
    orr      r1, r1, #0x7f000000      @ 0202566C 7f1481e3
    orr      r1, r1, #0xf80000        @ 02025670 3e1781e3
    pop      {r4, r5, r6, lr}         @ 02025674 7040bde8
    bx       lr                       @ 02025678 1eff2fe1
    .word    0x00000FFE          @ 0202567C

@ ======================================================================
@ thunk_02025680  [arm]  addr=0x02025680 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02025680:
    .arm
    bx       lr                       @ 02025680 1eff2fe1

@ ======================================================================
@ memcpy_02025684  [arm]  addr=0x02025684 size=0x30  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_02025684:
    .arm
    push     {r4, lr}                 @ 02025684 10402de9
    ldr      r4, [pc, #0x20]          @ 02025688 20409fe5 | ptr 0x021460D8
    b        loc_02025698             @ 0202568C 010000ea
loc_02025690:
    blx      r0                       @ 02025690 30ff2fe1
    add      r4, r4, #4               @ 02025694 044084e2
loc_02025698:
    cmp      r4, #0                   @ 02025698 000054e3
    popeq    {r4, pc}                 @ 0202569C 1080bd08
    ldr      r0, [r4]                 @ 020256A0 000094e5
    cmp      r0, #0                   @ 020256A4 000050e3
    bne      loc_02025690             @ 020256A8 f8ffff1a
    pop      {r4, pc}                 @ 020256AC 1080bde8
    .word    0x021460D8          @ 020256B0

@ ======================================================================
@ sub_020256B4  [arm]  addr=0x020256B4 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008FD8, sub_0200ED78, sub_0200ED98, sub_02025828, sub_020262D0, sub_02025A94
@   - Called from 1 known site(s)
@ ======================================================================
sub_020256B4:
    .arm
    push     {r3, lr}                 @ 020256B4 08402de9
    ldr      r0, [pc, #0x68]          @ 020256B8 68009fe5
    ldr      r1, [r0, #0xc]           @ 020256BC 0c1090e5
    cmp      r1, #0                   @ 020256C0 000051e3
    popne    {r3, pc}                 @ 020256C4 0880bd18
    mov      r1, #1                   @ 020256C8 0110a0e3
    str      r1, [r0, #0xc]           @ 020256CC 0c1080e5
    bl       sub_02008FD8             @ 020256D0 408effeb
    ldr      r0, [pc, #0x50]          @ 020256D4 50009fe5 | func pointer
    ldr      r1, [pc, #0x48]          @ 020256D8 48109fe5
    mov      r2, #0                   @ 020256DC 0020a0e3
    str      r0, [r1, #0x10]          @ 020256E0 100081e5
    ldr      r0, [pc, #0x44]          @ 020256E4 44009fe5 | ptr 0x020257B0
    str      r2, [r1, #0x14]          @ 020256E8 142081e5
    str      r0, [r1, #0x20]          @ 020256EC 200081e5
    ldr      r0, [pc, #0x3c]          @ 020256F0 3c009fe5
    str      r2, [r1, #0x24]          @ 020256F4 242081e5
    bl       sub_0200ED78             @ 020256F8 9ea5ffeb
    ldr      r0, [pc, #0x34]          @ 020256FC 34009fe5
    bl       sub_0200ED98             @ 02025700 a4a5ffeb
    bl       sub_02025828             @ 02025704 470000eb
    bl       sub_020262D0             @ 02025708 f00200eb
    bl       sub_02025A94             @ 0202570C e00000eb
    ldr      r0, [pc, #0x10]          @ 02025710 10009fe5
    mvn      r1, #0                   @ 02025714 0010e0e3
    strb     r1, [r0]                 @ 02025718 0010c0e5
    mov      r1, #1                   @ 0202571C 0110a0e3
    str      r1, [r0, #4]             @ 02025720 041080e5
    pop      {r3, pc}                 @ 02025724 0880bde8
    .word    0x02160040          @ 02025728
    .word    0x02025778          @ 0202572C | func pointer -> sub_02025778
    .word    0x020257B0          @ 02025730
    .word    0x02160050          @ 02025734
    .word    0x02160060          @ 02025738

@ ======================================================================
@ sub_0202573C  [arm]  addr=0x0202573C size=0x30  category=unknown
@   - Contains a loop
@   - Calls: sub_02009108, sub_02025B48, sub_020262F0, sub_02027AB4, ipc_020092C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202573C:
    .arm
    push     {r4, lr}                 @ 0202573C 10402de9
    mov      r4, #0                   @ 02025740 0040a0e3
loc_02025744:
    mov      r0, r4                   @ 02025744 0400a0e1
    bl       sub_02009108             @ 02025748 6e8effeb
    cmp      r0, #0                   @ 0202574C 000050e3
    bne      loc_02025744             @ 02025750 fbffff1a
    bl       sub_02025B48             @ 02025754 fb0000eb
    bl       sub_020262F0             @ 02025758 e40200eb
    bl       sub_02027AB4             @ 0202575C d40800eb
    mov      r0, #0                   @ 02025760 0000a0e3
    bl       ipc_020092C8             @ 02025764 d78effeb
    pop      {r4, pc}                 @ 02025768 1080bde8

@ ======================================================================
@ thunk_0202576C  [arm]  addr=0x0202576C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0202576C:
    .arm
    ldr      ip, [pc]                 @ 0202576C 00c09fe5 | func pointer
    bx       ip                       @ 02025770 1cff2fe1
    .word    0x02008EFC          @ 02025774 | func pointer -> sub_02008EFC

@ ======================================================================
@ sub_02025778  [arm]  addr=0x02025778 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: ipc_02026458, sub_02008DF0, sub_020094D0, ipc_020092C8, sub_02009464
@   - Called from 0 known site(s)
@ ======================================================================
sub_02025778:
    .arm
    push     {r4, lr}                 @ 02025778 10402de9
    bl       ipc_02026458             @ 0202577C 350300eb
    mov      r0, #0                   @ 02025780 0000a0e3
    mov      r1, r0                   @ 02025784 0010a0e1
    mov      r2, r0                   @ 02025788 0020a0e1
    mov      r3, r0                   @ 0202578C 0030a0e1
    bl       sub_02008DF0             @ 02025790 968dffeb
loc_02025794:
    bl       sub_020094D0             @ 02025794 4d8fffeb
    mov      r4, r0                   @ 02025798 0040a0e1
    mov      r0, #1                   @ 0202579C 0100a0e3
    bl       ipc_020092C8             @ 020257A0 c88effeb
    mov      r0, r4                   @ 020257A4 0400a0e1
    bl       sub_02009464             @ 020257A8 2d8fffeb
    pop      {r4, pc}                 @ 020257AC 1080bde8
    .word    0xE59FC000          @ 020257B0
    .word    0xE12FFF1C          @ 020257B4
    .word    0x020264B0          @ 020257B8 | func pointer -> sub_020264B0

@ ======================================================================
@ sub_020257BC  [arm]  addr=0x020257BC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008E54
@   - Called from 2 known site(s)
@ ======================================================================
sub_020257BC:
    .arm
    push     {r4, lr}                 @ 020257BC 10402de9
    movs     r4, r0                   @ 020257C0 0040b0e1
    popeq    {r4, pc}                 @ 020257C4 1080bd08
    mov      r1, #0                   @ 020257C8 0010a0e3
    bl       sub_02008E54             @ 020257CC a08dffeb
    ldr      r0, [pc, #0x10]          @ 020257D0 10009fe5
    mvn      r1, r4                   @ 020257D4 0410e0e1
    ldr      r2, [r0, #8]             @ 020257D8 082090e5
    and      r1, r2, r1               @ 020257DC 011002e0
    str      r1, [r0, #8]             @ 020257E0 081080e5
    pop      {r4, pc}                 @ 020257E4 1080bde8
    .word    0x02160070          @ 020257E8

@ ======================================================================
@ sub_020257EC  [arm]  addr=0x020257EC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020257EC:
    .arm
    ldr      r1, [pc, #0x10]          @ 020257EC 10109fe5
    mvn      r0, r0                   @ 020257F0 0000e0e1
    ldr      r2, [r1]                 @ 020257F4 002091e5
    and      r0, r2, r0               @ 020257F8 000002e0
    str      r0, [r1]                 @ 020257FC 000081e5
    bx       lr                       @ 02025800 1eff2fe1
    .word    0x02160070          @ 02025804

@ ======================================================================
@ sub_02025808  [arm]  addr=0x02025808 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025808:
    .arm
    ldr      r1, [pc, #0x14]          @ 02025808 14109fe5
    mov      r2, #1                   @ 0202580C 0120a0e3
    mvn      r0, r2, lsl r0           @ 02025810 1200e0e1
    ldr      r2, [r1, #4]             @ 02025814 042091e5
    and      r0, r2, r0               @ 02025818 000002e0
    str      r0, [r1, #4]             @ 0202581C 040081e5
    bx       lr                       @ 02025820 1eff2fe1
    .word    0x02160070          @ 02025824

@ ======================================================================
@ sub_02025828  [arm]  addr=0x02025828 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025828:
    .arm
    ldr      r0, [pc, #0x10]          @ 02025828 10009fe5
    mov      r1, #0                   @ 0202582C 0010a0e3
    str      r1, [r0, #8]             @ 02025830 081080e5
    str      r1, [r0]                 @ 02025834 001080e5
    str      r1, [r0, #4]             @ 02025838 041080e5
    bx       lr                       @ 0202583C 1eff2fe1
    .word    0x02160070          @ 02025840

@ ======================================================================
@ sub_02025844  [arm]  addr=0x02025844 size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025844:
    .arm
    mov      r2, #0x24                @ 02025844 2420a0e3
    mul      r2, r0, r2               @ 02025848 900202e0
    ldr      r0, [pc, #4]             @ 0202584C 04009fe5
    strb     r1, [r0, r2]             @ 02025850 0210c0e7
    bx       lr                       @ 02025854 1eff2fe1
    .word    0x021604F4          @ 02025858

@ ======================================================================
@ sub_0202585C  [arm]  addr=0x0202585C size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202585C:
    .arm
    mov      r2, #0x24                @ 0202585C 2420a0e3
    mul      r2, r0, r2               @ 02025860 900202e0
    lsl      r0, r1, #0x10            @ 02025864 0108a0e1
    ldr      r1, [pc, #8]             @ 02025868 08109fe5
    lsr      r0, r0, #0x10            @ 0202586C 2008a0e1
    str      r0, [r1, r2]             @ 02025870 020081e7
    bx       lr                       @ 02025874 1eff2fe1
    .word    0x021604EC          @ 02025878

@ ======================================================================
@ sub_0202587C  [arm]  addr=0x0202587C size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202587C:
    .arm
    mov      r2, #0x24                @ 0202587C 2420a0e3
    mul      r2, r0, r2               @ 02025880 900202e0
    ldr      r0, [pc, #4]             @ 02025884 04009fe5
    str      r1, [r0, r2]             @ 02025888 021080e7
    bx       lr                       @ 0202588C 1eff2fe1
    .word    0x021604F0          @ 02025890

@ ======================================================================
@ sub_02025894  [arm]  addr=0x02025894 size=0x94  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02026D30, sub_02026BEC, sub_02027ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025894:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02025894 78402de9
    sub      sp, sp, #4               @ 02025898 04d04de2
    mov      r5, r2                   @ 0202589C 0250a0e1
    mov      r6, r0                   @ 020258A0 0060a0e1
    mov      r0, r1                   @ 020258A4 0100a0e1
    mov      r3, #0                   @ 020258A8 0030a0e3
    ldr      r2, [pc, #0x6c]          @ 020258AC 6c209fe5 | func pointer
    add      r1, r5, #0x14            @ 020258B0 141085e2
    str      r3, [sp]                 @ 020258B4 00308de5
    bl       sub_02026D30             @ 020258B8 1c0500eb
    movs     r4, r0                   @ 020258BC 0040b0e1
    addeq    sp, sp, #4               @ 020258C0 04d08d02
    moveq    r0, #0                   @ 020258C4 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 020258C8 7880bd08
    mov      r2, #0                   @ 020258CC 0020a0e3
    str      r2, [r4, #0xc]           @ 020258D0 0c2084e5
    str      r6, [r4, #0x10]          @ 020258D4 106084e5
    mov      r1, r5                   @ 020258D8 0510a0e1
    add      r0, r4, #0x14            @ 020258DC 140084e2
    str      r2, [r4, #8]             @ 020258E0 082084e5
    bl       sub_02026BEC             @ 020258E4 c00400eb
    cmp      r0, #0                   @ 020258E8 000050e3
    addeq    sp, sp, #4               @ 020258EC 04d08d02
    moveq    r0, #0                   @ 020258F0 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 020258F4 7880bd08
    ldr      r2, [pc, #0x24]          @ 020258F8 24209fe5
    mov      r1, #0x24                @ 020258FC 2410a0e3
    mla      r2, r6, r1, r2           @ 02025900 962122e0
    str      r0, [r4, #8]             @ 02025904 080084e5
    mov      r1, r4                   @ 02025908 0410a0e1
    add      r0, r2, #0xc             @ 0202590C 0c0082e2
    bl       sub_02027ED8             @ 02025910 700900eb
    mov      r0, #1                   @ 02025914 0100a0e3
    add      sp, sp, #4               @ 02025918 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0202591C 7880bde8
    .word    0x02026078          @ 02025920 | func pointer -> sub_02026078
    .word    0x021604D4          @ 02025924

@ ======================================================================
@ thunk_02025928  [arm]  addr=0x02025928 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_02025928:
    .arm
    ldr      ip, [pc, #4]             @ 02025928 04c09fe5 | func pointer
    ldr      r0, [r0]                 @ 0202592C 000090e5
    bx       ip                       @ 02025930 1cff2fe1
    .word    0x02025DA0          @ 02025934 | func pointer -> sub_02025DA0

@ ======================================================================
@ sub_02025938  [arm]  addr=0x02025938 size=0x50  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_02025DEC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025938:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02025938 f8402de9
    mov      r7, r0                   @ 0202593C 0070a0e1
    ldr      r0, [pc, #0x3c]          @ 02025940 3c009fe5
    mov      r1, #0                   @ 02025944 0010a0e3
    bl       sub_02028040             @ 02025948 bc0900eb
    movs     r6, r0                   @ 0202594C 0060b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02025950 f880bd08
    ldr      r5, [pc, #0x28]          @ 02025954 28509fe5
loc_02025958:
    mov      r0, r5                   @ 02025958 0500a0e1
    mov      r1, r6                   @ 0202595C 0610a0e1
    bl       sub_02028040             @ 02025960 b60900eb
    mov      r4, r0                   @ 02025964 0040a0e1
    mov      r0, r6                   @ 02025968 0600a0e1
    mov      r1, r7                   @ 0202596C 0710a0e1
    bl       sub_02025DEC             @ 02025970 1d0100eb
    mov      r6, r4                   @ 02025974 0460a0e1
    cmp      r4, #0                   @ 02025978 000054e3
    bne      loc_02025958             @ 0202597C f5ffff1a
    pop      {r3, r4, r5, r6, r7, pc} @ 02025980 f880bde8
    .word    0x02160088          @ 02025984

@ ======================================================================
@ thunk_02025988  [arm]  addr=0x02025988 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02025988:
    .arm
    mov      r1, #0                   @ 02025988 0010a0e3
    str      r1, [r0]                 @ 0202598C 001080e5
    bx       lr                       @ 02025990 1eff2fe1

@ ======================================================================
@ sub_02025994  [arm]  addr=0x02025994 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025994:
    .arm
    ldr      r1, [r0]                 @ 02025994 001090e5
    cmp      r1, #0                   @ 02025998 000051e3
    bxeq     lr                       @ 0202599C 1eff2f01
    ldr      r1, [r0]                 @ 020259A0 001090e5
    mov      r2, #0                   @ 020259A4 0020a0e3
    str      r2, [r1]                 @ 020259A8 002081e5
    str      r2, [r0]                 @ 020259AC 002080e5
    bx       lr                       @ 020259B0 1eff2fe1
    .word    0xE5902000          @ 020259B4
    .word    0xE3520000          @ 020259B8
    .word    0x15900000          @ 020259BC
    .word    0x15C01041          @ 020259C0
    .word    0xE12FFF1E          @ 020259C4

@ ======================================================================
@ sub_020259C8  [arm]  addr=0x020259C8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020259C8:
    .arm
    ldr      r2, [r0]                 @ 020259C8 002090e5
    cmp      r2, #0                   @ 020259CC 000052e3
    ldrne    r0, [r0]                 @ 020259D0 00009015
    strbne   r1, [r0, #0x40]          @ 020259D4 4010c015
    bx       lr                       @ 020259D8 1eff2fe1

@ ======================================================================
@ sub_020259DC  [arm]  addr=0x020259DC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008D6C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020259DC:
    .arm
    push     {r3, lr}                 @ 020259DC 08402de9
    ldr      r2, [r0]                 @ 020259E0 002090e5
    cmp      r2, #0                   @ 020259E4 000052e3
    popeq    {r3, pc}                 @ 020259E8 0880bd08
    ldr      r0, [r0]                 @ 020259EC 000090e5
    ldrb     r0, [r0, #0x3c]          @ 020259F0 3c00d0e5
    bl       sub_02008D6C             @ 020259F4 dc8cffeb
    pop      {r3, pc}                 @ 020259F8 0880bde8

@ ======================================================================
@ sub_020259FC  [arm]  addr=0x020259FC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008D84
@   - Called from 0 known site(s)
@ ======================================================================
sub_020259FC:
    .arm
    push     {r3, lr}                 @ 020259FC 08402de9
    ldr      r3, [r0]                 @ 02025A00 003090e5
    cmp      r3, #0                   @ 02025A04 000053e3
    popeq    {r3, pc}                 @ 02025A08 0880bd08
    ldr      r0, [r0]                 @ 02025A0C 000090e5
    ldrb     r0, [r0, #0x3c]          @ 02025A10 3c00d0e5
    bl       sub_02008D84             @ 02025A14 da8cffeb
    pop      {r3, pc}                 @ 02025A18 0880bde8

@ ======================================================================
@ sub_02025A1C  [arm]  addr=0x02025A1C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025A1C:
    .arm
    ldr      r2, [r0]                 @ 02025A1C 002090e5
    cmp      r2, #0                   @ 02025A20 000052e3
    bxeq     lr                       @ 02025A24 1eff2f01
    ldr      r2, [r0]                 @ 02025A28 002090e5
    mov      r3, #1                   @ 02025A2C 0130a0e3
    strh     r3, [r2, #0x34]          @ 02025A30 b433c2e1
    ldr      r0, [r0]                 @ 02025A34 000090e5
    strh     r1, [r0, #0x38]          @ 02025A38 b813c0e1
    bx       lr                       @ 02025A3C 1eff2fe1

@ ======================================================================
@ sub_02025A40  [arm]  addr=0x02025A40 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025A40:
    .arm
    ldr      r3, [r0]                 @ 02025A40 003090e5
    cmp      r3, #0                   @ 02025A44 000053e3
    bxeq     lr                       @ 02025A48 1eff2f01
    ldr      r3, [r0]                 @ 02025A4C 003090e5
    mov      ip, #2                   @ 02025A50 02c0a0e3
    strh     ip, [r3, #0x34]          @ 02025A54 b4c3c3e1
    ldr      r3, [r0]                 @ 02025A58 003090e5
    strh     r1, [r3, #0x38]          @ 02025A5C b813c3e1
    ldr      r0, [r0]                 @ 02025A60 000090e5
    strh     r2, [r0, #0x3a]          @ 02025A64 ba23c0e1
    bx       lr                       @ 02025A68 1eff2fe1

@ ======================================================================
@ sub_02025A6C  [arm]  addr=0x02025A6C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02025A6C:
    .arm
    ldr      r1, [r0]                 @ 02025A6C 001090e5
    cmp      r1, #0                   @ 02025A70 000051e3
    mvneq    r0, #0                   @ 02025A74 0000e003
    bxeq     lr                       @ 02025A78 1eff2f01
    ldr      r1, [r0]                 @ 02025A7C 001090e5
    ldrh     r0, [r1, #0x34]          @ 02025A80 b403d1e1
    cmp      r0, #1                   @ 02025A84 010050e3
    mvnne    r0, #0                   @ 02025A88 0000e013
    ldrheq   r0, [r1, #0x38]          @ 02025A8C b803d101
    bx       lr                       @ 02025A90 1eff2fe1

@ ======================================================================
@ sub_02025A94  [arm]  addr=0x02025A94 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025A94:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02025A94 f0472de9
    ldr      r0, [pc, #0x98]          @ 02025A98 98009fe5
    mov      r1, #0x14                @ 02025A9C 1410a0e3
    bl       sub_02027E94             @ 02025AA0 fb0800eb
    ldr      r0, [pc, #0x90]          @ 02025AA4 90009fe5
    mov      r1, #0x14                @ 02025AA8 1410a0e3
    bl       sub_02027E94             @ 02025AAC f80800eb
    mov      r6, #0                   @ 02025AB0 0060a0e3
    ldr      r7, [pc, #0x84]          @ 02025AB4 84709fe5
    ldr      r4, [pc, #0x7c]          @ 02025AB8 7c409fe5
    mov      r5, r6                   @ 02025ABC 0650a0e1

@ ======================================================================
@ sub_02025AC0  [arm]  addr=0x02025AC0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027ED8, sub_02025AC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025AC0:
    .arm
    strb     r5, [r7, #0x2c]          @ 02025AC0 2c50c7e5
    mov      r0, r4                   @ 02025AC4 0400a0e1
    mov      r1, r7                   @ 02025AC8 0710a0e1
    strb     r6, [r7, #0x3c]          @ 02025ACC 3c60c7e5
    bl       sub_02027ED8             @ 02025AD0 000900eb
    add      r6, r6, #1               @ 02025AD4 016086e2
    cmp      r6, #0x10                @ 02025AD8 100056e3
    add      r7, r7, #0x44            @ 02025ADC 447087e2
    blt      sub_02025AC0             @ 02025AE0 f6ffffba
    mov      sl, #0                   @ 02025AE4 00a0a0e3
    ldr      sb, [pc, #0x54]          @ 02025AE8 54909fe5
    mov      r8, #0xc                 @ 02025AEC 0c80a0e3
    mov      r7, sl                   @ 02025AF0 0a70a0e1
    mov      r6, #0x7f                @ 02025AF4 7f60a0e3
    mov      r5, #1                   @ 02025AF8 0150a0e3
    mov      r4, sl                   @ 02025AFC 0a40a0e1

@ ======================================================================
@ sub_02025B00  [arm]  addr=0x02025B00 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E94, sub_02025B00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025B00:
    .arm
    mov      r0, sb                   @ 02025B00 0900a0e1
    mov      r1, r8                   @ 02025B04 0810a0e1
    bl       sub_02027E94             @ 02025B08 e10800eb
    mov      r1, r7                   @ 02025B0C 0710a0e1
    add      r0, sb, #0xc             @ 02025B10 0c0089e2
    bl       sub_02027E94             @ 02025B14 de0800eb
    strb     r6, [sb, #0x20]          @ 02025B18 2060c9e5
    str      r5, [sb, #0x18]          @ 02025B1C 185089e5
    add      sl, sl, #1               @ 02025B20 01a08ae2
    str      r4, [sb, #0x1c]          @ 02025B24 1c4089e5
    cmp      sl, #0x20                @ 02025B28 20005ae3
    add      sb, sb, #0x24            @ 02025B2C 249089e2
    blt      sub_02025B00             @ 02025B30 f2ffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02025B34 f087bde8
    .word    0x02160088          @ 02025B38
    .word    0x0216007C          @ 02025B3C
    .word    0x02160094          @ 02025B40
    .word    0x021604D4          @ 02025B44

@ ======================================================================
@ sub_02025B48  [arm]  addr=0x02025B48 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020097B4, sub_02028040, sub_020094FC, sub_02025FF4, sub_02027E64, sub_02027E30, sub_02025C34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025B48:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02025B48 f84f2de9
    bl       sub_020097B4             @ 02025B4C 188fffeb
    mov      fp, r0                   @ 02025B50 00b0a0e1
    ldr      r0, [pc, #0x144]         @ 02025B54 44019fe5
    mov      r1, #0                   @ 02025B58 0010a0e3
    bl       sub_02028040             @ 02025B5C 370900eb
    movs     r6, r0                   @ 02025B60 0060b0e1
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02025B64 f88fbd08
    mov      r4, #0x8000              @ 02025B68 0249a0e3
    ldr      r5, [pc, #0x130]         @ 02025B6C 30519fe5 | ptr 0x0211B754
    rsb      r4, r4, #0               @ 02025B70 004064e2
loc_02025B74:
    ldr      r0, [pc, #0x124]         @ 02025B74 24019fe5
    mov      r1, r6                   @ 02025B78 0610a0e1
    bl       sub_02028040             @ 02025B7C 2f0900eb
    ldrb     r1, [r6, #0x2d]          @ 02025B80 2d10d6e5
    mov      r7, r0                   @ 02025B84 0070a0e1
    cmp      r1, #0                   @ 02025B88 000051e3
    bne      loc_02025BA4             @ 02025B8C 0400001a
    ldr      r0, [r6, #0x30]          @ 02025B90 300096e5
    bl       sub_020094FC             @ 02025B94 588effeb
    cmp      r0, #0                   @ 02025B98 000050e3
    movne    r0, #1                   @ 02025B9C 0100a013
    strbne   r0, [r6, #0x2d]          @ 02025BA0 2d00c615
loc_02025BA4:
    ldrb     r0, [r6, #0x2d]          @ 02025BA4 2d00d6e5
    cmp      r0, #0                   @ 02025BA8 000050e3
    beq      loc_02025BCC             @ 02025BAC 0600000a
    ldrb     r1, [r6, #0x3c]          @ 02025BB0 3c10d6e5
    mov      r0, #1                   @ 02025BB4 0100a0e3
    tst      fp, r0, lsl r1           @ 02025BB8 10011be1
    bne      loc_02025BCC             @ 02025BBC 0200001a
    mov      r0, r6                   @ 02025BC0 0600a0e1
    bl       sub_02025FF4             @ 02025BC4 0a0100eb
    b        loc_02025C90             @ 02025BC8 300000ea
loc_02025BCC:
    add      r0, r6, #0x1c            @ 02025BCC 1c0086e2
    bl       sub_02027E64             @ 02025BD0 a30800eb
    ldr      r0, [r6, #4]             @ 02025BD4 040096e5
    ldrb     r2, [r6, #0x41]          @ 02025BD8 4120d6e5
    ldrb     r0, [r0, #0x20]          @ 02025BDC 2000d0e5
    ldrb     r1, [r6, #0x40]          @ 02025BE0 4010d6e5
    lsl      r2, r2, #1               @ 02025BE4 8220a0e1
    lsl      r0, r0, #1               @ 02025BE8 8000a0e1
    lsl      r1, r1, #1               @ 02025BEC 8110a0e1
    ldrsh    sl, [r5, r0]             @ 02025BF0 f0a095e1
    add      r0, r6, #0x1c            @ 02025BF4 1c0086e2
    ldrsh    r8, [r5, r2]             @ 02025BF8 f28095e1
    ldrsh    sb, [r5, r1]             @ 02025BFC f19095e1
    bl       sub_02027E30             @ 02025C00 8a0800eb
    asr      r0, r0, #8               @ 02025C04 4004a0e1
    lsl      r0, r0, #1               @ 02025C08 8000a0e1
    add      r1, sb, r8               @ 02025C0C 081089e0
    ldrsh    r0, [r5, r0]             @ 02025C10 f00095e1
    add      r1, sl, r1               @ 02025C14 01108ae0
    add      r8, r0, r1               @ 02025C18 018080e0
    cmp      r8, r4                   @ 02025C1C 040058e1
    movlt    r8, r4                   @ 02025C20 0480a0b1
    blt      sub_02025C34             @ 02025C24 020000ba
    ldr      r0, [pc, #0x78]          @ 02025C28 78009fe5
    cmp      r8, r0                   @ 02025C2C 000058e1
    movgt    r8, r0                   @ 02025C30 0080a0c1

@ ======================================================================
@ sub_02025C34  [arm]  addr=0x02025C34 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008D54, thunk_02027E7C, sub_02025F54, sub_02008D14
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025C34:
    .arm
    ldrsh    r0, [r6, #0x3e]          @ 02025C34 fe03d6e1
    cmp      r8, r0                   @ 02025C38 000058e1
    beq      loc_02025C50             @ 02025C3C 0300000a
    ldrb     r0, [r6, #0x3c]          @ 02025C40 3c00d6e5
    mov      r1, r8                   @ 02025C44 0810a0e1
    bl       sub_02008D54             @ 02025C48 418cffeb
    strh     r8, [r6, #0x3e]          @ 02025C4C be83c6e1
loc_02025C50:
    ldrb     r0, [r6, #0x2c]          @ 02025C50 2c00d6e5
    cmp      r0, #2                   @ 02025C54 020050e3
    bne      loc_02025C74             @ 02025C58 0500001a
    add      r0, r6, #0x1c            @ 02025C5C 1c0086e2
    bl       thunk_02027E7C           @ 02025C60 850800eb
    cmp      r0, #0                   @ 02025C64 000050e3
    beq      loc_02025C74             @ 02025C68 0100000a
    mov      r0, r6                   @ 02025C6C 0600a0e1
    bl       sub_02025F54             @ 02025C70 b70000eb
loc_02025C74:
    ldrb     r0, [r6, #0x2f]          @ 02025C74 2f00d6e5
    cmp      r0, #0                   @ 02025C78 000050e3
    beq      loc_02025C90             @ 02025C7C 0300000a
    ldrb     r0, [r6, #0x3c]          @ 02025C80 3c00d6e5
    bl       sub_02008D14             @ 02025C84 228cffeb
    mov      r0, #0                   @ 02025C88 0000a0e3
    strb     r0, [r6, #0x2f]          @ 02025C8C 2f00c6e5
loc_02025C90:
    mov      r6, r7                   @ 02025C90 0760a0e1
    cmp      r7, #0                   @ 02025C94 000057e3
    bne      loc_02025B74             @ 02025C98 b5ffff1a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02025C9C f88fbde8
    .word    0x02160088          @ 02025CA0
    .word    0x0211B754          @ 02025CA4
    .word    0x00007FFF          @ 02025CA8

@ ======================================================================
@ sub_02025CAC  [arm]  addr=0x02025CAC size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02025994, sub_02025D10, sub_02028040, sub_02025F54
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025CAC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02025CAC f8402de9
    ldr      ip, [pc, #0x88]          @ 02025CB0 88c09fe5
    mov      r3, #0x24                @ 02025CB4 2430a0e3
    mov      r4, r0                   @ 02025CB8 0040a0e1
    ldr      r5, [r4]                 @ 02025CBC 005094e5
    mla      r6, r1, r3, ip           @ 02025CC0 91c326e0
    mov      r7, r2                   @ 02025CC4 0270a0e1
    cmp      r5, #0                   @ 02025CC8 000055e3
    beq      loc_02025CD4             @ 02025CCC 0000000a
    bl       sub_02025994             @ 02025CD0 2fffffeb
loc_02025CD4:
    ldrh     r1, [r6, #8]             @ 02025CD4 b810d6e1
    ldr      r0, [r6, #0x18]          @ 02025CD8 180096e5
    cmp      r1, r0                   @ 02025CDC 000051e1
    blo      sub_02025D10             @ 02025CE0 0a00003a
    mov      r0, r6                   @ 02025CE4 0600a0e1
    mov      r1, #0                   @ 02025CE8 0010a0e3
    bl       sub_02028040             @ 02025CEC d30800eb
    cmp      r0, #0                   @ 02025CF0 000050e3
    moveq    r0, #0                   @ 02025CF4 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02025CF8 f880bd08
    ldrb     r1, [r0, #0x3d]          @ 02025CFC 3d10d0e5
    cmp      r7, r1                   @ 02025D00 010057e1
    movlt    r0, #0                   @ 02025D04 0000a0b3
    poplt    {r3, r4, r5, r6, r7, pc} @ 02025D08 f880bdb8
    bl       sub_02025F54             @ 02025D0C 900000eb

@ ======================================================================
@ sub_02025D10  [arm]  addr=0x02025D10 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025F8C, sub_02025EB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025D10:
    .arm
    mov      r0, r7                   @ 02025D10 0700a0e1
    bl       sub_02025F8C             @ 02025D14 9c0000eb
    movs     r5, r0                   @ 02025D18 0050b0e1
    moveq    r0, #0                   @ 02025D1C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02025D20 f880bd08
    mov      r0, r6                   @ 02025D24 0600a0e1
    mov      r1, r5                   @ 02025D28 0510a0e1
    bl       sub_02025EB0             @ 02025D2C 5f0000eb
    str      r4, [r5]                 @ 02025D30 004085e5
    mov      r0, r5                   @ 02025D34 0500a0e1
    str      r5, [r4]                 @ 02025D38 005084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02025D3C f880bde8
    .word    0x021604D4          @ 02025D40

@ ======================================================================
@ thunk_02025D44  [arm]  addr=0x02025D44 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02025D44:
    .arm
    ldr      ip, [pc]                 @ 02025D44 00c09fe5 | func pointer
    bx       ip                       @ 02025D48 1cff2fe1
    .word    0x02025FF4          @ 02025D4C | func pointer -> sub_02025FF4

@ ======================================================================
@ sub_02025D50  [arm]  addr=0x02025D50 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008CEC, sub_02008DA0, sub_02025E68, sub_020094D0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025D50:
    .arm
    push     {r3, r4, r5, lr}         @ 02025D50 38402de9
    mov      r5, r0                   @ 02025D54 0050a0e1
    ldrb     r0, [r5, #0x3c]          @ 02025D58 3c00d5e5
    ldr      r4, [r5, #4]             @ 02025D5C 044095e5
    bl       sub_02008CEC             @ 02025D60 e18bffeb
    ldr      r2, [r4, #0x1c]          @ 02025D64 1c2094e5
    cmp      r2, #0                   @ 02025D68 000052e3
    beq      loc_02025D7C             @ 02025D6C 0200000a
    ldrb     r0, [r5, #0x3c]          @ 02025D70 3c00d5e5
    ldr      r1, [pc, #0x20]          @ 02025D74 20109fe5
    bl       sub_02008DA0             @ 02025D78 088cffeb
loc_02025D7C:
    mov      r0, r5                   @ 02025D7C 0500a0e1
    bl       sub_02025E68             @ 02025D80 380000eb
    bl       sub_020094D0             @ 02025D84 d18dffeb
    str      r0, [r5, #0x30]          @ 02025D88 300085e5
    mov      r0, #1                   @ 02025D8C 0100a0e3
    strb     r0, [r5, #0x2f]          @ 02025D90 2f00c5e5
    strb     r0, [r5, #0x2c]          @ 02025D94 2c00c5e5
    pop      {r3, r4, r5, pc}         @ 02025D98 3880bde8
    .word    0x0000FFFF          @ 02025D9C

@ ======================================================================
@ sub_02025DA0  [arm]  addr=0x02025DA0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025F54, sub_02027E08, sub_020260C8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02025DA0:
    .arm
    push     {r4, lr}                 @ 02025DA0 10402de9
    movs     r4, r0                   @ 02025DA4 0040b0e1
    mov      r2, r1                   @ 02025DA8 0120a0e1
    ldrbne   r1, [r4, #0x2c]          @ 02025DAC 2c10d415
    cmpne    r1, #0                   @ 02025DB0 00005113
    popeq    {r4, pc}                 @ 02025DB4 1080bd08
    cmp      r2, #0                   @ 02025DB8 000052e3
    bne      loc_02025DC8             @ 02025DBC 0100001a
    bl       sub_02025F54             @ 02025DC0 630000eb
    pop      {r4, pc}                 @ 02025DC4 1080bde8
loc_02025DC8:
    add      r0, r4, #0x1c            @ 02025DC8 1c0084e2
    mov      r1, #0                   @ 02025DCC 0010a0e3
    bl       sub_02027E08             @ 02025DD0 0c0800eb
    mov      r0, r4                   @ 02025DD4 0400a0e1
    mov      r1, #0                   @ 02025DD8 0010a0e3
    bl       sub_020260C8             @ 02025DDC b90000eb
    mov      r0, #2                   @ 02025DE0 0200a0e3
    strb     r0, [r4, #0x2c]          @ 02025DE4 2c00c4e5
    pop      {r4, pc}                 @ 02025DE8 1080bde8

@ ======================================================================
@ sub_02025DEC  [arm]  addr=0x02025DEC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008D34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025DEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02025DEC 38402de9
    movs     r5, r0                   @ 02025DF0 0050b0e1
    ldrbne   r0, [r5, #0x2e]          @ 02025DF4 2e00d515
    mov      r4, r1                   @ 02025DF8 0140a0e1
    cmpne    r4, r0                   @ 02025DFC 00005411
    popeq    {r3, r4, r5, pc}         @ 02025E00 3880bd08
    ldrb     r0, [r5, #0x3c]          @ 02025E04 3c00d5e5
    bl       sub_02008D34             @ 02025E08 c98bffeb
    strb     r4, [r5, #0x2e]          @ 02025E0C 2e40c5e5
    pop      {r3, r4, r5, pc}         @ 02025E10 3880bde8

@ ======================================================================
@ sub_02025E14  [arm]  addr=0x02025E14 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02028040, sub_02027FE0, sub_02026C74
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025E14:
    .arm
    push     {r4, r5, r6, lr}         @ 02025E14 70402de9
    ldr      r3, [pc, #0x44]          @ 02025E18 44309fe5
    mov      r2, #0x24                @ 02025E1C 2420a0e3
    mla      r5, r0, r2, r3           @ 02025E20 903225e0
    mov      r6, r1                   @ 02025E24 0160a0e1
    add      r0, r5, #0xc             @ 02025E28 0c0085e2
    mov      r1, #0                   @ 02025E2C 0010a0e3
    bl       sub_02028040             @ 02025E30 820800eb
    movs     r4, r0                   @ 02025E34 0040b0e1
    moveq    r0, #0                   @ 02025E38 0000a003
    popeq    {r4, r5, r6, pc}         @ 02025E3C 7080bd08
    mov      r1, r4                   @ 02025E40 0410a0e1
    add      r0, r5, #0xc             @ 02025E44 0c0085e2
    bl       sub_02027FE0             @ 02025E48 640800eb
    str      r6, [r4, #0xc]           @ 02025E4C 0c6084e5
    str      r4, [r6, #8]             @ 02025E50 084086e5
    ldr      r0, [r4, #8]             @ 02025E54 080094e5
    bl       sub_02026C74             @ 02025E58 850300eb
    ldr      r0, [r4, #8]             @ 02025E5C 080094e5
    pop      {r4, r5, r6, pc}         @ 02025E60 7080bde8
    .word    0x021604D4          @ 02025E64

@ ======================================================================
@ sub_02025E68  [arm]  addr=0x02025E68 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027DF0, sub_02027E08
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025E68:
    .arm
    push     {r4, lr}                 @ 02025E68 10402de9
    mov      r4, r0                   @ 02025E6C 0040a0e1
    mov      r0, #0                   @ 02025E70 0000a0e3
    strb     r0, [r4, #0x2e]          @ 02025E74 2e00c4e5
    strb     r0, [r4, #0x2d]          @ 02025E78 2d00c4e5
    strb     r0, [r4, #0x2f]          @ 02025E7C 2f00c4e5
    strh     r0, [r4, #0x34]          @ 02025E80 b403c4e1
    strh     r0, [r4, #0x3e]          @ 02025E84 be03c4e1
    mov      r1, #0x7f                @ 02025E88 7f10a0e3
    strb     r1, [r4, #0x40]          @ 02025E8C 4010c4e5
    add      r0, r4, #0x1c            @ 02025E90 1c0084e2
    strb     r1, [r4, #0x41]          @ 02025E94 4110c4e5
    bl       sub_02027DF0             @ 02025E98 d40700eb
    add      r0, r4, #0x1c            @ 02025E9C 1c0084e2
    mov      r1, #0x7f00              @ 02025EA0 7f1ca0e3
    mov      r2, #1                   @ 02025EA4 0120a0e3
    bl       sub_02027E08             @ 02025EA8 d60700eb
    pop      {r4, pc}                 @ 02025EAC 1080bde8

@ ======================================================================
@ sub_02025EB0  [arm]  addr=0x02025EB0 size=0x3C  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_02025EEC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025EB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02025EB0 38402de9
    mov      r4, r1                   @ 02025EB4 0140a0e1
    mov      r1, #0                   @ 02025EB8 0010a0e3
    mov      r5, r0                   @ 02025EBC 0050a0e1
    bl       sub_02028040             @ 02025EC0 5e0800eb
    movs     r1, r0                   @ 02025EC4 0010b0e1
    beq      sub_02025EEC             @ 02025EC8 0700000a
loc_02025ECC:
    ldrb     r2, [r4, #0x3d]          @ 02025ECC 3d20d4e5
    ldrb     r0, [r1, #0x3d]          @ 02025ED0 3d00d1e5
    cmp      r2, r0                   @ 02025ED4 000052e1
    blo      sub_02025EEC             @ 02025ED8 0300003a
    mov      r0, r5                   @ 02025EDC 0500a0e1
    bl       sub_02028040             @ 02025EE0 560800eb
    movs     r1, r0                   @ 02025EE4 0010b0e1
    bne      loc_02025ECC             @ 02025EE8 f7ffff1a

@ ======================================================================
@ sub_02025EEC  [arm]  addr=0x02025EEC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027F7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025EEC:
    .arm
    mov      r0, r5                   @ 02025EEC 0500a0e1
    mov      r2, r4                   @ 02025EF0 0420a0e1
    bl       sub_02027F7C             @ 02025EF4 200800eb
    str      r5, [r4, #4]             @ 02025EF8 045084e5
    pop      {r3, r4, r5, pc}         @ 02025EFC 3880bde8

@ ======================================================================
@ sub_02025F00  [arm]  addr=0x02025F00 size=0x40  category=unknown
@   - Contains a loop
@   - Calls: sub_02028040, sub_02025F40
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025F00:
    .arm
    push     {r3, r4, r5, lr}         @ 02025F00 38402de9
    mov      r5, r0                   @ 02025F04 0050a0e1
    ldr      r0, [pc, #0x40]          @ 02025F08 40009fe5
    mov      r1, #0                   @ 02025F0C 0010a0e3
    bl       sub_02028040             @ 02025F10 4a0800eb
    movs     r1, r0                   @ 02025F14 0010b0e1
    beq      sub_02025F40             @ 02025F18 0800000a
    ldr      r4, [pc, #0x2c]          @ 02025F1C 2c409fe5
loc_02025F20:
    ldrb     r2, [r5, #0x3d]          @ 02025F20 3d20d5e5
    ldrb     r0, [r1, #0x3d]          @ 02025F24 3d00d1e5
    cmp      r2, r0                   @ 02025F28 000052e1
    blo      sub_02025F40             @ 02025F2C 0300003a
    mov      r0, r4                   @ 02025F30 0400a0e1
    bl       sub_02028040             @ 02025F34 410800eb
    movs     r1, r0                   @ 02025F38 0010b0e1
    bne      loc_02025F20             @ 02025F3C f7ffff1a

@ ======================================================================
@ sub_02025F40  [arm]  addr=0x02025F40 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027F7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025F40:
    .arm
    ldr      r0, [pc, #8]             @ 02025F40 08009fe5
    mov      r2, r5                   @ 02025F44 0520a0e1
    bl       sub_02027F7C             @ 02025F48 0b0800eb
    pop      {r3, r4, r5, pc}         @ 02025F4C 3880bde8
    .word    0x02160088          @ 02025F50

@ ======================================================================
@ sub_02025F54  [arm]  addr=0x02025F54 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008D54, sub_02008CCC, sub_02025FF4
@   - Called from 4 known site(s)
@ ======================================================================
sub_02025F54:
    .arm
    push     {r4, lr}                 @ 02025F54 10402de9
    mov      r4, r0                   @ 02025F58 0040a0e1
    ldrb     r0, [r4, #0x2c]          @ 02025F5C 2c00d4e5
    cmp      r0, #2                   @ 02025F60 020050e3
    bne      loc_02025F74             @ 02025F64 0200001a
    ldrb     r0, [r4, #0x3c]          @ 02025F68 3c00d4e5
    ldr      r1, [pc, #0x14]          @ 02025F6C 14109fe5
    bl       sub_02008D54             @ 02025F70 778bffeb
loc_02025F74:
    ldrb     r0, [r4, #0x3c]          @ 02025F74 3c00d4e5
    bl       sub_02008CCC             @ 02025F78 538bffeb
    mov      r0, r4                   @ 02025F7C 0400a0e1
    bl       sub_02025FF4             @ 02025F80 1b0000eb
    pop      {r4, pc}                 @ 02025F84 1080bde8
    .word    0xFFFFFD2D          @ 02025F88

@ ======================================================================
@ sub_02025F8C  [arm]  addr=0x02025F8C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028040, sub_02025F54, sub_02027FE0, sub_02025F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02025F8C:
    .arm
    push     {r3, r4, r5, lr}         @ 02025F8C 38402de9
    mov      r5, r0                   @ 02025F90 0050a0e1
    ldr      r0, [pc, #0x50]          @ 02025F94 50009fe5
    mov      r1, #0                   @ 02025F98 0010a0e3
    bl       sub_02028040             @ 02025F9C 270800eb
    movs     r4, r0                   @ 02025FA0 0040b0e1
    bne      loc_02025FCC             @ 02025FA4 0800001a
    ldr      r0, [pc, #0x40]          @ 02025FA8 40009fe5
    mov      r1, #0                   @ 02025FAC 0010a0e3
    bl       sub_02028040             @ 02025FB0 220800eb
    mov      r4, r0                   @ 02025FB4 0040a0e1
    ldrb     r1, [r4, #0x3d]          @ 02025FB8 3d10d4e5
    cmp      r5, r1                   @ 02025FBC 010055e1
    movlt    r0, #0                   @ 02025FC0 0000a0b3
    poplt    {r3, r4, r5, pc}         @ 02025FC4 3880bdb8
    bl       sub_02025F54             @ 02025FC8 e1ffffeb
loc_02025FCC:
    ldr      r0, [pc, #0x18]          @ 02025FCC 18009fe5
    mov      r1, r4                   @ 02025FD0 0410a0e1
    bl       sub_02027FE0             @ 02025FD4 010800eb
    mov      r0, r4                   @ 02025FD8 0400a0e1
    strb     r5, [r4, #0x3d]          @ 02025FDC 3d50c4e5
    bl       sub_02025F00             @ 02025FE0 c6ffffeb
    mov      r0, r4                   @ 02025FE4 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02025FE8 3880bde8
    .word    0x0216007C          @ 02025FEC
    .word    0x02160088          @ 02025FF0

@ ======================================================================
@ sub_02025FF4  [arm]  addr=0x02025FF4 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027FE0, sub_02027ED8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02025FF4:
    .arm
    push     {r3, r4, r5, lr}         @ 02025FF4 38402de9
    mov      r4, r0                   @ 02025FF8 0040a0e1
    ldr      r1, [r4]                 @ 02025FFC 001094e5
    cmp      r1, #0                   @ 02026000 000051e3
    movne    r0, #0                   @ 02026004 0000a013
    strne    r0, [r1]                 @ 02026008 00008115
    strne    r0, [r4]                 @ 0202600C 00008415
    ldr      r5, [r4, #4]             @ 02026010 045094e5
    mov      r1, r4                   @ 02026014 0410a0e1
    mov      r0, r5                   @ 02026018 0500a0e1
    bl       sub_02027FE0             @ 0202601C ef0700eb
    mov      r0, #0                   @ 02026020 0000a0e3
    str      r0, [r4, #4]             @ 02026024 040084e5
    ldr      r1, [r4, #8]             @ 02026028 081094e5
    cmp      r1, #0                   @ 0202602C 000051e3
    beq      loc_0202604C             @ 02026030 0500000a
    add      r0, r5, #0xc             @ 02026034 0c0085e2
    bl       sub_02027ED8             @ 02026038 a60700eb
    ldr      r0, [r4, #8]             @ 0202603C 080094e5
    mov      r1, #0                   @ 02026040 0010a0e3
    str      r1, [r0, #0xc]           @ 02026044 0c1080e5
    str      r1, [r4, #8]             @ 02026048 081084e5
loc_0202604C:
    ldr      r0, [pc, #0x1c]          @ 0202604C 1c009fe5
    mov      r1, r4                   @ 02026050 0410a0e1
    bl       sub_02027FE0             @ 02026054 e10700eb
    ldr      r0, [pc, #0x14]          @ 02026058 14009fe5
    mov      r1, r4                   @ 0202605C 0410a0e1
    bl       sub_02027ED8             @ 02026060 9c0700eb
    mov      r0, #0                   @ 02026064 0000a0e3
    strb     r0, [r4, #0x2c]          @ 02026068 2c00c4e5
    pop      {r3, r4, r5, pc}         @ 0202606C 3880bde8
    .word    0x02160088          @ 02026070
    .word    0x0216007C          @ 02026074

@ ======================================================================
@ sub_02026078  [arm]  addr=0x02026078 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02026C5C, sub_02027FE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02026078:
    .arm
    push     {r4, lr}                 @ 02026078 10402de9
    mov      r4, r0                   @ 0202607C 0040a0e1
    ldr      r0, [r4, #8]             @ 02026080 080094e5
    cmp      r0, #0                   @ 02026084 000050e3
    popeq    {r4, pc}                 @ 02026088 1080bd08
    bl       sub_02026C5C             @ 0202608C f20200eb
    ldr      r1, [r4, #0xc]           @ 02026090 0c1094e5
    cmp      r1, #0                   @ 02026094 000051e3
    movne    r0, #0                   @ 02026098 0000a013
    strne    r0, [r1, #8]             @ 0202609C 08008115
    popne    {r4, pc}                 @ 020260A0 1080bd18
    ldr      r1, [r4, #0x10]          @ 020260A4 101094e5
    ldr      r2, [pc, #0x14]          @ 020260A8 14209fe5
    mov      r0, #0x24                @ 020260AC 2400a0e3
    mla      r0, r1, r0, r2           @ 020260B0 912020e0
    mov      r1, r4                   @ 020260B4 0410a0e1
    add      r0, r0, #0xc             @ 020260B8 0c0080e2
    bl       sub_02027FE0             @ 020260BC c70700eb
    pop      {r4, pc}                 @ 020260C0 1080bde8
    .word    0x021604D4          @ 020260C4

@ ======================================================================
@ sub_020260C8  [arm]  addr=0x020260C8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027FE0, sub_02025EB0, sub_02025F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020260C8:
    .arm
    push     {r4, r5, r6, lr}         @ 020260C8 70402de9
    mov      r6, r0                   @ 020260CC 0060a0e1
    ldr      r4, [r6, #4]             @ 020260D0 044096e5
    mov      r5, r1                   @ 020260D4 0150a0e1
    cmp      r4, #0                   @ 020260D8 000054e3
    beq      loc_020260F4             @ 020260DC 0400000a
    mov      r0, r4                   @ 020260E0 0400a0e1
    mov      r1, r6                   @ 020260E4 0610a0e1
    bl       sub_02027FE0             @ 020260E8 bc0700eb
    mov      r0, #0                   @ 020260EC 0000a0e3
    str      r0, [r6, #4]             @ 020260F0 040086e5
loc_020260F4:
    ldr      r0, [pc, #0x28]          @ 020260F4 28009fe5
    mov      r1, r6                   @ 020260F8 0610a0e1
    bl       sub_02027FE0             @ 020260FC b70700eb
    strb     r5, [r6, #0x3d]          @ 02026100 3d50c6e5
    cmp      r4, #0                   @ 02026104 000054e3
    beq      loc_02026118             @ 02026108 0200000a
    mov      r0, r4                   @ 0202610C 0400a0e1
    mov      r1, r6                   @ 02026110 0610a0e1
    bl       sub_02025EB0             @ 02026114 65ffffeb
loc_02026118:
    mov      r0, r6                   @ 02026118 0600a0e1
    bl       sub_02025F00             @ 0202611C 77ffffeb
    pop      {r4, r5, r6, pc}         @ 02026120 7080bde8
    .word    0x02160088          @ 02026124

@ ======================================================================
@ sub_02026128  [arm]  addr=0x02026128 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020257BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026128:
    .arm
    push     {r4, lr}                 @ 02026128 10402de9
    mov      r4, r0                   @ 0202612C 0040a0e1
    ldr      r0, [r4, #0x4c]          @ 02026130 4c0094e5
    cmp      r0, #0                   @ 02026134 000050e3
    popeq    {r4, pc}                 @ 02026138 1080bd08
    bl       sub_020257BC             @ 0202613C 9efdffeb
    mov      r0, #0                   @ 02026140 0000a0e3
    str      r0, [r4, #0x4c]          @ 02026144 4c0084e5
    str      r0, [r4, #0x50]          @ 02026148 500084e5
    pop      {r4, pc}                 @ 0202614C 1080bde8

@ ======================================================================
@ sub_02026150  [arm]  addr=0x02026150 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008DC8, sub_0200ED78, sub_0200ED98
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026150:
    .arm
    push     {r4, lr}                 @ 02026150 10402de9
    mov      r4, r0                   @ 02026154 0040a0e1
    ldr      r0, [r4, #0x48]          @ 02026158 480094e5
    mov      r2, #1                   @ 0202615C 0120a0e3
    mov      r1, #0                   @ 02026160 0010a0e3
    lsl      r2, r2, r0               @ 02026164 1220a0e1
    ldr      r0, [r4, #0x4c]          @ 02026168 4c0094e5
    mov      r3, r1                   @ 0202616C 0130a0e1
    bl       sub_02008DC8             @ 02026170 148bffeb
    ldr      r0, [r4, #0x2c]          @ 02026174 2c0094e5
    lsl      r0, r0, #0x1e            @ 02026178 000fa0e1
    asrs     r0, r0, #0x1f            @ 0202617C c00fb0e1
    popne    {r4, pc}                 @ 02026180 1080bd18
    add      r0, r4, #8               @ 02026184 080084e2
    bl       sub_0200ED78             @ 02026188 faa2ffeb
    add      r0, r4, #0x18            @ 0202618C 180084e2
    bl       sub_0200ED98             @ 02026190 00a3ffeb
    ldr      r0, [r4, #0x2c]          @ 02026194 2c0094e5
    orr      r0, r0, #2               @ 02026198 020080e3
    str      r0, [r4, #0x2c]          @ 0202619C 2c0084e5
    pop      {r4, pc}                 @ 020261A0 1080bde8

@ ======================================================================
@ sub_020261A4  [arm]  addr=0x020261A4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202622C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020261A4:
    .arm
    push     {r3, lr}                 @ 020261A4 08402de9
    ldr      r1, [r0, #0x2c]          @ 020261A8 2c1090e5
    lsl      r1, r1, #0x1f            @ 020261AC 811fa0e1
    asrs     r1, r1, #0x1f            @ 020261B0 c11fb0e1
    popeq    {r3, pc}                 @ 020261B4 0880bd08
    bl       sub_0202622C             @ 020261B8 1b0000eb
    pop      {r3, pc}                 @ 020261BC 0880bde8

@ ======================================================================
@ sub_020261C0  [arm]  addr=0x020261C0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020261C0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020261C0 f0412de9
    mov      r7, r0                   @ 020261C4 0070a0e1
    str      r1, [r7, #0x44]          @ 020261C8 441087e5
    ldr      r0, [r7, #0x50]          @ 020261CC 500097e5
    mov      r6, #0                   @ 020261D0 0060a0e3
    cmp      r0, #0                   @ 020261D4 000050e3
    pople    {r4, r5, r6, r7, r8, pc} @ 020261D8 f081bdd8
    ldr      r4, [pc, #0x44]          @ 020261DC 44409fe5
    mov      r8, #1                   @ 020261E0 0180a0e3

@ ======================================================================
@ sub_020261E4  [arm]  addr=0x020261E4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200987C, sub_02008E74, sub_020261E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020261E4:
    .arm
    add      r0, r7, r6               @ 020261E4 060087e0
    ldrb     r5, [r0, #0x54]          @ 020261E8 5450d0e5
    ldr      r1, [r7, #0x44]          @ 020261EC 441097e5
    add      r0, r4, r5, lsl #3       @ 020261F0 850184e0
    ldr      r0, [r0, #4]             @ 020261F4 040090e5
    add      r0, r1, r0               @ 020261F8 000081e0
    bl       sub_0200987C             @ 020261FC 9e8dffeb
    mov      r2, r0                   @ 02026200 0020a0e1
    lsl      r0, r8, r5               @ 02026204 1805a0e1
    and      r1, r2, #0xff            @ 02026208 ff1002e2
    asr      r2, r2, #8               @ 0202620C 4224a0e1
    bl       sub_02008E74             @ 02026210 178bffeb
    ldr      r0, [r7, #0x50]          @ 02026214 500097e5
    add      r6, r6, #1               @ 02026218 016086e2
    cmp      r6, r0                   @ 0202621C 000056e1
    blt      sub_020261E4             @ 02026220 efffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 02026224 f081bde8
    .word    0x02160964          @ 02026228

@ ======================================================================
@ sub_0202622C  [arm]  addr=0x0202622C size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008DF0, sub_0200EDDC, sub_0200EDF4, sub_020094D0, ipc_020092C8, sub_02009464, sub_020262A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202622C:
    .arm
    push     {r3, r4, r5, lr}         @ 0202622C 38402de9
    mov      r4, r0                   @ 02026230 0040a0e1
    ldr      r0, [r4, #0x2c]          @ 02026234 2c0094e5
    lsl      r0, r0, #0x1e            @ 02026238 000fa0e1
    asrs     r0, r0, #0x1f            @ 0202623C c00fb0e1
    beq      loc_02026294             @ 02026240 1300000a
    ldr      r0, [r4, #0x48]          @ 02026244 480094e5
    mov      r2, #1                   @ 02026248 0120a0e3
    mov      r1, #0                   @ 0202624C 0010a0e3
    lsl      r2, r2, r0               @ 02026250 1220a0e1
    ldr      r0, [r4, #0x4c]          @ 02026254 4c0094e5
    mov      r3, r1                   @ 02026258 0130a0e1
    bl       sub_02008DF0             @ 0202625C e38affeb
    add      r0, r4, #8               @ 02026260 080084e2
    bl       sub_0200EDDC             @ 02026264 dca2ffeb
    add      r0, r4, #0x18            @ 02026268 180084e2
    bl       sub_0200EDF4             @ 0202626C e0a2ffeb
    ldr      r0, [r4, #0x2c]          @ 02026270 2c0094e5
    bic      r0, r0, #2               @ 02026274 0200c0e3
    str      r0, [r4, #0x2c]          @ 02026278 2c0084e5
    bl       sub_020094D0             @ 0202627C 938cffeb
    mov      r5, r0                   @ 02026280 0050a0e1
    mov      r0, #1                   @ 02026284 0100a0e3
    bl       ipc_020092C8             @ 02026288 0e8cffeb
    mov      r0, r5                   @ 0202628C 0500a0e1
    bl       sub_02009464             @ 02026290 738cffeb
loc_02026294:
    mov      r0, r4                   @ 02026294 0400a0e1
    bl       sub_020262A0             @ 02026298 000000eb
    pop      {r3, r4, r5, pc}         @ 0202629C 3880bde8

@ ======================================================================
@ sub_020262A0  [arm]  addr=0x020262A0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02025808, sub_02027FE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020262A0:
    .arm
    push     {r4, lr}                 @ 020262A0 10402de9
    mov      r4, r0                   @ 020262A4 0040a0e1
    ldr      r0, [r4, #0x48]          @ 020262A8 480094e5
    bl       sub_02025808             @ 020262AC 55fdffeb
    ldr      r0, [pc, #0x14]          @ 020262B0 14009fe5
    mov      r1, r4                   @ 020262B4 0410a0e1
    bl       sub_02027FE0             @ 020262B8 480700eb
    ldr      r0, [r4, #0x2c]          @ 020262BC 2c0094e5
    bic      r0, r0, #1               @ 020262C0 0100c0e3
    str      r0, [r4, #0x2c]          @ 020262C4 2c0084e5
    pop      {r4, pc}                 @ 020262C8 1080bde8
    .word    0x02160958          @ 020262CC

@ ======================================================================
@ sub_020262D0  [arm]  addr=0x020262D0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020262D0:
    .arm
    ldr      r1, [pc, #0x10]          @ 020262D0 10109fe5
    mov      r2, #0                   @ 020262D4 0020a0e3
    ldr      r0, [pc, #0xc]           @ 020262D8 0c009fe5
    str      r2, [r1]                 @ 020262DC 002081e5
    str      r2, [r0]                 @ 020262E0 002080e5
    bx       lr                       @ 020262E4 1eff2fe1
    .word    0x021609E4          @ 020262E8
    .word    0x02160A2C          @ 020262EC

@ ======================================================================
@ sub_020262F0  [arm]  addr=0x020262F0 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E64, thunk_02027E7C, sub_02026370, sub_02027E30, sub_02008E74
@   - Called from 1 known site(s)
@ ======================================================================
sub_020262F0:
    .arm
    push     {r3, r4, r5, lr}         @ 020262F0 38402de9
    ldr      r4, [pc, #0x70]          @ 020262F4 70409fe5
    ldr      r0, [r4]                 @ 020262F8 000094e5
    cmp      r0, #0                   @ 020262FC 000050e3
    popeq    {r3, r4, r5, pc}         @ 02026300 3880bd08
    ldr      r0, [r4, #4]             @ 02026304 040094e5
    cmp      r0, #0                   @ 02026308 000050e3
    popne    {r3, r4, r5, pc}         @ 0202630C 3880bd18
    add      r0, r4, #0x3c            @ 02026310 3c0084e2
    bl       sub_02027E64             @ 02026314 d20600eb
    ldr      r0, [r4, #0x4c]          @ 02026318 4c0094e5
    cmp      r0, #0                   @ 0202631C 000050e3
    beq      loc_0202633C             @ 02026320 0500000a
    add      r0, r4, #0x3c            @ 02026324 3c0084e2
    bl       thunk_02027E7C           @ 02026328 d30600eb
    cmp      r0, #0                   @ 0202632C 000050e3
    beq      loc_0202633C             @ 02026330 0100000a
    bl       sub_02026370             @ 02026334 0d0000eb
    pop      {r3, r4, r5, pc}         @ 02026338 3880bde8
loc_0202633C:
    add      r0, r4, #0x3c            @ 0202633C 3c0084e2
    bl       sub_02027E30             @ 02026340 ba0600eb
    ldr      r1, [r4, #0x50]          @ 02026344 501094e5
    asr      r5, r0, #8               @ 02026348 4054a0e1
    cmp      r5, r1                   @ 0202634C 010055e1
    popeq    {r3, r4, r5, pc}         @ 02026350 3880bd08
    ldr      r0, [r4, #0x24]          @ 02026354 240094e5
    mov      r1, r5                   @ 02026358 0510a0e1
    mov      r2, #0                   @ 0202635C 0020a0e3
    bl       sub_02008E74             @ 02026360 c38affeb
    str      r5, [r4, #0x50]          @ 02026364 505084e5
    pop      {r3, r4, r5, pc}         @ 02026368 3880bde8
    .word    0x02160A2C          @ 0202636C

@ ======================================================================
@ sub_02026370  [arm]  addr=0x02026370 size=0xE8  category=unknown
@   - Contains a loop
@   - Calls: sub_02008DF0, sub_020094D0, ipc_020092C8, sub_02009464, sub_02005CB4, sub_020257EC, sub_020257BC, sub_02025808 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026370:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02026370 f8402de9
    ldr      r4, [pc, #0xd4]          @ 02026374 d4409fe5
    ldr      r0, [r4]                 @ 02026378 000094e5
    cmp      r0, #0                   @ 0202637C 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02026380 f880bd08
    ldr      r1, [r4, #0x2c]          @ 02026384 2c1094e5
    mov      r3, #0                   @ 02026388 0030a0e3
    cmp      r1, #0                   @ 0202638C 000051e3
    movge    r7, #1                   @ 02026390 0170a0a3
    movlt    r7, #0                   @ 02026394 0070a0b3
    cmp      r7, #0                   @ 02026398 000057e3
    movne    r0, #1                   @ 0202639C 0100a013
    lslne    r2, r0, r1               @ 020263A0 1021a011
    ldr      r0, [r4, #0x24]          @ 020263A4 240094e5
    ldr      r1, [r4, #0x28]          @ 020263A8 281094e5
    moveq    r2, #0                   @ 020263AC 0020a003
    bl       sub_02008DF0             @ 020263B0 8e8affeb
    cmp      r7, #0                   @ 020263B4 000057e3
    beq      loc_020263F4             @ 020263B8 0d00000a
    bl       sub_020094D0             @ 020263BC 438cffeb
    mov      r5, r0                   @ 020263C0 0050a0e1
    mov      r0, #1                   @ 020263C4 0100a0e3
    bl       ipc_020092C8             @ 020263C8 be8bffeb
    mov      r0, r5                   @ 020263CC 0500a0e1
    bl       sub_02009464             @ 020263D0 238cffeb
    ldr      r6, [pc, #0x78]          @ 020263D4 78609fe5
    mov      r5, #0                   @ 020263D8 0050a0e3
loc_020263DC:
    mov      r0, r6                   @ 020263DC 0600a0e1
    mov      r1, r5                   @ 020263E0 0510a0e1
    mov      r2, r5                   @ 020263E4 0520a0e1
    bl       sub_02005CB4             @ 020263E8 317effeb
    cmp      r0, #0                   @ 020263EC 000050e3
    bne      loc_020263DC             @ 020263F0 f9ffff1a
loc_020263F4:
    ldr      r0, [r4, #0x28]          @ 020263F4 280094e5
    cmp      r0, #0                   @ 020263F8 000050e3
    beq      loc_02026404             @ 020263FC 0000000a
    bl       sub_020257EC             @ 02026400 f9fcffeb
loc_02026404:
    ldr      r0, [r4, #0x20]          @ 02026404 200094e5
    cmp      r0, #0                   @ 02026408 000050e3
    beq      loc_02026414             @ 0202640C 0000000a
    bl       sub_020257BC             @ 02026410 e9fcffeb
loc_02026414:
    cmp      r7, #0                   @ 02026414 000057e3
    beq      loc_02026424             @ 02026418 0100000a
    ldr      r0, [r4, #0x2c]          @ 0202641C 2c0094e5
    bl       sub_02025808             @ 02026420 f8fcffeb
loc_02026424:
    ldr      r0, [r4, #4]             @ 02026424 040094e5
    cmp      r0, #1                   @ 02026428 010050e3
    bne      loc_02026444             @ 0202642C 0400001a
    mov      r0, #0                   @ 02026430 0000a0e3
    mov      r1, r0                   @ 02026434 0010a0e1
    mov      r2, r0                   @ 02026438 0020a0e1
    mov      r3, r0                   @ 0202643C 0030a0e1
    bl       sub_02008F1C             @ 02026440 b58affeb
loc_02026444:
    mov      r0, #0                   @ 02026444 0000a0e3
    str      r0, [r4]                 @ 02026448 000084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0202644C f880bde8
    .word    0x02160A2C          @ 02026450
    .word    0x021609EC          @ 02026454

@ ======================================================================
@ ipc_02026458  [arm]  addr=0x02026458 size=0x58  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02008DF0, sub_020094D0, ipc_020092C8, sub_02009464
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02026458:
    .arm
    push     {r4, lr}                 @ 02026458 10402de9
    ldr      r3, [pc, #0x48]          @ 0202645C 48309fe5
    ldr      r0, [r3]                 @ 02026460 000093e5
    cmp      r0, #0                   @ 02026464 000050e3
    popeq    {r4, pc}                 @ 02026468 1080bd08
    ldr      r1, [r3, #0x2c]          @ 0202646C 2c1093e5
    cmp      r1, #0                   @ 02026470 000051e3
    movge    r0, #1                   @ 02026474 0100a0a3
    lslge    r2, r0, r1               @ 02026478 1021a0a1
    ldr      r0, [r3, #0x24]          @ 0202647C 240093e5
    ldr      r1, [r3, #0x28]          @ 02026480 281093e5
    movlt    r2, #0                   @ 02026484 0020a0b3
    mov      r3, #0                   @ 02026488 0030a0e3
    bl       sub_02008DF0             @ 0202648C 578affeb
    bl       sub_020094D0             @ 02026490 0e8cffeb
    mov      r4, r0                   @ 02026494 0040a0e1
    mov      r0, #1                   @ 02026498 0100a0e3
    bl       ipc_020092C8             @ 0202649C 898bffeb
    mov      r0, r4                   @ 020264A0 0400a0e1
    bl       sub_02009464             @ 020264A4 ee8bffeb
    pop      {r4, pc}                 @ 020264A8 1080bde8
    .word    0x02160A2C          @ 020264AC

@ ======================================================================
@ sub_020264B0  [arm]  addr=0x020264B0 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, cache_mpu_02006154, sub_02008DC8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020264B0:
    .arm
    push     {r4, lr}                 @ 020264B0 10402de9
    ldr      r4, [pc, #0x6c]          @ 020264B4 6c409fe5
    ldr      r0, [r4]                 @ 020264B8 000094e5
    cmp      r0, #0                   @ 020264BC 000050e3
    popeq    {r4, pc}                 @ 020264C0 1080bd08
    ldr      r1, [r4, #0xc]           @ 020264C4 0c1094e5
    mov      r0, #0                   @ 020264C8 0000a0e3
    ldr      r2, [r4, #0x14]          @ 020264CC 142094e5
    str      r0, [r4, #0x1c]          @ 020264D0 1c0084e5
    bl       sub_02007EC4             @ 020264D4 7a86ffeb
    ldr      r1, [r4, #0x10]          @ 020264D8 101094e5
    ldr      r2, [r4, #0x14]          @ 020264DC 142094e5
    mov      r0, #0                   @ 020264E0 0000a0e3
    bl       sub_02007EC4             @ 020264E4 7686ffeb
    ldr      r0, [r4, #0xc]           @ 020264E8 0c0094e5
    ldr      r1, [r4, #0x14]          @ 020264EC 141094e5
    bl       cache_mpu_02006154       @ 020264F0 177fffeb
    ldr      r0, [r4, #0x10]          @ 020264F4 100094e5
    ldr      r1, [r4, #0x14]          @ 020264F8 141094e5
    bl       cache_mpu_02006154       @ 020264FC 147fffeb
    ldr      r1, [r4, #0x2c]          @ 02026500 2c1094e5
    mov      r3, #0                   @ 02026504 0030a0e3
    cmp      r1, #0                   @ 02026508 000051e3
    movge    r0, #1                   @ 0202650C 0100a0a3
    lslge    r2, r0, r1               @ 02026510 1021a0a1
    ldr      r0, [r4, #0x24]          @ 02026514 240094e5
    ldr      r1, [r4, #0x28]          @ 02026518 281094e5
    movlt    r2, #0                   @ 0202651C 0020a0b3
    bl       sub_02008DC8             @ 02026520 288affeb
    pop      {r4, pc}                 @ 02026524 1080bde8
    .word    0x02160A2C          @ 02026528

@ ======================================================================
@ sub_0202652C  [arm]  addr=0x0202652C size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200B318, sub_0200B2EC, sub_0200B3E4, sub_0200B43C, sub_020265DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202652C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202652C f8402de9
    mov      r6, r0                   @ 02026530 0060a0e1
    mov      ip, #0                   @ 02026534 00c0a0e3
    str      ip, [r6, #0x90]          @ 02026538 90c086e5
    str      ip, [r6, #0x88]          @ 0202653C 88c086e5
    str      ip, [r6, #0x8c]          @ 02026540 8cc086e5
    add      r0, r6, #0x7c            @ 02026544 7c0086e2
    mov      r7, r1                   @ 02026548 0170a0e1
    mov      r5, r2                   @ 0202654C 0250a0e1
    mov      r4, r3                   @ 02026550 0340a0e1
    str      ip, [r6, #0x94]          @ 02026554 94c086e5
    bl       sub_0200B318             @ 02026558 6e93ffeb
    cmp      r0, #0                   @ 0202655C 000050e3
    beq      loc_02026588             @ 02026560 0800000a
    add      r0, r6, #0x34            @ 02026564 340086e2
    bl       sub_0200B2EC             @ 02026568 5f93ffeb
    add      r1, r6, #0x7c            @ 0202656C 7c1086e2
    add      r0, r6, #0x34            @ 02026570 340086e2
    ldm      r1, {r1, r2}             @ 02026574 060091e8
    bl       sub_0200B3E4             @ 02026578 9993ffeb
    cmp      r0, #0                   @ 0202657C 000050e3
    bne      loc_020265B0             @ 02026580 0a00001a
    pop      {r3, r4, r5, r6, r7, pc} @ 02026584 f880bde8
loc_02026588:
    mov      r0, #0                   @ 02026588 0000a0e3
    mov      r1, r7                   @ 0202658C 0710a0e1
    str      r0, [r6, #0x7c]          @ 02026590 7c0086e5
    sub      r3, r0, #1               @ 02026594 013040e2
    add      r0, r6, #0x34            @ 02026598 340086e2
    mov      r2, #1                   @ 0202659C 0120a0e3
    str      r3, [r6, #0x80]          @ 020265A0 803086e5
    bl       sub_0200B43C             @ 020265A4 a493ffeb
    cmp      r0, #0                   @ 020265A8 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020265AC f880bd08
loc_020265B0:
    mov      r3, #1                   @ 020265B0 0130a0e3
    mov      r0, r6                   @ 020265B4 0600a0e1
    mov      r1, r5                   @ 020265B8 0510a0e1
    mov      r2, r4                   @ 020265BC 0420a0e1
    str      r3, [r6, #0x30]          @ 020265C0 303086e5
    bl       sub_020265DC             @ 020265C4 040000eb
    cmp      r0, #0                   @ 020265C8 000050e3
    ldrne    r0, [pc, #4]             @ 020265CC 04009f15
    strne    r6, [r0]                 @ 020265D0 00608015
    pop      {r3, r4, r5, r6, r7, pc} @ 020265D4 f880bde8
    .word    0x02160A80          @ 020265D8

@ ======================================================================
@ sub_020265DC  [arm]  addr=0x020265DC size=0x1D8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200B584, sub_0200B5B0, sub_02026D30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020265DC:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020265DC 78402de9
    sub      sp, sp, #4               @ 020265E0 04d04de2
    mov      r5, r0                   @ 020265E4 0050a0e1
    mov      r4, r1                   @ 020265E8 0140a0e1
    mov      r1, #0                   @ 020265EC 0010a0e3
    mov      r6, r2                   @ 020265F0 0260a0e1
    mov      r2, r1                   @ 020265F4 0120a0e1
    add      r0, r5, #0x34            @ 020265F8 340085e2
    bl       sub_0200B584             @ 020265FC e093ffeb
    cmp      r0, #0                   @ 02026600 000050e3
    addeq    sp, sp, #4               @ 02026604 04d08d02
    moveq    r0, #0                   @ 02026608 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 0202660C 7880bd08
    mov      r1, r5                   @ 02026610 0510a0e1
    add      r0, r5, #0x34            @ 02026614 340085e2
    mov      r2, #0x30                @ 02026618 3020a0e3
    bl       sub_0200B5B0             @ 0202661C e393ffeb
    cmp      r0, #0x30                @ 02026620 300050e3
    addne    sp, sp, #4               @ 02026624 04d08d12
    movne    r0, #0                   @ 02026628 0000a013
    popne    {r3, r4, r5, r6, pc}     @ 0202662C 7880bd18
    cmp      r4, #0                   @ 02026630 000054e3
    beq      loc_0202679C             @ 02026634 5800000a
    mov      r0, #0                   @ 02026638 0000a0e3
    str      r0, [sp]                 @ 0202663C 00008de5
    ldr      r1, [r5, #0x1c]          @ 02026640 1c1095e5
    ldr      r2, [pc, #0x15c]         @ 02026644 5c219fe5 | ptr 0x02026BC8
    mov      r0, r4                   @ 02026648 0400a0e1
    mov      r3, r5                   @ 0202664C 0530a0e1
    bl       sub_02026D30             @ 02026650 b60100eb
    cmp      r0, #0                   @ 02026654 000050e3
    str      r0, [r5, #0x90]          @ 02026658 900085e5
    addeq    sp, sp, #4               @ 0202665C 04d08d02
    moveq    r0, #0                   @ 02026660 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 02026664 7880bd08
    ldr      r1, [r5, #0x18]          @ 02026668 181095e5
    add      r0, r5, #0x34            @ 0202666C 340085e2
    mov      r2, #0                   @ 02026670 0020a0e3
    bl       sub_0200B584             @ 02026674 c293ffeb
    cmp      r0, #0                   @ 02026678 000050e3
    addeq    sp, sp, #4               @ 0202667C 04d08d02
    moveq    r0, #0                   @ 02026680 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 02026684 7880bd08
    ldr      r1, [r5, #0x90]          @ 02026688 901095e5
    ldr      r2, [r5, #0x1c]          @ 0202668C 1c2095e5
    add      r0, r5, #0x34            @ 02026690 340085e2
    bl       sub_0200B5B0             @ 02026694 c593ffeb
    ldr      r1, [r5, #0x1c]          @ 02026698 1c1095e5
    cmp      r0, r1                   @ 0202669C 010050e1
    addne    sp, sp, #4               @ 020266A0 04d08d12
    mov      r0, #0                   @ 020266A4 0000a0e3
    popne    {r3, r4, r5, r6, pc}     @ 020266A8 7880bd18
    str      r0, [sp]                 @ 020266AC 00008de5
    ldr      r1, [r5, #0x24]          @ 020266B0 241095e5
    ldr      r2, [pc, #0xf0]          @ 020266B4 f0209fe5 | ptr 0x02026BD4
    mov      r0, r4                   @ 020266B8 0400a0e1
    mov      r3, r5                   @ 020266BC 0530a0e1
    bl       sub_02026D30             @ 020266C0 9a0100eb
    cmp      r0, #0                   @ 020266C4 000050e3
    str      r0, [r5, #0x88]          @ 020266C8 880085e5
    addeq    sp, sp, #4               @ 020266CC 04d08d02
    moveq    r0, #0                   @ 020266D0 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 020266D4 7880bd08
    ldr      r1, [r5, #0x20]          @ 020266D8 201095e5
    add      r0, r5, #0x34            @ 020266DC 340085e2
    mov      r2, #0                   @ 020266E0 0020a0e3
    bl       sub_0200B584             @ 020266E4 a693ffeb
    cmp      r0, #0                   @ 020266E8 000050e3
    addeq    sp, sp, #4               @ 020266EC 04d08d02
    moveq    r0, #0                   @ 020266F0 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 020266F4 7880bd08
    ldr      r1, [r5, #0x88]          @ 020266F8 881095e5
    ldr      r2, [r5, #0x24]          @ 020266FC 242095e5
    add      r0, r5, #0x34            @ 02026700 340085e2
    bl       sub_0200B5B0             @ 02026704 a993ffeb
    ldr      r1, [r5, #0x24]          @ 02026708 241095e5
    cmp      r0, r1                   @ 0202670C 010050e1
    addne    sp, sp, #4               @ 02026710 04d08d12
    movne    r0, #0                   @ 02026714 0000a013
    popne    {r3, r4, r5, r6, pc}     @ 02026718 7880bd18
    cmp      r6, #0                   @ 0202671C 000056e3
    ldrne    r1, [r5, #0x14]          @ 02026720 14109515
    cmpne    r1, #0                   @ 02026724 00005113
    beq      loc_0202679C             @ 02026728 1b00000a
    ldr      r2, [pc, #0x7c]          @ 0202672C 7c209fe5 | ptr 0x02026BE0
    mov      ip, #0                   @ 02026730 00c0a0e3
    mov      r0, r4                   @ 02026734 0400a0e1
    mov      r3, r5                   @ 02026738 0530a0e1
    str      ip, [sp]                 @ 0202673C 00c08de5
    bl       sub_02026D30             @ 02026740 7a0100eb
    cmp      r0, #0                   @ 02026744 000050e3
    str      r0, [r5, #0x8c]          @ 02026748 8c0085e5
    addeq    sp, sp, #4               @ 0202674C 04d08d02
    moveq    r0, #0                   @ 02026750 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 02026754 7880bd08
    ldr      r1, [r5, #0x10]          @ 02026758 101095e5
    add      r0, r5, #0x34            @ 0202675C 340085e2
    mov      r2, #0                   @ 02026760 0020a0e3
    bl       sub_0200B584             @ 02026764 8693ffeb
    cmp      r0, #0                   @ 02026768 000050e3
    addeq    sp, sp, #4               @ 0202676C 04d08d02
    moveq    r0, #0                   @ 02026770 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 02026774 7880bd08
    ldr      r1, [r5, #0x8c]          @ 02026778 8c1095e5
    ldr      r2, [r5, #0x14]          @ 0202677C 142095e5
    add      r0, r5, #0x34            @ 02026780 340085e2
    bl       sub_0200B5B0             @ 02026784 8993ffeb
    ldr      r1, [r5, #0x14]          @ 02026788 141095e5
    cmp      r0, r1                   @ 0202678C 010050e1
    addne    sp, sp, #4               @ 02026790 04d08d12
    movne    r0, #0                   @ 02026794 0000a013
    popne    {r3, r4, r5, r6, pc}     @ 02026798 7880bd18
loc_0202679C:
    mov      r0, #1                   @ 0202679C 0100a0e3
    add      sp, sp, #4               @ 020267A0 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 020267A4 7880bde8
    .word    0x02026BC8          @ 020267A8
    .word    0x02026BD4          @ 020267AC
    .word    0x02026BE0          @ 020267B0

@ ======================================================================
@ sub_020267B4  [arm]  addr=0x020267B4 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007ED8, sub_02026860
@   - Called from 0 known site(s)
@ ======================================================================
sub_020267B4:
    .arm
    push     {r3, r4, r5, lr}         @ 020267B4 38402de9
    mov      r5, r0                   @ 020267B8 0050a0e1
    mov      r4, r1                   @ 020267BC 0140a0e1
    mov      r0, r4                   @ 020267C0 0400a0e1
    mov      r1, r5                   @ 020267C4 0510a0e1
    mov      r2, #0x30                @ 020267C8 3020a0e3
    bl       sub_02007ED8             @ 020267CC c185ffeb
    ldr      r0, [r5, #0x18]          @ 020267D0 180095e5
    mov      r3, #0                   @ 020267D4 0030a0e3
    cmp      r0, #0                   @ 020267D8 000050e3
    moveq    r0, #0                   @ 020267DC 0000a003
    addne    r0, r4, r0               @ 020267E0 00008410
    str      r0, [r5, #0x90]          @ 020267E4 900085e5
    ldr      r0, [r5, #0x20]          @ 020267E8 200095e5
    cmp      r0, #0                   @ 020267EC 000050e3
    moveq    r0, #0                   @ 020267F0 0000a003
    addne    r0, r4, r0               @ 020267F4 00008410
    str      r0, [r5, #0x88]          @ 020267F8 880085e5
    ldr      r0, [r5, #0x10]          @ 020267FC 100095e5
    cmp      r0, #0                   @ 02026800 000050e3
    moveq    r0, #0                   @ 02026804 0000a003
    addne    r0, r4, r0               @ 02026808 00008410
    str      r0, [r5, #0x8c]          @ 0202680C 8c0085e5
    str      r3, [r5, #0x94]          @ 02026810 943085e5
    ldr      r2, [r5, #0x88]          @ 02026814 882095e5
    ldr      r0, [r2, #8]             @ 02026818 080092e5
    cmp      r0, #0                   @ 0202681C 000050e3
    bls      sub_02026860             @ 02026820 0e00009a
    mov      ip, r3                   @ 02026824 03c0a0e1
    mov      r1, r3                   @ 02026828 0310a0e1

@ ======================================================================
@ sub_0202682C  [arm]  addr=0x0202682C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202682C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202682C:
    .arm
    add      r2, r2, #0xc             @ 0202682C 0c2082e2
    ldr      r0, [r2, ip]             @ 02026830 0c0092e7
    add      r2, r2, ip               @ 02026834 0c2082e0
    cmp      r0, #0                   @ 02026838 000050e3
    moveq    r0, r1                   @ 0202683C 0100a001
    addne    r0, r4, r0               @ 02026840 00008410
    str      r0, [r2, #8]             @ 02026844 080082e5
    ldr      r2, [r5, #0x88]          @ 02026848 882095e5
    add      r3, r3, #1               @ 0202684C 013083e2
    ldr      r0, [r2, #8]             @ 02026850 080092e5
    add      ip, ip, #0x10            @ 02026854 10c08ce2
    cmp      r3, r0                   @ 02026858 000053e1
    blo      sub_0202682C             @ 0202685C f2ffff3a

@ ======================================================================
@ sub_02026860  [arm]  addr=0x02026860 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026860:
    .arm
    mov      r1, #0                   @ 02026860 0010a0e3
    ldr      r0, [pc, #8]             @ 02026864 08009fe5
    str      r1, [r5, #0x30]          @ 02026868 301085e5
    str      r5, [r0]                 @ 0202686C 005080e5
    pop      {r3, r4, r5, pc}         @ 02026870 3880bde8
    .word    0x02160A80          @ 02026874

@ ======================================================================
@ sub_02026878  [arm]  addr=0x02026878 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026878:
    .arm
    ldr      r1, [pc, #0xc]           @ 02026878 0c109fe5
    ldr      r2, [r1]                 @ 0202687C 002091e5
    str      r0, [r1]                 @ 02026880 000081e5
    mov      r0, r2                   @ 02026884 0200a0e1
    bx       lr                       @ 02026888 1eff2fe1
    .word    0x02160A80          @ 0202688C

@ ======================================================================
@ thunk_02026890  [arm]  addr=0x02026890 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_02026890:
    .arm
    ldr      r0, [pc, #4]             @ 02026890 04009fe5
    ldr      r0, [r0]                 @ 02026894 000090e5
    bx       lr                       @ 02026898 1eff2fe1
    .word    0x02160A80          @ 0202689C

@ ======================================================================
@ sub_020268A0  [arm]  addr=0x020268A0 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020268A0:
    .arm
    ldr      r1, [pc, #0x58]          @ 020268A0 58109fe5
    ldr      r3, [r1]                 @ 020268A4 003091e5
    ldr      r2, [r3, #0x90]          @ 020268A8 902093e5
    ldr      r1, [r2, #8]             @ 020268AC 081092e5
    cmp      r1, #0                   @ 020268B0 000051e3
    moveq    r2, #0                   @ 020268B4 0020a003
    addne    r2, r2, r1               @ 020268B8 01208210
    cmp      r2, #0                   @ 020268BC 000052e3
    moveq    r0, #0                   @ 020268C0 0000a003
    bxeq     lr                       @ 020268C4 1eff2f01
    cmp      r0, #0                   @ 020268C8 000050e3
    movlt    r0, #0                   @ 020268CC 0000a0b3
    bxlt     lr                       @ 020268D0 1eff2fb1
    ldr      r1, [r2]                 @ 020268D4 001092e5
    cmp      r0, r1                   @ 020268D8 010050e1
    movhs    r0, #0                   @ 020268DC 0000a023
    bxhs     lr                       @ 020268E0 1eff2f21
    add      r0, r2, r0, lsl #2       @ 020268E4 000182e0
    ldr      r1, [r0, #4]             @ 020268E8 041090e5
    ldr      r0, [r3, #0x90]          @ 020268EC 900093e5
    cmp      r1, #0                   @ 020268F0 000051e3
    moveq    r0, #0                   @ 020268F4 0000a003
    addne    r0, r0, r1               @ 020268F8 01008010
    bx       lr                       @ 020268FC 1eff2fe1
    .word    0x02160A80          @ 02026900

@ ======================================================================
@ sub_02026904  [arm]  addr=0x02026904 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026904:
    .arm
    ldr      r1, [pc, #0x58]          @ 02026904 58109fe5
    ldr      r3, [r1]                 @ 02026908 003091e5
    ldr      r2, [r3, #0x90]          @ 0202690C 902093e5
    ldr      r1, [r2, #0xc]           @ 02026910 0c1092e5
    cmp      r1, #0                   @ 02026914 000051e3
    moveq    r2, #0                   @ 02026918 0020a003
    addne    r2, r2, r1               @ 0202691C 01208210
    cmp      r2, #0                   @ 02026920 000052e3
    moveq    r0, #0                   @ 02026924 0000a003
    bxeq     lr                       @ 02026928 1eff2f01
    cmp      r0, #0                   @ 0202692C 000050e3
    movlt    r0, #0                   @ 02026930 0000a0b3
    bxlt     lr                       @ 02026934 1eff2fb1
    ldr      r1, [r2]                 @ 02026938 001092e5
    cmp      r0, r1                   @ 0202693C 010050e1
    movhs    r0, #0                   @ 02026940 0000a023
    bxhs     lr                       @ 02026944 1eff2f21
    add      r0, r2, r0, lsl #2       @ 02026948 000182e0
    ldr      r1, [r0, #4]             @ 0202694C 041090e5
    ldr      r0, [r3, #0x90]          @ 02026950 900093e5
    cmp      r1, #0                   @ 02026954 000051e3
    moveq    r0, #0                   @ 02026958 0000a003
    addne    r0, r0, r1               @ 0202695C 01008010
    bx       lr                       @ 02026960 1eff2fe1
    .word    0x02160A80          @ 02026964

@ ======================================================================
@ sub_02026968  [arm]  addr=0x02026968 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026968:
    .arm
    ldr      r1, [pc, #0x58]          @ 02026968 58109fe5
    ldr      r3, [r1]                 @ 0202696C 003091e5
    ldr      r2, [r3, #0x90]          @ 02026970 902093e5
    ldr      r1, [r2, #0x10]          @ 02026974 101092e5
    cmp      r1, #0                   @ 02026978 000051e3
    moveq    r2, #0                   @ 0202697C 0020a003
    addne    r2, r2, r1               @ 02026980 01208210
    cmp      r2, #0                   @ 02026984 000052e3
    moveq    r0, #0                   @ 02026988 0000a003
    bxeq     lr                       @ 0202698C 1eff2f01
    cmp      r0, #0                   @ 02026990 000050e3
    movlt    r0, #0                   @ 02026994 0000a0b3
    bxlt     lr                       @ 02026998 1eff2fb1
    ldr      r1, [r2]                 @ 0202699C 001092e5
    cmp      r0, r1                   @ 020269A0 010050e1
    movhs    r0, #0                   @ 020269A4 0000a023
    bxhs     lr                       @ 020269A8 1eff2f21
    add      r0, r2, r0, lsl #2       @ 020269AC 000182e0
    ldr      r1, [r0, #4]             @ 020269B0 041090e5
    ldr      r0, [r3, #0x90]          @ 020269B4 900093e5
    cmp      r1, #0                   @ 020269B8 000051e3
    moveq    r0, #0                   @ 020269BC 0000a003
    addne    r0, r0, r1               @ 020269C0 01008010
    bx       lr                       @ 020269C4 1eff2fe1
    .word    0x02160A80          @ 020269C8

@ ======================================================================
@ sub_020269CC  [arm]  addr=0x020269CC size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020269CC:
    .arm
    ldr      r1, [pc, #0x58]          @ 020269CC 58109fe5
    ldr      r3, [r1]                 @ 020269D0 003091e5
    ldr      r2, [r3, #0x90]          @ 020269D4 902093e5
    ldr      r1, [r2, #0x14]          @ 020269D8 141092e5
    cmp      r1, #0                   @ 020269DC 000051e3
    moveq    r2, #0                   @ 020269E0 0020a003
    addne    r2, r2, r1               @ 020269E4 01208210
    cmp      r2, #0                   @ 020269E8 000052e3
    moveq    r0, #0                   @ 020269EC 0000a003
    bxeq     lr                       @ 020269F0 1eff2f01
    cmp      r0, #0                   @ 020269F4 000050e3
    movlt    r0, #0                   @ 020269F8 0000a0b3
    bxlt     lr                       @ 020269FC 1eff2fb1
    ldr      r1, [r2]                 @ 02026A00 001092e5
    cmp      r0, r1                   @ 02026A04 010050e1
    movhs    r0, #0                   @ 02026A08 0000a023
    bxhs     lr                       @ 02026A0C 1eff2f21
    add      r0, r2, r0, lsl #2       @ 02026A10 000182e0
    ldr      r1, [r0, #4]             @ 02026A14 041090e5
    ldr      r0, [r3, #0x90]          @ 02026A18 900093e5
    cmp      r1, #0                   @ 02026A1C 000051e3
    moveq    r0, #0                   @ 02026A20 0000a003
    addne    r0, r0, r1               @ 02026A24 01008010
    bx       lr                       @ 02026A28 1eff2fe1
    .word    0x02160A80          @ 02026A2C

@ ======================================================================
@ sub_02026A30  [arm]  addr=0x02026A30 size=0x64  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02026A30:
    .arm
    ldr      r1, [pc, #0x58]          @ 02026A30 58109fe5
    ldr      r3, [r1]                 @ 02026A34 003091e5
    ldr      r2, [r3, #0x90]          @ 02026A38 902093e5
    ldr      r1, [r2, #0x18]          @ 02026A3C 181092e5
    cmp      r1, #0                   @ 02026A40 000051e3
    moveq    r2, #0                   @ 02026A44 0020a003
    addne    r2, r2, r1               @ 02026A48 01208210
    cmp      r2, #0                   @ 02026A4C 000052e3
    moveq    r0, #0                   @ 02026A50 0000a003
    bxeq     lr                       @ 02026A54 1eff2f01
    cmp      r0, #0                   @ 02026A58 000050e3
    movlt    r0, #0                   @ 02026A5C 0000a0b3
    bxlt     lr                       @ 02026A60 1eff2fb1
    ldr      r1, [r2]                 @ 02026A64 001092e5
    cmp      r0, r1                   @ 02026A68 010050e1
    movhs    r0, #0                   @ 02026A6C 0000a023
    bxhs     lr                       @ 02026A70 1eff2f21
    add      r0, r2, r0, lsl #2       @ 02026A74 000182e0
    ldr      r1, [r0, #4]             @ 02026A78 041090e5
    ldr      r0, [r3, #0x90]          @ 02026A7C 900093e5
    cmp      r1, #0                   @ 02026A80 000051e3
    moveq    r0, #0                   @ 02026A84 0000a003
    addne    r0, r0, r1               @ 02026A88 01008010
    bx       lr                       @ 02026A8C 1eff2fe1
    .word    0x02160A80          @ 02026A90

@ ======================================================================
@ sub_02026A94  [arm]  addr=0x02026A94 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026A94:
    .arm
    ldr      r1, [pc, #0x1c]          @ 02026A94 1c109fe5
    ldr      r1, [r1]                 @ 02026A98 001091e5
    ldr      r2, [r1, #0x88]          @ 02026A9C 882091e5
    ldr      r1, [r2, #8]             @ 02026AA0 081092e5
    cmp      r0, r1                   @ 02026AA4 010050e1
    movhs    r0, #0                   @ 02026AA8 0000a023
    addlo    r0, r2, r0, lsl #4       @ 02026AAC 00028230
    ldrlo    r0, [r0, #0x10]          @ 02026AB0 10009035
    bx       lr                       @ 02026AB4 1eff2fe1
    .word    0x02160A80          @ 02026AB8

@ ======================================================================
@ sub_02026ABC  [arm]  addr=0x02026ABC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026B78
@   - Called from 3 known site(s)
@ ======================================================================
sub_02026ABC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02026ABC f84f2de9
    ldr      r4, [pc, #0xb8]          @ 02026AC0 b8409fe5
    mov      sb, r2                   @ 02026AC4 0290a0e1
    ldr      r7, [r4]                 @ 02026AC8 007094e5
    mov      sl, r1                   @ 02026ACC 01a0a0e1
    ldr      r2, [r7, #0x88]          @ 02026AD0 882097e5
    mov      r8, r3                   @ 02026AD4 0380a0e1
    ldr      r1, [r2, #8]             @ 02026AD8 081092e5
    cmp      r0, r1                   @ 02026ADC 010050e1
    mvnhs    r0, #0                   @ 02026AE0 0000e023
    pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02026AE4 f88fbd28
    ldr      r5, [r7, #0x94]          @ 02026AE8 945097e5
    add      r1, r2, #0xc             @ 02026AEC 0c1082e2
    cmp      r5, #0                   @ 02026AF0 000055e3
    moveq    r5, sb                   @ 02026AF4 0950a001
    add      fp, r1, r0, lsl #4       @ 02026AF8 00b281e0
    cmp      sb, #0                   @ 02026AFC 000059e3
    mov      r4, #0                   @ 02026B00 0040a0e3
    ble      sub_02026B78             @ 02026B04 1b0000da

@ ======================================================================
@ sub_02026B08  [arm]  addr=0x02026B08 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200B584, sub_0200B5B0, sub_02026B08
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026B08:
    .arm
    ldr      r0, [fp, #4]             @ 02026B08 04009be5
    sub      r6, sb, r4               @ 02026B0C 046049e0
    cmp      r6, r5                   @ 02026B10 050056e1
    movgt    r6, r5                   @ 02026B14 0560a0c1
    sub      r0, r0, r8               @ 02026B18 080040e0
    cmp      r6, r0                   @ 02026B1C 000056e1
    movhi    r6, r0                   @ 02026B20 0060a081
    cmp      r6, #0                   @ 02026B24 000056e3
    beq      sub_02026B78             @ 02026B28 1200000a
    ldr      r1, [fp]                 @ 02026B2C 00109be5
    mov      r2, #0                   @ 02026B30 0020a0e3
    add      r0, r7, #0x34            @ 02026B34 340087e2
    add      r1, r1, r8               @ 02026B38 081081e0
    bl       sub_0200B584             @ 02026B3C 9092ffeb
    cmp      r0, #0                   @ 02026B40 000050e3
    mvneq    r0, #0                   @ 02026B44 0000e003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02026B48 f88fbd08
    mov      r1, sl                   @ 02026B4C 0a10a0e1
    mov      r2, r6                   @ 02026B50 0620a0e1
    add      r0, r7, #0x34            @ 02026B54 340087e2
    bl       sub_0200B5B0             @ 02026B58 9492ffeb
    cmp      r0, #0                   @ 02026B5C 000050e3
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02026B60 f88fbdb8
    add      r4, r4, r0               @ 02026B64 004084e0
    cmp      r4, sb                   @ 02026B68 090054e1
    add      r8, r8, r0               @ 02026B6C 008088e0
    add      sl, sl, r0               @ 02026B70 00a08ae0
    blt      sub_02026B08             @ 02026B74 e3ffffba

@ ======================================================================
@ sub_02026B78  [arm]  addr=0x02026B78 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026B78:
    .arm
    mov      r0, r4                   @ 02026B78 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02026B7C f88fbde8
    .word    0x02160A80          @ 02026B80

@ ======================================================================
@ sub_02026B84  [arm]  addr=0x02026B84 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_02026B84:
    .arm
    ldr      r1, [pc, #0x1c]          @ 02026B84 1c109fe5
    ldr      r1, [r1]                 @ 02026B88 001091e5
    ldr      r2, [r1, #0x88]          @ 02026B8C 882091e5
    ldr      r1, [r2, #8]             @ 02026B90 081092e5
    cmp      r0, r1                   @ 02026B94 010050e1
    movhs    r0, #0                   @ 02026B98 0000a023
    addlo    r0, r2, r0, lsl #4       @ 02026B9C 00028230
    ldrlo    r0, [r0, #0x14]          @ 02026BA0 14009035
    bx       lr                       @ 02026BA4 1eff2fe1
    .word    0x02160A80          @ 02026BA8

@ ======================================================================
@ sub_02026BAC  [arm]  addr=0x02026BAC size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_02026BAC:
    .arm
    ldr      r2, [pc, #0x10]          @ 02026BAC 10209fe5
    ldr      r2, [r2]                 @ 02026BB0 002092e5
    ldr      r2, [r2, #0x88]          @ 02026BB4 882092e5
    add      r0, r2, r0, lsl #4       @ 02026BB8 000282e0
    str      r1, [r0, #0x14]          @ 02026BBC 141080e5
    bx       lr                       @ 02026BC0 1eff2fe1
    .word    0x02160A80          @ 02026BC4
    .word    0xE3A00000          @ 02026BC8
    .word    0xE5820090          @ 02026BCC
    .word    0xE12FFF1E          @ 02026BD0
    .word    0xE3A00000          @ 02026BD4
    .word    0xE5820088          @ 02026BD8
    .word    0xE12FFF1E          @ 02026BDC
    .word    0xE3A00000          @ 02026BE0
    .word    0xE582008C          @ 02026BE4
    .word    0xE12FFF1E          @ 02026BE8

@ ======================================================================
@ sub_02026BEC  [arm]  addr=0x02026BEC size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202889C, sub_02026EC8, thunk_020288D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02026BEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02026BEC 38402de9
    add      r2, r0, #3               @ 02026BF0 032080e2
    add      r0, r0, r1               @ 02026BF4 010080e0
    bic      r5, r2, #3               @ 02026BF8 0350c2e3
    cmp      r5, r0                   @ 02026BFC 000055e1
    movhi    r0, #0                   @ 02026C00 0000a083
    pophi    {r3, r4, r5, pc}         @ 02026C04 3880bd88
    sub      r1, r0, r5               @ 02026C08 051040e0
    cmp      r1, #0x10                @ 02026C0C 100051e3
    movlo    r0, #0                   @ 02026C10 0000a033
    poplo    {r3, r4, r5, pc}         @ 02026C14 3880bd38
    add      r0, r5, #0x10            @ 02026C18 100085e2
    sub      r1, r1, #0x10            @ 02026C1C 101041e2
    mov      r2, #0                   @ 02026C20 0020a0e3
    bl       sub_0202889C             @ 02026C24 1c0700eb
    movs     r4, r0                   @ 02026C28 0040b0e1
    moveq    r0, #0                   @ 02026C2C 0000a003
    popeq    {r3, r4, r5, pc}         @ 02026C30 3880bd08
    mov      r0, r5                   @ 02026C34 0500a0e1
    mov      r1, r4                   @ 02026C38 0410a0e1
    bl       sub_02026EC8             @ 02026C3C a10000eb
    cmp      r0, #0                   @ 02026C40 000050e3
    movne    r0, r5                   @ 02026C44 0500a011
    popne    {r3, r4, r5, pc}         @ 02026C48 3880bd18
    mov      r0, r4                   @ 02026C4C 0400a0e1
    bl       thunk_020288D4           @ 02026C50 1f0700eb
    mov      r0, #0                   @ 02026C54 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02026C58 3880bde8

@ ======================================================================
@ sub_02026C5C  [arm]  addr=0x02026C5C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026C74, thunk_020288D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026C5C:
    .arm
    push     {r4, lr}                 @ 02026C5C 10402de9
    mov      r4, r0                   @ 02026C60 0040a0e1
    bl       sub_02026C74             @ 02026C64 020000eb
    ldr      r0, [r4]                 @ 02026C68 000094e5
    bl       thunk_020288D4           @ 02026C6C 180700eb
    pop      {r4, pc}                 @ 02026C70 1080bde8

@ ======================================================================
@ sub_02026C74  [arm]  addr=0x02026C74 size=0xBC  category=unknown
@   - Contains a loop
@   - Calls: sub_02028058, sub_02027FE0, sub_02028914, ipc_02026F38, sub_02026EFC
@   - Called from 4 known site(s)
@ ======================================================================
sub_02026C74:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02026C74 f0472de9
    mov      r8, r0                   @ 02026C78 0080a0e1
    mov      r6, #0                   @ 02026C7C 0060a0e3
    mov      r1, r6                   @ 02026C80 0610a0e1
    add      r0, r8, #4               @ 02026C84 040088e2
    bl       sub_02028058             @ 02026C88 f20400eb
    movs     r5, r0                   @ 02026C8C 0050b0e1
    beq      loc_02026D0C             @ 02026C90 1d00000a
    mov      sl, #1                   @ 02026C94 01a0a0e3
    mov      sb, r6                   @ 02026C98 0690a0e1
    mov      r4, r6                   @ 02026C9C 0640a0e1
loc_02026CA0:
    mov      r0, r5                   @ 02026CA0 0500a0e1
    mov      r1, r4                   @ 02026CA4 0410a0e1
    bl       sub_02028058             @ 02026CA8 ea0400eb
    movs     r7, r0                   @ 02026CAC 0070b0e1
    beq      loc_02026CEC             @ 02026CB0 0d00000a
loc_02026CB4:
    ldr      ip, [r7, #0xc]           @ 02026CB4 0cc097e5
    cmp      ip, #0                   @ 02026CB8 00005ce3
    beq      loc_02026CD8             @ 02026CBC 0500000a
    ldr      r1, [r7, #8]             @ 02026CC0 081097e5
    ldr      r2, [r7, #0x10]          @ 02026CC4 102097e5
    ldr      r3, [r7, #0x14]          @ 02026CC8 143097e5
    add      r0, r7, #0x20            @ 02026CCC 200087e2
    blx      ip                       @ 02026CD0 3cff2fe1
    mov      r6, sl                   @ 02026CD4 0a60a0e1
loc_02026CD8:
    mov      r0, r5                   @ 02026CD8 0500a0e1
    mov      r1, r7                   @ 02026CDC 0710a0e1
    bl       sub_02028058             @ 02026CE0 dc0400eb
    movs     r7, r0                   @ 02026CE4 0070b0e1
    bne      loc_02026CB4             @ 02026CE8 f1ffff1a
loc_02026CEC:
    mov      r1, r5                   @ 02026CEC 0510a0e1
    add      r0, r8, #4               @ 02026CF0 040088e2
    bl       sub_02027FE0             @ 02026CF4 b90400eb
    mov      r1, sb                   @ 02026CF8 0910a0e1
    add      r0, r8, #4               @ 02026CFC 040088e2
    bl       sub_02028058             @ 02026D00 d40400eb
    movs     r5, r0                   @ 02026D04 0050b0e1
    bne      loc_02026CA0             @ 02026D08 e4ffff1a
loc_02026D0C:
    ldr      r0, [r8]                 @ 02026D0C 000098e5
    mov      r1, #3                   @ 02026D10 0310a0e3
    bl       sub_02028914             @ 02026D14 fe0600eb
    cmp      r6, #0                   @ 02026D18 000056e3
    beq      loc_02026D24             @ 02026D1C 0000000a
    bl       ipc_02026F38             @ 02026D20 840000eb
loc_02026D24:
    mov      r0, r8                   @ 02026D24 0800a0e1
    bl       sub_02026EFC             @ 02026D28 730000eb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02026D2C f087bde8

@ ======================================================================
@ sub_02026D30  [arm]  addr=0x02026D30 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020288E0, sub_02028058, sub_02027ED8
@   - Called from 5 known site(s)
@ ======================================================================
sub_02026D30:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02026D30 f0412de9
    mov      r7, r1                   @ 02026D34 0170a0e1
    mov      r8, r0                   @ 02026D38 0080a0e1
    add      r0, r7, #0x1f            @ 02026D3C 1f0087e2
    bic      r1, r0, #0x1f            @ 02026D40 1f10c0e3
    mov      r6, r2                   @ 02026D44 0260a0e1
    ldr      r0, [r8]                 @ 02026D48 000098e5
    add      r1, r1, #0x20            @ 02026D4C 201081e2
    mov      r2, #0x20                @ 02026D50 2020a0e3
    mov      r5, r3                   @ 02026D54 0350a0e1
    bl       sub_020288E0             @ 02026D58 e00600eb
    movs     r4, r0                   @ 02026D5C 0040b0e1
    moveq    r0, #0                   @ 02026D60 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02026D64 f081bd08
    add      r0, r8, #4               @ 02026D68 040088e2
    mov      r1, #0                   @ 02026D6C 0010a0e3
    bl       sub_02028058             @ 02026D70 b80400eb
    str      r7, [r4, #8]             @ 02026D74 087084e5
    str      r6, [r4, #0xc]           @ 02026D78 0c6084e5
    ldr      r2, [sp, #0x18]          @ 02026D7C 18209de5
    str      r5, [r4, #0x10]          @ 02026D80 105084e5
    mov      r1, r4                   @ 02026D84 0410a0e1
    str      r2, [r4, #0x14]          @ 02026D88 142084e5
    bl       sub_02027ED8             @ 02026D8C 510400eb
    add      r0, r4, #0x20            @ 02026D90 200084e2
    pop      {r4, r5, r6, r7, r8, pc} @ 02026D94 f081bde8

@ ======================================================================
@ sub_02026D98  [arm]  addr=0x02026D98 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02028940, sub_02026EFC, memcpy_02028990
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026D98:
    .arm
    push     {r4, lr}                 @ 02026D98 10402de9
    mov      r4, r0                   @ 02026D9C 0040a0e1
    ldrh     r1, [r4, #0xc]           @ 02026DA0 bc10d4e1
    ldr      r0, [r4]                 @ 02026DA4 000094e5
    bl       sub_02028940             @ 02026DA8 e40600eb
    cmp      r0, #0                   @ 02026DAC 000050e3
    mvneq    r0, #0                   @ 02026DB0 0000e003
    popeq    {r4, pc}                 @ 02026DB4 1080bd08
    mov      r0, r4                   @ 02026DB8 0400a0e1
    bl       sub_02026EFC             @ 02026DBC 4e0000eb
    cmp      r0, #0                   @ 02026DC0 000050e3
    ldrhne   r0, [r4, #0xc]           @ 02026DC4 bc00d411
    subne    r0, r0, #1               @ 02026DC8 01004012
    popne    {r4, pc}                 @ 02026DCC 1080bd18
    ldr      r0, [r4]                 @ 02026DD0 000094e5
    mov      r1, #0                   @ 02026DD4 0010a0e3
    bl       memcpy_02028990          @ 02026DD8 ec0600eb
    mvn      r0, #0                   @ 02026DDC 0000e0e3
    pop      {r4, pc}                 @ 02026DE0 1080bde8

@ ======================================================================
@ sub_02026DE4  [arm]  addr=0x02026DE4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02026C74
@   - Called from 3 known site(s)
@ ======================================================================
sub_02026DE4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02026DE4 f0472de9
    mov      r8, #0                   @ 02026DE8 0080a0e3
    movs     sb, r1                   @ 02026DEC 0190b0e1
    mov      sl, r0                   @ 02026DF0 00a0a0e1
    mov      r7, r8                   @ 02026DF4 0870a0e1
    bne      loc_02026E04             @ 02026DF8 0100001a
    bl       sub_02026C74             @ 02026DFC 9cffffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02026E00 f087bde8
loc_02026E04:
    ldrh     r0, [sl, #0xc]           @ 02026E04 bc00dae1
    cmp      sb, r0                   @ 02026E08 000059e1
    bge      loc_02026E88             @ 02026E0C 1d0000aa
    mov      r4, #1                   @ 02026E10 0140a0e3
    mov      r5, r8                   @ 02026E14 0850a0e1

@ ======================================================================
@ sub_02026E18  [arm]  addr=0x02026E18 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: sub_02028058, sub_02027FE0, sub_02026E18, memcpy_02028990, ipc_02026F38, sub_02028940, sub_02026EFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026E18:
    .arm
    mov      r1, r5                   @ 02026E18 0510a0e1
    add      r0, sl, #4               @ 02026E1C 04008ae2
    bl       sub_02028058             @ 02026E20 8c0400eb
    mov      r1, r8                   @ 02026E24 0810a0e1
    mov      r6, r0                   @ 02026E28 0060a0e1
    bl       sub_02028058             @ 02026E2C 890400eb
    movs     r8, r0                   @ 02026E30 0080b0e1
    beq      loc_02026E70             @ 02026E34 0d00000a
loc_02026E38:
    ldr      ip, [r8, #0xc]           @ 02026E38 0cc098e5
    cmp      ip, #0                   @ 02026E3C 00005ce3
    beq      loc_02026E5C             @ 02026E40 0500000a
    ldr      r1, [r8, #8]             @ 02026E44 081098e5
    ldr      r2, [r8, #0x10]          @ 02026E48 102098e5
    ldr      r3, [r8, #0x14]          @ 02026E4C 143098e5
    add      r0, r8, #0x20            @ 02026E50 200088e2
    blx      ip                       @ 02026E54 3cff2fe1
    mov      r7, r4                   @ 02026E58 0470a0e1
loc_02026E5C:
    mov      r0, r6                   @ 02026E5C 0600a0e1
    mov      r1, r8                   @ 02026E60 0810a0e1
    bl       sub_02028058             @ 02026E64 7b0400eb
    movs     r8, r0                   @ 02026E68 0080b0e1
    bne      loc_02026E38             @ 02026E6C f1ffff1a
loc_02026E70:
    mov      r1, r6                   @ 02026E70 0610a0e1
    add      r0, sl, #4               @ 02026E74 04008ae2
    bl       sub_02027FE0             @ 02026E78 580400eb
    ldrh     r0, [sl, #0xc]           @ 02026E7C bc00dae1
    cmp      sb, r0                   @ 02026E80 000059e1
    blt      sub_02026E18             @ 02026E84 e3ffffba
loc_02026E88:
    ldr      r0, [sl]                 @ 02026E88 00009ae5
    mov      r1, sb                   @ 02026E8C 0910a0e1
    bl       memcpy_02028990          @ 02026E90 be0600eb
    cmp      r7, #0                   @ 02026E94 000057e3
    beq      loc_02026EA0             @ 02026E98 0000000a
    bl       ipc_02026F38             @ 02026E9C 250000eb
loc_02026EA0:
    ldrh     r1, [sl, #0xc]           @ 02026EA0 bc10dae1
    ldr      r0, [sl]                 @ 02026EA4 00009ae5
    bl       sub_02028940             @ 02026EA8 a40600eb
    mov      r0, sl                   @ 02026EAC 0a00a0e1
    bl       sub_02026EFC             @ 02026EB0 110000eb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02026EB4 f087bde8

@ ======================================================================
@ thunk_02026EB8  [arm]  addr=0x02026EB8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02026EB8:
    .arm
    ldr      ip, [pc, #4]             @ 02026EB8 04c09fe5 | func pointer
    mov      r1, #0                   @ 02026EBC 0010a0e3
    bx       ip                       @ 02026EC0 1cff2fe1
    .word    0x02027E94          @ 02026EC4 | func pointer -> sub_02027E94

@ ======================================================================
@ sub_02026EC8  [arm]  addr=0x02026EC8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02027E94, sub_02026EFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02026EC8:
    .arm
    push     {r3, r4, r5, lr}         @ 02026EC8 38402de9
    mov      r5, r0                   @ 02026ECC 0050a0e1
    mov      r4, r1                   @ 02026ED0 0140a0e1
    add      r0, r5, #4               @ 02026ED4 040085e2
    mov      r1, #0xc                 @ 02026ED8 0c10a0e3
    bl       sub_02027E94             @ 02026EDC ec0300eb
    mov      r0, r5                   @ 02026EE0 0500a0e1
    str      r4, [r5]                 @ 02026EE4 004085e5
    bl       sub_02026EFC             @ 02026EE8 030000eb
    cmp      r0, #0                   @ 02026EEC 000050e3
    movne    r0, #1                   @ 02026EF0 0100a013
    moveq    r0, #0                   @ 02026EF4 0000a003
    pop      {r3, r4, r5, pc}         @ 02026EF8 3880bde8

@ ======================================================================
@ sub_02026EFC  [arm]  addr=0x02026EFC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020288E0, thunk_02026EB8, sub_02027ED8
@   - Called from 4 known site(s)
@ ======================================================================
sub_02026EFC:
    .arm
    push     {r3, r4, r5, lr}         @ 02026EFC 38402de9
    mov      r5, r0                   @ 02026F00 0050a0e1
    ldr      r0, [r5]                 @ 02026F04 000095e5
    mov      r1, #0x14                @ 02026F08 1410a0e3
    mov      r2, #4                   @ 02026F0C 0420a0e3
    bl       sub_020288E0             @ 02026F10 720600eb
    movs     r4, r0                   @ 02026F14 0040b0e1
    moveq    r0, #0                   @ 02026F18 0000a003
    popeq    {r3, r4, r5, pc}         @ 02026F1C 3880bd08
    bl       thunk_02026EB8           @ 02026F20 e4ffffeb
    mov      r1, r4                   @ 02026F24 0410a0e1
    add      r0, r5, #4               @ 02026F28 040085e2
    bl       sub_02027ED8             @ 02026F2C e90300eb
    mov      r0, #1                   @ 02026F30 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02026F34 3880bde8

@ ======================================================================
@ ipc_02026F38  [arm]  addr=0x02026F38 size=0x20  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020094D0, ipc_020092C8, sub_02009464
@   - Called from 2 known site(s)
@ ======================================================================
ipc_02026F38:
    .arm
    push     {r4, lr}                 @ 02026F38 10402de9
    bl       sub_020094D0             @ 02026F3C 6389ffeb
    mov      r4, r0                   @ 02026F40 0040a0e1
    mov      r0, #1                   @ 02026F44 0100a0e3
    bl       ipc_020092C8             @ 02026F48 de88ffeb
    mov      r0, r4                   @ 02026F4C 0400a0e1
    bl       sub_02009464             @ 02026F50 4389ffeb
    pop      {r4, pc}                 @ 02026F54 1080bde8

