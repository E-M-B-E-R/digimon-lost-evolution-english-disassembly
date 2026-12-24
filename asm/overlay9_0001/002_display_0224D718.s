@ FILE 002_display_0224D718.s  addr=0x0224D718-0x022542A8  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_0224D718  [arm]  addr=0x0224D718 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0224D734, display_0224D7B4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0224D718:
    .arm
    push     {r3, lr}                 @ 0224D718 08402de9
    bl       display_0224D734         @ 0224D71C 040000eb
    bl       display_0224D7B4         @ 0224D720 230000eb
    ldr      r0, [pc, #4]             @ 0224D724 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224D728 51e4ffeb
    pop      {r3, pc}                 @ 0224D72C 0880bde8
    .word    0x0224DAEC          @ 0224D730 | func pointer -> display_0224DAEC

@ ======================================================================
@ display_0224D734  [arm]  addr=0x0224D734 size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jb4Error.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_0224D734:
    .arm
    push     {r3, lr}                 @ 0224D734 08402de9
    ldr      r0, [pc, #0x64]          @ 0224D738 64009fe5 | string "char/jb4Error.nsc.l"
    ldr      r1, [pc, #0x64]          @ 0224D73C 64109fe5 | func pointer
    bl       sub_02242C24             @ 0224D740 37d5ffeb
    ldr      r3, [pc, #0x60]          @ 0224D744 60309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x60]          @ 0224D748 60109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 0224D74C b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 0224D750 012a43e2
    bic      r0, r0, #3               @ 0224D754 0300c0e3
    orr      r0, r0, #3               @ 0224D758 030080e3
    strh     r0, [r3]                 @ 0224D75C b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 0224D760 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 0224D764 0300c0e3
    orr      r0, r0, #3               @ 0224D768 030080e3
    strh     r0, [r3, #2]             @ 0224D76C b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 0224D770 b000d2e1
    bic      r0, r0, #3               @ 0224D774 0300c0e3
    orr      r0, r0, #3               @ 0224D778 030080e3
    strh     r0, [r2]                 @ 0224D77C b000c2e1
    ldrh     r0, [r1]                 @ 0224D780 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0224D784 0300c0e3
    orr      r0, r0, #3               @ 0224D788 030080e3
    strh     r0, [r1]                 @ 0224D78C b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 0224D790 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0224D794 0300c0e3
    orr      r0, r0, #3               @ 0224D798 030080e3
    strh     r0, [r1, #2]             @ 0224D79C b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 0224D7A0 0880bde8
    .word    0x02260F78          @ 0224D7A4 | ptr to string "char/jb4Error.nsc.l"
    .word    0x02002900          @ 0224D7A8
    .word    0x04001008          @ 0224D7AC | HW: Engine B display regs
    .word    0x0400000A          @ 0224D7B0 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_0224D7B4  [arm]  addr=0x0224D7B4 size=0x338  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_022468D4, thunk_022468FC, display_0225B48C, sub_02246A64, sub_0225CC60, sub_0225B7E4, sub_02242E1C, sub_0225B890 ...
@   - Called from 1 known site(s)
@ ======================================================================
display_0224D7B4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0224D7B4 f0432de9
    sub      sp, sp, #0x2c            @ 0224D7B8 2cd04de2
    mov      r5, #0                   @ 0224D7BC 0050a0e3
    add      r1, sp, #0x18            @ 0224D7C0 18108de2
    mov      r0, r5                   @ 0224D7C4 0500a0e1
    mov      r4, #2                   @ 0224D7C8 0240a0e3
    bl       sub_022468D4             @ 0224D7CC 40e4ffeb
    ldr      r0, [pc, #0x2e8]         @ 0224D7D0 e8029fe5
    ldr      r2, [pc, #0x2e8]         @ 0224D7D4 e8229fe5
    ldr      r1, [r0]                 @ 0224D7D8 001090e5
    cmp      r1, r2                   @ 0224D7DC 020051e1
    bge      loc_0224D9E8             @ 0224D7E0 800000aa
    sub      r0, r2, #1               @ 0224D7E4 010042e2
    cmp      r1, r0                   @ 0224D7E8 000051e1
    movge    r5, r4                   @ 0224D7EC 0450a0a1
    bge      loc_0224D9E8             @ 0224D7F0 7c0000aa
    sub      r0, r2, #2               @ 0224D7F4 020042e2
    cmp      r1, r0                   @ 0224D7F8 000051e1
    movge    r5, #0x13                @ 0224D7FC 1350a0a3
    bge      loc_0224D9E8             @ 0224D800 780000aa
    sub      r0, r2, #8               @ 0224D804 080042e2
    cmp      r1, r0                   @ 0224D808 000051e1
    movge    r5, r4                   @ 0224D80C 0450a0a1
    bge      loc_0224D9E8             @ 0224D810 740000aa
    sub      r0, r2, #9               @ 0224D814 090042e2
    cmp      r1, r0                   @ 0224D818 000051e1
    movge    r5, #0x12                @ 0224D81C 1250a0a3
    bge      loc_0224D9E8             @ 0224D820 700000aa
    sub      r0, r2, #0xa             @ 0224D824 0a0042e2
    cmp      r1, r0                   @ 0224D828 000051e1
    .thumb
loc_0224D82C:
    str      r4, [r0, r0]             @ 0224D82C 0450
    adr      r1, #0x280               @ 0224D82E a0a1
    lsls     r4, r5, #1               @ 0224D830 6c00
    add      r2, sp, #0               @ 0224D832 00aa
    movs     r3, r1                   @ 0224D834 0b00
    b        loc_0224DCBE             @ 0224D836 42e2
    .word    0xE1510000          @ 0224D838
    .word    0xA3A05003          @ 0224D83C
    .word    0xAA000068          @ 0224D840
    .word    0xE2420FE1          @ 0224D844
    .word    0xE1510000          @ 0224D848
    .word    0xA1A05004          @ 0224D84C
    .word    0xAA000064          @ 0224D850
    .word    0xE59F026C          @ 0224D854
    .word    0xE1510000          @ 0224D858
    .word    0xAA000061          @ 0224D85C
    .word    0xE2400FFA          @ 0224D860
    .word    0xE1510000          @ 0224D864
    .word    0xA3A05013          @ 0224D868
    .word    0xAA00005D          @ 0224D86C
    .word    0xE59F0254          @ 0224D870
    .word    0xE1510000          @ 0224D874
    .word    0xAA00005A          @ 0224D878
    .word    0xE2402003          @ 0224D87C
    .word    0xE1510002          @ 0224D880
    .word    0xA3A05007          @ 0224D884
    .word    0xAA000056          @ 0224D888
    .word    0xE2402004          @ 0224D88C
    .word    0xE1510002          @ 0224D890
    .word    0xA3A05005          @ 0224D894
    .word    0xAA000052          @ 0224D898
    .word    0xE2402063          @ 0224D89C
    .word    0xE1510002          @ 0224D8A0
    .word    0xAA00004F          @ 0224D8A4
    .word    0xE2402064          @ 0224D8A8
    .word    0xE1510002          @ 0224D8AC
    .word    0xBA000004          @ 0224D8B0
    .word    0xE59D0018          @ 0224D8B4
    .word    0xE3500002          @ 0224D8B8
    .word    0x03A05005          @ 0224D8BC
    .word    0x13A05007          @ 0224D8C0
    .word    0xEA000047          @ 0224D8C4
    .word    0xE59F3200          @ 0224D8C8
    .word    0xE1510003          @ 0224D8CC
    .word    0xAA000044          @ 0224D8D0
    .word    0xE2432001          @ 0224D8D4
    .word    0xE1510002          @ 0224D8D8
    .word    0xBA000004          @ 0224D8DC
    .word    0xE59D0018          @ 0224D8E0
    .word    0xE3500002          @ 0224D8E4
    .word    0x03A05005          @ 0224D8E8
    .word    0x13A05008          @ 0224D8EC
    .word    0xEA00003C          @ 0224D8F0
    .word    0xE2432004          @ 0224D8F4
    .word    0xE1510002          @ 0224D8F8
    .word    0xA3A05009          @ 0224D8FC
    .word    0xAA000038          @ 0224D900
    .word    0xE2432005          @ 0224D904
    .word    0xE1510002          @ 0224D908
    .word    0xA3A05005          @ 0224D90C
    .word    0xAA000034          @ 0224D910
    .word    0xE2432065          @ 0224D914
    .word    0xE1510002          @ 0224D918
    .word    0xAA000031          @ 0224D91C
    .word    0xE24320C9          @ 0224D920
    .word    0xE1510002          @ 0224D924
    .word    0xA3A05014          @ 0224D928
    .word    0xAA00002D          @ 0224D92C
    .word    0xE24320CC          @ 0224D930
    .word    0xE1510002          @ 0224D934
    .word    0xA3A05015          @ 0224D938
    .word    0xAA000029          @ 0224D93C
    .word    0xE24320CD          @ 0224D940
    .word    0xE1510002          @ 0224D944
    .word    0xA3A05004          @ 0224D948
    .word    0xAA000025          @ 0224D94C
    .word    0xE2400E7D          @ 0224D950
    .word    0xE1510000          @ 0224D954
    .word    0xAA000022          @ 0224D958
    .word    0xE2430FE2          @ 0224D95C
    .word    0xE1510000          @ 0224D960
    .word    0xA3A0500A          @ 0224D964
    .word    0xAA00001E          @ 0224D968
    .word    0xE59F2160          @ 0224D96C
    .word    0xE1510002          @ 0224D970
    .word    0xA3A05016          @ 0224D974
    .word    0xAA00001A          @ 0224D978
    .word    0xE2420060          @ 0224D97C
    .word    0xE1510000          @ 0224D980
    .word    0xAA000017          @ 0224D984
    .word    0xE2420064          @ 0224D988
    .word    0xE1510000          @ 0224D98C
    .word    0xA3A0500B          @ 0224D990
    .word    0xAA000013          @ 0224D994
    .word    0xE24200C4          @ 0224D998
    .word    0xE1510000          @ 0224D99C
    .word    0xAA000010          @ 0224D9A0
    .word    0xE24200C8          @ 0224D9A4
    .word    0xE1510000          @ 0224D9A8
    .word    0xA3A0500B          @ 0224D9AC
    .word    0xAA00000C          @ 0224D9B0
    .word    0xE2420F4A          @ 0224D9B4
    .word    0xE1510000          @ 0224D9B8
    .word    0xAA000009          @ 0224D9BC
    .word    0xE2420F63          @ 0224D9C0
    .word    0xE1510000          @ 0224D9C4
    .word    0xA1A05004          @ 0224D9C8
    .word    0xAA000005          @ 0224D9CC
    .word    0xE2420FF9          @ 0224D9D0
    .word    0xE1510000          @ 0224D9D4
    .word    0xAA000002          @ 0224D9D8
    .word    0xE2420E51          @ 0224D9DC
    .word    0xE1510000          @ 0224D9E0
    .word    0xA1A05004          @ 0224D9E4
    .arm
loc_0224D9E8:
    bl       thunk_022468FC           @ 0224D9E8 c3e3ffeb
    ldr      r1, [pc, #0xe4]          @ 0224D9EC e4109fe5 | ptr 0x0226000C
    mov      sb, #0                   @ 0224D9F0 0090a0e3
    ldrb     r1, [r1, r0]             @ 0224D9F4 0010d1e7
    mov      r0, sb                   @ 0224D9F8 0900a0e1
    bl       display_0225B48C         @ 0224D9FC a23600eb
    ldr      r1, [pc, #0xd4]          @ 0224DA00 d4109fe5
    mov      r8, r0                   @ 0224DA04 0080a0e1
    ldr      r0, [r1]                 @ 0224DA08 000091e5
    mov      r1, r5                   @ 0224DA0C 0510a0e1
    bl       sub_02246A64             @ 0224DA10 13e4ffeb
    ldr      r3, [pc, #0xa4]          @ 0224DA14 a4309fe5
    mov      r5, #8                   @ 0224DA18 0850a0e3
    ldr      r3, [r3]                 @ 0224DA1C 003093e5
    add      r6, sp, #0x10            @ 0224DA20 10608de2
    mov      r7, r0                   @ 0224DA24 0070a0e1
    ldr      r2, [pc, #0xb0]          @ 0224DA28 b0209fe5 | ptr 0x02260F8C
    mov      r0, r6                   @ 0224DA2C 0600a0e1
    mov      r1, r5                   @ 0224DA30 0510a0e1
    rsb      r3, r3, #0               @ 0224DA34 003063e2
    bl       sub_02004F8C             @ 0224DA38 53ddf6eb
    mov      r2, r5                   @ 0224DA3C 0520a0e1
    add      r5, sp, #0x1c            @ 0224DA40 1c508de2
    mov      r1, r6                   @ 0224DA44 0610a0e1
    mov      r0, r5                   @ 0224DA48 0500a0e1
    bl       sub_0225CC60             @ 0224DA4C 833c00eb
    bl       thunk_022468FC           @ 0224DA50 a9e3ffeb
    lsl      r1, r0, #2               @ 0224DA54 0011a0e1
    ldr      r0, [pc, #0x84]          @ 0224DA58 84009fe5 | ptr 0x0226001E
    ldrh     r6, [r0, r1]             @ 0224DA5C b16090e1
    bl       thunk_022468FC           @ 0224DA60 a5e3ffeb
    lsl      r3, r0, #2               @ 0224DA64 0031a0e1
    ldr      r1, [pc, #0x78]          @ 0224DA68 78109fe5 | ptr 0x0226001C
    mov      r0, #0xa                 @ 0224DA6C 0a00a0e3
    ldrh     r1, [r1, r3]             @ 0224DA70 b31091e1
    stm      sp, {r0, r5, sb}         @ 0224DA74 21028de8
    mov      r2, r6                   @ 0224DA78 0620a0e1
    mov      r0, r8                   @ 0224DA7C 0800a0e1
    mov      r3, r4                   @ 0224DA80 0430a0e1
    bl       sub_0225B7E4             @ 0224DA84 563700eb
    bl       sub_02242E1C             @ 0224DA88 e3d4ffeb
    mov      r1, #0x5e                @ 0224DA8C 5e10a0e3
    stm      sp, {r1, r4}             @ 0224DA90 12008de8
    str      r0, [sp, #8]             @ 0224DA94 08008de5
    mov      r0, r8                   @ 0224DA98 0800a0e1
    mov      r1, #0xd                 @ 0224DA9C 0d10a0e3
    mov      r2, #0x3c                @ 0224DAA0 3c20a0e3
    mov      r3, #0xe6                @ 0224DAA4 e630a0e3
    str      r7, [sp, #0xc]           @ 0224DAA8 0c708de5
    bl       sub_0225B890             @ 0224DAAC 773700eb
    mov      r0, r8                   @ 0224DAB0 0800a0e1
    bl       sub_0225B9F8             @ 0224DAB4 cf3700eb
    add      sp, sp, #0x2c            @ 0224DAB8 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0224DABC f083bde8
    .word    0x02263FE8          @ 0224DAC0
    .word    0xFFFFB17D          @ 0224DAC4
    .word    0xFFFFA629          @ 0224DAC8
    .word    0xFFFF3CB1          @ 0224DACC
    .word    0xFFFF3866          @ 0224DAD0
    .word    0xFFFF34DD          @ 0224DAD4
    .word    0x0226000C          @ 0224DAD8
    .word    0x02263F98          @ 0224DADC
    .word    0x02260F8C          @ 0224DAE0
    .word    0x0226001E          @ 0224DAE4
    .word    0x0226001C          @ 0224DAE8

@ ======================================================================
@ display_0224DAEC  [arm]  addr=0x0224DAEC size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on
@   - Called from 0 known site(s)
@ ======================================================================
display_0224DAEC:
    .arm
    push     {r3, r4, r5, lr}         @ 0224DAEC 38402de9
    mov      r5, #0                   @ 0224DAF0 0050a0e3
    mov      r4, #0x15                @ 0224DAF4 1540a0e3
    mov      r1, r5                   @ 0224DAF8 0510a0e1
    mov      r2, r4                   @ 0224DAFC 0420a0e1
    mov      r0, #2                   @ 0224DB00 0200a0e3
    mov      r3, #8                   @ 0224DB04 0830a0e3
    bl       display_0225AFD8         @ 0224DB08 323500eb
    mov      r0, r5                   @ 0224DB0C 0500a0e1
    mov      r1, r4                   @ 0224DB10 0410a0e1
    bl       gx_disp_layers_on        @ 0224DB14 d53700eb
    .thumb
loc_0224DB18:
    movs     r4, r0                   @ 0224DB18 0400
    b        loc_0224D65C             @ 0224DB1A 9fe5
    .word    0xEBFFE354          @ 0224DB1C
    .word    0xE8BD8038          @ 0224DB20
    .word    0x0224DB28          @ 0224DB24 | func pointer -> sub_0224DB28

@ ======================================================================
@ sub_0224DB28  [arm]  addr=0x0224DB28 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DB28:
    .arm
    push     {r3, lr}                 @ 0224DB28 08402de9
    mov      r0, #1                   @ 0224DB2C 0100a0e3
    bl       sub_0225AFB4             @ 0224DB30 1f3500eb
    cmp      r0, #0                   @ 0224DB34 000050e3
    popne    {r3, pc}                 @ 0224DB38 0880bd18
    mov      r0, #0                   @ 0224DB3C 0000a0e3
    bl       sub_0225AFB4             @ 0224DB40 1b3500eb
    cmp      r0, #0                   @ 0224DB44 000050e3
    popne    {r3, pc}                 @ 0224DB48 0880bd18
    mov      r0, #4                   @ 0224DB4C 0400a0e3
    bl       sub_02242CB4             @ 0224DB50 57d4ffeb
    ldr      r0, [pc, #4]             @ 0224DB54 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224DB58 45e3ffeb
    pop      {r3, pc}                 @ 0224DB5C 0880bde8
    .word    0x0224DB64          @ 0224DB60 | func pointer -> sub_0224DB64

@ ======================================================================
@ sub_0224DB64  [arm]  addr=0x0224DB64 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DB64:
    .arm
    push     {r3, lr}                 @ 0224DB64 08402de9
    bl       sub_02242564             @ 0224DB68 7dd2ffeb
    cmn      r0, #2                   @ 0224DB6C 020070e3
    popeq    {r3, pc}                 @ 0224DB70 0880bd08
    bl       sub_022425D4             @ 0224DB74 96d2ffeb
    ldr      r0, [pc, #4]             @ 0224DB78 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224DB7C 3ce3ffeb
    pop      {r3, pc}                 @ 0224DB80 0880bde8
    .word    0x0224DB88          @ 0224DB84 | func pointer -> sub_0224DB88

@ ======================================================================
@ sub_0224DB88  [arm]  addr=0x0224DB88 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224DB9C, thunk_0224DBBC, sub_0224DBC0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DB88:
    .arm
    push     {r3, lr}                 @ 0224DB88 08402de9
    bl       sub_0224DB9C             @ 0224DB8C 020000eb
    bl       thunk_0224DBBC           @ 0224DB90 090000eb
    bl       sub_0224DBC0             @ 0224DB94 090000eb
    pop      {r3, pc}                 @ 0224DB98 0880bde8

@ ======================================================================
@ sub_0224DB9C  [arm]  addr=0x0224DB9C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DB9C:
    .arm
    push     {r3, lr}                 @ 0224DB9C 08402de9
    mov      r0, #1                   @ 0224DBA0 0100a0e3
    bl       sub_0225C258             @ 0224DBA4 ab3900eb
    cmp      r0, #0                   @ 0224DBA8 000050e3
    popeq    {r3, pc}                 @ 0224DBAC 0880bd08
    mov      r0, #0                   @ 0224DBB0 0000a0e3
    bl       sub_02242578             @ 0224DBB4 6fd2ffeb
    pop      {r3, pc}                 @ 0224DBB8 0880bde8

@ ======================================================================
@ thunk_0224DBBC  [arm]  addr=0x0224DBBC size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0224DBBC:
    .arm
    bx       lr                       @ 0224DBBC 1eff2fe1

@ ======================================================================
@ sub_0224DBC0  [arm]  addr=0x0224DBC0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DBC0:
    .arm
    push     {r3, lr}                 @ 0224DBC0 08402de9
    bl       sub_02242564             @ 0224DBC4 66d2ffeb
    cmp      r0, #0                   @ 0224DBC8 000050e3
    popne    {r3, pc}                 @ 0224DBCC 0880bd18
    mov      r0, #6                   @ 0224DBD0 0600a0e3
    bl       sub_022559E0             @ 0224DBD4 811f00eb
    ldr      r0, [pc, #4]             @ 0224DBD8 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224DBDC 24e3ffeb
    pop      {r3, pc}                 @ 0224DBE0 0880bde8
    .word    0x0224DBE8          @ 0224DBE4 | func pointer -> sub_0224DBE8

@ ======================================================================
@ sub_0224DBE8  [arm]  addr=0x0224DBE8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DBE8:
    .arm
    push     {r3, lr}                 @ 0224DBE8 08402de9
    bl       sub_022425EC             @ 0224DBEC 7ed2ffeb
    mov      r0, #8                   @ 0224DBF0 0800a0e3
    bl       sub_0225B1C4             @ 0224DBF4 723500eb
    ldr      r0, [pc, #4]             @ 0224DBF8 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224DBFC 1ce3ffeb
    pop      {r3, pc}                 @ 0224DC00 0880bde8
    .word    0x0224DC08          @ 0224DC04 | func pointer -> display_0224DC08

@ ======================================================================
@ display_0224DC08  [arm]  addr=0x0224DC08 size=0x5C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0224DC08:
    .arm
    push     {r4, r5, r6, lr}         @ 0224DC08 70402de9
    mov      r6, #1                   @ 0224DC0C 0160a0e3
    mov      r0, r6                   @ 0224DC10 0600a0e1
    bl       sub_0225AFB4             @ 0224DC14 e63400eb
    cmp      r0, #0                   @ 0224DC18 000050e3
    popne    {r4, r5, r6, pc}         @ 0224DC1C 7080bd18
    bl       sub_02242534             @ 0224DC20 43d2ffeb
    mov      r5, #3                   @ 0224DC24 0350a0e3
    mov      r4, #8                   @ 0224DC28 0840a0e3
    mov      r0, r5                   @ 0224DC2C 0500a0e1
    mov      r1, r6                   @ 0224DC30 0610a0e1
    mov      r2, r6                   @ 0224DC34 0620a0e1
    mov      r3, r4                   @ 0224DC38 0430a0e1
    bl       display_0225AFD8         @ 0224DC3C e53400eb
    mov      r0, r5                   @ 0224DC40 0500a0e1
    mov      r3, r4                   @ 0224DC44 0430a0e1
    mov      r1, #0                   @ 0224DC48 0010a0e3
    mov      r2, #0x15                @ 0224DC4C 1520a0e3
    bl       display_0225AFD8         @ 0224DC50 e03400eb
    ldr      r0, [pc, #4]             @ 0224DC54 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224DC58 05e3ffeb
    pop      {r4, r5, r6, pc}         @ 0224DC5C 7080bde8
    .word    0x0224DC64          @ 0224DC60 | func pointer -> sub_0224DC64

@ ======================================================================
@ sub_0224DC64  [arm]  addr=0x0224DC64 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_022468D4, sub_02246884, thunk_02246874 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DC64:
    .arm
    push     {r3, r4, r5, lr}         @ 0224DC64 38402de9
    mov      r5, #1                   @ 0224DC68 0150a0e3
    mov      r0, r5                   @ 0224DC6C 0500a0e1
    bl       sub_0225AFB4             @ 0224DC70 cf3400eb
    cmp      r0, #0                   @ 0224DC74 000050e3
    popne    {r3, r4, r5, pc}         @ 0224DC78 3880bd18
    mov      r4, #0                   @ 0224DC7C 0040a0e3
    mov      r0, r4                   @ 0224DC80 0400a0e1
    bl       sub_0225AFB4             @ 0224DC84 ca3400eb
    cmp      r0, #0                   @ 0224DC88 000050e3
    popne    {r3, r4, r5, pc}         @ 0224DC8C 3880bd18
    bl       sub_022425A8             @ 0224DC90 44d2ffeb
    cmp      r0, #0                   @ 0224DC94 000050e3
    popeq    {r3, r4, r5, pc}         @ 0224DC98 3880bd08
    mov      r0, r4                   @ 0224DC9C 0400a0e1
    bl       sub_0225B6DC             @ 0224DCA0 8d3600eb
    bl       sub_02242B88             @ 0224DCA4 b7d3ffeb
    mov      r0, r5                   @ 0224DCA8 0500a0e1
    mov      r1, r5                   @ 0224DCAC 0510a0e1
    bl       gx_disp_layers_off       @ 0224DCB0 833700eb
    mov      r0, r4                   @ 0224DCB4 0400a0e1
    mov      r1, #0x15                @ 0224DCB8 1510a0e3
    bl       gx_disp_layers_off       @ 0224DCBC 803700eb
    add      r1, sp, #0               @ 0224DCC0 00108de2
    mov      r0, r4                   @ 0224DCC4 0400a0e1
    bl       sub_022468D4             @ 0224DCC8 01e3ffeb
    ldr      r0, [sp]                 @ 0224DCCC 00009de5
    cmp      r0, #0                   @ 0224DCD0 000050e3
    mov      r0, #2                   @ 0224DCD4 0200a0e3
    beq      loc_0224DCF0             @ 0224DCD8 0400000a
    mov      r1, r5                   @ 0224DCDC 0510a0e1
    bl       sub_02246884             @ 0224DCE0 e7e2ffeb
    ldr      r0, [pc, #0x2c]          @ 0224DCE4 2c009fe5 | func pointer
    bl       thunk_02246874           @ 0224DCE8 e1e2ffeb
    pop      {r3, r4, r5, pc}         @ 0224DCEC 3880bde8
loc_0224DCF0:
    mov      r1, r4                   @ 0224DCF0 0410a0e1
    bl       sub_02246884             @ 0224DCF4 e2e2ffeb
    mov      r0, r4                   @ 0224DCF8 0400a0e1
    mov      r1, r4                   @ 0224DCFC 0410a0e1
    bl       sub_022468C0             @ 0224DD00 eee2ffeb
    mov      r0, r4                   @ 0224DD04 0400a0e1
    bl       thunk_0224FFF4           @ 0224DD08 b90800eb
    ldr      r0, [pc, #8]             @ 0224DD0C 08009fe5 | func pointer
    bl       thunk_02246874           @ 0224DD10 d7e2ffeb
    pop      {r3, r4, r5, pc}         @ 0224DD14 3880bde8
    .word    0x022516C4          @ 0224DD18 | func pointer -> sub_022516C4
    .word    0x0224DD30          @ 0224DD1C | func pointer -> sub_0224DD30

@ ======================================================================
@ thunk_0224DD20  [arm]  addr=0x0224DD20 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0224DD20:
    .arm
    ldr      r1, [pc, #4]             @ 0224DD20 04109fe5
    str      r0, [r1]                 @ 0224DD24 000081e5
    bx       lr                       @ 0224DD28 1eff2fe1
    .word    0x02263FE8          @ 0224DD2C

@ ======================================================================
@ sub_0224DD30  [arm]  addr=0x0224DD30 size=0xE0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02254E38, sub_0225BE48, display_0224E0EC, display_0224DEF0, thunk_022468FC, display_02242AB0, sub_02242C64, sub_0224313C ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224DD30:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0224DD30 f8412de9
    sub      sp, sp, #4               @ 0224DD34 04d04de2
    bl       sub_02254E38             @ 0224DD38 3e1c00eb
    mov      r6, r0                   @ 0224DD3C 0060a0e1
    mov      r0, #0x48                @ 0224DD40 4800a0e3
    mov      r1, #4                   @ 0224DD44 0410a0e3
    bl       sub_0225BE48             @ 0224DD48 3e3800eb
    ldr      r4, [pc, #0x184]         @ 0224DD4C 84419fe5
    mov      r1, #0xc                 @ 0224DD50 0c10a0e3
    str      r0, [r4, #8]             @ 0224DD54 080084e5
    ldrb     r2, [r6, #0xf6]          @ 0224DD58 f620d6e5
    strb     r2, [r0, #0x43]          @ 0224DD5C 4320c0e5
    ldr      r0, [r4, #8]             @ 0224DD60 080094e5
    strb     r1, [r0, #0x42]          @ 0224DD64 4210c0e5
    bl       display_0224E0EC         @ 0224DD68 df0000eb
    bl       display_0224DEF0         @ 0224DD6C 5f0000eb
    ldrb     r0, [r4, #1]             @ 0224DD70 0100d4e5
    cmp      r0, #0                   @ 0224DD74 000050e3
    bne      loc_0224DD98             @ 0224DD78 0600001a
    bl       thunk_022468FC           @ 0224DD7C dee2ffeb
    ldrb     r2, [r6, #0xf4]          @ 0224DD80 f420d6e5
    ldr      r1, [pc, #0x150]         @ 0224DD84 50119fe5 | ptr 0x0226003B
    ldrsb    r1, [r1, r0]             @ 0224DD88 d01091e1
    mov      r0, #0x30                @ 0224DD8C 3000a0e3
    add      r2, r2, #1               @ 0224DD90 012082e2
    b        loc_0224DDA4             @ 0224DD94 020000ea
loc_0224DD98:
    mov      r0, #0x45                @ 0224DD98 4500a0e3
    sub      r1, r0, #0x46            @ 0224DD9C 461040e2
    mov      r2, #0                   @ 0224DDA0 0020a0e3
loc_0224DDA4:
    bl       display_02242AB0         @ 0224DDA4 41d3ffeb
    mov      r5, #1                   @ 0224DDA8 0150a0e3
    mov      r0, r5                   @ 0224DDAC 0500a0e1
    bl       sub_02242C64             @ 0224DDB0 abd3ffeb
    bl       sub_0224313C             @ 0224DDB4 e0d4ffeb
    ldrh     r2, [r4, #4]             @ 0224DDB8 b420d4e1
    mov      r0, #0x37                @ 0224DDBC 3700a0e3
    ldr      r1, [pc, #0x118]         @ 0224DDC0 18119fe5
    mul      r3, r2, r0               @ 0224DDC4 920003e0
    smull    r0, r2, r1, r3           @ 0224DDC8 9103c2e0
    add      r2, r3, r2               @ 0224DDCC 022083e0
    lsr      r0, r3, #0x1f            @ 0224DDD0 a30fa0e1
    add      r2, r0, r2, asr #7       @ 0224DDD4 c22380e0
    str      r2, [sp]                 @ 0224DDD8 00208de5
    mov      r0, #2                   @ 0224DDDC 0200a0e3
    mov      r1, #0x55                @ 0224DDE0 5510a0e3
    mov      r2, #0xf1                @ 0224DDE4 f120a0e3
    mov      r3, #0x41                @ 0224DDE8 4130a0e3
    bl       sub_022542A8             @ 0224DDEC 2d1900eb
    mov      r7, #0                   @ 0224DDF0 0070a0e3
    mov      r1, r5                   @ 0224DDF4 0510a0e1
    mov      r0, r7                   @ 0224DDF8 0700a0e1
    bl       display_0225B48C         @ 0224DDFC a23500eb
    ldr      r1, [r4, #8]             @ 0224DE00 081094e5
    mov      r5, r7                   @ 0224DE04 0750a0e1
    str      r0, [r1, #0x14]          @ 0224DE08 140081e5
    mov      r8, #0x29                @ 0224DE0C 2980a0e3

@ ======================================================================
@ sub_0224DE10  [arm]  addr=0x0224DE10 size=0xE0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AD9C, sub_0224DE10, sub_0225D0B4, sub_0224EC28, sub_0224F98C, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224DE10:
    .arm
    mov      r0, r5                   @ 0224DE10 0500a0e1
    mov      r1, r8                   @ 0224DE14 0810a0e1
    bl       sub_0225AD9C             @ 0224DE18 df3300eb
    ldr      r1, [r4, #8]             @ 0224DE1C 081094e5
    add      r1, r1, r7, lsl #2       @ 0224DE20 071181e0
    add      r7, r7, #1               @ 0224DE24 017087e2
    str      r0, [r1, #0x18]          @ 0224DE28 180081e5
    cmp      r7, #7                   @ 0224DE2C 070057e3
    blt      sub_0224DE10             @ 0224DE30 f6ffffba
    ldrb     r0, [r6, #0xe7]          @ 0224DE34 e700d6e5
    cmp      r0, #1                   @ 0224DE38 010050e3
    beq      loc_0224DE4C             @ 0224DE3C 0200000a
    cmp      r0, #2                   @ 0224DE40 020050e3
    beq      loc_0224DE58             @ 0224DE44 0300000a
    b        loc_0224DE84             @ 0224DE48 0d0000ea
loc_0224DE4C:
    mov      r0, r5                   @ 0224DE4C 0500a0e1
    mov      r1, #0x50                @ 0224DE50 5010a0e3
    b        loc_0224DE60             @ 0224DE54 010000ea
loc_0224DE58:
    mov      r0, r5                   @ 0224DE58 0500a0e1
    mov      r1, #0x51                @ 0224DE5C 5110a0e3
loc_0224DE60:
    bl       sub_0225AD9C             @ 0224DE60 cd3300eb
    ldr      r1, [r4, #8]             @ 0224DE64 081094e5
    str      r0, [r1, #0x34]          @ 0224DE68 340081e5
    ldr      r0, [r4, #8]             @ 0224DE6C 080094e5
    ldr      r1, [r0, #0x34]          @ 0224DE70 341090e5
    ldrh     r0, [r1, #4]             @ 0224DE74 b400d1e1
    bic      r0, r0, #0xc00           @ 0224DE78 030bc0e3
    orr      r0, r0, #0xc00           @ 0224DE7C 030b80e3
    strh     r0, [r1, #4]             @ 0224DE80 b400c1e1
loc_0224DE84:
    mov      r5, #0                   @ 0224DE84 0050a0e3
    ldr      r1, [pc, #0x54]          @ 0224DE88 54109fe5 | func pointer
    mov      r2, r5                   @ 0224DE8C 0520a0e1
    mov      r0, #1                   @ 0224DE90 0100a0e3
    mov      r3, #0x6e                @ 0224DE94 6e30a0e3
    bl       sub_0225D0B4             @ 0224DE98 853c00eb
    ldr      r2, [r4, #8]             @ 0224DE9C 082094e5
    ldr      r1, [pc, #0x40]          @ 0224DEA0 40109fe5 | func pointer
    str      r0, [r2, #0x3c]          @ 0224DEA4 3c0082e5
    mov      r0, r5                   @ 0224DEA8 0500a0e1
    mov      r2, r5                   @ 0224DEAC 0520a0e1
    mov      r3, #0x78                @ 0224DEB0 7830a0e3
    bl       sub_0225D0B4             @ 0224DEB4 7e3c00eb
    ldr      r1, [r4, #8]             @ 0224DEB8 081094e5
    str      r0, [r1]                 @ 0224DEBC 000081e5
    bl       sub_0224EC28             @ 0224DEC0 580300eb
    bl       sub_0224F98C             @ 0224DEC4 b00600eb
    ldr      r0, [pc, #0x1c]          @ 0224DEC8 1c009fe5 | func pointer
    bl       thunk_02246874           @ 0224DECC 68e2ffeb
    add      sp, sp, #4               @ 0224DED0 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0224DED4 f881bde8
    .word    0x02263FEC          @ 0224DED8
    .word    0x0226003B          @ 0224DEDC
    .word    0xE1FC780F          @ 0224DEE0
    .word    0x0224F90C          @ 0224DEE4 | func pointer -> display_0224F90C
    .word    0x0224FDF8          @ 0224DEE8 | func pointer -> sub_0224FDF8
    .word    0x0224E12C          @ 0224DEEC | func pointer -> display_0224E12C

@ ======================================================================
@ display_0224DEF0  [arm]  addr=0x0224DEF0 size=0x1FC  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jb3ListBack.nsc.l" | "char/ybBgStep2.ncl.l" | "char/ybBgStep21.ncl.l"
@   - Contains a loop
@   - Calls: sub_02242C24, sub_02242BC0, sub_0225A59C, sub_0225409C, sub_02254124
@   - Called from 1 known site(s)
@ ======================================================================
display_0224DEF0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0224DEF0 f8412de9
    sub      sp, sp, #0x44            @ 0224DEF4 44d04de2
    ldr      r3, [pc, #0x1b0]         @ 0224DEF8 b0319fe5 | string "char/jb3ListBack.nsc.l"
    add      r4, sp, #0x2b            @ 0224DEFC 2b408de2
    mov      r2, #0xb                 @ 0224DF00 0b20a0e3
loc_0224DF04:
    ldrb     r0, [r3, #1]             @ 0224DF04 0100d3e5
    ldrb     r1, [r3], #2             @ 0224DF08 0210d3e4
    subs     r2, r2, #1               @ 0224DF0C 012052e2
    strb     r0, [r4, #1]             @ 0224DF10 0100c4e5
    strb     r1, [r4], #2             @ 0224DF14 0210c4e4
    bne      loc_0224DF04             @ 0224DF18 f9ffff1a
    ldrb     r0, [r3]                 @ 0224DF1C 0000d3e5
    ldr      r3, [pc, #0x18c]         @ 0224DF20 8c319fe5 | string "char/ybBgStep2.ncl.l"
    add      r5, sp, #0x16            @ 0224DF24 16508de2
    strb     r0, [r4]                 @ 0224DF28 0000c4e5
    mov      r2, #0xa                 @ 0224DF2C 0a20a0e3
loc_0224DF30:
    ldrb     r0, [r3, #1]             @ 0224DF30 0100d3e5
    ldrb     r1, [r3], #2             @ 0224DF34 0210d3e4
    subs     r2, r2, #1               @ 0224DF38 012052e2
    strb     r0, [r5, #1]             @ 0224DF3C 0100c5e5
    strb     r1, [r5], #2             @ 0224DF40 0210c5e4
    bne      loc_0224DF30             @ 0224DF44 f9ffff1a
    ldrb     r0, [r3]                 @ 0224DF48 0000d3e5
    ldr      r4, [pc, #0x164]         @ 0224DF4C 64419fe5 | string "char/ybBgStep21.ncl.l"
    add      r3, sp, #0               @ 0224DF50 00308de2
    strb     r0, [r5]                 @ 0224DF54 0000c5e5
    mov      r2, #0xb                 @ 0224DF58 0b20a0e3
loc_0224DF5C:
    ldrb     r0, [r4, #1]             @ 0224DF5C 0100d4e5
    ldrb     r1, [r4], #2             @ 0224DF60 0210d4e4
    subs     r2, r2, #1               @ 0224DF64 012052e2
    strb     r0, [r3, #1]             @ 0224DF68 0100c3e5
    strb     r1, [r3], #2             @ 0224DF6C 0210c3e4
    bne      loc_0224DF5C             @ 0224DF70 f9ffff1a
    ldr      r4, [pc, #0x140]         @ 0224DF74 40419fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x140]         @ 0224DF78 40019fe5 | string "char/ybObjKb.ncl.l"
    ldrh     r2, [r4]                 @ 0224DF7C b020d4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [pc, #0x13c]         @ 0224DF80 3c119fe5 | func pointer
    and      r2, r2, #0x43            @ 0224DF84 432002e2
    orr      r2, r2, #0x218           @ 0224DF88 862f82e3
    orr      r2, r2, #0xc00           @ 0224DF8C 032b82e3
    strh     r2, [r4]                 @ 0224DF90 b020c4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bl       sub_02242C24             @ 0224DF94 22d3ffeb
    ldr      r0, [pc, #0x128]         @ 0224DF98 28019fe5 | string "char/jbBgStep2.ncg.l"
    ldr      r1, [pc, #0x128]         @ 0224DF9C 28119fe5 | func pointer
    bl       sub_02242C24             @ 0224DFA0 1fd3ffeb
    ldr      r0, [pc, #0x124]         @ 0224DFA4 24019fe5 | string "char/jbBgStep21.ncg.l"
    ldr      r1, [pc, #0x124]         @ 0224DFA8 24119fe5 | func pointer
    bl       sub_02242C24             @ 0224DFAC 1cd3ffeb
    add      r8, sp, #0x16            @ 0224DFB0 16808de2
    ldr      r1, [pc, #0x11c]         @ 0224DFB4 1c119fe5 | func pointer
    mov      r0, r8                   @ 0224DFB8 0800a0e1
    bl       sub_02242C24             @ 0224DFBC 18d3ffeb
    ldr      r0, [pc, #0x114]         @ 0224DFC0 14019fe5 | string "char/jb3List.nsc.l"
    ldr      r1, [pc, #0x114]         @ 0224DFC4 14119fe5 | func pointer
    bl       sub_02242C24             @ 0224DFC8 15d3ffeb
    add      r0, sp, #0x2b            @ 0224DFCC 2b008de2
    bl       sub_02242BC0             @ 0224DFD0 fad2ffeb
    mov      r7, #0                   @ 0224DFD4 0070a0e3
    mov      r6, #4                   @ 0224DFD8 0460a0e3
    mov      r1, r7                   @ 0224DFDC 0710a0e1
    mov      r2, r6                   @ 0224DFE0 0620a0e1
    bl       sub_0225A59C             @ 0224DFE4 6c3100eb
    ldr      r5, [pc, #0xf4]          @ 0224DFE8 f4509fe5
    ldr      r1, [r5, #8]             @ 0224DFEC 081095e5
    str      r0, [r1, #8]             @ 0224DFF0 080081e5
    ldr      r0, [r5, #8]             @ 0224DFF4 080095e5
    ldr      r0, [r0, #8]             @ 0224DFF8 080090e5
    bl       sub_0225409C             @ 0224DFFC 261800eb
    bl       sub_02254124             @ 0224E000 471800eb
    mov      r0, r8                   @ 0224E004 0800a0e1
    bl       sub_02242BC0             @ 0224E008 ecd2ffeb
    mov      r1, r7                   @ 0224E00C 0710a0e1
    mov      r2, r6                   @ 0224E010 0620a0e1
    bl       sub_0225A59C             @ 0224E014 603100eb
    ldr      r1, [r5, #8]             @ 0224E018 081095e5
    str      r0, [r1, #0xc]           @ 0224E01C 0c0081e5
    add      r0, sp, #0               @ 0224E020 00008de2
    bl       sub_02242BC0             @ 0224E024 e5d2ffeb
    mov      r1, r7                   @ 0224E028 0710a0e1
    mov      r2, r6                   @ 0224E02C 0620a0e1
    bl       sub_0225A59C             @ 0224E030 593100eb
    ldr      r2, [r5, #8]             @ 0224E034 082095e5
    ldr      r1, [pc, #0xa8]          @ 0224E038 a8109fe5 | HW: Engine B display regs
    str      r0, [r2, #0x10]          @ 0224E03C 100082e5
    ldrh     r0, [r1]                 @ 0224E040 b000d1e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 0224E044 0300c0e3
    orr      r0, r0, #3               @ 0224E048 030080e3
    strh     r0, [r1]                 @ 0224E04C b000c1e1 | HW: Engine B display regs
    ldrh     r0, [r1, #2]             @ 0224E050 b200d1e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 0224E054 0300c0e3
    orr      r0, r0, #3               @ 0224E058 030080e3
    strh     r0, [r1, #2]             @ 0224E05C b200c1e1 | HW: Engine B display regs
    sub      r2, r1, #0x1000          @ 0224E060 012a41e2
    ldrh     r0, [r2]                 @ 0224E064 b000d2e1
    sub      r1, r4, #2               @ 0224E068 021044e2
    bic      r0, r0, #3               @ 0224E06C 0300c0e3
    orr      r0, r0, #3               @ 0224E070 030080e3
    strh     r0, [r2]                 @ 0224E074 b000c2e1
    ldrh     r0, [r1]                 @ 0224E078 b000d1e1
    bic      r0, r0, #3               @ 0224E07C 0300c0e3
    orr      r0, r0, #2               @ 0224E080 020080e3
    strh     r0, [r1]                 @ 0224E084 b000c1e1
    ldrh     r0, [r4]                 @ 0224E088 b000d4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0224E08C 0300c0e3
    orr      r0, r0, #3               @ 0224E090 030080e3
    strh     r0, [r4]                 @ 0224E094 b000c4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r4, #2]             @ 0224E098 b200d4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0224E09C 0300c0e3
    orr      r0, r0, #2               @ 0224E0A0 020080e3
    strh     r0, [r4, #2]             @ 0224E0A4 b200c4e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      sp, sp, #0x44            @ 0224E0A8 44d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0224E0AC f881bde8
    .word    0x02260124          @ 0224E0B0 | ptr to string "char/jb3ListBack.nsc.l"
    .word    0x022600F4          @ 0224E0B4 | ptr to string "char/ybBgStep2.ncl.l"
    .word    0x0226010C          @ 0224E0B8 | ptr to string "char/ybBgStep21.ncl.l"
    .word    0x0400000C          @ 0224E0BC | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x02260F90          @ 0224E0C0 | ptr to string "char/ybObjKb.ncl.l"
    .word    0x02002500          @ 0224E0C4
    .word    0x02260FA4          @ 0224E0C8 | ptr to string "char/jbBgStep2.ncg.l"
    .word    0x02002D60          @ 0224E0CC
    .word    0x02260FBC          @ 0224E0D0 | ptr to string "char/jbBgStep21.ncg.l"
    .word    0x02002C80          @ 0224E0D4
    .word    0x02002440          @ 0224E0D8
    .word    0x02260FD4          @ 0224E0DC | ptr to string "char/jb3List.nsc.l"
    .word    0x020029E0          @ 0224E0E0
    .word    0x02263FEC          @ 0224E0E4
    .word    0x04001008          @ 0224E0E8 | HW: Engine B display regs

@ ======================================================================
@ display_0224E0EC  [arm]  addr=0x0224E0EC size=0x40  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_022468D4
@   - Called from 1 known site(s)
@ ======================================================================
display_0224E0EC:
    .arm
    push     {r3, r4, lr}             @ 0224E0EC 18402de9
    sub      sp, sp, #4               @ 0224E0F0 04d04de2
    bl       sub_02254E38             @ 0224E0F4 4f1b00eb
    mov      r4, #0                   @ 0224E0F8 0040a0e3
    add      r1, sp, #0               @ 0224E0FC 00108de2
    mov      r0, r4                   @ 0224E100 0400a0e1
    bl       sub_022468D4             @ 0224E104 f2e1ffeb
    ldr      r0, [sp]                 @ 0224E108 00009de5
    cmp      r0, #0                   @ 0224E10C 000050e3
    ldreq    r0, [pc, #0x10]          @ 0224E110 10009f05
    strheq   r4, [r0, #4]             @ 0224E114 b440c001
    strbeq   r4, [r0]                 @ 0224E118 0040c005
    strbeq   r4, [r0, #2]             @ 0224E11C 0240c005
    add      sp, sp, #4               @ 0224E120 04d08de2
    pop      {r3, r4, pc}             @ 0224E124 1880bde8
    .word    0x02263FEC          @ 0224E128

@ ======================================================================
@ display_0224E12C  [arm]  addr=0x0224E12C size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0224E12C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0224E12C f0412de9
    mov      r7, #1                   @ 0224E130 0170a0e3
    mov      r8, #2                   @ 0224E134 0280a0e3
    mov      r6, #8                   @ 0224E138 0860a0e3
    mov      r0, r8                   @ 0224E13C 0800a0e1
    mov      r1, r7                   @ 0224E140 0710a0e1
    mov      r2, r7                   @ 0224E144 0720a0e1
    mov      r3, r6                   @ 0224E148 0630a0e1
    bl       display_0225AFD8         @ 0224E14C a13300eb
    mov      r5, #0                   @ 0224E150 0050a0e3
    mov      r4, #0x1d                @ 0224E154 1d40a0e3
    mov      r0, r8                   @ 0224E158 0800a0e1
    mov      r1, r5                   @ 0224E15C 0510a0e1
    mov      r2, r4                   @ 0224E160 0420a0e1
    mov      r3, r6                   @ 0224E164 0630a0e1
    bl       display_0225AFD8         @ 0224E168 9a3300eb
    mov      r0, r7                   @ 0224E16C 0700a0e1
    mov      r1, r7                   @ 0224E170 0710a0e1
    bl       gx_disp_layers_on        @ 0224E174 3d3600eb
    mov      r0, r5                   @ 0224E178 0500a0e1
    mov      r1, r4                   @ 0224E17C 0410a0e1
    bl       gx_disp_layers_on        @ 0224E180 3a3600eb
    ldr      r0, [pc, #4]             @ 0224E184 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224E188 b9e1ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 0224E18C f081bde8
    .word    0x0224E194          @ 0224E190 | func pointer -> sub_0224E194

@ ======================================================================
@ sub_0224E194  [arm]  addr=0x0224E194 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E194:
    .arm
    push     {r3, lr}                 @ 0224E194 08402de9
    mov      r0, #1                   @ 0224E198 0100a0e3
    bl       sub_0225AFB4             @ 0224E19C 843300eb
    cmp      r0, #0                   @ 0224E1A0 000050e3
    popne    {r3, pc}                 @ 0224E1A4 0880bd18
    mov      r0, #0                   @ 0224E1A8 0000a0e3
    bl       sub_0225AFB4             @ 0224E1AC 803300eb
    cmp      r0, #0                   @ 0224E1B0 000050e3
    popne    {r3, pc}                 @ 0224E1B4 0880bd18
    ldr      r0, [pc, #4]             @ 0224E1B8 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224E1BC ace1ffeb
    pop      {r3, pc}                 @ 0224E1C0 0880bde8
    .word    0x0224E1C8          @ 0224E1C4 | func pointer -> sub_0224E1C8

@ ======================================================================
@ sub_0224E1C8  [arm]  addr=0x0224E1C8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224E1D8, sub_0224E6BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E1C8:
    .arm
    push     {r3, lr}                 @ 0224E1C8 08402de9
    bl       sub_0224E1D8             @ 0224E1CC 010000eb
    bl       sub_0224E6BC             @ 0224E1D0 390100eb
    pop      {r3, pc}                 @ 0224E1D4 0880bde8

@ ======================================================================
@ sub_0224E1D8  [arm]  addr=0x0224E1D8 size=0x244  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224E1D8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0224E1D8 f0412de9
    ldr      r7, [pc, #0x228]         @ 0224E1DC 28729fe5
    .thumb
loc_0224E1E0:
    ands     r0, r0                   @ 0224E1E0 0040
    b        loc_0224E926             @ 0224E1E2 a0e3
    .word    0xE5971008          @ 0224E1E4
    .word    0xE5910038          @ 0224E1E8
    .word    0xE3500000          @ 0224E1EC
    .word    0x05D10045          @ 0224E1F0
    .word    0x03500000          @ 0224E1F4
    .word    0x18BD81F0          @ 0224E1F8
    .word    0xEB000086          @ 0224E1FC
    .word    0xE3500000          @ 0224E200
    .word    0x18BD81F0          @ 0224E204
    .word    0xE3A06001          @ 0224E208
    .word    0xE1A00006          @ 0224E20C
    .word    0xEB003810          @ 0224E210
    .word    0xE3500000          @ 0224E214
    .word    0x0A000002          @ 0224E218
    .word    0xE5D70000          @ 0224E21C
    .word    0xEB00009E          @ 0224E220
    .word    0xE8BD81F0          @ 0224E224
    .word    0xE3A05002          @ 0224E228
    .word    0xE1A00005          @ 0224E22C
    .word    0xEB003808          @ 0224E230
    .word    0xE3500000          @ 0224E234
    .word    0x0A000007          @ 0224E238
    .word    0xE3A00007          @ 0224E23C
    .word    0xEB001DE6          @ 0224E240
    .word    0xE5971008          @ 0224E244
    .word    0xE3A0200D          @ 0224E248
    .word    0xE59F01BC          @ 0224E24C
    .word    0xE5C12040          @ 0224E250
    .word    0xEBFFE186          @ 0224E254
    .word    0xE8BD81F0          @ 0224E258
    .word    0xE3A08C02          @ 0224E25C
    .word    0xE1A00008          @ 0224E260
    .word    0xEB00380B          @ 0224E264
    .word    0xE3500000          @ 0224E268
    .word    0x0A000015          @ 0224E26C
    .word    0xE1D700B4          @ 0224E270
    .word    0xE3500091          @ 0224E274
    .word    0x1A000008          @ 0224E278
    .word    0xE5970008          @ 0224E27C
    .word    0xE5D00047          @ 0224E280
    .word    0xE3500000          @ 0224E284
    .word    0x18BD81F0          @ 0224E288
    .word    0xE3A00009          @ 0224E28C
    .word    0xEB001DD2          @ 0224E290
    .word    0xE5970008          @ 0224E294
    .word    0xE5C06047          @ 0224E298
    .word    0xE8BD81F0          @ 0224E29C
    .word    0xE3A00013          @ 0224E2A0
    .word    0xEB001DCD          @ 0224E2A4
    .word    0xE1A00004          @ 0224E2A8
    .word    0xE59F1160          @ 0224E2AC
    .word    0xE1A02000          @ 0224E2B0
    .word    0xE3A03078          @ 0224E2B4
    .word    0xEB003B7D          @ 0224E2B8
    .word    0xE5971008          @ 0224E2BC
    .word    0xE5810038          @ 0224E2C0
    .word    0xE8BD81F0          @ 0224E2C4
    .word    0xE1A00008          @ 0224E2C8
    .word    0xEB003801          @ 0224E2CC
    .word    0xE3500000          @ 0224E2D0
    .word    0x15970008          @ 0224E2D4
    .word    0x15C04047          @ 0224E2D8
    .word    0x18BD81F0          @ 0224E2DC
    .word    0xE3A08C01          @ 0224E2E0
    .word    0xE1A00008          @ 0224E2E4
    .word    0xEB0037EA          @ 0224E2E8
    .word    0xE3500000          @ 0224E2EC
    .word    0x0A000015          @ 0224E2F0
    .word    0xE1D700B4          @ 0224E2F4
    .word    0xE3500000          @ 0224E2F8
    .word    0x1A000008          @ 0224E2FC
    .word    0xE5970008          @ 0224E300
    .word    0xE5D00047          @ 0224E304
    .word    0xE3500000          @ 0224E308
    .word    0x18BD81F0          @ 0224E30C
    .word    0xE3A00009          @ 0224E310
    .word    0xEB001DB1          @ 0224E314
    .word    0xE5970008          @ 0224E318
    .word    0xE5C06047          @ 0224E31C
    .word    0xE8BD81F0          @ 0224E320
    .word    0xE3A00013          @ 0224E324
    .word    0xEB001DAC          @ 0224E328
    .word    0xE1A00004          @ 0224E32C
    .word    0xE59F10E0          @ 0224E330
    .word    0xE1A02000          @ 0224E334
    .word    0xE3A03078          @ 0224E338
    .word    0xEB003B5C          @ 0224E33C
    .word    0xE5971008          @ 0224E340
    .word    0xE5810038          @ 0224E344
    .word    0xE8BD81F0          @ 0224E348
    .word    0xE1A00008          @ 0224E34C
    .word    0xEB0037E0          @ 0224E350
    .word    0xE3500000          @ 0224E354
    .word    0x15970008          @ 0224E358
    .word    0x15C04047          @ 0224E35C
    .word    0x18BD81F0          @ 0224E360
    .word    0xE3A08040          @ 0224E364
    .word    0xE1A00008          @ 0224E368
    .word    0xEB0037C9          @ 0224E36C
    .word    0xE3500000          @ 0224E370
    .word    0x0A000002          @ 0224E374
    .word    0xE1A00006          @ 0224E378
    .word    0xEB0005EC          @ 0224E37C
    .word    0xE8BD81F0          @ 0224E380
    .word    0xE1A00008          @ 0224E384
    .word    0xEB0037D2          @ 0224E388
    .word    0xE3500000          @ 0224E38C
    .word    0x15970008          @ 0224E390
    .word    0x15C04047          @ 0224E394
    .word    0x18BD81F0          @ 0224E398
    .word    0xE3A06080          @ 0224E39C
    .word    0xE1A00006          @ 0224E3A0
    .word    0xEB0037BB          @ 0224E3A4
    .word    0xE3500000          @ 0224E3A8
    .word    0x0A000002          @ 0224E3AC
    .word    0xE3A00003          @ 0224E3B0
    .word    0xEB0005DE          @ 0224E3B4
    .word    0xE8BD81F0          @ 0224E3B8
    .word    0xE1A00006          @ 0224E3BC
    .word    0xEB0037C4          @ 0224E3C0
    .word    0xE3500000          @ 0224E3C4
    .word    0x15970008          @ 0224E3C8
    .word    0x15C04047          @ 0224E3CC
    .word    0x18BD81F0          @ 0224E3D0
    .word    0xE3A00020          @ 0224E3D4
    .word    0xEB0037AE          @ 0224E3D8
    .word    0xE3500000          @ 0224E3DC
    .word    0x0A000002          @ 0224E3E0
    .word    0xE1A00004          @ 0224E3E4
    .word    0xEB0005D1          @ 0224E3E8
    .word    0xE8BD81F0          @ 0224E3EC
    .word    0xE3A00010          @ 0224E3F0
    .word    0xEB0037A7          @ 0224E3F4
    .word    0xE3500000          @ 0224E3F8
    .word    0x08BD81F0          @ 0224E3FC
    .word    0xE1A00005          @ 0224E400
    .word    0xEB0005CA          @ 0224E404
    .word    0xE8BD81F0          @ 0224E408
    .word    0x02263FEC          @ 0224E40C
    .word    0x0224E8DC          @ 0224E410 | func pointer -> sub_0224E8DC
    .word    0x0224F870          @ 0224E414 | func pointer -> sub_0224F870
    .word    0x0224F7AC          @ 0224E418 | func pointer -> sub_0224F7AC

@ ======================================================================
@ sub_0224E41C  [arm]  addr=0x0224E41C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_0224F4C8, sub_0224EFB8, sub_022559E0, sub_0224FB08, sub_0224E4A0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E41C:
    .arm
    push     {r4, lr}                 @ 0224E41C 10402de9
    bl       sub_02254E38             @ 0224E420 841a00eb
    bl       sub_0224F4C8             @ 0224E424 270400eb
    mov      r4, r0                   @ 0224E428 0040a0e1
    cmp      r4, #0xe                 @ 0224E42C 0e0054e3
    moveq    r0, #0                   @ 0224E430 0000a003
    popeq    {r4, pc}                 @ 0224E434 1080bd08
    bl       sub_0224EFB8             @ 0224E438 de0200eb
    cmp      r0, #0                   @ 0224E43C 000050e3
    bne      loc_0224E454             @ 0224E440 0300001a
    mov      r0, #9                   @ 0224E444 0900a0e3
    bl       sub_022559E0             @ 0224E448 641d00eb
    mov      r0, #1                   @ 0224E44C 0100a0e3
    pop      {r4, pc}                 @ 0224E450 1080bde8
loc_0224E454:
    mov      r0, r4                   @ 0224E454 0400a0e1
    bl       sub_0224FB08             @ 0224E458 aa0500eb
    cmp      r4, #8                   @ 0224E45C 080054e3
    addls    pc, pc, r4, lsl #2       @ 0224E460 04f18f90
    b        loc_0224E490             @ 0224E464 090000ea
    .word    0xEA000008          @ 0224E468
    .word    0xEA000007          @ 0224E46C
    .word    0xEA000005          @ 0224E470
    .word    0xEA000004          @ 0224E474
    .word    0xEA000004          @ 0224E478
    .word    0xEA000003          @ 0224E47C
    .word    0xEA000002          @ 0224E480
    .word    0xEA000000          @ 0224E484
    .word    0xEAFFFFFF          @ 0224E488
    .word    0xEB00066E          @ 0224E48C
loc_0224E490:
    mov      r0, r4                   @ 0224E490 0400a0e1
    bl       sub_0224E4A0             @ 0224E494 010000eb
    mov      r0, #1                   @ 0224E498 0100a0e3
    pop      {r4, pc}                 @ 0224E49C 1080bde8

@ ======================================================================
@ sub_0224E4A0  [arm]  addr=0x0224E4A0 size=0x178  category=unknown
@   - Contains a loop
@   - Calls: sub_0224EFB8, sub_022559E0, sub_0224FDC4, sub_0224FEF4, thunk_02256C3C, thunk_02246874, sub_0224F744, sub_0224F044 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224E4A0:
    .arm
    push     {r3, r4, lr}             @ 0224E4A0 18402de9
    sub      sp, sp, #4               @ 0224E4A4 04d04de2
    mov      r4, r0                   @ 0224E4A8 0040a0e1
    bl       sub_0224EFB8             @ 0224E4AC c10200eb
    cmp      r0, #0                   @ 0224E4B0 000050e3
    bne      loc_0224E4C8             @ 0224E4B4 0300001a
    mov      r0, #9                   @ 0224E4B8 0900a0e3
    bl       sub_022559E0             @ 0224E4BC 471d00eb
    add      sp, sp, #4               @ 0224E4C0 04d08de2
    pop      {r3, r4, pc}             @ 0224E4C4 1880bde8
loc_0224E4C8:
    cmp      r4, #8                   @ 0224E4C8 080054e3
    addls    pc, pc, r4, lsl #2       @ 0224E4CC 04f18f90
    b        loc_0224E540             @ 0224E4D0 1a0000ea
    .word    0xEA000019          @ 0224E4D4
    .word    0xEA000018          @ 0224E4D8
    .word    0xEA000005          @ 0224E4DC
    .word    0xEA000004          @ 0224E4E0
    .word    0xEA000015          @ 0224E4E4
    .word    0xEA000014          @ 0224E4E8
    .word    0xEA000013          @ 0224E4EC
    .word    0xEA000009          @ 0224E4F0
    .word    0xEA000008          @ 0224E4F4
    .word    0xE3A00006          @ 0224E4F8
    .word    0xEB001D37          @ 0224E4FC
    .word    0xE2440002          @ 0224E500
    .word    0xE3300001          @ 0224E504
    .word    0x13A00001          @ 0224E508
    .word    0x03A00000          @ 0224E50C
    .word    0xEB000040          @ 0224E510
    .word    0xE28DD004          @ 0224E514
    .word    0xE8BD8018          @ 0224E518
    .word    0xE3A00006          @ 0224E51C
    .word    0xEB001D2E          @ 0224E520
    .word    0xE2440007          @ 0224E524
    .word    0xE3300001          @ 0224E528
    .word    0x13A00001          @ 0224E52C
    .word    0x03A00000          @ 0224E530
    .word    0xEB000052          @ 0224E534
    .word    0xE28DD004          @ 0224E538
    .word    0xE8BD8018          @ 0224E53C
loc_0224E540:
    ldr      r0, [pc, #0xc0]          @ 0224E540 c0009fe5
    sub      r1, r4, #0xb             @ 0224E544 0b1044e2
    ldr      r0, [r0, #8]             @ 0224E548 080090e5
    cmp      r1, #1                   @ 0224E54C 010051e3
    strb     r4, [r0, #0x40]          @ 0224E550 4040c0e5
    bhi      loc_0224E5B8             @ 0224E554 1700008a
    bl       sub_0224FDC4             @ 0224E558 190600eb
    bl       sub_0224FEF4             @ 0224E55C 640600eb
    cmp      r0, #0                   @ 0224E560 000050e3
    bne      loc_0224E59C             @ 0224E564 0c00001a
    mov      r0, #9                   @ 0224E568 0900a0e3
    bl       sub_022559E0             @ 0224E56C 1b1d00eb
    mov      r1, #1                   @ 0224E570 0110a0e3
    mov      ip, #0                   @ 0224E574 00c0a0e3
    mov      r2, r1                   @ 0224E578 0120a0e1
    sub      r3, r1, #2               @ 0224E57C 023041e2
    mov      r0, #6                   @ 0224E580 0600a0e3
    str      ip, [sp]                 @ 0224E584 00c08de5
    bl       thunk_02256C3C           @ 0224E588 ab2100eb
    ldr      r0, [pc, #0x78]          @ 0224E58C 78009fe5 | func pointer
    bl       thunk_02246874           @ 0224E590 b7e0ffeb
    add      sp, sp, #4               @ 0224E594 04d08de2
    pop      {r3, r4, pc}             @ 0224E598 1880bde8
loc_0224E59C:
    cmp      r4, #0xb                 @ 0224E59C 0b0054e3
    bne      loc_0224E5B0             @ 0224E5A0 0200001a
    mov      r0, #6                   @ 0224E5A4 0600a0e3
loc_0224E5A8:
    bl       sub_022559E0             @ 0224E5A8 0c1d00eb
    b        loc_0224E5F4             @ 0224E5AC 100000ea
loc_0224E5B0:
    mov      r0, #0xe                 @ 0224E5B0 0e00a0e3
    b        loc_0224E5A8             @ 0224E5B4 fbffffea
loc_0224E5B8:
    cmp      r4, #0xd                 @ 0224E5B8 0d0054e3
    bne      loc_0224E5CC             @ 0224E5BC 0200001a
    bl       sub_0224FDC4             @ 0224E5C0 ff0500eb
    mov      r0, #7                   @ 0224E5C4 0700a0e3
    b        loc_0224E5A8             @ 0224E5C8 f6ffffea
loc_0224E5CC:
    mov      r0, #6                   @ 0224E5CC 0600a0e3
    bl       sub_022559E0             @ 0224E5D0 021d00eb
    ldr      r0, [pc, #0x34]          @ 0224E5D4 34009fe5 | ptr 0x0226006C
    ldrb     r0, [r0, r4]             @ 0224E5D8 0400d0e7
    bl       sub_0224F744             @ 0224E5DC 580400eb
    mov      r2, r0                   @ 0224E5E0 0020a0e1
    mov      r0, #0                   @ 0224E5E4 0000a0e3
    mov      r1, #1                   @ 0224E5E8 0110a0e3
    bl       sub_0224F044             @ 0224E5EC 940200eb
    bl       sub_0224F318             @ 0224E5F0 480300eb
loc_0224E5F4:
    bl       sub_02254404             @ 0224E5F4 821700eb
    ldr      r0, [pc, #0x14]          @ 0224E5F8 14009fe5 | func pointer
    bl       thunk_02246874           @ 0224E5FC 9ce0ffeb
    add      sp, sp, #4               @ 0224E600 04d08de2
    pop      {r3, r4, pc}             @ 0224E604 1880bde8
    .word    0x02263FEC          @ 0224E608
    .word    0x0224FF94          @ 0224E60C | func pointer -> sub_0224FF94
    .word    0x0226006C          @ 0224E610
    .word    0x0224E8DC          @ 0224E614 | func pointer -> sub_0224E8DC

@ ======================================================================
@ sub_0224E618  [arm]  addr=0x0224E618 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_02254E4C, sub_02254E60, sub_0224EC28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E618:
    .arm
    push     {r3, r4, r5, lr}         @ 0224E618 38402de9
    mov      r4, r0                   @ 0224E61C 0040a0e1
    bl       sub_02254E38             @ 0224E620 041a00eb
    ldrb     r1, [r0, #0xf5]          @ 0224E624 f510d0e5
    cmp      r1, r4                   @ 0224E628 040051e1
    popeq    {r3, r4, r5, pc}         @ 0224E62C 3880bd08
    cmp      r4, #0                   @ 0224E630 000054e3
    beq      loc_0224E654             @ 0224E634 0600000a
    ldr      r0, [pc, #0x40]          @ 0224E638 40009fe5
    mov      r5, #1                   @ 0224E63C 0150a0e3
    ldr      r0, [r0, #8]             @ 0224E640 080090e5
    ldrb     r0, [r0, #0x43]          @ 0224E644 4300d0e5
    cmp      r0, #0                   @ 0224E648 000050e3
    moveq    r5, #0                   @ 0224E64C 0050a003
    b        loc_0224E668             @ 0224E650 040000ea
loc_0224E654:
    ldr      r1, [pc, #0x24]          @ 0224E654 24109fe5
    ldrb     r2, [r0, #0xf6]          @ 0224E658 f620d0e5
    ldr      r0, [r1, #8]             @ 0224E65C 080091e5
    mov      r5, #0                   @ 0224E660 0050a0e3
    strb     r2, [r0, #0x43]          @ 0224E664 4320c0e5
loc_0224E668:
    mov      r0, r4                   @ 0224E668 0400a0e1
    bl       sub_02254E4C             @ 0224E66C f61900eb
    mov      r0, r5                   @ 0224E670 0500a0e1
    bl       sub_02254E60             @ 0224E674 f91900eb
    bl       sub_0224EC28             @ 0224E678 6a0100eb
    pop      {r3, r4, r5, pc}         @ 0224E67C 3880bde8
    .word    0x02263FEC          @ 0224E680

@ ======================================================================
@ sub_0224E684  [arm]  addr=0x0224E684 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_02254E60, sub_0224EC28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E684:
    .arm
    push     {r4, lr}                 @ 0224E684 10402de9
    mov      r4, r0                   @ 0224E688 0040a0e1
    bl       sub_02254E38             @ 0224E68C e91900eb
    ldrb     r0, [r0, #0xf6]          @ 0224E690 f600d0e5
    cmp      r0, r4                   @ 0224E694 040050e1
    popeq    {r4, pc}                 @ 0224E698 1080bd08
    ldr      r1, [pc, #0x14]          @ 0224E69C 14109fe5
    mov      r0, r4                   @ 0224E6A0 0400a0e1
    ldr      r1, [r1, #8]             @ 0224E6A4 081091e5
    strb     r4, [r1, #0x43]          @ 0224E6A8 4340c1e5
    bl       sub_02254E60             @ 0224E6AC eb1900eb
    bl       sub_0224EC28             @ 0224E6B0 5c0100eb
    pop      {r4, pc}                 @ 0224E6B4 1080bde8
    .word    0x02263FEC          @ 0224E6B8

@ ======================================================================
@ sub_0224E6BC  [arm]  addr=0x0224E6BC size=0x220  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022543CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224E6BC:
    .arm
    push     {r3, r4, r5, lr}         @ 0224E6BC 38402de9
    ldr      r4, [pc, #0x204]         @ 0224E6C0 04429fe5
    ldr      r1, [r4, #8]             @ 0224E6C4 081094e5
    ldr      r0, [r1, #0x38]          @ 0224E6C8 380091e5
    cmp      r0, #0                   @ 0224E6CC 000050e3
    popne    {r3, r4, r5, pc}         @ 0224E6D0 3880bd18
    ldrb     r0, [r1, #0x41]          @ 0224E6D4 4100d1e5
    cmp      r0, #0                   @ 0224E6D8 000050e3
    subne    r0, r0, #1               @ 0224E6DC 01004012
    strbne   r0, [r1, #0x41]          @ 0224E6E0 4100c115
    bl       sub_022543CC             @ 0224E6E4 381700eb
    cmp      r0, #7                   @ 0224E6E8 070050e3
    addls    pc, pc, r0, lsl #2       @ 0224E6EC 00f18f90
    pop      {r3, r4, r5, pc}         @ 0224E6F0 3880bde8
    .word    0xE8BD8038          @ 0224E6F4
    .word    0xEA000005          @ 0224E6F8
    .word    0xEA000008          @ 0224E6FC
    .word    0xEA000019          @ 0224E700
    .word    0xEA00003E          @ 0224E704
    .word    0xEA00006B          @ 0224E708
    .word    0xEA000053          @ 0224E70C
    .word    0xEA000069          @ 0224E710
    .word    0xE5940008          @ 0224E714
    .word    0xE3A01001          @ 0224E718
    .word    0xE5C01045          @ 0224E71C
    .word    0xE8BD8038          @ 0224E720
    .word    0xE5940008          @ 0224E724
    .word    0xE5D00041          @ 0224E728
    .word    0xE3500000          @ 0224E72C
    .word    0x18BD8038          @ 0224E730
    .word    0xEBFFD22F          @ 0224E734
    .word    0xEB00171E          @ 0224E738
    .word    0xE3A01091          @ 0224E73C
    .word    0xE0010190          @ 0224E740
    .word    0xE59F2184          @ 0224E744
    .word    0xE1A00FA1          @ 0224E748
    .word    0xE0C31192          @ 0224E74C
    .word    0xE08030C3          @ 0224E750
    .word    0xE1C430B4          @ 0224E754
    .word    0xEB000132          @ 0224E758
    .word    0xE5940008          @ 0224E75C
    .word    0xE3A01004          @ 0224E760
    .word    0xE5C01041          @ 0224E764
    .word    0xE8BD8038          @ 0224E768
    .word    0xE5940008          @ 0224E76C
    .word    0xE3A05000          @ 0224E770
    .word    0xE5C05045          @ 0224E774
    .word    0xEB00170E          @ 0224E778
    .word    0xE3A01091          @ 0224E77C
    .word    0xE0010190          @ 0224E780
    .word    0xE59F2144          @ 0224E784
    .word    0xE1A00FA1          @ 0224E788
    .word    0xE0C31192          @ 0224E78C
    .word    0xE08030C3          @ 0224E790
    .word    0xE1C430B4          @ 0224E794
    .word    0xE3A00013          @ 0224E798
    .word    0xEB001C8F          @ 0224E79C
    .word    0xEB000120          @ 0224E7A0
    .word    0xE1D400B4          @ 0224E7A4
    .word    0xE3A0101D          @ 0224E7A8
    .word    0xEBF6CAD0          @ 0224E7AC
    .word    0xE3500000          @ 0224E7B0
    .word    0x1A000001          @ 0224E7B4
    .word    0xEB0004A9          @ 0224E7B8
    .word    0xE8BD8038          @ 0224E7BC
    .word    0xE3500010          @ 0224E7C0
    .word    0xE3A03078          @ 0224E7C4
    .word    0xAA000006          @ 0224E7C8
    .word    0xE59F1100          @ 0224E7CC
    .word    0xE1A00005          @ 0224E7D0
    .word    0xE1A02005          @ 0224E7D4
    .word    0xEB003A35          @ 0224E7D8
    .word    0xE5941008          @ 0224E7DC
    .word    0xE5810038          @ 0224E7E0
    .word    0xE8BD8038          @ 0224E7E4
    .word    0xE59F10E8          @ 0224E7E8
    .word    0xE1A00005          @ 0224E7EC
    .word    0xE1A02005          @ 0224E7F0
    .word    0xEB003A2E          @ 0224E7F4
    .word    0xE5941008          @ 0224E7F8
    .word    0xE5810038          @ 0224E7FC
    .word    0xE8BD8038          @ 0224E800
    .word    0xE1D400B4          @ 0224E804
    .word    0xE3500000          @ 0224E808
    .word    0x1A000009          @ 0224E80C
    .word    0xE5940008          @ 0224E810
    .word    0xE5D00046          @ 0224E814
    .word    0xE3500000          @ 0224E818
    .word    0x18BD8038          @ 0224E81C
    .word    0xE3A00009          @ 0224E820
    .word    0xEB001C6D          @ 0224E824
    .word    0xE5940008          @ 0224E828
    .word    0xE3A01001          @ 0224E82C
    .word    0xE5C01046          @ 0224E830
    .word    0xE8BD8038          @ 0224E834
    .word    0xE3A00013          @ 0224E838
    .word    0xEB001C67          @ 0224E83C
    .word    0xE3A00000          @ 0224E840
    .word    0xE59F1088          @ 0224E844
    .word    0xE1A02000          @ 0224E848
    .word    0xE3A03078          @ 0224E84C
    .word    0xEB003A17          @ 0224E850
    .word    0xE5941008          @ 0224E854
    .word    0xE5810038          @ 0224E858
    .word    0xE8BD8038          @ 0224E85C
    .word    0xE1D400B4          @ 0224E860
    .word    0xE3500091          @ 0224E864
    .word    0x1A000009          @ 0224E868
    .word    0xE5940008          @ 0224E86C
    .word    0xE5D00046          @ 0224E870
    .word    0xE3500000          @ 0224E874
    .word    0x18BD8038          @ 0224E878
    .word    0xE3A00009          @ 0224E87C
    .word    0xEB001C56          @ 0224E880
    .word    0xE5940008          @ 0224E884
    .word    0xE3A01001          @ 0224E888
    .word    0xE5C01046          @ 0224E88C
    .word    0xE8BD8038          @ 0224E890
    .word    0xE3A00013          @ 0224E894
    .word    0xEB001C50          @ 0224E898
    .word    0xE3A00000          @ 0224E89C
    .word    0xE59F1030          @ 0224E8A0
    .word    0xE1A02000          @ 0224E8A4
    .word    0xE3A03078          @ 0224E8A8
    .word    0xEB003A00          @ 0224E8AC
    .word    0xE5941008          @ 0224E8B0
    .word    0xE5810038          @ 0224E8B4
    .word    0xE8BD8038          @ 0224E8B8
    .word    0xE5940008          @ 0224E8BC
    .word    0xE3A01000          @ 0224E8C0
    .word    0xE5C01046          @ 0224E8C4
    .word    0xE8BD8038          @ 0224E8C8
    .word    0x02263FEC          @ 0224E8CC
    .word    0x094F2095          @ 0224E8D0
    .word    0x0224F7AC          @ 0224E8D4 | func pointer -> sub_0224F7AC
    .word    0x0224F870          @ 0224E8D8 | func pointer -> sub_0224F870

@ ======================================================================
@ sub_0224E8DC  [arm]  addr=0x0224E8DC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254404, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E8DC:
    .arm
    push     {r3, lr}                 @ 0224E8DC 08402de9
    bl       sub_02254404             @ 0224E8E0 c71600eb
    mov      r0, #8                   @ 0224E8E4 0800a0e3
    bl       sub_0225B1C4             @ 0224E8E8 353200eb
    ldr      r0, [pc, #4]             @ 0224E8EC 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224E8F0 dfdfffeb
    pop      {r3, pc}                 @ 0224E8F4 0880bde8
    .word    0x0224E8FC          @ 0224E8F8 | func pointer -> display_0224E8FC

@ ======================================================================
@ display_0224E8FC  [arm]  addr=0x0224E8FC size=0x58  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0224E8FC:
    .arm
    push     {r4, r5, r6, lr}         @ 0224E8FC 70402de9
    mov      r6, #1                   @ 0224E900 0160a0e3
    mov      r0, r6                   @ 0224E904 0600a0e1
    bl       sub_0225AFB4             @ 0224E908 a93100eb
    cmp      r0, #0                   @ 0224E90C 000050e3
    popne    {r4, r5, r6, pc}         @ 0224E910 7080bd18
    mov      r5, #3                   @ 0224E914 0350a0e3
    mov      r4, #8                   @ 0224E918 0840a0e3
    mov      r0, r5                   @ 0224E91C 0500a0e1
    mov      r1, r6                   @ 0224E920 0610a0e1
    mov      r2, r6                   @ 0224E924 0620a0e1
    mov      r3, r4                   @ 0224E928 0430a0e1
    bl       display_0225AFD8         @ 0224E92C a93100eb
    mov      r0, r5                   @ 0224E930 0500a0e1
    mov      r3, r4                   @ 0224E934 0430a0e1
    mov      r1, #0                   @ 0224E938 0010a0e3
    mov      r2, #0x1d                @ 0224E93C 1d20a0e3
    bl       display_0225AFD8         @ 0224E940 a43100eb
    ldr      r0, [pc, #4]             @ 0224E944 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224E948 c9dfffeb
    pop      {r4, r5, r6, pc}         @ 0224E94C 7080bde8
    .word    0x0224E954          @ 0224E950 | func pointer -> sub_0224E954

@ ======================================================================
@ sub_0224E954  [arm]  addr=0x0224E954 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_0225D178
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224E954:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0224E954 f8402de9
    mov      r7, #1                   @ 0224E958 0170a0e3
    ldr      r6, [pc, #0x298]         @ 0224E95C 98629fe5
    mov      r0, r7                   @ 0224E960 0700a0e1
    mov      r4, #0                   @ 0224E964 0040a0e3
    bl       sub_0225AFB4             @ 0224E968 913100eb
    cmp      r0, #0                   @ 0224E96C 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0224E970 f880bd18
    mov      r5, r4                   @ 0224E974 0450a0e1
    mov      r0, r5                   @ 0224E978 0500a0e1
    bl       sub_0225AFB4             @ 0224E97C 8c3100eb
    cmp      r0, #0                   @ 0224E980 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0224E984 f880bd18
    ldr      r1, [r6, #8]             @ 0224E988 081096e5
    mov      r0, r5                   @ 0224E98C 0500a0e1
    ldr      r1, [r1]                 @ 0224E990 001091e5
    bl       thunk_0225D178           @ 0224E994 f73900eb
    ldr      r1, [r6, #8]             @ 0224E998 081096e5
    mov      r0, r7                   @ 0224E99C 0700a0e1
    ldr      r1, [r1, #0x3c]          @ 0224E9A0 3c1091e5
    bl       thunk_0225D178           @ 0224E9A4 f33900eb

@ ======================================================================
@ sub_0224E9A8  [arm]  addr=0x0224E9A8 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C96C, sub_0224E9A8, sub_02254380, sub_0225B6DC, sub_02242FF8, sub_02242B88, sub_022540F8, sub_0225A69C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224E9A8:
    .arm
    ldr      r0, [r6, #8]             @ 0224E9A8 080096e5
    add      r0, r0, r5, lsl #2       @ 0224E9AC 050180e0
    ldr      r0, [r0, #0x18]          @ 0224E9B0 180090e5
    bl       sub_0225C96C             @ 0224E9B4 ec3700eb
    add      r5, r5, #1               @ 0224E9B8 015085e2
    cmp      r5, #7                   @ 0224E9BC 070055e3
    blt      sub_0224E9A8             @ 0224E9C0 f8ffffba
    ldr      r0, [r6, #8]             @ 0224E9C4 080096e5
    ldr      r0, [r0, #0x34]          @ 0224E9C8 340090e5
    cmp      r0, #0                   @ 0224E9CC 000050e3
    beq      loc_0224E9D8             @ 0224E9D0 0000000a
    bl       sub_0225C96C             @ 0224E9D4 e43700eb
loc_0224E9D8:
    bl       sub_02254380             @ 0224E9D8 681600eb
    mov      r0, #0                   @ 0224E9DC 0000a0e3
    bl       sub_0225B6DC             @ 0224E9E0 3d3300eb
    bl       sub_02242FF8             @ 0224E9E4 83d1ffeb
    ldr      r0, [r6, #8]             @ 0224E9E8 080096e5
    ldrb     r0, [r0, #0x40]          @ 0224E9EC 4000d0e5
    cmp      r0, #0xc                 @ 0224E9F0 0c0050e3
    beq      loc_0224E9FC             @ 0224E9F4 0000000a
    bl       sub_02242B88             @ 0224E9F8 62d0ffeb
loc_0224E9FC:
    bl       sub_022540F8             @ 0224E9FC bd1500eb
    ldr      r0, [r6, #8]             @ 0224EA00 080096e5
    ldr      r0, [r0, #8]             @ 0224EA04 080090e5
    bl       sub_0225A69C             @ 0224EA08 232f00eb
    mov      r5, #0                   @ 0224EA0C 0050a0e3

@ ======================================================================
@ display_0224EA10  [arm]  addr=0x0224EA10 size=0x218  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - References strings: "char/ybObjMain.ncl.l"
@   - Calls: sub_0225A69C, display_0224EA10, sub_02242C24, gx_disp_layers_off, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
display_0224EA10:
    .arm
    ldr      r0, [r6, #8]             @ 0224EA10 080096e5
    add      r0, r0, r5, lsl #2       @ 0224EA14 050180e0
    ldr      r0, [r0, #0xc]           @ 0224EA18 0c0090e5
    bl       sub_0225A69C             @ 0224EA1C 1e2f00eb
    add      r5, r5, #1               @ 0224EA20 015085e2
    cmp      r5, #2                   @ 0224EA24 020055e3
    blt      display_0224EA10         @ 0224EA28 f8ffffba
    ldr      r0, [pc, #0x1cc]         @ 0224EA2C cc019fe5 | string "char/ybObjMain.ncl.l"
    ldr      r1, [pc, #0x1cc]         @ 0224EA30 cc119fe5 | func pointer
    bl       sub_02242C24             @ 0224EA34 7ad0ffeb
    mov      r5, #1                   @ 0224EA38 0150a0e3
    mov      r0, r5                   @ 0224EA3C 0500a0e1
    mov      r1, r5                   @ 0224EA40 0510a0e1
    bl       gx_disp_layers_off       @ 0224EA44 1e3400eb
    mov      r0, r4                   @ 0224EA48 0400a0e1
    mov      r1, #0x1d                @ 0224EA4C 1d10a0e3
    bl       gx_disp_layers_off       @ 0224EA50 1b3400eb
    ldr      r0, [pc, #0x1ac]         @ 0224EA54 ac019fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    str      r4, [r0]                 @ 0224EA58 004080e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    sub      r1, r0, #4               @ 0224EA5C 041040e2
    str      r4, [r0, #8]             @ 0224EA60 084080e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1]                 @ 0224EA64 b000d1e1
    and      r0, r0, #0x43            @ 0224EA68 430000e2
    orr      r0, r0, #0xe10           @ 0224EA6C e10e80e3
    strh     r0, [r1]                 @ 0224EA70 b000c1e1
    ldr      r0, [r6, #8]             @ 0224EA74 080096e5
    ldrb     r0, [r0, #0x40]          @ 0224EA78 4000d0e5
    cmp      r0, #0xd                 @ 0224EA7C 0d0050e3
    addls    pc, pc, r0, lsl #2       @ 0224EA80 00f18f90
    b        loc_0224EBF0             @ 0224EA84 590000ea
    .word    0xEA00000C          @ 0224EA88
    .word    0xEA00000B          @ 0224EA8C
    .word    0xEA000056          @ 0224EA90
    .word    0xEA000055          @ 0224EA94
    .word    0xEA00000F          @ 0224EA98
    .word    0xEA00000E          @ 0224EA9C
    .word    0xEA00000D          @ 0224EAA0
    .word    0xEA000051          @ 0224EAA4
    .word    0xEA000050          @ 0224EAA8
    .word    0xEA00000A          @ 0224EAAC
    .word    0xEA000009          @ 0224EAB0
    .word    0xEA000013          @ 0224EAB4
    .word    0xEA000037          @ 0224EAB8
    .word    0xEA00003B          @ 0224EABC
    .word    0xE1A01004          @ 0224EAC0
    .word    0xEBFFDF7D          @ 0224EAC4
    .word    0xE1A01004          @ 0224EAC8
    .word    0xE3A00002          @ 0224EACC
    .word    0xEBFFDF6B          @ 0224EAD0
    .word    0xE59F0130          @ 0224EAD4
    .word    0xEA000043          @ 0224EAD8
    .word    0xE2405004          @ 0224EADC
    .word    0xE3500009          @ 0224EAE0
    .word    0x22455002          @ 0224EAE4
    .word    0xE1A01004          @ 0224EAE8
    .word    0xE3A00002          @ 0224EAEC
    .word    0xEBFFDF63          @ 0224EAF0
    .word    0xE1A00005          @ 0224EAF4
    .word    0xE1A01004          @ 0224EAF8
    .word    0xEBFFDF6F          @ 0224EAFC
    .word    0xE59F0108          @ 0224EB00
    .word    0xEA000038          @ 0224EB04
    .word    0xEB0018CA          @ 0224EB08
    .word    0xE1A06000          @ 0224EB0C
    .word    0xE28600F0          @ 0224EB10
    .word    0xEBF843BE          @ 0224EB14
    .word    0xE5C600D0          @ 0224EB18
    .word    0xE5D600F5          @ 0224EB1C
    .word    0xE3500000          @ 0224EB20
    .word    0x0A00000D          @ 0224EB24
    .word    0xE3A05004          @ 0224EB28
    .word    0xE1A01004          @ 0224EB2C
    .word    0xE1A02005          @ 0224EB30
    .word    0xE28600C0          @ 0224EB34
    .word    0xEBF6E512          @ 0224EB38
    .word    0xE1A01004          @ 0224EB3C
    .word    0xE1A02005          @ 0224EB40
    .word    0xE28600C4          @ 0224EB44
    .word    0xEBF6E50E          @ 0224EB48
    .word    0xE1A01004          @ 0224EB4C
    .word    0xE1A02005          @ 0224EB50
    .word    0xE28600F0          @ 0224EB54
    .word    0xEBF6E50A          @ 0224EB58
    .word    0xE5C640D0          @ 0224EB5C
    .word    0xE5D600F6          @ 0224EB60
    .word    0xE3500000          @ 0224EB64
    .word    0x0A000003          @ 0224EB68
    .word    0xE28600C8          @ 0224EB6C
    .word    0xE3A01000          @ 0224EB70
    .word    0xE3A02008          @ 0224EB74
    .word    0xEBF6E502          @ 0224EB78
    .word    0xE1A01004          @ 0224EB7C
    .word    0xE3A00002          @ 0224EB80
    .word    0xEBFFDF3E          @ 0224EB84
    .word    0xE1A00004          @ 0224EB88
    .word    0xE1A01004          @ 0224EB8C
    .word    0xEBFFDF4A          @ 0224EB90
    .word    0xE59F0078          @ 0224EB94
    .word    0xEA000013          @ 0224EB98
    .word    0xE1A00004          @ 0224EB9C
    .word    0xE1A01004          @ 0224EBA0
    .word    0xEBFFDF36          @ 0224EBA4
    .word    0xE59F0068          @ 0224EBA8
    .word    0xEA00000E          @ 0224EBAC
    .word    0xE5D60001          @ 0224EBB0
    .word    0xE3500000          @ 0224EBB4
    .word    0x1A000004          @ 0224EBB8
    .word    0xE1A01005          @ 0224EBBC
    .word    0xE3A00002          @ 0224EBC0
    .word    0xEBFFDF2E          @ 0224EBC4
    .word    0xE59F004C          @ 0224EBC8
    .word    0xEA000006          @ 0224EBCC
    .word    0xEB001898          @ 0224EBD0
    .word    0xE5D000F4          @ 0224EBD4
    .word    0xEB001998          @ 0224EBD8
    .word    0xE1A00004          @ 0224EBDC
    .word    0xE1A01005          @ 0224EBE0
    .word    0xEBFFDF26          @ 0224EBE4
    .word    0xE59F0030          @ 0224EBE8
    .word    0xEBFFDF20          @ 0224EBEC
loc_0224EBF0:
    ldr      r0, [pc, #0x2c]          @ 0224EBF0 2c009fe5
    bl       sub_0225BE6C             @ 0224EBF4 9c3400eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0224EBF8 f880bde8
    .word    0x02263FEC          @ 0224EBFC
    .word    0x02260FE8          @ 0224EC00 | ptr to string "char/ybObjMain.ncl.l"
    .word    0x02002500          @ 0224EC04
    .word    0x04000010          @ 0224EC08 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x0224BFBC          @ 0224EC0C | func pointer -> sub_0224BFBC
    .word    0x0224CABC          @ 0224EC10 | func pointer -> sub_0224CABC
    .word    0x02252B94          @ 0224EC14 | func pointer -> sub_02252B94
    .word    0x02250004          @ 0224EC18 | func pointer -> display_02250004
    .word    0x022516C4          @ 0224EC1C | func pointer -> sub_022516C4
    .word    0x022523CC          @ 0224EC20 | func pointer -> sub_022523CC
    .word    0x02263FF4          @ 0224EC24

@ ======================================================================
@ sub_0224EC28  [arm]  addr=0x0224EC28 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B948
@   - Called from 6 known site(s)
@ ======================================================================
sub_0224EC28:
    .arm
    push     {r4, r5, r6, lr}         @ 0224EC28 70402de9
    ldr      r4, [pc, #0xa8]          @ 0224EC2C a8409fe5
    mov      r1, #0x1d                @ 0224EC30 1d10a0e3
    ldrh     r0, [r4, #4]             @ 0224EC34 b400d4e1
    bl       #0x20012b8               @ 0224EC38 9ec9f6eb
    ldr      r1, [r4, #8]             @ 0224EC3C 081094e5
    mov      r4, r0                   @ 0224EC40 0040a0e1
    mov      r6, #0                   @ 0224EC44 0060a0e3
    ldr      r0, [r1, #0x14]          @ 0224EC48 140091e5
    mov      r1, r6                   @ 0224EC4C 0610a0e1
    bl       sub_0225B948             @ 0224EC50 3c3300eb
    mov      r5, r4                   @ 0224EC54 0450a0e1

@ ======================================================================
@ sub_0224EC58  [arm]  addr=0x0224EC58 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224ECE4, sub_0224EC58, sub_0225413C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224EC58:
    .arm
    mov      r0, r5                   @ 0224EC58 0500a0e1
    mov      r1, r6                   @ 0224EC5C 0610a0e1
    bl       sub_0224ECE4             @ 0224EC60 1f0000eb
    add      r6, r6, #1               @ 0224EC64 016086e2
    cmp      r6, #5                   @ 0224EC68 050056e3
    add      r5, r5, #1               @ 0224EC6C 015085e2
    blt      sub_0224EC58             @ 0224EC70 f8ffffba
    ldr      r0, [pc, #0x60]          @ 0224EC74 60009fe5
    ldr      r1, [pc, #0x60]          @ 0224EC78 60109fe5 | ptr 0x02260086
    lsl      r2, r4, #1               @ 0224EC7C 8420a0e1
    ldr      r3, [r0, #8]             @ 0224EC80 083090e5
    ldrh     r0, [r1, r2]             @ 0224EC84 b20091e1
    ldr      r2, [r3, #8]             @ 0224EC88 082093e5
    mov      r5, #0                   @ 0224EC8C 0050a0e3
    mov      r1, r5                   @ 0224EC90 0510a0e1
    add      r0, r2, r0, lsl #1       @ 0224EC94 800082e0
    mov      r2, #0x1e                @ 0224EC98 1e20a0e3
    mov      r3, #0x13                @ 0224EC9C 1330a0e3
    bl       sub_0225413C             @ 0224ECA0 251500eb

@ ======================================================================
@ sub_0224ECA4  [arm]  addr=0x0224ECA4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224EE84, sub_0224ECA4, sub_02254124, sub_0225B9F8, sub_0224F318
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224ECA4:
    .arm
    mov      r0, r4                   @ 0224ECA4 0400a0e1
    mov      r1, r5                   @ 0224ECA8 0510a0e1
    bl       sub_0224EE84             @ 0224ECAC 740000eb
    add      r5, r5, #1               @ 0224ECB0 015085e2
    cmp      r5, #5                   @ 0224ECB4 050055e3
    add      r4, r4, #1               @ 0224ECB8 014084e2
    blt      sub_0224ECA4             @ 0224ECBC f8ffffba
    bl       sub_02254124             @ 0224ECC0 171500eb
    ldr      r0, [pc, #0x10]          @ 0224ECC4 10009fe5
    ldr      r0, [r0, #8]             @ 0224ECC8 080090e5
    ldr      r0, [r0, #0x14]          @ 0224ECCC 140090e5
    bl       sub_0225B9F8             @ 0224ECD0 483300eb
    bl       sub_0224F318             @ 0224ECD4 8f0100eb
    pop      {r4, r5, r6, pc}         @ 0224ECD8 7080bde8
    .word    0x02263FEC          @ 0224ECDC
    .word    0x02260086          @ 0224ECE0

@ ======================================================================
@ sub_0224ECE4  [arm]  addr=0x0224ECE4 size=0x1A0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224ECE4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0224ECE4 78402de9
    sub      sp, sp, #0x24            @ 0224ECE8 24d04de2
    mov      r6, r0                   @ 0224ECEC 0060a0e1
    mov      r5, r1                   @ 0224ECF0 0150a0e1
    bl       sub_02254E38             @ 0224ECF4 4f1800eb
    cmp      r6, #8                   @ 0224ECF8 080056e3
    addls    pc, pc, r6, lsl #2       @ 0224ECFC 06f18f90
    b        loc_0224EE7C             @ 0224ED00 5d0000ea
    .word    0xEA000007          @ 0224ED04
    .word    0xEA00000B          @ 0224ED08
    .word    0xEA00005A          @ 0224ED0C
    .word    0xEA00002E          @ 0224ED10
    .word    0xEA000036          @ 0224ED14
    .word    0xEA00003E          @ 0224ED18
    .word    0xEA000056          @ 0224ED1C
    .word    0xEA000045          @ 0224ED20
    .word    0xEA00004D          @ 0224ED24
    .word    0xE1A01005          @ 0224ED28
    .word    0xE2800040          @ 0224ED2C
    .word    0xEB0000FF          @ 0224ED30
    .word    0xE28DD024          @ 0224ED34
    .word    0xE8BD8078          @ 0224ED38
    .word    0xE5D010E6          @ 0224ED3C
    .word    0xE1A01F01          @ 0224ED40
    .word    0xE1A01F21          @ 0224ED44
    .word    0xE3510003          @ 0224ED48
    .word    0x908FF101          @ 0224ED4C
    .word    0xEA00000A          @ 0224ED50
    .word    0xEA000002          @ 0224ED54
    .word    0xEA000003          @ 0224ED58
    .word    0xEA000004          @ 0224ED5C
    .word    0xEA000005          @ 0224ED60
    .word    0xE28DD024          @ 0224ED64
    .word    0xE8BD8078          @ 0224ED68
    .word    0xE3A0400A          @ 0224ED6C
    .word    0xEA000002          @ 0224ED70
    .word    0xE3A0401A          @ 0224ED74
    .word    0xEA000000          @ 0224ED78
    .word    0xE3A04020          @ 0224ED7C
    .word    0xE5D000E6          @ 0224ED80
    .word    0xE28D6000          @ 0224ED84
    .word    0xE3A01000          @ 0224ED88
    .word    0xE1A00C00          @ 0224ED8C
    .word    0xE1A00D20          @ 0224ED90
    .word    0xE3500001          @ 0224ED94
    .word    0x00840FA4          @ 0224ED98
    .word    0x01A040C0          @ 0224ED9C
    .word    0xE1A00006          @ 0224EDA0
    .word    0xE3A02021          @ 0224EDA4
    .word    0xEBF6E476          @ 0224EDA8
    .word    0xE1A00006          @ 0224EDAC
    .word    0xE1A02004          @ 0224EDB0
    .word    0xE3A0102A          @ 0224EDB4
    .word    0xEBF7361B          @ 0224EDB8
    .word    0xE1A00006          @ 0224EDBC
    .word    0xE1A01005          @ 0224EDC0
    .word    0xEB0000DA          @ 0224EDC4
    .word    0xE28DD024          @ 0224EDC8
    .word    0xE8BD8078          @ 0224EDCC
    .word    0xE5D010F5          @ 0224EDD0
    .word    0xE3510000          @ 0224EDD4
    .word    0x128DD024          @ 0224EDD8
    .word    0x18BD8078          @ 0224EDDC
    .word    0xE1A01005          @ 0224EDE0
    .word    0xE28000C0          @ 0224EDE4
    .word    0xEB000124          @ 0224EDE8
    .word    0xE28DD024          @ 0224EDEC
    .word    0xE8BD8078          @ 0224EDF0
    .word    0xE5D010F5          @ 0224EDF4
    .word    0xE3510000          @ 0224EDF8
    .word    0x128DD024          @ 0224EDFC
    .word    0x18BD8078          @ 0224EE00
    .word    0xE1A01005          @ 0224EE04
    .word    0xE28000F0          @ 0224EE08
    .word    0xEB00011B          @ 0224EE0C
    .word    0xE28DD024          @ 0224EE10
    .word    0xE8BD8078          @ 0224EE14
    .word    0xE5D010F5          @ 0224EE18
    .word    0xE3510000          @ 0224EE1C
    .word    0x128DD024          @ 0224EE20
    .word    0x18BD8078          @ 0224EE24
    .word    0xE1A01005          @ 0224EE28
    .word    0xE28000C4          @ 0224EE2C
    .word    0xEB000112          @ 0224EE30
    .word    0xE28DD024          @ 0224EE34
    .word    0xE8BD8078          @ 0224EE38
    .word    0xE5D010F6          @ 0224EE3C
    .word    0xE3510000          @ 0224EE40
    .word    0x128DD024          @ 0224EE44
    .word    0x18BD8078          @ 0224EE48
    .word    0xE1A01005          @ 0224EE4C
    .word    0xE28000C8          @ 0224EE50
    .word    0xEB000109          @ 0224EE54
    .word    0xE28DD024          @ 0224EE58
    .word    0xE8BD8078          @ 0224EE5C
    .word    0xE5D010F6          @ 0224EE60
    .word    0xE3510000          @ 0224EE64
    .word    0x128DD024          @ 0224EE68
    .word    0x18BD8078          @ 0224EE6C
    .word    0xE1A01005          @ 0224EE70
    .word    0xE28000CC          @ 0224EE74
    .word    0xEB000100          @ 0224EE78
loc_0224EE7C:
    add      sp, sp, #0x24            @ 0224EE7C 24d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0224EE80 7880bde8

@ ======================================================================
@ sub_0224EE84  [arm]  addr=0x0224EE84 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_0224F044
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224EE84:
    .arm
    push     {r4, r5, r6, lr}         @ 0224EE84 70402de9
    mov      r4, r0                   @ 0224EE88 0040a0e1
    mov      r6, r1                   @ 0224EE8C 0160a0e1
    bl       sub_02254E38             @ 0224EE90 e81700eb
    cmp      r4, #8                   @ 0224EE94 080054e3
    addls    pc, pc, r4, lsl #2       @ 0224EE98 04f18f90
    b        loc_0224EF98             @ 0224EE9C 3d0000ea
    .word    0xEA000007          @ 0224EEA0
    .word    0xEA000006          @ 0224EEA4
    .word    0xEA00000C          @ 0224EEA8
    .word    0xEA00001E          @ 0224EEAC
    .word    0xEA00001D          @ 0224EEB0
    .word    0xEA00001C          @ 0224EEB4
    .word    0xEA00001D          @ 0224EEB8
    .word    0xEA00002F          @ 0224EEBC
    .word    0xEA00002E          @ 0224EEC0
    .word    0xE3A04000          @ 0224EEC4
    .word    0xE1A00004          @ 0224EEC8
    .word    0xE1A05004          @ 0224EECC
    .word    0xEB000038          @ 0224EED0
    .word    0xE3500000          @ 0224EED4
    .word    0x03A05002          @ 0224EED8
    .word    0xEA00002F          @ 0224EEDC
    .word    0xE59F20CC          @ 0224EEE0
    .word    0xE5D000F5          @ 0224EEE4
    .word    0xE5923008          @ 0224EEE8
    .word    0xE3A01000          @ 0224EEEC
    .word    0xE5D32004          @ 0224EEF0
    .word    0xE3500000          @ 0224EEF4
    .word    0x13A04001          @ 0224EEF8
    .word    0x13A00004          @ 0224EEFC
    .word    0x03A04002          @ 0224EF00
    .word    0x03A00003          @ 0224EF04
    .word    0xE3520000          @ 0224EF08
    .word    0xE1A05001          @ 0224EF0C
    .word    0xE5D32005          @ 0224EF10
    .word    0x13A05001          @ 0224EF14
    .word    0xE3520000          @ 0224EF18
    .word    0x13A01001          @ 0224EF1C
    .word    0xE1A02006          @ 0224EF20
    .word    0xEB000046          @ 0224EF24
    .word    0xEA00001C          @ 0224EF28
    .word    0xE5D000F5          @ 0224EF2C
    .word    0xEA000013          @ 0224EF30
    .word    0xE5D020F6          @ 0224EF34
    .word    0xE3A01000          @ 0224EF38
    .word    0xE1A05001          @ 0224EF3C
    .word    0xE3520000          @ 0224EF40
    .word    0x13A04001          @ 0224EF44
    .word    0x13A00004          @ 0224EF48
    .word    0x1A000004          @ 0224EF4C
    .word    0xE5D000F5          @ 0224EF50
    .word    0xE3A04002          @ 0224EF54
    .word    0xE3500000          @ 0224EF58
    .word    0x03A05002          @ 0224EF5C
    .word    0xE3A00003          @ 0224EF60
    .word    0xE59F2048          @ 0224EF64
    .word    0xE5923008          @ 0224EF68
    .word    0xE5D32006          @ 0224EF6C
    .word    0xE3520000          @ 0224EF70
    .word    0x13A05001          @ 0224EF74
    .word    0xE5D32007          @ 0224EF78
    .word    0xEAFFFFE5          @ 0224EF7C
    .word    0xE5D000F6          @ 0224EF80
    .word    0xE3500000          @ 0224EF84
    .word    0xE3A04000          @ 0224EF88
    .word    0x13A05002          @ 0224EF8C
    .word    0x01A05004          @ 0224EF90
    .word    0xEA000001          @ 0224EF94
loc_0224EF98:
    mov      r4, #0                   @ 0224EF98 0040a0e3
    mov      r5, #2                   @ 0224EF9C 0250a0e3
    mov      r0, r4                   @ 0224EFA0 0400a0e1
    mov      r1, r5                   @ 0224EFA4 0510a0e1
    mov      r2, r6                   @ 0224EFA8 0620a0e1
    bl       sub_0224F044             @ 0224EFAC 240000eb
    pop      {r4, r5, r6, pc}         @ 0224EFB0 7080bde8
    .word    0x02263FEC          @ 0224EFB4

@ ======================================================================
@ sub_0224EFB8  [arm]  addr=0x0224EFB8 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224EFB8:
    .arm
    push     {r4, lr}                 @ 0224EFB8 10402de9
    mov      r4, r0                   @ 0224EFBC 0040a0e1
    bl       sub_02254E38             @ 0224EFC0 9c1700eb
    cmp      r4, #0xa                 @ 0224EFC4 0a0054e3
    mov      r1, #1                   @ 0224EFC8 0110a0e3
    addls    pc, pc, r4, lsl #2       @ 0224EFCC 04f18f90
    b        loc_0224F03C             @ 0224EFD0 190000ea
    .word    0xEA00000D          @ 0224EFD4
    .word    0xEA00000C          @ 0224EFD8
    .word    0xEA000016          @ 0224EFDC
    .word    0xEA000015          @ 0224EFE0
    .word    0xEA00000F          @ 0224EFE4
    .word    0xEA00000E          @ 0224EFE8
    .word    0xEA00000D          @ 0224EFEC
    .word    0xEA000002          @ 0224EFF0
    .word    0xEA000010          @ 0224EFF4
    .word    0xEA00000C          @ 0224EFF8
    .word    0xEA00000B          @ 0224EFFC
    .word    0xE5D000F5          @ 0224F000
    .word    0xE3500000          @ 0224F004
    .word    0x03A01000          @ 0224F008
    .word    0xEA00000A          @ 0224F00C
    .word    0xE5D000E7          @ 0224F010
    .word    0xE28000FF          @ 0224F014
    .word    0xE20000FF          @ 0224F018
    .word    0xE3500001          @ 0224F01C
    .word    0x93A01000          @ 0224F020
    .word    0xEA000004          @ 0224F024
    .word    0xE5D000F5          @ 0224F028
    .word    0xEA000000          @ 0224F02C
    .word    0xE5D000F6          @ 0224F030
    .word    0xE3500000          @ 0224F034
    .word    0x13A01000          @ 0224F038
loc_0224F03C:
    mov      r0, r1                   @ 0224F03C 0100a0e1
    pop      {r4, pc}                 @ 0224F040 1080bde8

@ ======================================================================
@ sub_0224F044  [arm]  addr=0x0224F044 size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F788, sub_0225AD08
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224F044:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0224F044 f0402de9
    sub      sp, sp, #0xc             @ 0224F048 0cd04de2
    ldr      r7, [pc, #0xd4]          @ 0224F04C d4709fe5
    mov      ip, #0xc0                @ 0224F050 c0c0a0e3
    ldr      r3, [r7, #8]             @ 0224F054 083097e5
    mov      r6, r0                   @ 0224F058 0060a0e1
    mov      r4, #0x8f                @ 0224F05C 8f40a0e3
    add      r3, r3, #0x18            @ 0224F060 183083e2
    sub      r0, r6, #1               @ 0224F064 010046e2
    mov      lr, #0xcc                @ 0224F068 cce0a0e3
    mov      r5, r1                   @ 0224F06C 0150a0e1
    strh     lr, [sp]                 @ 0224F070 b0e0cde1
    strh     ip, [sp, #2]             @ 0224F074 b2c0cde1
    strh     ip, [sp, #4]             @ 0224F078 b4c0cde1
    strh     r4, [sp, #6]             @ 0224F07C b640cde1
    strh     r4, [sp, #8]             @ 0224F080 b840cde1
    cmp      r0, #1                   @ 0224F084 010050e3
    add      r4, r3, r2, lsl #2       @ 0224F088 024183e0
    bhi      loc_0224F0A8             @ 0224F08C 0500008a
    mov      r0, r2                   @ 0224F090 0200a0e1
    bl       sub_0224F788             @ 0224F094 bb0100eb
    cmp      r0, #2                   @ 0224F098 020050e3
    ldr      r0, [r7, #8]             @ 0224F09C 080097e5
    addeq    r4, r0, #0x2c            @ 0224F0A0 2c408002
    addne    r4, r0, #0x30            @ 0224F0A4 30408012
loc_0224F0A8:
    ldr      r0, [pc, #0x7c]          @ 0224F0A8 7c009fe5 | ptr 0x02260077
    add      r1, r6, r6, lsl #1       @ 0224F0AC 861086e0
    add      r0, r0, r1               @ 0224F0B0 010080e0
    ldrb     r1, [r5, r0]             @ 0224F0B4 0010d5e7
    ldr      r2, [r4]                 @ 0224F0B8 002094e5
    cmp      r1, #0                   @ 0224F0BC 000051e3
    ldreq    r0, [pc, #0x68]          @ 0224F0C0 68009f05
    ldreq    r1, [r2]                 @ 0224F0C4 00109205
    addeq    sp, sp, #0xc             @ 0224F0C8 0cd08d02
    andeq    r0, r1, r0               @ 0224F0CC 00000100
    orreq    r0, r0, #0x1000000       @ 0224F0D0 01048003
    streq    r0, [r2]                 @ 0224F0D4 00008205
    popeq    {r4, r5, r6, r7, pc}     @ 0224F0D8 f080bd08
    mov      r0, #0                   @ 0224F0DC 0000a0e3
    bl       sub_0225AD08             @ 0224F0E0 082f00eb
    ldr      r3, [r4]                 @ 0224F0E4 003094e5
    add      r0, sp, #0               @ 0224F0E8 00008de2
    lsl      r1, r6, #1               @ 0224F0EC 8610a0e1
    ldrh     r2, [r0, r1]             @ 0224F0F0 b12090e1
    ldr      r1, [r3]                 @ 0224F0F4 001093e5
    ldr      r0, [pc, #0x30]          @ 0224F0F8 30009fe5
    lsl      r2, r2, #0x17            @ 0224F0FC 822ba0e1
    and      r0, r1, r0               @ 0224F100 000001e0
    orr      r0, r0, r2, lsr #7       @ 0224F104 a20380e1
    str      r0, [r3]                 @ 0224F108 000083e5
    ldr      r1, [r4]                 @ 0224F10C 001094e5
    ldrh     r0, [r1, #4]             @ 0224F110 b400d1e1
    bic      r0, r0, #0xc00           @ 0224F114 030bc0e3
    orr      r0, r0, #0xc00           @ 0224F118 030b80e3
    strh     r0, [r1, #4]             @ 0224F11C b400c1e1
    add      sp, sp, #0xc             @ 0224F120 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0224F124 f080bde8
    .word    0x02263FEC          @ 0224F128
    .word    0x02260077          @ 0224F12C
    .word    0xFE00FF00          @ 0224F130

@ ======================================================================
@ sub_0224F134  [arm]  addr=0x0224F134 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225CC34, sub_0224F1A4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224F134:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0224F134 f0412de9
    sub      sp, sp, #0x30            @ 0224F138 30d04de2
    mov      r8, r0                   @ 0224F13C 0080a0e1
    mov      r4, r1                   @ 0224F140 0140a0e1
    add      r0, sp, #0xc             @ 0224F144 0c008de2
    mov      r1, #0                   @ 0224F148 0010a0e3
    mov      r2, #0x22                @ 0224F14C 2220a0e3
    bl       mi_cpu_fill8             @ 0224F150 8ce3f6eb
    mov      r0, r8                   @ 0224F154 0800a0e1
    mov      r1, #0x20                @ 0224F158 2010a0e3
    bl       sub_0225CC34             @ 0224F15C b43600eb
    mov      r5, r0                   @ 0224F160 0050a0e1
    mov      r7, r5                   @ 0224F164 0570a0e1
    cmp      r5, #0x10                @ 0224F168 100055e3
    movgt    r7, #0x10                @ 0224F16C 1070a0c3
    cmp      r7, #0                   @ 0224F170 000057e3
    mov      r6, #0                   @ 0224F174 0060a0e3
    ble      sub_0224F1A4             @ 0224F178 090000da
    ldr      r2, [pc, #0xf4]          @ 0224F17C f4209fe5
    add      r1, sp, #0xc             @ 0224F180 0c108de2

@ ======================================================================
@ sub_0224F184  [arm]  addr=0x0224F184 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F184
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F184:
    .arm
    ldrb     r3, [r8, r6]             @ 0224F184 0630d8e7
    lsl      r0, r6, #1               @ 0224F188 8600a0e1
    add      r6, r6, #1               @ 0224F18C 016086e2
    cmp      r3, #0x20                @ 0224F190 200053e3
    strheq   r2, [r1, r0]             @ 0224F194 b0208101
    strhne   r3, [r1, r0]             @ 0224F198 b0308111
    cmp      r6, r7                   @ 0224F19C 070056e1
    blt      sub_0224F184             @ 0224F1A0 f7ffffba

@ ======================================================================
@ sub_0224F1A4  [arm]  addr=0x0224F1A4 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225B7E4, sub_0224F23C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F1A4:
    .arm
    mov      r0, #0x1d                @ 0224F1A4 1d00a0e3
    mul      r0, r4, r0               @ 0224F1A8 940000e0
    add      r6, r0, #2               @ 0224F1AC 026080e2
    mov      r0, #8                   @ 0224F1B0 0800a0e3
    add      r4, sp, #0xc             @ 0224F1B4 0c408de2
    stm      sp, {r0, r4}             @ 0224F1B8 11008de8
    mov      r1, #1                   @ 0224F1BC 0110a0e3
    str      r1, [sp, #8]             @ 0224F1C0 08108de5
    ldr      r0, [pc, #0xb0]          @ 0224F1C4 b0009fe5
    cmp      r5, #0x10                @ 0224F1C8 100055e3
    ldr      r0, [r0, #8]             @ 0224F1CC 080090e5
    addle    r6, r6, #5               @ 0224F1D0 056086d2
    ldr      r0, [r0, #0x14]          @ 0224F1D4 140090e5
    mov      r2, r6                   @ 0224F1D8 0620a0e1
    mov      r1, #0x48                @ 0224F1DC 4810a0e3
    mov      r3, #2                   @ 0224F1E0 0230a0e3
    bl       sub_0225B7E4             @ 0224F1E4 7e3100eb
    cmp      r5, #0x10                @ 0224F1E8 100055e3
    addle    sp, sp, #0x30            @ 0224F1EC 30d08dd2
    pople    {r4, r5, r6, r7, r8, pc} @ 0224F1F0 f081bdd8
    mov      r7, #0                   @ 0224F1F4 0070a0e3
    mov      r0, r4                   @ 0224F1F8 0400a0e1
    mov      r1, r7                   @ 0224F1FC 0710a0e1
    mov      r2, #0x22                @ 0224F200 2220a0e3
    bl       mi_cpu_fill8             @ 0224F204 5fe3f6eb
    sub      r3, r5, #0x10            @ 0224F208 103045e2
    cmp      r3, #0                   @ 0224F20C 000053e3
    ble      sub_0224F23C             @ 0224F210 090000da
    ldr      r1, [pc, #0x5c]          @ 0224F214 5c109fe5

@ ======================================================================
@ sub_0224F218  [arm]  addr=0x0224F218 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F218
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F218:
    .arm
    add      r0, r8, r7               @ 0224F218 070088e0
    ldrb     r2, [r0, #0x10]          @ 0224F21C 1020d0e5
    lsl      r0, r7, #1               @ 0224F220 8700a0e1
    add      r7, r7, #1               @ 0224F224 017087e2
    cmp      r2, #0x20                @ 0224F228 200052e3
    strheq   r1, [r4, r0]             @ 0224F22C b0108401
    strhne   r2, [r4, r0]             @ 0224F230 b0208411
    cmp      r7, r3                   @ 0224F234 030057e1
    blt      sub_0224F218             @ 0224F238 f6ffffba

@ ======================================================================
@ sub_0224F23C  [arm]  addr=0x0224F23C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225B7E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F23C:
    .arm
    mov      r1, #8                   @ 0224F23C 0810a0e3
    str      r1, [sp]                 @ 0224F240 00108de5
    add      r0, sp, #0xc             @ 0224F244 0c008de2
    str      r0, [sp, #4]             @ 0224F248 04008de5
    mov      r1, #1                   @ 0224F24C 0110a0e3
    str      r1, [sp, #8]             @ 0224F250 08108de5
    ldr      r0, [pc, #0x20]          @ 0224F254 20009fe5
    add      r2, r6, #0xc             @ 0224F258 0c2086e2
    ldr      r0, [r0, #8]             @ 0224F25C 080090e5
    mov      r1, #0x48                @ 0224F260 4810a0e3
    ldr      r0, [r0, #0x14]          @ 0224F264 140090e5
    mov      r3, #2                   @ 0224F268 0230a0e3
    bl       sub_0225B7E4             @ 0224F26C 5c3100eb
    add      sp, sp, #0x30            @ 0224F270 30d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0224F274 f081bde8
    .word    0x0000E01D          @ 0224F278
    .word    0x02263FEC          @ 0224F27C

@ ======================================================================
@ ui_format_ip_address  [arm]  addr=0x0224F280 size=0x98  category=unknown
@   - References strings: "%3d.%3d.%3d.%3d"
@   - Uses multiply instructions
@   - Calls: sub_0225CC60, sub_0225B7E4
@   - Called from 0 known site(s)
@ ======================================================================
ui_format_ip_address:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0224F280 f0402de9
    sub      sp, sp, #0x3c            @ 0224F284 3cd04de2
    ldrb     r3, [r0, #1]             @ 0224F288 0130d0e5
    ldrb     r2, [r0, #2]             @ 0224F28C 0220d0e5
    ldrb     r5, [r0, #3]             @ 0224F290 0350d0e5
    str      r3, [sp]                 @ 0224F294 00308de5
    str      r2, [sp, #4]             @ 0224F298 04208de5
    ldrb     r3, [r0]                 @ 0224F29C 0030d0e5
    add      r7, sp, #0xc             @ 0224F2A0 0c708de2
    mov      r6, #0x10                @ 0224F2A4 1060a0e3
    mov      r4, r1                   @ 0224F2A8 0140a0e1
    ldr      r2, [pc, #0x5c]          @ 0224F2AC 5c209fe5 | string "%3d.%3d.%3d.%3d"
    mov      r0, r7                   @ 0224F2B0 0700a0e1
    mov      r1, r6                   @ 0224F2B4 0610a0e1
    str      r5, [sp, #8]             @ 0224F2B8 08508de5
    bl       sub_02004F8C             @ 0224F2BC 32d7f6eb
    add      r5, sp, #0x1c            @ 0224F2C0 1c508de2
    mov      r1, r7                   @ 0224F2C4 0710a0e1
    mov      r0, r5                   @ 0224F2C8 0500a0e1
    mov      r2, r6                   @ 0224F2CC 0620a0e1
    bl       sub_0225CC60             @ 0224F2D0 623600eb
    mov      r2, #7                   @ 0224F2D4 0720a0e3
    mov      r0, #0x1d                @ 0224F2D8 1d00a0e3
    mul      r1, r4, r0               @ 0224F2DC 940001e0
    stm      sp, {r2, r5}             @ 0224F2E0 24008de8
    mov      r2, #1                   @ 0224F2E4 0120a0e3
    str      r2, [sp, #8]             @ 0224F2E8 08208de5
    ldr      r0, [pc, #0x20]          @ 0224F2EC 20009fe5
    add      r2, r1, #8               @ 0224F2F0 082081e2
    ldr      r0, [r0, #8]             @ 0224F2F4 080090e5
    mov      r1, #0x5f                @ 0224F2F8 5f10a0e3
    ldr      r0, [r0, #0x14]          @ 0224F2FC 140090e5
    mov      r3, #2                   @ 0224F300 0230a0e3
    bl       sub_0225B7E4             @ 0224F304 363100eb
    add      sp, sp, #0x3c            @ 0224F308 3cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0224F30C f080bde8
    .word    0x02261000          @ 0224F310 | ptr to string "%3d.%3d.%3d.%3d"
    .word    0x02263FEC          @ 0224F314

@ ======================================================================
@ sub_0224F318  [arm]  addr=0x0224F318 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0224F318:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0224F318 f0412de9
    sub      sp, sp, #8               @ 0224F31C 08d04de2
    ldr      r5, [pc, #0x194]         @ 0224F320 94519fe5
    mov      r7, #0x1d                @ 0224F324 1d70a0e3
    ldrh     r0, [r5, #4]             @ 0224F328 b400d5e1
    mov      r1, r7                   @ 0224F32C 0710a0e1
    ldr      r4, [pc, #0x188]         @ 0224F330 88419fe5
    bl       #0x20012b8               @ 0224F334 dfc7f6eb
    mov      r6, r0                   @ 0224F338 0060a0e1
    ldrh     r0, [r5, #4]             @ 0224F33C b400d5e1
    mov      r1, r7                   @ 0224F340 0710a0e1
    bl       #0x20012f4               @ 0224F344 eac7f6eb
    ldr      r2, [r5, #8]             @ 0224F348 082095e5
    rsb      r1, r0, #0x34            @ 0224F34C 341060e2
    ldr      r0, [r2, #0x34]          @ 0224F350 340092e5
    cmp      r0, #0                   @ 0224F354 000050e3
    beq      loc_0224F388             @ 0224F358 0a00000a
    ldr      r7, [r2, #0x34]          @ 0224F35C 347092e5
    mov      r3, #0x26                @ 0224F360 2630a0e3
    ldr      r2, [r7]                 @ 0224F364 002097e5
    cmp      r6, #0                   @ 0224F368 000056e3
    movne    r3, #0x100               @ 0224F36C 013ca013
    and      r0, r1, #0xff            @ 0224F370 ff0001e2
    and      r2, r2, r4               @ 0224F374 042002e0
    lsl      r3, r3, #0x17            @ 0224F378 833ba0e1
    orr      r0, r2, r0               @ 0224F37C 000082e1
    orr      r0, r0, r3, lsr #7       @ 0224F380 a30380e1
    str      r0, [r7]                 @ 0224F384 000087e5
loc_0224F388:
    ldr      ip, [pc, #0x134]         @ 0224F388 34c19fe5
    mov      r2, r1                   @ 0224F38C 0120a0e1
    mov      r3, #0                   @ 0224F390 0030a0e3

@ ======================================================================
@ sub_0224F394  [arm]  addr=0x0224F394 size=0xFC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224F394, sub_0224F490
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F394:
    .arm
    ldr      r0, [r5, #8]             @ 0224F394 080095e5
    and      lr, r2, #0xff            @ 0224F398 ffe002e2
    add      r0, r0, r3, lsl #2       @ 0224F39C 030180e0
    ldr      r0, [r0, #0x18]          @ 0224F3A0 180090e5
    add      r3, r3, #1               @ 0224F3A4 013083e2
    ldr      r8, [r0]                 @ 0224F3A8 008090e5
    cmp      r3, #5                   @ 0224F3AC 050053e3
    mov      r7, r8                   @ 0224F3B0 0870a0e1
    and      r8, r8, ip               @ 0224F3B4 0c8008e0
    lsr      r8, r8, #0x10            @ 0224F3B8 2888a0e1
    and      r7, r7, r4               @ 0224F3BC 047007e0
    lsl      r8, r8, #0x17            @ 0224F3C0 888ba0e1
    orr      r7, r7, lr               @ 0224F3C4 0e7087e1
    orr      r7, r7, r8, lsr #7       @ 0224F3C8 a87387e1
    str      r7, [r0]                 @ 0224F3CC 007080e5
    add      r2, r2, #0x1d            @ 0224F3D0 1d2082e2
    blt      sub_0224F394             @ 0224F3D4 eeffffba
    ldr      r4, [pc, #0xdc]          @ 0224F3D8 dc409fe5
    cmp      r6, #2                   @ 0224F3DC 020056e3
    ldr      r0, [r4, #8]             @ 0224F3E0 080094e5
    ldr      r3, [pc, #0xd4]          @ 0224F3E4 d4309fe5
    ldrgt    r2, [r0, #0x2c]          @ 0224F3E8 2c2090c5
    ldrgt    r0, [r2]                 @ 0224F3EC 000092c5
    andgt    r0, r0, r3               @ 0224F3F0 030000c0
    orrgt    r0, r0, #0x1000000       @ 0224F3F4 010480c3
    strgt    r0, [r2]                 @ 0224F3F8 000082c5
    bgt      loc_0224F43C             @ 0224F3FC 0e0000ca
    rsb      r5, r6, #2               @ 0224F400 025066e2
    mov      r2, #0x1d                @ 0224F404 1d20a0e3
    mla      ip, r5, r2, r1           @ 0224F408 95122ce0
    ldr      r0, [r0, #0x2c]          @ 0224F40C 2c0090e5
    ldr      r2, [pc, #0xac]          @ 0224F410 ac209fe5
    ldr      lr, [r0]                 @ 0224F414 00e090e5
    mov      r5, lr                   @ 0224F418 0e50a0e1
    and      r2, lr, r2               @ 0224F41C 02200ee0
    lsr      lr, r2, #0x10            @ 0224F420 22e8a0e1
    and      r2, ip, #0xff            @ 0224F424 ff200ce2
    and      r5, r5, r3               @ 0224F428 035005e0
    lsl      ip, lr, #0x17            @ 0224F42C 8ecba0e1
    orr      r2, r5, r2               @ 0224F430 022085e1
    orr      r2, r2, ip, lsr #7       @ 0224F434 ac2382e1
    str      r2, [r0]                 @ 0224F438 002080e5
loc_0224F43C:
    cmp      r6, #2                   @ 0224F43C 020056e3
    blt      sub_0224F490             @ 0224F440 120000ba
    cmp      r6, #6                   @ 0224F444 060056e3
    bgt      sub_0224F490             @ 0224F448 100000ca
    ldr      r0, [r4, #8]             @ 0224F44C 080094e5
    rsb      r5, r6, #6               @ 0224F450 065066e2
    mov      r2, #0x1d                @ 0224F454 1d20a0e3
    mla      r2, r5, r2, r1           @ 0224F458 951222e0
    ldr      r0, [r0, #0x30]          @ 0224F45C 300090e5
    ldr      r1, [pc, #0x5c]          @ 0224F460 5c109fe5
    ldr      r6, [r0]                 @ 0224F464 006090e5
    mov      r5, r6                   @ 0224F468 0650a0e1
    and      r1, r6, r1               @ 0224F46C 011006e0
    lsr      r6, r1, #0x10            @ 0224F470 2168a0e1
    and      r1, r2, #0xff            @ 0224F474 ff1002e2
    and      r3, r5, r3               @ 0224F478 033005e0
    lsl      r2, r6, #0x17            @ 0224F47C 862ba0e1
    orr      r1, r3, r1               @ 0224F480 011083e1
    orr      r1, r1, r2, lsr #7       @ 0224F484 a21381e1
    str      r1, [r0]                 @ 0224F488 001080e5
    b        loc_0224F4A8             @ 0224F48C 050000ea

@ ======================================================================
@ sub_0224F490  [arm]  addr=0x0224F490 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F490:
    .arm
    ldr      r0, [r4, #8]             @ 0224F490 080094e5
    ldr      r1, [r0, #0x30]          @ 0224F494 301090e5
    ldr      r0, [r1]                 @ 0224F498 000091e5
    and      r0, r0, r3               @ 0224F49C 030000e0
    orr      r0, r0, #0x1000000       @ 0224F4A0 010480e3
    str      r0, [r1]                 @ 0224F4A4 000081e5
loc_0224F4A8:
    ldr      r0, [r4, #8]             @ 0224F4A8 080094e5
    mov      r1, #1                   @ 0224F4AC 0110a0e3
    strb     r1, [r0, #0x44]          @ 0224F4B0 4410c0e5
    add      sp, sp, #8               @ 0224F4B4 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0224F4B8 f081bde8
    .word    0x02263FEC          @ 0224F4BC
    .word    0xFE00FF00          @ 0224F4C0
    .word    0x01FF0000          @ 0224F4C4

@ ======================================================================
@ sub_0224F4C8  [arm]  addr=0x0224F4C8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C3A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F4C8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0224F4C8 f8402de9
    sub      sp, sp, #8               @ 0224F4CC 08d04de2
    ldr      r0, [pc, #0x258]         @ 0224F4D0 58029fe5 | ptr 0x02260498
    mov      r7, #0x1d                @ 0224F4D4 1d70a0e3
    bl       sub_0225C3A0             @ 0224F4D8 b03300eb
    cmp      r0, #0                   @ 0224F4DC 000050e3
    addeq    sp, sp, #8               @ 0224F4E0 08d08d02
    moveq    r0, #0xe                 @ 0224F4E4 0e00a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0224F4E8 f880bd08
    ldr      r0, [pc, #0x240]         @ 0224F4EC 40029fe5
    mov      r1, r7                   @ 0224F4F0 0710a0e1
    ldrh     r0, [r0, #4]             @ 0224F4F4 b400d0e1
    bl       #0x20012b8               @ 0224F4F8 6ec7f6eb
    ldr      r1, [pc, #0x234]         @ 0224F4FC 34129fe5 | ptr 0x02260038
    mov      r5, r0                   @ 0224F500 0050a0e1
    ldrh     r3, [r1, #0xa]           @ 0224F504 ba30d1e1
    ldrh     r2, [r1, #0xc]           @ 0224F508 bc20d1e1
    add      r4, sp, #0               @ 0224F50C 00408de2
    strh     r3, [sp]                 @ 0224F510 b030cde1
    strh     r2, [sp, #2]             @ 0224F514 b220cde1
    ldrh     r2, [r1, #0xe]           @ 0224F518 be20d1e1
    ldrh     r0, [r1, #0x10]          @ 0224F51C b001d1e1
    mov      r6, #0                   @ 0224F520 0060a0e3
    strh     r2, [sp, #4]             @ 0224F524 b420cde1
    strh     r0, [sp, #6]             @ 0224F528 b600cde1

@ ======================================================================
@ sub_0224F52C  [arm]  addr=0x0224F52C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C538, sub_0224F52C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F52C:
    .arm
    cmp      r5, #2                   @ 0224F52C 020055e3
    cmpne    r5, #6                   @ 0224F530 06005513
    beq      loc_0224F554             @ 0224F534 0600000a
    mov      r0, r4                   @ 0224F538 0400a0e1
    bl       sub_0225C538             @ 0224F53C fd3300eb
    cmp      r0, #0                   @ 0224F540 000050e3
    ldrne    r0, [pc, #0x1f0]         @ 0224F544 f0019f15 | ptr 0x0226005A
    addne    sp, sp, #8               @ 0224F548 08d08d12
    ldrbne   r0, [r0, r5]             @ 0224F54C 0500d017
    popne    {r3, r4, r5, r6, r7, pc} @ 0224F550 f880bd18
loc_0224F554:
    ldrh     r0, [sp, #2]             @ 0224F554 b200dde1
    add      r6, r6, #1               @ 0224F558 016086e2
    cmp      r6, #4                   @ 0224F55C 040056e3
    add      r0, r0, #0x1d            @ 0224F560 1d0080e2
    strh     r0, [sp, #2]             @ 0224F564 b200cde1
    add      r5, r5, #1               @ 0224F568 015085e2
    blt      sub_0224F52C             @ 0224F56C eeffffba
    ldr      r0, [pc, #0x1bc]         @ 0224F570 bc019fe5
    mov      r1, #0x1d                @ 0224F574 1d10a0e3
    ldrh     r0, [r0, #4]             @ 0224F578 b400d0e1
    bl       #0x20012b8               @ 0224F57C 4dc7f6eb
    mov      r2, #0                   @ 0224F580 0020a0e3

@ ======================================================================
@ sub_0224F584  [arm]  addr=0x0224F584 size=0xC4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C538, sub_0224F584
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F584:
    .arm
    cmp      r0, #2                   @ 0224F584 020050e3
    bne      loc_0224F624             @ 0224F588 2500001a
    ldr      r6, [pc, #0x1a4]         @ 0224F58C a4619fe5 | ptr 0x02260038
    mul      r5, r2, r7               @ 0224F590 920705e0
    ldrh     r1, [r6, #0x1c]          @ 0224F594 bc11d6e1
    ldrh     r0, [r6, #0x1a]          @ 0224F598 ba01d6e1
    add      r4, sp, #0               @ 0224F59C 00408de2
    strh     r1, [sp, #2]             @ 0224F5A0 b210cde1
    strh     r0, [sp]                 @ 0224F5A4 b000cde1
    lsl      r0, r5, #0x10            @ 0224F5A8 0508a0e1
    add      r1, r1, r0, lsr #16      @ 0224F5AC 201881e0
    ldrh     r3, [r6, #0x1e]          @ 0224F5B0 be31d6e1
    ldrh     r2, [r6, #0x20]          @ 0224F5B4 b022d6e1
    mov      r0, r4                   @ 0224F5B8 0400a0e1
    strh     r3, [sp, #4]             @ 0224F5BC b430cde1
    strh     r2, [sp, #6]             @ 0224F5C0 b620cde1
    strh     r1, [sp, #2]             @ 0224F5C4 b210cde1
    bl       sub_0225C538             @ 0224F5C8 da3300eb
    cmp      r0, #0                   @ 0224F5CC 000050e3
    addne    sp, sp, #8               @ 0224F5D0 08d08d12
    movne    r0, #2                   @ 0224F5D4 0200a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0224F5D8 f880bd18
    ldrh     r1, [r6, #0x14]          @ 0224F5DC b411d6e1
    ldrh     r2, [r6, #0x12]          @ 0224F5E0 b221d6e1
    lsl      r0, r5, #0x10            @ 0224F5E4 0508a0e1
    strh     r1, [sp, #2]             @ 0224F5E8 b210cde1
    strh     r2, [sp]                 @ 0224F5EC b020cde1
    add      r1, r1, r0, lsr #16      @ 0224F5F0 201881e0
    ldrh     r3, [r6, #0x16]          @ 0224F5F4 b631d6e1
    ldrh     r2, [r6, #0x18]          @ 0224F5F8 b821d6e1
    mov      r0, r4                   @ 0224F5FC 0400a0e1
    strh     r3, [sp, #4]             @ 0224F600 b430cde1
    strh     r2, [sp, #6]             @ 0224F604 b620cde1
    strh     r1, [sp, #2]             @ 0224F608 b210cde1
    bl       sub_0225C538             @ 0224F60C c93300eb
    cmp      r0, #0                   @ 0224F610 000050e3
    beq      loc_0224F634             @ 0224F614 0600000a
    add      sp, sp, #8               @ 0224F618 08d08de2
    mov      r0, #3                   @ 0224F61C 0300a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0224F620 f880bde8
loc_0224F624:
    add      r2, r2, #1               @ 0224F624 012082e2
    cmp      r2, #4                   @ 0224F628 040052e3
    add      r0, r0, #1               @ 0224F62C 010080e2
    blt      sub_0224F584             @ 0224F630 d3ffffba
loc_0224F634:
    ldr      r0, [pc, #0xf8]          @ 0224F634 f8009fe5
    mov      r1, #0x1d                @ 0224F638 1d10a0e3
    ldrh     r0, [r0, #4]             @ 0224F63C b400d0e1
    bl       #0x20012b8               @ 0224F640 1cc7f6eb
    mov      r2, #0                   @ 0224F644 0020a0e3

@ ======================================================================
@ sub_0224F648  [arm]  addr=0x0224F648 size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225C538, sub_0224F648
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F648:
    .arm
    cmp      r0, #6                   @ 0224F648 060050e3
    bne      loc_0224F6E8             @ 0224F64C 2500001a
    ldr      r6, [pc, #0xe0]          @ 0224F650 e0609fe5 | ptr 0x02260038
    mul      r5, r2, r7               @ 0224F654 920705e0
    ldrh     r1, [r6, #0x1c]          @ 0224F658 bc11d6e1
    ldrh     r0, [r6, #0x1a]          @ 0224F65C ba01d6e1
    add      r4, sp, #0               @ 0224F660 00408de2
    strh     r1, [sp, #2]             @ 0224F664 b210cde1
    strh     r0, [sp]                 @ 0224F668 b000cde1
    lsl      r0, r5, #0x10            @ 0224F66C 0508a0e1
    add      r1, r1, r0, lsr #16      @ 0224F670 201881e0
    ldrh     r3, [r6, #0x1e]          @ 0224F674 be31d6e1
    ldrh     r2, [r6, #0x20]          @ 0224F678 b022d6e1
    mov      r0, r4                   @ 0224F67C 0400a0e1
    strh     r3, [sp, #4]             @ 0224F680 b430cde1
    strh     r2, [sp, #6]             @ 0224F684 b620cde1
    strh     r1, [sp, #2]             @ 0224F688 b210cde1
    bl       sub_0225C538             @ 0224F68C a93300eb
    cmp      r0, #0                   @ 0224F690 000050e3
    addne    sp, sp, #8               @ 0224F694 08d08d12
    movne    r0, #7                   @ 0224F698 0700a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0224F69C f880bd18
    ldrh     r1, [r6, #0x14]          @ 0224F6A0 b411d6e1
    ldrh     r2, [r6, #0x12]          @ 0224F6A4 b221d6e1
    lsl      r0, r5, #0x10            @ 0224F6A8 0508a0e1
    strh     r1, [sp, #2]             @ 0224F6AC b210cde1
    strh     r2, [sp]                 @ 0224F6B0 b020cde1
    add      r1, r1, r0, lsr #16      @ 0224F6B4 201881e0
    ldrh     r3, [r6, #0x16]          @ 0224F6B8 b631d6e1
    ldrh     r2, [r6, #0x18]          @ 0224F6BC b821d6e1
    mov      r0, r4                   @ 0224F6C0 0400a0e1
    strh     r3, [sp, #4]             @ 0224F6C4 b430cde1
    strh     r2, [sp, #6]             @ 0224F6C8 b620cde1
    strh     r1, [sp, #2]             @ 0224F6CC b210cde1
    bl       sub_0225C538             @ 0224F6D0 983300eb
    cmp      r0, #0                   @ 0224F6D4 000050e3
    beq      loc_0224F6F8             @ 0224F6D8 0600000a
    add      sp, sp, #8               @ 0224F6DC 08d08de2
    mov      r0, #8                   @ 0224F6E0 0800a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0224F6E4 f880bde8
loc_0224F6E8:
    add      r2, r2, #1               @ 0224F6E8 012082e2
    cmp      r2, #4                   @ 0224F6EC 040052e3
    add      r0, r0, #1               @ 0224F6F0 010080e2
    blt      sub_0224F648             @ 0224F6F4 d3ffffba
loc_0224F6F8:
    ldr      r4, [pc, #0x40]          @ 0224F6F8 40409fe5 | ptr 0x02260098
    mov      r5, #0                   @ 0224F6FC 0050a0e3

@ ======================================================================
@ sub_0224F700  [arm]  addr=0x0224F700 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C3A0, sub_0224F700
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F700:
    .arm
    add      r0, r4, r5, lsl #3       @ 0224F700 850184e0
    bl       sub_0225C3A0             @ 0224F704 253300eb
    cmp      r0, #0                   @ 0224F708 000050e3
    addne    sp, sp, #8               @ 0224F70C 08d08d12
    addne    r0, r5, #0xb             @ 0224F710 0b008512
    popne    {r3, r4, r5, r6, r7, pc} @ 0224F714 f880bd18
    add      r5, r5, #1               @ 0224F718 015085e2
    cmp      r5, #3                   @ 0224F71C 030055e3
    blt      sub_0224F700             @ 0224F720 f6ffffba
    mov      r0, #0xe                 @ 0224F724 0e00a0e3
    add      sp, sp, #8               @ 0224F728 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0224F72C f880bde8
    .word    0x02260498          @ 0224F730
    .word    0x02263FEC          @ 0224F734
    .word    0x02260038          @ 0224F738
    .word    0x0226005A          @ 0224F73C
    .word    0x02260098          @ 0224F740

@ ======================================================================
@ sub_0224F744  [arm]  addr=0x0224F744 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0224F744:
    .arm
    push     {r4, lr}                 @ 0224F744 10402de9
    ldr      r1, [pc, #0x34]          @ 0224F748 34109fe5
    mov      r4, r0                   @ 0224F74C 0040a0e1
    ldrh     r0, [r1, #4]             @ 0224F750 b400d1e1
    mov      r1, #0x1d                @ 0224F754 1d10a0e3
    bl       #0x20012b8               @ 0224F758 d6c6f6eb
    mov      r1, #0                   @ 0224F75C 0010a0e3

@ ======================================================================
@ sub_0224F760  [arm]  addr=0x0224F760 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F760
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F760:
    .arm
    cmp      r0, r4                   @ 0224F760 040050e1
    moveq    r0, r1                   @ 0224F764 0100a001
    popeq    {r4, pc}                 @ 0224F768 1080bd08
    add      r1, r1, #1               @ 0224F76C 011081e2
    cmp      r1, #4                   @ 0224F770 040051e3
    add      r0, r0, #1               @ 0224F774 010080e2
    blt      sub_0224F760             @ 0224F778 f8ffffba
    mvn      r0, #0                   @ 0224F77C 0000e0e3
    pop      {r4, pc}                 @ 0224F780 1080bde8
    .word    0x02263FEC          @ 0224F784

@ ======================================================================
@ sub_0224F788  [arm]  addr=0x0224F788 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F788:
    .arm
    push     {r4, lr}                 @ 0224F788 10402de9
    ldr      r1, [pc, #0x14]          @ 0224F78C 14109fe5
    mov      r4, r0                   @ 0224F790 0040a0e1
    ldrh     r0, [r1, #4]             @ 0224F794 b400d1e1
    mov      r1, #0x1d                @ 0224F798 1d10a0e3
    bl       #0x20012b8               @ 0224F79C c5c6f6eb
    add      r0, r0, r4               @ 0224F7A0 040080e0
    pop      {r4, pc}                 @ 0224F7A4 1080bde8
    .word    0x02263FEC          @ 0224F7A8

@ ======================================================================
@ sub_0224F7AC  [arm]  addr=0x0224F7AC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254404, sub_02242FF8, sub_0224EC28, sub_0224F814
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224F7AC:
    .arm
    push     {r4, r5, r6, lr}         @ 0224F7AC 70402de9
    mov      r4, r0                   @ 0224F7B0 0040a0e1
    bl       sub_02254404             @ 0224F7B4 121300eb
    bl       sub_02242FF8             @ 0224F7B8 0eceffeb
    ldr      r0, [pc, #0xa4]          @ 0224F7BC a4009fe5
    ldr      r5, [pc, #0xa0]          @ 0224F7C0 a0509fe5
    ldrh     r1, [r0, #4]             @ 0224F7C4 b410d0e1
    cmp      r1, #6                   @ 0224F7C8 060051e3
    subhi    r1, r1, #6               @ 0224F7CC 06104182
    movls    r1, #0                   @ 0224F7D0 0010a093
    strh     r1, [r0, #4]             @ 0224F7D4 b410c0e1
    ldrh     r0, [r5, #4]             @ 0224F7D8 b400d5e1
    mov      r1, #0x1d                @ 0224F7DC 1d10a0e3
    bl       #0x20012f4               @ 0224F7E0 c3c6f6eb
    mov      r6, r0                   @ 0224F7E4 0060a0e1
    cmp      r6, #0x17                @ 0224F7E8 170056e3
    bne      loc_0224F7F8             @ 0224F7EC 0100001a
    bl       sub_0224EC28             @ 0224F7F0 0cfdffeb
    pop      {r4, r5, r6, pc}         @ 0224F7F4 7080bde8
loc_0224F7F8:
    ble      sub_0224F814             @ 0224F7F8 050000da
    ldrh     r1, [r5, #4]             @ 0224F7FC b410d5e1
    rsb      r0, r6, #0x1d            @ 0224F800 1d0066e2
    lsl      r0, r0, #0x10            @ 0224F804 0008a0e1
    add      r0, r1, r0, lsr #16      @ 0224F808 200881e0
    strh     r0, [r5, #4]             @ 0224F80C b400c5e1
    mov      r6, #0                   @ 0224F810 0060a0e3

@ ======================================================================
@ sub_0224F814  [arm]  addr=0x0224F814 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224F318, thunk_022543E0, sub_022543EC, sub_0224FA64, sub_0225D158
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F814:
    .arm
    bl       sub_0224F318             @ 0224F814 bffeffeb
    cmp      r6, #0                   @ 0224F818 000056e3
    popne    {r4, r5, r6, pc}         @ 0224F81C 7080bd18
    ldr      r5, [pc, #0x40]          @ 0224F820 40509fe5
    mov      r0, #0x37                @ 0224F824 3700a0e3
    ldrh     r1, [r5, #4]             @ 0224F828 b410d5e1
    ldr      r2, [pc, #0x38]          @ 0224F82C 38209fe5
    mul      r3, r1, r0               @ 0224F830 910003e0
    smull    r1, r0, r2, r3           @ 0224F834 9213c0e0
    add      r0, r3, r0               @ 0224F838 000083e0
    lsr      r1, r3, #0x1f            @ 0224F83C a31fa0e1
    add      r0, r1, r0, asr #7       @ 0224F840 c00381e0
    bl       thunk_022543E0           @ 0224F844 e51200eb
    bl       sub_022543EC             @ 0224F848 e71200eb
    bl       sub_0224FA64             @ 0224F84C 840000eb
    ldr      r2, [r5, #8]             @ 0224F850 082095e5
    mov      r0, #0                   @ 0224F854 0000a0e3
    mov      r1, r4                   @ 0224F858 0410a0e1
    str      r0, [r2, #0x38]          @ 0224F85C 380082e5
    bl       sub_0225D158             @ 0224F860 3c3600eb
    pop      {r4, r5, r6, pc}         @ 0224F864 7080bde8
    .word    0x02263FEC          @ 0224F868
    .word    0xE1FC780F          @ 0224F86C

@ ======================================================================
@ sub_0224F870  [arm]  addr=0x0224F870 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254404, sub_02242FF8, sub_0224F8AC, sub_0224F318
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224F870:
    .arm
    push     {r3, r4, r5, lr}         @ 0224F870 38402de9
    mov      r4, r0                   @ 0224F874 0040a0e1
    bl       sub_02254404             @ 0224F878 e11200eb
    bl       sub_02242FF8             @ 0224F87C ddcdffeb
    ldr      r5, [pc, #0x7c]          @ 0224F880 7c509fe5
    mov      r1, #0x1d                @ 0224F884 1d10a0e3
    ldrh     r0, [r5, #4]             @ 0224F888 b400d5e1
    add      r0, r0, #6               @ 0224F88C 060080e2
    strh     r0, [r5, #4]             @ 0224F890 b400c5e1
    ldrh     r0, [r5, #4]             @ 0224F894 b400d5e1
    bl       #0x20012f4               @ 0224F898 95c6f6eb
    cmp      r0, #6                   @ 0224F89C 060050e3
    blt      sub_0224F8AC             @ 0224F8A0 010000ba
    bl       sub_0224F318             @ 0224F8A4 9bfeffeb
    pop      {r3, r4, r5, pc}         @ 0224F8A8 3880bde8

@ ======================================================================
@ sub_0224F8AC  [arm]  addr=0x0224F8AC size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0224EC28, thunk_022543E0, sub_022543EC, sub_0224FA64, sub_0225D158
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F8AC:
    .arm
    ldrh     r1, [r5, #4]             @ 0224F8AC b410d5e1
    lsl      r0, r0, #0x10            @ 0224F8B0 0008a0e1
    sub      r0, r1, r0, lsr #16      @ 0224F8B4 200841e0
    strh     r0, [r5, #4]             @ 0224F8B8 b400c5e1
    bl       sub_0224EC28             @ 0224F8BC d9fcffeb
    ldrh     r1, [r5, #4]             @ 0224F8C0 b410d5e1
    mov      r0, #0x37                @ 0224F8C4 3700a0e3
    ldr      r2, [pc, #0x38]          @ 0224F8C8 38209fe5
    mul      r3, r1, r0               @ 0224F8CC 910003e0
    smull    r1, r0, r2, r3           @ 0224F8D0 9213c0e0
    add      r0, r3, r0               @ 0224F8D4 000083e0
    lsr      r1, r3, #0x1f            @ 0224F8D8 a31fa0e1
    add      r0, r1, r0, asr #7       @ 0224F8DC c00381e0
    bl       thunk_022543E0           @ 0224F8E0 be1200eb
    bl       sub_022543EC             @ 0224F8E4 c01200eb
    bl       sub_0224FA64             @ 0224F8E8 5d0000eb
    ldr      r1, [r5, #8]             @ 0224F8EC 081095e5
    mov      r0, #0                   @ 0224F8F0 0000a0e3
    str      r0, [r1, #0x38]          @ 0224F8F4 380081e5
    mov      r1, r4                   @ 0224F8F8 0410a0e1
    bl       sub_0225D158             @ 0224F8FC 153600eb
    pop      {r3, r4, r5, pc}         @ 0224F900 3880bde8
    .word    0x02263FEC          @ 0224F904
    .word    0xE1FC780F          @ 0224F908

@ ======================================================================
@ display_0224F90C  [arm]  addr=0x0224F90C size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
display_0224F90C:
    .arm
    push     {r4, r5, r6, lr}         @ 0224F90C 70402de9
    ldr      r4, [pc, #0x64]          @ 0224F910 64409fe5
    ldr      r0, [r4, #8]             @ 0224F914 080094e5
    ldrb     r0, [r0, #0x44]          @ 0224F918 4400d0e5
    cmp      r0, #0                   @ 0224F91C 000050e3
    popeq    {r4, r5, r6, pc}         @ 0224F920 7080bd08
    ldrh     r0, [r4, #4]             @ 0224F924 b400d4e1
    mov      r6, #0x1d                @ 0224F928 1d60a0e3
    mov      r1, r6                   @ 0224F92C 0610a0e1
    bl       #0x20012b8               @ 0224F930 60c6f6eb
    mov      r5, r0                   @ 0224F934 0050a0e1
    ldrh     r0, [r4, #4]             @ 0224F938 b400d4e1
    mov      r1, r6                   @ 0224F93C 0610a0e1
    bl       #0x20012f4               @ 0224F940 6bc6f6eb
    ldr      r2, [pc, #0x34]          @ 0224F944 34209fe5 | ptr 0x02260063
    ldr      r1, [pc, #0x34]          @ 0224F948 34109fe5
    sub      ip, r0, #0x33            @ 0224F94C 33c040e2
    ldrb     r0, [r2, r5]             @ 0224F950 0500d2e7
    ldr      r2, [pc, #0x2c]          @ 0224F954 2c209fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r3, r1, ip, lsl #16      @ 0224F958 0c3801e0
    add      r0, ip, r0               @ 0224F95C 00008ce0
    str      r3, [r2]                 @ 0224F960 003082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    and      r0, r1, r0, lsl #16      @ 0224F964 000801e0
    str      r0, [r2, #8]             @ 0224F968 080082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r4, #8]             @ 0224F96C 080094e5
    mov      r1, #0                   @ 0224F970 0010a0e3
    strb     r1, [r0, #0x44]          @ 0224F974 4410c0e5
    pop      {r4, r5, r6, pc}         @ 0224F978 7080bde8
    .word    0x02263FEC          @ 0224F97C
    .word    0x02260063          @ 0224F980
    .word    0x01FF0000          @ 0224F984
    .word    0x04000010          @ 0224F988 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ sub_0224F98C  [arm]  addr=0x0224F98C size=0x70  category=unknown
@   - Contains a loop
@   - Calls: sub_0224F9FC, sub_02242E6C
@   - Called from 4 known site(s)
@ ======================================================================
sub_0224F98C:
    .arm
    push     {r3, lr}                 @ 0224F98C 08402de9
    sub      sp, sp, #0x18            @ 0224F990 18d04de2
    ldr      ip, [pc, #0xb4]          @ 0224F994 b4c09fe5 | ptr 0x022600E4
    add      r3, sp, #8               @ 0224F998 08308de2
    mov      r2, #7                   @ 0224F99C 0720a0e3
loc_0224F9A0:
    ldrb     r0, [ip, #1]             @ 0224F9A0 0100dce5
    ldrb     r1, [ip], #2             @ 0224F9A4 0210dce4
    subs     r2, r2, #1               @ 0224F9A8 012052e2
    strb     r0, [r3, #1]             @ 0224F9AC 0100c3e5
    strb     r1, [r3], #2             @ 0224F9B0 0210c3e4
    bne      loc_0224F9A0             @ 0224F9B4 f9ffff1a
    ldr      r0, [pc, #0x94]          @ 0224F9B8 94009fe5
    add      r1, sp, #8               @ 0224F9BC 08108de2
    ldrb     r2, [r0]                 @ 0224F9C0 0020d0e5
    ldrb     lr, [r1, r2]             @ 0224F9C4 02e0d1e7
    cmp      lr, #3                   @ 0224F9C8 03005ee3
    blt      sub_0224F9FC             @ 0224F9CC 0a0000ba
    ldr      r1, [pc, #0x80]          @ 0224F9D0 80109fe5 | ptr 0x022600B0
    lsl      r3, lr, #3               @ 0224F9D4 8e31a0e1
    ldr      r2, [pc, #0x7c]          @ 0224F9D8 7c209fe5 | ptr 0x022600B4
    ldr      r0, [pc, #0x7c]          @ 0224F9DC 7c009fe5 | ptr 0x022600B2
    ldrh     r1, [r1, r3]             @ 0224F9E0 b31091e1
    ldrh     r2, [r2, r3]             @ 0224F9E4 b32092e1
    ldrh     r3, [r0, r3]             @ 0224F9E8 b33090e1
    mov      r0, #3                   @ 0224F9EC 0300a0e3
    bl       sub_02242E6C             @ 0224F9F0 1dcdffeb
    add      sp, sp, #0x18            @ 0224F9F4 18d08de2
    pop      {r3, pc}                 @ 0224F9F8 0880bde8

@ ======================================================================
@ sub_0224F9FC  [arm]  addr=0x0224F9FC size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02242E6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224F9FC:
    .arm
    ldr      r2, [pc, #0x54]          @ 0224F9FC 54209fe5 | ptr 0x022600B0
    ldrb     r1, [r0, #2]             @ 0224FA00 0210d0e5
    add      ip, r2, lr, lsl #3       @ 0224FA04 8ec182e0
    mov      r0, #0x1d                @ 0224FA08 1d00a0e3
    smulbb   r0, r1, r0               @ 0224FA0C 810060e1
    ldrh     r3, [ip, #2]             @ 0224FA10 b230dce1
    lsl      r0, r0, #0x10            @ 0224FA14 0008a0e1
    lsl      r1, lr, #3               @ 0224FA18 8e11a0e1
    ldrh     r1, [r2, r1]             @ 0224FA1C b11092e1
    ldrh     r2, [ip, #4]             @ 0224FA20 b420dce1
    add      r0, r3, r0, lsr #16      @ 0224FA24 200883e0
    strh     r0, [sp, #2]             @ 0224FA28 b200cde1
    ldrh     ip, [ip, #6]             @ 0224FA2C b6c0dce1
    ldrh     r3, [sp, #2]             @ 0224FA30 b230dde1
    mov      r0, #1                   @ 0224FA34 0100a0e3
    strh     r1, [sp]                 @ 0224FA38 b010cde1
    strh     r2, [sp, #4]             @ 0224FA3C b420cde1
    strh     ip, [sp, #6]             @ 0224FA40 b6c0cde1
    bl       sub_02242E6C             @ 0224FA44 08cdffeb
    add      sp, sp, #0x18            @ 0224FA48 18d08de2
    pop      {r3, pc}                 @ 0224FA4C 0880bde8
    .word    0x022600E4          @ 0224FA50
    .word    0x02263FEC          @ 0224FA54
    .word    0x022600B0          @ 0224FA58
    .word    0x022600B4          @ 0224FA5C
    .word    0x022600B2          @ 0224FA60

@ ======================================================================
@ sub_0224FA64  [arm]  addr=0x0224FA64 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F98C, sub_02254E38
@   - Called from 3 known site(s)
@ ======================================================================
sub_0224FA64:
    .arm
    push     {r3, r4, r5, lr}         @ 0224FA64 38402de9
    ldr      r4, [pc, #0x90]          @ 0224FA68 90409fe5
    ldrb     r0, [r4]                 @ 0224FA6C 0000d4e5
    add      r0, r0, #0xf5            @ 0224FA70 f50080e2
    and      r0, r0, #0xff            @ 0224FA74 ff0000e2
    cmp      r0, #2                   @ 0224FA78 020050e3
    bhi      loc_0224FA88             @ 0224FA7C 0100008a
    bl       sub_0224F98C             @ 0224FA80 c1ffffeb
    pop      {r3, r4, r5, pc}         @ 0224FA84 3880bde8
loc_0224FA88:
    bl       sub_02254E38             @ 0224FA88 ea1400eb
    mov      r5, r0                   @ 0224FA8C 0050a0e1
    ldrh     r0, [r4, #4]             @ 0224FA90 b400d4e1
    mov      r1, #0x1d                @ 0224FA94 1d10a0e3
    bl       #0x20012b8               @ 0224FA98 06c6f6eb
    ldrb     r1, [r4, #2]             @ 0224FA9C 0210d4e5
    add      r1, r1, r0               @ 0224FAA0 001081e0
    cmp      r1, #2                   @ 0224FAA4 020051e3
    beq      loc_0224FAB8             @ 0224FAA8 0200000a
    cmp      r1, #6                   @ 0224FAAC 060051e3
    beq      loc_0224FAD0             @ 0224FAB0 0600000a
    b        loc_0224FAEC             @ 0224FAB4 0c0000ea
loc_0224FAB8:
    ldrb     r0, [r5, #0xf5]          @ 0224FAB8 f500d5e5
    cmp      r0, #0                   @ 0224FABC 000050e3
    movne    r0, #2                   @ 0224FAC0 0200a013
    strbne   r0, [r4]                 @ 0224FAC4 0000c415
    moveq    r0, #3                   @ 0224FAC8 0300a003
    b        loc_0224FAE4             @ 0224FACC 040000ea
loc_0224FAD0:
    ldrb     r0, [r5, #0xf6]          @ 0224FAD0 f600d5e5
    cmp      r0, #0                   @ 0224FAD4 000050e3
    movne    r0, #7                   @ 0224FAD8 0700a013
    strbne   r0, [r4]                 @ 0224FADC 0000c415
    moveq    r0, #8                   @ 0224FAE0 0800a003
loc_0224FAE4:
    strbeq   r0, [r4]                 @ 0224FAE4 0000c405
    b        loc_0224FAF8             @ 0224FAE8 020000ea
loc_0224FAEC:
    ldr      r0, [pc, #0x10]          @ 0224FAEC 10009fe5 | ptr 0x0226005A
    ldrb     r0, [r0, r1]             @ 0224FAF0 0100d0e7
    strb     r0, [r4]                 @ 0224FAF4 0000c4e5
loc_0224FAF8:
    bl       sub_0224F98C             @ 0224FAF8 a3ffffeb
    pop      {r3, r4, r5, pc}         @ 0224FAFC 3880bde8
    .word    0x02263FEC          @ 0224FB00
    .word    0x0226005A          @ 0224FB04

@ ======================================================================
@ sub_0224FB08  [arm]  addr=0x0224FB08 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224F744, sub_0224F98C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FB08:
    .arm
    push     {r4, lr}                 @ 0224FB08 10402de9
    ldr      r4, [pc, #0x18]          @ 0224FB0C 18409fe5
    ldr      r1, [pc, #0x18]          @ 0224FB10 18109fe5 | ptr 0x0226006C
    strb     r0, [r4]                 @ 0224FB14 0000c4e5
    ldrb     r0, [r1, r0]             @ 0224FB18 0000d1e7
    bl       sub_0224F744             @ 0224FB1C 08ffffeb
    strb     r0, [r4, #2]             @ 0224FB20 0200c4e5
    bl       sub_0224F98C             @ 0224FB24 98ffffeb
    pop      {r4, pc}                 @ 0224FB28 1080bde8
    .word    0x02263FEC          @ 0224FB2C
    .word    0x0226006C          @ 0224FB30

@ ======================================================================
@ sub_0224FB34  [arm]  addr=0x0224FB34 size=0x264  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_022559E0, sub_0225D0B4, sub_0224FD98, sub_0224F98C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224FB34:
    .arm
    push     {r4, r5, r6, lr}         @ 0224FB34 70402de9
    mov      r5, r0                   @ 0224FB38 0050a0e1
    bl       sub_02254E38             @ 0224FB3C bd1400eb
    ldr      r6, [pc, #0x270]         @ 0224FB40 70629fe5
    mov      r4, #0                   @ 0224FB44 0040a0e3
    ldrb     r1, [r6]                 @ 0224FB48 0010d6e5
    cmp      r1, #8                   @ 0224FB4C 080051e3
    ldrbeq   r0, [r0, #0xf5]          @ 0224FB50 f500d005
    cmpeq    r0, #0                   @ 0224FB54 00005003
    bne      loc_0224FB68             @ 0224FB58 0200001a
    cmp      r5, #0                   @ 0224FB5C 000055e3
    cmpne    r5, #2                   @ 0224FB60 02005513
    popeq    {r4, r5, r6, pc}         @ 0224FB64 7080bd08
loc_0224FB68:
    cmp      r1, #0                   @ 0224FB68 000051e3
    bgt      loc_0224FB78             @ 0224FB6C 010000ca
    beq      loc_0224FB98             @ 0224FB70 0800000a
    b        loc_0224FCC4             @ 0224FB74 520000ea
loc_0224FB78:
    sub      r0, r1, #0xa             @ 0224FB78 0a0041e2
    cmp      r0, #3                   @ 0224FB7C 030050e3
    addls    pc, pc, r0, lsl #2       @ 0224FB80 00f18f90
    b        loc_0224FCC4             @ 0224FB84 4e0000ea
    .word    0xEA00000B          @ 0224FB88
    .word    0xEA000015          @ 0224FB8C
    .word    0xEA00002B          @ 0224FB90
    .word    0xEA00002A          @ 0224FB94
loc_0224FB98:
    cmp      r5, #1                   @ 0224FB98 010055e3
    moveq    r0, #0xb                 @ 0224FB9C 0b00a003
    strbeq   r0, [r6]                 @ 0224FBA0 0000c605
    beq      sub_0224FD98             @ 0224FBA4 7b00000a
    cmp      r5, #3                   @ 0224FBA8 030055e3
    ldrbeq   r0, [r6, #2]             @ 0224FBAC 0200d605
    addeq    r0, r0, #1               @ 0224FBB0 01008002
    strbeq   r0, [r6, #2]             @ 0224FBB4 0200c605
    b        loc_0224FBE0             @ 0224FBB8 080000ea
    .word    0xE3550001          @ 0224FBBC
    .word    0x05D60002          @ 0224FBC0
    .word    0x02400001          @ 0224FBC4
    .word    0x05C60002          @ 0224FBC8
    .word    0x0A000071          @ 0224FBCC
    .word    0xE3550003          @ 0224FBD0
    .word    0x05960008          @ 0224FBD4
    .word    0x05D00042          @ 0224FBD8
    .word    0x05C60000          @ 0224FBDC
loc_0224FBE0:
    movne    r4, #2                   @ 0224FBE0 0240a013
    b        sub_0224FD98             @ 0224FBE4 6b0000ea
    .word    0xE3550001          @ 0224FBE8
    .word    0x1A000009          @ 0224FBEC
    .word    0xE5960008          @ 0224FBF0
    .word    0xE5D00047          @ 0224FBF4
    .word    0xE3500000          @ 0224FBF8
    .word    0x18BD8070          @ 0224FBFC
    .word    0xE3A00009          @ 0224FC00
    .word    0xEB001775          @ 0224FC04
    .word    0xE5960008          @ 0224FC08
    .word    0xE3A01001          @ 0224FC0C
    .word    0xE5C01047          @ 0224FC10
    .word    0xE8BD8070          @ 0224FC14
    .word    0xE3550003          @ 0224FC18
    .word    0x13A04002          @ 0224FC1C
    .word    0x1A00005C          @ 0224FC20
    .word    0xE3A05000          @ 0224FC24
    .word    0xE5C65000          @ 0224FC28
    .word    0xE5C65002          @ 0224FC2C
    .word    0xE1C650B4          @ 0224FC30
    .word    0xEBFFFBFB          @ 0224FC34
    .word    0xE1A00005          @ 0224FC38
    .word    0xEB0011E7          @ 0224FC3C
    .word    0xEA000054          @ 0224FC40
    .word    0xE5960008          @ 0224FC44
    .word    0xE3550001          @ 0224FC48
    .word    0xE5C01042          @ 0224FC4C
    .word    0x1A000009          @ 0224FC50
    .word    0xE3A0000A          @ 0224FC54
    .word    0xE5C60000          @ 0224FC58
    .word    0xE3A00003          @ 0224FC5C
    .word    0xE5C60002          @ 0224FC60
    .word    0xE3A00091          @ 0224FC64
    .word    0xE1C600B4          @ 0224FC68
    .word    0xEBFFFBED          @ 0224FC6C
    .word    0xE3A00037          @ 0224FC70
    .word    0xEB0011D9          @ 0224FC74
    .word    0xEA000046          @ 0224FC78
    .word    0xE3550003          @ 0224FC7C
    .word    0x1A000009          @ 0224FC80
    .word    0xE5960008          @ 0224FC84
    .word    0xE5D00047          @ 0224FC88
    .word    0xE3500000          @ 0224FC8C
    .word    0x18BD8070          @ 0224FC90
    .word    0xE3A00009          @ 0224FC94
    .word    0xEB001750          @ 0224FC98
    .word    0xE5960008          @ 0224FC9C
    .word    0xE3A01001          @ 0224FCA0
    .word    0xE5C01047          @ 0224FCA4
    .word    0xE8BD8070          @ 0224FCA8
    .word    0xE351000C          @ 0224FCAC
    .word    0x03A0000D          @ 0224FCB0
    .word    0x05C60000          @ 0224FCB4
    .word    0x13A0000C          @ 0224FCB8
    .word    0x15C60000          @ 0224FCBC
    .word    0xEA000034          @ 0224FCC0
loc_0224FCC4:
    cmp      r5, #1                   @ 0224FCC4 010055e3
    bne      loc_0224FD08             @ 0224FCC8 0e00001a
    ldrb     r0, [r6, #2]             @ 0224FCCC 0200d6e5
    cmp      r0, #0                   @ 0224FCD0 000050e3
    subne    r0, r0, #1               @ 0224FCD4 01004012
    strbne   r0, [r6, #2]             @ 0224FCD8 0200c615
    bne      sub_0224FD98             @ 0224FCDC 2d00001a
    mov      r0, #0x13                @ 0224FCE0 1300a0e3
    bl       sub_022559E0             @ 0224FCE4 3d1700eb
    mov      r0, #0                   @ 0224FCE8 0000a0e3
    ldr      r1, [pc, #0xc8]          @ 0224FCEC c8109fe5 | func pointer
    mov      r2, r0                   @ 0224FCF0 0020a0e1
    mov      r3, #0x78                @ 0224FCF4 7830a0e3
    bl       sub_0225D0B4             @ 0224FCF8 ed3400eb
    ldr      r1, [r6, #8]             @ 0224FCFC 081096e5
    str      r0, [r1, #0x38]          @ 0224FD00 380081e5
    pop      {r4, r5, r6, pc}         @ 0224FD04 7080bde8
loc_0224FD08:
    cmp      r5, #3                   @ 0224FD08 030055e3
    bne      loc_0224FD4C             @ 0224FD0C 0e00001a
    ldrb     r0, [r6, #2]             @ 0224FD10 0200d6e5
    cmp      r0, #3                   @ 0224FD14 030050e3
    addlo    r0, r0, #1               @ 0224FD18 01008032
    strblo   r0, [r6, #2]             @ 0224FD1C 0200c635
    blo      sub_0224FD98             @ 0224FD20 1c00003a
    mov      r0, #0x13                @ 0224FD24 1300a0e3
    bl       sub_022559E0             @ 0224FD28 2c1700eb
    mov      r0, #0                   @ 0224FD2C 0000a0e3
    ldr      r1, [pc, #0x88]          @ 0224FD30 88109fe5 | func pointer
    mov      r2, r0                   @ 0224FD34 0020a0e1
    mov      r3, #0x78                @ 0224FD38 7830a0e3
    bl       sub_0225D0B4             @ 0224FD3C dc3400eb
    ldr      r1, [r6, #8]             @ 0224FD40 081096e5
    str      r0, [r1, #0x38]          @ 0224FD44 380081e5
    pop      {r4, r5, r6, pc}         @ 0224FD48 7080bde8
loc_0224FD4C:
    cmp      r1, #2                   @ 0224FD4C 020051e3
    moveq    r0, #3                   @ 0224FD50 0300a003
    mov      r4, #2                   @ 0224FD54 0240a0e3
    strbeq   r0, [r6]                 @ 0224FD58 0000c605
    beq      loc_0224FD8C             @ 0224FD5C 0a00000a
    cmp      r1, #3                   @ 0224FD60 030051e3
    strbeq   r4, [r6]                 @ 0224FD64 0040c605
    beq      loc_0224FD8C             @ 0224FD68 0700000a
    cmp      r1, #7                   @ 0224FD6C 070051e3
    moveq    r0, #8                   @ 0224FD70 0800a003
    strbeq   r0, [r6]                 @ 0224FD74 0000c605
    beq      loc_0224FD8C             @ 0224FD78 0300000a
    cmp      r1, #8                   @ 0224FD7C 080051e3
    bne      sub_0224FD98             @ 0224FD80 0400001a
    mov      r0, #7                   @ 0224FD84 0700a0e3
    strb     r0, [r6]                 @ 0224FD88 0000c6e5
loc_0224FD8C:
    mov      r0, #8                   @ 0224FD8C 0800a0e3
    bl       sub_022559E0             @ 0224FD90 121700eb
    bl       sub_0224F98C             @ 0224FD94 fcfeffeb

@ ======================================================================
@ sub_0224FD98  [arm]  addr=0x0224FD98 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022559E0, sub_0224FA64
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FD98:
    .arm
    cmp      r4, #2                   @ 0224FD98 020054e3
    popeq    {r4, r5, r6, pc}         @ 0224FD9C 7080bd08
    mov      r0, #8                   @ 0224FDA0 0800a0e3
    bl       sub_022559E0             @ 0224FDA4 0d1700eb
    cmp      r4, #0                   @ 0224FDA8 000054e3
    popne    {r4, r5, r6, pc}         @ 0224FDAC 7080bd18
    bl       sub_0224FA64             @ 0224FDB0 2bffffeb
    pop      {r4, r5, r6, pc}         @ 0224FDB4 7080bde8
    .word    0x02263FEC          @ 0224FDB8
    .word    0x0224F7AC          @ 0224FDBC | func pointer -> sub_0224F7AC
    .word    0x0224F870          @ 0224FDC0 | func pointer -> sub_0224F870

@ ======================================================================
@ sub_0224FDC4  [arm]  addr=0x0224FDC4 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FDC4:
    .arm
    ldr      r0, [pc, #0x20]          @ 0224FDC4 20009fe5
    ldr      r1, [pc, #0x20]          @ 0224FDC8 20109fe5 | ptr 0x02260038
    ldrb     r2, [r0]                 @ 0224FDCC 0020d0e5
    ldr      r0, [r0, #8]             @ 0224FDD0 080090e5
    ldr      ip, [pc, #0x18]          @ 0224FDD4 18c09fe5 | func pointer
    sub      r2, r2, #0xb             @ 0224FDD8 0b2042e2
    ldrb     r1, [r1, r2]             @ 0224FDDC 0210d1e7
    ldr      r0, [r0, #0x10]          @ 0224FDE0 100090e5
    mov      r2, r1                   @ 0224FDE4 0120a0e1
    bx       ip                       @ 0224FDE8 1cff2fe1
    .word    0x02263FEC          @ 0224FDEC
    .word    0x02260038          @ 0224FDF0
    .word    0x022541E4          @ 0224FDF4 | func pointer -> sub_022541E4

@ ======================================================================
@ sub_0224FDF8  [arm]  addr=0x0224FDF8 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224FDF8:
    .arm
    push     {r3, r4, r5, lr}         @ 0224FDF8 38402de9
    ldr      r5, [pc, #0x44]          @ 0224FDFC 44509fe5
    mov      r4, #0                   @ 0224FE00 0040a0e3

@ ======================================================================
@ sub_0224FE04  [arm]  addr=0x0224FE04 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224EC28, sub_0224FE04
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FE04:
    .arm
    ldr      r0, [r5, #8]             @ 0224FE04 080095e5
    add      r1, r0, r4               @ 0224FE08 041080e0
    ldrb     r0, [r1, #4]             @ 0224FE0C 0400d1e5
    cmp      r0, #0                   @ 0224FE10 000050e3
    beq      loc_0224FE38             @ 0224FE14 0700000a
    sub      r0, r0, #1               @ 0224FE18 010040e2
    strb     r0, [r1, #4]             @ 0224FE1C 0400c1e5
    ldr      r0, [r5, #8]             @ 0224FE20 080095e5
    add      r0, r0, r4               @ 0224FE24 040080e0
    ldrb     r0, [r0, #4]             @ 0224FE28 0400d0e5
    cmp      r0, #0                   @ 0224FE2C 000050e3
    bne      loc_0224FE38             @ 0224FE30 0000001a
    bl       sub_0224EC28             @ 0224FE34 7bfbffeb
loc_0224FE38:
    add      r4, r4, #1               @ 0224FE38 014084e2
    cmp      r4, #4                   @ 0224FE3C 040054e3
    blt      sub_0224FE04             @ 0224FE40 efffffba
    pop      {r3, r4, r5, pc}         @ 0224FE44 3880bde8
    .word    0x02263FEC          @ 0224FE48

@ ======================================================================
@ sub_0224FE4C  [arm]  addr=0x0224FE4C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224FE4C:
    .arm
    push     {r3, r4, lr}             @ 0224FE4C 18402de9
    sub      sp, sp, #4               @ 0224FE50 04d04de2
    ldr      r1, [pc, #0x90]          @ 0224FE54 90109fe5 | ptr 0x022600E0
    ldr      r0, [pc, #0x90]          @ 0224FE58 90009fe5
    ldrb     ip, [r1]                 @ 0224FE5C 00c0d1e5
    ldrb     r3, [r1, #1]             @ 0224FE60 0130d1e5
    ldrb     r2, [r1, #2]             @ 0224FE64 0220d1e5
    ldrb     r1, [r1, #3]             @ 0224FE68 0310d1e5
    strb     r3, [sp, #1]             @ 0224FE6C 0130cde5
    ldrb     r4, [r0]                 @ 0224FE70 0040d0e5
    add      lr, sp, #0               @ 0224FE74 00e08de2
    strb     ip, [sp]                 @ 0224FE78 00c0cde5
    strb     r2, [sp, #2]             @ 0224FE7C 0220cde5
    strb     r1, [sp, #3]             @ 0224FE80 0310cde5
    mov      r3, #0                   @ 0224FE84 0030a0e3

@ ======================================================================
@ sub_0224FE88  [arm]  addr=0x0224FE88 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0224FE88
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FE88:
    .arm
    ldrb     r0, [lr, r3]             @ 0224FE88 0300dee7
    cmp      r4, r0                   @ 0224FE8C 000054e1
    bne      loc_0224FED8             @ 0224FE90 1000001a
    ldr      r0, [pc, #0x54]          @ 0224FE94 54009fe5
    mov      r2, #0x14                @ 0224FE98 1420a0e3
    ldr      r1, [r0, #8]             @ 0224FE9C 081090e5
    tst      r3, #1                   @ 0224FEA0 010013e3
    add      r1, r1, r3               @ 0224FEA4 031081e0
    strb     r2, [r1, #4]             @ 0224FEA8 0420c1e5
    ldr      r1, [r0, #8]             @ 0224FEAC 081090e5
    subne    r0, r3, #1               @ 0224FEB0 01004312
    addne    r0, r1, r0               @ 0224FEB4 00008110
    movne    r1, #0                   @ 0224FEB8 0010a013
    strbne   r1, [r0, #4]             @ 0224FEBC 0410c015
    addeq    r0, r3, #1               @ 0224FEC0 01008302
    addeq    r0, r1, r0               @ 0224FEC4 00008100
    moveq    r1, #0                   @ 0224FEC8 0010a003
    strbeq   r1, [r0, #4]             @ 0224FECC 0410c005
    add      sp, sp, #4               @ 0224FED0 04d08de2
    pop      {r3, r4, pc}             @ 0224FED4 1880bde8
loc_0224FED8:
    add      r3, r3, #1               @ 0224FED8 013083e2
    cmp      r3, #4                   @ 0224FEDC 040053e3
    blt      sub_0224FE88             @ 0224FEE0 e8ffffba
    add      sp, sp, #4               @ 0224FEE4 04d08de2
    pop      {r3, r4, pc}             @ 0224FEE8 1880bde8
    .word    0x022600E0          @ 0224FEEC
    .word    0x02263FEC          @ 0224FEF0

@ ======================================================================
@ sub_0224FEF4  [arm]  addr=0x0224FEF4 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38
@   - Called from 1 known site(s)
@ ======================================================================
sub_0224FEF4:
    .arm
    push     {r4, lr}                 @ 0224FEF4 10402de9
    bl       sub_02254E38             @ 0224FEF8 ce1300eb
    mov      r4, r0                   @ 0224FEFC 0040a0e1
    ldrb     r0, [r4, #0x40]          @ 0224FF00 4000d4e5
    cmp      r0, #0                   @ 0224FF04 000050e3
    moveq    r0, #0                   @ 0224FF08 0000a003
    popeq    {r4, pc}                 @ 0224FF0C 1080bd08
    ldrb     r0, [r4, #0xf6]          @ 0224FF10 f600d4e5
    cmp      r0, #0                   @ 0224FF14 000050e3
    bne      loc_0224FF40             @ 0224FF18 0800001a
    add      r0, r4, #0xc8            @ 0224FF1C c80084e2
    bl       sub_0205FB14             @ 0224FF20 fb3ef8eb
    cmp      r0, #0                   @ 0224FF24 000050e3
    bne      loc_0224FF40             @ 0224FF28 0400001a
    add      r0, r4, #0xcc            @ 0224FF2C cc0084e2
    bl       sub_0205FB14             @ 0224FF30 f73ef8eb
    cmp      r0, #0                   @ 0224FF34 000050e3
    moveq    r0, #0                   @ 0224FF38 0000a003
    popeq    {r4, pc}                 @ 0224FF3C 1080bd08
loc_0224FF40:
    ldrb     r0, [r4, #0xf5]          @ 0224FF40 f500d4e5
    cmp      r0, #0                   @ 0224FF44 000050e3
    bne      loc_0224FF8C             @ 0224FF48 0f00001a
    add      r0, r4, #0xc0            @ 0224FF4C c00084e2
    bl       sub_0205FB14             @ 0224FF50 ef3ef8eb
    cmp      r0, #0                   @ 0224FF54 000050e3
    moveq    r0, #0                   @ 0224FF58 0000a003
    popeq    {r4, pc}                 @ 0224FF5C 1080bd08
    add      r0, r4, #0xc4            @ 0224FF60 c40084e2
    bl       sub_0205FB14             @ 0224FF64 ea3ef8eb
    cmp      r0, #0                   @ 0224FF68 000050e3
    moveq    r0, #0                   @ 0224FF6C 0000a003
    popeq    {r4, pc}                 @ 0224FF70 1080bd08
    add      r0, r4, #0xc0            @ 0224FF74 c00084e2
    add      r1, r4, #0xf0            @ 0224FF78 f01084e2
    bl       sub_0205FAAC             @ 0224FF7C ca3ef8eb
    cmp      r0, #0                   @ 0224FF80 000050e3
    moveq    r0, #0                   @ 0224FF84 0000a003
    popeq    {r4, pc}                 @ 0224FF88 1080bd08
loc_0224FF8C:
    mov      r0, #1                   @ 0224FF8C 0100a0e3
    pop      {r4, pc}                 @ 0224FF90 1080bde8

@ ======================================================================
@ sub_0224FF94  [arm]  addr=0x0224FF94 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, sub_0225424C, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224FF94:
    .arm
    push     {r3, lr}                 @ 0224FF94 08402de9
    bl       sub_02256F9C             @ 0224FF98 ff1b00eb
    cmp      r0, #0                   @ 0224FF9C 000050e3
    popne    {r3, pc}                 @ 0224FFA0 0880bd18
    mov      r0, #6                   @ 0224FFA4 0600a0e3
    bl       sub_022559E0             @ 0224FFA8 8c1600eb
    bl       sub_02256F58             @ 0224FFAC e91b00eb
    ldr      r0, [pc, #0x14]          @ 0224FFB0 14009fe5
    ldr      r0, [r0, #8]             @ 0224FFB4 080090e5
    ldr      r0, [r0, #0xc]           @ 0224FFB8 0c0090e5
    bl       sub_0225424C             @ 0224FFBC a21000eb
    ldr      r0, [pc, #8]             @ 0224FFC0 08009fe5 | func pointer
    bl       thunk_02246874           @ 0224FFC4 2adaffeb
    pop      {r3, pc}                 @ 0224FFC8 0880bde8
    .word    0x02263FEC          @ 0224FFCC
    .word    0x0224FFD4          @ 0224FFD0 | func pointer -> sub_0224FFD4

@ ======================================================================
@ sub_0224FFD4  [arm]  addr=0x0224FFD4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0224FFD4:
    .arm
    push     {r3, lr}                 @ 0224FFD4 08402de9
    bl       sub_02256FB0             @ 0224FFD8 f41b00eb
    cmp      r0, #0                   @ 0224FFDC 000050e3
    popne    {r3, pc}                 @ 0224FFE0 0880bd18
    ldr      r0, [pc, #4]             @ 0224FFE4 04009fe5 | func pointer
    bl       thunk_02246874           @ 0224FFE8 21daffeb
    pop      {r3, pc}                 @ 0224FFEC 0880bde8
    .word    0x0224E1C8          @ 0224FFF0 | func pointer -> sub_0224E1C8

@ ======================================================================
@ thunk_0224FFF4  [arm]  addr=0x0224FFF4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0224FFF4:
    .arm
    ldr      r1, [pc, #4]             @ 0224FFF4 04109fe5
    strb     r0, [r1, #1]             @ 0224FFF8 0100c1e5
    bx       lr                       @ 0224FFFC 1eff2fe1
    .word    0x02263FEC          @ 02250000

@ ======================================================================
@ display_02250004  [arm]  addr=0x02250004 size=0x20  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_02250024, sub_02243124, sub_0225530C, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250004:
    .arm
    push     {r3, lr}                 @ 02250004 08402de9
    bl       display_02250024         @ 02250008 050000eb
    bl       sub_02243124             @ 0225000C 44ccffeb
    bl       sub_0225530C             @ 02250010 bd1400eb
    ldr      r0, [pc, #4]             @ 02250014 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250018 15daffeb
    pop      {r3, pc}                 @ 0225001C 0880bde8
    .word    0x022500B8          @ 02250020 | func pointer -> display_022500B8

@ ======================================================================
@ display_02250024  [arm]  addr=0x02250024 size=0x94  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4None.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02250024:
    .arm
    push     {r3, lr}                 @ 02250024 08402de9
    ldr      r0, [pc, #0x68]          @ 02250028 68009fe5 | string "char/jbBgStep3.ncg.l"
    ldr      r1, [pc, #0x68]          @ 0225002C 68109fe5 | func pointer
    bl       sub_02242C24             @ 02250030 fbcaffeb
    ldr      r0, [pc, #0x64]          @ 02250034 64009fe5 | string "char/ybBgStep3.ncl.l"
    ldr      r1, [pc, #0x64]          @ 02250038 64109fe5 | func pointer
    bl       sub_02242C24             @ 0225003C f8caffeb
    ldr      r0, [pc, #0x60]          @ 02250040 60009fe5 | string "char/xb4None.nsc.l"
    ldr      r1, [pc, #0x60]          @ 02250044 60109fe5 | func pointer
    bl       sub_02242C24             @ 02250048 f5caffeb
    ldr      r2, [pc, #0x5c]          @ 0225004C 5c209fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x5c]          @ 02250050 5c109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 02250054 b000d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02250058 0300c0e3
    orr      r0, r0, #3               @ 0225005C 030080e3
    strh     r0, [r2]                 @ 02250060 b000c2e1 | HW: Engine B display regs
    ldrh     r0, [r2, #2]             @ 02250064 b200d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02250068 0300c0e3
    orr      r0, r0, #3               @ 0225006C 030080e3
    strh     r0, [r2, #2]             @ 02250070 b200c2e1 | HW: Engine B display regs
    ldrh     r0, [r1]                 @ 02250074 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250078 0300c0e3
    orr      r0, r0, #3               @ 0225007C 030080e3
    strh     r0, [r1]                 @ 02250080 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02250084 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250088 0300c0e3
    orr      r0, r0, #3               @ 0225008C 030080e3
    strh     r0, [r1, #2]             @ 02250090 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02250094 0880bde8
    .word    0x02261010          @ 02250098 | ptr to string "char/jbBgStep3.ncg.l"
    .word    0x02002C80          @ 0225009C
    .word    0x02261028          @ 022500A0 | ptr to string "char/ybBgStep3.ncl.l"
    .word    0x02002440          @ 022500A4
    .word    0x02261040          @ 022500A8 | ptr to string "char/xb4None.nsc.l"
    .word    0x02002900          @ 022500AC
    .word    0x04001008          @ 022500B0 | HW: Engine B display regs
    .word    0x0400000A          @ 022500B4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_022500B8  [arm]  addr=0x022500B8 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022500B8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 022500B8 f0412de9
    mov      r7, #1                   @ 022500BC 0170a0e3
    mov      r8, #2                   @ 022500C0 0280a0e3
    mov      r6, #8                   @ 022500C4 0860a0e3
    mov      r0, r8                   @ 022500C8 0800a0e1
    mov      r1, r7                   @ 022500CC 0710a0e1
    mov      r2, r7                   @ 022500D0 0720a0e1
    mov      r3, r6                   @ 022500D4 0630a0e1
    bl       display_0225AFD8         @ 022500D8 be2b00eb
    mov      r5, #0                   @ 022500DC 0050a0e3
    mov      r4, #0x14                @ 022500E0 1440a0e3
    mov      r0, r8                   @ 022500E4 0800a0e1
    mov      r1, r5                   @ 022500E8 0510a0e1
    mov      r2, r4                   @ 022500EC 0420a0e1
    mov      r3, r6                   @ 022500F0 0630a0e1
    bl       display_0225AFD8         @ 022500F4 b72b00eb
    mov      r0, r7                   @ 022500F8 0700a0e1
    mov      r1, r7                   @ 022500FC 0710a0e1
    bl       gx_disp_layers_on        @ 02250100 5a2e00eb
    mov      r0, r5                   @ 02250104 0500a0e1
    mov      r1, r4                   @ 02250108 0410a0e1
    bl       gx_disp_layers_on        @ 0225010C 572e00eb
    ldr      r0, [pc, #4]             @ 02250110 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250114 d6d9ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02250118 f081bde8
    .word    0x02250120          @ 0225011C | func pointer -> sub_02250120

@ ======================================================================
@ sub_02250120  [arm]  addr=0x02250120 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02256C3C, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250120:
    .arm
    push     {r3, r4, r5, lr}         @ 02250120 38402de9
    mov      r5, #1                   @ 02250124 0150a0e3
    mov      r0, r5                   @ 02250128 0500a0e1
    bl       sub_0225AFB4             @ 0225012C a02b00eb
    cmp      r0, #0                   @ 02250130 000050e3
    popne    {r3, r4, r5, pc}         @ 02250134 3880bd18
    mov      r4, #0                   @ 02250138 0040a0e3
    mov      r0, r4                   @ 0225013C 0400a0e1
    bl       sub_0225AFB4             @ 02250140 9b2b00eb
    cmp      r0, #0                   @ 02250144 000050e3
    popne    {r3, r4, r5, pc}         @ 02250148 3880bd18
    mov      r1, #5                   @ 0225014C 0510a0e3
    mov      r2, r5                   @ 02250150 0520a0e1
    sub      r3, r1, #6               @ 02250154 063041e2
    mov      r0, #0x44                @ 02250158 4400a0e3
    str      r4, [sp]                 @ 0225015C 00408de5
    bl       thunk_02256C3C           @ 02250160 b51a00eb
    ldr      r0, [pc, #4]             @ 02250164 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250168 c1d9ffeb
    pop      {r3, r4, r5, pc}         @ 0225016C 3880bde8
    .word    0x02250174          @ 02250170 | func pointer -> sub_02250174

@ ======================================================================
@ sub_02250174  [arm]  addr=0x02250174 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225019C, thunk_022501A0, sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250174:
    .arm
    push     {r3, lr}                 @ 02250174 08402de9
    bl       thunk_0225019C           @ 02250178 070000eb
    bl       thunk_022501A0           @ 0225017C 070000eb
    bl       sub_02256FB0             @ 02250180 8a1b00eb
    cmp      r0, #0                   @ 02250184 000050e3
    popne    {r3, pc}                 @ 02250188 0880bd18
    ldr      r0, [pc, #4]             @ 0225018C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250190 b7d9ffeb
    pop      {r3, pc}                 @ 02250194 0880bde8
    .word    0x022501A4          @ 02250198 | func pointer -> display_022501A4

@ ======================================================================
@ thunk_0225019C  [arm]  addr=0x0225019C size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225019C:
    .arm
    bx       lr                       @ 0225019C 1eff2fe1

@ ======================================================================
@ thunk_022501A0  [arm]  addr=0x022501A0 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_022501A0:
    .arm
    bx       lr                       @ 022501A0 1eff2fe1

@ ======================================================================
@ display_022501A4  [arm]  addr=0x022501A4 size=0x44  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022501A4:
    .arm
    push     {r3, r4, r5, lr}         @ 022501A4 38402de9
    mov      r5, #3                   @ 022501A8 0350a0e3
    mov      r1, #1                   @ 022501AC 0110a0e3
    mov      r4, #8                   @ 022501B0 0840a0e3
    mov      r0, r5                   @ 022501B4 0500a0e1
    mov      r2, r1                   @ 022501B8 0120a0e1
    mov      r3, r4                   @ 022501BC 0430a0e1
    bl       display_0225AFD8         @ 022501C0 842b00eb
    mov      r0, r5                   @ 022501C4 0500a0e1
    mov      r3, r4                   @ 022501C8 0430a0e1
    mov      r1, #0                   @ 022501CC 0010a0e3
    mov      r2, #0x14                @ 022501D0 1420a0e3
    bl       display_0225AFD8         @ 022501D4 7f2b00eb
    ldr      r0, [pc, #4]             @ 022501D8 04009fe5 | func pointer
    bl       thunk_02246874           @ 022501DC a4d9ffeb
    pop      {r3, r4, r5, pc}         @ 022501E0 3880bde8
    .word    0x022501E8          @ 022501E4 | func pointer -> sub_022501E8

@ ======================================================================
@ sub_022501E8  [arm]  addr=0x022501E8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242B88, gx_disp_layers_off, sub_02246884, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022501E8:
    .arm
    push     {r3, r4, r5, lr}         @ 022501E8 38402de9
    mov      r5, #1                   @ 022501EC 0150a0e3
    mov      r0, r5                   @ 022501F0 0500a0e1
    bl       sub_0225AFB4             @ 022501F4 6e2b00eb
    cmp      r0, #0                   @ 022501F8 000050e3
    popne    {r3, r4, r5, pc}         @ 022501FC 3880bd18
    mov      r4, #0                   @ 02250200 0040a0e3
    mov      r0, r4                   @ 02250204 0400a0e1
    bl       sub_0225AFB4             @ 02250208 692b00eb
    cmp      r0, #0                   @ 0225020C 000050e3
    popne    {r3, r4, r5, pc}         @ 02250210 3880bd18
    bl       sub_02242B88             @ 02250214 5bcaffeb
    mov      r0, r5                   @ 02250218 0500a0e1
    mov      r1, r5                   @ 0225021C 0510a0e1
    bl       gx_disp_layers_off       @ 02250220 272e00eb
    mov      r0, r4                   @ 02250224 0400a0e1
    mov      r1, #0x14                @ 02250228 1410a0e3
    bl       gx_disp_layers_off       @ 0225022C 242e00eb
    mov      r1, r5                   @ 02250230 0510a0e1
    mov      r0, #2                   @ 02250234 0200a0e3
    bl       sub_02246884             @ 02250238 91d9ffeb
    ldr      r0, [pc, #4]             @ 0225023C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250240 8bd9ffeb
    pop      {r3, r4, r5, pc}         @ 02250244 3880bde8
    .word    0x022516C4          @ 02250248 | func pointer -> sub_022516C4

@ ======================================================================
@ sub_0225024C  [arm]  addr=0x0225024C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225024C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225024C 14009fe5
    ldrh     r0, [r0]                 @ 02250250 b000d0e1
    and      r0, r0, #0x8000          @ 02250254 020900e2
    asrs     r0, r0, #0xf             @ 02250258 c007b0e1
    movne    r0, #1                   @ 0225025C 0100a013
    moveq    r0, #0                   @ 02250260 0000a003
    bx       lr                       @ 02250264 1eff2fe1
    .word    0x02FFFFA8          @ 02250268

@ ======================================================================
@ sub_0225026C  [arm]  addr=0x0225026C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_022502A8, sub_02243124, sub_02242CEC, sub_02242270, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225026C:
    .arm
    push     {r3, lr}                 @ 0225026C 08402de9
    ldr      r0, [pc, #0x28]          @ 02250270 28009fe5
    mov      r1, #0                   @ 02250274 0010a0e3
    strb     r1, [r0]                 @ 02250278 0010c0e5
    bl       display_022502A8         @ 0225027C 090000eb
    bl       sub_02243124             @ 02250280 a7cbffeb
    mov      r0, #0x25                @ 02250284 2500a0e3
    bl       sub_02242CEC             @ 02250288 97caffeb
    mov      r0, #1                   @ 0225028C 0100a0e3
    bl       sub_02242270             @ 02250290 f6c7ffeb
    ldr      r0, [pc, #8]             @ 02250294 08009fe5 | func pointer
    bl       thunk_02246874           @ 02250298 75d9ffeb
    pop      {r3, pc}                 @ 0225029C 0880bde8
    .word    0x02263FF8          @ 022502A0
    .word    0x02250328          @ 022502A4 | func pointer -> display_02250328

@ ======================================================================
@ display_022502A8  [arm]  addr=0x022502A8 size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_022502A8:
    .arm
    push     {r3, lr}                 @ 022502A8 08402de9
    ldr      r0, [pc, #0x64]          @ 022502AC 64009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x64]          @ 022502B0 64109fe5 | func pointer
    bl       sub_02242C24             @ 022502B4 5acaffeb
    ldr      r3, [pc, #0x60]          @ 022502B8 60309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x60]          @ 022502BC 60109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 022502C0 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 022502C4 012a43e2
    bic      r0, r0, #3               @ 022502C8 0300c0e3
    orr      r0, r0, #3               @ 022502CC 030080e3
    strh     r0, [r3]                 @ 022502D0 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 022502D4 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 022502D8 0300c0e3
    orr      r0, r0, #3               @ 022502DC 030080e3
    strh     r0, [r3, #2]             @ 022502E0 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 022502E4 b000d2e1
    bic      r0, r0, #3               @ 022502E8 0300c0e3
    orr      r0, r0, #3               @ 022502EC 030080e3
    strh     r0, [r2]                 @ 022502F0 b000c2e1
    ldrh     r0, [r1]                 @ 022502F4 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022502F8 0300c0e3
    orr      r0, r0, #3               @ 022502FC 030080e3
    strh     r0, [r1]                 @ 02250300 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02250304 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250308 0300c0e3
    orr      r0, r0, #3               @ 0225030C 030080e3
    strh     r0, [r1, #2]             @ 02250310 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02250314 0880bde8
    .word    0x02261054          @ 02250318 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 0225031C
    .word    0x04001008          @ 02250320 | HW: Engine B display regs
    .word    0x0400000A          @ 02250324 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02250328  [arm]  addr=0x02250328 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250328:
    .arm
    push     {r3, r4, r5, lr}         @ 02250328 38402de9
    mov      r5, #0                   @ 0225032C 0050a0e3
    mov      r4, #0x15                @ 02250330 1540a0e3
    mov      r1, r5                   @ 02250334 0510a0e1
    mov      r2, r4                   @ 02250338 0420a0e1
    mov      r0, #2                   @ 0225033C 0200a0e3
    mov      r3, #8                   @ 02250340 0830a0e3
    bl       display_0225AFD8         @ 02250344 232b00eb
    mov      r0, r5                   @ 02250348 0500a0e1
    mov      r1, r4                   @ 0225034C 0410a0e1
    bl       gx_disp_layers_on        @ 02250350 c62d00eb
    ldr      r0, [pc, #4]             @ 02250354 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250358 45d9ffeb
    pop      {r3, r4, r5, pc}         @ 0225035C 3880bde8
    .word    0x02250364          @ 02250360 | func pointer -> sub_02250364

@ ======================================================================
@ sub_02250364  [arm]  addr=0x02250364 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250364:
    .arm
    push     {r3, lr}                 @ 02250364 08402de9
    mov      r0, #0                   @ 02250368 0000a0e3
    bl       sub_0225AFB4             @ 0225036C 102b00eb
    cmp      r0, #0                   @ 02250370 000050e3
    popne    {r3, pc}                 @ 02250374 0880bd18
    mov      r0, #1                   @ 02250378 0100a0e3
    bl       sub_02242CB4             @ 0225037C 4ccaffeb
    ldr      r0, [pc, #4]             @ 02250380 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250384 3ad9ffeb
    pop      {r3, pc}                 @ 02250388 0880bde8
    .word    0x02250390          @ 0225038C | func pointer -> sub_02250390

@ ======================================================================
@ sub_02250390  [arm]  addr=0x02250390 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250390:
    .arm
    push     {r3, lr}                 @ 02250390 08402de9
    bl       sub_02242564             @ 02250394 72c8ffeb
    cmn      r0, #2                   @ 02250398 020070e3
    popeq    {r3, pc}                 @ 0225039C 0880bd08
    bl       sub_022425D4             @ 022503A0 8bc8ffeb
    ldr      r0, [pc, #4]             @ 022503A4 04009fe5 | func pointer
    bl       thunk_02246874           @ 022503A8 31d9ffeb
    pop      {r3, pc}                 @ 022503AC 0880bde8
    .word    0x022503B4          @ 022503B0 | func pointer -> sub_022503B4

@ ======================================================================
@ sub_022503B4  [arm]  addr=0x022503B4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225059C, sub_022503D4, thunk_0225040C, sub_02250410
@   - Called from 0 known site(s)
@ ======================================================================
sub_022503B4:
    .arm
    push     {r3, lr}                 @ 022503B4 08402de9
    mov      r0, #0xa                 @ 022503B8 0a00a0e3
    bl       sub_02005934             @ 022503BC 5cd5f6eb
    bl       sub_0225059C             @ 022503C0 750000eb
    bl       sub_022503D4             @ 022503C4 020000eb
    bl       thunk_0225040C           @ 022503C8 0f0000eb
    bl       sub_02250410             @ 022503CC 0f0000eb
    pop      {r3, pc}                 @ 022503D0 0880bde8

@ ======================================================================
@ sub_022503D4  [arm]  addr=0x022503D4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578, sub_0225024C
@   - Called from 1 known site(s)
@ ======================================================================
sub_022503D4:
    .arm
    push     {r3, lr}                 @ 022503D4 08402de9
    mov      r0, #2                   @ 022503D8 0200a0e3
    bl       sub_0225C258             @ 022503DC 9d2f00eb
    cmp      r0, #0                   @ 022503E0 000050e3
    beq      loc_022503F4             @ 022503E4 0200000a
    mov      r0, #0                   @ 022503E8 0000a0e3
    bl       sub_02242578             @ 022503EC 61c8ffeb
    pop      {r3, pc}                 @ 022503F0 0880bde8
loc_022503F4:
    bl       sub_0225024C             @ 022503F4 94ffffeb
    cmp      r0, #0                   @ 022503F8 000050e3
    popeq    {r3, pc}                 @ 022503FC 0880bd08
    mov      r0, #0                   @ 02250400 0000a0e3
    bl       sub_02242578             @ 02250404 5bc8ffeb
    pop      {r3, pc}                 @ 02250408 0880bde8

@ ======================================================================
@ thunk_0225040C  [arm]  addr=0x0225040C size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225040C:
    .arm
    bx       lr                       @ 0225040C 1eff2fe1

@ ======================================================================
@ sub_02250410  [arm]  addr=0x02250410 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_02255A48, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250410:
    .arm
    push     {r3, lr}                 @ 02250410 08402de9
    bl       sub_02242564             @ 02250414 52c8ffeb
    cmp      r0, #0                   @ 02250418 000050e3
    popne    {r3, pc}                 @ 0225041C 0880bd18
    bl       sub_02255A48             @ 02250420 881500eb
    mov      r0, #7                   @ 02250424 0700a0e3
    bl       sub_022559E0             @ 02250428 6c1500eb
    ldr      r0, [pc, #4]             @ 0225042C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250430 0fd9ffeb
    pop      {r3, pc}                 @ 02250434 0880bde8
    .word    0x0225043C          @ 02250438 | func pointer -> sub_0225043C

@ ======================================================================
@ sub_0225043C  [arm]  addr=0x0225043C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225043C:
    .arm
    push     {r3, lr}                 @ 0225043C 08402de9
    bl       sub_022425EC             @ 02250440 69c8ffeb
    mov      r0, #8                   @ 02250444 0800a0e3
    bl       sub_0225B1C4             @ 02250448 5d2b00eb
    ldr      r0, [pc, #4]             @ 0225044C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250450 07d9ffeb
    pop      {r3, pc}                 @ 02250454 0880bde8
    .word    0x0225045C          @ 02250458 | func pointer -> display_0225045C

@ ======================================================================
@ display_0225045C  [arm]  addr=0x0225045C size=0x74  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0225045C:
    .arm
    push     {r3, lr}                 @ 0225045C 08402de9
    mov      r0, #1                   @ 02250460 0100a0e3
    bl       sub_0225AFB4             @ 02250464 d22a00eb
    cmp      r0, #0                   @ 02250468 000050e3
    popne    {r3, pc}                 @ 0225046C 0880bd18
    ldr      r0, [pc, #0x50]          @ 02250470 50009fe5
    ldrb     r0, [r0]                 @ 02250474 0000d0e5
    cmp      r0, #0                   @ 02250478 000050e3
    bne      loc_02250484             @ 0225047C 0000001a
    bl       sub_02242534             @ 02250480 2bc8ffeb
loc_02250484:
    ldr      r0, [pc, #0x3c]          @ 02250484 3c009fe5
    ldrb     r0, [r0]                 @ 02250488 0000d0e5
    cmp      r0, #0                   @ 0225048C 000050e3
    bne      loc_022504A8             @ 02250490 0400001a
    mov      r1, #1                   @ 02250494 0110a0e3
    mov      r2, r1                   @ 02250498 0120a0e1
    mov      r0, #3                   @ 0225049C 0300a0e3
    mov      r3, #8                   @ 022504A0 0830a0e3
    bl       display_0225AFD8         @ 022504A4 cb2a00eb
loc_022504A8:
    mov      r0, #3                   @ 022504A8 0300a0e3
    mov      r1, #0                   @ 022504AC 0010a0e3
    mov      r2, #0x15                @ 022504B0 1520a0e3
    mov      r3, #8                   @ 022504B4 0830a0e3
    bl       display_0225AFD8         @ 022504B8 c62a00eb
    ldr      r0, [pc, #8]             @ 022504BC 08009fe5 | func pointer
    bl       thunk_02246874           @ 022504C0 ebd8ffeb
    pop      {r3, pc}                 @ 022504C4 0880bde8
    .word    0x02263FF8          @ 022504C8
    .word    0x022504D0          @ 022504CC | func pointer -> sub_022504D0

@ ======================================================================
@ sub_022504D0  [arm]  addr=0x022504D0 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_0224233C, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246F28, sub_02246884 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_022504D0:
    .arm
    push     {r4, lr}                 @ 022504D0 10402de9
    mov      r0, #0                   @ 022504D4 0000a0e3
    bl       sub_0225AFB4             @ 022504D8 b52a00eb
    cmp      r0, #0                   @ 022504DC 000050e3
    popne    {r4, pc}                 @ 022504E0 1080bd18
    ldr      r0, [pc, #0xa4]          @ 022504E4 a4009fe5
    ldrb     r0, [r0]                 @ 022504E8 0000d0e5
    cmp      r0, #0                   @ 022504EC 000050e3
    bne      loc_02250504             @ 022504F0 0300001a
    mov      r0, #1                   @ 022504F4 0100a0e3
    bl       sub_0225AFB4             @ 022504F8 ad2a00eb
    cmp      r0, #0                   @ 022504FC 000050e3
    popne    {r4, pc}                 @ 02250500 1080bd18
loc_02250504:
    bl       sub_022425A8             @ 02250504 27c8ffeb
    cmp      r0, #0                   @ 02250508 000050e3
    popeq    {r4, pc}                 @ 0225050C 1080bd08
    bl       sub_0224233C             @ 02250510 89c7ffeb
    mov      r0, #0                   @ 02250514 0000a0e3
    bl       sub_0225B6DC             @ 02250518 6f2c00eb
    ldr      r0, [pc, #0x6c]          @ 0225051C 6c009fe5
    ldrb     r0, [r0]                 @ 02250520 0000d0e5
    cmp      r0, #0                   @ 02250524 000050e3
    bne      loc_0225053C             @ 02250528 0300001a
    bl       sub_02242B88             @ 0225052C 95c9ffeb
    mov      r0, #1                   @ 02250530 0100a0e3
    mov      r1, r0                   @ 02250534 0010a0e1
    bl       gx_disp_layers_off       @ 02250538 612d00eb
loc_0225053C:
    mov      r4, #0                   @ 0225053C 0040a0e3
    mov      r0, r4                   @ 02250540 0400a0e1
    mov      r1, #0x15                @ 02250544 1510a0e3
    bl       gx_disp_layers_off       @ 02250548 5d2d00eb
    ldr      r0, [pc, #0x3c]          @ 0225054C 3c009fe5
    ldrb     r0, [r0]                 @ 02250550 0000d0e5
    cmp      r0, #0                   @ 02250554 000050e3
    bne      loc_02250578             @ 02250558 0600001a
    bl       sub_02246F28             @ 0225055C 71daffeb
    mov      r0, #2                   @ 02250560 0200a0e3
    mov      r1, #1                   @ 02250564 0110a0e3
    bl       sub_02246884             @ 02250568 c5d8ffeb
    ldr      r0, [pc, #0x20]          @ 0225056C 20009fe5 | func pointer
    bl       thunk_02246874           @ 02250570 bfd8ffeb
    pop      {r4, pc}                 @ 02250574 1080bde8
loc_02250578:
    mov      r0, r4                   @ 02250578 0400a0e1
    mov      r1, r4                   @ 0225057C 0410a0e1
    bl       sub_02246884             @ 02250580 bfd8ffeb
    ldr      r0, [pc, #0xc]           @ 02250584 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02250588 b9d8ffeb
    pop      {r4, pc}                 @ 0225058C 1080bde8
    .word    0x02263FF8          @ 02250590
    .word    0x022523CC          @ 02250594 | func pointer -> sub_022523CC
    .word    0x02250698          @ 02250598 | func pointer -> sub_02250698

@ ======================================================================
@ sub_0225059C  [arm]  addr=0x0225059C size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02246F4C, thunk_02246874, sub_02255A48, sub_022559E0, thunk_02256C3C, sub_022425EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225059C:
    .arm
    push     {r3, r4, lr}             @ 0225059C 18402de9
    sub      sp, sp, #4               @ 022505A0 04d04de2
    bl       sub_02246F4C             @ 022505A4 68daffeb
    cmp      r0, #2                   @ 022505A8 020050e3
    beq      loc_022505C0             @ 022505AC 0300000a
    cmp      r0, #4                   @ 022505B0 040050e3
    beq      loc_022505DC             @ 022505B4 0800000a
    add      sp, sp, #4               @ 022505B8 04d08de2
    pop      {r3, r4, pc}             @ 022505BC 1880bde8
loc_022505C0:
    ldr      r1, [pc, #0x58]          @ 022505C0 58109fe5
    mov      r2, #1                   @ 022505C4 0120a0e3
    ldr      r0, [pc, #0x54]          @ 022505C8 54009fe5 | func pointer
    strb     r2, [r1]                 @ 022505CC 0020c1e5
    bl       thunk_02246874           @ 022505D0 a7d8ffeb
    add      sp, sp, #4               @ 022505D4 04d08de2
    pop      {r3, r4, pc}             @ 022505D8 1880bde8
loc_022505DC:
    ldr      r0, [pc, #0x3c]          @ 022505DC 3c009fe5
    mov      r4, #0                   @ 022505E0 0040a0e3
    strb     r4, [r0]                 @ 022505E4 0040c0e5
    bl       sub_02255A48             @ 022505E8 161500eb
    mov      r0, #9                   @ 022505EC 0900a0e3
    bl       sub_022559E0             @ 022505F0 fa1400eb
    mov      r1, #1                   @ 022505F4 0110a0e3
    mov      r2, r1                   @ 022505F8 0120a0e1
    sub      r3, r1, #2               @ 022505FC 023041e2
    mov      r0, #0xd                 @ 02250600 0d00a0e3
    str      r4, [sp]                 @ 02250604 00408de5
    bl       thunk_02256C3C           @ 02250608 8b1900eb
    bl       sub_022425EC             @ 0225060C f6c7ffeb
    ldr      r0, [pc, #0x10]          @ 02250610 10009fe5 | func pointer
    bl       thunk_02246874           @ 02250614 96d8ffeb
    add      sp, sp, #4               @ 02250618 04d08de2
    pop      {r3, r4, pc}             @ 0225061C 1880bde8
    .word    0x02263FF8          @ 02250620
    .word    0x0225043C          @ 02250624 | func pointer -> sub_0225043C
    .word    0x0225062C          @ 02250628 | func pointer -> sub_0225062C

@ ======================================================================
@ sub_0225062C  [arm]  addr=0x0225062C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225062C:
    .arm
    push     {r3, lr}                 @ 0225062C 08402de9
    bl       sub_02256F9C             @ 02250630 591a00eb
    cmp      r0, #0                   @ 02250634 000050e3
    popne    {r3, pc}                 @ 02250638 0880bd18
    mov      r0, #6                   @ 0225063C 0600a0e3
    bl       sub_022559E0             @ 02250640 e61400eb
    bl       sub_02256F58             @ 02250644 431a00eb
    ldr      r0, [pc, #4]             @ 02250648 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225064C 88d8ffeb
    pop      {r3, pc}                 @ 02250650 0880bde8
    .word    0x02250658          @ 02250654 | func pointer -> sub_02250658

@ ======================================================================
@ sub_02250658  [arm]  addr=0x02250658 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250658:
    .arm
    push     {r3, lr}                 @ 02250658 08402de9
    bl       sub_02256FB0             @ 0225065C 531a00eb
    cmp      r0, #0                   @ 02250660 000050e3
    popne    {r3, pc}                 @ 02250664 0880bd18
    ldr      r0, [pc, #4]             @ 02250668 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225066C 80d8ffeb
    pop      {r3, pc}                 @ 02250670 0880bde8
    .word    0x0225043C          @ 02250674 | func pointer -> sub_0225043C

@ ======================================================================
@ sub_02250678  [arm]  addr=0x02250678 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250678:
    .arm
    ldr      r0, [pc, #0x14]          @ 02250678 14009fe5
    ldrh     r0, [r0]                 @ 0225067C b000d0e1
    and      r0, r0, #0x8000          @ 02250680 020900e2
    asrs     r0, r0, #0xf             @ 02250684 c007b0e1
    movne    r0, #1                   @ 02250688 0100a013
    moveq    r0, #0                   @ 0225068C 0000a003
    bx       lr                       @ 02250690 1eff2fe1
    .word    0x02FFFFA8          @ 02250694

@ ======================================================================
@ sub_02250698  [arm]  addr=0x02250698 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_022506D4, sub_02243124, sub_02242CEC, sub_02242270, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250698:
    .arm
    push     {r3, lr}                 @ 02250698 08402de9
    ldr      r0, [pc, #0x28]          @ 0225069C 28009fe5
    mov      r1, #0                   @ 022506A0 0010a0e3
    strb     r1, [r0]                 @ 022506A4 0010c0e5
    bl       display_022506D4         @ 022506A8 090000eb
    bl       sub_02243124             @ 022506AC 9ccaffeb
    mov      r0, #0x2a                @ 022506B0 2a00a0e3
    bl       sub_02242CEC             @ 022506B4 8cc9ffeb
    mov      r0, #2                   @ 022506B8 0200a0e3
    bl       sub_02242270             @ 022506BC ebc6ffeb
    ldr      r0, [pc, #8]             @ 022506C0 08009fe5 | func pointer
    bl       thunk_02246874           @ 022506C4 6ad8ffeb
    pop      {r3, pc}                 @ 022506C8 0880bde8
    .word    0x02263FFC          @ 022506CC
    .word    0x02250754          @ 022506D0 | func pointer -> display_02250754

@ ======================================================================
@ display_022506D4  [arm]  addr=0x022506D4 size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_022506D4:
    .arm
    push     {r3, lr}                 @ 022506D4 08402de9
    ldr      r0, [pc, #0x64]          @ 022506D8 64009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x64]          @ 022506DC 64109fe5 | func pointer
    bl       sub_02242C24             @ 022506E0 4fc9ffeb
    ldr      r3, [pc, #0x60]          @ 022506E4 60309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x60]          @ 022506E8 60109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 022506EC b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 022506F0 012a43e2
    bic      r0, r0, #3               @ 022506F4 0300c0e3
    orr      r0, r0, #3               @ 022506F8 030080e3
    strh     r0, [r3]                 @ 022506FC b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02250700 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02250704 0300c0e3
    orr      r0, r0, #3               @ 02250708 030080e3
    strh     r0, [r3, #2]             @ 0225070C b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02250710 b000d2e1
    bic      r0, r0, #3               @ 02250714 0300c0e3
    orr      r0, r0, #3               @ 02250718 030080e3
    strh     r0, [r2]                 @ 0225071C b000c2e1
    ldrh     r0, [r1]                 @ 02250720 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250724 0300c0e3
    orr      r0, r0, #3               @ 02250728 030080e3
    strh     r0, [r1]                 @ 0225072C b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02250730 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250734 0300c0e3
    orr      r0, r0, #3               @ 02250738 030080e3
    strh     r0, [r1, #2]             @ 0225073C b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02250740 0880bde8
    .word    0x02261068          @ 02250744 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02250748
    .word    0x04001008          @ 0225074C | HW: Engine B display regs
    .word    0x0400000A          @ 02250750 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02250754  [arm]  addr=0x02250754 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250754:
    .arm
    push     {r3, r4, r5, lr}         @ 02250754 38402de9
    mov      r5, #0                   @ 02250758 0050a0e3
    mov      r4, #0x15                @ 0225075C 1540a0e3
    mov      r1, r5                   @ 02250760 0510a0e1
    mov      r2, r4                   @ 02250764 0420a0e1
    mov      r0, #2                   @ 02250768 0200a0e3
    mov      r3, #8                   @ 0225076C 0830a0e3
    bl       display_0225AFD8         @ 02250770 182a00eb
    mov      r0, r5                   @ 02250774 0500a0e1
    mov      r1, r4                   @ 02250778 0410a0e1
    bl       gx_disp_layers_on        @ 0225077C bb2c00eb
    ldr      r0, [pc, #4]             @ 02250780 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250784 3ad8ffeb
    pop      {r3, r4, r5, pc}         @ 02250788 3880bde8
    .word    0x02250790          @ 0225078C | func pointer -> sub_02250790

@ ======================================================================
@ sub_02250790  [arm]  addr=0x02250790 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250790:
    .arm
    push     {r3, lr}                 @ 02250790 08402de9
    mov      r0, #0                   @ 02250794 0000a0e3
    bl       sub_0225AFB4             @ 02250798 052a00eb
    cmp      r0, #0                   @ 0225079C 000050e3
    popne    {r3, pc}                 @ 022507A0 0880bd18
    mov      r0, #1                   @ 022507A4 0100a0e3
    bl       sub_02242CB4             @ 022507A8 41c9ffeb
    ldr      r0, [pc, #4]             @ 022507AC 04009fe5 | func pointer
    bl       thunk_02246874           @ 022507B0 2fd8ffeb
    pop      {r3, pc}                 @ 022507B4 0880bde8
    .word    0x022507BC          @ 022507B8 | func pointer -> sub_022507BC

@ ======================================================================
@ sub_022507BC  [arm]  addr=0x022507BC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022507BC:
    .arm
    push     {r3, lr}                 @ 022507BC 08402de9
    bl       sub_02242564             @ 022507C0 67c7ffeb
    cmn      r0, #2                   @ 022507C4 020070e3
    popeq    {r3, pc}                 @ 022507C8 0880bd08
    bl       sub_022425D4             @ 022507CC 80c7ffeb
    ldr      r0, [pc, #4]             @ 022507D0 04009fe5 | func pointer
    bl       thunk_02246874           @ 022507D4 26d8ffeb
    pop      {r3, pc}                 @ 022507D8 0880bde8
    .word    0x022507E0          @ 022507DC | func pointer -> sub_022507E0

@ ======================================================================
@ sub_022507E0  [arm]  addr=0x022507E0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022509AC, sub_02250800, thunk_02250838, sub_0225083C
@   - Called from 0 known site(s)
@ ======================================================================
sub_022507E0:
    .arm
    push     {r3, lr}                 @ 022507E0 08402de9
    mov      r0, #0xa                 @ 022507E4 0a00a0e3
    bl       sub_02005934             @ 022507E8 51d4f6eb
    bl       sub_022509AC             @ 022507EC 6e0000eb
    bl       sub_02250800             @ 022507F0 020000eb
    bl       thunk_02250838           @ 022507F4 0f0000eb
    bl       sub_0225083C             @ 022507F8 0f0000eb
    pop      {r3, pc}                 @ 022507FC 0880bde8

@ ======================================================================
@ sub_02250800  [arm]  addr=0x02250800 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578, sub_02250678
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250800:
    .arm
    push     {r3, lr}                 @ 02250800 08402de9
    mov      r0, #2                   @ 02250804 0200a0e3
    bl       sub_0225C258             @ 02250808 922e00eb
    cmp      r0, #0                   @ 0225080C 000050e3
    beq      loc_02250820             @ 02250810 0200000a
    mov      r0, #0                   @ 02250814 0000a0e3
    bl       sub_02242578             @ 02250818 56c7ffeb
    pop      {r3, pc}                 @ 0225081C 0880bde8
loc_02250820:
    bl       sub_02250678             @ 02250820 94ffffeb
    cmp      r0, #0                   @ 02250824 000050e3
    popeq    {r3, pc}                 @ 02250828 0880bd08
    mov      r0, #0                   @ 0225082C 0000a0e3
    bl       sub_02242578             @ 02250830 50c7ffeb
    pop      {r3, pc}                 @ 02250834 0880bde8

@ ======================================================================
@ thunk_02250838  [arm]  addr=0x02250838 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02250838:
    .arm
    bx       lr                       @ 02250838 1eff2fe1

@ ======================================================================
@ sub_0225083C  [arm]  addr=0x0225083C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_02255A48, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225083C:
    .arm
    push     {r3, lr}                 @ 0225083C 08402de9
    bl       sub_02242564             @ 02250840 47c7ffeb
    cmp      r0, #0                   @ 02250844 000050e3
    popne    {r3, pc}                 @ 02250848 0880bd18
    bl       sub_02255A48             @ 0225084C 7d1400eb
    mov      r0, #7                   @ 02250850 0700a0e3
    bl       sub_022559E0             @ 02250854 611400eb
    ldr      r0, [pc, #4]             @ 02250858 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225085C 04d8ffeb
    pop      {r3, pc}                 @ 02250860 0880bde8
    .word    0x02250868          @ 02250864 | func pointer -> sub_02250868

@ ======================================================================
@ sub_02250868  [arm]  addr=0x02250868 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250868:
    .arm
    push     {r3, lr}                 @ 02250868 08402de9
    bl       sub_022425EC             @ 0225086C 5ec7ffeb
    mov      r0, #8                   @ 02250870 0800a0e3
    bl       sub_0225B1C4             @ 02250874 522a00eb
    ldr      r0, [pc, #4]             @ 02250878 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225087C fcd7ffeb
    pop      {r3, pc}                 @ 02250880 0880bde8
    .word    0x02250888          @ 02250884 | func pointer -> display_02250888

@ ======================================================================
@ display_02250888  [arm]  addr=0x02250888 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250888:
    .arm
    push     {r4, lr}                 @ 02250888 10402de9
    mov      r4, #1                   @ 0225088C 0140a0e3
    mov      r0, r4                   @ 02250890 0400a0e1
    bl       sub_0225AFB4             @ 02250894 c62900eb
    cmp      r0, #0                   @ 02250898 000050e3
    popne    {r4, pc}                 @ 0225089C 1080bd18
    bl       sub_02242534             @ 022508A0 23c7ffeb
    ldr      r0, [pc, #0x3c]          @ 022508A4 3c009fe5
    ldrb     r0, [r0]                 @ 022508A8 0000d0e5
    cmp      r0, #0                   @ 022508AC 000050e3
    bne      loc_022508C8             @ 022508B0 0400001a
    mov      r1, r4                   @ 022508B4 0410a0e1
    mov      r2, r4                   @ 022508B8 0420a0e1
    mov      r0, #3                   @ 022508BC 0300a0e3
    mov      r3, #8                   @ 022508C0 0830a0e3
    bl       display_0225AFD8         @ 022508C4 c32900eb
loc_022508C8:
    mov      r0, #3                   @ 022508C8 0300a0e3
    mov      r1, #0                   @ 022508CC 0010a0e3
    mov      r2, #0x15                @ 022508D0 1520a0e3
    mov      r3, #8                   @ 022508D4 0830a0e3
    bl       display_0225AFD8         @ 022508D8 be2900eb
    ldr      r0, [pc, #8]             @ 022508DC 08009fe5 | func pointer
    bl       thunk_02246874           @ 022508E0 e3d7ffeb
    pop      {r4, pc}                 @ 022508E4 1080bde8
    .word    0x02263FFC          @ 022508E8
    .word    0x022508F0          @ 022508EC | func pointer -> sub_022508F0

@ ======================================================================
@ sub_022508F0  [arm]  addr=0x022508F0 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_0224233C, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246F28, sub_02246884 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_022508F0:
    .arm
    push     {r3, lr}                 @ 022508F0 08402de9
    mov      r0, #0                   @ 022508F4 0000a0e3
    bl       sub_0225AFB4             @ 022508F8 ad2900eb
    cmp      r0, #0                   @ 022508FC 000050e3
    popne    {r3, pc}                 @ 02250900 0880bd18
    ldr      r0, [pc, #0x94]          @ 02250904 94009fe5
    ldrb     r0, [r0]                 @ 02250908 0000d0e5
    cmp      r0, #0                   @ 0225090C 000050e3
    bne      loc_02250924             @ 02250910 0300001a
    mov      r0, #1                   @ 02250914 0100a0e3
    bl       sub_0225AFB4             @ 02250918 a52900eb
    cmp      r0, #0                   @ 0225091C 000050e3
    popne    {r3, pc}                 @ 02250920 0880bd18
loc_02250924:
    bl       sub_022425A8             @ 02250924 1fc7ffeb
    cmp      r0, #0                   @ 02250928 000050e3
    popeq    {r3, pc}                 @ 0225092C 0880bd08
    bl       sub_0224233C             @ 02250930 81c6ffeb
    mov      r0, #0                   @ 02250934 0000a0e3
    bl       sub_0225B6DC             @ 02250938 672b00eb
    ldr      r0, [pc, #0x5c]          @ 0225093C 5c009fe5
    ldrb     r0, [r0]                 @ 02250940 0000d0e5
    cmp      r0, #0                   @ 02250944 000050e3
    bne      loc_0225095C             @ 02250948 0300001a
    bl       sub_02242B88             @ 0225094C 8dc8ffeb
    mov      r0, #1                   @ 02250950 0100a0e3
    mov      r1, r0                   @ 02250954 0010a0e1
    bl       gx_disp_layers_off       @ 02250958 592c00eb
loc_0225095C:
    bl       sub_02246F28             @ 0225095C 71d9ffeb
    ldr      r0, [pc, #0x38]          @ 02250960 38009fe5
    ldrb     r0, [r0]                 @ 02250964 0000d0e5
    cmp      r0, #0                   @ 02250968 000050e3
    bne      loc_02250988             @ 0225096C 0500001a
    mov      r0, #2                   @ 02250970 0200a0e3
    mov      r1, #1                   @ 02250974 0110a0e3
    bl       sub_02246884             @ 02250978 c1d7ffeb
    ldr      r0, [pc, #0x20]          @ 0225097C 20009fe5 | func pointer
    bl       thunk_02246874           @ 02250980 bbd7ffeb
    pop      {r3, pc}                 @ 02250984 0880bde8
loc_02250988:
    mov      r0, #0                   @ 02250988 0000a0e3
    mov      r1, r0                   @ 0225098C 0010a0e1
    bl       sub_02246884             @ 02250990 bbd7ffeb
    ldr      r0, [pc, #0xc]           @ 02250994 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02250998 b5d7ffeb
    pop      {r3, pc}                 @ 0225099C 0880bde8
    .word    0x02263FFC          @ 022509A0
    .word    0x022523CC          @ 022509A4 | func pointer -> sub_022523CC
    .word    0x02250ADC          @ 022509A8 | func pointer -> sub_02250ADC

@ ======================================================================
@ sub_022509AC  [arm]  addr=0x022509AC size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02246F4C, sub_02255A48, sub_02247004, thunk_02246874, sub_022559E0, thunk_02256C3C, sub_022425EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022509AC:
    .arm
    push     {r3, r4, lr}             @ 022509AC 18402de9
    sub      sp, sp, #4               @ 022509B0 04d04de2
    bl       sub_02246F4C             @ 022509B4 64d9ffeb
    cmp      r0, #3                   @ 022509B8 030050e3
    beq      loc_022509D8             @ 022509BC 0500000a
    cmp      r0, #4                   @ 022509C0 040050e3
    beq      loc_022509FC             @ 022509C4 0c00000a
    cmp      r0, #5                   @ 022509C8 050050e3
    beq      loc_02250A40             @ 022509CC 1b00000a
    add      sp, sp, #4               @ 022509D0 04d08de2
    pop      {r3, r4, pc}             @ 022509D4 1880bde8
loc_022509D8:
    ldr      r0, [pc, #0xa4]          @ 022509D8 a4009fe5
    mov      r1, #1                   @ 022509DC 0110a0e3
    strb     r1, [r0]                 @ 022509E0 0010c0e5
    bl       sub_02255A48             @ 022509E4 171400eb
    bl       sub_02247004             @ 022509E8 85d9ffeb
    ldr      r0, [pc, #0x94]          @ 022509EC 94009fe5 | func pointer
    bl       thunk_02246874           @ 022509F0 9fd7ffeb
    add      sp, sp, #4               @ 022509F4 04d08de2
    pop      {r3, r4, pc}             @ 022509F8 1880bde8
loc_022509FC:
    ldr      r0, [pc, #0x80]          @ 022509FC 80009fe5
    mov      r4, #0                   @ 02250A00 0040a0e3
    strb     r4, [r0]                 @ 02250A04 0040c0e5
    bl       sub_02255A48             @ 02250A08 0e1400eb
    mov      r0, #9                   @ 02250A0C 0900a0e3
    bl       sub_022559E0             @ 02250A10 f21300eb
    mov      r1, #1                   @ 02250A14 0110a0e3
    mov      r2, r1                   @ 02250A18 0120a0e1
    sub      r3, r1, #2               @ 02250A1C 023041e2
    mov      r0, #0xd                 @ 02250A20 0d00a0e3
    str      r4, [sp]                 @ 02250A24 00408de5
    bl       thunk_02256C3C           @ 02250A28 831800eb
    bl       sub_022425EC             @ 02250A2C eec6ffeb
    ldr      r0, [pc, #0x54]          @ 02250A30 54009fe5 | func pointer
    bl       thunk_02246874           @ 02250A34 8ed7ffeb
    add      sp, sp, #4               @ 02250A38 04d08de2
    pop      {r3, r4, pc}             @ 02250A3C 1880bde8
loc_02250A40:
    ldr      r0, [pc, #0x3c]          @ 02250A40 3c009fe5
    mov      r4, #0                   @ 02250A44 0040a0e3
    strb     r4, [r0]                 @ 02250A48 0040c0e5
    bl       sub_02255A48             @ 02250A4C fd1300eb
    mov      r0, #0x12                @ 02250A50 1200a0e3
    bl       sub_022559E0             @ 02250A54 e11300eb
    mov      r1, #1                   @ 02250A58 0110a0e3
    mov      r2, r1                   @ 02250A5C 0120a0e1
    sub      r3, r1, #2               @ 02250A60 023041e2
    mov      r0, #0xe                 @ 02250A64 0e00a0e3
    str      r4, [sp]                 @ 02250A68 00408de5
    bl       thunk_02256C3C           @ 02250A6C 721800eb
    bl       sub_022425EC             @ 02250A70 ddc6ffeb
    ldr      r0, [pc, #0x10]          @ 02250A74 10009fe5 | func pointer
    bl       thunk_02246874           @ 02250A78 7dd7ffeb
    add      sp, sp, #4               @ 02250A7C 04d08de2
    pop      {r3, r4, pc}             @ 02250A80 1880bde8
    .word    0x02263FFC          @ 02250A84
    .word    0x02250868          @ 02250A88 | func pointer -> sub_02250868
    .word    0x02250A90          @ 02250A8C | func pointer -> sub_02250A90

@ ======================================================================
@ sub_02250A90  [arm]  addr=0x02250A90 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250A90:
    .arm
    push     {r3, lr}                 @ 02250A90 08402de9
    bl       sub_02256F9C             @ 02250A94 401900eb
    cmp      r0, #0                   @ 02250A98 000050e3
    popne    {r3, pc}                 @ 02250A9C 0880bd18
    mov      r0, #6                   @ 02250AA0 0600a0e3
    bl       sub_022559E0             @ 02250AA4 cd1300eb
    bl       sub_02256F58             @ 02250AA8 2a1900eb
    ldr      r0, [pc, #4]             @ 02250AAC 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250AB0 6fd7ffeb
    pop      {r3, pc}                 @ 02250AB4 0880bde8
    .word    0x02250ABC          @ 02250AB8 | func pointer -> sub_02250ABC

@ ======================================================================
@ sub_02250ABC  [arm]  addr=0x02250ABC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250ABC:
    .arm
    push     {r3, lr}                 @ 02250ABC 08402de9
    bl       sub_02256FB0             @ 02250AC0 3a1900eb
    cmp      r0, #0                   @ 02250AC4 000050e3
    popne    {r3, pc}                 @ 02250AC8 0880bd18
    ldr      r0, [pc, #4]             @ 02250ACC 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250AD0 67d7ffeb
    pop      {r3, pc}                 @ 02250AD4 0880bde8
    .word    0x02250868          @ 02250AD8 | func pointer -> sub_02250868

@ ======================================================================
@ sub_02250ADC  [arm]  addr=0x02250ADC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02250B18, sub_02243124, sub_02242CEC, sub_022559E0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250ADC:
    .arm
    push     {r3, lr}                 @ 02250ADC 08402de9
    ldr      r0, [pc, #0x28]          @ 02250AE0 28009fe5
    mov      r1, #0                   @ 02250AE4 0010a0e3
    strb     r1, [r0]                 @ 02250AE8 0010c0e5
    bl       display_02250B18         @ 02250AEC 090000eb
    bl       sub_02243124             @ 02250AF0 8bc9ffeb
    mov      r0, #0x26                @ 02250AF4 2600a0e3
    bl       sub_02242CEC             @ 02250AF8 7bc8ffeb
    mov      r0, #0x10                @ 02250AFC 1000a0e3
    bl       sub_022559E0             @ 02250B00 b61300eb
    ldr      r0, [pc, #8]             @ 02250B04 08009fe5 | func pointer
    bl       thunk_02246874           @ 02250B08 59d7ffeb
    pop      {r3, pc}                 @ 02250B0C 0880bde8
    .word    0x02264000          @ 02250B10
    .word    0x02250B98          @ 02250B14 | func pointer -> display_02250B98

@ ======================================================================
@ display_02250B18  [arm]  addr=0x02250B18 size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02250B18:
    .arm
    push     {r3, lr}                 @ 02250B18 08402de9
    ldr      r0, [pc, #0x64]          @ 02250B1C 64009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x64]          @ 02250B20 64109fe5 | func pointer
    bl       sub_02242C24             @ 02250B24 3ec8ffeb
    ldr      r3, [pc, #0x60]          @ 02250B28 60309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x60]          @ 02250B2C 60109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02250B30 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02250B34 012a43e2
    bic      r0, r0, #3               @ 02250B38 0300c0e3
    orr      r0, r0, #3               @ 02250B3C 030080e3
    strh     r0, [r3]                 @ 02250B40 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02250B44 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02250B48 0300c0e3
    orr      r0, r0, #3               @ 02250B4C 030080e3
    strh     r0, [r3, #2]             @ 02250B50 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02250B54 b000d2e1
    bic      r0, r0, #3               @ 02250B58 0300c0e3
    orr      r0, r0, #3               @ 02250B5C 030080e3
    strh     r0, [r2]                 @ 02250B60 b000c2e1
    ldrh     r0, [r1]                 @ 02250B64 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250B68 0300c0e3
    orr      r0, r0, #3               @ 02250B6C 030080e3
    strh     r0, [r1]                 @ 02250B70 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02250B74 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250B78 0300c0e3
    orr      r0, r0, #3               @ 02250B7C 030080e3
    strh     r0, [r1, #2]             @ 02250B80 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02250B84 0880bde8
    .word    0x0226107C          @ 02250B88 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02250B8C
    .word    0x04001008          @ 02250B90 | HW: Engine B display regs
    .word    0x0400000A          @ 02250B94 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02250B98  [arm]  addr=0x02250B98 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250B98:
    .arm
    push     {r3, r4, r5, lr}         @ 02250B98 38402de9
    mov      r5, #0                   @ 02250B9C 0050a0e3
    mov      r4, #0x15                @ 02250BA0 1540a0e3
    mov      r1, r5                   @ 02250BA4 0510a0e1
    mov      r2, r4                   @ 02250BA8 0420a0e1
    mov      r0, #2                   @ 02250BAC 0200a0e3
    mov      r3, #8                   @ 02250BB0 0830a0e3
    bl       display_0225AFD8         @ 02250BB4 072900eb
    mov      r0, r5                   @ 02250BB8 0500a0e1
    mov      r1, r4                   @ 02250BBC 0410a0e1
    bl       gx_disp_layers_on        @ 02250BC0 aa2b00eb
    ldr      r0, [pc, #4]             @ 02250BC4 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250BC8 29d7ffeb
    pop      {r3, r4, r5, pc}         @ 02250BCC 3880bde8
    .word    0x02250BD4          @ 02250BD0 | func pointer -> sub_02250BD4

@ ======================================================================
@ sub_02250BD4  [arm]  addr=0x02250BD4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250BD4:
    .arm
    push     {r3, lr}                 @ 02250BD4 08402de9
    mov      r0, #0                   @ 02250BD8 0000a0e3
    bl       sub_0225AFB4             @ 02250BDC f42800eb
    cmp      r0, #0                   @ 02250BE0 000050e3
    popne    {r3, pc}                 @ 02250BE4 0880bd18
    ldr      r0, [pc, #4]             @ 02250BE8 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250BEC 20d7ffeb
    pop      {r3, pc}                 @ 02250BF0 0880bde8
    .word    0x02250BF8          @ 02250BF4 | func pointer -> sub_02250BF8

@ ======================================================================
@ sub_02250BF8  [arm]  addr=0x02250BF8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02250CC8, thunk_02250C08
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250BF8:
    .arm
    push     {r3, lr}                 @ 02250BF8 08402de9
    bl       sub_02250CC8             @ 02250BFC 310000eb
    bl       thunk_02250C08           @ 02250C00 000000eb
    pop      {r3, pc}                 @ 02250C04 0880bde8

@ ======================================================================
@ thunk_02250C08  [arm]  addr=0x02250C08 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02250C08:
    .arm
    bx       lr                       @ 02250C08 1eff2fe1

@ ======================================================================
@ display_02250C0C  [arm]  addr=0x02250C0C size=0x44  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250C0C:
    .arm
    push     {r3, r4, r5, lr}         @ 02250C0C 38402de9
    mov      r5, #3                   @ 02250C10 0350a0e3
    mov      r1, #1                   @ 02250C14 0110a0e3
    mov      r4, #8                   @ 02250C18 0840a0e3
    mov      r0, r5                   @ 02250C1C 0500a0e1
    mov      r2, r1                   @ 02250C20 0120a0e1
    mov      r3, r4                   @ 02250C24 0430a0e1
    bl       display_0225AFD8         @ 02250C28 ea2800eb
    mov      r0, r5                   @ 02250C2C 0500a0e1
    mov      r3, r4                   @ 02250C30 0430a0e1
    mov      r1, #0                   @ 02250C34 0010a0e3
    mov      r2, #0x15                @ 02250C38 1520a0e3
    bl       display_0225AFD8         @ 02250C3C e52800eb
    ldr      r0, [pc, #4]             @ 02250C40 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250C44 0ad7ffeb
    pop      {r3, r4, r5, pc}         @ 02250C48 3880bde8
    .word    0x02250C50          @ 02250C4C | func pointer -> sub_02250C50

@ ======================================================================
@ sub_02250C50  [arm]  addr=0x02250C50 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246884, sub_022468C0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250C50:
    .arm
    push     {r3, r4, r5, lr}         @ 02250C50 38402de9
    mov      r5, #1                   @ 02250C54 0150a0e3
    mov      r0, r5                   @ 02250C58 0500a0e1
    bl       sub_0225AFB4             @ 02250C5C d42800eb
    cmp      r0, #0                   @ 02250C60 000050e3
    popne    {r3, r4, r5, pc}         @ 02250C64 3880bd18
    mov      r4, #0                   @ 02250C68 0040a0e3
    mov      r0, r4                   @ 02250C6C 0400a0e1
    bl       sub_0225AFB4             @ 02250C70 cf2800eb
    cmp      r0, #0                   @ 02250C74 000050e3
    popne    {r3, r4, r5, pc}         @ 02250C78 3880bd18
    mov      r0, r4                   @ 02250C7C 0400a0e1
    bl       sub_0225B6DC             @ 02250C80 952a00eb
    bl       sub_02242B88             @ 02250C84 bfc7ffeb
    mov      r0, r5                   @ 02250C88 0500a0e1
    mov      r1, r5                   @ 02250C8C 0510a0e1
    bl       gx_disp_layers_off       @ 02250C90 8b2b00eb
    mov      r0, r4                   @ 02250C94 0400a0e1
    mov      r1, #0x15                @ 02250C98 1510a0e3
    bl       gx_disp_layers_off       @ 02250C9C 882b00eb
    mov      r0, r4                   @ 02250CA0 0400a0e1
    mov      r1, r4                   @ 02250CA4 0410a0e1
    bl       sub_02246884             @ 02250CA8 f5d6ffeb
    mov      r0, r4                   @ 02250CAC 0400a0e1
    mov      r1, r5                   @ 02250CB0 0510a0e1
    bl       sub_022468C0             @ 02250CB4 01d7ffeb
    ldr      r0, [pc, #4]             @ 02250CB8 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250CBC ecd6ffeb
    pop      {r3, r4, r5, pc}         @ 02250CC0 3880bde8
    .word    0x02253240          @ 02250CC4 | func pointer -> sub_02253240

@ ======================================================================
@ sub_02250CC8  [arm]  addr=0x02250CC8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250CC8:
    .arm
    push     {r3, lr}                 @ 02250CC8 08402de9
    ldr      r1, [pc, #0x20]          @ 02250CCC 20109fe5
    ldrb     r0, [r1]                 @ 02250CD0 0000d1e5
    add      r0, r0, #1               @ 02250CD4 010080e2
    and      r2, r0, #0xff            @ 02250CD8 ff2000e2
    strb     r0, [r1]                 @ 02250CDC 0000c1e5
    cmp      r2, #0x78                @ 02250CE0 780052e3
    poplo    {r3, pc}                 @ 02250CE4 0880bd38
    ldr      r0, [pc, #8]             @ 02250CE8 08009fe5 | func pointer
    bl       thunk_02246874           @ 02250CEC e0d6ffeb
    pop      {r3, pc}                 @ 02250CF0 0880bde8
    .word    0x02264000          @ 02250CF4
    .word    0x02250C0C          @ 02250CF8 | func pointer -> display_02250C0C

@ ======================================================================
@ sub_02250CFC  [arm]  addr=0x02250CFC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250CFC:
    .arm
    ldr      r0, [pc, #0x14]          @ 02250CFC 14009fe5
    ldrh     r0, [r0]                 @ 02250D00 b000d0e1
    and      r0, r0, #0x8000          @ 02250D04 020900e2
    asrs     r0, r0, #0xf             @ 02250D08 c007b0e1
    movne    r0, #1                   @ 02250D0C 0100a013
    moveq    r0, #0                   @ 02250D10 0000a003
    bx       lr                       @ 02250D14 1eff2fe1
    .word    0x02FFFFA8          @ 02250D18

@ ======================================================================
@ sub_02250D1C  [arm]  addr=0x02250D1C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02250D78, sub_02243124, display_02242AB0, sub_02242C64, sub_02242CEC, sub_02242270, sub_022559E0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250D1C:
    .arm
    push     {r4, lr}                 @ 02250D1C 10402de9
    ldr      r0, [pc, #0x48]          @ 02250D20 48009fe5
    mov      r4, #0                   @ 02250D24 0040a0e3
    strb     r4, [r0]                 @ 02250D28 0040c0e5
    bl       display_02250D78         @ 02250D2C 110000eb
    bl       sub_02243124             @ 02250D30 fbc8ffeb
    mov      r0, #0x37                @ 02250D34 3700a0e3
    mov      r2, r4                   @ 02250D38 0420a0e1
    sub      r1, r0, #0x38            @ 02250D3C 381040e2
    bl       display_02242AB0         @ 02250D40 5ac7ffeb
    mov      r0, #2                   @ 02250D44 0200a0e3
    bl       sub_02242C64             @ 02250D48 c5c7ffeb
    mov      r0, #0x24                @ 02250D4C 2400a0e3
    bl       sub_02242CEC             @ 02250D50 e5c7ffeb
    mov      r0, r4                   @ 02250D54 0400a0e1
    bl       sub_02242270             @ 02250D58 44c5ffeb
    mov      r0, #0xb                 @ 02250D5C 0b00a0e3
    bl       sub_022559E0             @ 02250D60 1e1300eb
    ldr      r0, [pc, #8]             @ 02250D64 08009fe5 | func pointer
    bl       thunk_02246874           @ 02250D68 c1d6ffeb
    pop      {r4, pc}                 @ 02250D6C 1080bde8
    .word    0x02264004          @ 02250D70
    .word    0x02250E20          @ 02250D74 | func pointer -> display_02250E20

@ ======================================================================
@ display_02250D78  [arm]  addr=0x02250D78 size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02250D78:
    .arm
    push     {r3, lr}                 @ 02250D78 08402de9
    ldr      r0, [pc, #0x7c]          @ 02250D7C 7c009fe5 | string "char/jbBgStep3.ncg.l"
    ldr      r1, [pc, #0x7c]          @ 02250D80 7c109fe5 | func pointer
    bl       sub_02242C24             @ 02250D84 a6c7ffeb
    ldr      r0, [pc, #0x78]          @ 02250D88 78009fe5 | string "char/ybBgStep3.ncl.l"
    ldr      r1, [pc, #0x78]          @ 02250D8C 78109fe5 | func pointer
    bl       sub_02242C24             @ 02250D90 a3c7ffeb
    ldr      r0, [pc, #0x74]          @ 02250D94 74009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x74]          @ 02250D98 74109fe5 | func pointer
    bl       sub_02242C24             @ 02250D9C a0c7ffeb
    ldr      r3, [pc, #0x70]          @ 02250DA0 70309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 02250DA4 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02250DA8 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02250DAC 012a43e2
    bic      r0, r0, #3               @ 02250DB0 0300c0e3
    orr      r0, r0, #3               @ 02250DB4 030080e3
    strh     r0, [r3]                 @ 02250DB8 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02250DBC b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02250DC0 0300c0e3
    orr      r0, r0, #3               @ 02250DC4 030080e3
    strh     r0, [r3, #2]             @ 02250DC8 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02250DCC b000d2e1
    bic      r0, r0, #3               @ 02250DD0 0300c0e3
    orr      r0, r0, #3               @ 02250DD4 030080e3
    strh     r0, [r2]                 @ 02250DD8 b000c2e1
    ldrh     r0, [r1]                 @ 02250DDC b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250DE0 0300c0e3
    orr      r0, r0, #3               @ 02250DE4 030080e3
    strh     r0, [r1]                 @ 02250DE8 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02250DEC b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02250DF0 0300c0e3
    orr      r0, r0, #3               @ 02250DF4 030080e3
    strh     r0, [r1, #2]             @ 02250DF8 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02250DFC 0880bde8
    .word    0x02261090          @ 02250E00 | ptr to string "char/jbBgStep3.ncg.l"
    .word    0x02002C80          @ 02250E04
    .word    0x022610A8          @ 02250E08 | ptr to string "char/ybBgStep3.ncl.l"
    .word    0x02002440          @ 02250E0C
    .word    0x022610C0          @ 02250E10 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02250E14
    .word    0x04001008          @ 02250E18 | HW: Engine B display regs
    .word    0x0400000A          @ 02250E1C | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02250E20  [arm]  addr=0x02250E20 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250E20:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02250E20 f0412de9
    mov      r7, #1                   @ 02250E24 0170a0e3
    mov      r8, #2                   @ 02250E28 0280a0e3
    mov      r6, #8                   @ 02250E2C 0860a0e3
    mov      r0, r8                   @ 02250E30 0800a0e1
    mov      r1, r7                   @ 02250E34 0710a0e1
    mov      r2, r7                   @ 02250E38 0720a0e1
    mov      r3, r6                   @ 02250E3C 0630a0e1
    bl       display_0225AFD8         @ 02250E40 642800eb
    mov      r5, #0                   @ 02250E44 0050a0e3
    mov      r4, #0x15                @ 02250E48 1540a0e3
    mov      r0, r8                   @ 02250E4C 0800a0e1
    mov      r1, r5                   @ 02250E50 0510a0e1
    mov      r2, r4                   @ 02250E54 0420a0e1
    mov      r3, r6                   @ 02250E58 0630a0e1
    bl       display_0225AFD8         @ 02250E5C 5d2800eb
    mov      r0, r7                   @ 02250E60 0700a0e1
    mov      r1, r7                   @ 02250E64 0710a0e1
    bl       gx_disp_layers_on        @ 02250E68 002b00eb
    mov      r0, r5                   @ 02250E6C 0500a0e1
    mov      r1, r4                   @ 02250E70 0410a0e1
    bl       gx_disp_layers_on        @ 02250E74 fd2a00eb
    ldr      r0, [pc, #4]             @ 02250E78 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250E7C 7cd6ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02250E80 f081bde8
    .word    0x02250E88          @ 02250E84 | func pointer -> sub_02250E88

@ ======================================================================
@ sub_02250E88  [arm]  addr=0x02250E88 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02246EBC, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250E88:
    .arm
    push     {r4, lr}                 @ 02250E88 10402de9
    mov      r4, #1                   @ 02250E8C 0140a0e3
    mov      r0, r4                   @ 02250E90 0400a0e1
    bl       sub_0225AFB4             @ 02250E94 462800eb
    cmp      r0, #0                   @ 02250E98 000050e3
    popne    {r4, pc}                 @ 02250E9C 1080bd18
    mov      r0, #0                   @ 02250EA0 0000a0e3
    bl       sub_0225AFB4             @ 02250EA4 422800eb
    cmp      r0, #0                   @ 02250EA8 000050e3
    popne    {r4, pc}                 @ 02250EAC 1080bd18
    bl       sub_02246EBC             @ 02250EB0 01d8ffeb
    mov      r0, r4                   @ 02250EB4 0400a0e1
    bl       sub_02242CB4             @ 02250EB8 7dc7ffeb
    ldr      r0, [pc, #4]             @ 02250EBC 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250EC0 6bd6ffeb
    pop      {r4, pc}                 @ 02250EC4 1080bde8
    .word    0x02250ECC          @ 02250EC8 | func pointer -> sub_02250ECC

@ ======================================================================
@ sub_02250ECC  [arm]  addr=0x02250ECC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250ECC:
    .arm
    push     {r3, lr}                 @ 02250ECC 08402de9
    bl       sub_02242564             @ 02250ED0 a3c5ffeb
    cmn      r0, #2                   @ 02250ED4 020070e3
    popeq    {r3, pc}                 @ 02250ED8 0880bd08
    bl       sub_022425D4             @ 02250EDC bcc5ffeb
    ldr      r0, [pc, #4]             @ 02250EE0 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250EE4 62d6ffeb
    pop      {r3, pc}                 @ 02250EE8 0880bde8
    .word    0x02250EF0          @ 02250EEC | func pointer -> sub_02250EF0

@ ======================================================================
@ sub_02250EF0  [arm]  addr=0x02250EF0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022510D8, sub_02250F10, thunk_02250F48, sub_02250F4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250EF0:
    .arm
    push     {r3, lr}                 @ 02250EF0 08402de9
    mov      r0, #0xa                 @ 02250EF4 0a00a0e3
    bl       sub_02005934             @ 02250EF8 8dd2f6eb
    bl       sub_022510D8             @ 02250EFC 750000eb
    bl       sub_02250F10             @ 02250F00 020000eb
    bl       thunk_02250F48           @ 02250F04 0f0000eb
    bl       sub_02250F4C             @ 02250F08 0f0000eb
    pop      {r3, pc}                 @ 02250F0C 0880bde8

@ ======================================================================
@ sub_02250F10  [arm]  addr=0x02250F10 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578, sub_02250CFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250F10:
    .arm
    push     {r3, lr}                 @ 02250F10 08402de9
    mov      r0, #2                   @ 02250F14 0200a0e3
    bl       sub_0225C258             @ 02250F18 ce2c00eb
    cmp      r0, #0                   @ 02250F1C 000050e3
    beq      loc_02250F30             @ 02250F20 0200000a
    mov      r0, #0                   @ 02250F24 0000a0e3
    bl       sub_02242578             @ 02250F28 92c5ffeb
    pop      {r3, pc}                 @ 02250F2C 0880bde8
loc_02250F30:
    bl       sub_02250CFC             @ 02250F30 71ffffeb
    cmp      r0, #0                   @ 02250F34 000050e3
    popeq    {r3, pc}                 @ 02250F38 0880bd08
    mov      r0, #0                   @ 02250F3C 0000a0e3
    bl       sub_02242578             @ 02250F40 8cc5ffeb
    pop      {r3, pc}                 @ 02250F44 0880bde8

@ ======================================================================
@ thunk_02250F48  [arm]  addr=0x02250F48 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02250F48:
    .arm
    bx       lr                       @ 02250F48 1eff2fe1

@ ======================================================================
@ sub_02250F4C  [arm]  addr=0x02250F4C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_02255A48, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02250F4C:
    .arm
    push     {r3, lr}                 @ 02250F4C 08402de9
    bl       sub_02242564             @ 02250F50 83c5ffeb
    cmp      r0, #0                   @ 02250F54 000050e3
    popne    {r3, pc}                 @ 02250F58 0880bd18
    bl       sub_02255A48             @ 02250F5C b91200eb
    mov      r0, #7                   @ 02250F60 0700a0e3
    bl       sub_022559E0             @ 02250F64 9d1200eb
    ldr      r0, [pc, #4]             @ 02250F68 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250F6C 40d6ffeb
    pop      {r3, pc}                 @ 02250F70 0880bde8
    .word    0x02250F78          @ 02250F74 | func pointer -> sub_02250F78

@ ======================================================================
@ sub_02250F78  [arm]  addr=0x02250F78 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02250F78:
    .arm
    push     {r3, lr}                 @ 02250F78 08402de9
    bl       sub_022425EC             @ 02250F7C 9ac5ffeb
    mov      r0, #8                   @ 02250F80 0800a0e3
    bl       sub_0225B1C4             @ 02250F84 8e2800eb
    ldr      r0, [pc, #4]             @ 02250F88 04009fe5 | func pointer
    bl       thunk_02246874           @ 02250F8C 38d6ffeb
    pop      {r3, pc}                 @ 02250F90 0880bde8
    .word    0x02250F98          @ 02250F94 | func pointer -> display_02250F98

@ ======================================================================
@ display_02250F98  [arm]  addr=0x02250F98 size=0x74  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02250F98:
    .arm
    push     {r3, lr}                 @ 02250F98 08402de9
    mov      r0, #1                   @ 02250F9C 0100a0e3
    bl       sub_0225AFB4             @ 02250FA0 032800eb
    cmp      r0, #0                   @ 02250FA4 000050e3
    popne    {r3, pc}                 @ 02250FA8 0880bd18
    ldr      r0, [pc, #0x50]          @ 02250FAC 50009fe5
    ldrb     r0, [r0]                 @ 02250FB0 0000d0e5
    cmp      r0, #0                   @ 02250FB4 000050e3
    bne      loc_02250FC0             @ 02250FB8 0000001a
    bl       sub_02242534             @ 02250FBC 5cc5ffeb
loc_02250FC0:
    ldr      r0, [pc, #0x3c]          @ 02250FC0 3c009fe5
    ldrb     r0, [r0]                 @ 02250FC4 0000d0e5
    cmp      r0, #0                   @ 02250FC8 000050e3
    bne      loc_02250FE4             @ 02250FCC 0400001a
    mov      r1, #1                   @ 02250FD0 0110a0e3
    mov      r2, r1                   @ 02250FD4 0120a0e1
    mov      r0, #3                   @ 02250FD8 0300a0e3
    mov      r3, #8                   @ 02250FDC 0830a0e3
    bl       display_0225AFD8         @ 02250FE0 fc2700eb
loc_02250FE4:
    mov      r0, #3                   @ 02250FE4 0300a0e3
    mov      r1, #0                   @ 02250FE8 0010a0e3
    mov      r2, #0x14                @ 02250FEC 1420a0e3
    mov      r3, #8                   @ 02250FF0 0830a0e3
    bl       display_0225AFD8         @ 02250FF4 f72700eb
    ldr      r0, [pc, #8]             @ 02250FF8 08009fe5 | func pointer
    bl       thunk_02246874           @ 02250FFC 1cd6ffeb
    pop      {r3, pc}                 @ 02251000 0880bde8
    .word    0x02264004          @ 02251004
    .word    0x0225100C          @ 02251008 | func pointer -> sub_0225100C

@ ======================================================================
@ sub_0225100C  [arm]  addr=0x0225100C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_0224233C, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246F28, sub_02246884 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225100C:
    .arm
    push     {r4, lr}                 @ 0225100C 10402de9
    mov      r0, #0                   @ 02251010 0000a0e3
    bl       sub_0225AFB4             @ 02251014 e62700eb
    cmp      r0, #0                   @ 02251018 000050e3
    popne    {r4, pc}                 @ 0225101C 1080bd18
    ldr      r0, [pc, #0xa4]          @ 02251020 a4009fe5
    ldrb     r0, [r0]                 @ 02251024 0000d0e5
    cmp      r0, #0                   @ 02251028 000050e3
    bne      loc_02251040             @ 0225102C 0300001a
    mov      r0, #1                   @ 02251030 0100a0e3
    bl       sub_0225AFB4             @ 02251034 de2700eb
    cmp      r0, #0                   @ 02251038 000050e3
    popne    {r4, pc}                 @ 0225103C 1080bd18
loc_02251040:
    bl       sub_022425A8             @ 02251040 58c5ffeb
    cmp      r0, #0                   @ 02251044 000050e3
    popeq    {r4, pc}                 @ 02251048 1080bd08
    bl       sub_0224233C             @ 0225104C bac4ffeb
    mov      r0, #0                   @ 02251050 0000a0e3
    bl       sub_0225B6DC             @ 02251054 a02900eb
    ldr      r0, [pc, #0x6c]          @ 02251058 6c009fe5
    ldrb     r0, [r0]                 @ 0225105C 0000d0e5
    cmp      r0, #0                   @ 02251060 000050e3
    bne      loc_02251078             @ 02251064 0300001a
    bl       sub_02242B88             @ 02251068 c6c6ffeb
    mov      r0, #1                   @ 0225106C 0100a0e3
    mov      r1, r0                   @ 02251070 0010a0e1
    bl       gx_disp_layers_off       @ 02251074 922a00eb
loc_02251078:
    mov      r4, #0                   @ 02251078 0040a0e3
    mov      r0, r4                   @ 0225107C 0400a0e1
    mov      r1, #0x15                @ 02251080 1510a0e3
    bl       gx_disp_layers_off       @ 02251084 8e2a00eb
    ldr      r0, [pc, #0x3c]          @ 02251088 3c009fe5
    ldrb     r0, [r0]                 @ 0225108C 0000d0e5
    cmp      r0, #0                   @ 02251090 000050e3
    bne      loc_022510B4             @ 02251094 0600001a
    bl       sub_02246F28             @ 02251098 a2d7ffeb
    mov      r0, #2                   @ 0225109C 0200a0e3
    mov      r1, #1                   @ 022510A0 0110a0e3
    bl       sub_02246884             @ 022510A4 f6d5ffeb
    ldr      r0, [pc, #0x20]          @ 022510A8 20009fe5 | func pointer
    bl       thunk_02246874           @ 022510AC f0d5ffeb
    pop      {r4, pc}                 @ 022510B0 1080bde8
loc_022510B4:
    mov      r0, r4                   @ 022510B4 0400a0e1
    mov      r1, r4                   @ 022510B8 0410a0e1
    bl       sub_02246884             @ 022510BC f0d5ffeb
    ldr      r0, [pc, #0xc]           @ 022510C0 0c009fe5 | func pointer
    bl       thunk_02246874           @ 022510C4 ead5ffeb
    pop      {r4, pc}                 @ 022510C8 1080bde8
    .word    0x02264004          @ 022510CC
    .word    0x022523CC          @ 022510D0 | func pointer -> sub_022523CC
    .word    0x0225026C          @ 022510D4 | func pointer -> sub_0225026C

@ ======================================================================
@ sub_022510D8  [arm]  addr=0x022510D8 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02246F4C, thunk_02246874, sub_02255A48, sub_022559E0, thunk_02256C3C, sub_022425EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022510D8:
    .arm
    push     {r3, r4, lr}             @ 022510D8 18402de9
    sub      sp, sp, #4               @ 022510DC 04d04de2
    bl       sub_02246F4C             @ 022510E0 99d7ffeb
    cmp      r0, #1                   @ 022510E4 010050e3
    beq      loc_022510FC             @ 022510E8 0300000a
    cmp      r0, #4                   @ 022510EC 040050e3
    beq      loc_02251118             @ 022510F0 0800000a
    add      sp, sp, #4               @ 022510F4 04d08de2
    pop      {r3, r4, pc}             @ 022510F8 1880bde8
loc_022510FC:
    ldr      r1, [pc, #0x58]          @ 022510FC 58109fe5
    mov      r2, #1                   @ 02251100 0120a0e3
    ldr      r0, [pc, #0x54]          @ 02251104 54009fe5 | func pointer
    strb     r2, [r1]                 @ 02251108 0020c1e5
    bl       thunk_02246874           @ 0225110C d8d5ffeb
    add      sp, sp, #4               @ 02251110 04d08de2
    pop      {r3, r4, pc}             @ 02251114 1880bde8
loc_02251118:
    ldr      r0, [pc, #0x3c]          @ 02251118 3c009fe5
    mov      r4, #0                   @ 0225111C 0040a0e3
    strb     r4, [r0]                 @ 02251120 0040c0e5
    bl       sub_02255A48             @ 02251124 471200eb
    mov      r0, #9                   @ 02251128 0900a0e3
    bl       sub_022559E0             @ 0225112C 2b1200eb
    mov      r1, #1                   @ 02251130 0110a0e3
    mov      r2, r1                   @ 02251134 0120a0e1
    sub      r3, r1, #2               @ 02251138 023041e2
    mov      r0, #0xd                 @ 0225113C 0d00a0e3
    str      r4, [sp]                 @ 02251140 00408de5
    bl       thunk_02256C3C           @ 02251144 bc1600eb
    bl       sub_022425EC             @ 02251148 27c5ffeb
    ldr      r0, [pc, #0x10]          @ 0225114C 10009fe5 | func pointer
    bl       thunk_02246874           @ 02251150 c7d5ffeb
    add      sp, sp, #4               @ 02251154 04d08de2
    pop      {r3, r4, pc}             @ 02251158 1880bde8
    .word    0x02264004          @ 0225115C
    .word    0x02250F78          @ 02251160 | func pointer -> sub_02250F78
    .word    0x02251168          @ 02251164 | func pointer -> sub_02251168

@ ======================================================================
@ sub_02251168  [arm]  addr=0x02251168 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251168:
    .arm
    push     {r3, lr}                 @ 02251168 08402de9
    bl       sub_02256F9C             @ 0225116C 8a1700eb
    cmp      r0, #0                   @ 02251170 000050e3
    popne    {r3, pc}                 @ 02251174 0880bd18
    mov      r0, #6                   @ 02251178 0600a0e3
    bl       sub_022559E0             @ 0225117C 171200eb
    bl       sub_02256F58             @ 02251180 741700eb
    ldr      r0, [pc, #4]             @ 02251184 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251188 b9d5ffeb
    pop      {r3, pc}                 @ 0225118C 0880bde8
    .word    0x02251194          @ 02251190 | func pointer -> sub_02251194

@ ======================================================================
@ sub_02251194  [arm]  addr=0x02251194 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251194:
    .arm
    push     {r3, lr}                 @ 02251194 08402de9
    bl       sub_02256FB0             @ 02251198 841700eb
    cmp      r0, #0                   @ 0225119C 000050e3
    popne    {r3, pc}                 @ 022511A0 0880bd18
    ldr      r0, [pc, #4]             @ 022511A4 04009fe5 | func pointer
    bl       thunk_02246874           @ 022511A8 b1d5ffeb
    pop      {r3, pc}                 @ 022511AC 0880bde8
    .word    0x02250F78          @ 022511B0 | func pointer -> sub_02250F78

@ ======================================================================
@ sub_022511B4  [arm]  addr=0x022511B4 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02251220, display_02242AB0, sub_02243124, sub_02242C64, sub_02242CEC, sub_02242270, sub_02254954, sub_022549B8 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_022511B4:
    .arm
    push     {r3, r4, r5, lr}         @ 022511B4 38402de9
    ldr      r0, [pc, #0x58]          @ 022511B8 58009fe5
    mov      r5, #0                   @ 022511BC 0050a0e3
    strh     r5, [r0, #2]             @ 022511C0 b250c0e1
    strb     r5, [r0]                 @ 022511C4 0050c0e5
    bl       display_02251220         @ 022511C8 140000eb
    mov      r4, #0x33                @ 022511CC 3340a0e3
    mov      r0, r4                   @ 022511D0 0400a0e1
    mov      r2, r5                   @ 022511D4 0520a0e1
    sub      r1, r4, #0x34            @ 022511D8 341044e2
    bl       display_02242AB0         @ 022511DC 33c6ffeb
    bl       sub_02243124             @ 022511E0 cfc7ffeb
    mov      r0, #2                   @ 022511E4 0200a0e3
    bl       sub_02242C64             @ 022511E8 9dc6ffeb
    mov      r0, r4                   @ 022511EC 0400a0e1
    bl       sub_02242CEC             @ 022511F0 bdc6ffeb
    mov      r0, r5                   @ 022511F4 0500a0e1
    bl       sub_02242270             @ 022511F8 1cc4ffeb
    bl       sub_02254954             @ 022511FC d40d00eb
    bl       sub_022549B8             @ 02251200 ec0d00eb
    mov      r0, #0xa                 @ 02251204 0a00a0e3
    bl       sub_022559E0             @ 02251208 f41100eb
    ldr      r0, [pc, #8]             @ 0225120C 08009fe5 | func pointer
    bl       thunk_02246874           @ 02251210 97d5ffeb
    pop      {r3, r4, r5, pc}         @ 02251214 3880bde8
    .word    0x02264008          @ 02251218
    .word    0x022512C8          @ 0225121C | func pointer -> display_022512C8

@ ======================================================================
@ display_02251220  [arm]  addr=0x02251220 size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02251220:
    .arm
    push     {r3, lr}                 @ 02251220 08402de9
    ldr      r0, [pc, #0x7c]          @ 02251224 7c009fe5 | string "char/jbBgStep3.ncg.l"
    ldr      r1, [pc, #0x7c]          @ 02251228 7c109fe5 | func pointer
    bl       sub_02242C24             @ 0225122C 7cc6ffeb
    ldr      r0, [pc, #0x78]          @ 02251230 78009fe5 | string "char/ybBgStep3.ncl.l"
    ldr      r1, [pc, #0x78]          @ 02251234 78109fe5 | func pointer
    bl       sub_02242C24             @ 02251238 79c6ffeb
    ldr      r0, [pc, #0x74]          @ 0225123C 74009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x74]          @ 02251240 74109fe5 | func pointer
    bl       sub_02242C24             @ 02251244 76c6ffeb
    ldr      r3, [pc, #0x70]          @ 02251248 70309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 0225124C 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02251250 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02251254 012a43e2
    bic      r0, r0, #3               @ 02251258 0300c0e3
    orr      r0, r0, #3               @ 0225125C 030080e3
    strh     r0, [r3]                 @ 02251260 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02251264 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02251268 0300c0e3
    orr      r0, r0, #3               @ 0225126C 030080e3
    strh     r0, [r3, #2]             @ 02251270 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02251274 b000d2e1
    bic      r0, r0, #3               @ 02251278 0300c0e3
    orr      r0, r0, #3               @ 0225127C 030080e3
    strh     r0, [r2]                 @ 02251280 b000c2e1
    ldrh     r0, [r1]                 @ 02251284 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02251288 0300c0e3
    orr      r0, r0, #3               @ 0225128C 030080e3
    strh     r0, [r1]                 @ 02251290 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02251294 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02251298 0300c0e3
    orr      r0, r0, #3               @ 0225129C 030080e3
    strh     r0, [r1, #2]             @ 022512A0 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 022512A4 0880bde8
    .word    0x022610D4          @ 022512A8 | ptr to string "char/jbBgStep3.ncg.l"
    .word    0x02002C80          @ 022512AC
    .word    0x022610EC          @ 022512B0 | ptr to string "char/ybBgStep3.ncl.l"
    .word    0x02002440          @ 022512B4
    .word    0x02261104          @ 022512B8 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 022512BC
    .word    0x04001008          @ 022512C0 | HW: Engine B display regs
    .word    0x0400000A          @ 022512C4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_022512C8  [arm]  addr=0x022512C8 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022512C8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 022512C8 f0412de9
    mov      r7, #1                   @ 022512CC 0170a0e3
    mov      r8, #2                   @ 022512D0 0280a0e3
    mov      r6, #8                   @ 022512D4 0860a0e3
    mov      r0, r8                   @ 022512D8 0800a0e1
    mov      r1, r7                   @ 022512DC 0710a0e1
    mov      r2, r7                   @ 022512E0 0720a0e1
    mov      r3, r6                   @ 022512E4 0630a0e1
    bl       display_0225AFD8         @ 022512E8 3a2700eb
    mov      r5, #0                   @ 022512EC 0050a0e3
    mov      r4, #0x15                @ 022512F0 1540a0e3
    mov      r0, r8                   @ 022512F4 0800a0e1
    mov      r1, r5                   @ 022512F8 0510a0e1
    mov      r2, r4                   @ 022512FC 0420a0e1
    mov      r3, r6                   @ 02251300 0630a0e1
    bl       display_0225AFD8         @ 02251304 332700eb
    mov      r0, r7                   @ 02251308 0700a0e1
    mov      r1, r7                   @ 0225130C 0710a0e1
    bl       gx_disp_layers_on        @ 02251310 d62900eb
    mov      r0, r5                   @ 02251314 0500a0e1
    mov      r1, r4                   @ 02251318 0410a0e1
    bl       gx_disp_layers_on        @ 0225131C d32900eb
    ldr      r0, [pc, #4]             @ 02251320 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251324 52d5ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02251328 f081bde8
    .word    0x02251330          @ 0225132C | func pointer -> sub_02251330

@ ======================================================================
@ sub_02251330  [arm]  addr=0x02251330 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251330:
    .arm
    push     {r4, lr}                 @ 02251330 10402de9
    mov      r4, #1                   @ 02251334 0140a0e3
    mov      r0, r4                   @ 02251338 0400a0e1
    bl       sub_0225AFB4             @ 0225133C 1c2700eb
    cmp      r0, #0                   @ 02251340 000050e3
    popne    {r4, pc}                 @ 02251344 1080bd18
    mov      r0, #0                   @ 02251348 0000a0e3
    bl       sub_0225AFB4             @ 0225134C 182700eb
    cmp      r0, #0                   @ 02251350 000050e3
    popne    {r4, pc}                 @ 02251354 1080bd18
    mov      r0, r4                   @ 02251358 0400a0e1
    bl       sub_02242CB4             @ 0225135C 54c6ffeb
    ldr      r0, [pc, #4]             @ 02251360 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251364 42d5ffeb
    pop      {r4, pc}                 @ 02251368 1080bde8
    .word    0x02251370          @ 0225136C | func pointer -> sub_02251370

@ ======================================================================
@ sub_02251370  [arm]  addr=0x02251370 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251370:
    .arm
    push     {r3, lr}                 @ 02251370 08402de9
    bl       sub_02242564             @ 02251374 7ac4ffeb
    cmn      r0, #2                   @ 02251378 020070e3
    popeq    {r3, pc}                 @ 0225137C 0880bd08
    bl       sub_022425D4             @ 02251380 93c4ffeb
    ldr      r0, [pc, #4]             @ 02251384 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251388 39d5ffeb
    pop      {r3, pc}                 @ 0225138C 0880bde8
    .word    0x02251394          @ 02251390 | func pointer -> sub_02251394

@ ======================================================================
@ sub_02251394  [arm]  addr=0x02251394 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022514D4, thunk_022514F8, sub_022514FC, sub_022513AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251394:
    .arm
    push     {r3, lr}                 @ 02251394 08402de9
    bl       sub_022514D4             @ 02251398 4d0000eb
    bl       thunk_022514F8           @ 0225139C 550000eb
    bl       sub_022514FC             @ 022513A0 550000eb
    bl       sub_022513AC             @ 022513A4 000000eb
    pop      {r3, pc}                 @ 022513A8 0880bde8

@ ======================================================================
@ sub_022513AC  [arm]  addr=0x022513AC size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02255A48, sub_02254B48, thunk_02256C3C, sub_022559E0, sub_022425EC, thunk_02246874, sub_02251458
@   - Called from 1 known site(s)
@ ======================================================================
sub_022513AC:
    .arm
    push     {r4, lr}                 @ 022513AC 10402de9
    sub      sp, sp, #8               @ 022513B0 08d04de2
    ldr      r4, [pc, #0x10c]         @ 022513B4 0c419fe5
    ldrh     r0, [r4, #2]             @ 022513B8 b200d4e1
    add      r0, r0, #1               @ 022513BC 010080e2
    strh     r0, [r4, #2]             @ 022513C0 b200c4e1
    ldrh     r0, [r4, #2]             @ 022513C4 b200d4e1
    cmp      r0, #0x12c               @ 022513C8 4b0f50e3
    addlo    sp, sp, #8               @ 022513CC 08d08d32
    poplo    {r4, pc}                 @ 022513D0 1080bd38
    bl       sub_02255A48             @ 022513D4 9b1100eb
    add      r0, sp, #4               @ 022513D8 04008de2
    bl       sub_02254B48             @ 022513DC d90d00eb
    cmp      r0, #0                   @ 022513E0 000050e3
    bne      loc_02251428             @ 022513E4 0f00001a
    mov      r1, #1                   @ 022513E8 0110a0e3
    mov      r0, #2                   @ 022513EC 0200a0e3
    strb     r0, [r4]                 @ 022513F0 0000c4e5
    mov      r4, #0                   @ 022513F4 0040a0e3
    mov      r2, r1                   @ 022513F8 0120a0e1
    sub      r3, r1, #2               @ 022513FC 023041e2
    mov      r0, #0xf                 @ 02251400 0f00a0e3
    str      r4, [sp]                 @ 02251404 00408de5
    bl       thunk_02256C3C           @ 02251408 0b1600eb
    mov      r0, #0x12                @ 0225140C 1200a0e3
    bl       sub_022559E0             @ 02251410 721100eb
    bl       sub_022425EC             @ 02251414 74c4ffeb
    ldr      r0, [pc, #0xac]          @ 02251418 ac009fe5 | func pointer
    bl       thunk_02246874           @ 0225141C 14d5ffeb
    add      sp, sp, #8               @ 02251420 08d08de2
    pop      {r4, pc}                 @ 02251424 1080bde8
loc_02251428:
    cmp      r0, #0                   @ 02251428 000050e3
    mov      r3, #0                   @ 0225142C 0030a0e3
    ble      sub_02251458             @ 02251430 080000da
    ldr      r4, [sp, #4]             @ 02251434 04409de5
    mov      r1, #0x2a                @ 02251438 2a10a0e3

@ ======================================================================
@ sub_0225143C  [arm]  addr=0x0225143C size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225143C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225143C:
    .arm
    mla      r2, r3, r1, r4           @ 0225143C 934122e0
    ldrb     r2, [r2, #0x28]          @ 02251440 2820d2e5
    cmp      r2, #2                   @ 02251444 020052e3
    bne      sub_02251458             @ 02251448 0200001a
    add      r3, r3, #1               @ 0225144C 013083e2
    cmp      r3, r0                   @ 02251450 000053e1
    blt      sub_0225143C             @ 02251454 f8ffffba

@ ======================================================================
@ sub_02251458  [arm]  addr=0x02251458 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02256C3C, sub_022559E0, sub_022425EC, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251458:
    .arm
    cmp      r3, r0                   @ 02251458 000053e1
    bne      loc_022514A4             @ 0225145C 1000001a
    ldr      r0, [pc, #0x60]          @ 02251460 60009fe5
    mov      r1, #1                   @ 02251464 0110a0e3
    mov      r3, #3                   @ 02251468 0330a0e3
    strb     r3, [r0]                 @ 0225146C 0030c0e5
    mov      r4, #0                   @ 02251470 0040a0e3
    mov      r2, r1                   @ 02251474 0120a0e1
    sub      r3, r1, #2               @ 02251478 023041e2
    mov      r0, #0xe                 @ 0225147C 0e00a0e3
    str      r4, [sp]                 @ 02251480 00408de5
    bl       thunk_02256C3C           @ 02251484 ec1500eb
    mov      r0, #0x12                @ 02251488 1200a0e3
    bl       sub_022559E0             @ 0225148C 531100eb
    bl       sub_022425EC             @ 02251490 55c4ffeb
    ldr      r0, [pc, #0x30]          @ 02251494 30009fe5 | func pointer
    bl       thunk_02246874           @ 02251498 f5d4ffeb
    add      sp, sp, #8               @ 0225149C 08d08de2
    pop      {r4, pc}                 @ 022514A0 1080bde8
loc_022514A4:
    ldr      r1, [pc, #0x1c]          @ 022514A4 1c109fe5
    mov      r2, #1                   @ 022514A8 0120a0e3
    mov      r0, #0xf                 @ 022514AC 0f00a0e3
    strb     r2, [r1]                 @ 022514B0 0020c1e5
    bl       sub_022559E0             @ 022514B4 491100eb
    ldr      r0, [pc, #0x10]          @ 022514B8 10009fe5 | func pointer
    bl       thunk_02246874           @ 022514BC ecd4ffeb
    add      sp, sp, #8               @ 022514C0 08d08de2
    pop      {r4, pc}                 @ 022514C4 1080bde8
    .word    0x02264008          @ 022514C8
    .word    0x02251678          @ 022514CC | func pointer -> sub_02251678
    .word    0x02251528          @ 022514D0 | func pointer -> sub_02251528

@ ======================================================================
@ sub_022514D4  [arm]  addr=0x022514D4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02255A48, sub_02242578
@   - Called from 1 known site(s)
@ ======================================================================
sub_022514D4:
    .arm
    push     {r3, lr}                 @ 022514D4 08402de9
    mov      r0, #2                   @ 022514D8 0200a0e3
    bl       sub_0225C258             @ 022514DC 5d2b00eb
    cmp      r0, #0                   @ 022514E0 000050e3
    popeq    {r3, pc}                 @ 022514E4 0880bd08
    bl       sub_02255A48             @ 022514E8 561100eb
    mov      r0, #0                   @ 022514EC 0000a0e3
    bl       sub_02242578             @ 022514F0 20c4ffeb
    pop      {r3, pc}                 @ 022514F4 0880bde8

@ ======================================================================
@ thunk_022514F8  [arm]  addr=0x022514F8 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_022514F8:
    .arm
    bx       lr                       @ 022514F8 1eff2fe1

@ ======================================================================
@ sub_022514FC  [arm]  addr=0x022514FC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_02255A48, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_022514FC:
    .arm
    push     {r3, lr}                 @ 022514FC 08402de9
    bl       sub_02242564             @ 02251500 17c4ffeb
    cmp      r0, #0                   @ 02251504 000050e3
    popne    {r3, pc}                 @ 02251508 0880bd18
    bl       sub_02255A48             @ 0225150C 4d1100eb
    mov      r0, #7                   @ 02251510 0700a0e3
    bl       sub_022559E0             @ 02251514 311100eb
    ldr      r0, [pc, #4]             @ 02251518 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225151C d4d4ffeb
    pop      {r3, pc}                 @ 02251520 0880bde8
    .word    0x02251528          @ 02251524 | func pointer -> sub_02251528

@ ======================================================================
@ sub_02251528  [arm]  addr=0x02251528 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251528:
    .arm
    push     {r3, lr}                 @ 02251528 08402de9
    bl       sub_022425EC             @ 0225152C 2ec4ffeb
    mov      r0, #8                   @ 02251530 0800a0e3
    bl       sub_0225B1C4             @ 02251534 222700eb
    ldr      r0, [pc, #4]             @ 02251538 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225153C ccd4ffeb
    pop      {r3, pc}                 @ 02251540 0880bde8
    .word    0x02251548          @ 02251544 | func pointer -> display_02251548

@ ======================================================================
@ display_02251548  [arm]  addr=0x02251548 size=0x5C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02251548:
    .arm
    push     {r4, r5, r6, lr}         @ 02251548 70402de9
    mov      r6, #1                   @ 0225154C 0160a0e3
    mov      r0, r6                   @ 02251550 0600a0e1
    bl       sub_0225AFB4             @ 02251554 962600eb
    cmp      r0, #0                   @ 02251558 000050e3
    popne    {r4, r5, r6, pc}         @ 0225155C 7080bd18
    bl       sub_02242534             @ 02251560 f3c3ffeb
    mov      r5, #3                   @ 02251564 0350a0e3
    mov      r4, #8                   @ 02251568 0840a0e3
    mov      r0, r5                   @ 0225156C 0500a0e1
    mov      r1, r6                   @ 02251570 0610a0e1
    mov      r2, r6                   @ 02251574 0620a0e1
    mov      r3, r4                   @ 02251578 0430a0e1
    bl       display_0225AFD8         @ 0225157C 952600eb
    mov      r0, r5                   @ 02251580 0500a0e1
    mov      r3, r4                   @ 02251584 0430a0e1
    mov      r1, #0                   @ 02251588 0010a0e3
    mov      r2, #0x15                @ 0225158C 1520a0e3
    bl       display_0225AFD8         @ 02251590 902600eb
    ldr      r0, [pc, #4]             @ 02251594 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251598 b5d4ffeb
    pop      {r4, r5, r6, pc}         @ 0225159C 7080bde8
    .word    0x022515A4          @ 022515A0 | func pointer -> sub_022515A4

@ ======================================================================
@ sub_022515A4  [arm]  addr=0x022515A4 size=0xD4  category=unknown
@   - Contains a loop
@   - Calls: sub_0225AFB4, sub_022425A8, memcpy_02254AB4, sub_0224233C, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02254984 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_022515A4:
    .arm
    push     {r3, r4, r5, lr}         @ 022515A4 38402de9
    mov      r0, #1                   @ 022515A8 0100a0e3
    bl       sub_0225AFB4             @ 022515AC 802600eb
    cmp      r0, #0                   @ 022515B0 000050e3
    popne    {r3, r4, r5, pc}         @ 022515B4 3880bd18
    mov      r0, #0                   @ 022515B8 0000a0e3
    bl       sub_0225AFB4             @ 022515BC 7c2600eb
    cmp      r0, #0                   @ 022515C0 000050e3
    popne    {r3, r4, r5, pc}         @ 022515C4 3880bd18
    bl       sub_022425A8             @ 022515C8 f6c3ffeb
    cmp      r0, #0                   @ 022515CC 000050e3
    popeq    {r3, r4, r5, pc}         @ 022515D0 3880bd08
loc_022515D4:
    bl       memcpy_02254AB4          @ 022515D4 360d00eb
    cmp      r0, #0                   @ 022515D8 000050e3
    beq      loc_022515D4             @ 022515DC fcffff0a
    bl       sub_0224233C             @ 022515E0 55c3ffeb
    mov      r5, #0                   @ 022515E4 0050a0e3
    mov      r0, r5                   @ 022515E8 0500a0e1
    bl       sub_0225B6DC             @ 022515EC 3a2800eb
    bl       sub_02242B88             @ 022515F0 64c5ffeb
    mov      r4, #1                   @ 022515F4 0140a0e3
    mov      r0, r4                   @ 022515F8 0400a0e1
    mov      r1, r4                   @ 022515FC 0410a0e1
    bl       gx_disp_layers_off       @ 02251600 2f2900eb
    mov      r0, r5                   @ 02251604 0500a0e1
    mov      r1, #0x15                @ 02251608 1510a0e3
    bl       gx_disp_layers_off       @ 0225160C 2c2900eb
    ldr      r0, [pc, #0x54]          @ 02251610 54009fe5
    ldrb     r0, [r0]                 @ 02251614 0000d0e5
    cmp      r0, #1                   @ 02251618 010050e3
    beq      loc_02251648             @ 0225161C 0900000a
    bl       sub_02254984             @ 02251620 d70c00eb
    bl       sub_02254E38             @ 02251624 030e00eb
    ldrb     r0, [r0, #0xf4]          @ 02251628 f400d0e5
    bl       sub_02255240             @ 0225162C 030f00eb
    mov      r1, r4                   @ 02251630 0410a0e1
    mov      r0, #2                   @ 02251634 0200a0e3
    bl       sub_02246884             @ 02251638 91d4ffeb
    ldr      r0, [pc, #0x2c]          @ 0225163C 2c009fe5 | func pointer
    bl       thunk_02246874           @ 02251640 8bd4ffeb
    pop      {r3, r4, r5, pc}         @ 02251644 3880bde8
loc_02251648:
    mov      r0, r5                   @ 02251648 0500a0e1
    mov      r1, r4                   @ 0225164C 0410a0e1
    bl       sub_02246884             @ 02251650 8bd4ffeb
    mov      r0, r5                   @ 02251654 0500a0e1
    mov      r1, r5                   @ 02251658 0510a0e1
    bl       sub_022468C0             @ 0225165C 97d4ffeb
    ldr      r0, [pc, #0xc]           @ 02251660 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02251664 82d4ffeb
    pop      {r3, r4, r5, pc}         @ 02251668 3880bde8
    .word    0x02264008          @ 0225166C
    .word    0x022523CC          @ 02251670 | func pointer -> sub_022523CC
    .word    0x0224AB08          @ 02251674 | func pointer -> sub_0224AB08

@ ======================================================================
@ sub_02251678  [arm]  addr=0x02251678 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251678:
    .arm
    push     {r3, lr}                 @ 02251678 08402de9
    bl       sub_02256F9C             @ 0225167C 461600eb
    cmp      r0, #0                   @ 02251680 000050e3
    popne    {r3, pc}                 @ 02251684 0880bd18
    mov      r0, #6                   @ 02251688 0600a0e3
    bl       sub_022559E0             @ 0225168C d31000eb
    bl       sub_02256F58             @ 02251690 301600eb
    ldr      r0, [pc, #4]             @ 02251694 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251698 75d4ffeb
    pop      {r3, pc}                 @ 0225169C 0880bde8
    .word    0x022516A4          @ 022516A0 | func pointer -> sub_022516A4

@ ======================================================================
@ sub_022516A4  [arm]  addr=0x022516A4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022516A4:
    .arm
    push     {r3, lr}                 @ 022516A4 08402de9
    bl       sub_02256FB0             @ 022516A8 401600eb
    cmp      r0, #0                   @ 022516AC 000050e3
    popne    {r3, pc}                 @ 022516B0 0880bd18
    ldr      r0, [pc, #4]             @ 022516B4 04009fe5 | func pointer
    bl       thunk_02246874           @ 022516B8 6dd4ffeb
    pop      {r3, pc}                 @ 022516BC 0880bde8
    .word    0x02251528          @ 022516C0 | func pointer -> sub_02251528

@ ======================================================================
@ sub_022516C4  [arm]  addr=0x022516C4 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48, display_02251724, sub_022430C4, display_02242AB0, sub_02242C64, sub_0225182C, sub_02251EA0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022516C4:
    .arm
    push     {r4, lr}                 @ 022516C4 10402de9
    mov      r0, #0x20                @ 022516C8 2000a0e3
    mov      r1, #4                   @ 022516CC 0410a0e3
    bl       sub_0225BE48             @ 022516D0 dc2900eb
    ldr      r1, [pc, #0x40]          @ 022516D4 40109fe5
    mov      r4, #0                   @ 022516D8 0040a0e3
    str      r0, [r1, #4]             @ 022516DC 040081e5
    strb     r4, [r0, #0x1d]          @ 022516E0 1d40c0e5
    bl       display_02251724         @ 022516E4 0e0000eb
    mov      r0, #1                   @ 022516E8 0100a0e3
    bl       sub_022430C4             @ 022516EC 74c6ffeb
    mov      r0, #0x2f                @ 022516F0 2f00a0e3
    mov      r2, r4                   @ 022516F4 0420a0e1
    sub      r1, r0, #0x30            @ 022516F8 301040e2
    bl       display_02242AB0         @ 022516FC ebc4ffeb
    mov      r0, r4                   @ 02251700 0400a0e1
    bl       sub_02242C64             @ 02251704 56c5ffeb
    bl       sub_0225182C             @ 02251708 470000eb
    bl       sub_02251EA0             @ 0225170C e30100eb
    ldr      r0, [pc, #8]             @ 02251710 08009fe5 | func pointer
    bl       thunk_02246874           @ 02251714 56d4ffeb
    pop      {r4, pc}                 @ 02251718 1080bde8
    .word    0x0226400C          @ 0225171C
    .word    0x02251934          @ 02251720 | func pointer -> display_02251934

@ ======================================================================
@ display_02251724  [arm]  addr=0x02251724 size=0x108  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/ybBgStep11.ncl.l" | "char/ybObjWay.ncl.l" | "char/jbBgStep1.ncg.l"
@   - Contains a loop
@   - Calls: sub_02242C24, sub_02242BC0, sub_0225A59C, gx_disp_layers_on
@   - Called from 1 known site(s)
@ ======================================================================
display_02251724:
    .arm
    push     {r3, lr}                 @ 02251724 08402de9
    sub      sp, sp, #0x18            @ 02251728 18d04de2
    ldr      ip, [pc, #0xc8]          @ 0225172C c8c09fe5 | string "char/ybBgStep11.ncl.l"
    add      r3, sp, #0               @ 02251730 00308de2
    mov      r2, #0xb                 @ 02251734 0b20a0e3
loc_02251738:
    ldrb     r0, [ip, #1]             @ 02251738 0100dce5
    ldrb     r1, [ip], #2             @ 0225173C 0210dce4
    subs     r2, r2, #1               @ 02251740 012052e2
    strb     r0, [r3, #1]             @ 02251744 0100c3e5
    strb     r1, [r3], #2             @ 02251748 0210c3e4
    bne      loc_02251738             @ 0225174C f9ffff1a
    ldr      r0, [pc, #0xa8]          @ 02251750 a8009fe5 | string "char/ybObjWay.ncl.l"
    ldr      r1, [pc, #0xa8]          @ 02251754 a8109fe5 | func pointer
    bl       sub_02242C24             @ 02251758 31c5ffeb
    ldr      r0, [pc, #0xa4]          @ 0225175C a4009fe5 | string "char/jbBgStep1.ncg.l"
    ldr      r1, [pc, #0xa4]          @ 02251760 a4109fe5 | func pointer
    bl       sub_02242C24             @ 02251764 2ec5ffeb
    ldr      r0, [pc, #0xa0]          @ 02251768 a0009fe5 | string "char/jbBgStep1.ncl.l"
    ldr      r1, [pc, #0xa0]          @ 0225176C a0109fe5 | func pointer
    bl       sub_02242C24             @ 02251770 2bc5ffeb
    ldr      r0, [pc, #0x9c]          @ 02251774 9c009fe5 | string "char/jb2Ap.nsc.l"
    ldr      r1, [pc, #0x9c]          @ 02251778 9c109fe5 | func pointer
    bl       sub_02242C24             @ 0225177C 28c5ffeb
    add      r0, sp, #0               @ 02251780 00008de2
    bl       sub_02242BC0             @ 02251784 0dc5ffeb
    mov      r1, #0                   @ 02251788 0010a0e3
    mov      r2, #4                   @ 0225178C 0420a0e3
    bl       sub_0225A59C             @ 02251790 812300eb
    ldr      r2, [pc, #0x84]          @ 02251794 84209fe5
    mov      r1, #0x10                @ 02251798 1010a0e3
    ldr      r2, [r2, #4]             @ 0225179C 042092e5
    str      r0, [r2]                 @ 022517A0 000082e5
    mov      r0, #1                   @ 022517A4 0100a0e3
    bl       gx_disp_layers_on        @ 022517A8 b02800eb
    ldr      r2, [pc, #0x70]          @ 022517AC 70209fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 022517B0 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 022517B4 b000d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 022517B8 0300c0e3
    orr      r0, r0, #3               @ 022517BC 030080e3
    strh     r0, [r2]                 @ 022517C0 b000c2e1 | HW: Engine B display regs
    ldrh     r0, [r2, #2]             @ 022517C4 b200d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 022517C8 0300c0e3
    orr      r0, r0, #3               @ 022517CC 030080e3
    strh     r0, [r2, #2]             @ 022517D0 b200c2e1 | HW: Engine B display regs
    ldrh     r0, [r1]                 @ 022517D4 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022517D8 0300c0e3
    orr      r0, r0, #3               @ 022517DC 030080e3
    strh     r0, [r1]                 @ 022517E0 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 022517E4 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022517E8 0300c0e3
    orr      r0, r0, #3               @ 022517EC 030080e3
    strh     r0, [r1, #2]             @ 022517F0 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      sp, sp, #0x18            @ 022517F4 18d08de2
    pop      {r3, pc}                 @ 022517F8 0880bde8
    .word    0x022601D8          @ 022517FC | ptr to string "char/ybBgStep11.ncl.l"
    .word    0x02261118          @ 02251800 | ptr to string "char/ybObjWay.ncl.l"
    .word    0x02002500          @ 02251804
    .word    0x0226112C          @ 02251808 | ptr to string "char/jbBgStep1.ncg.l"
    .word    0x02002C80          @ 0225180C
    .word    0x02261144          @ 02251810 | ptr to string "char/jbBgStep1.ncl.l"
    .word    0x02002440          @ 02251814
    .word    0x0226115C          @ 02251818 | ptr to string "char/jb2Ap.nsc.l"
    .word    0x02002900          @ 0225181C
    .word    0x0226400C          @ 02251820
    .word    0x04001008          @ 02251824 | HW: Engine B display regs
    .word    0x0400000A          @ 02251828 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ sub_0225182C  [arm]  addr=0x0225182C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225182C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225182C f84f2de9
    mov      sl, #0                   @ 02251830 00a0a0e3
    ldr      r6, [pc, #0xec]          @ 02251834 ec609fe5 | ptr 0x02260148
    ldr      r5, [pc, #0xec]          @ 02251838 ec509fe5 | ptr 0x0226013C
    ldr      r4, [pc, #0xec]          @ 0225183C ec409fe5
    mov      fp, sl                   @ 02251840 0ab0a0e1
    mvn      r7, #0                   @ 02251844 0070e0e3
    mov      r8, #3                   @ 02251848 0380a0e3

@ ======================================================================
@ sub_0225184C  [arm]  addr=0x0225184C size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02255228, sub_0225ADC8, sub_0225AB4C, sub_0225AC24, sub_0225184C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225184C:
    .arm
    mov      r0, sl                   @ 0225184C 0a00a0e1
    bl       sub_02255228             @ 02251850 740e00eb
    mov      sb, r0                   @ 02251854 0090a0e1
    cmp      sb, #0xff                @ 02251858 ff0059e3
    moveq    sb, r8                   @ 0225185C 0890a001
    beq      loc_022518C0             @ 02251860 1600000a
    mov      r0, fp                   @ 02251864 0b00a0e1
    mov      r1, #0x11                @ 02251868 1110a0e3
    mov      r2, #1                   @ 0225186C 0120a0e3
    bl       sub_0225ADC8             @ 02251870 542500eb
    ldr      r1, [r4, #4]             @ 02251874 041094e5
    add      r3, sl, #3               @ 02251878 03308ae2
    lsl      r2, r3, #2               @ 0225187C 0321a0e1
    add      r1, r1, sl, lsl #2       @ 02251880 0a1181e0
    str      r0, [r1, #0x10]          @ 02251884 100081e5
    ldr      r0, [r4, #4]             @ 02251888 040094e5
    add      r3, r6, r3, lsl #2       @ 0225188C 033186e0
    add      r0, r0, sl, lsl #2       @ 02251890 0a0180e0
    ldrh     r2, [r6, r2]             @ 02251894 b22096e1
    ldrh     r3, [r3, #2]             @ 02251898 b230d3e1
    ldr      r0, [r0, #0x10]          @ 0225189C 100090e5
    mov      r1, r7                   @ 022518A0 0710a0e1
    bl       sub_0225AB4C             @ 022518A4 a82400eb
    ldr      r0, [r4, #4]             @ 022518A8 040094e5
    mov      r1, r7                   @ 022518AC 0710a0e1
    add      r0, r0, sl, lsl #2       @ 022518B0 0a0180e0
    ldr      r0, [r0, #0x10]          @ 022518B4 100090e5
    mov      r2, #3                   @ 022518B8 0320a0e3
    bl       sub_0225AC24             @ 022518BC d82400eb
loc_022518C0:
    ldrb     r1, [r5, sb]             @ 022518C0 0910d5e7
    mov      r0, #0                   @ 022518C4 0000a0e3
    mov      r2, #1                   @ 022518C8 0120a0e3
    bl       sub_0225ADC8             @ 022518CC 3d2500eb
    ldr      r1, [r4, #4]             @ 022518D0 041094e5
    lsl      r2, sl, #2               @ 022518D4 0a21a0e1
    add      r1, r1, sl, lsl #2       @ 022518D8 0a1181e0
    str      r0, [r1, #4]             @ 022518DC 040081e5
    ldr      r0, [r4, #4]             @ 022518E0 040094e5
    add      r3, r6, sl, lsl #2       @ 022518E4 0a3186e0
    add      r0, r0, sl, lsl #2       @ 022518E8 0a0180e0
    ldrh     r2, [r6, r2]             @ 022518EC b22096e1
    ldrh     r3, [r3, #2]             @ 022518F0 b230d3e1
    ldr      r0, [r0, #4]             @ 022518F4 040090e5
    mov      r1, r7                   @ 022518F8 0710a0e1
    bl       sub_0225AB4C             @ 022518FC 922400eb
    ldr      r0, [r4, #4]             @ 02251900 040094e5
    mov      r1, r7                   @ 02251904 0710a0e1
    add      r0, r0, sl, lsl #2       @ 02251908 0a0180e0
    ldr      r0, [r0, #4]             @ 0225190C 040090e5
    mov      r2, #3                   @ 02251910 0320a0e3
    bl       sub_0225AC24             @ 02251914 c22400eb
    add      sl, sl, #1               @ 02251918 01a08ae2
    cmp      sl, #3                   @ 0225191C 03005ae3
    blt      sub_0225184C             @ 02251920 c9ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02251924 f88fbde8
    .word    0x02260148          @ 02251928
    .word    0x0226013C          @ 0225192C
    .word    0x0226400C          @ 02251930

@ ======================================================================
@ display_02251934  [arm]  addr=0x02251934 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02251934:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02251934 f0412de9
    mov      r7, #1                   @ 02251938 0170a0e3
    mov      r8, #2                   @ 0225193C 0280a0e3
    mov      r6, #8                   @ 02251940 0860a0e3
    mov      r0, r8                   @ 02251944 0800a0e1
    mov      r1, r7                   @ 02251948 0710a0e1
    mov      r2, r7                   @ 0225194C 0720a0e1
    mov      r3, r6                   @ 02251950 0630a0e1
    bl       display_0225AFD8         @ 02251954 9f2500eb
    mov      r5, #0                   @ 02251958 0050a0e3
    mov      r4, #0x14                @ 0225195C 1440a0e3
    mov      r0, r8                   @ 02251960 0800a0e1
    mov      r1, r5                   @ 02251964 0510a0e1
    mov      r2, r4                   @ 02251968 0420a0e1
    mov      r3, r6                   @ 0225196C 0630a0e1
    bl       display_0225AFD8         @ 02251970 982500eb
    mov      r0, r7                   @ 02251974 0700a0e1
    mov      r1, r7                   @ 02251978 0710a0e1
    bl       gx_disp_layers_on        @ 0225197C 3b2800eb
    mov      r0, r5                   @ 02251980 0500a0e1
    mov      r1, r4                   @ 02251984 0410a0e1
    bl       gx_disp_layers_on        @ 02251988 382800eb
    ldr      r0, [pc, #4]             @ 0225198C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251990 b7d3ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02251994 f081bde8
    .word    0x0225199C          @ 02251998 | func pointer -> sub_0225199C

@ ======================================================================
@ sub_0225199C  [arm]  addr=0x0225199C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225199C:
    .arm
    push     {r4, lr}                 @ 0225199C 10402de9
    mov      r0, #1                   @ 022519A0 0100a0e3
    bl       sub_0225AFB4             @ 022519A4 822500eb
    cmp      r0, #0                   @ 022519A8 000050e3
    popne    {r4, pc}                 @ 022519AC 1080bd18
    mov      r4, #0                   @ 022519B0 0040a0e3
    mov      r0, r4                   @ 022519B4 0400a0e1
    bl       sub_0225AFB4             @ 022519B8 7d2500eb
    cmp      r0, #0                   @ 022519BC 000050e3
    popne    {r4, pc}                 @ 022519C0 1080bd18
    mov      r0, r4                   @ 022519C4 0400a0e1
    bl       sub_02242CB4             @ 022519C8 b9c4ffeb
    ldr      r0, [pc, #4]             @ 022519CC 04009fe5 | func pointer
    bl       thunk_02246874           @ 022519D0 a7d3ffeb
    pop      {r4, pc}                 @ 022519D4 1080bde8
    .word    0x022519DC          @ 022519D8 | func pointer -> sub_022519DC

@ ======================================================================
@ sub_022519DC  [arm]  addr=0x022519DC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022560B8, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022519DC:
    .arm
    push     {r3, lr}                 @ 022519DC 08402de9
    bl       sub_02242564             @ 022519E0 dfc2ffeb
    cmn      r0, #2                   @ 022519E4 020070e3
    popeq    {r3, pc}                 @ 022519E8 0880bd08
    bl       sub_022560B8             @ 022519EC b11100eb
    cmp      r0, #1                   @ 022519F0 010050e3
    popeq    {r3, pc}                 @ 022519F4 0880bd08
    bl       sub_022425D4             @ 022519F8 f5c2ffeb
    ldr      r0, [pc, #4]             @ 022519FC 04009fe5 | func pointer
    bl       thunk_02246874           @ 02251A00 9bd3ffeb
    pop      {r3, pc}                 @ 02251A04 0880bde8
    .word    0x02251A0C          @ 02251A08 | func pointer -> sub_02251A0C

@ ======================================================================
@ sub_02251A0C  [arm]  addr=0x02251A0C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02251A20, thunk_02251B18, sub_02251B1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251A0C:
    .arm
    push     {r3, lr}                 @ 02251A0C 08402de9
    bl       sub_02251A20             @ 02251A10 020000eb
    bl       thunk_02251B18           @ 02251A14 3f0000eb
    bl       sub_02251B1C             @ 02251A18 3f0000eb
    pop      {r3, pc}                 @ 02251A1C 0880bde8

@ ======================================================================
@ sub_02251A20  [arm]  addr=0x02251A20 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251A20:
    .arm
    push     {r3, r4, r5, lr}         @ 02251A20 38402de9
    ldr      r4, [pc, #0xe4]          @ 02251A24 e4409fe5 | ptr 0x02260160
    mov      r5, #0                   @ 02251A28 0050a0e3

@ ======================================================================
@ sub_02251A2C  [arm]  addr=0x02251A2C size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C3A0, sub_02242578, sub_02251EA0, sub_02251A2C, sub_0225C258, sub_0225C298, sub_02251F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251A2C:
    .arm
    add      r0, r4, r5, lsl #3       @ 02251A2C 850184e0
    bl       sub_0225C3A0             @ 02251A30 5a2a00eb
    cmp      r0, #0                   @ 02251A34 000050e3
    beq      loc_02251A54             @ 02251A38 0500000a
    mov      r0, #1                   @ 02251A3C 0100a0e3
    bl       sub_02242578             @ 02251A40 ccc2ffeb
    ldr      r0, [pc, #0xc8]          @ 02251A44 c8009fe5
    strb     r5, [r0]                 @ 02251A48 0050c0e5
    bl       sub_02251EA0             @ 02251A4C 130100eb
    pop      {r3, r4, r5, pc}         @ 02251A50 3880bde8
loc_02251A54:
    add      r5, r5, #1               @ 02251A54 015085e2
    cmp      r5, #7                   @ 02251A58 070055e3
    blo      sub_02251A2C             @ 02251A5C f2ffff3a
    mov      r5, #1                   @ 02251A60 0150a0e3
    mov      r0, r5                   @ 02251A64 0500a0e1
    bl       sub_0225C258             @ 02251A68 fa2900eb
    cmp      r0, #0                   @ 02251A6C 000050e3
    beq      loc_02251A80             @ 02251A70 0200000a
    mov      r0, r5                   @ 02251A74 0500a0e1
    bl       sub_02242578             @ 02251A78 bec2ffeb
    pop      {r3, r4, r5, pc}         @ 02251A7C 3880bde8
loc_02251A80:
    mov      r4, #2                   @ 02251A80 0240a0e3
    mov      r0, r4                   @ 02251A84 0400a0e1
    bl       sub_0225C258             @ 02251A88 f22900eb
    cmp      r0, #0                   @ 02251A8C 000050e3
    beq      loc_02251AA0             @ 02251A90 0200000a
    mov      r0, #0                   @ 02251A94 0000a0e3
    bl       sub_02242578             @ 02251A98 b6c2ffeb
    pop      {r3, r4, r5, pc}         @ 02251A9C 3880bde8
loc_02251AA0:
    mov      r0, #0x40                @ 02251AA0 4000a0e3
    bl       sub_0225C298             @ 02251AA4 fb2900eb
    cmp      r0, #0                   @ 02251AA8 000050e3
    beq      loc_02251ABC             @ 02251AAC 0200000a
    mov      r0, r5                   @ 02251AB0 0500a0e1
    bl       sub_02251F1C             @ 02251AB4 180100eb
    pop      {r3, r4, r5, pc}         @ 02251AB8 3880bde8
loc_02251ABC:
    mov      r0, #0x80                @ 02251ABC 8000a0e3
    bl       sub_0225C298             @ 02251AC0 f42900eb
    cmp      r0, #0                   @ 02251AC4 000050e3
    beq      loc_02251AD8             @ 02251AC8 0200000a
    mov      r0, #3                   @ 02251ACC 0300a0e3
    bl       sub_02251F1C             @ 02251AD0 110100eb
    pop      {r3, r4, r5, pc}         @ 02251AD4 3880bde8
loc_02251AD8:
    mov      r0, #0x20                @ 02251AD8 2000a0e3
    bl       sub_0225C298             @ 02251ADC ed2900eb
    cmp      r0, #0                   @ 02251AE0 000050e3
    beq      loc_02251AF4             @ 02251AE4 0200000a
    mov      r0, #0                   @ 02251AE8 0000a0e3
    bl       sub_02251F1C             @ 02251AEC 0a0100eb
    pop      {r3, r4, r5, pc}         @ 02251AF0 3880bde8
loc_02251AF4:
    mov      r0, #0x10                @ 02251AF4 1000a0e3
    bl       sub_0225C298             @ 02251AF8 e62900eb
    cmp      r0, #0                   @ 02251AFC 000050e3
    popeq    {r3, r4, r5, pc}         @ 02251B00 3880bd08
    mov      r0, r4                   @ 02251B04 0400a0e1
    bl       sub_02251F1C             @ 02251B08 030100eb
    pop      {r3, r4, r5, pc}         @ 02251B0C 3880bde8
    .word    0x02260160          @ 02251B10
    .word    0x0226400C          @ 02251B14

@ ======================================================================
@ thunk_02251B18  [arm]  addr=0x02251B18 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02251B18:
    .arm
    bx       lr                       @ 02251B18 1eff2fe1

@ ======================================================================
@ sub_02251B1C  [arm]  addr=0x02251B1C size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_0224690C, sub_022559E0, sub_022425EC, thunk_02246874, sub_02251C04, sub_02255228, sub_02242594 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251B1C:
    .arm
    push     {r3, r4, r5, lr}         @ 02251B1C 38402de9
    bl       sub_02242564             @ 02251B20 8fc2ffeb
    cmp      r0, #0                   @ 02251B24 000050e3
    beq      loc_02251B38             @ 02251B28 0200000a
    cmp      r0, #1                   @ 02251B2C 010050e3
    beq      loc_02251B7C             @ 02251B30 1100000a
    pop      {r3, r4, r5, pc}         @ 02251B34 3880bde8
loc_02251B38:
    bl       sub_0224690C             @ 02251B38 73d3ffeb
    cmp      r0, #0                   @ 02251B3C 000050e3
    beq      loc_02251B50             @ 02251B40 0200000a
    cmp      r0, #1                   @ 02251B44 010050e3
    beq      loc_02251B6C             @ 02251B48 0700000a
    b        loc_02251C1C             @ 02251B4C 320000ea
loc_02251B50:
    mov      r0, #7                   @ 02251B50 0700a0e3
    bl       sub_022559E0             @ 02251B54 a10f00eb
    ldr      r0, [pc, #0xc8]          @ 02251B58 c8009fe5
    mov      r1, #2                   @ 02251B5C 0210a0e3
    ldr      r0, [r0, #4]             @ 02251B60 040090e5
    strb     r1, [r0, #0x1d]          @ 02251B64 1d10c0e5
    b        loc_02251C1C             @ 02251B68 2b0000ea
loc_02251B6C:
    bl       sub_022425EC             @ 02251B6C 9ec2ffeb
    ldr      r0, [pc, #0xb4]          @ 02251B70 b4009fe5 | func pointer
    bl       thunk_02246874           @ 02251B74 3ed3ffeb
    pop      {r3, r4, r5, pc}         @ 02251B78 3880bde8
loc_02251B7C:
    ldr      r0, [pc, #0xa4]          @ 02251B7C a4009fe5
    mov      r4, #1                   @ 02251B80 0140a0e3
    ldr      r1, [r0, #4]             @ 02251B84 041090e5
    strb     r4, [r1, #0x1d]          @ 02251B88 1d40c1e5
    ldrb     r0, [r0]                 @ 02251B8C 0000d0e5
    cmp      r0, #4                   @ 02251B90 040050e3
    blo      sub_02251C04             @ 02251B94 1a00003a
    sub      r5, r0, #4               @ 02251B98 045040e2
    mov      r0, r5                   @ 02251B9C 0500a0e1
    bl       sub_02255228             @ 02251BA0 a00d00eb
    cmp      r0, #0xff                @ 02251BA4 ff0050e3
    bne      loc_02251BC4             @ 02251BA8 0500001a
    mov      r4, #9                   @ 02251BAC 0940a0e3
    mov      r0, r4                   @ 02251BB0 0400a0e1
    bl       sub_022559E0             @ 02251BB4 890f00eb
    sub      r0, r4, #0xa             @ 02251BB8 0a0044e2
    bl       sub_02242594             @ 02251BBC 74c2ffeb
    pop      {r3, r4, r5, pc}         @ 02251BC0 3880bde8
loc_02251BC4:
    mov      r0, #6                   @ 02251BC4 0600a0e3
    bl       sub_022559E0             @ 02251BC8 840f00eb
    bl       thunk_022468FC           @ 02251BCC 4ad3ffeb
    ldr      r1, [pc, #0x58]          @ 02251BD0 58109fe5 | ptr 0x02260140
    add      ip, r5, #1               @ 02251BD4 01c085e2
    ldrsb    r3, [r1, r0]             @ 02251BD8 d03091e1
    mov      r2, r4                   @ 02251BDC 0420a0e1
    mov      r0, #0x46                @ 02251BE0 4600a0e3
    mov      r1, #0                   @ 02251BE4 0010a0e3
    str      ip, [sp]                 @ 02251BE8 00c08de5
    bl       thunk_02256C3C           @ 02251BEC 121400eb
    bl       sub_022520E0             @ 02251BF0 3a0100eb
    bl       sub_022425EC             @ 02251BF4 7cc2ffeb
    ldr      r0, [pc, #0x34]          @ 02251BF8 34009fe5 | func pointer
    bl       thunk_02246874           @ 02251BFC 1cd3ffeb
    pop      {r3, r4, r5, pc}         @ 02251C00 3880bde8

@ ======================================================================
@ sub_02251C04  [arm]  addr=0x02251C04 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02255240, sub_022559E0, sub_022522F8, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251C04:
    .arm
    cmp      r0, #2                   @ 02251C04 020050e3
    bhi      loc_02251C10             @ 02251C08 0000008a
    bl       sub_02255240             @ 02251C0C 8b0d00eb
loc_02251C10:
    mov      r0, #6                   @ 02251C10 0600a0e3
    bl       sub_022559E0             @ 02251C14 710f00eb
    bl       sub_022522F8             @ 02251C18 b60100eb
loc_02251C1C:
    ldr      r0, [pc, #0x14]          @ 02251C1C 14009fe5 | func pointer
    bl       thunk_02246874           @ 02251C20 13d3ffeb
    pop      {r3, r4, r5, pc}         @ 02251C24 3880bde8
    .word    0x0226400C          @ 02251C28
    .word    0x02247064          @ 02251C2C | func pointer -> display_02247064
    .word    0x02260140          @ 02251C30
    .word    0x02252174          @ 02251C34 | func pointer -> sub_02252174
    .word    0x02251C3C          @ 02251C38 | func pointer -> sub_02251C3C

@ ======================================================================
@ sub_02251C3C  [arm]  addr=0x02251C3C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02255FB4, sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251C3C:
    .arm
    push     {r3, lr}                 @ 02251C3C 08402de9
    ldr      r0, [pc, #0x28]          @ 02251C40 28009fe5
    ldr      r0, [r0, #4]             @ 02251C44 040090e5
    ldrb     r0, [r0, #0x1d]          @ 02251C48 1d00d0e5
    cmp      r0, #2                   @ 02251C4C 020050e3
    bne      loc_02251C58             @ 02251C50 0000001a
    bl       sub_02255FB4             @ 02251C54 d61000eb
loc_02251C58:
    bl       sub_022425EC             @ 02251C58 63c2ffeb
    mov      r0, #8                   @ 02251C5C 0800a0e3
    bl       sub_0225B1C4             @ 02251C60 572500eb
    ldr      r0, [pc, #8]             @ 02251C64 08009fe5 | func pointer
    bl       thunk_02246874           @ 02251C68 01d3ffeb
    pop      {r3, pc}                 @ 02251C6C 0880bde8
    .word    0x0226400C          @ 02251C70
    .word    0x02251C78          @ 02251C74 | func pointer -> sub_02251C78

@ ======================================================================
@ sub_02251C78  [arm]  addr=0x02251C78 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02254E38, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251C78:
    .arm
    push     {r3, r4, r5, lr}         @ 02251C78 38402de9
    mov      r0, #1                   @ 02251C7C 0100a0e3
    bl       sub_0225AFB4             @ 02251C80 cb2400eb
    cmp      r0, #0                   @ 02251C84 000050e3
    popne    {r3, r4, r5, pc}         @ 02251C88 3880bd18
    ldr      r0, [pc, #0x68]          @ 02251C8C 68009fe5
    ldr      r1, [r0, #4]             @ 02251C90 041090e5
    ldrb     r1, [r1, #0x1d]          @ 02251C94 1d10d1e5
    cmp      r1, #1                   @ 02251C98 010051e3
    bne      loc_02251CC0             @ 02251C9C 0700001a
    ldrb     r0, [r0]                 @ 02251CA0 0000d0e5
    cmp      r0, #3                   @ 02251CA4 030050e3
    beq      loc_02251CBC             @ 02251CA8 0300000a
    bl       sub_02254E38             @ 02251CAC 610c00eb
    ldrb     r0, [r0, #0xe7]          @ 02251CB0 e700d0e5
    cmp      r0, #0xff                @ 02251CB4 ff0050e3
    beq      loc_02251CC0             @ 02251CB8 0000000a
loc_02251CBC:
    bl       sub_02242534             @ 02251CBC 1cc2ffeb
loc_02251CC0:
    mov      r5, #3                   @ 02251CC0 0350a0e3
    mov      r1, #1                   @ 02251CC4 0110a0e3
    mov      r4, #8                   @ 02251CC8 0840a0e3
    mov      r0, r5                   @ 02251CCC 0500a0e1
    mov      r2, r1                   @ 02251CD0 0120a0e1
    mov      r3, r4                   @ 02251CD4 0430a0e1
    bl       display_0225AFD8         @ 02251CD8 be2400eb
    mov      r0, r5                   @ 02251CDC 0500a0e1
    mov      r3, r4                   @ 02251CE0 0430a0e1
    mov      r1, #0                   @ 02251CE4 0010a0e3
    mov      r2, #0x14                @ 02251CE8 1420a0e3
    bl       display_0225AFD8         @ 02251CEC b92400eb
    ldr      r0, [pc, #8]             @ 02251CF0 08009fe5 | func pointer
    bl       thunk_02246874           @ 02251CF4 ded2ffeb
    pop      {r3, r4, r5, pc}         @ 02251CF8 3880bde8
    .word    0x0226400C          @ 02251CFC
    .word    0x02251D04          @ 02251D00 | func pointer -> sub_02251D04

@ ======================================================================
@ sub_02251D04  [arm]  addr=0x02251D04 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022564B8, sub_022425A8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02251D04:
    .arm
    push     {r4, r5, r6, lr}         @ 02251D04 70402de9
    mov      r0, #1                   @ 02251D08 0100a0e3
    bl       sub_0225AFB4             @ 02251D0C a82400eb
    cmp      r0, #0                   @ 02251D10 000050e3
    popne    {r4, r5, r6, pc}         @ 02251D14 7080bd18
    mov      r5, #0                   @ 02251D18 0050a0e3
    mov      r0, r5                   @ 02251D1C 0500a0e1
    bl       sub_0225AFB4             @ 02251D20 a32400eb
    cmp      r0, #0                   @ 02251D24 000050e3
    popne    {r4, r5, r6, pc}         @ 02251D28 7080bd18
    bl       sub_022564B8             @ 02251D2C e11100eb
    cmp      r0, #0                   @ 02251D30 000050e3
    popeq    {r4, r5, r6, pc}         @ 02251D34 7080bd08
    bl       sub_022425A8             @ 02251D38 1ac2ffeb
    cmp      r0, #0                   @ 02251D3C 000050e3
    popeq    {r4, r5, r6, pc}         @ 02251D40 7080bd08
    ldr      r4, [pc, #0x134]         @ 02251D44 34419fe5

@ ======================================================================
@ sub_02251D48  [arm]  addr=0x02251D48 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225A994, sub_02251D48
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251D48:
    .arm
    ldr      r0, [r4, #4]             @ 02251D48 040094e5
    add      r0, r0, r5, lsl #2       @ 02251D4C 050180e0
    ldr      r0, [r0, #4]             @ 02251D50 040090e5
    cmp      r0, #0                   @ 02251D54 000050e3
    beq      loc_02251D60             @ 02251D58 0000000a
    bl       sub_0225A994             @ 02251D5C 0c2300eb
loc_02251D60:
    add      r5, r5, #1               @ 02251D60 015085e2
    cmp      r5, #3                   @ 02251D64 030055e3
    blo      sub_02251D48             @ 02251D68 f6ffff3a
    ldr      r4, [pc, #0x10c]         @ 02251D6C 0c419fe5
    mov      r5, #0                   @ 02251D70 0050a0e3

@ ======================================================================
@ sub_02251D74  [arm]  addr=0x02251D74 size=0x12C  category=unknown
@   - References strings: "char/ybObjMain.ncl.l"
@   - Calls: sub_0225A994, sub_02251D74, sub_02242FF8, sub_02242B88, sub_0225A69C, sub_02242C24, gx_disp_layers_off, sub_02246884 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251D74:
    .arm
    ldr      r0, [r4, #4]             @ 02251D74 040094e5
    add      r0, r0, r5, lsl #2       @ 02251D78 050180e0
    ldr      r0, [r0, #0x10]          @ 02251D7C 100090e5
    cmp      r0, #0                   @ 02251D80 000050e3
    beq      loc_02251D8C             @ 02251D84 0000000a
    bl       sub_0225A994             @ 02251D88 012300eb
loc_02251D8C:
    add      r5, r5, #1               @ 02251D8C 015085e2
    cmp      r5, #3                   @ 02251D90 030055e3
    blo      sub_02251D74             @ 02251D94 f6ffff3a
    bl       sub_02242FF8             @ 02251D98 96c4ffeb
    bl       sub_02242B88             @ 02251D9C 79c3ffeb
    ldr      r4, [pc, #0xd8]          @ 02251DA0 d8409fe5
    ldr      r0, [r4, #4]             @ 02251DA4 040094e5
    ldr      r0, [r0]                 @ 02251DA8 000090e5
    bl       sub_0225A69C             @ 02251DAC 3a2200eb
    ldr      r0, [pc, #0xcc]          @ 02251DB0 cc009fe5 | string "char/ybObjMain.ncl.l"
    ldr      r1, [pc, #0xcc]          @ 02251DB4 cc109fe5 | func pointer
    bl       sub_02242C24             @ 02251DB8 99c3ffeb
    mov      r6, #1                   @ 02251DBC 0160a0e3
    mov      r0, r6                   @ 02251DC0 0600a0e1
    mov      r1, r6                   @ 02251DC4 0610a0e1
    bl       gx_disp_layers_off       @ 02251DC8 3d2700eb
    mov      r5, #0                   @ 02251DCC 0050a0e3
    mov      r0, r5                   @ 02251DD0 0500a0e1
    mov      r1, #0x14                @ 02251DD4 1410a0e3
    bl       gx_disp_layers_off       @ 02251DD8 392700eb
    ldr      r0, [r4, #4]             @ 02251DDC 040094e5
    ldrb     r0, [r0, #0x1d]          @ 02251DE0 1d00d0e5
    cmp      r0, #2                   @ 02251DE4 020050e3
    bne      loc_02251E00             @ 02251DE8 0400001a
    mov      r0, r5                   @ 02251DEC 0500a0e1
    mov      r1, r5                   @ 02251DF0 0510a0e1
    bl       sub_02246884             @ 02251DF4 a2d2ffeb
    ldr      r0, [pc, #0x8c]          @ 02251DF8 8c009fe5 | func pointer
    b        loc_02251E70             @ 02251DFC 1b0000ea
loc_02251E00:
    ldrb     r0, [r4]                 @ 02251E00 0000d4e5
    cmp      r0, #3                   @ 02251E04 030050e3
    addls    pc, pc, r0, lsl #2       @ 02251E08 00f18f90
    b        loc_02251E74             @ 02251E0C 180000ea
    .word    0xEA000002          @ 02251E10
    .word    0xEA000001          @ 02251E14
    .word    0xEA000000          @ 02251E18
    .word    0xEA00000F          @ 02251E1C
    .word    0xE1A01005          @ 02251E20
    .word    0xE3A00002          @ 02251E24
    .word    0xEBFFD295          @ 02251E28
    .word    0xEB000C01          @ 02251E2C
    .word    0xE5D000E7          @ 02251E30
    .word    0xE35000FF          @ 02251E34
    .word    0x1A000001          @ 02251E38
    .word    0xE59F004C          @ 02251E3C
    .word    0xEA00000A          @ 02251E40
    .word    0xE1A00005          @ 02251E44
    .word    0xE1A01005          @ 02251E48
    .word    0xEBFFD29B          @ 02251E4C
    .word    0xE1A00005          @ 02251E50
    .word    0xEBFFF866          @ 02251E54
    .word    0xE59F0034          @ 02251E58
    .word    0xEA000003          @ 02251E5C
    .word    0xE1A01006          @ 02251E60
    .word    0xE3A00002          @ 02251E64
    .word    0xEBFFD285          @ 02251E68
    .word    0xE59F0024          @ 02251E6C
loc_02251E70:
    bl       thunk_02246874           @ 02251E70 7fd2ffeb
loc_02251E74:
    ldr      r0, [pc, #0x20]          @ 02251E74 20009fe5
    bl       sub_0225BE6C             @ 02251E78 fb2700eb
    pop      {r4, r5, r6, pc}         @ 02251E7C 7080bde8
    .word    0x0226400C          @ 02251E80
    .word    0x02261170          @ 02251E84 | ptr to string "char/ybObjMain.ncl.l"
    .word    0x02002500          @ 02251E88
    .word    0x022473B8          @ 02251E8C | func pointer -> sub_022473B8
    .word    0x022523CC          @ 02251E90 | func pointer -> sub_022523CC
    .word    0x0224DD30          @ 02251E94 | func pointer -> sub_0224DD30
    .word    0x022536E0          @ 02251E98 | func pointer -> sub_022536E0
    .word    0x02264010          @ 02251E9C

@ ======================================================================
@ sub_02251EA0  [arm]  addr=0x02251EA0 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242F18, sub_02242E6C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02251EA0:
    .arm
    push     {r3, lr}                 @ 02251EA0 08402de9
    ldr      r0, [pc, #0x5c]          @ 02251EA4 5c009fe5
    ldrb     r2, [r0]                 @ 02251EA8 0020d0e5
    cmp      r2, #4                   @ 02251EAC 040052e3
    bhs      loc_02251EE0             @ 02251EB0 0a00002a
    lsl      ip, r2, #3               @ 02251EB4 82c1a0e1
    ldr      r0, [pc, #0x4c]          @ 02251EB8 4c009fe5 | ptr 0x02260198
    ldr      r1, [pc, #0x4c]          @ 02251EBC 4c109fe5 | ptr 0x0226019C
    ldr      r2, [pc, #0x4c]          @ 02251EC0 4c209fe5 | ptr 0x0226019A
    ldr      r3, [pc, #0x4c]          @ 02251EC4 4c309fe5 | ptr 0x0226019E
    ldrh     r0, [r0, ip]             @ 02251EC8 bc0090e1
    ldrh     r1, [r1, ip]             @ 02251ECC bc1091e1
    ldrh     r2, [r2, ip]             @ 02251ED0 bc2092e1
    ldrh     r3, [r3, ip]             @ 02251ED4 bc3093e1
    bl       sub_02242F18             @ 02251ED8 0ec4ffeb
    pop      {r3, pc}                 @ 02251EDC 0880bde8
loc_02251EE0:
    ldr      r1, [pc, #0x24]          @ 02251EE0 24109fe5 | ptr 0x02260198
    lsl      r3, r2, #3               @ 02251EE4 8231a0e1
    ldr      r2, [pc, #0x20]          @ 02251EE8 20209fe5 | ptr 0x0226019C
    ldr      r0, [pc, #0x20]          @ 02251EEC 20009fe5 | ptr 0x0226019A
    ldrh     r1, [r1, r3]             @ 02251EF0 b31091e1
    ldrh     r2, [r2, r3]             @ 02251EF4 b32092e1
    ldrh     r3, [r0, r3]             @ 02251EF8 b33090e1
    mov      r0, #0                   @ 02251EFC 0000a0e3
    bl       sub_02242E6C             @ 02251F00 d9c3ffeb
    pop      {r3, pc}                 @ 02251F04 0880bde8
    .word    0x0226400C          @ 02251F08
    .word    0x02260198          @ 02251F0C
    .word    0x0226019C          @ 02251F10
    .word    0x0226019A          @ 02251F14
    .word    0x0226019E          @ 02251F18

@ ======================================================================
@ sub_02251F1C  [arm]  addr=0x02251F1C size=0x1C4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022559E0, sub_02251EA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02251F1C:
    .arm
    push     {r4, lr}                 @ 02251F1C 10402de9
    ldr      r2, [pc, #0x1b4]         @ 02251F20 b4219fe5
    mov      r4, #0                   @ 02251F24 0040a0e3
    ldrb     r3, [r2]                 @ 02251F28 0030d2e5
    mov      lr, #3                   @ 02251F2C 03e0a0e3
    mov      r1, #1                   @ 02251F30 0110a0e3
    cmp      r3, #6                   @ 02251F34 060053e3
    addls    pc, pc, r3, lsl #2       @ 02251F38 03f18f90
    b        loc_022520C4             @ 02251F3C 600000ea
    .word    0xEA000005          @ 02251F40
    .word    0xEA000011          @ 02251F44
    .word    0xEA00001D          @ 02251F48
    .word    0xEA00002A          @ 02251F4C
    .word    0xEA000033          @ 02251F50
    .word    0xEA00003F          @ 02251F54
    .word    0xEA00004B          @ 02251F58
    .word    0xE5923004          @ 02251F5C
    .word    0xE3500000          @ 02251F60
    .word    0xE5C3401C          @ 02251F64
    .word    0x03A00002          @ 02251F68
    .word    0x05C20000          @ 02251F6C
    .word    0x0A000053          @ 02251F70
    .word    0xE3500002          @ 02251F74
    .word    0x05C21000          @ 02251F78
    .word    0x0A000050          @ 02251F7C
    .word    0xE3500001          @ 02251F80
    .word    0x05C2E000          @ 02251F84
    .word    0x13A00004          @ 02251F88
    .word    0xEA000018          @ 02251F8C
    .word    0xE5923004          @ 02251F90
    .word    0xE3500000          @ 02251F94
    .word    0xE5C3101C          @ 02251F98
    .word    0x05C24000          @ 02251F9C
    .word    0x0A000047          @ 02251FA0
    .word    0xE3500002          @ 02251FA4
    .word    0x03A00002          @ 02251FA8
    .word    0x05C20000          @ 02251FAC
    .word    0x0A000043          @ 02251FB0
    .word    0xE3500001          @ 02251FB4
    .word    0x05C2E000          @ 02251FB8
    .word    0x13A00005          @ 02251FBC
    .word    0xEA00000B          @ 02251FC0
    .word    0xE5923004          @ 02251FC4
    .word    0xE3A0C002          @ 02251FC8
    .word    0xE5C3C01C          @ 02251FCC
    .word    0xE3500000          @ 02251FD0
    .word    0x05C21000          @ 02251FD4
    .word    0x0A000039          @ 02251FD8
    .word    0xE3500002          @ 02251FDC
    .word    0x05C24000          @ 02251FE0
    .word    0x0A000036          @ 02251FE4
    .word    0xE3500001          @ 02251FE8
    .word    0x05C2E000          @ 02251FEC
    .word    0x13A00006          @ 02251FF0
    .word    0x15C20000          @ 02251FF4
    .word    0xEA000031          @ 02251FF8
    .word    0xE5923004          @ 02251FFC
    .word    0xE3500001          @ 02252000
    .word    0xE5D3C01C          @ 02252004
    .word    0xE28C3004          @ 02252008
    .word    0x05C23000          @ 0225200C
    .word    0x0A00002B          @ 02252010
    .word    0xE3500003          @ 02252014
    .word    0x05C2C000          @ 02252018
    .word    0x11A01004          @ 0225201C
    .word    0xEA000027          @ 02252020
    .word    0xE5923004          @ 02252024
    .word    0xE3500000          @ 02252028
    .word    0xE5C3401C          @ 0225202C
    .word    0x03A00006          @ 02252030
    .word    0x05C20000          @ 02252034
    .word    0x0A000021          @ 02252038
    .word    0xE3500002          @ 0225203C
    .word    0x03A00005          @ 02252040
    .word    0x05C20000          @ 02252044
    .word    0x0A00001D          @ 02252048
    .word    0xE3500001          @ 0225204C
    .word    0x05C24000          @ 02252050
    .word    0xEA000019          @ 02252054
    .word    0xE5923004          @ 02252058
    .word    0xE3500000          @ 0225205C
    .word    0xE5C3101C          @ 02252060
    .word    0x03A00004          @ 02252064
    .word    0x05C20000          @ 02252068
    .word    0x0A000014          @ 0225206C
    .word    0xE3500002          @ 02252070
    .word    0x03A00006          @ 02252074
    .word    0x05C20000          @ 02252078
    .word    0x0A000010          @ 0225207C
    .word    0xE3500001          @ 02252080
    .word    0x05C21000          @ 02252084
    .word    0xEA00000C          @ 02252088
    .word    0xE5923004          @ 0225208C
    .word    0xE3A0C002          @ 02252090
    .word    0xE3500000          @ 02252094
    .word    0xE5C3C01C          @ 02252098
    .word    0x03A00005          @ 0225209C
    .word    0x05C20000          @ 022520A0
    .word    0x0A000006          @ 022520A4
    .word    0xE3500002          @ 022520A8
    .word    0x03A00004          @ 022520AC
    .word    0x05C20000          @ 022520B0
    .word    0x0A000002          @ 022520B4
    .word    0xE3500001          @ 022520B8
    .word    0x05C2C000          @ 022520BC
    .word    0x15C2E000          @ 022520C0
loc_022520C4:
    cmp      r1, #0                   @ 022520C4 000051e3
    popeq    {r4, pc}                 @ 022520C8 1080bd08
    mov      r0, #8                   @ 022520CC 0800a0e3
    bl       sub_022559E0             @ 022520D0 420e00eb
    bl       sub_02251EA0             @ 022520D4 71ffffeb
    pop      {r4, pc}                 @ 022520D8 1080bde8
    .word    0x0226400C          @ 022520DC

@ ======================================================================
@ sub_022520E0  [arm]  addr=0x022520E0 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225AA14, sub_0225AD08, sub_0225AB4C, sub_0225AC24
@   - Called from 1 known site(s)
@ ======================================================================
sub_022520E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022520E0 f8402de9
    ldr      r5, [pc, #0x7c]          @ 022520E4 7c509fe5
    mov      r7, #0                   @ 022520E8 0070a0e3
    ldrb     r2, [r5]                 @ 022520EC 0020d5e5
    ldr      r0, [r5, #4]             @ 022520F0 040095e5
    mov      r1, r7                   @ 022520F4 0710a0e1
    sub      r4, r2, #4               @ 022520F8 044042e2
    add      r0, r0, r4, lsl #2       @ 022520FC 040180e0
    ldr      r0, [r0, #0x10]          @ 02252100 100090e5
    bl       thunk_0225AA14           @ 02252104 422200eb
    mov      r6, #0x32                @ 02252108 3260a0e3
    mov      r2, r0                   @ 0225210C 0020a0e1
    mov      r0, r7                   @ 02252110 0700a0e1
    mov      r1, r6                   @ 02252114 0610a0e1
    bl       sub_0225AD08             @ 02252118 fa2200eb
    add      r2, r4, #3               @ 0225211C 032084e2
    ldr      r0, [r5, #4]             @ 02252120 040095e5
    sub      r6, r6, #0x33            @ 02252124 336046e2
    add      r0, r0, r4, lsl #2       @ 02252128 040180e0
    ldr      r1, [pc, #0x38]          @ 0225212C 38109fe5 | ptr 0x02260148
    ldr      r0, [r0, #0x10]          @ 02252130 100090e5
    lsl      ip, r2, #2               @ 02252134 02c1a0e1
    ldrh     r2, [r1, ip]             @ 02252138 bc2091e1
    mov      r1, r6                   @ 0225213C 0610a0e1
    ldr      r3, [pc, #0x28]          @ 02252140 28309fe5 | ptr 0x0226014A
    ldrh     r3, [r3, ip]             @ 02252144 bc3093e1
    bl       sub_0225AB4C             @ 02252148 7f2200eb
    ldr      r0, [r5, #4]             @ 0225214C 040095e5
    mov      r1, r6                   @ 02252150 0610a0e1
    add      r0, r0, r4, lsl #2       @ 02252154 040180e0
    ldr      r0, [r0, #0x10]          @ 02252158 100090e5
    mov      r2, #3                   @ 0225215C 0320a0e3
    bl       sub_0225AC24             @ 02252160 af2200eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02252164 f880bde8
    .word    0x0226400C          @ 02252168
    .word    0x02260148          @ 0225216C
    .word    0x0226014A          @ 02252170

@ ======================================================================
@ sub_02252174  [arm]  addr=0x02252174 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02255618, thunk_0225AA14, sub_0225AD08, sub_0225AB4C, sub_0225AC24, sub_0225A994 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252174:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02252174 f8402de9
    ldr      r6, [pc, #0x144]         @ 02252178 44619fe5
    ldrb     r0, [r6]                 @ 0225217C 0000d6e5
    sub      r5, r0, #4               @ 02252180 045040e2
    bl       sub_02256F9C             @ 02252184 841300eb
    cmp      r0, #0                   @ 02252188 000050e3
    beq      loc_02252238             @ 0225218C 2900000a
    cmp      r0, #1                   @ 02252190 010050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02252194 f880bd18
    mov      r0, #0xe                 @ 02252198 0e00a0e3
    bl       sub_022559E0             @ 0225219C 0f0e00eb
    mov      r0, r5                   @ 022521A0 0500a0e1
    bl       sub_02255618             @ 022521A4 1b0d00eb
    ldr      r0, [r6, #4]             @ 022521A8 040096e5
    mov      r4, #0                   @ 022521AC 0040a0e3
    add      r0, r0, r5, lsl #2       @ 022521B0 050180e0
    ldr      r0, [r0, #4]             @ 022521B4 040090e5
    mov      r1, r4                   @ 022521B8 0410a0e1
    bl       thunk_0225AA14           @ 022521BC 142200eb
    mov      r2, r0                   @ 022521C0 0020a0e1
    mov      r0, r4                   @ 022521C4 0400a0e1
    mov      r7, #0x56                @ 022521C8 5670a0e3
    mov      r1, r7                   @ 022521CC 0710a0e1
    bl       sub_0225AD08             @ 022521D0 cc2200eb
    sub      r7, r7, #0x57            @ 022521D4 577047e2
    ldr      r0, [r6, #4]             @ 022521D8 040096e5
    lsl      ip, r5, #2               @ 022521DC 05c1a0e1
    add      r0, r0, r5, lsl #2       @ 022521E0 050180e0
    ldr      r0, [r0, #4]             @ 022521E4 040090e5
    mov      r1, r7                   @ 022521E8 0710a0e1
    ldr      r2, [pc, #0xd4]          @ 022521EC d4209fe5 | ptr 0x02260148
    ldr      r3, [pc, #0xd4]          @ 022521F0 d4309fe5 | ptr 0x0226014A
    ldrh     r2, [r2, ip]             @ 022521F4 bc2092e1
    ldrh     r3, [r3, ip]             @ 022521F8 bc3093e1
    bl       sub_0225AB4C             @ 022521FC 522200eb
    mov      r1, r7                   @ 02252200 0710a0e1
    ldr      r0, [r6, #4]             @ 02252204 040096e5
    mov      r2, #3                   @ 02252208 0320a0e3
    add      r0, r0, r5, lsl #2       @ 0225220C 050180e0
    ldr      r0, [r0, #4]             @ 02252210 040090e5
    bl       sub_0225AC24             @ 02252214 822200eb
    ldr      r0, [r6, #4]             @ 02252218 040096e5
    add      r0, r0, r5, lsl #2       @ 0225221C 050180e0
    ldr      r0, [r0, #0x10]          @ 02252220 100090e5
    bl       sub_0225A994             @ 02252224 da2100eb
    ldr      r0, [r6, #4]             @ 02252228 040096e5
    add      r0, r0, r5, lsl #2       @ 0225222C 050180e0
    str      r4, [r0, #0x10]          @ 02252230 104080e5
    b        loc_022522B4             @ 02252234 1e0000ea
loc_02252238:
    mov      r0, #7                   @ 02252238 0700a0e3
    bl       sub_022559E0             @ 0225223C e70d00eb
    ldr      r0, [r6, #4]             @ 02252240 040096e5
    mov      r7, #0                   @ 02252244 0070a0e3
    add      r0, r0, r5, lsl #2       @ 02252248 050180e0
    ldr      r0, [r0, #0x10]          @ 0225224C 100090e5
    mov      r1, r7                   @ 02252250 0710a0e1
    bl       thunk_0225AA14           @ 02252254 ee2100eb
    mov      r4, #0x11                @ 02252258 1140a0e3
    mov      r2, r0                   @ 0225225C 0020a0e1
    mov      r0, r7                   @ 02252260 0700a0e1
    mov      r1, r4                   @ 02252264 0410a0e1
    bl       sub_0225AD08             @ 02252268 a62200eb
    sub      r7, r4, #0x12            @ 0225226C 127044e2
    add      r0, r5, #3               @ 02252270 030085e2
    lsl      r4, r0, #2               @ 02252274 0041a0e1
    ldr      r0, [r6, #4]             @ 02252278 040096e5
    ldr      r2, [pc, #0x44]          @ 0225227C 44209fe5 | ptr 0x02260148
    ldr      r3, [pc, #0x44]          @ 02252280 44309fe5 | ptr 0x0226014A
    add      r0, r0, r5, lsl #2       @ 02252284 050180e0
    ldrh     r2, [r2, r4]             @ 02252288 b42092e1
    ldrh     r3, [r3, r4]             @ 0225228C b43093e1
    ldr      r0, [r0, #0x10]          @ 02252290 100090e5
    mov      r1, r7                   @ 02252294 0710a0e1
    bl       sub_0225AB4C             @ 02252298 2b2200eb
    ldr      r0, [r6, #4]             @ 0225229C 040096e5
    mov      r1, r7                   @ 022522A0 0710a0e1
    add      r0, r0, r5, lsl #2       @ 022522A4 050180e0
    ldr      r0, [r0, #0x10]          @ 022522A8 100090e5
    mov      r2, #3                   @ 022522AC 0320a0e3
    bl       sub_0225AC24             @ 022522B0 5b2200eb
loc_022522B4:
    bl       sub_02256F58             @ 022522B4 271300eb
    ldr      r0, [pc, #0x10]          @ 022522B8 10009fe5 | func pointer
    bl       thunk_02246874           @ 022522BC 6cd1ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 022522C0 f880bde8
    .word    0x0226400C          @ 022522C4
    .word    0x02260148          @ 022522C8
    .word    0x0226014A          @ 022522CC
    .word    0x022522D4          @ 022522D0 | func pointer -> sub_022522D4

@ ======================================================================
@ sub_022522D4  [arm]  addr=0x022522D4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022522D4:
    .arm
    push     {r3, lr}                 @ 022522D4 08402de9
    bl       sub_02256FB0             @ 022522D8 341300eb
    cmp      r0, #0                   @ 022522DC 000050e3
    popne    {r3, pc}                 @ 022522E0 0880bd18
    bl       sub_022425D4             @ 022522E4 bac0ffeb
    ldr      r0, [pc, #4]             @ 022522E8 04009fe5 | func pointer
    bl       thunk_02246874           @ 022522EC 60d1ffeb
    pop      {r3, pc}                 @ 022522F0 0880bde8
    .word    0x02251A0C          @ 022522F4 | func pointer -> sub_02251A0C

@ ======================================================================
@ sub_022522F8  [arm]  addr=0x022522F8 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022541E4, sub_02255228, sub_0225AACC
@   - Called from 1 known site(s)
@ ======================================================================
sub_022522F8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022522F8 f8402de9
    sub      sp, sp, #8               @ 022522FC 08d04de2
    ldr      r1, [pc, #0xb8]          @ 02252300 b8109fe5 | ptr 0x022601D0
    ldr      r0, [pc, #0xb8]          @ 02252304 b8009fe5 | ptr 0x022601D4
    ldrb     r7, [r1]                 @ 02252308 0070d1e5
    ldrb     r6, [r1, #1]             @ 0225230C 0160d1e5
    ldrb     r5, [r1, #2]             @ 02252310 0250d1e5
    ldrb     lr, [r1, #3]             @ 02252314 03e0d1e5
    ldrb     ip, [r0]                 @ 02252318 00c0d0e5
    ldrb     r3, [r0, #1]             @ 0225231C 0130d0e5
    ldrb     r2, [r0, #2]             @ 02252320 0220d0e5
    ldrb     r1, [r0, #3]             @ 02252324 0310d0e5
    ldr      r4, [pc, #0x98]          @ 02252328 98409fe5
    strb     r7, [sp, #4]             @ 0225232C 0470cde5
    ldrb     r0, [r4]                 @ 02252330 0000d4e5
    strb     r1, [sp, #3]             @ 02252334 0310cde5
    strb     r6, [sp, #5]             @ 02252338 0560cde5
    strb     r5, [sp, #6]             @ 0225233C 0650cde5
    strb     lr, [sp, #7]             @ 02252340 07e0cde5
    strb     ip, [sp]                 @ 02252344 00c0cde5
    strb     r3, [sp, #1]             @ 02252348 0130cde5
    strb     r2, [sp, #2]             @ 0225234C 0220cde5
    cmp      r0, #3                   @ 02252350 030050e3
    add      r1, sp, #4               @ 02252354 04108de2
    addhi    sp, sp, #8               @ 02252358 08d08d82
    pophi    {r3, r4, r5, r6, r7, pc} @ 0225235C f880bd88
    ldrb     r1, [r1, r0]             @ 02252360 0010d1e7
    ldr      r0, [r4, #4]             @ 02252364 040094e5
    ldr      r0, [r0]                 @ 02252368 000090e5
    mov      r2, r1                   @ 0225236C 0120a0e1
    bl       sub_022541E4             @ 02252370 9b0700eb
    ldrb     r0, [r4]                 @ 02252374 0000d4e5
    cmp      r0, #3                   @ 02252378 030050e3
    addeq    sp, sp, #8               @ 0225237C 08d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 02252380 f880bd08
    bl       sub_02255228             @ 02252384 a70b00eb
    ldr      r1, [pc, #0x38]          @ 02252388 38109fe5
    cmp      r0, #2                   @ 0225238C 020050e3
    ldrb     r4, [r1]                 @ 02252390 0040d1e5
    ldr      r1, [r1, #4]             @ 02252394 041091e5
    movgt    r0, #3                   @ 02252398 0300a0c3
    add      r2, sp, #0               @ 0225239C 00208de2
    ldrb     r3, [r2, r0]             @ 022523A0 0030d2e7
    add      r0, r1, r4, lsl #2       @ 022523A4 040181e0
    ldr      r0, [r0, #4]             @ 022523A8 040090e5
    mvn      r1, #0                   @ 022523AC 0010e0e3
    mov      r2, #0                   @ 022523B0 0020a0e3
    bl       sub_0225AACC             @ 022523B4 c42100eb
    add      sp, sp, #8               @ 022523B8 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 022523BC f880bde8
    .word    0x022601D0          @ 022523C0
    .word    0x022601D4          @ 022523C4
    .word    0x0226400C          @ 022523C8

@ ======================================================================
@ sub_022523CC  [arm]  addr=0x022523CC size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, thunk_022468FC, display_022524F4, sub_02243124, display_02242AB0, sub_02242C64, sub_02246924, sub_02242F18 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_022523CC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 022523CC f8402de9
    bl       sub_02254E38             @ 022523D0 980a00eb
    ldr      r1, [pc, #0xfc]          @ 022523D4 fc109fe5
    mov      r2, #0                   @ 022523D8 0020a0e3
    strb     r2, [r1, #2]             @ 022523DC 0220c1e5
    ldrsb    r2, [r1]                 @ 022523E0 d020d1e1
    mov      r4, r0                   @ 022523E4 0040a0e1
    cmp      r2, #0                   @ 022523E8 000052e3
    moveq    r0, #1                   @ 022523EC 0100a003
    strbeq   r0, [r1]                 @ 022523F0 0000c105
    bl       thunk_022468FC           @ 022523F4 40d1ffeb
    cmp      r0, #0                   @ 022523F8 000050e3
    beq      loc_02252428             @ 022523FC 0900000a
    ldr      r0, [pc, #0xd0]          @ 02252400 d0009fe5
    ldrsb    r1, [r0, #1]             @ 02252404 d110d0e1
    cmp      r1, #2                   @ 02252408 020051e3
    moveq    r1, #0                   @ 0225240C 0010a003
    strbeq   r1, [r0, #1]             @ 02252410 0110c005
    ldr      r0, [pc, #0xbc]          @ 02252414 bc009fe5
    ldrsb    r1, [r0]                 @ 02252418 d010d0e1
    cmp      r1, #2                   @ 0225241C 020051e3
    moveq    r1, #1                   @ 02252420 0110a003
    strbeq   r1, [r0]                 @ 02252424 0010c005
loc_02252428:
    bl       display_022524F4         @ 02252428 310000eb
    bl       sub_02243124             @ 0225242C 3cc3ffeb
    bl       thunk_022468FC           @ 02252430 31d1ffeb
    mov      r5, r0                   @ 02252434 0050a0e1
    ldrb     r1, [r4, #0xf4]          @ 02252438 f410d4e5
    mov      r0, #0x32                @ 0225243C 3200a0e3
    ldr      r3, [pc, #0x94]          @ 02252440 94309fe5 | ptr 0x022601F4
    add      r2, r1, #1               @ 02252444 012081e2
    ldrsb    r1, [r3, r5]             @ 02252448 d51093e1
    bl       display_02242AB0         @ 0225244C 97c1ffeb
    mov      r7, #1                   @ 02252450 0170a0e3
    mov      r0, r7                   @ 02252454 0700a0e1
    bl       sub_02242C64             @ 02252458 01c2ffeb
    mov      r0, r7                   @ 0225245C 0700a0e1
    bl       sub_02246924             @ 02252460 2fd1ffeb
    mov      r6, r0                   @ 02252464 0060a0e1
    mov      r0, r7                   @ 02252468 0700a0e1
    bl       sub_02246924             @ 0225246C 2cd1ffeb
    mov      r5, r0                   @ 02252470 0050a0e1
    mov      r0, r7                   @ 02252474 0700a0e1
    bl       sub_02246924             @ 02252478 29d1ffeb
    mov      r4, r0                   @ 0225247C 0040a0e1
    mov      r0, r7                   @ 02252480 0700a0e1
    bl       sub_02246924             @ 02252484 26d1ffeb
    mov      r3, r0                   @ 02252488 0030a0e1
    ldr      r1, [pc, #0x4c]          @ 0225248C 4c109fe5 | ptr 0x02260274
    ldr      r0, [pc, #0x40]          @ 02252490 40009fe5
    add      ip, r1, r6, lsl #5       @ 02252494 86c281e0
    ldrsb    lr, [r0, #1]             @ 02252498 d1e0d0e1
    ldr      r1, [pc, #0x40]          @ 0225249C 40109fe5 | ptr 0x02260278
    ldr      r0, [pc, #0x40]          @ 022524A0 40009fe5 | ptr 0x02260276
    add      r1, r1, r5, lsl #5       @ 022524A4 851281e0
    add      r2, r0, r4, lsl #5       @ 022524A8 842280e0
    lsl      r5, lr, #3               @ 022524AC 8e51a0e1
    ldrh     r0, [r5, ip]             @ 022524B0 bc0095e1
    ldrh     r1, [r5, r1]             @ 022524B4 b11095e1
    ldrh     r2, [r5, r2]             @ 022524B8 b22095e1
    ldr      r4, [pc, #0x28]          @ 022524BC 28409fe5 | ptr 0x0226027A
    add      r3, r4, r3, lsl #5       @ 022524C0 833284e0
    ldrh     r3, [r5, r3]             @ 022524C4 b33095e1
    bl       sub_02242F18             @ 022524C8 92c2ffeb
    ldr      r0, [pc, #0x1c]          @ 022524CC 1c009fe5 | func pointer
    bl       thunk_02246874           @ 022524D0 e7d0ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 022524D4 f880bde8
    .word    0x02264014          @ 022524D8
    .word    0x022601F4          @ 022524DC
    .word    0x02260274          @ 022524E0
    .word    0x02260278          @ 022524E4
    .word    0x02260276          @ 022524E8
    .word    0x0226027A          @ 022524EC
    .word    0x022525D8          @ 022524F0 | func pointer -> display_022525D8

@ ======================================================================
@ display_022524F4  [arm]  addr=0x022524F4 size=0xE4  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/ybBgStep21.ncl.l" | "char/jbBgStep2.ncg.l" | "char/ybBgStep2.ncl.l"
@   - Contains a loop
@   - Calls: sub_02242C24, sub_02242BC0, sub_0225A59C
@   - Called from 1 known site(s)
@ ======================================================================
display_022524F4:
    .arm
    push     {r3, lr}                 @ 022524F4 08402de9
    sub      sp, sp, #0x18            @ 022524F8 18d04de2
    ldr      ip, [pc, #0xac]          @ 022524FC acc09fe5 | string "char/ybBgStep21.ncl.l"
    add      r3, sp, #0               @ 02252500 00308de2
    mov      r2, #0xb                 @ 02252504 0b20a0e3
loc_02252508:
    ldrb     r0, [ip, #1]             @ 02252508 0100dce5
    ldrb     r1, [ip], #2             @ 0225250C 0210dce4
    subs     r2, r2, #1               @ 02252510 012052e2
    strb     r0, [r3, #1]             @ 02252514 0100c3e5
    strb     r1, [r3], #2             @ 02252518 0210c3e4
    bne      loc_02252508             @ 0225251C f9ffff1a
    ldr      r0, [pc, #0x8c]          @ 02252520 8c009fe5 | string "char/jbBgStep2.ncg.l"
    ldr      r1, [pc, #0x8c]          @ 02252524 8c109fe5 | func pointer
    bl       sub_02242C24             @ 02252528 bdc1ffeb
    ldr      r0, [pc, #0x88]          @ 0225252C 88009fe5 | string "char/ybBgStep2.ncl.l"
    ldr      r1, [pc, #0x88]          @ 02252530 88109fe5 | func pointer
    bl       sub_02242C24             @ 02252534 bac1ffeb
    ldr      r0, [pc, #0x84]          @ 02252538 84009fe5 | string "char/jb3Way.nsc.l"
    ldr      r1, [pc, #0x84]          @ 0225253C 84109fe5 | func pointer
    bl       sub_02242C24             @ 02252540 b7c1ffeb
    add      r0, sp, #0               @ 02252544 00008de2
    bl       sub_02242BC0             @ 02252548 9cc1ffeb
    mov      r1, #0                   @ 0225254C 0010a0e3
    mov      r2, #4                   @ 02252550 0420a0e3
    bl       sub_0225A59C             @ 02252554 102000eb
    ldr      r1, [pc, #0x6c]          @ 02252558 6c109fe5
    ldr      r2, [pc, #0x6c]          @ 0225255C 6c209fe5 | HW: Engine B display regs
    str      r0, [r1, #4]             @ 02252560 040081e5
    ldrh     r0, [r2]                 @ 02252564 b000d2e1 | HW: Engine B display regs
    ldr      r1, [pc, #0x64]          @ 02252568 64109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0225256C 0300c0e3
    orr      r0, r0, #3               @ 02252570 030080e3
    strh     r0, [r2]                 @ 02252574 b000c2e1 | HW: Engine B display regs
    ldrh     r0, [r2, #2]             @ 02252578 b200d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 0225257C 0300c0e3
    orr      r0, r0, #3               @ 02252580 030080e3
    strh     r0, [r2, #2]             @ 02252584 b200c2e1 | HW: Engine B display regs
    ldrh     r0, [r1]                 @ 02252588 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0225258C 0300c0e3
    orr      r0, r0, #3               @ 02252590 030080e3
    strh     r0, [r1]                 @ 02252594 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02252598 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0225259C 0300c0e3
    orr      r0, r0, #3               @ 022525A0 030080e3
    strh     r0, [r1, #2]             @ 022525A4 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    add      sp, sp, #0x18            @ 022525A8 18d08de2
    pop      {r3, pc}                 @ 022525AC 0880bde8
    .word    0x0226021C          @ 022525B0 | ptr to string "char/ybBgStep21.ncl.l"
    .word    0x02261188          @ 022525B4 | ptr to string "char/jbBgStep2.ncg.l"
    .word    0x02002C80          @ 022525B8
    .word    0x022611A0          @ 022525BC | ptr to string "char/ybBgStep2.ncl.l"
    .word    0x02002440          @ 022525C0
    .word    0x022611B8          @ 022525C4 | ptr to string "char/jb3Way.nsc.l"
    .word    0x02002900          @ 022525C8
    .word    0x02264014          @ 022525CC
    .word    0x04001008          @ 022525D0 | HW: Engine B display regs
    .word    0x0400000A          @ 022525D4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_022525D8  [arm]  addr=0x022525D8 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022525D8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 022525D8 f0412de9
    mov      r7, #1                   @ 022525DC 0170a0e3
    mov      r8, #2                   @ 022525E0 0280a0e3
    mov      r6, #8                   @ 022525E4 0860a0e3
    mov      r0, r8                   @ 022525E8 0800a0e1
    mov      r1, r7                   @ 022525EC 0710a0e1
    mov      r2, r7                   @ 022525F0 0720a0e1
    mov      r3, r6                   @ 022525F4 0630a0e1
    bl       display_0225AFD8         @ 022525F8 762200eb
    mov      r5, #0                   @ 022525FC 0050a0e3
    mov      r4, #0x14                @ 02252600 1440a0e3
    mov      r0, r8                   @ 02252604 0800a0e1
    mov      r1, r5                   @ 02252608 0510a0e1
    mov      r2, r4                   @ 0225260C 0420a0e1
    mov      r3, r6                   @ 02252610 0630a0e1
    bl       display_0225AFD8         @ 02252614 6f2200eb
    mov      r0, r7                   @ 02252618 0700a0e1
    mov      r1, r7                   @ 0225261C 0710a0e1
    bl       gx_disp_layers_on        @ 02252620 122500eb
    mov      r0, r5                   @ 02252624 0500a0e1
    mov      r1, r4                   @ 02252628 0410a0e1
    bl       gx_disp_layers_on        @ 0225262C 0f2500eb
    ldr      r0, [pc, #4]             @ 02252630 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252634 8ed0ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02252638 f081bde8
    .word    0x02252640          @ 0225263C | func pointer -> sub_02252640

@ ======================================================================
@ sub_02252640  [arm]  addr=0x02252640 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252640:
    .arm
    push     {r4, lr}                 @ 02252640 10402de9
    mov      r0, #1                   @ 02252644 0100a0e3
    bl       sub_0225AFB4             @ 02252648 592200eb
    cmp      r0, #0                   @ 0225264C 000050e3
    popne    {r4, pc}                 @ 02252650 1080bd18
    mov      r4, #0                   @ 02252654 0040a0e3
    mov      r0, r4                   @ 02252658 0400a0e1
    bl       sub_0225AFB4             @ 0225265C 542200eb
    cmp      r0, #0                   @ 02252660 000050e3
    popne    {r4, pc}                 @ 02252664 1080bd18
    mov      r0, r4                   @ 02252668 0400a0e1
    bl       sub_02242CB4             @ 0225266C 90c1ffeb
    ldr      r0, [pc, #4]             @ 02252670 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252674 7ed0ffeb
    pop      {r4, pc}                 @ 02252678 1080bde8
    .word    0x02252680          @ 0225267C | func pointer -> sub_02252680

@ ======================================================================
@ sub_02252680  [arm]  addr=0x02252680 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252680:
    .arm
    push     {r3, lr}                 @ 02252680 08402de9
    bl       sub_02242564             @ 02252684 b6bfffeb
    cmn      r0, #2                   @ 02252688 020070e3
    popeq    {r3, pc}                 @ 0225268C 0880bd08
    bl       sub_022425D4             @ 02252690 cfbfffeb
    ldr      r0, [pc, #4]             @ 02252694 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252698 75d0ffeb
    pop      {r3, pc}                 @ 0225269C 0880bde8
    .word    0x022526A4          @ 022526A0 | func pointer -> sub_022526A4

@ ======================================================================
@ sub_022526A4  [arm]  addr=0x022526A4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022526B8, thunk_02252834, sub_02252838
@   - Called from 0 known site(s)
@ ======================================================================
sub_022526A4:
    .arm
    push     {r3, lr}                 @ 022526A4 08402de9
    bl       sub_022526B8             @ 022526A8 020000eb
    bl       thunk_02252834           @ 022526AC 600000eb
    bl       sub_02252838             @ 022526B0 600000eb
    pop      {r3, pc}                 @ 022526B4 0880bde8

@ ======================================================================
@ sub_022526B8  [arm]  addr=0x022526B8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_022526B8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 022526B8 f0412de9
    ldr      r4, [pc, #0x158]         @ 022526BC 58419fe5 | ptr 0x02260234
    mov      r5, #0                   @ 022526C0 0050a0e3
    mov      r7, #1                   @ 022526C4 0170a0e3

@ ======================================================================
@ sub_022526C8  [arm]  addr=0x022526C8 size=0x16C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02246924, sub_0225C3A0, sub_02242578, sub_02242F18, sub_022526C8, sub_0225C258, sub_0225C298, sub_02252A4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_022526C8:
    .arm
    mov      r0, r7                   @ 022526C8 0700a0e1
    bl       sub_02246924             @ 022526CC 94d0ffeb
    add      r0, r4, r0, lsl #5       @ 022526D0 800284e0
    add      r0, r0, r5, lsl #3       @ 022526D4 850180e0
    bl       sub_0225C3A0             @ 022526D8 302700eb
    cmp      r0, #0                   @ 022526DC 000050e3
    beq      loc_02252764             @ 022526E0 1f00000a
    mov      r0, r7                   @ 022526E4 0700a0e1
    bl       sub_02242578             @ 022526E8 a2bfffeb
    ldr      r8, [pc, #0x12c]         @ 022526EC 2c819fe5
    mov      r0, r7                   @ 022526F0 0700a0e1
    strb     r5, [r8, #1]             @ 022526F4 0150c8e5
    bl       sub_02246924             @ 022526F8 89d0ffeb
    mov      r6, r0                   @ 022526FC 0060a0e1
    mov      r0, r7                   @ 02252700 0700a0e1
    bl       sub_02246924             @ 02252704 86d0ffeb
    mov      r5, r0                   @ 02252708 0050a0e1
    mov      r0, r7                   @ 0225270C 0700a0e1
    bl       sub_02246924             @ 02252710 83d0ffeb
    mov      r4, r0                   @ 02252714 0040a0e1
    mov      r0, r7                   @ 02252718 0700a0e1
    bl       sub_02246924             @ 0225271C 80d0ffeb
    ldrsb    r1, [r8, #1]             @ 02252720 d110d8e1
    ldr      r2, [pc, #0xf8]          @ 02252724 f8209fe5 | ptr 0x02260278
    mov      ip, r0                   @ 02252728 00c0a0e1
    lsl      r3, r1, #3               @ 0225272C 8131a0e1
    ldr      r0, [pc, #0xf0]          @ 02252730 f0009fe5 | ptr 0x02260274
    ldr      r1, [pc, #0xf0]          @ 02252734 f0109fe5 | ptr 0x02260276
    add      r5, r2, r5, lsl #5       @ 02252738 855282e0
    add      r2, r1, r4, lsl #5       @ 0225273C 842281e0
    ldr      r4, [pc, #0xe8]          @ 02252740 e8409fe5 | ptr 0x0226027A
    add      r0, r0, r6, lsl #5       @ 02252744 860280e0
    add      r4, r4, ip, lsl #5       @ 02252748 8c4284e0
    ldrh     r0, [r3, r0]             @ 0225274C b00093e1
    ldrh     r1, [r3, r5]             @ 02252750 b51093e1
    ldrh     r2, [r3, r2]             @ 02252754 b22093e1
    ldrh     r3, [r3, r4]             @ 02252758 b43093e1
    bl       sub_02242F18             @ 0225275C edc1ffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02252760 f081bde8
loc_02252764:
    add      r5, r5, #1               @ 02252764 015085e2
    cmp      r5, #4                   @ 02252768 040055e3
    blo      sub_022526C8             @ 0225276C d5ffff3a
    mov      r0, r7                   @ 02252770 0700a0e1
    bl       sub_0225C258             @ 02252774 b72600eb
    cmp      r0, #0                   @ 02252778 000050e3
    beq      loc_0225278C             @ 0225277C 0200000a
    mov      r0, r7                   @ 02252780 0700a0e1
    bl       sub_02242578             @ 02252784 7bbfffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02252788 f081bde8
loc_0225278C:
    mov      r4, #2                   @ 0225278C 0240a0e3
    mov      r0, r4                   @ 02252790 0400a0e1
    bl       sub_0225C258             @ 02252794 af2600eb
    cmp      r0, #0                   @ 02252798 000050e3
    beq      loc_022527AC             @ 0225279C 0200000a
    mov      r0, #0                   @ 022527A0 0000a0e3
    bl       sub_02242578             @ 022527A4 73bfffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 022527A8 f081bde8
loc_022527AC:
    mov      r0, #0x40                @ 022527AC 4000a0e3
    bl       sub_0225C298             @ 022527B0 b82600eb
    cmp      r0, #0                   @ 022527B4 000050e3
    beq      loc_022527C8             @ 022527B8 0200000a
    mov      r0, r7                   @ 022527BC 0700a0e1
    bl       sub_02252A4C             @ 022527C0 a10000eb
    pop      {r4, r5, r6, r7, r8, pc} @ 022527C4 f081bde8
loc_022527C8:
    mov      r0, #0x80                @ 022527C8 8000a0e3
    bl       sub_0225C298             @ 022527CC b12600eb
    cmp      r0, #0                   @ 022527D0 000050e3
    beq      loc_022527E4             @ 022527D4 0200000a
    mov      r0, #3                   @ 022527D8 0300a0e3
    bl       sub_02252A4C             @ 022527DC 9a0000eb
    pop      {r4, r5, r6, r7, r8, pc} @ 022527E0 f081bde8
loc_022527E4:
    mov      r0, #0x20                @ 022527E4 2000a0e3
    bl       sub_0225C298             @ 022527E8 aa2600eb
    cmp      r0, #0                   @ 022527EC 000050e3
    beq      loc_02252800             @ 022527F0 0200000a
    mov      r0, #0                   @ 022527F4 0000a0e3
    bl       sub_02252A4C             @ 022527F8 930000eb
    pop      {r4, r5, r6, r7, r8, pc} @ 022527FC f081bde8
loc_02252800:
    mov      r0, #0x10                @ 02252800 1000a0e3
    bl       sub_0225C298             @ 02252804 a32600eb
    cmp      r0, #0                   @ 02252808 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 0225280C f081bd08
    mov      r0, r4                   @ 02252810 0400a0e1
    bl       sub_02252A4C             @ 02252814 8c0000eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02252818 f081bde8
    .word    0x02260234          @ 0225281C
    .word    0x02264014          @ 02252820
    .word    0x02260278          @ 02252824
    .word    0x02260274          @ 02252828
    .word    0x02260276          @ 0225282C
    .word    0x0226027A          @ 02252830

@ ======================================================================
@ thunk_02252834  [arm]  addr=0x02252834 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02252834:
    .arm
    bx       lr                       @ 02252834 1eff2fe1

@ ======================================================================
@ sub_02252838  [arm]  addr=0x02252838 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022559E0, sub_02252B3C, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02252838:
    .arm
    push     {r3, lr}                 @ 02252838 08402de9
    bl       sub_02242564             @ 0225283C 48bfffeb
    cmp      r0, #0                   @ 02252840 000050e3
    beq      loc_02252854             @ 02252844 0200000a
    cmp      r0, #1                   @ 02252848 010050e3
    beq      loc_02252860             @ 0225284C 0300000a
    pop      {r3, pc}                 @ 02252850 0880bde8
loc_02252854:
    mov      r0, #7                   @ 02252854 0700a0e3
    bl       sub_022559E0             @ 02252858 600c00eb
    b        loc_02252878             @ 0225285C 050000ea
loc_02252860:
    mov      r0, #6                   @ 02252860 0600a0e3
    bl       sub_022559E0             @ 02252864 5d0c00eb
    bl       sub_02252B3C             @ 02252868 b30000eb
    ldr      r0, [pc, #0x10]          @ 0225286C 10009fe5
    mov      r1, #1                   @ 02252870 0110a0e3
    strb     r1, [r0, #2]             @ 02252874 0210c0e5
loc_02252878:
    ldr      r0, [pc, #8]             @ 02252878 08009fe5 | func pointer
    bl       thunk_02246874           @ 0225287C fccfffeb
    pop      {r3, pc}                 @ 02252880 0880bde8
    .word    0x02264014          @ 02252884
    .word    0x0225288C          @ 02252888 | func pointer -> sub_0225288C

@ ======================================================================
@ sub_0225288C  [arm]  addr=0x0225288C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225288C:
    .arm
    push     {r3, lr}                 @ 0225288C 08402de9
    bl       sub_022425EC             @ 02252890 55bfffeb
    mov      r0, #8                   @ 02252894 0800a0e3
    bl       sub_0225B1C4             @ 02252898 492200eb
    ldr      r0, [pc, #4]             @ 0225289C 04009fe5 | func pointer
    bl       thunk_02246874           @ 022528A0 f3cfffeb
    pop      {r3, pc}                 @ 022528A4 0880bde8
    .word    0x022528AC          @ 022528A8 | func pointer -> display_022528AC

@ ======================================================================
@ display_022528AC  [arm]  addr=0x022528AC size=0x6C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022528AC:
    .arm
    push     {r3, r4, r5, lr}         @ 022528AC 38402de9
    mov      r0, #1                   @ 022528B0 0100a0e3
    bl       sub_0225AFB4             @ 022528B4 be2100eb
    cmp      r0, #0                   @ 022528B8 000050e3
    popne    {r3, r4, r5, pc}         @ 022528BC 3880bd18
    ldr      r0, [pc, #0x48]          @ 022528C0 48009fe5
    ldrb     r0, [r0, #2]             @ 022528C4 0200d0e5
    cmp      r0, #0                   @ 022528C8 000050e3
    beq      loc_022528D4             @ 022528CC 0000000a
    bl       sub_02242534             @ 022528D0 17bfffeb
loc_022528D4:
    mov      r5, #3                   @ 022528D4 0350a0e3
    mov      r1, #1                   @ 022528D8 0110a0e3
    mov      r4, #8                   @ 022528DC 0840a0e3
    mov      r0, r5                   @ 022528E0 0500a0e1
    mov      r2, r1                   @ 022528E4 0120a0e1
    mov      r3, r4                   @ 022528E8 0430a0e1
    bl       display_0225AFD8         @ 022528EC b92100eb
    mov      r0, r5                   @ 022528F0 0500a0e1
    mov      r3, r4                   @ 022528F4 0430a0e1
    mov      r1, #0                   @ 022528F8 0010a0e3
    mov      r2, #0x14                @ 022528FC 1420a0e3
    bl       display_0225AFD8         @ 02252900 b42100eb
    ldr      r0, [pc, #8]             @ 02252904 08009fe5 | func pointer
    bl       thunk_02246874           @ 02252908 d9cfffeb
    pop      {r3, r4, r5, pc}         @ 0225290C 3880bde8
    .word    0x02264014          @ 02252910
    .word    0x02252918          @ 02252914 | func pointer -> sub_02252918

@ ======================================================================
@ sub_02252918  [arm]  addr=0x02252918 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_02242FF8, sub_02242B88, sub_0225A69C, gx_disp_layers_off, sub_02246884, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252918:
    .arm
    push     {r4, r5, r6, lr}         @ 02252918 70402de9
    mov      r6, #1                   @ 0225291C 0160a0e3
    mov      r0, r6                   @ 02252920 0600a0e1
    bl       sub_0225AFB4             @ 02252924 a22100eb
    cmp      r0, #0                   @ 02252928 000050e3
    popne    {r4, r5, r6, pc}         @ 0225292C 7080bd18
    mov      r5, #0                   @ 02252930 0050a0e3
    mov      r0, r5                   @ 02252934 0500a0e1
    bl       sub_0225AFB4             @ 02252938 9d2100eb
    cmp      r0, #0                   @ 0225293C 000050e3
    popne    {r4, r5, r6, pc}         @ 02252940 7080bd18
    bl       sub_022425A8             @ 02252944 17bfffeb
    cmp      r0, #0                   @ 02252948 000050e3
    popeq    {r4, r5, r6, pc}         @ 0225294C 7080bd08
    bl       sub_02242FF8             @ 02252950 a8c1ffeb
    bl       sub_02242B88             @ 02252954 8bc0ffeb
    ldr      r4, [pc, #0xd4]          @ 02252958 d4409fe5
    ldr      r0, [r4, #4]             @ 0225295C 040094e5
    bl       sub_0225A69C             @ 02252960 4d1f00eb
    mov      r0, r6                   @ 02252964 0600a0e1
    mov      r1, r6                   @ 02252968 0610a0e1
    bl       gx_disp_layers_off       @ 0225296C 542400eb
    mov      r0, r5                   @ 02252970 0500a0e1
    mov      r1, #0x14                @ 02252974 1410a0e3
    bl       gx_disp_layers_off       @ 02252978 512400eb
    ldrb     r0, [r4, #2]             @ 0225297C 0200d4e5
    cmp      r0, #0                   @ 02252980 000050e3
    bne      loc_022529A0             @ 02252984 0500001a
    mov      r1, r5                   @ 02252988 0510a0e1
    mov      r0, #2                   @ 0225298C 0200a0e3
    bl       sub_02246884             @ 02252990 bbcfffeb
    ldr      r0, [pc, #0x9c]          @ 02252994 9c009fe5 | func pointer
    bl       thunk_02246874           @ 02252998 b5cfffeb
    pop      {r4, r5, r6, pc}         @ 0225299C 7080bde8
loc_022529A0:
    ldrsb    r0, [r4, #1]             @ 022529A0 d100d4e1
    cmp      r0, #3                   @ 022529A4 030050e3
    addls    pc, pc, r0, lsl #2       @ 022529A8 00f18f90
    pop      {r4, r5, r6, pc}         @ 022529AC 7080bde8
    .word    0xEA000002          @ 022529B0
    .word    0xEA000007          @ 022529B4
    .word    0xEA00000C          @ 022529B8
    .word    0xEA000011          @ 022529BC
    .word    0xE1A01006          @ 022529C0
    .word    0xE3A00002          @ 022529C4
    .word    0xEBFFCFAD          @ 022529C8
    .word    0xE59F0068          @ 022529CC
    .word    0xEBFFCFA7          @ 022529D0
    .word    0xE8BD8070          @ 022529D4
    .word    0xE1A01006          @ 022529D8
    .word    0xE3A00002          @ 022529DC
    .word    0xEBFFCFA7          @ 022529E0
    .word    0xE59F0054          @ 022529E4
    .word    0xEBFFCFA1          @ 022529E8
    .word    0xE8BD8070          @ 022529EC
    .word    0xE1A01006          @ 022529F0
    .word    0xE3A00002          @ 022529F4
    .word    0xEBFFCFA1          @ 022529F8
    .word    0xE59F0040          @ 022529FC
    .word    0xEBFFCF9B          @ 02252A00
    .word    0xE8BD8070          @ 02252A04
    .word    0xE1A01005          @ 02252A08
    .word    0xE3A00002          @ 02252A0C
    .word    0xEBFFCF9B          @ 02252A10
    .word    0xE1A00005          @ 02252A14
    .word    0xE1A01005          @ 02252A18
    .word    0xEBFFCFA7          @ 02252A1C
    .word    0xE1A00006          @ 02252A20
    .word    0xEBFFF572          @ 02252A24
    .word    0xE59F0018          @ 02252A28
    .word    0xEBFFCF90          @ 02252A2C
    .word    0xE8BD8070          @ 02252A30
    .word    0x02264014          @ 02252A34
    .word    0x022516C4          @ 02252A38 | func pointer -> sub_022516C4
    .word    0x022511B4          @ 02252A3C | func pointer -> sub_022511B4
    .word    0x0224A338          @ 02252A40 | func pointer -> sub_0224A338
    .word    0x02250D1C          @ 02252A44 | func pointer -> sub_02250D1C
    .word    0x0224DD30          @ 02252A48 | func pointer -> sub_0224DD30

@ ======================================================================
@ sub_02252A4C  [arm]  addr=0x02252A4C size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02246924, sub_022559E0, sub_02242F18
@   - Called from 1 known site(s)
@ ======================================================================
sub_02252A4C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02252A4C f8402de9
    ldr      r6, [pc, #0xcc]          @ 02252A50 cc609fe5
    mov      r7, #1                   @ 02252A54 0170a0e3
    mov      r5, r0                   @ 02252A58 0050a0e1
    mov      r0, r7                   @ 02252A5C 0700a0e1
    ldrsb    r4, [r6, #1]             @ 02252A60 d140d6e1
    bl       sub_02246924             @ 02252A64 aecfffeb
    ldr      r2, [pc, #0xb8]          @ 02252A68 b8209fe5 | ptr 0x022601FB
    sub      r1, r7, #2               @ 02252A6C 021047e2
    add      r0, r2, r0, lsl #4       @ 02252A70 000282e0
    add      r0, r0, r4, lsl #2       @ 02252A74 040180e0
    ldrsb    r2, [r5, r0]             @ 02252A78 d02095e1
    cmp      r2, r1                   @ 02252A7C 010052e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02252A80 f880bd08
    cmp      r2, #0                   @ 02252A84 000052e3
    strbeq   r4, [r6]                 @ 02252A88 0040c605
    cmn      r2, #2                   @ 02252A8C 020072e3
    ldreq    r0, [pc, #0x8c]          @ 02252A90 8c009f05
    ldrsbeq  r1, [r0]                 @ 02252A94 d010d001
    strbeq   r1, [r0, #1]             @ 02252A98 0110c005
    ldrne    r0, [pc, #0x80]          @ 02252A9C 80009f15
    strbne   r2, [r0, #1]             @ 02252AA0 0120c015
    mov      r0, #8                   @ 02252AA4 0800a0e3
    bl       sub_022559E0             @ 02252AA8 cc0b00eb
    mov      r7, #1                   @ 02252AAC 0170a0e3
    mov      r0, r7                   @ 02252AB0 0700a0e1
    bl       sub_02246924             @ 02252AB4 9acfffeb
    mov      r6, r0                   @ 02252AB8 0060a0e1
    mov      r0, r7                   @ 02252ABC 0700a0e1
    bl       sub_02246924             @ 02252AC0 97cfffeb
    mov      r5, r0                   @ 02252AC4 0050a0e1
    mov      r0, r7                   @ 02252AC8 0700a0e1
    bl       sub_02246924             @ 02252ACC 94cfffeb
    mov      r4, r0                   @ 02252AD0 0040a0e1
    mov      r0, r7                   @ 02252AD4 0700a0e1
    bl       sub_02246924             @ 02252AD8 91cfffeb
    mov      r3, r0                   @ 02252ADC 0030a0e1
    ldr      r0, [pc, #0x3c]          @ 02252AE0 3c009fe5
    ldr      r1, [pc, #0x40]          @ 02252AE4 40109fe5 | ptr 0x02260274
    ldrsb    ip, [r0, #1]             @ 02252AE8 d1c0d0e1
    ldr      r0, [pc, #0x3c]          @ 02252AEC 3c009fe5 | ptr 0x02260276
    add      r6, r1, r6, lsl #5       @ 02252AF0 866281e0
    ldr      r1, [pc, #0x38]          @ 02252AF4 38109fe5 | ptr 0x02260278
    add      r2, r0, r4, lsl #5       @ 02252AF8 842280e0
    ldr      r4, [pc, #0x34]          @ 02252AFC 34409fe5 | ptr 0x0226027A
    add      r1, r1, r5, lsl #5       @ 02252B00 851281e0
    lsl      r5, ip, #3               @ 02252B04 8c51a0e1
    add      r3, r4, r3, lsl #5       @ 02252B08 833284e0
    ldrh     r0, [r5, r6]             @ 02252B0C b60095e1
    ldrh     r1, [r5, r1]             @ 02252B10 b11095e1
    ldrh     r2, [r5, r2]             @ 02252B14 b22095e1
    ldrh     r3, [r5, r3]             @ 02252B18 b33095e1
    bl       sub_02242F18             @ 02252B1C fdc0ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02252B20 f880bde8
    .word    0x02264014          @ 02252B24
    .word    0x022601FB          @ 02252B28
    .word    0x02260274          @ 02252B2C
    .word    0x02260276          @ 02252B30
    .word    0x02260278          @ 02252B34
    .word    0x0226027A          @ 02252B38

@ ======================================================================
@ sub_02252B3C  [arm]  addr=0x02252B3C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022541E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02252B3C:
    .arm
    push     {r3, r4, lr}             @ 02252B3C 18402de9
    sub      sp, sp, #4               @ 02252B40 04d04de2
    ldr      r1, [pc, #0x40]          @ 02252B44 40109fe5 | ptr 0x022601F0
    ldr      r0, [pc, #0x40]          @ 02252B48 40009fe5
    ldrb     lr, [r1]                 @ 02252B4C 00e0d1e5
    ldrb     ip, [r1, #1]             @ 02252B50 01c0d1e5
    ldrb     r3, [r1, #2]             @ 02252B54 0230d1e5
    ldrb     r2, [r1, #3]             @ 02252B58 0320d1e5
    ldrsb    r1, [r0, #1]             @ 02252B5C d110d0e1
    add      r4, sp, #0               @ 02252B60 00408de2
    strb     lr, [sp]                 @ 02252B64 00e0cde5
    strb     ip, [sp, #1]             @ 02252B68 01c0cde5
    strb     r3, [sp, #2]             @ 02252B6C 0230cde5
    strb     r2, [sp, #3]             @ 02252B70 0320cde5
    ldrb     r1, [r4, r1]             @ 02252B74 0110d4e7
    ldr      r0, [r0, #4]             @ 02252B78 040090e5
    mov      r2, r1                   @ 02252B7C 0120a0e1
    bl       sub_022541E4             @ 02252B80 970500eb
    add      sp, sp, #4               @ 02252B84 04d08de2
    pop      {r3, r4, pc}             @ 02252B88 1880bde8
    .word    0x022601F0          @ 02252B8C
    .word    0x02264014          @ 02252B90

@ ======================================================================
@ sub_02252B94  [arm]  addr=0x02252B94 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02252C2C, sub_022468D4, display_02242AB0, sub_02242C64, sub_02243124, sub_02242CEC, sub_02242270, display_02252CD4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252B94:
    .arm
    push     {r3, r4, lr}             @ 02252B94 18402de9
    sub      sp, sp, #4               @ 02252B98 04d04de2
    ldr      r0, [pc, #0x80]          @ 02252B9C 80009fe5
    mov      r4, #0                   @ 02252BA0 0040a0e3
    strb     r4, [r0]                 @ 02252BA4 0040c0e5
    bl       display_02252C2C         @ 02252BA8 1f0000eb
    add      r1, sp, #0               @ 02252BAC 00108de2
    mov      r0, r4                   @ 02252BB0 0400a0e1
    bl       sub_022468D4             @ 02252BB4 46cfffeb
    ldr      r0, [sp]                 @ 02252BB8 00009de5
    cmp      r0, #0                   @ 02252BBC 000050e3
    bne      loc_02252BD4             @ 02252BC0 0300001a
    mov      r0, #0x31                @ 02252BC4 3100a0e3
    mov      r2, r4                   @ 02252BC8 0420a0e1
    sub      r1, r0, #0x32            @ 02252BCC 321040e2
    bl       display_02242AB0         @ 02252BD0 b6bfffeb
loc_02252BD4:
    mov      r0, #2                   @ 02252BD4 0200a0e3
    bl       sub_02242C64             @ 02252BD8 21c0ffeb
    ldr      r0, [sp]                 @ 02252BDC 00009de5
    cmp      r0, #0                   @ 02252BE0 000050e3
    bne      loc_02252BEC             @ 02252BE4 0000001a
    bl       sub_02243124             @ 02252BE8 4dc1ffeb
loc_02252BEC:
    mov      r0, #0x2c                @ 02252BEC 2c00a0e3
    bl       sub_02242CEC             @ 02252BF0 3dc0ffeb
    mov      r4, #0                   @ 02252BF4 0040a0e3
    mov      r0, r4                   @ 02252BF8 0400a0e1
    bl       sub_02242270             @ 02252BFC 9bbdffeb
    bl       display_02252CD4         @ 02252C00 330000eb
    mov      r0, r4                   @ 02252C04 0400a0e1
    bl       sub_02243194             @ 02252C08 61c1ffeb
    mov      r0, #0xc                 @ 02252C0C 0c00a0e3
    bl       sub_022559E0             @ 02252C10 720b00eb
    ldr      r0, [pc, #0xc]           @ 02252C14 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02252C18 15cfffeb
    add      sp, sp, #4               @ 02252C1C 04d08de2
    pop      {r3, r4, pc}             @ 02252C20 1880bde8
    .word    0x0226401C          @ 02252C24
    .word    0x02252D6C          @ 02252C28 | func pointer -> display_02252D6C

@ ======================================================================
@ display_02252C2C  [arm]  addr=0x02252C2C size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02252C2C:
    .arm
    push     {r3, lr}                 @ 02252C2C 08402de9
    ldr      r0, [pc, #0x7c]          @ 02252C30 7c009fe5 | string "char/jbBgStep3.ncg.l"
    ldr      r1, [pc, #0x7c]          @ 02252C34 7c109fe5 | func pointer
    bl       sub_02242C24             @ 02252C38 f9bfffeb
    ldr      r0, [pc, #0x78]          @ 02252C3C 78009fe5 | string "char/ybBgStep3.ncl.l"
    ldr      r1, [pc, #0x78]          @ 02252C40 78109fe5 | func pointer
    bl       sub_02242C24             @ 02252C44 f6bfffeb
    ldr      r0, [pc, #0x74]          @ 02252C48 74009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x74]          @ 02252C4C 74109fe5 | func pointer
    bl       sub_02242C24             @ 02252C50 f3bfffeb
    ldr      r3, [pc, #0x70]          @ 02252C54 70309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 02252C58 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02252C5C b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02252C60 012a43e2
    bic      r0, r0, #3               @ 02252C64 0300c0e3
    orr      r0, r0, #3               @ 02252C68 030080e3
    strh     r0, [r3]                 @ 02252C6C b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02252C70 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02252C74 0300c0e3
    orr      r0, r0, #3               @ 02252C78 030080e3
    strh     r0, [r3, #2]             @ 02252C7C b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02252C80 b000d2e1
    bic      r0, r0, #3               @ 02252C84 0300c0e3
    orr      r0, r0, #3               @ 02252C88 030080e3
    strh     r0, [r2]                 @ 02252C8C b000c2e1
    ldrh     r0, [r1]                 @ 02252C90 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02252C94 0300c0e3
    orr      r0, r0, #3               @ 02252C98 030080e3
    strh     r0, [r1]                 @ 02252C9C b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02252CA0 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02252CA4 0300c0e3
    orr      r0, r0, #3               @ 02252CA8 030080e3
    strh     r0, [r1, #2]             @ 02252CAC b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02252CB0 0880bde8
    .word    0x022611CC          @ 02252CB4 | ptr to string "char/jbBgStep3.ncg.l"
    .word    0x02002C80          @ 02252CB8
    .word    0x022611E4          @ 02252CBC | ptr to string "char/ybBgStep3.ncl.l"
    .word    0x02002440          @ 02252CC0
    .word    0x022611FC          @ 02252CC4 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02252CC8
    .word    0x04001008          @ 02252CCC | HW: Engine B display regs
    .word    0x0400000A          @ 02252CD0 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02252CD4  [arm]  addr=0x02252CD4 size=0x98  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02254E38, sub_022468D4, sub_0225D0B4
@   - Called from 1 known site(s)
@ ======================================================================
display_02252CD4:
    .arm
    push     {r4, lr}                 @ 02252CD4 10402de9
    sub      sp, sp, #0x18            @ 02252CD8 18d04de2
    bl       sub_02254E38             @ 02252CDC 550800eb
    mov      r4, r0                   @ 02252CE0 0040a0e1
    ldr      r0, [pc, #0x78]          @ 02252CE4 78009fe5 | ptr 0x022602B4
    add      r1, sp, #4               @ 02252CE8 04108de2
    mov      r2, #0x14                @ 02252CEC 1420a0e3
    bl       sub_02007ED8             @ 02252CF0 78d4f6eb
    add      r1, sp, #0               @ 02252CF4 00108de2
    mov      r0, #0                   @ 02252CF8 0000a0e3
    bl       sub_022468D4             @ 02252CFC f4ceffeb
    ldr      r0, [sp]                 @ 02252D00 00009de5
    cmp      r0, #2                   @ 02252D04 020050e3
    moveq    r0, #4                   @ 02252D08 0400a003
    strbeq   r0, [sp, #0xe]           @ 02252D0C 0e00cd05
    ldrbne   r0, [r4, #0xf4]          @ 02252D10 f400d415
    addne    r0, r0, #1               @ 02252D14 01008012
    strbne   r0, [sp, #0xe]           @ 02252D18 0e00cd15
    add      r0, sp, #4               @ 02252D1C 04008de2
    bl       sub_020576DC             @ 02252D20 6d12f8eb
    cmp      r0, #0                   @ 02252D24 000050e3
    bne      loc_02252D30             @ 02252D28 0000001a
    bl       cache_mpu_020076A4       @ 02252D2C 5cd2f6eb
loc_02252D30:
    ldr      r0, [sp]                 @ 02252D30 00009de5
    cmp      r0, #0                   @ 02252D34 000050e3
    bne      loc_02252D48             @ 02252D38 0200001a
    ldrb     r0, [r4, #0xf4]          @ 02252D3C f400d4e5
    mov      r1, r4                   @ 02252D40 0410a0e1
    bl       sub_02057BDC             @ 02252D44 a413f8eb
loc_02252D48:
    mov      r0, #0                   @ 02252D48 0000a0e3
    ldr      r1, [pc, #0x14]          @ 02252D4C 14109fe5 | func pointer
    mov      r2, r0                   @ 02252D50 0020a0e1
    mov      r3, #0x78                @ 02252D54 7830a0e3
    bl       sub_0225D0B4             @ 02252D58 d52800eb
    add      sp, sp, #0x18            @ 02252D5C 18d08de2
    pop      {r4, pc}                 @ 02252D60 1080bde8
    .word    0x022602B4          @ 02252D64
    .word    0x02252F28          @ 02252D68 | func pointer -> sub_02252F28

@ ======================================================================
@ display_02252D6C  [arm]  addr=0x02252D6C size=0x80  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, sub_022468D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02252D6C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02252D6C f8402de9
    mov      r7, #2                   @ 02252D70 0270a0e3
    mov      r6, #0                   @ 02252D74 0060a0e3
    mov      r4, #0x15                @ 02252D78 1540a0e3
    mov      r5, #8                   @ 02252D7C 0850a0e3
    mov      r0, r7                   @ 02252D80 0700a0e1
    mov      r1, r6                   @ 02252D84 0610a0e1
    mov      r2, r4                   @ 02252D88 0420a0e1
    mov      r3, r5                   @ 02252D8C 0530a0e1
    bl       display_0225AFD8         @ 02252D90 902000eb
    mov      r0, r6                   @ 02252D94 0600a0e1
    mov      r1, r4                   @ 02252D98 0410a0e1
    bl       gx_disp_layers_on        @ 02252D9C 332300eb
    add      r1, sp, #0               @ 02252DA0 00108de2
    mov      r0, r6                   @ 02252DA4 0600a0e1
    bl       sub_022468D4             @ 02252DA8 c9ceffeb
    ldr      r0, [sp]                 @ 02252DAC 00009de5
    cmp      r0, #0                   @ 02252DB0 000050e3
    bne      loc_02252DDC             @ 02252DB4 0800001a
    mov      r4, #1                   @ 02252DB8 0140a0e3
    mov      r0, r7                   @ 02252DBC 0700a0e1
    mov      r1, r4                   @ 02252DC0 0410a0e1
    mov      r2, r4                   @ 02252DC4 0420a0e1
    mov      r3, r5                   @ 02252DC8 0530a0e1
    bl       display_0225AFD8         @ 02252DCC 812000eb
    mov      r0, r4                   @ 02252DD0 0400a0e1
    mov      r1, r4                   @ 02252DD4 0410a0e1
    bl       gx_disp_layers_on        @ 02252DD8 242300eb
loc_02252DDC:
    ldr      r0, [pc, #4]             @ 02252DDC 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252DE0 a3ceffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02252DE4 f880bde8
    .word    0x02252DEC          @ 02252DE8 | func pointer -> sub_02252DEC

@ ======================================================================
@ sub_02252DEC  [arm]  addr=0x02252DEC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252DEC:
    .arm
    push     {r3, lr}                 @ 02252DEC 08402de9
    mov      r0, #1                   @ 02252DF0 0100a0e3
    bl       sub_0225AFB4             @ 02252DF4 6e2000eb
    cmp      r0, #0                   @ 02252DF8 000050e3
    popne    {r3, pc}                 @ 02252DFC 0880bd18
    mov      r0, #0                   @ 02252E00 0000a0e3
    bl       sub_0225AFB4             @ 02252E04 6a2000eb
    cmp      r0, #0                   @ 02252E08 000050e3
    popne    {r3, pc}                 @ 02252E0C 0880bd18
    ldr      r0, [pc, #4]             @ 02252E10 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252E14 96ceffeb
    pop      {r3, pc}                 @ 02252E18 0880bde8
    .word    0x02252E20          @ 02252E1C | func pointer -> sub_02252E20

@ ======================================================================
@ sub_02252E20  [arm]  addr=0x02252E20 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02252E34, thunk_02252E38, thunk_02252E3C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252E20:
    .arm
    push     {r3, lr}                 @ 02252E20 08402de9
    bl       thunk_02252E34           @ 02252E24 020000eb
    bl       thunk_02252E38           @ 02252E28 020000eb
    bl       thunk_02252E3C           @ 02252E2C 020000eb
    pop      {r3, pc}                 @ 02252E30 0880bde8

@ ======================================================================
@ thunk_02252E34  [arm]  addr=0x02252E34 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02252E34:
    .arm
    bx       lr                       @ 02252E34 1eff2fe1

@ ======================================================================
@ thunk_02252E38  [arm]  addr=0x02252E38 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02252E38:
    .arm
    bx       lr                       @ 02252E38 1eff2fe1

@ ======================================================================
@ thunk_02252E3C  [arm]  addr=0x02252E3C size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02252E3C:
    .arm
    bx       lr                       @ 02252E3C 1eff2fe1

@ ======================================================================
@ display_02252E40  [arm]  addr=0x02252E40 size=0x28  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02252E40:
    .arm
    push     {r3, lr}                 @ 02252E40 08402de9
    mov      r0, #3                   @ 02252E44 0300a0e3
    mov      r1, #0                   @ 02252E48 0010a0e3
    mov      r2, #0x15                @ 02252E4C 1520a0e3
    mov      r3, #8                   @ 02252E50 0830a0e3
    bl       display_0225AFD8         @ 02252E54 5f2000eb
    ldr      r0, [pc, #4]             @ 02252E58 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252E5C 84ceffeb
    pop      {r3, pc}                 @ 02252E60 0880bde8
    .word    0x02252E68          @ 02252E64 | func pointer -> sub_02252E68

@ ======================================================================
@ sub_02252E68  [arm]  addr=0x02252E68 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252E68:
    .arm
    push     {r3, lr}                 @ 02252E68 08402de9
    mov      r0, #0                   @ 02252E6C 0000a0e3
    bl       sub_0225AFB4             @ 02252E70 4f2000eb
    cmp      r0, #0                   @ 02252E74 000050e3
    popne    {r3, pc}                 @ 02252E78 0880bd18
    ldr      r0, [pc, #4]             @ 02252E7C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02252E80 7bceffeb
    pop      {r3, pc}                 @ 02252E84 0880bde8
    .word    0x02252E8C          @ 02252E88 | func pointer -> sub_02252E8C

@ ======================================================================
@ sub_02252E8C  [arm]  addr=0x02252E8C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02255608, sub_0224233C, sub_0225B6DC, gx_disp_layers_off, sub_02246884, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252E8C:
    .arm
    push     {r3, r4, r5, lr}         @ 02252E8C 38402de9
    bl       thunk_02255608           @ 02252E90 dc0900eb
    mov      r5, r0                   @ 02252E94 0050a0e1
    bl       sub_02057A84             @ 02252E98 f912f8eb
    cmp      r0, #0                   @ 02252E9C 000050e3
    popeq    {r3, r4, r5, pc}         @ 02252EA0 3880bd08
    bl       #0x2060210               @ 02252EA4 d934f8eb
    mov      r4, #0xe                 @ 02252EA8 0e40a0e3
    mov      r2, r4                   @ 02252EAC 0420a0e1
    add      r1, r5, #0xf0            @ 02252EB0 f01085e2
    bl       mi_cpu_copy8             @ 02252EB4 91d4f6eb
    bl       #0x2060210               @ 02252EB8 d434f8eb
    mov      r2, r4                   @ 02252EBC 0420a0e1
    add      r1, r5, #0x1f0           @ 02252EC0 1f1e85e2
    bl       mi_cpu_copy8             @ 02252EC4 8dd4f6eb
    bl       sub_0224233C             @ 02252EC8 1bbdffeb
    mov      r4, #0                   @ 02252ECC 0040a0e3
    mov      r0, r4                   @ 02252ED0 0400a0e1
    bl       sub_0225B6DC             @ 02252ED4 002200eb
    mov      r0, r4                   @ 02252ED8 0400a0e1
    mov      r1, #0x15                @ 02252EDC 1510a0e3
    bl       gx_disp_layers_off       @ 02252EE0 f72200eb
    ldr      r0, [pc, #0x30]          @ 02252EE4 30009fe5
    mov      r1, #1                   @ 02252EE8 0110a0e3
    ldrb     r0, [r0]                 @ 02252EEC 0000d0e5
    cmp      r0, #0                   @ 02252EF0 000050e3
    mov      r0, r4                   @ 02252EF4 0400a0e1
    bne      loc_02252F0C             @ 02252EF8 0300001a
    bl       sub_02246884             @ 02252EFC 60ceffeb
    ldr      r0, [pc, #0x18]          @ 02252F00 18009fe5 | func pointer
    bl       thunk_02246874           @ 02252F04 5aceffeb
    pop      {r3, r4, r5, pc}         @ 02252F08 3880bde8
loc_02252F0C:
    bl       sub_02246884             @ 02252F0C 5cceffeb
    ldr      r0, [pc, #0xc]           @ 02252F10 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02252F14 56ceffeb
    pop      {r3, r4, r5, pc}         @ 02252F18 3880bde8
    .word    0x0226401C          @ 02252F1C
    .word    0x0224D718          @ 02252F20 | func pointer -> display_0224D718
    .word    0x02252FB4          @ 02252F24 | func pointer -> display_02252FB4

@ ======================================================================
@ sub_02252F28  [arm]  addr=0x02252F28 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02243244, sub_02255A48, sub_02252F60
@   - Called from 0 known site(s)
@ ======================================================================
sub_02252F28:
    .arm
    push     {r3, r4, r5, lr}         @ 02252F28 38402de9
    mov      r5, r0                   @ 02252F2C 0050a0e1
    bl       sub_020578A4             @ 02252F30 5b12f8eb
    movs     r4, r0                   @ 02252F34 0040b0e1
    popeq    {r3, r4, r5, pc}         @ 02252F38 3880bd08
    bl       sub_02243244             @ 02252F3C c0c0ffeb
    bl       sub_02255A48             @ 02252F40 c00a00eb
    cmp      r4, #0                   @ 02252F44 000054e3
    ble      sub_02252F60             @ 02252F48 040000da
    ldr      r1, [pc, #0x34]          @ 02252F4C 34109fe5
    mov      r2, #1                   @ 02252F50 0120a0e3
    mov      r0, #0x11                @ 02252F54 1100a0e3
    strb     r2, [r1]                 @ 02252F58 0020c1e5
    b        loc_02252F6C             @ 02252F5C 020000ea

@ ======================================================================
@ sub_02252F60  [arm]  addr=0x02252F60 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0224DD20, sub_022559E0, thunk_02246874, sub_0225D158
@   - Called from 1 known site(s)
@ ======================================================================
sub_02252F60:
    .arm
    bl       sub_02057990             @ 02252F60 8a12f8eb
    bl       thunk_0224DD20           @ 02252F64 6debffeb
    mov      r0, #0x12                @ 02252F68 1200a0e3
loc_02252F6C:
    bl       sub_022559E0             @ 02252F6C 9b0a00eb
    ldr      r0, [pc, #0x14]          @ 02252F70 14009fe5 | func pointer
    bl       thunk_02246874           @ 02252F74 3eceffeb
    mov      r1, r5                   @ 02252F78 0510a0e1
    mov      r0, #0                   @ 02252F7C 0000a0e3
    bl       sub_0225D158             @ 02252F80 742800eb
    pop      {r3, r4, r5, pc}         @ 02252F84 3880bde8
    .word    0x0226401C          @ 02252F88
    .word    0x02252E40          @ 02252F8C | func pointer -> display_02252E40
    .word    0xE59FC008          @ 02252F90
    .word    0xE1A00001          @ 02252F94
    .word    0xE3A01020          @ 02252F98
    .word    0xE12FFF1C          @ 02252F9C
    .word    0x0225BE48          @ 02252FA0 | func pointer -> sub_0225BE48
    .word    0xE59FC004          @ 02252FA4
    .word    0xE1A00001          @ 02252FA8
    .word    0xE12FFF1C          @ 02252FAC
    .word    0x0225BEB0          @ 02252FB0 | func pointer -> sub_0225BEB0

@ ======================================================================
@ display_02252FB4  [arm]  addr=0x02252FB4 size=0x30  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_02252FE4, sub_02242CEC, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02252FB4:
    .arm
    push     {r3, lr}                 @ 02252FB4 08402de9
    ldr      r0, [pc, #0x1c]          @ 02252FB8 1c009fe5
    mov      r1, #0                   @ 02252FBC 0010a0e3
    strb     r1, [r0]                 @ 02252FC0 0010c0e5
    bl       display_02252FE4         @ 02252FC4 060000eb
    mov      r0, #0x2d                @ 02252FC8 2d00a0e3
    bl       sub_02242CEC             @ 02252FCC 46bfffeb
    ldr      r0, [pc, #8]             @ 02252FD0 08009fe5 | func pointer
    bl       thunk_02246874           @ 02252FD4 26ceffeb
    pop      {r3, pc}                 @ 02252FD8 0880bde8
    .word    0x02264020          @ 02252FDC
    .word    0x02253050          @ 02252FE0 | func pointer -> display_02253050

@ ======================================================================
@ display_02252FE4  [arm]  addr=0x02252FE4 size=0x6C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02252FE4:
    .arm
    push     {r3, lr}                 @ 02252FE4 08402de9
    ldr      r0, [pc, #0x50]          @ 02252FE8 50009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x50]          @ 02252FEC 50109fe5 | func pointer
    bl       sub_02242C24             @ 02252FF0 0bbfffeb
    ldr      r2, [pc, #0x4c]          @ 02252FF4 4c209fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x4c]          @ 02252FF8 4c109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 02252FFC b000d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02253000 0300c0e3
    orr      r0, r0, #3               @ 02253004 030080e3
    strh     r0, [r2]                 @ 02253008 b000c2e1 | HW: Engine B display regs
    ldrh     r0, [r2, #2]             @ 0225300C b200d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02253010 0300c0e3
    orr      r0, r0, #3               @ 02253014 030080e3
    strh     r0, [r2, #2]             @ 02253018 b200c2e1 | HW: Engine B display regs
    ldrh     r0, [r1]                 @ 0225301C b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02253020 0300c0e3
    orr      r0, r0, #3               @ 02253024 030080e3
    strh     r0, [r1]                 @ 02253028 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 0225302C b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02253030 0300c0e3
    orr      r0, r0, #3               @ 02253034 030080e3
    strh     r0, [r1, #2]             @ 02253038 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 0225303C 0880bde8
    .word    0x02261210          @ 02253040 | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02253044
    .word    0x04001008          @ 02253048 | HW: Engine B display regs
    .word    0x0400000A          @ 0225304C | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02253050  [arm]  addr=0x02253050 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253050:
    .arm
    push     {r3, r4, r5, lr}         @ 02253050 38402de9
    mov      r5, #0                   @ 02253054 0050a0e3
    mov      r4, #0x15                @ 02253058 1540a0e3
    mov      r1, r5                   @ 0225305C 0510a0e1
    mov      r2, r4                   @ 02253060 0420a0e1
    mov      r0, #2                   @ 02253064 0200a0e3
    mov      r3, #8                   @ 02253068 0830a0e3
    bl       display_0225AFD8         @ 0225306C d91f00eb
    mov      r0, r5                   @ 02253070 0500a0e1
    mov      r1, r4                   @ 02253074 0410a0e1
    bl       gx_disp_layers_on        @ 02253078 7c2200eb
    ldr      r0, [pc, #4]             @ 0225307C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253080 fbcdffeb
    pop      {r3, r4, r5, pc}         @ 02253084 3880bde8
    .word    0x0225308C          @ 02253088 | func pointer -> sub_0225308C

@ ======================================================================
@ sub_0225308C  [arm]  addr=0x0225308C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225308C:
    .arm
    push     {r3, lr}                 @ 0225308C 08402de9
    mov      r0, #0                   @ 02253090 0000a0e3
    bl       sub_0225AFB4             @ 02253094 c61f00eb
    cmp      r0, #0                   @ 02253098 000050e3
    popne    {r3, pc}                 @ 0225309C 0880bd18
    ldr      r0, [pc, #4]             @ 022530A0 04009fe5 | func pointer
    bl       thunk_02246874           @ 022530A4 f2cdffeb
    pop      {r3, pc}                 @ 022530A8 0880bde8
    .word    0x022530B0          @ 022530AC | func pointer -> sub_022530B0

@ ======================================================================
@ sub_022530B0  [arm]  addr=0x022530B0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022531D0, thunk_022530C0
@   - Called from 0 known site(s)
@ ======================================================================
sub_022530B0:
    .arm
    push     {r3, lr}                 @ 022530B0 08402de9
    bl       sub_022531D0             @ 022530B4 450000eb
    bl       thunk_022530C0           @ 022530B8 000000eb
    pop      {r3, pc}                 @ 022530BC 0880bde8

@ ======================================================================
@ thunk_022530C0  [arm]  addr=0x022530C0 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_022530C0:
    .arm
    bx       lr                       @ 022530C0 1eff2fe1

@ ======================================================================
@ display_022530C4  [arm]  addr=0x022530C4 size=0x60  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_022468D4, sub_02255FB4, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022530C4:
    .arm
    push     {r3, r4, r5, lr}         @ 022530C4 38402de9
    add      r1, sp, #0               @ 022530C8 00108de2
    mov      r0, #0                   @ 022530CC 0000a0e3
    bl       sub_022468D4             @ 022530D0 ffcdffeb
    ldr      r0, [sp]                 @ 022530D4 00009de5
    cmp      r0, #0                   @ 022530D8 000050e3
    beq      loc_022530E4             @ 022530DC 0000000a
    bl       sub_02255FB4             @ 022530E0 b30b00eb
loc_022530E4:
    mov      r5, #3                   @ 022530E4 0350a0e3
    mov      r1, #1                   @ 022530E8 0110a0e3
    mov      r4, #8                   @ 022530EC 0840a0e3
    mov      r0, r5                   @ 022530F0 0500a0e1
    mov      r2, r1                   @ 022530F4 0120a0e1
    mov      r3, r4                   @ 022530F8 0430a0e1
    bl       display_0225AFD8         @ 022530FC b51f00eb
    mov      r0, r5                   @ 02253100 0500a0e1
    mov      r3, r4                   @ 02253104 0430a0e1
    mov      r1, #0                   @ 02253108 0010a0e3
    mov      r2, #0x15                @ 0225310C 1520a0e3
    bl       display_0225AFD8         @ 02253110 b01f00eb
    ldr      r0, [pc, #4]             @ 02253114 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253118 d5cdffeb
    pop      {r3, r4, r5, pc}         @ 0225311C 3880bde8
    .word    0x02253124          @ 02253120 | func pointer -> sub_02253124

@ ======================================================================
@ sub_02253124  [arm]  addr=0x02253124 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022564B8, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246884, sub_022468D4, sub_022468C0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253124:
    .arm
    push     {r3, r4, r5, lr}         @ 02253124 38402de9
    mov      r5, #1                   @ 02253128 0150a0e3
    mov      r0, r5                   @ 0225312C 0500a0e1
    bl       sub_0225AFB4             @ 02253130 9f1f00eb
    cmp      r0, #0                   @ 02253134 000050e3
    popne    {r3, r4, r5, pc}         @ 02253138 3880bd18
    mov      r4, #0                   @ 0225313C 0040a0e3
    mov      r0, r4                   @ 02253140 0400a0e1
    bl       sub_0225AFB4             @ 02253144 9a1f00eb
    cmp      r0, #0                   @ 02253148 000050e3
    popne    {r3, r4, r5, pc}         @ 0225314C 3880bd18
    bl       sub_022564B8             @ 02253150 d80c00eb
    cmp      r0, #0                   @ 02253154 000050e3
    popeq    {r3, r4, r5, pc}         @ 02253158 3880bd08
    mov      r0, r4                   @ 0225315C 0400a0e1
    bl       sub_0225B6DC             @ 02253160 5d2100eb
    bl       sub_02242B88             @ 02253164 87beffeb
    mov      r0, r5                   @ 02253168 0500a0e1
    mov      r1, r5                   @ 0225316C 0510a0e1
    bl       gx_disp_layers_off       @ 02253170 532200eb
    mov      r0, r4                   @ 02253174 0400a0e1
    mov      r1, #0x15                @ 02253178 1510a0e3
    bl       gx_disp_layers_off       @ 0225317C 502200eb
    mov      r1, r5                   @ 02253180 0510a0e1
    mov      r0, #2                   @ 02253184 0200a0e3
    bl       sub_02246884             @ 02253188 bdcdffeb
    add      r1, sp, #0               @ 0225318C 00108de2
    mov      r0, r4                   @ 02253190 0400a0e1
    bl       sub_022468D4             @ 02253194 cecdffeb
    ldr      r0, [sp]                 @ 02253198 00009de5
    cmp      r0, #0                   @ 0225319C 000050e3
    bne      loc_022531BC             @ 022531A0 0500001a
    mov      r0, r4                   @ 022531A4 0400a0e1
    mov      r1, r4                   @ 022531A8 0410a0e1
    bl       sub_022468C0             @ 022531AC c3cdffeb
    ldr      r0, [pc, #0x10]          @ 022531B0 10009fe5 | func pointer
    bl       thunk_02246874           @ 022531B4 aecdffeb
    pop      {r3, r4, r5, pc}         @ 022531B8 3880bde8
loc_022531BC:
    ldr      r0, [pc, #8]             @ 022531BC 08009fe5 | func pointer
    bl       thunk_02246874           @ 022531C0 abcdffeb
    pop      {r3, r4, r5, pc}         @ 022531C4 3880bde8
    .word    0x0224DD30          @ 022531C8 | func pointer -> sub_0224DD30
    .word    0x022473B8          @ 022531CC | func pointer -> sub_022473B8

@ ======================================================================
@ sub_022531D0  [arm]  addr=0x022531D0 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022468D4, sub_0224690C, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_022531D0:
    .arm
    push     {r3, lr}                 @ 022531D0 08402de9
    ldr      r1, [pc, #0x58]          @ 022531D4 58109fe5
    ldrb     r0, [r1]                 @ 022531D8 0000d1e5
    add      r0, r0, #1               @ 022531DC 010080e2
    and      r2, r0, #0xff            @ 022531E0 ff2000e2
    strb     r0, [r1]                 @ 022531E4 0000c1e5
    cmp      r2, #0xb4                @ 022531E8 b40052e3
    poplo    {r3, pc}                 @ 022531EC 0880bd38
    add      r1, sp, #0               @ 022531F0 00108de2
    mov      r0, #0                   @ 022531F4 0000a0e3
    bl       sub_022468D4             @ 022531F8 b5cdffeb
    bl       sub_0224690C             @ 022531FC c2cdffeb
    cmp      r0, #0                   @ 02253200 000050e3
    beq      loc_02253228             @ 02253204 0700000a
    cmp      r0, #1                   @ 02253208 010050e3
    bne      loc_02253228             @ 0225320C 0500001a
    ldr      r0, [sp]                 @ 02253210 00009de5
    cmp      r0, #0                   @ 02253214 000050e3
    beq      loc_02253228             @ 02253218 0200000a
    ldr      r0, [pc, #0x14]          @ 0225321C 14009fe5 | func pointer
    bl       thunk_02246874           @ 02253220 93cdffeb
    pop      {r3, pc}                 @ 02253224 0880bde8
loc_02253228:
    ldr      r0, [pc, #0xc]           @ 02253228 0c009fe5 | func pointer
    bl       thunk_02246874           @ 0225322C 90cdffeb
    pop      {r3, pc}                 @ 02253230 0880bde8
    .word    0x02264020          @ 02253234
    .word    0x02247064          @ 02253238 | func pointer -> display_02247064
    .word    0x022530C4          @ 0225323C | func pointer -> display_022530C4

@ ======================================================================
@ sub_02253240  [arm]  addr=0x02253240 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254984, sub_022468D4, display_022532A4, display_02242AB0, sub_02243124, sub_0225530C, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253240:
    .arm
    push     {r3, r4, lr}             @ 02253240 18402de9
    sub      sp, sp, #4               @ 02253244 04d04de2
    bl       sub_02254984             @ 02253248 cd0500eb
    mov      r4, #0                   @ 0225324C 0040a0e3
    add      r1, sp, #0               @ 02253250 00108de2
    mov      r0, r4                   @ 02253254 0400a0e1
    bl       sub_022468D4             @ 02253258 9dcdffeb
    bl       display_022532A4         @ 0225325C 100000eb
    mov      r0, #0x31                @ 02253260 3100a0e3
    mov      r2, r4                   @ 02253264 0420a0e1
    sub      r1, r0, #0x32            @ 02253268 321040e2
    bl       display_02242AB0         @ 0225326C 0fbeffeb
    ldr      r0, [sp]                 @ 02253270 00009de5
    cmp      r0, #2                   @ 02253274 020050e3
    beq      loc_02253280             @ 02253278 0000000a
    bl       sub_02243124             @ 0225327C a8bfffeb
loc_02253280:
    ldr      r0, [sp]                 @ 02253280 00009de5
    cmp      r0, #1                   @ 02253284 010050e3
    bne      loc_02253290             @ 02253288 0000001a
    bl       sub_0225530C             @ 0225328C 1e0800eb
loc_02253290:
    ldr      r0, [pc, #8]             @ 02253290 08009fe5 | func pointer
    bl       thunk_02246874           @ 02253294 76cdffeb
    add      sp, sp, #4               @ 02253298 04d08de2
    pop      {r3, r4, pc}             @ 0225329C 1880bde8
    .word    0x02253310          @ 022532A0 | func pointer -> display_02253310

@ ======================================================================
@ display_022532A4  [arm]  addr=0x022532A4 size=0x6C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4None.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_022532A4:
    .arm
    push     {r3, lr}                 @ 022532A4 08402de9
    ldr      r0, [pc, #0x50]          @ 022532A8 50009fe5 | string "char/xb4None.nsc.l"
    ldr      r1, [pc, #0x50]          @ 022532AC 50109fe5 | func pointer
    bl       sub_02242C24             @ 022532B0 5bbeffeb
    ldr      r2, [pc, #0x4c]          @ 022532B4 4c209fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x4c]          @ 022532B8 4c109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r2]                 @ 022532BC b000d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 022532C0 0300c0e3
    orr      r0, r0, #3               @ 022532C4 030080e3
    strh     r0, [r2]                 @ 022532C8 b000c2e1 | HW: Engine B display regs
    ldrh     r0, [r2, #2]             @ 022532CC b200d2e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 022532D0 0300c0e3
    orr      r0, r0, #3               @ 022532D4 030080e3
    strh     r0, [r2, #2]             @ 022532D8 b200c2e1 | HW: Engine B display regs
    ldrh     r0, [r1]                 @ 022532DC b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022532E0 0300c0e3
    orr      r0, r0, #3               @ 022532E4 030080e3
    strh     r0, [r1]                 @ 022532E8 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 022532EC b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022532F0 0300c0e3
    orr      r0, r0, #3               @ 022532F4 030080e3
    strh     r0, [r1, #2]             @ 022532F8 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 022532FC 0880bde8
    .word    0x02261224          @ 02253300 | ptr to string "char/xb4None.nsc.l"
    .word    0x02002900          @ 02253304
    .word    0x04001008          @ 02253308 | HW: Engine B display regs
    .word    0x0400000A          @ 0225330C | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02253310  [arm]  addr=0x02253310 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253310:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02253310 f0412de9
    mov      r7, #1                   @ 02253314 0170a0e3
    mov      r8, #2                   @ 02253318 0280a0e3
    mov      r6, #8                   @ 0225331C 0860a0e3
    mov      r0, r8                   @ 02253320 0800a0e1
    mov      r1, r7                   @ 02253324 0710a0e1
    mov      r2, r7                   @ 02253328 0720a0e1
    mov      r3, r6                   @ 0225332C 0630a0e1
    bl       display_0225AFD8         @ 02253330 281f00eb
    mov      r5, #0                   @ 02253334 0050a0e3
    mov      r4, #0x14                @ 02253338 1440a0e3
    mov      r0, r8                   @ 0225333C 0800a0e1
    mov      r1, r5                   @ 02253340 0510a0e1
    mov      r2, r4                   @ 02253344 0420a0e1
    mov      r3, r6                   @ 02253348 0630a0e1
    bl       display_0225AFD8         @ 0225334C 211f00eb
    mov      r0, r7                   @ 02253350 0700a0e1
    mov      r1, r7                   @ 02253354 0710a0e1
    bl       gx_disp_layers_on        @ 02253358 c42100eb
    mov      r0, r5                   @ 0225335C 0500a0e1
    mov      r1, r4                   @ 02253360 0410a0e1
    bl       gx_disp_layers_on        @ 02253364 c12100eb
    ldr      r0, [pc, #4]             @ 02253368 04009fe5 | func pointer
    bl       thunk_02246874           @ 0225336C 40cdffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02253370 f081bde8
    .word    0x02253378          @ 02253374 | func pointer -> sub_02253378

@ ======================================================================
@ sub_02253378  [arm]  addr=0x02253378 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022468D4, thunk_02256C3C, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253378:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02253378 78402de9
    sub      sp, sp, #0x14            @ 0225337C 14d04de2
    ldr      r0, [pc, #0x70]          @ 02253380 70009fe5 | ptr 0x022602C8
    add      r6, sp, #8               @ 02253384 08608de2
    ldm      r0, {r0, r1, r2}         @ 02253388 070090e8
    mov      r5, #1                   @ 0225338C 0150a0e3
    stm      r6, {r0, r1, r2}         @ 02253390 070086e8
    mov      r0, r5                   @ 02253394 0500a0e1
    bl       sub_0225AFB4             @ 02253398 051f00eb
    cmp      r0, #0                   @ 0225339C 000050e3
    addne    sp, sp, #0x14            @ 022533A0 14d08d12
    popne    {r3, r4, r5, r6, pc}     @ 022533A4 7880bd18
    mov      r4, #0                   @ 022533A8 0040a0e3
    mov      r0, r4                   @ 022533AC 0400a0e1
    bl       sub_0225AFB4             @ 022533B0 ff1e00eb
    cmp      r0, #0                   @ 022533B4 000050e3
    addne    sp, sp, #0x14            @ 022533B8 14d08d12
    popne    {r3, r4, r5, r6, pc}     @ 022533BC 7880bd18
    add      r1, sp, #4               @ 022533C0 04108de2
    mov      r0, r4                   @ 022533C4 0400a0e1
    bl       sub_022468D4             @ 022533C8 41cdffeb
    str      r4, [sp]                 @ 022533CC 00408de5
    ldr      r0, [sp, #4]             @ 022533D0 04009de5
    mov      r1, r5                   @ 022533D4 0510a0e1
    ldr      r0, [r6, r0, lsl #2]     @ 022533D8 000196e7
    mov      r2, r5                   @ 022533DC 0520a0e1
    sub      r3, r4, #1               @ 022533E0 013044e2
    bl       thunk_02256C3C           @ 022533E4 140e00eb
    ldr      r0, [pc, #0xc]           @ 022533E8 0c009fe5 | func pointer
    bl       thunk_02246874           @ 022533EC 20cdffeb
    add      sp, sp, #0x14            @ 022533F0 14d08de2
    pop      {r3, r4, r5, r6, pc}     @ 022533F4 7880bde8
    .word    0x022602C8          @ 022533F8
    .word    0x02253400          @ 022533FC | func pointer -> sub_02253400

@ ======================================================================
@ sub_02253400  [arm]  addr=0x02253400 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02253440, thunk_02253444, sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253400:
    .arm
    push     {r4, lr}                 @ 02253400 10402de9
    bl       thunk_02253440           @ 02253404 0d0000eb
    bl       thunk_02253444           @ 02253408 0d0000eb
    bl       sub_02256F9C             @ 0225340C e20e00eb
    cmp      r0, #0                   @ 02253410 000050e3
    popne    {r4, pc}                 @ 02253414 1080bd18
    mov      r4, #6                   @ 02253418 0640a0e3
    mov      r0, r4                   @ 0225341C 0400a0e1
    bl       sub_022559E0             @ 02253420 6e0900eb
    bl       sub_02256F58             @ 02253424 cb0e00eb
    mov      r0, r4                   @ 02253428 0400a0e1
    bl       sub_022559E0             @ 0225342C 6b0900eb
    ldr      r0, [pc, #4]             @ 02253430 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253434 0ecdffeb
    pop      {r4, pc}                 @ 02253438 1080bde8
    .word    0x02253448          @ 0225343C | func pointer -> display_02253448

@ ======================================================================
@ thunk_02253440  [arm]  addr=0x02253440 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02253440:
    .arm
    bx       lr                       @ 02253440 1eff2fe1

@ ======================================================================
@ thunk_02253444  [arm]  addr=0x02253444 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02253444:
    .arm
    bx       lr                       @ 02253444 1eff2fe1

@ ======================================================================
@ display_02253448  [arm]  addr=0x02253448 size=0x34  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253448:
    .arm
    push     {r3, lr}                 @ 02253448 08402de9
    bl       sub_02256FB0             @ 0225344C d70e00eb
    cmp      r0, #0                   @ 02253450 000050e3
    popne    {r3, pc}                 @ 02253454 0880bd18
    mov      r0, #3                   @ 02253458 0300a0e3
    mov      r1, #0                   @ 0225345C 0010a0e3
    mov      r2, #0x14                @ 02253460 1420a0e3
    mov      r3, #8                   @ 02253464 0830a0e3
    bl       display_0225AFD8         @ 02253468 da1e00eb
    ldr      r0, [pc, #4]             @ 0225346C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253470 ffccffeb
    pop      {r3, pc}                 @ 02253474 0880bde8
    .word    0x0225347C          @ 02253478 | func pointer -> display_0225347C

@ ======================================================================
@ display_0225347C  [arm]  addr=0x0225347C size=0x40  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, gx_disp_layers_off, sub_02246884, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0225347C:
    .arm
    push     {r4, lr}                 @ 0225347C 10402de9
    mov      r4, #0                   @ 02253480 0040a0e3
    mov      r0, r4                   @ 02253484 0400a0e1
    bl       sub_0225AFB4             @ 02253488 c91e00eb
    cmp      r0, #0                   @ 0225348C 000050e3
    popne    {r4, pc}                 @ 02253490 1080bd18
    mov      r0, r4                   @ 02253494 0400a0e1
    mov      r1, #0x14                @ 02253498 1410a0e3
    bl       gx_disp_layers_off       @ 0225349C 882100eb
    mov      r0, r4                   @ 022534A0 0400a0e1
    mov      r1, #1                   @ 022534A4 0110a0e3
    bl       sub_02246884             @ 022534A8 f5ccffeb
    ldr      r0, [pc, #4]             @ 022534AC 04009fe5 | func pointer
    bl       thunk_02246874           @ 022534B0 efccffeb
    pop      {r4, pc}                 @ 022534B4 1080bde8
    .word    0x02252B94          @ 022534B8 | func pointer -> sub_02252B94

@ ======================================================================
@ display_022534BC  [arm]  addr=0x022534BC size=0x40  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_022534FC, sub_022430C4, sub_02242CEC, sub_022559E0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022534BC:
    .arm
    push     {r3, lr}                 @ 022534BC 08402de9
    ldr      r0, [pc, #0x2c]          @ 022534C0 2c009fe5
    mov      r1, #0                   @ 022534C4 0010a0e3
    strb     r1, [r0]                 @ 022534C8 0010c0e5
    bl       display_022534FC         @ 022534CC 0a0000eb
    mov      r0, #8                   @ 022534D0 0800a0e3
    bl       sub_022430C4             @ 022534D4 fabeffeb
    mov      r0, #0x29                @ 022534D8 2900a0e3
    bl       sub_02242CEC             @ 022534DC 02beffeb
    mov      r0, #0x10                @ 022534E0 1000a0e3
    bl       sub_022559E0             @ 022534E4 3d0900eb
    ldr      r0, [pc, #8]             @ 022534E8 08009fe5 | func pointer
    bl       thunk_02246874           @ 022534EC e0ccffeb
    pop      {r3, pc}                 @ 022534F0 0880bde8
    .word    0x02264024          @ 022534F4
    .word    0x0225357C          @ 022534F8 | func pointer -> display_0225357C

@ ======================================================================
@ display_022534FC  [arm]  addr=0x022534FC size=0x80  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/xb4Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_022534FC:
    .arm
    push     {r3, lr}                 @ 022534FC 08402de9
    ldr      r0, [pc, #0x64]          @ 02253500 64009fe5 | string "char/xb4Multi.nsc.l"
    ldr      r1, [pc, #0x64]          @ 02253504 64109fe5 | func pointer
    bl       sub_02242C24             @ 02253508 c5bdffeb
    ldr      r3, [pc, #0x60]          @ 0225350C 60309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x60]          @ 02253510 60109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02253514 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02253518 012a43e2
    bic      r0, r0, #3               @ 0225351C 0300c0e3
    orr      r0, r0, #3               @ 02253520 030080e3
    strh     r0, [r3]                 @ 02253524 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02253528 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 0225352C 0300c0e3
    orr      r0, r0, #3               @ 02253530 030080e3
    strh     r0, [r3, #2]             @ 02253534 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02253538 b000d2e1
    bic      r0, r0, #3               @ 0225353C 0300c0e3
    orr      r0, r0, #3               @ 02253540 030080e3
    strh     r0, [r2]                 @ 02253544 b000c2e1
    ldrh     r0, [r1]                 @ 02253548 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0225354C 0300c0e3
    orr      r0, r0, #3               @ 02253550 030080e3
    strh     r0, [r1]                 @ 02253554 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02253558 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 0225355C 0300c0e3
    orr      r0, r0, #3               @ 02253560 030080e3
    strh     r0, [r1, #2]             @ 02253564 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02253568 0880bde8
    .word    0x02261238          @ 0225356C | ptr to string "char/xb4Multi.nsc.l"
    .word    0x02002900          @ 02253570
    .word    0x04001008          @ 02253574 | HW: Engine B display regs
    .word    0x0400000A          @ 02253578 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_0225357C  [arm]  addr=0x0225357C size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_0225357C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225357C 38402de9
    mov      r5, #0                   @ 02253580 0050a0e3
    mov      r4, #0x15                @ 02253584 1540a0e3
    mov      r1, r5                   @ 02253588 0510a0e1
    mov      r2, r4                   @ 0225358C 0420a0e1
    mov      r0, #2                   @ 02253590 0200a0e3
    mov      r3, #8                   @ 02253594 0830a0e3
    bl       display_0225AFD8         @ 02253598 8e1e00eb
    mov      r0, r5                   @ 0225359C 0500a0e1
    mov      r1, r4                   @ 022535A0 0410a0e1
    bl       gx_disp_layers_on        @ 022535A4 312100eb
    ldr      r0, [pc, #4]             @ 022535A8 04009fe5 | func pointer
    bl       thunk_02246874           @ 022535AC b0ccffeb
    pop      {r3, r4, r5, pc}         @ 022535B0 3880bde8
    .word    0x022535B8          @ 022535B4 | func pointer -> sub_022535B8

@ ======================================================================
@ sub_022535B8  [arm]  addr=0x022535B8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022535B8:
    .arm
    push     {r3, lr}                 @ 022535B8 08402de9
    mov      r0, #0                   @ 022535BC 0000a0e3
    bl       sub_0225AFB4             @ 022535C0 7b1e00eb
    cmp      r0, #0                   @ 022535C4 000050e3
    popne    {r3, pc}                 @ 022535C8 0880bd18
    ldr      r0, [pc, #4]             @ 022535CC 04009fe5 | func pointer
    bl       thunk_02246874           @ 022535D0 a7ccffeb
    pop      {r3, pc}                 @ 022535D4 0880bde8
    .word    0x022535DC          @ 022535D8 | func pointer -> sub_022535DC

@ ======================================================================
@ sub_022535DC  [arm]  addr=0x022535DC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022536AC, thunk_022535EC
@   - Called from 0 known site(s)
@ ======================================================================
sub_022535DC:
    .arm
    push     {r3, lr}                 @ 022535DC 08402de9
    bl       sub_022536AC             @ 022535E0 310000eb
    bl       thunk_022535EC           @ 022535E4 000000eb
    pop      {r3, pc}                 @ 022535E8 0880bde8

@ ======================================================================
@ thunk_022535EC  [arm]  addr=0x022535EC size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_022535EC:
    .arm
    bx       lr                       @ 022535EC 1eff2fe1

@ ======================================================================
@ display_022535F0  [arm]  addr=0x022535F0 size=0x44  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022535F0:
    .arm
    push     {r3, r4, r5, lr}         @ 022535F0 38402de9
    mov      r5, #3                   @ 022535F4 0350a0e3
    mov      r1, #1                   @ 022535F8 0110a0e3
    mov      r4, #8                   @ 022535FC 0840a0e3
    mov      r0, r5                   @ 02253600 0500a0e1
    mov      r2, r1                   @ 02253604 0120a0e1
    mov      r3, r4                   @ 02253608 0430a0e1
    bl       display_0225AFD8         @ 0225360C 711e00eb
    mov      r0, r5                   @ 02253610 0500a0e1
    mov      r3, r4                   @ 02253614 0430a0e1
    mov      r1, #0                   @ 02253618 0010a0e3
    mov      r2, #0x15                @ 0225361C 1520a0e3
    bl       display_0225AFD8         @ 02253620 6c1e00eb
    ldr      r0, [pc, #4]             @ 02253624 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253628 91ccffeb
    pop      {r3, r4, r5, pc}         @ 0225362C 3880bde8
    .word    0x02253634          @ 02253630 | func pointer -> sub_02253634

@ ======================================================================
@ sub_02253634  [arm]  addr=0x02253634 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246884, sub_022468C0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253634:
    .arm
    push     {r3, r4, r5, lr}         @ 02253634 38402de9
    mov      r5, #1                   @ 02253638 0150a0e3
    mov      r0, r5                   @ 0225363C 0500a0e1
    bl       sub_0225AFB4             @ 02253640 5b1e00eb
    cmp      r0, #0                   @ 02253644 000050e3
    popne    {r3, r4, r5, pc}         @ 02253648 3880bd18
    mov      r4, #0                   @ 0225364C 0040a0e3
    mov      r0, r4                   @ 02253650 0400a0e1
    bl       sub_0225AFB4             @ 02253654 561e00eb
    cmp      r0, #0                   @ 02253658 000050e3
    popne    {r3, r4, r5, pc}         @ 0225365C 3880bd18
    mov      r0, r4                   @ 02253660 0400a0e1
    bl       sub_0225B6DC             @ 02253664 1c2000eb
    bl       sub_02242B88             @ 02253668 46bdffeb
    mov      r0, r5                   @ 0225366C 0500a0e1
    mov      r1, r5                   @ 02253670 0510a0e1
    bl       gx_disp_layers_off       @ 02253674 122100eb
    mov      r0, r4                   @ 02253678 0400a0e1
    mov      r1, #0x15                @ 0225367C 1510a0e3
    bl       gx_disp_layers_off       @ 02253680 0f2100eb
    mov      r0, r4                   @ 02253684 0400a0e1
    mov      r1, r4                   @ 02253688 0410a0e1
    bl       sub_02246884             @ 0225368C 7cccffeb
    mov      r0, r4                   @ 02253690 0400a0e1
    mov      r1, #2                   @ 02253694 0210a0e3
    bl       sub_022468C0             @ 02253698 88ccffeb
    ldr      r0, [pc, #4]             @ 0225369C 04009fe5 | func pointer
    bl       thunk_02246874           @ 022536A0 73ccffeb
    pop      {r3, r4, r5, pc}         @ 022536A4 3880bde8
    .word    0x02253240          @ 022536A8 | func pointer -> sub_02253240

@ ======================================================================
@ sub_022536AC  [arm]  addr=0x022536AC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_022536AC:
    .arm
    push     {r3, lr}                 @ 022536AC 08402de9
    ldr      r1, [pc, #0x20]          @ 022536B0 20109fe5
    ldrb     r0, [r1]                 @ 022536B4 0000d1e5
    add      r0, r0, #1               @ 022536B8 010080e2
    and      r2, r0, #0xff            @ 022536BC ff2000e2
    strb     r0, [r1]                 @ 022536C0 0000c1e5
    cmp      r2, #0x78                @ 022536C4 780052e3
    poplo    {r3, pc}                 @ 022536C8 0880bd38
    ldr      r0, [pc, #8]             @ 022536CC 08009fe5 | func pointer
    bl       thunk_02246874           @ 022536D0 67ccffeb
    pop      {r3, pc}                 @ 022536D4 0880bde8
    .word    0x02264024          @ 022536D8
    .word    0x022535F0          @ 022536DC | func pointer -> display_022535F0

@ ======================================================================
@ sub_022536E0  [arm]  addr=0x022536E0 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02253730, sub_022430C4, display_02242AB0, sub_02242C64, sub_02242CEC, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022536E0:
    .arm
    push     {r4, lr}                 @ 022536E0 10402de9
    ldr      r0, [pc, #0x3c]          @ 022536E4 3c009fe5
    mov      r4, #0                   @ 022536E8 0040a0e3
    strb     r4, [r0]                 @ 022536EC 0040c0e5
    bl       display_02253730         @ 022536F0 0e0000eb
    mov      r0, #8                   @ 022536F4 0800a0e3
    bl       sub_022430C4             @ 022536F8 71beffeb
    mov      r0, #0x38                @ 022536FC 3800a0e3
    mov      r2, r4                   @ 02253700 0420a0e1
    sub      r1, r0, #0x39            @ 02253704 391040e2
    bl       display_02242AB0         @ 02253708 e8bcffeb
    mov      r0, #1                   @ 0225370C 0100a0e3
    bl       sub_02242C64             @ 02253710 53bdffeb
    mov      r0, #0x27                @ 02253714 2700a0e3
    bl       sub_02242CEC             @ 02253718 73bdffeb
    ldr      r0, [pc, #8]             @ 0225371C 08009fe5 | func pointer
    bl       thunk_02246874           @ 02253720 53ccffeb
    pop      {r4, pc}                 @ 02253724 1080bde8
    .word    0x02264028          @ 02253728
    .word    0x022537D8          @ 0225372C | func pointer -> display_022537D8

@ ======================================================================
@ display_02253730  [arm]  addr=0x02253730 size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep2.ncg.l" | "char/ybBgStep2.ncl.l" | "char/xb3Multi.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02253730:
    .arm
    push     {r3, lr}                 @ 02253730 08402de9
    ldr      r0, [pc, #0x7c]          @ 02253734 7c009fe5 | string "char/jbBgStep2.ncg.l"
    ldr      r1, [pc, #0x7c]          @ 02253738 7c109fe5 | func pointer
    bl       sub_02242C24             @ 0225373C 38bdffeb
    ldr      r0, [pc, #0x78]          @ 02253740 78009fe5 | string "char/ybBgStep2.ncl.l"
    ldr      r1, [pc, #0x78]          @ 02253744 78109fe5 | func pointer
    bl       sub_02242C24             @ 02253748 35bdffeb
    ldr      r0, [pc, #0x74]          @ 0225374C 74009fe5 | string "char/xb3Multi.nsc.l"
    ldr      r1, [pc, #0x74]          @ 02253750 74109fe5 | func pointer
    bl       sub_02242C24             @ 02253754 32bdffeb
    ldr      r3, [pc, #0x70]          @ 02253758 70309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 0225375C 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02253760 b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02253764 012a43e2
    bic      r0, r0, #3               @ 02253768 0300c0e3
    orr      r0, r0, #3               @ 0225376C 030080e3
    strh     r0, [r3]                 @ 02253770 b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02253774 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02253778 0300c0e3
    orr      r0, r0, #3               @ 0225377C 030080e3
    strh     r0, [r3, #2]             @ 02253780 b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02253784 b000d2e1
    bic      r0, r0, #3               @ 02253788 0300c0e3
    orr      r0, r0, #3               @ 0225378C 030080e3
    strh     r0, [r2]                 @ 02253790 b000c2e1
    ldrh     r0, [r1]                 @ 02253794 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02253798 0300c0e3
    orr      r0, r0, #3               @ 0225379C 030080e3
    strh     r0, [r1]                 @ 022537A0 b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 022537A4 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 022537A8 0300c0e3
    orr      r0, r0, #3               @ 022537AC 030080e3
    strh     r0, [r1, #2]             @ 022537B0 b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 022537B4 0880bde8
    .word    0x0226124C          @ 022537B8 | ptr to string "char/jbBgStep2.ncg.l"
    .word    0x02002C80          @ 022537BC
    .word    0x02261264          @ 022537C0 | ptr to string "char/ybBgStep2.ncl.l"
    .word    0x02002440          @ 022537C4
    .word    0x0226127C          @ 022537C8 | ptr to string "char/xb3Multi.nsc.l"
    .word    0x02002900          @ 022537CC
    .word    0x04001008          @ 022537D0 | HW: Engine B display regs
    .word    0x0400000A          @ 022537D4 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_022537D8  [arm]  addr=0x022537D8 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_022537D8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 022537D8 f0412de9
    mov      r7, #1                   @ 022537DC 0170a0e3
    mov      r8, #2                   @ 022537E0 0280a0e3
    mov      r6, #8                   @ 022537E4 0860a0e3
    mov      r0, r8                   @ 022537E8 0800a0e1
    mov      r1, r7                   @ 022537EC 0710a0e1
    mov      r2, r7                   @ 022537F0 0720a0e1
    mov      r3, r6                   @ 022537F4 0630a0e1
    bl       display_0225AFD8         @ 022537F8 f61d00eb
    mov      r5, #0                   @ 022537FC 0050a0e3
    mov      r4, #0x15                @ 02253800 1540a0e3
    mov      r0, r8                   @ 02253804 0800a0e1
    mov      r1, r5                   @ 02253808 0510a0e1
    mov      r2, r4                   @ 0225380C 0420a0e1
    mov      r3, r6                   @ 02253810 0630a0e1
    bl       display_0225AFD8         @ 02253814 ef1d00eb
    mov      r0, r7                   @ 02253818 0700a0e1
    mov      r1, r7                   @ 0225381C 0710a0e1
    bl       gx_disp_layers_on        @ 02253820 922000eb
    mov      r0, r5                   @ 02253824 0500a0e1
    mov      r1, r4                   @ 02253828 0410a0e1
    bl       gx_disp_layers_on        @ 0225382C 8f2000eb
    ldr      r0, [pc, #4]             @ 02253830 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253834 0eccffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02253838 f081bde8
    .word    0x02253840          @ 0225383C | func pointer -> sub_02253840

@ ======================================================================
@ sub_02253840  [arm]  addr=0x02253840 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253840:
    .arm
    push     {r3, lr}                 @ 02253840 08402de9
    mov      r0, #1                   @ 02253844 0100a0e3
    bl       sub_0225AFB4             @ 02253848 d91d00eb
    cmp      r0, #0                   @ 0225384C 000050e3
    popne    {r3, pc}                 @ 02253850 0880bd18
    mov      r0, #0                   @ 02253854 0000a0e3
    bl       sub_0225AFB4             @ 02253858 d51d00eb
    cmp      r0, #0                   @ 0225385C 000050e3
    popne    {r3, pc}                 @ 02253860 0880bd18
    mov      r0, #6                   @ 02253864 0600a0e3
    bl       sub_02242CB4             @ 02253868 11bdffeb
    ldr      r0, [pc, #4]             @ 0225386C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253870 ffcbffeb
    pop      {r3, pc}                 @ 02253874 0880bde8
    .word    0x0225387C          @ 02253878 | func pointer -> sub_0225387C

@ ======================================================================
@ sub_0225387C  [arm]  addr=0x0225387C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225387C:
    .arm
    push     {r3, lr}                 @ 0225387C 08402de9
    bl       sub_02242564             @ 02253880 37bbffeb
    cmn      r0, #2                   @ 02253884 020070e3
    popeq    {r3, pc}                 @ 02253888 0880bd08
    bl       sub_022425D4             @ 0225388C 50bbffeb
    ldr      r0, [pc, #4]             @ 02253890 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253894 f6cbffeb
    pop      {r3, pc}                 @ 02253898 0880bde8
    .word    0x022538A0          @ 0225389C | func pointer -> sub_022538A0

@ ======================================================================
@ sub_022538A0  [arm]  addr=0x022538A0 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022538B4, thunk_022538F0, sub_022538F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_022538A0:
    .arm
    push     {r3, lr}                 @ 022538A0 08402de9
    bl       sub_022538B4             @ 022538A4 020000eb
    bl       thunk_022538F0           @ 022538A8 100000eb
    bl       sub_022538F4             @ 022538AC 100000eb
    pop      {r3, pc}                 @ 022538B0 0880bde8

@ ======================================================================
@ sub_022538B4  [arm]  addr=0x022538B4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578
@   - Called from 1 known site(s)
@ ======================================================================
sub_022538B4:
    .arm
    push     {r4, lr}                 @ 022538B4 10402de9
    mov      r4, #1                   @ 022538B8 0140a0e3
    mov      r0, r4                   @ 022538BC 0400a0e1
    bl       sub_0225C258             @ 022538C0 642200eb
    cmp      r0, #0                   @ 022538C4 000050e3
    beq      loc_022538D4             @ 022538C8 0100000a
    mov      r0, r4                   @ 022538CC 0400a0e1
    bl       sub_02242578             @ 022538D0 28bbffeb
loc_022538D4:
    mov      r0, #2                   @ 022538D4 0200a0e3
    bl       sub_0225C258             @ 022538D8 5e2200eb
    cmp      r0, #0                   @ 022538DC 000050e3
    popeq    {r4, pc}                 @ 022538E0 1080bd08
    mov      r0, #0                   @ 022538E4 0000a0e3
    bl       sub_02242578             @ 022538E8 22bbffeb
    pop      {r4, pc}                 @ 022538EC 1080bde8

@ ======================================================================
@ thunk_022538F0  [arm]  addr=0x022538F0 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_022538F0:
    .arm
    bx       lr                       @ 022538F0 1eff2fe1

@ ======================================================================
@ sub_022538F4  [arm]  addr=0x022538F4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_022538F4:
    .arm
    push     {r3, lr}                 @ 022538F4 08402de9
    bl       sub_02242564             @ 022538F8 19bbffeb
    cmp      r0, #0                   @ 022538FC 000050e3
    beq      loc_02253910             @ 02253900 0200000a
    cmp      r0, #1                   @ 02253904 010050e3
    beq      loc_0225391C             @ 02253908 0300000a
    pop      {r3, pc}                 @ 0225390C 0880bde8
loc_02253910:
    mov      r0, #7                   @ 02253910 0700a0e3
    bl       sub_022559E0             @ 02253914 310800eb
    b        loc_02253930             @ 02253918 040000ea
loc_0225391C:
    mov      r0, #6                   @ 0225391C 0600a0e3
    bl       sub_022559E0             @ 02253920 2e0800eb
    ldr      r0, [pc, #0x10]          @ 02253924 10009fe5
    mov      r1, #1                   @ 02253928 0110a0e3
    strb     r1, [r0]                 @ 0225392C 0010c0e5
loc_02253930:
    ldr      r0, [pc, #8]             @ 02253930 08009fe5 | func pointer
    bl       thunk_02246874           @ 02253934 cecbffeb
    pop      {r3, pc}                 @ 02253938 0880bde8
    .word    0x02264028          @ 0225393C
    .word    0x02253944          @ 02253940 | func pointer -> sub_02253944

@ ======================================================================
@ sub_02253944  [arm]  addr=0x02253944 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253944:
    .arm
    push     {r3, lr}                 @ 02253944 08402de9
    bl       sub_022425EC             @ 02253948 27bbffeb
    mov      r0, #8                   @ 0225394C 0800a0e3
    bl       sub_0225B1C4             @ 02253950 1b1e00eb
    ldr      r0, [pc, #4]             @ 02253954 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253958 c5cbffeb
    pop      {r3, pc}                 @ 0225395C 0880bde8
    .word    0x02253964          @ 02253960 | func pointer -> display_02253964

@ ======================================================================
@ display_02253964  [arm]  addr=0x02253964 size=0x68  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253964:
    .arm
    push     {r4, lr}                 @ 02253964 10402de9
    mov      r4, #1                   @ 02253968 0140a0e3
    mov      r0, r4                   @ 0225396C 0400a0e1
    bl       sub_0225AFB4             @ 02253970 8f1d00eb
    cmp      r0, #0                   @ 02253974 000050e3
    popne    {r4, pc}                 @ 02253978 1080bd18
    bl       sub_02242534             @ 0225397C ecbaffeb
    ldr      r0, [pc, #0x3c]          @ 02253980 3c009fe5
    ldrb     r0, [r0]                 @ 02253984 0000d0e5
    cmp      r0, #0                   @ 02253988 000050e3
    bne      loc_022539A4             @ 0225398C 0400001a
    mov      r1, r4                   @ 02253990 0410a0e1
    mov      r2, r4                   @ 02253994 0420a0e1
    mov      r0, #3                   @ 02253998 0300a0e3
    mov      r3, #8                   @ 0225399C 0830a0e3
    bl       display_0225AFD8         @ 022539A0 8c1d00eb
loc_022539A4:
    mov      r0, #3                   @ 022539A4 0300a0e3
    mov      r1, #0                   @ 022539A8 0010a0e3
    mov      r2, #0x15                @ 022539AC 1520a0e3
    mov      r3, #8                   @ 022539B0 0830a0e3
    bl       display_0225AFD8         @ 022539B4 871d00eb
    ldr      r0, [pc, #8]             @ 022539B8 08009fe5 | func pointer
    bl       thunk_02246874           @ 022539BC accbffeb
    pop      {r4, pc}                 @ 022539C0 1080bde8
    .word    0x02264028          @ 022539C4
    .word    0x022539CC          @ 022539C8 | func pointer -> sub_022539CC

@ ======================================================================
@ sub_022539CC  [arm]  addr=0x022539CC size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246884, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_022539CC:
    .arm
    push     {r3, lr}                 @ 022539CC 08402de9
    mov      r0, #0                   @ 022539D0 0000a0e3
    bl       sub_0225AFB4             @ 022539D4 761d00eb
    cmp      r0, #0                   @ 022539D8 000050e3
    popne    {r3, pc}                 @ 022539DC 0880bd18
    ldr      r0, [pc, #0x90]          @ 022539E0 90009fe5
    ldrb     r0, [r0]                 @ 022539E4 0000d0e5
    cmp      r0, #0                   @ 022539E8 000050e3
    bne      loc_02253A00             @ 022539EC 0300001a
    mov      r0, #1                   @ 022539F0 0100a0e3
    bl       sub_0225AFB4             @ 022539F4 6e1d00eb
    cmp      r0, #0                   @ 022539F8 000050e3
    popne    {r3, pc}                 @ 022539FC 0880bd18
loc_02253A00:
    bl       sub_022425A8             @ 02253A00 e8baffeb
    cmp      r0, #0                   @ 02253A04 000050e3
    popeq    {r3, pc}                 @ 02253A08 0880bd08
    mov      r0, #0                   @ 02253A0C 0000a0e3
    bl       sub_0225B6DC             @ 02253A10 311f00eb
    ldr      r0, [pc, #0x5c]          @ 02253A14 5c009fe5
    ldrb     r0, [r0]                 @ 02253A18 0000d0e5
    cmp      r0, #0                   @ 02253A1C 000050e3
    bne      loc_02253A34             @ 02253A20 0300001a
    bl       sub_02242B88             @ 02253A24 57bcffeb
    mov      r0, #1                   @ 02253A28 0100a0e3
    mov      r1, r0                   @ 02253A2C 0010a0e1
    bl       gx_disp_layers_off       @ 02253A30 232000eb
loc_02253A34:
    mov      r0, #0                   @ 02253A34 0000a0e3
    mov      r1, #0x15                @ 02253A38 1510a0e3
    bl       gx_disp_layers_off       @ 02253A3C 202000eb
    ldr      r0, [pc, #0x30]          @ 02253A40 30009fe5
    mov      r1, #1                   @ 02253A44 0110a0e3
    ldrb     r0, [r0]                 @ 02253A48 0000d0e5
    cmp      r0, #0                   @ 02253A4C 000050e3
    mov      r0, #2                   @ 02253A50 0200a0e3
    bne      loc_02253A68             @ 02253A54 0300001a
    bl       sub_02246884             @ 02253A58 89cbffeb
    ldr      r0, [pc, #0x18]          @ 02253A5C 18009fe5 | func pointer
    bl       thunk_02246874           @ 02253A60 83cbffeb
    pop      {r3, pc}                 @ 02253A64 0880bde8
loc_02253A68:
    bl       sub_02246884             @ 02253A68 85cbffeb
    ldr      r0, [pc, #0xc]           @ 02253A6C 0c009fe5 | func pointer
    bl       thunk_02246874           @ 02253A70 7fcbffeb
    pop      {r3, pc}                 @ 02253A74 0880bde8
    .word    0x02264028          @ 02253A78
    .word    0x022516C4          @ 02253A7C | func pointer -> sub_022516C4
    .word    0x02253AA4          @ 02253A80 | func pointer -> sub_02253AA4

@ ======================================================================
@ sub_02253A84  [arm]  addr=0x02253A84 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02253A84:
    .arm
    ldr      r0, [pc, #0x14]          @ 02253A84 14009fe5
    ldrh     r0, [r0]                 @ 02253A88 b000d0e1
    and      r0, r0, #0x8000          @ 02253A8C 020900e2
    asrs     r0, r0, #0xf             @ 02253A90 c007b0e1
    movne    r0, #1                   @ 02253A94 0100a013
    moveq    r0, #0                   @ 02253A98 0000a003
    bx       lr                       @ 02253A9C 1eff2fe1
    .word    0x02FFFFA8          @ 02253AA0

@ ======================================================================
@ sub_02253AA4  [arm]  addr=0x02253AA4 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_02253B3C, sub_022430C4, sub_02242C64, sub_02242D60, sub_02242270, sub_02256578, sub_022559E0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253AA4:
    .arm
    push     {r4, r5, lr}             @ 02253AA4 30402de9
    sub      sp, sp, #0x6c            @ 02253AA8 6cd04de2
    ldr      r0, [pc, #0x7c]          @ 02253AAC 7c009fe5
    mov      r5, #0                   @ 02253AB0 0050a0e3
    strb     r5, [r0]                 @ 02253AB4 0050c0e5
    bl       display_02253B3C         @ 02253AB8 1f0000eb
    mov      r0, #8                   @ 02253ABC 0800a0e3
    bl       sub_022430C4             @ 02253AC0 7fbdffeb
    mov      r0, #2                   @ 02253AC4 0200a0e3
    bl       sub_02242C64             @ 02253AC8 65bcffeb
    add      r0, sp, #0x16            @ 02253ACC 16008de2
    bl       sub_02007498             @ 02253AD0 70cef6eb
    add      r4, sp, #0               @ 02253AD4 00408de2
    mov      r0, r5                   @ 02253AD8 0500a0e1
    mov      r1, r4                   @ 02253ADC 0410a0e1
    mov      r2, #0x16                @ 02253AE0 1620a0e3
    bl       sub_02007E90             @ 02253AE4 e9d0f6eb
    ldrh     r2, [sp, #0x30]          @ 02253AE8 b023dde1
    add      r0, sp, #0x1a            @ 02253AEC 1a008de2
    mov      r1, r4                   @ 02253AF0 0410a0e1
    lsl      r2, r2, #1               @ 02253AF4 8220a0e1
    bl       sub_02007EA8             @ 02253AF8 ead0f6eb
    mov      r0, r4                   @ 02253AFC 0400a0e1
    mov      r1, #0x28                @ 02253B00 2810a0e3
    bl       sub_02242D60             @ 02253B04 95bcffeb
    mov      r0, r5                   @ 02253B08 0500a0e1
    bl       sub_02242270             @ 02253B0C d7b9ffeb
    ldr      r0, [pc, #0x1c]          @ 02253B10 1c009fe5 | func pointer
    bl       sub_02256578             @ 02253B14 970a00eb
    mov      r0, #0xb                 @ 02253B18 0b00a0e3
    bl       sub_022559E0             @ 02253B1C af0700eb
    ldr      r0, [pc, #0x10]          @ 02253B20 10009fe5 | func pointer
    bl       thunk_02246874           @ 02253B24 52cbffeb
    add      sp, sp, #0x6c            @ 02253B28 6cd08de2
    pop      {r4, r5, pc}             @ 02253B2C 3080bde8
    .word    0x0226402C          @ 02253B30
    .word    0x02253E90          @ 02253B34 | func pointer -> sub_02253E90
    .word    0x02253BE4          @ 02253B38 | func pointer -> display_02253BE4

@ ======================================================================
@ display_02253B3C  [arm]  addr=0x02253B3C size=0xA8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
@   - References strings: "char/jbBgStep3.ncg.l" | "char/ybBgStep3.ncl.l" | "char/jb4Usb.nsc.l"
@   - Calls: sub_02242C24
@   - Called from 1 known site(s)
@ ======================================================================
display_02253B3C:
    .arm
    push     {r3, lr}                 @ 02253B3C 08402de9
    ldr      r0, [pc, #0x7c]          @ 02253B40 7c009fe5 | string "char/jbBgStep3.ncg.l"
    ldr      r1, [pc, #0x7c]          @ 02253B44 7c109fe5 | func pointer
    bl       sub_02242C24             @ 02253B48 35bcffeb
    ldr      r0, [pc, #0x78]          @ 02253B4C 78009fe5 | string "char/ybBgStep3.ncl.l"
    ldr      r1, [pc, #0x78]          @ 02253B50 78109fe5 | func pointer
    bl       sub_02242C24             @ 02253B54 32bcffeb
    ldr      r0, [pc, #0x74]          @ 02253B58 74009fe5 | string "char/jb4Usb.nsc.l"
    ldr      r1, [pc, #0x74]          @ 02253B5C 74109fe5 | func pointer
    bl       sub_02242C24             @ 02253B60 2fbcffeb
    ldr      r3, [pc, #0x70]          @ 02253B64 70309fe5 | HW: Engine B display regs
    ldr      r1, [pc, #0x70]          @ 02253B68 70109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r3]                 @ 02253B6C b000d3e1 | HW: Engine B display regs
    sub      r2, r3, #0x1000          @ 02253B70 012a43e2
    bic      r0, r0, #3               @ 02253B74 0300c0e3
    orr      r0, r0, #3               @ 02253B78 030080e3
    strh     r0, [r3]                 @ 02253B7C b000c3e1 | HW: Engine B display regs
    ldrh     r0, [r3, #2]             @ 02253B80 b200d3e1 | HW: Engine B display regs
    bic      r0, r0, #3               @ 02253B84 0300c0e3
    orr      r0, r0, #3               @ 02253B88 030080e3
    strh     r0, [r3, #2]             @ 02253B8C b200c3e1 | HW: Engine B display regs
    ldrh     r0, [r2]                 @ 02253B90 b000d2e1
    bic      r0, r0, #3               @ 02253B94 0300c0e3
    orr      r0, r0, #3               @ 02253B98 030080e3
    strh     r0, [r2]                 @ 02253B9C b000c2e1
    ldrh     r0, [r1]                 @ 02253BA0 b000d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02253BA4 0300c0e3
    orr      r0, r0, #3               @ 02253BA8 030080e3
    strh     r0, [r1]                 @ 02253BAC b000c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     r0, [r1, #2]             @ 02253BB0 b200d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #3               @ 02253BB4 0300c0e3
    orr      r0, r0, #3               @ 02253BB8 030080e3
    strh     r0, [r1, #2]             @ 02253BBC b200c1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    pop      {r3, pc}                 @ 02253BC0 0880bde8
    .word    0x02261290          @ 02253BC4 | ptr to string "char/jbBgStep3.ncg.l"
    .word    0x02002C80          @ 02253BC8
    .word    0x022612A8          @ 02253BCC | ptr to string "char/ybBgStep3.ncl.l"
    .word    0x02002440          @ 02253BD0
    .word    0x022612C0          @ 02253BD4 | ptr to string "char/jb4Usb.nsc.l"
    .word    0x02002900          @ 02253BD8
    .word    0x04001008          @ 02253BDC | HW: Engine B display regs
    .word    0x0400000A          @ 02253BE0 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_02253BE4  [arm]  addr=0x02253BE4 size=0x3C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_0225AFD8, gx_disp_layers_on, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253BE4:
    .arm
    push     {r3, r4, r5, lr}         @ 02253BE4 38402de9
    mov      r5, #0                   @ 02253BE8 0050a0e3
    mov      r4, #0x15                @ 02253BEC 1540a0e3
    mov      r1, r5                   @ 02253BF0 0510a0e1
    mov      r2, r4                   @ 02253BF4 0420a0e1
    mov      r0, #2                   @ 02253BF8 0200a0e3
    mov      r3, #8                   @ 02253BFC 0830a0e3
    bl       display_0225AFD8         @ 02253C00 f41c00eb
    mov      r0, r5                   @ 02253C04 0500a0e1
    mov      r1, r4                   @ 02253C08 0410a0e1
    bl       gx_disp_layers_on        @ 02253C0C 971f00eb
    ldr      r0, [pc, #4]             @ 02253C10 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253C14 16cbffeb
    pop      {r3, r4, r5, pc}         @ 02253C18 3880bde8
    .word    0x02253C20          @ 02253C1C | func pointer -> sub_02253C20

@ ======================================================================
@ sub_02253C20  [arm]  addr=0x02253C20 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242CB4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253C20:
    .arm
    push     {r3, lr}                 @ 02253C20 08402de9
    mov      r0, #0                   @ 02253C24 0000a0e3
    bl       sub_0225AFB4             @ 02253C28 e11c00eb
    cmp      r0, #0                   @ 02253C2C 000050e3
    popne    {r3, pc}                 @ 02253C30 0880bd18
    mov      r0, #2                   @ 02253C34 0200a0e3
    bl       sub_02242CB4             @ 02253C38 1dbcffeb
    ldr      r0, [pc, #4]             @ 02253C3C 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253C40 0bcbffeb
    pop      {r3, pc}                 @ 02253C44 0880bde8
    .word    0x02253C4C          @ 02253C48 | func pointer -> sub_02253C4C

@ ======================================================================
@ sub_02253C4C  [arm]  addr=0x02253C4C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_022425D4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253C4C:
    .arm
    push     {r3, lr}                 @ 02253C4C 08402de9
    bl       sub_02242564             @ 02253C50 43baffeb
    cmn      r0, #2                   @ 02253C54 020070e3
    popeq    {r3, pc}                 @ 02253C58 0880bd08
    bl       sub_022425D4             @ 02253C5C 5cbaffeb
    ldr      r0, [pc, #4]             @ 02253C60 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253C64 02cbffeb
    pop      {r3, pc}                 @ 02253C68 0880bde8
    .word    0x02253C70          @ 02253C6C | func pointer -> sub_02253C70

@ ======================================================================
@ sub_02253C70  [arm]  addr=0x02253C70 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02253C84, thunk_02253CBC, sub_02253CC0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253C70:
    .arm
    push     {r3, lr}                 @ 02253C70 08402de9
    bl       sub_02253C84             @ 02253C74 020000eb
    bl       thunk_02253CBC           @ 02253C78 0f0000eb
    bl       sub_02253CC0             @ 02253C7C 0f0000eb
    pop      {r3, pc}                 @ 02253C80 0880bde8

@ ======================================================================
@ sub_02253C84  [arm]  addr=0x02253C84 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C258, sub_02242578, sub_02253A84
@   - Called from 1 known site(s)
@ ======================================================================
sub_02253C84:
    .arm
    push     {r3, lr}                 @ 02253C84 08402de9
    mov      r0, #2                   @ 02253C88 0200a0e3
    bl       sub_0225C258             @ 02253C8C 712100eb
    cmp      r0, #0                   @ 02253C90 000050e3
    beq      loc_02253CA4             @ 02253C94 0200000a
    mov      r0, #0                   @ 02253C98 0000a0e3
    bl       sub_02242578             @ 02253C9C 35baffeb
    pop      {r3, pc}                 @ 02253CA0 0880bde8
loc_02253CA4:
    bl       sub_02253A84             @ 02253CA4 76ffffeb
    cmp      r0, #0                   @ 02253CA8 000050e3
    popeq    {r3, pc}                 @ 02253CAC 0880bd08
    mov      r0, #0                   @ 02253CB0 0000a0e3
    bl       sub_02242578             @ 02253CB4 2fbaffeb
    pop      {r3, pc}                 @ 02253CB8 0880bde8

@ ======================================================================
@ thunk_02253CBC  [arm]  addr=0x02253CBC size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02253CBC:
    .arm
    bx       lr                       @ 02253CBC 1eff2fe1

@ ======================================================================
@ sub_02253CC0  [arm]  addr=0x02253CC0 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02242564, sub_02255A48, sub_022559E0, thunk_02246874
@   - Called from 1 known site(s)
@ ======================================================================
sub_02253CC0:
    .arm
    push     {r4, lr}                 @ 02253CC0 10402de9
    ldr      r4, [pc, #0x34]          @ 02253CC4 34409fe5
    ldrb     r0, [r4]                 @ 02253CC8 0000d4e5
    cmp      r0, #0                   @ 02253CCC 000050e3
    popne    {r4, pc}                 @ 02253CD0 1080bd18
    bl       sub_02242564             @ 02253CD4 22baffeb
    cmp      r0, #0                   @ 02253CD8 000050e3
    popne    {r4, pc}                 @ 02253CDC 1080bd18
    mov      r0, #2                   @ 02253CE0 0200a0e3
    strb     r0, [r4]                 @ 02253CE4 0000c4e5
    bl       sub_02255A48             @ 02253CE8 560700eb
    mov      r0, #7                   @ 02253CEC 0700a0e3
    bl       sub_022559E0             @ 02253CF0 3a0700eb
    ldr      r0, [pc, #8]             @ 02253CF4 08009fe5 | func pointer
    bl       thunk_02246874           @ 02253CF8 ddcaffeb
    pop      {r4, pc}                 @ 02253CFC 1080bde8
    .word    0x0226402C          @ 02253D00
    .word    0x02253D08          @ 02253D04 | func pointer -> sub_02253D08

@ ======================================================================
@ sub_02253D08  [arm]  addr=0x02253D08 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022425EC, sub_0225B1C4, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253D08:
    .arm
    push     {r3, lr}                 @ 02253D08 08402de9
    bl       sub_022425EC             @ 02253D0C 36baffeb
    mov      r0, #8                   @ 02253D10 0800a0e3
    bl       sub_0225B1C4             @ 02253D14 2a1d00eb
    ldr      r0, [pc, #4]             @ 02253D18 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253D1C d4caffeb
    pop      {r3, pc}                 @ 02253D20 0880bde8
    .word    0x02253D28          @ 02253D24 | func pointer -> display_02253D28

@ ======================================================================
@ display_02253D28  [arm]  addr=0x02253D28 size=0x70  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_02242534, display_0225AFD8, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
display_02253D28:
    .arm
    push     {r4, lr}                 @ 02253D28 10402de9
    mov      r4, #1                   @ 02253D2C 0140a0e3
    mov      r0, r4                   @ 02253D30 0400a0e1
    bl       sub_0225AFB4             @ 02253D34 9e1c00eb
    cmp      r0, #0                   @ 02253D38 000050e3
    popne    {r4, pc}                 @ 02253D3C 1080bd18
    bl       sub_02242534             @ 02253D40 fbb9ffeb
    ldr      r0, [pc, #0x44]          @ 02253D44 44009fe5
    ldrb     r0, [r0]                 @ 02253D48 0000d0e5
    add      r0, r0, #0xfe            @ 02253D4C fe0080e2
    and      r0, r0, #0xff            @ 02253D50 ff0000e2
    cmp      r0, #1                   @ 02253D54 010050e3
    bhi      loc_02253D70             @ 02253D58 0400008a
    mov      r1, r4                   @ 02253D5C 0410a0e1
    mov      r2, r4                   @ 02253D60 0420a0e1
    mov      r0, #3                   @ 02253D64 0300a0e3
    mov      r3, #8                   @ 02253D68 0830a0e3
    bl       display_0225AFD8         @ 02253D6C 991c00eb
loc_02253D70:
    mov      r0, #3                   @ 02253D70 0300a0e3
    mov      r1, #0                   @ 02253D74 0010a0e3
    mov      r2, #0x15                @ 02253D78 1520a0e3
    mov      r3, #8                   @ 02253D7C 0830a0e3
    bl       display_0225AFD8         @ 02253D80 941c00eb
    ldr      r0, [pc, #8]             @ 02253D84 08009fe5 | func pointer
    bl       thunk_02246874           @ 02253D88 b9caffeb
    pop      {r4, pc}                 @ 02253D8C 1080bde8
    .word    0x0226402C          @ 02253D90
    .word    0x02253D98          @ 02253D94 | func pointer -> sub_02253D98

@ ======================================================================
@ sub_02253D98  [arm]  addr=0x02253D98 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225AFB4, sub_022425A8, sub_02256720, sub_0224233C, sub_0225B6DC, sub_02242B88, gx_disp_layers_off, sub_02246884 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253D98:
    .arm
    push     {r4, lr}                 @ 02253D98 10402de9
    mov      r0, #0                   @ 02253D9C 0000a0e3
    bl       sub_0225AFB4             @ 02253DA0 831c00eb
    cmp      r0, #0                   @ 02253DA4 000050e3
    popne    {r4, pc}                 @ 02253DA8 1080bd18
    ldr      r0, [pc, #0xcc]          @ 02253DAC cc009fe5
    ldrb     r0, [r0]                 @ 02253DB0 0000d0e5
    cmp      r0, #2                   @ 02253DB4 020050e3
    bne      loc_02253DCC             @ 02253DB8 0300001a
    mov      r0, #1                   @ 02253DBC 0100a0e3
    bl       sub_0225AFB4             @ 02253DC0 7b1c00eb
    cmp      r0, #0                   @ 02253DC4 000050e3
    popne    {r4, pc}                 @ 02253DC8 1080bd18
loc_02253DCC:
    bl       sub_022425A8             @ 02253DCC f5b9ffeb
    cmp      r0, #0                   @ 02253DD0 000050e3
    popeq    {r4, pc}                 @ 02253DD4 1080bd08
    bl       sub_02256720             @ 02253DD8 500a00eb
    bl       sub_0224233C             @ 02253DDC 56b9ffeb
    mov      r0, #0                   @ 02253DE0 0000a0e3
    bl       sub_0225B6DC             @ 02253DE4 3c1e00eb
    ldr      r0, [pc, #0x90]          @ 02253DE8 90009fe5
    ldrb     r0, [r0]                 @ 02253DEC 0000d0e5
    add      r0, r0, #0xfe            @ 02253DF0 fe0080e2
    and      r0, r0, #0xff            @ 02253DF4 ff0000e2
    cmp      r0, #1                   @ 02253DF8 010050e3
    bhi      loc_02253E10             @ 02253DFC 0300008a
    bl       sub_02242B88             @ 02253E00 60bbffeb
    mov      r0, #1                   @ 02253E04 0100a0e3
    mov      r1, r0                   @ 02253E08 0010a0e1
    bl       gx_disp_layers_off       @ 02253E0C 2c1f00eb
loc_02253E10:
    mov      r4, #0                   @ 02253E10 0040a0e3
    mov      r0, r4                   @ 02253E14 0400a0e1
    mov      r1, #0x15                @ 02253E18 1510a0e3
    bl       gx_disp_layers_off       @ 02253E1C 281f00eb
    ldr      r0, [pc, #0x58]          @ 02253E20 58009fe5
    ldrb     r0, [r0]                 @ 02253E24 0000d0e5
    cmp      r0, #2                   @ 02253E28 020050e3
    bne      loc_02253E48             @ 02253E2C 0500001a
    mov      r0, #2                   @ 02253E30 0200a0e3
    mov      r1, #1                   @ 02253E34 0110a0e3
    bl       sub_02246884             @ 02253E38 91caffeb
    ldr      r0, [pc, #0x40]          @ 02253E3C 40009fe5 | func pointer
    bl       thunk_02246874           @ 02253E40 8bcaffeb
    pop      {r4, pc}                 @ 02253E44 1080bde8
loc_02253E48:
    cmp      r0, #3                   @ 02253E48 030050e3
    bne      loc_02253E68             @ 02253E4C 0500001a
    mov      r0, #2                   @ 02253E50 0200a0e3
    mov      r1, #1                   @ 02253E54 0110a0e3
    bl       sub_02246884             @ 02253E58 89caffeb
    ldr      r0, [pc, #0x24]          @ 02253E5C 24009fe5 | func pointer
    bl       thunk_02246874           @ 02253E60 83caffeb
    pop      {r4, pc}                 @ 02253E64 1080bde8
loc_02253E68:
    mov      r0, r4                   @ 02253E68 0400a0e1
    mov      r1, r4                   @ 02253E6C 0410a0e1
    bl       sub_02246884             @ 02253E70 83caffeb
    ldr      r0, [pc, #0x10]          @ 02253E74 10009fe5 | func pointer
    bl       thunk_02246874           @ 02253E78 7dcaffeb
    pop      {r4, pc}                 @ 02253E7C 1080bde8
    .word    0x0226402C          @ 02253E80
    .word    0x022516C4          @ 02253E84 | func pointer -> sub_022516C4
    .word    0x022536E0          @ 02253E88 | func pointer -> sub_022536E0
    .word    0x022534BC          @ 02253E8C | func pointer -> display_022534BC

@ ======================================================================
@ sub_02253E90  [arm]  addr=0x02253E90 size=0x108  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253E90:
    .arm
    push     {r3, r4, lr}             @ 02253E90 18402de9
    sub      sp, sp, #4               @ 02253E94 04d04de2
    ldr      r1, [pc, #0xe8]          @ 02253E98 e8109fe5
    ldrb     r2, [r1]                 @ 02253E9C 0020d1e5
    cmp      r2, #0                   @ 02253EA0 000052e3
    addne    sp, sp, #4               @ 02253EA4 04d08d12
    popne    {r3, r4, pc}             @ 02253EA8 1880bd18
    cmp      r0, #3                   @ 02253EAC 030050e3
    addls    pc, pc, r0, lsl #2       @ 02253EB0 00f18f90
    b        loc_02253F80             @ 02253EB4 310000ea
    .word    0xEA000002          @ 02253EB8
    .word    0xEA000012          @ 02253EBC
    .word    0xEA000018          @ 02253EC0
    .word    0xEA000026          @ 02253EC4
    .word    0xE3A00003          @ 02253EC8
    .word    0xE5C10000          @ 02253ECC
    .word    0xEB0006DC          @ 02253ED0
    .word    0xE3A00012          @ 02253ED4
    .word    0xEB0006C0          @ 02253ED8
    .word    0xE3A01001          @ 02253EDC
    .word    0xE3A04000          @ 02253EE0
    .word    0xE1A02001          @ 02253EE4
    .word    0xE2413002          @ 02253EE8
    .word    0xE3A00010          @ 02253EEC
    .word    0xE58D4000          @ 02253EF0
    .word    0xEB000B50          @ 02253EF4
    .word    0xEBFFB9BB          @ 02253EF8
    .word    0xE59F0088          @ 02253EFC
    .word    0xEBFFCA5B          @ 02253F00
    .word    0xE28DD004          @ 02253F04
    .word    0xE8BD8018          @ 02253F08
    .word    0xE3A00001          @ 02253F0C
    .word    0xE5C10000          @ 02253F10
    .word    0xEB0006CB          @ 02253F14
    .word    0xE59F0070          @ 02253F18
    .word    0xEBFFCA54          @ 02253F1C
    .word    0xE28DD004          @ 02253F20
    .word    0xE8BD8018          @ 02253F24
    .word    0xEB0006C6          @ 02253F28
    .word    0xE3A04000          @ 02253F2C
    .word    0xE1A00004          @ 02253F30
    .word    0xEB000A30          @ 02253F34
    .word    0xE3A02001          @ 02253F38
    .word    0xE1A01004          @ 02253F3C
    .word    0xE2423002          @ 02253F40
    .word    0xE3A00011          @ 02253F44
    .word    0xE58D4000          @ 02253F48
    .word    0xEB000B3A          @ 02253F4C
    .word    0xEBFFB9A5          @ 02253F50
    .word    0xE59F0038          @ 02253F54
    .word    0xEBFFCA45          @ 02253F58
    .word    0xE28DD004          @ 02253F5C
    .word    0xE8BD8018          @ 02253F60
    .word    0xE3A00002          @ 02253F64
    .word    0xE5C10000          @ 02253F68
    .word    0xEB0006B5          @ 02253F6C
    .word    0xE3A00009          @ 02253F70
    .word    0xEB000699          @ 02253F74
    .word    0xE59F0010          @ 02253F78
    .word    0xEBFFCA3C          @ 02253F7C
loc_02253F80:
    add      sp, sp, #4               @ 02253F80 04d08de2
    pop      {r3, r4, pc}             @ 02253F84 1880bde8
    .word    0x0226402C          @ 02253F88
    .word    0x02253F98          @ 02253F8C | func pointer -> sub_02253F98
    .word    0x02253D08          @ 02253F90 | func pointer -> sub_02253D08
    .word    0x02253FE4          @ 02253F94 | func pointer -> sub_02253FE4

@ ======================================================================
@ sub_02253F98  [arm]  addr=0x02253F98 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253F98:
    .arm
    push     {r3, lr}                 @ 02253F98 08402de9
    bl       sub_02256F9C             @ 02253F9C fe0b00eb
    cmp      r0, #0                   @ 02253FA0 000050e3
    popne    {r3, pc}                 @ 02253FA4 0880bd18
    mov      r0, #6                   @ 02253FA8 0600a0e3
    bl       sub_022559E0             @ 02253FAC 8b0600eb
    bl       sub_02256F58             @ 02253FB0 e80b00eb
    ldr      r0, [pc, #4]             @ 02253FB4 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253FB8 2dcaffeb
    pop      {r3, pc}                 @ 02253FBC 0880bde8
    .word    0x02253FC4          @ 02253FC0 | func pointer -> sub_02253FC4

@ ======================================================================
@ sub_02253FC4  [arm]  addr=0x02253FC4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253FC4:
    .arm
    push     {r3, lr}                 @ 02253FC4 08402de9
    bl       sub_02256FB0             @ 02253FC8 f80b00eb
    cmp      r0, #0                   @ 02253FCC 000050e3
    popne    {r3, pc}                 @ 02253FD0 0880bd18
    ldr      r0, [pc, #4]             @ 02253FD4 04009fe5 | func pointer
    bl       thunk_02246874           @ 02253FD8 25caffeb
    pop      {r3, pc}                 @ 02253FDC 0880bde8
    .word    0x02253D08          @ 02253FE0 | func pointer -> sub_02253D08

@ ======================================================================
@ sub_02253FE4  [arm]  addr=0x02253FE4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256F9C, sub_022559E0, sub_02256F58, thunk_02246874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02253FE4:
    .arm
    push     {r3, lr}                 @ 02253FE4 08402de9
    bl       sub_02256F9C             @ 02253FE8 eb0b00eb
    cmp      r0, #0                   @ 02253FEC 000050e3
    beq      loc_0225400C             @ 02253FF0 0500000a
    cmp      r0, #1                   @ 02253FF4 010050e3
    popne    {r3, pc}                 @ 02253FF8 0880bd18
    ldr      r1, [pc, #0x2c]          @ 02253FFC 2c109fe5
    mov      r2, #3                   @ 02254000 0320a0e3
    mov      r0, #6                   @ 02254004 0600a0e3
    b        loc_02254018             @ 02254008 020000ea
loc_0225400C:
    ldr      r1, [pc, #0x1c]          @ 0225400C 1c109fe5
    mov      r2, #1                   @ 02254010 0120a0e3
    mov      r0, #7                   @ 02254014 0700a0e3
loc_02254018:
    strb     r2, [r1]                 @ 02254018 0020c1e5
    bl       sub_022559E0             @ 0225401C 6f0600eb
    bl       sub_02256F58             @ 02254020 cc0b00eb
    ldr      r0, [pc, #8]             @ 02254024 08009fe5 | func pointer
    bl       thunk_02246874           @ 02254028 11caffeb
    pop      {r3, pc}                 @ 0225402C 0880bde8
    .word    0x0226402C          @ 02254030
    .word    0x02254038          @ 02254034 | func pointer -> sub_02254038

@ ======================================================================
@ sub_02254038  [arm]  addr=0x02254038 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FB0, thunk_02246874, sub_022559E0, sub_022425D4, sub_022567FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02254038:
    .arm
    push     {r4, lr}                 @ 02254038 10402de9
    bl       sub_02256FB0             @ 0225403C db0b00eb
    cmp      r0, #0                   @ 02254040 000050e3
    popne    {r4, pc}                 @ 02254044 1080bd18
    ldr      r4, [pc, #0x3c]          @ 02254048 3c409fe5
    ldrb     r0, [r4]                 @ 0225404C 0000d4e5
    cmp      r0, #1                   @ 02254050 010050e3
    bne      loc_02254064             @ 02254054 0200001a
    ldr      r0, [pc, #0x30]          @ 02254058 30009fe5 | func pointer
    bl       thunk_02246874           @ 0225405C 04caffeb
    pop      {r4, pc}                 @ 02254060 1080bde8
loc_02254064:
    mov      r0, #0xb                 @ 02254064 0b00a0e3
    bl       sub_022559E0             @ 02254068 5c0600eb
    bl       sub_022425D4             @ 0225406C 58b9ffeb
    mov      r1, #0                   @ 02254070 0010a0e3
    ldr      r0, [pc, #0x18]          @ 02254074 18009fe5 | func pointer
    strb     r1, [r4]                 @ 02254078 0010c4e5
    bl       sub_022567FC             @ 0225407C de0900eb
    ldr      r0, [pc, #0x10]          @ 02254080 10009fe5 | func pointer
    bl       thunk_02246874           @ 02254084 fac9ffeb
    pop      {r4, pc}                 @ 02254088 1080bde8
    .word    0x0226402C          @ 0225408C
    .word    0x02253D08          @ 02254090 | func pointer -> sub_02253D08
    .word    0x02253E90          @ 02254094 | func pointer -> sub_02253E90
    .word    0x02253C70          @ 02254098 | func pointer -> sub_02253C70

@ ======================================================================
@ sub_0225409C  [arm]  addr=0x0225409C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225BE48, sub_0225D0B4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225409C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225409C 38402de9
    mov      r5, r0                   @ 022540A0 0050a0e1
    ldr      r0, [pc, #0x40]          @ 022540A4 40009fe5
    mov      r1, #4                   @ 022540A8 0410a0e3
    bl       sub_0225BE48             @ 022540AC 651f00eb
    mov      r3, r0                   @ 022540B0 0030a0e1
    ldr      r4, [pc, #0x34]          @ 022540B4 34409fe5
    mov      r0, r5                   @ 022540B8 0500a0e1
    add      r1, r3, #4               @ 022540BC 041083e2
    mov      r2, #0x600               @ 022540C0 062ca0e3
    str      r3, [r4]                 @ 022540C4 003084e5
    bl       sub_02007F3C             @ 022540C8 9bcff6eb
    ldr      r1, [pc, #0x20]          @ 022540CC 20109fe5 | func pointer
    mov      r0, #1                   @ 022540D0 0100a0e3
    mov      r2, #0                   @ 022540D4 0020a0e3
    mov      r3, #0x78                @ 022540D8 7830a0e3
    bl       sub_0225D0B4             @ 022540DC f42300eb
    ldr      r1, [r4]                 @ 022540E0 001094e5
    str      r0, [r1]                 @ 022540E4 000081e5
    pop      {r3, r4, r5, pc}         @ 022540E8 3880bde8
    .word    0x00000608          @ 022540EC
    .word    0x02264030          @ 022540F0
    .word    0x02254194          @ 022540F4 | func pointer -> sub_02254194

@ ======================================================================
@ sub_022540F8  [arm]  addr=0x022540F8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0225D178, sub_0225BE6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_022540F8:
    .arm
    push     {r3, lr}                 @ 022540F8 08402de9
    ldr      r1, [pc, #0x18]          @ 022540FC 18109fe5
    mov      r0, #1                   @ 02254100 0100a0e3
    ldr      r1, [r1]                 @ 02254104 001091e5
    ldr      r1, [r1]                 @ 02254108 001091e5
    bl       thunk_0225D178           @ 0225410C 192400eb
    ldr      r0, [pc, #8]             @ 02254110 08009fe5
    bl       sub_0225BE6C             @ 02254114 541f00eb
    pop      {r3, pc}                 @ 02254118 0880bde8
    .word    0x02264030          @ 0225411C
    .word    0x02264030          @ 02254120

@ ======================================================================
@ sub_02254124  [arm]  addr=0x02254124 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02254124:
    .arm
    ldr      r0, [pc, #0xc]           @ 02254124 0c009fe5
    mov      r1, #1                   @ 02254128 0110a0e3
    ldr      r0, [r0]                 @ 0225412C 000090e5
    strb     r1, [r0, #0x604]         @ 02254130 0416c0e5
    bx       lr                       @ 02254134 1eff2fe1
    .word    0x02264030          @ 02254138

@ ======================================================================
@ sub_0225413C  [arm]  addr=0x0225413C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225413C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225413C f0412de9
    ldr      ip, [pc, #0x48]          @ 02254140 48c09fe5
    mov      r7, r3                   @ 02254144 0370a0e1
    ldr      r3, [ip]                 @ 02254148 00309ce5
    mov      r8, r0                   @ 0225414C 0080a0e1
    add      r0, r3, #4               @ 02254150 040083e2
    add      r4, r0, r1, lsl #1       @ 02254154 814080e0
    mov      r5, #0                   @ 02254158 0050a0e3
    cmp      r7, #0                   @ 0225415C 000057e3
    pople    {r4, r5, r6, r7, r8, pc} @ 02254160 f081bdd8
    lsl      r6, r2, #1               @ 02254164 8260a0e1

@ ======================================================================
@ sub_02254168  [arm]  addr=0x02254168 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02254168
@   - Called from 1 known site(s)
@ ======================================================================
sub_02254168:
    .arm
    mov      r0, r8                   @ 02254168 0800a0e1
    mov      r1, r4                   @ 0225416C 0410a0e1
    mov      r2, r6                   @ 02254170 0620a0e1
    bl       sub_02007EA8             @ 02254174 4bcff6eb
    add      r5, r5, #1               @ 02254178 015085e2
    cmp      r5, r7                   @ 0225417C 070055e1
    add      r8, r8, #0x40            @ 02254180 408088e2
    add      r4, r4, #0x40            @ 02254184 404084e2
    blt      sub_02254168             @ 02254188 f6ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 0225418C f081bde8
    .word    0x02264030          @ 02254190

@ ======================================================================
@ sub_02254194  [arm]  addr=0x02254194 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02254194:
    .arm
    push     {r4, r5, r6, lr}         @ 02254194 70402de9
    ldr      r4, [pc, #0x40]          @ 02254198 40409fe5
    ldr      r2, [r4]                 @ 0225419C 002094e5
    ldrb     r0, [r2, #0x604]         @ 022541A0 0406d2e5
    cmp      r0, #0                   @ 022541A4 000050e3
    popeq    {r4, r5, r6, pc}         @ 022541A8 7080bd08
    mov      r6, #0x600               @ 022541AC 066ca0e3
    mov      r1, r6                   @ 022541B0 0610a0e1
    add      r0, r2, #4               @ 022541B4 040082e2
    bl       cache_mpu_02006154       @ 022541B8 e5c7f6eb
    ldr      r0, [r4]                 @ 022541BC 000094e5
    mov      r5, #0                   @ 022541C0 0050a0e3
    mov      r1, r5                   @ 022541C4 0510a0e1
    mov      r2, r6                   @ 022541C8 0620a0e1
    add      r0, r0, #4               @ 022541CC 040080e2
    bl       display_02002900         @ 022541D0 cab9f6eb
    ldr      r0, [r4]                 @ 022541D4 000094e5
    strb     r5, [r0, #0x604]         @ 022541D8 0456c0e5
    pop      {r4, r5, r6, pc}         @ 022541DC 7080bde8
    .word    0x02264030          @ 022541E0

@ ======================================================================
@ sub_022541E4  [arm]  addr=0x022541E4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D0B4
@   - Called from 4 known site(s)
@ ======================================================================
sub_022541E4:
    .arm
    push     {r3, lr}                 @ 022541E4 08402de9
    ldr      ip, [pc, #0x28]          @ 022541E8 28c09fe5
    add      r3, r0, r1, lsl #5       @ 022541EC 813280e0
    lsl      r0, r2, #5               @ 022541F0 8202a0e1
    ldr      r1, [pc, #0x20]          @ 022541F4 20109fe5 | func pointer
    str      r3, [ip, #4]             @ 022541F8 04308ce5
    add      lr, r0, #0x5000000       @ 022541FC 05e480e2
    mov      r0, #1                   @ 02254200 0100a0e3
    mov      r2, #0                   @ 02254204 0020a0e3
    mov      r3, #0x78                @ 02254208 7830a0e3
    str      lr, [ip, #8]             @ 0225420C 08e08ce5
    bl       sub_0225D0B4             @ 02254210 a72300eb
    pop      {r3, pc}                 @ 02254214 0880bde8
    .word    0x02264030          @ 02254218
    .word    0x02254220          @ 0225421C | func pointer -> sub_02254220

@ ======================================================================
@ sub_02254220  [arm]  addr=0x02254220 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225D158
@   - Called from 0 known site(s)
@ ======================================================================
sub_02254220:
    .arm
    push     {r4, lr}                 @ 02254220 10402de9
    ldr      r1, [pc, #0x1c]          @ 02254224 1c109fe5
    mov      r4, r0                   @ 02254228 0040a0e1
    mov      r2, #0x20                @ 0225422C 2020a0e3
    ldmib    r1, {r0, r1}             @ 02254230 030091e9
    bl       sub_02007EA8             @ 02254234 1bcff6eb
    mov      r1, r4                   @ 02254238 0410a0e1
    mov      r0, #1                   @ 0225423C 0100a0e3
    bl       sub_0225D158             @ 02254240 c42300eb
    pop      {r4, pc}                 @ 02254244 1080bde8
    .word    0x02264030          @ 02254248

@ ======================================================================
@ sub_0225424C  [arm]  addr=0x0225424C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225424C:
    .arm
    ldr      r2, [pc, #0x18]          @ 0225424C 18209fe5
    ldr      r1, [pc, #0x18]          @ 02254250 18109fe5 | func pointer
    str      r0, [r2, #4]             @ 02254254 040082e5
    ldr      ip, [pc, #0x14]          @ 02254258 14c09fe5 | func pointer
    mov      r0, #1                   @ 0225425C 0100a0e3
    mov      r2, #0                   @ 02254260 0020a0e3
    mov      r3, #0x78                @ 02254264 7830a0e3
    bx       ip                       @ 02254268 1cff2fe1
    .word    0x02264030          @ 0225426C
    .word    0x02254278          @ 02254270 | func pointer -> gfx_mem_02254278
    .word    0x0225D0B4          @ 02254274 | func pointer -> sub_0225D0B4

@ ======================================================================
@ gfx_mem_02254278  [arm]  addr=0x02254278 size=0x30  category=gfx_mem
@   - Accesses hardware: Palette RAM
@   - Calls: sub_0225D158
@   - Called from 0 known site(s)
@ ======================================================================
gfx_mem_02254278:
    .arm
    push     {r4, lr}                 @ 02254278 10402de9
    ldr      r1, [pc, #0x20]          @ 0225427C 20109fe5
    mov      r4, r0                   @ 02254280 0040a0e1
    ldr      r0, [r1, #4]             @ 02254284 040091e5
    mov      r1, #0x5000000           @ 02254288 0514a0e3 | HW: Palette RAM
    mov      r2, #0x200               @ 0225428C 022ca0e3
    bl       sub_02007EA8             @ 02254290 04cff6eb
    mov      r1, r4                   @ 02254294 0410a0e1
    mov      r0, #1                   @ 02254298 0100a0e3
    bl       sub_0225D158             @ 0225429C ad2300eb
    pop      {r4, pc}                 @ 022542A0 1080bde8
    .word    0x02264030          @ 022542A4

