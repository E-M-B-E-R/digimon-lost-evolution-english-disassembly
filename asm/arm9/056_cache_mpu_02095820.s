@ FILE 056_cache_mpu_02095820.s  addr=0x02095820-0x02096608  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_02095820  [arm]  addr=0x02095820 size=0x1C4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02096608, sub_0207FB50, sub_020943A8, cache_mpu_02079258, sub_020959E4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02095820:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02095820 f84f2de9
    sub      sp, sp, #0xa0            @ 02095824 a0d04de2
    ldr      r1, [pc, #0xf94]         @ 02095828 941f9fe5
    mov      r6, #0                   @ 0209582C 0060a0e3
    ldr      r0, [r1, #4]             @ 02095830 040091e5
    mov      r7, r6                   @ 02095834 0670a0e1
    ldr      r0, [r0, #0x1c]          @ 02095838 1c0090e5
    mov      sb, r6                   @ 0209583C 0690a0e1
    add      r0, r0, #0x700           @ 02095840 070c80e2
    strh     r6, [r0, #0xc6]          @ 02095844 b66cc0e1
    ldr      r0, [r1, #4]             @ 02095848 040091e5
    mov      r8, r6                   @ 0209584C 0680a0e1
    ldr      r2, [r0, #0x1c]          @ 02095850 1c2090e5
    ldrsh    r1, [r2, #0xba]          @ 02095854 fa1bd2e1
    add      r3, r2, #0x700           @ 02095858 073c82e2
    str      r1, [sp, #0xc]           @ 0209585C 0c108de5
    cmp      r1, #6                   @ 02095860 060051e3
    ldrgt    r1, [sp, #0xc]           @ 02095864 0c109dc5
    subgt    r1, r1, #6               @ 02095868 061041c2
    lslgt    r1, r1, #0x10            @ 0209586C 0118a0c1
    asrgt    r7, r1, #0x10            @ 02095870 4178a0c1
    ldr      r1, [sp, #0xc]           @ 02095874 0c109de5
    str      r1, [sp, #8]             @ 02095878 08108de5
    ldr      r1, [sp, #0xc]           @ 0209587C 0c109de5
    cmp      r1, #6                   @ 02095880 060051e3
    movgt    r1, #6                   @ 02095884 0610a0c3
    strgt    r1, [sp, #8]             @ 02095888 08108dc5
    ldrsh    r1, [r3, #0xba]          @ 0209588C fa1bd3e1
    cmp      r1, #0x12c               @ 02095890 4b0f51e3
    bgt      loc_020958E4             @ 02095894 120000ca
    movge    fp, #0                   @ 02095898 00b0a0a3
    bge      loc_02095C5C             @ 0209589C ee0000aa
    cmp      r1, #0x66                @ 020958A0 660051e3
    ldr      r5, [pc, #0xf18]         @ 020958A4 185f9fe5
    mov      r4, #0                   @ 020958A8 0040a0e3
    bgt      loc_020958D4             @ 020958AC 080000ca
    cmp      r1, #0x64                @ 020958B0 640051e3
    blt      sub_02096608             @ 020958B4 530300ba
    beq      loc_02095910             @ 020958B8 1400000a
    cmp      r1, #0x65                @ 020958BC 650051e3
    mov      r8, r5                   @ 020958C0 0580a0e1
    beq      loc_02095968             @ 020958C4 2700000a
    cmp      r1, #0x66                @ 020958C8 660051e3
    beq      loc_02095980             @ 020958CC 2b00000a
    b        sub_02096608             @ 020958D0 4c0300ea
loc_020958D4:
    cmp      r1, #0xc8                @ 020958D4 c80051e3
    mov      r4, #1                   @ 020958D8 0140a0e3
    beq      loc_02095C1C             @ 020958DC ce00000a
    b        sub_02096608             @ 020958E0 480300ea
loc_020958E4:
    cmp      r1, #0x190               @ 020958E4 190e51e3
    mov      r5, #1                   @ 020958E8 0150a0e3
    ldr      r4, [pc, #0xed0]         @ 020958EC d04e9fe5
    mov      r8, #0                   @ 020958F0 0080a0e3
    bgt      loc_02095904             @ 020958F4 020000ca
    cmp      r1, #0x190               @ 020958F8 190e51e3
    beq      loc_02096594             @ 020958FC 2403000a
    b        sub_02096608             @ 02095900 400300ea
loc_02095904:
    cmp      r1, #0x1f4               @ 02095904 7d0f51e3
    beq      loc_02096604             @ 02095908 3d03000a
    b        sub_02096608             @ 0209590C 3d0300ea
loc_02095910:
    ldr      r0, [r2, #0xa8]          @ 02095910 a80092e5
    ldr      r1, [r2, #0xac]          @ 02095914 ac1092e5
    mov      r3, r4                   @ 02095918 0430a0e1
    mov      r2, #0x100               @ 0209591C 012ca0e3
    bl       sub_0207FB50             @ 02095920 8aa8ffeb
    mov      r0, r4                   @ 02095924 0400a0e1
    bl       sub_020943A8             @ 02095928 9efaffeb
    ldr      r0, [r5, #4]             @ 0209592C 040095e5
    sub      r1, r4, #3               @ 02095930 031044e2
    ldr      r0, [r0, #0x1c]          @ 02095934 1c0090e5
    add      r0, r0, #0x700           @ 02095938 070c80e2
    strh     r4, [r0, #0xbc]          @ 0209593C bc4bc0e1
    ldr      r0, [r5, #4]             @ 02095940 040095e5
    ldr      r0, [r0, #0x1c]          @ 02095944 1c0090e5
    add      r0, r0, #0x700           @ 02095948 070c80e2
    ldrsh    r2, [r0, #0xba]          @ 0209594C fa2bd0e1
    add      r2, r2, #1               @ 02095950 012082e2
    strh     r2, [r0, #0xba]          @ 02095954 ba2bc0e1
    ldr      r0, [r5, #4]             @ 02095958 040095e5
    ldr      r0, [r0, #0x1c]          @ 0209595C 1c0090e5
    add      r0, r0, #0x700           @ 02095960 070c80e2
    b        loc_02096568             @ 02095964 ff0200ea
loc_02095968:
    add      r0, r6, #1               @ 02095968 010086e2
    lsl      r0, r0, #0x10            @ 0209596C 0008a0e1
    add      r1, r1, #1               @ 02095970 011081e2
    strh     r1, [r3, #0xba]          @ 02095974 ba1bc3e1
    asr      r6, r0, #0x10            @ 02095978 4068a0e1
    b        sub_02096608             @ 0209597C 210300ea
loc_02095980:
    strh     r4, [sp, #0x10]          @ 02095980 b041cde1
    ldr      r1, [r0, #0x1c]          @ 02095984 1c1090e5
    ldr      r0, [pc, #0xe38]         @ 02095988 380e9fe5 | func pointer
    add      r2, r1, #0x700           @ 0209598C 072c81e2
    add      r1, sp, #0x10            @ 02095990 10108de2
    strh     r4, [r2, #0xc0]          @ 02095994 b04cc2e1
    bl       cache_mpu_02079258       @ 02095998 2e8effeb
    ldr      r0, [r8, #4]             @ 0209599C 040098e5
    ldr      r0, [r0, #0x1c]          @ 020959A0 1c0090e5
    add      r0, r0, #0x700           @ 020959A4 070c80e2
    ldrsh    r1, [r0, #0xbc]          @ 020959A8 fc1bd0e1
    cmp      r1, #0x32                @ 020959AC 320051e3
    blt      sub_020959E4             @ 020959B0 0b0000ba
    mov      r1, #0x12c               @ 020959B4 4b1fa0e3
    strh     r1, [r0, #0xba]          @ 020959B8 ba1bc0e1
    ldr      r0, [r8, #4]             @ 020959BC 040098e5
    mov      r2, r4                   @ 020959C0 0420a0e1
    ldr      r1, [r0, #0x1c]          @ 020959C4 1c1090e5
    mov      r3, r4                   @ 020959C8 0430a0e1
    ldr      r0, [r1, #0xa8]          @ 020959CC a80091e5
    ldr      r1, [r1, #0xac]          @ 020959D0 ac1091e5
    bl       sub_0207FB50             @ 020959D4 5da8ffeb
    add      r0, r6, #1               @ 020959D8 010086e2
    lsl      r0, r0, #0x10            @ 020959DC 0008a0e1
    asr      r6, r0, #0x10            @ 020959E0 4068a0e1

@ ======================================================================
@ sub_020959E4  [arm]  addr=0x020959E4 size=0xDC  category=unknown
@   - Contains a loop
@   - Calls: sub_02095B24, sub_02095AC0, sub_020CA964, sub_020CA930
@   - Called from 1 known site(s)
@ ======================================================================
sub_020959E4:
    .arm
    ldr      r0, [sp, #8]             @ 020959E4 08009de5
    mov      sl, #1                   @ 020959E8 01a0a0e3
    cmp      r0, #0                   @ 020959EC 000050e3
    mov      r5, #0                   @ 020959F0 0050a0e3
    ble      sub_02095B24             @ 020959F4 4a0000da
loc_020959F8:
    ldr      r0, [r8, #4]             @ 020959F8 040098e5
    lsl      r1, r5, #1               @ 020959FC 8510a0e1
    ldr      r0, [r0, #0x1c]          @ 02095A00 1c0090e5
    add      r2, r1, #6               @ 02095A04 062081e2
    add      r1, r0, #0x700           @ 02095A08 071c80e2
    ldrsh    r1, [r1, #0xbc]          @ 02095A0C fc1bd1e1
    cmp      r1, r2                   @ 02095A10 020051e1
    add      r1, r0, r5, lsl #5       @ 02095A14 851280e0
    add      r1, r1, #0x600           @ 02095A18 061c81e2
    ldrsb    r1, [r1, #0xec]          @ 02095A1C dc1ed1e1
    blt      sub_02095AC0             @ 02095A20 260000ba
    cmp      r1, #0xc                 @ 02095A24 0c0051e3
    bge      loc_02095A78             @ 02095A28 120000aa
    add      sb, r5, #3               @ 02095A2C 039085e2
    add      r0, r0, sb, lsl #2       @ 02095A30 090180e0
    mov      r1, sl                   @ 02095A34 0a10a0e1
    bl       sub_020CA964             @ 02095A38 c9d300eb
    ldr      r1, [r8, #4]             @ 02095A3C 041098e5
    add      r0, r5, #9               @ 02095A40 090085e2
    ldr      r2, [r1, #0x1c]          @ 02095A44 1c2091e5
    mov      r1, r4                   @ 02095A48 0410a0e1
    add      r0, r2, r0, lsl #2       @ 02095A4C 000182e0
    bl       sub_020CA964             @ 02095A50 c3d300eb
    ldr      r0, [r8, #4]             @ 02095A54 040098e5
    ldr      r1, [r0, #0x1c]          @ 02095A58 1c1090e5
    add      r0, r1, sb, lsl #2       @ 02095A5C 090181e0
    add      r1, r1, r5, lsl #5       @ 02095A60 851281e0
    add      r1, r1, #0x600           @ 02095A64 061c81e2
    ldrsb    r1, [r1, #0xec]          @ 02095A68 dc1ed1e1
    sub      r1, r1, #1               @ 02095A6C 011041e2
loc_02095A70:
    bl       sub_020CA930             @ 02095A70 aed300eb
    b        loc_02095B0C             @ 02095A74 240000ea
loc_02095A78:
    add      sb, r5, #9               @ 02095A78 099085e2
    add      r0, r0, sb, lsl #2       @ 02095A7C 090180e0
    mov      r1, sl                   @ 02095A80 0a10a0e1
    bl       sub_020CA964             @ 02095A84 b6d300eb
    ldr      r1, [r8, #4]             @ 02095A88 041098e5
    add      r0, r5, #3               @ 02095A8C 030085e2
    ldr      r2, [r1, #0x1c]          @ 02095A90 1c2091e5
    mov      r1, r4                   @ 02095A94 0410a0e1
    add      r0, r2, r0, lsl #2       @ 02095A98 000182e0
    bl       sub_020CA964             @ 02095A9C b0d300eb
    ldr      r0, [r8, #4]             @ 02095AA0 040098e5
    ldr      r1, [r0, #0x1c]          @ 02095AA4 1c1090e5
    add      r0, r1, sb, lsl #2       @ 02095AA8 090181e0
    add      r1, r1, r5, lsl #5       @ 02095AAC 851281e0
    add      r1, r1, #0x600           @ 02095AB0 061c81e2
    ldrsb    r1, [r1, #0xec]          @ 02095AB4 dc1ed1e1
    sub      r1, r1, #0xd             @ 02095AB8 0d1041e2
    b        loc_02095A70             @ 02095ABC ebffffea

@ ======================================================================
@ sub_02095AC0  [arm]  addr=0x02095AC0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095AC0:
    .arm
    cmp      r1, #0xc                 @ 02095AC0 0c0051e3
    bge      loc_02095AE4             @ 02095AC4 060000aa
    add      r1, r5, #3               @ 02095AC8 031085e2
    add      r0, r0, r1, lsl #2       @ 02095ACC 010180e0
    mov      r1, r4                   @ 02095AD0 0410a0e1
    bl       sub_020CA964             @ 02095AD4 a2d300eb
    ldr      r1, [r8, #4]             @ 02095AD8 041098e5
    add      r0, r5, #9               @ 02095ADC 090085e2
    b        loc_02095AFC             @ 02095AE0 050000ea
loc_02095AE4:
    add      r1, r5, #9               @ 02095AE4 091085e2
    add      r0, r0, r1, lsl #2       @ 02095AE8 010180e0
    mov      r1, r4                   @ 02095AEC 0410a0e1
    bl       sub_020CA964             @ 02095AF0 9bd300eb
    ldr      r1, [r8, #4]             @ 02095AF4 041098e5
    add      r0, r5, #3               @ 02095AF8 030085e2
loc_02095AFC:
    ldr      r2, [r1, #0x1c]          @ 02095AFC 1c2091e5
    mov      r1, sl                   @ 02095B00 0a10a0e1
    add      r0, r2, r0, lsl #2       @ 02095B04 000182e0
    bl       sub_020CA964             @ 02095B08 95d300eb
loc_02095B0C:
    add      r0, r5, #1               @ 02095B0C 010085e2
    lsl      r1, r0, #0x10            @ 02095B10 0018a0e1
    ldr      r0, [sp, #8]             @ 02095B14 08009de5
    asr      r5, r1, #0x10            @ 02095B18 4158a0e1
    cmp      r0, r1, asr #16          @ 02095B1C 410850e1
    bgt      loc_020959F8             @ 02095B20 b4ffffca

@ ======================================================================
@ sub_02095B24  [arm]  addr=0x02095B24 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02095B58, sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095B24:
    .arm
    ldr      r4, [pc, #0xc98]         @ 02095B24 984c9fe5
    ldr      r0, [r4, #4]             @ 02095B28 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095B2C 1c1090e5
    ldr      r0, [r1, #0xc8]          @ 02095B30 c80091e5
    tst      r0, #1                   @ 02095B34 010010e3
    beq      sub_02095B58             @ 02095B38 0600000a
    add      r0, r1, #0x700           @ 02095B3C 070c81e2
    ldrsh    r0, [r0, #0xbc]          @ 02095B40 fc0bd0e1
    cmp      r0, #0x14                @ 02095B44 140050e3
    blt      sub_02095B58             @ 02095B48 020000ba
    add      r0, r1, #0x6c            @ 02095B4C 6c0081e2
    mov      r1, #1                   @ 02095B50 0110a0e3
    bl       sub_020CA964             @ 02095B54 82d300eb

@ ======================================================================
@ sub_02095B58  [arm]  addr=0x02095B58 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02095B88, sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095B58:
    .arm
    ldr      r0, [r4, #4]             @ 02095B58 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095B5C 1c1090e5
    ldr      r0, [r1, #0xc8]          @ 02095B60 c80091e5
    tst      r0, #2                   @ 02095B64 020010e3
    beq      sub_02095B88             @ 02095B68 0600000a
    add      r0, r1, #0x700           @ 02095B6C 070c81e2
    ldrsh    r0, [r0, #0xbc]          @ 02095B70 fc0bd0e1
    cmp      r0, #0x18                @ 02095B74 180050e3
    blt      sub_02095B88             @ 02095B78 020000ba
    add      r0, r1, #0x70            @ 02095B7C 700081e2
    mov      r1, #1                   @ 02095B80 0110a0e3
    bl       sub_020CA964             @ 02095B84 76d300eb

@ ======================================================================
@ sub_02095B88  [arm]  addr=0x02095B88 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02095BB8, sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095B88:
    .arm
    ldr      r0, [r4, #4]             @ 02095B88 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095B8C 1c1090e5
    ldr      r0, [r1, #0xc8]          @ 02095B90 c80091e5
    tst      r0, #4                   @ 02095B94 040010e3
    beq      sub_02095BB8             @ 02095B98 0600000a
    add      r0, r1, #0x700           @ 02095B9C 070c81e2
    ldrsh    r0, [r0, #0xbc]          @ 02095BA0 fc0bd0e1
    cmp      r0, #0x18                @ 02095BA4 180050e3
    blt      sub_02095BB8             @ 02095BA8 020000ba
    add      r0, r1, #0x74            @ 02095BAC 740081e2
    mov      r1, #1                   @ 02095BB0 0110a0e3
    bl       sub_020CA964             @ 02095BB4 6ad300eb

@ ======================================================================
@ sub_02095BB8  [arm]  addr=0x02095BB8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02095BE8, sub_020CA964
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095BB8:
    .arm
    ldr      r0, [r4, #4]             @ 02095BB8 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095BBC 1c1090e5
    ldr      r0, [r1, #0xc8]          @ 02095BC0 c80091e5
    tst      r0, #8                   @ 02095BC4 080010e3
    beq      sub_02095BE8             @ 02095BC8 0600000a
    add      r0, r1, #0x700           @ 02095BCC 070c81e2
    ldrsh    r0, [r0, #0xbc]          @ 02095BD0 fc0bd0e1
    cmp      r0, #0x14                @ 02095BD4 140050e3
    blt      sub_02095BE8             @ 02095BD8 020000ba
    add      r0, r1, #0x78            @ 02095BDC 780081e2
    mov      r1, #1                   @ 02095BE0 0110a0e3
    bl       sub_020CA964             @ 02095BE4 5ed300eb

@ ======================================================================
@ sub_02095BE8  [arm]  addr=0x02095BE8 size=0x2B8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02096608, sub_020CA964, sub_020943A8, sub_02097838, sub_0208C2DC, sub_0208C1D4, thunk_0207B360, thunk_0207B3B0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095BE8:
    .arm
    ldr      r0, [r4, #4]             @ 02095BE8 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095BEC 1c1090e5
    ldr      r0, [r1, #0xc8]          @ 02095BF0 c80091e5
    tst      r0, #0x10                @ 02095BF4 100010e3
    beq      sub_02096608             @ 02095BF8 8202000a
    add      r0, r1, #0x700           @ 02095BFC 070c81e2
    ldrsh    r0, [r0, #0xbc]          @ 02095C00 fc0bd0e1
    cmp      r0, #0x18                @ 02095C04 180050e3
    blt      sub_02096608             @ 02095C08 7e0200ba
    add      r0, r1, #0x7c            @ 02095C0C 7c0081e2
    mov      r1, #1                   @ 02095C10 0110a0e3
    bl       sub_020CA964             @ 02095C14 52d300eb
    b        sub_02096608             @ 02095C18 7a0200ea
loc_02095C1C:
    mov      r0, r4                   @ 02095C1C 0400a0e1
    bl       sub_020943A8             @ 02095C20 e0f9ffeb
    ldr      r0, [r5, #4]             @ 02095C24 040095e5
    mov      r2, #0x12c               @ 02095C28 4b2fa0e3
    ldr      r0, [r0, #0x1c]          @ 02095C2C 1c0090e5
    add      r1, r6, #1               @ 02095C30 011086e2
    add      r0, r0, #0x700           @ 02095C34 070c80e2
    strh     r2, [r0, #0xba]          @ 02095C38 ba2bc0e1
    ldr      r0, [r5, #4]             @ 02095C3C 040095e5
    lsl      r1, r1, #0x10            @ 02095C40 0118a0e1
    ldr      r0, [r0, #0x1c]          @ 02095C44 1c0090e5
    sub      r2, r4, #4               @ 02095C48 042044e2
    add      r0, r0, #0x700           @ 02095C4C 070c80e2
    strh     r2, [r0, #0xb8]          @ 02095C50 b82bc0e1
    asr      r6, r1, #0x10            @ 02095C54 4168a0e1
    b        sub_02096608             @ 02095C58 6a0200ea
loc_02095C5C:
    ldrsh    r0, [r3, #0xb6]          @ 02095C5C f60bd3e1
    cmp      r0, #0                   @ 02095C60 000050e3
    ldrsheq  r0, [r3, #0xce]          @ 02095C64 fe0cd301
    moveq    r4, #1                   @ 02095C68 0140a003
    cmpeq    r0, #0                   @ 02095C6C 00005003
    bne      cache_mpu_02096520       @ 02095C70 2a02001a
    stm      sp, {r4, fp}             @ 02095C74 10088de8
    ldrsh    r0, [r2, #0xbe]          @ 02095C78 fe0bd2e1
    mov      sl, #0x10                @ 02095C7C 10a0a0e3
    mov      r5, #0x48                @ 02095C80 4850a0e3
    lsl      r0, r0, #3               @ 02095C84 8001a0e1
    add      r0, r0, #0x18            @ 02095C88 180080e2
    lsl      r1, r0, #0x10            @ 02095C8C 0018a0e1
    mov      r0, r5                   @ 02095C90 0500a0e1
    mov      r2, sl                   @ 02095C94 0a20a0e1
    mov      r3, sl                   @ 02095C98 0a30a0e1
    asr      r1, r1, #0x10            @ 02095C9C 4118a0e1
    bl       sub_02097838             @ 02095CA0 e40600eb
    cmp      r0, #0                   @ 02095CA4 000050e3
    beq      loc_02095D1C             @ 02095CA8 1b00000a
    ldr      r0, [pc, #0xb10]         @ 02095CAC 100b9fe5
    ldr      r1, [r0, #4]             @ 02095CB0 041090e5
    ldr      r2, [r1, #0x1c]          @ 02095CB4 1c2091e5
    ldrsh    r1, [r2, #0xc2]          @ 02095CB8 f21cd2e1
    cmp      r1, #0                   @ 02095CBC 000051e3
    beq      sub_02095EA0             @ 02095CC0 7600000a
    sub      r1, r1, #1               @ 02095CC4 011041e2
    strh     r1, [r2, #0xc2]          @ 02095CC8 b21cc2e1
    ldr      r0, [r0, #4]             @ 02095CCC 040090e5
    add      r1, r8, #1               @ 02095CD0 011088e2
    ldr      r0, [r0, #0x1c]          @ 02095CD4 1c0090e5
    add      r2, r6, #1               @ 02095CD8 012086e2
    add      r0, r0, #0x700           @ 02095CDC 070c80e2
    ldrsh    r3, [r0, #0xc2]          @ 02095CE0 f23cd0e1
    lsl      r1, r1, #0x10            @ 02095CE4 0118a0e1
    lsl      r2, r2, #0x10            @ 02095CE8 0228a0e1
    add      r3, r3, #1               @ 02095CEC 013083e2
    strh     r3, [r0, #0xc2]          @ 02095CF0 b23cc0e1
    ldr      r0, [sp, #8]             @ 02095CF4 08009de5
    asr      r8, r1, #0x10            @ 02095CF8 4188a0e1
    cmp      r0, #0                   @ 02095CFC 000050e3
    asr      r6, r2, #0x10            @ 02095D00 4268a0e1
    beq      sub_02095EA0             @ 02095D04 6500000a
loc_02095D08:
    mov      r0, fp                   @ 02095D08 0b00a0e1
    bl       sub_0208C2DC             @ 02095D0C 72d9ffeb
    mov      r0, fp                   @ 02095D10 0b00a0e1
    bl       sub_0208C1D4             @ 02095D14 2ed9ffeb
    b        sub_02095EA0             @ 02095D18 600000ea
loc_02095D1C:
    str      r4, [sp]                 @ 02095D1C 00408de5
    ldr      r4, [pc, #0xa9c]         @ 02095D20 9c4a9fe5
    str      fp, [sp, #4]             @ 02095D24 04b08de5
    ldr      r1, [r4, #4]             @ 02095D28 041094e5
    mov      r0, r5                   @ 02095D2C 0500a0e1
    ldr      r1, [r1, #0x1c]          @ 02095D30 1c1091e5
    mov      r2, sl                   @ 02095D34 0a20a0e1
    ldrsh    r1, [r1, #0xbe]          @ 02095D38 fe1bd1e1
    mov      r3, sl                   @ 02095D3C 0a30a0e1
    lsl      r1, r1, #3               @ 02095D40 8111a0e1
    add      r1, r1, #0x7c            @ 02095D44 7c1081e2
    lsl      r1, r1, #0x10            @ 02095D48 0118a0e1
    asr      r1, r1, #0x10            @ 02095D4C 4118a0e1
    bl       sub_02097838             @ 02095D50 b80600eb
    cmp      r0, #0                   @ 02095D54 000050e3
    beq      loc_02095DB8             @ 02095D58 1600000a
    ldr      r0, [r4, #4]             @ 02095D5C 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095D60 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02095D64 f20cd1e1
    cmp      r0, r7                   @ 02095D68 070050e1
    bge      sub_02095EA0             @ 02095D6C 4b0000aa
    add      r0, r0, #1               @ 02095D70 010080e2
    strh     r0, [r1, #0xc2]          @ 02095D74 b20cc1e1
    ldr      r0, [r4, #4]             @ 02095D78 040094e5
    add      r1, r8, #1               @ 02095D7C 011088e2
    ldr      r0, [r0, #0x1c]          @ 02095D80 1c0090e5
    add      r2, r6, #1               @ 02095D84 012086e2
    add      r0, r0, #0x700           @ 02095D88 070c80e2
    ldrsh    r3, [r0, #0xc2]          @ 02095D8C f23cd0e1
    lsl      r1, r1, #0x10            @ 02095D90 0118a0e1
    lsl      r2, r2, #0x10            @ 02095D94 0228a0e1
    add      r3, r3, #1               @ 02095D98 013083e2
    strh     r3, [r0, #0xc2]          @ 02095D9C b23cc0e1
    ldr      r0, [sp, #8]             @ 02095DA0 08009de5
    asr      r8, r1, #0x10            @ 02095DA4 4188a0e1
    cmp      r0, #0                   @ 02095DA8 000050e3
    asr      r6, r2, #0x10            @ 02095DAC 4268a0e1
    beq      sub_02095EA0             @ 02095DB0 3a00000a
    b        loc_02095D08             @ 02095DB4 d3ffffea
loc_02095DB8:
    bl       thunk_0207B360           @ 02095DB8 6895ffeb
    cmp      r0, #0                   @ 02095DBC 000050e3
    beq      sub_02095EA0             @ 02095DC0 3600000a
    ldr      r0, [r4, #4]             @ 02095DC4 040094e5
    ldr      r0, [r0, #0x1c]          @ 02095DC8 1c0090e5
    ldrsh    sl, [r0, #0xc2]          @ 02095DCC f2acd0e1
    bl       thunk_0207B3B0           @ 02095DD0 7695ffeb
    lsl      r0, r0, #0x10            @ 02095DD4 0008a0e1
    asr      r5, r0, #0x10            @ 02095DD8 4058a0e1
    bl       thunk_0207B3C0           @ 02095DDC 7795ffeb
    lsl      r0, r0, #0x10            @ 02095DE0 0008a0e1
    cmp      r5, #0xe8                @ 02095DE4 e80055e3
    asr      r1, r0, #0x10            @ 02095DE8 4018a0e1
    blt      sub_02095EA0             @ 02095DEC 2b0000ba
    ldr      r0, [r4, #4]             @ 02095DF0 040094e5
    ldr      r0, [r0, #0x1c]          @ 02095DF4 1c0090e5
    ldrsh    r2, [r0, #0xbe]          @ 02095DF8 fe2bd0e1
    lsl      r2, r2, #3               @ 02095DFC 8221a0e1
    add      r3, r2, #9               @ 02095E00 093082e2
    cmp      r1, r3                   @ 02095E04 030051e1
    blt      sub_02095EA0             @ 02095E08 240000ba
    add      r2, r2, #0x7e            @ 02095E0C 7e2082e2
    cmp      r1, r2                   @ 02095E10 020051e1
    bgt      sub_02095EA0             @ 02095E14 210000ca
    sub      r1, r1, r3               @ 02095E18 031041e0
    mul      r5, r7, r1               @ 02095E1C 970105e0
    ldr      r3, [pc, #0x9a4]         @ 02095E20 a4399fe5
    lsr      r1, r5, #0x1f            @ 02095E24 a51fa0e1
    smull    r2, ip, r3, r5           @ 02095E28 9325cce0
    add      ip, r5, ip               @ 02095E2C 0cc085e0
    add      ip, r1, ip, asr #6       @ 02095E30 4cc381e0
    strh     ip, [r0, #0xc2]          @ 02095E34 b2ccc0e1
    ldr      r0, [r4, #4]             @ 02095E38 040094e5
    ldr      r1, [r0, #0x1c]          @ 02095E3C 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02095E40 f20cd1e1
    cmp      r0, #0                   @ 02095E44 000050e3
    ldr      r0, [pc, #0x974]         @ 02095E48 74099fe5
    strhlt   fp, [r1, #0xc2]          @ 02095E4C b2bcc1b1
    ldr      r1, [r0, #4]             @ 02095E50 041090e5
    ldr      r2, [r1, #0x1c]          @ 02095E54 1c2091e5
    ldrsh    r1, [r2, #0xc2]          @ 02095E58 f21cd2e1
    cmp      r1, r7                   @ 02095E5C 070051e1
    strhgt   r7, [r2, #0xc2]          @ 02095E60 b27cc2c1
    ldr      r0, [r0, #4]             @ 02095E64 040090e5
    ldr      r1, [r0, #0x1c]          @ 02095E68 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02095E6C f20cd1e1
    cmp      sl, r0                   @ 02095E70 00005ae1
    beq      sub_02095EA0             @ 02095E74 0900000a
    add      r0, r1, #0x700           @ 02095E78 070c81e2
    ldrsh    r3, [r0, #0xc2]          @ 02095E7C f23cd0e1
    add      r1, r6, #1               @ 02095E80 011086e2
    add      r2, r8, #1               @ 02095E84 012088e2
    add      r3, r3, #1               @ 02095E88 013083e2
    lsl      r1, r1, #0x10            @ 02095E8C 0118a0e1
    lsl      r2, r2, #0x10            @ 02095E90 0228a0e1
    strh     r3, [r0, #0xc2]          @ 02095E94 b23cc0e1
    asr      r6, r1, #0x10            @ 02095E98 4168a0e1
    asr      r8, r2, #0x10            @ 02095E9C 4288a0e1

@ ======================================================================
@ sub_02095EA0  [arm]  addr=0x02095EA0 size=0xEC  category=unknown
@   - Contains a loop
@   - Calls: sub_02095F8C, sub_02097838, sub_0208C2DC, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095EA0:
    .arm
    cmp      r8, #0                   @ 02095EA0 000058e3
    mov      fp, #1                   @ 02095EA4 01b0a0e3
    ldr      r4, [pc, #0x914]         @ 02095EA8 14499fe5
    mov      r5, #0                   @ 02095EAC 0050a0e3
    bne      sub_02095F8C             @ 02095EB0 3500001a
    ldr      r0, [sp, #8]             @ 02095EB4 08009de5
    mov      sl, r5                   @ 02095EB8 05a0a0e1
    cmp      r0, #0                   @ 02095EBC 000050e3
    ble      sub_02095F8C             @ 02095EC0 310000da
loc_02095EC4:
    str      fp, [sp]                 @ 02095EC4 00b08de5
    str      fp, [sp, #4]             @ 02095EC8 04b08de5
    ldr      r1, [r4, #4]             @ 02095ECC 041094e5
    mov      r0, #8                   @ 02095ED0 0800a0e3
    ldr      r1, [r1, #0x1c]          @ 02095ED4 1c1091e5
    mov      r2, #0xe0                @ 02095ED8 e020a0e3
    ldrsh    r1, [r1, #0xbe]          @ 02095EDC fe1bd1e1
    mov      r3, #0x10                @ 02095EE0 1030a0e3
    lsl      r1, r1, #3               @ 02095EE4 8111a0e1
    add      r1, r1, #0x20            @ 02095EE8 201081e2
    add      r1, r1, sl, lsl #4       @ 02095EEC 0a1281e0
    lsl      r1, r1, #0x10            @ 02095EF0 0118a0e1
    asr      r1, r1, #0x10            @ 02095EF4 4118a0e1
    bl       sub_02097838             @ 02095EF8 4e0600eb
    cmp      r0, #0                   @ 02095EFC 000050e3
    beq      loc_02095F74             @ 02095F00 1b00000a
    ldr      r1, [r4, #4]             @ 02095F04 041094e5
    add      r0, r8, #1               @ 02095F08 010088e2
    lsl      r0, r0, #0x10            @ 02095F0C 0008a0e1
    asr      r8, r0, #0x10            @ 02095F10 4088a0e1
    add      r0, r6, #1               @ 02095F14 010086e2
    lsl      r0, r0, #0x10            @ 02095F18 0008a0e1
    ldr      r1, [r1, #0x1c]          @ 02095F1C 1c1091e5
    asr      r6, r0, #0x10            @ 02095F20 4068a0e1
    ldrsh    r0, [r1, #0xc0]          @ 02095F24 f00cd1e1
    cmp      r0, sl                   @ 02095F28 0a0050e1
    addeq    r0, sb, #1               @ 02095F2C 01008902
    lsleq    r0, r0, #0x10            @ 02095F30 0008a001
    asreq    sb, r0, #0x10            @ 02095F34 4098a001
    beq      loc_02095F74             @ 02095F38 0d00000a
    strh     sl, [r1, #0xc0]          @ 02095F3C b0acc1e1
    ldr      r0, [sp, #8]             @ 02095F40 08009de5
    ldr      r1, [r4, #4]             @ 02095F44 041094e5
    cmp      r0, #0                   @ 02095F48 000050e3
    ldr      r0, [r1, #0x1c]          @ 02095F4C 1c0091e5
    add      r0, r0, #0x700           @ 02095F50 070c80e2
    ldrsh    r1, [r0, #0xc2]          @ 02095F54 f21cd0e1
    add      r1, r1, #1               @ 02095F58 011081e2
    strh     r1, [r0, #0xc2]          @ 02095F5C b21cc0e1
    beq      loc_02095F74             @ 02095F60 0300000a
    mov      r0, r5                   @ 02095F64 0500a0e1
    bl       sub_0208C2DC             @ 02095F68 dbd8ffeb
    mov      r0, r5                   @ 02095F6C 0500a0e1
    bl       sub_0208C1D4             @ 02095F70 97d8ffeb
loc_02095F74:
    add      r0, sl, #1               @ 02095F74 01008ae2
    lsl      r1, r0, #0x10            @ 02095F78 0018a0e1
    ldr      r0, [sp, #8]             @ 02095F7C 08009de5
    asr      sl, r1, #0x10            @ 02095F80 41a8a0e1
    cmp      r0, r1, asr #16          @ 02095F84 410850e1
    bgt      loc_02095EC4             @ 02095F88 cdffffca

@ ======================================================================
@ sub_02095F8C  [arm]  addr=0x02095F8C size=0x594  category=unknown
@   - Contains a loop
@   - Calls: sub_02097838, thunk_0207A3F0, sub_0208C2DC, sub_0208C1D4, thunk_0207A3C0, cache_mpu_02096520
@   - Called from 1 known site(s)
@ ======================================================================
sub_02095F8C:
    .arm
    cmp      r8, #0                   @ 02095F8C 000058e3
    mov      sl, #1                   @ 02095F90 01a0a0e3
    ldr      r4, [pc, #0x828]         @ 02095F94 28489fe5
    mov      r5, #0                   @ 02095F98 0050a0e3
    bne      loc_0209604C             @ 02095F9C 2a00001a
    ldr      r0, [r4, #4]             @ 02095FA0 040094e5
    mov      r2, #0x60                @ 02095FA4 6020a0e3
    ldr      r1, [r0, #0x1c]          @ 02095FA8 1c1090e5
    mov      r3, #0x10                @ 02095FAC 1030a0e3
    ldr      r0, [r1, #0xc8]          @ 02095FB0 c80091e5
    tst      r0, #0x20000             @ 02095FB4 020810e3
    mov      r0, #0xa0                @ 02095FB8 a000a0e3
    beq      loc_02096008             @ 02095FBC 1100000a
    mov      fp, sl                   @ 02095FC0 0ab0a0e1
    str      fp, [sp]                 @ 02095FC4 00b08de5
    str      fp, [sp, #4]             @ 02095FC8 04b08de5
    ldrsh    r1, [r1, #0xbe]          @ 02095FCC fe1bd1e1
    lsl      r1, r1, #3               @ 02095FD0 8111a0e1
    add      r1, r1, #0x88            @ 02095FD4 881081e2
    lsl      r1, r1, #0x10            @ 02095FD8 0118a0e1
    asr      r1, r1, #0x10            @ 02095FDC 4118a0e1
    bl       sub_02097838             @ 02095FE0 140600eb
    cmp      r0, #0                   @ 02095FE4 000050e3
    beq      loc_0209604C             @ 02095FE8 1700000a
    ldr      r0, [r4, #4]             @ 02095FEC 040094e5
    add      r2, r8, #1               @ 02095FF0 012088e2
    ldr      r1, [r0, #0x1c]          @ 02095FF4 1c1090e5
    lsl      r0, r2, #0x10            @ 02095FF8 0208a0e1
    add      r1, r1, #0x700           @ 02095FFC 071c81e2
    strh     fp, [r1, #0xc6]          @ 02096000 b6bcc1e1
    b        loc_02096048             @ 02096004 0f0000ea
loc_02096008:
    str      sl, [sp]                 @ 02096008 00a08de5
    str      sl, [sp, #4]             @ 0209600C 04a08de5
    ldrsh    r1, [r1, #0xbe]          @ 02096010 fe1bd1e1
    lsl      r1, r1, #3               @ 02096014 8111a0e1
    add      r1, r1, #0x90            @ 02096018 901081e2
    lsl      r1, r1, #0x10            @ 0209601C 0118a0e1
    asr      r1, r1, #0x10            @ 02096020 4118a0e1
    bl       sub_02097838             @ 02096024 030600eb
    cmp      r0, #0                   @ 02096028 000050e3
    beq      loc_0209604C             @ 0209602C 0600000a
    ldr      r0, [r4, #4]             @ 02096030 040094e5
    add      r2, r8, #1               @ 02096034 012088e2
    ldr      r1, [r0, #0x1c]          @ 02096038 1c1090e5
    lsl      r0, r2, #0x10            @ 0209603C 0208a0e1
    add      r1, r1, #0x700           @ 02096040 071c81e2
    strh     sl, [r1, #0xc6]          @ 02096044 b6acc1e1
loc_02096048:
    asr      r8, r0, #0x10            @ 02096048 4088a0e1
loc_0209604C:
    cmp      r8, #0                   @ 0209604C 000058e3
    bne      cache_mpu_02096520       @ 02096050 3201001a
    bl       thunk_0207A3F0           @ 02096054 e590ffeb
    tst      r0, #0x40                @ 02096058 400010e3
    beq      loc_02096194             @ 0209605C 4c00000a
    ldr      r0, [r4, #4]             @ 02096060 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096064 1c1090e5
    ldrsh    r0, [r1, #0xc0]          @ 02096068 f00cd1e1
    cmp      r0, #0                   @ 0209606C 000050e3
    beq      loc_020960C0             @ 02096070 1200000a
    sub      r0, r0, #1               @ 02096074 010040e2
    strh     r0, [r1, #0xc0]          @ 02096078 b00cc1e1
    ldr      r1, [r4, #4]             @ 0209607C 041094e5
    add      r0, r6, #1               @ 02096080 010086e2
    ldr      r1, [r1, #0x1c]          @ 02096084 1c1091e5
    lsl      r2, r0, #0x10            @ 02096088 0028a0e1
    add      r1, r1, #0x700           @ 0209608C 071c81e2
    ldr      r0, [sp, #8]             @ 02096090 08009de5
    ldrsh    r3, [r1, #0xc2]          @ 02096094 f23cd1e1
    cmp      r0, #0                   @ 02096098 000050e3
    asr      r6, r2, #0x10            @ 0209609C 4268a0e1
    add      r0, r3, #1               @ 020960A0 010083e2
    strh     r0, [r1, #0xc2]          @ 020960A4 b20cc1e1
    beq      cache_mpu_02096520       @ 020960A8 1c01000a
loc_020960AC:
    mov      r0, r5                   @ 020960AC 0500a0e1
    bl       sub_0208C2DC             @ 020960B0 89d8ffeb
    mov      r0, r5                   @ 020960B4 0500a0e1
loc_020960B8:
    bl       sub_0208C1D4             @ 020960B8 45d8ffeb
    b        cache_mpu_02096520       @ 020960BC 170100ea
loc_020960C0:
    ldrsh    r0, [r1, #0xc2]          @ 020960C0 f20cd1e1
    cmp      r0, #0                   @ 020960C4 000050e3
    beq      loc_02096108             @ 020960C8 0e00000a
    sub      r0, r0, #1               @ 020960CC 010040e2
    strh     r0, [r1, #0xc2]          @ 020960D0 b20cc1e1
    ldr      r1, [r4, #4]             @ 020960D4 041094e5
    add      r0, r6, #1               @ 020960D8 010086e2
    ldr      r1, [r1, #0x1c]          @ 020960DC 1c1091e5
    lsl      r2, r0, #0x10            @ 020960E0 0028a0e1
    add      r1, r1, #0x700           @ 020960E4 071c81e2
    ldr      r0, [sp, #8]             @ 020960E8 08009de5
    ldrsh    r3, [r1, #0xc2]          @ 020960EC f23cd1e1
    cmp      r0, #0                   @ 020960F0 000050e3
    asr      r6, r2, #0x10            @ 020960F4 4268a0e1
    add      r0, r3, #1               @ 020960F8 010083e2
    strh     r0, [r1, #0xc2]          @ 020960FC b20cc1e1
    beq      cache_mpu_02096520       @ 02096100 0601000a
    b        loc_020960AC             @ 02096104 e8ffffea
loc_02096108:
    bl       thunk_0207A3C0           @ 02096108 ac90ffeb
    tst      r0, #0x40                @ 0209610C 400010e3
    beq      cache_mpu_02096520       @ 02096110 0201000a
    ldr      r1, [r4, #4]             @ 02096114 041094e5
    add      r0, r6, #1               @ 02096118 010086e2
    ldr      r2, [r1, #0x1c]          @ 0209611C 1c2091e5
    lsl      r1, r0, #0x10            @ 02096120 0018a0e1
    add      r0, r2, #0x700           @ 02096124 070c82e2
    ldrsh    r2, [r0, #0xc2]          @ 02096128 f22cd0e1
    asr      r6, r1, #0x10            @ 0209612C 4168a0e1
    add      r2, r2, #1               @ 02096130 012082e2
    strh     r2, [r0, #0xc2]          @ 02096134 b22cc0e1
    ldr      r0, [sp, #8]             @ 02096138 08009de5
    cmp      r0, #0                   @ 0209613C 000050e3
    beq      loc_02096154             @ 02096140 0300000a
    mov      r0, r5                   @ 02096144 0500a0e1
    bl       sub_0208C2DC             @ 02096148 63d8ffeb
    mov      r0, r5                   @ 0209614C 0500a0e1
    bl       sub_0208C1D4             @ 02096150 1fd8ffeb
loc_02096154:
    ldr      r0, [r4, #4]             @ 02096154 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096158 1c1090e5
    ldrsh    r0, [r1, #0xba]          @ 0209615C fa0bd1e1
    cmp      r0, #6                   @ 02096160 060050e3
    ldrle    r0, [sp, #0xc]           @ 02096164 0c009dd5
    suble    r0, r0, #1               @ 02096168 010040d2
    strhle   r0, [r1, #0xc0]          @ 0209616C b00cc1d1
    ble      cache_mpu_02096520       @ 02096170 ea0000da
    mov      r0, #5                   @ 02096174 0500a0e3
    strh     r0, [r1, #0xc0]          @ 02096178 b00cc1e1
    ldr      r0, [r4, #4]             @ 0209617C 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096180 1c1090e5
    ldrsh    r0, [r1, #0xba]          @ 02096184 fa0bd1e1
    sub      r0, r0, #6               @ 02096188 060040e2
    strh     r0, [r1, #0xc2]          @ 0209618C b20cc1e1
    b        cache_mpu_02096520       @ 02096190 e20000ea
loc_02096194:
    bl       thunk_0207A3F0           @ 02096194 9590ffeb
    tst      r0, #0x80                @ 02096198 800010e3
    beq      loc_02096368             @ 0209619C 7100000a
    cmp      r7, #0                   @ 020961A0 000057e3
    bne      loc_02096270             @ 020961A4 3100001a
    ldr      r1, [r4, #4]             @ 020961A8 041094e5
    ldr      r0, [sp, #0xc]           @ 020961AC 0c009de5
    ldr      r2, [r1, #0x1c]          @ 020961B0 1c2091e5
    sub      r0, r0, #1               @ 020961B4 010040e2
    ldrsh    r1, [r2, #0xc0]          @ 020961B8 f01cd2e1
    cmp      r1, r0                   @ 020961BC 000051e1
    bge      loc_02096210             @ 020961C0 120000aa
    add      r0, r1, #1               @ 020961C4 010081e2
    strh     r0, [r2, #0xc0]          @ 020961C8 b00cc2e1
    ldr      r1, [r4, #4]             @ 020961CC 041094e5
    add      r0, r6, #1               @ 020961D0 010086e2
    ldr      r1, [r1, #0x1c]          @ 020961D4 1c1091e5
    lsl      r2, r0, #0x10            @ 020961D8 0028a0e1
    add      r1, r1, #0x700           @ 020961DC 071c81e2
    ldrsh    r3, [r1, #0xc2]          @ 020961E0 f23cd1e1
    ldr      r0, [sp, #8]             @ 020961E4 08009de5
    asr      r6, r2, #0x10            @ 020961E8 4268a0e1
    cmp      r0, #0                   @ 020961EC 000050e3
    add      r0, r3, #1               @ 020961F0 010083e2
    strh     r0, [r1, #0xc2]          @ 020961F4 b20cc1e1
    mov      r4, #0                   @ 020961F8 0040a0e3
    beq      cache_mpu_02096520       @ 020961FC c700000a
    mov      r0, r4                   @ 02096200 0400a0e1
    bl       sub_0208C2DC             @ 02096204 34d8ffeb
    mov      r0, r4                   @ 02096208 0400a0e1
    b        loc_020960B8             @ 0209620C a9ffffea
loc_02096210:
    ldr      r8, [pc, #0x5ac]         @ 02096210 ac859fe5
    bl       thunk_0207A3C0           @ 02096214 6990ffeb
    tst      r0, #0x80                @ 02096218 800010e3
    beq      cache_mpu_02096520       @ 0209621C bf00000a
    ldr      r0, [r4, #4]             @ 02096220 040094e5
    add      r1, r6, #1               @ 02096224 011086e2
    ldr      r0, [r0, #0x1c]          @ 02096228 1c0090e5
    lsl      r1, r1, #0x10            @ 0209622C 0118a0e1
    add      r0, r0, #0x700           @ 02096230 070c80e2
    ldrsh    r2, [r0, #0xc2]          @ 02096234 f22cd0e1
    asr      r6, r1, #0x10            @ 02096238 4168a0e1
    add      r2, r2, #1               @ 0209623C 012082e2
    strh     r2, [r0, #0xc2]          @ 02096240 b22cc0e1
    ldr      r0, [sp, #8]             @ 02096244 08009de5
    cmp      r0, #0                   @ 02096248 000050e3
    beq      loc_02096260             @ 0209624C 0300000a
    mov      r0, r5                   @ 02096250 0500a0e1
    bl       sub_0208C2DC             @ 02096254 20d8ffeb
    mov      r0, r5                   @ 02096258 0500a0e1
    bl       sub_0208C1D4             @ 0209625C dcd7ffeb
loc_02096260:
    ldr      r0, [r8, #4]             @ 02096260 040098e5
loc_02096264:
    ldr      r0, [r0, #0x1c]          @ 02096264 1c0090e5
    strh     r5, [r0, #0xc0]          @ 02096268 b05cc0e1
    b        cache_mpu_02096520       @ 0209626C ab0000ea
loc_02096270:
    ldr      r0, [r4, #4]             @ 02096270 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096274 1c1090e5
    ldrsh    r0, [r1, #0xc0]          @ 02096278 f00cd1e1
    cmp      r0, #5                   @ 0209627C 050050e3
    bge      loc_020962C0             @ 02096280 0e0000aa
    add      r0, r0, #1               @ 02096284 010080e2
    strh     r0, [r1, #0xc0]          @ 02096288 b00cc1e1
    ldr      r1, [r4, #4]             @ 0209628C 041094e5
    add      r0, r6, #1               @ 02096290 010086e2
    ldr      r1, [r1, #0x1c]          @ 02096294 1c1091e5
    lsl      r2, r0, #0x10            @ 02096298 0028a0e1
    add      r1, r1, #0x700           @ 0209629C 071c81e2
    ldr      r0, [sp, #8]             @ 020962A0 08009de5
    ldrsh    r3, [r1, #0xc2]          @ 020962A4 f23cd1e1
    cmp      r0, #0                   @ 020962A8 000050e3
    asr      r6, r2, #0x10            @ 020962AC 4268a0e1
    add      r0, r3, #1               @ 020962B0 010083e2
    strh     r0, [r1, #0xc2]          @ 020962B4 b20cc1e1
    beq      cache_mpu_02096520       @ 020962B8 9800000a
    b        loc_020960AC             @ 020962BC 7affffea
loc_020962C0:
    ldrsh    r0, [r1, #0xc2]          @ 020962C0 f20cd1e1
    cmp      r0, r7                   @ 020962C4 070050e1
    bge      loc_02096308             @ 020962C8 0e0000aa
    add      r0, r0, #1               @ 020962CC 010080e2
    strh     r0, [r1, #0xc2]          @ 020962D0 b20cc1e1
    ldr      r1, [r4, #4]             @ 020962D4 041094e5
    add      r0, r6, #1               @ 020962D8 010086e2
    ldr      r1, [r1, #0x1c]          @ 020962DC 1c1091e5
    lsl      r2, r0, #0x10            @ 020962E0 0028a0e1
    add      r1, r1, #0x700           @ 020962E4 071c81e2
    ldr      r0, [sp, #8]             @ 020962E8 08009de5
    ldrsh    r3, [r1, #0xc2]          @ 020962EC f23cd1e1
    cmp      r0, #0                   @ 020962F0 000050e3
    asr      r6, r2, #0x10            @ 020962F4 4268a0e1
    add      r0, r3, #1               @ 020962F8 010083e2
    strh     r0, [r1, #0xc2]          @ 020962FC b20cc1e1
    beq      cache_mpu_02096520       @ 02096300 8600000a
    b        loc_020960AC             @ 02096304 68ffffea
loc_02096308:
    bl       thunk_0207A3C0           @ 02096308 2c90ffeb
    tst      r0, #0x80                @ 0209630C 800010e3
    beq      cache_mpu_02096520       @ 02096310 8200000a
    ldr      r1, [r4, #4]             @ 02096314 041094e5
    add      r0, r6, #1               @ 02096318 010086e2
    ldr      r2, [r1, #0x1c]          @ 0209631C 1c2091e5
    lsl      r1, r0, #0x10            @ 02096320 0018a0e1
    add      r0, r2, #0x700           @ 02096324 070c82e2
    ldrsh    r2, [r0, #0xc2]          @ 02096328 f22cd0e1
    asr      r6, r1, #0x10            @ 0209632C 4168a0e1
    add      r2, r2, #1               @ 02096330 012082e2
    strh     r2, [r0, #0xc2]          @ 02096334 b22cc0e1
    ldr      r0, [sp, #8]             @ 02096338 08009de5
    cmp      r0, #0                   @ 0209633C 000050e3
    beq      loc_02096354             @ 02096340 0300000a
    mov      r0, r5                   @ 02096344 0500a0e1
    bl       sub_0208C2DC             @ 02096348 e3d7ffeb
    mov      r0, r5                   @ 0209634C 0500a0e1
    bl       sub_0208C1D4             @ 02096350 9fd7ffeb
loc_02096354:
    ldr      r0, [r4, #4]             @ 02096354 040094e5
    ldr      r0, [r0, #0x1c]          @ 02096358 1c0090e5
    strh     r5, [r0, #0xc2]          @ 0209635C b25cc0e1
    ldr      r0, [r4, #4]             @ 02096360 040094e5
    b        loc_02096264             @ 02096364 beffffea
loc_02096368:
    bl       thunk_0207A3F0           @ 02096368 2090ffeb
    tst      r0, #0x20                @ 0209636C 200010e3
    beq      loc_020963F0             @ 02096370 1e00000a
    ldr      r0, [r4, #4]             @ 02096374 040094e5
    ldr      r0, [r0, #0x1c]          @ 02096378 1c0090e5
    strh     r5, [r0, #0xc0]          @ 0209637C b05cc0e1
    ldr      r0, [r4, #4]             @ 02096380 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096384 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02096388 f20cd1e1
    sub      r0, r0, #6               @ 0209638C 060040e2
    strh     r0, [r1, #0xc2]          @ 02096390 b20cc1e1
    ldr      r0, [r4, #4]             @ 02096394 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096398 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 0209639C f20cd1e1
    cmp      r0, #0                   @ 020963A0 000050e3
    ldr      r0, [pc, #0x418]         @ 020963A4 18049fe5
    strhlt   r5, [r1, #0xc2]          @ 020963A8 b25cc1b1
    ldr      r1, [r0, #4]             @ 020963AC 041090e5
    ldr      r0, [sp, #8]             @ 020963B0 08009de5
    cmp      r0, #0                   @ 020963B4 000050e3
    ldr      r0, [r1, #0x1c]          @ 020963B8 1c0091e5
    add      r0, r0, #0x700           @ 020963BC 070c80e2
    ldrsh    r1, [r0, #0xc2]          @ 020963C0 f21cd0e1
    add      r1, r1, #1               @ 020963C4 011081e2
    strh     r1, [r0, #0xc2]          @ 020963C8 b21cc0e1
    beq      loc_020963E0             @ 020963CC 0300000a
    mov      r0, r5                   @ 020963D0 0500a0e1
    bl       sub_0208C2DC             @ 020963D4 c0d7ffeb
    mov      r0, r5                   @ 020963D8 0500a0e1
    bl       sub_0208C1D4             @ 020963DC 7cd7ffeb
loc_020963E0:
    add      r0, r6, #1               @ 020963E0 010086e2
    lsl      r0, r0, #0x10            @ 020963E4 0008a0e1
    asr      r6, r0, #0x10            @ 020963E8 4068a0e1
    b        cache_mpu_02096520       @ 020963EC 4b0000ea
loc_020963F0:
    bl       thunk_0207A3F0           @ 020963F0 fe8fffeb
    tst      r0, #0x10                @ 020963F4 100010e3
    beq      loc_02096478             @ 020963F8 1e00000a
    ldr      r0, [sp, #8]             @ 020963FC 08009de5
    ldr      r1, [r4, #4]             @ 02096400 041094e5
    sub      r2, r0, #1               @ 02096404 012040e2
    ldr      r0, [r1, #0x1c]          @ 02096408 1c0091e5
    strh     r2, [r0, #0xc0]          @ 0209640C b02cc0e1
    ldr      r0, [r4, #4]             @ 02096410 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096414 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02096418 f20cd1e1
    cmp      r0, r7                   @ 0209641C 070050e1
    beq      loc_02096440             @ 02096420 0600000a
    add      r0, r0, #6               @ 02096424 060080e2
    strh     r0, [r1, #0xc2]          @ 02096428 b20cc1e1
    ldr      r0, [r4, #4]             @ 0209642C 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096430 1c1090e5
    ldrsh    r0, [r1, #0xc2]          @ 02096434 f20cd1e1
    cmp      r0, r7                   @ 02096438 070050e1
    strhge   r7, [r1, #0xc2]          @ 0209643C b27cc1a1
loc_02096440:
    ldr      r0, [r4, #4]             @ 02096440 040094e5
    ldr      r1, [r0, #0x1c]          @ 02096444 1c1090e5
    ldr      r0, [sp, #8]             @ 02096448 08009de5
    cmp      r0, #0                   @ 0209644C 000050e3
    add      r0, r1, #0x700           @ 02096450 070c81e2
    ldrsh    r1, [r0, #0xc2]          @ 02096454 f21cd0e1
    add      r1, r1, #1               @ 02096458 011081e2
    strh     r1, [r0, #0xc2]          @ 0209645C b21cc0e1
    beq      loc_02096474             @ 02096460 0300000a
    mov      r0, r5                   @ 02096464 0500a0e1
    bl       sub_0208C2DC             @ 02096468 9bd7ffeb
    mov      r0, r5                   @ 0209646C 0500a0e1
    bl       sub_0208C1D4             @ 02096470 57d7ffeb
loc_02096474:
    b        loc_020963E0             @ 02096474 d9ffffea
loc_02096478:
    bl       thunk_0207A3C0           @ 02096478 d08fffeb
    tst      r0, #1                   @ 0209647C 010010e3
    addne    r0, sb, #1               @ 02096480 01008912
    lslne    r0, r0, #0x10            @ 02096484 0008a011
    asrne    sb, r0, #0x10            @ 02096488 4098a011
    bne      cache_mpu_02096520       @ 0209648C 2300001a
    bl       thunk_0207A3C0           @ 02096490 ca8fffeb
    tst      r0, #2                   @ 02096494 020010e3
    beq      loc_020964F8             @ 02096498 1600000a
    ldr      r0, [r4, #4]             @ 0209649C 040094e5
    ldr      r0, [r0, #0x1c]          @ 020964A0 1c0090e5
    add      r0, r0, #0x700           @ 020964A4 070c80e2
    ldrsh    r1, [r0, #0xb6]          @ 020964A8 f61bd0e1
    cmp      r1, #0                   @ 020964AC 000051e3
    bne      cache_mpu_02096520       @ 020964B0 1a00001a
    mvn      r1, #1                   @ 020964B4 0110e0e3
    strh     r1, [r0, #0xb8]          @ 020964B8 b81bc0e1
    ldr      r0, [r4, #4]             @ 020964BC 040094e5
    ldr      r1, [r0, #0x1c]          @ 020964C0 1c1090e5
    add      r0, r1, #0x700           @ 020964C4 070c81e2
    ldrsh    r0, [r0, #0xb6]          @ 020964C8 f60bd0e1
    cmp      r0, #0                   @ 020964CC 000050e3
    addne    sp, sp, #0xa0            @ 020964D0 a0d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020964D4 f88fbd18
    ldr      r0, [r1, #0xc8]          @ 020964D8 c80091e5
    tst      r0, #0x100000            @ 020964DC 010610e3
    addne    sp, sp, #0xa0            @ 020964E0 a0d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020964E4 f88fbd18
    mov      r0, #2                   @ 020964E8 0200a0e3
    bl       sub_0208C1D4             @ 020964EC 38d7ffeb
    add      sp, sp, #0xa0            @ 020964F0 a0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020964F4 f88fbde8
loc_020964F8:
    bl       thunk_0207A3C0           @ 020964F8 b08fffeb
    tst      r0, #0x400               @ 020964FC 010b10e3
    beq      cache_mpu_02096520       @ 02096500 0600000a
    ldr      r1, [r4, #4]             @ 02096504 041094e5
    add      r0, r6, #1               @ 02096508 010086e2
    ldr      r2, [r1, #0x1c]          @ 0209650C 1c2091e5
    lsl      r1, r0, #0x10            @ 02096510 0018a0e1
    add      r0, r2, #0x700           @ 02096514 070c82e2
    strh     sl, [r0, #0xc6]          @ 02096518 b6acc0e1
    asr      r6, r1, #0x10            @ 0209651C 4168a0e1

@ ======================================================================
@ cache_mpu_02096520  [arm]  addr=0x02096520 size=0xE8  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: sub_0208C1D4, sub_020CA964, cache_mpu_02079258, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02096520:
    .arm
    ldr      r4, [pc, #0x29c]         @ 02096520 9c429fe5
    ldr      r0, [r4, #4]             @ 02096524 040094e5
    ldr      r0, [r0, #0x1c]          @ 02096528 1c0090e5
    ldr      r1, [r0, #0xc8]          @ 0209652C c81090e5
    tst      r1, #0x10000             @ 02096530 010811e3
    beq      loc_02096570             @ 02096534 0d00000a
    cmp      sb, #0                   @ 02096538 000059e3
    beq      sub_02096608             @ 0209653C 3100000a
    tst      r1, #0x80000             @ 02096540 020711e3
    bne      loc_02096550             @ 02096544 0100001a
    mov      r0, #1                   @ 02096548 0100a0e3
    bl       sub_0208C1D4             @ 0209654C 20d7ffeb
loc_02096550:
    ldr      r0, [r4, #4]             @ 02096550 040094e5
    ldr      r0, [r0, #0x1c]          @ 02096554 1c0090e5
    ldrsh    r2, [r0, #0xc2]          @ 02096558 f22cd0e1
    ldrsh    r1, [r0, #0xc0]          @ 0209655C f01cd0e1
    add      r0, r0, #0x700           @ 02096560 070c80e2
    add      r1, r2, r1               @ 02096564 011082e0
loc_02096568:
    strh     r1, [r0, #0xb8]          @ 02096568 b81bc0e1
    b        sub_02096608             @ 0209656C 250000ea
loc_02096570:
    cmp      sb, #0                   @ 02096570 000059e3
    ldrne    r0, [sp, #0xc]           @ 02096574 0c009d15
    cmpne    r0, #0                   @ 02096578 00005013
    beq      sub_02096608             @ 0209657C 2100000a
    tst      r1, #0x80000             @ 02096580 020711e3
    bne      loc_02096590             @ 02096584 0100001a
    mov      r0, #1                   @ 02096588 0100a0e3
    bl       sub_0208C1D4             @ 0209658C 10d7ffeb
loc_02096590:
    b        loc_02096550             @ 02096590 eeffffea
loc_02096594:
    mov      r0, r2                   @ 02096594 0200a0e1
    mov      r1, r8                   @ 02096598 0810a0e1
    bl       sub_020CA964             @ 0209659C f0d000eb
    ldr      r0, [r4, #4]             @ 020965A0 040094e5
    mov      r1, r8                   @ 020965A4 0810a0e1
    ldr      r0, [r0, #0x1c]          @ 020965A8 1c0090e5
    add      r0, r0, #4               @ 020965AC 040080e2
    bl       sub_020CA964             @ 020965B0 ebd000eb
    ldr      r0, [r4, #4]             @ 020965B4 040094e5
    mov      r1, r8                   @ 020965B8 0810a0e1
    ldr      r0, [r0, #0x1c]          @ 020965BC 1c0090e5
    add      r0, r0, #8               @ 020965C0 080080e2
    bl       sub_020CA964             @ 020965C4 e6d000eb
    strh     r5, [sp, #0x10]          @ 020965C8 b051cde1
    ldr      r1, [r4, #4]             @ 020965CC 041094e5
    ldr      r0, [pc, #0x1f0]         @ 020965D0 f0019fe5 | func pointer
    ldr      r2, [r1, #0x1c]          @ 020965D4 1c2091e5
    add      r1, sp, #0x10            @ 020965D8 10108de2
    add      r2, r2, #0x700           @ 020965DC 072c82e2
    strh     r5, [r2, #0xc0]          @ 020965E0 b05cc2e1
    bl       cache_mpu_02079258       @ 020965E4 1b8bffeb
    ldr      r0, [r4, #4]             @ 020965E8 040094e5
    ldr      r1, [r0, #0x1c]          @ 020965EC 1c1090e5
    add      r1, r1, #0x700           @ 020965F0 071c81e2
    ldrsh    r1, [r1, #0xbc]          @ 020965F4 fc1bd1e1
    cmp      r1, #0                   @ 020965F8 000051e3
    bgt      sub_02096608             @ 020965FC 010000ca
    b        loc_02096604             @ 02096600 ffffffea
loc_02096604:
    bl       sub_02079118             @ 02096604 c38affeb

