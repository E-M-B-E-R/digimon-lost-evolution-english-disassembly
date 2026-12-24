@ FILE 022_filesys_0203D8DC.s  addr=0x0203D8DC-0x02041C9C  category=filesys
@ Mostly: ROM file-system access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ filesys_0203D8DC  [arm]  addr=0x0203D8DC size=0x844  category=filesys
@   - References strings: "\pi\" | "Unexpected data was received from the se" | "\profileid\"
@   - Contains a loop
@   - Calls: sub_020446F4, strlen_0201EC70, sub_02044AC8, sub_0203B9A8, sub_020447D0, sub_020201C0, sub_020418B8, thunk_0201FCE8 ...
@   - Called from 0 known site(s)
@ ======================================================================
filesys_0203D8DC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203D8DC f84f2de9
    sub      sp, sp, #0x268           @ 0203D8E0 9adf4de2
    mov      sl, r0                   @ 0203D8E4 00a0a0e1
    mov      r5, r2                   @ 0203D8E8 0250a0e1
    mov      r4, #1                   @ 0203D8EC 0140a0e3
    mov      fp, r1                   @ 0203D8F0 01b0a0e1
    mov      r1, r5                   @ 0203D8F4 0510a0e1
    mov      r2, r4                   @ 0203D8F8 0420a0e1
    ldr      r6, [sl]                 @ 0203D8FC 00609ae5
    add      r7, sp, #0xec            @ 0203D900 ec708de2
    bl       sub_020446F4             @ 0203D904 7a1b00eb
    cmp      r0, #0                   @ 0203D908 000050e3
    addne    sp, sp, #0x268           @ 0203D90C 9adf8d12
    movne    r0, #4                   @ 0203D910 0400a013
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203D914 f88fbd18
    ldr      r1, [pc, #0x780]         @ 0203D918 80179fe5 | string "\pi\"
    mov      r0, r5                   @ 0203D91C 0500a0e1
    mov      r2, #4                   @ 0203D920 0420a0e3
    bl       strlen_0201EC70          @ 0203D924 d184ffeb
    cmp      r0, #0                   @ 0203D928 000050e3
    beq      loc_0203D960             @ 0203D92C 0b00000a
    ldr      r2, [pc, #0x76c]         @ 0203D930 6c279fe5 | string "Unexpected data was received from the server."
    mov      r0, sl                   @ 0203D934 0a00a0e1
    mov      r1, r4                   @ 0203D938 0410a0e1
    bl       sub_02044AC8             @ 0203D93C 611c00eb
    mov      r5, #3                   @ 0203D940 0350a0e3
    mov      r0, sl                   @ 0203D944 0a00a0e1
    mov      r1, r5                   @ 0203D948 0510a0e1
    mov      r2, r4                   @ 0203D94C 0420a0e1
    bl       sub_0203B9A8             @ 0203D950 14f8ffeb
    add      sp, sp, #0x268           @ 0203D954 9adf8de2
    mov      r0, r5                   @ 0203D958 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203D95C f88fbde8
loc_0203D960:
    ldr      r1, [pc, #0x740]         @ 0203D960 40179fe5 | string "\profileid\"
    mov      r0, r5                   @ 0203D964 0500a0e1
    mov      r2, r7                   @ 0203D968 0720a0e1
    mov      r3, #0x40                @ 0203D96C 4030a0e3
    bl       sub_020447D0             @ 0203D970 961b00eb
    cmp      r0, #0                   @ 0203D974 000050e3
    bne      loc_0203D9AC             @ 0203D978 0b00001a
    ldr      r2, [pc, #0x720]         @ 0203D97C 20279fe5 | string "Unexpected data was received from the server."
    mov      r0, sl                   @ 0203D980 0a00a0e1
    mov      r1, r4                   @ 0203D984 0410a0e1
    bl       sub_02044AC8             @ 0203D988 4e1c00eb
    mov      r5, #3                   @ 0203D98C 0350a0e3
    mov      r0, sl                   @ 0203D990 0a00a0e1
    mov      r1, r5                   @ 0203D994 0510a0e1
    mov      r2, r4                   @ 0203D998 0420a0e1
    bl       sub_0203B9A8             @ 0203D99C 01f8ffeb
    add      sp, sp, #0x268           @ 0203D9A0 9adf8de2
    mov      r0, r5                   @ 0203D9A4 0500a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203D9A8 f88fbde8
loc_0203D9AC:
    mov      r0, r7                   @ 0203D9AC 0700a0e1
    bl       sub_020201C0             @ 0203D9B0 028affeb
    mov      sb, r0                   @ 0203D9B4 0090a0e1
    add      r2, sp, #0x10            @ 0203D9B8 10208de2
    mov      r0, sl                   @ 0203D9BC 0a00a0e1
    mov      r1, sb                   @ 0203D9C0 0910a0e1
    bl       sub_020418B8             @ 0203D9C4 bb0f00eb
    mov      r0, #0                   @ 0203D9C8 0000a0e3
    add      r7, sp, #0x178           @ 0203D9CC 5e7f8de2
    mov      r1, r0                   @ 0203D9D0 0010a0e1
    mov      r2, r0                   @ 0203D9D4 0020a0e1
    mov      r3, r0                   @ 0203D9D8 0030a0e1
    mov      r4, #7                   @ 0203D9DC 0740a0e3
loc_0203D9E0:
    stm      r7!, {r0, r1, r2, r3}    @ 0203D9E0 0f00a7e8
    stm      r7!, {r0, r1, r2, r3}    @ 0203D9E4 0f00a7e8
    subs     r4, r4, #1               @ 0203D9E8 014054e2
    bne      loc_0203D9E0             @ 0203D9EC fbffff1a
    stm      r7!, {r0, r1, r2, r3}    @ 0203D9F0 0f00a7e8
    add      r3, sp, #0xb8            @ 0203D9F4 b8308de2
    add      r1, sp, #0x66            @ 0203D9F8 66108de2
    add      r2, sp, #0xcd            @ 0203D9FC cd208de2
    add      r4, sp, #0x85            @ 0203DA00 85408de2
    add      r0, sp, #0x47            @ 0203DA04 47008de2
    str      r3, [sp, #0x17c]         @ 0203DA08 7c318de5
    add      r3, sp, #0x12c           @ 0203DA0C 4b3f8de2
    str      r1, [sp, #0x184]         @ 0203DA10 84118de5
    str      r4, [sp, #0x180]         @ 0203DA14 80418de5
    add      r4, sp, #0x14            @ 0203DA18 14408de2
    str      r0, [sp, #0x188]         @ 0203DA1C 88018de5
    str      r3, [sp, #0x18c]         @ 0203DA20 8c318de5
    ldr      r1, [pc, #0x680]         @ 0203DA24 80169fe5 | string "\nick\"
    mov      r0, r5                   @ 0203DA28 0500a0e1
    mov      r3, #0x1f                @ 0203DA2C 1f30a0e3
    str      r2, [sp, #0x178]         @ 0203DA30 78218de5
    str      r4, [sp, #0x240]         @ 0203DA34 40428de5
    bl       sub_020447D0             @ 0203DA38 641b00eb
    cmp      r0, #0                   @ 0203DA3C 000050e3
    ldreq    r0, [sp, #0x178]         @ 0203DA40 78019d05
    moveq    r1, #0                   @ 0203DA44 0010a003
    strbeq   r1, [r0]                 @ 0203DA48 0010c005
    ldr      r2, [sp, #0x17c]         @ 0203DA4C 7c219de5
    ldr      r1, [pc, #0x658]         @ 0203DA50 58169fe5 | string "\uniquenick\"
    mov      r0, r5                   @ 0203DA54 0500a0e1
    mov      r3, #0x15                @ 0203DA58 1530a0e3
    mov      r4, #0                   @ 0203DA5C 0040a0e3
    bl       sub_020447D0             @ 0203DA60 5a1b00eb
    cmp      r0, #0                   @ 0203DA64 000050e3
    ldreq    r0, [sp, #0x17c]         @ 0203DA68 7c019d05
    moveq    r1, r4                   @ 0203DA6C 0410a001
    strbeq   r1, [r0]                 @ 0203DA70 0010c005
    ldr      r2, [sp, #0x180]         @ 0203DA74 80219de5
    ldr      r1, [pc, #0x634]         @ 0203DA78 34169fe5 | string "\email\"
    mov      r0, r5                   @ 0203DA7C 0500a0e1
    mov      r3, #0x33                @ 0203DA80 3330a0e3
    bl       sub_020447D0             @ 0203DA84 511b00eb
    cmp      r0, #0                   @ 0203DA88 000050e3
    ldreq    r0, [sp, #0x180]         @ 0203DA8C 80019d05
    moveq    r1, #0                   @ 0203DA90 0010a003
    strbeq   r1, [r0]                 @ 0203DA94 0010c005
    ldr      r2, [sp, #0x184]         @ 0203DA98 84219de5
    ldr      r1, [pc, #0x614]         @ 0203DA9C 14169fe5 | string "\firstname\"
    mov      r0, r5                   @ 0203DAA0 0500a0e1
    mov      r3, #0x1f                @ 0203DAA4 1f30a0e3
    bl       sub_020447D0             @ 0203DAA8 481b00eb
    cmp      r0, #0                   @ 0203DAAC 000050e3
    ldreq    r0, [sp, #0x184]         @ 0203DAB0 84019d05
    moveq    r1, #0                   @ 0203DAB4 0010a003
    strbeq   r1, [r0]                 @ 0203DAB8 0010c005
    ldr      r2, [sp, #0x188]         @ 0203DABC 88219de5
    ldr      r1, [pc, #0x5f4]         @ 0203DAC0 f4159fe5 | string "\lastname\"
    mov      r0, r5                   @ 0203DAC4 0500a0e1
    mov      r3, #0x1f                @ 0203DAC8 1f30a0e3
    bl       sub_020447D0             @ 0203DACC 3f1b00eb
    cmp      r0, #0                   @ 0203DAD0 000050e3
    ldreq    r0, [sp, #0x188]         @ 0203DAD4 88019d05
    add      r7, sp, #0xec            @ 0203DAD8 ec708de2
    strbeq   r4, [r0]                 @ 0203DADC 0040c005
    mov      r4, #0x40                @ 0203DAE0 4040a0e3
    ldr      r1, [pc, #0x5d4]         @ 0203DAE4 d4159fe5 | string "\icquin\"
    mov      r0, r5                   @ 0203DAE8 0500a0e1
    mov      r2, r7                   @ 0203DAEC 0720a0e1
    mov      r3, r4                   @ 0203DAF0 0430a0e1
    bl       sub_020447D0             @ 0203DAF4 351b00eb
    cmp      r0, #0                   @ 0203DAF8 000050e3
    subeq    r0, r4, #0x41            @ 0203DAFC 41004402
    streq    r0, [sp, #0x190]         @ 0203DB00 90018d05
    beq      loc_0203DB14             @ 0203DB04 0200000a
    mov      r0, r7                   @ 0203DB08 0700a0e1
    bl       sub_020201C0             @ 0203DB0C ab89ffeb
    str      r0, [sp, #0x190]         @ 0203DB10 90018de5
loc_0203DB14:
    ldr      r2, [sp, #0x18c]         @ 0203DB14 8c219de5
    ldr      r1, [pc, #0x5a4]         @ 0203DB18 a4159fe5 | string "\homepage\"
    mov      r0, r5                   @ 0203DB1C 0500a0e1
    mov      r3, #0x4c                @ 0203DB20 4c30a0e3
    mov      r4, #0                   @ 0203DB24 0040a0e3
    bl       sub_020447D0             @ 0203DB28 281b00eb
    cmp      r0, #0                   @ 0203DB2C 000050e3
    ldreq    r0, [sp, #0x18c]         @ 0203DB30 8c019d05
    moveq    r1, r4                   @ 0203DB34 0410a001
    strbeq   r1, [r0]                 @ 0203DB38 0010c005
    ldr      r1, [pc, #0x584]         @ 0203DB3C 84159fe5 | string "\zipcode\"
    add      r2, sp, #0x194           @ 0203DB40 652f8de2
    mov      r0, r5                   @ 0203DB44 0500a0e1
    mov      r3, #0xb                 @ 0203DB48 0b30a0e3
    bl       sub_020447D0             @ 0203DB4C 1f1b00eb
    cmp      r0, #0                   @ 0203DB50 000050e3
    moveq    r0, #0                   @ 0203DB54 0000a003
    add      r2, sp, #0x100           @ 0203DB58 012c8de2
    strbeq   r0, [sp, #0x194]         @ 0203DB5C 9401cd05
    ldr      r1, [pc, #0x564]         @ 0203DB60 64159fe5 | string "\countrycode\"
    add      r2, r2, #0x9f            @ 0203DB64 9f2082e2
    mov      r0, r5                   @ 0203DB68 0500a0e1
    mov      r3, #3                   @ 0203DB6C 0330a0e3
    bl       sub_020447D0             @ 0203DB70 161b00eb
    cmp      r0, #0                   @ 0203DB74 000050e3
    strbeq   r4, [sp, #0x19f]         @ 0203DB78 9f41cd05
    add      r4, sp, #0xec            @ 0203DB7C ec408de2
    ldr      r1, [pc, #0x548]         @ 0203DB80 48159fe5 | string "\lon\"
    mov      r0, r5                   @ 0203DB84 0500a0e1
    mov      r2, r4                   @ 0203DB88 0420a0e1
    mov      r3, #0x40                @ 0203DB8C 4030a0e3
    bl       sub_020447D0             @ 0203DB90 0e1b00eb
    cmp      r0, #0                   @ 0203DB94 000050e3
    moveq    r0, #0                   @ 0203DB98 0000a003
    streq    r0, [sp, #0x1a4]         @ 0203DB9C a4018d05
    beq      loc_0203DBB4             @ 0203DBA0 0300000a
    mov      r0, r4                   @ 0203DBA4 0400a0e1
    bl       thunk_0201FCE8           @ 0203DBA8 4e88ffeb
    bl       sub_020235D8             @ 0203DBAC 8996ffeb
    str      r0, [sp, #0x1a4]         @ 0203DBB0 a4018de5
loc_0203DBB4:
    add      r4, sp, #0xec            @ 0203DBB4 ec408de2
    ldr      r1, [pc, #0x514]         @ 0203DBB8 14159fe5 | string "\lat\"
    mov      r0, r5                   @ 0203DBBC 0500a0e1
    mov      r2, r4                   @ 0203DBC0 0420a0e1
    mov      r3, #0x40                @ 0203DBC4 4030a0e3
    bl       sub_020447D0             @ 0203DBC8 001b00eb
    cmp      r0, #0                   @ 0203DBCC 000050e3
    moveq    r0, #0                   @ 0203DBD0 0000a003
    streq    r0, [sp, #0x1a8]         @ 0203DBD4 a8018d05
    beq      loc_0203DBEC             @ 0203DBD8 0300000a
    mov      r0, r4                   @ 0203DBDC 0400a0e1
    bl       thunk_0201FCE8           @ 0203DBE0 4088ffeb
    bl       sub_020235D8             @ 0203DBE4 7b96ffeb
    str      r0, [sp, #0x1a8]         @ 0203DBE8 a8018de5
loc_0203DBEC:
    ldr      r1, [pc, #0x4e4]         @ 0203DBEC e4149fe5 | string "\loc\"
    add      r2, sp, #0x1ac           @ 0203DBF0 6b2f8de2
    mov      r0, r5                   @ 0203DBF4 0500a0e1
    mov      r3, #0x80                @ 0203DBF8 8030a0e3
    mov      r4, #0                   @ 0203DBFC 0040a0e3
    bl       sub_020447D0             @ 0203DC00 f21a00eb
    cmp      r0, #0                   @ 0203DC04 000050e3
    strbeq   r4, [sp, #0x1ac]         @ 0203DC08 ac41cd05
    add      r4, sp, #0xec            @ 0203DC0C ec408de2
    ldr      r1, [pc, #0x4c4]         @ 0203DC10 c4149fe5 | string "\birthday\"
    mov      r0, r5                   @ 0203DC14 0500a0e1
    mov      r2, r4                   @ 0203DC18 0420a0e1
    mov      r3, #0x40                @ 0203DC1C 4030a0e3
    bl       sub_020447D0             @ 0203DC20 ea1a00eb
    cmp      r0, #0                   @ 0203DC24 000050e3
    moveq    r0, #0                   @ 0203DC28 0000a003
    streq    r0, [sp, #0x22c]         @ 0203DC2C 2c028d05
    streq    r0, [sp, #0x230]         @ 0203DC30 30028d05
    streq    r0, [sp, #0x234]         @ 0203DC34 34028d05
    beq      loc_0203DC6C             @ 0203DC38 0b00000a
    mov      r0, r4                   @ 0203DC3C 0400a0e1
    bl       sub_020201C0             @ 0203DC40 5e89ffeb
    add      r4, sp, #0x234           @ 0203DC44 8d4f8de2
    mov      r1, r0                   @ 0203DC48 0010a0e1
    add      r2, sp, #0x22c           @ 0203DC4C 8b2f8de2
    add      r3, sp, #0x230           @ 0203DC50 233e8de2
    mov      r0, sl                   @ 0203DC54 0a00a0e1
    str      r4, [sp]                 @ 0203DC58 00408de5
    bl       sub_0203D694             @ 0203DC5C 8cfeffeb
    cmp      r0, #0                   @ 0203DC60 000050e3
    addne    sp, sp, #0x268           @ 0203DC64 9adf8d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203DC68 f88fbd18
loc_0203DC6C:
    ldr      r1, [pc, #0x46c]         @ 0203DC6C 6c149fe5 | string "\sex\"
    add      r2, sp, #0xec            @ 0203DC70 ec208de2
    mov      r0, r5                   @ 0203DC74 0500a0e1
    mov      r3, #0x40                @ 0203DC78 4030a0e3
    add      r7, sp, #0xec            @ 0203DC7C ec708de2
    bl       sub_020447D0             @ 0203DC80 d21a00eb
    cmp      r0, #0                   @ 0203DC84 000050e3
    ldreq    r0, [pc, #0x454]         @ 0203DC88 54049f05
    streq    r0, [sp, #0x238]         @ 0203DC8C 38028d05
    beq      loc_0203DCBC             @ 0203DC90 0900000a
    ldrsb    r0, [sp, #0xec]          @ 0203DC94 dc0edde1
    cmp      r0, #0x30                @ 0203DC98 300050e3
    moveq    r0, #0x500               @ 0203DC9C 050ca003
    streq    r0, [sp, #0x238]         @ 0203DCA0 38028d05
    beq      loc_0203DCBC             @ 0203DCA4 0400000a
    cmp      r0, #0x31                @ 0203DCA8 310050e3
    ldreq    r0, [pc, #0x434]         @ 0203DCAC 34049f05
    streq    r0, [sp, #0x238]         @ 0203DCB0 38028d05
    ldrne    r0, [pc, #0x428]         @ 0203DCB4 28049f15
    strne    r0, [sp, #0x238]         @ 0203DCB8 38028d15
loc_0203DCBC:
    mov      r4, #0x40                @ 0203DCBC 4040a0e3
    ldr      r1, [pc, #0x424]         @ 0203DCC0 24149fe5 | string "\pmask\"
    mov      r0, r5                   @ 0203DCC4 0500a0e1
    mov      r2, r7                   @ 0203DCC8 0720a0e1
    mov      r3, r4                   @ 0203DCCC 0430a0e1
    bl       sub_020447D0             @ 0203DCD0 be1a00eb
    cmp      r0, #0                   @ 0203DCD4 000050e3
    subeq    r0, r4, #0x41            @ 0203DCD8 41004402
    streq    r0, [sp, #0x23c]         @ 0203DCDC 3c028d05
    beq      loc_0203DCF0             @ 0203DCE0 0200000a
    mov      r0, r7                   @ 0203DCE4 0700a0e1
    bl       sub_020201C0             @ 0203DCE8 3489ffeb
    str      r0, [sp, #0x23c]         @ 0203DCEC 3c028de5
loc_0203DCF0:
    ldr      r2, [sp, #0x240]         @ 0203DCF0 40229de5
    ldr      r1, [pc, #0x3f4]         @ 0203DCF4 f4139fe5 | string "\aim\"
    mov      r0, r5                   @ 0203DCF8 0500a0e1
    mov      r3, #0x33                @ 0203DCFC 3330a0e3
    mov      r4, #0                   @ 0203DD00 0040a0e3
    bl       sub_020447D0             @ 0203DD04 b11a00eb
    cmp      r0, #0                   @ 0203DD08 000050e3
    ldreq    r0, [sp, #0x240]         @ 0203DD0C 40029d05
    ldr      r1, [pc, #0x3dc]         @ 0203DD10 dc139fe5 | string "\pic\"
    strbeq   r4, [r0]                 @ 0203DD14 0040c005
    add      r4, sp, #0xec            @ 0203DD18 ec408de2
    mov      r0, r5                   @ 0203DD1C 0500a0e1
    mov      r2, r4                   @ 0203DD20 0420a0e1
    mov      r3, #0x40                @ 0203DD24 4030a0e3
    bl       sub_020447D0             @ 0203DD28 a81a00eb
    cmp      r0, #0                   @ 0203DD2C 000050e3
    moveq    r0, #0                   @ 0203DD30 0000a003
    streq    r0, [sp, #0x244]         @ 0203DD34 44028d05
    beq      loc_0203DD48             @ 0203DD38 0200000a
    mov      r0, r4                   @ 0203DD3C 0400a0e1
    bl       sub_020201C0             @ 0203DD40 1e89ffeb
    str      r0, [sp, #0x244]         @ 0203DD44 44028de5
loc_0203DD48:
    add      r4, sp, #0xec            @ 0203DD48 ec408de2
    ldr      r1, [pc, #0x3a4]         @ 0203DD4C a4139fe5 | string "\occ\"
    mov      r0, r5                   @ 0203DD50 0500a0e1
    mov      r2, r4                   @ 0203DD54 0420a0e1
    mov      r3, #0x40                @ 0203DD58 4030a0e3
    bl       sub_020447D0             @ 0203DD5C 9b1a00eb
    cmp      r0, #0                   @ 0203DD60 000050e3
    moveq    r0, #0                   @ 0203DD64 0000a003
    streq    r0, [sp, #0x248]         @ 0203DD68 48028d05
    beq      loc_0203DD7C             @ 0203DD6C 0200000a
    mov      r0, r4                   @ 0203DD70 0400a0e1
    bl       sub_020201C0             @ 0203DD74 1189ffeb
    str      r0, [sp, #0x248]         @ 0203DD78 48028de5
loc_0203DD7C:
    add      r4, sp, #0xec            @ 0203DD7C ec408de2
    ldr      r1, [pc, #0x374]         @ 0203DD80 74139fe5 | string "\ind\"
    mov      r0, r5                   @ 0203DD84 0500a0e1
    mov      r2, r4                   @ 0203DD88 0420a0e1
    mov      r3, #0x40                @ 0203DD8C 4030a0e3
    bl       sub_020447D0             @ 0203DD90 8e1a00eb
    cmp      r0, #0                   @ 0203DD94 000050e3
    moveq    r0, #0                   @ 0203DD98 0000a003
    streq    r0, [sp, #0x24c]         @ 0203DD9C 4c028d05
    beq      loc_0203DDB0             @ 0203DDA0 0200000a
    mov      r0, r4                   @ 0203DDA4 0400a0e1
    bl       sub_020201C0             @ 0203DDA8 0489ffeb
    str      r0, [sp, #0x24c]         @ 0203DDAC 4c028de5
loc_0203DDB0:
    add      r4, sp, #0xec            @ 0203DDB0 ec408de2
    ldr      r1, [pc, #0x344]         @ 0203DDB4 44139fe5 | string "\inc\"
    mov      r0, r5                   @ 0203DDB8 0500a0e1
    mov      r2, r4                   @ 0203DDBC 0420a0e1
    mov      r3, #0x40                @ 0203DDC0 4030a0e3
    bl       sub_020447D0             @ 0203DDC4 811a00eb
    cmp      r0, #0                   @ 0203DDC8 000050e3
    moveq    r0, #0                   @ 0203DDCC 0000a003
    streq    r0, [sp, #0x250]         @ 0203DDD0 50028d05
    beq      loc_0203DDE4             @ 0203DDD4 0200000a
    mov      r0, r4                   @ 0203DDD8 0400a0e1
    bl       sub_020201C0             @ 0203DDDC f788ffeb
    str      r0, [sp, #0x250]         @ 0203DDE0 50028de5
loc_0203DDE4:
    add      r4, sp, #0xec            @ 0203DDE4 ec408de2
    ldr      r1, [pc, #0x314]         @ 0203DDE8 14139fe5 | string "\mar\"
    mov      r0, r5                   @ 0203DDEC 0500a0e1
    mov      r2, r4                   @ 0203DDF0 0420a0e1
    mov      r3, #0x40                @ 0203DDF4 4030a0e3
    bl       sub_020447D0             @ 0203DDF8 741a00eb
    cmp      r0, #0                   @ 0203DDFC 000050e3
    moveq    r0, #0                   @ 0203DE00 0000a003
    streq    r0, [sp, #0x254]         @ 0203DE04 54028d05
    beq      loc_0203DE18             @ 0203DE08 0200000a
    mov      r0, r4                   @ 0203DE0C 0400a0e1
    bl       sub_020201C0             @ 0203DE10 ea88ffeb
    str      r0, [sp, #0x254]         @ 0203DE14 54028de5
loc_0203DE18:
    add      r4, sp, #0xec            @ 0203DE18 ec408de2
    ldr      r1, [pc, #0x2e4]         @ 0203DE1C e4129fe5 | string "\chc\"
    mov      r0, r5                   @ 0203DE20 0500a0e1
    mov      r2, r4                   @ 0203DE24 0420a0e1
    mov      r3, #0x40                @ 0203DE28 4030a0e3
    bl       sub_020447D0             @ 0203DE2C 671a00eb
    cmp      r0, #0                   @ 0203DE30 000050e3
    moveq    r0, #0                   @ 0203DE34 0000a003
    streq    r0, [sp, #0x258]         @ 0203DE38 58028d05
    beq      loc_0203DE4C             @ 0203DE3C 0200000a
    mov      r0, r4                   @ 0203DE40 0400a0e1
    bl       sub_020201C0             @ 0203DE44 dd88ffeb
    str      r0, [sp, #0x258]         @ 0203DE48 58028de5
loc_0203DE4C:
    add      r4, sp, #0xec            @ 0203DE4C ec408de2
    ldr      r1, [pc, #0x2b4]         @ 0203DE50 b4129fe5 | string "\i1\"
    mov      r0, r5                   @ 0203DE54 0500a0e1
    mov      r2, r4                   @ 0203DE58 0420a0e1
    mov      r3, #0x40                @ 0203DE5C 4030a0e3
    bl       sub_020447D0             @ 0203DE60 5a1a00eb
    cmp      r0, #0                   @ 0203DE64 000050e3
    moveq    r0, #0                   @ 0203DE68 0000a003
    streq    r0, [sp, #0x25c]         @ 0203DE6C 5c028d05
    beq      loc_0203DE80             @ 0203DE70 0200000a
    mov      r0, r4                   @ 0203DE74 0400a0e1
    bl       sub_020201C0             @ 0203DE78 d088ffeb
    str      r0, [sp, #0x25c]         @ 0203DE7C 5c028de5
loc_0203DE80:
    add      r4, sp, #0xec            @ 0203DE80 ec408de2
    ldr      r1, [pc, #0x284]         @ 0203DE84 84129fe5 | string "\o1\"
    mov      r0, r5                   @ 0203DE88 0500a0e1
    mov      r2, r4                   @ 0203DE8C 0420a0e1
    mov      r3, #0x40                @ 0203DE90 4030a0e3
    bl       sub_020447D0             @ 0203DE94 4d1a00eb
    cmp      r0, #0                   @ 0203DE98 000050e3
    moveq    r0, #0                   @ 0203DE9C 0000a003
    streq    r0, [sp, #0x260]         @ 0203DEA0 60028d05
    beq      loc_0203DEB4             @ 0203DEA4 0200000a
    mov      r0, r4                   @ 0203DEA8 0400a0e1
    bl       sub_020201C0             @ 0203DEAC c388ffeb
    str      r0, [sp, #0x260]         @ 0203DEB0 60028de5
loc_0203DEB4:
    add      r4, sp, #0xec            @ 0203DEB4 ec408de2
    ldr      r1, [pc, #0x254]         @ 0203DEB8 54129fe5 | string "\conn\"
    mov      r0, r5                   @ 0203DEBC 0500a0e1
    mov      r2, r4                   @ 0203DEC0 0420a0e1
    mov      r3, #0x40                @ 0203DEC4 4030a0e3
    bl       sub_020447D0             @ 0203DEC8 401a00eb
    cmp      r0, #0                   @ 0203DECC 000050e3
    moveq    r0, #0                   @ 0203DED0 0000a003
    streq    r0, [sp, #0x264]         @ 0203DED4 64028d05
    beq      loc_0203DEE8             @ 0203DED8 0200000a
    mov      r0, r4                   @ 0203DEDC 0400a0e1
    bl       sub_020201C0             @ 0203DEE0 b688ffeb
    str      r0, [sp, #0x264]         @ 0203DEE4 64028de5
loc_0203DEE8:
    ldr      r1, [pc, #0x228]         @ 0203DEE8 28129fe5 | string "\sig\"
    add      r2, sp, #0xec            @ 0203DEEC ec208de2
    mov      r0, r5                   @ 0203DEF0 0500a0e1
    mov      r3, #0x40                @ 0203DEF4 4030a0e3
    bl       sub_020447D0             @ 0203DEF8 341a00eb
    cmp      r0, #0                   @ 0203DEFC 000050e3
    bne      loc_0203DF38             @ 0203DF00 0c00001a
    mov      r5, #1                   @ 0203DF04 0150a0e3
    ldr      r2, [pc, #0x194]         @ 0203DF08 94219fe5 | string "Unexpected data was received from the server."
    mov      r0, sl                   @ 0203DF0C 0a00a0e1
    mov      r1, r5                   @ 0203DF10 0510a0e1
    bl       sub_02044AC8             @ 0203DF14 eb1a00eb
    mov      r4, #3                   @ 0203DF18 0340a0e3
    mov      r0, sl                   @ 0203DF1C 0a00a0e1
    mov      r1, r4                   @ 0203DF20 0410a0e1
    mov      r2, r5                   @ 0203DF24 0520a0e1
    bl       sub_0203B9A8             @ 0203DF28 9ef6ffeb
    add      sp, sp, #0x268           @ 0203DF2C 9adf8de2
    mov      r0, r4                   @ 0203DF30 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203DF34 f88fbde8
loc_0203DF38:
    ldr      r7, [r6, #0x5d4]         @ 0203DF38 d47596e5
    ldr      r8, [r6, #0x100]         @ 0203DF3C 008196e5
    cmp      r7, #0                   @ 0203DF40 000057e3
    beq      loc_0203DF94             @ 0203DF44 1200000a
    mov      r5, #0x66                @ 0203DF48 6650a0e3
    mov      r4, #1                   @ 0203DF4C 0140a0e3
loc_0203DF50:
    ldr      r0, [r7, #0x10]          @ 0203DF50 100097e5
    cmp      r0, sb                   @ 0203DF54 090050e1
    ldreq    r0, [r7]                 @ 0203DF58 00009705
    cmpeq    r0, #0x65                @ 0203DF5C 65005003
    bne      loc_0203DF88             @ 0203DF60 0800001a
    ldr      r0, [sp, #0x10]          @ 0203DF64 10009de5
    cmp      r0, #0                   @ 0203DF68 000050e3
    bne      loc_0203DF80             @ 0203DF6C 0300001a
    mov      r0, sl                   @ 0203DF70 0a00a0e1
    mov      r1, sb                   @ 0203DF74 0910a0e1
    bl       sub_02041800             @ 0203DF78 200e00eb
    str      r0, [sp, #0x10]          @ 0203DF7C 10008de5
loc_0203DF80:
    mov      r8, r4                   @ 0203DF80 0480a0e1
    str      r5, [r7]                 @ 0203DF84 005087e5
loc_0203DF88:
    ldr      r7, [r7, #0x4c]          @ 0203DF88 4c7097e5
    cmp      r7, #0                   @ 0203DF8C 000057e3
    bne      loc_0203DF50             @ 0203DF90 eeffff1a
loc_0203DF94:
    ldr      r0, [sp, #0x10]          @ 0203DF94 10009de5
    cmp      r0, #0                   @ 0203DF98 000050e3
    bne      loc_0203DFBC             @ 0203DF9C 0600001a
    ldr      r0, [r6, #0x100]         @ 0203DFA0 000196e5
    cmp      r0, #0                   @ 0203DFA4 000050e3
    beq      loc_0203DFBC             @ 0203DFA8 0300000a
    mov      r0, sl                   @ 0203DFAC 0a00a0e1
    mov      r1, sb                   @ 0203DFB0 0910a0e1
    bl       sub_02041800             @ 0203DFB4 110e00eb
    str      r0, [sp, #0x10]          @ 0203DFB8 10008de5
loc_0203DFBC:
    cmp      r8, #0                   @ 0203DFBC 000058e3
    beq      loc_0203DFEC             @ 0203DFC0 0900000a
    ldr      r0, [sp, #0x10]          @ 0203DFC4 10009de5
    ldr      r0, [r0, #0x1c]          @ 0203DFC8 1c0090e5
    bl       sub_02035FE4             @ 0203DFCC 04e0ffeb
    ldr      r2, [sp, #0x10]          @ 0203DFD0 10209de5
    mov      r1, #0                   @ 0203DFD4 0010a0e3
    add      r0, sp, #0xec            @ 0203DFD8 ec008de2
    str      r1, [r2, #0x1c]          @ 0203DFDC 1c1082e5
    bl       sub_02035838             @ 0203DFE0 14deffeb
    ldr      r1, [sp, #0x10]          @ 0203DFE4 10109de5
    str      r0, [r1, #0x1c]          @ 0203DFE8 1c0081e5
loc_0203DFEC:
    ldr      r0, [r6, #0x100]         @ 0203DFEC 000196e5
    cmp      r0, #0                   @ 0203DFF0 000050e3
    beq      loc_0203E008             @ 0203DFF4 0300000a
    ldr      r1, [sp, #0x10]          @ 0203DFF8 10109de5
    add      r2, sp, #0x178           @ 0203DFFC 5e2f8de2
    mov      r0, sl                   @ 0203E000 0a00a0e1
    bl       sub_0203F178             @ 0203E004 5b0400eb
loc_0203E008:
    ldr      r1, [fp, #0xc]           @ 0203E008 0c109be5
    ldr      r0, [fp, #0x10]          @ 0203E00C 10009be5
    str      r1, [sp, #8]             @ 0203E010 08108de5
    str      r0, [sp, #0xc]           @ 0203E014 0c008de5
    cmp      r1, #0                   @ 0203E018 000051e3
    add      r5, sp, #8               @ 0203E01C 08508de2
    beq      loc_0203E088             @ 0203E020 1800000a
    mov      r0, #0x204               @ 0203E024 810fa0e3
    bl       sub_02035FB4             @ 0203E028 e1dfffeb
    movs     r4, r0                   @ 0203E02C 0040b0e1
    bne      loc_0203E04C             @ 0203E030 0500001a
    ldr      r1, [pc, #0xe0]          @ 0203E034 e0109fe5 | string "Out of memory."
    mov      r0, sl                   @ 0203E038 0a00a0e1
    bl       sub_02044AEC             @ 0203E03C aa1a00eb
    add      sp, sp, #0x268           @ 0203E040 9adf8de2
    mov      r0, #1                   @ 0203E044 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203E048 f88fbde8
loc_0203E04C:
    add      r0, sp, #0x178           @ 0203E04C 5e0f8de2
    mov      r1, r4                   @ 0203E050 0410a0e1
    bl       sub_0203D700             @ 0203E054 a9fdffeb
    mov      r0, #0                   @ 0203E058 0000a0e3
    stm      r4, {r0, sb}             @ 0203E05C 010284e8
    str      fp, [sp]                 @ 0203E060 00b08de5
    mov      r1, #0                   @ 0203E064 0010a0e3
    str      r1, [sp, #4]             @ 0203E068 04108de5
    mov      r0, sl                   @ 0203E06C 0a00a0e1
    mov      r3, r4                   @ 0203E070 0430a0e1
    ldm      r5, {r1, r2}             @ 0203E074 060095e8
    bl       sub_0203BA2C             @ 0203E078 6bf6ffeb
    cmp      r0, #0                   @ 0203E07C 000050e3
    addne    sp, sp, #0x268           @ 0203E080 9adf8d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203E084 f88fbd18
loc_0203E088:
    mov      r0, sl                   @ 0203E088 0a00a0e1
    mov      r1, fp                   @ 0203E08C 0b10a0e1
    bl       sub_0203FD6C             @ 0203E090 350700eb
    mov      r0, #0                   @ 0203E094 0000a0e3
    add      sp, sp, #0x268           @ 0203E098 9adf8de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203E09C f88fbde8
    .word    0x0214D3EC          @ 0203E0A0 | ptr to string "\pi\"
    .word    0x0214D3F4          @ 0203E0A4 | ptr to string "Unexpected data was received from the server."
    .word    0x0214D424          @ 0203E0A8 | ptr to string "\profileid\"
    .word    0x0214D430          @ 0203E0AC | ptr to string "\nick\"
    .word    0x0214D438          @ 0203E0B0 | ptr to string "\uniquenick\"
    .word    0x0214D448          @ 0203E0B4 | ptr to string "\email\"
    .word    0x0214D450          @ 0203E0B8 | ptr to string "\firstname\"
    .word    0x0214D45C          @ 0203E0BC | ptr to string "\lastname\"
    .word    0x0214D468          @ 0203E0C0 | ptr to string "\icquin\"
    .word    0x0214D474          @ 0203E0C4 | ptr to string "\homepage\"
    .word    0x0214D480          @ 0203E0C8 | ptr to string "\zipcode\"
    .word    0x0214D48C          @ 0203E0CC | ptr to string "\countrycode\"
    .word    0x0214D49C          @ 0203E0D0 | ptr to string "\lon\"
    .word    0x0214D4A4          @ 0203E0D4 | ptr to string "\lat\"
    .word    0x0214D4AC          @ 0203E0D8 | ptr to string "\loc\"
    .word    0x0214D4B4          @ 0203E0DC | ptr to string "\birthday\"
    .word    0x0214D4C0          @ 0203E0E0 | ptr to string "\sex\"
    .word    0x00000502          @ 0203E0E4
    .word    0x00000501          @ 0203E0E8
    .word    0x0214D4C8          @ 0203E0EC | ptr to string "\pmask\"
    .word    0x0214D4D0          @ 0203E0F0 | ptr to string "\aim\"
    .word    0x0214D4D8          @ 0203E0F4 | ptr to string "\pic\"
    .word    0x0214D4E0          @ 0203E0F8 | ptr to string "\occ\"
    .word    0x0214D4E8          @ 0203E0FC | ptr to string "\ind\"
    .word    0x0214D4F0          @ 0203E100 | ptr to string "\inc\"
    .word    0x0214D4F8          @ 0203E104 | ptr to string "\mar\"
    .word    0x0214D500          @ 0203E108 | ptr to string "\chc\"
    .word    0x0214D508          @ 0203E10C | ptr to string "\i1\"
    .word    0x0214D510          @ 0203E110 | ptr to string "\o1\"
    .word    0x0214D518          @ 0203E114 | ptr to string "\conn\"
    .word    0x0214D520          @ 0203E118 | ptr to string "\sig\"
    .word    0x0214D528          @ 0203E11C | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203E120  [arm]  addr=0x0203E120 size=0x7C  category=unknown
@   - References strings: "\updatepro\\sesskey\" | "\partnerid\" | "\final\"
@   - Calls: sub_0203E19C, sub_0203B09C, sub_0203B0CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203E120:
    .arm
    push     {r4, r5, r6, lr}         @ 0203E120 70402de9
    mov      r6, r0                   @ 0203E124 0060a0e1
    ldr      r4, [r6]                 @ 0203E128 004096e5
    mov      r5, r1                   @ 0203E12C 0150a0e1
    ldr      r2, [r4, #0x5e8]         @ 0203E130 e82594e5
    cmp      r2, #0                   @ 0203E134 000052e3
    ble      sub_0203E19C             @ 0203E138 170000da
    ldr      r2, [pc, #0xb4]          @ 0203E13C b4209fe5 | string "\updatepro\\sesskey\"
    bl       sub_0203B09C             @ 0203E140 d5f3ffeb
    ldr      r2, [r4, #0x198]         @ 0203E144 982194e5
    mov      r0, r6                   @ 0203E148 0600a0e1
    mov      r1, r5                   @ 0203E14C 0510a0e1
    bl       sub_0203B0CC             @ 0203E150 ddf3ffeb
    ldr      r2, [r4, #0x5e0]         @ 0203E154 e02594e5
    mov      r0, r6                   @ 0203E158 0600a0e1
    mov      r1, r5                   @ 0203E15C 0510a0e1
    bl       sub_0203B09C             @ 0203E160 cdf3ffeb
    ldr      r2, [pc, #0x90]          @ 0203E164 90209fe5 | string "\partnerid\"
    mov      r0, r6                   @ 0203E168 0600a0e1
    mov      r1, r5                   @ 0203E16C 0510a0e1
    bl       sub_0203B09C             @ 0203E170 c9f3ffeb
    mov      r0, r6                   @ 0203E174 0600a0e1
    mov      r1, r5                   @ 0203E178 0510a0e1
    ldr      r2, [r4, #0x1a4]         @ 0203E17C a42194e5
    bl       sub_0203B0CC             @ 0203E180 d1f3ffeb
    mov      r0, r6                   @ 0203E184 0600a0e1
    mov      r1, r5                   @ 0203E188 0510a0e1
    ldr      r2, [pc, #0x6c]          @ 0203E18C 6c209fe5 | string "\final\"
    bl       sub_0203B09C             @ 0203E190 c1f3ffeb
    mov      r0, #0                   @ 0203E194 0000a0e3
    str      r0, [r4, #0x5e8]         @ 0203E198 e80584e5

@ ======================================================================
@ sub_0203E19C  [arm]  addr=0x0203E19C size=0x54  category=unknown
@   - References strings: "\updateui\\sesskey\" | "\final\"
@   - Calls: sub_0203E1F0, sub_0203B09C, sub_0203B0CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203E19C:
    .arm
    ldr      r0, [r4, #0x5f8]         @ 0203E19C f80594e5
    cmp      r0, #0                   @ 0203E1A0 000050e3
    ble      sub_0203E1F0             @ 0203E1A4 110000da
    ldr      r2, [pc, #0x54]          @ 0203E1A8 54209fe5 | string "\updateui\\sesskey\"
    mov      r0, r6                   @ 0203E1AC 0600a0e1
    mov      r1, r5                   @ 0203E1B0 0510a0e1
    bl       sub_0203B09C             @ 0203E1B4 b8f3ffeb
    ldr      r2, [r4, #0x198]         @ 0203E1B8 982194e5
    mov      r0, r6                   @ 0203E1BC 0600a0e1
    mov      r1, r5                   @ 0203E1C0 0510a0e1
    bl       sub_0203B0CC             @ 0203E1C4 c0f3ffeb
    ldr      r2, [r4, #0x5f0]         @ 0203E1C8 f02594e5
    mov      r0, r6                   @ 0203E1CC 0600a0e1
    mov      r1, r5                   @ 0203E1D0 0510a0e1
    bl       sub_0203B09C             @ 0203E1D4 b0f3ffeb
    ldr      r2, [pc, #0x20]          @ 0203E1D8 20209fe5 | string "\final\"
    mov      r0, r6                   @ 0203E1DC 0600a0e1
    mov      r1, r5                   @ 0203E1E0 0510a0e1
    bl       sub_0203B09C             @ 0203E1E4 acf3ffeb
    mov      r0, #0                   @ 0203E1E8 0000a0e3
    str      r0, [r4, #0x5f8]         @ 0203E1EC f80584e5

@ ======================================================================
@ sub_0203E1F0  [arm]  addr=0x0203E1F0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203E1F0:
    .arm
    mov      r0, #0                   @ 0203E1F0 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0203E1F4 7080bde8
    .word    0x0214D538          @ 0203E1F8 | ptr to string "\updatepro\\sesskey\"
    .word    0x0214D550          @ 0203E1FC | ptr to string "\partnerid\"
    .word    0x0214D55C          @ 0203E200 | ptr to string "\final\"
    .word    0x0214D564          @ 0203E204 | ptr to string "\updateui\\sesskey\"

@ ======================================================================
@ sub_0203E208  [arm]  addr=0x0203E208 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203B09C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203E208:
    .arm
    push     {r4, r5, r6, lr}         @ 0203E208 70402de9
    mov      r6, r0                   @ 0203E20C 0060a0e1
    ldr      r4, [r6]                 @ 0203E210 004096e5
    mov      r5, r2                   @ 0203E214 0250a0e1
    mov      r2, r1                   @ 0203E218 0120a0e1
    add      r1, r4, #0x5e0           @ 0203E21C 5e1e84e2
    bl       sub_0203B09C             @ 0203E220 9df3ffeb
    cmp      r0, #0                   @ 0203E224 000050e3
    popne    {r4, r5, r6, pc}         @ 0203E228 7080bd18
    mov      r0, r6                   @ 0203E22C 0600a0e1
    mov      r2, r5                   @ 0203E230 0520a0e1
    add      r1, r4, #0x5e0           @ 0203E234 5e1e84e2
    bl       sub_0203B09C             @ 0203E238 97f3ffeb
    cmp      r0, #0                   @ 0203E23C 000050e3
    moveq    r0, #0                   @ 0203E240 0000a003
    pop      {r4, r5, r6, pc}         @ 0203E244 7080bde8

@ ======================================================================
@ sub_0203E248  [arm]  addr=0x0203E248 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203B09C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203E248:
    .arm
    push     {r4, r5, r6, lr}         @ 0203E248 70402de9
    mov      r6, r0                   @ 0203E24C 0060a0e1
    ldr      r4, [r6]                 @ 0203E250 004096e5
    mov      r5, r2                   @ 0203E254 0250a0e1
    mov      r2, r1                   @ 0203E258 0120a0e1
    add      r1, r4, #0x5f0           @ 0203E25C 5f1e84e2
    bl       sub_0203B09C             @ 0203E260 8df3ffeb
    cmp      r0, #0                   @ 0203E264 000050e3
    popne    {r4, r5, r6, pc}         @ 0203E268 7080bd18
    mov      r0, r6                   @ 0203E26C 0600a0e1
    mov      r2, r5                   @ 0203E270 0520a0e1
    add      r1, r4, #0x5f0           @ 0203E274 5f1e84e2
    bl       sub_0203B09C             @ 0203E278 87f3ffeb
    cmp      r0, #0                   @ 0203E27C 000050e3
    moveq    r0, #0                   @ 0203E280 0000a003
    pop      {r4, r5, r6, pc}         @ 0203E284 7080bde8

@ ======================================================================
@ sub_0203E288  [arm]  addr=0x0203E288 size=0x4D4  category=unknown
@   - References strings: "Invalid info."
@   - Calls: sub_02044AEC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203E288:
    .arm
    push     {r3, r4, r5, lr}         @ 0203E288 38402de9
    sub      sp, sp, #0x10            @ 0203E28C 10d04de2
    sub      r1, r1, #6               @ 0203E290 061041e2
    sub      r1, r1, #0x700           @ 0203E294 071c41e2
    mov      r5, r0                   @ 0203E298 0050a0e1
    cmp      r1, #0x18                @ 0203E29C 180051e3
    add      r4, sp, #0               @ 0203E2A0 00408de2
    addls    pc, pc, r1, lsl #2       @ 0203E2A4 01f18f90
    b        loc_0203E6D0             @ 0203E2A8 080100ea
    .word    0xEA00004C          @ 0203E2AC
    .word    0xEA000106          @ 0203E2B0
    .word    0xEA000015          @ 0203E2B4
    .word    0xEA000104          @ 0203E2B8
    .word    0xEA000103          @ 0203E2BC
    .word    0xEA000024          @ 0203E2C0
    .word    0xEA000051          @ 0203E2C4
    .word    0xEA00005B          @ 0203E2C8
    .word    0xEA000065          @ 0203E2CC
    .word    0xEA0000FE          @ 0203E2D0
    .word    0xEA000071          @ 0203E2D4
    .word    0xEA0000FC          @ 0203E2D8
    .word    0xEA00007D          @ 0203E2DC
    .word    0xEA00008A          @ 0203E2E0
    .word    0xEA000094          @ 0203E2E4
    .word    0xEA00009E          @ 0203E2E8
    .word    0xEA0000F7          @ 0203E2EC
    .word    0xEA0000F6          @ 0203E2F0
    .word    0xEA0000A8          @ 0203E2F4
    .word    0xEA0000B2          @ 0203E2F8
    .word    0xEA0000BC          @ 0203E2FC
    .word    0xEA0000C6          @ 0203E300
    .word    0xEA0000D0          @ 0203E304
    .word    0xEA0000DA          @ 0203E308
    .word    0xEA0000E4          @ 0203E30C
    .word    0xE3520000          @ 0203E310
    .word    0xAA000004          @ 0203E314
    .word    0xE59F13D4          @ 0203E318
    .word    0xEB0019F2          @ 0203E31C
    .word    0xE28DD010          @ 0203E320
    .word    0xE3A00002          @ 0203E324
    .word    0xE8BD8038          @ 0203E328
    .word    0xE59F13C4          @ 0203E32C
    .word    0xE1A00004          @ 0203E330
    .word    0xEBFF1B04          @ 0203E334
    .word    0xE59F13BC          @ 0203E338
    .word    0xE1A00005          @ 0203E33C
    .word    0xE1A02004          @ 0203E340
    .word    0xEBFFFFAF          @ 0203E344
    .word    0xE3500000          @ 0203E348
    .word    0x0A0000E5          @ 0203E34C
    .word    0xE28DD010          @ 0203E350
    .word    0xE8BD8038          @ 0203E354
    .word    0xE3520C05          @ 0203E358
    .word    0x0A000006          @ 0203E35C
    .word    0xE59F1398          @ 0203E360
    .word    0xE1520001          @ 0203E364
    .word    0x0A00000A          @ 0203E368
    .word    0xE2811001          @ 0203E36C
    .word    0xE1520001          @ 0203E370
    .word    0x0A00000E          @ 0203E374
    .word    0xEA000014          @ 0203E378
    .word    0xE59F1380          @ 0203E37C
    .word    0xE59F2380          @ 0203E380
    .word    0xEBFFFF9F          @ 0203E384
    .word    0xE3500000          @ 0203E388
    .word    0x0A0000D5          @ 0203E38C
    .word    0xE28DD010          @ 0203E390
    .word    0xE8BD8038          @ 0203E394
    .word    0xE59F1364          @ 0203E398
    .word    0xE59F2368          @ 0203E39C
    .word    0xEBFFFF98          @ 0203E3A0
    .word    0xE3500000          @ 0203E3A4
    .word    0x0A0000CE          @ 0203E3A8
    .word    0xE28DD010          @ 0203E3AC
    .word    0xE8BD8038          @ 0203E3B0
    .word    0xE59F1348          @ 0203E3B4
    .word    0xE59F2350          @ 0203E3B8
    .word    0xEBFFFF91          @ 0203E3BC
    .word    0xE3500000          @ 0203E3C0
    .word    0x0A0000C7          @ 0203E3C4
    .word    0xE28DD010          @ 0203E3C8
    .word    0xE8BD8038          @ 0203E3CC
    .word    0xE59F133C          @ 0203E3D0
    .word    0xEB0019C4          @ 0203E3D4
    .word    0xE28DD010          @ 0203E3D8
    .word    0xE3A00002          @ 0203E3DC
    .word    0xE8BD8038          @ 0203E3E0
    .word    0xE59F130C          @ 0203E3E4
    .word    0xE1A00004          @ 0203E3E8
    .word    0xEBFF1AD6          @ 0203E3EC
    .word    0xE59F1320          @ 0203E3F0
    .word    0xE1A00005          @ 0203E3F4
    .word    0xE1A02004          @ 0203E3F8
    .word    0xEBFFFF81          @ 0203E3FC
    .word    0xE3500000          @ 0203E400
    .word    0x0A0000B7          @ 0203E404
    .word    0xE28DD010          @ 0203E408
    .word    0xE8BD8038          @ 0203E40C
    .word    0xE59F12E0          @ 0203E410
    .word    0xE1A00004          @ 0203E414
    .word    0xEBFF1ACB          @ 0203E418
    .word    0xE59F12F8          @ 0203E41C
    .word    0xE1A00005          @ 0203E420
    .word    0xE1A02004          @ 0203E424
    .word    0xEBFFFF86          @ 0203E428
    .word    0xE3500000          @ 0203E42C
    .word    0x0A0000AC          @ 0203E430
    .word    0xE28DD010          @ 0203E434
    .word    0xE8BD8038          @ 0203E438
    .word    0xE59F12B4          @ 0203E43C
    .word    0xE1A00004          @ 0203E440
    .word    0xEBFF1AC0          @ 0203E444
    .word    0xE59F12D0          @ 0203E448
    .word    0xE1A00005          @ 0203E44C
    .word    0xE1A02004          @ 0203E450
    .word    0xEBFFFF7B          @ 0203E454
    .word    0xE3500000          @ 0203E458
    .word    0x0A0000A1          @ 0203E45C
    .word    0xE28DD010          @ 0203E460
    .word    0xE8BD8038          @ 0203E464
    .word    0xE1A001C2          @ 0203E468
    .word    0xE0822E20          @ 0203E46C
    .word    0xE59F1280          @ 0203E470
    .word    0xE1A00004          @ 0203E474
    .word    0xE1A02242          @ 0203E478
    .word    0xEBFF1AB2          @ 0203E47C
    .word    0xE59F129C          @ 0203E480
    .word    0xE1A00005          @ 0203E484
    .word    0xE1A02004          @ 0203E488
    .word    0xEBFFFF6D          @ 0203E48C
    .word    0xE3500000          @ 0203E490
    .word    0x0A000093          @ 0203E494
    .word    0xE28DD010          @ 0203E498
    .word    0xE8BD8038          @ 0203E49C
    .word    0xE1A000C2          @ 0203E4A0
    .word    0xE0822F20          @ 0203E4A4
    .word    0xE59F1248          @ 0203E4A8
    .word    0xE1A00004          @ 0203E4AC
    .word    0xE1A02142          @ 0203E4B0
    .word    0xEBFF1AA4          @ 0203E4B4
    .word    0xE59F1268          @ 0203E4B8
    .word    0xE1A00005          @ 0203E4BC
    .word    0xE1A02004          @ 0203E4C0
    .word    0xEBFFFF5F          @ 0203E4C4
    .word    0xE3500000          @ 0203E4C8
    .word    0x0A000085          @ 0203E4CC
    .word    0xE28DD010          @ 0203E4D0
    .word    0xE8BD8038          @ 0203E4D4
    .word    0xE1A000C2          @ 0203E4D8
    .word    0xE0822F20          @ 0203E4DC
    .word    0xE59F1210          @ 0203E4E0
    .word    0xE1A00004          @ 0203E4E4
    .word    0xE1A02142          @ 0203E4E8
    .word    0xEBFF1A96          @ 0203E4EC
    .word    0xE59F1234          @ 0203E4F0
    .word    0xE1A00005          @ 0203E4F4
    .word    0xE1A02004          @ 0203E4F8
    .word    0xEBFFFF51          @ 0203E4FC
    .word    0xE3500000          @ 0203E500
    .word    0x0A000077          @ 0203E504
    .word    0xE28DD010          @ 0203E508
    .word    0xE8BD8038          @ 0203E50C
    .word    0xE59F11E0          @ 0203E510
    .word    0xE1A00004          @ 0203E514
    .word    0xEBFF1A8B          @ 0203E518
    .word    0xE59F120C          @ 0203E51C
    .word    0xE1A00005          @ 0203E520
    .word    0xE1A02004          @ 0203E524
    .word    0xEBFFFF46          @ 0203E528
    .word    0xE3500000          @ 0203E52C
    .word    0x0A00006C          @ 0203E530
    .word    0xE28DD010          @ 0203E534
    .word    0xE8BD8038          @ 0203E538
    .word    0xE59F11B4          @ 0203E53C
    .word    0xE1A00004          @ 0203E540
    .word    0xEBFF1A80          @ 0203E544
    .word    0xE59F11E4          @ 0203E548
    .word    0xE1A00005          @ 0203E54C
    .word    0xE1A02004          @ 0203E550
    .word    0xEBFFFF3B          @ 0203E554
    .word    0xE3500000          @ 0203E558
    .word    0x0A000061          @ 0203E55C
    .word    0xE28DD010          @ 0203E560
    .word    0xE8BD8038          @ 0203E564
    .word    0xE59F1188          @ 0203E568
    .word    0xE3520000          @ 0203E56C
    .word    0x13A02001          @ 0203E570
    .word    0xE1A00004          @ 0203E574
    .word    0xEBFF1A73          @ 0203E578
    .word    0xE59F11B4          @ 0203E57C
    .word    0xE1A00005          @ 0203E580
    .word    0xE1A02004          @ 0203E584
    .word    0xEBFFFF2E          @ 0203E588
    .word    0xE3500000          @ 0203E58C
    .word    0x0A000054          @ 0203E590
    .word    0xE28DD010          @ 0203E594
    .word    0xE8BD8038          @ 0203E598
    .word    0xE59F1154          @ 0203E59C
    .word    0xE1A00004          @ 0203E5A0
    .word    0xEBFF1A68          @ 0203E5A4
    .word    0xE59F118C          @ 0203E5A8
    .word    0xE1A00005          @ 0203E5AC
    .word    0xE1A02004          @ 0203E5B0
    .word    0xEBFFFF13          @ 0203E5B4
    .word    0xE3500000          @ 0203E5B8
    .word    0x0A000049          @ 0203E5BC
    .word    0xE28DD010          @ 0203E5C0
    .word    0xE8BD8038          @ 0203E5C4
    .word    0xE59F1128          @ 0203E5C8
    .word    0xE1A00004          @ 0203E5CC
    .word    0xEBFF1A5D          @ 0203E5D0
    .word    0xE59F1164          @ 0203E5D4
    .word    0xE1A00005          @ 0203E5D8
    .word    0xE1A02004          @ 0203E5DC
    .word    0xEBFFFF08          @ 0203E5E0
    .word    0xE3500000          @ 0203E5E4
    .word    0x0A00003E          @ 0203E5E8
    .word    0xE28DD010          @ 0203E5EC
    .word    0xE8BD8038          @ 0203E5F0
    .word    0xE59F10FC          @ 0203E5F4
    .word    0xE1A00004          @ 0203E5F8
    .word    0xEBFF1A52          @ 0203E5FC
    .word    0xE59F113C          @ 0203E600
    .word    0xE1A00005          @ 0203E604
    .word    0xE1A02004          @ 0203E608
    .word    0xEBFFFEFD          @ 0203E60C
    .word    0xE3500000          @ 0203E610
    .word    0x0A000033          @ 0203E614
    .word    0xE28DD010          @ 0203E618
    .word    0xE8BD8038          @ 0203E61C
    .word    0xE59F10D0          @ 0203E620
    .word    0xE1A00004          @ 0203E624
    .word    0xEBFF1A47          @ 0203E628
    .word    0xE59F1114          @ 0203E62C
    .word    0xE1A00005          @ 0203E630
    .word    0xE1A02004          @ 0203E634
    .word    0xEBFFFEF2          @ 0203E638
    .word    0xE3500000          @ 0203E63C
    .word    0x0A000028          @ 0203E640
    .word    0xE28DD010          @ 0203E644
    .word    0xE8BD8038          @ 0203E648
    .word    0xE59F10A4          @ 0203E64C
    .word    0xE1A00004          @ 0203E650
    .word    0xEBFF1A3C          @ 0203E654
    .word    0xE59F10EC          @ 0203E658
    .word    0xE1A00005          @ 0203E65C
    .word    0xE1A02004          @ 0203E660
    .word    0xEBFFFEE7          @ 0203E664
    .word    0xE3500000          @ 0203E668
    .word    0x0A00001D          @ 0203E66C
    .word    0xE28DD010          @ 0203E670
    .word    0xE8BD8038          @ 0203E674
    .word    0xE59F1078          @ 0203E678
    .word    0xE1A00004          @ 0203E67C
    .word    0xEBFF1A31          @ 0203E680
    .word    0xE59F10C4          @ 0203E684
    .word    0xE1A00005          @ 0203E688
    .word    0xE1A02004          @ 0203E68C
    .word    0xEBFFFEDC          @ 0203E690
    .word    0xE3500000          @ 0203E694
    .word    0x0A000012          @ 0203E698
    .word    0xE28DD010          @ 0203E69C
    .word    0xE8BD8038          @ 0203E6A0
    .word    0xE59F104C          @ 0203E6A4
    .word    0xE1A00004          @ 0203E6A8
    .word    0xEBFF1A26          @ 0203E6AC
    .word    0xE59F109C          @ 0203E6B0
    .word    0xE1A00005          @ 0203E6B4
    .word    0xE1A02004          @ 0203E6B8
    .word    0xEBFFFED1          @ 0203E6BC
    .word    0xE3500000          @ 0203E6C0
    .word    0x0A000007          @ 0203E6C4
    .word    0xE28DD010          @ 0203E6C8
    .word    0xE8BD8038          @ 0203E6CC
loc_0203E6D0:
    ldr      r1, [pc, #0x80]          @ 0203E6D0 80109fe5 | string "Invalid info."
    mov      r0, r5                   @ 0203E6D4 0500a0e1
    bl       sub_02044AEC             @ 0203E6D8 031900eb
    add      sp, sp, #0x10            @ 0203E6DC 10d08de2
    mov      r0, #2                   @ 0203E6E0 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0203E6E4 3880bde8
    .word    0xE3A00000          @ 0203E6E8
    .word    0xE28DD010          @ 0203E6EC
    .word    0xE8BD8038          @ 0203E6F0
    .word    0x0214D578          @ 0203E6F4 | ptr to string "Invalid zipcode."
    .word    0x0214D58C          @ 0203E6F8
    .word    0x0214D480          @ 0203E6FC | ptr to string "\zipcode\"
    .word    0x00000501          @ 0203E700
    .word    0x0214D4C0          @ 0203E704 | ptr to string "\sex\"
    .word    0x0214D590          @ 0203E708
    .word    0x0214D594          @ 0203E70C
    .word    0x0214D598          @ 0203E710
    .word    0x0214D59C          @ 0203E714 | ptr to string "Invalid sex."
    .word    0x0214D468          @ 0203E718 | ptr to string "\icquin\"
    .word    0x0214D5AC          @ 0203E71C | ptr to string "\cpubrandid\"
    .word    0x0214D5BC          @ 0203E720 | ptr to string "\cpuspeed\"
    .word    0x0214D5C8          @ 0203E724 | ptr to string "\memory\"
    .word    0x0214D5D4          @ 0203E728 | ptr to string "\videocard1ram\"
    .word    0x0214D5E4          @ 0203E72C | ptr to string "\videocard2ram\"
    .word    0x0214D5F4          @ 0203E730 | ptr to string "\connectionid\"
    .word    0x0214D604          @ 0203E734 | ptr to string "\connectionspeed\"
    .word    0x0214D618          @ 0203E738 | ptr to string "\hasnetwork\"
    .word    0x0214D4D8          @ 0203E73C | ptr to string "\pic\"
    .word    0x0214D4E0          @ 0203E740 | ptr to string "\occ\"
    .word    0x0214D4E8          @ 0203E744 | ptr to string "\ind\"
    .word    0x0214D4F0          @ 0203E748 | ptr to string "\inc\"
    .word    0x0214D4F8          @ 0203E74C | ptr to string "\mar\"
    .word    0x0214D500          @ 0203E750 | ptr to string "\chc\"
    .word    0x0214D508          @ 0203E754 | ptr to string "\i1\"
    .word    0x0214D628          @ 0203E758 | ptr to string "Invalid info."

@ ======================================================================
@ sub_0203E75C  [arm]  addr=0x0203E75C size=0x39A  category=unknown
@   - References strings: "Invalid value."
@   - Calls: sub_02044AEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203E75C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0203E75C f0412de9
    sub      sp, sp, #0x130           @ 0203E760 13de4de2
    mov      r7, r0                   @ 0203E764 0070a0e1
    movs     r6, r2                   @ 0203E768 0260b0e1
    ldr      r5, [r7]                 @ 0203E76C 005097e5
    add      r4, sp, #0x2d            @ 0203E770 2d408de2
    bne      loc_0203E78C             @ 0203E774 0400001a
    ldr      r1, [pc, #0x738]         @ 0203E778 38179fe5 | string "Invalid value."
    bl       sub_02044AEC             @ 0203E77C da1800eb
    add      sp, sp, #0x130           @ 0203E780 13de8de2
    mov      r0, #2                   @ 0203E784 0200a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0203E788 f081bde8
loc_0203E78C:
    sub      r1, r1, #0x700           @ 0203E78C 071c41e2
    cmp      r1, #0x1e                @ 0203E790 1e0051e3
    addls    pc, pc, r1, lsl #2       @ 0203E794 01f18f90
    b        loc_0203EE94             @ 0203E798 bd0100ea
    .word    0xEA00001D          @ 0203E79C
    .word    0xEA000035          @ 0203E7A0
    .word    0xEA00004E          @ 0203E7A4
    .word    0xEA000068          @ 0203E7A8
    .word    0xEA000086          @ 0203E7AC
    .word    0xEA000091          @ 0203E7B0
    .word    0xEA0000EA          @ 0203E7B4
    .word    0xEA00009B          @ 0203E7B8
    .word    0xEA0000A6          @ 0203E7BC
    .word    0xEA0000B1          @ 0203E7C0
    .word    0xEA0001B2          @ 0203E7C4
    .word    0xEA0000C5          @ 0203E7C8
    .word    0xEA0001B0          @ 0203E7CC
    .word    0xEA0000EF          @ 0203E7D0
    .word    0xEA0000F8          @ 0203E7D4
    .word    0xEA000101          @ 0203E7D8
    .word    0xEA00010C          @ 0203E7DC
    .word    0xEA000115          @ 0203E7E0
    .word    0xEA000120          @ 0203E7E4
    .word    0xEA0001A9          @ 0203E7E8
    .word    0xEA000128          @ 0203E7EC
    .word    0xEA000131          @ 0203E7F0
    .word    0xEA00013A          @ 0203E7F4
    .word    0xEA000145          @ 0203E7F8
    .word    0xEA000150          @ 0203E7FC
    .word    0xEA00015B          @ 0203E800
    .word    0xEA000166          @ 0203E804
    .word    0xEA000171          @ 0203E808
    .word    0xEA00017C          @ 0203E80C
    .word    0xEA000187          @ 0203E810
    .word    0xEA000192          @ 0203E814
    .word    0xE1D610D0          @ 0203E818
    .word    0xE3510000          @ 0203E81C
    .word    0x1A000004          @ 0203E820
    .word    0xE59F168C          @ 0203E824
    .word    0xEB0018AF          @ 0203E828
    .word    0xE28DDE13          @ 0203E82C
    .word    0xE3A00002          @ 0203E830
    .word    0xE8BD81F0          @ 0203E834
    .word    0xE3A0801F          @ 0203E838
    .word    0xE1A00004          @ 0203E83C
    .word    0xE1A01006          @ 0203E840
    .word    0xE1A02008          @ 0203E844
    .word    0xEB0017A1          @ 0203E848
    .word    0xE1A01004          @ 0203E84C
    .word    0xE1A02008          @ 0203E850
    .word    0xE2850E11          @ 0203E854
    .word    0xEB00179D          @ 0203E858
    .word    0xE59F1658          @ 0203E85C
    .word    0xE1A00007          @ 0203E860
    .word    0xE1A02004          @ 0203E864
    .word    0xEBFFFE66          @ 0203E868
    .word    0xE3500000          @ 0203E86C
    .word    0x0A00018D          @ 0203E870
    .word    0xE28DDE13          @ 0203E874
    .word    0xE8BD81F0          @ 0203E878
    .word    0xE1D610D0          @ 0203E87C
    .word    0xE3510000          @ 0203E880
    .word    0x1A000004          @ 0203E884
    .word    0xE59F1628          @ 0203E888
    .word    0xEB001896          @ 0203E88C
    .word    0xE28DDE13          @ 0203E890
    .word    0xE3A00002          @ 0203E894
    .word    0xE8BD81F0          @ 0203E898
    .word    0xE3A08015          @ 0203E89C
    .word    0xE1A00004          @ 0203E8A0
    .word    0xE1A01006          @ 0203E8A4
    .word    0xE1A02008          @ 0203E8A8
    .word    0xEB001788          @ 0203E8AC
    .word    0xE285002F          @ 0203E8B0
    .word    0xE1A01004          @ 0203E8B4
    .word    0xE1A02008          @ 0203E8B8
    .word    0xE2800C01          @ 0203E8BC
    .word    0xEB001783          @ 0203E8C0
    .word    0xE59F15F4          @ 0203E8C4
    .word    0xE1A00007          @ 0203E8C8
    .word    0xE1A02004          @ 0203E8CC
    .word    0xEBFFFE4C          @ 0203E8D0
    .word    0xE3500000          @ 0203E8D4
    .word    0x0A000173          @ 0203E8D8
    .word    0xE28DDE13          @ 0203E8DC
    .word    0xE8BD81F0          @ 0203E8E0
    .word    0xE1D610D0          @ 0203E8E4
    .word    0xE3510000          @ 0203E8E8
    .word    0x1A000004          @ 0203E8EC
    .word    0xE59F15C0          @ 0203E8F0
    .word    0xEB00187C          @ 0203E8F4
    .word    0xE28DDE13          @ 0203E8F8
    .word    0xE3A00002          @ 0203E8FC
    .word    0xE8BD81F0          @ 0203E900
    .word    0xE3A08033          @ 0203E904
    .word    0xE1A00004          @ 0203E908
    .word    0xE1A01006          @ 0203E90C
    .word    0xE1A02008          @ 0203E910
    .word    0xEB00176E          @ 0203E914
    .word    0xE1A00004          @ 0203E918
    .word    0xEBFFDBD2          @ 0203E91C
    .word    0xE1A01004          @ 0203E920
    .word    0xE1A02008          @ 0203E924
    .word    0xE2850F51          @ 0203E928
    .word    0xEB001768          @ 0203E92C
    .word    0xE59F158C          @ 0203E930
    .word    0xE1A00007          @ 0203E934
    .word    0xE1A02004          @ 0203E938
    .word    0xEBFFFE41          @ 0203E93C
    .word    0xE3500000          @ 0203E940
    .word    0x0A000158          @ 0203E944
    .word    0xE28DDE13          @ 0203E948
    .word    0xE8BD81F0          @ 0203E94C
    .word    0xE1D610D0          @ 0203E950
    .word    0xE3510000          @ 0203E954
    .word    0x1A000004          @ 0203E958
    .word    0xE59F1554          @ 0203E95C
    .word    0xEB001861          @ 0203E960
    .word    0xE28DDE13          @ 0203E964
    .word    0xE3A00002          @ 0203E968
    .word    0xE8BD81F0          @ 0203E96C
    .word    0xE3A0801F          @ 0203E970
    .word    0xE1A00004          @ 0203E974
    .word    0xE1A01006          @ 0203E978
    .word    0xE1A02008          @ 0203E97C
    .word    0xEB001753          @ 0203E980
    .word    0xE2850077          @ 0203E984
    .word    0xE1A01004          @ 0203E988
    .word    0xE1A02008          @ 0203E98C
    .word    0xE2800C01          @ 0203E990
    .word    0xEB00174E          @ 0203E994
    .word    0xE28D4000          @ 0203E998
    .word    0xE2850077          @ 0203E99C
    .word    0xE1A01004          @ 0203E9A0
    .word    0xE2800C01          @ 0203E9A4
    .word    0xEB001854          @ 0203E9A8
    .word    0xE59F1514          @ 0203E9AC
    .word    0xE1A00007          @ 0203E9B0
    .word    0xE1A02004          @ 0203E9B4
    .word    0xEBFFFE22          @ 0203E9B8
    .word    0xE3500000          @ 0203E9BC
    .word    0x0A000139          @ 0203E9C0
    .word    0xE28DDE13          @ 0203E9C4
    .word    0xE8BD81F0          @ 0203E9C8
    .word    0xE1A00004          @ 0203E9CC
    .word    0xE1A01006          @ 0203E9D0
    .word    0xE3A0201F          @ 0203E9D4
    .word    0xEB00173D          @ 0203E9D8
    .word    0xE59F14E8          @ 0203E9DC
    .word    0xE1A00007          @ 0203E9E0
    .word    0xE1A02004          @ 0203E9E4
    .word    0xEBFFFE06          @ 0203E9E8
    .word    0xE3500000          @ 0203E9EC
    .word    0x0A00012D          @ 0203E9F0
    .word    0xE28DDE13          @ 0203E9F4
    .word    0xE8BD81F0          @ 0203E9F8
    .word    0xE1A00004          @ 0203E9FC
    .word    0xE1A01006          @ 0203EA00
    .word    0xE3A0201F          @ 0203EA04
    .word    0xEB001731          @ 0203EA08
    .word    0xE59F14BC          @ 0203EA0C
    .word    0xE1A00007          @ 0203EA10
    .word    0xE1A02004          @ 0203EA14
    .word    0xEBFFFDFA          @ 0203EA18
    .word    0xE3500000          @ 0203EA1C
    .word    0x0A000121          @ 0203EA20
    .word    0xE28DDE13          @ 0203EA24
    .word    0xE8BD81F0          @ 0203EA28
    .word    0xE1A00004          @ 0203EA2C
    .word    0xE1A01006          @ 0203EA30
    .word    0xE3A0204C          @ 0203EA34
    .word    0xEB001725          @ 0203EA38
    .word    0xE59F1490          @ 0203EA3C
    .word    0xE1A00007          @ 0203EA40
    .word    0xE1A02004          @ 0203EA44
    .word    0xEBFFFDEE          @ 0203EA48
    .word    0xE3500000          @ 0203EA4C
    .word    0x0A000115          @ 0203EA50
    .word    0xE28DDE13          @ 0203EA54
    .word    0xE8BD81F0          @ 0203EA58
    .word    0xE1A00004          @ 0203EA5C
    .word    0xE1A01006          @ 0203EA60
    .word    0xE3A0200B          @ 0203EA64
    .word    0xEB001719          @ 0203EA68
    .word    0xE59F1464          @ 0203EA6C
    .word    0xE1A00007          @ 0203EA70
    .word    0xE1A02004          @ 0203EA74
    .word    0xEBFFFDE2          @ 0203EA78
    .word    0xE3500000          @ 0203EA7C
    .word    0x0A000109          @ 0203EA80
    .word    0xE28DDE13          @ 0203EA84
    .word    0xE8BD81F0          @ 0203EA88
    .word    0xE1A00006          @ 0203EA8C
    .word    0xEBFF7FD8          @ 0203EA90
    .word    0xE3500002          @ 0203EA94
    .word    0x0A000005          @ 0203EA98
    .word    0xE59F1438          @ 0203EA9C
    .word    0xE1A00007          @ 0203EAA0
    .word    0xEB001810          @ 0203EAA4
    .word    0xE28DDE13          @ 0203EAA8
    .word    0xE3A00002          @ 0203EAAC
    .word    0xE8BD81F0          @ 0203EAB0
    .word    0xE1A00004          @ 0203EAB4
    .word    0xE1A01006          @ 0203EAB8
    .word    0xE3A02003          @ 0203EABC
    .word    0xEB001703          @ 0203EAC0
    .word    0xE59F1414          @ 0203EAC4
    .word    0xE1A00007          @ 0203EAC8
    .word    0xE1A02004          @ 0203EACC
    .word    0xEBFFFDCC          @ 0203EAD0
    .word    0xE3500000          @ 0203EAD4
    .word    0x0A0000F3          @ 0203EAD8
    .word    0xE28DDE13          @ 0203EADC
    .word    0xE8BD81F0          @ 0203EAE0
    .word    0xE1D610D0          @ 0203EAE4
    .word    0xE3510000          @ 0203EAE8
    .word    0xBA000002          @ 0203EAEC
    .word    0xE3510080          @ 0203EAF0
    .hword   0x03E8              @ 0203EAF4

@ ======================================================================
@ sub_0203EAF6  [thumb]  addr=0x0203EAF6 size=0x44A  category=unknown
@   - References strings: "Invalid info."
@   - Calls: sub_02044AEC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203EAF6:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 0203EAF6 9fb5
    asrs     r1, r0, #0x20            @ 0203EAF8 0110
    .hword   0xB7D0              @ 0203EAFA
    .word    0xE1A00C01          @ 0203EAFC
    .word    0xE1A00C40          @ 0203EB00
    .word    0xE350004D          @ 0203EB04
    .word    0x1A000001          @ 0203EB08
    .word    0xE59F03D4          @ 0203EB0C
    .word    0xEA000007          @ 0203EB10
    .word    0xE3500046          @ 0203EB14
    .word    0x159F03CC          @ 0203EB18
    .word    0x15D01000          @ 0203EB1C
    .word    0x15D00001          @ 0203EB20
    .word    0x15C41000          @ 0203EB24
    .word    0x15C40001          @ 0203EB28
    .word    0x1A000004          @ 0203EB2C
    .word    0xE59F03B8          @ 0203EB30
    .word    0xE5D01000          @ 0203EB34
    .word    0xE5D00001          @ 0203EB38
    .word    0xE5C41000          @ 0203EB3C
    .word    0xE5C40001          @ 0203EB40
    .word    0xE59F13A8          @ 0203EB44
    .word    0xE28D202D          @ 0203EB48
    .word    0xE1A00007          @ 0203EB4C
    .word    0xEBFFFDAC          @ 0203EB50
    .word    0xE3500000          @ 0203EB54
    .word    0x0A0000D3          @ 0203EB58
    .word    0xE28DDE13          @ 0203EB5C
    .word    0xE8BD81F0          @ 0203EB60
    .word    0xE1A00004          @ 0203EB64
    .word    0xE1A01006          @ 0203EB68
    .word    0xE3A02C01          @ 0203EB6C
    .word    0xEB0016D7          @ 0203EB70
    .word    0xE59F137C          @ 0203EB74
    .word    0xE1A00007          @ 0203EB78
    .word    0xE1A02004          @ 0203EB7C
    .word    0xEBFFFDA0          @ 0203EB80
    .word    0xE3500000          @ 0203EB84
    .word    0x0A0000C7          @ 0203EB88
    .word    0xE28DDE13          @ 0203EB8C
    .word    0xE8BD81F0          @ 0203EB90
    .word    0xE1A00006          @ 0203EB94
    .word    0xEBFF8588          @ 0203EB98
    .word    0xE1A02000          @ 0203EB9C
    .word    0xE59F1354          @ 0203EBA0
    .word    0xE1A00007          @ 0203EBA4
    .word    0xEBFFFDB6          @ 0203EBA8
    .word    0xE3500000          @ 0203EBAC
    .word    0x0A0000BD          @ 0203EBB0
    .word    0xE28DDE13          @ 0203EBB4
    .word    0xE8BD81F0          @ 0203EBB8
    .word    0xE1A00006          @ 0203EBBC
    .word    0xEBFF857E          @ 0203EBC0
    .word    0xE1A02000          @ 0203EBC4
    .word    0xE59F1330          @ 0203EBC8
    .word    0xE1A00007          @ 0203EBCC
    .word    0xEBFFFDAC          @ 0203EBD0
    .word    0xE3500000          @ 0203EBD4
    .word    0x0A0000B3          @ 0203EBD8
    .word    0xE28DDE13          @ 0203EBDC
    .word    0xE8BD81F0          @ 0203EBE0
    .word    0xE1A00004          @ 0203EBE4
    .word    0xE1A01006          @ 0203EBE8
    .word    0xE3A02C01          @ 0203EBEC
    .word    0xEB0016B7          @ 0203EBF0
    .word    0xE59F1308          @ 0203EBF4
    .word    0xE1A00007          @ 0203EBF8
    .word    0xE1A02004          @ 0203EBFC
    .word    0xEBFFFD80          @ 0203EC00
    .word    0xE3500000          @ 0203EC04
    .word    0x0A0000A7          @ 0203EC08
    .word    0xE28DDE13          @ 0203EC0C
    .word    0xE8BD81F0          @ 0203EC10
    .word    0xE1A00006          @ 0203EC14
    .word    0xEBFF8568          @ 0203EC18
    .word    0xE1A02000          @ 0203EC1C
    .word    0xE1A00007          @ 0203EC20
    .word    0xE3A01E71          @ 0203EC24
    .word    0xEBFFFD96          @ 0203EC28
    .word    0xE3500000          @ 0203EC2C
    .word    0x0A00009D          @ 0203EC30
    .word    0xE28DDE13          @ 0203EC34
    .word    0xE8BD81F0          @ 0203EC38
    .word    0xE1A00004          @ 0203EC3C
    .word    0xE1A01006          @ 0203EC40
    .word    0xE3A02C01          @ 0203EC44
    .word    0xEB0016A1          @ 0203EC48
    .word    0xE59F12B4          @ 0203EC4C
    .word    0xE1A00007          @ 0203EC50
    .word    0xE1A02004          @ 0203EC54
    .word    0xEBFFFD6A          @ 0203EC58
    .word    0xE3500000          @ 0203EC5C
    .word    0x0A000091          @ 0203EC60
    .word    0xE28DDE13          @ 0203EC64
    .word    0xE8BD81F0          @ 0203EC68
    .word    0xE1A00006          @ 0203EC6C
    .word    0xEBFF8552          @ 0203EC70
    .word    0xE1A02000          @ 0203EC74
    .word    0xE59F128C          @ 0203EC78
    .word    0xE1A00007          @ 0203EC7C
    .word    0xEBFFFD80          @ 0203EC80
    .word    0xE3500000          @ 0203EC84
    .word    0x0A000087          @ 0203EC88
    .word    0xE28DDE13          @ 0203EC8C
    .word    0xE8BD81F0          @ 0203EC90
    .word    0xE1A00006          @ 0203EC94
    .word    0xEBFF8548          @ 0203EC98
    .word    0xE1A02000          @ 0203EC9C
    .word    0xE59F1268          @ 0203ECA0
    .word    0xE1A00007          @ 0203ECA4
    .word    0xEBFFFD76          @ 0203ECA8
    .word    0xE3500000          @ 0203ECAC
    .word    0x0A00007D          @ 0203ECB0
    .word    0xE28DDE13          @ 0203ECB4
    .word    0xE8BD81F0          @ 0203ECB8
    .word    0xE1A00006          @ 0203ECBC
    .word    0xEBFF853E          @ 0203ECC0
    .word    0xE1A02000          @ 0203ECC4
    .word    0xE59F1244          @ 0203ECC8
    .word    0xE1A00007          @ 0203ECCC
    .word    0xEBFFFD6C          @ 0203ECD0
    .word    0xE3500000          @ 0203ECD4
    .word    0x0A000073          @ 0203ECD8
    .word    0xE28DDE13          @ 0203ECDC
    .word    0xE8BD81F0          @ 0203ECE0
    .word    0xE1A00004          @ 0203ECE4
    .word    0xE1A01006          @ 0203ECE8
    .word    0xE3A02C01          @ 0203ECEC
    .word    0xEB001677          @ 0203ECF0
    .word    0xE59F121C          @ 0203ECF4
    .word    0xE1A00007          @ 0203ECF8
    .word    0xE1A02004          @ 0203ECFC
    .word    0xEBFFFD40          @ 0203ED00
    .word    0xE3500000          @ 0203ED04
    .word    0x0A000067          @ 0203ED08
    .word    0xE28DDE13          @ 0203ED0C
    .word    0xE8BD81F0          @ 0203ED10
    .word    0xE1A00004          @ 0203ED14
    .word    0xE1A01006          @ 0203ED18
    .word    0xE3A02033          @ 0203ED1C
    .word    0xEB00166B          @ 0203ED20
    .word    0xE59F11F0          @ 0203ED24
    .word    0xE1A00007          @ 0203ED28
    .word    0xE1A02004          @ 0203ED2C
    .word    0xEBFFFD34          @ 0203ED30
    .word    0xE3500000          @ 0203ED34
    .word    0x0A00005B          @ 0203ED38
    .word    0xE28DDE13          @ 0203ED3C
    .word    0xE8BD81F0          @ 0203ED40
    .word    0xE1A00004          @ 0203ED44
    .word    0xE1A01006          @ 0203ED48
    .word    0xE3A02C01          @ 0203ED4C
    .word    0xEB00165F          @ 0203ED50
    .word    0xE59F11C4          @ 0203ED54
    .word    0xE1A00007          @ 0203ED58
    .word    0xE1A02004          @ 0203ED5C
    .word    0xEBFFFD28          @ 0203ED60
    .word    0xE3500000          @ 0203ED64
    .word    0x0A00004F          @ 0203ED68
    .word    0xE28DDE13          @ 0203ED6C
    .word    0xE8BD81F0          @ 0203ED70
    .word    0xE1A00004          @ 0203ED74
    .word    0xE1A01006          @ 0203ED78
    .word    0xE3A02C01          @ 0203ED7C
    .word    0xEB001653          @ 0203ED80
    .word    0xE59F1198          @ 0203ED84
    .word    0xE1A00007          @ 0203ED88
    .word    0xE1A02004          @ 0203ED8C
    .word    0xEBFFFD1C          @ 0203ED90
    .word    0xE3500000          @ 0203ED94
    .word    0x0A000043          @ 0203ED98
    .word    0xE28DDE13          @ 0203ED9C
    .word    0xE8BD81F0          @ 0203EDA0
    .word    0xE1A00004          @ 0203EDA4
    .word    0xE1A01006          @ 0203EDA8
    .word    0xE3A02C01          @ 0203EDAC
    .word    0xEB001647          @ 0203EDB0
    .word    0xE59F116C          @ 0203EDB4
    .word    0xE1A00007          @ 0203EDB8
    .word    0xE1A02004          @ 0203EDBC
    .word    0xEBFFFD10          @ 0203EDC0
    .word    0xE3500000          @ 0203EDC4
    .word    0x0A000037          @ 0203EDC8
    .word    0xE28DDE13          @ 0203EDCC
    .word    0xE8BD81F0          @ 0203EDD0
    .word    0xE1A00004          @ 0203EDD4
    .word    0xE1A01006          @ 0203EDD8
    .word    0xE3A02C01          @ 0203EDDC
    .word    0xEB00163B          @ 0203EDE0
    .word    0xE59F1140          @ 0203EDE4
    .word    0xE1A00007          @ 0203EDE8
    .word    0xE1A02004          @ 0203EDEC
    .word    0xEBFFFD04          @ 0203EDF0
    .word    0xE3500000          @ 0203EDF4
    .word    0x0A00002B          @ 0203EDF8
    .word    0xE28DDE13          @ 0203EDFC
    .word    0xE8BD81F0          @ 0203EE00
    .word    0xE1A00004          @ 0203EE04
    .word    0xE1A01006          @ 0203EE08
    .word    0xE3A02C01          @ 0203EE0C
    .word    0xEB00162F          @ 0203EE10
    .word    0xE59F1114          @ 0203EE14
    .word    0xE1A00007          @ 0203EE18
    .word    0xE1A02004          @ 0203EE1C
    .word    0xEBFFFCF8          @ 0203EE20
    .word    0xE3500000          @ 0203EE24
    .word    0x0A00001F          @ 0203EE28
    .word    0xE28DDE13          @ 0203EE2C
    .word    0xE8BD81F0          @ 0203EE30
    .word    0xE1A00004          @ 0203EE34
    .word    0xE1A01006          @ 0203EE38
    .word    0xE3A02C01          @ 0203EE3C
    .word    0xEB001623          @ 0203EE40
    .word    0xE59F10E8          @ 0203EE44
    .word    0xE1A00007          @ 0203EE48
    .word    0xE1A02004          @ 0203EE4C
    .word    0xEBFFFCEC          @ 0203EE50
    .word    0xE3500000          @ 0203EE54
    .word    0x0A000013          @ 0203EE58
    .word    0xE28DDE13          @ 0203EE5C
    .word    0xE8BD81F0          @ 0203EE60
    .word    0xE1A00004          @ 0203EE64
    .word    0xE1A01006          @ 0203EE68
    .word    0xE3A02C01          @ 0203EE6C
    .word    0xEB001617          @ 0203EE70
    .word    0xE59F10BC          @ 0203EE74
    .word    0xE1A00007          @ 0203EE78
    .word    0xE1A02004          @ 0203EE7C
    .word    0xEBFFFCE0          @ 0203EE80
    .word    0xE3500000          @ 0203EE84
    .word    0x0A000007          @ 0203EE88
    .word    0xE28DDE13          @ 0203EE8C
    .word    0xE8BD81F0          @ 0203EE90
    .arm
loc_0203EE94:
    ldr      r1, [pc, #0xa0]          @ 0203EE94 a0109fe5 | string "Invalid info."
    mov      r0, r7                   @ 0203EE98 0700a0e1
    bl       sub_02044AEC             @ 0203EE9C 121700eb
    add      sp, sp, #0x130           @ 0203EEA0 13de8de2
    mov      r0, #2                   @ 0203EEA4 0200a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0203EEA8 f081bde8
    .word    0xE3A00000          @ 0203EEAC
    .word    0xE28DDE13          @ 0203EEB0
    .word    0xE8BD81F0          @ 0203EEB4
    .word    0x0214D638          @ 0203EEB8 | ptr to string "Invalid value."
    .word    0x0214D430          @ 0203EEBC | ptr to string "\nick\"
    .word    0x0214D438          @ 0203EEC0 | ptr to string "\uniquenick\"
    .word    0x0214D448          @ 0203EEC4 | ptr to string "\email\"
    .word    0x0214D648          @ 0203EEC8 | ptr to string "\passwordenc\"
    .word    0x0214D450          @ 0203EECC | ptr to string "\firstname\"
    .word    0x0214D45C          @ 0203EED0 | ptr to string "\lastname\"
    .word    0x0214D474          @ 0203EED4 | ptr to string "\homepage\"
    .word    0x0214D480          @ 0203EED8 | ptr to string "\zipcode\"
    .word    0x0214D658          @ 0203EEDC | ptr to string "Invalid countrycode."
    .word    0x0214D48C          @ 0203EEE0 | ptr to string "\countrycode\"
    .word    0x0211BD88          @ 0203EEE4
    .word    0x0214D590          @ 0203EEE8
    .word    0x0214D598          @ 0203EEEC
    .word    0x0214D594          @ 0203EEF0
    .word    0x0214D4C0          @ 0203EEF4 | ptr to string "\sex\"
    .word    0x0214D468          @ 0203EEF8 | ptr to string "\icquin\"
    .word    0x0000070D          @ 0203EEFC
    .word    0x0000070E          @ 0203EF00
    .word    0x0214D670          @ 0203EF04 | ptr to string "\videocard1string\"
    .word    0x0214D684          @ 0203EF08 | ptr to string "\videocard2string\"
    .word    0x00000712          @ 0203EF0C
    .word    0x00000714          @ 0203EF10
    .word    0x00000715          @ 0203EF14
    .word    0x0214D698          @ 0203EF18 | ptr to string "\osstring\"
    .word    0x0214D4D0          @ 0203EF1C | ptr to string "\aim\"
    .word    0x0214D4D8          @ 0203EF20 | ptr to string "\pic\"
    .word    0x0214D4E0          @ 0203EF24 | ptr to string "\occ\"
    .word    0x0214D4E8          @ 0203EF28 | ptr to string "\ind\"
    .word    0x0214D4F0          @ 0203EF2C | ptr to string "\inc\"
    .word    0x0214D4F8          @ 0203EF30 | ptr to string "\mar\"
    .word    0x0214D500          @ 0203EF34 | ptr to string "\chc\"
    .word    0x0214D508          @ 0203EF38 | ptr to string "\i1\"
    .word    0x0214D628          @ 0203EF3C | ptr to string "Invalid info."

@ ======================================================================
@ sub_0203EF40  [arm]  addr=0x0203EF40 size=0x98  category=unknown
@   - References strings: "\getprofile\\sesskey\" | "\profileid\" | "\id\"
@   - Calls: sub_0203B09C, sub_0203B0CC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203EF40:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0203EF40 f8402de9
    mov      r7, r0                   @ 0203EF44 0070a0e1
    ldr      r4, [r7]                 @ 0203EF48 004097e5
    mov      r5, r2                   @ 0203EF4C 0250a0e1
    mov      r6, r1                   @ 0203EF50 0160a0e1
    ldr      r2, [pc, #0x6c]          @ 0203EF54 6c209fe5 | string "\getprofile\\sesskey\"
    add      r1, r4, #0x210           @ 0203EF58 211e84e2
    bl       sub_0203B09C             @ 0203EF5C 4ef0ffeb
    ldr      r2, [r4, #0x198]         @ 0203EF60 982194e5
    mov      r0, r7                   @ 0203EF64 0700a0e1
    add      r1, r4, #0x210           @ 0203EF68 211e84e2
    bl       sub_0203B0CC             @ 0203EF6C 56f0ffeb
    ldr      r2, [pc, #0x54]          @ 0203EF70 54209fe5 | string "\profileid\"
    mov      r0, r7                   @ 0203EF74 0700a0e1
    add      r1, r4, #0x210           @ 0203EF78 211e84e2
    bl       sub_0203B09C             @ 0203EF7C 46f0ffeb
    mov      r2, r6                   @ 0203EF80 0620a0e1
    mov      r0, r7                   @ 0203EF84 0700a0e1
    add      r1, r4, #0x210           @ 0203EF88 211e84e2
    bl       sub_0203B0CC             @ 0203EF8C 4ef0ffeb
    mov      r0, r7                   @ 0203EF90 0700a0e1
    add      r1, r4, #0x210           @ 0203EF94 211e84e2
    ldr      r2, [pc, #0x30]          @ 0203EF98 30209fe5 | string "\id\"
    bl       sub_0203B09C             @ 0203EF9C 3ef0ffeb
    mov      r2, r5                   @ 0203EFA0 0520a0e1
    mov      r0, r7                   @ 0203EFA4 0700a0e1
    add      r1, r4, #0x210           @ 0203EFA8 211e84e2
    bl       sub_0203B0CC             @ 0203EFAC 46f0ffeb
    mov      r0, r7                   @ 0203EFB0 0700a0e1
    add      r1, r4, #0x210           @ 0203EFB4 211e84e2
    ldr      r2, [pc, #0x14]          @ 0203EFB8 14209fe5 | string "\final\"
    bl       sub_0203B09C             @ 0203EFBC 36f0ffeb
    mov      r0, #0                   @ 0203EFC0 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0203EFC4 f880bde8
    .word    0x0214D6A4          @ 0203EFC8 | ptr to string "\getprofile\\sesskey\"
    .word    0x0214D424          @ 0203EFCC | ptr to string "\profileid\"
    .word    0x0214D6BC          @ 0203EFD0 | ptr to string "\id\"
    .word    0x0214D55C          @ 0203EFD4 | ptr to string "\final\"

@ ======================================================================
@ sub_0203EFD8  [arm]  addr=0x0203EFD8 size=0x1A0  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_020418B8, sub_02035FB4, sub_02044AEC, sub_0203D700, sub_0203FC40, sub_0203BA2C, sub_0203FD6C, sub_0203EF40 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203EFD8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0203EFD8 f0432de9
    sub      sp, sp, #0x1c            @ 0203EFDC 1cd04de2
    mov      sb, r0                   @ 0203EFE0 0090a0e1
    ldr      r0, [sb]                 @ 0203EFE4 000099e5
    mov      r5, #0                   @ 0203EFE8 0050a0e3
    str      r5, [sp, #0x14]          @ 0203EFEC 14508de5
    ldr      r0, [r0, #0x100]         @ 0203EFF0 000190e5
    cmp      r2, #1                   @ 0203EFF4 010052e3
    mov      r4, r5                   @ 0203EFF8 0540a0e1
    moveq    r5, #1                   @ 0203EFFC 0150a003
    cmp      r0, #0                   @ 0203F000 000050e3
    ldr      r6, [sp, #0x38]          @ 0203F004 38609de5
    moveq    r5, #0                   @ 0203F008 0050a003
    cmp      r6, #0                   @ 0203F00C 000056e3
    mov      r8, r1                   @ 0203F010 0180a0e1
    mov      r7, r3                   @ 0203F014 0370a0e1
    cmpne    r5, #0                   @ 0203F018 00005513
    beq      loc_0203F0F4             @ 0203F01C 3400000a
    add      r2, sp, #0x18            @ 0203F020 18208de2
    mov      r0, sb                   @ 0203F024 0900a0e1
    mov      r1, r8                   @ 0203F028 0810a0e1
    bl       sub_020418B8             @ 0203F02C 210a00eb
    cmp      r0, #0                   @ 0203F030 000050e3
    ldrne    r0, [sp, #0x18]          @ 0203F034 18009d15
    ldrne    r0, [r0, #0x10]          @ 0203F038 10009015
    cmpne    r0, #0                   @ 0203F03C 00005013
    beq      loc_0203F0F4             @ 0203F040 2b00000a
    mov      r0, #0x204               @ 0203F044 810fa0e3
    bl       sub_02035FB4             @ 0203F048 d9dbffeb
    movs     r5, r0                   @ 0203F04C 0050b0e1
    bne      loc_0203F06C             @ 0203F050 0500001a
    ldr      r1, [pc, #0x118]         @ 0203F054 18119fe5 | string "Out of memory."
    mov      r0, sb                   @ 0203F058 0900a0e1
    bl       sub_02044AEC             @ 0203F05C a21600eb
    add      sp, sp, #0x1c            @ 0203F060 1cd08de2
    mov      r0, #1                   @ 0203F064 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0203F068 f083bde8
loc_0203F06C:
    ldr      r0, [sp, #0x18]          @ 0203F06C 18009de5
    mov      r1, r5                   @ 0203F070 0510a0e1
    ldr      r0, [r0, #0x10]          @ 0203F074 100090e5
    bl       sub_0203D700             @ 0203F078 a0f9ffeb
    ldr      ip, [sp, #0x3c]          @ 0203F07C 3cc09de5
    stm      r5, {r4, r8}             @ 0203F080 100185e8
    mov      r0, #1                   @ 0203F084 0100a0e3
    stm      sp, {r0, r6}             @ 0203F088 41008de8
    add      r3, sp, #0x14            @ 0203F08C 14308de2
    mov      r0, sb                   @ 0203F090 0900a0e1
    mov      r2, r4                   @ 0203F094 0420a0e1
    mov      r1, #2                   @ 0203F098 0210a0e3
    str      r6, [sp, #0xc]           @ 0203F09C 0c608de5
    str      ip, [sp, #0x10]          @ 0203F0A0 10c08de5
    str      ip, [sp, #8]             @ 0203F0A4 08c08de5
    bl       sub_0203FC40             @ 0203F0A8 e40200eb
    cmp      r0, #0                   @ 0203F0AC 000050e3
    addne    sp, sp, #0x1c            @ 0203F0B0 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0203F0B4 f083bd18
    ldr      r2, [sp, #0x14]          @ 0203F0B8 14209de5
    add      r1, sp, #0xc             @ 0203F0BC 0c108de2
    ldr      r6, [r2, #0x18]          @ 0203F0C0 186092e5
    mov      r0, sb                   @ 0203F0C4 0900a0e1
    stm      sp, {r2, r4}             @ 0203F0C8 14008de8
    mov      r3, r5                   @ 0203F0CC 0530a0e1
    ldm      r1, {r1, r2}             @ 0203F0D0 060091e8
    bl       sub_0203BA2C             @ 0203F0D4 54f2ffeb
    cmp      r0, #0                   @ 0203F0D8 000050e3
    addne    sp, sp, #0x1c            @ 0203F0DC 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0203F0E0 f083bd18
    ldr      r1, [sp, #0x14]          @ 0203F0E4 14109de5
    mov      r0, sb                   @ 0203F0E8 0900a0e1
    bl       sub_0203FD6C             @ 0203F0EC 1e0300eb
    b        loc_0203F148             @ 0203F0F0 140000ea
loc_0203F0F4:
    str      r7, [sp]                 @ 0203F0F4 00708de5
    ldr      r4, [sp, #0x3c]          @ 0203F0F8 3c409de5
    str      r6, [sp, #4]             @ 0203F0FC 04608de5
    add      r3, sp, #0x14            @ 0203F100 14308de2
    mov      r0, sb                   @ 0203F104 0900a0e1
    mov      r1, #2                   @ 0203F108 0210a0e3
    mov      r2, #0                   @ 0203F10C 0020a0e3
    str      r4, [sp, #8]             @ 0203F110 08408de5
    bl       sub_0203FC40             @ 0203F114 c90200eb
    cmp      r0, #0                   @ 0203F118 000050e3
    addne    sp, sp, #0x1c            @ 0203F11C 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0203F120 f083bd18
    ldr      r1, [sp, #0x14]          @ 0203F124 14109de5
    mov      r0, sb                   @ 0203F128 0900a0e1
    ldr      r6, [r1, #0x18]          @ 0203F12C 186091e5
    mov      r1, r8                   @ 0203F130 0810a0e1
    mov      r2, r6                   @ 0203F134 0620a0e1
    bl       sub_0203EF40             @ 0203F138 80ffffeb
    cmp      r0, #0                   @ 0203F13C 000050e3
    addne    sp, sp, #0x1c            @ 0203F140 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0203F144 f083bd18
loc_0203F148:
    cmp      r7, #0                   @ 0203F148 000057e3
    beq      loc_0203F168             @ 0203F14C 0500000a
    mov      r0, sb                   @ 0203F150 0900a0e1
    mov      r1, r6                   @ 0203F154 0610a0e1
    bl       sub_02038DD8             @ 0203F158 1ee7ffeb
    cmp      r0, #0                   @ 0203F15C 000050e3
    addne    sp, sp, #0x1c            @ 0203F160 1cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0203F164 f083bd18
loc_0203F168:
    mov      r0, #0                   @ 0203F168 0000a0e3
    add      sp, sp, #0x1c            @ 0203F16C 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0203F170 f083bde8
    .word    0x0214D528          @ 0203F174 | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203F178  [arm]  addr=0x0203F178 size=0xD8  category=unknown
@   - Contains a loop
@   - Calls: sub_0203F250, sub_02035FB4, sub_02035838
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F178:
    .arm
    push     {r4, r5, r6, lr}         @ 0203F178 70402de9
    ldr      r0, [r0]                 @ 0203F17C 000090e5
    mov      r5, r1                   @ 0203F180 0150a0e1
    ldr      r0, [r0, #0x100]         @ 0203F184 000190e5
    mov      r4, r2                   @ 0203F188 0240a0e1
    cmp      r0, #0                   @ 0203F18C 000050e3
    moveq    r0, #1                   @ 0203F190 0100a003
    popeq    {r4, r5, r6, pc}         @ 0203F194 7080bd08
    mov      r0, r5                   @ 0203F198 0500a0e1
    bl       sub_0203F250             @ 0203F19C 2b0000eb
    mov      r0, #0xf0                @ 0203F1A0 f000a0e3
    bl       sub_02035FB4             @ 0203F1A4 82dbffeb
    movs     r6, r0                   @ 0203F1A8 0060b0e1
    str      r6, [r5, #0x10]          @ 0203F1AC 106085e5
    beq      loc_0203F23C             @ 0203F1B0 2100000a
    mov      lr, r4                   @ 0203F1B4 04e0a0e1
    mov      ip, #0xf                 @ 0203F1B8 0fc0a0e3
loc_0203F1BC:
    ldm      lr!, {r0, r1, r2, r3}    @ 0203F1BC 0f00bee8
    stm      r6!, {r0, r1, r2, r3}    @ 0203F1C0 0f00a6e8
    subs     ip, ip, #1               @ 0203F1C4 01c05ce2
    bne      loc_0203F1BC             @ 0203F1C8 fbffff1a
    ldr      r0, [r4]                 @ 0203F1CC 000094e5
    bl       sub_02035838             @ 0203F1D0 98d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F1D4 101095e5
    str      r0, [r1]                 @ 0203F1D8 000081e5
    ldr      r0, [r4, #4]             @ 0203F1DC 040094e5
    bl       sub_02035838             @ 0203F1E0 94d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F1E4 101095e5
    str      r0, [r1, #4]             @ 0203F1E8 040081e5
    ldr      r0, [r4, #8]             @ 0203F1EC 080094e5
    bl       sub_02035838             @ 0203F1F0 90d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F1F4 101095e5
    str      r0, [r1, #8]             @ 0203F1F8 080081e5
    ldr      r0, [r4, #0xc]           @ 0203F1FC 0c0094e5
    bl       sub_02035838             @ 0203F200 8cd9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F204 101095e5
    str      r0, [r1, #0xc]           @ 0203F208 0c0081e5
    ldr      r0, [r4, #0x10]          @ 0203F20C 100094e5
    bl       sub_02035838             @ 0203F210 88d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F214 101095e5
    str      r0, [r1, #0x10]          @ 0203F218 100081e5
    ldr      r0, [r4, #0x14]          @ 0203F21C 140094e5
    bl       sub_02035838             @ 0203F220 84d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F224 101095e5
    str      r0, [r1, #0x14]          @ 0203F228 140081e5
    ldr      r0, [r4, #0xc8]          @ 0203F22C c80094e5
    bl       sub_02035838             @ 0203F230 80d9ffeb
    ldr      r1, [r5, #0x10]          @ 0203F234 101095e5
    str      r0, [r1, #0xc8]          @ 0203F238 c80081e5
loc_0203F23C:
    ldr      r0, [r5, #0x10]          @ 0203F23C 100095e5
    cmp      r0, #0                   @ 0203F240 000050e3
    movne    r0, #1                   @ 0203F244 0100a013
    moveq    r0, #0                   @ 0203F248 0000a003
    pop      {r4, r5, r6, pc}         @ 0203F24C 7080bde8

@ ======================================================================
@ sub_0203F250  [arm]  addr=0x0203F250 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203F250:
    .arm
    push     {r3, r4, r5, lr}         @ 0203F250 38402de9
    mov      r5, r0                   @ 0203F254 0050a0e1
    ldr      r0, [r5, #0x10]          @ 0203F258 100095e5
    cmp      r0, #0                   @ 0203F25C 000050e3
    popeq    {r3, r4, r5, pc}         @ 0203F260 3880bd08
    ldr      r0, [r0]                 @ 0203F264 000090e5
    bl       sub_02035FE4             @ 0203F268 5ddbffeb
    ldr      r0, [r5, #0x10]          @ 0203F26C 100095e5
    mov      r4, #0                   @ 0203F270 0040a0e3
    str      r4, [r0]                 @ 0203F274 004080e5
    ldr      r0, [r5, #0x10]          @ 0203F278 100095e5
    ldr      r0, [r0, #4]             @ 0203F27C 040090e5
    bl       sub_02035FE4             @ 0203F280 57dbffeb
    ldr      r0, [r5, #0x10]          @ 0203F284 100095e5
    str      r4, [r0, #4]             @ 0203F288 044080e5
    ldr      r0, [r5, #0x10]          @ 0203F28C 100095e5
    ldr      r0, [r0, #8]             @ 0203F290 080090e5
    bl       sub_02035FE4             @ 0203F294 52dbffeb
    ldr      r0, [r5, #0x10]          @ 0203F298 100095e5
    str      r4, [r0, #8]             @ 0203F29C 084080e5
    ldr      r0, [r5, #0x10]          @ 0203F2A0 100095e5
    ldr      r0, [r0, #0xc]           @ 0203F2A4 0c0090e5
    bl       sub_02035FE4             @ 0203F2A8 4ddbffeb
    ldr      r0, [r5, #0x10]          @ 0203F2AC 100095e5
    str      r4, [r0, #0xc]           @ 0203F2B0 0c4080e5
    ldr      r0, [r5, #0x10]          @ 0203F2B4 100095e5
    ldr      r0, [r0, #0x10]          @ 0203F2B8 100090e5
    bl       sub_02035FE4             @ 0203F2BC 48dbffeb
    ldr      r0, [r5, #0x10]          @ 0203F2C0 100095e5
    str      r4, [r0, #0x10]          @ 0203F2C4 104080e5
    ldr      r0, [r5, #0x10]          @ 0203F2C8 100095e5
    ldr      r0, [r0, #0x14]          @ 0203F2CC 140090e5
    bl       sub_02035FE4             @ 0203F2D0 43dbffeb
    ldr      r0, [r5, #0x10]          @ 0203F2D4 100095e5
    str      r4, [r0, #0x14]          @ 0203F2D8 144080e5
    ldr      r0, [r5, #0x10]          @ 0203F2DC 100095e5
    ldr      r0, [r0, #0xc8]          @ 0203F2E0 c80090e5
    bl       sub_02035FE4             @ 0203F2E4 3edbffeb
    ldr      r0, [r5, #0x10]          @ 0203F2E8 100095e5
    str      r4, [r0, #0xc8]          @ 0203F2EC c84080e5
    ldr      r0, [r5, #0x10]          @ 0203F2F0 100095e5
    bl       sub_02035FE4             @ 0203F2F4 3adbffeb
    str      r4, [r5, #0x10]          @ 0203F2F8 104085e5
    pop      {r3, r4, r5, pc}         @ 0203F2FC 3880bde8

@ ======================================================================
@ sub_0203F300  [arm]  addr=0x0203F300 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0203F300:
    .arm
    push     {r3, r4, r5, lr}         @ 0203F300 38402de9
    mov      r5, r0                   @ 0203F304 0050a0e1
    ldr      r0, [r5]                 @ 0203F308 000095e5
    bl       sub_02035FE4             @ 0203F30C 34dbffeb
    mov      r4, #0                   @ 0203F310 0040a0e3
    ldr      r0, [r5, #4]             @ 0203F314 040095e5
    str      r4, [r5]                 @ 0203F318 004085e5
    bl       sub_02035FE4             @ 0203F31C 30dbffeb
    str      r4, [r5, #4]             @ 0203F320 044085e5
    pop      {r3, r4, r5, pc}         @ 0203F324 3880bde8

@ ======================================================================
@ sub_0203F328  [arm]  addr=0x0203F328 size=0x4C  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_02033B54, sub_02044AEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F328:
    .arm
    push     {r4, r5, r6, lr}         @ 0203F328 70402de9
    mov      r6, r0                   @ 0203F32C 0060a0e1
    mov      r4, #1                   @ 0203F330 0140a0e3
    ldr      r5, [r6]                 @ 0203F334 005096e5
    ldr      r2, [pc, #0x2c]          @ 0203F338 2c209fe5 | func pointer
    mov      r1, r4                   @ 0203F33C 0410a0e1
    mov      r0, #8                   @ 0203F340 0800a0e3
    bl       sub_02033B54             @ 0203F344 02d2ffeb
    str      r0, [r5, #0x3b4]         @ 0203F348 b40385e5
    cmp      r0, #0                   @ 0203F34C 000050e3
    movne    r0, #0                   @ 0203F350 0000a013
    popne    {r4, r5, r6, pc}         @ 0203F354 7080bd18
    ldr      r1, [pc, #0x10]          @ 0203F358 10109fe5 | string "Out of memory."
    mov      r0, r6                   @ 0203F35C 0600a0e1
    bl       sub_02044AEC             @ 0203F360 e11500eb
    mov      r0, r4                   @ 0203F364 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0203F368 7080bde8
    .word    0x0203F300          @ 0203F36C | func pointer -> sub_0203F300
    .word    0x0214D6C4          @ 0203F370 | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203F374  [arm]  addr=0x0203F374 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02033BA8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203F374:
    .arm
    push     {r4, lr}                 @ 0203F374 10402de9
    ldr      r4, [r0]                 @ 0203F378 004090e5
    ldr      r0, [r4, #0x3b4]         @ 0203F37C b40394e5
    cmp      r0, #0                   @ 0203F380 000050e3
    popeq    {r4, pc}                 @ 0203F384 1080bd08
    bl       sub_02033BA8             @ 0203F388 06d2ffeb
    mov      r0, #0                   @ 0203F38C 0000a0e3
    str      r0, [r4, #0x3b4]         @ 0203F390 b40384e5
    pop      {r4, pc}                 @ 0203F394 1080bde8
    .word    0xE5900000          @ 0203F398
    .word    0xE5911000          @ 0203F39C
    .word    0xE59FC000          @ 0203F3A0
    .word    0xE12FFF1C          @ 0203F3A4
    .word    0x0201EB5C          @ 0203F3A8 | func pointer -> sub_0201EB5C

@ ======================================================================
@ sub_0203F3AC  [arm]  addr=0x0203F3AC size=0x88  category=unknown
@   - References strings: "Invalid key name" | "Invalid key value"
@   - Calls: sub_02044AEC, sub_02035838, sub_02033CC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F3AC:
    .arm
    push     {r3, r4, r5, lr}         @ 0203F3AC 38402de9
    sub      sp, sp, #8               @ 0203F3B0 08d04de2
    mov      r5, r1                   @ 0203F3B4 0150a0e1
    mov      r4, r3                   @ 0203F3B8 0340a0e1
    cmp      r2, #0                   @ 0203F3BC 000052e3
    bne      loc_0203F3D8             @ 0203F3C0 0400001a
    ldr      r1, [pc, #0x5c]          @ 0203F3C4 5c109fe5 | string "Invalid key name"
    bl       sub_02044AEC             @ 0203F3C8 c71500eb
    add      sp, sp, #8               @ 0203F3CC 08d08de2
    mov      r0, #2                   @ 0203F3D0 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0203F3D4 3880bde8
loc_0203F3D8:
    cmp      r4, #0                   @ 0203F3D8 000054e3
    bne      loc_0203F3F4             @ 0203F3DC 0400001a
    ldr      r1, [pc, #0x44]          @ 0203F3E0 44109fe5 | string "Invalid key value"
    bl       sub_02044AEC             @ 0203F3E4 c01500eb
    add      sp, sp, #8               @ 0203F3E8 08d08de2
    mov      r0, #2                   @ 0203F3EC 0200a0e3
    pop      {r3, r4, r5, pc}         @ 0203F3F0 3880bde8
loc_0203F3F4:
    mov      r0, r2                   @ 0203F3F4 0200a0e1
    bl       sub_02035838             @ 0203F3F8 0ed9ffeb
    str      r0, [sp]                 @ 0203F3FC 00008de5
    mov      r0, r4                   @ 0203F400 0400a0e1
    bl       sub_02035838             @ 0203F404 0bd9ffeb
    str      r0, [sp, #4]             @ 0203F408 04008de5
    ldr      r2, [pc, #0x1c]          @ 0203F40C 1c209fe5 | ptr 0x0203F398
    add      r1, sp, #0               @ 0203F410 00108de2
    mov      r0, r5                   @ 0203F414 0500a0e1
    bl       sub_02033CC0             @ 0203F418 28d2ffeb
    mov      r0, #0                   @ 0203F41C 0000a0e3
    add      sp, sp, #8               @ 0203F420 08d08de2
    pop      {r3, r4, r5, pc}         @ 0203F424 3880bde8
    .word    0x0214D6D4          @ 0203F428 | ptr to string "Invalid key name"
    .word    0x0214D6E8          @ 0203F42C | ptr to string "Invalid key value"
    .word    0x0203F398          @ 0203F430

@ ======================================================================
@ sub_0203F434  [arm]  addr=0x0203F434 size=0xA8  category=unknown
@   - References strings: "Invalid key name"
@   - Calls: sub_02044AEC, sub_02035838, sub_02033DD8, sub_02033BF8, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F434:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0203F434 78402de9
    sub      sp, sp, #0xc             @ 0203F438 0cd04de2
    mov      r6, r1                   @ 0203F43C 0160a0e1
    mov      r5, r3                   @ 0203F440 0350a0e1
    cmp      r2, #0                   @ 0203F444 000052e3
    bne      loc_0203F460             @ 0203F448 0400001a
    ldr      r1, [pc, #0x80]          @ 0203F44C 80109fe5 | string "Invalid key name"
    bl       sub_02044AEC             @ 0203F450 a51500eb
    add      sp, sp, #0xc             @ 0203F454 0cd08de2
    mov      r0, #2                   @ 0203F458 0200a0e3
    pop      {r3, r4, r5, r6, pc}     @ 0203F45C 7880bde8
loc_0203F460:
    mov      r0, r2                   @ 0203F460 0200a0e1
    bl       sub_02035838             @ 0203F464 f3d8ffeb
    mov      r4, #0                   @ 0203F468 0040a0e3
    str      r0, [sp, #4]             @ 0203F46C 04008de5
    mov      ip, #1                   @ 0203F470 01c0a0e3
    ldr      r2, [pc, #0x5c]          @ 0203F474 5c209fe5 | ptr 0x0203F398
    add      r1, sp, #4               @ 0203F478 04108de2
    mov      r0, r6                   @ 0203F47C 0600a0e1
    mov      r3, r4                   @ 0203F480 0430a0e1
    str      ip, [sp]                 @ 0203F484 00c08de5
    bl       sub_02033DD8             @ 0203F488 52d2ffeb
    mov      r1, r0                   @ 0203F48C 0010a0e1
    sub      r0, r4, #1               @ 0203F490 010044e2
    cmp      r1, r0                   @ 0203F494 000051e1
    beq      loc_0203F4BC             @ 0203F498 0700000a
    mov      r0, r6                   @ 0203F49C 0600a0e1
    bl       sub_02033BF8             @ 0203F4A0 d4d1ffeb
    mov      r4, r0                   @ 0203F4A4 0040a0e1
    ldr      r0, [r4, #4]             @ 0203F4A8 040094e5
    bl       sub_02035FE4             @ 0203F4AC ccdaffeb
    mov      r0, r5                   @ 0203F4B0 0500a0e1
    bl       sub_02035838             @ 0203F4B4 dfd8ffeb
    str      r0, [r4, #4]             @ 0203F4B8 040084e5
loc_0203F4BC:
    ldr      r0, [sp, #4]             @ 0203F4BC 04009de5
    bl       sub_02035FE4             @ 0203F4C0 c7daffeb
    mov      r0, #0                   @ 0203F4C4 0000a0e3
    str      r0, [sp, #4]             @ 0203F4C8 04008de5
    add      sp, sp, #0xc             @ 0203F4CC 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0203F4D0 7880bde8
    .word    0x0214D6D4          @ 0203F4D4 | ptr to string "Invalid key name"
    .word    0x0203F398          @ 0203F4D8

@ ======================================================================
@ sub_0203F4DC  [arm]  addr=0x0203F4DC size=0x98  category=unknown
@   - References strings: "Invalid key name"
@   - Calls: sub_02044AEC, sub_02035838, sub_02033DD8, sub_02033BF8, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F4DC:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0203F4DC 78402de9
    sub      sp, sp, #0xc             @ 0203F4E0 0cd04de2
    mov      r6, r1                   @ 0203F4E4 0160a0e1
    mov      r5, r3                   @ 0203F4E8 0350a0e1
    cmp      r2, #0                   @ 0203F4EC 000052e3
    bne      loc_0203F508             @ 0203F4F0 0400001a
    ldr      r1, [pc, #0x70]          @ 0203F4F4 70109fe5 | string "Invalid key name"
    bl       sub_02044AEC             @ 0203F4F8 7b1500eb
    add      sp, sp, #0xc             @ 0203F4FC 0cd08de2
    mov      r0, #2                   @ 0203F500 0200a0e3
    pop      {r3, r4, r5, r6, pc}     @ 0203F504 7880bde8
loc_0203F508:
    mov      r0, r2                   @ 0203F508 0200a0e1
    bl       sub_02035838             @ 0203F50C c9d8ffeb
    mov      r4, #0                   @ 0203F510 0040a0e3
    str      r0, [sp, #4]             @ 0203F514 04008de5
    mov      ip, #1                   @ 0203F518 01c0a0e3
    ldr      r2, [pc, #0x4c]          @ 0203F51C 4c209fe5 | ptr 0x0203F398
    add      r1, sp, #4               @ 0203F520 04108de2
    mov      r0, r6                   @ 0203F524 0600a0e1
    mov      r3, r4                   @ 0203F528 0430a0e1
    str      ip, [sp]                 @ 0203F52C 00c08de5
    bl       sub_02033DD8             @ 0203F530 28d2ffeb
    mov      r1, r0                   @ 0203F534 0010a0e1
    sub      r0, r4, #1               @ 0203F538 010044e2
    cmp      r1, r0                   @ 0203F53C 000051e1
    beq      loc_0203F554             @ 0203F540 0300000a
    mov      r0, r6                   @ 0203F544 0600a0e1
    bl       sub_02033BF8             @ 0203F548 aad1ffeb
    ldr      r0, [r0, #4]             @ 0203F54C 040090e5
    str      r0, [r5]                 @ 0203F550 000085e5
loc_0203F554:
    ldr      r0, [sp, #4]             @ 0203F554 04009de5
    bl       sub_02035FE4             @ 0203F558 a1daffeb
    mov      r0, #0                   @ 0203F55C 0000a0e3
    str      r0, [sp, #4]             @ 0203F560 04008de5
    add      sp, sp, #0xc             @ 0203F564 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0203F568 7880bde8
    .word    0x0214D6D4          @ 0203F56C | ptr to string "Invalid key name"
    .word    0x0203F398          @ 0203F570

@ ======================================================================
@ format_0203F574  [arm]  addr=0x0203F574 size=0x4C  category=format
@   - References strings: "\keys\%d"
@   - Calls: thunk_02033BF0, sub_02004F4C, sub_0203F6BC
@   - Called from 1 known site(s)
@ ======================================================================
format_0203F574:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0203F574 f04f2de9
    sub      sp, sp, #0x4c            @ 0203F578 4cd04de2
    str      r0, [sp]                 @ 0203F57C 00008de5
    ldr      r0, [r0]                 @ 0203F580 000090e5
    str      r1, [sp, #4]             @ 0203F584 04108de5
    str      r0, [sp, #8]             @ 0203F588 08008de5
    ldr      r0, [r0, #0x3b4]         @ 0203F58C b40390e5
    mov      r5, #3                   @ 0203F590 0350a0e3
    mov      r8, #0                   @ 0203F594 0080a0e3
    bl       thunk_02033BF0           @ 0203F598 94d1ffeb
    mov      fp, r0                   @ 0203F59C 00b0a0e1
    ldr      r1, [pc, #0x2f8]         @ 0203F5A0 f8129fe5 | string "\keys\%d"
    add      r0, sp, #0xc             @ 0203F5A4 0c008de2
    mov      r2, fp                   @ 0203F5A8 0b20a0e1
    bl       sub_02004F4C             @ 0203F5AC 6616ffeb
    mov      sb, r8                   @ 0203F5B0 0890a0e1
    cmp      fp, #0                   @ 0203F5B4 00005be3
    ble      sub_0203F6BC             @ 0203F5B8 3f0000da
    ldr      r6, [pc, #0x2e0]         @ 0203F5BC e0629fe5

@ ======================================================================
@ sub_0203F5C0  [arm]  addr=0x0203F5C0 size=0xFC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02033BF8, strlen_0201E9F8, sub_0203F5C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F5C0:
    .arm
    ldr      r0, [sp, #8]             @ 0203F5C0 08009de5
    mov      r1, sb                   @ 0203F5C4 0910a0e1
    ldr      r0, [r0, #0x3b4]         @ 0203F5C8 b40390e5
    bl       sub_02033BF8             @ 0203F5CC 89d1ffeb
    mov      r7, r0                   @ 0203F5D0 0070a0e1
    ldr      sl, [r7]                 @ 0203F5D4 00a097e5
    mov      r0, sl                   @ 0203F5D8 0a00a0e1
    bl       strlen_0201E9F8          @ 0203F5DC 057dffeb
    umull    r1, r2, r0, r6           @ 0203F5E0 901682e0
    lsr      r2, r2, #1               @ 0203F5E4 a220a0e1
    umull    r1, r2, r5, r2           @ 0203F5E8 951282e0
    subs     r2, r0, r1               @ 0203F5EC 012050e0
    mov      r0, sl                   @ 0203F5F0 0a00a0e1
    beq      loc_0203F62C             @ 0203F5F4 0c00000a
    bl       strlen_0201E9F8          @ 0203F5F8 fe7cffeb
    mov      r4, r0                   @ 0203F5FC 0040a0e1
    mov      r0, sl                   @ 0203F600 0a00a0e1
    bl       strlen_0201E9F8          @ 0203F604 fb7cffeb
    lsl      r1, r0, #2               @ 0203F608 0011a0e1
    umull    r0, r2, r1, r6           @ 0203F60C 910682e0
    umull    r0, r1, r4, r6           @ 0203F610 940681e0
    lsr      r1, r1, #1               @ 0203F614 a110a0e1
    umull    r0, r1, r5, r1           @ 0203F618 950181e0
    sub      r1, r4, r0               @ 0203F61C 001044e0
    rsb      r0, r1, #4               @ 0203F620 040061e2
    add      r4, r0, r2, lsr #1       @ 0203F624 a24080e0
    b        loc_0203F63C             @ 0203F628 030000ea
loc_0203F62C:
    bl       strlen_0201E9F8          @ 0203F62C f17cffeb
    lsl      r1, r0, #2               @ 0203F630 0011a0e1
    umull    r0, r4, r1, r6           @ 0203F634 910684e0
    lsr      r4, r4, #1               @ 0203F638 a440a0e1
loc_0203F63C:
    ldr      sl, [r7, #4]             @ 0203F63C 04a097e5
    mov      r0, sl                   @ 0203F640 0a00a0e1
    bl       strlen_0201E9F8          @ 0203F644 eb7cffeb
    umull    r1, r2, r0, r6           @ 0203F648 901682e0
    lsr      r2, r2, #1               @ 0203F64C a220a0e1
    umull    r1, r2, r5, r2           @ 0203F650 951282e0
    subs     r2, r0, r1               @ 0203F654 012050e0
    mov      r0, sl                   @ 0203F658 0a00a0e1
    beq      loc_0203F694             @ 0203F65C 0c00000a
    bl       strlen_0201E9F8          @ 0203F660 e47cffeb
    mov      r7, r0                   @ 0203F664 0070a0e1
    mov      r0, sl                   @ 0203F668 0a00a0e1
    bl       strlen_0201E9F8          @ 0203F66C e17cffeb
    lsl      r1, r0, #2               @ 0203F670 0011a0e1
    umull    r0, r2, r1, r6           @ 0203F674 910682e0
    umull    r0, r1, r7, r6           @ 0203F678 970681e0
    lsr      r1, r1, #1               @ 0203F67C a110a0e1
    umull    r0, r1, r5, r1           @ 0203F680 950181e0
    sub      r1, r7, r0               @ 0203F684 001047e0
    rsb      r0, r1, #4               @ 0203F688 040061e2
    add      r2, r0, r2, lsr #1       @ 0203F68C a22080e0
    b        loc_0203F6A4             @ 0203F690 030000ea
loc_0203F694:
    bl       strlen_0201E9F8          @ 0203F694 d77cffeb
    lsl      r1, r0, #2               @ 0203F698 0011a0e1
    umull    r0, r2, r1, r6           @ 0203F69C 910682e0
    lsr      r2, r2, #1               @ 0203F6A0 a220a0e1
loc_0203F6A4:
    add      r0, r4, #2               @ 0203F6A4 020084e2
    add      r0, r0, r2               @ 0203F6A8 020080e0
    add      sb, sb, #1               @ 0203F6AC 019089e2
    cmp      sb, fp                   @ 0203F6B0 0b0059e1
    add      r8, r8, r0               @ 0203F6B4 008088e0
    blt      sub_0203F5C0             @ 0203F6B8 c0ffffba

@ ======================================================================
@ sub_0203F6BC  [arm]  addr=0x0203F6BC size=0x80  category=unknown
@   - References strings: "gpiSaveKeysToBuffer: buffer Out of memor" | "Out of memory."
@   - Calls: strlen_0201E9F8, sub_02035FB4, sub_02035E3C, sub_02044AEC, sub_02004F4C, sub_0203F894
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F6BC:
    .arm
    add      r5, sp, #0xc             @ 0203F6BC 0c508de2
    mov      r0, r5                   @ 0203F6C0 0500a0e1
    mov      r4, #3                   @ 0203F6C4 0340a0e3
    bl       strlen_0201E9F8          @ 0203F6C8 ca7cffeb
    add      r0, r8, r0               @ 0203F6CC 000088e0
    add      r0, r0, #1               @ 0203F6D0 010080e2
    bl       sub_02035FB4             @ 0203F6D4 36daffeb
    ldr      r1, [sp, #4]             @ 0203F6D8 04109de5
    cmp      r0, #0                   @ 0203F6DC 000050e3
    str      r0, [r1]                 @ 0203F6E0 000081e5
    bne      loc_0203F718             @ 0203F6E4 0b00001a
    mov      r4, #1                   @ 0203F6E8 0140a0e3
    ldr      r3, [pc, #0x1b4]         @ 0203F6EC b4319fe5 | string "gpiSaveKeysToBuffer: buffer Out of memory."
    mov      r0, r4                   @ 0203F6F0 0400a0e1
    mov      r2, r4                   @ 0203F6F4 0420a0e1
    mov      r1, #2                   @ 0203F6F8 0210a0e3
    bl       sub_02035E3C             @ 0203F6FC ced9ffeb
    ldr      r1, [pc, #0x1a4]         @ 0203F700 a4119fe5 | string "Out of memory."
    ldr      r0, [sp]                 @ 0203F704 00009de5
    bl       sub_02044AEC             @ 0203F708 f71400eb
    add      sp, sp, #0x4c            @ 0203F70C 4cd08de2
    mov      r0, r4                   @ 0203F710 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203F714 f08fbde8
loc_0203F718:
    mov      r1, r5                   @ 0203F718 0510a0e1
    bl       sub_02004F4C             @ 0203F71C 0a16ffeb
    ldr      r1, [sp, #4]             @ 0203F720 04109de5
    cmp      fp, #0                   @ 0203F724 00005be3
    ldr      r1, [r1]                 @ 0203F728 001091e5
    mov      sl, #0                   @ 0203F72C 00a0a0e3
    add      r7, r1, r0               @ 0203F730 007081e0
    ble      sub_0203F894             @ 0203F734 560000da
    ldr      r5, [pc, #0x164]         @ 0203F738 64519fe5

@ ======================================================================
@ sub_0203F73C  [arm]  addr=0x0203F73C size=0x158  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02033BF8, memcpy_0201EB2C, strlen_0201E9F8, sub_02035C48, sub_0203F73C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F73C:
    .arm
    ldr      r0, [sp, #8]             @ 0203F73C 08009de5
    mov      r1, sl                   @ 0203F740 0a10a0e1
    ldr      r0, [r0, #0x3b4]         @ 0203F744 b40390e5
    bl       sub_02033BF8             @ 0203F748 2ad1ffeb
    mov      r8, r0                   @ 0203F74C 0080a0e1
    ldr      r1, [pc, #0x158]         @ 0203F750 58119fe5 | ptr 0x0214D734
    mov      r0, r7                   @ 0203F754 0700a0e1
    bl       memcpy_0201EB2C          @ 0203F758 f37cffeb
    ldr      r6, [r8]                 @ 0203F75C 006098e5
    add      r7, r7, #1               @ 0203F760 017087e2
    mov      r0, r6                   @ 0203F764 0600a0e1
    bl       strlen_0201E9F8          @ 0203F768 a27cffeb
    mov      r2, r0                   @ 0203F76C 0020a0e1
    mov      r0, r6                   @ 0203F770 0600a0e1
    mov      r1, r7                   @ 0203F774 0710a0e1
    mov      r3, #2                   @ 0203F778 0230a0e3
    bl       sub_02035C48             @ 0203F77C 31d9ffeb
    ldr      sb, [r8]                 @ 0203F780 009098e5
    mov      r0, sb                   @ 0203F784 0900a0e1
    bl       strlen_0201E9F8          @ 0203F788 9a7cffeb
    umull    r1, r2, r0, r5           @ 0203F78C 901582e0
    lsr      r2, r2, #1               @ 0203F790 a220a0e1
    umull    r1, r2, r4, r2           @ 0203F794 941282e0
    subs     r2, r0, r1               @ 0203F798 012050e0
    mov      r0, sb                   @ 0203F79C 0900a0e1
    beq      loc_0203F7DC             @ 0203F7A0 0d00000a
    bl       strlen_0201E9F8          @ 0203F7A4 937cffeb
    mov      r6, r0                   @ 0203F7A8 0060a0e1
    mov      r0, sb                   @ 0203F7AC 0900a0e1
    bl       strlen_0201E9F8          @ 0203F7B0 907cffeb
    lsl      r1, r0, #2               @ 0203F7B4 0011a0e1
    umull    r0, r2, r1, r5           @ 0203F7B8 910582e0
    umull    r0, r1, r6, r5           @ 0203F7BC 960581e0
    lsr      r1, r1, #1               @ 0203F7C0 a110a0e1
    umull    r0, r1, r4, r1           @ 0203F7C4 940181e0
    sub      r1, r6, r0               @ 0203F7C8 001046e0
    rsb      r0, r1, #4               @ 0203F7CC 040061e2
    add      r0, r0, r2, lsr #1       @ 0203F7D0 a20080e0
    add      r7, r7, r0               @ 0203F7D4 007087e0
    b        loc_0203F7EC             @ 0203F7D8 030000ea
loc_0203F7DC:
    bl       strlen_0201E9F8          @ 0203F7DC 857cffeb
    lsl      r1, r0, #2               @ 0203F7E0 0011a0e1
    umull    r0, r2, r1, r5           @ 0203F7E4 910582e0
    add      r7, r7, r2, lsr #1       @ 0203F7E8 a27087e0
loc_0203F7EC:
    ldr      r1, [pc, #0xbc]          @ 0203F7EC bc109fe5 | ptr 0x0214D734
    mov      r0, r7                   @ 0203F7F0 0700a0e1
    bl       memcpy_0201EB2C          @ 0203F7F4 cc7cffeb
    ldr      r6, [r8, #4]             @ 0203F7F8 046098e5
    add      r7, r7, #1               @ 0203F7FC 017087e2
    mov      r0, r6                   @ 0203F800 0600a0e1
    bl       strlen_0201E9F8          @ 0203F804 7b7cffeb
    mov      r2, r0                   @ 0203F808 0020a0e1
    mov      r0, r6                   @ 0203F80C 0600a0e1
    mov      r1, r7                   @ 0203F810 0710a0e1
    mov      r3, #2                   @ 0203F814 0230a0e3
    bl       sub_02035C48             @ 0203F818 0ad9ffeb
    ldr      r8, [r8, #4]             @ 0203F81C 048098e5
    mov      r0, r8                   @ 0203F820 0800a0e1
    bl       strlen_0201E9F8          @ 0203F824 737cffeb
    umull    r1, r2, r0, r5           @ 0203F828 901582e0
    lsr      r2, r2, #1               @ 0203F82C a220a0e1
    umull    r1, r2, r4, r2           @ 0203F830 941282e0
    subs     r2, r0, r1               @ 0203F834 012050e0
    mov      r0, r8                   @ 0203F838 0800a0e1
    beq      loc_0203F878             @ 0203F83C 0d00000a
    bl       strlen_0201E9F8          @ 0203F840 6c7cffeb
    mov      r6, r0                   @ 0203F844 0060a0e1
    mov      r0, r8                   @ 0203F848 0800a0e1
    bl       strlen_0201E9F8          @ 0203F84C 697cffeb
    lsl      r1, r0, #2               @ 0203F850 0011a0e1
    umull    r0, r2, r1, r5           @ 0203F854 910582e0
    umull    r0, r1, r6, r5           @ 0203F858 960581e0
    lsr      r1, r1, #1               @ 0203F85C a110a0e1
    umull    r0, r1, r4, r1           @ 0203F860 940181e0
    sub      r1, r6, r0               @ 0203F864 001046e0
    rsb      r0, r1, #4               @ 0203F868 040061e2
    add      r0, r0, r2, lsr #1       @ 0203F86C a20080e0
    add      r7, r7, r0               @ 0203F870 007087e0
    b        loc_0203F888             @ 0203F874 030000ea
loc_0203F878:
    bl       strlen_0201E9F8          @ 0203F878 5e7cffeb
    lsl      r1, r0, #2               @ 0203F87C 0011a0e1
    umull    r0, r2, r1, r5           @ 0203F880 910582e0
    add      r7, r7, r2, lsr #1       @ 0203F884 a27087e0
loc_0203F888:
    add      sl, sl, #1               @ 0203F888 01a08ae2
    cmp      sl, fp                   @ 0203F88C 0b005ae1
    blt      sub_0203F73C             @ 0203F890 a9ffffba

@ ======================================================================
@ sub_0203F894  [arm]  addr=0x0203F894 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203F894:
    .arm
    mov      r0, #0                   @ 0203F894 0000a0e3
    add      sp, sp, #0x4c            @ 0203F898 4cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0203F89C f08fbde8
    .word    0x0214D6FC          @ 0203F8A0 | ptr to string "\keys\%d"
    .word    0xAAAAAAAB          @ 0203F8A4
    .word    0x0214D708          @ 0203F8A8 | ptr to string "gpiSaveKeysToBuffer: buffer Out of memory."
    .word    0x0214D6C4          @ 0203F8AC | ptr to string "Out of memory."
    .word    0x0214D734          @ 0203F8B0

@ ======================================================================
@ sub_0203F8B4  [arm]  addr=0x0203F8B4 size=0x38C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0203F8B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0203F8B4 f8432de9
    sub      sp, sp, #0x10            @ 0203F8B8 10d04de2
    mov      r7, r1                   @ 0203F8BC 0170a0e1
    ldr      r2, [r7, #0xc]           @ 0203F8C0 0c2097e5
    ldr      r1, [r7, #0x10]          @ 0203F8C4 101097e5
    mov      r8, r0                   @ 0203F8C8 0080a0e1
    str      r2, [sp, #8]             @ 0203F8CC 08208de5
    str      r1, [sp, #0xc]           @ 0203F8D0 0c108de5
    cmp      r2, #0                   @ 0203F8D4 000052e3
    ldr      r6, [r8]                 @ 0203F8D8 006098e5
    mov      r4, #0                   @ 0203F8DC 0040a0e3
    add      r5, sp, #8               @ 0203F8E0 08508de2
    beq      loc_0203FC2C             @ 0203F8E4 d000000a
    ldr      r0, [r7]                 @ 0203F8E8 000097e5
    cmp      r0, #6                   @ 0203F8EC 060050e3
    addls    pc, pc, r0, lsl #2       @ 0203F8F0 00f18f90
    b        loc_0203FC2C             @ 0203F8F4 cc0000ea
    .word    0xEA000005          @ 0203F8F8
    .word    0xEA000025          @ 0203F8FC
    .word    0xEA00005E          @ 0203F900
    .word    0xEA000077          @ 0203F904
    .word    0xEA000096          @ 0203F908
    .word    0xEA00003E          @ 0203F90C
    .word    0xEA0000AD          @ 0203F910
    .word    0xE3A09020          @ 0203F914
    .word    0xE1A00009          @ 0203F918
    .word    0xEBFFD9A4          @ 0203F91C
    .word    0xE1B05000          @ 0203F920
    .word    0x1A000005          @ 0203F924
    .word    0xE59F1308          @ 0203F928
    .word    0xE1A00008          @ 0203F92C
    .word    0xEB00146D          @ 0203F930
    .word    0xE28DD010          @ 0203F934
    .word    0xE3A00001          @ 0203F938
    .word    0xE8BD83F8          @ 0203F93C
    .word    0xE1A01004          @ 0203F940
    .word    0xE1A02009          @ 0203F944
    .word    0xEBFF7337          @ 0203F948
    .word    0xE597101C          @ 0203F94C
    .word    0xE59F02E4          @ 0203F950
    .word    0xE5851000          @ 0203F954
    .word    0xE59615B8          @ 0203F958
    .word    0xE1A03005          @ 0203F95C
    .word    0xE1510000          @ 0203F960
    .word    0x059601A0          @ 0203F964
    .word    0xE28D1008          @ 0203F968
    .word    0x05850004          @ 0203F96C
    .word    0x058641A0          @ 0203F970
    .word    0xE58D7000          @ 0203F974
    .word    0xE1A00008          @ 0203F978
    .word    0xE58D4004          @ 0203F97C
    .word    0xE8910006          @ 0203F980
    .word    0xEBFFF028          @ 0203F984
    .word    0xE3500000          @ 0203F988
    .word    0x0A0000A6          @ 0203F98C
    .word    0xE28DD010          @ 0203F990
    .word    0xE8BD83F8          @ 0203F994
    .word    0xE3A00008          @ 0203F998
    .word    0xEBFFD984          @ 0203F99C
    .word    0xE1B03000          @ 0203F9A0
    .word    0x1A000005          @ 0203F9A4
    .word    0xE59F1288          @ 0203F9A8
    .word    0xE1A00008          @ 0203F9AC
    .word    0xEB00144D          @ 0203F9B0
    .word    0xE28DD010          @ 0203F9B4
    .word    0xE3A00001          @ 0203F9B8
    .word    0xE8BD83F8          @ 0203F9BC
    .word    0xE5C34000          @ 0203F9C0
    .word    0xE5C34001          @ 0203F9C4
    .word    0xE5C34002          @ 0203F9C8
    .word    0xE5C34003          @ 0203F9CC
    .word    0xE5C34004          @ 0203F9D0
    .word    0xE5C34005          @ 0203F9D4
    .word    0xE5C34006          @ 0203F9D8
    .word    0xE597001C          @ 0203F9DC
    .word    0xE5C34007          @ 0203F9E0
    .word    0xE5830000          @ 0203F9E4
    .word    0xE58D7000          @ 0203F9E8
    .word    0xE1A00008          @ 0203F9EC
    .word    0xE58D4004          @ 0203F9F0
    .word    0xE8950006          @ 0203F9F4
    .word    0xEBFFF00B          @ 0203F9F8
    .word    0xE3500000          @ 0203F9FC
    .word    0x0A000089          @ 0203FA00
    .word    0xE28DD010          @ 0203FA04
    .word    0xE8BD83F8          @ 0203FA08
    .word    0xE3A00008          @ 0203FA0C
    .word    0xEBFFD967          @ 0203FA10
    .word    0xE1B03000          @ 0203FA14
    .word    0x1A000005          @ 0203FA18
    .word    0xE59F1214          @ 0203FA1C
    .word    0xE1A00008          @ 0203FA20
    .word    0xEB001430          @ 0203FA24
    .word    0xE28DD010          @ 0203FA28
    .word    0xE3A00001          @ 0203FA2C
    .word    0xE8BD83F8          @ 0203FA30
    .word    0xE5C34000          @ 0203FA34
    .word    0xE5C34001          @ 0203FA38
    .word    0xE5C34002          @ 0203FA3C
    .word    0xE5C34003          @ 0203FA40
    .word    0xE5C34004          @ 0203FA44
    .word    0xE5C34005          @ 0203FA48
    .word    0xE5C34006          @ 0203FA4C
    .word    0xE597001C          @ 0203FA50
    .word    0xE5C34007          @ 0203FA54
    .word    0xE5830000          @ 0203FA58
    .word    0xE58D7000          @ 0203FA5C
    .word    0xE1A00008          @ 0203FA60
    .word    0xE58D4004          @ 0203FA64
    .word    0xE8950006          @ 0203FA68
    .word    0xEBFFEFEE          @ 0203FA6C
    .word    0xE3500000          @ 0203FA70
    .word    0x0A00006C          @ 0203FA74
    .word    0xE28DD010          @ 0203FA78
    .word    0xE8BD83F8          @ 0203FA7C
    .word    0xE3A09F81          @ 0203FA80
    .word    0xE1A00009          @ 0203FA84
    .word    0xEBFFD949          @ 0203FA88
    .word    0xE1B06000          @ 0203FA8C
    .word    0x1A000005          @ 0203FA90
    .word    0xE59F119C          @ 0203FA94
    .word    0xE1A00008          @ 0203FA98
    .word    0xEB001412          @ 0203FA9C
    .word    0xE28DD010          @ 0203FAA0
    .word    0xE3A00001          @ 0203FAA4
    .word    0xE8BD83F8          @ 0203FAA8
    .word    0xE1A01004          @ 0203FAAC
    .word    0xE1A02009          @ 0203FAB0
    .word    0xEBFF72DC          @ 0203FAB4
    .word    0xE597101C          @ 0203FAB8
    .word    0xE1A00008          @ 0203FABC
    .word    0xE5861000          @ 0203FAC0
    .word    0xE58D7000          @ 0203FAC4
    .word    0xE1A03006          @ 0203FAC8
    .word    0xE58D4004          @ 0203FACC
    .word    0xE8950006          @ 0203FAD0
    .word    0xEBFFEFD4          @ 0203FAD4
    .word    0xE3500000          @ 0203FAD8
    .word    0x0A000052          @ 0203FADC
    .word    0xE28DD010          @ 0203FAE0
    .word    0xE8BD83F8          @ 0203FAE4
    .word    0xE3A00010          @ 0203FAE8
    .word    0xEBFFD930          @ 0203FAEC
    .word    0xE1B03000          @ 0203FAF0
    .word    0x1A000005          @ 0203FAF4
    .word    0xE59F1138          @ 0203FAF8
    .word    0xE1A00008          @ 0203FAFC
    .word    0xEB0013F9          @ 0203FB00
    .word    0xE28DD010          @ 0203FB04
    .word    0xE3A00001          @ 0203FB08
    .word    0xE8BD83F8          @ 0203FB0C
    .word    0xE1A01003          @ 0203FB10
    .word    0xE3A00004          @ 0203FB14
    .word    0xE5C14000          @ 0203FB18
    .word    0xE5C14001          @ 0203FB1C
    .word    0xE5C14002          @ 0203FB20
    .word    0xE5C14003          @ 0203FB24
    .word    0xE2811004          @ 0203FB28
    .word    0xE2500001          @ 0203FB2C
    .word    0x1AFFFFF8          @ 0203FB30
    .word    0xE597001C          @ 0203FB34
    .word    0xE28D1008          @ 0203FB38
    .word    0xE5830000          @ 0203FB3C
    .word    0xE583400C          @ 0203FB40
    .word    0xE58D7000          @ 0203FB44
    .word    0xE1A00008          @ 0203FB48
    .word    0xE58D4004          @ 0203FB4C
    .word    0xE8910006          @ 0203FB50
    .word    0xEBFFEFB4          @ 0203FB54
    .word    0xE3500000          @ 0203FB58
    .word    0x0A000032          @ 0203FB5C
    .word    0xE28DD010          @ 0203FB60
    .word    0xE8BD83F8          @ 0203FB64
    .word    0xE3A00004          @ 0203FB68
    .word    0xEBFFD910          @ 0203FB6C
    .word    0xE1B03000          @ 0203FB70
    .word    0x1A000005          @ 0203FB74
    .word    0xE59F10B8          @ 0203FB78
    .word    0xE1A00008          @ 0203FB7C
    .word    0xEB0013D9          @ 0203FB80
    .word    0xE28DD010          @ 0203FB84
    .word    0xE3A00001          @ 0203FB88
    .word    0xE8BD83F8          @ 0203FB8C
    .word    0xE5C34000          @ 0203FB90
    .word    0xE5C34001          @ 0203FB94
    .word    0xE5C34002          @ 0203FB98
    .word    0xE597001C          @ 0203FB9C
    .word    0xE5C34003          @ 0203FBA0
    .word    0xE5830000          @ 0203FBA4
    .word    0xE58D7000          @ 0203FBA8
    .word    0xE1A00008          @ 0203FBAC
    .word    0xE58D4004          @ 0203FBB0
    .word    0xE8950006          @ 0203FBB4
    .word    0xEBFFEF9B          @ 0203FBB8
    .word    0xE3500000          @ 0203FBBC
    .word    0x0A000019          @ 0203FBC0
    .word    0xE28DD010          @ 0203FBC4
    .word    0xE8BD83F8          @ 0203FBC8
    .word    0xE3A00004          @ 0203FBCC
    .word    0xEBFFD8F7          @ 0203FBD0
    .word    0xE1B03000          @ 0203FBD4
    .word    0x1A000005          @ 0203FBD8
    .word    0xE59F1054          @ 0203FBDC
    .word    0xE1A00008          @ 0203FBE0
    .word    0xEB0013C0          @ 0203FBE4
    .word    0xE28DD010          @ 0203FBE8
    .word    0xE3A00001          @ 0203FBEC
    .word    0xE8BD83F8          @ 0203FBF0
    .word    0xE5C34000          @ 0203FBF4
    .word    0xE5C34001          @ 0203FBF8
    .word    0xE5C34002          @ 0203FBFC
    .word    0xE597001C          @ 0203FC00
    .word    0xE5C34003          @ 0203FC04
    .word    0xE5830000          @ 0203FC08
    .word    0xE58D7000          @ 0203FC0C
    .word    0xE1A00008          @ 0203FC10
    .word    0xE58D4004          @ 0203FC14
    .word    0xE8950006          @ 0203FC18
    .word    0xEBFFEF82          @ 0203FC1C
    .word    0xE3500000          @ 0203FC20
    .word    0x128DD010          @ 0203FC24
    .word    0x18BD83F8          @ 0203FC28
loc_0203FC2C:
    mov      r0, #0                   @ 0203FC2C 0000a0e3
    add      sp, sp, #0x10            @ 0203FC30 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0203FC34 f883bde8
    .word    0x0214D738          @ 0203FC38 | ptr to string "Out of memory."
    .word    0x00000201          @ 0203FC3C

@ ======================================================================
@ sub_0203FC40  [arm]  addr=0x0203FC40 size=0xB8  category=unknown
@   - References strings: "Out of memory."
@   - Calls: sub_02035FB4, sub_02044AEC
@   - Called from 4 known site(s)
@ ======================================================================
sub_0203FC40:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0203FC40 f0412de9
    mov      r8, r0                   @ 0203FC44 0080a0e1
    mov      r0, #0x24                @ 0203FC48 2400a0e3
    mov      r7, r1                   @ 0203FC4C 0170a0e1
    mov      r6, r2                   @ 0203FC50 0260a0e1
    mov      r5, r3                   @ 0203FC54 0350a0e1
    ldr      r4, [r8]                 @ 0203FC58 004098e5
    bl       sub_02035FB4             @ 0203FC5C d4d8ffeb
    cmp      r0, #0                   @ 0203FC60 000050e3
    bne      loc_0203FC7C             @ 0203FC64 0400001a
    ldr      r1, [pc, #0x84]          @ 0203FC68 84109fe5 | string "Out of memory."
    mov      r0, r8                   @ 0203FC6C 0800a0e1
    bl       sub_02044AEC             @ 0203FC70 9d1300eb
    mov      r0, #1                   @ 0203FC74 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0203FC78 f081bde8
loc_0203FC7C:
    str      r7, [r0]                 @ 0203FC7C 007080e5
    ldr      r1, [sp, #0x18]          @ 0203FC80 18109de5
    str      r6, [r0, #4]             @ 0203FC84 046080e5
    str      r1, [r0, #8]             @ 0203FC88 081080e5
    mov      r1, #0                   @ 0203FC8C 0010a0e3
    str      r1, [r0, #0x14]          @ 0203FC90 141080e5
    cmp      r7, #0                   @ 0203FC94 000057e3
    moveq    r1, #1                   @ 0203FC98 0110a003
    streq    r1, [r0, #0x18]          @ 0203FC9C 18108005
    beq      loc_0203FCC4             @ 0203FCA0 0700000a
    ldr      r2, [r4, #0x234]         @ 0203FCA4 342294e5
    add      r1, r2, #1               @ 0203FCA8 011082e2
    str      r1, [r4, #0x234]         @ 0203FCAC 341284e5
    str      r2, [r0, #0x18]          @ 0203FCB0 182080e5
    ldr      r1, [r4, #0x234]         @ 0203FCB4 341294e5
    cmp      r1, #2                   @ 0203FCB8 020051e3
    movlt    r1, #2                   @ 0203FCBC 0210a0b3
    strlt    r1, [r4, #0x234]         @ 0203FCC0 341284b5
    .thumb
loc_0203FCC4:
    adds     r0, #0                   @ 0203FCC4 0030
    b        loc_0204040A             @ 0203FCC6 a0e3
    .word    0xE59D201C          @ 0203FCC8
    .word    0xE580301C          @ 0203FCCC
    .word    0xE59D1020          @ 0203FCD0
    .word    0xE580200C          @ 0203FCD4
    .word    0xE5801010          @ 0203FCD8
    .word    0xE59415C4          @ 0203FCDC
    .word    0xE5801020          @ 0203FCE0
    .word    0xE58405C4          @ 0203FCE4
    .word    0xE5850000          @ 0203FCE8
    .word    0xE1A00003          @ 0203FCEC
    .word    0xE8BD81F0          @ 0203FCF0
    .word    0x0214D738          @ 0203FCF4 | ptr to string "Out of memory."

@ ======================================================================
@ sub_0203FCF8  [arm]  addr=0x0203FCF8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203532C, sub_02035318, sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0203FCF8:
    .arm
    push     {r4, r5, r6, lr}         @ 0203FCF8 70402de9
    mov      r4, r1                   @ 0203FCFC 0140a0e1
    ldr      r1, [r4]                 @ 0203FD00 001094e5
    ldr      r2, [r0]                 @ 0203FD04 002090e5
    cmp      r1, #3                   @ 0203FD08 030051e3
    bne      loc_0203FD50             @ 0203FD0C 0f00001a
    ldr      r0, [r2, #0x238]         @ 0203FD10 380292e5
    ldr      r6, [r4, #4]             @ 0203FD14 046094e5
    sub      r0, r0, #1               @ 0203FD18 010040e2
    str      r0, [r2, #0x238]         @ 0203FD1C 380282e5
    ldr      r0, [r6, #4]             @ 0203FD20 040096e5
    mov      r1, #2                   @ 0203FD24 0210a0e3
    bl       sub_0203532C             @ 0203FD28 7fd5ffeb
    ldr      r0, [r6, #4]             @ 0203FD2C 040096e5
    bl       sub_02035318             @ 0203FD30 78d5ffeb
    ldr      r0, [r6, #0x18]          @ 0203FD34 180096e5
    bl       sub_02035FE4             @ 0203FD38 a9d8ffeb
    mov      r5, #0                   @ 0203FD3C 0050a0e3
    str      r5, [r6, #0x18]          @ 0203FD40 185086e5
    ldr      r0, [r6, #8]             @ 0203FD44 080096e5
    bl       sub_02035FE4             @ 0203FD48 a5d8ffeb
    str      r5, [r6, #8]             @ 0203FD4C 085086e5
loc_0203FD50:
    ldr      r0, [r4, #4]             @ 0203FD50 040094e5
    bl       sub_02035FE4             @ 0203FD54 a2d8ffeb
    mov      r1, #0                   @ 0203FD58 0010a0e3
    mov      r0, r4                   @ 0203FD5C 0400a0e1
    str      r1, [r4, #4]             @ 0203FD60 041084e5
    bl       sub_02035FE4             @ 0203FD64 9ed8ffeb
    pop      {r4, r5, r6, pc}         @ 0203FD68 7080bde8

@ ======================================================================
@ sub_0203FD6C  [arm]  addr=0x0203FD6C size=0x50  category=unknown
@   - Contains a loop
@   - Calls: sub_0203FCF8
@   - Called from 11 known site(s)
@ ======================================================================
sub_0203FD6C:
    .arm
    push     {r3, lr}                 @ 0203FD6C 08402de9
    ldr      r3, [r0]                 @ 0203FD70 003090e5
    mov      ip, #0                   @ 0203FD74 00c0a0e3
    ldr      r2, [r3, #0x5c4]         @ 0203FD78 c42593e5
    cmp      r2, #0                   @ 0203FD7C 000052e3
    popeq    {r3, pc}                 @ 0203FD80 0880bd08
loc_0203FD84:
    cmp      r2, r1                   @ 0203FD84 010052e1
    bne      loc_0203FDA8             @ 0203FD88 0600001a
    cmp      ip, #0                   @ 0203FD8C 00005ce3
    ldreq    r2, [r2, #0x20]          @ 0203FD90 20209205
    streq    r2, [r3, #0x5c4]         @ 0203FD94 c4258305
    ldrne    r2, [r1, #0x20]          @ 0203FD98 20209115
    strne    r2, [ip, #0x20]          @ 0203FD9C 20208c15
    bl       sub_0203FCF8             @ 0203FDA0 d4ffffeb
    pop      {r3, pc}                 @ 0203FDA4 0880bde8
loc_0203FDA8:
    mov      ip, r2                   @ 0203FDA8 02c0a0e1
    ldr      r2, [r2, #0x20]          @ 0203FDAC 202092e5
    cmp      r2, #0                   @ 0203FDB0 000052e3
    bne      loc_0203FD84             @ 0203FDB4 f2ffff1a
    pop      {r3, pc}                 @ 0203FDB8 0880bde8

@ ======================================================================
@ memcpy_0203FDBC  [arm]  addr=0x0203FDBC size=0x4C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_0203FDBC:
    .arm
    ldr      r0, [r0]                 @ 0203FDBC 000090e5
    ldr      r3, [r0, #0x5c4]         @ 0203FDC0 c43590e5
    cmp      r3, #0                   @ 0203FDC4 000053e3
    beq      loc_0203FDF4             @ 0203FDC8 0900000a
loc_0203FDCC:
    ldr      r0, [r3, #0x18]          @ 0203FDCC 180093e5
    cmp      r0, r2                   @ 0203FDD0 020050e1
    bne      loc_0203FDE8             @ 0203FDD4 0300001a
    cmp      r1, #0                   @ 0203FDD8 000051e3
    strne    r3, [r1]                 @ 0203FDDC 00308115
    mov      r0, #1                   @ 0203FDE0 0100a0e3
    bx       lr                       @ 0203FDE4 1eff2fe1
loc_0203FDE8:
    ldr      r3, [r3, #0x20]          @ 0203FDE8 203093e5
    cmp      r3, #0                   @ 0203FDEC 000053e3
    bne      loc_0203FDCC             @ 0203FDF0 f5ffff1a
loc_0203FDF4:
    cmp      r1, #0                   @ 0203FDF4 000051e3
    movne    r0, #0                   @ 0203FDF8 0000a013
    strne    r0, [r1]                 @ 0203FDFC 00008115
    mov      r0, #0                   @ 0203FE00 0000a0e3
    bx       lr                       @ 0203FE04 1eff2fe1

@ ======================================================================
@ strlen_0203FE08  [arm]  addr=0x0203FE08 size=0x3C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_0203FE08:
    .arm
    ldr      r0, [r0]                 @ 0203FE08 000090e5
    ldr      r1, [r0, #0x5c4]         @ 0203FE0C c41590e5
    cmp      r1, #0                   @ 0203FE10 000051e3
    beq      loc_0203FE3C             @ 0203FE14 0800000a
loc_0203FE18:
    ldr      r0, [r1, #8]             @ 0203FE18 080091e5
    cmp      r0, #0                   @ 0203FE1C 000050e3
    ldrne    r0, [r1]                 @ 0203FE20 00009115
    cmpne    r0, #3                   @ 0203FE24 03005013
    movne    r0, #1                   @ 0203FE28 0100a013
    bxne     lr                       @ 0203FE2C 1eff2f11
    ldr      r1, [r1, #0x20]          @ 0203FE30 201091e5
    cmp      r1, #0                   @ 0203FE34 000051e3
    bne      loc_0203FE18             @ 0203FE38 f6ffff1a
loc_0203FE3C:
    mov      r0, #0                   @ 0203FE3C 0000a0e3
    bx       lr                       @ 0203FE40 1eff2fe1

@ ======================================================================
@ format_0203FE44  [arm]  addr=0x0203FE44 size=0x98  category=format
@   - References strings: "gpiProcessOperation was passed an operat"
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
format_0203FE44:
    .arm
    push     {r3, r4, r5, lr}         @ 0203FE44 38402de9
    mov      r5, r1                   @ 0203FE48 0150a0e1
    ldr      ip, [r5]                 @ 0203FE4C 00c095e5
    mov      r4, #0                   @ 0203FE50 0040a0e3
    cmp      ip, #6                   @ 0203FE54 06005ce3
    addls    pc, pc, ip, lsl #2       @ 0203FE58 0cf18f90
    b        loc_0203FEB0             @ 0203FE5C 130000ea
    .word    0xEA000005          @ 0203FE60
    .word    0xEA000007          @ 0203FE64
    .word    0xEA00000A          @ 0203FE68
    .word    0xEA00000F          @ 0203FE6C
    .word    0xEA00000A          @ 0203FE70
    .word    0xEA000005          @ 0203FE74
    .word    0xEA00000A          @ 0203FE78
    .word    0xEBFFF30D          @ 0203FE7C
    .word    0xE1A04000          @ 0203FE80
    .word    0xEA00000F          @ 0203FE84
    .word    0xEB000600          @ 0203FE88
    .word    0xEAFFFFFB          @ 0203FE8C
    .word    0xEB000697          @ 0203FE90
    .word    0xEAFFFFF9          @ 0203FE94
    .word    0xEBFFF68F          @ 0203FE98
    .word    0xEAFFFFF7          @ 0203FE9C
    .word    0xEB001183          @ 0203FEA0
    .word    0xEAFFFFF5          @ 0203FEA4
    .word    0xEB0011C5          @ 0203FEA8
    .word    0xEAFFFFF3          @ 0203FEAC
loc_0203FEB0:
    mov      r0, #1                   @ 0203FEB0 0100a0e3
    ldr      r3, [pc, #0x1c]          @ 0203FEB4 1c309fe5 | string "gpiProcessOperation was passed an operation with"
    mov      r2, r0                   @ 0203FEB8 0020a0e1
    mov      r1, #4                   @ 0203FEBC 0410a0e3
    str      ip, [sp]                 @ 0203FEC0 00c08de5
    bl       sub_02035E3C             @ 0203FEC4 dcd7ffeb
    cmp      r4, #0                   @ 0203FEC8 000054e3
    strne    r4, [r5, #0x1c]          @ 0203FECC 1c408515
    mov      r0, r4                   @ 0203FED0 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0203FED4 3880bde8
    .word    0x0214D748          @ 0203FED8 | ptr to string "gpiProcessOperation was passed an operation with"

@ ======================================================================
@ wifi_net_0203FEDC  [arm]  addr=0x0203FEDC size=0x2F4  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020401D0, wifi_net_0203B6AC
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0203FEDC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0203FEDC f8412de9
    sub      sp, sp, #0x14            @ 0203FEE0 14d04de2
    mov      r8, r0                   @ 0203FEE4 0080a0e1
    ldr      r5, [r8]                 @ 0203FEE8 005098e5
    movs     r7, r1                   @ 0203FEEC 0170b0e1
    mov      r4, #0                   @ 0203FEF0 0040a0e3
    addeq    sp, sp, #0x14            @ 0203FEF4 14d08d02
    mov      r1, r4                   @ 0203FEF8 0410a0e1
    moveq    r0, #3                   @ 0203FEFC 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0203FF00 f881bd08
    ldr      r0, [r7]                 @ 0203FF04 000097e5
    cmp      r0, #0x6a                @ 0203FF08 6a0050e3
    cmpne    r0, #0x64                @ 0203FF0C 64005013
    addeq    sp, sp, #0x14            @ 0203FF10 14d08d02
    moveq    r0, #3                   @ 0203FF14 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 0203FF18 f881bd08
    sub      r0, r0, #0x65            @ 0203FF1C 650040e2
    cmp      r0, #3                   @ 0203FF20 030050e3
    addls    pc, pc, r0, lsl #2       @ 0203FF24 00f18f90
    b        loc_0204018C             @ 0203FF28 970000ea
    .word    0xEA000096          @ 0203FF2C
    .word    0xEA000001          @ 0203FF30
    .word    0xEA00000E          @ 0203FF34
    .word    0xEA000062          @ 0203FF38
    .word    0xE5974010          @ 0203FF3C
    .word    0xE59F3294          @ 0203FF40
    .word    0xE3A00001          @ 0203FF44
    .word    0xE3A01003          @ 0203FF48
    .word    0xE3A0201F          @ 0203FF4C
    .word    0xE58D4000          @ 0203FF50
    .word    0xEBFFD7B8          @ 0203FF54
    .word    0xE1A00008          @ 0203FF58
    .word    0xE1A01007          @ 0203FF5C
    .word    0xEB000383          @ 0203FF60
    .word    0xE3500000          @ 0203FF64
    .word    0x0A000087          @ 0203FF68
    .word    0xE28DD014          @ 0203FF6C
    .word    0xE8BD81F8          @ 0203FF70
    .word    0xE1D710BC          @ 0203FF74
    .word    0xE5970008          @ 0203FF78
    .word    0xE28D2008          @ 0203FF7C
    .word    0xEBFFDC03          @ 0203FF80
    .word    0xE59D0008          @ 0203FF84
    .word    0xE3500001          @ 0203FF88
    .word    0x1A00007E          @ 0203FF8C
    .word    0xE5971010          @ 0203FF90
    .word    0xE28D200C          @ 0203FF94
    .word    0xE1A00008          @ 0203FF98
    .word    0xE3A06001          @ 0203FF9C
    .word    0xEB000644          @ 0203FFA0
    .word    0xE3500000          @ 0203FFA4
    .word    0x1A000005          @ 0203FFA8
    .word    0xE59F122C          @ 0203FFAC
    .word    0xE1A00008          @ 0203FFB0
    .word    0xEB0012CC          @ 0203FFB4
    .word    0xE28DD014          @ 0203FFB8
    .word    0xE3A00003          @ 0203FFBC
    .word    0xE8BD81F8          @ 0203FFC0
    .word    0xE59F2218          @ 0203FFC4
    .word    0xE1A00008          @ 0203FFC8
    .word    0xE287102C          @ 0203FFCC
    .word    0xEBFFEC31          @ 0203FFD0
    .word    0xE59F220C          @ 0203FFD4
    .word    0xE1A00008          @ 0203FFD8
    .word    0xE287102C          @ 0203FFDC
    .word    0xEBFFEC2D          @ 0203FFE0
    .word    0xE59521A0          @ 0203FFE4
    .word    0xE1A00008          @ 0203FFE8
    .word    0xE287102C          @ 0203FFEC
    .word    0xEBFFEC35          @ 0203FFF0
    .word    0xE59F21F0          @ 0203FFF4
    .word    0xE1A00008          @ 0203FFF8
    .word    0xE287102C          @ 0203FFFC
    .word    0xEBFFEC25          @ 02040000
    .word    0xE1A00008          @ 02040004
    .word    0xE287102C          @ 02040008
    .word    0xE2852E11          @ 0204000C
    .word    0xEBFFEC21          @ 02040010
    .word    0xE59F21D4          @ 02040014
    .word    0xE1A00008          @ 02040018
    .word    0xE287102C          @ 0204001C
    .word    0xEBFFEC1D          @ 02040020
    .word    0xE59D200C          @ 02040024
    .word    0xE1A00008          @ 02040028
    .word    0xE592201C          @ 0204002C
    .word    0xE287102C          @ 02040030
    .word    0xEBFFEC18          @ 02040034
    .word    0xE59F21B4          @ 02040038
    .word    0xE1A00008          @ 0204003C
    .word    0xE287102C          @ 02040040
    .word    0xEBFFEC14          @ 02040044
    .word    0xE59515D4          @ 02040048
    .word    0xE3510000          @ 0204004C
    .word    0x0A00000B          @ 02040050
    .word    0xE5972010          @ 02040054
    .word    0xE5910010          @ 02040058
    .word    0xE1500002          @ 0204005C
    .word    0x1A000004          @ 02040060
    .word    0xE1510007          @ 02040064
    .word    0x0A000002          @ 02040068
    .word    0xE5910000          @ 0204006C
    .word    0xE3500067          @ 02040070
    .word    0xD1A06004          @ 02040074
    .word    0xE591104C          @ 02040078
    .word    0xE3510000          @ 0204007C
    .word    0x1AFFFFF4          @ 02040080
    .word    0xE3560000          @ 02040084
    .word    0x0A00000B          @ 02040088
    .word    0xE59D000C          @ 0204008C
    .word    0xE590001C          @ 02040090
    .word    0xEBFFD7D2          @ 02040094
    .word    0xE59D000C          @ 02040098
    .word    0xE580401C          @ 0204009C
    .word    0xE59D000C          @ 020400A0
    .word    0xEB0006EC          @ 020400A4
    .word    0xE3500000          @ 020400A8
    .word    0x0A000002          @ 020400AC
    .word    0xE59D100C          @ 020400B0
    .word    0xE1A00008          @ 020400B4
    .word    0xEB000660          @ 020400B8
    .word    0xE3A00068          @ 020400BC
    .word    0xE5870000          @ 020400C0
    .word    0xEA000030          @ 020400C4
    .word    0xE597001C          @ 020400C8
    .word    0xE3500000          @ 020400CC
    .word    0x0A000002          @ 020400D0
    .word    0xE59F1118          @ 020400D4
    .word    0xEBFF7AFF          @ 020400D8
    .word    0xE1A01000          @ 020400DC
    .word    0xE3510000          @ 020400E0
    .word    0x0A000028          @ 020400E4
    .word    0xE5C14000          @ 020400E8
    .word    0xE597501C          @ 020400EC
    .word    0xE59F1100          @ 020400F0
    .word    0xE1A00005          @ 020400F4
    .word    0xE3A02007          @ 020400F8
    .word    0xEBFF7ADB          @ 020400FC
    .word    0xE3500000          @ 02040100
    .word    0x1A000011          @ 02040104
    .word    0xE5970018          @ 02040108
    .word    0xE2800001          @ 0204010C
    .word    0xE5870018          @ 02040110
    .word    0xE3500001          @ 02040114
    .word    0xDA000005          @ 02040118
    .word    0xE59F10D8          @ 0204011C
    .word    0xE1A00008          @ 02040120
    .word    0xEB001270          @ 02040124
    .word    0xE28DD014          @ 02040128
    .word    0xE3A00003          @ 0204012C
    .word    0xE8BD81F8          @ 02040130
    .word    0xE1A00008          @ 02040134
    .word    0xE1A01007          @ 02040138
    .word    0xEB0002F2          @ 0204013C
    .word    0xE3500000          @ 02040140
    .word    0x0A00000D          @ 02040144
    .word    0xE28DD014          @ 02040148
    .word    0xE8BD81F8          @ 0204014C
    .word    0xE59F10A8          @ 02040150
    .word    0xE1A00005          @ 02040154
    .word    0xE3A02006          @ 02040158
    .word    0xEBFF7AC3          @ 0204015C
    .word    0xE3500000          @ 02040160
    .word    0x0A000005          @ 02040164
    .word    0xE59F1094          @ 02040168
    .word    0xE1A00008          @ 0204016C
    .word    0xEB00125D          @ 02040170
    .word    0xE28DD014          @ 02040174
    .word    0xE3A00003          @ 02040178
    .word    0xE8BD81F8          @ 0204017C
    .word    0xE3A00069          @ 02040180
    .word    0xE5870000          @ 02040184
    .word    0xE5874024          @ 02040188
loc_0204018C:
    ldr      r0, [r7, #0x34]          @ 0204018C 340097e5
    cmp      r0, #0                   @ 02040190 000050e3
    ble      sub_020401D0             @ 02040194 0d0000da
    add      r1, sp, #0x10            @ 02040198 10108de2
    mov      r0, #1                   @ 0204019C 0100a0e3
    str      r1, [sp]                 @ 020401A0 00108de5
    str      r0, [sp, #4]             @ 020401A4 04008de5
    ldrh     r2, [r7, #0xc]           @ 020401A8 bc20d7e1
    ldr      r1, [r7, #8]             @ 020401AC 081097e5
    mov      r0, r8                   @ 020401B0 0800a0e1
    add      r3, r7, #0x2c            @ 020401B4 2c3087e2
    bl       wifi_net_0203B6AC        @ 020401B8 3bedffeb
    ldr      r1, [sp, #0x10]          @ 020401BC 10109de5
    cmp      r1, #0                   @ 020401C0 000051e3
    cmpeq    r0, #0                   @ 020401C4 00005003
    movne    r0, #0x6a                @ 020401C8 6a00a013
    strne    r0, [r7]                 @ 020401CC 00008715

@ ======================================================================
@ sub_020401D0  [arm]  addr=0x020401D0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020401D0:
    .arm
    mov      r0, #0                   @ 020401D0 0000a0e3
    add      sp, sp, #0x14            @ 020401D4 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020401D8 f881bde8
    .word    0x0214D790          @ 020401DC | ptr to string "Got the peer signature for profileid: %d\n"
    .word    0x0214D7BC          @ 020401E0 | ptr to string "Error connecting to a peer."
    .word    0x0214D7D8          @ 020401E4 | ptr to string "\auth\"
    .word    0x0214D7E0          @ 020401E8 | ptr to string "\pid\"
    .word    0x0214D7E8          @ 020401EC | ptr to string "\nick\"
    .word    0x0214D7F0          @ 020401F0 | ptr to string "\sig\"
    .word    0x0214D7F8          @ 020401F4 | ptr to string "\final\"
    .word    0x0214D800          @ 020401F8 | ptr to string "\anack\"
    .word    0x0214D808          @ 020401FC | ptr to string "Error getting buddy authorization."
    .word    0x0214D82C          @ 02040200 | ptr to string "\aack\"
    .word    0x0214D834          @ 02040204 | ptr to string "Error parsing buddy message."

@ ======================================================================
@ format_02040208  [arm]  addr=0x02040208 size=0x240  category=format
@   - References strings: "\final\" | "\auth\" | "\pid\"
@   - Calls: wifi_net_02036F94, memcpy_0201ECDC, strlen_0201EC70, sub_020447D0, sub_020201C0, sub_02004F4C, strlen_0201E9F8, sub_02035298 ...
@   - Called from 1 known site(s)
@ ======================================================================
format_02040208:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02040208 f04f2de9
    sub      sp, sp, #0x184           @ 0204020C 61df4de2
    mov      r4, r1                   @ 02040210 0140a0e1
    ldr      r1, [r4]                 @ 02040214 001094e5
    mov      r5, r0                   @ 02040218 0050a0e1
    cmp      r1, #0x68                @ 0204021C 680051e3
    ldr      r6, [r5]                 @ 02040220 006095e5
    mov      r8, #0x6a                @ 02040224 6a80a0e3
    addne    sp, sp, #0x184           @ 02040228 61df8d12
    movne    r0, #3                   @ 0204022C 0300a013
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040230 f08fbd18
    ldrh     r1, [r4, #0xc]           @ 02040234 bc10d4e1
    ldr      r0, [r4, #8]             @ 02040238 080094e5
    add      r2, sp, #0xc             @ 0204023C 0c208de2
    bl       wifi_net_02036F94        @ 02040240 53dbffeb
    ldr      r0, [sp, #0xc]           @ 02040244 0c009de5
    cmp      r0, #3                   @ 02040248 030050e3
    addeq    sp, sp, #0x184           @ 0204024C 61df8d02
    streq    r8, [r4]                 @ 02040250 00808405
    moveq    r0, #0                   @ 02040254 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040258 f08fbd08
    ldr      sl, [pc, #0x1c4]         @ 0204025C c4a19fe5 | string "\final\"
    ldr      r0, [r4, #0x1c]          @ 02040260 1c0094e5
    mov      r1, sl                   @ 02040264 0a10a0e1
    bl       memcpy_0201ECDC          @ 02040268 9b7affeb
    cmp      r0, #0                   @ 0204026C 000050e3
    beq      loc_0204041C             @ 02040270 6900000a
    mov      sb, #0                   @ 02040274 0090a0e3
    strb     sb, [r0]                 @ 02040278 0090c0e5
    ldr      r7, [r4, #0x1c]          @ 0204027C 1c7094e5
    ldr      r1, [pc, #0x1a4]         @ 02040280 a4119fe5 | string "\auth\"
    mov      r0, r7                   @ 02040284 0700a0e1
    mov      r2, #6                   @ 02040288 0620a0e3
    bl       strlen_0201EC70          @ 0204028C 777affeb
    cmp      r0, #0                   @ 02040290 000050e3
    bne      loc_02040408             @ 02040294 5b00001a
    add      r8, sp, #0x71            @ 02040298 71808de2
    ldr      r1, [pc, #0x18c]         @ 0204029C 8c119fe5 | string "\pid\"
    mov      r0, r7                   @ 020402A0 0700a0e1
    mov      r2, r8                   @ 020402A4 0820a0e1
    mov      r3, #0x10                @ 020402A8 1030a0e3
    bl       sub_020447D0             @ 020402AC 471100eb
    cmp      r0, #0                   @ 020402B0 000050e3
    moveq    r1, #0x6a                @ 020402B4 6a10a003
    addeq    sp, sp, #0x184           @ 020402B8 61df8d02
    moveq    r0, sb                   @ 020402BC 0900a001
    streq    r1, [r4]                 @ 020402C0 00108405
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020402C4 f08fbd08
    mov      r0, r8                   @ 020402C8 0800a0e1
    bl       sub_020201C0             @ 020402CC bb7fffeb
    mov      r8, r0                   @ 020402D0 0080a0e1
    ldr      r0, [r4, #0x1c]          @ 020402D4 1c0094e5
    ldr      r1, [pc, #0x154]         @ 020402D8 54119fe5 | string "\nick\"
    add      r2, sp, #0x52            @ 020402DC 52208de2
    mov      r3, #0x1f                @ 020402E0 1f30a0e3
    bl       sub_020447D0             @ 020402E4 391100eb
    cmp      r0, #0                   @ 020402E8 000050e3
    moveq    r1, #0x6a                @ 020402EC 6a10a003
    addeq    sp, sp, #0x184           @ 020402F0 61df8d02
    moveq    r0, sb                   @ 020402F4 0900a001
    streq    r1, [r4]                 @ 020402F8 00108405
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020402FC f08fbd08
    add      fp, sp, #0x31            @ 02040300 31b08de2
    ldr      r0, [r4, #0x1c]          @ 02040304 1c0094e5
    ldr      r1, [pc, #0x128]         @ 02040308 28119fe5 | string "\sig\"
    mov      r2, fp                   @ 0204030C 0b20a0e1
    mov      r3, #0x21                @ 02040310 2130a0e3
    bl       sub_020447D0             @ 02040314 2d1100eb
    cmp      r0, #0                   @ 02040318 000050e3
    moveq    r1, #0x6a                @ 0204031C 6a10a003
    addeq    sp, sp, #0x184           @ 02040320 61df8d02
    moveq    r0, sb                   @ 02040324 0900a001
    streq    r1, [r4]                 @ 02040328 00108405
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204032C f08fbd08
    str      r8, [sp]                 @ 02040330 00808de5
    add      r7, sp, #0x81            @ 02040334 81708de2
    add      r2, r6, #0x77            @ 02040338 772086e2
    ldr      r3, [r6, #0x1a0]         @ 0204033C a03196e5
    ldr      r1, [pc, #0xf4]          @ 02040340 f4109fe5 | string "%s%d%d"
    mov      r0, r7                   @ 02040344 0700a0e1
    add      r2, r2, #0x100           @ 02040348 012c82e2
    bl       sub_02004F4C             @ 0204034C fe12ffeb
    mov      r0, r7                   @ 02040350 0700a0e1
    bl       strlen_0201E9F8          @ 02040354 a779ffeb
    add      r6, sp, #0x10            @ 02040358 10608de2
    mov      r1, r0                   @ 0204035C 0010a0e1
    mov      r0, r7                   @ 02040360 0700a0e1
    mov      r2, r6                   @ 02040364 0620a0e1
    bl       sub_02035298             @ 02040368 cad3ffeb
    mov      r0, fp                   @ 0204036C 0b00a0e1
    mov      r1, r6                   @ 02040370 0610a0e1
    bl       sub_0201EB5C             @ 02040374 f879ffeb
    cmp      r0, #0                   @ 02040378 000050e3
    beq      loc_020403D8             @ 0204037C 1500000a
    ldr      r2, [pc, #0xb8]          @ 02040380 b8209fe5 | string "\anack\"
    mov      r0, r5                   @ 02040384 0500a0e1
    add      r1, r4, #0x2c            @ 02040388 2c1084e2
    bl       sub_0203B09C             @ 0204038C 42ebffeb
    mov      r0, r5                   @ 02040390 0500a0e1
    mov      r2, sl                   @ 02040394 0a20a0e1
    add      r1, r4, #0x2c            @ 02040398 2c1084e2
    bl       sub_0203B09C             @ 0204039C 3eebffeb
    add      r1, sp, #8               @ 020403A0 08108de2
    mov      r0, #1                   @ 020403A4 0100a0e3
    str      r1, [sp]                 @ 020403A8 00108de5
    str      r0, [sp, #4]             @ 020403AC 04008de5
    ldrh     r2, [r4, #0xc]           @ 020403B0 bc20d4e1
    ldr      r1, [r4, #8]             @ 020403B4 081094e5
    mov      r0, r5                   @ 020403B8 0500a0e1
    add      r3, r4, #0x2c            @ 020403BC 2c3084e2
    bl       wifi_net_0203B6AC        @ 020403C0 b9ecffeb
    mov      r1, #0x6a                @ 020403C4 6a10a0e3
    add      sp, sp, #0x184           @ 020403C8 61df8de2
    mov      r0, sb                   @ 020403CC 0900a0e1
    str      r1, [r4]                 @ 020403D0 001084e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020403D4 f08fbde8
loc_020403D8:
    ldr      r2, [pc, #0x64]          @ 020403D8 64209fe5 | string "\aack\"
    mov      r0, r5                   @ 020403DC 0500a0e1
    add      r1, r4, #0x2c            @ 020403E0 2c1084e2
    bl       sub_0203B09C             @ 020403E4 2cebffeb
    mov      r0, r5                   @ 020403E8 0500a0e1
    mov      r2, sl                   @ 020403EC 0a20a0e1
    add      r1, r4, #0x2c            @ 020403F0 2c1084e2
    bl       sub_0203B09C             @ 020403F4 28ebffeb
    mov      r0, #0x69                @ 020403F8 6900a0e3
    str      r0, [r4]                 @ 020403FC 000084e5
    str      r8, [r4, #0x10]          @ 02040400 108084e5
    b        loc_02040418             @ 02040404 030000ea
loc_02040408:
    add      sp, sp, #0x184           @ 02040408 61df8de2
    mov      r0, sb                   @ 0204040C 0900a0e1
    str      r8, [r4]                 @ 02040410 008084e5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040414 f08fbde8
loc_02040418:
    str      sb, [r4, #0x24]          @ 02040418 249084e5
loc_0204041C:
    mov      r0, #0                   @ 0204041C 0000a0e3
    add      sp, sp, #0x184           @ 02040420 61df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040424 f08fbde8
    .word    0x0214D7F8          @ 02040428 | ptr to string "\final\"
    .word    0x0214D7D8          @ 0204042C | ptr to string "\auth\"
    .word    0x0214D7E0          @ 02040430 | ptr to string "\pid\"
    .word    0x0214D7E8          @ 02040434 | ptr to string "\nick\"
    .word    0x0214D7F0          @ 02040438 | ptr to string "\sig\"
    .word    0x0214D854          @ 0204043C | ptr to string "%s%d%d"
    .word    0x0214D800          @ 02040440 | ptr to string "\anack\"
    .word    0x0214D82C          @ 02040444 | ptr to string "\aack\"

@ ======================================================================
@ wifi_net_02040448  [arm]  addr=0x02040448 size=0xCC  category=wifi_net (inferred)
@   - Contains a loop
@   - Calls: thunk_02033BF0, sub_02033BF8, wifi_net_0203B6AC, sub_02033D6C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02040448:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02040448 f8412de9
    sub      sp, sp, #0xc             @ 0204044C 0cd04de2
    movs     r5, r1                   @ 02040450 0150b0e1
    mov      r6, r0                   @ 02040454 0060a0e1
    addeq    sp, sp, #0xc             @ 02040458 0cd08d02
    moveq    r0, #3                   @ 0204045C 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02040460 f881bd08
    ldr      r0, [r5, #0x34]          @ 02040464 340095e5
    cmp      r0, #0                   @ 02040468 000050e3
    addne    sp, sp, #0xc             @ 0204046C 0cd08d12
    movne    r0, #0                   @ 02040470 0000a013
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 02040474 f881bd18
    ldr      r0, [r5, #0x3c]          @ 02040478 3c0095e5
    bl       thunk_02033BF0           @ 0204047C dbcdffeb
    cmp      r0, #0                   @ 02040480 000050e3
    beq      loc_02040508             @ 02040484 1f00000a
    mov      r4, #0                   @ 02040488 0040a0e3
    add      r7, sp, #8               @ 0204048C 08708de2
loc_02040490:
    ldr      r0, [r5, #0x3c]          @ 02040490 3c0095e5
    mov      r1, r4                   @ 02040494 0410a0e1
    bl       sub_02033BF8             @ 02040498 d6cdffeb
    mov      r8, r0                   @ 0204049C 0080a0e1
    str      r7, [sp]                 @ 020404A0 00708de5
    str      r4, [sp, #4]             @ 020404A4 04408de5
    ldrh     r2, [r5, #0xc]           @ 020404A8 bc20d5e1
    ldr      r1, [r5, #8]             @ 020404AC 081095e5
    mov      r0, r6                   @ 020404B0 0600a0e1
    mov      r3, r8                   @ 020404B4 0830a0e1
    bl       wifi_net_0203B6AC        @ 020404B8 7becffeb
    ldr      r1, [sp, #8]             @ 020404BC 08109de5
    cmp      r1, #0                   @ 020404C0 000051e3
    cmpeq    r0, #0                   @ 020404C4 00005003
    movne    r0, #0x6a                @ 020404C8 6a00a013
    strne    r0, [r5]                 @ 020404CC 00008515
    addne    sp, sp, #0xc             @ 020404D0 0cd08d12
    movne    r0, #0                   @ 020404D4 0000a013
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 020404D8 f881bd18
    ldr      r1, [r8, #0xc]           @ 020404DC 0c1098e5
    ldr      r0, [r8, #8]             @ 020404E0 080098e5
    cmp      r1, r0                   @ 020404E4 000051e1
    bne      loc_02040508             @ 020404E8 0600001a
    ldr      r0, [r5, #0x3c]          @ 020404EC 3c0095e5
    mov      r1, r4                   @ 020404F0 0410a0e1
    bl       sub_02033D6C             @ 020404F4 1cceffeb
    ldr      r0, [r5, #0x3c]          @ 020404F8 3c0095e5
    bl       thunk_02033BF0           @ 020404FC bbcdffeb
    cmp      r0, #0                   @ 02040500 000050e3
    bne      loc_02040490             @ 02040504 e1ffff1a
loc_02040508:
    mov      r0, #0                   @ 02040508 0000a0e3
    add      sp, sp, #0xc             @ 0204050C 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02040510 f881bde8

@ ======================================================================
@ sub_02040514  [arm]  addr=0x02040514 size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_net_0203B6AC, wifi_net_02040448, sub_020405DC, timer_02035804
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040514:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02040514 f04f2de9
    sub      sp, sp, #0x2c            @ 02040518 2cd04de2
    mov      r7, r0                   @ 0204051C 0070a0e1
    ldr      r5, [r7]                 @ 02040520 005097e5
    movs     r6, r1                   @ 02040524 0160b0e1
    mov      sb, #0                   @ 02040528 0090a0e3
    addeq    sp, sp, #0x2c            @ 0204052C 2cd08d02
    moveq    r0, #3                   @ 02040530 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040534 f08fbd08
    ldr      r1, [r6, #0x34]          @ 02040538 341096e5
    cmp      r1, #0                   @ 0204053C 000051e3
    beq      loc_02040584             @ 02040540 0f00000a
    add      r2, sp, #0x24            @ 02040544 24208de2
    mov      r1, #1                   @ 02040548 0110a0e3
    str      r2, [sp]                 @ 0204054C 00208de5
    str      r1, [sp, #4]             @ 02040550 04108de5
    ldrh     r2, [r6, #0xc]           @ 02040554 bc20d6e1
    ldr      r1, [r6, #8]             @ 02040558 081096e5
    add      r3, r6, #0x2c            @ 0204055C 2c3086e2
    bl       wifi_net_0203B6AC        @ 02040560 51ecffeb
    ldr      r1, [sp, #0x24]          @ 02040564 24109de5
    cmp      r1, #0                   @ 02040568 000051e3
    cmpeq    r0, #0                   @ 0204056C 00005003
    movne    r0, #0x6a                @ 02040570 6a00a013
    strne    r0, [r6]                 @ 02040574 00008615
    addne    sp, sp, #0x2c            @ 02040578 2cd08d12
    movne    r0, #0                   @ 0204057C 0000a013
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040580 f08fbd18
loc_02040584:
    ldr      r0, [r6, #0x34]          @ 02040584 340096e5
    cmp      r0, #0                   @ 02040588 000050e3
    bne      loc_020405BC             @ 0204058C 0a00001a
    mov      r0, r7                   @ 02040590 0700a0e1
    mov      r1, r6                   @ 02040594 0610a0e1
    bl       wifi_net_02040448        @ 02040598 aaffffeb
    cmp      r0, #0                   @ 0204059C 000050e3
    addne    sp, sp, #0x2c            @ 020405A0 2cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020405A4 f08fbd18
    ldr      r0, [r6]                 @ 020405A8 000096e5
    cmp      r0, #0x6a                @ 020405AC 6a0050e3
    addeq    sp, sp, #0x2c            @ 020405B0 2cd08d02
    moveq    r0, #0                   @ 020405B4 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020405B8 f08fbd08
loc_020405BC:
    ldr      r0, [r6, #0x24]          @ 020405BC 240096e5
    cmp      r0, #0                   @ 020405C0 000050e3
    ble      sub_020405DC             @ 020405C4 040000da
    mov      r0, #0                   @ 020405C8 0000a0e3
    bl       timer_02035804           @ 020405CC 8cd4ffeb
    add      r0, r0, #0x710           @ 020405D0 710e80e2
    add      r0, r0, #0x2000          @ 020405D4 020a80e2
    str      r0, [r6, #0x14]          @ 020405D8 140086e5

@ ======================================================================
@ sub_020405DC  [arm]  addr=0x020405DC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203B814, sub_0204063C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020405DC:
    .arm
    mov      fp, #2                   @ 020405DC 02b0a0e3
    add      sl, sp, #0x1c            @ 020405E0 1ca08de2
    add      r4, sp, #0x10            @ 020405E4 10408de2
loc_020405E8:
    mov      r0, r7                   @ 020405E8 0700a0e1
    add      r1, r6, #0x1c            @ 020405EC 1c1086e2
    add      r2, sp, #0x18            @ 020405F0 18208de2
    add      r3, sp, #0x14            @ 020405F4 14308de2
    str      r4, [sp]                 @ 020405F8 00408de5
    bl       sub_0203B814             @ 020405FC 84ecffeb
    cmp      r0, #0                   @ 02040600 000050e3
    addne    sp, sp, #0x2c            @ 02040604 2cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040608 f08fbd18
    ldr      r2, [sp, #0x18]          @ 0204060C 18209de5
    cmp      r2, #0                   @ 02040610 000052e3
    beq      loc_02040844             @ 02040614 8a00000a
    ldr      r1, [sp, #0x14]          @ 02040618 14109de5
    cmp      r1, #0x69                @ 0204061C 690051e3
    bgt      loc_02040668             @ 02040620 100000ca
    cmp      r1, #0x68                @ 02040624 680051e3
    blt      sub_0204063C             @ 02040628 030000ba
    beq      loc_020407E0             @ 0204062C 6b00000a
    cmp      r1, #0x69                @ 02040630 690051e3
    beq      loc_020407FC             @ 02040634 7000000a
    b        wifi_net_02040838        @ 02040638 7e0000ea

@ ======================================================================
@ sub_0204063C  [arm]  addr=0x0204063C size=0x1FC  category=unknown
@   - References strings: "Out of memory."
@   - Calls: wifi_net_02040838, sub_02035FB4, sub_02044AEC, sub_02035838, timer_02035804, sub_0203BA2C, sub_0203A5F8, format_0203A764 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204063C:
    .arm
    cmp      r1, #5                   @ 0204063C 050051e3
    bgt      loc_0204065C             @ 02040640 050000ca
    cmp      r1, #1                   @ 02040644 010051e3
    blt      wifi_net_02040838        @ 02040648 7a0000ba
    beq      loc_020406AC             @ 0204064C 1600000a
    cmp      r1, #5                   @ 02040650 050051e3
    beq      loc_02040730             @ 02040654 3500000a
    b        wifi_net_02040838        @ 02040658 760000ea
loc_0204065C:
    cmp      r1, #0x66                @ 0204065C 660051e3
    beq      loc_020407C0             @ 02040660 5600000a
    b        wifi_net_02040838        @ 02040664 730000ea
loc_02040668:
    cmp      r1, #0xc9                @ 02040668 c90051e3
    bgt      loc_02040680             @ 0204066C 030000ca
    bge      loc_02040818             @ 02040670 680000aa
    cmp      r1, #0xc8                @ 02040674 c80051e3
    beq      loc_02040818             @ 02040678 6600000a
    b        wifi_net_02040838        @ 0204067C 6d0000ea
loc_02040680:
    sub      r0, r1, #0xca            @ 02040680 ca0041e2
    cmp      r0, #6                   @ 02040684 060050e3
    addls    pc, pc, r0, lsl #2       @ 02040688 00f18f90
    b        wifi_net_02040838        @ 0204068C 690000ea
    .word    0xEA000060          @ 02040690
    .word    0xEA00005F          @ 02040694
    .word    0xEA00005E          @ 02040698
    .word    0xEA00005D          @ 0204069C
    .word    0xEA00005C          @ 020406A0
    .word    0xEA00005B          @ 020406A4
    .word    0xEA00005A          @ 020406A8
loc_020406AC:
    ldr      r1, [r5, #0x1c0]         @ 020406AC c01195e5
    ldr      r0, [r5, #0x1c4]         @ 020406B0 c40195e5
    str      r1, [sp, #0x1c]          @ 020406B4 1c108de5
    str      r0, [sp, #0x20]          @ 020406B8 20008de5
    cmp      r1, #0                   @ 020406BC 000051e3
    beq      wifi_net_02040838        @ 020406C0 5c00000a
    mov      r0, #0xc                 @ 020406C4 0c00a0e3
    bl       sub_02035FB4             @ 020406C8 39d6ffeb
    movs     r8, r0                   @ 020406CC 0080b0e1
    bne      loc_020406EC             @ 020406D0 0500001a
    ldr      r1, [pc, #0x1a0]         @ 020406D4 a0119fe5 | string "Out of memory."
    mov      r0, r7                   @ 020406D8 0700a0e1
    bl       sub_02044AEC             @ 020406DC 021100eb
    add      sp, sp, #0x2c            @ 020406E0 2cd08de2
    mov      r0, #1                   @ 020406E4 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020406E8 f08fbde8
loc_020406EC:
    ldr      r0, [r6, #0x10]          @ 020406EC 100096e5
    str      r0, [r8]                 @ 020406F0 000088e5
    ldr      r0, [sp, #0x18]          @ 020406F4 18009de5
    bl       sub_02035838             @ 020406F8 4ed4ffeb
    str      r0, [r8, #8]             @ 020406FC 080088e5
    mov      r0, sb                   @ 02040700 0900a0e1
    bl       timer_02035804           @ 02040704 3ed4ffeb
    str      r0, [r8, #4]             @ 02040708 040088e5
    mov      r3, r8                   @ 0204070C 0830a0e1
    mov      r0, r7                   @ 02040710 0700a0e1
    stm      sp, {sb, fp}             @ 02040714 000a8de8
    ldm      sl, {r1, r2}             @ 02040718 06009ae8
    bl       sub_0203BA2C             @ 0204071C c2ecffeb
    cmp      r0, #0                   @ 02040720 000050e3
    beq      wifi_net_02040838        @ 02040724 4300000a
    add      sp, sp, #0x2c            @ 02040728 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204072C f08fbde8
loc_02040730:
    ldr      r1, [r5, #0x1c8]         @ 02040730 c81195e5
    ldr      r0, [r5, #0x1cc]         @ 02040734 cc0195e5
    str      r1, [sp, #8]             @ 02040738 08108de5
    str      r0, [sp, #0xc]           @ 0204073C 0c008de5
    cmp      r1, #0                   @ 02040740 000051e3
    beq      wifi_net_02040838        @ 02040744 3b00000a
    mov      r0, #0xc                 @ 02040748 0c00a0e3
    bl       sub_02035FB4             @ 0204074C 18d6ffeb
    movs     r8, r0                   @ 02040750 0080b0e1
    bne      loc_02040770             @ 02040754 0500001a
    ldr      r1, [pc, #0x11c]         @ 02040758 1c119fe5 | string "Out of memory."
    mov      r0, r7                   @ 0204075C 0700a0e1
    bl       sub_02044AEC             @ 02040760 e11000eb
    add      sp, sp, #0x2c            @ 02040764 2cd08de2
    mov      r0, #1                   @ 02040768 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204076C f08fbde8
loc_02040770:
    ldr      r0, [r6, #0x10]          @ 02040770 100096e5
    str      r0, [r8]                 @ 02040774 000088e5
    ldr      r0, [sp, #0x18]          @ 02040778 18009de5
    bl       sub_02035838             @ 0204077C 2dd4ffeb
    str      r0, [r8, #8]             @ 02040780 080088e5
    mov      r0, sb                   @ 02040784 0900a0e1
    bl       timer_02035804           @ 02040788 1dd4ffeb
    str      r0, [r8, #4]             @ 0204078C 040088e5
    add      r1, sp, #8               @ 02040790 08108de2
    str      sb, [sp]                 @ 02040794 00908de5
    mov      r0, #2                   @ 02040798 0200a0e3
    str      r0, [sp, #4]             @ 0204079C 04008de5
    mov      r3, r8                   @ 020407A0 0830a0e1
    mov      r0, r7                   @ 020407A4 0700a0e1
    ldm      r1, {r1, r2}             @ 020407A8 060091e8
    bl       sub_0203BA2C             @ 020407AC 9eecffeb
    cmp      r0, #0                   @ 020407B0 000050e3
    beq      wifi_net_02040838        @ 020407B4 1f00000a
    add      sp, sp, #0x2c            @ 020407B8 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020407BC f08fbde8
loc_020407C0:
    str      sb, [sp]                 @ 020407C0 00908de5
    str      sb, [sp, #4]             @ 020407C4 04908de5
    ldr      r1, [r6, #0x10]          @ 020407C8 101096e5
    ldr      r3, [pc, #0xac]          @ 020407CC ac309fe5 | ptr 0x0214D86C
    mov      r0, r7                   @ 020407D0 0700a0e1
    mov      r2, #0x67                @ 020407D4 6720a0e3
    bl       sub_0203A5F8             @ 020407D8 86e7ffeb
    b        wifi_net_02040838        @ 020407DC 150000ea
loc_020407E0:
    mov      r0, r7                   @ 020407E0 0700a0e1
    mov      r1, r6                   @ 020407E4 0610a0e1
    bl       format_0203A764          @ 020407E8 dde7ffeb
    cmp      r0, #0                   @ 020407EC 000050e3
    beq      wifi_net_02040838        @ 020407F0 1000000a
    add      sp, sp, #0x2c            @ 020407F4 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020407F8 f08fbde8
loc_020407FC:
    mov      r0, r7                   @ 020407FC 0700a0e1
    mov      r1, r6                   @ 02040800 0610a0e1
    bl       sub_0203A7F8             @ 02040804 fbe7ffeb
    cmp      r0, #0                   @ 02040808 000050e3
    beq      wifi_net_02040838        @ 0204080C 0900000a
    add      sp, sp, #0x2c            @ 02040810 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040814 f08fbde8
loc_02040818:
    str      r2, [sp]                 @ 02040818 00208de5
    mov      r2, r1                   @ 0204081C 0120a0e1
    ldr      r1, [sp, #0x10]          @ 02040820 10109de5
    mov      r0, r7                   @ 02040824 0700a0e1
    str      r1, [sp, #4]             @ 02040828 04108de5
    mov      r1, r6                   @ 0204082C 0610a0e1
    ldr      r3, [r6, #0x1c]          @ 02040830 1c3096e5
    bl       format_02044428          @ 02040834 fb0e00eb

@ ======================================================================
@ wifi_net_02040838  [arm]  addr=0x02040838 size=0x4C  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0203B958, wifi_net_02036F94
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02040838:
    .arm
    mov      r0, r7                   @ 02040838 0700a0e1
    add      r1, r6, #0x1c            @ 0204083C 1c1086e2
    bl       sub_0203B958             @ 02040840 44ecffeb
loc_02040844:
    ldr      r0, [sp, #0x18]          @ 02040844 18009de5
    cmp      r0, #0                   @ 02040848 000050e3
    bne      loc_020405E8             @ 0204084C 65ffff1a
    ldrh     r1, [r6, #0xc]           @ 02040850 bc10d6e1
    ldr      r0, [r6, #8]             @ 02040854 080096e5
    add      r2, sp, #0x28            @ 02040858 28208de2
    bl       wifi_net_02036F94        @ 0204085C ccd9ffeb
    ldr      r0, [sp, #0x28]          @ 02040860 28009de5
    cmp      r0, #3                   @ 02040864 030050e3
    moveq    r0, #0x6a                @ 02040868 6a00a003
    streq    r0, [r6]                 @ 0204086C 00008605
    mov      r0, #0                   @ 02040870 0000a0e3
    add      sp, sp, #0x2c            @ 02040874 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040878 f08fbde8
    .word    0x0214D85C          @ 0204087C | ptr to string "Out of memory."
    .word    0x0214D86C          @ 02040880

@ ======================================================================
@ sub_02040884  [arm]  addr=0x02040884 size=0xC8  category=unknown
@   - References strings: "Peer operation timed out"
@   - Calls: timer_020358B4, sub_0204094C, sub_02035FB4, sub_0203BA2C, sub_02035E3C, sub_0204142C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040884:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02040884 f84f2de9
    sub      sp, sp, #0x10            @ 02040888 10d04de2
    movs     sb, r1                   @ 0204088C 0190b0e1
    ldr      r8, [sb, #0x44]          @ 02040890 448099e5
    mov      sl, r0                   @ 02040894 00a0a0e1
    addeq    sp, sp, #0x10            @ 02040898 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204089C f88fbd08
    mov      r7, #0x10                @ 020408A0 1070a0e3
    mov      r6, #0                   @ 020408A4 0060a0e3
    add      r5, sp, #8               @ 020408A8 08508de2
    mov      r4, #1                   @ 020408AC 0140a0e3
    mov      fp, #4                   @ 020408B0 04b0a0e3
    b        loc_02040950             @ 020408B4 250000ea
loc_020408B8:
    ldr      r0, [r8]                 @ 020408B8 000098e5
    cmp      r0, #2                   @ 020408BC 020050e3
    beq      sub_0204094C             @ 020408C0 2100000a
    bl       timer_020358B4           @ 020408C4 fad3ffeb
    ldr      r1, [r8, #0x14]          @ 020408C8 141098e5
    cmp      r0, r1                   @ 020408CC 010050e1
    bls      sub_0204094C             @ 020408D0 1d00009a
    ldr      r0, [r8, #8]             @ 020408D4 080098e5
    cmp      r0, #0                   @ 020408D8 000050e3
    beq      sub_0204094C             @ 020408DC 1a00000a
    ldr      r0, [r8, #0x10]          @ 020408E0 100098e5
    cmp      r0, #0x68                @ 020408E4 680050e3
    bne      loc_0204092C             @ 020408E8 0f00001a
    mov      r0, r7                   @ 020408EC 0700a0e1
    bl       sub_02035FB4             @ 020408F0 afd5ffeb
    mov      r3, r0                   @ 020408F4 0030a0e1
    ldmib    r8, {r0, r1}             @ 020408F8 030098e9
    str      r6, [r3, #4]             @ 020408FC 046083e5
    str      r6, [r3, #0xc]           @ 02040900 0c6083e5
    str      r0, [sp, #0xc]           @ 02040904 0c008de5
    str      r6, [r3, #8]             @ 02040908 086083e5
    str      r1, [sp, #8]             @ 0204090C 08108de5
    ldr      r1, [sb, #0x10]          @ 02040910 101099e5
    mov      r0, sl                   @ 02040914 0a00a0e1
    str      r1, [r3]                 @ 02040918 001083e5
    str      r6, [sp]                 @ 0204091C 00608de5
    str      r6, [sp, #4]             @ 02040920 04608de5
    ldm      r5, {r1, r2}             @ 02040924 060095e8
loc_02040928:
    bl       sub_0203BA2C             @ 02040928 3fecffeb
loc_0204092C:
    ldr      r3, [pc, #0x3c]          @ 0204092C 3c309fe5 | string "Peer operation timed out"
    mov      r0, r4                   @ 02040930 0400a0e1
    mov      r1, fp                   @ 02040934 0b10a0e1
    mov      r2, #8                   @ 02040938 0820a0e3
    bl       sub_02035E3C             @ 0204093C 3ed5ffeb
    mov      r0, sb                   @ 02040940 0900a0e1
    mov      r1, r8                   @ 02040944 0810a0e1
    bl       sub_0204142C             @ 02040948 b70200eb

@ ======================================================================
@ sub_0204094C  [arm]  addr=0x0204094C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0204094C:
    .arm
    ldr      r8, [r8, #0xc]           @ 0204094C 0c8098e5
loc_02040950:
    cmp      r8, #0                   @ 02040950 000058e3
    addeq    sp, sp, #0x10            @ 02040954 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040958 f88fbd08
    ldr      r0, [sb, #0x48]          @ 0204095C 480099e5
    cmp      r8, r0                   @ 02040960 000058e1
    bne      loc_020408B8             @ 02040964 d3ffff1a
    add      sp, sp, #0x10            @ 02040968 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204096C f88fbde8
    .word    0x0214D870          @ 02040970 | ptr to string "Peer operation timed out"

@ ======================================================================
@ sub_02040974  [arm]  addr=0x02040974 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_net_0203FEDC, format_02040208, sub_02040514, sub_02040884
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040974:
    .arm
    push     {r4, r5, r6, lr}         @ 02040974 70402de9
    mov      r5, r1                   @ 02040978 0150a0e1
    ldr      r2, [r5]                 @ 0204097C 002095e5
    mov      r6, r0                   @ 02040980 0060a0e1
    cmp      r2, #0x64                @ 02040984 640052e3
    mov      r4, #0                   @ 02040988 0040a0e3
    moveq    r0, #3                   @ 0204098C 0300a003
    popeq    {r4, r5, r6, pc}         @ 02040990 7080bd08
    cmp      r2, #0x69                @ 02040994 690052e3
    beq      loc_020409B8             @ 02040998 0600000a
    ldr      r2, [r5, #4]             @ 0204099C 042095e5
    cmp      r2, #0                   @ 020409A0 000052e3
    beq      loc_020409B0             @ 020409A4 0100000a
    bl       wifi_net_0203FEDC        @ 020409A8 4bfdffeb
    b        loc_020409B4             @ 020409AC 000000ea
loc_020409B0:
    bl       format_02040208          @ 020409B0 14feffeb
loc_020409B4:
    mov      r4, r0                   @ 020409B4 0040a0e1
loc_020409B8:
    cmp      r4, #0                   @ 020409B8 000054e3
    ldreq    r0, [r5]                 @ 020409BC 00009505
    cmpeq    r0, #0x69                @ 020409C0 69005003
    bne      loc_020409E4             @ 020409C4 0600001a
    mov      r0, r6                   @ 020409C8 0600a0e1
    mov      r1, r5                   @ 020409CC 0510a0e1
    bl       sub_02040514             @ 020409D0 cffeffeb
    mov      r4, r0                   @ 020409D4 0040a0e1
    mov      r0, r6                   @ 020409D8 0600a0e1
    mov      r1, r5                   @ 020409DC 0510a0e1
    bl       sub_02040884             @ 020409E0 a7ffffeb
loc_020409E4:
    mov      r0, r4                   @ 020409E4 0400a0e1
    pop      {r4, r5, r6, pc}         @ 020409E8 7080bde8

@ ======================================================================
@ sub_020409EC  [arm]  addr=0x020409EC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_02033BA8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020409EC:
    .arm
    push     {r3, r4, r5, lr}         @ 020409EC 38402de9
    mov      r5, r1                   @ 020409F0 0150a0e1
    ldr      r0, [r5, #0x1c]          @ 020409F4 1c0095e5
    bl       sub_02035FE4             @ 020409F8 79d5ffeb
    mov      r4, #0                   @ 020409FC 0040a0e3
    ldr      r0, [r5, #0x2c]          @ 02040A00 2c0095e5
    str      r4, [r5, #0x1c]          @ 02040A04 1c4085e5
    bl       sub_02035FE4             @ 02040A08 75d5ffeb
    ldr      r0, [r5, #0x3c]          @ 02040A0C 3c0095e5
    str      r4, [r5, #0x2c]          @ 02040A10 2c4085e5
    cmp      r0, #0                   @ 02040A14 000050e3
    beq      loc_02040A24             @ 02040A18 0100000a
    bl       sub_02033BA8             @ 02040A1C 61ccffeb
    str      r4, [r5, #0x3c]          @ 02040A20 3c4085e5
loc_02040A24:
    mov      r0, r5                   @ 02040A24 0500a0e1
    bl       sub_02035FE4             @ 02040A28 6dd5ffeb
    pop      {r3, r4, r5, pc}         @ 02040A2C 3880bde8

@ ======================================================================
@ sub_02040A30  [arm]  addr=0x02040A30 size=0xE8  category=unknown
@   - References strings: "Tried to remove peer not in list."
@   - Contains a loop
@   - Calls: sub_02035E3C, thunk_02033BF0, sub_02033BF8, sub_0203A518, sub_02033D6C, sub_020409EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040A30:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02040A30 f8402de9
    mov      r5, r0                   @ 02040A34 0050a0e1
    movs     r4, r1                   @ 02040A38 0140b0e1
    ldr      r1, [r5]                 @ 02040A3C 001095e5
    ldrne    r2, [r1, #0x5d4]         @ 02040A40 d4259115
    cmpne    r2, #0                   @ 02040A44 00005213
    popeq    {r3, r4, r5, r6, r7, pc} @ 02040A48 f880bd08
    cmp      r2, r4                   @ 02040A4C 040052e1
    ldreq    r0, [r4, #0x4c]          @ 02040A50 4c009405
    streq    r0, [r1, #0x5d4]         @ 02040A54 d4058105
    beq      loc_02040AA0             @ 02040A58 1000000a
    ldr      r0, [r2, #0x4c]          @ 02040A5C 4c0092e5
    cmp      r0, r4                   @ 02040A60 040050e1
    beq      loc_02040A98             @ 02040A64 0b00000a
loc_02040A68:
    cmp      r0, #0                   @ 02040A68 000050e3
    bne      loc_02040A88             @ 02040A6C 0500001a
    mov      r0, #1                   @ 02040A70 0100a0e3
    ldr      r3, [pc, #0x98]          @ 02040A74 98309fe5 | string "Tried to remove peer not in list."
    mov      r2, r0                   @ 02040A78 0020a0e1
    mov      r1, #4                   @ 02040A7C 0410a0e3
    bl       sub_02035E3C             @ 02040A80 edd4ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02040A84 f880bde8
loc_02040A88:
    mov      r2, r0                   @ 02040A88 0020a0e1
    ldr      r0, [r0, #0x4c]          @ 02040A8C 4c0090e5
    cmp      r0, r4                   @ 02040A90 040050e1
    bne      loc_02040A68             @ 02040A94 f3ffff1a
loc_02040A98:
    ldr      r0, [r4, #0x4c]          @ 02040A98 4c0094e5
    str      r0, [r2, #0x4c]          @ 02040A9C 4c0082e5
loc_02040AA0:
    ldr      r0, [r4, #0x3c]          @ 02040AA0 3c0094e5
    bl       thunk_02033BF0           @ 02040AA4 51ccffeb
    cmp      r0, #0                   @ 02040AA8 000050e3
    beq      loc_02040B04             @ 02040AAC 1400000a
    mov      r6, #0                   @ 02040AB0 0060a0e3
    mov      r7, r6                   @ 02040AB4 0670a0e1
loc_02040AB8:
    ldr      r0, [r4, #0x3c]          @ 02040AB8 3c0094e5
    mov      r1, r7                   @ 02040ABC 0710a0e1
    bl       sub_02033BF8             @ 02040AC0 4cccffeb
    ldr      r2, [r0, #0x10]          @ 02040AC4 102090e5
    cmp      r2, #0x64                @ 02040AC8 640052e3
    bge      loc_02040AE8             @ 02040ACC 050000aa
    ldr      ip, [r0]                 @ 02040AD0 00c090e5
    ldr      r3, [r0, #0x14]          @ 02040AD4 143090e5
    ldr      r1, [r4, #0x10]          @ 02040AD8 101094e5
    mov      r0, r5                   @ 02040ADC 0500a0e1
    add      r3, ip, r3               @ 02040AE0 03308ce0
    bl       sub_0203A518             @ 02040AE4 8be6ffeb
loc_02040AE8:
    ldr      r0, [r4, #0x3c]          @ 02040AE8 3c0094e5
    mov      r1, r6                   @ 02040AEC 0610a0e1
    bl       sub_02033D6C             @ 02040AF0 9dccffeb
    ldr      r0, [r4, #0x3c]          @ 02040AF4 3c0094e5
    bl       thunk_02033BF0           @ 02040AF8 3cccffeb
    cmp      r0, #0                   @ 02040AFC 000050e3
    bne      loc_02040AB8             @ 02040B00 ecffff1a
loc_02040B04:
    mov      r0, r5                   @ 02040B04 0500a0e1
    mov      r1, r4                   @ 02040B08 0410a0e1
    bl       sub_020409EC             @ 02040B0C b6ffffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02040B10 f880bde8
    .word    0x0214D88C          @ 02040B14 | ptr to string "Tried to remove peer not in list."

@ ======================================================================
@ format_02040B18  [arm]  addr=0x02040B18 size=0xB4  category=format
@   - References strings: "Peer disconnected, pid: %d"
@   - Calls: wifi_net_02037470, sub_02040974, timer_02035804, sub_02040BCC, sub_02035E3C, sub_02040A30
@   - Called from 1 known site(s)
@ ======================================================================
format_02040B18:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02040B18 f84f2de9
    mov      sl, r0                   @ 02040B1C 00a0a0e1
    ldr      r4, [sl]                 @ 02040B20 00409ae5
    bl       wifi_net_02037470        @ 02040B24 51daffeb
    ldr      sb, [r4, #0x5d4]         @ 02040B28 d49594e5
    cmp      sb, #0                   @ 02040B2C 000059e3
    beq      loc_02040BD8             @ 02040B30 2800000a
    ldr      r4, [pc, #0xa4]          @ 02040B34 a4409fe5 | string "Peer disconnected, pid: %d"
    mov      fp, #0                   @ 02040B38 00b0a0e3
    mov      r7, #1                   @ 02040B3C 0170a0e3
    mov      r6, #4                   @ 02040B40 0460a0e3
    mov      r5, #8                   @ 02040B44 0850a0e3
loc_02040B48:
    ldr      r0, [sb]                 @ 02040B48 000099e5
    ldr      r8, [sb, #0x4c]          @ 02040B4C 4c8099e5
    cmp      r0, #0x6a                @ 02040B50 6a0050e3
    bne      loc_02040B70             @ 02040B54 0500001a
    ldr      r2, [sb, #0x10]          @ 02040B58 102099e5
    mov      r0, r7                   @ 02040B5C 0700a0e1
    mov      r1, r6                   @ 02040B60 0610a0e1
    str      r2, [sp]                 @ 02040B64 00208de5
    mov      r2, r5                   @ 02040B68 0520a0e1
    b        loc_02040BB8             @ 02040B6C 110000ea
loc_02040B70:
    mov      r0, sl                   @ 02040B70 0a00a0e1
    mov      r1, sb                   @ 02040B74 0910a0e1
    bl       sub_02040974             @ 02040B78 7dffffeb
    ldr      r1, [sb]                 @ 02040B7C 001099e5
    cmp      r1, #0x6a                @ 02040B80 6a0051e3
    beq      loc_02040BA4             @ 02040B84 0600000a
    cmp      r0, #0                   @ 02040B88 000050e3
    bne      loc_02040BA4             @ 02040B8C 0400001a
    mov      r0, fp                   @ 02040B90 0b00a0e1
    bl       timer_02035804           @ 02040B94 1ad3ffeb
    ldr      r1, [sb, #0x14]          @ 02040B98 141099e5
    cmp      r0, r1                   @ 02040B9C 010050e1
    ble      sub_02040BCC             @ 02040BA0 090000da
loc_02040BA4:
    ldr      r2, [sb, #0x10]          @ 02040BA4 102099e5
    mov      r0, #1                   @ 02040BA8 0100a0e3
    str      r2, [sp]                 @ 02040BAC 00208de5
    mov      r1, #4                   @ 02040BB0 0410a0e3
    mov      r2, #8                   @ 02040BB4 0820a0e3
loc_02040BB8:
    mov      r3, r4                   @ 02040BB8 0430a0e1
    bl       sub_02035E3C             @ 02040BBC 9ed4ffeb
    mov      r0, sl                   @ 02040BC0 0a00a0e1
    mov      r1, sb                   @ 02040BC4 0910a0e1
    bl       sub_02040A30             @ 02040BC8 98ffffeb

@ ======================================================================
@ sub_02040BCC  [arm]  addr=0x02040BCC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040BCC:
    .arm
    mov      sb, r8                   @ 02040BCC 0890a0e1
    cmp      r8, #0                   @ 02040BD0 000058e3
    bne      loc_02040B48             @ 02040BD4 dbffff1a
loc_02040BD8:
    mov      r0, #0                   @ 02040BD8 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02040BDC f88fbde8
    .word    0x0214D8B0          @ 02040BE0 | ptr to string "Peer disconnected, pid: %d"

@ ======================================================================
@ strlen_02040BE4  [arm]  addr=0x02040BE4 size=0x30  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_02040BE4:
    .arm
    ldr      r0, [r0]                 @ 02040BE4 000090e5
    ldr      r0, [r0, #0x5d4]         @ 02040BE8 d40590e5
    cmp      r0, #0                   @ 02040BEC 000050e3
    beq      loc_02040C0C             @ 02040BF0 0500000a
loc_02040BF4:
    ldr      r2, [r0, #0x10]          @ 02040BF4 102090e5
    cmp      r2, r1                   @ 02040BF8 010052e1
    bxeq     lr                       @ 02040BFC 1eff2f01
    ldr      r0, [r0, #0x4c]          @ 02040C00 4c0090e5
    cmp      r0, #0                   @ 02040C04 000050e3
    bne      loc_02040BF4             @ 02040C08 f9ffff1a
loc_02040C0C:
    mov      r0, #0                   @ 02040C0C 0000a0e3
    bx       lr                       @ 02040C10 1eff2fe1

@ ======================================================================
@ strlen_02040C14  [arm]  addr=0x02040C14 size=0x4C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 3 known site(s)
@ ======================================================================
strlen_02040C14:
    .arm
    ldr      r0, [r0]                 @ 02040C14 000090e5
    cmp      r1, #0                   @ 02040C18 000051e3
    cmpeq    r2, #0                   @ 02040C1C 00005203
    moveq    r0, #0                   @ 02040C20 0000a003
    bxeq     lr                       @ 02040C24 1eff2f01
    ldr      r0, [r0, #0x5d4]         @ 02040C28 d40590e5
    cmp      r0, #0                   @ 02040C2C 000050e3
    beq      loc_02040C58             @ 02040C30 0800000a
loc_02040C34:
    ldr      r3, [r0, #8]             @ 02040C34 083090e5
    cmp      r3, r1                   @ 02040C38 010053e1
    bne      loc_02040C4C             @ 02040C3C 0200001a
    ldrh     r3, [r0, #0xc]           @ 02040C40 bc30d0e1
    cmp      r3, r2                   @ 02040C44 020053e1
    bxeq     lr                       @ 02040C48 1eff2f01
loc_02040C4C:
    ldr      r0, [r0, #0x4c]          @ 02040C4C 4c0090e5
    cmp      r0, #0                   @ 02040C50 000050e3
    bne      loc_02040C34             @ 02040C54 f6ffff1a
loc_02040C58:
    mov      r0, #0                   @ 02040C58 0000a0e3
    bx       lr                       @ 02040C5C 1eff2fe1

@ ======================================================================
@ sub_02040C60  [arm]  addr=0x02040C60 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02040C60:
    .arm
    push     {r4, lr}                 @ 02040C60 10402de9
    mov      r4, r0                   @ 02040C64 0040a0e1
    ldr      r0, [r4]                 @ 02040C68 000094e5
    bl       sub_02035FE4             @ 02040C6C dcd4ffeb
    mov      r0, #0                   @ 02040C70 0000a0e3
    str      r0, [r4]                 @ 02040C74 000084e5
    pop      {r4, pc}                 @ 02040C78 1080bde8

@ ======================================================================
@ timer_02040C7C  [arm]  addr=0x02040C7C size=0x90  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02035FB4, sub_0201C62C, timer_02035804, sub_02033B54
@   - Called from 2 known site(s)
@ ======================================================================
timer_02040C7C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02040C7C f8432de9
    mov      r7, #0x50                @ 02040C80 5070a0e3
    ldr      r4, [r0]                 @ 02040C84 004090e5
    mov      r0, r7                   @ 02040C88 0700a0e1
    mov      sb, r1                   @ 02040C8C 0190a0e1
    mov      r8, r2                   @ 02040C90 0280a0e1
    bl       sub_02035FB4             @ 02040C94 c6d4ffeb
    movs     r6, r0                   @ 02040C98 0060b0e1
    moveq    r0, #0                   @ 02040C9C 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02040CA0 f883bd08
    mov      r5, #0                   @ 02040CA4 0050a0e3
    mov      r1, r5                   @ 02040CA8 0510a0e1
    mov      r2, r7                   @ 02040CAC 0720a0e1
    bl       sub_0201C62C             @ 02040CB0 5d6effeb
    mov      r0, #0x64                @ 02040CB4 6400a0e3
    stm      r6, {r0, r8}             @ 02040CB8 010186e8
    mov      r0, r5                   @ 02040CBC 0500a0e1
    str      sb, [r6, #0x10]          @ 02040CC0 109086e5
    bl       timer_02035804           @ 02040CC4 ced2ffeb
    add      r0, r0, #0x710           @ 02040CC8 710e80e2
    add      r0, r0, #0x2000          @ 02040CCC 020a80e2
    str      r0, [r6, #0x14]          @ 02040CD0 140086e5
    ldr      r0, [r4, #0x5d4]         @ 02040CD4 d40594e5
    ldr      r2, [pc, #0x28]          @ 02040CD8 28209fe5 | func pointer
    str      r0, [r6, #0x4c]          @ 02040CDC 4c0086e5
    mov      r1, r5                   @ 02040CE0 0510a0e1
    mov      r0, #0x18                @ 02040CE4 1800a0e3
    bl       sub_02033B54             @ 02040CE8 99cbffeb
    str      r0, [r6, #0x3c]          @ 02040CEC 3c0086e5
    str      r6, [r4, #0x5d4]         @ 02040CF0 d46584e5
    str      r5, [r6, #0x44]          @ 02040CF4 445086e5
    str      r5, [r6, #0x48]          @ 02040CF8 485086e5
    mov      r0, r6                   @ 02040CFC 0600a0e1
    str      r5, [r6, #0x40]          @ 02040D00 405086e5
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02040D04 f883bde8
    .word    0x02040C60          @ 02040D08 | func pointer -> sub_02040C60

@ ======================================================================
@ sub_02040D0C  [arm]  addr=0x02040D0C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203FC40, sub_0203EF40
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040D0C:
    .arm
    push     {r4, r5, r6, lr}         @ 02040D0C 70402de9
    sub      sp, sp, #0x10            @ 02040D10 10d04de2
    mov      r4, #0                   @ 02040D14 0040a0e3
    str      r4, [sp]                 @ 02040D18 00408de5
    mov      r5, r1                   @ 02040D1C 0150a0e1
    str      r4, [sp, #4]             @ 02040D20 04408de5
    add      r3, sp, #0xc             @ 02040D24 0c308de2
    mov      r2, r4                   @ 02040D28 0420a0e1
    mov      r1, #2                   @ 02040D2C 0210a0e3
    mov      r6, r0                   @ 02040D30 0060a0e1
    str      r4, [sp, #8]             @ 02040D34 08408de5
    bl       sub_0203FC40             @ 02040D38 c0fbffeb
    cmp      r0, #0                   @ 02040D3C 000050e3
    addne    sp, sp, #0x10            @ 02040D40 10d08d12
    popne    {r4, r5, r6, pc}         @ 02040D44 7080bd18
    ldr      r0, [sp, #0xc]           @ 02040D48 0c009de5
    ldr      r1, [r5, #0x10]          @ 02040D4C 101095e5
    ldr      r2, [r0, #0x18]          @ 02040D50 182090e5
    mov      r0, r6                   @ 02040D54 0600a0e1
    bl       sub_0203EF40             @ 02040D58 78f8ffeb
    cmp      r0, #0                   @ 02040D5C 000050e3
    moveq    r1, #0x65                @ 02040D60 6510a003
    moveq    r0, r4                   @ 02040D64 0400a001
    streq    r1, [r5]                 @ 02040D68 00108505
    add      sp, sp, #0x10            @ 02040D6C 10d08de2
    pop      {r4, r5, r6, pc}         @ 02040D70 7080bde8

@ ======================================================================
@ sub_02040D74  [arm]  addr=0x02040D74 size=0x108  category=unknown
@   - References strings: "Error connecting to a peer." | "There was an error starting communicatio"
@   - Calls: sub_020418B8, sub_02044AEC, wifi_net_02036F94, wifi_net_02037050, sub_02044AC8, sub_0203B9A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040D74:
    .arm
    push     {r4, r5, r6, lr}         @ 02040D74 70402de9
    sub      sp, sp, #8               @ 02040D78 08d04de2
    mov      r5, r1                   @ 02040D7C 0150a0e1
    ldr      r1, [r5, #0x10]          @ 02040D80 101095e5
    mov      r6, r0                   @ 02040D84 0060a0e1
    add      r2, sp, #4               @ 02040D88 04208de2
    ldr      r4, [r6]                 @ 02040D8C 004096e5
    bl       sub_020418B8             @ 02040D90 c80200eb
    cmp      r0, #0                   @ 02040D94 000050e3
    bne      loc_02040DB4             @ 02040D98 0500001a
    ldr      r1, [pc, #0xcc]          @ 02040D9C cc109fe5 | string "Error connecting to a peer."
    mov      r0, r6                   @ 02040DA0 0600a0e1
    bl       sub_02044AEC             @ 02040DA4 500f00eb
    add      sp, sp, #8               @ 02040DA8 08d08de2
    mov      r0, #3                   @ 02040DAC 0300a0e3
    pop      {r4, r5, r6, pc}         @ 02040DB0 7080bde8
loc_02040DB4:
    ldr      r0, [sp, #4]             @ 02040DB4 04009de5
    ldr      r0, [r0, #0xc]           @ 02040DB8 0c0090e5
    cmp      r0, #0                   @ 02040DBC 000050e3
    beq      loc_02040E5C             @ 02040DC0 2500000a
    ldrh     r1, [r0, #0x20]          @ 02040DC4 b012d0e1
    ldr      r0, [r0, #0x1c]          @ 02040DC8 1c0090e5
    add      r2, sp, #0               @ 02040DCC 00208de2
    bl       wifi_net_02036F94        @ 02040DD0 6fd8ffeb
    ldr      r0, [sp]                 @ 02040DD4 00009de5
    cmp      r0, #1                   @ 02040DD8 010050e3
    bne      loc_02040DE8             @ 02040DDC 0100001a
    cmp      r0, #0                   @ 02040DE0 000050e3
    beq      loc_02040E3C             @ 02040DE4 1400000a
loc_02040DE8:
    ldr      r0, [sp, #4]             @ 02040DE8 04009de5
    ldr      r3, [pc, #0x80]          @ 02040DEC 80309fe5
    ldr      r0, [r0, #0xc]           @ 02040DF0 0c0090e5
    add      r2, r4, #0x220           @ 02040DF4 222e84e2
    ldrh     r1, [r0, #0x20]          @ 02040DF8 b012d0e1
    ldr      r0, [r0, #0x1c]          @ 02040DFC 1c0090e5
    bl       wifi_net_02037050        @ 02040E00 92d8ffeb
    cmp      r0, #5                   @ 02040E04 050050e3
    beq      loc_02040E3C             @ 02040E08 0b00000a
    ldr      r2, [pc, #0x64]          @ 02040E0C 64209fe5 | string "There was an error starting communication with a"
    mov      r0, r6                   @ 02040E10 0600a0e1
    mov      r1, #5                   @ 02040E14 0510a0e3
    bl       sub_02044AC8             @ 02040E18 2a0f00eb
    mov      r4, #3                   @ 02040E1C 0340a0e3
    mov      r0, r6                   @ 02040E20 0600a0e1
    mov      r1, r4                   @ 02040E24 0410a0e1
    mov      r2, #0                   @ 02040E28 0020a0e3
    bl       sub_0203B9A8             @ 02040E2C ddeaffeb
    add      sp, sp, #8               @ 02040E30 08d08de2
    mov      r0, r4                   @ 02040E34 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02040E38 7080bde8
loc_02040E3C:
    ldr      r0, [sp, #4]             @ 02040E3C 04009de5
    ldr      r0, [r0, #0xc]           @ 02040E40 0c0090e5
    ldr      r0, [r0, #0x1c]          @ 02040E44 1c0090e5
    str      r0, [r5, #8]             @ 02040E48 080085e5
    ldr      r0, [sp, #4]             @ 02040E4C 04009de5
    ldr      r0, [r0, #0xc]           @ 02040E50 0c0090e5
    ldrh     r0, [r0, #0x20]          @ 02040E54 b002d0e1
    strh     r0, [r5, #0xc]           @ 02040E58 bc00c5e1
loc_02040E5C:
    mov      r0, #0x67                @ 02040E5C 6700a0e3
    str      r0, [r5]                 @ 02040E60 000085e5
    mov      r0, #0                   @ 02040E64 0000a0e3
    add      sp, sp, #8               @ 02040E68 08d08de2
    pop      {r4, r5, r6, pc}         @ 02040E6C 7080bde8
    .word    0x0214D7BC          @ 02040E70 | ptr to string "Error connecting to a peer."
    .word    0x00002710          @ 02040E74
    .word    0x0214D8CC          @ 02040E78 | ptr to string "There was an error starting communication with a"

@ ======================================================================
@ sub_02040E7C  [arm]  addr=0x02040E7C size=0x16C  category=unknown
@   - References strings: "\len\" | "\msg\\n"
@   - Calls: strlen_0201E9F8, sub_0203B09C, sub_0203B0CC, sub_0203AFF8, sub_0203AF7C, sub_02033C24, timer_02035804
@   - Called from 1 known site(s)
@ ======================================================================
sub_02040E7C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02040E7C f0472de9
    sub      sp, sp, #0x18            @ 02040E80 18d04de2
    movs     r4, r1                   @ 02040E84 0140b0e1
    mov      r5, r0                   @ 02040E88 0050a0e1
    mov      sl, r2                   @ 02040E8C 02a0a0e1
    mov      sb, r3                   @ 02040E90 0390a0e1
    addeq    sp, sp, #0x18            @ 02040E94 18d08d02
    moveq    r0, #3                   @ 02040E98 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040E9C f087bd08
    cmp      sb, #0                   @ 02040EA0 000059e3
    addeq    sp, sp, #0x18            @ 02040EA4 18d08d02
    moveq    r0, #3                   @ 02040EA8 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040EAC f087bd08
    mov      r0, sb                   @ 02040EB0 0900a0e1
    bl       strlen_0201E9F8          @ 02040EB4 cf76ffeb
    add      r7, sp, #0               @ 02040EB8 00708de2
    mov      r6, #0                   @ 02040EBC 0060a0e3
    mov      r8, r0                   @ 02040EC0 0080a0e1
    str      r6, [r7, #0x10]          @ 02040EC4 106087e5
    ldr      r2, [pc, #0x10c]         @ 02040EC8 0c219fe5 | ptr 0x0214D904
    mov      r0, r5                   @ 02040ECC 0500a0e1
    mov      r1, r7                   @ 02040ED0 0710a0e1
    str      r6, [r7]                 @ 02040ED4 006087e5
    str      r6, [r7, #4]             @ 02040ED8 046087e5
    str      r6, [r7, #8]             @ 02040EDC 086087e5
    str      r6, [r7, #0xc]           @ 02040EE0 0c6087e5
    str      r6, [r7, #0x14]          @ 02040EE4 146087e5
    str      sl, [sp, #0x10]          @ 02040EE8 10a08de5
    bl       sub_0203B09C             @ 02040EEC 6ae8ffeb
    cmp      r0, #0                   @ 02040EF0 000050e3
    addne    sp, sp, #0x18            @ 02040EF4 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040EF8 f087bd18
    mov      r0, r5                   @ 02040EFC 0500a0e1
    mov      r1, r7                   @ 02040F00 0710a0e1
    mov      r2, sl                   @ 02040F04 0a20a0e1
    bl       sub_0203B0CC             @ 02040F08 6fe8ffeb
    cmp      r0, #0                   @ 02040F0C 000050e3
    addne    sp, sp, #0x18            @ 02040F10 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040F14 f087bd18
    ldr      r2, [pc, #0xc0]          @ 02040F18 c0209fe5 | string "\len\"
    mov      r0, r5                   @ 02040F1C 0500a0e1
    mov      r1, r7                   @ 02040F20 0710a0e1
    bl       sub_0203B09C             @ 02040F24 5ce8ffeb
    cmp      r0, #0                   @ 02040F28 000050e3
    addne    sp, sp, #0x18            @ 02040F2C 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040F30 f087bd18
    mov      r0, r5                   @ 02040F34 0500a0e1
    mov      r1, r7                   @ 02040F38 0710a0e1
    mov      r2, r8                   @ 02040F3C 0820a0e1
    bl       sub_0203B0CC             @ 02040F40 61e8ffeb
    cmp      r0, #0                   @ 02040F44 000050e3
    addne    sp, sp, #0x18            @ 02040F48 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040F4C f087bd18
    ldr      r2, [pc, #0x8c]          @ 02040F50 8c209fe5 | string "\msg\\n"
    mov      r0, r5                   @ 02040F54 0500a0e1
    mov      r1, r7                   @ 02040F58 0710a0e1
    bl       sub_0203B09C             @ 02040F5C 4ee8ffeb
    cmp      r0, #0                   @ 02040F60 000050e3
    addne    sp, sp, #0x18            @ 02040F64 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040F68 f087bd18
    ldr      ip, [sp, #8]             @ 02040F6C 08c09de5
    mov      r0, r5                   @ 02040F70 0500a0e1
    mov      r1, r7                   @ 02040F74 0710a0e1
    mov      r2, sb                   @ 02040F78 0920a0e1
    mov      r3, r8                   @ 02040F7C 0830a0e1
    str      ip, [sp, #0x14]          @ 02040F80 14c08de5
    bl       sub_0203AFF8             @ 02040F84 1be8ffeb
    cmp      r0, #0                   @ 02040F88 000050e3
    addne    sp, sp, #0x18            @ 02040F8C 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040F90 f087bd18
    mov      r0, r5                   @ 02040F94 0500a0e1
    mov      r1, r7                   @ 02040F98 0710a0e1
    mov      r2, r6                   @ 02040F9C 0620a0e1
    bl       sub_0203AF7C             @ 02040FA0 f5e7ffeb
    cmp      r0, #0                   @ 02040FA4 000050e3
    addne    sp, sp, #0x18            @ 02040FA8 18d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040FAC f087bd18
    ldr      r0, [r4, #0x3c]          @ 02040FB0 3c0094e5
    mov      r1, r7                   @ 02040FB4 0710a0e1
    bl       sub_02033C24             @ 02040FB8 19cbffeb
    mov      r0, r6                   @ 02040FBC 0600a0e1
    bl       timer_02035804           @ 02040FC0 0fd2ffeb
    add      r0, r0, #0x710           @ 02040FC4 710e80e2
    add      r1, r0, #0x2000          @ 02040FC8 021a80e2
    mov      r0, r6                   @ 02040FCC 0600a0e1
    str      r1, [r4, #0x14]          @ 02040FD0 141084e5
    add      sp, sp, #0x18            @ 02040FD4 18d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02040FD8 f087bde8
    .word    0x0214D904          @ 02040FDC
    .word    0x0214D908          @ 02040FE0 | ptr to string "\len\"
    .word    0x0214D910          @ 02040FE4 | ptr to string "\msg\\n"

@ ======================================================================
@ format_02040FE8  [arm]  addr=0x02040FE8 size=0x60  category=format
@   - References strings: "\m\%d\xfer\%d %u %u"
@   - Calls: sub_02004F4C, wifi_net_0203B380
@   - Called from 1 known site(s)
@ ======================================================================
format_02040FE8:
    .arm
    push     {r4, r5, r6, lr}         @ 02040FE8 70402de9
    sub      sp, sp, #0x48            @ 02040FEC 48d04de2
    mov      r6, r0                   @ 02040FF0 0060a0e1
    cmp      r3, #0                   @ 02040FF4 000053e3
    ldmib    r3, {r0, ip}             @ 02040FF8 011093e9
    mov      r5, r1                   @ 02040FFC 0150a0e1
    addeq    sp, sp, #0x48            @ 02041000 48d08d02
    ldr      lr, [r3]                 @ 02041004 00e093e5
    moveq    r0, #3                   @ 02041008 0300a003
    popeq    {r4, r5, r6, pc}         @ 0204100C 7080bd08
    add      r4, sp, #8               @ 02041010 08408de2
    str      r0, [sp]                 @ 02041014 00008de5
    ldr      r1, [pc, #0x24]          @ 02041018 24109fe5 | string "\m\%d\xfer\%d %u %u"
    mov      r0, r4                   @ 0204101C 0400a0e1
    mov      r3, lr                   @ 02041020 0e30a0e1
    str      ip, [sp, #4]             @ 02041024 04c08de5
    bl       sub_02004F4C             @ 02041028 c70fffeb
    mov      r0, r6                   @ 0204102C 0600a0e1
    mov      r1, r5                   @ 02041030 0510a0e1
    mov      r2, r4                   @ 02041034 0420a0e1
    bl       wifi_net_0203B380        @ 02041038 d0e8ffeb
    add      sp, sp, #0x48            @ 0204103C 48d08de2
    pop      {r4, r5, r6, pc}         @ 02041040 7080bde8
    .word    0x0214D918          @ 02041044 | ptr to string "\m\%d\xfer\%d %u %u"

@ ======================================================================
@ format_02041048  [arm]  addr=0x02041048 size=0xD8  category=format
@   - References strings: "\len\%d\msg\\n"
@   - Calls: strlen_0201E9F8, sub_02004F4C, wifi_net_0203B380, wifi_net_0203B27C, thunk_0203B274, timer_02035804
@   - Called from 1 known site(s)
@ ======================================================================
format_02041048:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02041048 f0412de9
    sub      sp, sp, #0x20            @ 0204104C 20d04de2
    movs     r7, r1                   @ 02041050 0170b0e1
    mov      r8, r0                   @ 02041054 0080a0e1
    mov      r6, r2                   @ 02041058 0260a0e1
    mov      r5, r3                   @ 0204105C 0350a0e1
    addeq    sp, sp, #0x20            @ 02041060 20d08d02
    moveq    r0, #3                   @ 02041064 0300a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 02041068 f081bd08
    cmp      r6, #0                   @ 0204106C 000056e3
    ldreq    r6, [pc, #0xa0]          @ 02041070 a0609f05 | ptr 0x0214D92C
    cmn      r5, #1                   @ 02041074 010075e3
    bne      loc_02041088             @ 02041078 0200001a
    mov      r0, r6                   @ 0204107C 0600a0e1
    bl       strlen_0201E9F8          @ 02041080 5c76ffeb
    mov      r5, r0                   @ 02041084 0050a0e1
loc_02041088:
    add      r4, sp, #0               @ 02041088 00408de2
    ldr      r1, [pc, #0x88]          @ 0204108C 88109fe5 | string "\len\%d\msg\\n"
    mov      r0, r4                   @ 02041090 0400a0e1
    mov      r2, r5                   @ 02041094 0520a0e1
    bl       sub_02004F4C             @ 02041098 ab0fffeb
    mov      r0, r8                   @ 0204109C 0800a0e1
    mov      r1, r7                   @ 020410A0 0710a0e1
    mov      r2, r4                   @ 020410A4 0420a0e1
    bl       wifi_net_0203B380        @ 020410A8 b4e8ffeb
    cmp      r0, #0                   @ 020410AC 000050e3
    addne    sp, sp, #0x20            @ 020410B0 20d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020410B4 f081bd18
    mov      r0, r8                   @ 020410B8 0800a0e1
    mov      r1, r7                   @ 020410BC 0710a0e1
    mov      r2, r6                   @ 020410C0 0620a0e1
    mov      r3, r5                   @ 020410C4 0530a0e1
    bl       wifi_net_0203B27C        @ 020410C8 6be8ffeb
    cmp      r0, #0                   @ 020410CC 000050e3
    addne    sp, sp, #0x20            @ 020410D0 20d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020410D4 f081bd18
    mov      r4, #0                   @ 020410D8 0040a0e3
    mov      r0, r8                   @ 020410DC 0800a0e1
    mov      r1, r7                   @ 020410E0 0710a0e1
    mov      r2, r4                   @ 020410E4 0420a0e1
    bl       thunk_0203B274           @ 020410E8 61e8ffeb
    cmp      r0, #0                   @ 020410EC 000050e3
    addne    sp, sp, #0x20            @ 020410F0 20d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020410F4 f081bd18
    mov      r0, r4                   @ 020410F8 0400a0e1
    bl       timer_02035804           @ 020410FC c0d1ffeb
    add      r0, r0, #0x710           @ 02041100 710e80e2
    add      r1, r0, #0x2000          @ 02041104 021a80e2
    mov      r0, r4                   @ 02041108 0400a0e1
    str      r1, [r7, #0x14]          @ 0204110C 141087e5
    add      sp, sp, #0x20            @ 02041110 20d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02041114 f081bde8
    .word    0x0214D92C          @ 02041118
    .word    0x0214D930          @ 0204111C | ptr to string "\len\%d\msg\\n"

@ ======================================================================
@ format_02041120  [arm]  addr=0x02041120 size=0x68  category=format
@   - References strings: "Peer left: addr: %s:%d, profile: %d\n"
@   - Calls: strlen_02040C14, sub_02073C60, sub_02035E3C
@   - Called from 0 known site(s)
@ ======================================================================
format_02041120:
    .arm
    push     {r4, r5, r6, lr}         @ 02041120 70402de9
    sub      sp, sp, #0x10            @ 02041124 10d04de2
    mov      r6, r0                   @ 02041128 0060a0e1
    mov      r5, r1                   @ 0204112C 0150a0e1
    mov      r0, r3                   @ 02041130 0300a0e1
    mov      r1, r6                   @ 02041134 0610a0e1
    mov      r2, r5                   @ 02041138 0520a0e1
    bl       strlen_02040C14          @ 0204113C b4feffeb
    movs     r4, r0                   @ 02041140 0040b0e1
    addeq    sp, sp, #0x10            @ 02041144 10d08d02
    popeq    {r4, r5, r6, pc}         @ 02041148 7080bd08
    mov      r0, r6                   @ 0204114C 0600a0e1
    bl       sub_02073C60             @ 02041150 c2ca00eb
    stm      sp, {r0, r5}             @ 02041154 21008de8
    ldr      ip, [r4, #0x10]          @ 02041158 10c094e5
    ldr      r3, [pc, #0x20]          @ 0204115C 20309fe5 | string "Peer left: addr: %s:%d, profile: %d\n"
    mov      r0, #1                   @ 02041160 0100a0e3
    mov      r1, #0                   @ 02041164 0010a0e3
    mov      r2, #8                   @ 02041168 0820a0e3
    str      ip, [sp, #8]             @ 0204116C 08c08de5
    bl       sub_02035E3C             @ 02041170 31d3ffeb
    mov      r0, #0x6a                @ 02041174 6a00a0e3
    str      r0, [r4]                 @ 02041178 000084e5
    add      sp, sp, #0x10            @ 0204117C 10d08de2
    pop      {r4, r5, r6, pc}         @ 02041180 7080bde8
    .word    0x0214D940          @ 02041184 | ptr to string "Peer left: addr: %s:%d, profile: %d\n"

@ ======================================================================
@ format_02041188  [arm]  addr=0x02041188 size=0x11C  category=format
@   - References strings: "gpiPeerMessageCallback: out of memory wh" | "gpiPeerMessageCallback: out of memory wh" | "Out of memory."
@   - Calls: strlen_02040C14, timer_02040C7C, sub_02073C60, sub_02035E3C, format_020412A4, sub_02035FCC, sub_02035FE4, sub_02044AEC ...
@   - Called from 0 known site(s)
@ ======================================================================
format_02041188:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02041188 f84f2de9
    sub      sp, sp, #0x10            @ 0204118C 10d04de2
    ldr      r4, [sp, #0x3c]          @ 02041190 3c409de5
    mov      sl, r0                   @ 02041194 00a0a0e1
    mov      sb, r1                   @ 02041198 0190a0e1
    str      r2, [sp, #8]             @ 0204119C 08208de5
    mov      r0, r4                   @ 020411A0 0400a0e1
    mov      r1, sl                   @ 020411A4 0a10a0e1
    mov      r2, sb                   @ 020411A8 0920a0e1
    mov      r8, r3                   @ 020411AC 0380a0e1
    bl       strlen_02040C14          @ 020411B0 97feffeb
    movs     r5, r0                   @ 020411B4 0050b0e1
    bne      loc_02041210             @ 020411B8 1400001a
    mov      r0, r4                   @ 020411BC 0400a0e1
    mvn      r1, #0                   @ 020411C0 0010e0e3
    mov      r2, #0                   @ 020411C4 0020a0e3
    bl       timer_02040C7C           @ 020411C8 abfeffeb
    movs     r5, r0                   @ 020411CC 0050b0e1
    movne    r0, #0x68                @ 020411D0 6800a013
    strne    r0, [r5]                 @ 020411D4 00008515
    strne    sl, [r5, #8]             @ 020411D8 08a08515
    strhne   sb, [r5, #0xc]           @ 020411DC bc90c511
    bne      loc_02041210             @ 020411E0 0a00001a
    mov      r0, sl                   @ 020411E4 0a00a0e1
    bl       sub_02073C60             @ 020411E8 9cca00eb
    str      r0, [sp]                 @ 020411EC 00008de5
    mov      r0, #1                   @ 020411F0 0100a0e3
    ldr      r3, [pc, #0xdc]          @ 020411F4 dc309fe5 | string "gpiPeerMessageCallback: out of memory when alloc"
    mov      r2, r0                   @ 020411F8 0020a0e1
    mov      r1, #2                   @ 020411FC 0210a0e3
    str      sb, [sp, #4]             @ 02041200 04908de5
    bl       sub_02035E3C             @ 02041204 0cd3ffeb
    add      sp, sp, #0x10            @ 02041208 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204120C f88fbde8
loc_02041210:
    ldr      r7, [r5, #0x24]          @ 02041210 247095e5
    ldr      fp, [r5, #0x20]          @ 02041214 20b095e5
    ldr      r6, [r5, #0x1c]          @ 02041218 1c6095e5
    sub      r0, fp, r7               @ 0204121C 07004be0
    cmp      r8, r0                   @ 02041220 000058e1
    ble      format_020412A4          @ 02041224 1e0000da
    mov      r0, #0x800               @ 02041228 020ba0e3
    cmp      r8, #0x800               @ 0204122C 020b58e3
    movge    r0, r8                   @ 02041230 0800a0a1
    add      fp, r7, r0               @ 02041234 00b087e0
    mov      r0, r6                   @ 02041238 0600a0e1
    add      r1, fp, #1               @ 0204123C 01108be2
    bl       sub_02035FCC             @ 02041240 61d3ffeb
    cmp      r0, #0                   @ 02041244 000050e3
    bne      loc_020412A0             @ 02041248 1400001a
    mov      r0, sl                   @ 0204124C 0a00a0e1
    bl       sub_02073C60             @ 02041250 82ca00eb
    mov      r5, #1                   @ 02041254 0150a0e3
    str      r0, [sp]                 @ 02041258 00008de5
    ldr      r3, [pc, #0x78]          @ 0204125C 78309fe5 | string "gpiPeerMessageCallback: out of memory when reall"
    mov      r0, r5                   @ 02041260 0500a0e1
    mov      r2, r5                   @ 02041264 0520a0e1
    mov      r1, #2                   @ 02041268 0210a0e3
    str      sb, [sp, #4]             @ 0204126C 04908de5
    bl       sub_02035E3C             @ 02041270 f1d2ffeb
    mov      r0, r6                   @ 02041274 0600a0e1
    bl       sub_02035FE4             @ 02041278 59d3ffeb
    ldr      r1, [pc, #0x5c]          @ 0204127C 5c109fe5 | string "Out of memory."
    mov      r0, r4                   @ 02041280 0400a0e1
    bl       sub_02044AEC             @ 02041284 180e00eb
    mov      r0, r4                   @ 02041288 0400a0e1
    mov      r1, r5                   @ 0204128C 0510a0e1
    mov      r2, #0                   @ 02041290 0020a0e3
    bl       sub_0203B9A8             @ 02041294 c3e9ffeb
    add      sp, sp, #0x10            @ 02041298 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0204129C f88fbde8
loc_020412A0:
    mov      r6, r0                   @ 020412A0 0060a0e1

@ ======================================================================
@ format_020412A4  [arm]  addr=0x020412A4 size=0x40  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: memcpy_0201C5C0
@   - Called from 1 known site(s)
@ ======================================================================
format_020412A4:
    .arm
    ldr      r1, [sp, #8]             @ 020412A4 08109de5
    mov      r2, r8                   @ 020412A8 0820a0e1
    add      r0, r6, r7               @ 020412AC 070086e0
    bl       memcpy_0201C5C0          @ 020412B0 c26cffeb
    str      r6, [r5, #0x1c]          @ 020412B4 1c6085e5
    ldr      r1, [r5, #0x24]          @ 020412B8 241095e5
    mov      r0, #0                   @ 020412BC 0000a0e3
    add      r1, r1, r8               @ 020412C0 081081e0
    str      r1, [r5, #0x24]          @ 020412C4 241085e5
    str      fp, [r5, #0x20]          @ 020412C8 20b085e5
    strb     r0, [r6, r1]             @ 020412CC 0100c6e7
    add      sp, sp, #0x10            @ 020412D0 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020412D4 f88fbde8
    .word    0x0214D968          @ 020412D8 | ptr to string "gpiPeerMessageCallback: out of memory when alloc"
    .word    0x0214D9B0          @ 020412DC | ptr to string "gpiPeerMessageCallback: out of memory when reall"
    .word    0x0214D85C          @ 020412E0 | ptr to string "Out of memory."

@ ======================================================================
@ format_020412E4  [arm]  addr=0x020412E4 size=0xCC  category=format
@   - References strings: "Peer does not exist: ip-port: %s:%d\n" | "Peer Connection rejected: ip-port: %s:%d" | "Peer Connection accepted: ip-port: %s:%d"
@   - Calls: strlen_02040C14, sub_02073C60, sub_02035E3C
@   - Called from 0 known site(s)
@ ======================================================================
format_020412E4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020412E4 78402de9
    sub      sp, sp, #0xc             @ 020412E8 0cd04de2
    mov      r6, r0                   @ 020412EC 0060a0e1
    mov      r5, r1                   @ 020412F0 0150a0e1
    ldr      r0, [sp, #0x20]          @ 020412F4 20009de5
    mov      r1, r6                   @ 020412F8 0610a0e1
    mov      r2, r5                   @ 020412FC 0520a0e1
    mov      r4, r3                   @ 02041300 0340a0e1
    bl       strlen_02040C14          @ 02041304 42feffeb
    cmp      r0, #0                   @ 02041308 000050e3
    bne      loc_02041338             @ 0204130C 0900001a
    mov      r0, r6                   @ 02041310 0600a0e1
    bl       sub_02073C60             @ 02041314 51ca00eb
    str      r0, [sp]                 @ 02041318 00008de5
    mov      r0, #1                   @ 0204131C 0100a0e3
    ldr      r3, [pc, #0x78]          @ 02041320 78309fe5 | string "Peer does not exist: ip-port: %s:%d\n"
    mov      r2, r0                   @ 02041324 0020a0e1
    mov      r1, #0                   @ 02041328 0010a0e3
    str      r5, [sp, #4]             @ 0204132C 04508de5
    bl       sub_02035E3C             @ 02041330 c1d2ffeb
    b        loc_02041374             @ 02041334 0e0000ea
loc_02041338:
    cmp      r4, #0                   @ 02041338 000054e3
    beq      loc_02041374             @ 0204133C 0c00000a
    mov      r1, #0x6a                @ 02041340 6a10a0e3
    str      r1, [r0]                 @ 02041344 001080e5
    mov      r0, r6                   @ 02041348 0600a0e1
    bl       sub_02073C60             @ 0204134C 43ca00eb
    str      r0, [sp]                 @ 02041350 00008de5
    ldr      r3, [pc, #0x48]          @ 02041354 48309fe5 | string "Peer Connection rejected: ip-port: %s:%d\n"
    mov      r0, #1                   @ 02041358 0100a0e3
    mov      r1, #0                   @ 0204135C 0010a0e3
    mov      r2, #8                   @ 02041360 0820a0e3
    str      r5, [sp, #4]             @ 02041364 04508de5
    bl       sub_02035E3C             @ 02041368 b3d2ffeb
    add      sp, sp, #0xc             @ 0204136C 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 02041370 7880bde8
loc_02041374:
    mov      r0, r6                   @ 02041374 0600a0e1
    bl       sub_02073C60             @ 02041378 38ca00eb
    str      r0, [sp]                 @ 0204137C 00008de5
    ldr      r3, [pc, #0x20]          @ 02041380 20309fe5 | string "Peer Connection accepted: ip-port: %s:%d\n"
    mov      r0, #1                   @ 02041384 0100a0e3
    mov      r1, #0                   @ 02041388 0010a0e3
    mov      r2, #8                   @ 0204138C 0820a0e3
    str      r5, [sp, #4]             @ 02041390 04508de5
    bl       sub_02035E3C             @ 02041394 a8d2ffeb
    add      sp, sp, #0xc             @ 02041398 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0204139C 7880bde8
    .word    0x0214D9FC          @ 020413A0 | ptr to string "Peer does not exist: ip-port: %s:%d\n"
    .word    0x0214DA24          @ 020413A4 | ptr to string "Peer Connection rejected: ip-port: %s:%d\n"
    .word    0x0214DA50          @ 020413A8 | ptr to string "Peer Connection accepted: ip-port: %s:%d\n"
    .word    0xE12FFF1E          @ 020413AC

@ ======================================================================
@ sub_020413B0  [arm]  addr=0x020413B0 size=0x7C  category=unknown
@   - References strings: "Peer operation not added" | "Peer Operation Added"
@   - Calls: sub_02035E3C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020413B0:
    .arm
    push     {r3, lr}                 @ 020413B0 08402de9
    cmp      r0, #0                   @ 020413B4 000050e3
    cmpne    r1, #0                   @ 020413B8 00005113
    bne      loc_020413D8             @ 020413BC 0500001a
    ldr      r3, [pc, #0x5c]          @ 020413C0 5c309fe5 | string "Peer operation not added"
    mov      r0, #1                   @ 020413C4 0100a0e3
    mov      r1, #4                   @ 020413C8 0410a0e3
    mov      r2, #2                   @ 020413CC 0220a0e3
    bl       sub_02035E3C             @ 020413D0 99d2ffeb
    pop      {r3, pc}                 @ 020413D4 0880bde8
loc_020413D8:
    ldr      r2, [r0, #0x40]          @ 020413D8 402090e5
    cmp      r2, #0                   @ 020413DC 000052e3
    streq    r1, [r0, #0x44]          @ 020413E0 44108005
    streq    r1, [r0, #0x48]          @ 020413E4 48108005
    streq    r1, [r0, #0x40]          @ 020413E8 40108005
    beq      loc_0204140C             @ 020413EC 0600000a
    ldr      r3, [r0, #0x48]          @ 020413F0 483090e5
    ldr      r2, [r0, #0x44]          @ 020413F4 442090e5
    cmp      r2, r3                   @ 020413F8 030052e1
    streq    r1, [r2, #0xc]           @ 020413FC 0c108205
    streq    r1, [r0, #0x48]          @ 02041400 48108005
    strne    r1, [r3, #0xc]           @ 02041404 0c108315
    strne    r1, [r0, #0x48]          @ 02041408 48108015
loc_0204140C:
    ldr      r3, [pc, #0x14]          @ 0204140C 14309fe5 | string "Peer Operation Added"
    mov      r0, #1                   @ 02041410 0100a0e3
    mov      r1, #4                   @ 02041414 0410a0e3
    mov      r2, #8                   @ 02041418 0820a0e3
    bl       sub_02035E3C             @ 0204141C 86d2ffeb
    pop      {r3, pc}                 @ 02041420 0880bde8
    .word    0x0214DA7C          @ 02041424 | ptr to string "Peer operation not added"
    .word    0x0214DA98          @ 02041428 | ptr to string "Peer Operation Added"

@ ======================================================================
@ sub_0204142C  [arm]  addr=0x0204142C size=0xF8  category=unknown
@   - References strings: "Peer operation not removed" | "Tried to remove peer operation not in li" | "Peer operation removed"
@   - Contains a loop
@   - Calls: sub_02035E3C, sub_02035FE4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0204142C:
    .arm
    push     {r4, lr}                 @ 0204142C 10402de9
    mov      r4, r1                   @ 02041430 0140a0e1
    cmp      r0, #0                   @ 02041434 000050e3
    cmpne    r4, #0                   @ 02041438 00005413
    bne      loc_02041458             @ 0204143C 0500001a
    ldr      r3, [pc, #0xd0]          @ 02041440 d0309fe5 | string "Peer operation not removed"
    mov      r0, #1                   @ 02041444 0100a0e3
    mov      r1, #4                   @ 02041448 0410a0e3
    mov      r2, #2                   @ 0204144C 0220a0e3
    bl       sub_02035E3C             @ 02041450 79d2ffeb
    pop      {r4, pc}                 @ 02041454 1080bde8
loc_02041458:
    ldr      r1, [r0, #0x40]          @ 02041458 401090e5
    cmp      r1, #0                   @ 0204145C 000051e3
    bne      loc_0204147C             @ 02041460 0500001a
    ldr      r3, [pc, #0xac]          @ 02041464 ac309fe5 | string "Peer operation not removed"
    mov      r0, #1                   @ 02041468 0100a0e3
    mov      r1, #4                   @ 0204146C 0410a0e3
    mov      r2, #2                   @ 02041470 0220a0e3
    bl       sub_02035E3C             @ 02041474 70d2ffeb
    pop      {r4, pc}                 @ 02041478 1080bde8
loc_0204147C:
    ldr      r2, [r0, #0x44]          @ 0204147C 442090e5
    ldr      r1, [r0, #0x48]          @ 02041480 481090e5
    cmp      r2, r1                   @ 02041484 010052e1
    cmpeq    r2, r4                   @ 02041488 04005201
    ldreq    r1, [r4, #0xc]           @ 0204148C 0c109405
    streq    r1, [r0, #0x48]          @ 02041490 48108005
    streq    r1, [r0, #0x44]          @ 02041494 44108005
    streq    r1, [r0, #0x40]          @ 02041498 40108005
    beq      loc_020414F8             @ 0204149C 1500000a
    cmp      r2, r4                   @ 020414A0 040052e1
    ldreq    r1, [r2, #0xc]           @ 020414A4 0c109205
    streq    r1, [r0, #0x44]          @ 020414A8 44108005
    streq    r1, [r0, #0x40]          @ 020414AC 40108005
    beq      loc_020414F8             @ 020414B0 1000000a
    ldr      r0, [r2, #0xc]           @ 020414B4 0c0092e5
    cmp      r0, r4                   @ 020414B8 040050e1
    beq      loc_020414F0             @ 020414BC 0b00000a
loc_020414C0:
    cmp      r0, #0                   @ 020414C0 000050e3
    bne      loc_020414E0             @ 020414C4 0500001a
    mov      r0, #1                   @ 020414C8 0100a0e3
    ldr      r3, [pc, #0x48]          @ 020414CC 48309fe5 | string "Tried to remove peer operation not in list."
    mov      r2, r0                   @ 020414D0 0020a0e1
    mov      r1, #4                   @ 020414D4 0410a0e3
    bl       sub_02035E3C             @ 020414D8 57d2ffeb
    pop      {r4, pc}                 @ 020414DC 1080bde8
loc_020414E0:
    mov      r2, r0                   @ 020414E0 0020a0e1
    ldr      r0, [r0, #0xc]           @ 020414E4 0c0090e5
    cmp      r0, r4                   @ 020414E8 040050e1
    bne      loc_020414C0             @ 020414EC f3ffff1a
loc_020414F0:
    ldr      r0, [r4, #0xc]           @ 020414F0 0c0094e5
    str      r0, [r2, #0xc]           @ 020414F4 0c0082e5
loc_020414F8:
    ldr      r3, [pc, #0x20]          @ 020414F8 20309fe5 | string "Peer operation removed"
    mov      r0, #1                   @ 020414FC 0100a0e3
    mov      r1, #4                   @ 02041500 0410a0e3
    mov      r2, #8                   @ 02041504 0820a0e3
    bl       sub_02035E3C             @ 02041508 4bd2ffeb
    mov      r0, r4                   @ 0204150C 0400a0e1
    bl       sub_02035FE4             @ 02041510 b3d2ffeb
    pop      {r4, pc}                 @ 02041514 1080bde8
    .word    0x0214DAB0          @ 02041518 | ptr to string "Peer operation not removed"
    .word    0x0214DACC          @ 0204151C | ptr to string "Tried to remove peer operation not in list."
    .word    0x0214DAF8          @ 02041520 | ptr to string "Peer operation removed"

@ ======================================================================
@ sub_02041524  [arm]  addr=0x02041524 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02023F68
@   - Called from 0 known site(s)
@ ======================================================================
sub_02041524:
    .arm
    push     {r3, lr}                 @ 02041524 08402de9
    ldr      r0, [r0]                 @ 02041528 000090e5
    bl       sub_02023F68             @ 0204152C 8d8affeb
    mov      r0, r1                   @ 02041530 0100a0e1
    pop      {r3, pc}                 @ 02041534 0880bde8
    .word    0xE5902000          @ 02041538
    .word    0xE5910000          @ 0204153C
    .word    0xE0420000          @ 02041540
    .word    0xE12FFF1E          @ 02041544

@ ======================================================================
@ sub_02041548  [arm]  addr=0x02041548 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_02033BA8, sub_0203F250
@   - Called from 0 known site(s)
@ ======================================================================
sub_02041548:
    .arm
    push     {r3, r4, r5, lr}         @ 02041548 38402de9
    mov      r5, r0                   @ 0204154C 0050a0e1
    ldr      r0, [r5, #8]             @ 02041550 080095e5
    cmp      r0, #0                   @ 02041554 000050e3
    beq      loc_02041590             @ 02041558 0c00000a
    ldr      r0, [r0, #8]             @ 0204155C 080090e5
    bl       sub_02035FE4             @ 02041560 9fd2ffeb
    ldr      r0, [r5, #8]             @ 02041564 080095e5
    mov      r4, #0                   @ 02041568 0040a0e3
    str      r4, [r0, #8]             @ 0204156C 084080e5
    ldr      r0, [r5, #8]             @ 02041570 080095e5
    ldr      r0, [r0, #0xc]           @ 02041574 0c0090e5
    bl       sub_02035FE4             @ 02041578 99d2ffeb
    ldr      r0, [r5, #8]             @ 0204157C 080095e5
    str      r4, [r0, #0xc]           @ 02041580 0c4080e5
    ldr      r0, [r5, #8]             @ 02041584 080095e5
    bl       sub_02035FE4             @ 02041588 95d2ffeb
    str      r4, [r5, #8]             @ 0204158C 084085e5
loc_02041590:
    ldr      r0, [r5, #0xc]           @ 02041590 0c0095e5
    cmp      r0, #0                   @ 02041594 000050e3
    beq      loc_02041618             @ 02041598 1e00000a
    ldr      r0, [r0, #8]             @ 0204159C 080090e5
    bl       sub_02035FE4             @ 020415A0 8fd2ffeb
    ldr      r0, [r5, #0xc]           @ 020415A4 0c0095e5
    mov      r4, #0                   @ 020415A8 0040a0e3
    str      r4, [r0, #8]             @ 020415AC 084080e5
    ldr      r0, [r5, #0xc]           @ 020415B0 0c0095e5
    ldr      r0, [r0, #0xc]           @ 020415B4 0c0090e5
    bl       sub_02035FE4             @ 020415B8 89d2ffeb
    ldr      r0, [r5, #0xc]           @ 020415BC 0c0095e5
    str      r4, [r0, #0xc]           @ 020415C0 0c4080e5
    ldr      r0, [r5, #0xc]           @ 020415C4 0c0095e5
    ldr      r0, [r0, #0x10]          @ 020415C8 100090e5
    bl       sub_02035FE4             @ 020415CC 84d2ffeb
    ldr      r0, [r5, #0xc]           @ 020415D0 0c0095e5
    str      r4, [r0, #0x10]          @ 020415D4 104080e5
    ldr      r0, [r5, #0xc]           @ 020415D8 0c0095e5
    ldr      r0, [r0, #0x14]          @ 020415DC 140090e5
    bl       sub_02035FE4             @ 020415E0 7fd2ffeb
    ldr      r0, [r5, #0xc]           @ 020415E4 0c0095e5
    str      r4, [r0, #0x14]          @ 020415E8 144080e5
    ldr      r0, [r5, #0xc]           @ 020415EC 0c0095e5
    ldr      r0, [r0, #0x38]          @ 020415F0 380090e5
    cmp      r0, #0                   @ 020415F4 000050e3
    beq      loc_02041608             @ 020415F8 0200000a
    bl       sub_02033BA8             @ 020415FC 69c9ffeb
    ldr      r0, [r5, #0xc]           @ 02041600 0c0095e5
    str      r4, [r0, #0x38]          @ 02041604 384080e5
loc_02041608:
    ldr      r0, [r5, #0xc]           @ 02041608 0c0095e5
    bl       sub_02035FE4             @ 0204160C 74d2ffeb
    mov      r0, #0                   @ 02041610 0000a0e3
    str      r0, [r5, #0xc]           @ 02041614 0c0085e5
loc_02041618:
    mov      r0, r5                   @ 02041618 0500a0e1
    bl       sub_0203F250             @ 0204161C 0bf7ffeb
    ldr      r0, [r5, #0x14]          @ 02041620 140095e5
    bl       sub_02035FE4             @ 02041624 6ed2ffeb
    mov      r4, #0                   @ 02041628 0040a0e3
    ldr      r0, [r5, #0x1c]          @ 0204162C 1c0095e5
    str      r4, [r5, #0x14]          @ 02041630 144085e5
    bl       sub_02035FE4             @ 02041634 6ad2ffeb
    str      r4, [r5, #0x1c]          @ 02041638 1c4085e5
    pop      {r3, r4, r5, pc}         @ 0204163C 3880bde8

@ ======================================================================
@ sub_02041640  [arm]  addr=0x02041640 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02034000
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041640:
    .arm
    push     {r3, r4, r5, lr}         @ 02041640 38402de9
    ldr      r4, [r0]                 @ 02041644 004090e5
    mov      r5, #0                   @ 02041648 0050a0e3
    str      r5, [r4, #0x5d0]         @ 0204164C d05584e5
    ldr      r0, [pc, #0x2c]          @ 02041650 2c009fe5 | func pointer
    str      r5, [r4, #0x5cc]         @ 02041654 cc5584e5
    str      r0, [sp]                 @ 02041658 00008de5
    ldr      r2, [pc, #0x24]          @ 0204165C 24209fe5 | func pointer
    ldr      r3, [pc, #0x24]          @ 02041660 24309fe5 | ptr 0x02041538
    mov      r0, #0x20                @ 02041664 2000a0e3
    mov      r1, #4                   @ 02041668 0410a0e3
    bl       sub_02034000             @ 0204166C 63caffeb
    cmp      r0, #0                   @ 02041670 000050e3
    movne    r5, #1                   @ 02041674 0150a013
    str      r0, [r4, #0x5c8]         @ 02041678 c80584e5
    mov      r0, r5                   @ 0204167C 0500a0e1
    pop      {r3, r4, r5, pc}         @ 02041680 3880bde8
    .word    0x02041548          @ 02041684 | func pointer -> sub_02041548
    .word    0x02041524          @ 02041688 | func pointer -> sub_02041524
    .word    0x02041538          @ 0204168C

@ ======================================================================
@ filesys_02041690  [arm]  addr=0x02041690 size=0x170  category=filesys
@   - References strings: "\npr\" | "Unexpected data was received from the se" | "\profileid\"
@   - Calls: sub_020446F4, strlen_0201EC70, sub_02044AC8, sub_0203B9A8, sub_020447D0, sub_020201C0, sub_02035FB4, sub_02044AEC ...
@   - Called from 0 known site(s)
@ ======================================================================
filesys_02041690:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02041690 f0412de9
    sub      sp, sp, #0x20            @ 02041694 20d04de2
    mov      r8, r2                   @ 02041698 0280a0e1
    mov      r4, #1                   @ 0204169C 0140a0e3
    mov      r5, r1                   @ 020416A0 0150a0e1
    mov      r1, r8                   @ 020416A4 0810a0e1
    mov      r2, r4                   @ 020416A8 0420a0e1
    mov      r6, r0                   @ 020416AC 0060a0e1
    bl       sub_020446F4             @ 020416B0 0f0c00eb
    cmp      r0, #0                   @ 020416B4 000050e3
    addne    sp, sp, #0x20            @ 020416B8 20d08d12
    movne    r0, #4                   @ 020416BC 0400a013
    popne    {r4, r5, r6, r7, r8, pc} @ 020416C0 f081bd18
    ldr      r1, [pc, #0x124]         @ 020416C4 24119fe5 | string "\npr\"
    mov      r0, r8                   @ 020416C8 0800a0e1
    mov      r2, #5                   @ 020416CC 0520a0e3
    bl       strlen_0201EC70          @ 020416D0 6675ffeb
    cmp      r0, #0                   @ 020416D4 000050e3
    beq      loc_0204170C             @ 020416D8 0b00000a
    ldr      r2, [pc, #0x110]         @ 020416DC 10219fe5 | string "Unexpected data was received from the server."
    mov      r0, r6                   @ 020416E0 0600a0e1
    mov      r1, r4                   @ 020416E4 0410a0e1
    bl       sub_02044AC8             @ 020416E8 f60c00eb
    mov      r5, #3                   @ 020416EC 0350a0e3
    mov      r0, r6                   @ 020416F0 0600a0e1
    mov      r1, r5                   @ 020416F4 0510a0e1
    mov      r2, r4                   @ 020416F8 0420a0e1
    bl       sub_0203B9A8             @ 020416FC a9e8ffeb
    add      sp, sp, #0x20            @ 02041700 20d08de2
    mov      r0, r5                   @ 02041704 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02041708 f081bde8
loc_0204170C:
    add      r7, sp, #0x10            @ 0204170C 10708de2
    ldr      r1, [pc, #0xe0]          @ 02041710 e0109fe5 | string "\profileid\"
    mov      r0, r8                   @ 02041714 0800a0e1
    mov      r2, r7                   @ 02041718 0720a0e1
    mov      r3, #0x10                @ 0204171C 1030a0e3
    bl       sub_020447D0             @ 02041720 2a0c00eb
    cmp      r0, #0                   @ 02041724 000050e3
    bne      loc_0204175C             @ 02041728 0b00001a
    ldr      r2, [pc, #0xc0]          @ 0204172C c0209fe5 | string "Unexpected data was received from the server."
    mov      r0, r6                   @ 02041730 0600a0e1
    mov      r1, r4                   @ 02041734 0410a0e1
    bl       sub_02044AC8             @ 02041738 e20c00eb
    mov      r5, #3                   @ 0204173C 0350a0e3
    mov      r0, r6                   @ 02041740 0600a0e1
    mov      r1, r5                   @ 02041744 0510a0e1
    mov      r2, r4                   @ 02041748 0420a0e1
    bl       sub_0203B9A8             @ 0204174C 95e8ffeb
    add      sp, sp, #0x20            @ 02041750 20d08de2
    mov      r0, r5                   @ 02041754 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02041758 f081bde8
loc_0204175C:
    mov      r0, r7                   @ 0204175C 0700a0e1
    bl       sub_020201C0             @ 02041760 967affeb
    ldr      r2, [r5, #0xc]           @ 02041764 0c2095e5
    ldr      r1, [r5, #0x10]          @ 02041768 101095e5
    mov      r8, r0                   @ 0204176C 0080a0e1
    str      r2, [sp, #8]             @ 02041770 08208de5
    str      r1, [sp, #0xc]           @ 02041774 0c108de5
    cmp      r2, #0                   @ 02041778 000052e3
    add      r7, sp, #8               @ 0204177C 08708de2
    beq      loc_020417D8             @ 02041780 1400000a
    mov      r0, #8                   @ 02041784 0800a0e3
    bl       sub_02035FB4             @ 02041788 09d2ffeb
    movs     r3, r0                   @ 0204178C 0030b0e1
    bne      loc_020417AC             @ 02041790 0500001a
    ldr      r1, [pc, #0x60]          @ 02041794 60109fe5 | string "Out of memory."
    mov      r0, r6                   @ 02041798 0600a0e1
    bl       sub_02044AEC             @ 0204179C d20c00eb
    add      sp, sp, #0x20            @ 020417A0 20d08de2
    mov      r0, r4                   @ 020417A4 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020417A8 f081bde8
loc_020417AC:
    str      r8, [r3, #4]             @ 020417AC 048083e5
    mov      r1, #0                   @ 020417B0 0010a0e3
    str      r1, [r3]                 @ 020417B4 001083e5
    str      r5, [sp]                 @ 020417B8 00508de5
    str      r1, [sp, #4]             @ 020417BC 04108de5
    mov      r0, r6                   @ 020417C0 0600a0e1
    ldm      r7, {r1, r2}             @ 020417C4 060097e8
    bl       sub_0203BA2C             @ 020417C8 97e8ffeb
    cmp      r0, #0                   @ 020417CC 000050e3
    addne    sp, sp, #0x20            @ 020417D0 20d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020417D4 f081bd18
loc_020417D8:
    mov      r0, r6                   @ 020417D8 0600a0e1
    mov      r1, r5                   @ 020417DC 0510a0e1
    bl       sub_0203FD6C             @ 020417E0 61f9ffeb
    mov      r0, #0                   @ 020417E4 0000a0e3
    add      sp, sp, #0x20            @ 020417E8 20d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020417EC f081bde8
    .word    0x0214DB10          @ 020417F0 | ptr to string "\npr\"
    .word    0x0214DB18          @ 020417F4 | ptr to string "Unexpected data was received from the server."
    .word    0x0214DB48          @ 020417F8 | ptr to string "\profileid\"
    .word    0x0214DB54          @ 020417FC | ptr to string "Out of memory."

@ ======================================================================
@ sub_02041800  [arm]  addr=0x02041800 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020418B8, sub_0203413C
@   - Called from 4 known site(s)
@ ======================================================================
sub_02041800:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02041800 f8412de9
    sub      sp, sp, #0x24            @ 02041804 24d04de2
    mov      r8, r0                   @ 02041808 0080a0e1
    mov      r7, r1                   @ 0204180C 0170a0e1
    cmp      r7, #0                   @ 02041810 000057e3
    ldr      r5, [r8]                 @ 02041814 005098e5
    addle    sp, sp, #0x24            @ 02041818 24d08dd2
    movle    r0, #0                   @ 0204181C 0000a0d3
    pople    {r3, r4, r5, r6, r7, r8, pc} @ 02041820 f881bdd8
    add      r4, sp, #0               @ 02041824 00408de2
    mov      r2, r4                   @ 02041828 0420a0e1
    bl       sub_020418B8             @ 0204182C 210000eb
    cmp      r0, #0                   @ 02041830 000050e3
    ldrne    r0, [sp]                 @ 02041834 00009d15
    addne    sp, sp, #0x24            @ 02041838 24d08d12
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 0204183C f881bd18
    mov      r6, #0                   @ 02041840 0060a0e3
    add      r3, sp, #4               @ 02041844 04308de2
    mov      r2, r3                   @ 02041848 0320a0e1
    mov      r0, r6                   @ 0204184C 0600a0e1
    mov      r1, r6                   @ 02041850 0610a0e1
    stm      r2!, {r0, r1}            @ 02041854 0300a2e8
    stm      r2!, {r0, r1}            @ 02041858 0300a2e8
    stm      r2!, {r0, r1}            @ 0204185C 0300a2e8
    stm      r2, {r0, r1}             @ 02041860 030082e8
    str      r7, [sp, #4]             @ 02041864 04708de5
    str      r6, [sp, #8]             @ 02041868 08608de5
    str      r6, [sp, #0x14]          @ 0204186C 14608de5
    str      r6, [sp, #0x18]          @ 02041870 18608de5
    str      r6, [sp, #0x20]          @ 02041874 20608de5
    str      r6, [sp, #0x1c]          @ 02041878 1c608de5
    ldr      r0, [r5, #0x5c8]         @ 0204187C c80595e5
    mov      r1, r3                   @ 02041880 0310a0e1
    bl       sub_0203413C             @ 02041884 2ccaffeb
    ldr      r1, [r5, #0x5cc]         @ 02041888 cc1595e5
    mov      r0, r8                   @ 0204188C 0800a0e1
    add      r3, r1, #1               @ 02041890 013081e2
    mov      r1, r7                   @ 02041894 0710a0e1
    mov      r2, r4                   @ 02041898 0420a0e1
    str      r3, [r5, #0x5cc]         @ 0204189C cc3585e5
    bl       sub_020418B8             @ 020418A0 040000eb
    cmp      r0, #0                   @ 020418A4 000050e3
    ldrne    r6, [sp]                 @ 020418A8 00609d15
    mov      r0, r6                   @ 020418AC 0600a0e1
    add      sp, sp, #0x24            @ 020418B0 24d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020418B4 f881bde8

@ ======================================================================
@ sub_020418B8  [arm]  addr=0x020418B8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0203421C
@   - Called from 12 known site(s)
@ ======================================================================
sub_020418B8:
    .arm
    push     {r4, lr}                 @ 020418B8 10402de9
    sub      sp, sp, #0x20            @ 020418BC 20d04de2
    ldr      r0, [r0]                 @ 020418C0 000090e5
    mov      r4, r2                   @ 020418C4 0240a0e1
    str      r1, [sp]                 @ 020418C8 00108de5
    ldr      r0, [r0, #0x5c8]         @ 020418CC c80590e5
    add      r1, sp, #0               @ 020418D0 00108de2
    bl       sub_0203421C             @ 020418D4 50caffeb
    cmp      r4, #0                   @ 020418D8 000054e3
    strne    r0, [r4]                 @ 020418DC 00008415
    cmp      r0, #0                   @ 020418E0 000050e3
    movne    r0, #1                   @ 020418E4 0100a013
    moveq    r0, #0                   @ 020418E8 0000a003
    add      sp, sp, #0x20            @ 020418EC 20d08de2
    pop      {r4, pc}                 @ 020418F0 1080bde8

@ ======================================================================
@ filesys_020418F4  [arm]  addr=0x020418F4 size=0x118  category=filesys
@   - References strings: "\dpr\" | "Unexpected data was received from the se" | "Out of memory."
@   - Calls: sub_020446F4, strlen_0201EC70, sub_02044AC8, sub_0203B9A8, sub_02035FB4, sub_02044AEC, sub_0203BA2C, sub_0203FD6C
@   - Called from 0 known site(s)
@ ======================================================================
filesys_020418F4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020418F4 f0412de9
    sub      sp, sp, #0x10            @ 020418F8 10d04de2
    mov      r5, r0                   @ 020418FC 0050a0e1
    mov      r6, r2                   @ 02041900 0260a0e1
    mov      r7, #1                   @ 02041904 0170a0e3
    mov      r4, r1                   @ 02041908 0140a0e1
    mov      r1, r6                   @ 0204190C 0610a0e1
    mov      r2, r7                   @ 02041910 0720a0e1
    ldr      r8, [r5]                 @ 02041914 008095e5
    bl       sub_020446F4             @ 02041918 750b00eb
    cmp      r0, #0                   @ 0204191C 000050e3
    addne    sp, sp, #0x10            @ 02041920 10d08d12
    movne    r0, #4                   @ 02041924 0400a013
    popne    {r4, r5, r6, r7, r8, pc} @ 02041928 f081bd18
    ldr      r1, [pc, #0xcc]          @ 0204192C cc109fe5 | string "\dpr\"
    mov      r0, r6                   @ 02041930 0600a0e1
    mov      r2, #5                   @ 02041934 0520a0e3
    bl       strlen_0201EC70          @ 02041938 cc74ffeb
    cmp      r0, #0                   @ 0204193C 000050e3
    beq      loc_02041974             @ 02041940 0b00000a
    ldr      r2, [pc, #0xb8]          @ 02041944 b8209fe5 | string "Unexpected data was received from the server."
    mov      r0, r5                   @ 02041948 0500a0e1
    mov      r1, r7                   @ 0204194C 0710a0e1
    bl       sub_02044AC8             @ 02041950 5c0c00eb
    mov      r4, #3                   @ 02041954 0340a0e3
    mov      r0, r5                   @ 02041958 0500a0e1
    mov      r1, r4                   @ 0204195C 0410a0e1
    mov      r2, r7                   @ 02041960 0720a0e1
    bl       sub_0203B9A8             @ 02041964 0fe8ffeb
    add      sp, sp, #0x10            @ 02041968 10d08de2
    mov      r0, r4                   @ 0204196C 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02041970 f081bde8
loc_02041974:
    ldr      r1, [r4, #0xc]           @ 02041974 0c1094e5
    ldr      r0, [r4, #0x10]          @ 02041978 100094e5
    str      r1, [sp, #8]             @ 0204197C 08108de5
    str      r0, [sp, #0xc]           @ 02041980 0c008de5
    cmp      r1, #0                   @ 02041984 000051e3
    add      r6, sp, #8               @ 02041988 08608de2
    beq      loc_020419E8             @ 0204198C 1500000a
    mov      r0, #8                   @ 02041990 0800a0e3
    bl       sub_02035FB4             @ 02041994 86d1ffeb
    movs     r3, r0                   @ 02041998 0030b0e1
    bne      loc_020419B8             @ 0204199C 0500001a
    ldr      r1, [pc, #0x60]          @ 020419A0 60109fe5 | string "Out of memory."
    mov      r0, r5                   @ 020419A4 0500a0e1
    bl       sub_02044AEC             @ 020419A8 4f0c00eb
    add      sp, sp, #0x10            @ 020419AC 10d08de2
    mov      r0, r7                   @ 020419B0 0700a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020419B4 f081bde8
loc_020419B8:
    ldr      r0, [r8, #0x1a0]         @ 020419B8 a00198e5
    mov      r1, #0                   @ 020419BC 0010a0e3
    str      r0, [r3, #4]             @ 020419C0 040083e5
    str      r1, [r3]                 @ 020419C4 001083e5
    str      r4, [sp]                 @ 020419C8 00408de5
    str      r1, [sp, #4]             @ 020419CC 04108de5
    mov      r0, r5                   @ 020419D0 0500a0e1
    ldm      r6, {r1, r2}             @ 020419D4 060096e8
    bl       sub_0203BA2C             @ 020419D8 13e8ffeb
    cmp      r0, #0                   @ 020419DC 000050e3
    addne    sp, sp, #0x10            @ 020419E0 10d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 020419E4 f081bd18
loc_020419E8:
    mov      r0, r5                   @ 020419E8 0500a0e1
    mov      r1, r4                   @ 020419EC 0410a0e1
    bl       sub_0203FD6C             @ 020419F0 ddf8ffeb
    mov      r0, #0                   @ 020419F4 0000a0e3
    add      sp, sp, #0x10            @ 020419F8 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020419FC f081bde8
    .word    0x0214DB64          @ 02041A00 | ptr to string "\dpr\"
    .word    0x0214DB18          @ 02041A04 | ptr to string "Unexpected data was received from the server."
    .word    0x0214DB54          @ 02041A08 | ptr to string "Out of memory."

@ ======================================================================
@ sub_02041A0C  [arm]  addr=0x02041A0C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020418B8, sub_020341AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041A0C:
    .arm
    push     {r3, r4, lr}             @ 02041A0C 18402de9
    sub      sp, sp, #4               @ 02041A10 04d04de2
    add      r2, sp, #0               @ 02041A14 00208de2
    ldr      r4, [r0]                 @ 02041A18 004090e5
    bl       sub_020418B8             @ 02041A1C a5ffffeb
    cmp      r0, #0                   @ 02041A20 000050e3
    addeq    sp, sp, #4               @ 02041A24 04d08d02
    popeq    {r3, r4, pc}             @ 02041A28 1880bd08
    ldr      r0, [r4, #0x5c8]         @ 02041A2C c80594e5
    ldr      r1, [sp]                 @ 02041A30 00109de5
    bl       sub_020341AC             @ 02041A34 dcc9ffeb
    add      sp, sp, #4               @ 02041A38 04d08de2
    pop      {r3, r4, pc}             @ 02041A3C 1880bde8

@ ======================================================================
@ sub_02041A40  [arm]  addr=0x02041A40 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02041A40:
    .arm
    ldr      r0, [r0]                 @ 02041A40 000090e5
    ldr      ip, [pc, #4]             @ 02041A44 04c09fe5 | func pointer
    ldr      r0, [r0, #0x5c8]         @ 02041A48 c80590e5
    bx       ip                       @ 02041A4C 1cff2fe1
    .word    0x020341AC          @ 02041A50 | func pointer -> sub_020341AC

@ ======================================================================
@ sub_02041A54  [arm]  addr=0x02041A54 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201EB5C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02041A54:
    .arm
    push     {r4, r5, r6, lr}         @ 02041A54 70402de9
    mov      r6, r1                   @ 02041A58 0160a0e1
    ldr      r4, [r6, #0x10]          @ 02041A5C 104096e5
    mov      r5, r2                   @ 02041A60 0250a0e1
    cmp      r4, #0                   @ 02041A64 000054e3
    beq      loc_02041AAC             @ 02041A68 0f00000a
    ldr      r0, [r5]                 @ 02041A6C 000095e5
    ldr      r1, [r4]                 @ 02041A70 001094e5
    bl       sub_0201EB5C             @ 02041A74 3874ffeb
    cmp      r0, #0                   @ 02041A78 000050e3
    bne      loc_02041AAC             @ 02041A7C 0a00001a
    ldr      r0, [r5, #4]             @ 02041A80 040095e5
    ldr      r1, [r4, #8]             @ 02041A84 081094e5
    bl       sub_0201EB5C             @ 02041A88 3374ffeb
    cmp      r0, #0                   @ 02041A8C 000050e3
    bne      loc_02041AAC             @ 02041A90 0500001a
    ldr      r1, [r5, #8]             @ 02041A94 081095e5
    mov      r0, #1                   @ 02041A98 0100a0e3
    str      r6, [r1]                 @ 02041A9C 006081e5
    str      r0, [r5, #0xc]           @ 02041AA0 0c0085e5
    mov      r0, #0                   @ 02041AA4 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02041AA8 7080bde8
loc_02041AAC:
    mov      r0, #1                   @ 02041AAC 0100a0e3
    pop      {r4, r5, r6, pc}         @ 02041AB0 7080bde8

@ ======================================================================
@ sub_02041AB4  [arm]  addr=0x02041AB4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02041B18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041AB4:
    .arm
    push     {r3, r4, r5, lr}         @ 02041AB4 38402de9
    sub      sp, sp, #0x10            @ 02041AB8 10d04de2
    str      r1, [sp]                 @ 02041ABC 00108de5
    mov      r4, #0                   @ 02041AC0 0040a0e3
    str      r2, [sp, #4]             @ 02041AC4 04208de5
    mov      r5, r3                   @ 02041AC8 0350a0e1
    ldr      r1, [pc, #0x24]          @ 02041ACC 24109fe5 | func pointer
    add      r2, sp, #0               @ 02041AD0 00208de2
    str      r4, [sp, #0xc]           @ 02041AD4 0c408de5
    str      r5, [sp, #8]             @ 02041AD8 08508de5
    bl       sub_02041B18             @ 02041ADC 0d0000eb
    ldr      r0, [sp, #0xc]           @ 02041AE0 0c009de5
    cmp      r0, #0                   @ 02041AE4 000050e3
    streq    r4, [r5]                 @ 02041AE8 00408505
    mov      r0, #0                   @ 02041AEC 0000a0e3
    add      sp, sp, #0x10            @ 02041AF0 10d08de2
    pop      {r3, r4, r5, pc}         @ 02041AF4 3880bde8
    .word    0x02041A54          @ 02041AF8 | func pointer -> sub_02041A54

@ ======================================================================
@ sub_02041AFC  [arm]  addr=0x02041AFC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02041AFC:
    .arm
    push     {r3, lr}                 @ 02041AFC 08402de9
    mov      ip, r0                   @ 02041B00 00c0a0e1
    ldr      r2, [r1, #8]             @ 02041B04 082091e5
    ldm      r1, {r0, r3}             @ 02041B08 090091e8
    mov      r1, ip                   @ 02041B0C 0c10a0e1
    blx      r3                       @ 02041B10 33ff2fe1
    pop      {r3, pc}                 @ 02041B14 0880bde8

@ ======================================================================
@ sub_02041B18  [arm]  addr=0x02041B18 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020342D4
@   - Called from 5 known site(s)
@ ======================================================================
sub_02041B18:
    .arm
    stmdb    sp!, {lr}                @ 02041B18 00402de9
    sub      sp, sp, #0xc             @ 02041B1C 0cd04de2
    ldr      r3, [r0]                 @ 02041B20 003090e5
    str      r1, [sp, #4]             @ 02041B24 04108de5
    str      r2, [sp, #8]             @ 02041B28 08208de5
    str      r0, [sp]                 @ 02041B2C 00008de5
    ldr      r0, [r3, #0x5c8]         @ 02041B30 c80593e5
    ldr      r1, [pc, #0x18]          @ 02041B34 18109fe5 | func pointer
    add      r2, sp, #0               @ 02041B38 00208de2
    bl       sub_020342D4             @ 02041B3C e4c9ffeb
    cmp      r0, #0                   @ 02041B40 000050e3
    moveq    r0, #1                   @ 02041B44 0100a003
    movne    r0, #0                   @ 02041B48 0000a013
    add      sp, sp, #0xc             @ 02041B4C 0cd08de2
    ldm      sp!, {pc}                @ 02041B50 0080bde8
    .word    0x02041AFC          @ 02041B54 | func pointer -> sub_02041AFC
    .word    0xE5910008          @ 02041B58
    .word    0xE3500000          @ 02041B5C
    .word    0x0A000005          @ 02041B60
    .word    0xE5923000          @ 02041B64
    .word    0xE5900000          @ 02041B68
    .word    0xE1530000          @ 02041B6C
    .word    0x05821004          @ 02041B70
    .word    0x03A00000          @ 02041B74
    .word    0x012FFF1E          @ 02041B78
    .word    0xE591000C          @ 02041B7C
    .word    0xE3500000          @ 02041B80
    .word    0x0A000005          @ 02041B84
    .word    0xE5923000          @ 02041B88
    .word    0xE5900000          @ 02041B8C
    .word    0xE1530000          @ 02041B90
    .word    0x05821004          @ 02041B94
    .word    0x03A00000          @ 02041B98
    .word    0x012FFF1E          @ 02041B9C
    .word    0xE3A00001          @ 02041BA0
    .word    0xE12FFF1E          @ 02041BA4

@ ======================================================================
@ sub_02041BA8  [arm]  addr=0x02041BA8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02041B18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041BA8:
    .arm
    push     {r3, lr}                 @ 02041BA8 08402de9
    sub      sp, sp, #8               @ 02041BAC 08d04de2
    str      r1, [sp]                 @ 02041BB0 00108de5
    mov      r3, #0                   @ 02041BB4 0030a0e3
    ldr      r1, [pc, #0x14]          @ 02041BB8 14109fe5 | ptr 0x02041B58
    add      r2, sp, #0               @ 02041BBC 00208de2
    str      r3, [sp, #4]             @ 02041BC0 04308de5
    bl       sub_02041B18             @ 02041BC4 d3ffffeb
    ldr      r0, [sp, #4]             @ 02041BC8 04009de5
    add      sp, sp, #8               @ 02041BCC 08d08de2
    pop      {r3, pc}                 @ 02041BD0 0880bde8
    .word    0x02041B58          @ 02041BD4

@ ======================================================================
@ sub_02041BD8  [arm]  addr=0x02041BD8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041BD8:
    .arm
    push     {r3, r4, r5, lr}         @ 02041BD8 38402de9
    mov      r5, r0                   @ 02041BDC 0050a0e1
    ldr      r0, [r5, #0xc]           @ 02041BE0 0c0095e5
    bl       sub_02035FE4             @ 02041BE4 fed0ffeb
    mov      r4, #0                   @ 02041BE8 0040a0e3
    ldr      r0, [r5, #8]             @ 02041BEC 080095e5
    str      r4, [r5, #0xc]           @ 02041BF0 0c4085e5
    bl       sub_02035FE4             @ 02041BF4 fad0ffeb
    mov      r0, r5                   @ 02041BF8 0500a0e1
    str      r4, [r5, #8]             @ 02041BFC 084085e5
    bl       sub_02035FE4             @ 02041C00 f7d0ffeb
    pop      {r3, r4, r5, pc}         @ 02041C04 3880bde8

@ ======================================================================
@ sub_02041C08  [arm]  addr=0x02041C08 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02035FE4, sub_02033BA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02041C08:
    .arm
    push     {r3, r4, r5, lr}         @ 02041C08 38402de9
    mov      r5, r0                   @ 02041C0C 0050a0e1
    ldr      r0, [r5, #8]             @ 02041C10 080095e5
    bl       sub_02035FE4             @ 02041C14 f2d0ffeb
    mov      r4, #0                   @ 02041C18 0040a0e3
    ldr      r0, [r5, #0xc]           @ 02041C1C 0c0095e5
    str      r4, [r5, #8]             @ 02041C20 084085e5
    bl       sub_02035FE4             @ 02041C24 eed0ffeb
    ldr      r0, [r5, #0x10]          @ 02041C28 100095e5
    str      r4, [r5, #0xc]           @ 02041C2C 0c4085e5
    bl       sub_02035FE4             @ 02041C30 ebd0ffeb
    ldr      r0, [r5, #0x14]          @ 02041C34 140095e5
    str      r4, [r5, #0x10]          @ 02041C38 104085e5
    bl       sub_02035FE4             @ 02041C3C e8d0ffeb
    ldr      r0, [r5, #0x38]          @ 02041C40 380095e5
    str      r4, [r5, #0x14]          @ 02041C44 144085e5
    bl       sub_02033BA8             @ 02041C48 d6c7ffeb
    mov      r0, r5                   @ 02041C4C 0500a0e1
    str      r4, [r5, #0x38]          @ 02041C50 384085e5
    bl       sub_02035FE4             @ 02041C54 e2d0ffeb
    pop      {r3, r4, r5, pc}         @ 02041C58 3880bde8

@ ======================================================================
@ sub_02041C5C  [arm]  addr=0x02041C5C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02041C5C:
    .arm
    cmp      r0, #0                   @ 02041C5C 000050e3
    beq      loc_02041C94             @ 02041C60 0b00000a
    ldr      r1, [r0, #0x10]          @ 02041C64 101090e5
    cmp      r1, #0                   @ 02041C68 000051e3
    ldreq    r1, [r0, #8]             @ 02041C6C 08109005
    cmpeq    r1, #0                   @ 02041C70 00005103
    ldreq    r1, [r0, #0xc]           @ 02041C74 0c109005
    cmpeq    r1, #0                   @ 02041C78 00005103
    ldreq    r1, [r0, #0x1c]          @ 02041C7C 1c109005
    cmpeq    r1, #0                   @ 02041C80 00005103
    ldreq    r0, [r0, #0x14]          @ 02041C84 14009005
    cmpeq    r0, #0                   @ 02041C88 00005003
    moveq    r0, #1                   @ 02041C8C 0100a003
    bxeq     lr                       @ 02041C90 1eff2f01
loc_02041C94:
    mov      r0, #0                   @ 02041C94 0000a0e3
    bx       lr                       @ 02041C98 1eff2fe1

