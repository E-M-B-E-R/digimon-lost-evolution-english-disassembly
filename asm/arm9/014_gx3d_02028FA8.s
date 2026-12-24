@ FILE 014_gx3d_02028FA8.s  addr=0x02028FA8-0x0202D1F4  category=gx3d
@ Mostly: 3D geometry/rendering engine setup and command submission. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ thunk_02028FA8  [arm]  addr=0x02028FA8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02028FA8:
    .arm
    ldr      r1, [pc, #4]             @ 02028FA8 04109fe5
    str      r0, [r1, #4]             @ 02028FAC 040081e5
    bx       lr                       @ 02028FB0 1eff2fe1
    .word    0x021621DC          @ 02028FB4

@ ======================================================================
@ sub_02028FB8  [arm]  addr=0x02028FB8 size=0x114  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029354
@   - Called from 1 known site(s)
@ ======================================================================
sub_02028FB8:
    .arm
    push     {r4, lr}                 @ 02028FB8 10402de9
    mov      r4, r0                   @ 02028FBC 0040a0e1
    ldr      r0, [r4, #0x18]          @ 02028FC0 180094e5
    cmp      r0, #0                   @ 02028FC4 000050e3
    ldreq    r0, [r4, #0x1c]          @ 02028FC8 1c009405
    ldreq    r0, [r0, #8]             @ 02028FCC 08009005
    cmp      r0, #3                   @ 02028FD0 030050e3
    cmpne    r0, #4                   @ 02028FD4 04005013
    bne      loc_02029054             @ 02028FD8 1d00001a
    ldr      r0, [r4, #8]             @ 02028FDC 080094e5
    eor      r0, r0, #1               @ 02028FE0 010020e2
    str      r0, [r4, #8]             @ 02028FE4 080084e5
    ldr      r1, [r4, #0x1c]          @ 02028FE8 1c1094e5
    ldr      r2, [r4]                 @ 02028FEC 002094e5
    ldrh     r0, [r1, #2]             @ 02028FF0 b200d1e1
    ldr      r1, [r1, #0xc]           @ 02028FF4 0c1091e5
    add      r0, r1, r0, lsl #3       @ 02028FF8 800181e0
    sub      r0, r0, #8               @ 02028FFC 080040e2
    cmp      r2, r0                   @ 02029000 000052e1
    bhi      loc_0202909C             @ 02029004 2400008a
    ldr      r0, [r4, #0x20]          @ 02029008 200094e5
    cmp      r0, #1                   @ 0202900C 010050e3
    bne      loc_02029024             @ 02029010 0300001a
    ldr      r0, [r4, #0x24]          @ 02029014 240094e5
    ldr      r1, [r4, #0x10]          @ 02029018 101094e5
    ldr      r2, [r4, #0x28]          @ 0202901C 282094e5
    blx      r2                       @ 02029020 32ff2fe1
loc_02029024:
    ldr      r0, [r4, #0x18]          @ 02029024 180094e5
    cmp      r0, #0                   @ 02029028 000050e3
    ldreq    r0, [r4, #0x1c]          @ 0202902C 1c009405
    ldreq    r0, [r0, #8]             @ 02029030 08009005
    cmp      r0, #2                   @ 02029034 020050e3
    cmpne    r0, #4                   @ 02029038 04005013
    movne    r0, #0                   @ 0202903C 0000a013
    strne    r0, [r4, #0xc]           @ 02029040 0c008415
    bne      loc_0202909C             @ 02029044 1400001a
    mov      r0, r4                   @ 02029048 0400a0e1
    bl       sub_02029354             @ 0202904C c00000eb
    b        loc_0202909C             @ 02029050 110000ea
loc_02029054:
    ldr      r0, [r4, #0x20]          @ 02029054 200094e5
    cmp      r0, #1                   @ 02029058 010050e3
    bne      loc_02029070             @ 0202905C 0300001a
    ldr      r0, [r4, #0x24]          @ 02029060 240094e5
    ldr      r1, [r4, #0x10]          @ 02029064 101094e5
    ldr      r2, [r4, #0x28]          @ 02029068 282094e5
    blx      r2                       @ 0202906C 32ff2fe1
loc_02029070:
    ldr      r0, [r4, #0x18]          @ 02029070 180094e5
    cmp      r0, #0                   @ 02029074 000050e3
    ldreq    r0, [r4, #0x1c]          @ 02029078 1c009405
    ldreq    r0, [r0, #8]             @ 0202907C 08009005
    cmp      r0, #2                   @ 02029080 020050e3
    cmpne    r0, #4                   @ 02029084 04005013
    movne    r0, #0                   @ 02029088 0000a013
    strne    r0, [r4, #0xc]           @ 0202908C 0c008415
    bne      loc_0202909C             @ 02029090 0100001a
    mov      r0, r4                   @ 02029094 0400a0e1
    bl       sub_02029354             @ 02029098 ad0000eb
loc_0202909C:
    ldr      r1, [r4, #0x1c]          @ 0202909C 1c1094e5
    ldr      r2, [r4]                 @ 020290A0 002094e5
    ldrh     r0, [r1]                 @ 020290A4 b000d1e1
    ldr      r1, [r1, #0xc]           @ 020290A8 0c1091e5
    add      r0, r1, r0, lsl #3       @ 020290AC 800181e0
    sub      r0, r0, #8               @ 020290B0 080040e2
    cmp      r2, r0                   @ 020290B4 000052e1
    strhi    r0, [r4]                 @ 020290B8 00008485
    pophi    {r4, pc}                 @ 020290BC 1080bd88
    cmp      r2, r1                   @ 020290C0 010052e1
    strlo    r1, [r4]                 @ 020290C4 00108435
    pop      {r4, pc}                 @ 020290C8 1080bde8

@ ======================================================================
@ sub_020290CC  [arm]  addr=0x020290CC size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020290CC:
    .arm
    ldr      r3, [r0, #0x1c]          @ 020290CC 1c3090e5
    ldrh     r2, [r3]                 @ 020290D0 b020d3e1
    cmp      r1, r2                   @ 020290D4 020051e1
    bhs      loc_020290FC             @ 020290D8 0700002a
    ldr      r2, [r3, #0xc]           @ 020290DC 0c2093e5
    add      r2, r2, r1, lsl #3       @ 020290E0 812182e0
    str      r2, [r0]                 @ 020290E4 002080e5
    ldrh     r1, [r2, #4]             @ 020290E8 b410d2e1
    cmp      r1, #0                   @ 020290EC 000051e3
    strne    r2, [r0, #4]             @ 020290F0 04208015
    mov      r0, #1                   @ 020290F4 0100a0e3
    bx       lr                       @ 020290F8 1eff2fe1
loc_020290FC:
    mov      r0, #0                   @ 020290FC 0000a0e3
    bx       lr                       @ 02029100 1eff2fe1

@ ======================================================================
@ thunk_02029104  [arm]  addr=0x02029104 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029104:
    .arm
    ldr      r0, [r0, #4]             @ 02029104 040090e5
    ldr      r0, [r0]                 @ 02029108 000090e5
    bx       lr                       @ 0202910C 1eff2fe1

@ ======================================================================
@ sub_02029110  [arm]  addr=0x02029110 size=0x1B4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: thunk_0201C338, sub_02028FB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029110:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02029110 f84f2de9
    mov      sl, r0                   @ 02029114 00a0a0e1
    ldr      r0, [sl, #0xc]           @ 02029118 0c009ae5
    mov      sb, #0                   @ 0202911C 0090a0e3
    cmp      r0, #1                   @ 02029120 010050e3
    movne    r0, sb                   @ 02029124 0900a011
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02029128 f88fbd18
    ldr      r0, [sl, #0x14]          @ 0202912C 14009ae5
    smull    r2, r1, r0, r1           @ 02029130 9021c1e0
    adds     r0, r2, #0x800           @ 02029134 020b92e2
    adc      r1, r1, sb               @ 02029138 0910a1e0
    lsr      r0, r0, #0xc             @ 0202913C 2006a0e1
    orr      r0, r0, r1, lsl #20      @ 02029140 010a80e1
    bl       thunk_0201C338           @ 02029144 7bccffeb
    mov      r4, #1                   @ 02029148 0140a0e3
    ldr      r1, [sl, #0x10]          @ 0202914C 10109ae5
    mov      fp, sb                   @ 02029150 09b0a0e1
    add      r0, r1, r0               @ 02029154 000081e0
    str      r0, [sl, #0x10]          @ 02029158 10008ae5
    mov      r8, r4                   @ 0202915C 0480a0e1
    mov      r7, sb                   @ 02029160 0970a0e1
    mov      r5, sb                   @ 02029164 0950a0e1
    mov      r6, r4                   @ 02029168 0460a0e1
    b        loc_0202928C             @ 0202916C 460000ea
loc_02029170:
    ldr      r0, [sl]                 @ 02029170 00009ae5
    ldr      r1, [sl, #0x10]          @ 02029174 10109ae5
    ldrh     r0, [r0, #4]             @ 02029178 b400d0e1
    mov      sb, r8                   @ 0202917C 0890a0e1
    sub      r0, r1, r0, lsl #12      @ 02029180 000641e0
    str      r0, [sl, #0x10]          @ 02029184 10008ae5
    ldr      r0, [sl, #0x14]          @ 02029188 14009ae5
    cmp      r0, #0                   @ 0202918C 000050e3
    movgt    r1, r8                   @ 02029190 0810a0c1
    ldr      r0, [sl, #8]             @ 02029194 08009ae5
    movle    r1, r7                   @ 02029198 0710a0d1
    teq      r1, r0                   @ 0202919C 000031e1
    ldr      r0, [sl]                 @ 020291A0 00009ae5
    addne    r0, r0, #8               @ 020291A4 08008012
    subeq    r0, r0, #8               @ 020291A8 08004002
    str      r0, [sl]                 @ 020291AC 00008ae5
    ldr      r1, [sl, #0x14]          @ 020291B0 14109ae5
    ldr      r0, [sl]                 @ 020291B4 00009ae5
    cmp      r1, #0                   @ 020291B8 000051e3
    movgt    r2, r6                   @ 020291BC 0620a0c1
    ldr      r1, [sl, #8]             @ 020291C0 08109ae5
    movle    r2, r5                   @ 020291C4 0520a0d1
    teq      r2, r1                   @ 020291C8 010032e1
    ldr      r1, [sl, #0x1c]          @ 020291CC 1c109ae5
    ldr      r2, [r1, #0xc]           @ 020291D0 0c2091e5
    beq      loc_020291F0             @ 020291D4 0500000a
    ldrh     r1, [r1]                 @ 020291D8 b010d1e1
    add      r1, r2, r1, lsl #3       @ 020291DC 811182e0
    cmp      r0, r1                   @ 020291E0 010050e1
    movhs    r0, r4                   @ 020291E4 0400a021
    movlo    r0, fp                   @ 020291E8 0b00a031
    b        loc_02029208             @ 020291EC 050000ea
loc_020291F0:
    ldrh     r1, [r1, #2]             @ 020291F0 b210d1e1
    add      r1, r2, r1, lsl #3       @ 020291F4 811182e0
    sub      r1, r1, #8               @ 020291F8 081041e2
    cmp      r0, r1                   @ 020291FC 010050e1
    movls    r0, #1                   @ 02029200 0100a093
    movhi    r0, #0                   @ 02029204 0000a083
loc_02029208:
    cmp      r0, #0                   @ 02029208 000050e3
    beq      loc_02029218             @ 0202920C 0100000a
    mov      r0, sl                   @ 02029210 0a00a0e1
    bl       sub_02028FB8             @ 02029214 67ffffeb
loc_02029218:
    ldr      r1, [sl]                 @ 02029218 00109ae5
    ldrh     r0, [r1, #4]             @ 0202921C b400d1e1
    cmp      r0, #0                   @ 02029220 000050e3
    strne    r1, [sl, #4]             @ 02029224 04108a15
    ldr      r0, [sl, #0x20]          @ 02029228 20009ae5
    cmp      r0, #0                   @ 0202922C 000050e3
    beq      loc_0202928C             @ 02029230 1500000a
    ldr      r0, [sl, #0x1c]          @ 02029234 1c009ae5
    ldr      r2, [sl, #0x20]          @ 02029238 20209ae5
    ldr      r0, [r0, #0xc]           @ 0202923C 0c0090e5
    cmp      r2, #2                   @ 02029240 020052e3
    ldr      r1, [sl]                 @ 02029244 00109ae5
    sub      r0, r1, r0               @ 02029248 000041e0
    lsl      r0, r0, #0xd             @ 0202924C 8006a0e1
    lsr      r1, r0, #0x10            @ 02029250 2018a0e1
    beq      loc_02029264             @ 02029254 0200000a
    cmp      r2, #3                   @ 02029258 030052e3
    beq      loc_02029280             @ 0202925C 0700000a
    b        loc_0202928C             @ 02029260 090000ea
loc_02029264:
    ldrh     r0, [sl, #0x2c]          @ 02029264 bc02dae1
    cmp      r1, r0                   @ 02029268 000051e1
    bne      loc_0202928C             @ 0202926C 0600001a
    ldr      r0, [sl, #0x24]          @ 02029270 24009ae5
    ldr      r2, [sl, #0x28]          @ 02029274 28209ae5
    blx      r2                       @ 02029278 32ff2fe1
    b        loc_0202928C             @ 0202927C 020000ea
loc_02029280:
    ldr      r0, [sl, #0x24]          @ 02029280 24009ae5
    ldr      r2, [sl, #0x28]          @ 02029284 28209ae5
    blx      r2                       @ 02029288 32ff2fe1
loc_0202928C:
    ldr      r0, [sl, #0xc]           @ 0202928C 0c009ae5
    cmp      r0, #0                   @ 02029290 000050e3
    beq      loc_020292B0             @ 02029294 0500000a
    ldr      r0, [sl]                 @ 02029298 00009ae5
    ldr      r1, [sl, #0x10]          @ 0202929C 10109ae5
    ldrh     r0, [r0, #4]             @ 020292A0 b400d0e1
    cmp      r1, r0, lsl #12          @ 020292A4 000651e1
    movge    r0, #1                   @ 020292A8 0100a0a3
    bge      loc_020292B4             @ 020292AC 000000aa
loc_020292B0:
    mov      r0, #0                   @ 020292B0 0000a0e3
loc_020292B4:
    cmp      r0, #0                   @ 020292B4 000050e3
    bne      loc_02029170             @ 020292B8 acffff1a
    mov      r0, sb                   @ 020292BC 0900a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020292C0 f88fbde8

@ ======================================================================
@ sub_020292C4  [arm]  addr=0x020292C4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020290CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020292C4:
    .arm
    push     {r4, lr}                 @ 020292C4 10402de9
    mov      r4, r0                   @ 020292C8 0040a0e1
    bl       sub_020290CC             @ 020292CC 7effffeb
    cmp      r0, #0                   @ 020292D0 000050e3
    movne    r1, #0                   @ 020292D4 0010a013
    strne    r1, [r4, #0x10]          @ 020292D8 10108415
    pop      {r4, pc}                 @ 020292DC 1080bde8

@ ======================================================================
@ sub_020292E0  [arm]  addr=0x020292E0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020292E0:
    .arm
    ldr      r1, [r0, #0x1c]          @ 020292E0 1c1090e5
    ldr      r2, [r0]                 @ 020292E4 002090e5
    ldr      r0, [r1, #0xc]           @ 020292E8 0c0091e5
    sub      r0, r2, r0               @ 020292EC 000042e0
    lsl      r0, r0, #0xd             @ 020292F0 8006a0e1
    lsr      r0, r0, #0x10            @ 020292F4 2008a0e1
    bx       lr                       @ 020292F8 1eff2fe1

@ ======================================================================
@ sub_020292FC  [arm]  addr=0x020292FC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202933C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020292FC:
    .arm
    push     {r4, lr}                 @ 020292FC 10402de9
    mov      r4, r0                   @ 02029300 0040a0e1
    add      r0, r4, #0x20            @ 02029304 200084e2
    bl       sub_0202933C             @ 02029308 0b0000eb
    mov      r1, #0                   @ 0202930C 0010a0e3
    str      r1, [r4]                 @ 02029310 001084e5
    str      r1, [r4, #4]             @ 02029314 041084e5
    str      r1, [r4, #8]             @ 02029318 081084e5
    mov      r0, #1                   @ 0202931C 0100a0e3
    str      r0, [r4, #0xc]           @ 02029320 0c0084e5
    str      r1, [r4, #0x10]          @ 02029324 101084e5
    mov      r0, #0x1000              @ 02029328 010aa0e3
    str      r0, [r4, #0x14]          @ 0202932C 140084e5
    str      r1, [r4, #0x18]          @ 02029330 181084e5
    str      r1, [r4, #0x1c]          @ 02029334 1c1084e5
    pop      {r4, pc}                 @ 02029338 1080bde8

@ ======================================================================
@ sub_0202933C  [arm]  addr=0x0202933C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202933C:
    .arm
    mov      r1, #0                   @ 0202933C 0010a0e3
    str      r1, [r0]                 @ 02029340 001080e5
    str      r1, [r0, #4]             @ 02029344 041080e5
    str      r1, [r0, #8]             @ 02029348 081080e5
    strh     r1, [r0, #0xc]           @ 0202934C bc10c0e1
    bx       lr                       @ 02029350 1eff2fe1

@ ======================================================================
@ sub_02029354  [arm]  addr=0x02029354 size=0x60  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029354:
    .arm
    ldr      r1, [r0, #0x14]          @ 02029354 141090e5
    cmp      r1, #0                   @ 02029358 000051e3
    movgt    r2, #1                   @ 0202935C 0120a0c3
    ldr      r1, [r0, #8]             @ 02029360 081090e5
    movle    r2, #0                   @ 02029364 0020a0d3
    teq      r2, r1                   @ 02029368 010032e1
    ldr      r2, [r0, #0x1c]          @ 0202936C 1c2090e5
    beq      loc_02029384             @ 02029370 0300000a
    ldrh     r1, [r2, #2]             @ 02029374 b210d2e1
    ldr      r2, [r2, #0xc]           @ 02029378 0c2092e5
    add      r1, r2, r1, lsl #3       @ 0202937C 811182e0
    b        loc_02029394             @ 02029380 030000ea
loc_02029384:
    ldrh     r1, [r2]                 @ 02029384 b010d2e1
    ldr      r2, [r2, #0xc]           @ 02029388 0c2092e5
    add      r1, r2, r1, lsl #3       @ 0202938C 811182e0
    sub      r1, r1, #8               @ 02029390 081041e2
loc_02029394:
    str      r1, [r0]                 @ 02029394 001080e5
    ldr      r2, [r0]                 @ 02029398 002090e5
    ldr      ip, [pc, #0xc]           @ 0202939C 0cc09fe5 | func pointer
    mov      r1, #0                   @ 020293A0 0010a0e3
    str      r2, [r0, #4]             @ 020293A4 042080e5
    str      r1, [r0, #0x10]          @ 020293A8 101080e5
    bx       ip                       @ 020293AC 1cff2fe1
    .word    0x02029110          @ 020293B0 | func pointer -> sub_02029110

@ ======================================================================
@ thunk_020293B4  [arm]  addr=0x020293B4 size=0x34  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020293B4:
    .arm
    ldr      ip, [pc, #4]             @ 020293B4 04c09fe5 | func pointer
    str      r1, [r0, #0x1c]          @ 020293B8 1c1080e5
    bx       ip                       @ 020293BC 1cff2fe1
    .word    0x02029354          @ 020293C0 | func pointer -> sub_02029354
    .word    0xE59FC008          @ 020293C4
    .word    0xE2811B01          @ 020293C8
    .word    0xE2811407          @ 020293CC
    .word    0xE12FFF1C          @ 020293D0
    .word    0x02007EA8          @ 020293D4 | func pointer -> sub_02007EA8
    .word    0xE59FC004          @ 020293D8
    .word    0xE2811407          @ 020293DC
    .word    0xE12FFF1C          @ 020293E0
    .word    0x02007EA8          @ 020293E4 | func pointer -> sub_02007EA8

@ ======================================================================
@ sub_020293E8  [arm]  addr=0x020293E8 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020293E8:
    .arm
    push     {r3, lr}                 @ 020293E8 08402de9
    ldr      r1, [pc, #0x8c]          @ 020293EC 8c109fe5
    mov      r0, #0xc0                @ 020293F0 c000a0e3
    mov      r2, #0x400               @ 020293F4 012ba0e3
    bl       sub_02007E90             @ 020293F8 a47affeb
    ldr      r1, [pc, #0x80]          @ 020293FC 80109fe5
    mov      r0, #0xc0                @ 02029400 c000a0e3
    mov      r2, #0x400               @ 02029404 012ba0e3
    bl       sub_02007E90             @ 02029408 a07affeb
    ldr      r1, [pc, #0x74]          @ 0202940C 74109fe5
    mov      r0, #0xc0                @ 02029410 c000a0e3
    mov      r2, #0x400               @ 02029414 012ba0e3
    bl       sub_02007E90             @ 02029418 9c7affeb
    ldr      r0, [pc, #0x68]          @ 0202941C 68009fe5
    ldr      r1, [pc, #0x68]          @ 02029420 68109fe5
    mov      r2, #0x100               @ 02029424 012ca0e3
    bl       sub_02007E90             @ 02029428 987affeb
    ldr      r0, [pc, #0x58]          @ 0202942C 58009fe5
    ldr      r1, [pc, #0x5c]          @ 02029430 5c109fe5
    mov      r2, #0x100               @ 02029434 012ca0e3
    bl       sub_02007E90             @ 02029438 947affeb
    ldr      r0, [pc, #0x48]          @ 0202943C 48009fe5
    ldr      r1, [pc, #0x50]          @ 02029440 50109fe5
    mov      r2, #0x100               @ 02029444 012ca0e3
    bl       sub_02007E90             @ 02029448 907affeb
    ldr      r0, [pc, #0x38]          @ 0202944C 38009fe5
    ldr      r1, [pc, #0x44]          @ 02029450 44109fe5
    mov      r2, #0x40                @ 02029454 4020a0e3
    bl       sub_02007E90             @ 02029458 8c7affeb
    ldr      r0, [pc, #0x28]          @ 0202945C 28009fe5
    ldr      r1, [pc, #0x38]          @ 02029460 38109fe5
    mov      r2, #0x40                @ 02029464 4020a0e3
    bl       sub_02007E90             @ 02029468 887affeb
    ldr      r0, [pc, #0x18]          @ 0202946C 18009fe5
    ldr      r1, [pc, #0x2c]          @ 02029470 2c109fe5
    mov      r2, #0x40                @ 02029474 4020a0e3
    bl       sub_02007E90             @ 02029478 847affeb
    pop      {r3, pc}                 @ 0202947C 0880bde8
    .word    0x02162324          @ 02029480
    .word    0x02162864          @ 02029484
    .word    0x02162DA4          @ 02029488
    .word    0x0000FFFF          @ 0202948C
    .word    0x02162224          @ 02029490
    .word    0x02162764          @ 02029494
    .word    0x02162CA4          @ 02029498
    .word    0x02162724          @ 0202949C
    .word    0x02162C64          @ 020294A0
    .word    0x021631A4          @ 020294A4

@ ======================================================================
@ sub_020294A8  [arm]  addr=0x020294A8 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020294A8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020294A8 f0412de9
    ldr      r4, [pc, #0x144]         @ 020294AC 44419fe5
    mov      r5, r3                   @ 020294B0 0350a0e1
    mov      r3, #0x540               @ 020294B4 153da0e3
    mov      r6, r2                   @ 020294B8 0260a0e1
    mla      r4, r5, r3, r4           @ 020294BC 954324e0
    mov      r7, r1                   @ 020294C0 0170a0e1
    sub      r1, r6, #1               @ 020294C4 011046e2
    add      r1, r7, r1               @ 020294C8 011087e0
    lsl      r1, r1, #0x10            @ 020294CC 0118a0e1
    lsr      r2, r1, #0x10            @ 020294D0 2128a0e1
    add      ip, r4, r7, lsl #1       @ 020294D4 87c084e0
    add      r3, r4, r2, lsl #1       @ 020294D8 823084e0
    mov      r8, r0                   @ 020294DC 0080a0e1
    cmp      ip, r3                   @ 020294E0 03005ce1
    bhi      loc_02029508             @ 020294E4 0700008a
    ldr      r0, [pc, #0x10c]         @ 020294E8 0c019fe5

@ ======================================================================
@ sub_020294EC  [arm]  addr=0x020294EC size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020294EC, sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020294EC:
    .arm
    ldrh     r1, [ip]                 @ 020294EC b010dce1
    cmp      r1, r0                   @ 020294F0 000051e1
    movne    r0, #0                   @ 020294F4 0000a013
    bne      loc_0202950C             @ 020294F8 0300001a
    add      ip, ip, #2               @ 020294FC 02c08ce2
    cmp      ip, r3                   @ 02029500 03005ce1
    bls      sub_020294EC             @ 02029504 f8ffff9a
loc_02029508:
    mov      r0, #1                   @ 02029508 0100a0e3
loc_0202950C:
    cmp      r0, #0                   @ 0202950C 000050e3
    beq      loc_02029550             @ 02029510 0e00000a
    ldr      r0, [pc, #0xe4]          @ 02029514 e4009fe5
    sub      r1, r2, r7               @ 02029518 071042e0
    ldrh     lr, [r0]                 @ 0202951C b0e0d0e1
    add      r3, r1, #1               @ 02029520 013081e2
    add      r1, r4, r7, lsl #1       @ 02029524 871084e0
    add      ip, lr, #1               @ 02029528 01c08ee2
    strh     ip, [r0]                 @ 0202952C b0c0c0e1
    strh     lr, [r8, #0x10]          @ 02029530 b0e1c8e1
    strh     r7, [r8, #4]             @ 02029534 b470c8e1
    strh     r2, [r8, #6]             @ 02029538 b620c8e1
    strh     r7, [r8, #8]             @ 0202953C b870c8e1
    ldrh     r0, [r8, #0x10]          @ 02029540 b001d8e1
    lsl      r2, r3, #1               @ 02029544 8320a0e1
    bl       sub_02007E90             @ 02029548 507affeb
    b        loc_02029558             @ 0202954C 010000ea
loc_02029550:
    mov      r0, #0                   @ 02029550 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02029554 f081bde8
loc_02029558:
    lsl      r0, r6, #0xe             @ 02029558 0607a0e1
    lsr      r1, r0, #0x10            @ 0202955C 2018a0e1
    lsl      r0, r7, #0xe             @ 02029560 0707a0e1
    sub      r1, r1, #1               @ 02029564 011041e2
    add      r1, r1, r0, lsr #16      @ 02029568 201881e0
    lsl      r2, r1, #0x10            @ 0202956C 0128a0e1
    lsr      r1, r0, #0x10            @ 02029570 2018a0e1
    add      r4, r4, #0x500           @ 02029574 054c84e2
    lsr      r3, r2, #0x10            @ 02029578 2238a0e1
    add      r7, r4, r1, lsl #1       @ 0202957C 817084e0
    add      r6, r4, r3, lsl #1       @ 02029580 836084e0
    cmp      r7, r6                   @ 02029584 060057e1
    bhi      loc_020295AC             @ 02029588 0700008a
    ldr      r0, [pc, #0x68]          @ 0202958C 68009fe5

@ ======================================================================
@ sub_02029590  [arm]  addr=0x02029590 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029590, sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029590:
    .arm
    ldrh     r2, [r7]                 @ 02029590 b020d7e1
    cmp      r2, r0                   @ 02029594 000052e1
    movne    r0, #0                   @ 02029598 0000a013
    bne      loc_020295B0             @ 0202959C 0300001a
    add      r7, r7, #2               @ 020295A0 027087e2
    cmp      r7, r6                   @ 020295A4 060057e1
    bls      sub_02029590             @ 020295A8 f8ffff9a
loc_020295AC:
    mov      r0, #1                   @ 020295AC 0100a0e3
loc_020295B0:
    cmp      r0, #0                   @ 020295B0 000050e3
    beq      loc_020295E0             @ 020295B4 0900000a
    strh     r1, [r8, #0xa]           @ 020295B8 ba10c8e1
    strh     r3, [r8, #0xc]           @ 020295BC bc30c8e1
    strh     r1, [r8, #0xe]           @ 020295C0 be10c8e1
    sub      r0, r3, r1               @ 020295C4 010043e0
    add      r2, r0, #1               @ 020295C8 012080e2
    ldrh     r0, [r8, #0x10]          @ 020295CC b001d8e1
    add      r1, r4, r1, lsl #1       @ 020295D0 811084e0
    lsl      r2, r2, #1               @ 020295D4 8220a0e1
    bl       sub_02007E90             @ 020295D8 2c7affeb
    b        loc_020295E8             @ 020295DC 010000ea
loc_020295E0:
    mov      r0, #0                   @ 020295E0 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020295E4 f081bde8
loc_020295E8:
    mov      r0, #1                   @ 020295E8 0100a0e3
    str      r0, [r8, #0x14]          @ 020295EC 140088e5
    str      r5, [r8]                 @ 020295F0 005088e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020295F4 f081bde8
    .word    0x02162224          @ 020295F8
    .word    0x0000FFFF          @ 020295FC
    .word    0x02162220          @ 02029600

@ ======================================================================
@ sub_02029604  [arm]  addr=0x02029604 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020296C0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02029604:
    .arm
    push     {r3, r4, r5, lr}         @ 02029604 38402de9
    ldrh     ip, [r0, #6]             @ 02029608 b6c0d0e1
    ldrh     r5, [r0, #8]             @ 0202960C b850d0e1
    mov      r4, #0                   @ 02029610 0040a0e3
    add      r3, ip, #1               @ 02029614 01308ce2
    cmp      r5, r3                   @ 02029618 030055e1
    bgt      loc_0202962C             @ 0202961C 020000ca
    ldrh     r3, [r0, #4]             @ 02029620 b430d0e1
    cmp      r3, ip                   @ 02029624 0c0053e1
    movls    r4, #1                   @ 02029628 0140a093
loc_0202962C:
    cmp      r4, #0                   @ 0202962C 000054e3
    moveq    r3, #0                   @ 02029630 0030a003
    beq      loc_02029648             @ 02029634 0300000a
    sub      r3, ip, r5               @ 02029638 05304ce0
    add      r3, r3, #1               @ 0202963C 013083e2
    lsl      r3, r3, #0x10            @ 02029640 0338a0e1
    lsr      r3, r3, #0x10            @ 02029644 2338a0e1
loc_02029648:
    cmp      r3, r2                   @ 02029648 020053e1
    movhs    r3, #1                   @ 0202964C 0130a023
    movlo    r3, #0                   @ 02029650 0030a033
    cmp      r3, #0                   @ 02029654 000053e3
    beq      loc_020296C8             @ 02029658 1a00000a
    ldr      lr, [r0]                 @ 0202965C 00e090e5
    ldr      ip, [pc, #0x68]          @ 02029660 68c09fe5
    mov      r3, #0x540               @ 02029664 153da0e3
    mla      ip, lr, r3, ip           @ 02029668 9ec32ce0
    ldrh     r3, [r0, #8]             @ 0202966C b830d0e1
    add      ip, ip, #0x100           @ 02029670 01cc8ce2
    cmp      r2, #0                   @ 02029674 000052e3
    add      r5, ip, r3, lsl #3       @ 02029678 83518ce0
    mov      r4, #0                   @ 0202967C 0040a0e3
    ble      sub_020296C0             @ 02029680 0e0000da

@ ======================================================================
@ sub_02029684  [arm]  addr=0x02029684 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029684
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029684:
    .arm
    ldrh     lr, [r1]                 @ 02029684 b0e0d1e1
    lsl      r3, r4, #3               @ 02029688 8431a0e1
    add      ip, r5, r4, lsl #3       @ 0202968C 84c185e0
    strh     lr, [r5, r3]             @ 02029690 b3e085e1
    ldrh     r3, [r1, #2]             @ 02029694 b230d1e1
    add      r4, r4, #1               @ 02029698 014084e2
    cmp      r4, r2                   @ 0202969C 020054e1
    strh     r3, [ip, #2]             @ 020296A0 b230cce1
    ldrh     r3, [r1, #4]             @ 020296A4 b430d1e1
    add      r1, r1, #8               @ 020296A8 081081e2
    strh     r3, [ip, #4]             @ 020296AC b430cce1
    ldrh     r3, [r0, #8]             @ 020296B0 b830d0e1
    add      r3, r3, #1               @ 020296B4 013083e2
    strh     r3, [r0, #8]             @ 020296B8 b830c0e1
    blt      sub_02029684             @ 020296BC f0ffffba

@ ======================================================================
@ sub_020296C0  [arm]  addr=0x020296C0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020296C0:
    .arm
    mov      r0, #1                   @ 020296C0 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020296C4 3880bde8
loc_020296C8:
    mov      r0, #0                   @ 020296C8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020296CC 3880bde8
    .word    0x02162224          @ 020296D0

@ ======================================================================
@ sub_020296D4  [arm]  addr=0x020296D4 size=0xE4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020296D4:
    .arm
    push     {r4, lr}                 @ 020296D4 10402de9
    ldrh     lr, [r0, #6]             @ 020296D8 b6e0d0e1
    ldrh     ip, [r0, #8]             @ 020296DC b8c0d0e1
    mov      r4, #0                   @ 020296E0 0040a0e3
    add      r3, lr, #1               @ 020296E4 01308ee2
    cmp      ip, r3                   @ 020296E8 03005ce1
    bgt      loc_020296FC             @ 020296EC 020000ca
    ldrh     r3, [r0, #4]             @ 020296F0 b430d0e1
    cmp      r3, lr                   @ 020296F4 0e0053e1
    movls    r4, #1                   @ 020296F8 0140a093
loc_020296FC:
    cmp      r4, #0                   @ 020296FC 000054e3
    moveq    r3, #0                   @ 02029700 0030a003
    beq      loc_02029718             @ 02029704 0300000a
    sub      r3, lr, ip               @ 02029708 0c304ee0
    add      r3, r3, #1               @ 0202970C 013083e2
    lsl      r3, r3, #0x10            @ 02029710 0338a0e1
    lsr      r3, r3, #0x10            @ 02029714 2338a0e1
loc_02029718:
    cmp      r3, #1                   @ 02029718 010053e3
    movhs    r3, #1                   @ 0202971C 0130a023
    movlo    r3, #0                   @ 02029720 0030a033
    cmp      r3, #0                   @ 02029724 000053e3
    beq      loc_020297A8             @ 02029728 1e00000a
    ldr      r4, [r0]                 @ 0202972C 004090e5
    ldr      ip, [pc, #0x78]          @ 02029730 78c09fe5
    mov      r3, #0x540               @ 02029734 153da0e3
    mla      ip, r4, r3, ip           @ 02029738 94c32ce0
    ldrh     r3, [r0, #8]             @ 0202973C b830d0e1
    add      r4, ip, #0x100           @ 02029740 014c8ce2
    ldrh     ip, [r1]                 @ 02029744 b0c0d1e1
    lsl      lr, r3, #3               @ 02029748 83e1a0e1
    add      r3, r4, r3, lsl #3       @ 0202974C 833184e0
    strh     ip, [r4, lr]             @ 02029750 bec084e1
    ldrh     lr, [r1, #2]             @ 02029754 b2e0d1e1
    ldr      ip, [pc, #0x54]          @ 02029758 54c09fe5
    strh     lr, [r3, #2]             @ 0202975C b2e0c3e1
    ldrh     r1, [r1, #4]             @ 02029760 b410d1e1
    cmp      r2, ip                   @ 02029764 0c0052e1
    strh     r1, [r3, #4]             @ 02029768 b410c3e1
    beq      loc_02029794             @ 0202976C 0800000a
    ldr      r1, [r3]                 @ 02029770 001093e5
    lsl      ip, r1, #0x16            @ 02029774 01cba0e1
    lsr      ip, ip, #0x1e            @ 02029778 2ccfa0e1
    tst      ip, #1                   @ 0202977C 01001ce3
    beq      loc_02029794             @ 02029780 0300000a
    bic      ip, r1, #0x3e000000      @ 02029784 3ec4c1e3
    lsl      r1, r2, #0x1b            @ 02029788 821da0e1
    orr      r1, ip, r1, lsr #2       @ 0202978C 21118ce1
    str      r1, [r3]                 @ 02029790 001083e5
loc_02029794:
    ldrh     r1, [r0, #8]             @ 02029794 b810d0e1
    add      r1, r1, #1               @ 02029798 011081e2
    strh     r1, [r0, #8]             @ 0202979C b810c0e1
    mov      r0, #1                   @ 020297A0 0100a0e3
    pop      {r4, pc}                 @ 020297A4 1080bde8
loc_020297A8:
    mov      r0, #0                   @ 020297A8 0000a0e3
    pop      {r4, pc}                 @ 020297AC 1080bde8
    .word    0x02162224          @ 020297B0
    .word    0x0000FFFE          @ 020297B4

@ ======================================================================
@ sub_020297B8  [arm]  addr=0x020297B8 size=0xC4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020297B8:
    .arm
    push     {r3, lr}                 @ 020297B8 08402de9
    ldrh     lr, [r0, #0xc]           @ 020297BC bce0d0e1
    ldrh     ip, [r0, #0xe]           @ 020297C0 bec0d0e1
    mov      r3, #0                   @ 020297C4 0030a0e3
    add      r2, lr, #1               @ 020297C8 01208ee2
    cmp      ip, r2                   @ 020297CC 02005ce1
    bgt      loc_020297E0             @ 020297D0 020000ca
    ldrh     r2, [r0, #0xa]           @ 020297D4 ba20d0e1
    cmp      r2, lr                   @ 020297D8 0e0052e1
    movls    r3, #1                   @ 020297DC 0130a093
loc_020297E0:
    cmp      r3, #0                   @ 020297E0 000053e3
    moveq    r2, #0                   @ 020297E4 0020a003
    beq      loc_020297FC             @ 020297E8 0300000a
    sub      r2, lr, ip               @ 020297EC 0c204ee0
    add      r2, r2, #1               @ 020297F0 012082e2
    lsl      r2, r2, #0x10            @ 020297F4 0228a0e1
    lsr      r2, r2, #0x10            @ 020297F8 2228a0e1
loc_020297FC:
    cmp      r2, #1                   @ 020297FC 010052e3
    movhs    r2, #1                   @ 02029800 0120a023
    movlo    r2, #0                   @ 02029804 0020a033
    cmp      r2, #0                   @ 02029808 000052e3
    ldreq    r0, [pc, #0x60]          @ 0202980C 60009f05
    popeq    {r3, pc}                 @ 02029810 0880bd08
    ldr      lr, [r0]                 @ 02029814 00e090e5
    ldr      r3, [pc, #0x58]          @ 02029818 58309fe5
    mov      r2, #0x540               @ 0202981C 152da0e3
    mla      ip, lr, r2, r3           @ 02029820 9e322ce0
    ldr      r3, [r1]                 @ 02029824 003091e5
    ldrh     r2, [r0, #0xe]           @ 02029828 be20d0e1
    add      ip, ip, #0x100           @ 0202982C 01cc8ce2
    asr      r3, r3, #4               @ 02029830 4332a0e1
    add      ip, ip, r2, lsl #5       @ 02029834 82c28ce0
    strh     r3, [ip, #6]             @ 02029838 b630cce1
    ldr      r3, [r1, #4]             @ 0202983C 043091e5
    asr      r3, r3, #4               @ 02029840 4332a0e1
    strh     r3, [ip, #0xe]           @ 02029844 be30cce1
    ldr      r3, [r1, #8]             @ 02029848 083091e5
    asr      r3, r3, #4               @ 0202984C 4332a0e1
    strh     r3, [ip, #0x16]          @ 02029850 b631cce1
    ldr      r1, [r1, #0xc]           @ 02029854 0c1091e5
    asr      r1, r1, #4               @ 02029858 4112a0e1
    strh     r1, [ip, #0x1e]          @ 0202985C be11cce1
    ldrh     r1, [r0, #0xe]           @ 02029860 be10d0e1
    add      r1, r1, #1               @ 02029864 011081e2
    strh     r1, [r0, #0xe]           @ 02029868 be10c0e1
    mov      r0, r2                   @ 0202986C 0200a0e1
    pop      {r3, pc}                 @ 02029870 0880bde8
    .word    0x0000FFFE          @ 02029874
    .word    0x02162224          @ 02029878

@ ======================================================================
@ sub_0202987C  [arm]  addr=0x0202987C size=0x204  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: cache_mpu_02006154, sub_020025B8, sub_0200261C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202987C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202987C f84f2de9
    mov      r7, r0                   @ 02029880 0070a0e1
    ldr      r0, [r7, #0x14]          @ 02029884 140097e5
    cmp      r0, #0                   @ 02029888 000050e3
    beq      loc_02029910             @ 0202988C 1f00000a
    ldr      r6, [r7]                 @ 02029890 006097e5
    ldr      r1, [pc, #0x1dc]         @ 02029894 dc119fe5
    mov      r0, #0x540               @ 02029898 150da0e3
    mla      r1, r6, r0, r1           @ 0202989C 961021e0
    ldrh     r3, [r7, #4]             @ 020298A0 b430d7e1
    ldrh     r0, [r7, #6]             @ 020298A4 b600d7e1
    add      r5, r1, #0x100           @ 020298A8 015c81e2
    lsl      r4, r3, #3               @ 020298AC 8341a0e1
    sub      r0, r0, r3               @ 020298B0 030040e0
    add      r0, r0, #1               @ 020298B4 010080e2
    lsl      r0, r0, #0x13            @ 020298B8 8009a0e1
    lsr      r8, r0, #0x10            @ 020298BC 2088a0e1
    lsl      r2, r4, #0x10            @ 020298C0 0428a0e1
    mov      r1, r8                   @ 020298C4 0810a0e1
    add      r0, r5, r3, lsl #3       @ 020298C8 830185e0
    lsr      r7, r2, #0x10            @ 020298CC 2278a0e1
    bl       cache_mpu_02006154       @ 020298D0 1f72ffeb
    cmp      r6, #0                   @ 020298D4 000056e3
    beq      loc_020298E8             @ 020298D8 0200000a
    cmp      r6, #1                   @ 020298DC 010056e3
    beq      loc_020298FC             @ 020298E0 0500000a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020298E4 f88fbde8
loc_020298E8:
    mov      r1, r7                   @ 020298E8 0710a0e1
    mov      r2, r8                   @ 020298EC 0820a0e1
    add      r0, r5, r4               @ 020298F0 040085e0
    bl       sub_020025B8             @ 020298F4 2f63ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020298F8 f88fbde8
loc_020298FC:
    mov      r1, r7                   @ 020298FC 0710a0e1
    mov      r2, r8                   @ 02029900 0820a0e1
    add      r0, r5, r4               @ 02029904 040085e0
    bl       sub_0200261C             @ 02029908 4363ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202990C f88fbde8
loc_02029910:
    ldr      r0, [r7]                 @ 02029910 000097e5
    ldr      r2, [pc, #0x15c]         @ 02029914 5c219fe5
    mov      r1, #0x540               @ 02029918 151da0e3
    mla      r2, r0, r1, r2           @ 0202991C 902122e0
    ldrh     r5, [r7, #4]             @ 02029920 b450d7e1
    ldrh     r1, [r7, #6]             @ 02029924 b610d7e1
    ldr      r3, [pc, #0x14c]         @ 02029928 4c319fe5 | ptr 0x0214C140
    add      r4, r2, #0x100           @ 0202992C 014c82e2
    sub      r1, r1, r5               @ 02029930 051041e0
    add      r1, r1, #1               @ 02029934 011081e2
    lsl      r1, r1, #0x10            @ 02029938 0118a0e1
    lsl      r2, r5, #0x13            @ 0202993C 8529a0e1
    add      r6, r4, r5, lsl #3       @ 02029940 856184e0
    lsrs     r5, r1, #0x10            @ 02029944 2158b0e1
    lsr      r4, r2, #0x10            @ 02029948 2248a0e1
    ldr      sb, [r3, r0, lsl #2]     @ 0202994C 009193e7
    mov      sl, #0                   @ 02029950 00a0a0e3
    beq      loc_02029990             @ 02029954 0d00000a
    mov      r8, #6                   @ 02029958 0680a0e3
loc_0202995C:
    mov      r0, r6                   @ 0202995C 0600a0e1
    mov      r1, r4                   @ 02029960 0410a0e1
    mov      r2, r8                   @ 02029964 0820a0e1
    blx      sb                       @ 02029968 39ff2fe1
    add      r2, r4, #8               @ 0202996C 082084e2
    add      r0, sl, #1               @ 02029970 01008ae2
    lsl      r1, r0, #0x10            @ 02029974 0018a0e1
    lsl      r0, r2, #0x10            @ 02029978 0208a0e1
    cmp      r5, r1, lsr #16          @ 0202997C 210855e1
    lsr      r4, r0, #0x10            @ 02029980 2048a0e1
    add      r6, r6, #8               @ 02029984 086086e2
    lsr      sl, r1, #0x10            @ 02029988 21a8a0e1
    bhi      loc_0202995C             @ 0202998C f2ffff8a
loc_02029990:
    ldrh     r2, [r7, #0xc]           @ 02029990 bc20d7e1
    ldrh     r1, [r7, #0xe]           @ 02029994 be10d7e1
    mov      r3, #0                   @ 02029998 0030a0e3
    add      r0, r2, #1               @ 0202999C 010082e2
    cmp      r1, r0                   @ 020299A0 000051e1
    bgt      loc_020299B4             @ 020299A4 020000ca
    ldrh     r0, [r7, #0xa]           @ 020299A8 ba00d7e1
    cmp      r0, r2                   @ 020299AC 020050e1
    movls    r3, #1                   @ 020299B0 0130a093
loc_020299B4:
    cmp      r3, #0                   @ 020299B4 000053e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020299B8 f88fbd08
    ldr      r0, [r7]                 @ 020299BC 000097e5
    ldr      r2, [pc, #0xb0]          @ 020299C0 b0209fe5
    mov      r1, #0x540               @ 020299C4 151da0e3
    mla      r2, r0, r1, r2           @ 020299C8 902122e0
    ldr      r3, [pc, #0xa8]          @ 020299CC a8309fe5 | ptr 0x0214C140
    ldrh     r5, [r7, #0xa]           @ 020299D0 ba50d7e1
    ldrh     r1, [r7, #0xc]           @ 020299D4 bc10d7e1
    add      r4, r2, #0x100           @ 020299D8 014c82e2
    lsl      r2, r5, #0x15            @ 020299DC 852aa0e1
    sub      r1, r1, r5               @ 020299E0 051041e0
    add      r1, r1, #1               @ 020299E4 011081e2
    lsl      r1, r1, #0x10            @ 020299E8 0118a0e1
    ldr      r6, [r3, r0, lsl #2]     @ 020299EC 006193e7
    add      sl, r4, r5, lsl #5       @ 020299F0 85a284e0
    lsrs     sb, r1, #0x10            @ 020299F4 2198b0e1
    lsr      r8, r2, #0x10            @ 020299F8 2288a0e1
    mov      r7, #0                   @ 020299FC 0070a0e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02029A00 f88fbd08
    mov      r5, #2                   @ 02029A04 0250a0e3
    mov      r4, r5                   @ 02029A08 0540a0e1
    mov      fp, r5                   @ 02029A0C 05b0a0e1
loc_02029A10:
    mov      r2, r5                   @ 02029A10 0520a0e1
    add      r0, sl, #6               @ 02029A14 06008ae2
    add      r1, r8, #6               @ 02029A18 061088e2
    blx      r6                       @ 02029A1C 36ff2fe1
    mov      r2, r4                   @ 02029A20 0420a0e1
    add      r0, sl, #0xe             @ 02029A24 0e008ae2
    add      r1, r8, #0xe             @ 02029A28 0e1088e2
    blx      r6                       @ 02029A2C 36ff2fe1
    add      r0, sl, #0x16            @ 02029A30 16008ae2
    add      r1, r8, #0x16            @ 02029A34 161088e2
    mov      r2, fp                   @ 02029A38 0b20a0e1
    blx      r6                       @ 02029A3C 36ff2fe1
    add      r0, sl, #0x1e            @ 02029A40 1e008ae2
    add      r1, r8, #0x1e            @ 02029A44 1e1088e2
    mov      r2, #2                   @ 02029A48 0220a0e3
    blx      r6                       @ 02029A4C 36ff2fe1
    add      r0, r8, #0x20            @ 02029A50 200088e2
    lsl      r0, r0, #0x10            @ 02029A54 0008a0e1
    lsr      r8, r0, #0x10            @ 02029A58 2088a0e1
    add      r0, r7, #1               @ 02029A5C 010087e2
    lsl      r0, r0, #0x10            @ 02029A60 0008a0e1
    add      sl, sl, #0x20            @ 02029A64 20a08ae2
    cmp      sb, r0, lsr #16          @ 02029A68 200859e1
    lsr      r7, r0, #0x10            @ 02029A6C 2078a0e1
    bhi      loc_02029A10             @ 02029A70 e6ffff8a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02029A74 f88fbde8
    .word    0x02162224          @ 02029A78
    .word    0x0214C140          @ 02029A7C

@ ======================================================================
@ sub_02029A80  [arm]  addr=0x02029A80 size=0x144  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: cache_mpu_0200611C, memcpy_020077F8, sub_02007EC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029A80:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02029A80 78402de9
    sub      sp, sp, #4               @ 02029A84 04d04de2
    mov      r5, r0                   @ 02029A88 0050a0e1
    ldr      r0, [r5, #0x14]          @ 02029A8C 140095e5
    cmp      r0, #0                   @ 02029A90 000050e3
    beq      loc_02029B50             @ 02029A94 2d00000a
    ldrh     r3, [r5, #6]             @ 02029A98 b630d5e1
    ldrh     r1, [r5, #8]             @ 02029A9C b810d5e1
    mov      r2, #0                   @ 02029AA0 0020a0e3
    add      r0, r3, #1               @ 02029AA4 010083e2
    cmp      r1, r0                   @ 02029AA8 000051e1
    bgt      loc_02029ABC             @ 02029AAC 020000ca
    ldrh     r0, [r5, #4]             @ 02029AB0 b400d5e1
    cmp      r0, r3                   @ 02029AB4 030050e1
    movls    r2, #1                   @ 02029AB8 0120a093
loc_02029ABC:
    cmp      r2, #0                   @ 02029ABC 000052e3
    moveq    r4, #0                   @ 02029AC0 0040a003
    beq      loc_02029ADC             @ 02029AC4 0400000a
    ldrh     r0, [r5, #4]             @ 02029AC8 b400d5e1
    sub      r0, r3, r0               @ 02029ACC 000043e0
    add      r0, r0, #1               @ 02029AD0 010080e2
    lsl      r0, r0, #0x10            @ 02029AD4 0008a0e1
    lsr      r4, r0, #0xd             @ 02029AD8 a046a0e1
loc_02029ADC:
    ldr      r2, [r5]                 @ 02029ADC 002095e5
    ldr      r1, [pc, #0xd4]          @ 02029AE0 d4109fe5
    mov      r0, #0x540               @ 02029AE4 150da0e3
    mla      r1, r2, r0, r1           @ 02029AE8 921021e0
    add      r2, r1, #0x100           @ 02029AEC 012c81e2
    ldrh     r0, [r5, #4]             @ 02029AF0 b400d5e1
    mov      r1, r4                   @ 02029AF4 0410a0e1
    add      r6, r2, r0, lsl #3       @ 02029AF8 806182e0
    mov      r0, r6                   @ 02029AFC 0600a0e1
    bl       cache_mpu_0200611C       @ 02029B00 8571ffeb
    ldr      r0, [pc, #0xb4]          @ 02029B04 b4009fe5 | ptr 0x021460E4
    mvn      r1, #0                   @ 02029B08 0010e0e3
    ldr      r0, [r0]                 @ 02029B0C 000090e5
    cmp      r0, #3                   @ 02029B10 030050e3
    mvnhi    r0, #0                   @ 02029B14 0000e083
    cmp      r0, r1                   @ 02029B18 010050e1
    beq      loc_02029B3C             @ 02029B1C 0600000a
    mov      ip, #1                   @ 02029B20 01c0a0e3
    mov      r1, r6                   @ 02029B24 0610a0e1
    mov      r3, r4                   @ 02029B28 0430a0e1
    mov      r2, #0xc0                @ 02029B2C c020a0e3
    str      ip, [sp]                 @ 02029B30 00c08de5
    bl       memcpy_020077F8          @ 02029B34 2f77ffeb
    b        loc_02029BA4             @ 02029B38 190000ea
loc_02029B3C:
    mov      r1, r6                   @ 02029B3C 0610a0e1
    mov      r2, r4                   @ 02029B40 0420a0e1
    mov      r0, #0xc0                @ 02029B44 c000a0e3
    bl       sub_02007EC4             @ 02029B48 dd78ffeb
    b        loc_02029BA4             @ 02029B4C 140000ea
loc_02029B50:
    ldr      r2, [r5]                 @ 02029B50 002095e5
    ldr      r1, [pc, #0x60]          @ 02029B54 60109fe5
    mov      r0, #0x540               @ 02029B58 150da0e3
    mla      r1, r2, r0, r1           @ 02029B5C 921021e0
    ldrh     r2, [r5, #4]             @ 02029B60 b420d5e1
    ldrh     r0, [r5, #6]             @ 02029B64 b600d5e1
    add      r1, r1, #0x100           @ 02029B68 011c81e2
    add      r3, r1, r2, lsl #3       @ 02029B6C 823181e0
    sub      r0, r0, r2               @ 02029B70 020040e0
    add      r0, r0, #1               @ 02029B74 010080e2
    lsl      r0, r0, #0x10            @ 02029B78 0008a0e1
    lsrs     r2, r0, #0x10            @ 02029B7C 2028b0e1
    mov      r0, #0                   @ 02029B80 0000a0e3
    beq      loc_02029BA4             @ 02029B84 0600000a
    mov      r1, #0xc0                @ 02029B88 c010a0e3
loc_02029B8C:
    add      r0, r0, #1               @ 02029B8C 010080e2
    lsl      r0, r0, #0x10            @ 02029B90 0008a0e1
    cmp      r2, r0, lsr #16          @ 02029B94 200852e1
    strh     r1, [r3], #8             @ 02029B98 b810c3e0
    lsr      r0, r0, #0x10            @ 02029B9C 2008a0e1
    bhi      loc_02029B8C             @ 02029BA0 f9ffff8a
loc_02029BA4:
    ldrh     r0, [r5, #4]             @ 02029BA4 b400d5e1
    strh     r0, [r5, #8]             @ 02029BA8 b800c5e1
    ldrh     r0, [r5, #0xa]           @ 02029BAC ba00d5e1
    strh     r0, [r5, #0xe]           @ 02029BB0 be00c5e1
    add      sp, sp, #4               @ 02029BB4 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 02029BB8 7880bde8
    .word    0x02162224          @ 02029BBC
    .word    0x021460E4          @ 02029BC0

@ ======================================================================
@ thunk_02029BC4  [arm]  addr=0x02029BC4 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029BC4:
    .arm
    lsl      r1, r1, #1               @ 02029BC4 8110a0e1
    ldrh     r0, [r0, r1]             @ 02029BC8 b10090e1
    bx       lr                       @ 02029BCC 1eff2fe1

@ ======================================================================
@ sub_02029BD0  [arm]  addr=0x02029BD0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029BD0:
    .arm
    mov      r2, #0                   @ 02029BD0 0020a0e3
    mvn      r1, #0                   @ 02029BD4 0010e0e3

@ ======================================================================
@ sub_02029BD8  [arm]  addr=0x02029BD8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029BD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029BD8:
    .arm
    str      r1, [r0, r2, lsl #2]     @ 02029BD8 021180e7
    add      r2, r2, #1               @ 02029BDC 012082e2
    cmp      r2, #3                   @ 02029BE0 030052e3
    blt      sub_02029BD8             @ 02029BE4 fbffffba
    bx       lr                       @ 02029BE8 1eff2fe1

@ ======================================================================
@ thunk_02029BEC  [arm]  addr=0x02029BEC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029BEC:
    .arm
    str      r2, [r0, r1, lsl #2]     @ 02029BEC 012180e7
    bx       lr                       @ 02029BF0 1eff2fe1

@ ======================================================================
@ thunk_02029BF4  [arm]  addr=0x02029BF4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029BF4:
    .arm
    ldr      r0, [r0, r1, lsl #2]     @ 02029BF4 010190e7
    bx       lr                       @ 02029BF8 1eff2fe1

@ ======================================================================
@ sub_02029BFC  [arm]  addr=0x02029BFC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029BFC:
    .arm
    ldr      r1, [r0, r1, lsl #2]     @ 02029BFC 011190e7
    mvn      r0, #0                   @ 02029C00 0000e0e3
    cmp      r1, r0                   @ 02029C04 000051e1
    movne    r0, #1                   @ 02029C08 0100a013
    moveq    r0, #0                   @ 02029C0C 0000a003
    bx       lr                       @ 02029C10 1eff2fe1

@ ======================================================================
@ sub_02029C14  [arm]  addr=0x02029C14 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029C14:
    .arm
    mov      r3, #0                   @ 02029C14 0030a0e3
    mvn      r2, #0                   @ 02029C18 0020e0e3

@ ======================================================================
@ sub_02029C1C  [arm]  addr=0x02029C1C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029C1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029C1C:
    .arm
    add      r1, r0, r3, lsl #2       @ 02029C1C 031180e0
    add      r3, r3, #1               @ 02029C20 013083e2
    str      r2, [r1, #8]             @ 02029C24 082081e5
    cmp      r3, #3                   @ 02029C28 030053e3
    blt      sub_02029C1C             @ 02029C2C faffffba
    bx       lr                       @ 02029C30 1eff2fe1

@ ======================================================================
@ thunk_02029C34  [arm]  addr=0x02029C34 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029C34:
    .arm
    add      r0, r0, r1, lsl #2       @ 02029C34 010180e0
    str      r2, [r0, #8]             @ 02029C38 082080e5
    bx       lr                       @ 02029C3C 1eff2fe1

@ ======================================================================
@ thunk_02029C40  [arm]  addr=0x02029C40 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029C40:
    .arm
    add      r0, r0, r1, lsl #2       @ 02029C40 010180e0
    ldr      r0, [r0, #8]             @ 02029C44 080090e5
    bx       lr                       @ 02029C48 1eff2fe1

@ ======================================================================
@ sub_02029C4C  [arm]  addr=0x02029C4C size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029C4C:
    .arm
    add      r0, r0, r1, lsl #2       @ 02029C4C 010180e0
    ldr      r1, [r0, #8]             @ 02029C50 081090e5
    mvn      r0, #0                   @ 02029C54 0000e0e3
    cmp      r1, r0                   @ 02029C58 000051e1
    movne    r0, #1                   @ 02029C5C 0100a013
    moveq    r0, #0                   @ 02029C60 0000a003
    bx       lr                       @ 02029C64 1eff2fe1

@ ======================================================================
@ sub_02029C68  [arm]  addr=0x02029C68 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02029C68:
    .arm
    mov      r2, #0                   @ 02029C68 0020a0e3
    mvn      r1, #0                   @ 02029C6C 0010e0e3

@ ======================================================================
@ sub_02029C70  [arm]  addr=0x02029C70 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029C70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029C70:
    .arm
    str      r1, [r0, r2, lsl #2]     @ 02029C70 021180e7
    add      r2, r2, #1               @ 02029C74 012082e2
    cmp      r2, #3                   @ 02029C78 030052e3
    blt      sub_02029C70             @ 02029C7C fbffffba
    bx       lr                       @ 02029C80 1eff2fe1

@ ======================================================================
@ thunk_02029C84  [arm]  addr=0x02029C84 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029C84:
    .arm
    str      r2, [r0, r1, lsl #2]     @ 02029C84 012180e7
    bx       lr                       @ 02029C88 1eff2fe1

@ ======================================================================
@ thunk_02029C8C  [arm]  addr=0x02029C8C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02029C8C:
    .arm
    ldr      r0, [r0, r1, lsl #2]     @ 02029C8C 010190e7
    bx       lr                       @ 02029C90 1eff2fe1

@ ======================================================================
@ sub_02029C94  [arm]  addr=0x02029C94 size=0x160  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02029BEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029C94:
    .arm
    push     {r3, lr}                 @ 02029C94 08402de9
    ldr      lr, [r0, #8]             @ 02029C98 08e090e5
    mov      ip, r1                   @ 02029C9C 01c0a0e1
    cmp      lr, #0                   @ 02029CA0 00005ee3
    ldrh     r1, [r0, #2]             @ 02029CA4 b210d0e1
    bne      loc_02029DB4             @ 02029CA8 4100001a
    cmp      r1, #0x10                @ 02029CAC 100051e3
    bgt      loc_02029CE8             @ 02029CB0 0c0000ca
    bge      loc_02029D14             @ 02029CB4 160000aa
    cmp      r1, #8                   @ 02029CB8 080051e3
    addls    pc, pc, r1, lsl #2       @ 02029CBC 01f18f90
    b        loc_02029D24             @ 02029CC0 170000ea
    .word    0xEA000016          @ 02029CC4
    .word    0xEA000009          @ 02029CC8
    .word    0xEA00000A          @ 02029CCC
    .word    0xEA000013          @ 02029CD0
    .word    0xEA00000A          @ 02029CD4
    .word    0xEA000011          @ 02029CD8
    .word    0xEA000010          @ 02029CDC
    .word    0xEA00000F          @ 02029CE0
    .word    0xEA000008          @ 02029CE4
loc_02029CE8:
    cmp      r1, #0x20                @ 02029CE8 200051e3
    beq      loc_02029D1C             @ 02029CEC 0a00000a
    b        loc_02029D24             @ 02029CF0 0b0000ea
    .word    0xE3A01000          @ 02029CF4
    .word    0xEA00000A          @ 02029CF8
    .word    0xE3A01001          @ 02029CFC
    .word    0xEA000008          @ 02029D00
    .word    0xE3A01002          @ 02029D04
    .word    0xEA000006          @ 02029D08
    .word    0xE3A01003          @ 02029D0C
    .word    0xEA000004          @ 02029D10
loc_02029D14:
    mov      r1, #4                   @ 02029D14 0410a0e3
    b        loc_02029D28             @ 02029D18 020000ea
loc_02029D1C:
    mov      r1, #5                   @ 02029D1C 0510a0e3
    b        loc_02029D28             @ 02029D20 000000ea
loc_02029D24:
    mov      r1, #0                   @ 02029D24 0010a0e3
loc_02029D28:
    str      r1, [r3, #0xc]           @ 02029D28 0c1083e5
    ldrh     r1, [r0]                 @ 02029D2C b010d0e1
    cmp      r1, #0x10                @ 02029D30 100051e3
    bgt      loc_02029D6C             @ 02029D34 0c0000ca
    bge      loc_02029D98             @ 02029D38 160000aa
    cmp      r1, #8                   @ 02029D3C 080051e3
    addls    pc, pc, r1, lsl #2       @ 02029D40 01f18f90
    b        loc_02029DA8             @ 02029D44 170000ea
    .word    0xEA000016          @ 02029D48
    .word    0xEA000009          @ 02029D4C
    .word    0xEA00000A          @ 02029D50
    .word    0xEA000013          @ 02029D54
    .word    0xEA00000A          @ 02029D58
    .word    0xEA000011          @ 02029D5C
    .word    0xEA000010          @ 02029D60
    .word    0xEA00000F          @ 02029D64
    .word    0xEA000008          @ 02029D68
loc_02029D6C:
    cmp      r1, #0x20                @ 02029D6C 200051e3
    beq      loc_02029DA0             @ 02029D70 0a00000a
    b        loc_02029DA8             @ 02029D74 0b0000ea
    .word    0xE3A01000          @ 02029D78
    .word    0xEA00000A          @ 02029D7C
    .word    0xE3A01001          @ 02029D80
    .word    0xEA000008          @ 02029D84
    .word    0xE3A01002          @ 02029D88
    .word    0xEA000006          @ 02029D8C
    .word    0xE3A01003          @ 02029D90
    .word    0xEA000004          @ 02029D94
loc_02029D98:
    mov      r1, #4                   @ 02029D98 0410a0e3
    b        loc_02029DAC             @ 02029D9C 020000ea
loc_02029DA0:
    mov      r1, #5                   @ 02029DA0 0510a0e3
    b        loc_02029DAC             @ 02029DA4 000000ea
loc_02029DA8:
    mov      r1, #0                   @ 02029DA8 0010a0e3
loc_02029DAC:
    str      r1, [r3, #0x10]          @ 02029DAC 101083e5
    b        loc_02029DC0             @ 02029DB0 020000ea
loc_02029DB4:
    str      r1, [r3, #0xc]           @ 02029DB4 0c1083e5
    ldrh     r1, [r0]                 @ 02029DB8 b010d0e1
    str      r1, [r3, #0x10]          @ 02029DBC 101083e5
loc_02029DC0:
    ldr      lr, [r0, #4]             @ 02029DC0 04e090e5
    mov      r1, r2                   @ 02029DC4 0210a0e1
    str      lr, [r3, #0x14]          @ 02029DC8 14e083e5
    mov      r2, #0                   @ 02029DCC 0020a0e3
    str      r2, [r3, #0x18]          @ 02029DD0 182083e5
    mov      r2, #1                   @ 02029DD4 0120a0e3
    str      r2, [r3, #0x1c]          @ 02029DD8 1c2083e5
    ldr      lr, [r0, #8]             @ 02029DDC 08e090e5
    mov      r0, r3                   @ 02029DE0 0300a0e1
    mov      r2, ip                   @ 02029DE4 0c20a0e1
    str      lr, [r3, #0x20]          @ 02029DE8 20e083e5
    bl       thunk_02029BEC           @ 02029DEC 7effffeb
    pop      {r3, pc}                 @ 02029DF0 0880bde8

@ ======================================================================
@ sub_02029DF4  [arm]  addr=0x02029DF4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02029C34
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029DF4:
    .arm
    push     {r3, lr}                 @ 02029DF4 08402de9
    ldr      ip, [r0]                 @ 02029DF8 00c090e5
    mov      lr, r1                   @ 02029DFC 01e0a0e1
    str      ip, [r3]                 @ 02029E00 00c083e5
    ldr      ip, [r0, #4]             @ 02029E04 04c090e5
    mov      r1, r2                   @ 02029E08 0210a0e1
    mov      r0, r3                   @ 02029E0C 0300a0e1
    mov      r2, lr                   @ 02029E10 0e20a0e1
    str      ip, [r3, #4]             @ 02029E14 04c083e5
    bl       thunk_02029C34           @ 02029E18 85ffffeb
    pop      {r3, pc}                 @ 02029E1C 0880bde8

@ ======================================================================
@ sub_02029E20  [arm]  addr=0x02029E20 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029E20:
    .arm
    ldr      r3, [r0]                 @ 02029E20 003090e5
    cmp      r3, #1                   @ 02029E24 010053e3
    bxne     lr                       @ 02029E28 1eff2f11
    ldrh     r3, [r0, #0x12]          @ 02029E2C b231d0e1
    orr      r3, r3, #8               @ 02029E30 083083e3
    strh     r3, [r0, #0x12]          @ 02029E34 b231c0e1
    strh     r1, [r0, #0xc]           @ 02029E38 bc10c0e1
    strh     r2, [r0, #0xe]           @ 02029E3C be20c0e1
    bx       lr                       @ 02029E40 1eff2fe1

@ ======================================================================
@ sub_02029E44  [arm]  addr=0x02029E44 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029E44:
    .arm
    ldr      r2, [r0]                 @ 02029E44 002090e5
    cmp      r2, #1                   @ 02029E48 010052e3
    bxne     lr                       @ 02029E4C 1eff2f11
    ldrh     r2, [r0, #0x12]          @ 02029E50 b221d0e1
    orr      r2, r2, #4               @ 02029E54 042082e3
    strh     r2, [r0, #0x12]          @ 02029E58 b221c0e1
    strh     r1, [r0, #0x10]          @ 02029E5C b011c0e1
    bx       lr                       @ 02029E60 1eff2fe1

@ ======================================================================
@ sub_02029E64  [arm]  addr=0x02029E64 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029E64:
    .arm
    ldr      r3, [r0]                 @ 02029E64 003090e5
    cmp      r3, #1                   @ 02029E68 010053e3
    bxne     lr                       @ 02029E6C 1eff2f11
    ldrh     r3, [r0, #0x12]          @ 02029E70 b231d0e1
    orr      r3, r3, #2               @ 02029E74 023083e3
    strh     r3, [r0, #0x12]          @ 02029E78 b231c0e1
    stmib    r0, {r1, r2}             @ 02029E7C 060080e9
    bx       lr                       @ 02029E80 1eff2fe1

@ ======================================================================
@ thunk_02029E84  [arm]  addr=0x02029E84 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_02029E84:
    .arm
    ldr      ip, [pc, #4]             @ 02029E84 04c09fe5 | func pointer
    str      r1, [r0]                 @ 02029E88 001080e5
    bx       ip                       @ 02029E8C 1cff2fe1
    .word    0x02029E94          @ 02029E90 | func pointer -> sub_02029E94

@ ======================================================================
@ sub_02029E94  [arm]  addr=0x02029E94 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E90
@   - Called from 0 known site(s)
@ ======================================================================
sub_02029E94:
    .arm
    push     {r4, lr}                 @ 02029E94 10402de9
    mov      r4, r0                   @ 02029E98 0040a0e1
    add      r1, r4, #4               @ 02029E9C 041084e2
    mov      r0, #0                   @ 02029EA0 0000a0e3
    mov      r2, #0x18                @ 02029EA4 1820a0e3
    bl       sub_02007E90             @ 02029EA8 f877ffeb
    mov      r0, #0x1000              @ 02029EAC 010aa0e3
    str      r0, [r4, #4]             @ 02029EB0 040084e5
    str      r0, [r4, #8]             @ 02029EB4 080084e5
    pop      {r4, pc}                 @ 02029EB8 1080bde8

@ ======================================================================
@ sub_02029EBC  [arm]  addr=0x02029EBC size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02029104, sub_02028C28, thunk_02029E84, sub_02029E20, sub_02029E64, sub_02029E44, sub_0202B860
@   - Called from 3 known site(s)
@ ======================================================================
sub_02029EBC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02029EBC f8402de9
    mov      r4, r0                   @ 02029EC0 0040a0e1
    ldr      r1, [r4, #4]             @ 02029EC4 041094e5
    ldrh     r1, [r1, #4]             @ 02029EC8 b410d1e1
    cmp      r1, #0                   @ 02029ECC 000051e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02029ED0 f880bd08
    bl       thunk_02029104           @ 02029ED4 8afcffeb
    mov      r0, r4                   @ 02029ED8 0400a0e1
    bl       thunk_02029104           @ 02029EDC 88fcffeb
    mov      r5, r0                   @ 02029EE0 0050a0e1
    ldr      r6, [r4, #0x34]          @ 02029EE4 346094e5
    ldrh     r1, [r5]                 @ 02029EE8 b010d5e1
    mov      r0, r6                   @ 02029EEC 0600a0e1
    bl       sub_02028C28             @ 02029EF0 4cfbffeb
    str      r0, [r4, #0x30]          @ 02029EF4 300084e5
    ldr      r1, [r4, #0x1c]          @ 02029EF8 1c1094e5
    add      r0, r4, #0x3c            @ 02029EFC 3c0084e2
    ldr      r2, [r1, #4]             @ 02029F00 042091e5
    mov      r1, #1                   @ 02029F04 0110a0e3
    and      r7, r2, #0xff            @ 02029F08 ff7002e2
    bl       thunk_02029E84           @ 02029F0C dcffffeb
    cmp      r7, #0                   @ 02029F10 000057e3
    beq      loc_02029F5C             @ 02029F14 1000000a
    cmp      r7, #2                   @ 02029F18 020057e3
    bne      loc_02029F34             @ 02029F1C 0400001a
    ldrsh    r1, [r5, #4]             @ 02029F20 f410d5e1
    ldrsh    r2, [r5, #6]             @ 02029F24 f620d5e1
    add      r0, r4, #0x3c            @ 02029F28 3c0084e2
    bl       sub_02029E20             @ 02029F2C bbffffeb
    b        loc_02029F5C             @ 02029F30 090000ea
loc_02029F34:
    add      r0, r4, #0x3c            @ 02029F34 3c0084e2
    ldmib    r5, {r1, r2}             @ 02029F38 060095e9
    bl       sub_02029E64             @ 02029F3C c8ffffeb
    ldrh     r1, [r5, #2]             @ 02029F40 b210d5e1
    add      r0, r4, #0x3c            @ 02029F44 3c0084e2
    bl       sub_02029E44             @ 02029F48 bdffffeb
    ldrsh    r1, [r5, #0xc]           @ 02029F4C fc10d5e1
    ldrsh    r2, [r5, #0xe]           @ 02029F50 fe20d5e1
    add      r0, r4, #0x3c            @ 02029F54 3c0084e2
    bl       sub_02029E20             @ 02029F58 b0ffffeb
loc_02029F5C:
    ldr      r2, [r6, #0xc]           @ 02029F5C 0c2096e5
    cmp      r2, #0                   @ 02029F60 000052e3
    movne    r0, #1                   @ 02029F64 0100a013
    moveq    r0, #0                   @ 02029F68 0000a003
    cmp      r0, #0                   @ 02029F6C 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02029F70 f880bd08
    ldr      r1, [r4, #0x38]          @ 02029F74 381094e5
    mvn      r0, #0                   @ 02029F78 0000e0e3
    cmp      r1, r0                   @ 02029F7C 000051e1
    movne    r0, #1                   @ 02029F80 0100a013
    moveq    r0, #0                   @ 02029F84 0000a003
    cmp      r0, #0                   @ 02029F88 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02029F8C f880bd08
    ldrh     r1, [r5]                 @ 02029F90 b010d5e1
    ldr      r2, [r2, #4]             @ 02029F94 042092e5
    ldr      r0, [r4, #0x38]          @ 02029F98 380094e5
    add      r3, r2, r1, lsl #3       @ 02029F9C 813182e0
    ldm      r3, {r1, r2}             @ 02029FA0 060093e8
    bl       sub_0202B860             @ 02029FA4 2d0600eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02029FA8 f880bde8

@ ======================================================================
@ sub_02029FAC  [arm]  addr=0x02029FAC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02029E84, sub_020292FC, sub_0202A06C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029FAC:
    .arm
    push     {r3, r4, r5, lr}         @ 02029FAC 38402de9
    mov      r5, r0                   @ 02029FB0 0050a0e1
    mov      r4, r1                   @ 02029FB4 0140a0e1
    str      r2, [r5, #0x34]          @ 02029FB8 342085e5
    mvn      r2, #0                   @ 02029FBC 0020e0e3
    add      r0, r5, #0x3c            @ 02029FC0 3c0085e2
    mov      r1, #1                   @ 02029FC4 0110a0e3
    str      r2, [r5, #0x38]          @ 02029FC8 382085e5
    bl       thunk_02029E84           @ 02029FCC acffffeb
    mov      r0, r5                   @ 02029FD0 0500a0e1
    bl       sub_020292FC             @ 02029FD4 c8fcffeb
    mov      r0, r5                   @ 02029FD8 0500a0e1
    mov      r1, r4                   @ 02029FDC 0410a0e1
    bl       sub_0202A06C             @ 02029FE0 210000eb
    pop      {r3, r4, r5, pc}         @ 02029FE4 3880bde8

@ ======================================================================
@ sub_02029FE8  [arm]  addr=0x02029FE8 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202B634, thunk_02029E84, sub_020292FC, sub_0202A06C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02029FE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02029FE8 f8402de9
    sub      sp, sp, #0x10            @ 02029FEC 10d04de2
    mov      r4, r2                   @ 02029FF0 0240a0e1
    ldr      r2, [r4, #0xc]           @ 02029FF4 0c2094e5
    mov      r5, r1                   @ 02029FF8 0150a0e1
    ldr      r1, [r2]                 @ 02029FFC 001092e5
    ldr      r2, [sp, #0x34]          @ 0202A000 34209de5
    str      r1, [sp]                 @ 0202A004 00108de5
    ldr      r1, [sp, #0x38]          @ 0202A008 38109de5
    str      r2, [sp, #4]             @ 0202A00C 04208de5
    mov      r6, r3                   @ 0202A010 0360a0e1
    mov      r7, r0                   @ 0202A014 0070a0e1
    ldr      ip, [sp, #0x3c]          @ 0202A018 3cc09de5
    str      r1, [sp, #8]             @ 0202A01C 08108de5
    ldr      r1, [sp, #0x28]          @ 0202A020 28109de5
    ldr      r2, [sp, #0x2c]          @ 0202A024 2c209de5
    ldr      r3, [sp, #0x30]          @ 0202A028 30309de5
    mov      r0, r6                   @ 0202A02C 0600a0e1
    str      ip, [sp, #0xc]           @ 0202A030 0cc08de5
    bl       sub_0202B634             @ 0202A034 7e0500eb
    str      r6, [r7, #0x38]          @ 0202A038 386087e5
    str      r4, [r7, #0x34]          @ 0202A03C 344087e5
    add      r0, r7, #0x3c            @ 0202A040 3c0087e2
    mov      r1, #1                   @ 0202A044 0110a0e3
    str      r6, [r7, #0x38]          @ 0202A048 386087e5
    bl       thunk_02029E84           @ 0202A04C 8cffffeb
    mov      r0, r7                   @ 0202A050 0700a0e1
    bl       sub_020292FC             @ 0202A054 a8fcffeb
    mov      r0, r7                   @ 0202A058 0700a0e1
    mov      r1, r5                   @ 0202A05C 0510a0e1
    bl       sub_0202A06C             @ 0202A060 010000eb
    add      sp, sp, #0x10            @ 0202A064 10d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0202A068 f880bde8

@ ======================================================================
@ sub_0202A06C  [arm]  addr=0x0202A06C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020293B4, sub_02029EBC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202A06C:
    .arm
    push     {r4, lr}                 @ 0202A06C 10402de9
    mov      r4, r0                   @ 0202A070 0040a0e1
    bl       thunk_020293B4           @ 0202A074 cefcffeb
    mov      r0, r4                   @ 0202A078 0400a0e1
    bl       sub_02029EBC             @ 0202A07C 8effffeb
    pop      {r4, pc}                 @ 0202A080 1080bde8

@ ======================================================================
@ sub_0202A084  [arm]  addr=0x0202A084 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029110, sub_02029EBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202A084:
    .arm
    push     {r4, lr}                 @ 0202A084 10402de9
    mov      r4, r0                   @ 0202A088 0040a0e1
    bl       sub_02029110             @ 0202A08C 1ffcffeb
    cmp      r0, #0                   @ 0202A090 000050e3
    popeq    {r4, pc}                 @ 0202A094 1080bd08
    mov      r0, r4                   @ 0202A098 0400a0e1
    bl       sub_02029EBC             @ 0202A09C 86ffffeb
    pop      {r4, pc}                 @ 0202A0A0 1080bde8

@ ======================================================================
@ sub_0202A0A4  [arm]  addr=0x0202A0A4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020292C4, sub_02029EBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202A0A4:
    .arm
    push     {r4, lr}                 @ 0202A0A4 10402de9
    mov      r4, r0                   @ 0202A0A8 0040a0e1
    bl       sub_020292C4             @ 0202A0AC 84fcffeb
    cmp      r0, #0                   @ 0202A0B0 000050e3
    popeq    {r4, pc}                 @ 0202A0B4 1080bd08
    mov      r0, r4                   @ 0202A0B8 0400a0e1
    bl       sub_02029EBC             @ 0202A0BC 7effffeb
    pop      {r4, pc}                 @ 0202A0C0 1080bde8

@ ======================================================================
@ sub_0202A0C4  [arm]  addr=0x0202A0C4 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202A0C4:
    .arm
    push     {r4, lr}                 @ 0202A0C4 10402de9
    ldr      r0, [pc, #0x7c]          @ 0202A0C8 7c009fe5
    ldr      ip, [r0, #0xc]           @ 0202A0CC 0cc090e5
    ldr      r1, [r0, #4]             @ 0202A0D0 041090e5
    mov      r0, #0x18                @ 0202A0D4 1800a0e3
    mul      r3, ip, r0               @ 0202A0D8 9c0003e0
    cmp      r1, #0                   @ 0202A0DC 000051e3
    beq      loc_0202A0FC             @ 0202A0E0 0500000a
    ldr      r1, [pc, #0x64]          @ 0202A0E4 64109fe5
    mov      r2, #0                   @ 0202A0E8 0020a0e3
    ldr      r0, [pc, #0x60]          @ 0202A0EC 60009fe5
    str      r2, [r1, r3]             @ 0202A0F0 032081e7
    str      r2, [r0, r3]             @ 0202A0F4 032080e7
    b        loc_0202A13C             @ 0202A0F8 0f0000ea
loc_0202A0FC:
    ldr      r1, [pc, #0x54]          @ 0202A0FC 54109fe5
    mov      r2, #0x1000              @ 0202A100 012aa0e3
    str      r2, [r1, r3]             @ 0202A104 032081e7
    add      r4, r1, r3               @ 0202A108 034081e0
    mov      r1, #0                   @ 0202A10C 0010a0e3
    str      r1, [r4, #4]             @ 0202A110 041084e5
    ldr      r0, [pc, #0x40]          @ 0202A114 40009fe5
    str      r1, [r4, #8]             @ 0202A118 081084e5
    str      r2, [r4, #0xc]           @ 0202A11C 0c2084e5
    str      r1, [r4, #0x10]          @ 0202A120 101084e5
    add      lr, r0, r3               @ 0202A124 03e080e0
    str      r1, [r4, #0x14]          @ 0202A128 141084e5
    ldm      r4!, {r0, r1, r2, r3}    @ 0202A12C 0f00b4e8
    stm      lr!, {r0, r1, r2, r3}    @ 0202A130 0f00aee8
    ldm      r4, {r0, r1}             @ 0202A134 030094e8
    stm      lr, {r0, r1}             @ 0202A138 03008ee8
loc_0202A13C:
    ldr      r0, [pc, #0x1c]          @ 0202A13C 1c009fe5
    mov      r1, #0                   @ 0202A140 0010a0e3
    str      r1, [r0, ip, lsl #2]     @ 0202A144 0c1180e7
    pop      {r4, pc}                 @ 0202A148 1080bde8
    .word    0x021631E4          @ 0202A14C
    .word    0x02163384          @ 0202A150
    .word    0x02163388          @ 0202A154
    .word    0x02163374          @ 0202A158
    .word    0x02163674          @ 0202A15C
    .word    0x021631F4          @ 0202A160

@ ======================================================================
@ sub_0202A164  [arm]  addr=0x0202A164 size=0x144  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02007EF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202A164:
    .arm
    push     {r3, r4, r5, lr}         @ 0202A164 38402de9
    ldr      r0, [pc, #0x118]         @ 0202A168 18019fe5
    ldr      r1, [pc, #0x118]         @ 0202A16C 18119fe5
    ldr      r0, [r0, #0xc]           @ 0202A170 0c0090e5
    mov      r2, #1                   @ 0202A174 0120a0e3
    lsl      r0, r0, #0x10            @ 0202A178 0008a0e1
    add      r3, r1, r0, lsr #13      @ 0202A17C a03681e0
    ldrh     r0, [r3, #4]             @ 0202A180 b400d3e1
    cmp      r0, #1                   @ 0202A184 010050e3
    cmpne    r0, #2                   @ 0202A188 02005013
    movne    r2, #0                   @ 0202A18C 0020a013
    cmp      r2, #0                   @ 0202A190 000052e3
    popeq    {r3, r4, r5, pc}         @ 0202A194 3880bd08
    ldr      r0, [pc, #0xe8]          @ 0202A198 e8009fe5
    ldrh     r4, [r3, #2]             @ 0202A19C b240d3e1
    ldrh     r5, [r0]                 @ 0202A1A0 b050d0e1
    mov      r2, #0x10                @ 0202A1A4 1020a0e3
    cmp      r5, #0x1f                @ 0202A1A8 1f0055e3
    addlo    r1, r5, #1               @ 0202A1AC 01108532
    strhlo   r1, [r0]                 @ 0202A1B0 b010c031
    ldr      r0, [pc, #0xd4]          @ 0202A1B4 d4009fe5
    strh     r5, [r3]                 @ 0202A1B8 b050c3e1
    add      r0, r0, r5, lsl #5       @ 0202A1BC 850280e0
    add      r1, r0, #0x10            @ 0202A1C0 101080e2
    mvn      r0, #0                   @ 0202A1C4 0000e0e3
    bl       sub_02007EF0             @ 0202A1C8 4877ffeb
    ldr      r0, [pc, #0xb4]          @ 0202A1CC b4009fe5
    ldr      r1, [r0, #4]             @ 0202A1D0 041090e5
    ldr      ip, [r0, #0xc]           @ 0202A1D4 0cc090e5
    cmp      r1, #0                   @ 0202A1D8 000051e3
    ldreq    r1, [pc, #0xb0]          @ 0202A1DC b0109f05
    mov      r0, #0x18                @ 0202A1E0 1800a0e3
    mlaeq    r1, ip, r0, r1           @ 0202A1E4 9c102100
    beq      loc_0202A210             @ 0202A1E8 0800000a
    mul      r3, ip, r0               @ 0202A1EC 9c0003e0
    ldr      r1, [pc, #0xa0]          @ 0202A1F0 a0109fe5
    ldr      r0, [pc, #0xa0]          @ 0202A1F4 a0009fe5 | ptr 0x0214C154
    ldr      r2, [r1, r3]             @ 0202A1F8 032091e7
    ldr      r1, [pc, #0x9c]          @ 0202A1FC 9c109fe5
    str      r2, [r0, #0x18]          @ 0202A200 182080e5
    ldr      r2, [r1, r3]             @ 0202A204 032091e7
    ldr      r1, [pc, #0x94]          @ 0202A208 94109fe5 | ptr 0x0214C15C
    str      r2, [r0, #0x1c]          @ 0202A20C 1c2080e5
loc_0202A210:
    lsl      r2, ip, #0x10            @ 0202A210 0c28a0e1
    ldr      r0, [pc, #0x70]          @ 0202A214 70009fe5
    lsr      r2, r2, #0xd             @ 0202A218 a226a0e1
    ldrh     ip, [r0, r2]             @ 0202A21C b2c090e1
    ldr      lr, [pc, #0x68]          @ 0202A220 68e09fe5
    ldr      r3, [r1]                 @ 0202A224 003091e5
    ldr      r2, [pc, #0x58]          @ 0202A228 58209fe5
    str      r3, [lr, ip, lsl #5]     @ 0202A22C 8c328ee7
    ldr      r3, [r1, #4]             @ 0202A230 043091e5
    add      ip, lr, ip, lsl #5       @ 0202A234 8cc28ee0
    str      r3, [ip, #4]             @ 0202A238 04308ce5
    ldr      r3, [r1, #8]             @ 0202A23C 083091e5
    ldr      r2, [r2, #0xc]           @ 0202A240 0c2092e5
    str      r3, [ip, #8]             @ 0202A244 08308ce5
    ldr      r3, [r1, #0xc]           @ 0202A248 0c3091e5
    lsl      r1, r2, #0x10            @ 0202A24C 0218a0e1
    str      r3, [ip, #0xc]           @ 0202A250 0c308ce5
    lsrs     lr, r1, #0x10            @ 0202A254 21e8b0e1
    popmi    {r3, r4, r5, pc}         @ 0202A258 3880bd48
    mov      r1, #3                   @ 0202A25C 0310a0e3
loc_0202A260:
    add      r3, r0, lr, lsl #3       @ 0202A260 8e3180e0
    ldrh     r2, [r3, #2]             @ 0202A264 b220d3e1
    lsl      ip, lr, #3               @ 0202A268 8ec1a0e1
    cmp      r4, r2                   @ 0202A26C 020054e1
    popne    {r3, r4, r5, pc}         @ 0202A270 3880bd18
    strh     r1, [r3, #4]             @ 0202A274 b410c3e1
    strh     r5, [r0, ip]             @ 0202A278 bc5080e1
    subs     lr, lr, #1               @ 0202A27C 01e05ee2
    bpl      loc_0202A260             @ 0202A280 f6ffff5a
    pop      {r3, r4, r5, pc}         @ 0202A284 3880bde8
    .word    0x021631E4          @ 0202A288
    .word    0x02163274          @ 0202A28C
    .word    0x02163974          @ 0202A290
    .word    0x02163674          @ 0202A294
    .word    0x02163384          @ 0202A298
    .word    0x0214C154          @ 0202A29C
    .word    0x02163388          @ 0202A2A0
    .word    0x0214C15C          @ 0202A2A4

@ ======================================================================
@ sub_0202A2A8  [arm]  addr=0x0202A2A8 size=0x114  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202A2A8:
    .arm
    push     {r4, r5, r6, lr}         @ 0202A2A8 70402de9
    ldr      r2, [pc, #0xf0]          @ 0202A2AC f0209fe5
    mov      r6, r0                   @ 0202A2B0 0060a0e1
    ldr      r0, [r2, #8]             @ 0202A2B4 080092e5
    mov      r5, r1                   @ 0202A2B8 0150a0e1
    ldr      r4, [r0, #0x74]          @ 0202A2BC 744090e5
    ldr      r0, [r4, #0x34]          @ 0202A2C0 340094e5
    cmp      r0, #0                   @ 0202A2C4 000050e3
    beq      loc_0202A338             @ 0202A2C8 1a00000a
    ldr      r0, [r2, #4]             @ 0202A2CC 040092e5
    cmp      r0, #0                   @ 0202A2D0 000050e3
    ldreq    r2, [r2, #0xc]           @ 0202A2D4 0c209205
    ldreq    r1, [pc, #0xc8]          @ 0202A2D8 c8109f05
    mov      r0, #0x18                @ 0202A2DC 1800a0e3
    mlaeq    r1, r2, r0, r1           @ 0202A2E0 92102100
    beq      loc_0202A310             @ 0202A2E4 0900000a
    ldr      r1, [r2, #0xc]           @ 0202A2E8 0c1092e5
    mul      r3, r1, r0               @ 0202A2EC 910003e0
    ldr      r1, [pc, #0xb4]          @ 0202A2F0 b4109fe5
    ldr      r0, [pc, #0xb4]          @ 0202A2F4 b4009fe5 | ptr 0x0214C154
    ldr      r2, [r1, r3]             @ 0202A2F8 032091e7
    ldr      r1, [pc, #0xb0]          @ 0202A2FC b0109fe5
    str      r2, [r0, #0x18]          @ 0202A300 182080e5
    ldr      r2, [r1, r3]             @ 0202A304 032091e7
    ldr      r1, [pc, #0xa8]          @ 0202A308 a8109fe5 | ptr 0x0214C15C
    str      r2, [r0, #0x1c]          @ 0202A30C 1c2080e5
loc_0202A310:
    ldr      r3, [r4, #0x34]          @ 0202A310 343094e5
    mov      r0, r5                   @ 0202A314 0500a0e1
    mov      r2, r4                   @ 0202A318 0420a0e1
    blx      r3                       @ 0202A31C 33ff2fe1
    cmp      r0, #0                   @ 0202A320 000050e3
    moveq    r0, #0                   @ 0202A324 0000a003
    streq    r0, [r6, #0x30]          @ 0202A328 30008605
    popeq    {r4, r5, r6, pc}         @ 0202A32C 7080bd08
    mov      r0, #1                   @ 0202A330 0100a0e3
    str      r0, [r6, #0x30]          @ 0202A334 300086e5
loc_0202A338:
    ldr      r0, [r4, #0x38]          @ 0202A338 380094e5
    cmp      r0, #0                   @ 0202A33C 000050e3
    popeq    {r4, r5, r6, pc}         @ 0202A340 7080bd08
    ldr      r0, [pc, #0x58]          @ 0202A344 58009fe5
    ldr      r1, [r0, #4]             @ 0202A348 041090e5
    cmp      r1, #0                   @ 0202A34C 000051e3
    ldr      r1, [r0, #0xc]           @ 0202A350 0c1090e5
    ldreq    r2, [pc, #0x4c]          @ 0202A354 4c209f05
    mov      r0, #0x18                @ 0202A358 1800a0e3
    mlaeq    r3, r1, r0, r2           @ 0202A35C 91202300
    beq      loc_0202A388             @ 0202A360 0800000a
    mul      r3, r1, r0               @ 0202A364 910003e0
    ldr      r1, [pc, #0x3c]          @ 0202A368 3c109fe5
    ldr      r0, [pc, #0x3c]          @ 0202A36C 3c009fe5 | ptr 0x0214C154
    ldr      r2, [r1, r3]             @ 0202A370 032091e7
    ldr      r1, [pc, #0x38]          @ 0202A374 38109fe5
    str      r2, [r0, #0x18]          @ 0202A378 182080e5
    ldr      r1, [r1, r3]             @ 0202A37C 031091e7
    ldr      r3, [pc, #0x30]          @ 0202A380 30309fe5 | ptr 0x0214C15C
    str      r1, [r0, #0x1c]          @ 0202A384 1c1080e5
loc_0202A388:
    ldr      r0, [pc, #0x14]          @ 0202A388 14009fe5
    ldr      r6, [r4, #0x38]          @ 0202A38C 386094e5
    ldr      r0, [r0, #8]             @ 0202A390 080090e5
    mov      r1, r4                   @ 0202A394 0410a0e1
    mov      r2, r5                   @ 0202A398 0520a0e1
    blx      r6                       @ 0202A39C 36ff2fe1
    pop      {r4, r5, r6, pc}         @ 0202A3A0 7080bde8
    .word    0x021631E4          @ 0202A3A4
    .word    0x02163374          @ 0202A3A8
    .word    0x02163384          @ 0202A3AC
    .word    0x0214C154          @ 0202A3B0
    .word    0x02163388          @ 0202A3B4
    .word    0x0214C15C          @ 0202A3B8

@ ======================================================================
@ sub_0202A3BC  [arm]  addr=0x0202A3BC size=0x84  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202A3BC:
    .arm
    push     {r4, lr}                 @ 0202A3BC 10402de9
    ldr      r3, [pc, #0x60]          @ 0202A3C0 60309fe5
    mov      r2, r1                   @ 0202A3C4 0120a0e1
    ldr      r0, [r3, #8]             @ 0202A3C8 080093e5
    ldr      r1, [r0, #0x74]          @ 0202A3CC 741090e5
    ldr      r4, [r1, #0x3c]          @ 0202A3D0 3c4091e5
    cmp      r4, #0                   @ 0202A3D4 000054e3
    popeq    {r4, pc}                 @ 0202A3D8 1080bd08
    ldr      r4, [r3, #4]             @ 0202A3DC 044093e5
    ldr      ip, [r3, #0xc]           @ 0202A3E0 0cc093e5
    cmp      r4, #0                   @ 0202A3E4 000054e3
    ldreq    lr, [pc, #0x3c]          @ 0202A3E8 3ce09f05
    mov      r3, #0x18                @ 0202A3EC 1830a0e3
    mlaeq    r3, ip, r3, lr           @ 0202A3F0 9ce32300
    beq      loc_0202A41C             @ 0202A3F4 0800000a
    mul      r4, ip, r3               @ 0202A3F8 9c0304e0
    ldr      r3, [pc, #0x2c]          @ 0202A3FC 2c309fe5
    ldr      ip, [pc, #0x2c]          @ 0202A400 2cc09fe5 | ptr 0x0214C154
    ldr      lr, [r3, r4]             @ 0202A404 04e093e7
    ldr      r3, [pc, #0x28]          @ 0202A408 28309fe5
    str      lr, [ip, #0x18]          @ 0202A40C 18e08ce5
    ldr      lr, [r3, r4]             @ 0202A410 04e093e7
    ldr      r3, [pc, #0x20]          @ 0202A414 20309fe5 | ptr 0x0214C15C
    str      lr, [ip, #0x1c]          @ 0202A418 1ce08ce5
loc_0202A41C:
    ldr      ip, [r1, #0x3c]          @ 0202A41C 3cc091e5
    blx      ip                       @ 0202A420 3cff2fe1
    pop      {r4, pc}                 @ 0202A424 1080bde8
    .word    0x021631E4          @ 0202A428
    .word    0x02163374          @ 0202A42C
    .word    0x02163384          @ 0202A430
    .word    0x0214C154          @ 0202A434
    .word    0x02163388          @ 0202A438
    .word    0x0214C15C          @ 0202A43C

@ ======================================================================
@ sub_0202A440  [arm]  addr=0x0202A440 size=0x1EC  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_0202B4E4, thunk_02029BC4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202A440:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0202A440 78402de9
    sub      sp, sp, #4               @ 0202A444 04d04de2
    ldr      r3, [pc, #0x1c4]         @ 0202A448 c4319fe5
    mov      r6, r0                   @ 0202A44C 0060a0e1
    ldr      r0, [r3, #8]             @ 0202A450 080093e5
    mov      r5, r1                   @ 0202A454 0150a0e1
    mov      r4, r2                   @ 0202A458 0240a0e1
    bl       thunk_0202B4E4           @ 0202A45C 200400eb
    cmp      r0, #0                   @ 0202A460 000050e3
    beq      loc_0202A490             @ 0202A464 0900000a
    ldrh     r1, [r6, #0x3c]          @ 0202A468 bc13d6e1
    and      r1, r1, #0xf000          @ 0202A46C 0f1a01e2
    lsl      r1, r1, #4               @ 0202A470 0112a0e1
    lsr      r1, r1, #0x10            @ 0202A474 2118a0e1
    bl       thunk_02029BC4           @ 0202A478 d1fdffeb
    ldr      r1, [r6, #0x3c]          @ 0202A47C 3c1096e5
    lsl      r0, r0, #0x1c            @ 0202A480 000ea0e1
    bic      r1, r1, #0xf000          @ 0202A484 0f1ac1e3
    orr      r0, r1, r0, lsr #16      @ 0202A488 200881e1
    str      r0, [r6, #0x3c]          @ 0202A48C 3c0086e5
loc_0202A490:
    ldr      r0, [pc, #0x17c]         @ 0202A490 7c019fe5
    ldr      r1, [r0, #8]             @ 0202A494 081090e5
    ldr      r0, [r1, #0x84]          @ 0202A498 840091e5
    cmp      r0, #0                   @ 0202A49C 000050e3
    beq      loc_0202A59C             @ 0202A4A0 3d00000a
    ldr      r0, [r1, #0x84]          @ 0202A4A4 840091e5
    tst      r0, #1                   @ 0202A4A8 010010e3
    beq      loc_0202A4C8             @ 0202A4AC 0500000a
    ldrh     r0, [r1, #0x88]          @ 0202A4B0 b808d1e1
    ldr      r1, [r6, #0x3c]          @ 0202A4B4 3c1096e5
    bic      r1, r1, #0xc00           @ 0202A4B8 031bc1e3
    lsl      r0, r0, #0x1e            @ 0202A4BC 000fa0e1
    orr      r0, r1, r0, lsr #20      @ 0202A4C0 200a81e1
    str      r0, [r6, #0x3c]          @ 0202A4C4 3c0086e5
loc_0202A4C8:
    ldr      r0, [pc, #0x144]         @ 0202A4C8 44019fe5
    ldr      r1, [r0, #8]             @ 0202A4CC 081090e5
    ldr      r0, [r1, #0x84]          @ 0202A4D0 840091e5
    tst      r0, #2                   @ 0202A4D4 020010e3
    beq      loc_0202A4F4             @ 0202A4D8 0500000a
    ldrh     r0, [r1, #0x8a]          @ 0202A4DC ba08d1e1
    ldr      r1, [r6, #0x3c]          @ 0202A4E0 3c1096e5
    bic      r1, r1, #0xf000          @ 0202A4E4 0f1ac1e3
    lsl      r0, r0, #0x1c            @ 0202A4E8 000ea0e1
    orr      r0, r1, r0, lsr #16      @ 0202A4EC 200881e1
    str      r0, [r6, #0x3c]          @ 0202A4F0 3c0086e5
loc_0202A4F4:
    ldr      r0, [pc, #0x118]         @ 0202A4F4 18019fe5
    ldr      r1, [r0, #8]             @ 0202A4F8 081090e5
    ldr      r0, [r1, #0x84]          @ 0202A4FC 840091e5
    tst      r0, #0x10                @ 0202A500 100010e3
    beq      loc_0202A528             @ 0202A504 0700000a
    ldr      r2, [r6, #0x3c]          @ 0202A508 3c2096e5
    ldrh     r0, [r1, #0x94]          @ 0202A50C b409d1e1
    lsl      r1, r2, #0x10            @ 0202A510 0218a0e1
    bic      r2, r2, #0xf000          @ 0202A514 0f2ac2e3
    add      r0, r0, r1, lsr #28      @ 0202A518 210e80e0
    lsl      r0, r0, #0x1c            @ 0202A51C 000ea0e1
    orr      r0, r2, r0, lsr #16      @ 0202A520 200882e1
    str      r0, [r6, #0x3c]          @ 0202A524 3c0086e5
loc_0202A528:
    ldr      r0, [pc, #0xe4]          @ 0202A528 e4009fe5
    ldr      r1, [r0, #8]             @ 0202A52C 081090e5
    ldr      r0, [r1, #0x84]          @ 0202A530 840091e5
    tst      r0, #4                   @ 0202A534 040010e3
    beq      loc_0202A558             @ 0202A538 0600000a
    ldr      r0, [r1, #0x90]          @ 0202A53C 900091e5
    cmp      r0, #0                   @ 0202A540 000050e3
    ldr      r0, [r6, #0x38]          @ 0202A544 380096e5
    orrne    r0, r0, #0x1000          @ 0202A548 010a8013
    strne    r0, [r6, #0x38]          @ 0202A54C 38008615
    biceq    r0, r0, #0x1000          @ 0202A550 010ac003
    streq    r0, [r6, #0x38]          @ 0202A554 38008605
loc_0202A558:
    ldr      r0, [pc, #0xb4]          @ 0202A558 b4009fe5
    ldr      r1, [r0, #8]             @ 0202A55C 081090e5
    ldr      r0, [r1, #0x84]          @ 0202A560 840091e5
    tst      r0, #8                   @ 0202A564 080010e3
    beq      loc_0202A59C             @ 0202A568 0b00000a
    ldr      r0, [r6, #0x38]          @ 0202A56C 380096e5
    ldrh     r2, [r6, #0x3c]          @ 0202A570 bc23d6e1
    ldr      r1, [r1, #0x8c]          @ 0202A574 8c1091e5
    bic      r0, r0, #0xc00           @ 0202A578 030bc0e3
    orr      r0, r0, r1, lsl #10      @ 0202A57C 010580e1
    str      r0, [r6, #0x38]          @ 0202A580 380086e5
    ldrh     r0, [r6, #0x3c]          @ 0202A584 bc03d6e1
    and      r1, r2, #0xf000          @ 0202A588 0f1a02e2
    asr      r1, r1, #0xc             @ 0202A58C 4116a0e1
    bic      r0, r0, #0xf000          @ 0202A590 0f0ac0e3
    orr      r0, r0, r1, lsl #12      @ 0202A594 010680e1
    strh     r0, [r6, #0x3c]          @ 0202A598 bc03c6e1
loc_0202A59C:
    ldr      r2, [pc, #0x70]          @ 0202A59C 70209fe5
    ldr      r0, [r2, #8]             @ 0202A5A0 080092e5
    ldr      r1, [r0, #0x74]          @ 0202A5A4 741090e5
    ldr      r3, [r1, #0x40]          @ 0202A5A8 403091e5
    cmp      r3, #0                   @ 0202A5AC 000053e3
    addeq    sp, sp, #4               @ 0202A5B0 04d08d02
    popeq    {r3, r4, r5, r6, pc}     @ 0202A5B4 7880bd08
    ldr      r3, [r2, #4]             @ 0202A5B8 043092e5
    cmp      r3, #0                   @ 0202A5BC 000053e3
    ldr      r3, [r2, #0xc]           @ 0202A5C0 0c3092e5
    ldreq    r6, [pc, #0x4c]          @ 0202A5C4 4c609f05
    mov      r2, #0x18                @ 0202A5C8 1820a0e3
    mlaeq    r6, r3, r2, r6           @ 0202A5CC 93622600
    beq      loc_0202A5F8             @ 0202A5D0 0800000a
    mul      ip, r3, r2               @ 0202A5D4 93020ce0
    ldr      r3, [pc, #0x3c]          @ 0202A5D8 3c309fe5
    ldr      r2, [pc, #0x3c]          @ 0202A5DC 3c209fe5 | ptr 0x0214C154
    ldr      r6, [r3, ip]             @ 0202A5E0 0c6093e7
    ldr      r3, [pc, #0x38]          @ 0202A5E4 38309fe5
    str      r6, [r2, #0x18]          @ 0202A5E8 186082e5
    ldr      r3, [r3, ip]             @ 0202A5EC 0c3093e7
    ldr      r6, [pc, #0x30]          @ 0202A5F0 30609fe5 | ptr 0x0214C15C
    str      r3, [r2, #0x1c]          @ 0202A5F4 1c3082e5
loc_0202A5F8:
    str      r6, [sp]                 @ 0202A5F8 00608de5
    ldr      r6, [r1, #0x40]          @ 0202A5FC 406091e5
    mov      r2, r5                   @ 0202A600 0520a0e1
    mov      r3, r4                   @ 0202A604 0430a0e1
    blx      r6                       @ 0202A608 36ff2fe1
    add      sp, sp, #4               @ 0202A60C 04d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0202A610 7880bde8
    .word    0x021631E4          @ 0202A614
    .word    0x02163374          @ 0202A618
    .word    0x02163384          @ 0202A61C
    .word    0x0214C154          @ 0202A620
    .word    0x02163388          @ 0202A624
    .word    0x0214C15C          @ 0202A628

@ ======================================================================
@ sub_0202A62C  [arm]  addr=0x0202A62C size=0x94  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202A62C:
    .arm
    push     {r3, r4, r5, lr}         @ 0202A62C 38402de9
    ldr      lr, [pc, #0x70]          @ 0202A630 70e09fe5
    mov      ip, r1                   @ 0202A634 01c0a0e1
    ldr      r0, [lr, #8]             @ 0202A638 08009ee5
    mov      r3, r2                   @ 0202A63C 0230a0e1
    ldr      r1, [r0, #0x74]          @ 0202A640 741090e5
    ldr      r2, [r1, #0x44]          @ 0202A644 442091e5
    cmp      r2, #0                   @ 0202A648 000052e3
    popeq    {r3, r4, r5, pc}         @ 0202A64C 3880bd08
    ldr      r2, [lr, #4]             @ 0202A650 04209ee5
    cmp      r2, #0                   @ 0202A654 000052e3
    ldreq    lr, [lr, #0xc]           @ 0202A658 0ce09e05
    ldreq    r4, [pc, #0x48]          @ 0202A65C 48409f05
    mov      r2, #0x18                @ 0202A660 1820a0e3
    mlaeq    r5, lr, r2, r4           @ 0202A664 9e422500
    beq      loc_0202A694             @ 0202A668 0900000a
    ldr      r4, [lr, #0xc]           @ 0202A66C 0c409ee5
    mul      r5, r4, r2               @ 0202A670 940205e0
    ldr      r4, [pc, #0x34]          @ 0202A674 34409fe5
    ldr      r2, [pc, #0x34]          @ 0202A678 34209fe5 | ptr 0x0214C154
    ldr      lr, [r4, r5]             @ 0202A67C 05e094e7
    ldr      r4, [pc, #0x30]          @ 0202A680 30409fe5
    str      lr, [r2, #0x18]          @ 0202A684 18e082e5
    ldr      r4, [r4, r5]             @ 0202A688 054094e7
    ldr      r5, [pc, #0x28]          @ 0202A68C 28509fe5 | ptr 0x0214C15C
    str      r4, [r2, #0x1c]          @ 0202A690 1c4082e5
loc_0202A694:
    str      r5, [sp]                 @ 0202A694 00508de5
    ldr      lr, [r1, #0x44]          @ 0202A698 44e091e5
    mov      r2, ip                   @ 0202A69C 0c20a0e1
    blx      lr                       @ 0202A6A0 3eff2fe1
    pop      {r3, r4, r5, pc}         @ 0202A6A4 3880bde8
    .word    0x021631E4          @ 0202A6A8
    .word    0x02163374          @ 0202A6AC
    .word    0x02163384          @ 0202A6B0
    .word    0x0214C154          @ 0202A6B4
    .word    0x02163388          @ 0202A6B8
    .word    0x0214C15C          @ 0202A6BC

@ ======================================================================
@ sub_0202A6C0  [arm]  addr=0x0202A6C0 size=0x440  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202A164, sub_0202C8C4, sub_0202CB38, sub_0202CA84, thunk_0202C8DC, sub_0202C85C, thunk_0202C8E4, thunk_0202C850 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202A6C0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202A6C0 f84f2de9
    ldr      r6, [pc, #0x404]         @ 0202A6C4 04649fe5
    mov      sl, r0                   @ 0202A6C8 00a0a0e1
    ldr      r0, [r6, #8]             @ 0202A6CC 080096e5
    ldr      r1, [r0, #0x7c]          @ 0202A6D0 7c1090e5
    str      r0, [sp]                 @ 0202A6D4 00008de5
    ldr      r8, [r0, #0x70]          @ 0202A6D8 708090e5
    tst      r1, #2                   @ 0202A6DC 020011e3
    beq      loc_0202A8B0             @ 0202A6E0 7200000a
    ldr      r0, [r8, #0x14]          @ 0202A6E4 140098e5
    cmp      r0, #0                   @ 0202A6E8 000050e3
    beq      loc_0202A820             @ 0202A6EC 4b00000a
    ldr      r0, [r6, #4]             @ 0202A6F0 040096e5
    mov      r1, #0                   @ 0202A6F4 0010a0e3
    cmp      r0, #0                   @ 0202A6F8 000050e3
    bne      loc_0202A718             @ 0202A6FC 0500001a
    ldr      r2, [pc, #0x3cc]         @ 0202A700 cc239fe5 | ptr 0x0214C154
    ldr      r0, [pc, #0x3cc]         @ 0202A704 cc039fe5
    ldrh     r2, [r2]                 @ 0202A708 b020d2e1
    cmp      r2, r0                   @ 0202A70C 000052e1
    movne    r0, #1                   @ 0202A710 0100a013
    bne      loc_0202A71C             @ 0202A714 0000001a
loc_0202A718:
    mov      r0, #0                   @ 0202A718 0000a0e3
loc_0202A71C:
    cmp      r0, #0                   @ 0202A71C 000050e3
    beq      loc_0202A7A4             @ 0202A720 1f00000a
    ldr      r0, [pc, #0x3b0]         @ 0202A724 b0039fe5
    ldr      r1, [r0, #0x404]         @ 0202A728 041490e5
    cmp      r1, #0                   @ 0202A72C 000051e3
    beq      loc_0202A780             @ 0202A730 1200000a
    ldrh     r1, [r0]                 @ 0202A734 b010d0e1
    ldr      r0, [pc, #0x3a0]         @ 0202A738 a0039fe5
    ldr      r1, [r0, r1, lsl #2]     @ 0202A73C 011190e7
    cmp      r1, #0                   @ 0202A740 000051e3
    bne      loc_0202A7A4             @ 0202A744 1600001a
    bl       sub_0202A164             @ 0202A748 85feffeb
    ldr      r0, [pc, #0x37c]         @ 0202A74C 7c039fe5
    ldr      r2, [pc, #0x38c]         @ 0202A750 8c239fe5
    ldr      r0, [r0, #0xc]           @ 0202A754 0c0090e5
    ldr      r1, [pc, #0x37c]         @ 0202A758 7c139fe5
    lsl      r0, r0, #0x10            @ 0202A75C 0008a0e1
    lsr      r0, r0, #0xd             @ 0202A760 a006a0e1
    ldrh     r3, [r2, r0]             @ 0202A764 b03092e1
    ldr      r4, [pc, #0x378]         @ 0202A768 78439fe5
    ldrh     r2, [r1]                 @ 0202A76C b020d1e1
    ldr      r0, [pc, #0x368]         @ 0202A770 68039fe5
    add      r1, r4, r3, lsl #5       @ 0202A774 831284e0
    str      r1, [r0, r2, lsl #2]     @ 0202A778 021180e7
    b        loc_0202A7A4             @ 0202A77C 080000ea
loc_0202A780:
    bl       sub_0202A164             @ 0202A780 77feffeb
    ldr      r0, [pc, #0x344]         @ 0202A784 44039fe5
    ldr      r1, [pc, #0x354]         @ 0202A788 54139fe5
    ldr      r0, [r0, #0xc]           @ 0202A78C 0c0090e5
    ldr      r2, [pc, #0x350]         @ 0202A790 50239fe5
    lsl      r0, r0, #0x10            @ 0202A794 0008a0e1
    lsr      r0, r0, #0xd             @ 0202A798 a006a0e1
    ldrh     r0, [r1, r0]             @ 0202A79C b00091e1
    add      r1, r2, r0, lsl #5       @ 0202A7A0 801282e0
loc_0202A7A4:
    ldr      r0, [pc, #0x324]         @ 0202A7A4 24039fe5
    ldr      r2, [r0, #4]             @ 0202A7A8 042090e5
    cmp      r2, #0                   @ 0202A7AC 000052e3
    ldr      r2, [r0, #0xc]           @ 0202A7B0 0c2090e5
    ldreq    r3, [pc, #0x330]         @ 0202A7B4 30339f05
    mov      r0, #0x18                @ 0202A7B8 1800a0e3
    mlaeq    r0, r2, r0, r3           @ 0202A7BC 92302000
    beq      loc_0202A7E8             @ 0202A7C0 0800000a
    mul      r4, r2, r0               @ 0202A7C4 920004e0
    ldr      r0, [pc, #0x320]         @ 0202A7C8 20039fe5
    ldr      r2, [pc, #0x300]         @ 0202A7CC 00239fe5 | ptr 0x0214C154
    ldr      r3, [r0, r4]             @ 0202A7D0 043090e7
    ldr      r0, [pc, #0x318]         @ 0202A7D4 18039fe5
    str      r3, [r2, #0x18]          @ 0202A7D8 183082e5
    ldr      r3, [r0, r4]             @ 0202A7DC 043090e7
    ldr      r0, [pc, #0x310]         @ 0202A7E0 10039fe5 | ptr 0x0214C15C
    str      r3, [r2, #0x1c]          @ 0202A7E4 1c3082e5
loc_0202A7E8:
    bl       sub_0202C8C4             @ 0202A7E8 350800eb
    ldr      r1, [pc, #0x2e0]         @ 0202A7EC e0129fe5 | ptr 0x0214C154
    mvn      r0, #0                   @ 0202A7F0 0000e0e3
    ldr      r1, [r1, #4]             @ 0202A7F4 041091e5
    cmp      r1, r0                   @ 0202A7F8 000051e1
    movne    r0, #1                   @ 0202A7FC 0100a013
    moveq    r0, #0                   @ 0202A800 0000a003
    cmp      r0, #0                   @ 0202A804 000050e3
    mov      r0, sl                   @ 0202A808 0a00a0e1
    beq      loc_0202A818             @ 0202A80C 0100000a
    bl       sub_0202CB38             @ 0202A810 c80800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202A814 f88fbde8
loc_0202A818:
    bl       sub_0202CA84             @ 0202A818 990800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202A81C f88fbde8
loc_0202A820:
    ldr      r2, [r6, #0xc]           @ 0202A820 0c2096e5
    ldr      r1, [pc, #0x2d0]         @ 0202A824 d0129fe5
    ldr      r0, [sp]                 @ 0202A828 00009de5
    ldr      r1, [r1, r2, lsl #2]     @ 0202A82C 021191e7
    bl       thunk_0202C8DC           @ 0202A830 290800eb
    mov      r0, r6                   @ 0202A834 0600a0e1
    ldr      r1, [r0, #4]             @ 0202A838 041090e5
    cmp      r1, #0                   @ 0202A83C 000051e3
    ldr      r1, [r0, #0xc]           @ 0202A840 0c1090e5
    ldreq    r2, [pc, #0x2a0]         @ 0202A844 a0229f05
    mov      r0, #0x18                @ 0202A848 1800a0e3
    mlaeq    r0, r1, r0, r2           @ 0202A84C 91202000
    beq      loc_0202A878             @ 0202A850 0800000a
    mul      r3, r1, r0               @ 0202A854 910003e0
    ldr      r0, [pc, #0x290]         @ 0202A858 90029fe5
    ldr      r1, [pc, #0x270]         @ 0202A85C 70129fe5 | ptr 0x0214C154
    ldr      r2, [r0, r3]             @ 0202A860 032090e7
    ldr      r0, [pc, #0x288]         @ 0202A864 88029fe5
    str      r2, [r1, #0x18]          @ 0202A868 182081e5
    ldr      r2, [r0, r3]             @ 0202A86C 032090e7
    ldr      r0, [pc, #0x280]         @ 0202A870 80029fe5 | ptr 0x0214C15C
    str      r2, [r1, #0x1c]          @ 0202A874 1c2081e5
loc_0202A878:
    bl       sub_0202C85C             @ 0202A878 f70700eb
    ldr      r1, [pc, #0x250]         @ 0202A87C 50129fe5 | ptr 0x0214C154
    mvn      r0, #0                   @ 0202A880 0000e0e3
    ldr      r1, [r1, #4]             @ 0202A884 041091e5
    cmp      r1, r0                   @ 0202A888 000051e1
    movne    r0, #1                   @ 0202A88C 0100a013
    moveq    r0, #0                   @ 0202A890 0000a003
    cmp      r0, #0                   @ 0202A894 000050e3
    mov      r0, sl                   @ 0202A898 0a00a0e1
    beq      loc_0202A8A8             @ 0202A89C 0100000a
    bl       sub_0202CB38             @ 0202A8A0 a40800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202A8A4 f88fbde8
loc_0202A8A8:
    bl       sub_0202CA84             @ 0202A8A8 750800eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202A8AC f88fbde8
loc_0202A8B0:
    cmp      r8, #0                   @ 0202A8B0 000058e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202A8B4 f88fbd08
    ldr      r7, [pc, #0x21c]         @ 0202A8B8 1c729fe5
    ldr      fp, [pc, #0x228]         @ 0202A8BC 28b29fe5
    ldr      r5, [pc, #0x20c]         @ 0202A8C0 0c529fe5 | ptr 0x0214C154
    mvn      r4, #0                   @ 0202A8C4 0040e0e3
loc_0202A8C8:
    ldr      r0, [r8, #0x10]          @ 0202A8C8 100098e5
    cmp      r0, #0                   @ 0202A8CC 000050e3
    beq      loc_0202AAC0             @ 0202A8D0 7a00000a
    ldr      r0, [r8, #0x14]          @ 0202A8D4 140098e5
    ldr      sb, [r6, #8]             @ 0202A8D8 089096e5
    cmp      r0, #0                   @ 0202A8DC 000050e3
    mov      r1, r8                   @ 0202A8E0 0810a0e1
    beq      loc_0202AA24             @ 0202A8E4 4e00000a
    str      r8, [sb, #0x74]          @ 0202A8E8 748089e5
    mov      r0, sb                   @ 0202A8EC 0900a0e1
    bl       thunk_0202C8E4           @ 0202A8F0 fb0700eb
    ldr      r1, [r8, #0x28]          @ 0202A8F4 281098e5
    ldr      r2, [r8, #0x2c]          @ 0202A8F8 2c2098e5
    mov      r0, sb                   @ 0202A8FC 0900a0e1
    bl       thunk_0202C850           @ 0202A900 d20700eb
    mov      r0, sb                   @ 0202A904 0900a0e1
    bl       gx3d_0202C914            @ 0202A908 010800eb
    ldr      r0, [r6, #4]             @ 0202A90C 040096e5
    mov      r1, #0                   @ 0202A910 0010a0e3
    cmp      r0, #0                   @ 0202A914 000050e3
    bne      loc_0202A930             @ 0202A918 0400001a
    ldrh     r2, [r5]                 @ 0202A91C b020d5e1
    ldr      r0, [pc, #0x1b0]         @ 0202A920 b0019fe5
    cmp      r2, r0                   @ 0202A924 000052e1
    movne    r0, #1                   @ 0202A928 0100a013
    bne      loc_0202A934             @ 0202A92C 0000001a
loc_0202A930:
    mov      r0, #0                   @ 0202A930 0000a0e3
loc_0202A934:
    cmp      r0, #0                   @ 0202A934 000050e3
    beq      loc_0202A9AC             @ 0202A938 1b00000a
    ldr      r0, [r7, #0x404]         @ 0202A93C 040497e5
    cmp      r0, #0                   @ 0202A940 000050e3
    beq      loc_0202A98C             @ 0202A944 1000000a
    ldrh     r0, [r7]                 @ 0202A948 b000d7e1
    add      r0, r7, r0, lsl #2       @ 0202A94C 000187e0
    ldr      r1, [r0, #4]             @ 0202A950 041090e5
    cmp      r1, #0                   @ 0202A954 000051e3
    bne      loc_0202A9AC             @ 0202A958 1300001a
    bl       sub_0202A164             @ 0202A95C 00feffeb
    ldr      r0, [r6, #0xc]           @ 0202A960 0c0096e5
    ldrh     r1, [r7]                 @ 0202A964 b010d7e1
    lsl      r0, r0, #0x10            @ 0202A968 0008a0e1
    lsr      r2, r0, #0xd             @ 0202A96C a026a0e1
    ldr      r0, [pc, #0x16c]         @ 0202A970 6c019fe5
    ldrh     r3, [r0, r2]             @ 0202A974 b23090e1
    ldr      r0, [pc, #0x168]         @ 0202A978 68019fe5
    add      r2, r7, r1, lsl #2       @ 0202A97C 012187e0
    add      r1, r0, r3, lsl #5       @ 0202A980 831280e0
    str      r1, [r2, #4]             @ 0202A984 041082e5
    b        loc_0202A9AC             @ 0202A988 070000ea
loc_0202A98C:
    bl       sub_0202A164             @ 0202A98C f4fdffeb
    ldr      r0, [r6, #0xc]           @ 0202A990 0c0096e5
    lsl      r0, r0, #0x10            @ 0202A994 0008a0e1
    lsr      r1, r0, #0xd             @ 0202A998 a016a0e1
    ldr      r0, [pc, #0x140]         @ 0202A99C 40019fe5
    ldrh     r1, [r0, r1]             @ 0202A9A0 b11090e1
    ldr      r0, [pc, #0x13c]         @ 0202A9A4 3c019fe5
    add      r1, r0, r1, lsl #5       @ 0202A9A8 811280e0
loc_0202A9AC:
    ldr      r0, [r6, #4]             @ 0202A9AC 040096e5
    cmp      r0, #0                   @ 0202A9B0 000050e3
    ldreq    r2, [r6, #0xc]           @ 0202A9B4 0c209605
    moveq    r0, #0x18                @ 0202A9B8 1800a003
    mlaeq    r0, r2, r0, fp           @ 0202A9BC 92b02000
    beq      loc_0202A9E4             @ 0202A9C0 0700000a
    ldr      r3, [r6, #0xc]           @ 0202A9C4 0c3096e5
    mov      r2, #0x18                @ 0202A9C8 1820a0e3
    mla      sb, r3, r2, fp           @ 0202A9CC 93b229e0
    ldr      r2, [sb, #0x10]          @ 0202A9D0 102099e5
    ldr      r0, [pc, #0x11c]         @ 0202A9D4 1c019fe5 | ptr 0x0214C15C
    str      r2, [r5, #0x18]          @ 0202A9D8 182085e5
    ldr      r2, [sb, #0x14]          @ 0202A9DC 142099e5
    str      r2, [r5, #0x1c]          @ 0202A9E0 1c2085e5
loc_0202A9E4:
    bl       sub_0202C8C4             @ 0202A9E4 b60700eb
    ldr      r1, [r5, #4]             @ 0202A9E8 041095e5
    cmp      r1, r4                   @ 0202A9EC 040051e1
    movne    r0, #1                   @ 0202A9F0 0100a013
    moveq    r0, #0                   @ 0202A9F4 0000a003
    cmp      r0, #0                   @ 0202A9F8 000050e3
    mov      r0, sl                   @ 0202A9FC 0a00a0e1
    beq      loc_0202AA0C             @ 0202AA00 0100000a
    bl       sub_0202CB38             @ 0202AA04 4b0800eb
    b        loc_0202AA10             @ 0202AA08 000000ea
loc_0202AA0C:
    bl       sub_0202CA84             @ 0202AA0C 1c0800eb
loc_0202AA10:
    ldr      r1, [r6, #8]             @ 0202AA10 081096e5
    mov      r0, #0                   @ 0202AA14 0000a0e3
    str      r0, [r1, #0x74]          @ 0202AA18 740081e5
    bl       gx3d_0202CA20            @ 0202AA1C ff0700eb
    b        loc_0202AAC0             @ 0202AA20 260000ea
loc_0202AA24:
    mov      r0, sb                   @ 0202AA24 0900a0e1
    str      r8, [sb, #0x74]          @ 0202AA28 748089e5
    bl       thunk_0202C8E4           @ 0202AA2C ac0700eb
    mov      r0, sb                   @ 0202AA30 0900a0e1
    bl       gx3d_0202C914            @ 0202AA34 b60700eb
    ldr      r2, [r6, #0xc]           @ 0202AA38 0c2096e5
    ldr      r1, [pc, #0xb8]          @ 0202AA3C b8109fe5
    ldr      r0, [sp]                 @ 0202AA40 00009de5
    ldr      r1, [r1, r2, lsl #2]     @ 0202AA44 021191e7
    bl       thunk_0202C8DC           @ 0202AA48 a30700eb
    ldr      r0, [r6, #4]             @ 0202AA4C 040096e5
    cmp      r0, #0                   @ 0202AA50 000050e3
    ldreq    r1, [r6, #0xc]           @ 0202AA54 0c109605
    moveq    r0, #0x18                @ 0202AA58 1800a003
    mlaeq    r0, r1, r0, fp           @ 0202AA5C 91b02000
    beq      loc_0202AA84             @ 0202AA60 0700000a
    ldr      r2, [r6, #0xc]           @ 0202AA64 0c2096e5
    mov      r1, #0x18                @ 0202AA68 1810a0e3
    mla      r3, r2, r1, fp           @ 0202AA6C 92b123e0
    ldr      r1, [r3, #0x10]          @ 0202AA70 101093e5
    ldr      r0, [pc, #0x7c]          @ 0202AA74 7c009fe5 | ptr 0x0214C15C
    str      r1, [r5, #0x18]          @ 0202AA78 181085e5
    ldr      r1, [r3, #0x14]          @ 0202AA7C 141093e5
    str      r1, [r5, #0x1c]          @ 0202AA80 1c1085e5
loc_0202AA84:
    bl       sub_0202C85C             @ 0202AA84 740700eb
    ldr      r1, [r5, #4]             @ 0202AA88 041095e5
    cmp      r1, r4                   @ 0202AA8C 040051e1
    movne    r0, #1                   @ 0202AA90 0100a013
    moveq    r0, #0                   @ 0202AA94 0000a003
    cmp      r0, #0                   @ 0202AA98 000050e3
    mov      r0, sl                   @ 0202AA9C 0a00a0e1
    beq      loc_0202AAAC             @ 0202AAA0 0100000a
    bl       sub_0202CB38             @ 0202AAA4 230800eb
    b        loc_0202AAB0             @ 0202AAA8 000000ea
loc_0202AAAC:
    bl       sub_0202CA84             @ 0202AAAC f40700eb
loc_0202AAB0:
    ldr      r1, [r6, #8]             @ 0202AAB0 081096e5
    mov      r0, #0                   @ 0202AAB4 0000a0e3
    str      r0, [r1, #0x74]          @ 0202AAB8 740081e5
    bl       gx3d_0202CA20            @ 0202AABC d70700eb
loc_0202AAC0:
    ldr      r8, [r8, #0x30]          @ 0202AAC0 308098e5
    cmp      r8, #0                   @ 0202AAC4 000058e3
    bne      loc_0202A8C8             @ 0202AAC8 7effff1a
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202AACC f88fbde8
    .word    0x021631E4          @ 0202AAD0
    .word    0x0214C154          @ 0202AAD4
    .word    0x0000FFFE          @ 0202AAD8
    .word    0x02163D74          @ 0202AADC
    .word    0x02163D78          @ 0202AAE0
    .word    0x02163274          @ 0202AAE4
    .word    0x02163974          @ 0202AAE8
    .word    0x02163374          @ 0202AAEC
    .word    0x02163384          @ 0202AAF0
    .word    0x02163388          @ 0202AAF4
    .word    0x0214C15C          @ 0202AAF8
    .word    0x021631F4          @ 0202AAFC

@ ======================================================================
@ sub_0202AB00  [arm]  addr=0x0202AB00 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202A6C0, sub_0202AF00, sub_0202C8EC, sub_0202C900, sub_0202B174, sub_0202B3C4, math_0202B270, sub_0202B124
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202AB00:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202AB00 f8402de9
    mov      r5, r0                   @ 0202AB04 0050a0e1
    ldrh     r0, [r5, #0x4e]          @ 0202AB08 be04d5e1
    ldr      r4, [r5, #0x30]          @ 0202AB0C 304095e5
    cmp      r0, #0                   @ 0202AB10 000050e3
    bne      loc_0202AB60             @ 0202AB14 1100001a
    ldr      r2, [r5, #0x38]          @ 0202AB18 382095e5
    mvn      r0, #0                   @ 0202AB1C 0000e0e3
    cmp      r2, r0                   @ 0202AB20 000052e1
    movne    r0, #1                   @ 0202AB24 0100a013
    moveq    r0, #0                   @ 0202AB28 0000a003
    cmp      r0, #0                   @ 0202AB2C 000050e3
    beq      loc_0202AB54             @ 0202AB30 0700000a
    ldr      r1, [pc, #0x114]         @ 0202AB34 14119fe5 | ptr 0x0214C154
    mov      r0, r4                   @ 0202AB38 0400a0e1
    str      r2, [r1, #4]             @ 0202AB3C 042081e5
    bl       sub_0202A6C0             @ 0202AB40 defeffeb
    ldr      r0, [pc, #0x104]         @ 0202AB44 04019fe5 | ptr 0x0214C154
    mvn      r1, #0                   @ 0202AB48 0010e0e3
    str      r1, [r0, #4]             @ 0202AB4C 041080e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0202AB50 f880bde8
loc_0202AB54:
    mov      r0, r4                   @ 0202AB54 0400a0e1
    bl       sub_0202A6C0             @ 0202AB58 d8feffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 0202AB5C f880bde8
loc_0202AB60:
    bl       sub_0202AF00             @ 0202AB60 e60000eb
    ldrh     r0, [r5, #0x4e]          @ 0202AB64 be04d5e1
    tst      r0, #8                   @ 0202AB68 080010e3
    beq      loc_0202ABB0             @ 0202AB6C 0f00000a
    ldr      r0, [pc, #0xdc]          @ 0202AB70 dc009fe5
    ldrsh    r7, [r5, #0x4a]          @ 0202AB74 fa74d5e1
    ldr      r0, [r0, #8]             @ 0202AB78 080090e5
    ldrsh    r6, [r5, #0x48]          @ 0202AB7C f864d5e1
    bl       sub_0202C8EC             @ 0202AB80 590700eb
    cmp      r0, #0                   @ 0202AB84 000050e3
    ldr      r0, [pc, #0xc4]          @ 0202AB88 c4009fe5
    rsbne    r6, r6, #0               @ 0202AB8C 00606612
    ldr      r0, [r0, #8]             @ 0202AB90 080090e5
    bl       sub_0202C900             @ 0202AB94 590700eb
    cmp      r0, #0                   @ 0202AB98 000050e3
    rsbne    r7, r7, #0               @ 0202AB9C 00706712
    lsl      r0, r6, #0xc             @ 0202ABA0 0606a0e1
    lsl      r1, r7, #0xc             @ 0202ABA4 0716a0e1
    mov      r2, #0                   @ 0202ABA8 0020a0e3
    bl       sub_0202B174             @ 0202ABAC 700100eb
loc_0202ABB0:
    ldrh     r0, [r5, #0x4e]          @ 0202ABB0 be04d5e1
    tst      r0, #4                   @ 0202ABB4 040010e3
    beq      loc_0202ABE4             @ 0202ABB8 0900000a
    ldrh     r0, [r5, #0x4c]          @ 0202ABBC bc04d5e1
    ldr      r2, [pc, #0x90]          @ 0202ABC0 90209fe5 | ptr 0x021175CC
    asr      r0, r0, #4               @ 0202ABC4 4002a0e1
    lsl      r1, r0, #1               @ 0202ABC8 8010a0e1
    add      r0, r1, #1               @ 0202ABCC 010081e2
    lsl      r3, r1, #1               @ 0202ABD0 8130a0e1
    lsl      r1, r0, #1               @ 0202ABD4 8010a0e1
    ldrsh    r0, [r2, r3]             @ 0202ABD8 f30092e1
    ldrsh    r1, [r2, r1]             @ 0202ABDC f11092e1
    bl       sub_0202B3C4             @ 0202ABE0 f70100eb
loc_0202ABE4:
    ldrh     r0, [r5, #0x4e]          @ 0202ABE4 be04d5e1
    tst      r0, #2                   @ 0202ABE8 020010e3
    beq      loc_0202AC00             @ 0202ABEC 0300000a
    ldr      r0, [r5, #0x40]          @ 0202ABF0 400095e5
    ldr      r1, [r5, #0x44]          @ 0202ABF4 441095e5
    mov      r2, #0x1000              @ 0202ABF8 012aa0e3
    bl       math_0202B270            @ 0202ABFC 9b0100eb
loc_0202AC00:
    ldr      r2, [r5, #0x38]          @ 0202AC00 382095e5
    mvn      r0, #0                   @ 0202AC04 0000e0e3
    cmp      r2, r0                   @ 0202AC08 000052e1
    movne    r0, #1                   @ 0202AC0C 0100a013
    moveq    r0, #0                   @ 0202AC10 0000a003
    cmp      r0, #0                   @ 0202AC14 000050e3
    beq      loc_0202AC3C             @ 0202AC18 0700000a
    ldr      r1, [pc, #0x2c]          @ 0202AC1C 2c109fe5 | ptr 0x0214C154
    mov      r0, r4                   @ 0202AC20 0400a0e1
    str      r2, [r1, #4]             @ 0202AC24 042081e5
    bl       sub_0202A6C0             @ 0202AC28 a4feffeb
    ldr      r0, [pc, #0x1c]          @ 0202AC2C 1c009fe5 | ptr 0x0214C154
    mvn      r1, #0                   @ 0202AC30 0010e0e3
    str      r1, [r0, #4]             @ 0202AC34 041080e5
    b        loc_0202AC44             @ 0202AC38 010000ea
loc_0202AC3C:
    mov      r0, r4                   @ 0202AC3C 0400a0e1
    bl       sub_0202A6C0             @ 0202AC40 9efeffeb
loc_0202AC44:
    mov      r0, #1                   @ 0202AC44 0100a0e3
    bl       sub_0202B124             @ 0202AC48 350100eb
    pop      {r3, r4, r5, r6, r7, pc} @ 0202AC4C f880bde8
    .word    0x0214C154          @ 0202AC50
    .word    0x021631E4          @ 0202AC54
    .word    0x021175CC          @ 0202AC58

@ ======================================================================
@ sub_0202AC5C  [arm]  addr=0x0202AC5C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202C804
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202AC5C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202AC5C f8402de9
    mov      r4, r0                   @ 0202AC60 0040a0e1
    bl       sub_0202C804             @ 0202AC64 e60600eb
    mov      r6, #0                   @ 0202AC68 0060a0e3
    str      r6, [r4, #0x70]          @ 0202AC6C 706084e5
    str      r6, [r4, #0x74]          @ 0202AC70 746084e5
    str      r6, [r4, #0x78]          @ 0202AC74 786084e5
    str      r6, [r4, #0x7c]          @ 0202AC78 7c6084e5
    str      r6, [r4, #0x80]          @ 0202AC7C 806084e5
    str      r6, [r4, #0x84]          @ 0202AC80 846084e5
    strh     r6, [r4, #0x88]          @ 0202AC84 b868c4e1
    strh     r6, [r4, #0x8a]          @ 0202AC88 ba68c4e1
    str      r6, [r4, #0x8c]          @ 0202AC8C 8c6084e5
    str      r6, [r4, #0x90]          @ 0202AC90 906084e5
    strh     r6, [r4, #0x94]          @ 0202AC94 b469c4e1
    ldr      r1, [pc, #0x64]          @ 0202AC98 64109fe5
    ldr      r2, [pc, #0x64]          @ 0202AC9C 64209fe5
    ldr      r0, [pc, #0x64]          @ 0202ACA0 64009fe5 | ptr 0x0214C154
    ldr      r7, [pc, #0x64]          @ 0202ACA4 64709fe5
    str      r6, [r1, #0xc]           @ 0202ACA8 0c6081e5
    strh     r2, [r0]                 @ 0202ACAC b020c0e1
    mvn      r5, #0                   @ 0202ACB0 0050e0e3
    mov      r4, #0x10                @ 0202ACB4 1040a0e3

@ ======================================================================
@ sub_0202ACB8  [arm]  addr=0x0202ACB8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EF0, sub_0202ACB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202ACB8:
    .arm
    mov      r0, r5                   @ 0202ACB8 0500a0e1
    mov      r2, r4                   @ 0202ACBC 0420a0e1
    add      r1, r7, #0x10            @ 0202ACC0 101087e2
    bl       sub_02007EF0             @ 0202ACC4 8974ffeb
    add      r6, r6, #1               @ 0202ACC8 016086e2
    cmp      r6, #0x20                @ 0202ACCC 200056e3
    add      r7, r7, #0x20            @ 0202ACD0 207087e2
    blt      sub_0202ACB8             @ 0202ACD4 f7ffffba
    ldr      r3, [pc, #0x24]          @ 0202ACD8 24309fe5
    mov      r0, #0                   @ 0202ACDC 0000a0e3
    strh     r0, [r3]                 @ 0202ACE0 b000c3e1
    ldr      r1, [pc, #0x28]          @ 0202ACE4 28109fe5
    mov      r2, #0x100               @ 0202ACE8 012ca0e3
    strh     r0, [r3, #2]             @ 0202ACEC b200c3e1
    bl       sub_02007EF0             @ 0202ACF0 7e74ffeb
    ldr      r0, [pc, #8]             @ 0202ACF4 08009fe5
    mov      r1, #0                   @ 0202ACF8 0010a0e3
    str      r1, [r0, #4]             @ 0202ACFC 041080e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0202AD00 f880bde8
    .word    0x021631E4          @ 0202AD04
    .word    0x0000FFFE          @ 0202AD08
    .word    0x0214C154          @ 0202AD0C
    .word    0x02163974          @ 0202AD10
    .word    0x02163274          @ 0202AD14

@ ======================================================================
@ sub_0202AD18  [arm]  addr=0x0202AD18 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202AD18:
    .arm
    ldr      r2, [r0, #0x70]          @ 0202AD18 702090e5
    str      r2, [r1, #0x30]          @ 0202AD1C 302081e5
    str      r1, [r0, #0x70]          @ 0202AD20 701080e5
    bx       lr                       @ 0202AD24 1eff2fe1

@ ======================================================================
@ sub_0202AD28  [arm]  addr=0x0202AD28 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E90
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202AD28:
    .arm
    push     {r4, lr}                 @ 0202AD28 10402de9
    mov      r4, r0                   @ 0202AD2C 0040a0e1
    mov      r1, r4                   @ 0202AD30 0410a0e1
    mov      r0, #0                   @ 0202AD34 0000a0e3
    mov      r2, #0x48                @ 0202AD38 4820a0e3
    bl       sub_02007E90             @ 0202AD3C 5374ffeb
    mov      r0, #1                   @ 0202AD40 0100a0e3
    str      r0, [r4, #0x10]          @ 0202AD44 100084e5
    mov      r0, #3                   @ 0202AD48 0300a0e3
    ldr      r1, [pc, #0x20]          @ 0202AD4C 20109fe5 | func pointer
    str      r0, [r4, #0x14]          @ 0202AD50 140084e5
    ldr      r0, [pc, #0x1c]          @ 0202AD54 1c009fe5 | func pointer
    str      r1, [r4, #0x18]          @ 0202AD58 181084e5
    ldr      r1, [pc, #0x18]          @ 0202AD5C 18109fe5 | func pointer
    str      r0, [r4, #0x1c]          @ 0202AD60 1c0084e5
    ldr      r0, [pc, #0x14]          @ 0202AD64 14009fe5 | func pointer
    str      r1, [r4, #0x20]          @ 0202AD68 201084e5
    str      r0, [r4, #0x24]          @ 0202AD6C 240084e5
    pop      {r4, pc}                 @ 0202AD70 1080bde8
    .word    0x0202A2A8          @ 0202AD74 | func pointer -> sub_0202A2A8
    .word    0x0202A3BC          @ 0202AD78 | func pointer -> sub_0202A3BC
    .word    0x0202A440          @ 0202AD7C | func pointer -> sub_0202A440
    .word    0x0202A62C          @ 0202AD80 | func pointer -> sub_0202A62C

@ ======================================================================
@ gx3d_0202AD84  [arm]  addr=0x0202AD84 size=0x38  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: gx3d_0202ADE0
@   - Called from 0 known site(s)
@ ======================================================================
gx3d_0202AD84:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202AD84 f0412de9
    ldr      r5, [pc, #0x84]          @ 0202AD88 84509fe5
    mov      r4, #0                   @ 0202AD8C 0040a0e3
    str      r0, [r5, #8]             @ 0202AD90 080085e5
    ldr      r1, [pc, #0x7c]          @ 0202AD94 7c109fe5
    ldr      r0, [pc, #0x7c]          @ 0202AD98 7c009fe5 | ptr 0x0214C154
    str      r4, [r5, #0xc]           @ 0202AD9C 0c4085e5
    strh     r1, [r0]                 @ 0202ADA0 b010c0e1
    ldrh     r0, [r5]                 @ 0202ADA4 b000d5e1
    cmp      r0, #0                   @ 0202ADA8 000050e3
    ble      gx3d_0202ADE0            @ 0202ADAC 0b0000da
    ldr      r8, [pc, #0x68]          @ 0202ADB0 68809fe5
    mvn      r7, #0                   @ 0202ADB4 0070e0e3
    mov      r6, #0x10                @ 0202ADB8 1060a0e3

@ ======================================================================
@ gx3d_0202ADBC  [arm]  addr=0x0202ADBC size=0x24  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02007EF0, gx3d_0202ADBC
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202ADBC:
    .arm
    mov      r0, r7                   @ 0202ADBC 0700a0e1
    mov      r2, r6                   @ 0202ADC0 0620a0e1
    add      r1, r8, #0x10            @ 0202ADC4 101088e2
    bl       sub_02007EF0             @ 0202ADC8 4874ffeb
    ldrh     r0, [r5]                 @ 0202ADCC b000d5e1
    add      r4, r4, #1               @ 0202ADD0 014084e2
    add      r8, r8, #0x20            @ 0202ADD4 208088e2
    cmp      r4, r0                   @ 0202ADD8 000054e1
    blt      gx3d_0202ADBC            @ 0202ADDC f6ffffba

@ ======================================================================
@ gx3d_0202ADE0  [arm]  addr=0x0202ADE0 size=0x4C  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: sub_02007EF0, sub_0202A0C4
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202ADE0:
    .arm
    ldr      r3, [pc, #0x2c]          @ 0202ADE0 2c309fe5
    mov      r0, #0                   @ 0202ADE4 0000a0e3
    strh     r0, [r3]                 @ 0202ADE8 b000c3e1
    ldr      r1, [pc, #0x30]          @ 0202ADEC 30109fe5
    mov      r2, #0x100               @ 0202ADF0 012ca0e3
    strh     r0, [r3, #2]             @ 0202ADF4 b200c3e1
    bl       sub_02007EF0             @ 0202ADF8 3c74ffeb
    ldr      r0, [pc, #0x24]          @ 0202ADFC 24009fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r1, #0                   @ 0202AE00 0010a0e3
    str      r1, [r0]                 @ 0202AE04 001080e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r1, [r0, #0x10]          @ 0202AE08 101080e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    bl       sub_0202A0C4             @ 0202AE0C acfcffeb
    pop      {r4, r5, r6, r7, r8, pc} @ 0202AE10 f081bde8
    .word    0x021631E4          @ 0202AE14
    .word    0x0000FFFE          @ 0202AE18
    .word    0x0214C154          @ 0202AE1C
    .word    0x02163974          @ 0202AE20
    .word    0x02163274          @ 0202AE24
    .word    0x04000444          @ 0202AE28 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ gx3d_0202AE2C  [arm]  addr=0x0202AE2C size=0x6C  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: gx3d_0202CA20
@   - Called from 2 known site(s)
@ ======================================================================
gx3d_0202AE2C:
    .arm
    push     {r3, lr}                 @ 0202AE2C 08402de9
    ldr      r1, [pc, #0x58]          @ 0202AE30 58109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r2, #1                   @ 0202AE34 0120a0e3
    ldr      r0, [pc, #0x54]          @ 0202AE38 54009fe5
    str      r2, [r1]                 @ 0202AE3C 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r3, [r0, #8]             @ 0202AE40 083090e5
    ldr      r2, [r3, #0x7c]          @ 0202AE44 7c2093e5
    cmp      r2, #0                   @ 0202AE48 000052e3
    beq      loc_0202AE80             @ 0202AE4C 0b00000a
    tst      r2, #1                   @ 0202AE50 010012e3
    movne    r1, #0                   @ 0202AE54 0010a013
    strne    r1, [r0, #4]             @ 0202AE58 04108015
    tst      r2, #2                   @ 0202AE5C 020012e3
    beq      loc_0202AE70             @ 0202AE60 0200000a
    mov      r0, #0                   @ 0202AE64 0000a0e3
    str      r0, [r3, #0x74]          @ 0202AE68 740083e5
    bl       gx3d_0202CA20            @ 0202AE6C eb0600eb
loc_0202AE70:
    ldr      r0, [pc, #0x1c]          @ 0202AE70 1c009fe5
    mov      r1, #0                   @ 0202AE74 0010a0e3
    ldr      r0, [r0, #8]             @ 0202AE78 080090e5
    str      r1, [r0, #0x7c]          @ 0202AE7C 7c1080e5
loc_0202AE80:
    ldr      r0, [pc, #0xc]           @ 0202AE80 0c009fe5
    mov      r1, #0                   @ 0202AE84 0010a0e3
    str      r1, [r0, #8]             @ 0202AE88 081080e5
    pop      {r3, pc}                 @ 0202AE8C 0880bde8
    .word    0x04000448          @ 0202AE90 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x021631E4          @ 0202AE94

@ ======================================================================
@ sub_0202AE98  [arm]  addr=0x0202AE98 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0202BBC4, thunk_0202BB90, thunk_0202BBB4, sub_0202AB00, sub_0202BBA0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202AE98:
    .arm
    push     {r3, r4, r5, lr}         @ 0202AE98 38402de9
    ldr      r1, [pc, #0x58]          @ 0202AE9C 58109fe5
    mov      r5, r0                   @ 0202AEA0 0050a0e1
    ldr      r1, [r1, #8]             @ 0202AEA4 081091e5
    ldr      r1, [r1, #0x80]          @ 0202AEA8 801091e5
    cmp      r1, #0                   @ 0202AEAC 000051e3
    beq      loc_0202AEF4             @ 0202AEB0 0f00000a
    bl       thunk_0202BBC4           @ 0202AEB4 420300eb
    mov      r4, r0                   @ 0202AEB8 0040a0e1
    mov      r0, #1                   @ 0202AEBC 0100a0e3
    bl       thunk_0202BB90           @ 0202AEC0 320300eb
    ldr      r0, [pc, #0x30]          @ 0202AEC4 30009fe5
    ldr      r0, [r0, #8]             @ 0202AEC8 080090e5
    ldr      r0, [r0, #0x80]          @ 0202AECC 800090e5
    bl       thunk_0202BBB4           @ 0202AED0 370300eb
    mov      r0, r5                   @ 0202AED4 0500a0e1
    bl       sub_0202AB00             @ 0202AED8 08ffffeb
    mov      r0, #0                   @ 0202AEDC 0000a0e3
    bl       thunk_0202BB90           @ 0202AEE0 2a0300eb
    mov      r0, r4                   @ 0202AEE4 0400a0e1
    bl       thunk_0202BBB4           @ 0202AEE8 310300eb
    bl       sub_0202BBA0             @ 0202AEEC 2b0300eb
    pop      {r3, r4, r5, pc}         @ 0202AEF0 3880bde8
loc_0202AEF4:
    bl       sub_0202AB00             @ 0202AEF4 01ffffeb
    pop      {r3, r4, r5, pc}         @ 0202AEF8 3880bde8
    .word    0x021631E4          @ 0202AEFC

@ ======================================================================
@ sub_0202AF00  [arm]  addr=0x0202AF00 size=0x224  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202AF00:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0202AF00 f0472de9
    ldr      r0, [pc, #0x1f8]         @ 0202AF04 f8019fe5
    ldr      r1, [r0, #8]             @ 0202AF08 081090e5
    ldr      r1, [r1, #0x7c]          @ 0202AF0C 7c1091e5
    tst      r1, #1                   @ 0202AF10 010011e3
    bne      loc_0202B040             @ 0202AF14 4900001a
    ldr      r1, [r0, #0xc]           @ 0202AF18 0c1090e5
    lsl      r0, r1, #0x10            @ 0202AF1C 0108a0e1
    add      r6, r1, #1               @ 0202AF20 016081e2
    cmp      r6, #0x20                @ 0202AF24 200056e3
    lsr      r5, r0, #0x10            @ 0202AF28 2058a0e1
    movlt    r0, #1                   @ 0202AF2C 0100a0b3
    movge    r0, #0                   @ 0202AF30 0000a0a3
    cmp      r0, #0                   @ 0202AF34 000050e3
    beq      loc_0202AFE0             @ 0202AF38 2800000a
    ldr      r0, [pc, #0x1c0]         @ 0202AF3C c0019fe5
    ldr      r1, [r0, #4]             @ 0202AF40 041090e5
    cmp      r1, #0                   @ 0202AF44 000051e3
    beq      loc_0202AF84             @ 0202AF48 0d00000a
    ldr      r3, [r0, #0xc]           @ 0202AF4C 0c3090e5
    mov      r0, #0x18                @ 0202AF50 1800a0e3
    mul      r8, r3, r0               @ 0202AF54 930008e0
    ldr      r4, [pc, #0x1a8]         @ 0202AF58 a8419fe5
    ldr      r1, [pc, #0x1a8]         @ 0202AF5C a8119fe5
    mul      r7, r6, r0               @ 0202AF60 960007e0
    ldr      r2, [r4, r8]             @ 0202AF64 082094e7
    ldr      r0, [r1, r3, lsl #2]     @ 0202AF68 030191e7
    ldr      r3, [pc, #0x19c]         @ 0202AF6C 9c319fe5
    str      r2, [r4, r7]             @ 0202AF70 072084e7
    ldr      r2, [r3, r8]             @ 0202AF74 082093e7
    str      r0, [r1, r6, lsl #2]     @ 0202AF78 060181e7
    str      r2, [r3, r7]             @ 0202AF7C 072083e7
    b        loc_0202AFD8             @ 0202AF80 140000ea
loc_0202AF84:
    ldr      r4, [r0, #0xc]           @ 0202AF84 0c4090e5
    mov      r0, #0x18                @ 0202AF88 1800a0e3
    mul      lr, r4, r0               @ 0202AF8C 94000ee0
    ldr      r1, [pc, #0x17c]         @ 0202AF90 7c119fe5
    mul      ip, r6, r0               @ 0202AF94 96000ce0
    ldr      r8, [pc, #0x178]         @ 0202AF98 78819fe5
    add      sl, r1, lr               @ 0202AF9C 0ea081e0
    ldr      r7, [pc, #0x164]         @ 0202AFA0 64719fe5
    add      sb, r1, ip               @ 0202AFA4 0c9081e0
    ldm      sl!, {r0, r1, r2, r3}    @ 0202AFA8 0f00bae8
    stm      sb!, {r0, r1, r2, r3}    @ 0202AFAC 0f00a9e8
    ldm      sl, {r0, r1}             @ 0202AFB0 03009ae8
    stm      sb, {r0, r1}             @ 0202AFB4 030089e8
    add      sb, r8, lr               @ 0202AFB8 0e9088e0
    ldr      r4, [r7, r4, lsl #2]     @ 0202AFBC 044197e7
    add      r8, r8, ip               @ 0202AFC0 0c8088e0
    ldm      sb!, {r0, r1, r2, r3}    @ 0202AFC4 0f00b9e8
    stm      r8!, {r0, r1, r2, r3}    @ 0202AFC8 0f00a8e8
    str      r4, [r7, r6, lsl #2]     @ 0202AFCC 064187e7
    ldm      sb, {r0, r1}             @ 0202AFD0 030099e8
    stm      r8, {r0, r1}             @ 0202AFD4 030088e8
loc_0202AFD8:
    ldr      r0, [pc, #0x124]         @ 0202AFD8 24019fe5
    str      r6, [r0, #0xc]           @ 0202AFDC 0c6080e5
loc_0202AFE0:
    ldr      r0, [pc, #0x11c]         @ 0202AFE0 1c019fe5
    ldr      r2, [pc, #0x130]         @ 0202AFE4 30219fe5
    ldr      r0, [r0, #0xc]           @ 0202AFE8 0c0090e5
    lsl      r6, r5, #3               @ 0202AFEC 8561a0e1
    lsl      r0, r0, #0x10            @ 0202AFF0 0008a0e1
    add      r4, r2, r5, lsl #3       @ 0202AFF4 854182e0
    lsr      r3, r0, #0x10            @ 0202AFF8 2038a0e1
    lsl      r5, r3, #3               @ 0202AFFC 8351a0e1
    ldrh     r1, [r2, r6]             @ 0202B000 b61092e1
    ldrh     r0, [r4, #2]             @ 0202B004 b200d4e1
    add      r3, r2, r3, lsl #3       @ 0202B008 833182e0
    strh     r1, [r2, r5]             @ 0202B00C b51082e1
    strh     r0, [r3, #2]             @ 0202B010 b200c3e1
    ldrh     r2, [r4, #4]             @ 0202B014 b420d4e1
    ldrh     r0, [r4, #6]             @ 0202B018 b600d4e1
    ldr      r1, [pc, #0xfc]          @ 0202B01C fc109fe5
    strh     r2, [r3, #4]             @ 0202B020 b420c3e1
    strh     r0, [r3, #6]             @ 0202B024 b600c3e1
    ldrh     r0, [r1, r6]             @ 0202B028 b60091e1
    cmp      r0, #1                   @ 0202B02C 010050e3
    moveq    r0, #2                   @ 0202B030 0200a003
    strheq   r0, [r1, r5]             @ 0202B034 b5008101
    strhne   r0, [r1, r5]             @ 0202B038 b5008111
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0202B03C f087bde8
loc_0202B040:
    ldr      r0, [r0, #0xc]           @ 0202B040 0c0090e5
    add      r4, r0, #1               @ 0202B044 014080e2
    cmp      r4, #0x20                @ 0202B048 200054e3
    movlt    r0, #1                   @ 0202B04C 0100a0b3
    movge    r0, #0                   @ 0202B050 0000a0a3
    cmp      r0, #0                   @ 0202B054 000050e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0202B058 f087bd08
    ldr      r0, [pc, #0xa0]          @ 0202B05C a0009fe5
    ldr      r1, [r0, #4]             @ 0202B060 041090e5
    cmp      r1, #0                   @ 0202B064 000051e3
    beq      loc_0202B0A4             @ 0202B068 0d00000a
    ldr      r3, [r0, #0xc]           @ 0202B06C 0c3090e5
    mov      r0, #0x18                @ 0202B070 1800a0e3
    mul      r7, r3, r0               @ 0202B074 930007e0
    ldr      r5, [pc, #0x88]          @ 0202B078 88509fe5
    ldr      r1, [pc, #0x88]          @ 0202B07C 88109fe5
    mul      r6, r4, r0               @ 0202B080 940006e0
    ldr      r2, [r5, r7]             @ 0202B084 072095e7
    ldr      r0, [r1, r3, lsl #2]     @ 0202B088 030191e7
    ldr      r3, [pc, #0x7c]          @ 0202B08C 7c309fe5
    str      r2, [r5, r6]             @ 0202B090 062085e7
    ldr      r2, [r3, r7]             @ 0202B094 072093e7
    str      r0, [r1, r4, lsl #2]     @ 0202B098 040181e7
    str      r2, [r3, r6]             @ 0202B09C 062083e7
    b        loc_0202B0F8             @ 0202B0A0 140000ea
loc_0202B0A4:
    ldr      sb, [r0, #0xc]           @ 0202B0A4 0c9090e5
    mov      r0, #0x18                @ 0202B0A8 1800a0e3
    mul      lr, sb, r0               @ 0202B0AC 99000ee0
    ldr      r1, [pc, #0x5c]          @ 0202B0B0 5c109fe5
    mul      r8, r4, r0               @ 0202B0B4 940008e0
    ldr      ip, [pc, #0x58]          @ 0202B0B8 58c09fe5
    add      r5, r1, lr               @ 0202B0BC 0e5081e0
    ldr      r6, [pc, #0x44]          @ 0202B0C0 44609fe5
    add      r7, r1, r8               @ 0202B0C4 087081e0
    ldm      r5!, {r0, r1, r2, r3}    @ 0202B0C8 0f00b5e8
    stm      r7!, {r0, r1, r2, r3}    @ 0202B0CC 0f00a7e8
    ldm      r5, {r0, r1}             @ 0202B0D0 030095e8
    ldr      r5, [r6, sb, lsl #2]     @ 0202B0D4 095196e7
    add      lr, ip, lr               @ 0202B0D8 0ee08ce0
    stm      r7, {r0, r1}             @ 0202B0DC 030087e8
    add      ip, ip, r8               @ 0202B0E0 08c08ce0
    ldm      lr!, {r0, r1, r2, r3}    @ 0202B0E4 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0202B0E8 0f00ace8
    ldm      lr, {r0, r1}             @ 0202B0EC 03009ee8
    stm      ip, {r0, r1}             @ 0202B0F0 03008ce8
    str      r5, [r6, r4, lsl #2]     @ 0202B0F4 045186e7
loc_0202B0F8:
    ldr      r0, [pc, #4]             @ 0202B0F8 04009fe5
    str      r4, [r0, #0xc]           @ 0202B0FC 0c4080e5
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0202B100 f087bde8
    .word    0x021631E4          @ 0202B104
    .word    0x02163384          @ 0202B108
    .word    0x021631F4          @ 0202B10C
    .word    0x02163388          @ 0202B110
    .word    0x02163374          @ 0202B114
    .word    0x02163674          @ 0202B118
    .word    0x02163274          @ 0202B11C
    .word    0x02163278          @ 0202B120

@ ======================================================================
@ sub_0202B124  [arm]  addr=0x0202B124 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202B124:
    .arm
    ldr      r0, [pc, #0x3c]          @ 0202B124 3c009fe5
    ldr      r0, [r0, #0xc]           @ 0202B128 0c0090e5
    cmp      r0, #0                   @ 0202B12C 000050e3
    movle    r0, #1                   @ 0202B130 0100a0d3
    movgt    r0, #0                   @ 0202B134 0000a0c3
    cmp      r0, #0                   @ 0202B138 000050e3
    bxne     lr                       @ 0202B13C 1eff2f11
    ldr      r1, [pc, #0x20]          @ 0202B140 20109fe5
    ldr      r0, [pc, #0x20]          @ 0202B144 20009fe5 | ptr 0x0214C154
    ldr      r3, [r1, #0xc]           @ 0202B148 0c3091e5
    ldrh     r2, [r0]                 @ 0202B14C b020d0e1
    sub      r3, r3, #1               @ 0202B150 013043e2
    str      r3, [r1, #0xc]           @ 0202B154 0c3081e5
    cmp      r2, r3                   @ 0202B158 030052e1
    ldrgt    r1, [pc, #0xc]           @ 0202B15C 0c109fc5
    strhgt   r1, [r0]                 @ 0202B160 b010c0c1
    bx       lr                       @ 0202B164 1eff2fe1
    .word    0x021631E4          @ 0202B168
    .word    0x0214C154          @ 0202B16C
    .word    0x0000FFFE          @ 0202B170

@ ======================================================================
@ sub_0202B174  [arm]  addr=0x0202B174 size=0xFC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202B4F8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202B174:
    .arm
    push     {r4, r5, r6, lr}         @ 0202B174 70402de9
    sub      sp, sp, #0x18            @ 0202B178 18d04de2
    ldr      r3, [pc, #0xd4]          @ 0202B17C d4309fe5
    mov      r4, r2                   @ 0202B180 0240a0e1
    ldr      r2, [r3, #4]             @ 0202B184 042093e5
    cmp      r2, #0                   @ 0202B188 000052e3
    beq      loc_0202B1D4             @ 0202B18C 1000000a
    ldr      r2, [r3, #0xc]           @ 0202B190 0c2093e5
    mov      r3, #0x18                @ 0202B194 1830a0e3
    mul      r6, r2, r3               @ 0202B198 920306e0
    ldr      r5, [pc, #0xb8]          @ 0202B19C b8509fe5
    ldr      r3, [pc, #0xb8]          @ 0202B1A0 b8309fe5
    ldr      ip, [r5, r6]             @ 0202B1A4 06c095e7
    ldr      lr, [pc, #0xb4]          @ 0202B1A8 b4e09fe5
    add      r0, ip, r0               @ 0202B1AC 00008ce0
    str      r0, [r5, r6]             @ 0202B1B0 060085e7
    ldr      r0, [r3, r2, lsl #2]     @ 0202B1B4 020193e7
    ldr      ip, [lr, r6]             @ 0202B1B8 06c09ee7
    add      r0, r0, r4               @ 0202B1BC 040080e0
    add      r1, ip, r1               @ 0202B1C0 01108ce0
    str      r0, [r3, r2, lsl #2]     @ 0202B1C4 020183e7
    add      sp, sp, #0x18            @ 0202B1C8 18d08de2
    str      r1, [lr, r6]             @ 0202B1CC 06108ee7
    pop      {r4, r5, r6, pc}         @ 0202B1D0 7080bde8
loc_0202B1D4:
    mov      ip, #0x1000              @ 0202B1D4 01caa0e3
    mov      r2, #0                   @ 0202B1D8 0020a0e3
    str      r0, [sp, #0x10]          @ 0202B1DC 10008de5
    str      ip, [sp]                 @ 0202B1E0 00c08de5
    str      r2, [sp, #4]             @ 0202B1E4 04208de5
    str      r2, [sp, #8]             @ 0202B1E8 08208de5
    str      ip, [sp, #0xc]           @ 0202B1EC 0cc08de5
    str      r1, [sp, #0x14]          @ 0202B1F0 14108de5
    ldr      r1, [r3, #0xc]           @ 0202B1F4 0c1093e5
    mov      r0, #0x18                @ 0202B1F8 1800a0e3
    mul      r3, r1, r0               @ 0202B1FC 910003e0
    ldr      r2, [pc, #0x60]          @ 0202B200 60209fe5
    add      r0, sp, #0               @ 0202B204 00008de2
    add      r1, r2, r3               @ 0202B208 031082e0
    add      r2, r2, r3               @ 0202B20C 032082e0
    bl       sub_0202B4F8             @ 0202B210 b80000eb
    ldr      r1, [pc, #0x3c]          @ 0202B214 3c109fe5
    mov      r0, #0x18                @ 0202B218 1800a0e3
    ldr      r1, [r1, #0xc]           @ 0202B21C 0c1091e5
    ldr      r2, [pc, #0x44]          @ 0202B220 44209fe5
    mul      r3, r1, r0               @ 0202B224 910003e0
    add      r1, r2, r3               @ 0202B228 031082e0
    add      r0, sp, #0               @ 0202B22C 00008de2
    add      r2, r2, r3               @ 0202B230 032082e0
    bl       sub_0202B4F8             @ 0202B234 af0000eb
    ldr      r0, [pc, #0x18]          @ 0202B238 18009fe5
    ldr      r2, [pc, #0x1c]          @ 0202B23C 1c209fe5
    ldr      r1, [r0, #0xc]           @ 0202B240 0c1090e5
    ldr      r0, [r2, r1, lsl #2]     @ 0202B244 010192e7
    add      r0, r0, r4               @ 0202B248 040080e0
    str      r0, [r2, r1, lsl #2]     @ 0202B24C 010182e7
    add      sp, sp, #0x18            @ 0202B250 18d08de2
    pop      {r4, r5, r6, pc}         @ 0202B254 7080bde8
    .word    0x021631E4          @ 0202B258
    .word    0x02163384          @ 0202B25C
    .word    0x021631F4          @ 0202B260
    .word    0x02163388          @ 0202B264
    .word    0x02163374          @ 0202B268
    .word    0x02163674          @ 0202B26C

@ ======================================================================
@ math_0202B270  [arm]  addr=0x0202B270 size=0x154  category=math (inferred)
@   - Uses multiply instructions
@   - Calls: sub_0202B4F8, math_020011F8
@   - Called from 2 known site(s)
@ ======================================================================
math_0202B270:
    .arm
    push     {r3, r4, r5, lr}         @ 0202B270 38402de9
    sub      sp, sp, #0x18            @ 0202B274 18d04de2
    ldr      r2, [pc, #0x12c]         @ 0202B278 2c219fe5
    mov      lr, #0                   @ 0202B27C 00e0a0e3
    ldr      r3, [r2, #0xc]           @ 0202B280 0c3092e5
    mov      r2, #0x18                @ 0202B284 1820a0e3
    mul      ip, r3, r2               @ 0202B288 93020ce0
    mov      r5, r0                   @ 0202B28C 0050a0e1
    mov      r4, r1                   @ 0202B290 0140a0e1
    ldr      r2, [pc, #0x114]         @ 0202B294 14219fe5
    add      r0, sp, #0               @ 0202B298 00008de2
    add      r1, r2, ip               @ 0202B29C 0c1082e0
    add      r2, r2, ip               @ 0202B2A0 0c2082e0
    str      r5, [sp]                 @ 0202B2A4 00508de5
    str      lr, [sp, #4]             @ 0202B2A8 04e08de5
    str      lr, [sp, #8]             @ 0202B2AC 08e08de5
    str      r4, [sp, #0xc]           @ 0202B2B0 0c408de5
    str      lr, [sp, #0x10]          @ 0202B2B4 10e08de5
    str      lr, [sp, #0x14]          @ 0202B2B8 14e08de5
    bl       sub_0202B4F8             @ 0202B2BC 8d0000eb
    mov      r0, r5                   @ 0202B2C0 0500a0e1
    bl       math_020011F8            @ 0202B2C4 cb57ffeb
    mov      r1, #0                   @ 0202B2C8 0010a0e3
    str      r0, [sp]                 @ 0202B2CC 00008de5
    mov      r0, r4                   @ 0202B2D0 0400a0e1
    str      r1, [sp, #4]             @ 0202B2D4 04108de5
    str      r1, [sp, #8]             @ 0202B2D8 08108de5
    bl       math_020011F8            @ 0202B2DC c557ffeb
    mov      ip, #0                   @ 0202B2E0 00c0a0e3
    ldr      r1, [pc, #0xc0]          @ 0202B2E4 c0109fe5
    str      r0, [sp, #0xc]           @ 0202B2E8 0c008de5
    ldr      r1, [r1, #0xc]           @ 0202B2EC 0c1091e5
    mov      r0, #0x18                @ 0202B2F0 1800a0e3
    mul      r3, r1, r0               @ 0202B2F4 910003e0
    ldr      r2, [pc, #0xb4]          @ 0202B2F8 b4209fe5
    add      r0, sp, #0               @ 0202B2FC 00008de2
    add      r1, r2, r3               @ 0202B300 031082e0
    add      r2, r2, r3               @ 0202B304 032082e0
    str      ip, [sp, #0x10]          @ 0202B308 10c08de5
    str      ip, [sp, #0x14]          @ 0202B30C 14c08de5
    bl       sub_0202B4F8             @ 0202B310 780000eb
    ldr      r0, [pc, #0x90]          @ 0202B314 90009fe5
    ldr      r0, [r0, #4]             @ 0202B318 040090e5
    cmp      r0, #0                   @ 0202B31C 000050e3
    bne      loc_0202B33C             @ 0202B320 0500001a
    ldr      r1, [pc, #0x8c]          @ 0202B324 8c109fe5 | ptr 0x0214C154
    ldr      r0, [pc, #0x8c]          @ 0202B328 8c009fe5
    ldrh     r1, [r1]                 @ 0202B32C b010d1e1
    cmp      r1, r0                   @ 0202B330 000051e1
    movne    r0, #1                   @ 0202B334 0100a013
    bne      loc_0202B340             @ 0202B338 0000001a
loc_0202B33C:
    mov      r0, #0                   @ 0202B33C 0000a0e3
loc_0202B340:
    cmp      r0, #0                   @ 0202B340 000050e3
    bne      loc_0202B358             @ 0202B344 0300001a
    ldr      r1, [pc, #0x5c]          @ 0202B348 5c109fe5
    ldr      r0, [pc, #0x64]          @ 0202B34C 64009fe5 | ptr 0x0214C154
    ldr      r1, [r1, #0xc]           @ 0202B350 0c1091e5
    strh     r1, [r0]                 @ 0202B354 b010c0e1
loc_0202B358:
    ldr      r1, [pc, #0x4c]          @ 0202B358 4c109fe5
    ldr      r2, [pc, #0x5c]          @ 0202B35C 5c209fe5
    ldr      r0, [r1, #0xc]           @ 0202B360 0c0091e5
    lsl      r0, r0, #0x10            @ 0202B364 0008a0e1
    add      ip, r2, r0, lsr #13      @ 0202B368 a0c682e0
    ldrh     r0, [ip, #4]             @ 0202B36C b400dce1
    cmp      r0, #3                   @ 0202B370 030050e3
    addls    pc, pc, r0, lsl #2       @ 0202B374 00f18f90
    b        loc_0202B3A4             @ 0202B378 090000ea
    .word    0xEA000002          @ 0202B37C
    .word    0xEA000007          @ 0202B380
    .word    0xEA000000          @ 0202B384
    .word    0xEAFFFFFF          @ 0202B388
    .word    0xE1D130B2          @ 0202B38C
    .word    0xE3A00001          @ 0202B390
    .word    0xE2832001          @ 0202B394
    .word    0xE1C120B2          @ 0202B398
    .word    0xE1CC30B2          @ 0202B39C
    .word    0xE1CC00B4          @ 0202B3A0
loc_0202B3A4:
    add      sp, sp, #0x18            @ 0202B3A4 18d08de2
    pop      {r3, r4, r5, pc}         @ 0202B3A8 3880bde8
    .word    0x021631E4          @ 0202B3AC
    .word    0x02163374          @ 0202B3B0
    .word    0x02163674          @ 0202B3B4
    .word    0x0214C154          @ 0202B3B8
    .word    0x0000FFFE          @ 0202B3BC
    .word    0x02163274          @ 0202B3C0

@ ======================================================================
@ sub_0202B3C4  [arm]  addr=0x0202B3C4 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202B4F8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202B3C4:
    .arm
    push     {r3, lr}                 @ 0202B3C4 08402de9
    sub      sp, sp, #0x18            @ 0202B3C8 18d04de2
    ldr      r2, [pc, #0xf8]          @ 0202B3CC f8209fe5
    mov      lr, #0                   @ 0202B3D0 00e0a0e3
    ldr      r3, [r2, #0xc]           @ 0202B3D4 0c3092e5
    mov      r2, #0x18                @ 0202B3D8 1820a0e3
    mul      ip, r3, r2               @ 0202B3DC 93020ce0
    rsb      r3, r0, #0               @ 0202B3E0 003060e2
    str      r0, [sp, #4]             @ 0202B3E4 04008de5
    ldr      r2, [pc, #0xe0]          @ 0202B3E8 e0209fe5
    add      r0, sp, #0               @ 0202B3EC 00008de2
    str      r1, [sp]                 @ 0202B3F0 00108de5
    str      r1, [sp, #0xc]           @ 0202B3F4 0c108de5
    add      r1, r2, ip               @ 0202B3F8 0c1082e0
    add      r2, r2, ip               @ 0202B3FC 0c2082e0
    str      r3, [sp, #8]             @ 0202B400 08308de5
    str      lr, [sp, #0x10]          @ 0202B404 10e08de5
    str      lr, [sp, #0x14]          @ 0202B408 14e08de5
    bl       sub_0202B4F8             @ 0202B40C 390000eb
    ldr      r1, [pc, #0xb4]          @ 0202B410 b4109fe5
    mov      r0, #0x18                @ 0202B414 1800a0e3
    ldr      r1, [r1, #0xc]           @ 0202B418 0c1091e5
    ldr      r2, [pc, #0xb0]          @ 0202B41C b0209fe5
    mul      r3, r1, r0               @ 0202B420 910003e0
    add      r1, r2, r3               @ 0202B424 031082e0
    add      r0, sp, #0               @ 0202B428 00008de2
    add      r2, r2, r3               @ 0202B42C 032082e0
    bl       sub_0202B4F8             @ 0202B430 300000eb
    ldr      r0, [pc, #0x90]          @ 0202B434 90009fe5
    ldr      r0, [r0, #4]             @ 0202B438 040090e5
    cmp      r0, #0                   @ 0202B43C 000050e3
    bne      loc_0202B45C             @ 0202B440 0500001a
    ldr      r1, [pc, #0x8c]          @ 0202B444 8c109fe5 | ptr 0x0214C154
    ldr      r0, [pc, #0x8c]          @ 0202B448 8c009fe5
    ldrh     r1, [r1]                 @ 0202B44C b010d1e1
    cmp      r1, r0                   @ 0202B450 000051e1
    movne    r0, #1                   @ 0202B454 0100a013
    bne      loc_0202B460             @ 0202B458 0000001a
loc_0202B45C:
    mov      r0, #0                   @ 0202B45C 0000a0e3
loc_0202B460:
    cmp      r0, #0                   @ 0202B460 000050e3
    bne      loc_0202B478             @ 0202B464 0300001a
    ldr      r1, [pc, #0x5c]          @ 0202B468 5c109fe5
    ldr      r0, [pc, #0x64]          @ 0202B46C 64009fe5 | ptr 0x0214C154
    ldr      r1, [r1, #0xc]           @ 0202B470 0c1091e5
    strh     r1, [r0]                 @ 0202B474 b010c0e1
loc_0202B478:
    ldr      r1, [pc, #0x4c]          @ 0202B478 4c109fe5
    ldr      r2, [pc, #0x5c]          @ 0202B47C 5c209fe5
    ldr      r0, [r1, #0xc]           @ 0202B480 0c0091e5
    lsl      r0, r0, #0x10            @ 0202B484 0008a0e1
    add      ip, r2, r0, lsr #13      @ 0202B488 a0c682e0
    ldrh     r0, [ip, #4]             @ 0202B48C b400dce1
    cmp      r0, #3                   @ 0202B490 030050e3
    addls    pc, pc, r0, lsl #2       @ 0202B494 00f18f90
    b        loc_0202B4C4             @ 0202B498 090000ea
    .word    0xEA000002          @ 0202B49C
    .word    0xEA000007          @ 0202B4A0
    .word    0xEA000000          @ 0202B4A4
    .word    0xEAFFFFFF          @ 0202B4A8
    .word    0xE1D130B2          @ 0202B4AC
    .word    0xE3A00001          @ 0202B4B0
    .word    0xE2832001          @ 0202B4B4
    .word    0xE1C120B2          @ 0202B4B8
    .word    0xE1CC30B2          @ 0202B4BC
    .word    0xE1CC00B4          @ 0202B4C0
loc_0202B4C4:
    add      sp, sp, #0x18            @ 0202B4C4 18d08de2
    pop      {r3, pc}                 @ 0202B4C8 0880bde8
    .word    0x021631E4          @ 0202B4CC
    .word    0x02163374          @ 0202B4D0
    .word    0x02163674          @ 0202B4D4
    .word    0x0214C154          @ 0202B4D8
    .word    0x0000FFFE          @ 0202B4DC
    .word    0x02163274          @ 0202B4E0

@ ======================================================================
@ thunk_0202B4E4  [arm]  addr=0x0202B4E4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202B4E4:
    .arm
    ldr      r0, [r0, #0x78]          @ 0202B4E4 780090e5
    bx       lr                       @ 0202B4E8 1eff2fe1

@ ======================================================================
@ thunk_0202B4EC  [arm]  addr=0x0202B4EC size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202B4EC:
    .arm
    ldr      ip, [pc]                 @ 0202B4EC 00c09fe5 | ptr 0x0202C844
    bx       ip                       @ 0202B4F0 1cff2fe1
    .word    0x0202C844          @ 0202B4F4

@ ======================================================================
@ sub_0202B4F8  [arm]  addr=0x0202B4F8 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0202B4F8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202B4F8 f8402de9
    sub      sp, sp, #0x18            @ 0202B4FC 18d04de2
    ldr      r4, [r0, #4]             @ 0202B500 044090e5
    ldr      r3, [r1, #8]             @ 0202B504 083091e5
    mov      ip, r2                   @ 0202B508 02c0a0e1
    smull    r6, r5, r4, r3           @ 0202B50C 9463c5e0
    ldr      r4, [r0]                 @ 0202B510 004090e5
    ldr      r3, [r1]                 @ 0202B514 003091e5
    cmp      ip, r1                   @ 0202B518 01005ce1
    smlal    r6, r5, r4, r3           @ 0202B51C 9463e5e0
    lsr      r3, r6, #0xc             @ 0202B520 2636a0e1
    addeq    r2, sp, #0               @ 0202B524 00208d02
    orr      r3, r3, r5, lsl #20      @ 0202B528 053a83e1
    str      r3, [r2]                 @ 0202B52C 003082e5
    ldr      r4, [r0, #4]             @ 0202B530 044090e5
    ldr      r3, [r1, #0xc]           @ 0202B534 0c3091e5
    ldr      r5, [r0]                 @ 0202B538 005090e5
    smull    r7, r6, r4, r3           @ 0202B53C 9473c6e0
    ldr      r3, [r1, #4]             @ 0202B540 043091e5
    add      lr, sp, #0               @ 0202B544 00e08de2
    smlal    r7, r6, r5, r3           @ 0202B548 9573e6e0
    lsr      r3, r7, #0xc             @ 0202B54C 2736a0e1
    orr      r3, r3, r6, lsl #20      @ 0202B550 063a83e1
    str      r3, [r2, #4]             @ 0202B554 043082e5
    ldr      r4, [r0, #0xc]           @ 0202B558 0c4090e5
    ldr      r3, [r1, #8]             @ 0202B55C 083091e5
    ldr      r5, [r0, #8]             @ 0202B560 085090e5
    smull    r7, r6, r4, r3           @ 0202B564 9473c6e0
    ldr      r3, [r1]                 @ 0202B568 003091e5
    cmp      r2, lr                   @ 0202B56C 0e0052e1
    smlal    r7, r6, r5, r3           @ 0202B570 9573e6e0
    lsr      r3, r7, #0xc             @ 0202B574 2736a0e1
    orr      r3, r3, r6, lsl #20      @ 0202B578 063a83e1
    str      r3, [r2, #8]             @ 0202B57C 083082e5
    ldr      r4, [r0, #0xc]           @ 0202B580 0c4090e5
    ldr      r3, [r1, #0xc]           @ 0202B584 0c3091e5
    ldr      r5, [r0, #8]             @ 0202B588 085090e5
    smull    r7, r6, r4, r3           @ 0202B58C 9473c6e0
    ldr      r3, [r1, #4]             @ 0202B590 043091e5
    addne    sp, sp, #0x18            @ 0202B594 18d08d12
    smlal    r7, r6, r5, r3           @ 0202B598 9573e6e0
    lsr      r3, r7, #0xc             @ 0202B59C 2736a0e1
    orr      r3, r3, r6, lsl #20      @ 0202B5A0 063a83e1
    str      r3, [r2, #0xc]           @ 0202B5A4 0c3082e5
    ldr      r4, [r0, #0x14]          @ 0202B5A8 144090e5
    ldr      r3, [r1, #8]             @ 0202B5AC 083091e5
    ldr      r5, [r0, #0x10]          @ 0202B5B0 105090e5
    smull    r7, r6, r4, r3           @ 0202B5B4 9473c6e0
    ldr      r3, [r1]                 @ 0202B5B8 003091e5
    ldr      r4, [r1, #0x10]          @ 0202B5BC 104091e5
    smlal    r7, r6, r5, r3           @ 0202B5C0 9573e6e0
    lsr      r3, r7, #0xc             @ 0202B5C4 2736a0e1
    orr      r3, r3, r6, lsl #20      @ 0202B5C8 063a83e1
    add      r3, r4, r3               @ 0202B5CC 033084e0
    str      r3, [r2, #0x10]          @ 0202B5D0 103082e5
    ldr      r4, [r0, #0x14]          @ 0202B5D4 144090e5
    ldr      r3, [r1, #0xc]           @ 0202B5D8 0c3091e5
    ldr      r5, [r0, #0x10]          @ 0202B5DC 105090e5
    ldr      r0, [r1, #4]             @ 0202B5E0 040091e5
    smull    r6, r3, r4, r3           @ 0202B5E4 9463c3e0
    smlal    r6, r3, r5, r0           @ 0202B5E8 9560e3e0
    lsr      r0, r6, #0xc             @ 0202B5EC 2606a0e1
    ldr      r1, [r1, #0x14]          @ 0202B5F0 141091e5
    orr      r0, r0, r3, lsl #20      @ 0202B5F4 030a80e1
    add      r0, r1, r0               @ 0202B5F8 000081e0
    str      r0, [r2, #0x14]          @ 0202B5FC 140082e5
    popne    {r3, r4, r5, r6, r7, pc} @ 0202B600 f880bd18
    ldm      lr!, {r0, r1, r2, r3}    @ 0202B604 0f00bee8
    stm      ip!, {r0, r1, r2, r3}    @ 0202B608 0f00ace8
    ldm      lr, {r0, r1}             @ 0202B60C 03009ee8
    stm      ip, {r0, r1}             @ 0202B610 03008ce8
    add      sp, sp, #0x18            @ 0202B614 18d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0202B618 f880bde8

@ ======================================================================
@ sub_0202B61C  [arm]  addr=0x0202B61C size=0x18  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0202B61C:
    .arm
    ldr      r2, [pc, #0xc]           @ 0202B61C 0c209fe5
    mov      r1, #0x30                @ 0202B620 3010a0e3
    ldr      r2, [r2, #8]             @ 0202B624 082092e5
    mla      r0, r1, r0, r2           @ 0202B628 912020e0
    bx       lr                       @ 0202B62C 1eff2fe1
    .word    0x0216417C          @ 0202B630

@ ======================================================================
@ sub_0202B634  [arm]  addr=0x0202B634 size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02029C68, thunk_02029C84
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B634:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202B634 f8402de9
    ldr      ip, [pc, #0x94]          @ 0202B638 94c09fe5
    mov      r4, #0x30                @ 0202B63C 3040a0e3
    ldr      ip, [ip, #8]             @ 0202B640 08c09ce5
    mov      r7, r1                   @ 0202B644 0170a0e1
    mla      r4, r0, r4, ip           @ 0202B648 90c424e0
    mov      r0, r4                   @ 0202B64C 0400a0e1
    mov      r6, r2                   @ 0202B650 0260a0e1
    mov      r5, r3                   @ 0202B654 0350a0e1
    bl       sub_02029C68             @ 0202B658 82f9ffeb
    mvn      r0, #0                   @ 0202B65C 0000e0e3
    cmp      r7, r0                   @ 0202B660 000057e1
    beq      loc_0202B678             @ 0202B664 0300000a
    mov      r0, r4                   @ 0202B668 0400a0e1
    mov      r2, r7                   @ 0202B66C 0720a0e1
    mov      r1, #0                   @ 0202B670 0010a0e3
    bl       thunk_02029C84           @ 0202B674 82f9ffeb
loc_0202B678:
    mvn      r0, #0                   @ 0202B678 0000e0e3
    cmp      r6, r0                   @ 0202B67C 000056e1
    beq      loc_0202B694             @ 0202B680 0300000a
    mov      r0, r4                   @ 0202B684 0400a0e1
    mov      r2, r6                   @ 0202B688 0620a0e1
    mov      r1, #1                   @ 0202B68C 0110a0e3
    bl       thunk_02029C84           @ 0202B690 7bf9ffeb
loc_0202B694:
    mvn      r0, #0                   @ 0202B694 0000e0e3
    cmp      r5, r0                   @ 0202B698 000055e1
    beq      loc_0202B6B0             @ 0202B69C 0300000a
    mov      r0, r4                   @ 0202B6A0 0400a0e1
    mov      r2, r5                   @ 0202B6A4 0520a0e1
    mov      r1, #2                   @ 0202B6A8 0210a0e3
    bl       thunk_02029C84           @ 0202B6AC 74f9ffeb
loc_0202B6B0:
    ldr      r1, [sp, #0x18]          @ 0202B6B0 18109de5
    ldr      r0, [sp, #0x1c]          @ 0202B6B4 1c009de5
    str      r1, [r4, #0xc]           @ 0202B6B8 0c1084e5
    ldr      r1, [sp, #0x20]          @ 0202B6BC 20109de5
    str      r0, [r4, #0x10]          @ 0202B6C0 100084e5
    ldr      r0, [sp, #0x24]          @ 0202B6C4 24009de5
    str      r1, [r4, #0x14]          @ 0202B6C8 141084e5
    str      r0, [r4, #0x18]          @ 0202B6CC 180084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0202B6D0 f880bde8
    .word    0x0216417C          @ 0202B6D4

@ ======================================================================
@ sub_0202B6D8  [arm]  addr=0x0202B6D8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B6D8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0202B6D8 f8402de9
    ldr      r3, [pc, #0x54]          @ 0202B6DC 54309fe5
    movs     r6, r1                   @ 0202B6E0 0160b0e1
    mov      r7, r0                   @ 0202B6E4 0070a0e1
    mov      r5, #0                   @ 0202B6E8 0050a0e3
    stm      r3, {r2, r6, r7}         @ 0202B6EC c40083e8
    popeq    {r3, r4, r5, r6, r7, pc} @ 0202B6F0 f880bd08
    mov      r4, r5                   @ 0202B6F4 0540a0e1

@ ======================================================================
@ sub_0202B6F8  [arm]  addr=0x0202B6F8 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02029C68, sub_0202B6F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B6F8:
    .arm
    mov      r0, r7                   @ 0202B6F8 0700a0e1
    bl       sub_02029C68             @ 0202B6FC 59f9ffeb
    str      r4, [r7, #0xc]           @ 0202B700 0c4087e5
    str      r4, [r7, #0x10]          @ 0202B704 104087e5
    str      r4, [r7, #0x14]          @ 0202B708 144087e5
    str      r4, [r7, #0x18]          @ 0202B70C 184087e5
    str      r4, [r7, #0x1c]          @ 0202B710 1c4087e5
    str      r4, [r7, #0x20]          @ 0202B714 204087e5
    str      r4, [r7, #0x24]          @ 0202B718 244087e5
    str      r4, [r7, #0x28]          @ 0202B71C 284087e5
    add      r5, r5, #1               @ 0202B720 015085e2
    str      r4, [r7, #0x2c]          @ 0202B724 2c4087e5
    cmp      r5, r6                   @ 0202B728 060055e1
    add      r7, r7, #0x30            @ 0202B72C 307087e2
    blo      sub_0202B6F8             @ 0202B730 f0ffff3a
    pop      {r3, r4, r5, r6, r7, pc} @ 0202B734 f880bde8
    .word    0x0216417C          @ 0202B738

@ ======================================================================
@ sub_0202B73C  [arm]  addr=0x0202B73C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202B73C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202B73C f84f2de9
    sub      sp, sp, #8               @ 0202B740 08d04de2
    ldr      r1, [pc, #0x10c]         @ 0202B744 0c119fe5
    mov      r0, #0                   @ 0202B748 0000a0e3
    str      r0, [sp, #4]             @ 0202B74C 04008de5
    ldr      r0, [r1, #4]             @ 0202B750 040091e5
    cmp      r0, #0                   @ 0202B754 000050e3
    addls    sp, sp, #8               @ 0202B758 08d08d92
    popls    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202B75C f88fbd98
    ldr      r0, [sp, #4]             @ 0202B760 04009de5
    str      r0, [sp]                 @ 0202B764 00008de5

@ ======================================================================
@ sub_0202B768  [arm]  addr=0x0202B768 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B768:
    .arm
    ldr      r4, [pc, #0xe8]          @ 0202B768 e8409fe5
    ldr      r0, [sp]                 @ 0202B76C 00009de5
    ldr      r1, [r4, #8]             @ 0202B770 081094e5
    add      r8, r1, r0               @ 0202B774 008081e0
    ldr      r0, [r8, #0x1c]          @ 0202B778 1c0098e5
    cmp      r0, #0                   @ 0202B77C 000050e3
    beq      loc_0202B824             @ 0202B780 2700000a
    mov      r7, #0                   @ 0202B784 0070a0e3
    cmp      r7, #3                   @ 0202B788 030057e3
    bge      loc_0202B81C             @ 0202B78C 220000aa
    ldr      r5, [pc, #0xc4]          @ 0202B790 c4509fe5 | ptr 0x0211BFA4
    mov      fp, r7                   @ 0202B794 07b0a0e1
    mov      r6, #1                   @ 0202B798 0160a0e3

@ ======================================================================
@ sub_0202B79C  [arm]  addr=0x0202B79C size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02029C8C, sub_0202B79C, sub_0202B768
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B79C:
    .arm
    ldr      r0, [r8, #0x24]          @ 0202B79C 240098e5
    mov      r1, fp                   @ 0202B7A0 0b10a0e1
    tst      r0, r6, lsl r7           @ 0202B7A4 160710e1
    beq      loc_0202B7B8             @ 0202B7A8 0200000a
    ldr      r0, [r8, #0x20]          @ 0202B7AC 200098e5
    tst      r0, r6, lsl r7           @ 0202B7B0 160710e1
    movne    r1, r6                   @ 0202B7B4 0610a011
loc_0202B7B8:
    cmp      r1, #0                   @ 0202B7B8 000051e3
    beq      loc_0202B810             @ 0202B7BC 1300000a
    cmp      r7, #0                   @ 0202B7C0 000057e3
    ldreq    sl, [r8, #0x14]          @ 0202B7C4 14a09805
    ldr      sb, [r5, r7, lsl #2]     @ 0202B7C8 079195e7
    mov      r0, r8                   @ 0202B7CC 0800a0e1
    mov      r1, r7                   @ 0202B7D0 0710a0e1
    ldrne    sl, [r8, #0x10]          @ 0202B7D4 10a09815
    bl       thunk_02029C8C           @ 0202B7D8 2bf9ffeb
    ldr      r2, [r8, #0x28]          @ 0202B7DC 282098e5
    mov      r1, r0                   @ 0202B7E0 0010a0e1
    mov      r0, sb                   @ 0202B7E4 0900a0e1
    ldr      r3, [r8, #0x2c]          @ 0202B7E8 2c3098e5
    ldr      sb, [r4]                 @ 0202B7EC 009094e5
    add      r2, sl, r2               @ 0202B7F0 02208ae0
    blx      sb                       @ 0202B7F4 39ff2fe1
    cmp      r0, #0                   @ 0202B7F8 000050e3
    beq      loc_0202B810             @ 0202B7FC 0300000a
    mvn      r0, r6, lsl r7           @ 0202B800 1607e0e1
    ldr      r1, [r8, #0x24]          @ 0202B804 241098e5
    and      r0, r1, r0               @ 0202B808 000001e0
    str      r0, [r8, #0x24]          @ 0202B80C 240088e5
loc_0202B810:
    add      r7, r7, #1               @ 0202B810 017087e2
    cmp      r7, #3                   @ 0202B814 030057e3
    blt      sub_0202B79C             @ 0202B818 dfffffba
loc_0202B81C:
    mov      r0, #0                   @ 0202B81C 0000a0e3
    str      r0, [r8, #0x20]          @ 0202B820 200088e5
loc_0202B824:
    ldr      r0, [sp, #4]             @ 0202B824 04009de5
    ldr      r1, [pc, #0x28]          @ 0202B828 28109fe5
    add      r0, r0, #1               @ 0202B82C 010080e2
    str      r0, [sp, #4]             @ 0202B830 04008de5
    ldr      r0, [sp]                 @ 0202B834 00009de5
    ldr      r1, [r1, #4]             @ 0202B838 041091e5
    add      r0, r0, #0x30            @ 0202B83C 300080e2
    str      r0, [sp]                 @ 0202B840 00008de5
    ldr      r0, [sp, #4]             @ 0202B844 04009de5
    cmp      r0, r1                   @ 0202B848 010050e1
    blo      sub_0202B768             @ 0202B84C c5ffff3a
    add      sp, sp, #8               @ 0202B850 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202B854 f88fbde8
    .word    0x0216417C          @ 0202B858
    .word    0x0211BFA4          @ 0202B85C

@ ======================================================================
@ sub_0202B860  [arm]  addr=0x0202B860 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202B61C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B860:
    .arm
    push     {r3, r4, r5, lr}         @ 0202B860 38402de9
    mov      r5, r1                   @ 0202B864 0150a0e1
    mov      r4, r2                   @ 0202B868 0240a0e1
    bl       sub_0202B61C             @ 0202B86C 6affffeb
    mvn      r1, #0                   @ 0202B870 0010e0e3
    str      r1, [r0, #0x24]          @ 0202B874 241080e5
    str      r5, [r0, #0x28]          @ 0202B878 285080e5
    str      r4, [r0, #0x2c]          @ 0202B87C 2c4080e5
    pop      {r3, r4, r5, pc}         @ 0202B880 3880bde8

@ ======================================================================
@ sub_0202B884  [arm]  addr=0x0202B884 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0202B8D0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B884:
    .arm
    ldr      r1, [pc, #0x4c]          @ 0202B884 4c109fe5
    mov      r0, #0                   @ 0202B888 0000a0e3
    ldr      r3, [r1, #4]             @ 0202B88C 043091e5
    cmp      r3, #0                   @ 0202B890 000053e3
    bls      thunk_0202B8D0           @ 0202B894 0d00009a
    ldr      ip, [r1, #8]             @ 0202B898 08c091e5
    mov      r2, ip                   @ 0202B89C 0c20a0e1

@ ======================================================================
@ sub_0202B8A0  [arm]  addr=0x0202B8A0 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0202B8A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B8A0:
    .arm
    ldr      r1, [r2, #0x1c]          @ 0202B8A0 1c1092e5
    cmp      r1, #1                   @ 0202B8A4 010051e3
    beq      loc_0202B8C0             @ 0202B8A8 0400000a
    mov      r1, #0x30                @ 0202B8AC 3010a0e3
    mla      r1, r0, r1, ip           @ 0202B8B0 90c121e0
    mov      r2, #1                   @ 0202B8B4 0120a0e3
    str      r2, [r1, #0x1c]          @ 0202B8B8 1c2081e5
    bx       lr                       @ 0202B8BC 1eff2fe1
loc_0202B8C0:
    add      r0, r0, #1               @ 0202B8C0 010080e2
    cmp      r0, r3                   @ 0202B8C4 030050e1
    add      r2, r2, #0x30            @ 0202B8C8 302082e2
    blo      sub_0202B8A0             @ 0202B8CC f3ffff3a

@ ======================================================================
@ thunk_0202B8D0  [arm]  addr=0x0202B8D0 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202B8D0:
    .arm
    mvn      r0, #0                   @ 0202B8D0 0000e0e3
    bx       lr                       @ 0202B8D4 1eff2fe1
    .word    0x0216417C          @ 0202B8D8

@ ======================================================================
@ sub_0202B8DC  [arm]  addr=0x0202B8DC size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02029C68
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202B8DC:
    .arm
    push     {r4, lr}                 @ 0202B8DC 10402de9
    ldr      r2, [pc, #0x3c]          @ 0202B8E0 3c209fe5
    mov      r1, #0x30                @ 0202B8E4 3010a0e3
    ldr      r2, [r2, #8]             @ 0202B8E8 082092e5
    mla      r4, r0, r1, r2           @ 0202B8EC 902124e0
    mov      r0, r4                   @ 0202B8F0 0400a0e1
    bl       sub_02029C68             @ 0202B8F4 dbf8ffeb
    mov      r0, #0                   @ 0202B8F8 0000a0e3
    str      r0, [r4, #0xc]           @ 0202B8FC 0c0084e5
    str      r0, [r4, #0x10]          @ 0202B900 100084e5
    str      r0, [r4, #0x14]          @ 0202B904 140084e5
    str      r0, [r4, #0x18]          @ 0202B908 180084e5
    str      r0, [r4, #0x1c]          @ 0202B90C 1c0084e5
    str      r0, [r4, #0x20]          @ 0202B910 200084e5
    str      r0, [r4, #0x24]          @ 0202B914 240084e5
    str      r0, [r4, #0x28]          @ 0202B918 280084e5
    str      r0, [r4, #0x2c]          @ 0202B91C 2c0084e5
    pop      {r4, pc}                 @ 0202B920 1080bde8
    .word    0x0216417C          @ 0202B924

@ ======================================================================
@ gx3d_0202B928  [arm]  addr=0x0202B928 size=0x268  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202B928:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202B928 f0412de9
    sub      sp, sp, #8               @ 0202B92C 08d04de2
    mov      r6, r0                   @ 0202B930 0060a0e1
    ldr      r0, [pc, #0x22c]         @ 0202B934 2c029fe5
    ldm      r6, {r4, r5}             @ 0202B938 300096e8
    and      r0, r4, r0               @ 0202B93C 000004e0
    and      r4, r0, #0xc0000000      @ 0202B940 034100e2
    lsr      lr, r4, #0x1e            @ 0202B944 24efa0e1
    and      r0, r0, #0xc000          @ 0202B948 030900e2
    lsl      r5, r5, #0x16            @ 0202B94C 055ba0e1
    asr      ip, r0, #0xe             @ 0202B950 40c7a0e1
    lsr      r5, r5, #0x16            @ 0202B954 255ba0e1
    ldr      r4, [pc, #0x20c]         @ 0202B958 0c429fe5 | ptr 0x0211BF8C
    lsl      r7, r5, #0x10            @ 0202B95C 0578a0e1
    ldr      r0, [pc, #0x208]         @ 0202B960 08029fe5 | ptr 0x0211BF74
    add      r5, r4, ip, lsl #3       @ 0202B964 8c5184e0
    lsl      r8, lr, #1               @ 0202B968 8e80a0e1
    add      r4, r0, ip, lsl #3       @ 0202B96C 8c4180e0
    ldrh     r5, [r8, r5]             @ 0202B970 b55098e1
    ldr      r0, [sp, #0x20]          @ 0202B974 20009de5
    ldrh     r4, [r8, r4]             @ 0202B978 b44098e1
    str      r5, [r0, #0x10]          @ 0202B97C 105080e5
    mov      r5, r1                   @ 0202B980 0150a0e1
    str      r4, [r0, #0x14]          @ 0202B984 144080e5
    ldr      r8, [r5, #0x14]          @ 0202B988 148095e5
    mov      r4, r3                   @ 0202B98C 0340a0e1
    cmp      r8, #0                   @ 0202B990 000058e3
    lsr      r1, r7, #0x10            @ 0202B994 2718a0e1
    bne      loc_0202BA08             @ 0202B998 1a00001a
    ldr      r3, [r5, #8]             @ 0202B99C 083095e5
    ldr      r7, [r5]                 @ 0202B9A0 007095e5
    lsl      r3, r3, #0x1a            @ 0202B9A4 033da0e1
    orr      r2, r3, r2, lsr #3       @ 0202B9A8 a22183e1
    orr      r2, r2, #0x40000000      @ 0202B9AC 012182e3
    orr      r2, r2, r7, lsl #20      @ 0202B9B0 072a82e1
    ldr      r3, [r5, #4]             @ 0202B9B4 043095e5
    ldr      r7, [r5, #0x10]          @ 0202B9B8 107095e5
    orr      r3, r2, r3, lsl #23      @ 0202B9BC 833b82e1
    ldr      r2, [pc, #0x1ac]         @ 0202B9C0 ac219fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r3, r3, r7, lsl #29      @ 0202B9C4 873e83e1
    str      r3, [r2]                 @ 0202B9C8 003082e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r2, [r5, #8]             @ 0202B9CC 082095e5
    ldr      r3, [r5]                 @ 0202B9D0 003095e5
    cmp      r2, #4                   @ 0202B9D4 040052e3
    ldr      r2, [pc, #0x198]         @ 0202B9D8 98219fe5 | ptr 0x0211BFC0
    lsleq    r1, r1, #0xf             @ 0202B9DC 8117a001
    ldr      r2, [r2, r3, lsl #2]     @ 0202B9E0 032192e7
    lsreq    r1, r1, #0x10            @ 0202B9E4 2118a001
    sub      r2, r2, #1               @ 0202B9E8 012042e2
    and      r2, r1, r2               @ 0202B9EC 022001e0
    lsl      r2, r2, #0xf             @ 0202B9F0 8227a0e1
    str      r2, [r0]                 @ 0202B9F4 002080e5
    ldr      r2, [r5]                 @ 0202B9F8 002095e5
    asr      r1, r1, r2               @ 0202B9FC 5112a0e1
    lsl      r1, r1, #0xf             @ 0202BA00 8117a0e1
    b        loc_0202BA70             @ 0202BA04 190000ea
loc_0202BA08:
    and      r3, r8, #0x700000        @ 0202BA08 073608e2
    asr      r3, r3, #0x14            @ 0202BA0C 433aa0e1
    add      r7, r3, #5               @ 0202BA10 057083e2
    lsl      r3, ip, #0x10            @ 0202BA14 0c38a0e1
    add      ip, r2, r1, lsl r7       @ 0202BA18 11c782e0
    lsl      r1, lr, #0x10            @ 0202BA1C 0e18a0e1
    lsr      r8, r3, #0x10            @ 0202BA20 2388a0e1
    ldr      r7, [pc, #0x150]         @ 0202BA24 50719fe5 | ptr 0x0211BFE0
    ldr      lr, [r5, #8]             @ 0202BA28 08e095e5
    lsr      r3, ip, #3               @ 0202BA2C ac31a0e1
    orr      ip, r3, lr, lsl #26      @ 0202BA30 0ecd83e1
    ldr      r2, [pc, #0x144]         @ 0202BA34 44219fe5 | ptr 0x0211C010
    lsr      lr, r1, #0x10            @ 0202BA38 21e8a0e1
    add      r1, r2, r8, lsl #4       @ 0202BA3C 081282e0
    add      r3, r7, r8, lsl #4       @ 0202BA40 083287e0
    ldr      r2, [r3, lr, lsl #2]     @ 0202BA44 0e2193e7
    orr      r3, ip, #0x40000000      @ 0202BA48 01318ce3
    orr      r2, r3, r2, lsl #20      @ 0202BA4C 022a83e1
    ldr      r1, [r1, lr, lsl #2]     @ 0202BA50 0e1191e7
    ldr      r3, [r5, #0x10]          @ 0202BA54 103095e5
    orr      r2, r2, r1, lsl #23      @ 0202BA58 812b82e1
    ldr      r1, [pc, #0x110]         @ 0202BA5C 10119fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    orr      r2, r2, r3, lsl #29      @ 0202BA60 832e82e1
    str      r2, [r1]                 @ 0202BA64 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r1, #0                   @ 0202BA68 0010a0e3
    str      r1, [r0]                 @ 0202BA6C 001080e5
loc_0202BA70:
    str      r1, [r0, #4]             @ 0202BA70 041080e5
    ldr      r2, [r0]                 @ 0202BA74 002090e5
    ldr      r1, [r0, #0x10]          @ 0202BA78 101090e5
    add      r1, r2, r1, lsl #12      @ 0202BA7C 011682e0
    str      r1, [r0, #8]             @ 0202BA80 081080e5
    ldr      r2, [r0, #4]             @ 0202BA84 042090e5
    ldr      r1, [r0, #0x14]          @ 0202BA88 141090e5
    add      r1, r2, r1, lsl #12      @ 0202BA8C 011682e0
    str      r1, [r0, #0xc]           @ 0202BA90 0c1080e5
    ldr      r1, [r6]                 @ 0202BA94 001096e5
    lsl      r2, r1, #2               @ 0202BA98 0121a0e1
    lsl      r1, r1, #3               @ 0202BA9C 8111a0e1
    lsr      ip, r2, #0x1f            @ 0202BAA0 a2cfa0e1
    lsrs     r3, r1, #0x1f            @ 0202BAA4 a13fb0e1
    beq      loc_0202BABC             @ 0202BAA8 0300000a
    ldr      r2, [r0]                 @ 0202BAAC 002090e5
    ldr      r1, [r0, #8]             @ 0202BAB0 081090e5
    str      r1, [r0]                 @ 0202BAB4 001080e5
    str      r2, [r0, #8]             @ 0202BAB8 082080e5
loc_0202BABC:
    cmp      ip, #0                   @ 0202BABC 00005ce3
    beq      loc_0202BAD4             @ 0202BAC0 0300000a
    ldr      r2, [r0, #4]             @ 0202BAC4 042090e5
    ldr      r1, [r0, #0xc]           @ 0202BAC8 0c1090e5
    str      r1, [r0, #4]             @ 0202BACC 041080e5
    str      r2, [r0, #0xc]           @ 0202BAD0 0c2080e5
loc_0202BAD4:
    ldr      r1, [pc, #0xa8]          @ 0202BAD4 a8109fe5
    ldr      r7, [r1]                 @ 0202BAD8 007091e5
    cmp      r7, #0                   @ 0202BADC 000057e3
    beq      loc_0202BAFC             @ 0202BAE0 0500000a
    str      r3, [sp]                 @ 0202BAE4 00308de5
    add      r1, r0, #4               @ 0202BAE8 041080e2
    add      r2, r0, #8               @ 0202BAEC 082080e2
    add      r3, r0, #0xc             @ 0202BAF0 0c3080e2
    str      ip, [sp, #4]             @ 0202BAF4 04c08de5
    blx      r7                       @ 0202BAF8 37ff2fe1
loc_0202BAFC:
    ldr      r0, [r6, #4]             @ 0202BAFC 040096e5
    ldr      r1, [r6]                 @ 0202BB00 001096e5
    lsl      r0, r0, #0x10            @ 0202BB04 0008a0e1
    lsr      r0, r0, #0x1c            @ 0202BB08 200ea0e1
    lsl      r3, r1, #0x12            @ 0202BB0C 0139a0e1
    ldr      r1, [r5, #0xc]           @ 0202BB10 0c1095e5
    lsl      r0, r0, #0x10            @ 0202BB14 0008a0e1
    ldr      r2, [pc, #0x68]          @ 0202BB18 68209fe5 | ptr 0x0211BFB8
    lsr      r3, r3, #0x1f            @ 0202BB1C a33fa0e1
    cmp      r1, #0                   @ 0202BB20 000051e3
    lsr      r0, r0, #0x10            @ 0202BB24 2008a0e1
    ldr      r1, [r2, r3, lsl #2]     @ 0202BB28 031192e7
    lslne    r0, r0, #9               @ 0202BB2C 8004a011
    bne      loc_0202BB40             @ 0202BB30 0200001a
    cmp      r1, #4                   @ 0202BB34 040051e3
    moveq    r0, #0                   @ 0202BB38 0000a003
    lslne    r0, r0, #5               @ 0202BB3C 8002a011
loc_0202BB40:
    cmp      r1, #2                   @ 0202BB40 020051e3
    moveq    r2, #1                   @ 0202BB44 0120a003
    movne    r2, #0                   @ 0202BB48 0020a013
    add      r1, r4, r0               @ 0202BB4C 001084e0
    rsb      r0, r2, #4               @ 0202BB50 040062e2
    lsr      r1, r1, r0               @ 0202BB54 3110a0e1
    ldr      r0, [pc, #0x2c]          @ 0202BB58 2c009fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r1, [r0]                 @ 0202BB5C 001080e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      sp, sp, #8               @ 0202BB60 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0202BB64 f081bde8
    .word    0xC000C000          @ 0202BB68
    .word    0x0211BF8C          @ 0202BB6C
    .word    0x0211BF74          @ 0202BB70
    .word    0x040004A8          @ 0202BB74 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x0211BFC0          @ 0202BB78
    .word    0x0211BFE0          @ 0202BB7C
    .word    0x0211C010          @ 0202BB80
    .word    0x02164188          @ 0202BB84
    .word    0x0211BFB8          @ 0202BB88
    .word    0x040004AC          @ 0202BB8C | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ thunk_0202BB90  [arm]  addr=0x0202BB90 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202BB90:
    .arm
    ldr      r1, [pc, #4]             @ 0202BB90 04109fe5
    str      r0, [r1, #8]             @ 0202BB94 080081e5
    bx       lr                       @ 0202BB98 1eff2fe1
    .word    0x02164188          @ 0202BB9C

@ ======================================================================
@ sub_0202BBA0  [arm]  addr=0x0202BBA0 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202BBA0:
    .arm
    ldr      r0, [pc, #8]             @ 0202BBA0 08009fe5
    mov      r1, #0                   @ 0202BBA4 0010a0e3
    str      r1, [r0, #4]             @ 0202BBA8 041080e5
    bx       lr                       @ 0202BBAC 1eff2fe1
    .word    0x02164188          @ 0202BBB0

@ ======================================================================
@ thunk_0202BBB4  [arm]  addr=0x0202BBB4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202BBB4:
    .arm
    ldr      r1, [pc, #4]             @ 0202BBB4 04109fe5 | ptr 0x0214C174
    str      r0, [r1]                 @ 0202BBB8 000081e5
    bx       lr                       @ 0202BBBC 1eff2fe1
    .word    0x0214C174          @ 0202BBC0

@ ======================================================================
@ thunk_0202BBC4  [arm]  addr=0x0202BBC4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202BBC4:
    .arm
    ldr      r0, [pc, #4]             @ 0202BBC4 04009fe5 | ptr 0x0214C174
    ldr      r0, [r0]                 @ 0202BBC8 000090e5
    bx       lr                       @ 0202BBCC 1eff2fe1
    .word    0x0214C174          @ 0202BBD0

@ ======================================================================
@ gx3d_0202BBD4  [arm]  addr=0x0202BBD4 size=0x250  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: gx3d_0202B928
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202BBD4:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0202BBD4 f0402de9
    sub      sp, sp, #0x1c            @ 0202BBD8 1cd04de2
    add      ip, sp, #4               @ 0202BBDC 04c08de2
    mov      r5, r1                   @ 0202BBE0 0150a0e1
    mov      r4, r2                   @ 0202BBE4 0240a0e1
    mov      r7, r3                   @ 0202BBE8 0370a0e1
    mov      r6, r0                   @ 0202BBEC 0060a0e1
    ldr      r1, [sp, #0x30]          @ 0202BBF0 30109de5
    ldr      r2, [sp, #0x34]          @ 0202BBF4 34209de5
    ldr      r3, [sp, #0x38]          @ 0202BBF8 38309de5
    mov      r0, r7                   @ 0202BBFC 0700a0e1
    str      ip, [sp]                 @ 0202BC00 00c08de5
    bl       gx3d_0202B928            @ 0202BC04 47ffffeb
    ldr      r2, [r7]                 @ 0202BC08 002097e5
    and      r1, r2, #0x300           @ 0202BC0C 031c02e2
    cmp      r1, #0x100               @ 0202BC10 010c51e3
    cmpne    r1, #0x300               @ 0202BC14 030c5113
    andne    r0, r2, #0x30000000      @ 0202BC18 03020212
    orrne    r1, r1, r0               @ 0202BC1C 00108111
    cmp      r1, #0x300               @ 0202BC20 030c51e3
    bne      loc_0202BC98             @ 0202BC24 1b00001a
    ldr      r0, [pc, #0x1d8]         @ 0202BC28 d8019fe5
    ldr      r3, [pc, #0x1d8]         @ 0202BC2C d8319fe5 | ptr 0x0211BF8C
    and      r2, r2, r0               @ 0202BC30 002002e0
    and      r0, r2, #0xc0000000      @ 0202BC34 030102e2
    and      r2, r2, #0xc000          @ 0202BC38 032902e2
    asr      ip, r2, #0xe             @ 0202BC3C 42c7a0e1
    lsr      lr, r0, #0x1e            @ 0202BC40 20efa0e1
    ldr      r1, [pc, #0x1c4]         @ 0202BC44 c4119fe5
    ldr      r2, [pc, #0x1c4]         @ 0202BC48 c4219fe5 | ptr 0x0211BF74
    ldr      r0, [r1, #8]             @ 0202BC4C 080091e5
    lsl      lr, lr, #1               @ 0202BC50 8ee0a0e1
    cmp      r0, #0                   @ 0202BC54 000050e3
    ldrne    r0, [r1, #4]             @ 0202BC58 04009115
    add      r3, r3, ip, lsl #3       @ 0202BC5C 8c3183e0
    add      r2, r2, ip, lsl #3       @ 0202BC60 8c2182e0
    ldrh     ip, [lr, r3]             @ 0202BC64 b3c09ee1
    ldrh     r3, [lr, r2]             @ 0202BC68 b2309ee1
    addne    r4, r0, r4, lsl #12      @ 0202BC6C 04468010
    add      r2, r6, ip, asr #1       @ 0202BC70 cc2086e0
    add      r0, r5, r3, asr #1       @ 0202BC74 c30085e0
    ldr      r1, [pc, #0x198]         @ 0202BC78 98119fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r2, r2, #0xc             @ 0202BC7C 0226a0e1
    str      r2, [r1]                 @ 0202BC80 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r0, #0xc             @ 0202BC84 0006a0e1
    lsleq    r4, r4, #0xc             @ 0202BC88 0446a001
    str      r0, [r1]                 @ 0202BC8C 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r4, [r1]                 @ 0202BC90 004081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    b        loc_0202BCC8             @ 0202BC94 0b0000ea
loc_0202BC98:
    ldr      r0, [pc, #0x170]         @ 0202BC98 70019fe5
    ldr      r1, [r0, #8]             @ 0202BC9C 081090e5
    cmp      r1, #0                   @ 0202BCA0 000051e3
    ldrne    r0, [r0, #4]             @ 0202BCA4 04009015
    ldr      r1, [pc, #0x168]         @ 0202BCA8 68119fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    addne    r2, r0, r4, lsl #12      @ 0202BCAC 04268010
    lsl      r0, r6, #0xc             @ 0202BCB0 0606a0e1
    str      r0, [r1]                 @ 0202BCB4 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r5, #0xc             @ 0202BCB8 0506a0e1
    lsleq    r2, r4, #0xc             @ 0202BCBC 0426a001
    str      r0, [r1]                 @ 0202BCC0 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r2, [r1]                 @ 0202BCC4 002081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
loc_0202BCC8:
    ldr      r0, [sp, #0x14]          @ 0202BCC8 14009de5
    ldr      r2, [sp, #0x18]          @ 0202BCCC 18209de5
    ldr      r1, [pc, #0x144]         @ 0202BCD0 44119fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r0, #0xc             @ 0202BCD4 0006a0e1
    str      r0, [r1]                 @ 0202BCD8 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    lsl      r0, r2, #0xc             @ 0202BCDC 0206a0e1
    str      r0, [r1]                 @ 0202BCE0 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #0x1000              @ 0202BCE4 010aa0e3
    str      r0, [r1]                 @ 0202BCE8 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #1                   @ 0202BCEC 0100a0e3
    str      r0, [r1, #0x94]          @ 0202BCF0 940081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r0, [sp, #0x10]          @ 0202BCF4 10009de5
    ldr      r3, [sp, #4]             @ 0202BCF8 04309de5
    lsl      r0, r0, #8               @ 0202BCFC 0004a0e1
    asr      r2, r0, #0x10            @ 0202BD00 4028a0e1
    lsl      r0, r3, #8               @ 0202BD04 0304a0e1
    lsl      r2, r2, #0x10            @ 0202BD08 0228a0e1
    asr      r4, r0, #0x10            @ 0202BD0C 4048a0e1
    lsr      r3, r2, #0x10            @ 0202BD10 2238a0e1
    lsl      r2, r4, #0x10            @ 0202BD14 0428a0e1
    lsl      r3, r3, #0x10            @ 0202BD18 0338a0e1
    orr      r2, r3, r2, lsr #16      @ 0202BD1C 222883e1
    mov      r0, #0x10000             @ 0202BD20 0108a0e3
    str      r2, [r1, #0x1c]          @ 0202BD24 1c2081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [r1, #0x24]          @ 0202BD28 240081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r2, [sp, #0x10]          @ 0202BD2C 10209de5
    ldr      r4, [sp, #0xc]           @ 0202BD30 0c409de5
    lsl      r2, r2, #8               @ 0202BD34 0224a0e1
    asr      r3, r2, #0x10            @ 0202BD38 4238a0e1
    lsl      r2, r4, #8               @ 0202BD3C 0424a0e1
    lsl      r3, r3, #0x10            @ 0202BD40 0338a0e1
    asr      r2, r2, #0x10            @ 0202BD44 4228a0e1
    lsr      r3, r3, #0x10            @ 0202BD48 2338a0e1
    lsl      r2, r2, #0x10            @ 0202BD4C 0228a0e1
    lsl      r3, r3, #0x10            @ 0202BD50 0338a0e1
    orr      r2, r3, r2, lsr #16      @ 0202BD54 222883e1
    str      r2, [r1, #0x1c]          @ 0202BD58 1c2081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    add      r0, r0, #0x40            @ 0202BD5C 400080e2
    str      r0, [r1, #0x24]          @ 0202BD60 240081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r0, [sp, #8]             @ 0202BD64 08009de5
    ldr      r3, [sp, #0xc]           @ 0202BD68 0c309de5
    lsl      r0, r0, #8               @ 0202BD6C 0004a0e1
    asr      r2, r0, #0x10            @ 0202BD70 4028a0e1
    lsl      r0, r3, #8               @ 0202BD74 0304a0e1
    lsl      r2, r2, #0x10            @ 0202BD78 0228a0e1
    asr      r0, r0, #0x10            @ 0202BD7C 4008a0e1
    lsr      r2, r2, #0x10            @ 0202BD80 2228a0e1
    lsl      r0, r0, #0x10            @ 0202BD84 0008a0e1
    lsl      r2, r2, #0x10            @ 0202BD88 0228a0e1
    orr      r0, r2, r0, lsr #16      @ 0202BD8C 200882e1
    str      r0, [r1, #0x1c]          @ 0202BD90 1c0081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #0x40                @ 0202BD94 4000a0e3
    str      r0, [r1, #0x24]          @ 0202BD98 240081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r0, [sp, #8]             @ 0202BD9C 08009de5
    ldr      r3, [sp, #4]             @ 0202BDA0 04309de5
    lsl      r0, r0, #8               @ 0202BDA4 0004a0e1
    asr      r2, r0, #0x10            @ 0202BDA8 4028a0e1
    lsl      r0, r3, #8               @ 0202BDAC 0304a0e1
    lsl      r2, r2, #0x10            @ 0202BDB0 0228a0e1
    asr      r0, r0, #0x10            @ 0202BDB4 4008a0e1
    lsr      r2, r2, #0x10            @ 0202BDB8 2228a0e1
    lsl      r0, r0, #0x10            @ 0202BDBC 0008a0e1
    lsl      r2, r2, #0x10            @ 0202BDC0 0228a0e1
    orr      r0, r2, r0, lsr #16      @ 0202BDC4 200882e1
    str      r0, [r1, #0x1c]          @ 0202BDC8 1c0081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #0                   @ 0202BDCC 0000a0e3
    str      r0, [r1, #0x24]          @ 0202BDD0 240081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r2, [pc, #0x34]          @ 0202BDD4 34209fe5
    str      r0, [r1, #0x98]          @ 0202BDD8 980081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r0, [r2, #8]             @ 0202BDDC 080092e5
    cmp      r0, #0                   @ 0202BDE0 000050e3
    addeq    sp, sp, #0x1c            @ 0202BDE4 1cd08d02
    popeq    {r4, r5, r6, r7, pc}     @ 0202BDE8 f080bd08
    ldr      r0, [pc, #0x2c]          @ 0202BDEC 2c009fe5 | ptr 0x0214C174
    ldr      r1, [r2, #4]             @ 0202BDF0 041092e5
    ldr      r0, [r0]                 @ 0202BDF4 000090e5
    add      r0, r1, r0               @ 0202BDF8 000081e0
    str      r0, [r2, #4]             @ 0202BDFC 040082e5
    add      sp, sp, #0x1c            @ 0202BE00 1cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 0202BE04 f080bde8
    .word    0xC000C000          @ 0202BE08
    .word    0x0211BF8C          @ 0202BE0C
    .word    0x02164188          @ 0202BE10
    .word    0x0211BF74          @ 0202BE14
    .word    0x04000470          @ 0202BE18 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x0400046C          @ 0202BE1C | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    .word    0x0214C174          @ 0202BE20

@ ======================================================================
@ sub_0202BE24  [arm]  addr=0x0202BE24 size=0x2C0  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202BE24:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0202BE24 f0412de9
    sub      sp, sp, #0x10            @ 0202BE28 10d04de2
    ldr      r4, [r1]                 @ 0202BE2C 004091e5
    ldr      r3, [pc, #0x290]         @ 0202BE30 90329fe5
    and      r3, r4, r3               @ 0202BE34 033004e0
    lsr      r3, r3, #0x10            @ 0202BE38 2338a0e1
    lsl      r3, r3, #0x10            @ 0202BE3C 0338a0e1
    asr      r3, r3, #0x10            @ 0202BE40 4338a0e1
    cmp      r3, #0xff                @ 0202BE44 ff0053e3
    orrgt    r3, r3, #0xff00          @ 0202BE48 ff3c83c3
    lslgt    r3, r3, #0x10            @ 0202BE4C 0338a0c1
    asrgt    r3, r3, #0x10            @ 0202BE50 4338a0c1
    lsl      r3, r3, #0xc             @ 0202BE54 0336a0e1
    str      r3, [sp, #8]             @ 0202BE58 08308de5
    ldr      r3, [r1]                 @ 0202BE5C 003091e5
    and      r3, r3, #0xff            @ 0202BE60 ff3003e2
    cmp      r3, #0x7f                @ 0202BE64 7f0053e3
    orrgt    r3, r3, #0xff00          @ 0202BE68 ff3c83c3
    lslgt    r3, r3, #0x10            @ 0202BE6C 0338a0c1
    asrgt    r3, r3, #0x10            @ 0202BE70 4338a0c1
    lsl      r3, r3, #0xc             @ 0202BE74 0336a0e1
    str      r3, [sp, #0xc]           @ 0202BE78 0c308de5
    ldr      r5, [r1]                 @ 0202BE7C 005091e5
    and      r4, r5, #0x300           @ 0202BE80 034c05e2
    cmp      r4, #0x100               @ 0202BE84 010c54e3
    cmpne    r4, #0x300               @ 0202BE88 030c5413
    andne    r3, r5, #0x30000000      @ 0202BE8C 03320512
    orrne    r4, r4, r3               @ 0202BE90 03408411
    cmp      r4, #0x300               @ 0202BE94 030c54e3
    bne      loc_0202BEE8             @ 0202BE98 1200001a
    ldr      r3, [pc, #0x228]         @ 0202BE9C 28329fe5
    ldr      r4, [pc, #0x228]         @ 0202BEA0 28429fe5 | ptr 0x0211BF8C
    and      r3, r5, r3               @ 0202BEA4 033005e0
    and      r5, r3, #0xc0000000      @ 0202BEA8 035103e2
    and      r3, r3, #0xc000          @ 0202BEAC 033903e2
    lsr      r6, r5, #0x1e            @ 0202BEB0 256fa0e1
    asr      r5, r3, #0xe             @ 0202BEB4 4357a0e1
    ldr      r3, [pc, #0x214]         @ 0202BEB8 14329fe5 | ptr 0x0211BF74
    lsl      r6, r6, #1               @ 0202BEBC 8660a0e1
    add      r4, r4, r5, lsl #3       @ 0202BEC0 854184e0
    add      r3, r3, r5, lsl #3       @ 0202BEC4 853183e0
    ldrh     r5, [r6, r4]             @ 0202BEC8 b45096e1
    ldr      r7, [sp, #8]             @ 0202BECC 08709de5
    ldrh     r3, [r6, r3]             @ 0202BED0 b33096e1
    ldr      r4, [sp, #0xc]           @ 0202BED4 0c409de5
    add      r5, r7, r5, lsl #11      @ 0202BED8 855587e0
    add      r3, r4, r3, lsl #11      @ 0202BEDC 833584e0
    str      r5, [sp, #8]             @ 0202BEE0 08508de5
    str      r3, [sp, #0xc]           @ 0202BEE4 0c308de5
loc_0202BEE8:
    ldr      r6, [r0, #8]             @ 0202BEE8 086090e5
    ldr      r4, [sp, #0xc]           @ 0202BEEC 0c409de5
    add      r3, sp, #8               @ 0202BEF0 08308de2
    smull    r4, r7, r6, r4           @ 0202BEF4 9644c7e0
    cmp      r3, r3                   @ 0202BEF8 030053e1
    addeq    r3, sp, #0               @ 0202BEFC 00308d02
    adds     r8, r4, #0x1000          @ 0202BF00 018a94e2
    ldr      r5, [r0]                 @ 0202BF04 005090e5
    ldr      r4, [sp, #8]             @ 0202BF08 08409de5
    adc      r6, r7, #0               @ 0202BF0C 0060a7e2
    smlal    r8, r6, r5, r4           @ 0202BF10 9584e6e0
    lsr      r4, r8, #0xc             @ 0202BF14 2846a0e1
    orr      r4, r4, r6, lsl #20      @ 0202BF18 064a84e1
    str      r4, [r3]                 @ 0202BF1C 004083e5
    ldr      r6, [r0, #0xc]           @ 0202BF20 0c6090e5
    ldr      r4, [sp, #0xc]           @ 0202BF24 0c409de5
    ldr      r5, [r0, #4]             @ 0202BF28 045090e5
    smull    r4, r7, r6, r4           @ 0202BF2C 9644c7e0
    adds     r8, r4, #0x1000          @ 0202BF30 018a94e2
    ldr      r4, [sp, #8]             @ 0202BF34 08409de5
    adc      r6, r7, #0               @ 0202BF38 0060a7e2
    smlal    r8, r6, r5, r4           @ 0202BF3C 9584e6e0
    lsr      r5, r8, #0xc             @ 0202BF40 2856a0e1
    add      r4, sp, #0               @ 0202BF44 00408de2
    orr      r5, r5, r6, lsl #20      @ 0202BF48 065a85e1
    str      r5, [r3, #4]             @ 0202BF4C 045083e5
    cmp      r3, r4                   @ 0202BF50 040053e1
    bne      loc_0202BF68             @ 0202BF54 0300001a
    ldr      r4, [sp]                 @ 0202BF58 00409de5
    ldr      r3, [sp, #4]             @ 0202BF5C 04309de5
    str      r4, [sp, #8]             @ 0202BF60 08408de5
    str      r3, [sp, #0xc]           @ 0202BF64 0c308de5
loc_0202BF68:
    ldr      r3, [pc, #0x168]         @ 0202BF68 68319fe5
    ldr      r3, [r3]                 @ 0202BF6C 003093e5
    ldr      r3, [r3, #4]             @ 0202BF70 043093e5
    cmp      r3, #0                   @ 0202BF74 000053e3
    beq      loc_0202BFB0             @ 0202BF78 0c00000a
    cmp      r3, #2                   @ 0202BF7C 020053e3
    moveq    r5, #0x300               @ 0202BF80 035ca003
    movne    r5, #0x100               @ 0202BF84 015ca013
    ldr      r4, [r1]                 @ 0202BF88 004091e5
    ldr      r3, [pc, #0x148]         @ 0202BF8C 48319fe5
    cmp      r5, #0x100               @ 0202BF90 010c55e3
    andeq    r3, r4, r3               @ 0202BF94 03300400
    orreq    r3, r3, r5               @ 0202BF98 05308301
    streq    r3, [r1]                 @ 0202BF9C 00308105
    beq      loc_0202BFB0             @ 0202BFA0 0200000a
    and      r3, r4, r3               @ 0202BFA4 033004e0
    orr      r3, r3, r5               @ 0202BFA8 053083e1
    str      r3, [r1]                 @ 0202BFAC 003081e5
loc_0202BFB0:
    ldr      r6, [r1]                 @ 0202BFB0 006091e5
    ldr      r5, [pc, #0x114]         @ 0202BFB4 14519fe5 | ptr 0x0211BF8C
    and      r4, r6, #0x300           @ 0202BFB8 034c06e2
    cmp      r4, #0x100               @ 0202BFBC 010c54e3
    cmpne    r4, #0x300               @ 0202BFC0 030c5413
    andne    r3, r6, #0x30000000      @ 0202BFC4 03320612
    orrne    r4, r4, r3               @ 0202BFC8 03408411
    ldr      r3, [pc, #0xf8]          @ 0202BFCC f8309fe5
    ldr      r8, [pc, #0xfc]          @ 0202BFD0 fc809fe5 | ptr 0x0211BF74
    and      r3, r6, r3               @ 0202BFD4 033006e0
    and      r6, r3, #0xc0000000      @ 0202BFD8 036103e2
    and      r3, r3, #0xc000          @ 0202BFDC 033903e2
    asr      lr, r3, #0xe             @ 0202BFE0 43e7a0e1
    lsr      r6, r6, #0x1e            @ 0202BFE4 266fa0e1
    lsl      r3, r6, #1               @ 0202BFE8 8630a0e1
    add      r5, r5, lr, lsl #3       @ 0202BFEC 8e5185e0
    ldrh     r5, [r3, r5]             @ 0202BFF0 b55093e1
    add      lr, r8, lr, lsl #3       @ 0202BFF4 8ee188e0
    ldrh     r3, [r3, lr]             @ 0202BFF8 be3093e1
    asr      ip, r5, #1               @ 0202BFFC c5c0a0e1
    lsl      r5, ip, #0xc             @ 0202C000 0c56a0e1
    ldr      r6, [r0]                 @ 0202C004 006090e5
    rsb      r7, r5, #0               @ 0202C008 007065e2
    mla      r7, r6, ip, r7           @ 0202C00C 967c27e0
    ldr      r6, [r0, #8]             @ 0202C010 086090e5
    asr      r3, r3, #1               @ 0202C014 c330a0e1
    mla      r7, r6, r3, r7           @ 0202C018 967327e0
    ldr      lr, [sp, #8]             @ 0202C01C 08e09de5
    cmp      r4, #0x300               @ 0202C020 030c54e3
    add      r6, lr, r7               @ 0202C024 07608ee0
    str      r6, [sp, #8]             @ 0202C028 08608de5
    lsl      lr, r3, #0xc             @ 0202C02C 03e6a0e1
    ldr      r6, [r0, #4]             @ 0202C030 046090e5
    rsb      r7, lr, #0               @ 0202C034 00706ee2
    mla      r7, r6, ip, r7           @ 0202C038 967c27e0
    ldr      r0, [r0, #0xc]           @ 0202C03C 0c0090e5
    ldr      r6, [sp, #0xc]           @ 0202C040 0c609de5
    mla      r3, r0, r3, r7           @ 0202C044 907323e0
    add      r0, r6, r3               @ 0202C048 030086e0
    str      r0, [sp, #0xc]           @ 0202C04C 0c008de5
    moveq    r0, #1                   @ 0202C050 0100a003
    movne    r0, #0                   @ 0202C054 0000a013
    cmp      r0, #0                   @ 0202C058 000050e3
    beq      loc_0202C078             @ 0202C05C 0500000a
    ldr      r3, [sp, #8]             @ 0202C060 08309de5
    ldr      r0, [sp, #0xc]           @ 0202C064 0c009de5
    sub      r3, r3, r5               @ 0202C068 053043e0
    sub      r0, r0, lr               @ 0202C06C 0e0040e0
    str      r3, [sp, #8]             @ 0202C070 08308de5
    str      r0, [sp, #0xc]           @ 0202C074 0c008de5
loc_0202C078:
    ldr      r4, [sp, #8]             @ 0202C078 08409de5
    ldr      r0, [r2]                 @ 0202C07C 000092e5
    ldr      r3, [sp, #0xc]           @ 0202C080 0c309de5
    add      r4, r4, r0               @ 0202C084 004084e0
    str      r4, [sp, #8]             @ 0202C088 08408de5
    ldr      r0, [r2, #4]             @ 0202C08C 040092e5
    asr      r4, r4, #0xc             @ 0202C090 4446a0e1
    add      r0, r3, r0               @ 0202C094 000083e0
    str      r0, [sp, #0xc]           @ 0202C098 0c008de5
    asr      r2, r0, #0xc             @ 0202C09C 4026a0e1
    ldr      r3, [r1]                 @ 0202C0A0 003091e5
    ldr      r0, [pc, #0x34]          @ 0202C0A4 34009fe5
    and      r2, r2, #0xff            @ 0202C0A8 ff2002e2
    and      r0, r3, r0               @ 0202C0AC 000003e0
    lsl      r3, r4, #0x17            @ 0202C0B0 843ba0e1
    orr      r0, r0, r2               @ 0202C0B4 020080e1
    orr      r0, r0, r3, lsr #7       @ 0202C0B8 a30380e1
    str      r0, [r1]                 @ 0202C0BC 000081e5
    add      sp, sp, #0x10            @ 0202C0C0 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0202C0C4 f081bde8
    .word    0x01FF0000          @ 0202C0C8
    .word    0xC000C000          @ 0202C0CC
    .word    0x0211BF8C          @ 0202C0D0
    .word    0x0211BF74          @ 0202C0D4
    .word    0x021641A4          @ 0202C0D8
    .word    0xC1FFFCFF          @ 0202C0DC
    .word    0xFE00FF00          @ 0202C0E0

@ ======================================================================
@ sub_0202C0E4  [arm]  addr=0x0202C0E4 size=0x41C  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202BE24, sub_0202C8EC, sub_0202C900
@   - Called from 0 known site(s)
@ ======================================================================
sub_0202C0E4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202C0E4 f84f2de9
    sub      sp, sp, #0x40            @ 0202C0E8 40d04de2
    ldr      r2, [pc, #0x3f0]         @ 0202C0EC f0239fe5
    mov      r6, r0                   @ 0202C0F0 0060a0e1
    ldr      r4, [r2]                 @ 0202C0F4 004092e5
    ldr      r0, [pc, #0x3e4]         @ 0202C0F8 e4039fe5
    ldr      r5, [r4, #0x2c]          @ 0202C0FC 2c5094e5
    mov      fp, r1                   @ 0202C100 01b0a0e1
    cmp      r5, #0                   @ 0202C104 000055e3
    ldreq    r5, [pc, #0x3d8]         @ 0202C108 d8539f05 | ptr 0x0211C048
    ldr      r2, [r0]                 @ 0202C10C 002090e5
    ldr      r3, [r5, #0x10]          @ 0202C110 103095e5
    str      r3, [sp, #0x18]          @ 0202C114 18308de5
    ldr      r1, [r5, #0x14]          @ 0202C118 141095e5
    str      r1, [sp, #0x1c]          @ 0202C11C 1c108de5
    ldr      r0, [r6]                 @ 0202C120 000096e5
    sub      r0, r3, r0               @ 0202C124 000043e0
    str      r0, [sp, #0x18]          @ 0202C128 18008de5
    ldr      r0, [r6, #4]             @ 0202C12C 040096e5
    sub      r0, r1, r0               @ 0202C130 000041e0
    str      r0, [sp, #0x1c]          @ 0202C134 1c008de5
    ldr      r1, [r2, #0x24]          @ 0202C138 241092e5
    ldr      r0, [r2, #0x10]          @ 0202C13C 100092e5
    cmp      r1, #0                   @ 0202C140 000051e3
    str      r0, [sp, #0xc]           @ 0202C144 0c008de5
    bne      loc_0202C160             @ 0202C148 0400001a
    ldr      r0, [r2, #0x28]          @ 0202C14C 280092e5
    cmp      r0, #0                   @ 0202C150 000050e3
    movne    r0, #1                   @ 0202C154 0100a013
    strne    r0, [sp]                 @ 0202C158 00008d15
    bne      loc_0202C168             @ 0202C15C 0100001a
loc_0202C160:
    mov      r0, #0                   @ 0202C160 0000a0e3
    str      r0, [sp]                 @ 0202C164 00008de5
loc_0202C168:
    ldrh     r0, [fp]                 @ 0202C168 b000dbe1
    mov      r8, #0                   @ 0202C16C 0080a0e3
    cmp      r0, #0                   @ 0202C170 000050e3
    addls    sp, sp, #0x40            @ 0202C174 40d08d92
    popls    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202C178 f88fbd98
    mov      r0, #0x400               @ 0202C17C 010ba0e3
    str      r0, [sp, #0x10]          @ 0202C180 10008de5
    ldr      r0, [pc, #0x360]         @ 0202C184 60039fe5
    ldr      r7, [pc, #0x354]         @ 0202C188 54739fe5
    add      r0, r0, #1               @ 0202C18C 010080e2
    str      r0, [sp, #0x14]          @ 0202C190 14008de5
    ldr      r0, [sp, #0x10]          @ 0202C194 10009de5
    rsb      r0, r0, #0               @ 0202C198 000060e2
    str      r0, [sp, #0x10]          @ 0202C19C 10008de5
loc_0202C1A0:
    mov      r0, #6                   @ 0202C1A0 0600a0e3
    mul      r1, r8, r0               @ 0202C1A4 980001e0
    ldr      r2, [r7]                 @ 0202C1A8 002097e5
    mov      r0, #1                   @ 0202C1AC 0100a0e3
    str      r0, [r2, #0x30]          @ 0202C1B0 300082e5
    ldr      r0, [fp, #4]             @ 0202C1B4 04009be5
    add      r2, r0, r1               @ 0202C1B8 012080e0
    ldrh     r0, [r0, r1]             @ 0202C1BC b10090e1
    strh     r0, [r4, #0x38]          @ 0202C1C0 b803c4e1
    ldrh     r0, [r2, #2]             @ 0202C1C4 b200d2e1
    strh     r0, [r4, #0x3a]          @ 0202C1C8 ba03c4e1
    ldrh     r0, [r2, #4]             @ 0202C1CC b400d2e1
    strh     r0, [r4, #0x3c]          @ 0202C1D0 bc03c4e1
    ldr      r3, [r6, #0x20]          @ 0202C1D4 203096e5
    cmp      r3, #0                   @ 0202C1D8 000053e3
    beq      loc_0202C1F0             @ 0202C1DC 0300000a
    ldr      r0, [r7]                 @ 0202C1E0 000097e5
    mov      r1, fp                   @ 0202C1E4 0b10a0e1
    mov      r2, r8                   @ 0202C1E8 0820a0e1
    blx      r3                       @ 0202C1EC 33ff2fe1
loc_0202C1F0:
    ldr      r0, [r7]                 @ 0202C1F0 000097e5
    ldr      r0, [r0, #0x30]          @ 0202C1F4 300090e5
    cmp      r0, #0                   @ 0202C1F8 000050e3
    beq      loc_0202C4C4             @ 0202C1FC b000000a
    ldr      r0, [sp]                 @ 0202C200 00009de5
    ldr      r1, [r4, #0x3c]          @ 0202C204 3c1094e5
    cmp      r0, #0                   @ 0202C208 000050e3
    ldr      r0, [sp, #0x10]          @ 0202C20C 10009de5
    and      r2, r1, r0               @ 0202C210 002001e0
    ldr      r0, [sp, #0xc]           @ 0202C214 0c009de5
    lsl      r1, r1, #0x16            @ 0202C218 011ba0e1
    add      r1, r0, r1, lsr #22      @ 0202C21C 211b80e0
    ldr      r0, [sp, #0x10]          @ 0202C220 10009de5
    and      r0, r1, r0, lsr #22      @ 0202C224 200b01e0
    orr      r0, r2, r0               @ 0202C228 000082e1
    str      r0, [r4, #0x3c]          @ 0202C22C 3c0084e5
    beq      loc_0202C334             @ 0202C230 3f00000a
    ldr      r0, [r4, #0x38]          @ 0202C234 380094e5
    ldr      lr, [r7]                 @ 0202C238 00e097e5
    lsl      r1, r0, #2               @ 0202C23C 0011a0e1
    lsl      r0, r0, #3               @ 0202C240 8001a0e1
    lsr      r1, r1, #0x1f            @ 0202C244 a11fa0e1
    lsr      r0, r0, #0x1f            @ 0202C248 a00fa0e1
    orr      sl, r0, r1, lsl #1       @ 0202C24C 81a080e1
    ldr      sb, [lr, #0x28]          @ 0202C250 28909ee5
    ldr      r1, [r6, #0x14]          @ 0202C254 141096e5
    add      r0, sb, sl, lsl #2       @ 0202C258 0a0189e0
    add      r0, r0, r1, lsl #1       @ 0202C25C 810080e0
    ldrh     r1, [r0, #0xe]           @ 0202C260 be10d0e1
    ldr      r0, [sp, #0x14]          @ 0202C264 14009de5
    str      r1, [sp, #8]             @ 0202C268 08108de5
    cmp      r1, r0                   @ 0202C26C 000051e1
    bne      loc_0202C300             @ 0202C270 2200001a
    cmp      sl, #0                   @ 0202C274 00005ae3
    bne      loc_0202C290             @ 0202C278 0400001a
    ldr      r1, [lr, #0x20]          @ 0202C27C 20109ee5
    mov      r0, sb                   @ 0202C280 0900a0e1
    blx      r1                       @ 0202C284 31ff2fe1
    str      r0, [sp, #8]             @ 0202C288 08008de5
    b        loc_0202C2EC             @ 0202C28C 160000ea
loc_0202C290:
    add      ip, sp, #0x20            @ 0202C290 20c08de2
    ldm      sb, {r0, r1, r2, r3}     @ 0202C294 0f0099e8
    stm      ip, {r0, r1, r2, r3}     @ 0202C298 0f008ce8
    tst      sl, #1                   @ 0202C29C 01001ae3
    beq      loc_0202C2BC             @ 0202C2A0 0500000a
    ldr      r1, [sp, #0x20]          @ 0202C2A4 20109de5
    ldr      r0, [sp, #0x24]          @ 0202C2A8 24009de5
    rsb      r1, r1, #0               @ 0202C2AC 001061e2
    str      r1, [sp, #0x20]          @ 0202C2B0 20108de5
    rsb      r0, r0, #0               @ 0202C2B4 000060e2
    str      r0, [sp, #0x24]          @ 0202C2B8 24008de5
loc_0202C2BC:
    tst      sl, #2                   @ 0202C2BC 02001ae3
    beq      loc_0202C2DC             @ 0202C2C0 0500000a
    ldr      r1, [sp, #0x28]          @ 0202C2C4 28109de5
    ldr      r0, [sp, #0x2c]          @ 0202C2C8 2c009de5
    rsb      r1, r1, #0               @ 0202C2CC 001061e2
    str      r1, [sp, #0x28]          @ 0202C2D0 28108de5
    rsb      r0, r0, #0               @ 0202C2D4 000060e2
    str      r0, [sp, #0x2c]          @ 0202C2D8 2c008de5
loc_0202C2DC:
    ldr      r1, [lr, #0x20]          @ 0202C2DC 20109ee5
    add      r0, sp, #0x20            @ 0202C2E0 20008de2
    blx      r1                       @ 0202C2E4 31ff2fe1
    str      r0, [sp, #8]             @ 0202C2E8 08008de5
loc_0202C2EC:
    ldr      r1, [r6, #0x14]          @ 0202C2EC 141096e5
    add      r0, sb, sl, lsl #2       @ 0202C2F0 0a0189e0
    add      r1, r0, r1, lsl #1       @ 0202C2F4 811080e0
    ldr      r0, [sp, #8]             @ 0202C2F8 08009de5
    strh     r0, [r1, #0xe]           @ 0202C2FC be00c1e1
loc_0202C300:
    ldr      r1, [r5]                 @ 0202C300 001095e5
    add      r0, sp, #0x30            @ 0202C304 30008de2
    str      r1, [sp, #0x30]          @ 0202C308 30108de5
    ldr      r2, [r5, #4]             @ 0202C30C 042095e5
    add      r1, r4, #0x38            @ 0202C310 381084e2
    str      r2, [sp, #0x34]          @ 0202C314 34208de5
    ldr      r3, [r5, #8]             @ 0202C318 083095e5
    add      r2, sp, #0x18            @ 0202C31C 18208de2
    str      r3, [sp, #0x38]          @ 0202C320 38308de5
    ldr      r3, [r5, #0xc]           @ 0202C324 0c3095e5
    str      r3, [sp, #0x3c]          @ 0202C328 3c308de5
    bl       sub_0202BE24             @ 0202C32C bcfeffeb
    b        loc_0202C484             @ 0202C330 530000ea
loc_0202C334:
    ldr      r0, [pc, #0x1b0]         @ 0202C334 b0019fe5
    str      r0, [sp, #8]             @ 0202C338 08008de5
    ldr      r0, [r7]                 @ 0202C33C 000097e5
    ldr      r1, [r0, #0x24]          @ 0202C340 241090e5
    cmp      r1, #0                   @ 0202C344 000051e3
    beq      loc_0202C43C             @ 0202C348 3b00000a
    ldr      r2, [r4, #0x38]          @ 0202C34C 382094e5
    ldr      r1, [pc, #0x198]         @ 0202C350 98119fe5
    lsl      sl, r2, #3               @ 0202C354 82a1a0e1
    and      sb, r2, r1               @ 0202C358 019002e0
    bl       sub_0202C8EC             @ 0202C35C 620100eb
    eor      r0, r0, sl, lsr #31      @ 0202C360 aa0f20e0
    ldr      r1, [r4, #0x38]          @ 0202C364 381094e5
    str      r0, [sp, #4]             @ 0202C368 04008de5
    ldr      r0, [r7]                 @ 0202C36C 000097e5
    lsl      sl, r1, #2               @ 0202C370 01a1a0e1
    bl       sub_0202C900             @ 0202C374 610100eb
    eor      r2, r0, sl, lsr #31      @ 0202C378 aa2f20e0
    ldr      r0, [r4, #0x38]          @ 0202C37C 380094e5
    bic      r1, r0, #0x10000000      @ 0202C380 0112c0e3
    ldr      r0, [sp, #4]             @ 0202C384 04009de5
    orr      r0, r1, r0, lsl #28      @ 0202C388 000e81e1
    bic      r0, r0, #0x20000000      @ 0202C38C 0202c0e3
    orr      r0, r0, r2, lsl #29      @ 0202C390 820e80e1
    str      r0, [r4, #0x38]          @ 0202C394 380084e5
    ldr      r0, [r7]                 @ 0202C398 000097e5
    bl       sub_0202C8EC             @ 0202C39C 520100eb
    cmp      r0, #0                   @ 0202C3A0 000050e3
    beq      loc_0202C3EC             @ 0202C3A4 1000000a
    and      r1, sb, #0xc000          @ 0202C3A8 031909e2
    asr      r2, r1, #0xe             @ 0202C3AC 4127a0e1
    ldr      r1, [pc, #0x13c]         @ 0202C3B0 3c119fe5 | ptr 0x0211BF8C
    and      r3, sb, #0xc0000000      @ 0202C3B4 033109e2
    lsr      r3, r3, #0x1e            @ 0202C3B8 233fa0e1
    add      r2, r1, r2, lsl #3       @ 0202C3BC 822181e0
    lsl      r3, r3, #1               @ 0202C3C0 8330a0e1
    ldr      r0, [r4, #0x38]          @ 0202C3C4 380094e5
    ldr      r1, [pc, #0x128]         @ 0202C3C8 28119fe5
    ldrh     r2, [r3, r2]             @ 0202C3CC b22093e1
    and      r1, r0, r1               @ 0202C3D0 011000e0
    lsl      r0, r0, #7               @ 0202C3D4 8003a0e1
    add      r0, r2, r0, lsr #23      @ 0202C3D8 a00b82e0
    rsb      r0, r0, #0               @ 0202C3DC 000060e2
    lsl      r0, r0, #0x17            @ 0202C3E0 800ba0e1
    orr      r0, r1, r0, lsr #7       @ 0202C3E4 a00381e1
    str      r0, [r4, #0x38]          @ 0202C3E8 380084e5
loc_0202C3EC:
    ldr      r0, [r7]                 @ 0202C3EC 000097e5
    bl       sub_0202C900             @ 0202C3F0 420100eb
    cmp      r0, #0                   @ 0202C3F4 000050e3
    beq      loc_0202C43C             @ 0202C3F8 0f00000a
    and      r1, sb, #0xc000          @ 0202C3FC 031909e2
    asr      r3, r1, #0xe             @ 0202C400 4137a0e1
    and      r1, sb, #0xc0000000      @ 0202C404 031109e2
    lsr      r1, r1, #0x1e            @ 0202C408 211fa0e1
    lsl      r2, r1, #1               @ 0202C40C 8120a0e1
    ldr      r1, [pc, #0xe4]          @ 0202C410 e4109fe5 | ptr 0x0211BF74
    ldr      r0, [r4, #0x38]          @ 0202C414 380094e5
    add      r1, r1, r3, lsl #3       @ 0202C418 831181e0
    ldrh     r1, [r2, r1]             @ 0202C41C b11092e1
    bic      r2, r0, #0xff            @ 0202C420 ff20c0e3
    lsl      r0, r0, #0x18            @ 0202C424 000ca0e1
    add      r0, r1, r0, lsr #24      @ 0202C428 200c81e0
    rsb      r0, r0, #0               @ 0202C42C 000060e2
    and      r0, r0, #0xff            @ 0202C430 ff0000e2
    orr      r0, r2, r0               @ 0202C434 000082e1
    str      r0, [r4, #0x38]          @ 0202C438 380084e5
loc_0202C43C:
    ldr      r2, [r4, #0x38]          @ 0202C43C 382094e5
    ldr      r0, [pc, #0xb0]          @ 0202C440 b0009fe5
    ldr      r1, [sp, #0x18]          @ 0202C444 18109de5
    and      r3, r2, r0               @ 0202C448 003002e0
    lsl      r2, r2, #7               @ 0202C44C 8223a0e1
    asr      r0, r1, #0xc             @ 0202C450 4106a0e1
    add      r0, r0, r2, lsr #23      @ 0202C454 a20b80e0
    lsl      r0, r0, #0x17            @ 0202C458 800ba0e1
    orr      r0, r3, r0, lsr #7       @ 0202C45C a00383e1
    str      r0, [r4, #0x38]          @ 0202C460 380084e5
    bic      r2, r0, #0xff            @ 0202C464 ff20c0e3
    lsl      r1, r0, #0x18            @ 0202C468 001ca0e1
    ldr      r0, [sp, #0x1c]          @ 0202C46C 1c009de5
    asr      r0, r0, #0xc             @ 0202C470 4006a0e1
    add      r0, r0, r1, lsr #24      @ 0202C474 210c80e0
    and      r0, r0, #0xff            @ 0202C478 ff0000e2
    orr      r0, r2, r0               @ 0202C47C 000082e1
    str      r0, [r4, #0x38]          @ 0202C480 380084e5
loc_0202C484:
    ldr      r3, [r7]                 @ 0202C484 003097e5
    ldr      r1, [sp, #8]             @ 0202C488 08109de5
    ldr      r3, [r3, #0x1c]          @ 0202C48C 1c3093e5
    add      r0, r4, #0x38            @ 0202C490 380084e2
    mov      r2, #0                   @ 0202C494 0020a0e3
    blx      r3                       @ 0202C498 33ff2fe1
    cmp      r0, #1                   @ 0202C49C 010050e3
    addne    sp, sp, #0x40            @ 0202C4A0 40d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202C4A4 f88fbd18
    ldr      r3, [r6, #0x24]          @ 0202C4A8 243096e5
    cmp      r3, #0                   @ 0202C4AC 000053e3
    beq      loc_0202C4C4             @ 0202C4B0 0300000a
    ldr      r0, [r7]                 @ 0202C4B4 000097e5
    mov      r1, fp                   @ 0202C4B8 0b10a0e1
    mov      r2, r8                   @ 0202C4BC 0820a0e1
    blx      r3                       @ 0202C4C0 33ff2fe1
loc_0202C4C4:
    add      r0, r8, #1               @ 0202C4C4 010088e2
    lsl      r0, r0, #0x10            @ 0202C4C8 0008a0e1
    lsr      r8, r0, #0x10            @ 0202C4CC 2088a0e1
    ldrh     r1, [fp]                 @ 0202C4D0 b010dbe1
    cmp      r1, r0, lsr #16          @ 0202C4D4 200851e1
    bhi      loc_0202C1A0             @ 0202C4D8 30ffff8a
    add      sp, sp, #0x40            @ 0202C4DC 40d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0202C4E0 f88fbde8
    .word    0x021641A4          @ 0202C4E4
    .word    0x0211C048          @ 0202C4E8
    .word    0x0000FFFE          @ 0202C4EC
    .word    0xC000C000          @ 0202C4F0
    .word    0x0211BF8C          @ 0202C4F4
    .word    0xFE00FFFF          @ 0202C4F8
    .word    0x0211BF74          @ 0202C4FC

@ ======================================================================
@ gx3d_0202C500  [arm]  addr=0x0202C500 size=0x23C  category=gx3d (inferred)
@   - General logic (not yet identified)
@   - Calls: gx3d_02001C54, sub_0202C8EC, sub_0202C900, gx3d_0202BBD4
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202C500:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0202C500 f8412de9
    sub      sp, sp, #0xc             @ 0202C504 0cd04de2
    ldr      r1, [pc, #0x21c]         @ 0202C508 1c129fe5
    mov      r7, r0                   @ 0202C50C 0070a0e1
    ldr      r0, [r1]                 @ 0202C510 000091e5
    add      r0, r0, #0x40            @ 0202C514 400080e2
    bl       gx3d_02001C54            @ 0202C518 cd55ffeb
    ldr      r0, [pc, #0x208]         @ 0202C51C 08029fe5
    ldr      r0, [r0]                 @ 0202C520 000090e5
    ldr      r1, [r0, #0x24]          @ 0202C524 241090e5
    cmp      r1, #0                   @ 0202C528 000051e3
    beq      loc_0202C6BC             @ 0202C52C 6200000a
    ldr      r2, [r7]                 @ 0202C530 002097e5
    ldr      r1, [pc, #0x1f4]         @ 0202C534 f4119fe5
    and      r4, r2, r1               @ 0202C538 014002e0
    bl       sub_0202C8EC             @ 0202C53C ea0000eb
    cmp      r0, #0                   @ 0202C540 000050e3
    ldr      r0, [r7]                 @ 0202C544 000097e5
    lsl      r0, r0, #7               @ 0202C548 8003a0e1
    beq      loc_0202C590             @ 0202C54C 0f00000a
    lsr      r5, r0, #0x17            @ 0202C550 a05ba0e1
    cmp      r5, #0xff                @ 0202C554 ff0055e3
    orrgt    r0, r5, #0xff00          @ 0202C558 ff0c85c3
    lslgt    r0, r0, #0x10            @ 0202C55C 0008a0c1
    asrgt    r5, r0, #0x10            @ 0202C560 4058a0c1
    and      r1, r4, #0xc000          @ 0202C564 031904e2
    and      r0, r4, #0xc0000000      @ 0202C568 030104e2
    ldr      r2, [pc, #0x1c0]         @ 0202C56C c0219fe5 | ptr 0x0211BF8C
    lsr      r0, r0, #0x1e            @ 0202C570 200fa0e1
    asr      r3, r1, #0xe             @ 0202C574 4137a0e1
    lsl      r1, r0, #1               @ 0202C578 8010a0e1
    add      r0, r2, r3, lsl #3       @ 0202C57C 830182e0
    ldrh     r0, [r1, r0]             @ 0202C580 b00091e1
    add      r0, r5, r0               @ 0202C584 000085e0
    rsb      r0, r0, #0               @ 0202C588 000060e2
    b        loc_0202C5A4             @ 0202C58C 040000ea
loc_0202C590:
    lsr      r0, r0, #0x17            @ 0202C590 a00ba0e1
    cmp      r0, #0xff                @ 0202C594 ff0050e3
    orrgt    r0, r0, #0xff00          @ 0202C598 ff0c80c3
    lslgt    r0, r0, #0x10            @ 0202C59C 0008a0c1
    asrgt    r0, r0, #0x10            @ 0202C5A0 4008a0c1
loc_0202C5A4:
    lsl      r0, r0, #0x10            @ 0202C5A4 0008a0e1
    lsr      r1, r0, #0x10            @ 0202C5A8 2018a0e1
    ldr      r0, [pc, #0x178]         @ 0202C5AC 78019fe5
    lsl      r1, r1, #0x10            @ 0202C5B0 0118a0e1
    ldr      r0, [r0]                 @ 0202C5B4 000090e5
    asr      r5, r1, #0x10            @ 0202C5B8 4158a0e1
    bl       sub_0202C900             @ 0202C5BC cf0000eb
    cmp      r0, #0                   @ 0202C5C0 000050e3
    ldr      r0, [r7]                 @ 0202C5C4 000097e5
    lsl      r0, r0, #0x18            @ 0202C5C8 000ca0e1
    beq      loc_0202C610             @ 0202C5CC 0f00000a
    lsr      r6, r0, #0x18            @ 0202C5D0 206ca0e1
    cmp      r6, #0x7f                @ 0202C5D4 7f0056e3
    orrgt    r0, r6, #0xff00          @ 0202C5D8 ff0c86c3
    lslgt    r0, r0, #0x10            @ 0202C5DC 0008a0c1
    asrgt    r6, r0, #0x10            @ 0202C5E0 4068a0c1
    and      r1, r4, #0xc000          @ 0202C5E4 031904e2
    and      r0, r4, #0xc0000000      @ 0202C5E8 030104e2
    ldr      r2, [pc, #0x144]         @ 0202C5EC 44219fe5 | ptr 0x0211BF74
    lsr      r0, r0, #0x1e            @ 0202C5F0 200fa0e1
    asr      r3, r1, #0xe             @ 0202C5F4 4137a0e1
    lsl      r1, r0, #1               @ 0202C5F8 8010a0e1
    add      r0, r2, r3, lsl #3       @ 0202C5FC 830182e0
    ldrh     r0, [r1, r0]             @ 0202C600 b00091e1
    add      r0, r6, r0               @ 0202C604 000086e0
    rsb      r0, r0, #0               @ 0202C608 000060e2
    b        loc_0202C624             @ 0202C60C 040000ea
loc_0202C610:
    lsr      r0, r0, #0x18            @ 0202C610 200ca0e1
    cmp      r0, #0x7f                @ 0202C614 7f0050e3
    orrgt    r0, r0, #0xff00          @ 0202C618 ff0c80c3
    lslgt    r0, r0, #0x10            @ 0202C61C 0008a0c1
    asrgt    r0, r0, #0x10            @ 0202C620 4008a0c1
loc_0202C624:
    lsl      r0, r0, #0x10            @ 0202C624 0008a0e1
    lsr      r4, r0, #0x10            @ 0202C628 2048a0e1
    ldr      r0, [pc, #0xf8]          @ 0202C62C f8009fe5
    ldr      r1, [r7]                 @ 0202C630 001097e5
    ldr      r0, [r0]                 @ 0202C634 000090e5
    lsl      r6, r1, #3               @ 0202C638 8161a0e1
    bl       sub_0202C8EC             @ 0202C63C aa0000eb
    ldr      r2, [r7]                 @ 0202C640 002097e5
    ldr      r1, [pc, #0xe0]          @ 0202C644 e0109fe5
    eor      r6, r0, r6, lsr #31      @ 0202C648 a66f20e0
    ldr      r0, [r1]                 @ 0202C64C 000091e5
    lsl      r8, r2, #2               @ 0202C650 0281a0e1
    bl       sub_0202C900             @ 0202C654 a90000eb
    ldr      r1, [r7]                 @ 0202C658 001097e5
    eor      r3, r0, r8, lsr #31      @ 0202C65C a83f20e0
    bic      r2, r1, #0x10000000      @ 0202C660 0122c1e3
    orr      r2, r2, r6, lsl #28      @ 0202C664 062e82e1
    bic      r2, r2, #0x20000000      @ 0202C668 0222c2e3
    lsl      r1, r4, #0x10            @ 0202C66C 0418a0e1
    orr      r3, r2, r3, lsl #29      @ 0202C670 833e82e1
    str      r2, [r7]                 @ 0202C674 002087e5
    str      r3, [r7]                 @ 0202C678 003087e5
    ldr      r2, [pc, #0xa8]          @ 0202C67C a8209fe5
    mov      r0, r5                   @ 0202C680 0500a0e1
    ldr      r5, [r2]                 @ 0202C684 005092e5
    asr      r1, r1, #0x10            @ 0202C688 4118a0e1
    ldr      r4, [r5, #8]             @ 0202C68C 084095e5
    mov      r3, r7                   @ 0202C690 0730a0e1
    add      r4, r4, #0xc             @ 0202C694 0c4084e2
    str      r4, [sp]                 @ 0202C698 00408de5
    ldr      r4, [r5, #0x14]          @ 0202C69C 144095e5
    mvn      r2, #0                   @ 0202C6A0 0020e0e3
    str      r4, [sp, #4]             @ 0202C6A4 04408de5
    ldr      r4, [r5, #0x18]          @ 0202C6A8 184095e5
    str      r4, [sp, #8]             @ 0202C6AC 08408de5
    bl       gx3d_0202BBD4            @ 0202C6B0 47fdffeb
    add      sp, sp, #0xc             @ 0202C6B4 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0202C6B8 f881bde8
loc_0202C6BC:
    ldr      r2, [pc, #0x68]          @ 0202C6BC 68209fe5
    ldr      r0, [r7]                 @ 0202C6C0 000097e5
    ldr      r5, [r2]                 @ 0202C6C4 005092e5
    lsl      r0, r0, #7               @ 0202C6C8 8003a0e1
    ldr      r1, [r7]                 @ 0202C6CC 001097e5
    ldr      r4, [r5, #8]             @ 0202C6D0 084095e5
    lsr      r0, r0, #0x17            @ 0202C6D4 a00ba0e1
    cmp      r0, #0xff                @ 0202C6D8 ff0050e3
    orrgt    r0, r0, #0xff00          @ 0202C6DC ff0c80c3
    lsl      r1, r1, #0x18            @ 0202C6E0 011ca0e1
    add      r4, r4, #0xc             @ 0202C6E4 0c4084e2
    lslgt    r0, r0, #0x10            @ 0202C6E8 0008a0c1
    str      r4, [sp]                 @ 0202C6EC 00408de5
    ldr      r4, [r5, #0x14]          @ 0202C6F0 144095e5
    lsr      r1, r1, #0x18            @ 0202C6F4 211ca0e1
    asrgt    r0, r0, #0x10            @ 0202C6F8 4008a0c1
    cmp      r1, #0x7f                @ 0202C6FC 7f0051e3
    orrgt    r1, r1, #0xff00          @ 0202C700 ff1c81c3
    lslgt    r1, r1, #0x10            @ 0202C704 0118a0c1
    str      r4, [sp, #4]             @ 0202C708 04408de5
    ldr      r4, [r5, #0x18]          @ 0202C70C 184095e5
    asrgt    r1, r1, #0x10            @ 0202C710 4118a0c1
    mov      r3, r7                   @ 0202C714 0730a0e1
    mvn      r2, #0                   @ 0202C718 0020e0e3
    str      r4, [sp, #8]             @ 0202C71C 08408de5
    bl       gx3d_0202BBD4            @ 0202C720 2bfdffeb
    add      sp, sp, #0xc             @ 0202C724 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0202C728 f881bde8
    .word    0x021641A4          @ 0202C72C
    .word    0xC000C000          @ 0202C730
    .word    0x0211BF8C          @ 0202C734
    .word    0x0211BF74          @ 0202C738

@ ======================================================================
@ gx3d_0202C73C  [arm]  addr=0x0202C73C size=0xC8  category=gx3d (inferred)
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: gx3d_0202C500
@   - Called from 0 known site(s)
@ ======================================================================
gx3d_0202C73C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0202C73C f0472de9
    mov      sb, r1                   @ 0202C740 0190a0e1
    ldr      r5, [pc, #0xb4]          @ 0202C744 b4509fe5
    ldrh     r1, [sb]                 @ 0202C748 b010d9e1
    ldr      r7, [r5]                 @ 0202C74C 007095e5
    mov      sl, r0                   @ 0202C750 00a0a0e1
    mov      r8, #0                   @ 0202C754 0080a0e3
    cmp      r1, #0                   @ 0202C758 000051e3
    popls    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0202C75C f087bd98
    mov      r6, #1                   @ 0202C760 0160a0e3
    mov      r4, #6                   @ 0202C764 0640a0e3
loc_0202C768:
    mul      r1, r8, r4               @ 0202C768 980401e0
    ldr      r0, [r5]                 @ 0202C76C 000095e5
    str      r6, [r0, #0x30]          @ 0202C770 306080e5
    ldr      r2, [sb, #4]             @ 0202C774 042099e5
    ldrh     r0, [r2, r1]             @ 0202C778 b10092e1
    add      r1, r2, r1               @ 0202C77C 011082e0
    strh     r0, [r7, #0x38]          @ 0202C780 b803c7e1
    ldrh     r0, [r1, #2]             @ 0202C784 b200d1e1
    strh     r0, [r7, #0x3a]          @ 0202C788 ba03c7e1
    ldrh     r0, [r1, #4]             @ 0202C78C b400d1e1
    strh     r0, [r7, #0x3c]          @ 0202C790 bc03c7e1
    ldr      r3, [sl, #0x20]          @ 0202C794 20309ae5
    cmp      r3, #0                   @ 0202C798 000053e3
    beq      loc_0202C7B0             @ 0202C79C 0300000a
    ldr      r0, [r5]                 @ 0202C7A0 000095e5
    mov      r1, sb                   @ 0202C7A4 0910a0e1
    mov      r2, r8                   @ 0202C7A8 0820a0e1
    blx      r3                       @ 0202C7AC 33ff2fe1
loc_0202C7B0:
    ldr      r0, [r5]                 @ 0202C7B0 000095e5
    ldr      r0, [r0, #0x30]          @ 0202C7B4 300090e5
    cmp      r0, #0                   @ 0202C7B8 000050e3
    beq      loc_0202C7C8             @ 0202C7BC 0100000a
    add      r0, r7, #0x38            @ 0202C7C0 380087e2
    bl       gx3d_0202C500            @ 0202C7C4 4dffffeb
loc_0202C7C8:
    ldr      r3, [sl, #0x24]          @ 0202C7C8 24309ae5
    cmp      r3, #0                   @ 0202C7CC 000053e3
    beq      loc_0202C7E4             @ 0202C7D0 0300000a
    ldr      r0, [r5]                 @ 0202C7D4 000095e5
    mov      r1, sb                   @ 0202C7D8 0910a0e1
    mov      r2, r8                   @ 0202C7DC 0820a0e1
    blx      r3                       @ 0202C7E0 33ff2fe1
loc_0202C7E4:
    ldrh     r1, [sb]                 @ 0202C7E4 b010d9e1
    add      r0, r8, #1               @ 0202C7E8 010088e2
    lsl      r0, r0, #0x10            @ 0202C7EC 0008a0e1
    cmp      r1, r0, lsr #16          @ 0202C7F0 200851e1
    lsr      r8, r0, #0x10            @ 0202C7F4 2088a0e1
    bhi      loc_0202C768             @ 0202C7F8 daffff8a
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0202C7FC f087bde8
    .word    0x021641A4          @ 0202C800

@ ======================================================================
@ sub_0202C804  [arm]  addr=0x0202C804 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202C804:
    .arm
    push     {r4, lr}                 @ 0202C804 10402de9
    mov      r4, r0                   @ 0202C808 0040a0e1
    mov      r1, r4                   @ 0202C80C 0410a0e1
    mov      r0, #0                   @ 0202C810 0000a0e3
    mov      r2, #0x70                @ 0202C814 7020a0e3
    bl       sub_02007E90             @ 0202C818 9c6dffeb
    mov      r1, #0                   @ 0202C81C 0010a0e3
    str      r1, [r4]                 @ 0202C820 001084e5
    mov      r0, #2                   @ 0202C824 0200a0e3
    stmib    r4, {r0, r1}             @ 0202C828 030084e9
    str      r1, [r4, #0xc]           @ 0202C82C 0c1084e5
    str      r1, [r4, #0x24]          @ 0202C830 241084e5
    mov      r0, #1                   @ 0202C834 0100a0e3
    str      r0, [r4, #0x30]          @ 0202C838 300084e5
    str      r1, [r4, #0x28]          @ 0202C83C 281084e5
    pop      {r4, pc}                 @ 0202C840 1080bde8
    .word    0xE5801008          @ 0202C844
    .word    0xE580200C          @ 0202C848
    .word    0xE12FFF1E          @ 0202C84C

@ ======================================================================
@ thunk_0202C850  [arm]  addr=0x0202C850 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202C850:
    .arm
    str      r1, [r0, #0x1c]          @ 0202C850 1c1080e5
    str      r2, [r0, #0x20]          @ 0202C854 202080e5
    bx       lr                       @ 0202C858 1eff2fe1

@ ======================================================================
@ sub_0202C85C  [arm]  addr=0x0202C85C size=0x68  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202C85C:
    .arm
    ldr      r1, [pc, #0x5c]          @ 0202C85C 5c109fe5
    mov      r3, #0                   @ 0202C860 0030a0e3
    ldr      ip, [r1]                 @ 0202C864 00c091e5
    mov      r1, #0x1000              @ 0202C868 011aa0e3
    str      r0, [ip, #0x2c]          @ 0202C86C 2c008ce5
    ldr      r2, [r0]                 @ 0202C870 002090e5
    str      r2, [ip, #0x40]          @ 0202C874 40208ce5
    ldr      r2, [r0, #4]             @ 0202C878 042090e5
    str      r2, [ip, #0x44]          @ 0202C87C 44208ce5
    str      r3, [ip, #0x48]          @ 0202C880 48308ce5
    ldr      r2, [r0, #8]             @ 0202C884 082090e5
    str      r2, [ip, #0x4c]          @ 0202C888 4c208ce5
    ldr      r2, [r0, #0xc]           @ 0202C88C 0c2090e5
    str      r2, [ip, #0x50]          @ 0202C890 50208ce5
    str      r3, [ip, #0x54]          @ 0202C894 54308ce5
    str      r3, [ip, #0x58]          @ 0202C898 58308ce5
    str      r3, [ip, #0x5c]          @ 0202C89C 5c308ce5
    str      r1, [ip, #0x60]          @ 0202C8A0 60108ce5
    ldr      r1, [r0, #0x10]          @ 0202C8A4 101090e5
    str      r1, [ip, #0x64]          @ 0202C8A8 64108ce5
    ldr      r0, [r0, #0x14]          @ 0202C8AC 140090e5
    str      r0, [ip, #0x68]          @ 0202C8B0 68008ce5
    ldr      r0, [ip, #0x34]          @ 0202C8B4 34009ce5
    str      r0, [ip, #0x6c]          @ 0202C8B8 6c008ce5
    bx       lr                       @ 0202C8BC 1eff2fe1
    .word    0x021641A4          @ 0202C8C0

@ ======================================================================
@ sub_0202C8C4  [arm]  addr=0x0202C8C4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202C8C4:
    .arm
    ldr      r2, [pc, #0xc]           @ 0202C8C4 0c209fe5
    ldr      r2, [r2]                 @ 0202C8C8 002092e5
    str      r0, [r2, #0x2c]          @ 0202C8CC 2c0082e5
    str      r1, [r2, #0x28]          @ 0202C8D0 281082e5
    bx       lr                       @ 0202C8D4 1eff2fe1
    .word    0x021641A4          @ 0202C8D8

@ ======================================================================
@ thunk_0202C8DC  [arm]  addr=0x0202C8DC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202C8DC:
    .arm
    str      r1, [r0, #0x34]          @ 0202C8DC 341080e5
    bx       lr                       @ 0202C8E0 1eff2fe1

@ ======================================================================
@ thunk_0202C8E4  [arm]  addr=0x0202C8E4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0202C8E4:
    .arm
    str      r1, [r0]                 @ 0202C8E4 001080e5
    bx       lr                       @ 0202C8E8 1eff2fe1

@ ======================================================================
@ sub_0202C8EC  [arm]  addr=0x0202C8EC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0202C8EC:
    .arm
    ldr      r0, [r0, #0x24]          @ 0202C8EC 240090e5
    tst      r0, #1                   @ 0202C8F0 010010e3
    movne    r0, #1                   @ 0202C8F4 0100a013
    moveq    r0, #0                   @ 0202C8F8 0000a003
    bx       lr                       @ 0202C8FC 1eff2fe1

@ ======================================================================
@ sub_0202C900  [arm]  addr=0x0202C900 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0202C900:
    .arm
    ldr      r0, [r0, #0x24]          @ 0202C900 240090e5
    tst      r0, #2                   @ 0202C904 020010e3
    movne    r0, #1                   @ 0202C908 0100a013
    moveq    r0, #0                   @ 0202C90C 0000a003
    bx       lr                       @ 0202C910 1eff2fe1

@ ======================================================================
@ gx3d_0202C914  [arm]  addr=0x0202C914 size=0x10C  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Calls: sub_02029BFC, thunk_02029BF4, sub_02029C4C, thunk_02029C40
@   - Called from 1 known site(s)
@ ======================================================================
gx3d_0202C914:
    .arm
    push     {r3, r4, r5, lr}         @ 0202C914 38402de9
    ldr      r2, [pc, #0xf8]          @ 0202C918 f8209fe5
    mov      r4, r0                   @ 0202C91C 0040a0e1
    str      r4, [r2]                 @ 0202C920 004082e5
    ldr      r0, [r4]                 @ 0202C924 000094e5
    ldr      r5, [r0, #0x14]          @ 0202C928 145090e5
    cmp      r5, #0                   @ 0202C92C 000055e3
    bne      loc_0202C9CC             @ 0202C930 2500001a
    ldr      lr, [pc, #0xe0]          @ 0202C934 e0e09fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r1, #0                   @ 0202C938 0010a0e3
    str      r1, [lr]                 @ 0202C93C 00108ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r1, [lr, #4]             @ 0202C940 04108ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      ip, [r4]                 @ 0202C944 00c094e5
    mov      r0, #1                   @ 0202C948 0100a0e3
    ldm      ip, {r3, ip}             @ 0202C94C 08109ce8
    rsb      r3, r3, #0               @ 0202C950 003063e2
    str      r3, [lr, #0x30]          @ 0202C954 30308ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    rsb      r3, ip, #0               @ 0202C958 00306ce2
    str      r3, [lr, #0x30]          @ 0202C95C 30308ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r1, [lr, #0x30]          @ 0202C960 30108ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [lr]                 @ 0202C964 00008ee5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    ldr      r0, [r2]                 @ 0202C968 000092e5
    ldr      r5, [r0, #8]             @ 0202C96C 085090e5
    mov      r0, r5                   @ 0202C970 0500a0e1
    bl       sub_02029BFC             @ 0202C974 a0f4ffeb
    cmp      r0, #0                   @ 0202C978 000050e3
    moveq    r0, #0                   @ 0202C97C 0000a003
    beq      loc_0202C990             @ 0202C980 0200000a
    mov      r0, r5                   @ 0202C984 0500a0e1
    mov      r1, #0                   @ 0202C988 0010a0e3
    bl       thunk_02029BF4           @ 0202C98C 98f4ffeb
loc_0202C990:
    ldr      r1, [pc, #0x80]          @ 0202C990 80109fe5
    str      r0, [r4, #0x14]          @ 0202C994 140084e5
    ldr      r0, [r1]                 @ 0202C998 000091e5
    mov      r1, #0                   @ 0202C99C 0010a0e3
    ldr      r5, [r0, #0xc]           @ 0202C9A0 0c5090e5
    mov      r0, r5                   @ 0202C9A4 0500a0e1
    bl       sub_02029C4C             @ 0202C9A8 a7f4ffeb
    cmp      r0, #0                   @ 0202C9AC 000050e3
    moveq    r0, #0                   @ 0202C9B0 0000a003
    beq      loc_0202C9C4             @ 0202C9B4 0200000a
    mov      r0, r5                   @ 0202C9B8 0500a0e1
    mov      r1, #0                   @ 0202C9BC 0010a0e3
    bl       thunk_02029C40           @ 0202C9C0 9ef4ffeb
loc_0202C9C4:
    str      r0, [r4, #0x18]          @ 0202C9C4 180084e5
    pop      {r3, r4, r5, pc}         @ 0202C9C8 3880bde8
loc_0202C9CC:
    ldr      r4, [r4, #8]             @ 0202C9CC 084094e5
    mov      r1, r5                   @ 0202C9D0 0510a0e1
    mov      r0, r4                   @ 0202C9D4 0400a0e1
    bl       sub_02029BFC             @ 0202C9D8 87f4ffeb
    cmp      r0, #0                   @ 0202C9DC 000050e3
    moveq    r1, #0                   @ 0202C9E0 0010a003
    beq      loc_0202CA08             @ 0202C9E4 0700000a
    mov      r0, r4                   @ 0202C9E8 0400a0e1
    mov      r1, r5                   @ 0202C9EC 0510a0e1
    bl       thunk_02029BF4           @ 0202C9F0 7ff4ffeb
    ldr      r1, [r4, #0x20]          @ 0202C9F4 201094e5
    and      r1, r1, #0x700000        @ 0202C9F8 071601e2
    asr      r1, r1, #0x14            @ 0202C9FC 411aa0e1
    add      r1, r1, #5               @ 0202CA00 051081e2
    lsr      r1, r0, r1               @ 0202CA04 3011a0e1
loc_0202CA08:
    ldr      r0, [pc, #8]             @ 0202CA08 08009fe5
    ldr      r0, [r0]                 @ 0202CA0C 000090e5
    str      r1, [r0, #0x10]          @ 0202CA10 101080e5
    pop      {r3, r4, r5, pc}         @ 0202CA14 3880bde8
    .word    0x021641A4          @ 0202CA18
    .word    0x04000440          @ 0202CA1C | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ gx3d_0202CA20  [arm]  addr=0x0202CA20 size=0x64  category=gx3d
@   - Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
gx3d_0202CA20:
    .arm
    ldr      r0, [pc, #0x54]          @ 0202CA20 54009fe5
    ldr      r3, [r0]                 @ 0202CA24 003090e5
    ldr      r1, [r3]                 @ 0202CA28 001093e5
    ldr      r1, [r1, #0x14]          @ 0202CA2C 141091e5
    cmp      r1, #0                   @ 0202CA30 000051e3
    bne      loc_0202CA54             @ 0202CA34 0600001a
    ldr      r1, [pc, #0x40]          @ 0202CA38 40109fe5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #0                   @ 0202CA3C 0000a0e3
    str      r0, [r1]                 @ 0202CA40 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    mov      r0, #1                   @ 0202CA44 0100a0e3
    str      r0, [r1, #8]             @ 0202CA48 080081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    str      r0, [r1]                 @ 0202CA4C 000081e5 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
    b        loc_0202CA6C             @ 0202CA50 050000ea
loc_0202CA54:
    mov      r2, #0                   @ 0202CA54 0020a0e3
    str      r2, [r3, #0x10]          @ 0202CA58 102083e5
    ldr      r1, [r0]                 @ 0202CA5C 001090e5
    str      r2, [r1, #0x2c]          @ 0202CA60 2c2081e5
    ldr      r0, [r0]                 @ 0202CA64 000090e5
    str      r2, [r0, #0x28]          @ 0202CA68 282080e5
loc_0202CA6C:
    ldr      r0, [pc, #8]             @ 0202CA6C 08009fe5
    mov      r1, #0                   @ 0202CA70 0010a0e3
    str      r1, [r0]                 @ 0202CA74 001080e5
    bx       lr                       @ 0202CA78 1eff2fe1
    .word    0x021641A4          @ 0202CA7C
    .word    0x04000440          @ 0202CA80 | HW: 3D geometry engine (GXFIFO/commands/GXSTAT)

@ ======================================================================
@ sub_0202CA84  [arm]  addr=0x0202CA84 size=0xB4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CA84:
    .arm
    push     {r3, r4, r5, lr}         @ 0202CA84 38402de9
    ldr      r1, [pc, #0xa4]          @ 0202CA88 a4109fe5
    mov      r5, r0                   @ 0202CA8C 0050a0e1
    ldr      r2, [r1]                 @ 0202CA90 002091e5
    ldr      r4, [r2]                 @ 0202CA94 004092e5
    ldr      r0, [r4, #0x10]          @ 0202CA98 100094e5
    cmp      r0, #0                   @ 0202CA9C 000050e3
    popeq    {r3, r4, r5, pc}         @ 0202CAA0 3880bd08
    mov      r0, #1                   @ 0202CAA4 0100a0e3
    str      r0, [r2, #0x30]          @ 0202CAA8 300082e5
    ldr      r2, [r4, #0x18]          @ 0202CAAC 182094e5
    cmp      r2, #0                   @ 0202CAB0 000052e3
    beq      loc_0202CAC4             @ 0202CAB4 0200000a
    ldr      r0, [r1]                 @ 0202CAB8 000091e5
    mov      r1, r5                   @ 0202CABC 0510a0e1
    blx      r2                       @ 0202CAC0 32ff2fe1
loc_0202CAC4:
    ldr      r0, [pc, #0x68]          @ 0202CAC4 68009fe5
    ldr      r0, [r0]                 @ 0202CAC8 000090e5
    ldr      r0, [r0, #0x30]          @ 0202CACC 300090e5
    cmp      r0, #0                   @ 0202CAD0 000050e3
    beq      loc_0202CB14             @ 0202CAD4 0e00000a
    ldr      r0, [r4, #0x14]          @ 0202CAD8 140094e5
    cmp      r0, #3                   @ 0202CADC 030050e3
    addls    pc, pc, r0, lsl #2       @ 0202CAE0 00f18f90
    b        loc_0202CB14             @ 0202CAE4 0a0000ea
    .word    0xEA000002          @ 0202CAE8
    .word    0xEA000005          @ 0202CAEC
    .word    0xEA000004          @ 0202CAF0
    .word    0xEA000006          @ 0202CAF4
    .word    0xE1A00004          @ 0202CAF8
    .word    0xE1A01005          @ 0202CAFC
    .word    0xEBFFFF0D          @ 0202CB00
    .word    0xEA000002          @ 0202CB04
    .word    0xE1A00004          @ 0202CB08
    .word    0xE1A01005          @ 0202CB0C
    .word    0xEBFFFD73          @ 0202CB10
loc_0202CB14:
    ldr      r2, [r4, #0x1c]          @ 0202CB14 1c2094e5
    cmp      r2, #0                   @ 0202CB18 000052e3
    popeq    {r3, r4, r5, pc}         @ 0202CB1C 3880bd08
    ldr      r0, [pc, #0xc]           @ 0202CB20 0c009fe5
    mov      r1, r5                   @ 0202CB24 0510a0e1
    ldr      r0, [r0]                 @ 0202CB28 000090e5
    blx      r2                       @ 0202CB2C 32ff2fe1
    pop      {r3, r4, r5, pc}         @ 0202CB30 3880bde8
    .word    0x021641A4          @ 0202CB34

@ ======================================================================
@ sub_0202CB38  [arm]  addr=0x0202CB38 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202B61C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CB38:
    .arm
    push     {r4, r5, r6, lr}         @ 0202CB38 70402de9
    ldr      r2, [pc, #0xd8]          @ 0202CB3C d8209fe5
    mov      r6, r0                   @ 0202CB40 0060a0e1
    ldr      r3, [r2]                 @ 0202CB44 003092e5
    mov      r4, r1                   @ 0202CB48 0140a0e1
    ldr      r5, [r3]                 @ 0202CB4C 005093e5
    ldr      r0, [r5, #0x10]          @ 0202CB50 100095e5
    cmp      r0, #0                   @ 0202CB54 000050e3
    popeq    {r4, r5, r6, pc}         @ 0202CB58 7080bd08
    mov      r0, #1                   @ 0202CB5C 0100a0e3
    str      r0, [r3, #0x30]          @ 0202CB60 300083e5
    ldr      r3, [r5, #0x18]          @ 0202CB64 183095e5
    cmp      r3, #0                   @ 0202CB68 000053e3
    beq      loc_0202CB7C             @ 0202CB6C 0200000a
    ldr      r0, [r2]                 @ 0202CB70 000092e5
    mov      r1, r6                   @ 0202CB74 0610a0e1
    blx      r3                       @ 0202CB78 33ff2fe1
loc_0202CB7C:
    ldr      r0, [pc, #0x98]          @ 0202CB7C 98009fe5
    ldr      r0, [r0]                 @ 0202CB80 000090e5
    ldr      r0, [r0, #0x30]          @ 0202CB84 300090e5
    cmp      r0, #0                   @ 0202CB88 000050e3
    beq      loc_0202CBFC             @ 0202CB8C 1a00000a
    mvn      r0, #0                   @ 0202CB90 0000e0e3
    cmp      r4, r0                   @ 0202CB94 000054e1
    beq      loc_0202CBC0             @ 0202CB98 0800000a
    mov      r0, r4                   @ 0202CB9C 0400a0e1
    ldr      r4, [r5, #0x14]          @ 0202CBA0 144095e5
    bl       sub_0202B61C             @ 0202CBA4 9cfaffeb
    mov      r3, #1                   @ 0202CBA8 0130a0e3
    mvn      r1, r3, lsl r4           @ 0202CBAC 1314e0e1
    ldr      r2, [r0, #0x20]          @ 0202CBB0 202090e5
    and      r1, r2, r1               @ 0202CBB4 011002e0
    orr      r1, r1, r3, lsl r4       @ 0202CBB8 131481e1
    str      r1, [r0, #0x20]          @ 0202CBBC 201080e5
loc_0202CBC0:
    ldr      r0, [r5, #0x14]          @ 0202CBC0 140095e5
    cmp      r0, #3                   @ 0202CBC4 030050e3
    addls    pc, pc, r0, lsl #2       @ 0202CBC8 00f18f90
    b        loc_0202CBFC             @ 0202CBCC 0a0000ea
    .word    0xEA000002          @ 0202CBD0
    .word    0xEA000005          @ 0202CBD4
    .word    0xEA000004          @ 0202CBD8
    .word    0xEA000006          @ 0202CBDC
    .word    0xE1A00005          @ 0202CBE0
    .word    0xE1A01006          @ 0202CBE4
    .word    0xEBFFFED3          @ 0202CBE8
    .word    0xEA000002          @ 0202CBEC
    .word    0xE1A00005          @ 0202CBF0
    .word    0xE1A01006          @ 0202CBF4
    .word    0xEBFFFD39          @ 0202CBF8
loc_0202CBFC:
    ldr      r2, [r5, #0x1c]          @ 0202CBFC 1c2095e5
    cmp      r2, #0                   @ 0202CC00 000052e3
    popeq    {r4, r5, r6, pc}         @ 0202CC04 7080bd08
    ldr      r0, [pc, #0xc]           @ 0202CC08 0c009fe5
    mov      r1, r6                   @ 0202CC0C 0610a0e1
    ldr      r0, [r0]                 @ 0202CC10 000090e5
    blx      r2                       @ 0202CC14 32ff2fe1
    pop      {r4, r5, r6, pc}         @ 0202CC18 7080bde8
    .word    0x021641A4          @ 0202CC1C

@ ======================================================================
@ sub_0202CC20  [arm]  addr=0x0202CC20 size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CC20:
    .arm
    push     {r3, lr}                 @ 0202CC20 08402de9
    ldrh     r3, [r0, #4]             @ 0202CC24 b430d0e1
    ldr      r2, [pc, #0xb4]          @ 0202CC28 b4209fe5
    cmp      r3, #0                   @ 0202CC2C 000053e3
    beq      loc_0202CC48             @ 0202CC30 0400000a
    cmp      r3, #1                   @ 0202CC34 010053e3
    beq      loc_0202CC64             @ 0202CC38 0900000a
    cmp      r3, #2                   @ 0202CC3C 020053e3
    beq      loc_0202CC78             @ 0202CC40 0c00000a
    b        loc_0202CCDC             @ 0202CC44 240000ea
loc_0202CC48:
    ldrh     r2, [r0]                 @ 0202CC48 b020d0e1
    ldrh     r3, [r0, #0xc]           @ 0202CC4C bc30d0e1
    sub      r0, r1, r2               @ 0202CC50 020041e0
    add      r0, r3, r0               @ 0202CC54 000083e0
    lsl      r0, r0, #0x10            @ 0202CC58 0008a0e1
    lsr      r2, r0, #0x10            @ 0202CC5C 2028a0e1
    b        loc_0202CCDC             @ 0202CC60 1d0000ea
loc_0202CC64:
    ldrh     r2, [r0]                 @ 0202CC64 b020d0e1
    sub      r1, r1, r2               @ 0202CC68 021041e0
    add      r0, r0, r1, lsl #1       @ 0202CC6C 810080e0
    ldrh     r2, [r0, #0xc]           @ 0202CC70 bc20d0e1
    b        loc_0202CCDC             @ 0202CC74 180000ea
loc_0202CC78:
    ldrh     r3, [r0, #0xc]           @ 0202CC78 bc30d0e1
    add      ip, r0, #0xe             @ 0202CC7C 0ec080e2
    sub      r0, r3, #1               @ 0202CC80 010043e2
    add      lr, ip, r0, lsl #2       @ 0202CC84 00e18ce0
    cmp      ip, lr                   @ 0202CC88 0e005ce1
    bhi      loc_0202CCDC             @ 0202CC8C 1200008a

@ ======================================================================
@ sub_0202CC90  [arm]  addr=0x0202CC90 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202CCD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CC90:
    .arm
    sub      r3, lr, ip               @ 0202CC90 0c304ee0
    asr      r0, r3, #1               @ 0202CC94 c300a0e1
    add      r0, r3, r0, lsr #30      @ 0202CC98 200f83e0
    asr      r0, r0, #2               @ 0202CC9C 4001a0e1
    add      r0, r0, r0, lsr #31      @ 0202CCA0 a00f80e0
    asr      r3, r0, #1               @ 0202CCA4 c030a0e1
    lsl      r0, r3, #2               @ 0202CCA8 0301a0e1
    ldrh     r0, [ip, r0]             @ 0202CCAC b0009ce1
    add      r3, ip, r3, lsl #2       @ 0202CCB0 03318ce0
    cmp      r0, r1                   @ 0202CCB4 010050e1
    addlo    ip, r3, #4               @ 0202CCB8 04c08332
    blo      sub_0202CCD4             @ 0202CCBC 0400003a
    cmp      r1, r0                   @ 0202CCC0 000051e1
    sublo    lr, r3, #4               @ 0202CCC4 04e04332
    blo      sub_0202CCD4             @ 0202CCC8 0100003a
    ldrh     r2, [r3, #2]             @ 0202CCCC b220d3e1
    b        loc_0202CCDC             @ 0202CCD0 010000ea

@ ======================================================================
@ sub_0202CCD4  [arm]  addr=0x0202CCD4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202CC90
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CCD4:
    .arm
    cmp      ip, lr                   @ 0202CCD4 0e005ce1
    bls      sub_0202CC90             @ 0202CCD8 ecffff9a
loc_0202CCDC:
    mov      r0, r2                   @ 0202CCDC 0200a0e1
    pop      {r3, pc}                 @ 0202CCE0 0880bde8
    .word    0x0000FFFF          @ 0202CCE4

@ ======================================================================
@ cache_mpu_0202CCE8  [arm]  addr=0x0202CCE8 size=0x30  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0202E698
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0202CCE8:
    .arm
    push     {r4, lr}                 @ 0202CCE8 10402de9
    mov      r4, r0                   @ 0202CCEC 0040a0e1
    mov      r0, r1                   @ 0202CCF0 0100a0e1
    mov      r1, r4                   @ 0202CCF4 0410a0e1
    bl       cache_mpu_0202E698       @ 0202CCF8 660600eb
    ldr      r1, [r4]                 @ 0202CCFC 001094e5
    ldr      r0, [pc, #0xc]           @ 0202CD00 0c009fe5 | ptr 0x0211C060
    ldrb     r1, [r1, #7]             @ 0202CD04 0710d1e5
    ldr      r0, [r0, r1, lsl #2]     @ 0202CD08 010190e7
    str      r0, [r4, #4]             @ 0202CD0C 040084e5
    pop      {r4, pc}                 @ 0202CD10 1080bde8
    .hword   0xC060              @ 0202CD14
    .thumb
loc_0202CD16:
    lsls     r1, r2, #8               @ 0202CD16 1102

@ ======================================================================
@ thunk_0202CD18  [thumb]  addr=0x0202CD18 size=0x24  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_0202CD18:
    .thumb
    ands     r0, r2                   @ 0202CD18 1040
    stmdb    sp!, {lr}                @ 0202CD1A 2de90040
    b        loc_0202D062             @ 0202CD1E a0e1
    .word    0xE1A00001          @ 0202CD20
    .word    0xE1A01004          @ 0202CD24
    .word    0xEB00065A          @ 0202CD28
    .word    0xE59F0004          @ 0202CD2C
    .word    0xE5840004          @ 0202CD30
    .word    0xE8BD8010          @ 0202CD34
    .word    0x0202E9A0          @ 0202CD38

@ ======================================================================
@ sub_0202CD3C  [arm]  addr=0x0202CD3C size=0x48  category=unknown
@   - Contains a loop
@   - Calls: sub_0202CC20
@   - Called from 4 known site(s)
@ ======================================================================
sub_0202CD3C:
    .arm
    push     {r3, lr}                 @ 0202CD3C 08402de9
    ldr      r0, [r0]                 @ 0202CD40 000090e5
    ldr      r0, [r0, #0x10]          @ 0202CD44 100090e5
    cmp      r0, #0                   @ 0202CD48 000050e3
    beq      loc_0202CD78             @ 0202CD4C 0900000a
loc_0202CD50:
    ldrh     r2, [r0]                 @ 0202CD50 b020d0e1
    cmp      r2, r1                   @ 0202CD54 010052e1
    ldrhls   r2, [r0, #2]             @ 0202CD58 b220d091
    cmpls    r1, r2                   @ 0202CD5C 02005191
    bhi      loc_0202CD6C             @ 0202CD60 0100008a
    bl       sub_0202CC20             @ 0202CD64 adffffeb
    pop      {r3, pc}                 @ 0202CD68 0880bde8
loc_0202CD6C:
    ldr      r0, [r0, #8]             @ 0202CD6C 080090e5
    cmp      r0, #0                   @ 0202CD70 000050e3
    bne      loc_0202CD50             @ 0202CD74 f5ffff1a
loc_0202CD78:
    ldr      r0, [pc]                 @ 0202CD78 00009fe5
    pop      {r3, pc}                 @ 0202CD7C 0880bde8
    .word    0x0000FFFF          @ 0202CD80

@ ======================================================================
@ strlen_0202CD84  [arm]  addr=0x0202CD84 size=0x4C  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
strlen_0202CD84:
    .arm
    ldr      ip, [r0]                 @ 0202CD84 00c090e5
    ldr      r3, [ip, #0xc]           @ 0202CD88 0c309ce5
    cmp      r3, #0                   @ 0202CD8C 000053e3
    beq      loc_0202CDC8             @ 0202CD90 0c00000a
loc_0202CD94:
    ldrh     r2, [r3]                 @ 0202CD94 b020d3e1
    cmp      r2, r1                   @ 0202CD98 010052e1
    ldrhls   r0, [r3, #2]             @ 0202CD9C b200d391
    cmpls    r1, r0                   @ 0202CDA0 00005191
    bhi      loc_0202CDBC             @ 0202CDA4 0400008a
    sub      r0, r1, r2               @ 0202CDA8 020041e0
    add      r1, r3, #8               @ 0202CDAC 081083e2
    add      r0, r0, r0, lsl #1       @ 0202CDB0 800080e0
    add      r0, r1, r0               @ 0202CDB4 000081e0
    bx       lr                       @ 0202CDB8 1eff2fe1
loc_0202CDBC:
    ldr      r3, [r3, #4]             @ 0202CDBC 043093e5
    cmp      r3, #0                   @ 0202CDC0 000053e3
    bne      loc_0202CD94             @ 0202CDC4 f2ffff1a
loc_0202CDC8:
    add      r0, ip, #4               @ 0202CDC8 04008ce2
    bx       lr                       @ 0202CDCC 1eff2fe1

@ ======================================================================
@ sub_0202CDD0  [arm]  addr=0x0202CDD0 size=0xAC  category=unknown
@   - Contains a loop
@   - Calls: sub_0202CD3C, strlen_0202CD84
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202CDD0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0202CDD0 f8472de9
    sub      sp, sp, #4               @ 0202CDD4 04d04de2
    mov      r8, r0                   @ 0202CDD8 0080a0e1
    str      r2, [sp]                 @ 0202CDDC 00208de5
    ldr      r5, [r8, #4]             @ 0202CDE0 045098e5
    add      r0, sp, #0               @ 0202CDE4 00008de2
    mov      r7, r1                   @ 0202CDE8 0170a0e1
    mov      r6, r3                   @ 0202CDEC 0360a0e1
    mov      r4, #0                   @ 0202CDF0 0040a0e3
    blx      r5                       @ 0202CDF4 35ff2fe1
    movs     r1, r0                   @ 0202CDF8 0010b0e1
    beq      loc_0202CE4C             @ 0202CDFC 1200000a
    ldr      sb, [pc, #0x70]          @ 0202CE00 70909fe5
    add      sl, sp, #0               @ 0202CE04 00a08de2
loc_0202CE08:
    cmp      r1, #0xa                 @ 0202CE08 0a0051e3
    beq      loc_0202CE4C             @ 0202CE0C 0e00000a
    mov      r0, r8                   @ 0202CE10 0800a0e1
    bl       sub_0202CD3C             @ 0202CE14 c8ffffeb
    mov      r1, r0                   @ 0202CE18 0010a0e1
    cmp      r1, sb                   @ 0202CE1C 090051e1
    ldreq    r0, [r8]                 @ 0202CE20 00009805
    ldrheq   r1, [r0, #2]             @ 0202CE24 b210d001
    mov      r0, r8                   @ 0202CE28 0800a0e1
    bl       strlen_0202CD84          @ 0202CE2C d4ffffeb
    ldrsb    r1, [r0, #2]             @ 0202CE30 d210d0e1
    mov      r0, sl                   @ 0202CE34 0a00a0e1
    add      r1, r7, r1               @ 0202CE38 011087e0
    add      r4, r4, r1               @ 0202CE3C 014084e0
    blx      r5                       @ 0202CE40 35ff2fe1
    movs     r1, r0                   @ 0202CE44 0010b0e1
    bne      loc_0202CE08             @ 0202CE48 eeffff1a
loc_0202CE4C:
    cmp      r6, #0                   @ 0202CE4C 000056e3
    beq      loc_0202CE64             @ 0202CE50 0300000a
    cmp      r1, #0xa                 @ 0202CE54 0a0051e3
    ldreq    r0, [sp]                 @ 0202CE58 00009d05
    movne    r0, #0                   @ 0202CE5C 0000a013
    str      r0, [r6]                 @ 0202CE60 000086e5
loc_0202CE64:
    cmp      r4, #0                   @ 0202CE64 000054e3
    subgt    r4, r4, r7               @ 0202CE68 074044c0
    mov      r0, r4                   @ 0202CE6C 0400a0e1
    add      sp, sp, #4               @ 0202CE70 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0202CE74 f887bde8
    .word    0x0000FFFF          @ 0202CE78

@ ======================================================================
@ memcpy_0202CE7C  [arm]  addr=0x0202CE7C size=0x74  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_0202CE7C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0202CE7C f8412de9
    sub      sp, sp, #0xc             @ 0202CE80 0cd04de2
    add      r4, sp, #0               @ 0202CE84 00408de2
    mov      r3, #0                   @ 0202CE88 0030a0e3
    mov      r8, r0                   @ 0202CE8C 0080a0e1
    str      r2, [sp, #8]             @ 0202CE90 08208de5
    str      r3, [r4]                 @ 0202CE94 003084e5
    str      r3, [r4, #4]             @ 0202CE98 043084e5
    ldr      r7, [r8, #4]             @ 0202CE9C 047098e5
    add      r0, sp, #8               @ 0202CEA0 08008de2
    mov      r4, r1                   @ 0202CEA4 0140a0e1
    mov      r6, #1                   @ 0202CEA8 0160a0e3
    blx      r7                       @ 0202CEAC 37ff2fe1
    cmp      r0, #0                   @ 0202CEB0 000050e3
    beq      loc_0202CED4             @ 0202CEB4 0600000a
    add      r5, sp, #8               @ 0202CEB8 08508de2
loc_0202CEBC:
    cmp      r0, #0xa                 @ 0202CEBC 0a0050e3
    mov      r0, r5                   @ 0202CEC0 0500a0e1
    addeq    r6, r6, #1               @ 0202CEC4 01608602
    blx      r7                       @ 0202CEC8 37ff2fe1
    cmp      r0, #0                   @ 0202CECC 000050e3
    bne      loc_0202CEBC             @ 0202CED0 f9ffff1a
loc_0202CED4:
    ldr      r0, [r8]                 @ 0202CED4 000098e5
    ldrsb    r0, [r0, #1]             @ 0202CED8 d100d0e1
    add      r0, r4, r0               @ 0202CEDC 000084e0
    mul      r0, r6, r0               @ 0202CEE0 960000e0
    sub      r0, r0, r4               @ 0202CEE4 040040e0
    add      sp, sp, #0xc             @ 0202CEE8 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0202CEEC f881bde8

@ ======================================================================
@ sub_0202CEF0  [arm]  addr=0x0202CEF0 size=0x94  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_0202CDD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CEF0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0202CEF0 f8432de9
    sub      sp, sp, #8               @ 0202CEF4 08d04de2
    mov      r6, r2                   @ 0202CEF8 0260a0e1
    ldr      r2, [sp, #0x28]          @ 0202CEFC 28209de5
    add      sb, sp, #0               @ 0202CF00 00908de2
    mov      r4, #0                   @ 0202CF04 0040a0e3
    mov      r8, r0                   @ 0202CF08 0080a0e1
    mov      r7, r1                   @ 0202CF0C 0170a0e1
    mov      r5, r3                   @ 0202CF10 0350a0e1
    str      r4, [sb]                 @ 0202CF14 004089e5
    str      r4, [sb, #4]             @ 0202CF18 044089e5
    cmp      r2, #0                   @ 0202CF1C 000052e3
    mov      r4, #1                   @ 0202CF20 0140a0e3
    beq      loc_0202CF58             @ 0202CF24 0b00000a
    add      sb, sp, #0x28            @ 0202CF28 28908de2
loc_0202CF2C:
    mov      r0, r7                   @ 0202CF2C 0700a0e1
    mov      r1, r6                   @ 0202CF30 0610a0e1
    mov      r3, sb                   @ 0202CF34 0930a0e1
    bl       sub_0202CDD0             @ 0202CF38 a4ffffeb
    ldr      r1, [sp]                 @ 0202CF3C 00109de5
    ldr      r2, [sp, #0x28]          @ 0202CF40 28209de5
    cmp      r0, r1                   @ 0202CF44 010050e1
    strgt    r0, [sp]                 @ 0202CF48 00008dc5
    add      r4, r4, #1               @ 0202CF4C 014084e2
    cmp      r2, #0                   @ 0202CF50 000052e3
    bne      loc_0202CF2C             @ 0202CF54 f4ffff1a
loc_0202CF58:
    ldr      r0, [r7]                 @ 0202CF58 000097e5
    sub      r2, r4, #1               @ 0202CF5C 012044e2
    ldrsb    r1, [r0, #1]             @ 0202CF60 d110d0e1
    ldr      r0, [sp]                 @ 0202CF64 00009de5
    add      r1, r5, r1               @ 0202CF68 011085e0
    mul      r1, r2, r1               @ 0202CF6C 920101e0
    sub      r1, r1, r5               @ 0202CF70 051041e0
    str      r1, [sp, #4]             @ 0202CF74 04108de5
    stm      r8, {r0, r1}             @ 0202CF78 030088e8
    add      sp, sp, #8               @ 0202CF7C 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0202CF80 f883bde8

@ ======================================================================
@ sub_0202CF84  [arm]  addr=0x0202CF84 size=0x114  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202CF84:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0202CF84 f0472de9
    mov      sl, #3                   @ 0202CF88 03a0a0e3
    ldr      r7, [sp, #0x20]          @ 0202CF8C 20709de5
    ldr      r6, [sp, #0x24]          @ 0202CF90 24609de5
    ldr      r8, [pc, #0xdc]          @ 0202CF94 dc809fe5 | ptr 0x0211C0A0
    mov      r5, #0                   @ 0202CF98 0050a0e3
    mov      sb, sl                   @ 0202CF9C 0a90a0e1
    mvn      r4, #0                   @ 0202CFA0 0040e0e3
loc_0202CFA4:
    and      ip, r3, r4, lsl r6       @ 0202CFA4 14c603e0
    cmp      ip, r1                   @ 0202CFA8 01005ce1
    and      lr, r2, r4, lsl r7       @ 0202CFAC 14e702e0
    bhi      loc_0202CFE8             @ 0202CFB0 0c00008a
    mla      r5, r2, ip, r5           @ 0202CFB4 925c25e0
    cmp      lr, r0                   @ 0202CFB8 00005ee1
    bhi      loc_0202CFD8             @ 0202CFBC 0500008a
    sub      r3, r3, ip               @ 0202CFC0 0c3043e0
    mla      r5, lr, r3, r5           @ 0202CFC4 9e5325e0
    sub      r0, r0, lr               @ 0202CFC8 0e0040e0
    sub      r1, r1, ip               @ 0202CFCC 0c1041e0
    sub      r2, r2, lr               @ 0202CFD0 0e2042e0
    b        loc_0202D030             @ 0202CFD4 150000ea
loc_0202CFD8:
    mov      r2, lr                   @ 0202CFD8 0e20a0e1
    sub      r1, r1, ip               @ 0202CFDC 0c1041e0
    sub      r3, r3, ip               @ 0202CFE0 0c3043e0
    b        loc_0202D030             @ 0202CFE4 110000ea
loc_0202CFE8:
    cmp      lr, r0                   @ 0202CFE8 00005ee1
    mvn      r3, r4, lsl r6           @ 0202CFEC 1436e0e1
    bhi      loc_0202D008             @ 0202CFF0 0400008a
    mla      r5, lr, ip, r5           @ 0202CFF4 9e5c25e0
    mov      r3, ip                   @ 0202CFF8 0c30a0e1
    sub      r0, r0, lr               @ 0202CFFC 0e0040e0
    sub      r2, r2, lr               @ 0202D000 0e2042e0
    b        loc_0202D030             @ 0202D004 090000ea
loc_0202D008:
    and      r2, r1, r4, lsl r6       @ 0202D008 142601e0
    mla      r5, lr, r2, r5           @ 0202D00C 9e5225e0
    and      r2, r0, r4, lsl r7       @ 0202D010 142700e0
    .thumb
loc_0202D014:
    bxns     r2                       @ 0202D014 1447
    .hword   0xE1E0              @ 0202D016
    .word    0xE0852612          @ 0202D018
    .word    0xE0011003          @ 0202D01C
    .word    0xE0821711          @ 0202D020
    .word    0xE0000004          @ 0202D024
    .word    0xE0810000          @ 0202D028
    .word    0xE8BD87F0          @ 0202D02C
    .arm
loc_0202D030:
    cmp      r2, #8                   @ 0202D030 080052e3
    movge    r6, sl                   @ 0202D034 0a60a0a1
    movlt    r6, r2                   @ 0202D038 0260a0b1
    clzlt    r6, r6                   @ 0202D03C 166f6fb1
    rsblt    r6, r6, #0x1f            @ 0202D040 1f6066b2
    cmp      r3, #8                   @ 0202D044 080053e3
    movge    r7, sb                   @ 0202D048 0970a0a1
    movlt    r7, r3                   @ 0202D04C 0370a0b1
    clzlt    r7, r7                   @ 0202D050 177f6fb1
    rsblt    r7, r7, #0x1f            @ 0202D054 1f7067b2
    add      r7, r8, r7, lsl #3       @ 0202D058 877188e0
    add      ip, r7, r6, lsl #1       @ 0202D05C 86c087e0
    ldrb     r7, [r7, r6, lsl #1]     @ 0202D060 8670d7e7
    ldrb     r6, [ip, #1]             @ 0202D064 0160dce5
    str      r7, [sp, #0x20]          @ 0202D068 20708de5
    str      r6, [sp, #0x24]          @ 0202D06C 24608de5
    b        loc_0202CFA4             @ 0202D070 cbffffea
    .word    0xE8BD87F0          @ 0202D074
    .word    0x0211C0A0          @ 0202D078
    .word    0xE5D03001          @ 0202D07C
    .word    0xE59F200C          @ 0202D080
    .word    0xE5D01000          @ 0202D084
    .word    0xE0820203          @ 0202D088
    .word    0xE7900101          @ 0202D08C
    .word    0xE12FFF1E          @ 0202D090
    .word    0x0211C0C0          @ 0202D094

@ ======================================================================
@ sub_0202D098  [arm]  addr=0x0202D098 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D098:
    .arm
    push     {r3, r4, r5, lr}         @ 0202D098 38402de9
    cmp      r3, #8                   @ 0202D09C 080053e3
    ldreq    r4, [sp, #0x10]          @ 0202D0A0 10409d05
    mov      ip, r0                   @ 0202D0A4 00c0a0e1
    ldr      r0, [sp, #0x14]          @ 0202D0A8 14009de5
    cmpeq    r4, #8                   @ 0202D0AC 08005403
    bne      loc_0202D0C8             @ 0202D0B0 0400001a
    ldr      r2, [sp, #0x18]          @ 0202D0B4 18209de5
    mov      r1, ip                   @ 0202D0B8 0c10a0e1
    lsl      r2, r2, #3               @ 0202D0BC 8221a0e1
    bl       sub_02007EF0             @ 0202D0C0 8a6bffeb
    pop      {r3, r4, r5, pc}         @ 0202D0C4 3880bde8
loc_0202D0C8:
    ldr      r4, [sp, #0x18]          @ 0202D0C8 18409de5
    cmp      r4, #4                   @ 0202D0CC 040054e3
    bne      loc_0202D128             @ 0202D0D0 1400001a
    lsl      r5, r1, #2               @ 0202D0D4 0151a0e1
    add      r4, r5, r3, lsl #2       @ 0202D0D8 034185e0
    mvn      r3, #0                   @ 0202D0DC 0030e0e3
    rsb      r4, r4, #0x20            @ 0202D0E0 204064e2
    lsr      r3, r3, r5               @ 0202D0E4 3335a0e1
    add      r1, r4, r1, lsl #2       @ 0202D0E8 011184e0
    lsl      r3, r3, r1               @ 0202D0EC 1331a0e1
    ldr      r1, [sp, #0x10]          @ 0202D0F0 10109de5
    add      r2, ip, r2, lsl #2       @ 0202D0F4 02218ce0
    add      r5, r2, r1, lsl #2       @ 0202D0F8 015182e0
    and      r1, r0, r3, lsr r4       @ 0202D0FC 331400e0
    mvn      r3, r3, lsr r4           @ 0202D100 3334e0e1
    cmp      r2, r5                   @ 0202D104 050052e1
    pophs    {r3, r4, r5, pc}         @ 0202D108 3880bd28

@ ======================================================================
@ sub_0202D10C  [arm]  addr=0x0202D10C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202D10C, sub_0202D158
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D10C:
    .arm
    ldr      r0, [r2]                 @ 0202D10C 000092e5
    and      r0, r0, r3               @ 0202D110 030000e0
    orr      r0, r1, r0               @ 0202D114 000081e1
    str      r0, [r2], #4             @ 0202D118 040082e4
    cmp      r2, r5                   @ 0202D11C 050052e1
    blo      sub_0202D10C             @ 0202D120 f9ffff3a
    pop      {r3, r4, r5, pc}         @ 0202D124 3880bde8
loc_0202D128:
    lsl      r1, r1, #3               @ 0202D128 8111a0e1
    mvn      r4, #0                   @ 0202D12C 0040e0e3
    add      r3, r1, r3, lsl #3       @ 0202D130 833181e0
    rsb      r3, r3, #0x40            @ 0202D134 403063e2
    lsr      r5, r4, r1               @ 0202D138 3451a0e1
    cmp      r3, #0x20                @ 0202D13C 200053e3
    lsllo    r5, r5, r1               @ 0202D140 1551a031
    blo      sub_0202D158             @ 0202D144 0300003a
    sub      lr, r3, #0x20            @ 0202D148 20e043e2
    add      r4, r1, lr               @ 0202D14C 0e4081e0
    lsl      r4, r5, r4               @ 0202D150 1544a0e1
    lsr      r5, r4, lr               @ 0202D154 345ea0e1

@ ======================================================================
@ sub_0202D158  [arm]  addr=0x0202D158 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202D17C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D158:
    .arm
    mvn      lr, #0                   @ 0202D158 00e0e0e3
    lsl      r4, lr, r3               @ 0202D15C 1e43a0e1
    cmp      r1, #0x20                @ 0202D160 200051e3
    lsrlo    r3, r4, r3               @ 0202D164 3433a031
    blo      sub_0202D17C             @ 0202D168 0300003a
    sub      lr, r1, #0x20            @ 0202D16C 20e041e2
    add      r1, lr, r3               @ 0202D170 03108ee0
    lsr      r1, r4, r1               @ 0202D174 3411a0e1
    lsl      r3, r1, lr               @ 0202D178 113ea0e1

@ ======================================================================
@ sub_0202D17C  [arm]  addr=0x0202D17C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D17C:
    .arm
    ldr      r1, [sp, #0x10]          @ 0202D17C 10109de5
    add      r4, ip, r2, lsl #3       @ 0202D180 82418ce0
    add      ip, r4, r1, lsl #3       @ 0202D184 81c184e0
    and      r1, r0, r5               @ 0202D188 051000e0
    and      r2, r0, r3               @ 0202D18C 032000e0
    mvn      r5, r5                   @ 0202D190 0550e0e1
    mvn      r3, r3                   @ 0202D194 0330e0e1
    cmp      r4, ip                   @ 0202D198 0c0054e1
    pophs    {r3, r4, r5, pc}         @ 0202D19C 3880bd28

@ ======================================================================
@ sub_0202D1A0  [arm]  addr=0x0202D1A0 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0202D1A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0202D1A0:
    .arm
    ldr      r0, [r4]                 @ 0202D1A0 000094e5
    and      r0, r0, r5               @ 0202D1A4 050000e0
    orr      r0, r1, r0               @ 0202D1A8 000081e1
    str      r0, [r4]                 @ 0202D1AC 000084e5
    ldr      r0, [r4, #4]             @ 0202D1B0 040094e5
    and      r0, r0, r3               @ 0202D1B4 030000e0
    orr      r0, r2, r0               @ 0202D1B8 000082e1
    str      r0, [r4, #4]             @ 0202D1BC 040084e5
    add      r4, r4, #8               @ 0202D1C0 084084e2
    cmp      r4, ip                   @ 0202D1C4 0c0054e1
    blo      sub_0202D1A0             @ 0202D1C8 f4ffff3a
    pop      {r3, r4, r5, pc}         @ 0202D1CC 3880bde8

@ ======================================================================
@ sub_0202D1D0  [arm]  addr=0x0202D1D0 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0202D1D0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0202D1D0 f84f2de9
    sub      sp, sp, #0x28            @ 0202D1D4 28d04de2
    ldr      r5, [r0, #8]             @ 0202D1D8 085090e5
    ldr      r4, [r0, #0xc]           @ 0202D1DC 0c4090e5
    cmp      r5, #0                   @ 0202D1E0 000055e3
    strge    r5, [sp]                 @ 0202D1E4 00508da5
    movlt    r1, #0                   @ 0202D1E8 0010a0b3
    strlt    r1, [sp]                 @ 0202D1EC 00108db5
    .thumb
    asrs     r0, r2, #0x20            @ 0202D1F0 1010
    b        loc_0202CD16             @ 0202D1F2 90e5

