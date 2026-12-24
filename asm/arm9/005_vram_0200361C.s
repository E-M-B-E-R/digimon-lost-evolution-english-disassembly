@ FILE 005_vram_0200361C.s  addr=0x0200361C-0x02009FD0  category=vram
@ Mostly: VRAM/WRAM bank mapping. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ vram_0200361C  [arm]  addr=0x0200361C size=0x3C  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02007C50, vram_02003E0C
@   - Called from 2 known site(s)
@ ======================================================================
vram_0200361C:
    .arm
    push     {r4, lr}                 @ 0200361C 10402de9
    ldr      r0, [pc, #0x28]          @ 02003620 28009fe5 | ptr 0x021460E4
    ldr      r0, [r0]                 @ 02003624 000090e5
    cmn      r0, #1                   @ 02003628 010070e3
    beq      loc_02003634             @ 0200362C 0000000a
    bl       sub_02007C50             @ 02003630 861100eb
loc_02003634:
    ldr      r4, [pc, #0x18]          @ 02003634 18409fe5 | ptr 0x0215C120
    ldr      r0, [r4]                 @ 02003638 000094e5
    bl       vram_02003E0C            @ 0200363C f20100eb
    mov      r0, #0                   @ 02003640 0000a0e3
    str      r0, [r4]                 @ 02003644 000084e5
    str      r0, [r4, #0x10]          @ 02003648 100084e5
    pop      {r4, pc}                 @ 0200364C 1080bde8
    .word    0x021460E4          @ 02003650
    .word    0x0215C120          @ 02003654

@ ======================================================================
@ vram_02003658  [arm]  addr=0x02003658 size=0x98  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Leaf function (calls nothing)
@   - Called from 13 known site(s)
@ ======================================================================
vram_02003658:
    .arm
    tst      r0, #1                   @ 02003658 010010e3
    ldrne    r1, [pc, #0x68]          @ 0200365C 68109f15 | HW: VRAMCNT/WRAMCNT
    mov      r2, #0x80                @ 02003660 8020a0e3
    strbne   r2, [r1]                 @ 02003664 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #2                   @ 02003668 020010e3
    ldrne    r1, [pc, #0x5c]          @ 0200366C 5c109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 02003670 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #4                   @ 02003674 040010e3
    ldrne    r1, [pc, #0x54]          @ 02003678 54109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 0200367C 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #8                   @ 02003680 080010e3
    ldrne    r1, [pc, #0x4c]          @ 02003684 4c109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 02003688 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #0x10                @ 0200368C 100010e3
    ldrne    r1, [pc, #0x44]          @ 02003690 44109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 02003694 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #0x20                @ 02003698 200010e3
    ldrne    r1, [pc, #0x3c]          @ 0200369C 3c109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 020036A0 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #0x40                @ 020036A4 400010e3
    ldrne    r1, [pc, #0x34]          @ 020036A8 34109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 020036AC 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #0x80                @ 020036B0 800010e3
    ldrne    r1, [pc, #0x2c]          @ 020036B4 2c109f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r1]                 @ 020036B8 0020c115 | HW: VRAMCNT/WRAMCNT
    tst      r0, #0x100               @ 020036BC 010c10e3
    ldrne    r0, [pc, #0x24]          @ 020036C0 24009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r2, [r0]                 @ 020036C4 0020c015 | HW: VRAMCNT/WRAMCNT
    bx       lr                       @ 020036C8 1eff2fe1
    .word    0x04000240          @ 020036CC | HW: VRAMCNT/WRAMCNT
    .word    0x04000241          @ 020036D0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000242          @ 020036D4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000243          @ 020036D8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000244          @ 020036DC | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 020036E0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000246          @ 020036E4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000248          @ 020036E8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000249          @ 020036EC | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_020036F0  [arm]  addr=0x020036F0 size=0x204  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 16 known site(s)
@ ======================================================================
vram_020036F0:
    .arm
    push     {r3, lr}                 @ 020036F0 08402de9
    ldr      r1, [pc, #0x1d8]         @ 020036F4 d8119fe5 | ptr 0x0215C140
    mvn      lr, r0                   @ 020036F8 00e0e0e1
    ldrh     r3, [r1]                 @ 020036FC b030d1e1
    ldrh     r2, [r1, #2]             @ 02003700 b220d1e1
    cmp      r0, #0x40                @ 02003704 400050e3
    ldr      ip, [pc, #0x1c8]         @ 02003708 c8c19fe5 | HW: VRAMCNT/WRAMCNT
    orr      r2, r3, r2               @ 0200370C 022083e1
    and      r2, lr, r2               @ 02003710 02200ee0
    strh     r2, [r1]                 @ 02003714 b020c1e1
    strh     r0, [r1, #2]             @ 02003718 b200c1e1
    mov      r3, #0x91                @ 0200371C 9130a0e3
    mov      r1, #0x89                @ 02003720 8910a0e3
    mov      r2, #0x81                @ 02003724 8120a0e3
    bgt      loc_020037D8             @ 02003728 2a0000ca
    cmp      r0, #0x40                @ 0200372C 400050e3
    bge      loc_020038BC             @ 02003730 610000aa
    cmp      r0, #0x20                @ 02003734 200050e3
    bgt      loc_020037CC             @ 02003738 230000ca
    cmp      r0, #0                   @ 0200373C 000050e3
    addge    pc, pc, r0, lsl #2       @ 02003740 00f18fa0
    b        loc_020038C4             @ 02003744 5e0000ea
    .word    0xEA00005D          @ 02003748
    .word    0xEA00003C          @ 0200374C
    .word    0xEA000033          @ 02003750
    .word    0xEA000038          @ 02003754
    .word    0xEA00002C          @ 02003758
    .word    0xEA000040          @ 0200375C
    .word    0xEA00002D          @ 02003760
    .word    0xEA000032          @ 02003764
    .word    0xEA000025          @ 02003768
    .word    0xEA000040          @ 0200376C
    .word    0xEA000043          @ 02003770
    .word    0xEA000034          @ 02003774
    .word    0xEA000023          @ 02003778
    .word    0xEA000037          @ 0200377C
    .word    0xEA000024          @ 02003780
    .word    0xEA000028          @ 02003784
    .word    0xEA000044          @ 02003788
    .word    0xEA00004C          @ 0200378C
    .word    0xEA00004B          @ 02003790
    .word    0xEA00004A          @ 02003794
    .word    0xEA000049          @ 02003798
    .word    0xEA000048          @ 0200379C
    .word    0xEA000047          @ 020037A0
    .word    0xEA000046          @ 020037A4
    .word    0xEA000045          @ 020037A8
    .word    0xEA000044          @ 020037AC
    .word    0xEA000043          @ 020037B0
    .word    0xEA000042          @ 020037B4
    .word    0xEA000041          @ 020037B8
    .word    0xEA000040          @ 020037BC
    .word    0xEA00003F          @ 020037C0
    .word    0xEA00003E          @ 020037C4
    .word    0xEA000039          @ 020037C8
loc_020037CC:
    cmp      r0, #0x30                @ 020037CC 300050e3
    beq      loc_02003898             @ 020037D0 3000000a
    b        loc_020038C4             @ 020037D4 3a0000ea
loc_020037D8:
    cmp      r0, #0x60                @ 020037D8 600050e3
    bgt      loc_020037F8             @ 020037DC 050000ca
    bge      loc_020038AC             @ 020037E0 310000aa
    cmp      r0, #0x50                @ 020037E4 500050e3
    ldreq    r0, [pc, #0xec]          @ 020037E8 ec009f05 | HW: VRAMCNT/WRAMCNT
    strbeq   r3, [r0]                 @ 020037EC 0030c005 | HW: VRAMCNT/WRAMCNT
    strbeq   r2, [r0, #-2]            @ 020037F0 02204005 | HW: VRAMCNT/WRAMCNT
    b        loc_020038C4             @ 020037F4 320000ea
loc_020037F8:
    cmp      r0, #0x70                @ 020037F8 700050e3
    beq      loc_0200388C             @ 020037FC 2200000a
    b        loc_020038C4             @ 02003800 2f0000ea
    .word    0xE5CC2000          @ 02003804
    .word    0xEA00002D          @ 02003808
    .word    0xE5CC1000          @ 0200380C
    .word    0xE59F00C8          @ 02003810
    .word    0xEA000029          @ 02003814
    .word    0xE5CC3000          @ 02003818
    .word    0xE59F00BC          @ 0200381C
    .word    0xE5C01000          @ 02003820
    .word    0xE59F00B8          @ 02003824
    .word    0xEA000024          @ 02003828
    .word    0xE3A00099          @ 0200382C
    .word    0xE5CC0000          @ 02003830
    .word    0xE59F00A4          @ 02003834
    .word    0xE5C03000          @ 02003838
    .word    0xE59F00A0          @ 0200383C
    .word    0xE5C01000          @ 02003840
    .word    0xE59F009C          @ 02003844
    .word    0xEA00001C          @ 02003848
    .word    0xE59F0094          @ 0200384C
    .word    0xE5C02000          @ 02003850
    .word    0xE5C01001          @ 02003854
    .word    0xE5C03003          @ 02003858
    .word    0xEA000018          @ 0200385C
    .word    0xE5CC3000          @ 02003860
    .word    0xE59F007C          @ 02003864
    .word    0xE5C02000          @ 02003868
    .word    0xE5C01002          @ 0200386C
    .word    0xEA000013          @ 02003870
    .word    0xE59F006C          @ 02003874
    .word    0xE5C02000          @ 02003878
    .word    0xE5C01003          @ 0200387C
    .word    0xEA00000F          @ 02003880
    .word    0xE59F0058          @ 02003884
    .word    0xEAFFFFF6          @ 02003888
loc_0200388C:
    ldr      r0, [pc, #0x48]          @ 0200388C 48009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x99                @ 02003890 9910a0e3
    strb     r1, [r0]                 @ 02003894 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003898:
    ldr      r0, [pc, #0x4c]          @ 02003898 4c009fe5 | HW: VRAMCNT/WRAMCNT
    strb     r3, [r0]                 @ 0200389C 0030c0e5 | HW: VRAMCNT/WRAMCNT
    ldr      r0, [pc, #0x48]          @ 020038A0 48009fe5 | HW: VRAMCNT/WRAMCNT
    strb     r2, [r0]                 @ 020038A4 0020c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_020038C4             @ 020038A8 050000ea
loc_020038AC:
    ldr      r0, [pc, #0x28]          @ 020038AC 28009fe5 | HW: VRAMCNT/WRAMCNT
    strb     r1, [r0]                 @ 020038B0 0010c0e5 | HW: VRAMCNT/WRAMCNT
    ldr      r0, [pc, #0x30]          @ 020038B4 30009fe5 | HW: VRAMCNT/WRAMCNT
    b        loc_020038C0             @ 020038B8 000000ea
loc_020038BC:
    ldr      r0, [pc, #0x18]          @ 020038BC 18009fe5 | HW: VRAMCNT/WRAMCNT
loc_020038C0:
    strb     r2, [r0]                 @ 020038C0 0020c0e5 | HW: VRAMCNT/WRAMCNT
loc_020038C4:
    ldr      r0, [pc, #8]             @ 020038C4 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 020038C8 b000d0e1
    bl       vram_02003658            @ 020038CC 61ffffeb
    pop      {r3, pc}                 @ 020038D0 0880bde8
    .word    0x0215C140          @ 020038D4
    .word    0x04000243          @ 020038D8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000246          @ 020038DC | HW: VRAMCNT/WRAMCNT
    .word    0x04000242          @ 020038E0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000241          @ 020038E4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000240          @ 020038E8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 020038EC | HW: VRAMCNT/WRAMCNT
    .word    0x04000244          @ 020038F0 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_020038F4  [arm]  addr=0x020038F4 size=0x130  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 16 known site(s)
@ ======================================================================
vram_020038F4:
    .arm
    push     {r3, lr}                 @ 020038F4 08402de9
    ldr      r2, [pc, #0x10c]         @ 020038F8 0c219fe5 | ptr 0x0215C140
    mvn      lr, r0                   @ 020038FC 00e0e0e1
    ldrh     ip, [r2]                 @ 02003900 b0c0d2e1
    ldrh     r3, [r2, #4]             @ 02003904 b430d2e1
    cmp      r0, #0x30                @ 02003908 300050e3
    mov      r1, #0x82                @ 0200390C 8210a0e3
    orr      r3, ip, r3               @ 02003910 03308ce1
    and      r3, lr, r3               @ 02003914 03300ee0
    strh     r3, [r2]                 @ 02003918 b030c2e1
    strh     r0, [r2, #4]             @ 0200391C b400c2e1
    bgt      loc_02003960             @ 02003920 0e0000ca
    cmp      r0, #0x30                @ 02003924 300050e3
    bge      loc_020039C0             @ 02003928 240000aa
    cmp      r0, #0x10                @ 0200392C 100050e3
    bgt      loc_02003954             @ 02003930 070000ca
    bge      loc_020039CC             @ 02003934 240000aa
    cmp      r0, #3                   @ 02003938 030050e3
    addls    pc, pc, r0, lsl #2       @ 0200393C 00f18f90
    b        loc_020039FC             @ 02003940 2d0000ea
    .word    0xEA00002C          @ 02003944
    .word    0xEA000015          @ 02003948
    .word    0xEA000016          @ 0200394C
    .word    0xEA000010          @ 02003950
loc_02003954:
    cmp      r0, #0x20                @ 02003954 200050e3
    beq      loc_020039F4             @ 02003958 2500000a
    b        loc_020039FC             @ 0200395C 260000ea
loc_02003960:
    cmp      r0, #0x50                @ 02003960 500050e3
    bgt      loc_0200397C             @ 02003964 040000ca
    bge      loc_020039D4             @ 02003968 190000aa
    cmp      r0, #0x40                @ 0200396C 400050e3
    ldreq    r0, [pc, #0x98]          @ 02003970 98009f05 | HW: VRAMCNT/WRAMCNT
    strbeq   r1, [r0]                 @ 02003974 0010c005 | HW: VRAMCNT/WRAMCNT
    b        loc_020039FC             @ 02003978 1f0000ea
loc_0200397C:
    cmp      r0, #0x60                @ 0200397C 600050e3
    bgt      loc_0200398C             @ 02003980 010000ca
    beq      loc_020039E8             @ 02003984 1700000a
    b        loc_020039FC             @ 02003988 1b0000ea
loc_0200398C:
    cmp      r0, #0x70                @ 0200398C 700050e3
    beq      loc_020039B4             @ 02003990 0700000a
    b        loc_020039FC             @ 02003994 180000ea
    .word    0xE59F0074          @ 02003998
    .word    0xE3A0208A          @ 0200399C
    .word    0xE5C02000          @ 020039A0
    .word    0xE59F006C          @ 020039A4
    .word    0xEA000012          @ 020039A8
    .word    0xE59F0060          @ 020039AC
    .word    0xEA000010          @ 020039B0
loc_020039B4:
    ldr      r0, [pc, #0x54]          @ 020039B4 54009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r2, #0x9a                @ 020039B8 9a20a0e3
    strb     r2, [r0]                 @ 020039BC 0020c0e5 | HW: VRAMCNT/WRAMCNT
loc_020039C0:
    ldr      r0, [pc, #0x54]          @ 020039C0 54009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r2, #0x92                @ 020039C4 9220a0e3
    strb     r2, [r0]                 @ 020039C8 0020c0e5 | HW: VRAMCNT/WRAMCNT
loc_020039CC:
    ldr      r0, [pc, #0x4c]          @ 020039CC 4c009fe5 | HW: VRAMCNT/WRAMCNT
    b        loc_020039F8             @ 020039D0 080000ea
loc_020039D4:
    ldr      r0, [pc, #0x34]          @ 020039D4 34009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r2, #0x92                @ 020039D8 9220a0e3
    strb     r2, [r0]                 @ 020039DC 0020c0e5 | HW: VRAMCNT/WRAMCNT
    strb     r1, [r0, #-2]            @ 020039E0 021040e5 | HW: VRAMCNT/WRAMCNT
    b        loc_020039FC             @ 020039E4 040000ea
loc_020039E8:
    ldr      r0, [pc, #0x20]          @ 020039E8 20009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r2, #0x8a                @ 020039EC 8a20a0e3
    strb     r2, [r0]                 @ 020039F0 0020c0e5 | HW: VRAMCNT/WRAMCNT
loc_020039F4:
    ldr      r0, [pc, #0x20]          @ 020039F4 20009fe5 | HW: VRAMCNT/WRAMCNT
loc_020039F8:
    strb     r1, [r0]                 @ 020039F8 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_020039FC:
    ldr      r0, [pc, #8]             @ 020039FC 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003A00 b000d0e1
    bl       vram_02003658            @ 02003A04 13ffffeb
    pop      {r3, pc}                 @ 02003A08 0880bde8
    .word    0x0215C140          @ 02003A0C
    .word    0x04000246          @ 02003A10 | HW: VRAMCNT/WRAMCNT
    .word    0x04000241          @ 02003A14 | HW: VRAMCNT/WRAMCNT
    .word    0x04000240          @ 02003A18 | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 02003A1C | HW: VRAMCNT/WRAMCNT
    .word    0x04000244          @ 02003A20 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ display_02003A24  [arm]  addr=0x02003A24 size=0xF8  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 17 known site(s)
@ ======================================================================
display_02003A24:
    .arm
    push     {r3, lr}                 @ 02003A24 08402de9
    ldr      r1, [pc, #0xe0]          @ 02003A28 e0109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003A2C 00c0e0e1
    ldrh     r3, [r1]                 @ 02003A30 b030d1e1
    ldrh     r2, [r1, #0xe]           @ 02003A34 be20d1e1
    cmp      r0, #0x20                @ 02003A38 200050e3
    orr      r2, r3, r2               @ 02003A3C 022083e1
    and      r2, ip, r2               @ 02003A40 02200ce0
    strh     r2, [r1]                 @ 02003A44 b020c1e1
    strh     r0, [r1, #0xe]           @ 02003A48 be00c1e1
    bgt      loc_02003A80             @ 02003A4C 0b0000ca
    cmp      r0, #0x20                @ 02003A50 200050e3
    bge      loc_02003AE4             @ 02003A54 220000aa
    cmp      r0, #0                   @ 02003A58 000050e3
    bgt      loc_02003A74             @ 02003A5C 040000ca
    moveq    r1, #0x4000000           @ 02003A60 0113a003 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldreq    r0, [r1]                 @ 02003A64 00009105 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    biceq    r0, r0, #0x40000000      @ 02003A68 0101c003
    streq    r0, [r1]                 @ 02003A6C 00008105 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    b        loc_02003B00             @ 02003A70 220000ea
loc_02003A74:
    cmp      r0, #0x10                @ 02003A74 100050e3
    beq      loc_02003A9C             @ 02003A78 0700000a
    b        loc_02003B00             @ 02003A7C 1f0000ea
loc_02003A80:
    cmp      r0, #0x40                @ 02003A80 400050e3
    bgt      loc_02003A90             @ 02003A84 010000ca
    beq      loc_02003AB8             @ 02003A88 0a00000a
    b        loc_02003B00             @ 02003A8C 1b0000ea
loc_02003A90:
    cmp      r0, #0x60                @ 02003A90 600050e3
    beq      loc_02003AD8             @ 02003A94 0f00000a
    b        loc_02003B00             @ 02003A98 180000ea
loc_02003A9C:
    mov      r2, #0x4000000           @ 02003A9C 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02003AA0 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, #0x84                @ 02003AA4 8400a0e3
    orr      r1, r1, #0x40000000      @ 02003AA8 011181e3
    str      r1, [r2]                 @ 02003AAC 001082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    strb     r0, [r2, #0x244]         @ 02003AB0 4402c2e5 | HW: VRAMCNT/WRAMCNT
    b        loc_02003B00             @ 02003AB4 110000ea
loc_02003AB8:
    mov      r2, #0x4000000           @ 02003AB8 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02003ABC 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x4c]          @ 02003AC0 4c009fe5 | HW: VRAMCNT/WRAMCNT
    orr      r1, r1, #0x40000000      @ 02003AC4 011181e3
    str      r1, [r2]                 @ 02003AC8 001082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, #0x8c                @ 02003ACC 8c10a0e3
    strb     r1, [r0]                 @ 02003AD0 0010c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_02003B00             @ 02003AD4 090000ea
loc_02003AD8:
    ldr      r0, [pc, #0x34]          @ 02003AD8 34009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x8c                @ 02003ADC 8c10a0e3
    strb     r1, [r0]                 @ 02003AE0 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003AE4:
    ldr      r0, [pc, #0x2c]          @ 02003AE4 2c009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x84                @ 02003AE8 8410a0e3
    strb     r1, [r0]                 @ 02003AEC 0010c0e5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x4000000           @ 02003AF0 0113a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r1]                 @ 02003AF4 000091e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    orr      r0, r0, #0x40000000      @ 02003AF8 010180e3
    str      r0, [r1]                 @ 02003AFC 000081e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_02003B00:
    ldr      r0, [pc, #8]             @ 02003B00 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003B04 b000d0e1
    bl       vram_02003658            @ 02003B08 d2feffeb
    pop      {r3, pc}                 @ 02003B0C 0880bde8
    .word    0x0215C140          @ 02003B10
    .word    0x04000246          @ 02003B14 | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 02003B18 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ display_02003B1C  [arm]  addr=0x02003B1C size=0x9C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); VRAMCNT/WRAMCNT
@   - Contains a loop
@   - Calls: vram_02003658
@   - Called from 17 known site(s)
@ ======================================================================
display_02003B1C:
    .arm
    push     {r3, lr}                 @ 02003B1C 08402de9
    ldr      r1, [pc, #0x84]          @ 02003B20 84109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003B24 00c0e0e1
    ldrh     r3, [r1]                 @ 02003B28 b030d1e1
    ldrh     r2, [r1, #0x10]          @ 02003B2C b021d1e1
    cmp      r0, #0                   @ 02003B30 000050e3
    orr      r2, r3, r2               @ 02003B34 022083e1
    and      r2, ip, r2               @ 02003B38 02200ce0
    strh     r2, [r1]                 @ 02003B3C b020c1e1
    strh     r0, [r1, #0x10]          @ 02003B40 b001c1e1
    beq      loc_02003B8C             @ 02003B44 1000000a
    cmp      r0, #0x20                @ 02003B48 200050e3
    beq      loc_02003B5C             @ 02003B4C 0200000a
    cmp      r0, #0x40                @ 02003B50 400050e3
    beq      loc_02003B7C             @ 02003B54 0800000a
    b        loc_02003B9C             @ 02003B58 0f0000ea
loc_02003B5C:
    mov      r2, #0x4000000           @ 02003B5C 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02003B60 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x44]          @ 02003B64 44009fe5 | HW: VRAMCNT/WRAMCNT
loc_02003B68:
    orr      r1, r1, #0x80000000      @ 02003B68 021181e3
    str      r1, [r2]                 @ 02003B6C 001082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r1, #0x85                @ 02003B70 8510a0e3
    strb     r1, [r0]                 @ 02003B74 0010c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_02003B9C             @ 02003B78 070000ea
loc_02003B7C:
    mov      r2, #0x4000000           @ 02003B7C 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02003B80 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0x28]          @ 02003B84 28009fe5 | HW: VRAMCNT/WRAMCNT
    b        loc_02003B68             @ 02003B88 f6ffffea
loc_02003B8C:
    mov      r1, #0x4000000           @ 02003B8C 0113a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [r1]                 @ 02003B90 000091e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bic      r0, r0, #0x80000000      @ 02003B94 0201c0e3
    str      r0, [r1]                 @ 02003B98 000081e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
loc_02003B9C:
    ldr      r0, [pc, #8]             @ 02003B9C 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003BA0 b000d0e1
    bl       vram_02003658            @ 02003BA4 abfeffeb
    pop      {r3, pc}                 @ 02003BA8 0880bde8
    .word    0x0215C140          @ 02003BAC
    .word    0x04000245          @ 02003BB0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000246          @ 02003BB4 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ gx3d_02003BB8  [arm]  addr=0x02003BB8 size=0x178  category=gx3d
@   - Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright); VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 2 known site(s)
@ ======================================================================
gx3d_02003BB8:
    .arm
    push     {r4, lr}                 @ 02003BB8 10402de9
    ldr      r1, [pc, #0x154]         @ 02003BBC 54119fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003BC0 00c0e0e1
    ldrh     r4, [r1]                 @ 02003BC4 b040d1e1
    ldrh     r3, [r1, #8]             @ 02003BC8 b830d1e1
    ldr      r2, [pc, #0x148]         @ 02003BCC 48219fe5 | HW: VRAMCNT/WRAMCNT
    cmp      r0, #0                   @ 02003BD0 000050e3
    orr      r3, r4, r3               @ 02003BD4 033084e1
    and      r3, ip, r3               @ 02003BD8 03300ce0
    strh     r3, [r1]                 @ 02003BDC b030c1e1
    strh     r0, [r1, #8]             @ 02003BE0 b800c1e1
    sub      r3, r2, #1               @ 02003BE4 013042e2
    mov      ip, #0x8b                @ 02003BE8 8bc0a0e3
    mov      r1, #0x83                @ 02003BEC 8310a0e3
    bne      loc_02003C0C             @ 02003BF0 0500001a
    ldr      r2, [pc, #0x124]         @ 02003BF4 24219fe5 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    ldr      r0, [pc, #0x124]         @ 02003BF8 24019fe5
    ldrh     r1, [r2]                 @ 02003BFC b010d2e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    and      r0, r1, r0               @ 02003C00 000001e0
    strh     r0, [r2]                 @ 02003C04 b000c2e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    b        loc_02003D08             @ 02003C08 3e0000ea
loc_02003C0C:
    ldr      r4, [pc, #0x10c]         @ 02003C0C 0c419fe5 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    cmp      r0, #0xf                 @ 02003C10 0f0050e3
    ldrh     lr, [r4]                 @ 02003C14 b0e0d4e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    bic      lr, lr, #0x3000          @ 02003C18 03eacee3
    orr      lr, lr, #1               @ 02003C1C 01e08ee3
    strh     lr, [r4]                 @ 02003C20 b0e0c4e1 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    addls    pc, pc, r0, lsl #2       @ 02003C24 00f18f90
    b        loc_02003D08             @ 02003C28 360000ea
    .word    0xEA000035          @ 02003C2C
    .word    0xEA000032          @ 02003C30
    .word    0xEA000029          @ 02003C34
    .word    0xEA00002E          @ 02003C38
    .word    0xEA000022          @ 02003C3C
    .word    0xEA000009          @ 02003C40
    .word    0xEA000024          @ 02003C44
    .word    0xEA000028          @ 02003C48
    .word    0xEA00001B          @ 02003C4C
    .word    0xEA000008          @ 02003C50
    .word    0xEA00000A          @ 02003C54
    .word    0xEA00000D          @ 02003C58
    .word    0xEA000019          @ 02003C5C
    .word    0xEA000011          @ 02003C60
    .word    0xEA00001A          @ 02003C64
    .word    0xEA00001E          @ 02003C68
    .word    0xE5C411E0          @ 02003C6C
    .word    0xE5C3C000          @ 02003C70
    .word    0xEA000023          @ 02003C74
    .word    0xE5C411E0          @ 02003C78
    .word    0xE5C2C000          @ 02003C7C
    .word    0xEA000020          @ 02003C80
    .word    0xE59F009C          @ 02003C84
    .word    0xE5C01000          @ 02003C88
    .word    0xE5C0C002          @ 02003C8C
    .word    0xEA00001C          @ 02003C90
    .word    0xE59F208C          @ 02003C94
    .word    0xE5C411E0          @ 02003C98
    .word    0xE5C2C000          @ 02003C9C
    .word    0xE3A00093          @ 02003CA0
    .word    0xE5C20002          @ 02003CA4
    .word    0xEA000016          @ 02003CA8
    .word    0xE5C411E0          @ 02003CAC
    .word    0xE5C3C000          @ 02003CB0
    .word    0xE3A00093          @ 02003CB4
    .word    0xE5C30001          @ 02003CB8
    .word    0xEA000011          @ 02003CBC
    .word    0xE5C21000          @ 02003CC0
    .word    0xEA00000F          @ 02003CC4
    .word    0xE5C2C000          @ 02003CC8
    .word    0xE5C31000          @ 02003CCC
    .word    0xEA00000C          @ 02003CD0
    .word    0xE3A00093          @ 02003CD4
    .word    0xE5C20000          @ 02003CD8
    .word    0xE5C3C000          @ 02003CDC
    .word    0xE59F0040          @ 02003CE0
    .word    0xEA000006          @ 02003CE4
    .word    0xE3A0009B          @ 02003CE8
    .word    0xE5C20000          @ 02003CEC
    .word    0xE3A00093          @ 02003CF0
    .word    0xE5C30000          @ 02003CF4
    .word    0xE59F0028          @ 02003CF8
    .word    0xE5C0C000          @ 02003CFC
    .word    0xE59F0024          @ 02003D00
    .word    0xE5C01000          @ 02003D04
loc_02003D08:
    ldr      r0, [pc, #8]             @ 02003D08 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003D0C b000d0e1
    bl       vram_02003658            @ 02003D10 50feffeb
    pop      {r4, pc}                 @ 02003D14 1080bde8
    .word    0x0215C140          @ 02003D18
    .word    0x04000243          @ 02003D1C | HW: VRAMCNT/WRAMCNT
    .word    0x04000060          @ 02003D20 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    .word    0x0000CFFE          @ 02003D24
    .word    0x04000241          @ 02003D28 | HW: VRAMCNT/WRAMCNT
    .word    0x04000240          @ 02003D2C | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02003D30  [arm]  addr=0x02003D30 size=0xDC  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 2 known site(s)
@ ======================================================================
vram_02003D30:
    .arm
    push     {r3, lr}                 @ 02003D30 08402de9
    ldr      r1, [pc, #0xc0]          @ 02003D34 c0109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003D38 00c0e0e1
    ldrh     r3, [r1]                 @ 02003D3C b030d1e1
    ldrh     r2, [r1, #0xa]           @ 02003D40 ba20d1e1
    cmp      r0, #0x30                @ 02003D44 300050e3
    orr      r2, r3, r2               @ 02003D48 022083e1
    and      r2, ip, r2               @ 02003D4C 02200ce0
    strh     r2, [r1]                 @ 02003D50 b020c1e1
    strh     r0, [r1, #0xa]           @ 02003D54 ba00c1e1
    bgt      loc_02003D80             @ 02003D58 080000ca
    cmp      r0, #0x30                @ 02003D5C 300050e3
    bge      loc_02003DD4             @ 02003D60 1b0000aa
    cmp      r0, #0x10                @ 02003D64 100050e3
    bgt      loc_02003D74             @ 02003D68 010000ca
    bge      loc_02003DE0             @ 02003D6C 1b0000aa
    b        loc_02003DEC             @ 02003D70 1d0000ea
loc_02003D74:
    cmp      r0, #0x20                @ 02003D74 200050e3
    beq      loc_02003DB8             @ 02003D78 0e00000a
    b        loc_02003DEC             @ 02003D7C 1a0000ea
loc_02003D80:
    cmp      r0, #0x60                @ 02003D80 600050e3
    bgt      loc_02003DA0             @ 02003D84 050000ca
    bge      loc_02003DAC             @ 02003D88 070000aa
    cmp      r0, #0x40                @ 02003D8C 400050e3
    ldreq    r0, [pc, #0x68]          @ 02003D90 68009f05 | HW: VRAMCNT/WRAMCNT
    moveq    r1, #0x83                @ 02003D94 8310a003
    strbeq   r1, [r0]                 @ 02003D98 0010c005 | HW: VRAMCNT/WRAMCNT
    b        loc_02003DEC             @ 02003D9C 120000ea
loc_02003DA0:
    cmp      r0, #0x70                @ 02003DA0 700050e3
    beq      loc_02003DC8             @ 02003DA4 0700000a
    b        loc_02003DEC             @ 02003DA8 0f0000ea
loc_02003DAC:
    ldr      r0, [pc, #0x4c]          @ 02003DAC 4c009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x8b                @ 02003DB0 8b10a0e3
    strb     r1, [r0]                 @ 02003DB4 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003DB8:
    ldr      r0, [pc, #0x44]          @ 02003DB8 44009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x83                @ 02003DBC 8310a0e3
    strb     r1, [r0]                 @ 02003DC0 0010c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_02003DEC             @ 02003DC4 080000ea
loc_02003DC8:
    ldr      r0, [pc, #0x30]          @ 02003DC8 30009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x9b                @ 02003DCC 9b10a0e3
    strb     r1, [r0]                 @ 02003DD0 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003DD4:
    ldr      r0, [pc, #0x28]          @ 02003DD4 28009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x93                @ 02003DD8 9310a0e3
    strb     r1, [r0]                 @ 02003DDC 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003DE0:
    ldr      r0, [pc, #0x20]          @ 02003DE0 20009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x83                @ 02003DE4 8310a0e3
    strb     r1, [r0]                 @ 02003DE8 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02003DEC:
    ldr      r0, [pc, #8]             @ 02003DEC 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003DF0 b000d0e1
    bl       vram_02003658            @ 02003DF4 17feffeb
    pop      {r3, pc}                 @ 02003DF8 0880bde8
    .word    0x0215C140          @ 02003DFC
    .word    0x04000246          @ 02003E00 | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 02003E04 | HW: VRAMCNT/WRAMCNT
    .word    0x04000244          @ 02003E08 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02003E0C  [arm]  addr=0x02003E0C size=0x100  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: vram_02003658
@   - Called from 1 known site(s)
@ ======================================================================
vram_02003E0C:
    .arm
    push     {r3, lr}                 @ 02003E0C 08402de9
    ldr      r1, [pc, #0xd8]          @ 02003E10 d8109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003E14 00c0e0e1
    ldrh     r3, [r1]                 @ 02003E18 b030d1e1
    ldrh     r2, [r1, #0xc]           @ 02003E1C bc20d1e1
    cmp      r0, #0xc                 @ 02003E20 0c0050e3
    orr      r2, r3, r2               @ 02003E24 022083e1
    and      r2, ip, r2               @ 02003E28 02200ce0
    strh     r2, [r1]                 @ 02003E2C b020c1e1
    strh     r0, [r1, #0xc]           @ 02003E30 bc00c1e1
    addls    pc, pc, r0, lsl #2       @ 02003E34 00f18f90
    b        loc_02003EE0             @ 02003E38 280000ea
    .word    0xEA000015          @ 02003E3C
    .word    0xEA00001A          @ 02003E40
    .word    0xEA00000C          @ 02003E44
    .word    0xEA000008          @ 02003E48
    .word    0xEA00001C          @ 02003E4C
    .word    0xEA000022          @ 02003E50
    .word    0xEA000021          @ 02003E54
    .word    0xEA000020          @ 02003E58
    .word    0xEA00000B          @ 02003E5C
    .word    0xEA00001E          @ 02003E60
    .word    0xEA00001D          @ 02003E64
    .word    0xEA00001C          @ 02003E68
    .word    0xEA000004          @ 02003E6C
    .word    0xE59F007C          @ 02003E70
    .word    0xE3A01093          @ 02003E74
    .word    0xE5C01000          @ 02003E78
    .word    0xE59F0074          @ 02003E7C
    .word    0xEA000010          @ 02003E80
    .word    0xE59F0070          @ 02003E84
    .word    0xE3A01093          @ 02003E88
    .word    0xE5C01000          @ 02003E8C
    .word    0xE59F0068          @ 02003E90
    .word    0xEA00000B          @ 02003E94
    .word    0xE59F2064          @ 02003E98
    .word    0xE59F0064          @ 02003E9C
    .word    0xE1D210B0          @ 02003EA0
    .word    0xE0010000          @ 02003EA4
    .word    0xE1C200B0          @ 02003EA8
    .word    0xEA00000B          @ 02003EAC
    .word    0xE59F003C          @ 02003EB0
    .word    0xE3A0109B          @ 02003EB4
    .word    0xE5C01000          @ 02003EB8
    .word    0xE2401E1E          @ 02003EBC
    .word    0xEA000003          @ 02003EC0
    .word    0xE59F0030          @ 02003EC4
    .word    0xE3A0209B          @ 02003EC8
    .word    0xE59F1030          @ 02003ECC
    .word    0xE5C02000          @ 02003ED0
    .word    0xE1D100B0          @ 02003ED4
    .word    0xE3800901          @ 02003ED8
    .word    0xE1C100B0          @ 02003EDC
loc_02003EE0:
    ldr      r0, [pc, #8]             @ 02003EE0 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003EE4 b000d0e1
    bl       vram_02003658            @ 02003EE8 dafdffeb
    pop      {r3, pc}                 @ 02003EEC 0880bde8
    .word    0x0215C140          @ 02003EF0
    .word    0x04000240          @ 02003EF4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000241          @ 02003EF8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000242          @ 02003EFC | HW: VRAMCNT/WRAMCNT
    .word    0x04000243          @ 02003F00 | HW: VRAMCNT/WRAMCNT
    .word    0x04000060          @ 02003F04 | HW: 3D render regs (DISP3DCNT/capture/master bright)
    .word    0x0000BFFF          @ 02003F08

@ ======================================================================
@ vram_02003F0C  [arm]  addr=0x02003F0C size=0x88  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02003F94
@   - Called from 0 known site(s)
@ ======================================================================
vram_02003F0C:
    .arm
    push     {r3, lr}                 @ 02003F0C 08402de9
    ldr      r1, [pc, #0x8c]          @ 02003F10 8c109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003F14 00c0e0e1
    ldrh     r3, [r1]                 @ 02003F18 b030d1e1
    ldrh     r2, [r1, #6]             @ 02003F1C b620d1e1
    cmp      r0, #8                   @ 02003F20 080050e3
    orr      r2, r3, r2               @ 02003F24 022083e1
    and      r2, ip, r2               @ 02003F28 02200ce0
    strh     r2, [r1]                 @ 02003F2C b020c1e1
    strh     r0, [r1, #6]             @ 02003F30 b600c1e1
    bgt      loc_02003F68             @ 02003F34 0b0000ca
    cmp      r0, #8                   @ 02003F38 080050e3
    bge      loc_02003F88             @ 02003F3C 110000aa
    cmp      r0, #4                   @ 02003F40 040050e3
    bgt      vram_02003F94            @ 02003F44 120000ca
    cmp      r0, #0                   @ 02003F48 000050e3
    blt      vram_02003F94            @ 02003F4C 100000ba
    beq      vram_02003F94            @ 02003F50 0f00000a
    cmp      r0, #4                   @ 02003F54 040050e3
    ldreq    r0, [pc, #0x48]          @ 02003F58 48009f05 | HW: VRAMCNT/WRAMCNT
    moveq    r1, #0x82                @ 02003F5C 8210a003
    strbeq   r1, [r0]                 @ 02003F60 0010c005 | HW: VRAMCNT/WRAMCNT
    b        vram_02003F94            @ 02003F64 0a0000ea
loc_02003F68:
    cmp      r0, #0xc                 @ 02003F68 0c0050e3
    bne      vram_02003F94            @ 02003F6C 0800001a
    ldr      r1, [pc, #0x34]          @ 02003F70 34109fe5 | HW: VRAMCNT/WRAMCNT
    mov      r0, #0x8a                @ 02003F74 8a00a0e3
    strb     r0, [r1]                 @ 02003F78 0000c1e5 | HW: VRAMCNT/WRAMCNT
    mov      r0, #0x82                @ 02003F7C 8200a0e3
    strb     r0, [r1, #-1]            @ 02003F80 010041e5 | HW: VRAMCNT/WRAMCNT
    b        vram_02003F94            @ 02003F84 020000ea
loc_02003F88:
    ldr      r0, [pc, #0x1c]          @ 02003F88 1c009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x82                @ 02003F8C 8210a0e3
    strb     r1, [r0]                 @ 02003F90 0010c0e5 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02003F94  [arm]  addr=0x02003F94 size=0x1C  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: vram_02003658
@   - Called from 1 known site(s)
@ ======================================================================
vram_02003F94:
    .arm
    ldr      r0, [pc, #8]             @ 02003F94 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02003F98 b000d0e1
    bl       vram_02003658            @ 02003F9C adfdffeb
    pop      {r3, pc}                 @ 02003FA0 0880bde8
    .word    0x0215C140          @ 02003FA4
    .word    0x04000242          @ 02003FA8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000243          @ 02003FAC | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02003FB0  [arm]  addr=0x02003FB0 size=0x24  category=vram (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
vram_02003FB0:
    .arm
    ldr      r2, [pc, #0x14]          @ 02003FB0 14209fe5 | ptr 0x0215C140
    lsl      r1, r0, #0x10            @ 02003FB4 0018a0e1
    ldrh     r3, [r2]                 @ 02003FB8 b030d2e1
    ldr      ip, [pc, #0xc]           @ 02003FBC 0cc09fe5 | func pointer
    orr      r1, r3, r1, lsr #16      @ 02003FC0 211883e1
    strh     r1, [r2]                 @ 02003FC4 b010c2e1
    bx       ip                       @ 02003FC8 1cff2fe1
    .word    0x0215C140          @ 02003FCC
    .word    0x02003658          @ 02003FD0 | func pointer -> vram_02003658

@ ======================================================================
@ vram_02003FD4  [arm]  addr=0x02003FD4 size=0x7C  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02004050
@   - Called from 16 known site(s)
@ ======================================================================
vram_02003FD4:
    .arm
    push     {r3, lr}                 @ 02003FD4 08402de9
    ldr      r1, [pc, #0x80]          @ 02003FD8 80109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02003FDC 00c0e0e1
    ldrh     r3, [r1]                 @ 02003FE0 b030d1e1
    ldrh     r2, [r1, #0x12]          @ 02003FE4 b221d1e1
    cmp      r0, #0x80                @ 02003FE8 800050e3
    orr      r2, r3, r2               @ 02003FEC 022083e1
    and      r2, ip, r2               @ 02003FF0 02200ce0
    strh     r2, [r1]                 @ 02003FF4 b020c1e1
    strh     r0, [r1, #0x12]          @ 02003FF8 b201c1e1
    bgt      loc_02004030             @ 02003FFC 0b0000ca
    cmp      r0, #0x80                @ 02004000 800050e3
    bge      loc_02004044             @ 02004004 0e0000aa
    cmp      r0, #4                   @ 02004008 040050e3
    bgt      vram_02004050            @ 0200400C 0f0000ca
    cmp      r0, #0                   @ 02004010 000050e3
    blt      vram_02004050            @ 02004014 0d0000ba
    beq      vram_02004050            @ 02004018 0c00000a
    cmp      r0, #4                   @ 0200401C 040050e3
    ldreq    r0, [pc, #0x3c]          @ 02004020 3c009f05 | HW: VRAMCNT/WRAMCNT
    moveq    r1, #0x84                @ 02004024 8410a003
    strbeq   r1, [r0]                 @ 02004028 0010c005 | HW: VRAMCNT/WRAMCNT
    b        vram_02004050            @ 0200402C 070000ea
loc_02004030:
    cmp      r0, #0x180               @ 02004030 060d50e3
    bne      vram_02004050            @ 02004034 0500001a
    ldr      r0, [pc, #0x28]          @ 02004038 28009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x81                @ 0200403C 8110a0e3
    strb     r1, [r0]                 @ 02004040 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_02004044:
    ldr      r0, [pc, #0x20]          @ 02004044 20009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x81                @ 02004048 8110a0e3
    strb     r1, [r0]                 @ 0200404C 0010c0e5 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02004050  [arm]  addr=0x02004050 size=0x20  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: vram_02003658
@   - Called from 1 known site(s)
@ ======================================================================
vram_02004050:
    .arm
    ldr      r0, [pc, #8]             @ 02004050 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02004054 b000d0e1
    bl       vram_02003658            @ 02004058 7efdffeb
    pop      {r3, pc}                 @ 0200405C 0880bde8
    .word    0x0215C140          @ 02004060
    .word    0x04000242          @ 02004064 | HW: VRAMCNT/WRAMCNT
    .word    0x04000249          @ 02004068 | HW: VRAMCNT/WRAMCNT
    .word    0x04000248          @ 0200406C | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_02004070  [arm]  addr=0x02004070 size=0x70  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 16 known site(s)
@ ======================================================================
vram_02004070:
    .arm
    push     {r3, lr}                 @ 02004070 08402de9
    ldr      r1, [pc, #0x58]          @ 02004074 58109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02004078 00c0e0e1
    ldrh     r3, [r1]                 @ 0200407C b030d1e1
    ldrh     r2, [r1, #0x14]          @ 02004080 b421d1e1
    cmp      r0, #0                   @ 02004084 000050e3
    orr      r2, r3, r2               @ 02004088 022083e1
    and      r2, ip, r2               @ 0200408C 02200ce0
    strh     r2, [r1]                 @ 02004090 b020c1e1
    strh     r0, [r1, #0x14]          @ 02004094 b401c1e1
    beq      loc_020040C4             @ 02004098 0900000a
    cmp      r0, #8                   @ 0200409C 080050e3
    beq      loc_020040B8             @ 020040A0 0400000a
    cmp      r0, #0x100               @ 020040A4 010c50e3
    ldreq    r0, [pc, #0x28]          @ 020040A8 28009f05 | HW: VRAMCNT/WRAMCNT
    moveq    r1, #0x82                @ 020040AC 8210a003
    strbeq   r1, [r0]                 @ 020040B0 0010c005 | HW: VRAMCNT/WRAMCNT
    b        loc_020040C4             @ 020040B4 020000ea
loc_020040B8:
    ldr      r0, [pc, #0x1c]          @ 020040B8 1c009fe5 | HW: VRAMCNT/WRAMCNT
    mov      r1, #0x84                @ 020040BC 8410a0e3
    strb     r1, [r0]                 @ 020040C0 0010c0e5 | HW: VRAMCNT/WRAMCNT
loc_020040C4:
    ldr      r0, [pc, #8]             @ 020040C4 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 020040C8 b000d0e1
    bl       vram_02003658            @ 020040CC 61fdffeb
    pop      {r3, pc}                 @ 020040D0 0880bde8
    .word    0x0215C140          @ 020040D4
    .word    0x04000249          @ 020040D8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000243          @ 020040DC | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ display_020040E0  [arm]  addr=0x020040E0 size=0x80  category=display
@   - Accesses hardware: Engine B display regs; VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 17 known site(s)
@ ======================================================================
display_020040E0:
    .arm
    push     {r3, lr}                 @ 020040E0 08402de9
    ldr      r1, [pc, #0x68]          @ 020040E4 68109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 020040E8 00c0e0e1
    ldrh     r3, [r1]                 @ 020040EC b030d1e1
    ldrh     r2, [r1, #0x16]          @ 020040F0 b621d1e1
    cmp      r0, #0                   @ 020040F4 000050e3
    orr      r2, r3, r2               @ 020040F8 022083e1
    and      r2, ip, r2               @ 020040FC 02200ce0
    strh     r2, [r1]                 @ 02004100 b020c1e1
    strh     r0, [r1, #0x16]          @ 02004104 b601c1e1
    beq      loc_02004134             @ 02004108 0900000a
    cmp      r0, #0x80                @ 0200410C 800050e3
    bne      loc_02004144             @ 02004110 0b00001a
    ldr      r3, [pc, #0x3c]          @ 02004114 3c309fe5 | HW: Engine B display regs
    ldr      r0, [pc, #0x3c]          @ 02004118 3c009fe5 | HW: VRAMCNT/WRAMCNT
    ldr      r2, [r3]                 @ 0200411C 002093e5 | HW: Engine B display regs
    mov      r1, #0x82                @ 02004120 8210a0e3
    orr      r2, r2, #0x40000000      @ 02004124 012182e3
    str      r2, [r3]                 @ 02004128 002083e5 | HW: Engine B display regs
    strb     r1, [r0]                 @ 0200412C 0010c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_02004144             @ 02004130 030000ea
loc_02004134:
    ldr      r1, [pc, #0x1c]          @ 02004134 1c109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 02004138 000091e5 | HW: Engine B display regs
    bic      r0, r0, #0x40000000      @ 0200413C 0101c0e3
    str      r0, [r1]                 @ 02004140 000081e5 | HW: Engine B display regs
loc_02004144:
    ldr      r0, [pc, #8]             @ 02004144 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 02004148 b000d0e1
    bl       vram_02003658            @ 0200414C 41fdffeb
    pop      {r3, pc}                 @ 02004150 0880bde8
    .word    0x0215C140          @ 02004154
    .word    0x04001000          @ 02004158 | HW: Engine B display regs
    .word    0x04000248          @ 0200415C | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ display_02004160  [arm]  addr=0x02004160 size=0x80  category=display
@   - Accesses hardware: Engine B display regs; VRAMCNT/WRAMCNT
@   - Calls: vram_02003658
@   - Called from 17 known site(s)
@ ======================================================================
display_02004160:
    .arm
    push     {r3, lr}                 @ 02004160 08402de9
    ldr      r1, [pc, #0x68]          @ 02004164 68109fe5 | ptr 0x0215C140
    mvn      ip, r0                   @ 02004168 00c0e0e1
    ldrh     r3, [r1]                 @ 0200416C b030d1e1
    ldrh     r2, [r1, #0x18]          @ 02004170 b821d1e1
    cmp      r0, #0                   @ 02004174 000050e3
    orr      r2, r3, r2               @ 02004178 022083e1
    and      r2, ip, r2               @ 0200417C 02200ce0
    strh     r2, [r1]                 @ 02004180 b020c1e1
    strh     r0, [r1, #0x18]          @ 02004184 b801c1e1
    beq      loc_020041B4             @ 02004188 0900000a
    cmp      r0, #0x100               @ 0200418C 010c50e3
    bne      loc_020041C4             @ 02004190 0b00001a
    ldr      r3, [pc, #0x3c]          @ 02004194 3c309fe5 | HW: Engine B display regs
    ldr      r0, [pc, #0x3c]          @ 02004198 3c009fe5 | HW: VRAMCNT/WRAMCNT
    ldr      r2, [r3]                 @ 0200419C 002093e5 | HW: Engine B display regs
    mov      r1, #0x83                @ 020041A0 8310a0e3
    orr      r2, r2, #0x80000000      @ 020041A4 022182e3
    str      r2, [r3]                 @ 020041A8 002083e5 | HW: Engine B display regs
    strb     r1, [r0]                 @ 020041AC 0010c0e5 | HW: VRAMCNT/WRAMCNT
    b        loc_020041C4             @ 020041B0 030000ea
loc_020041B4:
    ldr      r1, [pc, #0x1c]          @ 020041B4 1c109fe5 | HW: Engine B display regs
    ldr      r0, [r1]                 @ 020041B8 000091e5 | HW: Engine B display regs
    bic      r0, r0, #0x80000000      @ 020041BC 0201c0e3
    str      r0, [r1]                 @ 020041C0 000081e5 | HW: Engine B display regs
loc_020041C4:
    ldr      r0, [pc, #8]             @ 020041C4 08009fe5 | ptr 0x0215C140
    ldrh     r0, [r0]                 @ 020041C8 b000d0e1
    bl       vram_02003658            @ 020041CC 21fdffeb
    pop      {r3, pc}                 @ 020041D0 0880bde8
    .word    0x0215C140          @ 020041D4
    .word    0x04001000          @ 020041D8 | HW: Engine B display regs
    .word    0x04000249          @ 020041DC | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ vram_020041E0  [arm]  addr=0x020041E0 size=0x38  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: vram_02003658
@   - Called from 0 known site(s)
@ ======================================================================
vram_020041E0:
    .arm
    push     {r4, lr}                 @ 020041E0 10402de9
    ldrh     r4, [r0]                 @ 020041E4 b040d0e1
    mov      r1, #0                   @ 020041E8 0010a0e3
    ldr      r2, [pc, #0x20]          @ 020041EC 20209fe5 | ptr 0x0215C140
    strh     r1, [r0]                 @ 020041F0 b010c0e1
    ldrh     r3, [r2]                 @ 020041F4 b030d2e1
    lsl      r1, r4, #0x10            @ 020041F8 0418a0e1
    mov      r0, r4                   @ 020041FC 0400a0e1
    orr      r1, r3, r1, lsr #16      @ 02004200 211883e1
    strh     r1, [r2]                 @ 02004204 b010c2e1
    bl       vram_02003658            @ 02004208 12fdffeb
    mov      r0, r4                   @ 0200420C 0400a0e1
    pop      {r4, pc}                 @ 02004210 1080bde8
    .word    0x0215C140          @ 02004214

@ ======================================================================
@ thunk_02004218  [arm]  addr=0x02004218 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004218:
    .arm
    ldr      r0, [pc, #4]             @ 02004218 04009fe5 | ptr 0x0215C142
    ldr      ip, [pc, #4]             @ 0200421C 04c09fe5 | func pointer
    bx       ip                       @ 02004220 1cff2fe1
    .word    0x0215C142          @ 02004224
    .word    0x020041E0          @ 02004228 | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_0200422C  [arm]  addr=0x0200422C size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0200422C:
    .arm
    ldr      r0, [pc, #4]             @ 0200422C 04009fe5 | ptr 0x0215C144
    ldr      ip, [pc, #4]             @ 02004230 04c09fe5 | func pointer
    bx       ip                       @ 02004234 1cff2fe1
    .word    0x0215C144          @ 02004238
    .word    0x020041E0          @ 0200423C | func pointer -> vram_020041E0

@ ======================================================================
@ display_02004240  [arm]  addr=0x02004240 size=0x24  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_02004240:
    .arm
    mov      r2, #0x4000000           @ 02004240 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02004244 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0xc]           @ 02004248 0c009fe5 | ptr 0x0215C14E
    bic      r1, r1, #0x40000000      @ 0200424C 0111c1e3
    ldr      ip, [pc, #8]             @ 02004250 08c09fe5 | func pointer
    str      r1, [r2]                 @ 02004254 001082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bx       ip                       @ 02004258 1cff2fe1
    .word    0x0215C14E          @ 0200425C
    .word    0x020041E0          @ 02004260 | func pointer -> vram_020041E0

@ ======================================================================
@ display_02004264  [arm]  addr=0x02004264 size=0x24  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_02004264:
    .arm
    mov      r2, #0x4000000           @ 02004264 0123a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [r2]                 @ 02004268 001092e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r0, [pc, #0xc]           @ 0200426C 0c009fe5 | ptr 0x0215C150
    bic      r1, r1, #0x80000000      @ 02004270 0211c1e3
    ldr      ip, [pc, #8]             @ 02004274 08c09fe5 | func pointer
    str      r1, [r2]                 @ 02004278 001082e5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    bx       ip                       @ 0200427C 1cff2fe1
    .word    0x0215C150          @ 02004280
    .word    0x020041E0          @ 02004284 | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_02004288  [arm]  addr=0x02004288 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02004288:
    .arm
    ldr      r0, [pc, #4]             @ 02004288 04009fe5 | ptr 0x0215C148
    ldr      ip, [pc, #4]             @ 0200428C 04c09fe5 | func pointer
    bx       ip                       @ 02004290 1cff2fe1
    .word    0x0215C148          @ 02004294
    .word    0x020041E0          @ 02004298 | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_0200429C  [arm]  addr=0x0200429C size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0200429C:
    .arm
    ldr      r0, [pc, #4]             @ 0200429C 04009fe5 | ptr 0x0215C14A
    ldr      ip, [pc, #4]             @ 020042A0 04c09fe5 | func pointer
    bx       ip                       @ 020042A4 1cff2fe1
    .word    0x0215C14A          @ 020042A8
    .word    0x020041E0          @ 020042AC | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_020042B0  [arm]  addr=0x020042B0 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020042B0:
    .arm
    ldr      r0, [pc, #4]             @ 020042B0 04009fe5 | ptr 0x0215C14C
    ldr      ip, [pc, #4]             @ 020042B4 04c09fe5 | func pointer
    bx       ip                       @ 020042B8 1cff2fe1
    .word    0x0215C14C          @ 020042BC
    .word    0x020041E0          @ 020042C0 | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_020042C4  [arm]  addr=0x020042C4 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020042C4:
    .arm
    ldr      r0, [pc, #4]             @ 020042C4 04009fe5 | ptr 0x0215C152
    ldr      ip, [pc, #4]             @ 020042C8 04c09fe5 | func pointer
    bx       ip                       @ 020042CC 1cff2fe1
    .word    0x0215C152          @ 020042D0
    .word    0x020041E0          @ 020042D4 | func pointer -> vram_020041E0

@ ======================================================================
@ thunk_020042D8  [arm]  addr=0x020042D8 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020042D8:
    .arm
    ldr      r0, [pc, #4]             @ 020042D8 04009fe5 | ptr 0x0215C154
    ldr      ip, [pc, #4]             @ 020042DC 04c09fe5 | func pointer
    bx       ip                       @ 020042E0 1cff2fe1
    .word    0x0215C154          @ 020042E4
    .word    0x020041E0          @ 020042E8 | func pointer -> vram_020041E0

@ ======================================================================
@ display_020042EC  [arm]  addr=0x020042EC size=0x28  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_020042EC:
    .arm
    ldr      r2, [pc, #0x14]          @ 020042EC 14209fe5 | HW: Engine B display regs
    ldr      r0, [pc, #0x14]          @ 020042F0 14009fe5 | ptr 0x0215C156
    ldr      r1, [r2]                 @ 020042F4 001092e5 | HW: Engine B display regs
    ldr      ip, [pc, #0x10]          @ 020042F8 10c09fe5 | func pointer
    bic      r1, r1, #0x40000000      @ 020042FC 0111c1e3
    str      r1, [r2]                 @ 02004300 001082e5 | HW: Engine B display regs
    bx       ip                       @ 02004304 1cff2fe1
    .word    0x04001000          @ 02004308 | HW: Engine B display regs
    .word    0x0215C156          @ 0200430C
    .word    0x020041E0          @ 02004310 | func pointer -> vram_020041E0

@ ======================================================================
@ display_02004314  [arm]  addr=0x02004314 size=0x28  category=display
@   - Accesses hardware: Engine B display regs
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
display_02004314:
    .arm
    ldr      r2, [pc, #0x14]          @ 02004314 14209fe5 | HW: Engine B display regs
    ldr      r0, [pc, #0x14]          @ 02004318 14009fe5 | ptr 0x0215C158
    ldr      r1, [r2]                 @ 0200431C 001092e5 | HW: Engine B display regs
    ldr      ip, [pc, #0x10]          @ 02004320 10c09fe5 | func pointer
    bic      r1, r1, #0x80000000      @ 02004324 0211c1e3
    str      r1, [r2]                 @ 02004328 001082e5 | HW: Engine B display regs
    bx       ip                       @ 0200432C 1cff2fe1
    .word    0x04001000          @ 02004330 | HW: Engine B display regs
    .word    0x0215C158          @ 02004334
    .word    0x020041E0          @ 02004338 | func pointer -> vram_020041E0

@ ======================================================================
@ vram_0200433C  [arm]  addr=0x0200433C size=0x180  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Calls: sub_02007554
@   - Called from 0 known site(s)
@ ======================================================================
vram_0200433C:
    .arm
    push     {r4, lr}                 @ 0200433C 10402de9
    ldrh     r4, [r0]                 @ 02004340 b040d0e1
    mov      r1, #0                   @ 02004344 0010a0e3
    strh     r1, [r0]                 @ 02004348 b010c0e1
    tst      r4, #1                   @ 0200434C 010014e3
    ldrne    r0, [pc, #0x7c]          @ 02004350 7c009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 02004354 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #2                   @ 02004358 020014e3
    ldrne    r0, [pc, #0x74]          @ 0200435C 74009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 02004360 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #4                   @ 02004364 040014e3
    ldrne    r0, [pc, #0x6c]          @ 02004368 6c009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 0200436C 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #8                   @ 02004370 080014e3
    ldrne    r0, [pc, #0x64]          @ 02004374 64009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 02004378 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #0x10                @ 0200437C 100014e3
    ldrne    r0, [pc, #0x5c]          @ 02004380 5c009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 02004384 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #0x20                @ 02004388 200014e3
    ldrne    r0, [pc, #0x54]          @ 0200438C 54009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 02004390 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #0x40                @ 02004394 400014e3
    ldrne    r0, [pc, #0x4c]          @ 02004398 4c009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 0200439C 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #0x80                @ 020043A0 800014e3
    ldrne    r0, [pc, #0x44]          @ 020043A4 44009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 020043A8 0010c015 | HW: VRAMCNT/WRAMCNT
    tst      r4, #0x100               @ 020043AC 010c14e3
    ldrne    r0, [pc, #0x3c]          @ 020043B0 3c009f15 | HW: VRAMCNT/WRAMCNT
    strbne   r1, [r0]                 @ 020043B4 0010c015 | HW: VRAMCNT/WRAMCNT
    ldr      r1, [pc, #0x38]          @ 020043B8 38109fe5 | ptr 0x0215C102
    lsl      r0, r4, #0x10            @ 020043BC 0408a0e1
    ldrh     r1, [r1]                 @ 020043C0 b010d1e1
    lsr      r0, r0, #0x10            @ 020043C4 2008a0e1
    bl       sub_02007554             @ 020043C8 610c00eb
    mov      r0, r4                   @ 020043CC 0400a0e1
    pop      {r4, pc}                 @ 020043D0 1080bde8
    .word    0x04000240          @ 020043D4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000241          @ 020043D8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000242          @ 020043DC | HW: VRAMCNT/WRAMCNT
    .word    0x04000243          @ 020043E0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000244          @ 020043E4 | HW: VRAMCNT/WRAMCNT
    .word    0x04000245          @ 020043E8 | HW: VRAMCNT/WRAMCNT
    .word    0x04000246          @ 020043EC | HW: VRAMCNT/WRAMCNT
    .word    0x04000248          @ 020043F0 | HW: VRAMCNT/WRAMCNT
    .word    0x04000249          @ 020043F4 | HW: VRAMCNT/WRAMCNT
    .word    0x0215C102          @ 020043F8
    .word    0xE59F0004          @ 020043FC
    .word    0xE59FC004          @ 02004400
    .word    0xE12FFF1C          @ 02004404
    .word    0x0215C142          @ 02004408
    .word    0x0200433C          @ 0200440C | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 02004410
    .word    0xE59FC004          @ 02004414
    .word    0xE12FFF1C          @ 02004418
    .word    0x0215C144          @ 0200441C
    .word    0x0200433C          @ 02004420 | func pointer -> vram_0200433C
    .word    0xE3A02301          @ 02004424
    .word    0xE5921000          @ 02004428
    .word    0xE59F000C          @ 0200442C
    .word    0xE3C11101          @ 02004430
    .word    0xE59FC008          @ 02004434
    .word    0xE5821000          @ 02004438
    .word    0xE12FFF1C          @ 0200443C
    .word    0x0215C14E          @ 02004440
    .word    0x0200433C          @ 02004444 | func pointer -> vram_0200433C
    .word    0xE3A02301          @ 02004448
    .word    0xE5921000          @ 0200444C
    .word    0xE59F000C          @ 02004450
    .word    0xE3C11102          @ 02004454
    .word    0xE59FC008          @ 02004458
    .word    0xE5821000          @ 0200445C
    .word    0xE12FFF1C          @ 02004460
    .word    0x0215C150          @ 02004464
    .word    0x0200433C          @ 02004468 | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 0200446C
    .word    0xE59FC004          @ 02004470
    .word    0xE12FFF1C          @ 02004474
    .word    0x0215C148          @ 02004478
    .word    0x0200433C          @ 0200447C | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 02004480
    .word    0xE59FC004          @ 02004484
    .word    0xE12FFF1C          @ 02004488
    .word    0x0215C14A          @ 0200448C
    .word    0x0200433C          @ 02004490 | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 02004494
    .word    0xE59FC004          @ 02004498
    .word    0xE12FFF1C          @ 0200449C
    .word    0x0215C14C          @ 020044A0
    .word    0x0200433C          @ 020044A4 | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 020044A8
    .word    0xE59FC004          @ 020044AC
    .word    0xE12FFF1C          @ 020044B0
    .word    0x0215C146          @ 020044B4
    .word    0x0200433C          @ 020044B8 | func pointer -> vram_0200433C

@ ======================================================================
@ thunk_020044BC  [arm]  addr=0x020044BC size=0x8C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020044BC:
    .arm
    ldr      r0, [pc, #4]             @ 020044BC 04009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #4]             @ 020044C0 04c09fe5 | func pointer
    bx       ip                       @ 020044C4 1cff2fe1
    .word    0x0215C140          @ 020044C8
    .word    0x0200433C          @ 020044CC | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 020044D0
    .word    0xE59FC004          @ 020044D4
    .word    0xE12FFF1C          @ 020044D8
    .word    0x0215C152          @ 020044DC
    .word    0x0200433C          @ 020044E0 | func pointer -> vram_0200433C
    .word    0xE59F0004          @ 020044E4
    .word    0xE59FC004          @ 020044E8
    .word    0xE12FFF1C          @ 020044EC
    .word    0x0215C154          @ 020044F0
    .word    0x0200433C          @ 020044F4 | func pointer -> vram_0200433C
    .word    0xE59F2014          @ 020044F8
    .word    0xE59F0014          @ 020044FC
    .word    0xE5921000          @ 02004500
    .word    0xE59FC010          @ 02004504
    .word    0xE3C11101          @ 02004508
    .word    0xE5821000          @ 0200450C
    .word    0xE12FFF1C          @ 02004510
    .word    0x04001000          @ 02004514 | HW: Engine B display regs
    .word    0x0215C156          @ 02004518
    .word    0x0200433C          @ 0200451C | func pointer -> vram_0200433C
    .word    0xE59F2014          @ 02004520
    .word    0xE59F0014          @ 02004524
    .word    0xE5921000          @ 02004528
    .word    0xE59FC010          @ 0200452C
    .word    0xE3C11102          @ 02004530
    .word    0xE5821000          @ 02004534
    .word    0xE12FFF1C          @ 02004538
    .word    0x04001000          @ 0200453C | HW: Engine B display regs
    .word    0x0215C158          @ 02004540
    .word    0x0200433C          @ 02004544 | func pointer -> vram_0200433C

@ ======================================================================
@ thunk_02004548  [arm]  addr=0x02004548 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02004548:
    .arm
    ldr      r0, [pc, #4]             @ 02004548 04009fe5 | ptr 0x0215C140
    ldrh     r0, [r0, #0xe]           @ 0200454C be00d0e1
    bx       lr                       @ 02004550 1eff2fe1
    .word    0x0215C140          @ 02004554

@ ======================================================================
@ thunk_02004558  [arm]  addr=0x02004558 size=0x64  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02004558:
    .arm
    ldr      r0, [pc, #4]             @ 02004558 04009fe5 | ptr 0x0215C140
    ldrh     r0, [r0, #0x16]          @ 0200455C b601d0e1
    bx       lr                       @ 02004560 1eff2fe1
    .word    0x0215C140          @ 02004564
    .word    0xE3A01000          @ 02004568
    .word    0xE3100001          @ 0200456C
    .word    0x12811802          @ 02004570
    .word    0xE3100002          @ 02004574
    .word    0x12811802          @ 02004578
    .word    0xE3100004          @ 0200457C
    .word    0x12811802          @ 02004580
    .word    0xE3100008          @ 02004584
    .word    0x12811802          @ 02004588
    .word    0xE3100010          @ 0200458C
    .word    0x12811801          @ 02004590
    .word    0xE3100020          @ 02004594
    .word    0x12811901          @ 02004598
    .word    0xE3100040          @ 0200459C
    .word    0x12811901          @ 020045A0
    .word    0xE3100080          @ 020045A4
    .word    0x12811902          @ 020045A8
    .word    0xE3100C01          @ 020045AC
    .word    0x12811901          @ 020045B0
    .word    0xE1A00001          @ 020045B4
    .word    0xE12FFF1E          @ 020045B8

@ ======================================================================
@ sub_020045BC  [arm]  addr=0x020045BC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020045BC:
    .arm
    ldr      r0, [pc, #8]             @ 020045BC 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 020045C0 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #2]             @ 020045C4 b200d0e1
    bx       ip                       @ 020045C8 1cff2fe1
    .word    0x0215C140          @ 020045CC
    .word    0x02004568          @ 020045D0

@ ======================================================================
@ sub_020045D4  [arm]  addr=0x020045D4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020045D4:
    .arm
    ldr      r0, [pc, #8]             @ 020045D4 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 020045D8 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #4]             @ 020045DC b400d0e1
    bx       ip                       @ 020045E0 1cff2fe1
    .word    0x0215C140          @ 020045E4
    .word    0x02004568          @ 020045E8

@ ======================================================================
@ sub_020045EC  [arm]  addr=0x020045EC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020045EC:
    .arm
    ldr      r0, [pc, #8]             @ 020045EC 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 020045F0 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #0x10]          @ 020045F4 b001d0e1
    bx       ip                       @ 020045F8 1cff2fe1
    .word    0x0215C140          @ 020045FC
    .word    0x02004568          @ 02004600

@ ======================================================================
@ sub_02004604  [arm]  addr=0x02004604 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02004604:
    .arm
    ldr      r0, [pc, #8]             @ 02004604 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 02004608 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #8]             @ 0200460C b800d0e1
    bx       ip                       @ 02004610 1cff2fe1
    .word    0x0215C140          @ 02004614
    .word    0x02004568          @ 02004618

@ ======================================================================
@ sub_0200461C  [arm]  addr=0x0200461C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200461C:
    .arm
    ldr      r0, [pc, #8]             @ 0200461C 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 02004620 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #0xa]           @ 02004624 ba00d0e1
    bx       ip                       @ 02004628 1cff2fe1
    .word    0x0215C140          @ 0200462C
    .word    0x02004568          @ 02004630

@ ======================================================================
@ sub_02004634  [arm]  addr=0x02004634 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004634:
    .arm
    ldr      r0, [pc, #8]             @ 02004634 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 02004638 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #0x12]          @ 0200463C b201d0e1
    bx       ip                       @ 02004640 1cff2fe1
    .word    0x0215C140          @ 02004644
    .word    0x02004568          @ 02004648

@ ======================================================================
@ sub_0200464C  [arm]  addr=0x0200464C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200464C:
    .arm
    ldr      r0, [pc, #8]             @ 0200464C 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 02004650 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #0x14]          @ 02004654 b401d0e1
    bx       ip                       @ 02004658 1cff2fe1
    .word    0x0215C140          @ 0200465C
    .word    0x02004568          @ 02004660

@ ======================================================================
@ sub_02004664  [arm]  addr=0x02004664 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004664:
    .arm
    ldr      r0, [pc, #8]             @ 02004664 08009fe5 | ptr 0x0215C140
    ldr      ip, [pc, #8]             @ 02004668 08c09fe5 | ptr 0x02004568
    ldrh     r0, [r0, #0x18]          @ 0200466C b801d0e1
    bx       ip                       @ 02004670 1cff2fe1
    .word    0x0215C140          @ 02004674
    .word    0x02004568          @ 02004678
    .word    0xE8B0100C          @ 0200467C
    .word    0xE881100C          @ 02004680
    .word    0xE8B0100C          @ 02004684
    .word    0xE881100C          @ 02004688
    .word    0xE8B0100C          @ 0200468C
    .word    0xE881100C          @ 02004690
    .word    0xE8B0100C          @ 02004694
    .word    0xE881100C          @ 02004698
    .word    0xE12FFF1E          @ 0200469C
    .word    0xE92D01F0          @ 020046A0
    .word    0xE8B011FC          @ 020046A4
    .word    0xE88111FC          @ 020046A8
    .word    0xE8B011FC          @ 020046AC
    .word    0xE88111FC          @ 020046B0
    .word    0xE8BD01F0          @ 020046B4
    .word    0xE12FFF1E          @ 020046B8

@ ======================================================================
@ vram_020046BC  [arm]  addr=0x020046BC size=0x60  category=vram
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
vram_020046BC:
    .arm
    ldr      r0, [pc, #0x50]          @ 020046BC 50009fe5 | ptr 0x0215C140
    mov      r2, #0                   @ 020046C0 0020a0e3
    strh     r2, [r0]                 @ 020046C4 b020c0e1
    strh     r2, [r0, #2]             @ 020046C8 b220c0e1
    strh     r2, [r0, #4]             @ 020046CC b420c0e1
    strh     r2, [r0, #6]             @ 020046D0 b620c0e1
    strh     r2, [r0, #8]             @ 020046D4 b820c0e1
    strh     r2, [r0, #0xa]           @ 020046D8 ba20c0e1
    strh     r2, [r0, #0xc]           @ 020046DC bc20c0e1
    strh     r2, [r0, #0xe]           @ 020046E0 be20c0e1
    strh     r2, [r0, #0x10]          @ 020046E4 b021c0e1
    strh     r2, [r0, #0x12]          @ 020046E8 b221c0e1
    strh     r2, [r0, #0x14]          @ 020046EC b421c0e1
    strh     r2, [r0, #0x16]          @ 020046F0 b621c0e1
    ldr      r1, [pc, #0x1c]          @ 020046F4 1c109fe5 | HW: VRAMCNT/WRAMCNT
    strh     r2, [r0, #0x18]          @ 020046F8 b821c0e1
    str      r2, [r1]                 @ 020046FC 002081e5 | HW: VRAMCNT/WRAMCNT
    strb     r2, [r1, #4]             @ 02004700 0420c1e5 | HW: VRAMCNT/WRAMCNT
    strb     r2, [r1, #5]             @ 02004704 0520c1e5 | HW: VRAMCNT/WRAMCNT
    strb     r2, [r1, #6]             @ 02004708 0620c1e5 | HW: VRAMCNT/WRAMCNT
    strh     r2, [r1, #8]             @ 0200470C b820c1e1 | HW: VRAMCNT/WRAMCNT
    bx       lr                       @ 02004710 1eff2fe1
    .word    0x0215C140          @ 02004714
    .word    0x04000240          @ 02004718 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ sub_0200471C  [arm]  addr=0x0200471C size=0x78  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_020056AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200471C:
    .arm
    push     {r4, r5, r6, lr}         @ 0200471C 70402de9
    mov      r5, r0                   @ 02004720 0050a0e1
    mov      r4, r1                   @ 02004724 0140a0e1
    bl       os_disable_irq           @ 02004728 f10a00eb
    cmp      r5, #0                   @ 0200472C 000055e3
    beq      loc_0200474C             @ 02004730 0500000a
    ldr      r1, [pc, #0x4c]          @ 02004734 4c109fe5
    mvn      r2, r4                   @ 02004738 0420e0e1
    add      r1, r1, #0x3000          @ 0200473C 031a81e2
    ldr      r3, [r1, #0xff8]         @ 02004740 f83f91e5
    and      r2, r3, r2               @ 02004744 022003e0
    str      r2, [r1, #0xff8]         @ 02004748 f82f81e5
loc_0200474C:
    bl       os_restore_irq           @ 0200474C ed0a00eb
    ldr      r1, [pc, #0x30]          @ 02004750 30109fe5
    add      r0, r1, #0x3000          @ 02004754 030a81e2
    ldr      r0, [r0, #0xff8]         @ 02004758 f80f90e5
    tst      r4, r0                   @ 0200475C 000014e1
    popne    {r4, r5, r6, pc}         @ 02004760 7080bd18
    add      r0, r1, #0x3f8           @ 02004764 fe0f81e2
    ldr      r5, [pc, #0x1c]          @ 02004768 1c509fe5
    add      r6, r0, #0x3c00          @ 0200476C 0f6b80e2
loc_02004770:
    mov      r0, r5                   @ 02004770 0500a0e1
    bl       sub_020056AC             @ 02004774 cc0300eb
    ldr      r0, [r6]                 @ 02004778 000096e5
    tst      r4, r0                   @ 0200477C 000014e1
    beq      loc_02004770             @ 02004780 faffff0a
    pop      {r4, r5, r6, pc}         @ 02004784 7080bde8
    .word    0x027E0000          @ 02004788
    .word    0x027E0060          @ 0200478C
    .word    0xE12FFF1E          @ 02004790

@ ======================================================================
@ irq_02004794  [arm]  addr=0x02004794 size=0x108  category=irq (inferred)
@   - Uses multiply instructions
@   - Calls: irq_02004AB0
@   - Called from 0 known site(s)
@ ======================================================================
irq_02004794:
    .arm
    push     {r3, r4, r5, lr}         @ 02004794 38402de9
    mov      r1, #0xc                 @ 02004798 0c10a0e3
    mul      r5, r0, r1               @ 0200479C 900105e0
    ldr      r2, [pc, #0x60]          @ 020047A0 60209fe5 | ptr 0x0215C15C
    ldr      r3, [pc, #0x60]          @ 020047A4 60309fe5 | ptr 0x021460E8
    lsl      r4, r0, #1               @ 020047A8 8040a0e1
    ldr      r1, [r2, r5]             @ 020047AC 051092e7
    mov      r0, #0                   @ 020047B0 0000a0e3
    ldrh     r3, [r3, r4]             @ 020047B4 b43093e1
    mov      r4, #1                   @ 020047B8 0140a0e3
    str      r0, [r2, r5]             @ 020047BC 050082e7
    cmp      r1, #0                   @ 020047C0 000051e3
    lsl      r4, r4, r3               @ 020047C4 1443a0e1
    beq      loc_020047D8             @ 020047C8 0200000a
    ldr      r0, [pc, #0x3c]          @ 020047CC 3c009fe5 | ptr 0x0215C164
    ldr      r0, [r0, r5]             @ 020047D0 050090e7
    blx      r1                       @ 020047D4 31ff2fe1
loc_020047D8:
    ldr      r0, [pc, #0x34]          @ 020047D8 34009fe5
    ldr      r1, [pc, #0x34]          @ 020047DC 34109fe5 | ptr 0x0215C160
    add      r0, r0, #0x3000          @ 020047E0 030a80e2
    ldr      r2, [r0, #0xff8]         @ 020047E4 f82f90e5
    ldr      r1, [r1, r5]             @ 020047E8 051091e7
    orr      r2, r2, r4               @ 020047EC 042082e1
    str      r2, [r0, #0xff8]         @ 020047F0 f82f80e5
    cmp      r1, #0                   @ 020047F4 000051e3
    popne    {r3, r4, r5, pc}         @ 020047F8 3880bd18
    mov      r0, r4                   @ 020047FC 0400a0e1
    bl       irq_02004AB0             @ 02004800 aa0000eb
    pop      {r3, r4, r5, pc}         @ 02004804 3880bde8
    .word    0x0215C15C          @ 02004808
    .word    0x021460E8          @ 0200480C
    .word    0x0215C164          @ 02004810
    .word    0x027E0000          @ 02004814
    .word    0x0215C160          @ 02004818
    .word    0xE59FC004          @ 0200481C
    .word    0xE3A00000          @ 02004820
    .word    0xE12FFF1C          @ 02004824
    .word    0x02004794          @ 02004828 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200482C
    .word    0xE3A00001          @ 02004830
    .word    0xE12FFF1C          @ 02004834
    .word    0x02004794          @ 02004838 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200483C
    .word    0xE3A00002          @ 02004840
    .word    0xE12FFF1C          @ 02004844
    .word    0x02004794          @ 02004848 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200484C
    .word    0xE3A00003          @ 02004850
    .word    0xE12FFF1C          @ 02004854
    .word    0x02004794          @ 02004858 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200485C
    .word    0xE3A00004          @ 02004860
    .word    0xE12FFF1C          @ 02004864
    .word    0x02004794          @ 02004868 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200486C
    .word    0xE3A00005          @ 02004870
    .word    0xE12FFF1C          @ 02004874
    .word    0x02004794          @ 02004878 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200487C
    .word    0xE3A00006          @ 02004880
    .word    0xE12FFF1C          @ 02004884
    .word    0x02004794          @ 02004888 | func pointer -> irq_02004794
    .word    0xE59FC004          @ 0200488C
    .word    0xE3A00007          @ 02004890
    .word    0xE12FFF1C          @ 02004894
    .word    0x02004794          @ 02004898 | func pointer -> irq_02004794

@ ======================================================================
@ sub_0200489C  [arm]  addr=0x0200489C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200489C:
    .arm
    ldr      r0, [pc, #0xc]           @ 0200489C 0c009fe5
    mov      r1, #0                   @ 020048A0 0010a0e3
    str      r1, [r0, #4]             @ 020048A4 041080e5
    str      r1, [r0]                 @ 020048A8 001080e5
    bx       lr                       @ 020048AC 1eff2fe1
    .word    0x027E0060          @ 020048B0

@ ======================================================================
@ sub_020048B4  [arm]  addr=0x020048B4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_020048B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020048B4 f8432de9
    mov      r8, #0                   @ 020048B8 0080a0e3
    mov      r2, #0xc                 @ 020048BC 0c20a0e3
    ldr      r4, [pc, #0x6c]          @ 020048C0 6c409fe5
    ldr      r6, [pc, #0x6c]          @ 020048C4 6c609fe5 | ptr 0x0215C15C
    mov      r7, r8                   @ 020048C8 0870a0e1
    mov      lr, r8                   @ 020048CC 08e0a0e1
    mov      ip, #1                   @ 020048D0 01c0a0e3
    mov      r3, r2                   @ 020048D4 0230a0e1

@ ======================================================================
@ sub_020048D8  [arm]  addr=0x020048D8 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020048FC, sub_02004918
@   - Called from 1 known site(s)
@ ======================================================================
sub_020048D8:
    .arm
    tst      r0, #1                   @ 020048D8 010010e3
    beq      loc_02004920             @ 020048DC 0f00000a
    mov      sb, r7                   @ 020048E0 0790a0e1
    cmp      r8, #8                   @ 020048E4 080058e3
    blt      sub_020048FC             @ 020048E8 030000ba
    cmp      r8, #0xb                 @ 020048EC 0b0058e3
    suble    r5, r8, #8               @ 020048F0 085048d2
    mlale    sb, r5, r3, r6           @ 020048F4 956329d0
    ble      sub_02004918             @ 020048F8 060000da

@ ======================================================================
@ sub_020048FC  [arm]  addr=0x020048FC size=0x18  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02004914, sub_02004918
@   - Called from 1 known site(s)
@ ======================================================================
sub_020048FC:
    .arm
    cmp      r8, #3                   @ 020048FC 030058e3
    blt      sub_02004914             @ 02004900 030000ba
    cmp      r8, #6                   @ 02004904 060058e3
    addle    r5, r8, #1               @ 02004908 015088d2
    mlale    sb, r5, r2, r6           @ 0200490C 956229d0
    ble      sub_02004918             @ 02004910 000000da

@ ======================================================================
@ sub_02004914  [arm]  addr=0x02004914 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004914:
    .arm
    str      r1, [r4, r8, lsl #2]     @ 02004914 081184e7

@ ======================================================================
@ sub_02004918  [arm]  addr=0x02004918 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020048D8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02004918:
    .arm
    cmp      sb, #0                   @ 02004918 000059e3
    stmne    sb, {r1, ip, lr}         @ 0200491C 02508918
loc_02004920:
    add      r8, r8, #1               @ 02004920 018088e2
    cmp      r8, #0x16                @ 02004924 160058e3
    lsr      r0, r0, #1               @ 02004928 a000a0e1
    blt      sub_020048D8             @ 0200492C e9ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02004930 f883bde8
    .word    0x027E0000          @ 02004934
    .word    0x0215C15C          @ 02004938

@ ======================================================================
@ sub_0200493C  [arm]  addr=0x0200493C size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200493C:
    .arm
    ldr      r2, [pc, #0x7c]          @ 0200493C 7c209fe5
    mov      r1, #0                   @ 02004940 0010a0e3

@ ======================================================================
@ sub_02004944  [arm]  addr=0x02004944 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02004974
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004944:
    .arm
    tst      r0, #1                   @ 02004944 010010e3
    beq      loc_020049A4             @ 02004948 1500000a
    cmp      r1, #8                   @ 0200494C 080051e3
    blt      sub_02004974             @ 02004950 070000ba
    cmp      r1, #0xb                 @ 02004954 0b0051e3
    bgt      sub_02004974             @ 02004958 050000ca
    sub      r1, r1, #8               @ 0200495C 081041e2
    mov      r0, #0xc                 @ 02004960 0c00a0e3
    mul      r2, r1, r0               @ 02004964 910002e0
    ldr      r0, [pc, #0x54]          @ 02004968 54009fe5 | ptr 0x0215C15C
    ldr      r0, [r0, r2]             @ 0200496C 020090e7
    bx       lr                       @ 02004970 1eff2fe1

@ ======================================================================
@ sub_02004974  [arm]  addr=0x02004974 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0200499C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004974:
    .arm
    cmp      r1, #3                   @ 02004974 030051e3
    blt      sub_0200499C             @ 02004978 070000ba
    cmp      r1, #6                   @ 0200497C 060051e3
    bgt      sub_0200499C             @ 02004980 050000ca
    add      r1, r1, #1               @ 02004984 011081e2
    mov      r0, #0xc                 @ 02004988 0c00a0e3
    mul      r2, r1, r0               @ 0200498C 910002e0
    ldr      r0, [pc, #0x2c]          @ 02004990 2c009fe5 | ptr 0x0215C15C
    ldr      r0, [r0, r2]             @ 02004994 020090e7
    bx       lr                       @ 02004998 1eff2fe1

@ ======================================================================
@ sub_0200499C  [arm]  addr=0x0200499C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004944
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200499C:
    .arm
    ldr      r0, [r2]                 @ 0200499C 000092e5
    bx       lr                       @ 020049A0 1eff2fe1
loc_020049A4:
    add      r1, r1, #1               @ 020049A4 011081e2
    cmp      r1, #0x16                @ 020049A8 160051e3
    lsr      r0, r0, #1               @ 020049AC a000a0e1
    add      r2, r2, #4               @ 020049B0 042082e2
    blt      sub_02004944             @ 020049B4 e2ffffba
    mov      r0, #0                   @ 020049B8 0000a0e3
    bx       lr                       @ 020049BC 1eff2fe1
    .word    0x027E0000          @ 020049C0
    .word    0x0215C15C          @ 020049C4

@ ======================================================================
@ irq_020049C8  [arm]  addr=0x020049C8 size=0x48  category=irq (inferred)
@   - Uses multiply instructions
@   - Calls: irq_02004A80
@   - Called from 2 known site(s)
@ ======================================================================
irq_020049C8:
    .arm
    push     {r4, r5, r6, lr}         @ 020049C8 70402de9
    mov      r3, #0xc                 @ 020049CC 0c30a0e3
    mul      r6, r0, r3               @ 020049D0 900306e0
    ldr      ip, [pc, #0x28]          @ 020049D4 28c09fe5 | ptr 0x0215C15C
    add      r4, r0, #8               @ 020049D8 084080e2
    mov      r5, #1                   @ 020049DC 0150a0e3
    lsl      r0, r5, r4               @ 020049E0 1504a0e1
    ldr      r3, [pc, #0x1c]          @ 020049E4 1c309fe5 | ptr 0x0215C164
    str      r1, [ip, r6]             @ 020049E8 06108ce7
    str      r2, [r3, r6]             @ 020049EC 062083e7
    bl       irq_02004A80             @ 020049F0 220000eb
    and      r1, r0, r5, lsl r4       @ 020049F4 151400e0
    ldr      r0, [pc, #0xc]           @ 020049F8 0c009fe5 | ptr 0x0215C160
    str      r1, [r0, r6]             @ 020049FC 061080e7
    pop      {r4, r5, r6, pc}         @ 02004A00 7080bde8
    .word    0x0215C15C          @ 02004A04
    .word    0x0215C164          @ 02004A08
    .word    0x0215C160          @ 02004A0C

@ ======================================================================
@ irq_02004A10  [arm]  addr=0x02004A10 size=0x44  category=irq (inferred)
@   - Uses multiply instructions
@   - Calls: irq_02004A80
@   - Called from 2 known site(s)
@ ======================================================================
irq_02004A10:
    .arm
    push     {r3, r4, r5, lr}         @ 02004A10 38402de9
    mov      r3, #0xc                 @ 02004A14 0c30a0e3
    mul      r5, r0, r3               @ 02004A18 900305e0
    ldr      ip, [pc, #0x24]          @ 02004A1C 24c09fe5 | ptr 0x0215C18C
    add      r0, r0, #3               @ 02004A20 030080e2
    mov      r4, #1                   @ 02004A24 0140a0e3
    lsl      r0, r4, r0               @ 02004A28 1400a0e1
    ldr      r3, [pc, #0x18]          @ 02004A2C 18309fe5 | ptr 0x0215C194
    str      r1, [ip, r5]             @ 02004A30 05108ce7
    str      r2, [r3, r5]             @ 02004A34 052083e7
    bl       irq_02004A80             @ 02004A38 100000eb
    ldr      r0, [pc, #0xc]           @ 02004A3C 0c009fe5 | ptr 0x0215C190
    str      r4, [r0, r5]             @ 02004A40 054080e7
    pop      {r3, r4, r5, pc}         @ 02004A44 3880bde8
    .word    0x0215C18C          @ 02004A48
    .word    0x0215C194          @ 02004A4C
    .word    0x0215C190          @ 02004A50

@ ======================================================================
@ irq_02004A54  [arm]  addr=0x02004A54 size=0x2C  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
irq_02004A54:
    .arm
    ldr      r3, [pc, #0x20]          @ 02004A54 20309fe5 | HW: IME/IE/IF interrupt regs
    mov      r1, #0                   @ 02004A58 0010a0e3
    ldrh     r2, [r3]                 @ 02004A5C b020d3e1 | HW: IME/IE/IF interrupt regs
    strh     r1, [r3]                 @ 02004A60 b010c3e1 | HW: IME/IE/IF interrupt regs
    ldr      r1, [r3, #8]             @ 02004A64 081093e5 | HW: IME/IE/IF interrupt regs
    str      r0, [r3, #8]             @ 02004A68 080083e5 | HW: IME/IE/IF interrupt regs
    ldrh     r0, [r3]                 @ 02004A6C b000d3e1 | HW: IME/IE/IF interrupt regs
    mov      r0, r1                   @ 02004A70 0100a0e1
    strh     r2, [r3]                 @ 02004A74 b020c3e1 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 02004A78 1eff2fe1
    .word    0x04000208          @ 02004A7C | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_02004A80  [arm]  addr=0x02004A80 size=0x30  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
irq_02004A80:
    .arm
    ldr      r3, [pc, #0x24]          @ 02004A80 24309fe5 | HW: IME/IE/IF interrupt regs
    mov      r1, #0                   @ 02004A84 0010a0e3
    ldrh     r2, [r3]                 @ 02004A88 b020d3e1 | HW: IME/IE/IF interrupt regs
    strh     r1, [r3]                 @ 02004A8C b010c3e1 | HW: IME/IE/IF interrupt regs
    ldr      r1, [r3, #8]             @ 02004A90 081093e5 | HW: IME/IE/IF interrupt regs
    orr      r0, r1, r0               @ 02004A94 000081e1
    str      r0, [r3, #8]             @ 02004A98 080083e5 | HW: IME/IE/IF interrupt regs
    ldrh     r0, [r3]                 @ 02004A9C b000d3e1 | HW: IME/IE/IF interrupt regs
    mov      r0, r1                   @ 02004AA0 0100a0e1
    strh     r2, [r3]                 @ 02004AA4 b020c3e1 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 02004AA8 1eff2fe1
    .word    0x04000208          @ 02004AAC | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_02004AB0  [arm]  addr=0x02004AB0 size=0x30  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 7 known site(s)
@ ======================================================================
irq_02004AB0:
    .arm
    ldr      ip, [pc, #0x24]          @ 02004AB0 24c09fe5 | HW: IME/IE/IF interrupt regs
    mov      r2, #0                   @ 02004AB4 0020a0e3
    ldrh     r3, [ip]                 @ 02004AB8 b030dce1 | HW: IME/IE/IF interrupt regs
    mvn      r1, r0                   @ 02004ABC 0010e0e1
    strh     r2, [ip]                 @ 02004AC0 b020cce1 | HW: IME/IE/IF interrupt regs
    ldr      r0, [ip, #8]             @ 02004AC4 08009ce5 | HW: IME/IE/IF interrupt regs
    and      r1, r0, r1               @ 02004AC8 011000e0
    str      r1, [ip, #8]             @ 02004ACC 08108ce5 | HW: IME/IE/IF interrupt regs
    ldrh     r1, [ip]                 @ 02004AD0 b010dce1 | HW: IME/IE/IF interrupt regs
    strh     r3, [ip]                 @ 02004AD4 b030cce1 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 02004AD8 1eff2fe1
    .word    0x04000208          @ 02004ADC | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ irq_02004AE0  [arm]  addr=0x02004AE0 size=0x2C  category=irq
@   - Accesses hardware: IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
irq_02004AE0:
    .arm
    ldr      r3, [pc, #0x20]          @ 02004AE0 20309fe5 | HW: IME/IE/IF interrupt regs
    mov      r1, #0                   @ 02004AE4 0010a0e3
    ldrh     r2, [r3]                 @ 02004AE8 b020d3e1 | HW: IME/IE/IF interrupt regs
    strh     r1, [r3]                 @ 02004AEC b010c3e1 | HW: IME/IE/IF interrupt regs
    ldr      r1, [r3, #0xc]           @ 02004AF0 0c1093e5 | HW: IME/IE/IF interrupt regs
    str      r0, [r3, #0xc]           @ 02004AF4 0c0083e5 | HW: IME/IE/IF interrupt regs
    ldrh     r0, [r3]                 @ 02004AF8 b000d3e1 | HW: IME/IE/IF interrupt regs
    mov      r0, r1                   @ 02004AFC 0100a0e1
    strh     r2, [r3]                 @ 02004B00 b020c3e1 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 02004B04 1eff2fe1
    .word    0x04000208          @ 02004B08 | HW: IME/IE/IF interrupt regs

@ ======================================================================
@ sub_02004B0C  [arm]  addr=0x02004B0C size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004B0C:
    .arm
    ldr      ip, [pc, #0x1c]          @ 02004B0C 1cc09fe5
    ldr      r3, [pc, #0x1c]          @ 02004B10 1c309fe5
    add      r0, ip, #0x3000          @ 02004B14 030a8ce2
    ldr      r2, [pc, #0x18]          @ 02004B18 18209fe5
    ldr      r1, [pc, #0x18]          @ 02004B1C 18109fe5
    str      r3, [r0, #0xf7c]         @ 02004B20 7c3f80e5
    add      r0, ip, #0x3f80          @ 02004B24 fe0d8ce2
    str      r2, [r0, -r1]            @ 02004B28 012000e7
    bx       lr                       @ 02004B2C 1eff2fe1
    .word    0x027E0000          @ 02004B30
    .word    0xFDDB597D          @ 02004B34
    .word    0x7BF9DD5B          @ 02004B38
    .word    0x00000800          @ 02004B3C
    .word    0xE59F0004          @ 02004B40
    .word    0xE1D000B0          @ 02004B44
    .word    0xE12FFF1E          @ 02004B48
    .word    0x0215C1BC          @ 02004B4C

@ ======================================================================
@ cache_mpu_02004B50  [arm]  addr=0x02004B50 size=0x30  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02004B50:
    .arm
    push     {r3, lr}                 @ 02004B50 08402de9
    and      r0, r1, #0x7f00          @ 02004B54 7f0c01e2
    lsl      r0, r0, #8               @ 02004B58 0004a0e1
    lsr      r0, r0, #0x10            @ 02004B5C 2008a0e1
    cmp      r0, #0x10                @ 02004B60 100050e3
    ldreq    r0, [pc, #0x10]          @ 02004B64 10009f05 | ptr 0x0215C1BC
    moveq    r1, #1                   @ 02004B68 0110a003
    strheq   r1, [r0]                 @ 02004B6C b010c001
    popeq    {r3, pc}                 @ 02004B70 0880bd08
    bl       cache_mpu_020076A4       @ 02004B74 ca0a00eb
    pop      {r3, pc}                 @ 02004B78 0880bde8
    .word    0x0215C1BC          @ 02004B7C

@ ======================================================================
@ ipc_02004B80  [arm]  addr=0x02004B80 size=0x2C  category=ipc (inferred)
@   - Contains a loop
@   - Calls: ipc_02009E58
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02004B80:
    .arm
    push     {r4, r5, r6, lr}         @ 02004B80 70402de9
    lsl      r6, r0, #8               @ 02004B84 0064a0e1
    mov      r5, #0xc                 @ 02004B88 0c50a0e3
    mov      r4, #0                   @ 02004B8C 0040a0e3
loc_02004B90:
    mov      r0, r5                   @ 02004B90 0500a0e1
    mov      r1, r6                   @ 02004B94 0610a0e1
    mov      r2, r4                   @ 02004B98 0420a0e1
    bl       ipc_02009E58             @ 02004B9C ad1400eb
    cmp      r0, #0                   @ 02004BA0 000050e3
    bne      loc_02004B90             @ 02004BA4 f9ffff1a
    pop      {r4, r5, r6, pc}         @ 02004BA8 7080bde8

@ ======================================================================
@ memctrl_02004BAC  [arm]  addr=0x02004BAC size=0xD0  category=memctrl
@   - Accesses hardware: EXMEMCNT
@   - Contains a loop
@   - Calls: thunk_02004CC8, bios_waitbyloop_0200068A, sub_02007EC4, thunk_02004D4C
@   - Called from 1 known site(s)
@ ======================================================================
memctrl_02004BAC:
    .arm
    push     {r3, r4, r5, lr}         @ 02004BAC 38402de9
    ldr      r3, [pc, #0xb4]          @ 02004BB0 b4309fe5 | ptr 0x0215C1C0
    ldr      r0, [r3]                 @ 02004BB4 000093e5
    cmp      r0, #0                   @ 02004BB8 000050e3
    popne    {r3, r4, r5, pc}         @ 02004BBC 3880bd18
    ldr      r5, [pc, #0xa8]          @ 02004BC0 a8509fe5
    mov      r2, #0                   @ 02004BC4 0020a0e3
    mov      r4, #1                   @ 02004BC8 0140a0e3
    mov      r1, r5                   @ 02004BCC 0510a0e1
    str      r2, [r5]                 @ 02004BD0 002085e5
    mov      r0, #0x7e                @ 02004BD4 7e00a0e3
    str      r4, [r3]                 @ 02004BD8 004083e5
    bl       thunk_02004CC8           @ 02004BDC 390000eb
    ldrh     r0, [r5, #6]             @ 02004BE0 b600d5e1
    cmp      r0, #0                   @ 02004BE4 000050e3
    beq      loc_02004C04             @ 02004BE8 0500000a
    mov      r4, #0x400               @ 02004BEC 014ba0e3
loc_02004BF0:
    mov      r0, r4                   @ 02004BF0 0400a0e1
    blx      bios_waitbyloop_0200068A @ 02004BF4 a3eefffb
    ldrh     r0, [r5, #6]             @ 02004BF8 b600d5e1
    cmp      r0, #0                   @ 02004BFC 000050e3
    bne      loc_02004BF0             @ 02004C00 faffff1a
loc_02004C04:
    ldr      r4, [pc, #0x68]          @ 02004C04 68409fe5
    mvn      r1, #0                   @ 02004C08 0010e0e3
    mov      r5, #0                   @ 02004C0C 0050a0e3
    mov      r0, r5                   @ 02004C10 0500a0e1
    str      r1, [r4]                 @ 02004C14 001084e5
    lsl      r3, r1, #0x10            @ 02004C18 0138a0e1
    add      r1, r4, #0x10            @ 02004C1C 101084e2
    mov      r2, #0x28                @ 02004C20 2820a0e3
    str      r3, [r4, #4]             @ 02004C24 043084e5
    bl       sub_02007EC4             @ 02004C28 a50c00eb
    ldr      ip, [pc, #0x44]          @ 02004C2C 44c09fe5 | HW: EXMEMCNT
    mov      r2, r5                   @ 02004C30 0520a0e1
    ldrh     r3, [ip]                 @ 02004C34 b030dce1 | HW: EXMEMCNT
    add      r1, r4, #0x40            @ 02004C38 401084e2
    mov      r0, #0x7e                @ 02004C3C 7e00a0e3
    orr      r3, r3, #0x800           @ 02004C40 023b83e3
    strh     r3, [ip]                 @ 02004C44 b030cce1 | HW: EXMEMCNT
    ldrh     r3, [ip]                 @ 02004C48 b030dce1 | HW: EXMEMCNT
    orr      r3, r3, #0x80            @ 02004C4C 803083e3
    strh     r3, [ip]                 @ 02004C50 b030cce1 | HW: EXMEMCNT
    bl       thunk_02004D4C           @ 02004C54 3c0000eb
    mov      r2, r5                   @ 02004C58 0520a0e1
    add      r1, r4, #0x40            @ 02004C5C 401084e2
    mov      r0, #0x7f                @ 02004C60 7f00a0e3
    bl       thunk_02004CC8           @ 02004C64 170000eb
    pop      {r3, r4, r5, pc}         @ 02004C68 3880bde8
    .word    0x0215C1C0          @ 02004C6C
    .word    0x02FFFFF0          @ 02004C70
    .word    0x02FFFFB0          @ 02004C74
    .word    0x04000204          @ 02004C78 | HW: EXMEMCNT

@ ======================================================================
@ timing_02004C7C  [arm]  addr=0x02004C7C size=0x4C  category=timing (inferred)
@   - Contains a loop
@   - Calls: sub_02004D5C, bios_waitbyloop_0200068A
@   - Called from 0 known site(s)
@ ======================================================================
timing_02004C7C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02004C7C f0412de9
    mov      r8, r0                   @ 02004C80 0080a0e1
    mov      r7, r1                   @ 02004C84 0170a0e1
    mov      r6, r2                   @ 02004C88 0260a0e1
    mov      r5, r3                   @ 02004C8C 0350a0e1
    bl       sub_02004D5C             @ 02004C90 310000eb
    cmp      r0, #0                   @ 02004C94 000050e3
    pople    {r4, r5, r6, r7, r8, pc} @ 02004C98 f081bdd8
    mov      r4, #0x400               @ 02004C9C 014ba0e3
loc_02004CA0:
    mov      r0, r4                   @ 02004CA0 0400a0e1
    blx      bios_waitbyloop_0200068A @ 02004CA4 77eefffb
    mov      r0, r8                   @ 02004CA8 0800a0e1
    mov      r1, r7                   @ 02004CAC 0710a0e1
    mov      r2, r6                   @ 02004CB0 0620a0e1
    mov      r3, r5                   @ 02004CB4 0530a0e1
    bl       sub_02004D5C             @ 02004CB8 270000eb
    cmp      r0, #0                   @ 02004CBC 000050e3
    bgt      loc_02004CA0             @ 02004CC0 f6ffffca
    pop      {r4, r5, r6, r7, r8, pc} @ 02004CC4 f081bde8

@ ======================================================================
@ thunk_02004CC8  [arm]  addr=0x02004CC8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004CC8:
    .arm
    ldr      ip, [pc, #4]             @ 02004CC8 04c09fe5 | func pointer
    mov      r3, #0                   @ 02004CCC 0030a0e3
    bx       ip                       @ 02004CD0 1cff2fe1
    .word    0x02004C7C          @ 02004CD4 | func pointer -> timing_02004C7C

@ ======================================================================
@ sub_02004CD8  [arm]  addr=0x02004CD8 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007320, os_disable_irq, sub_02007334, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_02004CD8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02004CD8 f8402de9
    mov      r7, r1                   @ 02004CDC 0170a0e1
    ldrh     r1, [r7, #4]             @ 02004CE0 b410d7e1
    mov      r6, r2                   @ 02004CE4 0260a0e1
    mov      r5, r3                   @ 02004CE8 0350a0e1
    cmp      r0, r1                   @ 02004CEC 010050e1
    mvnne    r0, #1                   @ 02004CF0 0100e013
    popne    {r3, r4, r5, r6, r7, pc} @ 02004CF4 f880bd18
    cmp      r5, #0                   @ 02004CF8 000055e3
    beq      loc_02004D08             @ 02004CFC 0100000a
    bl       sub_02007320             @ 02004D00 860900eb
    b        loc_02004D0C             @ 02004D04 000000ea
loc_02004D08:
    bl       os_disable_irq           @ 02004D08 790900eb
loc_02004D0C:
    mov      r4, r0                   @ 02004D0C 0040a0e1
    mov      r0, #0                   @ 02004D10 0000a0e3
    strh     r0, [r7, #4]             @ 02004D14 b400c7e1
    cmp      r6, #0                   @ 02004D18 000056e3
    beq      loc_02004D24             @ 02004D1C 0000000a
    blx      r6                       @ 02004D20 36ff2fe1
loc_02004D24:
    mov      r0, #0                   @ 02004D24 0000a0e3
    str      r0, [r7]                 @ 02004D28 000087e5
    cmp      r5, #0                   @ 02004D2C 000055e3
    mov      r0, r4                   @ 02004D30 0400a0e1
    beq      loc_02004D40             @ 02004D34 0100000a
    bl       sub_02007334             @ 02004D38 7d0900eb
    b        loc_02004D44             @ 02004D3C 000000ea
loc_02004D40:
    bl       os_restore_irq           @ 02004D40 700900eb
loc_02004D44:
    mov      r0, #0                   @ 02004D44 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02004D48 f880bde8

@ ======================================================================
@ thunk_02004D4C  [arm]  addr=0x02004D4C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004D4C:
    .arm
    ldr      ip, [pc, #4]             @ 02004D4C 04c09fe5 | func pointer
    mov      r3, #0                   @ 02004D50 0030a0e3
    bx       ip                       @ 02004D54 1cff2fe1
    .word    0x02004CD8          @ 02004D58 | func pointer -> sub_02004CD8

@ ======================================================================
@ sub_02004D5C  [arm]  addr=0x02004D5C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007320, os_disable_irq, thunk_02008864, sub_02007334, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004D5C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02004D5C f8432de9
    movs     r6, r3                   @ 02004D60 0360b0e1
    mov      sb, r0                   @ 02004D64 0090a0e1
    mov      r8, r1                   @ 02004D68 0180a0e1
    mov      r7, r2                   @ 02004D6C 0270a0e1
    beq      loc_02004D7C             @ 02004D70 0100000a
    bl       sub_02007320             @ 02004D74 690900eb
    b        loc_02004D80             @ 02004D78 000000ea
loc_02004D7C:
    bl       os_disable_irq           @ 02004D7C 5c0900eb
loc_02004D80:
    mov      r5, r0                   @ 02004D80 0050a0e1
    mov      r0, sb                   @ 02004D84 0900a0e1
    mov      r1, r8                   @ 02004D88 0810a0e1
    bl       thunk_02008864           @ 02004D8C b40e00eb
    movs     r4, r0                   @ 02004D90 0040b0e1
    bne      loc_02004DA8             @ 02004D94 0300001a
    cmp      r7, #0                   @ 02004D98 000057e3
    beq      loc_02004DA4             @ 02004D9C 0000000a
    blx      r7                       @ 02004DA0 37ff2fe1
loc_02004DA4:
    strh     sb, [r8, #4]             @ 02004DA4 b490c8e1
loc_02004DA8:
    cmp      r6, #0                   @ 02004DA8 000056e3
    mov      r0, r5                   @ 02004DAC 0500a0e1
    beq      loc_02004DBC             @ 02004DB0 0100000a
    bl       sub_02007334             @ 02004DB4 5e0900eb
    b        loc_02004DC0             @ 02004DB8 000000ea
loc_02004DBC:
    bl       os_restore_irq           @ 02004DBC 510900eb
loc_02004DC0:
    mov      r0, r4                   @ 02004DC0 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02004DC4 f883bde8
    .word    0xE59FC004          @ 02004DC8
    .word    0xE3A03000          @ 02004DCC
    .word    0xE12FFF1C          @ 02004DD0
    .word    0x02004D5C          @ 02004DD4 | func pointer -> sub_02004D5C
    .word    0xE59F100C          @ 02004DD8
    .word    0xE59F200C          @ 02004DDC
    .word    0xE59FC00C          @ 02004DE0
    .word    0xE3A03001          @ 02004DE4
    .word    0xE12FFF1C          @ 02004DE8
    .word    0x02FFFFE8          @ 02004DEC
    .word    0x02004E3C          @ 02004DF0
    .word    0x02004CD8          @ 02004DF4 | func pointer -> sub_02004CD8

@ ======================================================================
@ thunk_02004DF8  [arm]  addr=0x02004DF8 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004DF8:
    .arm
    ldr      r1, [pc]                 @ 02004DF8 00109fe5 | ptr 0x02004DD8
    bx       r1                       @ 02004DFC 11ff2fe1
    .word    0x02004DD8          @ 02004E00

@ ======================================================================
@ sub_02004E04  [arm]  addr=0x02004E04 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004E04:
    .arm
    ldr      r1, [pc, #0xc]           @ 02004E04 0c109fe5
    ldr      r2, [pc, #0xc]           @ 02004E08 0c209fe5 | ptr 0x02004E24
    ldr      ip, [pc, #0xc]           @ 02004E0C 0cc09fe5 | func pointer
    mov      r3, #1                   @ 02004E10 0130a0e3
    bx       ip                       @ 02004E14 1cff2fe1
    .word    0x02FFFFE8          @ 02004E18
    .word    0x02004E24          @ 02004E1C
    .word    0x02004D5C          @ 02004E20 | func pointer -> sub_02004D5C
    .word    0xE59F100C          @ 02004E24
    .word    0xE1D100B0          @ 02004E28
    .word    0xE3C00080          @ 02004E2C
    .word    0xE1C100B0          @ 02004E30
    .word    0xE12FFF1E          @ 02004E34
    .word    0x04000204          @ 02004E38 | HW: EXMEMCNT
    .word    0xE59F100C          @ 02004E3C
    .word    0xE1D100B0          @ 02004E40
    .word    0xE3800080          @ 02004E44
    .word    0xE1C100B0          @ 02004E48
    .word    0xE12FFF1E          @ 02004E4C
    .word    0x04000204          @ 02004E50 | HW: EXMEMCNT

@ ======================================================================
@ sub_02004E54  [arm]  addr=0x02004E54 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004E54:
    .arm
    ldr      r1, [pc, #8]             @ 02004E54 08109fe5
    ldr      r2, [pc, #8]             @ 02004E58 08209fe5 | ptr 0x02004EA4
    ldr      ip, [pc, #8]             @ 02004E5C 08c09fe5 | func pointer
    bx       ip                       @ 02004E60 1cff2fe1
    .word    0x02FFFFE0          @ 02004E64
    .word    0x02004EA4          @ 02004E68
    .word    0x02004D4C          @ 02004E6C | func pointer -> thunk_02004D4C

@ ======================================================================
@ sub_02004E70  [arm]  addr=0x02004E70 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004E70:
    .arm
    ldr      r1, [pc, #8]             @ 02004E70 08109fe5
    ldr      r2, [pc, #8]             @ 02004E74 08209fe5 | ptr 0x02004E8C
    ldr      ip, [pc, #8]             @ 02004E78 08c09fe5 | ptr 0x02004DC8
    bx       ip                       @ 02004E7C 1cff2fe1
    .word    0x02FFFFE0          @ 02004E80
    .word    0x02004E8C          @ 02004E84
    .word    0x02004DC8          @ 02004E88
    .word    0xE59F100C          @ 02004E8C
    .word    0xE1D100B0          @ 02004E90
    .word    0xE3C00B02          @ 02004E94
    .word    0xE1C100B0          @ 02004E98
    .word    0xE12FFF1E          @ 02004E9C
    .word    0x04000204          @ 02004EA0 | HW: EXMEMCNT
    .word    0xE59F100C          @ 02004EA4
    .word    0xE1D100B0          @ 02004EA8
    .word    0xE3800B02          @ 02004EAC
    .word    0xE1C100B0          @ 02004EB0
    .word    0xE12FFF1E          @ 02004EB4
    .word    0x04000204          @ 02004EB8 | HW: EXMEMCNT

@ ======================================================================
@ thunk_02004EBC  [arm]  addr=0x02004EBC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004EBC:
    .arm
    ldrh     r0, [r0, #4]             @ 02004EBC b400d0e1
    bx       lr                       @ 02004EC0 1eff2fe1

@ ======================================================================
@ sub_02004EC4  [arm]  addr=0x02004EC4 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02004EC4:
    .arm
    ldr      r3, [pc, #0x48]          @ 02004EC4 48309fe5
    ldr      r1, [r3]                 @ 02004EC8 001093e5
    clz      r2, r1                   @ 02004ECC 112f6fe1
    cmp      r2, #0x20                @ 02004ED0 200052e3
    movne    r0, #0x40                @ 02004ED4 4000a013
    bne      loc_02004EF8             @ 02004ED8 0600001a
    add      r3, r3, #4               @ 02004EDC 043083e2
    ldr      r1, [r3]                 @ 02004EE0 001093e5
    clz      r2, r1                   @ 02004EE4 112f6fe1
    cmp      r2, #0x20                @ 02004EE8 200052e3
    ldr      r0, [pc, #0x24]          @ 02004EEC 24009fe5
    bxeq     lr                       @ 02004EF0 1eff2f01
    mov      r0, #0x60                @ 02004EF4 6000a0e3
loc_02004EF8:
    add      r0, r0, r2               @ 02004EF8 020080e0
    mov      r1, #0x80000000          @ 02004EFC 0211a0e3
    lsr      r1, r1, r2               @ 02004F00 3112a0e1
    ldr      r2, [r3]                 @ 02004F04 002093e5
    bic      r2, r2, r1               @ 02004F08 0120c2e1
    str      r2, [r3]                 @ 02004F0C 002083e5
    bx       lr                       @ 02004F10 1eff2fe1
    .word    0x02FFFFB0          @ 02004F14
    .word    0xFFFFFFFD          @ 02004F18

@ ======================================================================
@ sub_02004F1C  [arm]  addr=0x02004F1C size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02004F1C:
    .arm
    ldr      r3, [pc, #0x24]          @ 02004F1C 24309fe5
    cmp      r0, #0x60                @ 02004F20 600050e3
    addpl    r3, r3, #4               @ 02004F24 04308352
    subpl    r0, r0, #0x60            @ 02004F28 60004052
    submi    r0, r0, #0x40            @ 02004F2C 40004042
    mov      r1, #0x80000000          @ 02004F30 0211a0e3
    lsr      r1, r1, r0               @ 02004F34 3110a0e1
    ldr      r2, [r3]                 @ 02004F38 002093e5
    orr      r2, r2, r1               @ 02004F3C 012082e1
    str      r2, [r3]                 @ 02004F40 002083e5
    bx       lr                       @ 02004F44 1eff2fe1
    .word    0x02FFFFB0          @ 02004F48

@ ======================================================================
@ sub_02004F4C  [arm]  addr=0x02004F4C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 28 known site(s)
@ ======================================================================
sub_02004F4C:
    .arm
    push     {r0, r1, r2, r3}         @ 02004F4C 0f002de9

@ ======================================================================
@ sub_02004F50  [arm]  addr=0x02004F50 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F74
@   - Called from 0 known site(s)
@ ======================================================================
sub_02004F50:
    .arm
    push     {r3, lr}                 @ 02004F50 08402de9
    add      r2, sp, #0xc             @ 02004F54 0c208de2
    bic      r2, r2, #3               @ 02004F58 0320c2e3
    ldr      r1, [sp, #0xc]           @ 02004F5C 0c109de5
    add      r2, r2, #4               @ 02004F60 042082e2
    bl       sub_02004F74             @ 02004F64 020000eb
    pop      {r3, lr}                 @ 02004F68 0840bde8
    add      sp, sp, #0x10            @ 02004F6C 10d08de2
    bx       lr                       @ 02004F70 1eff2fe1

@ ======================================================================
@ sub_02004F74  [arm]  addr=0x02004F74 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004F74:
    .arm
    ldr      ip, [pc, #0xc]           @ 02004F74 0cc09fe5 | func pointer
    mov      r3, r2                   @ 02004F78 0230a0e1
    mov      r2, r1                   @ 02004F7C 0120a0e1
    mvn      r1, #0x80000000          @ 02004F80 0211e0e3
    bx       ip                       @ 02004F84 1cff2fe1
    .word    0x02004FB4          @ 02004F88 | func pointer -> thunk_02004FB4

@ ======================================================================
@ sub_02004F8C  [arm]  addr=0x02004F8C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 20 known site(s)
@ ======================================================================
sub_02004F8C:
    .arm
    push     {r0, r1, r2, r3}         @ 02004F8C 0f002de9

@ ======================================================================
@ sub_02004F90  [arm]  addr=0x02004F90 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02004FB4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02004F90:
    .arm
    push     {r3, lr}                 @ 02004F90 08402de9
    add      r3, sp, #0x10            @ 02004F94 10308de2
    bic      r3, r3, #3               @ 02004F98 0330c3e3
    ldr      r2, [sp, #0x10]          @ 02004F9C 10209de5
    add      r3, r3, #4               @ 02004FA0 043083e2
    bl       thunk_02004FB4           @ 02004FA4 020000eb
    pop      {r3, lr}                 @ 02004FA8 0840bde8
    add      sp, sp, #0x10            @ 02004FAC 10d08de2
    bx       lr                       @ 02004FB0 1eff2fe1

@ ======================================================================
@ thunk_02004FB4  [arm]  addr=0x02004FB4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004FB4:
    .arm
    ldr      ip, [pc]                 @ 02004FB4 00c09fe5 | func pointer
    bx       ip                       @ 02004FB8 1cff2fe1
    .word    0x0201B818          @ 02004FBC | func pointer -> sub_0201B818

@ ======================================================================
@ sub_02004FC0  [arm]  addr=0x02004FC0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004FC0:
    .arm
    ldr      r1, [pc, #0xc]           @ 02004FC0 0c109fe5 | ptr 0x0215C1C4
    ldr      r0, [r1, #0x18]          @ 02004FC4 180091e5
    add      r0, r0, #1               @ 02004FC8 010080e2
    str      r0, [r1, #0x18]          @ 02004FCC 180081e5
    bx       lr                       @ 02004FD0 1eff2fe1
    .word    0x0215C1C4          @ 02004FD4

@ ======================================================================
@ thunk_02004FD8  [arm]  addr=0x02004FD8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02004FD8:
    .arm
    ldr      ip, [r0]                 @ 02004FD8 00c090e5
    b        loc_02004FEC             @ 02004FDC 020000ea

@ ======================================================================
@ sub_02004FE0  [arm]  addr=0x02004FE0 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004FE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02004FE0:
    .arm
    cmp      ip, r1                   @ 02004FE0 01005ce1
    bxeq     lr                       @ 02004FE4 1eff2f01
    ldr      ip, [ip, #0x80]          @ 02004FE8 80c09ce5
loc_02004FEC:
    cmp      ip, #0                   @ 02004FEC 00005ce3
    beq      loc_02005004             @ 02004FF0 0300000a
    ldr      r3, [ip, #0x70]          @ 02004FF4 70309ce5
    ldr      r2, [r1, #0x70]          @ 02004FF8 702091e5
    cmp      r3, r2                   @ 02004FFC 020053e1
    bls      sub_02004FE0             @ 02005000 f6ffff9a
loc_02005004:
    cmp      ip, #0                   @ 02005004 00005ce3
    bne      loc_02005030             @ 02005008 0800001a
    ldr      r3, [r0, #4]             @ 0200500C 043090e5
    mov      r2, #0                   @ 02005010 0020a0e3
    cmp      r3, #0                   @ 02005014 000053e3
    streq    r1, [r0]                 @ 02005018 00108005
    strne    r1, [r3, #0x80]          @ 0200501C 80108315
    str      r3, [r1, #0x7c]          @ 02005020 7c3081e5
    str      r2, [r1, #0x80]          @ 02005024 802081e5
    str      r1, [r0, #4]             @ 02005028 041080e5
    bx       lr                       @ 0200502C 1eff2fe1
loc_02005030:
    ldr      r2, [ip, #0x7c]          @ 02005030 7c209ce5
    cmp      r2, #0                   @ 02005034 000052e3
    streq    r1, [r0]                 @ 02005038 00108005
    strne    r1, [r2, #0x80]          @ 0200503C 80108215
    str      r2, [r1, #0x7c]          @ 02005040 7c2081e5
    str      ip, [r1, #0x80]          @ 02005044 80c081e5
    str      r1, [ip, #0x7c]          @ 02005048 7c108ce5
    bx       lr                       @ 0200504C 1eff2fe1

@ ======================================================================
@ sub_02005050  [arm]  addr=0x02005050 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005050:
    .arm
    ldr      r2, [r0]                 @ 02005050 002090e5
    cmp      r2, #0                   @ 02005054 000052e3
    beq      loc_0200507C             @ 02005058 0700000a
    ldr      r1, [r2, #0x80]          @ 0200505C 801092e5
    str      r1, [r0]                 @ 02005060 001080e5
    cmp      r1, #0                   @ 02005064 000051e3
    movne    r0, #0                   @ 02005068 0000a013
    strne    r0, [r1, #0x7c]          @ 0200506C 7c008115
    moveq    r1, #0                   @ 02005070 0010a003
    streq    r1, [r0, #4]             @ 02005074 04108005
    streq    r1, [r2, #0x78]          @ 02005078 78108205
loc_0200507C:
    mov      r0, r2                   @ 0200507C 0200a0e1
    bx       lr                       @ 02005080 1eff2fe1

@ ======================================================================
@ memcpy_02005084  [arm]  addr=0x02005084 size=0x54  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_02005084:
    .arm
    ldr      ip, [r0]                 @ 02005084 00c090e5
    mov      r2, ip                   @ 02005088 0c20a0e1
    cmp      ip, #0                   @ 0200508C 00005ce3
    beq      loc_020050D0             @ 02005090 0e00000a
loc_02005094:
    cmp      r2, r1                   @ 02005094 010052e1
    ldr      r3, [r2, #0x80]          @ 02005098 803092e5
    bne      loc_020050C4             @ 0200509C 0800001a
    cmp      ip, r2                   @ 020050A0 02005ce1
    ldr      ip, [r2, #0x7c]          @ 020050A4 7cc092e5
    streq    r3, [r0]                 @ 020050A8 00308005
    strne    r3, [ip, #0x80]          @ 020050AC 80308c15
    ldr      r1, [r0, #4]             @ 020050B0 041090e5
    cmp      r1, r2                   @ 020050B4 020051e1
    streq    ip, [r0, #4]             @ 020050B8 04c08005
    strne    ip, [r3, #0x7c]          @ 020050BC 7cc08315
    b        loc_020050D0             @ 020050C0 020000ea
loc_020050C4:
    mov      r2, r3                   @ 020050C4 0320a0e1
    cmp      r3, #0                   @ 020050C8 000053e3
    bne      loc_02005094             @ 020050CC f0ffff1a
loc_020050D0:
    mov      r0, r2                   @ 020050D0 0200a0e1
    bx       lr                       @ 020050D4 1eff2fe1

@ ======================================================================
@ sub_020050D8  [arm]  addr=0x020050D8 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020050D8:
    .arm
    ldr      r2, [r0]                 @ 020050D8 002090e5
    cmp      r2, #0                   @ 020050DC 000052e3
    beq      loc_02005100             @ 020050E0 0600000a
    ldr      r1, [r2, #0x10]          @ 020050E4 101092e5
    str      r1, [r0]                 @ 020050E8 001080e5
    cmp      r1, #0                   @ 020050EC 000051e3
    movne    r0, #0                   @ 020050F0 0000a013
    strne    r0, [r1, #0x14]          @ 020050F4 14008115
    moveq    r1, #0                   @ 020050F8 0010a003
    streq    r1, [r0, #4]             @ 020050FC 04108005
loc_02005100:
    mov      r0, r2                   @ 02005100 0200a0e1
    bx       lr                       @ 02005104 1eff2fe1

@ ======================================================================
@ sub_02005108  [arm]  addr=0x02005108 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02005108:
    .arm
    push     {r3, lr}                 @ 02005108 08402de9
    ldr      r1, [pc, #0x4c]          @ 0200510C 4c109fe5 | ptr 0x0215C1C4
    mov      ip, #0                   @ 02005110 00c0a0e3
    ldr      lr, [r1, #0x24]          @ 02005114 24e091e5
    mov      r3, lr                   @ 02005118 0e30a0e1
    b        loc_02005128             @ 0200511C 010000ea

@ ======================================================================
@ sub_02005120  [arm]  addr=0x02005120 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005120
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005120:
    .arm
    mov      ip, r3                   @ 02005120 03c0a0e1
    ldr      r3, [r3, #0x68]          @ 02005124 683093e5
loc_02005128:
    cmp      r3, #0                   @ 02005128 000053e3
    beq      loc_02005140             @ 0200512C 0300000a
    ldr      r2, [r3, #0x70]          @ 02005130 702093e5
    ldr      r1, [r0, #0x70]          @ 02005134 701090e5
    cmp      r2, r1                   @ 02005138 010052e1
    blo      sub_02005120             @ 0200513C f7ffff3a
loc_02005140:
    cmp      ip, #0                   @ 02005140 00005ce3
    ldreq    r1, [pc, #0x14]          @ 02005144 14109f05 | ptr 0x0215C1C4
    streq    lr, [r0, #0x68]          @ 02005148 68e08005
    streq    r0, [r1, #0x24]          @ 0200514C 24008105
    ldrne    r1, [ip, #0x68]          @ 02005150 68109c15
    strne    r1, [r0, #0x68]          @ 02005154 68108015
    strne    r0, [ip, #0x68]          @ 02005158 68008c15
    pop      {r3, pc}                 @ 0200515C 0880bde8
    .word    0x0215C1C4          @ 02005160

@ ======================================================================
@ memcpy_02005164  [arm]  addr=0x02005164 size=0x48  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_02005164:
    .arm
    ldr      r1, [pc, #0x3c]          @ 02005164 3c109fe5 | ptr 0x0215C1C4
    mov      r2, #0                   @ 02005168 0020a0e3
    ldr      r1, [r1, #0x24]          @ 0200516C 241091e5
    b        loc_0200517C             @ 02005170 010000ea
loc_02005174:
    mov      r2, r1                   @ 02005174 0120a0e1
    ldr      r1, [r1, #0x68]          @ 02005178 681091e5
loc_0200517C:
    cmp      r1, #0                   @ 0200517C 000051e3
    beq      loc_0200518C             @ 02005180 0100000a
    cmp      r1, r0                   @ 02005184 000051e1
    bne      loc_02005174             @ 02005188 f9ffff1a
loc_0200518C:
    cmp      r2, #0                   @ 0200518C 000052e3
    ldreq    r1, [r0, #0x68]          @ 02005190 68109005
    ldreq    r0, [pc, #0xc]           @ 02005194 0c009f05 | ptr 0x0215C1C4
    streq    r1, [r0, #0x24]          @ 02005198 24108005
    ldrne    r0, [r0, #0x68]          @ 0200519C 68009015
    strne    r0, [r2, #0x68]          @ 020051A0 68008215
    bx       lr                       @ 020051A4 1eff2fe1
    .word    0x0215C1C4          @ 020051A8

@ ======================================================================
@ sub_020051AC  [arm]  addr=0x020051AC size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02007358, strlen_0200578C, sub_02005B04, sub_02005B50
@   - Called from 6 known site(s)
@ ======================================================================
sub_020051AC:
    .arm
    push     {r4, r5, r6, lr}         @ 020051AC 70402de9
    ldr      r5, [pc, #0xb0]          @ 020051B0 b0509fe5 | ptr 0x0215C1C4
    ldr      r0, [r5, #4]             @ 020051B4 040095e5
    cmp      r0, #0                   @ 020051B8 000050e3
    popne    {r4, r5, r6, pc}         @ 020051BC 7080bd18
    ldrh     r0, [r5, #0x1e]          @ 020051C0 be01d5e1
    ldr      r4, [pc, #0xa0]          @ 020051C4 a0409fe5 | ptr 0x0215C1E0
    cmp      r0, #0                   @ 020051C8 000050e3
    bne      loc_020051DC             @ 020051CC 0200001a
    bl       thunk_02007358           @ 020051D0 600800eb
    cmp      r0, #0x12                @ 020051D4 120050e3
    bne      loc_020051E8             @ 020051D8 0200001a
loc_020051DC:
    mov      r0, #1                   @ 020051DC 0100a0e3
    strh     r0, [r4]                 @ 020051E0 b000c4e1
    pop      {r4, r5, r6, pc}         @ 020051E4 7080bde8
loc_020051E8:
    ldr      r0, [r5, #8]             @ 020051E8 080095e5
    ldr      r6, [r0]                 @ 020051EC 006090e5
    bl       strlen_0200578C          @ 020051F0 650100eb
    mov      r5, r0                   @ 020051F4 0050a0e1
    cmp      r6, r5                   @ 020051F8 050056e1
    cmpne    r5, #0                   @ 020051FC 00005513
    popeq    {r4, r5, r6, pc}         @ 02005200 7080bd08
    ldr      r0, [r6, #0x64]          @ 02005204 640096e5
    cmp      r0, #2                   @ 02005208 020050e3
    beq      loc_02005220             @ 0200520C 0300000a
    mov      r0, r6                   @ 02005210 0600a0e1
    bl       sub_02005B04             @ 02005214 3a0200eb
    cmp      r0, #0                   @ 02005218 000050e3
    popne    {r4, r5, r6, pc}         @ 0200521C 7080bd18
loc_02005220:
    ldr      r0, [pc, #0x40]          @ 02005220 40009fe5 | ptr 0x0215C1C4
    ldr      r2, [r0]                 @ 02005224 002090e5
    cmp      r2, #0                   @ 02005228 000052e3
    beq      loc_0200523C             @ 0200522C 0200000a
    mov      r0, r6                   @ 02005230 0600a0e1
    mov      r1, r5                   @ 02005234 0510a0e1
    blx      r2                       @ 02005238 32ff2fe1
loc_0200523C:
    ldr      r2, [r4, #0xc]           @ 0200523C 0c2094e5
    cmp      r2, #0                   @ 02005240 000052e3
    beq      loc_02005254             @ 02005244 0200000a
    mov      r0, r6                   @ 02005248 0600a0e1
    mov      r1, r5                   @ 0200524C 0510a0e1
    blx      r2                       @ 02005250 32ff2fe1
loc_02005254:
    ldr      r1, [pc, #0xc]           @ 02005254 0c109fe5 | ptr 0x0215C1C4
    mov      r0, r5                   @ 02005258 0500a0e1
    str      r5, [r1, #0x20]          @ 0200525C 205081e5
    bl       sub_02005B50             @ 02005260 3a0200eb
    pop      {r4, r5, r6, pc}         @ 02005264 7080bde8
    .word    0x0215C1C4          @ 02005268
    .word    0x0215C1E0          @ 0200526C

@ ======================================================================
@ sub_02005270  [arm]  addr=0x02005270 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020059F4, sub_020053CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005270:
    .arm
    push     {r3, r4, r5, lr}         @ 02005270 38402de9
    sub      sp, sp, #8               @ 02005274 08d04de2
    ldr      r0, [pc, #0x104]         @ 02005278 04019fe5 | ptr 0x0215C1C4
    ldr      r1, [r0, #0xc]           @ 0200527C 0c1090e5
    cmp      r1, #0                   @ 02005280 000051e3
    addne    sp, sp, #8               @ 02005284 08d08d12
    popne    {r3, r4, r5, pc}         @ 02005288 3880bd18
    mov      r3, #1                   @ 0200528C 0130a0e3
    ldr      r2, [pc, #0xf0]          @ 02005290 f0209fe5 | ptr 0x0215C1E4
    str      r3, [r0, #0xc]           @ 02005294 0c3080e5
    str      r2, [r0, #8]             @ 02005298 082080e5
    ldr      r1, [pc, #0xe8]          @ 0200529C e8109fe5 | ptr 0x0215C2B0
    mov      r2, #0x10                @ 020052A0 1020a0e3
    str      r2, [r1, #0x70]          @ 020052A4 702081e5
    mov      r2, #0                   @ 020052A8 0020a0e3
    str      r2, [r1, #0x6c]          @ 020052AC 6c2081e5
    str      r3, [r1, #0x64]          @ 020052B0 643081e5
    str      r2, [r1, #0x68]          @ 020052B4 682081e5
    str      r2, [r1, #0x74]          @ 020052B8 742081e5
    ldr      r2, [pc, #0xcc]          @ 020052BC cc209fe5
    str      r1, [r0, #0x24]          @ 020052C0 241080e5
    str      r1, [r0, #0x20]          @ 020052C4 201080e5
    cmp      r2, #0                   @ 020052C8 000052e3
    ldrle    r0, [pc, #0xc0]          @ 020052CC c0009fd5
    ldrgt    r1, [pc, #0xc0]          @ 020052D0 c0109fc5
    ldrgt    r0, [pc, #0xc0]          @ 020052D4 c0009fc5
    addgt    r1, r1, #0x3f80          @ 020052D8 fe1d81c2
    subgt    r0, r1, r0               @ 020052DC 000041c0
    sub      r3, r0, r2               @ 020052E0 023040e0
    ldr      r1, [pc, #0xac]          @ 020052E4 ac109fe5
    ldr      r0, [pc, #0xac]          @ 020052E8 ac009fe5
    add      r2, r1, #0x3f80          @ 020052EC fe2d81e2
    sub      r2, r2, r0               @ 020052F0 002042e0
    ldr      r1, [pc, #0x90]          @ 020052F4 90109fe5 | ptr 0x0215C2B0
    mov      r4, #0                   @ 020052F8 0040a0e3
    str      r2, [r1, #0x94]          @ 020052FC 942081e5
    str      r3, [r1, #0x90]          @ 02005300 903081e5
    ldr      r0, [pc, #0x94]          @ 02005304 94009fe5
    str      r4, [r1, #0x98]          @ 02005308 984081e5
    str      r0, [r2, #-8]            @ 0200530C 080002e5
    ldr      r2, [r1, #0x90]          @ 02005310 902091e5
    ldr      r3, [pc, #0x88]          @ 02005314 88309fe5
    ldr      r0, [pc, #0x64]          @ 02005318 64009fe5 | ptr 0x0215C1C4
    str      r3, [r2]                 @ 0200531C 003082e5
    str      r4, [r1, #0xa0]          @ 02005320 a04081e5
    str      r4, [r1, #0x9c]          @ 02005324 9c4081e5
    strh     r4, [r0, #0x1c]          @ 02005328 bc41c0e1
    strh     r4, [r0, #0x1e]          @ 0200532C be41c0e1
    ldr      r2, [pc, #0x70]          @ 02005330 70209fe5 | ptr 0x0215C1E0
    ldr      r1, [pc, #0x70]          @ 02005334 70109fe5
    mov      r0, r4                   @ 02005338 0400a0e1
    str      r2, [r1]                 @ 0200533C 002081e5
    bl       sub_020059F4             @ 02005340 ab0100eb
    ldr      r5, [pc, #0x64]          @ 02005344 64509fe5 | ptr 0x0215C1F0
    mov      ip, #0xc8                @ 02005348 c8c0a0e3
    mov      r2, r4                   @ 0200534C 0420a0e1
    ldr      r1, [pc, #0x5c]          @ 02005350 5c109fe5 | func pointer
    ldr      r3, [pc, #0x5c]          @ 02005354 5c309fe5 | ptr 0x0215C438
    mov      r0, r5                   @ 02005358 0500a0e1
    str      ip, [sp]                 @ 0200535C 00c08de5
    mov      r4, #0x1f                @ 02005360 1f40a0e3
    str      r4, [sp, #4]             @ 02005364 04408de5
    bl       sub_020053CC             @ 02005368 170000eb
    mov      r0, #0x20                @ 0200536C 2000a0e3
    str      r0, [r5, #0x70]          @ 02005370 700085e5
    mov      r0, #1                   @ 02005374 0100a0e3
    str      r0, [r5, #0x64]          @ 02005378 640085e5
    add      sp, sp, #8               @ 0200537C 08d08de2
    pop      {r3, r4, r5, pc}         @ 02005380 3880bde8
    .word    0x0215C1C4          @ 02005384
    .word    0x0215C1E4          @ 02005388
    .word    0x0215C2B0          @ 0200538C
    .word    0x00000000          @ 02005390
    .word    0x027E0080          @ 02005394
    .word    0x027E0000          @ 02005398
    .word    0x00000800          @ 0200539C
    .word    0xFDDB597D          @ 020053A0
    .word    0x7BF9DD5B          @ 020053A4
    .word    0x0215C1E0          @ 020053A8
    .word    0x02FFFFA0          @ 020053AC
    .word    0x0215C1F0          @ 020053B0
    .word    0x02005A1C          @ 020053B4 | func pointer -> cache_mpu_02005A1C
    .word    0x0215C438          @ 020053B8
    .word    0xE59F0004          @ 020053BC
    .word    0xE5900000          @ 020053C0
    .word    0xE12FFF1E          @ 020053C4
    .word    0x0215C1D0          @ 020053C8

@ ======================================================================
@ sub_020053CC  [arm]  addr=0x020053CC size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02004FC0, sub_02005108, sub_02005A98, sub_02007EC4, thunk_02005A90, os_restore_irq
@   - Called from 8 known site(s)
@ ======================================================================
sub_020053CC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020053CC f8432de9
    mov      sb, r0                   @ 020053D0 0090a0e1
    mov      r6, r1                   @ 020053D4 0160a0e1
    mov      r8, r2                   @ 020053D8 0280a0e1
    mov      r7, r3                   @ 020053DC 0370a0e1
    bl       os_disable_irq           @ 020053E0 c30700eb
    mov      r5, r0                   @ 020053E4 0050a0e1
    bl       sub_02004FC0             @ 020053E8 f4feffeb
    str      r0, [sb, #0x6c]          @ 020053EC 6c0089e5
    ldr      r0, [sp, #0x24]          @ 020053F0 24009de5
    mov      r4, #0                   @ 020053F4 0040a0e3
    str      r0, [sb, #0x70]          @ 020053F8 700089e5
    str      r4, [sb, #0x64]          @ 020053FC 644089e5
    str      r4, [sb, #0x74]          @ 02005400 744089e5
    mov      r0, sb                   @ 02005404 0900a0e1
    bl       sub_02005108             @ 02005408 3effffeb
    mov      r1, r6                   @ 0200540C 0610a0e1
    str      r7, [sb, #0x94]          @ 02005410 947089e5
    str      r4, [sb, #0x98]          @ 02005414 984089e5
    ldr      r2, [sp, #0x20]          @ 02005418 20209de5
    ldr      r0, [pc, #0x8c]          @ 0200541C 8c009fe5
    sub      r6, r7, r2               @ 02005420 026047e0
    str      r6, [sb, #0x90]          @ 02005424 906089e5
    str      r0, [r7, #-8]            @ 02005428 080007e5
    sub      r2, r7, #8               @ 0200542C 082047e2
    ldr      r7, [pc, #0x7c]          @ 02005430 7c709fe5
    ldr      r3, [sb, #0x90]          @ 02005434 903099e5
    mov      r0, sb                   @ 02005438 0900a0e1
    str      r7, [r3]                 @ 0200543C 007083e5
    str      r4, [sb, #0xa0]          @ 02005440 a04089e5
    str      r4, [sb, #0x9c]          @ 02005444 9c4089e5
    bl       sub_02005A98             @ 02005448 920100eb
    str      r8, [sb, #4]             @ 0200544C 048089e5
    add      r1, r6, #4               @ 02005450 041086e2
    ldr      r2, [pc, #0x5c]          @ 02005454 5c209fe5 | func pointer
    mov      r0, r4                   @ 02005458 0400a0e1
    str      r2, [sb, #0x3c]          @ 0200545C 3c2089e5
    ldr      r2, [sp, #0x20]          @ 02005460 20209de5
    sub      r2, r2, #0xc             @ 02005464 0c2042e2
    bl       sub_02007EC4             @ 02005468 950a00eb
    str      r4, [sb, #0x84]          @ 0200546C 844089e5
    str      r4, [sb, #0x88]          @ 02005470 884089e5
    str      r4, [sb, #0x8c]          @ 02005474 8c4089e5
    mov      r0, sb                   @ 02005478 0900a0e1
    mov      r1, r4                   @ 0200547C 0410a0e1
    bl       thunk_02005A90           @ 02005480 820100eb
    str      r4, [sb, #0x78]          @ 02005484 784089e5
    str      r4, [sb, #0x80]          @ 02005488 804089e5
    str      r4, [sb, #0x7c]          @ 0200548C 7c4089e5
    mov      r0, r4                   @ 02005490 0400a0e1
    add      r1, sb, #0xa4            @ 02005494 a41089e2
    mov      r2, #0xc                 @ 02005498 0c20a0e3
    bl       sub_02007EC4             @ 0200549C 880a00eb
    str      r4, [sb, #0xb0]          @ 020054A0 b04089e5
    mov      r0, r5                   @ 020054A4 0500a0e1
    bl       os_restore_irq           @ 020054A8 960700eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020054AC f883bde8
    .word    0xFDDB597D          @ 020054B0
    .word    0x7BF9DD5B          @ 020054B4
    .word    0x020054BC          @ 020054B8 | func pointer -> sub_020054BC

@ ======================================================================
@ sub_020054BC  [arm]  addr=0x020054BC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020054DC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020054BC:
    .arm
    push     {r3, lr}                 @ 020054BC 08402de9
    bl       os_disable_irq           @ 020054C0 8b0700eb
    ldr      r0, [pc, #0xc]           @ 020054C4 0c009fe5 | ptr 0x0215C1C4
    mov      r1, #0                   @ 020054C8 0010a0e3
    ldr      r0, [r0, #0x20]          @ 020054CC 200090e5
    bl       sub_020054DC             @ 020054D0 010000eb
    pop      {r3, pc}                 @ 020054D4 0880bde8
    .word    0x0215C1C4          @ 020054D8

@ ======================================================================
@ sub_020054DC  [arm]  addr=0x020054DC size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005A98, sub_02005B50, sub_02005534
@   - Called from 1 known site(s)
@ ======================================================================
sub_020054DC:
    .arm
    push     {r3, r4, r5, lr}         @ 020054DC 38402de9
    ldr      r2, [pc, #0x44]          @ 020054E0 44209fe5 | ptr 0x0215C1C4
    mov      r5, r0                   @ 020054E4 0050a0e1
    ldr      r2, [r2, #0x14]          @ 020054E8 142092e5
    mov      r4, r1                   @ 020054EC 0140a0e1
    cmp      r2, #0                   @ 020054F0 000052e3
    beq      loc_02005520             @ 020054F4 0900000a
    ldr      r1, [pc, #0x30]          @ 020054F8 30109fe5 | func pointer
    bl       sub_02005A98             @ 020054FC 650100eb
    ldr      r0, [r5]                 @ 02005500 000095e5
    mov      r1, #1                   @ 02005504 0110a0e3
    orr      r2, r0, #0x80            @ 02005508 802080e3
    stm      r5, {r2, r4}             @ 0200550C 140085e8
    mov      r0, r5                   @ 02005510 0500a0e1
    str      r1, [r5, #0x64]          @ 02005514 641085e5
    bl       sub_02005B50             @ 02005518 8c0100eb
    pop      {r3, r4, r5, pc}         @ 0200551C 3880bde8
loc_02005520:
    mov      r0, r4                   @ 02005520 0400a0e1
    bl       sub_02005534             @ 02005524 020000eb
    pop      {r3, r4, r5, pc}         @ 02005528 3880bde8
    .word    0x0215C1C4          @ 0200552C
    .word    0x02005534          @ 02005530 | func pointer -> sub_02005534

@ ======================================================================
@ sub_02005534  [arm]  addr=0x02005534 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0200556C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005534:
    .arm
    push     {r3, lr}                 @ 02005534 08402de9
    ldr      r1, [pc, #0x28]          @ 02005538 28109fe5 | ptr 0x0215C1C4
    ldr      r1, [r1, #8]             @ 0200553C 081091e5
    ldr      r3, [r1]                 @ 02005540 003091e5
    ldr      r2, [r3, #0xb4]          @ 02005544 b42093e5
    cmp      r2, #0                   @ 02005548 000052e3
    beq      loc_02005560             @ 0200554C 0300000a
    mov      r1, #0                   @ 02005550 0010a0e3
    str      r1, [r3, #0xb4]          @ 02005554 b41083e5
    blx      r2                       @ 02005558 32ff2fe1
    bl       os_disable_irq           @ 0200555C 640700eb
loc_02005560:
    bl       sub_0200556C             @ 02005560 010000eb
    pop      {r3, pc}                 @ 02005564 0880bde8
    .word    0x0215C1C4          @ 02005568

@ ======================================================================
@ sub_0200556C  [arm]  addr=0x0200556C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005A2C, sub_02005EEC, memcpy_02005084, memcpy_02005164, sub_020056FC, sub_02005A5C, sub_020057B8, cache_mpu_020076A4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200556C:
    .arm
    push     {r4, lr}                 @ 0200556C 10402de9
    ldr      r0, [pc, #0x4c]          @ 02005570 4c009fe5 | ptr 0x0215C1C4
    ldr      r0, [r0, #8]             @ 02005574 080090e5
    ldr      r4, [r0]                 @ 02005578 004090e5
    bl       sub_02005A2C             @ 0200557C 2a0100eb
    mov      r0, r4                   @ 02005580 0400a0e1
    bl       sub_02005EEC             @ 02005584 580200eb
    ldr      r0, [r4, #0x78]          @ 02005588 780094e5
    cmp      r0, #0                   @ 0200558C 000050e3
    beq      loc_0200559C             @ 02005590 0100000a
    mov      r1, r4                   @ 02005594 0410a0e1
    bl       memcpy_02005084          @ 02005598 b9feffeb
loc_0200559C:
    mov      r0, r4                   @ 0200559C 0400a0e1
    bl       memcpy_02005164          @ 020055A0 effeffeb
    mov      r1, #2                   @ 020055A4 0210a0e3
    add      r0, r4, #0x9c            @ 020055A8 9c0084e2
    str      r1, [r4, #0x64]          @ 020055AC 641084e5
    bl       sub_020056FC             @ 020055B0 510000eb
    bl       sub_02005A5C             @ 020055B4 280100eb
    bl       sub_020057B8             @ 020055B8 7e0000eb
    bl       cache_mpu_020076A4       @ 020055BC 380800eb
    pop      {r4, pc}                 @ 020055C0 1080bde8
    .word    0x0215C1C4          @ 020055C4

@ ======================================================================
@ sub_020055C8  [arm]  addr=0x020055C8 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0200556C, sub_02005A2C, sub_02005EEC, timer_02005644, memcpy_02005084, memcpy_02005164, sub_020056FC ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020055C8:
    .arm
    push     {r3, r4, r5, lr}         @ 020055C8 38402de9
    mov      r5, r0                   @ 020055CC 0050a0e1
    bl       os_disable_irq           @ 020055D0 470700eb
    ldr      r1, [pc, #0x64]          @ 020055D4 64109fe5 | ptr 0x0215C1C4
    mov      r4, r0                   @ 020055D8 0040a0e1
    ldr      r0, [r1, #0x20]          @ 020055DC 200091e5
    cmp      r0, r5                   @ 020055E0 050050e1
    bne      loc_020055EC             @ 020055E4 0000001a
    bl       sub_0200556C             @ 020055E8 dfffffeb
loc_020055EC:
    bl       sub_02005A2C             @ 020055EC 0e0100eb
    mov      r0, r5                   @ 020055F0 0500a0e1
    bl       sub_02005EEC             @ 020055F4 3c0200eb
    mov      r0, r5                   @ 020055F8 0500a0e1
    bl       timer_02005644           @ 020055FC 100000eb
    ldr      r0, [r5, #0x78]          @ 02005600 780095e5
    cmp      r0, #0                   @ 02005604 000050e3
    beq      loc_02005614             @ 02005608 0100000a
    mov      r1, r5                   @ 0200560C 0510a0e1
    bl       memcpy_02005084          @ 02005610 9bfeffeb
loc_02005614:
    mov      r0, r5                   @ 02005614 0500a0e1
    bl       memcpy_02005164          @ 02005618 d1feffeb
    mov      r1, #2                   @ 0200561C 0210a0e3
    add      r0, r5, #0x9c            @ 02005620 9c0085e2
    str      r1, [r5, #0x64]          @ 02005624 641085e5
    bl       sub_020056FC             @ 02005628 330000eb
    bl       sub_02005A5C             @ 0200562C 0a0100eb
    mov      r0, r4                   @ 02005630 0400a0e1
    bl       os_restore_irq           @ 02005634 330700eb
    bl       sub_020057B8             @ 02005638 5e0000eb
    pop      {r3, r4, r5, pc}         @ 0200563C 3880bde8
    .word    0x0215C1C4          @ 02005640

@ ======================================================================
@ timer_02005644  [arm]  addr=0x02005644 size=0x18  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006D64
@   - Called from 1 known site(s)
@ ======================================================================
timer_02005644:
    .arm
    push     {r3, lr}                 @ 02005644 08402de9
    ldr      r0, [r0, #0xb0]          @ 02005648 b00090e5
    cmp      r0, #0                   @ 0200564C 000050e3
    popeq    {r3, pc}                 @ 02005650 0880bd08
    bl       timer_02006D64           @ 02005654 c20500eb
    pop      {r3, pc}                 @ 02005658 0880bde8

@ ======================================================================
@ sub_0200565C  [arm]  addr=0x0200565C size=0x3C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq
@   - Called from 9 known site(s)
@ ======================================================================
sub_0200565C:
    .arm
    push     {r3, r4, r5, lr}         @ 0200565C 38402de9
    mov      r5, r0                   @ 02005660 0050a0e1
    bl       os_disable_irq           @ 02005664 220700eb
    ldr      r1, [r5, #0x64]          @ 02005668 641095e5
    mov      r4, r0                   @ 0200566C 0040a0e1
    cmp      r1, #2                   @ 02005670 020051e3
    beq      loc_0200568C             @ 02005674 0400000a
loc_02005678:
    add      r0, r5, #0x9c            @ 02005678 9c0085e2
    bl       sub_020056AC             @ 0200567C 0a0000eb
    ldr      r0, [r5, #0x64]          @ 02005680 640095e5
    cmp      r0, #2                   @ 02005684 020050e3
    bne      loc_02005678             @ 02005688 faffff1a
loc_0200568C:
    mov      r0, r4                   @ 0200568C 0400a0e1
    bl       os_restore_irq           @ 02005690 1c0700eb
    pop      {r3, r4, r5, pc}         @ 02005694 3880bde8

@ ======================================================================
@ sub_02005698  [arm]  addr=0x02005698 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 14 known site(s)
@ ======================================================================
sub_02005698:
    .arm
    ldr      r0, [r0, #0x64]          @ 02005698 640090e5
    cmp      r0, #2                   @ 0200569C 020050e3
    moveq    r0, #1                   @ 020056A0 0100a003
    movne    r0, #0                   @ 020056A4 0000a013
    bx       lr                       @ 020056A8 1eff2fe1

@ ======================================================================
@ sub_020056AC  [arm]  addr=0x020056AC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, thunk_02004FD8, sub_020051AC, os_restore_irq
@   - Called from 26 known site(s)
@ ======================================================================
sub_020056AC:
    .arm
    push     {r4, r5, r6, lr}         @ 020056AC 70402de9
    mov      r6, r0                   @ 020056B0 0060a0e1
    bl       os_disable_irq           @ 020056B4 0e0700eb
    ldr      r1, [pc, #0x38]          @ 020056B8 38109fe5 | ptr 0x0215C1C4
    mov      r4, r0                   @ 020056BC 0040a0e1
    ldr      r0, [r1, #8]             @ 020056C0 080091e5
    cmp      r6, #0                   @ 020056C4 000056e3
    ldr      r5, [r0]                 @ 020056C8 005090e5
    beq      loc_020056E0             @ 020056CC 0300000a
    mov      r0, r6                   @ 020056D0 0600a0e1
    mov      r1, r5                   @ 020056D4 0510a0e1
    str      r6, [r5, #0x78]          @ 020056D8 786085e5
    bl       thunk_02004FD8           @ 020056DC 3dfeffeb
loc_020056E0:
    mov      r0, #0                   @ 020056E0 0000a0e3
    str      r0, [r5, #0x64]          @ 020056E4 640085e5
    bl       sub_020051AC             @ 020056E8 affeffeb
    mov      r0, r4                   @ 020056EC 0400a0e1
    bl       os_restore_irq           @ 020056F0 040700eb
    pop      {r4, r5, r6, pc}         @ 020056F4 7080bde8
    .word    0x0215C1C4          @ 020056F8

@ ======================================================================
@ sub_020056FC  [arm]  addr=0x020056FC size=0x68  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02005050, sub_020051AC, os_restore_irq
@   - Called from 19 known site(s)
@ ======================================================================
sub_020056FC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020056FC f8402de9
    mov      r7, r0                   @ 02005700 0070a0e1
    bl       os_disable_irq           @ 02005704 fa0600eb
    ldr      r1, [r7]                 @ 02005708 001097e5
    mov      r6, r0                   @ 0200570C 0060a0e1
    cmp      r1, #0                   @ 02005710 000051e3
    beq      loc_02005758             @ 02005714 0f00000a
    beq      loc_02005748             @ 02005718 0a00000a
    mov      r5, #1                   @ 0200571C 0150a0e3
    mov      r4, #0                   @ 02005720 0040a0e3
loc_02005724:
    mov      r0, r7                   @ 02005724 0700a0e1
    bl       sub_02005050             @ 02005728 48feffeb
    str      r5, [r0, #0x64]          @ 0200572C 645080e5
    str      r4, [r0, #0x78]          @ 02005730 784080e5
    str      r4, [r0, #0x80]          @ 02005734 804080e5
    str      r4, [r0, #0x7c]          @ 02005738 7c4080e5
    ldr      r0, [r7]                 @ 0200573C 000097e5
    cmp      r0, #0                   @ 02005740 000050e3
    bne      loc_02005724             @ 02005744 f6ffff1a
loc_02005748:
    mov      r0, #0                   @ 02005748 0000a0e3
    str      r0, [r7, #4]             @ 0200574C 040087e5
    str      r0, [r7]                 @ 02005750 000087e5
    bl       sub_020051AC             @ 02005754 94feffeb
loc_02005758:
    mov      r0, r6                   @ 02005758 0600a0e1
    bl       os_restore_irq           @ 0200575C e90600eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02005760 f880bde8

@ ======================================================================
@ sub_02005764  [arm]  addr=0x02005764 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020051AC, os_restore_irq
@   - Called from 20 known site(s)
@ ======================================================================
sub_02005764:
    .arm
    push     {r3, r4, r5, lr}         @ 02005764 38402de9
    mov      r5, r0                   @ 02005768 0050a0e1
    bl       os_disable_irq           @ 0200576C e00600eb
    mov      r1, #1                   @ 02005770 0110a0e3
    mov      r4, r0                   @ 02005774 0040a0e1
    str      r1, [r5, #0x64]          @ 02005778 641085e5
    bl       sub_020051AC             @ 0200577C 8afeffeb
    mov      r0, r4                   @ 02005780 0400a0e1
    bl       os_restore_irq           @ 02005784 df0600eb
    pop      {r3, r4, r5, pc}         @ 02005788 3880bde8

@ ======================================================================
@ strlen_0200578C  [arm]  addr=0x0200578C size=0x2C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
strlen_0200578C:
    .arm
    ldr      r0, [pc, #0x20]          @ 0200578C 20009fe5 | ptr 0x0215C1C4
    ldr      r0, [r0, #0x24]          @ 02005790 240090e5
    b        loc_0200579C             @ 02005794 000000ea
loc_02005798:
    ldr      r0, [r0, #0x68]          @ 02005798 680090e5
loc_0200579C:
    cmp      r0, #0                   @ 0200579C 000050e3
    bxeq     lr                       @ 020057A0 1eff2f01
    ldr      r1, [r0, #0x64]          @ 020057A4 641090e5
    cmp      r1, #1                   @ 020057A8 010051e3
    bne      loc_02005798             @ 020057AC f9ffff1a
    bx       lr                       @ 020057B0 1eff2fe1
    .word    0x0215C1C4          @ 020057B4

@ ======================================================================
@ sub_020057B8  [arm]  addr=0x020057B8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020051AC, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_020057B8:
    .arm
    push     {r4, lr}                 @ 020057B8 10402de9
    bl       os_disable_irq           @ 020057BC cc0600eb
    mov      r4, r0                   @ 020057C0 0040a0e1
    bl       sub_020051AC             @ 020057C4 78feffeb
    mov      r0, r4                   @ 020057C8 0400a0e1
    bl       os_restore_irq           @ 020057CC cd0600eb
    pop      {r4, pc}                 @ 020057D0 1080bde8

@ ======================================================================
@ sub_020057D4  [arm]  addr=0x020057D4 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02005840
@   - Called from 8 known site(s)
@ ======================================================================
sub_020057D4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020057D4 f0412de9
    ldr      r5, [pc, #0xa0]          @ 020057D8 a0509fe5 | ptr 0x0215C1C4
    mov      r7, #0                   @ 020057DC 0070a0e3
    mov      r4, r7                   @ 020057E0 0740a0e1
    mov      r8, r7                   @ 020057E4 0780a0e1
    ldr      r6, [r5, #0x20]          @ 020057E8 206095e5
    bl       os_disable_irq           @ 020057EC c00600eb
    ldr      r1, [r5, #0x24]          @ 020057F0 241095e5
    mov      r5, r0                   @ 020057F4 0050a0e1
    mov      r0, r7                   @ 020057F8 0700a0e1
    cmp      r1, #0                   @ 020057FC 000051e3
    beq      loc_02005830             @ 02005800 0a00000a
    ldr      r2, [r6, #0x70]          @ 02005804 702096e5
loc_02005808:
    cmp      r1, r6                   @ 02005808 060051e1
    moveq    r7, r0                   @ 0200580C 0070a001
    ldr      r0, [r1, #0x70]          @ 02005810 700091e5
    cmp      r2, r0                   @ 02005814 000052e1
    moveq    r4, r1                   @ 02005818 0140a001
    mov      r0, r1                   @ 0200581C 0100a0e1
    ldr      r1, [r1, #0x68]          @ 02005820 681091e5
    addeq    r8, r8, #1               @ 02005824 01808802
    cmp      r1, #0                   @ 02005828 000051e3
    bne      loc_02005808             @ 0200582C f5ffff1a
loc_02005830:
    cmp      r8, #1                   @ 02005830 010058e3
    ble      sub_02005840             @ 02005834 010000da
    cmp      r4, r6                   @ 02005838 060054e1
    bne      loc_0200584C             @ 0200583C 0200001a

@ ======================================================================
@ sub_02005840  [arm]  addr=0x02005840 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, sub_020051AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005840:
    .arm
    mov      r0, r5                   @ 02005840 0500a0e1
    bl       os_restore_irq           @ 02005844 af0600eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02005848 f081bde8
loc_0200584C:
    cmp      r7, #0                   @ 0200584C 000057e3
    ldreq    r1, [r6, #0x68]          @ 02005850 68109605
    ldreq    r0, [pc, #0x24]          @ 02005854 24009f05 | ptr 0x0215C1C4
    streq    r1, [r0, #0x24]          @ 02005858 24108005
    ldrne    r0, [r6, #0x68]          @ 0200585C 68009615
    strne    r0, [r7, #0x68]          @ 02005860 68008715
    ldr      r0, [r4, #0x68]          @ 02005864 680094e5
    str      r0, [r6, #0x68]          @ 02005868 680086e5
    str      r6, [r4, #0x68]          @ 0200586C 686084e5
    bl       sub_020051AC             @ 02005870 4dfeffeb
    mov      r0, r5                   @ 02005874 0500a0e1
    bl       os_restore_irq           @ 02005878 a20600eb
    pop      {r4, r5, r6, r7, r8, pc} @ 0200587C f081bde8
    .word    0x0215C1C4          @ 02005880

@ ======================================================================
@ sub_02005884  [arm]  addr=0x02005884 size=0xA8  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_02005108, sub_020051AC
@   - Called from 5 known site(s)
@ ======================================================================
sub_02005884:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02005884 f0412de9
    ldr      r2, [pc, #0x94]          @ 02005888 94209fe5 | ptr 0x0215C1C4
    mov      r7, r0                   @ 0200588C 0070a0e1
    mov      r6, r1                   @ 02005890 0160a0e1
    ldr      r8, [r2, #0x24]          @ 02005894 248092e5
    mov      r4, #0                   @ 02005898 0040a0e3
    bl       os_disable_irq           @ 0200589C 940600eb
    mov      r5, r0                   @ 020058A0 0050a0e1
    b        loc_020058B0             @ 020058A4 010000ea
loc_020058A8:
    mov      r4, r8                   @ 020058A8 0840a0e1
    ldr      r8, [r8, #0x68]          @ 020058AC 688098e5
loc_020058B0:
    cmp      r8, #0                   @ 020058B0 000058e3
    beq      loc_020058C0             @ 020058B4 0100000a
    cmp      r8, r7                   @ 020058B8 070058e1
    bne      loc_020058A8             @ 020058BC f9ffff1a
loc_020058C0:
    cmp      r8, #0                   @ 020058C0 000058e3
    ldrne    r0, [pc, #0x5c]          @ 020058C4 5c009f15 | ptr 0x0215C1F0
    cmpne    r8, r0                   @ 020058C8 00005811
    bne      loc_020058E0             @ 020058CC 0300001a
    mov      r0, r5                   @ 020058D0 0500a0e1
    bl       os_restore_irq           @ 020058D4 8b0600eb
    mov      r0, #0                   @ 020058D8 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020058DC f081bde8
loc_020058E0:
    ldr      r0, [r8, #0x70]          @ 020058E0 700098e5
    cmp      r0, r6                   @ 020058E4 060050e1
    beq      loc_02005914             @ 020058E8 0900000a
    cmp      r4, #0                   @ 020058EC 000054e3
    ldreq    r1, [r7, #0x68]          @ 020058F0 68109705
    ldreq    r0, [pc, #0x28]          @ 020058F4 28009f05 | ptr 0x0215C1C4
    streq    r1, [r0, #0x24]          @ 020058F8 24108005
    ldrne    r0, [r7, #0x68]          @ 020058FC 68009715
    strne    r0, [r4, #0x68]          @ 02005900 68008415
    mov      r0, r7                   @ 02005904 0700a0e1
    str      r6, [r7, #0x70]          @ 02005908 706087e5
    bl       sub_02005108             @ 0200590C fdfdffeb
    bl       sub_020051AC             @ 02005910 25feffeb
loc_02005914:
    mov      r0, r5                   @ 02005914 0500a0e1
    bl       os_restore_irq           @ 02005918 7a0600eb
    mov      r0, #1                   @ 0200591C 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02005920 f081bde8
    .word    0x0215C1C4          @ 02005924
    .word    0x0215C1F0          @ 02005928

@ ======================================================================
@ thunk_0200592C  [arm]  addr=0x0200592C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 7 known site(s)
@ ======================================================================
thunk_0200592C:
    .arm
    ldr      r0, [r0, #0x70]          @ 0200592C 700090e5
    bx       lr                       @ 02005930 1eff2fe1

@ ======================================================================
@ sub_02005934  [arm]  addr=0x02005934 size=0xC0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02006BC0, os_disable_irq, timer_02006CF8, sub_020056AC, os_restore_irq
@   - Called from 14 known site(s)
@ ======================================================================
sub_02005934:
    .arm
    push     {r4, r5, lr}             @ 02005934 30402de9
    sub      sp, sp, #0x34            @ 02005938 34d04de2
    add      r4, sp, #8               @ 0200593C 08408de2
    mov      r5, r0                   @ 02005940 0050a0e1
    mov      r0, r4                   @ 02005944 0400a0e1
    bl       sub_02006BC0             @ 02005948 9c0400eb
    ldr      r0, [pc, #0x74]          @ 0200594C 74009fe5 | ptr 0x0215C1C4
    ldr      r0, [r0, #8]             @ 02005950 080090e5
    ldr      r0, [r0]                 @ 02005954 000090e5
    str      r0, [sp, #4]             @ 02005958 04008de5
    bl       os_disable_irq           @ 0200595C 640600eb
    ldr      r1, [pc, #0x64]          @ 02005960 64109fe5
    ldr      r2, [sp, #4]             @ 02005964 04209de5
    umull    r1, ip, r5, r1           @ 02005968 95118ce0
    lsr      r1, r1, #6               @ 0200596C 2113a0e1
    str      r4, [r2, #0xb0]          @ 02005970 b04082e5
    add      r2, sp, #4               @ 02005974 04208de2
    mov      r5, r0                   @ 02005978 0050a0e1
    str      r2, [sp]                 @ 0200597C 00208de5
    ldr      r3, [pc, #0x48]          @ 02005980 48309fe5 | ptr 0x020059D4
    mov      r0, r4                   @ 02005984 0400a0e1
    lsr      r2, ip, #6               @ 02005988 2c23a0e1
    orr      r1, r1, ip, lsl #26      @ 0200598C 0c1d81e1
    bl       timer_02006CF8           @ 02005990 d80400eb
    ldr      r0, [sp, #4]             @ 02005994 04009de5
    cmp      r0, #0                   @ 02005998 000050e3
    beq      loc_020059B8             @ 0200599C 0500000a
    mov      r4, #0                   @ 020059A0 0040a0e3
loc_020059A4:
    mov      r0, r4                   @ 020059A4 0400a0e1
    bl       sub_020056AC             @ 020059A8 3fffffeb
    ldr      r0, [sp, #4]             @ 020059AC 04009de5
    cmp      r0, #0                   @ 020059B0 000050e3
    bne      loc_020059A4             @ 020059B4 faffff1a
loc_020059B8:
    mov      r0, r5                   @ 020059B8 0500a0e1
    bl       os_restore_irq           @ 020059BC 510600eb
    add      sp, sp, #0x34            @ 020059C0 34d08de2
    pop      {r4, r5, pc}             @ 020059C4 3080bde8
    .word    0x0215C1C4          @ 020059C8
    .word    0x000082EA          @ 020059CC
    .word    0x020059D4          @ 020059D0
    .word    0xE5902000          @ 020059D4
    .word    0xE3A01000          @ 020059D8
    .word    0xE5801000          @ 020059DC
    .word    0xE59FC008          @ 020059E0
    .word    0xE1A00002          @ 020059E4
    .word    0xE58210B0          @ 020059E8
    .word    0xE12FFF1C          @ 020059EC
    .word    0x02005764          @ 020059F0 | func pointer -> sub_02005764

@ ======================================================================
@ sub_020059F4  [arm]  addr=0x020059F4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020059F4:
    .arm
    push     {r3, r4, r5, lr}         @ 020059F4 38402de9
    mov      r5, r0                   @ 020059F8 0050a0e1
    bl       os_disable_irq           @ 020059FC 3c0600eb
    ldr      r1, [pc, #0x10]          @ 02005A00 10109fe5 | ptr 0x0215C1C4
    ldr      r4, [r1, #0x28]          @ 02005A04 284091e5
    str      r5, [r1, #0x28]          @ 02005A08 285081e5
    bl       os_restore_irq           @ 02005A0C 3d0600eb
    mov      r0, r4                   @ 02005A10 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02005A14 3880bde8
    .word    0x0215C1C4          @ 02005A18

@ ======================================================================
@ cache_mpu_02005A1C  [arm]  addr=0x02005A1C size=0x10  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: sub_020072E0, thunk_020076E4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02005A1C:
    .arm
    push     {r3, lr}                 @ 02005A1C 08402de9
    bl       sub_020072E0             @ 02005A20 2e0600eb
loc_02005A24:
    bl       thunk_020076E4           @ 02005A24 2e0700eb
    b        loc_02005A24             @ 02005A28 fdffffea

@ ======================================================================
@ sub_02005A2C  [arm]  addr=0x02005A2C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_02005A2C:
    .arm
    push     {r4, lr}                 @ 02005A2C 10402de9
    bl       os_disable_irq           @ 02005A30 2f0600eb
    ldr      r1, [pc, #0x1c]          @ 02005A34 1c109fe5 | ptr 0x0215C1C4
    ldr      r3, [r1, #4]             @ 02005A38 043091e5
    cmn      r3, #1                   @ 02005A3C 010073e3
    addlo    r2, r3, #1               @ 02005A40 01208332
    movlo    r4, r3                   @ 02005A44 0340a031
    strlo    r2, [r1, #4]             @ 02005A48 04208135
    bl       os_restore_irq           @ 02005A4C 2d0600eb
    mov      r0, r4                   @ 02005A50 0400a0e1
    pop      {r4, pc}                 @ 02005A54 1080bde8
    .word    0x0215C1C4          @ 02005A58

@ ======================================================================
@ sub_02005A5C  [arm]  addr=0x02005A5C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_02005A5C:
    .arm
    push     {r4, lr}                 @ 02005A5C 10402de9
    bl       os_disable_irq           @ 02005A60 230600eb
    ldr      r1, [pc, #0x20]          @ 02005A64 20109fe5 | ptr 0x0215C1C4
    mov      r4, #0                   @ 02005A68 0040a0e3
    ldr      r3, [r1, #4]             @ 02005A6C 043091e5
    cmp      r3, #0                   @ 02005A70 000053e3
    subne    r2, r3, #1               @ 02005A74 01204312
    movne    r4, r3                   @ 02005A78 0340a011
    strne    r2, [r1, #4]             @ 02005A7C 04208115
    bl       os_restore_irq           @ 02005A80 200600eb
    mov      r0, r4                   @ 02005A84 0400a0e1
    pop      {r4, pc}                 @ 02005A88 1080bde8
    .word    0x0215C1C4          @ 02005A8C

@ ======================================================================
@ thunk_02005A90  [arm]  addr=0x02005A90 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02005A90:
    .arm
    str      r1, [r0, #0xb4]          @ 02005A90 b41080e5
    bx       lr                       @ 02005A94 1eff2fe1

@ ======================================================================
@ sub_02005A98  [arm]  addr=0x02005A98 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02005A98:
    .arm
    add      r1, r1, #4               @ 02005A98 041081e2
    str      r1, [r0, #0x40]          @ 02005A9C 401080e5
    str      r2, [r0, #0x44]          @ 02005AA0 442080e5
    sub      r2, r2, #0x40            @ 02005AA4 402042e2
    tst      r2, #4                   @ 02005AA8 040012e3
    subne    r2, r2, #4               @ 02005AAC 04204212
    str      r2, [r0, #0x38]          @ 02005AB0 382080e5
    ands     r1, r1, #1               @ 02005AB4 011011e2
    movne    r1, #0x3f                @ 02005AB8 3f10a013
    moveq    r1, #0x1f                @ 02005ABC 1f10a003
    str      r1, [r0]                 @ 02005AC0 001080e5
    mov      r1, #0                   @ 02005AC4 0010a0e3
    str      r1, [r0, #4]             @ 02005AC8 041080e5
    str      r1, [r0, #8]             @ 02005ACC 081080e5
    str      r1, [r0, #0xc]           @ 02005AD0 0c1080e5
    str      r1, [r0, #0x10]          @ 02005AD4 101080e5
    str      r1, [r0, #0x14]          @ 02005AD8 141080e5
    str      r1, [r0, #0x18]          @ 02005ADC 181080e5
    str      r1, [r0, #0x1c]          @ 02005AE0 1c1080e5
    str      r1, [r0, #0x20]          @ 02005AE4 201080e5
    str      r1, [r0, #0x24]          @ 02005AE8 241080e5
    str      r1, [r0, #0x28]          @ 02005AEC 281080e5
    str      r1, [r0, #0x2c]          @ 02005AF0 2c1080e5
    str      r1, [r0, #0x30]          @ 02005AF4 301080e5
    str      r1, [r0, #0x34]          @ 02005AF8 341080e5
    str      r1, [r0, #0x3c]          @ 02005AFC 3c1080e5
    bx       lr                       @ 02005B00 1eff2fe1

@ ======================================================================
@ sub_02005B04  [arm]  addr=0x02005B04 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005B04:
    .arm
    push     {r0, lr}                 @ 02005B04 01402de9
    add      r0, r0, #0x48            @ 02005B08 480080e2
    ldr      r1, [pc, #0x38]          @ 02005B0C 38109fe5 | ptr 0x0200D468
    blx      r1                       @ 02005B10 31ff2fe1
    pop      {r0, lr}                 @ 02005B14 0140bde8
    add      r1, r0, #0               @ 02005B18 001080e2
    mrs      r2, apsr                 @ 02005B1C 00200fe1
    str      r2, [r1], #4             @ 02005B20 042081e4
    mov      r0, #0xd3                @ 02005B24 d300a0e3
    msr      cpsr_c, r0               @ 02005B28 00f021e1
    str      sp, [r1, #0x40]          @ 02005B2C 40d081e5
    msr      cpsr_c, r2               @ 02005B30 02f021e1
    mov      r0, #1                   @ 02005B34 0100a0e3
    stm      r1, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} @ 02005B38 ff7f81e8
    add      r0, pc, #8               @ 02005B3C 08008fe2
    str      r0, [r1, #0x3c]          @ 02005B40 3c0081e5
    mov      r0, #0                   @ 02005B44 0000a0e3
    bx       lr                       @ 02005B48 1eff2fe1
    .word    0x0200D468          @ 02005B4C

@ ======================================================================
@ sub_02005B50  [arm]  addr=0x02005B50 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02005B50:
    .arm
    push     {r0, lr}                 @ 02005B50 01402de9
    add      r0, r0, #0x48            @ 02005B54 480080e2
    ldr      r1, [pc, #0x30]          @ 02005B58 30109fe5 | ptr 0x0200D4A8
    blx      r1                       @ 02005B5C 31ff2fe1
    pop      {r0, lr}                 @ 02005B60 0140bde8
    mrs      r1, apsr                 @ 02005B64 00100fe1
    bic      r1, r1, #0x1f            @ 02005B68 1f10c1e3
    orr      r1, r1, #0xd3            @ 02005B6C d31081e3
    msr      cpsr_c, r1               @ 02005B70 01f021e1
    ldr      r1, [r0], #4             @ 02005B74 041090e4
    msr      spsr_fsxc, r1            @ 02005B78 01f06fe1
    ldr      sp, [r0, #0x40]          @ 02005B7C 40d090e5
    ldr      lr, [r0, #0x3c]          @ 02005B80 3ce090e5
    ldm      r0, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^ @ 02005B84 ff7fd0e8
    mov      r0, r0                   @ 02005B88 0000a0e1
    subs     pc, lr, #4               @ 02005B8C 04f05ee2
    .word    0x0200D4A8          @ 02005B90

@ ======================================================================
@ sub_02005B94  [arm]  addr=0x02005B94 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005BC8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02005B94:
    .arm
    push     {r4, lr}                 @ 02005B94 10402de9
    ldr      r4, [pc, #0x24]          @ 02005B98 24409fe5 | ptr 0x021460F8
    ldr      r0, [r4, #4]             @ 02005B9C 040094e5
    cmn      r0, #1                   @ 02005BA0 010070e3
    popne    {r4, pc}                 @ 02005BA4 1080bd18
    mov      r0, #0x80000001          @ 02005BA8 0601a0e3
    str      r0, [r4, #4]             @ 02005BAC 040084e5
    bl       sub_02005BC8             @ 02005BB0 040000eb
    ldr      r1, [r4, #4]             @ 02005BB4 041094e5
    orr      r0, r1, r0               @ 02005BB8 000081e1
    str      r0, [r4, #4]             @ 02005BBC 040084e5
    pop      {r4, pc}                 @ 02005BC0 1080bde8
    .word    0x021460F8          @ 02005BC4

@ ======================================================================
@ sub_02005BC8  [arm]  addr=0x02005BC8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020073AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005BC8:
    .arm
    push     {r3, lr}                 @ 02005BC8 08402de9
    bl       sub_020073AC             @ 02005BCC f60500eb
    ldr      r1, [pc, #4]             @ 02005BD0 04109fe5 | ptr 0x0211B740
    ldr      r0, [r1, r0, lsl #2]     @ 02005BD4 000191e7
    pop      {r3, pc}                 @ 02005BD8 0880bde8
    .word    0x0211B740          @ 02005BDC

@ ======================================================================
@ sub_02005BE0  [arm]  addr=0x02005BE0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005B94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005BE0:
    .arm
    push     {r3, lr}                 @ 02005BE0 08402de9
    bl       sub_02005B94             @ 02005BE4 eaffffeb
    tst      r0, #0x10000000          @ 02005BE8 010210e3
    movne    r0, #1                   @ 02005BEC 0100a013
    moveq    r0, #0                   @ 02005BF0 0000a003
    pop      {r3, pc}                 @ 02005BF4 0880bde8

@ ======================================================================
@ sub_02005BF8  [arm]  addr=0x02005BF8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02005BF8:
    .arm
    mov      r3, #0                   @ 02005BF8 0030a0e3
    str      r3, [r0, #4]             @ 02005BFC 043080e5
    str      r3, [r0]                 @ 02005C00 003080e5
    str      r3, [r0, #0xc]           @ 02005C04 0c3080e5
    str      r3, [r0, #8]             @ 02005C08 083080e5
    str      r1, [r0, #0x10]          @ 02005C0C 101080e5
    str      r2, [r0, #0x14]          @ 02005C10 142080e5
    str      r3, [r0, #0x18]          @ 02005C14 183080e5
    str      r3, [r0, #0x1c]          @ 02005C18 1c3080e5
    bx       lr                       @ 02005C1C 1eff2fe1

@ ======================================================================
@ sub_02005C20  [arm]  addr=0x02005C20 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 7 known site(s)
@ ======================================================================
sub_02005C20:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02005C20 f8402de9
    mov      r5, r0                   @ 02005C24 0050a0e1
    mov      r4, r1                   @ 02005C28 0140a0e1
    mov      r7, r2                   @ 02005C2C 0270a0e1
    bl       os_disable_irq           @ 02005C30 af0500eb
    ldr      r2, [r5, #0x1c]          @ 02005C34 1c2095e5
    ldr      r1, [r5, #0x14]          @ 02005C38 141095e5
    mov      r6, r0                   @ 02005C3C 0060a0e1
    cmp      r1, r2                   @ 02005C40 020051e1
    bgt      loc_02005C7C             @ 02005C44 0c0000ca
    and      r7, r7, #1               @ 02005C48 017007e2

@ ======================================================================
@ sub_02005C4C  [arm]  addr=0x02005C4C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, sub_020056AC, sub_02005C4C, sub_02023F68, sub_020056FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005C4C:
    .arm
    cmp      r7, #0                   @ 02005C4C 000057e3
    bne      loc_02005C64             @ 02005C50 0300001a
    mov      r0, r6                   @ 02005C54 0600a0e1
    bl       os_restore_irq           @ 02005C58 aa0500eb
    mov      r0, #0                   @ 02005C5C 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005C60 f880bde8
loc_02005C64:
    mov      r0, r5                   @ 02005C64 0500a0e1
    bl       sub_020056AC             @ 02005C68 8ffeffeb
    ldr      r2, [r5, #0x1c]          @ 02005C6C 1c2095e5
    ldr      r1, [r5, #0x14]          @ 02005C70 141095e5
    cmp      r1, r2                   @ 02005C74 020051e1
    ble      sub_02005C4C             @ 02005C78 f3ffffda
loc_02005C7C:
    ldr      r0, [r5, #0x18]          @ 02005C7C 180095e5
    add      r0, r0, r2               @ 02005C80 020080e0
    bl       sub_02023F68             @ 02005C84 b77800eb
    ldr      r2, [r5, #0x10]          @ 02005C88 102095e5
    add      r0, r5, #8               @ 02005C8C 080085e2
    str      r4, [r2, r1, lsl #2]     @ 02005C90 014182e7
    ldr      r1, [r5, #0x1c]          @ 02005C94 1c1095e5
    add      r1, r1, #1               @ 02005C98 011081e2
    str      r1, [r5, #0x1c]          @ 02005C9C 1c1085e5
    bl       sub_020056FC             @ 02005CA0 95feffeb
    mov      r0, r6                   @ 02005CA4 0600a0e1
    bl       os_restore_irq           @ 02005CA8 960500eb
    mov      r0, #1                   @ 02005CAC 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005CB0 f880bde8

@ ======================================================================
@ sub_02005CB4  [arm]  addr=0x02005CB4 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_020056AC, sub_02023F68, sub_020056FC
@   - Called from 6 known site(s)
@ ======================================================================
sub_02005CB4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02005CB4 f8402de9
    mov      r6, r0                   @ 02005CB8 0060a0e1
    mov      r5, r1                   @ 02005CBC 0150a0e1
    mov      r7, r2                   @ 02005CC0 0270a0e1
    bl       os_disable_irq           @ 02005CC4 8a0500eb
    ldr      r1, [r6, #0x1c]          @ 02005CC8 1c1096e5
    mov      r4, r0                   @ 02005CCC 0040a0e1
    cmp      r1, #0                   @ 02005CD0 000051e3
    bne      loc_02005D08             @ 02005CD4 0b00001a
    and      r7, r7, #1               @ 02005CD8 017007e2
loc_02005CDC:
    cmp      r7, #0                   @ 02005CDC 000057e3
    bne      loc_02005CF4             @ 02005CE0 0300001a
    mov      r0, r4                   @ 02005CE4 0400a0e1
    bl       os_restore_irq           @ 02005CE8 860500eb
    mov      r0, #0                   @ 02005CEC 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005CF0 f880bde8
loc_02005CF4:
    add      r0, r6, #8               @ 02005CF4 080086e2
    bl       sub_020056AC             @ 02005CF8 6bfeffeb
    ldr      r0, [r6, #0x1c]          @ 02005CFC 1c0096e5
    cmp      r0, #0                   @ 02005D00 000050e3
    beq      loc_02005CDC             @ 02005D04 f4ffff0a
loc_02005D08:
    cmp      r5, #0                   @ 02005D08 000055e3
    ldrne    r1, [r6, #0x10]          @ 02005D0C 10109615
    ldrne    r0, [r6, #0x18]          @ 02005D10 18009615
    ldrne    r0, [r1, r0, lsl #2]     @ 02005D14 00019117
    strne    r0, [r5]                 @ 02005D18 00008515
    ldr      r0, [r6, #0x18]          @ 02005D1C 180096e5
    ldr      r1, [r6, #0x14]          @ 02005D20 141096e5
    add      r0, r0, #1               @ 02005D24 010080e2
    bl       sub_02023F68             @ 02005D28 8e7800eb
    ldr      r2, [r6, #0x1c]          @ 02005D2C 1c2096e5
    mov      r0, r6                   @ 02005D30 0600a0e1
    sub      r2, r2, #1               @ 02005D34 012042e2
    str      r1, [r6, #0x18]          @ 02005D38 181086e5
    str      r2, [r6, #0x1c]          @ 02005D3C 1c2086e5
    bl       sub_020056FC             @ 02005D40 6dfeffeb
    mov      r0, r4                   @ 02005D44 0400a0e1
    bl       os_restore_irq           @ 02005D48 6e0500eb
    mov      r0, #1                   @ 02005D4C 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005D50 f880bde8

@ ======================================================================
@ sub_02005D54  [arm]  addr=0x02005D54 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005D54:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02005D54 f8402de9
    mov      r6, r0                   @ 02005D58 0060a0e1
    mov      r5, r1                   @ 02005D5C 0150a0e1
    mov      r7, r2                   @ 02005D60 0270a0e1
    bl       os_disable_irq           @ 02005D64 620500eb
    ldr      r1, [r6, #0x14]          @ 02005D68 141096e5
    ldr      r2, [r6, #0x1c]          @ 02005D6C 1c2096e5
    mov      r4, r0                   @ 02005D70 0040a0e1
    cmp      r1, r2                   @ 02005D74 020051e1
    bgt      loc_02005DB0             @ 02005D78 0c0000ca
    and      r7, r7, #1               @ 02005D7C 017007e2

@ ======================================================================
@ sub_02005D80  [arm]  addr=0x02005D80 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, sub_020056AC, sub_02005D80, sub_02023F68, sub_020056FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005D80:
    .arm
    cmp      r7, #0                   @ 02005D80 000057e3
    bne      loc_02005D98             @ 02005D84 0300001a
    mov      r0, r4                   @ 02005D88 0400a0e1
    bl       os_restore_irq           @ 02005D8C 5d0500eb
    mov      r0, #0                   @ 02005D90 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005D94 f880bde8
loc_02005D98:
    mov      r0, r6                   @ 02005D98 0600a0e1
    bl       sub_020056AC             @ 02005D9C 42feffeb
    ldr      r1, [r6, #0x14]          @ 02005DA0 141096e5
    ldr      r0, [r6, #0x1c]          @ 02005DA4 1c0096e5
    cmp      r1, r0                   @ 02005DA8 000051e1
    ble      sub_02005D80             @ 02005DAC f3ffffda
loc_02005DB0:
    ldr      r0, [r6, #0x18]          @ 02005DB0 180096e5
    add      r0, r0, r1               @ 02005DB4 010080e0
    sub      r0, r0, #1               @ 02005DB8 010040e2
    bl       sub_02023F68             @ 02005DBC 697800eb
    ldr      r0, [r6, #0x10]          @ 02005DC0 100096e5
    str      r1, [r6, #0x18]          @ 02005DC4 181086e5
    str      r5, [r0, r1, lsl #2]     @ 02005DC8 015180e7
    ldr      r1, [r6, #0x1c]          @ 02005DCC 1c1096e5
    add      r0, r6, #8               @ 02005DD0 080086e2
    add      r1, r1, #1               @ 02005DD4 011081e2
    str      r1, [r6, #0x1c]          @ 02005DD8 1c1086e5
    bl       sub_020056FC             @ 02005DDC 46feffeb
    mov      r0, r4                   @ 02005DE0 0400a0e1
    bl       os_restore_irq           @ 02005DE4 470500eb
    mov      r0, #1                   @ 02005DE8 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005DEC f880bde8

@ ======================================================================
@ sub_02005DF0  [arm]  addr=0x02005DF0 size=0x78  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, sub_020056AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02005DF0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02005DF0 f8402de9
    mov      r6, r0                   @ 02005DF4 0060a0e1
    mov      r5, r1                   @ 02005DF8 0150a0e1
    mov      r7, r2                   @ 02005DFC 0270a0e1
    bl       os_disable_irq           @ 02005E00 3b0500eb
    ldr      r1, [r6, #0x1c]          @ 02005E04 1c1096e5
    mov      r4, r0                   @ 02005E08 0040a0e1
    cmp      r1, #0                   @ 02005E0C 000051e3
    bne      loc_02005E44             @ 02005E10 0b00001a
    and      r7, r7, #1               @ 02005E14 017007e2
loc_02005E18:
    cmp      r7, #0                   @ 02005E18 000057e3
    bne      loc_02005E30             @ 02005E1C 0300001a
    mov      r0, r4                   @ 02005E20 0400a0e1
    bl       os_restore_irq           @ 02005E24 370500eb
    mov      r0, #0                   @ 02005E28 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005E2C f880bde8
loc_02005E30:
    add      r0, r6, #8               @ 02005E30 080086e2
    bl       sub_020056AC             @ 02005E34 1cfeffeb
    ldr      r0, [r6, #0x1c]          @ 02005E38 1c0096e5
    cmp      r0, #0                   @ 02005E3C 000050e3
    beq      loc_02005E18             @ 02005E40 f4ffff0a
loc_02005E44:
    cmp      r5, #0                   @ 02005E44 000055e3
    ldrne    r1, [r6, #0x10]          @ 02005E48 10109615
    ldrne    r0, [r6, #0x18]          @ 02005E4C 18009615
    ldrne    r0, [r1, r0, lsl #2]     @ 02005E50 00019117
    strne    r0, [r5]                 @ 02005E54 00008515
    mov      r0, r4                   @ 02005E58 0400a0e1
    bl       os_restore_irq           @ 02005E5C 290500eb
    mov      r0, #1                   @ 02005E60 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02005E64 f880bde8

@ ======================================================================
@ sub_02005E68  [arm]  addr=0x02005E68 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02005E68:
    .arm
    ldr      r1, [r0, #0xc]           @ 02005E68 0c1090e5
    mov      r2, #0                   @ 02005E6C 0020a0e3
    and      r1, r1, #0xff000000      @ 02005E70 ff1401e2
    bic      r1, r1, #0xff000000      @ 02005E74 ff14c1e3
    str      r2, [r0, #4]             @ 02005E78 042080e5
    str      r2, [r0]                 @ 02005E7C 002080e5
    str      r2, [r0, #8]             @ 02005E80 082080e5
    str      r1, [r0, #0xc]           @ 02005E84 0c1080e5
    bx       lr                       @ 02005E88 1eff2fe1

@ ======================================================================
@ sub_02005E8C  [arm]  addr=0x02005E8C size=0x50  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_02005F34, sub_020056AC, os_restore_irq
@   - Called from 15 known site(s)
@ ======================================================================
sub_02005E8C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02005E8C f8402de9
    mov      r7, r0                   @ 02005E90 0070a0e1
    bl       os_disable_irq           @ 02005E94 160500eb
    ldr      r1, [pc, #0x38]          @ 02005E98 38109fe5 | ptr 0x0215C1E0
    mov      r5, r0                   @ 02005E9C 0050a0e1
    ldr      r6, [r1, #4]             @ 02005EA0 046091e5
    mov      r4, #0                   @ 02005EA4 0040a0e3
loc_02005EA8:
    mov      r0, r7                   @ 02005EA8 0700a0e1
    bl       sub_02005F34             @ 02005EAC 200000eb
    cmp      r0, #0                   @ 02005EB0 000050e3
    bne      loc_02005ECC             @ 02005EB4 0400001a
    mov      r0, r7                   @ 02005EB8 0700a0e1
    str      r7, [r6, #0x84]          @ 02005EBC 847086e5
    bl       sub_020056AC             @ 02005EC0 f9fdffeb
    str      r4, [r6, #0x84]          @ 02005EC4 844086e5
    b        loc_02005EA8             @ 02005EC8 f6ffffea
loc_02005ECC:
    mov      r0, r5                   @ 02005ECC 0500a0e1
    bl       os_restore_irq           @ 02005ED0 0c0500eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02005ED4 f880bde8
    .word    0x0215C1E0          @ 02005ED8

@ ======================================================================
@ thunk_02005EDC  [arm]  addr=0x02005EDC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 15 known site(s)
@ ======================================================================
thunk_02005EDC:
    .arm
    ldr      ip, [pc, #4]             @ 02005EDC 04c09fe5 | func pointer
    mov      r1, #0x10000000          @ 02005EE0 0112a0e3
    bx       ip                       @ 02005EE4 1cff2fe1
    .word    0x02005FC8          @ 02005EE8 | func pointer -> sub_02005FC8

@ ======================================================================
@ sub_02005EEC  [arm]  addr=0x02005EEC size=0x48  category=unknown
@   - Contains a loop
@   - Calls: sub_020050D8, sub_020056FC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02005EEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02005EEC 38402de9
    mov      r5, r0                   @ 02005EF0 0050a0e1
    ldr      r0, [r5, #0x88]          @ 02005EF4 880095e5
    cmp      r0, #0                   @ 02005EF8 000050e3
    popeq    {r3, r4, r5, pc}         @ 02005EFC 3880bd08
    mov      r4, #0                   @ 02005F00 0040a0e3
loc_02005F04:
    add      r0, r5, #0x88            @ 02005F04 880085e2
    bl       sub_020050D8             @ 02005F08 72fcffeb
    ldr      r1, [r0, #0xc]           @ 02005F0C 0c1090e5
    and      r1, r1, #0xff000000      @ 02005F10 ff1401e2
    str      r4, [r0, #8]             @ 02005F14 084080e5
    bic      r1, r1, #0xff000000      @ 02005F18 ff14c1e3
    str      r1, [r0, #0xc]           @ 02005F1C 0c1080e5
    bl       sub_020056FC             @ 02005F20 f5fdffeb
    ldr      r0, [r5, #0x88]          @ 02005F24 880095e5
    cmp      r0, #0                   @ 02005F28 000050e3
    bne      loc_02005F04             @ 02005F2C f4ffff1a
    pop      {r3, r4, r5, pc}         @ 02005F30 3880bde8

@ ======================================================================
@ sub_02005F34  [arm]  addr=0x02005F34 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020060A0, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
sub_02005F34:
    .arm
    push     {r4, r5, r6, lr}         @ 02005F34 70402de9
    mov      r6, r0                   @ 02005F38 0060a0e1
    bl       os_disable_irq           @ 02005F3C ec0400eb
    ldr      r2, [r6, #8]             @ 02005F40 082096e5
    ldr      r1, [pc, #0x78]          @ 02005F44 78109fe5 | ptr 0x0215C1E0
    mov      r4, r0                   @ 02005F48 0040a0e1
    cmp      r2, #0                   @ 02005F4C 000052e3
    ldr      r0, [r1, #4]             @ 02005F50 040091e5
    bne      loc_02005F8C             @ 02005F54 0c00001a
    ldr      r2, [r6, #0xc]           @ 02005F58 0c2096e5
    mov      r1, r6                   @ 02005F5C 0610a0e1
    bic      r2, r2, #0xff000000      @ 02005F60 ff24c2e3
    orr      r3, r2, #0x10000000      @ 02005F64 013282e3
    add      r2, r3, #1               @ 02005F68 012083e2
    and      r3, r3, #0xff000000      @ 02005F6C ff3403e2
    bic      r2, r2, #0xff000000      @ 02005F70 ff24c2e3
    orr      r2, r3, r2               @ 02005F74 022083e1
    str      r0, [r6, #8]             @ 02005F78 080086e5
    str      r2, [r6, #0xc]           @ 02005F7C 0c2086e5
    bl       sub_020060A0             @ 02005F80 460000eb
    mov      r5, #1                   @ 02005F84 0150a0e3
    b        loc_02005FB4             @ 02005F88 090000ea
loc_02005F8C:
    cmp      r2, r0                   @ 02005F8C 000052e1
    movne    r5, #0                   @ 02005F90 0050a013
    bne      loc_02005FB4             @ 02005F94 0600001a
loc_02005F98:
    ldr      r1, [r6, #0xc]           @ 02005F98 0c1096e5
    mov      r5, #1                   @ 02005F9C 0150a0e3
    add      r0, r1, #1               @ 02005FA0 010081e2
    and      r1, r1, #0xff000000      @ 02005FA4 ff1401e2
    bic      r0, r0, #0xff000000      @ 02005FA8 ff04c0e3
    orr      r0, r1, r0               @ 02005FAC 000081e1
    str      r0, [r6, #0xc]           @ 02005FB0 0c0086e5
loc_02005FB4:
    mov      r0, r4                   @ 02005FB4 0400a0e1
    bl       os_restore_irq           @ 02005FB8 d20400eb
    mov      r0, r5                   @ 02005FBC 0500a0e1
    pop      {r4, r5, r6, pc}         @ 02005FC0 7080bde8
    .word    0x0215C1E0          @ 02005FC4

@ ======================================================================
@ sub_02005FC8  [arm]  addr=0x02005FC8 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, sub_020060C4, sub_020056FC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02005FC8:
    .arm
    push     {r4, r5, r6, lr}         @ 02005FC8 70402de9
    mov      r6, r0                   @ 02005FCC 0060a0e1
    mov      r5, r1                   @ 02005FD0 0150a0e1
    bl       os_disable_irq           @ 02005FD4 c60400eb
    cmp      r5, #0                   @ 02005FD8 000055e3
    ldrne    r3, [r6, #0xc]           @ 02005FDC 0c309615
    ldr      r1, [pc, #0xb4]          @ 02005FE0 b4109fe5 | ptr 0x0215C1E0
    andne    r3, r3, #0xff000000      @ 02005FE4 ff340312
    ldr      r2, [r1, #4]             @ 02005FE8 042091e5
    mov      r4, r0                   @ 02005FEC 0040a0e1
    mov      r1, #0                   @ 02005FF0 0010a0e3
    cmpne    r5, r3                   @ 02005FF4 03005511
    beq      loc_02006004             @ 02005FF8 0100000a
    bl       os_restore_irq           @ 02005FFC c10400eb
    pop      {r4, r5, r6, pc}         @ 02006000 7080bde8
loc_02006004:
    ldr      r0, [r6, #0xc]           @ 02006004 0c0096e5
    and      r3, r0, #0xff000000      @ 02006008 ff3400e2
    cmp      r3, #0x10000000          @ 0200600C 010253e3
    beq      loc_02006024             @ 02006010 0300000a
    cmp      r3, #0x20000000          @ 02006014 020253e3
    beq      loc_02006038             @ 02006018 0600000a
    cmp      r3, #0x30000000          @ 0200601C 030253e3
    bne      loc_02006054             @ 02006020 0b00001a
loc_02006024:
    ldr      r0, [r6, #8]             @ 02006024 080096e5
    cmp      r0, r2                   @ 02006028 020050e1
    bne      loc_02006060             @ 0200602C 0b00001a
    ldr      r0, [r6, #0xc]           @ 02006030 0c0096e5
    b        loc_02006038             @ 02006034 ffffffea
loc_02006038:
    sub      r0, r0, #1               @ 02006038 010040e2
    bic      r0, r0, #0xff000000      @ 0200603C ff04c0e3
    orr      r0, r3, r0               @ 02006040 000083e1
    str      r0, [r6, #0xc]           @ 02006044 0c0086e5
    bics     r0, r0, #0xff000000      @ 02006048 ff04d0e3
    moveq    r1, #1                   @ 0200604C 0110a003
    b        loc_02006060             @ 02006050 020000ea
loc_02006054:
    mov      r0, r4                   @ 02006054 0400a0e1
    bl       os_restore_irq           @ 02006058 aa0400eb
    pop      {r4, r5, r6, pc}         @ 0200605C 7080bde8
loc_02006060:
    cmp      r1, #0                   @ 02006060 000051e3
    beq      loc_02006090             @ 02006064 0900000a
    mov      r0, r2                   @ 02006068 0200a0e1
    mov      r1, r6                   @ 0200606C 0610a0e1
    bl       sub_020060C4             @ 02006070 130000eb
    ldr      r0, [r6, #0xc]           @ 02006074 0c0096e5
    mov      r2, #0                   @ 02006078 0020a0e3
    bic      r1, r0, #0xff000000      @ 0200607C ff14c0e3
    mov      r0, r6                   @ 02006080 0600a0e1
    str      r2, [r6, #8]             @ 02006084 082086e5
    str      r1, [r6, #0xc]           @ 02006088 0c1086e5
    bl       sub_020056FC             @ 0200608C 9afdffeb
loc_02006090:
    mov      r0, r4                   @ 02006090 0400a0e1
    bl       os_restore_irq           @ 02006094 9b0400eb
    pop      {r4, r5, r6, pc}         @ 02006098 7080bde8
    .word    0x0215C1E0          @ 0200609C

@ ======================================================================
@ sub_020060A0  [arm]  addr=0x020060A0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020060A0:
    .arm
    ldr      r3, [r0, #0x8c]          @ 020060A0 8c3090e5
    mov      r2, #0                   @ 020060A4 0020a0e3
    cmp      r3, #0                   @ 020060A8 000053e3
    streq    r1, [r0, #0x88]          @ 020060AC 88108005
    strne    r1, [r3, #0x10]          @ 020060B0 10108315
    str      r3, [r1, #0x14]          @ 020060B4 143081e5
    str      r2, [r1, #0x10]          @ 020060B8 102081e5
    str      r1, [r0, #0x8c]          @ 020060BC 8c1080e5
    bx       lr                       @ 020060C0 1eff2fe1

@ ======================================================================
@ sub_020060C4  [arm]  addr=0x020060C4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020060C4:
    .arm
    ldr      r2, [r1, #0x10]          @ 020060C4 102091e5
    ldr      r1, [r1, #0x14]          @ 020060C8 141091e5
    cmp      r2, #0                   @ 020060CC 000052e3
    streq    r1, [r0, #0x8c]          @ 020060D0 8c108005
    strne    r1, [r2, #0x14]          @ 020060D4 14108215
    cmp      r1, #0                   @ 020060D8 000051e3
    streq    r2, [r0, #0x88]          @ 020060DC 88208005
    strne    r2, [r1, #0x10]          @ 020060E0 10208115
    bx       lr                       @ 020060E4 1eff2fe1

@ ======================================================================
@ sub_020060E8  [arm]  addr=0x020060E8 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020060E8:
    .arm
    mov      ip, #0                   @ 020060E8 00c0a0e3
    mov      r1, #0                   @ 020060EC 0010a0e3
loc_020060F0:
    mov      r0, #0                   @ 020060F0 0000a0e3

@ ======================================================================
@ cache_mpu_020060F4  [arm]  addr=0x020060F4 size=0x28  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_020060F4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020060F4:
    .arm
    orr      r2, r1, r0               @ 020060F4 002081e1
    mcr      p15, #0, ip, c7, c10, #4 @ 020060F8 9acf07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r2, c7, c14, #2 @ 020060FC 5e2f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 02006100 200080e2
    cmp      r0, #0x400               @ 02006104 010b50e3
    blt      cache_mpu_020060F4       @ 02006108 f9ffffba
    add      r1, r1, #0x40000000      @ 0200610C 011181e2
    cmp      r1, #0                   @ 02006110 000051e3
    bne      loc_020060F0             @ 02006114 f5ffff1a
    bx       lr                       @ 02006118 1eff2fe1

@ ======================================================================
@ cache_mpu_0200611C  [arm]  addr=0x0200611C size=0x8  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Called from 35 known site(s)
@ ======================================================================
cache_mpu_0200611C:
    .arm
    add      r1, r1, r0               @ 0200611C 001081e0
    bic      r0, r0, #0x1f            @ 02006120 1f00c0e3

@ ======================================================================
@ cache_mpu_02006124  [arm]  addr=0x02006124 size=0x14  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_02006124
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006124:
    .arm
    mcr      p15, #0, r0, c7, c6, #1  @ 02006124 360f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 02006128 200080e2
    cmp      r0, r1                   @ 0200612C 010050e1
    blt      cache_mpu_02006124       @ 02006130 fbffffba
    bx       lr                       @ 02006134 1eff2fe1

@ ======================================================================
@ cache_mpu_02006138  [arm]  addr=0x02006138 size=0x8  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Called from 21 known site(s)
@ ======================================================================
cache_mpu_02006138:
    .arm
    add      r1, r1, r0               @ 02006138 001081e0
    bic      r0, r0, #0x1f            @ 0200613C 1f00c0e3

@ ======================================================================
@ cache_mpu_02006140  [arm]  addr=0x02006140 size=0x14  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_02006140
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006140:
    .arm
    mcr      p15, #0, r0, c7, c10, #1 @ 02006140 3a0f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 02006144 200080e2
    cmp      r0, r1                   @ 02006148 010050e1
    blt      cache_mpu_02006140       @ 0200614C fbffffba
    bx       lr                       @ 02006150 1eff2fe1

@ ======================================================================
@ cache_mpu_02006154  [arm]  addr=0x02006154 size=0xC  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Called from 11 known site(s)
@ ======================================================================
cache_mpu_02006154:
    .arm
    mov      ip, #0                   @ 02006154 00c0a0e3
    add      r1, r1, r0               @ 02006158 001081e0
    bic      r0, r0, #0x1f            @ 0200615C 1f00c0e3

@ ======================================================================
@ cache_mpu_02006160  [arm]  addr=0x02006160 size=0x18  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_02006160
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006160:
    .arm
    mcr      p15, #0, ip, c7, c10, #4 @ 02006160 9acf07ee | CP15 system control (cache/MPU/TCM)
    mcr      p15, #0, r0, c7, c14, #1 @ 02006164 3e0f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 02006168 200080e2
    cmp      r0, r1                   @ 0200616C 010050e1
    blt      cache_mpu_02006160       @ 02006170 faffffba
    bx       lr                       @ 02006174 1eff2fe1

@ ======================================================================
@ thunk_02006178  [arm]  addr=0x02006178 size=0xC  category=cache_mpu
@   - Thunk/veneer: forwards control to another routine
@   - Uses CP15 (cache/MPU/TCM control)
@   - Called from 4 known site(s)
@ ======================================================================
thunk_02006178:
    .arm
    mov      r0, #0                   @ 02006178 0000a0e3
    mcr      p15, #0, r0, c7, c10, #4 @ 0200617C 9a0f07ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006180 1eff2fe1

@ ======================================================================
@ thunk_02006184  [arm]  addr=0x02006184 size=0xC  category=cache_mpu
@   - Thunk/veneer: forwards control to another routine
@   - Uses CP15 (cache/MPU/TCM control)
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02006184:
    .arm
    mov      r0, #0                   @ 02006184 0000a0e3
    mcr      p15, #0, r0, c7, c5, #0  @ 02006188 150f07ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 0200618C 1eff2fe1

@ ======================================================================
@ cache_mpu_02006190  [arm]  addr=0x02006190 size=0x8  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
cache_mpu_02006190:
    .arm
    add      r1, r1, r0               @ 02006190 001081e0
    bic      r0, r0, #0x1f            @ 02006194 1f00c0e3

@ ======================================================================
@ cache_mpu_02006198  [arm]  addr=0x02006198 size=0x14  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Calls: cache_mpu_02006198
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006198:
    .arm
    mcr      p15, #0, r0, c7, c5, #1  @ 02006198 350f07ee | CP15 system control (cache/MPU/TCM)
    add      r0, r0, #0x20            @ 0200619C 200080e2
    cmp      r0, r1                   @ 020061A0 010050e1
    blt      cache_mpu_02006198       @ 020061A4 fbffffba
    bx       lr                       @ 020061A8 1eff2fe1

@ ======================================================================
@ irq_020061AC  [arm]  addr=0x020061AC size=0x20  category=irq
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
irq_020061AC:
    .arm
    mov      ip, #0x4000000           @ 020061AC 01c3a0e3 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r1, [ip, #0x208]         @ 020061B0 08129ce5 | HW: IME/IE/IF interrupt regs
    str      ip, [ip, #0x208]         @ 020061B4 08c28ce5 | HW: IME/IE/IF interrupt regs
loc_020061B8:
    ldrh     r0, [ip, #6]             @ 020061B8 b600dce1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    cmp      r0, #0                   @ 020061BC 000050e3
    bne      loc_020061B8             @ 020061C0 fcffff1a
    str      r1, [ip, #0x208]         @ 020061C4 08128ce5 | HW: IME/IE/IF interrupt regs
    bx       lr                       @ 020061C8 1eff2fe1

@ ======================================================================
@ thunk_020061CC  [arm]  addr=0x020061CC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020061CC:
    .arm
    ldr      ip, [pc]                 @ 020061CC 00c09fe5 | func pointer
    bx       ip                       @ 020061D0 1cff2fe1
    .word    0x020061D8          @ 020061D4 | func pointer -> sub_020061D8

@ ======================================================================
@ sub_020061D8  [arm]  addr=0x020061D8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02009CE0, sub_02006220, memctrl_02004BAC, sub_0200633C, sub_0200489C, sub_02004B0C, sub_02006754, vram_02008CB4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020061D8:
    .arm
    push     {r3, lr}                 @ 020061D8 08402de9
    bl       thunk_02009CE0           @ 020061DC bf0e00eb
    bl       sub_02006220             @ 020061E0 0e0000eb
    bl       memctrl_02004BAC         @ 020061E4 70faffeb
    bl       sub_0200633C             @ 020061E8 530000eb
    bl       sub_0200489C             @ 020061EC aaf9ffeb
    bl       sub_02004B0C             @ 020061F0 45faffeb
    bl       sub_02006754             @ 020061F4 560100eb
    bl       vram_02008CB4            @ 020061F8 ad0a00eb
    bl       irq_02006EE4             @ 020061FC 380300eb
    bl       sub_02007520             @ 02006200 c60400eb
    bl       sub_02005270             @ 02006204 19fcffeb
    bl       sub_020073C8             @ 02006208 6e0400eb
    bl       sub_0201934C             @ 0200620C 4e4c00eb
    bl       sub_0200FAC8             @ 02006210 2c2600eb
    bl       timing_0200E020          @ 02006214 811f00eb
    bl       irq_020061AC             @ 02006218 e3ffffeb
    pop      {r3, pc}                 @ 0200621C 0880bde8

@ ======================================================================
@ sub_02006220  [arm]  addr=0x02006220 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020063AC, sub_02006530, sub_0200648C, sub_02006544
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006220:
    .arm
    push     {r3, r4, r5, lr}         @ 02006220 38402de9
    ldr      r1, [pc, #0x10c]         @ 02006224 0c119fe5 | ptr 0x0215C438
    ldr      r0, [r1]                 @ 02006228 000091e5
    cmp      r0, #0                   @ 0200622C 000050e3
    popne    {r3, r4, r5, pc}         @ 02006230 3880bd18
    mov      r5, #0                   @ 02006234 0050a0e3
    mov      r2, #1                   @ 02006238 0120a0e3
    mov      r0, r5                   @ 0200623C 0500a0e1
    str      r2, [r1]                 @ 02006240 002081e5
    bl       sub_020063AC             @ 02006244 580000eb
    mov      r1, r0                   @ 02006248 0010a0e1
    mov      r0, r5                   @ 0200624C 0500a0e1
    bl       sub_02006530             @ 02006250 b60000eb
    mov      r0, r5                   @ 02006254 0500a0e1
    bl       sub_0200648C             @ 02006258 8b0000eb
    mov      r1, r0                   @ 0200625C 0010a0e1
    mov      r0, r5                   @ 02006260 0500a0e1
    bl       sub_02006544             @ 02006264 b60000eb
    mov      r4, #2                   @ 02006268 0240a0e3
    mov      r0, r4                   @ 0200626C 0400a0e1
    mov      r1, r5                   @ 02006270 0510a0e1
    bl       sub_02006544             @ 02006274 b20000eb
    mov      r0, r4                   @ 02006278 0400a0e1
    mov      r1, r5                   @ 0200627C 0510a0e1
    bl       sub_02006530             @ 02006280 aa0000eb
    mov      r4, #3                   @ 02006284 0340a0e3
    mov      r0, r4                   @ 02006288 0400a0e1
    bl       sub_020063AC             @ 0200628C 460000eb
    mov      r1, r0                   @ 02006290 0010a0e1
    mov      r0, r4                   @ 02006294 0400a0e1
    bl       sub_02006530             @ 02006298 a40000eb
    mov      r0, r4                   @ 0200629C 0400a0e1
    bl       sub_0200648C             @ 020062A0 790000eb
    mov      r1, r0                   @ 020062A4 0010a0e1
    mov      r0, r4                   @ 020062A8 0400a0e1
    bl       sub_02006544             @ 020062AC a40000eb
    mov      r4, #4                   @ 020062B0 0440a0e3
    mov      r0, r4                   @ 020062B4 0400a0e1
    bl       sub_020063AC             @ 020062B8 3b0000eb
    mov      r1, r0                   @ 020062BC 0010a0e1
    mov      r0, r4                   @ 020062C0 0400a0e1
    bl       sub_02006530             @ 020062C4 990000eb
    mov      r0, r4                   @ 020062C8 0400a0e1
    bl       sub_0200648C             @ 020062CC 6e0000eb
    mov      r1, r0                   @ 020062D0 0010a0e1
    mov      r0, r4                   @ 020062D4 0400a0e1
    bl       sub_02006544             @ 020062D8 990000eb
    mov      r4, #5                   @ 020062DC 0540a0e3
    mov      r0, r4                   @ 020062E0 0400a0e1
    bl       sub_020063AC             @ 020062E4 300000eb
    mov      r1, r0                   @ 020062E8 0010a0e1
    mov      r0, r4                   @ 020062EC 0400a0e1
    bl       sub_02006530             @ 020062F0 8e0000eb
    mov      r0, r4                   @ 020062F4 0400a0e1
    bl       sub_0200648C             @ 020062F8 630000eb
    mov      r1, r0                   @ 020062FC 0010a0e1
    mov      r0, r4                   @ 02006300 0400a0e1
    bl       sub_02006544             @ 02006304 8e0000eb
    mov      r4, #6                   @ 02006308 0640a0e3
    mov      r0, r4                   @ 0200630C 0400a0e1
    bl       sub_020063AC             @ 02006310 250000eb
    mov      r1, r0                   @ 02006314 0010a0e1
    mov      r0, r4                   @ 02006318 0400a0e1
    bl       sub_02006530             @ 0200631C 830000eb
    mov      r0, r4                   @ 02006320 0400a0e1
    bl       sub_0200648C             @ 02006324 580000eb
    mov      r1, r0                   @ 02006328 0010a0e1
    mov      r0, r4                   @ 0200632C 0400a0e1
    bl       sub_02006544             @ 02006330 830000eb
    pop      {r3, r4, r5, pc}         @ 02006334 3880bde8
    .word    0x0215C438          @ 02006338

@ ======================================================================
@ sub_0200633C  [arm]  addr=0x0200633C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005B94, sub_020063AC, sub_02006530, sub_0200648C, sub_02006544, sub_0200672C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200633C:
    .arm
    push     {r4, lr}                 @ 0200633C 10402de9
    bl       sub_02005B94             @ 02006340 13feffeb
    mov      r4, #2                   @ 02006344 0240a0e3
    mov      r0, r4                   @ 02006348 0400a0e1
    bl       sub_020063AC             @ 0200634C 160000eb
    mov      r1, r0                   @ 02006350 0010a0e1
    mov      r0, r4                   @ 02006354 0400a0e1
    bl       sub_02006530             @ 02006358 740000eb
    mov      r0, r4                   @ 0200635C 0400a0e1
    bl       sub_0200648C             @ 02006360 490000eb
    mov      r1, r0                   @ 02006364 0010a0e1
    mov      r0, r4                   @ 02006368 0400a0e1
    bl       sub_02006544             @ 0200636C 740000eb
    mov      r0, #1                   @ 02006370 0100a0e3
    mov      r1, #0x2000000           @ 02006374 0214a0e3
    mov      r2, #0x2a                @ 02006378 2a20a0e3
    bl       sub_0200672C             @ 0200637C ea0000eb
    pop      {r4, pc}                 @ 02006380 1080bde8

@ ======================================================================
@ sub_02006384  [arm]  addr=0x02006384 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02006384:
    .arm
    lsl      r0, r0, #2               @ 02006384 0001a0e1
    add      r0, r0, #0x2f00000       @ 02006388 2f0680e2
    add      r0, r0, #0xff000         @ 0200638C ff0a80e2
    ldr      r0, [r0, #0xdc4]         @ 02006390 c40d90e5
    bx       lr                       @ 02006394 1eff2fe1

@ ======================================================================
@ sub_02006398  [arm]  addr=0x02006398 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02006398:
    .arm
    lsl      r0, r0, #2               @ 02006398 0001a0e1
    add      r0, r0, #0x2f00000       @ 0200639C 2f0680e2
    add      r0, r0, #0xff000         @ 020063A0 ff0a80e2
    ldr      r0, [r0, #0xda0]         @ 020063A4 a00d90e5
    bx       lr                       @ 020063A8 1eff2fe1

@ ======================================================================
@ sub_020063AC  [arm]  addr=0x020063AC size=0x9A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020063AC:
    .arm
    push     {r3, lr}                 @ 020063AC 08402de9
    cmp      r0, #6                   @ 020063B0 060050e3
    addls    pc, pc, r0, lsl #2       @ 020063B4 00f18f90
    b        loc_02006464             @ 020063B8 290000ea
    .word    0xEA000005          @ 020063BC
    .word    0xEA000027          @ 020063C0
    .word    0xEA000005          @ 020063C4
    .word    0xEA00000F          @ 020063C8
    .word    0xEA000010          @ 020063CC
    .word    0xEA00001F          @ 020063D0
    .word    0xEA000020          @ 020063D4
    .word    0xE59F008C          @ 020063D8
    .word    0xE8BD8008          @ 020063DC
    .word    0xE59F0088          @ 020063E0
    .word    0xE5900004          @ 020063E4
    .word    0xE3500000          @ 020063E8
    .word    0x03A00000          @ 020063EC
    .word    0x08BD8008          @ 020063F0
    .word    0xEBFFFDE6          @ 020063F4
    .word    0xE200000F          @ 020063F8
    .word    0xE3500001          @ 020063FC
    .word    0x03A00000          @ 02006400
    .word    0x13A00627          @ 02006404
    .word    0xE8BD8008          @ 02006408
    .word    0xE3A00402          @ 0200640C
    .word    0xE8BD8008          @ 02006410
    .word    0xE59F0058          @ 02006414
    .word    0xE59F1058          @ 02006418
    .word    0xE59F2058          @ 0200641C
    .word    0xE2803DFE          @ 02006420
    .word    0xE3510000          @ 02006424
    .word    0xE0432002          @ 02006428
    .word    0x1A000003          @ 0200642C
    .word    0xE59F1048          @ 02006430
    .word    0xE1500001          @ 02006434
    .word    0x31A00001          @ 02006438
    .word    0xE8BD8008          @ 0200643C
    .word    0xE3510000          @ 02006440
    .hword   0x0034              @ 02006444

@ ======================================================================
@ sub_02006446  [thumb]  addr=0x02006446 size=0x46  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02006446:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 02006446 9fb5
    movs     r1, r0                   @ 02006448 0100
    add      sp, #0x100               @ 0200644A 40b0
    movs     r1, r0                   @ 0200644C 0100
    adr      r0, #0x108               @ 0200644E 42a0
    strh     r0, [r1]                 @ 02006450 0880
    pop.w    {r3, r5}                 @ 02006452 bde82800
    b        loc_02005F98             @ 02006456 9fe5
    .word    0xE8BD8008          @ 02006458
    .word    0xE59F0024          @ 0200645C
    .word    0xE8BD8008          @ 02006460
    .arm
loc_02006464:
    mov      r0, #0                   @ 02006464 0000a0e3
    pop      {r3, pc}                 @ 02006468 0880bde8
    .word    0x023E0000          @ 0200646C
    .word    0x0215C438          @ 02006470
    .word    0x027E0000          @ 02006474
    .word    0x00000000          @ 02006478
    .word    0x00000800          @ 0200647C
    .word    0x027E0080          @ 02006480
    .word    0x02FFF680          @ 02006484
    .word    0x037F8000          @ 02006488

@ ======================================================================
@ sub_0200648C  [arm]  addr=0x0200648C size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0200648C:
    .arm
    push     {r3, lr}                 @ 0200648C 08402de9
    cmp      r0, #6                   @ 02006490 060050e3
    addls    pc, pc, r0, lsl #2       @ 02006494 00f18f90
    b        loc_0200650C             @ 02006498 1b0000ea
    .word    0xEA000005          @ 0200649C
    .word    0xEA000019          @ 020064A0
    .word    0xEA000005          @ 020064A4
    .word    0xEA00000F          @ 020064A8
    .word    0xEA000010          @ 020064AC
    .word    0xEA000011          @ 020064B0
    .word    0xEA000012          @ 020064B4
    .word    0xE59F0054          @ 020064B8
    .word    0xE8BD8008          @ 020064BC
    .word    0xE59F0050          @ 020064C0
    .word    0xE5900004          @ 020064C4
    .word    0xE3500000          @ 020064C8
    .word    0x03A00000          @ 020064CC
    .word    0x08BD8008          @ 020064D0
    .word    0xEBFFFDAE          @ 020064D4
    .word    0xE200000F          @ 020064D8
    .word    0xE3500001          @ 020064DC
    .word    0x03A00000          @ 020064E0
    .word    0x159F0030          @ 020064E4
    .word    0xE8BD8008          @ 020064E8
    .word    0xE59F002C          @ 020064EC
    .word    0xE8BD8008          @ 020064F0
    .word    0xE59F0028          @ 020064F4
    .word    0xE8BD8008          @ 020064F8
    .word    0xE59F0024          @ 020064FC
    .word    0xE8BD8008          @ 02006500
    .word    0xE59F0020          @ 02006504
    .word    0xE8BD8008          @ 02006508
loc_0200650C:
    mov      r0, #0                   @ 0200650C 0000a0e3
    pop      {r3, pc}                 @ 02006510 0880bde8
    .word    0x02278380          @ 02006514
    .word    0x0215C438          @ 02006518
    .word    0x023E0000          @ 0200651C
    .word    0x01FF8540          @ 02006520
    .word    0x027E0080          @ 02006524
    .word    0x02FFF000          @ 02006528
    .word    0x037F8000          @ 0200652C

@ ======================================================================
@ sub_02006530  [arm]  addr=0x02006530 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02006530:
    .arm
    lsl      r0, r0, #2               @ 02006530 0001a0e1
    add      r0, r0, #0x2f00000       @ 02006534 2f0680e2
    add      r0, r0, #0xff000         @ 02006538 ff0a80e2
    str      r1, [r0, #0xdc4]         @ 0200653C c41d80e5
    bx       lr                       @ 02006540 1eff2fe1

@ ======================================================================
@ sub_02006544  [arm]  addr=0x02006544 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02006544:
    .arm
    lsl      r0, r0, #2               @ 02006544 0001a0e1
    add      r0, r0, #0x2f00000       @ 02006548 2f0680e2
    add      r0, r0, #0xff000         @ 0200654C ff0a80e2
    str      r1, [r0, #0xda0]         @ 02006550 a01d80e5
    bx       lr                       @ 02006554 1eff2fe1

@ ======================================================================
@ sub_02006558  [arm]  addr=0x02006558 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02006398, sub_02006384, sub_02006544
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006558:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02006558 f8402de9
    mov      r7, r0                   @ 0200655C 0070a0e1
    mov      r6, r1                   @ 02006560 0160a0e1
    mov      r5, r2                   @ 02006564 0250a0e1
    bl       sub_02006398             @ 02006568 8affffeb
    cmp      r0, #0                   @ 0200656C 000050e3
    moveq    r0, #0                   @ 02006570 0000a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02006574 f880bd08
    add      r0, r0, r5               @ 02006578 050080e0
    sub      r1, r5, #1               @ 0200657C 011045e2
    mvn      r2, r1                   @ 02006580 0120e0e1
    sub      r0, r0, #1               @ 02006584 010040e2
    and      r4, r2, r0               @ 02006588 004002e0
    add      r0, r4, r6               @ 0200658C 060084e0
    add      r0, r0, r5               @ 02006590 050080e0
    sub      r1, r0, #1               @ 02006594 011040e2
    mov      r0, r7                   @ 02006598 0700a0e1
    and      r5, r2, r1               @ 0200659C 015002e0
    bl       sub_02006384             @ 020065A0 77ffffeb
    cmp      r5, r0                   @ 020065A4 000055e1
    movhi    r0, #0                   @ 020065A8 0000a083
    pophi    {r3, r4, r5, r6, r7, pc} @ 020065AC f880bd88
    mov      r0, r7                   @ 020065B0 0700a0e1
    mov      r1, r5                   @ 020065B4 0510a0e1
    bl       sub_02006544             @ 020065B8 e1ffffeb
    mov      r0, r4                   @ 020065BC 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020065C0 f880bde8

@ ======================================================================
@ sub_020065C4  [arm]  addr=0x020065C4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020065DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020065C4:
    .arm
    cmp      r0, #0x5000000           @ 020065C4 050450e3
    blo      thunk_020065DC           @ 020065C8 0300003a
    ldr      r1, [pc, #0x10]          @ 020065CC 10109fe5
    cmp      r0, r1                   @ 020065D0 010050e1
    movlo    r0, #1                   @ 020065D4 0100a033
    bxlo     lr                       @ 020065D8 1eff2f31

@ ======================================================================
@ thunk_020065DC  [arm]  addr=0x020065DC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020065DC:
    .arm
    mov      r0, #0                   @ 020065DC 0000a0e3
    bx       lr                       @ 020065E0 1eff2fe1
    .word    0x07000800          @ 020065E4

@ ======================================================================
@ cache_mpu_020065E8  [arm]  addr=0x020065E8 size=0x14  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020065E8:
    .arm
    mrc      p15, #0, r0, c9, c1, #0  @ 020065E8 110f19ee | CP15 system control (cache/MPU/TCM)
    ldr      r1, [pc, #4]             @ 020065EC 04109fe5
    and      r0, r0, r1               @ 020065F0 010000e0
    bx       lr                       @ 020065F4 1eff2fe1
    .word    0xFFFFF000          @ 020065F8

@ ======================================================================
@ cache_mpu_020065FC  [arm]  addr=0x020065FC size=0x20  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020065FC:
    .arm
    mrc      p15, #0, r0, c1, c0, #0  @ 020065FC 100f11ee | CP15 system control (cache/MPU/TCM)
    orr      r0, r0, #1               @ 02006600 010080e3
    mcr      p15, #0, r0, c1, c0, #0  @ 02006604 100f01ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006608 1eff2fe1
    .word    0xEE110F10          @ 0200660C
    .word    0xE3C00001          @ 02006610
    .word    0xEE010F10          @ 02006614
    .word    0xE12FFF1E          @ 02006618

@ ======================================================================
@ cache_mpu_0200661C  [arm]  addr=0x0200661C size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200661C:
    .arm
    mrc      p15, #0, r1, c2, c0, #1  @ 0200661C 301f12ee | CP15 system control (cache/MPU/TCM)
    orr      r1, r1, r0               @ 02006620 001081e1
    mcr      p15, #0, r1, c2, c0, #1  @ 02006624 301f02ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006628 1eff2fe1

@ ======================================================================
@ cache_mpu_0200662C  [arm]  addr=0x0200662C size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200662C:
    .arm
    mrc      p15, #0, r1, c2, c0, #1  @ 0200662C 301f12ee | CP15 system control (cache/MPU/TCM)
    bic      r1, r1, r0               @ 02006630 0010c1e1
    mcr      p15, #0, r1, c2, c0, #1  @ 02006634 301f02ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006638 1eff2fe1

@ ======================================================================
@ cache_mpu_0200663C  [arm]  addr=0x0200663C size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200663C:
    .arm
    mrc      p15, #0, r1, c2, c0, #0  @ 0200663C 101f12ee | CP15 system control (cache/MPU/TCM)
    orr      r1, r1, r0               @ 02006640 001081e1
    mcr      p15, #0, r1, c2, c0, #0  @ 02006644 101f02ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006648 1eff2fe1

@ ======================================================================
@ cache_mpu_0200664C  [arm]  addr=0x0200664C size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200664C:
    .arm
    mrc      p15, #0, r1, c2, c0, #0  @ 0200664C 101f12ee | CP15 system control (cache/MPU/TCM)
    bic      r1, r1, r0               @ 02006650 0010c1e1
    mcr      p15, #0, r1, c2, c0, #0  @ 02006654 101f02ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 02006658 1eff2fe1

@ ======================================================================
@ cache_mpu_0200665C  [arm]  addr=0x0200665C size=0x14  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0200665C:
    .arm
    mrc      p15, #0, r2, c5, c0, #2  @ 0200665C 502f15ee | CP15 system control (cache/MPU/TCM)
    bic      r2, r2, r0               @ 02006660 0020c2e1
    orr      r2, r2, r1               @ 02006664 012082e1
    mcr      p15, #0, r2, c5, c0, #2  @ 02006668 502f05ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 0200666C 1eff2fe1

@ ======================================================================
@ cache_mpu_02006670  [arm]  addr=0x02006670 size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006670:
    .arm
    mrc      p15, #0, r1, c3, c0, #0  @ 02006670 101f13ee | CP15 system control (cache/MPU/TCM)
    orr      r1, r1, r0               @ 02006674 001081e1
    mcr      p15, #0, r1, c3, c0, #0  @ 02006678 101f03ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 0200667C 1eff2fe1

@ ======================================================================
@ cache_mpu_02006680  [arm]  addr=0x02006680 size=0x10  category=cache_mpu
@   - Uses CP15 (cache/MPU/TCM control)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006680:
    .arm
    mrc      p15, #0, r1, c3, c0, #0  @ 02006680 101f13ee | CP15 system control (cache/MPU/TCM)
    bic      r1, r1, r0               @ 02006684 0010c1e1
    mcr      p15, #0, r1, c3, c0, #0  @ 02006688 101f03ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 0200668C 1eff2fe1

@ ======================================================================
@ sub_02006690  [arm]  addr=0x02006690 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006690:
    .arm
    push     {r3, lr}                 @ 02006690 08402de9
    ldr      r2, [pc, #0xc]           @ 02006694 0c209fe5 | ptr 0x02146100
    ldr      r2, [r2, r0, lsl #2]     @ 02006698 002192e7
    mov      r0, r1                   @ 0200669C 0100a0e1
    blx      r2                       @ 020066A0 32ff2fe1
    pop      {r3, pc}                 @ 020066A4 0880bde8
    .word    0x02146100          @ 020066A8
    .word    0xEE060F10          @ 020066AC
    .word    0xE12FFF1E          @ 020066B0
    .word    0xEE060F11          @ 020066B4
    .word    0xE12FFF1E          @ 020066B8
    .word    0xEE060F12          @ 020066BC
    .word    0xE12FFF1E          @ 020066C0
    .word    0xEE060F13          @ 020066C4
    .word    0xE12FFF1E          @ 020066C8
    .word    0xEE060F14          @ 020066CC
    .word    0xE12FFF1E          @ 020066D0
    .word    0xEE060F15          @ 020066D4
    .word    0xE12FFF1E          @ 020066D8
    .word    0xEE060F16          @ 020066DC
    .word    0xE12FFF1E          @ 020066E0
    .word    0xEE060F17          @ 020066E4
    .word    0xE12FFF1E          @ 020066E8
    .word    0xEE160F10          @ 020066EC
    .word    0xE12FFF1E          @ 020066F0
    .word    0xEE160F11          @ 020066F4
    .word    0xE12FFF1E          @ 020066F8
    .word    0xEE160F12          @ 020066FC
    .word    0xE12FFF1E          @ 02006700
    .word    0xEE160F13          @ 02006704
    .word    0xE12FFF1E          @ 02006708
    .word    0xEE160F14          @ 0200670C
    .word    0xE12FFF1E          @ 02006710
    .word    0xEE160F15          @ 02006714
    .word    0xE12FFF1E          @ 02006718
    .word    0xEE160F16          @ 0200671C
    .word    0xE12FFF1E          @ 02006720
    .word    0xEE160F17          @ 02006724
    .word    0xE12FFF1E          @ 02006728

@ ======================================================================
@ sub_0200672C  [arm]  addr=0x0200672C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02006690
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200672C:
    .arm
    push     {r3, lr}                 @ 0200672C 08402de9
    sub      r3, r2, #0x16            @ 02006730 163042e2
    mov      ip, #0x1000              @ 02006734 01caa0e3
    rsb      ip, ip, #0               @ 02006738 00c06ce2
    lsr      r3, r3, #1               @ 0200673C a330a0e1
    and      r1, r1, ip, lsl r3       @ 02006740 1c1301e0
    orr      r1, r2, r1               @ 02006744 011082e1
    orr      r1, r1, #1               @ 02006748 011081e3
    bl       sub_02006690             @ 0200674C cfffffeb
    pop      {r3, pc}                 @ 02006750 0880bde8

@ ======================================================================
@ sub_02006754  [arm]  addr=0x02006754 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200676C, sub_02006770
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006754:
    .arm
    ldr      r0, [pc, #0x44]          @ 02006754 44009fe5
    ldr      r1, [r0]                 @ 02006758 001090e5
    cmp      r1, #0x2600000           @ 0200675C 260651e3
    blo      sub_0200676C             @ 02006760 0100003a
    cmp      r1, #0x2800000           @ 02006764 0a0551e3
    blo      sub_02006770             @ 02006768 0000003a

@ ======================================================================
@ sub_0200676C  [arm]  addr=0x0200676C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200676C:
    .arm
    mov      r1, #0                   @ 0200676C 0010a0e3

@ ======================================================================
@ sub_02006770  [arm]  addr=0x02006770 size=0xB0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006770:
    .arm
    ldr      r0, [pc, #0x2c]          @ 02006770 2c009fe5 | ptr 0x0215C440
    cmp      r1, #0                   @ 02006774 000051e3
    str      r1, [r0]                 @ 02006778 001080e5
    ldreq    r1, [pc, #0x1c]          @ 0200677C 1c109f05
    ldreq    r2, [pc, #0x20]          @ 02006780 20209f05 | ptr 0x020067AC
    biceq    r0, r1, #0x800000        @ 02006784 0205c103
    streq    r2, [r1]                 @ 02006788 00208105
    streq    r2, [r0]                 @ 0200678C 00208005
    ldr      r0, [pc, #0xc]           @ 02006790 0c009fe5 | ptr 0x0215C440
    mov      r1, #0                   @ 02006794 0010a0e3
    str      r1, [r0, #8]             @ 02006798 081080e5
    bx       lr                       @ 0200679C 1eff2fe1
    .word    0x02FFFD9C          @ 020067A0
    .word    0x0215C440          @ 020067A4
    .word    0x020067AC          @ 020067A8
    .word    0xE59FC064          @ 020067AC
    .word    0xE59CC000          @ 020067B0
    .word    0xE35C0000          @ 020067B4
    .word    0x11A0E00F          @ 020067B8
    .word    0x112FFF1C          @ 020067BC
    .word    0xE59FC054          @ 020067C0
    .word    0xE92C600F          @ 020067C4
    .word    0xE20D0001          @ 020067C8
    .word    0xE1A0D00C          @ 020067CC
    .word    0xE10F1000          @ 020067D0
    .word    0xE201101F          @ 020067D4
    .word    0xE3310017          @ 020067D8
    .word    0x1A000001          @ 020067DC
    .word    0xEB00000E          @ 020067E0
    .word    0xEA000002          @ 020067E4
    .word    0xE331001B          @ 020067E8
    .word    0x1A000000          @ 020067EC
    .word    0xEB00000A          @ 020067F0
    .word    0xE59FC01C          @ 020067F4
    .word    0xE59CC000          @ 020067F8
    .word    0xE35C0000          @ 020067FC
    .word    0x0AFFFFFE          @ 02006800
    .word    0xE1A00000          @ 02006804
    .word    0xEAFFFFFD          @ 02006808
    .word    0xE8BD500F          @ 0200680C
    .word    0xE1A0D00C          @ 02006810
    .word    0xE12FFF1E          @ 02006814
    .word    0x0215C440          @ 02006818
    .word    0x02000000          @ 0200681C

@ ======================================================================
@ cache_mpu_02006820  [arm]  addr=0x02006820 size=0x14  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02006834, cache_mpu_020068B4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02006820:
    .arm
    push     {r0, lr}                 @ 02006820 01402de9
    bl       cache_mpu_02006834       @ 02006824 020000eb
    bl       cache_mpu_020068B4       @ 02006828 210000eb
    pop      {r0, lr}                 @ 0200682C 0140bde8
    bx       lr                       @ 02006830 1eff2fe1

@ ======================================================================
@ cache_mpu_02006834  [arm]  addr=0x02006834 size=0x80  category=cache_mpu (inferred)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02006834:
    .arm
    ldr      r1, [pc, #0x74]          @ 02006834 74109fe5 | ptr 0x0215C46C
    str      r0, [r1, #0x6c]          @ 02006838 6c0081e5
    ldr      r0, [ip]                 @ 0200683C 00009ce5
    str      r0, [r1, #4]             @ 02006840 040081e5
    ldr      r0, [ip, #4]             @ 02006844 04009ce5
    str      r0, [r1, #8]             @ 02006848 080081e5
    ldr      r0, [ip, #8]             @ 0200684C 08009ce5
    str      r0, [r1, #0xc]           @ 02006850 0c0081e5
    ldr      r0, [ip, #0xc]           @ 02006854 0c009ce5
    str      r0, [r1, #0x10]          @ 02006858 100081e5
    ldr      r2, [ip, #0x10]          @ 0200685C 10209ce5
    bic      r2, r2, #1               @ 02006860 0120c2e3
    add      r0, r1, #0x14            @ 02006864 140081e2
    stm      r0, {r4, r5, r6, r7, r8, sb, sl, fp} @ 02006868 f00f80e8
    ldr      r0, [r2]                 @ 0200686C 000092e5
    str      r0, [r1, #0x64]          @ 02006870 640081e5
    ldr      r3, [r2, #4]             @ 02006874 043092e5
    str      r3, [r1]                 @ 02006878 003081e5
    ldr      r0, [r2, #8]             @ 0200687C 080092e5
    str      r0, [r1, #0x34]          @ 02006880 340081e5
    ldr      r0, [r2, #0xc]           @ 02006884 0c0092e5
    str      r0, [r1, #0x40]          @ 02006888 400081e5
    mrs      r0, apsr                 @ 0200688C 00000fe1
    orr      r3, r3, #0x80            @ 02006890 803083e3
    bic      r3, r3, #0x20            @ 02006894 2030c3e3
    msr      cpsr_fsxc, r3            @ 02006898 03f02fe1
    str      sp, [r1, #0x38]          @ 0200689C 38d081e5
    str      lr, [r1, #0x3c]          @ 020068A0 3ce081e5
    mrs      r2, spsr                 @ 020068A4 00204fe1
    msr      cpsr_fsxc, r0            @ 020068A8 00f02fe1
    bx       lr                       @ 020068AC 1eff2fe1
    .word    0x0215C46C          @ 020068B0

@ ======================================================================
@ cache_mpu_020068B4  [arm]  addr=0x020068B4 size=0x7C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020065FC
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020068B4:
    .arm
    push     {r3, lr}                 @ 020068B4 08402de9
    ldr      r0, [pc, #0x58]          @ 020068B8 58009fe5 | ptr 0x0215C440
    ldr      r0, [r0, #8]             @ 020068BC 080090e5
    cmp      r0, #0                   @ 020068C0 000050e3
    popeq    {r3, pc}                 @ 020068C4 0880bd08
    mrs      r2, apsr                 @ 020068C8 00200fe1
    mov      r0, sp                   @ 020068CC 0d00a0e1
    ldr      r1, [pc, #0x44]          @ 020068D0 44109fe5
    msr      cpsr_fsxc, r1            @ 020068D4 01f02fe1
    mov      r1, sp                   @ 020068D8 0d10a0e1
    mov      sp, r0                   @ 020068DC 00d0a0e1
    push     {r1, r2}                 @ 020068E0 06002de9
    bl       cache_mpu_020065FC       @ 020068E4 44ffffeb
    ldr      r0, [pc, #0x30]          @ 020068E8 30009fe5 | ptr 0x0215C46C
    ldr      r1, [pc, #0x30]          @ 020068EC 30109fe5 | ptr 0x0215C444
    ldr      r1, [r1]                 @ 020068F0 001091e5
    ldr      ip, [pc, #0x2c]          @ 020068F4 2cc09fe5 | ptr 0x0215C448
    ldr      ip, [ip]                 @ 020068F8 00c09ce5
    ldr      lr, [pc, #0x28]          @ 020068FC 28e09fe5 | ptr 0x02006904
    bx       ip                       @ 02006900 1cff2fe1
    .word    0xEBFFFF40          @ 02006904
    .word    0xE8BD0006          @ 02006908
    .word    0xE1A0D001          @ 0200690C
    .word    0xE12FF002          @ 02006910
    .word    0xE8BD8008          @ 02006914
    .word    0x0215C440          @ 02006918
    .word    0x0000009F          @ 0200691C
    .word    0x0215C46C          @ 02006920
    .word    0x0215C444          @ 02006924
    .word    0x0215C448          @ 02006928
    .word    0x02006904          @ 0200692C

@ ======================================================================
@ sub_02006930  [arm]  addr=0x02006930 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02006930:
    .arm
    ldr      r1, [pc, #0x18]          @ 02006930 18109fe5 | ptr 0x0215C4DC
    mov      r2, #1                   @ 02006934 0120a0e3
    lsl      r0, r2, r0               @ 02006938 1200a0e1
    ldrh     r2, [r1]                 @ 0200693C b020d1e1
    lsl      r0, r0, #0x10            @ 02006940 0008a0e1
    orr      r0, r2, r0, lsr #16      @ 02006944 200882e1
    strh     r0, [r1]                 @ 02006948 b000c1e1
    bx       lr                       @ 0200694C 1eff2fe1
    .word    0x0215C4DC          @ 02006950

@ ======================================================================
@ timer_02006954  [arm]  addr=0x02006954 size=0x70  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: sub_02006930, sub_020048B4, irq_02004A80
@   - Called from 3 known site(s)
@ ======================================================================
timer_02006954:
    .arm
    push     {r4, r5, r6, lr}         @ 02006954 70402de9
    ldr      r4, [pc, #0x58]          @ 02006958 58409fe5 | ptr 0x0215C4E0
    ldrh     r0, [r4]                 @ 0200695C b000d4e1
    cmp      r0, #0                   @ 02006960 000050e3
    popne    {r4, r5, r6, pc}         @ 02006964 7080bd18
    mov      r1, #1                   @ 02006968 0110a0e3
    mov      r6, #0                   @ 0200696C 0060a0e3
    mov      r0, r6                   @ 02006970 0600a0e1
    strh     r1, [r4]                 @ 02006974 b010c4e1
    bl       sub_02006930             @ 02006978 ecffffeb
    str      r6, [r4, #8]             @ 0200697C 086084e5
    mov      r5, #8                   @ 02006980 0850a0e3
    ldr      r3, [pc, #0x30]          @ 02006984 30309fe5 | HW: TIMER0-3
    str      r6, [r4, #0xc]           @ 02006988 0c6084e5
    strh     r6, [r3]                 @ 0200698C b060c3e1 | HW: TIMER0-3
    ldr      r1, [pc, #0x28]          @ 02006990 28109fe5 | func pointer
    mov      r0, r5                   @ 02006994 0500a0e1
    strh     r6, [r3, #-2]            @ 02006998 b26043e1 | HW: TIMER0-3
    mov      r2, #0xc1                @ 0200699C c120a0e3
    strh     r2, [r3]                 @ 020069A0 b020c3e1 | HW: TIMER0-3
    bl       sub_020048B4             @ 020069A4 c2f7ffeb
    mov      r0, r5                   @ 020069A8 0500a0e1
    bl       irq_02004A80             @ 020069AC 33f8ffeb
    str      r6, [r4, #4]             @ 020069B0 046084e5
    pop      {r4, r5, r6, pc}         @ 020069B4 7080bde8
    .word    0x0215C4E0          @ 020069B8
    .word    0x04000102          @ 020069BC | HW: TIMER0-3
    .word    0x020069D4          @ 020069C0 | func pointer -> timer_020069D4

@ ======================================================================
@ thunk_020069C4  [arm]  addr=0x020069C4 size=0x10  category=timer (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020069C4:
    .arm
    ldr      r0, [pc, #4]             @ 020069C4 04009fe5 | ptr 0x0215C4E0
    ldrh     r0, [r0]                 @ 020069C8 b000d0e1
    bx       lr                       @ 020069CC 1eff2fe1
    .word    0x0215C4E0          @ 020069D0

@ ======================================================================
@ timer_020069D4  [arm]  addr=0x020069D4 size=0x68  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: irq_02004A10
@   - Called from 0 known site(s)
@ ======================================================================
timer_020069D4:
    .arm
    push     {r3, lr}                 @ 020069D4 08402de9
    ldr      r0, [pc, #0x50]          @ 020069D8 50009fe5 | ptr 0x0215C4E0
    mov      r3, #0                   @ 020069DC 0030a0e3
    ldr      r2, [r0, #8]             @ 020069E0 082090e5
    ldr      ip, [r0, #0xc]           @ 020069E4 0cc090e5
    adds     r2, r2, #1               @ 020069E8 012092e2
    str      r2, [r0, #8]             @ 020069EC 082080e5
    adc      r1, ip, #0               @ 020069F0 0010ace2
    str      r1, [r0, #0xc]           @ 020069F4 0c1080e5
    ldr      r1, [r0, #4]             @ 020069F8 041090e5
    cmp      r1, #0                   @ 020069FC 000051e3
    beq      loc_02006A1C             @ 02006A00 0500000a
    ldr      r2, [pc, #0x28]          @ 02006A04 28209fe5 | HW: TIMER0-3
    mov      r1, #0xc1                @ 02006A08 c110a0e3
    strh     r3, [r2]                 @ 02006A0C b030c2e1 | HW: TIMER0-3
    strh     r3, [r2, #-2]            @ 02006A10 b23042e1 | HW: TIMER0-3
    strh     r1, [r2]                 @ 02006A14 b010c2e1 | HW: TIMER0-3
    str      r3, [r0, #4]             @ 02006A18 043080e5
loc_02006A1C:
    mov      r0, #0                   @ 02006A1C 0000a0e3
    ldr      r1, [pc, #0x10]          @ 02006A20 10109fe5 | func pointer
    mov      r2, r0                   @ 02006A24 0020a0e1
    bl       irq_02004A10             @ 02006A28 f8f7ffeb
    pop      {r3, pc}                 @ 02006A2C 0880bde8
    .word    0x0215C4E0          @ 02006A30
    .word    0x04000102          @ 02006A34 | HW: TIMER0-3
    .word    0x020069D4          @ 02006A38 | func pointer -> timer_020069D4

@ ======================================================================
@ os_get_tick  [arm]  addr=0x02006A3C size=0xA0  category=timer
@   - Accesses hardware: IME/IE/IF interrupt regs; TIMER0-3
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 83 known site(s)
@ ======================================================================
os_get_tick:
    .arm
    push     {r3, r4, lr}             @ 02006A3C 18402de9
    sub      sp, sp, #0xc             @ 02006A40 0cd04de2
    bl       os_disable_irq           @ 02006A44 2a0200eb
    ldr      r4, [pc, #0x80]          @ 02006A48 80409fe5 | HW: TIMER0-3
    ldr      r2, [pc, #0x80]          @ 02006A4C 80209fe5
    ldrh     ip, [r4]                 @ 02006A50 b0c0d4e1 | HW: TIMER0-3
    ldr      r3, [pc, #0x7c]          @ 02006A54 7c309fe5 | ptr 0x0215C4E0
    sub      r1, r2, #0x10000         @ 02006A58 011842e2
    strh     ip, [sp]                 @ 02006A5C b0c0cde1
    ldr      ip, [r3, #8]             @ 02006A60 08c093e5
    ldr      lr, [r3, #0xc]           @ 02006A64 0ce093e5
    and      ip, ip, r1               @ 02006A68 01c00ce0
    and      lr, lr, r2               @ 02006A6C 02e00ee0
    str      ip, [sp, #4]             @ 02006A70 04c08de5
    str      lr, [sp, #8]             @ 02006A74 08e08de5
    ldr      r1, [r4, #0x114]         @ 02006A78 141194e5 | HW: IME/IE/IF interrupt regs
    tst      r1, #8                   @ 02006A7C 080011e3
    beq      loc_02006AA8             @ 02006A80 0800000a
    ldrh     r1, [sp]                 @ 02006A84 b010dde1
    tst      r1, #0x8000              @ 02006A88 020911e3
    bne      loc_02006AA8             @ 02006A8C 0500001a
    ldr      r2, [sp, #4]             @ 02006A90 04209de5
    ldr      r3, [sp, #8]             @ 02006A94 08309de5
    adds     r2, r2, #1               @ 02006A98 012092e2
    adc      r3, r3, #0               @ 02006A9C 0030a3e2
    str      r2, [sp, #4]             @ 02006AA0 04208de5
    str      r3, [sp, #8]             @ 02006AA4 08308de5
loc_02006AA8:
    bl       os_restore_irq           @ 02006AA8 160200eb
    ldr      r2, [sp, #4]             @ 02006AAC 04209de5
    ldr      r3, [sp, #8]             @ 02006AB0 08309de5
    ldrh     r0, [sp]                 @ 02006AB4 b000dde1
    lsl      r1, r3, #0x10            @ 02006AB8 0318a0e1
    orr      r1, r1, r2, lsr #16      @ 02006ABC 221881e1
    orr      r1, r1, r0, asr #31      @ 02006AC0 c01f81e1
    orr      r0, r0, r2, lsl #16      @ 02006AC4 020880e1
    add      sp, sp, #0xc             @ 02006AC8 0cd08de2
    pop      {r3, r4, pc}             @ 02006ACC 1880bde8
    .word    0x04000100          @ 02006AD0 | HW: TIMER0-3
    .word    0x0000FFFF          @ 02006AD4
    .word    0x0215C4E0          @ 02006AD8

@ ======================================================================
@ thunk_02006ADC  [arm]  addr=0x02006ADC size=0x10  category=timer
@   - Thunk/veneer: forwards control to another routine
@   - Accesses hardware: TIMER0-3
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02006ADC:
    .arm
    ldr      r0, [pc, #4]             @ 02006ADC 04009fe5 | HW: TIMER0-3
    ldrh     r0, [r0]                 @ 02006AE0 b000d0e1
    bx       lr                       @ 02006AE4 1eff2fe1
    .word    0x04000100          @ 02006AE8 | HW: TIMER0-3

@ ======================================================================
@ timer_02006AEC  [arm]  addr=0x02006AEC size=0x5C  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: os_get_tick, irq_02004A10, timer_02006B48
@   - Called from 3 known site(s)
@ ======================================================================
timer_02006AEC:
    .arm
    push     {r4, r5, r6, lr}         @ 02006AEC 70402de9
    mov      r5, r0                   @ 02006AF0 0050a0e1
    bl       os_get_tick              @ 02006AF4 d0ffffeb
    mov      r4, #0                   @ 02006AF8 0040a0e3
    ldr      r3, [pc, #0x60]          @ 02006AFC 60309fe5 | HW: TIMER0-3
    mov      r2, r4                   @ 02006B00 0420a0e1
    strh     r4, [r3]                 @ 02006B04 b040c3e1 | HW: TIMER0-3
    ldr      ip, [r5, #0xc]           @ 02006B08 0cc095e5
    ldr      lr, [r5, #0x10]          @ 02006B0C 10e095e5
    subs     r6, ip, r0               @ 02006B10 00605ce0
    sbc      r5, lr, r1               @ 02006B14 0150cee0
    ldr      r1, [pc, #0x48]          @ 02006B18 48109fe5 | func pointer
    mov      r0, #1                   @ 02006B1C 0100a0e3
    bl       irq_02004A10             @ 02006B20 baf7ffeb
    subs     r0, r6, #0               @ 02006B24 000056e2
    sbcs     r0, r5, #0               @ 02006B28 0000d5e2
    ldrlt    r4, [pc, #0x38]          @ 02006B2C 38409fb5
    blt      timer_02006B48           @ 02006B30 040000ba
    subs     r0, r6, #0x10000         @ 02006B34 010856e2
    sbcs     r0, r5, r4               @ 02006B38 0400d5e0
    mvnlt    r0, r6                   @ 02006B3C 0600e0b1
    lsllt    r0, r0, #0x10            @ 02006B40 0008a0b1
    lsrlt    r4, r0, #0x10            @ 02006B44 2048a0b1

@ ======================================================================
@ timer_02006B48  [arm]  addr=0x02006B48 size=0x2C  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: irq_02004A80
@   - Called from 1 known site(s)
@ ======================================================================
timer_02006B48:
    .arm
    ldr      r2, [pc, #0x20]          @ 02006B48 20209fe5 | HW: TIMER0-3
    mov      r1, #0xc1                @ 02006B4C c110a0e3
    strh     r4, [r2]                 @ 02006B50 b040c2e1 | HW: TIMER0-3
    mov      r0, #0x10                @ 02006B54 1000a0e3
    strh     r1, [r2, #2]             @ 02006B58 b210c2e1 | HW: TIMER0-3
    bl       irq_02004A80             @ 02006B5C c7f7ffeb
    pop      {r4, r5, r6, pc}         @ 02006B60 7080bde8
    .word    0x04000106          @ 02006B64 | HW: TIMER0-3
    .word    0x02006DE8          @ 02006B68 | func pointer -> timer_02006DE8
    .word    0x0000FFFE          @ 02006B6C
    .word    0x04000104          @ 02006B70 | HW: TIMER0-3

@ ======================================================================
@ irq_02006B74  [arm]  addr=0x02006B74 size=0x3C  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02006930, irq_02004AB0
@   - Called from 3 known site(s)
@ ======================================================================
irq_02006B74:
    .arm
    push     {r4, lr}                 @ 02006B74 10402de9
    ldr      r4, [pc, #0x2c]          @ 02006B78 2c409fe5 | ptr 0x0215C4F0
    ldrh     r0, [r4]                 @ 02006B7C b000d4e1
    cmp      r0, #0                   @ 02006B80 000050e3
    popne    {r4, pc}                 @ 02006B84 1080bd18
    mov      r0, #1                   @ 02006B88 0100a0e3
    strh     r0, [r4]                 @ 02006B8C b000c4e1
    bl       sub_02006930             @ 02006B90 66ffffeb
    mov      r1, #0                   @ 02006B94 0010a0e3
    str      r1, [r4, #4]             @ 02006B98 041084e5
    mov      r0, #0x10                @ 02006B9C 1000a0e3
    str      r1, [r4, #8]             @ 02006BA0 081084e5
    bl       irq_02004AB0             @ 02006BA4 c1f7ffeb
    pop      {r4, pc}                 @ 02006BA8 1080bde8
    .word    0x0215C4F0          @ 02006BAC

@ ======================================================================
@ thunk_02006BB0  [arm]  addr=0x02006BB0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02006BB0:
    .arm
    ldr      r0, [pc, #4]             @ 02006BB0 04009fe5 | ptr 0x0215C4F0
    ldrh     r0, [r0]                 @ 02006BB4 b000d0e1
    bx       lr                       @ 02006BB8 1eff2fe1
    .word    0x0215C4F0          @ 02006BBC

@ ======================================================================
@ sub_02006BC0  [arm]  addr=0x02006BC0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02006BC0:
    .arm
    mov      r1, #0                   @ 02006BC0 0010a0e3
    str      r1, [r0]                 @ 02006BC4 001080e5
    str      r1, [r0, #8]             @ 02006BC8 081080e5
    bx       lr                       @ 02006BCC 1eff2fe1

@ ======================================================================
@ timer_02006BD0  [arm]  addr=0x02006BD0 size=0x128  category=timer (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: os_get_tick, thunk_02023F00, timer_02006AEC
@   - Called from 2 known site(s)
@ ======================================================================
timer_02006BD0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02006BD0 f8432de9
    mov      r8, r0                   @ 02006BD4 0080a0e1
    ldr      r0, [r8, #0x20]          @ 02006BD8 200098e5
    ldr      r4, [r8, #0x1c]          @ 02006BDC 1c4098e5
    cmp      r0, #0                   @ 02006BE0 000050e3
    mov      r6, r1                   @ 02006BE4 0160a0e1
    mov      r7, r2                   @ 02006BE8 0270a0e1
    cmpeq    r4, #0                   @ 02006BEC 00005403
    mov      sb, #0                   @ 02006BF0 0090a0e3
    beq      loc_02006C48             @ 02006BF4 1300000a
    bl       os_get_tick              @ 02006BF8 8fffffeb
    ldr      r7, [r8, #0x28]          @ 02006BFC 287098e5
    ldr      r6, [r8, #0x24]          @ 02006C00 246098e5
    cmp      r7, r1                   @ 02006C04 010057e1
    cmpeq    r6, r0                   @ 02006C08 00005601
    bhs      loc_02006C48             @ 02006C0C 0d00002a
    ldr      r4, [r8, #0x1c]          @ 02006C10 1c4098e5
    ldr      r5, [r8, #0x20]          @ 02006C14 205098e5
    subs     r0, r0, r6               @ 02006C18 060050e0
    mov      r2, r4                   @ 02006C1C 0420a0e1
    mov      r3, r5                   @ 02006C20 0530a0e1
    sbc      r1, r1, r7               @ 02006C24 0710c1e0
    bl       thunk_02023F00           @ 02006C28 b47400eb
    adds     r2, r0, #1               @ 02006C2C 012090e2
    adc      r0, r1, sb               @ 02006C30 0900a1e0
    umull    r3, r1, r4, r2           @ 02006C34 943281e0
    mla      r1, r4, r0, r1           @ 02006C38 941021e0
    mla      r1, r5, r2, r1           @ 02006C3C 951221e0
    adds     r6, r6, r3               @ 02006C40 036096e0
    adc      r7, r7, r1               @ 02006C44 0170a7e0
loc_02006C48:
    ldr      r0, [pc, #0xa4]          @ 02006C48 a4009fe5 | ptr 0x0215C4F0
    str      r6, [r8, #0xc]           @ 02006C4C 0c6088e5
    str      r7, [r8, #0x10]          @ 02006C50 107088e5
    ldr      r2, [r0, #4]             @ 02006C54 042090e5
    cmp      r2, #0                   @ 02006C58 000052e3
    beq      loc_02006CBC             @ 02006C5C 1600000a
loc_02006C60:
    ldr      r0, [r2, #0xc]           @ 02006C60 0c0092e5
    ldr      r1, [r2, #0x10]          @ 02006C64 101092e5
    subs     r0, r6, r0               @ 02006C68 000056e0
    sbc      r1, r7, r1               @ 02006C6C 0110c7e0
    subs     r0, r0, #0               @ 02006C70 000050e2
    sbcs     r0, r1, #0               @ 02006C74 0000d1e2
    bge      loc_02006CB0             @ 02006C78 0c0000aa
    ldr      r0, [r2, #0x14]          @ 02006C7C 140092e5
    str      r0, [r8, #0x14]          @ 02006C80 140088e5
    str      r8, [r2, #0x14]          @ 02006C84 148082e5
    ldr      r0, [r8, #0x14]          @ 02006C88 140098e5
    str      r2, [r8, #0x18]          @ 02006C8C 182088e5
    cmp      r0, #0                   @ 02006C90 000050e3
    strne    r8, [r0, #0x18]          @ 02006C94 18808015
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02006C98 f883bd18
    ldr      r1, [pc, #0x50]          @ 02006C9C 50109fe5 | ptr 0x0215C4F0
    mov      r0, r8                   @ 02006CA0 0800a0e1
    str      r8, [r1, #4]             @ 02006CA4 048081e5
    bl       timer_02006AEC           @ 02006CA8 8fffffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02006CAC f883bde8
loc_02006CB0:
    ldr      r2, [r2, #0x18]          @ 02006CB0 182092e5
    cmp      r2, #0                   @ 02006CB4 000052e3
    bne      loc_02006C60             @ 02006CB8 e8ffff1a
loc_02006CBC:
    ldr      r1, [pc, #0x30]          @ 02006CBC 30109fe5 | ptr 0x0215C4F0
    mov      r0, #0                   @ 02006CC0 0000a0e3
    str      r0, [r8, #0x18]          @ 02006CC4 180088e5
    ldr      r0, [r1, #8]             @ 02006CC8 080091e5
    str      r8, [r1, #8]             @ 02006CCC 088081e5
    str      r0, [r8, #0x14]          @ 02006CD0 140088e5
    cmp      r0, #0                   @ 02006CD4 000050e3
    strne    r8, [r0, #0x18]          @ 02006CD8 18808015
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02006CDC f883bd18
    str      r8, [r1, #8]             @ 02006CE0 088081e5
    mov      r0, r8                   @ 02006CE4 0800a0e1
    str      r8, [r1, #4]             @ 02006CE8 048081e5
    bl       timer_02006AEC           @ 02006CEC 7effffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02006CF0 f883bde8
    .word    0x0215C4F0          @ 02006CF4

@ ======================================================================
@ timer_02006CF8  [arm]  addr=0x02006CF8 size=0x6C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4, os_disable_irq, os_get_tick, timer_02006BD0, os_restore_irq
@   - Called from 3 known site(s)
@ ======================================================================
timer_02006CF8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02006CF8 f0412de9
    movs     r8, r0                   @ 02006CFC 0080b0e1
    mov      r7, r1                   @ 02006D00 0170a0e1
    mov      r6, r2                   @ 02006D04 0260a0e1
    mov      r5, r3                   @ 02006D08 0350a0e1
    beq      loc_02006D1C             @ 02006D0C 0200000a
    ldr      r0, [r8]                 @ 02006D10 000098e5
    cmp      r0, #0                   @ 02006D14 000050e3
    beq      loc_02006D20             @ 02006D18 0000000a
loc_02006D1C:
    bl       cache_mpu_020076A4       @ 02006D1C 600200eb
loc_02006D20:
    bl       os_disable_irq           @ 02006D20 730100eb
    mov      r2, #0                   @ 02006D24 0020a0e3
    ldr      r1, [sp, #0x18]          @ 02006D28 18109de5
    mov      r4, r0                   @ 02006D2C 0040a0e1
    str      r2, [r8, #0x1c]          @ 02006D30 1c2088e5
    str      r2, [r8, #0x20]          @ 02006D34 202088e5
    str      r5, [r8]                 @ 02006D38 005088e5
    str      r1, [r8, #4]             @ 02006D3C 041088e5
    bl       os_get_tick              @ 02006D40 3dffffeb
    adds     r3, r7, r0               @ 02006D44 003097e0
    adc      r2, r6, r1               @ 02006D48 0120a6e0
    mov      r0, r8                   @ 02006D4C 0800a0e1
    mov      r1, r3                   @ 02006D50 0310a0e1
    bl       timer_02006BD0           @ 02006D54 9dffffeb
    mov      r0, r4                   @ 02006D58 0400a0e1
    bl       os_restore_irq           @ 02006D5C 690100eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02006D60 f081bde8

@ ======================================================================
@ timer_02006D64  [arm]  addr=0x02006D64 size=0x84  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, timer_02006AEC
@   - Called from 5 known site(s)
@ ======================================================================
timer_02006D64:
    .arm
    push     {r3, r4, r5, lr}         @ 02006D64 38402de9
    mov      r5, r0                   @ 02006D68 0050a0e1
    bl       os_disable_irq           @ 02006D6C 600100eb
    ldr      r1, [r5]                 @ 02006D70 001095e5
    mov      r4, r0                   @ 02006D74 0040a0e1
    cmp      r1, #0                   @ 02006D78 000051e3
    bne      loc_02006D88             @ 02006D7C 0100001a
    bl       os_restore_irq           @ 02006D80 600100eb
    pop      {r3, r4, r5, pc}         @ 02006D84 3880bde8
loc_02006D88:
    ldr      r0, [r5, #0x18]          @ 02006D88 180095e5
    cmp      r0, #0                   @ 02006D8C 000050e3
    ldreq    r2, [r5, #0x14]          @ 02006D90 14209505
    ldreq    r1, [pc, #0x48]          @ 02006D94 48109f05 | ptr 0x0215C4F0
    streq    r2, [r1, #8]             @ 02006D98 08208105
    ldrne    r1, [r5, #0x14]          @ 02006D9C 14109515
    strne    r1, [r0, #0x14]          @ 02006DA0 14108015
    ldr      r1, [r5, #0x14]          @ 02006DA4 141095e5
    cmp      r1, #0                   @ 02006DA8 000051e3
    strne    r0, [r1, #0x18]          @ 02006DAC 18008115
    bne      loc_02006DC8             @ 02006DB0 0400001a
    ldr      r1, [pc, #0x28]          @ 02006DB4 28109fe5 | ptr 0x0215C4F0
    cmp      r0, #0                   @ 02006DB8 000050e3
    str      r0, [r1, #4]             @ 02006DBC 040081e5
    beq      loc_02006DC8             @ 02006DC0 0000000a
    bl       timer_02006AEC           @ 02006DC4 48ffffeb
loc_02006DC8:
    mov      r2, #0                   @ 02006DC8 0020a0e3
    mov      r0, r4                   @ 02006DCC 0400a0e1
    str      r2, [r5]                 @ 02006DD0 002085e5
    str      r2, [r5, #0x1c]          @ 02006DD4 1c2085e5
    str      r2, [r5, #0x20]          @ 02006DD8 202085e5
    bl       os_restore_irq           @ 02006DDC 490100eb
    pop      {r3, r4, r5, pc}         @ 02006DE0 3880bde8
    .word    0x0215C4F0          @ 02006DE4

@ ======================================================================
@ timer_02006DE8  [arm]  addr=0x02006DE8 size=0x10  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006DF8
@   - Called from 0 known site(s)
@ ======================================================================
timer_02006DE8:
    .arm
    push     {r0, lr}                 @ 02006DE8 01402de9
    bl       timer_02006DF8           @ 02006DEC 010000eb
    pop      {r0, lr}                 @ 02006DF0 0140bde8
    bx       lr                       @ 02006DF4 1eff2fe1

@ ======================================================================
@ timer_02006DF8  [arm]  addr=0x02006DF8 size=0xEC  category=timer
@   - Accesses hardware: TIMER0-3
@   - Calls: irq_02004AB0, os_get_tick, timer_02006AEC, timer_02006BD0
@   - Called from 1 known site(s)
@ ======================================================================
timer_02006DF8:
    .arm
    push     {r3, r4, r5, lr}         @ 02006DF8 38402de9
    ldr      r1, [pc, #0xd4]          @ 02006DFC d4109fe5 | HW: TIMER0-3
    mov      r4, #0                   @ 02006E00 0040a0e3
    mov      r0, #0x10                @ 02006E04 1000a0e3
    strh     r4, [r1]                 @ 02006E08 b040c1e1 | HW: TIMER0-3
    bl       irq_02004AB0             @ 02006E0C 27f7ffeb
    ldr      r0, [pc, #0xc4]          @ 02006E10 c4009fe5
    add      r0, r0, #0x3000          @ 02006E14 030a80e2
    ldr      r1, [r0, #0xff8]         @ 02006E18 f81f90e5
    orr      r1, r1, #0x10            @ 02006E1C 101081e3
    str      r1, [r0, #0xff8]         @ 02006E20 f81f80e5
    bl       os_get_tick              @ 02006E24 04ffffeb
    ldr      r2, [pc, #0xb0]          @ 02006E28 b0209fe5 | ptr 0x0215C4F0
    ldr      r5, [r2, #4]             @ 02006E2C 045092e5
    cmp      r5, #0                   @ 02006E30 000055e3
    popeq    {r3, r4, r5, pc}         @ 02006E34 3880bd08
    ldr      r3, [r5, #0x10]          @ 02006E38 103095e5
    ldr      ip, [r5, #0xc]           @ 02006E3C 0cc095e5
    cmp      r1, r3                   @ 02006E40 030051e1
    cmpeq    r0, ip                   @ 02006E44 0c005001
    bhs      loc_02006E58             @ 02006E48 0200002a
    mov      r0, r5                   @ 02006E4C 0500a0e1
    bl       timer_02006AEC           @ 02006E50 25ffffeb
    pop      {r3, r4, r5, pc}         @ 02006E54 3880bde8
loc_02006E58:
    ldr      r0, [r5, #0x18]          @ 02006E58 180095e5
    str      r0, [r2, #4]             @ 02006E5C 040082e5
    cmp      r0, #0                   @ 02006E60 000050e3
    streq    r4, [r2, #8]             @ 02006E64 08408205
    strne    r4, [r0, #0x14]          @ 02006E68 14408015
    ldr      r0, [r5, #0x20]          @ 02006E6C 200095e5
    ldr      r2, [r5, #0x1c]          @ 02006E70 1c2095e5
    cmp      r0, #0                   @ 02006E74 000050e3
    ldr      r4, [r5]                 @ 02006E78 004095e5
    mov      r0, #0                   @ 02006E7C 0000a0e3
    cmpeq    r2, #0                   @ 02006E80 00005203
    streq    r0, [r5]                 @ 02006E84 00008505
    cmp      r4, #0                   @ 02006E88 000054e3
    beq      loc_02006E98             @ 02006E8C 0100000a
    ldr      r0, [r5, #4]             @ 02006E90 040095e5
    blx      r4                       @ 02006E94 34ff2fe1
loc_02006E98:
    ldr      r0, [r5, #0x20]          @ 02006E98 200095e5
    ldr      r2, [r5, #0x1c]          @ 02006E9C 1c2095e5
    cmp      r0, #0                   @ 02006EA0 000050e3
    cmpeq    r2, #0                   @ 02006EA4 00005203
    mov      r1, #0                   @ 02006EA8 0010a0e3
    beq      loc_02006EC0             @ 02006EAC 0300000a
    mov      r0, r5                   @ 02006EB0 0500a0e1
    mov      r2, r1                   @ 02006EB4 0120a0e1
    str      r4, [r5]                 @ 02006EB8 004085e5
    bl       timer_02006BD0           @ 02006EBC 43ffffeb
loc_02006EC0:
    ldr      r0, [pc, #0x18]          @ 02006EC0 18009fe5 | ptr 0x0215C4F0
    ldr      r0, [r0, #4]             @ 02006EC4 040090e5
    cmp      r0, #0                   @ 02006EC8 000050e3
    popeq    {r3, r4, r5, pc}         @ 02006ECC 3880bd08
    bl       timer_02006AEC           @ 02006ED0 05ffffeb
    pop      {r3, r4, r5, pc}         @ 02006ED4 3880bde8
    .word    0x04000106          @ 02006ED8 | HW: TIMER0-3
    .word    0x027E0000          @ 02006EDC
    .word    0x0215C4F0          @ 02006EE0

@ ======================================================================
@ irq_02006EE4  [arm]  addr=0x02006EE4 size=0x40  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: irq_02004AB0
@   - Called from 1 known site(s)
@ ======================================================================
irq_02006EE4:
    .arm
    push     {r3, r4, r5, lr}         @ 02006EE4 38402de9
    ldr      r4, [pc, #0x30]          @ 02006EE8 30409fe5 | ptr 0x0215C4FC
    ldrh     r0, [r4]                 @ 02006EEC b000d4e1
    cmp      r0, #0                   @ 02006EF0 000050e3
    popne    {r3, r4, r5, pc}         @ 02006EF4 3880bd18
    mov      r0, #1                   @ 02006EF8 0100a0e3
    strh     r0, [r4]                 @ 02006EFC b000c4e1
    mov      r5, #0                   @ 02006F00 0050a0e3
    str      r5, [r4, #0xc]           @ 02006F04 0c5084e5
    mov      r0, #4                   @ 02006F08 0400a0e3
    str      r5, [r4, #0x10]          @ 02006F0C 105084e5
    bl       irq_02004AB0             @ 02006F10 e6f6ffeb
    str      r5, [r4, #8]             @ 02006F14 085084e5
    str      r5, [r4, #4]             @ 02006F18 045084e5
    pop      {r3, r4, r5, pc}         @ 02006F1C 3880bde8
    .word    0x0215C4FC          @ 02006F20

@ ======================================================================
@ sub_02006F24  [arm]  addr=0x02006F24 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02006F88, display_020070B0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02006F24:
    .arm
    push     {r3, lr}                 @ 02006F24 08402de9
    ldr      r1, [pc, #0x6c]          @ 02006F28 6c109fe5 | ptr 0x0215C4FC
    ldr      r3, [r1, #0xc]           @ 02006F2C 0c3091e5
    cmp      r3, #0                   @ 02006F30 000053e3
    beq      loc_02006F94             @ 02006F34 1600000a
    ldr      ip, [r0, #0xc]           @ 02006F38 0cc090e5
loc_02006F3C:
    ldr      r1, [r3, #0xc]           @ 02006F3C 0c1093e5
    cmp      r1, ip                   @ 02006F40 0c0051e1
    blo      sub_02006F88             @ 02006F44 0f00003a
    bne      loc_02006F5C             @ 02006F48 0300001a
    ldrsh    r2, [r3, #0x10]          @ 02006F4C f021d3e1
    ldrsh    r1, [r0, #0x10]          @ 02006F50 f011d0e1
    cmp      r2, r1                   @ 02006F54 010052e1
    ble      sub_02006F88             @ 02006F58 0a0000da
loc_02006F5C:
    ldr      r1, [r3, #0x14]          @ 02006F5C 141093e5
    str      r1, [r0, #0x14]          @ 02006F60 141080e5
    str      r3, [r0, #0x18]          @ 02006F64 183080e5
    str      r0, [r3, #0x14]          @ 02006F68 140083e5
    cmp      r1, #0                   @ 02006F6C 000051e3
    strne    r0, [r1, #0x18]          @ 02006F70 18008115
    popne    {r3, pc}                 @ 02006F74 0880bd18
    ldr      r1, [pc, #0x1c]          @ 02006F78 1c109fe5 | ptr 0x0215C4FC
    str      r0, [r1, #0xc]           @ 02006F7C 0c0081e5
    bl       display_020070B0         @ 02006F80 4a0000eb
    pop      {r3, pc}                 @ 02006F84 0880bde8

@ ======================================================================
@ sub_02006F88  [arm]  addr=0x02006F88 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02006FA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006F88:
    .arm
    ldr      r3, [r3, #0x18]          @ 02006F88 183093e5
    cmp      r3, #0                   @ 02006F8C 000053e3
    bne      loc_02006F3C             @ 02006F90 e9ffff1a
loc_02006F94:
    bl       sub_02006FA0             @ 02006F94 010000eb
    pop      {r3, pc}                 @ 02006F98 0880bde8
    .word    0x0215C4FC          @ 02006F9C

@ ======================================================================
@ sub_02006FA0  [arm]  addr=0x02006FA0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: display_020070B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006FA0:
    .arm
    push     {r3, lr}                 @ 02006FA0 08402de9
    ldr      r1, [pc, #0x28]          @ 02006FA4 28109fe5 | ptr 0x0215C4FC
    mov      r2, #0                   @ 02006FA8 0020a0e3
    ldr      r3, [r1, #0x10]          @ 02006FAC 103091e5
    str      r3, [r0, #0x14]          @ 02006FB0 143080e5
    str      r2, [r0, #0x18]          @ 02006FB4 182080e5
    str      r0, [r1, #0x10]          @ 02006FB8 100081e5
    cmp      r3, #0                   @ 02006FBC 000053e3
    strne    r0, [r3, #0x18]          @ 02006FC0 18008315
    popne    {r3, pc}                 @ 02006FC4 0880bd18
    str      r0, [r1, #0xc]           @ 02006FC8 0c0081e5
    bl       display_020070B0         @ 02006FCC 370000eb
    pop      {r3, pc}                 @ 02006FD0 0880bde8
    .word    0x0215C4FC          @ 02006FD4

@ ======================================================================
@ sub_02006FD8  [arm]  addr=0x02006FD8 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02006FD8:
    .arm
    cmp      r0, #0                   @ 02006FD8 000050e3
    bxeq     lr                       @ 02006FDC 1eff2f01
    ldr      r2, [r0, #0x18]          @ 02006FE0 182090e5
    ldr      r1, [r0, #0x14]          @ 02006FE4 141090e5
    cmp      r2, #0                   @ 02006FE8 000052e3
    ldreq    r0, [pc, #0x18]          @ 02006FEC 18009f05 | ptr 0x0215C4FC
    strne    r1, [r2, #0x14]          @ 02006FF0 14108215
    streq    r1, [r0, #0x10]          @ 02006FF4 10108005
    cmp      r1, #0                   @ 02006FF8 000051e3
    ldreq    r0, [pc, #8]             @ 02006FFC 08009f05 | ptr 0x0215C4FC
    strne    r2, [r1, #0x18]          @ 02007000 18208115
    streq    r2, [r0, #0xc]           @ 02007004 0c208005
    bx       lr                       @ 02007008 1eff2fe1
    .word    0x0215C4FC          @ 0200700C

@ ======================================================================
@ sub_02007010  [arm]  addr=0x02007010 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007010:
    .arm
    mov      r1, #0                   @ 02007010 0010a0e3
    str      r1, [r0]                 @ 02007014 001080e5
    str      r1, [r0, #8]             @ 02007018 081080e5
    str      r1, [r0, #0x20]          @ 0200701C 201080e5
    bx       lr                       @ 02007020 1eff2fe1

@ ======================================================================
@ display_02007024  [arm]  addr=0x02007024 size=0x8C  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: os_disable_irq, cache_mpu_020076A4, sub_020072A4, sub_02006F24, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
display_02007024:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02007024 f8432de9
    mov      r8, r0                   @ 02007028 0080a0e1
    mov      r7, r1                   @ 0200702C 0170a0e1
    mov      r6, r2                   @ 02007030 0260a0e1
    mov      r5, r3                   @ 02007034 0350a0e1
    bl       os_disable_irq           @ 02007038 ad0000eb
    mov      r4, r0                   @ 0200703C 0040a0e1
    cmp      r8, #0                   @ 02007040 000058e3
    beq      loc_02007054             @ 02007044 0200000a
    ldr      r0, [r8]                 @ 02007048 000098e5
    cmp      r0, #0                   @ 0200704C 000050e3
    beq      loc_02007058             @ 02007050 0000000a
loc_02007054:
    bl       cache_mpu_020076A4       @ 02007054 920100eb
loc_02007058:
    ldr      r0, [pc, #0x4c]          @ 02007058 4c009fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrh     sb, [r0]                 @ 0200705C b090d0e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, sb                   @ 02007060 0900a0e1
    bl       sub_020072A4             @ 02007064 8e0000eb
    mov      r1, #0                   @ 02007068 0010a0e3
    cmp      r7, sb                   @ 0200706C 090057e1
    addle    r0, r0, #1               @ 02007070 010080d2
    ldr      r2, [sp, #0x20]          @ 02007074 20209de5
    str      r1, [r8, #0x1c]          @ 02007078 1c1088e5
    str      r0, [r8, #0xc]           @ 0200707C 0c0088e5
    mov      r1, #0                   @ 02007080 0010a0e3
    mov      r0, r8                   @ 02007084 0800a0e1
    strh     r7, [r8, #0x10]          @ 02007088 b071c8e1
    strh     r6, [r8, #0x12]          @ 0200708C b261c8e1
    str      r5, [r8]                 @ 02007090 005088e5
    str      r2, [r8, #4]             @ 02007094 042088e5
    str      r1, [r8, #0x24]          @ 02007098 241088e5
    bl       sub_02006F24             @ 0200709C a0ffffeb
    mov      r0, r4                   @ 020070A0 0400a0e1
    bl       os_restore_irq           @ 020070A4 970000eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020070A8 f883bde8
    .word    0x04000006          @ 020070AC | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ display_020070B0  [arm]  addr=0x020070B0 size=0x40  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020048B4, display_020018C4, irq_02004A80
@   - Called from 3 known site(s)
@ ======================================================================
display_020070B0:
    .arm
    push     {r3, r4, r5, lr}         @ 020070B0 38402de9
    mov      r4, #4                   @ 020070B4 0440a0e3
    mov      r5, r0                   @ 020070B8 0050a0e1
    ldr      r1, [pc, #0x28]          @ 020070BC 28109fe5 | func pointer
    mov      r0, r4                   @ 020070C0 0400a0e1
    bl       sub_020048B4             @ 020070C4 faf5ffeb
    ldrsh    r0, [r5, #0x10]          @ 020070C8 f001d5e1
    bl       display_020018C4         @ 020070CC fce9ffeb
    sub      r2, r4, #0xfc000000      @ 020070D0 3f2344e2
    ldrh     r1, [r2]                 @ 020070D4 b010d2e1
    mov      r0, r4                   @ 020070D8 0400a0e1
    orr      r1, r1, #0x20            @ 020070DC 201081e3
    strh     r1, [r2]                 @ 020070E0 b010c2e1
    bl       irq_02004A80             @ 020070E4 65f6ffeb
    pop      {r3, r4, r5, pc}         @ 020070E8 3880bde8
    .word    0x020070F0          @ 020070EC | func pointer -> display_020070F0

@ ======================================================================
@ display_020070F0  [arm]  addr=0x020070F0 size=0x168  category=display
@   - Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Contains a loop
@   - Calls: irq_02004AB0, sub_020072A4, sub_02007258, display_020070B0, irq_02004AE0, sub_02006FD8, sub_02006F24
@   - Called from 0 known site(s)
@ ======================================================================
display_020070F0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020070F0 f84f2de9
    mov      r4, #4                   @ 020070F4 0440a0e3
    mov      r0, r4                   @ 020070F8 0400a0e1
    bl       irq_02004AB0             @ 020070FC 6bf6ffeb
    sub      sb, r4, #0xfc000000      @ 02007100 3f9344e2
    ldr      r0, [pc, #0x13c]         @ 02007104 3c019fe5
    ldrh     r1, [sb]                 @ 02007108 b010d9e1
    ldr      fp, [pc, #0x138]         @ 0200710C 38b19fe5
    add      r0, r0, #0x3000          @ 02007110 030a80e2
    and      r1, r1, fp               @ 02007114 0b1001e0
    strh     r1, [sb]                 @ 02007118 b010c9e1
    ldr      r1, [r0, #0xff8]         @ 0200711C f81f90e5
    orr      r1, r1, #4               @ 02007120 041081e3
    str      r1, [r0, #0xff8]         @ 02007124 f81f80e5
    ldrh     r0, [sb]                 @ 02007128 b000d9e1
    asr      r1, r0, #8               @ 0200712C 4014a0e1
    lsl      r0, r0, #1               @ 02007130 8000a0e1
    and      r1, r1, #0xff            @ 02007134 ff1001e2
    and      r0, r0, #0x100           @ 02007138 010c00e2
    orr      r0, r1, r0               @ 0200713C 000081e1
    sub      r0, r0, #1               @ 02007140 010040e2
    bl       sub_020072A4             @ 02007144 560000eb
    ldr      r4, [pc, #0x100]         @ 02007148 00419fe5 | ptr 0x0215C4FC
    ldr      sl, [r4, #0xc]           @ 0200714C 0ca094e5
    cmp      sl, #0                   @ 02007150 00005ae3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02007154 f88fbd08
    ldr      r8, [pc, #0xf4]          @ 02007158 f4809fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r5, #4                   @ 0200715C 0450a0e3
loc_02007160:
    ldrh     r7, [r8]                 @ 02007160 b070d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r0, r7                   @ 02007164 0700a0e1
    bl       sub_020072A4             @ 02007168 4d0000eb
    mov      r6, r0                   @ 0200716C 0060a0e1
    mov      r0, sl                   @ 02007170 0a00a0e1
    mov      r1, r6                   @ 02007174 0610a0e1
    mov      r2, r7                   @ 02007178 0720a0e1
    bl       sub_02007258             @ 0200717C 350000eb
    cmp      r0, #0                   @ 02007180 000050e3
    beq      loc_0200719C             @ 02007184 0400000a
    cmp      r0, #1                   @ 02007188 010050e3
    beq      loc_020071D8             @ 0200718C 1100000a
    cmp      r0, #2                   @ 02007190 020050e3
    beq      loc_0200721C             @ 02007194 2000000a
    b        loc_02007238             @ 02007198 260000ea
loc_0200719C:
    mov      r0, sl                   @ 0200719C 0a00a0e1
    bl       display_020070B0         @ 020071A0 c2ffffeb
    ldrh     r1, [r8]                 @ 020071A4 b010d8e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldrsh    r0, [sl, #0x10]          @ 020071A8 f001dae1
    cmp      r0, r1                   @ 020071AC 010050e1
    ldreq    r0, [sl, #0xc]           @ 020071B0 0c009a05
    cmpeq    r0, r6                   @ 020071B4 06005001
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020071B8 f88fbd18
    mov      r0, r5                   @ 020071BC 0500a0e1
    bl       irq_02004AB0             @ 020071C0 3af6ffeb
    ldrh     r1, [sb]                 @ 020071C4 b010d9e1
    mov      r0, r5                   @ 020071C8 0500a0e1
    and      r1, r1, fp               @ 020071CC 0b1001e0
    strh     r1, [sb]                 @ 020071D0 b010c9e1
    bl       irq_02004AE0             @ 020071D4 41f6ffeb
loc_020071D8:
    ldr      r6, [sl]                 @ 020071D8 00609ae5
    mov      r0, sl                   @ 020071DC 0a00a0e1
    bl       sub_02006FD8             @ 020071E0 7cffffeb
    mov      r0, #0                   @ 020071E4 0000a0e3
    str      r0, [sl]                 @ 020071E8 00008ae5
    cmp      r6, #0                   @ 020071EC 000056e3
    beq      loc_020071FC             @ 020071F0 0100000a
    ldr      r0, [sl, #4]             @ 020071F4 04009ae5
    blx      r6                       @ 020071F8 36ff2fe1
loc_020071FC:
    ldr      r0, [sl, #0x1c]          @ 020071FC 1c009ae5
    cmp      r0, #0                   @ 02007200 000050e3
    beq      loc_02007238             @ 02007204 0b00000a
    ldr      r0, [sl, #0x24]          @ 02007208 24009ae5
    cmp      r0, #0                   @ 0200720C 000050e3
    bne      loc_02007238             @ 02007210 0800001a
    str      r6, [sl]                 @ 02007214 00608ae5
    b        loc_02007224             @ 02007218 010000ea
loc_0200721C:
    mov      r0, sl                   @ 0200721C 0a00a0e1
    bl       sub_02006FD8             @ 02007220 6cffffeb
loc_02007224:
    ldr      r1, [r4, #8]             @ 02007224 081094e5
    mov      r0, sl                   @ 02007228 0a00a0e1
    add      r1, r1, #1               @ 0200722C 011081e2
    str      r1, [sl, #0xc]           @ 02007230 0c108ae5
    bl       sub_02006F24             @ 02007234 3affffeb
loc_02007238:
    ldr      sl, [r4, #0xc]           @ 02007238 0ca094e5
    cmp      sl, #0                   @ 0200723C 00005ae3
    bne      loc_02007160             @ 02007240 c6ffff1a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02007244 f88fbde8
    .word    0x027E0000          @ 02007248
    .word    0x0000FFDF          @ 0200724C
    .word    0x0215C4FC          @ 02007250
    .word    0x04000006          @ 02007254 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)

@ ======================================================================
@ sub_02007258  [arm]  addr=0x02007258 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007258:
    .arm
    ldrsh    r3, [r0, #0x10]          @ 02007258 f031d0e1
    ldr      ip, [r0, #0xc]           @ 0200725C 0cc090e5
    subs     r1, r1, ip               @ 02007260 0c1051e0
    sub      r2, r2, r3               @ 02007264 032042e0
    bmi      loc_0200727C             @ 02007268 0300004a
    cmp      r1, #0                   @ 0200726C 000051e3
    bne      loc_02007284             @ 02007270 0300001a
    cmp      r2, #0                   @ 02007274 000052e3
    bge      loc_02007284             @ 02007278 010000aa
loc_0200727C:
    mov      r0, #0                   @ 0200727C 0000a0e3
    bx       lr                       @ 02007280 1eff2fe1
loc_02007284:
    ldrsh    r0, [r0, #0x12]          @ 02007284 f201d0e1
    cmp      r2, #0                   @ 02007288 000052e3
    addlt    r1, r2, #7               @ 0200728C 071082b2
    addlt    r2, r1, #0x100           @ 02007290 012c81b2
    cmp      r2, r0                   @ 02007294 000052e1
    movle    r0, #1                   @ 02007298 0100a0d3
    movgt    r0, #2                   @ 0200729C 0200a0c3
    bx       lr                       @ 020072A0 1eff2fe1

@ ======================================================================
@ sub_020072A4  [arm]  addr=0x020072A4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_020072A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020072A4 38402de9
    mov      r5, r0                   @ 020072A8 0050a0e1
    bl       os_disable_irq           @ 020072AC 100000eb
    ldr      r1, [pc, #0x24]          @ 020072B0 24109fe5 | ptr 0x0215C4FC
    ldr      r4, [pc, #0x20]          @ 020072B4 20409fe5 | ptr 0x0215C4FC
    ldr      r2, [r1, #4]             @ 020072B8 042091e5
    cmp      r5, r2                   @ 020072BC 020055e1
    ldrlt    r2, [r1, #8]             @ 020072C0 082091b5
    addlt    r2, r2, #1               @ 020072C4 012082b2
    strlt    r2, [r1, #8]             @ 020072C8 082081b5
    str      r5, [r4, #4]             @ 020072CC 045084e5
    bl       os_restore_irq           @ 020072D0 0c0000eb
    ldr      r0, [r4, #8]             @ 020072D4 080094e5
    pop      {r3, r4, r5, pc}         @ 020072D8 3880bde8
    .word    0x0215C4FC          @ 020072DC

@ ======================================================================
@ sub_020072E0  [arm]  addr=0x020072E0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020072E0:
    .arm
    mrs      r0, apsr                 @ 020072E0 00000fe1
    bic      r1, r0, #0x80            @ 020072E4 8010c0e3
    msr      cpsr_c, r1               @ 020072E8 01f021e1
    and      r0, r0, #0x80            @ 020072EC 800000e2
    bx       lr                       @ 020072F0 1eff2fe1

@ ======================================================================
@ os_disable_irq  [arm]  addr=0x020072F4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 186 known site(s)
@ ======================================================================
os_disable_irq:
    .arm
    mrs      r0, apsr                 @ 020072F4 00000fe1
    orr      r1, r0, #0x80            @ 020072F8 801080e3
    msr      cpsr_c, r1               @ 020072FC 01f021e1
    and      r0, r0, #0x80            @ 02007300 800000e2
    bx       lr                       @ 02007304 1eff2fe1

@ ======================================================================
@ os_restore_irq  [arm]  addr=0x02007308 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 191 known site(s)
@ ======================================================================
os_restore_irq:
    .arm
    mrs      r1, apsr                 @ 02007308 00100fe1
    bic      r2, r1, #0x80            @ 0200730C 8020c1e3
    orr      r2, r2, r0               @ 02007310 002082e1
    msr      cpsr_c, r2               @ 02007314 02f021e1
    and      r0, r1, #0x80            @ 02007318 800001e2
    bx       lr                       @ 0200731C 1eff2fe1

@ ======================================================================
@ sub_02007320  [arm]  addr=0x02007320 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02007320:
    .arm
    mrs      r0, apsr                 @ 02007320 00000fe1
    orr      r1, r0, #0xc0            @ 02007324 c01080e3
    msr      cpsr_c, r1               @ 02007328 01f021e1
    and      r0, r0, #0xc0            @ 0200732C c00000e2
    bx       lr                       @ 02007330 1eff2fe1

@ ======================================================================
@ sub_02007334  [arm]  addr=0x02007334 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02007334:
    .arm
    mrs      r1, apsr                 @ 02007334 00100fe1
    bic      r2, r1, #0xc0            @ 02007338 c020c1e3
    orr      r2, r2, r0               @ 0200733C 002082e1
    msr      cpsr_c, r2               @ 02007340 02f021e1
    and      r0, r1, #0xc0            @ 02007344 c00001e2
    bx       lr                       @ 02007348 1eff2fe1

@ ======================================================================
@ thunk_0200734C  [arm]  addr=0x0200734C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0200734C:
    .arm
    mrs      r0, apsr                 @ 0200734C 00000fe1
    and      r0, r0, #0x80            @ 02007350 800000e2
    bx       lr                       @ 02007354 1eff2fe1

@ ======================================================================
@ thunk_02007358  [arm]  addr=0x02007358 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 4 known site(s)
@ ======================================================================
thunk_02007358:
    .arm
    mrs      r0, apsr                 @ 02007358 00000fe1
    and      r0, r0, #0x1f            @ 0200735C 1f0000e2
    bx       lr                       @ 02007360 1eff2fe1

@ ======================================================================
@ thunk_02007364  [arm]  addr=0x02007364 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02007364:
    .arm
    subs     r0, r0, #4               @ 02007364 040050e2
    bhs      thunk_02007364           @ 02007368 fdffff2a
    bx       lr                       @ 0200736C 1eff2fe1

@ ======================================================================
@ sub_02007370  [arm]  addr=0x02007370 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02007364
@   - Called from 8 known site(s)
@ ======================================================================
sub_02007370:
    .arm
    push     {r3, lr}                 @ 02007370 08402de9
    lsl      r0, r0, #1               @ 02007374 8000a0e1
    cmp      r0, #0x10                @ 02007378 100050e3
    popls    {r3, pc}                 @ 0200737C 0880bd98
    sub      r0, r0, #0x10            @ 02007380 100040e2
    bl       thunk_02007364           @ 02007384 f6ffffeb
    pop      {r3, pc}                 @ 02007388 0880bde8

@ ======================================================================
@ timing_0200738C  [arm]  addr=0x0200738C size=0x20  category=timing (inferred)
@   - General logic (not yet identified)
@   - Calls: bios_waitbyloop_0200068A, sub_0200471C
@   - Called from 1 known site(s)
@ ======================================================================
timing_0200738C:
    .arm
    push     {r4, lr}                 @ 0200738C 10402de9
    mov      r4, #1                   @ 02007390 0140a0e3
    mov      r0, r4                   @ 02007394 0400a0e1
    blx      bios_waitbyloop_0200068A @ 02007398 bae4fffb
    mov      r0, r4                   @ 0200739C 0400a0e1
    mov      r1, r4                   @ 020073A0 0410a0e1
    bl       sub_0200471C             @ 020073A4 dcf4ffeb
    pop      {r4, pc}                 @ 020073A8 1080bde8

@ ======================================================================
@ sub_020073AC  [arm]  addr=0x020073AC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020073BC
@   - Called from 8 known site(s)
@ ======================================================================
sub_020073AC:
    .arm
    push     {r3, lr}                 @ 020073AC 08402de9
    bl       thunk_020073BC           @ 020073B0 010000eb
    ldrh     r0, [r0]                 @ 020073B4 b000d0e1
    pop      {r3, pc}                 @ 020073B8 0880bde8

@ ======================================================================
@ thunk_020073BC  [arm]  addr=0x020073BC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020073BC:
    .arm
    ldr      r0, [pc]                 @ 020073BC 00009fe5
    bx       lr                       @ 020073C0 1eff2fe1
    .word    0x02FFFC40          @ 020073C4

@ ======================================================================
@ sub_020073C8  [arm]  addr=0x020073C8 size=0x54  category=unknown
@   - Contains a loop
@   - Calls: thunk_02009CE0, sub_02009E34, sub_02009DE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020073C8:
    .arm
    push     {r3, r4, r5, lr}         @ 020073C8 38402de9
    ldr      r0, [pc, #0x40]          @ 020073CC 40009fe5 | ptr 0x0215C510
    ldrh     r1, [r0]                 @ 020073D0 b010d0e1
    cmp      r1, #0                   @ 020073D4 000051e3
    popne    {r3, r4, r5, pc}         @ 020073D8 3880bd18
    mov      r1, #1                   @ 020073DC 0110a0e3
    strh     r1, [r0]                 @ 020073E0 b010c0e1
    bl       thunk_02009CE0           @ 020073E4 3d0a00eb
    mov      r5, #0xc                 @ 020073E8 0c50a0e3
    mov      r4, #1                   @ 020073EC 0140a0e3
loc_020073F0:
    mov      r0, r5                   @ 020073F0 0500a0e1
    mov      r1, r4                   @ 020073F4 0410a0e1
    bl       sub_02009E34             @ 020073F8 8d0a00eb
    cmp      r0, #0                   @ 020073FC 000050e3
    beq      loc_020073F0             @ 02007400 faffff0a
    ldr      r1, [pc, #0xc]           @ 02007404 0c109fe5 | func pointer
    mov      r0, r5                   @ 02007408 0500a0e1
    bl       sub_02009DE8             @ 0200740C 750a00eb
    pop      {r3, r4, r5, pc}         @ 02007410 3880bde8
    .word    0x0215C510          @ 02007414
    .word    0x02004B50          @ 02007418 | func pointer -> cache_mpu_02004B50

@ ======================================================================
@ sub_0200741C  [arm]  addr=0x0200741C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4, sub_02004EC4, sub_0200FC3C, irq_02004A54, irq_02004AE0, sub_02007D14, ipc_02004B80
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200741C:
    .arm
    push     {r4, lr}                 @ 0200741C 10402de9
    ldr      r1, [pc, #0x4c]          @ 02007420 4c109fe5
    mov      r4, r0                   @ 02007424 0040a0e1
    ldrh     r0, [r1]                 @ 02007428 b000d1e1
    cmp      r0, #2                   @ 0200742C 020050e3
    bne      loc_02007438             @ 02007430 0000001a
    bl       cache_mpu_020076A4       @ 02007434 9a0000eb
loc_02007438:
    bl       sub_02004EC4             @ 02007438 a1f6ffeb
    lsl      r0, r0, #0x10            @ 0200743C 0008a0e1
    lsr      r0, r0, #0x10            @ 02007440 2008a0e1
    bl       sub_0200FC3C             @ 02007444 fc2100eb
    mov      r0, #0x40000             @ 02007448 0107a0e3
    bl       irq_02004A54             @ 0200744C 80f5ffeb
    mvn      r0, #0                   @ 02007450 0000e0e3
    bl       irq_02004AE0             @ 02007454 a1f5ffeb
    bl       sub_02007D14             @ 02007458 2d0200eb
    ldr      r1, [pc, #0x14]          @ 0200745C 14109fe5
    mov      r0, #0x10                @ 02007460 1000a0e3
    str      r4, [r1]                 @ 02007464 004081e5
    bl       ipc_02004B80             @ 02007468 c4f5ffeb
    bl       #0x1ff81b8               @ 0200746C 51c3ffeb
    pop      {r4, pc}                 @ 02007470 1080bde8
    .word    0x02FFFC40          @ 02007474
    .word    0x02FFFC20          @ 02007478

@ ======================================================================
@ sub_0200747C  [arm]  addr=0x0200747C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_0200747C:
    .arm
    mov      r1, r0                   @ 0200747C 0010a0e1
    ldr      r0, [pc, #8]             @ 02007480 08009fe5
    ldr      ip, [pc, #8]             @ 02007484 08c09fe5 | func pointer
    mov      r2, #6                   @ 02007488 0620a0e3
    bx       ip                       @ 0200748C 1cff2fe1
    .word    0x02FFFCF4          @ 02007490
    .word    0x02008100          @ 02007494 | func pointer -> mi_cpu_copy8

@ ======================================================================
@ sub_02007498  [arm]  addr=0x02007498 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007498:
    .arm
    push     {r3, r4, r5, lr}         @ 02007498 38402de9
    ldr      r4, [pc, #0x70]          @ 0200749C 70409fe5
    mov      r5, r0                   @ 020074A0 0050a0e1
    ldrh     r2, [r4, #0x64]          @ 020074A4 b426d4e1
    add      r0, r4, #6               @ 020074A8 060084e2
    add      r1, r5, #4               @ 020074AC 041085e2
    lsl      r2, r2, #0x1d            @ 020074B0 822ea0e1
    lsr      r2, r2, #0x1d            @ 020074B4 a22ea0e1
    strb     r2, [r5]                 @ 020074B8 0020c5e5
    ldrb     r3, [r4, #2]             @ 020074BC 0230d4e5
    mov      r2, #0x14                @ 020074C0 1420a0e3
    lsl      r3, r3, #0x1c            @ 020074C4 033ea0e1
    lsr      r3, r3, #0x1c            @ 020074C8 233ea0e1
    strb     r3, [r5, #1]             @ 020074CC 0130c5e5
    ldrb     r3, [r4, #3]             @ 020074D0 0330d4e5
    strb     r3, [r5, #2]             @ 020074D4 0230c5e5
    ldrb     r3, [r4, #4]             @ 020074D8 0430d4e5
    strb     r3, [r5, #3]             @ 020074DC 0330c5e5
    ldrb     r3, [r4, #0x1a]          @ 020074E0 1a30d4e5
    strh     r3, [r5, #0x1a]          @ 020074E4 ba31c5e1
    ldrb     r3, [r4, #0x50]          @ 020074E8 5030d4e5
    strh     r3, [r5, #0x52]          @ 020074EC b235c5e1
    bl       sub_02007EA8             @ 020074F0 6c0200eb
    add      r0, r4, #0x1c            @ 020074F4 1c0084e2
    add      r1, r5, #0x1c            @ 020074F8 1c1085e2
    mov      r2, #0x34                @ 020074FC 3420a0e3
    bl       sub_02007EA8             @ 02007500 680200eb
    mov      r0, #0                   @ 02007504 0000a0e3
    strh     r0, [r5, #0x18]          @ 02007508 b801c5e1
    strh     r0, [r5, #0x50]          @ 0200750C b005c5e1
    pop      {r3, r4, r5, pc}         @ 02007510 3880bde8
    .word    0x02FFFC80          @ 02007514

@ ======================================================================
@ thunk_02007518  [arm]  addr=0x02007518 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02007518:
    .arm
    clz      r0, r0                   @ 02007518 100f6fe1
    bx       lr                       @ 0200751C 1eff2fe1

@ ======================================================================
@ sub_02007520  [arm]  addr=0x02007520 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007520:
    .arm
    ldr      r0, [pc, #0x24]          @ 02007520 24009fe5 | ptr 0x0215C514
    mov      r3, #0                   @ 02007524 0030a0e3
    str      r3, [r0]                 @ 02007528 003080e5
    ldr      r0, [pc, #0x1c]          @ 0200752C 1c009fe5 | ptr 0x0215C518
    mov      r2, r3                   @ 02007530 0320a0e1

@ ======================================================================
@ sub_02007534  [arm]  addr=0x02007534 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007534
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007534:
    .arm
    lsl      r1, r3, #1               @ 02007534 8310a0e1
    add      r3, r3, #1               @ 02007538 013083e2
    strh     r2, [r0, r1]             @ 0200753C b12080e1
    cmp      r3, #9                   @ 02007540 090053e3
    blt      sub_02007534             @ 02007544 faffffba
    bx       lr                       @ 02007548 1eff2fe1
    .word    0x0215C514          @ 0200754C
    .word    0x0215C518          @ 02007550

@ ======================================================================
@ sub_02007554  [arm]  addr=0x02007554 size=0x84  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, thunk_02007518, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007554:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02007554 f0472de9
    mov      r5, r0                   @ 02007558 0050a0e1
    mov      sl, r1                   @ 0200755C 01a0a0e1
    bl       os_disable_irq           @ 02007560 63ffffeb
    ldr      r4, [pc, #0x60]          @ 02007564 60409fe5 | ptr 0x0215C514
    ldr      r1, [pc, #0x60]          @ 02007568 60109fe5
    ldr      r2, [r4]                 @ 0200756C 002094e5
    mov      sb, r0                   @ 02007570 0090a0e1
    and      r0, r5, r2               @ 02007574 020005e0
    ldr      r6, [pc, #0x54]          @ 02007578 54609fe5 | ptr 0x0215C518
    and      r8, r0, r1               @ 0200757C 018000e0
    mov      r7, #1                   @ 02007580 0170a0e3
    mov      r5, #0                   @ 02007584 0050a0e3
loc_02007588:
    mov      r0, r8                   @ 02007588 0800a0e1
    bl       thunk_02007518           @ 0200758C e1ffffeb
    rsbs     r2, r0, #0x1f            @ 02007590 1f2070e2
    bmi      loc_020075C0             @ 02007594 0900004a
    lsl      r1, r2, #1               @ 02007598 8210a0e1
    ldrh     r0, [r6, r1]             @ 0200759C b10096e1
    mvn      r2, r7, lsl r2           @ 020075A0 1722e0e1
    cmp      sl, r0                   @ 020075A4 00005ae1
    ldreq    r0, [r4]                 @ 020075A8 00009405
    and      r8, r8, r2               @ 020075AC 028008e0
    andeq    r0, r0, r2               @ 020075B0 02000000
    strheq   r5, [r6, r1]             @ 020075B4 b1508601
    streq    r0, [r4]                 @ 020075B8 00008405
    b        loc_02007588             @ 020075BC f1ffffea
loc_020075C0:
    mov      r0, sb                   @ 020075C0 0900a0e1
    bl       os_restore_irq           @ 020075C4 4fffffeb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020075C8 f087bde8
    .word    0x0215C514          @ 020075CC
    .word    0x000001FF          @ 020075D0
    .word    0x0215C518          @ 020075D4

@ ======================================================================
@ display_020075D8  [arm]  addr=0x020075D8 size=0xCC  category=display
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT); Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
@   - Calls: thunk_02006ADC
@   - Called from 2 known site(s)
@ ======================================================================
display_020075D8:
    .arm
    push     {r4, r5, r6, lr}         @ 020075D8 70402de9
    ldr      r1, [pc, #0xb0]          @ 020075DC b0109fe5 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    mov      r5, r0                   @ 020075E0 0050a0e1
    ldrh     r6, [r1]                 @ 020075E4 b060d1e1 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    ldr      r4, [pc, #0xa8]          @ 020075E8 a8409fe5
    bl       thunk_02006ADC           @ 020075EC 3afdffeb
    orr      r0, r0, r6, lsl #16      @ 020075F0 060880e1
    str      r0, [r5]                 @ 020075F4 000085e5
    ldr      r0, [pc, #0x9c]          @ 020075F8 9c009fe5 | ptr 0x0215C4E8
    ldrh     r1, [r4, #0xf8]          @ 020075FC b81fd4e1
    ldr      r2, [r0]                 @ 02007600 002090e5
    ldr      r3, [r0, #4]             @ 02007604 043090e5
    eor      r1, r2, r1, lsl #16      @ 02007608 011822e0
    str      r1, [r5, #4]             @ 0200760C 041085e5
    ldr      r2, [r0]                 @ 02007610 002090e5
    ldr      r2, [pc, #0x84]          @ 02007614 84209fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r1, [r0, #4]             @ 02007618 041090e5
    ldr      r0, [r4, #0xf4]          @ 0200761C f40094e5
    ldr      r3, [r4, #0x3c]          @ 02007620 3c3094e5
    eor      r0, r1, r0               @ 02007624 000021e0
    eor      r3, r3, r0               @ 02007628 003023e0
    str      r3, [r5, #8]             @ 0200762C 083085e5
    ldr      r1, [r2]                 @ 02007630 001092e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      r0, r4, #0x300           @ 02007634 030c84e2
    eor      r1, r3, r1               @ 02007638 011023e0
    str      r1, [r5, #8]             @ 0200763C 081085e5
    ldr      r1, [r4, #0x1e8]         @ 02007640 e81194e5
    sub      r2, r2, #0x4d0           @ 02007644 4d2e42e2
    str      r1, [r5, #0xc]           @ 02007648 0c1085e5
    ldr      r3, [r4, #0x1ec]         @ 0200764C ec3194e5
    add      r1, r4, #0x3a8           @ 02007650 ea1f84e2
    str      r3, [r5, #0x10]          @ 02007654 103085e5
    ldrh     ip, [r0, #0x94]          @ 02007658 b4c9d0e1
    ldr      r3, [r4, #0x390]         @ 0200765C 903394e5
    eor      r3, r3, ip, lsl #16      @ 02007660 0c3823e0
    str      r3, [r5, #0x14]          @ 02007664 143085e5
    ldrh     r4, [r0, #0xaa]          @ 02007668 ba4ad0e1
    ldrh     r3, [r0, #0xac]          @ 0200766C bc3ad0e1
    orr      r3, r3, r4, lsl #16      @ 02007670 043883e1
    str      r3, [r5, #0x18]          @ 02007674 183085e5
    ldrh     r2, [r2]                 @ 02007678 b020d2e1
    ldrh     r1, [r1]                 @ 0200767C b010d1e1
    ldrh     r3, [r0, #0x98]          @ 02007680 b839d0e1
    orr      r0, r2, r1               @ 02007684 010082e1
    orr      r0, r0, r3, lsl #16      @ 02007688 030880e1
    str      r0, [r5, #0x1c]          @ 0200768C 1c0085e5
    pop      {r4, r5, r6, pc}         @ 02007690 7080bde8
    .word    0x04000006          @ 02007694 | HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
    .word    0x02FFFC00          @ 02007698
    .word    0x0215C4E8          @ 0200769C
    .word    0x04000600          @ 020076A0 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ cache_mpu_020076A4  [arm]  addr=0x020076A4 size=0x30  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076D4
@   - Called from 45 known site(s)
@ ======================================================================
cache_mpu_020076A4:
    .arm
    push     {r3, lr}                 @ 020076A4 08402de9
    ldr      r0, [pc, #0x20]          @ 020076A8 20009fe5 | ptr 0x0215C52C
    ldr      r2, [r0]                 @ 020076AC 002090e5
    cmp      r2, #0                   @ 020076B0 000052e3
    beq      loc_020076C8             @ 020076B4 0300000a
    mov      r1, #0                   @ 020076B8 0010a0e3
    str      r1, [r0]                 @ 020076BC 001080e5
    ldr      r0, [r0, #4]             @ 020076C0 040090e5
    blx      r2                       @ 020076C4 32ff2fe1
loc_020076C8:
    bl       cache_mpu_020076D4       @ 020076C8 010000eb
    pop      {r3, pc}                 @ 020076CC 0880bde8
    .word    0x0215C52C          @ 020076D0

@ ======================================================================
@ cache_mpu_020076D4  [arm]  addr=0x020076D4 size=0x10  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: os_disable_irq, thunk_020076E4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020076D4:
    .arm
    push     {r3, lr}                 @ 020076D4 08402de9
    bl       os_disable_irq           @ 020076D8 05ffffeb
loc_020076DC:
    bl       thunk_020076E4           @ 020076DC 000000eb
    b        loc_020076DC             @ 020076E0 fdffffea

@ ======================================================================
@ thunk_020076E4  [arm]  addr=0x020076E4 size=0xC  category=cache_mpu
@   - Thunk/veneer: forwards control to another routine
@   - Uses CP15 (cache/MPU/TCM control)
@   - Called from 4 known site(s)
@ ======================================================================
thunk_020076E4:
    .arm
    mov      r0, #0                   @ 020076E4 0000a0e3
    mcr      p15, #0, r0, c7, c0, #4  @ 020076E8 900f07ee | CP15 system control (cache/MPU/TCM)
    bx       lr                       @ 020076EC 1eff2fe1

@ ======================================================================
@ sub_020076F0  [arm]  addr=0x020076F0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020076F0:
    .arm
    mov      r1, #0                   @ 020076F0 0010a0e3
    str      r1, [r0, #8]             @ 020076F4 081080e5
    str      r1, [r0, #4]             @ 020076F8 041080e5
    str      r1, [r0]                 @ 020076FC 001080e5
    bx       lr                       @ 02007700 1eff2fe1

@ ======================================================================
@ sub_02007704  [arm]  addr=0x02007704 size=0xA8  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020056AC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007704:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02007704 f8432de9
    mov      sb, r2                   @ 02007708 0290a0e1
    mov      r8, r0                   @ 0200770C 0080a0e1
    mov      r7, r1                   @ 02007710 0170a0e1
    mov      r6, r3                   @ 02007714 0360a0e1
    mov      r4, #0                   @ 02007718 0040a0e3
    bl       os_disable_irq           @ 0200771C f4feffeb
    mov      r5, r0                   @ 02007720 0050a0e1
    cmp      sb, #0                   @ 02007724 000059e3
    beq      loc_02007738             @ 02007728 0200000a
    cmp      sb, #1                   @ 0200772C 010059e3
    beq      loc_02007764             @ 02007730 0b00000a
    b        loc_02007788             @ 02007734 130000ea
loc_02007738:
    ldr      r0, [r8]                 @ 02007738 000098e5
    and      r0, r0, r7               @ 0200773C 070000e0
    cmp      r7, r0                   @ 02007740 000057e1
    beq      loc_02007760             @ 02007744 0500000a
loc_02007748:
    add      r0, r8, #4               @ 02007748 040088e2
    bl       sub_020056AC             @ 0200774C d6f7ffeb
    ldr      r0, [r8]                 @ 02007750 000098e5
    and      r0, r0, r7               @ 02007754 070000e0
    cmp      r7, r0                   @ 02007758 000057e1
    bne      loc_02007748             @ 0200775C f9ffff1a
loc_02007760:
    b        loc_02007784             @ 02007760 070000ea
loc_02007764:
    ldr      r0, [r8]                 @ 02007764 000098e5
    tst      r0, r7                   @ 02007768 070010e1
    bne      loc_02007784             @ 0200776C 0400001a
loc_02007770:
    add      r0, r8, #4               @ 02007770 040088e2
    bl       sub_020056AC             @ 02007774 ccf7ffeb
    ldr      r0, [r8]                 @ 02007778 000098e5
    tst      r0, r7                   @ 0200777C 070010e1
    beq      loc_02007770             @ 02007780 faffff0a
loc_02007784:
    ldr      r4, [r8]                 @ 02007784 004098e5
loc_02007788:
    cmp      r4, #0                   @ 02007788 000054e3
    ldrne    r1, [r8]                 @ 0200778C 00109815
    mvnne    r0, r6                   @ 02007790 0600e011
    andne    r0, r1, r0               @ 02007794 00000110
    strne    r0, [r8]                 @ 02007798 00008815
    mov      r0, r5                   @ 0200779C 0500a0e1
    bl       os_restore_irq           @ 020077A0 d8feffeb
    mov      r0, r4                   @ 020077A4 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020077A8 f883bde8

@ ======================================================================
@ sub_020077AC  [arm]  addr=0x020077AC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_020056FC, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020077AC:
    .arm
    push     {r4, r5, r6, lr}         @ 020077AC 70402de9
    mov      r5, r1                   @ 020077B0 0150a0e1
    mov      r6, r0                   @ 020077B4 0060a0e1
    bl       os_disable_irq           @ 020077B8 cdfeffeb
    mov      r4, r0                   @ 020077BC 0040a0e1
    cmp      r5, #0                   @ 020077C0 000055e3
    beq      loc_020077DC             @ 020077C4 0400000a
    ldr      r1, [r6]                 @ 020077C8 001096e5
    add      r0, r6, #4               @ 020077CC 040086e2
    orr      r1, r1, r5               @ 020077D0 051081e1
    str      r1, [r6]                 @ 020077D4 001086e5
    bl       sub_020056FC             @ 020077D8 c7f7ffeb
loc_020077DC:
    mov      r0, r4                   @ 020077DC 0400a0e1
    bl       os_restore_irq           @ 020077E0 c8feffeb
    pop      {r4, r5, r6, pc}         @ 020077E4 7080bde8

@ ======================================================================
@ thunk_020077E8  [arm]  addr=0x020077E8 size=0x10  category=vram
@   - Thunk/veneer: forwards control to another routine
@   - Accesses hardware: VRAMCNT/WRAMCNT
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020077E8:
    .arm
    ldr      r1, [pc, #4]             @ 020077E8 04109fe5 | HW: VRAMCNT/WRAMCNT
    strb     r0, [r1]                 @ 020077EC 0000c1e5 | HW: VRAMCNT/WRAMCNT
    bx       lr                       @ 020077F0 1eff2fe1
    .word    0x04000247          @ 020077F4 | HW: VRAMCNT/WRAMCNT

@ ======================================================================
@ memcpy_020077F8  [arm]  addr=0x020077F8 size=0x84  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
memcpy_020077F8:
    .arm
    push     {r3, r4, lr}             @ 020077F8 18402de9
    sub      sp, sp, #4               @ 020077FC 04d04de2
    cmp      r3, #0                   @ 02007800 000053e3
    addeq    sp, sp, #4               @ 02007804 04d08d02
    mov      ip, r1                   @ 02007808 01c0a0e1
    popeq    {r3, r4, pc}             @ 0200780C 1880bd08
    add      r1, r0, r0, lsl #1       @ 02007810 801080e0
    add      r1, r1, #2               @ 02007814 021081e2
    lsl      r1, r1, #2               @ 02007818 0111a0e1
    add      r1, r1, #0xb0            @ 0200781C b01081e2
    add      r4, r1, #0x4000000       @ 02007820 014381e2
loc_02007824:
    ldr      r1, [r4]                 @ 02007824 001094e5
    tst      r1, #0x80000000          @ 02007828 020111e3
    bne      loc_02007824             @ 0200782C fcffff1a
    ldr      r1, [sp, #0x10]          @ 02007830 10109de5
    lsr      r3, r3, #2               @ 02007834 2331a0e1
    cmp      r1, #0                   @ 02007838 000051e3
    mov      r1, r2                   @ 0200783C 0210a0e1
    beq      loc_02007854             @ 02007840 0300000a
    mov      lr, #0x12                @ 02007844 12e0a0e3
    mov      r2, ip                   @ 02007848 0c20a0e1
    orr      r3, r3, #0x85000000      @ 0200784C 853483e3
    b        loc_02007860             @ 02007850 020000ea
loc_02007854:
    mov      lr, #0x16                @ 02007854 16e0a0e3
    mov      r2, ip                   @ 02007858 0c20a0e1
    orr      r3, r3, #0x5000000       @ 0200785C 053483e3
loc_02007860:
    str      lr, [sp]                 @ 02007860 00e08de5
    bl       #0x1ff8458               @ 02007864 fbc2ffeb
loc_02007868:
    ldr      r0, [r4]                 @ 02007868 000094e5
    tst      r0, #0x80000000          @ 0200786C 020110e3
    bne      loc_02007868             @ 02007870 fcffff1a
    add      sp, sp, #4               @ 02007874 04d08de2
    pop      {r3, r4, pc}             @ 02007878 1880bde8

@ ======================================================================
@ cache_mpu_0200787C  [arm]  addr=0x0200787C size=0xA4  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: cache_mpu_02007DC8
@   - Called from 13 known site(s)
@ ======================================================================
cache_mpu_0200787C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0200787C f8412de9
    sub      sp, sp, #4               @ 02007880 04d04de2
    movs     r5, r3                   @ 02007884 0350b0e1
    mov      r8, r0                   @ 02007888 0080a0e1
    mov      r7, r1                   @ 0200788C 0170a0e1
    mov      r6, r2                   @ 02007890 0260a0e1
    addeq    sp, sp, #4               @ 02007894 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02007898 f881bd08
    mov      r2, r5                   @ 0200789C 0520a0e1
    mov      r3, #0                   @ 020078A0 0030a0e3
    bl       cache_mpu_02007DC8       @ 020078A4 470100eb
    add      r0, r8, r8, lsl #1       @ 020078A8 880088e0
    add      r0, r0, #2               @ 020078AC 020080e2
    lsl      r0, r0, #2               @ 020078B0 0001a0e1
    add      r0, r0, #0xb0            @ 020078B4 b00080e2
    add      r4, r0, #0x4000000       @ 020078B8 014380e2
loc_020078BC:
    ldr      r0, [r4]                 @ 020078BC 000094e5
    tst      r0, #0x80000000          @ 020078C0 020110e3
    bne      loc_020078BC             @ 020078C4 fcffff1a
    ldr      r0, [sp, #0x20]          @ 020078C8 20009de5
    lsr      r3, r5, #2               @ 020078CC 2531a0e1
    cmp      r0, #0                   @ 020078D0 000050e3
    beq      loc_020078F0             @ 020078D4 0500000a
    mov      r5, #2                   @ 020078D8 0250a0e3
    mov      r0, r8                   @ 020078DC 0800a0e1
    mov      r1, r7                   @ 020078E0 0710a0e1
    mov      r2, r6                   @ 020078E4 0620a0e1
    orr      r3, r3, #0x84000000      @ 020078E8 213383e3
    b        loc_02007904             @ 020078EC 040000ea
loc_020078F0:
    mov      r5, #6                   @ 020078F0 0650a0e3
    mov      r0, r8                   @ 020078F4 0800a0e1
    mov      r1, r7                   @ 020078F8 0710a0e1
    mov      r2, r6                   @ 020078FC 0620a0e1
    orr      r3, r3, #0x4000000       @ 02007900 013383e3
loc_02007904:
    str      r5, [sp]                 @ 02007904 00508de5
    bl       #0x1ff8458               @ 02007908 d2c2ffeb
loc_0200790C:
    ldr      r0, [r4]                 @ 0200790C 000094e5
    tst      r0, #0x80000000          @ 02007910 020110e3
    bne      loc_0200790C             @ 02007914 fcffff1a
    add      sp, sp, #4               @ 02007918 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0200791C f881bde8

@ ======================================================================
@ cache_mpu_02007920  [arm]  addr=0x02007920 size=0x84  category=cache_mpu (inferred)
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 24 known site(s)
@ ======================================================================
cache_mpu_02007920:
    .arm
    push     {r3, r4, lr}             @ 02007920 18402de9
    sub      sp, sp, #4               @ 02007924 04d04de2
    cmp      r3, #0                   @ 02007928 000053e3
    addeq    sp, sp, #4               @ 0200792C 04d08d02
    mov      ip, r1                   @ 02007930 01c0a0e1
    popeq    {r3, r4, pc}             @ 02007934 1880bd08
    add      r1, r0, r0, lsl #1       @ 02007938 801080e0
    add      r1, r1, #2               @ 0200793C 021081e2
    lsl      r1, r1, #2               @ 02007940 0111a0e1
    add      r1, r1, #0xb0            @ 02007944 b01081e2
    add      r4, r1, #0x4000000       @ 02007948 014381e2
loc_0200794C:
    ldr      r1, [r4]                 @ 0200794C 001094e5
    tst      r1, #0x80000000          @ 02007950 020111e3
    bne      loc_0200794C             @ 02007954 fcffff1a
    ldr      r1, [sp, #0x10]          @ 02007958 10109de5
    lsr      r3, r3, #1               @ 0200795C a330a0e1
    cmp      r1, #0                   @ 02007960 000051e3
    mov      r1, r2                   @ 02007964 0210a0e1
    beq      loc_0200797C             @ 02007968 0300000a
    mov      lr, #0x22                @ 0200796C 22e0a0e3
    mov      r2, ip                   @ 02007970 0c20a0e1
    orr      r3, r3, #0x81000000      @ 02007974 813483e3
    b        loc_02007988             @ 02007978 020000ea
loc_0200797C:
    mov      lr, #0x26                @ 0200797C 26e0a0e3
    mov      r2, ip                   @ 02007980 0c20a0e1
    orr      r3, r3, #0x1000000       @ 02007984 013483e3
loc_02007988:
    str      lr, [sp]                 @ 02007988 00e08de5
    bl       #0x1ff8458               @ 0200798C b1c2ffeb
loc_02007990:
    ldr      r0, [r4]                 @ 02007990 000094e5
    tst      r0, #0x80000000          @ 02007994 020110e3
    bne      loc_02007990             @ 02007998 fcffff1a
    add      sp, sp, #4               @ 0200799C 04d08de2
    pop      {r3, r4, pc}             @ 020079A0 1880bde8

@ ======================================================================
@ cache_mpu_020079A4  [arm]  addr=0x020079A4 size=0xA8  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: cache_mpu_02007DC8
@   - Called from 14 known site(s)
@ ======================================================================
cache_mpu_020079A4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020079A4 f8412de9
    sub      sp, sp, #4               @ 020079A8 04d04de2
    movs     r5, r3                   @ 020079AC 0350b0e1
    mov      r8, r0                   @ 020079B0 0080a0e1
    mov      r7, r1                   @ 020079B4 0170a0e1
    mov      r6, r2                   @ 020079B8 0260a0e1
    addeq    sp, sp, #4               @ 020079BC 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 020079C0 f881bd08
    mov      r2, r5                   @ 020079C4 0520a0e1
    mov      r3, #0                   @ 020079C8 0030a0e3
    bl       cache_mpu_02007DC8       @ 020079CC fd0000eb
    add      r0, r8, r8, lsl #1       @ 020079D0 880088e0
    add      r0, r0, #2               @ 020079D4 020080e2
    lsl      r0, r0, #2               @ 020079D8 0001a0e1
    add      r0, r0, #0xb0            @ 020079DC b00080e2
    add      r4, r0, #0x4000000       @ 020079E0 014380e2
loc_020079E4:
    ldr      r0, [r4]                 @ 020079E4 000094e5
    tst      r0, #0x80000000          @ 020079E8 020110e3
    bne      loc_020079E4             @ 020079EC fcffff1a
    ldr      r0, [sp, #0x20]          @ 020079F0 20009de5
    cmp      r0, #0                   @ 020079F4 000050e3
    beq      loc_02007A1C             @ 020079F8 0700000a
    lsr      r3, r5, #1               @ 020079FC a530a0e1
    mov      r5, #2                   @ 02007A00 0250a0e3
    mov      r0, r8                   @ 02007A04 0800a0e1
    mov      r1, r7                   @ 02007A08 0710a0e1
    mov      r2, r6                   @ 02007A0C 0620a0e1
    orr      r3, r3, #0x80000000      @ 02007A10 023183e3
    str      r5, [sp]                 @ 02007A14 00508de5
    b        loc_02007A34             @ 02007A18 050000ea
loc_02007A1C:
    mov      ip, #6                   @ 02007A1C 06c0a0e3
    mov      r0, r8                   @ 02007A20 0800a0e1
    mov      r1, r7                   @ 02007A24 0710a0e1
    mov      r2, r6                   @ 02007A28 0620a0e1
    lsr      r3, r5, #1               @ 02007A2C a530a0e1
    str      ip, [sp]                 @ 02007A30 00c08de5
loc_02007A34:
    bl       #0x1ff8458               @ 02007A34 87c2ffeb
loc_02007A38:
    ldr      r0, [r4]                 @ 02007A38 000094e5
    tst      r0, #0x80000000          @ 02007A3C 020110e3
    bne      loc_02007A38             @ 02007A40 fcffff1a
    add      sp, sp, #4               @ 02007A44 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007A48 f881bde8

@ ======================================================================
@ irq_02007A4C  [arm]  addr=0x02007A4C size=0x108  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02007C50, irq_020049C8
@   - Called from 1 known site(s)
@ ======================================================================
irq_02007A4C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02007A4C f8412de9
    sub      sp, sp, #4               @ 02007A50 04d04de2
    movs     r8, r3                   @ 02007A54 0380b0e1
    mov      r6, r0                   @ 02007A58 0060a0e1
    mov      r5, r1                   @ 02007A5C 0150a0e1
    mov      r4, r2                   @ 02007A60 0240a0e1
    ldr      r7, [sp, #0x20]          @ 02007A64 20709de5
    bne      loc_02007A88             @ 02007A68 0600001a
    cmp      r7, #0                   @ 02007A6C 000057e3
    addeq    sp, sp, #4               @ 02007A70 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02007A74 f881bd08
    ldr      r0, [sp, #0x24]          @ 02007A78 24009de5
    blx      r7                       @ 02007A7C 37ff2fe1
    add      sp, sp, #4               @ 02007A80 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007A84 f881bde8
loc_02007A88:
    bl       sub_02007C50             @ 02007A88 700000eb
    cmp      r7, #0                   @ 02007A8C 000057e3
    beq      loc_02007AFC             @ 02007A90 1900000a
    ldr      r2, [sp, #0x24]          @ 02007A94 24209de5
    mov      r0, r6                   @ 02007A98 0600a0e1
    mov      r1, r7                   @ 02007A9C 0710a0e1
    bl       irq_020049C8             @ 02007AA0 c8f3ffeb
    ldr      r0, [sp, #0x28]          @ 02007AA4 28009de5
    lsr      r3, r8, #2               @ 02007AA8 2831a0e1
    cmp      r0, #0                   @ 02007AAC 000050e3
    beq      loc_02007AD8             @ 02007AB0 0800000a
    mov      ip, #0x10                @ 02007AB4 10c0a0e3
    mov      r0, r6                   @ 02007AB8 0600a0e1
    mov      r1, r4                   @ 02007ABC 0410a0e1
    mov      r2, r5                   @ 02007AC0 0520a0e1
    orr      r3, r3, #0xc5000000      @ 02007AC4 c53483e3
    str      ip, [sp]                 @ 02007AC8 00c08de5
    bl       #0x1ff8458               @ 02007ACC 61c2ffeb
    add      sp, sp, #4               @ 02007AD0 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007AD4 f881bde8
loc_02007AD8:
    mov      ip, #0x14                @ 02007AD8 14c0a0e3
    mov      r0, r6                   @ 02007ADC 0600a0e1
    mov      r1, r4                   @ 02007AE0 0410a0e1
    mov      r2, r5                   @ 02007AE4 0520a0e1
    orr      r3, r3, #0x45000000      @ 02007AE8 453483e3
    str      ip, [sp]                 @ 02007AEC 00c08de5
    bl       #0x1ff8458               @ 02007AF0 58c2ffeb
    add      sp, sp, #4               @ 02007AF4 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007AF8 f881bde8
loc_02007AFC:
    ldr      r0, [sp, #0x28]          @ 02007AFC 28009de5
    lsr      r3, r8, #2               @ 02007B00 2831a0e1
    cmp      r0, #0                   @ 02007B04 000050e3
    beq      loc_02007B30             @ 02007B08 0800000a
    mov      ip, #0x10                @ 02007B0C 10c0a0e3
    mov      r0, r6                   @ 02007B10 0600a0e1
    mov      r1, r4                   @ 02007B14 0410a0e1
    mov      r2, r5                   @ 02007B18 0520a0e1
    orr      r3, r3, #0x85000000      @ 02007B1C 853483e3
    str      ip, [sp]                 @ 02007B20 00c08de5
    bl       #0x1ff8458               @ 02007B24 4bc2ffeb
    add      sp, sp, #4               @ 02007B28 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007B2C f881bde8
loc_02007B30:
    mov      ip, #0x14                @ 02007B30 14c0a0e3
    mov      r0, r6                   @ 02007B34 0600a0e1
    mov      r1, r4                   @ 02007B38 0410a0e1
    mov      r2, r5                   @ 02007B3C 0520a0e1
    orr      r3, r3, #0x5000000       @ 02007B40 053483e3
    str      ip, [sp]                 @ 02007B44 00c08de5
    bl       #0x1ff8458               @ 02007B48 42c2ffeb
    add      sp, sp, #4               @ 02007B4C 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007B50 f881bde8

@ ======================================================================
@ irq_02007B54  [arm]  addr=0x02007B54 size=0xFC  category=irq (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02007DC8, sub_02007C50, irq_020049C8
@   - Called from 9 known site(s)
@ ======================================================================
irq_02007B54:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02007B54 f8432de9
    mov      r5, r3                   @ 02007B58 0350a0e1
    mov      r4, #0                   @ 02007B5C 0040a0e3
    mov      r6, r2                   @ 02007B60 0260a0e1
    mov      r2, r5                   @ 02007B64 0520a0e1
    mov      r3, r4                   @ 02007B68 0430a0e1
    mov      r8, r0                   @ 02007B6C 0080a0e1
    mov      r7, r1                   @ 02007B70 0170a0e1
    ldr      sb, [sp, #0x20]          @ 02007B74 20909de5
    bl       cache_mpu_02007DC8       @ 02007B78 920000eb
    cmp      r5, #0                   @ 02007B7C 000055e3
    bne      loc_02007B98             @ 02007B80 0400001a
    cmp      sb, #0                   @ 02007B84 000059e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007B88 f883bd08
    ldr      r0, [sp, #0x24]          @ 02007B8C 24009de5
    blx      sb                       @ 02007B90 39ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007B94 f883bde8
loc_02007B98:
    mov      r0, r8                   @ 02007B98 0800a0e1
    bl       sub_02007C50             @ 02007B9C 2b0000eb
    cmp      sb, #0                   @ 02007BA0 000059e3
    beq      loc_02007C04             @ 02007BA4 1600000a
    ldr      r2, [sp, #0x24]          @ 02007BA8 24209de5
    mov      r0, r8                   @ 02007BAC 0800a0e1
    mov      r1, sb                   @ 02007BB0 0910a0e1
    bl       irq_020049C8             @ 02007BB4 83f3ffeb
    ldr      r0, [sp, #0x28]          @ 02007BB8 28009de5
    lsr      r3, r5, #2               @ 02007BBC 2531a0e1
    cmp      r0, #0                   @ 02007BC0 000050e3
    beq      loc_02007BE4             @ 02007BC4 0600000a
    mov      r0, r8                   @ 02007BC8 0800a0e1
    mov      r1, r7                   @ 02007BCC 0710a0e1
    mov      r2, r6                   @ 02007BD0 0620a0e1
    orr      r3, r3, #0xc4000000      @ 02007BD4 313383e3
    str      r4, [sp]                 @ 02007BD8 00408de5
    bl       #0x1ff8458               @ 02007BDC 1dc2ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007BE0 f883bde8
loc_02007BE4:
    mov      r4, #4                   @ 02007BE4 0440a0e3
    mov      r0, r8                   @ 02007BE8 0800a0e1
    mov      r1, r7                   @ 02007BEC 0710a0e1
    mov      r2, r6                   @ 02007BF0 0620a0e1
    orr      r3, r3, #0x44000000      @ 02007BF4 113383e3
    str      r4, [sp]                 @ 02007BF8 00408de5
    bl       #0x1ff8458               @ 02007BFC 15c2ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007C00 f883bde8
loc_02007C04:
    ldr      r0, [sp, #0x28]          @ 02007C04 28009de5
    lsr      r3, r5, #2               @ 02007C08 2531a0e1
    cmp      r0, #0                   @ 02007C0C 000050e3
    beq      loc_02007C30             @ 02007C10 0600000a
    mov      r0, r8                   @ 02007C14 0800a0e1
    mov      r1, r7                   @ 02007C18 0710a0e1
    mov      r2, r6                   @ 02007C1C 0620a0e1
    orr      r3, r3, #0x84000000      @ 02007C20 213383e3
    str      r4, [sp]                 @ 02007C24 00408de5
    bl       #0x1ff8458               @ 02007C28 0ac2ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007C2C f883bde8
loc_02007C30:
    mov      r4, #4                   @ 02007C30 0440a0e3
    mov      r0, r8                   @ 02007C34 0800a0e1
    mov      r1, r7                   @ 02007C38 0710a0e1
    mov      r2, r6                   @ 02007C3C 0620a0e1
    orr      r3, r3, #0x4000000       @ 02007C40 013383e3
    str      r4, [sp]                 @ 02007C44 00408de5
    bl       #0x1ff8458               @ 02007C48 02c2ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02007C4C f883bde8

@ ======================================================================
@ sub_02007C50  [arm]  addr=0x02007C50 size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 11 known site(s)
@ ======================================================================
sub_02007C50:
    .arm
    push     {r4, lr}                 @ 02007C50 10402de9
    mov      r4, r0                   @ 02007C54 0040a0e1
    bl       os_disable_irq           @ 02007C58 a5fdffeb
    mov      r1, #0xc                 @ 02007C5C 0c10a0e3
    mul      r3, r4, r1               @ 02007C60 940103e0
    add      r1, r3, #0xb8            @ 02007C64 b81083e2
    add      r2, r1, #0x4000000       @ 02007C68 012381e2
loc_02007C6C:
    ldr      r1, [r2]                 @ 02007C6C 001092e5
    tst      r1, #0x80000000          @ 02007C70 020111e3
    bne      loc_02007C6C             @ 02007C74 fcffff1a
    cmp      r4, #0                   @ 02007C78 000054e3
    bne      loc_02007CA0             @ 02007C7C 0700001a
    add      r1, r3, #0xb0            @ 02007C80 b01083e2
    add      r2, r3, #0x4000000       @ 02007C84 012383e2
    mov      r3, #0                   @ 02007C88 0030a0e3
    str      r3, [r2, #0xb0]          @ 02007C8C b03082e5
    add      r2, r1, #0x4000000       @ 02007C90 012381e2
    ldr      r1, [pc, #0xc]           @ 02007C94 0c109fe5
    str      r3, [r2, #4]             @ 02007C98 043082e5
    str      r1, [r2, #8]             @ 02007C9C 081082e5
loc_02007CA0:
    bl       os_restore_irq           @ 02007CA0 98fdffeb
    pop      {r4, pc}                 @ 02007CA4 1080bde8
    .word    0x81400001          @ 02007CA8

@ ======================================================================
@ sub_02007CAC  [arm]  addr=0x02007CAC size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 6 known site(s)
@ ======================================================================
sub_02007CAC:
    .arm
    push     {r4, lr}                 @ 02007CAC 10402de9
    mov      r4, r0                   @ 02007CB0 0040a0e1
    bl       os_disable_irq           @ 02007CB4 8efdffeb
    mov      r1, #0xc                 @ 02007CB8 0c10a0e3
    mul      r3, r4, r1               @ 02007CBC 940103e0
    add      r2, r3, #0x4000000       @ 02007CC0 012383e2
    ldr      r1, [r2, #0xb8]          @ 02007CC4 b81092e5
    cmp      r4, #0                   @ 02007CC8 000054e3
    bic      r1, r1, #0x3a000000      @ 02007CCC 3a14c1e3
    str      r1, [r2, #0xb8]          @ 02007CD0 b81082e5
    ldr      r1, [r2, #0xb8]          @ 02007CD4 b81092e5
    bic      r1, r1, #0x80000000      @ 02007CD8 0211c1e3
    str      r1, [r2, #0xb8]          @ 02007CDC b81082e5
    ldr      r1, [r2, #0xb8]          @ 02007CE0 b81092e5
    ldr      r1, [r2, #0xb8]          @ 02007CE4 b81092e5
    bne      loc_02007D08             @ 02007CE8 0600001a
    add      r1, r3, #0xb0            @ 02007CEC b01083e2
    mov      r3, #0                   @ 02007CF0 0030a0e3
    str      r3, [r2, #0xb0]          @ 02007CF4 b03082e5
    add      r2, r1, #0x4000000       @ 02007CF8 012381e2
    ldr      r1, [pc, #0xc]           @ 02007CFC 0c109fe5
    str      r3, [r2, #4]             @ 02007D00 043082e5
    str      r1, [r2, #8]             @ 02007D04 081082e5
loc_02007D08:
    bl       os_restore_irq           @ 02007D08 7efdffeb
    pop      {r4, pc}                 @ 02007D0C 1080bde8
    .word    0x81400001          @ 02007D10

@ ======================================================================
@ sub_02007D14  [arm]  addr=0x02007D14 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007CAC
@   - Called from 3 known site(s)
@ ======================================================================
sub_02007D14:
    .arm
    push     {r3, lr}                 @ 02007D14 08402de9
    mov      r0, #0                   @ 02007D18 0000a0e3
    bl       sub_02007CAC             @ 02007D1C e2ffffeb
    mov      r0, #1                   @ 02007D20 0100a0e3
    bl       sub_02007CAC             @ 02007D24 e0ffffeb
    mov      r0, #2                   @ 02007D28 0200a0e3
    bl       sub_02007CAC             @ 02007D2C deffffeb
    mov      r0, #3                   @ 02007D30 0300a0e3
    bl       sub_02007CAC             @ 02007D34 dcffffeb
    pop      {r3, pc}                 @ 02007D38 0880bde8

@ ======================================================================
@ sub_02007D3C  [arm]  addr=0x02007D3C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02007D3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02007D3C f8402de9
    mov      r5, r0                   @ 02007D40 0050a0e1
    mov      r4, r1                   @ 02007D44 0140a0e1
    mov      r7, #0                   @ 02007D48 0070a0e3
    mov      r6, #0xc                 @ 02007D4C 0c60a0e3

@ ======================================================================
@ cache_mpu_02007D50  [arm]  addr=0x02007D50 size=0x78  category=cache_mpu (inferred)
@   - Uses multiply instructions
@   - Calls: cache_mpu_020076A4, cache_mpu_02007D50
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02007D50:
    .arm
    cmp      r7, r5                   @ 02007D50 050057e1
    beq      loc_02007DB8             @ 02007D54 1700000a
    mul      r0, r7, r6               @ 02007D58 970600e0
    add      r0, r0, #0x4000000       @ 02007D5C 010380e2
    ldr      r0, [r0, #0xb8]          @ 02007D60 b80090e5
    tst      r0, #0x80000000          @ 02007D64 020110e3
    andne    r0, r0, #0x38000000      @ 02007D68 0e030012
    cmpne    r0, r4                   @ 02007D6C 04005011
    beq      loc_02007DB8             @ 02007D70 1000000a
    cmp      r0, #0x8000000           @ 02007D74 020350e3
    bne      loc_02007D84             @ 02007D78 0100001a
    cmp      r4, #0x10000000          @ 02007D7C 010254e3
    beq      loc_02007DB8             @ 02007D80 0c00000a
loc_02007D84:
    cmp      r0, #0x10000000          @ 02007D84 010250e3
    bne      loc_02007D94             @ 02007D88 0100001a
    cmp      r4, #0x8000000           @ 02007D8C 020354e3
    beq      loc_02007DB8             @ 02007D90 0800000a
loc_02007D94:
    cmp      r0, #0x18000000          @ 02007D94 060350e3
    cmpne    r0, #0x20000000          @ 02007D98 02025013
    cmpne    r0, #0x28000000          @ 02007D9C 0a035013
    cmpne    r0, #0x30000000          @ 02007DA0 03025013
    cmpne    r0, #0x38000000          @ 02007DA4 0e035013
    cmpne    r0, #0x8000000           @ 02007DA8 02035013
    cmpne    r0, #0x10000000          @ 02007DAC 01025013
    bne      loc_02007DB8             @ 02007DB0 0000001a
    bl       cache_mpu_020076A4       @ 02007DB4 3afeffeb
loc_02007DB8:
    add      r7, r7, #1               @ 02007DB8 017087e2
    cmp      r7, #3                   @ 02007DBC 030057e3
    blt      cache_mpu_02007D50       @ 02007DC0 e2ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 02007DC4 f880bde8

@ ======================================================================
@ cache_mpu_02007DC8  [arm]  addr=0x02007DC8 size=0x54  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4
@   - Called from 5 known site(s)
@ ======================================================================
cache_mpu_02007DC8:
    .arm
    push     {r3, lr}                 @ 02007DC8 08402de9
    cmp      r0, #0                   @ 02007DCC 000050e3
    popne    {r3, pc}                 @ 02007DD0 0880bd18
    cmp      r3, #0                   @ 02007DD4 000053e3
    and      ip, r1, #0xff000000      @ 02007DD8 ffc401e2
    beq      loc_02007DEC             @ 02007DDC 0200000a
    cmp      r3, #0x800000            @ 02007DE0 020553e3
    subeq    r1, r1, r2               @ 02007DE4 02104100
    b        loc_02007DF0             @ 02007DE8 000000ea
loc_02007DEC:
    add      r1, r1, r2               @ 02007DEC 021081e0
loc_02007DF0:
    cmp      ip, #0x4000000           @ 02007DF0 01035ce3
    and      r0, r1, #0xff000000      @ 02007DF4 ff0401e2
    beq      loc_02007E14             @ 02007DF8 0500000a
    cmp      ip, #0x8000000           @ 02007DFC 02035ce3
    bhs      loc_02007E14             @ 02007E00 0300002a
    cmp      r0, #0x4000000           @ 02007E04 010350e3
    beq      loc_02007E14             @ 02007E08 0100000a
    cmp      r0, #0x8000000           @ 02007E0C 020350e3
    poplo    {r3, pc}                 @ 02007E10 0880bd38
loc_02007E14:
    bl       cache_mpu_020076A4       @ 02007E14 22feffeb
    pop      {r3, pc}                 @ 02007E18 0880bde8

@ ======================================================================
@ cache_mpu_02007E1C  [arm]  addr=0x02007E1C size=0x74  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02007D3C, cache_mpu_02007DC8, sub_02007C50
@   - Called from 2 known site(s)
@ ======================================================================
cache_mpu_02007E1C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02007E1C f8412de9
    sub      sp, sp, #4               @ 02007E20 04d04de2
    mov      r7, r1                   @ 02007E24 0170a0e1
    mov      r1, #0x10000000          @ 02007E28 0112a0e3
    mov      r8, r0                   @ 02007E2C 0080a0e1
    mov      r6, r2                   @ 02007E30 0260a0e1
    mov      r5, r3                   @ 02007E34 0350a0e1
    bl       sub_02007D3C             @ 02007E38 bfffffeb
    mov      r4, #0                   @ 02007E3C 0040a0e3
    mov      r0, r8                   @ 02007E40 0800a0e1
    mov      r1, r7                   @ 02007E44 0710a0e1
    mov      r2, r5                   @ 02007E48 0520a0e1
    mov      r3, r4                   @ 02007E4C 0430a0e1
    bl       cache_mpu_02007DC8       @ 02007E50 dcffffeb
    cmp      r5, #0                   @ 02007E54 000055e3
    addeq    sp, sp, #4               @ 02007E58 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02007E5C f881bd08
    mov      r0, r8                   @ 02007E60 0800a0e1
    bl       sub_02007C50             @ 02007E64 79ffffeb
    ldr      r3, [pc, #0x1c]          @ 02007E68 1c309fe5
    mov      r0, r8                   @ 02007E6C 0800a0e1
    mov      r1, r7                   @ 02007E70 0710a0e1
    mov      r2, r6                   @ 02007E74 0620a0e1
    orr      r3, r3, r5, lsr #1       @ 02007E78 a53083e1
    str      r4, [sp]                 @ 02007E7C 00408de5
    bl       #0x1ff8458               @ 02007E80 74c1ffeb
    add      sp, sp, #4               @ 02007E84 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02007E88 f881bde8
    .word    0x92600000          @ 02007E8C

@ ======================================================================
@ sub_02007E90  [arm]  addr=0x02007E90 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 48 known site(s)
@ ======================================================================
sub_02007E90:
    .arm
    mov      r3, #0                   @ 02007E90 0030a0e3

@ ======================================================================
@ sub_02007E94  [arm]  addr=0x02007E94 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007E94:
    .arm
    cmp      r3, r2                   @ 02007E94 020053e1
    strhlt   r0, [r1, r3]             @ 02007E98 b30081b1
    addlt    r3, r3, #2               @ 02007E9C 023083b2
    blt      sub_02007E94             @ 02007EA0 fbffffba
    bx       lr                       @ 02007EA4 1eff2fe1

@ ======================================================================
@ sub_02007EA8  [arm]  addr=0x02007EA8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 44 known site(s)
@ ======================================================================
sub_02007EA8:
    .arm
    mov      ip, #0                   @ 02007EA8 00c0a0e3

@ ======================================================================
@ sub_02007EAC  [arm]  addr=0x02007EAC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007EAC:
    .arm
    cmp      ip, r2                   @ 02007EAC 02005ce1
    ldrhlt   r3, [r0, ip]             @ 02007EB0 bc3090b1
    strhlt   r3, [r1, ip]             @ 02007EB4 bc3081b1
    addlt    ip, ip, #2               @ 02007EB8 02c08cb2
    blt      sub_02007EAC             @ 02007EBC faffffba
    bx       lr                       @ 02007EC0 1eff2fe1

@ ======================================================================
@ sub_02007EC4  [arm]  addr=0x02007EC4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 25 known site(s)
@ ======================================================================
sub_02007EC4:
    .arm
    add      ip, r1, r2               @ 02007EC4 02c081e0

@ ======================================================================
@ sub_02007EC8  [arm]  addr=0x02007EC8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007EC8:
    .arm
    cmp      r1, ip                   @ 02007EC8 0c0051e1
    stmlt    r1!, {r0}                @ 02007ECC 0100a1b8
    blt      sub_02007EC8             @ 02007ED0 fcffffba
    bx       lr                       @ 02007ED4 1eff2fe1

@ ======================================================================
@ sub_02007ED8  [arm]  addr=0x02007ED8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 31 known site(s)
@ ======================================================================
sub_02007ED8:
    .arm
    add      ip, r1, r2               @ 02007ED8 02c081e0

@ ======================================================================
@ sub_02007EDC  [arm]  addr=0x02007EDC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007EDC:
    .arm
    cmp      r1, ip                   @ 02007EDC 0c0051e1
    ldmlt    r0!, {r2}                @ 02007EE0 0400b0b8
    stmlt    r1!, {r2}                @ 02007EE4 0400a1b8
    blt      sub_02007EDC             @ 02007EE8 fbffffba
    bx       lr                       @ 02007EEC 1eff2fe1

@ ======================================================================
@ sub_02007EF0  [arm]  addr=0x02007EF0 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 14 known site(s)
@ ======================================================================
sub_02007EF0:
    .arm
    push     {r4, r5, r6, r7, r8, sb} @ 02007EF0 f0032de9
    add      sb, r1, r2               @ 02007EF4 029081e0
    lsr      ip, r2, #5               @ 02007EF8 a2c2a0e1
    add      ip, r1, ip, lsl #5       @ 02007EFC 8cc281e0
    mov      r2, r0                   @ 02007F00 0020a0e1
    mov      r3, r2                   @ 02007F04 0230a0e1
    mov      r4, r2                   @ 02007F08 0240a0e1
    mov      r5, r2                   @ 02007F0C 0250a0e1
    mov      r6, r2                   @ 02007F10 0260a0e1
    mov      r7, r2                   @ 02007F14 0270a0e1
    mov      r8, r2                   @ 02007F18 0280a0e1

@ ======================================================================
@ sub_02007F1C  [arm]  addr=0x02007F1C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007F1C:
    .arm
    cmp      r1, ip                   @ 02007F1C 0c0051e1
    stmlt    r1!, {r0, r2, r3, r4, r5, r6, r7, r8} @ 02007F20 fd01a1b8
    blt      sub_02007F1C             @ 02007F24 fcffffba

@ ======================================================================
@ sub_02007F28  [arm]  addr=0x02007F28 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007F28:
    .arm
    cmp      r1, sb                   @ 02007F28 090051e1
    stmlt    r1!, {r0}                @ 02007F2C 0100a1b8
    blt      sub_02007F28             @ 02007F30 fcffffba
    pop      {r4, r5, r6, r7, r8, sb} @ 02007F34 f003bde8
    bx       lr                       @ 02007F38 1eff2fe1

@ ======================================================================
@ sub_02007F3C  [arm]  addr=0x02007F3C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02007F3C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl} @ 02007F3C f0072de9
    add      sl, r1, r2               @ 02007F40 02a081e0
    lsr      ip, r2, #5               @ 02007F44 a2c2a0e1
    add      ip, r1, ip, lsl #5       @ 02007F48 8cc281e0

@ ======================================================================
@ sub_02007F4C  [arm]  addr=0x02007F4C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007F4C:
    .arm
    cmp      r1, ip                   @ 02007F4C 0c0051e1
    ldmlt    r0!, {r2, r3, r4, r5, r6, r7, r8, sb} @ 02007F50 fc03b0b8
    stmlt    r1!, {r2, r3, r4, r5, r6, r7, r8, sb} @ 02007F54 fc03a1b8
    blt      sub_02007F4C             @ 02007F58 fbffffba

@ ======================================================================
@ sub_02007F5C  [arm]  addr=0x02007F5C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007F5C:
    .arm
    cmp      r1, sl                   @ 02007F5C 0a0051e1
    ldmlt    r0!, {r2}                @ 02007F60 0400b0b8
    stmlt    r1!, {r2}                @ 02007F64 0400a1b8
    blt      sub_02007F5C             @ 02007F68 fbffffba
    pop      {r4, r5, r6, r7, r8, sb, sl} @ 02007F6C f007bde8
    bx       lr                       @ 02007F70 1eff2fe1

@ ======================================================================
@ sub_02007F74  [arm]  addr=0x02007F74 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007F74:
    .arm
    ldm      r0!, {r2, r3, ip}        @ 02007F74 0c10b0e8
    stm      r1!, {r2, r3, ip}        @ 02007F78 0c10a1e8
    ldm      r0!, {r2}                @ 02007F7C 0400b0e8
    stm      r1!, {r2}                @ 02007F80 0400a1e8
    bx       lr                       @ 02007F84 1eff2fe1

@ ======================================================================
@ mi_cpu_fill8  [arm]  addr=0x02007F88 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007FFC
@   - Called from 219 known site(s)
@ ======================================================================
mi_cpu_fill8:
    .arm
    cmp      r2, #0                   @ 02007F88 000052e3
    bxeq     lr                       @ 02007F8C 1eff2f01
    tst      r0, #1                   @ 02007F90 010010e3
    beq      loc_02007FB4             @ 02007F94 0600000a
    ldrh     ip, [r0, #-1]            @ 02007F98 b1c050e1
    and      ip, ip, #0xff            @ 02007F9C ffc00ce2
    orr      r3, ip, r1, lsl #8       @ 02007FA0 01348ce1
    strh     r3, [r0, #-1]            @ 02007FA4 b13040e1
    add      r0, r0, #1               @ 02007FA8 010080e2
    subs     r2, r2, #1               @ 02007FAC 012052e2
    bxeq     lr                       @ 02007FB0 1eff2f01
loc_02007FB4:
    cmp      r2, #2                   @ 02007FB4 020052e3
    blo      sub_02007FFC             @ 02007FB8 0f00003a
    orr      r1, r1, r1, lsl #8       @ 02007FBC 011481e1
    tst      r0, #2                   @ 02007FC0 020010e3
    beq      loc_02007FD4             @ 02007FC4 0200000a
    strh     r1, [r0], #2             @ 02007FC8 b210c0e0
    subs     r2, r2, #2               @ 02007FCC 022052e2
    bxeq     lr                       @ 02007FD0 1eff2f01
loc_02007FD4:
    orr      r1, r1, r1, lsl #16      @ 02007FD4 011881e1
    bics     r3, r2, #3               @ 02007FD8 0330d2e3
    beq      loc_02007FF4             @ 02007FDC 0400000a
    sub      r2, r2, r3               @ 02007FE0 032042e0
    add      ip, r3, r0               @ 02007FE4 00c083e0

@ ======================================================================
@ sub_02007FE8  [arm]  addr=0x02007FE8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007FE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007FE8:
    .arm
    str      r1, [r0], #4             @ 02007FE8 041080e4
    cmp      r0, ip                   @ 02007FEC 0c0050e1
    blo      sub_02007FE8             @ 02007FF0 fcffff3a
loc_02007FF4:
    tst      r2, #2                   @ 02007FF4 020012e3
    strhne   r1, [r0], #2             @ 02007FF8 b210c010

@ ======================================================================
@ sub_02007FFC  [arm]  addr=0x02007FFC size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02007FFC:
    .arm
    tst      r2, #1                   @ 02007FFC 010012e3
    bxeq     lr                       @ 02008000 1eff2f01
    ldrh     r3, [r0]                 @ 02008004 b030d0e1
    and      r3, r3, #0xff00          @ 02008008 ff3c03e2
    and      r1, r1, #0xff            @ 0200800C ff1001e2
    orr      r1, r1, r3               @ 02008010 031081e1
    strh     r1, [r0]                 @ 02008014 b010c0e1
    bx       lr                       @ 02008018 1eff2fe1

@ ======================================================================
@ sub_0200801C  [arm]  addr=0x0200801C size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: sub_020080C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200801C:
    .arm
    cmp      r2, #0                   @ 0200801C 000052e3
    bxeq     lr                       @ 02008020 1eff2f01
    cmp      r2, #8                   @ 02008024 080052e3
    bgt      loc_0200805C             @ 02008028 0b0000ca
    rsb      r3, r2, #8               @ 0200802C 083062e2
    add      pc, pc, r3, lsl #2       @ 02008030 03f18fe0
    .word    0xE1A00000          @ 02008034
    .word    0xE4C01001          @ 02008038
    .word    0xE4C01001          @ 0200803C
    .word    0xE4C01001          @ 02008040
    .word    0xE4C01001          @ 02008044
    .word    0xE4C01001          @ 02008048
    .word    0xE4C01001          @ 0200804C
    .word    0xE4C01001          @ 02008050
    .word    0xE4C01001          @ 02008054
    .word    0xE12FFF1E          @ 02008058
loc_0200805C:
    orr      r1, r1, r1, lsl #8       @ 0200805C 011481e1
    orr      r1, r1, r1, lsl #16      @ 02008060 011881e1
    tst      r0, #1                   @ 02008064 010010e3
    subne    r2, r2, #1               @ 02008068 01204212
    strbne   r1, [r0], #1             @ 0200806C 0110c014
    tst      r0, #2                   @ 02008070 020010e3
    subne    r2, r2, #2               @ 02008074 02204212
    strhne   r1, [r0], #2             @ 02008078 b210c010
    tst      r0, #4                   @ 0200807C 040010e3
    subne    r2, r2, #4               @ 02008080 04204212
    strne    r1, [r0], #4             @ 02008084 04108014
    cmp      r2, #0x20                @ 02008088 200052e3
    blt      sub_020080C8             @ 0200808C 0d0000ba
    push     {r4, r5, r6, r7, r8, sb, sl} @ 02008090 f0072de9
    mov      r4, r1                   @ 02008094 0140a0e1
    mov      r5, r1                   @ 02008098 0150a0e1
    mov      r6, r1                   @ 0200809C 0160a0e1
    mov      r7, r1                   @ 020080A0 0170a0e1
    mov      r8, r1                   @ 020080A4 0180a0e1
    mov      sb, r1                   @ 020080A8 0190a0e1
    mov      sl, r1                   @ 020080AC 01a0a0e1
    subs     r2, r2, #0x20            @ 020080B0 202052e2
loc_020080B4:
    stmge    r0!, {r1, r4, r5, r6, r7, r8, sb, sl} @ 020080B4 f207a0a8
    subsge   r2, r2, #0x20            @ 020080B8 202052a2
    bge      loc_020080B4             @ 020080BC fcffffaa
    add      r2, r2, #0x20            @ 020080C0 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl} @ 020080C4 f007bde8

@ ======================================================================
@ sub_020080C8  [arm]  addr=0x020080C8 size=0x1C  category=unknown
@   - Contains a loop
@   - Calls: sub_020080E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020080C8:
    .arm
    cmp      r2, #4                   @ 020080C8 040052e3
    blt      sub_020080E4             @ 020080CC 040000ba
    subs     r2, r2, #4               @ 020080D0 042052e2
loc_020080D4:
    strge    r1, [r0], #4             @ 020080D4 041080a4
    subs     r2, r2, #4               @ 020080D8 042052e2
    bge      loc_020080D4             @ 020080DC fcffffaa
    add      r2, r2, #4               @ 020080E0 042082e2

@ ======================================================================
@ sub_020080E4  [arm]  addr=0x020080E4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020080E4:
    .arm
    subs     r2, r2, #1               @ 020080E4 012052e2
    strbge   r1, [r0], #1             @ 020080E8 0110c0a4
    subsge   r2, r2, #1               @ 020080EC 012052a2
    strbge   r1, [r0], #1             @ 020080F0 0110c0a4
    subsge   r2, r2, #1               @ 020080F4 012052a2
    strbge   r1, [r0], #1             @ 020080F8 0110c0a4
    bx       lr                       @ 020080FC 1eff2fe1

@ ======================================================================
@ mi_cpu_copy8  [arm]  addr=0x02008100 size=0x78  category=unknown
@   - Contains a loop
@   - Calls: sub_02008178
@   - Called from 140 known site(s)
@ ======================================================================
mi_cpu_copy8:
    .arm
    cmp      r2, #0                   @ 02008100 000052e3
    bxeq     lr                       @ 02008104 1eff2f01
    tst      r1, #1                   @ 02008108 010011e3
    beq      loc_02008140             @ 0200810C 0b00000a
    ldrh     ip, [r1, #-1]            @ 02008110 b1c051e1
    and      ip, ip, #0xff            @ 02008114 ffc00ce2
    tst      r0, #1                   @ 02008118 010010e3
    ldrhne   r3, [r0, #-1]            @ 0200811C b1305011
    lsrne    r3, r3, #8               @ 02008120 2334a011
    ldrheq   r3, [r0]                 @ 02008124 b030d001
    orr      r3, ip, r3, lsl #8       @ 02008128 03348ce1
    strh     r3, [r1, #-1]            @ 0200812C b13041e1
    add      r0, r0, #1               @ 02008130 010080e2
    add      r1, r1, #1               @ 02008134 011081e2
    subs     r2, r2, #1               @ 02008138 012052e2
    bxeq     lr                       @ 0200813C 1eff2f01
loc_02008140:
    eor      ip, r1, r0               @ 02008140 00c021e0
    tst      ip, #1                   @ 02008144 01001ce3
    beq      loc_02008194             @ 02008148 1100000a
    bic      r0, r0, #1               @ 0200814C 0100c0e3
    ldrh     ip, [r0], #2             @ 02008150 b2c0d0e0
    lsr      r3, ip, #8               @ 02008154 2c34a0e1
    subs     r2, r2, #2               @ 02008158 022052e2
    blo      sub_02008178             @ 0200815C 0500003a
loc_02008160:
    ldrh     ip, [r0], #2             @ 02008160 b2c0d0e0
    orr      ip, r3, ip, lsl #8       @ 02008164 0cc483e1
    strh     ip, [r1], #2             @ 02008168 b2c0c1e0
    lsr      r3, ip, #0x10            @ 0200816C 2c38a0e1
    subs     r2, r2, #2               @ 02008170 022052e2
    bhs      loc_02008160             @ 02008174 f9ffff2a

@ ======================================================================
@ sub_02008178  [arm]  addr=0x02008178 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008178:
    .arm
    tst      r2, #1                   @ 02008178 010012e3
    bxeq     lr                       @ 0200817C 1eff2f01
    ldrh     ip, [r1]                 @ 02008180 b0c0d1e1
    and      ip, ip, #0xff00          @ 02008184 ffcc0ce2
    orr      ip, ip, r3               @ 02008188 03c08ce1
    strh     ip, [r1]                 @ 0200818C b0c0c1e1
    bx       lr                       @ 02008190 1eff2fe1
loc_02008194:
    tst      ip, #2                   @ 02008194 02001ce3
    beq      loc_020081C0             @ 02008198 0800000a
    bics     r3, r2, #1               @ 0200819C 0130d2e3
    beq      sub_0200820C             @ 020081A0 1900000a
    sub      r2, r2, r3               @ 020081A4 032042e0
    add      ip, r3, r1               @ 020081A8 01c083e0

@ ======================================================================
@ sub_020081AC  [arm]  addr=0x020081AC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020081AC, sub_0200820C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020081AC:
    .arm
    ldrh     r3, [r0], #2             @ 020081AC b230d0e0
    strh     r3, [r1], #2             @ 020081B0 b230c1e0
    cmp      r1, ip                   @ 020081B4 0c0051e1
    blo      sub_020081AC             @ 020081B8 fbffff3a
    b        sub_0200820C             @ 020081BC 120000ea
loc_020081C0:
    cmp      r2, #2                   @ 020081C0 020052e3
    blo      sub_0200820C             @ 020081C4 1000003a
    tst      r1, #2                   @ 020081C8 020011e3
    beq      loc_020081E0             @ 020081CC 0300000a
    ldrh     r3, [r0], #2             @ 020081D0 b230d0e0
    strh     r3, [r1], #2             @ 020081D4 b230c1e0
    subs     r2, r2, #2               @ 020081D8 022052e2
    bxeq     lr                       @ 020081DC 1eff2f01
loc_020081E0:
    bics     r3, r2, #3               @ 020081E0 0330d2e3
    beq      loc_02008200             @ 020081E4 0500000a
    sub      r2, r2, r3               @ 020081E8 032042e0
    add      ip, r3, r1               @ 020081EC 01c083e0

@ ======================================================================
@ sub_020081F0  [arm]  addr=0x020081F0 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020081F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020081F0:
    .arm
    ldr      r3, [r0], #4             @ 020081F0 043090e4
    str      r3, [r1], #4             @ 020081F4 043081e4
    cmp      r1, ip                   @ 020081F8 0c0051e1
    blo      sub_020081F0             @ 020081FC fbffff3a
loc_02008200:
    tst      r2, #2                   @ 02008200 020012e3
    ldrhne   r3, [r0], #2             @ 02008204 b230d010
    strhne   r3, [r1], #2             @ 02008208 b230c110

@ ======================================================================
@ sub_0200820C  [arm]  addr=0x0200820C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200820C:
    .arm
    tst      r2, #1                   @ 0200820C 010012e3
    bxeq     lr                       @ 02008210 1eff2f01
    ldrh     r2, [r1]                 @ 02008214 b020d1e1
    ldrh     r0, [r0]                 @ 02008218 b000d0e1
    and      r2, r2, #0xff00          @ 0200821C ff2c02e2
    and      r0, r0, #0xff            @ 02008220 ff0000e2
    orr      r0, r2, r0               @ 02008224 000082e1
    strh     r0, [r1]                 @ 02008228 b000c1e1
    bx       lr                       @ 0200822C 1eff2fe1

@ ======================================================================
@ sub_02008230  [arm]  addr=0x02008230 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008230:
    .arm
    add      ip, r0, r2               @ 02008230 02c080e0
    cmp      r0, ip                   @ 02008234 0c0050e1
    bhs      loc_02008258             @ 02008238 0600002a

@ ======================================================================
@ sub_0200823C  [arm]  addr=0x0200823C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200823C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200823C:
    .arm
    ldrb     r3, [r0], #1             @ 0200823C 0130d0e4
    ldrb     r2, [r1], #1             @ 02008240 0120d1e4
    subs     r2, r3, r2               @ 02008244 022053e0
    movne    r0, r2                   @ 02008248 0200a011
    bxne     lr                       @ 0200824C 1eff2f11
    cmp      r0, ip                   @ 02008250 0c0050e1
    blo      sub_0200823C             @ 02008254 f8ffff3a
loc_02008258:
    mov      r0, #0                   @ 02008258 0000a0e3
    bx       lr                       @ 0200825C 1eff2fe1

@ ======================================================================
@ sub_02008260  [arm]  addr=0x02008260 size=0xA4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 24 known site(s)
@ ======================================================================
sub_02008260:
    .arm
    cmp      r2, #8                   @ 02008260 080052e3
    bgt      loc_020082B8             @ 02008264 130000ca
    rsb      r3, r2, #8               @ 02008268 083062e2
    add      pc, pc, r3, lsl #3       @ 0200826C 83f18fe0
    .word    0xE1A00000          @ 02008270
    .word    0xE4D03001          @ 02008274
    .word    0xE4C13001          @ 02008278
    .word    0xE4D03001          @ 0200827C
    .word    0xE4C13001          @ 02008280
    .word    0xE4D03001          @ 02008284
    .word    0xE4C13001          @ 02008288
    .word    0xE4D03001          @ 0200828C
    .word    0xE4C13001          @ 02008290
    .word    0xE4D03001          @ 02008294
    .word    0xE4C13001          @ 02008298
    .word    0xE4D03001          @ 0200829C
    .word    0xE4C13001          @ 020082A0
    .word    0xE4D03001          @ 020082A4
    .word    0xE4C13001          @ 020082A8
    .word    0xE4D03001          @ 020082AC
    .word    0xE4C13001          @ 020082B0
    .word    0xE12FFF1E          @ 020082B4
loc_020082B8:
    tst      r0, #1                   @ 020082B8 010010e3
    subne    r2, r2, #1               @ 020082BC 01204212
    ldrbne   r3, [r0], #1             @ 020082C0 0130d014
    strbne   r3, [r1], #1             @ 020082C4 0130c114
    tst      r0, #2                   @ 020082C8 020010e3
    subne    r2, r2, #2               @ 020082CC 02204212
    ldrbne   r3, [r0], #1             @ 020082D0 0130d014
    strbne   r3, [r1], #1             @ 020082D4 0130c114
    ldrbne   r3, [r0], #1             @ 020082D8 0130d014
    strbne   r3, [r1], #1             @ 020082DC 0130c114
    and      r3, r1, #3               @ 020082E0 033001e2
    bic      r1, r1, #3               @ 020082E4 0310c1e3
    cmp      r3, #0                   @ 020082E8 000053e3
    beq      memcpy_02008304          @ 020082EC 0400000a
    cmp      r3, #1                   @ 020082F0 010053e3
    beq      loc_02008340             @ 020082F4 1100000a
    cmp      r3, #2                   @ 020082F8 020053e3
    beq      loc_020083D8             @ 020082FC 3500000a
    b        loc_02008470             @ 02008300 5a0000ea

@ ======================================================================
@ memcpy_02008304  [arm]  addr=0x02008304 size=0x48  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_02008304:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008304 f0472de9
    subs     r2, r2, #0x20            @ 02008308 202052e2
loc_0200830C:
    ldmge    r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200830C f047b0a8
    stmge    r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008310 f047a1a8
    subsge   r2, r2, #0x20            @ 02008314 202052a2
    bge      loc_0200830C             @ 02008318 fbffffaa
    add      r2, r2, #0x20            @ 0200831C 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008320 f047bde8
    subs     r2, r2, #4               @ 02008324 042052e2
loc_02008328:
    ldrge    r3, [r0], #4             @ 02008328 043090a4
    strge    r3, [r1], #4             @ 0200832C 043081a4
    subsge   r2, r2, #4               @ 02008330 042052a2
    bge      loc_02008328             @ 02008334 fbffffaa
    add      r2, r2, #4               @ 02008338 042082e2
    b        loc_02008508             @ 0200833C 710000ea
loc_02008340:
    ldr      ip, [r1]                 @ 02008340 00c091e5
    lsl      ip, ip, #0x18            @ 02008344 0ccca0e1
    lsr      ip, ip, #0x18            @ 02008348 2ccca0e1

@ ======================================================================
@ memcpy_0200834C  [arm]  addr=0x0200834C size=0x98  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_0200834C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200834C f0472de9
    subs     r2, r2, #0x20            @ 02008350 202052e2
loc_02008354:
    ldmge    r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008354 f047b0a8
    lsrge    r3, r4, #0x18            @ 02008358 243ca0a1
    orrge    r4, ip, r4, lsl #8       @ 0200835C 04448ca1
    lsrge    ip, r5, #0x18            @ 02008360 25cca0a1
    orrge    r5, r3, r5, lsl #8       @ 02008364 055483a1
    lsrge    r3, r6, #0x18            @ 02008368 263ca0a1
    orrge    r6, ip, r6, lsl #8       @ 0200836C 06648ca1
    lsrge    ip, r7, #0x18            @ 02008370 27cca0a1
    orrge    r7, r3, r7, lsl #8       @ 02008374 077483a1
    lsrge    r3, r8, #0x18            @ 02008378 283ca0a1
    orrge    r8, ip, r8, lsl #8       @ 0200837C 08848ca1
    lsrge    ip, sb, #0x18            @ 02008380 29cca0a1
    orrge    sb, r3, sb, lsl #8       @ 02008384 099483a1
    lsrge    r3, sl, #0x18            @ 02008388 2a3ca0a1
    orrge    sl, ip, sl, lsl #8       @ 0200838C 0aa48ca1
    lsrge    ip, lr, #0x18            @ 02008390 2ecca0a1
    orrge    lr, r3, lr, lsl #8       @ 02008394 0ee483a1
    stmge    r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008398 f047a1a8
    subsge   r2, r2, #0x20            @ 0200839C 202052a2
    bge      loc_02008354             @ 020083A0 ebffffaa
    add      r2, r2, #0x20            @ 020083A4 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020083A8 f047bde8
    subs     r2, r2, #4               @ 020083AC 042052e2
loc_020083B0:
    ldrge    r3, [r0], #4             @ 020083B0 043090a4
    orrge    ip, ip, r3, lsl #8       @ 020083B4 03c48ca1
    strge    ip, [r1], #4             @ 020083B8 04c081a4
    lsrge    ip, r3, #0x18            @ 020083BC 23cca0a1
    subsge   r2, r2, #4               @ 020083C0 042052a2
    bge      loc_020083B0             @ 020083C4 f9ffffaa
    add      r2, r2, #4               @ 020083C8 042082e2
    sub      r0, r0, #1               @ 020083CC 010040e2
    add      r2, r2, #1               @ 020083D0 012082e2
    b        loc_02008508             @ 020083D4 4b0000ea
loc_020083D8:
    ldr      ip, [r1]                 @ 020083D8 00c091e5
    lsl      ip, ip, #0x10            @ 020083DC 0cc8a0e1
    lsr      ip, ip, #0x10            @ 020083E0 2cc8a0e1

@ ======================================================================
@ memcpy_020083E4  [arm]  addr=0x020083E4 size=0x98  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_020083E4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020083E4 f0472de9
    subs     r2, r2, #0x20            @ 020083E8 202052e2
loc_020083EC:
    ldmge    r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 020083EC f047b0a8
    lsrge    r3, r4, #0x10            @ 020083F0 2438a0a1
    orrge    r4, ip, r4, lsl #16      @ 020083F4 04488ca1
    lsrge    ip, r5, #0x10            @ 020083F8 25c8a0a1
    orrge    r5, r3, r5, lsl #16      @ 020083FC 055883a1
    lsrge    r3, r6, #0x10            @ 02008400 2638a0a1
    orrge    r6, ip, r6, lsl #16      @ 02008404 06688ca1
    lsrge    ip, r7, #0x10            @ 02008408 27c8a0a1
    orrge    r7, r3, r7, lsl #16      @ 0200840C 077883a1
    lsrge    r3, r8, #0x10            @ 02008410 2838a0a1
    orrge    r8, ip, r8, lsl #16      @ 02008414 08888ca1
    lsrge    ip, sb, #0x10            @ 02008418 29c8a0a1
    orrge    sb, r3, sb, lsl #16      @ 0200841C 099883a1
    lsrge    r3, sl, #0x10            @ 02008420 2a38a0a1
    orrge    sl, ip, sl, lsl #16      @ 02008424 0aa88ca1
    lsrge    ip, lr, #0x10            @ 02008428 2ec8a0a1
    orrge    lr, r3, lr, lsl #16      @ 0200842C 0ee883a1
    stmge    r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008430 f047a1a8
    subsge   r2, r2, #0x20            @ 02008434 202052a2
    bge      loc_020083EC             @ 02008438 ebffffaa
    add      r2, r2, #0x20            @ 0200843C 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008440 f047bde8
    subs     r2, r2, #4               @ 02008444 042052e2
loc_02008448:
    ldrge    r3, [r0], #4             @ 02008448 043090a4
    orrge    ip, ip, r3, lsl #16      @ 0200844C 03c88ca1
    strge    ip, [r1], #4             @ 02008450 04c081a4
    lsrge    ip, r3, #0x10            @ 02008454 23c8a0a1
    subsge   r2, r2, #4               @ 02008458 042052a2
    bge      loc_02008448             @ 0200845C f9ffffaa
    add      r2, r2, #4               @ 02008460 042082e2
    sub      r0, r0, #2               @ 02008464 020040e2
    add      r2, r2, #2               @ 02008468 022082e2
    b        loc_02008508             @ 0200846C 250000ea
loc_02008470:
    ldr      ip, [r1]                 @ 02008470 00c091e5
    lsl      ip, ip, #8               @ 02008474 0cc4a0e1
    lsr      ip, ip, #8               @ 02008478 2cc4a0e1

@ ======================================================================
@ sub_0200847C  [arm]  addr=0x0200847C size=0xD4  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_0200847C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200847C f0472de9
    subs     r2, r2, #0x20            @ 02008480 202052e2
loc_02008484:
    ldmge    r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008484 f047b0a8
    lsrge    r3, r4, #8               @ 02008488 2434a0a1
    orrge    r4, ip, r4, lsl #24      @ 0200848C 044c8ca1
    lsrge    ip, r5, #8               @ 02008490 25c4a0a1
    orrge    r5, r3, r5, lsl #24      @ 02008494 055c83a1
    lsrge    r3, r6, #8               @ 02008498 2634a0a1
    orrge    r6, ip, r6, lsl #24      @ 0200849C 066c8ca1
    lsrge    ip, r7, #8               @ 020084A0 27c4a0a1
    orrge    r7, r3, r7, lsl #24      @ 020084A4 077c83a1
    lsrge    r3, r8, #8               @ 020084A8 2834a0a1
    orrge    r8, ip, r8, lsl #24      @ 020084AC 088c8ca1
    lsrge    ip, sb, #8               @ 020084B0 29c4a0a1
    orrge    sb, r3, sb, lsl #24      @ 020084B4 099c83a1
    lsrge    r3, sl, #8               @ 020084B8 2a34a0a1
    orrge    sl, ip, sl, lsl #24      @ 020084BC 0aac8ca1
    lsrge    ip, lr, #8               @ 020084C0 2ec4a0a1
    orrge    lr, r3, lr, lsl #24      @ 020084C4 0eec83a1
    stmge    r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 020084C8 f047a1a8
    subsge   r2, r2, #0x20            @ 020084CC 202052a2
    bge      loc_02008484             @ 020084D0 ebffffaa
    add      r2, r2, #0x20            @ 020084D4 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020084D8 f047bde8
    subs     r2, r2, #4               @ 020084DC 042052e2
loc_020084E0:
    ldrge    r3, [r0], #4             @ 020084E0 043090a4
    orrge    ip, ip, r3, lsl #24      @ 020084E4 03cc8ca1
    strge    ip, [r1], #4             @ 020084E8 04c081a4
    lsrge    ip, r3, #8               @ 020084EC 23c4a0a1
    subsge   r2, r2, #4               @ 020084F0 042052a2
    bge      loc_020084E0             @ 020084F4 f9ffffaa
    add      r2, r2, #4               @ 020084F8 042082e2
    sub      r0, r0, #3               @ 020084FC 030040e2
    add      r2, r2, #3               @ 02008500 032082e2
    b        loc_02008508             @ 02008504 ffffffea
loc_02008508:
    tst      r2, #4                   @ 02008508 040012e3
    ldrbne   r3, [r0], #1             @ 0200850C 0130d014
    strbne   r3, [r1], #1             @ 02008510 0130c114
    ldrbne   r3, [r0], #1             @ 02008514 0130d014
    strbne   r3, [r1], #1             @ 02008518 0130c114
    ldrbne   r3, [r0], #1             @ 0200851C 0130d014
    strbne   r3, [r1], #1             @ 02008520 0130c114
    ldrbne   r3, [r0], #1             @ 02008524 0130d014
    strbne   r3, [r1], #1             @ 02008528 0130c114
    tst      r2, #2                   @ 0200852C 020012e3
    ldrbne   r3, [r0], #1             @ 02008530 0130d014
    strbne   r3, [r1], #1             @ 02008534 0130c114
    ldrbne   r3, [r0], #1             @ 02008538 0130d014
    strbne   r3, [r1], #1             @ 0200853C 0130c114
    tst      r2, #1                   @ 02008540 010012e3
    ldrbne   r3, [r0], #1             @ 02008544 0130d014
    strbne   r3, [r1], #1             @ 02008548 0130c114
    bx       lr                       @ 0200854C 1eff2fe1

@ ======================================================================
@ sub_02008550  [arm]  addr=0x02008550 size=0xBC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008550:
    .arm
    cmp      r2, #0                   @ 02008550 000052e3
    subsne   r3, r0, r1               @ 02008554 01305010
    bxeq     lr                       @ 02008558 1eff2f01
    bgt      sub_02008260             @ 0200855C 3fffffca
    add      r1, r1, r2               @ 02008560 021081e0
    add      r0, r0, r2               @ 02008564 020080e0
    cmp      r2, #8                   @ 02008568 080052e3
    bgt      loc_020085C0             @ 0200856C 130000ca
    rsb      r3, r2, #8               @ 02008570 083062e2
    add      pc, pc, r3, lsl #3       @ 02008574 83f18fe0
    .word    0xE1A00000          @ 02008578
    .word    0xE5703001          @ 0200857C
    .word    0xE5613001          @ 02008580
    .word    0xE5703001          @ 02008584
    .word    0xE5613001          @ 02008588
    .word    0xE5703001          @ 0200858C
    .word    0xE5613001          @ 02008590
    .word    0xE5703001          @ 02008594
    .word    0xE5613001          @ 02008598
    .word    0xE5703001          @ 0200859C
    .word    0xE5613001          @ 020085A0
    .word    0xE5703001          @ 020085A4
    .word    0xE5613001          @ 020085A8
    .word    0xE5703001          @ 020085AC
    .word    0xE5613001          @ 020085B0
    .word    0xE5703001          @ 020085B4
    .word    0xE5613001          @ 020085B8
    .word    0xE12FFF1E          @ 020085BC
loc_020085C0:
    tst      r0, #2                   @ 020085C0 020010e3
    subne    r2, r2, #2               @ 020085C4 02204212
    ldrbne   r3, [r0, #-1]!           @ 020085C8 01307015
    strbne   r3, [r1, #-1]!           @ 020085CC 01306115
    ldrbne   r3, [r0, #-1]!           @ 020085D0 01307015
    strbne   r3, [r1, #-1]!           @ 020085D4 01306115
    tst      r0, #1                   @ 020085D8 010010e3
    subne    r2, r2, #1               @ 020085DC 01204212
    ldrbne   r3, [r0, #-1]!           @ 020085E0 01307015
    strbne   r3, [r1, #-1]!           @ 020085E4 01306115
    and      r3, r1, #3               @ 020085E8 033001e2
    bic      r1, r1, #3               @ 020085EC 0310c1e3
    cmp      r3, #0                   @ 020085F0 000053e3
    beq      memcpy_0200860C          @ 020085F4 0400000a
    cmp      r3, #1                   @ 020085F8 010053e3
    beq      loc_02008648             @ 020085FC 1100000a
    cmp      r3, #2                   @ 02008600 020053e3
    beq      loc_020086E4             @ 02008604 3600000a
    b        loc_02008780             @ 02008608 5c0000ea

@ ======================================================================
@ memcpy_0200860C  [arm]  addr=0x0200860C size=0x48  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_0200860C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200860C f0472de9
    subs     r2, r2, #0x20            @ 02008610 202052e2
loc_02008614:
    ldmdbge  r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008614 f04730a9
    stmdbge  r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008618 f04721a9
    subsge   r2, r2, #0x20            @ 0200861C 202052a2
    bge      loc_02008614             @ 02008620 fbffffaa
    add      r2, r2, #0x20            @ 02008624 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008628 f047bde8
    subs     r2, r2, #4               @ 0200862C 042052e2
loc_02008630:
    ldrge    r3, [r0, #-4]!           @ 02008630 043030a5
    strge    r3, [r1, #-4]!           @ 02008634 043021a5
    subsge   r2, r2, #4               @ 02008638 042052a2
    bge      loc_02008630             @ 0200863C fbffffaa
    add      r2, r2, #4               @ 02008640 042082e2
    b        loc_0200881C             @ 02008644 740000ea
loc_02008648:
    ldr      ip, [r1]                 @ 02008648 00c091e5
    lsr      ip, ip, #8               @ 0200864C 2cc4a0e1
    lsl      ip, ip, #8               @ 02008650 0cc4a0e1

@ ======================================================================
@ memcpy_02008654  [arm]  addr=0x02008654 size=0x9C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_02008654:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008654 f0472de9
    subs     r2, r2, #0x20            @ 02008658 202052e2
loc_0200865C:
    ldmdbge  r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200865C f04730a9
    lslge    r3, lr, #8               @ 02008660 0e34a0a1
    orrge    lr, ip, lr, lsr #24      @ 02008664 2eec8ca1
    lslge    ip, sl, #8               @ 02008668 0ac4a0a1
    orrge    sl, r3, sl, lsr #24      @ 0200866C 2aac83a1
    lslge    r3, sb, #8               @ 02008670 0934a0a1
    orrge    sb, ip, sb, lsr #24      @ 02008674 299c8ca1
    lslge    ip, r8, #8               @ 02008678 08c4a0a1
    orrge    r8, r3, r8, lsr #24      @ 0200867C 288c83a1
    lslge    r3, r7, #8               @ 02008680 0734a0a1
    orrge    r7, ip, r7, lsr #24      @ 02008684 277c8ca1
    lslge    ip, r6, #8               @ 02008688 06c4a0a1
    orrge    r6, r3, r6, lsr #24      @ 0200868C 266c83a1
    lslge    r3, r5, #8               @ 02008690 0534a0a1
    orrge    r5, ip, r5, lsr #24      @ 02008694 255c8ca1
    lslge    ip, r4, #8               @ 02008698 04c4a0a1
    orrge    r4, r3, r4, lsr #24      @ 0200869C 244c83a1
    stmdage  r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 020086A0 f04721a8
    subsge   r2, r2, #0x20            @ 020086A4 202052a2
    bge      loc_0200865C             @ 020086A8 ebffffaa
    add      r2, r2, #0x20            @ 020086AC 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020086B0 f047bde8
    subs     r2, r2, #4               @ 020086B4 042052e2
loc_020086B8:
    ldrge    r3, [r0, #-4]!           @ 020086B8 043030a5
    orrge    ip, ip, r3, lsr #24      @ 020086BC 23cc8ca1
    strge    ip, [r1], #-4            @ 020086C0 04c001a4
    lslge    ip, r3, #8               @ 020086C4 03c4a0a1
    subsge   r2, r2, #4               @ 020086C8 042052a2
    bge      loc_020086B8             @ 020086CC f9ffffaa
    add      r2, r2, #4               @ 020086D0 042082e2
    add      r1, r1, #4               @ 020086D4 041081e2
    add      r0, r0, #3               @ 020086D8 030080e2
    add      r2, r2, #3               @ 020086DC 032082e2
    b        loc_0200881C             @ 020086E0 4d0000ea
loc_020086E4:
    ldr      ip, [r1]                 @ 020086E4 00c091e5
    lsr      ip, ip, #0x10            @ 020086E8 2cc8a0e1
    lsl      ip, ip, #0x10            @ 020086EC 0cc8a0e1

@ ======================================================================
@ memcpy_020086F0  [arm]  addr=0x020086F0 size=0x9C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_020086F0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020086F0 f0472de9
    subs     r2, r2, #0x20            @ 020086F4 202052e2
loc_020086F8:
    ldmdbge  r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 020086F8 f04730a9
    lslge    r3, lr, #0x10            @ 020086FC 0e38a0a1
    orrge    lr, ip, lr, lsr #16      @ 02008700 2ee88ca1
    lslge    ip, sl, #0x10            @ 02008704 0ac8a0a1
    orrge    sl, r3, sl, lsr #16      @ 02008708 2aa883a1
    lslge    r3, sb, #0x10            @ 0200870C 0938a0a1
    orrge    sb, ip, sb, lsr #16      @ 02008710 29988ca1
    lslge    ip, r8, #0x10            @ 02008714 08c8a0a1
    orrge    r8, r3, r8, lsr #16      @ 02008718 288883a1
    lslge    r3, r7, #0x10            @ 0200871C 0738a0a1
    orrge    r7, ip, r7, lsr #16      @ 02008720 27788ca1
    lslge    ip, r6, #0x10            @ 02008724 06c8a0a1
    orrge    r6, r3, r6, lsr #16      @ 02008728 266883a1
    lslge    r3, r5, #0x10            @ 0200872C 0538a0a1
    orrge    r5, ip, r5, lsr #16      @ 02008730 25588ca1
    lslge    ip, r4, #0x10            @ 02008734 04c8a0a1
    orrge    r4, r3, r4, lsr #16      @ 02008738 244883a1
    stmdage  r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200873C f04721a8
    subsge   r2, r2, #0x20            @ 02008740 202052a2
    bge      loc_020086F8             @ 02008744 ebffffaa
    add      r2, r2, #0x20            @ 02008748 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200874C f047bde8
    subs     r2, r2, #4               @ 02008750 042052e2
loc_02008754:
    ldrge    r3, [r0, #-4]!           @ 02008754 043030a5
    orrge    ip, ip, r3, lsr #16      @ 02008758 23c88ca1
    strge    ip, [r1], #-4            @ 0200875C 04c001a4
    lslge    ip, r3, #0x10            @ 02008760 03c8a0a1
    subsge   r2, r2, #4               @ 02008764 042052a2
    bge      loc_02008754             @ 02008768 f9ffffaa
    add      r2, r2, #4               @ 0200876C 042082e2
    add      r1, r1, #4               @ 02008770 041081e2
    add      r0, r0, #2               @ 02008774 020080e2
    add      r2, r2, #2               @ 02008778 022082e2
    b        loc_0200881C             @ 0200877C 260000ea
loc_02008780:
    ldr      ip, [r1]                 @ 02008780 00c091e5
    lsr      ip, ip, #0x18            @ 02008784 2ccca0e1
    lsl      ip, ip, #0x18            @ 02008788 0ccca0e1

@ ======================================================================
@ sub_0200878C  [arm]  addr=0x0200878C size=0xD8  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_0200878C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0200878C f0472de9
    subs     r2, r2, #0x20            @ 02008790 202052e2
loc_02008794:
    ldmdbge  r0!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 02008794 f04730a9
    lslge    r3, lr, #0x18            @ 02008798 0e3ca0a1
    orrge    lr, ip, lr, lsr #8       @ 0200879C 2ee48ca1
    lslge    ip, sl, #0x18            @ 020087A0 0acca0a1
    orrge    sl, r3, sl, lsr #8       @ 020087A4 2aa483a1
    lslge    r3, sb, #0x18            @ 020087A8 093ca0a1
    orrge    sb, ip, sb, lsr #8       @ 020087AC 29948ca1
    lslge    ip, r8, #0x18            @ 020087B0 08cca0a1
    orrge    r8, r3, r8, lsr #8       @ 020087B4 288483a1
    lslge    r3, r7, #0x18            @ 020087B8 073ca0a1
    orrge    r7, ip, r7, lsr #8       @ 020087BC 27748ca1
    lslge    ip, r6, #0x18            @ 020087C0 06cca0a1
    orrge    r6, r3, r6, lsr #8       @ 020087C4 266483a1
    lslge    r3, r5, #0x18            @ 020087C8 053ca0a1
    orrge    r5, ip, r5, lsr #8       @ 020087CC 25548ca1
    lslge    ip, r4, #0x18            @ 020087D0 04cca0a1
    orrge    r4, r3, r4, lsr #8       @ 020087D4 244483a1
    stmdage  r1!, {r4, r5, r6, r7, r8, sb, sl, lr} @ 020087D8 f04721a8
    subsge   r2, r2, #0x20            @ 020087DC 202052a2
    bge      loc_02008794             @ 020087E0 ebffffaa
    add      r2, r2, #0x20            @ 020087E4 202082e2
    pop      {r4, r5, r6, r7, r8, sb, sl, lr} @ 020087E8 f047bde8
    subs     r2, r2, #4               @ 020087EC 042052e2
loc_020087F0:
    ldrge    r3, [r0, #-4]!           @ 020087F0 043030a5
    orrge    ip, ip, r3, lsr #8       @ 020087F4 23c48ca1
    strge    ip, [r1], #-4            @ 020087F8 04c001a4
    lslge    ip, r3, #0x18            @ 020087FC 03cca0a1
    subsge   r2, r2, #4               @ 02008800 042052a2
    bge      loc_020087F0             @ 02008804 f9ffffaa
    add      r2, r2, #4               @ 02008808 042082e2
    add      r1, r1, #4               @ 0200880C 041081e2
    add      r0, r0, #1               @ 02008810 010080e2
    add      r2, r2, #1               @ 02008814 012082e2
    b        loc_0200881C             @ 02008818 ffffffea
loc_0200881C:
    tst      r2, #4                   @ 0200881C 040012e3
    ldrbne   r3, [r0, #-1]!           @ 02008820 01307015
    strbne   r3, [r1, #-1]!           @ 02008824 01306115
    ldrbne   r3, [r0, #-1]!           @ 02008828 01307015
    strbne   r3, [r1, #-1]!           @ 0200882C 01306115
    ldrbne   r3, [r0, #-1]!           @ 02008830 01307015
    strbne   r3, [r1, #-1]!           @ 02008834 01306115
    ldrbne   r3, [r0, #-1]!           @ 02008838 01307015
    strbne   r3, [r1, #-1]!           @ 0200883C 01306115
    tst      r2, #2                   @ 02008840 020012e3
    ldrbne   r3, [r0, #-1]!           @ 02008844 01307015
    strbne   r3, [r1, #-1]!           @ 02008848 01306115
    ldrbne   r3, [r0, #-1]!           @ 0200884C 01307015
    strbne   r3, [r1, #-1]!           @ 02008850 01306115
    tst      r2, #1                   @ 02008854 010012e3
    ldrbne   r3, [r0, #-1]!           @ 02008858 01307015
    strbne   r3, [r1, #-1]!           @ 0200885C 01306115
    bx       lr                       @ 02008860 1eff2fe1

@ ======================================================================
@ thunk_02008864  [arm]  addr=0x02008864 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02008864:
    .arm
    swp      r0, r0, [r1]             @ 02008864 900001e1
    bx       lr                       @ 02008868 1eff2fe1

@ ======================================================================
@ sub_0200886C  [arm]  addr=0x0200886C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0200886C:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0200886C f0402de9
    ldr      r5, [r0], #4             @ 02008870 045090e4
    lsr      r2, r5, #8               @ 02008874 2524a0e1
    mov      r7, #0                   @ 02008878 0070a0e3
    tst      r5, #0xf                 @ 0200887C 0f0015e3
    movne    r7, #1                   @ 02008880 0170a013

@ ======================================================================
@ sub_02008884  [arm]  addr=0x02008884 size=0xC0  category=unknown
@   - Contains a loop
@   - Calls: thunk_02008944, sub_02008884
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008884:
    .arm
    cmp      r2, #0                   @ 02008884 000052e3
    ble      thunk_02008944           @ 02008888 2d0000da
    ldrb     lr, [r0], #1             @ 0200888C 01e0d0e4
    mov      r4, #8                   @ 02008890 0840a0e3
loc_02008894:
    subs     r4, r4, #1               @ 02008894 014054e2
    blt      sub_02008884             @ 02008898 f9ffffba
    tst      lr, #0x80                @ 0200889C 80001ee3
    bne      loc_020088B8             @ 020088A0 0400001a
    ldrb     r6, [r0], #1             @ 020088A4 0160d0e4
    swpb     r6, r6, [r1]             @ 020088A8 966041e1
    add      r1, r1, #1               @ 020088AC 011081e2
    sub      r2, r2, #1               @ 020088B0 012042e2
    b        loc_02008934             @ 020088B4 1e0000ea
loc_020088B8:
    ldrb     r5, [r0]                 @ 020088B8 0050d0e5
    cmp      r7, #0                   @ 020088BC 000057e3
    moveq    r6, #3                   @ 020088C0 0360a003
    beq      loc_02008900             @ 020088C4 0d00000a
    tst      r5, #0xe0                @ 020088C8 e00015e3
    movne    r6, #1                   @ 020088CC 0160a013
    bne      loc_02008900             @ 020088D0 0a00001a
    add      r0, r0, #1               @ 020088D4 010080e2
    and      r6, r5, #0xf             @ 020088D8 0f6005e2
    lsl      r6, r6, #4               @ 020088DC 0662a0e1
    tst      r5, #0x10                @ 020088E0 100015e3
    beq      loc_020088F8             @ 020088E4 0300000a
    lsl      r6, r6, #8               @ 020088E8 0664a0e1
    ldrb     r5, [r0], #1             @ 020088EC 0150d0e4
    add      r6, r6, r5, lsl #4       @ 020088F0 056286e0
    add      r6, r6, #0x100           @ 020088F4 016c86e2
loc_020088F8:
    add      r6, r6, #0x11            @ 020088F8 116086e2
    ldrb     r5, [r0]                 @ 020088FC 0050d0e5
loc_02008900:
    add      r3, r6, r5, asr #4       @ 02008900 453286e0
    add      r0, r0, #1               @ 02008904 010080e2
    and      r5, r5, #0xf             @ 02008908 0f5005e2
    lsl      ip, r5, #8               @ 0200890C 05c4a0e1
    ldrb     r6, [r0], #1             @ 02008910 0160d0e4
    orr      r5, r6, ip               @ 02008914 0c5086e1
    add      ip, r5, #1               @ 02008918 01c085e2
    sub      r2, r2, r3               @ 0200891C 032042e0
loc_02008920:
    ldrb     r5, [r1, -ip]            @ 02008920 0c5051e7
    swpb     r5, r5, [r1]             @ 02008924 955041e1
    add      r1, r1, #1               @ 02008928 011081e2
    subs     r3, r3, #1               @ 0200892C 013053e2
    bgt      loc_02008920             @ 02008930 faffffca
loc_02008934:
    cmp      r2, #0                   @ 02008934 000052e3
    lslgt    lr, lr, #1               @ 02008938 8ee0a0c1
    bgt      loc_02008894             @ 0200893C d4ffffca
    b        sub_02008884             @ 02008940 cfffffea

@ ======================================================================
@ thunk_02008944  [arm]  addr=0x02008944 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02008944:
    .arm
    pop      {r4, r5, r6, r7, lr}     @ 02008944 f040bde8
    bx       lr                       @ 02008948 1eff2fe1

@ ======================================================================
@ sub_0200894C  [arm]  addr=0x0200894C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0200894C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0200894C f04f2de9
    mov      r3, #0                   @ 02008950 0030a0e3
    ldr      r8, [r0], #4             @ 02008954 048090e4
    lsr      sl, r8, #8               @ 02008958 28a4a0e1
    mov      r2, #0                   @ 0200895C 0020a0e3
    mov      fp, #0                   @ 02008960 00b0a0e3
    tst      r8, #0xf                 @ 02008964 0f0018e3
    movne    fp, #1                   @ 02008968 01b0a013

@ ======================================================================
@ sub_0200896C  [arm]  addr=0x0200896C size=0xFC  category=unknown
@   - Contains a loop
@   - Calls: thunk_02008A68, sub_0200896C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200896C:
    .arm
    cmp      sl, #0                   @ 0200896C 00005ae3
    ble      thunk_02008A68           @ 02008970 3c0000da
    ldrb     r6, [r0], #1             @ 02008974 0160d0e4
    mov      r7, #8                   @ 02008978 0870a0e3
loc_0200897C:
    subs     r7, r7, #1               @ 0200897C 017057e2
    blt      sub_0200896C             @ 02008980 f9ffffba
    tst      r6, #0x80                @ 02008984 800016e3
    bne      loc_020089A8             @ 02008988 0600001a
    ldrb     sb, [r0], #1             @ 0200898C 0190d0e4
    orr      r3, r3, sb, lsl r2       @ 02008990 193283e1
    sub      sl, sl, #1               @ 02008994 01a04ae2
    eors     r2, r2, #8               @ 02008998 082032e2
    strheq   r3, [r1], #2             @ 0200899C b230c100
    moveq    r3, #0                   @ 020089A0 0030a003
    b        loc_02008A58             @ 020089A4 2b0000ea
loc_020089A8:
    ldrb     sb, [r0]                 @ 020089A8 0090d0e5
    cmp      fp, #0                   @ 020089AC 00005be3
    moveq    r8, #3                   @ 020089B0 0380a003
    beq      loc_020089F0             @ 020089B4 0d00000a
    tst      sb, #0xe0                @ 020089B8 e00019e3
    movne    r8, #1                   @ 020089BC 0180a013
    bne      loc_020089F0             @ 020089C0 0a00001a
    add      r0, r0, #1               @ 020089C4 010080e2
    and      r8, sb, #0xf             @ 020089C8 0f8009e2
    lsl      r8, r8, #4               @ 020089CC 0882a0e1
    tst      sb, #0x10                @ 020089D0 100019e3
    beq      loc_020089E8             @ 020089D4 0300000a
    lsl      r8, r8, #8               @ 020089D8 0884a0e1
    ldrb     sb, [r0], #1             @ 020089DC 0190d0e4
    add      r8, r8, sb, lsl #4       @ 020089E0 098288e0
    add      r8, r8, #0x100           @ 020089E4 018c88e2
loc_020089E8:
    add      r8, r8, #0x11            @ 020089E8 118088e2
    ldrb     sb, [r0]                 @ 020089EC 0090d0e5
loc_020089F0:
    add      r5, r8, sb, asr #4       @ 020089F0 495288e0
    ldrb     sb, [r0], #1             @ 020089F4 0190d0e4
    and      r8, sb, #0xf             @ 020089F8 0f8009e2
    lsl      r4, r8, #8               @ 020089FC 0844a0e1
    ldrb     sb, [r0], #1             @ 02008A00 0190d0e4
    orr      r8, sb, r4               @ 02008A04 048089e1
    add      r4, r8, #1               @ 02008A08 014088e2
    rsb      r8, r2, #8               @ 02008A0C 088062e2
    and      sb, r4, #1               @ 02008A10 019004e2
    eor      lr, r8, sb, lsl #3       @ 02008A14 89e128e0
    sub      sl, sl, r5               @ 02008A18 05a04ae0
loc_02008A1C:
    eor      lr, lr, #8               @ 02008A1C 08e02ee2
    rsb      r8, r2, #8               @ 02008A20 088062e2
    add      r8, r4, r8, lsr #3       @ 02008A24 a88184e0
    lsr      r8, r8, #1               @ 02008A28 a880a0e1
    lsl      r8, r8, #1               @ 02008A2C 8880a0e1
    ldrh     sb, [r1, -r8]            @ 02008A30 b89011e1
    mov      r8, #0xff                @ 02008A34 ff80a0e3
    and      r8, sb, r8, lsl lr       @ 02008A38 188e09e0
    asr      r8, r8, lr               @ 02008A3C 588ea0e1
    orr      r3, r3, r8, lsl r2       @ 02008A40 183283e1
    eors     r2, r2, #8               @ 02008A44 082032e2
    strheq   r3, [r1], #2             @ 02008A48 b230c100
    moveq    r3, #0                   @ 02008A4C 0030a003
    subs     r5, r5, #1               @ 02008A50 015055e2
    bgt      loc_02008A1C             @ 02008A54 f0ffffca
loc_02008A58:
    cmp      sl, #0                   @ 02008A58 00005ae3
    lslgt    r6, r6, #1               @ 02008A5C 8660a0c1
    bgt      loc_0200897C             @ 02008A60 c5ffffca
    b        sub_0200896C             @ 02008A64 c0ffffea

@ ======================================================================
@ thunk_02008A68  [arm]  addr=0x02008A68 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02008A68:
    .arm
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02008A68 f04fbde8
    bx       lr                       @ 02008A6C 1eff2fe1

@ ======================================================================
@ cache_mpu_02008A70  [arm]  addr=0x02008A70 size=0x7C  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: sub_02007D3C, cache_mpu_02007DC8
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02008A70:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02008A70 f8402de9
    mov      r5, r1                   @ 02008A74 0150a0e1
    mov      r6, r0                   @ 02008A78 0060a0e1
    mov      r7, r3                   @ 02008A7C 0370a0e1
    mvn      r1, #0                   @ 02008A80 0010e0e3
    mov      r4, r2                   @ 02008A84 0240a0e1
    bl       sub_02007D3C             @ 02008A88 abfcffeb
    mov      r0, r6                   @ 02008A8C 0600a0e1
    mov      r1, r5                   @ 02008A90 0510a0e1
    mov      r2, r7                   @ 02008A94 0720a0e1
    mov      r3, #0x1000000           @ 02008A98 0134a0e3
    bl       cache_mpu_02007DC8       @ 02008A9C c9fcffeb
    cmp      r7, #0                   @ 02008AA0 000057e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02008AA4 f880bd08
    add      r0, r6, r6, lsl #1       @ 02008AA8 860086e0
    add      r0, r0, #2               @ 02008AAC 020080e2
    lsl      r0, r0, #2               @ 02008AB0 0001a0e1
    add      r0, r0, #0xb0            @ 02008AB4 b00080e2
    add      r1, r0, #0x4000000       @ 02008AB8 011380e2
loc_02008ABC:
    ldr      r0, [r1]                 @ 02008ABC 000091e5
    tst      r0, #0x80000000          @ 02008AC0 020110e3
    bne      loc_02008ABC             @ 02008AC4 fcffff1a
    ldr      r3, [pc, #0x18]          @ 02008AC8 18309fe5
    mov      ip, #0                   @ 02008ACC 00c0a0e3
    mov      r0, r6                   @ 02008AD0 0600a0e1
    mov      r1, r5                   @ 02008AD4 0510a0e1
    mov      r2, r4                   @ 02008AD8 0420a0e1
    str      ip, [sp]                 @ 02008ADC 00c08de5
    bl       #0x1ff8458               @ 02008AE0 5cbeffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02008AE4 f880bde8
    .word    0xAF000001          @ 02008AE8

@ ======================================================================
@ sub_02008AEC  [arm]  addr=0x02008AEC size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008AEC:
    .arm
    push     {r3, lr}                 @ 02008AEC 08402de9
    ldr      r2, [r2]                 @ 02008AF0 002092e5
    mov      lr, #0                   @ 02008AF4 00e0a0e3
    lsr      ip, r2, #8               @ 02008AF8 22c4a0e1
    str      r1, [r0]                 @ 02008AFC 001080e5
    lsl      r2, r2, #0x1c            @ 02008B00 022ea0e1
    strb     lr, [r0, #0xf]           @ 02008B04 0fe0c0e5
    strb     lr, [r0, #0x10]          @ 02008B08 10e0c0e5
    stmib    r0, {ip, lr}             @ 02008B0C 005080e9
    mov      r3, #3                   @ 02008B10 0330a0e3
    strh     lr, [r0, #0xc]           @ 02008B14 bce0c0e1
    strb     lr, [r0, #0xe]           @ 02008B18 0ee0c0e5
    lsrs     r1, r2, #0x1c            @ 02008B1C 221eb0e1
    movne    lr, #1                   @ 02008B20 01e0a013
    strb     r3, [r0, #0x11]          @ 02008B24 1130c0e5
    strb     lr, [r0, #0x12]          @ 02008B28 12e0c0e5
    pop      {r3, pc}                 @ 02008B2C 0880bde8

@ ======================================================================
@ sub_02008B30  [arm]  addr=0x02008B30 size=0x15C  category=unknown
@   - Contains a loop
@   - Calls: sub_02008C8C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008B30:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp} @ 02008B30 f00f2de9
    ldr      r3, [r0]                 @ 02008B34 003090e5
    ldr      r4, [r0, #4]             @ 02008B38 044090e5
    ldrb     r5, [r0, #0xf]           @ 02008B3C 0f50d0e5
    ldrb     r6, [r0, #0x10]          @ 02008B40 1060d0e5
    ldr      r7, [r0, #8]             @ 02008B44 087090e5
    ldrb     r8, [r0, #0x11]          @ 02008B48 1180d0e5
    ldrb     fp, [r0, #0x12]          @ 02008B4C 12b0d0e5
loc_02008B50:
    cmp      r4, #0                   @ 02008B50 000054e3
    ble      sub_02008C8C             @ 02008B54 4c0000da
    cmp      r6, #0                   @ 02008B58 000056e3
    beq      loc_02008C74             @ 02008B5C 4400000a
loc_02008B60:
    cmp      r2, #0                   @ 02008B60 000052e3
    beq      sub_02008C8C             @ 02008B64 4800000a
    tst      r5, #0x80                @ 02008B68 800015e3
    bne      loc_02008B88             @ 02008B6C 0500001a
    ldrb     sb, [r1], #1             @ 02008B70 0190d1e4
    sub      r4, r4, #1               @ 02008B74 014044e2
    sub      r2, r2, #1               @ 02008B78 012042e2
    swpb     sb, sb, [r3]             @ 02008B7C 999043e1
    add      r3, r3, #1               @ 02008B80 013083e2
    b        loc_02008C60             @ 02008B84 350000ea
loc_02008B88:
    cmp      r8, #0                   @ 02008B88 000058e3
    beq      loc_02008C24             @ 02008B8C 2400000a
    cmp      fp, #1                   @ 02008B90 01005be3
    bne      loc_02008C10             @ 02008B94 1d00001a
    subs     r8, r8, #1               @ 02008B98 018058e2
    beq      loc_02008BF8             @ 02008B9C 1500000a
    cmp      r8, #1                   @ 02008BA0 010058e3
    beq      loc_02008BEC             @ 02008BA4 1000000a
    ldrb     r7, [r1], #1             @ 02008BA8 0170d1e4
    tst      r7, #0xe0                @ 02008BAC e00017e3
    beq      loc_02008BC0             @ 02008BB0 0200000a
    add      r7, r7, #0x10            @ 02008BB4 107087e2
    mov      r8, #0                   @ 02008BB8 0080a0e3
    b        loc_02008C1C             @ 02008BBC 160000ea
loc_02008BC0:
    mov      sl, #0x110               @ 02008BC0 11aea0e3
    tst      r7, #0x10                @ 02008BC4 100017e3
    beq      loc_02008BDC             @ 02008BC8 0300000a
    and      r7, r7, #0xf             @ 02008BCC 0f7007e2
    add      sl, sl, #0x1000          @ 02008BD0 01aa8ae2
    add      r7, sl, r7, lsl #16      @ 02008BD4 07788ae0
    b        loc_02008C04             @ 02008BD8 090000ea
loc_02008BDC:
    and      r7, r7, #0xf             @ 02008BDC 0f7007e2
    add      r7, sl, r7, lsl #8       @ 02008BE0 07748ae0
    mov      r8, #1                   @ 02008BE4 0180a0e3
    b        loc_02008C04             @ 02008BE8 050000ea
loc_02008BEC:
    ldrb     sl, [r1], #1             @ 02008BEC 01a0d1e4
    add      r7, r7, sl, lsl #8       @ 02008BF0 0a7487e0
    b        loc_02008C04             @ 02008BF4 020000ea
loc_02008BF8:
    ldrb     sl, [r1], #1             @ 02008BF8 01a0d1e4
    add      r7, r7, sl               @ 02008BFC 0a7087e0
    b        loc_02008C1C             @ 02008C00 050000ea
loc_02008C04:
    subs     r2, r2, #1               @ 02008C04 012052e2
    beq      sub_02008C8C             @ 02008C08 1f00000a
    b        loc_02008B88             @ 02008C0C ddffffea
loc_02008C10:
    ldrb     r7, [r1], #1             @ 02008C10 0170d1e4
    add      r7, r7, #0x30            @ 02008C14 307087e2
    mov      r8, #0                   @ 02008C18 0080a0e3
loc_02008C1C:
    subs     r2, r2, #1               @ 02008C1C 012052e2
    beq      sub_02008C8C             @ 02008C20 1900000a
loc_02008C24:
    and      sb, r7, #0xf             @ 02008C24 0f9007e2
    lsl      sl, sb, #8               @ 02008C28 09a4a0e1
    ldrb     sb, [r1], #1             @ 02008C2C 0190d1e4
    mov      r8, #3                   @ 02008C30 0380a0e3
    sub      r2, r2, #1               @ 02008C34 012042e2
    orr      sb, sb, sl               @ 02008C38 0a9089e1
    add      sb, sb, #1               @ 02008C3C 019089e2
    asrs     r7, r7, #4               @ 02008C40 4772b0e1
    beq      loc_02008C60             @ 02008C44 0500000a
loc_02008C48:
    ldrb     sl, [r3, -sb]            @ 02008C48 09a053e7
    sub      r4, r4, #1               @ 02008C4C 014044e2
    swpb     sl, sl, [r3]             @ 02008C50 9aa043e1
    add      r3, r3, #1               @ 02008C54 013083e2
    subs     r7, r7, #1               @ 02008C58 017057e2
    bgt      loc_02008C48             @ 02008C5C f9ffffca
loc_02008C60:
    cmp      r4, #0                   @ 02008C60 000054e3
    beq      sub_02008C8C             @ 02008C64 0800000a
    lsl      r5, r5, #1               @ 02008C68 8550a0e1
    subs     r6, r6, #1               @ 02008C6C 016056e2
    bne      loc_02008B60             @ 02008C70 baffff1a
loc_02008C74:
    cmp      r2, #0                   @ 02008C74 000052e3
    beq      sub_02008C8C             @ 02008C78 0300000a
    ldrb     r5, [r1], #1             @ 02008C7C 0150d1e4
    mov      r6, #8                   @ 02008C80 0860a0e3
    sub      r2, r2, #1               @ 02008C84 012042e2
    b        loc_02008B50             @ 02008C88 b0ffffea

@ ======================================================================
@ sub_02008C8C  [arm]  addr=0x02008C8C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008C8C:
    .arm
    str      r3, [r0]                 @ 02008C8C 003080e5
    str      r4, [r0, #4]             @ 02008C90 044080e5
    strb     r5, [r0, #0xf]           @ 02008C94 0f50c0e5
    strb     r6, [r0, #0x10]          @ 02008C98 1060c0e5
    str      r7, [r0, #8]             @ 02008C9C 087080e5
    strb     r8, [r0, #0x11]          @ 02008CA0 1180c0e5
    strb     fp, [r0, #0x12]          @ 02008CA4 12b0c0e5
    mov      r0, r4                   @ 02008CA8 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, fp} @ 02008CAC f00fbde8
    bx       lr                       @ 02008CB0 1eff2fe1

@ ======================================================================
@ vram_02008CB4  [arm]  addr=0x02008CB4 size=0x18  category=vram (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_020077E8, sub_02007CAC
@   - Called from 1 known site(s)
@ ======================================================================
vram_02008CB4:
    .arm
    push     {r3, lr}                 @ 02008CB4 08402de9
    mov      r0, #3                   @ 02008CB8 0300a0e3
    bl       thunk_020077E8           @ 02008CBC c9faffeb
    mov      r0, #0                   @ 02008CC0 0000a0e3
    bl       sub_02007CAC             @ 02008CC4 f8fbffeb
    pop      {r3, pc}                 @ 02008CC8 0880bde8

@ ======================================================================
@ sub_02008CCC  [arm]  addr=0x02008CCC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008CCC:
    .arm
    push     {r3, lr}                 @ 02008CCC 08402de9
    mov      r2, #0                   @ 02008CD0 0020a0e3
    mov      r1, r0                   @ 02008CD4 0010a0e1
    mov      r3, r2                   @ 02008CD8 0230a0e1
    mov      r0, #1                   @ 02008CDC 0100a0e3
    str      r2, [sp]                 @ 02008CE0 00208de5
    bl       sub_02008F94             @ 02008CE4 aa0000eb
    pop      {r3, pc}                 @ 02008CE8 0880bde8

@ ======================================================================
@ sub_02008CEC  [arm]  addr=0x02008CEC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008CEC:
    .arm
    push     {r3, lr}                 @ 02008CEC 08402de9
    mov      lr, r1                   @ 02008CF0 01e0a0e1
    mov      ip, r2                   @ 02008CF4 02c0a0e1
    str      r3, [sp]                 @ 02008CF8 00308de5
    mov      r1, r0                   @ 02008CFC 0010a0e1
    mov      r2, lr                   @ 02008D00 0e20a0e1
    mov      r3, ip                   @ 02008D04 0c30a0e1
    mov      r0, #2                   @ 02008D08 0200a0e3
    bl       sub_02008F94             @ 02008D0C a00000eb
    pop      {r3, pc}                 @ 02008D10 0880bde8

@ ======================================================================
@ sub_02008D14  [arm]  addr=0x02008D14 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008D14:
    .arm
    push     {r3, lr}                 @ 02008D14 08402de9
    mov      r2, #0                   @ 02008D18 0020a0e3
    mov      r1, r0                   @ 02008D1C 0010a0e1
    mov      r3, r2                   @ 02008D20 0230a0e1
    mov      r0, #3                   @ 02008D24 0300a0e3
    str      r2, [sp]                 @ 02008D28 00208de5
    bl       sub_02008F94             @ 02008D2C 980000eb
    pop      {r3, pc}                 @ 02008D30 0880bde8

@ ======================================================================
@ sub_02008D34  [arm]  addr=0x02008D34 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008D34:
    .arm
    push     {r3, lr}                 @ 02008D34 08402de9
    mov      r2, r1                   @ 02008D38 0120a0e1
    mov      r3, #0                   @ 02008D3C 0030a0e3
    mov      r1, r0                   @ 02008D40 0010a0e1
    mov      r0, #4                   @ 02008D44 0400a0e3
    str      r3, [sp]                 @ 02008D48 00308de5
    bl       sub_02008F94             @ 02008D4C 900000eb
    pop      {r3, pc}                 @ 02008D50 0880bde8

@ ======================================================================
@ sub_02008D54  [arm]  addr=0x02008D54 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008D54:
    .arm
    ldr      ip, [pc, #0xc]           @ 02008D54 0cc09fe5 | func pointer
    mov      r2, r1                   @ 02008D58 0120a0e1
    mov      r1, #6                   @ 02008D5C 0610a0e3
    mov      r3, #2                   @ 02008D60 0230a0e3
    bx       ip                       @ 02008D64 1cff2fe1
    .word    0x02008F44          @ 02008D68 | func pointer -> sub_02008F44

@ ======================================================================
@ sub_02008D6C  [arm]  addr=0x02008D6C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008D6C:
    .arm
    ldr      ip, [pc, #0xc]           @ 02008D6C 0cc09fe5 | func pointer
    mov      r2, r1                   @ 02008D70 0120a0e1
    mov      r1, #4                   @ 02008D74 0410a0e3
    mov      r3, #1                   @ 02008D78 0130a0e3
    bx       ip                       @ 02008D7C 1cff2fe1
    .word    0x02008F44          @ 02008D80 | func pointer -> sub_02008F44

@ ======================================================================
@ sub_02008D84  [arm]  addr=0x02008D84 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008D84:
    .arm
    push     {r3, lr}                 @ 02008D84 08402de9
    mov      r3, r2                   @ 02008D88 0230a0e1
    mov      ip, #2                   @ 02008D8C 02c0a0e3
    mov      r2, #0xc                 @ 02008D90 0c20a0e3
    str      ip, [sp]                 @ 02008D94 00c08de5
    bl       sub_02008F6C             @ 02008D98 730000eb
    pop      {r3, pc}                 @ 02008D9C 0880bde8

@ ======================================================================
@ sub_02008DA0  [arm]  addr=0x02008DA0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008DA0:
    .arm
    push     {r3, lr}                 @ 02008DA0 08402de9
    mov      lr, r1                   @ 02008DA4 01e0a0e1
    mov      r3, r2                   @ 02008DA8 0230a0e1
    mov      ip, #0                   @ 02008DAC 00c0a0e3
    mov      r1, r0                   @ 02008DB0 0010a0e1
    mov      r2, lr                   @ 02008DB4 0e20a0e1
    mov      r0, #9                   @ 02008DB8 0900a0e3
    str      ip, [sp]                 @ 02008DBC 00c08de5
    bl       sub_02008F94             @ 02008DC0 730000eb
    pop      {r3, pc}                 @ 02008DC4 0880bde8

@ ======================================================================
@ sub_02008DC8  [arm]  addr=0x02008DC8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008DC8:
    .arm
    push     {r3, lr}                 @ 02008DC8 08402de9
    mov      lr, r1                   @ 02008DCC 01e0a0e1
    mov      ip, r2                   @ 02008DD0 02c0a0e1
    str      r3, [sp]                 @ 02008DD4 00308de5
    mov      r1, r0                   @ 02008DD8 0010a0e1
    mov      r2, lr                   @ 02008DDC 0e20a0e1
    mov      r3, ip                   @ 02008DE0 0c30a0e1
    mov      r0, #0xc                 @ 02008DE4 0c00a0e3
    bl       sub_02008F94             @ 02008DE8 690000eb
    pop      {r3, pc}                 @ 02008DEC 0880bde8

@ ======================================================================
@ sub_02008DF0  [arm]  addr=0x02008DF0 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_02009750, sub_02008F94
@   - Called from 4 known site(s)
@ ======================================================================
sub_02008DF0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02008DF0 f8432de9
    mov      r7, r2                   @ 02008DF4 0270a0e1
    mov      sb, r0                   @ 02008DF8 0090a0e1
    mov      r8, r1                   @ 02008DFC 0180a0e1
    mov      r6, r3                   @ 02008E00 0360a0e1
    mov      r5, r7                   @ 02008E04 0750a0e1
    mov      r4, #0                   @ 02008E08 0040a0e3
    b        loc_02008E28             @ 02008E0C 050000ea
loc_02008E10:
    tst      r5, #1                   @ 02008E10 010015e3
    beq      loc_02008E20             @ 02008E14 0100000a
    mov      r0, r4                   @ 02008E18 0400a0e1
    bl       sub_02009750             @ 02008E1C 4b0200eb
loc_02008E20:
    add      r4, r4, #1               @ 02008E20 014084e2
    lsr      r5, r5, #1               @ 02008E24 a550a0e1
loc_02008E28:
    cmp      r4, #8                   @ 02008E28 080054e3
    bge      loc_02008E38             @ 02008E2C 010000aa
    cmp      r5, #0                   @ 02008E30 000055e3
    bne      loc_02008E10             @ 02008E34 f5ffff1a
loc_02008E38:
    mov      r1, sb                   @ 02008E38 0910a0e1
    mov      r2, r8                   @ 02008E3C 0820a0e1
    mov      r3, r7                   @ 02008E40 0730a0e1
    mov      r0, #0xd                 @ 02008E44 0d00a0e3
    str      r6, [sp]                 @ 02008E48 00608de5
    bl       sub_02008F94             @ 02008E4C 500000eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02008E50 f883bde8

@ ======================================================================
@ sub_02008E54  [arm]  addr=0x02008E54 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008E54:
    .arm
    push     {r3, lr}                 @ 02008E54 08402de9
    mov      r2, r1                   @ 02008E58 0120a0e1
    mov      r3, #0                   @ 02008E5C 0030a0e3
    mov      r1, r0                   @ 02008E60 0010a0e1
    mov      r0, #0x1b                @ 02008E64 1b00a0e3
    str      r3, [sp]                 @ 02008E68 00308de5
    bl       sub_02008F94             @ 02008E6C 480000eb
    pop      {r3, pc}                 @ 02008E70 0880bde8

@ ======================================================================
@ sub_02008E74  [arm]  addr=0x02008E74 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008E74:
    .arm
    push     {r3, lr}                 @ 02008E74 08402de9
    mov      lr, r1                   @ 02008E78 01e0a0e1
    mov      r3, r2                   @ 02008E7C 0230a0e1
    mov      ip, #0                   @ 02008E80 00c0a0e3
    mov      r1, r0                   @ 02008E84 0010a0e1
    mov      r2, lr                   @ 02008E88 0e20a0e1
    mov      r0, #0x14                @ 02008E8C 1400a0e3
    str      ip, [sp]                 @ 02008E90 00c08de5
    bl       sub_02008F94             @ 02008E94 3e0000eb
    pop      {r3, pc}                 @ 02008E98 0880bde8

@ ======================================================================
@ sub_02008E9C  [arm]  addr=0x02008E9C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008E9C:
    .arm
    push     {r3, lr}                 @ 02008E9C 08402de9
    mov      r2, r1                   @ 02008EA0 0120a0e1
    mov      r3, #0                   @ 02008EA4 0030a0e3
    mov      r1, r0                   @ 02008EA8 0010a0e1
    mov      r0, #0x1e                @ 02008EAC 1e00a0e3
    str      r3, [sp]                 @ 02008EB0 00308de5
    bl       sub_02008F94             @ 02008EB4 360000eb
    pop      {r3, pc}                 @ 02008EB8 0880bde8

@ ======================================================================
@ sub_02008EBC  [arm]  addr=0x02008EBC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008EBC:
    .arm
    push     {r3, lr}                 @ 02008EBC 08402de9
    mov      r2, r1                   @ 02008EC0 0120a0e1
    mov      r3, #0                   @ 02008EC4 0030a0e3
    mov      r1, r0                   @ 02008EC8 0010a0e1
    mov      r0, #0x1f                @ 02008ECC 1f00a0e3
    str      r3, [sp]                 @ 02008ED0 00308de5
    bl       sub_02008F94             @ 02008ED4 2e0000eb
    pop      {r3, pc}                 @ 02008ED8 0880bde8

@ ======================================================================
@ sub_02008EDC  [arm]  addr=0x02008EDC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 2 known site(s)
@ ======================================================================
sub_02008EDC:
    .arm
    push     {r3, lr}                 @ 02008EDC 08402de9
    mov      r2, r1                   @ 02008EE0 0120a0e1
    mov      r3, #0                   @ 02008EE4 0030a0e3
    mov      r1, r0                   @ 02008EE8 0010a0e1
    mov      r0, #0x20                @ 02008EEC 2000a0e3
    str      r3, [sp]                 @ 02008EF0 00308de5
    bl       sub_02008F94             @ 02008EF4 260000eb
    pop      {r3, pc}                 @ 02008EF8 0880bde8

@ ======================================================================
@ sub_02008EFC  [arm]  addr=0x02008EFC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 0 known site(s)
@ ======================================================================
sub_02008EFC:
    .arm
    push     {r3, lr}                 @ 02008EFC 08402de9
    mov      r2, #0                   @ 02008F00 0020a0e3
    mov      r1, r0                   @ 02008F04 0010a0e1
    mov      r3, r2                   @ 02008F08 0230a0e1
    mov      r0, #0x17                @ 02008F0C 1700a0e3
    str      r2, [sp]                 @ 02008F10 00208de5
    bl       sub_02008F94             @ 02008F14 1e0000eb
    pop      {r3, pc}                 @ 02008F18 0880bde8

@ ======================================================================
@ sub_02008F1C  [arm]  addr=0x02008F1C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008F1C:
    .arm
    push     {r3, lr}                 @ 02008F1C 08402de9
    mov      lr, r1                   @ 02008F20 01e0a0e1
    mov      ip, r2                   @ 02008F24 02c0a0e1
    str      r3, [sp]                 @ 02008F28 00308de5
    mov      r1, r0                   @ 02008F2C 0010a0e1
    mov      r2, lr                   @ 02008F30 0e20a0e1
    mov      r3, ip                   @ 02008F34 0c30a0e1
    mov      r0, #0x19                @ 02008F38 1900a0e3
    bl       sub_02008F94             @ 02008F3C 140000eb
    pop      {r3, pc}                 @ 02008F40 0880bde8

@ ======================================================================
@ sub_02008F44  [arm]  addr=0x02008F44 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 0 known site(s)
@ ======================================================================
sub_02008F44:
    .arm
    push     {r3, lr}                 @ 02008F44 08402de9
    mov      lr, r1                   @ 02008F48 01e0a0e1
    mov      ip, r2                   @ 02008F4C 02c0a0e1
    str      r3, [sp]                 @ 02008F50 00308de5
    mov      r1, r0                   @ 02008F54 0010a0e1
    mov      r2, lr                   @ 02008F58 0e20a0e1
    mov      r3, ip                   @ 02008F5C 0c30a0e1
    mov      r0, #6                   @ 02008F60 0600a0e3
    bl       sub_02008F94             @ 02008F64 0a0000eb
    pop      {r3, pc}                 @ 02008F68 0880bde8

@ ======================================================================
@ sub_02008F6C  [arm]  addr=0x02008F6C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008F94
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008F6C:
    .arm
    push     {r3, lr}                 @ 02008F6C 08402de9
    ldr      ip, [sp, #8]             @ 02008F70 08c09de5
    mov      lr, r2                   @ 02008F74 02e0a0e1
    str      r3, [sp]                 @ 02008F78 00308de5
    mov      r2, r1                   @ 02008F7C 0120a0e1
    orr      r1, r0, ip, lsl #24      @ 02008F80 0c1c80e1
    mov      r3, lr                   @ 02008F84 0e30a0e1
    mov      r0, #7                   @ 02008F88 0700a0e3
    bl       sub_02008F94             @ 02008F8C 000000eb
    pop      {r3, pc}                 @ 02008F90 0880bde8

@ ======================================================================
@ sub_02008F94  [arm]  addr=0x02008F94 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009208, ipc_02009290
@   - Called from 16 known site(s)
@ ======================================================================
sub_02008F94:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02008F94 f8402de9
    mov      r7, r0                   @ 02008F98 0070a0e1
    mov      r0, #1                   @ 02008F9C 0100a0e3
    mov      r6, r1                   @ 02008FA0 0160a0e1
    mov      r5, r2                   @ 02008FA4 0250a0e1
    mov      r4, r3                   @ 02008FA8 0340a0e1
    bl       sub_02009208             @ 02008FAC 950000eb
    cmp      r0, #0                   @ 02008FB0 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02008FB4 f880bd08
    str      r7, [r0, #4]             @ 02008FB8 047080e5
    str      r6, [r0, #8]             @ 02008FBC 086080e5
    str      r5, [r0, #0xc]           @ 02008FC0 0c5080e5
    ldr      r1, [sp, #0x18]          @ 02008FC4 18109de5
    str      r4, [r0, #0x10]          @ 02008FC8 104080e5
    str      r1, [r0, #0x14]          @ 02008FCC 141080e5
    bl       ipc_02009290             @ 02008FD0 ae0000eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02008FD4 f880bde8

@ ======================================================================
@ sub_02008FD8  [arm]  addr=0x02008FD8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E68, sub_02009038, sub_02009718
@   - Called from 1 known site(s)
@ ======================================================================
sub_02008FD8:
    .arm
    push     {r3, lr}                 @ 02008FD8 08402de9
    ldr      r1, [pc, #0x24]          @ 02008FDC 24109fe5 | ptr 0x0215C534
    ldr      r0, [r1]                 @ 02008FE0 000091e5
    cmp      r0, #0                   @ 02008FE4 000050e3
    popne    {r3, pc}                 @ 02008FE8 0880bd18
    ldr      r0, [pc, #0x18]          @ 02008FEC 18009fe5 | ptr 0x0215C538
    mov      r2, #1                   @ 02008FF0 0120a0e3
    str      r2, [r1]                 @ 02008FF4 002081e5
    bl       sub_02005E68             @ 02008FF8 9af3ffeb
    bl       sub_02009038             @ 02008FFC 0d0000eb
    bl       sub_02009718             @ 02009000 c40100eb
    pop      {r3, pc}                 @ 02009004 0880bde8
    .word    0x0215C534          @ 02009008
    .word    0x0215C538          @ 0200900C

@ ======================================================================
@ thunk_02009010  [arm]  addr=0x02009010 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_02009010:
    .arm
    ldr      r0, [pc, #4]             @ 02009010 04009fe5 | ptr 0x0215C538
    ldr      ip, [pc, #4]             @ 02009014 04c09fe5 | func pointer
    bx       ip                       @ 02009018 1cff2fe1
    .word    0x0215C538          @ 0200901C
    .word    0x02005E8C          @ 02009020 | func pointer -> sub_02005E8C

@ ======================================================================
@ thunk_02009024  [arm]  addr=0x02009024 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 5 known site(s)
@ ======================================================================
thunk_02009024:
    .arm
    ldr      r0, [pc, #4]             @ 02009024 04009fe5 | ptr 0x0215C538
    ldr      ip, [pc, #4]             @ 02009028 04c09fe5 | func pointer
    bx       ip                       @ 0200902C 1cff2fe1
    .word    0x0215C538          @ 02009030
    .word    0x02005EDC          @ 02009034 | func pointer -> thunk_02005EDC

@ ======================================================================
@ sub_02009038  [arm]  addr=0x02009038 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009604
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009038:
    .arm
    push     {r3, r4, r5, lr}         @ 02009038 38402de9
    bl       sub_02009604             @ 0200903C 700100eb
    ldr      r5, [pc, #0xa8]          @ 02009040 a8509fe5
    ldr      r0, [pc, #0xa8]          @ 02009044 a8009fe5 | ptr 0x0215C550
    mov      ip, #0                   @ 02009048 00c0a0e3
    str      r5, [r0]                 @ 0200904C 005080e5
    mov      r0, #0x18                @ 02009050 1800a0e3
    mov      r1, r0                   @ 02009054 0010a0e1
    b        loc_02009070             @ 02009058 040000ea

@ ======================================================================
@ sub_0200905C  [arm]  addr=0x0200905C size=0xAC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0200905C, sub_02009800, sub_02009208, ipc_02009290, ipc_020092C8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200905C:
    .arm
    add      r3, ip, #1               @ 0200905C 01308ce2
    mul      r2, ip, r1               @ 02009060 9c0102e0
    mla      r4, r3, r0, r5           @ 02009064 935024e0
    mov      ip, r3                   @ 02009068 03c0a0e1
    str      r4, [r5, r2]             @ 0200906C 024085e7
loc_02009070:
    cmp      ip, #0xff                @ 02009070 ff005ce3
    blt      sub_0200905C             @ 02009074 f8ffffba
    ldr      r0, [pc, #0x78]          @ 02009078 78009fe5
    mov      r3, #0                   @ 0200907C 0030a0e3
    str      r3, [r0, #0x7e8]         @ 02009080 e83780e5
    ldr      r2, [pc, #0x70]          @ 02009084 70209fe5
    ldr      r1, [pc, #0x64]          @ 02009088 64109fe5 | ptr 0x0215C550
    mov      r5, #1                   @ 0200908C 0150a0e3
    str      r2, [r1, #0x10]          @ 02009090 102081e5
    str      r3, [r1, #8]             @ 02009094 083081e5
    str      r3, [r1, #0xc]           @ 02009098 0c3081e5
    str      r3, [r1, #0x1c]          @ 0200909C 1c3081e5
    str      r3, [r1, #0x14]          @ 020090A0 143081e5
    str      r3, [r1, #0x18]          @ 020090A4 183081e5
    str      r5, [r1, #0x20]          @ 020090A8 205081e5
    ldr      r0, [pc, #0x4c]          @ 020090AC 4c009fe5 | ptr 0x0215C5A0
    ldr      r4, [pc, #0x4c]          @ 020090B0 4c409fe5
    str      r3, [r1, #4]             @ 020090B4 043081e5
    str      r0, [r4]                 @ 020090B8 000084e5
    bl       sub_02009800             @ 020090BC cf0100eb
    mov      r0, r5                   @ 020090C0 0500a0e1
    bl       sub_02009208             @ 020090C4 4f0000eb
    cmp      r0, #0                   @ 020090C8 000050e3
    popeq    {r3, r4, r5, pc}         @ 020090CC 3880bd08
    mov      r1, #0x1d                @ 020090D0 1d10a0e3
    str      r1, [r0, #4]             @ 020090D4 041080e5
    ldr      r1, [r4]                 @ 020090D8 001094e5
    str      r1, [r0, #8]             @ 020090DC 081080e5
    bl       ipc_02009290             @ 020090E0 6a0000eb
    mov      r0, r5                   @ 020090E4 0500a0e1
    bl       ipc_020092C8             @ 020090E8 760000eb
    pop      {r3, r4, r5, pc}         @ 020090EC 3880bde8
    .word    0x0215C820          @ 020090F0
    .word    0x0215C550          @ 020090F4
    .word    0x0215D820          @ 020090F8
    .word    0x0215E008          @ 020090FC
    .word    0x0215C5A0          @ 02009100
    .word    0x0215E080          @ 02009104

@ ======================================================================
@ sub_02009108  [arm]  addr=0x02009108 size=0x100  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, sub_020097DC, os_restore_irq, sub_02007370
@   - Called from 6 known site(s)
@ ======================================================================
sub_02009108:
    .arm
    push     {r4, r5, r6, lr}         @ 02009108 70402de9
    mov      r5, r0                   @ 0200910C 0050a0e1
    ldr      r6, [pc, #0xe8]          @ 02009110 e8609fe5 | ptr 0x0215C550
    bl       os_disable_irq           @ 02009114 76f8ffeb
    mov      r4, r0                   @ 02009118 0040a0e1
    tst      r5, #1                   @ 0200911C 010015e3
    beq      loc_02009164             @ 02009120 0f00000a
    bl       sub_020097DC             @ 02009124 ac0100eb
    ldr      r1, [r6, #4]             @ 02009128 041096e5
    cmp      r1, r0                   @ 0200912C 000051e1
    bne      loc_02009184             @ 02009130 1300001a
    mov      r5, #0x32                @ 02009134 3250a0e3
loc_02009138:
    mov      r0, r4                   @ 02009138 0400a0e1
    bl       os_restore_irq           @ 0200913C 71f8ffeb
    mov      r0, r5                   @ 02009140 0500a0e1
    bl       sub_02007370             @ 02009144 89f8ffeb
    bl       os_disable_irq           @ 02009148 69f8ffeb
    mov      r4, r0                   @ 0200914C 0040a0e1
    bl       sub_020097DC             @ 02009150 a10100eb
    ldr      r1, [r6, #4]             @ 02009154 041096e5
    cmp      r1, r0                   @ 02009158 000051e1
    beq      loc_02009138             @ 0200915C f5ffff0a
    b        loc_02009184             @ 02009160 070000ea
loc_02009164:
    bl       sub_020097DC             @ 02009164 9c0100eb
    ldr      r1, [r6, #4]             @ 02009168 041096e5
    cmp      r1, r0                   @ 0200916C 000051e1
    bne      loc_02009184             @ 02009170 0300001a
    mov      r0, r4                   @ 02009174 0400a0e1
    bl       os_restore_irq           @ 02009178 62f8ffeb
    mov      r0, #0                   @ 0200917C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02009180 7080bde8
loc_02009184:
    ldr      r2, [r6, #0x14]          @ 02009184 142096e5
    ldr      r1, [pc, #0x74]          @ 02009188 74109fe5 | ptr 0x0215C574
    add      r0, r2, #1               @ 0200918C 010082e2
    ldr      r5, [r1, r2, lsl #2]     @ 02009190 025191e7
    cmp      r0, #8                   @ 02009194 080050e3
    str      r0, [r6, #0x14]          @ 02009198 140086e5
    movgt    r0, #0                   @ 0200919C 0000a0c3
    strgt    r0, [r6, #0x14]          @ 020091A0 140086c5
    ldr      r0, [r5]                 @ 020091A4 000095e5
    mov      r1, r5                   @ 020091A8 0510a0e1
    cmp      r0, #0                   @ 020091AC 000050e3
    beq      loc_020091C4             @ 020091B0 0300000a
loc_020091B4:
    ldr      r1, [r1]                 @ 020091B4 001091e5
    ldr      r0, [r1]                 @ 020091B8 000091e5
    cmp      r0, #0                   @ 020091BC 000050e3
    bne      loc_020091B4             @ 020091C0 fbffff1a
loc_020091C4:
    ldr      r0, [r6, #0x10]          @ 020091C4 100096e5
    cmp      r0, #0                   @ 020091C8 000050e3
    strne    r5, [r0]                 @ 020091CC 00508015
    streq    r5, [r6]                 @ 020091D0 00508605
    str      r1, [r6, #0x10]          @ 020091D4 101086e5
    ldr      r1, [r6, #0x1c]          @ 020091D8 1c1096e5
    mov      r0, r4                   @ 020091DC 0400a0e1
    sub      r1, r1, #1               @ 020091E0 011041e2
    str      r1, [r6, #0x1c]          @ 020091E4 1c1086e5
    ldr      r1, [r6, #4]             @ 020091E8 041096e5
    add      r1, r1, #1               @ 020091EC 011081e2
    str      r1, [r6, #4]             @ 020091F0 041086e5
    bl       os_restore_irq           @ 020091F4 43f8ffeb
    mov      r0, r5                   @ 020091F8 0500a0e1
    pop      {r4, r5, r6, pc}         @ 020091FC 7080bde8
    .word    0x0215C550          @ 02009200
    .word    0x0215C574          @ 02009204

@ ======================================================================
@ sub_02009208  [arm]  addr=0x02009208 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: sub_020096D8, sub_02009690, sub_020095C4, ipc_02009268, sub_02009108
@   - Called from 2 known site(s)
@ ======================================================================
sub_02009208:
    .arm
    push     {r4, lr}                 @ 02009208 10402de9
    mov      r4, r0                   @ 0200920C 0040a0e1
    bl       sub_020096D8             @ 02009210 300100eb
    cmp      r0, #0                   @ 02009214 000050e3
    moveq    r0, #0                   @ 02009218 0000a003
    popeq    {r4, pc}                 @ 0200921C 1080bd08
    bl       sub_02009690             @ 02009220 1a0100eb
    cmp      r0, #0                   @ 02009224 000050e3
    popne    {r4, pc}                 @ 02009228 1080bd18
    tst      r4, #1                   @ 0200922C 010014e3
    moveq    r0, #0                   @ 02009230 0000a003
    popeq    {r4, pc}                 @ 02009234 1080bd08
    bl       sub_020095C4             @ 02009238 e10000eb
    cmp      r0, #0                   @ 0200923C 000050e3
    ble      ipc_02009268             @ 02009240 080000da
    mov      r4, #0                   @ 02009244 0040a0e3
loc_02009248:
    mov      r0, r4                   @ 02009248 0400a0e1
    bl       sub_02009108             @ 0200924C adffffeb
    cmp      r0, #0                   @ 02009250 000050e3
    bne      loc_02009248             @ 02009254 fbffff1a
    bl       sub_02009690             @ 02009258 0c0100eb
    cmp      r0, #0                   @ 0200925C 000050e3
    beq      loc_02009270             @ 02009260 0200000a
    pop      {r4, pc}                 @ 02009264 1080bde8

@ ======================================================================
@ ipc_02009268  [arm]  addr=0x02009268 size=0x28  category=ipc (inferred)
@   - Contains a loop
@   - Calls: ipc_020092C8, sub_02009668, sub_02009108, sub_02009690
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02009268:
    .arm
    mov      r0, #1                   @ 02009268 0100a0e3
    bl       ipc_020092C8             @ 0200926C 150000eb
loc_02009270:
    bl       sub_02009668             @ 02009270 fc0000eb
    mov      r4, #1                   @ 02009274 0140a0e3
loc_02009278:
    mov      r0, r4                   @ 02009278 0400a0e1
    bl       sub_02009108             @ 0200927C a1ffffeb
    bl       sub_02009690             @ 02009280 020100eb
    cmp      r0, #0                   @ 02009284 000050e3
    beq      loc_02009278             @ 02009288 faffff0a
    pop      {r4, pc}                 @ 0200928C 1080bde8

@ ======================================================================
@ ipc_02009290  [arm]  addr=0x02009290 size=0x38  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
ipc_02009290:
    .arm
    push     {r4, lr}                 @ 02009290 10402de9
    mov      r4, r0                   @ 02009294 0040a0e1
    bl       os_disable_irq           @ 02009298 15f8ffeb
    ldr      r1, [pc, #0x20]          @ 0200929C 20109fe5 | ptr 0x0215C550
    ldr      r2, [r1, #0xc]           @ 020092A0 0c2091e5
    cmp      r2, #0                   @ 020092A4 000052e3
    streq    r4, [r1, #8]             @ 020092A8 08408105
    strne    r4, [r2]                 @ 020092AC 00408215
    str      r4, [r1, #0xc]           @ 020092B0 0c4081e5
    mov      r1, #0                   @ 020092B4 0010a0e3
    str      r1, [r4]                 @ 020092B8 001084e5
    bl       os_restore_irq           @ 020092BC 11f8ffeb
    pop      {r4, pc}                 @ 020092C0 1080bde8
    .word    0x0215C550          @ 020092C4

@ ======================================================================
@ ipc_020092C8  [arm]  addr=0x020092C8 size=0x84  category=ipc (inferred)
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq, ipc_0200934C, sub_02009108
@   - Called from 8 known site(s)
@ ======================================================================
ipc_020092C8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020092C8 f0472de9
    mov      r8, r0                   @ 020092CC 0080a0e1
    mov      r5, #0                   @ 020092D0 0050a0e3
    bl       os_disable_irq           @ 020092D4 06f8ffeb
    ldr      sb, [pc, #0x178]         @ 020092D8 78919fe5 | ptr 0x0215C550
    mov      r7, r0                   @ 020092DC 0070a0e1
    ldr      r1, [sb, #8]             @ 020092E0 081099e5
    cmp      r1, #0                   @ 020092E4 000051e3
    bne      loc_020092F8             @ 020092E8 0200001a
    bl       os_restore_irq           @ 020092EC 05f8ffeb
    mov      r0, #1                   @ 020092F0 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020092F4 f087bde8
loc_020092F8:
    ldr      r1, [sb, #0x1c]          @ 020092F8 1c1099e5
    cmp      r1, #8                   @ 020092FC 080051e3
    blt      ipc_0200934C             @ 02009300 110000ba
    tst      r8, #1                   @ 02009304 010018e3
    bne      loc_02009318             @ 02009308 0200001a
    bl       os_restore_irq           @ 0200930C fdf7ffeb
    mov      r0, r5                   @ 02009310 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02009314 f087bde8
loc_02009318:
    mov      r4, #1                   @ 02009318 0140a0e3
loc_0200931C:
    mov      r0, r4                   @ 0200931C 0400a0e1
    bl       sub_02009108             @ 02009320 78ffffeb
    ldr      r0, [sb, #0x1c]          @ 02009324 1c0099e5
    cmp      r0, #8                   @ 02009328 080050e3
    bge      loc_0200931C             @ 0200932C faffffaa
    ldr      r0, [sb, #8]             @ 02009330 080099e5
    cmp      r0, #0                   @ 02009334 000050e3
    bne      ipc_0200934C             @ 02009338 0300001a
    mov      r0, r7                   @ 0200933C 0700a0e1
    bl       os_restore_irq           @ 02009340 f0f7ffeb
    mov      r0, r4                   @ 02009344 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02009348 f087bde8

@ ======================================================================
@ ipc_0200934C  [arm]  addr=0x0200934C size=0x4C  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02006154, ipc_02009E58, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
ipc_0200934C:
    .arm
    ldr      r6, [pc, #0x108]         @ 0200934C 08619fe5
    mov      r1, #0x1800              @ 02009350 061ba0e3
    mov      r0, r6                   @ 02009354 0600a0e1
    bl       cache_mpu_02006154       @ 02009358 7df3ffeb
    ldr      r1, [sb, #8]             @ 0200935C 081099e5
    mov      r2, r5                   @ 02009360 0520a0e1
    mov      r0, #7                   @ 02009364 0700a0e3
    bl       ipc_02009E58             @ 02009368 ba0200eb
    cmp      r0, #0                   @ 0200936C 000050e3
    bge      loc_020093FC             @ 02009370 210000aa
    tst      r8, #1                   @ 02009374 010018e3
    bne      loc_0200938C             @ 02009378 0300001a
    mov      r0, r7                   @ 0200937C 0700a0e1
    bl       os_restore_irq           @ 02009380 e0f7ffeb
    mov      r0, r5                   @ 02009384 0500a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02009388 f087bde8
loc_0200938C:
    mov      sl, #7                   @ 0200938C 07a0a0e3
    mov      r4, #0x1800              @ 02009390 064ba0e3
    b        loc_020093D8             @ 02009394 0f0000ea

@ ======================================================================
@ sub_02009398  [arm]  addr=0x02009398 size=0xCC  category=unknown
@   - Contains a loop
@   - Calls: os_restore_irq, sub_02009108, os_disable_irq, cache_mpu_02006154, ipc_02009E58, sub_02009398, sub_02009668
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009398:
    .arm
    mov      r0, r7                   @ 02009398 0700a0e1
    bl       os_restore_irq           @ 0200939C d9f7ffeb
    mov      r0, r5                   @ 020093A0 0500a0e1
    bl       sub_02009108             @ 020093A4 57ffffeb
    bl       os_disable_irq           @ 020093A8 d1f7ffeb
    mov      r7, r0                   @ 020093AC 0070a0e1
    mov      r0, r6                   @ 020093B0 0600a0e1
    mov      r1, r4                   @ 020093B4 0410a0e1
    bl       cache_mpu_02006154       @ 020093B8 65f3ffeb
    ldr      r0, [sb, #8]             @ 020093BC 080099e5
    cmp      r0, #0                   @ 020093C0 000050e3
    bne      loc_020093D8             @ 020093C4 0300001a
    mov      r0, r7                   @ 020093C8 0700a0e1
    bl       os_restore_irq           @ 020093CC cdf7ffeb
    mov      r0, #1                   @ 020093D0 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020093D4 f087bde8
loc_020093D8:
    ldr      r0, [sb, #0x1c]          @ 020093D8 1c0099e5
    cmp      r0, #8                   @ 020093DC 080050e3
    bge      sub_02009398             @ 020093E0 ecffffaa
    ldr      r1, [sb, #8]             @ 020093E4 081099e5
    mov      r0, sl                   @ 020093E8 0a00a0e1
    mov      r2, r5                   @ 020093EC 0520a0e1
    bl       ipc_02009E58             @ 020093F0 980200eb
    cmp      r0, #0                   @ 020093F4 000050e3
    blt      sub_02009398             @ 020093F8 e6ffffba
loc_020093FC:
    ldr      r2, [sb, #0x18]          @ 020093FC 182099e5
    ldr      r3, [sb, #8]             @ 02009400 083099e5
    ldr      r1, [pc, #0x54]          @ 02009404 54109fe5 | ptr 0x0215C574
    add      r0, r2, #1               @ 02009408 010082e2
    str      r3, [r1, r2, lsl #2]     @ 0200940C 023181e7
    str      r0, [sb, #0x18]          @ 02009410 180089e5
    cmp      r0, #8                   @ 02009414 080050e3
    strgt    r5, [sb, #0x18]          @ 02009418 185089c5
    str      r5, [sb, #8]             @ 0200941C 085089e5
    str      r5, [sb, #0xc]           @ 02009420 0c5089e5
    ldr      r1, [sb, #0x1c]          @ 02009424 1c1099e5
    mov      r0, r7                   @ 02009428 0700a0e1
    add      r1, r1, #1               @ 0200942C 011081e2
    str      r1, [sb, #0x1c]          @ 02009430 1c1089e5
    ldr      r1, [sb, #0x20]          @ 02009434 201099e5
    add      r1, r1, #1               @ 02009438 011081e2
    str      r1, [sb, #0x20]          @ 0200943C 201089e5
    bl       os_restore_irq           @ 02009440 b0f7ffeb
    tst      r8, #2                   @ 02009444 020018e3
    beq      loc_02009450             @ 02009448 0000000a
    bl       sub_02009668             @ 0200944C 850000eb
loc_02009450:
    mov      r0, #1                   @ 02009450 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02009454 f087bde8
    .word    0x0215C550          @ 02009458
    .word    0x0215C820          @ 0200945C
    .word    0x0215C574          @ 02009460

@ ======================================================================
@ sub_02009464  [arm]  addr=0x02009464 size=0x6C  category=unknown
@   - Contains a loop
@   - Calls: sub_020094FC, sub_02009108, sub_02009668
@   - Called from 5 known site(s)
@ ======================================================================
sub_02009464:
    .arm
    push     {r3, r4, r5, lr}         @ 02009464 38402de9
    mov      r5, r0                   @ 02009468 0050a0e1
    bl       sub_020094FC             @ 0200946C 220000eb
    cmp      r0, #0                   @ 02009470 000050e3
    popne    {r3, r4, r5, pc}         @ 02009474 3880bd18
    mov      r4, #0                   @ 02009478 0040a0e3
loc_0200947C:
    mov      r0, r4                   @ 0200947C 0400a0e1
    bl       sub_02009108             @ 02009480 20ffffeb
    cmp      r0, #0                   @ 02009484 000050e3
    bne      loc_0200947C             @ 02009488 fbffff1a
    mov      r0, r5                   @ 0200948C 0500a0e1
    bl       sub_020094FC             @ 02009490 190000eb
    cmp      r0, #0                   @ 02009494 000050e3
    popne    {r3, r4, r5, pc}         @ 02009498 3880bd18
    bl       sub_02009668             @ 0200949C 710000eb
    mov      r0, r5                   @ 020094A0 0500a0e1
    bl       sub_020094FC             @ 020094A4 140000eb
    cmp      r0, #0                   @ 020094A8 000050e3
    popne    {r3, r4, r5, pc}         @ 020094AC 3880bd18
    mov      r4, #1                   @ 020094B0 0140a0e3
loc_020094B4:
    mov      r0, r4                   @ 020094B4 0400a0e1
    bl       sub_02009108             @ 020094B8 12ffffeb
    mov      r0, r5                   @ 020094BC 0500a0e1
    bl       sub_020094FC             @ 020094C0 0d0000eb
    cmp      r0, #0                   @ 020094C4 000050e3
    beq      loc_020094B4             @ 020094C8 f9ffff0a
    pop      {r3, r4, r5, pc}         @ 020094CC 3880bde8

@ ======================================================================
@ sub_020094D0  [arm]  addr=0x020094D0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 6 known site(s)
@ ======================================================================
sub_020094D0:
    .arm
    push     {r4, lr}                 @ 020094D0 10402de9
    bl       os_disable_irq           @ 020094D4 86f7ffeb
    ldr      r1, [pc, #0x18]          @ 020094D8 18109fe5 | ptr 0x0215C550
    ldr      r2, [r1, #8]             @ 020094DC 082091e5
    cmp      r2, #0                   @ 020094E0 000052e3
    ldreq    r4, [r1, #4]             @ 020094E4 04409105
    ldrne    r4, [r1, #0x20]          @ 020094E8 20409115
    bl       os_restore_irq           @ 020094EC 85f7ffeb
    mov      r0, r4                   @ 020094F0 0400a0e1
    pop      {r4, pc}                 @ 020094F4 1080bde8
    .word    0x0215C550          @ 020094F8

@ ======================================================================
@ sub_020094FC  [arm]  addr=0x020094FC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0200952C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020094FC:
    .arm
    push     {r4, lr}                 @ 020094FC 10402de9
    mov      r4, r0                   @ 02009500 0040a0e1
    bl       os_disable_irq           @ 02009504 7af7ffeb
    ldr      r1, [pc, #0x38]          @ 02009508 38109fe5 | ptr 0x0215C550
    ldr      r1, [r1, #4]             @ 0200950C 041091e5
    cmp      r4, r1                   @ 02009510 010054e1
    bls      sub_0200952C             @ 02009514 0400009a
    sub      r1, r4, r1               @ 02009518 011044e0
    cmp      r1, #0x80000000          @ 0200951C 020151e3
    movlo    r4, #0                   @ 02009520 0040a033
    movhs    r4, #1                   @ 02009524 0140a023
    b        loc_0200953C             @ 02009528 030000ea

@ ======================================================================
@ sub_0200952C  [arm]  addr=0x0200952C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200952C:
    .arm
    sub      r1, r1, r4               @ 0200952C 041041e0
    mov      r4, #1                   @ 02009530 0140a0e3
    cmp      r1, #0x80000000          @ 02009534 020151e3
    movhs    r4, #0                   @ 02009538 0040a023
loc_0200953C:
    bl       os_restore_irq           @ 0200953C 71f7ffeb
    mov      r0, r4                   @ 02009540 0400a0e1
    pop      {r4, pc}                 @ 02009544 1080bde8
    .word    0x0215C550          @ 02009548

@ ======================================================================
@ sub_0200954C  [arm]  addr=0x0200954C size=0x3C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200954C:
    .arm
    push     {r4, lr}                 @ 0200954C 10402de9
    bl       os_disable_irq           @ 02009550 67f7ffeb
    ldr      r1, [pc, #0x28]          @ 02009554 28109fe5 | ptr 0x0215C550
    mov      r4, #0                   @ 02009558 0040a0e3
    ldr      r1, [r1]                 @ 0200955C 001091e5
    cmp      r1, #0                   @ 02009560 000051e3
    beq      loc_02009578             @ 02009564 0300000a
loc_02009568:
    ldr      r1, [r1]                 @ 02009568 001091e5
    add      r4, r4, #1               @ 0200956C 014084e2
    cmp      r1, #0                   @ 02009570 000051e3
    bne      loc_02009568             @ 02009574 fbffff1a
loc_02009578:
    bl       os_restore_irq           @ 02009578 62f7ffeb
    mov      r0, r4                   @ 0200957C 0400a0e1
    pop      {r4, pc}                 @ 02009580 1080bde8
    .word    0x0215C550          @ 02009584

@ ======================================================================
@ sub_02009588  [arm]  addr=0x02009588 size=0x3C  category=unknown
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009588:
    .arm
    push     {r4, lr}                 @ 02009588 10402de9
    bl       os_disable_irq           @ 0200958C 58f7ffeb
    ldr      r1, [pc, #0x28]          @ 02009590 28109fe5 | ptr 0x0215C550
    mov      r4, #0                   @ 02009594 0040a0e3
    ldr      r1, [r1, #8]             @ 02009598 081091e5
    cmp      r1, #0                   @ 0200959C 000051e3
    beq      loc_020095B4             @ 020095A0 0300000a
loc_020095A4:
    ldr      r1, [r1]                 @ 020095A4 001091e5
    add      r4, r4, #1               @ 020095A8 014084e2
    cmp      r1, #0                   @ 020095AC 000051e3
    bne      loc_020095A4             @ 020095B0 fbffff1a
loc_020095B4:
    bl       os_restore_irq           @ 020095B4 53f7ffeb
    mov      r0, r4                   @ 020095B8 0400a0e1
    pop      {r4, pc}                 @ 020095BC 1080bde8
    .word    0x0215C550          @ 020095C0

@ ======================================================================
@ sub_020095C4  [arm]  addr=0x020095C4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200954C, sub_02009588
@   - Called from 1 known site(s)
@ ======================================================================
sub_020095C4:
    .arm
    push     {r4, lr}                 @ 020095C4 10402de9
    bl       sub_0200954C             @ 020095C8 dfffffeb
    mov      r4, r0                   @ 020095CC 0040a0e1
    bl       sub_02009588             @ 020095D0 ecffffeb
    rsb      r1, r4, #0x100           @ 020095D4 011c64e2
    sub      r0, r1, r0               @ 020095D8 000041e0
    pop      {r4, pc}                 @ 020095DC 1080bde8

@ ======================================================================
@ sub_020095E0  [arm]  addr=0x020095E0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02009770, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_020095E0:
    .arm
    push     {r3, r4, r5, lr}         @ 020095E0 38402de9
    mov      r5, r1                   @ 020095E4 0150a0e1
    bl       os_disable_irq           @ 020095E8 41f7ffeb
    mov      r4, r0                   @ 020095EC 0040a0e1
    mov      r0, r5                   @ 020095F0 0500a0e1
    bl       sub_02009770             @ 020095F4 5d0000eb
    mov      r0, r4                   @ 020095F8 0400a0e1
    bl       os_restore_irq           @ 020095FC 41f7ffeb
    pop      {r3, r4, r5, pc}         @ 02009600 3880bde8

@ ======================================================================
@ sub_02009604  [arm]  addr=0x02009604 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_02009DE8, sub_020096D8, sub_02009E34, sub_02007370
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009604:
    .arm
    push     {r4, r5, r6, lr}         @ 02009604 70402de9
    mov      r4, #7                   @ 02009608 0740a0e3
    ldr      r1, [pc, #0x50]          @ 0200960C 50109fe5 | func pointer
    mov      r0, r4                   @ 02009610 0400a0e1
    bl       sub_02009DE8             @ 02009614 f30100eb
    bl       sub_020096D8             @ 02009618 2e0000eb
    cmp      r0, #0                   @ 0200961C 000050e3
    popeq    {r4, r5, r6, pc}         @ 02009620 7080bd08
    mov      r0, r4                   @ 02009624 0400a0e1
    mov      r1, #1                   @ 02009628 0110a0e3
    bl       sub_02009E34             @ 0200962C 000200eb
    cmp      r0, #0                   @ 02009630 000050e3
    popne    {r4, r5, r6, pc}         @ 02009634 7080bd18
    mov      r5, r4                   @ 02009638 0450a0e1
    mov      r6, #0x32                @ 0200963C 3260a0e3
    mov      r4, #1                   @ 02009640 0140a0e3
loc_02009644:
    mov      r0, r6                   @ 02009644 0600a0e1
    bl       sub_02007370             @ 02009648 48f7ffeb
    mov      r0, r5                   @ 0200964C 0500a0e1
    mov      r1, r4                   @ 02009650 0410a0e1
    bl       sub_02009E34             @ 02009654 f60100eb
    cmp      r0, #0                   @ 02009658 000050e3
    beq      loc_02009644             @ 0200965C f8ffff0a
    pop      {r4, r5, r6, pc}         @ 02009660 7080bde8
    .word    0x020095E0          @ 02009664 | func pointer -> sub_020095E0

@ ======================================================================
@ sub_02009668  [arm]  addr=0x02009668 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02009668:
    .arm
    push     {r3, r4, r5, lr}         @ 02009668 38402de9
    mov      r5, #7                   @ 0200966C 0750a0e3
    mov      r4, #0                   @ 02009670 0040a0e3

@ ======================================================================
@ ipc_02009674  [arm]  addr=0x02009674 size=0x1C  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: ipc_02009E58, ipc_02009674
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02009674:
    .arm
    mov      r0, r5                   @ 02009674 0500a0e1
    mov      r1, r4                   @ 02009678 0410a0e1
    mov      r2, r4                   @ 0200967C 0420a0e1
    bl       ipc_02009E58             @ 02009680 f40100eb
    cmp      r0, #0                   @ 02009684 000050e3
    blt      ipc_02009674             @ 02009688 f9ffffba
    pop      {r3, r4, r5, pc}         @ 0200968C 3880bde8

@ ======================================================================
@ sub_02009690  [arm]  addr=0x02009690 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_02009690:
    .arm
    push     {r4, lr}                 @ 02009690 10402de9
    bl       os_disable_irq           @ 02009694 16f7ffeb
    ldr      r1, [pc, #0x34]          @ 02009698 34109fe5 | ptr 0x0215C550
    ldr      r4, [r1]                 @ 0200969C 004091e5
    cmp      r4, #0                   @ 020096A0 000054e3
    bne      loc_020096B4             @ 020096A4 0200001a
    bl       os_restore_irq           @ 020096A8 16f7ffeb
    mov      r0, #0                   @ 020096AC 0000a0e3
    pop      {r4, pc}                 @ 020096B0 1080bde8
loc_020096B4:
    ldr      r2, [r4]                 @ 020096B4 002094e5
    str      r2, [r1]                 @ 020096B8 002081e5
    cmp      r2, #0                   @ 020096BC 000052e3
    moveq    r2, #0                   @ 020096C0 0020a003
    streq    r2, [r1, #0x10]          @ 020096C4 10208105
    bl       os_restore_irq           @ 020096C8 0ef7ffeb
    mov      r0, r4                   @ 020096CC 0400a0e1
    pop      {r4, pc}                 @ 020096D0 1080bde8
    .word    0x0215C550          @ 020096D4

@ ======================================================================
@ sub_020096D8  [arm]  addr=0x020096D8 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005BE0, os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_020096D8:
    .arm
    push     {r4, lr}                 @ 020096D8 10402de9
    bl       sub_02005BE0             @ 020096DC 3ff1ffeb
    cmp      r0, #0                   @ 020096E0 000050e3
    moveq    r0, #1                   @ 020096E4 0100a003
    popeq    {r4, pc}                 @ 020096E8 1080bd08
    bl       os_disable_irq           @ 020096EC 00f7ffeb
    ldr      r1, [pc, #0x1c]          @ 020096F0 1c109fe5
    mov      r2, #0x10                @ 020096F4 1020a0e3
    str      r2, [r1]                 @ 020096F8 002081e5
    ldr      r4, [r1]                 @ 020096FC 004091e5
    bl       os_restore_irq           @ 02009700 00f7ffeb
    mov      r0, #1                   @ 02009704 0100a0e3
    cmp      r4, #0                   @ 02009708 000054e3
    moveq    r0, #0                   @ 0200970C 0000a003
    pop      {r4, pc}                 @ 02009710 1080bde8
    .word    0x04FFF200          @ 02009714

@ ======================================================================
@ sub_02009718  [arm]  addr=0x02009718 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009718:
    .arm
    mov      ip, #0                   @ 02009718 00c0a0e3
    ldr      r3, [pc, #0x28]          @ 0200971C 28309fe5
    mov      r1, ip                   @ 02009720 0c10a0e1
    mov      r0, #0xc                 @ 02009724 0c00a0e3

@ ======================================================================
@ sub_02009728  [arm]  addr=0x02009728 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02009728
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009728:
    .arm
    mul      r2, ip, r0               @ 02009728 9c0002e0
    str      r1, [r3, r2]             @ 0200972C 021083e7
    add      r2, r3, r2               @ 02009730 022083e0
    str      r1, [r2, #4]             @ 02009734 041082e5
    add      ip, ip, #1               @ 02009738 01c08ce2
    strb     r1, [r2, #8]             @ 0200973C 0810c2e5
    cmp      ip, #8                   @ 02009740 08005ce3
    blt      sub_02009728             @ 02009744 f7ffffba
    bx       lr                       @ 02009748 1eff2fe1
    .word    0x0215E020          @ 0200974C

@ ======================================================================
@ sub_02009750  [arm]  addr=0x02009750 size=0x20  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009750:
    .arm
    ldr      r2, [pc, #0x14]          @ 02009750 14209fe5
    mov      r1, #0xc                 @ 02009754 0c10a0e3
    mla      r1, r0, r1, r2           @ 02009758 902121e0
    ldrb     r0, [r1, #8]             @ 0200975C 0800d1e5
    add      r0, r0, #1               @ 02009760 010080e2
    strb     r0, [r1, #8]             @ 02009764 0800c1e5
    bx       lr                       @ 02009768 1eff2fe1
    .word    0x0215E020          @ 0200976C

@ ======================================================================
@ sub_02009770  [arm]  addr=0x02009770 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009770:
    .arm
    push     {r3, lr}                 @ 02009770 08402de9
    ldr      r3, [pc, #0x34]          @ 02009774 34309fe5
    and      r2, r0, #0xff            @ 02009778 ff2000e2
    mov      r1, #0xc                 @ 0200977C 0c10a0e3
    mla      r3, r2, r1, r3           @ 02009780 923123e0
    asr      r1, r0, #8               @ 02009784 4014a0e1
    ldrb     r0, [r3, #8]             @ 02009788 0800d3e5
    and      r1, r1, #0xff            @ 0200978C ff1001e2
    cmp      r1, r0                   @ 02009790 000051e1
    popne    {r3, pc}                 @ 02009794 0880bd18
    ldr      r1, [r3]                 @ 02009798 001093e5
    cmp      r1, #0                   @ 0200979C 000051e3
    popeq    {r3, pc}                 @ 020097A0 0880bd08
    ldr      r0, [r3, #4]             @ 020097A4 040093e5
    blx      r1                       @ 020097A8 31ff2fe1
    pop      {r3, pc}                 @ 020097AC 0880bde8
    .word    0x0215E020          @ 020097B0

@ ======================================================================
@ sub_020097B4  [arm]  addr=0x020097B4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020097B4:
    .arm
    push     {r4, lr}                 @ 020097B4 10402de9
    ldr      r4, [pc, #0x18]          @ 020097B8 18409fe5
    mov      r1, #4                   @ 020097BC 0410a0e3
    ldr      r0, [r4]                 @ 020097C0 000094e5
    add      r0, r0, #4               @ 020097C4 040080e2
    bl       cache_mpu_0200611C       @ 020097C8 53f2ffeb
    ldr      r0, [r4]                 @ 020097CC 000094e5
    ldr      r0, [r0, #4]             @ 020097D0 040090e5
    pop      {r4, pc}                 @ 020097D4 1080bde8
    .word    0x0215E080          @ 020097D8

@ ======================================================================
@ sub_020097DC  [arm]  addr=0x020097DC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020097DC:
    .arm
    push     {r4, lr}                 @ 020097DC 10402de9
    ldr      r4, [pc, #0x14]          @ 020097E0 14409fe5
    mov      r1, #4                   @ 020097E4 0410a0e3
    ldr      r0, [r4]                 @ 020097E8 000094e5
    bl       cache_mpu_0200611C       @ 020097EC 4af2ffeb
    ldr      r0, [r4]                 @ 020097F0 000094e5
    ldr      r0, [r0]                 @ 020097F4 000090e5
    pop      {r4, pc}                 @ 020097F8 1080bde8
    .word    0x0215E080          @ 020097FC

@ ======================================================================
@ sub_02009800  [arm]  addr=0x02009800 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009800:
    .arm
    push     {r3, r4, r5, lr}         @ 02009800 38402de9
    mov      lr, #0                   @ 02009804 00e0a0e3
    str      lr, [r0, #4]             @ 02009808 04e080e5
    strh     lr, [r0, #8]             @ 0200980C b8e0c0e1
    strh     lr, [r0, #0xa]           @ 02009810 bae0c0e1
    str      lr, [r0]                 @ 02009814 00e080e5
    mvn      r3, #0                   @ 02009818 0030e0e3
    mov      ip, lr                   @ 0200981C 0ec0a0e1
    mov      r1, #0x24                @ 02009820 2410a0e3

@ ======================================================================
@ sub_02009824  [arm]  addr=0x02009824 size=0xC  category=unknown
@   - Uses multiply instructions
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009824:
    .arm
    mla      r5, lr, r1, r0           @ 02009824 9e0125e0
    mov      r4, ip                   @ 02009828 0c40a0e1
    str      ip, [r5, #0x40]          @ 0200982C 40c085e5

@ ======================================================================
@ sub_02009830  [arm]  addr=0x02009830 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009830, sub_02009824
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009830:
    .arm
    add      r2, r5, r4, lsl #1       @ 02009830 842085e0
    add      r4, r4, #1               @ 02009834 014084e2
    strh     r3, [r2, #0x20]          @ 02009838 b032c2e1
    cmp      r4, #0x10                @ 0200983C 100054e3
    blt      sub_02009830             @ 02009840 faffffba
    add      lr, lr, #1               @ 02009844 01e08ee2
    cmp      lr, #0x10                @ 02009848 10005ee3
    blt      sub_02009824             @ 0200984C f4ffffba
    mov      r3, #0                   @ 02009850 0030a0e3
    mvn      r2, #0                   @ 02009854 0020e0e3

@ ======================================================================
@ sub_02009858  [arm]  addr=0x02009858 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009858, cache_mpu_02006154
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009858:
    .arm
    add      r1, r0, r3, lsl #1       @ 02009858 831080e0
    add      r1, r1, #0x200           @ 0200985C 021c81e2
    add      r3, r3, #1               @ 02009860 013083e2
    strh     r2, [r1, #0x60]          @ 02009864 b026c1e1
    cmp      r3, #0x10                @ 02009868 100053e3
    blt      sub_02009858             @ 0200986C f9ffffba
    mov      r1, #0x280               @ 02009870 0a1da0e3
    bl       cache_mpu_02006154       @ 02009874 36f2ffeb
    pop      {r3, r4, r5, pc}         @ 02009878 3880bde8

@ ======================================================================
@ sub_0200987C  [arm]  addr=0x0200987C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02009894
@   - Called from 1 known site(s)
@ ======================================================================
sub_0200987C:
    .arm
    ldr      r1, [pc, #0x60]          @ 0200987C 60109fe5
    cmp      r0, r1                   @ 02009880 010050e1
    movlt    r0, r1                   @ 02009884 0100a0b1
    blt      sub_02009894             @ 02009888 010000ba
    cmp      r0, #0                   @ 0200988C 000050e3
    movgt    r0, #0                   @ 02009890 0000a0c3

@ ======================================================================
@ sub_02009894  [arm]  addr=0x02009894 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020098D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009894:
    .arm
    add      r1, r0, #0xd3            @ 02009894 d31080e2
    mvn      r2, #0xef                @ 02009898 ef20e0e3
    cmp      r0, r2                   @ 0200989C 020050e1
    ldr      r3, [pc, #0x40]          @ 020098A0 40309fe5 | ptr 0x0211B854
    add      r1, r1, #0x200           @ 020098A4 021c81e2
    ldrb     r3, [r3, r1]             @ 020098A8 0130d3e7
    movlt    r0, #3                   @ 020098AC 0300a0b3
    blt      sub_020098D4             @ 020098B0 070000ba
    add      r1, r2, #0x78            @ 020098B4 781082e2
    cmp      r0, r1                   @ 020098B8 010050e1
    movlt    r0, #2                   @ 020098BC 0200a0b3
    blt      sub_020098D4             @ 020098C0 030000ba
    add      r1, r2, #0xb4            @ 020098C4 b41082e2
    cmp      r0, r1                   @ 020098C8 010050e1
    movlt    r0, #1                   @ 020098CC 0100a0b3
    movge    r0, #0                   @ 020098D0 0000a0a3

@ ======================================================================
@ sub_020098D4  [arm]  addr=0x020098D4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020098D4:
    .arm
    orr      r0, r3, r0, lsl #8       @ 020098D4 000483e1
    lsl      r0, r0, #0x10            @ 020098D8 0008a0e1
    lsr      r0, r0, #0x10            @ 020098DC 2008a0e1
    bx       lr                       @ 020098E0 1eff2fe1
    .word    0xFFFFFD2D          @ 020098E4
    .word    0x0211B854          @ 020098E8

@ ======================================================================
@ sub_020098EC  [arm]  addr=0x020098EC size=0xD0  category=unknown
@   - Contains a loop
@   - Calls: thunk_02009010, thunk_02009024, cache_mpu_02006138
@   - Called from 1 known site(s)
@ ======================================================================
sub_020098EC:
    .arm
    push     {r4, r5, r6, lr}         @ 020098EC 70402de9
    mov      r6, r0                   @ 020098F0 0060a0e1
    mov      r5, r1                   @ 020098F4 0150a0e1
    mov      r4, r2                   @ 020098F8 0240a0e1
    bl       thunk_02009010           @ 020098FC c3fdffeb
    add      r3, r6, r5, lsl #3       @ 02009900 853186e0
    ldr      r2, [r3, #0x18]          @ 02009904 182093e5
    cmp      r2, #0                   @ 02009908 000052e3
    beq      loc_0200997C             @ 0200990C 1a00000a
    cmp      r4, r2                   @ 02009910 020054e1
    bne      loc_02009920             @ 02009914 0100001a
    bl       thunk_02009024           @ 02009918 c1fdffeb
    pop      {r4, r5, r6, pc}         @ 0200991C 7080bde8
loc_02009920:
    add      r1, r6, #0x18            @ 02009920 181086e2
    ldr      r0, [r2, #0x18]          @ 02009924 180092e5
    add      ip, r1, r5, lsl #3       @ 02009928 85c181e0
    cmp      ip, r0                   @ 0200992C 00005ce1
    bne      loc_02009948             @ 02009930 0400001a
    ldr      r0, [r3, #0x1c]          @ 02009934 1c0093e5
    mov      r1, #0x3c                @ 02009938 3c10a0e3
    str      r0, [r2, #0x18]          @ 0200993C 180082e5
    ldr      r0, [r3, #0x18]          @ 02009940 180093e5
    b        loc_02009978             @ 02009944 0b0000ea
loc_02009948:
    cmp      r0, #0                   @ 02009948 000050e3
    beq      loc_02009968             @ 0200994C 0500000a
loc_02009950:
    ldr      r1, [r0, #4]             @ 02009950 041090e5
    cmp      ip, r1                   @ 02009954 01005ce1
    beq      loc_02009968             @ 02009958 0200000a
    mov      r0, r1                   @ 0200995C 0100a0e1
    cmp      r1, #0                   @ 02009960 000051e3
    bne      loc_02009950             @ 02009964 f9ffff1a
loc_02009968:
    add      r1, r6, r5, lsl #3       @ 02009968 851186e0
    ldr      r2, [r1, #0x1c]          @ 0200996C 1c2091e5
    mov      r1, #8                   @ 02009970 0810a0e3
    str      r2, [r0, #4]             @ 02009974 042080e5
loc_02009978:
    bl       cache_mpu_02006138       @ 02009978 eef1ffeb
loc_0200997C:
    add      r0, r6, #0x18            @ 0200997C 180086e2
    ldr      r1, [r4, #0x18]          @ 02009980 181094e5
    add      r0, r0, r5, lsl #3       @ 02009984 850180e0
    str      r0, [r4, #0x18]          @ 02009988 180084e5
    add      r0, r6, r5, lsl #3       @ 0200998C 850186e0
    str      r1, [r0, #0x1c]          @ 02009990 1c1080e5
    str      r4, [r0, #0x18]          @ 02009994 184080e5
    bl       thunk_02009024           @ 02009998 a1fdffeb
    mov      r5, #0x3c                @ 0200999C 3c50a0e3
    mov      r0, r6                   @ 020099A0 0600a0e1
    mov      r1, r5                   @ 020099A4 0510a0e1
    bl       cache_mpu_02006138       @ 020099A8 e2f1ffeb
    mov      r0, r4                   @ 020099AC 0400a0e1
    mov      r1, r5                   @ 020099B0 0510a0e1
    bl       cache_mpu_02006138       @ 020099B4 dff1ffeb
    pop      {r4, r5, r6, pc}         @ 020099B8 7080bde8

@ ======================================================================
@ sub_020099BC  [arm]  addr=0x020099BC size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02009010
@   - Called from 1 known site(s)
@ ======================================================================
sub_020099BC:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020099BC f0412de9
    mov      r7, r0                   @ 020099C0 0070a0e1
    bl       thunk_02009010           @ 020099C4 91fdffeb
    mov      r6, #0                   @ 020099C8 0060a0e3
    add      r5, r7, #0x18            @ 020099CC 185087e2
    mov      r8, #8                   @ 020099D0 0880a0e3
    mov      r4, #0x3c                @ 020099D4 3c40a0e3

@ ======================================================================
@ sub_020099D8  [arm]  addr=0x020099D8 size=0x7C  category=unknown
@   - Contains a loop
@   - Calls: cache_mpu_02006138, sub_020099D8, thunk_02009024
@   - Called from 1 known site(s)
@ ======================================================================
sub_020099D8:
    .arm
    add      r1, r7, r6, lsl #3       @ 020099D8 861187e0
    ldr      r0, [r1, #0x18]          @ 020099DC 180091e5
    cmp      r0, #0                   @ 020099E0 000050e3
    beq      loc_02009A40             @ 020099E4 1500000a
    ldr      r3, [r0, #0x18]          @ 020099E8 183090e5
    add      r2, r5, r6, lsl #3       @ 020099EC 862185e0
    cmp      r2, r3                   @ 020099F0 030052e1
    bne      loc_02009A08             @ 020099F4 0300001a
    ldr      r2, [r1, #0x1c]          @ 020099F8 1c2091e5
    mov      r1, r4                   @ 020099FC 0410a0e1
    str      r2, [r0, #0x18]          @ 02009A00 182080e5
    b        loc_02009A3C             @ 02009A04 0c0000ea
loc_02009A08:
    cmp      r3, #0                   @ 02009A08 000053e3
    beq      loc_02009A28             @ 02009A0C 0500000a
loc_02009A10:
    ldr      r0, [r3, #4]             @ 02009A10 040093e5
    cmp      r2, r0                   @ 02009A14 000052e1
    beq      loc_02009A28             @ 02009A18 0200000a
    mov      r3, r0                   @ 02009A1C 0030a0e1
    cmp      r0, #0                   @ 02009A20 000050e3
    bne      loc_02009A10             @ 02009A24 f9ffff1a
loc_02009A28:
    add      r0, r7, r6, lsl #3       @ 02009A28 860187e0
    ldr      r2, [r0, #0x1c]          @ 02009A2C 1c2090e5
    mov      r0, r3                   @ 02009A30 0300a0e1
    mov      r1, r8                   @ 02009A34 0810a0e1
    str      r2, [r3, #4]             @ 02009A38 042083e5
loc_02009A3C:
    bl       cache_mpu_02006138       @ 02009A3C bdf1ffeb
loc_02009A40:
    add      r6, r6, #1               @ 02009A40 016086e2
    cmp      r6, #4                   @ 02009A44 040056e3
    blt      sub_020099D8             @ 02009A48 e2ffffba
    bl       thunk_02009024           @ 02009A4C 74fdffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 02009A50 f081bde8

@ ======================================================================
@ sub_02009A54  [arm]  addr=0x02009A54 size=0x48  category=unknown
@   - Contains a loop
@   - Calls: thunk_02009010, cache_mpu_02006138, thunk_02009024
@   - Called from 2 known site(s)
@ ======================================================================
sub_02009A54:
    .arm
    push     {r4, r5, r6, lr}         @ 02009A54 70402de9
    mov      r4, r0                   @ 02009A58 0040a0e1
    bl       thunk_02009010           @ 02009A5C 6bfdffeb
    ldr      r0, [r4, #0x18]          @ 02009A60 180094e5
    cmp      r0, #0                   @ 02009A64 000050e3
    beq      loc_02009A94             @ 02009A68 0900000a
    mov      r5, #0                   @ 02009A6C 0050a0e3
    mov      r4, #8                   @ 02009A70 0840a0e3
loc_02009A74:
    ldr      r6, [r0, #4]             @ 02009A74 046090e5
    mov      r1, r4                   @ 02009A78 0410a0e1
    str      r5, [r0]                 @ 02009A7C 005080e5
    str      r5, [r0, #4]             @ 02009A80 045080e5
    bl       cache_mpu_02006138       @ 02009A84 abf1ffeb
    mov      r0, r6                   @ 02009A88 0600a0e1
    cmp      r6, #0                   @ 02009A8C 000056e3
    bne      loc_02009A74             @ 02009A90 f7ffff1a
loc_02009A94:
    bl       thunk_02009024           @ 02009A94 62fdffeb
    pop      {r4, r5, r6, pc}         @ 02009A98 7080bde8

@ ======================================================================
@ sub_02009A9C  [arm]  addr=0x02009A9C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009A9C:
    .arm
    sub      sp, sp, #8               @ 02009A9C 08d04de2
    mov      r1, #0                   @ 02009AA0 0010a0e3
    str      r1, [sp]                 @ 02009AA4 00108de5
    str      r1, [sp, #4]             @ 02009AA8 04108de5
    str      r1, [r0]                 @ 02009AAC 001080e5
    str      r1, [r0, #4]             @ 02009AB0 041080e5
    add      sp, sp, #8               @ 02009AB4 08d08de2
    bx       lr                       @ 02009AB8 1eff2fe1

@ ======================================================================
@ sub_02009ABC  [arm]  addr=0x02009ABC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009ABC:
    .arm
    push     {r3, r4, r5, lr}         @ 02009ABC 38402de9
    ldr      r4, [r2]                 @ 02009AC0 004092e5
    ldr      r3, [r0, #0x38]          @ 02009AC4 383090e5
    cmp      r4, r3                   @ 02009AC8 030054e1
    bhs      loc_02009C60             @ 02009ACC 6300002a
    mov      ip, #0                   @ 02009AD0 00c0a0e3

@ ======================================================================
@ sub_02009AD4  [arm]  addr=0x02009AD4 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009AD4:
    .arm
    add      r3, r0, r4, lsl #2       @ 02009AD4 043180e0
    ldr      r4, [r3, #0x3c]          @ 02009AD8 3c4093e5
    and      r3, r4, #0xff            @ 02009ADC ff3004e2
    strb     r4, [r1]                 @ 02009AE0 0040c1e5
    cmp      r3, #0x10                @ 02009AE4 100053e3
    lsr      r4, r4, #8               @ 02009AE8 2444a0e1
    bgt      loc_02009B1C             @ 02009AEC 0a0000ca
    cmp      r3, #0x10                @ 02009AF0 100053e3
    bge      loc_02009B68             @ 02009AF4 1b0000aa
    cmp      r3, #5                   @ 02009AF8 050053e3
    addls    pc, pc, r3, lsl #2       @ 02009AFC 03f18f90
    b        loc_02009C48             @ 02009B00 500000ea
    .word    0xEA00004F          @ 02009B04
    .word    0xEA000006          @ 02009B08
    .word    0xEA000005          @ 02009B0C
    .word    0xEA000004          @ 02009B10
    .word    0xEA000003          @ 02009B14
    .word    0xEA000002          @ 02009B18
loc_02009B1C:
    cmp      r3, #0x11                @ 02009B1C 110053e3
    beq      loc_02009BDC             @ 02009B20 2d00000a
    b        loc_02009C48             @ 02009B24 470000ea
    .word    0xE080E004          @ 02009B28
    .word    0xE190C0B4          @ 02009B2C
    .word    0xE1DE50B2          @ 02009B30
    .word    0xE1DE40B4          @ 02009B34
    .word    0xE1DE30B6          @ 02009B38
    .word    0xE1DE00B8          @ 02009B3C
    .word    0xE1C1C0B2          @ 02009B40
    .word    0xE1C150B4          @ 02009B44
    .word    0xE1C100BA          @ 02009B48
    .word    0xE1C140B6          @ 02009B4C
    .word    0xE1C130B8          @ 02009B50
    .word    0xE5921000          @ 02009B54
    .word    0xE3A00001          @ 02009B58
    .word    0xE2811001          @ 02009B5C
    .word    0xE5821000          @ 02009B60
    .word    0xE8BD8038          @ 02009B64
loc_02009B68:
    add      lr, r0, r4               @ 02009B68 04e080e0
    b        loc_02009BBC             @ 02009B6C 120000ea

@ ======================================================================
@ sub_02009B70  [arm]  addr=0x02009B70 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02009B70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009B70:
    .arm
    mov      r0, #0xc                 @ 02009B70 0c00a0e3
    mla      r0, r5, r0, lr           @ 02009B74 95e020e0
    ldrh     lr, [r0, #2]             @ 02009B78 b2e0d0e1
    ldrh     ip, [r0, #4]             @ 02009B7C b4c0d0e1
    ldrh     r5, [r0, #6]             @ 02009B80 b650d0e1
    ldrh     r4, [r0, #8]             @ 02009B84 b840d0e1
    ldrh     r3, [r0, #0xa]           @ 02009B88 ba30d0e1
    ldrh     r0, [r0, #0xc]           @ 02009B8C bc00d0e1
    strh     lr, [r1]                 @ 02009B90 b0e0c1e1
    strh     ip, [r1, #2]             @ 02009B94 b2c0c1e1
    strh     r0, [r1, #0xa]           @ 02009B98 ba00c1e1
    strh     r5, [r1, #4]             @ 02009B9C b450c1e1
    strh     r4, [r1, #6]             @ 02009BA0 b640c1e1
    strh     r3, [r1, #8]             @ 02009BA4 b830c1e1
    ldr      r1, [r2, #4]             @ 02009BA8 041092e5
    mov      r0, #1                   @ 02009BAC 0100a0e3
    add      r1, r1, #1               @ 02009BB0 011081e2
    str      r1, [r2, #4]             @ 02009BB4 041082e5
    pop      {r3, r4, r5, pc}         @ 02009BB8 3880bde8
loc_02009BBC:
    ldrb     r4, [lr, #1]             @ 02009BBC 0140dee5
    ldrb     r3, [lr]                 @ 02009BC0 0030dee5
    ldr      r5, [r2, #4]             @ 02009BC4 045092e5
    sub      r3, r4, r3               @ 02009BC8 033044e0
    add      r3, r3, #1               @ 02009BCC 013083e2
    cmp      r5, r3                   @ 02009BD0 030055e1
    blo      sub_02009B70             @ 02009BD4 e5ffff3a
    b        loc_02009C48             @ 02009BD8 1a0000ea
loc_02009BDC:
    add      r5, r0, r4               @ 02009BDC 045080e0
    b        loc_02009C3C             @ 02009BE0 150000ea

@ ======================================================================
@ sub_02009BE4  [arm]  addr=0x02009BE4 size=0x84  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02009BE4, sub_02009AD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009BE4:
    .arm
    ldrb     r4, [r5, r3]             @ 02009BE4 0340d5e7
    cmp      r4, #0                   @ 02009BE8 000054e3
    beq      loc_02009C48             @ 02009BEC 1500000a
    mov      r0, #0xc                 @ 02009BF0 0c00a0e3
    mla      r0, r3, r0, r5           @ 02009BF4 935020e0
    ldrh     r5, [r0, #8]             @ 02009BF8 b850d0e1
    ldrh     r4, [r0, #0xa]           @ 02009BFC ba40d0e1
    ldrh     lr, [r0, #0xc]           @ 02009C00 bce0d0e1
    ldrh     ip, [r0, #0xe]           @ 02009C04 bec0d0e1
    ldrh     r3, [r0, #0x10]          @ 02009C08 b031d0e1
    ldrh     r0, [r0, #0x12]          @ 02009C0C b201d0e1
    strh     r5, [r1]                 @ 02009C10 b050c1e1
    strh     r4, [r1, #2]             @ 02009C14 b240c1e1
    strh     r0, [r1, #0xa]           @ 02009C18 ba00c1e1
    strh     lr, [r1, #4]             @ 02009C1C b4e0c1e1
    strh     ip, [r1, #6]             @ 02009C20 b6c0c1e1
    strh     r3, [r1, #8]             @ 02009C24 b830c1e1
    ldr      r1, [r2, #4]             @ 02009C28 041092e5
    mov      r0, #1                   @ 02009C2C 0100a0e3
    add      r1, r1, #1               @ 02009C30 011081e2
    str      r1, [r2, #4]             @ 02009C34 041082e5
    pop      {r3, r4, r5, pc}         @ 02009C38 3880bde8
loc_02009C3C:
    ldr      r3, [r2, #4]             @ 02009C3C 043092e5
    cmp      r3, #8                   @ 02009C40 080053e3
    blo      sub_02009BE4             @ 02009C44 e6ffff3a
loc_02009C48:
    ldr      lr, [r2]                 @ 02009C48 00e092e5
    ldr      r3, [r0, #0x38]          @ 02009C4C 383090e5
    add      r4, lr, #1               @ 02009C50 01408ee2
    stm      r2, {r4, ip}             @ 02009C54 101082e8
    cmp      r4, r3                   @ 02009C58 030054e1
    blo      sub_02009AD4             @ 02009C5C 9cffff3a
loc_02009C60:
    mov      r0, #0                   @ 02009C60 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02009C64 3880bde8

@ ======================================================================
@ thunk_02009C68  [arm]  addr=0x02009C68 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02009C68:
    .arm
    ldr      r0, [r0, #0x38]          @ 02009C68 380090e5
    bx       lr                       @ 02009C6C 1eff2fe1

@ ======================================================================
@ sub_02009C70  [arm]  addr=0x02009C70 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02009010, cache_mpu_02006138, thunk_02009024
@   - Called from 2 known site(s)
@ ======================================================================
sub_02009C70:
    .arm
    push     {r4, r5, r6, lr}         @ 02009C70 70402de9
    mov      r6, r0                   @ 02009C74 0060a0e1
    mov      r5, r1                   @ 02009C78 0150a0e1
    mov      r4, r2                   @ 02009C7C 0240a0e1
    bl       thunk_02009010           @ 02009C80 e2fcffeb
    add      r0, r6, #0x3c            @ 02009C84 3c0086e2
    add      r2, r6, r5, lsl #2       @ 02009C88 052186e0
    add      r0, r0, r5, lsl #2       @ 02009C8C 050180e0
    mov      r1, #4                   @ 02009C90 0410a0e3
    str      r4, [r2, #0x3c]          @ 02009C94 3c4082e5
    bl       cache_mpu_02006138       @ 02009C98 26f1ffeb
    bl       thunk_02009024           @ 02009C9C e0fcffeb
    pop      {r4, r5, r6, pc}         @ 02009CA0 7080bde8

@ ======================================================================
@ sub_02009CA4  [arm]  addr=0x02009CA4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02009010, thunk_02009024
@   - Called from 2 known site(s)
@ ======================================================================
sub_02009CA4:
    .arm
    push     {r3, r4, r5, lr}         @ 02009CA4 38402de9
    mov      r5, r0                   @ 02009CA8 0050a0e1
    mov      r4, r1                   @ 02009CAC 0140a0e1
    bl       thunk_02009010           @ 02009CB0 d6fcffeb
    add      r0, r5, r4, lsl #2       @ 02009CB4 040185e0
    ldr      r4, [r0, #0x3c]          @ 02009CB8 3c4090e5
    cmp      r4, #0                   @ 02009CBC 000054e3
    beq      loc_02009CD0             @ 02009CC0 0200000a
    cmp      r4, #0x2000000           @ 02009CC4 020454e3
    addlo    r4, r5, r4               @ 02009CC8 04408530
    b        loc_02009CD4             @ 02009CCC 000000ea
loc_02009CD0:
    mov      r4, #0                   @ 02009CD0 0040a0e3
loc_02009CD4:
    bl       thunk_02009024           @ 02009CD4 d2fcffeb
    mov      r0, r4                   @ 02009CD8 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02009CDC 3880bde8

@ ======================================================================
@ thunk_02009CE0  [arm]  addr=0x02009CE0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 8 known site(s)
@ ======================================================================
thunk_02009CE0:
    .arm
    ldr      ip, [pc]                 @ 02009CE0 00c09fe5 | func pointer
    bx       ip                       @ 02009CE4 1cff2fe1
    .word    0x02009CEC          @ 02009CE8 | func pointer -> sub_02009CEC

@ ======================================================================
@ sub_02009CEC  [arm]  addr=0x02009CEC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_02009CEC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02009CEC f8402de9
    bl       os_disable_irq           @ 02009CF0 7ff5ffeb
    ldr      r1, [pc, #0xd4]          @ 02009CF4 d4109fe5
    mov      r4, r0                   @ 02009CF8 0040a0e1
    ldrh     r0, [r1]                 @ 02009CFC b000d1e1
    cmp      r0, #0                   @ 02009D00 000050e3
    bne      loc_02009DC4             @ 02009D04 2e00001a
    mov      r2, #1                   @ 02009D08 0120a0e3
    strh     r2, [r1]                 @ 02009D0C b020c1e1
    mov      r1, #0                   @ 02009D10 0010a0e3
    ldr      r0, [pc, #0xb8]          @ 02009D14 b8009fe5
    mov      r5, r1                   @ 02009D18 0150a0e1
    str      r1, [r0, #0x388]         @ 02009D1C 881380e5
    ldr      r0, [pc, #0xb0]          @ 02009D20 b0009fe5

@ ======================================================================
@ ipc_02009D24  [arm]  addr=0x02009D24 size=0x98  category=ipc
@   - Accesses hardware: IPC sync/FIFO
@   - Contains a loop
@   - Calls: ipc_02009D24, irq_02004AE0, sub_020048B4, irq_02004A80, sub_02009DBC
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02009D24:
    .arm
    str      r5, [r0, r1, lsl #2]     @ 02009D24 015180e7
    add      r1, r1, #1               @ 02009D28 011081e2
    cmp      r1, #0x20                @ 02009D2C 200051e3
    blt      ipc_02009D24             @ 02009D30 fbffffba
    mov      r6, #0x40000             @ 02009D34 0167a0e3
    ldr      r1, [pc, #0x9c]          @ 02009D38 9c109fe5
    ldr      r7, [pc, #0x9c]          @ 02009D3C 9c709fe5 | HW: IPC sync/FIFO
    mov      r0, r6                   @ 02009D40 0600a0e1
    strh     r1, [r7]                 @ 02009D44 b010c7e1 | HW: IPC sync/FIFO
    bl       irq_02004AE0             @ 02009D48 64ebffeb
    ldr      r1, [pc, #0x90]          @ 02009D4C 90109fe5 | func pointer
    mov      r0, r6                   @ 02009D50 0600a0e1
    bl       sub_020048B4             @ 02009D54 d6eaffeb
    mov      r0, r6                   @ 02009D58 0600a0e1
    bl       irq_02004A80             @ 02009D5C 47ebffeb
    sub      r3, r7, #4               @ 02009D60 043047e2
    mov      r1, #0                   @ 02009D64 0010a0e3
    mov      r2, #0x3e8               @ 02009D68 fa2fa0e3
loc_02009D6C:
    ldrh     r0, [r3]                 @ 02009D6C b000d3e1
    ands     r7, r0, #0xf             @ 02009D70 0f7010e2
    lsl      r0, r7, #8               @ 02009D74 0704a0e1
    strh     r0, [r3]                 @ 02009D78 b000c3e1
    bne      loc_02009D88             @ 02009D7C 0100001a
    cmp      r5, #4                   @ 02009D80 040055e3
    bgt      loc_02009DC4             @ 02009D84 0e0000ca
loc_02009D88:
    ldrh     r0, [r3]                 @ 02009D88 b000d3e1
    mov      r6, r2                   @ 02009D8C 0260a0e1
    and      r0, r0, #0xf             @ 02009D90 0f0000e2
    cmp      r0, r7                   @ 02009D94 070050e1
    bne      sub_02009DBC             @ 02009D98 0700001a
loc_02009D9C:
    cmp      r6, #0                   @ 02009D9C 000056e3
    movle    r5, r1                   @ 02009DA0 0150a0d1
    ble      sub_02009DBC             @ 02009DA4 040000da
    ldrh     r0, [r3]                 @ 02009DA8 b000d3e1
    sub      r6, r6, #1               @ 02009DAC 016046e2
    and      r0, r0, #0xf             @ 02009DB0 0f0000e2
    cmp      r0, r7                   @ 02009DB4 070050e1
    beq      loc_02009D9C             @ 02009DB8 f7ffff0a

@ ======================================================================
@ sub_02009DBC  [arm]  addr=0x02009DBC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_02009DBC:
    .arm
    add      r5, r5, #1               @ 02009DBC 015085e2
    b        loc_02009D6C             @ 02009DC0 e9ffffea
loc_02009DC4:
    mov      r0, r4                   @ 02009DC4 0400a0e1
    bl       os_restore_irq           @ 02009DC8 4ef5ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02009DCC f880bde8
    .word    0x0215E084          @ 02009DD0
    .word    0x02FFFC00          @ 02009DD4
    .word    0x0215E088          @ 02009DD8
    .word    0x0000C408          @ 02009DDC
    .word    0x04000184          @ 02009DE0 | HW: IPC sync/FIFO
    .word    0x02009ED0          @ 02009DE4 | func pointer -> ipc_02009ED0

@ ======================================================================
@ sub_02009DE8  [arm]  addr=0x02009DE8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 13 known site(s)
@ ======================================================================
sub_02009DE8:
    .arm
    push     {r3, r4, r5, lr}         @ 02009DE8 38402de9
    mov      r4, r0                   @ 02009DEC 0040a0e1
    mov      r5, r1                   @ 02009DF0 0150a0e1
    bl       os_disable_irq           @ 02009DF4 3ef5ffeb
    ldr      r1, [pc, #0x2c]          @ 02009DF8 2c109fe5
    ldr      r3, [pc, #0x2c]          @ 02009DFC 2c309fe5
    str      r5, [r1, r4, lsl #2]     @ 02009E00 045181e7
    cmp      r5, #0                   @ 02009E04 000055e3
    ldrne    r2, [r3, #0x388]         @ 02009E08 88239315
    mov      r1, #1                   @ 02009E0C 0110a0e3
    orrne    r1, r2, r1, lsl r4       @ 02009E10 11148211
    mvneq    r1, r1, lsl r4           @ 02009E14 1114e001
    ldreq    r2, [r3, #0x388]         @ 02009E18 88239305
    andeq    r1, r2, r1               @ 02009E1C 01100200
    str      r1, [r3, #0x388]         @ 02009E20 881383e5
    bl       os_restore_irq           @ 02009E24 37f5ffeb
    pop      {r3, r4, r5, pc}         @ 02009E28 3880bde8
    .word    0x0215E088          @ 02009E2C
    .word    0x02FFFC00          @ 02009E30

@ ======================================================================
@ sub_02009E34  [arm]  addr=0x02009E34 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 12 known site(s)
@ ======================================================================
sub_02009E34:
    .arm
    ldr      r2, [pc, #0x18]          @ 02009E34 18209fe5
    mov      r3, #1                   @ 02009E38 0130a0e3
    add      r1, r2, r1, lsl #2       @ 02009E3C 011182e0
    ldr      r1, [r1, #0x388]         @ 02009E40 881391e5
    tst      r1, r3, lsl r0           @ 02009E44 130011e1
    moveq    r3, #0                   @ 02009E48 0030a003
    mov      r0, r3                   @ 02009E4C 0300a0e1
    bx       lr                       @ 02009E50 1eff2fe1
    .word    0x02FFFC00          @ 02009E54

@ ======================================================================
@ ipc_02009E58  [arm]  addr=0x02009E58 size=0x78  category=ipc
@   - Accesses hardware: IPC sync/FIFO
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 15 known site(s)
@ ======================================================================
ipc_02009E58:
    .arm
    push     {r3, r4, r5, lr}         @ 02009E58 38402de9
    ldr      r3, [sp]                 @ 02009E5C 00309de5
    ldr      r5, [pc, #0x64]          @ 02009E60 64509fe5 | HW: IPC sync/FIFO
    bic      r3, r3, #0x1f            @ 02009E64 1f30c3e3
    and      r0, r0, #0x1f            @ 02009E68 1f0000e2
    orr      r3, r3, r0               @ 02009E6C 003083e1
    ldrh     r0, [r5]                 @ 02009E70 b000d5e1 | HW: IPC sync/FIFO
    bic      r3, r3, #0x20            @ 02009E74 2030c3e3
    lsl      r2, r2, #0x1f            @ 02009E78 822fa0e1
    orr      r2, r3, r2, lsr #26      @ 02009E7C 222d83e1
    and      r2, r2, #0x3f            @ 02009E80 3f2002e2
    tst      r0, #0x4000              @ 02009E84 010910e3
    orr      r4, r2, r1, lsl #6       @ 02009E88 014382e1
    ldrhne   r1, [r5]                 @ 02009E8C b010d511 | HW: IPC sync/FIFO
    mvnne    r0, #0                   @ 02009E90 0000e013
    orrne    r1, r1, #0xc000          @ 02009E94 03198113
    strhne   r1, [r5]                 @ 02009E98 b010c511 | HW: IPC sync/FIFO
    popne    {r3, r4, r5, pc}         @ 02009E9C 3880bd18
    bl       os_disable_irq           @ 02009EA0 13f5ffeb
    ldrh     r1, [r5]                 @ 02009EA4 b010d5e1 | HW: IPC sync/FIFO
    tst      r1, #2                   @ 02009EA8 020011e3
    beq      loc_02009EBC             @ 02009EAC 0200000a
    bl       os_restore_irq           @ 02009EB0 14f5ffeb
    mvn      r0, #1                   @ 02009EB4 0100e0e3
    pop      {r3, r4, r5, pc}         @ 02009EB8 3880bde8
loc_02009EBC:
    str      r4, [r5, #4]             @ 02009EBC 044085e5 | HW: IPC sync/FIFO
    bl       os_restore_irq           @ 02009EC0 10f5ffeb
    mov      r0, #0                   @ 02009EC4 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02009EC8 3880bde8
    .word    0x04000184          @ 02009ECC | HW: IPC sync/FIFO

@ ======================================================================
@ ipc_02009ED0  [arm]  addr=0x02009ED0 size=0x100  category=ipc
@   - Accesses hardware: IPC FIFO receive; IPC sync/FIFO
@   - Contains a loop
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02009ED0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02009ED0 f8472de9
    sub      sp, sp, #4               @ 02009ED4 04d04de2
    mvn      r7, #3                   @ 02009ED8 0370e0e3
    ldr      sb, [sp]                 @ 02009EDC 00909de5
    ldr      r8, [pc, #0xe0]          @ 02009EE0 e0809fe5 | HW: IPC sync/FIFO
    ldr      r4, [pc, #0xe0]          @ 02009EE4 e0409fe5
    add      sl, r7, #1               @ 02009EE8 01a087e2
    mov      r6, #0x4100000           @ 02009EEC 4166a0e3 | HW: IPC FIFO receive
    mov      r5, #0                   @ 02009EF0 0050a0e3
loc_02009EF4:
    ldrh     r0, [r8]                 @ 02009EF4 b000d8e1 | HW: IPC sync/FIFO
    tst      r0, #0x4000              @ 02009EF8 010910e3
    ldrhne   r0, [r8]                 @ 02009EFC b000d811 | HW: IPC sync/FIFO
    addne    r1, r7, #1               @ 02009F00 01108712
    orrne    r0, r0, #0xc000          @ 02009F04 03098013
    strhne   r0, [r8]                 @ 02009F08 b000c811 | HW: IPC sync/FIFO
    bne      loc_02009F38             @ 02009F0C 0900001a
    bl       os_disable_irq           @ 02009F10 f7f4ffeb
    ldrh     r1, [r8]                 @ 02009F14 b010d8e1 | HW: IPC sync/FIFO
    tst      r1, #0x100               @ 02009F18 010c11e3
    beq      loc_02009F2C             @ 02009F1C 0200000a
    bl       os_restore_irq           @ 02009F20 f8f4ffeb
    mov      r1, r7                   @ 02009F24 0710a0e1
    b        loc_02009F38             @ 02009F28 020000ea
loc_02009F2C:
    ldr      sb, [r6]                 @ 02009F2C 009096e5 | HW: IPC FIFO receive
    bl       os_restore_irq           @ 02009F30 f4f4ffeb
    mov      r1, r5                   @ 02009F34 0510a0e1
loc_02009F38:
    cmp      r1, r7                   @ 02009F38 070051e1
    addeq    sp, sp, #4               @ 02009F3C 04d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02009F40 f887bd08
    cmp      r1, sl                   @ 02009F44 0a0051e1
    beq      loc_02009EF4             @ 02009F48 e9ffff0a
    lsl      r0, sb, #0x1b            @ 02009F4C 890da0e1
    lsrs     r0, r0, #0x1b            @ 02009F50 a00db0e1
    beq      loc_02009EF4             @ 02009F54 e6ffff0a
    ldr      r3, [r4, r0, lsl #2]     @ 02009F58 003194e7
    cmp      r3, #0                   @ 02009F5C 000053e3
    beq      loc_02009F78             @ 02009F60 0400000a
    lsl      r2, sb, #0x1a            @ 02009F64 092da0e1
    lsr      r1, sb, #6               @ 02009F68 2913a0e1
    lsr      r2, r2, #0x1f            @ 02009F6C a22fa0e1
    blx      r3                       @ 02009F70 33ff2fe1
    b        loc_02009EF4             @ 02009F74 deffffea
loc_02009F78:
    lsl      r0, sb, #0x1a            @ 02009F78 090da0e1
    lsrs     r0, r0, #0x1f            @ 02009F7C a00fb0e1
    bne      loc_02009EF4             @ 02009F80 dbffff1a
    ldrh     r0, [r8]                 @ 02009F84 b000d8e1 | HW: IPC sync/FIFO
    orr      sb, sb, #0x20            @ 02009F88 209089e3
    tst      r0, #0x4000              @ 02009F8C 010910e3
    ldrhne   r0, [r8]                 @ 02009F90 b000d811 | HW: IPC sync/FIFO
    orrne    r0, r0, #0xc000          @ 02009F94 03098013
    strhne   r0, [r8]                 @ 02009F98 b000c811 | HW: IPC sync/FIFO
    bne      loc_02009EF4             @ 02009F9C d4ffff1a
    bl       os_disable_irq           @ 02009FA0 d3f4ffeb
    ldrh     r1, [r8]                 @ 02009FA4 b010d8e1 | HW: IPC sync/FIFO
    tst      r1, #2                   @ 02009FA8 020011e3
    beq      loc_02009FB4             @ 02009FAC 0000000a
    b        loc_02009FB8             @ 02009FB0 000000ea
loc_02009FB4:
    str      sb, [r8, #4]             @ 02009FB4 049088e5 | HW: IPC sync/FIFO
loc_02009FB8:
    bl       os_restore_irq           @ 02009FB8 d2f4ffeb
    b        loc_02009EF4             @ 02009FBC ccffffea
    .word    0xE28DD004          @ 02009FC0
    .word    0xE8BD87F8          @ 02009FC4
    .word    0x04000184          @ 02009FC8 | HW: IPC sync/FIFO
    .word    0x0215E088          @ 02009FCC

