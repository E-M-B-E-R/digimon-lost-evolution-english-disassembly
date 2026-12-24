@ FILE 078_format_020DC7A0.s  addr=0x020DC7A0-0x020DF4B8  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ thunk_020DC7A0  [arm]  addr=0x020DC7A0 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020DC7A0:
    .arm
    ldr      r0, [pc, #4]             @ 020DC7A0 04009fe5
    ldr      r0, [r0, #4]             @ 020DC7A4 040090e5
    bx       lr                       @ 020DC7A8 1eff2fe1
    .word    0x0223B3A8          @ 020DC7AC

@ ======================================================================
@ sub_020DC7B0  [arm]  addr=0x020DC7B0 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207EC24, heap_alloc, alloc_count_inc, mi_cpu_fill8, resource_ref_acquire, sub_020DEF8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DC7B0:
    .arm
    push     {r4, r5, r6, lr}         @ 020DC7B0 70402de9
    ldr      r4, [pc, #0x94]          @ 020DC7B4 94409fe5
    mov      r0, #0                   @ 020DC7B8 0000a0e3
    mov      r1, r4                   @ 020DC7BC 0410a0e1
    bl       sub_0207EC24             @ 020DC7C0 1789feeb
    mov      r1, r4                   @ 020DC7C4 0410a0e1
    mov      r0, #1                   @ 020DC7C8 0100a0e3
    bl       sub_0207EC24             @ 020DC7CC 1489feeb
    ldr      r0, [pc, #0x7c]          @ 020DC7D0 7c009fe5
    ldr      r1, [pc, #0x7c]          @ 020DC7D4 7c109fe5
    ldr      r0, [r0]                 @ 020DC7D8 000090e5
    mov      r2, #4                   @ 020DC7DC 0420a0e3
    bl       heap_alloc               @ 020DC7E0 b92ffdeb
    movs     r6, r0                   @ 020DC7E4 0060b0e1
    beq      loc_020DC7F0             @ 020DC7E8 0000000a
    bl       alloc_count_inc          @ 020DC7EC 4976feeb
loc_020DC7F0:
    ldr      r4, [pc, #0x64]          @ 020DC7F0 64409fe5
    mov      r5, #0                   @ 020DC7F4 0050a0e3
    ldr      r0, [r4]                 @ 020DC7F8 000094e5
    ldr      r2, [pc, #0x54]          @ 020DC7FC 54209fe5
    str      r6, [r0, #0x1c]          @ 020DC800 1c6080e5
    ldr      r0, [r4]                 @ 020DC804 000094e5
    mov      r1, r5                   @ 020DC808 0510a0e1
    ldr      r0, [r0, #0x1c]          @ 020DC80C 1c0090e5
    bl       mi_cpu_fill8             @ 020DC810 dcadfceb
    ldr      r1, [r4]                 @ 020DC814 001094e5
    mov      r0, r5                   @ 020DC818 0500a0e1
    ldr      r1, [r1, #0x1c]          @ 020DC81C 1c1091e5
    mov      r2, #0x64                @ 020DC820 6420a0e3
    add      r1, r1, #0x2500          @ 020DC824 251c81e2
    strh     r2, [r1, #0x10]          @ 020DC828 b021c1e1
    bl       resource_ref_acquire     @ 020DC82C 3eb1feeb
    mov      r0, #6                   @ 020DC830 0600a0e3
    bl       resource_ref_acquire     @ 020DC834 3cb1feeb
    ldr      r0, [r4]                 @ 020DC838 000094e5
    ldr      r0, [r0, #0x1c]          @ 020DC83C 1c0090e5
    bl       sub_020DEF8C             @ 020DC840 d10900eb
    mov      r0, #1                   @ 020DC844 0100a0e3
    str      r0, [r4, #4]             @ 020DC848 040084e5
    pop      {r4, r5, r6, pc}         @ 020DC84C 7080bde8
    .word    0x00007FFF          @ 020DC850
    .word    0x02173614          @ 020DC854
    .word    0x00002544          @ 020DC858
    .word    0x0223B3A8          @ 020DC85C

@ ======================================================================
@ sub_020DC860  [arm]  addr=0x020DC860 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DF24C, alloc_count_dec, heap_free, display_02083B54, resource_ref_release, thunk_020E1280
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DC860:
    .arm
    push     {r4, lr}                 @ 020DC860 10402de9
    bl       sub_020DF24C             @ 020DC864 780a00eb
    ldr      r0, [pc, #0x54]          @ 020DC868 54009fe5
    ldr      r0, [r0]                 @ 020DC86C 000090e5
    ldr      r4, [r0, #0x1c]          @ 020DC870 1c4090e5
    cmp      r4, #0                   @ 020DC874 000054e3
    beq      loc_020DC880             @ 020DC878 0000000a
    bl       alloc_count_dec          @ 020DC87C 2b76feeb
loc_020DC880:
    ldr      r0, [pc, #0x40]          @ 020DC880 40009fe5
    mov      r1, r4                   @ 020DC884 0410a0e1
    ldr      r0, [r0]                 @ 020DC888 000090e5
    bl       heap_free                @ 020DC88C 9a2ffdeb
    bl       display_02083B54         @ 020DC890 af9cfeeb
    mov      r0, #6                   @ 020DC894 0600a0e3
    bl       resource_ref_release     @ 020DC898 41b1feeb
    mov      r4, #0                   @ 020DC89C 0040a0e3
    mov      r0, r4                   @ 020DC8A0 0400a0e1
    bl       resource_ref_release     @ 020DC8A4 3eb1feeb
    ldr      r0, [pc, #0x14]          @ 020DC8A8 14009fe5
    str      r4, [r0, #4]             @ 020DC8AC 044080e5
    str      r4, [r0]                 @ 020DC8B0 004080e5
    bl       #0x22485d8               @ 020DC8B4 47af05eb
    mov      r0, #1                   @ 020DC8B8 0100a0e3
    bl       thunk_020E1280           @ 020DC8BC 6f1200eb
    pop      {r4, pc}                 @ 020DC8C0 1080bde8
    .word    0x0223B3A8          @ 020DC8C4
    .word    0x02173614          @ 020DC8C8

@ ======================================================================
@ sub_020DC8CC  [arm]  addr=0x020DC8CC size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DD7B0, thunk_020DF2E4, sub_02079118
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DC8CC:
    .arm
    push     {r3, lr}                 @ 020DC8CC 08402de9
    bl       sub_020DD7B0             @ 020DC8D0 b60300eb
    bl       thunk_020DF2E4           @ 020DC8D4 820a00eb
    ldr      r0, [pc, #0x1c]          @ 020DC8D8 1c009fe5
    ldr      r0, [r0]                 @ 020DC8DC 000090e5
    ldr      r1, [r0, #0x1c]          @ 020DC8E0 1c1090e5
    add      r1, r1, #0x2500          @ 020DC8E4 251c81e2
    ldrsh    r1, [r1, #0x10]          @ 020DC8E8 f011d1e1
    cmp      r1, #0                   @ 020DC8EC 000051e3
    popne    {r3, pc}                 @ 020DC8F0 0880bd18
    bl       sub_02079118             @ 020DC8F4 0772feeb
    pop      {r3, pc}                 @ 020DC8F8 0880bde8
    .word    0x0223B3A8          @ 020DC8FC

@ ======================================================================
@ sub_020DC900  [arm]  addr=0x020DC900 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DC900:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DC900 f84f2de9
    mov      r8, #0                   @ 020DC904 0080a0e3
    mvn      r6, #0                   @ 020DC908 0060e0e3
    mov      r5, r8                   @ 020DC90C 0850a0e1
    mov      fp, #1                   @ 020DC910 01b0a0e3

@ ======================================================================
@ sub_020DC914  [arm]  addr=0x020DC914 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, digimon_uid_valid, sub_020AE4C4, sub_020DCA3C, sub_020AEB70, sub_020AEB94, species_get_info, sub_020CBBB8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DC914:
    .arm
    mov      r0, r8                   @ 020DC914 0800a0e1
    bl       save_digimon_get         @ 020DC918 5145ffeb
    mov      r7, r0                   @ 020DC91C 0070a0e1
    bl       digimon_uid_valid        @ 020DC920 5845ffeb
    cmp      r0, #0                   @ 020DC924 000050e3
    beq      sub_020DCA3C             @ 020DC928 4300000a
    ldr      r0, [r7, #0x24]          @ 020DC92C 240097e5
    tst      r0, #4                   @ 020DC930 040010e3
    bne      sub_020DCA3C             @ 020DC934 4000001a
    mov      r2, r5                   @ 020DC938 0520a0e1
    mov      sb, r6                   @ 020DC93C 0690a0e1
    ldm      r7, {r0, r1}             @ 020DC940 030097e8
    bl       sub_020AE4C4             @ 020DC944 de46ffeb
    cmp      r0, #0                   @ 020DC948 000050e3
    movne    sb, r5                   @ 020DC94C 0590a011
    mov      r2, fp                   @ 020DC950 0b20a0e1
    ldm      r7, {r0, r1}             @ 020DC954 030097e8
    bl       sub_020AE4C4             @ 020DC958 d946ffeb
    cmp      r0, #0                   @ 020DC95C 000050e3
    movne    sb, fp                   @ 020DC960 0b90a011
    mov      r2, #2                   @ 020DC964 0220a0e3
    ldm      r7, {r0, r1}             @ 020DC968 030097e8
    bl       sub_020AE4C4             @ 020DC96C d446ffeb
    cmp      r0, #0                   @ 020DC970 000050e3
    movne    sb, #2                   @ 020DC974 0290a013
    mov      r2, #3                   @ 020DC978 0320a0e3
    ldm      r7, {r0, r1}             @ 020DC97C 030097e8
    bl       sub_020AE4C4             @ 020DC980 cf46ffeb
    cmp      r0, #0                   @ 020DC984 000050e3
    movne    sb, #3                   @ 020DC988 0390a013
    cmp      sb, #0                   @ 020DC98C 000059e3
    blt      sub_020DCA3C             @ 020DC990 290000ba
    mov      r0, sb                   @ 020DC994 0900a0e1
    bl       sub_020AEB70             @ 020DC998 7448ffeb
    mov      r4, r0                   @ 020DC99C 0040a0e1
    mov      r0, sb                   @ 020DC9A0 0900a0e1
    mov      r1, r4                   @ 020DC9A4 0410a0e1
    bl       sub_020AEB94             @ 020DC9A8 7948ffeb
    sub      r0, r0, #1               @ 020DC9AC 010040e2
    lsl      r0, r0, #0x18            @ 020DC9B0 000ca0e1
    asr      sl, r0, #0x18            @ 020DC9B4 40aca0e1
    ldrsh    r0, [r7, #0xc]           @ 020DC9B8 fc00d7e1
    bl       species_get_info         @ 020DC9BC 853fffeb
    mov      r1, sl                   @ 020DC9C0 0a10a0e1
    mov      r2, r0                   @ 020DC9C4 0020a0e1
    mov      r0, r4                   @ 020DC9C8 0400a0e1
    ldr      r2, [r2]                 @ 020DC9CC 002092e5
    ldrsb    r2, [r2, #3]             @ 020DC9D0 d320d2e1
    bl       sub_020CBBB8             @ 020DC9D4 77bcffeb
    ldrh     r2, [r7, #0x44]          @ 020DC9D8 b424d7e1
    lsl      r1, r0, #0x10            @ 020DC9DC 0018a0e1
    mov      r0, sb                   @ 020DC9E0 0900a0e1
    add      r1, r2, r1, lsr #16      @ 020DC9E4 211882e0
    strh     r1, [r7, #0x44]          @ 020DC9E8 b414c7e1
    bl       sub_020AEBE4             @ 020DC9EC 7c48ffeb
    mov      r4, r0                   @ 020DC9F0 0040a0e1
    mov      r0, sb                   @ 020DC9F4 0900a0e1
    mov      r1, r4                   @ 020DC9F8 0410a0e1
    bl       sub_020AEC08             @ 020DC9FC 8148ffeb
    sub      r0, r0, #1               @ 020DCA00 010040e2
    lsl      r0, r0, #0x18            @ 020DCA04 000ca0e1
    asr      sb, r0, #0x18            @ 020DCA08 409ca0e1
    ldrsh    r0, [r7, #0xc]           @ 020DCA0C fc00d7e1
    bl       species_get_info         @ 020DCA10 703fffeb
    mov      r1, sb                   @ 020DCA14 0910a0e1
    mov      r2, r0                   @ 020DCA18 0020a0e1
    mov      r0, r4                   @ 020DCA1C 0400a0e1
    ldr      r2, [r2]                 @ 020DCA20 002092e5
    ldrsb    r2, [r2, #3]             @ 020DCA24 d320d2e1
    bl       sub_020CBBE4             @ 020DCA28 6dbcffeb
    lsl      r0, r0, #0x10            @ 020DCA2C 0008a0e1
    ldrh     r1, [r7, #0x44]          @ 020DCA30 b414d7e1
    add      r0, r1, r0, lsr #16      @ 020DCA34 200881e0
    strh     r0, [r7, #0x44]          @ 020DCA38 b404c7e1

@ ======================================================================
@ sub_020DCA3C  [arm]  addr=0x020DCA3C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DC914
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DCA3C:
    .arm
    add      r0, r8, #1               @ 020DCA3C 010088e2
    lsl      r0, r0, #0x10            @ 020DCA40 0008a0e1
    asr      r8, r0, #0x10            @ 020DCA44 4088a0e1
    cmp      r8, #0x28                @ 020DCA48 280058e3
    blt      sub_020DC914             @ 020DCA4C b0ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DCA50 f88fbde8

@ ======================================================================
@ sub_020DCA54  [arm]  addr=0x020DCA54 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020DCA54:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020DCA54 f0412de9
    ldr      r5, [pc, #0x23c]         @ 020DCA58 3c529fe5
    ldr      r0, [r5]                 @ 020DCA5C 000095e5
    cmp      r0, #0                   @ 020DCA60 000050e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020DCA64 f081bd08
    mov      r8, #0                   @ 020DCA68 0080a0e3
    mov      r7, r8                   @ 020DCA6C 0870a0e1
    mov      r4, #0x34                @ 020DCA70 3440a0e3

@ ======================================================================
@ sub_020DCA74  [arm]  addr=0x020DCA74 size=0x22C  category=unknown
@   - Uses multiply instructions
@   - Calls: save_digimon_get, digimon_uid_valid, species_get_info, sub_020DCA74
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DCA74:
    .arm
    mov      r0, r7                   @ 020DCA74 0700a0e1
    bl       save_digimon_get         @ 020DCA78 f944ffeb
    mov      r6, r0                   @ 020DCA7C 0060a0e1
    bl       digimon_uid_valid        @ 020DCA80 0045ffeb
    cmp      r0, #0                   @ 020DCA84 000050e3
    beq      loc_020DCC70             @ 020DCA88 7800000a
    ldrsh    r0, [r6, #0xc]           @ 020DCA8C fc00d6e1
    bl       species_get_info         @ 020DCA90 503fffeb
    ldr      r1, [r5]                 @ 020DCA94 001095e5
    smulbb   ip, r8, r4               @ 020DCA98 88046ce1
    ldr      lr, [r1, #0x1c]          @ 020DCA9C 1ce091e5
    ldm      r6, {r2, r3}             @ 020DCAA0 0c0096e8
    add      lr, lr, ip               @ 020DCAA4 0ce08ee0
    add      lr, lr, #0x8e0           @ 020DCAA8 8eee8ee2
    add      lr, lr, #0x1000          @ 020DCAAC 01ea8ee2
    stm      lr, {r2, r3}             @ 020DCAB0 0c008ee8
    ldr      r2, [r0, #4]             @ 020DCAB4 042090e5
    ldr      r1, [r1, #0x1c]          @ 020DCAB8 1c1091e5
    ldrsh    r2, [r2]                 @ 020DCABC f020d2e1
    add      r1, r1, ip               @ 020DCAC0 0c1081e0
    add      r1, r1, #0x1000          @ 020DCAC4 011a81e2
    str      r2, [r1, #0x8e8]         @ 020DCAC8 e82881e5
    ldr      r1, [r5]                 @ 020DCACC 001095e5
    ldrsh    r3, [r6, #0xc]           @ 020DCAD0 fc30d6e1
    ldr      r1, [r1, #0x1c]          @ 020DCAD4 1c1091e5
    add      r2, r8, #1               @ 020DCAD8 012088e2
    add      r1, r1, ip               @ 020DCADC 0c1081e0
    add      r1, r1, #0x1000          @ 020DCAE0 011a81e2
    str      r3, [r1, #0x8ec]         @ 020DCAE4 ec3881e5
    ldr      r1, [r5]                 @ 020DCAE8 001095e5
    ldr      r3, [r0]                 @ 020DCAEC 003090e5
    ldr      r1, [r1, #0x1c]          @ 020DCAF0 1c1091e5
    ldrsb    r3, [r3, #2]             @ 020DCAF4 d230d3e1
    add      r1, r1, ip               @ 020DCAF8 0c1081e0
    add      r1, r1, #0x1000          @ 020DCAFC 011a81e2
    strb     r3, [r1, #0x8f0]         @ 020DCB00 f038c1e5
    ldr      r1, [r5]                 @ 020DCB04 001095e5
    ldr      r3, [r0]                 @ 020DCB08 003090e5
    ldr      r0, [r1, #0x1c]          @ 020DCB0C 1c0091e5
    ldrsb    r1, [r3, #3]             @ 020DCB10 d310d3e1
    add      r0, r0, ip               @ 020DCB14 0c0080e0
    add      r0, r0, #0x1000          @ 020DCB18 010a80e2
    strb     r1, [r0, #0x8f1]         @ 020DCB1C f118c0e5
    ldr      r0, [r5]                 @ 020DCB20 000095e5
    ldrsh    r3, [r6, #0x2a]          @ 020DCB24 fa32d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCB28 1c0090e5
    lsl      r1, r2, #0x10            @ 020DCB2C 0218a0e1
    add      r0, r0, ip               @ 020DCB30 0c0080e0
    add      r0, r0, #0x1000          @ 020DCB34 010a80e2
    str      r3, [r0, #0x904]         @ 020DCB38 043980e5
    ldr      r0, [r5]                 @ 020DCB3C 000095e5
    asr      r8, r1, #0x10            @ 020DCB40 4188a0e1
    ldr      r0, [r0, #0x1c]          @ 020DCB44 1c0090e5
    add      r0, r0, ip               @ 020DCB48 0c0080e0
    add      r0, r0, #0x1000          @ 020DCB4C 010a80e2
    ldr      r1, [r0, #0x904]         @ 020DCB50 041990e5
    str      r1, [r0, #0x8f4]         @ 020DCB54 f41880e5
    ldr      r0, [r5]                 @ 020DCB58 000095e5
    ldrsh    r1, [r6, #0x2e]          @ 020DCB5C fe12d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCB60 1c0090e5
    add      r0, r0, ip               @ 020DCB64 0c0080e0
    add      r0, r0, #0x1900          @ 020DCB68 190c80e2
    strh     r1, [r0, #8]             @ 020DCB6C b810c0e1
    ldr      r0, [r5]                 @ 020DCB70 000095e5
    ldr      r0, [r0, #0x1c]          @ 020DCB74 1c0090e5
    add      r2, r0, ip               @ 020DCB78 0c2080e0
    add      r0, r2, #0x1900          @ 020DCB7C 190c82e2
    ldrsh    r1, [r0, #8]             @ 020DCB80 f810d0e1
    add      r0, r2, #0x1800          @ 020DCB84 060b82e2
    strh     r1, [r0, #0xf8]          @ 020DCB88 b81fc0e1
    ldr      r0, [r5]                 @ 020DCB8C 000095e5
    ldrsh    r1, [r6, #0x30]          @ 020DCB90 f013d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCB94 1c0090e5
    add      r0, r0, ip               @ 020DCB98 0c0080e0
    add      r0, r0, #0x1900          @ 020DCB9C 190c80e2
    strh     r1, [r0, #0xa]           @ 020DCBA0 ba10c0e1
    ldr      r0, [r5]                 @ 020DCBA4 000095e5
    ldr      r0, [r0, #0x1c]          @ 020DCBA8 1c0090e5
    add      r2, r0, ip               @ 020DCBAC 0c2080e0
    add      r0, r2, #0x1900          @ 020DCBB0 190c82e2
    ldrsh    r1, [r0, #0xa]           @ 020DCBB4 fa10d0e1
    add      r0, r2, #0x1800          @ 020DCBB8 060b82e2
    strh     r1, [r0, #0xfa]          @ 020DCBBC ba1fc0e1
    ldr      r0, [r5]                 @ 020DCBC0 000095e5
    ldrsh    r1, [r6, #0x32]          @ 020DCBC4 f213d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCBC8 1c0090e5
    add      r0, r0, ip               @ 020DCBCC 0c0080e0
    add      r0, r0, #0x1900          @ 020DCBD0 190c80e2
    strh     r1, [r0, #0xc]           @ 020DCBD4 bc10c0e1
    ldr      r0, [r5]                 @ 020DCBD8 000095e5
    ldr      r0, [r0, #0x1c]          @ 020DCBDC 1c0090e5
    add      r2, r0, ip               @ 020DCBE0 0c2080e0
    add      r0, r2, #0x1900          @ 020DCBE4 190c82e2
    ldrsh    r1, [r0, #0xc]           @ 020DCBE8 fc10d0e1
    add      r0, r2, #0x1800          @ 020DCBEC 060b82e2
    strh     r1, [r0, #0xfc]          @ 020DCBF0 bc1fc0e1
    ldr      r0, [r5]                 @ 020DCBF4 000095e5
    ldrsh    r1, [r6, #0x34]          @ 020DCBF8 f413d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCBFC 1c0090e5
    add      r0, r0, ip               @ 020DCC00 0c0080e0
    add      r0, r0, #0x1900          @ 020DCC04 190c80e2
    strh     r1, [r0, #0xe]           @ 020DCC08 be10c0e1
    ldr      r0, [r5]                 @ 020DCC0C 000095e5
    ldr      r0, [r0, #0x1c]          @ 020DCC10 1c0090e5
    add      r2, r0, ip               @ 020DCC14 0c2080e0
    add      r0, r2, #0x1900          @ 020DCC18 190c82e2
    ldrsh    r1, [r0, #0xe]           @ 020DCC1C fe10d0e1
    add      r0, r2, #0x1800          @ 020DCC20 060b82e2
    strh     r1, [r0, #0xfe]          @ 020DCC24 be1fc0e1
    ldr      r0, [r5]                 @ 020DCC28 000095e5
    ldrsb    r1, [r6, #0x3a]          @ 020DCC2C da13d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCC30 1c0090e5
    add      r0, r0, ip               @ 020DCC34 0c0080e0
    add      r0, r0, #0x1900          @ 020DCC38 190c80e2
    strh     r1, [r0, #0x10]          @ 020DCC3C b011c0e1
    ldr      r0, [r5]                 @ 020DCC40 000095e5
    ldr      r0, [r0, #0x1c]          @ 020DCC44 1c0090e5
    add      r0, r0, ip               @ 020DCC48 0c0080e0
    add      r0, r0, #0x1900          @ 020DCC4C 190c80e2
    ldrsh    r1, [r0, #0x10]          @ 020DCC50 f011d0e1
    strh     r1, [r0]                 @ 020DCC54 b010c0e1
    ldr      r0, [r5]                 @ 020DCC58 000095e5
    ldrsb    r1, [r6, #0x3c]          @ 020DCC5C dc13d6e1
    ldr      r0, [r0, #0x1c]          @ 020DCC60 1c0090e5
    add      r0, r0, ip               @ 020DCC64 0c0080e0
    add      r0, r0, #0x1000          @ 020DCC68 010a80e2
    strb     r1, [r0, #0x8f3]         @ 020DCC6C f318c0e5
loc_020DCC70:
    add      r0, r7, #1               @ 020DCC70 010087e2
    lsl      r0, r0, #0x10            @ 020DCC74 0008a0e1
    asr      r7, r0, #0x10            @ 020DCC78 4078a0e1
    cmp      r7, #0x28                @ 020DCC7C 280057e3
    blt      sub_020DCA74             @ 020DCC80 7bffffba
    ldr      r0, [pc, #0x10]          @ 020DCC84 10009fe5
    ldr      r0, [r0]                 @ 020DCC88 000090e5
    ldr      r0, [r0, #0x1c]          @ 020DCC8C 1c0090e5
    add      r0, r0, #0x2500          @ 020DCC90 250c80e2
    strh     r8, [r0, #0x40]          @ 020DCC94 b084c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020DCC98 f081bde8
    .word    0x0223B3A8          @ 020DCC9C

@ ======================================================================
@ sub_020DCCA0  [arm]  addr=0x020DCCA0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_020E32D8, sub_020DC900
@   - Called from 2 known site(s)
@ ======================================================================
sub_020DCCA0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020DCCA0 f0472de9
    ldr      r7, [pc, #0x3c4]         @ 020DCCA4 c4739fe5
    ldr      r0, [r7]                 @ 020DCCA8 000097e5
    cmp      r0, #0                   @ 020DCCAC 000050e3
    beq      loc_020DCCCC             @ 020DCCB0 0500000a
    ldr      r0, [r0, #0x1c]          @ 020DCCB4 1c0090e5
    mov      r1, #0                   @ 020DCCB8 0010a0e3
    add      r0, r0, #0x2100          @ 020DCCBC 210c80e2
    mov      r2, #0x140               @ 020DCCC0 052da0e3
    bl       mi_cpu_fill8             @ 020DCCC4 afacfceb
    bl       sub_020E32D8             @ 020DCCC8 821900eb
loc_020DCCCC:
    bl       sub_020DC900             @ 020DCCCC 0bffffeb
    mov      r4, #0                   @ 020DCCD0 0040a0e3

@ ======================================================================
@ sub_020DCCD4  [arm]  addr=0x020DCCD4 size=0x1D8  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: save_digimon_get, digimon_uid_valid, sub_020CF768, sub_020DCEC8, species_get_info, sub_020DCEAC, thunk_020AE1C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DCCD4:
    .arm
    mov      r0, r4                   @ 020DCCD4 0400a0e1
    bl       save_digimon_get         @ 020DCCD8 6144ffeb
    mov      r5, r0                   @ 020DCCDC 0050a0e1
    bl       digimon_uid_valid        @ 020DCCE0 6844ffeb
    cmp      r0, #0                   @ 020DCCE4 000050e3
    beq      loc_020DD040             @ 020DCCE8 d400000a
    ldr      r0, [r5, #0x24]          @ 020DCCEC 240095e5
    tst      r0, #4                   @ 020DCCF0 040010e3
    bne      loc_020DD040             @ 020DCCF4 d100001a
    ldrsb    r0, [r5, #0x3c]          @ 020DCCF8 dc03d5e1
    add      r0, r0, #1               @ 020DCCFC 010080e2
    bl       sub_020CF768             @ 020DCD00 98caffeb
    ldrh     r1, [r5, #0x44]          @ 020DCD04 b414d5e1
    ldr      r2, [r5, #0x40]          @ 020DCD08 402095e5
    add      r2, r2, r1               @ 020DCD0C 012082e0
    cmp      r2, r0                   @ 020DCD10 000052e1
    blo      sub_020DCEC8             @ 020DCD14 6b00003a
    ldrsb    r2, [r5, #0x3c]          @ 020DCD18 dc23d5e1
    ldrsb    r0, [r5, #0x3d]          @ 020DCD1C dd03d5e1
    cmp      r2, r0                   @ 020DCD20 000052e1
    bge      sub_020DCEC8             @ 020DCD24 670000aa
    ldrsh    r0, [r5, #0xc]           @ 020DCD28 fc00d5e1
    bl       species_get_info         @ 020DCD2C a93effeb
    ldr      r0, [r7]                 @ 020DCD30 000097e5
    cmp      r0, #0                   @ 020DCD34 000050e3
    beq      loc_020DCEA0             @ 020DCD38 5800000a
    ldr      r1, [r0, #0x1c]          @ 020DCD3C 1c1090e5
    mov      r0, #0                   @ 020DCD40 0000a0e3
    add      ip, r1, #0x2500          @ 020DCD44 25cc81e2
    ldrsh    r2, [ip, #0x40]          @ 020DCD48 f024dce1
    cmp      r2, #0                   @ 020DCD4C 000052e3
    ble      sub_020DCEAC             @ 020DCD50 550000da
    mov      r2, #0x34                @ 020DCD54 3420a0e3
loc_020DCD58:
    mul      r6, r0, r2               @ 020DCD58 900206e0
    add      r3, r1, r6               @ 020DCD5C 063081e0
    add      r3, r3, #0x1000          @ 020DCD60 013a83e2
    ldr      sb, [r3, #0x8e4]         @ 020DCD64 e49893e5
    ldr      sl, [r3, #0x8e0]         @ 020DCD68 e0a893e5
    cmp      sb, #0                   @ 020DCD6C 000059e3
    cmpeq    sl, #0                   @ 020DCD70 00005a03
    beq      sub_020DCEAC             @ 020DCD74 4c00000a
    ldr      r3, [r5, #4]             @ 020DCD78 043095e5
    ldr      r8, [r5]                 @ 020DCD7C 008095e5
    cmp      r3, sb                   @ 020DCD80 090053e1
    cmpeq    r8, sl                   @ 020DCD84 0a005801
    bne      loc_020DCE84             @ 020DCD88 3d00001a
    ldrh     r1, [r5, #0x44]          @ 020DCD8C b414d5e1
    mov      r0, r5                   @ 020DCD90 0500a0e1
    bl       thunk_020AE1C4           @ 020DCD94 0a45ffeb
    ldr      r0, [pc, #0x2d0]         @ 020DCD98 d0029fe5
    ldrsb    r3, [r5, #0x3c]          @ 020DCD9C dc33d5e1
    ldr      r2, [r0]                 @ 020DCDA0 002090e5
    mov      r1, #0                   @ 020DCDA4 0010a0e3
    ldr      r2, [r2, #0x1c]          @ 020DCDA8 1c2092e5
    add      r2, r2, r6               @ 020DCDAC 062082e0
    add      r2, r2, #0x1000          @ 020DCDB0 012a82e2
    strb     r3, [r2, #0x8f2]         @ 020DCDB4 f238c2e5
    ldr      r2, [r0]                 @ 020DCDB8 002090e5
    ldrsh    r3, [r5, #0x2a]          @ 020DCDBC fa32d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCDC0 1c2092e5
    add      r2, r2, r6               @ 020DCDC4 062082e0
    add      r2, r2, #0x1000          @ 020DCDC8 012a82e2
    str      r3, [r2, #0x904]         @ 020DCDCC 043982e5
    ldr      r2, [r0]                 @ 020DCDD0 002090e5
    ldrsh    r3, [r5, #0x2e]          @ 020DCDD4 fe32d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCDD8 1c2092e5
    add      r2, r2, r6               @ 020DCDDC 062082e0
    add      r2, r2, #0x1900          @ 020DCDE0 192c82e2
    strh     r3, [r2, #8]             @ 020DCDE4 b830c2e1
    ldr      r2, [r0]                 @ 020DCDE8 002090e5
    ldrsh    r3, [r5, #0x30]          @ 020DCDEC f033d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCDF0 1c2092e5
    add      r2, r2, r6               @ 020DCDF4 062082e0
    add      r2, r2, #0x1900          @ 020DCDF8 192c82e2
    strh     r3, [r2, #0xa]           @ 020DCDFC ba30c2e1
    ldr      r2, [r0]                 @ 020DCE00 002090e5
    ldrsh    r3, [r5, #0x32]          @ 020DCE04 f233d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCE08 1c2092e5
    add      r2, r2, r6               @ 020DCE0C 062082e0
    add      r2, r2, #0x1900          @ 020DCE10 192c82e2
    strh     r3, [r2, #0xc]           @ 020DCE14 bc30c2e1
    ldr      r2, [r0]                 @ 020DCE18 002090e5
    ldrsh    r3, [r5, #0x34]          @ 020DCE1C f433d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCE20 1c2092e5
    add      r2, r2, r6               @ 020DCE24 062082e0
    add      r2, r2, #0x1900          @ 020DCE28 192c82e2
    strh     r3, [r2, #0xe]           @ 020DCE2C be30c2e1
    ldr      r2, [r0]                 @ 020DCE30 002090e5
    ldrsb    r3, [r5, #0x3a]          @ 020DCE34 da33d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCE38 1c2092e5
    add      r2, r2, r6               @ 020DCE3C 062082e0
    add      r2, r2, #0x1900          @ 020DCE40 192c82e2
    strh     r3, [r2, #0x10]          @ 020DCE44 b031c2e1
    ldr      r2, [r0]                 @ 020DCE48 002090e5
    ldr      r2, [r2, #0x1c]          @ 020DCE4C 1c2092e5
    add      r2, r2, r6               @ 020DCE50 062082e0
    add      r2, r2, #0x1900          @ 020DCE54 192c82e2
    strh     r1, [r2, #0x12]          @ 020DCE58 b211c2e1
    ldrb     r1, [r5, #0x21]          @ 020DCE5C 2110d5e5
    cmp      r1, #0                   @ 020DCE60 000051e3
    beq      sub_020DCEAC             @ 020DCE64 1000000a
    ldr      r0, [r0]                 @ 020DCE68 000090e5
    mov      r1, #1                   @ 020DCE6C 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020DCE70 1c0090e5
    add      r0, r0, r6               @ 020DCE74 060080e0
    add      r0, r0, #0x1900          @ 020DCE78 190c80e2
    strh     r1, [r0, #0x12]          @ 020DCE7C b211c0e1
    b        sub_020DCEAC             @ 020DCE80 090000ea
loc_020DCE84:
    ldrsh    r3, [ip, #0x40]          @ 020DCE84 f034dce1
    add      r0, r0, #1               @ 020DCE88 010080e2
    lsl      r0, r0, #0x10            @ 020DCE8C 0008a0e1
    cmp      r3, r0, asr #16          @ 020DCE90 400853e1
    asr      r0, r0, #0x10            @ 020DCE94 4008a0e1
    bgt      loc_020DCD58             @ 020DCE98 aeffffca
    b        sub_020DCEAC             @ 020DCE9C 020000ea
loc_020DCEA0:
    ldrh     r1, [r5, #0x44]          @ 020DCEA0 b414d5e1
    mov      r0, r5                   @ 020DCEA4 0500a0e1
    bl       thunk_020AE1C4           @ 020DCEA8 c544ffeb

@ ======================================================================
@ sub_020DCEAC  [arm]  addr=0x020DCEAC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DCEAC:
    .arm
    mov      r0, #0                   @ 020DCEAC 0000a0e3
    strh     r0, [r5, #0x44]          @ 020DCEB0 b404c5e1
    ldrsh    r0, [r5, #0x2a]          @ 020DCEB4 fa02d5e1
    strh     r0, [r5, #0x28]          @ 020DCEB8 b802c5e1
    ldrsh    r0, [r5, #0x2e]          @ 020DCEBC fe02d5e1
    strh     r0, [r5, #0x2c]          @ 020DCEC0 bc02c5e1
    b        loc_020DD040             @ 020DCEC4 5d0000ea

@ ======================================================================
@ sub_020DCEC8  [arm]  addr=0x020DCEC8 size=0x170  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020DD038, thunk_020AE1C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DCEC8:
    .arm
    ldr      r0, [r7]                 @ 020DCEC8 000097e5
    cmp      r0, #0                   @ 020DCECC 000050e3
    beq      loc_020DD030             @ 020DCED0 5600000a
    ldr      r0, [r0, #0x1c]          @ 020DCED4 1c0090e5
    mov      r2, #0                   @ 020DCED8 0020a0e3
    add      lr, r0, #0x2500          @ 020DCEDC 25ec80e2
    ldrsh    r3, [lr, #0x40]          @ 020DCEE0 f034dee1
    cmp      r3, #0                   @ 020DCEE4 000053e3
    ble      sub_020DD038             @ 020DCEE8 520000da
    mov      r3, #0x34                @ 020DCEEC 3430a0e3
loc_020DCEF0:
    mul      r6, r2, r3               @ 020DCEF0 920306e0
    add      r8, r0, r6               @ 020DCEF4 068080e0
    add      ip, r8, #0x1000          @ 020DCEF8 01ca88e2
    ldr      sb, [ip, #0x8e4]         @ 020DCEFC e4989ce5
    ldr      sl, [ip, #0x8e0]         @ 020DCF00 e0a89ce5
    cmp      sb, #0                   @ 020DCF04 000059e3
    cmpeq    sl, #0                   @ 020DCF08 00005a03
    beq      sub_020DD038             @ 020DCF0C 4900000a
    ldm      r5, {r8, ip}             @ 020DCF10 001195e8
    cmp      ip, sb                   @ 020DCF14 09005ce1
    cmpeq    r8, sl                   @ 020DCF18 0a005801
    bne      loc_020DD014             @ 020DCF1C 3c00001a
    mov      r0, r5                   @ 020DCF20 0500a0e1
    bl       thunk_020AE1C4           @ 020DCF24 a644ffeb
    ldr      r0, [pc, #0x140]         @ 020DCF28 40019fe5
    ldrsb    r3, [r5, #0x3c]          @ 020DCF2C dc33d5e1
    ldr      r2, [r0]                 @ 020DCF30 002090e5
    mov      r1, #0                   @ 020DCF34 0010a0e3
    ldr      r2, [r2, #0x1c]          @ 020DCF38 1c2092e5
    add      r2, r2, r6               @ 020DCF3C 062082e0
    add      r2, r2, #0x1000          @ 020DCF40 012a82e2
    strb     r3, [r2, #0x8f2]         @ 020DCF44 f238c2e5
    ldr      r2, [r0]                 @ 020DCF48 002090e5
    ldrsh    r3, [r5, #0x2a]          @ 020DCF4C fa32d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCF50 1c2092e5
    add      r2, r2, r6               @ 020DCF54 062082e0
    add      r2, r2, #0x1000          @ 020DCF58 012a82e2
    str      r3, [r2, #0x904]         @ 020DCF5C 043982e5
    ldr      r2, [r0]                 @ 020DCF60 002090e5
    ldrsh    r3, [r5, #0x2e]          @ 020DCF64 fe32d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCF68 1c2092e5
    add      r2, r2, r6               @ 020DCF6C 062082e0
    add      r2, r2, #0x1900          @ 020DCF70 192c82e2
    strh     r3, [r2, #8]             @ 020DCF74 b830c2e1
    ldr      r2, [r0]                 @ 020DCF78 002090e5
    ldrsh    r3, [r5, #0x30]          @ 020DCF7C f033d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCF80 1c2092e5
    add      r2, r2, r6               @ 020DCF84 062082e0
    add      r2, r2, #0x1900          @ 020DCF88 192c82e2
    strh     r3, [r2, #0xa]           @ 020DCF8C ba30c2e1
    ldr      r2, [r0]                 @ 020DCF90 002090e5
    ldrsh    r3, [r5, #0x32]          @ 020DCF94 f233d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCF98 1c2092e5
    add      r2, r2, r6               @ 020DCF9C 062082e0
    add      r2, r2, #0x1900          @ 020DCFA0 192c82e2
    strh     r3, [r2, #0xc]           @ 020DCFA4 bc30c2e1
    ldr      r2, [r0]                 @ 020DCFA8 002090e5
    ldrsh    r3, [r5, #0x34]          @ 020DCFAC f433d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCFB0 1c2092e5
    add      r2, r2, r6               @ 020DCFB4 062082e0
    add      r2, r2, #0x1900          @ 020DCFB8 192c82e2
    strh     r3, [r2, #0xe]           @ 020DCFBC be30c2e1
    ldr      r2, [r0]                 @ 020DCFC0 002090e5
    ldrsb    r3, [r5, #0x3a]          @ 020DCFC4 da33d5e1
    ldr      r2, [r2, #0x1c]          @ 020DCFC8 1c2092e5
    add      r2, r2, r6               @ 020DCFCC 062082e0
    add      r2, r2, #0x1900          @ 020DCFD0 192c82e2
    strh     r3, [r2, #0x10]          @ 020DCFD4 b031c2e1
    ldr      r2, [r0]                 @ 020DCFD8 002090e5
    ldr      r2, [r2, #0x1c]          @ 020DCFDC 1c2092e5
    add      r2, r2, r6               @ 020DCFE0 062082e0
    add      r2, r2, #0x1900          @ 020DCFE4 192c82e2
    strh     r1, [r2, #0x12]          @ 020DCFE8 b211c2e1
    ldrb     r1, [r5, #0x21]          @ 020DCFEC 2110d5e5
    cmp      r1, #0                   @ 020DCFF0 000051e3
    beq      sub_020DD038             @ 020DCFF4 0f00000a
    ldr      r0, [r0]                 @ 020DCFF8 000090e5
    mov      r1, #1                   @ 020DCFFC 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020DD000 1c0090e5
    add      r0, r0, r6               @ 020DD004 060080e0
    add      r0, r0, #0x1900          @ 020DD008 190c80e2
    strh     r1, [r0, #0x12]          @ 020DD00C b211c0e1
    b        sub_020DD038             @ 020DD010 080000ea
loc_020DD014:
    ldrsh    r6, [lr, #0x40]          @ 020DD014 f064dee1
    add      r2, r2, #1               @ 020DD018 012082e2
    lsl      r2, r2, #0x10            @ 020DD01C 0228a0e1
    cmp      r6, r2, asr #16          @ 020DD020 420856e1
    asr      r2, r2, #0x10            @ 020DD024 4228a0e1
    bgt      loc_020DCEF0             @ 020DD028 b0ffffca
    b        sub_020DD038             @ 020DD02C 010000ea
loc_020DD030:
    mov      r0, r5                   @ 020DD030 0500a0e1
    bl       thunk_020AE1C4           @ 020DD034 6244ffeb

@ ======================================================================
@ sub_020DD038  [arm]  addr=0x020DD038 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DCCD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD038:
    .arm
    mov      r0, #0                   @ 020DD038 0000a0e3
    strh     r0, [r5, #0x44]          @ 020DD03C b404c5e1
loc_020DD040:
    add      r0, r4, #1               @ 020DD040 010084e2
    lsl      r0, r0, #0x10            @ 020DD044 0008a0e1
    asr      r4, r0, #0x10            @ 020DD048 4048a0e1
    cmp      r4, #0x28                @ 020DD04C 280054e3
    blt      sub_020DCCD4             @ 020DD050 1fffffba
    ldr      r0, [r7]                 @ 020DD054 000097e5
    cmp      r0, #0                   @ 020DD058 000050e3
    ldrne    r0, [r0, #0x1c]          @ 020DD05C 1c009015
    addne    r0, r0, #0x2500          @ 020DD060 250c8012
    ldrshne  r0, [r0, #0x40]          @ 020DD064 f004d011
    moveq    r0, #0                   @ 020DD068 0000a003
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020DD06C f087bde8
    .word    0x0223B3A8          @ 020DD070

@ ======================================================================
@ sub_020DD074  [arm]  addr=0x020DD074 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_020E32D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD074:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020DD074 f0412de9
    ldr      r0, [pc, #0xbc]          @ 020DD078 bc009fe5
    ldr      r0, [r0]                 @ 020DD07C 000090e5
    cmp      r0, #0                   @ 020DD080 000050e3
    beq      loc_020DD0A0             @ 020DD084 0500000a
    ldr      r0, [r0, #0x1c]          @ 020DD088 1c0090e5
    mov      r1, #0                   @ 020DD08C 0010a0e3
    add      r0, r0, #0x2380          @ 020DD090 8e0d80e2
    mov      r2, #0x140               @ 020DD094 052da0e3
    bl       mi_cpu_fill8             @ 020DD098 baabfceb
    bl       sub_020E32D8             @ 020DD09C 8d1800eb
loc_020DD0A0:
    mov      r8, #0                   @ 020DD0A0 0080a0e3
    ldr      r5, [pc, #0x90]          @ 020DD0A4 90509fe5
    mov      r7, r8                   @ 020DD0A8 0870a0e1
    mvn      r4, #0                   @ 020DD0AC 0040e0e3

@ ======================================================================
@ sub_020DD0B0  [arm]  addr=0x020DD0B0 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AED04, save_digimon_find_slot, save_digimon_get, sub_020DD0B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD0B0:
    .arm
    mov      r0, r7                   @ 020DD0B0 0700a0e1
    bl       sub_020AED04             @ 020DD0B4 1247ffeb
    movs     r6, r0                   @ 020DD0B8 0060b0e1
    beq      loc_020DD120             @ 020DD0BC 1700000a
    ldm      r6, {r0, r1}             @ 020DD0C0 030096e8
    cmp      r1, #0                   @ 020DD0C4 000051e3
    cmpeq    r0, #0                   @ 020DD0C8 00005003
    beq      loc_020DD120             @ 020DD0CC 1300000a
    bl       save_digimon_find_slot   @ 020DD0D0 4a43ffeb
    cmp      r0, r4                   @ 020DD0D4 040050e1
    beq      loc_020DD120             @ 020DD0D8 1000000a
    ldm      r6, {r0, r1}             @ 020DD0DC 030096e8
    bl       save_digimon_find_slot   @ 020DD0E0 4643ffeb
    bl       save_digimon_get         @ 020DD0E4 5e43ffeb
    ldr      ip, [r5]                 @ 020DD0E8 00c095e5
    add      r1, r8, #1               @ 020DD0EC 011088e2
    ldr      r0, [ip, #0x1c]          @ 020DD0F0 1c009ce5
    ldm      r6, {r2, r3}             @ 020DD0F4 0c0096e8
    add      r0, r0, r8, lsl #3       @ 020DD0F8 880180e0
    add      r0, r0, #0x2380          @ 020DD0FC 8e0d80e2
    stm      r0, {r2, r3}             @ 020DD100 0c0080e8
    ldr      r0, [ip, #0x1c]          @ 020DD104 1c009ce5
    ldrsh    r2, [r6, #8]             @ 020DD108 f820d6e1
    add      r0, r0, r8, lsl #1       @ 020DD10C 880080e0
    add      r0, r0, #0x2400          @ 020DD110 090b80e2
    lsl      r1, r1, #0x10            @ 020DD114 0118a0e1
    strh     r2, [r0, #0xc0]          @ 020DD118 b02cc0e1
    asr      r8, r1, #0x10            @ 020DD11C 4188a0e1
loc_020DD120:
    add      r0, r7, #1               @ 020DD120 010087e2
    lsl      r0, r0, #0x10            @ 020DD124 0008a0e1
    asr      r7, r0, #0x10            @ 020DD128 4078a0e1
    cmp      r7, #8                   @ 020DD12C 080057e3
    blt      sub_020DD0B0             @ 020DD130 deffffba
    mov      r0, r8                   @ 020DD134 0800a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020DD138 f081bde8
    .word    0x0223B3A8          @ 020DD13C

@ ======================================================================
@ sub_020DD140  [arm]  addr=0x020DD140 size=0xBC  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DD140:
    .arm
    push     {r3, lr}                 @ 020DD140 08402de9
    cmp      r0, #0                   @ 020DD144 000050e3
    mov      r3, #1                   @ 020DD148 0130a0e3
    bne      loc_020DD1A4             @ 020DD14C 1400001a
    ldr      r2, [pc, #0xa0]          @ 020DD150 a0209fe5
    mov      ip, #8                   @ 020DD154 08c0a0e3
loc_020DD158:
    ldr      r0, [r2]                 @ 020DD158 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD15C 1c0090e5
    add      r0, r0, #0x2500          @ 020DD160 250c80e2
    ldrsh    lr, [r0, #0x14]          @ 020DD164 f4e1d0e1
    sub      lr, lr, #1               @ 020DD168 01e04ee2
    strh     lr, [r0, #0x14]          @ 020DD16C b4e1c0e1
    ldr      r0, [r2]                 @ 020DD170 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD174 1c0090e5
    add      r0, r0, #0x2500          @ 020DD178 250c80e2
    ldrsh    lr, [r0, #0x14]          @ 020DD17C f4e1d0e1
    cmp      lr, #0                   @ 020DD180 00005ee3
    strhlt   ip, [r0, #0x14]          @ 020DD184 b4c1c0b1
    ldr      r0, [r2]                 @ 020DD188 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD18C 1c0090e5
    add      r0, r0, #0x2500          @ 020DD190 250c80e2
    ldrsh    r0, [r0, #0x14]          @ 020DD194 f401d0e1
    tst      r1, r3, lsl r0           @ 020DD198 130011e1
    beq      loc_020DD158             @ 020DD19C edffff0a
    pop      {r3, pc}                 @ 020DD1A0 0880bde8
loc_020DD1A4:
    ldr      r2, [pc, #0x4c]          @ 020DD1A4 4c209fe5
    mov      ip, #0                   @ 020DD1A8 00c0a0e3
loc_020DD1AC:
    ldr      r0, [r2]                 @ 020DD1AC 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD1B0 1c0090e5
    add      r0, r0, #0x2500          @ 020DD1B4 250c80e2
    ldrsh    lr, [r0, #0x14]          @ 020DD1B8 f4e1d0e1
    add      lr, lr, #1               @ 020DD1BC 01e08ee2
    strh     lr, [r0, #0x14]          @ 020DD1C0 b4e1c0e1
    ldr      r0, [r2]                 @ 020DD1C4 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD1C8 1c0090e5
    add      r0, r0, #0x2500          @ 020DD1CC 250c80e2
    ldrsh    lr, [r0, #0x14]          @ 020DD1D0 f4e1d0e1
    cmp      lr, #8                   @ 020DD1D4 08005ee3
    strhgt   ip, [r0, #0x14]          @ 020DD1D8 b4c1c0c1
    ldr      r0, [r2]                 @ 020DD1DC 000092e5
    ldr      r0, [r0, #0x1c]          @ 020DD1E0 1c0090e5
    add      r0, r0, #0x2500          @ 020DD1E4 250c80e2
    ldrsh    r0, [r0, #0x14]          @ 020DD1E8 f401d0e1
    tst      r1, r3, lsl r0           @ 020DD1EC 130011e1
    beq      loc_020DD1AC             @ 020DD1F0 edffff0a
    pop      {r3, pc}                 @ 020DD1F4 0880bde8
    .word    0x0223B3A8          @ 020DD1F8

@ ======================================================================
@ sub_020DD1FC  [arm]  addr=0x020DD1FC size=0x1C8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD1FC:
    .arm
    push     {r3, r4, r5, lr}         @ 020DD1FC 38402de9
    ldr      r4, [pc, #0x1b8]         @ 020DD200 b8419fe5
    cmp      r0, #8                   @ 020DD204 080050e3
    mov      r5, #8                   @ 020DD208 0850a0e3
    addls    pc, pc, r0, lsl #2       @ 020DD20C 00f18f90
    pop      {r3, r4, r5, pc}         @ 020DD210 3880bde8
    .word    0xE8BD8038          @ 020DD214
    .word    0xEA000006          @ 020DD218
    .word    0xEA000015          @ 020DD21C
    .word    0xEA000024          @ 020DD220
    .word    0xEA000033          @ 020DD224
    .word    0xEA000042          @ 020DD228
    .word    0xE8BD8038          @ 020DD22C
    .word    0xE8BD8038          @ 020DD230
    .word    0xEA00004F          @ 020DD234
    .word    0xE5941000          @ 020DD238
    .word    0xE3A00001          @ 020DD23C
    .word    0xE591101C          @ 020DD240
    .word    0xE2811022          @ 020DD244
    .word    0xE2811C25          @ 020DD248
    .word    0xEBFFB90E          @ 020DD24C
    .word    0xE3A00002          @ 020DD250
    .word    0xEB001754          @ 020DD254
    .word    0xE1A00005          @ 020DD258
    .word    0xEBFED833          @ 020DD25C
    .word    0xE5940000          @ 020DD260
    .word    0xE590001C          @ 020DD264
    .word    0xE2800022          @ 020DD268
    .word    0xE2800C25          @ 020DD26C
    .word    0xEB0033DA          @ 020DD270
    .word    0xE8BD8038          @ 020DD274
    .word    0xE5941000          @ 020DD278
    .word    0xE3A00002          @ 020DD27C
    .word    0xE591101C          @ 020DD280
    .word    0xE2811022          @ 020DD284
    .word    0xE2811C25          @ 020DD288
    .word    0xEBFFB8FE          @ 020DD28C
    .word    0xE3A00004          @ 020DD290
    .word    0xEB001744          @ 020DD294
    .word    0xE1A00005          @ 020DD298
    .word    0xEBFED823          @ 020DD29C
    .word    0xE5940000          @ 020DD2A0
    .word    0xE590001C          @ 020DD2A4
    .word    0xE2800022          @ 020DD2A8
    .word    0xE2800C25          @ 020DD2AC
    .word    0xEB0033CA          @ 020DD2B0
    .word    0xE8BD8038          @ 020DD2B4
    .word    0xE5941000          @ 020DD2B8
    .word    0xE3A00003          @ 020DD2BC
    .word    0xE591101C          @ 020DD2C0
    .word    0xE2811022          @ 020DD2C4
    .word    0xE2811C25          @ 020DD2C8
    .word    0xEBFFB8EE          @ 020DD2CC
    .word    0xE1A00005          @ 020DD2D0
    .word    0xEB001734          @ 020DD2D4
    .word    0xE1A00005          @ 020DD2D8
    .word    0xEBFED813          @ 020DD2DC
    .word    0xE5940000          @ 020DD2E0
    .word    0xE590001C          @ 020DD2E4
    .word    0xE2800022          @ 020DD2E8
    .word    0xE2800C25          @ 020DD2EC
    .word    0xEB0033BA          @ 020DD2F0
    .word    0xE8BD8038          @ 020DD2F4
    .word    0xE5941000          @ 020DD2F8
    .word    0xE3A00004          @ 020DD2FC
    .word    0xE591101C          @ 020DD300
    .word    0xE2811022          @ 020DD304
    .word    0xE2811C25          @ 020DD308
    .word    0xEBFFB8DE          @ 020DD30C
    .word    0xE3A00010          @ 020DD310
    .word    0xEB001724          @ 020DD314
    .word    0xE1A00005          @ 020DD318
    .word    0xEBFED803          @ 020DD31C
    .word    0xE5940000          @ 020DD320
    .word    0xE590001C          @ 020DD324
    .word    0xE2800022          @ 020DD328
    .word    0xE2800C25          @ 020DD32C
    .word    0xEB0033AA          @ 020DD330
    .word    0xE8BD8038          @ 020DD334
    .word    0xE5941000          @ 020DD338
    .word    0xE3A00005          @ 020DD33C
    .word    0xE591101C          @ 020DD340
    .word    0xE2811022          @ 020DD344
    .word    0xE2811C25          @ 020DD348
    .word    0xEBFFB8CE          @ 020DD34C
    .word    0xE3A00020          @ 020DD350
    .word    0xEB001714          @ 020DD354
    .word    0xE1A00005          @ 020DD358
    .word    0xEBFED7F3          @ 020DD35C
    .word    0xE5940000          @ 020DD360
    .word    0xE590001C          @ 020DD364
    .word    0xE2800022          @ 020DD368
    .word    0xE2800C25          @ 020DD36C
    .word    0xEB00339A          @ 020DD370
    .word    0xE8BD8038          @ 020DD374
    .word    0xE5941000          @ 020DD378
    .word    0xE1A00005          @ 020DD37C
    .word    0xE591101C          @ 020DD380
    .word    0xE2811022          @ 020DD384
    .word    0xE2811C25          @ 020DD388
    .word    0xEBFFB8BE          @ 020DD38C
    .word    0xE5940000          @ 020DD390
    .word    0xE590001C          @ 020DD394
    .word    0xE2800022          @ 020DD398
    .word    0xE2800C25          @ 020DD39C
    .word    0xEB00338E          @ 020DD3A0
    .word    0xEBFF451C          @ 020DD3A4
    .word    0xE1A00980          @ 020DD3A8
    .word    0xE1A00840          @ 020DD3AC
    .word    0xEBFED7DE          @ 020DD3B0
    .word    0xE3A0001E          @ 020DD3B4
    .word    0xEB0016FB          @ 020DD3B8
    .word    0xE8BD8038          @ 020DD3BC
    .word    0x0223B3A8          @ 020DD3C0

@ ======================================================================
@ sub_020DD3C4  [arm]  addr=0x020DD3C4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020DD3C4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DD3C4 f04f2de9
    sub      sp, sp, #0x14            @ 020DD3C8 14d04de2
    ldr      r4, [pc, #0x198]         @ 020DD3CC 98419fe5
    ldr      r0, [r4]                 @ 020DD3D0 000094e5
    cmp      r0, #0                   @ 020DD3D4 000050e3
    beq      loc_020DD43C             @ 020DD3D8 1700000a
    mov      r1, #0                   @ 020DD3DC 0010a0e3
    mov      r2, r1                   @ 020DD3E0 0120a0e1
    mvn      r0, #0                   @ 020DD3E4 0000e0e3

@ ======================================================================
@ sub_020DD3E8  [arm]  addr=0x020DD3E8 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DD3E8, sub_020DD55C, sub_020DD544, save_digimon_find_slot, sub_021100A8, save_digimon_get
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD3E8:
    .arm
    ldr      r6, [r4]                 @ 020DD3E8 006094e5
    add      r3, r1, #1               @ 020DD3EC 013081e2
    ldr      r5, [r6, #0x1c]          @ 020DD3F0 1c5096e5
    lsl      r3, r3, #0x10            @ 020DD3F4 0338a0e1
    add      r5, r5, r1, lsl #4       @ 020DD3F8 015285e0
    str      r2, [r5, #0x80]          @ 020DD3FC 802085e5
    str      r2, [r5, #0x84]          @ 020DD400 842085e5
    ldr      r5, [r6, #0x1c]          @ 020DD404 1c5096e5
    add      r5, r5, r1, lsl #4       @ 020DD408 015285e0
    strh     r0, [r5, #0x88]          @ 020DD40C b808c5e1
    ldr      r5, [r4]                 @ 020DD410 005094e5
    ldr      r5, [r5, #0x1c]          @ 020DD414 1c5095e5
    add      r5, r5, r1, lsl #4       @ 020DD418 015285e0
    strh     r0, [r5, #0x8a]          @ 020DD41C ba08c5e1
    ldr      r5, [r4]                 @ 020DD420 005094e5
    ldr      r5, [r5, #0x1c]          @ 020DD424 1c5095e5
    add      r5, r5, r1, lsl #4       @ 020DD428 015285e0
    asr      r1, r3, #0x10            @ 020DD42C 4318a0e1
    strh     r0, [r5, #0x8c]          @ 020DD430 bc08c5e1
    cmp      r1, #0x28                @ 020DD434 280051e3
    blt      sub_020DD3E8             @ 020DD438 eaffffba
loc_020DD43C:
    bl       #0x22484b8               @ 020DD43C 1dac05eb
    mov      sb, r0                   @ 020DD440 0090a0e1
    ldr      r0, [sb]                 @ 020DD444 000099e5
    mov      r8, #0                   @ 020DD448 0080a0e3
    mov      sl, r8                   @ 020DD44C 08a0a0e1
    cmp      r0, #0                   @ 020DD450 000050e3
    ble      sub_020DD55C             @ 020DD454 400000da
    ldr      r5, [pc, #0x10c]         @ 020DD458 0c519fe5
    add      r7, sp, #0x10            @ 020DD45C 10708de2
    add      r6, sp, #0xe             @ 020DD460 0e608de2
    add      fp, sp, #0xc             @ 020DD464 0cb08de2
    mvn      r4, #0                   @ 020DD468 0040e0e3
loc_020DD46C:
    add      r2, sb, sl, lsl #4       @ 020DD46C 0a2289e0
    ldr      r1, [r2, #0xc]           @ 020DD470 0c1092e5
    ldr      r0, [r2, #8]             @ 020DD474 080092e5
    cmp      r1, #0                   @ 020DD478 000051e3
    cmpeq    r0, #0                   @ 020DD47C 00005003
    beq      sub_020DD544             @ 020DD480 2f00000a
    ldrsh    r2, [r2, #0x10]          @ 020DD484 f021d2e1
    cmp      r2, #0                   @ 020DD488 000052e3
    blt      sub_020DD544             @ 020DD48C 2c0000ba
    bl       save_digimon_find_slot   @ 020DD490 5a42ffeb
    cmp      r0, r4                   @ 020DD494 040050e1
    beq      sub_020DD544             @ 020DD498 2900000a
    str      r7, [sp]                 @ 020DD49C 00708de5
    stmib    sp, {r6, fp}             @ 020DD4A0 40088de9
    add      r1, sb, sl, lsl #4       @ 020DD4A4 0a1289e0
    ldr      r0, [r1, #4]             @ 020DD4A8 040091e5
    ldrsh    r3, [r1, #0x10]          @ 020DD4AC f031d1e1
    lsl      r2, r0, #0x10            @ 020DD4B0 0028a0e1
    ldr      r0, [r1, #8]             @ 020DD4B4 080091e5
    ldr      r1, [r1, #0xc]           @ 020DD4B8 0c1091e5
    asr      r2, r2, #0x10            @ 020DD4BC 4228a0e1
    bl       sub_021100A8             @ 020DD4C0 f8ca00eb
    add      r1, sb, sl, lsl #4       @ 020DD4C4 0a1289e0
    ldr      r0, [r1, #8]             @ 020DD4C8 080091e5
    ldr      r1, [r1, #0xc]           @ 020DD4CC 0c1091e5
    bl       save_digimon_find_slot   @ 020DD4D0 4a42ffeb
    bl       save_digimon_get         @ 020DD4D4 6242ffeb
    ldr      r0, [r5]                 @ 020DD4D8 000095e5
    cmp      r0, #0                   @ 020DD4DC 000050e3
    beq      loc_020DD538             @ 020DD4E0 1400000a
    ldr      r1, [r0, #0x1c]          @ 020DD4E4 1c1090e5
    add      r2, sb, sl, lsl #4       @ 020DD4E8 0a2289e0
    add      r1, r1, r8, lsl #4       @ 020DD4EC 081281e0
    add      r2, r2, #8               @ 020DD4F0 082082e2
    add      r1, r1, #0x80            @ 020DD4F4 801081e2
    ldm      r2, {r2, r3}             @ 020DD4F8 0c0092e8
    stm      r1, {r2, r3}             @ 020DD4FC 0c0081e8
    ldr      r0, [r0, #0x1c]          @ 020DD500 1c0090e5
    ldrsh    r1, [sp, #0xc]           @ 020DD504 fc10dde1
    add      r0, r0, r8, lsl #4       @ 020DD508 080280e0
    strh     r1, [r0, #0x88]          @ 020DD50C b818c0e1
    ldr      r0, [r5]                 @ 020DD510 000095e5
    ldrsh    r1, [sp, #0x10]          @ 020DD514 f011dde1
    ldr      r0, [r0, #0x1c]          @ 020DD518 1c0090e5
    add      r0, r0, r8, lsl #4       @ 020DD51C 080280e0
    strh     r1, [r0, #0x8a]          @ 020DD520 ba18c0e1
    ldr      r0, [r5]                 @ 020DD524 000095e5
    ldrsh    r1, [sp, #0xe]           @ 020DD528 fe10dde1
    ldr      r0, [r0, #0x1c]          @ 020DD52C 1c0090e5
    add      r0, r0, r8, lsl #4       @ 020DD530 080280e0
    strh     r1, [r0, #0x8c]          @ 020DD534 bc18c0e1
loc_020DD538:
    add      r0, r8, #1               @ 020DD538 010088e2
    lsl      r0, r0, #0x10            @ 020DD53C 0008a0e1
    asr      r8, r0, #0x10            @ 020DD540 4088a0e1

@ ======================================================================
@ sub_020DD544  [arm]  addr=0x020DD544 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD544:
    .arm
    add      r0, sl, #1               @ 020DD544 01008ae2
    lsl      r0, r0, #0x10            @ 020DD548 0008a0e1
    ldr      r1, [sb]                 @ 020DD54C 001099e5
    asr      sl, r0, #0x10            @ 020DD550 40a8a0e1
    cmp      r1, r0, asr #16          @ 020DD554 400851e1
    bgt      loc_020DD46C             @ 020DD558 c3ffffca

@ ======================================================================
@ sub_020DD55C  [arm]  addr=0x020DD55C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD55C:
    .arm
    mov      r0, sb                   @ 020DD55C 0900a0e1
    bl       #0x22485b0               @ 020DD560 12ac05eb
    add      sp, sp, #0x14            @ 020DD564 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD568 f08fbde8
    .word    0x0223B3A8          @ 020DD56C

@ ======================================================================
@ sub_020DD570  [arm]  addr=0x020DD570 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020DD570:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020DD570 f0432de9
    sub      sp, sp, #0xc             @ 020DD574 0cd04de2
    ldr      r2, [pc, #0x120]         @ 020DD578 20219fe5
    ldr      r0, [r2]                 @ 020DD57C 000092e5
    cmp      r0, #0                   @ 020DD580 000050e3
    beq      loc_020DD5D4             @ 020DD584 1200000a
    mov      r0, #0                   @ 020DD588 0000a0e3
    mov      r6, r0                   @ 020DD58C 0060a0e1
    mvn      r4, #0                   @ 020DD590 0040e0e3

@ ======================================================================
@ sub_020DD594  [arm]  addr=0x020DD594 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DD594
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD594:
    .arm
    ldr      r5, [r2]                 @ 020DD594 005092e5
    add      r1, r0, #1               @ 020DD598 011080e2
    ldr      r3, [r5, #0x1c]          @ 020DD59C 1c3095e5
    lsl      r1, r1, #0x10            @ 020DD5A0 0118a0e1
    str      r6, [r3, r0, lsl #4]!    @ 020DD5A4 0062a3e7
    str      r6, [r3, #4]             @ 020DD5A8 046083e5
    ldr      r3, [r5, #0x1c]          @ 020DD5AC 1c3095e5
    add      r3, r3, r0, lsl #4       @ 020DD5B0 003283e0
    str      r4, [r3, #8]             @ 020DD5B4 084083e5
    ldr      r3, [r2]                 @ 020DD5B8 003092e5
    ldr      r3, [r3, #0x1c]          @ 020DD5BC 1c3093e5
    add      r3, r3, r0, lsl #4       @ 020DD5C0 003283e0
    asr      r0, r1, #0x10            @ 020DD5C4 4108a0e1
    str      r4, [r3, #0xc]           @ 020DD5C8 0c4083e5
    cmp      r0, #8                   @ 020DD5CC 080050e3
    blt      sub_020DD594             @ 020DD5D0 efffffba
loc_020DD5D4:
    mov      r8, #0                   @ 020DD5D4 0080a0e3
    ldr      r4, [pc, #0xc0]          @ 020DD5D8 c0409fe5
    mov      sb, r8                   @ 020DD5DC 0890a0e1
    add      r6, sp, #8               @ 020DD5E0 08608de2
    add      r5, sp, #4               @ 020DD5E4 04508de2

@ ======================================================================
@ sub_020DD5E8  [arm]  addr=0x020DD5E8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, digimon_uid_valid, sub_020AE508, sub_02110254, sub_020DD684, sub_02110318
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD5E8:
    .arm
    mov      r0, sb                   @ 020DD5E8 0900a0e1
    bl       save_digimon_get         @ 020DD5EC 1c42ffeb
    mov      r7, r0                   @ 020DD5F0 0070a0e1
    bl       digimon_uid_valid        @ 020DD5F4 2342ffeb
    cmp      r0, #0                   @ 020DD5F8 000050e3
    beq      sub_020DD684             @ 020DD5FC 2000000a
    ldm      r7, {r0, r1}             @ 020DD600 030097e8
    bl       sub_020AE508             @ 020DD604 bf43ffeb
    cmp      r0, #0                   @ 020DD608 000050e3
    beq      sub_020DD684             @ 020DD60C 1c00000a
    ldm      r7, {r0, r1}             @ 020DD610 030097e8
    bl       sub_02110254             @ 020DD614 0ecb00eb
    cmp      r0, #0                   @ 020DD618 000050e3
    blt      sub_020DD684             @ 020DD61C 180000ba
    lsl      r2, r0, #0x18            @ 020DD620 002ca0e1
    str      r6, [sp]                 @ 020DD624 00608de5
    mov      r3, r5                   @ 020DD628 0530a0e1
    asr      r2, r2, #0x18            @ 020DD62C 422ca0e1
    ldm      r7, {r0, r1}             @ 020DD630 030097e8
    bl       sub_02110318             @ 020DD634 37cb00eb
    ldr      r1, [r4]                 @ 020DD638 001094e5
    cmp      r1, #0                   @ 020DD63C 000051e3
    beq      loc_020DD678             @ 020DD640 0c00000a
    ldr      r0, [r1, #0x1c]          @ 020DD644 1c0091e5
    ldm      r7, {r2, r3}             @ 020DD648 0c0097e8
    add      r0, r0, r8, lsl #4       @ 020DD64C 080280e0
    stm      r0, {r2, r3}             @ 020DD650 0c0080e8
    ldr      r0, [r1, #0x1c]          @ 020DD654 1c0091e5
    ldrsh    r1, [sp, #4]             @ 020DD658 f410dde1
    add      r0, r0, r8, lsl #4       @ 020DD65C 080280e0
    str      r1, [r0, #8]             @ 020DD660 081080e5
    ldr      r0, [r4]                 @ 020DD664 000094e5
    ldr      r1, [sp, #8]             @ 020DD668 08109de5
    ldr      r0, [r0, #0x1c]          @ 020DD66C 1c0090e5
    add      r0, r0, r8, lsl #4       @ 020DD670 080280e0
    str      r1, [r0, #0xc]           @ 020DD674 0c1080e5
loc_020DD678:
    add      r0, r8, #1               @ 020DD678 010088e2
    lsl      r0, r0, #0x10            @ 020DD67C 0008a0e1
    asr      r8, r0, #0x10            @ 020DD680 4088a0e1

@ ======================================================================
@ sub_020DD684  [arm]  addr=0x020DD684 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DD5E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD684:
    .arm
    add      r0, sb, #1               @ 020DD684 010089e2
    lsl      r0, r0, #0x10            @ 020DD688 0008a0e1
    asr      sb, r0, #0x10            @ 020DD68C 4098a0e1
    cmp      sb, #0x28                @ 020DD690 280059e3
    blt      sub_020DD5E8             @ 020DD694 d3ffffba
    add      sp, sp, #0xc             @ 020DD698 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020DD69C f083bde8
    .word    0x0223B3A8          @ 020DD6A0

@ ======================================================================
@ sub_020DD6A4  [arm]  addr=0x020DD6A4 size=0x10C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020DCA54, sub_02112AA4, sub_020DD3C4, sub_020DD570, sub_020DCCA0, sub_020AED04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD6A4:
    .arm
    push     {r4, lr}                 @ 020DD6A4 10402de9
    bl       sub_020DCA54             @ 020DD6A8 e9fcffeb
    bl       sub_02112AA4             @ 020DD6AC fcd400eb
    bl       sub_020DD3C4             @ 020DD6B0 43ffffeb
    bl       sub_020DD570             @ 020DD6B4 adffffeb
    ldr      r4, [pc, #0xec]          @ 020DD6B8 ec409fe5
    mov      r1, #0                   @ 020DD6BC 0010a0e3
    ldr      r0, [r4]                 @ 020DD6C0 000094e5
    ldr      r0, [r0, #0x1c]          @ 020DD6C4 1c0090e5
    add      r0, r0, #0x2500          @ 020DD6C8 250c80e2
    strh     r1, [r0, #0x18]          @ 020DD6CC b811c0e1
    bl       sub_020DCCA0             @ 020DD6D0 72fdffeb
    cmp      r0, #0                   @ 020DD6D4 000050e3
    ldrne    r0, [r4]                 @ 020DD6D8 00009415
    movne    r1, #1                   @ 020DD6DC 0110a013
    ldrne    r0, [r0, #0x1c]          @ 020DD6E0 1c009015
    mov      r4, #0                   @ 020DD6E4 0040a0e3
    addne    r0, r0, #0x2500          @ 020DD6E8 250c8012
    strhne   r1, [r0, #0x18]          @ 020DD6EC b811c011
    mov      r0, r4                   @ 020DD6F0 0400a0e1
    bl       sub_020AED04             @ 020DD6F4 8245ffeb
    ldr      r2, [pc, #0xac]          @ 020DD6F8 ac209fe5
    ldr      r1, [r2]                 @ 020DD6FC 001092e5
    ldr      r1, [r1, #0x1c]          @ 020DD700 1c1091e5
    add      r1, r1, #0x2500          @ 020DD704 251c81e2
    strh     r4, [r1, #0x1e]          @ 020DD708 be41c1e1
    ldr      r1, [r0, #4]             @ 020DD70C 041090e5
    ldr      r0, [r0]                 @ 020DD710 000090e5
    cmp      r1, #0                   @ 020DD714 000051e3
    cmpeq    r0, #0                   @ 020DD718 00005003
    ldrne    r0, [r2]                 @ 020DD71C 00009215
    movne    r1, #1                   @ 020DD720 0110a013
    ldrne    r0, [r0, #0x1c]          @ 020DD724 1c009015
    mov      r2, #0                   @ 020DD728 0020a0e3
    addne    r0, r0, #0x2500          @ 020DD72C 250c8012
    strhne   r1, [r0, #0x1e]          @ 020DD730 be11c011
    ldr      r1, [pc, #0x70]          @ 020DD734 70109fe5
    ldr      r0, [r1]                 @ 020DD738 000091e5
    ldr      r0, [r0, #0x1c]          @ 020DD73C 1c0090e5
    add      r0, r0, #0x2500          @ 020DD740 250c80e2
    strh     r2, [r0, #0x1c]          @ 020DD744 bc21c0e1
    ldr      r0, [r1]                 @ 020DD748 000091e5
    ldr      r1, [r0, #0x1c]          @ 020DD74C 1c1090e5
    ldr      r0, [r1, #0x84]          @ 020DD750 840091e5
    ldr      r2, [r1, #0x80]          @ 020DD754 802091e5
    cmp      r0, #0                   @ 020DD758 000050e3
    cmpeq    r2, #0                   @ 020DD75C 00005203
    addne    r0, r1, #0x2500          @ 020DD760 250c8112
    movne    r1, #1                   @ 020DD764 0110a013
    strhne   r1, [r0, #0x1c]          @ 020DD768 bc11c011
    ldr      r1, [pc, #0x38]          @ 020DD76C 38109fe5
    mov      r2, #0                   @ 020DD770 0020a0e3
    ldr      r0, [r1]                 @ 020DD774 000091e5
    ldr      r0, [r0, #0x1c]          @ 020DD778 1c0090e5
    add      r0, r0, #0x2500          @ 020DD77C 250c80e2
    strh     r2, [r0, #0x1a]          @ 020DD780 ba21c0e1
    ldr      r0, [r1]                 @ 020DD784 000091e5
    ldr      r1, [r0, #0x1c]          @ 020DD788 1c1090e5
    ldr      r0, [r1, #4]             @ 020DD78C 040091e5
    ldr      r2, [r1]                 @ 020DD790 002091e5
    cmp      r0, #0                   @ 020DD794 000050e3
    cmpeq    r2, #0                   @ 020DD798 00005203
    addne    r0, r1, #0x2500          @ 020DD79C 250c8112
    movne    r1, #1                   @ 020DD7A0 0110a013
    strhne   r1, [r0, #0x1a]          @ 020DD7A4 ba11c011
    pop      {r4, pc}                 @ 020DD7A8 1080bde8
    .word    0x0223B3A8          @ 020DD7AC

@ ======================================================================
@ sub_020DD7B0  [arm]  addr=0x020DD7B0 size=0x8D8  category=unknown
@   - Contains a loop
@   - Calls: sub_020797EC, sub_020DFD58, sub_020DF324, sub_020DF4B8, sub_0208F134, thunk_020DF970, sub_020930F4, sub_020DF2E8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DD7B0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020DD7B0 f84f2de9
    sub      sp, sp, #0xc0            @ 020DD7B4 c0d04de2
    ldr      sb, [pc, #0xd58]         @ 020DD7B8 589d9fe5
    ldr      r4, [pc, #0xd58]         @ 020DD7BC 584d9fe5 | ptr 0x02143D10
    add      r3, sp, #0xa0            @ 020DD7C0 a0308de2
    mov      r2, #8                   @ 020DD7C4 0820a0e3
loc_020DD7C8:
    ldrh     r0, [r4, #2]             @ 020DD7C8 b200d4e1
    ldrh     r1, [r4], #4             @ 020DD7CC b410d4e0
    subs     r2, r2, #1               @ 020DD7D0 012052e2
    strh     r0, [r3, #2]             @ 020DD7D4 b200c3e1
    strh     r1, [r3], #4             @ 020DD7D8 b410c3e0
    bne      loc_020DD7C8             @ 020DD7DC f9ffff1a
    ldr      r0, [sb]                 @ 020DD7E0 000099e5
    mov      r4, #0                   @ 020DD7E4 0040a0e3
    ldr      r2, [r0, #0x1c]          @ 020DD7E8 1c2090e5
    ldr      r8, [pc, #0xd2c]         @ 020DD7EC 2c8d9fe5
    add      r1, r2, #0x2500          @ 020DD7F0 251c82e2
    ldrsh    r0, [r1, #0x10]          @ 020DD7F4 f001d1e1
    mov      r7, r4                   @ 020DD7F8 0470a0e1
    mov      r5, r4                   @ 020DD7FC 0450a0e1
    mov      r6, r4                   @ 020DD800 0460a0e1
    cmp      r0, r8                   @ 020DD804 080050e1
    bgt      loc_020DD8E0             @ 020DD808 340000ca
    bge      loc_020DE5DC             @ 020DD80C 720300aa
    cmp      r0, #0xca                @ 020DD810 ca0050e3
    bgt      loc_020DD888             @ 020DD814 1b0000ca
    cmp      r0, #0xca                @ 020DD818 ca0050e3
    ldr      r8, [pc, #0xcf4]         @ 020DD81C f48c9fe5
    mov      sl, #1                   @ 020DD820 01a0a0e3
    movge    sb, r4                   @ 020DD824 0490a0a1
    bge      loc_020DDCF4             @ 020DD828 310100aa
    cmp      r0, #0x64                @ 020DD82C 640050e3
    mov      r6, #4                   @ 020DD830 0460a0e3
    mov      r5, #2                   @ 020DD834 0250a0e3
    bgt      loc_020DD864             @ 020DD838 090000ca
    cmp      r0, #0x64                @ 020DD83C 640050e3
    bge      loc_020DD9CC             @ 020DD840 610000aa
    sub      r1, r0, #0x32            @ 020DD844 321040e2
    cmp      r1, #3                   @ 020DD848 030051e3
    addls    pc, pc, r1, lsl #2       @ 020DD84C 01f18f90
    b        loc_020DEF80             @ 020DD850 ca0500ea
    .word    0xEA00006C          @ 020DD854
    .word    0xEA000077          @ 020DD858
    .word    0xEA0000BB          @ 020DD85C
    .word    0xEA0000C9          @ 020DD860
loc_020DD864:
    cmp      r0, #0xc8                @ 020DD864 c80050e3
    bgt      loc_020DD878             @ 020DD868 020000ca
    beq      loc_020DDBAC             @ 020DD86C ce00000a
    add      sp, sp, #0xc0            @ 020DD870 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD874 f88fbde8
loc_020DD878:
    cmp      r0, #0xc9                @ 020DD878 c90050e3
    beq      loc_020DDCC0             @ 020DD87C 0f01000a
    add      sp, sp, #0xc0            @ 020DD880 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD884 f88fbde8
loc_020DD888:
    cmp      r0, #0x12c               @ 020DD888 4b0f50e3
    mov      r7, #2                   @ 020DD88C 0270a0e3
    mov      fp, #1                   @ 020DD890 01b0a0e3
    bgt      loc_020DD8B4             @ 020DD894 060000ca
    cmp      r0, #0x12c               @ 020DD898 4b0f50e3
    mov      r5, #5                   @ 020DD89C 0550a0e3
    bge      loc_020DDFD0             @ 020DD8A0 ca0100aa
    cmp      r0, #0xcb                @ 020DD8A4 cb0050e3
    beq      loc_020DDF78             @ 020DD8A8 b201000a
    add      sp, sp, #0xc0            @ 020DD8AC c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD8B0 f88fbde8
loc_020DD8B4:
    sub      r1, r8, #2               @ 020DD8B4 021048e2
    cmp      r0, r1                   @ 020DD8B8 010050e1
    bgt      loc_020DD8CC             @ 020DD8BC 020000ca
    beq      loc_020DE254             @ 020DD8C0 6302000a
    add      sp, sp, #0xc0            @ 020DD8C4 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD8C8 f88fbde8
loc_020DD8CC:
    sub      r1, r8, #1               @ 020DD8CC 011048e2
    cmp      r0, r1                   @ 020DD8D0 010050e1
    beq      loc_020DE2B4             @ 020DD8D4 7602000a
    add      sp, sp, #0xc0            @ 020DD8D8 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD8DC f88fbde8
loc_020DD8E0:
    cmp      r0, #0x1f4               @ 020DD8E0 7d0f50e3
    ldr      sl, [pc, #0xc2c]         @ 020DD8E4 2cac9fe5
    mov      fp, #1                   @ 020DD8E8 01b0a0e3
    bgt      loc_020DD97C             @ 020DD8EC 220000ca
    cmp      r0, #0x1f4               @ 020DD8F0 7d0f50e3
    mov      sl, #3                   @ 020DD8F4 03a0a0e3
    ldr      r7, [pc, #0xc18]         @ 020DD8F8 187c9fe5
    movge    r5, #4                   @ 020DD8FC 0450a0a3
    movge    r6, #2                   @ 020DD900 0260a0a3
    bge      loc_020DEB08             @ 020DD904 7f0400aa
    add      r1, r8, #0x62            @ 020DD908 621088e2
    cmp      r0, r1                   @ 020DD90C 010050e1
    mov      sl, #2                   @ 020DD910 02a0a0e3
    bgt      loc_020DD934             @ 020DD914 060000ca
    cmp      r0, r1                   @ 020DD918 010050e1
    mov      r5, #5                   @ 020DD91C 0550a0e3
    bge      loc_020DE7FC             @ 020DD920 b50300aa
    cmp      r0, #0x190               @ 020DD924 190e50e3
    beq      loc_020DE644             @ 020DD928 4503000a
    add      sp, sp, #0xc0            @ 020DD92C c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD930 f88fbde8
loc_020DD934:
    add      r1, r8, #0x63            @ 020DD934 631088e2
    cmp      r0, r1                   @ 020DD938 010050e1
    bgt      loc_020DD94C             @ 020DD93C 020000ca
    beq      loc_020DE838             @ 020DD940 bc03000a
    add      sp, sp, #0xc0            @ 020DD944 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD948 f88fbde8
loc_020DD94C:
    cmp      r0, #0x194               @ 020DD94C 650f50e3
    addgt    sp, sp, #0xc0            @ 020DD950 c0d08dc2
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD954 f88fbdc8
    add      r1, r8, #0x64            @ 020DD958 641088e2
    cmp      r0, r1                   @ 020DD95C 010050e1
    addlt    sp, sp, #0xc0            @ 020DD960 c0d08db2
    poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD964 f88fbdb8
    beq      loc_020DEA38             @ 020DD968 3204000a
    cmp      r0, #0x194               @ 020DD96C 650f50e3
    beq      loc_020DEA98             @ 020DD970 4804000a
    add      sp, sp, #0xc0            @ 020DD974 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD978 f88fbde8
loc_020DD97C:
    add      r1, r8, #0xc7            @ 020DD97C c71088e2
    cmp      r0, r1                   @ 020DD980 010050e1
    bgt      loc_020DD9A4             @ 020DD984 060000ca
    movge    r8, r4                   @ 020DD988 0480a0a1
    bge      loc_020DEC80             @ 020DD98C bb0400aa
    add      r1, r8, #0xc6            @ 020DD990 c61088e2
    cmp      r0, r1                   @ 020DD994 010050e1
    beq      loc_020DEC4C             @ 020DD998 ab04000a
    add      sp, sp, #0xc0            @ 020DD99C c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD9A0 f88fbde8
loc_020DD9A4:
    add      r1, r8, #0xc8            @ 020DD9A4 c81088e2
    cmp      r0, r1                   @ 020DD9A8 010050e1
    bgt      loc_020DD9BC             @ 020DD9AC 020000ca
    beq      loc_020DEED8             @ 020DD9B0 4805000a
    add      sp, sp, #0xc0            @ 020DD9B4 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD9B8 f88fbde8
loc_020DD9BC:
    cmp      r0, #0x1f8               @ 020DD9BC 7e0f50e3
    beq      loc_020DEF30             @ 020DD9C0 5a05000a
    add      sp, sp, #0xc0            @ 020DD9C4 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DD9C8 f88fbde8
loc_020DD9CC:
    mov      r1, r4                   @ 020DD9CC 0410a0e1
    mov      r2, r4                   @ 020DD9D0 0420a0e1
    mov      r0, #3                   @ 020DD9D4 0300a0e3
    mov      r3, #0x14                @ 020DD9D8 1430a0e3
    bl       sub_020797EC             @ 020DD9DC 826ffeeb
    ldr      r0, [sb]                 @ 020DD9E0 000099e5
    mov      r1, #0x12c               @ 020DD9E4 4b1fa0e3
    ldr      r0, [r0, #0x1c]          @ 020DD9E8 1c0090e5
    add      sp, sp, #0xc0            @ 020DD9EC c0d08de2
    add      r0, r0, #0x2500          @ 020DD9F0 250c80e2
    strh     r1, [r0, #0x10]          @ 020DD9F4 b011c0e1
    ldr      r0, [sb]                 @ 020DD9F8 000099e5
    ldr      r0, [r0, #0x1c]          @ 020DD9FC 1c0090e5
    add      r0, r0, #0x2500          @ 020DDA00 250c80e2
    strh     sl, [r0, #0x16]          @ 020DDA04 b6a1c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDA08 f88fbde8
    .word    0xE1A00004          @ 020DDA0C
    .word    0xE1A0100A          @ 020DDA10
    .word    0xE1A02005          @ 020DDA14
    .word    0xEB000665          @ 020DDA18
    .word    0xE5990000          @ 020DDA1C
    .word    0xE28DD0C0          @ 020DDA20
    .word    0xE590001C          @ 020DDA24
    .word    0xE2800C25          @ 020DDA28
    .word    0xE1D011F0          @ 020DDA2C
    .word    0xE2811001          @ 020DDA30
    .word    0xE1C011B0          @ 020DDA34
    .word    0xE8BD8FF8          @ 020DDA38
    .word    0xEBFEF449          @ 020DDA3C
    .word    0xE3500000          @ 020DDA40
    .word    0x028DD0C0          @ 020DDA44
    .word    0x08BD8FF8          @ 020DDA48
    .word    0xEB000682          @ 020DDA4C
    .word    0xE3500000          @ 020DDA50
    .word    0x1A00000C          @ 020DDA54
    .word    0xE1A02004          @ 020DDA58
    .word    0xE3A00003          @ 020DDA5C
    .word    0xE1A0100A          @ 020DDA60
    .word    0xE3A03014          @ 020DDA64
    .word    0xEBFE6F5F          @ 020DDA68
    .word    0xE5990000          @ 020DDA6C
    .word    0xE28DD0C0          @ 020DDA70
    .word    0xE590001C          @ 020DDA74
    .word    0xE2800C25          @ 020DDA78
    .word    0xE1D011F0          @ 020DDA7C
    .word    0xE2811001          @ 020DDA80
    .word    0xE1C011B0          @ 020DDA84
    .word    0xE8BD8FF8          @ 020DDA88
    .word    0xEB000672          @ 020DDA8C
    .word    0xE3500001          @ 020DDA90
    .word    0x128DD0C0          @ 020DDA94
    .word    0x18BD8FF8          @ 020DDA98
    .word    0xE5991000          @ 020DDA9C
    .word    0xE1A00004          @ 020DDAA0
    .word    0xE591101C          @ 020DDAA4
    .word    0xE3A020CA          @ 020DDAA8
    .word    0xE2811C25          @ 020DDAAC
    .word    0xE1C121B0          @ 020DDAB0
    .word    0xEBFED57B          @ 020DDAB4
    .word    0xE1A00004          @ 020DDAB8
    .word    0xE1A0100A          @ 020DDABC
    .word    0xE1A02004          @ 020DDAC0
    .word    0xEB000607          @ 020DDAC4
    .word    0xE1A0000A          @ 020DDAC8
    .word    0xE1A0100A          @ 020DDACC
    .word    0xE1A02006          @ 020DDAD0
    .word    0xEB000603          @ 020DDAD4
    .word    0xEBFED585          @ 020DDAD8
    .word    0xE3500000          @ 020DDADC
    .word    0x028DD0C0          @ 020DDAE0
    .word    0x08BD8FF8          @ 020DDAE4
    .word    0xE5990000          @ 020DDAE8
    .word    0xE590001C          @ 020DDAEC
    .word    0xE2800C25          @ 020DDAF0
    .word    0xE1D002F0          @ 020DDAF4
    .word    0xE3500000          @ 020DDAF8
    .word    0x0A000009          @ 020DDAFC
    .word    0xE1A01004          @ 020DDB00
    .word    0xE1A02004          @ 020DDB04
    .word    0xE1A00005          @ 020DDB08
    .word    0xEB0005F5          @ 020DDB0C
    .word    0xE1A0100A          @ 020DDB10
    .word    0xE1A02004          @ 020DDB14
    .word    0xE3A00003          @ 020DDB18
    .word    0xEB0005F1          @ 020DDB1C
    .word    0xE28DD0C0          @ 020DDB20
    .word    0xE8BD8FF8          @ 020DDB24
    .word    0xE1A0100A          @ 020DDB28
    .word    0xE1A02004          @ 020DDB2C
    .word    0xE1A00005          @ 020DDB30
    .word    0xEB0005EB          @ 020DDB34
    .word    0xE1A01004          @ 020DDB38
    .word    0xE1A02004          @ 020DDB3C
    .word    0xE3A00003          @ 020DDB40
    .word    0xEB0005E7          @ 020DDB44
    .word    0xE28DD0C0          @ 020DDB48
    .word    0xE8BD8FF8          @ 020DDB4C
    .word    0xE1A00004          @ 020DDB50
    .word    0xEBFE6F71          @ 020DDB54
    .word    0xE3500000          @ 020DDB58
    .word    0x028DD0C0          @ 020DDB5C
    .word    0x08BD8FF8          @ 020DDB60
    .word    0xEBFEC5E3          @ 020DDB64
    .word    0xEBFED4F3          @ 020DDB68
    .word    0xE5990000          @ 020DDB6C
    .word    0xE28DD0C0          @ 020DDB70
    .word    0xE590001C          @ 020DDB74
    .word    0xE2800C25          @ 020DDB78
    .word    0xE1D011F0          @ 020DDB7C
    .word    0xE2811001          @ 020DDB80
    .word    0xE1C011B0          @ 020DDB84
    .word    0xE8BD8FF8          @ 020DDB88
    .word    0xEBFED554          @ 020DDB8C
    .word    0xE3500000          @ 020DDB90
    .word    0x05990000          @ 020DDB94
    .word    0xE28DD0C0          @ 020DDB98
    .word    0x0590001C          @ 020DDB9C
    .word    0x02800C25          @ 020DDBA0
    .word    0x01C041B0          @ 020DDBA4
    .word    0xE8BD8FF8          @ 020DDBA8
loc_020DDBAC:
    add      r0, r2, #0x2500          @ 020DDBAC 250c82e2
    strh     r7, [r0, #0x20]          @ 020DDBB0 b072c0e1
    ldr      r0, [r8]                 @ 020DDBB4 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDBB8 1c0090e5
    add      r0, r0, #0x2500          @ 020DDBBC 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DDBC0 f002d0e1
    bl       sub_020DFD58             @ 020DDBC4 630800eb
    mov      r0, r5                   @ 020DDBC8 0500a0e1
    bl       sub_020DF324             @ 020DDBCC d40500eb
    bl       sub_020DF4B8             @ 020DDBD0 380600eb
    ldr      r0, [pc, #0x948]         @ 020DDBD4 48099fe5
    mov      r1, r7                   @ 020DDBD8 0710a0e1
    bl       sub_0208F134             @ 020DDBDC 54c5feeb
    ldr      r0, [r8]                 @ 020DDBE0 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDBE4 1c0090e5
    ldr      r0, [r0, #8]             @ 020DDBE8 080090e5
    lsl      r0, r0, #0x10            @ 020DDBEC 0008a0e1
    asr      r0, r0, #0x10            @ 020DDBF0 4008a0e1
    bl       thunk_020DF970           @ 020DDBF4 5d0700eb
    bl       sub_020930F4             @ 020DDBF8 3dd5feeb
    cmp      r0, #0                   @ 020DDBFC 000050e3
    mov      r0, r7                   @ 020DDC00 0700a0e1
    mov      r1, sl                   @ 020DDC04 0a10a0e1
    mov      r2, r7                   @ 020DDC08 0720a0e1
    bne      loc_020DDC30             @ 020DDC0C 0700001a
    bl       sub_020DF2E8             @ 020DDC10 b40500eb
    mov      r0, sl                   @ 020DDC14 0a00a0e1
    mov      r1, sl                   @ 020DDC18 0a10a0e1
    mov      r2, r6                   @ 020DDC1C 0620a0e1
    bl       sub_020DF2E8             @ 020DDC20 b00500eb
    mov      r0, r5                   @ 020DDC24 0500a0e1
    mov      r1, r7                   @ 020DDC28 0710a0e1
    b        loc_020DDC4C             @ 020DDC2C 060000ea
loc_020DDC30:
    bl       sub_020DF2E8             @ 020DDC30 ac0500eb
    mov      r0, sl                   @ 020DDC34 0a00a0e1
    mov      r1, sl                   @ 020DDC38 0a10a0e1
    mov      r2, r6                   @ 020DDC3C 0620a0e1
    bl       sub_020DF2E8             @ 020DDC40 a80500eb
    mov      r0, r5                   @ 020DDC44 0500a0e1
    mov      r1, sl                   @ 020DDC48 0a10a0e1
loc_020DDC4C:
    mov      r2, r7                   @ 020DDC4C 0720a0e1
    bl       sub_020DF2E8             @ 020DDC50 a40500eb
    mov      r1, r7                   @ 020DDC54 0710a0e1
    mov      r2, r7                   @ 020DDC58 0720a0e1
    mov      r0, #3                   @ 020DDC5C 0300a0e3
    bl       sub_020DF2E8             @ 020DDC60 a00500eb
    mov      r0, r6                   @ 020DDC64 0600a0e1
    mov      r1, r7                   @ 020DDC68 0710a0e1
    mov      r2, r7                   @ 020DDC6C 0720a0e1
    bl       sub_020DF2E8             @ 020DDC70 9c0500eb
    mov      r0, #5                   @ 020DDC74 0500a0e3
    mov      r1, r7                   @ 020DDC78 0710a0e1
    mov      r2, r7                   @ 020DDC7C 0720a0e1
    bl       sub_020DF2E8             @ 020DDC80 980500eb
    mov      r1, #0                   @ 020DDC84 0010a0e3
    mov      r2, r1                   @ 020DDC88 0120a0e1
    mov      r0, #3                   @ 020DDC8C 0300a0e3
    mov      r3, #0xa                 @ 020DDC90 0a30a0e3
    bl       sub_020797EC             @ 020DDC94 d46efeeb
    ldr      r1, [r8]                 @ 020DDC98 001098e5
    mov      r0, #1                   @ 020DDC9C 0100a0e3
    ldr      r1, [r1, #0x1c]          @ 020DDCA0 1c1091e5
    add      r1, r1, #0x2500          @ 020DDCA4 251c81e2
    ldrsh    r2, [r1, #0x10]          @ 020DDCA8 f021d1e1
    add      r2, r2, #1               @ 020DDCAC 012082e2
    strh     r2, [r1, #0x10]          @ 020DDCB0 b021c1e1
    bl       thunk_020930A8           @ 020DDCB4 fbd4feeb
    add      sp, sp, #0xc0            @ 020DDCB8 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDCBC f88fbde8
loc_020DDCC0:
    mov      r0, #0                   @ 020DDCC0 0000a0e3
    bl       sub_02079920             @ 020DDCC4 156ffeeb
    cmp      r0, #0                   @ 020DDCC8 000050e3
    addeq    sp, sp, #0xc0            @ 020DDCCC c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDCD0 f88fbd08
    ldr      r0, [r8]                 @ 020DDCD4 000098e5
    add      sp, sp, #0xc0            @ 020DDCD8 c0d08de2
    ldr      r0, [r0, #0x1c]          @ 020DDCDC 1c0090e5
    add      r0, r0, #0x2500          @ 020DDCE0 250c80e2
    ldrsh    r1, [r0, #0x10]          @ 020DDCE4 f011d0e1
    add      r1, r1, #1               @ 020DDCE8 011081e2
    strh     r1, [r0, #0x10]          @ 020DDCEC b011c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDCF0 f88fbde8
loc_020DDCF4:
    mov      r0, r4                   @ 020DDCF4 0400a0e1
    bl       thunk_020930A8           @ 020DDCF8 ead4feeb
    add      r0, sp, #0xa0            @ 020DDCFC a0008de2
    mov      r1, sl                   @ 020DDD00 0a10a0e1
    bl       sub_020CA4BC             @ 020DDD04 ecb1ffeb
    cmp      r0, #0                   @ 020DDD08 000050e3
    bne      loc_020DDD28             @ 020DDD0C 0500001a
    add      r0, r4, #1               @ 020DDD10 010084e2
    lsl      r1, r0, #0x10            @ 020DDD14 0018a0e1
    mov      r0, #2                   @ 020DDD18 0200a0e3
    mov      r6, sl                   @ 020DDD1C 0a60a0e1
    asr      r4, r1, #0x10            @ 020DDD20 4148a0e1
    b        loc_020DDD70             @ 020DDD24 110000ea
loc_020DDD28:
    cmp      r0, #1                   @ 020DDD28 010050e3
    bne      loc_020DDD48             @ 020DDD2C 0500001a
    add      r0, r4, #1               @ 020DDD30 010084e2
    lsl      r1, r0, #0x10            @ 020DDD34 0018a0e1
    mov      r0, sl                   @ 020DDD38 0a00a0e1
    mov      r6, sl                   @ 020DDD3C 0a60a0e1
    asr      r5, r1, #0x10            @ 020DDD40 4158a0e1
    b        loc_020DDD70             @ 020DDD44 090000ea
loc_020DDD48:
    cmp      r0, #2                   @ 020DDD48 020050e3
    bne      loc_020DDD74             @ 020DDD4C 0800001a
    bl       sub_020930F4             @ 020DDD50 e7d4feeb
    cmp      r0, #0                   @ 020DDD54 000050e3
    beq      loc_020DDD74             @ 020DDD58 0500000a
    mov      r0, r4                   @ 020DDD5C 0400a0e1
    mov      r6, sl                   @ 020DDD60 0a60a0e1
    mov      r7, sl                   @ 020DDD64 0a70a0e1
    bl       sub_0208C2DC             @ 020DDD68 5bb9feeb
    mov      r0, r4                   @ 020DDD6C 0400a0e1
loc_020DDD70:
    bl       sub_0208C1D4             @ 020DDD70 17b9feeb
loc_020DDD74:
    cmp      r6, #0                   @ 020DDD74 000056e3
    bne      loc_020DDDC0             @ 020DDD78 1000001a
    bl       thunk_0207A3C0           @ 020DDD7C 8f71feeb
    tst      r0, #1                   @ 020DDD80 010010e3
    addne    r0, r5, #1               @ 020DDD84 01008512
    lslne    r0, r0, #0x10            @ 020DDD88 0008a011
    asrne    r5, r0, #0x10            @ 020DDD8C 4058a011
    bne      loc_020DDDC0             @ 020DDD90 0a00001a
    bl       thunk_0207A3C0           @ 020DDD94 8971feeb
    tst      r0, #2                   @ 020DDD98 020010e3
    addne    r0, r4, #1               @ 020DDD9C 01008412
    lslne    r0, r0, #0x10            @ 020DDDA0 0008a011
    asrne    r4, r0, #0x10            @ 020DDDA4 4048a011
    bne      loc_020DDDC0             @ 020DDDA8 0400001a
    bl       thunk_0207A3C0           @ 020DDDAC 8371feeb
    tst      r0, #0x400               @ 020DDDB0 010b10e3
    addne    r0, r7, #1               @ 020DDDB4 01008712
    lslne    r0, r0, #0x10            @ 020DDDB8 0008a011
    asrne    r7, r0, #0x10            @ 020DDDBC 4078a011
loc_020DDDC0:
    bl       sub_02093710             @ 020DDDC0 52d6feeb
    ldr      r1, [r8]                 @ 020DDDC4 001098e5
    mov      r6, r0                   @ 020DDDC8 0060a0e1
    ldr      r1, [r1, #0x1c]          @ 020DDDCC 1c1091e5
    add      r0, r1, #0x2500          @ 020DDDD0 250c81e2
    ldrsh    r0, [r0, #0x12]          @ 020DDDD4 f201d0e1
    cmp      r0, r6                   @ 020DDDD8 060050e1
    beq      loc_020DDE04             @ 020DDDDC 0800000a
    add      r0, r1, r6, lsl #4       @ 020DDDE0 060281e0
    ldr      r0, [r0, #8]             @ 020DDDE4 080090e5
    lsl      r0, r0, #0x10            @ 020DDDE8 0008a0e1
    asr      r0, r0, #0x10            @ 020DDDEC 4008a0e1
    bl       thunk_020DF970           @ 020DDDF0 de0600eb
    ldr      r0, [r8]                 @ 020DDDF4 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDDF8 1c0090e5
    add      r0, r0, #0x2500          @ 020DDDFC 250c80e2
    strh     r6, [r0, #0x12]          @ 020DDE00 b261c0e1
loc_020DDE04:
    bl       sub_020931C0             @ 020DDE04 edd4feeb
    cmp      r5, #0                   @ 020DDE08 000055e3
    beq      loc_020DDE7C             @ 020DDE0C 1a00000a
    ldr      r0, [r8]                 @ 020DDE10 000098e5
    mov      r2, #0x32                @ 020DDE14 3220a0e3
    ldr      r1, [r0, #0x1c]          @ 020DDE18 1c1090e5
    mov      r0, sl                   @ 020DDE1C 0a00a0e1
    add      r1, r1, #0x2500          @ 020DDE20 251c81e2
    strh     r2, [r1, #0x10]          @ 020DDE24 b021c1e1
    bl       thunk_020930A8           @ 020DDE28 9ed4feeb
    mov      r0, sl                   @ 020DDE2C 0a00a0e1
    bl       sub_0208C1D4             @ 020DDE30 e7b8feeb
    mov      r0, sb                   @ 020DDE34 0900a0e1
    mov      r1, sb                   @ 020DDE38 0910a0e1
    mov      r2, sb                   @ 020DDE3C 0920a0e1
    bl       sub_020DF2E8             @ 020DDE40 280500eb
    mov      r0, sl                   @ 020DDE44 0a00a0e1
    mov      r1, sb                   @ 020DDE48 0910a0e1
    mov      r2, sb                   @ 020DDE4C 0920a0e1
    bl       sub_020DF2E8             @ 020DDE50 240500eb
    mov      r1, sb                   @ 020DDE54 0910a0e1
    mov      r0, #2                   @ 020DDE58 0200a0e3
    mov      r2, sb                   @ 020DDE5C 0920a0e1
    bl       sub_020DF2E8             @ 020DDE60 200500eb
    mov      r0, #3                   @ 020DDE64 0300a0e3
    mov      r1, sb                   @ 020DDE68 0910a0e1
    mov      r2, sb                   @ 020DDE6C 0920a0e1
    bl       sub_020DF2E8             @ 020DDE70 1c0500eb
    add      sp, sp, #0xc0            @ 020DDE74 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDE78 f88fbde8
loc_020DDE7C:
    cmp      r4, #0                   @ 020DDE7C 000054e3
    beq      loc_020DDEC4             @ 020DDE80 0f00000a
    mov      r1, sl                   @ 020DDE84 0a10a0e1
    mov      r0, #3                   @ 020DDE88 0300a0e3
    mov      r2, #0                   @ 020DDE8C 0020a0e3
    mov      r3, #0xa                 @ 020DDE90 0a30a0e3
    bl       sub_020797EC             @ 020DDE94 546efeeb
    ldr      r1, [r8]                 @ 020DDE98 001098e5
    mov      r0, sl                   @ 020DDE9C 0a00a0e1
    ldr      r1, [r1, #0x1c]          @ 020DDEA0 1c1091e5
    mov      r2, #0xcb                @ 020DDEA4 cb20a0e3
    add      r1, r1, #0x2500          @ 020DDEA8 251c81e2
    strh     r2, [r1, #0x10]          @ 020DDEAC b021c1e1
    bl       thunk_020930A8           @ 020DDEB0 7cd4feeb
    mov      r0, #2                   @ 020DDEB4 0200a0e3
    bl       sub_0208C1D4             @ 020DDEB8 c5b8feeb
    add      sp, sp, #0xc0            @ 020DDEBC c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDEC0 f88fbde8
loc_020DDEC4:
    cmp      r7, #0                   @ 020DDEC4 000057e3
    addeq    sp, sp, #0xc0            @ 020DDEC8 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDECC f88fbd08
    ldr      r0, [r8]                 @ 020DDED0 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDED4 1c0090e5
    add      r0, r0, #0x2500          @ 020DDED8 250c80e2
    ldrsh    r1, [r0, #0x20]          @ 020DDEDC f012d0e1
    eor      r1, r1, #1               @ 020DDEE0 011021e2
    strh     r1, [r0, #0x20]          @ 020DDEE4 b012c0e1
    ldr      r0, [r8]                 @ 020DDEE8 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDEEC 1c0090e5
    add      r0, r0, #0x2500          @ 020DDEF0 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DDEF4 f002d0e1
    bl       sub_020DFD58             @ 020DDEF8 960700eb
    mvn      r0, #0                   @ 020DDEFC 0000e0e3
    bl       sub_02092F8C             @ 020DDF00 21d4feeb
    bl       sub_020930F4             @ 020DDF04 7ad4feeb
    cmp      r0, #0                   @ 020DDF08 000050e3
    addeq    sp, sp, #0xc0            @ 020DDF0C c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDF10 f88fbd08
    ldr      r0, [r8]                 @ 020DDF14 000098e5
    ldr      r0, [r0, #0x1c]          @ 020DDF18 1c0090e5
    add      r0, r0, #0x2500          @ 020DDF1C 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DDF20 f002d0e1
    cmp      r0, #0                   @ 020DDF24 000050e3
    mov      r0, #2                   @ 020DDF28 0200a0e3
    beq      loc_020DDF54             @ 020DDF2C 0800000a
    mov      r1, sb                   @ 020DDF30 0910a0e1
    mov      r2, sb                   @ 020DDF34 0920a0e1
    bl       sub_020DF2E8             @ 020DDF38 ea0400eb
    mov      r2, sb                   @ 020DDF3C 0920a0e1
    mov      r0, #3                   @ 020DDF40 0300a0e3
    mov      r1, #1                   @ 020DDF44 0110a0e3
    bl       sub_020DF2E8             @ 020DDF48 e60400eb
    add      sp, sp, #0xc0            @ 020DDF4C c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDF50 f88fbde8
loc_020DDF54:
    mov      r2, sb                   @ 020DDF54 0920a0e1
    mov      r1, #1                   @ 020DDF58 0110a0e3
    bl       sub_020DF2E8             @ 020DDF5C e10400eb
    mov      r1, sb                   @ 020DDF60 0910a0e1
    mov      r2, sb                   @ 020DDF64 0920a0e1
    mov      r0, #3                   @ 020DDF68 0300a0e3
    bl       sub_020DF2E8             @ 020DDF6C dd0400eb
    add      sp, sp, #0xc0            @ 020DDF70 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDF74 f88fbde8
loc_020DDF78:
    mov      r0, r4                   @ 020DDF78 0400a0e1
    bl       sub_02079920             @ 020DDF7C 676efeeb
    cmp      r0, #0                   @ 020DDF80 000050e3
    addeq    sp, sp, #0xc0            @ 020DDF84 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDF88 f88fbd08
    ldr      r1, [sb]                 @ 020DDF8C 001099e5
    mov      r0, r4                   @ 020DDF90 0400a0e1
    ldr      r3, [r1, #0x1c]          @ 020DDF94 1c3091e5
    mov      r1, r4                   @ 020DDF98 0410a0e1
    mov      r2, r4                   @ 020DDF9C 0420a0e1
    add      r3, r3, #0x2500          @ 020DDFA0 253c83e2
    mov      r5, #0x1f4               @ 020DDFA4 7d5fa0e3
    strh     r5, [r3, #0x10]          @ 020DDFA8 b051c3e1
    bl       sub_020DF2E8             @ 020DDFAC cd0400eb
    mov      r1, r4                   @ 020DDFB0 0410a0e1
    mov      r2, r4                   @ 020DDFB4 0420a0e1
    mov      r0, fp                   @ 020DDFB8 0b00a0e1
    bl       sub_020DF2E8             @ 020DDFBC c90400eb
    bl       thunk_02092F3C           @ 020DDFC0 ddd3feeb
    bl       sub_0208F2F8             @ 020DDFC4 cbc4feeb
    add      sp, sp, #0xc0            @ 020DDFC8 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DDFCC f88fbde8
loc_020DDFD0:
    mov      r0, r4                   @ 020DDFD0 0400a0e1
    bl       sub_020DF324             @ 020DDFD4 d20400eb
    ldr      r2, [pc, #0x548]         @ 020DDFD8 48259fe5
    rsb      r6, r5, #0x208           @ 020DDFDC 826f65e2
    mov      r8, #0x20                @ 020DDFE0 2080a0e3
    add      r1, sp, #0x7c            @ 020DDFE4 7c108de2
    mov      r0, r6                   @ 020DDFE8 0600a0e1
    str      r4, [sp, #0x7c]          @ 020DDFEC 7c408de5
    str      r7, [sp, #0x80]          @ 020DDFF0 80708de5
    str      fp, [sp, #0x84]          @ 020DDFF4 84b08de5
    strh     r5, [sp, #0x88]          @ 020DDFF8 b858cde1
    strh     r4, [sp, #0x8a]          @ 020DDFFC ba48cde1
    strh     r8, [sp, #0x8c]          @ 020DE000 bc88cde1
    strh     r4, [sp, #0x92]          @ 020DE004 b249cde1
    strh     r4, [sp, #0x8e]          @ 020DE008 be48cde1
    strh     r4, [sp, #0x90]          @ 020DE00C b049cde1
    strh     r4, [sp, #0x94]          @ 020DE010 b449cde1
    strb     r7, [sp, #0x9c]          @ 020DE014 9c70cde5
    str      r2, [sp, #0x98]          @ 020DE018 98208de5
    bl       sub_020E2CCC             @ 020DE01C 2a1300eb
    ldr      r0, [sb]                 @ 020DE020 000099e5
    mov      r5, #8                   @ 020DE024 0850a0e3
    ldr      r0, [r0, #0x1c]          @ 020DE028 1c0090e5
    add      r0, r0, #0x2500          @ 020DE02C 250c80e2
    strh     r5, [r0, #0x14]          @ 020DE030 b451c0e1
    ldr      r0, [sb]                 @ 020DE034 000099e5
    ldr      r0, [r0, #0x1c]          @ 020DE038 1c0090e5
    add      r0, r0, #0x2100          @ 020DE03C 210c80e2
    bl       sub_020E3178             @ 020DE040 4c1400eb
    mov      r0, r4                   @ 020DE044 0400a0e1
    bl       sub_020E2F48             @ 020DE048 be1300eb
    mov      r1, #0xd                 @ 020DE04C 0d10a0e3
    strh     r1, [sp, #0x6c]          @ 020DE050 bc16cde1
    add      r1, r1, #0x3c0           @ 020DE054 0f1d81e2
    strh     r1, [sp, #0x72]          @ 020DE058 b217cde1
    mov      r1, #0xe                 @ 020DE05C 0e10a0e3
    str      r4, [sp, #0x64]          @ 020DE060 64408de5
    str      r7, [sp, #0x68]          @ 020DE064 68708de5
    strh     r7, [sp, #0x70]          @ 020DE068 b077cde1
    strh     r4, [sp, #0x74]          @ 020DE06C b447cde1
    strh     r1, [sp, #0x6e]          @ 020DE070 be16cde1
    ldr      r1, [sb]                 @ 020DE074 001099e5
    mov      r0, r5                   @ 020DE078 0500a0e1
    ldr      r1, [r1, #0x1c]          @ 020DE07C 1c1091e5
    add      r1, r1, #0x22            @ 020DE080 221081e2
    add      r1, r1, #0x2500          @ 020DE084 251c81e2

@ ======================================================================
@ sub_020DE088  [thumb]  addr=0x020DE088 size=0x32C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079920, sub_020E2E70, sub_020E3354, sub_020DF2E8, sub_020CA4BC, sub_0208C1D4, thunk_0207A3C0, sub_020930F4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE088:
    .thumb
    push     {r0, r1, r2, r3, r4, r5, r6, lr} @ 020DE088 7fb5
    .hword   0xEBFF              @ 020DE08A
    .word    0xE5991000          @ 020DE08C
    .word    0xE1A00006          @ 020DE090
    .word    0xE591201C          @ 020DE094
    .word    0xE28D1064          @ 020DE098
    .word    0xE2822022          @ 020DE09C
    .word    0xE2822C25          @ 020DE0A0
    .word    0xE58D2078          @ 020DE0A4
    .word    0xEB003015          @ 020DE0A8
    .word    0xEBFED410          @ 020DE0AC
    .word    0xE3500000          @ 020DE0B0
    .word    0xE3A0300C          @ 020DE0B4
    .word    0xE3A02004          @ 020DE0B8
    .word    0x0A000031          @ 020DE0BC
    .word    0xE28D1050          @ 020DE0C0
    .word    0xE1A00006          @ 020DE0C4
    .word    0xE58DB050          @ 020DE0C8
    .word    0xE58D7054          @ 020DE0CC
    .word    0xE1CD35B8          @ 020DE0D0
    .word    0xE1CD35BA          @ 020DE0D4
    .word    0xE1CD45BC          @ 020DE0D8
    .word    0xE1CD25BE          @ 020DE0DC
    .word    0xE1CD86B0          @ 020DE0E0
    .word    0xEBFF4E5D          @ 020DE0E4
    .word    0xEB001367          @ 020DE0E8
    .word    0xE5992000          @ 020DE0EC
    .word    0xE1A06000          @ 020DE0F0
    .word    0xE592201C          @ 020DE0F4
    .word    0xE1A07001          @ 020DE0F8
    .word    0xE2820A02          @ 020DE0FC
    .word    0xE590153C          @ 020DE100
    .word    0xE5900538          @ 020DE104
    .word    0xE1510007          @ 020DE108
    .word    0x01500006          @ 020DE10C
    .word    0x0A00002D          @ 020DE110
    .word    0xE1570004          @ 020DE114
    .word    0x01560004          @ 020DE118
    .word    0x0A00002A          @ 020DE11C
    .word    0xE59F53F0          @ 020DE120
    .word    0xE3A01034          @ 020DE124
    .word    0xE1600184          @ 020DE128
    .word    0xE0823000          @ 020DE12C
    .word    0xE2833A01          @ 020DE130
    .word    0xE59388E4          @ 020DE134
    .word    0xE593A8E0          @ 020DE138
    .word    0xE1570008          @ 020DE13C
    .word    0x0156000A          @ 020DE140
    .word    0x1A000004          @ 020DE144
    .word    0xE2821E8E          @ 020DE148
    .word    0xE2811A01          @ 020DE14C
    .word    0xE0810000          @ 020DE150
    .word    0xEBFF4E66          @ 020DE154
    .word    0xEA000004          @ 020DE158
    .word    0xE2840001          @ 020DE15C
    .word    0xE1A00800          @ 020DE160
    .word    0xE1A04840          @ 020DE164
    .word    0xE3540028          @ 020DE168
    .word    0xBAFFFFED          @ 020DE16C
    .word    0xE5950000          @ 020DE170
    .word    0xE590001C          @ 020DE174
    .word    0xE2800A02          @ 020DE178
    .word    0xE5806538          @ 020DE17C
    .word    0xE580753C          @ 020DE180
    .word    0xEA000010          @ 020DE184
    .word    0xE28D103C          @ 020DE188
    .word    0xE1A00006          @ 020DE18C
    .word    0xE58DB03C          @ 020DE190
    .word    0xE58D7040          @ 020DE194
    .word    0xE1CD34B4          @ 020DE198
    .word    0xE1CD34B6          @ 020DE19C
    .word    0xE1CD44B8          @ 020DE1A0
    .word    0xE1CD24BA          @ 020DE1A4
    .word    0xE1CD84BC          @ 020DE1A8
    .word    0xEBFF4E2B          @ 020DE1AC
    .word    0xE1A00004          @ 020DE1B0
    .word    0xEBFF4E4E          @ 020DE1B4
    .word    0xE5990000          @ 020DE1B8
    .word    0xE590001C          @ 020DE1BC
    .word    0xE2800A02          @ 020DE1C0
    .word    0xE5804538          @ 020DE1C4
    .word    0xE580453C          @ 020DE1C8
    .word    0xE3A05000          @ 020DE1CC
    .word    0xE1A00005          @ 020DE1D0
    .word    0xE1A0100B          @ 020DE1D4
    .word    0xE3A02002          @ 020DE1D8
    .word    0xEB000441          @ 020DE1DC
    .word    0xE1A0000B          @ 020DE1E0
    .word    0xE1A01005          @ 020DE1E4
    .word    0xE1A02005          @ 020DE1E8
    .word    0xEB00043D          @ 020DE1EC
    .word    0xE59F4320          @ 020DE1F0
    .word    0xE5940000          @ 020DE1F4
    .word    0xE590001C          @ 020DE1F8
    .word    0xE2800C25          @ 020DE1FC
    .word    0xE1D011F6          @ 020DE200
    .word    0xE3510000          @ 020DE204
    .word    0x11C051B6          @ 020DE208
    .word    0x1A000004          @ 020DE20C
    .word    0xE1A01005          @ 020DE210
    .word    0xE1A02005          @ 020DE214
    .word    0xE3A00003          @ 020DE218
    .word    0xE3A0300A          @ 020DE21C
    .word    0xEBFE6D71          @ 020DE220
    .word    0xE1A0000B          @ 020DE224
    .word    0xEBFED39E          @ 020DE228
    .word    0xE1A0000B          @ 020DE22C
    .word    0xEB002FE3          @ 020DE230
    .word    0xE5940000          @ 020DE234
    .word    0xE28DD0C0          @ 020DE238
    .word    0xE590001C          @ 020DE23C
    .word    0xE2800C25          @ 020DE240
    .word    0xE1D011F0          @ 020DE244
    .word    0xE2811001          @ 020DE248
    .word    0xE1C011B0          @ 020DE24C
    .word    0xE8BD8FF8          @ 020DE250
    .arm
loc_020DE254:
    mov      r0, r4                   @ 020DE254 0400a0e1
    bl       sub_02079920             @ 020DE258 b06dfeeb
    cmp      r0, #0                   @ 020DE25C 000050e3
    addeq    sp, sp, #0xc0            @ 020DE260 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE264 f88fbd08
    ldr      r1, [sb]                 @ 020DE268 001099e5
    mov      r0, r4                   @ 020DE26C 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020DE270 1c1091e5
    add      r1, r1, #0x2500          @ 020DE274 251c81e2
    ldrsh    r2, [r1, #0x10]          @ 020DE278 f021d1e1
    add      r2, r2, #1               @ 020DE27C 012082e2
    strh     r2, [r1, #0x10]          @ 020DE280 b021c1e1
    ldr      r1, [sb]                 @ 020DE284 001099e5
    ldr      r1, [r1, #0x1c]          @ 020DE288 1c1091e5
    add      r1, r1, #0x2500          @ 020DE28C 251c81e2
    strh     r4, [r1, #0x12]          @ 020DE290 b241c1e1
    ldr      r1, [sb]                 @ 020DE294 001099e5
    ldr      r1, [r1, #0x1c]          @ 020DE298 1c1091e5
    add      r1, r1, #0x2000          @ 020DE29C 021a81e2
    str      r4, [r1, #0x538]         @ 020DE2A0 384581e5
    str      r4, [r1, #0x53c]         @ 020DE2A4 3c4581e5
    bl       sub_020E2E70             @ 020DE2A8 f01200eb
    add      sp, sp, #0xc0            @ 020DE2AC c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE2B0 f88fbde8
loc_020DE2B4:
    bl       sub_020E3354             @ 020DE2B4 261400eb
    cmp      r0, #0                   @ 020DE2B8 000050e3
    mov      r0, r4                   @ 020DE2BC 0400a0e1
    bne      loc_020DE2E4             @ 020DE2C0 0700001a
    mov      r1, fp                   @ 020DE2C4 0b10a0e1
    mov      r2, r7                   @ 020DE2C8 0720a0e1
    bl       sub_020DF2E8             @ 020DE2CC 050400eb
    mov      r0, fp                   @ 020DE2D0 0b00a0e1
    mov      r1, r4                   @ 020DE2D4 0410a0e1
    mov      r2, r4                   @ 020DE2D8 0420a0e1
    bl       sub_020DF2E8             @ 020DE2DC 010400eb
    b        loc_020DE300             @ 020DE2E0 060000ea
loc_020DE2E4:
    mov      r1, r4                   @ 020DE2E4 0410a0e1
    mov      r2, r7                   @ 020DE2E8 0720a0e1
    bl       sub_020DF2E8             @ 020DE2EC fd0300eb
    mov      r1, r4                   @ 020DE2F0 0410a0e1
    mov      r2, r4                   @ 020DE2F4 0420a0e1
    mov      r0, fp                   @ 020DE2F8 0b00a0e1
    bl       sub_020DF2E8             @ 020DE2FC f90300eb
loc_020DE300:
    add      r0, sp, #0xa0            @ 020DE300 a0008de2
    mov      r1, fp                   @ 020DE304 0b10a0e1
    mov      r4, #0                   @ 020DE308 0040a0e3
    bl       sub_020CA4BC             @ 020DE30C 6ab0ffeb
    cmp      r0, #0                   @ 020DE310 000050e3
    bne      loc_020DE33C             @ 020DE314 0800001a
    bl       sub_020E3354             @ 020DE318 0d1400eb
    cmp      r0, #0                   @ 020DE31C 000050e3
    bne      loc_020DE33C             @ 020DE320 0500001a
    mov      r0, fp                   @ 020DE324 0b00a0e1
    mov      r6, fp                   @ 020DE328 0b60a0e1
    bl       sub_0208C1D4             @ 020DE32C a8b7feeb
    add      r0, r5, #1               @ 020DE330 010085e2
    lsl      r0, r0, #0x10            @ 020DE334 0008a0e1
    asr      r5, r0, #0x10            @ 020DE338 4058a0e1
loc_020DE33C:
    cmp      r6, #0                   @ 020DE33C 000056e3
    bne      loc_020DE364             @ 020DE340 0700001a
    bl       thunk_0207A3C0           @ 020DE344 1d70feeb
    tst      r0, #1                   @ 020DE348 010010e3
    beq      loc_020DE364             @ 020DE34C 0400000a
    mov      r0, #1                   @ 020DE350 0100a0e3
    bl       sub_0208C1D4             @ 020DE354 9eb7feeb
    add      r0, r5, #1               @ 020DE358 010085e2
    lsl      r0, r0, #0x10            @ 020DE35C 0008a0e1
    asr      r5, r0, #0x10            @ 020DE360 4058a0e1
loc_020DE364:
    bl       sub_020930F4             @ 020DE364 62d3feeb
    cmp      r0, #0                   @ 020DE368 000050e3
    beq      loc_020DE418             @ 020DE36C 2900000a
    bl       sub_020E2E8C             @ 020DE370 c51200eb
    ldr      r2, [pc, #0x19c]         @ 020DE374 9c219fe5
    mov      r4, r0                   @ 020DE378 0040a0e1
    ldr      r2, [r2]                 @ 020DE37C 002092e5
    mov      r6, r1                   @ 020DE380 0160a0e1
    ldr      r0, [r2, #0x1c]          @ 020DE384 1c0092e5
    add      r1, r0, #0x2000          @ 020DE388 021a80e2
    ldr      r2, [r1, #0x53c]         @ 020DE38C 3c2591e5
    ldr      r8, [r1, #0x538]         @ 020DE390 388591e5
    cmp      r2, r6                   @ 020DE394 060052e1
    cmpeq    r8, r4                   @ 020DE398 04005801
    beq      loc_020DE45C             @ 020DE39C 2e00000a
    cmp      r6, #0                   @ 020DE3A0 000056e3
    cmpeq    r4, #0                   @ 020DE3A4 00005403
    mov      sb, #0                   @ 020DE3A8 0090a0e3
    beq      loc_020DE45C             @ 020DE3AC 2a00000a
    mov      r2, #0x34                @ 020DE3B0 3420a0e3

@ ======================================================================
@ sub_020DE3B4  [arm]  addr=0x020DE3B4 size=0x116  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020B1AF4, sub_020DE3B4, sub_020931C0, thunk_020930A8, sub_020E3354, thunk_020EA1C4, thunk_020EA250, sub_020AE81C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DE3B4:
    .arm
    smulbb   r7, sb, r2               @ 020DE3B4 890267e1
    add      r1, r0, r7               @ 020DE3B8 071080e0
    add      r1, r1, #0x1000          @ 020DE3BC 011a81e2
    ldr      r3, [r1, #0x8e4]         @ 020DE3C0 e43891e5
    ldr      r8, [r1, #0x8e0]         @ 020DE3C4 e08891e5
    cmp      r6, r3                   @ 020DE3C8 030056e1
    cmpeq    r4, r8                   @ 020DE3CC 08005401
    bne      loc_020DE3E8             @ 020DE3D0 0400001a
    add      r0, r0, #0x8e0           @ 020DE3D4 8e0e80e2
    add      r0, r0, #0x1000          @ 020DE3D8 010a80e2
    add      r0, r0, r7               @ 020DE3DC 070080e0
    bl       sub_020B1AF4             @ 020DE3E0 c34dffeb
    b        loc_020DE3FC             @ 020DE3E4 040000ea
loc_020DE3E8:
    add      r1, sb, #1               @ 020DE3E8 011089e2
    lsl      r1, r1, #0x10            @ 020DE3EC 0118a0e1
    asr      sb, r1, #0x10            @ 020DE3F0 4198a0e1
    cmp      sb, #0x28                @ 020DE3F4 280059e3
    blt      sub_020DE3B4             @ 020DE3F8 edffffba
loc_020DE3FC:
    ldr      r0, [pc, #0x114]         @ 020DE3FC 14019fe5
    ldr      r0, [r0]                 @ 020DE400 000090e5
    ldr      r0, [r0, #0x1c]          @ 020DE404 1c0090e5
    add      r0, r0, #0x2000          @ 020DE408 020a80e2
    str      r4, [r0, #0x538]         @ 020DE40C 384580e5
    str      r6, [r0, #0x53c]         @ 020DE410 3c6580e5
    b        loc_020DE45C             @ 020DE414 100000ea
loc_020DE418:
    ldr      r0, [pc, #0xf8]          @ 020DE418 f8009fe5
    ldr      r0, [r0]                 @ 020DE41C 000090e5
    ldr      r0, [r0, #0x1c]          @ 020DE420 1c0090e5
    add      r0, r0, #0x2000          @ 020DE424 020a80e2
    ldr      r1, [r0, #0x53c]         @ 020DE428 3c1590e5
    ldr      r0, [r0, #0x538]         @ 020DE42C 380590e5
    cmp      r1, r4                   @ 020DE430 040051e1
    cmpeq    r0, r4                   @ 020DE434 04005001
    beq      loc_020DE45C             @ 020DE438 0700000a
    mov      r0, r4                   @ 020DE43C 0400a0e1
    bl       sub_020B1AF4             @ 020DE440 ab4dffeb
    ldr      r0, [pc, #0xcc]          @ 020DE444 cc009fe5
    ldr      r0, [r0]                 @ 020DE448 000090e5
    ldr      r0, [r0, #0x1c]          @ 020DE44C 1c0090e5
    add      r0, r0, #0x2000          @ 020DE450 020a80e2
    str      r4, [r0, #0x538]         @ 020DE454 384580e5
    str      r4, [r0, #0x53c]         @ 020DE458 3c4580e5
loc_020DE45C:
    mov      r7, #0                   @ 020DE45C 0070a0e3
    ldr      r4, [pc, #0xb0]          @ 020DE460 b0409fe5
    mov      r6, #1                   @ 020DE464 0160a0e3
    bl       sub_020931C0             @ 020DE468 54d3feeb
    mvn      r2, #2                   @ 020DE46C 0220e0e3
    cmp      r0, r2                   @ 020DE470 020050e1
    beq      loc_020DE484             @ 020DE474 0200000a
    add      r1, r2, #1               @ 020DE478 011082e2
    cmp      r0, r1                   @ 020DE47C 010050e1
    b        loc_020DE574             @ 020DE480 3b0000ea
loc_020DE484:
    mov      r0, r7                   @ 020DE484 0700a0e1
    bl       thunk_020930A8           @ 020DE488 06d3feeb
    bl       sub_020E3354             @ 020DE48C b01300eb
    cmp      r0, #0                   @ 020DE490 000050e3
    bne      loc_020DE544             @ 020DE494 2a00001a
    mov      r0, r7                   @ 020DE498 0700a0e1
    bl       thunk_020EA1C4           @ 020DE49C 482f00eb
    bl       thunk_020EA250           @ 020DE4A0 6a2f00eb
    mov      sl, r0                   @ 020DE4A4 00a0a0e1
    ldr      r7, [pc, #0x7c]          @ 020DE4A8 7c709fe5
    bl       sub_020AE81C             @ 020DE4AC da40ffeb
    lsl      r0, r0, #0x10            @ 020DE4B0 0008a0e1
    asr      r1, r0, #0x10            @ 020DE4B4 4018a0e1
    cmp      r1, #1                   @ 020DE4B8 010051e3
    ldrlt    r0, [pc, #0x6c]          @ 020DE4BC 6c009fb5
    .thumb
    strb     r0, [r0]                 @ 020DE4C0 0070
    add      sp, #0x1c                @ 020DE4C2 07b0
    movs     r2, r0                   @ 020DE4C4 0200
    b        loc_020DEB6C             @ 020DE4C6 51e3
    .hword   0x0064              @ 020DE4C8

@ ======================================================================
@ sub_020DE4CA  [thumb]  addr=0x020DE4CA size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE4CA:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020DE4CA 9fb5
    strb     r0, [r0]                 @ 020DE4CC 0070
    add      sp, #0x1c                @ 020DE4CE 07b0
    movs     r3, r0                   @ 020DE4D0 0300
    b        loc_020DEB78             @ 020DE4D2 51e3
    .hword   0x005C              @ 020DE4D4

@ ======================================================================
@ sub_020DE4D6  [thumb]  addr=0x020DE4D6 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE4D6:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020DE4D6 9fb5
    strb     r0, [r0]                 @ 020DE4D8 0070
    add      sp, #0x1c                @ 020DE4DA 07b0
    movs     r4, r0                   @ 020DE4DC 0400
    b        loc_020DEB84             @ 020DE4DE 51e3
    .hword   0x0054              @ 020DE4E0

@ ======================================================================
@ sub_020DE4E2  [thumb]  addr=0x020DE4E2 size=0x410  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EA1C4, sub_020936E4, sub_020DD1FC, sub_020E3354, sub_020E2E70, sub_020797EC, thunk_020930A8, sub_020E2E3C ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE4E2:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020DE4E2 9fb5
    strb     r0, [r0]                 @ 020DE4E4 0070
    add      sp, #0x1c                @ 020DE4E6 07b0
    movs     r1, r0                   @ 020DE4E8 0100
    b        loc_020DEBA2             @ 020DE4EA 5ae3
    .word    0x1A000004          @ 020DE4EC
    .word    0xE1A01007          @ 020DE4F0
    .word    0xE3A00000          @ 020DE4F4
    .word    0xEBFFFB10          @ 020DE4F8
    .word    0xEBFED325          @ 020DE4FC
    .word    0xEA000011          @ 020DE500
    .word    0xE35A0002          @ 020DE504
    .word    0x1A00000F          @ 020DE508
    .word    0xE1A01007          @ 020DE50C
    .word    0xE3A00001          @ 020DE510
    .word    0xEAFFFFF7          @ 020DE514
    .word    0x0223B3A8          @ 020DE518
    .word    0x02143D10          @ 020DE51C
    .word    0x0000012F          @ 020DE520
    .word    0x00000203          @ 020DE524
    .word    0x0002089E          @ 020DE528
    .word    0x0000013E          @ 020DE52C
    .word    0x0000FFE1          @ 020DE530
    .word    0x0000FFE3          @ 020DE534
    .word    0x0000FFE7          @ 020DE538
    .word    0x0000FFEF          @ 020DE53C
    .word    0x0000181E          @ 020DE540
    .arm
loc_020DE544:
    mov      r0, r6                   @ 020DE544 0600a0e1
    bl       thunk_020EA1C4           @ 020DE548 1d2f00eb
    cmp      sl, #0                   @ 020DE54C 00005ae3
    bne      loc_020DE560             @ 020DE550 0200001a
    bl       sub_020936E4             @ 020DE554 62d4feeb
    cmp      r0, #0                   @ 020DE558 000050e3
    beq      loc_020DE574             @ 020DE55C 0400000a
loc_020DE560:
    ldr      r0, [r4]                 @ 020DE560 000094e5
    ldr      r0, [r0, #0x1c]          @ 020DE564 1c0090e5
    add      r0, r0, #0x2500          @ 020DE568 250c80e2
    ldrsh    r0, [r0, #0x14]          @ 020DE56C f401d0e1
    bl       sub_020DD1FC             @ 020DE570 21fbffeb
loc_020DE574:
    cmp      r5, #0                   @ 020DE574 000055e3
    addeq    sp, sp, #0xc0            @ 020DE578 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE57C f88fbd08
    bl       sub_020E3354             @ 020DE580 731300eb
    cmp      r0, #0                   @ 020DE584 000050e3
    addne    sp, sp, #0xc0            @ 020DE588 c0d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE58C f88fbd18
    mov      r0, r6                   @ 020DE590 0600a0e1
    bl       sub_020E2E70             @ 020DE594 351200eb
    mov      r1, r6                   @ 020DE598 0610a0e1
    mov      r0, #3                   @ 020DE59C 0300a0e3
    mov      r2, #0                   @ 020DE5A0 0020a0e3
    mov      r3, #0xa                 @ 020DE5A4 0a30a0e3
    bl       sub_020797EC             @ 020DE5A8 8f6cfeeb
    mov      r0, r6                   @ 020DE5AC 0600a0e1
    bl       thunk_020930A8           @ 020DE5B0 bcd2feeb
    mov      r0, r6                   @ 020DE5B4 0600a0e1
    bl       thunk_020EA1C4           @ 020DE5B8 012f00eb
    ldr      r0, [r4]                 @ 020DE5BC 000094e5
    add      sp, sp, #0xc0            @ 020DE5C0 c0d08de2
    ldr      r0, [r0, #0x1c]          @ 020DE5C4 1c0090e5
    add      r0, r0, #0x2500          @ 020DE5C8 250c80e2
    ldrsh    r1, [r0, #0x10]          @ 020DE5CC f011d0e1
    add      r1, r1, #1               @ 020DE5D0 011081e2
    strh     r1, [r0, #0x10]          @ 020DE5D4 b011c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE5D8 f88fbde8
loc_020DE5DC:
    bl       sub_020E2E3C             @ 020DE5DC 161200eb
    mov      r0, r4                   @ 020DE5E0 0400a0e1
    bl       sub_02079920             @ 020DE5E4 cd6cfeeb
    cmp      r0, #0                   @ 020DE5E8 000050e3
    addeq    sp, sp, #0xc0            @ 020DE5EC c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE5F0 f88fbd08
    ldr      r0, [sb]                 @ 020DE5F4 000099e5
    mov      r5, #0x190               @ 020DE5F8 195ea0e3
    ldr      r1, [r0, #0x1c]          @ 020DE5FC 1c1090e5
    mov      r0, r4                   @ 020DE600 0400a0e1
    add      r3, r1, #0x2500          @ 020DE604 253c81e2
    mov      r1, r4                   @ 020DE608 0410a0e1
    mov      r2, r4                   @ 020DE60C 0420a0e1
    .thumb
loc_020DE610:
    str      r0, [r6, r6]             @ 020DE610 b051
    b        loc_020DE99C             @ 020DE612 c3e1
    .word    0xEB000333          @ 020DE614
    .word    0xEB0011D1          @ 020DE618
    .word    0xEBFF4D7C          @ 020DE61C
    .word    0xEBFEC334          @ 020DE620
    .word    0xEB002EDE          @ 020DE624
    .word    0xE5990000          @ 020DE628
    .word    0xE28DD0C0          @ 020DE62C
    .word    0xE590001C          @ 020DE630
    .word    0xE2800A02          @ 020DE634
    .word    0xE5804538          @ 020DE638
    .word    0xE580453C          @ 020DE63C
    .word    0xE8BD8FF8          @ 020DE640
    .arm
loc_020DE644:
    mov      r0, fp                   @ 020DE644 0b00a0e1
    bl       sub_020DF324             @ 020DE648 350300eb
    bl       sub_020DD074             @ 020DE64C 88faffeb
    ldr      r0, [pc, #-0x118]        @ 020DE650 18011fe5
    mov      r1, #0x20                @ 020DE654 2010a0e3
    strh     r1, [sp, #0x28]          @ 020DE658 b812cde1
    rsb      r7, r5, #0x208           @ 020DE65C 827f65e2
    str      r0, [sp, #0x34]          @ 020DE660 34008de5
    add      r1, sp, #0x18            @ 020DE664 18108de2
    mov      r0, r7                   @ 020DE668 0700a0e1
    str      r4, [sp, #0x18]          @ 020DE66C 18408de5
    str      sl, [sp, #0x1c]          @ 020DE670 1ca08de5
    str      fp, [sp, #0x20]          @ 020DE674 20b08de5
    strh     r5, [sp, #0x24]          @ 020DE678 b452cde1
    strh     r4, [sp, #0x26]          @ 020DE67C b642cde1
    strh     r4, [sp, #0x2e]          @ 020DE680 be42cde1
    strh     r4, [sp, #0x2a]          @ 020DE684 ba42cde1
    strh     r4, [sp, #0x2c]          @ 020DE688 bc42cde1
    strh     r4, [sp, #0x30]          @ 020DE68C b043cde1
    strb     sl, [sp, #0x38]          @ 020DE690 38a0cde5
    bl       sub_020E2CCC             @ 020DE694 8c1100eb
    mov      r0, #0xd                 @ 020DE698 0d00a0e3
    strh     r0, [sp, #8]             @ 020DE69C b800cde1
    add      r0, r0, #0x3c0           @ 020DE6A0 0f0d80e2
    strh     r0, [sp, #0xe]           @ 020DE6A4 be00cde1
    mov      r0, #0xe                 @ 020DE6A8 0e00a0e3
    str      r4, [sp]                 @ 020DE6AC 00408de5
    str      sl, [sp, #4]             @ 020DE6B0 04a08de5
    strh     sl, [sp, #0xc]           @ 020DE6B4 bca0cde1
    strh     r4, [sp, #0x10]          @ 020DE6B8 b041cde1
    strh     r0, [sp, #0xa]           @ 020DE6BC ba00cde1
    ldr      r1, [sb]                 @ 020DE6C0 001099e5
    mov      r6, #8                   @ 020DE6C4 0860a0e3
    ldr      r1, [r1, #0x1c]          @ 020DE6C8 1c1091e5
    mov      r0, r6                   @ 020DE6CC 0600a0e1
    add      r1, r1, #0x22            @ 020DE6D0 221081e2
    add      r1, r1, #0x2500          @ 020DE6D4 251c81e2
    bl       sub_020CB68C             @ 020DE6D8 ebb3ffeb
    ldr      r1, [sb]                 @ 020DE6DC 001099e5
    mov      r0, r7                   @ 020DE6E0 0700a0e1
    ldr      r2, [r1, #0x1c]          @ 020DE6E4 1c2091e5
    add      r1, sp, #0               @ 020DE6E8 00108de2
    add      r2, r2, #0x22            @ 020DE6EC 222082e2
    add      r2, r2, #0x2500          @ 020DE6F0 252c82e2
    str      r2, [sp, #0x14]          @ 020DE6F4 14208de5
    bl       sub_020EA104             @ 020DE6F8 812e00eb
    mov      r0, r4                   @ 020DE6FC 0400a0e1
    mov      r1, fp                   @ 020DE700 0b10a0e1
    mov      r2, r4                   @ 020DE704 0420a0e1
    bl       sub_020DF2E8             @ 020DE708 f60200eb
    mov      r0, fp                   @ 020DE70C 0b00a0e1
    mov      r1, fp                   @ 020DE710 0b10a0e1
    mov      r2, sl                   @ 020DE714 0a20a0e1
    bl       sub_020DF2E8             @ 020DE718 f20200eb
    mov      r0, sl                   @ 020DE71C 0a00a0e1
    mov      r1, r4                   @ 020DE720 0410a0e1
    mov      r2, r4                   @ 020DE724 0420a0e1
    bl       sub_020DF2E8             @ 020DE728 ee0200eb
    mov      r0, #3                   @ 020DE72C 0300a0e3
    mov      r1, r4                   @ 020DE730 0410a0e1
    mov      r2, r4                   @ 020DE734 0420a0e1
    bl       sub_020DF2E8             @ 020DE738 ea0200eb
    mov      r0, #4                   @ 020DE73C 0400a0e3
    mov      r1, r4                   @ 020DE740 0410a0e1
    mov      r2, r4                   @ 020DE744 0420a0e1
    bl       sub_020DF2E8             @ 020DE748 e60200eb
    mov      r0, r5                   @ 020DE74C 0500a0e1
    mov      r1, r4                   @ 020DE750 0410a0e1
    mov      r2, r4                   @ 020DE754 0420a0e1
    bl       sub_020DF2E8             @ 020DE758 e20200eb
    ldr      r0, [sb]                 @ 020DE75C 000099e5
    ldr      r5, [pc, #-0x250]        @ 020DE760 50521fe5
    ldr      r0, [r0, #0x1c]          @ 020DE764 1c0090e5
    mov      r8, fp                   @ 020DE768 0b80a0e1
    add      r0, r0, #0x2380          @ 020DE76C 8e0d80e2
    bl       sub_020E3228             @ 020DE770 ac1200eb
    ldr      r1, [sb]                 @ 020DE774 001099e5
    mov      r0, r4                   @ 020DE778 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020DE77C 1c1091e5
    add      r1, r1, #0x2500          @ 020DE780 251c81e2
    strh     r6, [r1, #0x14]          @ 020DE784 b461c1e1
    bl       sub_020E2F48             @ 020DE788 ee1100eb
    mov      r0, r7                   @ 020DE78C 0700a0e1
    mov      r1, r4                   @ 020DE790 0410a0e1
    bl       sub_0208F134             @ 020DE794 66c2feeb
    bl       sub_020930F4             @ 020DE798 55d2feeb
    cmp      r0, #0                   @ 020DE79C 000050e3
    beq      loc_020DE7B8             @ 020DE7A0 0400000a
    bl       sub_020E3378             @ 020DE7A4 f31200eb
    bl       sub_020AED04             @ 020DE7A8 5541ffeb
    ldrsh    r0, [r0, #8]             @ 020DE7AC f800d0e1
    mov      r1, sl                   @ 020DE7B0 0a10a0e1
    bl       sub_02091270             @ 020DE7B4 adcafeeb
loc_020DE7B8:
    mov      r0, r8                   @ 020DE7B8 0800a0e1
    bl       thunk_020930A8           @ 020DE7BC 39d2feeb
    mov      r0, r8                   @ 020DE7C0 0800a0e1
    bl       thunk_020EA1C4           @ 020DE7C4 7e2e00eb
    mov      r1, #0                   @ 020DE7C8 0010a0e3
    mov      r2, r1                   @ 020DE7CC 0120a0e1
    mov      r0, #3                   @ 020DE7D0 0300a0e3
    mov      r3, #0xa                 @ 020DE7D4 0a30a0e3
    bl       sub_020797EC             @ 020DE7D8 036cfeeb
    ldr      r0, [r5]                 @ 020DE7DC 000095e5
    add      sp, sp, #0xc0            @ 020DE7E0 c0d08de2
    ldr      r0, [r0, #0x1c]          @ 020DE7E4 1c0090e5
    add      r0, r0, #0x2500          @ 020DE7E8 250c80e2
    ldrsh    r1, [r0, #0x10]          @ 020DE7EC f011d0e1
    add      r1, r1, #1               @ 020DE7F0 011081e2
    strh     r1, [r0, #0x10]          @ 020DE7F4 b011c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE7F8 f88fbde8
loc_020DE7FC:
    mov      r0, r4                   @ 020DE7FC 0400a0e1
    bl       sub_02079920             @ 020DE800 466cfeeb
    cmp      r0, #0                   @ 020DE804 000050e3
    addeq    sp, sp, #0xc0            @ 020DE808 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE80C f88fbd08
    ldr      r1, [sb]                 @ 020DE810 001099e5
    mov      r0, r4                   @ 020DE814 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020DE818 1c1091e5
    add      r1, r1, #0x2500          @ 020DE81C 251c81e2
    ldrsh    r2, [r1, #0x10]          @ 020DE820 f021d1e1
    add      r2, r2, #1               @ 020DE824 012082e2
    strh     r2, [r1, #0x10]          @ 020DE828 b021c1e1
    bl       thunk_020930A8           @ 020DE82C 1dd2feeb
    add      sp, sp, #0xc0            @ 020DE830 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE834 f88fbde8
loc_020DE838:
    mov      r0, r4                   @ 020DE838 0400a0e1
    bl       thunk_020EA1C4           @ 020DE83C 602e00eb
    add      r0, sp, #0xa0            @ 020DE840 a0008de2
    mov      r1, fp                   @ 020DE844 0b10a0e1
    bl       sub_020CA4BC             @ 020DE848 1bafffeb
    cmp      r0, #0                   @ 020DE84C 000050e3
    addeq    r0, r4, #1               @ 020DE850 01008402
    lsleq    r0, r0, #0x10            @ 020DE854 0008a001
    moveq    r6, fp                   @ 020DE858 0b60a001
    asreq    r4, r0, #0x10            @ 020DE85C 4048a001
    beq      loc_020DE878             @ 020DE860 0400000a
    cmp      r0, #1                   @ 020DE864 010050e3
    addeq    r0, r4, #1               @ 020DE868 01008402
    lsleq    r0, r0, #0x10            @ 020DE86C 0008a001
    moveq    r6, fp                   @ 020DE870 0b60a001
    asreq    r5, r0, #0x10            @ 020DE874 4058a001
loc_020DE878:
    cmp      r6, #0                   @ 020DE878 000056e3
    bne      loc_020DE8AC             @ 020DE87C 0a00001a
    bl       thunk_0207A3C0           @ 020DE880 ce6efeeb
    tst      r0, #1                   @ 020DE884 010010e3
    addne    r0, r5, #1               @ 020DE888 01008512
    lslne    r0, r0, #0x10            @ 020DE88C 0008a011
    asrne    r5, r0, #0x10            @ 020DE890 4058a011
    bne      loc_020DE8AC             @ 020DE894 0400001a
    bl       thunk_0207A3C0           @ 020DE898 c86efeeb
    tst      r0, #2                   @ 020DE89C 020010e3
    addne    r0, r4, #1               @ 020DE8A0 01008412
    lslne    r0, r0, #0x10            @ 020DE8A4 0008a011
    asrne    r4, r0, #0x10            @ 020DE8A8 4048a011
loc_020DE8AC:
    bl       sub_020931C0             @ 020DE8AC 43d2feeb
    mvn      r2, #2                   @ 020DE8B0 0220e0e3
    cmp      r0, r2                   @ 020DE8B4 020050e1
    beq      loc_020DE8C8             @ 020DE8B8 0200000a
    add      r1, r2, #1               @ 020DE8BC 011082e2
    cmp      r0, r1                   @ 020DE8C0 010050e1
    b        loc_020DE990             @ 020DE8C4 310000ea
loc_020DE8C8:
    bl       thunk_020EA250           @ 020DE8C8 602e00eb
    mov      sl, r0                   @ 020DE8CC 00a0a0e1
    ldr      r6, [pc, #0x6b0]         @ 020DE8D0 b0669fe5
    bl       sub_020AE81C             @ 020DE8D4 d03fffeb
    lsl      r0, r0, #0x10            @ 020DE8D8 0008a0e1
    asr      r1, r0, #0x10            @ 020DE8DC 4018a0e1
    cmp      r1, #1                   @ 020DE8E0 010051e3
    ldrlt    r0, [pc, #-0x3bc]        @ 020DE8E4 bc031fb5
    .thumb
    str      r0, [r0]                 @ 020DE8E8 0060
    add      sp, #0x18                @ 020DE8EA 06b0
    movs     r2, r0                   @ 020DE8EC 0200
    b        loc_020DEF94             @ 020DE8EE 51e3
    .hword   0x03C4              @ 020DE8F0

@ ======================================================================
@ sub_020DE8F2  [thumb]  addr=0x020DE8F2 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE8F2:
    .thumb
    push     {r0, r1, r2, r3, r4, lr} @ 020DE8F2 1fb5
    str      r0, [r0]                 @ 020DE8F4 0060
    add      sp, #0x18                @ 020DE8F6 06b0
    movs     r3, r0                   @ 020DE8F8 0300
    b        loc_020DEFA0             @ 020DE8FA 51e3
    .hword   0x03CC              @ 020DE8FC

@ ======================================================================
@ sub_020DE8FE  [thumb]  addr=0x020DE8FE size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE8FE:
    .thumb
    push     {r0, r1, r2, r3, r4, lr} @ 020DE8FE 1fb5
    str      r0, [r0]                 @ 020DE900 0060
    add      sp, #0x18                @ 020DE902 06b0
    movs     r4, r0                   @ 020DE904 0400
    b        loc_020DEFAC             @ 020DE906 51e3
    .hword   0x03D4              @ 020DE908

@ ======================================================================
@ sub_020DE90A  [thumb]  addr=0x020DE90A size=0x122  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020797EC, thunk_020930A8, thunk_020EA1C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DE90A:
    .thumb
    push     {r0, r1, r2, r3, r4, lr} @ 020DE90A 1fb5
    str      r0, [r0]                 @ 020DE90C 0060
    add      sp, #0x18                @ 020DE90E 06b0
    movs     r1, r0                   @ 020DE910 0100
    b        loc_020DEFCA             @ 020DE912 5ae3
    .word    0x1A000002          @ 020DE914
    .word    0xE1A01006          @ 020DE918
    .word    0xE3A00000          @ 020DE91C
    .word    0xEA000003          @ 020DE920
    .word    0xE35A0002          @ 020DE924
    .word    0x1A000003          @ 020DE928
    .word    0xE1A01006          @ 020DE92C
    .word    0xE3A00001          @ 020DE930
    .word    0xEBFFFA01          @ 020DE934
    .word    0xEBFED216          @ 020DE938
    .word    0xE35A0000          @ 020DE93C
    .word    0x1A000002          @ 020DE940
    .word    0xEBFED366          @ 020DE944
    .word    0xE3500000          @ 020DE948
    .word    0x0A00000F          @ 020DE94C
    .word    0xE5970000          @ 020DE950
    .word    0xE590001C          @ 020DE954
    .word    0xE2800C25          @ 020DE958
    .word    0xE1D001F4          @ 020DE95C
    .word    0xEBFFFA25          @ 020DE960
    .word    0xEBFED1E2          @ 020DE964
    .word    0xE3500000          @ 020DE968
    .word    0x0A000005          @ 020DE96C
    .word    0xEB001280          @ 020DE970
    .word    0xEBFF40E2          @ 020DE974
    .word    0xE1D000F8          @ 020DE978
    .word    0xE3A01002          @ 020DE97C
    .word    0xEBFECA3A          @ 020DE980
    .word    0xEA000001          @ 020DE984
    .word    0xE3A00000          @ 020DE988
    .word    0xEBFEC200          @ 020DE98C
    .arm
loc_020DE990:
    cmp      r5, #0                   @ 020DE990 000055e3
    beq      loc_020DE9E4             @ 020DE994 1200000a
    mov      r1, fp                   @ 020DE998 0b10a0e1
    .thumb
loc_020DE99C:
    movs     r3, r0                   @ 020DE99C 0300
    b        loc_020DF0E2             @ 020DE99E a0e3
    .word    0xE3A02000          @ 020DE9A0
    .word    0xE3A0300A          @ 020DE9A4
    .word    0xEBFE6B8F          @ 020DE9A8
    .word    0xE1A0000B          @ 020DE9AC
    .word    0xEBFED1BC          @ 020DE9B0
    .word    0xE1A0000B          @ 020DE9B4
    .word    0xEB002E01          @ 020DE9B8
    .word    0xE1A0000B          @ 020DE9BC
    .word    0xEBFEB603          @ 020DE9C0
    .word    0xE5970000          @ 020DE9C4
    .word    0xE28DD0C0          @ 020DE9C8
    .word    0xE590001C          @ 020DE9CC
    .word    0xE2800C25          @ 020DE9D0
    .word    0xE1D011F0          @ 020DE9D4
    .word    0xE2811001          @ 020DE9D8
    .word    0xE1C011B0          @ 020DE9DC
    .word    0xE8BD8FF8          @ 020DE9E0
    .arm
loc_020DE9E4:
    cmp      r4, #0                   @ 020DE9E4 000054e3
    addeq    sp, sp, #0xc0            @ 020DE9E8 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DE9EC f88fbd08
    mov      r1, fp                   @ 020DE9F0 0b10a0e1
    mov      r0, #3                   @ 020DE9F4 0300a0e3
    mov      r2, #0                   @ 020DE9F8 0020a0e3
    mov      r3, #0xa                 @ 020DE9FC 0a30a0e3
    bl       sub_020797EC             @ 020DEA00 796bfeeb
    ldr      r1, [r7]                 @ 020DEA04 001097e5
    mov      r0, fp                   @ 020DEA08 0b00a0e1
    ldr      r1, [r1, #0x1c]          @ 020DEA0C 1c1091e5
    mov      r2, #0x194               @ 020DEA10 652fa0e3
    add      r1, r1, #0x2500          @ 020DEA14 251c81e2
    strh     r2, [r1, #0x10]          @ 020DEA18 b021c1e1
    bl       thunk_020930A8           @ 020DEA1C a1d1feeb
    mov      r0, fp                   @ 020DEA20 0b00a0e1
    bl       thunk_020EA1C4           @ 020DEA24 e62d00eb
    mov      r0, #2                   @ 020DEA28 0200a0e3

@ ======================================================================
@ sub_020DEA2C  [thumb]  addr=0x020DEA2C size=0x2C8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079920, sub_020DF2E8, sub_020E2D64, sub_020B1C14, sub_0208F2F8, thunk_020EA1A4, sub_020DFD58, sub_020DF324 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DEA2C:
    .thumb
    push     {r3, r5, r6, r7, lr}     @ 020DEA2C e8b5
    .hword   0xEBFE              @ 020DEA2E
    .word    0xE28DD0C0          @ 020DEA30
    .word    0xE8BD8FF8          @ 020DEA34
    .arm
loc_020DEA38:
    mov      r0, r4                   @ 020DEA38 0400a0e1
    bl       sub_02079920             @ 020DEA3C b76bfeeb
    cmp      r0, #0                   @ 020DEA40 000050e3
    addeq    sp, sp, #0xc0            @ 020DEA44 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEA48 f88fbd08
    ldr      r1, [sb]                 @ 020DEA4C 001099e5
    mov      r0, r4                   @ 020DEA50 0400a0e1
    ldr      r3, [r1, #0x1c]          @ 020DEA54 1c3091e5
    mov      r1, r4                   @ 020DEA58 0410a0e1
    mov      r2, r4                   @ 020DEA5C 0420a0e1
    add      r3, r3, #0x2500          @ 020DEA60 253c83e2
    mov      r5, #0x1f4               @ 020DEA64 7d5fa0e3
    strh     r5, [r3, #0x10]          @ 020DEA68 b051c3e1
    bl       sub_020DF2E8             @ 020DEA6C 1d0200eb
    mov      r1, r4                   @ 020DEA70 0410a0e1
    mov      r2, r4                   @ 020DEA74 0420a0e1
    mov      r0, fp                   @ 020DEA78 0b00a0e1
    bl       sub_020DF2E8             @ 020DEA7C 190200eb
    bl       sub_020E2D64             @ 020DEA80 b71000eb
    bl       sub_020B1C14             @ 020DEA84 624cffeb
    bl       sub_0208F2F8             @ 020DEA88 1ac2feeb
    bl       thunk_020EA1A4           @ 020DEA8C c42d00eb
    add      sp, sp, #0xc0            @ 020DEA90 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEA94 f88fbde8
loc_020DEA98:
    mov      r0, r4                   @ 020DEA98 0400a0e1
    bl       sub_02079920             @ 020DEA9C 9f6bfeeb
    cmp      r0, #0                   @ 020DEAA0 000050e3
    addeq    sp, sp, #0xc0            @ 020DEAA4 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEAA8 f88fbd08
    mov      r0, r4                   @ 020DEAAC 0400a0e1
    mov      r1, r4                   @ 020DEAB0 0410a0e1
    mov      r2, r4                   @ 020DEAB4 0420a0e1
    bl       sub_020DF2E8             @ 020DEAB8 0a0200eb
    mov      r1, r4                   @ 020DEABC 0410a0e1
    mov      r2, r4                   @ 020DEAC0 0420a0e1
    mov      r0, fp                   @ 020DEAC4 0b00a0e1
    bl       sub_020DF2E8             @ 020DEAC8 060200eb
    bl       sub_020E2D64             @ 020DEACC a41000eb
    bl       sub_0208F2F8             @ 020DEAD0 08c2feeb
    bl       thunk_020EA1A4           @ 020DEAD4 b22d00eb
    .thumb
loc_020DEAD8:
    movs     r0, r0                   @ 020DEAD8 0000
    b        loc_020DE610             @ 020DEADA 99e5
loc_020DEADC:
    subs     r3, r1, #5               @ 020DEADC 4b1f
    b        loc_020DF222             @ 020DEADE a0e3
    .word    0xE590001C          @ 020DEAE0
    .word    0xE28DD0C0          @ 020DEAE4
    .word    0xE2800C25          @ 020DEAE8
    .word    0xE1C011B0          @ 020DEAEC
    .word    0xE5990000          @ 020DEAF0
    .word    0xE590001C          @ 020DEAF4
    .word    0xE2800A02          @ 020DEAF8
    .word    0xE5804538          @ 020DEAFC
    .word    0xE580453C          @ 020DEB00
    .word    0xE8BD8FF8          @ 020DEB04
    .arm
loc_020DEB08:
    strh     r4, [r1, #0x20]          @ 020DEB08 b042c1e1
    ldr      r0, [sb]                 @ 020DEB0C 000099e5
    ldr      r0, [r0, #0x1c]          @ 020DEB10 1c0090e5
    add      r0, r0, #0x2500          @ 020DEB14 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DEB18 f002d0e1
    bl       sub_020DFD58             @ 020DEB1C 8d0400eb
    mov      r0, r5                   @ 020DEB20 0500a0e1
    bl       sub_020DF324             @ 020DEB24 fe0100eb
    bl       sub_020DF9B8             @ 020DEB28 a20300eb
    add      r0, r8, #0xd4            @ 020DEB2C d40088e2
    mov      r1, r4                   @ 020DEB30 0410a0e1
    bl       sub_0208F134             @ 020DEB34 7ec1feeb
    ldr      r0, [sb]                 @ 020DEB38 000099e5
    mov      r1, r6                   @ 020DEB3C 0610a0e1
    ldr      r0, [r0, #0x1c]          @ 020DEB40 1c0090e5
    ldrsh    r0, [r0, #0x88]          @ 020DEB44 f808d0e1
    bl       sub_02090830             @ 020DEB48 38c7feeb
    mov      r0, sl                   @ 020DEB4C 0a00a0e1
    mov      r1, r4                   @ 020DEB50 0410a0e1
    mov      r2, r4                   @ 020DEB54 0420a0e1
    mov      r3, #0xa                 @ 020DEB58 0a30a0e3
    bl       sub_020797EC             @ 020DEB5C 226bfeeb
    bl       sub_020930F4             @ 020DEB60 63d1feeb
    cmp      r0, #0                   @ 020DEB64 000050e3
    mov      r0, r4                   @ 020DEB68 0400a0e1
    .thumb
loc_020DEB6C:
    asrs     r3, r1, #0x20            @ 020DEB6C 0b10
    b        loc_020DEEB2             @ 020DEB6E a0e1
    .word    0xE1A02004          @ 020DEB70
    .word    0x1A000015          @ 020DEB74
loc_020DEB78:
    lsls     r2, r3, #7               @ 020DEB78 da01
    add.w    r0, r0, fp               @ 020DEB7A 00eb0b00
    b        loc_020DEEC2             @ 020DEB7E a0e1
    .word    0xE1A0100B          @ 020DEB80
loc_020DEB84:
    movs     r0, #6                   @ 020DEB84 0620
    b        loc_020DEECA             @ 020DEB86 a0e1
    .word    0xEB0001D6          @ 020DEB88
    .word    0xE1A00006          @ 020DEB8C
    .word    0xE1A01004          @ 020DEB90
    .word    0xE1A02004          @ 020DEB94
    .word    0xEB0001D2          @ 020DEB98
    .word    0xE1A0000A          @ 020DEB9C
    .hword   0x1004              @ 020DEBA0
loc_020DEBA2:
    b        loc_020DEEE6             @ 020DEBA2 a0e1
    .word    0xE1A02004          @ 020DEBA4
    .word    0xEB0001CE          @ 020DEBA8
    .word    0xE1A00005          @ 020DEBAC
    .word    0xE1A01004          @ 020DEBB0
    .word    0xE1A02004          @ 020DEBB4
    .word    0xEB0001CA          @ 020DEBB8
    .word    0xE3A00005          @ 020DEBBC
    .word    0xE1A01004          @ 020DEBC0
    .word    0xE1A02004          @ 020DEBC4
    .word    0xEB0001C6          @ 020DEBC8
    .word    0xEA000014          @ 020DEBCC
    .word    0xEB0001C4          @ 020DEBD0
    .word    0xE1A0000B          @ 020DEBD4
    .word    0xE1A0100B          @ 020DEBD8
    .word    0xE1A02006          @ 020DEBDC
    .word    0xEB0001C0          @ 020DEBE0
    .word    0xE1A00006          @ 020DEBE4
    .word    0xE1A01004          @ 020DEBE8
    .word    0xE1A02004          @ 020DEBEC
    .word    0xEB0001BC          @ 020DEBF0
    .word    0xE1A0000A          @ 020DEBF4
    .word    0xE1A01004          @ 020DEBF8
    .word    0xE1A02004          @ 020DEBFC
loc_020DEC00:
    lsls     r0, r7, #6               @ 020DEC00 b801
    add.w    r0, r0, r5               @ 020DEC02 00eb0500
    b        loc_020DEF4A             @ 020DEC06 a0e1
    .word    0xE1A01004          @ 020DEC08
    .word    0xE1A02004          @ 020DEC0C
    .word    0xEB0001B4          @ 020DEC10
    .word    0xE1A0100B          @ 020DEC14
    .word    0xE1A02004          @ 020DEC18
    .word    0xE3A00005          @ 020DEC1C
    .word    0xEB0001B0          @ 020DEC20
    .word    0xE5971000          @ 020DEC24
    .word    0xE3A00001          @ 020DEC28
    .word    0xE591101C          @ 020DEC2C
    .word    0xE2811C25          @ 020DEC30
    .word    0xE1D121F0          @ 020DEC34
    .word    0xE2822001          @ 020DEC38
    .word    0xE1C121B0          @ 020DEC3C
    .word    0xEBFED118          @ 020DEC40
    .word    0xE28DD0C0          @ 020DEC44
    .word    0xE8BD8FF8          @ 020DEC48
    .arm
loc_020DEC4C:
    mov      r0, r4                   @ 020DEC4C 0400a0e1
    bl       sub_02079920             @ 020DEC50 326bfeeb
    cmp      r0, #0                   @ 020DEC54 000050e3
    addeq    sp, sp, #0xc0            @ 020DEC58 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEC5C f88fbd08
    ldr      r0, [sb]                 @ 020DEC60 000099e5
    add      sp, sp, #0xc0            @ 020DEC64 c0d08de2
    ldr      r0, [r0, #0x1c]          @ 020DEC68 1c0090e5
    add      r0, r0, #0x2500          @ 020DEC6C 250c80e2
    ldrsh    r1, [r0, #0x10]          @ 020DEC70 f011d0e1
    add      r1, r1, #1               @ 020DEC74 011081e2
    strh     r1, [r0, #0x10]          @ 020DEC78 b011c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEC7C f88fbde8
loc_020DEC80:
    mov      r0, r4                   @ 020DEC80 0400a0e1
    bl       thunk_020930A8           @ 020DEC84 07d1feeb
    add      r0, sp, #0xa0            @ 020DEC88 a0008de2
    mov      r1, fp                   @ 020DEC8C 0b10a0e1
    bl       sub_020CA4BC             @ 020DEC90 09aeffeb
    cmp      r0, #0                   @ 020DEC94 000050e3
    bne      loc_020DECB4             @ 020DEC98 0500001a
    add      r0, r4, #1               @ 020DEC9C 010084e2
    lsl      r1, r0, #0x10            @ 020DECA0 0018a0e1
    mov      r0, #2                   @ 020DECA4 0200a0e3
    mov      r6, fp                   @ 020DECA8 0b60a0e1
    asr      r4, r1, #0x10            @ 020DECAC 4148a0e1
    b        sub_020DECFC             @ 020DECB0 110000ea
loc_020DECB4:
    cmp      r0, #1                   @ 020DECB4 010050e3
    bne      loc_020DECD4             @ 020DECB8 0500001a
    add      r0, r4, #1               @ 020DECBC 010084e2
    lsl      r1, r0, #0x10            @ 020DECC0 0018a0e1
    mov      r0, fp                   @ 020DECC4 0b00a0e1
    mov      r6, fp                   @ 020DECC8 0b60a0e1
    asr      r5, r1, #0x10            @ 020DECCC 4158a0e1
    b        sub_020DECFC             @ 020DECD0 090000ea
loc_020DECD4:
    cmp      r0, #2                   @ 020DECD4 020050e3
    bne      loc_020DED00             @ 020DECD8 0800001a
    bl       sub_020930F4             @ 020DECDC 04d1feeb
    cmp      r0, #0                   @ 020DECE0 000050e3
    beq      loc_020DED00             @ 020DECE4 0500000a
    mov      r0, r4                   @ 020DECE8 0400a0e1
    mov      r6, fp                   @ 020DECEC 0b60a0e1
    mov      r7, fp                   @ 020DECF0 0b70a0e1

@ ======================================================================
@ sub_020DECF4  [thumb]  addr=0x020DECF4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DECF4:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 020DECF4 78b5
    .hword   0xEBFE              @ 020DECF6
    .word    0xE1A00004          @ 020DECF8

@ ======================================================================
@ sub_020DECFC  [thumb]  addr=0x020DECFC size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, sub_02093710, sub_02090830, sub_020931C0, sub_020797EC, thunk_020930A8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DECFC:
    .thumb
    push     {r2, r4, r5, lr}         @ 020DECFC 34b5
    .hword   0xEBFE              @ 020DECFE
    .arm
loc_020DED00:
    cmp      r6, #0                   @ 020DED00 000056e3
    bne      loc_020DED4C             @ 020DED04 1000001a
    bl       thunk_0207A3C0           @ 020DED08 ac6dfeeb
    tst      r0, #1                   @ 020DED0C 010010e3
    addne    r0, r5, #1               @ 020DED10 01008512
    lslne    r0, r0, #0x10            @ 020DED14 0008a011
    asrne    r5, r0, #0x10            @ 020DED18 4058a011
    bne      loc_020DED4C             @ 020DED1C 0a00001a
    bl       thunk_0207A3C0           @ 020DED20 a66dfeeb
    .thumb
loc_020DED24:
    movs     r2, r0                   @ 020DED24 0200
    b        loc_020DF34A             @ 020DED26 10e3
    .word    0x12840001          @ 020DED28
    .word    0x11A00800          @ 020DED2C
    .word    0x11A04840          @ 020DED30
    .word    0x1A000004          @ 020DED34
    .word    0xEBFE6DA0          @ 020DED38
    .word    0xE3100B01          @ 020DED3C
    .word    0x12870001          @ 020DED40
    .word    0x11A00800          @ 020DED44
    .word    0x11A07840          @ 020DED48
    .arm
loc_020DED4C:
    bl       sub_02093710             @ 020DED4C 6fd2feeb
    ldr      r1, [sl]                 @ 020DED50 00109ae5
    mov      r6, r0                   @ 020DED54 0060a0e1
    ldr      r1, [r1, #0x1c]          @ 020DED58 1c1091e5
    add      r0, r1, #0x2500          @ 020DED5C 250c81e2
    ldrsh    r0, [r0, #0x12]          @ 020DED60 f201d0e1
    cmp      r0, r6                   @ 020DED64 060050e1
    beq      loc_020DED8C             @ 020DED68 0700000a
    add      r0, r1, r6, lsl #4       @ 020DED6C 060281e0
    ldrsh    r0, [r0, #0x88]          @ 020DED70 f808d0e1
    mov      r1, #2                   @ 020DED74 0210a0e3
    bl       sub_02090830             @ 020DED78 acc6feeb
    ldr      r0, [sl]                 @ 020DED7C 00009ae5
    ldr      r0, [r0, #0x1c]          @ 020DED80 1c0090e5
    add      r0, r0, #0x2500          @ 020DED84 250c80e2
    strh     r6, [r0, #0x12]          @ 020DED88 b261c0e1
loc_020DED8C:
    bl       sub_020931C0             @ 020DED8C 0bd1feeb
    cmp      r5, #0                   @ 020DED90 000055e3
    beq      loc_020DEDDC             @ 020DED94 1000000a
    mov      r1, fp                   @ 020DED98 0b10a0e1
    mov      r0, #3                   @ 020DED9C 0300a0e3
    mov      r2, #0                   @ 020DEDA0 0020a0e3
    mov      r3, #0xa                 @ 020DEDA4 0a30a0e3
    bl       sub_020797EC             @ 020DEDA8 8f6afeeb
    mov      r0, fp                   @ 020DEDAC 0b00a0e1
    bl       thunk_020930A8           @ 020DEDB0 bcd0feeb
    mov      r0, fp                   @ 020DEDB4 0b00a0e1

@ ======================================================================
@ sub_020DEDB8  [thumb]  addr=0x020DEDB8 size=0x1D4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020797EC, thunk_020930A8, sub_0208C1D4, sub_020DFD58, sub_02092F8C, sub_020930F4, sub_020DF2E8, sub_02079920 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020DEDB8:
    .thumb
    push     {r0, r2, lr}             @ 020DEDB8 05b5
    .hword   0xEBFE              @ 020DEDBA
    .word    0xE59A0000          @ 020DEDBC
    .word    0xE28DD0C0          @ 020DEDC0
    .word    0xE590001C          @ 020DEDC4
    .word    0xE2800C25          @ 020DEDC8
    .word    0xE1D011F0          @ 020DEDCC
    .word    0xE2811001          @ 020DEDD0
    .word    0xE1C011B0          @ 020DEDD4
    .word    0xE8BD8FF8          @ 020DEDD8
    .arm
loc_020DEDDC:
    cmp      r4, #0                   @ 020DEDDC 000054e3
    beq      loc_020DEE24             @ 020DEDE0 0f00000a
    mov      r1, fp                   @ 020DEDE4 0b10a0e1
    mov      r0, #3                   @ 020DEDE8 0300a0e3
    mov      r2, #0                   @ 020DEDEC 0020a0e3
    mov      r3, #0xa                 @ 020DEDF0 0a30a0e3
    bl       sub_020797EC             @ 020DEDF4 7c6afeeb
    mov      r0, fp                   @ 020DEDF8 0b00a0e1
    bl       thunk_020930A8           @ 020DEDFC a9d0feeb
    mov      r0, #2                   @ 020DEE00 0200a0e3
    bl       sub_0208C1D4             @ 020DEE04 f2b4feeb
    ldr      r0, [sl]                 @ 020DEE08 00009ae5
    mov      r1, #0x1f8               @ 020DEE0C 7e1fa0e3
    ldr      r0, [r0, #0x1c]          @ 020DEE10 1c0090e5
    add      sp, sp, #0xc0            @ 020DEE14 c0d08de2
    add      r0, r0, #0x2500          @ 020DEE18 250c80e2
    strh     r1, [r0, #0x10]          @ 020DEE1C b011c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEE20 f88fbde8
loc_020DEE24:
    cmp      r7, #0                   @ 020DEE24 000057e3
    addeq    sp, sp, #0xc0            @ 020DEE28 c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEE2C f88fbd08
    ldr      r0, [sl]                 @ 020DEE30 00009ae5
    ldr      r0, [r0, #0x1c]          @ 020DEE34 1c0090e5
    add      r0, r0, #0x2500          @ 020DEE38 250c80e2
    ldrsh    r1, [r0, #0x20]          @ 020DEE3C f012d0e1
    eor      r1, r1, #1               @ 020DEE40 011021e2
    strh     r1, [r0, #0x20]          @ 020DEE44 b012c0e1
    ldr      r0, [sl]                 @ 020DEE48 00009ae5
    ldr      r0, [r0, #0x1c]          @ 020DEE4C 1c0090e5
    add      r0, r0, #0x2500          @ 020DEE50 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DEE54 f002d0e1
    bl       sub_020DFD58             @ 020DEE58 be0300eb
    mvn      r0, #0                   @ 020DEE5C 0000e0e3
    bl       sub_02092F8C             @ 020DEE60 49d0feeb
    bl       sub_020930F4             @ 020DEE64 a2d0feeb
    cmp      r0, #0                   @ 020DEE68 000050e3
    addeq    sp, sp, #0xc0            @ 020DEE6C c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEE70 f88fbd08
    ldr      r0, [sl]                 @ 020DEE74 00009ae5
    ldr      r0, [r0, #0x1c]          @ 020DEE78 1c0090e5
    add      r0, r0, #0x2500          @ 020DEE7C 250c80e2
    ldrsh    r0, [r0, #0x20]          @ 020DEE80 f002d0e1
    cmp      r0, #0                   @ 020DEE84 000050e3
    mov      r0, #4                   @ 020DEE88 0400a0e3
    beq      loc_020DEEB4             @ 020DEE8C 0800000a
    mov      r2, r8                   @ 020DEE90 0820a0e1
    mov      r1, #1                   @ 020DEE94 0110a0e3
    bl       sub_020DF2E8             @ 020DEE98 120100eb
    .thumb
loc_020DEE9C:
    asrs     r0, r1, #0x20            @ 020DEE9C 0810
    b        loc_020DF1E2             @ 020DEE9E a0e1
    .word    0xE1A02008          @ 020DEEA0
    .word    0xE3A00005          @ 020DEEA4
    .word    0xEB00010E          @ 020DEEA8
    .word    0xE28DD0C0          @ 020DEEAC
    .hword   0x8FF8              @ 020DEEB0
loc_020DEEB2:
    pop.w    {r3, ip}                 @ 020DEEB2 bde80810
    b        loc_020DF1FA             @ 020DEEB6 a0e1
    .arm
    mov      r2, r8                   @ 020DEEB8 0820a0e1
    bl       sub_020DF2E8             @ 020DEEBC 090100eb
    mov      r2, r8                   @ 020DEEC0 0820a0e1
    mov      r0, #5                   @ 020DEEC4 0500a0e3
    mov      r1, #1                   @ 020DEEC8 0110a0e3
    bl       sub_020DF2E8             @ 020DEECC 050100eb
    add      sp, sp, #0xc0            @ 020DEED0 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEED4 f88fbde8
loc_020DEED8:
    mov      r0, r4                   @ 020DEED8 0400a0e1
    bl       sub_02079920             @ 020DEEDC 8f6afeeb
    cmp      r0, #0                   @ 020DEEE0 000050e3
    addeq    sp, sp, #0xc0            @ 020DEEE4 c0d08d02
    .thumb
    ldrh     r0, [r7, #0x3e]          @ 020DEEE8 f88f
    lsrs     r5, r7, #2               @ 020DEEEA bd08
    movs     r4, r0                   @ 020DEEEC 0400
    b        loc_020DF232             @ 020DEEEE a0e1
    .word    0xE1A01004          @ 020DEEF0
    .word    0xE1A02004          @ 020DEEF4
    .word    0xEB0000FA          @ 020DEEF8
    .word    0xE1A01004          @ 020DEEFC
    .word    0xE1A02004          @ 020DEF00
    .word    0xE1A0000B          @ 020DEF04
    .word    0xEB0000F6          @ 020DEF08
    .word    0xEBFEC0F9          @ 020DEF0C
    .word    0xEBFED009          @ 020DEF10
    .word    0xE5990000          @ 020DEF14
    .word    0xE3A010C8          @ 020DEF18
    .word    0xE590001C          @ 020DEF1C
    .word    0xE28DD0C0          @ 020DEF20
    .word    0xE2800C25          @ 020DEF24
    .word    0xE1C011B0          @ 020DEF28
    .word    0xE8BD8FF8          @ 020DEF2C
    .arm
loc_020DEF30:
    mov      r0, r4                   @ 020DEF30 0400a0e1
    bl       sub_02079920             @ 020DEF34 796afeeb
    cmp      r0, #0                   @ 020DEF38 000050e3
    addeq    sp, sp, #0xc0            @ 020DEF3C c0d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEF40 f88fbd08
    mov      r0, r4                   @ 020DEF44 0400a0e1
    mov      r1, r4                   @ 020DEF48 0410a0e1
    mov      r2, r4                   @ 020DEF4C 0420a0e1
    bl       sub_020DF2E8             @ 020DEF50 e40000eb
    mov      r1, r4                   @ 020DEF54 0410a0e1
    mov      r2, r4                   @ 020DEF58 0420a0e1
    mov      r0, fp                   @ 020DEF5C 0b00a0e1
    bl       sub_020DF2E8             @ 020DEF60 e00000eb
    bl       sub_0208F2F8             @ 020DEF64 e3c0feeb
    bl       thunk_02092F3C           @ 020DEF68 f3cffeeb
    ldr      r0, [sb]                 @ 020DEF6C 000099e5
    mov      r1, #0x190               @ 020DEF70 191ea0e3
    ldr      r0, [r0, #0x1c]          @ 020DEF74 1c0090e5
    add      r0, r0, #0x2500          @ 020DEF78 250c80e2
    strh     r1, [r0, #0x10]          @ 020DEF7C b011c0e1
loc_020DEF80:
    add      sp, sp, #0xc0            @ 020DEF80 c0d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020DEF84 f88fbde8
    .word    0x0000011E          @ 020DEF88

@ ======================================================================
@ sub_020DEF8C  [arm]  addr=0x020DEF8C size=0x2C0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DEF8C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020DEF8C f0472de9
    sub      sp, sp, #0x30            @ 020DEF90 30d04de2
    .thumb
loc_020DEF94:
    asrs     r4, r4, #0xa             @ 020DEF94 a412
    b        loc_020DEAD8             @ 020DEF96 9fe5
    .word    0xE1A05000          @ 020DEF98
    .word    0xE5910000          @ 020DEF9C
loc_020DEFA0:
    subs     r5, r2, #7               @ 020DEFA0 d51f
    b        loc_020DF6E6             @ 020DEFA2 a0e3
    .word    0xE3A02004          @ 020DEFA4
    .word    0xEBFD25C7          @ 020DEFA8
loc_020DEFAC:
    ands     r0, r0                   @ 020DEFAC 0040
    b        loc_020DF312             @ 020DEFAE b0e1
    .word    0x0A000000          @ 020DEFB0
    .word    0xEBFE6C57          @ 020DEFB4
    .word    0xE59F7284          @ 020DEFB8
    .word    0xE3A06000          @ 020DEFBC
    .word    0xE1A00004          @ 020DEFC0
    .word    0xE1A01006          @ 020DEFC4
    .hword   0x4000              @ 020DEFC8
loc_020DEFCA:
    b        loc_020DEADC             @ 020DEFCA 87e5
    .word    0xE3A02FD5          @ 020DEFCC
    .word    0xEBFCA3EC          @ 020DEFD0
    .word    0xE5971000          @ 020DEFD4
    .word    0xE3A04068          @ 020DEFD8
    .word    0xE1A00004          @ 020DEFDC
    .word    0xE58152D8          @ 020DEFE0
    .word    0xEBFEA44F          @ 020DEFE4
    .word    0xE58D6000          @ 020DEFE8
    .word    0xE3A0A003          @ 020DEFEC
    .word    0xE58D6004          @ 020DEFF0
    .word    0xE1A00006          @ 020DEFF4
    .word    0xE1A0100A          @ 020DEFF8
    .word    0xE1A02004          @ 020DEFFC
    .word    0xE1A03006          @ 020DF000
    .word    0xE58D6008          @ 020DF004
    .word    0xEBFEA28E          @ 020DF008
    .word    0xE3A0500F          @ 020DF00C
    .word    0xE88D0060          @ 020DF010
    .word    0xE3A08001          @ 020DF014
    .word    0xE1A00008          @ 020DF018
    .word    0xE1A0100A          @ 020DF01C
    .word    0xE1A02004          @ 020DF020
    .word    0xE1A03006          @ 020DF024
    .word    0xE58D6008          @ 020DF028
    .word    0xEBFEA285          @ 020DF02C
    .word    0xE1A00004          @ 020DF030
    .word    0xEBFEA470          @ 020DF034
    .word    0xE3A04902          @ 020DF038
    .word    0xE58D4000          @ 020DF03C
    .word    0xE3A00004          @ 020DF040
    .word    0xE1A01008          @ 020DF044
    .word    0xE1A02005          @ 020DF048
    .word    0xE1A03008          @ 020DF04C
    .word    0xEBFEAF0E          @ 020DF050
    .word    0xE5971000          @ 020DF054
    .word    0xE3A09006          @ 020DF058
    .word    0xE58102DC          @ 020DF05C
    .word    0xE58D4000          @ 020DF060
    .word    0xE1A00009          @ 020DF064
    .word    0xE3A010F1          @ 020DF068
    .word    0xE1A02005          @ 020DF06C
    .word    0xE1A03008          @ 020DF070
    .word    0xEBFEAF05          @ 020DF074
    .word    0xE5972000          @ 020DF078
    .word    0xE1A01009          @ 020DF07C
    .word    0xE58202E0          @ 020DF080
    .word    0xE5972000          @ 020DF084
    .word    0xE1A00006          @ 020DF088
    .word    0xE2822FB9          @ 020DF08C
    .word    0xEBFFADBB          @ 020DF090
    .word    0xE3A00061          @ 020DF094
    .word    0xE58D000C          @ 020DF098
    .word    0xE3A00020          @ 020DF09C
    .word    0xE1A02008          @ 020DF0A0
    .word    0xE59F819C          @ 020DF0A4
    .word    0xE5CDA025          @ 020DF0A8
    .word    0xE58D6010          @ 020DF0AC
    .word    0xE58D6014          @ 020DF0B0
    .word    0xE5CD0024          @ 020DF0B4
    .word    0xE58D6000          @ 020DF0B8
    .word    0xE28D400C          @ 020DF0BC
    .word    0xE58D4004          @ 020DF0C0
    .word    0xE5970000          @ 020DF0C4
    .word    0xE1A01008          @ 020DF0C8
    .word    0xE2800FB9          @ 020DF0CC
    .word    0xE1A03005          @ 020DF0D0
    .word    0xEBFFADBE          @ 020DF0D4
    .word    0xE3A0A0A8          @ 020DF0D8
    .word    0xE58D9010          @ 020DF0DC
    .hword   0xA014              @ 020DF0E0
loc_020DF0E2:
    b        loc_020DEC00             @ 020DF0E2 8de5
    .word    0xE58D6000          @ 020DF0E4
    .word    0xE58D4004          @ 020DF0E8
    .word    0xE5970000          @ 020DF0EC
    .word    0xE1A02006          @ 020DF0F0
    .word    0xE1A03005          @ 020DF0F4
    .word    0xE2800FBA          @ 020DF0F8
    .word    0xE28A1C0B          @ 020DF0FC
    .word    0xEBFFADB3          @ 020DF100
    .word    0xE5970000          @ 020DF104
    .word    0xE1A01006          @ 020DF108
    .word    0xE2800FBA          @ 020DF10C
    .word    0xEBFFAE13          @ 020DF110
    .word    0xE58DA014          @ 020DF114
    .word    0xE3A00046          @ 020DF118
    .word    0xE58D0010          @ 020DF11C
    .word    0xE58D6000          @ 020DF120
    .word    0xE58D4004          @ 020DF124
    .word    0xE5970000          @ 020DF128
    .word    0xE28A1C0B          @ 020DF12C
    .word    0xE2800FBB          @ 020DF130
    .word    0xE1A02006          @ 020DF134
    .word    0xE1A03005          @ 020DF138
    .word    0xEBFFADA4          @ 020DF13C
    .word    0xE5970000          @ 020DF140
    .word    0xE1A01006          @ 020DF144
    .word    0xE2800FBB          @ 020DF148
    .word    0xEBFFAE04          @ 020DF14C
    .word    0xE2881006          @ 020DF150
    .word    0xE58DA014          @ 020DF154
    .word    0xE3A09C01          @ 020DF158
    .word    0xE58D9010          @ 020DF15C
    .word    0xE58D6000          @ 020DF160
    .word    0xE58D4004          @ 020DF164
    .word    0xE5970000          @ 020DF168
    .word    0xE1A02006          @ 020DF16C
    .word    0xE2800E2F          @ 020DF170
    .word    0xE1A03005          @ 020DF174
    .word    0xEBFFAD95          @ 020DF178
    .word    0xE5970000          @ 020DF17C
    .word    0xE1A01006          @ 020DF180
    .word    0xE2800E2F          @ 020DF184
    .word    0xEBFFADF5          @ 020DF188
    .word    0xE58D9010          @ 020DF18C
    .word    0xE58DA014          @ 020DF190
    .word    0xE58D6000          @ 020DF194
    .word    0xE58D4004          @ 020DF198
    .word    0xE5970000          @ 020DF19C
    .word    0xE3A08EBB          @ 020DF1A0
    .word    0xE2800FBD          @ 020DF1A4
    .word    0xE1A01008          @ 020DF1A8
    .word    0xE1A02006          @ 020DF1AC
    .word    0xE1A03005          @ 020DF1B0
    .word    0xEBFFAD86          @ 020DF1B4
    .word    0xE5970000          @ 020DF1B8
    .word    0xE1A01006          @ 020DF1BC
    .word    0xE2800FBD          @ 020DF1C0
    .word    0xEBFFADE6          @ 020DF1C4
    .word    0xE58D9010          @ 020DF1C8
    .word    0xE58DA014          @ 020DF1CC
    .word    0xE58D6000          @ 020DF1D0
    .word    0xE58D4004          @ 020DF1D4
    .word    0xE5970000          @ 020DF1D8
    .word    0xE2881001          @ 020DF1DC
    .hword   0x0FBE              @ 020DF1E0
loc_020DF1E2:
    b        loc_020DF6E6             @ 020DF1E2 80e2
    .word    0xE1A02006          @ 020DF1E4
    .word    0xE1A03005          @ 020DF1E8
    .word    0xEBFFAD78          @ 020DF1EC
    .word    0xE5970000          @ 020DF1F0
    .word    0xE1A01006          @ 020DF1F4
    .hword   0x0FBE              @ 020DF1F8
loc_020DF1FA:
    b        loc_020DF6FE             @ 020DF1FA 80e2
    .word    0xEBFFADD8          @ 020DF1FC
    .word    0xE58D9010          @ 020DF200
    .hword   0xA014              @ 020DF204
loc_020DF206:
    b        loc_020DED24             @ 020DF206 8de5
    .word    0xE58D6000          @ 020DF208
    .word    0xE58D4004          @ 020DF20C
    .word    0xE5970000          @ 020DF210
    .word    0xE1A02006          @ 020DF214
    .word    0xE1A03005          @ 020DF218
    .word    0xE2800FBF          @ 020DF21C
    .hword   0x1002              @ 020DF220
loc_020DF222:
    b        loc_020DF736             @ 020DF222 88e2
    .word    0xEBFFAD6A          @ 020DF224
    .word    0xE5970000          @ 020DF228
    .hword   0x1006              @ 020DF22C
loc_020DF22E:
    b        loc_020DF572             @ 020DF22E a0e1
    .hword   0x0FBF              @ 020DF230
loc_020DF232:
    b        loc_020DF736             @ 020DF232 80e2
    .word    0xEBFFADCA          @ 020DF234
    .word    0xE28DD030          @ 020DF238
    .word    0xE8BD87F0          @ 020DF23C
    .word    0x02173614          @ 020DF240
    .word    0x0223B3B0          @ 020DF244
    .word    0x00000BA9          @ 020DF248

@ ======================================================================
@ sub_020DF24C  [arm]  addr=0x020DF24C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF24C:
    .arm
    push     {r4, r5, r6, lr}         @ 020DF24C 70402de9
    mov      r6, #0                   @ 020DF250 0060a0e3
    ldr      r4, [pc, #0x80]          @ 020DF254 80409fe5
    mov      r5, r6                   @ 020DF258 0650a0e1

@ ======================================================================
@ sub_020DF25C  [arm]  addr=0x020DF25C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208AFC0, sub_020DF25C, sub_020CA888, alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020DF25C:
    .arm
    ldr      r0, [r4]                 @ 020DF25C 000094e5
    add      r0, r0, r6, lsl #2       @ 020DF260 060180e0
    ldr      r0, [r0, #0x2dc]         @ 020DF264 dc0290e5
    cmp      r0, #0                   @ 020DF268 000050e3
    beq      loc_020DF280             @ 020DF26C 0300000a
    bl       sub_0208AFC0             @ 020DF270 52affeeb
    ldr      r0, [r4]                 @ 020DF274 000094e5
    .thumb
loc_020DF278:
    lsls     r6, r0, #4               @ 020DF278 0601
    b        loc_020DF37E             @ 020DF27A 80e0
    .word    0xE58052DC          @ 020DF27C
    .arm
loc_020DF280:
    add      r0, r6, #1               @ 020DF280 010086e2
    lsl      r0, r0, #0x10            @ 020DF284 0008a0e1
    asr      r6, r0, #0x10            @ 020DF288 4068a0e1
    cmp      r6, #2                   @ 020DF28C 020056e3
    blt      sub_020DF25C             @ 020DF290 f1ffffba
    ldr      r4, [pc, #0x40]          @ 020DF294 40409fe5
    mov      r0, #0                   @ 020DF298 0000a0e3
    ldr      r2, [r4]                 @ 020DF29C 002094e5
    mov      r1, #6                   @ 020DF2A0 0610a0e3
    add      r2, r2, #0x2e4           @ 020DF2A4 b92f82e2
    bl       sub_020CA888             @ 020DF2A8 76adffeb
    ldr      r4, [r4]                 @ 020DF2AC 004094e5
    cmp      r4, #0                   @ 020DF2B0 000054e3
    beq      loc_020DF2BC             @ 020DF2B4 0000000a
    bl       alloc_count_dec          @ 020DF2B8 9c6bfeeb
loc_020DF2BC:
    ldr      r0, [pc, #0x1c]          @ 020DF2BC 1c009fe5
    mov      r1, r4                   @ 020DF2C0 0410a0e1
    ldr      r0, [r0]                 @ 020DF2C4 000090e5
    bl       heap_free                @ 020DF2C8 0b25fdeb
    ldr      r0, [pc, #8]             @ 020DF2CC 08009fe5
    mov      r1, #0                   @ 020DF2D0 0010a0e3
    str      r1, [r0]                 @ 020DF2D4 001080e5
    pop      {r4, r5, r6, pc}         @ 020DF2D8 7080bde8
    .word    0x0223B3B0          @ 020DF2DC
    .word    0x02173614          @ 020DF2E0

@ ======================================================================
@ thunk_020DF2E4  [arm]  addr=0x020DF2E4 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020DF2E4:
    .arm
    bx       lr                       @ 020DF2E4 1eff2fe1

@ ======================================================================
@ sub_020DF2E8  [arm]  addr=0x020DF2E8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA964, sub_020CA930
@   - Called from 5 known site(s)
@ ======================================================================
sub_020DF2E8:
    .arm
    push     {r4, r5, r6, lr}         @ 020DF2E8 70402de9
    ldr      r4, [pc, #0x2c]          @ 020DF2EC 2c409fe5
    add      r5, r0, #1               @ 020DF2F0 015080e2
    ldr      r0, [r4]                 @ 020DF2F4 000094e5
    mov      r6, r2                   @ 020DF2F8 0260a0e1
    add      r0, r0, #0x2e4           @ 020DF2FC b90f80e2
    add      r0, r0, r5, lsl #2       @ 020DF300 050180e0
    bl       sub_020CA964             @ 020DF304 96adffeb
    ldr      r0, [r4]                 @ 020DF308 000094e5
    mov      r1, r6                   @ 020DF30C 0610a0e1
    add      r0, r0, #0x2e4           @ 020DF310 b90f80e2
    add      r0, r0, r5, lsl #2       @ 020DF314 050180e0
    bl       sub_020CA930             @ 020DF318 84adffeb
    pop      {r4, r5, r6, pc}         @ 020DF31C 7080bde8
    .word    0x0223B3B0          @ 020DF320

@ ======================================================================
@ sub_020DF324  [arm]  addr=0x020DF324 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA8C8, sub_020CA7D4
@   - Called from 3 known site(s)
@ ======================================================================
sub_020DF324:
    .arm
    push     {r4, r5, r6, lr}         @ 020DF324 70402de9
    sub      sp, sp, #0x40            @ 020DF328 40d04de2
    ldr      lr, [pc, #0x78]          @ 020DF32C 78e09fe5 | ptr 0x02143D30
    mov      r5, r0                   @ 020DF330 0050a0e1
    ldm      lr!, {r0, r1, r2, r3}    @ 020DF334 0f00bee8
    add      ip, sp, #8               @ 020DF338 08c08de2
    mov      r4, ip                   @ 020DF33C 0c40a0e1
    stm      ip!, {r0, r1, r2, r3}    @ 020DF340 0f00ace8
    ldr      r6, [pc, #0x64]          @ 020DF344 64609fe5
    ldr      r1, [lr]                 @ 020DF348 00109ee5
    ldr      r0, [r6]                 @ 020DF34C 000096e5
    str      r1, [ip]                 @ 020DF350 00108ce5
    add      r0, r0, #0x2e4           @ 020DF354 b90f80e2
    bl       sub_020CA8C8             @ 020DF358 5aadffeb
    mov      r1, #0                   @ 020DF35C 0010a0e3
    mov      r0, #0x61                @ 020DF360 6100a0e3
    str      r0, [sp, #0x1c]          @ 020DF364 1c008de5
    mov      r0, #0x20                @ 020DF368 2000a0e3
    strb     r0, [sp, #0x34]          @ 020DF36C 3400cde5
    mov      r0, #3                   @ 020DF370 0300a0e3
    strb     r0, [sp, #0x35]          @ 020DF374 3500cde5
    str      r1, [sp, #0x20]          @ 020DF378 20108de5
    str      r1, [sp, #0x24]          @ 020DF37C 24108de5
    add      r0, sp, #0x1c            @ 020DF380 1c008de2
    str      r1, [sp]                 @ 020DF384 00108de5
    str      r0, [sp, #4]             @ 020DF388 04008de5
    ldr      r0, [r6]                 @ 020DF38C 000096e5
    ldr      r1, [r4, r5, lsl #2]     @ 020DF390 051194e7
    add      r0, r0, #0x2e4           @ 020DF394 b90f80e2
    mov      r2, #1                   @ 020DF398 0120a0e3
    mov      r3, #0xf                 @ 020DF39C 0f30a0e3
    bl       sub_020CA7D4             @ 020DF3A0 0badffeb
    add      sp, sp, #0x40            @ 020DF3A4 40d08de2
    pop      {r4, r5, r6, pc}         @ 020DF3A8 7080bde8
    .word    0x02143D30          @ 020DF3AC
    .word    0x0223B3B0          @ 020DF3B0

@ ======================================================================
@ format_020DF3B4  [arm]  addr=0x020DF3B4 size=0xBC  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_020DF470, sub_02098EC0
@   - Called from 0 known site(s)
@ ======================================================================
format_020DF3B4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020DF3B4 78402de9
    sub      sp, sp, #0x54            @ 020DF3B8 54d04de2
    ldr      r4, [pc, #0x94]          @ 020DF3BC 94409fe5
    mov      r6, r1                   @ 020DF3C0 0160a0e1
    ldr      r1, [r4]                 @ 020DF3C4 001094e5
    mov      r5, r2                   @ 020DF3C8 0250a0e1
    bl       format_020DF470          @ 020DF3CC 270000eb
    ldr      r1, [r4]                 @ 020DF3D0 001094e5
    mov      r0, r6                   @ 020DF3D4 0600a0e1
    add      r1, r1, #0xf0            @ 020DF3D8 f01081e2
    bl       format_020DF470          @ 020DF3DC 230000eb
    ldr      r1, [r4]                 @ 020DF3E0 001094e5
    mov      r0, r5                   @ 020DF3E4 0500a0e1
    add      r1, r1, #0x12c           @ 020DF3E8 4b1f81e2
    bl       format_020DF470          @ 020DF3EC 1f0000eb
    mov      r0, #0                   @ 020DF3F0 0000a0e3
    mov      r2, #1                   @ 020DF3F4 0120a0e3
    ldr      r1, [r4]                 @ 020DF3F8 001094e5
    str      r0, [sp, #8]             @ 020DF3FC 08008de5
    str      r0, [sp, #0xc]           @ 020DF400 0c008de5
    sub      r0, r0, #1               @ 020DF404 010040e2
    str      r0, [sp, #0x10]          @ 020DF408 10008de5
    add      r0, r1, #0x2d0           @ 020DF40C 2d0e81e2
    str      r0, [sp, #0x2c]          @ 020DF410 2c008de5
    add      r0, r1, #0xf0            @ 020DF414 f00081e2
    str      r0, [sp]                 @ 020DF418 00008de5
    add      r0, r1, #0x12c           @ 020DF41C 4b0f81e2
    str      r0, [sp, #4]             @ 020DF420 04008de5
    mov      r0, #2                   @ 020DF424 0200a0e3
    strb     r0, [sp, #0x14]          @ 020DF428 1400cde5
    mov      r0, #3                   @ 020DF42C 0300a0e3
    strb     r0, [sp, #0x15]          @ 020DF430 1500cde5
    mov      r0, #4                   @ 020DF434 0400a0e3
    strb     r0, [sp, #0x16]          @ 020DF438 1600cde5
    add      r0, sp, #8               @ 020DF43C 08008de2
    str      r2, [sp, #0x1c]          @ 020DF440 1c208de5
    str      r2, [sp, #0x30]          @ 020DF444 30208de5
    add      r2, sp, #0               @ 020DF448 00208de2
    bl       sub_02098EC0             @ 020DF44C 9be6feeb
    .thumb
loc_020DF450:
    beq      loc_020DF4FC             @ 020DF450 54d0
    b        thunk_020DF970           @ 020DF452 8de2
    .word    0xE8BD8078          @ 020DF454
    .word    0x0223B3B0          @ 020DF458
    .word    0xE59F0008          @ 020DF45C
    .word    0xE5900000          @ 020DF460
    .word    0xE59002D0          @ 020DF464
    .word    0xE12FFF1E          @ 020DF468
    .word    0x0223B3B0          @ 020DF46C

@ ======================================================================
@ format_020DF470  [arm]  addr=0x020DF470 size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: msg_load_pack, msg_get_string, strcpy, msg_free_slot
@   - Called from 1 known site(s)
@ ======================================================================
format_020DF470:
    .arm
    push     {r4, r5, r6, lr}         @ 020DF470 70402de9
    mov      r4, #0                   @ 020DF474 0040a0e3
    mov      r6, r0                   @ 020DF478 0060a0e1
    mov      r5, r1                   @ 020DF47C 0150a0e1
    mov      r0, r4                   @ 020DF480 0400a0e1
    mov      r3, r4                   @ 020DF484 0430a0e1
    mov      r1, #1                   @ 020DF488 0110a0e3
    mov      r2, #6                   @ 020DF48C 0620a0e3
    bl       msg_load_pack            @ 020DF490 7018ffeb
    mov      r0, r4                   @ 020DF494 0400a0e1
    mov      r1, r6                   @ 020DF498 0610a0e1
    bl       msg_get_string           @ 020DF49C f218ffeb
    mov      r1, r0                   @ 020DF4A0 0010a0e1
    mov      r0, r5                   @ 020DF4A4 0500a0e1
    bl       strcpy                   @ 020DF4A8 e3edfceb
    mov      r0, r4                   @ 020DF4AC 0400a0e1
    bl       msg_free_slot            @ 020DF4B0 d818ffeb
    pop      {r4, r5, r6, pc}         @ 020DF4B4 7080bde8

