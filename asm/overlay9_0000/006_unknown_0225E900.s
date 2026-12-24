@ FILE 006_unknown_0225E900.s  addr=0x0225E900-0x022613A4  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0225E900  [arm]  addr=0x0225E900 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225E900:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225E900 10009fe5
    ldr      r0, [r0]                 @ 0225E904 000090e5
    cmp      r0, #0                   @ 0225E908 000050e3
    ldrne    r0, [r0, #0x1c]          @ 0225E90C 1c009015
    moveq    r0, #0                   @ 0225E910 0000a003
    bx       lr                       @ 0225E914 1eff2fe1
    .word    0x02263EA4          @ 0225E918

@ ======================================================================
@ sub_0225E91C  [arm]  addr=0x0225E91C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E91C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225E91C 14009fe5
    ldr      r1, [r0]                 @ 0225E920 001090e5
    cmp      r1, #0                   @ 0225E924 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225E928 1c009115
    orrne    r0, r0, #4               @ 0225E92C 04008013
    strne    r0, [r1, #0x1c]          @ 0225E930 1c008115
    bx       lr                       @ 0225E934 1eff2fe1
    .word    0x02263EA4          @ 0225E938

@ ======================================================================
@ sub_0225E93C  [arm]  addr=0x0225E93C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E93C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225E93C 14009fe5
    ldr      r1, [r0]                 @ 0225E940 001090e5
    cmp      r1, #0                   @ 0225E944 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225E948 1c009115
    orrne    r0, r0, #1               @ 0225E94C 01008013
    strne    r0, [r1, #0x1c]          @ 0225E950 1c008115
    bx       lr                       @ 0225E954 1eff2fe1
    .word    0x02263EA4          @ 0225E958

@ ======================================================================
@ sub_0225E95C  [arm]  addr=0x0225E95C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E95C:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225E95C 14009fe5
    ldr      r1, [r0]                 @ 0225E960 001090e5
    cmp      r1, #0                   @ 0225E964 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225E968 1c009115
    orrne    r0, r0, #2               @ 0225E96C 02008013
    strne    r0, [r1, #0x1c]          @ 0225E970 1c008115
    bx       lr                       @ 0225E974 1eff2fe1
    .word    0x02263EA4          @ 0225E978

@ ======================================================================
@ sub_0225E97C  [arm]  addr=0x0225E97C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E97C:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225E97C 10009fe5
    ldr      r0, [r0]                 @ 0225E980 000090e5
    cmp      r0, #0                   @ 0225E984 000050e3
    moveq    r0, #1                   @ 0225E988 0100a003
    movne    r0, #0                   @ 0225E98C 0000a013
    bx       lr                       @ 0225E990 1eff2fe1
    .word    0x02263EA4          @ 0225E994

@ ======================================================================
@ sub_0225E998  [arm]  addr=0x0225E998 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225E998:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225E998 10009fe5
    ldr      r0, [r0]                 @ 0225E99C 000090e5
    cmp      r0, #0                   @ 0225E9A0 000050e3
    ldrne    r0, [r0, #0x50]          @ 0225E9A4 50009015
    moveq    r0, #0                   @ 0225E9A8 0000a003
    bx       lr                       @ 0225E9AC 1eff2fe1
    .word    0x02263EA4          @ 0225E9B0

@ ======================================================================
@ sub_0225E9B4  [arm]  addr=0x0225E9B4 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225E9B4:
    .arm
    ldr      r1, [pc, #0x28]          @ 0225E9B4 28109fe5
    ldr      r2, [r1]                 @ 0225E9B8 002091e5
    cmp      r2, #0                   @ 0225E9BC 000052e3
    bxeq     lr                       @ 0225E9C0 1eff2f01
    ldr      r1, [r2, #0x54]          @ 0225E9C4 541092e5
    cmp      r0, r1                   @ 0225E9C8 010050e1
    movge    r0, r1                   @ 0225E9CC 0100a0a1
    bge      loc_0225E9DC             @ 0225E9D0 010000aa
    cmp      r0, #0                   @ 0225E9D4 000050e3
    movle    r0, #0                   @ 0225E9D8 0000a0d3
loc_0225E9DC:
    str      r0, [r2, #0x50]          @ 0225E9DC 500082e5
    bx       lr                       @ 0225E9E0 1eff2fe1
    .word    0x02263EA4          @ 0225E9E4

@ ======================================================================
@ sub_0225E9E8  [arm]  addr=0x0225E9E8 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225E9E8:
    .arm
    ldr      r1, [pc, #0x34]          @ 0225E9E8 34109fe5
    ldr      r2, [r1]                 @ 0225E9EC 002091e5
    cmp      r2, #0                   @ 0225E9F0 000052e3
    bxeq     lr                       @ 0225E9F4 1eff2f01
    str      r0, [r2, #0x60]          @ 0225E9F8 600082e5
    ldr      r2, [r1]                 @ 0225E9FC 002091e5
    ldr      r1, [r2, #0x64]          @ 0225EA00 641092e5
    ldr      r0, [r2, #0x60]          @ 0225EA04 600092e5
    cmp      r0, r1                   @ 0225EA08 010050e1
    strge    r1, [r2, #0x60]          @ 0225EA0C 601082a5
    bxge     lr                       @ 0225EA10 1eff2fa1
    cmp      r0, #0                   @ 0225EA14 000050e3
    movle    r0, #0                   @ 0225EA18 0000a0d3
    strle    r0, [r2, #0x60]          @ 0225EA1C 600082d5
    bx       lr                       @ 0225EA20 1eff2fe1
    .word    0x02263EA4          @ 0225EA24

@ ======================================================================
@ sub_0225EA28  [arm]  addr=0x0225EA28 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EA28:
    .arm
    ldr      r1, [pc, #0x3c]          @ 0225EA28 3c109fe5
    ldr      r3, [r1]                 @ 0225EA2C 003091e5
    cmp      r3, #0                   @ 0225EA30 000053e3
    bxeq     lr                       @ 0225EA34 1eff2f01
    ldr      r2, [r3, #0x60]          @ 0225EA38 602093e5
    add      r0, r2, r0               @ 0225EA3C 000082e0
    str      r0, [r3, #0x60]          @ 0225EA40 600083e5
    ldr      r2, [r1]                 @ 0225EA44 002091e5
    ldr      r1, [r2, #0x64]          @ 0225EA48 641092e5
    ldr      r0, [r2, #0x60]          @ 0225EA4C 600092e5
    cmp      r0, r1                   @ 0225EA50 010050e1
    strge    r1, [r2, #0x60]          @ 0225EA54 601082a5
    bxge     lr                       @ 0225EA58 1eff2fa1
    cmp      r0, #0                   @ 0225EA5C 000050e3
    movle    r0, #0                   @ 0225EA60 0000a0d3
    strle    r0, [r2, #0x60]          @ 0225EA64 600082d5
    bx       lr                       @ 0225EA68 1eff2fe1
    .word    0x02263EA4          @ 0225EA6C

@ ======================================================================
@ thunk_0225EA70  [arm]  addr=0x0225EA70 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0225EA70:
    .arm
    ldr      ip, [pc, #4]             @ 0225EA70 04c09fe5 | func pointer
    rsb      r0, r0, #0               @ 0225EA74 000060e2
    bx       ip                       @ 0225EA78 1cff2fe1
    .word    0x0225EA28          @ 0225EA7C | func pointer -> sub_0225EA28

@ ======================================================================
@ sub_0225EA80  [arm]  addr=0x0225EA80 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225EA28
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225EA80:
    .arm
    push     {r3, lr}                 @ 0225EA80 08402de9
    ldr      r0, [pc, #0x18]          @ 0225EA84 18009fe5
    ldr      r0, [r0]                 @ 0225EA88 000090e5
    cmp      r0, #0                   @ 0225EA8C 000050e3
    popeq    {r3, pc}                 @ 0225EA90 0880bd08
    ldr      r0, [r0, #0x6c]          @ 0225EA94 6c0090e5
    rsb      r0, r0, #0               @ 0225EA98 000060e2
    bl       sub_0225EA28             @ 0225EA9C e1ffffeb
    pop      {r3, pc}                 @ 0225EAA0 0880bde8
    .word    0x02263EA4          @ 0225EAA4

@ ======================================================================
@ sub_0225EAA8  [arm]  addr=0x0225EAA8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225E9E8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225EAA8:
    .arm
    push     {r3, lr}                 @ 0225EAA8 08402de9
    ldr      r0, [pc, #0x14]          @ 0225EAAC 14009fe5
    ldr      r0, [r0]                 @ 0225EAB0 000090e5
    cmp      r0, #0                   @ 0225EAB4 000050e3
    popeq    {r3, pc}                 @ 0225EAB8 0880bd08
    ldr      r0, [pc, #8]             @ 0225EABC 08009fe5
    bl       sub_0225E9E8             @ 0225EAC0 c8ffffeb
    pop      {r3, pc}                 @ 0225EAC4 0880bde8
    .word    0x02263EA4          @ 0225EAC8
    .word    0x0000270F          @ 0225EACC

@ ======================================================================
@ sub_0225EAD0  [arm]  addr=0x0225EAD0 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EAD0:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225EAD0 14009fe5
    ldr      r1, [r0]                 @ 0225EAD4 001090e5
    cmp      r1, #0                   @ 0225EAD8 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225EADC 1c009115
    orrne    r0, r0, #0x20            @ 0225EAE0 20008013
    strne    r0, [r1, #0x1c]          @ 0225EAE4 1c008115
    bx       lr                       @ 0225EAE8 1eff2fe1
    .word    0x02263EA4          @ 0225EAEC

@ ======================================================================
@ sub_0225EAF0  [arm]  addr=0x0225EAF0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EAF0:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225EAF0 10009fe5
    ldr      r0, [r0]                 @ 0225EAF4 000090e5
    cmp      r0, #0                   @ 0225EAF8 000050e3
    ldrne    r0, [r0, #0x60]          @ 0225EAFC 60009015
    moveq    r0, #0                   @ 0225EB00 0000a003
    bx       lr                       @ 0225EB04 1eff2fe1
    .word    0x02263EA4          @ 0225EB08

@ ======================================================================
@ sub_0225EB0C  [arm]  addr=0x0225EB0C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EB0C:
    .arm
    push     {r3, lr}                 @ 0225EB0C 08402de9
    ldr      r1, [pc, #0x30]          @ 0225EB10 30109fe5
    ldr      r1, [r1]                 @ 0225EB14 001091e5
    cmp      r1, #0                   @ 0225EB18 000051e3
    popeq    {r3, pc}                 @ 0225EB1C 0880bd08
    cmp      r0, #0                   @ 0225EB20 000050e3
    bne      loc_0225EB38             @ 0225EB24 0300001a
    ldr      r0, [r1, #0x38]          @ 0225EB28 380091e5
    mov      r1, #2                   @ 0225EB2C 0210a0e3
    bl       obj_flags_clear          @ 0225EB30 5d99f8eb
    pop      {r3, pc}                 @ 0225EB34 0880bde8
loc_0225EB38:
    ldr      r0, [r1, #0x3c]          @ 0225EB38 3c0091e5
    mov      r1, #2                   @ 0225EB3C 0210a0e3
    bl       obj_flags_clear          @ 0225EB40 5999f8eb
    pop      {r3, pc}                 @ 0225EB44 0880bde8
    .word    0x02263EA4          @ 0225EB48

@ ======================================================================
@ sub_0225EB4C  [arm]  addr=0x0225EB4C size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EB4C:
    .arm
    push     {r3, lr}                 @ 0225EB4C 08402de9
    ldr      r1, [pc, #0x30]          @ 0225EB50 30109fe5
    ldr      r1, [r1]                 @ 0225EB54 001091e5
    cmp      r1, #0                   @ 0225EB58 000051e3
    popeq    {r3, pc}                 @ 0225EB5C 0880bd08
    cmp      r0, #0                   @ 0225EB60 000050e3
    bne      loc_0225EB78             @ 0225EB64 0300001a
    ldr      r0, [r1, #0x38]          @ 0225EB68 380091e5
    mov      r1, #2                   @ 0225EB6C 0210a0e3
    bl       obj_flags_set            @ 0225EB70 4399f8eb
    pop      {r3, pc}                 @ 0225EB74 0880bde8
loc_0225EB78:
    ldr      r0, [r1, #0x3c]          @ 0225EB78 3c0091e5
    mov      r1, #2                   @ 0225EB7C 0210a0e3
    bl       obj_flags_set            @ 0225EB80 3f99f8eb
    pop      {r3, pc}                 @ 0225EB84 0880bde8
    .word    0x02263EA4          @ 0225EB88

@ ======================================================================
@ sub_0225EB8C  [arm]  addr=0x0225EB8C size=0x88  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EB8C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225EB8C f84f2de9
    ldr      r4, [pc, #0x114]         @ 0225EB90 14419fe5
    ldr      r0, [r4]                 @ 0225EB94 000094e5
    cmp      r0, #0                   @ 0225EB98 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225EB9C f88fbd18
    ldr      r0, [pc, #0x108]         @ 0225EBA0 08019fe5 | func pointer
    mov      r1, #0x200               @ 0225EBA4 021ca0e3
    bl       task_create              @ 0225EBA8 1f69f8eb
    ldr      r1, [pc, #0x100]         @ 0225EBAC 00119fe5 | func pointer
    mov      r8, #0                   @ 0225EBB0 0080a0e3
    str      r1, [r0, #0x10]          @ 0225EBB4 101080e5
    strh     r8, [r0, #0x20]          @ 0225EBB8 b082c0e1
    sub      r1, r8, #1               @ 0225EBBC 011048e2
    strh     r1, [r0, #0x22]          @ 0225EBC0 b212c0e1
    str      r8, [r0, #0x1c]          @ 0225EBC4 1c8080e5
    str      r1, [r0, #0x28]          @ 0225EBC8 281080e5
    str      r1, [r0, #0x2c]          @ 0225EBCC 2c1080e5
    strh     r8, [r0, #0x24]          @ 0225EBD0 b482c0e1
    str      r8, [r0, #0x7c]          @ 0225EBD4 7c8080e5
    str      r8, [r0, #0x34]          @ 0225EBD8 348080e5
    ldr      r7, [pc, #0xd4]          @ 0225EBDC d4709fe5 | ptr 0x02263860
    str      r0, [r4]                 @ 0225EBE0 000084e5
    ldr      r0, [r7, #0x10]          @ 0225EBE4 100097e5
    cmp      r0, #2                   @ 0225EBE8 020050e3
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225EBEC f88fbdc8
    mov      r1, #0xc                 @ 0225EBF0 0c10a0e3
    ldr      r6, [pc, #0xc0]          @ 0225EBF4 c0609fe5 | ptr 0x022637D2
    ldr      r5, [pc, #0xc0]          @ 0225EBF8 c0509fe5 | ptr 0x022637DE
    ldr      r4, [pc, #0xc0]          @ 0225EBFC c0409fe5 | ptr 0x022637CC
    ldr      lr, [pc, #0xc0]          @ 0225EC00 c0e09fe5 | ptr 0x02263814
    ldr      ip, [pc, #0xc0]          @ 0225EC04 c0c09fe5 | ptr 0x022637EA
    ldr      r3, [pc, #0xc0]          @ 0225EC08 c0309fe5 | ptr 0x02263834
    mov      r0, r1                   @ 0225EC0C 0100a0e1
    mov      r2, #0x14                @ 0225EC10 1420a0e3

@ ======================================================================
@ sub_0225EC14  [arm]  addr=0x0225EC14 size=0xC0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225EC14
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EC14:
    .arm
    mla      sb, r8, r2, r7           @ 0225EC14 987229e0
    ldr      sl, [sb, #4]             @ 0225EC18 04a099e5
    add      r8, r8, #1               @ 0225EC1C 018088e2
    cmp      sl, #0                   @ 0225EC20 00005ae3
    ldreq    sl, [sb, #0x10]          @ 0225EC24 10a09905
    mlaeq    fp, sl, r1, r6           @ 0225EC28 9a612b00
    streq    fp, [sb, #0x10]          @ 0225EC2C 10b08905
    ldr      sl, [sb, #4]             @ 0225EC30 04a099e5
    cmp      sl, #1                   @ 0225EC34 01005ae3
    ldreq    sl, [sb, #0x10]          @ 0225EC38 10a09905
    mlaeq    fp, sl, r0, r5           @ 0225EC3C 9a502b00
    streq    fp, [sb, #0x10]          @ 0225EC40 10b08905
    ldr      sl, [sb, #4]             @ 0225EC44 04a099e5
    cmp      sl, #2                   @ 0225EC48 02005ae3
    ldreq    fp, [sb, #0x10]          @ 0225EC4C 10b09905
    moveq    sl, #6                   @ 0225EC50 06a0a003
    mlaeq    sl, fp, sl, r4           @ 0225EC54 9b4a2a00
    streq    sl, [sb, #0x10]          @ 0225EC58 10a08905
    ldr      sl, [sb, #4]             @ 0225EC5C 04a099e5
    cmp      sl, #3                   @ 0225EC60 03005ae3
    ldreq    sl, [sb, #0x10]          @ 0225EC64 10a09905
    addeq    sl, lr, sl, lsl #4       @ 0225EC68 0aa28e00
    streq    sl, [sb, #0x10]          @ 0225EC6C 10a08905
    ldr      sl, [sb, #4]             @ 0225EC70 04a099e5
    cmp      sl, #4                   @ 0225EC74 04005ae3
    ldreq    fp, [sb, #0x10]          @ 0225EC78 10b09905
    moveq    sl, #0x12                @ 0225EC7C 12a0a003
    mlaeq    sl, fp, sl, ip           @ 0225EC80 9bca2a00
    streq    sl, [sb, #0x10]          @ 0225EC84 10a08905
    ldr      sl, [sb, #4]             @ 0225EC88 04a099e5
    cmp      sl, #5                   @ 0225EC8C 05005ae3
    ldreq    fp, [sb, #0x10]          @ 0225EC90 10b09905
    moveq    sl, #0x16                @ 0225EC94 16a0a003
    mlaeq    sl, fp, sl, r3           @ 0225EC98 9b3a2a00
    streq    sl, [sb, #0x10]          @ 0225EC9C 10a08905
    cmp      r8, #8                   @ 0225ECA0 080058e3
    blt      sub_0225EC14             @ 0225ECA4 daffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0225ECA8 f88fbde8
    .word    0x02263EA8          @ 0225ECAC
    .word    0x0225ECD4          @ 0225ECB0 | func pointer -> sub_0225ECD4
    .word    0x0225EE34          @ 0225ECB4 | func pointer -> sub_0225EE34
    .word    0x02263860          @ 0225ECB8
    .word    0x022637D2          @ 0225ECBC
    .word    0x022637DE          @ 0225ECC0
    .word    0x022637CC          @ 0225ECC4
    .word    0x02263814          @ 0225ECC8
    .word    0x022637EA          @ 0225ECCC
    .word    0x02263834          @ 0225ECD0

@ ======================================================================
@ sub_0225ECD4  [arm]  addr=0x0225ECD4 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022565A0, sub_022530A4, sub_0225EE54, sub_02257520
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225ECD4:
    .arm
    push     {r3, r4, r5, lr}         @ 0225ECD4 38402de9
    bl       task_get_current         @ 0225ECD8 1869f8eb
    mov      r4, r0                   @ 0225ECDC 0040a0e1
    ldr      r0, [r4, #0x34]          @ 0225ECE0 340094e5
    add      r0, r0, #1               @ 0225ECE4 010080e2
    str      r0, [r4, #0x34]          @ 0225ECE8 340084e5
    ldrsh    r0, [r4, #0x24]          @ 0225ECEC f402d4e1
    cmp      r0, #0                   @ 0225ECF0 000050e3
    beq      loc_0225ED0C             @ 0225ECF4 0400000a
    sub      r0, r0, #1               @ 0225ECF8 010040e2
    strh     r0, [r4, #0x24]          @ 0225ECFC b402c4e1
    ldrsh    r0, [r4, #0x24]          @ 0225ED00 f402d4e1
    cmp      r0, #0                   @ 0225ED04 000050e3
    popne    {r3, r4, r5, pc}         @ 0225ED08 3880bd18
loc_0225ED0C:
    ldrsh    r1, [r4, #0x20]          @ 0225ED0C f012d4e1
    ldr      r0, [pc, #0x114]         @ 0225ED10 14019fe5
    cmp      r1, r0                   @ 0225ED14 000051e1
    beq      loc_0225ED24             @ 0225ED18 0100000a
    cmp      r1, #0x190               @ 0225ED1C 190e51e3
    bne      loc_0225ED40             @ 0225ED20 0600001a
loc_0225ED24:
    ldr      r0, [r4, #0x1c]          @ 0225ED24 1c0094e5
    tst      r0, #1                   @ 0225ED28 010010e3
    movne    r0, #0xc8                @ 0225ED2C c800a013
    strhne   r0, [r4, #0x22]          @ 0225ED30 b202c411
    ldrne    r0, [r4, #0x1c]          @ 0225ED34 1c009415
    bicne    r0, r0, #1               @ 0225ED38 0100c013
    strne    r0, [r4, #0x1c]          @ 0225ED3C 1c008415
loc_0225ED40:
    ldrsh    r1, [r4, #0x22]          @ 0225ED40 f212d4e1
    mvn      r0, #0                   @ 0225ED44 0000e0e3
    cmp      r1, r0                   @ 0225ED48 000051e1
    strhne   r1, [r4, #0x20]          @ 0225ED4C b012c411
    strhne   r0, [r4, #0x22]          @ 0225ED50 b202c411
    ldrsh    r2, [r4, #0x20]          @ 0225ED54 f022d4e1
    cmp      r2, #0x190               @ 0225ED58 190e52e3
    bgt      loc_0225ED84             @ 0225ED5C 080000ca
    bge      loc_0225EDF0             @ 0225ED60 220000aa
    cmp      r2, #0                   @ 0225ED64 000052e3
    bgt      loc_0225ED74             @ 0225ED68 010000ca
    beq      loc_0225EDBC             @ 0225ED6C 1200000a
    pop      {r3, r4, r5, pc}         @ 0225ED70 3880bde8
loc_0225ED74:
    cmp      r2, #0xc8                @ 0225ED74 c80052e3
    moveq    r0, #0x190               @ 0225ED78 190ea003
    strheq   r0, [r4, #0x22]          @ 0225ED7C b202c401
    pop      {r3, r4, r5, pc}         @ 0225ED80 3880bde8
loc_0225ED84:
    cmp      r2, #0x258               @ 0225ED84 960f52e3
    bgt      loc_0225ED94             @ 0225ED88 010000ca
    beq      loc_0225EDFC             @ 0225ED8C 1a00000a
    pop      {r3, r4, r5, pc}         @ 0225ED90 3880bde8
loc_0225ED94:
    ldr      r1, [pc, #0x94]          @ 0225ED94 94109fe5
    cmp      r2, r1                   @ 0225ED98 010052e1
    popgt    {r3, r4, r5, pc}         @ 0225ED9C 3880bdc8
    sub      r0, r1, #1               @ 0225EDA0 010041e2
    cmp      r2, r0                   @ 0225EDA4 000052e1
    poplt    {r3, r4, r5, pc}         @ 0225EDA8 3880bdb8
    popeq    {r3, r4, r5, pc}         @ 0225EDAC 3880bd08
    cmp      r2, r1                   @ 0225EDB0 010052e1
    beq      loc_0225EE20             @ 0225EDB4 1900000a
    pop      {r3, r4, r5, pc}         @ 0225EDB8 3880bde8
loc_0225EDBC:
    mov      r0, #0x20                @ 0225EDBC 2000a0e3
    bl       sub_022565A0             @ 0225EDC0 f6ddffeb
    str      r0, [r4, #0x38]          @ 0225EDC4 380084e5
    mov      r0, #0x9b                @ 0225EDC8 9b00a0e3
    mov      r5, #0x20000000          @ 0225EDCC 0252a0e3
    bl       sub_020AD0DC             @ 0225EDD0 c138f9eb
    cmp      r0, #0                   @ 0225EDD4 000050e3
    orrne    r5, r5, #0x40000000      @ 0225EDD8 01518513
    mov      r0, r5                   @ 0225EDDC 0500a0e1
    bl       sub_022530A4             @ 0225EDE0 afd0ffeb
    ldr      r0, [pc, #0x40]          @ 0225EDE4 40009fe5
    strh     r0, [r4, #0x22]          @ 0225EDE8 b202c4e1
    pop      {r3, r4, r5, pc}         @ 0225EDEC 3880bde8
loc_0225EDF0:
    mov      r0, r4                   @ 0225EDF0 0400a0e1
    bl       sub_0225EE54             @ 0225EDF4 160000eb
    pop      {r3, r4, r5, pc}         @ 0225EDF8 3880bde8
loc_0225EDFC:
    bl       sub_02257520             @ 0225EDFC c7e1ffeb
    cmp      r0, #0                   @ 0225EE00 000050e3
    popeq    {r3, r4, r5, pc}         @ 0225EE04 3880bd08
    ldr      r1, [r4, #0x1c]          @ 0225EE08 1c1094e5
    mov      r0, #0x190               @ 0225EE0C 190ea0e3
    bic      r1, r1, #4               @ 0225EE10 0410c1e3
    str      r1, [r4, #0x1c]          @ 0225EE14 1c1084e5
    strh     r0, [r4, #0x22]          @ 0225EE18 b202c4e1
    pop      {r3, r4, r5, pc}         @ 0225EE1C 3880bde8
loc_0225EE20:
    mov      r0, r4                   @ 0225EE20 0400a0e1
    bl       sub_02079118             @ 0225EE24 bb68f8eb
    pop      {r3, r4, r5, pc}         @ 0225EE28 3880bde8
    .word    0x0000270F          @ 0225EE2C
    .word    0x00002710          @ 0225EE30

@ ======================================================================
@ sub_0225EE34  [arm]  addr=0x0225EE34 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225F0AC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225EE34:
    .arm
    push     {r3, lr}                 @ 0225EE34 08402de9
    bl       task_get_current         @ 0225EE38 c068f8eb
    bl       sub_0225F0AC             @ 0225EE3C 9a0000eb
    ldr      r0, [pc, #8]             @ 0225EE40 08009fe5
    mov      r1, #0                   @ 0225EE44 0010a0e3
    str      r1, [r0]                 @ 0225EE48 001080e5
    pop      {r3, pc}                 @ 0225EE4C 0880bde8
    .word    0x02263EA8          @ 0225EE50

@ ======================================================================
@ sub_0225EE54  [arm]  addr=0x0225EE54 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022538E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EE54:
    .arm
    push     {r4, lr}                 @ 0225EE54 10402de9
    mov      r4, r0                   @ 0225EE58 0040a0e1
    ldr      r0, [r4, #0x1c]          @ 0225EE5C 1c0094e5
    tst      r0, #4                   @ 0225EE60 040010e3
    popne    {r4, pc}                 @ 0225EE64 1080bd18
    bl       sub_022538E8             @ 0225EE68 9ed2ffeb
    cmp      r0, #0                   @ 0225EE6C 000050e3
    ldr      r0, [r4, #0x1c]          @ 0225EE70 1c0094e5
    orrne    r0, r0, #8               @ 0225EE74 08008013
    biceq    r0, r0, #8               @ 0225EE78 0800c003
    str      r0, [r4, #0x1c]          @ 0225EE7C 1c0084e5
    ldr      r0, [r4, #0x2c]          @ 0225EE80 2c0094e5
    add      r0, r0, #1               @ 0225EE84 010080e2
    cmp      r0, #6                   @ 0225EE88 060050e3
    addls    pc, pc, r0, lsl #2       @ 0225EE8C 00f18f90
    pop      {r4, pc}                 @ 0225EE90 1080bde8
    .word    0xE8BD8010          @ 0225EE94
    .word    0xEA00000A          @ 0225EE98
    .word    0xEA000006          @ 0225EE9C
    .word    0xEA000002          @ 0225EEA0
    .word    0xEA00000A          @ 0225EEA4
    .word    0xEA00000C          @ 0225EEA8
    .word    0xEA00000E          @ 0225EEAC
    .word    0xE1A00004          @ 0225EEB0
    .word    0xEB00011E          @ 0225EEB4
    .word    0xE8BD8010          @ 0225EEB8
    .word    0xE1A00004          @ 0225EEBC
    .word    0xEB000191          @ 0225EEC0
    .word    0xE8BD8010          @ 0225EEC4
    .word    0xE1A00004          @ 0225EEC8
    .word    0xEB000239          @ 0225EECC
    .word    0xE8BD8010          @ 0225EED0
    .word    0xE1A00004          @ 0225EED4
    .word    0xEB0002CF          @ 0225EED8
    .word    0xE8BD8010          @ 0225EEDC
    .word    0xE1A00004          @ 0225EEE0
    .word    0xEB00043C          @ 0225EEE4
    .word    0xE8BD8010          @ 0225EEE8
    .word    0xE1A00004          @ 0225EEEC
    .word    0xEB000585          @ 0225EEF0
    .word    0xE8BD8010          @ 0225EEF4

@ ======================================================================
@ sub_0225EEF8  [arm]  addr=0x0225EEF8 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225EEF8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0225EEF8 f0412de9
    sub      sp, sp, #0x28            @ 0225EEFC 28d04de2
    ldr      r0, [pc, #0xb0]          @ 0225EF00 b0009fe5
    ldr      r4, [r0]                 @ 0225EF04 004090e5
    cmp      r4, #0                   @ 0225EF08 000054e3
    addeq    sp, sp, #0x28            @ 0225EF0C 28d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0225EF10 f081bd08
    ldr      r0, [r4, #0x1c]          @ 0225EF14 1c0094e5
    tst      r0, #0x10                @ 0225EF18 100010e3
    addne    sp, sp, #0x28            @ 0225EF1C 28d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 0225EF20 f081bd18
    ldr      r1, [pc, #0x90]          @ 0225EF24 90109fe5
    mov      r2, #0x21                @ 0225EF28 2120a0e3
    mov      r0, #9                   @ 0225EF2C 0900a0e3
    mov      r5, #0                   @ 0225EF30 0050a0e3
    str      r2, [sp, #4]             @ 0225EF34 04208de5
    ldr      r7, [pc, #0x80]          @ 0225EF38 80709fe5
    strb     r0, [sp, #0x1c]          @ 0225EF3C 1c00cde5
    mov      r6, #2                   @ 0225EF40 0260a0e3
    add      r8, sp, #4               @ 0225EF44 04808de2
    str      r1, [sp, #8]             @ 0225EF48 08108de5
    str      r1, [sp, #0xc]           @ 0225EF4C 0c108de5
    mov      r0, r7                   @ 0225EF50 0700a0e1
    mov      r1, r6                   @ 0225EF54 0610a0e1
    mov      r2, r5                   @ 0225EF58 0520a0e1
    mov      r3, r5                   @ 0225EF5C 0530a0e1
    str      r8, [sp]                 @ 0225EF60 00808de5
    bl       obj_create               @ 0225EF64 9096f8eb
    str      r0, [r4, #0x80]          @ 0225EF68 800084e5
    mov      r1, r6                   @ 0225EF6C 0610a0e1
    mov      r2, r5                   @ 0225EF70 0520a0e1
    mov      r3, r5                   @ 0225EF74 0530a0e1
    str      r8, [sp]                 @ 0225EF78 00808de5
    add      r0, r7, #0x11            @ 0225EF7C 110087e2
    bl       obj_create               @ 0225EF80 8996f8eb
    str      r0, [r4, #0x94]          @ 0225EF84 940084e5
    mov      r1, r6                   @ 0225EF88 0610a0e1
    mov      r2, r5                   @ 0225EF8C 0520a0e1
    str      r8, [sp]                 @ 0225EF90 00808de5
    mov      r3, r5                   @ 0225EF94 0530a0e1
    sub      r0, r7, #0xb             @ 0225EF98 0b0047e2
    bl       obj_create               @ 0225EF9C 8296f8eb
    str      r0, [r4, #0x84]          @ 0225EFA0 840084e5
    ldr      r0, [r4, #0x1c]          @ 0225EFA4 1c0094e5
    orr      r0, r0, #0x10            @ 0225EFA8 100080e3
    str      r0, [r4, #0x1c]          @ 0225EFAC 1c0084e5
    add      sp, sp, #0x28            @ 0225EFB0 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0225EFB4 f081bde8
    .word    0x02263EA8          @ 0225EFB8
    .word    0x000003E7          @ 0225EFBC
    .word    0x000009AE          @ 0225EFC0

@ ======================================================================
@ sub_0225EFC4  [arm]  addr=0x0225EFC4 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02260920, thunk_0226090C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225EFC4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0225EFC4 f8402de9
    sub      sp, sp, #0x28            @ 0225EFC8 28d04de2
    ldr      r0, [pc, #0xcc]          @ 0225EFCC cc009fe5
    ldr      r4, [r0]                 @ 0225EFD0 004090e5
    cmp      r4, #0                   @ 0225EFD4 000054e3
    addeq    sp, sp, #0x28            @ 0225EFD8 28d08d02
    popeq    {r3, r4, r5, r6, r7, pc} @ 0225EFDC f880bd08
    ldr      r0, [r4, #0x1c]          @ 0225EFE0 1c0094e5
    tst      r0, #0x20                @ 0225EFE4 200010e3
    addne    sp, sp, #0x28            @ 0225EFE8 28d08d12
    popne    {r3, r4, r5, r6, r7, pc} @ 0225EFEC f880bd18
    ldr      r2, [pc, #0xac]          @ 0225EFF0 ac209fe5
    mov      r3, #0x21                @ 0225EFF4 2130a0e3
    mov      r1, #9                   @ 0225EFF8 0910a0e3
    mov      r0, #5                   @ 0225EFFC 0500a0e3
    str      r3, [sp, #4]             @ 0225F000 04308de5
    str      r2, [sp, #8]             @ 0225F004 08208de5
    str      r2, [sp, #0xc]           @ 0225F008 0c208de5
    strb     r1, [sp, #0x1c]          @ 0225F00C 1c10cde5
    bl       sub_02260920             @ 0225F010 420600eb
    bl       thunk_0226090C           @ 0225F014 3c0600eb
    mov      r5, #0                   @ 0225F018 0050a0e3
    add      r7, sp, #4               @ 0225F01C 04708de2
    str      r7, [sp]                 @ 0225F020 00708de5
    ldr      r0, [r0, #0x10]          @ 0225F024 100090e5
    mov      r6, #2                   @ 0225F028 0260a0e3
    ldrsh    r0, [r0, #0x14]          @ 0225F02C f401d0e1
    mov      r1, r6                   @ 0225F030 0610a0e1
    mov      r2, r5                   @ 0225F034 0520a0e1
    mov      r3, r5                   @ 0225F038 0530a0e1
    bl       obj_create               @ 0225F03C 5a96f8eb
    str      r0, [r4, #0x90]          @ 0225F040 900084e5
    ldr      r0, [pc, #0x5c]          @ 0225F044 5c009fe5
    str      r7, [sp]                 @ 0225F048 00708de5
    mov      r1, r6                   @ 0225F04C 0610a0e1
    mov      r2, r5                   @ 0225F050 0520a0e1
    mov      r3, r5                   @ 0225F054 0530a0e1
    bl       obj_create               @ 0225F058 5396f8eb
    str      r0, [r4, #0x8c]          @ 0225F05C 8c0084e5
    mov      r0, #3                   @ 0225F060 0300a0e3
    bl       sub_02260920             @ 0225F064 2d0600eb
    bl       thunk_0226090C           @ 0225F068 270600eb
    str      r7, [sp]                 @ 0225F06C 00708de5
    ldr      r0, [r0, #0x10]          @ 0225F070 100090e5
    mov      r1, r6                   @ 0225F074 0610a0e1
    ldrsh    r0, [r0, #0xe]           @ 0225F078 fe00d0e1
    mov      r2, r5                   @ 0225F07C 0520a0e1
    mov      r3, r5                   @ 0225F080 0530a0e1
    bl       obj_create               @ 0225F084 4896f8eb
    str      r0, [r4, #0x88]          @ 0225F088 880084e5
    ldr      r0, [r4, #0x1c]          @ 0225F08C 1c0094e5
    orr      r0, r0, #0x20            @ 0225F090 200080e3
    str      r0, [r4, #0x1c]          @ 0225F094 1c0084e5
    add      sp, sp, #0x28            @ 0225F098 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0225F09C f880bde8
    .word    0x02263EA8          @ 0225F0A0
    .word    0x000003E7          @ 0225F0A4
    .word    0x000009AA          @ 0225F0A8

@ ======================================================================
@ sub_0225F0AC  [arm]  addr=0x0225F0AC size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225F0AC:
    .arm
    push     {r4, lr}                 @ 0225F0AC 10402de9
    ldr      r0, [pc, #0x8c]          @ 0225F0B0 8c009fe5
    ldr      r4, [r0]                 @ 0225F0B4 004090e5
    cmp      r4, #0                   @ 0225F0B8 000054e3
    popeq    {r4, pc}                 @ 0225F0BC 1080bd08
    ldr      r0, [r4, #0x1c]          @ 0225F0C0 1c0094e5
    tst      r0, #0x10                @ 0225F0C4 100010e3
    beq      loc_0225F100             @ 0225F0C8 0c00000a
    ldr      r0, [r4, #0x80]          @ 0225F0CC 800094e5
    bl       obj_destroy              @ 0225F0D0 3397f8eb
    ldr      r0, [r4, #0x94]          @ 0225F0D4 940094e5
    bl       obj_destroy              @ 0225F0D8 3197f8eb
    ldr      r0, [r4, #0x84]          @ 0225F0DC 840094e5
    bl       obj_destroy              @ 0225F0E0 2f97f8eb
    mvn      r0, #0                   @ 0225F0E4 0000e0e3
    str      r0, [r4, #0x80]          @ 0225F0E8 800084e5
    str      r0, [r4, #0x94]          @ 0225F0EC 940084e5
    str      r0, [r4, #0x84]          @ 0225F0F0 840084e5
    ldr      r0, [r4, #0x1c]          @ 0225F0F4 1c0094e5
    bic      r0, r0, #0x10            @ 0225F0F8 1000c0e3
    str      r0, [r4, #0x1c]          @ 0225F0FC 1c0084e5
loc_0225F100:
    ldr      r0, [r4, #0x1c]          @ 0225F100 1c0094e5
    tst      r0, #0x20                @ 0225F104 200010e3
    popeq    {r4, pc}                 @ 0225F108 1080bd08
    ldr      r0, [r4, #0x88]          @ 0225F10C 880094e5
    bl       obj_destroy              @ 0225F110 2397f8eb
    ldr      r0, [r4, #0x8c]          @ 0225F114 8c0094e5
    bl       obj_destroy              @ 0225F118 2197f8eb
    ldr      r0, [r4, #0x90]          @ 0225F11C 900094e5
    bl       obj_destroy              @ 0225F120 1f97f8eb
    mvn      r0, #0                   @ 0225F124 0000e0e3
    str      r0, [r4, #0x88]          @ 0225F128 880084e5
    str      r0, [r4, #0x8c]          @ 0225F12C 8c0084e5
    str      r0, [r4, #0x90]          @ 0225F130 900084e5
    ldr      r0, [r4, #0x1c]          @ 0225F134 1c0094e5
    bic      r0, r0, #0x20            @ 0225F138 2000c0e3
    str      r0, [r4, #0x1c]          @ 0225F13C 1c0084e5
    pop      {r4, pc}                 @ 0225F140 1080bde8
    .word    0x02263EA8          @ 0225F144

@ ======================================================================
@ sub_0225F148  [arm]  addr=0x0225F148 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F148:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225F148 14009fe5
    ldr      r1, [r0]                 @ 0225F14C 001090e5
    cmp      r1, #0                   @ 0225F150 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225F154 1c009115
    orrne    r0, r0, #1               @ 0225F158 01008013
    strne    r0, [r1, #0x1c]          @ 0225F15C 1c008115
    bx       lr                       @ 0225F160 1eff2fe1
    .word    0x02263EA8          @ 0225F164

@ ======================================================================
@ sub_0225F168  [arm]  addr=0x0225F168 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F168:
    .arm
    ldr      r0, [pc, #0x20]          @ 0225F168 20009fe5
    ldr      r0, [r0]                 @ 0225F16C 000090e5
    cmp      r0, #0                   @ 0225F170 000050e3
    moveq    r0, #0                   @ 0225F174 0000a003
    bxeq     lr                       @ 0225F178 1eff2f01
    ldrsh    r0, [r0, #0x20]          @ 0225F17C f002d0e1
    cmp      r0, #0x190               @ 0225F180 190e50e3
    moveq    r0, #1                   @ 0225F184 0100a003
    movne    r0, #0                   @ 0225F188 0000a013
    bx       lr                       @ 0225F18C 1eff2fe1
    .word    0x02263EA8          @ 0225F190

@ ======================================================================
@ sub_0225F194  [arm]  addr=0x0225F194 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225F194:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225F194 10009fe5
    ldr      r1, [r0]                 @ 0225F198 001090e5
    cmp      r1, #0                   @ 0225F19C 000051e3
    ldrne    r0, [pc, #8]             @ 0225F1A0 08009f15
    strhne   r0, [r1, #0x22]          @ 0225F1A4 b202c111
    bx       lr                       @ 0225F1A8 1eff2fe1
    .word    0x02263EA8          @ 0225F1AC
    .word    0x00002710          @ 0225F1B0

@ ======================================================================
@ sub_0225F1B4  [arm]  addr=0x0225F1B4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0225F1B4:
    .arm
    ldr      r0, [pc, #0x10]          @ 0225F1B4 10009fe5
    ldr      r0, [r0]                 @ 0225F1B8 000090e5
    cmp      r0, #0                   @ 0225F1BC 000050e3
    moveq    r0, #1                   @ 0225F1C0 0100a003
    movne    r0, #0                   @ 0225F1C4 0000a013
    bx       lr                       @ 0225F1C8 1eff2fe1
    .word    0x02263EA8          @ 0225F1CC

@ ======================================================================
@ sub_0225F1D0  [arm]  addr=0x0225F1D0 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0226090C, sub_022559D4, sub_022562E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F1D0:
    .arm
    push     {r3, r4, r5, lr}         @ 0225F1D0 38402de9
    ldr      r1, [pc, #0xac]          @ 0225F1D4 ac109fe5
    mov      r5, r0                   @ 0225F1D8 0050a0e1
    ldr      r4, [r1]                 @ 0225F1DC 004091e5
    cmp      r4, #0                   @ 0225F1E0 000054e3
    ldrne    r1, [r4, #0x28]          @ 0225F1E4 28109415
    cmpne    r1, r5                   @ 0225F1E8 05005111
    popeq    {r3, r4, r5, pc}         @ 0225F1EC 3880bd08
    bl       thunk_0226090C           @ 0225F1F0 c50500eb
    str      r5, [r4, #0x28]          @ 0225F1F4 285084e5
    ldr      r1, [r0, #4]             @ 0225F1F8 041090e5
    str      r1, [r4, #0x2c]          @ 0225F1FC 2c1084e5
    str      r0, [r4, #0x30]          @ 0225F200 300084e5
    cmp      r1, #5                   @ 0225F204 050051e3
    addls    pc, pc, r1, lsl #2       @ 0225F208 01f18f90
    b        loc_0225F26C             @ 0225F20C 160000ea
    .word    0xEA00000A          @ 0225F210
    .word    0xEA000006          @ 0225F214
    .word    0xEA000002          @ 0225F218
    .word    0xEA00000A          @ 0225F21C
    .word    0xEA00000C          @ 0225F220
    .word    0xEA00000E          @ 0225F224
    .word    0xE1A00004          @ 0225F228
    .word    0xEB000034          @ 0225F22C
    .word    0xEA00000D          @ 0225F230
    .word    0xE1A00004          @ 0225F234
    .word    0xEB0000A1          @ 0225F238
    .word    0xEA00000A          @ 0225F23C
    .word    0xE1A00004          @ 0225F240
    .word    0xEB000147          @ 0225F244
    .word    0xEA000007          @ 0225F248
    .word    0xE1A00004          @ 0225F24C
    .word    0xEB0001DE          @ 0225F250
    .word    0xEA000004          @ 0225F254
    .word    0xE1A00004          @ 0225F258
    .word    0xEB00034B          @ 0225F25C
    .word    0xEA000001          @ 0225F260
    .word    0xE1A00004          @ 0225F264
    .word    0xEB000489          @ 0225F268
loc_0225F26C:
    bl       sub_022559D4             @ 0225F26C d8d9ffeb
    mvn      r0, #0                   @ 0225F270 0000e0e3
    mov      r1, r0                   @ 0225F274 0010a0e1
    mov      r2, r0                   @ 0225F278 0020a0e1
    mov      r3, r0                   @ 0225F27C 0030a0e1
    bl       sub_022562E8             @ 0225F280 18dcffeb
    pop      {r3, r4, r5, pc}         @ 0225F284 3880bde8
    .word    0x02263EA8          @ 0225F288

@ ======================================================================
@ sub_0225F28C  [arm]  addr=0x0225F28C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225F310, sub_0225F4DC, sub_0225F77C, sub_0225F9F8, sub_0225FFA4, sub_022604B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F28C:
    .arm
    push     {r4, lr}                 @ 0225F28C 10402de9
    ldr      r4, [pc, #0x48]          @ 0225F290 48409fe5
    ldr      r0, [r4]                 @ 0225F294 000094e5
    cmp      r0, #0                   @ 0225F298 000050e3
    popeq    {r4, pc}                 @ 0225F29C 1080bd08
    bl       sub_0225F310             @ 0225F2A0 1a0000eb
    ldr      r0, [r4]                 @ 0225F2A4 000094e5
    bl       sub_0225F4DC             @ 0225F2A8 8b0000eb
    ldr      r0, [r4]                 @ 0225F2AC 000094e5
    bl       sub_0225F77C             @ 0225F2B0 310100eb
    ldr      r0, [r4]                 @ 0225F2B4 000094e5
    bl       sub_0225F9F8             @ 0225F2B8 ce0100eb
    ldr      r0, [r4]                 @ 0225F2BC 000094e5
    bl       sub_0225FFA4             @ 0225F2C0 370300eb
    ldr      r0, [r4]                 @ 0225F2C4 000094e5
    bl       sub_022604B4             @ 0225F2C8 790400eb
    ldr      r1, [r4]                 @ 0225F2CC 001094e5
    ldr      r0, [r1, #0x1c]          @ 0225F2D0 1c0091e5
    orr      r0, r0, #4               @ 0225F2D4 040080e3
    str      r0, [r1, #0x1c]          @ 0225F2D8 1c0081e5
    pop      {r4, pc}                 @ 0225F2DC 1080bde8
    .word    0x02263EA8          @ 0225F2E0

@ ======================================================================
@ sub_0225F2E4  [arm]  addr=0x0225F2E4 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F2E4:
    .arm
    ldr      r0, [pc, #0x14]          @ 0225F2E4 14009fe5
    ldr      r1, [r0]                 @ 0225F2E8 001090e5
    cmp      r1, #0                   @ 0225F2EC 000051e3
    ldrne    r0, [r1, #0x1c]          @ 0225F2F0 1c009115
    bicne    r0, r0, #4               @ 0225F2F4 0400c013
    strne    r0, [r1, #0x1c]          @ 0225F2F8 1c008115
    bx       lr                       @ 0225F2FC 1eff2fe1
    .word    0x02263EA8          @ 0225F300
    .word    0xE3A01000          @ 0225F304
    .word    0xE5801044          @ 0225F308
    .word    0xE12FFF1E          @ 0225F30C

@ ======================================================================
@ sub_0225F310  [arm]  addr=0x0225F310 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F310:
    .arm
    push     {r3, lr}                 @ 0225F310 08402de9
    ldr      r0, [r0, #0x80]          @ 0225F314 800090e5
    mvn      r2, #0                   @ 0225F318 0020e0e3
    cmp      r0, r2                   @ 0225F31C 020050e1
    popeq    {r3, pc}                 @ 0225F320 0880bd08
    add      r1, r2, #0x3e8           @ 0225F324 fa1f82e2
    add      r2, r2, #0x3e8           @ 0225F328 fa2f82e2
    bl       obj_set_position         @ 0225F32C cc96f8eb
    pop      {r3, pc}                 @ 0225F330 0880bde8

@ ======================================================================
@ sub_0225F334  [arm]  addr=0x0225F334 size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FAC, sub_022562E8, sub_022588F0, sub_02259898, sub_0225F458, sub_022582B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F334:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0225F334 f0432de9
    sub      sp, sp, #0x14            @ 0225F338 14d04de2
    mov      r8, r0                   @ 0225F33C 0080a0e1
    bl       thunk_0207B370           @ 0225F340 0a70f8eb
    cmp      r0, #0                   @ 0225F344 000050e3
    addeq    sp, sp, #0x14            @ 0225F348 14d08d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 0225F34C f083bd08
    ldr      r0, [r8, #0x1c]          @ 0225F350 1c0098e5
    tst      r0, #8                   @ 0225F354 080010e3
    addne    sp, sp, #0x14            @ 0225F358 14d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0225F35C f083bd18
    ldr      r1, [r8, #0x44]          @ 0225F360 441098e5
    ldr      r0, [r8, #0x34]          @ 0225F364 340098e5
    cmp      r1, r0                   @ 0225F368 000051e1
    addgt    sp, sp, #0x14            @ 0225F36C 14d08dc2
    popgt    {r4, r5, r6, r7, r8, sb, pc} @ 0225F370 f083bdc8
    mvn      r6, #0                   @ 0225F374 0060e0e3
    bl       touch_get_x              @ 0225F378 0c70f8eb
    mov      r5, r0                   @ 0225F37C 0050a0e1
    bl       touch_get_y              @ 0225F380 0e70f8eb
    mov      r4, r0                   @ 0225F384 0040a0e1
    add      r2, sp, #0x10            @ 0225F388 10208de2
    add      r3, sp, #0xc             @ 0225F38C 0c308de2
    mov      r0, r5                   @ 0225F390 0500a0e1
    mov      r1, r4                   @ 0225F394 0410a0e1
    bl       sub_02256FAC             @ 0225F398 03dfffeb
    cmp      r0, #0                   @ 0225F39C 000050e3
    beq      loc_0225F46C             @ 0225F3A0 3100000a
    ldr      r0, [r8, #0x80]          @ 0225F3A4 800098e5
    mov      r1, r5                   @ 0225F3A8 0510a0e1
    mov      r2, r4                   @ 0225F3AC 0420a0e1
    bl       obj_set_position         @ 0225F3B0 ab96f8eb
    mov      r6, #0                   @ 0225F3B4 0060a0e3
    ldr      r0, [r8, #0x80]          @ 0225F3B8 800098e5
    mov      r1, r6                   @ 0225F3BC 0610a0e1
    mov      r3, r6                   @ 0225F3C0 0630a0e1
    mov      r2, #1                   @ 0225F3C4 0120a0e3
    bl       sub_02084F14             @ 0225F3C8 d196f8eb
    ldr      r0, [sp, #0x10]          @ 0225F3CC 10009de5
    ldr      r1, [sp, #0xc]           @ 0225F3D0 0c109de5
    mov      r2, #0xd                 @ 0225F3D4 0d20a0e3
    mov      r3, r2                   @ 0225F3D8 0230a0e1
    sub      r0, r0, #6               @ 0225F3DC 060040e2
    sub      r1, r1, #6               @ 0225F3E0 061041e2
    bl       sub_022562E8             @ 0225F3E4 bfdbffeb
    bl       sub_022588F0             @ 0225F3E8 40e5ffeb
    mov      r7, #6                   @ 0225F3EC 0670a0e3
    mov      sb, #0x80                @ 0225F3F0 8090a0e3
    add      r5, sp, #4               @ 0225F3F4 04508de2
    add      r4, sp, #8               @ 0225F3F8 08408de2
loc_0225F3FC:
    str      r5, [sp]                 @ 0225F3FC 00508de5
    ldr      r0, [sp, #0x10]          @ 0225F400 10009de5
    ldr      r1, [sp, #0xc]           @ 0225F404 0c109de5
    mov      r2, r7                   @ 0225F408 0720a0e1
    mov      r3, r4                   @ 0225F40C 0430a0e1
    bl       sub_02259898             @ 0225F410 20e9ffeb
    ldr      r1, [sp, #8]             @ 0225F414 08109de5
    cmp      r1, #2                   @ 0225F418 020051e3
    blt      sub_0225F458             @ 0225F41C 0d0000ba
    cmp      r1, #0x1b                @ 0225F420 1b0051e3
    bge      sub_0225F458             @ 0225F424 0b0000aa
    ldr      r2, [sp, #4]             @ 0225F428 04209de5
    cmp      r2, #2                   @ 0225F42C 020052e3
    blt      sub_0225F458             @ 0225F430 080000ba
    cmp      r2, #0x14                @ 0225F434 140052e3
    bge      sub_0225F458             @ 0225F438 060000aa
    ldr      r0, [r8, #0x30]          @ 0225F43C 300098e5
    mov      r3, sb                   @ 0225F440 0930a0e1
    ldr      r0, [r0, #0x10]          @ 0225F444 100090e5
    ldrsh    r0, [r0]                 @ 0225F448 f000d0e1
    bl       sub_022582B0             @ 0225F44C 97e3ffeb
    cmp      r0, #0                   @ 0225F450 000050e3
    addne    r6, r6, #1               @ 0225F454 01608612

@ ======================================================================
@ sub_0225F458  [arm]  addr=0x0225F458 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225756C, sub_0225F48C, sub_022559BC, sub_0225C4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F458:
    .arm
    subs     r7, r7, #1               @ 0225F458 017057e2
    bpl      loc_0225F3FC             @ 0225F45C e6ffff5a
    cmp      r6, #0                   @ 0225F460 000056e3
    beq      loc_0225F46C             @ 0225F464 0000000a
    bl       sub_0225756C             @ 0225F468 3fe0ffeb
loc_0225F46C:
    cmp      r6, #0                   @ 0225F46C 000056e3
    blt      sub_0225F48C             @ 0225F470 050000ba
    ldr      r0, [pc, #0x44]          @ 0225F474 44009fe5
    bl       sub_022559BC             @ 0225F478 4fd9ffeb
    mov      r0, #3                   @ 0225F47C 0300a0e3
    mov      r1, #0x78                @ 0225F480 7810a0e3
    mov      r2, #0                   @ 0225F484 0020a0e3
    bl       sub_0225C4A4             @ 0225F488 05f4ffeb

@ ======================================================================
@ sub_0225F48C  [arm]  addr=0x0225F48C size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F48C:
    .arm
    ldr      r0, [r8, #0x1c]          @ 0225F48C 1c0098e5
    mov      r2, #0x258               @ 0225F490 962fa0e3
    orr      r1, r0, #4               @ 0225F494 041080e3
    ldr      r0, [r8, #0x30]          @ 0225F498 300098e5
    strh     r2, [r8, #0x22]          @ 0225F49C b222c8e1
    str      r1, [r8, #0x1c]          @ 0225F4A0 1c1088e5
    ldr      r0, [r0, #0x10]          @ 0225F4A4 100090e5
    ldr      r1, [r8, #0x34]          @ 0225F4A8 341098e5
    ldrsh    r0, [r0, #2]             @ 0225F4AC f200d0e1
    add      r0, r1, r0               @ 0225F4B0 000081e0
    str      r0, [r8, #0x44]          @ 0225F4B4 440088e5
    add      sp, sp, #0x14            @ 0225F4B8 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0225F4BC f083bde8
    .word    0x00100008          @ 0225F4C0
    .word    0xE3A01000          @ 0225F4C4
    .word    0xE5801040          @ 0225F4C8
    .word    0xE5801044          @ 0225F4CC
    .word    0xE5801048          @ 0225F4D0
    .word    0xE580104C          @ 0225F4D4
    .word    0xE12FFF1E          @ 0225F4D8

@ ======================================================================
@ sub_0225F4DC  [arm]  addr=0x0225F4DC size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F4DC:
    .arm
    push     {r4, lr}                 @ 0225F4DC 10402de9
    mov      r4, r0                   @ 0225F4E0 0040a0e1
    ldr      r0, [r4, #0x94]          @ 0225F4E4 940094e5
    mvn      r2, #0                   @ 0225F4E8 0020e0e3
    cmp      r0, r2                   @ 0225F4EC 020050e1
    popeq    {r4, pc}                 @ 0225F4F0 1080bd08
    add      r1, r2, #0x3e8           @ 0225F4F4 fa1f82e2
    add      r2, r2, #0x3e8           @ 0225F4F8 fa2f82e2
    bl       obj_set_position         @ 0225F4FC 5896f8eb
    mov      r0, #0                   @ 0225F500 0000a0e3
    str      r0, [r4, #0x4c]          @ 0225F504 4c0084e5
    pop      {r4, pc}                 @ 0225F508 1080bde8

@ ======================================================================
@ sub_0225F50C  [arm]  addr=0x0225F50C size=0x1E0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FAC, sub_02256F70, sub_022562E8, sub_022588F0, sub_02259898, sub_0225F6EC, sub_022582B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F50C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0225F50C f8472de9
    sub      sp, sp, #0x14            @ 0225F510 14d04de2
    mov      sb, r0                   @ 0225F514 0090a0e1
    bl       touch_get_flag           @ 0225F518 906ff8eb
    cmp      r0, #0                   @ 0225F51C 000050e3
    beq      loc_0225F560             @ 0225F520 0e00000a
    ldr      r0, [sb, #0x1c]          @ 0225F524 1c0099e5
    tst      r0, #8                   @ 0225F528 080010e3
    bne      loc_0225F560             @ 0225F52C 0b00001a
    ldr      r0, [sb, #0x4c]          @ 0225F530 4c0099e5
    cmp      r0, #0                   @ 0225F534 000050e3
    bne      loc_0225F578             @ 0225F538 0e00001a
    mov      r1, #1                   @ 0225F53C 0110a0e3
    ldr      r0, [sb, #0x30]          @ 0225F540 300099e5
    str      r1, [sb, #0x4c]          @ 0225F544 4c1089e5
    ldr      r0, [r0, #0x10]          @ 0225F548 100090e5
    ldr      r1, [sb, #0x34]          @ 0225F54C 341099e5
    ldrsh    r0, [r0, #8]             @ 0225F550 f800d0e1
    add      r0, r1, r0               @ 0225F554 000081e0
    str      r0, [sb, #0x48]          @ 0225F558 480089e5
    b        loc_0225F578             @ 0225F55C 050000ea
loc_0225F560:
    ldr      r1, [pc, #0x1f8]         @ 0225F560 f8119fe5
    ldr      r0, [sb, #0x94]          @ 0225F564 940099e5
    mov      r2, r1                   @ 0225F568 0120a0e1
    bl       obj_set_position         @ 0225F56C 3c96f8eb
    mov      r0, #0                   @ 0225F570 0000a0e3
    str      r0, [sb, #0x4c]          @ 0225F574 4c0089e5
loc_0225F578:
    bl       thunk_0207B370           @ 0225F578 7c6ff8eb
    cmp      r0, #0                   @ 0225F57C 000050e3
    bne      loc_0225F5A8             @ 0225F580 0800001a
    ldr      r1, [sb, #0x48]          @ 0225F584 481099e5
    ldr      r0, [sb, #0x34]          @ 0225F588 340099e5
    cmp      r1, r0                   @ 0225F58C 000051e1
    addgt    sp, sp, #0x14            @ 0225F590 14d08dc2
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225F594 f887bdc8
    ldr      r0, [sb, #0x4c]          @ 0225F598 4c0099e5
    cmp      r0, #0                   @ 0225F59C 000050e3
    addeq    sp, sp, #0x14            @ 0225F5A0 14d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225F5A4 f887bd08
loc_0225F5A8:
    ldr      r0, [sb, #0x1c]          @ 0225F5A8 1c0099e5
    tst      r0, #8                   @ 0225F5AC 080010e3
    addne    sp, sp, #0x14            @ 0225F5B0 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225F5B4 f887bd18
    ldr      r1, [sb, #0x44]          @ 0225F5B8 441099e5
    ldr      r0, [sb, #0x34]          @ 0225F5BC 340099e5
    cmp      r1, r0                   @ 0225F5C0 000051e1
    addgt    sp, sp, #0x14            @ 0225F5C4 14d08dc2
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225F5C8 f887bdc8
    mvn      r7, #0                   @ 0225F5CC 0070e0e3
    bl       touch_get_x              @ 0225F5D0 766ff8eb
    mov      r4, r0                   @ 0225F5D4 0040a0e1
    bl       touch_get_y              @ 0225F5D8 786ff8eb
    mov      r1, r0                   @ 0225F5DC 0010a0e1
    add      r2, sp, #0x10            @ 0225F5E0 10208de2
    add      r3, sp, #0xc             @ 0225F5E4 0c308de2
    mov      r0, r4                   @ 0225F5E8 0400a0e1
    bl       sub_02256FAC             @ 0225F5EC 6edeffeb
    cmp      r0, #0                   @ 0225F5F0 000050e3
    beq      loc_0225F704             @ 0225F5F4 4200000a
    ldr      r0, [sp, #0x10]          @ 0225F5F8 10009de5
    ldr      r1, [sp, #0xc]           @ 0225F5FC 0c109de5
    add      r2, sp, #8               @ 0225F600 08208de2
    add      r3, sp, #4               @ 0225F604 04308de2
    bl       sub_02256F70             @ 0225F608 58deffeb
    cmp      r0, #0                   @ 0225F60C 000050e3
    beq      loc_0225F640             @ 0225F610 0a00000a
    ldr      r1, [sp, #8]             @ 0225F614 08109de5
    ldr      r2, [sp, #4]             @ 0225F618 04209de5
    ldr      r0, [sb, #0x94]          @ 0225F61C 940099e5
    add      r1, r1, #5               @ 0225F620 051081e2
    add      r2, r2, #4               @ 0225F624 042082e2
    bl       obj_set_position         @ 0225F628 0d96f8eb
    mov      r1, #0                   @ 0225F62C 0010a0e3
    ldr      r0, [sb, #0x94]          @ 0225F630 940099e5
    mov      r3, r1                   @ 0225F634 0130a0e1
    mov      r2, #1                   @ 0225F638 0120a0e3
    bl       sub_02084F14             @ 0225F63C 3496f8eb
loc_0225F640:
    ldr      r0, [sp, #0x10]          @ 0225F640 10009de5
    ldr      r1, [sp, #0xc]           @ 0225F644 0c109de5
    mov      r2, #0xd                 @ 0225F648 0d20a0e3
    mov      r3, r2                   @ 0225F64C 0230a0e1
    sub      r0, r0, #6               @ 0225F650 060040e2
    sub      r1, r1, #6               @ 0225F654 061041e2
    bl       sub_022562E8             @ 0225F658 22dbffeb
    bl       sub_022588F0             @ 0225F65C a3e4ffeb
    mov      sl, #0x200               @ 0225F660 02aca0e3
    mov      r7, #0                   @ 0225F664 0070a0e3
    mov      r8, #6                   @ 0225F668 0680a0e3
    mov      r4, sl                   @ 0225F66C 0a40a0e1
    add      r6, sp, #4               @ 0225F670 04608de2
    add      r5, sp, #8               @ 0225F674 08508de2
loc_0225F678:
    str      r6, [sp]                 @ 0225F678 00608de5
    ldr      r0, [sp, #0x10]          @ 0225F67C 10009de5
    ldr      r1, [sp, #0xc]           @ 0225F680 0c109de5
    mov      r2, r8                   @ 0225F684 0820a0e1
    mov      r3, r5                   @ 0225F688 0530a0e1
    bl       sub_02259898             @ 0225F68C 81e8ffeb
    ldr      r1, [sp, #8]             @ 0225F690 08109de5
    cmp      r1, #2                   @ 0225F694 020051e3
    blt      sub_0225F6EC             @ 0225F698 130000ba
    cmp      r1, #0x1b                @ 0225F69C 1b0051e3
    bge      sub_0225F6EC             @ 0225F6A0 110000aa
    ldr      r2, [sp, #4]             @ 0225F6A4 04209de5
    cmp      r2, #2                   @ 0225F6A8 020052e3
    blt      sub_0225F6EC             @ 0225F6AC 0e0000ba
    cmp      r2, #0x14                @ 0225F6B0 140052e3
    bge      sub_0225F6EC             @ 0225F6B4 0c0000aa
    cmp      r8, #6                   @ 0225F6B8 060058e3
    ldr      r0, [sb, #0x30]          @ 0225F6BC 300099e5
    bne      loc_0225F6D4             @ 0225F6C0 0300001a
    ldr      r0, [r0, #0x10]          @ 0225F6C4 100090e5
    mov      r3, r4                   @ 0225F6C8 0430a0e1
    ldrsh    r0, [r0, #2]             @ 0225F6CC f200d0e1
    b        loc_0225F6E0             @ 0225F6D0 020000ea
loc_0225F6D4:
    ldr      r0, [r0, #0x10]          @ 0225F6D4 100090e5
    mov      r3, sl                   @ 0225F6D8 0a30a0e1
    ldrsh    r0, [r0, #6]             @ 0225F6DC f600d0e1
loc_0225F6E0:
    bl       sub_022582B0             @ 0225F6E0 f2e2ffeb
    cmp      r0, #0                   @ 0225F6E4 000050e3
    addne    r7, r7, #1               @ 0225F6E8 01708712

@ ======================================================================
@ sub_0225F6EC  [arm]  addr=0x0225F6EC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225754C, sub_0225756C, sub_0225F724, sub_022559BC, sub_0225C4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F6EC:
    .arm
    subs     r8, r8, #1               @ 0225F6EC 018058e2
    bpl      loc_0225F678             @ 0225F6F0 e0ffff5a
    cmp      r7, #0                   @ 0225F6F4 000057e3
    beq      loc_0225F704             @ 0225F6F8 0100000a
    bl       sub_0225754C             @ 0225F6FC 92dfffeb
    bl       sub_0225756C             @ 0225F700 99dfffeb
loc_0225F704:
    cmp      r7, #0                   @ 0225F704 000057e3
    blt      sub_0225F724             @ 0225F708 050000ba
    ldr      r0, [pc, #0x50]          @ 0225F70C 50009fe5
    bl       sub_022559BC             @ 0225F710 a9d8ffeb
    mov      r0, #3                   @ 0225F714 0300a0e3
    mov      r1, #0x78                @ 0225F718 7810a0e3
    mov      r2, #0                   @ 0225F71C 0020a0e3
    bl       sub_0225C4A4             @ 0225F720 5ff3ffeb

@ ======================================================================
@ sub_0225F724  [arm]  addr=0x0225F724 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F724:
    .arm
    ldr      r0, [sb, #0x1c]          @ 0225F724 1c0099e5
    mov      r2, #0x258               @ 0225F728 962fa0e3
    orr      r1, r0, #4               @ 0225F72C 041080e3
    ldr      r0, [sb, #0x30]          @ 0225F730 300099e5
    strh     r2, [sb, #0x22]          @ 0225F734 b222c9e1
    str      r1, [sb, #0x1c]          @ 0225F738 1c1089e5
    ldr      r0, [r0, #0x10]          @ 0225F73C 100090e5
    ldr      r2, [sb, #0x34]          @ 0225F740 342099e5
    ldrsh    r1, [r0, #8]             @ 0225F744 f810d0e1
    add      r0, r2, #0x10            @ 0225F748 100082e2
    add      r1, r2, r1               @ 0225F74C 011082e0
    str      r1, [sb, #0x48]          @ 0225F750 481089e5
    str      r0, [sb, #0x44]          @ 0225F754 440089e5
    add      sp, sp, #0x14            @ 0225F758 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225F75C f887bde8
    .word    0x000003E7          @ 0225F760
    .word    0x00080008          @ 0225F764
    .word    0xE3A020C8          @ 0225F768
    .word    0xE3A01000          @ 0225F76C
    .word    0xE5802040          @ 0225F770
    .word    0xE5801044          @ 0225F774
    .word    0xE12FFF1E          @ 0225F778

@ ======================================================================
@ sub_0225F77C  [arm]  addr=0x0225F77C size=0x3C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F77C:
    .arm
    push     {r3, r4, r5, lr}         @ 0225F77C 38402de9
    mov      r5, r0                   @ 0225F780 0050a0e1
    ldr      r0, [r5, #0x84]          @ 0225F784 840095e5
    mvn      r4, #0                   @ 0225F788 0040e0e3
    cmp      r0, r4                   @ 0225F78C 040050e1
    popeq    {r3, r4, r5, pc}         @ 0225F790 3880bd08
    mov      r0, #0xf4                @ 0225F794 f400a0e3
    bl       sub_0208C2DC             @ 0225F798 cfb2f8eb
    add      r1, r4, #0x3e8           @ 0225F79C fa1f84e2
    ldr      r0, [r5, #0x84]          @ 0225F7A0 840095e5
    mov      r2, r1                   @ 0225F7A4 0120a0e1
    bl       obj_set_position         @ 0225F7A8 ad95f8eb
    mov      r0, #0                   @ 0225F7AC 0000a0e3
    str      r0, [r5, #0x44]          @ 0225F7B0 440085e5
    pop      {r3, r4, r5, pc}         @ 0225F7B4 3880bde8

@ ======================================================================
@ sub_0225F7B8  [arm]  addr=0x0225F7B8 size=0x218  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02256FAC, sub_022562E8, sub_022588F0, sub_022582B0, sub_022575A8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F7B8:
    .arm
    push     {r4, r5, r6, lr}         @ 0225F7B8 70402de9
    sub      sp, sp, #8               @ 0225F7BC 08d04de2
    mov      r6, r0                   @ 0225F7C0 0060a0e1
    bl       touch_get_x              @ 0225F7C4 f96ef8eb
    mov      r4, r0                   @ 0225F7C8 0040a0e1
    bl       touch_get_y              @ 0225F7CC fb6ef8eb
    mov      r5, r0                   @ 0225F7D0 0050a0e1
    bl       touch_get_flag           @ 0225F7D4 e16ef8eb
    cmp      r0, #0                   @ 0225F7D8 000050e3
    beq      loc_0225F81C             @ 0225F7DC 0e00000a
    ldr      r0, [r6, #0x1c]          @ 0225F7E0 1c0096e5
    tst      r0, #8                   @ 0225F7E4 080010e3
    bne      loc_0225F81C             @ 0225F7E8 0b00001a
    ldr      r0, [r6, #0x44]          @ 0225F7EC 440096e5
    cmp      r0, #0                   @ 0225F7F0 000050e3
    bne      loc_0225F84C             @ 0225F7F4 1400001a
    mov      r1, #1                   @ 0225F7F8 0110a0e3
    ldr      r0, [r6, #0x30]          @ 0225F7FC 300096e5
    str      r1, [r6, #0x44]          @ 0225F800 441086e5
    ldr      r0, [r0, #0x10]          @ 0225F804 100090e5
    ldr      r1, [r6, #0x34]          @ 0225F808 341096e5
    ldrsh    r0, [r0, #8]             @ 0225F80C f800d0e1
    add      r0, r1, r0               @ 0225F810 000081e0
    str      r0, [r6, #0x48]          @ 0225F814 480086e5
    b        loc_0225F84C             @ 0225F818 0b0000ea
loc_0225F81C:
    mov      r0, #0xf4                @ 0225F81C f400a0e3
    bl       sub_0208C2DC             @ 0225F820 adb2f8eb
    mov      r0, #0xf6                @ 0225F824 f600a0e3
    bl       sub_0208C2DC             @ 0225F828 abb2f8eb
    mov      r0, #0xf8                @ 0225F82C f800a0e3
    bl       sub_0208C2DC             @ 0225F830 a9b2f8eb
    ldr      r1, [pc, #0x17c]         @ 0225F834 7c119fe5
    ldr      r0, [r6, #0x84]          @ 0225F838 840096e5
    mov      r2, r1                   @ 0225F83C 0120a0e1
    bl       obj_set_position         @ 0225F840 8795f8eb
    mov      r0, #0                   @ 0225F844 0000a0e3
    str      r0, [r6, #0x44]          @ 0225F848 440086e5
loc_0225F84C:
    ldr      r0, [r6, #0x44]          @ 0225F84C 440096e5
    cmp      r0, #0                   @ 0225F850 000050e3
    beq      loc_0225F988             @ 0225F854 4b00000a
    ldr      r0, [r6, #0x84]          @ 0225F858 840096e5
    mov      r1, r4                   @ 0225F85C 0410a0e1
    mov      r2, r5                   @ 0225F860 0520a0e1
    bl       obj_set_position         @ 0225F864 7e95f8eb
    ldr      r1, [r6, #0x48]          @ 0225F868 481096e5
    ldr      r0, [r6, #0x34]          @ 0225F86C 340096e5
    cmp      r1, r0                   @ 0225F870 000051e1
    addgt    sp, sp, #8               @ 0225F874 08d08dc2
    popgt    {r4, r5, r6, pc}         @ 0225F878 7080bdc8
    add      r2, sp, #4               @ 0225F87C 04208de2
    add      r3, sp, #0               @ 0225F880 00308de2
    mov      r0, r4                   @ 0225F884 0400a0e1
    mov      r1, r5                   @ 0225F888 0510a0e1
    bl       sub_02256FAC             @ 0225F88C c6ddffeb
    ldr      r0, [sp, #4]             @ 0225F890 04009de5
    ldr      r1, [sp]                 @ 0225F894 00109de5
    mov      r2, #7                   @ 0225F898 0720a0e3
    mov      r3, r2                   @ 0225F89C 0230a0e1
    sub      r0, r0, #3               @ 0225F8A0 030040e2
    sub      r1, r1, #3               @ 0225F8A4 031041e2
    bl       sub_022562E8             @ 0225F8A8 8edaffeb
    bl       sub_022588F0             @ 0225F8AC 0fe4ffeb
    ldr      r0, [r6, #0x30]          @ 0225F8B0 300096e5
    ldr      r1, [sp, #4]             @ 0225F8B4 04109de5
    ldr      r0, [r0, #0x10]          @ 0225F8B8 100090e5
    ldr      r2, [sp]                 @ 0225F8BC 00209de5
    ldrsh    r0, [r0, #2]             @ 0225F8C0 f200d0e1
    mov      r3, #0x114               @ 0225F8C4 453fa0e3
    bl       sub_022582B0             @ 0225F8C8 78e2ffeb
    cmp      r0, #4                   @ 0225F8CC 040050e3
    addls    pc, pc, r0, lsl #2       @ 0225F8D0 00f18f90
    b        loc_0225F950             @ 0225F8D4 1d0000ea
    .word    0xEA00001C          @ 0225F8D8
    .word    0xEA000002          @ 0225F8DC
    .word    0xEA000008          @ 0225F8E0
    .word    0xEA00000B          @ 0225F8E4
    .word    0xEA000016          @ 0225F8E8
    .word    0xE59F00C8          @ 0225F8EC
    .word    0xEBFFD831          @ 0225F8F0
    .word    0xE3A0000F          @ 0225F8F4
    .word    0xE3A01078          @ 0225F8F8
    .word    0xE3A02000          @ 0225F8FC
    .word    0xEBFFF2E7          @ 0225F900
    .word    0xEA000011          @ 0225F904
    .word    0xE59F00B0          @ 0225F908
    .word    0xEBFFD82A          @ 0225F90C
    .word    0xEBFFF341          @ 0225F910
    .word    0xEA00000D          @ 0225F914
    .word    0xE3A00002          @ 0225F918
    .word    0xEBF86634          @ 0225F91C
    .word    0xE59F209C          @ 0225F920
    .word    0xE1A03100          @ 0225F924
    .word    0xE59F1098          @ 0225F928
    .word    0xE19200F3          @ 0225F92C
    .word    0xE19110F3          @ 0225F930
    .word    0xE3A02078          @ 0225F934
    .word    0xE3A03000          @ 0225F938
    .word    0xEBFFF2E5          @ 0225F93C
    .word    0xE59F0084          @ 0225F940
    .word    0xEA000000          @ 0225F944
    .word    0xE3A00002          @ 0225F948
    .word    0xEBFFD81A          @ 0225F94C
loc_0225F950:
    bl       sub_022575A8             @ 0225F950 14dfffeb
    ldr      r1, [r6, #0x30]          @ 0225F954 301096e5
    ldr      r0, [r6, #0x1c]          @ 0225F958 1c0096e5
    ldr      r1, [r1, #0x10]          @ 0225F95C 101091e5
    ldr      r3, [r6, #0x34]          @ 0225F960 343096e5
    ldrsh    r2, [r1, #8]             @ 0225F964 f820d1e1
    orr      r0, r0, #4               @ 0225F968 040080e3
    mov      r1, #0x258               @ 0225F96C 961fa0e3
    add      r2, r3, r2               @ 0225F970 022083e0
    add      sp, sp, #8               @ 0225F974 08d08de2
    str      r2, [r6, #0x48]          @ 0225F978 482086e5
    strh     r1, [r6, #0x22]          @ 0225F97C b212c6e1
    str      r0, [r6, #0x1c]          @ 0225F980 1c0086e5
    pop      {r4, r5, r6, pc}         @ 0225F984 7080bde8
loc_0225F988:
    mov      r0, #0xf4                @ 0225F988 f400a0e3
    bl       sub_0208C2DC             @ 0225F98C 52b2f8eb
    mov      r0, #0xf6                @ 0225F990 f600a0e3
    bl       sub_0208C2DC             @ 0225F994 50b2f8eb
    mov      r0, #0xf8                @ 0225F998 f800a0e3
    bl       sub_0208C2DC             @ 0225F99C 4eb2f8eb
    ldr      r1, [pc, #0x10]          @ 0225F9A0 10109fe5
    ldr      r0, [r6, #0x84]          @ 0225F9A4 840096e5
    mov      r2, r1                   @ 0225F9A8 0120a0e1
    bl       obj_set_position         @ 0225F9AC 2c95f8eb
    add      sp, sp, #8               @ 0225F9B0 08d08de2
    pop      {r4, r5, r6, pc}         @ 0225F9B4 7080bde8
    .word    0x000003E7          @ 0225F9B8
    .word    0x00040008          @ 0225F9BC
    .word    0x00040004          @ 0225F9C0
    .word    0x022624B8          @ 0225F9C4
    .word    0x022624BA          @ 0225F9C8
    .word    0x00040001          @ 0225F9CC

@ ======================================================================
@ sub_0225F9D0  [arm]  addr=0x0225F9D0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022565A0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225F9D0:
    .arm
    push     {r4, lr}                 @ 0225F9D0 10402de9
    mov      r4, r0                   @ 0225F9D4 0040a0e1
    mov      r0, #0x100               @ 0225F9D8 010ca0e3
    bl       sub_022565A0             @ 0225F9DC efdaffeb
    mov      r2, #0xc8                @ 0225F9E0 c820a0e3
    mov      r1, #0                   @ 0225F9E4 0010a0e3
    str      r0, [r4, #0x3c]          @ 0225F9E8 3c0084e5
    str      r2, [r4, #0x40]          @ 0225F9EC 402084e5
    str      r1, [r4, #0x44]          @ 0225F9F0 441084e5
    pop      {r4, pc}                 @ 0225F9F4 1080bde8

@ ======================================================================
@ sub_0225F9F8  [arm]  addr=0x0225F9F8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225F9F8:
    .arm
    push     {r3, lr}                 @ 0225F9F8 08402de9
    ldr      r0, [r0, #0x88]          @ 0225F9FC 880090e5
    mvn      r2, #0                   @ 0225FA00 0020e0e3
    cmp      r0, r2                   @ 0225FA04 020050e1
    popeq    {r3, pc}                 @ 0225FA08 0880bd08
    add      r1, r2, #0x3e8           @ 0225FA0C fa1f82e2
    add      r2, r2, #0x3e8           @ 0225FA10 fa2f82e2
    bl       obj_set_position         @ 0225FA14 1295f8eb
    pop      {r3, pc}                 @ 0225FA18 0880bde8

@ ======================================================================
@ sub_0225FA1C  [arm]  addr=0x0225FA1C size=0x230  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0225FEF0, sub_02256FAC, sub_02256F70, sub_022588F0, sub_0225C4A4, sub_022562E8, sub_0225FC4C, sub_0225FF60
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225FA1C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0225FA1C f8472de9
    sub      sp, sp, #0x24            @ 0225FA20 24d04de2
    mov      r4, r0                   @ 0225FA24 0040a0e1
    mov      r5, #0x1b                @ 0225FA28 1b50a0e3
    mov      r6, #6                   @ 0225FA2C 0660a0e3
    ldr      r7, [pc, #0x520]         @ 0225FA30 20759fe5
    mov      r8, #0                   @ 0225FA34 0080a0e3
    bl       touch_get_x              @ 0225FA38 5c6ef8eb
    mov      sl, r0                   @ 0225FA3C 00a0a0e1
    bl       touch_get_y              @ 0225FA40 5e6ef8eb
    mov      sb, r0                   @ 0225FA44 0090a0e1
    bl       touch_get_flag           @ 0225FA48 446ef8eb
    cmp      r0, #0                   @ 0225FA4C 000050e3
    bne      loc_0225FA88             @ 0225FA50 0c00001a
    ldr      r0, [r4, #0x44]          @ 0225FA54 440094e5
    cmp      r0, #0                   @ 0225FA58 000050e3
    addeq    sp, sp, #0x24            @ 0225FA5C 24d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225FA60 f887bd08
    ldr      r1, [pc, #0x4f0]         @ 0225FA64 f0149fe5
    ldr      r0, [r4, #0x88]          @ 0225FA68 880094e5
    mov      r2, r1                   @ 0225FA6C 0120a0e1
    bl       obj_set_position         @ 0225FA70 fb94f8eb
    mov      r0, #0xc8                @ 0225FA74 c800a0e3
    add      sp, sp, #0x24            @ 0225FA78 24d08de2
    str      r0, [r4, #0x40]          @ 0225FA7C 400084e5
    str      r8, [r4, #0x44]          @ 0225FA80 448084e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225FA84 f887bde8
loc_0225FA88:
    ldr      r0, [r4, #0x40]          @ 0225FA88 400094e5
    cmp      r0, #0x190               @ 0225FA8C 190e50e3
    bgt      sub_0225FEF0             @ 0225FA90 160100ca
    bge      loc_0225FD98             @ 0225FA94 bf0000aa
    cmp      r0, #0xc9                @ 0225FA98 c90050e3
    bgt      sub_0225FEF0             @ 0225FA9C 130100ca
    cmp      r0, #0xc8                @ 0225FAA0 c80050e3
    blt      sub_0225FEF0             @ 0225FAA4 110100ba
    beq      loc_0225FAB8             @ 0225FAA8 0200000a
    cmp      r0, #0xc9                @ 0225FAAC c90050e3
    beq      loc_0225FB9C             @ 0225FAB0 3900000a
    b        sub_0225FEF0             @ 0225FAB4 0d0100ea
loc_0225FAB8:
    add      r2, sp, #0x20            @ 0225FAB8 20208de2
    add      r3, sp, #0x1c            @ 0225FABC 1c308de2
    mov      r0, sl                   @ 0225FAC0 0a00a0e1
    mov      r1, sb                   @ 0225FAC4 0910a0e1
    bl       sub_02256FAC             @ 0225FAC8 37ddffeb
    cmp      r0, #0                   @ 0225FACC 000050e3
    beq      sub_0225FEF0             @ 0225FAD0 0601000a
    ldr      r1, [sp, #0x1c]          @ 0225FAD4 1c109de5
    ldr      r0, [sp, #0x20]          @ 0225FAD8 20009de5
    ldr      r2, [r4, #0x38]          @ 0225FADC 382094e5
    mla      r3, r1, r5, r0           @ 0225FAE0 910523e0
    ldr      r2, [r2, #0x20]          @ 0225FAE4 202092e5
    mla      r2, r3, r6, r2           @ 0225FAE8 932622e0
    ldrh     r2, [r2, #4]             @ 0225FAEC b420d2e1
    lsl      r2, r2, #0x1f            @ 0225FAF0 822fa0e1
    lsrs     r2, r2, #0x1f            @ 0225FAF4 a22fb0e1
    beq      loc_0225FB88             @ 0225FAF8 2200000a
    ldr      r2, [r4, #0x44]          @ 0225FAFC 442094e5
    cmp      r2, #0                   @ 0225FB00 000052e3
    bne      loc_0225FB88             @ 0225FB04 1f00001a
    add      r2, sp, #0x18            @ 0225FB08 18208de2
    add      r3, sp, #0x14            @ 0225FB0C 14308de2
    bl       sub_02256F70             @ 0225FB10 16ddffeb
    ldr      r1, [sp, #0x18]          @ 0225FB14 18109de5
    ldr      r2, [sp, #0x14]          @ 0225FB18 14209de5
    ldr      r0, [r4, #0x88]          @ 0225FB1C 880094e5
    add      r1, r1, #4               @ 0225FB20 041081e2
    add      r2, r2, #4               @ 0225FB24 042082e2
    bl       obj_set_position         @ 0225FB28 cd94f8eb
    ldr      r0, [r4, #0x88]          @ 0225FB2C 880094e5
    mov      r1, r8                   @ 0225FB30 0810a0e1
    mov      r3, r8                   @ 0225FB34 0830a0e1
    sub      r2, r8, #1               @ 0225FB38 012048e2
    bl       sub_02084F14             @ 0225FB3C f494f8eb
    mov      r1, #1                   @ 0225FB40 0110a0e3
    ldr      r0, [r4, #0x40]          @ 0225FB44 400094e5
    str      r8, [r4, #0x48]          @ 0225FB48 488084e5
    str      r8, [r4, #0x4c]          @ 0225FB4C 4c8084e5
    str      r8, [r4, #0x50]          @ 0225FB50 508084e5
    str      r1, [r4, #0x44]          @ 0225FB54 441084e5
    ldr      r1, [sp, #0x20]          @ 0225FB58 20109de5
    add      r0, r0, #1               @ 0225FB5C 010080e2
    str      r1, [r4, #0x54]          @ 0225FB60 541084e5
    ldr      r1, [sp, #0x1c]          @ 0225FB64 1c109de5
    str      r1, [r4, #0x58]          @ 0225FB68 581084e5
    ldr      r1, [sp, #0x20]          @ 0225FB6C 20109de5
    str      r1, [r4, #0x5c]          @ 0225FB70 5c1084e5
    ldr      r1, [sp, #0x1c]          @ 0225FB74 1c109de5
    str      r1, [r4, #0x60]          @ 0225FB78 601084e5
    str      r0, [r4, #0x40]          @ 0225FB7C 400084e5
    bl       sub_022588F0             @ 0225FB80 5ae3ffeb
    b        sub_0225FEF0             @ 0225FB84 d90000ea
loc_0225FB88:
    mov      r0, #7                   @ 0225FB88 0700a0e3
    mov      r1, #0x78                @ 0225FB8C 7810a0e3
    mov      r2, #0                   @ 0225FB90 0020a0e3
    bl       sub_0225C4A4             @ 0225FB94 42f2ffeb
    b        sub_0225FEF0             @ 0225FB98 d40000ea
loc_0225FB9C:
    add      r2, sp, #0x20            @ 0225FB9C 20208de2
    add      r3, sp, #0x1c            @ 0225FBA0 1c308de2
    mov      r0, sl                   @ 0225FBA4 0a00a0e1
    mov      r1, sb                   @ 0225FBA8 0910a0e1
    bl       sub_02256FAC             @ 0225FBAC fedcffeb
    ldr      r0, [sp, #0x20]          @ 0225FBB0 20009de5
    ldr      r1, [sp, #0x1c]          @ 0225FBB4 1c109de5
    mov      r2, #5                   @ 0225FBB8 0520a0e3
    mov      r3, r2                   @ 0225FBBC 0230a0e1
    sub      r0, r0, #2               @ 0225FBC0 020040e2
    sub      r1, r1, #2               @ 0225FBC4 021041e2
    bl       sub_022562E8             @ 0225FBC8 c6d9ffeb
    bl       sub_022588F0             @ 0225FBCC 47e3ffeb
    ldr      r2, [sp, #0x20]          @ 0225FBD0 20209de5
    ldr      r0, [r4, #0x54]          @ 0225FBD4 540094e5
    cmp      r2, r0                   @ 0225FBD8 000052e1
    ldreq    r3, [sp, #0x1c]          @ 0225FBDC 1c309d05
    ldreq    r0, [r4, #0x58]          @ 0225FBE0 58009405
    cmpeq    r3, r0                   @ 0225FBE4 00005301
    bne      loc_0225FD00             @ 0225FBE8 4400001a
    mla      r1, r3, r5, r2           @ 0225FBEC 932521e0
    ldr      r0, [r4, #0x38]          @ 0225FBF0 380094e5
    ldr      r0, [r0, #0x20]          @ 0225FBF4 200090e5
    mla      r0, r1, r6, r0           @ 0225FBF8 910620e0
    ldrh     r0, [r0, #4]             @ 0225FBFC b400d0e1
    lsl      r0, r0, #0x1f            @ 0225FC00 800fa0e1
    lsrs     r0, r0, #0x1f            @ 0225FC04 a00fb0e1
    beq      loc_0225FCEC             @ 0225FC08 3700000a
    ldr      r1, [r4, #0x50]          @ 0225FC0C 501094e5
    cmp      r1, #0                   @ 0225FC10 000051e3
    bne      sub_0225FC4C             @ 0225FC14 0c00001a
    ldr      r0, [r4, #0x48]          @ 0225FC18 480094e5
    cmp      r0, #0                   @ 0225FC1C 000050e3
    blt      sub_0225FC4C             @ 0225FC20 090000ba
    mov      r0, #1                   @ 0225FC24 0100a0e3
    str      r0, [r4, #0x50]          @ 0225FC28 500084e5
    ldr      r0, [r4, #0x30]          @ 0225FC2C 300094e5
    ldr      r2, [sp, #0x20]          @ 0225FC30 20209de5
    ldr      r0, [r0, #0x10]          @ 0225FC34 100090e5
    ldr      r3, [sp, #0x1c]          @ 0225FC38 1c309de5
    ldrsh    r1, [r0]                 @ 0225FC3C f010d0e1
    mov      r0, r4                   @ 0225FC40 0400a0e1
    bl       sub_0225FF60             @ 0225FC44 c50000eb
    b        sub_0225FD70             @ 0225FC48 480000ea

@ ======================================================================
@ sub_0225FC4C  [arm]  addr=0x0225FC4C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225FD70
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FC4C:
    .arm
    cmp      r1, #1                   @ 0225FC4C 010051e3
    bne      sub_0225FD70             @ 0225FC50 4600001a
    ldr      r0, [r4, #0x30]          @ 0225FC54 300094e5
    ldr      r1, [r4, #0x48]          @ 0225FC58 481094e5
    ldr      r0, [r0, #0x10]          @ 0225FC5C 100090e5
    ldrsh    r0, [r0, #8]             @ 0225FC60 f800d0e1
    cmp      r1, r0                   @ 0225FC64 000051e1
    blt      sub_0225FD70             @ 0225FC68 400000ba
    mov      r0, #2                   @ 0225FC6C 0200a0e3
    str      r0, [r4, #0x50]          @ 0225FC70 500084e5
    mov      sb, #0                   @ 0225FC74 0090a0e3
    add      r8, sp, #0xc             @ 0225FC78 0c808de2
    add      r7, sp, #0x10            @ 0225FC7C 10708de2

@ ======================================================================
@ sub_0225FC80  [arm]  addr=0x0225FC80 size=0xF0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02259898, sub_0225FF60, sub_0225FC80, sub_0225C4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FC80:
    .arm
    str      r8, [sp]                 @ 0225FC80 00808de5
    ldr      r0, [sp, #0x20]          @ 0225FC84 20009de5
    ldr      r1, [sp, #0x1c]          @ 0225FC88 1c109de5
    mov      r2, sb                   @ 0225FC8C 0920a0e1
    mov      r3, r7                   @ 0225FC90 0730a0e1
    bl       sub_02259898             @ 0225FC94 ffe6ffeb
    ldr      r0, [r4, #0x38]          @ 0225FC98 380094e5
    ldr      r3, [sp, #0xc]           @ 0225FC9C 0c309de5
    ldr      r2, [sp, #0x10]          @ 0225FCA0 10209de5
    ldr      r0, [r0, #0x20]          @ 0225FCA4 200090e5
    mla      r1, r3, r5, r2           @ 0225FCA8 932521e0
    mla      r0, r1, r6, r0           @ 0225FCAC 910620e0
    ldrh     r0, [r0, #4]             @ 0225FCB0 b400d0e1
    lsl      r0, r0, #0x1f            @ 0225FCB4 800fa0e1
    lsrs     r0, r0, #0x1f            @ 0225FCB8 a00fb0e1
    beq      loc_0225FCD4             @ 0225FCBC 0400000a
    ldr      r1, [r4, #0x30]          @ 0225FCC0 301094e5
    mov      r0, r4                   @ 0225FCC4 0400a0e1
    ldr      r1, [r1, #0x10]          @ 0225FCC8 101091e5
    ldrsh    r1, [r1]                 @ 0225FCCC f010d1e1
    bl       sub_0225FF60             @ 0225FCD0 a20000eb
loc_0225FCD4:
    add      sb, sb, #1               @ 0225FCD4 019089e2
    cmp      sb, #6                   @ 0225FCD8 060059e3
    ldr      r0, [pc, #0x274]         @ 0225FCDC 74029fe5
    blt      sub_0225FC80             @ 0225FCE0 e6ffffba
loc_0225FCE4:
    str      r0, [r4, #0x40]          @ 0225FCE4 400084e5
    b        sub_0225FD70             @ 0225FCE8 200000ea
loc_0225FCEC:
    mov      r0, #7                   @ 0225FCEC 0700a0e3
    mov      r1, #0x78                @ 0225FCF0 7810a0e3
    mov      r2, r8                   @ 0225FCF4 0820a0e1
    bl       sub_0225C4A4             @ 0225FCF8 e9f1ffeb
    b        sub_0225FD70             @ 0225FCFC 1b0000ea
loc_0225FD00:
    ldr      r0, [r4, #0x50]          @ 0225FD00 500094e5
    cmp      r0, #1                   @ 0225FD04 010050e3
    bne      sub_0225FD70             @ 0225FD08 1800001a
    ldr      r3, [sp, #0x1c]          @ 0225FD0C 1c309de5
    ldr      r0, [r4, #0x38]          @ 0225FD10 380094e5
    mla      r1, r3, r5, r2           @ 0225FD14 932521e0
    ldr      r0, [r0, #0x20]          @ 0225FD18 200090e5
    mla      r0, r1, r6, r0           @ 0225FD1C 910620e0
    ldrh     r0, [r0, #4]             @ 0225FD20 b400d0e1
    lsl      r0, r0, #0x1f            @ 0225FD24 800fa0e1
    lsrs     r0, r0, #0x1f            @ 0225FD28 a00fb0e1
    beq      loc_0225FD5C             @ 0225FD2C 0a00000a
    ldr      r1, [r4, #0x30]          @ 0225FD30 301094e5
    mov      r0, r4                   @ 0225FD34 0400a0e1
    ldr      r1, [r1, #0x10]          @ 0225FD38 101091e5
    ldrsh    r1, [r1]                 @ 0225FD3C f010d1e1
    bl       sub_0225FF60             @ 0225FD40 860000eb
    ldr      r1, [sp, #0x20]          @ 0225FD44 20109de5
    mov      r0, #0x190               @ 0225FD48 190ea0e3
    str      r1, [r4, #0x54]          @ 0225FD4C 541084e5
    ldr      r1, [sp, #0x1c]          @ 0225FD50 1c109de5
    str      r1, [r4, #0x58]          @ 0225FD54 581084e5
    b        loc_0225FCE4             @ 0225FD58 e1ffffea
loc_0225FD5C:
    mov      r0, #7                   @ 0225FD5C 0700a0e3
    mov      r1, #0x78                @ 0225FD60 7810a0e3
    mov      r2, #0                   @ 0225FD64 0020a0e3
    bl       sub_0225C4A4             @ 0225FD68 cdf1ffeb
    str      r7, [r4, #0x40]          @ 0225FD6C 407084e5

@ ======================================================================
@ sub_0225FD70  [arm]  addr=0x0225FD70 size=0x158  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022565A0, sub_022589B8, sub_02257FBC, sub_0225981C, sub_02256FAC, sub_02256F70, sub_022562E8, sub_022588F0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FD70:
    .arm
    mov      r0, #0x100               @ 0225FD70 010ca0e3
    bl       sub_022565A0             @ 0225FD74 09daffeb
    mov      r5, r0                   @ 0225FD78 0050a0e1
    bl       sub_022589B8             @ 0225FD7C 0de3ffeb
    mov      r0, r5                   @ 0225FD80 0500a0e1
    bl       sub_02257FBC             @ 0225FD84 8ce0ffeb
    ldr      r0, [r5, #8]             @ 0225FD88 080095e5
    ldr      r1, [r5, #0x1c]          @ 0225FD8C 1c1095e5
    bl       sub_0225981C             @ 0225FD90 a1e6ffeb
    b        sub_0225FEF0             @ 0225FD94 550000ea
loc_0225FD98:
    add      r2, sp, #0x20            @ 0225FD98 20208de2
    add      r3, sp, #0x1c            @ 0225FD9C 1c308de2
    mov      r0, sl                   @ 0225FDA0 0a00a0e1
    mov      r1, sb                   @ 0225FDA4 0910a0e1
    bl       sub_02256FAC             @ 0225FDA8 7fdcffeb
    ldr      r0, [sp, #0x20]          @ 0225FDAC 20009de5
    ldr      r1, [r4, #0x54]          @ 0225FDB0 541094e5
    cmp      r0, r1                   @ 0225FDB4 010050e1
    bne      loc_0225FDCC             @ 0225FDB8 0300001a
    ldr      r2, [sp, #0x1c]          @ 0225FDBC 1c209de5
    ldr      r1, [r4, #0x58]          @ 0225FDC0 581094e5
    cmp      r2, r1                   @ 0225FDC4 010052e1
    beq      sub_0225FEF0             @ 0225FDC8 4800000a
loc_0225FDCC:
    ldr      r1, [sp, #0x1c]          @ 0225FDCC 1c109de5
    ldr      r2, [r4, #0x38]          @ 0225FDD0 382094e5
    mla      r3, r1, r5, r0           @ 0225FDD4 910523e0
    ldr      r2, [r2, #0x20]          @ 0225FDD8 202092e5
    mla      r2, r3, r6, r2           @ 0225FDDC 932622e0
    ldrh     r2, [r2, #4]             @ 0225FDE0 b420d2e1
    lsl      r2, r2, #0x1f            @ 0225FDE4 822fa0e1
    lsrs     r2, r2, #0x1f            @ 0225FDE8 a22fb0e1
    beq      loc_0225FEDC             @ 0225FDEC 3a00000a
    add      r2, sp, #8               @ 0225FDF0 08208de2
    add      r3, sp, #4               @ 0225FDF4 04308de2
    bl       sub_02256F70             @ 0225FDF8 5cdcffeb
    ldr      r1, [sp, #8]             @ 0225FDFC 08109de5
    ldr      r2, [sp, #4]             @ 0225FE00 04209de5
    ldr      r0, [r4, #0x88]          @ 0225FE04 880094e5
    add      r1, r1, #4               @ 0225FE08 041081e2
    add      r2, r2, #4               @ 0225FE0C 042082e2
    bl       obj_set_position         @ 0225FE10 1394f8eb
    ldr      r1, [r4, #0x5c]          @ 0225FE14 5c1094e5
    ldr      r0, [sp, #0x20]          @ 0225FE18 20009de5
    cmp      r1, r0                   @ 0225FE1C 000051e1
    bne      loc_0225FE34             @ 0225FE20 0300001a
    ldr      r1, [r4, #0x60]          @ 0225FE24 601094e5
    ldr      r0, [sp, #0x1c]          @ 0225FE28 1c009de5
    cmp      r1, r0                   @ 0225FE2C 000051e1
    beq      sub_0225FEF0             @ 0225FE30 2e00000a
loc_0225FE34:
    mov      r0, #0x100               @ 0225FE34 010ca0e3
    bl       sub_022565A0             @ 0225FE38 d8d9ffeb
    mov      r5, #5                   @ 0225FE3C 0550a0e3
    ldr      r1, [sp, #0x1c]          @ 0225FE40 1c109de5
    ldr      r8, [sp, #0x20]          @ 0225FE44 20809de5
    mov      r6, r0                   @ 0225FE48 0060a0e1
    mov      r2, r5                   @ 0225FE4C 0520a0e1
    mov      r3, r5                   @ 0225FE50 0530a0e1
    sub      r0, r8, #2               @ 0225FE54 020048e2
    sub      r1, r1, #2               @ 0225FE58 021041e2
    bl       sub_022562E8             @ 0225FE5C 21d9ffeb
    bl       sub_022588F0             @ 0225FE60 a2e2ffeb
    ldr      r1, [r4, #0x30]          @ 0225FE64 301094e5
    ldr      r2, [sp, #0x20]          @ 0225FE68 20209de5
    ldr      r1, [r1, #0x10]          @ 0225FE6C 101091e5
    ldr      r3, [sp, #0x1c]          @ 0225FE70 1c309de5
    ldrsh    r1, [r1]                 @ 0225FE74 f010d1e1
    mov      r0, r4                   @ 0225FE78 0400a0e1
    bl       sub_0225FF60             @ 0225FE7C 370000eb
    mov      r0, r6                   @ 0225FE80 0600a0e1
    bl       sub_022589B8             @ 0225FE84 cbe2ffeb
    mov      r0, r6                   @ 0225FE88 0600a0e1
    bl       sub_02257FBC             @ 0225FE8C 4ae0ffeb
    ldr      r0, [r6, #8]             @ 0225FE90 080096e5
    ldr      r1, [r6, #0x1c]          @ 0225FE94 1c1096e5
    bl       sub_0225981C             @ 0225FE98 5fe6ffeb
    ldr      r0, [r4, #0x30]          @ 0225FE9C 300094e5
    ldr      r1, [r4, #0x4c]          @ 0225FEA0 4c1094e5
    ldr      r0, [r0, #0x10]          @ 0225FEA4 100090e5
    ldrsh    r0, [r0, #0xc]           @ 0225FEA8 fc00d0e1
    cmp      r1, r0                   @ 0225FEAC 000051e1
    blt      sub_0225FEC8             @ 0225FEB0 040000ba
    rsb      r1, r5, #0x3ec           @ 0225FEB4 fb1f65e2
    ldr      r0, [r4, #0x88]          @ 0225FEB8 880094e5
    mov      r2, r1                   @ 0225FEBC 0120a0e1
    bl       obj_set_position         @ 0225FEC0 e793f8eb
    str      r7, [r4, #0x40]          @ 0225FEC4 407084e5

@ ======================================================================
@ sub_0225FEC8  [arm]  addr=0x0225FEC8 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C4A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FEC8:
    .arm
    ldr      r0, [sp, #0x20]          @ 0225FEC8 20009de5
    str      r0, [r4, #0x5c]          @ 0225FECC 5c0084e5
    ldr      r0, [sp, #0x1c]          @ 0225FED0 1c009de5
    str      r0, [r4, #0x60]          @ 0225FED4 600084e5
    b        sub_0225FEF0             @ 0225FED8 040000ea
loc_0225FEDC:
    mov      r0, #7                   @ 0225FEDC 0700a0e3
    mov      r1, #0x78                @ 0225FEE0 7810a0e3
    mov      r2, #0                   @ 0225FEE4 0020a0e3
    bl       sub_0225C4A4             @ 0225FEE8 6df1ffeb
    str      r7, [r4, #0x40]          @ 0225FEEC 407084e5

@ ======================================================================
@ sub_0225FEF0  [arm]  addr=0x0225FEF0 size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FEF0:
    .arm
    ldr      r1, [r4, #0x54]          @ 0225FEF0 541094e5
    ldr      r0, [sp, #0x20]          @ 0225FEF4 20009de5
    mov      r5, #0                   @ 0225FEF8 0050a0e3
    cmp      r1, r0                   @ 0225FEFC 000051e1
    bne      loc_0225FF14             @ 0225FF00 0300001a
    ldr      r1, [r4, #0x58]          @ 0225FF04 581094e5
    ldr      r0, [sp, #0x1c]          @ 0225FF08 1c009de5
    cmp      r1, r0                   @ 0225FF0C 000051e1
    beq      loc_0225FF34             @ 0225FF10 0700000a
loc_0225FF14:
    ldr      r0, [r4, #0x50]          @ 0225FF14 500094e5
    cmp      r0, #0                   @ 0225FF18 000050e3
    bne      loc_0225FF30             @ 0225FF1C 0300001a
    ldr      r1, [pc, #0x34]          @ 0225FF20 34109fe5
    ldr      r0, [r4, #0x88]          @ 0225FF24 880094e5
    mov      r2, r1                   @ 0225FF28 0120a0e1
    bl       obj_set_position         @ 0225FF2C cc93f8eb
loc_0225FF30:
    str      r5, [r4, #0x48]          @ 0225FF30 485084e5
loc_0225FF34:
    ldr      r1, [sp, #0x20]          @ 0225FF34 20109de5
    ldr      r0, [r4, #0x48]          @ 0225FF38 480094e5
    str      r1, [r4, #0x54]          @ 0225FF3C 541084e5
    ldr      r1, [sp, #0x1c]          @ 0225FF40 1c109de5
    add      r0, r0, #1               @ 0225FF44 010080e2
    str      r1, [r4, #0x58]          @ 0225FF48 581084e5
    str      r0, [r4, #0x48]          @ 0225FF4C 480084e5
    add      sp, sp, #0x24            @ 0225FF50 24d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0225FF54 f887bde8
    .word    0x0000270F          @ 0225FF58
    .word    0x000003E7          @ 0225FF5C

@ ======================================================================
@ sub_0225FF60  [arm]  addr=0x0225FF60 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225860C, sub_022559BC
@   - Called from 3 known site(s)
@ ======================================================================
sub_0225FF60:
    .arm
    push     {r4, lr}                 @ 0225FF60 10402de9
    mov      r4, r0                   @ 0225FF64 0040a0e1
    mov      r0, r1                   @ 0225FF68 0100a0e1
    mov      r1, r2                   @ 0225FF6C 0210a0e1
    mov      r2, r3                   @ 0225FF70 0320a0e1
    bl       sub_0225860C             @ 0225FF74 a4e1ffeb
    mov      r0, #0x40                @ 0225FF78 4000a0e3
    bl       sub_022559BC             @ 0225FF7C 8ed6ffeb
    ldr      r0, [r4, #0x4c]          @ 0225FF80 4c0094e5
    add      r0, r0, #1               @ 0225FF84 010080e2
    str      r0, [r4, #0x4c]          @ 0225FF88 4c0084e5
    pop      {r4, pc}                 @ 0225FF8C 1080bde8
    .word    0xE3A020C8          @ 0225FF90
    .word    0xE3A01000          @ 0225FF94
    .word    0xE5802040          @ 0225FF98
    .word    0xE5801044          @ 0225FF9C
    .word    0xE12FFF1E          @ 0225FFA0

@ ======================================================================
@ sub_0225FFA4  [arm]  addr=0x0225FFA4 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0225FFA4:
    .arm
    push     {r4, lr}                 @ 0225FFA4 10402de9
    mov      r4, r0                   @ 0225FFA8 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 0225FFAC 8c0094e5
    mvn      r2, #0                   @ 0225FFB0 0020e0e3
    cmp      r0, r2                   @ 0225FFB4 020050e1
    popeq    {r4, pc}                 @ 0225FFB8 1080bd08
    add      r1, r2, #0x3e8           @ 0225FFBC fa1f82e2
    add      r2, r2, #0x3e8           @ 0225FFC0 fa2f82e2
    bl       obj_set_position         @ 0225FFC4 a693f8eb
    mov      r1, #0xc8                @ 0225FFC8 c810a0e3
    mov      r0, #0                   @ 0225FFCC 0000a0e3
    str      r1, [r4, #0x40]          @ 0225FFD0 401084e5
    str      r0, [r4, #0x44]          @ 0225FFD4 440084e5
    pop      {r4, pc}                 @ 0225FFD8 1080bde8

@ ======================================================================
@ sub_0225FFDC  [arm]  addr=0x0225FFDC size=0x304  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02256FAC, sub_022588F0, sub_022565A0, sub_022562E8, sub_02258E64
@   - Called from 0 known site(s)
@ ======================================================================
sub_0225FFDC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0225FFDC f04f2de9
    sub      sp, sp, #0x2c            @ 0225FFE0 2cd04de2
    mov      sl, r0                   @ 0225FFE4 00a0a0e1
    mov      r7, #1                   @ 0225FFE8 0170a0e3
    mov      r4, #0                   @ 0225FFEC 0040a0e3
    bl       touch_get_x              @ 0225FFF0 ee6cf8eb
    mov      r6, r0                   @ 0225FFF4 0060a0e1
    bl       touch_get_y              @ 0225FFF8 f06cf8eb
    mov      r5, r0                   @ 0225FFFC 0050a0e1
    bl       touch_get_flag           @ 02260000 d66cf8eb
    cmp      r0, #0                   @ 02260004 000050e3
    bne      loc_02260040             @ 02260008 0c00001a
    ldr      r0, [sl, #0x44]          @ 0226000C 44009ae5
    cmp      r0, #0                   @ 02260010 000050e3
    addeq    sp, sp, #0x2c            @ 02260014 2cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02260018 f08fbd08
    ldr      r1, [pc, #0x46c]         @ 0226001C 6c149fe5
    ldr      r0, [sl, #0x8c]          @ 02260020 8c009ae5
    mov      r2, r1                   @ 02260024 0120a0e1
    bl       obj_set_position         @ 02260028 8d93f8eb
    mov      r0, #0xc8                @ 0226002C c800a0e3
    add      sp, sp, #0x2c            @ 02260030 2cd08de2
    str      r0, [sl, #0x40]          @ 02260034 40008ae5
    str      r4, [sl, #0x44]          @ 02260038 44408ae5
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226003C f08fbde8
loc_02260040:
    add      r2, sp, #0x28            @ 02260040 28208de2
    add      r3, sp, #0x24            @ 02260044 24308de2
    mov      r0, r6                   @ 02260048 0600a0e1
    mov      r1, r5                   @ 0226004C 0510a0e1
    bl       sub_02256FAC             @ 02260050 d5dbffeb
    ldr      r1, [sl, #0x40]          @ 02260054 40109ae5
    cmp      r1, #0xc8                @ 02260058 c80051e3
    beq      loc_02260070             @ 0226005C 0300000a
    cmp      r1, #0x190               @ 02260060 190e51e3
    beq      loc_02260104             @ 02260064 2600000a
    add      sp, sp, #0x2c            @ 02260068 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226006C f08fbde8
loc_02260070:
    ldr      r0, [sl, #0x44]          @ 02260070 44009ae5
    cmp      r0, #0                   @ 02260074 000050e3
    addne    sp, sp, #0x2c            @ 02260078 2cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226007C f08fbd18
    ldr      r0, [sl, #0x8c]          @ 02260080 8c009ae5
    mov      r1, r6                   @ 02260084 0610a0e1
    mov      r2, r5                   @ 02260088 0520a0e1
    bl       obj_set_position         @ 0226008C 7493f8eb
    ldr      r0, [sl, #0x8c]          @ 02260090 8c009ae5
    mov      r1, r4                   @ 02260094 0410a0e1
    mov      r3, r4                   @ 02260098 0430a0e1
    sub      r2, r4, #1               @ 0226009C 012044e2
    bl       sub_02084F14             @ 022600A0 9b93f8eb
    str      r7, [sl, #0x44]          @ 022600A4 44708ae5
    str      r4, [sl, #0x4c]          @ 022600A8 4c408ae5
    ldr      r0, [sp, #0x28]          @ 022600AC 28009de5
    ldr      r1, [sl, #0x30]          @ 022600B0 30109ae5
    str      r0, [sl, #0x58]          @ 022600B4 58008ae5
    ldr      r2, [sp, #0x24]          @ 022600B8 24209de5
    mov      r0, #0x190               @ 022600BC 190ea0e3
    str      r2, [sl, #0x5c]          @ 022600C0 5c208ae5
    str      r4, [sl, #0x60]          @ 022600C4 60408ae5
    str      r4, [sl, #0x6c]          @ 022600C8 6c408ae5
    str      r4, [sl, #0x64]          @ 022600CC 64408ae5
    str      r4, [sl, #0x68]          @ 022600D0 68408ae5
    str      r4, [sl, #0x50]          @ 022600D4 50408ae5
    ldr      r1, [r1, #0x10]          @ 022600D8 101091e5
    ldrsh    r1, [r1, #0xe]           @ 022600DC fe10d1e1
    str      r1, [sl, #0x54]          @ 022600E0 54108ae5
    str      r4, [sl, #0x48]          @ 022600E4 48408ae5
    str      r0, [sl, #0x40]          @ 022600E8 40008ae5
    str      r4, [sl, #0x70]          @ 022600EC 70408ae5
    str      r6, [sl, #0x74]          @ 022600F0 74608ae5
    str      r5, [sl, #0x78]          @ 022600F4 78508ae5
    bl       sub_022588F0             @ 022600F8 fce1ffeb
    add      sp, sp, #0x2c            @ 022600FC 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02260100 f08fbde8
loc_02260104:
    ldr      r0, [sl, #0x78]          @ 02260104 78009ae5
    ldr      r1, [sl, #0x74]          @ 02260108 74109ae5
    sub      r2, r5, r0               @ 0226010C 002045e0
    mul      r0, r2, r2               @ 02260110 920200e0
    sub      r2, r6, r1               @ 02260114 012046e0
    mla      r1, r2, r2, r0           @ 02260118 920221e0
    ldr      r2, [sl, #0x70]          @ 0226011C 70209ae5
    ldr      r0, [sl, #0x50]          @ 02260120 50009ae5
    add      r1, r2, r1               @ 02260124 011082e0
    sub      r0, r0, #1               @ 02260128 010040e2
    str      r1, [sl, #0x70]          @ 0226012C 70108ae5
    str      r6, [sl, #0x74]          @ 02260130 74608ae5
    str      r5, [sl, #0x78]          @ 02260134 78508ae5
    str      r0, [sl, #0x50]          @ 02260138 50008ae5
    cmp      r0, #1                   @ 0226013C 010050e3
    bge      loc_022601E0             @ 02260140 260000aa
    asr      r0, r1, #2               @ 02260144 4101a0e1
    add      r0, r1, r0, lsr #29      @ 02260148 a00e81e0
    asr      r0, r0, #3               @ 0226014C c001a0e1
    mov      r7, r4                   @ 02260150 0470a0e1
    cmp      r0, #1                   @ 02260154 010050e3
    mov      r1, #8                   @ 02260158 0810a0e3
    str      r7, [sl, #0x70]          @ 0226015C 70708ae5
    ldr      r0, [sl, #0x48]          @ 02260160 48009ae5
    movge    r7, #1                   @ 02260164 0170a0a3
    str      r1, [sl, #0x50]          @ 02260168 50108ae5
    cmp      r7, r0                   @ 0226016C 000057e1
    beq      loc_0226018C             @ 02260170 0500000a
    ldr      r0, [sl, #0x4c]          @ 02260174 4c009ae5
    add      r0, r0, #1               @ 02260178 010080e2
    cmp      r0, #2                   @ 0226017C 020050e3
    str      r0, [sl, #0x4c]          @ 02260180 4c008ae5
    mvnlt    r7, #0                   @ 02260184 0070e0b3
    b        loc_02260190             @ 02260188 000000ea
loc_0226018C:
    str      r4, [sl, #0x4c]          @ 0226018C 4c408ae5
loc_02260190:
    cmn      r7, #1                   @ 02260190 010077e3
    ldrne    r0, [sl, #0x48]          @ 02260194 48009a15
    cmpne    r0, r7                   @ 02260198 07005011
    beq      loc_022601E0             @ 0226019C 0f00000a
    cmp      r7, #1                   @ 022601A0 010057e3
    bne      loc_022601B4             @ 022601A4 0200001a
    ldr      r0, [sl, #0x8c]          @ 022601A8 8c009ae5
    mov      r1, #0                   @ 022601AC 0010a0e3
    b        loc_022601C4             @ 022601B0 030000ea
loc_022601B4:
    cmp      r7, #2                   @ 022601B4 020057e3
    bne      loc_022601C8             @ 022601B8 0200001a
    ldr      r0, [sl, #0x8c]          @ 022601BC 8c009ae5
    .thumb
loc_022601C0:
    asrs     r1, r0, #0x20            @ 022601C0 0110
    b        loc_02260906             @ 022601C2 a0e3
    .arm
loc_022601C4:
    bl       sub_02084F00             @ 022601C4 4d93f8eb
loc_022601C8:
    ldr      r0, [sl, #0x30]          @ 022601C8 30009ae5
    ldr      r0, [r0, #0x10]          @ 022601CC 100090e5
    ldrsh    r0, [r0, #0xe]           @ 022601D0 fe00d0e1
    str      r0, [sl, #0x54]          @ 022601D4 54008ae5
    str      r4, [sl, #0x4c]          @ 022601D8 4c408ae5
    str      r7, [sl, #0x48]          @ 022601DC 48708ae5
loc_022601E0:
    ldr      r0, [sl, #0x48]          @ 022601E0 48009ae5
    cmp      r0, #0                   @ 022601E4 000050e3
    beq      loc_022601FC             @ 022601E8 0300000a
    ldr      r0, [sl, #0x8c]          @ 022601EC 8c009ae5
    mov      r1, r6                   @ 022601F0 0610a0e1
    mov      r2, r5                   @ 022601F4 0520a0e1
    b        loc_02260208             @ 022601F8 020000ea
loc_022601FC:
    ldr      r1, [pc, #0x28c]         @ 022601FC 8c129fe5
    ldr      r0, [sl, #0x8c]          @ 02260200 8c009ae5
    mov      r2, r1                   @ 02260204 0120a0e1
loc_02260208:
    bl       obj_set_position         @ 02260208 1593f8eb
    ldr      r0, [sl, #0x48]          @ 0226020C 48009ae5
    cmp      r0, #0                   @ 02260210 000050e3
    ldrne    r0, [sl, #0x54]          @ 02260214 54009a15
    subne    r0, r0, #1               @ 02260218 01004012
    strne    r0, [sl, #0x54]          @ 0226021C 54008a15
    cmpne    r0, #1                   @ 02260220 01005013
    addge    sp, sp, #0x2c            @ 02260224 2cd08da2
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02260228 f08fbda8
    mov      r0, #0x100               @ 0226022C 010ca0e3
    mvn      r8, #0                   @ 02260230 0080e0e3
    bl       sub_022565A0             @ 02260234 d9d8ffeb
    mov      fp, r0                   @ 02260238 00b0a0e1
    mov      r0, #0x80                @ 0226023C 8000a0e3
    bl       sub_022565A0             @ 02260240 d6d8ffeb
    str      r0, [sp, #0x10]          @ 02260244 10008de5
    mov      r0, #0x40                @ 02260248 4000a0e3
    bl       sub_022565A0             @ 0226024C d3d8ffeb
    str      r0, [sp, #0xc]           @ 02260250 0c008de5
    ldr      r0, [sp, #0x28]          @ 02260254 28009de5
    ldr      r1, [sp, #0x24]          @ 02260258 24109de5
    mov      r2, #5                   @ 0226025C 0520a0e3
    sub      r0, r0, #2               @ 02260260 020040e2
    sub      r1, r1, #2               @ 02260264 021041e2
    mov      r3, r2                   @ 02260268 0230a0e1
    bl       sub_022562E8             @ 0226026C 1dd8ffeb
    bl       sub_022588F0             @ 02260270 9ee1ffeb
    ldr      r0, [sl, #0x48]          @ 02260274 48009ae5
    cmp      r0, #1                   @ 02260278 010050e3
    bne      loc_022602A4             @ 0226027C 0800001a
    ldr      r0, [sl, #0x30]          @ 02260280 30009ae5
    ldr      r1, [sp, #0x28]          @ 02260284 28109de5
    ldr      r0, [r0, #0x10]          @ 02260288 100090e5
    ldr      r2, [sp, #0x24]          @ 0226028C 24209de5
    ldrsh    r0, [r0, #2]             @ 02260290 f200d0e1
    bl       sub_02258E64             @ 02260294 f2e2ffeb
    cmp      r0, #0                   @ 02260298 000050e3
    movne    r8, #1                   @ 0226029C 0180a013
    b        loc_0226035C             @ 022602A0 2d0000ea
loc_022602A4:
    cmp      r0, #2                   @ 022602A4 020050e3
    bne      loc_0226035C             @ 022602A8 2b00001a
    ldr      r0, [sl, #0x30]          @ 022602AC 30009ae5
    ldr      r1, [sp, #0x28]          @ 022602B0 28109de5
    ldr      r0, [r0, #0x10]          @ 022602B4 100090e5
    ldr      r2, [sp, #0x24]          @ 022602B8 24209de5
    ldrsh    r0, [r0, #8]             @ 022602BC f800d0e1
    bl       sub_02258E64             @ 022602C0 e7e2ffeb
    cmp      r0, #0                   @ 022602C4 000050e3
    movne    r8, #1                   @ 022602C8 0180a013
    mov      sb, #0                   @ 022602CC 0090a0e3
    add      r7, sp, #0x1c            @ 022602D0 1c708de2
    add      r6, sp, #0x20            @ 022602D4 20608de2
    mov      r4, #0x1b                @ 022602D8 1b40a0e3
    mov      r5, #6                   @ 022602DC 0650a0e3

@ ======================================================================
@ sub_022602E0  [arm]  addr=0x022602E0 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02259898, sub_02260350, sub_02258E64
@   - Called from 1 known site(s)
@ ======================================================================
sub_022602E0:
    .arm
    str      r7, [sp]                 @ 022602E0 00708de5
    ldr      r0, [sp, #0x28]          @ 022602E4 28009de5
    ldr      r1, [sp, #0x24]          @ 022602E8 24109de5
    mov      r2, sb                   @ 022602EC 0920a0e1
    mov      r3, r6                   @ 022602F0 0630a0e1
    bl       sub_02259898             @ 022602F4 67e5ffeb
    ldr      r1, [sp, #0x20]          @ 022602F8 20109de5
    cmp      r1, #2                   @ 022602FC 020051e3
    blt      sub_02260350             @ 02260300 120000ba
    cmp      r1, #0x1b                @ 02260304 1b0051e3
    bge      sub_02260350             @ 02260308 100000aa
    ldr      r2, [sp, #0x1c]          @ 0226030C 1c209de5
    cmp      r2, #2                   @ 02260310 020052e3
    blt      sub_02260350             @ 02260314 0d0000ba
    cmp      r2, #0x14                @ 02260318 140052e3
    bge      sub_02260350             @ 0226031C 0b0000aa
    mla      r3, r2, r4, r1           @ 02260320 921423e0
    ldr      r0, [sl, #0x38]          @ 02260324 38009ae5
    ldr      r0, [r0, #0x20]          @ 02260328 200090e5
    mla      r0, r3, r5, r0           @ 0226032C 930520e0
    ldrh     r0, [r0, #4]             @ 02260330 b400d0e1
    lsl      r0, r0, #0x1f            @ 02260334 800fa0e1
    lsrs     r0, r0, #0x1f            @ 02260338 a00fb0e1
    ldr      r0, [sl, #0x30]          @ 0226033C 30009ae5
    addne    r8, r8, #1               @ 02260340 01808812
    ldr      r0, [r0, #0x10]          @ 02260344 100090e5
    ldrsh    r0, [r0, #0xc]           @ 02260348 fc00d0e1
    bl       sub_02258E64             @ 0226034C c4e2ffeb

@ ======================================================================
@ sub_02260350  [arm]  addr=0x02260350 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022602E0, sub_022603F0, thunk_02256558, sub_02256F70, sub_02254FF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02260350:
    .arm
    add      sb, sb, #1               @ 02260350 019089e2
    cmp      sb, #6                   @ 02260354 060059e3
    blt      sub_022602E0             @ 02260358 e0ffffba
loc_0226035C:
    cmp      r8, #0                   @ 0226035C 000058e3
    mov      r4, #0                   @ 02260360 0040a0e3
    ble      sub_022603F0             @ 02260364 210000da
    bl       thunk_02256558           @ 02260368 7ad8ffeb
    mov      r5, r0                   @ 0226036C 0050a0e1
    ldr      r0, [sp, #0x28]          @ 02260370 28009de5
    ldr      r1, [sp, #0x24]          @ 02260374 24109de5
    add      r2, sp, #0x18            @ 02260378 18208de2
    add      r3, sp, #0x14            @ 0226037C 14308de2
    bl       sub_02256F70             @ 02260380 fadaffeb
    ldr      r2, [sp, #0x28]          @ 02260384 28209de5
    ldr      r1, [sp, #0x24]          @ 02260388 24109de5
    mov      r0, #0x1b                @ 0226038C 1b00a0e3
    mla      r2, r1, r0, r2           @ 02260390 912022e0
    ldr      r3, [sl, #0x3c]          @ 02260394 3c309ae5
    mov      r0, #6                   @ 02260398 0600a0e3
    ldr      r1, [r3, #0x20]          @ 0226039C 201093e5
    mov      r6, #2                   @ 022603A0 0260a0e3
    mla      r0, r2, r0, r1           @ 022603A4 921020e0
    ldrsh    r0, [r0, #2]             @ 022603A8 f200d0e1
    mov      r7, #0x20                @ 022603AC 2070a0e3
    cmp      r0, #0                   @ 022603B0 000050e3
    mov      r0, r6                   @ 022603B4 0600a0e1
    moveq    r7, #0x40                @ 022603B8 4070a003
    bl       sub_020791F4             @ 022603BC 8c63f8eb
    str      r0, [sp]                 @ 022603C0 00008de5
    sub      r0, r6, #3               @ 022603C4 030046e2
    stmib    sp, {r0, r7}             @ 022603C8 81008de9
    ldr      r1, [sp, #0x18]          @ 022603CC 18109de5
    ldr      r2, [sp, #0x14]          @ 022603D0 14209de5
    ldr      r0, [r5, #0x30]          @ 022603D4 300095e5
    add      r1, r1, #5               @ 022603D8 051081e2
    add      r2, r2, #4               @ 022603DC 042082e2
    mov      r3, #8                   @ 022603E0 0830a0e3
    bl       sub_02254FF0             @ 022603E4 01d3ffeb
    mov      r0, #0x100               @ 022603E8 010ca0e3
    b        loc_02260404             @ 022603EC 040000ea

@ ======================================================================
@ sub_022603F0  [arm]  addr=0x022603F0 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0225C4A4, sub_022559BC, sub_022589B8, sub_02257FBC, sub_0225981C, sub_02258BB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_022603F0:
    .arm
    mov      r0, #8                   @ 022603F0 0800a0e3
    mov      r1, #0x78                @ 022603F4 7810a0e3
    mov      r2, r4                   @ 022603F8 0420a0e1
    bl       sub_0225C4A4             @ 022603FC 28f0ffeb
    mov      r0, #0x200               @ 02260400 020ca0e3
loc_02260404:
    bl       sub_022559BC             @ 02260404 6cd5ffeb
    mov      r0, fp                   @ 02260408 0b00a0e1
    bl       sub_022589B8             @ 0226040C 69e1ffeb
    mov      r0, fp                   @ 02260410 0b00a0e1
    bl       sub_02257FBC             @ 02260414 e8deffeb
    ldr      r0, [fp, #8]             @ 02260418 08009be5
    ldr      r1, [fp, #0x1c]          @ 0226041C 1c109be5
    bl       sub_0225981C             @ 02260420 fde4ffeb
    ldr      r0, [sp, #0x10]          @ 02260424 10009de5
    mov      r1, r4                   @ 02260428 0410a0e1
    bl       sub_02258BB8             @ 0226042C e1e1ffeb
    ldr      r0, [sp, #0x10]          @ 02260430 10009de5
    bl       sub_02257FBC             @ 02260434 e0deffeb
    ldr      r0, [sp, #0x10]          @ 02260438 10009de5
    ldr      r1, [sp, #0x10]          @ 0226043C 10109de5
    ldr      r0, [r0, #8]             @ 02260440 080090e5
    ldr      r1, [r1, #0x1c]          @ 02260444 1c1091e5
    bl       sub_0225981C             @ 02260448 f3e4ffeb
    ldr      r0, [sp, #0xc]           @ 0226044C 0c009de5
    .thumb
loc_02260450:
    asrs     r3, r1, #0x20            @ 02260450 0b10
    b        loc_02260796             @ 02260452 a0e1
    .word    0xE1A02004          @ 02260454
    .word    0xEBFFE300          @ 02260458
    .word    0xE59D000C          @ 0226045C
    .word    0xEBFFE36D          @ 02260460
    .word    0xE59D000C          @ 02260464
    .word    0xE59D100C          @ 02260468
    .word    0xE5900008          @ 0226046C
    .word    0xE591101C          @ 02260470
    .word    0xEBFFE4E8          @ 02260474
    .word    0xE59A0030          @ 02260478
    .word    0xE5900010          @ 0226047C
    .word    0xE1D000FE          @ 02260480
    .word    0xE58A0054          @ 02260484
    .word    0xE28DD02C          @ 02260488
    .word    0xE8BD8FF0          @ 0226048C
    .word    0x000003E7          @ 02260490
    .word    0xE59FC014          @ 02260494
    .word    0xE3A01000          @ 02260498
    .word    0xE3A020C8          @ 0226049C
    .word    0xE5802040          @ 022604A0
    .word    0xE5801044          @ 022604A4
    .word    0xE5801058          @ 022604A8
    .word    0xE12FFF1C          @ 022604AC
    .word    0x022588F0          @ 022604B0 | func pointer -> sub_022588F0

@ ======================================================================
@ sub_022604B4  [arm]  addr=0x022604B4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_022559D4, thunk_02256558, sub_02254F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_022604B4:
    .arm
    push     {r3, r4, r5, lr}         @ 022604B4 38402de9
    mov      r5, r0                   @ 022604B8 0050a0e1
    ldr      r0, [r5, #0x90]          @ 022604BC 900095e5
    mvn      r4, #0                   @ 022604C0 0040e0e3
    cmp      r0, r4                   @ 022604C4 040050e1
    popeq    {r3, r4, r5, pc}         @ 022604C8 3880bd08
    bl       sub_022559D4             @ 022604CC 40d5ffeb
    add      r1, r4, #0x3e8           @ 022604D0 fa1f84e2
    ldr      r0, [r5, #0x90]          @ 022604D4 900095e5
    mov      r2, r1                   @ 022604D8 0120a0e1
    bl       obj_set_position         @ 022604DC 6092f8eb
    mov      r0, #0                   @ 022604E0 0000a0e3
    mov      r1, #0xc8                @ 022604E4 c810a0e3
    str      r1, [r5, #0x40]          @ 022604E8 401085e5
    str      r0, [r5, #0x44]          @ 022604EC 440085e5
    str      r0, [r5, #0x58]          @ 022604F0 580085e5
    bl       thunk_02256558           @ 022604F4 17d8ffeb
    cmp      r0, #0                   @ 022604F8 000050e3
    popeq    {r3, r4, r5, pc}         @ 022604FC 3880bd08
    ldr      r0, [r0, #0x30]          @ 02260500 300090e5
    bl       sub_02254F1C             @ 02260504 84d2ffeb
    pop      {r3, r4, r5, pc}         @ 02260508 3880bde8

@ ======================================================================
@ ov0_touch_update  [arm]  addr=0x0226050C size=0x400  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_022538E8, sub_022559D4, sub_02256FAC
@   - Called from 0 known site(s)
@ ======================================================================
ov0_touch_update:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0226050C f84f2de9
    sub      sp, sp, #0x28            @ 02260510 28d04de2
    mov      sl, r0                   @ 02260514 00a0a0e1
    mov      r6, #0                   @ 02260518 0060a0e3
    bl       touch_get_x              @ 0226051C a36bf8eb
    mov      r5, r0                   @ 02260520 0050a0e1
    bl       touch_get_y              @ 02260524 a56bf8eb
    mov      r4, r0                   @ 02260528 0040a0e1
    bl       touch_get_flag           @ 0226052C 8b6bf8eb
    cmp      r0, #0                   @ 02260530 000050e3
    beq      loc_02260544             @ 02260534 0200000a
    bl       sub_022538E8             @ 02260538 eaccffeb
    cmp      r0, #0                   @ 0226053C 000050e3
    beq      loc_02260580             @ 02260540 0e00000a
loc_02260544:
    ldr      r0, [sl, #0x44]          @ 02260544 44009ae5
    cmp      r0, #0                   @ 02260548 000050e3
    addeq    sp, sp, #0x28            @ 0226054C 28d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02260550 f88fbd08
    bl       sub_022559D4             @ 02260554 1ed5ffeb
    ldr      r1, [pc, #0x3a0]         @ 02260558 a0139fe5
    ldr      r0, [sl, #0x90]          @ 0226055C 90009ae5
    mov      r2, r1                   @ 02260560 0120a0e1
    bl       obj_set_position         @ 02260564 3e92f8eb
    mov      r0, #0xc8                @ 02260568 c800a0e3
    add      sp, sp, #0x28            @ 0226056C 28d08de2
    str      r0, [sl, #0x40]          @ 02260570 40008ae5
    str      r6, [sl, #0x44]          @ 02260574 44608ae5
    str      r6, [sl, #0x58]          @ 02260578 58608ae5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226057C f88fbde8
loc_02260580:
    ldr      r1, [sl, #0x40]          @ 02260580 40109ae5
    cmp      r1, #0xc8                @ 02260584 c80051e3
    beq      loc_0226059C             @ 02260588 0300000a
    cmp      r1, #0x190               @ 0226058C 190e51e3
    beq      loc_022605E4             @ 02260590 1300000a
    add      sp, sp, #0x28            @ 02260594 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02260598 f88fbde8
loc_0226059C:
    ldr      r0, [sl, #0x1c]          @ 0226059C 1c009ae5
    tst      r0, #8                   @ 022605A0 080010e3
    addne    sp, sp, #0x28            @ 022605A4 28d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 022605A8 f88fbd18
    ldr      r0, [sl, #0x90]          @ 022605AC 90009ae5
    mov      r1, r5                   @ 022605B0 0510a0e1
    mov      r2, r4                   @ 022605B4 0420a0e1
    bl       obj_set_position         @ 022605B8 2992f8eb
    mov      r1, #1                   @ 022605BC 0110a0e3
    mov      r0, #0x190               @ 022605C0 190ea0e3
    add      sp, sp, #0x28            @ 022605C4 28d08de2
    str      r1, [sl, #0x44]          @ 022605C8 44108ae5
    str      r5, [sl, #0x50]          @ 022605CC 50508ae5
    str      r4, [sl, #0x54]          @ 022605D0 54408ae5
    str      r5, [sl, #0x48]          @ 022605D4 48508ae5
    str      r4, [sl, #0x4c]          @ 022605D8 4c408ae5
    str      r0, [sl, #0x40]          @ 022605DC 40008ae5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 022605E0 f88fbde8
loc_022605E4:
    ldr      r1, [sl, #0x48]          @ 022605E4 48109ae5
    ldr      r0, [sl, #0x4c]          @ 022605E8 4c009ae5
    add      r2, r5, r1               @ 022605EC 012085e0
    add      r1, r4, r0               @ 022605F0 001084e0
    add      r0, r2, r2, lsr #31      @ 022605F4 a20f82e0
    add      r1, r1, r1, lsr #31      @ 022605F8 a11f81e0
    asr      r0, r0, #1               @ 022605FC c000a0e1
    asr      r1, r1, #1               @ 02260600 c110a0e1
    mov      r8, r6                   @ 02260604 0680a0e1
    add      r2, sp, #0x24            @ 02260608 24208de2
    add      r3, sp, #0x20            @ 0226060C 20308de2
    str      r0, [sl, #0x48]          @ 02260610 48008ae5
    str      r1, [sl, #0x4c]          @ 02260614 4c108ae5
    mov      sb, r8                   @ 02260618 0890a0e1
    bl       sub_02256FAC             @ 0226061C 62daffeb
    ldr      r0, [sl, #0x90]          @ 02260620 90009ae5
    ldr      r1, [sl, #0x48]          @ 02260624 48109ae5
    ldr      r2, [sl, #0x4c]          @ 02260628 4c209ae5
    bl       obj_set_position         @ 0226062C 0c92f8eb
    ldr      r0, [sl, #0x58]          @ 02260630 58009ae5
    add      r2, r0, #1               @ 02260634 012080e2
    lsr      r1, r2, #0x1f            @ 02260638 a21fa0e1
    rsb      r0, r1, r2, lsl #31      @ 0226063C 820f61e0
    adds     r0, r1, r0, ror #31      @ 02260640 e00f91e0
    addne    sp, sp, #0x28            @ 02260644 28d08d12
    str      r2, [sl, #0x58]          @ 02260648 58208ae5
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0226064C f88fbd18
    ldr      r1, [sl, #0x4c]          @ 02260650 4c109ae5
    ldr      r0, [sl, #0x54]          @ 02260654 54009ae5
    ldr      r2, [sl, #0x48]          @ 02260658 48209ae5
    sub      r1, r1, r0               @ 0226065C 001041e0
    mul      r0, r1, r1               @ 02260660 910100e0
    ldr      r1, [sl, #0x50]          @ 02260664 50109ae5
    sub      r1, r2, r1               @ 02260668 011042e0
    mla      r0, r1, r1, r0           @ 0226066C 910120e0
    cmp      r0, #4                   @ 02260670 040050e3
    movge    r0, #1                   @ 02260674 0100a0a3
    strge    r0, [sp, #0xc]           @ 02260678 0c008da5
    strlt    r8, [sp, #0xc]           @ 0226067C 0c808db5
    .thumb
    movs     r4, r1                   @ 02260680 0c00
    b        loc_022601C0             @ 02260682 9de5
    .word    0xE59D1020          @ 02260684
    .word    0xE3500000          @ 02260688
    .word    0xE59A0030          @ 0226068C
    .word    0xE3A02007          @ 02260690
    .word    0xE5900010          @ 02260694
    .word    0xE1A03002          @ 02260698
    .word    0x01D050F2          @ 0226069C
    .word    0x01D060F6          @ 022606A0
    .word    0xE2411003          @ 022606A4
    .word    0x11D050FC          @ 022606A8
    .word    0x11D061F0          @ 022606AC
    .word    0xE59D0024          @ 022606B0
    .word    0xE2400003          @ 022606B4
    .word    0xEBFFD70A          @ 022606B8
    .word    0xEBFFE08B          @ 022606BC
    .word    0xE3A07000          @ 022606C0
    .word    0xE28D4018          @ 022606C4
    .word    0xE3A0B006          @ 022606C8
    .word    0xE58D4000          @ 022606CC
    .word    0xE59D0024          @ 022606D0
    .word    0xE59D1020          @ 022606D4
    .word    0xE1A02007          @ 022606D8
    .word    0xE28D301C          @ 022606DC
    .word    0xEBFFE46C          @ 022606E0
    .word    0xE59D101C          @ 022606E4
    .word    0xE3510002          @ 022606E8
    .word    0xBA000014          @ 022606EC
    .word    0xE351001B          @ 022606F0
    .word    0xAA000012          @ 022606F4
    .word    0xE59D2018          @ 022606F8
    .word    0xE3520002          @ 022606FC
    .word    0xBA00000F          @ 02260700
    .word    0xE3520014          @ 02260704
    .word    0xAA00000D          @ 02260708
    .word    0xE3A0001B          @ 0226070C
    .word    0xE0231092          @ 02260710
    .word    0xE59AC038          @ 02260714
    .word    0xE59C0020          @ 02260718
    .word    0xE0200B93          @ 0226071C
    .word    0xE1D000B4          @ 02260720
    .word    0xE1A00F80          @ 02260724
    .word    0xE1B00FA0          @ 02260728
    .word    0x0A000004          @ 0226072C
    .word    0xE1A00006          @ 02260730
    .word    0xE3A09001          @ 02260734
    .word    0xEBFFE20D          @ 02260738
    .word    0xE3500000          @ 0226073C
    .word    0x12888001          @ 02260740
    .word    0xE2877001          @ 02260744
    .word    0xE3570007          @ 02260748
    .word    0xBAFFFFDE          @ 0226074C
    .word    0xE3A07000          @ 02260750
    .word    0xE28D6018          @ 02260754
    .word    0xE3A0B01B          @ 02260758
    .word    0xE3A04006          @ 0226075C
    .word    0xE58D6000          @ 02260760
    .word    0xE59D0024          @ 02260764
    .word    0xE59D1020          @ 02260768
    .word    0xE1A02007          @ 0226076C
    .word    0xE28D301C          @ 02260770
    .word    0xEBFFE458          @ 02260774
    .word    0xE59D101C          @ 02260778
    .word    0xE3510002          @ 0226077C
    .word    0xBA000013          @ 02260780
    .word    0xE351001B          @ 02260784
    .word    0xAA000011          @ 02260788
    .word    0xE59D2018          @ 0226078C
    .word    0xE3520002          @ 02260790
    .hword   0x000E              @ 02260794
loc_02260796:
    rev      r0, r0                   @ 02260796 00ba
    movs     r4, r2                   @ 02260798 1400
    b        loc_02260E42             @ 0226079A 52e3
    .word    0xAA00000C          @ 0226079C
    .word    0xE0231B92          @ 022607A0
    .word    0xE59A0038          @ 022607A4
    .word    0xE5900020          @ 022607A8
    .word    0xE0200493          @ 022607AC
    .word    0xE1D000B4          @ 022607B0
    .word    0xE1A00F80          @ 022607B4
    .word    0xE1B00FA0          @ 022607B8
    .word    0x0A000004          @ 022607BC
    .word    0xE1A00005          @ 022607C0
    .word    0xE3A09001          @ 022607C4
    .word    0xEBFFE1E9          @ 022607C8
    .word    0xE3500000          @ 022607CC
    .word    0x12888001          @ 022607D0
    .word    0xE2877001          @ 022607D4
    .word    0xE357000C          @ 022607D8
    .word    0xBAFFFFDF          @ 022607DC
    .word    0xE3580000          @ 022607E0
    .word    0xE3A05000          @ 022607E4
    .word    0xDA000020          @ 022607E8
    .word    0xEBFFD759          @ 022607EC
    .word    0xE1A06000          @ 022607F0
    .word    0xE59D0024          @ 022607F4
    .word    0xE59D1020          @ 022607F8
    .word    0xE28D2014          @ 022607FC
    .word    0xE28D3010          @ 02260800
    .word    0xEBFFD9D9          @ 02260804
    .word    0xE3A04003          @ 02260808
    .word    0xE1A00004          @ 0226080C
    .word    0xEBF86277          @ 02260810
    .word    0xE2800001          @ 02260814
    .word    0xE58D0000          @ 02260818
    .word    0xE2440004          @ 0226081C
    .word    0xE58D0004          @ 02260820
    .word    0xE3A00010          @ 02260824
    .word    0xE58D0008          @ 02260828
    .word    0xE59D1014          @ 0226082C
    .word    0xE59D2010          @ 02260830
    .word    0xE5960030          @ 02260834
    .word    0xE2811005          @ 02260838
    .word    0xE2822004          @ 0226083C
    .word    0xE3A03008          @ 02260840
    .word    0xEBFFD1E9          @ 02260844
    .word    0xE59A1030          @ 02260848
    .word    0xE2840FDE          @ 0226084C
    .word    0xE1D110F0          @ 02260850
    .word    0xE1510000          @ 02260854
    .word    0x1A000002          @ 02260858
    .word    0xE3A00501          @ 0226085C
    .word    0xEBFFD455          @ 02260860
    .word    0xEA000007          @ 02260864
    .word    0xE3A00A01          @ 02260868
    .word    0xEAFFFFFB          @ 0226086C
    .word    0xE3590000          @ 02260870
    .word    0x1A000003          @ 02260874
    .word    0xE3A00009          @ 02260878
    .word    0xE3A01078          @ 0226087C
    .word    0xE1A02005          @ 02260880
    .word    0xEBFFEF06          @ 02260884
    .word    0xE59A1030          @ 02260888
    .word    0xE59F0070          @ 0226088C
    .word    0xE1D110F0          @ 02260890
    .word    0xE1510000          @ 02260894
    .word    0x1A000001          @ 02260898
    .word    0xE3A00602          @ 0226089C
    .word    0xEA000000          @ 022608A0
    .word    0xE3A00B02          @ 022608A4
    .word    0xEBFFD443          @ 022608A8
    .word    0xE3A00040          @ 022608AC
    .word    0xEBFFD73A          @ 022608B0
    .word    0xE1A04000          @ 022608B4
    .word    0xE3A00C01          @ 022608B8
    .word    0xEBFFD737          @ 022608BC
    .word    0xE1A01000          @ 022608C0
    .word    0xE1A00004          @ 022608C4
    .word    0xE1A02005          @ 022608C8
    .word    0xEBFFE1E3          @ 022608CC
    .word    0xE1A00004          @ 022608D0
    .word    0xEBFFE250          @ 022608D4
    .word    0xE5940008          @ 022608D8
    .word    0xE594101C          @ 022608DC
    .word    0xEBFFE3CD          @ 022608E0
    .word    0xE59D300C          @ 022608E4
    .word    0xE59F2018          @ 022608E8
    .word    0xE1A00005          @ 022608EC
    .word    0xE3A0100A          @ 022608F0
    .word    0xEBF86AC4          @ 022608F4
    .word    0xE28DD028          @ 022608F8
    .word    0xE8BD8FF8          @ 022608FC
    .word    0x000003E7          @ 02260900
    .hword   0x037B              @ 02260904
loc_02260906:
    movs     r0, r0                   @ 02260906 0000
    subs     r1, #0                   @ 02260908 0039
    lsls     r6, r4, #8               @ 0226090A 2602

@ ======================================================================
@ thunk_0226090C  [thumb]  addr=0x0226090C size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 6 known site(s)
@ ======================================================================
thunk_0226090C:
    .thumb
    movs     r0, #8                   @ 0226090C 0820
    b        loc_02260450             @ 0226090E 9fe5
    .word    0xE3A01014          @ 02260910
    .word    0xE0202091          @ 02260914
    .word    0xE12FFF1E          @ 02260918
    .word    0x02263860          @ 0226091C

@ ======================================================================
@ sub_02260920  [arm]  addr=0x02260920 size=0xA84  category=unknown
@   - Contains a loop
@   - Calls: thunk_0226090C
@   - Called from 4 known site(s)
@ ======================================================================
sub_02260920:
    .arm
    push     {r4, r5, r6, lr}         @ 02260920 70402de9
    mvn      r6, #0                   @ 02260924 0060e0e3
    cmp      r0, r6                   @ 02260928 060050e1
    beq      loc_02260970             @ 0226092C 0f00000a
    ldr      r1, [pc, #0x40]          @ 02260930 40109fe5 | ptr 0x022637FE
    lsl      r2, r0, #2               @ 02260934 0021a0e1
    ldrsh    r0, [r1, r2]             @ 02260938 f20091e1
    ldr      r1, [pc, #0x38]          @ 0226093C 38109fe5 | ptr 0x022637FC
    subs     r5, r0, #1               @ 02260940 015050e2
    ldrsh    r4, [r1, r2]             @ 02260944 f24091e1
    bmi      loc_02260970             @ 02260948 0800004a
loc_0226094C:
    add      r0, r4, r5               @ 0226094C 050084e0
    bl       thunk_0226090C           @ 02260950 edffffeb
    ldrsh    r0, [r0]                 @ 02260954 f000d0e1
    bl       sub_020AD3BC             @ 02260958 9732f9eb
    cmp      r0, #0                   @ 0226095C 000050e3
    addgt    r6, r4, r5               @ 02260960 056084c0
    bgt      loc_02260970             @ 02260964 010000ca
    subs     r5, r5, #1               @ 02260968 015055e2
    bpl      loc_0226094C             @ 0226096C f6ffff5a
loc_02260970:
    mov      r0, r6                   @ 02260970 0600a0e1
    pop      {r4, r5, r6, pc}         @ 02260974 7080bde8
    .word    0x022637FE          @ 02260978
    .word    0x022637FC          @ 0226097C
    .word    0x00001022          @ 02260980
    .word    0x00001023          @ 02260984
    .word    0x00000000          @ 02260988
    .word    0x00180020          @ 0226098C
    .word    0x000A0006          @ 02260990
    .word    0x003B0000          @ 02260994
    .word    0x000A0014          @ 02260998
    .word    0x00000000          @ 0226099C
    .word    0x00180020          @ 022609A0
    .word    0x00080006          @ 022609A4
    .word    0x00000000          @ 022609A8
    .word    0x00090020          @ 022609AC
    .word    0x00020014          @ 022609B0
    .word    0x00000000          @ 022609B4
    .word    0x00180020          @ 022609B8
    .word    0x00000020          @ 022609BC
    .word    0x00090014          @ 022609C0
    .word    0x00000020          @ 022609C4
    .word    0x00020014          @ 022609C8
    .word    0x000C0020          @ 022609CC
    .word    0x00020014          @ 022609D0
    .word    0x00700030          @ 022609D4
    .word    0x00100010          @ 022609D8
    .word    0x00700058          @ 022609DC
    .word    0x00100010          @ 022609E0
    .word    0x00AC0008          @ 022609E4
    .word    0x00180038          @ 022609E8
    .word    0x00AC0048          @ 022609EC
    .word    0x00180038          @ 022609F0
    .word    0xFFFFFFFF          @ 022609F4
    .word    0xFFFFFFFF          @ 022609F8
    .word    0x00000B4C          @ 022609FC
    .word    0x00000B4D          @ 02260A00
    .word    0x00000B4E          @ 02260A04
    .word    0x00300028          @ 02260A08
    .word    0x001800B0          @ 02260A0C
    .word    0x00500028          @ 02260A10
    .word    0x001800B0          @ 02260A14
    .word    0x00700028          @ 02260A18
    .word    0x001800B0          @ 02260A1C
    .word    0x00900028          @ 02260A20
    .word    0x001800B0          @ 02260A24
    .word    0x00AA0008          @ 02260A28
    .word    0x0018003C          @ 02260A2C
    .word    0xFFFFFFFF          @ 02260A30
    .word    0xFFFFFFFF          @ 02260A34
    .word    0x00AA0008          @ 02260A38
    .word    0x0018003C          @ 02260A3C
    .word    0xFFFFFFFF          @ 02260A40
    .word    0xFFFFFFFF          @ 02260A44
    .word    0xFFFFFFEF          @ 02260A48
    .word    0x00000000          @ 02260A4C
    .word    0xFFFFFFEF          @ 02260A50
    .word    0x00000000          @ 02260A54
    .word    0x00000000          @ 02260A58
    .word    0x00000000          @ 02260A5C
    .word    0x00000000          @ 02260A60
    .word    0x00000000          @ 02260A64
    .word    0x00000000          @ 02260A68
    .word    0x00000000          @ 02260A6C
    .word    0xFFFFFFEF          @ 02260A70
    .word    0x00000000          @ 02260A74
    .word    0x00000010          @ 02260A78
    .word    0x00000000          @ 02260A7C
    .word    0x00000010          @ 02260A80
    .word    0x00000000          @ 02260A84
    .word    0x00000021          @ 02260A88
    .word    0x00000000          @ 02260A8C
    .word    0x00000021          @ 02260A90
    .word    0x00000000          @ 02260A94
    .word    0x00000021          @ 02260A98
    .word    0x00000000          @ 02260A9C
    .word    0x00000010          @ 02260AA0
    .word    0x00000000          @ 02260AA4
    .word    0x00A80098          @ 02260AA8
    .word    0x000000BA          @ 02260AAC
    .word    0x00000000          @ 02260AB0
    .word    0x00180020          @ 02260AB4
    .word    0x00000000          @ 02260AB8
    .word    0x00180020          @ 02260ABC
    .word    0x00000000          @ 02260AC0
    .word    0x00000001          @ 02260AC4
    .word    0x00000002          @ 02260AC8
    .word    0x00000003          @ 02260ACC
    .word    0xFFFFFF00          @ 02260AD0
    .word    0x00000000          @ 02260AD4
    .word    0x00000080          @ 02260AD8
    .word    0x00000000          @ 02260ADC
    .word    0x00000000          @ 02260AE0
    .word    0x00000000          @ 02260AE4
    .word    0x00000000          @ 02260AE8
    .word    0x00000000          @ 02260AEC
    .word    0xFFFFFF80          @ 02260AF0
    .word    0x00000000          @ 02260AF4
    .word    0x00000100          @ 02260AF8
    .word    0x00000000          @ 02260AFC
    .word    0x00000000          @ 02260B00
    .word    0x00020004          @ 02260B04
    .word    0x00000000          @ 02260B08
    .word    0x00020004          @ 02260B0C
    .word    0x00000000          @ 02260B10
    .word    0x00000000          @ 02260B14
    .word    0x00000000          @ 02260B18
    .word    0x00000000          @ 02260B1C
    .word    0x00800090          @ 02260B20
    .word    0x00680078          @ 02260B24
    .word    0x00480058          @ 02260B28
    .word    0x0002FFFF          @ 02260B2C
    .word    0x0A670000          @ 02260B30
    .word    0x00010007          @ 02260B34
    .word    0x00010A68          @ 02260B38
    .word    0x0A690002          @ 02260B3C
    .word    0x00030008          @ 02260B40
    .word    0x00030A6A          @ 02260B44
    .word    0x0A6B0004          @ 02260B48
    .word    0x00050006          @ 02260B4C
    .word    0x00040A6C          @ 02260B50
    .word    0x0A6D0006          @ 02260B54
    .word    0x00070009          @ 02260B58
    .word    0x00050A6E          @ 02260B5C
    .word    0x0A6F0008          @ 02260B60
    .word    0x00000036          @ 02260B64
    .word    0x00000A5E          @ 02260B68
    .word    0x00000037          @ 02260B6C
    .word    0x00000A5F          @ 02260B70
    .word    0x00000034          @ 02260B74
    .word    0x00000A60          @ 02260B78
    .word    0x00000035          @ 02260B7C
    .word    0x00000A61          @ 02260B80
    .word    0x0000003A          @ 02260B84
    .word    0x00000A62          @ 02260B88
    .word    0x00000039          @ 02260B8C
    .word    0x00000A63          @ 02260B90
    .word    0x00000038          @ 02260B94
    .word    0x00000A64          @ 02260B98
    .word    0x0000003C          @ 02260B9C
    .word    0x00000A65          @ 02260BA0
    .word    0x0000003B          @ 02260BA4
    .word    0x00000A66          @ 02260BA8
    .word    0x00880150          @ 02260BAC
    .word    0x00D80150          @ 02260BB0
    .word    0x01380170          @ 02260BB4
    .word    0x007800B0          @ 02260BB8
    .word    0x009C00E0          @ 02260BBC
    .word    0x00E000E0          @ 02260BC0
    .word    0x011000A0          @ 02260BC4
    .word    0x014000A0          @ 02260BC8
    .word    0x01340108          @ 02260BCC
    .word    0x00F001A0          @ 02260BD0
    .word    0x01100120          @ 02260BD4
    .word    0x00E800B0          @ 02260BD8
    .word    0x00580190          @ 02260BDC
    .word    0x00880110          @ 02260BE0
    .word    0x005800B0          @ 02260BE4
    .word    0x01080170          @ 02260BE8
    .word    0x012800F0          @ 02260BEC
    .word    0x01000080          @ 02260BF0
    .word    0x00700160          @ 02260BF4
    .word    0x00A000E0          @ 02260BF8
    .word    0x00700080          @ 02260BFC
    .word    0x012800D0          @ 02260C00
    .word    0x04030201          @ 02260C04
    .word    0x08070605          @ 02260C08
    .word    0x0E0D0C09          @ 02260C0C
    .word    0x1211100F          @ 02260C10
    .word    0x16151413          @ 02260C14
    .word    0x1A191817          @ 02260C18
    .word    0x00001031          @ 02260C1C
    .word    0x10321025          @ 02260C20
    .word    0x10250001          @ 02260C24
    .word    0xFFFFFFFF          @ 02260C28
    .word    0xFFFFFFFF          @ 02260C2C
    .word    0xFFFFFFFF          @ 02260C30
    .word    0x00021033          @ 02260C34
    .word    0x10341025          @ 02260C38
    .word    0x10250003          @ 02260C3C
    .word    0x00041035          @ 02260C40
    .word    0x10361025          @ 02260C44
    .word    0x10250005          @ 02260C48
    .word    0x00061037          @ 02260C4C
    .word    0x10381025          @ 02260C50
    .word    0x10250007          @ 02260C54
    .word    0x00081039          @ 02260C58
    .word    0x103A1025          @ 02260C5C
    .word    0x10250009          @ 02260C60
    .word    0x00010002          @ 02260C64
    .word    0x0002001C          @ 02260C68
    .word    0x01000002          @ 02260C6C
    .word    0x00010003          @ 02260C70
    .word    0x00080001          @ 02260C74
    .word    0x00000002          @ 02260C78
    .word    0x00050900          @ 02260C7C
    .word    0x0000000A          @ 02260C80
    .word    0x00060014          @ 02260C84
    .word    0x01000000          @ 02260C88
    .word    0x10790003          @ 02260C8C
    .word    0x10771078          @ 02260C90
    .word    0x10751076          @ 02260C94
    .word    0x10731074          @ 02260C98
    .word    0x00560051          @ 02260C9C
    .word    0x00570050          @ 02260CA0
    .word    0x00550052          @ 02260CA4
    .word    0x00580053          @ 02260CA8
    .word    0x00000054          @ 02260CAC
    .word    0x00010042          @ 02260CB0
    .word    0x0013000F          @ 02260CB4
    .word    0x00080034          @ 02260CB8
    .word    0x00000005          @ 02260CBC
    .word    0x00000000          @ 02260CC0
    .word    0x00140042          @ 02260CC4
    .word    0x00140000          @ 02260CC8
    .word    0x000C003B          @ 02260CCC
    .word    0x00000008          @ 02260CD0
    .word    0x00000000          @ 02260CD4
    .word    0x00000042          @ 02260CD8
    .word    0x00200000          @ 02260CDC
    .word    0x00200010          @ 02260CE0
    .word    0x00010007          @ 02260CE4
    .word    0x02260C80          @ 02260CE8
    .word    0x00010042          @ 02260CEC
    .word    0x00200006          @ 02260CF0
    .word    0x001E0017          @ 02260CF4
    .word    0x00040011          @ 02260CF8
    .word    0x02260DF6          @ 02260CFC
    .word    0x00000042          @ 02260D00
    .word    0x00000000          @ 02260D04
    .word    0x00140023          @ 02260D08
    .word    0x00010004          @ 02260D0C
    .word    0x02260C72          @ 02260D10
    .word    0x00040042          @ 02260D14
    .word    0x00130003          @ 02260D18
    .word    0x00080034          @ 02260D1C
    .word    0x00000005          @ 02260D20
    .word    0x00000000          @ 02260D24
    .word    0x00000042          @ 02260D28
    .word    0x00200015          @ 02260D2C
    .word    0x0020003B          @ 02260D30
    .word    0x00010003          @ 02260D34
    .word    0x02260C64          @ 02260D38
    .word    0x00010042          @ 02260D3C
    .word    0x00200003          @ 02260D40
    .word    0x001E0017          @ 02260D44
    .word    0x00040011          @ 02260D48
    .word    0x02260DF6          @ 02260D4C
    .word    0x00010042          @ 02260D50
    .word    0x00000006          @ 02260D54
    .word    0x001E0017          @ 02260D58
    .word    0x0009000C          @ 02260D5C
    .word    0x02260ECC          @ 02260D60
    .word    0x00010042          @ 02260D64
    .word    0x00000004          @ 02260D68
    .word    0x00130034          @ 02260D6C
    .word    0x00040007          @ 02260D70
    .word    0x02260E2E          @ 02260D74
    .word    0x000A0042          @ 02260D78
    .word    0x00200000          @ 02260D7C
    .word    0x00160028          @ 02260D80
    .word    0x00070013          @ 02260D84
    .word    0x02260E68          @ 02260D88
    .word    0x00010042          @ 02260D8C
    .word    0x0000000B          @ 02260D90
    .word    0x001E0017          @ 02260D94
    .word    0x0010000C          @ 02260D98
    .word    0x02260FCC          @ 02260D9C
    .word    0x00040042          @ 02260DA0
    .word    0x00000001          @ 02260DA4
    .word    0x001B0056          @ 02260DA8
    .word    0x00020004          @ 02260DAC
    .word    0x02260DB4          @ 02260DB0
    .word    0x00010002          @ 02260DB4
    .word    0x00020008          @ 02260DB8
    .word    0x01000000          @ 02260DBC
    .word    0x00150003          @ 02260DC0
    .word    0x00030001          @ 02260DC4
    .word    0x00000002          @ 02260DC8
    .word    0x00030100          @ 02260DCC
    .word    0x107A1081          @ 02260DD0
    .word    0x107C107B          @ 02260DD4
    .word    0x107E107D          @ 02260DD8
    .word    0x10801080          @ 02260DDC
    .word    0x10801080          @ 02260DE0
    .word    0x10801080          @ 02260DE4
    .word    0x10801080          @ 02260DE8
    .word    0x107F1080          @ 02260DEC
    .word    0x10811081          @ 02260DF0
    .word    0x00031081          @ 02260DF4
    .word    0x000C0003          @ 02260DF8
    .word    0x00000002          @ 02260DFC
    .word    0x00030100          @ 02260E00
    .word    0x00060003          @ 02260E04
    .word    0x0006001A          @ 02260E08
    .word    0x01000000          @ 02260E0C
    .word    0x00040003          @ 02260E10
    .word    0x0008000C          @ 02260E14
    .word    0x00000002          @ 02260E18
    .word    0x00030100          @ 02260E1C
    .word    0x000C0015          @ 02260E20
    .word    0x00020004          @ 02260E24
    .word    0x01000001          @ 02260E28
    .word    0x00020003          @ 02260E2C
    .word    0x00040001          @ 02260E30
    .word    0x00000002          @ 02260E34
    .word    0x00050900          @ 02260E38
    .word    0x0001000C          @ 02260E3C
    .hword   0x0006              @ 02260E40
    .thumb
loc_02260E42:
    movs     r2, r0                   @ 02260E42 0200
    movs     r0, r0                   @ 02260E44 0000
    lsrs     r0, r0, #4               @ 02260E46 0009
    movs     r5, r0                   @ 02260E48 0500
    movs     r2, r0                   @ 02260E4A 0200
    movs     r4, r0                   @ 02260E4C 0400
    movs     r4, r0                   @ 02260E4E 0400
    movs     r2, r0                   @ 02260E50 0200
    movs     r0, r0                   @ 02260E52 0000
    lsrs     r0, r0, #4               @ 02260E54 0009
    movs     r5, r0                   @ 02260E56 0500
    movs     r4, r1                   @ 02260E58 0c00
    movs     r4, r0                   @ 02260E5A 0400
    movs     r6, r0                   @ 02260E5C 0600
    movs     r2, r0                   @ 02260E5E 0200
    movs     r0, r0                   @ 02260E60 0000
    lsrs     r0, r0, #4               @ 02260E62 0009
    movs     r5, r0                   @ 02260E64 0500
    movs     r0, r0                   @ 02260E66 0000
    movs     r5, r0                   @ 02260E68 0500
    movs     r4, r0                   @ 02260E6A 0400
    movs     r4, r1                   @ 02260E6C 0c00
    movs     r2, r0                   @ 02260E6E 0200
    movs     r0, r0                   @ 02260E70 0000
    lsls     r0, r0, #4               @ 02260E72 0001
    movs     r3, r0                   @ 02260E74 0300
    movs     r3, r0                   @ 02260E76 0300
    movs     r7, r0                   @ 02260E78 0700
    movs     r3, r0                   @ 02260E7A 0300
    movs     r2, r0                   @ 02260E7C 0200
    movs     r0, r0                   @ 02260E7E 0000
    lsls     r0, r0, #4               @ 02260E80 0001
    movs     r3, r0                   @ 02260E82 0300
    movs     r1, r2                   @ 02260E84 1100
    movs     r7, r0                   @ 02260E86 0700
    movs     r2, r0                   @ 02260E88 0200
    movs     r2, r0                   @ 02260E8A 0200
    movs     r1, r0                   @ 02260E8C 0100
    lsls     r0, r0, #4               @ 02260E8E 0001
    movs     r3, r0                   @ 02260E90 0300
    movs     r3, r0                   @ 02260E92 0300
    movs     r1, r1                   @ 02260E94 0900
    movs     r2, r1                   @ 02260E96 0a00
    movs     r2, r0                   @ 02260E98 0200
    movs     r0, r0                   @ 02260E9A 0000
    lsls     r0, r0, #4               @ 02260E9C 0001
    movs     r3, r0                   @ 02260E9E 0300
    movs     r6, r0                   @ 02260EA0 0600
    movs     r3, r1                   @ 02260EA2 0b00
    movs     r5, r1                   @ 02260EA4 0d00
    movs     r2, r0                   @ 02260EA6 0200
    movs     r1, r0                   @ 02260EA8 0100
    lsls     r0, r0, #4               @ 02260EAA 0001
    movs     r3, r0                   @ 02260EAC 0300
    movs     r3, r0                   @ 02260EAE 0300
    movs     r5, r1                   @ 02260EB0 0d00
    movs     r7, r0                   @ 02260EB2 0700
    movs     r2, r0                   @ 02260EB4 0200
    movs     r0, r0                   @ 02260EB6 0000
    lsls     r0, r0, #4               @ 02260EB8 0001
    movs     r3, r0                   @ 02260EBA 0300
    movs     r7, r1                   @ 02260EBC 0f00
    movs     r5, r1                   @ 02260EBE 0d00
    movs     r4, r0                   @ 02260EC0 0400
    movs     r2, r0                   @ 02260EC2 0200
    movs     r1, r0                   @ 02260EC4 0100
    lsls     r0, r0, #4               @ 02260EC6 0001
    movs     r3, r0                   @ 02260EC8 0300
    movs     r0, r0                   @ 02260ECA 0000
    movs     r3, r0                   @ 02260ECC 0300
    movs     r1, r0                   @ 02260ECE 0100
    movs     r0, r1                   @ 02260ED0 0800
    movs     r2, r0                   @ 02260ED2 0200
    movs     r1, r0                   @ 02260ED4 0100
    lsls     r0, r0, #4               @ 02260ED6 0001
    movs     r3, r0                   @ 02260ED8 0300
    movs     r1, r2                   @ 02260EDA 1100
    movs     r1, r0                   @ 02260EDC 0100
    movs     r0, r1                   @ 02260EDE 0800
    movs     r2, r0                   @ 02260EE0 0200
    movs     r1, r0                   @ 02260EE2 0100
    lsls     r0, r0, #4               @ 02260EE4 0001
    movs     r3, r0                   @ 02260EE6 0300
    movs     r3, r0                   @ 02260EE8 0300
    movs     r3, r0                   @ 02260EEA 0300
    movs     r0, r1                   @ 02260EEC 0800
    movs     r2, r0                   @ 02260EEE 0200
    movs     r1, r0                   @ 02260EF0 0100
    lsls     r0, r0, #4               @ 02260EF2 0001
    movs     r3, r0                   @ 02260EF4 0300
    movs     r1, r2                   @ 02260EF6 1100
    movs     r3, r0                   @ 02260EF8 0300
    movs     r0, r1                   @ 02260EFA 0800
    movs     r2, r0                   @ 02260EFC 0200
    movs     r1, r0                   @ 02260EFE 0100
    lsls     r0, r0, #4               @ 02260F00 0001
    movs     r3, r0                   @ 02260F02 0300
    movs     r3, r0                   @ 02260F04 0300
    movs     r5, r0                   @ 02260F06 0500
    movs     r0, r1                   @ 02260F08 0800
    movs     r2, r0                   @ 02260F0A 0200
    movs     r1, r0                   @ 02260F0C 0100
    lsls     r0, r0, #4               @ 02260F0E 0001
    movs     r3, r0                   @ 02260F10 0300
    movs     r1, r2                   @ 02260F12 1100
    movs     r5, r0                   @ 02260F14 0500
    movs     r0, r1                   @ 02260F16 0800
    movs     r2, r0                   @ 02260F18 0200
    movs     r1, r0                   @ 02260F1A 0100
    lsls     r0, r0, #4               @ 02260F1C 0001
    movs     r3, r0                   @ 02260F1E 0300
    movs     r3, r0                   @ 02260F20 0300
    movs     r7, r0                   @ 02260F22 0700
    movs     r0, r1                   @ 02260F24 0800
    movs     r2, r0                   @ 02260F26 0200
    movs     r1, r0                   @ 02260F28 0100
    lsls     r0, r0, #4               @ 02260F2A 0001
    movs     r3, r0                   @ 02260F2C 0300
    movs     r1, r2                   @ 02260F2E 1100
    movs     r7, r0                   @ 02260F30 0700
    movs     r0, r1                   @ 02260F32 0800
    movs     r2, r0                   @ 02260F34 0200
    movs     r1, r0                   @ 02260F36 0100
    lsls     r0, r0, #4               @ 02260F38 0001
    movs     r3, r0                   @ 02260F3A 0300
    movs     r3, r0                   @ 02260F3C 0300
    movs     r1, r1                   @ 02260F3E 0900
    movs     r0, r1                   @ 02260F40 0800
    movs     r2, r0                   @ 02260F42 0200
    movs     r1, r0                   @ 02260F44 0100
    lsls     r0, r0, #4               @ 02260F46 0001
    movs     r3, r0                   @ 02260F48 0300
    movs     r0, r0                   @ 02260F4A 0000
    lsrs     r0, r7, #0x12            @ 02260F4C b80c
    lsls     r4, r4, #8               @ 02260F4E 2402
    lsrs     r0, r3, #0x17            @ 02260F50 d80d
    lsls     r4, r4, #8               @ 02260F52 2402
    lsrs     r4, r7, #0x1e            @ 02260F54 bc0f
    lsls     r4, r4, #8               @ 02260F56 2402
    asrs     r4, r2, #1               @ 02260F58 5410
    lsls     r4, r4, #8               @ 02260F5A 2402
    lsrs     r4, r6, #0x16            @ 02260F5C b40d
    lsls     r4, r4, #8               @ 02260F5E 2402
    lsrs     r0, r3, #0x17            @ 02260F60 d80d
    lsls     r4, r4, #8               @ 02260F62 2402
    lsrs     r4, r7, #0x1e            @ 02260F64 bc0f
    lsls     r4, r4, #8               @ 02260F66 2402
    movs     r0, r0                   @ 02260F68 0000
    movs     r0, r0                   @ 02260F6A 0000
    adds     r0, r1, #6               @ 02260F6C 881d
    lsls     r4, r4, #8               @ 02260F6E 2402
    subs     r4, r1, #1               @ 02260F70 4c1e
    lsls     r4, r4, #8               @ 02260F72 2402
    movs     r1, #8                   @ 02260F74 0821
    lsls     r4, r4, #8               @ 02260F76 2402
    movs     r0, r0                   @ 02260F78 0000
    movs     r0, r0                   @ 02260F7A 0000
    asrs     r0, r6, #2               @ 02260F7C b010
    lsls     r4, r4, #8               @ 02260F7E 2402
    asrs     r4, r5, #9               @ 02260F80 6c12
    lsls     r4, r4, #8               @ 02260F82 2402
    asrs     r4, r6, #5               @ 02260F84 7411
    lsls     r4, r4, #8               @ 02260F86 2402
    movs     r0, r0                   @ 02260F88 0000
    movs     r0, r0                   @ 02260F8A 0000
    asrs     r0, r5, #0x14            @ 02260F8C 2815
    lsls     r4, r4, #8               @ 02260F8E 2402
    asrs     r4, r1, #0x18            @ 02260F90 0c16
    lsls     r4, r4, #8               @ 02260F92 2402
    subs     r0, r1, r7               @ 02260F94 c81b
    lsls     r4, r4, #8               @ 02260F96 2402
    movs     r0, r0                   @ 02260F98 0000
    movs     r0, r0                   @ 02260F9A 0000
    movs     r2, #0                   @ 02260F9C 0022
    lsls     r4, r4, #8               @ 02260F9E 2402
    movs     r4, #0                   @ 02260FA0 0024
    lsls     r4, r4, #8               @ 02260FA2 2402
    movs     r2, #0xc0                @ 02260FA4 c022
    lsls     r4, r4, #8               @ 02260FA6 2402
    movs     r0, r0                   @ 02260FA8 0000
    movs     r0, r0                   @ 02260FAA 0000
    cmp      r6, #0xa8                @ 02260FAC a82e
    lsls     r4, r4, #8               @ 02260FAE 2402
    adds     r1, #0x14                @ 02260FB0 1431
    lsls     r4, r4, #8               @ 02260FB2 2402
    cmp      r7, #0xf4                @ 02260FB4 f42f
    lsls     r4, r4, #8               @ 02260FB6 2402
    movs     r0, r0                   @ 02260FB8 0000
    movs     r0, r0                   @ 02260FBA 0000
    cmp      r1, #0x7c                @ 02260FBC 7c29
    lsls     r4, r4, #8               @ 02260FBE 2402
    cmp      r3, #0xa0                @ 02260FC0 a02b
    lsls     r4, r4, #8               @ 02260FC2 2402
    cmp      r2, #0xac                @ 02260FC4 ac2a
    lsls     r4, r4, #8               @ 02260FC6 2402
    movs     r0, r0                   @ 02260FC8 0000
    movs     r0, r0                   @ 02260FCA 0000
    movs     r3, r0                   @ 02260FCC 0300
    movs     r1, r0                   @ 02260FCE 0100
    movs     r0, r1                   @ 02260FD0 0800
    movs     r2, r0                   @ 02260FD2 0200
    movs     r0, r0                   @ 02260FD4 0000
    lsrs     r3, r0, #4               @ 02260FD6 0309
    movs     r1, r0                   @ 02260FD8 0100
    movs     r5, r1                   @ 02260FDA 0d00
    movs     r1, r0                   @ 02260FDC 0100
    movs     r2, r0                   @ 02260FDE 0200
    movs     r2, r0                   @ 02260FE0 0200
    movs     r1, r0                   @ 02260FE2 0100
    lsrs     r3, r0, #4               @ 02260FE4 0309
    movs     r1, r0                   @ 02260FE6 0100
    movs     r1, r2                   @ 02260FE8 1100
    movs     r1, r0                   @ 02260FEA 0100
    movs     r0, r1                   @ 02260FEC 0800
    movs     r2, r0                   @ 02260FEE 0200
    movs     r0, r0                   @ 02260FF0 0000
    lsrs     r3, r0, #4               @ 02260FF2 0309
    movs     r1, r0                   @ 02260FF4 0100
    movs     r3, r3                   @ 02260FF6 1b00
    movs     r1, r0                   @ 02260FF8 0100
    movs     r2, r0                   @ 02260FFA 0200
    movs     r2, r0                   @ 02260FFC 0200
    movs     r1, r0                   @ 02260FFE 0100
    lsrs     r3, r0, #4               @ 02261000 0309
    movs     r1, r0                   @ 02261002 0100
    movs     r3, r0                   @ 02261004 0300
    movs     r3, r0                   @ 02261006 0300
    movs     r0, r1                   @ 02261008 0800
    movs     r2, r0                   @ 0226100A 0200
    movs     r0, r0                   @ 0226100C 0000
    lsrs     r3, r0, #4               @ 0226100E 0309
    movs     r1, r0                   @ 02261010 0100
    movs     r5, r1                   @ 02261012 0d00
    movs     r3, r0                   @ 02261014 0300
    movs     r2, r0                   @ 02261016 0200
    movs     r2, r0                   @ 02261018 0200
    movs     r1, r0                   @ 0226101A 0100
    lsrs     r3, r0, #4               @ 0226101C 0309
    movs     r1, r0                   @ 0226101E 0100
    movs     r1, r2                   @ 02261020 1100
    movs     r3, r0                   @ 02261022 0300
    movs     r0, r1                   @ 02261024 0800
    movs     r2, r0                   @ 02261026 0200
    movs     r0, r0                   @ 02261028 0000
    lsrs     r3, r0, #4               @ 0226102A 0309
    movs     r1, r0                   @ 0226102C 0100
    movs     r3, r3                   @ 0226102E 1b00
    movs     r3, r0                   @ 02261030 0300
    movs     r2, r0                   @ 02261032 0200
    movs     r2, r0                   @ 02261034 0200
    movs     r1, r0                   @ 02261036 0100
    lsrs     r3, r0, #4               @ 02261038 0309
    movs     r1, r0                   @ 0226103A 0100
    movs     r3, r0                   @ 0226103C 0300
    movs     r5, r0                   @ 0226103E 0500
    movs     r0, r1                   @ 02261040 0800
    movs     r2, r0                   @ 02261042 0200
    movs     r0, r0                   @ 02261044 0000
    lsrs     r3, r0, #4               @ 02261046 0309
    movs     r1, r0                   @ 02261048 0100
    movs     r5, r1                   @ 0226104A 0d00
    movs     r5, r0                   @ 0226104C 0500
    movs     r2, r0                   @ 0226104E 0200
    movs     r2, r0                   @ 02261050 0200
    movs     r1, r0                   @ 02261052 0100
    lsrs     r3, r0, #4               @ 02261054 0309
    movs     r1, r0                   @ 02261056 0100
    movs     r1, r2                   @ 02261058 1100
    movs     r5, r0                   @ 0226105A 0500
    movs     r0, r1                   @ 0226105C 0800
    movs     r2, r0                   @ 0226105E 0200
    movs     r0, r0                   @ 02261060 0000
    lsrs     r3, r0, #4               @ 02261062 0309
    movs     r1, r0                   @ 02261064 0100
    movs     r3, r3                   @ 02261066 1b00
    movs     r5, r0                   @ 02261068 0500
    movs     r2, r0                   @ 0226106A 0200
    movs     r2, r0                   @ 0226106C 0200
    movs     r1, r0                   @ 0226106E 0100
    lsrs     r3, r0, #4               @ 02261070 0309
    movs     r1, r0                   @ 02261072 0100
    movs     r3, r0                   @ 02261074 0300
    movs     r7, r0                   @ 02261076 0700
    movs     r0, r1                   @ 02261078 0800
    movs     r2, r0                   @ 0226107A 0200
    movs     r0, r0                   @ 0226107C 0000
    lsrs     r3, r0, #4               @ 0226107E 0309
    movs     r1, r0                   @ 02261080 0100
    movs     r5, r1                   @ 02261082 0d00
    movs     r7, r0                   @ 02261084 0700
    movs     r2, r0                   @ 02261086 0200
    movs     r2, r0                   @ 02261088 0200
    movs     r1, r0                   @ 0226108A 0100
    lsrs     r3, r0, #4               @ 0226108C 0309
    movs     r1, r0                   @ 0226108E 0100
    movs     r1, r2                   @ 02261090 1100
    movs     r7, r0                   @ 02261092 0700
    movs     r0, r1                   @ 02261094 0800
    movs     r2, r0                   @ 02261096 0200
    movs     r0, r0                   @ 02261098 0000
    lsrs     r3, r0, #4               @ 0226109A 0309
    movs     r1, r0                   @ 0226109C 0100
    movs     r3, r3                   @ 0226109E 1b00
    movs     r7, r0                   @ 022610A0 0700
    movs     r2, r0                   @ 022610A2 0200
    movs     r2, r0                   @ 022610A4 0200
    movs     r1, r0                   @ 022610A6 0100
    lsrs     r3, r0, #4               @ 022610A8 0309
    movs     r1, r0                   @ 022610AA 0100
    str      r3, [sp, #0x204]         @ 022610AC 8193
    movs     r0, r0                   @ 022610AE 0000
    movs     r2, r0                   @ 022610B0 0200
    movs     r3, r0                   @ 022610B2 0300
    movs     r0, r0                   @ 022610B4 0000
    lsls     r5, r0, #1               @ 022610B6 4500
    movs     r4, r3                   @ 022610B8 1c00
    movs     r1, r2                   @ 022610BA 1100
    ldrb     r1, [r0, #0x12]          @ 022610BC 817c
    ldrb     r1, [r0, #0x12]          @ 022610BE 817c
    ldrb     r1, [r0, #0x12]          @ 022610C0 817c
    ldrb     r1, [r0, #0x12]          @ 022610C2 817c
    ldrb     r1, [r0, #0x12]          @ 022610C4 817c
    ldrb     r1, [r0, #0x12]          @ 022610C6 817c
    ldrb     r1, [r0, #0x12]          @ 022610C8 817c
    ldrb     r1, [r0, #0x12]          @ 022610CA 817c
    movs     r0, r0                   @ 022610CC 0000
    movs     r0, r0                   @ 022610CE 0000
    ldrb     r1, [r0, #0x12]          @ 022610D0 817c
    ldrb     r1, [r0, #0x12]          @ 022610D2 817c
    ldrb     r1, [r0, #0x12]          @ 022610D4 817c
    ldrb     r1, [r0, #0x12]          @ 022610D6 817c
    ldrb     r1, [r0, #0x12]          @ 022610D8 817c
    ldrb     r1, [r0, #0x12]          @ 022610DA 817c
    ldrb     r1, [r0, #0x12]          @ 022610DC 817c
    ldrb     r1, [r0, #0x12]          @ 022610DE 817c
    movs     r0, r0                   @ 022610E0 0000
    movs     r0, r0                   @ 022610E2 0000
    movs     r0, r0                   @ 022610E4 0000
    movs     r0, r0                   @ 022610E6 0000
    movs     r0, r4                   @ 022610E8 2000
    movs     r6, r0                   @ 022610EA 0600
    asrs     r0, r1, #0xe             @ 022610EC 8813
    asrs     r1, r1, #0xe             @ 022610EE 8913
    asrs     r2, r1, #0xe             @ 022610F0 8a13
    asrs     r3, r1, #0xe             @ 022610F2 8b13
    asrs     r4, r1, #0xe             @ 022610F4 8c13
    asrs     r5, r1, #0xe             @ 022610F6 8d13
    lsls     r1, r0, #4               @ 022610F8 0101
    lsls     r0, r0, #1               @ 022610FA 4000
    lsls     r6, r7, #3               @ 022610FC fe00
    lsls     r0, r0, #1               @ 022610FE 4000
    lsls     r3, r7, #3               @ 02261100 fb00
    lsls     r0, r0, #1               @ 02261102 4000
    lsls     r0, r6, #3               @ 02261104 f000
    lsls     r0, r1, #1               @ 02261106 4800
    lsls     r0, r5, #3               @ 02261108 e800
    lsls     r0, r3, #1               @ 0226110A 5800
    lsls     r0, r4, #3               @ 0226110C e000
    lsls     r0, r6, #1               @ 0226110E 7000
    lsls     r0, r5, #3               @ 02261110 e800
    lsls     r0, r1, #2               @ 02261112 8800
    lsls     r0, r6, #3               @ 02261114 f000
    lsls     r0, r3, #2               @ 02261116 9800
    lsls     r3, r7, #3               @ 02261118 fb00
    lsls     r0, r4, #2               @ 0226111A a000
    lsls     r6, r7, #3               @ 0226111C fe00
    lsls     r0, r4, #2               @ 0226111E a000
    lsls     r1, r0, #4               @ 02261120 0101
    lsls     r0, r4, #2               @ 02261122 a000
    movs     r3, #0x3c                @ 02261124 3c23
    cmp      r0, #5                   @ 02261126 0528
    lsrs     r2, r6, #8               @ 02261128 320a
    subs     r4, #0x14                @ 0226112A 143c
    movs     r4, r2                   @ 0226112C 1400
    movs     r0, r0                   @ 0226112E 0000
    cmp      r1, #1                   @ 02261130 0129
    cmp      r2, #2                   @ 02261132 022a
    asrs     r3, r0, #0x20            @ 02261134 0310
    asrs     r4, r0, #4               @ 02261136 0411
    asrs     r5, r0, #8               @ 02261138 0512
    asrs     r6, r0, #0x14            @ 0226113A 0615
    movs     r0, #7                   @ 0226113C 0720
    movs     r0, #8                   @ 0226113E 0820
    movs     r0, #9                   @ 02261140 0920
    movs     r0, #0xa                 @ 02261142 0a20
    movs     r0, #0xb                 @ 02261144 0b20
    movs     r0, #0xc                 @ 02261146 0c20
    movs     r0, #0xd                 @ 02261148 0d20
    movs     r0, #0xe                 @ 0226114A 0e20
    movs     r0, #0xf                 @ 0226114C 0f20
    vtbl.8   d20, {d31}, d1           @ 0226114E ffff8148
    ldr      r0, [pc, #0x204]         @ 02261152 8148
    ldr      r0, [pc, #0x204]         @ 02261154 8148
    ldr      r0, [pc, #0x204]         @ 02261156 8148
    ldr      r0, [pc, #0x204]         @ 02261158 8148
    ldr      r0, [pc, #0x204]         @ 0226115A 8148
    ldr      r0, [pc, #0x204]         @ 0226115C 8148
    ldr      r0, [pc, #0x204]         @ 0226115E 8148
    movs     r0, r0                   @ 02261160 0000
    movs     r0, r0                   @ 02261162 0000
    lsls     r1, r0                   @ 02261164 8140
    lsls     r1, r0                   @ 02261166 8140
    ldrb     r1, [r0, #0x12]          @ 02261168 817c
    ldrb     r1, [r0, #0x12]          @ 0226116A 817c
    ldrb     r1, [r0, #0x12]          @ 0226116C 817c
    ldrb     r1, [r0, #0x12]          @ 0226116E 817c
    ldrb     r1, [r0, #0x12]          @ 02261170 817c
    movs     r0, r0                   @ 02261172 0000
    lsls     r1, r0                   @ 02261174 8140
    lsls     r1, r0                   @ 02261176 8140
    ldrb     r1, [r0, #0x12]          @ 02261178 817c
    ldrb     r1, [r0, #0x12]          @ 0226117A 817c
    ldrb     r1, [r0, #0x12]          @ 0226117C 817c
    ldrb     r1, [r0, #0x12]          @ 0226117E 817c
    ldrb     r1, [r0, #0x12]          @ 02261180 817c
    movs     r0, r0                   @ 02261182 0000
    strb     r5, [r4, #0xc]           @ 02261184 2573
    strb     r5, [r4, #0xc]           @ 02261186 2573
    movs     r0, r0                   @ 02261188 0000
    movs     r0, r0                   @ 0226118A 0000
    ldr      r0, [pc, #0x204]         @ 0226118C 8148
    ldr      r0, [pc, #0x204]         @ 0226118E 8148
    ldr      r0, [pc, #0x204]         @ 02261190 8148
    ldr      r0, [pc, #0x204]         @ 02261192 8148
    ldr      r0, [pc, #0x204]         @ 02261194 8148
    ldr      r0, [pc, #0x204]         @ 02261196 8148
    ldr      r0, [pc, #0x204]         @ 02261198 8148
    ldr      r0, [pc, #0x204]         @ 0226119A 8148
    strb     r5, [r4, #0xc]           @ 0226119C 2573
    movs     r0, r0                   @ 0226119E 0000
    movs     r5, #0x20                @ 022611A0 2025
    movs     r5, #0x73                @ 022611A2 7325
    lsls     r3, r6, #1               @ 022611A4 7300
    movs     r0, r0                   @ 022611A6 0000
    ldr      r4, [r2, #0x74]          @ 022611A8 546f
    str      r4, [r6, #0x14]          @ 022611AA 7461
    lsls     r4, r5, #1               @ 022611AC 6c00
    movs     r0, r0                   @ 022611AE 0000
    movs     r0, r0                   @ 022611B0 0000
    movs     r0, r0                   @ 022611B2 0000
    ldr      r5, [r1, #0x74]          @ 022611B4 4d6f
    str      r6, [r5, #0x54]          @ 022611B6 6e65
    lsls     r1, r7, #1               @ 022611B8 7900
    movs     r0, r0                   @ 022611BA 0000
    movs     r0, r0                   @ 022611BC 0000
    movs     r0, r0                   @ 022611BE 0000
    ldr      r5, [r1, #0x74]          @ 022611C0 4d6f
    str      r6, [r5, #0x54]          @ 022611C2 6e65
    lsls     r1, r7, #1               @ 022611C4 7900
    movs     r0, r0                   @ 022611C6 0000
    movs     r0, r0                   @ 022611C8 0000
    movs     r0, r0                   @ 022611CA 0000
    movs     r0, r3                   @ 022611CC 1800
    lsls     r4, r3, #2               @ 022611CE 9c00
    lsls     r1, r0, #3               @ 022611D0 c100
    .hword   0xFFFF              @ 022611D2
    .word    0x03780375          @ 022611D4
    .word    0xFFFF037B          @ 022611D8
    .word    0x03760375          @ 022611DC
    .word    0x037B0378          @ 022611E0
    .word    0x0018FFFF          @ 022611E4
    .word    0x009C0019          @ 022611E8
    .word    0x00C1009D          @ 022611EC
    .word    0x00D800C2          @ 022611F0
    .word    0x0000FFFF          @ 022611F4
    .word    0x000C0005          @ 022611F8
    .word    0x000E000D          @ 022611FC
    .word    0x0011000F          @ 02261200
    .word    0xFFFF0012          @ 02261204
    .word    0x00010000          @ 02261208
    .word    0x00030002          @ 0226120C
    .word    0x00050004          @ 02261210
    .word    0x00070006          @ 02261214
    .word    0xFFFF0008          @ 02261218
    .word    0x001B001A          @ 0226121C
    .word    0x009F009E          @ 02261220
    .word    0x00C400C3          @ 02261224
    .word    0x00D600D5          @ 02261228
    .word    0x00D800D7          @ 0226122C
    .word    0x0000FFFF          @ 02261230
    .word    0x00050001          @ 02261234
    .word    0x000C0006          @ 02261238
    .word    0x000E000D          @ 0226123C
    .word    0x0011000F          @ 02261240
    .word    0xFFFF0012          @ 02261244
    .word    0x001A0019          @ 02261248
    .word    0x009E009D          @ 0226124C
    .word    0x00C300C2          @ 02261250
    .word    0x00D600D5          @ 02261254
    .word    0x00D800D7          @ 02261258
    .word    0x001BFFFF          @ 0226125C
    .word    0x009F0021          @ 02261260
    .word    0x00C400A2          @ 02261264
    .word    0x00D500C5          @ 02261268
    .word    0x00D700D6          @ 0226126C
    .word    0x00D900D8          @ 02261270
    .word    0x0001FFFF          @ 02261274
    .word    0x00060002          @ 02261278
    .word    0x000C0007          @ 0226127C
    .word    0x000E000D          @ 02261280
    .word    0x0010000F          @ 02261284
    .word    0x00120011          @ 02261288
    .word    0x0002FFFF          @ 0226128C
    .word    0x00070003          @ 02261290
    .word    0x000A0008          @ 02261294
    .word    0x000D000C          @ 02261298
    .word    0x000F000E          @ 0226129C
    .word    0x00110010          @ 022612A0
    .word    0xFFFF0012          @ 022612A4
    .word    0x00030002          @ 022612A8
    .word    0x00070004          @ 022612AC
    .word    0x00090008          @ 022612B0
    .word    0x000B000A          @ 022612B4
    .word    0x000D000C          @ 022612B8
    .word    0x000F000E          @ 022612BC
    .word    0x00110010          @ 022612C0
    .word    0xFFFF0012          @ 022612C4
    .word    0x00030002          @ 022612C8
    .word    0x00070004          @ 022612CC
    .word    0x00090008          @ 022612D0
    .word    0x000B000A          @ 022612D4
    .word    0x000D000C          @ 022612D8
    .word    0x000F000E          @ 022612DC
    .word    0x00110010          @ 022612E0
    .word    0xFFFF0012          @ 022612E4
    .word    0x00E700E4          @ 022612E8
    .word    0x00ED00EA          @ 022612EC
    .word    0x00F300F0          @ 022612F0
    .word    0x00F900F6          @ 022612F4
    .word    0x00FF00FC          @ 022612F8
    .word    0x01050102          @ 022612FC
    .word    0x010B0108          @ 02261300
    .word    0x0111010E          @ 02261304
    .word    0xFFFF0116          @ 02261308
    .word    0x00E500E2          @ 0226130C
    .word    0x00EB00E8          @ 02261310
    .word    0x00F100EE          @ 02261314
    .word    0x00F700F4          @ 02261318
    .word    0x00FD00FA          @ 0226131C
    .word    0x01030100          @ 02261320
    .word    0x01090106          @ 02261324
    .word    0x010F010C          @ 02261328
    .word    0xFFFF0114          @ 0226132C
    .word    0x00E600E3          @ 02261330
    .word    0x00EC00E9          @ 02261334
    .word    0x00F200EF          @ 02261338
    .word    0x00F800F5          @ 0226133C
    .word    0x00FE00FB          @ 02261340
    .word    0x01040101          @ 02261344
    .word    0x010A0107          @ 02261348
    .word    0x0110010D          @ 0226134C
    .word    0xFFFF0115          @ 02261350
    .word    0x00190018          @ 02261354
    .word    0x001B001A          @ 02261358
    .word    0x009C0021          @ 0226135C
    .word    0x009E009D          @ 02261360
    .word    0x00A2009F          @ 02261364
    .word    0x00C200C1          @ 02261368
    .word    0x00C400C3          @ 0226136C
    .word    0x00D500C5          @ 02261370
    .word    0x00D700D6          @ 02261374
    .word    0x00D900D8          @ 02261378
    .word    0x0100FFFF          @ 0226137C
    .word    0x0200FFFF          @ 02261380
    .word    0x00FFFF03          @ 02261384
    .word    0xFF04FFFF          @ 02261388
    .word    0xFFFFFF01          @ 0226138C
    .word    0x07060205          @ 02261390
    .word    0xFF00FFFF          @ 02261394
    .word    0x01FF08FF          @ 02261398
    .word    0xFFFF0A09          @ 0226139C
    .word    0x0BFFFF00          @ 022613A0

