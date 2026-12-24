@ FILE 043_wifi_net_0206D8BC.s  addr=0x0206D8BC-0x02076F64  category=wifi_net
@ Mostly: Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_net_0206D8BC  [arm]  addr=0x0206D8BC size=0x50  category=wifi_net
@   - References strings: "dwc_eval"
@   - Calls: thunk_0206ED94, thunk_020311F8, sub_02030270, sub_02031218
@   - Called from 2 known site(s)
@ ======================================================================
wifi_net_0206D8BC:
    .arm
    cmn      r7, #0x80000001          @ 0206D8BC 060177e3
    addlt    r7, r7, #1               @ 0206D8C0 017087b2
    bl       thunk_0206ED94           @ 0206D8C4 320500eb
    ldr      r0, [r0, #0x5e0]         @ 0206D8C8 e00590e5
    mov      r1, sb                   @ 0206D8CC 0910a0e1
    bl       thunk_020311F8           @ 0206D8D0 480effeb
    ldr      r4, [pc, #0x2c]          @ 0206D8D4 2c409fe5 | string "dwc_eval"
    mov      r2, r7                   @ 0206D8D8 0720a0e1
    mov      r1, r4                   @ 0206D8DC 0410a0e1
    bl       sub_02030270             @ 0206D8E0 620affeb
    bl       thunk_0206ED94           @ 0206D8E4 2a0500eb
    mov      r1, #0                   @ 0206D8E8 0010a0e3
    ldr      r0, [r0, #0x5e0]         @ 0206D8EC e00590e5
    mov      r2, r4                   @ 0206D8F0 0420a0e1
    mov      r3, r1                   @ 0206D8F4 0130a0e1
    bl       sub_02031218             @ 0206D8F8 460effeb
    add      sp, sp, #0x18            @ 0206D8FC 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206D900 f88fbde8
    .word    0x0211C3F0          @ 0206D904
    .word    0x021515E0          @ 0206D908 | ptr to string "dwc_eval"

@ ======================================================================
@ sub_0206D90C  [arm]  addr=0x0206D90C size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206DA28, sub_0206EE94, sub_0204C2CC, thunk_0206ED94
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206D90C:
    .arm
    push     {r4, lr}                 @ 0206D90C 10402de9
    mov      r4, r1                   @ 0206D910 0140a0e1
    cmp      r0, #0x32                @ 0206D914 320050e3
    bgt      loc_0206D940             @ 0206D918 080000ca
    bge      loc_0206D994             @ 0206D91C 1c0000aa
    cmp      r0, #0xa                 @ 0206D920 0a0050e3
    bgt      sub_0206DA28             @ 0206D924 3f0000ca
    cmp      r0, #8                   @ 0206D928 080050e3
    blt      sub_0206DA28             @ 0206D92C 3d0000ba
    beq      loc_0206D968             @ 0206D930 0c00000a
    cmp      r0, #0xa                 @ 0206D934 0a0050e3
    beq      loc_0206D980             @ 0206D938 1000000a
    b        sub_0206DA28             @ 0206D93C 390000ea
loc_0206D940:
    sub      r1, r0, #0x33            @ 0206D940 331040e2
    cmp      r1, #5                   @ 0206D944 050051e3
    addls    pc, pc, r1, lsl #2       @ 0206D948 01f18f90
    b        sub_0206DA28             @ 0206D94C 350000ea
    .word    0xEA000014          @ 0206D950
    .word    0xEA000018          @ 0206D954
    .word    0xEA00001B          @ 0206D958
    .word    0xEA00001E          @ 0206D95C
    .word    0xEA000026          @ 0206D960
    .word    0xEA00002A          @ 0206D964
loc_0206D968:
    bl       sub_0206EE94             @ 0206D968 490500eb
    subs     r1, r0, #1               @ 0206D96C 011050e2
    movmi    r1, #0                   @ 0206D970 0010a043
    mov      r0, r4                   @ 0206D974 0400a0e1
    bl       sub_0204C2CC             @ 0206D978 537affeb
    pop      {r4, pc}                 @ 0206D97C 1080bde8
loc_0206D980:
    bl       thunk_0206ED94           @ 0206D980 030500eb
    ldrb     r1, [r0, #0x17]          @ 0206D984 1710d0e5
    mov      r0, r4                   @ 0206D988 0400a0e1
    bl       sub_0204C2CC             @ 0206D98C 4e7affeb
    pop      {r4, pc}                 @ 0206D990 1080bde8
loc_0206D994:
    bl       thunk_0206ED94           @ 0206D994 fe0400eb
    ldr      r1, [r0, #0x678]         @ 0206D998 781690e5
    mov      r0, r4                   @ 0206D99C 0400a0e1
    bl       sub_0204C2CC             @ 0206D9A0 497affeb
    pop      {r4, pc}                 @ 0206D9A4 1080bde8
    .word    0xEB0004F9          @ 0206D9A8
    .word    0xE5D01015          @ 0206D9AC
    .word    0xE1A00004          @ 0206D9B0
    .word    0xEBFF7A44          @ 0206D9B4
    .word    0xE8BD8010          @ 0206D9B8
    .word    0xE1A00004          @ 0206D9BC
    .word    0xE3A0105A          @ 0206D9C0
    .word    0xEBFF7A40          @ 0206D9C4
    .word    0xE8BD8010          @ 0206D9C8
    .word    0xE1A00004          @ 0206D9CC
    .word    0xE3A01001          @ 0206D9D0
    .word    0xEBFF7A3C          @ 0206D9D4
    .word    0xE8BD8010          @ 0206D9D8
    .word    0xEB00050B          @ 0206D9DC
    .word    0xE3500002          @ 0206D9E0
    .word    0x13A01000          @ 0206D9E4
    .word    0x1A000001          @ 0206D9E8
    .word    0xEB0004E8          @ 0206D9EC
    .word    0xE5901790          @ 0206D9F0
    .word    0xE1A00004          @ 0206D9F4
    .word    0xEBFF7A33          @ 0206D9F8
    .word    0xE8BD8010          @ 0206D9FC
    .word    0xEB0004E3          @ 0206DA00
    .word    0xE5D01016          @ 0206DA04
    .word    0xE1A00004          @ 0206DA08
    .word    0xEBFF7A2E          @ 0206DA0C
    .word    0xE8BD8010          @ 0206DA10
    .word    0xEB0004DE          @ 0206DA14
    .word    0xE5901028          @ 0206DA18
    .word    0xE1A00004          @ 0206DA1C
    .word    0xEBFF7A29          @ 0206DA20
    .word    0xE8BD8010          @ 0206DA24

@ ======================================================================
@ sub_0206DA28  [arm]  addr=0x0206DA28 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204C304, sub_0204C2CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206DA28:
    .arm
    subs     r1, r0, #0x64            @ 0206DA28 641050e2
    popmi    {r4, pc}                 @ 0206DA2C 1080bd48
    cmp      r1, #0x9a                @ 0206DA30 9a0051e3
    popge    {r4, pc}                 @ 0206DA34 1080bda8
    mov      r0, #0xc                 @ 0206DA38 0c00a0e3
    mul      r2, r1, r0               @ 0206DA3C 910002e0
    ldr      r0, [pc, #0x44]          @ 0206DA40 44009fe5
    ldrb     r0, [r0, r2]             @ 0206DA44 0200d0e7
    cmp      r0, #0                   @ 0206DA48 000050e3
    popeq    {r4, pc}                 @ 0206DA4C 1080bd08
    ldr      r0, [pc, #0x38]          @ 0206DA50 38009fe5
    ldrb     r0, [r0, r2]             @ 0206DA54 0200d0e7
    cmp      r0, #0                   @ 0206DA58 000050e3
    beq      loc_0206DA74             @ 0206DA5C 0400000a
    ldr      r1, [pc, #0x2c]          @ 0206DA60 2c109fe5
    mov      r0, r4                   @ 0206DA64 0400a0e1
    ldr      r1, [r1, r2]             @ 0206DA68 021091e7
    bl       sub_0204C304             @ 0206DA6C 247affeb
    pop      {r4, pc}                 @ 0206DA70 1080bde8
loc_0206DA74:
    ldr      r1, [pc, #0x18]          @ 0206DA74 18109fe5
    mov      r0, r4                   @ 0206DA78 0400a0e1
    ldr      r1, [r1, r2]             @ 0206DA7C 021091e7
    ldr      r1, [r1]                 @ 0206DA80 001091e5
    bl       sub_0204C2CC             @ 0206DA84 107affeb
    pop      {r4, pc}                 @ 0206DA88 1080bde8
    .word    0x02169130          @ 0206DA8C
    .word    0x02169131          @ 0206DA90
    .word    0x02169138          @ 0206DA94
    .word    0xE12FFF1E          @ 0206DA98
    .word    0xE12FFF1E          @ 0206DA9C

@ ======================================================================
@ sub_0206DAA0  [arm]  addr=0x0206DAA0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204C290
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206DAA0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206DAA0 f8402de9
    mov      r7, r1                   @ 0206DAA4 0170a0e1
    cmp      r0, #0                   @ 0206DAA8 000050e3
    beq      loc_0206DAB8             @ 0206DAAC 0100000a
    cmp      r0, #1                   @ 0206DAB0 010050e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206DAB4 f880bde8
loc_0206DAB8:
    mov      r0, r7                   @ 0206DAB8 0700a0e1
    mov      r1, #8                   @ 0206DABC 0810a0e3
    bl       sub_0204C290             @ 0206DAC0 f279ffeb
    mov      r0, r7                   @ 0206DAC4 0700a0e1
    mov      r1, #0xa                 @ 0206DAC8 0a10a0e3
    bl       sub_0204C290             @ 0206DACC ef79ffeb
    mov      r0, r7                   @ 0206DAD0 0700a0e1
    mov      r1, #0x32                @ 0206DAD4 3210a0e3
    bl       sub_0204C290             @ 0206DAD8 ec79ffeb
    mov      r0, r7                   @ 0206DADC 0700a0e1
    mov      r1, #0x33                @ 0206DAE0 3310a0e3
    bl       sub_0204C290             @ 0206DAE4 e979ffeb
    mov      r0, r7                   @ 0206DAE8 0700a0e1
    mov      r1, #0x34                @ 0206DAEC 3410a0e3
    bl       sub_0204C290             @ 0206DAF0 e679ffeb
    mov      r0, r7                   @ 0206DAF4 0700a0e1
    mov      r1, #0x35                @ 0206DAF8 3510a0e3
    bl       sub_0204C290             @ 0206DAFC e379ffeb
    mov      r0, r7                   @ 0206DB00 0700a0e1
    mov      r1, #0x36                @ 0206DB04 3610a0e3
    bl       sub_0204C290             @ 0206DB08 e079ffeb
    mov      r0, r7                   @ 0206DB0C 0700a0e1
    mov      r1, #0x37                @ 0206DB10 3710a0e3
    bl       sub_0204C290             @ 0206DB14 dd79ffeb
    mov      r0, r7                   @ 0206DB18 0700a0e1
    mov      r1, #0x38                @ 0206DB1C 3810a0e3
    bl       sub_0204C290             @ 0206DB20 da79ffeb
    ldr      r5, [pc, #0x2c]          @ 0206DB24 2c509fe5
    mov      r6, #0                   @ 0206DB28 0060a0e3
    mov      r4, #0xc                 @ 0206DB2C 0c40a0e3

@ ======================================================================
@ sub_0206DB30  [arm]  addr=0x0206DB30 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204C290, sub_0206DB30
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206DB30:
    .arm
    mul      r0, r6, r4               @ 0206DB30 960400e0
    ldrb     r1, [r5, r0]             @ 0206DB34 0010d5e7
    cmp      r1, #0                   @ 0206DB38 000051e3
    beq      loc_0206DB48             @ 0206DB3C 0100000a
    mov      r0, r7                   @ 0206DB40 0700a0e1
    bl       sub_0204C290             @ 0206DB44 d179ffeb
loc_0206DB48:
    add      r6, r6, #1               @ 0206DB48 016086e2
    cmp      r6, #0x9a                @ 0206DB4C 9a0056e3
    blt      sub_0206DB30             @ 0206DB50 f6ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0206DB54 f880bde8
    .word    0x02169130          @ 0206DB58
    .word    0xE3A00000          @ 0206DB5C
    .word    0xE12FFF1E          @ 0206DB60
    .word    0xE59FC000          @ 0206DB64
    .word    0xE12FFF1C          @ 0206DB68
    .word    0x0206CC9C          @ 0206DB6C | func pointer -> sub_0206CC9C

@ ======================================================================
@ sub_0206DB70  [arm]  addr=0x0206DB70 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206DB70:
    .arm
    push     {r3, r4, r5, lr}         @ 0206DB70 38402de9
    mov      r5, r0                   @ 0206DB74 0050a0e1
    mov      r4, r1                   @ 0206DB78 0140a0e1
    bl       thunk_0206ED94           @ 0206DB7C 840400eb
    str      r5, [r0, #0x5d8]         @ 0206DB80 d85580e5
    bl       thunk_0206ED94           @ 0206DB84 820400eb
    .thumb
loc_0206DB88:
    lsrs     r5, r0, #0x10            @ 0206DB88 050c
    b        loc_0206E08E             @ 0206DB8A 80e2
    .word    0xE1C04DB4          @ 0206DB8C
    .word    0xE8BD8038          @ 0206DB90

@ ======================================================================
@ sub_0206DB94  [arm]  addr=0x0206DB94 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064808, thunk_0206ED94, sub_0206F7B4, timer_0206EDA4, sub_02068AAC, sub_0206CD64
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206DB94:
    .arm
    push     {r4, lr}                 @ 0206DB94 10402de9
    mov      r4, r0                   @ 0206DB98 0040a0e1
    bl       sub_02064808             @ 0206DB9C 19dbffeb
    cmp      r0, #0                   @ 0206DBA0 000050e3
    bne      loc_0206DBB8             @ 0206DBA4 0300001a
    bl       thunk_0206ED94           @ 0206DBA8 790400eb
    ldr      r0, [r0, #0x57c]         @ 0206DBAC 7c0590e5
    cmp      r0, #0                   @ 0206DBB0 000050e3
    popne    {r4, pc}                 @ 0206DBB4 1080bd18
loc_0206DBB8:
    bl       thunk_0206ED94           @ 0206DBB8 750400eb
    ldr      r0, [r0, #0x61c]         @ 0206DBBC 1c0690e5
    cmp      r0, #1                   @ 0206DBC0 010050e3
    bne      loc_0206DBE0             @ 0206DBC4 0500001a
    bl       sub_0206F7B4             @ 0206DBC8 f90600eb
    cmp      r0, #0                   @ 0206DBCC 000050e3
    popeq    {r4, pc}                 @ 0206DBD0 1080bd08
    mov      r0, #5                   @ 0206DBD4 0500a0e3
    bl       timer_0206EDA4           @ 0206DBD8 710400eb
    b        loc_0206DC00             @ 0206DBDC 070000ea
loc_0206DBE0:
    bl       thunk_0206ED94           @ 0206DBE0 6b0400eb
    ldr      r0, [r0, #0x61c]         @ 0206DBE4 1c0690e5
    cmp      r0, #5                   @ 0206DBE8 050050e3
    beq      loc_0206DC00             @ 0206DBEC 0300000a
    bl       thunk_0206ED94           @ 0206DBF0 670400eb
    ldr      r0, [r0, #0x61c]         @ 0206DBF4 1c0690e5
    cmp      r0, #0xe                 @ 0206DBF8 0e0050e3
    popne    {r4, pc}                 @ 0206DBFC 1080bd18
loc_0206DC00:
    bl       thunk_0206ED94           @ 0206DC00 630400eb
    ldr      r0, [r0, #0x5fc]         @ 0206DC04 fc0590e5
    cmp      r4, r0                   @ 0206DC08 000054e1
    bne      loc_0206DC24             @ 0206DC0C 0400001a
    bl       thunk_0206ED94           @ 0206DC10 5f0400eb
    ldrb     r1, [r0, #0x5f8]         @ 0206DC14 f815d0e5
    add      r1, r1, #1               @ 0206DC18 011081e2
    strb     r1, [r0, #0x5f8]         @ 0206DC1C f815c0e5
    b        loc_0206DC38             @ 0206DC20 040000ea
loc_0206DC24:
    bl       thunk_0206ED94           @ 0206DC24 5a0400eb
    mov      r1, #0                   @ 0206DC28 0010a0e3
    strb     r1, [r0, #0x5f8]         @ 0206DC2C f815c0e5
    bl       thunk_0206ED94           @ 0206DC30 570400eb
    str      r4, [r0, #0x5fc]         @ 0206DC34 fc4580e5
loc_0206DC38:
    bl       thunk_0206ED94           @ 0206DC38 550400eb
    mov      r2, #0                   @ 0206DC3C 0020a0e3
    str      r2, [r0, #0x600]         @ 0206DC40 002680e5
    str      r2, [r0, #0x604]         @ 0206DC44 042680e5
    bl       thunk_0206ED94           @ 0206DC48 510400eb
    add      r0, r0, #0x154           @ 0206DC4C 550f80e2
    add      r2, r0, #0x400           @ 0206DC50 012b80e2
    mov      r1, r4                   @ 0206DC54 0410a0e1
    mov      r0, #1                   @ 0206DC58 0100a0e3
    bl       sub_02068AAC             @ 0206DC5C 92ebffeb
    bl       sub_0206CD64             @ 0206DC60 3ffcffeb
    cmp      r0, #0                   @ 0206DC64 000050e3
    popne    {r4, pc}                 @ 0206DC68 1080bd18
    bl       thunk_0206ED94           @ 0206DC6C 480400eb
    mov      r1, #0xff                @ 0206DC70 ff10a0e3
    strb     r1, [r0, #0x6d8]         @ 0206DC74 d816c0e5
    pop      {r4, pc}                 @ 0206DC78 1080bde8

@ ======================================================================
@ sub_0206DC7C  [arm]  addr=0x0206DC7C size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064794, thunk_0206ED94, mi_cpu_copy8, sub_02069108
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206DC7C:
    .arm
    push     {r4, r5, lr}             @ 0206DC7C 30402de9
    sub      sp, sp, #0x9c            @ 0206DC80 9cd04de2
    mov      r4, r0                   @ 0206DC84 0040a0e1
    mov      r5, r1                   @ 0206DC88 0150a0e1
    bl       sub_02064794             @ 0206DC8C c0daffeb
    cmp      r0, #4                   @ 0206DC90 040050e3
    beq      loc_0206DCCC             @ 0206DC94 0c00000a
    bl       sub_02064794             @ 0206DC98 bddaffeb
    cmp      r0, #5                   @ 0206DC9C 050050e3
    addne    sp, sp, #0x9c            @ 0206DCA0 9cd08d12
    popne    {r4, r5, pc}             @ 0206DCA4 3080bd18
    bl       thunk_0206ED94           @ 0206DCA8 390400eb
    ldrb     r0, [r0, #0x14]          @ 0206DCAC 1400d0e5
    cmp      r0, #2                   @ 0206DCB0 020050e3
    beq      loc_0206DCCC             @ 0206DCB4 0400000a
    bl       thunk_0206ED94           @ 0206DCB8 350400eb
    ldrb     r0, [r0, #0x14]          @ 0206DCBC 1400d0e5
    cmp      r0, #3                   @ 0206DCC0 030050e3
    addne    sp, sp, #0x9c            @ 0206DCC4 9cd08d12
    popne    {r4, r5, pc}             @ 0206DCC8 3080bd18
loc_0206DCCC:
    add      r1, sp, #8               @ 0206DCCC 08108de2
    mov      r0, r4                   @ 0206DCD0 0400a0e1
    mov      r2, #0x14                @ 0206DCD4 1420a0e3
    bl       mi_cpu_copy8             @ 0206DCD8 0869feeb
    ldr      r0, [sp, #0xc]           @ 0206DCDC 0c009de5
    ldr      r1, [sp, #0x18]          @ 0206DCE0 18109de5
    cmp      r0, #0x5a                @ 0206DCE4 5a0050e3
    ldrbeq   r2, [sp, #0x11]          @ 0206DCE8 1120dd05
    str      r1, [sp, #0x18]          @ 0206DCEC 18108de5
    addeq    r0, r2, #0x14            @ 0206DCF0 14008202
    cmpeq    r5, r0                   @ 0206DCF4 00005501
    addne    sp, sp, #0x9c            @ 0206DCF8 9cd08d12
    popne    {r4, r5, pc}             @ 0206DCFC 3080bd18
    add      r5, sp, #0x1c            @ 0206DD00 1c508de2
    add      r0, r4, #0x14            @ 0206DD04 140084e2
    mov      r1, r5                   @ 0206DD08 0510a0e1
    bl       mi_cpu_copy8             @ 0206DD0C fb68feeb
    str      r5, [sp]                 @ 0206DD10 00508de5
    ldrb     r0, [sp, #0x11]          @ 0206DD14 1100dde5
    asr      r0, r0, #2               @ 0206DD18 4001a0e1
    str      r0, [sp, #4]             @ 0206DD1C 04008de5
    ldrb     r0, [sp, #0x10]          @ 0206DD20 1000dde5
    ldrh     r3, [sp, #0x12]          @ 0206DD24 b231dde1
    ldr      r1, [sp, #0x18]          @ 0206DD28 18109de5
    ldr      r2, [sp, #0x14]          @ 0206DD2C 14209de5
    bl       sub_02069108             @ 0206DD30 f4ecffeb
    add      sp, sp, #0x9c            @ 0206DD34 9cd08de2
    pop      {r4, r5, pc}             @ 0206DD38 3080bde8

@ ======================================================================
@ sub_0206DD3C  [arm]  addr=0x0206DD3C size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064794, thunk_0206ED94
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206DD3C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0206DD3C f04f2de9
    sub      sp, sp, #0x9c            @ 0206DD40 9cd04de2
    mov      sl, r0                   @ 0206DD44 00a0a0e1
    mov      sb, r1                   @ 0206DD48 0190a0e1
    mov      r8, #0                   @ 0206DD4C 0080a0e3
    bl       sub_02064794             @ 0206DD50 8fdaffeb
    cmp      r0, #4                   @ 0206DD54 040050e3
    beq      loc_0206DD90             @ 0206DD58 0c00000a
    bl       sub_02064794             @ 0206DD5C 8cdaffeb
    cmp      r0, #5                   @ 0206DD60 050050e3
    addne    sp, sp, #0x9c            @ 0206DD64 9cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DD68 f08fbd18
    bl       thunk_0206ED94           @ 0206DD6C 080400eb
    ldrb     r0, [r0, #0x14]          @ 0206DD70 1400d0e5
    cmp      r0, #2                   @ 0206DD74 020050e3
    beq      loc_0206DD90             @ 0206DD78 0400000a
    bl       thunk_0206ED94           @ 0206DD7C 040400eb
    ldrb     r0, [r0, #0x14]          @ 0206DD80 1400d0e5
    cmp      r0, #3                   @ 0206DD84 030050e3
    addne    sp, sp, #0x9c            @ 0206DD88 9cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DD8C f08fbd18
loc_0206DD90:
    cmp      sb, #0x14                @ 0206DD90 140059e3
    addlt    sp, sp, #0x9c            @ 0206DD94 9cd08db2
    poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DD98 f08fbdb8
    ldr      r5, [pc, #0xa8]          @ 0206DD9C a8509fe5 | ptr 0x021515AC
    add      r4, sp, #0x1c            @ 0206DDA0 1c408de2
    add      r7, sp, #8               @ 0206DDA4 08708de2
    mov      r6, #0x14                @ 0206DDA8 1460a0e3
    mov      fp, #4                   @ 0206DDAC 04b0a0e3

@ ======================================================================
@ sub_0206DDB0  [arm]  addr=0x0206DDB0 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, strlen_0201EC70, sub_02069108, sub_0206DDB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206DDB0:
    .arm
    mov      r0, sl                   @ 0206DDB0 0a00a0e1
    mov      r1, r7                   @ 0206DDB4 0710a0e1
    mov      r2, r6                   @ 0206DDB8 0620a0e1
    bl       mi_cpu_copy8             @ 0206DDBC cf68feeb
    ldr      r2, [sp, #0x18]          @ 0206DDC0 18209de5
    mov      r0, r7                   @ 0206DDC4 0700a0e1
    str      r2, [sp, #0x18]          @ 0206DDC8 18208de5
    mov      r1, r5                   @ 0206DDCC 0510a0e1
    mov      r2, fp                   @ 0206DDD0 0b20a0e1
    bl       strlen_0201EC70          @ 0206DDD4 a5c3feeb
    cmp      r0, #0                   @ 0206DDD8 000050e3
    ldreq    r0, [sp, #0xc]           @ 0206DDDC 0c009d05
    cmpeq    r0, #0x5a                @ 0206DDE0 5a005003
    addne    sp, sp, #0x9c            @ 0206DDE4 9cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DDE8 f08fbd18
    ldrb     r2, [sp, #0x11]          @ 0206DDEC 1120dde5
    mov      r1, r4                   @ 0206DDF0 0410a0e1
    add      r0, sl, #0x14            @ 0206DDF4 14008ae2
    bl       mi_cpu_copy8             @ 0206DDF8 c068feeb
    str      r4, [sp]                 @ 0206DDFC 00408de5
    ldrb     r0, [sp, #0x11]          @ 0206DE00 1100dde5
    asr      r0, r0, #2               @ 0206DE04 4001a0e1
    str      r0, [sp, #4]             @ 0206DE08 04008de5
    ldrb     r0, [sp, #0x10]          @ 0206DE0C 1000dde5
    ldrh     r3, [sp, #0x12]          @ 0206DE10 b231dde1
    ldr      r1, [sp, #0x18]          @ 0206DE14 18109de5
    ldr      r2, [sp, #0x14]          @ 0206DE18 14209de5
    bl       sub_02069108             @ 0206DE1C b9ecffeb
    cmp      r0, #0                   @ 0206DE20 000050e3
    addeq    sp, sp, #0x9c            @ 0206DE24 9cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DE28 f08fbd08
    ldrb     r0, [sp, #0x11]          @ 0206DE2C 1100dde5
    add      r0, r0, #0x14            @ 0206DE30 140080e2
    add      r8, r8, r0               @ 0206DE34 008088e0
    add      r0, r8, #0x14            @ 0206DE38 140088e2
    cmp      r0, sb                   @ 0206DE3C 090050e1
    ble      sub_0206DDB0             @ 0206DE40 daffffda
    add      sp, sp, #0x9c            @ 0206DE44 9cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206DE48 f08fbde8
    .word    0x021515AC          @ 0206DE4C
    .word    0xE12FFF1E          @ 0206DE50

@ ======================================================================
@ sub_0206DE54  [arm]  addr=0x0206DE54 size=0x3DC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_0206EDA4, sub_0206769C, format_02049A20, sub_02046EFC, sub_0206F204, sub_0206F4CC, sub_0206CE20 ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206DE54:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0206DE54 f0412de9
    sub      sp, sp, #0x28            @ 0206DE58 28d04de2
    mov      r6, r0                   @ 0206DE5C 0060a0e1
    mov      r5, r2                   @ 0206DE60 0250a0e1
    mov      r4, r3                   @ 0206DE64 0340a0e1
    mov      r7, #0                   @ 0206DE68 0070a0e3
    bl       thunk_0206ED94           @ 0206DE6C c80300eb
    ldr      r0, [r0, #0x61c]         @ 0206DE70 1c0690e5
    cmp      r0, #5                   @ 0206DE74 050050e3
    beq      loc_0206DE90             @ 0206DE78 0400000a
    bl       thunk_0206ED94           @ 0206DE7C c40300eb
    ldr      r0, [r0, #0x61c]         @ 0206DE80 1c0690e5
    cmp      r0, #0xe                 @ 0206DE84 0e0050e3
    addne    sp, sp, #0x28            @ 0206DE88 28d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 0206DE8C f081bd18
loc_0206DE90:
    cmp      r4, #0                   @ 0206DE90 000054e3
    addeq    sp, sp, #0x28            @ 0206DE94 28d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0206DE98 f081bd08
    cmp      r6, #0                   @ 0206DE9C 000056e3
    bne      loc_0206E080             @ 0206DEA0 7600001a
    ldrb     r0, [r4]                 @ 0206DEA4 0000d4e5
    str      r7, [r4, #8]             @ 0206DEA8 087084e5
    cmp      r0, #0                   @ 0206DEAC 000050e3
    beq      loc_0206E020             @ 0206DEB0 5a00000a
    bl       thunk_0206ED94           @ 0206DEB4 b60300eb
    ldr      r1, [r5, #4]             @ 0206DEB8 041095e5
    str      r1, [r0, #0x564]         @ 0206DEBC 641580e5
    ldrh     r4, [r5, #2]             @ 0206DEC0 b240d5e1
    bl       thunk_0206ED94           @ 0206DEC4 b20300eb
    asr      r2, r4, #8               @ 0206DEC8 4424a0e1
    lsl      r1, r4, #8               @ 0206DECC 0414a0e1
    and      r2, r2, #0xff            @ 0206DED0 ff2002e2
    and      r1, r1, #0xff00          @ 0206DED4 ff1c01e2
    orr      r1, r2, r1               @ 0206DED8 011082e1
    add      r0, r0, #0x500           @ 0206DEDC 050c80e2
    strh     r1, [r0, #0x68]          @ 0206DEE0 b816c0e1
    bl       thunk_0206ED94           @ 0206DEE4 aa0300eb
    strb     r7, [r0, #0x5f8]         @ 0206DEE8 f875c0e5
    bl       thunk_0206ED94           @ 0206DEEC a80300eb
    str      r7, [r0, #0x5fc]         @ 0206DEF0 fc7580e5
    bl       thunk_0206ED94           @ 0206DEF4 a60300eb
    str      r7, [r0, #0x600]         @ 0206DEF8 007680e5
    str      r7, [r0, #0x604]         @ 0206DEFC 047680e5
    bl       thunk_0206ED94           @ 0206DF00 a30300eb
    ldr      r0, [r0, #0x61c]         @ 0206DF04 1c0690e5
    cmp      r0, #0xe                 @ 0206DF08 0e0050e3
    bne      loc_0206DF18             @ 0206DF0C 0100001a
    mov      r0, #0xf                 @ 0206DF10 0f00a0e3
    b        loc_0206DF1C             @ 0206DF14 000000ea
loc_0206DF18:
    mov      r0, #6                   @ 0206DF18 0600a0e3
loc_0206DF1C:
    bl       timer_0206EDA4           @ 0206DF1C a00300eb
    bl       thunk_0206ED94           @ 0206DF20 9b0300eb
    mov      r5, #0x18                @ 0206DF24 1850a0e3
    add      r6, sp, #0x10            @ 0206DF28 10608de2
    strb     r7, [r0, #0xc]           @ 0206DF2C 0c70c0e5
    mov      r0, r6                   @ 0206DF30 0600a0e1
    mov      r1, r5                   @ 0206DF34 0510a0e1
    bl       sub_0206769C             @ 0206DF38 d7e5ffeb
    bl       thunk_0206ED94           @ 0206DF3C 940300eb
    mov      r4, r0                   @ 0206DF40 0040a0e1
    bl       thunk_0206ED94           @ 0206DF44 920300eb
    mov      r8, r0                   @ 0206DF48 0080a0e1
    bl       thunk_0206ED94           @ 0206DF4C 900300eb
    mov      r1, r0                   @ 0206DF50 0010a0e1
    add      r1, r1, #0x500           @ 0206DF54 051c81e2
    ldrh     r1, [r1, #0x68]          @ 0206DF58 b816d1e1
    ldr      r0, [r8, #0x564]         @ 0206DF5C 640598e5
    mov      r2, r7                   @ 0206DF60 0720a0e1
    bl       format_02049A20          @ 0206DF64 ad6effeb
    mov      r8, r0                   @ 0206DF68 0080a0e1
    bl       thunk_0206ED94           @ 0206DF6C 880300eb
    sub      r1, r5, #0x19            @ 0206DF70 191045e2
    str      r1, [sp]                 @ 0206DF74 00108de5
    ldr      r5, [pc, #0x2ac]         @ 0206DF78 ac529fe5
    mov      r2, r8                   @ 0206DF7C 0820a0e1
    str      r5, [sp, #4]             @ 0206DF80 04508de5
    ldr      r0, [r0, #8]             @ 0206DF84 080090e5
    mov      r3, r6                   @ 0206DF88 0630a0e1
    str      r0, [sp, #8]             @ 0206DF8C 08008de5
    str      r7, [sp, #0xc]           @ 0206DF90 0c708de5
    ldr      r0, [r4, #4]             @ 0206DF94 040094e5
    mov      r1, r7                   @ 0206DF98 0710a0e1
    ldr      r0, [r0]                 @ 0206DF9C 000090e5
    bl       sub_02046EFC             @ 0206DFA0 d563ffeb
    mov      r4, r0                   @ 0206DFA4 0040a0e1
    bl       thunk_0206ED94           @ 0206DFA8 790300eb
    ldr      r0, [r0, #0x5a4]         @ 0206DFAC a40590e5
    cmp      r0, #0                   @ 0206DFB0 000050e3
    cmpne    r4, #0                   @ 0206DFB4 00005413
    beq      loc_0206DFE8             @ 0206DFB8 0a00000a
    bl       thunk_0206ED94           @ 0206DFBC 740300eb
    ldr      r0, [r0, #0x554]         @ 0206DFC0 540590e5
    bl       sub_0206F204             @ 0206DFC4 8e0400eb
    ldr      r1, [r0, #0x18]          @ 0206DFC8 181090e5
    add      r1, r1, #1               @ 0206DFCC 011081e2
    str      r1, [r0, #0x18]          @ 0206DFD0 181080e5
    bl       sub_0206F4CC             @ 0206DFD4 3c0500eb
    mov      r0, #1                   @ 0206DFD8 0100a0e3
    bl       timer_0206EDA4           @ 0206DFDC 700300eb
    add      sp, sp, #0x28            @ 0206DFE0 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206DFE4 f081bde8
loc_0206DFE8:
    cmp      r4, #1                   @ 0206DFE8 010054e3
    bne      loc_0206E000             @ 0206DFEC 0300001a
    mov      r0, r4                   @ 0206DFF0 0400a0e1
    bl       sub_0206CE20             @ 0206DFF4 89fbffeb
    add      sp, sp, #0x28            @ 0206DFF8 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206DFFC f081bde8
loc_0206E000:
    cmp      r4, #0                   @ 0206E000 000054e3
    addeq    sp, sp, #0x28            @ 0206E004 28d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0206E008 f081bd08
    bl       thunk_0206ED94           @ 0206E00C 600300eb
    ldr      r0, [r0, #0x554]         @ 0206E010 540590e5
    bl       sub_0206AF40             @ 0206E014 c9f3ffeb
    add      sp, sp, #0x28            @ 0206E018 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206E01C f081bde8
loc_0206E020:
    cmp      r5, #0                   @ 0206E020 000055e3
    beq      loc_0206E058             @ 0206E024 0b00000a
    bl       thunk_0206ED94           @ 0206E028 590300eb
    ldr      r1, [r5, #4]             @ 0206E02C 041095e5
    str      r1, [r0, #0x564]         @ 0206E030 641580e5
    ldrh     r4, [r5, #2]             @ 0206E034 b240d5e1
    bl       thunk_0206ED94           @ 0206E038 550300eb
    asr      r2, r4, #8               @ 0206E03C 4424a0e1
    lsl      r1, r4, #8               @ 0206E040 0414a0e1
    and      r2, r2, #0xff            @ 0206E044 ff2002e2
    and      r1, r1, #0xff00          @ 0206E048 ff1c01e2
    orr      r1, r2, r1               @ 0206E04C 011082e1
    add      r0, r0, #0x500           @ 0206E050 050c80e2
    strh     r1, [r0, #0x68]          @ 0206E054 b816c0e1
loc_0206E058:
    bl       os_get_tick              @ 0206E058 7762feeb
    mov      r4, r0                   @ 0206E05C 0040a0e1
    mov      r5, r1                   @ 0206E060 0150a0e1
    bl       thunk_0206ED94           @ 0206E064 4a0300eb
    str      r4, [r0, #0x608]         @ 0206E068 084680e5
    str      r5, [r0, #0x60c]         @ 0206E06C 0c5680e5
    mov      r0, #6                   @ 0206E070 0600a0e3
    bl       timer_0206EDA4           @ 0206E074 4a0300eb
    add      sp, sp, #0x28            @ 0206E078 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206E07C f081bde8
loc_0206E080:
    ldr      r0, [r4, #8]             @ 0206E080 080094e5
    cmp      r0, #0                   @ 0206E084 000050e3
    addeq    sp, sp, #0x28            @ 0206E088 28d08d02
    .thumb
    strh     r0, [r6, #0xe]           @ 0206E08C f081
loc_0206E08E:
    lsrs     r5, r7, #2               @ 0206E08E bd08
    lsls     r7, r7, #0xc             @ 0206E090 3f03
    add.w    r5, r0, r4, asr #2       @ 0206E092 00eba405
    b        loc_0206DBBA             @ 0206E096 90e5
    .word    0xE3500000          @ 0206E098
    .word    0x0A00000A          @ 0206E09C
    .word    0xEB00033B          @ 0206E0A0
    .word    0xE5900554          @ 0206E0A4
    .word    0xEB000455          @ 0206E0A8
    .word    0xE5901018          @ 0206E0AC
    .word    0xE2811001          @ 0206E0B0
    .word    0xE5801018          @ 0206E0B4
    .word    0xEB000503          @ 0206E0B8
    .word    0xE3A00001          @ 0206E0BC
    .word    0xEB000337          @ 0206E0C0
    .word    0xE28DD028          @ 0206E0C4
    .word    0xE8BD81F0          @ 0206E0C8
    .word    0xE1A00006          @ 0206E0CC
    .word    0xEBFFFB3A          @ 0206E0D0
    .word    0xE1A05000          @ 0206E0D4
    .word    0xE3550002          @ 0206E0D8
    .word    0x13550001          @ 0206E0DC
    .word    0x0A000002          @ 0206E0E0
    .word    0xE3550003          @ 0206E0E4
    .word    0x128DD028          @ 0206E0E8
    .word    0x18BD81F0          @ 0206E0EC
    .word    0xE5D40000          @ 0206E0F0
    .word    0xE3500000          @ 0206E0F4
    .word    0x1A00001A          @ 0206E0F8
    .word    0xE3550001          @ 0206E0FC
    .word    0x13550003          @ 0206E100
    .word    0x0A000004          @ 0206E104
    .word    0xE3550002          @ 0206E108
    .word    0x1A00000D          @ 0206E10C
    .word    0xE5D40001          @ 0206E110
    .word    0xE3500001          @ 0206E114
    .word    0x3A00000A          @ 0206E118
    .word    0xE3A00000          @ 0206E11C
    .word    0xE5840008          @ 0206E120
    .word    0xEB000041          @ 0206E124
    .word    0xE3500000          @ 0206E128
    .word    0x028DD028          @ 0206E12C
    .word    0x08BD81F0          @ 0206E130
    .word    0xEB000316          @ 0206E134
    .word    0xE5900554          @ 0206E138
    .word    0xEBFFF392          @ 0206E13C
    .word    0xE28DD028          @ 0206E140
    .word    0xE8BD81F0          @ 0206E144
    .word    0xE5D41001          @ 0206E148
    .word    0xE1A00004          @ 0206E14C
    .word    0xE2811001          @ 0206E150
    .word    0xE5C41001          @ 0206E154
    .word    0xEBFFEACF          @ 0206E158
    .word    0xEBFFFB00          @ 0206E15C
    .word    0xE28DD028          @ 0206E160
    .word    0xE8BD81F0          @ 0206E164
    .word    0xEBFE6233          @ 0206E168
    .word    0xE1A06000          @ 0206E16C
    .word    0xE1A08001          @ 0206E170
    .word    0xEB000306          @ 0206E174
    .word    0xE5806600          @ 0206E178
    .word    0xE3550001          @ 0206E17C
    .word    0xE5808604          @ 0206E180
    .word    0x13550003          @ 0206E184
    .word    0x0A000007          @ 0206E188
    .word    0xE3550002          @ 0206E18C
    .word    0x128DD028          @ 0206E190
    .word    0x18BD81F0          @ 0206E194
    .word    0xEB0002FD          @ 0206E198
    .word    0xE5D005F8          @ 0206E19C
    .word    0xE3500001          @ 0206E1A0
    .word    0x328DD028          @ 0206E1A4
    .word    0x38BD81F0          @ 0206E1A8
    .word    0xE5847008          @ 0206E1AC
    .word    0xEB0002F7          @ 0206E1B0
    .word    0xE5D00015          @ 0206E1B4
    .word    0xE3500003          @ 0206E1B8
    .word    0x0A000003          @ 0206E1BC
    .word    0xEB0002F3          @ 0206E1C0
    .word    0xE5D00015          @ 0206E1C4
    .word    0xE3500002          @ 0206E1C8
    .word    0x1A000005          @ 0206E1CC
    .word    0xE3A00001          @ 0206E1D0
    .word    0xEB000015          @ 0206E1D4
    .word    0xE3500000          @ 0206E1D8
    .word    0x1A000006          @ 0206E1DC
    .word    0xE28DD028          @ 0206E1E0
    .word    0xE8BD81F0          @ 0206E1E4
    .word    0xE1A00007          @ 0206E1E8
    .word    0xEB00000F          @ 0206E1EC
    .word    0xE3500000          @ 0206E1F0
    .word    0x028DD028          @ 0206E1F4
    .word    0x08BD81F0          @ 0206E1F8
    .word    0xEB0002E4          @ 0206E1FC
    .word    0xE5C075F8          @ 0206E200
    .word    0xEB0002E2          @ 0206E204
    .word    0xE58075FC          @ 0206E208
    .word    0xEB0002E0          @ 0206E20C
    .word    0xE5807600          @ 0206E210
    .word    0xE5807604          @ 0206E214
    .word    0xEB0002DD          @ 0206E218
    .word    0xE5900554          @ 0206E21C
    .word    0xEBFFF346          @ 0206E220
    .word    0xE28DD028          @ 0206E224
    .word    0xE8BD81F0          @ 0206E228
    .word    0x00001388          @ 0206E22C

@ ======================================================================
@ sub_0206E230  [arm]  addr=0x0206E230 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206E2A4, sub_020679FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206E230:
    .arm
    push     {r3, lr}                 @ 0206E230 08402de9
    cmp      r0, #0                   @ 0206E234 000050e3
    movne    r0, #1                   @ 0206E238 0100a013
    popne    {r3, pc}                 @ 0206E23C 0880bd18
    bl       thunk_0206ED94           @ 0206E240 d30200eb
    ldrb     r0, [r0, #0x15]          @ 0206E244 1500d0e5
    cmp      r0, #3                   @ 0206E248 030050e3
    beq      loc_0206E260             @ 0206E24C 0300000a
    bl       thunk_0206ED94           @ 0206E250 cf0200eb
    ldrb     r1, [r0, #0x5f9]         @ 0206E254 f915d0e5
    add      r1, r1, #1               @ 0206E258 011081e2
    strb     r1, [r0, #0x5f9]         @ 0206E25C f915c0e5
loc_0206E260:
    bl       thunk_0206ED94           @ 0206E260 cb0200eb
    ldrb     r0, [r0, #0x15]          @ 0206E264 1500d0e5
    cmp      r0, #3                   @ 0206E268 030050e3
    beq      loc_0206E290             @ 0206E26C 0700000a
    bl       thunk_0206ED94           @ 0206E270 c70200eb
    ldr      r0, [r0, #0x798]         @ 0206E274 980790e5
    cmp      r0, #0                   @ 0206E278 000050e3
    bne      loc_0206E290             @ 0206E27C 0300001a
    bl       thunk_0206ED94           @ 0206E280 c30200eb
    ldrb     r0, [r0, #0x5f9]         @ 0206E284 f905d0e5
    cmp      r0, #5                   @ 0206E288 050050e3
    blo      sub_0206E2A4             @ 0206E28C 0400003a
loc_0206E290:
    ldr      r1, [pc, #0x14]          @ 0206E290 14109fe5
    mov      r0, #6                   @ 0206E294 0600a0e3
    bl       sub_020679FC             @ 0206E298 d7e5ffeb
    mov      r0, #0                   @ 0206E29C 0000a0e3
    pop      {r3, pc}                 @ 0206E2A0 0880bde8

@ ======================================================================
@ sub_0206E2A4  [arm]  addr=0x0206E2A4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E2A4:
    .arm
    mov      r0, #1                   @ 0206E2A4 0100a0e3
    pop      {r3, pc}                 @ 0206E2A8 0880bde8
    .word    0xFFFEAE6C          @ 0206E2AC

@ ======================================================================
@ timer_0206E2B0  [arm]  addr=0x0206E2B0 size=0x34  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206EE94, timer_0206E344
@   - Called from 0 known site(s)
@ ======================================================================
timer_0206E2B0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0206E2B0 f04f2de9
    sub      sp, sp, #0xc             @ 0206E2B4 0cd04de2
    bl       thunk_0206ED94           @ 0206E2B8 b50200eb
    bl       sub_0206EE94             @ 0206E2BC f40200eb
    mov      sb, r0                   @ 0206E2C0 0090a0e1
    cmp      sb, #1                   @ 0206E2C4 010059e3
    mov      r8, #1                   @ 0206E2C8 0180a0e3
    ble      timer_0206E344           @ 0206E2CC 1c0000da
    mov      fp, #0x52                @ 0206E2D0 52b0a0e3
    mov      r6, #0x55                @ 0206E2D4 5560a0e3
    add      r5, sp, #8               @ 0206E2D8 08508de2
    mov      r4, r8                   @ 0206E2DC 0840a0e1
    mov      r7, r8                   @ 0206E2E0 0870a0e1

@ ======================================================================
@ timer_0206E2E4  [arm]  addr=0x0206E2E4 size=0x60  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, sub_02064708, thunk_0206ED94, sub_02068D94, sub_0206A80C, timer_0206E2E4
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206E2E4:
    .arm
    mov      r0, r8                   @ 0206E2E4 0800a0e1
    bl       sub_0206F1D4             @ 0206E2E8 b90300eb
    mov      sl, r0                   @ 0206E2EC 00a0a0e1
    bl       sub_02064708             @ 0206E2F0 04d9ffeb
    str      r0, [sp, #8]             @ 0206E2F4 08008de5
    bl       thunk_0206ED94           @ 0206E2F8 a50200eb
    ldrb     r1, [sl, #0x16]          @ 0206E2FC 1610dae5
    ldr      r0, [r0, #0x788]         @ 0206E300 880790e5
    str      r5, [sp]                 @ 0206E304 00508de5
    str      r4, [sp, #4]             @ 0206E308 04408de5
    tst      r0, r7, lsl r1           @ 0206E30C 170110e1
    movne    r0, r6                   @ 0206E310 0600a011
    ldrh     r3, [sl, #0xc]           @ 0206E314 bc30dae1
    moveq    r0, fp                   @ 0206E318 0b00a001
    ldm      sl, {r1, r2}             @ 0206E31C 06009ae8
    bl       sub_02068D94             @ 0206E320 9beaffeb
    bl       sub_0206A80C             @ 0206E324 38f1ffeb
    cmp      r0, #0                   @ 0206E328 000050e3
    addne    sp, sp, #0xc             @ 0206E32C 0cd08d12
    movne    r0, #0                   @ 0206E330 0000a013
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206E334 f08fbd18
    add      r8, r8, #1               @ 0206E338 018088e2
    cmp      r8, sb                   @ 0206E33C 090058e1
    blt      timer_0206E2E4           @ 0206E340 e7ffffba

@ ======================================================================
@ timer_0206E344  [arm]  addr=0x0206E344 size=0x10  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0206CB68
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206E344:
    .arm
    bl       timer_0206CB68           @ 0206E344 07faffeb
    mov      r0, #1                   @ 0206E348 0100a0e3
    add      sp, sp, #0xc             @ 0206E34C 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206E350 f08fbde8

@ ======================================================================
@ timer_0206E354  [arm]  addr=0x0206E354 size=0x34  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, thunk_0206ED94
@   - Called from 3 known site(s)
@ ======================================================================
timer_0206E354:
    .arm
    push     {r3, r4, r5, lr}         @ 0206E354 38402de9
    mov      r5, #0                   @ 0206E358 0050a0e3
    mov      r0, r5                   @ 0206E35C 0500a0e1
    bl       sub_0206F1D4             @ 0206E360 9b0300eb
    movs     r4, r0                   @ 0206E364 0040b0e1
    beq      loc_0206E380             @ 0206E368 0400000a
    bl       thunk_0206ED94           @ 0206E36C 880200eb
    ldr      r1, [r4]                 @ 0206E370 001094e5
    ldr      r0, [r0, #0x678]         @ 0206E374 780690e5
    cmp      r1, r0                   @ 0206E378 000051e1
    moveq    r5, #1                   @ 0206E37C 0150a003
loc_0206E380:
    mov      r0, r5                   @ 0206E380 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0206E384 3880bde8

@ ======================================================================
@ timer_0206E388  [arm]  addr=0x0206E388 size=0x30  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_020615C8
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206E388:
    .arm
    push     {r4, lr}                 @ 0206E388 10402de9
    bl       thunk_0206ED94           @ 0206E38C 800200eb
    mov      r4, r0                   @ 0206E390 0040a0e1
    ldr      r0, [pc, #0x14]          @ 0206E394 14009fe5
    bl       timer_020615C8           @ 0206E398 8accffeb
    ldr      r2, [r4, #0x678]         @ 0206E39C 782694e5
    ldr      r1, [pc, #0xc]           @ 0206E3A0 0c109fe5
    add      r0, r2, r0               @ 0206E3A4 000082e0
    add      r0, r0, r1               @ 0206E3A8 010080e0
    pop      {r4, pc}                 @ 0206E3AC 1080bde8
    .word    0x00989680          @ 0206E3B0
    .word    0x05F5E100          @ 0206E3B4

@ ======================================================================
@ sub_0206E3B8  [arm]  addr=0x0206E3B8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 3 known site(s)
@ ======================================================================
sub_0206E3B8:
    .arm
    push     {r4, r5, r6, lr}         @ 0206E3B8 70402de9
    mov      r6, r0                   @ 0206E3BC 0060a0e1
    mov      r5, r1                   @ 0206E3C0 0150a0e1
    mov      r4, r2                   @ 0206E3C4 0240a0e1
    bl       thunk_0206ED94           @ 0206E3C8 710200eb
    str      r6, [r0, #0x7b8]         @ 0206E3CC b86780e5
    cmp      r5, #0                   @ 0206E3D0 000055e3
    beq      loc_0206E404             @ 0206E3D4 0a00000a
    bl       thunk_0206ED94           @ 0206E3D8 6d0200eb
    ldrb     r3, [r5]                 @ 0206E3DC 0030d5e5
    ldrb     r2, [r5, #1]             @ 0206E3E0 0120d5e5
    add      r1, r0, #0x3bc           @ 0206E3E4 ef1f80e2
    strb     r3, [r0, #0x7bc]         @ 0206E3E8 bc37c0e5
    strb     r2, [r1, #0x401]         @ 0206E3EC 0124c1e5
    ldrb     r2, [r5, #2]             @ 0206E3F0 0220d5e5
    ldrb     r0, [r5, #3]             @ 0206E3F4 0300d5e5
    strb     r2, [r1, #0x402]         @ 0206E3F8 0224c1e5
    strb     r0, [r1, #0x403]         @ 0206E3FC 0304c1e5
    b        loc_0206E420             @ 0206E400 060000ea
loc_0206E404:
    bl       thunk_0206ED94           @ 0206E404 620200eb
    mov      r1, #0                   @ 0206E408 0010a0e3
    strb     r1, [r0, #0x7bc]         @ 0206E40C bc17c0e5
    add      r0, r0, #0x3bc           @ 0206E410 ef0f80e2
    strb     r1, [r0, #0x401]         @ 0206E414 0114c0e5
    strb     r1, [r0, #0x402]         @ 0206E418 0214c0e5
    strb     r1, [r0, #0x403]         @ 0206E41C 0314c0e5
loc_0206E420:
    bl       thunk_0206ED94           @ 0206E420 5b0200eb
    str      r4, [r0, #0x7c0]         @ 0206E424 c04780e5
    pop      {r4, r5, r6, pc}         @ 0206E428 7080bde8

@ ======================================================================
@ sub_0206E42C  [arm]  addr=0x0206E42C size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_0206E388, sub_0206F19C, timer_0206EDA4, sub_0206EDDC, sub_020680A0, sub_0206CB94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E42C:
    .arm
    push     {r4, lr}                 @ 0206E42C 10402de9
    cmp      r0, #0                   @ 0206E430 000050e3
    beq      loc_0206E460             @ 0206E434 0900000a
    bl       thunk_0206ED94           @ 0206E438 550200eb
    mov      r4, r0                   @ 0206E43C 0040a0e1
    bl       timer_0206E388           @ 0206E440 d0ffffeb
    str      r0, [r4, #0x790]         @ 0206E444 900784e5
    bl       sub_0206F19C             @ 0206E448 530300eb
    mov      r1, #0                   @ 0206E44C 0010a0e3
    strb     r1, [r0, #0x16]          @ 0206E450 1610c0e5
    bl       thunk_0206ED94           @ 0206E454 4e0200eb
    mov      r1, #1                   @ 0206E458 0110a0e3
    str      r1, [r0, #0x7c4]         @ 0206E45C c41780e5
loc_0206E460:
    bl       thunk_0206ED94           @ 0206E460 4b0200eb
    mov      r4, #2                   @ 0206E464 0240a0e3
    strb     r4, [r0, #0x14]          @ 0206E468 1440c0e5
    mov      r0, #0xd                 @ 0206E46C 0d00a0e3
    bl       timer_0206EDA4           @ 0206E470 4b0200eb
    mov      r0, r4                   @ 0206E474 0400a0e1
    bl       sub_0206EDDC             @ 0206E478 570200eb
    bl       thunk_0206ED94           @ 0206E47C 440200eb
    mov      r4, #0                   @ 0206E480 0040a0e3
    str      r4, [r0, #0x5dc]         @ 0206E484 dc4580e5
    bl       thunk_0206ED94           @ 0206E488 410200eb
    strb     r4, [r0, #0x18]          @ 0206E48C 1840c0e5
    bl       thunk_0206ED94           @ 0206E490 3f0200eb
    ldrb     r0, [r0, #0x15]          @ 0206E494 1500d0e5
    cmp      r0, #0                   @ 0206E498 000050e3
    moveq    r4, #3                   @ 0206E49C 0340a003
    beq      loc_0206E4B8             @ 0206E4A0 0400000a
    bl       thunk_0206ED94           @ 0206E4A4 3a0200eb
    ldrb     r0, [r0, #0x15]          @ 0206E4A8 1500d0e5
    mov      r4, #4                   @ 0206E4AC 0440a0e3
    cmp      r0, #1                   @ 0206E4B0 010050e3
    movne    r4, #6                   @ 0206E4B4 0640a013
loc_0206E4B8:
    bl       thunk_0206ED94           @ 0206E4B8 350200eb
    ldrb     r0, [r0, #0x15]          @ 0206E4BC 1500d0e5
    cmp      r0, #3                   @ 0206E4C0 030050e3
    bne      loc_0206E4D4             @ 0206E4C4 0200001a
    bl       thunk_0206ED94           @ 0206E4C8 310200eb
    mov      r1, #2                   @ 0206E4CC 0210a0e3
    strb     r1, [r0, #0x15]          @ 0206E4D0 1510c0e5
loc_0206E4D4:
    mov      r0, r4                   @ 0206E4D4 0400a0e1
    bl       sub_020680A0             @ 0206E4D8 f0e6ffeb
    bl       sub_0206CB94             @ 0206E4DC acf9ffeb
    bl       thunk_0206ED94           @ 0206E4E0 2b0200eb
    mov      r1, #0                   @ 0206E4E4 0010a0e3
    str      r1, [r0, #0x67c]         @ 0206E4E8 7c1680e5
    pop      {r4, pc}                 @ 0206E4EC 1080bde8

@ ======================================================================
@ sub_0206E4F0  [arm]  addr=0x0206E4F0 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02030E60, sub_0206CC08, timer_0206EDA4, sub_0206A838, sub_0206A80C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E4F0:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0206E4F0 78402de9
    sub      sp, sp, #0x14            @ 0206E4F4 14d04de2
    bl       thunk_0206ED94           @ 0206E4F8 250200eb
    mov      r1, #3                   @ 0206E4FC 0310a0e3
    strb     r1, [r0, #0x14]          @ 0206E500 1410c0e5
    bl       thunk_0206ED94           @ 0206E504 220200eb
    ldr      r0, [r0, #0x5e0]         @ 0206E508 e00590e5
    cmp      r0, #0                   @ 0206E50C 000050e3
    bne      loc_0206E56C             @ 0206E510 1500001a
    bl       thunk_0206ED94           @ 0206E514 1e0200eb
    mov      r6, r0                   @ 0206E518 0060a0e1
    bl       thunk_0206ED94           @ 0206E51C 1c0200eb
    mov      r5, r0                   @ 0206E520 0050a0e1
    bl       thunk_0206ED94           @ 0206E524 1a0200eb
    mov      r4, r0                   @ 0206E528 0040a0e1
    bl       thunk_0206ED94           @ 0206E52C 180200eb
    mov      r2, r0                   @ 0206E530 0020a0e1
    mov      r0, #0x14                @ 0206E534 1400a0e3
    str      r0, [sp]                 @ 0206E538 00008de5
    mov      r0, #1                   @ 0206E53C 0100a0e3
    str      r0, [sp, #4]             @ 0206E540 04008de5
    mov      r3, #0                   @ 0206E544 0030a0e3
    str      r3, [sp, #8]             @ 0206E548 08308de5
    ldr      r0, [pc, #0x60]          @ 0206E54C 60009fe5 | func pointer
    str      r0, [sp, #0xc]           @ 0206E550 0c008de5
    str      r3, [sp, #0x10]          @ 0206E554 10308de5
    ldr      r0, [r5, #0x684]         @ 0206E558 840695e5
    ldr      r1, [r4, #0x684]         @ 0206E55C 841694e5
    ldr      r2, [r2, #0x688]         @ 0206E560 882692e5
    bl       sub_02030E60             @ 0206E564 3d0affeb
    str      r0, [r6, #0x5e0]         @ 0206E568 e00586e5
loc_0206E56C:
    bl       thunk_0206ED94           @ 0206E56C 080200eb
    ldr      r0, [r0, #0x5e0]         @ 0206E570 e00590e5
    cmp      r0, #0                   @ 0206E574 000050e3
    bne      loc_0206E590             @ 0206E578 0400001a
    mov      r0, #5                   @ 0206E57C 0500a0e3
    bl       sub_0206CC08             @ 0206E580 a0f9ffeb
    cmp      r0, #0                   @ 0206E584 000050e3
    addne    sp, sp, #0x14            @ 0206E588 14d08d12
    popne    {r3, r4, r5, r6, pc}     @ 0206E58C 7880bd18
loc_0206E590:
    mov      r0, #3                   @ 0206E590 0300a0e3
    bl       timer_0206EDA4           @ 0206E594 020200eb
    bl       thunk_0206ED94           @ 0206E598 fd0100eb
    ldr      r0, [r0, #0x554]         @ 0206E59C 540590e5
    mov      r1, #0                   @ 0206E5A0 0010a0e3
    bl       sub_0206A838             @ 0206E5A4 a3f0ffeb
    bl       sub_0206A80C             @ 0206E5A8 97f0ffeb
    add      sp, sp, #0x14            @ 0206E5AC 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0206E5B0 7880bde8
    .word    0x0206CEC4          @ 0206E5B4 | func pointer -> sub_0206CEC4

@ ======================================================================
@ thunk_0206E5B8  [arm]  addr=0x0206E5B8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0206E5B8:
    .arm
    ldr      ip, [pc]                 @ 0206E5B8 00c09fe5 | func pointer
    bx       ip                       @ 0206E5BC 1cff2fe1
    .word    0x02064604          @ 0206E5C0 | func pointer -> sub_02064604

@ ======================================================================
@ sub_0206E5C4  [arm]  addr=0x0206E5C4 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064808, thunk_0206ED94, os_get_tick, thunk_02023F00, sub_0206E708, sub_02064708, sub_0206EE94, timer_0206E6F0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206E5C4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0206E5C4 f8412de9
    sub      sp, sp, #0x14            @ 0206E5C8 14d04de2
    mov      r4, r0                   @ 0206E5CC 0040a0e1
    bl       sub_02064808             @ 0206E5D0 8cd8ffeb
    cmp      r0, #0                   @ 0206E5D4 000050e3
    addeq    sp, sp, #0x14            @ 0206E5D8 14d08d02
    moveq    r0, #1                   @ 0206E5DC 0100a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0206E5E0 f881bd08
    bl       thunk_0206ED94           @ 0206E5E4 ea0100eb
    ldr      r0, [r0, #0x61c]         @ 0206E5E8 1c0690e5
    cmp      r0, #0x13                @ 0206E5EC 130050e3
    beq      loc_0206E604             @ 0206E5F0 0300000a
    bl       thunk_0206ED94           @ 0206E5F4 e60100eb
    ldr      r0, [r0, #0x61c]         @ 0206E5F8 1c0690e5
    cmp      r0, #0x14                @ 0206E5FC 140050e3
    bne      loc_0206E610             @ 0206E600 0200001a
loc_0206E604:
    add      sp, sp, #0x14            @ 0206E604 14d08de2
    mov      r0, #1                   @ 0206E608 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0206E60C f881bde8
loc_0206E610:
    cmp      r4, #0                   @ 0206E610 000054e3
    bne      loc_0206E660             @ 0206E614 1100001a
    bl       os_get_tick              @ 0206E618 0761feeb
    mov      r4, r0                   @ 0206E61C 0040a0e1
    mov      r5, r1                   @ 0206E620 0150a0e1
    bl       thunk_0206ED94           @ 0206E624 da0100eb
    ldr      r2, [r0, #0x7a0]         @ 0206E628 a02790e5
    ldr      r0, [r0, #0x7a4]         @ 0206E62C a40790e5
    subs     r4, r4, r2               @ 0206E630 024054e0
    sbc      r0, r5, r0               @ 0206E634 0000c5e0
    lsl      r1, r0, #6               @ 0206E638 0013a0e1
    ldr      r2, [pc, #0xd0]          @ 0206E63C d0209fe5
    mov      r3, #0                   @ 0206E640 0030a0e3
    orr      r1, r1, r4, lsr #26      @ 0206E644 241d81e1
    lsl      r0, r4, #6               @ 0206E648 0403a0e1
    bl       thunk_02023F00           @ 0206E64C 2bd6feeb
    ldr      r2, [pc, #0xc0]          @ 0206E650 c0209fe5
    cmp      r1, #0                   @ 0206E654 000051e3
    cmpeq    r0, r2                   @ 0206E658 02005001
    bls      sub_0206E708             @ 0206E65C 2900009a
loc_0206E660:
    bl       thunk_0206ED94           @ 0206E660 cb0100eb
    ldr      r0, [r0, #0x678]         @ 0206E664 780690e5
    str      r0, [sp, #8]             @ 0206E668 08008de5
    bl       sub_02064708             @ 0206E66C 25d8ffeb
    str      r0, [sp, #0xc]           @ 0206E670 0c008de5
    bl       thunk_0206ED94           @ 0206E674 c60100eb
    ldr      r0, [r0, #0x7c8]         @ 0206E678 c80790e5
    mov      r8, #0                   @ 0206E67C 0080a0e3
    str      r0, [sp, #0x10]          @ 0206E680 10008de5
    bl       sub_0206EE94             @ 0206E684 020200eb
    cmp      r0, #0                   @ 0206E688 000050e3
    ble      timer_0206E6F0           @ 0206E68C 170000da
    add      r6, sp, #8               @ 0206E690 08608de2
    mov      r5, #3                   @ 0206E694 0350a0e3
    mov      r4, #0x83                @ 0206E698 8340a0e3

@ ======================================================================
@ sub_0206E69C  [arm]  addr=0x0206E69C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, sub_0206F19C, sub_02068D94, sub_0206A80C, sub_0206EE94, sub_0206E69C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E69C:
    .arm
    mov      r0, r8                   @ 0206E69C 0800a0e1
    bl       sub_0206F1D4             @ 0206E6A0 cb0200eb
    mov      r7, r0                   @ 0206E6A4 0070a0e1
    bl       sub_0206F19C             @ 0206E6A8 bb0200eb
    cmp      r7, r0                   @ 0206E6AC 000057e1
    beq      loc_0206E6E0             @ 0206E6B0 0a00000a
    str      r6, [sp]                 @ 0206E6B4 00608de5
    str      r5, [sp, #4]             @ 0206E6B8 04508de5
    ldrh     r3, [r7, #0xc]           @ 0206E6BC bc30d7e1
    mov      r0, r4                   @ 0206E6C0 0400a0e1
    ldm      r7, {r1, r2}             @ 0206E6C4 060097e8
    bl       sub_02068D94             @ 0206E6C8 b1e9ffeb
    bl       sub_0206A80C             @ 0206E6CC 4ef0ffeb
    cmp      r0, #0                   @ 0206E6D0 000050e3
    addne    sp, sp, #0x14            @ 0206E6D4 14d08d12
    mvnne    r0, #0                   @ 0206E6D8 0000e013
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 0206E6DC f881bd18
loc_0206E6E0:
    add      r8, r8, #1               @ 0206E6E0 018088e2
    bl       sub_0206EE94             @ 0206E6E4 ea0100eb
    cmp      r8, r0                   @ 0206E6E8 000058e1
    blt      sub_0206E69C             @ 0206E6EC eaffffba

@ ======================================================================
@ timer_0206E6F0  [arm]  addr=0x0206E6F0 size=0x18  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick, thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206E6F0:
    .arm
    bl       os_get_tick              @ 0206E6F0 d160feeb
    mov      r4, r0                   @ 0206E6F4 0040a0e1
    mov      r5, r1                   @ 0206E6F8 0150a0e1
    bl       thunk_0206ED94           @ 0206E6FC a40100eb
    str      r4, [r0, #0x7a0]         @ 0206E700 a04780e5
    str      r5, [r0, #0x7a4]         @ 0206E704 a45780e5

@ ======================================================================
@ sub_0206E708  [arm]  addr=0x0206E708 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E708:
    .arm
    mov      r0, #1                   @ 0206E708 0100a0e3
    add      sp, sp, #0x14            @ 0206E70C 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0206E710 f881bde8
    .word    0x000082EA          @ 0206E714
    .word    0x00003A98          @ 0206E718

@ ======================================================================
@ sub_0206E71C  [arm]  addr=0x0206E71C size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, thunk_0206ED94, sub_020680A0, sub_0206ED0C, sub_02064638, sub_020659B8, sub_0206F268, sub_02068D94 ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206E71C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0206E71C f84f2de9
    sub      sp, sp, #0x18            @ 0206E720 18d04de2
    mov      r5, #0                   @ 0206E724 0050a0e3
    mov      sl, r0                   @ 0206E728 00a0a0e1
    mov      sb, r1                   @ 0206E72C 0190a0e1
    mov      r0, r5                   @ 0206E730 0500a0e1
    mov      fp, r2                   @ 0206E734 02b0a0e1
    mov      r4, #1                   @ 0206E738 0140a0e3
    bl       sub_0206F1D4             @ 0206E73C a40200eb
    mov      r7, r0                   @ 0206E740 0070a0e1
    bl       thunk_0206ED94           @ 0206E744 920100eb
    cmp      sb, #0                   @ 0206E748 000059e3
    ldr      r6, [r0, #0x1c]          @ 0206E74C 1c6090e5
    beq      loc_0206E764             @ 0206E750 0300000a
    bl       thunk_0206ED94           @ 0206E754 8e0100eb
    ldr      r1, [r0, #0x1c]          @ 0206E758 1c1090e5
    orr      r1, r1, r4, lsl sl       @ 0206E75C 141a81e1
    b        loc_0206E774             @ 0206E760 030000ea
loc_0206E764:
    bl       thunk_0206ED94           @ 0206E764 8a0100eb
    mvn      r1, r4, lsl sl           @ 0206E768 141ae0e1
    ldr      r2, [r0, #0x1c]          @ 0206E76C 1c2090e5
    and      r1, r2, r1               @ 0206E770 011002e0
loc_0206E774:
    str      r1, [r0, #0x1c]          @ 0206E774 1c1080e5
    bl       thunk_0206ED94           @ 0206E778 850100eb
    ldr      r0, [r0, #0x1c]          @ 0206E77C 1c0090e5
    cmp      r6, r0                   @ 0206E780 000056e1
    beq      loc_0206E790             @ 0206E784 0100000a
    mvn      r0, #0                   @ 0206E788 0000e0e3
    bl       sub_020680A0             @ 0206E78C 43e6ffeb
loc_0206E790:
    bl       thunk_0206ED94           @ 0206E790 7f0100eb
    ldr      r6, [r0, #0x1c]          @ 0206E794 1c6090e5
    bl       sub_0206ED0C             @ 0206E798 5b0100eb
    cmp      r0, #0                   @ 0206E79C 000050e3
    bne      loc_0206E7B0             @ 0206E7A0 0200001a
    bl       sub_02064638             @ 0206E7A4 a3d7ffeb
    mvn      r0, r4, lsl r0           @ 0206E7A8 1400e0e1
    and      r6, r6, r0               @ 0206E7AC 006006e0
loc_0206E7B0:
    bl       sub_020659B8             @ 0206E7B0 80dcffeb
    cmp      sb, #0                   @ 0206E7B4 000059e3
    mov      r8, #1                   @ 0206E7B8 0180a0e3
    beq      loc_0206E7C8             @ 0206E7BC 0100000a
    cmp      r0, #0                   @ 0206E7C0 000050e3
    bne      loc_0206E7D4             @ 0206E7C4 0200001a
loc_0206E7C8:
    cmp      sb, #0                   @ 0206E7C8 000059e3
    cmpeq    r0, #0                   @ 0206E7CC 00005003
    movne    r8, #0                   @ 0206E7D0 0080a013
loc_0206E7D4:
    cmp      fp, #1                   @ 0206E7D4 01005be3
    bne      loc_0206E850             @ 0206E7D8 1c00001a
    mov      r0, sl                   @ 0206E7DC 0a00a0e1
    bl       sub_0206F268             @ 0206E7E0 a00200eb
    mov      sl, r0                   @ 0206E7E4 00a0a0e1
    bl       thunk_0206ED94           @ 0206E7E8 690100eb
    ldr      r0, [r0, #0x678]         @ 0206E7EC 780690e5
    cmp      r8, #0                   @ 0206E7F0 000058e3
    str      r0, [sp, #8]             @ 0206E7F4 08008de5
    str      r4, [sp, #0xc]           @ 0206E7F8 0c408de5
    add      r5, r5, #2               @ 0206E7FC 025085e2
    beq      loc_0206E824             @ 0206E800 0700000a
    bl       thunk_0206ED94           @ 0206E804 620100eb
    ldrb     r0, [r0, #0x30]          @ 0206E808 3000d0e5
    cmp      r0, #0                   @ 0206E80C 000050e3
    addne    r1, sp, #8               @ 0206E810 08108d12
    addne    r0, r5, #1               @ 0206E814 01008512
    strne    sb, [r1, r5, lsl #2]     @ 0206E818 05918117
    strne    r6, [r1, r0, lsl #2]     @ 0206E81C 00618117
    addne    r5, r5, #2               @ 0206E820 02508512
loc_0206E824:
    add      r1, sp, #8               @ 0206E824 08108de2
    stm      sp, {r1, r5}             @ 0206E828 22008de8
    ldrh     r3, [sl, #0xc]           @ 0206E82C bc30dae1
    mov      r0, #0x82                @ 0206E830 8200a0e3
    ldm      sl, {r1, r2}             @ 0206E834 06009ae8
    bl       sub_02068D94             @ 0206E838 55e9ffeb
    bl       sub_0206A80C             @ 0206E83C f2efffeb
    cmp      r0, #0                   @ 0206E840 000050e3
    addne    sp, sp, #0x18            @ 0206E844 18d08d12
    movne    r0, #0                   @ 0206E848 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206E84C f88fbd18
loc_0206E850:
    cmp      r8, #0                   @ 0206E850 000058e3
    beq      sub_0206E8F0             @ 0206E854 2500000a
    bl       thunk_0206ED94           @ 0206E858 4d0100eb
    ldrb     r0, [r0, #0x30]          @ 0206E85C 3000d0e5
    cmp      r0, #1                   @ 0206E860 010050e3
    beq      sub_0206E8F0             @ 0206E864 2100000a
    bl       thunk_0206ED94           @ 0206E868 490100eb
    strb     r4, [r0, #0x30]          @ 0206E86C 3040c0e5
    bl       thunk_0206ED94           @ 0206E870 470100eb
    ldr      r0, [r0, #0x678]         @ 0206E874 780690e5
    mov      r5, #0                   @ 0206E878 0050a0e3
    str      r0, [sp, #8]             @ 0206E87C 08008de5
    str      r4, [sp, #0xc]           @ 0206E880 0c408de5
    str      sb, [sp, #0x10]          @ 0206E884 10908de5
    str      r6, [sp, #0x14]          @ 0206E888 14608de5
    bl       sub_0206EE94             @ 0206E88C 800100eb
    cmp      r0, #0                   @ 0206E890 000050e3
    ble      sub_0206E8F0             @ 0206E894 150000da
    add      r8, sp, #8               @ 0206E898 08808de2
    mov      r6, #4                   @ 0206E89C 0460a0e3
    mov      r4, #0x82                @ 0206E8A0 8240a0e3

@ ======================================================================
@ sub_0206E8A4  [arm]  addr=0x0206E8A4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, sub_02068D94, sub_0206A80C, sub_0206EE94, sub_0206E8A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E8A4:
    .arm
    mov      r0, r5                   @ 0206E8A4 0500a0e1
    bl       sub_0206F1D4             @ 0206E8A8 490200eb
    cmp      r0, r7                   @ 0206E8AC 070050e1
    beq      loc_0206E8E0             @ 0206E8B0 0a00000a
    str      r8, [sp]                 @ 0206E8B4 00808de5
    str      r6, [sp, #4]             @ 0206E8B8 04608de5
    ldrh     r3, [r0, #0xc]           @ 0206E8BC bc30d0e1
    ldm      r0, {r1, r2}             @ 0206E8C0 060090e8
    mov      r0, r4                   @ 0206E8C4 0400a0e1
    bl       sub_02068D94             @ 0206E8C8 31e9ffeb
    bl       sub_0206A80C             @ 0206E8CC ceefffeb
    cmp      r0, #0                   @ 0206E8D0 000050e3
    addne    sp, sp, #0x18            @ 0206E8D4 18d08d12
    movne    r0, #0                   @ 0206E8D8 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206E8DC f88fbd18
loc_0206E8E0:
    add      r5, r5, #1               @ 0206E8E0 015085e2
    bl       sub_0206EE94             @ 0206E8E4 6a0100eb
    cmp      r5, r0                   @ 0206E8E8 000055e1
    blt      sub_0206E8A4             @ 0206E8EC ecffffba

@ ======================================================================
@ sub_0206E8F0  [arm]  addr=0x0206E8F0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206E8F0:
    .arm
    mov      r0, #1                   @ 0206E8F0 0100a0e3
    add      sp, sp, #0x18            @ 0206E8F4 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206E8F8 f88fbde8

@ ======================================================================
@ sub_0206E8FC  [arm]  addr=0x0206E8FC size=0x158  category=unknown
@   - Contains a loop
@   - Calls: thunk_0206ED94, sub_020311AC, timer_0206EDA4, timer_0206AA70, sub_0206A80C, sub_020381F4, sub_0206A838, sub_02068604 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206E8FC:
    .arm
    push     {r3, r4, r5, lr}         @ 0206E8FC 38402de9
    bl       thunk_0206ED94           @ 0206E900 230100eb
    ldr      r0, [r0, #0x5e0]         @ 0206E904 e00590e5
    cmp      r0, #0                   @ 0206E908 000050e3
    beq      loc_0206E91C             @ 0206E90C 0200000a
    bl       thunk_0206ED94           @ 0206E910 1f0100eb
    ldr      r0, [r0, #0x5e0]         @ 0206E914 e00590e5
    bl       sub_020311AC             @ 0206E918 230affeb
loc_0206E91C:
    bl       thunk_0206ED94           @ 0206E91C 1c0100eb
    ldr      r0, [r0, #0x798]         @ 0206E920 980790e5
    cmp      r0, #0                   @ 0206E924 000050e3
    beq      loc_0206E938             @ 0206E928 0200000a
    mov      r0, #0xc                 @ 0206E92C 0c00a0e3
loc_0206E930:
    bl       timer_0206EDA4           @ 0206E930 1b0100eb
    b        loc_0206EA28             @ 0206E934 3b0000ea
loc_0206E938:
    bl       thunk_0206ED94           @ 0206E938 150100eb
    ldrb     r0, [r0, #0x15]          @ 0206E93C 1500d0e5
    cmp      r0, #0                   @ 0206E940 000050e3
    bne      loc_0206E950             @ 0206E944 0100001a
    mov      r0, #2                   @ 0206E948 0200a0e3
    b        loc_0206E930             @ 0206E94C f7ffffea
loc_0206E950:
    bl       thunk_0206ED94           @ 0206E950 0f0100eb
    ldrb     r0, [r0, #0x15]          @ 0206E954 1500d0e5
    cmp      r0, #1                   @ 0206E958 010050e3
    bne      loc_0206E994             @ 0206E95C 0c00001a
    mov      r0, #3                   @ 0206E960 0300a0e3
    bl       timer_0206EDA4           @ 0206E964 0e0100eb
    mov      r4, #0                   @ 0206E968 0040a0e3
    mov      r5, #1                   @ 0206E96C 0150a0e3
    mov      r0, r4                   @ 0206E970 0400a0e1
    mov      r1, r5                   @ 0206E974 0510a0e1
    mov      r2, r4                   @ 0206E978 0420a0e1
    bl       timer_0206AA70           @ 0206E97C 3bf0ffeb
    bl       sub_0206A80C             @ 0206E980 a1efffeb
    cmp      r0, #0                   @ 0206E984 000050e3
    movne    r5, r4                   @ 0206E988 0450a011
    mov      r0, r5                   @ 0206E98C 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0206E990 3880bde8
loc_0206E994:
    bl       thunk_0206ED94           @ 0206E994 fe0000eb
    ldrb     r0, [r0, #0x15]          @ 0206E998 1500d0e5
    cmp      r0, #2                   @ 0206E99C 020050e3
    bne      loc_0206E9C0             @ 0206E9A0 0600001a
    mov      r0, #0xd                 @ 0206E9A4 0d00a0e3
    bl       timer_0206EDA4           @ 0206E9A8 fd0000eb
    bl       thunk_0206ED94           @ 0206E9AC f80000eb
    mov      r1, #1                   @ 0206E9B0 0110a0e3
    strb     r1, [r0, #0xd]           @ 0206E9B4 0d10c0e5
    mov      r0, r1                   @ 0206E9B8 0100a0e1
    pop      {r3, r4, r5, pc}         @ 0206E9BC 3880bde8
loc_0206E9C0:
    bl       thunk_0206ED94           @ 0206E9C0 f30000eb
    ldrb     r0, [r0, #0x15]          @ 0206E9C4 1500d0e5
    cmp      r0, #3                   @ 0206E9C8 030050e3
    bne      loc_0206EA28             @ 0206E9CC 1500001a
    bl       thunk_0206ED94           @ 0206E9D0 ef0000eb
    mov      r4, r0                   @ 0206E9D4 0040a0e1
    bl       thunk_0206ED94           @ 0206E9D8 ed0000eb
    mov      r1, r0                   @ 0206E9DC 0010a0e1
    ldr      r0, [r4]                 @ 0206E9E0 000094e5
    ldr      r1, [r1, #0x554]         @ 0206E9E4 541591e5
    bl       sub_020381F4             @ 0206E9E8 0126ffeb
    cmp      r0, #0                   @ 0206E9EC 000050e3
    beq      loc_0206EA20             @ 0206E9F0 0a00000a
    mov      r0, #3                   @ 0206E9F4 0300a0e3
    bl       timer_0206EDA4           @ 0206E9F8 e90000eb
    bl       thunk_0206ED94           @ 0206E9FC e40000eb
    mov      r4, #0                   @ 0206EA00 0040a0e3
    ldr      r0, [r0, #0x554]         @ 0206EA04 540590e5
    mov      r1, r4                   @ 0206EA08 0410a0e1
    bl       sub_0206A838             @ 0206EA0C 89efffeb
    bl       sub_0206A80C             @ 0206EA10 7defffeb
    cmp      r0, #0                   @ 0206EA14 000050e3
    movne    r0, r4                   @ 0206EA18 0400a011
    popne    {r3, r4, r5, pc}         @ 0206EA1C 3880bd18
loc_0206EA20:
    mov      r0, #1                   @ 0206EA20 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206EA24 3880bde8
loc_0206EA28:
    bl       thunk_0206ED94           @ 0206EA28 d90000eb
    mov      r4, #0                   @ 0206EA2C 0040a0e3
    str      r4, [r0, #0x67c]         @ 0206EA30 7c4680e5
    bl       thunk_0206ED94           @ 0206EA34 d60000eb
    ldr      r0, [r0, #0x67c]         @ 0206EA38 7c0690e5
    bl       sub_02068604             @ 0206EA3C f0e6ffeb
    bl       sub_0206CC08             @ 0206EA40 70f8ffeb
    cmp      r0, #0                   @ 0206EA44 000050e3
    moveq    r4, #1                   @ 0206EA48 0140a003
    mov      r0, r4                   @ 0206EA4C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0206EA50 3880bde8

@ ======================================================================
@ timer_0206EA54  [arm]  addr=0x0206EA54 size=0x68  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, os_get_tick
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206EA54:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206EA54 f8402de9
    mov      r7, r0                   @ 0206EA58 0070a0e1
    mov      r6, r1                   @ 0206EA5C 0160a0e1
    mov      r5, r2                   @ 0206EA60 0250a0e1
    bl       thunk_0206ED94           @ 0206EA64 ca0000eb
    mov      r4, #0                   @ 0206EA68 0040a0e3
    strb     r4, [r0, #0x30]          @ 0206EA6C 3040c0e5
    bl       thunk_0206ED94           @ 0206EA70 c70000eb
    str      r7, [r0, #0x2c]          @ 0206EA74 2c7080e5
    bl       thunk_0206ED94           @ 0206EA78 c50000eb
    str      r6, [r0, #0x34]          @ 0206EA7C 346080e5
    bl       thunk_0206ED94           @ 0206EA80 c30000eb
    str      r5, [r0, #0x38]          @ 0206EA84 385080e5
    bl       thunk_0206ED94           @ 0206EA88 c10000eb
    str      r4, [r0, #0x20]          @ 0206EA8C 204080e5
    str      r4, [r0, #0x24]          @ 0206EA90 244080e5
    bl       os_get_tick              @ 0206EA94 e85ffeeb
    mov      r5, r1                   @ 0206EA98 0150a0e1
    mov      r4, r0                   @ 0206EA9C 0040a0e1
    bl       thunk_0206ED94           @ 0206EAA0 bb0000eb
    str      r4, [r0, #0x3c]          @ 0206EAA4 3c4080e5
    str      r5, [r0, #0x40]          @ 0206EAA8 405080e5
    bl       thunk_0206ED94           @ 0206EAAC b80000eb
    mov      r1, #1                   @ 0206EAB0 0110a0e3
    str      r1, [r0, #0x48]          @ 0206EAB4 481080e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0206EAB8 f880bde8

@ ======================================================================
@ sub_0206EABC  [arm]  addr=0x0206EABC size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, timer_0206EA54, sub_020659B8, sub_0206F744, sub_0206EB68
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EABC:
    .arm
    push     {r3, r4, r5, lr}         @ 0206EABC 38402de9
    bl       thunk_0206ED94           @ 0206EAC0 b30000eb
    ldr      r0, [r0, #0x48]          @ 0206EAC4 480090e5
    cmp      r0, #0                   @ 0206EAC8 000050e3
    moveq    r0, #0                   @ 0206EACC 0000a003
    popeq    {r3, r4, r5, pc}         @ 0206EAD0 3880bd08
    bl       thunk_0206ED94           @ 0206EAD4 ae0000eb
    ldr      r0, [r0, #0x44]          @ 0206EAD8 440090e5
    cmp      r0, #0                   @ 0206EADC 000050e3
    beq      loc_0206EB18             @ 0206EAE0 0c00000a
    bl       thunk_0206ED94           @ 0206EAE4 aa0000eb
    mov      r5, r0                   @ 0206EAE8 0050a0e1
    bl       thunk_0206ED94           @ 0206EAEC a80000eb
    mov      r4, r0                   @ 0206EAF0 0040a0e1
    bl       thunk_0206ED94           @ 0206EAF4 a60000eb
    mov      r2, r0                   @ 0206EAF8 0020a0e1
    ldr      r0, [r5, #0x2c]          @ 0206EAFC 2c0095e5
    ldr      r1, [r4, #0x34]          @ 0206EB00 341094e5
    ldr      r2, [r2, #0x38]          @ 0206EB04 382092e5
    bl       timer_0206EA54           @ 0206EB08 d1ffffeb
    bl       thunk_0206ED94           @ 0206EB0C a00000eb
    mov      r1, #0                   @ 0206EB10 0010a0e3
    str      r1, [r0, #0x44]          @ 0206EB14 441080e5
loc_0206EB18:
    bl       thunk_0206ED94           @ 0206EB18 9d0000eb
    ldr      r4, [r0, #0x2c]          @ 0206EB1C 2c4090e5
    cmp      r4, #0xff                @ 0206EB20 ff0054e3
    moveq    r0, #0                   @ 0206EB24 0000a003
    popeq    {r3, r4, r5, pc}         @ 0206EB28 3880bd08
    bl       sub_020659B8             @ 0206EB2C a1dbffeb
    cmp      r4, #0                   @ 0206EB30 000054e3
    cmpne    r0, #0                   @ 0206EB34 00005013
    bne      loc_0206EB48             @ 0206EB38 0200001a
    cmp      r4, #0                   @ 0206EB3C 000054e3
    cmpeq    r0, #0                   @ 0206EB40 00005003
    bne      loc_0206EB58             @ 0206EB44 0300001a
loc_0206EB48:
    mov      r0, #0                   @ 0206EB48 0000a0e3
    bl       sub_0206F744             @ 0206EB4C fc0200eb
    mov      r0, #1                   @ 0206EB50 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206EB54 3880bde8
loc_0206EB58:
    mov      r0, r4                   @ 0206EB58 0400a0e1
    bl       sub_0206EB68             @ 0206EB5C 010000eb
    mov      r0, #1                   @ 0206EB60 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206EB64 3880bde8

@ ======================================================================
@ sub_0206EB68  [arm]  addr=0x0206EB68 size=0x190  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206EE10, sub_0206F19C, sub_0206E71C, thunk_0206ED94, os_get_tick, thunk_02023F00, sub_0206ECF8, sub_0206F1D4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EB68:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0206EB68 f0412de9
    sub      sp, sp, #0x18            @ 0206EB6C 18d04de2
    mov      r6, r0                   @ 0206EB70 0060a0e1
    bl       sub_0206EE10             @ 0206EB74 a50000eb
    cmp      r0, #2                   @ 0206EB78 020050e3
    bne      loc_0206EB9C             @ 0206EB7C 0600001a
    bl       sub_0206F19C             @ 0206EB80 850100eb
    ldrb     r0, [r0, #0x16]          @ 0206EB84 1600d0e5
    mov      r1, r6                   @ 0206EB88 0610a0e1
    mov      r2, #0                   @ 0206EB8C 0020a0e3
    bl       sub_0206E71C             @ 0206EB90 e1feffeb
    add      sp, sp, #0x18            @ 0206EB94 18d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206EB98 f081bde8
loc_0206EB9C:
    bl       thunk_0206ED94           @ 0206EB9C 7c0000eb
    ldr      r0, [r0, #0x61c]         @ 0206EBA0 1c0690e5
    cmp      r0, #1                   @ 0206EBA4 010050e3
    addne    sp, sp, #0x18            @ 0206EBA8 18d08d12
    movne    r0, #1                   @ 0206EBAC 0100a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0206EBB0 f081bd18
    bl       thunk_0206ED94           @ 0206EBB4 760000eb
    ldrb     r0, [r0, #0x30]          @ 0206EBB8 3000d0e5
    cmp      r0, #0                   @ 0206EBBC 000050e3
    beq      loc_0206EC24             @ 0206EBC0 1700000a
    bl       os_get_tick              @ 0206EBC4 9c5ffeeb
    mov      r8, r0                   @ 0206EBC8 0080a0e1
    mov      r5, r1                   @ 0206EBCC 0150a0e1
    bl       thunk_0206ED94           @ 0206EBD0 6f0000eb
    mov      r7, r0                   @ 0206EBD4 0070a0e1
    bl       thunk_0206ED94           @ 0206EBD8 6d0000eb
    mov      r4, r0                   @ 0206EBDC 0040a0e1
    ldr      r0, [r7, #0x20]          @ 0206EBE0 200097e5
    ldr      r1, [r7, #0x24]          @ 0206EBE4 241097e5
    subs     r2, r8, r0               @ 0206EBE8 002058e0
    sbc      r0, r5, r1               @ 0206EBEC 0100c5e0
    lsl      r1, r0, #6               @ 0206EBF0 0013a0e1
    orr      r1, r1, r2, lsr #26      @ 0206EBF4 221d81e1
    lsl      r0, r2, #6               @ 0206EBF8 0203a0e1
    ldr      r2, [pc, #0x100]         @ 0206EBFC 00219fe5
    mov      r3, #0                   @ 0206EC00 0030a0e3
    bl       thunk_02023F00           @ 0206EC04 bdd4feeb
    ldr      r3, [r4, #0x7d0]         @ 0206EC08 d03794e5
    ldr      r2, [r4, #0x7cc]         @ 0206EC0C cc2794e5
    cmp      r1, r3                   @ 0206EC10 030051e1
    cmpeq    r0, r2                   @ 0206EC14 02005001
    addlo    sp, sp, #0x18            @ 0206EC18 18d08d32
    movlo    r0, #1                   @ 0206EC1C 0100a033
    poplo    {r4, r5, r6, r7, r8, pc} @ 0206EC20 f081bd38
loc_0206EC24:
    bl       os_get_tick              @ 0206EC24 845ffeeb
    mov      r4, r0                   @ 0206EC28 0040a0e1
    mov      r7, r1                   @ 0206EC2C 0170a0e1
    bl       thunk_0206ED94           @ 0206EC30 570000eb
    ldr      r2, [r0, #0x20]          @ 0206EC34 202090e5
    mov      r5, #0                   @ 0206EC38 0050a0e3
    ldr      r0, [r0, #0x24]          @ 0206EC3C 240090e5
    subs     r4, r4, r2               @ 0206EC40 024054e0
    sbc      r0, r7, r0               @ 0206EC44 0000c7e0
    lsl      r1, r0, #6               @ 0206EC48 0013a0e1
    ldr      r2, [pc, #0xb0]          @ 0206EC4C b0209fe5
    mov      r3, r5                   @ 0206EC50 0530a0e1
    orr      r1, r1, r4, lsr #26      @ 0206EC54 241d81e1
    lsl      r0, r4, #6               @ 0206EC58 0403a0e1
    bl       thunk_02023F00           @ 0206EC5C a7d4feeb
    ldr      r7, [pc, #0xa0]          @ 0206EC60 a0709fe5
    cmp      r1, #0                   @ 0206EC64 000051e3
    cmpeq    r0, r7                   @ 0206EC68 07005001
    bls      sub_0206ECF8             @ 0206EC6C 2100009a
    bl       sub_0206F19C             @ 0206EC70 490100eb
    mov      r8, r0                   @ 0206EC74 0080a0e1
    mov      r0, r5                   @ 0206EC78 0500a0e1
    bl       sub_0206F1D4             @ 0206EC7C 540100eb
    mov      r4, r0                   @ 0206EC80 0040a0e1
    bl       thunk_0206ED94           @ 0206EC84 420000eb
    ldr      r0, [r0, #0x678]         @ 0206EC88 780690e5
    add      r2, sp, #8               @ 0206EC8C 08208de2
    str      r0, [sp, #8]             @ 0206EC90 08008de5
    str      r6, [sp, #0x10]          @ 0206EC94 10608de5
    str      r5, [sp, #0xc]           @ 0206EC98 0c508de5
    ldrb     r3, [r8, #0x16]          @ 0206EC9C 1630d8e5
    mov      r1, #4                   @ 0206ECA0 0410a0e3
    mov      r0, #0x82                @ 0206ECA4 8200a0e3
    str      r3, [sp, #0x14]          @ 0206ECA8 14308de5
    str      r2, [sp]                 @ 0206ECAC 00208de5
    str      r1, [sp, #4]             @ 0206ECB0 04108de5
    ldrh     r3, [r4, #0xc]           @ 0206ECB4 bc30d4e1
    ldm      r4, {r1, r2}             @ 0206ECB8 060094e8
    bl       sub_02068D94             @ 0206ECBC 34e8ffeb
    bl       sub_0206A80C             @ 0206ECC0 d1eeffeb
    cmp      r0, #0                   @ 0206ECC4 000050e3
    addne    sp, sp, #0x18            @ 0206ECC8 18d08d12
    movne    r0, r5                   @ 0206ECCC 0500a011
    popne    {r4, r5, r6, r7, r8, pc} @ 0206ECD0 f081bd18
    bl       os_get_tick              @ 0206ECD4 585ffeeb
    mov      r4, r0                   @ 0206ECD8 0040a0e1
    mov      r6, r1                   @ 0206ECDC 0160a0e1
    bl       thunk_0206ED94           @ 0206ECE0 2b0000eb
    str      r4, [r0, #0x20]          @ 0206ECE4 204080e5
    str      r6, [r0, #0x24]          @ 0206ECE8 246080e5
    bl       thunk_0206ED94           @ 0206ECEC 280000eb
    str      r7, [r0, #0x7cc]         @ 0206ECF0 cc7780e5
    str      r5, [r0, #0x7d0]         @ 0206ECF4 d05780e5

@ ======================================================================
@ sub_0206ECF8  [arm]  addr=0x0206ECF8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206ECF8:
    .arm
    mov      r0, #1                   @ 0206ECF8 0100a0e3
    add      sp, sp, #0x18            @ 0206ECFC 18d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0206ED00 f081bde8
    .word    0x000082EA          @ 0206ED04
    .word    0x00000BB8          @ 0206ED08

@ ======================================================================
@ sub_0206ED0C  [arm]  addr=0x0206ED0C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064808, thunk_0206ED94
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206ED0C:
    .arm
    push     {r3, lr}                 @ 0206ED0C 08402de9
    bl       sub_02064808             @ 0206ED10 bcd6ffeb
    cmp      r0, #0                   @ 0206ED14 000050e3
    beq      loc_0206ED4C             @ 0206ED18 0b00000a
    bl       thunk_0206ED94           @ 0206ED1C 1c0000eb
    ldr      r0, [r0, #0x61c]         @ 0206ED20 1c0690e5
    cmp      r0, #0xd                 @ 0206ED24 0d0050e3
    beq      loc_0206ED3C             @ 0206ED28 0300000a
    bl       thunk_0206ED94           @ 0206ED2C 180000eb
    ldr      r0, [r0, #0x61c]         @ 0206ED30 1c0690e5
    cmp      r0, #0x16                @ 0206ED34 160050e3
    bne      loc_0206ED44             @ 0206ED38 0100001a
loc_0206ED3C:
    mov      r0, #1                   @ 0206ED3C 0100a0e3
    pop      {r3, pc}                 @ 0206ED40 0880bde8
loc_0206ED44:
    mov      r0, #0                   @ 0206ED44 0000a0e3
    pop      {r3, pc}                 @ 0206ED48 0880bde8
loc_0206ED4C:
    mov      r0, #1                   @ 0206ED4C 0100a0e3
    pop      {r3, pc}                 @ 0206ED50 0880bde8

@ ======================================================================
@ sub_0206ED54  [arm]  addr=0x0206ED54 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206ED54:
    .arm
    push     {r3, lr}                 @ 0206ED54 08402de9
    bl       thunk_0206ED94           @ 0206ED58 0d0000eb
    ldr      r0, [r0, #0x61c]         @ 0206ED5C 1c0690e5
    sub      r0, r0, #9               @ 0206ED60 090040e2
    cmp      r0, #2                   @ 0206ED64 020050e3
    movls    r0, #1                   @ 0206ED68 0100a093
    movhi    r0, #0                   @ 0206ED6C 0000a083
    pop      {r3, pc}                 @ 0206ED70 0880bde8

@ ======================================================================
@ timer_0206ED74  [arm]  addr=0x0206ED74 size=0x20  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick
@   - Called from 2 known site(s)
@ ======================================================================
timer_0206ED74:
    .arm
    push     {r4, lr}                 @ 0206ED74 10402de9
    ldr      r4, [pc, #0x10]          @ 0206ED78 10409fe5
    str      r0, [r4, #4]             @ 0206ED7C 040084e5
    bl       os_get_tick              @ 0206ED80 2d5ffeeb
    str      r0, [r4, #0x18]          @ 0206ED84 180084e5
    str      r1, [r4, #0x1c]          @ 0206ED88 1c1084e5
    pop      {r4, pc}                 @ 0206ED8C 1080bde8
    .word    0x02169110          @ 0206ED90

@ ======================================================================
@ thunk_0206ED94  [arm]  addr=0x0206ED94 size=0x10  category=timer (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 169 known site(s)
@ ======================================================================
thunk_0206ED94:
    .arm
    ldr      r0, [pc, #4]             @ 0206ED94 04009fe5
    ldr      r0, [r0, #4]             @ 0206ED98 040090e5
    bx       lr                       @ 0206ED9C 1eff2fe1
    .word    0x02169110          @ 0206EDA0

@ ======================================================================
@ timer_0206EDA4  [arm]  addr=0x0206EDA4 size=0x38  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0206F8E4
@   - Called from 31 known site(s)
@ ======================================================================
timer_0206EDA4:
    .arm
    push     {r4, lr}                 @ 0206EDA4 10402de9
    ldr      r1, [pc, #0x28]          @ 0206EDA8 28109fe5
    mov      r4, r0                   @ 0206EDAC 0040a0e1
    ldr      r0, [r1, #4]             @ 0206EDB0 040091e5
    ldr      r0, [r0, #0x61c]         @ 0206EDB4 1c0690e5
    cmp      r0, r4                   @ 0206EDB8 040050e1
    beq      loc_0206EDC8             @ 0206EDBC 0100000a
    mov      r1, r4                   @ 0206EDC0 0410a0e1
    bl       timer_0206F8E4           @ 0206EDC4 c60200eb
loc_0206EDC8:
    ldr      r0, [pc, #8]             @ 0206EDC8 08009fe5
    ldr      r0, [r0, #4]             @ 0206EDCC 040090e5
    str      r4, [r0, #0x61c]         @ 0206EDD0 1c4680e5
    pop      {r4, pc}                 @ 0206EDD4 1080bde8
    .word    0x02169110          @ 0206EDD8

@ ======================================================================
@ sub_0206EDDC  [arm]  addr=0x0206EDDC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0204C144
@   - Called from 3 known site(s)
@ ======================================================================
sub_0206EDDC:
    .arm
    push     {r3, lr}                 @ 0206EDDC 08402de9
    ldr      r1, [pc, #0x24]          @ 0206EDE0 24109fe5
    ldr      r1, [r1, #4]             @ 0206EDE4 041091e5
    strb     r0, [r1, #0x16]          @ 0206EDE8 1600c1e5
    bl       thunk_0206ED94           @ 0206EDEC e8ffffeb
    ldr      r0, [r0, #0x10]          @ 0206EDF0 100090e5
    cmp      r0, #0                   @ 0206EDF4 000050e3
    popeq    {r3, pc}                 @ 0206EDF8 0880bd08
    bl       thunk_0206ED94           @ 0206EDFC e4ffffeb
    ldr      r0, [r0, #0x10]          @ 0206EE00 100090e5
    bl       sub_0204C144             @ 0206EE04 ce74ffeb
    pop      {r3, pc}                 @ 0206EE08 0880bde8
    .word    0x02169110          @ 0206EE0C

@ ======================================================================
@ sub_0206EE10  [arm]  addr=0x0206EE10 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 8 known site(s)
@ ======================================================================
sub_0206EE10:
    .arm
    push     {r3, lr}                 @ 0206EE10 08402de9
    bl       thunk_0206ED94           @ 0206EE14 deffffeb
    ldrb     r0, [r0, #0x16]          @ 0206EE18 1600d0e5
    pop      {r3, pc}                 @ 0206EE1C 0880bde8

@ ======================================================================
@ sub_0206EE20  [arm]  addr=0x0206EE20 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EE20:
    .arm
    push     {r3, lr}                 @ 0206EE20 08402de9
    bl       thunk_0206ED94           @ 0206EE24 daffffeb
    ldr      r0, [r0, #0x7b0]         @ 0206EE28 b00790e5
    cmp      r0, #1                   @ 0206EE2C 010050e3
    movne    r0, #1                   @ 0206EE30 0100a013
    moveq    r0, #0                   @ 0206EE34 0000a003
    pop      {r3, pc}                 @ 0206EE38 0880bde8

@ ======================================================================
@ sub_0206EE3C  [arm]  addr=0x0206EE3C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206EE94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EE3C:
    .arm
    push     {r4, lr}                 @ 0206EE3C 10402de9
    mov      r4, #0                   @ 0206EE40 0040a0e3
    bl       sub_0206EE94             @ 0206EE44 120000eb
    cmp      r0, #0                   @ 0206EE48 000050e3
    pople    {r4, pc}                 @ 0206EE4C 1080bdd8

@ ======================================================================
@ timer_0206EE50  [arm]  addr=0x0206EE50 size=0x24  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, timer_020703E4, sub_0206EE94, timer_0206EE50
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206EE50:
    .arm
    mov      r0, r4                   @ 0206EE50 0400a0e1
    bl       sub_0206F1D4             @ 0206EE54 de0000eb
    ldrb     r0, [r0, #0x16]          @ 0206EE58 1600d0e5
    bl       timer_020703E4           @ 0206EE5C 600500eb
    add      r4, r4, #1               @ 0206EE60 014084e2
    bl       sub_0206EE94             @ 0206EE64 0a0000eb
    cmp      r4, r0                   @ 0206EE68 000054e1
    blt      timer_0206EE50           @ 0206EE6C f7ffffba
    pop      {r4, pc}                 @ 0206EE70 1080bde8

@ ======================================================================
@ sub_0206EE74  [arm]  addr=0x0206EE74 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, mi_cpu_fill8
@   - Called from 5 known site(s)
@ ======================================================================
sub_0206EE74:
    .arm
    push     {r3, lr}                 @ 0206EE74 08402de9
    bl       thunk_0206ED94           @ 0206EE78 c5ffffeb
    ldr      r2, [pc, #0xc]           @ 0206EE7C 0c209fe5
    add      r0, r0, #0x50            @ 0206EE80 500080e2
    mov      r1, #0                   @ 0206EE84 0010a0e3
    bl       mi_cpu_fill8             @ 0206EE88 3e64feeb
    pop      {r3, pc}                 @ 0206EE8C 0880bde8
    .word    0x00000504          @ 0206EE90

@ ======================================================================
@ sub_0206EE94  [arm]  addr=0x0206EE94 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 56 known site(s)
@ ======================================================================
sub_0206EE94:
    .arm
    push     {r3, lr}                 @ 0206EE94 08402de9
    bl       thunk_0206ED94           @ 0206EE98 bdffffeb
    ldr      r0, [r0, #0x50]          @ 0206EE9C 500090e5
    pop      {r3, pc}                 @ 0206EEA0 0880bde8

@ ======================================================================
@ sub_0206EEA4  [arm]  addr=0x0206EEA4 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: thunk_0206ED94, sub_0206EF1C
@   - Called from 5 known site(s)
@ ======================================================================
sub_0206EEA4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0206EEA4 f0412de9
    mov      r5, r0                   @ 0206EEA8 0050a0e1
    bl       thunk_0206ED94           @ 0206EEAC b8ffffeb
    ldr      r0, [r0, #0x50]          @ 0206EEB0 500090e5
    cmp      r0, #0x20                @ 0206EEB4 200050e3
    moveq    r0, #0                   @ 0206EEB8 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0206EEBC f081bd08
    bl       thunk_0206ED94           @ 0206EEC0 b3ffffeb
    ldr      r4, [r0, #0x50]          @ 0206EEC4 504090e5
    cmp      r4, #0                   @ 0206EEC8 000054e3
    ble      sub_0206EF1C             @ 0206EECC 120000da
    mov      r6, #0x28                @ 0206EED0 2860a0e3
    mov      r7, r6                   @ 0206EED4 0670a0e1
loc_0206EED8:
    bl       thunk_0206ED94           @ 0206EED8 adffffeb
    mov      r8, r0                   @ 0206EEDC 0080a0e1
    bl       thunk_0206ED94           @ 0206EEE0 abffffeb
    sub      r1, r4, #1               @ 0206EEE4 011044e2
    mla      r2, r4, r6, r8           @ 0206EEE8 948622e0
    mla      r0, r1, r7, r0           @ 0206EEEC 910720e0
    add      lr, r0, #0x54            @ 0206EEF0 54e080e2
    add      ip, r2, #0x54            @ 0206EEF4 54c082e2
    sub      r4, r4, #1               @ 0206EEF8 014044e2
    cmp      r4, #0                   @ 0206EEFC 000054e3
    ldm      lr!, {r0, r1, r2, r3}    @ 0206EF00 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206EF04 0f00ace8
    ldm      lr!, {r0, r1, r2, r3}    @ 0206EF08 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206EF0C 0f00ace8
    ldm      lr, {r0, r1}             @ 0206EF10 03009ee8
    stm      ip, {r0, r1}             @ 0206EF14 03008ce8
    bgt      loc_0206EED8             @ 0206EF18 eeffffca

@ ======================================================================
@ sub_0206EF1C  [arm]  addr=0x0206EF1C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EF1C:
    .arm
    bl       thunk_0206ED94           @ 0206EF1C 9cffffeb
    add      r4, r0, #0x54            @ 0206EF20 544080e2
    ldm      r5!, {r0, r1, r2, r3}    @ 0206EF24 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 0206EF28 0f00a4e8
    ldm      r5!, {r0, r1, r2, r3}    @ 0206EF2C 0f00b5e8
    stm      r4!, {r0, r1, r2, r3}    @ 0206EF30 0f00a4e8
    ldm      r5, {r0, r1}             @ 0206EF34 030095e8
    stm      r4, {r0, r1}             @ 0206EF38 030084e8
    bl       thunk_0206ED94           @ 0206EF3C 94ffffeb
    ldr      r1, [r0, #0x50]          @ 0206EF40 501090e5
    add      r1, r1, #1               @ 0206EF44 011081e2
    str      r1, [r0, #0x50]          @ 0206EF48 501080e5
    mov      r0, #1                   @ 0206EF4C 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0206EF50 f081bde8

@ ======================================================================
@ sub_0206EF54  [arm]  addr=0x0206EF54 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EF54:
    .arm
    push     {r3, r4, r5, lr}         @ 0206EF54 38402de9
    mov      r5, r0                   @ 0206EF58 0050a0e1
    bl       thunk_0206ED94           @ 0206EF5C 8cffffeb
    ldr      r0, [r0, #0x50]          @ 0206EF60 500090e5
    cmp      r0, #0x20                @ 0206EF64 200050e3
    moveq    r0, #0                   @ 0206EF68 0000a003
    popeq    {r3, r4, r5, pc}         @ 0206EF6C 3880bd08
    bl       thunk_0206ED94           @ 0206EF70 87ffffeb
    mov      r4, r0                   @ 0206EF74 0040a0e1
    bl       thunk_0206ED94           @ 0206EF78 85ffffeb
    ldr      r1, [r0, #0x50]          @ 0206EF7C 501090e5
    mov      r0, #0x28                @ 0206EF80 2800a0e3
    mla      r0, r1, r0, r4           @ 0206EF84 914020e0
    add      ip, r0, #0x54            @ 0206EF88 54c080e2
    ldm      r5!, {r0, r1, r2, r3}    @ 0206EF8C 0f00b5e8
    stm      ip!, {r0, r1, r2, r3}    @ 0206EF90 0f00ace8
    ldm      r5!, {r0, r1, r2, r3}    @ 0206EF94 0f00b5e8
    stm      ip!, {r0, r1, r2, r3}    @ 0206EF98 0f00ace8
    ldm      r5, {r0, r1}             @ 0206EF9C 030095e8
    stm      ip, {r0, r1}             @ 0206EFA0 03008ce8
    bl       thunk_0206ED94           @ 0206EFA4 7affffeb
    ldr      r1, [r0, #0x50]          @ 0206EFA8 501090e5
    add      r1, r1, #1               @ 0206EFAC 011081e2
    str      r1, [r0, #0x50]          @ 0206EFB0 501080e5
    mov      r0, #1                   @ 0206EFB4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206EFB8 3880bde8

@ ======================================================================
@ sub_0206EFBC  [arm]  addr=0x0206EFBC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F018
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EFBC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206EFBC f8402de9
    mov      r5, r0                   @ 0206EFC0 0050a0e1
    bl       thunk_0206ED94           @ 0206EFC4 72ffffeb
    ldr      r0, [r0, #0x50]          @ 0206EFC8 500090e5
    cmp      r0, #0                   @ 0206EFCC 000050e3
    moveq    r0, #0                   @ 0206EFD0 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206EFD4 f880bd08
    mov      r4, #0                   @ 0206EFD8 0040a0e3
    bl       thunk_0206ED94           @ 0206EFDC 6cffffeb
    ldr      r0, [r0, #0x50]          @ 0206EFE0 500090e5
    cmp      r0, #0                   @ 0206EFE4 000050e3
    ble      sub_0206F018             @ 0206EFE8 0a0000da
    mov      r6, #0x28                @ 0206EFEC 2860a0e3

@ ======================================================================
@ sub_0206EFF0  [arm]  addr=0x0206EFF0 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206EFF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206EFF0:
    .arm
    bl       thunk_0206ED94           @ 0206EFF0 67ffffeb
    mla      r0, r4, r6, r0           @ 0206EFF4 940620e0
    ldrb     r0, [r0, #0x6a]          @ 0206EFF8 6a00d0e5
    cmp      r5, r0                   @ 0206EFFC 000055e1
    beq      sub_0206F018             @ 0206F000 0400000a
    add      r4, r4, #1               @ 0206F004 014084e2
    bl       thunk_0206ED94           @ 0206F008 61ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F00C 500090e5
    cmp      r4, r0                   @ 0206F010 000054e1
    blt      sub_0206EFF0             @ 0206F014 f5ffffba

@ ======================================================================
@ sub_0206F018  [arm]  addr=0x0206F018 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F018:
    .arm
    bl       thunk_0206ED94           @ 0206F018 5dffffeb
    ldr      r0, [r0, #0x50]          @ 0206F01C 500090e5
    cmp      r4, r0                   @ 0206F020 000054e1
    moveq    r0, #0                   @ 0206F024 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206F028 f880bd08
    bl       thunk_0206ED94           @ 0206F02C 58ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F030 500090e5
    sub      r0, r0, #1               @ 0206F034 010040e2
    cmp      r4, r0                   @ 0206F038 000054e1
    bge      loc_0206F094             @ 0206F03C 140000aa
    mov      r5, #0x28                @ 0206F040 2850a0e3
    mov      r6, r5                   @ 0206F044 0560a0e1

@ ======================================================================
@ sub_0206F048  [arm]  addr=0x0206F048 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F048
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F048:
    .arm
    bl       thunk_0206ED94           @ 0206F048 51ffffeb
    mov      r7, r0                   @ 0206F04C 0070a0e1
    bl       thunk_0206ED94           @ 0206F050 4fffffeb
    mla      r1, r4, r5, r7           @ 0206F054 947521e0
    add      r4, r4, #1               @ 0206F058 014084e2
    mla      r0, r4, r6, r0           @ 0206F05C 940620e0
    add      lr, r0, #0x54            @ 0206F060 54e080e2
    add      ip, r1, #0x54            @ 0206F064 54c081e2
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F068 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F06C 0f00ace8
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F070 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F074 0f00ace8
    ldm      lr, {r0, r1}             @ 0206F078 03009ee8
    stm      ip, {r0, r1}             @ 0206F07C 03008ce8
    bl       thunk_0206ED94           @ 0206F080 43ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F084 500090e5
    sub      r0, r0, #1               @ 0206F088 010040e2
    cmp      r4, r0                   @ 0206F08C 000054e1
    blt      sub_0206F048             @ 0206F090 ecffffba
loc_0206F094:
    bl       thunk_0206ED94           @ 0206F094 3effffeb
    ldr      r1, [r0, #0x50]          @ 0206F098 501090e5
    sub      r1, r1, #1               @ 0206F09C 011041e2
    str      r1, [r0, #0x50]          @ 0206F0A0 501080e5
    mov      r0, #1                   @ 0206F0A4 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F0A8 f880bde8

@ ======================================================================
@ sub_0206F0AC  [arm]  addr=0x0206F0AC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F108
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F0AC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206F0AC f8402de9
    mov      r5, r0                   @ 0206F0B0 0050a0e1
    bl       thunk_0206ED94           @ 0206F0B4 36ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F0B8 500090e5
    cmp      r0, #0                   @ 0206F0BC 000050e3
    moveq    r0, #0                   @ 0206F0C0 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206F0C4 f880bd08
    mov      r4, #0                   @ 0206F0C8 0040a0e3
    bl       thunk_0206ED94           @ 0206F0CC 30ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F0D0 500090e5
    cmp      r0, #0                   @ 0206F0D4 000050e3
    ble      sub_0206F108             @ 0206F0D8 0a0000da
    mov      r6, #0x28                @ 0206F0DC 2860a0e3

@ ======================================================================
@ sub_0206F0E0  [arm]  addr=0x0206F0E0 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F0E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F0E0:
    .arm
    bl       thunk_0206ED94           @ 0206F0E0 2bffffeb
    mla      r0, r4, r6, r0           @ 0206F0E4 940620e0
    ldr      r0, [r0, #0x54]          @ 0206F0E8 540090e5
    cmp      r5, r0                   @ 0206F0EC 000055e1
    beq      sub_0206F108             @ 0206F0F0 0400000a
    add      r4, r4, #1               @ 0206F0F4 014084e2
    bl       thunk_0206ED94           @ 0206F0F8 25ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F0FC 500090e5
    cmp      r4, r0                   @ 0206F100 000054e1
    blt      sub_0206F0E0             @ 0206F104 f5ffffba

@ ======================================================================
@ sub_0206F108  [arm]  addr=0x0206F108 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F108:
    .arm
    bl       thunk_0206ED94           @ 0206F108 21ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F10C 500090e5
    cmp      r4, r0                   @ 0206F110 000054e1
    moveq    r0, #0                   @ 0206F114 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206F118 f880bd08
    bl       thunk_0206ED94           @ 0206F11C 1cffffeb
    ldr      r0, [r0, #0x50]          @ 0206F120 500090e5
    sub      r0, r0, #1               @ 0206F124 010040e2
    cmp      r4, r0                   @ 0206F128 000054e1
    bge      loc_0206F184             @ 0206F12C 140000aa
    mov      r5, #0x28                @ 0206F130 2850a0e3
    mov      r6, r5                   @ 0206F134 0560a0e1

@ ======================================================================
@ sub_0206F138  [arm]  addr=0x0206F138 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F138
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F138:
    .arm
    bl       thunk_0206ED94           @ 0206F138 15ffffeb
    mov      r7, r0                   @ 0206F13C 0070a0e1
    bl       thunk_0206ED94           @ 0206F140 13ffffeb
    mla      r1, r4, r5, r7           @ 0206F144 947521e0
    add      r4, r4, #1               @ 0206F148 014084e2
    mla      r0, r4, r6, r0           @ 0206F14C 940620e0
    add      lr, r0, #0x54            @ 0206F150 54e080e2
    add      ip, r1, #0x54            @ 0206F154 54c081e2
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F158 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F15C 0f00ace8
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F160 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F164 0f00ace8
    ldm      lr, {r0, r1}             @ 0206F168 03009ee8
    stm      ip, {r0, r1}             @ 0206F16C 03008ce8
    bl       thunk_0206ED94           @ 0206F170 07ffffeb
    ldr      r0, [r0, #0x50]          @ 0206F174 500090e5
    sub      r0, r0, #1               @ 0206F178 010040e2
    cmp      r4, r0                   @ 0206F17C 000054e1
    blt      sub_0206F138             @ 0206F180 ecffffba
loc_0206F184:
    bl       thunk_0206ED94           @ 0206F184 02ffffeb
    ldr      r1, [r0, #0x50]          @ 0206F188 501090e5
    sub      r1, r1, #1               @ 0206F18C 011041e2
    str      r1, [r0, #0x50]          @ 0206F190 501080e5
    mov      r0, #1                   @ 0206F194 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F198 f880bde8

@ ======================================================================
@ sub_0206F19C  [arm]  addr=0x0206F19C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F204
@   - Called from 10 known site(s)
@ ======================================================================
sub_0206F19C:
    .arm
    push     {r3, lr}                 @ 0206F19C 08402de9
    bl       thunk_0206ED94           @ 0206F1A0 fbfeffeb
    ldr      r0, [r0, #0x678]         @ 0206F1A4 780690e5
    bl       sub_0206F204             @ 0206F1A8 150000eb
    pop      {r3, pc}                 @ 0206F1AC 0880bde8

@ ======================================================================
@ sub_0206F1B0  [arm]  addr=0x0206F1B0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 3 known site(s)
@ ======================================================================
sub_0206F1B0:
    .arm
    push     {r3, lr}                 @ 0206F1B0 08402de9
    bl       thunk_0206ED94           @ 0206F1B4 f6feffeb
    ldr      r0, [r0, #0x50]          @ 0206F1B8 500090e5
    cmp      r0, #1                   @ 0206F1BC 010050e3
    movlt    r0, #0                   @ 0206F1C0 0000a0b3
    poplt    {r3, pc}                 @ 0206F1C4 0880bdb8
    bl       thunk_0206ED94           @ 0206F1C8 f1feffeb
    add      r0, r0, #0x54            @ 0206F1CC 540080e2
    pop      {r3, pc}                 @ 0206F1D0 0880bde8

@ ======================================================================
@ sub_0206F1D4  [arm]  addr=0x0206F1D4 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94
@   - Called from 29 known site(s)
@ ======================================================================
sub_0206F1D4:
    .arm
    push     {r4, lr}                 @ 0206F1D4 10402de9
    mov      r4, r0                   @ 0206F1D8 0040a0e1
    bl       thunk_0206ED94           @ 0206F1DC ecfeffeb
    ldr      r0, [r0, #0x50]          @ 0206F1E0 500090e5
    cmp      r4, r0                   @ 0206F1E4 000054e1
    movge    r0, #0                   @ 0206F1E8 0000a0a3
    popge    {r4, pc}                 @ 0206F1EC 1080bda8
    bl       thunk_0206ED94           @ 0206F1F0 e7feffeb
    add      r1, r0, #0x54            @ 0206F1F4 541080e2
    mov      r0, #0x28                @ 0206F1F8 2800a0e3
    mla      r0, r4, r0, r1           @ 0206F1FC 941020e0
    pop      {r4, pc}                 @ 0206F200 1080bde8

@ ======================================================================
@ sub_0206F204  [arm]  addr=0x0206F204 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F260
@   - Called from 13 known site(s)
@ ======================================================================
sub_0206F204:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206F204 f8402de9
    mov      r4, r0                   @ 0206F208 0040a0e1
    mov      r6, #0                   @ 0206F20C 0060a0e3
    bl       thunk_0206ED94           @ 0206F210 dffeffeb
    ldr      r0, [r0, #0x50]          @ 0206F214 500090e5
    cmp      r0, #0                   @ 0206F218 000050e3
    ble      sub_0206F260             @ 0206F21C 0f0000da
    mov      r5, #0x28                @ 0206F220 2850a0e3

@ ======================================================================
@ sub_0206F224  [arm]  addr=0x0206F224 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F224
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F224:
    .arm
    mul      r7, r6, r5               @ 0206F224 960507e0
    bl       thunk_0206ED94           @ 0206F228 d9feffeb
    add      r0, r0, r7               @ 0206F22C 070080e0
    ldr      r0, [r0, #0x54]          @ 0206F230 540090e5
    cmp      r4, r0                   @ 0206F234 000054e1
    bne      loc_0206F24C             @ 0206F238 0300001a
    bl       thunk_0206ED94           @ 0206F23C d4feffeb
    add      r0, r0, #0x54            @ 0206F240 540080e2
    add      r0, r0, r7               @ 0206F244 070080e0
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F248 f880bde8
loc_0206F24C:
    add      r6, r6, #1               @ 0206F24C 016086e2
    bl       thunk_0206ED94           @ 0206F250 cffeffeb
    ldr      r0, [r0, #0x50]          @ 0206F254 500090e5
    cmp      r6, r0                   @ 0206F258 000056e1
    blt      sub_0206F224             @ 0206F25C f0ffffba

@ ======================================================================
@ sub_0206F260  [arm]  addr=0x0206F260 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F260:
    .arm
    mov      r0, #0                   @ 0206F260 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F264 f880bde8

@ ======================================================================
@ sub_0206F268  [arm]  addr=0x0206F268 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F2C4
@   - Called from 6 known site(s)
@ ======================================================================
sub_0206F268:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206F268 f8402de9
    mov      r4, r0                   @ 0206F26C 0040a0e1
    mov      r6, #0                   @ 0206F270 0060a0e3
    bl       thunk_0206ED94           @ 0206F274 c6feffeb
    ldr      r0, [r0, #0x50]          @ 0206F278 500090e5
    cmp      r0, #0                   @ 0206F27C 000050e3
    ble      sub_0206F2C4             @ 0206F280 0f0000da
    mov      r5, #0x28                @ 0206F284 2850a0e3

@ ======================================================================
@ sub_0206F288  [arm]  addr=0x0206F288 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F288
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F288:
    .arm
    mul      r7, r6, r5               @ 0206F288 960507e0
    bl       thunk_0206ED94           @ 0206F28C c0feffeb
    add      r0, r0, r7               @ 0206F290 070080e0
    ldrb     r0, [r0, #0x6a]          @ 0206F294 6a00d0e5
    cmp      r4, r0                   @ 0206F298 000054e1
    bne      loc_0206F2B0             @ 0206F29C 0300001a
    bl       thunk_0206ED94           @ 0206F2A0 bbfeffeb
    add      r0, r0, #0x54            @ 0206F2A4 540080e2
    add      r0, r0, r7               @ 0206F2A8 070080e0
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F2AC f880bde8
loc_0206F2B0:
    add      r6, r6, #1               @ 0206F2B0 016086e2
    bl       thunk_0206ED94           @ 0206F2B4 b6feffeb
    ldr      r0, [r0, #0x50]          @ 0206F2B8 500090e5
    cmp      r6, r0                   @ 0206F2BC 000056e1
    blt      sub_0206F288             @ 0206F2C0 f0ffffba

@ ======================================================================
@ sub_0206F2C4  [arm]  addr=0x0206F2C4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F2C4:
    .arm
    mov      r0, #0                   @ 0206F2C4 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F2C8 f880bde8

@ ======================================================================
@ sub_0206F2CC  [arm]  addr=0x0206F2CC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F2CC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206F2CC f8402de9
    bl       thunk_0206ED94           @ 0206F2D0 affeffeb
    ldr      r0, [r0, #0x50]          @ 0206F2D4 500090e5
    cmp      r0, #0x20                @ 0206F2D8 200050e3
    moveq    r0, #0xff                @ 0206F2DC ff00a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206F2E0 f880bd08
    mov      r5, #0                   @ 0206F2E4 0050a0e3
    mov      r4, r5                   @ 0206F2E8 0540a0e1
    mov      r7, #0x28                @ 0206F2EC 2870a0e3

@ ======================================================================
@ sub_0206F2F0  [arm]  addr=0x0206F2F0 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F32C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F2F0:
    .arm
    mov      r6, r4                   @ 0206F2F0 0460a0e1
    bl       thunk_0206ED94           @ 0206F2F4 a6feffeb
    ldr      r0, [r0, #0x50]          @ 0206F2F8 500090e5
    cmp      r0, #0                   @ 0206F2FC 000050e3
    ble      sub_0206F32C             @ 0206F300 090000da

@ ======================================================================
@ sub_0206F304  [arm]  addr=0x0206F304 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0206ED94, sub_0206F304
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F304:
    .arm
    bl       thunk_0206ED94           @ 0206F304 a2feffeb
    mla      r0, r6, r7, r0           @ 0206F308 960720e0
    ldrb     r0, [r0, #0x6a]          @ 0206F30C 6a00d0e5
    cmp      r5, r0                   @ 0206F310 000055e1
    beq      sub_0206F32C             @ 0206F314 0400000a
    add      r6, r6, #1               @ 0206F318 016086e2
    bl       thunk_0206ED94           @ 0206F31C 9cfeffeb
    ldr      r0, [r0, #0x50]          @ 0206F320 500090e5
    cmp      r6, r0                   @ 0206F324 000056e1
    blt      sub_0206F304             @ 0206F328 f5ffffba

@ ======================================================================
@ sub_0206F32C  [arm]  addr=0x0206F32C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F2F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F32C:
    .arm
    bl       thunk_0206ED94           @ 0206F32C 98feffeb
    ldr      r0, [r0, #0x50]          @ 0206F330 500090e5
    cmp      r6, r0                   @ 0206F334 000056e1
    moveq    r0, r5                   @ 0206F338 0500a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206F33C f880bd08
    add      r0, r5, #1               @ 0206F340 010085e2
    and      r5, r0, #0xff            @ 0206F344 ff5000e2
    cmp      r5, #0x20                @ 0206F348 200055e3
    blo      sub_0206F2F0             @ 0206F34C e7ffff3a
    mov      r0, #0xff                @ 0206F350 ff00a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0206F354 f880bde8

@ ======================================================================
@ sub_0206F358  [arm]  addr=0x0206F358 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F204, sub_0206F19C, sub_020648F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F358:
    .arm
    push     {r4, lr}                 @ 0206F358 10402de9
    bl       sub_0206F204             @ 0206F35C a8ffffeb
    movs     r4, r0                   @ 0206F360 0040b0e1
    moveq    r0, #0                   @ 0206F364 0000a003
    popeq    {r4, pc}                 @ 0206F368 1080bd08
    bl       sub_0206F19C             @ 0206F36C 8affffeb
    cmp      r4, r0                   @ 0206F370 000054e1
    moveq    r0, #0                   @ 0206F374 0000a003
    popeq    {r4, pc}                 @ 0206F378 1080bd08
    ldrb     r0, [r4, #0x16]          @ 0206F37C 1600d4e5
    bl       sub_020648F4             @ 0206F380 5bd5ffeb
    cmp      r0, #0                   @ 0206F384 000050e3
    moveq    r0, #1                   @ 0206F388 0100a003
    movne    r0, #0                   @ 0206F38C 0000a013
    pop      {r4, pc}                 @ 0206F390 1080bde8

@ ======================================================================
@ sub_0206F394  [arm]  addr=0x0206F394 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F3C4
@   - Called from 16 known site(s)
@ ======================================================================
sub_0206F394:
    .arm
    push     {r3, lr}                 @ 0206F394 08402de9
    bl       thunk_0206ED94           @ 0206F398 7dfeffeb
    add      r0, r0, #0x154           @ 0206F39C 550f80e2
    add      r0, r0, #0x400           @ 0206F3A0 010b80e2
    bl       sub_0206F3C4             @ 0206F3A4 060000eb
    pop      {r3, pc}                 @ 0206F3A8 0880bde8

@ ======================================================================
@ sub_0206F3AC  [arm]  addr=0x0206F3AC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F3D8
@   - Called from 11 known site(s)
@ ======================================================================
sub_0206F3AC:
    .arm
    push     {r3, lr}                 @ 0206F3AC 08402de9
    bl       thunk_0206ED94           @ 0206F3B0 77feffeb
    add      r0, r0, #0x154           @ 0206F3B4 550f80e2
    add      r0, r0, #0x400           @ 0206F3B8 010b80e2
    bl       sub_0206F3D8             @ 0206F3BC 050000eb
    pop      {r3, pc}                 @ 0206F3C0 0880bde8

@ ======================================================================
@ sub_0206F3C4  [arm]  addr=0x0206F3C4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F3C4:
    .arm
    ldr      ip, [pc, #8]             @ 0206F3C4 08c09fe5 | func pointer
    mov      r1, #0                   @ 0206F3C8 0010a0e3
    mov      r2, #0x28                @ 0206F3CC 2820a0e3
    bx       ip                       @ 0206F3D0 1cff2fe1
    .word    0x02007F88          @ 0206F3D4 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_0206F3D8  [arm]  addr=0x0206F3D8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F3D8:
    .arm
    ldr      r0, [r0]                 @ 0206F3D8 000090e5
    cmp      r0, #0                   @ 0206F3DC 000050e3
    movne    r0, #1                   @ 0206F3E0 0100a013
    moveq    r0, #0                   @ 0206F3E4 0000a003
    bx       lr                       @ 0206F3E8 1eff2fe1

@ ======================================================================
@ timer_0206F3EC  [arm]  addr=0x0206F3EC size=0x44  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0206F19C, os_get_tick, sub_0206EE94, sub_0206F470
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206F3EC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0206F3EC f0472de9
    bl       sub_0206F19C             @ 0206F3F0 69ffffeb
    mov      r5, r0                   @ 0206F3F4 0050a0e1
    bl       os_get_tick              @ 0206F3F8 8f5dfeeb
    ldr      r2, [pc, #0xbc]          @ 0206F3FC bc209fe5
    mov      r4, #0                   @ 0206F400 0040a0e3
    mov      r8, r1                   @ 0206F404 0180a0e1
    adds     r7, r0, r2               @ 0206F408 027090e0
    mov      r6, r4                   @ 0206F40C 0460a0e1
    adc      r8, r8, #0               @ 0206F410 0080a8e2
    bl       sub_0206EE94             @ 0206F414 9efeffeb
    cmp      r0, #2                   @ 0206F418 020050e3
    ble      sub_0206F470             @ 0206F41C 130000da
    mov      sl, #1                   @ 0206F420 01a0a0e3
    bl       sub_0206EE94             @ 0206F424 9afeffeb
    cmp      r0, #1                   @ 0206F428 010050e3
    ble      sub_0206F470             @ 0206F42C 0f0000da

@ ======================================================================
@ sub_0206F430  [arm]  addr=0x0206F430 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206F1D4, sub_020648F4, sub_0206EE94, sub_0206F430
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F430:
    .arm
    mov      r0, sl                   @ 0206F430 0a00a0e1
    bl       sub_0206F1D4             @ 0206F434 66ffffeb
    mov      sb, r0                   @ 0206F438 0090a0e1
    cmp      r5, sb                   @ 0206F43C 090055e1
    moveq    r6, sl                   @ 0206F440 0a60a001
    beq      loc_0206F460             @ 0206F444 0500000a
    ldrb     r0, [sb, #0x16]          @ 0206F448 1600d9e5
    bl       sub_020648F4             @ 0206F44C 28d5ffeb
    ldrb     r0, [sb, #0x16]          @ 0206F450 1600d9e5
    bl       sub_020648F4             @ 0206F454 26d5ffeb
    cmp      r0, #0                   @ 0206F458 000050e3
    addne    r4, r4, #1               @ 0206F45C 01408412
loc_0206F460:
    add      sl, sl, #1               @ 0206F460 01a08ae2
    bl       sub_0206EE94             @ 0206F464 8afeffeb
    cmp      sl, r0                   @ 0206F468 00005ae1
    blt      sub_0206F430             @ 0206F46C efffffba

@ ======================================================================
@ sub_0206F470  [arm]  addr=0x0206F470 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0206EE94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F470:
    .arm
    ldr      r0, [pc, #0x48]          @ 0206F470 48009fe5
    asr      r1, r4, #0x1f            @ 0206F474 c41fa0e1
    umull    r3, r2, r4, r0           @ 0206F478 943082e0
    mla      r2, r1, r0, r2           @ 0206F47C 912022e0
    adds     r5, r7, r3               @ 0206F480 035097e0
    adc      r4, r8, r2               @ 0206F484 0240a8e0
    bl       sub_0206EE94             @ 0206F488 81feffeb
    sub      r1, r0, #1               @ 0206F48C 011040e2
    ldr      r0, [pc, #0x2c]          @ 0206F490 2c009fe5
    sub      r1, r1, r6               @ 0206F494 061041e0
    mul      r2, r1, r0               @ 0206F498 910002e0
    ldr      r0, [pc, #0x24]          @ 0206F49C 24009fe5
    asr      r1, r2, #0x1f            @ 0206F4A0 c21fa0e1
    umull    r6, r3, r2, r0           @ 0206F4A4 926083e0
    mla      r3, r1, r0, r3           @ 0206F4A8 913023e0
    lsr      r0, r6, #6               @ 0206F4AC 2603a0e1
    orr      r0, r0, r3, lsl #26      @ 0206F4B0 030d80e1
    adds     r0, r5, r0               @ 0206F4B4 000095e0
    adc      r1, r4, r3, lsr #6       @ 0206F4B8 2313a4e0
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0206F4BC f087bde8
    .word    0x0017F898          @ 0206F4C0
    .word    0x00001770          @ 0206F4C4
    .word    0x000082EA          @ 0206F4C8

@ ======================================================================
@ sub_0206F4CC  [arm]  addr=0x0206F4CC size=0x170  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0206F3AC, mi_cpu_fill8, format_0204B110, sub_0206ADD0, sub_0206A80C, sub_0206F394
@   - Called from 7 known site(s)
@ ======================================================================
sub_0206F4CC:
    .arm
    push     {r3, r4, r5, lr}         @ 0206F4CC 38402de9
    mov      r4, #0                   @ 0206F4D0 0040a0e3
    bl       thunk_0206ED94           @ 0206F4D4 2efeffeb
    ldr      r0, [r0, #0x5a4]         @ 0206F4D8 a40590e5
    cmp      r0, #0                   @ 0206F4DC 000050e3
    moveq    r0, r4                   @ 0206F4E0 0400a001
    popeq    {r3, r4, r5, pc}         @ 0206F4E4 3880bd08
    bl       thunk_0206ED94           @ 0206F4E8 29feffeb
    str      r4, [r0, #0x5a4]         @ 0206F4EC a44580e5
    bl       thunk_0206ED94           @ 0206F4F0 27feffeb
    mov      r5, r0                   @ 0206F4F4 0050a0e1
    bl       thunk_0206ED94           @ 0206F4F8 25feffeb
    ldr      r0, [r0, #0x61c]         @ 0206F4FC 1c0690e5
    str      r0, [r5, #0x5a8]         @ 0206F500 a80585e5
    bl       sub_0206F3AC             @ 0206F504 a8ffffeb
    cmp      r0, #0                   @ 0206F508 000050e3
    beq      loc_0206F548             @ 0206F50C 0d00000a
    bl       thunk_0206ED94           @ 0206F510 1ffeffeb
    mov      r5, r0                   @ 0206F514 0050a0e1
    bl       thunk_0206ED94           @ 0206F518 1dfeffeb
    add      r0, r0, #0x154           @ 0206F51C 550f80e2
    add      r1, r5, #0x1ac           @ 0206F520 6b1f85e2
    add      lr, r0, #0x400           @ 0206F524 01eb80e2
    add      ip, r1, #0x400           @ 0206F528 01cb81e2
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F52C 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F530 0f00ace8
    ldm      lr!, {r0, r1, r2, r3}    @ 0206F534 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0206F538 0f00ace8
    ldm      lr, {r0, r1}             @ 0206F53C 03009ee8
    stm      ip, {r0, r1}             @ 0206F540 03008ce8
    b        loc_0206F560             @ 0206F544 050000ea
loc_0206F548:
    bl       thunk_0206ED94           @ 0206F548 11feffeb
    add      r0, r0, #0x1ac           @ 0206F54C 6b0f80e2
    mov      r1, r4                   @ 0206F550 0410a0e1
    add      r0, r0, #0x400           @ 0206F554 010b80e2
    mov      r2, #0x28                @ 0206F558 2820a0e3
    bl       mi_cpu_fill8             @ 0206F55C 8962feeb
loc_0206F560:
    bl       thunk_0206ED94           @ 0206F560 0bfeffeb
    ldr      r0, [r0, #0x618]         @ 0206F564 180690e5
    cmp      r0, #0                   @ 0206F568 000050e3
    beq      loc_0206F5A0             @ 0206F56C 0b00000a
    bl       thunk_0206ED94           @ 0206F570 07feffeb
    ldr      r0, [r0, #0x618]         @ 0206F574 180690e5
    bl       format_0204B110          @ 0206F578 e46effeb
    bl       thunk_0206ED94           @ 0206F57C 04feffeb
    str      r4, [r0, #0x618]         @ 0206F580 184680e5
    bl       thunk_0206ED94           @ 0206F584 02feffeb
    strb     r4, [r0, #0x5f8]         @ 0206F588 f845c0e5
    bl       thunk_0206ED94           @ 0206F58C 00feffeb
    str      r4, [r0, #0x5fc]         @ 0206F590 fc4580e5
    bl       thunk_0206ED94           @ 0206F594 fefdffeb
    str      r4, [r0, #0x600]         @ 0206F598 004680e5
    str      r4, [r0, #0x604]         @ 0206F59C 044680e5
loc_0206F5A0:
    bl       thunk_0206ED94           @ 0206F5A0 fbfdffeb
    ldr      r0, [r0, #0x61c]         @ 0206F5A4 1c0690e5
    cmp      r0, #3                   @ 0206F5A8 030050e3
    beq      loc_0206F5F0             @ 0206F5AC 0f00000a
    bl       thunk_0206ED94           @ 0206F5B0 f7fdffeb
    ldr      r0, [r0, #0x61c]         @ 0206F5B4 1c0690e5
    cmp      r0, #5                   @ 0206F5B8 050050e3
    beq      loc_0206F5F0             @ 0206F5BC 0b00000a
    bl       thunk_0206ED94           @ 0206F5C0 f3fdffeb
    ldr      r0, [r0, #0x61c]         @ 0206F5C4 1c0690e5
    cmp      r0, #6                   @ 0206F5C8 060050e3
    beq      loc_0206F5F0             @ 0206F5CC 0700000a
    bl       thunk_0206ED94           @ 0206F5D0 effdffeb
    ldr      r0, [r0, #0x61c]         @ 0206F5D4 1c0690e5
    cmp      r0, #0xe                 @ 0206F5D8 0e0050e3
    beq      loc_0206F5F0             @ 0206F5DC 0300000a
    bl       thunk_0206ED94           @ 0206F5E0 ebfdffeb
    ldr      r0, [r0, #0x61c]         @ 0206F5E4 1c0690e5
    cmp      r0, #0xf                 @ 0206F5E8 0f0050e3
    bne      loc_0206F630             @ 0206F5EC 0f00001a
loc_0206F5F0:
    bl       thunk_0206ED94           @ 0206F5F0 e7fdffeb
    ldr      r0, [r0, #0x67c]         @ 0206F5F4 7c0690e5
    cmp      r0, #0                   @ 0206F5F8 000050e3
    beq      loc_0206F620             @ 0206F5FC 0700000a
    mov      r0, #0                   @ 0206F600 0000a0e3
    bl       sub_0206ADD0             @ 0206F604 f1edffeb
    bl       sub_0206A80C             @ 0206F608 7fecffeb
    cmp      r0, #0                   @ 0206F60C 000050e3
    beq      loc_0206F620             @ 0206F610 0200000a
    bl       sub_0206F394             @ 0206F614 5effffeb
    mov      r0, #1                   @ 0206F618 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206F61C 3880bde8
loc_0206F620:
    bl       thunk_0206ED94           @ 0206F620 dbfdffeb
    strb     r4, [r0, #0x18]          @ 0206F624 1840c0e5
    bl       thunk_0206ED94           @ 0206F628 d9fdffeb
    str      r4, [r0, #0x5dc]         @ 0206F62C dc4580e5
loc_0206F630:
    bl       sub_0206F394             @ 0206F630 57ffffeb
    mov      r0, #1                   @ 0206F634 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0206F638 3880bde8

@ ======================================================================
@ sub_0206F63C  [arm]  addr=0x0206F63C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F63C:
    .arm
    push     {r3, lr}                 @ 0206F63C 08402de9
    bl       thunk_0206ED94           @ 0206F640 d3fdffeb
    ldr      r0, [r0, #0x7c4]         @ 0206F644 c40790e5
    pop      {r3, pc}                 @ 0206F648 0880bde8

@ ======================================================================
@ sub_0206F64C  [arm]  addr=0x0206F64C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02064808, sub_0206F63C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206F64C:
    .arm
    push     {r3, lr}                 @ 0206F64C 08402de9
    bl       thunk_0206ED94           @ 0206F650 cffdffeb
    ldr      r0, [r0, #0x7d4]         @ 0206F654 d40790e5
    cmp      r0, #0                   @ 0206F658 000050e3
    moveq    r0, #0                   @ 0206F65C 0000a003
    popeq    {r3, pc}                 @ 0206F660 0880bd08
    bl       sub_02064808             @ 0206F664 67d4ffeb
    cmp      r0, #0                   @ 0206F668 000050e3
    beq      loc_0206F6B0             @ 0206F66C 0f00000a
    bl       thunk_0206ED94           @ 0206F670 c7fdffeb
    ldrb     r0, [r0, #0x15]          @ 0206F674 1500d0e5
    cmp      r0, #1                   @ 0206F678 010050e3
    beq      loc_0206F6A0             @ 0206F67C 0700000a
    bl       thunk_0206ED94           @ 0206F680 c3fdffeb
    ldrb     r0, [r0, #0x15]          @ 0206F684 1500d0e5
    cmp      r0, #3                   @ 0206F688 030050e3
    beq      loc_0206F6A0             @ 0206F68C 0300000a
    bl       thunk_0206ED94           @ 0206F690 bffdffeb
    ldrb     r0, [r0, #0x15]          @ 0206F694 1500d0e5
    cmp      r0, #2                   @ 0206F698 020050e3
    bne      loc_0206F6B0             @ 0206F69C 0300001a
loc_0206F6A0:
    bl       sub_0206F63C             @ 0206F6A0 e5ffffeb
    cmp      r0, #0                   @ 0206F6A4 000050e3
    moveq    r0, #1                   @ 0206F6A8 0100a003
    popeq    {r3, pc}                 @ 0206F6AC 0880bd08
loc_0206F6B0:
    mov      r0, #0                   @ 0206F6B0 0000a0e3
    pop      {r3, pc}                 @ 0206F6B4 0880bde8

@ ======================================================================
@ sub_0206F6B8  [arm]  addr=0x0206F6B8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206F6B8:
    .arm
    push     {r3, lr}                 @ 0206F6B8 08402de9
    bl       thunk_0206ED94           @ 0206F6BC b4fdffeb
    ldr      r0, [r0, #0x7b0]         @ 0206F6C0 b00790e5
    pop      {r3, pc}                 @ 0206F6C4 0880bde8

@ ======================================================================
@ sub_0206F6C8  [arm]  addr=0x0206F6C8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, mi_cpu_fill8
@   - Called from 4 known site(s)
@ ======================================================================
sub_0206F6C8:
    .arm
    push     {r4, lr}                 @ 0206F6C8 10402de9
    bl       thunk_0206ED94           @ 0206F6CC b0fdffeb
    mov      r4, #0                   @ 0206F6D0 0040a0e3
    str      r4, [r0, #0x5a8]         @ 0206F6D4 a84580e5
    bl       thunk_0206ED94           @ 0206F6D8 adfdffeb
    add      r0, r0, #0x1ac           @ 0206F6DC 6b0f80e2
    mov      r1, r4                   @ 0206F6E0 0410a0e1
    add      r0, r0, #0x400           @ 0206F6E4 010b80e2
    mov      r2, #0x28                @ 0206F6E8 2820a0e3
    bl       mi_cpu_fill8             @ 0206F6EC 2562feeb
    pop      {r4, pc}                 @ 0206F6F0 1080bde8

@ ======================================================================
@ sub_0206F6F4  [arm]  addr=0x0206F6F4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_02064708, sub_0206F744
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206F6F4:
    .arm
    push     {r4, lr}                 @ 0206F6F4 10402de9
    bl       thunk_0206ED94           @ 0206F6F8 a5fdffeb
    ldr      r0, [r0, #0x2c]          @ 0206F6FC 2c0090e5
    cmp      r0, #0xff                @ 0206F700 ff0050e3
    popeq    {r4, pc}                 @ 0206F704 1080bd08
    bl       thunk_0206ED94           @ 0206F708 a1fdffeb
    ldr      r0, [r0, #0x2c]          @ 0206F70C 2c0090e5
    cmp      r0, #1                   @ 0206F710 010050e3
    bne      loc_0206F72C             @ 0206F714 0400001a
    bl       thunk_0206ED94           @ 0206F718 9dfdffeb
    mov      r4, r0                   @ 0206F71C 0040a0e1
    bl       sub_02064708             @ 0206F720 f8d3ffeb
    str      r0, [r4, #0x1c]          @ 0206F724 1c0084e5
    b        loc_0206F738             @ 0206F728 020000ea
loc_0206F72C:
    bl       thunk_0206ED94           @ 0206F72C 98fdffeb
    mov      r1, #0                   @ 0206F730 0010a0e3
    str      r1, [r0, #0x1c]          @ 0206F734 1c1080e5
loc_0206F738:
    mov      r0, #0                   @ 0206F738 0000a0e3
    bl       sub_0206F744             @ 0206F73C 000000eb
    pop      {r4, pc}                 @ 0206F740 1080bde8

@ ======================================================================
@ sub_0206F744  [arm]  addr=0x0206F744 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94, sub_0204C144
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206F744:
    .arm
    push     {r4, r5, r6, lr}         @ 0206F744 70402de9
    mov      r6, r0                   @ 0206F748 0060a0e1
    bl       thunk_0206ED94           @ 0206F74C 90fdffeb
    ldr      r0, [r0, #0x34]          @ 0206F750 340090e5
    cmp      r0, #0                   @ 0206F754 000050e3
    beq      loc_0206F784             @ 0206F758 0900000a
    bl       thunk_0206ED94           @ 0206F75C 8cfdffeb
    mov      r5, r0                   @ 0206F760 0050a0e1
    bl       thunk_0206ED94           @ 0206F764 8afdffeb
    mov      r4, r0                   @ 0206F768 0040a0e1
    bl       thunk_0206ED94           @ 0206F76C 88fdffeb
    ldr      r2, [r0, #0x38]          @ 0206F770 382090e5
    ldr      r1, [r4, #0x2c]          @ 0206F774 2c1094e5
    ldr      r3, [r5, #0x34]          @ 0206F778 343095e5
    mov      r0, r6                   @ 0206F77C 0600a0e1
    blx      r3                       @ 0206F780 33ff2fe1
loc_0206F784:
    cmp      r6, #0                   @ 0206F784 000056e3
    bne      loc_0206F798             @ 0206F788 0200001a
    bl       thunk_0206ED94           @ 0206F78C 80fdffeb
    ldr      r0, [r0, #0x10]          @ 0206F790 100090e5
    bl       sub_0204C144             @ 0206F794 6a72ffeb
loc_0206F798:
    bl       thunk_0206ED94           @ 0206F798 7dfdffeb
    mov      r1, #0xff                @ 0206F79C ff10a0e3
    str      r1, [r0, #0x2c]          @ 0206F7A0 2c1080e5
    bl       thunk_0206ED94           @ 0206F7A4 7afdffeb
    mov      r1, #0                   @ 0206F7A8 0010a0e3
    str      r1, [r0, #0x48]          @ 0206F7AC 481080e5
    pop      {r4, r5, r6, pc}         @ 0206F7B0 7080bde8

@ ======================================================================
@ sub_0206F7B4  [arm]  addr=0x0206F7B4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 7 known site(s)
@ ======================================================================
sub_0206F7B4:
    .arm
    push     {r3, lr}                 @ 0206F7B4 08402de9
    bl       thunk_0206ED94           @ 0206F7B8 75fdffeb
    ldr      r0, [r0, #0x7b0]         @ 0206F7BC b00790e5
    cmp      r0, #2                   @ 0206F7C0 020050e3
    moveq    r0, #1                   @ 0206F7C4 0100a003
    movne    r0, #0                   @ 0206F7C8 0000a013
    pop      {r3, pc}                 @ 0206F7CC 0880bde8

@ ======================================================================
@ thunk_0206F7D0  [arm]  addr=0x0206F7D0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0206F7D0:
    .arm
    ldr      ip, [pc]                 @ 0206F7D0 00c09fe5 | func pointer
    bx       ip                       @ 0206F7D4 1cff2fe1
    .word    0x0206EE94          @ 0206F7D8 | func pointer -> sub_0206EE94

@ ======================================================================
@ sub_0206F7DC  [arm]  addr=0x0206F7DC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020614C8, sub_0206F82C, sub_02020068
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206F7DC:
    .arm
    push     {r3, r4, r5, lr}         @ 0206F7DC 38402de9
    mov      r2, r0                   @ 0206F7E0 0020a0e1
    add      r4, sp, #0               @ 0206F7E4 00408de2
    mov      r5, #0                   @ 0206F7E8 0050a0e3
    ldr      r0, [pc, #0x40]          @ 0206F7EC 40009fe5 | ptr 0x021514B0
    mov      r1, r4                   @ 0206F7F0 0410a0e1
    add      r2, r2, #8               @ 0206F7F4 082082e2
    mov      r3, #0x2f                @ 0206F7F8 2f30a0e3
    strb     r5, [r4]                 @ 0206F7FC 0050c4e5
    strb     r5, [r4, #1]             @ 0206F800 0150c4e5
    strb     r5, [r4, #2]             @ 0206F804 0250c4e5
    strb     r5, [r4, #3]             @ 0206F808 0350c4e5
    bl       sub_020614C8             @ 0206F80C 2dc7ffeb
    cmp      r0, #0                   @ 0206F810 000050e3
    ble      sub_0206F82C             @ 0206F814 040000da
    mov      r0, r4                   @ 0206F818 0400a0e1
    mov      r1, r5                   @ 0206F81C 0510a0e1
    mov      r2, #0xa                 @ 0206F820 0a20a0e3
    bl       sub_02020068             @ 0206F824 0fc2feeb
    and      r5, r0, #0xff            @ 0206F828 ff5000e2

@ ======================================================================
@ sub_0206F82C  [arm]  addr=0x0206F82C size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F82C:
    .arm
    mov      r0, r5                   @ 0206F82C 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0206F830 3880bde8
    .word    0x021514B0          @ 0206F834
    .word    0xE2400010          @ 0206F838
    .word    0xE3500008          @ 0206F83C
    .word    0x908FF100          @ 0206F840
    .word    0xEA00001A          @ 0206F844
    .word    0xEA000007          @ 0206F848
    .word    0xEA000008          @ 0206F84C
    .word    0xEA000009          @ 0206F850
    .word    0xEA00000A          @ 0206F854
    .word    0xEA00000B          @ 0206F858
    .word    0xEA00000C          @ 0206F85C
    .word    0xEA00000D          @ 0206F860
    .word    0xEA00000E          @ 0206F864
    .word    0xEA00000F          @ 0206F868
    .word    0xE59F0048          @ 0206F86C
    .word    0xE12FFF1E          @ 0206F870
    .word    0xE59F0044          @ 0206F874
    .word    0xE12FFF1E          @ 0206F878
    .word    0xE59F0040          @ 0206F87C
    .word    0xE12FFF1E          @ 0206F880
    .word    0xE59F003C          @ 0206F884
    .word    0xE12FFF1E          @ 0206F888
    .word    0xE59F0038          @ 0206F88C
    .word    0xE12FFF1E          @ 0206F890
    .word    0xE59F0034          @ 0206F894
    .word    0xE12FFF1E          @ 0206F898
    .word    0xE59F0030          @ 0206F89C
    .word    0xE12FFF1E          @ 0206F8A0
    .word    0xE59F002C          @ 0206F8A4
    .word    0xE12FFF1E          @ 0206F8A8
    .word    0xE59F0028          @ 0206F8AC
    .word    0xE12FFF1E          @ 0206F8B0
    .word    0xE59F0024          @ 0206F8B4
    .word    0xE12FFF1E          @ 0206F8B8
    .word    0x021515EC          @ 0206F8BC | ptr to string "Game server is fully occupied."
    .word    0x0215160C          @ 0206F8C0 | ptr to string "This Domain is already closed."
    .word    0x0215162C          @ 0206F8C4 | ptr to string "The condition was not satisfied."
    .word    0x02151650          @ 0206F8C8 | ptr to string "This Domain is already locked."
    .word    0x02151670          @ 0206F8CC | ptr to string "It tried to go to the client for the reservation"
    .word    0x021516A4          @ 0206F8D0 | ptr to string "It is a reservation to the friend who doesn't ex"
    .word    0x021516E8          @ 0206F8D4 | ptr to string "It was rejected by the attempt callback."
    .word    0x02151714          @ 0206F8D8 | ptr to string "The reservation came from a different other host"
    .word    0x02151748          @ 0206F8DC | ptr to string "Illegal mesh reservation."
    .word    0x02151764          @ 0206F8E0

@ ======================================================================
@ timer_0206F8E4  [arm]  addr=0x0206F8E4 size=0x1C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick
@   - Called from 1 known site(s)
@ ======================================================================
timer_0206F8E4:
    .arm
    push     {r3, lr}                 @ 0206F8E4 08402de9
    bl       os_get_tick              @ 0206F8E8 535cfeeb
    ldr      r2, [pc, #8]             @ 0206F8EC 08209fe5
    str      r0, [r2, #0x18]          @ 0206F8F0 180082e5
    str      r1, [r2, #0x1c]          @ 0206F8F4 1c1082e5
    pop      {r3, pc}                 @ 0206F8F8 0880bde8
    .word    0x02169110          @ 0206F8FC

@ ======================================================================
@ sub_0206F900  [arm]  addr=0x0206F900 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206ED94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F900:
    .arm
    push     {r4, lr}                 @ 0206F900 10402de9
    mov      r4, r0                   @ 0206F904 0040a0e1
    bl       thunk_0206ED94           @ 0206F908 21fdffeb
    str      r4, [r0, #0x678]         @ 0206F90C 784680e5
    pop      {r4, pc}                 @ 0206F910 1080bde8

@ ======================================================================
@ wifi_net_0206F914  [arm]  addr=0x0206F914 size=0x78  category=wifi_net
@   - References strings: "dwc_pid" | "dwc_mtype" | "dwc_mver"
@   - Calls: sub_0204DCA4
@   - Called from 2 known site(s)
@ ======================================================================
wifi_net_0206F914:
    .arm
    push     {r3, lr}                 @ 0206F914 08402de9
    ldr      r1, [pc, #0x50]          @ 0206F918 50109fe5 | string "dwc_pid"
    mov      r0, #0x32                @ 0206F91C 3200a0e3
    bl       sub_0204DCA4             @ 0206F920 df78ffeb
    ldr      r1, [pc, #0x48]          @ 0206F924 48109fe5 | string "dwc_mtype"
    mov      r0, #0x33                @ 0206F928 3300a0e3
    bl       sub_0204DCA4             @ 0206F92C dc78ffeb
    ldr      r1, [pc, #0x40]          @ 0206F930 40109fe5 | string "dwc_mver"
    mov      r0, #0x34                @ 0206F934 3400a0e3
    bl       sub_0204DCA4             @ 0206F938 d978ffeb
    ldr      r1, [pc, #0x38]          @ 0206F93C 38109fe5 | string "dwc_eval"
    mov      r0, #0x35                @ 0206F940 3500a0e3
    bl       sub_0204DCA4             @ 0206F944 d678ffeb
    ldr      r1, [pc, #0x30]          @ 0206F948 30109fe5 | string "dwc_groupid"
    mov      r0, #0x36                @ 0206F94C 3600a0e3
    bl       sub_0204DCA4             @ 0206F950 d378ffeb
    ldr      r1, [pc, #0x28]          @ 0206F954 28109fe5 | string "dwc_hoststate"
    mov      r0, #0x37                @ 0206F958 3700a0e3
    bl       sub_0204DCA4             @ 0206F95C d078ffeb
    ldr      r1, [pc, #0x20]          @ 0206F960 20109fe5 | string "dwc_suspend"
    mov      r0, #0x38                @ 0206F964 3800a0e3
    bl       sub_0204DCA4             @ 0206F968 cd78ffeb
    pop      {r3, pc}                 @ 0206F96C 0880bde8
    .word    0x021514C8          @ 0206F970 | ptr to string "dwc_pid"
    .word    0x02151594          @ 0206F974 | ptr to string "dwc_mtype"
    .word    0x02151588          @ 0206F978 | ptr to string "dwc_mver"
    .word    0x021515E0          @ 0206F97C | ptr to string "dwc_eval"
    .word    0x021514F8          @ 0206F980 | ptr to string "dwc_groupid"
    .word    0x02151504          @ 0206F984 | ptr to string "dwc_hoststate"
    .word    0x021515A0          @ 0206F988 | ptr to string "dwc_suspend"

@ ======================================================================
@ sub_0206F98C  [arm]  addr=0x0206F98C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206F98C:
    .arm
    ldr      r0, [pc, #0xc]           @ 0206F98C 0c009fe5
    mov      r1, #0                   @ 0206F990 0010a0e3
    str      r1, [r0]                 @ 0206F994 001080e5
    str      r1, [r0, #4]             @ 0206F998 041080e5
    bx       lr                       @ 0206F99C 1eff2fe1
    .word    0x02169868          @ 0206F9A0

@ ======================================================================
@ sub_0206F9A4  [arm]  addr=0x0206F9A4 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_02061338
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206F9A4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206F9A4 f8402de9
    ldr      r4, [pc, #0x54]          @ 0206F9A8 54409fe5
    ldr      r7, [r4]                 @ 0206F9AC 007094e5
    cmp      r7, #0                   @ 0206F9B0 000057e3
    beq      loc_0206F9F0             @ 0206F9B4 0d00000a
    mov      r6, #4                   @ 0206F9B8 0460a0e3
    mov      r5, #0                   @ 0206F9BC 0050a0e3
loc_0206F9C0:
    ldr      r1, [r7, #0xc]           @ 0206F9C0 0c1097e5
    mov      r0, r6                   @ 0206F9C4 0600a0e1
    str      r1, [r4]                 @ 0206F9C8 001084e5
    ldmib    r7, {r1, r2}             @ 0206F9CC 060097e9
    bl       sub_02061338             @ 0206F9D0 58c6ffeb
    mov      r0, r6                   @ 0206F9D4 0600a0e1
    mov      r1, r7                   @ 0206F9D8 0710a0e1
    mov      r2, r5                   @ 0206F9DC 0520a0e1
    bl       sub_02061338             @ 0206F9E0 54c6ffeb
    ldr      r7, [r4]                 @ 0206F9E4 007094e5
    cmp      r7, #0                   @ 0206F9E8 000057e3
    bne      loc_0206F9C0             @ 0206F9EC f3ffff1a
loc_0206F9F0:
    ldr      r0, [pc, #0xc]           @ 0206F9F0 0c009fe5
    mov      r1, #0                   @ 0206F9F4 0010a0e3
    str      r1, [r0]                 @ 0206F9F8 001080e5
    str      r1, [r0, #4]             @ 0206F9FC 041080e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0206FA00 f880bde8
    .word    0x02169868          @ 0206FA04

@ ======================================================================
@ sub_0206FA08  [arm]  addr=0x0206FA08 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FA08:
    .arm
    ldr      r0, [pc, #0x10]          @ 0206FA08 10009fe5
    ldr      r0, [r0, #4]             @ 0206FA0C 040090e5
    cmp      r0, #0x6000              @ 0206FA10 060a50e3
    movlt    r0, #1                   @ 0206FA14 0100a0b3
    movge    r0, #0                   @ 0206FA18 0000a0a3
    bx       lr                       @ 0206FA1C 1eff2fe1
    .word    0x02169868          @ 0206FA20

@ ======================================================================
@ thunk_0206FA24  [arm]  addr=0x0206FA24 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0206FA24:
    .arm
    ldr      r0, [pc, #4]             @ 0206FA24 04009fe5 | func pointer
    ldr      ip, [pc, #4]             @ 0206FA28 04c09fe5 | func pointer
    bx       ip                       @ 0206FA2C 1cff2fe1
    .word    0x02047078          @ 0206FA30 | func pointer -> sub_02047078
    .word    0x0206FA38          @ 0206FA34 | func pointer -> sub_0206FA38

@ ======================================================================
@ sub_0206FA38  [arm]  addr=0x0206FA38 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206FA38:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0206FA38 f84f2de9
    ldr      r4, [pc, #0xd4]          @ 0206FA3C d4409fe5
    mov      sl, r0                   @ 0206FA40 00a0a0e1
    ldr      r8, [r4]                 @ 0206FA44 008094e5
    cmp      r8, #0                   @ 0206FA48 000058e3
    beq      loc_0206FAC4             @ 0206FA4C 1c00000a
    mov      r5, #0                   @ 0206FA50 0050a0e3
    mov      r6, #1                   @ 0206FA54 0160a0e3
    mov      fp, #4                   @ 0206FA58 04b0a0e3
    mov      r7, r5                   @ 0206FA5C 0570a0e1
loc_0206FA60:
    mov      sb, r7                   @ 0206FA60 0790a0e1

@ ======================================================================
@ sub_0206FA64  [arm]  addr=0x0206FA64 size=0xB8  category=unknown
@   - Contains a loop
@   - Calls: sub_02061338, sub_0206FA64
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FA64:
    .arm
    mov      r3, r6                   @ 0206FA64 0630a0e1
    ldm      r8, {r0, r1, r2}         @ 0206FA68 070098e8
    blx      sl                       @ 0206FA6C 3aff2fe1
    cmp      r0, #0                   @ 0206FA70 000050e3
    bne      loc_0206FAA4             @ 0206FA74 0a00001a
    ldr      r2, [r4, #4]             @ 0206FA78 042094e5
    ldr      r1, [r8, #8]             @ 0206FA7C 081098e5
    mov      r0, fp                   @ 0206FA80 0b00a0e1
    sub      r1, r2, r1               @ 0206FA84 011042e0
    str      r1, [r4, #4]             @ 0206FA88 041084e5
    ldmib    r8, {r1, r2}             @ 0206FA8C 060098e9
    bl       sub_02061338             @ 0206FA90 28c6ffeb
    str      r5, [r8, #4]             @ 0206FA94 045088e5
    str      r5, [r8, #8]             @ 0206FA98 085088e5
    str      r5, [r8]                 @ 0206FA9C 005088e5
    b        loc_0206FAB0             @ 0206FAA0 020000ea
loc_0206FAA4:
    add      sb, sb, #1               @ 0206FAA4 019089e2
    cmp      sb, #3                   @ 0206FAA8 030059e3
    blt      sub_0206FA64             @ 0206FAAC ecffffba
loc_0206FAB0:
    cmp      sb, #3                   @ 0206FAB0 030059e3
    beq      loc_0206FAC4             @ 0206FAB4 0200000a
    ldr      r8, [r8, #0xc]           @ 0206FAB8 0c8098e5
    cmp      r8, #0                   @ 0206FABC 000058e3
    bne      loc_0206FA60             @ 0206FAC0 e6ffff1a
loc_0206FAC4:
    ldr      r4, [pc, #0x4c]          @ 0206FAC4 4c409fe5
    ldr      r1, [r4]                 @ 0206FAC8 001094e5
    cmp      r1, #0                   @ 0206FACC 000051e3
    beq      loc_0206FB08             @ 0206FAD0 0c00000a
    mov      r6, #4                   @ 0206FAD4 0460a0e3
    mov      r5, #0                   @ 0206FAD8 0050a0e3
loc_0206FADC:
    ldr      r0, [r1, #4]             @ 0206FADC 040091e5
    cmp      r0, #0                   @ 0206FAE0 000050e3
    bne      loc_0206FB08             @ 0206FAE4 0700001a
    ldr      r3, [r1, #0xc]           @ 0206FAE8 0c3091e5
    mov      r0, r6                   @ 0206FAEC 0600a0e1
    mov      r2, r5                   @ 0206FAF0 0520a0e1
    str      r3, [r4]                 @ 0206FAF4 003084e5
    bl       sub_02061338             @ 0206FAF8 0ec6ffeb
    ldr      r1, [r4]                 @ 0206FAFC 001094e5
    cmp      r1, #0                   @ 0206FB00 000051e3
    bne      loc_0206FADC             @ 0206FB04 f4ffff1a
loc_0206FB08:
    mov      r0, #1                   @ 0206FB08 0100a0e3
    cmp      r1, #0                   @ 0206FB0C 000051e3
    movne    r0, #0                   @ 0206FB10 0000a013
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0206FB14 f88fbde8
    .word    0x02169868          @ 0206FB18

@ ======================================================================
@ sub_0206FB1C  [arm]  addr=0x0206FB1C size=0x104  category=unknown
@   - Contains a loop
@   - Calls: thunk_020612F4, sub_02061338, sub_02007ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FB1C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0206FB1C f8432de9
    ldr      r3, [pc, #0xe0]          @ 0206FB20 e0309fe5
    mov      r7, r2                   @ 0206FB24 0270a0e1
    ldr      r2, [r3, #4]             @ 0206FB28 042093e5
    ldr      r6, [pc, #0xd8]          @ 0206FB2C d8609fe5
    mov      sb, r0                   @ 0206FB30 0090a0e1
    add      r0, r2, r7               @ 0206FB34 070082e0
    cmp      r0, #0x8000              @ 0206FB38 020950e3
    mov      r8, r1                   @ 0206FB3C 0180a0e1
    movgt    r0, #0                   @ 0206FB40 0000a0c3
    popgt    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0206FB44 f883bdc8
    ldr      r0, [r3]                 @ 0206FB48 000093e5
    cmp      r0, #0                   @ 0206FB4C 000050e3
    beq      loc_0206FB64             @ 0206FB50 0300000a
loc_0206FB54:
    add      r6, r0, #0xc             @ 0206FB54 0c6080e2
    ldr      r0, [r0, #0xc]           @ 0206FB58 0c0090e5
    cmp      r0, #0                   @ 0206FB5C 000050e3
    bne      loc_0206FB54             @ 0206FB60 fbffff1a
loc_0206FB64:
    mov      r5, #4                   @ 0206FB64 0450a0e3
    mov      r4, #0x10                @ 0206FB68 1040a0e3
    mov      r0, r5                   @ 0206FB6C 0500a0e1
    mov      r1, r4                   @ 0206FB70 0410a0e1
    bl       thunk_020612F4           @ 0206FB74 dec5ffeb
    str      r0, [r6]                 @ 0206FB78 000086e5
    cmp      r0, #0                   @ 0206FB7C 000050e3
    moveq    r0, #0                   @ 0206FB80 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0206FB84 f883bd08
    mov      r0, r5                   @ 0206FB88 0500a0e1
    mov      r1, r7                   @ 0206FB8C 0710a0e1
    bl       thunk_020612F4           @ 0206FB90 d7c5ffeb
    ldr      r1, [r6]                 @ 0206FB94 001096e5
    str      r0, [r1, #4]             @ 0206FB98 040081e5
    ldr      r1, [r6]                 @ 0206FB9C 001096e5
    ldr      r0, [r1, #4]             @ 0206FBA0 040091e5
    cmp      r0, #0                   @ 0206FBA4 000050e3
    bne      loc_0206FBC4             @ 0206FBA8 0500001a
    mov      r0, r5                   @ 0206FBAC 0500a0e1
    mov      r2, r4                   @ 0206FBB0 0420a0e1
    bl       sub_02061338             @ 0206FBB4 dfc5ffeb
    mov      r0, #0                   @ 0206FBB8 0000a0e3
    str      r0, [r6]                 @ 0206FBBC 000086e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0206FBC0 f883bde8
loc_0206FBC4:
    str      sb, [r1]                 @ 0206FBC4 009081e5
    ldr      r0, [r6]                 @ 0206FBC8 000096e5
    mov      r2, #0                   @ 0206FBCC 0020a0e3
    str      r7, [r0, #8]             @ 0206FBD0 087080e5
    ldr      r1, [r6]                 @ 0206FBD4 001096e5
    mov      r0, r8                   @ 0206FBD8 0800a0e1
    str      r2, [r1, #0xc]           @ 0206FBDC 0c2081e5
    ldr      r1, [r6]                 @ 0206FBE0 001096e5
    mov      r2, r7                   @ 0206FBE4 0720a0e1
    ldr      r1, [r1, #4]             @ 0206FBE8 041091e5
    bl       sub_02007ED8             @ 0206FBEC b960feeb
    ldr      r1, [pc, #0x10]          @ 0206FBF0 10109fe5
    mov      r0, #1                   @ 0206FBF4 0100a0e3
    ldr      r2, [r1, #4]             @ 0206FBF8 042091e5
    add      r2, r2, r7               @ 0206FBFC 072082e0
    str      r2, [r1, #4]             @ 0206FC00 042081e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0206FC04 f883bde8
    .word    0x02169868          @ 0206FC08
    .word    0x02169868          @ 0206FC0C
    .word    0xE59FC004          @ 0206FC10
    .word    0xE3A01001          @ 0206FC14
    .word    0xE12FFF1C          @ 0206FC18
    .word    0x0206FC20          @ 0206FC1C | func pointer -> sub_0206FC20

@ ======================================================================
@ sub_0206FC20  [arm]  addr=0x0206FC20 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020610C0, sub_0206474C, sub_02064A3C, sub_02070424, sub_02070B00, sub_0206FF00, sub_0206FA08
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FC20:
    .arm
    push     {r3, r4, r5, lr}         @ 0206FC20 38402de9
    mov      r4, r0                   @ 0206FC24 0040a0e1
    mov      r5, r1                   @ 0206FC28 0150a0e1
    bl       sub_020610C0             @ 0206FC2C 23c5ffeb
    cmp      r0, #0                   @ 0206FC30 000050e3
    bne      loc_0206FC50             @ 0206FC34 0500001a
    cmp      r5, #1                   @ 0206FC38 010055e3
    bne      loc_0206FC58             @ 0206FC3C 0500001a
    mov      r0, r4                   @ 0206FC40 0400a0e1
    bl       sub_0206474C             @ 0206FC44 c0d2ffeb
    cmp      r0, #0                   @ 0206FC48 000050e3
    bne      loc_0206FC58             @ 0206FC4C 0100001a
loc_0206FC50:
    mov      r0, #0                   @ 0206FC50 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0206FC54 3880bde8
loc_0206FC58:
    mov      r0, r4                   @ 0206FC58 0400a0e1
    bl       sub_02064A3C             @ 0206FC5C 76d3ffeb
    cmp      r0, #0                   @ 0206FC60 000050e3
    moveq    r0, #0                   @ 0206FC64 0000a003
    popeq    {r3, r4, r5, pc}         @ 0206FC68 3880bd08
    mov      r0, r4                   @ 0206FC6C 0400a0e1
    bl       sub_02070424             @ 0206FC70 eb0100eb
    cmp      r0, #1                   @ 0206FC74 010050e3
    moveq    r0, #0                   @ 0206FC78 0000a003
    popeq    {r3, r4, r5, pc}         @ 0206FC7C 3880bd08
    mov      r0, r4                   @ 0206FC80 0400a0e1
    bl       sub_02070B00             @ 0206FC84 9d0300eb
    mov      r4, r0                   @ 0206FC88 0040a0e1
    mov      r0, r5                   @ 0206FC8C 0500a0e1
    bl       sub_0206FF00             @ 0206FC90 9a0000eb
    cmp      r4, r0                   @ 0206FC94 000054e1
    movlt    r0, #0                   @ 0206FC98 0000a0b3
    poplt    {r3, r4, r5, pc}         @ 0206FC9C 3880bdb8
    bl       sub_0206FA08             @ 0206FCA0 58ffffeb
    cmp      r0, #0                   @ 0206FCA4 000050e3
    movne    r0, #1                   @ 0206FCA8 0100a013
    moveq    r0, #0                   @ 0206FCAC 0000a003
    pop      {r3, r4, r5, pc}         @ 0206FCB0 3880bde8

@ ======================================================================
@ sub_0206FCB4  [arm]  addr=0x0206FCB4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0206FCD4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206FCB4:
    .arm
    push     {r3, lr}                 @ 0206FCB4 08402de9
    mov      ip, r1                   @ 0206FCB8 01c0a0e1
    mov      r3, r2                   @ 0206FCBC 0230a0e1
    mov      r1, r0                   @ 0206FCC0 0010a0e1
    mov      r2, ip                   @ 0206FCC4 0c20a0e1
    mov      r0, #1                   @ 0206FCC8 0100a0e3
    bl       sub_0206FCD4             @ 0206FCCC 000000eb
    pop      {r3, pc}                 @ 0206FCD0 0880bde8

@ ======================================================================
@ sub_0206FCD4  [arm]  addr=0x0206FCD4 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207040C, sub_0206FC20, sub_0206FE94, sub_0207045C, sub_02070B00
@   - Called from 2 known site(s)
@ ======================================================================
sub_0206FCD4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0206FCD4 f0472de9
    sub      sp, sp, #8               @ 0206FCD8 08d04de2
    mov      r8, r1                   @ 0206FCDC 0180a0e1
    mov      sb, r0                   @ 0206FCE0 0090a0e1
    mov      r0, r8                   @ 0206FCE4 0800a0e1
    mov      r7, r2                   @ 0206FCE8 0270a0e1
    mov      r6, r3                   @ 0206FCEC 0360a0e1
    bl       sub_0207040C             @ 0206FCF0 c50100eb
    mov      r5, r0                   @ 0206FCF4 0050a0e1
    mov      r0, r8                   @ 0206FCF8 0800a0e1
    mov      r1, sb                   @ 0206FCFC 0910a0e1
    bl       sub_0206FC20             @ 0206FD00 c6ffffeb
    cmp      r0, #0                   @ 0206FD04 000050e3
    addeq    sp, sp, #8               @ 0206FD08 08d08d02
    mov      r0, #0                   @ 0206FD0C 0000a0e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0206FD10 f087bd08
    mov      r4, #1                   @ 0206FD14 0140a0e3
    strb     r4, [r5, #0x1c]          @ 0206FD18 1c40c5e5
    str      r7, [r5]                 @ 0206FD1C 007085e5
    str      r0, [r5, #0xc]           @ 0206FD20 0c0085e5
    add      sl, sp, #0               @ 0206FD24 00a08de2
    mov      r0, sl                   @ 0206FD28 0a00a0e1
    mov      r1, sb                   @ 0206FD2C 0910a0e1
    mov      r2, r6                   @ 0206FD30 0620a0e1
    str      r6, [r5, #0x14]          @ 0206FD34 146085e5
    bl       sub_0206FE94             @ 0206FD38 550000eb
    mov      r0, r8                   @ 0206FD3C 0800a0e1
    mov      r1, sl                   @ 0206FD40 0a10a0e1
    mov      r3, r4                   @ 0206FD44 0430a0e1
    mov      r2, #8                   @ 0206FD48 0820a0e3
    bl       sub_0207045C             @ 0206FD4C c20100eb
    ldr      r0, [pc, #0x9c]          @ 0206FD50 9c009fe5
    ldr      r0, [r0]                 @ 0206FD54 000090e5
    add      r0, r0, #0x700           @ 0206FD58 070c80e2
    ldrh     r4, [r0, #0x20]          @ 0206FD5C b042d0e1
    mov      r0, r8                   @ 0206FD60 0800a0e1
    cmp      r6, r4                   @ 0206FD64 040056e1
    movle    r4, r6                   @ 0206FD68 0640a0d1
    bl       sub_02070B00             @ 0206FD6C 630300eb
    cmp      r4, r0                   @ 0206FD70 000054e1
    addgt    sp, sp, #8               @ 0206FD74 08d08dc2
    movgt    r0, #1                   @ 0206FD78 0100a0c3
    popgt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0206FD7C f087bdc8
    mov      r0, r8                   @ 0206FD80 0800a0e1
    mov      r1, r7                   @ 0206FD84 0710a0e1
    mov      r2, r4                   @ 0206FD88 0420a0e1
    mov      r3, #1                   @ 0206FD8C 0130a0e3
    bl       sub_0207045C             @ 0206FD90 b10100eb
    ldr      r0, [r5, #0xc]           @ 0206FD94 0c0095e5
    add      r1, r0, r4               @ 0206FD98 041080e0
    str      r1, [r5, #0xc]           @ 0206FD9C 0c1085e5
    ldr      r0, [r5, #0x14]          @ 0206FDA0 140095e5
    cmp      r1, r0                   @ 0206FDA4 000051e1
    bne      loc_0206FDE8             @ 0206FDA8 0e00001a
    mov      r2, #0                   @ 0206FDAC 0020a0e3
    strb     r2, [r5, #0x1c]          @ 0206FDB0 1c20c5e5
    str      r2, [r5]                 @ 0206FDB4 002085e5
    str      r2, [r5, #0xc]           @ 0206FDB8 0c2085e5
    ldr      r1, [pc, #0x30]          @ 0206FDBC 30109fe5
    str      r2, [r5, #0x14]          @ 0206FDC0 142085e5
    ldr      r1, [r1]                 @ 0206FDC4 001091e5
    ldr      r3, [r1, #0x700]         @ 0206FDC8 003791e5
    cmp      r3, #0                   @ 0206FDCC 000053e3
    beq      loc_0206FDE8             @ 0206FDD0 0400000a
    cmp      sb, #1                   @ 0206FDD4 010059e3
    bne      loc_0206FDE8             @ 0206FDD8 0200001a
    ldr      r2, [r1, #0x710]         @ 0206FDDC 102791e5
    mov      r1, r8                   @ 0206FDE0 0810a0e1
    blx      r3                       @ 0206FDE4 33ff2fe1
loc_0206FDE8:
    mov      r0, #1                   @ 0206FDE8 0100a0e3
    add      sp, sp, #8               @ 0206FDEC 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0206FDF0 f087bde8
    .word    0x02169870          @ 0206FDF4

@ ======================================================================
@ sub_0206FDF8  [arm]  addr=0x0206FDF8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207040C, sub_02070440
@   - Called from 0 known site(s)
@ ======================================================================
sub_0206FDF8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206FDF8 f8402de9
    mov      r7, r0                   @ 0206FDFC 0070a0e1
    mov      r6, r1                   @ 0206FE00 0160a0e1
    mov      r5, r2                   @ 0206FE04 0250a0e1
    bl       sub_0207040C             @ 0206FE08 7f0100eb
    mov      r4, r0                   @ 0206FE0C 0040a0e1
    mov      r0, r7                   @ 0206FE10 0700a0e1
    bl       sub_02070440             @ 0206FE14 890100eb
    cmp      r0, #2                   @ 0206FE18 020050e3
    moveq    r0, #0                   @ 0206FE1C 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0206FE20 f880bd08
    str      r6, [r4, #4]             @ 0206FE24 046084e5
    str      r5, [r4, #8]             @ 0206FE28 085084e5
    mov      r0, #1                   @ 0206FE2C 0100a0e3
    strb     r0, [r4, #0x1d]          @ 0206FE30 1d00c4e5
    mov      r1, #0                   @ 0206FE34 0010a0e3
    str      r1, [r4, #0x10]          @ 0206FE38 101084e5
    str      r1, [r4, #0x18]          @ 0206FE3C 181084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0206FE40 f880bde8
    .word    0xE59F201C          @ 0206FE44
    .word    0xE5923000          @ 0206FE48
    .word    0xE3530000          @ 0206FE4C
    .word    0x03A00000          @ 0206FE50
    .word    0x15830700          @ 0206FE54
    .word    0x15922000          @ 0206FE58
    .word    0x13A00001          @ 0206FE5C
    .word    0x15821710          @ 0206FE60
    .word    0xE12FFF1E          @ 0206FE64
    .word    0x02169870          @ 0206FE68
    .word    0xE59F201C          @ 0206FE6C
    .word    0xE5923000          @ 0206FE70
    .word    0xE3530000          @ 0206FE74
    .word    0x03A00000          @ 0206FE78
    .word    0x15830704          @ 0206FE7C
    .word    0x15922000          @ 0206FE80
    .word    0x13A00001          @ 0206FE84
    .word    0x15821714          @ 0206FE88
    .word    0xE12FFF1E          @ 0206FE8C
    .word    0x02169870          @ 0206FE90

@ ======================================================================
@ sub_0206FE94  [arm]  addr=0x0206FE94 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_0201EADC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FE94:
    .arm
    push     {r4, r5, r6, lr}         @ 0206FE94 70402de9
    mov      r6, r0                   @ 0206FE98 0060a0e1
    mov      r5, r1                   @ 0206FE9C 0150a0e1
    mov      r4, r2                   @ 0206FEA0 0240a0e1
    ldr      r1, [pc, #0x14]          @ 0206FEA4 14109fe5 | ptr 0x02151768
    add      r0, r6, #6               @ 0206FEA8 060086e2
    mov      r2, #2                   @ 0206FEAC 0220a0e3
    bl       memcpy_0201EADC          @ 0206FEB0 09bbfeeb
    strh     r5, [r6, #4]             @ 0206FEB4 b450c6e1
    str      r4, [r6]                 @ 0206FEB8 004086e5
    pop      {r4, r5, r6, pc}         @ 0206FEBC 7080bde8
    .word    0x02151768          @ 0206FEC0

@ ======================================================================
@ sub_0206FEC4  [arm]  addr=0x0206FEC4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FEC4:
    .arm
    push     {r3, lr}                 @ 0206FEC4 08402de9
    sub      sp, sp, #8               @ 0206FEC8 08d04de2
    add      r1, sp, #0               @ 0206FECC 00108de2
    mov      r2, #8                   @ 0206FED0 0820a0e3
    bl       mi_cpu_copy8             @ 0206FED4 8960feeb
    ldr      r1, [pc, #0x1c]          @ 0206FED8 1c109fe5 | ptr 0x02151768
    add      r0, sp, #6               @ 0206FEDC 06008de2
    mov      r2, #2                   @ 0206FEE0 0220a0e3
    bl       strlen_0201C66C          @ 0206FEE4 e0b1feeb
    cmp      r0, #0                   @ 0206FEE8 000050e3
    ldrheq   r0, [sp, #4]             @ 0206FEEC b400dd01
    movne    r0, #0                   @ 0206FEF0 0000a013
    add      sp, sp, #8               @ 0206FEF4 08d08de2
    pop      {r3, pc}                 @ 0206FEF8 0880bde8
    .word    0x02151768          @ 0206FEFC

@ ======================================================================
@ sub_0206FF00  [arm]  addr=0x0206FF00 size=0x54  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0206EE94
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FF00:
    .arm
    push     {r3, lr}                 @ 0206FF00 08402de9
    cmp      r0, #2                   @ 0206FF04 020050e3
    beq      loc_0206FF20             @ 0206FF08 0400000a
    cmp      r0, #3                   @ 0206FF0C 030050e3
    beq      loc_0206FF28             @ 0206FF10 0400000a
    cmp      r0, #4                   @ 0206FF14 040050e3
    beq      loc_0206FF30             @ 0206FF18 0400000a
    b        loc_0206FF4C             @ 0206FF1C 0a0000ea
loc_0206FF20:
    mov      r0, #0x24                @ 0206FF20 2400a0e3
    pop      {r3, pc}                 @ 0206FF24 0880bde8
loc_0206FF28:
    mov      r0, #0xc                 @ 0206FF28 0c00a0e3
    pop      {r3, pc}                 @ 0206FF2C 0880bde8
loc_0206FF30:
    bl       sub_0206EE94             @ 0206FF30 d7fbffeb
    subs     r1, r0, #1               @ 0206FF34 011050e2
    moveq    r0, #0x10                @ 0206FF38 1000a003
    movne    r0, #0x18                @ 0206FF3C 1800a013
    mulne    r0, r1, r0               @ 0206FF40 91000010
    addne    r0, r0, #0x10            @ 0206FF44 10008012
    pop      {r3, pc}                 @ 0206FF48 0880bde8
loc_0206FF4C:
    mov      r0, #8                   @ 0206FF4C 0800a0e3
    pop      {r3, pc}                 @ 0206FF50 0880bde8

@ ======================================================================
@ sub_0206FF54  [arm]  addr=0x0206FF54 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FF54:
    .arm
    ldr      r1, [pc, #0x18]          @ 0206FF54 18109fe5
    ldr      r1, [r1]                 @ 0206FF58 001091e5
    cmp      r1, #0                   @ 0206FF5C 000051e3
    cmpne    r0, #0                   @ 0206FF60 00005013
    moveq    r0, #0                   @ 0206FF64 0000a003
    strne    r0, [r1, #0x724]         @ 0206FF68 24078115
    movne    r0, #1                   @ 0206FF6C 0100a013
    bx       lr                       @ 0206FF70 1eff2fe1
    .word    0x02169870          @ 0206FF74

@ ======================================================================
@ sub_0206FF78  [arm]  addr=0x0206FF78 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FF78:
    .arm
    ldr      r0, [pc, #0x10]          @ 0206FF78 10009fe5
    ldr      r0, [r0]                 @ 0206FF7C 000090e5
    cmp      r0, #0                   @ 0206FF80 000050e3
    ldrne    r0, [r0, #0x724]         @ 0206FF84 24079015
    moveq    r0, #0                   @ 0206FF88 0000a003
    bx       lr                       @ 0206FF8C 1eff2fe1
    .word    0x02169870          @ 0206FF90

@ ======================================================================
@ sub_0206FF94  [arm]  addr=0x0206FF94 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0206FF54, sub_0206F98C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0206FF94:
    .arm
    push     {r4, lr}                 @ 0206FF94 10402de9
    ldr      r4, [pc, #0x2c]          @ 0206FF98 2c409fe5
    ldr      r2, [pc, #0x2c]          @ 0206FF9C 2c209fe5
    str      r0, [r4]                 @ 0206FFA0 000084e5
    mov      r1, #0                   @ 0206FFA4 0010a0e3
    bl       mi_cpu_fill8             @ 0206FFA8 f65ffeeb
    ldr      r0, [r4]                 @ 0206FFAC 000094e5
    ldr      r2, [pc, #0x1c]          @ 0206FFB0 1c209fe5
    add      r1, r0, #0x700           @ 0206FFB4 071c80e2
    ldr      r0, [pc, #0x18]          @ 0206FFB8 18009fe5
    strh     r2, [r1, #0x20]          @ 0206FFBC b022c1e1
    bl       sub_0206FF54             @ 0206FFC0 e3ffffeb
    bl       sub_0206F98C             @ 0206FFC4 70feffeb
    pop      {r4, pc}                 @ 0206FFC8 1080bde8
    .word    0x02169870          @ 0206FFCC
    .word    0x00000728          @ 0206FFD0
    .word    0x000005B9          @ 0206FFD4
    .word    0x00004E20          @ 0206FFD8

@ ======================================================================
@ timer_0206FFDC  [arm]  addr=0x0206FFDC size=0x58  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02070B24, sub_020705D8, sub_020706E8
@   - Called from 0 known site(s)
@ ======================================================================
timer_0206FFDC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0206FFDC f8402de9
    ldr      ip, [pc, #0x48]          @ 0206FFE0 48c09fe5
    mov      r7, r0                   @ 0206FFE4 0070a0e1
    ldr      ip, [ip]                 @ 0206FFE8 00c09ce5
    mov      r6, r1                   @ 0206FFEC 0160a0e1
    cmp      ip, #0                   @ 0206FFF0 00005ce3
    mov      r5, r2                   @ 0206FFF4 0250a0e1
    cmpne    r6, #0                   @ 0206FFF8 00005613
    mov      r4, r3                   @ 0206FFFC 0340a0e1
    cmpne    r5, #0                   @ 02070000 00005513
    popeq    {r3, r4, r5, r6, r7, pc} @ 02070004 f880bd08
    bl       timer_02070B24           @ 02070008 c50200eb
    cmp      r4, #0                   @ 0207000C 000054e3
    mov      r0, r7                   @ 02070010 0700a0e1
    mov      r1, r6                   @ 02070014 0610a0e1
    mov      r2, r5                   @ 02070018 0520a0e1
    beq      loc_02070028             @ 0207001C 0100000a
    bl       sub_020705D8             @ 02070020 6c0100eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02070024 f880bde8
loc_02070028:
    bl       sub_020706E8             @ 02070028 ae0100eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0207002C f880bde8
    .word    0x02169870          @ 02070030

@ ======================================================================
@ sub_02070034  [arm]  addr=0x02070034 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064954
@   - Called from 0 known site(s)
@ ======================================================================
sub_02070034:
    .arm
    push     {r3, r4, r5, lr}         @ 02070034 38402de9
    ldr      r4, [pc, #0x30]          @ 02070038 30409fe5
    mov      r5, r1                   @ 0207003C 0150a0e1
    ldr      r1, [r4]                 @ 02070040 001094e5
    ldr      r1, [r1, #0x70c]         @ 02070044 0c1791e5
    cmp      r1, #0                   @ 02070048 000051e3
    popeq    {r3, r4, r5, pc}         @ 0207004C 3880bd08
    bl       sub_02064954             @ 02070050 3fd2ffeb
    ldr      r3, [r4]                 @ 02070054 003094e5
    mov      r1, r0                   @ 02070058 0010a0e1
    ldr      r2, [r3, #0x71c]         @ 0207005C 1c2793e5
    ldr      r3, [r3, #0x70c]         @ 02070060 0c3793e5
    mov      r0, r5                   @ 02070064 0500a0e1
    blx      r3                       @ 02070068 33ff2fe1
    pop      {r3, r4, r5, pc}         @ 0207006C 3880bde8
    .word    0x02169870          @ 02070070

@ ======================================================================
@ sub_02070074  [arm]  addr=0x02070074 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064680, os_get_tick, sub_0206FF78, sub_02064808, sub_0206ED54, timer_0206E354, sub_020701B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02070074:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02070074 f84f2de9
    sub      sp, sp, #8               @ 02070078 08d04de2
    ldr      r0, [pc, #0x2b0]         @ 0207007C b0029fe5
    mov      fp, #0                   @ 02070080 00b0a0e3
    ldr      r0, [r0]                 @ 02070084 000090e5
    cmp      r0, #0                   @ 02070088 000050e3
    addeq    sp, sp, #8               @ 0207008C 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070090 f88fbd08
    add      r0, sp, #4               @ 02070094 04008de2
    bl       sub_02064680             @ 02070098 78d1ffeb
    mov      r6, r0                   @ 0207009C 0060a0e1
    bl       os_get_tick              @ 020700A0 655afeeb
    mov      sb, r0                   @ 020700A4 0090a0e1
    mov      sl, r1                   @ 020700A8 01a0a0e1
    bl       sub_0206FF78             @ 020700AC b1ffffeb
    mov      r7, r0                   @ 020700B0 0070a0e1
    bl       sub_02064808             @ 020700B4 d3d1ffeb
    cmp      r0, #0                   @ 020700B8 000050e3
    bne      loc_020700D8             @ 020700BC 0500001a
    bl       sub_0206ED54             @ 020700C0 23fbffeb
    cmp      r0, #0                   @ 020700C4 000050e3
    beq      loc_02070154             @ 020700C8 2100000a
    bl       timer_0206E354           @ 020700CC a0f8ffeb
    cmp      r0, #0                   @ 020700D0 000050e3
    beq      loc_02070154             @ 020700D4 1e00000a
loc_020700D8:
    cmp      r6, #0                   @ 020700D8 000056e3
    mov      r5, #0                   @ 020700DC 0050a0e3
    ble      sub_020701B0             @ 020700E0 320000da
    ldr      r4, [pc, #0x24c]         @ 020700E4 4c429fe5

@ ======================================================================
@ sub_020700E8  [arm]  addr=0x020700E8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064638, sub_0207040C, thunk_02023F00, sub_02070144, sub_02064CA4, sub_0206E5C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020700E8:
    .arm
    ldr      r0, [sp, #4]             @ 020700E8 04009de5
    ldrb     r8, [r0, r5]             @ 020700EC 0580d0e7
    bl       sub_02064638             @ 020700F0 50d1ffeb
    cmp      r8, r0                   @ 020700F4 000058e1
    beq      sub_02070144             @ 020700F8 1100000a
    mov      r0, r8                   @ 020700FC 0800a0e1
    bl       sub_0207040C             @ 02070100 c10000eb
    ldr      r2, [r0, #0x30]          @ 02070104 302090e5
    ldr      r3, [r0, #0x34]          @ 02070108 343090e5
    subs     r2, sb, r2               @ 0207010C 022059e0
    sbc      r0, sl, r3               @ 02070110 0300cae0
    lsl      r1, r0, #6               @ 02070114 0013a0e1
    orr      r1, r1, r2, lsr #26      @ 02070118 221d81e1
    lsl      r0, r2, #6               @ 0207011C 0203a0e1
    mov      r2, r4                   @ 02070120 0420a0e1
    mov      r3, fp                   @ 02070124 0b30a0e1
    bl       thunk_02023F00           @ 02070128 74cffeeb
    cmp      r0, r7                   @ 0207012C 070050e1
    bls      sub_02070144             @ 02070130 0300009a
    mov      r0, r8                   @ 02070134 0800a0e1
    bl       sub_02064CA4             @ 02070138 d9d2ffeb
    mov      r0, #1                   @ 0207013C 0100a0e3
    bl       sub_0206E5C4             @ 02070140 1ff9ffeb

@ ======================================================================
@ sub_02070144  [arm]  addr=0x02070144 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020700E8, sub_02065600, sub_02064638, sub_0207040C, thunk_02023F00, sub_020701B0, sub_02064CA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070144:
    .arm
    add      r5, r5, #1               @ 02070144 015085e2
    cmp      r5, r6                   @ 02070148 060055e1
    blt      sub_020700E8             @ 0207014C e5ffffba
    b        sub_020701B0             @ 02070150 160000ea
loc_02070154:
    bl       sub_02065600             @ 02070154 29d5ffeb
    mov      r4, r0                   @ 02070158 0040a0e1
    cmp      r4, #0xff                @ 0207015C ff0054e3
    beq      sub_020701B0             @ 02070160 1200000a
    bl       sub_02064638             @ 02070164 33d1ffeb
    cmp      r4, r0                   @ 02070168 000054e1
    beq      sub_020701B0             @ 0207016C 0f00000a
    mov      r0, r4                   @ 02070170 0400a0e1
    bl       sub_0207040C             @ 02070174 a40000eb
    ldr      r2, [r0, #0x30]          @ 02070178 302090e5
    ldr      r3, [r0, #0x34]          @ 0207017C 343090e5
    subs     r5, sb, r2               @ 02070180 025059e0
    sbc      r0, sl, r3               @ 02070184 0300cae0
    lsl      r1, r0, #6               @ 02070188 0013a0e1
    ldr      r2, [pc, #0x1a4]         @ 0207018C a4219fe5
    orr      r1, r1, r5, lsr #26      @ 02070190 251d81e1
    lsl      r0, r5, #6               @ 02070194 0503a0e1
    mov      r3, #0                   @ 02070198 0030a0e3
    bl       thunk_02023F00           @ 0207019C 57cffeeb
    cmp      r0, r7                   @ 020701A0 070050e1
    bls      sub_020701B0             @ 020701A4 0100009a
    mov      r0, r4                   @ 020701A8 0400a0e1
    bl       sub_02064CA4             @ 020701AC bcd2ffeb

@ ======================================================================
@ sub_020701B0  [arm]  addr=0x020701B0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020701B0:
    .arm
    cmp      r6, #0                   @ 020701B0 000056e3
    mov      sb, #0                   @ 020701B4 0090a0e3
    addle    sp, sp, #8               @ 020701B8 08d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020701BC f88fbdd8

@ ======================================================================
@ sub_020701C0  [arm]  addr=0x020701C0 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0206FA24, sub_0206474C, os_get_tick, sub_0207040C, thunk_02023F00, sub_0207025C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020701C0:
    .arm
    ldr      r0, [sp, #4]             @ 020701C0 04009de5
    ldrb     r7, [r0, sb]             @ 020701C4 0970d0e7
    bl       thunk_0206FA24           @ 020701C8 15feffeb
    mov      r0, r7                   @ 020701CC 0700a0e1
    bl       sub_0206474C             @ 020701D0 5dd1ffeb
    cmp      r0, #0                   @ 020701D4 000050e3
    beq      sub_0207025C             @ 020701D8 1f00000a
    bl       os_get_tick              @ 020701DC 165afeeb
    mov      r5, r0                   @ 020701E0 0050a0e1
    mov      r0, r7                   @ 020701E4 0700a0e1
    mov      sl, r1                   @ 020701E8 01a0a0e1
    bl       sub_0207040C             @ 020701EC 860000eb
    ldr      r1, [pc, #0x13c]         @ 020701F0 3c119fe5
    mov      r4, r0                   @ 020701F4 0040a0e1
    ldr      r8, [r1]                 @ 020701F8 008091e5
    ldr      fp, [r8, #0x708]         @ 020701FC 08b798e5
    cmp      fp, #0                   @ 02070200 00005be3
    ldrne    r0, [r4, #0x2c]          @ 02070204 2c009415
    strne    r0, [sp]                 @ 02070208 00008d15
    cmpne    r0, #0                   @ 0207020C 00005013
    beq      sub_0207025C             @ 02070210 1100000a
    ldr      r0, [r4, #0x24]          @ 02070214 240094e5
    ldr      r1, [r4, #0x28]          @ 02070218 281094e5
    subs     r2, r5, r0               @ 0207021C 002055e0
    sbc      r0, sl, r1               @ 02070220 0100cae0
    lsl      r1, r0, #6               @ 02070224 0013a0e1
    orr      r1, r1, r2, lsr #26      @ 02070228 221d81e1
    lsl      r0, r2, #6               @ 0207022C 0203a0e1
    ldr      r2, [pc, #0x100]         @ 02070230 00219fe5
    mov      r3, #0                   @ 02070234 0030a0e3
    bl       thunk_02023F00           @ 02070238 30cffeeb
    ldr      r1, [sp]                 @ 0207023C 00109de5
    cmp      r0, r1                   @ 02070240 010050e1
    bls      sub_0207025C             @ 02070244 0400009a
    ldr      r1, [r8, #0x718]         @ 02070248 181798e5
    mov      r0, r7                   @ 0207024C 0700a0e1
    blx      fp                       @ 02070250 3bff2fe1
    str      r5, [r4, #0x24]          @ 02070254 245084e5
    str      sl, [r4, #0x28]          @ 02070258 28a084e5

@ ======================================================================
@ sub_0207025C  [arm]  addr=0x0207025C size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064638, sub_02070424, sub_0207040C, sub_02070B00, sub_02070320, sub_0207045C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207025C:
    .arm
    bl       sub_02064638             @ 0207025C f5d0ffeb
    cmp      r7, r0                   @ 02070260 000057e1
    beq      sub_02070320             @ 02070264 2d00000a
    mov      r0, r7                   @ 02070268 0700a0e1
    bl       sub_02070424             @ 0207026C 6c0000eb
    cmp      r0, #1                   @ 02070270 010050e3
    bne      sub_02070320             @ 02070274 2900001a
    mov      r0, r7                   @ 02070278 0700a0e1
    bl       sub_0207040C             @ 0207027C 620000eb
    mov      r4, r0                   @ 02070280 0040a0e1
    ldr      r0, [pc, #0xa8]          @ 02070284 a8009fe5
    ldr      r2, [r4, #0x14]          @ 02070288 142094e5
    ldr      r0, [r0]                 @ 0207028C 000090e5
    ldr      r1, [r4, #0xc]           @ 02070290 0c1094e5
    add      r0, r0, #0x700           @ 02070294 070c80e2
    ldrh     r5, [r0, #0x20]          @ 02070298 b052d0e1
    sub      r0, r2, r1               @ 0207029C 010042e0
    cmp      r0, r5                   @ 020702A0 050050e1
    movle    r5, r0                   @ 020702A4 0050a0d1
    mov      r0, r7                   @ 020702A8 0700a0e1
    bl       sub_02070B00             @ 020702AC 130200eb
    cmp      r0, r5                   @ 020702B0 050050e1
    blt      sub_02070320             @ 020702B4 190000ba
    ldr      r3, [r4]                 @ 020702B8 003094e5
    ldr      r1, [r4, #0xc]           @ 020702BC 0c1094e5
    mov      r0, r7                   @ 020702C0 0700a0e1
    add      r1, r3, r1               @ 020702C4 011083e0
    mov      r2, r5                   @ 020702C8 0520a0e1
    mov      r3, #1                   @ 020702CC 0130a0e3
    bl       sub_0207045C             @ 020702D0 610000eb
    ldr      r0, [r4, #0xc]           @ 020702D4 0c0094e5
    add      r1, r0, r5               @ 020702D8 051080e0
    str      r1, [r4, #0xc]           @ 020702DC 0c1084e5
    ldr      r0, [r4, #0x14]          @ 020702E0 140094e5
    cmp      r1, r0                   @ 020702E4 000051e1
    bne      sub_02070320             @ 020702E8 0c00001a
    mov      r1, #0                   @ 020702EC 0010a0e3
    strb     r1, [r4, #0x1c]          @ 020702F0 1c10c4e5
    str      r1, [r4]                 @ 020702F4 001084e5
    str      r1, [r4, #0xc]           @ 020702F8 0c1084e5
    str      r1, [r4, #0x14]          @ 020702FC 141084e5
    ldr      r1, [pc, #0x2c]          @ 02070300 2c109fe5
    ldr      r1, [r1]                 @ 02070304 001091e5
    ldr      r3, [r1, #0x700]         @ 02070308 003791e5
    cmp      r3, #0                   @ 0207030C 000053e3
    beq      sub_02070320             @ 02070310 0200000a
    ldr      r2, [r1, #0x710]         @ 02070314 102791e5
    mov      r1, r7                   @ 02070318 0710a0e1
    blx      r3                       @ 0207031C 33ff2fe1

@ ======================================================================
@ sub_02070320  [arm]  addr=0x02070320 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020701C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070320:
    .arm
    add      sb, sb, #1               @ 02070320 019089e2
    cmp      sb, r6                   @ 02070324 060059e1
    blt      sub_020701C0             @ 02070328 a4ffffba
    add      sp, sp, #8               @ 0207032C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070330 f88fbde8
    .word    0x02169870          @ 02070334
    .word    0x000082EA          @ 02070338

@ ======================================================================
@ sub_0207033C  [arm]  addr=0x0207033C size=0x8C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207033C:
    .arm
    ldr      r2, [pc, #0x80]          @ 0207033C 80209fe5
    ldr      r3, [r2]                 @ 02070340 003092e5
    cmp      r3, #0                   @ 02070344 000053e3
    bxeq     lr                       @ 02070348 1eff2f01
    mov      r1, #0x38                @ 0207034C 3810a0e3
    mul      r1, r0, r1               @ 02070350 900101e0
    add      r3, r3, r1               @ 02070354 013083e0
    mov      r0, #0                   @ 02070358 0000a0e3
    str      r0, [r3, #0xc]           @ 0207035C 0c0083e5
    ldr      r3, [r2]                 @ 02070360 003092e5
    add      r3, r3, r1               @ 02070364 013083e0
    str      r0, [r3, #0x10]          @ 02070368 100083e5
    ldr      r3, [r2]                 @ 0207036C 003092e5
    add      r3, r3, r1               @ 02070370 013083e0
    str      r0, [r3, #0x14]          @ 02070374 140083e5
    ldr      r3, [r2]                 @ 02070378 003092e5
    add      r3, r3, r1               @ 0207037C 013083e0
    str      r0, [r3, #0x18]          @ 02070380 180083e5
    ldr      r3, [r2]                 @ 02070384 003092e5
    add      r3, r3, r1               @ 02070388 013083e0
    strb     r0, [r3, #0x1c]          @ 0207038C 1c00c3e5
    ldr      r3, [r2]                 @ 02070390 003092e5
    add      r3, r3, r1               @ 02070394 013083e0
    str      r0, [r3, #4]             @ 02070398 040083e5
    ldr      r3, [r2]                 @ 0207039C 003092e5
    add      r3, r3, r1               @ 020703A0 013083e0
    str      r0, [r3, #8]             @ 020703A4 080083e5
    ldr      r3, [r2]                 @ 020703A8 003092e5
    add      r3, r3, r1               @ 020703AC 013083e0
    strb     r0, [r3, #0x1d]          @ 020703B0 1d00c3e5
    ldr      r2, [r2]                 @ 020703B4 002092e5
    add      r1, r2, r1               @ 020703B8 011082e0
    strh     r0, [r1, #0x22]          @ 020703BC b202c1e1
    bx       lr                       @ 020703C0 1eff2fe1
    .word    0x02169870          @ 020703C4

@ ======================================================================
@ sub_020703C8  [arm]  addr=0x020703C8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020703C8:
    .arm
    ldr      r0, [pc, #0xc]           @ 020703C8 0c009fe5
    mov      r1, #0                   @ 020703CC 0010a0e3
    ldr      ip, [pc, #8]             @ 020703D0 08c09fe5 | func pointer
    str      r1, [r0]                 @ 020703D4 001080e5
    bx       ip                       @ 020703D8 1cff2fe1
    .word    0x02169870          @ 020703DC
    .word    0x0206F9A4          @ 020703E0 | func pointer -> sub_0206F9A4

@ ======================================================================
@ timer_020703E4  [arm]  addr=0x020703E4 size=0x28  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_get_tick, sub_0207040C
@   - Called from 3 known site(s)
@ ======================================================================
timer_020703E4:
    .arm
    push     {r3, r4, r5, lr}         @ 020703E4 38402de9
    mov      r5, r0                   @ 020703E8 0050a0e1
    bl       os_get_tick              @ 020703EC 9259feeb
    mov      r4, r0                   @ 020703F0 0040a0e1
    mov      r0, r5                   @ 020703F4 0500a0e1
    mov      r5, r1                   @ 020703F8 0150a0e1
    bl       sub_0207040C             @ 020703FC 020000eb
    str      r4, [r0, #0x30]          @ 02070400 304080e5
    str      r5, [r0, #0x34]          @ 02070404 345080e5
    pop      {r3, r4, r5, pc}         @ 02070408 3880bde8

@ ======================================================================
@ sub_0207040C  [arm]  addr=0x0207040C size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_0207040C:
    .arm
    ldr      r2, [pc, #0xc]           @ 0207040C 0c209fe5
    mov      r1, #0x38                @ 02070410 3810a0e3
    ldr      r2, [r2]                 @ 02070414 002092e5
    mla      r0, r1, r0, r2           @ 02070418 912020e0
    bx       lr                       @ 0207041C 1eff2fe1
    .word    0x02169870          @ 02070420

@ ======================================================================
@ sub_02070424  [arm]  addr=0x02070424 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02070424:
    .arm
    ldr      r2, [pc, #0x10]          @ 02070424 10209fe5
    mov      r1, #0x38                @ 02070428 3810a0e3
    ldr      r2, [r2]                 @ 0207042C 002092e5
    mla      r1, r0, r1, r2           @ 02070430 902121e0
    ldrb     r0, [r1, #0x1c]          @ 02070434 1c00d1e5
    bx       lr                       @ 02070438 1eff2fe1
    .word    0x02169870          @ 0207043C

@ ======================================================================
@ sub_02070440  [arm]  addr=0x02070440 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02070440:
    .arm
    ldr      r2, [pc, #0x10]          @ 02070440 10209fe5
    mov      r1, #0x38                @ 02070444 3810a0e3
    ldr      r2, [r2]                 @ 02070448 002092e5
    mla      r1, r0, r1, r2           @ 0207044C 902121e0
    ldrb     r0, [r1, #0x1d]          @ 02070450 1d00d1e5
    bx       lr                       @ 02070454 1eff2fe1
    .word    0x02169870          @ 02070458

@ ======================================================================
@ sub_0207045C  [arm]  addr=0x0207045C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020648F4, thunk_0206FA24, sub_02047078, sub_0206FB1C, sub_020610DC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0207045C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0207045C f8402de9
    mov      r5, r3                   @ 02070460 0350a0e1
    mov      r7, r1                   @ 02070464 0170a0e1
    mov      r6, r2                   @ 02070468 0260a0e1
    bl       sub_020648F4             @ 0207046C 20d1ffeb
    mov      r4, r0                   @ 02070470 0040a0e1
    cmp      r5, #0                   @ 02070474 000055e3
    beq      loc_020704CC             @ 02070478 1300000a
    bl       thunk_0206FA24           @ 0207047C 68fdffeb
    cmp      r0, #0                   @ 02070480 000050e3
    beq      loc_020704A4             @ 02070484 0600000a
    mov      r0, r4                   @ 02070488 0400a0e1
    mov      r1, r7                   @ 0207048C 0710a0e1
    mov      r2, r6                   @ 02070490 0620a0e1
    mov      r3, r5                   @ 02070494 0530a0e1
    bl       sub_02047078             @ 02070498 f65affeb
    cmp      r0, #0                   @ 0207049C 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020704A0 f880bd08
loc_020704A4:
    mov      r0, r4                   @ 020704A4 0400a0e1
    mov      r1, r7                   @ 020704A8 0710a0e1
    mov      r2, r6                   @ 020704AC 0620a0e1
    bl       sub_0206FB1C             @ 020704B0 99fdffeb
    cmp      r0, #0                   @ 020704B4 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020704B8 f880bd18
    ldr      r1, [pc, #0x1c]          @ 020704BC 1c109fe5
    mov      r0, #6                   @ 020704C0 0600a0e3
    bl       sub_020610DC             @ 020704C4 04c3ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020704C8 f880bde8
loc_020704CC:
    mov      r1, r7                   @ 020704CC 0710a0e1
    mov      r2, r6                   @ 020704D0 0620a0e1
    mov      r3, r5                   @ 020704D4 0530a0e1
    bl       sub_02047078             @ 020704D8 e65affeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020704DC f880bde8
    .word    0xFFFE82A2          @ 020704E0

@ ======================================================================
@ sub_020704E4  [arm]  addr=0x020704E4 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020648F4, sub_02064808, sub_0206F1D4, thunk_020612F4, memcpy_0201EADC, mi_cpu_copy8, sub_02047078, sub_02061338
@   - Called from 2 known site(s)
@ ======================================================================
sub_020704E4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020704E4 f0472de9
    mov      sb, r1                   @ 020704E8 0190a0e1
    mov      sl, r0                   @ 020704EC 00a0a0e1
    mov      r0, sb                   @ 020704F0 0900a0e1
    mov      r8, r2                   @ 020704F4 0280a0e1
    mov      r7, r3                   @ 020704F8 0370a0e1
    mov      r4, #0                   @ 020704FC 0040a0e3
    bl       sub_020648F4             @ 02070500 fbd0ffeb
    movs     r6, r0                   @ 02070504 0060b0e1
    bne      loc_02070534             @ 02070508 0900001a
    bl       sub_02064808             @ 0207050C bdd0ffeb
    cmp      r0, #0                   @ 02070510 000050e3
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02070514 f087bd18
    mov      r0, r4                   @ 02070518 0400a0e1
    bl       sub_0206F1D4             @ 0207051C 2cfbffeb
    ldrb     r0, [r0, #0x16]          @ 02070520 1600d0e5
    bl       sub_020648F4             @ 02070524 f2d0ffeb
    movs     r6, r0                   @ 02070528 0060b0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0207052C f087bd08
    mov      r4, #1                   @ 02070530 0140a0e3
loc_02070534:
    ldr      r0, [sp, #0x20]          @ 02070534 20009de5
    cmp      r0, #1                   @ 02070538 010050e3
    cmpeq    r4, #1                   @ 0207053C 01005403
    bne      loc_020705BC             @ 02070540 1d00001a
    mov      r5, #4                   @ 02070544 0450a0e3
    mov      r0, r5                   @ 02070548 0500a0e1
    add      r1, r7, #8               @ 0207054C 081087e2
    bl       thunk_020612F4           @ 02070550 67c3ffeb
    movs     r4, r0                   @ 02070554 0040b0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02070558 f087bd08
    ldr      r1, [pc, #0x70]          @ 0207055C 70109fe5 | ptr 0x0215176C
    mov      r2, #3                   @ 02070560 0320a0e3
    bl       memcpy_0201EADC          @ 02070564 5cb9feeb
    mov      r0, #1                   @ 02070568 0100a0e3
    lsl      r3, r0, sb               @ 0207056C 1039a0e1
    strb     sl, [r4, #3]             @ 02070570 03a0c4e5
    mov      r0, r8                   @ 02070574 0800a0e1
    mov      r2, r7                   @ 02070578 0720a0e1
    add      r1, r4, #8               @ 0207057C 081084e2
    str      r3, [r4, #4]             @ 02070580 043084e5
    bl       mi_cpu_copy8             @ 02070584 dd5efeeb
    mov      r8, #0                   @ 02070588 0080a0e3
    mov      r0, r6                   @ 0207058C 0600a0e1
    mov      r1, r4                   @ 02070590 0410a0e1
    add      r2, r7, #8               @ 02070594 082087e2
    mov      r3, r8                   @ 02070598 0830a0e1
    bl       sub_02047078             @ 0207059C b55affeb
    cmp      r4, #0                   @ 020705A0 000054e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020705A4 f087bd08
    mov      r0, r5                   @ 020705A8 0500a0e1
    mov      r1, r4                   @ 020705AC 0410a0e1
    mov      r2, r8                   @ 020705B0 0820a0e1
    bl       sub_02061338             @ 020705B4 5fc3ffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020705B8 f087bde8
loc_020705BC:
    mov      r0, r6                   @ 020705BC 0600a0e1
    mov      r1, r8                   @ 020705C0 0810a0e1
    mov      r2, r7                   @ 020705C4 0720a0e1
    mov      r3, #0                   @ 020705C8 0030a0e3
    bl       sub_02047078             @ 020705CC a95affeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020705D0 f087bde8
    .word    0x0215176C          @ 020705D4

@ ======================================================================
@ sub_020705D8  [arm]  addr=0x020705D8 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064954, sub_020610DC, sub_02070440
@   - Called from 1 known site(s)
@ ======================================================================
sub_020705D8:
    .arm
    push     {r4, r5, r6, lr}         @ 020705D8 70402de9
    mov      r6, r1                   @ 020705DC 0160a0e1
    mov      r5, r2                   @ 020705E0 0250a0e1
    bl       sub_02064954             @ 020705E4 dad0ffeb
    mov      r4, r0                   @ 020705E8 0040a0e1
    cmp      r4, #0xff                @ 020705EC ff0054e3
    bne      loc_02070604             @ 020705F0 0300001a
    ldr      r1, [pc, #0xe0]          @ 020705F4 e0109fe5
    mov      r0, #6                   @ 020705F8 0600a0e3
    bl       sub_020610DC             @ 020705FC b6c2ffeb
    pop      {r4, r5, r6, pc}         @ 02070600 7080bde8
loc_02070604:
    bl       sub_02070440             @ 02070604 8dffffeb
    cmp      r0, #4                   @ 02070608 040050e3
    addls    pc, pc, r0, lsl #2       @ 0207060C 00f18f90
    b        loc_020706CC             @ 02070610 2d0000ea
    .word    0xEA000003          @ 02070614
    .word    0xEA00000D          @ 02070618
    .word    0xEA000011          @ 0207061C
    .word    0xEA000015          @ 02070620
    .word    0xEA000019          @ 02070624
    .word    0xE1A00006          @ 02070628
    .word    0xEBFFFE24          @ 0207062C
    .word    0xE3500002          @ 02070630
    .word    0x38BD8070          @ 02070634
    .word    0xE3500005          @ 02070638
    .word    0x28BD8070          @ 0207063C
    .word    0xE1A00004          @ 02070640
    .word    0xE1A01006          @ 02070644
    .word    0xE1A02005          @ 02070648
    .word    0xEB000099          @ 0207064C
    .word    0xE8BD8070          @ 02070650
    .word    0xE1A00004          @ 02070654
    .word    0xE1A01006          @ 02070658
    .word    0xE1A02005          @ 0207065C
    .word    0xEB000094          @ 02070660
    .word    0xE8BD8070          @ 02070664
    .word    0xE1A00004          @ 02070668
    .word    0xE1A01006          @ 0207066C
    .word    0xE1A02005          @ 02070670
    .word    0xEB0000C1          @ 02070674
    .word    0xE8BD8070          @ 02070678
    .word    0xE1A00004          @ 0207067C
    .word    0xE1A01006          @ 02070680
    .word    0xE1A02005          @ 02070684
    .word    0xEB0000F6          @ 02070688
    .word    0xE8BD8070          @ 0207068C
    .word    0xE3A00038          @ 02070690
    .word    0xE00C0094          @ 02070694
    .word    0xE59F0040          @ 02070698
    .word    0xE3A03001          @ 0207069C
    .word    0xE5901000          @ 020706A0
    .word    0xE3A02000          @ 020706A4
    .word    0xE081100C          @ 020706A8
    .word    0xE5C1301D          @ 020706AC
    .word    0xE5901000          @ 020706B0
    .word    0xE081100C          @ 020706B4
    .word    0xE5812010          @ 020706B8
    .word    0xE5900000          @ 020706BC
    .word    0xE080000C          @ 020706C0
    .word    0xE5802018          @ 020706C4
    .word    0xE8BD8070          @ 020706C8
loc_020706CC:
    ldr      r1, [pc, #0x10]          @ 020706CC 10109fe5
    mov      r0, #6                   @ 020706D0 0600a0e3
    bl       sub_020610DC             @ 020706D4 80c2ffeb
    pop      {r4, r5, r6, pc}         @ 020706D8 7080bde8
    .word    0xFFFE8298          @ 020706DC
    .word    0x02169870          @ 020706E0
    .word    0xFFFE82B6          @ 020706E4

@ ======================================================================
@ sub_020706E8  [arm]  addr=0x020706E8 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02064954, sub_020610DC, sub_02070758, strlen_0201EC70, sub_0206DC7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020706E8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020706E8 f84f2de9
    sub      sp, sp, #8               @ 020706EC 08d04de2
    mov      sl, r1                   @ 020706F0 01a0a0e1
    mov      sb, r2                   @ 020706F4 0290a0e1
    bl       sub_02064954             @ 020706F8 95d0ffeb
    mov      r6, r0                   @ 020706FC 0060a0e1
    mov      fp, #0                   @ 02070700 00b0a0e3
    mov      r7, fp                   @ 02070704 0b70a0e1
    cmp      r6, #0xff                @ 02070708 ff0056e3
    bne      loc_02070724             @ 0207070C 0400001a
    ldr      r1, [pc, #0x190]         @ 02070710 90119fe5
    mov      r0, #6                   @ 02070714 0600a0e3
    bl       sub_020610DC             @ 02070718 6fc2ffeb
    add      sp, sp, #8               @ 0207071C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070720 f88fbde8
loc_02070724:
    cmp      sb, #0x14                @ 02070724 140059e3
    blo      sub_02070758             @ 02070728 0a00003a
    ldr      r1, [pc, #0x178]         @ 0207072C 78119fe5 | ptr 0x02151770
    mov      r0, sl                   @ 02070730 0a00a0e1
    mov      r2, #4                   @ 02070734 0420a0e3
    bl       strlen_0201EC70          @ 02070738 4cb9feeb
    cmp      r0, #0                   @ 0207073C 000050e3
    bne      sub_02070758             @ 02070740 0400001a
    mov      r0, sl                   @ 02070744 0a00a0e1
    mov      r1, sb                   @ 02070748 0910a0e1
    bl       sub_0206DC7C             @ 0207074C 4af5ffeb
    add      sp, sp, #8               @ 02070750 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070754 f88fbde8

@ ======================================================================
@ sub_02070758  [arm]  addr=0x02070758 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02070778, strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070758:
    .arm
    cmp      sb, #8                   @ 02070758 080059e3
    blt      sub_02070778             @ 0207075C 050000ba
    ldr      r1, [pc, #0x148]         @ 02070760 48119fe5 | ptr 0x0215176C
    mov      r0, sl                   @ 02070764 0a00a0e1
    mov      r2, #3                   @ 02070768 0320a0e3
    bl       strlen_0201C66C          @ 0207076C beaffeeb
    cmp      r0, #0                   @ 02070770 000050e3
    moveq    fp, #1                   @ 02070774 01b0a003

@ ======================================================================
@ sub_02070778  [arm]  addr=0x02070778 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, sub_02064808, sub_02064638
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070778:
    .arm
    cmp      fp, #1                   @ 02070778 01005be3
    bne      loc_02070818             @ 0207077C 2500001a
    add      r1, sp, #4               @ 02070780 04108de2
    add      r0, sl, #4               @ 02070784 04008ae2
    mov      r2, #4                   @ 02070788 0420a0e3
    ldrb     r6, [sl, #3]             @ 0207078C 0360dae5
    bl       mi_cpu_copy8             @ 02070790 5a5efeeb
    bl       sub_02064808             @ 02070794 1bd0ffeb
    cmp      r0, #0                   @ 02070798 000050e3
    bne      loc_020707BC             @ 0207079C 0600001a
    bl       sub_02064638             @ 020707A0 a4cfffeb
    ldr      r1, [sp, #4]             @ 020707A4 04109de5
    mov      r7, #1                   @ 020707A8 0170a0e3
    tst      r1, r7, lsl r0           @ 020707AC 170011e1
    bne      loc_0207080C             @ 020707B0 1500001a
    add      sp, sp, #8               @ 020707B4 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020707B8 f88fbde8
loc_020707BC:
    mov      r8, #0                   @ 020707BC 0080a0e3
    mov      r4, r8                   @ 020707C0 0840a0e1
    mov      r5, #1                   @ 020707C4 0150a0e3

@ ======================================================================
@ timer_020707C8  [arm]  addr=0x020707C8 size=0xF0  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02064638, sub_020704E4, timer_020707C8, os_get_tick
@   - Called from 1 known site(s)
@ ======================================================================
timer_020707C8:
    .arm
    ldr      r0, [sp, #4]             @ 020707C8 04009de5
    tst      r0, r5, lsl r8           @ 020707CC 150810e1
    beq      loc_020707FC             @ 020707D0 0900000a
    bl       sub_02064638             @ 020707D4 97cfffeb
    cmp      r8, r0                   @ 020707D8 000058e1
    moveq    r7, r5                   @ 020707DC 0570a001
    beq      loc_020707FC             @ 020707E0 0500000a
    mov      r0, r6                   @ 020707E4 0600a0e1
    mov      r1, r8                   @ 020707E8 0810a0e1
    mov      r2, sl                   @ 020707EC 0a20a0e1
    mov      r3, sb                   @ 020707F0 0930a0e1
    str      r4, [sp]                 @ 020707F4 00408de5
    bl       sub_020704E4             @ 020707F8 39ffffeb
loc_020707FC:
    add      r0, r8, #1               @ 020707FC 010088e2
    and      r8, r0, #0xff            @ 02070800 ff8000e2
    cmp      r8, #0x20                @ 02070804 200058e3
    blo      timer_020707C8           @ 02070808 eeffff3a
loc_0207080C:
    cmp      r7, #0                   @ 0207080C 000057e3
    addeq    sp, sp, #8               @ 02070810 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070814 f88fbd08
loc_02070818:
    ldr      r1, [pc, #0x94]          @ 02070818 94109fe5
    cmp      fp, #1                   @ 0207081C 01005be3
    ldr      r1, [r1]                 @ 02070820 001091e5
    mov      r0, #0x38                @ 02070824 3800a0e3
    mla      r4, r6, r0, r1           @ 02070828 961024e0
    ldr      r0, [r4, #4]             @ 0207082C 040094e5
    addeq    sl, sl, #8               @ 02070830 08a08a02
    subeq    sb, sb, #8               @ 02070834 08904902
    cmp      r0, #0                   @ 02070838 000050e3
    addeq    sp, sp, #8               @ 0207083C 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070840 f88fbd08
    ldr      r0, [r4, #8]             @ 02070844 080094e5
    cmp      r0, sb                   @ 02070848 090050e1
    addlt    sp, sp, #8               @ 0207084C 08d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070850 f88fbdb8
    ldr      r5, [r1, #0x704]         @ 02070854 045791e5
    cmp      r5, #0                   @ 02070858 000055e3
    beq      loc_02070874             @ 0207085C 0400000a
    ldr      r3, [r1, #0x714]         @ 02070860 143791e5
    mov      r0, r6                   @ 02070864 0600a0e1
    mov      r1, sl                   @ 02070868 0a10a0e1
    mov      r2, sb                   @ 0207086C 0920a0e1
    blx      r5                       @ 02070870 35ff2fe1
loc_02070874:
    ldr      r0, [pc, #0x38]          @ 02070874 38009fe5
    ldr      r0, [r0]                 @ 02070878 000090e5
    ldr      r0, [r0, #0x708]         @ 0207087C 080790e5
    cmp      r0, #0                   @ 02070880 000050e3
    ldrne    r0, [r4, #0x2c]          @ 02070884 2c009415
    cmpne    r0, #0                   @ 02070888 00005013
    addeq    sp, sp, #8               @ 0207088C 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02070890 f88fbd08
    bl       os_get_tick              @ 02070894 6858feeb
    str      r0, [r4, #0x24]          @ 02070898 240084e5
    str      r1, [r4, #0x28]          @ 0207089C 281084e5
    add      sp, sp, #8               @ 020708A0 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020708A4 f88fbde8
    .word    0xFFFE8298          @ 020708A8
    .word    0x02151770          @ 020708AC
    .word    0x0215176C          @ 020708B0
    .word    0x02169870          @ 020708B4

@ ======================================================================
@ timer_020708B8  [arm]  addr=0x020708B8 size=0xC8  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02070440, sub_0206FEC4
@   - Called from 0 known site(s)
@ ======================================================================
timer_020708B8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020708B8 f8402de9
    sub      sp, sp, #8               @ 020708BC 08d04de2
    ldr      r4, [pc, #0xb4]          @ 020708C0 b4409fe5
    mov      r3, #0x38                @ 020708C4 3830a0e3
    ldr      r4, [r4]                 @ 020708C8 004094e5
    mov      r7, r1                   @ 020708CC 0170a0e1
    mla      r4, r0, r3, r4           @ 020708D0 904324e0
    mov      r6, r2                   @ 020708D4 0260a0e1
    bl       sub_02070440             @ 020708D8 d8feffeb
    strb     r0, [r4, #0x1e]          @ 020708DC 1e00c4e5
    mov      r0, r7                   @ 020708E0 0700a0e1
    bl       sub_0206FEC4             @ 020708E4 76fdffeb
    mov      r5, r0                   @ 020708E8 0050a0e1
    cmp      r5, #4                   @ 020708EC 040055e3
    addls    pc, pc, r5, lsl #2       @ 020708F0 05f18f90
    b        loc_02070970             @ 020708F4 1d0000ea
    .word    0xEA00001C          @ 020708F8
    .word    0xEA000002          @ 020708FC
    .word    0xEA000018          @ 02070900
    .word    0xEA000017          @ 02070904
    .word    0xEA000016          @ 02070908
    .word    0xE3560008          @ 0207090C
    .word    0x128DD008          @ 02070910
    .word    0x18BD80F8          @ 02070914
    .word    0xE28D1000          @ 02070918
    .word    0xE1A00007          @ 0207091C
    .word    0xE3A02008          @ 02070920
    .word    0xEBFE5DF5          @ 02070924
    .word    0xE59D1000          @ 02070928
    .word    0xE3A00000          @ 0207092C
    .word    0xE58D1000          @ 02070930
    .word    0xE5841018          @ 02070934
    .word    0xE5840010          @ 02070938
    .word    0xE5940004          @ 0207093C
    .word    0xE3500000          @ 02070940
    .word    0x0A000005          @ 02070944
    .word    0xE5941008          @ 02070948
    .word    0xE5940018          @ 0207094C
    .word    0xE1510000          @ 02070950
    .word    0xA3A00002          @ 02070954
    .word    0xA5C4001D          @ 02070958
    .word    0xAA000003          @ 0207095C
    .word    0xE3A00004          @ 02070960
    .word    0xEA000000          @ 02070964
    .word    0xE3A00003          @ 02070968
    .word    0xE5C4001D          @ 0207096C
loc_02070970:
    strh     r5, [r4, #0x22]          @ 02070970 b252c4e1
    add      sp, sp, #8               @ 02070974 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02070978 f880bde8
    .word    0x02169870          @ 0207097C

@ ======================================================================
@ timer_02070980  [arm]  addr=0x02070980 size=0x50  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02070440, timer_020709D0, sub_020610DC
@   - Called from 0 known site(s)
@ ======================================================================
timer_02070980:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02070980 f8402de9
    ldr      r3, [pc, #0xd4]          @ 02070984 d4309fe5
    mov      r7, r0                   @ 02070988 0070a0e1
    ldr      r4, [r3]                 @ 0207098C 004093e5
    mov      r3, #0x38                @ 02070990 3830a0e3
    mla      r4, r7, r3, r4           @ 02070994 974324e0
    mov      r6, r1                   @ 02070998 0160a0e1
    mov      r5, r2                   @ 0207099C 0250a0e1
    bl       sub_02070440             @ 020709A0 a6feffeb
    cmp      r0, #2                   @ 020709A4 020050e3
    bne      loc_020709E4             @ 020709A8 0d00001a
    ldr      r3, [r4, #0x10]          @ 020709AC 103094e5
    ldr      r0, [r4, #8]             @ 020709B0 080094e5
    add      r1, r3, r5               @ 020709B4 051083e0
    cmp      r1, r0                   @ 020709B8 000051e1
    ble      timer_020709D0           @ 020709BC 030000da
    ldr      r1, [pc, #0x9c]          @ 020709C0 9c109fe5
    mov      r0, #6                   @ 020709C4 0600a0e3
    bl       sub_020610DC             @ 020709C8 c3c1ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020709CC f880bde8

@ ======================================================================
@ timer_020709D0  [arm]  addr=0x020709D0 size=0x98  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, os_get_tick
@   - Called from 1 known site(s)
@ ======================================================================
timer_020709D0:
    .arm
    ldr      r1, [r4, #4]             @ 020709D0 041094e5
    mov      r0, r6                   @ 020709D4 0600a0e1
    mov      r2, r5                   @ 020709D8 0520a0e1
    add      r1, r1, r3               @ 020709DC 031081e0
    bl       mi_cpu_copy8             @ 020709E0 c65dfeeb
loc_020709E4:
    ldr      r0, [r4, #0x10]          @ 020709E4 100094e5
    add      r0, r0, r5               @ 020709E8 050080e0
    str      r0, [r4, #0x10]          @ 020709EC 100084e5
    ldr      r2, [r4, #0x18]          @ 020709F0 182094e5
    cmp      r0, r2                   @ 020709F4 020050e1
    bne      loc_02070A34             @ 020709F8 0d00001a
    mov      r0, #1                   @ 020709FC 0100a0e3
    strb     r0, [r4, #0x1d]          @ 02070A00 1d00c4e5
    mov      r1, #0                   @ 02070A04 0010a0e3
    str      r1, [r4, #0x10]          @ 02070A08 101084e5
    ldr      r0, [pc, #0x4c]          @ 02070A0C 4c009fe5
    str      r1, [r4, #0x18]          @ 02070A10 181084e5
    ldr      r0, [r0]                 @ 02070A14 000090e5
    ldr      r5, [r0, #0x704]         @ 02070A18 045790e5
    cmp      r5, #0                   @ 02070A1C 000055e3
    beq      loc_02070A34             @ 02070A20 0300000a
    ldr      r1, [r4, #4]             @ 02070A24 041094e5
    ldr      r3, [r0, #0x714]         @ 02070A28 143790e5
    mov      r0, r7                   @ 02070A2C 0700a0e1
    blx      r5                       @ 02070A30 35ff2fe1
loc_02070A34:
    ldr      r0, [pc, #0x24]          @ 02070A34 24009fe5
    ldr      r0, [r0]                 @ 02070A38 000090e5
    ldr      r0, [r0, #0x708]         @ 02070A3C 080790e5
    cmp      r0, #0                   @ 02070A40 000050e3
    ldrne    r0, [r4, #0x2c]          @ 02070A44 2c009415
    cmpne    r0, #0                   @ 02070A48 00005013
    popeq    {r3, r4, r5, r6, r7, pc} @ 02070A4C f880bd08
    bl       os_get_tick              @ 02070A50 f957feeb
    str      r0, [r4, #0x24]          @ 02070A54 240084e5
    str      r1, [r4, #0x28]          @ 02070A58 281084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02070A5C f880bde8
    .word    0x02169870          @ 02070A60
    .word    0xFFFE82AC          @ 02070A64

@ ======================================================================
@ sub_02070A68  [arm]  addr=0x02070A68 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207040C, thunk_020612F4, sub_020610DC, mi_cpu_copy8, sub_02067AE0, sub_02061338
@   - Called from 0 known site(s)
@ ======================================================================
sub_02070A68:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02070A68 f8432de9
    mov      r7, r0                   @ 02070A6C 0070a0e1
    mov      r6, r1                   @ 02070A70 0160a0e1
    mov      r5, r2                   @ 02070A74 0250a0e1
    bl       sub_0207040C             @ 02070A78 63feffeb
    mov      r4, r0                   @ 02070A7C 0040a0e1
    ldrb     r0, [r4, #0x1e]          @ 02070A80 1e00d4e5
    strb     r0, [r4, #0x1d]          @ 02070A84 1d00c4e5
    ldrh     r0, [r4, #0x22]          @ 02070A88 b202d4e1
    cmp      r0, #2                   @ 02070A8C 020050e3
    cmpne    r0, #3                   @ 02070A90 03005013
    beq      loc_02070AA0             @ 02070A94 0100000a
    cmp      r0, #4                   @ 02070A98 040050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02070A9C f883bd18
loc_02070AA0:
    mov      sb, #4                   @ 02070AA0 0490a0e3
    mov      r0, sb                   @ 02070AA4 0900a0e1
    mov      r1, r5                   @ 02070AA8 0510a0e1
    bl       thunk_020612F4           @ 02070AAC 10c2ffeb
    movs     r8, r0                   @ 02070AB0 0080b0e1
    bne      loc_02070AC8             @ 02070AB4 0300001a
    ldr      r1, [pc, #0x3c]          @ 02070AB8 3c109fe5
    mov      r0, #9                   @ 02070ABC 0900a0e3
    bl       sub_020610DC             @ 02070AC0 85c1ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02070AC4 f883bde8
loc_02070AC8:
    mov      r0, r6                   @ 02070AC8 0600a0e1
    mov      r1, r8                   @ 02070ACC 0810a0e1
    mov      r2, r5                   @ 02070AD0 0520a0e1
    bl       mi_cpu_copy8             @ 02070AD4 895dfeeb
    ldrh     r1, [r4, #0x22]          @ 02070AD8 b212d4e1
    mov      r0, r7                   @ 02070ADC 0700a0e1
    mov      r2, r8                   @ 02070AE0 0820a0e1
    bl       sub_02067AE0             @ 02070AE4 fddbffeb
    mov      r0, sb                   @ 02070AE8 0900a0e1
    mov      r1, r8                   @ 02070AEC 0810a0e1
    mov      r2, #0                   @ 02070AF0 0020a0e3
    bl       sub_02061338             @ 02070AF4 0fc2ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02070AF8 f883bde8
    .word    0xFFFE8517          @ 02070AFC

@ ======================================================================
@ sub_02070B00  [arm]  addr=0x02070B00 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020648F4, sub_0204722C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02070B00:
    .arm
    push     {r3, lr}                 @ 02070B00 08402de9
    bl       sub_020648F4             @ 02070B04 7acfffeb
    bl       sub_0204722C             @ 02070B08 c759ffeb
    ldr      r1, [pc, #0xc]           @ 02070B0C 0c109fe5
    add      r0, r0, r1               @ 02070B10 010080e0
    cmp      r0, #0                   @ 02070B14 000050e3
    movle    r0, #0                   @ 02070B18 0000a0d3
    pop      {r3, pc}                 @ 02070B1C 0880bde8
    .word    0xFFFFFDF9          @ 02070B20

@ ======================================================================
@ timer_02070B24  [arm]  addr=0x02070B24 size=0x50  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02064954, sub_02064638, os_get_tick, sub_0207040C
@   - Called from 1 known site(s)
@ ======================================================================
timer_02070B24:
    .arm
    push     {r3, r4, r5, lr}         @ 02070B24 38402de9
    bl       sub_02064954             @ 02070B28 89cfffeb
    mov      r5, r0                   @ 02070B2C 0050a0e1
    cmp      r5, #0x20                @ 02070B30 200055e3
    pophs    {r3, r4, r5, pc}         @ 02070B34 3880bd28
    bl       sub_02064638             @ 02070B38 beceffeb
    cmp      r5, r0                   @ 02070B3C 000055e1
    popeq    {r3, r4, r5, pc}         @ 02070B40 3880bd08
    bl       os_get_tick              @ 02070B44 bc57feeb
    mov      r4, r0                   @ 02070B48 0040a0e1
    mov      r0, r5                   @ 02070B4C 0500a0e1
    mov      r5, r1                   @ 02070B50 0150a0e1
    bl       sub_0207040C             @ 02070B54 2cfeffeb
    str      r4, [r0, #0x30]          @ 02070B58 304080e5
    str      r5, [r0, #0x34]          @ 02070B5C 345080e5
    pop      {r3, r4, r5, pc}         @ 02070B60 3880bde8
    .word    0xE59F0004          @ 02070B64
    .word    0xE5900000          @ 02070B68
    .word    0xE12FFF1E          @ 02070B6C
    .word    0x02167174          @ 02070B70

@ ======================================================================
@ sub_02070B74  [arm]  addr=0x02070B74 size=0xF4  category=unknown
@   - References strings: "Fri, 03 Mar 2006 01:28:13 GMT"
@   - Calls: strlen, sub_0200F108, sub_0200F728, sub_0201EA14, sub_020201C0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02070B74:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02070B74 f8412de9
    sub      sp, sp, #0x3c            @ 02070B78 3cd04de2
    mov      r4, r0                   @ 02070B7C 0040a0e1
    bl       strlen                   @ 02070B80 9cb7feeb
    mov      r5, r0                   @ 02070B84 0050a0e1
    ldr      r0, [pc, #0x1d8]         @ 02070B88 d8019fe5 | string "Fri, 03 Mar 2006 01:28:13 GMT"
    bl       strlen                   @ 02070B8C 99b7feeb
    cmp      r5, r0                   @ 02070B90 000055e1
    ldrsbeq  r0, [r4, #7]             @ 02070B94 d700d401
    cmpeq    r0, #0x20                @ 02070B98 20005003
    ldrsbeq  r0, [r4, #0xb]           @ 02070B9C db00d401
    cmpeq    r0, #0x20                @ 02070BA0 20005003
    ldrsbeq  r0, [r4, #0x10]          @ 02070BA4 d001d401
    cmpeq    r0, #0x20                @ 02070BA8 20005003
    ldrsbeq  r0, [r4, #0x13]          @ 02070BAC d301d401
    cmpeq    r0, #0x3a                @ 02070BB0 3a005003
    ldrsbeq  r0, [r4, #0x16]          @ 02070BB4 d601d401
    cmpeq    r0, #0x3a                @ 02070BB8 3a005003
    ldrsbeq  r0, [r4, #0x19]          @ 02070BBC d901d401
    cmpeq    r0, #0x20                @ 02070BC0 20005003
    bne      loc_02070D5C             @ 02070BC4 6400001a
    add      r6, sp, #0x2c            @ 02070BC8 2c608de2
    add      r5, sp, #0x20            @ 02070BCC 20508de2
    mov      r0, r6                   @ 02070BD0 0600a0e1
    mov      r1, r5                   @ 02070BD4 0510a0e1
    bl       sub_0200F108             @ 02070BD8 4a79feeb
    cmp      r0, #0                   @ 02070BDC 000050e3
    bne      loc_02070D5C             @ 02070BE0 5d00001a
    mov      r0, r6                   @ 02070BE4 0600a0e1
    mov      r1, r5                   @ 02070BE8 0510a0e1
    bl       sub_0200F728             @ 02070BEC cd7afeeb
    mov      r5, r0                   @ 02070BF0 0050a0e1
    mov      r6, r1                   @ 02070BF4 0160a0e1
    mvn      r0, #0                   @ 02070BF8 0000e0e3
    cmp      r6, r0                   @ 02070BFC 000056e1
    cmpeq    r5, r0                   @ 02070C00 00005501
    beq      loc_02070D5C             @ 02070C04 5400000a
    add      r0, sp, #0               @ 02070C08 00008de2
    mov      r1, r4                   @ 02070C0C 0410a0e1
    bl       sub_0201EA14             @ 02070C10 7fb7feeb
    mov      r4, #0                   @ 02070C14 0040a0e3
    ldr      r7, [pc, #0x14c]         @ 02070C18 4c719fe5
    add      r0, sp, #0xc             @ 02070C1C 0c008de2
    str      r4, [r7]                 @ 02070C20 004087e5
    strb     r4, [sp, #7]             @ 02070C24 0740cde5
    strb     r4, [sp, #0xb]           @ 02070C28 0b40cde5
    strb     r4, [sp, #0x10]          @ 02070C2C 1040cde5
    strb     r4, [sp, #0x13]          @ 02070C30 1340cde5
    strb     r4, [sp, #0x16]          @ 02070C34 1640cde5
    strb     r4, [sp, #0x19]          @ 02070C38 1940cde5
    bl       sub_020201C0             @ 02070C3C 5fbdfeeb
    ldr      r1, [r7]                 @ 02070C40 001097e5
    str      r0, [sp, #0x2c]          @ 02070C44 2c008de5
    cmp      r1, #0x22                @ 02070C48 220051e3
    beq      loc_02070D5C             @ 02070C4C 4200000a
    sub      r1, r0, #0x7d0           @ 02070C50 7d1e40e2
    mov      r0, #0xd                 @ 02070C54 0d00a0e3
    ldr      r8, [pc, #0x110]         @ 02070C58 10819fe5 | ptr 0x021517A8
    str      r1, [sp, #0x2c]          @ 02070C5C 2c108de5
    str      r0, [sp, #0x30]          @ 02070C60 30008de5
    add      r7, sp, #8               @ 02070C64 08708de2

@ ======================================================================
@ sub_02070C68  [arm]  addr=0x02070C68 size=0x110  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EB5C, sub_02070C68, sub_020201C0, sub_0200F728
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070C68:
    .arm
    ldr      r0, [r8, r4, lsl #2]     @ 02070C68 040198e7
    mov      r1, r7                   @ 02070C6C 0710a0e1
    bl       sub_0201EB5C             @ 02070C70 b9b7feeb
    cmp      r0, #0                   @ 02070C74 000050e3
    addeq    r0, r4, #1               @ 02070C78 01008402
    streq    r0, [sp, #0x30]          @ 02070C7C 30008d05
    beq      loc_02070C90             @ 02070C80 0200000a
    add      r4, r4, #1               @ 02070C84 014084e2
    cmp      r4, #0xc                 @ 02070C88 0c0054e3
    blt      sub_02070C68             @ 02070C8C f5ffffba
loc_02070C90:
    ldr      r0, [sp, #0x30]          @ 02070C90 30009de5
    cmp      r0, #0xc                 @ 02070C94 0c0050e3
    bhi      loc_02070D5C             @ 02070C98 2f00008a
    ldr      r7, [pc, #0xc8]          @ 02070C9C c8709fe5
    mov      r4, #0                   @ 02070CA0 0040a0e3
    add      r0, sp, #5               @ 02070CA4 05008de2
    str      r4, [r7]                 @ 02070CA8 004087e5
    bl       sub_020201C0             @ 02070CAC 43bdfeeb
    ldr      r1, [r7]                 @ 02070CB0 001097e5
    str      r0, [sp, #0x34]          @ 02070CB4 34008de5
    cmp      r1, #0x22                @ 02070CB8 220051e3
    beq      loc_02070D5C             @ 02070CBC 2600000a
    add      r0, sp, #0x11            @ 02070CC0 11008de2
    str      r4, [r7]                 @ 02070CC4 004087e5
    bl       sub_020201C0             @ 02070CC8 3cbdfeeb
    ldr      r1, [r7]                 @ 02070CCC 001097e5
    str      r0, [sp, #0x20]          @ 02070CD0 20008de5
    cmp      r1, #0x22                @ 02070CD4 220051e3
    beq      loc_02070D5C             @ 02070CD8 1f00000a
    add      r0, sp, #0x14            @ 02070CDC 14008de2
    str      r4, [r7]                 @ 02070CE0 004087e5
    bl       sub_020201C0             @ 02070CE4 35bdfeeb
    ldr      r1, [r7]                 @ 02070CE8 001097e5
    str      r0, [sp, #0x24]          @ 02070CEC 24008de5
    cmp      r1, #0x22                @ 02070CF0 220051e3
    beq      loc_02070D5C             @ 02070CF4 1800000a
    add      r0, sp, #0x17            @ 02070CF8 17008de2
    str      r4, [r7]                 @ 02070CFC 004087e5
    bl       sub_020201C0             @ 02070D00 2ebdfeeb
    ldr      r1, [r7]                 @ 02070D04 001097e5
    str      r0, [sp, #0x28]          @ 02070D08 28008de5
    cmp      r1, #0x22                @ 02070D0C 220051e3
    beq      loc_02070D5C             @ 02070D10 1100000a
    add      r0, sp, #0x2c            @ 02070D14 2c008de2
    add      r1, sp, #0x20            @ 02070D18 20108de2
    bl       sub_0200F728             @ 02070D1C 817afeeb
    sub      r3, r4, #1               @ 02070D20 013044e2
    mov      r2, r3                   @ 02070D24 0320a0e1
    cmp      r1, r3                   @ 02070D28 030051e1
    cmpeq    r0, r2                   @ 02070D2C 02005001
    beq      loc_02070D5C             @ 02070D30 0900000a
    ldr      r2, [pc, #0x38]          @ 02070D34 38209fe5
    subs     r0, r5, r0               @ 02070D38 000055e0
    str      r0, [r2, #0xc]           @ 02070D3C 0c0082e5
    sbc      r0, r6, r1               @ 02070D40 0100c6e0
    str      r0, [r2, #0x10]          @ 02070D44 100082e5
    stmib    r2, {r5, r6}             @ 02070D48 600082e9
    mov      r0, #1                   @ 02070D4C 0100a0e3
    str      r0, [r2]                 @ 02070D50 000082e5
    add      sp, sp, #0x3c            @ 02070D54 3cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02070D58 f881bde8
loc_02070D5C:
    mov      r0, #0                   @ 02070D5C 0000a0e3
    add      sp, sp, #0x3c            @ 02070D60 3cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02070D64 f881bde8
    .word    0x021517D8          @ 02070D68 | ptr to string "Fri, 03 Mar 2006 01:28:13 GMT"
    .word    0x02160034          @ 02070D6C
    .word    0x021517A8          @ 02070D70
    .word    0x02169874          @ 02070D74

@ ======================================================================
@ thunk_02070D78  [arm]  addr=0x02070D78 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02070D78:
    .arm
    mov      r0, #0                   @ 02070D78 0000a0e3
    mov      r1, r0                   @ 02070D7C 0010a0e1
    bx       lr                       @ 02070D80 1eff2fe1

@ ======================================================================
@ thunk_02070D84  [arm]  addr=0x02070D84 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02070D84:
    .arm
    ldr      r0, [pc]                 @ 02070D84 00009fe5 | ptr 0x021517F8
    bx       lr                       @ 02070D88 1eff2fe1
    .word    0x021517F8          @ 02070D8C

@ ======================================================================
@ sub_02070D90  [arm]  addr=0x02070D90 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070D90:
    .arm
    push     {r4, lr}                 @ 02070D90 10402de9
    ldr      r4, [pc, #0x20]          @ 02070D94 20409fe5
    ldr      r0, [pc, #0x20]          @ 02070D98 20009fe5
    mov      r1, r4                   @ 02070D9C 0410a0e1
    mov      r2, #4                   @ 02070DA0 0420a0e3
    bl       mi_cpu_copy8             @ 02070DA4 d55cfeeb
    ldr      r1, [pc, #0x14]          @ 02070DA8 14109fe5
    mov      r2, #0                   @ 02070DAC 0020a0e3
    mov      r0, r4                   @ 02070DB0 0400a0e1
    strb     r2, [r1, #4]             @ 02070DB4 0420c1e5
    pop      {r4, pc}                 @ 02070DB8 1080bde8
    .word    0x02169888          @ 02070DBC
    .word    0x02FFFE0C          @ 02070DC0
    .word    0x02169888          @ 02070DC4

@ ======================================================================
@ sub_02070DC8  [arm]  addr=0x02070DC8 size=0x58  category=unknown
@   - References strings: "[SDK+NINTENDO:WiFi3.3.30001.200910291651"
@   - Calls: thunk_02000B64, sub_02073298, sub_02070E60, sub_02070E20, sub_02072E54
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070DC8:
    .arm
    push     {r3, r4, r5, lr}         @ 02070DC8 38402de9
    mov      r5, r0                   @ 02070DCC 0050a0e1
    ldr      r0, [pc, #0x40]          @ 02070DD0 40009fe5 | string "[SDK+NINTENDO:WiFi3.3.30001.200910291651]"
    bl       thunk_02000B64           @ 02070DD4 623ffeeb
    ldr      r4, [pc, #0x3c]          @ 02070DD8 3c409fe5 | ptr 0x021517FC
    ldr      r0, [r4]                 @ 02070DDC 000094e5
    cmp      r0, #0                   @ 02070DE0 000050e3
    movne    r0, #0                   @ 02070DE4 0000a013
    popne    {r3, r4, r5, pc}         @ 02070DE8 3880bd18
    bl       sub_02073298             @ 02070DEC 290900eb
    str      r5, [r4]                 @ 02070DF0 005084e5
    bl       sub_02070E60             @ 02070DF4 190000eb
    bl       sub_02070E20             @ 02070DF8 080000eb
    movs     r5, r0                   @ 02070DFC 0050b0e1
    bpl      loc_02070E10             @ 02070E00 0200005a
    bl       sub_02072E54             @ 02070E04 120800eb
    mov      r0, #0                   @ 02070E08 0000a0e3
    str      r0, [r4]                 @ 02070E0C 000084e5
loc_02070E10:
    mov      r0, r5                   @ 02070E10 0500a0e1
    pop      {r3, r4, r5, pc}         @ 02070E14 3880bde8
    .word    0x02000C18          @ 02070E18 | ptr to string "[SDK+NINTENDO:WiFi3.3.30001.200910291651]"
    .word    0x021517FC          @ 02070E1C

@ ======================================================================
@ sub_02070E20  [arm]  addr=0x02070E20 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071078, sub_020713AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070E20:
    .arm
    push     {r4, lr}                 @ 02070E20 10402de9
    ldr      r0, [pc, #0x28]          @ 02070E24 28009fe5 | ptr 0x021517FC
    ldr      r0, [r0]                 @ 02070E28 000090e5
    ldr      r0, [r0, #0x20]          @ 02070E2C 200090e5
    bl       sub_02071078             @ 02070E30 900000eb
    movs     r4, r0                   @ 02070E34 0040b0e1
    bmi      loc_02070E4C             @ 02070E38 0300004a
    ldr      r0, [pc, #0x14]          @ 02070E3C 14009fe5 | ptr 0x02151838
    bl       sub_020713AC             @ 02070E40 590100eb
    ldr      r1, [pc, #0x10]          @ 02070E44 10109fe5
    str      r0, [r1, #0xc]           @ 02070E48 0c0081e5
loc_02070E4C:
    mov      r0, r4                   @ 02070E4C 0400a0e1
    pop      {r4, pc}                 @ 02070E50 1080bde8
    .word    0x021517FC          @ 02070E54
    .word    0x02151838          @ 02070E58
    .word    0x02169890          @ 02070E5C

@ ======================================================================
@ sub_02070E60  [arm]  addr=0x02070E60 size=0x200  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02050F3C, sub_0204F180, thunk_02050EA4, thunk_02050AF4, sub_02050C38
@   - Called from 1 known site(s)
@ ======================================================================
sub_02070E60:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02070E60 f8402de9
    ldr      r7, [pc, #0x140]         @ 02070E64 40719fe5 | ptr 0x021517FC
    ldr      r5, [pc, #0x140]         @ 02070E68 40519fe5
    mov      r4, #0                   @ 02070E6C 0040a0e3
    ldr      r6, [r7]                 @ 02070E70 006097e5
    mov      r0, r5                   @ 02070E74 0500a0e1
    mov      r1, r4                   @ 02070E78 0410a0e1
    mov      r2, #0x30                @ 02070E7C 3020a0e3
    bl       mi_cpu_fill8             @ 02070E80 405cfeeb
    ldr      r2, [r6, #0x18]          @ 02070E84 182096e5
    ldr      r0, [pc, #0x124]         @ 02070E88 24019fe5
    ldr      r1, [pc, #0x124]         @ 02070E8C 24119fe5 | func pointer
    str      r2, [r0, #0x14]          @ 02070E90 142080e5
    ldr      r2, [r6, #0x1c]          @ 02070E94 1c2096e5
    str      r2, [r0, #0x18]          @ 02070E98 182080e5
    str      r1, [r0, #0x20]          @ 02070E9C 201080e5
    str      r4, [r0, #0x24]          @ 02070EA0 244080e5
    str      r4, [r0, #0x28]          @ 02070EA4 284080e5
    ldr      r1, [r0]                 @ 02070EA8 001090e5
    str      r1, [r0, #0x3c]          @ 02070EAC 3c1080e5
    ldr      r0, [r6, #0x24]          @ 02070EB0 240096e5
    cmp      r0, #0                   @ 02070EB4 000050e3
    ldreq    r0, [r7, #4]             @ 02070EB8 04009705
    str      r0, [r5, #0x20]          @ 02070EBC 200085e5
    ldr      r0, [r6, #0x28]          @ 02070EC0 280096e5
    cmp      r0, #0                   @ 02070EC4 000050e3
    bne      loc_02070EE0             @ 02070EC8 0400001a
    ldr      r1, [pc, #0xd8]          @ 02070ECC d8109fe5 | ptr 0x021517FC
    ldr      r0, [r5, #0x20]          @ 02070ED0 200095e5
    ldr      r1, [r1]                 @ 02070ED4 001091e5
    ldr      r1, [r1, #0x18]          @ 02070ED8 181091e5
    blx      r1                       @ 02070EDC 31ff2fe1
loc_02070EE0:
    str      r0, [r5, #0x1c]          @ 02070EE0 1c0085e5
    ldr      r2, [r6, #0x30]          @ 02070EE4 302096e5
    ldr      r0, [pc, #0xcc]          @ 02070EE8 cc009fe5
    cmp      r2, #0                   @ 02070EEC 000052e3
    moveq    r2, #0x240               @ 02070EF0 092da003
    cmp      r2, r0                   @ 02070EF4 000052e1
    movgt    r2, r0                   @ 02070EF8 0020a0c1
    bgt      loc_02070F08             @ 02070EFC 010000ca
    cmp      r2, #0x240               @ 02070F00 090d52e3
    movlt    r2, #0x240               @ 02070F04 092da0b3
loc_02070F08:
    ldr      r7, [r6, #0x34]          @ 02070F08 347096e5
    ldr      r1, [pc, #0xac]          @ 02070F0C ac109fe5 | ptr 0x02151820
    sub      r4, r2, #0x28            @ 02070F10 284042e2
    cmp      r7, #0                   @ 02070F14 000057e3
    moveq    r7, #0x10c0              @ 02070F18 437da003
    ldr      r0, [pc, #0xa0]          @ 02070F1C a0009fe5
    mov      r3, #0                   @ 02070F20 0030a0e3
    strh     r7, [r1, #2]             @ 02070F24 b270c1e1
    lsl      r2, r4, #1               @ 02070F28 8420a0e1
    strh     r2, [r1, #4]             @ 02070F2C b420c1e1
    str      r4, [r5, #0x24]          @ 02070F30 244085e5
    str      r3, [r0]                 @ 02070F34 003080e5
    ldr      r0, [r6]                 @ 02070F38 000096e5
    mov      r2, #1                   @ 02070F3C 0120a0e3
    cmp      r0, #0                   @ 02070F40 000050e3
    ldreq    r0, [pc, #0x68]          @ 02070F44 68009f05
    ldreq    r1, [pc, #0x78]          @ 02070F48 78109f05 | ptr 0x02070FDC
    streq    r3, [r0, #8]             @ 02070F4C 08308005
    streq    r2, [r5]                 @ 02070F50 00208505
    streq    r1, [r5, #0xc]           @ 02070F54 0c108505
    beq      loc_02070F78             @ 02070F58 0600000a
    ldr      r1, [pc, #0x68]          @ 02070F5C 68109fe5 | ptr 0x02071048
    ldr      r0, [pc, #0x4c]          @ 02070F60 4c009fe5
    str      r3, [r5]                 @ 02070F64 003085e5
    str      r1, [r5, #0xc]           @ 02070F68 0c1085e5
    str      r2, [r0, #8]             @ 02070F6C 082080e5
    ldr      r0, [r0, #4]             @ 02070F70 040090e5
    str      r0, [r5, #0x28]          @ 02070F74 280085e5
loc_02070F78:
    ldr      r0, [r6, #0x2c]          @ 02070F78 2c0096e5
    cmp      r0, #0                   @ 02070F7C 000050e3
    moveq    r0, #0xb                 @ 02070F80 0b00a003
    bl       sub_02050F3C             @ 02070F84 ec7fffeb
    ldr      r0, [pc, #0x40]          @ 02070F88 40009fe5 | func pointer
    bl       sub_0204F180             @ 02070F8C 7b78ffeb
    ldr      r0, [pc, #0x3c]          @ 02070F90 3c009fe5 | func pointer
    bl       thunk_02050EA4           @ 02070F94 c27fffeb
    ldr      r0, [pc, #0x38]          @ 02070F98 38009fe5 | func pointer
    bl       thunk_02050AF4           @ 02070F9C d47effeb
    mov      r0, r5                   @ 02070FA0 0500a0e1
    bl       sub_02050C38             @ 02070FA4 237fffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02070FA8 f880bde8
    .word    0x021517FC          @ 02070FAC
    .word    0x021698A0          @ 02070FB0
    .word    0x02169890          @ 02070FB4
    .word    0x02071060          @ 02070FB8 | func pointer -> sub_02071060
    .word    0x000005DC          @ 02070FBC
    .word    0x02151820          @ 02070FC0
    .word    0x02164FD8          @ 02070FC4
    .word    0x02070FDC          @ 02070FC8
    .word    0x02071048          @ 02070FCC
    .word    0x0205149C          @ 02070FD0 | func pointer -> sub_0205149C
    .word    0x02072D78          @ 02070FD4 | func pointer -> sub_02072D78
    .word    0x02073398          @ 02070FD8 | func pointer -> sub_02073398
    .word    0xE59F004C          @ 02070FDC
    .word    0xE59F104C          @ 02070FE0
    .word    0xE590C000          @ 02070FE4
    .word    0xE59F0048          @ 02070FE8
    .word    0xE59C3004          @ 02070FEC
    .word    0xE59F2044          @ 02070FF0
    .word    0xE5813000          @ 02070FF4
    .word    0xE59C3008          @ 02070FF8
    .word    0xE59F103C          @ 02070FFC
    .word    0xE5803000          @ 02071000
    .word    0xE59C300C          @ 02071004
    .word    0xE59F0034          @ 02071008
    .word    0xE5823000          @ 0207100C
    .word    0xE59C2010          @ 02071010
    .word    0xE5812000          @ 02071014
    .word    0xE59C2014          @ 02071018
    .word    0xE5812004          @ 0207101C
    .word    0xE5901008          @ 02071020
    .word    0xE3811002          @ 02071024
    .word    0xE5801008          @ 02071028
    .word    0xE12FFF1E          @ 0207102C
    .word    0x021517FC          @ 02071030
    .word    0x02164FD8          @ 02071034
    .word    0x02164F98          @ 02071038
    .word    0x02164FB4          @ 0207103C
    .word    0x02164FF8          @ 02071040
    .word    0x02169890          @ 02071044
    .word    0xE59F000C          @ 02071048
    .word    0xE5901008          @ 0207104C
    .word    0xE3811002          @ 02071050
    .word    0xE5801008          @ 02071054
    .word    0xE12FFF1E          @ 02071058
    .word    0x02169890          @ 0207105C

@ ======================================================================
@ sub_02071060  [arm]  addr=0x02071060 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204F0E0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02071060:
    .arm
    push     {r3, lr}                 @ 02071060 08402de9
    bl       sub_0204F0E0             @ 02071064 1d78ffeb
    cmp      r0, #0                   @ 02071068 000050e3
    movne    r0, #1                   @ 0207106C 0100a013
    moveq    r0, #0                   @ 02071070 0000a003
    pop      {r3, pc}                 @ 02071074 0880bde8

@ ======================================================================
@ sub_02071078  [arm]  addr=0x02071078 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02005BF8, sub_020710F0, sub_020711B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071078:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02071078 f8402de9
    mov      r5, r0                   @ 0207107C 0050a0e1
    mov      r6, #0x2c                @ 02071080 2c60a0e3
    mul      r1, r5, r6               @ 02071084 950601e0
    ldr      r0, [pc, #0x70]          @ 02071088 70009fe5 | ptr 0x021517FC
    lsl      r2, r5, #2               @ 0207108C 0521a0e1
    add      r2, r2, #3               @ 02071090 032082e2
    ldr      r0, [r0]                 @ 02071094 000090e5
    add      r1, r1, #3               @ 02071098 031081e2
    bic      r4, r2, #3               @ 0207109C 0340c2e3
    bic      r2, r1, #3               @ 020710A0 0320c1e3
    ldr      r1, [r0, #0x18]          @ 020710A4 181090e5
    add      r0, r2, r4               @ 020710A8 040082e0
    blx      r1                       @ 020710AC 31ff2fe1
    movs     r7, r0                   @ 020710B0 0070b0e1
    subeq    r0, r6, #0x2d            @ 020710B4 2d004602
    popeq    {r3, r4, r5, r6, r7, pc} @ 020710B8 f880bd08
    ldr      r0, [pc, #0x40]          @ 020710BC 40009fe5
    mov      r1, r7                   @ 020710C0 0710a0e1
    mov      r2, r5                   @ 020710C4 0520a0e1
    bl       sub_02005BF8             @ 020710C8 ca52feeb
    cmp      r5, #0                   @ 020710CC 000055e3
    add      r4, r7, r4               @ 020710D0 044087e0
    ble      sub_020710F0             @ 020710D4 050000da
loc_020710D8:
    mov      r0, r4                   @ 020710D8 0400a0e1
    bl       sub_020711B8             @ 020710DC 350000eb
    sub      r5, r5, #1               @ 020710E0 015045e2
    cmp      r5, #0                   @ 020710E4 000055e3
    add      r4, r4, #0x2c            @ 020710E8 2c4084e2
    bgt      loc_020710D8             @ 020710EC f9ffffca

@ ======================================================================
@ sub_020710F0  [arm]  addr=0x020710F0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020710F0:
    .arm
    ldr      r1, [pc, #0x10]          @ 020710F0 10109fe5
    mov      r0, #0                   @ 020710F4 0000a0e3
    str      r7, [r1]                 @ 020710F8 007081e5
    pop      {r3, r4, r5, r6, r7, pc} @ 020710FC f880bde8
    .word    0x021517FC          @ 02071100
    .word    0x021698D4          @ 02071104
    .word    0x021698D0          @ 02071108

@ ======================================================================
@ sub_0207110C  [arm]  addr=0x0207110C size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207110C:
    .arm
    push     {r4, lr}                 @ 0207110C 10402de9
    ldr      r4, [pc, #0x30]          @ 02071110 30409fe5
    ldr      r1, [r4, #0x20]          @ 02071114 201094e5
    ldr      r0, [r4, #0x18]          @ 02071118 180094e5
    cmp      r1, r0                   @ 0207111C 000051e1
    mvnlt    r0, #0                   @ 02071120 0000e0b3
    poplt    {r4, pc}                 @ 02071124 1080bdb8
    ldr      r1, [pc, #0x1c]          @ 02071128 1c109fe5 | ptr 0x021517FC
    ldr      r0, [r4]                 @ 0207112C 000094e5
    ldr      r1, [r1]                 @ 02071130 001091e5
    ldr      r1, [r1, #0x1c]          @ 02071134 1c1091e5
    blx      r1                       @ 02071138 31ff2fe1
    mov      r0, #0                   @ 0207113C 0000a0e3
    str      r0, [r4]                 @ 02071140 000084e5
    pop      {r4, pc}                 @ 02071144 1080bde8
    .word    0x021698D0          @ 02071148
    .word    0x021517FC          @ 0207114C

@ ======================================================================
@ sub_02071150  [arm]  addr=0x02071150 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005CB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071150:
    .arm
    push     {r3, lr}                 @ 02071150 08402de9
    mov      r2, r0                   @ 02071154 0020a0e1
    ldr      r0, [pc, #0x14]          @ 02071158 14009fe5
    add      r1, sp, #0               @ 0207115C 00108de2
    bl       sub_02005CB4             @ 02071160 d352feeb
    cmp      r0, #0                   @ 02071164 000050e3
    ldrne    r0, [sp]                 @ 02071168 00009d15
    moveq    r0, #0                   @ 0207116C 0000a003
    pop      {r3, pc}                 @ 02071170 0880bde8
    .word    0x021698D4          @ 02071174

@ ======================================================================
@ sub_02071178  [arm]  addr=0x02071178 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071150
@   - Called from 7 known site(s)
@ ======================================================================
sub_02071178:
    .arm
    push     {r4, r5, r6, lr}         @ 02071178 70402de9
    mov      r4, r2                   @ 0207117C 0240a0e1
    mov      r6, r0                   @ 02071180 0060a0e1
    mov      r0, r4                   @ 02071184 0400a0e1
    mov      r5, r1                   @ 02071188 0150a0e1
    bl       sub_02071150             @ 0207118C efffffeb
    cmp      r0, #0                   @ 02071190 000050e3
    popeq    {r4, r5, r6, pc}         @ 02071194 7080bd08
    str      r6, [r0]                 @ 02071198 006080e5
    str      r5, [r0, #4]             @ 0207119C 045080e5
    mov      r1, #0                   @ 020711A0 0010a0e3
    str      r1, [r0, #8]             @ 020711A4 081080e5
    ldrsb    r1, [r5, #0xaf]          @ 020711A8 df1ad5e1
    strb     r1, [r0, #0xc]           @ 020711AC 0c10c0e5
    strb     r4, [r0, #0xd]           @ 020711B0 0d40c0e5
    pop      {r4, r5, r6, pc}         @ 020711B4 7080bde8

@ ======================================================================
@ sub_020711B8  [arm]  addr=0x020711B8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005C20
@   - Called from 4 known site(s)
@ ======================================================================
sub_020711B8:
    .arm
    push     {r3, lr}                 @ 020711B8 08402de9
    movs     r1, r0                   @ 020711BC 0010b0e1
    popeq    {r3, pc}                 @ 020711C0 0880bd08
    ldr      r0, [pc, #8]             @ 020711C4 08009fe5
    mov      r2, #0                   @ 020711C8 0020a0e3
    bl       sub_02005C20             @ 020711CC 9352feeb
    pop      {r3, pc}                 @ 020711D0 0880bde8
    .word    0x021698D4          @ 020711D4

@ ======================================================================
@ sub_020711D8  [arm]  addr=0x020711D8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020711D8:
    .arm
    ldr      r1, [r0, #0xa0]          @ 020711D8 a01090e5
    cmp      r1, #0                   @ 020711DC 000051e3
    ldreq    r1, [r0, #0xa4]          @ 020711E0 a4109005
    mov      r0, r1                   @ 020711E4 0100a0e1
    bx       lr                       @ 020711E8 1eff2fe1

@ ======================================================================
@ sub_020711EC  [arm]  addr=0x020711EC size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005C20, sub_020711B8
@   - Called from 4 known site(s)
@ ======================================================================
sub_020711EC:
    .arm
    push     {r3, r4, r5, lr}         @ 020711EC 38402de9
    movs     r5, r1                   @ 020711F0 0150b0e1
    beq      loc_02071204             @ 020711F4 0200000a
    ldrsb    r1, [r5, #0xd]           @ 020711F8 dd10d5e1
    tst      r1, #1                   @ 020711FC 010011e3
    beq      loc_0207120C             @ 02071200 0100000a
loc_02071204:
    mov      r2, #1                   @ 02071204 0120a0e3
    b        loc_02071210             @ 02071208 000000ea
loc_0207120C:
    mov      r2, #0                   @ 0207120C 0020a0e3
loc_02071210:
    mov      r1, r5                   @ 02071210 0510a0e1
    bl       sub_02005C20             @ 02071214 8152feeb
    movs     r4, r0                   @ 02071218 0040b0e1
    bne      loc_02071228             @ 0207121C 0100001a
    mov      r0, r5                   @ 02071220 0500a0e1
    bl       sub_020711B8             @ 02071224 e3ffffeb
loc_02071228:
    mov      r0, #0                   @ 02071228 0000a0e3
    cmp      r4, #0                   @ 0207122C 000054e3
    mvneq    r0, #0x29                @ 02071230 2900e003
    pop      {r3, r4, r5, pc}         @ 02071234 3880bde8

@ ======================================================================
@ sub_02071238  [arm]  addr=0x02071238 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020711D8, sub_020711EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071238:
    .arm
    push     {r4, lr}                 @ 02071238 10402de9
    mov      r4, r1                   @ 0207123C 0140a0e1
    bl       sub_020711D8             @ 02071240 e4ffffeb
    mov      r1, r4                   @ 02071244 0410a0e1
    bl       sub_020711EC             @ 02071248 e7ffffeb
    pop      {r4, pc}                 @ 0207124C 1080bde8

@ ======================================================================
@ sub_02071250  [arm]  addr=0x02071250 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005BF8, sub_020711EC, sub_02005CB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071250:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02071250 f8402de9
    sub      sp, sp, #0x28            @ 02071254 28d04de2
    mov      r6, r1                   @ 02071258 0160a0e1
    ldrsb    r2, [r6, #0xd]           @ 0207125C dd20d6e1
    mov      r7, r0                   @ 02071260 0070a0e1
    cmp      r2, #1                   @ 02071264 010052e3
    bne      loc_020712A8             @ 02071268 0e00001a
    add      r5, sp, #8               @ 0207126C 08508de2
    mov      r4, #1                   @ 02071270 0140a0e3
    add      r1, sp, #0               @ 02071274 00108de2
    mov      r0, r5                   @ 02071278 0500a0e1
    mov      r2, r4                   @ 0207127C 0420a0e1
    bl       sub_02005BF8             @ 02071280 5c52feeb
    mov      r0, r7                   @ 02071284 0700a0e1
    mov      r1, r6                   @ 02071288 0610a0e1
    str      r5, [r6, #8]             @ 0207128C 085086e5
    bl       sub_020711EC             @ 02071290 d5ffffeb
    add      r1, sp, #4               @ 02071294 04108de2
    mov      r0, r5                   @ 02071298 0500a0e1
    mov      r2, r4                   @ 0207129C 0420a0e1
    bl       sub_02005CB4             @ 020712A0 8352feeb
    b        loc_020712B8             @ 020712A4 030000ea
loc_020712A8:
    mov      r2, #0                   @ 020712A8 0020a0e3
    str      r2, [r6, #8]             @ 020712AC 082086e5
    bl       sub_020711EC             @ 020712B0 cdffffeb
    str      r0, [sp, #4]             @ 020712B4 04008de5
loc_020712B8:
    ldr      r0, [sp, #4]             @ 020712B8 04009de5
    add      sp, sp, #0x28            @ 020712BC 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020712C0 f880bde8

@ ======================================================================
@ thunk_020712C4  [arm]  addr=0x020712C4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_020712C4:
    .arm
    ldr      r0, [r0, #0xa0]          @ 020712C4 a00090e5
    ldr      ip, [pc]                 @ 020712C8 00c09fe5 | func pointer
    bx       ip                       @ 020712CC 1cff2fe1
    .word    0x02071250          @ 020712D0 | func pointer -> sub_02071250

@ ======================================================================
@ thunk_020712D4  [arm]  addr=0x020712D4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020712D4:
    .arm
    ldr      r0, [r0, #0xa4]          @ 020712D4 a40090e5
    ldr      ip, [pc]                 @ 020712D8 00c09fe5 | func pointer
    bx       ip                       @ 020712DC 1cff2fe1
    .word    0x02071250          @ 020712E0 | func pointer -> sub_02071250

@ ======================================================================
@ sub_020712E4  [arm]  addr=0x020712E4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020711D8, sub_02071250
@   - Called from 1 known site(s)
@ ======================================================================
sub_020712E4:
    .arm
    push     {r4, lr}                 @ 020712E4 10402de9
    mov      r4, r1                   @ 020712E8 0140a0e1
    bl       sub_020711D8             @ 020712EC b9ffffeb
    mov      r1, r4                   @ 020712F0 0410a0e1
    bl       sub_02071250             @ 020712F4 d5ffffeb
    pop      {r4, pc}                 @ 020712F8 1080bde8

@ ======================================================================
@ sub_020712FC  [arm]  addr=0x020712FC size=0xB0  category=unknown
@   - Contains a loop
@   - Calls: sub_02005DF0, os_disable_irq, sub_02005A2C, sub_02005CB4, sub_02005C20, sub_020711B8, sub_02005A5C, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_020712FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020712FC f8472de9
    sub      sp, sp, #4               @ 02071300 04d04de2
    mov      r4, #0                   @ 02071304 0040a0e3
    mov      sb, r0                   @ 02071308 0090a0e1
    mov      sl, r4                   @ 0207130C 04a0a0e1
    add      r6, sp, #0               @ 02071310 00608de2
    mov      r5, #1                   @ 02071314 0150a0e3
loc_02071318:
    mov      r0, sb                   @ 02071318 0900a0e1
    mov      r1, r6                   @ 0207131C 0610a0e1
    mov      r2, r5                   @ 02071320 0520a0e1
    bl       sub_02005DF0             @ 02071324 b152feeb
    ldr      r0, [sp]                 @ 02071328 00009de5
    cmp      r0, #0                   @ 0207132C 000050e3
    addeq    sp, sp, #4               @ 02071330 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02071334 f887bd08
    ldr      r1, [r0]                 @ 02071338 001090e5
    blx      r1                       @ 0207133C 31ff2fe1
    mov      r8, r0                   @ 02071340 0080a0e1
    bl       os_disable_irq           @ 02071344 ea57feeb
    mov      r7, r0                   @ 02071348 0070a0e1
    bl       sub_02005A2C             @ 0207134C b651feeb
    mov      r0, sb                   @ 02071350 0900a0e1
    mov      r1, r4                   @ 02071354 0410a0e1
    mov      r2, r4                   @ 02071358 0420a0e1
    bl       sub_02005CB4             @ 0207135C 5452feeb
    ldr      r0, [sp]                 @ 02071360 00009de5
    ldr      r0, [r0, #4]             @ 02071364 040090e5
    cmp      r0, #0                   @ 02071368 000050e3
    strne    r8, [r0, #0xa8]          @ 0207136C a8808015
    ldr      r0, [sp]                 @ 02071370 00009de5
    ldr      r0, [r0, #8]             @ 02071374 080090e5
    cmp      r0, #0                   @ 02071378 000050e3
    beq      loc_0207138C             @ 0207137C 0200000a
    mov      r1, r8                   @ 02071380 0810a0e1
    mov      r2, sl                   @ 02071384 0a20a0e1
    bl       sub_02005C20             @ 02071388 2452feeb
loc_0207138C:
    ldr      r0, [sp]                 @ 0207138C 00009de5
    bl       sub_020711B8             @ 02071390 88ffffeb
    bl       sub_02005A5C             @ 02071394 b051feeb
    mov      r0, r7                   @ 02071398 0700a0e1
    bl       os_restore_irq           @ 0207139C d957feeb
    b        loc_02071318             @ 020713A0 dcffffea
    .word    0xE28DD004          @ 020713A4
    .word    0xE8BD87F8          @ 020713A8

@ ======================================================================
@ sub_020713AC  [arm]  addr=0x020713AC size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020714D4, sub_02071178, sub_020712E4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020713AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020713AC 38402de9
    ldr      r1, [pc, #0x9c]          @ 020713B0 9c109fe5 | ptr 0x021517FC
    ldr      r1, [r1]                 @ 020713B4 001091e5
    cmp      r1, #0                   @ 020713B8 000051e3
    mvneq    r0, #0x26                @ 020713BC 2600e003
    popeq    {r3, r4, r5, pc}         @ 020713C0 3880bd08
    bl       sub_020714D4             @ 020713C4 420000eb
    movs     r4, r0                   @ 020713C8 0040b0e1
    mvneq    r0, #0x30                @ 020713CC 3000e003
    popeq    {r3, r4, r5, pc}         @ 020713D0 3880bd08
    mov      r5, #1                   @ 020713D4 0150a0e3
    ldr      r0, [pc, #0x78]          @ 020713D8 78009fe5 | func pointer
    mov      r1, r4                   @ 020713DC 0410a0e1
    mov      r2, r5                   @ 020713E0 0520a0e1
    bl       sub_02071178             @ 020713E4 63ffffeb
    mov      r1, r0                   @ 020713E8 0010a0e1
    mov      r0, r4                   @ 020713EC 0400a0e1
    bl       sub_020712E4             @ 020713F0 bbffffeb
    cmp      r4, #0                   @ 020713F4 000054e3
    mov      r1, #0                   @ 020713F8 0010a0e3
    beq      loc_0207140C             @ 020713FC 0200000a
    ldrsh    r0, [r4, #0xac]          @ 02071400 fc0ad4e1
    tst      r0, #1                   @ 02071404 010010e3
    movne    r1, r5                   @ 02071408 0510a011
loc_0207140C:
    cmp      r1, #0                   @ 0207140C 000051e3
    beq      loc_0207144C             @ 02071410 0d00000a
    ldrsb    r0, [r4, #0xaf]          @ 02071414 df0ad4e1
    mov      r1, #1                   @ 02071418 0110a0e3
    cmp      r0, #0                   @ 0207141C 000050e3
    cmpne    r0, #4                   @ 02071420 04005013
    movne    r1, #0                   @ 02071424 0010a013
    cmp      r1, #0                   @ 02071428 000051e3
    ldrne    r0, [pc, #0x28]          @ 0207142C 28009f15
    ldrne    r1, [r0]                 @ 02071430 00109015
    addne    r1, r1, #1               @ 02071434 01108112
    strne    r1, [r0]                 @ 02071438 00108015
    ldreq    r0, [pc, #0x18]          @ 0207143C 18009f05
    ldreq    r1, [r0, #4]             @ 02071440 04109005
    addeq    r1, r1, #1               @ 02071444 01108102
    streq    r1, [r0, #4]             @ 02071448 04108005
loc_0207144C:
    mov      r0, r4                   @ 0207144C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02071450 3880bde8
    .word    0x021517FC          @ 02071454
    .word    0x02071460          @ 02071458 | func pointer -> sub_02071460
    .word    0x021698FC          @ 0207145C

@ ======================================================================
@ sub_02071460  [arm]  addr=0x02071460 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02054288
@   - Called from 0 known site(s)
@ ======================================================================
sub_02071460:
    .arm
    push     {r4, lr}                 @ 02071460 10402de9
    ldr      r4, [r0, #4]             @ 02071464 044090e5
    mov      r0, r4                   @ 02071468 0400a0e1
    bl       sub_02054288             @ 0207146C 858bffeb
    ldrsb    r0, [r4, #0xaf]          @ 02071470 df0ad4e1
    ldr      r1, [r4, #0xa4]          @ 02071474 a41094e5
    cmp      r0, #4                   @ 02071478 040050e3
    addls    pc, pc, r0, lsl #2       @ 0207147C 00f18f90
    b        loc_020714C0             @ 02071480 0e0000ea
    .word    0xEA000003          @ 02071484
    .word    0xEA000006          @ 02071488
    .word    0xEA00000A          @ 0207148C
    .word    0xEA00000A          @ 02071490
    .word    0xEAFFFFFF          @ 02071494
    .word    0xE2810020          @ 02071498
    .word    0xEBFF8BC1          @ 0207149C
    .word    0xEBFF8BA5          @ 020714A0
    .word    0xEA000005          @ 020714A4
    .word    0xEBFF8BA3          @ 020714A8
    .word    0xEBFF8B80          @ 020714AC
    .word    0xE59F0018          @ 020714B0
    .word    0xEBFF8BC1          @ 020714B4
    .word    0xEA000000          @ 020714B8
    .word    0xEBFF8B7C          @ 020714BC
loc_020714C0:
    mov      r0, #1                   @ 020714C0 0100a0e3
    strh     r0, [r4, #0xac]          @ 020714C4 bc0ac4e1
    mov      r0, #0                   @ 020714C8 0000a0e3
    pop      {r4, pc}                 @ 020714CC 1080bde8
    .word    0x02072150          @ 020714D0 | func pointer -> sub_02072150

@ ======================================================================
@ sub_020714D4  [arm]  addr=0x020714D4 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207153C, os_disable_irq, mi_cpu_fill8, sub_020715E4, sub_020734A0, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020714D4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020714D4 f8402de9
    mov      r7, r0                   @ 020714D8 0070a0e1
    bl       sub_0207153C             @ 020714DC 160000eb
    mov      r4, r0                   @ 020714E0 0040a0e1
    bl       os_disable_irq           @ 020714E4 8257feeb
    ldr      r1, [pc, #0x48]          @ 020714E8 48109fe5 | ptr 0x021517FC
    mov      r6, r0                   @ 020714EC 0060a0e1
    ldr      r1, [r1]                 @ 020714F0 001091e5
    mov      r0, r4                   @ 020714F4 0400a0e1
    ldr      r1, [r1, #0x18]          @ 020714F8 181091e5
    blx      r1                       @ 020714FC 31ff2fe1
    movs     r5, r0                   @ 02071500 0050b0e1
    beq      loc_02071528             @ 02071504 0700000a
    mov      r2, r4                   @ 02071508 0420a0e1
    mov      r1, #0                   @ 0207150C 0010a0e3
    bl       mi_cpu_fill8             @ 02071510 9c5afeeb
    mov      r0, r5                   @ 02071514 0500a0e1
    mov      r1, r7                   @ 02071518 0710a0e1
    bl       sub_020715E4             @ 0207151C 300000eb
    mov      r0, r5                   @ 02071520 0500a0e1
    bl       sub_020734A0             @ 02071524 dd0700eb
loc_02071528:
    mov      r0, r6                   @ 02071528 0600a0e1
    bl       os_restore_irq           @ 0207152C 7557feeb
    mov      r0, r5                   @ 02071530 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02071534 f880bde8
    .word    0x021517FC          @ 02071538

@ ======================================================================
@ sub_0207153C  [arm]  addr=0x0207153C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207328C, sub_020715BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207153C:
    .arm
    push     {r3, r4, r5, lr}         @ 0207153C 38402de9
    mov      r5, r0                   @ 02071540 0050a0e1
    ldrh     r0, [r5, #2]             @ 02071544 b200d5e1
    mov      r4, #0xbc                @ 02071548 bc40a0e3
    cmp      r0, #0                   @ 0207154C 000050e3
    beq      loc_02071578             @ 02071550 0800000a
    add      r4, r4, #0x114           @ 02071554 454f84e2
    bl       thunk_0207328C           @ 02071558 4b0700eb
    add      r4, r4, r0               @ 0207155C 004084e0
    ldrh     r0, [r5, #8]             @ 02071560 b800d5e1
    bl       thunk_0207328C           @ 02071564 480700eb
    add      r4, r4, r0               @ 02071568 004084e0
    add      r0, r5, #0x10            @ 0207156C 100085e2
    bl       sub_020715BC             @ 02071570 110000eb
    add      r4, r4, r0               @ 02071574 004084e0
loc_02071578:
    ldrh     r0, [r5, #6]             @ 02071578 b600d5e1
    cmp      r0, #0                   @ 0207157C 000050e3
    beq      loc_020715B4             @ 02071580 0b00000a
    add      r4, r4, #0x110           @ 02071584 114e84e2
    bl       thunk_0207328C           @ 02071588 3f0700eb
    add      r4, r4, r0               @ 0207158C 004084e0
    ldrh     r0, [r5, #0xa]           @ 02071590 ba00d5e1
    bl       thunk_0207328C           @ 02071594 3c0700eb
    add      r4, r4, r0               @ 02071598 004084e0
    ldrh     r0, [r5, #0xc]           @ 0207159C bc00d5e1
    bl       thunk_0207328C           @ 020715A0 390700eb
    add      r4, r4, r0               @ 020715A4 004084e0
    add      r0, r5, #0x14            @ 020715A8 140085e2
    bl       sub_020715BC             @ 020715AC 020000eb
    add      r4, r4, r0               @ 020715B0 004084e0
loc_020715B4:
    mov      r0, r4                   @ 020715B4 0400a0e1
    pop      {r3, r4, r5, pc}         @ 020715B8 3880bde8

@ ======================================================================
@ sub_020715BC  [arm]  addr=0x020715BC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207328C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020715BC:
    .arm
    push     {r3, r4, r5, lr}         @ 020715BC 38402de9
    mov      r5, r0                   @ 020715C0 0050a0e1
    ldrb     r0, [r5, #3]             @ 020715C4 0300d5e5
    lsl      r0, r0, #2               @ 020715C8 0001a0e1
    bl       thunk_0207328C           @ 020715CC 2e0700eb
    mov      r4, r0                   @ 020715D0 0040a0e1
    ldrh     r0, [r5]                 @ 020715D4 b000d5e1
    bl       thunk_0207328C           @ 020715D8 2b0700eb
    add      r0, r4, r0               @ 020715DC 000084e0
    pop      {r3, r4, r5, pc}         @ 020715E0 3880bde8

@ ======================================================================
@ sub_020715E4  [arm]  addr=0x020715E4 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071704, sub_020716DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020715E4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020715E4 f8402de9
    mov      r6, r1                   @ 020715E8 0160a0e1
    ldrh     r1, [r6, #2]             @ 020715EC b210d6e1
    ldrsb    r2, [r6]                 @ 020715F0 d020d6e1
    mov      r7, r0                   @ 020715F4 0070a0e1
    ldrsb    r0, [r6, #1]             @ 020715F8 d100d6e1
    strb     r2, [r7, #0xaf]          @ 020715FC af20c7e5
    cmp      r1, #0                   @ 02071600 000051e3
    strb     r0, [r7, #0xae]          @ 02071604 ae00c7e5
    add      r5, r7, #0xbc            @ 02071608 bc5087e2
    beq      loc_02071664             @ 0207160C 1400000a
    ldrh     r3, [r6, #4]             @ 02071610 b430d6e1
    mov      r1, r5                   @ 02071614 0510a0e1
    add      r0, r5, #0x114           @ 02071618 450f85e2
    add      r2, r6, #0x10            @ 0207161C 102086e2
    mov      r4, r5                   @ 02071620 0540a0e1
    str      r5, [r7, #0xa0]          @ 02071624 a05087e5
    strh     r3, [r5, #0xfc]          @ 02071628 bc3fc5e1
    bl       sub_02071704             @ 0207162C 340000eb
    ldrh     r2, [r6, #2]             @ 02071630 b220d6e1
    add      r1, r7, #0x48            @ 02071634 481087e2
    bl       sub_020716DC             @ 02071638 270000eb
    ldrh     r2, [r6, #8]             @ 0207163C b820d6e1
    add      r1, r7, #0x5c            @ 02071640 5c1087e2
    bl       sub_020716DC             @ 02071644 240000eb
    mov      r2, #0                   @ 02071648 0020a0e3
    ldrh     r3, [r6, #0xe]           @ 0207164C be30d6e1
    add      r1, r4, #0x100           @ 02071650 011c84e2
    mov      r5, r0                   @ 02071654 0050a0e1
    strh     r3, [r1, #0xa]           @ 02071658 ba30c1e1
    str      r2, [r4, #0x110]         @ 0207165C 102184e5
    str      r2, [r4, #0x10c]         @ 02071660 0c2184e5
loc_02071664:
    ldrh     r0, [r6, #6]             @ 02071664 b600d6e1
    cmp      r0, #0                   @ 02071668 000050e3
    ldreq    r0, [pc, #0x64]          @ 0207166C 64009f05
    ldreq    r0, [r0]                 @ 02071670 00009005
    ldreq    r0, [r0, #0xa4]          @ 02071674 a4009005
    streq    r0, [r7, #0xa4]          @ 02071678 a4008705
    beq      loc_020716D0             @ 0207167C 1300000a
    str      r5, [r7, #0xa4]          @ 02071680 a45087e5
    mov      r1, r5                   @ 02071684 0510a0e1
    add      r0, r5, #0x110           @ 02071688 110e85e2
    add      r2, r6, #0x14            @ 0207168C 142086e2
    mov      r4, r5                   @ 02071690 0540a0e1
    str      r7, [r5, #0x10c]         @ 02071694 0c7185e5
    bl       sub_02071704             @ 02071698 190000eb
    ldrh     r2, [r6, #6]             @ 0207169C b620d6e1
    add      r1, r7, #0x54            @ 020716A0 541087e2
    bl       sub_020716DC             @ 020716A4 0c0000eb
    ldrh     r2, [r6, #0xa]           @ 020716A8 ba20d6e1
    add      r1, r7, #0x64            @ 020716AC 641087e2
    bl       sub_020716DC             @ 020716B0 090000eb
    ldrh     r2, [r6, #0xc]           @ 020716B4 bc20d6e1
    add      r1, r5, #0xf8            @ 020716B8 f81085e2
    bl       sub_020716DC             @ 020716BC 060000eb
    mov      r1, #0                   @ 020716C0 0010a0e3
    str      r1, [r4, #0x108]         @ 020716C4 081184e5
    mov      r5, r0                   @ 020716C8 0050a0e1
    str      r1, [r4, #0x104]         @ 020716CC 041184e5
loc_020716D0:
    mov      r0, r5                   @ 020716D0 0500a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020716D4 f880bde8
    .word    0x0216989C          @ 020716D8

@ ======================================================================
@ sub_020716DC  [arm]  addr=0x020716DC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207328C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020716DC:
    .arm
    push     {r4, lr}                 @ 020716DC 10402de9
    mov      r4, r0                   @ 020716E0 0040a0e1
    mov      r3, r4                   @ 020716E4 0430a0e1
    cmp      r2, #0                   @ 020716E8 000052e3
    moveq    r3, #0                   @ 020716EC 0030a003
    mov      r0, r2                   @ 020716F0 0200a0e1
    stm      r1, {r2, r3}             @ 020716F4 0c0081e8
    bl       thunk_0207328C           @ 020716F8 e30600eb
    add      r0, r4, r0               @ 020716FC 000084e0
    pop      {r4, pc}                 @ 02071700 1080bde8

@ ======================================================================
@ sub_02071704  [arm]  addr=0x02071704 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020715BC, sub_02005BF8, sub_02005E68, sub_020053CC, sub_02005764
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071704:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02071704 f8402de9
    sub      sp, sp, #8               @ 02071708 08d04de2
    mov      r5, r2                   @ 0207170C 0250a0e1
    mov      r7, r0                   @ 02071710 0070a0e1
    mov      r0, r5                   @ 02071714 0500a0e1
    mov      r6, r1                   @ 02071718 0160a0e1
    bl       sub_020715BC             @ 0207171C a6ffffeb
    mov      r4, r0                   @ 02071720 0040a0e1
    ldrb     r2, [r5, #3]             @ 02071724 0320d5e5
    mov      r0, r6                   @ 02071728 0600a0e1
    mov      r1, r7                   @ 0207172C 0710a0e1
    bl       sub_02005BF8             @ 02071730 3051feeb
    add      r0, r6, #0xe0            @ 02071734 e00086e2
    bl       sub_02005E68             @ 02071738 ca51feeb
    ldrh     r2, [r5]                 @ 0207173C b020d5e1
    ldrb     r1, [r5, #2]             @ 02071740 0210d5e5
    add      r0, r6, #0x20            @ 02071744 200086e2
    str      r2, [sp]                 @ 02071748 00208de5
    str      r1, [sp, #4]             @ 0207174C 04108de5
    ldr      r1, [pc, #0x1c]          @ 02071750 1c109fe5 | func pointer
    mov      r2, r6                   @ 02071754 0620a0e1
    add      r3, r7, r4               @ 02071758 043087e0
    bl       sub_020053CC             @ 0207175C 1a4ffeeb
    add      r0, r6, #0x20            @ 02071760 200086e2
    bl       sub_02005764             @ 02071764 fe4ffeeb
    add      r0, r7, r4               @ 02071768 040087e0
    add      sp, sp, #8               @ 0207176C 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02071770 f880bde8
    .word    0x020712FC          @ 02071774 | func pointer -> sub_020712FC

@ ======================================================================
@ sub_02071778  [arm]  addr=0x02071778 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, sub_02071934
@   - Called from 0 known site(s)
@ ======================================================================
sub_02071778:
    .arm
    push     {r3, r4, r5, lr}         @ 02071778 38402de9
    mov      r5, r0                   @ 0207177C 0050a0e1
    mov      r4, r1                   @ 02071780 0140a0e1
    bl       sub_02073594             @ 02071784 820700eb
    cmp      r0, #0                   @ 02071788 000050e3
    mvnne    r0, #0x1b                @ 0207178C 1b00e013
    popne    {r3, r4, r5, pc}         @ 02071790 3880bd18
    cmp      r5, #0                   @ 02071794 000055e3
    mov      r1, #0                   @ 02071798 0010a0e3
    beq      loc_020717AC             @ 0207179C 0200000a
    ldrsh    r0, [r5, #0xac]          @ 020717A0 fc0ad5e1
    tst      r0, #1                   @ 020717A4 010010e3
    movne    r1, #1                   @ 020717A8 0110a013
loc_020717AC:
    cmp      r1, #0                   @ 020717AC 000051e3
    mvneq    r0, #0x26                @ 020717B0 2600e003
    popeq    {r3, r4, r5, pc}         @ 020717B4 3880bd08
    ldrsh    r0, [r5, #0xac]          @ 020717B8 fc0ad5e1
    tst      r0, #2                   @ 020717BC 020010e3
    mvnne    r0, #6                   @ 020717C0 0600e013
    popne    {r3, r4, r5, pc}         @ 020717C4 3880bd18
    strh     r4, [r5, #0xb0]          @ 020717C8 b04bc5e1
    ldrsb    r0, [r5, #0xaf]          @ 020717CC df0ad5e1
    cmp      r0, #1                   @ 020717D0 010050e3
    movne    r0, #0                   @ 020717D4 0000a013
    popne    {r3, r4, r5, pc}         @ 020717D8 3880bd18
    mov      r0, r5                   @ 020717DC 0500a0e1
    bl       sub_02071934             @ 020717E0 530000eb
    pop      {r3, r4, r5, pc}         @ 020717E4 3880bde8

@ ======================================================================
@ sub_020717E8  [arm]  addr=0x020717E8 size=0x14C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, sub_02071934
@   - Called from 1 known site(s)
@ ======================================================================
sub_020717E8:
    .arm
    push     {r4, r5, r6, lr}         @ 020717E8 70402de9
    mov      r6, r0                   @ 020717EC 0060a0e1
    mov      r5, r1                   @ 020717F0 0150a0e1
    mov      r4, r2                   @ 020717F4 0240a0e1
    bl       sub_02073594             @ 020717F8 650700eb
    cmp      r0, #0                   @ 020717FC 000050e3
    bne      loc_02071810             @ 02071800 0200001a
    ldrsh    r0, [r6, #0xac]          @ 02071804 fc0ad6e1
    tst      r0, #8                   @ 02071808 080010e3
    beq      loc_02071818             @ 0207180C 0100000a
loc_02071810:
    mvn      r0, #0x1b                @ 02071810 1b00e0e3
    pop      {r4, r5, r6, pc}         @ 02071814 7080bde8
loc_02071818:
    cmp      r6, #0                   @ 02071818 000056e3
    mov      r1, #0                   @ 0207181C 0010a0e3
    beq      loc_02071830             @ 02071820 0200000a
    ldrsh    r0, [r6, #0xac]          @ 02071824 fc0ad6e1
    tst      r0, #1                   @ 02071828 010010e3
    movne    r1, #1                   @ 0207182C 0110a013
loc_02071830:
    cmp      r1, #0                   @ 02071830 000051e3
    mvneq    r0, #0x26                @ 02071834 2600e003
    popeq    {r4, r5, r6, pc}         @ 02071838 7080bd08
    ldrsb    r0, [r6, #0xaf]          @ 0207183C df0ad6e1
    mov      r1, #1                   @ 02071840 0110a0e3
    cmp      r0, #0                   @ 02071844 000050e3
    cmpne    r0, #4                   @ 02071848 04005013
    movne    r1, #0                   @ 0207184C 0010a013
    cmp      r1, #0                   @ 02071850 000051e3
    beq      loc_02071918             @ 02071854 2f00000a
    and      r0, r4, #0xf0000000      @ 02071858 0f0204e2
    cmp      r0, #0xe0000000          @ 0207185C 0e0250e3
    beq      loc_020718A4             @ 02071860 0f00000a
    ldr      r0, [pc, #0xbc]          @ 02071864 bc009fe5
    ldr      r1, [pc, #0xbc]          @ 02071868 bc109fe5
    ldr      r0, [r0]                 @ 0207186C 000090e5
    ldr      r1, [r1]                 @ 02071870 001091e5
    eor      r0, r0, r4               @ 02071874 040020e0
    tst      r1, r0                   @ 02071878 000011e1
    beq      loc_02071888             @ 0207187C 0100000a
    cmn      r4, #1                   @ 02071880 010074e3
    b        loc_02071894             @ 02071884 020000ea
loc_02071888:
    mvn      r1, r1                   @ 02071888 0110e0e1
    and      r0, r1, r4               @ 0207188C 040001e0
    cmp      r1, r0                   @ 02071890 000051e1
loc_02071894:
    moveq    r0, #1                   @ 02071894 0100a003
    movne    r0, #0                   @ 02071898 0000a013
    cmp      r0, #0                   @ 0207189C 000050e3
    beq      loc_020718AC             @ 020718A0 0100000a
loc_020718A4:
    mvn      r0, #0x1b                @ 020718A4 1b00e0e3
    pop      {r4, r5, r6, pc}         @ 020718A8 7080bde8
loc_020718AC:
    ldrsh    r0, [r6, #0xac]          @ 020718AC fc0ad6e1
    tst      r0, #4                   @ 020718B0 040010e3
    beq      loc_020718CC             @ 020718B4 0400000a
    ldrsb    r0, [r6, #0xae]          @ 020718B8 de0ad6e1
    cmp      r0, #1                   @ 020718BC 010050e3
    mvneq    r0, #0x1d                @ 020718C0 1d00e003
    movne    r0, #0                   @ 020718C4 0000a013
    pop      {r4, r5, r6, pc}         @ 020718C8 7080bde8
loc_020718CC:
    ldrsh    r0, [r6, #0xac]          @ 020718CC fc0ad6e1
    tst      r0, #2                   @ 020718D0 020010e3
    beq      loc_020718F0             @ 020718D4 0500000a
    ldrsh    r0, [r6, #0xac]          @ 020718D8 fc0ad6e1
    tst      r0, #0x40                @ 020718DC 400010e3
    ldrne    r0, [r6, #0xa8]          @ 020718E0 a8009615
    ldreq    r0, [pc, #0x44]          @ 020718E4 44009f05 | ptr 0x02151804
    ldreq    r0, [r0]                 @ 020718E8 00009005
    pop      {r4, r5, r6, pc}         @ 020718EC 7080bde8
loc_020718F0:
    strh     r5, [r6, #0xb2]          @ 020718F0 b25bc6e1
    mov      r0, r6                   @ 020718F4 0600a0e1
    str      r4, [r6, #0xb4]          @ 020718F8 b44086e5
    bl       sub_02071934             @ 020718FC 0c0000eb
    ldrsb    r1, [r6, #0xae]          @ 02071900 de1ad6e1
    cmp      r1, #1                   @ 02071904 010051e3
    popeq    {r4, r5, r6, pc}         @ 02071908 7080bd08
    cmp      r0, #0                   @ 0207190C 000050e3
    mvnge    r0, #0x19                @ 02071910 1900e0a3
    pop      {r4, r5, r6, pc}         @ 02071914 7080bde8
loc_02071918:
    strh     r5, [r6, #0xb2]          @ 02071918 b25bc6e1
    str      r4, [r6, #0xb4]          @ 0207191C b44086e5
    mov      r0, #0                   @ 02071920 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02071924 7080bde8
    .word    0x02164FD8          @ 02071928
    .word    0x02164F98          @ 0207192C
    .word    0x02151804          @ 02071930

@ ======================================================================
@ sub_02071934  [arm]  addr=0x02071934 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071178, thunk_020712C4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02071934:
    .arm
    push     {r4, lr}                 @ 02071934 10402de9
    mov      r4, r0                   @ 02071938 0040a0e1
    ldrsb    r2, [r4, #0xae]          @ 0207193C de2ad4e1
    ldr      r0, [pc, #0x40]          @ 02071940 40009fe5 | func pointer
    mov      r1, r4                   @ 02071944 0410a0e1
    bl       sub_02071178             @ 02071948 0afeffeb
    movs     r1, r0                   @ 0207194C 0010b0e1
    mvneq    r0, #0x20                @ 02071950 2000e003
    popeq    {r4, pc}                 @ 02071954 1080bd08
    ldrh     r2, [r4, #0xb0]          @ 02071958 b02bd4e1
    mov      r0, r4                   @ 0207195C 0400a0e1
    strh     r2, [r1, #0x10]          @ 02071960 b021c1e1
    ldrh     r2, [r4, #0xb2]          @ 02071964 b22bd4e1
    strh     r2, [r1, #0x12]          @ 02071968 b221c1e1
    ldr      r2, [r4, #0xb4]          @ 0207196C b42094e5
    str      r2, [r1, #0x14]          @ 02071970 142081e5
    ldrsh    r2, [r4, #0xac]          @ 02071974 fc2ad4e1
    orr      r2, r2, #2               @ 02071978 022082e3
    strh     r2, [r4, #0xac]          @ 0207197C bc2ac4e1
    bl       thunk_020712C4           @ 02071980 4ffeffeb
    pop      {r4, pc}                 @ 02071984 1080bde8
    .word    0x0207198C          @ 02071988 | func pointer -> sub_0207198C

@ ======================================================================
@ sub_0207198C  [arm]  addr=0x0207198C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, sub_020542DC, sub_0205448C, thunk_02005EDC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0207198C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0207198C f8402de9
    mov      r7, r0                   @ 02071990 0070a0e1
    ldr      r4, [r7, #4]             @ 02071994 044097e5
    mov      r6, #0                   @ 02071998 0060a0e3
    ldr      r5, [r4, #0xa0]          @ 0207199C a05094e5
    add      r0, r5, #0xe0            @ 020719A0 e00085e2
    bl       sub_02005E8C             @ 020719A4 3851feeb
    ldrh     r0, [r7, #0x10]          @ 020719A8 b001d7e1
    ldrh     r1, [r7, #0x12]          @ 020719AC b211d7e1
    ldr      r2, [r7, #0x14]          @ 020719B0 142097e5
    bl       sub_020542DC             @ 020719B4 488affeb
    str      r6, [r5, #0xf8]          @ 020719B8 f86085e5
    ldrsb    r0, [r7, #0xc]           @ 020719BC dc00d7e1
    cmp      r0, #0                   @ 020719C0 000050e3
    cmpne    r0, #4                   @ 020719C4 04005013
    bne      loc_020719D4             @ 020719C8 0100001a
    bl       sub_0205448C             @ 020719CC ae8affeb
    mov      r6, r0                   @ 020719D0 0060a0e1
loc_020719D4:
    add      r0, r5, #0xe0            @ 020719D4 e00085e2
    bl       thunk_02005EDC           @ 020719D8 3f51feeb
    cmp      r6, #0                   @ 020719DC 000056e3
    ldrshne  r1, [r4, #0xac]          @ 020719E0 fc1ad411
    mvnne    r0, #0x4b                @ 020719E4 4b00e013
    moveq    r0, #0                   @ 020719E8 0000a003
    orrne    r1, r1, #0x40            @ 020719EC 40108113
    strhne   r1, [r4, #0xac]          @ 020719F0 bc1ac411
    ldrsheq  r1, [r4, #0xac]          @ 020719F4 fc1ad401
    orreq    r1, r1, #4               @ 020719F8 04108103
    strheq   r1, [r4, #0xac]          @ 020719FC bc1ac401
    pop      {r3, r4, r5, r6, r7, pc} @ 02071A00 f880bde8

@ ======================================================================
@ sub_02071A04  [arm]  addr=0x02071A04 size=0x148  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, thunk_02007358, sub_02005F34, sub_02005E8C, sub_02071B4C, thunk_02005EDC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02071A04:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 02071A04 f0432de9
    sub      sp, sp, #0xc             @ 02071A08 0cd04de2
    mov      sb, r0                   @ 02071A0C 0090a0e1
    mov      r8, r1                   @ 02071A10 0180a0e1
    mov      r7, r2                   @ 02071A14 0270a0e1
    mov      r6, r3                   @ 02071A18 0360a0e1
    bl       sub_02073594             @ 02071A1C dc0600eb
    cmp      r0, #0                   @ 02071A20 000050e3
    addne    sp, sp, #0xc             @ 02071A24 0cd08d12
    mvnne    r0, #0x1b                @ 02071A28 1b00e013
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 02071A2C f083bd18
    ldr      r0, [sp, #0x2c]          @ 02071A30 2c009de5
    tst      r0, #4                   @ 02071A34 040010e3
    bne      loc_02071A48             @ 02071A38 0200001a
    ldrsb    r0, [sb, #0xae]          @ 02071A3C de0ad9e1
    cmp      r0, #0                   @ 02071A40 000050e3
    bne      loc_02071A64             @ 02071A44 0600001a
loc_02071A48:
    ldrsb    r0, [sb, #0xaf]          @ 02071A48 df0ad9e1
    cmp      r0, #4                   @ 02071A4C 040050e3
    addeq    sp, sp, #0xc             @ 02071A50 0cd08d02
    mvneq    r0, #0x1b                @ 02071A54 1b00e003
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 02071A58 f083bd08
    mov      r5, #0                   @ 02071A5C 0050a0e3
    b        loc_02071A7C             @ 02071A60 050000ea
loc_02071A64:
    bl       thunk_02007358           @ 02071A64 3b56feeb
    cmp      r0, #0x12                @ 02071A68 120050e3
    addeq    sp, sp, #0xc             @ 02071A6C 0cd08d02
    mvneq    r0, #0x1b                @ 02071A70 1b00e003
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 02071A74 f083bd08
    mov      r5, #1                   @ 02071A78 0150a0e3
loc_02071A7C:
    cmp      sb, #0                   @ 02071A7C 000059e3
    mov      r1, #0                   @ 02071A80 0010a0e3
    beq      loc_02071A94             @ 02071A84 0200000a
    ldrsh    r0, [sb, #0xac]          @ 02071A88 fc0ad9e1
    tst      r0, #1                   @ 02071A8C 010010e3
    movne    r1, #1                   @ 02071A90 0110a013
loc_02071A94:
    cmp      r1, #0                   @ 02071A94 000051e3
    addeq    sp, sp, #0xc             @ 02071A98 0cd08d02
    mvneq    r0, #0x26                @ 02071A9C 2600e003
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 02071AA0 f083bd08
    ldrsb    r0, [sb, #0xaf]          @ 02071AA4 df0ad9e1
    mov      r1, #1                   @ 02071AA8 0110a0e3
    cmp      r0, #0                   @ 02071AAC 000050e3
    cmpne    r0, #4                   @ 02071AB0 04005013
    movne    r1, #0                   @ 02071AB4 0010a013
    cmp      r1, #0                   @ 02071AB8 000051e3
    beq      loc_02071AE4             @ 02071ABC 0800000a
    ldrsh    r0, [sb, #0xac]          @ 02071AC0 fc0ad9e1
    tst      r0, #4                   @ 02071AC4 040010e3
    beq      loc_02071AD8             @ 02071AC8 0200000a
    ldrsh    r0, [sb, #0xac]          @ 02071ACC fc0ad9e1
    tst      r0, #8                   @ 02071AD0 080010e3
    beq      loc_02071AE4             @ 02071AD4 0200000a
loc_02071AD8:
    add      sp, sp, #0xc             @ 02071AD8 0cd08de2
    mvn      r0, #0x37                @ 02071ADC 3700e0e3
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02071AE0 f083bde8
loc_02071AE4:
    ldr      r4, [sb, #0xa0]          @ 02071AE4 a04099e5
    tst      r5, #1                   @ 02071AE8 010015e3
    add      r0, r4, #0xe0            @ 02071AEC e00084e2
    bne      loc_02071B0C             @ 02071AF0 0500001a
    bl       sub_02005F34             @ 02071AF4 0e51feeb
    cmp      r0, #0                   @ 02071AF8 000050e3
    bne      loc_02071B10             @ 02071AFC 0300001a
    add      sp, sp, #0xc             @ 02071B00 0cd08de2
    mvn      r0, #5                   @ 02071B04 0500e0e3
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02071B08 f083bde8
loc_02071B0C:
    bl       sub_02005E8C             @ 02071B0C de50feeb
loc_02071B10:
    ldr      r0, [sp, #0x28]          @ 02071B10 28009de5
    ldr      ip, [sp, #0x2c]          @ 02071B14 2cc09de5
    str      r0, [sp]                 @ 02071B18 00008de5
    mov      r0, sb                   @ 02071B1C 0900a0e1
    mov      r1, r8                   @ 02071B20 0810a0e1
    mov      r2, r7                   @ 02071B24 0720a0e1
    mov      r3, r6                   @ 02071B28 0630a0e1
    stmib    sp, {r5, ip}             @ 02071B2C 20108de9
    bl       sub_02071B4C             @ 02071B30 050000eb
    mov      r5, r0                   @ 02071B34 0050a0e1
    add      r0, r4, #0xe0            @ 02071B38 e00084e2
    bl       thunk_02005EDC           @ 02071B3C e650feeb
    mov      r0, r5                   @ 02071B40 0500a0e1
    add      sp, sp, #0xc             @ 02071B44 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02071B48 f083bde8

@ ======================================================================
@ sub_02071B4C  [arm]  addr=0x02071B4C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207200C, sub_02071BE8, sub_02071F70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071B4C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02071B4C f0412de9
    sub      sp, sp, #8               @ 02071B50 08d04de2
    ldr      r4, [sp, #0x28]          @ 02071B54 28409de5
    mov      r7, r0                   @ 02071B58 0070a0e1
    tst      r4, #2                   @ 02071B5C 020014e3
    ldr      r4, [r7, #0xa0]          @ 02071B60 a04097e5
    cmpne    r4, #0                   @ 02071B64 00005413
    movne    r6, #1                   @ 02071B68 0160a013
    moveq    r6, #0                   @ 02071B6C 0060a003
    cmp      r6, #0                   @ 02071B70 000056e3
    ldrsbne  r5, [r4, #0xfe]          @ 02071B74 de5fd411
    movne    r0, #1                   @ 02071B78 0100a013
    strbne   r0, [r4, #0xfe]          @ 02071B7C fe00c415
    ldrsb    r0, [r7, #0xaf]          @ 02071B80 df0ad7e1
    cmp      r0, #1                   @ 02071B84 010050e3
    bne      loc_02071BAC             @ 02071B88 0700001a
    ldr      r0, [sp, #0x20]          @ 02071B8C 20009de5
    ldr      ip, [sp, #0x24]          @ 02071B90 24c09de5
    str      r0, [sp]                 @ 02071B94 00008de5
    mov      r0, r7                   @ 02071B98 0700a0e1
    str      ip, [sp, #4]             @ 02071B9C 04c08de5
    bl       sub_0207200C             @ 02071BA0 190100eb
    mov      r8, r0                   @ 02071BA4 0080a0e1
    b        loc_02071BD4             @ 02071BA8 090000ea
loc_02071BAC:
    ldr      r0, [sp, #0x20]          @ 02071BAC 20009de5
    ldr      ip, [sp, #0x24]          @ 02071BB0 24c09de5
    str      r0, [sp]                 @ 02071BB4 00008de5
    mov      r0, r7                   @ 02071BB8 0700a0e1
    str      ip, [sp, #4]             @ 02071BBC 04c08de5
    bl       sub_02071BE8             @ 02071BC0 080000eb
    movs     r8, r0                   @ 02071BC4 0080b0e1
    bmi      loc_02071BD4             @ 02071BC8 0100004a
    mov      r0, r7                   @ 02071BCC 0700a0e1
    bl       sub_02071F70             @ 02071BD0 e60000eb
loc_02071BD4:
    cmp      r6, #0                   @ 02071BD4 000056e3
    strbne   r5, [r4, #0xfe]          @ 02071BD8 fe50c415
    mov      r0, r8                   @ 02071BDC 0800a0e1
    add      sp, sp, #8               @ 02071BE0 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02071BE4 f081bde8

@ ======================================================================
@ sub_02071BE8  [arm]  addr=0x02071BE8 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071DD4, sub_02071C58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071BE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02071BE8 f8402de9
    mov      r7, r0                   @ 02071BEC 0070a0e1
    ldrsb    ip, [r7, #0xaf]          @ 02071BF0 dfcad7e1
    mov      r6, r1                   @ 02071BF4 0160a0e1
    mov      r5, r2                   @ 02071BF8 0250a0e1
    mov      r4, r3                   @ 02071BFC 0340a0e1
    cmp      ip, #4                   @ 02071C00 04005ce3
    bne      loc_02071C18             @ 02071C04 0300001a
    ldr      r4, [sp, #0x18]          @ 02071C08 18409de5
    str      r4, [sp]                 @ 02071C0C 00408de5
    bl       sub_02071DD4             @ 02071C10 6f0000eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02071C14 f880bde8
loc_02071C18:
    ldr      ip, [sp, #0x18]          @ 02071C18 18c09de5
    str      ip, [sp]                 @ 02071C1C 00c08de5
    bl       sub_02071C58             @ 02071C20 0c0000eb
    cmn      r0, #6                   @ 02071C24 060070e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02071C28 f880bd18
    ldr      r1, [sp, #0x1c]          @ 02071C2C 1c109de5
    tst      r1, #1                   @ 02071C30 010011e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02071C34 f880bd08
    ldr      ip, [sp, #0x18]          @ 02071C38 18c09de5
    mov      r0, r7                   @ 02071C3C 0700a0e1
    mov      r1, r6                   @ 02071C40 0610a0e1
    mov      r2, r5                   @ 02071C44 0520a0e1
    mov      r3, r4                   @ 02071C48 0430a0e1
    str      ip, [sp]                 @ 02071C4C 00c08de5
    bl       sub_02071DD4             @ 02071C50 5f0000eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02071C54 f880bde8

@ ======================================================================
@ sub_02071C58  [arm]  addr=0x02071C58 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02071D60, sub_02008260, sub_02071D4C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02071C58:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02071C58 f8432de9
    sub      sp, sp, #0x10            @ 02071C5C 10d04de2
    mov      sb, r0                   @ 02071C60 0090a0e1
    mov      r8, r1                   @ 02071C64 0180a0e1
    mov      r7, r2                   @ 02071C68 0270a0e1
    mov      r6, r3                   @ 02071C6C 0360a0e1
    bl       os_disable_irq           @ 02071C70 9f55feeb
    add      r1, sp, #8               @ 02071C74 08108de2
    mov      r4, r0                   @ 02071C78 0040a0e1
    str      r1, [sp]                 @ 02071C7C 00108de5
    add      r1, sp, #0xc             @ 02071C80 0c108de2
    mov      r0, sb                   @ 02071C84 0900a0e1
    add      r2, sp, #6               @ 02071C88 06208de2
    add      r3, sp, #4               @ 02071C8C 04308de2
    bl       sub_02071D60             @ 02071C90 320000eb
    cmp      r0, #0                   @ 02071C94 000050e3
    beq      loc_02071CFC             @ 02071C98 1700000a
    ldr      r5, [sp, #0xc]           @ 02071C9C 0c509de5
    cmp      r5, #0                   @ 02071CA0 000055e3
    mvneq    r5, #5                   @ 02071CA4 0550e003
    beq      loc_02071D18             @ 02071CA8 1a00000a
    ldrsb    r1, [sb, #0xaf]          @ 02071CAC df1ad9e1
    cmp      r7, r5                   @ 02071CB0 050057e1
    mov      r2, #1                   @ 02071CB4 0120a0e3
    movgt    r7, r5                   @ 02071CB8 0570a0c1
    cmp      r1, #0                   @ 02071CBC 000051e3
    cmpne    r1, #4                   @ 02071CC0 04005113
    movne    r2, #0                   @ 02071CC4 0020a013
    cmp      r2, #0                   @ 02071CC8 000052e3
    mov      r1, r8                   @ 02071CCC 0810a0e1
    mov      r2, r7                   @ 02071CD0 0720a0e1
    movne    r5, r7                   @ 02071CD4 0750a011
    bl       sub_02008260             @ 02071CD8 6059feeb
    ldr      r1, [sb, #0xa0]          @ 02071CDC a01099e5
    ldrsb    r0, [r1, #0xfe]          @ 02071CE0 de0fd1e1
    cmp      r0, #0                   @ 02071CE4 000050e3
    bne      loc_02071D18             @ 02071CE8 0a00001a
    ldr      r0, [r1, #0xf8]          @ 02071CEC f80091e5
    add      r0, r0, r5               @ 02071CF0 050080e0
    str      r0, [r1, #0xf8]          @ 02071CF4 f80081e5
    b        loc_02071D18             @ 02071CF8 060000ea
loc_02071CFC:
    ldr      r0, [sp, #0xc]           @ 02071CFC 0c009de5
    mov      r5, #0                   @ 02071D00 0050a0e3
    cmp      r0, #0                   @ 02071D04 000050e3
    ldrsh    r0, [sb, #0xac]          @ 02071D08 fc0ad9e1
    mvnne    r5, #0x1b                @ 02071D0C 1b50e013
    bic      r0, r0, #6               @ 02071D10 0600c0e3
    strh     r0, [sb, #0xac]          @ 02071D14 bc0ac9e1
loc_02071D18:
    cmp      r5, #0                   @ 02071D18 000055e3
    blt      sub_02071D4C             @ 02071D1C 0a0000ba
    cmp      r6, #0                   @ 02071D20 000056e3
    ldrne    r1, [sp, #0x30]          @ 02071D24 30109d15
    cmpne    r1, #0                   @ 02071D28 00005113
    ldrhne   r0, [sp, #4]             @ 02071D2C b400dd11
    strhne   r0, [r6]                 @ 02071D30 b000c611
    ldrne    r0, [sp, #8]             @ 02071D34 08009d15
    strne    r0, [r1]                 @ 02071D38 00008115
    ldrh     r0, [sb, #0xb0]          @ 02071D3C b00bd9e1
    cmp      r0, #0                   @ 02071D40 000050e3
    ldrheq   r0, [sp, #6]             @ 02071D44 b600dd01
    strheq   r0, [sb, #0xb0]          @ 02071D48 b00bc901

@ ======================================================================
@ sub_02071D4C  [arm]  addr=0x02071D4C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071D4C:
    .arm
    mov      r0, r4                   @ 02071D4C 0400a0e1
    bl       os_restore_irq           @ 02071D50 6c55feeb
    mov      r0, r5                   @ 02071D54 0500a0e1
    add      sp, sp, #0x10            @ 02071D58 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02071D5C f883bde8

@ ======================================================================
@ sub_02071D60  [arm]  addr=0x02071D60 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071D60:
    .arm
    push     {r3, r4, r5, lr}         @ 02071D60 38402de9
    ldr      r0, [r0, #0xa0]          @ 02071D64 a00090e5
    ldr      r4, [r0, #0xc4]          @ 02071D68 c44090e5
    ldr      r5, [r0, #0xf8]          @ 02071D6C f85090e5
    ldr      r0, [r4, #0x50]          @ 02071D70 500094e5
    subs     lr, r0, r5               @ 02071D74 05e050e0
    bmi      loc_02071DB8             @ 02071D78 0e00004a
    ldrh     ip, [r4, #0xa]           @ 02071D7C bac0d4e1
    ldr      r0, [sp, #0x10]          @ 02071D80 10009de5
    cmp      lr, #0                   @ 02071D84 00005ee3
    strh     ip, [r2]                 @ 02071D88 b0c0c2e1
    ldrh     r2, [r4, #0x18]          @ 02071D8C b821d4e1
    strh     r2, [r3]                 @ 02071D90 b020c3e1
    ldr      r2, [r4, #0x1c]          @ 02071D94 1c2094e5
    str      r2, [r0]                 @ 02071D98 002080e5
    str      lr, [r1]                 @ 02071D9C 00e081e5
    bne      loc_02071DC8             @ 02071DA0 0800001a
    ldrb     r0, [r4, #8]             @ 02071DA4 0800d4e5
    cmp      r0, #4                   @ 02071DA8 040050e3
    beq      loc_02071DC8             @ 02071DAC 0500000a
    mov      r0, #0                   @ 02071DB0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02071DB4 3880bde8
loc_02071DB8:
    mvn      r0, #0                   @ 02071DB8 0000e0e3
    str      r0, [r1]                 @ 02071DBC 000081e5
    mov      r0, #0                   @ 02071DC0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02071DC4 3880bde8
loc_02071DC8:
    ldr      r0, [r4, #0x4c]          @ 02071DC8 4c0094e5
    add      r0, r0, r5               @ 02071DCC 050080e0
    pop      {r3, r4, r5, pc}         @ 02071DD0 3880bde8

@ ======================================================================
@ sub_02071DD4  [arm]  addr=0x02071DD4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071178, thunk_020712C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071DD4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02071DD4 f8402de9
    mov      r7, r0                   @ 02071DD8 0070a0e1
    mov      r6, r1                   @ 02071DDC 0160a0e1
    mov      r5, r2                   @ 02071DE0 0250a0e1
    ldr      r0, [pc, #0x30]          @ 02071DE4 30009fe5 | func pointer
    mov      r1, r7                   @ 02071DE8 0710a0e1
    mov      r2, #1                   @ 02071DEC 0120a0e3
    mov      r4, r3                   @ 02071DF0 0340a0e1
    bl       sub_02071178             @ 02071DF4 dffcffeb
    mov      r1, r0                   @ 02071DF8 0010a0e1
    str      r6, [r1, #0x10]          @ 02071DFC 106081e5
    str      r5, [r1, #0x14]          @ 02071E00 145081e5
    ldr      r2, [sp, #0x18]          @ 02071E04 18209de5
    str      r4, [r1, #0x18]          @ 02071E08 184081e5
    mov      r0, r7                   @ 02071E0C 0700a0e1
    str      r2, [r1, #0x1c]          @ 02071E10 1c2081e5
    bl       thunk_020712C4           @ 02071E14 2afdffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02071E18 f880bde8
    .word    0x02071E20          @ 02071E1C | func pointer -> sub_02071E20

@ ======================================================================
@ sub_02071E20  [arm]  addr=0x02071E20 size=0x144  category=unknown
@   - Contains a loop
@   - Calls: timer_020546DC, sub_02005934, sub_02008260, timer_02054890, sub_02071C58, sub_02071F64, timer_02071FD0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02071E20:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02071E20 f04f2de9
    sub      sp, sp, #0x14            @ 02071E24 14d04de2
    ldr      r7, [r0, #4]             @ 02071E28 047090e5
    ldr      r1, [r0, #0x10]          @ 02071E2C 101090e5
    ldr      r8, [r7, #0xa0]          @ 02071E30 a08097e5
    str      r1, [sp, #0xc]           @ 02071E34 0c108de5
    ldr      r1, [r0, #0x18]          @ 02071E38 181090e5
    ldr      sl, [r0, #0x14]          @ 02071E3C 14a090e5
    ldr      r0, [r0, #0x1c]          @ 02071E40 1c0090e5
    ldr      sb, [r8, #0xf8]          @ 02071E44 f89098e5
    str      r1, [sp, #8]             @ 02071E48 08108de5
    str      r0, [sp, #4]             @ 02071E4C 04008de5
    mov      r4, #0                   @ 02071E50 0040a0e3
    mov      r5, #1                   @ 02071E54 0150a0e3
    mov      fp, #0xa                 @ 02071E58 0ab0a0e3
    add      r6, sp, #0x10            @ 02071E5C 10608de2
loc_02071E60:
    mov      r0, r6                   @ 02071E60 0600a0e1
    bl       timer_020546DC           @ 02071E64 1c8affeb
    cmp      r0, #0                   @ 02071E68 000050e3
    beq      loc_02071EB4             @ 02071E6C 1000000a
    ldr      r1, [sp, #0x10]          @ 02071E70 10109de5
    sub      r1, r1, sb               @ 02071E74 091041e0
    cmp      r1, #0                   @ 02071E78 000051e3
    bgt      loc_02071EB4             @ 02071E7C 0c0000ca
    ldrsb    r0, [r7, #0xaf]          @ 02071E80 df0ad7e1
    mov      r1, r5                   @ 02071E84 0510a0e1
    cmp      r0, #0                   @ 02071E88 000050e3
    cmpne    r0, #4                   @ 02071E8C 04005013
    movne    r1, r4                   @ 02071E90 0410a011
    cmp      r1, #0                   @ 02071E94 000051e3
    ldrbne   r0, [r7, #8]             @ 02071E98 0800d715
    cmpne    r0, #4                   @ 02071E9C 04005013
    movne    r0, #0                   @ 02071EA0 0000a013
    bne      loc_02071EB4             @ 02071EA4 0200001a
    mov      r0, fp                   @ 02071EA8 0b00a0e1
    bl       sub_02005934             @ 02071EAC a04efeeb
    b        loc_02071E60             @ 02071EB0 eaffffea
loc_02071EB4:
    ldrsh    r1, [r7, #0xac]          @ 02071EB4 fc1ad7e1
    tst      r1, #0x80                @ 02071EB8 800011e3
    addne    sp, sp, #0x14            @ 02071EBC 14d08d12
    mvnne    r0, #0xe                 @ 02071EC0 0e00e013
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02071EC4 f08fbd18
    ldrsb    r1, [r7, #0xaf]          @ 02071EC8 df1ad7e1
    cmp      r1, #4                   @ 02071ECC 040051e3
    bne      loc_02071F10             @ 02071ED0 0e00001a
    cmp      r0, #0                   @ 02071ED4 000050e3
    addeq    sp, sp, #0x14            @ 02071ED8 14d08d02
    moveq    r0, #0                   @ 02071EDC 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02071EE0 f08fbd08
    ldr      r1, [sp, #0x10]          @ 02071EE4 10109de5
    cmp      sl, r1                   @ 02071EE8 01005ae1
    movhi    sl, r1                   @ 02071EEC 01a0a081
    ldr      r1, [sp, #0xc]           @ 02071EF0 0c109de5
    mov      r2, sl                   @ 02071EF4 0a20a0e1
    bl       sub_02008260             @ 02071EF8 d858feeb
    mov      r0, sl                   @ 02071EFC 0a00a0e1
    bl       timer_02054890           @ 02071F00 628affeb
    add      sp, sp, #0x14            @ 02071F04 14d08de2
    mov      r0, sl                   @ 02071F08 0a00a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02071F0C f08fbde8
loc_02071F10:
    cmp      r0, #0                   @ 02071F10 000050e3
    moveq    r4, #0                   @ 02071F14 0040a003
    beq      loc_02071F3C             @ 02071F18 0700000a
    ldr      r4, [sp, #4]             @ 02071F1C 04409de5
    ldr      r1, [sp, #0xc]           @ 02071F20 0c109de5
    ldr      r3, [sp, #8]             @ 02071F24 08309de5
    mov      r0, r7                   @ 02071F28 0700a0e1
    mov      r2, sl                   @ 02071F2C 0a20a0e1
    str      r4, [sp]                 @ 02071F30 00408de5
    bl       sub_02071C58             @ 02071F34 47ffffeb
    mov      r4, r0                   @ 02071F38 0040a0e1
loc_02071F3C:
    cmp      r4, #0                   @ 02071F3C 000054e3
    addle    sp, sp, #0x14            @ 02071F40 14d08dd2
    movle    r0, r4                   @ 02071F44 0400a0d1
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02071F48 f08fbdd8
    ldrh     r0, [r8, #0xfc]          @ 02071F4C bc0fd8e1
    ldr      r1, [r8, #0xf8]          @ 02071F50 f81098e5
    cmp      r1, r0                   @ 02071F54 000051e1
    blt      sub_02071F64             @ 02071F58 010000ba
    mov      r0, r7                   @ 02071F5C 0700a0e1
    bl       timer_02071FD0           @ 02071F60 1a0000eb

@ ======================================================================
@ sub_02071F64  [arm]  addr=0x02071F64 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071F64:
    .arm
    mov      r0, r4                   @ 02071F64 0400a0e1
    add      sp, sp, #0x14            @ 02071F68 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02071F6C f08fbde8

@ ======================================================================
@ sub_02071F70  [arm]  addr=0x02071F70 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071178, thunk_020712C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02071F70:
    .arm
    push     {r3, r4, r5, lr}         @ 02071F70 38402de9
    mov      r5, r0                   @ 02071F74 0050a0e1
    ldr      r1, [r5, #0xa0]          @ 02071F78 a01095e5
    ldrh     r0, [r1, #0xfc]          @ 02071F7C bc0fd1e1
    ldr      r1, [r1, #0xf8]          @ 02071F80 f81091e5
    cmp      r1, r0                   @ 02071F84 000051e1
    movlt    r0, #0                   @ 02071F88 0000a0b3
    poplt    {r3, r4, r5, pc}         @ 02071F8C 3880bdb8
    mov      r4, #0                   @ 02071F90 0040a0e3
    ldr      r0, [pc, #0x20]          @ 02071F94 20009fe5 | ptr 0x02071FC0
    mov      r1, r5                   @ 02071F98 0510a0e1
    mov      r2, r4                   @ 02071F9C 0420a0e1
    bl       sub_02071178             @ 02071FA0 74fcffeb
    movs     r1, r0                   @ 02071FA4 0010b0e1
    subeq    r0, r4, #0x21            @ 02071FA8 21004402
    popeq    {r3, r4, r5, pc}         @ 02071FAC 3880bd08
    mov      r0, r5                   @ 02071FB0 0500a0e1
    bl       thunk_020712C4           @ 02071FB4 c2fcffeb
    pop      {r3, r4, r5, pc}         @ 02071FB8 3880bde8
    .word    0x02071FC0          @ 02071FBC
    .word    0xE5900004          @ 02071FC0
    .word    0xE59FC000          @ 02071FC4
    .word    0xE12FFF1C          @ 02071FC8
    .word    0x02071FD0          @ 02071FCC | func pointer -> timer_02071FD0

@ ======================================================================
@ timer_02071FD0  [arm]  addr=0x02071FD0 size=0x3C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, timer_02054890, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
timer_02071FD0:
    .arm
    push     {r4, r5, r6, lr}         @ 02071FD0 70402de9
    ldr      r4, [r0, #0xa0]          @ 02071FD4 a04090e5
    bl       os_disable_irq           @ 02071FD8 c554feeb
    ldr      r6, [r4, #0xf8]          @ 02071FDC f86094e5
    mov      r5, r0                   @ 02071FE0 0050a0e1
    cmp      r6, #0                   @ 02071FE4 000056e3
    beq      loc_02071FFC             @ 02071FE8 0300000a
    mov      r1, #0                   @ 02071FEC 0010a0e3
    mov      r0, r6                   @ 02071FF0 0600a0e1
    str      r1, [r4, #0xf8]          @ 02071FF4 f81084e5
    bl       timer_02054890           @ 02071FF8 248affeb
loc_02071FFC:
    mov      r0, r5                   @ 02071FFC 0500a0e1
    bl       os_restore_irq           @ 02072000 c054feeb
    mov      r0, r6                   @ 02072004 0600a0e1
    pop      {r4, r5, r6, pc}         @ 02072008 7080bde8

@ ======================================================================
@ sub_0207200C  [arm]  addr=0x0207200C size=0x144  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, sub_02073594, sub_02008260, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207200C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0207200C f04f2de9
    sub      sp, sp, #0xc             @ 02072010 0cd04de2
    mov      sl, r0                   @ 02072014 00a0a0e1
    ldr      r6, [sl, #0xa0]          @ 02072018 a0609ae5
    str      r1, [sp]                 @ 0207201C 00108de5
    str      r2, [sp, #4]             @ 02072020 04208de5
    mov      fp, r3                   @ 02072024 03b0a0e1
    bl       os_disable_irq           @ 02072028 b154feeb
    ldr      r7, [r6, #0x104]         @ 0207202C 047196e5
    str      r0, [sp, #8]             @ 02072030 08008de5
    cmp      r7, #0                   @ 02072034 000057e3
    bne      loc_020720A4             @ 02072038 1900001a
    ldr      r0, [sp, #0x34]          @ 0207203C 34009de5
    mov      r4, #1                   @ 02072040 0140a0e3
    and      sb, r0, #1               @ 02072044 019000e2
    mov      r5, #0                   @ 02072048 0050a0e3
loc_0207204C:
    cmp      sb, #0                   @ 0207204C 000059e3
    mvneq    r8, #5                   @ 02072050 0580e003
    beq      loc_020720A4             @ 02072054 1200000a
    add      r0, r6, #0x10c           @ 02072058 430f86e2
    bl       sub_020056AC             @ 0207205C 924dfeeb
    mov      r0, sl                   @ 02072060 0a00a0e1
    bl       sub_02073594             @ 02072064 4a0500eb
    cmp      r0, #0                   @ 02072068 000050e3
    bne      loc_02072090             @ 0207206C 0700001a
    mov      r1, r5                   @ 02072070 0510a0e1
    cmp      sl, #0                   @ 02072074 00005ae3
    beq      loc_02072088             @ 02072078 0200000a
    ldrsh    r0, [sl, #0xac]          @ 0207207C fc0adae1
    tst      r0, #1                   @ 02072080 010010e3
    movne    r1, r4                   @ 02072084 0410a011
loc_02072088:
    cmp      r1, #0                   @ 02072088 000051e3
    bne      loc_02072098             @ 0207208C 0100001a
loc_02072090:
    mvn      r8, #0x37                @ 02072090 3780e0e3
    b        loc_020720A4             @ 02072094 020000ea
loc_02072098:
    ldr      r7, [r6, #0x104]         @ 02072098 047196e5
    cmp      r7, #0                   @ 0207209C 000057e3
    beq      loc_0207204C             @ 020720A0 e9ffff0a
loc_020720A4:
    cmp      r7, #0                   @ 020720A4 000057e3
    beq      loc_02072138             @ 020720A8 2200000a
    ldrh     r1, [r7, #4]             @ 020720AC b410d7e1
    ldr      r0, [sp, #4]             @ 020720B0 04009de5
    cmp      r0, r1                   @ 020720B4 010050e1
    strgt    r1, [sp, #4]             @ 020720B8 04108dc5
    ldr      r1, [sp]                 @ 020720BC 00109de5
    ldr      r2, [sp, #4]             @ 020720C0 04209de5
    add      r0, r7, #0xc             @ 020720C4 0c0087e2
    bl       sub_02008260             @ 020720C8 6458feeb
    cmp      fp, #0                   @ 020720CC 00005be3
    ldrhne   r0, [r7, #6]             @ 020720D0 b600d711
    ldr      r1, [sp, #0x30]          @ 020720D4 30109de5
    strhne   r0, [fp]                 @ 020720D8 b000cb11
    cmp      r1, #0                   @ 020720DC 000051e3
    ldrne    r0, [r7, #8]             @ 020720E0 08009715
    strne    r0, [r1]                 @ 020720E4 00008115
    ldrsb    r0, [r6, #0xfe]          @ 020720E8 de0fd6e1
    ldrh     r8, [r7, #4]             @ 020720EC b480d7e1
    cmp      r0, #0                   @ 020720F0 000050e3
    bne      loc_02072138             @ 020720F4 0f00001a
    ldr      r0, [r7]                 @ 020720F8 000097e5
    ldr      r1, [pc, #0x48]          @ 020720FC 48109fe5 | ptr 0x021517FC
    str      r0, [r6, #0x104]         @ 02072100 040186e5
    ldr      r0, [r7]                 @ 02072104 000097e5
    cmp      r0, #0                   @ 02072108 000050e3
    moveq    r0, #0                   @ 0207210C 0000a003
    streq    r0, [r6, #0x100]         @ 02072110 00018605
    ldr      r1, [r1]                 @ 02072114 001091e5
    mov      r0, r7                   @ 02072118 0700a0e1
    ldr      r1, [r1, #0x1c]          @ 0207211C 1c1091e5
    blx      r1                       @ 02072120 31ff2fe1
    add      r1, r6, #0x100           @ 02072124 011c86e2
    ldrh     r2, [r1, #8]             @ 02072128 b820d1e1
    lsl      r0, r8, #0x10            @ 0207212C 0808a0e1
    sub      r0, r2, r0, lsr #16      @ 02072130 200842e0
    strh     r0, [r1, #8]             @ 02072134 b800c1e1
loc_02072138:
    ldr      r0, [sp, #8]             @ 02072138 08009de5
    bl       os_restore_irq           @ 0207213C 7154feeb
    mov      r0, r8                   @ 02072140 0800a0e1
    add      sp, sp, #0xc             @ 02072144 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02072148 f08fbde8
    .word    0x021517FC          @ 0207214C

@ ======================================================================
@ sub_02072150  [arm]  addr=0x02072150 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0207221C, sub_02008260
@   - Called from 0 known site(s)
@ ======================================================================
sub_02072150:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02072150 f8432de9
    mov      r7, r2                   @ 02072154 0270a0e1
    ldr      r4, [r7, #0xa0]          @ 02072158 a04097e5
    mov      sb, r0                   @ 0207215C 0090a0e1
    mov      r8, r1                   @ 02072160 0180a0e1
    bl       os_disable_irq           @ 02072164 6254feeb
    add      r1, r4, #0x100           @ 02072168 011c84e2
    ldrh     r2, [r1, #8]             @ 0207216C b820d1e1
    ldrh     r1, [r1, #0xa]           @ 02072170 ba10d1e1
    mov      r6, r0                   @ 02072174 0060a0e1
    add      r0, r2, r8               @ 02072178 080082e0
    cmp      r1, r0                   @ 0207217C 000051e1
    blo      sub_0207221C             @ 02072180 2500003a
    ldr      r1, [pc, #0xd8]          @ 02072184 d8109fe5 | ptr 0x021517FC
    add      r0, r8, #0xc             @ 02072188 0c0088e2
    ldr      r1, [r1]                 @ 0207218C 001091e5
    ldr      r1, [r1, #0x18]          @ 02072190 181091e5
    blx      r1                       @ 02072194 31ff2fe1
    movs     r5, r0                   @ 02072198 0050b0e1
    beq      loc_02072208             @ 0207219C 1900000a
    add      r1, r4, #0x100           @ 020721A0 011c84e2
    ldrh     r3, [r1, #8]             @ 020721A4 b830d1e1
    lsl      r0, r8, #0x10            @ 020721A8 0808a0e1
    mov      r2, #0                   @ 020721AC 0020a0e3
    add      r3, r3, r0, lsr #16      @ 020721B0 203883e0
    strh     r3, [r1, #8]             @ 020721B4 b830c1e1
    str      r2, [r5]                 @ 020721B8 002085e5
    lsr      r0, r0, #0x10            @ 020721BC 2008a0e1
    strh     r0, [r5, #4]             @ 020721C0 b400c5e1
    ldrh     r1, [r7, #0x18]          @ 020721C4 b811d7e1
    mov      r0, sb                   @ 020721C8 0900a0e1
    mov      r2, r8                   @ 020721CC 0820a0e1
    strh     r1, [r5, #6]             @ 020721D0 b610c5e1
    ldr      r3, [r7, #0x1c]          @ 020721D4 1c3097e5
    add      r1, r5, #0xc             @ 020721D8 0c1085e2
    str      r3, [r5, #8]             @ 020721DC 083085e5
    bl       sub_02008260             @ 020721E0 1e58feeb
    ldr      r0, [r4, #0x100]         @ 020721E4 000194e5
    cmp      r0, #0                   @ 020721E8 000050e3
    ldrne    r0, [r4, #0x100]         @ 020721EC 00019415
    strne    r5, [r0]                 @ 020721F0 00508015
    str      r5, [r4, #0x100]         @ 020721F4 005184e5
    ldr      r0, [r4, #0x104]         @ 020721F8 040194e5
    cmp      r0, #0                   @ 020721FC 000050e3
    streq    r5, [r4, #0x104]         @ 02072200 04518405
    b        loc_0207222C             @ 02072204 080000ea
loc_02072208:
    ldr      r0, [pc, #0x58]          @ 02072208 58009fe5
    ldr      r1, [r0]                 @ 0207220C 001090e5
    add      r1, r1, #1               @ 02072210 011081e2
    str      r1, [r0]                 @ 02072214 001080e5
    b        loc_0207222C             @ 02072218 030000ea

@ ======================================================================
@ sub_0207221C  [arm]  addr=0x0207221C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020056FC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207221C:
    .arm
    ldr      r0, [pc, #0x44]          @ 0207221C 44009fe5
    ldr      r1, [r0, #4]             @ 02072220 041090e5
    add      r1, r1, #1               @ 02072224 011081e2
    str      r1, [r0, #4]             @ 02072228 041080e5
loc_0207222C:
    ldrh     r0, [r7, #0xb0]          @ 0207222C b00bd7e1
    ldrh     r2, [r7, #0x1a]          @ 02072230 ba21d7e1
    ldr      r1, [r7, #0x20]          @ 02072234 201097e5
    cmp      r0, #0                   @ 02072238 000050e3
    ldrheq   r0, [r7, #0xa]           @ 0207223C ba00d701
    strh     r2, [r7, #0x18]          @ 02072240 b821c7e1
    str      r1, [r7, #0x1c]          @ 02072244 1c1087e5
    strheq   r0, [r7, #0xb0]          @ 02072248 b00bc701
    add      r0, r4, #0x10c           @ 0207224C 430f84e2
    bl       sub_020056FC             @ 02072250 294dfeeb
    mov      r0, r6                   @ 02072254 0600a0e1
    bl       os_restore_irq           @ 02072258 2a54feeb
    mov      r0, #1                   @ 0207225C 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02072260 f883bde8
    .word    0x021517FC          @ 02072264
    .word    0x021698F4          @ 02072268

@ ======================================================================
@ sub_0207226C  [arm]  addr=0x0207226C size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, sub_02005F34, sub_02005E8C, sub_02072380, thunk_02005EDC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0207226C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0207226C f0412de9
    sub      sp, sp, #8               @ 02072270 08d04de2
    mov      r8, r0                   @ 02072274 0080a0e1
    mov      r7, r1                   @ 02072278 0170a0e1
    mov      r6, r2                   @ 0207227C 0260a0e1
    mov      r5, r3                   @ 02072280 0350a0e1
    bl       sub_02073594             @ 02072284 c20400eb
    cmp      r0, #0                   @ 02072288 000050e3
    addne    sp, sp, #8               @ 0207228C 08d08d12
    mvnne    r0, #0x1b                @ 02072290 1b00e013
    popne    {r4, r5, r6, r7, r8, pc} @ 02072294 f081bd18
    cmp      r8, #0                   @ 02072298 000058e3
    mov      r1, #0                   @ 0207229C 0010a0e3
    beq      loc_020722B0             @ 020722A0 0200000a
    ldrsh    r0, [r8, #0xac]          @ 020722A4 fc0ad8e1
    tst      r0, #1                   @ 020722A8 010010e3
    movne    r1, #1                   @ 020722AC 0110a013
loc_020722B0:
    cmp      r1, #0                   @ 020722B0 000051e3
    addeq    sp, sp, #8               @ 020722B4 08d08d02
    mvneq    r0, #0x26                @ 020722B8 2600e003
    popeq    {r4, r5, r6, r7, r8, pc} @ 020722BC f081bd08
    ldrsb    r0, [r8, #0xaf]          @ 020722C0 df0ad8e1
    mov      r1, #1                   @ 020722C4 0110a0e3
    cmp      r0, #0                   @ 020722C8 000050e3
    cmpne    r0, #4                   @ 020722CC 04005013
    movne    r1, #0                   @ 020722D0 0010a013
    cmp      r1, #0                   @ 020722D4 000051e3
    beq      loc_02072300             @ 020722D8 0800000a
    ldrsh    r0, [r8, #0xac]          @ 020722DC fc0ad8e1
    tst      r0, #4                   @ 020722E0 040010e3
    beq      loc_020722F4             @ 020722E4 0200000a
    ldrsh    r0, [r8, #0xac]          @ 020722E8 fc0ad8e1
    tst      r0, #8                   @ 020722EC 080010e3
    beq      loc_02072300             @ 020722F0 0200000a
loc_020722F4:
    add      sp, sp, #8               @ 020722F4 08d08de2
    mvn      r0, #0x37                @ 020722F8 3700e0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020722FC f081bde8
loc_02072300:
    ldr      r0, [sp, #0x24]          @ 02072300 24009de5
    ldr      r4, [r8, #0xa4]          @ 02072304 a44098e5
    tst      r0, #4                   @ 02072308 040010e3
    bne      loc_0207231C             @ 0207230C 0200001a
    ldrsb    r0, [r8, #0xae]          @ 02072310 de0ad8e1
    cmp      r0, #0                   @ 02072314 000050e3
    bne      loc_0207233C             @ 02072318 0700001a
loc_0207231C:
    add      r0, r4, #0xe0            @ 0207231C e00084e2
    bl       sub_02005F34             @ 02072320 034ffeeb
    cmp      r0, #0                   @ 02072324 000050e3
    addeq    sp, sp, #8               @ 02072328 08d08d02
    mvneq    r0, #5                   @ 0207232C 0500e003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02072330 f081bd08
    mov      ip, #0                   @ 02072334 00c0a0e3
    b        loc_02072348             @ 02072338 020000ea
loc_0207233C:
    add      r0, r4, #0xe0            @ 0207233C e00084e2
    bl       sub_02005E8C             @ 02072340 d14efeeb
    mov      ip, #1                   @ 02072344 01c0a0e3
loc_02072348:
    ldr      r1, [sp, #0x20]          @ 02072348 20109de5
    mov      r0, r8                   @ 0207234C 0800a0e1
    str      r1, [sp]                 @ 02072350 00108de5
    mov      r1, r7                   @ 02072354 0710a0e1
    mov      r2, r6                   @ 02072358 0620a0e1
    mov      r3, r5                   @ 0207235C 0530a0e1
    str      ip, [sp, #4]             @ 02072360 04c08de5
    bl       sub_02072380             @ 02072364 050000eb
    mov      r5, r0                   @ 02072368 0050a0e1
    add      r0, r4, #0xe0            @ 0207236C e00084e2
    bl       thunk_02005EDC           @ 02072370 d94efeeb
    mov      r0, r5                   @ 02072374 0500a0e1
    add      sp, sp, #8               @ 02072378 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0207237C f081bde8

@ ======================================================================
@ sub_02072380  [arm]  addr=0x02072380 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02072478, sub_02072484, sub_02072454, sub_0207252C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072380:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02072380 f84f2de9
    sub      sp, sp, #0x18            @ 02072384 18d04de2
    mov      sl, r0                   @ 02072388 00a0a0e1
    ldr      r4, [sl, #0xa4]          @ 0207238C a4409ae5
    ldrsb    r0, [sl, #0xaf]          @ 02072390 df0adae1
    ldr      r4, [r4, #0x10c]         @ 02072394 0c4194e5
    mov      sb, r1                   @ 02072398 0190a0e1
    str      r3, [sp, #0xc]           @ 0207239C 0c308de5
    cmp      r0, #1                   @ 020723A0 010050e3
    mov      r8, r2                   @ 020723A4 0280a0e1
    ldr      r7, [sp, #0x40]          @ 020723A8 40709de5
    ldr      r6, [sp, #0x44]          @ 020723AC 44609de5
    ldr      r0, [r4, #0x54]          @ 020723B0 540094e5
    mov      r5, #0                   @ 020723B4 0050a0e3
    bne      loc_020723D8             @ 020723B8 0600001a
    sub      r0, r0, #0x2a            @ 020723BC 2a0040e2
    cmp      r8, r0                   @ 020723C0 000058e1
    addgt    sp, sp, #0x18            @ 020723C4 18d08dc2
    subgt    r0, r5, #0x23            @ 020723C8 230045c2
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020723CC f88fbdc8
    str      r8, [sp, #0x10]          @ 020723D0 10808de5
    b        loc_020723E8             @ 020723D4 030000ea
loc_020723D8:
    sub      r0, r0, #0x36            @ 020723D8 360040e2
    str      r0, [sp, #0x10]          @ 020723DC 10008de5
    cmp      r8, r0                   @ 020723E0 000058e1
    strle    r8, [sp, #0x10]          @ 020723E4 10808dd5
loc_020723E8:
    cmp      r8, #0                   @ 020723E8 000058e3
    ble      sub_02072478             @ 020723EC 210000da
    and      fp, r6, #1               @ 020723F0 01b006e2
loc_020723F4:
    ldr      r2, [sp, #0x10]          @ 020723F4 10209de5
    mov      r0, sl                   @ 020723F8 0a00a0e1
    mov      r1, r8                   @ 020723FC 0810a0e1
    add      r3, sp, #0x14            @ 02072400 14308de2
    str      r6, [sp]                 @ 02072404 00608de5
    bl       sub_02072484             @ 02072408 1d0000eb
    mov      r4, r0                   @ 0207240C 0040a0e1
    cmp      r4, #0                   @ 02072410 000054e3
    ble      sub_02072454             @ 02072414 0e0000da
    ldr      r0, [sp, #0xc]           @ 02072418 0c009de5
    mov      r1, sb                   @ 0207241C 0910a0e1
    stm      sp, {r0, r7}             @ 02072420 81008de8
    str      r6, [sp, #8]             @ 02072424 08608de5
    ldr      r3, [sp, #0x14]          @ 02072428 14309de5
    mov      r0, sl                   @ 0207242C 0a00a0e1
    mov      r2, r4                   @ 02072430 0420a0e1
    bl       sub_0207252C             @ 02072434 3c0000eb
    cmp      r0, #0                   @ 02072438 000050e3
    addle    sp, sp, #0x18            @ 0207243C 18d08dd2
    mvnle    r0, #5                   @ 02072440 0500e0d3
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02072444 f88fbdd8
    add      sb, sb, r4               @ 02072448 049089e0
    sub      r8, r8, r4               @ 0207244C 048048e0
    add      r5, r5, r4               @ 02072450 045085e0

@ ======================================================================
@ sub_02072454  [arm]  addr=0x02072454 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072454:
    .arm
    cmp      fp, #0                   @ 02072454 00005be3
    bne      loc_02072470             @ 02072458 0400001a
    cmp      r4, #0                   @ 0207245C 000054e3
    bgt      sub_02072478             @ 02072460 040000ca
    add      sp, sp, #0x18            @ 02072464 18d08de2
    mvn      r0, #5                   @ 02072468 0500e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0207246C f88fbde8
loc_02072470:
    cmp      r8, #0                   @ 02072470 000058e3
    bgt      loc_020723F4             @ 02072474 deffffca

@ ======================================================================
@ sub_02072478  [arm]  addr=0x02072478 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072478:
    .arm
    mov      r0, r5                   @ 02072478 0500a0e1
    add      sp, sp, #0x18            @ 0207247C 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02072480 f88fbde8

@ ======================================================================
@ sub_02072484  [arm]  addr=0x02072484 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02072508, sub_020724E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072484:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02072484 f84f2de9
    mov      sl, r0                   @ 02072488 00a0a0e1
    mov      sb, r1                   @ 0207248C 0190a0e1
    mov      r8, r2                   @ 02072490 0280a0e1
    cmp      r8, sb                   @ 02072494 090058e1
    mov      r7, r3                   @ 02072498 0370a0e1
    ldr      r4, [sl, #0xa4]          @ 0207249C a4409ae5
    movgt    r8, sb                   @ 020724A0 0980a0c1
    bl       os_disable_irq           @ 020724A4 9253feeb
    ldr      r1, [sp, #0x28]          @ 020724A8 28109de5
    mov      fp, r0                   @ 020724AC 00b0a0e1
    and      r6, r1, #1               @ 020724B0 016001e2
loc_020724B4:
    mov      r0, sl                   @ 020724B4 0a00a0e1
    bl       sub_02072508             @ 020724B8 120000eb
    mov      r5, r0                   @ 020724BC 0050a0e1
    cmp      r5, r8                   @ 020724C0 080055e1
    blt      sub_020724E0             @ 020724C4 050000ba
    add      r0, r4, #0x100           @ 020724C8 010c84e2
    ldrh     r0, [r0]                 @ 020724CC b000d0e1
    cmp      r5, sb                   @ 020724D0 090055e1
    movge    r5, sb                   @ 020724D4 0950a0a1
    str      r0, [r7]                 @ 020724D8 000087e5
    b        loc_020724F8             @ 020724DC 050000ea

@ ======================================================================
@ sub_020724E0  [arm]  addr=0x020724E0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020056AC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020724E0:
    .arm
    cmp      r6, #0                   @ 020724E0 000056e3
    moveq    r5, #0                   @ 020724E4 0050a003
    beq      loc_020724F8             @ 020724E8 0200000a
    add      r0, r4, #0x104           @ 020724EC 410f84e2
    bl       sub_020056AC             @ 020724F0 6d4cfeeb
    b        loc_020724B4             @ 020724F4 eeffffea
loc_020724F8:
    mov      r0, fp                   @ 020724F8 0b00a0e1
    bl       os_restore_irq           @ 020724FC 8153feeb
    mov      r0, r5                   @ 02072500 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02072504 f88fbde8

@ ======================================================================
@ sub_02072508  [arm]  addr=0x02072508 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02072508:
    .arm
    ldr      r2, [r0, #0xa4]          @ 02072508 a42090e5
    add      r0, r2, #0x100           @ 0207250C 010c82e2
    ldrh     r1, [r0]                 @ 02072510 b010d0e1
    ldrh     r0, [r0, #2]             @ 02072514 b200d0e1
    ldr      r2, [r2, #0xf8]          @ 02072518 f82092e5
    sub      r0, r0, r1               @ 0207251C 010040e0
    subs     r0, r0, #1               @ 02072520 010050e2
    addmi    r0, r0, r2               @ 02072524 02008040
    bx       lr                       @ 02072528 1eff2fe1

@ ======================================================================
@ sub_0207252C  [arm]  addr=0x0207252C size=0x16C  category=unknown
@   - Contains a loop
@   - Calls: sub_02071178, sub_02008260, sub_0205419C, thunk_020712D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207252C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0207252C f8432de9
    mov      sb, r0                   @ 02072530 0090a0e1
    ldr      r4, [sb, #0xa4]          @ 02072534 a44099e5
    mov      r6, r1                   @ 02072538 0160a0e1
    mov      r8, r2                   @ 0207253C 0280a0e1
    ldr      r1, [r4, #0x10c]         @ 02072540 0c1194e5
    ldr      r2, [sp, #0x28]          @ 02072544 28209de5
    ldr      r0, [pc, #0x144]         @ 02072548 44019fe5 | func pointer
    mov      r7, r3                   @ 0207254C 0370a0e1
    bl       sub_02071178             @ 02072550 08fbffeb
    movs     r5, r0                   @ 02072554 0050b0e1
    mvneq    r0, #0x20                @ 02072558 2000e003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0207255C f883bd08
    ldr      r0, [sp, #0x28]          @ 02072560 28009de5
    add      r2, r7, r8               @ 02072564 082087e0
    tst      r0, #1                   @ 02072568 010010e3
    ldrsbne  r0, [sb, #0xaf]          @ 0207256C df0ad911
    cmpne    r0, #1                   @ 02072570 01005013
    movne    r0, #3                   @ 02072574 0300a013
    strbne   r0, [r5, #0xd]           @ 02072578 0d00c515
    moveq    r0, #0                   @ 0207257C 0000a003
    strbeq   r0, [r5, #0xd]           @ 02072580 0d00c505
    ldr      r0, [r4, #0xf8]          @ 02072584 f80094e5
    ldr      r1, [r4, #0xfc]          @ 02072588 fc1094e5
    cmp      r2, r0                   @ 0207258C 000052e1
    bge      loc_020725B4             @ 02072590 070000aa
    add      r0, r1, r7               @ 02072594 070081e0
    str      r0, [r5, #0x10]          @ 02072598 100085e5
    str      r8, [r5, #0x14]          @ 0207259C 148085e5
    mov      r0, #0                   @ 020725A0 0000a0e3
    str      r0, [r5, #0x18]          @ 020725A4 180085e5
    mov      r7, r2                   @ 020725A8 0270a0e1
    str      r0, [r5, #0x1c]          @ 020725AC 1c0085e5
    b        loc_020725DC             @ 020725B0 090000ea
loc_020725B4:
    add      r2, r1, r7               @ 020725B4 072081e0
    sub      r0, r0, r7               @ 020725B8 070040e0
    str      r2, [r5, #0x10]          @ 020725BC 102085e5
    str      r0, [r5, #0x14]          @ 020725C0 140085e5
    sub      r7, r8, r0               @ 020725C4 007048e0
    str      r1, [r5, #0x18]          @ 020725C8 181085e5
    mov      r2, r7                   @ 020725CC 0720a0e1
    add      r0, r6, r0               @ 020725D0 000086e0
    str      r7, [r5, #0x1c]          @ 020725D4 1c7085e5
    bl       sub_02008260             @ 020725D8 2057feeb
loc_020725DC:
    ldr      r1, [r5, #0x10]          @ 020725DC 101095e5
    ldr      r2, [r5, #0x14]          @ 020725E0 142095e5
    mov      r0, r6                   @ 020725E4 0600a0e1
    bl       sub_02008260             @ 020725E8 1c57feeb
    add      r0, r4, #0x100           @ 020725EC 010c84e2
    ldrh     r6, [r0]                 @ 020725F0 b060d0e1
    strh     r7, [r5, #0x20]          @ 020725F4 b072c5e1
    ldrh     r1, [r5, #0x20]          @ 020725F8 b012d5e1
    strh     r1, [r0]                 @ 020725FC b010c0e1
    ldrsb    r0, [sb, #0xaf]          @ 02072600 df0ad9e1
    cmp      r0, #1                   @ 02072604 010050e3
    bne      loc_02072668             @ 02072608 1600001a
    ldrh     r0, [sb, #0xb0]          @ 0207260C b00bd9e1
    cmp      r0, #0                   @ 02072610 000050e3
    bne      loc_02072628             @ 02072614 0300001a
    bl       sub_0205419C             @ 02072618 df86ffeb
    strh     r0, [sb, #0xb0]          @ 0207261C b00bc9e1
    ldrh     r0, [sb, #0xb0]          @ 02072620 b00bd9e1
    strh     r0, [sb, #0xa]           @ 02072624 ba00c9e1
loc_02072628:
    ldrh     r0, [sb, #0xb0]          @ 02072628 b00bd9e1
    strh     r0, [r5, #0x24]          @ 0207262C b402c5e1
    ldr      r1, [sb, #0xb4]          @ 02072630 b41099e5
    cmp      r1, #0                   @ 02072634 000051e3
    beq      loc_02072648             @ 02072638 0200000a
    ldr      r0, [sp, #0x24]          @ 0207263C 24009de5
    cmp      r0, #0                   @ 02072640 000050e3
    beq      loc_0207265C             @ 02072644 0400000a
loc_02072648:
    ldr      r1, [sp, #0x24]          @ 02072648 24109de5
    ldrh     r0, [sp, #0x20]          @ 0207264C b002dde1
    str      r1, [r5, #0x28]          @ 02072650 281085e5
loc_02072654:
    strh     r0, [r5, #0x26]          @ 02072654 b602c5e1
    b        loc_02072670             @ 02072658 040000ea
loc_0207265C:
    str      r1, [r5, #0x28]          @ 0207265C 281085e5
    ldrh     r0, [sb, #0xb2]          @ 02072660 b20bd9e1
    b        loc_02072654             @ 02072664 faffffea
loc_02072668:
    mov      r0, #0                   @ 02072668 0000a0e3
    str      r0, [r5, #0x28]          @ 0207266C 280085e5
loc_02072670:
    ldr      r0, [r4, #0x10c]         @ 02072670 0c0194e5
    mov      r1, r5                   @ 02072674 0510a0e1
    bl       thunk_020712D4           @ 02072678 15fbffeb
    cmp      r0, #0                   @ 0207267C 000050e3
    addne    r0, r4, #0x100           @ 02072680 010c8412
    movne    r8, #0                   @ 02072684 0080a013
    strhne   r6, [r0]                 @ 02072688 b060c011
    mov      r0, r8                   @ 0207268C 0800a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02072690 f883bde8
    .word    0x02072698          @ 02072694 | func pointer -> sub_02072698

@ ======================================================================
@ sub_02072698  [arm]  addr=0x02072698 size=0x11C  category=unknown
@   - Contains a loop
@   - Calls: sub_020542DC, sub_020727D0, sub_02072868, sub_020727B4, timer_02054C9C, timer_02054568
@   - Called from 0 known site(s)
@ ======================================================================
sub_02072698:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02072698 f0472de9
    mov      sb, r0                   @ 0207269C 0090a0e1
    ldr      r5, [sb, #4]             @ 020726A0 045099e5
    mov      r7, #0                   @ 020726A4 0070a0e3
    ldrsb    r1, [r5, #0xaf]          @ 020726A8 df1ad5e1
    ldr      r6, [r5, #0xa4]          @ 020726AC a46095e5
    cmp      r1, #2                   @ 020726B0 020051e3
    bne      loc_020726C8             @ 020726B4 0300001a
    ldrsh    r0, [r5, #0xac]          @ 020726B8 fc0ad5e1
    tst      r0, #8                   @ 020726BC 080010e3
    subne    r0, r7, #0x1c            @ 020726C0 1c004712
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020726C4 f087bd18
loc_020726C8:
    cmp      r1, #0                   @ 020726C8 000051e3
    cmpne    r1, #4                   @ 020726CC 04005113
    bne      loc_020726E0             @ 020726D0 0200001a
    ldrsh    r0, [r5, #0xac]          @ 020726D4 fc0ad5e1
    tst      r0, #4                   @ 020726D8 040010e3
    beq      loc_020727B0             @ 020726DC 3300000a
loc_020726E0:
    ldr      r2, [sb, #0x28]          @ 020726E0 282099e5
    cmp      r2, #0                   @ 020726E4 000052e3
    beq      loc_020726F8             @ 020726E8 0200000a
    ldrh     r0, [sb, #0x24]          @ 020726EC b402d9e1
    ldrh     r1, [sb, #0x26]          @ 020726F0 b612d9e1
    bl       sub_020542DC             @ 020726F4 f886ffeb
loc_020726F8:
    ldrsb    r1, [r5, #0xaf]          @ 020726F8 df1ad5e1
    mov      r0, #1                   @ 020726FC 0100a0e3
    mov      r8, #0x36                @ 02072700 3680a0e3
    cmp      r1, #0                   @ 02072704 000051e3
    cmpne    r1, #4                   @ 02072708 04005113
    movne    r0, #0                   @ 0207270C 0000a013
    cmp      r0, #0                   @ 02072710 000050e3
    moveq    r8, #0x2a                @ 02072714 2a80a003
    cmp      r1, #0                   @ 02072718 000051e3
    cmpne    r1, #4                   @ 0207271C 04005113
    ldrne    r0, [r5, #0x54]          @ 02072720 54009515
    ldr      r4, [r5, #0x58]          @ 02072724 584095e5
    subne    sl, r0, r8               @ 02072728 08a04010
    bne      loc_02072740             @ 0207272C 0300001a
    ldr      r0, [r5, #0x54]          @ 02072730 540095e5
    sub      r0, r0, r8               @ 02072734 080040e0
    bl       sub_020727D0             @ 02072738 240000eb
    mov      sl, r0                   @ 0207273C 00a0a0e1
loc_02072740:
    mov      r1, sl                   @ 02072740 0a10a0e1
    mov      r2, sb                   @ 02072744 0920a0e1
    add      r0, r4, r8               @ 02072748 080084e0
    bl       sub_02072868             @ 0207274C 450000eb
    mov      r1, r0                   @ 02072750 0010a0e1
    cmp      r1, #0                   @ 02072754 000051e3
    ble      sub_020727B4             @ 02072758 150000da
    add      r0, r4, r8               @ 0207275C 080084e0
    bl       timer_02054C9C           @ 02072760 4d89ffeb
    cmp      r0, #0                   @ 02072764 000050e3
    bgt      loc_020727A8             @ 02072768 0e0000ca
    ldrsb    r0, [r5, #0xaf]          @ 0207276C df0ad5e1
    mov      r1, #1                   @ 02072770 0110a0e3
    cmp      r0, #0                   @ 02072774 000050e3
    cmpne    r0, #4                   @ 02072778 04005013
    movne    r1, #0                   @ 0207277C 0010a013
    cmp      r1, #0                   @ 02072780 000051e3
    beq      loc_020727A4             @ 02072784 0600000a
    ldrsh    r0, [r5, #0xac]          @ 02072788 fc0ad5e1
    bic      r0, r0, #0xe             @ 0207278C 0e00c0e3
    strh     r0, [r5, #0xac]          @ 02072790 bc0ac5e1
    ldrsh    r0, [r5, #0xac]          @ 02072794 fc0ad5e1
    orr      r0, r0, #0x80            @ 02072798 800080e3
    strh     r0, [r5, #0xac]          @ 0207279C bc0ac5e1
    bl       timer_02054568           @ 020727A0 7087ffeb
loc_020727A4:
    b        loc_020727B0             @ 020727A4 010000ea
loc_020727A8:
    add      r7, r7, r0               @ 020727A8 007087e0
    b        loc_02072740             @ 020727AC e3ffffea
loc_020727B0:
    mvn      r7, #0x4b                @ 020727B0 4b70e0e3

@ ======================================================================
@ sub_020727B4  [arm]  addr=0x020727B4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020056FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020727B4:
    .arm
    ldrh     r2, [sb, #0x20]          @ 020727B4 b022d9e1
    add      r1, r6, #0x100           @ 020727B8 011c86e2
    add      r0, r6, #0x104           @ 020727BC 410f86e2
    strh     r2, [r1, #2]             @ 020727C0 b220c1e1
    bl       sub_020056FC             @ 020727C4 cc4bfeeb
    mov      r0, r7                   @ 020727C8 0700a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020727CC f087bde8

@ ======================================================================
@ sub_020727D0  [arm]  addr=0x020727D0 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq, os_restore_irq, sub_02072858, sub_02023F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020727D0:
    .arm
    push     {r3, r4, r5, lr}         @ 020727D0 38402de9
    ldr      r1, [pc, #0x84]          @ 020727D4 84109fe5 | ptr 0x0215C1E0
    mov      r4, r0                   @ 020727D8 0040a0e1
    ldr      r0, [r1, #4]             @ 020727DC 040091e5
    ldr      r5, [r0, #0xa4]          @ 020727E0 a45090e5
    bl       os_disable_irq           @ 020727E4 c252feeb
    cmp      r5, #0                   @ 020727E8 000055e3
    beq      loc_02072828             @ 020727EC 0d00000a
    ldrh     r3, [r5, #0x3a]          @ 020727F0 ba33d5e1
    cmp      r3, #0                   @ 020727F4 000053e3
    ldrhne   r2, [r5, #0x38]          @ 020727F8 b823d511
    cmpne    r2, #0                   @ 020727FC 00005213
    beq      loc_02072824             @ 02072800 0700000a
    ldr      r1, [pc, #0x58]          @ 02072804 58109fe5
    cmp      r3, r2                   @ 02072808 020053e1
    ldr      r1, [r1, #0x24]          @ 0207280C 241091e5
    movgt    r3, r2                   @ 02072810 0230a0c1
    cmp      r3, r1                   @ 02072814 010053e1
    movgt    r3, r1                   @ 02072818 0130a0c1
    lsl      r5, r3, #1               @ 0207281C 8350a0e1
    b        loc_02072834             @ 02072820 030000ea
loc_02072824:
    b        loc_02072828             @ 02072824 ffffffea
loc_02072828:
    ldr      r1, [pc, #0x34]          @ 02072828 34109fe5
    ldr      r1, [r1, #0x24]          @ 0207282C 241091e5
    lsl      r5, r1, #1               @ 02072830 8150a0e1
loc_02072834:
    bl       os_restore_irq           @ 02072834 b352feeb
    cmp      r5, #0                   @ 02072838 000055e3
    ble      sub_02072858             @ 0207283C 050000da
    mov      r0, r4                   @ 02072840 0400a0e1
    mov      r1, r5                   @ 02072844 0510a0e1
    bl       sub_02023F68             @ 02072848 c6c5feeb
    cmp      r0, #0                   @ 0207284C 000050e3
    mulgt    r0, r5, r0               @ 02072850 950000c0
    popgt    {r3, r4, r5, pc}         @ 02072854 3880bdc8

@ ======================================================================
@ sub_02072858  [arm]  addr=0x02072858 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072858:
    .arm
    mov      r0, r4                   @ 02072858 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0207285C 3880bde8
    .word    0x0215C1E0          @ 02072860
    .word    0x021698A0          @ 02072864

@ ======================================================================
@ sub_02072868  [arm]  addr=0x02072868 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020728C8, sub_02008260
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072868:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02072868 f8402de9
    mov      r6, r2                   @ 0207286C 0260a0e1
    ldr      r4, [r6, #0x14]          @ 02072870 144096e5
    ldr      r5, [r6, #0x1c]          @ 02072874 1c5096e5
    cmp      r4, r1                   @ 02072878 010054e1
    mov      r7, r0                   @ 0207287C 0070a0e1
    movgt    r4, r1                   @ 02072880 0140a0c1
    movgt    r5, #0                   @ 02072884 0050a0c3
    bgt      loc_02072898             @ 02072888 020000ca
    sub      r0, r1, r4               @ 0207288C 040041e0
    cmp      r5, r0                   @ 02072890 000055e1
    movgt    r5, r0                   @ 02072894 0050a0c1
loc_02072898:
    cmp      r4, #0                   @ 02072898 000054e3
    ble      sub_020728C8             @ 0207289C 090000da
    ldr      r0, [r6, #0x10]          @ 020728A0 100096e5
    mov      r1, r7                   @ 020728A4 0710a0e1
    mov      r2, r4                   @ 020728A8 0420a0e1
    bl       sub_02008260             @ 020728AC 6b56feeb
    ldr      r1, [r6, #0x10]          @ 020728B0 101096e5
    ldr      r0, [r6, #0x14]          @ 020728B4 140096e5
    add      r1, r1, r4               @ 020728B8 041081e0
    sub      r0, r0, r4               @ 020728BC 040040e0
    str      r1, [r6, #0x10]          @ 020728C0 101086e5
    str      r0, [r6, #0x14]          @ 020728C4 140086e5

@ ======================================================================
@ sub_020728C8  [arm]  addr=0x020728C8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020728F8, sub_02008260
@   - Called from 1 known site(s)
@ ======================================================================
sub_020728C8:
    .arm
    cmp      r5, #0                   @ 020728C8 000055e3
    ble      sub_020728F8             @ 020728CC 090000da
    ldr      r0, [r6, #0x18]          @ 020728D0 180096e5
    mov      r2, r5                   @ 020728D4 0520a0e1
    add      r1, r7, r4               @ 020728D8 041087e0
    bl       sub_02008260             @ 020728DC 5f56feeb
    ldr      r1, [r6, #0x18]          @ 020728E0 181096e5
    ldr      r0, [r6, #0x1c]          @ 020728E4 1c0096e5
    add      r1, r1, r5               @ 020728E8 051081e0
    sub      r0, r0, r5               @ 020728EC 050040e0
    str      r1, [r6, #0x18]          @ 020728F0 181086e5
    str      r0, [r6, #0x1c]          @ 020728F4 1c0086e5

@ ======================================================================
@ sub_020728F8  [arm]  addr=0x020728F8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020728F8:
    .arm
    add      r0, r4, r5               @ 020728F8 050084e0
    pop      {r3, r4, r5, r6, r7, pc} @ 020728FC f880bde8

@ ======================================================================
@ sub_02072900  [arm]  addr=0x02072900 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, sub_02071178, thunk_020712D4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02072900:
    .arm
    push     {r3, r4, r5, lr}         @ 02072900 38402de9
    mov      r4, r0                   @ 02072904 0040a0e1
    bl       sub_02073594             @ 02072908 210300eb
    cmp      r0, #0                   @ 0207290C 000050e3
    mvnne    r0, #0x1b                @ 02072910 1b00e013
    popne    {r3, r4, r5, pc}         @ 02072914 3880bd18
    cmp      r4, #0                   @ 02072918 000054e3
    mov      r1, #0                   @ 0207291C 0010a0e3
    beq      loc_02072930             @ 02072920 0200000a
    ldrsh    r0, [r4, #0xac]          @ 02072924 fc0ad4e1
    tst      r0, #1                   @ 02072928 010010e3
    movne    r1, #1                   @ 0207292C 0110a013
loc_02072930:
    cmp      r1, #0                   @ 02072930 000051e3
    mvneq    r0, #0x26                @ 02072934 2600e003
    popeq    {r3, r4, r5, pc}         @ 02072938 3880bd08
    ldrsh    r0, [r4, #0xac]          @ 0207293C fc0ad4e1
    tst      r0, #4                   @ 02072940 040010e3
    beq      loc_02072954             @ 02072944 0200000a
    ldrsh    r0, [r4, #0xac]          @ 02072948 fc0ad4e1
    tst      r0, #8                   @ 0207294C 080010e3
    beq      loc_0207295C             @ 02072950 0100000a
loc_02072954:
    mvn      r0, #0x37                @ 02072954 3700e0e3
    pop      {r3, r4, r5, pc}         @ 02072958 3880bde8
loc_0207295C:
    ldrsh    r0, [r4, #0xac]          @ 0207295C fc0ad4e1
    orr      r0, r0, #8               @ 02072960 080080e3
    strh     r0, [r4, #0xac]          @ 02072964 bc0ac4e1
    ldr      r5, [r4, #0xa4]          @ 02072968 a45094e5
    cmp      r5, #0                   @ 0207296C 000055e3
    ldrne    r1, [r5, #0x10c]         @ 02072970 0c119515
    cmpne    r1, #0                   @ 02072974 00005113
    beq      loc_020729A0             @ 02072978 0800000a
    ldrsb    r2, [r4, #0xae]          @ 0207297C de2ad4e1
    ldr      r0, [pc, #0x20]          @ 02072980 20009fe5 | func pointer
    bl       sub_02071178             @ 02072984 fbf9ffeb
    movs     r1, r0                   @ 02072988 0010b0e1
    mvneq    r0, #0x20                @ 0207298C 2000e003
    popeq    {r3, r4, r5, pc}         @ 02072990 3880bd08
    ldr      r0, [r5, #0x10c]         @ 02072994 0c0195e5
    bl       thunk_020712D4           @ 02072998 4dfaffeb
    pop      {r3, r4, r5, pc}         @ 0207299C 3880bde8
loc_020729A0:
    mov      r0, #0                   @ 020729A0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020729A4 3880bde8
    .word    0x020729AC          @ 020729A8 | func pointer -> timer_020729AC

@ ======================================================================
@ timer_020729AC  [arm]  addr=0x020729AC size=0x30  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_0205452C
@   - Called from 0 known site(s)
@ ======================================================================
timer_020729AC:
    .arm
    push     {r3, lr}                 @ 020729AC 08402de9
    ldr      r0, [r0, #4]             @ 020729B0 040090e5
    mov      r1, #1                   @ 020729B4 0110a0e3
    ldrsb    r0, [r0, #0xaf]          @ 020729B8 df0ad0e1
    cmp      r0, #0                   @ 020729BC 000050e3
    cmpne    r0, #4                   @ 020729C0 04005013
    movne    r1, #0                   @ 020729C4 0010a013
    cmp      r1, #0                   @ 020729C8 000051e3
    beq      loc_020729D4             @ 020729CC 0000000a
    bl       timer_0205452C           @ 020729D0 d586ffeb
loc_020729D4:
    mov      r0, #0                   @ 020729D4 0000a0e3
    pop      {r3, pc}                 @ 020729D8 0880bde8

@ ======================================================================
@ sub_020729DC  [arm]  addr=0x020729DC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, sub_020735C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020729DC:
    .arm
    push     {r4, lr}                 @ 020729DC 10402de9
    movs     r4, r0                   @ 020729E0 0040b0e1
    bmi      loc_02072A08             @ 020729E4 0700004a
    bl       sub_02073594             @ 020729E8 e90200eb
    cmp      r0, #0                   @ 020729EC 000050e3
    beq      loc_02072A08             @ 020729F0 0400000a
    mov      r0, r4                   @ 020729F4 0400a0e1
    bl       sub_020735C8             @ 020729F8 f20200eb
    cmp      r0, #0                   @ 020729FC 000050e3
    moveq    r0, #1                   @ 02072A00 0100a003
    popeq    {r4, pc}                 @ 02072A04 1080bd08
loc_02072A08:
    mov      r0, #0                   @ 02072A08 0000a0e3
    pop      {r4, pc}                 @ 02072A0C 1080bde8

@ ======================================================================
@ sub_02072A10  [arm]  addr=0x02072A10 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020735C8, os_restore_irq, sub_02073594, sub_020711EC, sub_02071178, sub_02071238
@   - Called from 2 known site(s)
@ ======================================================================
sub_02072A10:
    .arm
    push     {r4, r5, r6, lr}         @ 02072A10 70402de9
    mov      r4, r0                   @ 02072A14 0040a0e1
    cmp      r4, #0                   @ 02072A18 000054e3
    mov      r5, #0                   @ 02072A1C 0050a0e3
    mvnle    r0, #0x1b                @ 02072A20 1b00e0d3
    pople    {r4, r5, r6, pc}         @ 02072A24 7080bdd8
    bl       os_disable_irq           @ 02072A28 3152feeb
    mov      r6, r0                   @ 02072A2C 0060a0e1
    mov      r0, r4                   @ 02072A30 0400a0e1
    bl       sub_020735C8             @ 02072A34 e30200eb
    cmp      r0, #0                   @ 02072A38 000050e3
    beq      loc_02072A50             @ 02072A3C 0300000a
    mov      r0, r6                   @ 02072A40 0600a0e1
    bl       os_restore_irq           @ 02072A44 2f52feeb
    mvn      r0, #0x19                @ 02072A48 1900e0e3
    pop      {r4, r5, r6, pc}         @ 02072A4C 7080bde8
loc_02072A50:
    mov      r0, r4                   @ 02072A50 0400a0e1
    bl       sub_02073594             @ 02072A54 ce0200eb
    cmp      r0, #0                   @ 02072A58 000050e3
    beq      loc_02072A70             @ 02072A5C 0300000a
    mov      r0, r6                   @ 02072A60 0600a0e1
    bl       os_restore_irq           @ 02072A64 2752feeb
    mov      r0, r5                   @ 02072A68 0500a0e1
    pop      {r4, r5, r6, pc}         @ 02072A6C 7080bde8
loc_02072A70:
    cmp      r4, #0                   @ 02072A70 000054e3
    mov      r1, r5                   @ 02072A74 0510a0e1
    beq      loc_02072A88             @ 02072A78 0200000a
    ldrsh    r0, [r4, #0xac]          @ 02072A7C fc0ad4e1
    tst      r0, #1                   @ 02072A80 010010e3
    movne    r1, #1                   @ 02072A84 0110a013
loc_02072A88:
    cmp      r1, #0                   @ 02072A88 000051e3
    bne      loc_02072AA0             @ 02072A8C 0300001a
    mov      r0, r6                   @ 02072A90 0600a0e1
    bl       os_restore_irq           @ 02072A94 1b52feeb
    mvn      r0, #0x26                @ 02072A98 2600e0e3
    pop      {r4, r5, r6, pc}         @ 02072A9C 7080bde8
loc_02072AA0:
    ldrsh    r0, [r4, #0xac]          @ 02072AA0 fc0ad4e1
    tst      r0, #0x10                @ 02072AA4 100010e3
    mov      r0, r6                   @ 02072AA8 0600a0e1
    beq      loc_02072ABC             @ 02072AAC 0200000a
    bl       os_restore_irq           @ 02072AB0 1452feeb
    mvn      r0, #0x19                @ 02072AB4 1900e0e3
    pop      {r4, r5, r6, pc}         @ 02072AB8 7080bde8
loc_02072ABC:
    bl       os_restore_irq           @ 02072ABC 1152feeb
    ldrsh    r0, [r4, #0xac]          @ 02072AC0 fc0ad4e1
    mov      r1, #1                   @ 02072AC4 0110a0e3
    orr      r0, r0, #0x18            @ 02072AC8 180080e3
    strh     r0, [r4, #0xac]          @ 02072ACC bc0ac4e1
    ldrsb    r0, [r4, #0xaf]          @ 02072AD0 df0ad4e1
    cmp      r0, #0                   @ 02072AD4 000050e3
    cmpne    r0, #4                   @ 02072AD8 04005013
    movne    r1, #0                   @ 02072ADC 0010a013
    cmp      r1, #0                   @ 02072AE0 000051e3
    ldreq    r0, [pc, #0x50]          @ 02072AE4 50009f05
    ldreq    r1, [r0, #4]             @ 02072AE8 04109005
    subeq    r1, r1, #1               @ 02072AEC 01104102
    streq    r1, [r0, #4]             @ 02072AF0 04108005
    beq      loc_02072B14             @ 02072AF4 0600000a
    ldr      r0, [r4, #0xa4]          @ 02072AF8 a40094e5
    mov      r1, #0                   @ 02072AFC 0010a0e3
    bl       sub_020711EC             @ 02072B00 b9f9ffeb
    ldr      r0, [pc, #0x30]          @ 02072B04 30009fe5
    ldr      r1, [r0]                 @ 02072B08 001090e5
    sub      r1, r1, #1               @ 02072B0C 011041e2
    str      r1, [r0]                 @ 02072B10 001080e5
loc_02072B14:
    ldr      r0, [pc, #0x24]          @ 02072B14 24009fe5 | func pointer
    mov      r1, r4                   @ 02072B18 0410a0e1
    mov      r2, #1                   @ 02072B1C 0120a0e3
    bl       sub_02071178             @ 02072B20 94f9ffeb
    mov      r1, r0                   @ 02072B24 0010a0e1
    mov      r0, r4                   @ 02072B28 0400a0e1
    str      r5, [r1, #8]             @ 02072B2C 085081e5
    bl       sub_02071238             @ 02072B30 c0f9ffeb
    mov      r0, r5                   @ 02072B34 0500a0e1
    pop      {r4, r5, r6, pc}         @ 02072B38 7080bde8
    .word    0x021698FC          @ 02072B3C
    .word    0x02072B44          @ 02072B40 | func pointer -> sub_02072B44

@ ======================================================================
@ sub_02072B44  [arm]  addr=0x02072B44 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200565C, timer_0205452C, timer_02054568, sub_02054388, sub_0205429C, sub_020711EC, os_disable_irq, sub_020734E0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02072B44:
    .arm
    push     {r4, r5, r6, lr}         @ 02072B44 70402de9
    ldr      r4, [r0, #4]             @ 02072B48 044090e5
    mov      r1, #1                   @ 02072B4C 0110a0e3
    ldrsb    r0, [r4, #0xaf]          @ 02072B50 df0ad4e1
    cmp      r0, #0                   @ 02072B54 000050e3
    cmpne    r0, #4                   @ 02072B58 04005013
    movne    r1, #0                   @ 02072B5C 0010a013
    cmp      r1, #0                   @ 02072B60 000051e3
    beq      loc_02072B80             @ 02072B64 0500000a
    ldr      r0, [r4, #0xa4]          @ 02072B68 a40094e5
    add      r0, r0, #0x20            @ 02072B6C 200080e2
    bl       sub_0200565C             @ 02072B70 b94afeeb
    bl       timer_0205452C           @ 02072B74 6c86ffeb
    bl       timer_02054568           @ 02072B78 7a86ffeb
    bl       sub_02054388             @ 02072B7C 0186ffeb
loc_02072B80:
    bl       sub_0205429C             @ 02072B80 c585ffeb
    ldrsh    r0, [r4, #0xac]          @ 02072B84 fc0ad4e1
    mov      r6, #0                   @ 02072B88 0060a0e3
    mov      r1, r6                   @ 02072B8C 0610a0e1
    bic      r0, r0, #6               @ 02072B90 0600c0e3
    strh     r0, [r4, #0xac]          @ 02072B94 bc0ac4e1
    ldrsb    r0, [r4, #0xaf]          @ 02072B98 df0ad4e1
    cmp      r0, #2                   @ 02072B9C 020050e3
    ldreq    r0, [r4, #0xa4]          @ 02072BA0 a4009405
    ldrne    r0, [r4, #0xa0]          @ 02072BA4 a0009415
    bl       sub_020711EC             @ 02072BA8 8ff9ffeb
    bl       os_disable_irq           @ 02072BAC d051feeb
    mov      r5, r0                   @ 02072BB0 0050a0e1
    mov      r0, r4                   @ 02072BB4 0400a0e1
    bl       sub_020734E0             @ 02072BB8 480200eb
    mov      r0, r4                   @ 02072BBC 0400a0e1
    bl       sub_020734C8             @ 02072BC0 400200eb
    mov      r0, r5                   @ 02072BC4 0500a0e1
    bl       os_restore_irq           @ 02072BC8 ce51feeb
    ldrsh    r1, [r4, #0xac]          @ 02072BCC fc1ad4e1
    mov      r0, r6                   @ 02072BD0 0600a0e1
    orr      r1, r1, #0x20            @ 02072BD4 201081e3
    strh     r1, [r4, #0xac]          @ 02072BD8 bc1ac4e1
    pop      {r4, r5, r6, pc}         @ 02072BDC 7080bde8

@ ======================================================================
@ sub_02072BE0  [arm]  addr=0x02072BE0 size=0xF8  category=unknown
@   - Contains a loop
@   - Calls: sub_02072CD8, sub_020056FC, os_disable_irq, sub_020734E0, sub_0207357C, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072BE0:
    .arm
    push     {r4, r5, r6, lr}         @ 02072BE0 70402de9
    movs     r4, r0                   @ 02072BE4 0040b0e1
    popeq    {r4, r5, r6, pc}         @ 02072BE8 7080bd08
    ldrsb    r2, [r4, #0xaf]          @ 02072BEC df2ad4e1
    mov      r0, #0                   @ 02072BF0 0000a0e3
    mov      r1, #1                   @ 02072BF4 0110a0e3
    cmp      r2, #0                   @ 02072BF8 000052e3
    cmpne    r2, #4                   @ 02072BFC 04005213
    movne    r1, r0                   @ 02072C00 0010a011
    strh     r0, [r4, #0xac]          @ 02072C04 bc0ac4e1
    cmp      r1, #0                   @ 02072C08 000051e3
    beq      loc_02072C20             @ 02072C0C 0300000a
    ldr      r0, [r4, #0xa4]          @ 02072C10 a40094e5
    bl       sub_02072CD8             @ 02072C14 2f0000eb
    ldr      r0, [r4, #0xa0]          @ 02072C18 a00094e5
    b        loc_02072C98             @ 02072C1C 1d0000ea
loc_02072C20:
    cmp      r2, #1                   @ 02072C20 010052e3
    bne      loc_02072C8C             @ 02072C24 1800001a
    ldr      r0, [r4, #0xa0]          @ 02072C28 a00094e5
    ldr      r0, [r0, #0x104]         @ 02072C2C 040190e5
    cmp      r0, #0                   @ 02072C30 000050e3
    beq      loc_02072C58             @ 02072C34 0700000a
    ldr      r5, [pc, #0x94]          @ 02072C38 94509fe5 | ptr 0x021517FC
loc_02072C3C:
    ldr      r1, [r5]                 @ 02072C3C 001095e5
    ldr      r6, [r0]                 @ 02072C40 006090e5
    ldr      r1, [r1, #0x1c]          @ 02072C44 1c1091e5
    blx      r1                       @ 02072C48 31ff2fe1
    mov      r0, r6                   @ 02072C4C 0600a0e1
    cmp      r6, #0                   @ 02072C50 000056e3
    bne      loc_02072C3C             @ 02072C54 f8ffff1a
loc_02072C58:
    ldr      r0, [r4, #0xa0]          @ 02072C58 a00094e5
    mov      r1, #0                   @ 02072C5C 0010a0e3
    add      r0, r0, #0x100           @ 02072C60 010c80e2
    strh     r1, [r0, #8]             @ 02072C64 b810c0e1
    ldr      r0, [r4, #0xa0]          @ 02072C68 a00094e5
    str      r1, [r0, #0x100]         @ 02072C6C 001180e5
    ldr      r0, [r4, #0xa0]          @ 02072C70 a00094e5
    str      r1, [r0, #0x104]         @ 02072C74 041180e5
    ldr      r0, [r4, #0xa0]          @ 02072C78 a00094e5
    add      r0, r0, #0x10c           @ 02072C7C 430f80e2
    bl       sub_020056FC             @ 02072C80 9d4afeeb
    ldr      r0, [r4, #0xa0]          @ 02072C84 a00094e5
    b        loc_02072C98             @ 02072C88 020000ea
loc_02072C8C:
    cmp      r2, #2                   @ 02072C8C 020052e3
    bne      loc_02072C9C             @ 02072C90 0100001a
    ldr      r0, [r4, #0xa4]          @ 02072C94 a40094e5
loc_02072C98:
    bl       sub_02072CD8             @ 02072C98 0e0000eb
loc_02072C9C:
    bl       os_disable_irq           @ 02072C9C 9451feeb
    mov      r5, r0                   @ 02072CA0 0050a0e1
    mov      r0, r4                   @ 02072CA4 0400a0e1
    bl       sub_020734E0             @ 02072CA8 0c0200eb
    mov      r0, r4                   @ 02072CAC 0400a0e1
    bl       sub_0207357C             @ 02072CB0 310200eb
    ldr      r1, [pc, #0x18]          @ 02072CB4 18109fe5 | ptr 0x021517FC
    mov      r0, r4                   @ 02072CB8 0400a0e1
    ldr      r1, [r1]                 @ 02072CBC 001091e5
    ldr      r1, [r1, #0x1c]          @ 02072CC0 1c1091e5
    blx      r1                       @ 02072CC4 31ff2fe1
    mov      r0, r5                   @ 02072CC8 0500a0e1
    bl       os_restore_irq           @ 02072CCC 8d51feeb
    pop      {r4, r5, r6, pc}         @ 02072CD0 7080bde8
    .word    0x021517FC          @ 02072CD4

@ ======================================================================
@ sub_02072CD8  [arm]  addr=0x02072CD8 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: sub_0200565C, os_disable_irq, sub_02005A2C, sub_02005CB4, sub_02005C20, sub_020711B8, sub_02005A5C, sub_020057B8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072CD8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02072CD8 f8432de9
    movs     sb, r0                   @ 02072CDC 0090b0e1
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02072CE0 f883bd08
    add      r0, sb, #0x20            @ 02072CE4 200089e2
    bl       sub_0200565C             @ 02072CE8 5b4afeeb
    bl       os_disable_irq           @ 02072CEC 8051feeb
    mov      r8, r0                   @ 02072CF0 0080a0e1
    bl       sub_02005A2C             @ 02072CF4 4c4bfeeb
    add      r7, sp, #0               @ 02072CF8 00708de2
    mov      r0, sb                   @ 02072CFC 0900a0e1
    mov      r1, r7                   @ 02072D00 0710a0e1
    mov      r2, #0                   @ 02072D04 0020a0e3
    bl       sub_02005CB4             @ 02072D08 e94bfeeb
    cmp      r0, #0                   @ 02072D0C 000050e3
    beq      loc_02072D64             @ 02072D10 1300000a
    mov      r5, #0                   @ 02072D14 0050a0e3
    mvn      r6, #0xa                 @ 02072D18 0a60e0e3
    mov      r4, r5                   @ 02072D1C 0540a0e1
loc_02072D20:
    ldr      r0, [sp]                 @ 02072D20 00009de5
    cmp      r0, #0                   @ 02072D24 000050e3
    beq      loc_02072D4C             @ 02072D28 0700000a
    ldr      r0, [r0, #8]             @ 02072D2C 080090e5
    cmp      r0, #0                   @ 02072D30 000050e3
    beq      loc_02072D44             @ 02072D34 0200000a
    mov      r1, r6                   @ 02072D38 0610a0e1
    mov      r2, r5                   @ 02072D3C 0520a0e1
    bl       sub_02005C20             @ 02072D40 b64bfeeb
loc_02072D44:
    ldr      r0, [sp]                 @ 02072D44 00009de5
    bl       sub_020711B8             @ 02072D48 1af9ffeb
loc_02072D4C:
    mov      r0, sb                   @ 02072D4C 0900a0e1
    mov      r1, r7                   @ 02072D50 0710a0e1
    mov      r2, r4                   @ 02072D54 0420a0e1
    bl       sub_02005CB4             @ 02072D58 d54bfeeb
    cmp      r0, #0                   @ 02072D5C 000050e3
    bne      loc_02072D20             @ 02072D60 eeffff1a
loc_02072D64:
    bl       sub_02005A5C             @ 02072D64 3c4bfeeb
    bl       sub_020057B8             @ 02072D68 924afeeb
    mov      r0, r8                   @ 02072D6C 0800a0e1
    bl       os_restore_irq           @ 02072D70 6451feeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02072D74 f883bde8

@ ======================================================================
@ sub_02072D78  [arm]  addr=0x02072D78 size=0x3C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02072BE0, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072D78:
    .arm
    push     {r3, r4, r5, lr}         @ 02072D78 38402de9
    bl       os_disable_irq           @ 02072D7C 5c51feeb
    ldr      r4, [pc, #0x28]          @ 02072D80 28409fe5
    mov      r5, r0                   @ 02072D84 0050a0e1
    ldr      r0, [r4]                 @ 02072D88 000094e5
    cmp      r0, #0                   @ 02072D8C 000050e3
    beq      loc_02072DA4             @ 02072D90 0300000a
loc_02072D94:
    bl       sub_02072BE0             @ 02072D94 91ffffeb
    ldr      r0, [r4]                 @ 02072D98 000094e5
    cmp      r0, #0                   @ 02072D9C 000050e3
    bne      loc_02072D94             @ 02072DA0 fbffff1a
loc_02072DA4:
    mov      r0, r5                   @ 02072DA4 0500a0e1
    bl       os_restore_irq           @ 02072DA8 5651feeb
    pop      {r3, r4, r5, pc}         @ 02072DAC 3880bde8
    .word    0x02169908          @ 02072DB0

@ ======================================================================
@ sub_02072DB4  [arm]  addr=0x02072DB4 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: sub_02072F24, sub_02005934, sub_0207110C, sub_02072E54, sub_02073298
@   - Called from 0 known site(s)
@ ======================================================================
sub_02072DB4:
    .arm
    push     {r3, r4, r5, lr}         @ 02072DB4 38402de9
    ldr      r1, [pc, #0x84]          @ 02072DB8 84109fe5
    ldr      r0, [r1]                 @ 02072DBC 000091e5
    cmp      r0, #0                   @ 02072DC0 000050e3
    ldreq    r0, [pc, #0x7c]          @ 02072DC4 7c009f05
    ldreq    r0, [r0]                 @ 02072DC8 00009005
    streq    r0, [r1]                 @ 02072DCC 00008105
    bl       sub_02072F24             @ 02072DD0 530000eb
    mvn      r4, #0x19                @ 02072DD4 1940e0e3
    cmp      r0, r4                   @ 02072DD8 040050e1
    bne      loc_02072DF8             @ 02072DDC 0500001a
    mov      r5, #0x64                @ 02072DE0 6450a0e3
loc_02072DE4:
    mov      r0, r5                   @ 02072DE4 0500a0e1
    bl       sub_02005934             @ 02072DE8 d14afeeb
    bl       sub_02072F24             @ 02072DEC 4c0000eb
    cmp      r0, r4                   @ 02072DF0 040050e1
    beq      loc_02072DE4             @ 02072DF4 faffff0a
loc_02072DF8:
    bl       sub_0207110C             @ 02072DF8 c3f8ffeb
    movs     r4, r0                   @ 02072DFC 0040b0e1
    bmi      loc_02072E3C             @ 02072E00 0d00004a
    bl       sub_02072E54             @ 02072E04 120000eb
    ldr      r0, [pc, #0x3c]          @ 02072E08 3c009fe5 | ptr 0x021517FC
    ldr      r1, [r0]                 @ 02072E0C 001090e5
    ldr      r0, [r1, #0x28]          @ 02072E10 280091e5
    cmp      r0, #0                   @ 02072E14 000050e3
    bne      loc_02072E2C             @ 02072E18 0300001a
    ldr      r0, [pc, #0x2c]          @ 02072E1C 2c009fe5
    ldr      r1, [r1, #0x1c]          @ 02072E20 1c1091e5
    ldr      r0, [r0, #0x1c]          @ 02072E24 1c0090e5
    blx      r1                       @ 02072E28 31ff2fe1
loc_02072E2C:
    ldr      r0, [pc, #0x18]          @ 02072E2C 18009fe5 | ptr 0x021517FC
    mov      r1, #0                   @ 02072E30 0010a0e3
    str      r1, [r0]                 @ 02072E34 001080e5
    bl       sub_02073298             @ 02072E38 160100eb
loc_02072E3C:
    mov      r0, r4                   @ 02072E3C 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02072E40 3880bde8
    .word    0x02169894          @ 02072E44
    .word    0x02164FD8          @ 02072E48
    .word    0x021517FC          @ 02072E4C
    .word    0x021698A0          @ 02072E50

@ ======================================================================
@ sub_02072E54  [arm]  addr=0x02072E54 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02050EB4, thunk_02050EA4, thunk_02050AF4, sub_0204F180
@   - Called from 2 known site(s)
@ ======================================================================
sub_02072E54:
    .arm
    push     {r4, lr}                 @ 02072E54 10402de9
    bl       sub_02050EB4             @ 02072E58 1578ffeb
    mov      r4, #0                   @ 02072E5C 0040a0e3
    mov      r0, r4                   @ 02072E60 0400a0e1
    bl       thunk_02050EA4           @ 02072E64 0e78ffeb
    mov      r0, r4                   @ 02072E68 0400a0e1
    bl       thunk_02050AF4           @ 02072E6C 2077ffeb
    mov      r0, r4                   @ 02072E70 0400a0e1
    bl       sub_0204F180             @ 02072E74 c170ffeb
    pop      {r4, pc}                 @ 02072E78 1080bde8

@ ======================================================================
@ sub_02072E7C  [arm]  addr=0x02072E7C size=0xA8  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_02072A10
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072E7C:
    .arm
    push     {r4, r5, r6, lr}         @ 02072E7C 70402de9
    ldr      r4, [pc, #0x90]          @ 02072E80 90409fe5
    ldr      r5, [pc, #0x90]          @ 02072E84 90509fe5
loc_02072E88:
    bl       os_disable_irq           @ 02072E88 1951feeb
    ldr      r6, [r5]                 @ 02072E8C 006095e5
    cmp      r6, #0                   @ 02072E90 000056e3
    beq      loc_02072EBC             @ 02072E94 0800000a
    ldr      r2, [r4]                 @ 02072E98 002094e5
loc_02072E9C:
    cmp      r6, r2                   @ 02072E9C 020056e1
    beq      loc_02072EB0             @ 02072EA0 0200000a
    ldrsh    r1, [r6, #0xac]          @ 02072EA4 fc1ad6e1
    tst      r1, #0x10                @ 02072EA8 100011e3
    beq      loc_02072EBC             @ 02072EAC 0200000a
loc_02072EB0:
    ldr      r6, [r6, #0xb8]          @ 02072EB0 b86096e5
    cmp      r6, #0                   @ 02072EB4 000056e3
    bne      loc_02072E9C             @ 02072EB8 f7ffff1a
loc_02072EBC:
    bl       os_restore_irq           @ 02072EBC 1151feeb
    cmp      r6, #0                   @ 02072EC0 000056e3
    beq      loc_02072ED4             @ 02072EC4 0200000a
    mov      r0, r6                   @ 02072EC8 0600a0e1
    bl       sub_02072A10             @ 02072ECC cffeffeb
    b        loc_02072E88             @ 02072ED0 ecffffea
loc_02072ED4:
    ldr      r0, [pc, #0x40]          @ 02072ED4 40009fe5
    ldr      r1, [r0]                 @ 02072ED8 001090e5
    cmp      r1, #0                   @ 02072EDC 000051e3
    beq      loc_02072EFC             @ 02072EE0 0500000a
    ldr      r0, [pc, #0x2c]          @ 02072EE4 2c009fe5
    ldr      r0, [r0]                 @ 02072EE8 000090e5
    cmp      r1, r0                   @ 02072EEC 000051e1
    ldreq    r0, [r1, #0xb8]          @ 02072EF0 b8009105
    cmpeq    r0, #0                   @ 02072EF4 00005003
    bne      loc_02072F10             @ 02072EF8 0400001a
loc_02072EFC:
    ldr      r0, [pc, #0x1c]          @ 02072EFC 1c009fe5
    ldr      r0, [r0]                 @ 02072F00 000090e5
    cmp      r0, #0                   @ 02072F04 000050e3
    moveq    r0, #0                   @ 02072F08 0000a003
    popeq    {r4, r5, r6, pc}         @ 02072F0C 7080bd08
loc_02072F10:
    mvn      r0, #0x19                @ 02072F10 1900e0e3
    pop      {r4, r5, r6, pc}         @ 02072F14 7080bde8
    .word    0x0216989C          @ 02072F18
    .word    0x02169904          @ 02072F1C
    .word    0x02169908          @ 02072F20

@ ======================================================================
@ sub_02072F24  [arm]  addr=0x02072F24 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02072E7C, sub_02072A10, sub_020729DC, sub_02072D78, sub_02050E50, sub_0204F180
@   - Called from 3 known site(s)
@ ======================================================================
sub_02072F24:
    .arm
    push     {r3, r4, r5, lr}         @ 02072F24 38402de9
    ldr      r4, [pc, #0x60]          @ 02072F28 60409fe5
    ldr      r0, [r4]                 @ 02072F2C 000094e5
    cmp      r0, #0                   @ 02072F30 000050e3
    beq      loc_02072F6C             @ 02072F34 0c00000a
    bl       sub_02072E7C             @ 02072F38 cfffffeb
    movs     r5, r0                   @ 02072F3C 0050b0e1
    bne      loc_02072F64             @ 02072F40 0700001a
    ldr      r0, [r4]                 @ 02072F44 000094e5
    bl       sub_02072A10             @ 02072F48 b0feffeb
    ldr      r0, [r4]                 @ 02072F4C 000094e5
    bl       sub_020729DC             @ 02072F50 a1feffeb
    cmp      r0, #0                   @ 02072F54 000050e3
    movne    r0, #0                   @ 02072F58 0000a013
    strne    r0, [r4]                 @ 02072F5C 00008415
    mvn      r5, #0x19                @ 02072F60 1950e0e3
loc_02072F64:
    bl       sub_02072D78             @ 02072F64 83ffffeb
    b        loc_02072F88             @ 02072F68 060000ea
loc_02072F6C:
    bl       sub_02050E50             @ 02072F6C b777ffeb
    cmp      r0, #0                   @ 02072F70 000050e3
    mvneq    r5, #0x19                @ 02072F74 1950e003
    beq      loc_02072F88             @ 02072F78 0200000a
    mov      r5, #0                   @ 02072F7C 0050a0e3
    mov      r0, r5                   @ 02072F80 0500a0e1
    bl       sub_0204F180             @ 02072F84 7d70ffeb
loc_02072F88:
    mov      r0, r5                   @ 02072F88 0500a0e1
    pop      {r3, r4, r5, pc}         @ 02072F8C 3880bde8
    .word    0x0216989C          @ 02072F90

@ ======================================================================
@ sub_02072F94  [arm]  addr=0x02072F94 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_02054288, sub_020560DC, sub_0205429C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02072F94:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02072F94 f0412de9
    sub      sp, sp, #0xa0            @ 02072F98 a0d04de2
    ldr      r8, [pc, #0xac]          @ 02072F9C ac809fe5 | ptr 0x021517FC
    mov      r7, r0                   @ 02072FA0 0070a0e1
    ldr      r0, [r8]                 @ 02072FA4 000098e5
    cmp      r0, #0                   @ 02072FA8 000050e3
    addeq    sp, sp, #0xa0            @ 02072FAC a0d08d02
    moveq    r0, #0                   @ 02072FB0 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02072FB4 f081bd08
    cmp      r7, #0                   @ 02072FB8 000057e3
    addeq    sp, sp, #0xa0            @ 02072FBC a0d08d02
    moveq    r0, #0                   @ 02072FC0 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02072FC4 f081bd08
    ldr      r6, [pc, #0x84]          @ 02072FC8 84609fe5
    ldr      r1, [r0, #0x18]          @ 02072FCC 181090e5
    mov      r0, r6                   @ 02072FD0 0600a0e1
    blx      r1                       @ 02072FD4 31ff2fe1
    movs     r5, r0                   @ 02072FD8 0050b0e1
    addeq    sp, sp, #0xa0            @ 02072FDC a0d08d02
    moveq    r0, #0                   @ 02072FE0 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02072FE4 f081bd08
    add      r4, sp, #0               @ 02072FE8 00408de2
    mov      r1, #0                   @ 02072FEC 0010a0e3
    mov      r0, r4                   @ 02072FF0 0400a0e1
    mov      r2, #0xa0                @ 02072FF4 a020a0e3
    bl       mi_cpu_fill8             @ 02072FF8 e253feeb
    add      r0, r5, #0x368           @ 02072FFC da0f85e2
    add      r2, r0, #0x800           @ 02073000 022b80e2
    ldr      r1, [pc, #0x4c]          @ 02073004 4c109fe5
    sub      r3, r6, #0xba0           @ 02073008 ba3e46e2
    mov      r0, r4                   @ 0207300C 0400a0e1
    str      r5, [sp, #0x4c]          @ 02073010 4c508de5
    str      r3, [sp, #0x48]          @ 02073014 48308de5
    str      r2, [sp, #0x58]          @ 02073018 58208de5
    str      r1, [sp, #0x54]          @ 0207301C 54108de5
    bl       sub_02054288             @ 02073020 9884ffeb
    mov      r0, r7                   @ 02073024 0700a0e1
    bl       sub_020560DC             @ 02073028 2b8cffeb
    mov      r4, r0                   @ 0207302C 0040a0e1
    bl       sub_0205429C             @ 02073030 9984ffeb
    ldr      r1, [r8]                 @ 02073034 001098e5
    mov      r0, r5                   @ 02073038 0500a0e1
    ldr      r1, [r1, #0x1c]          @ 0207303C 1c1091e5
    blx      r1                       @ 02073040 31ff2fe1
    mov      r0, r4                   @ 02073044 0400a0e1
    add      sp, sp, #0xa0            @ 02073048 a0d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0207304C f081bde8
    .word    0x021517FC          @ 02073050
    .word    0x00001708          @ 02073054
    .word    0x00000B9E          @ 02073058

@ ======================================================================
@ sub_0207305C  [arm]  addr=0x0207305C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020560DC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207305C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0207305C f0412de9
    mov      r5, r0                   @ 02073060 0050a0e1
    bl       os_disable_irq           @ 02073064 a250feeb
    ldr      r4, [pc, #0x30]          @ 02073068 30409fe5
    mov      r6, r0                   @ 0207306C 0060a0e1
    ldm      r4, {r7, r8}             @ 02073070 800194e8
    mov      r1, #0                   @ 02073074 0010a0e3
    str      r1, [r4]                 @ 02073078 001084e5
    mov      r0, r5                   @ 0207307C 0500a0e1
    str      r1, [r4, #4]             @ 02073080 041084e5
    bl       sub_020560DC             @ 02073084 148cffeb
    mov      r5, r0                   @ 02073088 0050a0e1
    mov      r0, r6                   @ 0207308C 0600a0e1
    stm      r4, {r7, r8}             @ 02073090 800184e8
    bl       os_restore_irq           @ 02073094 9b50feeb
    mov      r0, r5                   @ 02073098 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 0207309C f081bde8
    .word    0x02164FF8          @ 020730A0

@ ======================================================================
@ sub_020730A4  [arm]  addr=0x020730A4 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207310C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020730A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020730A4 38402de9
    mov      r5, r0                   @ 020730A8 0050a0e1
    mov      r4, r1                   @ 020730AC 0140a0e1
    bl       sub_0207310C             @ 020730B0 150000eb
    cmp      r0, #0                   @ 020730B4 000050e3
    mvneq    r0, #0x26                @ 020730B8 2600e003
    popeq    {r3, r4, r5, pc}         @ 020730BC 3880bd08
    cmp      r5, #0                   @ 020730C0 000055e3
    ldrne    r0, [pc, #0x38]          @ 020730C4 38009f15
    ldr      r1, [pc, #0x38]          @ 020730C8 38109fe5
    ldrne    r2, [r0]                 @ 020730CC 00209015
    str      r5, [r1]                 @ 020730D0 005081e5
    orrne    r2, r2, #2               @ 020730D4 02208213
    strne    r2, [r0]                 @ 020730D8 00208015
    strne    r4, [r1, #4]             @ 020730DC 04408115
    bne      loc_020730FC             @ 020730E0 0500001a
    ldr      r0, [pc, #0x18]          @ 020730E4 18009fe5
    mov      r2, #0                   @ 020730E8 0020a0e3
    ldr      r3, [r0]                 @ 020730EC 003090e5
    bic      r3, r3, #2               @ 020730F0 0230c3e3
    str      r3, [r0]                 @ 020730F4 003080e5
    str      r2, [r1, #4]             @ 020730F8 042081e5
loc_020730FC:
    mov      r0, #0                   @ 020730FC 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02073100 3880bde8
    .word    0x02164F94          @ 02073104
    .word    0x02164FF8          @ 02073108

@ ======================================================================
@ sub_0207310C  [arm]  addr=0x0207310C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02007358, sub_02005934
@   - Called from 4 known site(s)
@ ======================================================================
sub_0207310C:
    .arm
    push     {r3, lr}                 @ 0207310C 08402de9
    ldr      r0, [pc, #0x50]          @ 02073110 50009fe5
    ldr      r2, [r0]                 @ 02073114 002090e5
    cmp      r2, #0                   @ 02073118 000052e3
    bne      loc_0207314C             @ 0207311C 0a00001a
    ldr      r0, [pc, #0x44]          @ 02073120 44009fe5
    ldr      r0, [r0]                 @ 02073124 000090e5
    and      r0, r0, #3               @ 02073128 030000e2
    cmp      r0, #1                   @ 0207312C 010050e3
    bne      loc_0207315C             @ 02073130 0900001a
    bl       thunk_02007358           @ 02073134 8750feeb
    cmp      r0, #0x12                @ 02073138 120050e3
    beq      loc_0207315C             @ 0207313C 0600000a
    mov      r0, #0xa                 @ 02073140 0a00a0e3
    bl       sub_02005934             @ 02073144 fa49feeb
    b        loc_0207315C             @ 02073148 030000ea
loc_0207314C:
    ldr      r0, [pc, #0x1c]          @ 0207314C 1c009fe5
    ldr      r1, [r0]                 @ 02073150 001090e5
    cmp      r1, #0                   @ 02073154 000051e3
    streq    r2, [r0]                 @ 02073158 00208005
loc_0207315C:
    ldr      r0, [pc, #4]             @ 0207315C 04009fe5
    ldr      r0, [r0]                 @ 02073160 000090e5
    pop      {r3, pc}                 @ 02073164 0880bde8
    .word    0x02164FD8          @ 02073168
    .word    0x02169898          @ 0207316C
    .word    0x02169894          @ 02073170

@ ======================================================================
@ sub_02073174  [arm]  addr=0x02073174 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073594, os_disable_irq, sub_02073244, sub_02072508, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073174:
    .arm
    push     {r4, r5, r6, lr}         @ 02073174 70402de9
    mov      r4, #0                   @ 02073178 0040a0e3
    mov      r5, r0                   @ 0207317C 0050a0e1
    bl       sub_02073594             @ 02073180 030100eb
    cmp      r0, #0                   @ 02073184 000050e3
    orrne    r4, r4, #0x80            @ 02073188 80408413
    bne      loc_0207323C             @ 0207318C 2a00001a
    ldrsh    r0, [r5, #0xac]          @ 02073190 fc0ad5e1
    tst      r0, #0x40                @ 02073194 400010e3
    ldrsb    r0, [r5, #0xaf]          @ 02073198 df0ad5e1
    orrne    r4, r4, #0x20            @ 0207319C 20408413
    cmp      r0, #1                   @ 020731A0 010050e3
    beq      loc_020731B4             @ 020731A4 0200000a
    ldrsh    r0, [r5, #0xac]          @ 020731A8 fc0ad5e1
    tst      r0, #4                   @ 020731AC 040010e3
    beq      loc_020731E4             @ 020731B0 0b00000a
loc_020731B4:
    bl       os_disable_irq           @ 020731B4 4e50feeb
    mov      r6, r0                   @ 020731B8 0060a0e1
    mov      r0, r5                   @ 020731BC 0500a0e1
    bl       sub_02073244             @ 020731C0 1f0000eb
    cmp      r0, #0                   @ 020731C4 000050e3
    mov      r0, r5                   @ 020731C8 0500a0e1
    orrgt    r4, r4, #1               @ 020731CC 014084c3
    bl       sub_02072508             @ 020731D0 ccfcffeb
    cmp      r0, #0                   @ 020731D4 000050e3
    mov      r0, r6                   @ 020731D8 0600a0e1
    orrgt    r4, r4, #8               @ 020731DC 084084c3
    bl       os_restore_irq           @ 020731E0 4850feeb
loc_020731E4:
    ldrsb    r0, [r5, #0xaf]          @ 020731E4 df0ad5e1
    mov      r1, #1                   @ 020731E8 0110a0e3
    cmp      r0, #0                   @ 020731EC 000050e3
    cmpne    r0, #4                   @ 020731F0 04005013
    movne    r1, #0                   @ 020731F4 0010a013
    cmp      r1, #0                   @ 020731F8 000051e3
    beq      loc_0207323C             @ 020731FC 0e00000a
    ldrsh    r0, [r5, #0xac]          @ 02073200 fc0ad5e1
    tst      r0, #4                   @ 02073204 040010e3
    ldrbne   r0, [r5, #8]             @ 02073208 0800d515
    cmpne    r0, #4                   @ 0207320C 04005013
    beq      loc_02073224             @ 02073210 0300000a
    tst      r4, #1                   @ 02073214 010014e3
    ldrsheq  r0, [r5, #0xac]          @ 02073218 fc0ad501
    biceq    r0, r0, #6               @ 0207321C 0600c003
    strheq   r0, [r5, #0xac]          @ 02073220 bc0ac501
loc_02073224:
    ldrsh    r0, [r5, #0xac]          @ 02073224 fc0ad5e1
    tst      r0, #2                   @ 02073228 020010e3
    bne      loc_0207323C             @ 0207322C 0200001a
    ldrsh    r0, [r5, #0xac]          @ 02073230 fc0ad5e1
    tst      r0, #4                   @ 02073234 040010e3
    orreq    r4, r4, #0x40            @ 02073238 40408403
loc_0207323C:
    mov      r0, r4                   @ 0207323C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02073240 7080bde8

@ ======================================================================
@ sub_02073244  [arm]  addr=0x02073244 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073244:
    .arm
    ldr      r2, [r0, #0xa0]          @ 02073244 a02090e5
    mov      r3, #0                   @ 02073248 0030a0e3
    cmp      r2, #0                   @ 0207324C 000052e3
    beq      loc_02073284             @ 02073250 0b00000a
    ldrsb    r1, [r0, #0xaf]          @ 02073254 df1ad0e1
    cmp      r1, #1                   @ 02073258 010051e3
    bne      loc_02073270             @ 0207325C 0300001a
    ldr      r0, [r2, #0x104]         @ 02073260 040192e5
    cmp      r0, #0                   @ 02073264 000050e3
    ldrhne   r3, [r0, #4]             @ 02073268 b430d011
    b        loc_02073284             @ 0207326C 040000ea
loc_02073270:
    cmp      r1, #0                   @ 02073270 000051e3
    cmpne    r1, #4                   @ 02073274 04005113
    ldreq    r1, [r0, #0x50]          @ 02073278 50109005
    ldreq    r0, [r2, #0xf8]          @ 0207327C f8009205
    subeq    r3, r1, r0               @ 02073280 00304100
loc_02073284:
    mov      r0, r3                   @ 02073284 0300a0e1
    bx       lr                       @ 02073288 1eff2fe1

@ ======================================================================
@ thunk_0207328C  [arm]  addr=0x0207328C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0207328C:
    .arm
    add      r0, r0, #3               @ 0207328C 030080e2
    bic      r0, r0, #3               @ 02073290 0300c0e3
    bx       lr                       @ 02073294 1eff2fe1

@ ======================================================================
@ sub_02073298  [arm]  addr=0x02073298 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02073298:
    .arm
    ldr      r0, [pc, #0xc]           @ 02073298 0c009fe5
    ldr      ip, [pc, #0xc]           @ 0207329C 0cc09fe5 | func pointer
    mov      r1, #0                   @ 020732A0 0010a0e3
    mov      r2, #8                   @ 020732A4 0820a0e3
    bx       ip                       @ 020732A8 1cff2fe1
    .word    0x021698FC          @ 020732AC
    .word    0x02007F88          @ 020732B0 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020732B4  [arm]  addr=0x020732B4 size=0x94  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020732B4:
    .arm
    push     {r4, lr}                 @ 020732B4 10402de9
    mov      ip, #0                   @ 020732B8 00c0a0e3
    sub      r3, ip, #1               @ 020732BC 01304ce2
    cmp      r1, r3                   @ 020732C0 030051e1
    cmpne    r1, #0                   @ 020732C4 00005113
    mov      lr, ip                   @ 020732C8 0ce0a0e1
    mov      r4, ip                   @ 020732CC 0c40a0e1
    cmpne    r2, r1                   @ 020732D0 01005211
    beq      loc_02073318             @ 020732D4 0f00000a
    eor      r3, r2, r1               @ 020732D8 013022e0
    tst      r0, r3                   @ 020732DC 030010e1
    bne      loc_020732F0             @ 020732E0 0200001a
    mvn      r3, r0                   @ 020732E4 0030e0e1
    tst      r1, r3                   @ 020732E8 030011e1
    beq      loc_02073318             @ 020732EC 0900000a
loc_020732F0:
    eor      r2, r2, r1               @ 020732F0 012022e0
    tst      r0, r2                   @ 020732F4 020010e1
    mov      r3, #1                   @ 020732F8 0130a0e3
    bne      loc_02073310             @ 020732FC 0300001a
    mvn      r2, r0                   @ 02073300 0020e0e1
    and      r0, r1, r2               @ 02073304 020001e0
    teq      r2, r0                   @ 02073308 000032e1
    moveq    r3, #0                   @ 0207330C 0030a003
loc_02073310:
    cmp      r3, #0                   @ 02073310 000053e3
    movne    r4, #1                   @ 02073314 0140a013
loc_02073318:
    cmp      r4, #0                   @ 02073318 000054e3
    beq      loc_0207332C             @ 0207331C 0200000a
    and      r0, r1, #0xff000000      @ 02073320 ff0401e2
    teq      r0, #0x7f000000          @ 02073324 7f0430e3
    movne    lr, #1                   @ 02073328 01e0a013
loc_0207332C:
    cmp      lr, #0                   @ 0207332C 00005ee3
    beq      loc_02073340             @ 02073330 0200000a
    and      r0, r1, #0xf0000000      @ 02073334 0f0201e2
    teq      r0, #0xe0000000          @ 02073338 0e0230e3
    movne    ip, #1                   @ 0207333C 01c0a013
loc_02073340:
    mov      r0, ip                   @ 02073340 0c00a0e1
    pop      {r4, pc}                 @ 02073344 1080bde8

@ ======================================================================
@ sub_02073348  [arm]  addr=0x02073348 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073348:
    .arm
    push     {r3, lr}                 @ 02073348 08402de9
    mvn      r3, r0                   @ 0207334C 0030e0e1
    mov      r0, #0                   @ 02073350 0000a0e3
    and      r2, r1, r3               @ 02073354 032001e0
    teq      r3, r2                   @ 02073358 020033e1
    mov      lr, r0                   @ 0207335C 00e0a0e1
    cmpne    r2, #0                   @ 02073360 00005213
    movne    lr, #1                   @ 02073364 01e0a013
    mov      ip, r0                   @ 02073368 00c0a0e1
    cmp      lr, #0                   @ 0207336C 00005ee3
    beq      loc_02073380             @ 02073370 0200000a
    and      r2, r1, #0xff000000      @ 02073374 ff2401e2
    teq      r2, #0x7f000000          @ 02073378 7f0432e3
    movne    ip, #1                   @ 0207337C 01c0a013
loc_02073380:
    cmp      ip, #0                   @ 02073380 00005ce3
    popeq    {r3, pc}                 @ 02073384 0880bd08
    and      r1, r1, #0xf0000000      @ 02073388 0f1201e2
    teq      r1, #0xe0000000          @ 0207338C 0e0231e3
    movne    r0, #1                   @ 02073390 0100a013
    pop      {r3, pc}                 @ 02073394 0880bde8

@ ======================================================================
@ sub_02073398  [arm]  addr=0x02073398 size=0x108  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073348, sub_020732B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02073398:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02073398 f8402de9
    ldr      r7, [pc, #0xec]          @ 0207339C ec709fe5
    mov      r4, #0                   @ 020733A0 0040a0e3
    ldr      r0, [r7]                 @ 020733A4 000097e5
    cmp      r0, #0                   @ 020733A8 000050e3
    beq      loc_020733C0             @ 020733AC 0300000a
    mvn      r2, r0                   @ 020733B0 0020e0e1
    add      r1, r2, #1               @ 020733B4 011082e2
    tst      r2, r1                   @ 020733B8 010012e1
    beq      loc_020733C8             @ 020733BC 0100000a
loc_020733C0:
    mov      r0, #0                   @ 020733C0 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020733C4 f880bde8
loc_020733C8:
    ldr      r6, [pc, #0xc4]          @ 020733C8 c4609fe5
    ldr      r1, [r6]                 @ 020733CC 001096e5
    bl       sub_02073348             @ 020733D0 dcffffeb
    cmp      r0, #0                   @ 020733D4 000050e3
    moveq    r0, r4                   @ 020733D8 0400a001
    popeq    {r3, r4, r5, r6, r7, pc} @ 020733DC f880bd08
    ldr      r5, [pc, #0xb0]          @ 020733E0 b0509fe5
    ldr      r1, [r5]                 @ 020733E4 001095e5
    cmp      r1, #0                   @ 020733E8 000051e3
    beq      loc_02073440             @ 020733EC 1300000a
    ldr      r0, [r7]                 @ 020733F0 000097e5
    bl       sub_02073348             @ 020733F4 d3ffffeb
    cmp      r0, #0                   @ 020733F8 000050e3
    beq      loc_02073438             @ 020733FC 0d00000a
    ldr      r2, [r7]                 @ 02073400 002097e5
    cmn      r2, #1                   @ 02073404 010072e3
    ldrne    r1, [r6]                 @ 02073408 00109615
    ldrne    r0, [r5]                 @ 0207340C 00009515
    andne    r1, r1, r2               @ 02073410 02100110
    andne    r0, r0, r2               @ 02073414 02000010
    cmpne    r1, r0                   @ 02073418 00005111
    bne      loc_02073438             @ 0207341C 0500001a
    ldr      r1, [pc, #0x6c]          @ 02073420 6c109fe5
    ldr      r0, [pc, #0x6c]          @ 02073424 6c009fe5
    ldr      r1, [r1]                 @ 02073428 001091e5
    ldr      r0, [r0]                 @ 0207342C 000090e5
    cmp      r1, r0                   @ 02073430 000051e1
    bne      loc_02073440             @ 02073434 0100001a
loc_02073438:
    ldr      r0, [pc, #0x58]          @ 02073438 58009fe5
    str      r4, [r0]                 @ 0207343C 004080e5
loc_02073440:
    ldr      r0, [pc, #0x48]          @ 02073440 48009fe5
    ldr      r5, [pc, #0x50]          @ 02073444 50509fe5
    ldr      r2, [pc, #0x44]          @ 02073448 44209fe5
    ldr      r0, [r0]                 @ 0207344C 000090e5
    ldr      r1, [r5]                 @ 02073450 001095e5
    ldr      r2, [r2]                 @ 02073454 002092e5
    bl       sub_020732B4             @ 02073458 95ffffeb
    cmp      r0, #0                   @ 0207345C 000050e3
    streq    r4, [r5]                 @ 02073460 00408505
    ldr      r0, [pc, #0x24]          @ 02073464 24009fe5
    ldr      r5, [pc, #0x2c]          @ 02073468 2c509fe5
    ldr      r2, [pc, #0x20]          @ 0207346C 20209fe5
    ldr      r0, [r0]                 @ 02073470 000090e5
    ldr      r1, [r5, #4]             @ 02073474 041095e5
    ldr      r2, [r2]                 @ 02073478 002092e5
    bl       sub_020732B4             @ 0207347C 8cffffeb
    cmp      r0, #0                   @ 02073480 000050e3
    streq    r4, [r5, #4]             @ 02073484 04408505
    mov      r0, #1                   @ 02073488 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0207348C f880bde8
    .word    0x02164F98          @ 02073490
    .word    0x02164FD8          @ 02073494
    .word    0x02164FB4          @ 02073498
    .word    0x02164FF8          @ 0207349C

@ ======================================================================
@ sub_020734A0  [arm]  addr=0x020734A0 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020734A0:
    .arm
    mov      r1, r0                   @ 020734A0 0010a0e1
    ldr      r0, [pc, #4]             @ 020734A4 04009fe5
    ldr      ip, [pc, #4]             @ 020734A8 04c09fe5 | ptr 0x020734B8
    bx       ip                       @ 020734AC 1cff2fe1
    .word    0x02169904          @ 020734B0
    .word    0x020734B8          @ 020734B4
    .word    0xE5902000          @ 020734B8
    .word    0xE58120B8          @ 020734BC
    .word    0xE5801000          @ 020734C0
    .word    0xE12FFF1E          @ 020734C4

@ ======================================================================
@ sub_020734C8  [arm]  addr=0x020734C8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020734C8:
    .arm
    mov      r1, r0                   @ 020734C8 0010a0e1
    ldr      r0, [pc, #4]             @ 020734CC 04009fe5
    ldr      ip, [pc, #4]             @ 020734D0 04c09fe5 | ptr 0x020734B8
    bx       ip                       @ 020734D4 1cff2fe1
    .word    0x02169908          @ 020734D8
    .word    0x020734B8          @ 020734DC

@ ======================================================================
@ sub_020734E0  [arm]  addr=0x020734E0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020734E0:
    .arm
    mov      r1, r0                   @ 020734E0 0010a0e1
    ldr      r0, [pc, #4]             @ 020734E4 04009fe5
    ldr      ip, [pc, #4]             @ 020734E8 04c09fe5 | func pointer
    bx       ip                       @ 020734EC 1cff2fe1
    .word    0x02169904          @ 020734F0
    .word    0x020734F8          @ 020734F4 | func pointer -> sub_020734F8

@ ======================================================================
@ sub_020734F8  [arm]  addr=0x020734F8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02073530, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_020734F8:
    .arm
    push     {r4, r5, r6, lr}         @ 020734F8 70402de9
    mov      r6, r0                   @ 020734FC 0060a0e1
    mov      r5, r1                   @ 02073500 0150a0e1
    bl       os_disable_irq           @ 02073504 7a4ffeeb
    mov      r4, r0                   @ 02073508 0040a0e1
    mov      r0, r6                   @ 0207350C 0600a0e1
    mov      r1, r5                   @ 02073510 0510a0e1
    bl       sub_02073530             @ 02073514 050000eb
    cmp      r0, #0                   @ 02073518 000050e3
    ldrne    r1, [r5, #0xb8]          @ 0207351C b8109515
    strne    r1, [r0]                 @ 02073520 00108015
    mov      r0, r4                   @ 02073524 0400a0e1
    bl       os_restore_irq           @ 02073528 764ffeeb
    pop      {r4, r5, r6, pc}         @ 0207352C 7080bde8

@ ======================================================================
@ sub_02073530  [arm]  addr=0x02073530 size=0x4C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_02073530:
    .arm
    push     {r3, r4, r5, lr}         @ 02073530 38402de9
    mov      r5, r0                   @ 02073534 0050a0e1
    mov      r4, r1                   @ 02073538 0140a0e1
    bl       os_disable_irq           @ 0207353C 6c4ffeeb
    ldr      r1, [r5]                 @ 02073540 001095e5
    cmp      r1, #0                   @ 02073544 000051e3
    beq      loc_02073570             @ 02073548 0800000a
loc_0207354C:
    cmp      r1, r4                   @ 0207354C 040051e1
    bne      loc_02073560             @ 02073550 0200001a
    bl       os_restore_irq           @ 02073554 6b4ffeeb
    mov      r0, r5                   @ 02073558 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0207355C 3880bde8
loc_02073560:
    add      r5, r1, #0xb8            @ 02073560 b85081e2
    ldr      r1, [r1, #0xb8]          @ 02073564 b81091e5
    cmp      r1, #0                   @ 02073568 000051e3
    bne      loc_0207354C             @ 0207356C f6ffff1a
loc_02073570:
    bl       os_restore_irq           @ 02073570 644ffeeb
    mov      r0, #0                   @ 02073574 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02073578 3880bde8

@ ======================================================================
@ sub_0207357C  [arm]  addr=0x0207357C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207357C:
    .arm
    mov      r1, r0                   @ 0207357C 0010a0e1
    ldr      r0, [pc, #4]             @ 02073580 04009fe5
    ldr      ip, [pc, #4]             @ 02073584 04c09fe5 | func pointer
    bx       ip                       @ 02073588 1cff2fe1
    .word    0x02169908          @ 0207358C
    .word    0x020734F8          @ 02073590 | func pointer -> sub_020734F8

@ ======================================================================
@ sub_02073594  [arm]  addr=0x02073594 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020735B4, sub_02073530
@   - Called from 9 known site(s)
@ ======================================================================
sub_02073594:
    .arm
    push     {r3, lr}                 @ 02073594 08402de9
    mov      r1, r0                   @ 02073598 0010a0e1
    cmp      r1, #0                   @ 0207359C 000051e3
    ble      sub_020735B4             @ 020735A0 030000da
    ldr      r0, [pc, #0x18]          @ 020735A4 18009fe5
    bl       sub_02073530             @ 020735A8 e0ffffeb
    cmp      r0, #0                   @ 020735AC 000050e3
    bne      loc_020735BC             @ 020735B0 0100001a

@ ======================================================================
@ sub_020735B4  [arm]  addr=0x020735B4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020735B4:
    .arm
    mov      r0, #1                   @ 020735B4 0100a0e3
    pop      {r3, pc}                 @ 020735B8 0880bde8
loc_020735BC:
    mov      r0, #0                   @ 020735BC 0000a0e3
    pop      {r3, pc}                 @ 020735C0 0880bde8
    .word    0x02169904          @ 020735C4

@ ======================================================================
@ sub_020735C8  [arm]  addr=0x020735C8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073530
@   - Called from 2 known site(s)
@ ======================================================================
sub_020735C8:
    .arm
    push     {r3, lr}                 @ 020735C8 08402de9
    mov      r1, r0                   @ 020735CC 0010a0e1
    ldr      r0, [pc, #0x10]          @ 020735D0 10009fe5
    bl       sub_02073530             @ 020735D4 d5ffffeb
    cmp      r0, #0                   @ 020735D8 000050e3
    movne    r0, #1                   @ 020735DC 0100a013
    moveq    r0, #0                   @ 020735E0 0000a003
    pop      {r3, pc}                 @ 020735E4 0880bde8
    .word    0x02169908          @ 020735E8

@ ======================================================================
@ sub_020735EC  [arm]  addr=0x020735EC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020713AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020735EC:
    .arm
    push     {r3, lr}                 @ 020735EC 08402de9
    cmp      r1, #1                   @ 020735F0 010051e3
    bne      loc_02073604             @ 020735F4 0200001a
    ldr      r0, [pc, #0x10]          @ 020735F8 10009fe5 | ptr 0x02151820
    bl       sub_020713AC             @ 020735FC 6af7ffeb
    pop      {r3, pc}                 @ 02073600 0880bde8
loc_02073604:
    ldr      r0, [pc, #8]             @ 02073604 08009fe5 | ptr 0x02151808
    bl       sub_020713AC             @ 02073608 67f7ffeb
    pop      {r3, pc}                 @ 0207360C 0880bde8
    .word    0x02151820          @ 02073610
    .word    0x02151808          @ 02073614

@ ======================================================================
@ sub_02073618  [arm]  addr=0x02073618 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073618:
    .arm
    ldrh     r1, [r1, #2]             @ 02073618 b210d1e1
    ldr      ip, [pc, #0x1c]          @ 0207361C 1cc09fe5 | func pointer
    asr      r2, r1, #8               @ 02073620 4124a0e1
    lsl      r1, r1, #8               @ 02073624 0114a0e1
    and      r2, r2, #0xff            @ 02073628 ff2002e2
    and      r1, r1, #0xff00          @ 0207362C ff1c01e2
    orr      r1, r2, r1               @ 02073630 011082e1
    lsl      r1, r1, #0x10            @ 02073634 0118a0e1
    lsr      r1, r1, #0x10            @ 02073638 2118a0e1
    bx       ip                       @ 0207363C 1cff2fe1
    .word    0x02071778          @ 02073640 | func pointer -> sub_02071778

@ ======================================================================
@ sub_02073644  [arm]  addr=0x02073644 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020717E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073644:
    .arm
    push     {r4, lr}                 @ 02073644 10402de9
    ldrh     r2, [r1, #2]             @ 02073648 b220d1e1
    ldr      lr, [r1, #4]             @ 0207364C 04e091e5
    asr      r4, r2, #8               @ 02073650 4244a0e1
    lsl      r1, r2, #8               @ 02073654 0214a0e1
    lsr      r3, lr, #0x18            @ 02073658 2e3ca0e1
    lsr      r2, lr, #8               @ 0207365C 2e24a0e1
    lsl      ip, lr, #8               @ 02073660 0ec4a0e1
    lsl      lr, lr, #0x18            @ 02073664 0eeca0e1
    and      r4, r4, #0xff            @ 02073668 ff4004e2
    and      r1, r1, #0xff00          @ 0207366C ff1c01e2
    orr      r1, r4, r1               @ 02073670 011084e1
    lsl      r1, r1, #0x10            @ 02073674 0118a0e1
    and      r3, r3, #0xff            @ 02073678 ff3003e2
    and      r2, r2, #0xff00          @ 0207367C ff2c02e2
    and      ip, ip, #0xff0000        @ 02073680 ffc80ce2
    orr      r2, r3, r2               @ 02073684 022083e1
    and      r3, lr, #0xff000000      @ 02073688 ff340ee2
    orr      r2, ip, r2               @ 0207368C 02208ce1
    lsr      r1, r1, #0x10            @ 02073690 2118a0e1
    orr      r2, r3, r2               @ 02073694 022083e1
    bl       sub_020717E8             @ 02073698 52f8ffeb
    pop      {r4, pc}                 @ 0207369C 1080bde8

@ ======================================================================
@ sub_020736A0  [arm]  addr=0x020736A0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071A04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020736A0:
    .arm
    push     {r3, lr}                 @ 020736A0 08402de9
    sub      sp, sp, #8               @ 020736A4 08d04de2
    mov      ip, #0                   @ 020736A8 00c0a0e3
    str      ip, [sp]                 @ 020736AC 00c08de5
    str      r3, [sp, #4]             @ 020736B0 04308de5
    mov      r3, ip                   @ 020736B4 0c30a0e1
    bl       sub_02071A04             @ 020736B8 d1f8ffeb
    add      sp, sp, #8               @ 020736BC 08d08de2
    pop      {r3, pc}                 @ 020736C0 0880bde8

@ ======================================================================
@ sub_020736C4  [arm]  addr=0x020736C4 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02071A04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020736C4:
    .arm
    push     {r3, lr}                 @ 020736C4 08402de9
    sub      sp, sp, #0x10            @ 020736C8 10d04de2
    add      ip, sp, #0xc             @ 020736CC 0cc08de2
    str      ip, [sp]                 @ 020736D0 00c08de5
    str      r3, [sp, #4]             @ 020736D4 04308de5
    add      r3, sp, #8               @ 020736D8 08308de2
    bl       sub_02071A04             @ 020736DC c8f8ffeb
    cmp      r0, #0                   @ 020736E0 000050e3
    addlt    sp, sp, #0x10            @ 020736E4 10d08db2
    poplt    {r3, pc}                 @ 020736E8 0880bdb8
    ldr      r1, [sp, #0x18]          @ 020736EC 18109de5
    cmp      r1, #0                   @ 020736F0 000051e3
    addeq    sp, sp, #0x10            @ 020736F4 10d08d02
    popeq    {r3, pc}                 @ 020736F8 0880bd08
    ldrh     r2, [sp, #8]             @ 020736FC b820dde1
    asr      r3, r2, #8               @ 02073700 4234a0e1
    lsl      r2, r2, #8               @ 02073704 0224a0e1
    and      r3, r3, #0xff            @ 02073708 ff3003e2
    and      r2, r2, #0xff00          @ 0207370C ff2c02e2
    orr      r2, r3, r2               @ 02073710 022083e1
    strh     r2, [r1, #2]             @ 02073714 b220c1e1
    ldr      lr, [sp, #0xc]           @ 02073718 0ce09de5
    lsr      r3, lr, #0x18            @ 0207371C 2e3ca0e1
    lsr      r2, lr, #8               @ 02073720 2e24a0e1
    lsl      ip, lr, #8               @ 02073724 0ec4a0e1
    lsl      lr, lr, #0x18            @ 02073728 0eeca0e1
    and      r3, r3, #0xff            @ 0207372C ff3003e2
    and      r2, r2, #0xff00          @ 02073730 ff2c02e2
    and      ip, ip, #0xff0000        @ 02073734 ffc80ce2
    orr      r2, r3, r2               @ 02073738 022083e1
    and      r3, lr, #0xff000000      @ 0207373C ff340ee2
    orr      r2, ip, r2               @ 02073740 02208ce1
    orr      r2, r3, r2               @ 02073744 022083e1
    str      r2, [r1, #4]             @ 02073748 042081e5
    add      sp, sp, #0x10            @ 0207374C 10d08de2
    pop      {r3, pc}                 @ 02073750 0880bde8

@ ======================================================================
@ sub_02073754  [arm]  addr=0x02073754 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207226C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073754:
    .arm
    push     {r3, lr}                 @ 02073754 08402de9
    sub      sp, sp, #8               @ 02073758 08d04de2
    mov      ip, #0                   @ 0207375C 00c0a0e3
    str      ip, [sp]                 @ 02073760 00c08de5
    str      r3, [sp, #4]             @ 02073764 04308de5
    mov      r3, ip                   @ 02073768 0c30a0e1
    bl       sub_0207226C             @ 0207376C befaffeb
    add      sp, sp, #8               @ 02073770 08d08de2
    pop      {r3, pc}                 @ 02073774 0880bde8

@ ======================================================================
@ sub_02073778  [arm]  addr=0x02073778 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207226C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073778:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02073778 f8402de9
    sub      sp, sp, #8               @ 0207377C 08d04de2
    ldr      r5, [sp, #0x20]          @ 02073780 20509de5
    cmp      r5, #0                   @ 02073784 000055e3
    moveq    r5, #0                   @ 02073788 0050a003
    moveq    r4, r5                   @ 0207378C 0540a001
    beq      loc_020737E4             @ 02073790 1300000a
    ldrh     r4, [r5, #2]             @ 02073794 b240d5e1
    ldr      r6, [r5, #4]             @ 02073798 046095e5
    asr      r7, r4, #8               @ 0207379C 4474a0e1
    lsl      ip, r4, #8               @ 020737A0 04c4a0e1
    lsr      r4, r6, #0x18            @ 020737A4 264ca0e1
    lsr      lr, r6, #8               @ 020737A8 26e4a0e1
    lsl      r5, r6, #8               @ 020737AC 0654a0e1
    lsl      r6, r6, #0x18            @ 020737B0 066ca0e1
    and      r7, r7, #0xff            @ 020737B4 ff7007e2
    and      ip, ip, #0xff00          @ 020737B8 ffcc0ce2
    orr      r7, r7, ip               @ 020737BC 0c7087e1
    and      r4, r4, #0xff            @ 020737C0 ff4004e2
    and      lr, lr, #0xff00          @ 020737C4 ffec0ee2
    and      r5, r5, #0xff0000        @ 020737C8 ff5805e2
    orr      r4, r4, lr               @ 020737CC 0e4084e1
    lsl      ip, r7, #0x10            @ 020737D0 07c8a0e1
    orr      r4, r5, r4               @ 020737D4 044085e1
    and      r6, r6, #0xff000000      @ 020737D8 ff6406e2
    lsr      r5, ip, #0x10            @ 020737DC 2c58a0e1
    orr      r4, r6, r4               @ 020737E0 044086e1
loc_020737E4:
    str      r4, [sp]                 @ 020737E4 00408de5
    str      r3, [sp, #4]             @ 020737E8 04308de5
    mov      r3, r5                   @ 020737EC 0530a0e1
    bl       sub_0207226C             @ 020737F0 9dfaffeb
    add      sp, sp, #8               @ 020737F4 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020737F8 f880bde8

@ ======================================================================
@ thunk_020737FC  [arm]  addr=0x020737FC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020737FC:
    .arm
    ldr      ip, [pc]                 @ 020737FC 00c09fe5 | func pointer
    bx       ip                       @ 02073800 1cff2fe1
    .word    0x02072900          @ 02073804 | func pointer -> sub_02072900

@ ======================================================================
@ thunk_02073808  [arm]  addr=0x02073808 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02073808:
    .arm
    ldr      ip, [pc]                 @ 02073808 00c09fe5 | func pointer
    bx       ip                       @ 0207380C 1cff2fe1
    .word    0x02072A10          @ 02073810 | func pointer -> sub_02072A10

@ ======================================================================
@ sub_02073814  [arm]  addr=0x02073814 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02072F94, mi_cpu_fill8, sub_0201AC70
@   - Called from 7 known site(s)
@ ======================================================================
sub_02073814:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02073814 f0412de9
    mov      r8, r0                   @ 02073818 0080a0e1
    bl       sub_02072F94             @ 0207381C dcfdffeb
    movs     r5, r0                   @ 02073820 0050b0e1
    moveq    r0, #0                   @ 02073824 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02073828 f081bd08
    ldr      r7, [pc, #0x8c]          @ 0207382C 8c709fe5
    ldr      r6, [pc, #0x8c]          @ 02073830 8c609fe5
    mov      r4, #0                   @ 02073834 0040a0e3
    mov      r0, r7                   @ 02073838 0700a0e1
    mov      r1, r4                   @ 0207383C 0410a0e1
    mov      r2, r6                   @ 02073840 0620a0e1
    bl       mi_cpu_fill8             @ 02073844 cf51feeb
    mov      r0, r7                   @ 02073848 0700a0e1
    mov      r1, r8                   @ 0207384C 0810a0e1
    mov      r2, r6                   @ 02073850 0620a0e1
    bl       sub_0201AC70             @ 02073854 059dfeeb
    ldr      r1, [pc, #0x68]          @ 02073858 68109fe5
    lsr      r2, r5, #0x18            @ 0207385C 252ca0e1
    str      r7, [r1, #0x20]          @ 02073860 207081e5
    lsr      r0, r5, #8               @ 02073864 2504a0e1
    lsl      r3, r5, #8               @ 02073868 0534a0e1
    lsl      r5, r5, #0x18            @ 0207386C 055ca0e1
    str      r4, [r1, #0x24]          @ 02073870 244081e5
    mov      ip, #2                   @ 02073874 02c0a0e3
    strh     ip, [r1, #0x28]          @ 02073878 b8c2c1e1
    mov      ip, #4                   @ 0207387C 04c0a0e3
    ldr      lr, [pc, #0x44]          @ 02073880 44e09fe5
    strh     ip, [r1, #0x2a]          @ 02073884 bac2c1e1
    and      r2, r2, #0xff            @ 02073888 ff2002e2
    and      r0, r0, #0xff00          @ 0207388C ff0c00e2
    ldr      ip, [pc, #0x38]          @ 02073890 38c09fe5
    str      lr, [r1, #0x2c]          @ 02073894 2ce081e5
    str      ip, [r1, #0x18]          @ 02073898 18c081e5
    and      r3, r3, #0xff0000        @ 0207389C ff3803e2
    orr      r0, r2, r0               @ 020738A0 000082e1
    and      r2, r5, #0xff000000      @ 020738A4 ff2405e2
    orr      r0, r3, r0               @ 020738A8 000083e1
    str      r4, [r1, #0x1c]          @ 020738AC 1c4081e5
    orr      r2, r2, r0               @ 020738B0 002082e1
    ldr      r0, [pc, #0x18]          @ 020738B4 18009fe5
    str      r2, [r1]                 @ 020738B8 002081e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020738BC f081bde8
    .word    0x02169994          @ 020738C0
    .word    0x00000101          @ 020738C4
    .word    0x0216990C          @ 020738C8
    .word    0x02169924          @ 020738CC
    .word    0x0216990C          @ 020738D0
    .word    0x0216992C          @ 020738D4

@ ======================================================================
@ sub_020738D8  [arm]  addr=0x020738D8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207310C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020738D8:
    .arm
    push     {r4, r5, r6, lr}         @ 020738D8 70402de9
    movs     r5, r0                   @ 020738DC 0050b0e1
    mov      r4, r1                   @ 020738E0 0140a0e1
    mvneq    r0, #0x26                @ 020738E4 2600e003
    popeq    {r4, r5, r6, pc}         @ 020738E8 7080bd08
    bl       sub_0207310C             @ 020738EC 06feffeb
    cmp      r5, #0                   @ 020738F0 000055e3
    ldrhne   r1, [r5, #0xb0]          @ 020738F4 b01bd511
    lsr      r3, r0, #0x18            @ 020738F8 203ca0e1
    lsr      r2, r0, #8               @ 020738FC 2024a0e1
    moveq    r1, #0                   @ 02073900 0010a003
    lsl      r1, r1, #0x10            @ 02073904 0118a0e1
    lsl      ip, r0, #8               @ 02073908 00c4a0e1
    lsr      r1, r1, #0x10            @ 0207390C 2118a0e1
    cmp      r0, #0                   @ 02073910 000050e3
    moveq    r1, #0                   @ 02073914 0010a003
    lsl      r1, r1, #0x10            @ 02073918 0118a0e1
    lsr      r1, r1, #0x10            @ 0207391C 2118a0e1
    asr      r6, r1, #8               @ 02073920 4164a0e1
    lsl      r5, r1, #8               @ 02073924 0154a0e1
    lsl      lr, r0, #0x18            @ 02073928 00eca0e1
    mov      r1, #8                   @ 0207392C 0810a0e3
    mov      r0, #2                   @ 02073930 0200a0e3
    strb     r0, [r4, #1]             @ 02073934 0100c4e5
    and      r3, r3, #0xff            @ 02073938 ff3003e2
    and      r2, r2, #0xff00          @ 0207393C ff2c02e2
    orr      r2, r3, r2               @ 02073940 022083e1
    and      ip, ip, #0xff0000        @ 02073944 ffc80ce2
    and      r6, r6, #0xff            @ 02073948 ff6006e2
    and      r3, r5, #0xff00          @ 0207394C ff3c05e2
    orr      r5, r6, r3               @ 02073950 035086e1
    and      r3, lr, #0xff000000      @ 02073954 ff340ee2
    orr      r2, ip, r2               @ 02073958 02208ce1
    orr      r2, r3, r2               @ 0207395C 022083e1
    strb     r1, [r4]                 @ 02073960 0010c4e5
    strh     r5, [r4, #2]             @ 02073964 b250c4e1
    str      r2, [r4, #4]             @ 02073968 042084e5
    mov      r0, #0                   @ 0207396C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02073970 7080bde8

@ ======================================================================
@ sub_02073974  [arm]  addr=0x02073974 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207310C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02073974:
    .arm
    push     {r3, lr}                 @ 02073974 08402de9
    bl       sub_0207310C             @ 02073978 e3fdffeb
    lsr      r2, r0, #0x18            @ 0207397C 202ca0e1
    lsr      r1, r0, #8               @ 02073980 2014a0e1
    lsl      r3, r0, #8               @ 02073984 0034a0e1
    lsl      ip, r0, #0x18            @ 02073988 00cca0e1
    and      r2, r2, #0xff            @ 0207398C ff2002e2
    and      r0, r1, #0xff00          @ 02073990 ff0c01e2
    and      r1, r3, #0xff0000        @ 02073994 ff1803e2
    orr      r0, r2, r0               @ 02073998 000082e1
    and      r2, ip, #0xff000000      @ 0207399C ff240ce2
    orr      r0, r1, r0               @ 020739A0 000081e1
    orr      r0, r2, r0               @ 020739A4 000082e1
    pop      {r3, pc}                 @ 020739A8 0880bde8

@ ======================================================================
@ sub_020739AC  [arm]  addr=0x020739AC size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020730A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020739AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020739AC 38402de9
    ldr      ip, [r1]                 @ 020739B0 00c091e5
    ldr      r0, [r0]                 @ 020739B4 000090e5
    lsr      r2, ip, #0x18            @ 020739B8 2c2ca0e1
    lsr      r4, r0, #0x18            @ 020739BC 204ca0e1
    lsr      lr, r0, #8               @ 020739C0 20e4a0e1
    lsr      r1, ip, #8               @ 020739C4 2c14a0e1
    lsl      r5, r0, #8               @ 020739C8 0054a0e1
    lsl      r3, ip, #8               @ 020739CC 0c34a0e1
    lsl      r0, r0, #0x18            @ 020739D0 000ca0e1
    lsl      ip, ip, #0x18            @ 020739D4 0ccca0e1
    and      r4, r4, #0xff            @ 020739D8 ff4004e2
    and      lr, lr, #0xff00          @ 020739DC ffec0ee2
    and      r2, r2, #0xff            @ 020739E0 ff2002e2
    and      r1, r1, #0xff00          @ 020739E4 ff1c01e2
    and      r5, r5, #0xff0000        @ 020739E8 ff5805e2
    orr      r4, r4, lr               @ 020739EC 0e4084e1
    and      r3, r3, #0xff0000        @ 020739F0 ff3803e2
    orr      r1, r2, r1               @ 020739F4 011082e1
    and      lr, r0, #0xff000000      @ 020739F8 ffe400e2
    orr      r0, r5, r4               @ 020739FC 040085e1
    and      r2, ip, #0xff000000      @ 02073A00 ff240ce2
    orr      r1, r3, r1               @ 02073A04 011083e1
    orr      r0, lr, r0               @ 02073A08 00008ee1
    orr      r1, r2, r1               @ 02073A0C 011082e1
    bl       sub_020730A4             @ 02073A10 a3fdffeb
    pop      {r3, r4, r5, pc}         @ 02073A14 3880bde8

@ ======================================================================
@ sub_02073A18  [arm]  addr=0x02073A18 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073A18:
    .arm
    cmp      r0, #0                   @ 02073A18 000050e3
    mvneq    r0, #0                   @ 02073A1C 0000e003
    bxeq     lr                       @ 02073A20 1eff2f01
    cmp      r1, #3                   @ 02073A24 030051e3
    beq      loc_02073A38             @ 02073A28 0200000a
    cmp      r1, #4                   @ 02073A2C 040051e3
    beq      loc_02073A4C             @ 02073A30 0500000a
    b        loc_02073A60             @ 02073A34 090000ea
loc_02073A38:
    ldrsb    r0, [r0, #0xae]          @ 02073A38 de0ad0e1
    cmp      r0, #1                   @ 02073A3C 010050e3
    moveq    r0, #0                   @ 02073A40 0000a003
    movne    r0, #4                   @ 02073A44 0400a013
    bx       lr                       @ 02073A48 1eff2fe1
loc_02073A4C:
    tst      r2, #4                   @ 02073A4C 040012e3
    movne    r1, #0                   @ 02073A50 0010a013
    strbne   r1, [r0, #0xae]          @ 02073A54 ae10c015
    moveq    r1, #1                   @ 02073A58 0110a003
    strbeq   r1, [r0, #0xae]          @ 02073A5C ae10c005
loc_02073A60:
    mov      r0, #0                   @ 02073A60 0000a0e3
    bx       lr                       @ 02073A64 1eff2fe1

@ ======================================================================
@ sub_02073A68  [arm]  addr=0x02073A68 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02073A68:
    .arm
    push     {r4, lr}                 @ 02073A68 10402de9
    ldr      r1, [pc, #0x1c]          @ 02073A6C 1c109fe5
    add      r4, r0, #4               @ 02073A70 044080e2
    ldr      r2, [r1, #0xc]           @ 02073A74 0c2091e5
    mov      r1, r4                   @ 02073A78 0410a0e1
    mov      r0, #0                   @ 02073A7C 0000a0e3
    blx      r2                       @ 02073A80 32ff2fe1
    cmp      r0, #0                   @ 02073A84 000050e3
    strne    r4, [r0], #4             @ 02073A88 04408014
    pop      {r4, pc}                 @ 02073A8C 1080bde8
    .word    0x0216990C          @ 02073A90

@ ======================================================================
@ sub_02073A94  [arm]  addr=0x02073A94 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02073A94:
    .arm
    push     {r3, lr}                 @ 02073A94 08402de9
    cmp      r0, #0                   @ 02073A98 000050e3
    popeq    {r3, pc}                 @ 02073A9C 0880bd08
    ldr      r1, [pc, #0x14]          @ 02073AA0 14109fe5
    ldr      r2, [r0, #-4]            @ 02073AA4 042010e5
    ldr      r3, [r1, #4]             @ 02073AA8 043091e5
    sub      r1, r0, #4               @ 02073AAC 041040e2
    mov      r0, #0                   @ 02073AB0 0000a0e3
    blx      r3                       @ 02073AB4 33ff2fe1
    pop      {r3, pc}                 @ 02073AB8 0880bde8
    .word    0x0216990C          @ 02073ABC

@ ======================================================================
@ sub_02073AC0  [arm]  addr=0x02073AC0 size=0x194  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02070DC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073AC0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02073AC0 f04f2de9
    sub      sp, sp, #0xc             @ 02073AC4 0cd04de2
    ldr      r1, [r0, #0xc]           @ 02073AC8 0c1090e5
    ldr      r5, [r0, #0x14]          @ 02073ACC 145090e5
    cmp      r1, #1                   @ 02073AD0 010051e3
    ldr      r1, [r0, #0x10]          @ 02073AD4 101090e5
    ldr      ip, [r0, #0x18]          @ 02073AD8 18c090e5
    lsr      r7, r1, #0x18            @ 02073ADC 217ca0e1
    lsr      r6, r1, #8               @ 02073AE0 2164a0e1
    lsl      r8, r1, #8               @ 02073AE4 0184a0e1
    mov      sl, #1                   @ 02073AE8 01a0a0e3
    lsl      sb, r1, #0x18            @ 02073AEC 019ca0e1
    lsr      r1, ip, #0x18            @ 02073AF0 2c1ca0e1
    str      r1, [sp]                 @ 02073AF4 00108de5
    lsl      r4, r5, #8               @ 02073AF8 0544a0e1
    and      r7, r7, #0xff            @ 02073AFC ff7007e2
    and      r6, r6, #0xff00          @ 02073B00 ff6c06e2
    orr      r7, r7, r6               @ 02073B04 067087e1
    lsr      r6, ip, #8               @ 02073B08 2c64a0e1
    and      r8, r8, #0xff0000        @ 02073B0C ff8808e2
    str      r6, [sp, #4]             @ 02073B10 04608de5
    ldr      r3, [r0, #0x1c]          @ 02073B14 1c3090e5
    orr      r7, r8, r7               @ 02073B18 077088e1
    and      r1, sb, #0xff000000      @ 02073B1C ff1409e2
    lsr      lr, r5, #0x18            @ 02073B20 25eca0e1
    orr      r1, r1, r7               @ 02073B24 071081e1
    lsl      r7, r5, #0x18            @ 02073B28 057ca0e1
    lsr      fp, r5, #8               @ 02073B2C 25b4a0e1
    lsr      r8, r3, #0x18            @ 02073B30 238ca0e1
    str      r8, [sp, #8]             @ 02073B34 08808de5
    ldr      r6, [pc, #0x104]         @ 02073B38 04619fe5
    movne    sl, #0                   @ 02073B3C 00a0a013
    str      sl, [r6, #0x50]          @ 02073B40 50a086e5
    str      r1, [r6, #0x54]          @ 02073B44 541086e5
    lsl      r5, ip, #8               @ 02073B48 0c54a0e1
    lsl      sl, ip, #0x18            @ 02073B4C 0caca0e1
    and      r8, fp, #0xff00          @ 02073B50 ff8c0be2
    and      fp, sl, #0xff000000      @ 02073B54 ffb40ae2
    and      sl, r5, #0xff0000        @ 02073B58 ffa805e2
    ldr      r5, [sp]                 @ 02073B5C 00509de5
    ldr      ip, [sp, #4]             @ 02073B60 04c09de5
    and      sb, lr, #0xff            @ 02073B64 ff900ee2
    orr      r8, sb, r8               @ 02073B68 088089e1
    and      r4, r4, #0xff0000        @ 02073B6C ff4804e2
    and      r5, r5, #0xff            @ 02073B70 ff5005e2
    and      ip, ip, #0xff00          @ 02073B74 ffcc0ce2
    orr      r5, r5, ip               @ 02073B78 0c5085e1
    orr      r5, sl, r5               @ 02073B7C 05508ae1
    ldr      r2, [r0, #0x20]          @ 02073B80 202090e5
    orr      r4, r4, r8               @ 02073B84 084084e1
    and      r7, r7, #0xff000000      @ 02073B88 ff7407e2
    orr      r7, r7, r4               @ 02073B8C 047087e1
    lsr      r8, r2, #0x18            @ 02073B90 228ca0e1
    lsr      r4, r2, #8               @ 02073B94 2244a0e1
    str      r7, [r6, #0x58]          @ 02073B98 587086e5
    orr      r5, fp, r5               @ 02073B9C 05508be1
    ldr      sl, [sp, #8]             @ 02073BA0 08a09de5
    lsr      r1, r3, #8               @ 02073BA4 2314a0e1
    and      fp, sl, #0xff            @ 02073BA8 ffb00ae2
    lsl      sb, r3, #8               @ 02073BAC 0394a0e1
    and      sl, r1, #0xff00          @ 02073BB0 ffac01e2
    lsl      r7, r3, #0x18            @ 02073BB4 037ca0e1
    lsl      r3, r2, #8               @ 02073BB8 0234a0e1
    and      r1, sb, #0xff0000        @ 02073BBC ff1809e2
    orr      sb, fp, sl               @ 02073BC0 0a908be1
    lsl      r2, r2, #0x18            @ 02073BC4 022ca0e1
    and      sl, r7, #0xff000000      @ 02073BC8 ffa407e2
    and      r8, r8, #0xff            @ 02073BCC ff8008e2
    and      r4, r4, #0xff00          @ 02073BD0 ff4c04e2
    orr      r7, r1, sb               @ 02073BD4 097081e1
    orr      r1, r8, r4               @ 02073BD8 041088e1
    and      r3, r3, #0xff0000        @ 02073BDC ff3803e2
    str      r5, [r6, #0x5c]          @ 02073BE0 5c5086e5
    orr      r4, sl, r7               @ 02073BE4 07408ae1
    and      r2, r2, #0xff000000      @ 02073BE8 ff2402e2
    orr      r1, r3, r1               @ 02073BEC 011083e1
    orr      r1, r2, r1               @ 02073BF0 011082e1
    str      r4, [r6, #0x60]          @ 02073BF4 604086e5
    str      r1, [r6, #0x64]          @ 02073BF8 641086e5
    ldr      r2, [pc, #0x44]          @ 02073BFC 44209fe5 | func pointer
    ldr      r1, [pc, #0x44]          @ 02073C00 44109fe5 | func pointer
    str      r2, [r6, #0x68]          @ 02073C04 682086e5
    str      r1, [r6, #0x6c]          @ 02073C08 6c1086e5
    ldr      r2, [r0, #4]             @ 02073C0C 042090e5
    ldr      r1, [r0, #8]             @ 02073C10 081090e5
    str      r2, [r6, #0xc]           @ 02073C14 0c2086e5
    str      r1, [r6, #4]             @ 02073C18 041086e5
    mov      r1, #0x40                @ 02073C1C 4010a0e3
    str      r1, [r6, #0x70]          @ 02073C20 701086e5
    ldr      r2, [r0, #0x2c]          @ 02073C24 2c2090e5
    ldr      r1, [r0, #0x30]          @ 02073C28 301090e5
    str      r2, [r6, #0x80]          @ 02073C2C 802086e5
    ldr      r0, [pc, #0x18]          @ 02073C30 18009fe5
    str      r1, [r6, #0x84]          @ 02073C34 841086e5
    bl       sub_02070DC8             @ 02073C38 62f4ffeb
    add      sp, sp, #0xc             @ 02073C3C 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02073C40 f08fbde8
    .word    0x0216990C          @ 02073C44
    .word    0x02073A68          @ 02073C48 | func pointer -> sub_02073A68
    .word    0x02073A94          @ 02073C4C | func pointer -> sub_02073A94
    .word    0x0216995C          @ 02073C50

@ ======================================================================
@ thunk_02073C54  [arm]  addr=0x02073C54 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02073C54:
    .arm
    ldr      ip, [pc]                 @ 02073C54 00c09fe5 | func pointer
    bx       ip                       @ 02073C58 1cff2fe1
    .word    0x02072DB4          @ 02073C5C | func pointer -> sub_02072DB4

@ ======================================================================
@ sub_02073C60  [arm]  addr=0x02073C60 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 14 known site(s)
@ ======================================================================
sub_02073C60:
    .arm
    push     {r0, r1, r2, r3}         @ 02073C60 0f002de9

@ ======================================================================
@ format_02073C64  [arm]  addr=0x02073C64 size=0x30  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_02073CEC
@   - Called from 0 known site(s)
@ ======================================================================
format_02073C64:
    .arm
    push     {r4, lr}                 @ 02073C64 10402de9
    ldr      r4, [pc, #0x20]          @ 02073C68 20409fe5
    add      r1, sp, #8               @ 02073C6C 08108de2
    mov      r2, r4                   @ 02073C70 0420a0e1
    mov      r0, #2                   @ 02073C74 0200a0e3
    mov      r3, #0x10                @ 02073C78 1030a0e3
    bl       format_02073CEC          @ 02073C7C 1a0000eb
    mov      r0, r4                   @ 02073C80 0400a0e1
    pop      {r4, lr}                 @ 02073C84 1040bde8
    add      sp, sp, #0x10            @ 02073C88 10d08de2
    bx       lr                       @ 02073C8C 1eff2fe1
    .word    0x0216993C          @ 02073C90

@ ======================================================================
@ format_02073C94  [arm]  addr=0x02073C94 size=0x58  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0207305C
@   - Called from 1 known site(s)
@ ======================================================================
format_02073C94:
    .arm
    push     {r4, lr}                 @ 02073C94 10402de9
    mov      r4, r1                   @ 02073C98 0140a0e1
    bl       sub_0207305C             @ 02073C9C eefcffeb
    cmp      r0, #0                   @ 02073CA0 000050e3
    moveq    r0, #0                   @ 02073CA4 0000a003
    popeq    {r4, pc}                 @ 02073CA8 1080bd08
    cmp      r4, #0                   @ 02073CAC 000054e3
    beq      loc_02073CE4             @ 02073CB0 0b00000a
    lsr      r2, r0, #0x18            @ 02073CB4 202ca0e1
    lsr      r1, r0, #8               @ 02073CB8 2014a0e1
    lsl      r3, r0, #8               @ 02073CBC 0034a0e1
    lsl      ip, r0, #0x18            @ 02073CC0 00cca0e1
    and      r2, r2, #0xff            @ 02073CC4 ff2002e2
    and      r0, r1, #0xff00          @ 02073CC8 ff0c01e2
    and      r1, r3, #0xff0000        @ 02073CCC ff1803e2
    orr      r0, r2, r0               @ 02073CD0 000082e1
    and      r2, ip, #0xff000000      @ 02073CD4 ff240ce2
    orr      r0, r1, r0               @ 02073CD8 000081e1
    orr      r0, r2, r0               @ 02073CDC 000082e1
    str      r0, [r4]                 @ 02073CE0 000084e5
loc_02073CE4:
    mov      r0, #1                   @ 02073CE4 0100a0e3
    pop      {r4, pc}                 @ 02073CE8 1080bde8

@ ======================================================================
@ format_02073CEC  [arm]  addr=0x02073CEC size=0x84  category=format
@   - References strings: "%d.%d.%d.%d"
@   - Calls: mi_cpu_copy8, sub_02073D70, sub_02004F8C
@   - Called from 1 known site(s)
@ ======================================================================
format_02073CEC:
    .arm
    push     {r3, r4, lr}             @ 02073CEC 18402de9
    sub      sp, sp, #0x14            @ 02073CF0 14d04de2
    cmp      r0, #2                   @ 02073CF4 020050e3
    mov      r4, r2                   @ 02073CF8 0240a0e1
    addne    sp, sp, #0x14            @ 02073CFC 14d08d12
    movne    r0, #0                   @ 02073D00 0000a013
    popne    {r3, r4, pc}             @ 02073D04 1880bd18
    cmp      r3, #0x10                @ 02073D08 100053e3
    addlo    sp, sp, #0x14            @ 02073D0C 14d08d32
    movlo    r0, #0                   @ 02073D10 0000a033
    poplo    {r3, r4, pc}             @ 02073D14 1880bd38
    mov      r0, r1                   @ 02073D18 0100a0e1
    add      r1, sp, #0x10            @ 02073D1C 10108de2
    mov      r2, #4                   @ 02073D20 0420a0e3
    bl       mi_cpu_copy8             @ 02073D24 f550feeb
    ldr      r0, [sp, #0x10]          @ 02073D28 10009de5
    add      r1, sp, #0xc             @ 02073D2C 0c108de2
    bl       sub_02073D70             @ 02073D30 0e0000eb
    ldrb     r1, [sp, #0xe]           @ 02073D34 0e10dde5
    ldr      r2, [pc, #0x2c]          @ 02073D38 2c209fe5 | string "%d.%d.%d.%d"
    mov      r0, r4                   @ 02073D3C 0400a0e1
    str      r1, [sp]                 @ 02073D40 00108de5
    ldrb     r3, [sp, #0xd]           @ 02073D44 0d30dde5
    mov      r1, #0x10                @ 02073D48 1010a0e3
    str      r3, [sp, #4]             @ 02073D4C 04308de5
    ldrb     r3, [sp, #0xc]           @ 02073D50 0c30dde5
    str      r3, [sp, #8]             @ 02073D54 08308de5
    ldrb     r3, [sp, #0xf]           @ 02073D58 0f30dde5
    bl       sub_02004F8C             @ 02073D5C 8a44feeb
    mov      r0, r4                   @ 02073D60 0400a0e1
    add      sp, sp, #0x14            @ 02073D64 14d08de2
    pop      {r3, r4, pc}             @ 02073D68 1880bde8
    .word    0x02151850          @ 02073D6C | ptr to string "%d.%d.%d.%d"

@ ======================================================================
@ sub_02073D70  [arm]  addr=0x02073D70 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02073D70:
    .arm
    lsr      ip, r0, #0x18            @ 02073D70 20cca0e1
    lsr      r3, r0, #0x10            @ 02073D74 2038a0e1
    lsr      r2, r0, #8               @ 02073D78 2024a0e1
    strb     ip, [r1]                 @ 02073D7C 00c0c1e5
    strb     r3, [r1, #1]             @ 02073D80 0130c1e5
    strb     r2, [r1, #2]             @ 02073D84 0220c1e5
    strb     r0, [r1, #3]             @ 02073D88 0300c1e5
    bx       lr                       @ 02073D8C 1eff2fe1

@ ======================================================================
@ sub_02073D90  [arm]  addr=0x02073D90 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073E04
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073D90:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02073D90 f84f2de9
    movs     sl, r1                   @ 02073D94 01a0b0e1
    mov      sb, r2                   @ 02073D98 0290a0e1
    mov      r8, r3                   @ 02073D9C 0380a0e1
    str      r0, [sp]                 @ 02073DA0 00008de5
    cmpne    r0, #0                   @ 02073DA4 00005013
    moveq    r0, #0                   @ 02073DA8 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02073DAC f88fbd08
    mvn      r0, #0                   @ 02073DB0 0000e0e3
    cmp      r8, r0                   @ 02073DB4 000058e1
    cmpeq    sb, r0                   @ 02073DB8 00005901
    movne    fp, #1                   @ 02073DBC 01b0a013
    moveq    fp, #0                   @ 02073DC0 00b0a003
loc_02073DC4:
    mov      r6, #0                   @ 02073DC4 0060a0e3
    ldr      r4, [sp]                 @ 02073DC8 00409de5
    mov      r5, r6                   @ 02073DCC 0650a0e1
    cmp      sl, #0                   @ 02073DD0 00005ae3
    bls      sub_02073E04             @ 02073DD4 0a00009a

@ ======================================================================
@ sub_02073DD8  [arm]  addr=0x02073DD8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02073174, sub_02073DD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073DD8:
    .arm
    ldrsh    r1, [r4, #4]             @ 02073DD8 f410d4e1
    ldr      r0, [r4]                 @ 02073DDC 000094e5
    orr      r7, r1, #0xe0            @ 02073DE0 e07081e3
    bl       sub_02073174             @ 02073DE4 e2fcffeb
    ands     r0, r7, r0               @ 02073DE8 000017e0
    strh     r0, [r4, #6]             @ 02073DEC b600c4e1
    add      r5, r5, #1               @ 02073DF0 015085e2
    addne    r6, r6, #1               @ 02073DF4 01608612
    cmp      r5, sl                   @ 02073DF8 0a0055e1
    add      r4, r4, #8               @ 02073DFC 084084e2
    blo      sub_02073DD8             @ 02073E00 f4ffff3a

@ ======================================================================
@ sub_02073E04  [arm]  addr=0x02073E04 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005934
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073E04:
    .arm
    cmp      r6, #0                   @ 02073E04 000056e3
    bgt      loc_02073E38             @ 02073E08 0a0000ca
    cmp      fp, #0                   @ 02073E0C 00005be3
    beq      loc_02073E20             @ 02073E10 0200000a
    rsbs     r0, sb, #0               @ 02073E14 000079e2
    rscs     r0, r8, #0               @ 02073E18 0000f8e2
    bge      loc_02073E38             @ 02073E1C 050000aa
loc_02073E20:
    mov      r0, #1                   @ 02073E20 0100a0e3
    bl       sub_02005934             @ 02073E24 c246feeb
    ldr      r0, [pc, #0x10]          @ 02073E28 10009fe5
    subs     sb, sb, r0               @ 02073E2C 009059e0
    sbc      r8, r8, #0               @ 02073E30 0080c8e2
    b        loc_02073DC4             @ 02073E34 e2ffffea
loc_02073E38:
    mov      r0, r6                   @ 02073E38 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02073E3C f88fbde8
    .word    0x0000020B          @ 02073E40

@ ======================================================================
@ sub_02073E44  [arm]  addr=0x02073E44 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073E44:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02073E44 f0472de9
    mov      r8, r0                   @ 02073E48 0080a0e1
    bl       os_disable_irq           @ 02073E4C 284dfeeb
    mov      r5, #0                   @ 02073E50 0050a0e3
    ldr      r4, [pc, #0x7c]          @ 02073E54 7c409fe5
    mov      r7, r0                   @ 02073E58 0070a0e1
    strb     r5, [r8, #0x30]          @ 02073E5C 3050c8e5
    mov      sl, #0x20                @ 02073E60 20a0a0e3
    mov      sb, #0x5c                @ 02073E64 5c90a0e3

@ ======================================================================
@ sub_02073E68  [arm]  addr=0x02073E68 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201C66C, mi_cpu_copy8, sub_02073E68, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073E68:
    .arm
    mla      r6, r5, sb, r4           @ 02073E68 954926e0
    ldrb     r0, [r6, #0x5a]          @ 02073E6C 5a00d6e5
    cmp      r0, #0                   @ 02073E70 000050e3
    beq      loc_02073EC0             @ 02073E74 1100000a
    ldr      r0, [r6, #0x54]          @ 02073E78 540096e5
    cmp      r0, #0                   @ 02073E7C 000050e3
    ldrheq   r0, [r6, #0x58]          @ 02073E80 b805d601
    cmpeq    r0, #0                   @ 02073E84 00005003
    bne      loc_02073EC0             @ 02073E88 0c00001a
    mov      r0, r6                   @ 02073E8C 0600a0e1
    mov      r2, sl                   @ 02073E90 0a20a0e1
    add      r1, r8, #0x74            @ 02073E94 741088e2
    bl       strlen_0201C66C          @ 02073E98 f3a1feeb
    cmp      r0, #0                   @ 02073E9C 000050e3
    bne      loc_02073EC0             @ 02073EA0 0600001a
    mov      r1, r8                   @ 02073EA4 0810a0e1
    add      r0, r6, #0x20            @ 02073EA8 200086e2
    mov      r2, #0x30                @ 02073EAC 3020a0e3
    bl       mi_cpu_copy8             @ 02073EB0 9250feeb
    mov      r0, #1                   @ 02073EB4 0100a0e3
    strb     r0, [r8, #0x30]          @ 02073EB8 3000c8e5
    b        loc_02073ECC             @ 02073EBC 020000ea
loc_02073EC0:
    add      r5, r5, #1               @ 02073EC0 015085e2
    cmp      r5, #4                   @ 02073EC4 040055e3
    blt      sub_02073E68             @ 02073EC8 e6ffffba
loc_02073ECC:
    mov      r0, r7                   @ 02073ECC 0700a0e1
    bl       os_restore_irq           @ 02073ED0 0c4dfeeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02073ED4 f087bde8
    .word    0x02169AB4          @ 02073ED8

@ ======================================================================
@ sub_02073EDC  [arm]  addr=0x02073EDC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073EDC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02073EDC f0412de9
    mov      r8, r0                   @ 02073EE0 0080a0e1
    mov      r7, r1                   @ 02073EE4 0170a0e1
    mov      r6, r2                   @ 02073EE8 0260a0e1
    bl       os_disable_irq           @ 02073EEC 004dfeeb
    mov      r3, #0                   @ 02073EF0 0030a0e3
    mov      r5, r0                   @ 02073EF4 0050a0e1
    ldr      r2, [pc, #0x7c]          @ 02073EF8 7c209fe5
    strb     r3, [r8, #0x30]          @ 02073EFC 3030c8e5
    mov      r0, #0x5c                @ 02073F00 5c00a0e3

@ ======================================================================
@ timer_02073F04  [arm]  addr=0x02073F04 size=0x7C  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: mi_cpu_copy8, os_get_tick, timer_02073F04, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
timer_02073F04:
    .arm
    mla      r4, r3, r0, r2           @ 02073F04 932024e0
    ldrb     r1, [r4, #0x5a]          @ 02073F08 5a10d4e5
    cmp      r1, #0                   @ 02073F0C 000051e3
    beq      loc_02073F64             @ 02073F10 1300000a
    ldr      r1, [r4, #0x54]          @ 02073F14 541094e5
    cmp      r1, r7                   @ 02073F18 070051e1
    ldrheq   r1, [r4, #0x58]          @ 02073F1C b815d401
    cmpeq    r1, r6                   @ 02073F20 06005101
    bne      loc_02073F64             @ 02073F24 0e00001a
    mov      r0, r4                   @ 02073F28 0400a0e1
    add      r1, r8, #0x74            @ 02073F2C 741088e2
    mov      r2, #0x20                @ 02073F30 2020a0e3
    bl       mi_cpu_copy8             @ 02073F34 7150feeb
    mov      r1, r8                   @ 02073F38 0810a0e1
    add      r0, r4, #0x20            @ 02073F3C 200084e2
    mov      r2, #0x30                @ 02073F40 3020a0e3
    bl       mi_cpu_copy8             @ 02073F44 6d50feeb
    bl       os_get_tick              @ 02073F48 bb4afeeb
    lsr      r0, r0, #0x10            @ 02073F4C 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02073F50 010880e1
    str      r0, [r4, #0x50]          @ 02073F54 500084e5
    mov      r0, #1                   @ 02073F58 0100a0e3
    strb     r0, [r8, #0x30]          @ 02073F5C 3000c8e5
    b        loc_02073F70             @ 02073F60 020000ea
loc_02073F64:
    add      r3, r3, #1               @ 02073F64 013083e2
    cmp      r3, #4                   @ 02073F68 040053e3
    blt      timer_02073F04           @ 02073F6C e4ffffba
loc_02073F70:
    mov      r0, r5                   @ 02073F70 0500a0e1
    bl       os_restore_irq           @ 02073F74 e34cfeeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02073F78 f081bde8
    .word    0x02169AB4          @ 02073F7C

@ ======================================================================
@ timer_02073F80  [arm]  addr=0x02073F80 size=0x3C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_get_tick
@   - Called from 2 known site(s)
@ ======================================================================
timer_02073F80:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02073F80 f84f2de9
    mov      r8, r0                   @ 02073F84 0080a0e1
    mov      r7, r1                   @ 02073F88 0170a0e1
    mov      r6, r2                   @ 02073F8C 0260a0e1
    bl       os_disable_irq           @ 02073F90 d74cfeeb
    mov      fp, r0                   @ 02073F94 00b0a0e1
    bl       os_get_tick              @ 02073F98 a74afeeb
    lsr      r5, r0, #0x10            @ 02073F9C 2058a0e1
    ldr      r4, [pc, #0xc4]          @ 02073FA0 c4409fe5
    mov      r3, #0                   @ 02073FA4 0030a0e3
    mov      r2, r3                   @ 02073FA8 0320a0e1
    orr      r5, r5, r1, lsl #16      @ 02073FAC 015885e1
    mov      r0, r4                   @ 02073FB0 0400a0e1
    mvn      sb, #0                   @ 02073FB4 0090e0e3
    mov      lr, #0x5c                @ 02073FB8 5ce0a0e3

@ ======================================================================
@ sub_02073FBC  [arm]  addr=0x02073FBC size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02073FBC, mi_cpu_copy8, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02073FBC:
    .arm
    mla      r1, r2, lr, r0           @ 02073FBC 920e21e0
    ldrb     ip, [r1, #0x5a]          @ 02073FC0 5ac0d1e5
    cmp      ip, #0                   @ 02073FC4 00005ce3
    cmpne    r7, #0                   @ 02073FC8 00005713
    beq      loc_02073FF4             @ 02073FCC 0800000a
    ldr      sl, [r1, #0x54]          @ 02073FD0 54a091e5
    cmp      r7, sl                   @ 02073FD4 0a0057e1
    bne      loc_02073FF4             @ 02073FD8 0500001a
    cmp      r6, #0                   @ 02073FDC 000056e3
    beq      loc_02073FF4             @ 02073FE0 0300000a
    ldrh     sl, [r1, #0x58]          @ 02073FE4 b8a5d1e1
    cmp      r6, sl                   @ 02073FE8 0a0056e1
    moveq    r4, r1                   @ 02073FEC 0140a001
    beq      loc_0207402C             @ 02073FF0 0d00000a
loc_02073FF4:
    cmp      r3, sb                   @ 02073FF4 090053e1
    beq      loc_02074020             @ 02073FF8 0800000a
    cmp      ip, #0                   @ 02073FFC 00005ce3
    moveq    r3, sb                   @ 02074000 0930a001
    moveq    r4, r1                   @ 02074004 0140a001
    beq      loc_02074020             @ 02074008 0400000a
    ldr      sl, [r1, #0x50]          @ 0207400C 50a091e5
    sub      sl, r5, sl               @ 02074010 0aa045e0
    cmp      sl, r3                   @ 02074014 03005ae1
    movhi    r3, sl                   @ 02074018 0a30a081
    movhi    r4, r1                   @ 0207401C 0140a081
loc_02074020:
    add      r2, r2, #1               @ 02074020 012082e2
    cmp      r2, #4                   @ 02074024 040052e3
    blt      sub_02073FBC             @ 02074028 e3ffffba
loc_0207402C:
    mov      r1, r4                   @ 0207402C 0410a0e1
    add      r0, r8, #0x74            @ 02074030 740088e2
    mov      r2, #0x20                @ 02074034 2020a0e3
    bl       mi_cpu_copy8             @ 02074038 3050feeb
    mov      r0, r8                   @ 0207403C 0800a0e1
    add      r1, r4, #0x20            @ 02074040 201084e2
    mov      r2, #0x30                @ 02074044 3020a0e3
    bl       mi_cpu_copy8             @ 02074048 2c50feeb
    str      r5, [r4, #0x50]          @ 0207404C 505084e5
    mov      r0, #1                   @ 02074050 0100a0e3
    strb     r0, [r4, #0x5a]          @ 02074054 5a00c4e5
    str      r7, [r4, #0x54]          @ 02074058 547084e5
    mov      r0, fp                   @ 0207405C 0b00a0e1
    strh     r6, [r4, #0x58]          @ 02074060 b865c4e1
    bl       os_restore_irq           @ 02074064 a74cfeeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02074068 f88fbde8
    .word    0x02169AB4          @ 0207406C

@ ======================================================================
@ sub_02074070  [arm]  addr=0x02074070 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074070:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02074070 f0472de9
    mov      r8, r0                   @ 02074074 0080a0e1
    bl       os_disable_irq           @ 02074078 9d4cfeeb
    ldr      r4, [pc, #0x54]          @ 0207407C 54409fe5
    mov      r7, r0                   @ 02074080 0070a0e1
    mov      r5, #0                   @ 02074084 0050a0e3
    mov      sl, #0x20                @ 02074088 20a0a0e3
    mov      sb, #0x5c                @ 0207408C 5c90a0e3

@ ======================================================================
@ sub_02074090  [arm]  addr=0x02074090 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201C66C, sub_02074090, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074090:
    .arm
    mla      r6, r5, sb, r4           @ 02074090 954926e0
    ldrb     r0, [r6, #0x5a]          @ 02074094 5a00d6e5
    cmp      r0, #0                   @ 02074098 000050e3
    beq      loc_020740C0             @ 0207409C 0700000a
    mov      r0, r6                   @ 020740A0 0600a0e1
    mov      r2, sl                   @ 020740A4 0a20a0e1
    add      r1, r8, #0x74            @ 020740A8 741088e2
    bl       strlen_0201C66C          @ 020740AC 6ea1feeb
    cmp      r0, #0                   @ 020740B0 000050e3
    moveq    r0, #0                   @ 020740B4 0000a003
    strbeq   r0, [r6, #0x5a]          @ 020740B8 5a00c605
    beq      loc_020740CC             @ 020740BC 0200000a
loc_020740C0:
    add      r5, r5, #1               @ 020740C0 015085e2
    cmp      r5, #4                   @ 020740C4 040055e3
    blt      sub_02074090             @ 020740C8 f0ffffba
loc_020740CC:
    mov      r0, r7                   @ 020740CC 0700a0e1
    bl       os_restore_irq           @ 020740D0 8c4cfeeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020740D4 f087bde8
    .word    0x02169AB4          @ 020740D8

@ ======================================================================
@ sub_020740DC  [arm]  addr=0x020740DC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200EFAC, sub_0200F054, sub_0200F728
@   - Called from 1 known site(s)
@ ======================================================================
sub_020740DC:
    .arm
    push     {r4, r5, lr}             @ 020740DC 30402de9
    sub      sp, sp, #0x1c            @ 020740E0 1cd04de2
    add      r5, sp, #0xc             @ 020740E4 0c508de2
    mov      r0, r5                   @ 020740E8 0500a0e1
    bl       sub_0200EFAC             @ 020740EC ae6bfeeb
    add      r4, sp, #0               @ 020740F0 00408de2
    mov      r0, r4                   @ 020740F4 0400a0e1
    bl       sub_0200F054             @ 020740F8 d56bfeeb
    mov      r0, r5                   @ 020740FC 0500a0e1
    mov      r1, r4                   @ 02074100 0410a0e1
    bl       sub_0200F728             @ 02074104 876dfeeb
    ldr      r1, [pc, #8]             @ 02074108 08109fe5
    add      r0, r0, r1               @ 0207410C 010080e0
    add      sp, sp, #0x1c            @ 02074110 1cd08de2
    pop      {r4, r5, pc}             @ 02074114 3080bde8
    .word    0x386D4380          @ 02074118

@ ======================================================================
@ thunk_0207411C  [arm]  addr=0x0207411C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0207411C:
    .arm
    ldr      r0, [pc, #4]             @ 0207411C 04009fe5 | ptr 0x02151864
    ldr      r0, [r0, #4]             @ 02074120 040090e5
    bx       lr                       @ 02074124 1eff2fe1
    .word    0x02151864          @ 02074128

@ ======================================================================
@ thunk_0207412C  [arm]  addr=0x0207412C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0207412C:
    .arm
    ldr      r1, [pc, #4]             @ 0207412C 04109fe5 | ptr 0x02151864
    str      r0, [r1, #4]             @ 02074130 040081e5
    bx       lr                       @ 02074134 1eff2fe1
    .word    0x02151864          @ 02074138

@ ======================================================================
@ sub_0207413C  [arm]  addr=0x0207413C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0200592C, sub_02005884
@   - Called from 3 known site(s)
@ ======================================================================
sub_0207413C:
    .arm
    push     {r4, r5, r6, lr}         @ 0207413C 70402de9
    ldr      r4, [pc, #0x34]          @ 02074140 34409fe5 | ptr 0x02151864
    ldr      r0, [r4, #4]             @ 02074144 040094e5
    cmp      r0, #0x20                @ 02074148 200050e3
    mvnhs    r0, #0                   @ 0207414C 0000e023
    pophs    {r4, r5, r6, pc}         @ 02074150 7080bd28
    ldr      r0, [pc, #0x24]          @ 02074154 24009fe5 | ptr 0x0215C1E0
    ldr      r6, [r0, #4]             @ 02074158 046090e5
    mov      r0, r6                   @ 0207415C 0600a0e1
    bl       thunk_0200592C           @ 02074160 f145feeb
    mov      r5, r0                   @ 02074164 0050a0e1
    ldr      r1, [r4, #4]             @ 02074168 041094e5
    mov      r0, r6                   @ 0207416C 0600a0e1
    bl       sub_02005884             @ 02074170 c345feeb
    mov      r0, r5                   @ 02074174 0500a0e1
    pop      {r4, r5, r6, pc}         @ 02074178 7080bde8
    .word    0x02151864          @ 0207417C
    .word    0x0215C1E0          @ 02074180

@ ======================================================================
@ sub_02074184  [arm]  addr=0x02074184 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005884
@   - Called from 3 known site(s)
@ ======================================================================
sub_02074184:
    .arm
    push     {r3, lr}                 @ 02074184 08402de9
    mov      r1, r0                   @ 02074188 0010a0e1
    cmp      r1, #0x20                @ 0207418C 200051e3
    pophs    {r3, pc}                 @ 02074190 0880bd28
    ldr      r0, [pc, #8]             @ 02074194 08009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02074198 040090e5
    bl       sub_02005884             @ 0207419C b845feeb
    pop      {r3, pc}                 @ 020741A0 0880bde8
    .word    0x0215C1E0          @ 020741A4

@ ======================================================================
@ sub_020741A8  [arm]  addr=0x020741A8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020741A8:
    .arm
    ldr      r2, [pc, #0x1c]          @ 020741A8 1c209fe5 | ptr 0x0215C1E0
    ldr      r2, [r2, #4]             @ 020741AC 042092e5
    ldr      r2, [r2, #0xa4]          @ 020741B0 a42092e5
    cmp      r2, #0                   @ 020741B4 000052e3
    ldrne    r2, [r2, #0xc]           @ 020741B8 0c209215
    cmpne    r2, #0                   @ 020741BC 00005213
    strne    r0, [r2, #0x814]         @ 020741C0 14088215
    strne    r1, [r2, #0x818]         @ 020741C4 18188215
    bx       lr                       @ 020741C8 1eff2fe1
    .word    0x0215C1E0          @ 020741CC

@ ======================================================================
@ sub_020741D0  [arm]  addr=0x020741D0 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074214
@   - Called from 1 known site(s)
@ ======================================================================
sub_020741D0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020741D0 f0412de9
    ldr      r6, [r0, #0x818]         @ 020741D4 186890e5
    mov      r8, r1                   @ 020741D8 0180a0e1
    cmp      r6, #0                   @ 020741DC 000056e3
    mov      r4, #0                   @ 020741E0 0040a0e3
    ble      sub_02074214             @ 020741E4 0a0000da
    ldr      r5, [r0, #0x814]         @ 020741E8 145890e5

@ ======================================================================
@ sub_020741EC  [arm]  addr=0x020741EC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EB5C, sub_020741EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020741EC:
    .arm
    ldr      r7, [r5, r4, lsl #2]     @ 020741EC 047195e7
    mov      r1, r8                   @ 020741F0 0810a0e1
    ldr      r0, [r7]                 @ 020741F4 000097e5
    bl       sub_0201EB5C             @ 020741F8 57aafeeb
    cmp      r0, #0                   @ 020741FC 000050e3
    moveq    r0, r7                   @ 02074200 0700a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 02074204 f081bd08
    add      r4, r4, #1               @ 02074208 014084e2
    cmp      r4, r6                   @ 0207420C 060054e1
    blt      sub_020741EC             @ 02074210 f5ffffba

@ ======================================================================
@ sub_02074214  [arm]  addr=0x02074214 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074214:
    .arm
    mov      r0, #0                   @ 02074214 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02074218 f081bde8

@ ======================================================================
@ memcpy_0207421C  [arm]  addr=0x0207421C size=0xBC  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0207421C:
    .arm
    ldr      r1, [r0]                 @ 0207421C 001090e5
    ldrb     r2, [r1]                 @ 02074220 0020d1e5
    add      r3, r1, #1               @ 02074224 013081e2
    tst      r2, #0x80                @ 02074228 800012e3
    beq      loc_02074260             @ 0207422C 0b00000a
    ands     r1, r2, #0x7f            @ 02074230 7f1012e2
    sub      ip, r1, #1               @ 02074234 01c041e2
    mov      r2, #0                   @ 02074238 0020a0e3
    beq      loc_02074260             @ 0207423C 0700000a
loc_02074240:
    tst      r2, #0xff000000          @ 02074240 ff0412e3
    mvnne    r0, #0                   @ 02074244 0000e013
    bxne     lr                       @ 02074248 1eff2f11
    ldrb     r1, [r3], #1             @ 0207424C 0110d3e4
    cmp      ip, #0                   @ 02074250 00005ce3
    sub      ip, ip, #1               @ 02074254 01c04ce2
    add      r2, r1, r2, lsl #8       @ 02074258 022481e0
    bne      loc_02074240             @ 0207425C f7ffff1a
loc_02074260:
    str      r3, [r0]                 @ 02074260 003080e5
    mov      r0, r2                   @ 02074264 0200a0e1
    bx       lr                       @ 02074268 1eff2fe1
    .word    0xE1D030D0          @ 0207426C
    .word    0xE1A0C000          @ 02074270
    .word    0xE3530000          @ 02074274
    .word    0x0A00000D          @ 02074278
    .word    0xE1F030D1          @ 0207427C
    .word    0xE3530000          @ 02074280
    .word    0x1AFFFFFC          @ 02074284
    .word    0xE040300C          @ 02074288
    .word    0xE35300FF          @ 0207428C
    .word    0xA12FFF1E          @ 02074290
    .word    0xE3A0302C          @ 02074294
    .word    0xE5C03000          @ 02074298
    .word    0xE3A03020          @ 0207429C
    .word    0xE5C03001          @ 020742A0
    .word    0xE2800002          @ 020742A4
    .word    0xEA000001          @ 020742A8
    .word    0xE0D130D1          @ 020742AC
    .word    0xE4C03001          @ 020742B0
    .word    0xE3520000          @ 020742B4
    .word    0xE2422001          @ 020742B8
    .word    0x0A000002          @ 020742BC
    .word    0xE040300C          @ 020742C0
    .word    0xE35300FF          @ 020742C4
    .word    0xBAFFFFF7          @ 020742C8
    .word    0xE3A01000          @ 020742CC
    .word    0xE5C01000          @ 020742D0
    .word    0xE12FFF1E          @ 020742D4

@ ======================================================================
@ sub_020742D8  [arm]  addr=0x020742D8 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020742D8:
    .arm
    push     {r4, lr}                 @ 020742D8 10402de9
    ldrb     ip, [r0, #1]             @ 020742DC 01c0d0e5
    ldrb     r3, [r0], #2             @ 020742E0 0230d0e4
    mov      r2, #0xa                 @ 020742E4 0a20a0e3
    cmp      r1, #0x17                @ 020742E8 170051e3
    mla      r1, r3, r2, ip           @ 020742EC 93c221e0
    sub      lr, r1, #0x210           @ 020742F0 21ee41e2
    bne      loc_0207430C             @ 020742F4 0400001a
    cmp      lr, #0x32                @ 020742F8 32005ee3
    addlo    r4, lr, #0x7d0           @ 020742FC 7d4e8e32
    addhs    r1, lr, #0x36c           @ 02074300 db1f8e22
    addhs    r4, r1, #0x400           @ 02074304 014b8122
    b        loc_02074324             @ 02074308 050000ea
loc_0207430C:
    ldrb     ip, [r0, #1]             @ 0207430C 01c0d0e5
    ldrb     r3, [r0], #2             @ 02074310 0230d0e4
    mov      r1, #0x64                @ 02074314 6410a0e3
    mla      r2, r3, r2, ip           @ 02074318 93c222e0
    sub      r2, r2, #0x210           @ 0207431C 212e42e2
    mla      r4, lr, r1, r2           @ 02074320 9e2124e0
loc_02074324:
    ldrb     ip, [r0, #1]             @ 02074324 01c0d0e5
    ldrb     r3, [r0]                 @ 02074328 0030d0e5
    mov      r1, #0xa                 @ 0207432C 0a10a0e3
    ldrb     r2, [r0, #3]             @ 02074330 0320d0e5
    ldrb     r0, [r0, #2]             @ 02074334 0200d0e5
    mla      ip, r3, r1, ip           @ 02074338 93c12ce0
    mla      r1, r0, r1, r2           @ 0207433C 902121e0
    sub      r0, ip, #0x210           @ 02074340 210e4ce2
    lsl      r0, r0, #8               @ 02074344 0004a0e1
    add      r2, r0, r4, lsl #16      @ 02074348 042880e0
    sub      r0, r1, #0x210           @ 0207434C 210e41e2
    add      r0, r2, r0               @ 02074350 000082e0
    pop      {r4, pc}                 @ 02074354 1080bde8

@ ======================================================================
@ sub_02074358  [arm]  addr=0x02074358 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_0207421C, sub_020743AC
@   - Called from 3 known site(s)
@ ======================================================================
sub_02074358:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02074358 f84f2de9
    sub      sp, sp, #8               @ 0207435C 08d04de2
    mov      fp, r1                   @ 02074360 01b0a0e1
    ldr      r4, [fp]                 @ 02074364 00409be5
    add      r5, sp, #4               @ 02074368 04508de2
    add      r1, r4, #1               @ 0207436C 011084e2
    mov      sb, r0                   @ 02074370 0090a0e1
    str      r1, [sp, #4]             @ 02074374 04108de5
    mov      r0, r5                   @ 02074378 0500a0e1
    mov      r7, r2                   @ 0207437C 0270a0e1
    mov      r6, r3                   @ 02074380 0360a0e1
    ldr      r8, [sp, #0x30]          @ 02074384 30809de5
    ldrb     sl, [r4]                 @ 02074388 00a0d4e5
    bl       memcpy_0207421C          @ 0207438C a2ffffeb
    movs     r4, r0                   @ 02074390 0040b0e1
    bmi      loc_020743A0             @ 02074394 0100004a
    cmp      r4, #0x7d0               @ 02074398 7d0e54e3
    ble      sub_020743AC             @ 0207439C 020000da
loc_020743A0:
    add      sp, sp, #8               @ 020743A0 08d08de2
    mov      r0, #1                   @ 020743A4 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020743A8 f88fbde8

@ ======================================================================
@ sub_020743AC  [arm]  addr=0x020743AC size=0x3FC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020743AC:
    .arm
    and      r1, sl, #0x1f            @ 020743AC 1f100ae2
    cmp      r1, #0x18                @ 020743B0 180051e3
    addls    pc, pc, r1, lsl #2       @ 020743B4 01f18f90
    b        loc_02074788             @ 020743B8 f20000ea
    .word    0xEA0000F1          @ 020743BC
    .word    0xEA0000F0          @ 020743C0
    .word    0xEA000015          @ 020743C4
    .word    0xEA00004D          @ 020743C8
    .word    0xEA0000ED          @ 020743CC
    .word    0xEA0000EC          @ 020743D0
    .word    0xEA000066          @ 020743D4
    .word    0xEA0000EA          @ 020743D8
    .word    0xEA0000E9          @ 020743DC
    .word    0xEA0000E8          @ 020743E0
    .word    0xEA0000E7          @ 020743E4
    .word    0xEA0000E6          @ 020743E8
    .word    0xEA000083          @ 020743EC
    .word    0xEA0000E4          @ 020743F0
    .word    0xEA0000E3          @ 020743F4
    .word    0xEA0000E2          @ 020743F8
    .word    0xEA0000AE          @ 020743FC
    .word    0xEA0000CD          @ 02074400
    .word    0xEA0000DF          @ 02074404
    .word    0xEA00007C          @ 02074408
    .word    0xEA00007B          @ 0207440C
    .word    0xEA0000DC          @ 02074410
    .word    0xEA000079          @ 02074414
    .word    0xEA000094          @ 02074418
    .word    0xEA000093          @ 0207441C
    .word    0xE5D905AD          @ 02074420
    .word    0xE3500000          @ 02074424
    .word    0x0A000034          @ 02074428
    .word    0xE3560000          @ 0207442C
    .word    0x1A000018          @ 02074430
    .word    0xE59D0004          @ 02074434
    .word    0xE5D01000          @ 02074438
    .word    0xE3510000          @ 0207443C
    .word    0x1A000005          @ 02074440
    .word    0xE2800001          @ 02074444
    .word    0xE58D0004          @ 02074448
    .word    0xE5D01000          @ 0207444C
    .word    0xE2444001          @ 02074450
    .word    0xE3510000          @ 02074454
    .word    0x0AFFFFF9          @ 02074458
    .word    0xE3580000          @ 0207445C
    .word    0x0A000004          @ 02074460
    .word    0xE3580002          @ 02074464
    .word    0x05894484          @ 02074468
    .word    0x059D0004          @ 0207446C
    .word    0x05890488          @ 02074470
    .word    0xEA000021          @ 02074474
    .word    0xE3540C01          @ 02074478
    .word    0xCA00001F          @ 0207447C
    .word    0xE2891094          @ 02074480
    .word    0xE1A02004          @ 02074484
    .word    0xE2811B01          @ 02074488
    .word    0xEBFE4F1B          @ 0207448C
    .word    0xE5894594          @ 02074490
    .word    0xEA000019          @ 02074494
    .word    0xE3560001          @ 02074498
    .word    0x1A000017          @ 0207449C
    .word    0xE59D0004          @ 020744A0
    .word    0xE5D01000          @ 020744A4
    .word    0xE3510000          @ 020744A8
    .word    0x1A000005          @ 020744AC
    .word    0xE2800001          @ 020744B0
    .word    0xE58D0004          @ 020744B4
    .word    0xE5D01000          @ 020744B8
    .word    0xE2444001          @ 020744BC
    .word    0xE3510000          @ 020744C0
    .word    0x0AFFFFF9          @ 020744C4
    .word    0xE3580000          @ 020744C8
    .word    0x0A000004          @ 020744CC
    .word    0xE3580002          @ 020744D0
    .word    0x0589448C          @ 020744D4
    .word    0x059D0004          @ 020744D8
    .word    0x05890490          @ 020744DC
    .word    0xEA000006          @ 020744E0
    .word    0xE3540008          @ 020744E4
    .word    0xCA000004          @ 020744E8
    .word    0xE2891F66          @ 020744EC
    .word    0xE1A02004          @ 020744F0
    .word    0xE2811B01          @ 020744F4
    .word    0xEBFE4F00          @ 020744F8
    .word    0xE58945A0          @ 020744FC
    .word    0xEA0000B6          @ 02074500
    .word    0xE3570001          @ 02074504
    .word    0xE3A05000          @ 02074508
    .word    0x1A000005          @ 0207450C
    .word    0xE3580002          @ 02074510
    .word    0x159D1004          @ 02074514
    .word    0x12440001          @ 02074518
    .word    0x12811001          @ 0207451C
    .word    0x158915A4          @ 02074520
    .word    0x158905A8          @ 02074524
    .word    0xE5D905AD          @ 02074528
    .word    0xE3500000          @ 0207452C
    .word    0x0A00000E          @ 02074530
    .word    0xE59D0004          @ 02074534
    .word    0xE28D1004          @ 02074538
    .word    0xE2800001          @ 0207453C
    .word    0xE58D0004          @ 02074540
    .word    0xE1A00009          @ 02074544
    .word    0xE1A02007          @ 02074548
    .word    0xE1A03005          @ 0207454C
    .word    0xE58D8000          @ 02074550
    .word    0xEBFFFF7F          @ 02074554
    .word    0xE3500000          @ 02074558
    .word    0x128DD008          @ 0207455C
    .word    0x13A00001          @ 02074560
    .word    0x18BD8FF8          @ 02074564
    .word    0xE5C955AD          @ 02074568
    .word    0xEA00009E          @ 0207456C
    .word    0xEA00009A          @ 02074570
    .word    0xE59D6004          @ 02074574
    .word    0xE59FA280          @ 02074578
    .word    0xE3A05000          @ 0207457C
    .word    0xE79A7105          @ 02074580
    .word    0xE1A00007          @ 02074584
    .word    0xEBFEA91A          @ 02074588
    .word    0xE1A02000          @ 0207458C
    .word    0xE1A00006          @ 02074590
    .word    0xE1A01007          @ 02074594
    .word    0xEBFEA033          @ 02074598
    .word    0xE3500000          @ 0207459C
    .word    0x1A000012          @ 020745A0
    .word    0xE3550005          @ 020745A4
    .word    0x908FF105          @ 020745A8
    .word    0xEA000012          @ 020745AC
    .word    0xEA000011          @ 020745B0
    .word    0xEA000003          @ 020745B4
    .word    0xEA000002          @ 020745B8
    .word    0xEA000005          @ 020745BC
    .word    0xEA000004          @ 020745C0
    .word    0xEA000006          @ 020745C4
    .word    0xE3580000          @ 020745C8
    .word    0x0589545C          @ 020745CC
    .word    0xE5C955AD          @ 020745D0
    .word    0xEA000008          @ 020745D4
    .word    0xE3580002          @ 020745D8
    .word    0x15895458          @ 020745DC
    .word    0xEA000005          @ 020745E0
    .word    0xE3580002          @ 020745E4
    .word    0x15C955AE          @ 020745E8
    .word    0xEA000002          @ 020745EC
    .word    0xE2855001          @ 020745F0
    .word    0xE3550006          @ 020745F4
    .word    0xBAFFFFE0          @ 020745F8
    .word    0xEA000077          @ 020745FC
    .word    0xE3580002          @ 02074600
    .word    0xE3A05000          @ 02074604
    .word    0x0A000016          @ 02074608
    .word    0xE5D905AC          @ 0207460C
    .word    0xE3500000          @ 02074610
    .word    0x0A00000F          @ 02074614
    .word    0xE59D1004          @ 02074618
    .word    0xE1A02004          @ 0207461C
    .word    0xE2890E6B          @ 02074620
    .word    0xEBFFFF10          @ 02074624
    .word    0xE5D905AE          @ 02074628
    .word    0xE3500005          @ 0207462C
    .word    0x1A00000C          @ 02074630
    .word    0xE354004F          @ 02074634
    .word    0xCA00000A          @ 02074638
    .word    0xE59D0004          @ 0207463C
    .word    0xE1A02004          @ 02074640
    .word    0xE2891E7B          @ 02074644
    .word    0xEBFE4EAC          @ 02074648
    .word    0xE0890004          @ 0207464C
    .word    0xE5C057B0          @ 02074650
    .word    0xEA000003          @ 02074654
    .word    0xE59D1004          @ 02074658
    .word    0xE1A02004          @ 0207465C
    .word    0xE2890E5B          @ 02074660
    .word    0xEBFFFF00          @ 02074664
    .word    0xE5C955AE          @ 02074668
    .word    0xEA00005B          @ 0207466C
    .word    0xE3580002          @ 02074670
    .word    0xE3A05001          @ 02074674
    .word    0xE3A07000          @ 02074678
    .word    0x0A000009          @ 0207467C
    .word    0xE59D0004          @ 02074680
    .word    0xEBFFFF13          @ 02074684
    .word    0xE3560000          @ 02074688
    .word    0xE599180C          @ 0207468C
    .word    0x1A000002          @ 02074690
    .word    0xE1510000          @ 02074694
    .word    0x25C955AF          @ 02074698
    .word    0xEA000001          @ 0207469C
    .word    0xE1510000          @ 020746A0
    .word    0x85C975AF          @ 020746A4
    .word    0xE59D0004          @ 020746A8
    .word    0xE0800004          @ 020746AC
    .word    0xE58D0004          @ 020746B0
    .word    0xE5C955AC          @ 020746B4
    .word    0xEA00004B          @ 020746B8
    .word    0xE3570000          @ 020746BC
    .word    0x03560000          @ 020746C0
    .word    0x1A000002          @ 020746C4
    .word    0xE3580002          @ 020746C8
    .word    0x159D0004          @ 020746CC
    .word    0x15890460          @ 020746D0
    .word    0xE59D0004          @ 020746D4
    .word    0xE3A05000          @ 020746D8
    .word    0xE080A004          @ 020746DC
    .word    0xE150000A          @ 020746E0
    .word    0x2A00000E          @ 020746E4
    .word    0xE28D4004          @ 020746E8
    .word    0xE1A00009          @ 020746EC
    .word    0xE1A01004          @ 020746F0
    .word    0xE1A03005          @ 020746F4
    .word    0xE2872001          @ 020746F8
    .word    0xE58D8000          @ 020746FC
    .word    0xEBFFFF14          @ 02074700
    .word    0xE3500000          @ 02074704
    .word    0xE2855001          @ 02074708
    .word    0x128DD008          @ 0207470C
    .word    0x13A00001          @ 02074710
    .word    0x18BD8FF8          @ 02074714
    .word    0xE59D0004          @ 02074718
    .word    0xE150000A          @ 0207471C
    .word    0x3AFFFFF1          @ 02074720
    .word    0xE3570001          @ 02074724
    .word    0x03560000          @ 02074728
    .word    0x1A00002E          @ 0207472C
    .word    0xE3580002          @ 02074730
    .word    0x15890464          @ 02074734
    .word    0xEA00002B          @ 02074738
    .word    0xE59D0004          @ 0207473C
    .word    0xE3A06000          @ 02074740
    .word    0xE0804004          @ 02074744
    .word    0xE1500004          @ 02074748
    .word    0x2A000026          @ 0207474C
    .word    0xE1A00009          @ 02074750
    .word    0xE1A01005          @ 02074754
    .word    0xE1A03006          @ 02074758
    .word    0xE2872001          @ 0207475C
    .word    0xE58D8000          @ 02074760
    .word    0xEBFFFEFB          @ 02074764
    .word    0xE3500000          @ 02074768
    .word    0x128DD008          @ 0207476C
    .word    0x13A00001          @ 02074770
    .word    0x18BD8FF8          @ 02074774
    .word    0xE59D0004          @ 02074778
    .word    0xE1500004          @ 0207477C
    .word    0x3AFFFFF2          @ 02074780
    .word    0xEA000018          @ 02074784
loc_02074788:
    cmp      sl, #0xa0                @ 02074788 a0005ae3
    mov      r5, #0                   @ 0207478C 0050a0e3
    bne      loc_020747E0             @ 02074790 1200001a
    ldr      r0, [sp, #4]             @ 02074794 04009de5
    add      r6, r0, r4               @ 02074798 046080e0
    cmp      r0, r6                   @ 0207479C 060050e1
    bhs      loc_020747EC             @ 020747A0 1100002a
    add      r4, sp, #4               @ 020747A4 04408de2

@ ======================================================================
@ sub_020747A8  [arm]  addr=0x020747A8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074358, sub_020747A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020747A8:
    .arm
    mov      r0, sb                   @ 020747A8 0900a0e1
    mov      r1, r4                   @ 020747AC 0410a0e1
    mov      r3, r5                   @ 020747B0 0530a0e1
    add      r2, r7, #1               @ 020747B4 012087e2
    str      r8, [sp]                 @ 020747B8 00808de5
    bl       sub_02074358             @ 020747BC e5feffeb
    cmp      r0, #0                   @ 020747C0 000050e3
    addne    sp, sp, #8               @ 020747C4 08d08d12
    movne    r0, #1                   @ 020747C8 0100a013
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020747CC f88fbd18
    ldr      r0, [sp, #4]             @ 020747D0 04009de5
    cmp      r0, r6                   @ 020747D4 060050e1
    blo      sub_020747A8             @ 020747D8 f2ffff3a
    b        loc_020747EC             @ 020747DC 020000ea
loc_020747E0:
    ldr      r0, [sp, #4]             @ 020747E0 04009de5
    add      r0, r0, r4               @ 020747E4 040080e0
    str      r0, [sp, #4]             @ 020747E8 04008de5
loc_020747EC:
    ldr      r1, [sp, #4]             @ 020747EC 04109de5
    mov      r0, #0                   @ 020747F0 0000a0e3
    str      r1, [fp]                 @ 020747F4 00108be5
    add      sp, sp, #8               @ 020747F8 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020747FC f88fbde8
    .word    0x0215186C          @ 02074800

@ ======================================================================
@ sub_02074804  [arm]  addr=0x02074804 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02078D64, sub_0207413C, sub_0207873C, sub_02074184, sub_02078DC0, sub_02074944
@   - Called from 2 known site(s)
@ ======================================================================
sub_02074804:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02074804 f8472de9
    sub      sp, sp, #4               @ 02074808 04d04de2
    mov      r8, r0                   @ 0207480C 0080a0e1
    ldr      r0, [r8, #0x5a4]         @ 02074810 a40598e5
    mov      r7, r1                   @ 02074814 0170a0e1
    cmp      r0, #0                   @ 02074818 000050e3
    ldrne    r0, [r8, #0x5a8]         @ 0207481C a8059815
    cmpne    r0, #0                   @ 02074820 00005013
    ldrne    r0, [r7, #0x10]          @ 02074824 10009715
    cmpne    r0, #0                   @ 02074828 00005013
    ldrne    r0, [r7, #0xc]           @ 0207482C 0c009715
    cmpne    r0, #0                   @ 02074830 00005013
    ldrne    r0, [r7, #8]             @ 02074834 08009715
    cmpne    r0, #0                   @ 02074838 00005013
    ldrne    r0, [r7, #4]             @ 0207483C 04009715
    cmpne    r0, #0                   @ 02074840 00005013
    addeq    sp, sp, #4               @ 02074844 04d08d02
    moveq    r0, #2                   @ 02074848 0200a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0207484C f887bd08
    lsl      r0, r0, #1               @ 02074850 8000a0e1
    ldr      r1, [pc, #0x148]         @ 02074854 48119fe5
    add      r0, r0, r0, lsr #31      @ 02074858 a00f80e0
    asr      r5, r0, #1               @ 0207485C c050a0e1
    ldr      r1, [r1]                 @ 02074860 001091e5
    lsl      r0, r5, #3               @ 02074864 8501a0e1
    blx      r1                       @ 02074868 31ff2fe1
    movs     r4, r0                   @ 0207486C 0040b0e1
    addeq    sp, sp, #4               @ 02074870 04d08d02
    moveq    r0, #2                   @ 02074874 0200a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02074878 f887bd08
    add      r6, r4, r5, lsl #1       @ 0207487C 856084e0
    add      sb, r6, r5, lsl #1       @ 02074880 859086e0
    ldr      r1, [r8, #0x5a4]         @ 02074884 a41598e5
    ldr      r2, [r8, #0x5a8]         @ 02074888 a82598e5
    mov      r0, r6                   @ 0207488C 0600a0e1
    mov      r3, r5                   @ 02074890 0530a0e1
    add      sl, sb, r5, lsl #1       @ 02074894 85a089e0
    bl       sub_02078D64             @ 02074898 311100eb
    ldr      r1, [r7, #0x10]          @ 0207489C 101097e5
    ldr      r2, [r7, #0xc]           @ 020748A0 0c2097e5
    mov      r0, sb                   @ 020748A4 0900a0e1
    mov      r3, r5                   @ 020748A8 0530a0e1
    bl       sub_02078D64             @ 020748AC 2c1100eb
    ldr      r1, [r7, #8]             @ 020748B0 081097e5
    ldr      r2, [r7, #4]             @ 020748B4 042097e5
    mov      r0, sl                   @ 020748B8 0a00a0e1
    mov      r3, r5                   @ 020748BC 0530a0e1
    bl       sub_02078D64             @ 020748C0 271100eb
    bl       sub_0207413C             @ 020748C4 1cfeffeb
    mov      r2, sb                   @ 020748C8 0920a0e1
    mov      sb, r0                   @ 020748CC 0090a0e1
    mov      r0, r4                   @ 020748D0 0400a0e1
    mov      r1, r6                   @ 020748D4 0610a0e1
    mov      r3, r5                   @ 020748D8 0530a0e1
    str      sl, [sp]                 @ 020748DC 00a08de5
    bl       sub_0207873C             @ 020748E0 950f00eb
    mov      r0, sb                   @ 020748E4 0900a0e1
    bl       sub_02074184             @ 020748E8 25feffeb
    ldr      r2, [r7, #4]             @ 020748EC 042097e5
    mov      r0, r6                   @ 020748F0 0600a0e1
    mov      r1, r4                   @ 020748F4 0410a0e1
    mov      r3, r5                   @ 020748F8 0530a0e1
    bl       sub_02078DC0             @ 020748FC 2f1100eb
    ldrb     r0, [r4, r5, lsl #1]     @ 02074900 8500d4e7
    mov      r5, #0                   @ 02074904 0050a0e3
    cmp      r0, #0                   @ 02074908 000050e3
    ldrbeq   r0, [r6, #1]             @ 0207490C 0100d605
    cmpeq    r0, #1                   @ 02074910 01005003
    movne    r5, #2                   @ 02074914 0250a013
    bne      loc_02074988             @ 02074918 1a00001a
    ldr      r3, [r7, #4]             @ 0207491C 043097e5
    mov      r2, #2                   @ 02074920 0220a0e3
    cmp      r3, #2                   @ 02074924 020053e3
    ble      sub_02074944             @ 02074928 050000da

@ ======================================================================
@ sub_0207492C  [arm]  addr=0x0207492C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207492C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207492C:
    .arm
    ldrb     r0, [r6, r2]             @ 0207492C 0200d6e7
    cmp      r0, #0xff                @ 02074930 ff0050e3
    bne      sub_02074944             @ 02074934 0200001a
    add      r2, r2, #1               @ 02074938 012082e2
    cmp      r2, r3                   @ 0207493C 030052e1
    blt      sub_0207492C             @ 02074940 f9ffffba

@ ======================================================================
@ sub_02074944  [arm]  addr=0x02074944 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074944:
    .arm
    add      r1, r2, #1               @ 02074944 011082e2
    cmp      r1, r3                   @ 02074948 030051e1
    bge      loc_02074984             @ 0207494C 0c0000aa
    ldrb     r0, [r6, r2]             @ 02074950 0200d6e7
    cmp      r0, #0                   @ 02074954 000050e3
    ldrbeq   r0, [r6, r1]             @ 02074958 0100d607
    cmpeq    r0, #0x30                @ 0207495C 30005003
    bne      loc_02074984             @ 02074960 0700001a
    ldr      r2, [r8, #0x47c]         @ 02074964 7c2498e5
    add      r0, r8, #0x68            @ 02074968 680088e2
    add      r1, r6, r3               @ 0207496C 031086e0
    add      r0, r0, #0x400           @ 02074970 010b80e2
    sub      r1, r1, r2               @ 02074974 021041e0
    bl       strlen_0201C66C          @ 02074978 3b9ffeeb
    cmp      r0, #0                   @ 0207497C 000050e3
    beq      loc_02074988             @ 02074980 0000000a
loc_02074984:
    mov      r5, #2                   @ 02074984 0250a0e3
loc_02074988:
    ldr      r1, [pc, #0x18]          @ 02074988 18109fe5
    mov      r0, r4                   @ 0207498C 0400a0e1
    ldr      r1, [r1]                 @ 02074990 001091e5
    blx      r1                       @ 02074994 31ff2fe1
    mov      r0, r5                   @ 02074998 0500a0e1
    add      sp, sp, #4               @ 0207499C 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020749A0 f887bde8
    .word    0x02164F9C          @ 020749A4
    .word    0x02164FCC          @ 020749A8

@ ======================================================================
@ sub_020749AC  [arm]  addr=0x020749AC size=0xDC  category=unknown
@   - Contains a loop
@   - Calls: sub_02077490, sub_020774D8, sub_02077590, sub_02077D3C, sub_02077D90, sub_02077E48, sub_020741D0, sub_02074804
@   - Called from 1 known site(s)
@ ======================================================================
sub_020749AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020749AC 38402de9
    mov      r5, r0                   @ 020749B0 0050a0e1
    ldrb     r0, [r5, #0x5af]         @ 020749B4 af05d5e5
    mov      r4, #0                   @ 020749B8 0040a0e3
    cmp      r0, #0                   @ 020749BC 000050e3
    ldr      r0, [r5, #0x45c]         @ 020749C0 5c0495e5
    moveq    r4, #0x8000              @ 020749C4 0249a003
    cmn      r0, #1                   @ 020749C8 010070e3
    orreq    r0, r4, #4               @ 020749CC 04008403
    popeq    {r3, r4, r5, pc}         @ 020749D0 3880bd08
    ldr      r0, [r5, #0x458]         @ 020749D4 580495e5
    cmp      r0, #3                   @ 020749D8 030050e3
    beq      loc_020749EC             @ 020749DC 0200000a
    cmp      r0, #4                   @ 020749E0 040050e3
    beq      loc_02074A24             @ 020749E4 0e00000a
    b        loc_02074A58             @ 020749E8 1a0000ea
loc_020749EC:
    add      r0, r5, #0x3fc           @ 020749EC ff0f85e2
    bl       sub_02077490             @ 020749F0 a60a00eb
    ldr      r1, [r5, #0x460]         @ 020749F4 601495e5
    ldr      r2, [r5, #0x464]         @ 020749F8 642495e5
    add      r0, r5, #0x3fc           @ 020749FC ff0f85e2
    sub      r2, r2, r1               @ 02074A00 012042e0
    bl       sub_020774D8             @ 02074A04 b30a00eb
    add      r1, r5, #0x68            @ 02074A08 681085e2
    add      r0, r5, #0x3fc           @ 02074A0C ff0f85e2
    add      r1, r1, #0x400           @ 02074A10 011b81e2
    bl       sub_02077590             @ 02074A14 dd0a00eb
    mov      r0, #0x10                @ 02074A18 1000a0e3
loc_02074A1C:
    str      r0, [r5, #0x47c]         @ 02074A1C 7c0485e5
    b        loc_02074A60             @ 02074A20 0e0000ea
loc_02074A24:
    add      r0, r5, #0x348           @ 02074A24 d20f85e2
    bl       sub_02077D3C             @ 02074A28 c30c00eb
    ldr      r1, [r5, #0x460]         @ 02074A2C 601495e5
    ldr      r2, [r5, #0x464]         @ 02074A30 642495e5
    add      r0, r5, #0x348           @ 02074A34 d20f85e2
    sub      r2, r2, r1               @ 02074A38 012042e0
    bl       sub_02077D90             @ 02074A3C d30c00eb
    add      r1, r5, #0x68            @ 02074A40 681085e2
    add      r0, r5, #0x348           @ 02074A44 d20f85e2
    add      r1, r1, #0x400           @ 02074A48 011b81e2
    bl       sub_02077E48             @ 02074A4C fd0c00eb
    mov      r0, #0x14                @ 02074A50 1400a0e3
    b        loc_02074A1C             @ 02074A54 f0ffffea
loc_02074A58:
    orr      r0, r4, #3               @ 02074A58 030084e3
    pop      {r3, r4, r5, pc}         @ 02074A5C 3880bde8
loc_02074A60:
    mov      r0, r5                   @ 02074A60 0500a0e1
    add      r1, r5, #0x5b0           @ 02074A64 5b1e85e2
    bl       sub_020741D0             @ 02074A68 d8fdffeb
    movs     r1, r0                   @ 02074A6C 0010b0e1
    orreq    r0, r4, #1               @ 02074A70 01008403
    popeq    {r3, r4, r5, pc}         @ 02074A74 3880bd08
    mov      r0, r5                   @ 02074A78 0500a0e1
    bl       sub_02074804             @ 02074A7C 60ffffeb
    orr      r0, r4, r0               @ 02074A80 000084e1
    pop      {r3, r4, r5, pc}         @ 02074A84 3880bde8

@ ======================================================================
@ strlen_02074A88  [arm]  addr=0x02074A88 size=0x28  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_02074A88:
    .arm
    mov      r2, r0                   @ 02074A88 0020a0e1
    b        loc_02074A94             @ 02074A8C 000000ea
loc_02074A90:
    add      r0, r0, #1               @ 02074A90 010080e2
loc_02074A94:
    ldrsb    r1, [r0]                 @ 02074A94 d010d0e1
    cmp      r1, #0x2e                @ 02074A98 2e0051e3
    beq      loc_02074AA8             @ 02074A9C 0100000a
    cmp      r1, #0                   @ 02074AA0 000051e3
    bne      loc_02074A90             @ 02074AA4 f9ffff1a
loc_02074AA8:
    sub      r0, r0, r2               @ 02074AA8 020040e0
    bx       lr                       @ 02074AAC 1eff2fe1

@ ======================================================================
@ sub_02074AB0  [arm]  addr=0x02074AB0 size=0x70  category=unknown
@   - Contains a loop
@   - Calls: strlen_02074A88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074AB0:
    .arm
    push     {r4, r5, r6, lr}         @ 02074AB0 70402de9
    mov      r6, r0                   @ 02074AB4 0060a0e1
    mov      r5, r1                   @ 02074AB8 0150a0e1
    b        loc_02074ACC             @ 02074ABC 020000ea
loc_02074AC0:
    cmp      r1, #0                   @ 02074AC0 000051e3
    moveq    r0, #0                   @ 02074AC4 0000a003
    popeq    {r4, r5, r6, pc}         @ 02074AC8 7080bd08
loc_02074ACC:
    ldrsb    r0, [r5], #1             @ 02074ACC d100d5e0
    ldrsb    r1, [r6], #1             @ 02074AD0 d110d6e0
    cmp      r1, r0                   @ 02074AD4 000051e1
    beq      loc_02074AC0             @ 02074AD8 f8ffff0a
    cmp      r0, #0x2a                @ 02074ADC 2a0050e3
    movne    r0, #1                   @ 02074AE0 0100a013
    popne    {r4, r5, r6, pc}         @ 02074AE4 7080bd18
    sub      r6, r6, #1               @ 02074AE8 016046e2
    mov      r0, r6                   @ 02074AEC 0600a0e1
    bl       strlen_02074A88          @ 02074AF0 e4ffffeb
    mov      r4, r0                   @ 02074AF4 0040a0e1
    mov      r0, r5                   @ 02074AF8 0500a0e1
    bl       strlen_02074A88          @ 02074AFC e1ffffeb
    cmp      r0, r4                   @ 02074B00 040050e1
    movgt    r0, #1                   @ 02074B04 0100a0c3
    popgt    {r4, r5, r6, pc}         @ 02074B08 7080bdc8
    sub      r0, r4, r0               @ 02074B0C 000044e0
    add      r6, r6, r0               @ 02074B10 006086e0
    b        loc_02074ACC             @ 02074B14 ecffffea
    .word    0xE8BD8070          @ 02074B18
    .word    0xE92D000F          @ 02074B1C

@ ======================================================================
@ sub_02074B20  [arm]  addr=0x02074B20 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200EFAC, sub_02074358, sub_02074C20
@   - Called from 0 known site(s)
@ ======================================================================
sub_02074B20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02074B20 f84f2de9
    sub      sp, sp, #0x18            @ 02074B24 18d04de2
    ldr      r4, [sp, #0x44]          @ 02074B28 44409de5
    mov      sl, r0                   @ 02074B2C 00a0a0e1
    ldrb     r3, [r4, #2]             @ 02074B30 0230d4e5
    ldrb     r2, [r4]                 @ 02074B34 0020d4e5
    ldrb     r1, [r4, #1]             @ 02074B38 0110d4e5
    add      r0, r4, #3               @ 02074B3C 030084e2
    mvn      r5, #0                   @ 02074B40 0050e0e3
    str      r0, [sp, #0x44]          @ 02074B44 44008de5
    add      r1, r1, r2, lsl #8       @ 02074B48 021481e0
    add      r0, sp, #8               @ 02074B4C 08008de2
    str      r5, [sl, #0x45c]         @ 02074B50 5c548ae5
    add      r8, r3, r1, lsl #8       @ 02074B54 018483e0
    bl       sub_0200EFAC             @ 02074B58 1369feeb
    mov      r6, #0                   @ 02074B5C 0060a0e3
    ldr      r1, [sp, #8]             @ 02074B60 08109de5
    ldr      r0, [sp, #0xc]           @ 02074B64 0c009de5
    ldr      r2, [sp, #0x10]          @ 02074B68 10209de5
    add      r1, r1, #0x7d0           @ 02074B6C 7d1e81e2
    lsl      r0, r0, #8               @ 02074B70 0004a0e1
    add      r0, r0, r1, lsl #16      @ 02074B74 010880e0
    add      r0, r2, r0               @ 02074B78 000082e0
    mov      sb, r6                   @ 02074B7C 0690a0e1
    str      r0, [sl, #0x80c]         @ 02074B80 0c088ae5
    strb     r6, [sl, #0x6b0]         @ 02074B84 b066cae5
    str      r6, [sl, #0x5a0]         @ 02074B88 a0658ae5
    str      r6, [sl, #0x594]         @ 02074B8C 94658ae5
    mov      fp, #2                   @ 02074B90 02b0a0e3
    mov      r4, r6                   @ 02074B94 0640a0e1
loc_02074B98:
    ldr      r1, [sp, #0x44]          @ 02074B98 44109de5
    mov      r0, sl                   @ 02074B9C 0a00a0e1
    ldrb     r2, [r1, #2]             @ 02074BA0 0220d1e5
    ldrb     ip, [r1]                 @ 02074BA4 00c0d1e5
    ldrb     r3, [r1, #1]             @ 02074BA8 0130d1e5
    add      r7, r1, #3               @ 02074BAC 037081e2
    add      r1, sp, #0x44            @ 02074BB0 44108de2
    str      r7, [sp, #0x44]          @ 02074BB4 44708de5
    add      r3, r3, ip, lsl #8       @ 02074BB8 0c3483e0
    add      r3, r2, r3, lsl #8       @ 02074BBC 033482e0
    add      r2, r3, #3               @ 02074BC0 032083e2
    sub      r8, r8, r2               @ 02074BC4 028048e0
    str      r5, [sl, #0x458]         @ 02074BC8 58548ae5
    strb     r4, [sl, #0x5ad]         @ 02074BCC ad45cae5
    strb     r4, [sl, #0x5ac]         @ 02074BD0 ac45cae5
    strb     r4, [sl, #0x5af]         @ 02074BD4 af45cae5
    strb     r4, [sl, #0x6b0]         @ 02074BD8 b046cae5
    strb     r4, [sl, #0x5b0]         @ 02074BDC b045cae5
    strb     r4, [sl, #0x7b0]         @ 02074BE0 b047cae5
    ldr      r7, [sp, #0x44]          @ 02074BE4 44709de5
    mov      r2, r4                   @ 02074BE8 0420a0e1
    str      r3, [sl, #0x808]         @ 02074BEC 08388ae5
    str      r7, [sl, #0x804]         @ 02074BF0 04788ae5
    mov      r3, r4                   @ 02074BF4 0430a0e1
    str      r6, [sp]                 @ 02074BF8 00608de5
    bl       sub_02074358             @ 02074BFC d5fdffeb
    cmp      r0, #0                   @ 02074C00 000050e3
    bne      sub_02074C20             @ 02074C04 0500001a
    ldr      r0, [sl, #0x594]         @ 02074C08 94059ae5
    cmp      r0, #0x33                @ 02074C0C 330050e3
    blo      sub_02074C20             @ 02074C10 0200003a
    ldr      r0, [sl, #0x5a0]         @ 02074C14 a0059ae5
    cmp      r0, #0                   @ 02074C18 000050e3
    bne      loc_02074C38             @ 02074C1C 0500001a

@ ======================================================================
@ sub_02074C20  [arm]  addr=0x02074C20 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020749AC, sub_02074AB0, sub_02074358, sub_02074804
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074C20:
    .arm
    mov      r0, #9                   @ 02074C20 0900a0e3
    add      sp, sp, #0x18            @ 02074C24 18d08de2
    strb     r0, [sl, #0x455]         @ 02074C28 5504cae5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02074C2C f84fbde8
    add      sp, sp, #0x10            @ 02074C30 10d08de2
    bx       lr                       @ 02074C34 1eff2fe1
loc_02074C38:
    mov      r0, sl                   @ 02074C38 0a00a0e1
    bl       sub_020749AC             @ 02074C3C 5affffeb
    mov      r7, r0                   @ 02074C40 0070a0e1
    cmp      sb, #0                   @ 02074C44 000059e3
    bne      loc_02074C68             @ 02074C48 0600001a
    ldr      r0, [sl, #0x800]         @ 02074C4C 00089ae5
    cmp      r0, #0                   @ 02074C50 000050e3
    beq      loc_02074C68             @ 02074C54 0300000a
    add      r1, sl, #0x7b0           @ 02074C58 7b1e8ae2
    bl       sub_02074AB0             @ 02074C5C 93ffffeb
    cmp      r0, #0                   @ 02074C60 000050e3
    orrne    r7, r7, #0x4000          @ 02074C64 01798713
loc_02074C68:
    and      r6, r7, #0xff            @ 02074C68 ff6007e2
    cmp      r6, #1                   @ 02074C6C 010056e3
    bne      loc_02074CD8             @ 02074C70 1800001a
    cmp      r8, #0                   @ 02074C74 000058e3
    beq      loc_02074CD8             @ 02074C78 1600000a
    ldr      r1, [sp, #0x44]          @ 02074C7C 44109de5
    mov      r2, #0                   @ 02074C80 0020a0e3
    add      r1, r1, #3               @ 02074C84 031081e2
    str      r1, [sp, #4]             @ 02074C88 04108de5
    mov      r1, #0                   @ 02074C8C 0010a0e3
    strb     r1, [sl, #0x5ad]         @ 02074C90 ad15cae5
    mov      r0, sl                   @ 02074C94 0a00a0e1
    add      r1, sp, #4               @ 02074C98 04108de2
    mov      r3, r2                   @ 02074C9C 0230a0e1
    str      fp, [sp]                 @ 02074CA0 00b08de5
    bl       sub_02074358             @ 02074CA4 abfdffeb
    cmp      r0, #0                   @ 02074CA8 000050e3
    movne    r0, #9                   @ 02074CAC 0900a013
    addne    sp, sp, #0x18            @ 02074CB0 18d08d12
    strbne   r0, [sl, #0x455]         @ 02074CB4 5504ca15
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02074CB8 f84fbd18
    addne    sp, sp, #0x10            @ 02074CBC 10d08d12
    bxne     lr                       @ 02074CC0 1eff2f11
    mov      r0, sl                   @ 02074CC4 0a00a0e1
    add      r1, sl, #0x480           @ 02074CC8 121d8ae2
    bl       sub_02074804             @ 02074CCC ccfeffeb
    bic      r1, r7, #0xff            @ 02074CD0 ff10c7e3
    orr      r7, r1, r0               @ 02074CD4 007081e1
loc_02074CD8:
    ldr      r3, [sl, #0x810]         @ 02074CD8 10389ae5
    cmp      r3, #0                   @ 02074CDC 000053e3
    beq      loc_02074CF8             @ 02074CE0 0400000a
    mov      r0, r7                   @ 02074CE4 0700a0e1
    mov      r1, sl                   @ 02074CE8 0a10a0e1
    mov      r2, sb                   @ 02074CEC 0920a0e1
    blx      r3                       @ 02074CF0 33ff2fe1
    mov      r7, r0                   @ 02074CF4 0070a0e1
loc_02074CF8:
    cmp      r6, #0                   @ 02074CF8 000056e3
    add      sb, sb, #1               @ 02074CFC 019089e2
    beq      loc_02074D18             @ 02074D00 0400000a
    cmp      r7, #0                   @ 02074D04 000057e3
    bne      loc_02074D18             @ 02074D08 0200001a
    cmp      r8, #0                   @ 02074D0C 000058e3
    movne    r6, #1                   @ 02074D10 0160a013
    bne      loc_02074B98             @ 02074D14 9fffff1a
loc_02074D18:
    cmp      r7, #0                   @ 02074D18 000057e3
    moveq    r0, #3                   @ 02074D1C 0300a003
    strbeq   r0, [sl, #0x455]         @ 02074D20 5504ca05
    movne    r0, #9                   @ 02074D24 0900a013
    strbne   r0, [sl, #0x455]         @ 02074D28 5504ca15
    add      sp, sp, #0x18            @ 02074D2C 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02074D30 f84fbde8
    add      sp, sp, #0x10            @ 02074D34 10d08de2
    bx       lr                       @ 02074D38 1eff2fe1

@ ======================================================================
@ sub_02074D3C  [arm]  addr=0x02074D3C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, strlen_0201C66C, sub_02074070
@   - Called from 0 known site(s)
@ ======================================================================
sub_02074D3C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02074D3C f0412de9
    mov      r7, #0x20                @ 02074D40 2070a0e3
    mov      r6, r0                   @ 02074D44 0060a0e1
    mov      r5, r1                   @ 02074D48 0150a0e1
    mov      r2, r7                   @ 02074D4C 0720a0e1
    add      r0, r5, #2               @ 02074D50 020085e2
    add      r1, r6, #0x54            @ 02074D54 541086e2
    bl       mi_cpu_copy8             @ 02074D58 e84cfeeb
    ldrb     r8, [r6, #0x30]          @ 02074D5C 3080d6e5
    ldrb     r4, [r5, #0x22]          @ 02074D60 2240d5e5
    add      r5, r5, #0x23            @ 02074D64 235085e2
    cmp      r8, #0                   @ 02074D68 000058e3
    beq      loc_02074D98             @ 02074D6C 0900000a
    cmp      r4, #0x20                @ 02074D70 200054e3
    bne      loc_02074D98             @ 02074D74 0700001a
    mov      r1, r5                   @ 02074D78 0510a0e1
    mov      r2, r7                   @ 02074D7C 0720a0e1
    add      r0, r6, #0x74            @ 02074D80 740086e2
    bl       strlen_0201C66C          @ 02074D84 389efeeb
    cmp      r0, #0                   @ 02074D88 000050e3
    moveq    r0, #1                   @ 02074D8C 0100a003
    strbeq   r0, [r6, #0x31]          @ 02074D90 3100c605
    beq      loc_02074DD4             @ 02074D94 0e00000a
loc_02074D98:
    cmp      r8, #0                   @ 02074D98 000058e3
    beq      loc_02074DA8             @ 02074D9C 0100000a
    mov      r0, r6                   @ 02074DA0 0600a0e1
    bl       sub_02074070             @ 02074DA4 b1fcffeb
loc_02074DA8:
    cmp      r4, #0                   @ 02074DA8 000054e3
    moveq    r0, #0                   @ 02074DAC 0000a003
    beq      loc_02074DC8             @ 02074DB0 0400000a
    mov      r0, r5                   @ 02074DB4 0500a0e1
    add      r1, r6, #0x74            @ 02074DB8 741086e2
    mov      r2, #0x20                @ 02074DBC 2020a0e3
    bl       mi_cpu_copy8             @ 02074DC0 ce4cfeeb
    mov      r0, #1                   @ 02074DC4 0100a0e3
loc_02074DC8:
    strb     r0, [r6, #0x30]          @ 02074DC8 3000c6e5
    mov      r0, #0                   @ 02074DCC 0000a0e3
    strb     r0, [r6, #0x31]          @ 02074DD0 3100c6e5
loc_02074DD4:
    add      r0, r5, r4               @ 02074DD4 040085e0
    ldrb     r1, [r5, r4]             @ 02074DD8 0410d5e7
    ldrb     r0, [r0, #1]             @ 02074DDC 0100d0e5
    add      r0, r0, r1, lsl #8       @ 02074DE0 010480e0
    strh     r0, [r6, #0x32]          @ 02074DE4 b203c6e1
    ldrh     r0, [r6, #0x32]          @ 02074DE8 b203d6e1
    cmp      r0, #4                   @ 02074DEC 040050e3
    cmpne    r0, #5                   @ 02074DF0 05005013
    movne    r0, #9                   @ 02074DF4 0900a013
    strbne   r0, [r6, #0x455]         @ 02074DF8 5504c615
    moveq    r0, #2                   @ 02074DFC 0200a003
    strbeq   r0, [r6, #0x455]         @ 02074E00 5504c605
    pop      {r4, r5, r6, r7, r8, pc} @ 02074E04 f081bde8

@ ======================================================================
@ sub_02074E08  [arm]  addr=0x02074E08 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074E4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074E08:
    .arm
    push     {r4, lr}                 @ 02074E08 10402de9
    cmp      r1, #0                   @ 02074E0C 000051e3
    mov      r4, #0                   @ 02074E10 0040a0e3
    ble      sub_02074E4C             @ 02074E14 0c0000da

@ ======================================================================
@ sub_02074E18  [arm]  addr=0x02074E18 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074E18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074E18:
    .arm
    ldrb     lr, [r0]                 @ 02074E18 00e0d0e5
    ldrb     ip, [r0, #1]             @ 02074E1C 01c0d0e5
    cmp      r2, #3                   @ 02074E20 030052e3
    add      lr, ip, lr, lsl #8       @ 02074E24 0ee48ce0
    ldrbeq   ip, [r0, #2]             @ 02074E28 02c0d005
    addeq    lr, ip, lr, lsl #8       @ 02074E2C 0ee48c00
    cmp      lr, r3                   @ 02074E30 03005ee1
    moveq    r0, #1                   @ 02074E34 0100a003
    popeq    {r4, pc}                 @ 02074E38 1080bd08
    add      r4, r4, #1               @ 02074E3C 014084e2
    cmp      r4, r1                   @ 02074E40 010054e1
    add      r0, r0, r2               @ 02074E44 020080e0
    blt      sub_02074E18             @ 02074E48 f2ffffba

@ ======================================================================
@ sub_02074E4C  [arm]  addr=0x02074E4C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074E4C:
    .arm
    mov      r0, #0                   @ 02074E4C 0000a0e3
    pop      {r4, pc}                 @ 02074E50 1080bde8

@ ======================================================================
@ sub_02074E54  [arm]  addr=0x02074E54 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02074E54:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02074E54 f0412de9
    ldr      r4, [pc, #0x48]          @ 02074E58 48409fe5 | ptr 0x02151864
    mov      r8, r0                   @ 02074E5C 0080a0e1
    mov      r7, r1                   @ 02074E60 0170a0e1
    mov      r6, r2                   @ 02074E64 0260a0e1
    mov      r5, #0                   @ 02074E68 0050a0e3

@ ======================================================================
@ sub_02074E6C  [arm]  addr=0x02074E6C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074E08, sub_02074E6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074E6C:
    .arm
    lsl      r0, r5, #1               @ 02074E6C 8500a0e1
    ldrh     r3, [r4, r0]             @ 02074E70 b03094e1
    mov      r0, r8                   @ 02074E74 0800a0e1
    mov      r1, r7                   @ 02074E78 0710a0e1
    mov      r2, r6                   @ 02074E7C 0620a0e1
    bl       sub_02074E08             @ 02074E80 e0ffffeb
    cmp      r0, #0                   @ 02074E84 000050e3
    lslne    r0, r5, #1               @ 02074E88 8500a011
    ldrhne   r0, [r4, r0]             @ 02074E8C b0009411
    popne    {r4, r5, r6, r7, r8, pc} @ 02074E90 f081bd18
    add      r5, r5, #1               @ 02074E94 015085e2
    cmp      r5, #2                   @ 02074E98 020055e3
    blo      sub_02074E6C             @ 02074E9C f2ffff3a
    mov      r0, #0                   @ 02074EA0 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02074EA4 f081bde8
    .word    0x02151864          @ 02074EA8

@ ======================================================================
@ sub_02074EAC  [arm]  addr=0x02074EAC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02074EAC:
    .arm
    cmp      r0, #3                   @ 02074EAC 030050e3
    moveq    r0, #1                   @ 02074EB0 0100a003
    movne    r0, #0                   @ 02074EB4 0000a013
    bx       lr                       @ 02074EB8 1eff2fe1

@ ======================================================================
@ sub_02074EBC  [arm]  addr=0x02074EBC size=0x94  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02074EAC, sub_02074E54, sub_02074F50
@   - Called from 0 known site(s)
@ ======================================================================
sub_02074EBC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02074EBC f8402de9
    mov      r6, r1                   @ 02074EC0 0160a0e1
    mov      r7, r0                   @ 02074EC4 0070a0e1
    ldrb     r0, [r6]                 @ 02074EC8 0000d6e5
    ldrb     r1, [r6, #1]             @ 02074ECC 0110d6e5
    bl       sub_02074EAC             @ 02074ED0 f5ffffeb
    cmp      r0, #0                   @ 02074ED4 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02074ED8 f880bd08
    ldrb     r2, [r6, #2]             @ 02074EDC 0220d6e5
    ldrb     r1, [r6, #3]             @ 02074EE0 0310d6e5
    ldr      r3, [pc, #0x90]          @ 02074EE4 90309fe5
    add      r0, r6, #8               @ 02074EE8 080086e2
    add      r4, r1, r2, lsl #8       @ 02074EEC 024481e0
    smull    r2, r1, r3, r4           @ 02074EF0 9324c1e0
    add      r1, r1, r4, lsr #31      @ 02074EF4 a41f81e0
    mov      r2, #3                   @ 02074EF8 0320a0e3
    bl       sub_02074E54             @ 02074EFC d4ffffeb
    lsl      r0, r0, #0x10            @ 02074F00 0008a0e1
    lsrs     r0, r0, #0x10            @ 02074F04 2008b0e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02074F08 f880bd08
    strh     r0, [r7, #0x32]          @ 02074F0C b203c7e1
    ldrb     r5, [r6, #4]             @ 02074F10 0450d6e5
    ldrb     r3, [r6, #5]             @ 02074F14 0530d6e5
    ldrb     r2, [r6, #6]             @ 02074F18 0620d6e5
    ldrb     r0, [r6, #7]             @ 02074F1C 0700d6e5
    mov      r1, #0                   @ 02074F20 0010a0e3
    add      r3, r3, r5, lsl #8       @ 02074F24 053483e0
    add      r5, r0, r2, lsl #8       @ 02074F28 025480e0
    add      r0, r4, #8               @ 02074F2C 080084e2
    strb     r1, [r7, #0x30]          @ 02074F30 3010c7e5
    cmp      r5, #0x20                @ 02074F34 200055e3
    add      r4, r0, r3               @ 02074F38 034080e0
    blt      sub_02074F50             @ 02074F3C 030000ba
    add      r0, r6, r4               @ 02074F40 040086e0
    add      r1, r7, #0x34            @ 02074F44 341087e2
    mov      r2, #0x20                @ 02074F48 2020a0e3
    b        loc_02074F6C             @ 02074F4C 060000ea

@ ======================================================================
@ sub_02074F50  [arm]  addr=0x02074F50 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02074F50:
    .arm
    add      r0, r7, #0x34            @ 02074F50 340087e2
    rsb      r2, r5, #0x20            @ 02074F54 202065e2
    bl       mi_cpu_fill8             @ 02074F58 0a4cfeeb
    add      r1, r7, #0x54            @ 02074F5C 541087e2
    mov      r2, r5                   @ 02074F60 0520a0e1
    add      r0, r6, r4               @ 02074F64 040086e0
    sub      r1, r1, r5               @ 02074F68 051041e0
loc_02074F6C:
    bl       mi_cpu_copy8             @ 02074F6C 634cfeeb
    mov      r0, #1                   @ 02074F70 0100a0e3
    strb     r0, [r7, #0x455]         @ 02074F74 5504c7e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02074F78 f880bde8
    .word    0x55555556          @ 02074F7C

@ ======================================================================
@ sub_02074F80  [arm]  addr=0x02074F80 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02074EAC, mi_cpu_copy8, sub_02073E44, sub_02074E54
@   - Called from 0 known site(s)
@ ======================================================================
sub_02074F80:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02074F80 f8402de9
    mov      r7, r1                   @ 02074F84 0170a0e1
    mov      r4, r0                   @ 02074F88 0040a0e1
    ldrb     r0, [r7]                 @ 02074F8C 0000d7e5
    ldrb     r1, [r7, #1]             @ 02074F90 0110d7e5
    bl       sub_02074EAC             @ 02074F94 c4ffffeb
    cmp      r0, #0                   @ 02074F98 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02074F9C f880bd08
    mov      r5, #0x20                @ 02074FA0 2050a0e3
    mov      r2, r5                   @ 02074FA4 0520a0e1
    add      r0, r7, #2               @ 02074FA8 020087e2
    add      r1, r4, #0x34            @ 02074FAC 341084e2
    bl       mi_cpu_copy8             @ 02074FB0 524cfeeb
    ldrb     r6, [r7, #0x22]          @ 02074FB4 2260d7e5
    add      r7, r7, #0x23            @ 02074FB8 237087e2
    cmp      r6, #0x20                @ 02074FBC 200056e3
    movne    r0, #0                   @ 02074FC0 0000a013
    strbne   r0, [r4, #0x30]          @ 02074FC4 3000c415
    bne      loc_02074FE4             @ 02074FC8 0500001a
    mov      r0, r7                   @ 02074FCC 0700a0e1
    mov      r2, r5                   @ 02074FD0 0520a0e1
    add      r1, r4, #0x74            @ 02074FD4 741084e2
    bl       mi_cpu_copy8             @ 02074FD8 484cfeeb
    mov      r0, r4                   @ 02074FDC 0400a0e1
    bl       sub_02073E44             @ 02074FE0 97fbffeb
loc_02074FE4:
    add      r0, r7, r6               @ 02074FE4 060087e0
    ldrb     r1, [r0, #1]             @ 02074FE8 0110d0e5
    ldrb     r3, [r7, r6]             @ 02074FEC 0630d7e7
    add      r0, r0, #2               @ 02074FF0 020080e2
    mov      r2, #2                   @ 02074FF4 0220a0e3
    add      r1, r1, r3, lsl #8       @ 02074FF8 031481e0
    add      r1, r1, r1, lsr #31      @ 02074FFC a11f81e0
    asr      r1, r1, #1               @ 02075000 c110a0e1
    bl       sub_02074E54             @ 02075004 92ffffeb
    lsl      r0, r0, #0x10            @ 02075008 0008a0e1
    lsrs     r0, r0, #0x10            @ 0207500C 2008b0e1
    strh     r0, [r4, #0x32]          @ 02075010 b203c4e1
    movne    r0, #1                   @ 02075014 0100a013
    strbne   r0, [r4, #0x455]         @ 02075018 5504c415
    pop      {r3, r4, r5, r6, r7, pc} @ 0207501C f880bde8

@ ======================================================================
@ sub_02075020  [arm]  addr=0x02075020 size=0x240  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02078D64, sub_0207413C, sub_02078B48, sub_02074184, sub_02078158, sub_020782D0, sub_0207801C, sub_02077FEC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075020:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02075020 f84f2de9
    sub      sp, sp, #0x18            @ 02075024 18d04de2
    movs     sl, r2                   @ 02075028 02a0b0e1
    str      r0, [sp, #8]             @ 0207502C 08008de5
    ldrne    r0, [sl]                 @ 02075030 00009a15
    mov      fp, r1                   @ 02075034 01b0a0e1
    cmpne    r0, #0                   @ 02075038 00005013
    addeq    sp, sp, #0x18            @ 0207503C 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02075040 f88fbd08
    lsl      r0, r0, #1               @ 02075044 8000a0e1
    add      r0, r0, r0, lsr #31      @ 02075048 a00f80e0
    asr      r0, r0, #1               @ 0207504C c000a0e1
    add      r4, r0, #1               @ 02075050 014080e2
    mov      r0, #0x14                @ 02075054 1400a0e3
    mul      r0, r4, r0               @ 02075058 940000e0
    ldr      r1, [pc, #0x1f4]         @ 0207505C f4119fe5
    ldr      r1, [r1]                 @ 02075060 001091e5
    blx      r1                       @ 02075064 31ff2fe1
    movs     r5, r0                   @ 02075068 0050b0e1
    addeq    sp, sp, #0x18            @ 0207506C 18d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02075070 f88fbd08
    add      r6, r5, r4, lsl #1       @ 02075074 846085e0
    add      r7, r6, r4, lsl #1       @ 02075078 847086e0
    add      r1, r7, r4, lsl #1       @ 0207507C 841087e0
    str      r1, [sp, #0x10]          @ 02075080 10108de5
    add      r1, r1, r4, lsl #1       @ 02075084 841081e0
    add      r8, r1, r4, lsl #1       @ 02075088 848081e0
    str      r1, [sp, #0xc]           @ 0207508C 0c108de5
    ldr      r2, [sl]                 @ 02075090 00209ae5
    add      sb, r8, r4, lsl #1       @ 02075094 849088e0
    mov      r1, fp                   @ 02075098 0b10a0e1
    mov      r3, r4                   @ 0207509C 0430a0e1
    add      fp, sb, r4, lsl #1       @ 020750A0 84b089e0
    bl       sub_02078D64             @ 020750A4 2e0f00eb
    ldr      r1, [sl, #0x1c]          @ 020750A8 1c109ae5
    ldr      r2, [sl, #0x18]          @ 020750AC 18209ae5
    mov      r0, r6                   @ 020750B0 0600a0e1
    mov      r3, r4                   @ 020750B4 0430a0e1
    bl       sub_02078D64             @ 020750B8 290f00eb
    ldr      r1, [sl, #0xc]           @ 020750BC 0c109ae5
    ldr      r2, [sl, #8]             @ 020750C0 08209ae5
    mov      r0, r8                   @ 020750C4 0800a0e1
    mov      r3, r4                   @ 020750C8 0430a0e1
    bl       sub_02078D64             @ 020750CC 240f00eb
    bl       sub_0207413C             @ 020750D0 19fcffeb
    str      r0, [sp, #0x14]          @ 020750D4 14008de5
    ldr      r0, [sp, #0x10]          @ 020750D8 10009de5
    str      r8, [sp]                 @ 020750DC 00808de5
    mov      r1, r5                   @ 020750E0 0510a0e1
    mov      r2, r6                   @ 020750E4 0620a0e1
    mov      r3, r4                   @ 020750E8 0430a0e1
    bl       sub_02078B48             @ 020750EC 950e00eb
    ldr      r1, [sl, #0x24]          @ 020750F0 24109ae5
    ldr      r2, [sl, #0x20]          @ 020750F4 20209ae5
    mov      r0, r6                   @ 020750F8 0600a0e1
    mov      r3, r4                   @ 020750FC 0430a0e1
    bl       sub_02078D64             @ 02075100 170f00eb
    ldr      r1, [sl, #0x14]          @ 02075104 14109ae5
    ldr      r2, [sl, #0x10]          @ 02075108 10209ae5
    mov      r0, r8                   @ 0207510C 0800a0e1
    mov      r3, r4                   @ 02075110 0430a0e1
    bl       sub_02078D64             @ 02075114 120f00eb
    ldr      r0, [sp, #0xc]           @ 02075118 0c009de5
    mov      r1, r5                   @ 0207511C 0510a0e1
    mov      r2, r6                   @ 02075120 0620a0e1
    mov      r3, r4                   @ 02075124 0430a0e1
    str      r8, [sp]                 @ 02075128 00808de5
    bl       sub_02078B48             @ 0207512C 850e00eb
    ldr      r0, [sp, #0x14]          @ 02075130 14009de5
    bl       sub_02074184             @ 02075134 12fcffeb
    ldr      r1, [sp, #0x10]          @ 02075138 10109de5
    ldr      r2, [sp, #0xc]           @ 0207513C 0c209de5
    mov      r0, r5                   @ 02075140 0500a0e1
    mov      r3, r4                   @ 02075144 0430a0e1
    bl       sub_02078158             @ 02075148 020c00eb
    ldr      r1, [sl, #0x2c]          @ 0207514C 2c109ae5
    ldr      r2, [sl, #0x28]          @ 02075150 28209ae5
    mov      r0, r6                   @ 02075154 0600a0e1
    mov      r3, r4                   @ 02075158 0430a0e1
    bl       sub_02078D64             @ 0207515C 000f00eb
    mov      r0, r7                   @ 02075160 0700a0e1
    mov      r1, r5                   @ 02075164 0510a0e1
    mov      r2, r6                   @ 02075168 0620a0e1
    mov      r3, r4                   @ 0207516C 0430a0e1
    bl       sub_020782D0             @ 02075170 560c00eb
    ldr      r1, [sl, #0x14]          @ 02075174 14109ae5
    ldr      r2, [sl, #0x10]          @ 02075178 10209ae5
    mov      r0, r6                   @ 0207517C 0600a0e1
    mov      r3, r4                   @ 02075180 0430a0e1
    bl       sub_02078D64             @ 02075184 f60e00eb
    mov      r0, r5                   @ 02075188 0500a0e1
    mov      r1, r7                   @ 0207518C 0710a0e1
    mov      r2, r6                   @ 02075190 0620a0e1
    mov      r3, r4                   @ 02075194 0430a0e1
    bl       sub_020782D0             @ 02075198 4c0c00eb
    ldr      r2, [sp, #0xc]           @ 0207519C 0c209de5
    mov      r0, r7                   @ 020751A0 0700a0e1
    mov      r1, r5                   @ 020751A4 0510a0e1
    mov      r3, r4                   @ 020751A8 0430a0e1
    bl       sub_0207801C             @ 020751AC 9a0b00eb
    ldr      r1, [sl, #4]             @ 020751B0 04109ae5
    ldr      r2, [sl]                 @ 020751B4 00209ae5
    mov      r0, r6                   @ 020751B8 0600a0e1
    mov      r3, r4                   @ 020751BC 0430a0e1
    bl       sub_02078D64             @ 020751C0 e70e00eb
    mov      r0, r7                   @ 020751C4 0700a0e1
    mov      r1, r4                   @ 020751C8 0410a0e1
    bl       sub_02077FEC             @ 020751CC 860b00eb
    cmp      r0, #0                   @ 020751D0 000050e3
    bge      loc_02075214             @ 020751D4 0e0000aa
    mov      r0, r7                   @ 020751D8 0700a0e1
    mov      r1, r4                   @ 020751DC 0410a0e1
    bl       sub_02078118             @ 020751E0 cc0b00eb
    mov      r1, r7                   @ 020751E4 0710a0e1
    mov      r2, r6                   @ 020751E8 0620a0e1
    mov      r3, sb                   @ 020751EC 0930a0e1
    mov      r0, #0                   @ 020751F0 0000a0e3
    stm      sp, {r4, fp}             @ 020751F4 10088de8
    bl       sub_02078570             @ 020751F8 dc0c00eb
    mov      r0, sb                   @ 020751FC 0900a0e1
    mov      r1, r6                   @ 02075200 0610a0e1
    mov      r2, sb                   @ 02075204 0920a0e1
    mov      r3, r4                   @ 02075208 0430a0e1
    bl       sub_02078158             @ 0207520C d10b00eb
    b        loc_0207522C             @ 02075210 050000ea
loc_02075214:
    mov      r1, r7                   @ 02075214 0710a0e1
    mov      r2, r6                   @ 02075218 0620a0e1
    mov      r3, sb                   @ 0207521C 0930a0e1
    mov      r0, #0                   @ 02075220 0000a0e3
    stm      sp, {r4, fp}             @ 02075224 10088de8
    bl       sub_02078570             @ 02075228 d00c00eb
loc_0207522C:
    ldr      r0, [sp, #8]             @ 0207522C 08009de5
    mov      r1, sb                   @ 02075230 0910a0e1
    mov      r3, r4                   @ 02075234 0430a0e1
    mov      r2, #0x30                @ 02075238 3020a0e3
    bl       sub_02078DC0             @ 0207523C df0e00eb
    ldr      r1, [pc, #0x14]          @ 02075240 14109fe5
    mov      r0, r5                   @ 02075244 0500a0e1
    ldr      r1, [r1]                 @ 02075248 001091e5
    blx      r1                       @ 0207524C 31ff2fe1
    add      sp, sp, #0x18            @ 02075250 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02075254 f88fbde8
    .word    0x02164F9C          @ 02075258
    .word    0x02164FCC          @ 0207525C

@ ======================================================================
@ sub_02075260  [arm]  addr=0x02075260 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077D3C, strlen, sub_02077D90, sub_02077E48, sub_02077490, sub_020774D8, sub_02077590
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075260:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02075260 f0402de9
    sub      sp, sp, #0x14            @ 02075264 14d04de2
    mov      r6, r2                   @ 02075268 0260a0e1
    mov      r7, r0                   @ 0207526C 0070a0e1
    mov      r4, r1                   @ 02075270 0140a0e1
    add      r0, r6, #0x348           @ 02075274 d20f86e2
    bl       sub_02077D3C             @ 02075278 af0a00eb
    mov      r0, r4                   @ 0207527C 0400a0e1
    bl       strlen                   @ 02075280 dca5feeb
    mov      r2, r0                   @ 02075284 0020a0e1
    mov      r1, r4                   @ 02075288 0410a0e1
    add      r0, r6, #0x348           @ 0207528C d20f86e2
    bl       sub_02077D90             @ 02075290 be0a00eb
    mov      r5, #0x30                @ 02075294 3050a0e3
    add      r0, r6, #0x348           @ 02075298 d20f86e2
    mov      r1, r6                   @ 0207529C 0610a0e1
    mov      r2, r5                   @ 020752A0 0520a0e1
    bl       sub_02077D90             @ 020752A4 b90a00eb
    add      r0, r6, #0x348           @ 020752A8 d20f86e2
    add      r1, r6, #0x34            @ 020752AC 341086e2
    mov      r2, #0x40                @ 020752B0 4020a0e3
    bl       sub_02077D90             @ 020752B4 b50a00eb
    add      r4, sp, #0               @ 020752B8 00408de2
    add      r0, r6, #0x348           @ 020752BC d20f86e2
    mov      r1, r4                   @ 020752C0 0410a0e1
    bl       sub_02077E48             @ 020752C4 df0a00eb
    add      r0, r6, #0x3fc           @ 020752C8 ff0f86e2
    bl       sub_02077490             @ 020752CC 6f0800eb
    mov      r2, r5                   @ 020752D0 0520a0e1
    add      r0, r6, #0x3fc           @ 020752D4 ff0f86e2
    mov      r1, r6                   @ 020752D8 0610a0e1
    bl       sub_020774D8             @ 020752DC 7d0800eb
    mov      r1, r4                   @ 020752E0 0410a0e1
    add      r0, r6, #0x3fc           @ 020752E4 ff0f86e2
    mov      r2, #0x14                @ 020752E8 1420a0e3
    bl       sub_020774D8             @ 020752EC 790800eb
    add      r0, r6, #0x3fc           @ 020752F0 ff0f86e2
    mov      r1, r7                   @ 020752F4 0710a0e1
    bl       sub_02077590             @ 020752F8 a40800eb
    add      sp, sp, #0x14            @ 020752FC 14d08de2
    pop      {r4, r5, r6, r7, pc}     @ 02075300 f080bde8

@ ======================================================================
@ sub_02075304  [arm]  addr=0x02075304 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02075260, mi_cpu_copy8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02075304:
    .arm
    push     {r3, r4, r5, lr}         @ 02075304 38402de9
    sub      sp, sp, #0x30            @ 02075308 30d04de2
    mov      r5, r0                   @ 0207530C 0050a0e1
    add      r4, sp, #0               @ 02075310 00408de2
    ldr      r1, [pc, #0x40]          @ 02075314 40109fe5 | ptr 0x021518B0
    mov      r0, r4                   @ 02075318 0400a0e1
    mov      r2, r5                   @ 0207531C 0520a0e1
    bl       sub_02075260             @ 02075320 ceffffeb
    ldr      r1, [pc, #0x34]          @ 02075324 34109fe5 | ptr 0x021518B4
    add      r0, sp, #0x10            @ 02075328 10008de2
    mov      r2, r5                   @ 0207532C 0520a0e1
    bl       sub_02075260             @ 02075330 caffffeb
    ldr      r1, [pc, #0x28]          @ 02075334 28109fe5 | ptr 0x021518B8
    add      r0, sp, #0x20            @ 02075338 20008de2
    mov      r2, r5                   @ 0207533C 0520a0e1
    bl       sub_02075260             @ 02075340 c6ffffeb
    mov      r0, r4                   @ 02075344 0400a0e1
    mov      r1, r5                   @ 02075348 0510a0e1
    mov      r2, #0x30                @ 0207534C 3020a0e3
    bl       mi_cpu_copy8             @ 02075350 6a4bfeeb
    add      sp, sp, #0x30            @ 02075354 30d08de2
    pop      {r3, r4, r5, pc}         @ 02075358 3880bde8
    .word    0x021518B0          @ 0207535C
    .word    0x021518B4          @ 02075360
    .word    0x021518B8          @ 02075364

@ ======================================================================
@ sub_02075368  [arm]  addr=0x02075368 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02075490, sub_02077D3C, sub_02075414
@   - Called from 2 known site(s)
@ ======================================================================
sub_02075368:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02075368 f84f2de9
    sub      sp, sp, #0x20            @ 0207536C 20d04de2
    mov      sl, r0                   @ 02075370 00a0a0e1
    ldrh     r0, [sl, #0x32]          @ 02075374 b203dae1
    cmp      r0, #4                   @ 02075378 040050e3
    beq      loc_0207539C             @ 0207537C 0600000a
    cmp      r0, #5                   @ 02075380 050050e3
    moveq    r0, #0x14                @ 02075384 1400a003
    streq    r0, [sp, #4]             @ 02075388 04008d05
    moveq    r0, #0x10                @ 0207538C 1000a003
    streq    r0, [sp]                 @ 02075390 00008d05
    moveq    r2, #0                   @ 02075394 0020a003
    b        loc_020753AC             @ 02075398 030000ea
loc_0207539C:
    mov      r0, #0x10                @ 0207539C 1000a0e3
    str      r0, [sp, #4]             @ 020753A0 04008de5
    str      r0, [sp]                 @ 020753A4 00008de5
    mov      r2, #0                   @ 020753A8 0020a0e3
loc_020753AC:
    ldr      r1, [sp, #4]             @ 020753AC 04109de5
    ldr      r0, [sp]                 @ 020753B0 00009de5
    mov      r7, #0                   @ 020753B4 0070a0e3
    add      r0, r1, r0               @ 020753B8 000081e0
    add      r0, r2, r0               @ 020753BC 000082e0
    lsl      sb, r0, #1               @ 020753C0 8090a0e1
    cmp      sb, #0                   @ 020753C4 000059e3
    ble      sub_02075490             @ 020753C8 300000da
    add      fp, sl, #0x74            @ 020753CC 74b08ae2
    add      r5, sp, #8               @ 020753D0 08508de2
    mov      r4, #1                   @ 020753D4 0140a0e3
loc_020753D8:
    add      r0, sl, #0x348           @ 020753D8 d20f8ae2
    bl       sub_02077D3C             @ 020753DC 560a00eb
    add      r0, r7, #0x41            @ 020753E0 410087e2
    add      r6, r7, #1               @ 020753E4 016087e2
    strb     r0, [sp, #8]             @ 020753E8 0800cde5
    cmp      r6, #0                   @ 020753EC 000056e3
    mov      r8, #0                   @ 020753F0 0080a0e3
    ble      sub_02075414             @ 020753F4 060000da

@ ======================================================================
@ sub_020753F8  [arm]  addr=0x020753F8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077D90, sub_020753F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020753F8:
    .arm
    add      r0, sl, #0x348           @ 020753F8 d20f8ae2
    mov      r1, r5                   @ 020753FC 0510a0e1
    mov      r2, r4                   @ 02075400 0420a0e1
    bl       sub_02077D90             @ 02075404 610a00eb
    add      r8, r8, #1               @ 02075408 018088e2
    cmp      r8, r6                   @ 0207540C 060058e1
    blt      sub_020753F8             @ 02075410 f8ffffba

@ ======================================================================
@ sub_02075414  [arm]  addr=0x02075414 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077D90, sub_02077E48, sub_02077490, sub_020774D8, sub_02077590
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075414:
    .arm
    mov      r1, sl                   @ 02075414 0a10a0e1
    add      r0, sl, #0x348           @ 02075418 d20f8ae2
    mov      r2, #0x30                @ 0207541C 3020a0e3
    bl       sub_02077D90             @ 02075420 5a0a00eb
    add      r0, sl, #0x348           @ 02075424 d20f8ae2
    add      r1, sl, #0x54            @ 02075428 54108ae2
    mov      r2, #0x20                @ 0207542C 2020a0e3
    bl       sub_02077D90             @ 02075430 560a00eb
    add      r0, sl, #0x348           @ 02075434 d20f8ae2
    add      r1, sl, #0x34            @ 02075438 34108ae2
    mov      r2, #0x20                @ 0207543C 2020a0e3
    bl       sub_02077D90             @ 02075440 520a00eb
    add      r0, sl, #0x348           @ 02075444 d20f8ae2
    add      r1, sp, #9               @ 02075448 09108de2
    bl       sub_02077E48             @ 0207544C 7d0a00eb
    add      r0, sl, #0x3fc           @ 02075450 ff0f8ae2
    bl       sub_02077490             @ 02075454 0d0800eb
    add      r0, sl, #0x3fc           @ 02075458 ff0f8ae2
    mov      r1, sl                   @ 0207545C 0a10a0e1
    mov      r2, #0x30                @ 02075460 3020a0e3
    bl       sub_020774D8             @ 02075464 1b0800eb
    add      r0, sl, #0x3fc           @ 02075468 ff0f8ae2
    add      r1, sp, #9               @ 0207546C 09108de2
    mov      r2, #0x14                @ 02075470 1420a0e3
    bl       sub_020774D8             @ 02075474 170800eb
    add      r0, sl, #0x3fc           @ 02075478 ff0f8ae2
    add      r1, fp, r7, lsl #4       @ 0207547C 07128be0
    bl       sub_02077590             @ 02075480 420800eb
    add      r7, r7, #1               @ 02075484 017087e2
    cmp      sb, r7, lsl #4           @ 02075488 070259e1
    bgt      loc_020753D8             @ 0207548C d1ffffca

@ ======================================================================
@ sub_02075490  [arm]  addr=0x02075490 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077EE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075490:
    .arm
    ldrb     r0, [sl, #0x454]         @ 02075490 5404dae5
    add      r4, sl, #0x74            @ 02075494 74408ae2
    cmp      r0, #0                   @ 02075498 000050e3
    beq      loc_020754CC             @ 0207549C 0a00000a
    ldr      r0, [sp, #4]             @ 020754A0 04009de5
    str      r4, [sl, #0x1d4]         @ 020754A4 d4418ae5
    add      r2, r4, r0               @ 020754A8 002084e0
    add      r3, r4, r0, lsl #1       @ 020754AC 803084e0
    add      r1, r2, r0               @ 020754B0 001082e0
    ldr      r0, [sp]                 @ 020754B4 00009de5
    str      r3, [sl, #0x1d8]         @ 020754B8 d8318ae5
    add      r0, r1, r0               @ 020754BC 000081e0
    str      r2, [sl, #0xbc]          @ 020754C0 bc208ae5
    str      r0, [sl, #0xc0]          @ 020754C4 c0008ae5
    b        loc_020754F4             @ 020754C8 090000ea
loc_020754CC:
    ldr      r0, [sp, #4]             @ 020754CC 04009de5
    str      r4, [sl, #0xbc]          @ 020754D0 bc408ae5
    add      r2, r4, r0               @ 020754D4 002084e0
    add      r3, r4, r0, lsl #1       @ 020754D8 803084e0
    add      r1, r2, r0               @ 020754DC 001082e0
    ldr      r0, [sp]                 @ 020754E0 00009de5
    str      r3, [sl, #0xc0]          @ 020754E4 c0308ae5
    add      r0, r1, r0               @ 020754E8 000081e0
    str      r2, [sl, #0x1d4]         @ 020754EC d4218ae5
    str      r0, [sl, #0x1d8]         @ 020754F0 d8018ae5
loc_020754F4:
    mov      r4, #0x10                @ 020754F4 1040a0e3
    ldr      r1, [sl, #0x1d8]         @ 020754F8 d8119ae5
    mov      r2, r4                   @ 020754FC 0420a0e1
    add      r0, sl, #0x1e0           @ 02075500 1e0e8ae2
    bl       sub_02077EE0             @ 02075504 750a00eb
    ldr      r1, [sl, #0xc0]          @ 02075508 c0109ae5
    mov      r2, r4                   @ 0207550C 0420a0e1
    add      r0, sl, #0xc8            @ 02075510 c8008ae2
    bl       sub_02077EE0             @ 02075514 710a00eb
    add      sp, sp, #0x20            @ 02075518 20d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0207551C f88fbde8

@ ======================================================================
@ timer_02075520  [arm]  addr=0x02075520 size=0x3C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02075020, sub_02075304, timer_02073F80, sub_02075368
@   - Called from 0 known site(s)
@ ======================================================================
timer_02075520:
    .arm
    push     {r4, lr}                 @ 02075520 10402de9
    mov      r4, r0                   @ 02075524 0040a0e1
    ldr      r2, [r4, #0x81c]         @ 02075528 1c2894e5
    bl       sub_02075020             @ 0207552C bbfeffeb
    mov      r0, r4                   @ 02075530 0400a0e1
    bl       sub_02075304             @ 02075534 72ffffeb
    mov      r1, #0                   @ 02075538 0010a0e3
    mov      r0, r4                   @ 0207553C 0400a0e1
    mov      r2, r1                   @ 02075540 0120a0e1
    bl       timer_02073F80           @ 02075544 8dfaffeb
    mov      r0, r4                   @ 02075548 0400a0e1
    bl       sub_02075368             @ 0207554C 85ffffeb
    mov      r0, #5                   @ 02075550 0500a0e3
    strb     r0, [r4, #0x455]         @ 02075554 5504c4e5
    pop      {r4, pc}                 @ 02075558 1080bde8

@ ======================================================================
@ sub_0207555C  [arm]  addr=0x0207555C size=0xDC  category=unknown
@   - References strings: "SRVR" | "CLNT"
@   - Calls: sub_020774D8, mi_cpu_fill8, sub_02077590, sub_02077490
@   - Called from 2 known site(s)
@ ======================================================================
sub_0207555C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0207555C f8402de9
    sub      sp, sp, #0x30            @ 02075560 30d04de2
    mov      r7, r0                   @ 02075564 0070a0e1
    ldrb     r0, [r7, #0x454]         @ 02075568 5404d7e5
    mov      r6, r1                   @ 0207556C 0160a0e1
    teq      r0, r2                   @ 02075570 020030e1
    mov      r2, #4                   @ 02075574 0420a0e3
    beq      loc_02075584             @ 02075578 0100000a
    ldr      r1, [pc, #0xac]          @ 0207557C ac109fe5 | string "SRVR"
    b        loc_02075588             @ 02075580 000000ea
loc_02075584:
    ldr      r1, [pc, #0xa8]          @ 02075584 a8109fe5 | string "CLNT"
loc_02075588:
    add      r0, r7, #0x3a4           @ 02075588 e90f87e2
    bl       sub_020774D8             @ 0207558C d10700eb
    mov      r5, #0x30                @ 02075590 3050a0e3
    mov      r1, r7                   @ 02075594 0710a0e1
    mov      r2, r5                   @ 02075598 0520a0e1
    add      r0, r7, #0x3a4           @ 0207559C e90f87e2
    bl       sub_020774D8             @ 020755A0 cc0700eb
    add      r4, sp, #0               @ 020755A4 00408de2
    mov      r2, r5                   @ 020755A8 0520a0e1
    mov      r0, r4                   @ 020755AC 0400a0e1
    mov      r1, #0x36                @ 020755B0 3610a0e3
    bl       mi_cpu_fill8             @ 020755B4 734afeeb
    mov      r1, r4                   @ 020755B8 0410a0e1
    mov      r2, r5                   @ 020755BC 0520a0e1
    add      r0, r7, #0x3a4           @ 020755C0 e90f87e2
    bl       sub_020774D8             @ 020755C4 c30700eb
    mov      r1, r6                   @ 020755C8 0610a0e1
    add      r0, r7, #0x3a4           @ 020755CC e90f87e2
    bl       sub_02077590             @ 020755D0 ee0700eb
    add      r0, r7, #0x3a4           @ 020755D4 e90f87e2
    bl       sub_02077490             @ 020755D8 ac0700eb
    add      r0, r7, #0x3a4           @ 020755DC e90f87e2
    mov      r1, r7                   @ 020755E0 0710a0e1
    mov      r2, r5                   @ 020755E4 0520a0e1
    bl       sub_020774D8             @ 020755E8 ba0700eb
    mov      r0, r4                   @ 020755EC 0400a0e1
    mov      r1, #0x5c                @ 020755F0 5c10a0e3
    mov      r2, r5                   @ 020755F4 0520a0e1
    bl       mi_cpu_fill8             @ 020755F8 624afeeb
    mov      r1, r4                   @ 020755FC 0410a0e1
    mov      r2, r5                   @ 02075600 0520a0e1
    add      r0, r7, #0x3a4           @ 02075604 e90f87e2
    bl       sub_020774D8             @ 02075608 b20700eb
    add      r0, r7, #0x3a4           @ 0207560C e90f87e2
    mov      r1, r6                   @ 02075610 0610a0e1
    mov      r2, #0x10                @ 02075614 1020a0e3
    bl       sub_020774D8             @ 02075618 ae0700eb
    add      r0, r7, #0x3a4           @ 0207561C e90f87e2
    mov      r1, r6                   @ 02075620 0610a0e1
    bl       sub_02077590             @ 02075624 d90700eb
    add      sp, sp, #0x30            @ 02075628 30d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0207562C f880bde8
    .word    0x021518BC          @ 02075630 | ptr to string "SRVR"
    .word    0x021518C4          @ 02075634 | ptr to string "CLNT"

@ ======================================================================
@ sub_02075638  [arm]  addr=0x02075638 size=0xE0  category=unknown
@   - References strings: "SRVR" | "CLNT"
@   - Calls: sub_02077D90, mi_cpu_fill8, sub_02077E48, sub_02077D3C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02075638:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02075638 f0412de9
    sub      sp, sp, #0x28            @ 0207563C 28d04de2
    mov      r8, r0                   @ 02075640 0080a0e1
    ldrb     r0, [r8, #0x454]         @ 02075644 5404d8e5
    mov      r7, r1                   @ 02075648 0170a0e1
    teq      r0, r2                   @ 0207564C 020030e1
    mov      r2, #4                   @ 02075650 0420a0e3
    beq      loc_02075660             @ 02075654 0100000a
    ldr      r1, [pc, #0xb0]          @ 02075658 b0109fe5 | string "SRVR"
    b        loc_02075664             @ 0207565C 000000ea
loc_02075660:
    ldr      r1, [pc, #0xac]          @ 02075660 ac109fe5 | string "CLNT"
loc_02075664:
    add      r0, r8, #0x2ec           @ 02075664 bb0f88e2
    bl       sub_02077D90             @ 02075668 c80900eb
    mov      r6, #0x30                @ 0207566C 3060a0e3
    mov      r1, r8                   @ 02075670 0810a0e1
    mov      r2, r6                   @ 02075674 0620a0e1
    add      r0, r8, #0x2ec           @ 02075678 bb0f88e2
    bl       sub_02077D90             @ 0207567C c30900eb
    add      r5, sp, #0               @ 02075680 00508de2
    mov      r4, #0x28                @ 02075684 2840a0e3
    mov      r0, r5                   @ 02075688 0500a0e1
    mov      r2, r4                   @ 0207568C 0420a0e1
    mov      r1, #0x36                @ 02075690 3610a0e3
    bl       mi_cpu_fill8             @ 02075694 3b4afeeb
    mov      r1, r5                   @ 02075698 0510a0e1
    mov      r2, r4                   @ 0207569C 0420a0e1
    add      r0, r8, #0x2ec           @ 020756A0 bb0f88e2
    bl       sub_02077D90             @ 020756A4 b90900eb
    add      r0, r8, #0x2ec           @ 020756A8 bb0f88e2
    mov      r1, r7                   @ 020756AC 0710a0e1
    bl       sub_02077E48             @ 020756B0 e40900eb
    add      r0, r8, #0x2ec           @ 020756B4 bb0f88e2
    bl       sub_02077D3C             @ 020756B8 9f0900eb
    mov      r2, r6                   @ 020756BC 0620a0e1
    add      r0, r8, #0x2ec           @ 020756C0 bb0f88e2
    mov      r1, r8                   @ 020756C4 0810a0e1
    bl       sub_02077D90             @ 020756C8 b00900eb
    mov      r0, r5                   @ 020756CC 0500a0e1
    mov      r1, #0x5c                @ 020756D0 5c10a0e3
    mov      r2, r4                   @ 020756D4 0420a0e1
    bl       mi_cpu_fill8             @ 020756D8 2a4afeeb
    mov      r1, r5                   @ 020756DC 0510a0e1
    mov      r2, r4                   @ 020756E0 0420a0e1
    add      r0, r8, #0x2ec           @ 020756E4 bb0f88e2
    bl       sub_02077D90             @ 020756E8 a80900eb
    add      r0, r8, #0x2ec           @ 020756EC bb0f88e2
    mov      r1, r7                   @ 020756F0 0710a0e1
    mov      r2, #0x14                @ 020756F4 1420a0e3
    bl       sub_02077D90             @ 020756F8 a40900eb
    add      r0, r8, #0x2ec           @ 020756FC bb0f88e2
    mov      r1, r7                   @ 02075700 0710a0e1
    bl       sub_02077E48             @ 02075704 cf0900eb
    add      sp, sp, #0x28            @ 02075708 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0207570C f081bde8
    .word    0x021518BC          @ 02075710 | ptr to string "SRVR"
    .word    0x021518C4          @ 02075714 | ptr to string "CLNT"

@ ======================================================================
@ sub_02075718  [arm]  addr=0x02075718 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, sub_0207555C, strlen_0201C66C, sub_02075638
@   - Called from 0 known site(s)
@ ======================================================================
sub_02075718:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02075718 f8412de9
    sub      sp, sp, #0x14            @ 0207571C 14d04de2
    mov      r4, r0                   @ 02075720 0040a0e1
    mov      r5, #0x58                @ 02075724 5850a0e3
    mov      r8, r1                   @ 02075728 0180a0e1
    mov      r2, r5                   @ 0207572C 0520a0e1
    add      r0, r4, #0x3a4           @ 02075730 e90f84e2
    add      r1, r4, #0x3fc           @ 02075734 ff1f84e2
    bl       mi_cpu_copy8             @ 02075738 704afeeb
    add      r7, sp, #0               @ 0207573C 00708de2
    mov      r6, #1                   @ 02075740 0160a0e3
    mov      r0, r4                   @ 02075744 0400a0e1
    mov      r1, r7                   @ 02075748 0710a0e1
    mov      r2, r6                   @ 0207574C 0620a0e1
    bl       sub_0207555C             @ 02075750 81ffffeb
    mov      r2, r5                   @ 02075754 0520a0e1
    add      r0, r4, #0x3fc           @ 02075758 ff0f84e2
    add      r1, r4, #0x3a4           @ 0207575C e91f84e2
    bl       mi_cpu_copy8             @ 02075760 664afeeb
    mov      r0, r8                   @ 02075764 0800a0e1
    mov      r1, r7                   @ 02075768 0710a0e1
    mov      r2, #0x10                @ 0207576C 1020a0e3
    bl       strlen_0201C66C          @ 02075770 bd9bfeeb
    cmp      r0, #0                   @ 02075774 000050e3
    movne    r0, #9                   @ 02075778 0900a013
    addne    sp, sp, #0x14            @ 0207577C 14d08d12
    strbne   r0, [r4, #0x455]         @ 02075780 5504c415
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 02075784 f881bd18
    mov      r5, #0x5c                @ 02075788 5c50a0e3
    mov      r2, r5                   @ 0207578C 0520a0e1
    add      r0, r4, #0x2ec           @ 02075790 bb0f84e2
    add      r1, r4, #0x348           @ 02075794 d21f84e2
    bl       mi_cpu_copy8             @ 02075798 584afeeb
    mov      r0, r4                   @ 0207579C 0400a0e1
    mov      r1, r7                   @ 020757A0 0710a0e1
    mov      r2, r6                   @ 020757A4 0620a0e1
    bl       sub_02075638             @ 020757A8 a2ffffeb
    mov      r2, r5                   @ 020757AC 0520a0e1
    add      r0, r4, #0x348           @ 020757B0 d20f84e2
    add      r1, r4, #0x2ec           @ 020757B4 bb1f84e2
    bl       mi_cpu_copy8             @ 020757B8 504afeeb
    mov      r1, r7                   @ 020757BC 0710a0e1
    add      r0, r8, #0x10            @ 020757C0 100088e2
    mov      r2, #0x14                @ 020757C4 1420a0e3
    bl       strlen_0201C66C          @ 020757C8 a79bfeeb
    cmp      r0, #0                   @ 020757CC 000050e3
    movne    r0, #9                   @ 020757D0 0900a013
    strbne   r0, [r4, #0x455]         @ 020757D4 5504c415
    moveq    r0, #6                   @ 020757D8 0600a003
    strbeq   r0, [r4, #0x455]         @ 020757DC 5504c405
    add      sp, sp, #0x14            @ 020757E0 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020757E4 f881bde8

@ ======================================================================
@ memcpy_020757E8  [arm]  addr=0x020757E8 size=0x24  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_020757E8:
    .arm
    mov      r2, #8                   @ 020757E8 0820a0e3
loc_020757EC:
    ldrb     r1, [r0, #-1]!           @ 020757EC 011070e5
    add      r1, r1, #1               @ 020757F0 011081e2
    ands     r1, r1, #0xff            @ 020757F4 ff1011e2
    strb     r1, [r0]                 @ 020757F8 0010c0e5
    bxne     lr                       @ 020757FC 1eff2f11
    subs     r2, r2, #1               @ 02075800 012052e2
    bne      loc_020757EC             @ 02075804 f8ffff1a
    bx       lr                       @ 02075808 1eff2fe1

@ ======================================================================
@ sub_0207580C  [arm]  addr=0x0207580C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077F58
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207580C:
    .arm
    push     {r4, lr}                 @ 0207580C 10402de9
    add      r0, r0, #0x1e0           @ 02075810 1e0e80e2
    mov      r4, r2                   @ 02075814 0240a0e1
    bl       sub_02077F58             @ 02075818 ce0900eb
    mov      r0, r4                   @ 0207581C 0400a0e1
    pop      {r4, pc}                 @ 02075820 1080bde8

@ ======================================================================
@ sub_02075824  [arm]  addr=0x02075824 size=0x248  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207580C, sub_02077490, sub_020774D8, mi_cpu_fill8, sub_02077590, sub_02077D3C, sub_02077D90, sub_02077E48 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075824:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02075824 f8472de9
    sub      sp, sp, #0x44            @ 02075828 44d04de2
    mov      r6, r1                   @ 0207582C 0160a0e1
    ldrb     r3, [r6, #3]             @ 02075830 0330d6e5
    ldrb     r2, [r6, #4]             @ 02075834 0420d6e5
    mov      r7, r0                   @ 02075838 0070a0e1
    add      r1, r6, #5               @ 0207583C 051086e2
    add      r2, r2, r3, lsl #8       @ 02075840 032482e0
    bl       sub_0207580C             @ 02075844 f0ffffeb
    ldrh     r1, [r7, #0x32]          @ 02075848 b213d7e1
    mov      r4, r0                   @ 0207584C 0040a0e1
    cmp      r1, #4                   @ 02075850 040051e3
    beq      loc_02075864             @ 02075854 0200000a
    cmp      r1, #5                   @ 02075858 050051e3
    beq      loc_02075950             @ 0207585C 3b00000a
    b        loc_02075A38             @ 02075860 740000ea
loc_02075864:
    sub      r4, r4, #0x10            @ 02075864 104044e2
    asr      r0, r4, #8               @ 02075868 4404a0e1
    strb     r0, [r6, #3]             @ 0207586C 0300c6e5
    strb     r4, [r6, #4]             @ 02075870 0440c6e5
    add      r0, r7, #0x3fc           @ 02075874 ff0f87e2
    bl       sub_02077490             @ 02075878 040700eb
    mov      r5, #0x10                @ 0207587C 1050a0e3
    ldr      r1, [r7, #0x1d4]         @ 02075880 d41197e5
    mov      r2, r5                   @ 02075884 0520a0e1
    add      r0, r7, #0x3fc           @ 02075888 ff0f87e2
    bl       sub_020774D8             @ 0207588C 110700eb
    add      sl, sp, #0               @ 02075890 00a08de2
    mov      sb, #0x30                @ 02075894 3090a0e3
    mov      r0, sl                   @ 02075898 0a00a0e1
    mov      r1, #0x36                @ 0207589C 3610a0e3
    mov      r2, sb                   @ 020758A0 0920a0e1
    bl       mi_cpu_fill8             @ 020758A4 b749feeb
    add      r0, r7, #0x3fc           @ 020758A8 ff0f87e2
    mov      r1, sl                   @ 020758AC 0a10a0e1
    mov      r2, sb                   @ 020758B0 0920a0e1
    bl       sub_020774D8             @ 020758B4 070700eb
    add      r0, r7, #0x3fc           @ 020758B8 ff0f87e2
    add      r1, r7, #0x2e4           @ 020758BC b91f87e2
    mov      r2, #8                   @ 020758C0 0820a0e3
    bl       sub_020774D8             @ 020758C4 030700eb
    add      r0, r7, #0x3fc           @ 020758C8 ff0f87e2
    mov      r1, r6                   @ 020758CC 0610a0e1
    mov      r2, #1                   @ 020758D0 0120a0e3
    bl       sub_020774D8             @ 020758D4 ff0600eb
    add      r0, r7, #0x3fc           @ 020758D8 ff0f87e2
    add      r1, r6, #3               @ 020758DC 031086e2
    add      r2, r4, #2               @ 020758E0 022084e2
    bl       sub_020774D8             @ 020758E4 fb0600eb
    add      r8, sp, #0x30            @ 020758E8 30808de2
    add      r0, r7, #0x3fc           @ 020758EC ff0f87e2
    mov      r1, r8                   @ 020758F0 0810a0e1
    bl       sub_02077590             @ 020758F4 250700eb
    add      r0, r7, #0x3fc           @ 020758F8 ff0f87e2
    bl       sub_02077490             @ 020758FC e30600eb
    ldr      r1, [r7, #0x1d4]         @ 02075900 d41197e5
    add      r0, r7, #0x3fc           @ 02075904 ff0f87e2
    mov      r2, r5                   @ 02075908 0520a0e1
    bl       sub_020774D8             @ 0207590C f10600eb
    mov      r0, sl                   @ 02075910 0a00a0e1
    mov      r1, #0x5c                @ 02075914 5c10a0e3
    mov      r2, sb                   @ 02075918 0920a0e1
    bl       mi_cpu_fill8             @ 0207591C 9949feeb
    mov      r1, sl                   @ 02075920 0a10a0e1
    mov      r2, sb                   @ 02075924 0920a0e1
    add      r0, r7, #0x3fc           @ 02075928 ff0f87e2
    bl       sub_020774D8             @ 0207592C e90600eb
    add      r0, r7, #0x3fc           @ 02075930 ff0f87e2
    mov      r1, r8                   @ 02075934 0810a0e1
    mov      r2, r5                   @ 02075938 0520a0e1
    bl       sub_020774D8             @ 0207593C e50600eb
    mov      r1, r8                   @ 02075940 0810a0e1
    add      r0, r7, #0x3fc           @ 02075944 ff0f87e2
    bl       sub_02077590             @ 02075948 100700eb
    b        loc_02075A38             @ 0207594C 390000ea
loc_02075950:
    sub      r4, r4, #0x14            @ 02075950 144044e2
    asr      r0, r4, #8               @ 02075954 4404a0e1
    strb     r0, [r6, #3]             @ 02075958 0300c6e5
    strb     r4, [r6, #4]             @ 0207595C 0440c6e5
    add      r0, r7, #0x348           @ 02075960 d20f87e2
    bl       sub_02077D3C             @ 02075964 f40800eb
    mov      r5, #0x14                @ 02075968 1450a0e3
    ldr      r1, [r7, #0x1d4]         @ 0207596C d41197e5
    mov      r2, r5                   @ 02075970 0520a0e1
    add      r0, r7, #0x348           @ 02075974 d20f87e2
    bl       sub_02077D90             @ 02075978 040900eb
    add      sl, sp, #0               @ 0207597C 00a08de2
    mov      sb, #0x28                @ 02075980 2890a0e3
    mov      r0, sl                   @ 02075984 0a00a0e1
    mov      r1, #0x36                @ 02075988 3610a0e3
    mov      r2, sb                   @ 0207598C 0920a0e1
    bl       mi_cpu_fill8             @ 02075990 7c49feeb
    add      r0, r7, #0x348           @ 02075994 d20f87e2
    mov      r1, sl                   @ 02075998 0a10a0e1
    mov      r2, sb                   @ 0207599C 0920a0e1
    bl       sub_02077D90             @ 020759A0 fa0800eb
    add      r0, r7, #0x348           @ 020759A4 d20f87e2
    add      r1, r7, #0x2e4           @ 020759A8 b91f87e2
    mov      r2, #8                   @ 020759AC 0820a0e3
    bl       sub_02077D90             @ 020759B0 f60800eb
    add      r0, r7, #0x348           @ 020759B4 d20f87e2
    mov      r1, r6                   @ 020759B8 0610a0e1
    mov      r2, #1                   @ 020759BC 0120a0e3
    bl       sub_02077D90             @ 020759C0 f20800eb
    add      r0, r7, #0x348           @ 020759C4 d20f87e2
    add      r1, r6, #3               @ 020759C8 031086e2
    add      r2, r4, #2               @ 020759CC 022084e2
    bl       sub_02077D90             @ 020759D0 ee0800eb
    add      r8, sp, #0x30            @ 020759D4 30808de2
    add      r0, r7, #0x348           @ 020759D8 d20f87e2
    mov      r1, r8                   @ 020759DC 0810a0e1
    bl       sub_02077E48             @ 020759E0 180900eb
    add      r0, r7, #0x348           @ 020759E4 d20f87e2
    bl       sub_02077D3C             @ 020759E8 d30800eb
    ldr      r1, [r7, #0x1d4]         @ 020759EC d41197e5
    add      r0, r7, #0x348           @ 020759F0 d20f87e2
    mov      r2, r5                   @ 020759F4 0520a0e1
    bl       sub_02077D90             @ 020759F8 e40800eb
    mov      r0, sl                   @ 020759FC 0a00a0e1
    mov      r1, #0x5c                @ 02075A00 5c10a0e3
    mov      r2, sb                   @ 02075A04 0920a0e1
    bl       mi_cpu_fill8             @ 02075A08 5e49feeb
    mov      r1, sl                   @ 02075A0C 0a10a0e1
    mov      r2, sb                   @ 02075A10 0920a0e1
    add      r0, r7, #0x348           @ 02075A14 d20f87e2
    bl       sub_02077D90             @ 02075A18 dc0800eb
    add      r0, r7, #0x348           @ 02075A1C d20f87e2
    mov      r1, r8                   @ 02075A20 0810a0e1
    mov      r2, r5                   @ 02075A24 0520a0e1
    bl       sub_02077D90             @ 02075A28 d80800eb
    mov      r1, r8                   @ 02075A2C 0810a0e1
    add      r0, r7, #0x348           @ 02075A30 d20f87e2
    bl       sub_02077E48             @ 02075A34 030900eb
loc_02075A38:
    add      r0, r6, #5               @ 02075A38 050086e2
    add      r1, sp, #0x30            @ 02075A3C 30108de2
    mov      r2, r5                   @ 02075A40 0520a0e1
    add      r0, r0, r4               @ 02075A44 040080e0
    bl       strlen_0201C66C          @ 02075A48 079bfeeb
    cmp      r0, #0                   @ 02075A4C 000050e3
    movne    r0, #9                   @ 02075A50 0900a013
    strbne   r0, [r7, #0x455]         @ 02075A54 5504c715
    add      r0, r7, #0x2ec           @ 02075A58 bb0f87e2
    bl       memcpy_020757E8          @ 02075A5C 61ffffeb
    add      r0, r4, #5               @ 02075A60 050084e2
    add      sp, sp, #0x44            @ 02075A64 44d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02075A68 f887bde8

@ ======================================================================
@ sub_02075A6C  [arm]  addr=0x02075A6C size=0x21C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077490, sub_020774D8, mi_cpu_fill8, sub_02077D3C, sub_02077D90, sub_02077E48, sub_02077F58, memcpy_020757E8
@   - Called from 3 known site(s)
@ ======================================================================
sub_02075A6C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02075A6C f0472de9
    sub      sp, sp, #0x30            @ 02075A70 30d04de2
    mov      r6, r1                   @ 02075A74 0160a0e1
    mov      r7, r0                   @ 02075A78 0070a0e1
    ldrh     r0, [r7, #0x32]          @ 02075A7C b203d7e1
    ldrb     r2, [r6, #3]             @ 02075A80 0320d6e5
    ldrb     r1, [r6, #4]             @ 02075A84 0410d6e5
    cmp      r0, #4                   @ 02075A88 040050e3
    add      r4, r6, #5               @ 02075A8C 054086e2
    add      r5, r1, r2, lsl #8       @ 02075A90 025481e0
    beq      loc_02075AA4             @ 02075A94 0200000a
    cmp      r0, #5                   @ 02075A98 050050e3
    beq      loc_02075B80             @ 02075A9C 3700000a
    b        loc_02075C58             @ 02075AA0 6c0000ea
loc_02075AA4:
    add      r0, r7, #0x3fc           @ 02075AA4 ff0f87e2
    bl       sub_02077490             @ 02075AA8 780600eb
    mov      sl, #0x10                @ 02075AAC 10a0a0e3
    ldr      r1, [r7, #0xbc]          @ 02075AB0 bc1097e5
    mov      r2, sl                   @ 02075AB4 0a20a0e1
    add      r0, r7, #0x3fc           @ 02075AB8 ff0f87e2
    bl       sub_020774D8             @ 02075ABC 850600eb
    add      sb, sp, #0               @ 02075AC0 00908de2
    mov      r8, #0x30                @ 02075AC4 3080a0e3
    mov      r0, sb                   @ 02075AC8 0900a0e1
    mov      r1, #0x36                @ 02075ACC 3610a0e3
    mov      r2, r8                   @ 02075AD0 0820a0e1
    bl       mi_cpu_fill8             @ 02075AD4 2b49feeb
    add      r0, r7, #0x3fc           @ 02075AD8 ff0f87e2
    mov      r1, sb                   @ 02075ADC 0910a0e1
    mov      r2, r8                   @ 02075AE0 0820a0e1
    bl       sub_020774D8             @ 02075AE4 7b0600eb
    add      r0, r7, #0x3fc           @ 02075AE8 ff0f87e2
    add      r1, r7, #0x1cc           @ 02075AEC 731f87e2
    mov      r2, #8                   @ 02075AF0 0820a0e3
    bl       sub_020774D8             @ 02075AF4 770600eb
    .thumb
loc_02075AF8:
    lsrs     r7, r7, #0x1f            @ 02075AF8 ff0f
    b        loc_0207600C             @ 02075AFA 87e2
    .word    0xE1A01006          @ 02075AFC
    .word    0xE3A02001          @ 02075B00
    .word    0xEB000673          @ 02075B04
    .word    0xE2870FFF          @ 02075B08
    .word    0xE2861003          @ 02075B0C
    .word    0xE2852002          @ 02075B10
    .word    0xEB00066F          @ 02075B14
    .word    0xE2870FFF          @ 02075B18
    .word    0xE0841005          @ 02075B1C
    .word    0xEB00069A          @ 02075B20
loc_02075B24:
    lsrs     r7, r7, #0x1f            @ 02075B24 ff0f
    b        thunk_02076038           @ 02075B26 87e2
    .word    0xEB000658          @ 02075B28
    .word    0xE59710BC          @ 02075B2C
    .word    0xE2870FFF          @ 02075B30
    .word    0xE1A0200A          @ 02075B34
    .word    0xEB000666          @ 02075B38
    .word    0xE1A00009          @ 02075B3C
    .word    0xE3A0105C          @ 02075B40
    .word    0xE1A02008          @ 02075B44
    .word    0xEBFE490E          @ 02075B48
    .word    0xE1A01009          @ 02075B4C
    .word    0xE1A02008          @ 02075B50
    .word    0xE2870FFF          @ 02075B54
    .word    0xEB00065E          @ 02075B58
    .word    0xE1A0200A          @ 02075B5C
    .word    0xE2870FFF          @ 02075B60
    .word    0xE0841005          @ 02075B64
    .word    0xEB00065A          @ 02075B68
    .word    0xE0841005          @ 02075B6C
    .word    0xE2870FFF          @ 02075B70
    .word    0xEB000685          @ 02075B74
    .word    0xE2855010          @ 02075B78
    .word    0xEA000035          @ 02075B7C
    .arm
loc_02075B80:
    add      r0, r7, #0x348           @ 02075B80 d20f87e2
    bl       sub_02077D3C             @ 02075B84 6c0800eb
    mov      sl, #0x14                @ 02075B88 14a0a0e3
    ldr      r1, [r7, #0xbc]          @ 02075B8C bc1097e5
    mov      r2, sl                   @ 02075B90 0a20a0e1
    add      r0, r7, #0x348           @ 02075B94 d20f87e2
    bl       sub_02077D90             @ 02075B98 7c0800eb
    add      sb, sp, #0               @ 02075B9C 00908de2
    mov      r8, #0x28                @ 02075BA0 2880a0e3
    mov      r0, sb                   @ 02075BA4 0900a0e1
    mov      r1, #0x36                @ 02075BA8 3610a0e3
    mov      r2, r8                   @ 02075BAC 0820a0e1
    bl       mi_cpu_fill8             @ 02075BB0 f448feeb
    add      r0, r7, #0x348           @ 02075BB4 d20f87e2
    mov      r1, sb                   @ 02075BB8 0910a0e1
    mov      r2, r8                   @ 02075BBC 0820a0e1
    bl       sub_02077D90             @ 02075BC0 720800eb
    add      r0, r7, #0x348           @ 02075BC4 d20f87e2
    add      r1, r7, #0x1cc           @ 02075BC8 731f87e2
    mov      r2, #8                   @ 02075BCC 0820a0e3
    bl       sub_02077D90             @ 02075BD0 6e0800eb
    add      r0, r7, #0x348           @ 02075BD4 d20f87e2
    mov      r1, r6                   @ 02075BD8 0610a0e1
    mov      r2, #1                   @ 02075BDC 0120a0e3
    bl       sub_02077D90             @ 02075BE0 6a0800eb
    add      r0, r7, #0x348           @ 02075BE4 d20f87e2
    add      r1, r6, #3               @ 02075BE8 031086e2
    add      r2, r5, #2               @ 02075BEC 022085e2
    bl       sub_02077D90             @ 02075BF0 660800eb
    add      r0, r7, #0x348           @ 02075BF4 d20f87e2
    add      r1, r4, r5               @ 02075BF8 051084e0
    bl       sub_02077E48             @ 02075BFC 910800eb
    add      r0, r7, #0x348           @ 02075C00 d20f87e2
    bl       sub_02077D3C             @ 02075C04 4c0800eb
    ldr      r1, [r7, #0xbc]          @ 02075C08 bc1097e5
    add      r0, r7, #0x348           @ 02075C0C d20f87e2
    mov      r2, sl                   @ 02075C10 0a20a0e1
    bl       sub_02077D90             @ 02075C14 5d0800eb
    mov      r0, sb                   @ 02075C18 0900a0e1
    mov      r1, #0x5c                @ 02075C1C 5c10a0e3
    mov      r2, r8                   @ 02075C20 0820a0e1
    bl       mi_cpu_fill8             @ 02075C24 d748feeb
    mov      r1, sb                   @ 02075C28 0910a0e1
    mov      r2, r8                   @ 02075C2C 0820a0e1
    add      r0, r7, #0x348           @ 02075C30 d20f87e2
    bl       sub_02077D90             @ 02075C34 550800eb
    mov      r2, sl                   @ 02075C38 0a20a0e1
    add      r0, r7, #0x348           @ 02075C3C d20f87e2
    add      r1, r4, r5               @ 02075C40 051084e0
    bl       sub_02077D90             @ 02075C44 510800eb
    add      r1, r4, r5               @ 02075C48 051084e0
    add      r0, r7, #0x348           @ 02075C4C d20f87e2
    bl       sub_02077E48             @ 02075C50 7c0800eb
    add      r5, r5, #0x14            @ 02075C54 145085e2
loc_02075C58:
    asr      r3, r5, #8               @ 02075C58 4534a0e1
    mov      r2, r5                   @ 02075C5C 0520a0e1
    add      r0, r7, #0xc8            @ 02075C60 c80087e2
    add      r1, r6, #5               @ 02075C64 051086e2
    strb     r3, [r6, #3]             @ 02075C68 0330c6e5
    strb     r5, [r6, #4]             @ 02075C6C 0450c6e5
    bl       sub_02077F58             @ 02075C70 b80800eb
    add      r0, r7, #0x1d4           @ 02075C74 750f87e2
    bl       memcpy_020757E8          @ 02075C78 dafeffeb
    add      r0, r5, #5               @ 02075C7C 050085e2
    add      sp, sp, #0x30            @ 02075C80 30d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02075C84 f087bde8

@ ======================================================================
@ timer_02075C88  [arm]  addr=0x02075C88 size=0x6C  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_02054644, mi_cpu_copy8, timer_02054740
@   - Called from 1 known site(s)
@ ======================================================================
timer_02075C88:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02075C88 f8402de9
    mov      r7, r0                   @ 02075C8C 0070a0e1
    mov      r6, r1                   @ 02075C90 0160a0e1
    mov      r5, r2                   @ 02075C94 0250a0e1
    add      r4, sp, #0               @ 02075C98 00408de2
loc_02075C9C:
    mov      r0, r4                   @ 02075C9C 0400a0e1
    mov      r1, r5                   @ 02075CA0 0510a0e1
    bl       sub_02054644             @ 02075CA4 667affeb
    ldr      r1, [sp]                 @ 02075CA8 00109de5
    cmp      r1, #0                   @ 02075CAC 000051e3
    mvneq    r0, #0                   @ 02075CB0 0000e003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02075CB4 f880bd08
    cmp      r1, r6                   @ 02075CB8 060051e1
    strhi    r6, [sp]                 @ 02075CBC 00608d85
    ldr      r2, [sp]                 @ 02075CC0 00209de5
    mov      r1, r7                   @ 02075CC4 0710a0e1
    bl       mi_cpu_copy8             @ 02075CC8 0c49feeb
    ldr      r0, [sp]                 @ 02075CCC 00009de5
    mov      r1, r5                   @ 02075CD0 0510a0e1
    bl       timer_02054740           @ 02075CD4 997affeb
    ldr      r0, [sp]                 @ 02075CD8 00009de5
    sub      r6, r6, r0               @ 02075CDC 006046e0
    cmp      r6, #0                   @ 02075CE0 000056e3
    add      r7, r7, r0               @ 02075CE4 007087e0
    bgt      loc_02075C9C             @ 02075CE8 ebffffca
    mov      r0, #0                   @ 02075CEC 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02075CF0 f880bde8

@ ======================================================================
@ sub_02075CF4  [arm]  addr=0x02075CF4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077D90, sub_020774D8
@   - Called from 3 known site(s)
@ ======================================================================
sub_02075CF4:
    .arm
    push     {r4, r5, r6, lr}         @ 02075CF4 70402de9
    mov      r6, r0                   @ 02075CF8 0060a0e1
    mov      r5, r1                   @ 02075CFC 0150a0e1
    mov      r4, r2                   @ 02075D00 0240a0e1
    add      r0, r6, #0x2ec           @ 02075D04 bb0f86e2
    bl       sub_02077D90             @ 02075D08 200800eb
    mov      r1, r5                   @ 02075D0C 0510a0e1
    mov      r2, r4                   @ 02075D10 0420a0e1
    add      r0, r6, #0x3a4           @ 02075D14 e90f86e2
    bl       sub_020774D8             @ 02075D18 ee0500eb
    pop      {r4, r5, r6, pc}         @ 02075D1C 7080bde8

@ ======================================================================
@ sub_02075D20  [arm]  addr=0x02075D20 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02075DC8, sub_02075824
@   - Called from 2 known site(s)
@ ======================================================================
sub_02075D20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02075D20 f84f2de9
    mov      sb, r0                   @ 02075D24 0090a0e1
    ldrb     r2, [sb, #0x455]         @ 02075D28 5524d9e5
    mov      sl, r1                   @ 02075D2C 01a0a0e1
    mov      r4, #9                   @ 02075D30 0940a0e3
    cmp      r2, #9                   @ 02075D34 090052e3
    bne      loc_02075D50             @ 02075D38 0400001a
    ldr      r1, [pc, #0x2f0]         @ 02075D3C f0129fe5
    mov      r0, sl                   @ 02075D40 0a00a0e1
    ldr      r1, [r1]                 @ 02075D44 001091e5
    blx      r1                       @ 02075D48 31ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02075D4C f88fbde8
loc_02075D50:
    ldrb     r3, [sl, #3]             @ 02075D50 0330dae5
    ldrb     r1, [sl, #4]             @ 02075D54 0410dae5
    ldr      r0, [sb, #0x1d4]         @ 02075D58 d40199e5
    ldrb     r5, [sl]                 @ 02075D5C 0050dae5
    add      r1, r1, r3, lsl #8       @ 02075D60 031481e0
    cmp      r0, #0                   @ 02075D64 000050e3
    add      r6, r1, #5               @ 02075D68 056081e2
    beq      sub_02075DC8             @ 02075D6C 1500000a
    add      r0, r2, #0xf9            @ 02075D70 f90082e2
    and      r0, r0, #0xff            @ 02075D74 ff0000e2
    cmp      r0, #1                   @ 02075D78 010050e3
    bhi      loc_02075D88             @ 02075D7C 0100008a
    cmp      r5, #0x15                @ 02075D80 150055e3
    bne      loc_02075D98             @ 02075D84 0300001a
loc_02075D88:
    cmp      r5, #0x15                @ 02075D88 150055e3
    bne      sub_02075DC8             @ 02075D8C 0d00001a
    cmp      r6, #7                   @ 02075D90 070056e3
    bls      sub_02075DC8             @ 02075D94 0b00009a
loc_02075D98:
    mov      r0, sb                   @ 02075D98 0900a0e1
    mov      r1, sl                   @ 02075D9C 0a10a0e1
    bl       sub_02075824             @ 02075DA0 9ffeffeb
    ldrb     r2, [sb, #0x455]         @ 02075DA4 5524d9e5
    mov      r6, r0                   @ 02075DA8 0060a0e1
    cmp      r2, #9                   @ 02075DAC 090052e3
    bne      sub_02075DC8             @ 02075DB0 0400001a
    ldr      r1, [pc, #0x278]         @ 02075DB4 78129fe5
    mov      r0, sl                   @ 02075DB8 0a00a0e1
    ldr      r1, [r1]                 @ 02075DBC 001091e5
    blx      r1                       @ 02075DC0 31ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02075DC4 f88fbde8

@ ======================================================================
@ sub_02075DC8  [arm]  addr=0x02075DC8 size=0x198  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02075DC8:
    .arm
    sub      r0, r5, #0x14            @ 02075DC8 140045e2
    cmp      r0, #3                   @ 02075DCC 030050e3
    add      r5, sl, #5               @ 02075DD0 05508ae2
    sub      r6, r6, #5               @ 02075DD4 056046e2
    addls    pc, pc, r0, lsl #2       @ 02075DD8 00f18f90
    b        loc_0207601C             @ 02075DDC 8e0000ea
    .word    0xEA000002          @ 02075DE0
    .word    0xEA00000C          @ 02075DE4
    .word    0xEA000011          @ 02075DE8
    .word    0xEA00007F          @ 02075DEC
    .word    0xE59901D4          @ 02075DF0
    .word    0xE3500000          @ 02075DF4
    .word    0x05C94455          @ 02075DF8
    .word    0x0A000087          @ 02075DFC
    .word    0xE2890FB9          @ 02075E00
    .word    0xE3A01000          @ 02075E04
    .word    0xE3A02008          @ 02075E08
    .word    0xEBFE485D          @ 02075E0C
    .word    0xE3A00007          @ 02075E10
    .word    0xE5C90455          @ 02075E14
    .word    0xEA000080          @ 02075E18
    .word    0xE3560002          @ 02075E1C
    .word    0x1A000002          @ 02075E20
    .word    0xE5D50000          @ 02075E24
    .word    0xE3500002          @ 02075E28
    .word    0x1A00007B          @ 02075E2C
    .word    0xEA000079          @ 02075E30
    .word    0xE3560004          @ 02075E34
    .word    0x35C94455          @ 02075E38
    .word    0x3A000077          @ 02075E3C
    .word    0xE3A0B000          @ 02075E40
    .word    0xE5D53001          @ 02075E44
    .word    0xE5D57002          @ 02075E48
    .word    0xE5D51003          @ 02075E4C
    .word    0xE1A03803          @ 02075E50
    .word    0xE0833407          @ 02075E54
    .word    0xE0818003          @ 02075E58
    .word    0xE5D50000          @ 02075E5C
    .word    0xE1580006          @ 02075E60
    .word    0x83A00009          @ 02075E64
    .word    0x85C90455          @ 02075E68
    .word    0x8A00006B          @ 02075E6C
    .word    0xE350000B          @ 02075E70
    .word    0xE2855004          @ 02075E74
    .word    0xCA000009          @ 02075E78
    .word    0xE350000B          @ 02075E7C
    .word    0xAA00002E          @ 02075E80
    .word    0xE3500002          @ 02075E84
    .word    0xCA000047          @ 02075E88
    .word    0xE3500001          @ 02075E8C
    .word    0xBA000045          @ 02075E90
    .word    0x0A00000E          @ 02075E94
    .word    0xE3500002          @ 02075E98
    .word    0x0A00001E          @ 02075E9C
    .word    0xEA000041          @ 02075EA0
    .word    0xE240000D          @ 02075EA4
    .word    0xE3500007          @ 02075EA8
    .word    0x908FF100          @ 02075EAC
    .word    0xEA00003D          @ 02075EB0
    .word    0xEA00002B          @ 02075EB4
    .word    0xEA000030          @ 02075EB8
    .word    0xEA00003A          @ 02075EBC
    .word    0xEA00000D          @ 02075EC0
    .word    0xEA000038          @ 02075EC4
    .word    0xEA000037          @ 02075EC8
    .word    0xEA000036          @ 02075ECC
    .word    0xEA000031          @ 02075ED0
    .word    0xE5D90454          @ 02075ED4
    .word    0xE3500000          @ 02075ED8
    .word    0x0A000005          @ 02075EDC
    .word    0xE3520000          @ 02075EE0
    .word    0x1A000003          @ 02075EE4
    .word    0xE1A00009          @ 02075EE8
    .word    0xE1A01005          @ 02075EEC
    .word    0xEBFFFC22          @ 02075EF0
    .word    0xEA00002D          @ 02075EF4
    .word    0xEA00002B          @ 02075EF8
    .word    0xE5D90454          @ 02075EFC
    .word    0xE3500000          @ 02075F00
    .word    0x05C94455          @ 02075F04
    .word    0x0A000028          @ 02075F08
    .word    0xE1A00009          @ 02075F0C
    .word    0xE1A01005          @ 02075F10
    .word    0xEBFFFD81          @ 02075F14
    .word    0xEA000024          @ 02075F18
    .word    0xE3580026          @ 02075F1C
    .word    0xA5D90454          @ 02075F20
    .word    0xA3500000          @ 02075F24
    .word    0x15C94455          @ 02075F28
    .word    0x1A00001F          @ 02075F2C
    .word    0xE1A00009          @ 02075F30
    .word    0xE1A01005          @ 02075F34
    .word    0xEBFFFB7F          @ 02075F38
    .word    0xEA00001B          @ 02075F3C
    .word    0xE3520002          @ 02075F40
    .word    0x05D90454          @ 02075F44
    .word    0x03500000          @ 02075F48
    .word    0x15C94455          @ 02075F4C
    .word    0x1A000016          @ 02075F50
    .word    0xE1A00009          @ 02075F54
    .word    0xE1A01005          @ 02075F58
    .word    0xEBFFFAEE          @ 02075F5C

@ ======================================================================
@ sub_02075F60  [thumb]  addr=0x02075F60 size=0xD8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02075F60:
    .thumb
    push     {r2, r3, r5, r7, lr}     @ 02075F60 acb5
    b        loc_02075AF8             @ 02075F62 c9e5
    .word    0xEA000011          @ 02075F64
    .word    0xE3520003          @ 02075F68
    .word    0x05D90454          @ 02075F6C
    .word    0x03500000          @ 02075F70
    .word    0x03A00001          @ 02075F74
    .word    0x05C905AC          @ 02075F78
    .word    0xEA000004          @ 02075F7C
    .word    0xE5D90454          @ 02075F80
    .word    0xE3500000          @ 02075F84
    .word    0x03520003          @ 02075F88
    .word    0x03A00004          @ 02075F8C
    .word    0x05C90455          @ 02075F90
    .word    0x15C94455          @ 02075F94
    .word    0xEA000004          @ 02075F98
    .word    0xE1A00009          @ 02075F9C
    .word    0xE1A01005          @ 02075FA0
    .word    0xEBFFFDDB          @ 02075FA4
    .word    0xEA000000          @ 02075FA8
    .word    0xE5C94455          @ 02075FAC
    .word    0xE5D90455          @ 02075FB0
    .word    0xE3500009          @ 02075FB4
    .word    0x0A000006          @ 02075FB8
    .word    0xE2887004          @ 02075FBC
    .word    0xE1A00009          @ 02075FC0
    .word    0xE2451004          @ 02075FC4
    .word    0xE1A02007          @ 02075FC8
    .word    0xEBFFFF48          @ 02075FCC
    .word    0xE0855008          @ 02075FD0
    .word    0xE0466007          @ 02075FD4
    .word    0xE3560000          @ 02075FD8
    .word    0x0A00000F          @ 02075FDC
    .word    0xE5D92455          @ 02075FE0
    .word    0xE3520009          @ 02075FE4
    .word    0x1AFFFF95          @ 02075FE8
    .word    0xEA00000B          @ 02075FEC
    .word    0xE3520008          @ 02075FF0
    .word    0x15C94455          @ 02075FF4
    .word    0x1A000008          @ 02075FF8
    .word    0xE2861005          @ 02075FFC
    .word    0xE3A02005          @ 02076000
    .word    0xE3A00001          @ 02076004
    .word    0xE589A824          @ 02076008
loc_0207600C:
    cmp      r0, #0x2c                @ 0207600C 2c28
    b        loc_02075B24             @ 0207600E 89e5
    .word    0xE5891828          @ 02076010
    .word    0xE5C90456          @ 02076014
    .word    0xE8BD8FF8          @ 02076018
    .arm
loc_0207601C:
    strb     r4, [sb, #0x455]         @ 0207601C 5544c9e5
    ldr      r1, [pc, #0xc]           @ 02076020 0c109fe5
    mov      r0, sl                   @ 02076024 0a00a0e1
    ldr      r1, [r1]                 @ 02076028 001091e5
    blx      r1                       @ 0207602C 31ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02076030 f88fbde8
    .word    0x02164FCC          @ 02076034

@ ======================================================================
@ thunk_02076038  [thumb]  addr=0x02076038 size=0x190  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_02076038:
    .thumb
    lsrs     r0, r7                   @ 02076038 f840
    push.w   {ip, lr}                 @ 0207603A 2de90050
    b        loc_02076382             @ 0207603E a0e1
    .word    0xE595400C          @ 02076040
    .word    0xE3A06009          @ 02076044
    .word    0xE28D7000          @ 02076048
    .word    0xE1A00007          @ 0207604C
    .word    0xE1A01005          @ 02076050
    .word    0xEBFF797A          @ 02076054
    .word    0xE59D1000          @ 02076058
    .word    0xE3510005          @ 0207605C
    .word    0x2A000007          @ 02076060
    .word    0xE3510000          @ 02076064
    .word    0x0A000002          @ 02076068
    .word    0xE5D50008          @ 0207606C
    .word    0xE3500000          @ 02076070
    .word    0x1AFFFFF4          @ 02076074
    .word    0xE3A00009          @ 02076078
    .word    0xE5C40455          @ 0207607C
    .word    0xE8BD80F8          @ 02076080
    .word    0xE5D01000          @ 02076084
    .word    0xE3510080          @ 02076088
    .word    0x1A000028          @ 0207608C
    .word    0xE5D41454          @ 02076090
    .word    0xE3510000          @ 02076094
    .word    0x0A000023          @ 02076098
    .word    0xE5D41455          @ 0207609C
    .word    0xE3510000          @ 020760A0
    .word    0x1A000020          @ 020760A4
    .word    0xE5D02001          @ 020760A8
    .word    0xE1A01005          @ 020760AC
    .word    0xE3A00002          @ 020760B0
    .word    0xE58D2000          @ 020760B4
    .word    0xEBFF79A0          @ 020760B8
    .word    0xE59F10F8          @ 020760BC
    .word    0xE59D0000          @ 020760C0
    .word    0xE5911000          @ 020760C4
    .word    0xE12FFF31          @ 020760C8
    .word    0xE1B07000          @ 020760CC
    .word    0x03A00009          @ 020760D0
    .word    0x05C40455          @ 020760D4
    .word    0x08BD80F8          @ 020760D8
    .word    0xE59D1000          @ 020760DC
    .word    0xE1A02005          @ 020760E0
    .word    0xEBFFFEE7          @ 020760E4
    .word    0xE3500000          @ 020760E8
    .word    0x05D70000          @ 020760EC
    .word    0x03500001          @ 020760F0
    .word    0x15C46455          @ 020760F4
    .word    0x1A000002          @ 020760F8
    .word    0xE1A00004          @ 020760FC
    .word    0xE2871001          @ 02076100
    .word    0xEBFFFB6C          @ 02076104
    .word    0xE59D2000          @ 02076108
    .word    0xE1A00004          @ 0207610C
    .word    0xE1A01007          @ 02076110
    .word    0xEBFFFEF6          @ 02076114
    .word    0xE59F10A0          @ 02076118
    .word    0xE1A00007          @ 0207611C
    .word    0xE5911000          @ 02076120
    .word    0xE12FFF31          @ 02076124
    .word    0xEA000021          @ 02076128
    .word    0xE5C46455          @ 0207612C
    .word    0xEA00001F          @ 02076130
    .word    0xE5D02003          @ 02076134
    .word    0xE5D00004          @ 02076138
    .word    0xE59F1080          @ 0207613C
    .word    0xE0800402          @ 02076140
    .word    0xE2800005          @ 02076144
    .word    0xE58D0000          @ 02076148
    .word    0xE1500001          @ 0207614C
    .word    0x83A00009          @ 02076150
    .word    0x85C40455          @ 02076154
    .word    0x88BD80F8          @ 02076158
    .word    0xE59F1058          @ 0207615C
    .word    0xE5911000          @ 02076160
    .word    0xE12FFF31          @ 02076164
    .word    0xE1B06000          @ 02076168
    .word    0x03A00009          @ 0207616C
    .word    0x05C40455          @ 02076170
    .word    0x08BD80F8          @ 02076174
    .word    0xE59D1000          @ 02076178
    .word    0xE1A02005          @ 0207617C
    .word    0xEBFFFEC0          @ 02076180
    .word    0xE3500000          @ 02076184
    .word    0x0A000006          @ 02076188
    .word    0xE59F102C          @ 0207618C
    .word    0xE1A00006          @ 02076190
    .word    0xE5911000          @ 02076194
    .word    0xE12FFF31          @ 02076198
    .word    0xE3A00009          @ 0207619C
    .word    0xE5C40455          @ 020761A0
    .word    0xE8BD80F8          @ 020761A4
    .word    0xE1A00004          @ 020761A8
    .word    0xE1A01006          @ 020761AC
    .word    0xEBFFFEDA          @ 020761B0
    .word    0xE5D40455          @ 020761B4
    .word    0xE8BD80F8          @ 020761B8
    .word    0x02164F9C          @ 020761BC
    .word    0x02164FCC          @ 020761C0
    .word    0x00004805          @ 020761C4

@ ======================================================================
@ sub_020761C8  [arm]  addr=0x020761C8 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020762E8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020761C8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020761C8 f04f2de9
    sub      sp, sp, #0x74            @ 020761CC 74d04de2
    ldr      r2, [pc, #0x104]         @ 020761D0 04219fe5
    mov      sl, r0                   @ 020761D4 00a0a0e1
    ldrb     r0, [r2]                 @ 020761D8 0000d2e5
    mov      sb, r1                   @ 020761DC 0190a0e1
    cmp      r0, #0                   @ 020761E0 000050e3
    bne      loc_02076228             @ 020761E4 0f00001a
    ldr      r2, [pc, #0xf0]          @ 020761E8 f0209fe5
    add      r0, sp, #0               @ 020761EC 00008de2
    ldm      r2, {r4, r5, r6}         @ 020761F0 700092e8
    umull    r7, r3, r6, r4           @ 020761F4 967483e0
    mla      r3, r6, r5, r3           @ 020761F8 963523e0
    ldr      r1, [r2, #0xc]           @ 020761FC 0c1092e5
    ldr      r6, [r2, #0x10]          @ 02076200 106092e5
    mla      r3, r1, r4, r3           @ 02076204 913423e0
    ldr      r1, [r2, #0x14]          @ 02076208 141092e5
    adds     r4, r6, r7               @ 0207620C 074096e0
    adc      r3, r1, r3               @ 02076210 0330a1e0
    str      r4, [r2]                 @ 02076214 004082e5
    mov      r1, #4                   @ 02076218 0410a0e3
    str      r3, [r2, #4]             @ 0207621C 043082e5
    str      r3, [sp]                 @ 02076220 00308de5
    bl       sub_020762E8             @ 02076224 2f0000eb
loc_02076228:
    cmp      sb, #0                   @ 02076228 000059e3
    mov      r8, #0                   @ 0207622C 0080a0e3
    addle    sp, sp, #0x74            @ 02076230 74d08dd2
    mov      r1, #0x14                @ 02076234 1410a0e3
    pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02076238 f08fbdd8
    ldr      r5, [pc, #0xa0]          @ 0207623C a0509fe5
    add      r4, sp, #4               @ 02076240 04408de2
    add      r6, sp, #0x18            @ 02076244 18608de2
    mov      fp, r1                   @ 02076248 01b0a0e1

@ ======================================================================
@ sub_0207624C  [arm]  addr=0x0207624C size=0x9C  category=unknown
@   - Contains a loop
@   - Calls: sub_02077D3C, os_disable_irq, sub_02077D90, sub_02077EB0, os_restore_irq, sub_0207624C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207624C:
    .arm
    cmp      r1, #0x14                @ 0207624C 140051e3
    bne      loc_020762B8             @ 02076250 1800001a
    mov      r0, r6                   @ 02076254 0600a0e1
    bl       sub_02077D3C             @ 02076258 b70600eb
    bl       os_disable_irq           @ 0207625C 2444feeb
    mov      r7, r0                   @ 02076260 0070a0e1
    mov      r0, r6                   @ 02076264 0600a0e1
    mov      r1, r5                   @ 02076268 0510a0e1
    mov      r2, fp                   @ 0207626C 0b20a0e1
    bl       sub_02077D90             @ 02076270 c60600eb
    mov      r0, r6                   @ 02076274 0600a0e1
    mov      r1, r4                   @ 02076278 0410a0e1
    bl       sub_02077EB0             @ 0207627C 0b0700eb
    mov      r1, #1                   @ 02076280 0110a0e3
    mov      r0, #0x13                @ 02076284 1300a0e3
loc_02076288:
    ldrb     r3, [r5, r0]             @ 02076288 0030d5e7
    ldrb     r2, [r4, r0]             @ 0207628C 0020d4e7
    add      r2, r3, r2               @ 02076290 022083e0
    add      r2, r1, r2               @ 02076294 022081e0
    strb     r2, [r5, r0]             @ 02076298 0020c5e7
    lsr      r1, r2, #8               @ 0207629C 2214a0e1
    subs     r0, r0, #1               @ 020762A0 010050e2
    bpl      loc_02076288             @ 020762A4 f7ffff5a
    mov      r0, r7                   @ 020762A8 0700a0e1
    str      r2, [sp]                 @ 020762AC 00208de5
    bl       os_restore_irq           @ 020762B0 1444feeb
    mov      r1, #0                   @ 020762B4 0010a0e3
loc_020762B8:
    ldrb     r0, [r4, r1]             @ 020762B8 0100d4e7
    add      r1, r1, #1               @ 020762BC 011081e2
    cmp      r0, #0                   @ 020762C0 000050e3
    strbne   r0, [sl, r8]             @ 020762C4 0800ca17
    addne    r8, r8, #1               @ 020762C8 01808812
    cmp      r8, sb                   @ 020762CC 090058e1
    blt      sub_0207624C             @ 020762D0 ddffffba
    add      sp, sp, #0x74            @ 020762D4 74d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020762D8 f08fbde8
    .word    0x02169A98          @ 020762DC
    .word    0x02165000          @ 020762E0
    .word    0x02169AA0          @ 020762E4

@ ======================================================================
@ sub_020762E8  [arm]  addr=0x020762E8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02077D3C, os_disable_irq, sub_02077D90, sub_02077E48, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_020762E8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020762E8 f8412de9
    sub      sp, sp, #0x5c            @ 020762EC 5cd04de2
    add      r6, sp, #0               @ 020762F0 00608de2
    mov      r8, r0                   @ 020762F4 0080a0e1
    mov      r0, r6                   @ 020762F8 0600a0e1
    mov      r7, r1                   @ 020762FC 0170a0e1
    bl       sub_02077D3C             @ 02076300 8d0600eb
    bl       os_disable_irq           @ 02076304 fa43feeb
    ldr      r4, [pc, #0x48]          @ 02076308 48409fe5
    mov      r5, r0                   @ 0207630C 0050a0e1
    mov      r0, r6                   @ 02076310 0600a0e1
    mov      r1, r4                   @ 02076314 0410a0e1
    mov      r2, #0x14                @ 02076318 1420a0e3
    bl       sub_02077D90             @ 0207631C 9b0600eb
    mov      r1, r8                   @ 02076320 0810a0e1
    mov      r2, r7                   @ 02076324 0720a0e1
    mov      r0, r6                   @ 02076328 0600a0e1
    bl       sub_02077D90             @ 0207632C 970600eb
    mov      r0, r6                   @ 02076330 0600a0e1
    mov      r1, r4                   @ 02076334 0410a0e1
    bl       sub_02077E48             @ 02076338 c20600eb
    mov      r0, r5                   @ 0207633C 0500a0e1
    bl       os_restore_irq           @ 02076340 f043feeb
    ldr      r0, [pc, #0x10]          @ 02076344 10009fe5
    mov      r1, #1                   @ 02076348 0110a0e3
    strb     r1, [r0]                 @ 0207634C 0010c0e5
    add      sp, sp, #0x5c            @ 02076350 5cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02076354 f881bde8
    .word    0x02169AA0          @ 02076358
    .word    0x02169A98          @ 0207635C

@ ======================================================================
@ sub_02076360  [arm]  addr=0x02076360 size=0x158  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, mi_cpu_copy8, sub_0207555C, sub_02075638, sub_02075CF4, sub_02075A6C, timer_020549C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076360:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02076360 f8472de9
    sub      sp, sp, #4               @ 02076364 04d04de2
    ldr      r1, [pc, #0x140]         @ 02076368 40119fe5
    mov      sb, r0                   @ 0207636C 0090a0e1
    ldr      r1, [r1]                 @ 02076370 001091e5
    mov      r0, #0x83                @ 02076374 8300a0e3
    ldr      r8, [sb, #0xc]           @ 02076378 0c8099e5
    blx      r1                       @ 0207637C 31ff2fe1
    movs     r7, r0                   @ 02076380 0070b0e1
    moveq    r0, #9                   @ 02076384 0900a003
    addeq    sp, sp, #4               @ 02076388 04d08d02
    strbeq   r0, [r8, #0x455]         @ 0207638C 5504c805
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02076390 f887bd08
    mov      r6, #0x14                @ 02076394 1460a0e3
    strb     r6, [r7]                 @ 02076398 0060c7e5
    mov      r4, #3                   @ 0207639C 0340a0e3
    mov      r5, #0                   @ 020763A0 0050a0e3
    strb     r4, [r7, #1]             @ 020763A4 0140c7e5
    strb     r5, [r7, #2]             @ 020763A8 0250c7e5
    strb     r5, [r7, #3]             @ 020763AC 0350c7e5
    mov      r3, #1                   @ 020763B0 0130a0e3
    strb     r3, [r7, #4]             @ 020763B4 0430c7e5
    mov      r1, r5                   @ 020763B8 0510a0e1
    add      r0, r8, #0x1cc           @ 020763BC 730f88e2
    mov      r2, #8                   @ 020763C0 0820a0e3
    strb     r3, [r7, #5]             @ 020763C4 0530c7e5
    bl       mi_cpu_fill8             @ 020763C8 ee46feeb
    mov      r0, #0x16                @ 020763CC 1600a0e3
    strb     r0, [r7, #6]             @ 020763D0 0600c7e5
    strb     r4, [r7, #7]             @ 020763D4 0740c7e5
    strb     r5, [r7, #8]             @ 020763D8 0850c7e5
    mov      sl, #0x58                @ 020763DC 58a0a0e3
    strb     r5, [r7, #9]             @ 020763E0 0950c7e5
    mov      r4, #0x28                @ 020763E4 2840a0e3
    strb     r4, [r7, #0xa]           @ 020763E8 0a40c7e5
    strb     r6, [r7, #0xb]           @ 020763EC 0b60c7e5
    strb     r5, [r7, #0xc]           @ 020763F0 0c50c7e5
    mov      r2, sl                   @ 020763F4 0a20a0e1
    strb     r5, [r7, #0xd]           @ 020763F8 0d50c7e5
    mov      r3, #0x24                @ 020763FC 2430a0e3
    add      r0, r8, #0x3a4           @ 02076400 e90f88e2
    add      r1, r8, #0x3fc           @ 02076404 ff1f88e2
    strb     r3, [r7, #0xe]           @ 02076408 0e30c7e5
    bl       mi_cpu_copy8             @ 0207640C 3b47feeb
    mov      r0, r8                   @ 02076410 0800a0e1
    add      r1, r7, #0xf             @ 02076414 0f1087e2
    mov      r2, r5                   @ 02076418 0520a0e1
    bl       sub_0207555C             @ 0207641C 4efcffeb
    mov      r2, sl                   @ 02076420 0a20a0e1
    add      r0, r8, #0x3fc           @ 02076424 ff0f88e2
    add      r1, r8, #0x3a4           @ 02076428 e91f88e2
    bl       mi_cpu_copy8             @ 0207642C 3347feeb
    mov      r6, #0x5c                @ 02076430 5c60a0e3
    add      r0, r8, #0x2ec           @ 02076434 bb0f88e2
    add      r1, r8, #0x348           @ 02076438 d21f88e2
    mov      r2, r6                   @ 0207643C 0620a0e1
    bl       mi_cpu_copy8             @ 02076440 2e47feeb
    mov      r0, r8                   @ 02076444 0800a0e1
    add      r1, r7, #0x1f            @ 02076448 1f1087e2
    mov      r2, r5                   @ 0207644C 0520a0e1
    bl       sub_02075638             @ 02076450 78fcffeb
    mov      r2, r6                   @ 02076454 0620a0e1
    add      r0, r8, #0x348           @ 02076458 d20f88e2
    add      r1, r8, #0x2ec           @ 0207645C bb1f88e2
    bl       mi_cpu_copy8             @ 02076460 2647feeb
    mov      r2, r4                   @ 02076464 0420a0e1
    mov      r0, r8                   @ 02076468 0800a0e1
    add      r1, r7, #0xb             @ 0207646C 0b1087e2
    bl       sub_02075CF4             @ 02076470 1ffeffeb
    mov      r0, r8                   @ 02076474 0800a0e1
    add      r1, r7, #6               @ 02076478 061087e2
    bl       sub_02075A6C             @ 0207647C 7afdffeb
    add      r1, r0, #6               @ 02076480 061080e2
    mov      r0, r7                   @ 02076484 0700a0e1
    mov      r2, r5                   @ 02076488 0520a0e1
    mov      r3, r5                   @ 0207648C 0530a0e1
    str      sb, [sp]                 @ 02076490 00908de5
    bl       timer_020549C4           @ 02076494 4a79ffeb
    ldr      r1, [pc, #0x14]          @ 02076498 14109fe5
    mov      r0, r7                   @ 0207649C 0700a0e1
    ldr      r1, [r1]                 @ 020764A0 001091e5
    blx      r1                       @ 020764A4 31ff2fe1
    add      sp, sp, #4               @ 020764A8 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020764AC f887bde8
    .word    0x02164F9C          @ 020764B0
    .word    0x02164FCC          @ 020764B4

@ ======================================================================
@ sub_020764B8  [arm]  addr=0x020764B8 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020740DC, sub_020761C8, mi_cpu_copy8, sub_02073EDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020764B8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020764B8 f8412de9
    sub      sp, sp, #4               @ 020764BC 04d04de2
    ldr      r1, [pc, #0x184]         @ 020764C0 84119fe5
    mov      r7, r0                   @ 020764C4 0070a0e1
    ldr      r1, [r1]                 @ 020764C8 001091e5
    mov      r0, #0x98                @ 020764CC 9800a0e3
    ldr      r5, [r7, #0xc]           @ 020764D0 0c5097e5
    blx      r1                       @ 020764D4 31ff2fe1
    movs     r6, r0                   @ 020764D8 0060b0e1
    moveq    r0, #9                   @ 020764DC 0900a003
    addeq    sp, sp, #4               @ 020764E0 04d08d02
    strbeq   r0, [r5, #0x455]         @ 020764E4 5504c505
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020764E8 f881bd08
    mov      r0, #3                   @ 020764EC 0300a0e3
    strb     r0, [r6, #9]             @ 020764F0 0900c6e5
    mov      r4, #0                   @ 020764F4 0040a0e3
    strb     r4, [r6, #0xa]           @ 020764F8 0a40c6e5
    bl       sub_020740DC             @ 020764FC f6f6ffeb
    lsr      r1, r0, #0x18            @ 02076500 201ca0e1
    strb     r1, [r5, #0x34]          @ 02076504 3410c5e5
    lsr      r1, r0, #0x10            @ 02076508 2018a0e1
    strb     r1, [r5, #0x35]          @ 0207650C 3510c5e5
    lsr      r1, r0, #8               @ 02076510 2014a0e1
    strb     r1, [r5, #0x36]          @ 02076514 3610c5e5
    strb     r0, [r5, #0x37]          @ 02076518 3700c5e5
    add      r0, r5, #0x38            @ 0207651C 380085e2
    mov      r1, #0x1c                @ 02076520 1c10a0e3
    bl       sub_020761C8             @ 02076524 27ffffeb
    mov      r8, #0x20                @ 02076528 2080a0e3
    mov      r2, r8                   @ 0207652C 0820a0e1
    add      r0, r5, #0x34            @ 02076530 340085e2
    add      r1, r6, #0xb             @ 02076534 0b1086e2
    bl       mi_cpu_copy8             @ 02076538 f046feeb
    ldrh     r2, [r7, #0x18]          @ 0207653C b821d7e1
    ldr      r1, [r7, #0x1c]          @ 02076540 1c1097e5
    mov      r0, r5                   @ 02076544 0500a0e1
    bl       sub_02073EDC             @ 02076548 63f6ffeb
    ldrb     r0, [r5, #0x30]          @ 0207654C 3000d5e5
    cmp      r0, #0                   @ 02076550 000050e3
    strbeq   r4, [r6, #0x2b]          @ 02076554 2b40c605
    addeq    r0, r6, #0x2c            @ 02076558 2c008602
    beq      loc_02076578             @ 0207655C 0500000a
    mov      r2, r8                   @ 02076560 0820a0e1
    add      r0, r5, #0x74            @ 02076564 740085e2
    add      r1, r6, #0x2c            @ 02076568 2c1086e2
    strb     r8, [r6, #0x2b]          @ 0207656C 2b80c6e5
    bl       mi_cpu_copy8             @ 02076570 e246feeb
    add      r0, r6, #0x4c            @ 02076574 4c0086e2
loc_02076578:
    mov      r4, #0                   @ 02076578 0040a0e3
    strb     r4, [r0]                 @ 0207657C 0040c0e5
    mov      r1, #4                   @ 02076580 0410a0e3
    strb     r1, [r0, #1]             @ 02076584 0110c0e5
    ldr      r2, [pc, #0xc0]          @ 02076588 c0209fe5 | ptr 0x02151864
    add      r0, r0, #2               @ 0207658C 020080e2

@ ======================================================================
@ timer_02076590  [arm]  addr=0x02076590 size=0xC8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02076590, timer_020549C4, sub_02075CF4
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076590:
    .arm
    lsl      r3, r4, #1               @ 02076590 8430a0e1
    ldrh     r1, [r2, r3]             @ 02076594 b31092e1
    add      r4, r4, #1               @ 02076598 014084e2
    cmp      r4, #2                   @ 0207659C 020054e3
    asr      r1, r1, #8               @ 020765A0 4114a0e1
    strb     r1, [r0]                 @ 020765A4 0010c0e5
    ldrh     r1, [r2, r3]             @ 020765A8 b31092e1
    strb     r1, [r0, #1]             @ 020765AC 0110c0e5
    add      r0, r0, #2               @ 020765B0 020080e2
    blo      timer_02076590           @ 020765B4 f5ffff3a
    mov      r3, #1                   @ 020765B8 0130a0e3
    mov      r2, #0                   @ 020765BC 0020a0e3
    strb     r3, [r0]                 @ 020765C0 0030c0e5
    add      r1, r0, #2               @ 020765C4 021080e2
    sub      r1, r1, r6               @ 020765C8 061041e0
    sub      r4, r1, #5               @ 020765CC 054041e2
    strb     r2, [r0, #1]             @ 020765D0 0120c0e5
    sub      r1, r4, #4               @ 020765D4 041044e2
    mov      r0, #0x16                @ 020765D8 1600a0e3
    strb     r0, [r6]                 @ 020765DC 0000c6e5
    mov      r0, #3                   @ 020765E0 0300a0e3
    strb     r0, [r6, #1]             @ 020765E4 0100c6e5
    strb     r2, [r6, #2]             @ 020765E8 0220c6e5
    asr      r0, r4, #8               @ 020765EC 4404a0e1
    strb     r0, [r6, #3]             @ 020765F0 0300c6e5
    strb     r4, [r6, #4]             @ 020765F4 0440c6e5
    strb     r3, [r6, #5]             @ 020765F8 0530c6e5
    asr      r0, r1, #0x10            @ 020765FC 4108a0e1
    strb     r0, [r6, #6]             @ 02076600 0600c6e5
    asr      r0, r1, #8               @ 02076604 4104a0e1
    strb     r0, [r6, #7]             @ 02076608 0700c6e5
    strb     r1, [r6, #8]             @ 0207660C 0810c6e5
    mov      r0, r6                   @ 02076610 0600a0e1
    mov      r3, r2                   @ 02076614 0230a0e1
    add      r1, r4, #5               @ 02076618 051084e2
    str      r7, [sp]                 @ 0207661C 00708de5
    bl       timer_020549C4           @ 02076620 e778ffeb
    mov      r0, r5                   @ 02076624 0500a0e1
    mov      r2, r4                   @ 02076628 0420a0e1
    add      r1, r6, #5               @ 0207662C 051086e2
    bl       sub_02075CF4             @ 02076630 affdffeb
    ldr      r1, [pc, #0x18]          @ 02076634 18109fe5
    mov      r0, r6                   @ 02076638 0600a0e1
    ldr      r1, [r1]                 @ 0207663C 001091e5
    blx      r1                       @ 02076640 31ff2fe1
    add      sp, sp, #4               @ 02076644 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02076648 f881bde8
    .word    0x02164F9C          @ 0207664C
    .word    0x02151864          @ 02076650
    .word    0x02164FCC          @ 02076654

@ ======================================================================
@ sub_02076658  [arm]  addr=0x02076658 size=0x2B4  category=unknown
@   - Contains a loop
@   - Calls: timer_020549C4, sub_020761C8, mi_cpu_copy8, sub_02078D64, sub_0207413C, sub_0207873C, sub_02074184, sub_02075CF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076658:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02076658 f84f2de9
    sub      sp, sp, #8               @ 0207665C 08d04de2
    mov      sl, r0                   @ 02076660 00a0a0e1
    ldr      r4, [sl, #0xc]           @ 02076664 0c409ae5
    ldrb     r0, [r4, #0x5ac]         @ 02076668 ac05d4e5
    cmp      r0, #0                   @ 0207666C 000050e3
    beq      loc_0207668C             @ 02076670 0500000a
    mov      r2, #0                   @ 02076674 0020a0e3
    ldr      r0, [pc, #0x280]         @ 02076678 80029fe5 | ptr 0x0211C408
    mov      r3, r2                   @ 0207667C 0230a0e1
    mov      r1, #7                   @ 02076680 0710a0e3
    str      sl, [sp]                 @ 02076684 00a08de5
    bl       timer_020549C4           @ 02076688 cd78ffeb
loc_0207668C:
    mov      r0, #3                   @ 0207668C 0300a0e3
    strb     r0, [r4]                 @ 02076690 0000c4e5
    mov      r0, #0                   @ 02076694 0000a0e3
    strb     r0, [r4, #1]             @ 02076698 0100c4e5
    add      r0, r4, #2               @ 0207669C 020084e2
    mov      r1, #0x2e                @ 020766A0 2e10a0e3
    bl       sub_020761C8             @ 020766A4 c7feffeb
    ldr      sb, [r4, #0x594]         @ 020766A8 949594e5
    lsl      r0, sb, #1               @ 020766AC 8900a0e1
    add      r1, r0, r0, lsr #31      @ 020766B0 a01f80e0
    ldr      r0, [pc, #0x248]         @ 020766B4 48029fe5
    asr      r7, r1, #1               @ 020766B8 c170a0e1
    ldr      r2, [r0]                 @ 020766BC 002090e5
    mov      r0, sb                   @ 020766C0 0900a0e1
    blx      r2                       @ 020766C4 32ff2fe1
    movs     r8, r0                   @ 020766C8 0080b0e1
    moveq    r0, #9                   @ 020766CC 0900a003
    addeq    sp, sp, #8               @ 020766D0 08d08d02
    strbeq   r0, [r4, #0x455]         @ 020766D4 5504c405
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020766D8 f88fbd08
    mov      r0, #0                   @ 020766DC 0000a0e3
    strb     r0, [r8]                 @ 020766E0 0000c8e5
    mov      r2, #2                   @ 020766E4 0220a0e3
    add      r0, r8, #2               @ 020766E8 020088e2
    sub      r1, sb, #0x33            @ 020766EC 331049e2
    strb     r2, [r8, #1]             @ 020766F0 0120c8e5
    bl       sub_020761C8             @ 020766F4 b3feffeb
    sub      r3, sb, #0x31            @ 020766F8 313049e2
    mov      r1, #0                   @ 020766FC 0010a0e3
    add      r2, r8, sb               @ 02076700 092088e0
    strb     r1, [r8, r3]             @ 02076704 0310c8e7
    sub      r1, r2, #0x30            @ 02076708 301042e2
    mov      r0, r4                   @ 0207670C 0400a0e1
    mov      r2, #0x30                @ 02076710 3020a0e3
    bl       mi_cpu_copy8             @ 02076714 7946feeb
    ldr      r0, [pc, #0x1e4]         @ 02076718 e4019fe5
    ldr      r1, [r0]                 @ 0207671C 001090e5
    lsl      r0, r7, #3               @ 02076720 8701a0e1
    blx      r1                       @ 02076724 31ff2fe1
    movs     r5, r0                   @ 02076728 0050b0e1
    bne      loc_02076750             @ 0207672C 0700001a
    ldr      r1, [pc, #0x1d0]         @ 02076730 d0119fe5
    mov      r0, r8                   @ 02076734 0800a0e1
    ldr      r1, [r1]                 @ 02076738 001091e5
    blx      r1                       @ 0207673C 31ff2fe1
    mov      r0, #9                   @ 02076740 0900a0e3
    add      sp, sp, #8               @ 02076744 08d08de2
    strb     r0, [r4, #0x455]         @ 02076748 5504c4e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0207674C f88fbde8
loc_02076750:
    add      r0, r5, r7, lsl #1       @ 02076750 870085e0
    add      fp, r0, r7, lsl #1       @ 02076754 87b080e0
    mov      r1, r8                   @ 02076758 0810a0e1
    mov      r2, sb                   @ 0207675C 0920a0e1
    mov      r3, r7                   @ 02076760 0730a0e1
    str      r0, [sp, #4]             @ 02076764 04008de5
    add      r6, fp, r7, lsl #1       @ 02076768 87608be0
    bl       sub_02078D64             @ 0207676C 7c0900eb
    add      r1, r4, #0x198           @ 02076770 661f84e2
    ldr      r2, [r4, #0x5a0]         @ 02076774 a02594e5
    mov      r0, fp                   @ 02076778 0b00a0e1
    add      r1, r1, #0x400           @ 0207677C 011b81e2
    mov      r3, r7                   @ 02076780 0730a0e1
    bl       sub_02078D64             @ 02076784 760900eb
    add      r1, r4, #0x94            @ 02076788 941084e2
    mov      r0, r6                   @ 0207678C 0600a0e1
    add      r1, r1, #0x400           @ 02076790 011b81e2
    mov      r2, sb                   @ 02076794 0920a0e1
    mov      r3, r7                   @ 02076798 0730a0e1
    bl       sub_02078D64             @ 0207679C 700900eb
    bl       sub_0207413C             @ 020767A0 65f6ffeb
    str      r6, [sp]                 @ 020767A4 00608de5
    mov      r6, r0                   @ 020767A8 0060a0e1
    ldr      r1, [sp, #4]             @ 020767AC 04109de5
    mov      r2, fp                   @ 020767B0 0b20a0e1
    mov      r3, r7                   @ 020767B4 0730a0e1
    mov      r0, r5                   @ 020767B8 0500a0e1
    bl       sub_0207873C             @ 020767BC de0700eb
    mov      r0, r6                   @ 020767C0 0600a0e1
    bl       sub_02074184             @ 020767C4 6ef6ffeb
    ldr      r0, [pc, #0x134]         @ 020767C8 34019fe5
    ldr      r1, [r0]                 @ 020767CC 001090e5
    add      r0, sb, #0x49            @ 020767D0 490089e2
    blx      r1                       @ 020767D4 31ff2fe1
    movs     r6, r0                   @ 020767D8 0060b0e1
    bne      loc_0207680C             @ 020767DC 0a00001a
    ldr      r6, [pc, #0x120]         @ 020767E0 20619fe5
    mov      r0, r8                   @ 020767E4 0800a0e1
    ldr      r1, [r6]                 @ 020767E8 001096e5
    blx      r1                       @ 020767EC 31ff2fe1
    ldr      r1, [r6]                 @ 020767F0 001096e5
    mov      r0, r5                   @ 020767F4 0500a0e1
    blx      r1                       @ 020767F8 31ff2fe1
    mov      r0, #9                   @ 020767FC 0900a0e3
    add      sp, sp, #8               @ 02076800 08d08de2
    strb     r0, [r4, #0x455]         @ 02076804 5504c4e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02076808 f88fbde8
loc_0207680C:
    mov      r0, #0x16                @ 0207680C 1600a0e3
    strb     r0, [r6]                 @ 02076810 0000c6e5
    mov      r0, #3                   @ 02076814 0300a0e3
    strb     r0, [r6, #1]             @ 02076818 0100c6e5
    mov      r0, #0                   @ 0207681C 0000a0e3
    add      r1, sb, #4               @ 02076820 041089e2
    strb     r0, [r6, #2]             @ 02076824 0200c6e5
    asr      r0, r1, #8               @ 02076828 4104a0e1
    strb     r0, [r6, #3]             @ 0207682C 0300c6e5
    strb     r1, [r6, #4]             @ 02076830 0410c6e5
    mov      r0, #0x10                @ 02076834 1000a0e3
    strb     r0, [r6, #5]             @ 02076838 0500c6e5
    asr      r0, sb, #0x10            @ 0207683C 4908a0e1
    strb     r0, [r6, #6]             @ 02076840 0600c6e5
    asr      r0, sb, #8               @ 02076844 4904a0e1
    strb     r0, [r6, #7]             @ 02076848 0700c6e5
    strb     sb, [r6, #8]             @ 0207684C 0890c6e5
    tst      sb, #1                   @ 02076850 010019e3
    add      r0, r6, #9               @ 02076854 090086e2
    beq      loc_02076874             @ 02076858 0500000a
    add      r0, sb, sb, lsr #31      @ 0207685C a90f89e0
    asr      r0, r0, #1               @ 02076860 c000a0e1
    lsl      r0, r0, #1               @ 02076864 8000a0e1
    ldrh     r1, [r5, r0]             @ 02076868 b01095e1
    add      r0, r6, #0xa             @ 0207686C 0a0086e2
    strb     r1, [r6, #9]             @ 02076870 0910c6e5
loc_02076874:
    add      r1, sb, sb, lsr #31      @ 02076874 a91f89e0
    asr      r1, r1, #1               @ 02076878 c110a0e1
    subs     r3, r1, #1               @ 0207687C 013051e2
    bmi      loc_020768A8             @ 02076880 0800004a
loc_02076884:
    lsl      r2, r3, #1               @ 02076884 8320a0e1
    ldrh     r1, [r5, r2]             @ 02076888 b21095e1
    subs     r3, r3, #1               @ 0207688C 013053e2
    asr      r1, r1, #8               @ 02076890 4114a0e1
    strb     r1, [r0]                 @ 02076894 0010c0e5
    ldrh     r1, [r5, r2]             @ 02076898 b21095e1
    strb     r1, [r0, #1]             @ 0207689C 0110c0e5
    add      r0, r0, #2               @ 020768A0 020080e2
    bpl      loc_02076884             @ 020768A4 f6ffff5a
loc_020768A8:
    mov      r2, #0                   @ 020768A8 0020a0e3
    mov      r0, r6                   @ 020768AC 0600a0e1
    mov      r3, r2                   @ 020768B0 0230a0e1
    add      r1, sb, #9               @ 020768B4 091089e2
    str      sl, [sp]                 @ 020768B8 00a08de5
    bl       timer_020549C4           @ 020768BC 4078ffeb
    mov      r0, r4                   @ 020768C0 0400a0e1
    add      r1, r6, #5               @ 020768C4 051086e2
    add      r2, sb, #4               @ 020768C8 042089e2
    bl       sub_02075CF4             @ 020768CC 08fdffeb
    ldr      r4, [pc, #0x30]          @ 020768D0 30409fe5
    mov      r0, r6                   @ 020768D4 0600a0e1
    ldr      r1, [r4]                 @ 020768D8 001094e5
    blx      r1                       @ 020768DC 31ff2fe1
    ldr      r1, [r4]                 @ 020768E0 001094e5
    mov      r0, r5                   @ 020768E4 0500a0e1
    blx      r1                       @ 020768E8 31ff2fe1
    ldr      r1, [r4]                 @ 020768EC 001094e5
    mov      r0, r8                   @ 020768F0 0800a0e1
    blx      r1                       @ 020768F4 31ff2fe1
    add      sp, sp, #8               @ 020768F8 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020768FC f88fbde8
    .word    0x0211C408          @ 02076900
    .word    0x02164F9C          @ 02076904
    .word    0x02164FCC          @ 02076908

@ ======================================================================
@ sub_0207690C  [arm]  addr=0x0207690C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02076038
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207690C:
    .arm
    push     {r4, lr}                 @ 0207690C 10402de9
    mov      r4, r0                   @ 02076910 0040a0e1
    bl       thunk_02076038           @ 02076914 c7fdffeb
    cmp      r0, #7                   @ 02076918 070050e3
    movne    r0, #1                   @ 0207691C 0100a013
    popne    {r4, pc}                 @ 02076920 1080bd18
    mov      r0, r4                   @ 02076924 0400a0e1
    bl       thunk_02076038           @ 02076928 c2fdffeb
    cmp      r0, #6                   @ 0207692C 060050e3
    movne    r0, #1                   @ 02076930 0100a013
    moveq    r0, #0                   @ 02076934 0000a003
    pop      {r4, pc}                 @ 02076938 1080bde8

@ ======================================================================
@ sub_0207693C  [arm]  addr=0x0207693C size=0xCC  category=unknown
@   - Contains a loop
@   - Calls: sub_020764B8, thunk_02076038, sub_02075368, sub_0207690C, sub_02076360, sub_02076658, sub_02075304, timer_02073F80
@   - Called from 1 known site(s)
@ ======================================================================
sub_0207693C:
    .arm
    push     {r3, r4, r5, lr}         @ 0207693C 38402de9
    mov      r5, r0                   @ 02076940 0050a0e1
    ldr      r4, [r5, #0xc]           @ 02076944 0c4095e5
    bl       sub_020764B8             @ 02076948 dafeffeb
loc_0207694C:
    mov      r0, r5                   @ 0207694C 0500a0e1
    bl       thunk_02076038           @ 02076950 b8fdffeb
    cmp      r0, #9                   @ 02076954 090050e3
    moveq    r0, #1                   @ 02076958 0100a003
    popeq    {r3, r4, r5, pc}         @ 0207695C 3880bd08
    cmp      r0, #4                   @ 02076960 040050e3
    beq      loc_02076974             @ 02076964 0200000a
    ldrb     r0, [r4, #0x31]          @ 02076968 3100d4e5
    cmp      r0, #0                   @ 0207696C 000050e3
    beq      loc_0207694C             @ 02076970 f5ffff0a
loc_02076974:
    ldrb     r0, [r4, #0x31]          @ 02076974 3100d4e5
    cmp      r0, #0                   @ 02076978 000050e3
    beq      loc_020769A8             @ 0207697C 0900000a
    mov      r0, r4                   @ 02076980 0400a0e1
    bl       sub_02075368             @ 02076984 77faffeb
    mov      r0, r5                   @ 02076988 0500a0e1
    bl       sub_0207690C             @ 0207698C deffffeb
    cmp      r0, #0                   @ 02076990 000050e3
    movne    r0, #1                   @ 02076994 0100a013
    popne    {r3, r4, r5, pc}         @ 02076998 3880bd18
    mov      r0, r5                   @ 0207699C 0500a0e1
    bl       sub_02076360             @ 020769A0 6efeffeb
    b        loc_020769F8             @ 020769A4 130000ea
loc_020769A8:
    mov      r0, r5                   @ 020769A8 0500a0e1
    bl       sub_02076658             @ 020769AC 29ffffeb
    mov      r0, r4                   @ 020769B0 0400a0e1
    bl       sub_02075304             @ 020769B4 52faffeb
    ldrb     r0, [r4, #0x30]          @ 020769B8 3000d4e5
    cmp      r0, #0                   @ 020769BC 000050e3
    beq      loc_020769D4             @ 020769C0 0300000a
    ldrh     r2, [r5, #0x18]          @ 020769C4 b821d5e1
    ldr      r1, [r5, #0x1c]          @ 020769C8 1c1095e5
    mov      r0, r4                   @ 020769CC 0400a0e1
    bl       timer_02073F80           @ 020769D0 6af5ffeb
loc_020769D4:
    mov      r0, r4                   @ 020769D4 0400a0e1
    bl       sub_02075368             @ 020769D8 62faffeb
    mov      r0, r5                   @ 020769DC 0500a0e1
    bl       sub_02076360             @ 020769E0 5efeffeb
    mov      r0, r5                   @ 020769E4 0500a0e1
    bl       sub_0207690C             @ 020769E8 c7ffffeb
    cmp      r0, #0                   @ 020769EC 000050e3
    movne    r0, #1                   @ 020769F0 0100a013
    popne    {r3, r4, r5, pc}         @ 020769F4 3880bd18
loc_020769F8:
    mov      r0, #8                   @ 020769F8 0800a0e3
    strb     r0, [r4, #0x455]         @ 020769FC 5504c4e5
    mov      r0, #0                   @ 02076A00 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02076A04 3880bde8

@ ======================================================================
@ sub_02076A08  [arm]  addr=0x02076A08 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020543DC, sub_02077D3C, sub_02077490, sub_0207693C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076A08:
    .arm
    push     {r3, r4, r5, lr}         @ 02076A08 38402de9
    mov      r5, r0                   @ 02076A0C 0050a0e1
    ldrb     r1, [r5, #8]             @ 02076A10 0810d5e5
    ldr      r4, [r5, #0xc]           @ 02076A14 0c4095e5
    cmp      r1, #4                   @ 02076A18 040051e3
    beq      loc_02076A30             @ 02076A1C 0300000a
    bl       sub_020543DC             @ 02076A20 6d76ffeb
    cmp      r0, #0                   @ 02076A24 000050e3
    movne    r0, #1                   @ 02076A28 0100a013
    popne    {r3, r4, r5, pc}         @ 02076A2C 3880bd18
loc_02076A30:
    mov      r1, #0                   @ 02076A30 0010a0e3
    strb     r1, [r4, #0x455]         @ 02076A34 5514c4e5
    str      r1, [r4, #0x1d4]         @ 02076A38 d41184e5
    add      r0, r4, #0x2ec           @ 02076A3C bb0f84e2
    strb     r1, [r4, #0x454]         @ 02076A40 5414c4e5
    bl       sub_02077D3C             @ 02076A44 bc0400eb
    add      r0, r4, #0x3a4           @ 02076A48 e90f84e2
    bl       sub_02077490             @ 02076A4C 8f0200eb
    mov      r0, r5                   @ 02076A50 0500a0e1
    bl       sub_0207693C             @ 02076A54 b8ffffeb
    pop      {r3, r4, r5, pc}         @ 02076A58 3880bde8

@ ======================================================================
@ timer_02076A5C  [arm]  addr=0x02076A5C size=0xD8  category=timer (inferred)
@   - Contains a loop
@   - Calls: timer_02075C88, sub_02075D20, thunk_02076038
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076A5C:
    .arm
    push     {r4, r5, r6, lr}         @ 02076A5C 70402de9
    mov      r5, r1                   @ 02076A60 0150a0e1
    ldr      r4, [r5, #0xc]           @ 02076A64 0c4095e5
    mov      r6, r0                   @ 02076A68 0060a0e1
    ldr      ip, [r4, #0x824]         @ 02076A6C 24c894e5
    cmp      ip, #0                   @ 02076A70 00005ce3
    beq      loc_02076AE0             @ 02076A74 1900000a
    ldrb     r0, [r4, #0x456]         @ 02076A78 5604d4e5
    cmp      r0, #0                   @ 02076A7C 000050e3
    bne      loc_02076AE0             @ 02076A80 1600001a
    ldr      r3, [r4, #0x82c]         @ 02076A84 2c3894e5
    ldr      r1, [r4, #0x828]         @ 02076A88 281894e5
    mov      r2, r5                   @ 02076A8C 0520a0e1
    add      r0, ip, r3               @ 02076A90 03008ce0
    sub      r1, r1, r3               @ 02076A94 031041e0
    bl       timer_02075C88           @ 02076A98 7afcffeb
    cmp      r0, #0                   @ 02076A9C 000050e3
    beq      loc_02076AC4             @ 02076AA0 0700000a
    ldr      r1, [pc, #0x84]          @ 02076AA4 84109fe5
    ldr      r0, [r4, #0x824]         @ 02076AA8 240894e5
    ldr      r1, [r1]                 @ 02076AAC 001091e5
    blx      r1                       @ 02076AB0 31ff2fe1
    mov      r0, #0                   @ 02076AB4 0000a0e3
    str      r0, [r4, #0x824]         @ 02076AB8 240884e5
    str      r0, [r6]                 @ 02076ABC 000086e5
    pop      {r4, r5, r6, pc}         @ 02076AC0 7080bde8
loc_02076AC4:
    ldr      r1, [r4, #0x824]         @ 02076AC4 241894e5
    mov      r0, r4                   @ 02076AC8 0400a0e1
    bl       sub_02075D20             @ 02076ACC 93fcffeb
    ldrb     r0, [r4, #0x456]         @ 02076AD0 5604d4e5
    cmp      r0, #0                   @ 02076AD4 000050e3
    moveq    r0, #0                   @ 02076AD8 0000a003
    streq    r0, [r4, #0x824]         @ 02076ADC 24088405
loc_02076AE0:
    ldr      r0, [r4, #0x824]         @ 02076AE0 240894e5
    cmp      r0, #0                   @ 02076AE4 000050e3
    bne      loc_02076B10             @ 02076AE8 0800001a
loc_02076AEC:
    mov      r0, r5                   @ 02076AEC 0500a0e1
    bl       thunk_02076038           @ 02076AF0 50fdffeb
    cmp      r0, #9                   @ 02076AF4 090050e3
    moveq    r0, #0                   @ 02076AF8 0000a003
    streq    r0, [r6]                 @ 02076AFC 00008605
    popeq    {r4, r5, r6, pc}         @ 02076B00 7080bd08
    ldr      r0, [r4, #0x824]         @ 02076B04 240894e5
    cmp      r0, #0                   @ 02076B08 000050e3
    beq      loc_02076AEC             @ 02076B0C f6ffff0a
loc_02076B10:
    ldr      r1, [r4, #0x828]         @ 02076B10 281894e5
    ldr      r0, [r4, #0x82c]         @ 02076B14 2c0894e5
    sub      r0, r1, r0               @ 02076B18 000041e0
    str      r0, [r6]                 @ 02076B1C 000086e5
    ldr      r1, [r4, #0x824]         @ 02076B20 241894e5
    ldr      r0, [r4, #0x82c]         @ 02076B24 2c0894e5
    add      r0, r1, r0               @ 02076B28 000081e0
    pop      {r4, r5, r6, pc}         @ 02076B2C 7080bde8
    .word    0x02164FCC          @ 02076B30

@ ======================================================================
@ sub_02076B34  [arm]  addr=0x02076B34 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02076B74
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076B34:
    .arm
    push     {r4, lr}                 @ 02076B34 10402de9
    ldr      r4, [r1, #0xc]           @ 02076B38 0c4091e5
    ldr      r2, [r4, #0x828]         @ 02076B3C 282894e5
    ldr      r1, [r4, #0x82c]         @ 02076B40 2c1894e5
    sub      r2, r2, r1               @ 02076B44 012042e0
    cmp      r0, r2                   @ 02076B48 020050e1
    blo      sub_02076B74             @ 02076B4C 0800003a
    ldr      r0, [r4, #0x824]         @ 02076B50 240894e5
    cmp      r0, #0                   @ 02076B54 000050e3
    beq      loc_02076B68             @ 02076B58 0200000a
    ldr      r1, [pc, #0x1c]          @ 02076B5C 1c109fe5
    ldr      r1, [r1]                 @ 02076B60 001091e5
    blx      r1                       @ 02076B64 31ff2fe1
loc_02076B68:
    mov      r0, #0                   @ 02076B68 0000a0e3
    str      r0, [r4, #0x824]         @ 02076B6C 240884e5
    pop      {r4, pc}                 @ 02076B70 1080bde8

@ ======================================================================
@ sub_02076B74  [arm]  addr=0x02076B74 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076B74:
    .arm
    add      r0, r1, r0               @ 02076B74 000081e0
    str      r0, [r4, #0x82c]         @ 02076B78 2c0884e5
    pop      {r4, pc}                 @ 02076B7C 1080bde8
    .word    0x02164FCC          @ 02076B80

@ ======================================================================
@ timer_02076B84  [arm]  addr=0x02076B84 size=0x144  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02054644, mi_cpu_copy8, timer_02054740, sub_02075D20
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076B84:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02076B84 78402de9
    sub      sp, sp, #4               @ 02076B88 04d04de2
    mov      r5, r0                   @ 02076B8C 0050a0e1
    ldr      r4, [r5, #0xc]           @ 02076B90 0c4095e5
    ldr      r0, [r4, #0x824]         @ 02076B94 240894e5
    cmp      r0, #0                   @ 02076B98 000050e3
    ldr      r0, [r5, #0x50]          @ 02076B9C 500095e5
    bne      loc_02076C24             @ 02076BA0 1f00001a
    cmp      r0, #5                   @ 02076BA4 050050e3
    addlo    sp, sp, #4               @ 02076BA8 04d08d32
    poplo    {r3, r4, r5, r6, pc}     @ 02076BAC 7880bd38
    add      r0, sp, #0               @ 02076BB0 00008de2
    mov      r1, r5                   @ 02076BB4 0510a0e1
    bl       sub_02054644             @ 02076BB8 a176ffeb
    ldrb     r2, [r0, #3]             @ 02076BBC 0320d0e5
    ldrb     r0, [r0, #4]             @ 02076BC0 0400d0e5
    ldr      r1, [pc, #0xf4]          @ 02076BC4 f4109fe5
    add      r0, r0, r2, lsl #8       @ 02076BC8 020480e0
    add      r0, r0, #5               @ 02076BCC 050080e2
    str      r0, [sp]                 @ 02076BD0 00008de5
    cmp      r0, r1                   @ 02076BD4 010050e1
    movhi    r0, #9                   @ 02076BD8 0900a083
    addhi    sp, sp, #4               @ 02076BDC 04d08d82
    strbhi   r0, [r4, #0x455]         @ 02076BE0 5504c485
    pophi    {r3, r4, r5, r6, pc}     @ 02076BE4 7880bd88
    ldr      r1, [pc, #0xd4]          @ 02076BE8 d4109fe5
    ldr      r1, [r1]                 @ 02076BEC 001091e5
    blx      r1                       @ 02076BF0 31ff2fe1
    cmp      r0, #0                   @ 02076BF4 000050e3
    str      r0, [r4, #0x824]         @ 02076BF8 240884e5
    moveq    r0, #9                   @ 02076BFC 0900a003
    addeq    sp, sp, #4               @ 02076C00 04d08d02
    strbeq   r0, [r4, #0x455]         @ 02076C04 5504c405
    popeq    {r3, r4, r5, r6, pc}     @ 02076C08 7880bd08
    ldr      r1, [sp]                 @ 02076C0C 00109de5
    mov      r0, #0                   @ 02076C10 0000a0e3
    str      r1, [r4, #0x828]         @ 02076C14 281884e5
    str      r0, [r4, #0x82c]         @ 02076C18 2c0884e5
    strb     r0, [r4, #0x456]         @ 02076C1C 5604c4e5
    b        loc_02076C30             @ 02076C20 020000ea
loc_02076C24:
    cmp      r0, #0                   @ 02076C24 000050e3
    addeq    sp, sp, #4               @ 02076C28 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 02076C2C 7880bd08
loc_02076C30:
    add      r0, sp, #0               @ 02076C30 00008de2
    mov      r1, r5                   @ 02076C34 0510a0e1
    bl       sub_02054644             @ 02076C38 8176ffeb
    ldr      r3, [r4, #0x828]         @ 02076C3C 283894e5
    ldr      r2, [r4, #0x82c]         @ 02076C40 2c2894e5
    ldr      r1, [sp]                 @ 02076C44 00109de5
    sub      r2, r3, r2               @ 02076C48 022043e0
    cmp      r1, r2                   @ 02076C4C 020051e1
    strhs    r2, [sp]                 @ 02076C50 00208d25
    movhs    r6, #1                   @ 02076C54 0160a023
    ldr      r3, [r4, #0x824]         @ 02076C58 243894e5
    ldr      r1, [r4, #0x82c]         @ 02076C5C 2c1894e5
    ldr      r2, [sp]                 @ 02076C60 00209de5
    add      r1, r3, r1               @ 02076C64 011083e0
    movlo    r6, #0                   @ 02076C68 0060a033
    bl       mi_cpu_copy8             @ 02076C6C 2345feeb
    ldr      r0, [sp]                 @ 02076C70 00009de5
    mov      r1, r5                   @ 02076C74 0510a0e1
    bl       timer_02054740           @ 02076C78 b076ffeb
    cmp      r6, #0                   @ 02076C7C 000056e3
    beq      loc_02076CA8             @ 02076C80 0800000a
    ldr      r1, [r4, #0x824]         @ 02076C84 241894e5
    mov      r0, r4                   @ 02076C88 0400a0e1
    bl       sub_02075D20             @ 02076C8C 23fcffeb
    ldrb     r0, [r4, #0x456]         @ 02076C90 5604d4e5
    add      sp, sp, #4               @ 02076C94 04d08de2
    cmp      r0, #0                   @ 02076C98 000050e3
    moveq    r0, #0                   @ 02076C9C 0000a003
    streq    r0, [r4, #0x824]         @ 02076CA0 24088405
    pop      {r3, r4, r5, r6, pc}     @ 02076CA4 7880bde8
loc_02076CA8:
    ldr      r1, [r4, #0x82c]         @ 02076CA8 2c1894e5
    ldr      r0, [sp]                 @ 02076CAC 00009de5
    add      r0, r1, r0               @ 02076CB0 000081e0
    str      r0, [r4, #0x82c]         @ 02076CB4 2c0884e5
    add      sp, sp, #4               @ 02076CB8 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 02076CBC 7880bde8
    .word    0x00004805          @ 02076CC0
    .word    0x02164F9C          @ 02076CC4

@ ======================================================================
@ timer_02076CC8  [arm]  addr=0x02076CC8 size=0x78  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02076B84
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076CC8:
    .arm
    push     {r3, r4, r5, lr}         @ 02076CC8 38402de9
    mov      r5, r0                   @ 02076CCC 0050a0e1
    ldr      r4, [r5, #0xc]           @ 02076CD0 0c4095e5
    ldr      r0, [r4, #0x824]         @ 02076CD4 240894e5
    cmp      r0, #0                   @ 02076CD8 000050e3
    ldrbne   r0, [r4, #0x456]         @ 02076CDC 5604d415
    cmpne    r0, #0                   @ 02076CE0 00005013
    bne      loc_02076CF0             @ 02076CE4 0100001a
    mov      r0, r5                   @ 02076CE8 0500a0e1
    bl       timer_02076B84           @ 02076CEC a4ffffeb
loc_02076CF0:
    ldr      r1, [r4, #0x824]         @ 02076CF0 241894e5
    cmp      r1, #0                   @ 02076CF4 000051e3
    ldrbne   r0, [r4, #0x456]         @ 02076CF8 5604d415
    cmpne    r0, #0                   @ 02076CFC 00005013
    ldrne    r1, [r4, #0x828]         @ 02076D00 28189415
    ldrne    r0, [r4, #0x82c]         @ 02076D04 2c089415
    subne    r0, r1, r0               @ 02076D08 00004110
    popne    {r3, r4, r5, pc}         @ 02076D0C 3880bd18
    cmp      r1, #0                   @ 02076D10 000051e3
    bne      loc_02076D38             @ 02076D14 0700001a
    ldrb     r0, [r5, #8]             @ 02076D18 0800d5e5
    cmp      r0, #4                   @ 02076D1C 040050e3
    bne      loc_02076D30             @ 02076D20 0200001a
    ldrb     r0, [r4, #0x455]         @ 02076D24 5504d4e5
    cmp      r0, #9                   @ 02076D28 090050e3
    bne      loc_02076D38             @ 02076D2C 0100001a
loc_02076D30:
    mvn      r0, #0                   @ 02076D30 0000e0e3
    pop      {r3, r4, r5, pc}         @ 02076D34 3880bde8
loc_02076D38:
    mov      r0, #0                   @ 02076D38 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02076D3C 3880bde8

@ ======================================================================
@ timer_02076D40  [arm]  addr=0x02076D40 size=0x138  category=timer (inferred)
@   - Contains a loop
@   - Calls: mi_cpu_copy8, sub_02075A6C, timer_020549C4
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076D40:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02076D40 f04f2de9
    sub      sp, sp, #0xc             @ 02076D44 0cd04de2
    ldr      r4, [sp, #0x30]          @ 02076D48 30409de5
    mov      sb, r1                   @ 02076D4C 0190a0e1
    mov      r1, r4                   @ 02076D50 0410a0e1
    ldr      r1, [r1, #0xc]           @ 02076D54 0c1091e5
    mov      sl, r0                   @ 02076D58 00a0a0e1
    mov      r0, #0                   @ 02076D5C 0000a0e3
    str      r4, [sp, #0x30]          @ 02076D60 30408de5
    str      r1, [sp, #8]             @ 02076D64 08108de5
    mov      r8, r2                   @ 02076D68 0280a0e1
    add      r5, sb, r3               @ 02076D6C 035089e0
    str      r0, [sp, #4]             @ 02076D70 04008de5
loc_02076D74:
    ldr      r0, [pc, #0xf0]          @ 02076D74 f0009fe5
    ldr      r1, [pc, #0xf0]          @ 02076D78 f0109fe5
    mov      r6, r0                   @ 02076D7C 0060a0e1
    cmp      r5, r0                   @ 02076D80 000055e1
    movle    r6, r5                   @ 02076D84 0560a0d1
    ldr      r1, [r1]                 @ 02076D88 001091e5
    add      r0, r6, #0x19            @ 02076D8C 190086e2
    blx      r1                       @ 02076D90 31ff2fe1
    movs     r4, r0                   @ 02076D94 0040b0e1
    beq      loc_02076E60             @ 02076D98 3000000a
    mov      r7, r6                   @ 02076D9C 0670a0e1
    cmp      sb, r6                   @ 02076DA0 060059e1
    movlo    r7, sb                   @ 02076DA4 0970a031
    mov      r0, sl                   @ 02076DA8 0a00a0e1
    add      r1, r4, #5               @ 02076DAC 051084e2
    mov      r2, r7                   @ 02076DB0 0720a0e1
    sub      fp, r6, r7               @ 02076DB4 07b046e0
    bl       mi_cpu_copy8             @ 02076DB8 d044feeb
    add      r1, r4, #5               @ 02076DBC 051084e2
    mov      r0, r8                   @ 02076DC0 0800a0e1
    add      r1, r1, r7               @ 02076DC4 071081e0
    mov      r2, fp                   @ 02076DC8 0b20a0e1
    add      sl, sl, r7               @ 02076DCC 07a08ae0
    sub      sb, sb, r7               @ 02076DD0 079049e0
    bl       mi_cpu_copy8             @ 02076DD4 c944feeb
    mov      r0, #0x17                @ 02076DD8 1700a0e3
    strb     r0, [r4]                 @ 02076DDC 0000c4e5
    mov      r0, #3                   @ 02076DE0 0300a0e3
    strb     r0, [r4, #1]             @ 02076DE4 0100c4e5
    mov      r0, #0                   @ 02076DE8 0000a0e3
    strb     r0, [r4, #2]             @ 02076DEC 0200c4e5
    asr      r0, r6, #8               @ 02076DF0 4604a0e1
    strb     r0, [r4, #3]             @ 02076DF4 0300c4e5
    ldr      r0, [sp, #8]             @ 02076DF8 08009de5
    mov      r1, r4                   @ 02076DFC 0410a0e1
    add      r8, r8, fp               @ 02076E00 0b8088e0
    strb     r6, [r4, #4]             @ 02076E04 0460c4e5
    bl       sub_02075A6C             @ 02076E08 17fbffeb
    ldr      r1, [sp, #0x30]          @ 02076E0C 30109de5
    mov      r7, r0                   @ 02076E10 0070a0e1
    mov      r2, #0                   @ 02076E14 0020a0e3
    str      r1, [sp]                 @ 02076E18 00108de5
    mov      r0, r4                   @ 02076E1C 0400a0e1
    mov      r1, r7                   @ 02076E20 0710a0e1
    mov      r3, r2                   @ 02076E24 0230a0e1
    bl       timer_020549C4           @ 02076E28 e576ffeb
    cmp      r0, r7                   @ 02076E2C 070050e1
    ldr      r1, [pc, #0x3c]          @ 02076E30 3c109fe5
    mov      r0, r4                   @ 02076E34 0400a0e1
    ldr      r1, [r1]                 @ 02076E38 001091e5
    movlo    r6, #0                   @ 02076E3C 0060a033
    blx      r1                       @ 02076E40 31ff2fe1
    ldr      r0, [sp, #4]             @ 02076E44 04009de5
    subs     r5, r5, r6               @ 02076E48 065055e0
    add      r0, r0, r6               @ 02076E4C 060080e0
    str      r0, [sp, #4]             @ 02076E50 04008de5
    beq      loc_02076E60             @ 02076E54 0100000a
    cmp      r6, #0                   @ 02076E58 000056e3
    bne      loc_02076D74             @ 02076E5C c4ffff1a
loc_02076E60:
    ldr      r0, [sp, #4]             @ 02076E60 04009de5
    add      sp, sp, #0xc             @ 02076E64 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02076E68 f08fbde8
    .word    0x00000B4F          @ 02076E6C
    .word    0x02164F9C          @ 02076E70
    .word    0x02164FCC          @ 02076E74

@ ======================================================================
@ timer_02076E78  [arm]  addr=0x02076E78 size=0x84  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02075A6C, timer_020549C4
@   - Called from 1 known site(s)
@ ======================================================================
timer_02076E78:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02076E78 f8402de9
    sub      sp, sp, #0x20            @ 02076E7C 20d04de2
    mov      r5, r0                   @ 02076E80 0050a0e1
    ldr      r4, [r5, #0xc]           @ 02076E84 0c4095e5
    ldrb     r0, [r4, #0x455]         @ 02076E88 5504d4e5
    cmp      r0, #8                   @ 02076E8C 080050e3
    bne      loc_02076EEC             @ 02076E90 1500001a
    add      r6, sp, #4               @ 02076E94 04608de2
    mov      r7, #0                   @ 02076E98 0070a0e3
    mov      lr, #0x15                @ 02076E9C 15e0a0e3
    mov      ip, #3                   @ 02076EA0 03c0a0e3
    mov      r3, #2                   @ 02076EA4 0230a0e3
    mov      r2, #1                   @ 02076EA8 0120a0e3
    mov      r0, r4                   @ 02076EAC 0400a0e1
    mov      r1, r6                   @ 02076EB0 0610a0e1
    strb     lr, [sp, #4]             @ 02076EB4 04e0cde5
    strb     ip, [sp, #5]             @ 02076EB8 05c0cde5
    strb     r7, [sp, #6]             @ 02076EBC 0670cde5
    strb     r7, [sp, #7]             @ 02076EC0 0770cde5
    strb     r3, [sp, #8]             @ 02076EC4 0830cde5
    strb     r2, [sp, #9]             @ 02076EC8 0920cde5
    strb     r7, [sp, #0xa]           @ 02076ECC 0a70cde5
    bl       sub_02075A6C             @ 02076ED0 e5faffeb
    mov      r1, r0                   @ 02076ED4 0010a0e1
    mov      r0, r6                   @ 02076ED8 0600a0e1
    mov      r2, r7                   @ 02076EDC 0720a0e1
    mov      r3, r7                   @ 02076EE0 0730a0e1
    str      r5, [sp]                 @ 02076EE4 00508de5
    bl       timer_020549C4           @ 02076EE8 b576ffeb
loc_02076EEC:
    mov      r0, #0                   @ 02076EEC 0000a0e3
    strb     r0, [r4, #0x455]         @ 02076EF0 5504c4e5
    add      sp, sp, #0x20            @ 02076EF4 20d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02076EF8 f880bde8

@ ======================================================================
@ sub_02076EFC  [arm]  addr=0x02076EFC size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02076EFC:
    .arm
    push     {r4, lr}                 @ 02076EFC 10402de9
    ldr      r4, [r0, #0xc]           @ 02076F00 0c4090e5
    mov      r0, #0                   @ 02076F04 0000a0e3
    strb     r0, [r4, #0x455]         @ 02076F08 5504c4e5
    ldr      r0, [r4, #0x824]         @ 02076F0C 240894e5
    cmp      r0, #0                   @ 02076F10 000050e3
    beq      loc_02076F24             @ 02076F14 0200000a
    ldr      r1, [pc, #0x10]          @ 02076F18 10109fe5
    ldr      r1, [r1]                 @ 02076F1C 001091e5
    blx      r1                       @ 02076F20 31ff2fe1
loc_02076F24:
    mov      r0, #0                   @ 02076F24 0000a0e3
    str      r0, [r4, #0x824]         @ 02076F28 240884e5
    pop      {r4, pc}                 @ 02076F2C 1080bde8
    .word    0x02164FCC          @ 02076F30

@ ======================================================================
@ wifi_net_02076F34  [arm]  addr=0x02076F34 size=0x30  category=wifi_net
@   - References strings: "[SDK+UBIQUITOUS:SSL]"
@   - Calls: thunk_02000B64
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02076F34:
    .arm
    push     {r4, lr}                 @ 02076F34 10402de9
    mov      r4, r0                   @ 02076F38 0040a0e1
    ldr      r0, [pc, #0x18]          @ 02076F3C 18009fe5 | string "[SDK+UBIQUITOUS:SSL]"
    bl       thunk_02000B64           @ 02076F40 0727feeb
    ldr      r0, [pc, #0x14]          @ 02076F44 14009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02076F48 040090e5
    ldr      r0, [r0, #0xa4]          @ 02076F4C a40090e5
    cmp      r0, #0                   @ 02076F50 000050e3
    strbne   r4, [r0, #9]             @ 02076F54 0940c015
    pop      {r4, pc}                 @ 02076F58 1080bde8
    .word    0x02000C44          @ 02076F5C | ptr to string "[SDK+UBIQUITOUS:SSL]"
    .word    0x0215C1E0          @ 02076F60

