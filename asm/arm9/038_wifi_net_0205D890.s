@ FILE 038_wifi_net_0205D890.s  addr=0x0205D890-0x0205DCE4  category=wifi_net
@ Mostly: Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ wifi_net_0205D890  [arm]  addr=0x0205D890 size=0x148  category=wifi_net
@   - References strings: "http://" | "https://"
@   - Calls: strlen_0201E9F8, memcpy_0201EADC, memcpy_0201ECDC, sub_020201C0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0205D890:
    .arm
    push     {r4, r5, r6, lr}         @ 0205D890 70402de9
    mov      r6, r1                   @ 0205D894 0160a0e1
    mov      r5, r0                   @ 0205D898 0050a0e1
    mov      r0, r6                   @ 0205D89C 0600a0e1
    mov      r4, #0                   @ 0205D8A0 0040a0e3
    bl       strlen_0201E9F8          @ 0205D8A4 5304ffeb
    cmp      r0, #0x100               @ 0205D8A8 010c50e3
    movhs    r0, r4                   @ 0205D8AC 0400a021
    pophs    {r4, r5, r6, pc}         @ 0205D8B0 7080bd28
    add      r0, r5, #0x24            @ 0205D8B4 240085e2
    mov      r1, r6                   @ 0205D8B8 0610a0e1
    add      r0, r0, #0x1000          @ 0205D8BC 010a80e2
    mov      r2, #0x100               @ 0205D8C0 012ca0e3
    bl       memcpy_0201EADC          @ 0205D8C4 8404ffeb
    mov      r0, r6                   @ 0205D8C8 0600a0e1
    bl       strlen_0201E9F8          @ 0205D8CC 4904ffeb
    add      r1, r5, #0x24            @ 0205D8D0 241085e2
    mov      r6, r0                   @ 0205D8D4 0060a0e1
    add      r0, r1, #0x1000          @ 0205D8D8 010a81e2
    bl       strlen_0201E9F8          @ 0205D8DC 4504ffeb
    cmp      r6, r0                   @ 0205D8E0 000056e1
    movne    r0, r4                   @ 0205D8E4 0400a011
    popne    {r4, r5, r6, pc}         @ 0205D8E8 7080bd18
    add      r0, r5, #0x24            @ 0205D8EC 240085e2
    ldr      r1, [pc, #0xd0]          @ 0205D8F0 d0109fe5 | string "http://"
    add      r0, r0, #0x1000          @ 0205D8F4 010a80e2
    bl       memcpy_0201ECDC          @ 0205D8F8 f704ffeb
    cmp      r0, #0                   @ 0205D8FC 000050e3
    beq      loc_0205D924             @ 0205D900 0700000a
    add      r0, r5, #0x2b            @ 0205D904 2b0085e2
    add      r1, r5, #0x1000          @ 0205D908 011a85e2
    add      r3, r0, #0x1000          @ 0205D90C 013a80e2
    add      r0, r5, #0x1100          @ 0205D910 110c85e2
    mov      r2, #0x50                @ 0205D914 5020a0e3
    str      r3, [r1, #0x124]         @ 0205D918 243181e5
    str      r4, [r1, #0x130]         @ 0205D91C 304181e5
    b        loc_0205D95C             @ 0205D920 0d0000ea
loc_0205D924:
    add      r0, r5, #0x24            @ 0205D924 240085e2
    ldr      r1, [pc, #0x9c]          @ 0205D928 9c109fe5 | string "https://"
    add      r0, r0, #0x1000          @ 0205D92C 010a80e2
    bl       memcpy_0201ECDC          @ 0205D930 e904ffeb
    cmp      r0, #0                   @ 0205D934 000050e3
    moveq    r0, r4                   @ 0205D938 0400a001
    popeq    {r4, r5, r6, pc}         @ 0205D93C 7080bd08
    mov      r3, #1                   @ 0205D940 0130a0e3
    add      r1, r5, #0x1000          @ 0205D944 011a85e2
    add      ip, r0, #8               @ 0205D948 08c080e2
    rsb      r2, r3, #0x1bc           @ 0205D94C 6f2f63e2
    add      r0, r5, #0x1100          @ 0205D950 110c85e2
    str      ip, [r1, #0x124]         @ 0205D954 24c181e5
    str      r3, [r1, #0x130]         @ 0205D958 303181e5
loc_0205D95C:
    strh     r2, [r0, #0x34]          @ 0205D95C b423c0e1
    add      r0, r5, #0x1000          @ 0205D960 010a85e2
    ldr      r0, [r0, #0x124]         @ 0205D964 240190e5
    ldr      r1, [pc, #0x60]          @ 0205D968 60109fe5 | ptr 0x021504D4
    bl       memcpy_0201ECDC          @ 0205D96C da04ffeb
    cmp      r0, #0                   @ 0205D970 000050e3
    movne    r1, #0                   @ 0205D974 0010a013
    strbne   r1, [r0]                 @ 0205D978 0010c015
    addne    r4, r0, #1               @ 0205D97C 01408012
    add      r0, r5, #0x1000          @ 0205D980 010a85e2
    ldr      r0, [r0, #0x124]         @ 0205D984 240190e5
    ldr      r1, [pc, #0x44]          @ 0205D988 44109fe5 | ptr 0x021504D8
    bl       memcpy_0201ECDC          @ 0205D98C d204ffeb
    mov      r1, #0                   @ 0205D990 0010a0e3
    cmp      r0, #0                   @ 0205D994 000050e3
    strbne   r1, [r0]                 @ 0205D998 0010c015
    addne    r1, r0, #1               @ 0205D99C 01108012
    add      r0, r5, #0x1000          @ 0205D9A0 010a85e2
    str      r1, [r0, #0x128]         @ 0205D9A4 281180e5
    cmp      r4, #0                   @ 0205D9A8 000054e3
    beq      loc_0205D9C0             @ 0205D9AC 0300000a
    mov      r0, r4                   @ 0205D9B0 0400a0e1
    bl       sub_020201C0             @ 0205D9B4 010affeb
    add      r1, r5, #0x1100          @ 0205D9B8 111c85e2
    strh     r0, [r1, #0x34]          @ 0205D9BC b403c1e1
loc_0205D9C0:
    mov      r0, #1                   @ 0205D9C0 0100a0e3
    pop      {r4, r5, r6, pc}         @ 0205D9C4 7080bde8
    .word    0x021504C0          @ 0205D9C8 | ptr to string "http://"
    .word    0x021504C8          @ 0205D9CC | ptr to string "https://"
    .word    0x021504D4          @ 0205D9D0
    .word    0x021504D8          @ 0205D9D4

@ ======================================================================
@ wifi_net_0205D9D8  [arm]  addr=0x0205D9D8 size=0x140  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: strlen_0201E9F8, sub_0201EA14
@   - Called from 2 known site(s)
@ ======================================================================
wifi_net_0205D9D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0205D9D8 f8432de9
    add      r0, r0, #0x1000          @ 0205D9DC 010a80e2
    mov      sb, r1                   @ 0205D9E0 0190a0e1
    ldmib    sb, {r1, r4}             @ 0205D9E4 120099e9
    cmp      r4, r1                   @ 0205D9E8 010054e1
    ldr      r5, [r0, #0x10]          @ 0205D9EC 105090e5
    ldr      r6, [r0, #0x14]          @ 0205D9F0 146090e5
    mov      r4, #0                   @ 0205D9F4 0040a0e3
    mov      r8, r2                   @ 0205D9F8 0280a0e1
    mov      r7, r3                   @ 0205D9FC 0370a0e1
    movgt    r0, r4                   @ 0205DA00 0400a0c1
    popgt    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205DA04 f883bdc8
    mov      r0, r8                   @ 0205DA08 0800a0e1
    bl       strlen_0201E9F8          @ 0205DA0C f903ffeb
    mov      r1, r0                   @ 0205DA10 0010a0e1
    mov      r0, r4                   @ 0205DA14 0400a0e1
    add      r1, r1, #1               @ 0205DA18 011081e2
    blx      r5                       @ 0205DA1C 35ff2fe1
    ldr      r2, [sb]                 @ 0205DA20 002099e5
    ldr      r1, [sb, #8]             @ 0205DA24 081099e5
    str      r0, [r2, r1, lsl #3]     @ 0205DA28 810182e7
    ldr      r1, [sb, #8]             @ 0205DA2C 081099e5
    ldr      r2, [sb]                 @ 0205DA30 002099e5
    ldr      r0, [r2, r1, lsl #3]     @ 0205DA34 810192e7
    cmp      r0, #0                   @ 0205DA38 000050e3
    beq      loc_0205DAB8             @ 0205DA3C 1d00000a
    mov      r0, r7                   @ 0205DA40 0700a0e1
    bl       strlen_0201E9F8          @ 0205DA44 eb03ffeb
    mov      r1, r0                   @ 0205DA48 0010a0e1
    mov      r0, r4                   @ 0205DA4C 0400a0e1
    add      r1, r1, #1               @ 0205DA50 011081e2
    blx      r5                       @ 0205DA54 35ff2fe1
    ldr      r2, [sb]                 @ 0205DA58 002099e5
    ldr      r1, [sb, #8]             @ 0205DA5C 081099e5
    add      r1, r2, r1, lsl #3       @ 0205DA60 811182e0
    str      r0, [r1, #4]             @ 0205DA64 040081e5
    ldr      r1, [sb, #8]             @ 0205DA68 081099e5
    ldr      r2, [sb]                 @ 0205DA6C 002099e5
    add      r0, r2, r1, lsl #3       @ 0205DA70 810182e0
    ldr      r0, [r0, #4]             @ 0205DA74 040090e5
    cmp      r0, #0                   @ 0205DA78 000050e3
    beq      loc_0205DAB8             @ 0205DA7C 0d00000a
    ldr      r0, [r2, r1, lsl #3]     @ 0205DA80 810192e7
    mov      r1, r8                   @ 0205DA84 0810a0e1
    bl       sub_0201EA14             @ 0205DA88 e103ffeb
    ldr      r2, [sb]                 @ 0205DA8C 002099e5
    ldr      r0, [sb, #8]             @ 0205DA90 080099e5
    mov      r1, r7                   @ 0205DA94 0710a0e1
    add      r0, r2, r0, lsl #3       @ 0205DA98 800182e0
    ldr      r0, [r0, #4]             @ 0205DA9C 040090e5
    bl       sub_0201EA14             @ 0205DAA0 db03ffeb
    ldr      r1, [sb, #8]             @ 0205DAA4 081099e5
    mov      r0, #1                   @ 0205DAA8 0100a0e3
    add      r1, r1, #1               @ 0205DAAC 011081e2
    str      r1, [sb, #8]             @ 0205DAB0 081089e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205DAB4 f883bde8
loc_0205DAB8:
    ldr      r1, [r2, r1, lsl #3]     @ 0205DAB8 811192e7
    cmp      r1, #0                   @ 0205DABC 000051e3
    beq      loc_0205DADC             @ 0205DAC0 0500000a
    mov      r0, r4                   @ 0205DAC4 0400a0e1
    mov      r2, r4                   @ 0205DAC8 0420a0e1
    blx      r6                       @ 0205DACC 36ff2fe1
    ldr      r1, [sb]                 @ 0205DAD0 001099e5
    ldr      r0, [sb, #8]             @ 0205DAD4 080099e5
    str      r4, [r1, r0, lsl #3]     @ 0205DAD8 804181e7
loc_0205DADC:
    ldr      r1, [sb]                 @ 0205DADC 001099e5
    ldr      r0, [sb, #8]             @ 0205DAE0 080099e5
    add      r0, r1, r0, lsl #3       @ 0205DAE4 800181e0
    ldr      r1, [r0, #4]             @ 0205DAE8 041090e5
    cmp      r1, #0                   @ 0205DAEC 000051e3
    beq      loc_0205DB10             @ 0205DAF0 0600000a
    mov      r0, r4                   @ 0205DAF4 0400a0e1
    mov      r2, r4                   @ 0205DAF8 0420a0e1
    blx      r6                       @ 0205DAFC 36ff2fe1
    ldr      r1, [sb]                 @ 0205DB00 001099e5
    ldr      r0, [sb, #8]             @ 0205DB04 080099e5
    add      r0, r1, r0, lsl #3       @ 0205DB08 800181e0
    str      r4, [r0, #4]             @ 0205DB0C 044080e5
loc_0205DB10:
    mov      r0, #0                   @ 0205DB10 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0205DB14 f883bde8

@ ======================================================================
@ wifi_net_0205DB18  [arm]  addr=0x0205DB18 size=0x1CC  category=wifi_net
@   - References strings: "httpresult"
@   - Contains a loop
@   - Calls: sub_02007F88, memcpy_0201ECDC, strlen_0201E9F8, wifi_net_0205D9D8, strlen_0201EC70
@   - Called from 4 known site(s)
@ ======================================================================
wifi_net_0205DB18:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0205DB18 f04f2de9
    sub      sp, sp, #0x14            @ 0205DB1C 14d04de2
    mov      sl, r0                   @ 0205DB20 00a0a0e1
    add      r0, sl, #0x274           @ 0205DB24 9d0f8ae2
    mov      r4, #0                   @ 0205DB28 0040a0e3
    mov      r6, r1                   @ 0205DB2C 0160a0e1
    add      r0, r0, #0x1800          @ 0205DB30 060b80e2
    mov      r3, #0x20                @ 0205DB34 2030a0e3
    mov      r1, r4                   @ 0205DB38 0410a0e1
    mov      r2, #0x100               @ 0205DB3C 012ca0e3
    str      r0, [sp, #8]             @ 0205DB40 08008de5
    str      r3, [sp, #0xc]           @ 0205DB44 0c308de5
    str      r4, [sp, #0x10]          @ 0205DB48 10408de5
    bl       sub_02007F88             @ 0205DB4C 0da9feeb
    add      r0, sl, #0x1000          @ 0205DB50 010a8ae2
    ldr      r5, [r0, #0xa44]         @ 0205DB54 445a90e5
    ldr      r1, [pc, #0x23c]         @ 0205DB58 3c129fe5 | ptr 0x021503FC
    mov      r0, r5                   @ 0205DB5C 0500a0e1
    bl       memcpy_0201ECDC          @ 0205DB60 5d04ffeb
    str      r0, [sp, #4]             @ 0205DB64 04008de5
    cmp      r0, #0                   @ 0205DB68 000050e3
    addeq    sp, sp, #0x14            @ 0205DB6C 14d08d02
    moveq    r0, r4                   @ 0205DB70 0400a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DB74 f08fbd08
    add      r0, r0, #4               @ 0205DB78 040080e2
    bl       strlen_0201E9F8          @ 0205DB7C 9d03ffeb
    ldr      r1, [sp, #4]             @ 0205DB80 04109de5
    add      r1, r1, #4               @ 0205DB84 041081e2
    add      r0, r1, r0               @ 0205DB88 000081e0
    str      r0, [sp]                 @ 0205DB8C 00008de5
    ldr      r1, [pc, #0x208]         @ 0205DB90 08129fe5 | ptr 0x021504DC
    mov      r0, r5                   @ 0205DB94 0500a0e1
    bl       memcpy_0201ECDC          @ 0205DB98 4f04ffeb
    movs     r5, r0                   @ 0205DB9C 0050b0e1
    addeq    sp, sp, #0x14            @ 0205DBA0 14d08d02
    moveq    r0, r4                   @ 0205DBA4 0400a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DBA8 f08fbd08
    ldrsb    r8, [r5, #4]             @ 0205DBAC d480d5e1
    ldr      r2, [pc, #0x1ec]         @ 0205DBB0 ec219fe5 | string "httpresult"
    mov      r0, sl                   @ 0205DBB4 0a00a0e1
    add      r1, sp, #8               @ 0205DBB8 08108de2
    add      r3, r5, #1               @ 0205DBBC 013085e2
    strb     r4, [r5, #4]             @ 0205DBC0 0440c5e5
    bl       wifi_net_0205D9D8        @ 0205DBC4 83ffffeb
    cmp      r0, #1                   @ 0205DBC8 010050e3
    addne    sp, sp, #0x14            @ 0205DBCC 14d08d12
    movne    r0, r4                   @ 0205DBD0 0400a011
    strbne   r8, [r5, #4]             @ 0205DBD4 0480c515
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DBD8 f08fbd18
    strb     r8, [r5, #4]             @ 0205DBDC 0480c5e5
    cmp      r6, #1                   @ 0205DBE0 010056e3
    beq      loc_0205DC00             @ 0205DBE4 0500000a
    ldr      r1, [pc, #0x1b8]         @ 0205DBE8 b8119fe5 | ptr 0x021504EC
    add      r0, r5, #1               @ 0205DBEC 010085e2
    mov      r2, #3                   @ 0205DBF0 0320a0e3
    bl       strlen_0201EC70          @ 0205DBF4 1d04ffeb
    cmp      r0, #0                   @ 0205DBF8 000050e3
    beq      loc_0205DC0C             @ 0205DBFC 0200000a
loc_0205DC00:
    add      sp, sp, #0x14            @ 0205DC00 14d08de2
    mov      r0, #1                   @ 0205DC04 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DC08 f08fbde8
loc_0205DC0C:
    ldr      r1, [pc, #0x198]         @ 0205DC0C 98119fe5 | ptr 0x0215042C
    add      r0, r5, #5               @ 0205DC10 050085e2
    mov      fp, r4                   @ 0205DC14 04b0a0e1
    bl       memcpy_0201ECDC          @ 0205DC18 2f04ffeb
    cmp      r0, #0                   @ 0205DC1C 000050e3
    addeq    sp, sp, #0x14            @ 0205DC20 14d08d02
    moveq    r0, r4                   @ 0205DC24 0400a001
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DC28 f08fbd08
    b        loc_0205DCB0             @ 0205DC2C 1f0000ea
loc_0205DC30:
    ldr      r1, [pc, #0x178]         @ 0205DC30 78119fe5 | ptr 0x021504F0
    mov      r0, r8                   @ 0205DC34 0800a0e1
    bl       memcpy_0201ECDC          @ 0205DC38 2704ffeb
    movs     r5, r0                   @ 0205DC3C 0050b0e1
    beq      loc_0205DCCC             @ 0205DC40 2100000a
    ldrsb    r6, [r5]                 @ 0205DC44 d060d5e1
    add      sb, r5, #2               @ 0205DC48 029085e2
    ldr      r1, [pc, #0x158]         @ 0205DC4C 58119fe5 | ptr 0x0215042C
    mov      r0, sb                   @ 0205DC50 0900a0e1
    strb     fp, [r5]                 @ 0205DC54 00b0c5e5
    bl       memcpy_0201ECDC          @ 0205DC58 1f04ffeb
    movs     r4, r0                   @ 0205DC5C 0040b0e1
    strbeq   r6, [r5]                 @ 0205DC60 0060c505
    beq      loc_0205DCCC             @ 0205DC64 1800000a
    ldrsb    r7, [r4]                 @ 0205DC68 d070d4e1
    mov      r0, sl                   @ 0205DC6C 0a00a0e1
    mov      r2, r8                   @ 0205DC70 0820a0e1
    strb     fp, [r4]                 @ 0205DC74 00b0c4e5
    add      r1, sp, #8               @ 0205DC78 08108de2
    mov      r3, sb                   @ 0205DC7C 0930a0e1
    bl       wifi_net_0205D9D8        @ 0205DC80 54ffffeb
    cmp      r0, #1                   @ 0205DC84 010050e3
    strbne   r6, [r5]                 @ 0205DC88 0060c515
    addne    sp, sp, #0x14            @ 0205DC8C 14d08d12
    movne    r0, fp                   @ 0205DC90 0b00a011
    strbne   r7, [r4]                 @ 0205DC94 0070c415
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205DC98 f08fbd18
    mov      r0, sb                   @ 0205DC9C 0900a0e1
    bl       strlen_0201E9F8          @ 0205DCA0 5403ffeb
    strb     r6, [r5]                 @ 0205DCA4 0060c5e5
    add      r0, sb, r0               @ 0205DCA8 000089e0
    strb     r7, [r4]                 @ 0205DCAC 0070c4e5
loc_0205DCB0:
    add      r8, r0, #2               @ 0205DCB0 028080e2
    ldrsb    r0, [r8]                 @ 0205DCB4 d000d8e1
    cmp      r0, #0xd                 @ 0205DCB8 0d0050e3
    beq      loc_0205DCCC             @ 0205DCBC 0200000a
    ldrsb    r0, [r8, #1]             @ 0205DCC0 d100d8e1
    cmp      r0, #0xa                 @ 0205DCC4 0a0050e3
    bne      loc_0205DC30             @ 0205DCC8 d8ffff1a
loc_0205DCCC:
    ldr      r0, [sp, #4]             @ 0205DCCC 04009de5
    mov      fp, #0                   @ 0205DCD0 00b0a0e3
    add      r6, r0, #4               @ 0205DCD4 046080e2
    ldr      r0, [sp]                 @ 0205DCD8 00009de5
    cmp      r6, r0                   @ 0205DCDC 000056e1
    bhs      loc_0205DD90             @ 0205DCE0 2a00002a

