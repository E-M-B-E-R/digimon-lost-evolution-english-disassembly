@ FILE 036_timer_02055F5C.s  addr=0x02055F5C-0x0205C8AC  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ timer_02055F5C  [arm]  addr=0x02055F5C size=0x50  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054890, timer_02006A3C, sub_02055E14
@   - Called from 1 known site(s)
@ ======================================================================
timer_02055F5C:
    .arm
    ldr      r0, [sp]                 @ 02055F5C 00009de5
    bl       timer_02054890           @ 02055F60 4afaffeb
loc_02055F64:
    ldr      r0, [pc, #0x3c]          @ 02055F64 3c009fe5
    ldr      r0, [r0, #0x18]          @ 02055F68 180090e5
    blx      r0                       @ 02055F6C 30ff2fe1
    cmp      r0, #0                   @ 02055F70 000050e3
    beq      loc_02055F98             @ 02055F74 0700000a
    cmp      r4, #0                   @ 02055F78 000054e3
    bne      loc_02055F98             @ 02055F7C 0500001a
    bl       timer_02006A3C           @ 02055F80 adc2feeb
    lsr      r0, r0, #0x10            @ 02055F84 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02055F88 010880e1
    sub      r0, r0, r5               @ 02055F8C 050040e0
    cmp      r0, #0xf                 @ 02055F90 0f0050e3
    blt      sub_02055E14             @ 02055F94 9effffba
loc_02055F98:
    mov      r0, r4                   @ 02055F98 0400a0e1
    add      sp, sp, #0x48            @ 02055F9C 48d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02055FA0 f88fbde8
    .word    0x00001001          @ 02055FA4
    .word    0x02164F88          @ 02055FA8

@ ======================================================================
@ sub_02055FAC  [arm]  addr=0x02055FAC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055FAC:
    .arm
    str      r0, [r1]                 @ 02055FAC 000081e5
    mov      ip, #0                   @ 02055FB0 00c0a0e3
    mov      r2, #0xa                 @ 02055FB4 0a20a0e3

@ ======================================================================
@ sub_02055FB8  [arm]  addr=0x02055FB8 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02055FB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055FB8:
    .arm
    ldrb     r3, [r0]                 @ 02055FB8 0030d0e5
    sub      r3, r3, #0x30            @ 02055FBC 303043e2
    and      r3, r3, #0xff            @ 02055FC0 ff3003e2
    cmp      r3, #9                   @ 02055FC4 090053e3
    mlals    ip, r2, ip, r3           @ 02055FC8 923c2c90
    addls    r0, r0, #1               @ 02055FCC 01008092
    strls    r0, [r1]                 @ 02055FD0 00008195
    bls      sub_02055FB8             @ 02055FD4 f7ffff9a
    mov      r0, ip                   @ 02055FD8 0c00a0e1
    bx       lr                       @ 02055FDC 1eff2fe1

@ ======================================================================
@ sub_02055FE0  [arm]  addr=0x02055FE0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055FE0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02055FE0 f8412de9
    sub      sp, sp, #4               @ 02055FE4 04d04de2
    mov      r5, #0                   @ 02055FE8 0050a0e3
    mov      r8, r0                   @ 02055FEC 0080a0e1
    mov      r7, r1                   @ 02055FF0 0170a0e1
    mov      r6, r5                   @ 02055FF4 0560a0e1
    add      r4, sp, #0               @ 02055FF8 00408de2

@ ======================================================================
@ sub_02055FFC  [arm]  addr=0x02055FFC size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02055FAC, sub_02055FFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055FFC:
    .arm
    mov      r0, r8                   @ 02055FFC 0800a0e1
    mov      r1, r4                   @ 02056000 0410a0e1
    bl       sub_02055FAC             @ 02056004 e8ffffeb
    ldr      r2, [sp]                 @ 02056008 00209de5
    cmp      r8, r2                   @ 0205600C 020058e1
    addeq    sp, sp, #4               @ 02056010 04d08d02
    moveq    r0, #0                   @ 02056014 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02056018 f881bd08
    mov      r8, r2                   @ 0205601C 0280a0e1
    cmp      r0, #0xff                @ 02056020 ff0050e3
    bhi      loc_02056054             @ 02056024 0a00008a
    cmp      r6, #3                   @ 02056028 030056e3
    beq      loc_02056040             @ 0205602C 0300000a
    ldrb     r1, [r2]                 @ 02056030 0010d2e5
    add      r8, r2, #1               @ 02056034 018082e2
    cmp      r1, #0x2e                @ 02056038 2e0051e3
    bne      loc_02056054             @ 0205603C 0400001a
loc_02056040:
    cmp      r6, #3                   @ 02056040 030056e3
    bne      loc_02056060             @ 02056044 0500001a
    ldrb     r1, [r8]                 @ 02056048 0010d8e5
    cmp      r1, #0                   @ 0205604C 000051e3
    beq      loc_02056060             @ 02056050 0200000a
loc_02056054:
    add      sp, sp, #4               @ 02056054 04d08de2
    mov      r0, #0                   @ 02056058 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0205605C f881bde8
loc_02056060:
    add      r6, r6, #1               @ 02056060 016086e2
    cmp      r6, #4                   @ 02056064 040056e3
    orr      r5, r0, r5, lsl #8       @ 02056068 055480e1
    blt      sub_02055FFC             @ 0205606C e2ffffba
    str      r5, [r7]                 @ 02056070 005087e5
    mov      r0, #1                   @ 02056074 0100a0e3
    add      sp, sp, #4               @ 02056078 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0205607C f881bde8

@ ======================================================================
@ sub_02056080  [arm]  addr=0x02056080 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205433C, sub_020542B4, sub_020542DC, timer_02055D04, sub_02054388
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056080:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02056080 f8402de9
    movs     r6, r1                   @ 02056084 0160b0e1
    mov      r7, r0                   @ 02056088 0070a0e1
    mov      r5, r2                   @ 0205608C 0250a0e1
    mvneq    r0, #0                   @ 02056090 0000e003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02056094 f880bd08
    bl       sub_0205433C             @ 02056098 a7f8ffeb
    bl       sub_020542B4             @ 0205609C 84f8ffeb
    mov      r4, #0                   @ 020560A0 0040a0e3
    mov      r0, r4                   @ 020560A4 0400a0e1
    mov      r2, r6                   @ 020560A8 0620a0e1
    mov      r1, #0x35                @ 020560AC 3510a0e3
    bl       sub_020542DC             @ 020560B0 89f8ffeb
    mov      r0, r7                   @ 020560B4 0700a0e1
    mov      r2, r5                   @ 020560B8 0520a0e1
    str      r4, [sp]                 @ 020560BC 00408de5
    mov      r3, r4                   @ 020560C0 0430a0e1
    mov      r1, #1                   @ 020560C4 0110a0e3
    bl       timer_02055D04           @ 020560C8 0dffffeb
    mov      r4, r0                   @ 020560CC 0040a0e1
    bl       sub_02054388             @ 020560D0 acf8ffeb
    mov      r0, r4                   @ 020560D4 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020560D8 f880bde8

@ ======================================================================
@ sub_020560DC  [arm]  addr=0x020560DC size=0xBC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02055FE0
@   - Called from 2 known site(s)
@ ======================================================================
sub_020560DC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020560DC f84f2de9
    sub      sp, sp, #0x10            @ 020560E0 10d04de2
    ldr      r2, [pc, #0x164]         @ 020560E4 64219fe5
    mov      r1, #0                   @ 020560E8 0010a0e3
    str      r1, [sp, #0xc]           @ 020560EC 0c108de5
    ldr      r8, [r2, #0x80]          @ 020560F0 808092e5
    ldr      r4, [r2, #0x78]          @ 020560F4 784092e5
    str      r1, [sp]                 @ 020560F8 00108de5
    ldr      r5, [r2, #0x7c]          @ 020560FC 7c5092e5
    umull    r3, r1, r8, r4           @ 02056100 983481e0
    mla      r1, r8, r5, r1           @ 02056104 981521e0
    ldr      r7, [r2, #0x84]          @ 02056108 847092e5
    ldr      r6, [r2, #0x88]          @ 0205610C 886092e5
    mla      r1, r7, r4, r1           @ 02056110 971421e0
    ldr      r4, [r2, #0x8c]          @ 02056114 8c4092e5
    adds     sl, r6, r3               @ 02056118 03a096e0
    adc      fp, r4, r1               @ 0205611C 01b0a4e0
    umull    r3, r1, r8, sl           @ 02056120 983a81e0
    mla      r1, r8, fp, r1           @ 02056124 981b21e0
    str      sl, [r2, #0x78]          @ 02056128 78a082e5
    mla      r1, r7, sl, r1           @ 0205612C 971a21e0
    mov      r5, #0                   @ 02056130 0050a0e3
    adds     r6, r6, r3               @ 02056134 036096e0
    str      fp, [r2, #0x7c]          @ 02056138 7cb082e5
    lsl      r7, r5, #0x10            @ 0205613C 0578a0e1
    adc      r4, r4, r1               @ 02056140 0140a4e0
    lsl      r3, r5, #0x10            @ 02056144 0538a0e1
    orr      r7, r7, fp, lsr #16      @ 02056148 2b7887e1
    str      r6, [r2, #0x78]          @ 0205614C 786082e5
    orr      r3, r3, r4, lsr #16      @ 02056150 243883e1
    add      r1, sp, #0xc             @ 02056154 0c108de2
    mov      sl, r0                   @ 02056158 00a0a0e1
    str      r4, [r2, #0x7c]          @ 0205615C 7c4082e5
    strh     r7, [sp, #6]             @ 02056160 b670cde1
    strh     r3, [sp, #8]             @ 02056164 b830cde1
    bl       sub_02055FE0             @ 02056168 9cffffeb
    cmp      r0, #0                   @ 0205616C 000050e3
    ldrne    r0, [sp, #0xc]           @ 02056170 0c009d15
    addne    sp, sp, #0x10            @ 02056174 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02056178 f88fbd18
    mov      r0, #1                   @ 0205617C 0100a0e3
    ldr      r6, [pc, #0xcc]          @ 02056180 cc609fe5
    strb     r0, [sp, #4]             @ 02056184 0400cde5
    strb     r0, [sp, #5]             @ 02056188 0500cde5
    mov      r8, r5                   @ 0205618C 0580a0e1
    add      fp, sp, #6               @ 02056190 06b08de2
    add      r7, sp, #4               @ 02056194 04708de2

@ ======================================================================
@ sub_02056198  [arm]  addr=0x02056198 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056198:
    .arm
    mov      sb, r8                   @ 02056198 0890a0e1
    mvn      r4, #0                   @ 0205619C 0040e0e3

@ ======================================================================
@ sub_020561A0  [arm]  addr=0x020561A0 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205113C, sub_02051600, sub_020517D4, sub_02056080, sub_020561A0, sub_02056198
@   - Called from 1 known site(s)
@ ======================================================================
sub_020561A0:
    .arm
    ldrb     r0, [r7, sb]             @ 020561A0 0900d7e7
    cmp      r0, #0                   @ 020561A4 000050e3
    beq      loc_0205621C             @ 020561A8 1b00000a
    ldr      r0, [r6, sb, lsl #2]     @ 020561AC 090196e7
    cmp      r0, #0                   @ 020561B0 000050e3
    beq      loc_020561C4             @ 020561B4 0200000a
    bl       sub_0205113C             @ 020561B8 dfebffeb
    movs     r5, r0                   @ 020561BC 0050b0e1
    bne      loc_020561CC             @ 020561C0 0100001a
loc_020561C4:
    strb     r8, [r7, sb]             @ 020561C4 0980c7e7
    b        loc_0205621C             @ 020561C8 130000ea
loc_020561CC:
    bl       sub_02051600             @ 020561CC 0bedffeb
    cmp      r0, #0                   @ 020561D0 000050e3
    bne      loc_020561EC             @ 020561D4 0400001a
    mov      r0, r5                   @ 020561D8 0500a0e1
    bl       sub_020517D4             @ 020561DC 7cedffeb
    cmp      r0, #0                   @ 020561E0 000050e3
    strbeq   r8, [r7, sb]             @ 020561E4 0980c707
    beq      loc_0205621C             @ 020561E8 0b00000a
loc_020561EC:
    lsl      r0, sb, #1               @ 020561EC 8900a0e1
    ldrh     r2, [fp, r0]             @ 020561F0 b0209be1
    ldr      r1, [r6, sb, lsl #2]     @ 020561F4 091196e7
    mov      r0, sl                   @ 020561F8 0a00a0e1
    bl       sub_02056080             @ 020561FC 9fffffeb
    str      r0, [sp, #0xc]           @ 02056200 0c008de5
    cmp      r0, #0                   @ 02056204 000050e3
    beq      loc_02056214             @ 02056208 0100000a
    cmp      r0, r4                   @ 0205620C 040050e1
    bne      loc_0205623C             @ 02056210 0900001a
loc_02056214:
    cmp      r0, r4                   @ 02056214 040050e1
    strbeq   r8, [r7, sb]             @ 02056218 0980c707
loc_0205621C:
    add      sb, sb, #1               @ 0205621C 019089e2
    cmp      sb, #2                   @ 02056220 020059e3
    blt      sub_020561A0             @ 02056224 ddffffba
    ldr      r0, [sp]                 @ 02056228 00009de5
    add      r0, r0, #1               @ 0205622C 010080e2
    str      r0, [sp]                 @ 02056230 00008de5
    cmp      r0, #3                   @ 02056234 030050e3
    blt      sub_02056198             @ 02056238 d6ffffba
loc_0205623C:
    ldr      r0, [sp, #0xc]           @ 0205623C 0c009de5
    cmn      r0, #1                   @ 02056240 010070e3
    moveq    r0, #0                   @ 02056244 0000a003
    add      sp, sp, #0x10            @ 02056248 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205624C f88fbde8
    .word    0x02164F88          @ 02056250
    .word    0x02164FF8          @ 02056254

@ ======================================================================
@ sub_02056258  [arm]  addr=0x02056258 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056258:
    .arm
    tst      r0, #2                   @ 02056258 020010e3
    asr      r0, r0, #2               @ 0205625C 4001a0e1
    addeq    r0, r0, #0x19            @ 02056260 19008002
    and      r0, r0, #0xff            @ 02056264 ff0000e2
    bx       lr                       @ 02056268 1eff2fe1

@ ======================================================================
@ sub_0205626C  [arm]  addr=0x0205626C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C, sub_0205650C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205626C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0205626C f0472de9
    sub      sp, sp, #8               @ 02056270 08d04de2
    ldr      r7, [pc, #0x2cc]         @ 02056274 cc729fe5
    mov      r6, r0                   @ 02056278 0060a0e1
    ldr      r0, [r7]                 @ 0205627C 000097e5
    mov      r1, #0x400               @ 02056280 011ba0e3
    add      r0, r0, #0xf00           @ 02056284 0f0c80e2
    bl       cache_mpu_0200611C       @ 02056288 a3bffeeb
    ldrh     r0, [r6, #2]             @ 0205628C b200d6e1
    cmp      r0, #0                   @ 02056290 000050e3
    ldrheq   r0, [r6, #8]             @ 02056294 b800d601
    cmpeq    r0, #5                   @ 02056298 05005003
    bne      sub_0205650C             @ 0205629C 9a00001a
    ldrh     r0, [r6, #0xe]           @ 020562A0 be00d6e1
    mov      r5, #0                   @ 020562A4 0050a0e3
    cmp      r0, #0                   @ 020562A8 000050e3
    bls      sub_0205650C             @ 020562AC 9600009a

@ ======================================================================
@ sub_020562B0  [arm]  addr=0x020562B0 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02056324
@   - Called from 1 known site(s)
@ ======================================================================
sub_020562B0:
    .arm
    add      r0, r6, r5, lsl #2       @ 020562B0 050186e0
    ldr      r0, [r0, #0x10]          @ 020562B4 100090e5
    ldrb     r1, [r0, #0x4a]          @ 020562B8 4a10d0e5
    add      r1, r1, #0x10            @ 020562BC 101081e2
    cmp      r1, #0x80                @ 020562C0 800051e3
    ldrheq   r1, [r0, #0x40]          @ 020562C4 b014d001
    cmpeq    r1, #1                   @ 020562C8 01005103
    ldreq    r2, [r0, #0x44]          @ 020562CC 44209005
    ldreq    r1, [pc, #0x274]         @ 020562D0 74129f05
    cmpeq    r2, r1                   @ 020562D4 01005201
    bne      loc_020564FC             @ 020562D8 8700001a
    ldr      r1, [r7]                 @ 020562DC 001097e5
    mov      r8, #0                   @ 020562E0 0080a0e3
    add      r3, r1, #0x1000          @ 020562E4 013a81e2
    ldr      r2, [r3, #0xa88]         @ 020562E8 882a93e5
    mov      r4, r8                   @ 020562EC 0840a0e1
    cmp      r2, #0                   @ 020562F0 000052e3
    bls      sub_02056324             @ 020562F4 0a00009a
    ldrh     sb, [r0, #0x48]          @ 020562F8 b894d0e1

@ ======================================================================
@ sub_020562FC  [arm]  addr=0x020562FC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020562FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020562FC:
    .arm
    add      r2, r1, r4, lsl #1       @ 020562FC 842081e0
    add      r2, r2, #0x1a00          @ 02056300 1a2c82e2
    ldrh     r2, [r2, #0x68]          @ 02056304 b826d2e1
    cmp      r2, sb                   @ 02056308 090052e1
    moveq    r8, #1                   @ 0205630C 0180a003
    beq      sub_02056324             @ 02056310 0300000a
    ldr      r2, [r3, #0xa88]         @ 02056314 882a93e5
    add      r4, r4, #1               @ 02056318 014084e2
    cmp      r4, r2                   @ 0205631C 020054e1
    blo      sub_020562FC             @ 02056320 f5ffff3a

@ ======================================================================
@ sub_02056324  [arm]  addr=0x02056324 size=0x1E8  category=unknown
@   - References strings: "!SDWWayport2FREESPOTNINTENDOWFC"
@   - Uses multiply instructions
@   - Calls: sub_02008100, sub_0201C228, memcpy_0201C2A8, sub_0201A4B0, sub_0201A594, sub_02007F88, sub_02056258, sub_020562B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056324:
    .arm
    cmp      r8, #1                   @ 02056324 010058e3
    beq      loc_020564FC             @ 02056328 7300000a
    ldr      r1, [r7]                 @ 0205632C 001097e5
    mov      r4, #0x70                @ 02056330 7040a0e3
    add      r2, r1, #0x1000          @ 02056334 012a81e2
    add      r1, r1, #0x348           @ 02056338 d21f81e2
    ldr      r2, [r2, #0xa8c]         @ 0205633C 8c2a92e5
    add      r1, r1, #0x1000          @ 02056340 011a81e2
    mla      r1, r2, r4, r1           @ 02056344 921421e0
    mov      r2, r4                   @ 02056348 0420a0e1
    add      r0, r0, #0x50            @ 0205634C 500080e2
    bl       sub_02008100             @ 02056350 6ac7feeb
    add      r8, sp, #0               @ 02056354 00808de2
    mov      sb, #4                   @ 02056358 0490a0e3
    ldr      r0, [pc, #0x1ec]         @ 0205635C ec019fe5 | string "!SDWWayport2FREESPOTNINTENDOWFC"
    mov      r1, r8                   @ 02056360 0810a0e1
    mov      r2, sb                   @ 02056364 0920a0e1
    bl       sub_02008100             @ 02056368 64c7feeb
    add      r0, r6, r5, lsl #2       @ 0205636C 050186e0
    ldr      r0, [r0, #0x10]          @ 02056370 100090e5
    mov      r2, sb                   @ 02056374 0920a0e1
    add      r1, sp, #4               @ 02056378 04108de2
    add      r0, r0, #6               @ 0205637C 060080e2
    bl       sub_02008100             @ 02056380 5ec7feeb
    ldr      r0, [r7]                 @ 02056384 000097e5
    mov      r1, r8                   @ 02056388 0810a0e1
    add      r0, r0, #0x96            @ 0205638C 960080e2
    mov      r2, #8                   @ 02056390 0820a0e3
    add      r0, r0, #0x1c00          @ 02056394 070b80e2
    bl       sub_0201C228             @ 02056398 a217ffeb
    ldr      r3, [r7]                 @ 0205639C 003097e5
    mov      r2, r4                   @ 020563A0 0420a0e1
    add      r0, r3, #0x348           @ 020563A4 d20f83e2
    add      r8, r0, #0x1000          @ 020563A8 018a80e2
    add      r0, r3, #0x1000          @ 020563AC 010a83e2
    ldr      r1, [r0, #0xa8c]         @ 020563B0 8c1a90e5
    add      r0, r3, #0x96            @ 020563B4 960083e2
    mul      r3, r1, r4               @ 020563B8 910403e0
    add      r1, r8, r3               @ 020563BC 031088e0
    add      r0, r0, #0x1c00          @ 020563C0 070b80e2
    add      r3, r8, r3               @ 020563C4 033088e0
    bl       memcpy_0201C2A8          @ 020563C8 b617ffeb
    ldr      r2, [r7]                 @ 020563CC 002097e5
    mov      r8, #0x6e                @ 020563D0 6e80a0e3
    add      r0, r2, #0x348           @ 020563D4 d20f82e2
    add      sl, r0, #0x1000          @ 020563D8 01aa80e2
    add      r0, r2, #0x1000          @ 020563DC 010a82e2
    ldr      r1, [r0, #0xa8c]         @ 020563E0 8c1a90e5
    add      r0, r2, #0x96            @ 020563E4 960082e2
    mul      sb, r1, r4               @ 020563E8 910409e0
    add      r1, r2, #0x294           @ 020563EC a51f82e2
    add      r0, r0, #0x1a00          @ 020563F0 1a0c80e2
    add      r1, r1, #0x1800          @ 020563F4 061b81e2
    add      r2, sl, sb               @ 020563F8 09208ae0
    mov      r3, r8                   @ 020563FC 0830a0e1
    bl       sub_0201A4B0             @ 02056400 2a10ffeb
    ldr      r0, [r7]                 @ 02056404 000097e5
    add      r1, sl, sb               @ 02056408 09108ae0
    add      r0, r0, #0x96            @ 0205640C 960080e2
    mov      r2, r8                   @ 02056410 0820a0e1
    add      r0, r0, #0x1a00          @ 02056414 1a0c80e2
    bl       sub_0201A594             @ 02056418 5d10ffeb
    ldr      r8, [r7]                 @ 0205641C 008097e5
    add      r1, r8, #0x1000          @ 02056420 011a88e2
    ldr      r2, [r1, #0xa8c]         @ 02056424 8c2a91e5
    mul      r1, r2, r4               @ 02056428 920401e0
    add      r2, r8, r1               @ 0205642C 012088e0
    add      r2, r2, #0x1300          @ 02056430 132c82e2
    ldrh     r2, [r2, #0xb6]          @ 02056434 b62bd2e1
    cmp      r0, r2                   @ 02056438 020050e1
    cmpne    r2, #0                   @ 0205643C 00005213
    beq      loc_02056460             @ 02056440 0600000a
    add      r0, r8, #0x348           @ 02056444 d20f88e2
    add      r0, r0, #0x1000          @ 02056448 010a80e2
    mov      r2, r4                   @ 0205644C 0420a0e1
    add      r0, r0, r1               @ 02056450 010080e0
    mov      r1, #0                   @ 02056454 0010a0e3
    bl       sub_02007F88             @ 02056458 cac6feeb
    b        loc_020564FC             @ 0205645C 260000ea
loc_02056460:
    add      r0, r6, r5, lsl #2       @ 02056460 050186e0
    ldr      r0, [r0, #0x10]          @ 02056464 100090e5
    ldrh     r0, [r0, #2]             @ 02056468 b200d0e1
    and      r0, r0, #0xff            @ 0205646C ff0000e2
    bl       sub_02056258             @ 02056470 78ffffeb
    add      r1, r8, #0x1000          @ 02056474 011a88e2
    ldr      r1, [r1, #0xa8c]         @ 02056478 8c1a91e5
    ldr      r3, [pc, #0xc4]          @ 0205647C c4309fe5
    add      r1, r8, r1, lsl #1       @ 02056480 811088e0
    add      r1, r1, #0x1a00          @ 02056484 1a1c81e2
    strh     r0, [r1, #0x48]          @ 02056488 b804c1e1
    ldr      r2, [r3]                 @ 0205648C 002093e5
    add      r1, r6, r5, lsl #2       @ 02056490 051186e0
    add      r0, r2, #0x1000          @ 02056494 010a82e2
    ldr      r1, [r1, #0x10]          @ 02056498 101091e5
    ldr      r0, [r0, #0xa8c]         @ 0205649C 8c0a90e5
    ldrh     r1, [r1, #0x48]          @ 020564A0 b814d1e1
    add      r0, r2, r0, lsl #1       @ 020564A4 800082e0
    add      r0, r0, #0x1a00          @ 020564A8 1a0c80e2
    strh     r1, [r0, #0x68]          @ 020564AC b816c0e1
    ldr      r0, [r3]                 @ 020564B0 000093e5
    add      r2, r0, #0x1000          @ 020564B4 012a80e2
    ldr      r0, [r2, #0xa8c]         @ 020564B8 8c0a92e5
    add      r0, r0, #1               @ 020564BC 010080e2
    lsr      r1, r0, #0x1f            @ 020564C0 a01fa0e1
    rsb      r0, r1, r0, lsl #28      @ 020564C4 000e61e0
    add      r0, r1, r0, ror #28      @ 020564C8 600e81e0
    str      r0, [r2, #0xa8c]         @ 020564CC 8c0a82e5
    ldr      r0, [r3]                 @ 020564D0 000093e5
    add      r0, r0, #0x1000          @ 020564D4 010a80e2
    ldr      r1, [r0, #0xa88]         @ 020564D8 881a90e5
    add      r1, r1, #1               @ 020564DC 011081e2
    str      r1, [r0, #0xa88]         @ 020564E0 881a80e5
    ldr      r0, [r3]                 @ 020564E4 000093e5
    add      r0, r0, #0x1000          @ 020564E8 010a80e2
    ldr      r1, [r0, #0xa88]         @ 020564EC 881a90e5
    cmp      r1, #0x10                @ 020564F0 100051e3
    movgt    r1, #0x10                @ 020564F4 1010a0c3
    strgt    r1, [r0, #0xa88]         @ 020564F8 881a80c5
loc_020564FC:
    ldrh     r0, [r6, #0xe]           @ 020564FC be00d6e1
    add      r5, r5, #1               @ 02056500 015085e2
    cmp      r5, r0                   @ 02056504 000055e1
    blo      sub_020562B0             @ 02056508 68ffff3a

@ ======================================================================
@ sub_0205650C  [arm]  addr=0x0205650C size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205650C:
    .arm
    ldr      r1, [pc, #0x34]          @ 0205650C 34109fe5
    mov      r2, #2                   @ 02056510 0220a0e3
    ldr      r0, [r1]                 @ 02056514 000091e5
    add      r0, r0, #0x1000          @ 02056518 010a80e2
    str      r2, [r0, #0xa90]         @ 0205651C 902a80e5
    ldr      r0, [r1]                 @ 02056520 000091e5
    add      r0, r0, #0x1000          @ 02056524 010a80e2
    ldr      r1, [r0, #0x344]         @ 02056528 441390e5
    cmp      r1, #0                   @ 0205652C 000051e3
    addeq    sp, sp, #8               @ 02056530 08d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02056534 f087bd08
    mov      r0, r6                   @ 02056538 0600a0e1
    blx      r1                       @ 0205653C 31ff2fe1
    add      sp, sp, #8               @ 02056540 08d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02056544 f087bde8
    .word    0x02167140          @ 02056548
    .word    0x00000857          @ 0205654C
    .word    0x0211C2E0          @ 02056550 | ptr to string "!SDWWayport2FREESPOTNINTENDOWFC"

@ ======================================================================
@ thunk_02056554  [arm]  addr=0x02056554 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02056554:
    .arm
    ldr      r0, [pc]                 @ 02056554 00009fe5
    bx       lr                       @ 02056558 1eff2fe1
    .word    0x00001DA0          @ 0205655C

@ ======================================================================
@ sub_02056560  [arm]  addr=0x02056560 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02056554, sub_02007F88, sub_0201A46C, thunk_02012594
@   - Called from 0 known site(s)
@ ======================================================================
sub_02056560:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02056560 f8402de9
    movs     r6, r1                   @ 02056564 0160b0e1
    mov      r5, r2                   @ 02056568 0250a0e1
    mvneq    r0, #0                   @ 0205656C 0000e003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02056570 f880bd08
    ldr      r7, [pc, #0x60]          @ 02056574 60709fe5
    str      r0, [r7]                 @ 02056578 000087e5
    bl       thunk_02056554           @ 0205657C f4ffffeb
    mov      r2, r0                   @ 02056580 0020a0e1
    mov      r4, #0                   @ 02056584 0040a0e3
    ldr      r0, [r7]                 @ 02056588 000097e5
    mov      r1, r4                   @ 0205658C 0410a0e1
    bl       sub_02007F88             @ 02056590 7cc6feeb
    ldr      r0, [r7]                 @ 02056594 000097e5
    ldr      r1, [pc, #0x40]          @ 02056598 40109fe5
    add      r0, r0, #0x1000          @ 0205659C 010a80e2
    str      r4, [r0, #0xa90]         @ 020565A0 904a80e5
    ldr      r0, [r7]                 @ 020565A4 000097e5
    add      r0, r0, #0x1a00          @ 020565A8 1a0c80e2
    strh     r4, [r0, #0x94]          @ 020565AC b449c0e1
    ldr      r0, [r7]                 @ 020565B0 000097e5
    add      r0, r0, #0x96            @ 020565B4 960080e2
    add      r0, r0, #0x1a00          @ 020565B8 1a0c80e2
    bl       sub_0201A46C             @ 020565BC aa0fffeb
    ldr      r0, [r7]                 @ 020565C0 000097e5
    mov      r1, r6                   @ 020565C4 0610a0e1
    mov      r2, r5                   @ 020565C8 0520a0e1
    bl       thunk_02012594           @ 020565CC f0effeeb
    cmp      r0, #2                   @ 020565D0 020050e3
    moveq    r0, r4                   @ 020565D4 0400a001
    pop      {r3, r4, r5, r6, r7, pc} @ 020565D8 f880bde8
    .word    0x02167140          @ 020565DC
    .word    0x0000A001          @ 020565E0

@ ======================================================================
@ sub_020565E4  [arm]  addr=0x020565E4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02012648
@   - Called from 0 known site(s)
@ ======================================================================
sub_020565E4:
    .arm
    push     {r4, lr}                 @ 020565E4 10402de9
    cmp      r0, #0                   @ 020565E8 000050e3
    mvneq    r0, #0                   @ 020565EC 0000e003
    popeq    {r4, pc}                 @ 020565F0 1080bd08
    ldr      r2, [pc, #0x24]          @ 020565F4 24209fe5
    mov      r3, #3                   @ 020565F8 0330a0e3
    ldr      r1, [r2]                 @ 020565FC 001092e5
    mov      r4, #0                   @ 02056600 0040a0e3
    add      r1, r1, #0x1000          @ 02056604 011a81e2
    str      r3, [r1, #0xa90]         @ 02056608 903a81e5
    str      r4, [r2]                 @ 0205660C 004082e5
    bl       sub_02012648             @ 02056610 0cf0feeb
    cmp      r0, #2                   @ 02056614 020050e3
    moveq    r0, r4                   @ 02056618 0400a001
    pop      {r4, pc}                 @ 0205661C 1080bde8
    .word    0x02167140          @ 02056620

@ ======================================================================
@ sub_02056624  [arm]  addr=0x02056624 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020120A0, sub_020121E8, sub_02007F88, sub_02012874
@   - Called from 0 known site(s)
@ ======================================================================
sub_02056624:
    .arm
    push     {r4, r5, r6, lr}         @ 02056624 70402de9
    movs     r6, r0                   @ 02056628 0060b0e1
    mvneq    r0, #0                   @ 0205662C 0000e003
    popeq    {r4, r5, r6, pc}         @ 02056630 7080bd08
    ldr      r4, [pc, #0x98]          @ 02056634 98409fe5
    mov      r1, #0x400               @ 02056638 011ba0e3
    ldr      r0, [r4]                 @ 0205663C 000094e5
    add      r2, r0, #0xf00           @ 02056640 0f2c80e2
    add      r0, r0, #0x1000          @ 02056644 010a80e2
    str      r2, [r0, #0x300]         @ 02056648 002380e5
    ldr      r0, [r4]                 @ 0205664C 000094e5
    add      r0, r0, #0x1300          @ 02056650 130c80e2
    strh     r1, [r0, #4]             @ 02056654 b410c0e1
    bl       sub_020120A0             @ 02056658 90eefeeb
    ldr      r1, [r4]                 @ 0205665C 001094e5
    add      r1, r1, #0x1300          @ 02056660 131c81e2
    strh     r0, [r1, #6]             @ 02056664 b600c1e1
    bl       sub_020121E8             @ 02056668 deeefeeb
    ldr      r1, [r4]                 @ 0205666C 001094e5
    mov      r5, #1                   @ 02056670 0150a0e3
    add      r1, r1, #0x1300          @ 02056674 131c81e2
    strh     r0, [r1, #8]             @ 02056678 b800c1e1
    ldr      r0, [r4]                 @ 0205667C 000094e5
    mov      r1, #0xff                @ 02056680 ff10a0e3
    add      r0, r0, #0x1300          @ 02056684 130c80e2
    strh     r5, [r0, #0x10]          @ 02056688 b051c0e1
    ldr      r0, [r4]                 @ 0205668C 000094e5
    mov      r2, #6                   @ 02056690 0620a0e3
    add      r0, r0, #0xa             @ 02056694 0a0080e2
    add      r0, r0, #0x1300          @ 02056698 130c80e2
    bl       sub_02007F88             @ 0205669C 39c6feeb
    ldr      r1, [r4]                 @ 020566A0 001094e5
    ldr      r0, [pc, #0x2c]          @ 020566A4 2c009fe5 | func pointer
    add      r1, r1, #0x1000          @ 020566A8 011a81e2
    str      r6, [r1, #0x344]         @ 020566AC 446381e5
    ldr      r1, [r4]                 @ 020566B0 001094e5
    add      r1, r1, #0x1000          @ 020566B4 011a81e2
    str      r5, [r1, #0xa90]         @ 020566B8 905a81e5
    ldr      r1, [r4]                 @ 020566BC 001094e5
    add      r1, r1, #0x1300          @ 020566C0 131c81e2
    bl       sub_02012874             @ 020566C4 6af0feeb
    cmp      r0, #2                   @ 020566C8 020050e3
    moveq    r0, #0                   @ 020566CC 0000a003
    pop      {r4, r5, r6, pc}         @ 020566D0 7080bde8
    .word    0x02167140          @ 020566D4
    .word    0x0205626C          @ 020566D8 | func pointer -> sub_0205626C

@ ======================================================================
@ sub_020566DC  [arm]  addr=0x020566DC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020129C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020566DC:
    .arm
    push     {r3, lr}                 @ 020566DC 08402de9
    cmp      r0, #0                   @ 020566E0 000050e3
    mvneq    r0, #0                   @ 020566E4 0000e003
    popeq    {r3, pc}                 @ 020566E8 0880bd08
    ldr      r1, [pc, #0x1c]          @ 020566EC 1c109fe5
    mov      r2, #2                   @ 020566F0 0220a0e3
    ldr      r1, [r1]                 @ 020566F4 001091e5
    add      r1, r1, #0x1000          @ 020566F8 011a81e2
    str      r2, [r1, #0xa90]         @ 020566FC 902a81e5
    bl       sub_020129C4             @ 02056700 aff0feeb
    cmp      r0, #2                   @ 02056704 020050e3
    moveq    r0, #0                   @ 02056708 0000a003
    pop      {r3, pc}                 @ 0205670C 0880bde8
    .word    0x02167140          @ 02056710

@ ======================================================================
@ sub_02056714  [arm]  addr=0x02056714 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02056750, sub_02056758
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056714:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02056714 f8402de9
    ldr      r7, [pc, #0x8c]          @ 02056718 8c709fe5
    mov      r6, r0                   @ 0205671C 0060a0e1
    ldr      r0, [r7]                 @ 02056720 000097e5
    mov      r5, r1                   @ 02056724 0150a0e1
    add      r0, r0, #0x1000          @ 02056728 010a80e2
    ldr      r1, [r0, #0xa90]         @ 0205672C 901a90e5
    cmp      r1, #2                   @ 02056730 020051e3
    mvnne    r0, #0                   @ 02056734 0000e013
    popne    {r3, r4, r5, r6, r7, pc} @ 02056738 f880bd18
    cmp      r6, #0                   @ 0205673C 000056e3
    blt      sub_02056750             @ 02056740 020000ba
    ldr      r0, [r0, #0xa88]         @ 02056744 880a90e5
    cmp      r6, r0                   @ 02056748 000056e1
    blt      sub_02056758             @ 0205674C 010000ba

@ ======================================================================
@ sub_02056750  [arm]  addr=0x02056750 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056750:
    .arm
    mvn      r0, #0                   @ 02056750 0000e0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02056754 f880bde8

@ ======================================================================
@ sub_02056758  [arm]  addr=0x02056758 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02007F88, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056758:
    .arm
    mov      r4, #0                   @ 02056758 0040a0e3
    mov      r0, r5                   @ 0205675C 0500a0e1
    mov      r1, r4                   @ 02056760 0410a0e1
    mov      r2, #0x78                @ 02056764 7820a0e3
    bl       sub_02007F88             @ 02056768 06c6feeb
    mov      r0, #1                   @ 0205676C 0100a0e3
    str      r0, [r5]                 @ 02056770 000085e5
    ldr      r0, [r7]                 @ 02056774 000097e5
    mov      r2, #0x70                @ 02056778 7020a0e3
    add      r0, r0, r6, lsl #1       @ 0205677C 860080e0
    add      r0, r0, #0x1a00          @ 02056780 1a0c80e2
    ldrh     r0, [r0, #0x48]          @ 02056784 b804d0e1
    add      r1, r5, #6               @ 02056788 061085e2
    strh     r0, [r5, #4]             @ 0205678C b400c5e1
    ldr      r0, [r7]                 @ 02056790 000097e5
    add      r0, r0, #0x348           @ 02056794 d20f80e2
    add      r0, r0, #0x1000          @ 02056798 010a80e2
    mla      r0, r6, r2, r0           @ 0205679C 960220e0
    bl       sub_02008100             @ 020567A0 56c6feeb
    mov      r0, r4                   @ 020567A4 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020567A8 f880bde8
    .word    0x02167140          @ 020567AC

@ ======================================================================
@ sub_020567B0  [arm]  addr=0x020567B0 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88
@   - Called from 0 known site(s)
@ ======================================================================
sub_020567B0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020567B0 f0412de9
    ldr      r1, [pc, #0x98]          @ 020567B4 98109fe5
    mov      r5, r0                   @ 020567B8 0050a0e1
    ldr      r1, [r1]                 @ 020567BC 001091e5
    add      r1, r1, #0x1000          @ 020567C0 011a81e2
    ldr      r1, [r1, #0xa90]         @ 020567C4 901a91e5
    cmp      r1, #2                   @ 020567C8 020051e3
    mvnne    r0, #0                   @ 020567CC 0000e013
    popne    {r4, r5, r6, r7, r8, pc} @ 020567D0 f081bd18
    mov      r6, #0                   @ 020567D4 0060a0e3
    mov      r1, r6                   @ 020567D8 0610a0e1
    mov      r2, #0x780               @ 020567DC 1e2da0e3
    bl       sub_02007F88             @ 020567E0 e8c5feeb
    mov      r4, r6                   @ 020567E4 0640a0e1
    mov      r0, #0x78                @ 020567E8 7800a0e3

@ ======================================================================
@ sub_020567EC  [arm]  addr=0x020567EC size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020567EC, sub_0205684C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020567EC:
    .arm
    mul      r1, r6, r0               @ 020567EC 960001e0
    add      r6, r6, #1               @ 020567F0 016086e2
    str      r4, [r5, r1]             @ 020567F4 014085e7
    cmp      r6, #0x10                @ 020567F8 100056e3
    blt      sub_020567EC             @ 020567FC faffffba
    ldr      r8, [pc, #0x4c]          @ 02056800 4c809fe5
    ldr      r0, [r8]                 @ 02056804 000098e5
    add      r0, r0, #0x1000          @ 02056808 010a80e2
    ldr      r0, [r0, #0xa88]         @ 0205680C 880a90e5
    cmp      r0, #0                   @ 02056810 000050e3
    ble      sub_0205684C             @ 02056814 0c0000da
    mov      r6, #0x78                @ 02056818 7860a0e3
    mvn      r7, #0                   @ 0205681C 0070e0e3

@ ======================================================================
@ sub_02056820  [arm]  addr=0x02056820 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02056714, sub_02056820
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056820:
    .arm
    mla      r1, r4, r6, r5           @ 02056820 945621e0
    mov      r0, r4                   @ 02056824 0400a0e1
    bl       sub_02056714             @ 02056828 b9ffffeb
    cmp      r0, r7                   @ 0205682C 070050e1
    beq      sub_0205684C             @ 02056830 0500000a
    ldr      r0, [r8]                 @ 02056834 000098e5
    add      r4, r4, #1               @ 02056838 014084e2
    add      r0, r0, #0x1000          @ 0205683C 010a80e2
    ldr      r0, [r0, #0xa88]         @ 02056840 880a90e5
    cmp      r4, r0                   @ 02056844 000054e1
    blt      sub_02056820             @ 02056848 f4ffffba

@ ======================================================================
@ sub_0205684C  [arm]  addr=0x0205684C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205684C:
    .arm
    mov      r0, #0                   @ 0205684C 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02056850 f081bde8
    .word    0x02167140          @ 02056854

@ ======================================================================
@ sub_02056858  [arm]  addr=0x02056858 size=0x160  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02057E00, sub_02057EA8, sub_020594E8, wifi_net_02056A5C, wifi_net_02056AD8, sub_02056B68, sub_02056DD0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056858:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02056858 f0412de9
    mov      r7, r0                   @ 0205685C 0070a0e1
    mov      r0, #0x10                @ 02056860 1000a0e3
    mvn      r5, #0                   @ 02056864 0050e0e3
    bl       sub_02057E00             @ 02056868 640500eb
    mov      r4, #1                   @ 0205686C 0140a0e3
    mov      r6, r0                   @ 02056870 0060a0e1
    mov      r0, r4                   @ 02056874 0400a0e1
    bl       sub_02057E00             @ 02056878 600500eb
    ldrb     r1, [r0, #0xb]           @ 0205687C 0b10d0e5
    bic      r1, r1, #0xf             @ 02056880 0f10c1e3
    orr      r1, r1, #1               @ 02056884 011081e3
    strb     r1, [r0, #0xb]           @ 02056888 0b10c0e5
    bl       sub_02057EA8             @ 0205688C 850500eb
    cmp      r0, #3                   @ 02056890 030050e3
    beq      loc_020568AC             @ 02056894 0400000a
    cmp      r0, #4                   @ 02056898 040050e3
    beq      loc_02056900             @ 0205689C 1700000a
    cmp      r0, #5                   @ 020568A0 050050e3
    beq      loc_0205694C             @ 020568A4 2800000a
    pop      {r4, r5, r6, r7, r8, pc} @ 020568A8 f081bde8
loc_020568AC:
    ldrh     r1, [r7, #0xa]           @ 020568AC ba10d7e1
    ldrb     r4, [r6, #0xd11]         @ 020568B0 114dd6e5
    cmp      r1, #0                   @ 020568B4 000051e3
    ldrbne   r0, [r7, #0xc]           @ 020568B8 0c00d715
    cmpne    r0, #0                   @ 020568BC 00005013
    bne      loc_020568D0             @ 020568C0 0200001a
    ldrh     r0, [r7, #0x36]          @ 020568C4 b603d7e1
    bl       sub_020594E8             @ 020568C8 060b00eb
    b        loc_02056990             @ 020568CC 2f0000ea
loc_020568D0:
    cmp      r1, #1                   @ 020568D0 010051e3
    cmpeq    r0, #0x20                @ 020568D4 20005003
    bne      loc_020568FC             @ 020568D8 0700001a
    ldrh     r0, [r7, #0x36]          @ 020568DC b603d7e1
    bl       sub_020594E8             @ 020568E0 000b00eb
loc_020568E4:
    ldrb     r1, [r6, #0xd10]         @ 020568E4 101dd6e5
    mov      r0, r7                   @ 020568E8 0700a0e1
    add      r2, r6, #0x300           @ 020568EC 032c86e2
    bl       wifi_net_02056A5C        @ 020568F0 590000eb
    mov      r5, r0                   @ 020568F4 0050a0e1
    b        loc_02056990             @ 020568F8 240000ea
loc_020568FC:
    b        loc_020568E4             @ 020568FC f8ffffea
loc_02056900:
    ldrb     r2, [r6, #0xd0f]         @ 02056900 0f2dd6e5
    mov      r1, #0xc0                @ 02056904 c010a0e3
    mov      r0, r7                   @ 02056908 0700a0e1
    mla      r1, r2, r1, r6           @ 0205690C 926121e0
    add      r1, r1, #0x400           @ 02056910 011b81e2
    ldrh     r2, [r1, #0xa6]          @ 02056914 b62ad1e1
    mov      r1, r6                   @ 02056918 0610a0e1
    sub      r2, r2, #1               @ 0205691C 012042e2
    and      r4, r2, #0xff            @ 02056920 ff4002e2
    bl       wifi_net_02056AD8        @ 02056924 6b0000eb
    movs     r5, r0                   @ 02056928 0050b0e1
    bmi      loc_02056990             @ 0205692C 1700004a
    ldrb     r1, [r6, #0xd0f]         @ 02056930 0f1dd6e5
    add      r0, r6, #0x47            @ 02056934 470086e2
    add      r2, r0, #0x400           @ 02056938 012b80e2
    ldrb     r0, [r2, r1, lsl #2]     @ 0205693C 0101d2e7
    orr      r0, r0, #0x80            @ 02056940 800080e3
    strb     r0, [r2, r1, lsl #2]     @ 02056944 0101c2e7
    b        loc_02056990             @ 02056948 100000ea
loc_0205694C:
    ldrb     r0, [r6, #0xd0f]         @ 0205694C 0f0dd6e5
    add      r1, r6, #0x300           @ 02056950 031c86e2
    mov      r8, #0x24                @ 02056954 2480a0e3
    mla      r2, r0, r8, r1           @ 02056958 901822e0
    mov      r1, r4                   @ 0205695C 0410a0e1
    mov      r0, r7                   @ 02056960 0700a0e1
    ldrb     r4, [r6, #0xd11]         @ 02056964 114dd6e5
    bl       wifi_net_02056A5C        @ 02056968 3b0000eb
    movs     r5, r0                   @ 0205696C 0050b0e1
    bmi      loc_02056990             @ 02056970 0600004a
    ldrb     r0, [r6, #0xd0f]         @ 02056974 0f0dd6e5
    add      r2, r6, #0x300           @ 02056978 032c86e2
    mul      r1, r0, r8               @ 0205697C 900801e0
    ldrb     r0, [r2, r1]             @ 02056980 0100d2e7
    bic      r0, r0, #0xf             @ 02056984 0f00c0e3
    orr      r0, r0, #1               @ 02056988 010080e3
    strb     r0, [r2, r1]             @ 0205698C 0100c2e7
loc_02056990:
    cmp      r5, #0                   @ 02056990 000055e3
    poplt    {r4, r5, r6, r7, r8, pc} @ 02056994 f081bdb8
    mov      r0, r5                   @ 02056998 0500a0e1
    mov      r1, r7                   @ 0205699C 0710a0e1
    mov      r2, r4                   @ 020569A0 0420a0e1
    mov      r3, r6                   @ 020569A4 0630a0e1
    bl       sub_02056B68             @ 020569A8 6e0000eb
    mov      r1, r6                   @ 020569AC 0610a0e1
    bl       sub_02056DD0             @ 020569B0 060100eb
    pop      {r4, r5, r6, r7, r8, pc} @ 020569B4 f081bde8

@ ======================================================================
@ wifi_net_020569B8  [arm]  addr=0x020569B8 size=0x9C  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02059F90, wifi_net_02059ED8
@   - Called from 3 known site(s)
@ ======================================================================
wifi_net_020569B8:
    .arm
    push     {r3, r4, r5, lr}         @ 020569B8 38402de9
    mov      r5, r0                   @ 020569BC 0050a0e1
    mov      r0, #0x10                @ 020569C0 1000a0e3
    bl       sub_02057E00             @ 020569C4 0d0500eb
    mov      r4, r0                   @ 020569C8 0040a0e1
    ldrb     r0, [r4, #0xd0c]         @ 020569CC 0c0dd4e5
    lsl      r0, r0, #0x1c            @ 020569D0 000ea0e1
    lsrs     r0, r0, #0x1c            @ 020569D4 200eb0e1
    beq      loc_020569E4             @ 020569D8 0100000a
    cmp      r0, #4                   @ 020569DC 040050e3
    bne      loc_02056A0C             @ 020569E0 0900001a
loc_020569E4:
    ldrh     r0, [r5, #0x2c]          @ 020569E4 bc02d5e1
    asr      r0, r0, #4               @ 020569E8 4002a0e1
    and      r0, r0, #1               @ 020569EC 010000e2
    cmp      r0, #1                   @ 020569F0 010050e3
    bne      loc_02056A0C             @ 020569F4 0400001a
    add      r0, r5, #0xc             @ 020569F8 0c0085e2
    bl       sub_02059F90             @ 020569FC 630d00eb
    cmp      r0, #1                   @ 02056A00 010050e3
    moveq    r0, #6                   @ 02056A04 0600a003
    popeq    {r3, r4, r5, pc}         @ 02056A08 3880bd08
loc_02056A0C:
    ldrb     r0, [r4, #0xd0c]         @ 02056A0C 0c0dd4e5
    lsl      r0, r0, #0x1c            @ 02056A10 000ea0e1
    lsrs     r0, r0, #0x1c            @ 02056A14 200eb0e1
    beq      loc_02056A24             @ 02056A18 0100000a
    cmp      r0, #5                   @ 02056A1C 050050e3
    bne      loc_02056A4C             @ 02056A20 0900001a
loc_02056A24:
    ldrh     r0, [r5, #0x2c]          @ 02056A24 bc02d5e1
    asr      r0, r0, #4               @ 02056A28 4002a0e1
    and      r0, r0, #1               @ 02056A2C 010000e2
    cmp      r0, #1                   @ 02056A30 010050e3
    bne      loc_02056A4C             @ 02056A34 0400001a
    add      r0, r5, #0xc             @ 02056A38 0c0085e2
    bl       wifi_net_02059ED8        @ 02056A3C 250d00eb
    cmp      r0, #1                   @ 02056A40 010050e3
    moveq    r0, #7                   @ 02056A44 0700a003
    popeq    {r3, r4, r5, pc}         @ 02056A48 3880bd08
loc_02056A4C:
    mvn      r0, #0                   @ 02056A4C 0000e0e3
    pop      {r3, r4, r5, pc}         @ 02056A50 3880bde8

@ ======================================================================
@ thunk_02056A54  [arm]  addr=0x02056A54 size=0x8  category=wifi_net (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02056A54:
    .arm
    mov      r0, #0                   @ 02056A54 0000a0e3
    bx       lr                       @ 02056A58 1eff2fe1

@ ======================================================================
@ wifi_net_02056A5C  [arm]  addr=0x02056A5C size=0x3C  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_net_020569B8, sub_02056AD0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02056A5C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02056A5C f8432de9
    mov      r6, r0                   @ 02056A60 0060a0e1
    ldrh     r3, [r6, #0xa]           @ 02056A64 ba30d6e1
    mov      r5, r1                   @ 02056A68 0150a0e1
    mov      r4, r2                   @ 02056A6C 0240a0e1
    cmp      r3, #0x20                @ 02056A70 200053e3
    bne      loc_02056A84             @ 02056A74 0200001a
    bl       wifi_net_020569B8        @ 02056A78 ceffffeb
    cmp      r0, #0                   @ 02056A7C 000050e3
    popgt    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02056A80 f883bdc8
loc_02056A84:
    cmp      r5, #0                   @ 02056A84 000055e3
    mov      r8, #0                   @ 02056A88 0080a0e3
    ble      sub_02056AD0             @ 02056A8C 0f0000da
    ldrh     sb, [r6, #0xa]           @ 02056A90 ba90d6e1
    and      r7, sb, #0xff            @ 02056A94 ff7009e2

@ ======================================================================
@ sub_02056A98  [arm]  addr=0x02056A98 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_0201EC70, sub_02056A98
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056A98:
    .arm
    ldrb     r0, [r4, #3]             @ 02056A98 0300d4e5
    cmp      r7, r0                   @ 02056A9C 000057e1
    bne      loc_02056AC0             @ 02056AA0 0600001a
    mov      r2, sb                   @ 02056AA4 0920a0e1
    add      r0, r6, #0xc             @ 02056AA8 0c0086e2
    add      r1, r4, #4               @ 02056AAC 041084e2
    bl       strlen_0201EC70          @ 02056AB0 6e20ffeb
    cmp      r0, #0                   @ 02056AB4 000050e3
    ldrbeq   r0, [r4, #1]             @ 02056AB8 0100d405
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02056ABC f883bd08
loc_02056AC0:
    add      r8, r8, #1               @ 02056AC0 018088e2
    cmp      r8, r5                   @ 02056AC4 050058e1
    add      r4, r4, #0x24            @ 02056AC8 244084e2
    blt      sub_02056A98             @ 02056ACC f1ffffba

@ ======================================================================
@ sub_02056AD0  [arm]  addr=0x02056AD0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056AD0:
    .arm
    mvn      r0, #0                   @ 02056AD0 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02056AD4 f883bde8

@ ======================================================================
@ wifi_net_02056AD8  [arm]  addr=0x02056AD8 size=0x44  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_net_020569B8, sub_02056B60
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02056AD8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02056AD8 f0472de9
    mov      sb, r0                   @ 02056ADC 0090a0e1
    ldrh     r2, [sb, #0xa]           @ 02056AE0 ba20d9e1
    mov      r8, r1                   @ 02056AE4 0180a0e1
    cmp      r2, #0x20                @ 02056AE8 200052e3
    bne      loc_02056AFC             @ 02056AEC 0200001a
    bl       wifi_net_020569B8        @ 02056AF0 b0ffffeb
    cmp      r0, #0                   @ 02056AF4 000050e3
    popgt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02056AF8 f087bdc8
loc_02056AFC:
    ldrb     r7, [r8, #0xd12]         @ 02056AFC 127dd8e5
    mov      r5, #0                   @ 02056B00 0050a0e3
    cmp      r7, #0                   @ 02056B04 000057e3
    ble      sub_02056B60             @ 02056B08 140000da
    ldrh     r6, [sb, #0xa]           @ 02056B0C ba60d9e1
    add      r0, r8, #0x7c            @ 02056B10 7c0088e2
    add      r4, r0, #0x400           @ 02056B14 014b80e2
    mov      sl, #0xc0                @ 02056B18 c0a0a0e3

@ ======================================================================
@ sub_02056B1C  [arm]  addr=0x02056B1C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201EC70, sub_02056B1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056B1C:
    .arm
    mul      r1, r5, sl               @ 02056B1C 950a01e0
    add      r0, r8, r1               @ 02056B20 010088e0
    add      r0, r0, #0x400           @ 02056B24 010b80e2
    ldrh     r0, [r0, #0x7a]          @ 02056B28 ba07d0e1
    cmp      r6, r0                   @ 02056B2C 000056e1
    bne      loc_02056B54             @ 02056B30 0700001a
    mov      r2, r6                   @ 02056B34 0620a0e1
    add      r0, sb, #0xc             @ 02056B38 0c0089e2
    add      r1, r4, r1               @ 02056B3C 011084e0
    bl       strlen_0201EC70          @ 02056B40 4a20ffeb
    cmp      r0, #0                   @ 02056B44 000050e3
    addeq    r0, r8, r5, lsl #2       @ 02056B48 05018800
    ldrbeq   r0, [r0, #0x445]         @ 02056B4C 4504d005
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02056B50 f087bd08
loc_02056B54:
    add      r5, r5, #1               @ 02056B54 015085e2
    cmp      r5, r7                   @ 02056B58 070055e1
    blt      sub_02056B1C             @ 02056B5C eeffffba

@ ======================================================================
@ sub_02056B60  [arm]  addr=0x02056B60 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056B60:
    .arm
    mvn      r0, #0                   @ 02056B60 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02056B64 f087bde8

@ ======================================================================
@ sub_02056B68  [arm]  addr=0x02056B68 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02056C8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056B68:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02056B68 f84f2de9
    sub      sp, sp, #0x18            @ 02056B6C 18d04de2
    ldrb     r4, [r3, #0xd12]         @ 02056B70 124dd3e5
    str      r0, [sp]                 @ 02056B74 00008de5
    mvn      r0, #0                   @ 02056B78 0000e0e3
    str      r3, [sp, #8]             @ 02056B7C 08308de5
    mov      r5, r1                   @ 02056B80 0150a0e1
    str      r2, [sp, #4]             @ 02056B84 04208de5
    cmp      r4, #0                   @ 02056B88 000054e3
    mov      r6, #1                   @ 02056B8C 0160a0e3
    str      r0, [sp, #0xc]           @ 02056B90 0c008de5
    mov      r7, #0                   @ 02056B94 0070a0e3
    ble      sub_02056C8C             @ 02056B98 3b0000da
    mov      r0, r3                   @ 02056B9C 0300a0e1
    add      r1, r0, #0x7c            @ 02056BA0 7c1080e2
    add      r2, r0, #0x74            @ 02056BA4 742080e2
    add      r0, r1, #0x400           @ 02056BA8 010b81e2
    str      r0, [sp, #0x14]          @ 02056BAC 14008de5
    add      r0, r2, #0x400           @ 02056BB0 010b82e2
    ldrb     fp, [r5, #4]             @ 02056BB4 04b0d5e5
    str      r0, [sp, #0x10]          @ 02056BB8 10008de5

@ ======================================================================
@ sub_02056BBC  [arm]  addr=0x02056BBC size=0xD0  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201EC70, sub_02056BBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056BBC:
    .arm
    mov      r0, #0xc0                @ 02056BBC c000a0e3
    mul      sb, r7, r0               @ 02056BC0 970009e0
    ldr      r0, [sp, #0x10]          @ 02056BC4 10009de5
    mov      r2, #0                   @ 02056BC8 0020a0e3
    add      sl, r0, sb               @ 02056BCC 09a080e0
    ldrb     r0, [r0, sb]             @ 02056BD0 0900d0e7
    mov      r8, r2                   @ 02056BD4 0280a0e1
    mov      r3, r2                   @ 02056BD8 0230a0e1
    cmp      fp, r0                   @ 02056BDC 00005be1
    ldrbeq   r1, [r5, #5]             @ 02056BE0 0510d505
    ldrbeq   r0, [sl, #1]             @ 02056BE4 0100da05
    mov      ip, r2                   @ 02056BE8 02c0a0e1
    mov      lr, r2                   @ 02056BEC 02e0a0e1
    cmpeq    r1, r0                   @ 02056BF0 00005101
    moveq    r8, r6                   @ 02056BF4 0680a001
    cmp      r8, #0                   @ 02056BF8 000058e3
    beq      loc_02056C10             @ 02056BFC 0300000a
    ldrb     r1, [r5, #6]             @ 02056C00 0610d5e5
    ldrb     r0, [sl, #2]             @ 02056C04 0200dae5
    cmp      r1, r0                   @ 02056C08 000051e1
    moveq    lr, r6                   @ 02056C0C 06e0a001
loc_02056C10:
    cmp      lr, #0                   @ 02056C10 00005ee3
    beq      loc_02056C28             @ 02056C14 0300000a
    ldrb     r1, [r5, #7]             @ 02056C18 0710d5e5
    ldrb     r0, [sl, #3]             @ 02056C1C 0300dae5
    cmp      r1, r0                   @ 02056C20 000051e1
    moveq    ip, r6                   @ 02056C24 06c0a001
loc_02056C28:
    cmp      ip, #0                   @ 02056C28 00005ce3
    beq      loc_02056C40             @ 02056C2C 0300000a
    ldrb     r1, [r5, #8]             @ 02056C30 0810d5e5
    ldrb     r0, [sl, #4]             @ 02056C34 0400dae5
    cmp      r1, r0                   @ 02056C38 000051e1
    moveq    r3, r6                   @ 02056C3C 0630a001
loc_02056C40:
    cmp      r3, #0                   @ 02056C40 000053e3
    beq      loc_02056C58             @ 02056C44 0300000a
    ldrb     r0, [sl, #5]             @ 02056C48 0500dae5
    ldrb     r1, [r5, #9]             @ 02056C4C 0910d5e5
    cmp      r1, r0                   @ 02056C50 000051e1
    moveq    r2, r6                   @ 02056C54 0620a001
loc_02056C58:
    cmp      r2, #0                   @ 02056C58 000052e3
    beq      loc_02056C80             @ 02056C5C 0700000a
    ldr      r0, [sp, #0x14]          @ 02056C60 14009de5
    ldrh     r2, [r5, #0xa]           @ 02056C64 ba20d5e1
    add      r1, r0, sb               @ 02056C68 091080e0
    add      r0, r5, #0xc             @ 02056C6C 0c0085e2
    bl       strlen_0201EC70          @ 02056C70 fe1fffeb
    cmp      r0, #0                   @ 02056C74 000050e3
    streq    r7, [sp, #0xc]           @ 02056C78 0c708d05
    beq      sub_02056C8C             @ 02056C7C 0200000a
loc_02056C80:
    add      r7, r7, #1               @ 02056C80 017087e2
    cmp      r7, r4                   @ 02056C84 040057e1
    blt      sub_02056BBC             @ 02056C88 cbffffba

@ ======================================================================
@ sub_02056C8C  [arm]  addr=0x02056C8C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02056CEC, sub_02056D4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056C8C:
    .arm
    ldr      r0, [sp, #0xc]           @ 02056C8C 0c009de5
    mov      r1, r5                   @ 02056C90 0510a0e1
    cmn      r0, #1                   @ 02056C94 010070e3
    bne      loc_02056CD4             @ 02056C98 0d00001a
    ldr      r0, [sp]                 @ 02056C9C 00009de5
    ldr      r2, [sp, #4]             @ 02056CA0 04209de5
    ldr      r3, [sp, #8]             @ 02056CA4 08309de5
    and      r0, r0, #0xff            @ 02056CA8 ff0000e2
    bl       sub_02056CEC             @ 02056CAC 0e0000eb
    ldr      r0, [sp, #8]             @ 02056CB0 08009de5
    ldrb     r0, [r0, #0xd12]         @ 02056CB4 120dd0e5
    cmp      r0, #0xa                 @ 02056CB8 0a0050e3
    addlo    r1, r0, #1               @ 02056CBC 01108032
    ldrlo    r0, [sp, #8]             @ 02056CC0 08009d35
    strblo   r1, [r0, #0xd12]         @ 02056CC4 121dc035
    mov      r0, #0xa                 @ 02056CC8 0a00a0e3
    str      r0, [sp, #0xc]           @ 02056CCC 0c008de5
    b        loc_02056CE0             @ 02056CD0 020000ea
loc_02056CD4:
    ldr      r2, [sp, #4]             @ 02056CD4 04209de5
    ldr      r3, [sp, #8]             @ 02056CD8 08309de5
    bl       sub_02056D4C             @ 02056CDC 1a0000eb
loc_02056CE0:
    ldr      r0, [sp, #0xc]           @ 02056CE0 0c009de5
    add      sp, sp, #0x18            @ 02056CE4 18d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02056CE8 f88fbde8

@ ======================================================================
@ sub_02056CEC  [arm]  addr=0x02056CEC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204EEB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056CEC:
    .arm
    push     {r4, lr}                 @ 02056CEC 10402de9
    ldrb     lr, [r3, #0xd0c]         @ 02056CF0 0cedd3e5
    add      ip, r3, #0x6c            @ 02056CF4 6cc083e2
    strb     r0, [ip, #0x401]         @ 02056CF8 0104cce5
    lsl      r0, lr, #0x1a            @ 02056CFC 0e0da0e1
    lsr      r0, r0, #0x1f            @ 02056D00 a00fa0e1
    cmp      r0, #1                   @ 02056D04 010050e3
    ldrh     r4, [r1, #2]             @ 02056D08 b240d1e1
    bne      loc_02056D24             @ 02056D0C 0400001a
    asr      r0, r4, #2               @ 02056D10 4401a0e1
    tst      r4, #2                   @ 02056D14 020014e3
    andne    r4, r0, #0xff            @ 02056D18 ff400012
    addeq    r0, r0, #0x19            @ 02056D1C 19008002
    andeq    r4, r0, #0xff            @ 02056D20 ff400002
loc_02056D24:
    ldrb     lr, [ip, #0x403]         @ 02056D24 03e4dce5
    mov      r0, r1                   @ 02056D28 0100a0e1
    and      r1, r2, #0x7f            @ 02056D2C 7f1002e2
    bic      r2, lr, #0x7f            @ 02056D30 7f20cee3
    orr      r2, r2, r1               @ 02056D34 012082e1
    add      r1, r3, #0xbf0           @ 02056D38 bf1e83e2
    strb     r4, [ip, #0x402]         @ 02056D3C 0244cce5
    strb     r2, [ip, #0x403]         @ 02056D40 0324cce5
    bl       sub_0204EEB0             @ 02056D44 59e0ffeb
    pop      {r4, pc}                 @ 02056D48 1080bde8

@ ======================================================================
@ sub_02056D4C  [arm]  addr=0x02056D4C size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02056DBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056D4C:
    .arm
    push     {r4, lr}                 @ 02056D4C 10402de9
    ldrb     r4, [r3, #0xd0c]         @ 02056D50 0c4dd3e5
    mov      ip, #0xc0                @ 02056D54 c0c0a0e3
    mul      ip, r0, ip               @ 02056D58 900c0ce0
    add      lr, r3, #0x44            @ 02056D5C 44e083e2
    lsl      r4, r4, #0x1a            @ 02056D60 044da0e1
    add      lr, lr, #0x400           @ 02056D64 01eb8ee2
    lsr      r4, r4, #0x1f            @ 02056D68 a44fa0e1
    cmp      r4, #1                   @ 02056D6C 010054e3
    add      r0, lr, r0, lsl #2       @ 02056D70 00018ee0
    add      r3, r3, #0x470           @ 02056D74 473e83e2
    ldrh     r4, [r1, #2]             @ 02056D78 b240d1e1
    bne      loc_02056D94             @ 02056D7C 0400001a
    tst      r4, #2                   @ 02056D80 020014e3
    asr      r4, r4, #2               @ 02056D84 4441a0e1
    andne    r4, r4, #0xff            @ 02056D88 ff400412
    addeq    r4, r4, #0x19            @ 02056D8C 19408402
    andeq    r4, r4, #0xff            @ 02056D90 ff400402
loc_02056D94:
    ldrb     lr, [r0, #2]             @ 02056D94 02e0d0e5
    and      r4, r4, #0xff            @ 02056D98 ff4004e2
    cmp      r4, lr                   @ 02056D9C 0e0054e1
    bls      sub_02056DBC             @ 02056DA0 0500009a
    strb     r4, [r0, #2]             @ 02056DA4 0240c0e5
    ldrb     lr, [r0, #3]             @ 02056DA8 03e0d0e5
    and      r2, r2, #0x7f            @ 02056DAC 7f2002e2
    bic      lr, lr, #0x7f            @ 02056DB0 7fe0cee3
    orr      r2, lr, r2               @ 02056DB4 02208ee1
    strb     r2, [r0, #3]             @ 02056DB8 0320c0e5

@ ======================================================================
@ sub_02056DBC  [arm]  addr=0x02056DBC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007ED8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056DBC:
    .arm
    mov      r0, r1                   @ 02056DBC 0100a0e1
    add      r1, r3, ip               @ 02056DC0 0c1083e0
    mov      r2, #0xc0                @ 02056DC4 c020a0e3
    bl       sub_02007ED8             @ 02056DC8 42c4feeb
    pop      {r4, pc}                 @ 02056DCC 1080bde8

@ ======================================================================
@ sub_02056DD0  [arm]  addr=0x02056DD0 size=0xB8  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02056A54, sub_02056EB4, sub_02056F0C, sub_02056E88, thunk_02056EB0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056DD0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02056DD0 f04f2de9
    sub      sp, sp, #0xc4            @ 02056DD4 c4d04de2
    mov      fp, r1                   @ 02056DD8 01b0a0e1
    mov      sl, r0                   @ 02056DDC 00a0a0e1
    add      r0, fp, #0x44            @ 02056DE0 44008be2
    add      r6, r0, #0x400           @ 02056DE4 016b80e2
    add      r7, fp, #0x470           @ 02056DE8 477e8be2
    subs     sb, sl, #1               @ 02056DEC 01905ae2
    mov      r5, #1                   @ 02056DF0 0150a0e3
    mov      r4, #0xc0                @ 02056DF4 c040a0e3
    bmi      loc_02056F90             @ 02056DF8 6400004a
loc_02056DFC:
    ldrb     r0, [fp, #0xd0c]         @ 02056DFC 0c0ddbe5
    mov      r8, #0                   @ 02056E00 0080a0e3
    lsl      r0, r0, #0x18            @ 02056E04 000ca0e1
    lsr      r0, r0, #0x1f            @ 02056E08 a00fa0e1
    cmp      r0, #1                   @ 02056E0C 010050e3
    bne      loc_02056E48             @ 02056E10 0c00001a
    mla      r0, sl, r4, r7           @ 02056E14 9a7420e0
    bl       thunk_02056A54           @ 02056E18 0dffffeb
    cmp      r0, #1                   @ 02056E1C 010050e3
    bne      loc_02056E48             @ 02056E20 0800001a
    add      r0, r6, sl, lsl #2       @ 02056E24 0a0186e0
    ldrb     r1, [r0, #2]             @ 02056E28 0210d0e5
    add      r0, r6, sb, lsl #2       @ 02056E2C 090186e0
    ldrb     r0, [r0, #2]             @ 02056E30 0200d0e5
    cmp      r1, r0                   @ 02056E34 000051e1
    bhs      loc_02056E40             @ 02056E38 0000002a
    b        loc_02056EE0             @ 02056E3C 270000ea
loc_02056E40:
    mov      r8, r5                   @ 02056E40 0580a0e1
    b        sub_02056F0C             @ 02056E44 300000ea
loc_02056E48:
    add      r1, r6, sl, lsl #2       @ 02056E48 0a1186e0
    ldrb     r0, [r1, #1]             @ 02056E4C 0100d1e5
    cmp      r0, #7                   @ 02056E50 070050e3
    blo      sub_02056EB4             @ 02056E54 1600003a
    cmp      r0, #0xa                 @ 02056E58 0a0050e3
    bhi      sub_02056EB4             @ 02056E5C 1400008a
    ldrb     r0, [r1, #2]             @ 02056E60 0200d1e5
    add      r1, r6, sb, lsl #2       @ 02056E64 091186e0
    ldrb     r3, [r1, #2]             @ 02056E68 0230d1e5
    cmp      r0, r3                   @ 02056E6C 030050e1
    blo      sub_02056F0C             @ 02056E70 2500003a
    ldrb     r2, [r1, #1]             @ 02056E74 0120d1e5
    cmp      r2, #7                   @ 02056E78 070052e3
    blo      sub_02056E88             @ 02056E7C 0100003a
    cmp      r2, #0xa                 @ 02056E80 0a0052e3
    bls      thunk_02056EB0           @ 02056E84 0900009a

@ ======================================================================
@ sub_02056E88  [arm]  addr=0x02056E88 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056E88:
    .arm
    add      r0, r6, sb, lsl #2       @ 02056E88 090186e0
    ldrb     r0, [r0, #3]             @ 02056E8C 0300d0e5
    ldrb     ip, [r6, sb, lsl #2]     @ 02056E90 09c1d6e7
    lsl      r1, r0, #0x18            @ 02056E94 001ca0e1
    add      r2, ip, r2               @ 02056E98 02208ce0
    add      r2, r3, r2               @ 02056E9C 022083e0
    lsl      r0, r0, #0x19            @ 02056EA0 800ca0e1
    add      r0, r2, r0, lsr #25      @ 02056EA4 a00c82e0
    adds     r0, r0, r1, lsr #31      @ 02056EA8 a10f90e0
    bne      sub_02056F0C             @ 02056EAC 1600001a

@ ======================================================================
@ thunk_02056EB0  [arm]  addr=0x02056EB0 size=0x4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02056EB0:
    .arm
    b        loc_02056E40             @ 02056EB0 e2ffffea

@ ======================================================================
@ sub_02056EB4  [arm]  addr=0x02056EB4 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02056EF8, thunk_02056A54
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056EB4:
    .arm
    add      r0, r6, sl, lsl #2       @ 02056EB4 0a0186e0
    ldrb     r2, [r0, #2]             @ 02056EB8 0220d0e5
    add      r1, r6, sb, lsl #2       @ 02056EBC 091186e0
    ldrb     r0, [r1, #2]             @ 02056EC0 0200d1e5
    cmp      r2, r0                   @ 02056EC4 000052e1
    blo      sub_02056EF8             @ 02056EC8 0a00003a
    ldrb     r0, [fp, #0xd0c]         @ 02056ECC 0c0ddbe5
    lsl      r0, r0, #0x18            @ 02056ED0 000ca0e1
    lsr      r0, r0, #0x1f            @ 02056ED4 a00fa0e1
    cmp      r0, #1                   @ 02056ED8 010050e3
    bne      loc_02056EF4             @ 02056EDC 0400001a
loc_02056EE0:
    mla      r0, sb, r4, r7           @ 02056EE0 997420e0
    bl       thunk_02056A54           @ 02056EE4 dafeffeb
    cmp      r0, #0                   @ 02056EE8 000050e3
    moveq    r8, r5                   @ 02056EEC 0580a001
    b        sub_02056F0C             @ 02056EF0 050000ea
loc_02056EF4:
    b        loc_02056E40             @ 02056EF4 d1ffffea

@ ======================================================================
@ sub_02056EF8  [arm]  addr=0x02056EF8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02056F0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02056EF8:
    .arm
    ldrb     r0, [r1, #1]             @ 02056EF8 0100d1e5
    cmp      r0, #7                   @ 02056EFC 070050e3
    blo      sub_02056F0C             @ 02056F00 0100003a
    cmp      r0, #0xa                 @ 02056F04 0a0050e3
    movls    r8, r5                   @ 02056F08 0580a091

@ ======================================================================
@ sub_02056F0C  [arm]  addr=0x02056F0C size=0xB0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02007ED8, sub_02007EC4
@   - Called from 2 known site(s)
@ ======================================================================
sub_02056F0C:
    .arm
    cmp      r8, #1                   @ 02056F0C 010058e3
    bne      loc_02056F88             @ 02056F10 1c00001a
    add      r8, r6, sb, lsl #2       @ 02056F14 098186e0
    mov      r0, r8                   @ 02056F18 0800a0e1
    add      r1, sp, #0               @ 02056F1C 00108de2
    mov      r2, #4                   @ 02056F20 0420a0e3
    bl       sub_02007ED8             @ 02056F24 ebc3feeb
    mov      r1, r8                   @ 02056F28 0810a0e1
    add      r8, r6, sl, lsl #2       @ 02056F2C 0a8186e0
    mov      r0, r8                   @ 02056F30 0800a0e1
    mov      r2, #4                   @ 02056F34 0420a0e3
    bl       sub_02007ED8             @ 02056F38 e6c3feeb
    mov      r1, r8                   @ 02056F3C 0810a0e1
    add      r0, sp, #0               @ 02056F40 00008de2
    mov      r2, #4                   @ 02056F44 0420a0e3
    bl       sub_02007ED8             @ 02056F48 e2c3feeb
    mul      r8, sb, r4               @ 02056F4C 990408e0
    add      r0, r7, r8               @ 02056F50 080087e0
    add      r1, sp, #4               @ 02056F54 04108de2
    mov      r2, r4                   @ 02056F58 0420a0e1
    bl       sub_02007ED8             @ 02056F5C ddc3feeb
    add      r1, r7, r8               @ 02056F60 081087e0
    mul      r8, sl, r4               @ 02056F64 9a0408e0
    add      r0, r7, r8               @ 02056F68 080087e0
    mov      r2, r4                   @ 02056F6C 0420a0e1
    bl       sub_02007ED8             @ 02056F70 d8c3feeb
    add      r1, r7, r8               @ 02056F74 081087e0
    add      r0, sp, #4               @ 02056F78 04008de2
    mov      r2, r4                   @ 02056F7C 0420a0e1
    bl       sub_02007ED8             @ 02056F80 d4c3feeb
    mov      sl, sb                   @ 02056F84 09a0a0e1
loc_02056F88:
    subs     sb, sb, #1               @ 02056F88 019059e2
    bpl      loc_02056DFC             @ 02056F8C 9affff5a
loc_02056F90:
    mov      r4, #0                   @ 02056F90 0040a0e3
    mov      r0, r4                   @ 02056F94 0400a0e1
    add      r1, r6, #0x28            @ 02056F98 281086e2
    mov      r2, #4                   @ 02056F9C 0420a0e3
    bl       sub_02007EC4             @ 02056FA0 c7c3feeb
    mov      r0, r4                   @ 02056FA4 0400a0e1
    add      r1, r7, #0x780           @ 02056FA8 1e1d87e2
    mov      r2, #0xc0                @ 02056FAC c020a0e3
    bl       sub_02007EC4             @ 02056FB0 c3c3feeb
    add      sp, sp, #0xc4            @ 02056FB4 c4d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02056FB8 f08fbde8

@ ======================================================================
@ sub_02056FBC  [arm]  addr=0x02056FBC size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02056858
@   - Called from 0 known site(s)
@ ======================================================================
sub_02056FBC:
    .arm
    push     {r4, lr}                 @ 02056FBC 10402de9
    mov      r4, r0                   @ 02056FC0 0040a0e1
    mov      r0, #0x10                @ 02056FC4 1000a0e3
    bl       sub_02057E00             @ 02056FC8 8c0300eb
    ldrsh    r1, [r4]                 @ 02056FCC f010d4e1
    cmp      r1, #5                   @ 02056FD0 050051e3
    bne      loc_02057034             @ 02056FD4 1600001a
    ldrsh    r1, [r4, #2]             @ 02056FD8 f210d4e1
    cmp      r1, #0                   @ 02056FDC 000051e3
    popeq    {r4, pc}                 @ 02056FE0 1080bd08
    ldr      r1, [r4, #8]             @ 02056FE4 081094e5
    cmp      r1, #0xd                 @ 02056FE8 0d0051e3
    beq      loc_02057004             @ 02056FEC 0400000a
    cmp      r1, #0xf                 @ 02056FF0 0f0051e3
    beq      loc_02057010             @ 02056FF4 0500000a
    cmp      r1, #0x11                @ 02056FF8 110051e3
    beq      loc_0205701C             @ 02056FFC 0600000a
    b        loc_02057028             @ 02057000 080000ea
loc_02057004:
    mov      r1, #1                   @ 02057004 0110a0e3
    strb     r1, [r0, #0xd14]         @ 02057008 141dc0e5
    pop      {r4, pc}                 @ 0205700C 1080bde8
loc_02057010:
    mov      r1, #2                   @ 02057010 0210a0e3
    strb     r1, [r0, #0xd14]         @ 02057014 141dc0e5
    pop      {r4, pc}                 @ 02057018 1080bde8
loc_0205701C:
    mov      r1, #3                   @ 0205701C 0310a0e3
    strb     r1, [r0, #0xd14]         @ 02057020 141dc0e5
    pop      {r4, pc}                 @ 02057024 1080bde8
loc_02057028:
    mov      r1, #4                   @ 02057028 0410a0e3
    strb     r1, [r0, #0xd14]         @ 0205702C 141dc0e5
    pop      {r4, pc}                 @ 02057030 1080bde8
loc_02057034:
    cmp      r1, #7                   @ 02057034 070051e3
    popne    {r4, pc}                 @ 02057038 1080bd18
    ldr      r0, [r4, #4]             @ 0205703C 040094e5
    bl       sub_02056858             @ 02057040 04feffeb
    pop      {r4, pc}                 @ 02057044 1080bde8

@ ======================================================================
@ sub_02057048  [arm]  addr=0x02057048 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020570C8, sub_0205E0B4, sub_0205DFE4, sub_0205715C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02057048:
    .arm
    push     {r4, lr}                 @ 02057048 10402de9
    mov      r4, r0                   @ 0205704C 0040a0e1
    ldrb     r0, [r4]                 @ 02057050 0000d4e5
    cmp      r0, #0xa                 @ 02057054 0a0050e3
    bhi      loc_0205708C             @ 02057058 0b00008a
    bl       sub_020570C8             @ 0205705C 190000eb
    cmp      r0, #1                   @ 02057060 010050e3
    moveq    r0, #0                   @ 02057064 0000a003
    strbeq   r0, [r4]                 @ 02057068 0000c405
    moveq    r0, #1                   @ 0205706C 0100a003
    popeq    {r4, pc}                 @ 02057070 1080bd08
    cmn      r0, #1                   @ 02057074 010070e3
    bne      loc_020570C0             @ 02057078 1000001a
    mov      r0, #0x12                @ 0205707C 1200a0e3
    strb     r0, [r4]                 @ 02057080 0000c4e5
    mov      r0, #1                   @ 02057084 0100a0e3
    pop      {r4, pc}                 @ 02057088 1080bde8
loc_0205708C:
    cmp      r0, #0xe                 @ 0205708C 0e0050e3
    bne      loc_020570A8             @ 02057090 0400001a
    bl       sub_0205E0B4             @ 02057094 061c00eb
    bl       sub_0205DFE4             @ 02057098 d11b00eb
    mov      r0, #0xc                 @ 0205709C 0c00a0e3
    strb     r0, [r4]                 @ 020570A0 0000c4e5
    b        loc_020570C0             @ 020570A4 050000ea
loc_020570A8:
    cmp      r0, #0x12                @ 020570A8 120050e3
    bhs      loc_020570C0             @ 020570AC 0300002a
    bl       sub_0205715C             @ 020570B0 290000eb
    cmp      r0, #1                   @ 020570B4 010050e3
    moveq    r0, #0xa                 @ 020570B8 0a00a003
    strbeq   r0, [r4]                 @ 020570BC 0000c405
loc_020570C0:
    mov      r0, #0                   @ 020570C0 0000a0e3
    pop      {r4, pc}                 @ 020570C4 1080bde8

@ ======================================================================
@ sub_020570C8  [arm]  addr=0x020570C8 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E570
@   - Called from 1 known site(s)
@ ======================================================================
sub_020570C8:
    .arm
    push     {r4, lr}                 @ 020570C8 10402de9
    bl       sub_0204E570             @ 020570CC 27ddffeb
    cmp      r0, #0xc                 @ 020570D0 0c0050e3
    addls    pc, pc, r0, lsl #2       @ 020570D4 00f18f90
    b        loc_02057154             @ 020570D8 1d0000ea
    .word    0xEA00000B          @ 020570DC
    .word    0xEA00000C          @ 020570E0
    .word    0xEA00001A          @ 020570E4
    .word    0xEA00000C          @ 020570E8
    .word    0xEA000018          @ 020570EC
    .word    0xEA000017          @ 020570F0
    .word    0xEA00000B          @ 020570F4
    .word    0xEA000015          @ 020570F8
    .word    0xEA000014          @ 020570FC
    .word    0xEA00000A          @ 02057100
    .word    0xEA000012          @ 02057104
    .word    0xEA00000C          @ 02057108
    .word    0xEA000009          @ 0205710C
    .word    0xE3A00001          @ 02057110
    .word    0xE8BD8010          @ 02057114
    .word    0xEBFFDB67          @ 02057118
    .word    0xEA00000C          @ 0205711C
    .word    0xEBFFDBBC          @ 02057120
    .word    0xEA00000A          @ 02057124
    .word    0xEBFFDC04          @ 02057128
    .word    0xEA000008          @ 0205712C
    .word    0xEBFFDC96          @ 02057130
    .word    0xEA000006          @ 02057134
    .word    0xEBFFDCC5          @ 02057138
    .word    0xEA000004          @ 0205713C
    .word    0xE3A04000          @ 02057140
    .word    0xE1A00004          @ 02057144
    .word    0xEB00035E          @ 02057148
    .word    0xE2440001          @ 0205714C
    .word    0xE8BD8010          @ 02057150
loc_02057154:
    mov      r0, #0                   @ 02057154 0000a0e3
    pop      {r4, pc}                 @ 02057158 1080bde8

@ ======================================================================
@ sub_0205715C  [arm]  addr=0x0205715C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02072F24, thunk_02073C54
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205715C:
    .arm
    push     {r3, lr}                 @ 0205715C 08402de9
    ldr      r0, [pc, #0x34]          @ 02057160 34009fe5 | ptr 0x021517FC
    ldr      r0, [r0]                 @ 02057164 000090e5
    cmp      r0, #0                   @ 02057168 000050e3
    moveq    r0, #1                   @ 0205716C 0100a003
    popeq    {r3, pc}                 @ 02057170 0880bd08
    bl       sub_02072F24             @ 02057174 6a6f00eb
    cmp      r0, #0                   @ 02057178 000050e3
    movne    r0, #0                   @ 0205717C 0000a013
    popne    {r3, pc}                 @ 02057180 0880bd18
    bl       thunk_02073C54           @ 02057184 b27200eb
    cmp      r0, #0                   @ 02057188 000050e3
    cmnne    r0, #0x27                @ 0205718C 27007013
    moveq    r0, #1                   @ 02057190 0100a003
    movne    r0, #0                   @ 02057194 0000a013
    pop      {r3, pc}                 @ 02057198 0880bde8
    .word    0x021517FC          @ 0205719C

@ ======================================================================
@ wifi_net_020571A0  [arm]  addr=0x020571A0 size=0x40  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02057EA8, sub_02057E00, wifi_net_020571E0, sub_020572D8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_020571A0:
    .arm
    push     {r4, lr}                 @ 020571A0 10402de9
    bl       sub_02057EA8             @ 020571A4 3f0300eb
    mov      r4, r0                   @ 020571A8 0040a0e1
    mov      r0, #0x10                @ 020571AC 1000a0e3
    bl       sub_02057E00             @ 020571B0 120300eb
    cmp      r4, #7                   @ 020571B4 070054e3
    beq      loc_020571C8             @ 020571B8 0200000a
    cmp      r4, #8                   @ 020571BC 080054e3
    beq      loc_020571D0             @ 020571C0 0200000a
    b        loc_020571D8             @ 020571C4 030000ea
loc_020571C8:
    bl       wifi_net_020571E0        @ 020571C8 040000eb
    b        loc_020571D4             @ 020571CC 000000ea
loc_020571D0:
    bl       sub_020572D8             @ 020571D0 400000eb
loc_020571D4:
    mov      r4, r0                   @ 020571D4 0040a0e1
loc_020571D8:
    mov      r0, r4                   @ 020571D8 0400a0e1
    pop      {r4, pc}                 @ 020571DC 1080bde8

@ ======================================================================
@ wifi_net_020571E0  [arm]  addr=0x020571E0 size=0xF8  category=wifi_net (inferred)
@   - Uses multiply instructions
@   - Calls: wifi_net_02057430, sub_02007F88, sub_020575F8
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_020571E0:
    .arm
    push     {r3, r4, r5, lr}         @ 020571E0 38402de9
    mov      r5, r0                   @ 020571E4 0050a0e1
    ldrb     r2, [r5, #0xd13]         @ 020571E8 132dd5e5
    add      r3, r5, #0x470           @ 020571EC 473e85e2
    mov      r1, #0xc0                @ 020571F0 c010a0e3
    mla      r4, r2, r1, r3           @ 020571F4 923124e0
    bl       wifi_net_02057430        @ 020571F8 8c0000eb
    add      r1, r5, #0xb8            @ 020571FC b81085e2
    strb     r0, [r5, #0xd0d]         @ 02057200 0d0dc5e5
    add      r0, r1, #0xc00           @ 02057204 030b81e2
    mov      r1, #0                   @ 02057208 0010a0e3
    mov      r2, #0x52                @ 0205720C 5220a0e3
    bl       sub_02007F88             @ 02057210 5cc3feeb
    add      r2, r5, #0xb8            @ 02057214 b82085e2
    ldrb     r1, [r5, #0xd0d]         @ 02057218 0d1dd5e5
    mov      r0, r5                   @ 0205721C 0500a0e1
    add      r2, r2, #0xc00           @ 02057220 032b82e2
    bl       sub_020575F8             @ 02057224 f30000eb
    cmp      r0, #0                   @ 02057228 000050e3
    ldrb     r0, [r5, #0xd0b]         @ 0205722C 0b0dd5e5
    bic      r0, r0, #0xc             @ 02057230 0c00c0e3
    beq      loc_02057294             @ 02057234 1600000a
    orr      r0, r0, #4               @ 02057238 040080e3
    strb     r0, [r5, #0xd0b]         @ 0205723C 0b0dc5e5
    ldrh     r0, [r4, #0x2c]          @ 02057240 bc02d4e1
    asr      r0, r0, #4               @ 02057244 4002a0e1
    tst      r0, #1                   @ 02057248 010010e3
    bne      loc_02057268             @ 0205724C 0500001a
    ldrb     r1, [r5, #0xd13]         @ 02057250 131dd5e5
    mov      r2, #3                   @ 02057254 0320a0e3
    mov      r0, #9                   @ 02057258 0900a0e3
    add      r1, r5, r1, lsl #2       @ 0205725C 011185e0
    strb     r2, [r1, #0x444]         @ 02057260 4424c1e5
    pop      {r3, r4, r5, pc}         @ 02057264 3880bde8
loc_02057268:
    ldrb     r0, [r5, #0xd0d]         @ 02057268 0d0dd5e5
    cmp      r0, #6                   @ 0205726C 060050e3
    ldrbeq   r0, [r4, #0x15]          @ 02057270 1500d405
    cmpeq    r0, #0                   @ 02057274 00005003
    bne      loc_020572C4             @ 02057278 1100001a
    ldrb     r1, [r5, #0xd13]         @ 0205727C 131dd5e5
    mov      r2, #3                   @ 02057280 0320a0e3
    mov      r0, #9                   @ 02057284 0900a0e3
    add      r1, r5, r1, lsl #2       @ 02057288 011185e0
    strb     r2, [r1, #0x444]         @ 0205728C 4424c1e5
    pop      {r3, r4, r5, pc}         @ 02057290 3880bde8
loc_02057294:
    strb     r0, [r5, #0xd0b]         @ 02057294 0b0dc5e5
    ldrh     r0, [r4, #0x2c]          @ 02057298 bc02d4e1
    asr      r0, r0, #4               @ 0205729C 4002a0e1
    and      r0, r0, #1               @ 020572A0 010000e2
    cmp      r0, #1                   @ 020572A4 010050e3
    bne      loc_020572C4             @ 020572A8 0500001a
    ldrb     r1, [r5, #0xd13]         @ 020572AC 131dd5e5
    mov      r2, #3                   @ 020572B0 0320a0e3
    mov      r0, #9                   @ 020572B4 0900a0e3
    add      r1, r5, r1, lsl #2       @ 020572B8 011185e0
    strb     r2, [r1, #0x444]         @ 020572BC 4424c1e5
    pop      {r3, r4, r5, pc}         @ 020572C0 3880bde8
loc_020572C4:
    mov      r0, #0                   @ 020572C4 0000a0e3
    strb     r0, [r5, #0xd15]         @ 020572C8 150dc5e5
    strb     r0, [r5, #0xd14]         @ 020572CC 140dc5e5
    mov      r0, #8                   @ 020572D0 0800a0e3
    pop      {r3, r4, r5, pc}         @ 020572D4 3880bde8

@ ======================================================================
@ sub_020572D8  [arm]  addr=0x020572D8 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204E570, sub_020575C0, sub_02057340
@   - Called from 1 known site(s)
@ ======================================================================
sub_020572D8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020572D8 f0412de9
    mov      r8, r0                   @ 020572DC 0080a0e1
    mov      r4, #0                   @ 020572E0 0040a0e3
    bl       sub_0204E570             @ 020572E4 a1dcffeb
    ldrb     r2, [r8, #0xd13]         @ 020572E8 132dd8e5
    mov      r1, #0xc0                @ 020572EC c010a0e3
    cmp      r0, #3                   @ 020572F0 030050e3
    add      r6, r8, #0x470           @ 020572F4 476e88e2
    smulbb   r5, r2, r1               @ 020572F8 820165e1
    bne      loc_020573DC             @ 020572FC 3600001a
    mov      r0, r8                   @ 02057300 0800a0e1
    bl       sub_020575C0             @ 02057304 ad0000eb
    ldrb     r1, [r8, #0xd15]         @ 02057308 151dd8e5
    mov      r7, r0                   @ 0205730C 0070a0e1
    add      r0, r1, #1               @ 02057310 010081e2
    and      r1, r0, #0xff            @ 02057314 ff1000e2
    strb     r0, [r8, #0xd15]         @ 02057318 150dc8e5
    cmp      r1, #3                   @ 0205731C 030051e3
    bls      sub_02057340             @ 02057320 0600009a
    ldrb     r0, [r8, #0xd13]         @ 02057324 130dd8e5
    strb     r4, [r8, #0xd15]         @ 02057328 154dc8e5
    mov      r1, #1                   @ 0205732C 0110a0e3
    add      r0, r8, r0, lsl #2       @ 02057330 000188e0
    strb     r1, [r0, #0x444]         @ 02057334 4414c0e5
    mov      r0, #9                   @ 02057338 0900a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205733C f081bde8

@ ======================================================================
@ sub_02057340  [arm]  addr=0x02057340 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020575DC, sub_0204E1E0, timer_02006A3C, sub_02057EC8, sub_02057428
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057340:
    .arm
    cmp      r1, #1                   @ 02057340 010051e3
    beq      loc_020573B8             @ 02057344 1b00000a
    ldrb     r0, [r8, #0xd14]         @ 02057348 140dd8e5
    cmp      r0, #1                   @ 0205734C 010050e3
    ldrbeq   r0, [r8, #0xd0b]         @ 02057350 0b0dd805
    biceq    r0, r0, #0xc             @ 02057354 0c00c003
    strbeq   r0, [r8, #0xd0b]         @ 02057358 0b0dc805
    beq      loc_020573B8             @ 0205735C 1500000a
    cmp      r0, #2                   @ 02057360 020050e3
    bne      loc_02057384             @ 02057364 0600001a
    ldrb     r0, [r8, #0xd13]         @ 02057368 130dd8e5
    strb     r4, [r8, #0xd15]         @ 0205736C 154dc8e5
    mov      r1, #3                   @ 02057370 0310a0e3
    add      r0, r8, r0, lsl #2       @ 02057374 000188e0
    strb     r1, [r0, #0x444]         @ 02057378 4414c0e5
    mov      r0, #9                   @ 0205737C 0900a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02057380 f081bde8
loc_02057384:
    cmp      r0, #3                   @ 02057384 030050e3
    bne      loc_020573A8             @ 02057388 0600001a
    ldrb     r0, [r8, #0xd13]         @ 0205738C 130dd8e5
    strb     r4, [r8, #0xd15]         @ 02057390 154dc8e5
    mov      r1, #4                   @ 02057394 0410a0e3
    add      r0, r8, r0, lsl #2       @ 02057398 000188e0
    strb     r1, [r0, #0x444]         @ 0205739C 4414c0e5
    mov      r0, #9                   @ 020573A0 0900a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020573A4 f081bde8
loc_020573A8:
    cmp      r1, #3                   @ 020573A8 030051e3
    ldrbeq   r0, [r8, #0xd0b]         @ 020573AC 0b0dd805
    biceq    r0, r0, #0xc             @ 020573B0 0c00c003
    strbeq   r0, [r8, #0xd0b]         @ 020573B4 0b0dc805
loc_020573B8:
    mov      r0, r8                   @ 020573B8 0800a0e1
    bl       sub_020575DC             @ 020573BC 860000eb
    mov      r2, r0                   @ 020573C0 0020a0e1
    add      r1, r8, #0xb8            @ 020573C4 b81088e2
    add      r0, r6, r5               @ 020573C8 050086e0
    add      r1, r1, #0xc00           @ 020573CC 031b81e2
    orr      r2, r7, r2               @ 020573D0 022087e1
    bl       sub_0204E1E0             @ 020573D4 81dbffeb
    b        sub_02057428             @ 020573D8 120000ea
loc_020573DC:
    cmp      r0, #9                   @ 020573DC 090050e3
    bne      loc_020573FC             @ 020573E0 0500001a
    strb     r4, [r8, #0xd15]         @ 020573E4 154dc8e5
    bl       timer_02006A3C           @ 020573E8 93bdfeeb
    str      r0, [r8, #0xcb0]         @ 020573EC b00c88e5
    str      r1, [r8, #0xcb4]         @ 020573F0 b41c88e5
    mov      r0, #0xa                 @ 020573F4 0a00a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020573F8 f081bde8
loc_020573FC:
    cmp      r0, #0xb                 @ 020573FC 0b0050e3
    bne      loc_02057414             @ 02057400 0300001a
    mov      r0, r4                   @ 02057404 0400a0e1
    bl       sub_02057EC8             @ 02057408 ae0200eb
    mov      r0, #0x11                @ 0205740C 1100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02057410 f081bde8
loc_02057414:
    ble      sub_02057428             @ 02057414 030000da
    mov      r0, #4                   @ 02057418 0400a0e3
    bl       sub_02057EC8             @ 0205741C a90200eb
    mov      r0, #0x11                @ 02057420 1100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 02057424 f081bde8

@ ======================================================================
@ sub_02057428  [arm]  addr=0x02057428 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057428:
    .arm
    mov      r0, #8                   @ 02057428 0800a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205742C f081bde8

@ ======================================================================
@ wifi_net_02057430  [arm]  addr=0x02057430 size=0xA0  category=wifi_net (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02058B4C, wifi_net_020569B8, sub_02058AF8, sub_020575B0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02057430:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02057430 f04f2de9
    sub      sp, sp, #0xc             @ 02057434 0cd04de2
    mov      sl, r0                   @ 02057438 00a0a0e1
    ldrb     r1, [sl, #0xd13]         @ 0205743C 131ddae5
    mov      sb, #0                   @ 02057440 0090a0e3
    add      r2, sl, #0x470           @ 02057444 472e8ae2
    mov      r0, #0xc0                @ 02057448 c000a0e3
    str      sb, [sp, #4]             @ 0205744C 04908de5
    mla      r5, r1, r0, r2           @ 02057450 912025e0
    bl       sub_02058B4C             @ 02057454 bc0500eb
    ldrb     r1, [sl, #0xd0c]         @ 02057458 0c1ddae5
    mov      r8, r0                   @ 0205745C 0080a0e1
    lsl      r0, r1, #0x19            @ 02057460 810ca0e1
    lsrs     r0, r0, #0x1f            @ 02057464 a00fb0e1
    bne      loc_0205754C             @ 02057468 3700001a
    ldrh     r0, [r5, #0xa]           @ 0205746C ba00d5e1
    cmp      r0, #0x20                @ 02057470 200050e3
    bne      loc_02057494             @ 02057474 0600001a
    mov      r0, r5                   @ 02057478 0500a0e1
    bl       wifi_net_020569B8        @ 0205747C 4dfdffeb
    cmp      r0, #0                   @ 02057480 000050e3
    str      r0, [sp, #4]             @ 02057484 04008de5
    addgt    sb, sb, #1               @ 02057488 019089c2
    strle    sb, [sp, #4]             @ 0205748C 04908dd5
    b        loc_020574B4             @ 02057490 070000ea
loc_02057494:
    cmp      r0, #8                   @ 02057494 080050e3
    bne      loc_020574B4             @ 02057498 0500001a
    mov      r0, r5                   @ 0205749C 0500a0e1
    bl       sub_02058AF8             @ 020574A0 940500eb
    cmp      r0, #0                   @ 020574A4 000050e3
    str      r0, [sp, #4]             @ 020574A8 04008de5
    addne    sb, sb, #1               @ 020574AC 01908912
    streq    sb, [sp, #4]             @ 020574B0 04908d05
loc_020574B4:
    cmp      r8, #0                   @ 020574B4 000058e3
    mov      r6, #0                   @ 020574B8 0060a0e3
    ble      sub_020575B0             @ 020574BC 3b0000da
    add      r0, sl, #0x304           @ 020574C0 c10f8ae2
    add      r4, sl, #0x300           @ 020574C4 034c8ae2
    add      fp, sl, #0x10c           @ 020574C8 43bf8ae2
    str      r0, [sp, #8]             @ 020574CC 08008de5

@ ======================================================================
@ sub_020574D0  [arm]  addr=0x020574D0 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201EC70, sub_020574D0, sub_020575A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020574D0:
    .arm
    mov      r0, #0x24                @ 020574D0 2400a0e3
    mul      r7, r6, r0               @ 020574D4 960007e0
    add      r0, sl, r7               @ 020574D8 07008ae0
    str      r0, [sp]                 @ 020574DC 00008de5
    ldrh     r2, [r5, #0xa]           @ 020574E0 ba20d5e1
    ldrb     r0, [r0, #0x303]         @ 020574E4 0303d0e5
    cmp      r2, r0                   @ 020574E8 000052e1
    bne      loc_0205753C             @ 020574EC 1200001a
    ldr      r1, [sp, #8]             @ 020574F0 08109de5
    add      r0, r5, #0xc             @ 020574F4 0c0085e2
    add      r1, r1, r7               @ 020574F8 071081e0
    bl       strlen_0201EC70          @ 020574FC db1dffeb
    cmp      r0, #0                   @ 02057500 000050e3
    bne      loc_0205753C             @ 02057504 0c00001a
    cmp      sb, #0                   @ 02057508 000059e3
    ldreq    r0, [sp]                 @ 0205750C 00009d05
    ldrbeq   r0, [r0, #0x301]         @ 02057510 0103d005
    streq    r0, [sp, #4]             @ 02057514 04008d05
    beq      loc_02057538             @ 02057518 0600000a
    ldrb     r0, [r4, r7]             @ 0205751C 0700d4e7
    bic      r0, r0, #0xf0            @ 02057520 f000c0e3
    orr      r0, r0, #0x10            @ 02057524 100080e3
    strb     r0, [r4, r7]             @ 02057528 0700c4e7
    ldrb     r0, [fp, #0xc00]         @ 0205752C 000cdbe5
    orr      r0, r0, #0x40            @ 02057530 400080e3
    strb     r0, [fp, #0xc00]         @ 02057534 000ccbe5
loc_02057538:
    add      sb, sb, #1               @ 02057538 019089e2
loc_0205753C:
    add      r6, r6, #1               @ 0205753C 016086e2
    cmp      r6, r8                   @ 02057540 080056e1
    blt      sub_020574D0             @ 02057544 e1ffffba
    b        sub_020575B0             @ 02057548 180000ea
loc_0205754C:
    mov      r5, sb                   @ 0205754C 0950a0e1
    cmp      r8, #0                   @ 02057550 000058e3
    ble      sub_020575A0             @ 02057554 110000da
    add      r3, sl, #0x300           @ 02057558 033c8ae2
    mov      r1, #0x24                @ 0205755C 2410a0e3

@ ======================================================================
@ sub_02057560  [arm]  addr=0x02057560 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02057560
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057560:
    .arm
    mul      r4, sb, r1               @ 02057560 990104e0
    ldrb     r0, [r3, r4]             @ 02057564 0400d3e7
    lsl      r2, r0, #0x18            @ 02057568 002ca0e1
    lsr      r2, r2, #0x1c            @ 0205756C 222ea0e1
    cmp      r2, #1                   @ 02057570 010052e3
    bne      loc_02057594             @ 02057574 0600001a
    cmp      r5, #0                   @ 02057578 000055e3
    biceq    r0, r0, #0xf0            @ 0205757C f000c003
    strbeq   r0, [r3, r4]             @ 02057580 0400c307
    addeq    r0, sl, r4               @ 02057584 04008a00
    ldrbeq   r0, [r0, #0x301]         @ 02057588 0103d005
    add      r5, r5, #1               @ 0205758C 015085e2
    streq    r0, [sp, #4]             @ 02057590 04008d05
loc_02057594:
    add      sb, sb, #1               @ 02057594 019089e2
    cmp      sb, r8                   @ 02057598 080059e1
    blt      sub_02057560             @ 0205759C efffffba

@ ======================================================================
@ sub_020575A0  [arm]  addr=0x020575A0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020575A0:
    .arm
    cmp      r5, #1                   @ 020575A0 010055e3
    ldrbeq   r0, [sl, #0xd0c]         @ 020575A4 0c0dda05
    biceq    r0, r0, #0x40            @ 020575A8 4000c003
    strbeq   r0, [sl, #0xd0c]         @ 020575AC 0c0dca05

@ ======================================================================
@ sub_020575B0  [arm]  addr=0x020575B0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020575B0:
    .arm
    ldr      r0, [sp, #4]             @ 020575B0 04009de5
    and      r0, r0, #0xff            @ 020575B4 ff0000e2
    add      sp, sp, #0xc             @ 020575B8 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020575BC f08fbde8

@ ======================================================================
@ sub_020575C0  [arm]  addr=0x020575C0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020575C0:
    .arm
    ldrb     r0, [r0, #0xd0b]         @ 020575C0 0b0dd0e5
    lsl      r0, r0, #0x1e            @ 020575C4 000fa0e1
    lsr      r0, r0, #0x1e            @ 020575C8 200fa0e1
    cmp      r0, #1                   @ 020575CC 010050e3
    moveq    r0, #0x30000             @ 020575D0 0308a003
    movne    r0, #0x20000             @ 020575D4 0208a013
    bx       lr                       @ 020575D8 1eff2fe1

@ ======================================================================
@ sub_020575DC  [arm]  addr=0x020575DC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020575DC:
    .arm
    ldrb     r0, [r0, #0xd0b]         @ 020575DC 0b0dd0e5
    lsl      r0, r0, #0x1c            @ 020575E0 000ea0e1
    lsr      r0, r0, #0x1e            @ 020575E4 200fa0e1
    cmp      r0, #1                   @ 020575E8 010050e3
    moveq    r0, #0xc0000             @ 020575EC 0307a003
    movne    r0, #0x80000             @ 020575F0 0207a013
    bx       lr                       @ 020575F4 1eff2fe1

@ ======================================================================
@ sub_020575F8  [arm]  addr=0x020575F8 size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020575F8:
    .arm
    push     {r4, lr}                 @ 020575F8 10402de9
    mov      r4, r2                   @ 020575FC 0240a0e1
    cmp      r1, #9                   @ 02057600 090051e3
    addls    pc, pc, r1, lsl #2       @ 02057604 01f18f90
    b        loc_020576C8             @ 02057608 2e0000ea
    .word    0xEA00000A          @ 0205760C
    .word    0xEA000008          @ 02057610
    .word    0xEA000006          @ 02057614
    .word    0xEA000012          @ 02057618
    .word    0xEA000010          @ 0205761C
    .word    0xEA00000E          @ 02057620
    .word    0xEA000014          @ 02057624
    .word    0xEA00001D          @ 02057628
    .word    0xEA000025          @ 0205762C
    .word    0xEA000024          @ 02057630
    .word    0xE2800C01          @ 02057634
    .word    0xE2800C01          @ 02057638
    .word    0xE5D020E6          @ 0205763C
    .word    0xE2800080          @ 02057640
    .word    0xE2841002          @ 02057644
    .word    0xE1A02F02          @ 02057648
    .word    0xE1A03F22          @ 0205764C
    .word    0xE3A02010          @ 02057650
    .word    0xE5C43000          @ 02057654
    .word    0xEBFEC2A8          @ 02057658
    .word    0xEA000019          @ 0205765C
    .word    0xE2800C01          @ 02057660
    .word    0xE2800C01          @ 02057664
    .word    0xE3A03001          @ 02057668
    .word    0xE28000D1          @ 0205766C
    .word    0xE2841002          @ 02057670
    .word    0xE3A02005          @ 02057674
    .word    0xEAFFFFF5          @ 02057678
    .word    0xE3A01002          @ 0205767C
    .word    0xE5C41000          @ 02057680
    .word    0xE5D01D13          @ 02057684
    .word    0xE280007C          @ 02057688
    .word    0xE2802B01          @ 0205768C
    .word    0xE3A000C0          @ 02057690
    .word    0xE0202091          @ 02057694
    .word    0xE2841002          @ 02057698
    .word    0xEB000A44          @ 0205769C
    .word    0xEA000008          @ 020576A0
    .word    0xE3A01002          @ 020576A4
    .word    0xE5C41000          @ 020576A8
    .word    0xE5D01D13          @ 020576AC
    .word    0xE280007C          @ 020576B0
    .word    0xE2802B01          @ 020576B4
    .word    0xE3A000C0          @ 020576B8
    .word    0xE0202091          @ 020576BC
    .word    0xE2841002          @ 020576C0
    .word    0xEB000A12          @ 020576C4
loc_020576C8:
    ldrb     r0, [r4]                 @ 020576C8 0000d4e5
    cmp      r0, #0                   @ 020576CC 000050e3
    movne    r0, #1                   @ 020576D0 0100a013
    moveq    r0, #0                   @ 020576D4 0000a003
    pop      {r4, pc}                 @ 020576D8 1080bde8

@ ======================================================================
@ sub_020576DC  [arm]  addr=0x020576DC size=0x1B8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, sub_02057C24, sub_0205F6F0, thunk_0204DD40, sub_02057894, sub_02057CD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020576DC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020576DC f84f2de9
    mov      sl, r0                   @ 020576E0 00a0a0e1
    mov      sb, #1                   @ 020576E4 0190a0e3
    mov      r5, #0xcc                @ 020576E8 cc50a0e3
    ldr      r2, [sl]                 @ 020576EC 00209ae5
    mov      r0, sb                   @ 020576F0 0900a0e1
    mov      r1, r5                   @ 020576F4 0510a0e1
    blx      r2                       @ 020576F8 32ff2fe1
    ldr      r4, [pc, #0x198]         @ 020576FC 98419fe5
    mov      r1, r0                   @ 02057700 0010a0e1
    mov      r8, #0                   @ 02057704 0080a0e3
    mov      r0, r8                   @ 02057708 0800a0e1
    mov      r2, r5                   @ 0205770C 0520a0e1
    str      r1, [r4, #0xc]           @ 02057710 0c1084e5
    bl       sub_02007EC4             @ 02057714 eac1feeb
    ldr      r3, [r4, #0xc]           @ 02057718 0c3094e5
    ldr      r1, [sl]                 @ 0205771C 00109ae5
    ldr      r7, [pc, #0x178]         @ 02057720 78719fe5
    str      r1, [r3]                 @ 02057724 001083e5
    ldr      r2, [sl, #4]             @ 02057728 04209ae5
    mov      r0, #0x10                @ 0205772C 1000a0e3
    str      r2, [r3, #4]             @ 02057730 042083e5
    strb     sb, [r3, #9]             @ 02057734 0990c3e5
    strb     sb, [r3, #0x16]          @ 02057738 1690c3e5
    mov      r1, r7                   @ 0205773C 0710a0e1
    strb     sb, [r3, #8]             @ 02057740 0890c3e5
    bl       sub_02057C24             @ 02057744 360100eb
    mov      r6, #0x2300              @ 02057748 236ca0e3
    str      r0, [r4, #0x10]          @ 0205774C 100084e5
    mov      r0, #2                   @ 02057750 0200a0e3
    mov      r1, r6                   @ 02057754 0610a0e1
    bl       sub_02057C24             @ 02057758 310100eb
    mov      r5, #0x58                @ 0205775C 5850a0e3
    str      r0, [r4]                 @ 02057760 000084e5
    mov      r0, #4                   @ 02057764 0400a0e3
    mov      r1, r5                   @ 02057768 0510a0e1
    bl       sub_02057C24             @ 0205776C 2c0100eb
    mov      fp, #0xc                 @ 02057770 0cb0a0e3
    str      r0, [r4, #4]             @ 02057774 040084e5
    mov      r0, #8                   @ 02057778 0800a0e3
    mov      r1, fp                   @ 0205777C 0b10a0e1
    bl       sub_02057C24             @ 02057780 270100eb
    str      r0, [r4, #8]             @ 02057784 080084e5
    ldr      r1, [r4, #0x10]          @ 02057788 101094e5
    mov      r2, r7                   @ 0205778C 0720a0e1
    mov      r0, r8                   @ 02057790 0800a0e1
    bl       sub_02007EC4             @ 02057794 cac1feeb
    ldr      r1, [r4]                 @ 02057798 001094e5
    mov      r0, r8                   @ 0205779C 0800a0e1
    mov      r2, r6                   @ 020577A0 0620a0e1
    bl       sub_02007EC4             @ 020577A4 c6c1feeb
    ldr      r1, [r4, #4]             @ 020577A8 041094e5
    mov      r2, r5                   @ 020577AC 0520a0e1
    mov      r0, r8                   @ 020577B0 0800a0e1
    bl       sub_02007EC4             @ 020577B4 c2c1feeb
    ldr      r1, [r4, #8]             @ 020577B8 081094e5
    mov      r2, fp                   @ 020577BC 0b20a0e1
    mov      r0, r8                   @ 020577C0 0800a0e1
    bl       sub_02007EC4             @ 020577C4 bec1feeb
    ldrb     r1, [sl, #8]             @ 020577C8 0810dae5
    ldr      r0, [r4, #0x10]          @ 020577CC 100094e5
    strb     r1, [r0, #0xd0a]         @ 020577D0 0a1dc0e5
    ldrb     r2, [r0, #0xd0b]         @ 020577D4 0b2dd0e5
    ldrb     r1, [sl, #9]             @ 020577D8 0910dae5
    bic      r2, r2, #3               @ 020577DC 0320c2e3
    and      r1, r1, #3               @ 020577E0 031001e2
    orr      r1, r2, r1               @ 020577E4 011082e1
    strb     r1, [r0, #0xd0b]         @ 020577E8 0b1dc0e5
    ldr      r1, [sl, #0xc]           @ 020577EC 0c109ae5
    str      r1, [r0, #0xd18]         @ 020577F0 181d80e5
    ldrb     r1, [sl, #0x10]          @ 020577F4 1010dae5
    strb     r1, [r0, #0xd1c]         @ 020577F8 1c1dc0e5
    ldr      r2, [r4, #8]             @ 020577FC 082094e5
    ldr      r1, [sl]                 @ 02057800 00109ae5
    str      r1, [r2]                 @ 02057804 001082e5
    ldr      r1, [sl, #4]             @ 02057808 04109ae5
    stmib    r2, {r1, r8}             @ 0205780C 020182e9
    ldrb     r2, [r0, #0xd0c]         @ 02057810 0c2dd0e5
    ldrb     r1, [sl, #0xa]           @ 02057814 0a10dae5
    bic      r2, r2, #0xf             @ 02057818 0f20c2e3
    and      r1, r1, #0xf             @ 0205781C 0f1001e2
    orr      r1, r2, r1               @ 02057820 011082e1
    strb     r1, [r0, #0xd0c]         @ 02057824 0c1dc0e5
    and      r1, r1, #0xff            @ 02057828 ff1001e2
    bic      r2, r1, #0x10            @ 0205782C 1020c1e3
    ldrb     r1, [sl, #0xb]           @ 02057830 0b10dae5
    lsl      r1, r1, #0x1c            @ 02057834 011ea0e1
    lsr      r1, r1, #0x1c            @ 02057838 211ea0e1
    lsl      r1, r1, #0x1f            @ 0205783C 811fa0e1
    orr      r1, r2, r1, lsr #27      @ 02057840 a11d82e1
    strb     r1, [r0, #0xd0c]         @ 02057844 0c1dc0e5
    and      r1, r1, #0xff            @ 02057848 ff1001e2
    bic      r2, r1, #0x20            @ 0205784C 2020c1e3
    ldrb     r1, [sl, #0xb]           @ 02057850 0b10dae5
    lsl      r1, r1, #0x18            @ 02057854 011ca0e1
    lsr      r1, r1, #0x1c            @ 02057858 211ea0e1
    lsl      r1, r1, #0x1f            @ 0205785C 811fa0e1
    orr      r1, r2, r1, lsr #26      @ 02057860 211d82e1
    strb     r1, [r0, #0xd0c]         @ 02057864 0c1dc0e5
    bl       sub_0205F6F0             @ 02057868 a01f00eb
    ldr      r0, [r4]                 @ 0205786C 000094e5
    mov      r1, r6                   @ 02057870 0610a0e1
    bl       thunk_0204DD40           @ 02057874 31d9ffeb
    cmp      r0, #1                   @ 02057878 010050e3
    beq      loc_02057888             @ 0205787C 0100000a
    cmp      r0, #4                   @ 02057880 040050e3
    ble      sub_02057894             @ 02057884 020000da
loc_02057888:
    bl       sub_02057CD8             @ 02057888 120100eb
    mov      r0, #0                   @ 0205788C 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02057890 f88fbde8

@ ======================================================================
@ sub_02057894  [arm]  addr=0x02057894 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057894:
    .arm
    mov      r0, sb                   @ 02057894 0900a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02057898 f88fbde8
    .word    0x02167144          @ 0205789C
    .word    0x00000D28          @ 020578A0

@ ======================================================================
@ sub_020578A4  [arm]  addr=0x020578A4 size=0xEC  category=unknown
@   - Contains a loop
@   - Calls: sub_02057EA8, thunk_020580C4, thunk_020580CC, sub_0205A484, sub_02057EC8, sub_020072F4, sub_020593C4, sub_02057E48 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020578A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020578A4 38402de9
    bl       sub_02057EA8             @ 020578A8 7e0100eb
    mov      r5, r0                   @ 020578AC 0050a0e1
    cmp      r5, #1                   @ 020578B0 010055e3
    bne      loc_020578EC             @ 020578B4 0c00001a
    bl       thunk_020580C4           @ 020578B8 010200eb
    cmp      r0, #0                   @ 020578BC 000050e3
    beq      loc_020578E0             @ 020578C0 0600000a
    bl       thunk_020580CC           @ 020578C4 000200eb
    cmp      r0, #0                   @ 020578C8 000050e3
    beq      loc_020578D8             @ 020578CC 0100000a
    bl       sub_0205A484             @ 020578D0 eb0a00eb
loc_020578D4:
    b        loc_02057950             @ 020578D4 1d0000ea
loc_020578D8:
    mov      r0, #8                   @ 020578D8 0800a0e3
    b        loc_020578E4             @ 020578DC 000000ea
loc_020578E0:
    mov      r0, #7                   @ 020578E0 0700a0e3
loc_020578E4:
    bl       sub_02057EC8             @ 020578E4 770100eb
    b        loc_0205794C             @ 020578E8 170000ea
loc_020578EC:
    cmp      r5, #7                   @ 020578EC 070055e3
    bhs      loc_02057914             @ 020578F0 0700002a
    bl       sub_020072F4             @ 020578F4 7ebefeeb
    mov      r4, r0                   @ 020578F8 0040a0e1
    bl       sub_020593C4             @ 020578FC b00600eb
    mov      r5, r0                   @ 02057900 0050a0e1
    bl       sub_02057E48             @ 02057904 4f0100eb
    mov      r0, r4                   @ 02057908 0400a0e1
    bl       sub_02007308             @ 0205790C 7dbefeeb
    b        loc_02057954             @ 02057910 0f0000ea
loc_02057914:
    cmp      r5, #9                   @ 02057914 090055e3
    bhs      loc_02057924             @ 02057918 0100002a
    bl       wifi_net_020571A0        @ 0205791C 1ffeffeb
    b        loc_020578D4             @ 02057920 ebffffea
loc_02057924:
    cmp      r5, #0xa                 @ 02057924 0a0055e3
    bhs      loc_02057934             @ 02057928 0100002a
    bl       sub_020592F0             @ 0205792C 6f0600eb
    b        loc_020578D4             @ 02057930 e7ffffea
loc_02057934:
    cmp      r5, #0x10                @ 02057934 100055e3
    bhs      loc_02057944             @ 02057938 0100002a
    bl       sub_0205A50C             @ 0205793C f20a00eb
    b        loc_020578D4             @ 02057940 e3ffffea
loc_02057944:
    cmp      r5, #0x11                @ 02057944 110055e3
    bne      loc_02057954             @ 02057948 0100001a
loc_0205794C:
    bl       sub_02058814             @ 0205794C b00300eb
loc_02057950:
    mov      r5, r0                   @ 02057950 0050a0e1
loc_02057954:
    mov      r0, r5                   @ 02057954 0500a0e1
    bl       sub_02057E48             @ 02057958 3a0100eb
    cmp      r5, #0x10                @ 0205795C 100055e3
    bne      loc_02057978             @ 02057960 0400001a
    bl       sub_02058024             @ 02057964 ae0100eb
    mov      r4, r0                   @ 02057968 0040a0e1
    bl       sub_02057FF0             @ 0205796C 9f0100eb
    mov      r0, r4                   @ 02057970 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02057974 3880bde8
loc_02057978:
    cmp      r5, #0x12                @ 02057978 120055e3
    movne    r0, #0                   @ 0205797C 0000a013
    popne    {r3, r4, r5, pc}         @ 02057980 3880bd18
    bl       sub_02057FF0             @ 02057984 990100eb
    mvn      r0, #0                   @ 02057988 0000e0e3
    pop      {r3, r4, r5, pc}         @ 0205798C 3880bde8

@ ======================================================================
@ sub_02057990  [arm]  addr=0x02057990 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057EA8, sub_02058838
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057990:
    .arm
    push     {r3, lr}                 @ 02057990 08402de9
    bl       sub_02057EA8             @ 02057994 430100eb
    cmp      r0, #1                   @ 02057998 010050e3
    movls    r0, #0                   @ 0205799C 0000a093
    popls    {r3, pc}                 @ 020579A0 0880bd98
    cmp      r0, #7                   @ 020579A4 070050e3
    movlo    r0, #1                   @ 020579A8 0100a033
    poplo    {r3, pc}                 @ 020579AC 0880bd38
    cmp      r0, #9                   @ 020579B0 090050e3
    moveq    r0, #4                   @ 020579B4 0400a003
    popeq    {r3, pc}                 @ 020579B8 0880bd08
    cmp      r0, #0xa                 @ 020579BC 0a0050e3
    movlo    r0, #2                   @ 020579C0 0200a033
    poplo    {r3, pc}                 @ 020579C4 0880bd38
    cmp      r0, #0xb                 @ 020579C8 0b0050e3
    moveq    r0, #4                   @ 020579CC 0400a003
    popeq    {r3, pc}                 @ 020579D0 0880bd08
    cmp      r0, #0x10                @ 020579D4 100050e3
    movlo    r0, #3                   @ 020579D8 0300a033
    poplo    {r3, pc}                 @ 020579DC 0880bd38
    moveq    r0, #5                   @ 020579E0 0500a003
    popeq    {r3, pc}                 @ 020579E4 0880bd08
    cmp      r0, #0x11                @ 020579E8 110050e3
    moveq    r0, #4                   @ 020579EC 0400a003
    popeq    {r3, pc}                 @ 020579F0 0880bd08
    bl       sub_02058838             @ 020579F4 8f0300eb
    pop      {r3, pc}                 @ 020579F8 0880bde8

@ ======================================================================
@ sub_020579FC  [arm]  addr=0x020579FC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057EA8, sub_02057A20
@   - Called from 3 known site(s)
@ ======================================================================
sub_020579FC:
    .arm
    push     {r4, lr}                 @ 020579FC 10402de9
    mov      r4, #0xff                @ 02057A00 ff40a0e3
    bl       sub_02057EA8             @ 02057A04 270100eb
    cmp      r0, #0xa                 @ 02057A08 0a0050e3
    blo      sub_02057A20             @ 02057A0C 0300003a
    cmp      r0, #0x10                @ 02057A10 100050e3
    ldrls    r0, [pc, #0xc]           @ 02057A14 0c009f95
    ldrls    r0, [r0, #0xc]           @ 02057A18 0c009095
    ldrbls   r4, [r0, #0x17]          @ 02057A1C 1740d095

@ ======================================================================
@ sub_02057A20  [arm]  addr=0x02057A20 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057A20:
    .arm
    mov      r0, r4                   @ 02057A20 0400a0e1
    pop      {r4, pc}                 @ 02057A24 1080bde8
    .word    0x02167144          @ 02057A28

@ ======================================================================
@ sub_02057A2C  [arm]  addr=0x02057A2C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057EA8, sub_02057A78, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057A2C:
    .arm
    push     {r3, r4, r5, lr}         @ 02057A2C 38402de9
    mov      r5, r0                   @ 02057A30 0050a0e1
    mov      r4, #0                   @ 02057A34 0040a0e3
    bl       sub_02057EA8             @ 02057A38 1a0100eb
    cmp      r0, #0xa                 @ 02057A3C 0a0050e3
    blo      sub_02057A78             @ 02057A40 0c00003a
    cmp      r0, #0x10                @ 02057A44 100050e3
    bhi      sub_02057A78             @ 02057A48 0a00008a
    ldr      r0, [pc, #0x2c]          @ 02057A4C 2c009fe5
    ldr      r2, [r0, #0xc]           @ 02057A50 0c2090e5
    ldrb     r0, [r2, #0x17]          @ 02057A54 1700d2e5
    cmp      r0, #4                   @ 02057A58 040050e3
    cmpne    r0, #8                   @ 02057A5C 08005013
    bne      sub_02057A78             @ 02057A60 0400001a
    mov      r1, r5                   @ 02057A64 0510a0e1
    add      r0, r2, #0x18            @ 02057A68 180082e2
    mov      r2, #0xa                 @ 02057A6C 0a20a0e3
    bl       sub_02008100             @ 02057A70 a2c1feeb
    mov      r4, #1                   @ 02057A74 0140a0e3

@ ======================================================================
@ sub_02057A78  [arm]  addr=0x02057A78 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057A78:
    .arm
    mov      r0, r4                   @ 02057A78 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02057A7C 3880bde8
    .word    0x02167144          @ 02057A80

@ ======================================================================
@ sub_02057A84  [arm]  addr=0x02057A84 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057EA8, sub_02057CD8, sub_02057048, sub_02057E48
@   - Called from 2 known site(s)
@ ======================================================================
sub_02057A84:
    .arm
    push     {r3, lr}                 @ 02057A84 08402de9
    bl       sub_02057EA8             @ 02057A88 060100eb
    strb     r0, [sp]                 @ 02057A8C 0000cde5
    ands     r0, r0, #0xff            @ 02057A90 ff0010e2
    cmpne    r0, #0x12                @ 02057A94 12005013
    bne      loc_02057AA8             @ 02057A98 0200001a
    bl       sub_02057CD8             @ 02057A9C 8d0000eb
    mov      r0, #1                   @ 02057AA0 0100a0e3
    pop      {r3, pc}                 @ 02057AA4 0880bde8
loc_02057AA8:
    add      r0, sp, #0               @ 02057AA8 00008de2
    bl       sub_02057048             @ 02057AAC 65fdffeb
    ldrb     r0, [sp]                 @ 02057AB0 0000dde5
    bl       sub_02057E48             @ 02057AB4 e30000eb
    mov      r0, #0                   @ 02057AB8 0000a0e3
    pop      {r3, pc}                 @ 02057ABC 0880bde8

@ ======================================================================
@ sub_02057AC0  [arm]  addr=0x02057AC0 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02008100, sub_02007F88, sub_02057B28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057AC0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02057AC0 f8402de9
    mov      r7, r0                   @ 02057AC4 0070a0e1
    mov      r0, #1                   @ 02057AC8 0100a0e3
    mov      r6, r1                   @ 02057ACC 0160a0e1
    mov      r5, r2                   @ 02057AD0 0250a0e1
    bl       sub_02057E00             @ 02057AD4 c90000eb
    mov      r4, r0                   @ 02057AD8 0040a0e1
    mov      r0, #0x10                @ 02057ADC 1000a0e3
    bl       sub_02057E00             @ 02057AE0 c60000eb
    ldr      r0, [sp, #0x18]          @ 02057AE4 18009de5
    mov      r2, #0xa                 @ 02057AE8 0a20a0e3
    cmp      r0, #0                   @ 02057AEC 000050e3
    beq      loc_02057B00             @ 02057AF0 0200000a
    add      r1, r4, #0x18            @ 02057AF4 181084e2
    bl       sub_02008100             @ 02057AF8 80c1feeb
    b        loc_02057B0C             @ 02057AFC 020000ea
loc_02057B00:
    add      r0, r4, #0x18            @ 02057B00 180084e2
    mov      r1, #0                   @ 02057B04 0010a0e3
    bl       sub_02007F88             @ 02057B08 1ec1feeb
loc_02057B0C:
    ldr      r3, [sp, #0x1c]          @ 02057B0C 1c309de5
    mov      r0, r7                   @ 02057B10 0700a0e1
    mov      r1, r6                   @ 02057B14 0610a0e1
    mov      r2, r5                   @ 02057B18 0520a0e1
    strb     r3, [r4, #0x22]          @ 02057B1C 2230c4e5
    bl       sub_02057B28             @ 02057B20 000000eb
    pop      {r3, r4, r5, r6, r7, pc} @ 02057B24 f880bde8

@ ======================================================================
@ sub_02057B28  [arm]  addr=0x02057B28 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02007F88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057B28:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02057B28 f0412de9
    mov      r8, r0                   @ 02057B2C 0080a0e1
    mov      r0, #0x10                @ 02057B30 1000a0e3
    mov      r7, r1                   @ 02057B34 0170a0e1
    mov      r6, r2                   @ 02057B38 0260a0e1
    bl       sub_02057E00             @ 02057B3C af0000eb
    mov      r4, r0                   @ 02057B40 0040a0e1
    ldrb     r2, [r4, #0xd0c]         @ 02057B44 0c2dd4e5
    mov      r5, #0                   @ 02057B48 0050a0e3
    mov      r1, r5                   @ 02057B4C 0510a0e1
    bic      r2, r2, #0xf             @ 02057B50 0f20c2e3
    orr      r3, r2, #1               @ 02057B54 013082e3
    mov      r2, #0xf0                @ 02057B58 f020a0e3
    strb     r3, [r4, #0xd0c]         @ 02057B5C 0c3dc4e5
    bl       sub_02007F88             @ 02057B60 08c1feeb

@ ======================================================================
@ sub_02057B64  [arm]  addr=0x02057B64 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057B64, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057B64:
    .arm
    ldrb     r1, [r8, r5]             @ 02057B64 0510d8e7
    cmp      r1, #0                   @ 02057B68 000051e3
    beq      loc_02057B84             @ 02057B6C 0400000a
    add      r0, r4, r5               @ 02057B70 050084e0
    add      r5, r5, #1               @ 02057B74 015085e2
    strb     r1, [r0, #0x40]          @ 02057B78 4010c0e5
    cmp      r5, #0x20                @ 02057B7C 200055e3
    blt      sub_02057B64             @ 02057B80 f7ffffba
loc_02057B84:
    cmp      r7, #0                   @ 02057B84 000057e3
    cmpne    r6, #0                   @ 02057B88 00005613
    ldrbeq   r0, [r4, #0xe6]          @ 02057B8C e600d405
    biceq    r0, r0, #3               @ 02057B90 0300c003
    strbeq   r0, [r4, #0xe6]          @ 02057B94 e600c405
    popeq    {r4, r5, r6, r7, r8, pc} @ 02057B98 f081bd08
    cmp      r6, #1                   @ 02057B9C 010056e3
    moveq    r2, #5                   @ 02057BA0 0520a003
    beq      loc_02057BB4             @ 02057BA4 0200000a
    mov      r2, #0xd                 @ 02057BA8 0d20a0e3
    cmp      r6, #2                   @ 02057BAC 020056e3
    movne    r2, #0x10                @ 02057BB0 1020a013
loc_02057BB4:
    mov      r0, r7                   @ 02057BB4 0700a0e1
    add      r1, r4, #0x80            @ 02057BB8 801084e2
    bl       sub_02008100             @ 02057BBC 4fc1feeb
    ldrb     r1, [r4, #0xe6]          @ 02057BC0 e610d4e5
    and      r0, r6, #0xff            @ 02057BC4 ff0006e2
    and      r0, r0, #3               @ 02057BC8 030000e2
    bic      r1, r1, #3               @ 02057BCC 0310c1e3
    orr      r0, r1, r0               @ 02057BD0 000081e1
    strb     r0, [r4, #0xe6]          @ 02057BD4 e600c4e5
    pop      {r4, r5, r6, r7, r8, pc} @ 02057BD8 f081bde8

@ ======================================================================
@ sub_02057BDC  [arm]  addr=0x02057BDC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02007ED8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02057BDC:
    .arm
    push     {r3, r4, r5, lr}         @ 02057BDC 38402de9
    mov      r5, r0                   @ 02057BE0 0050a0e1
    mov      r0, #0x10                @ 02057BE4 1000a0e3
    mov      r4, r1                   @ 02057BE8 0140a0e1
    bl       sub_02057E00             @ 02057BEC 830000eb
    mov      r1, r0                   @ 02057BF0 0010a0e1
    mov      r0, r4                   @ 02057BF4 0400a0e1
    add      r1, r1, r5, lsl #8       @ 02057BF8 051481e0
    mov      r2, #0xf0                @ 02057BFC f020a0e3
    bl       sub_02007ED8             @ 02057C00 b4c0feeb
    pop      {r3, r4, r5, pc}         @ 02057C04 3880bde8

@ ======================================================================
@ sub_02057C08  [arm]  addr=0x02057C08 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 0 known site(s)
@ ======================================================================
sub_02057C08:
    .arm
    push     {r3, lr}                 @ 02057C08 08402de9
    mov      r0, #0x10                @ 02057C0C 1000a0e3
    bl       sub_02057E00             @ 02057C10 7a0000eb
    ldrb     r1, [r0, #0xd0c]         @ 02057C14 0c1dd0e5
    bic      r1, r1, #0x80            @ 02057C18 8010c1e3
    strb     r1, [r0, #0xd0c]         @ 02057C1C 0c1dc0e5
    pop      {r3, pc}                 @ 02057C20 0880bde8

@ ======================================================================
@ sub_02057C24  [arm]  addr=0x02057C24 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057C24:
    .arm
    push     {r4, r5, r6, lr}         @ 02057C24 70402de9
    mov      r4, #1                   @ 02057C28 0140a0e3
    mov      r6, r0                   @ 02057C2C 0060a0e1
    mov      r0, r4                   @ 02057C30 0400a0e1
    mov      r5, r1                   @ 02057C34 0150a0e1
    bl       sub_02057E00             @ 02057C38 700000eb
    ldrb     r2, [r0, #8]             @ 02057C3C 0820d0e5
    tst      r2, r6                   @ 02057C40 060012e1
    movne    r0, #0                   @ 02057C44 0000a013
    popne    {r4, r5, r6, pc}         @ 02057C48 7080bd18
    and      r1, r6, #0xff            @ 02057C4C ff1006e2
    orr      r1, r2, r1               @ 02057C50 011082e1
    strb     r1, [r0, #8]             @ 02057C54 0810c0e5
    ldr      r2, [r0]                 @ 02057C58 002090e5
    mov      r0, r4                   @ 02057C5C 0400a0e1
    mov      r1, r5                   @ 02057C60 0510a0e1
    blx      r2                       @ 02057C64 32ff2fe1
    pop      {r4, r5, r6, pc}         @ 02057C68 7080bde8

@ ======================================================================
@ sub_02057C6C  [arm]  addr=0x02057C6C size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057C6C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02057C6C f8402de9
    mov      r4, #1                   @ 02057C70 0140a0e3
    mov      r7, r0                   @ 02057C74 0070a0e1
    mov      r0, r4                   @ 02057C78 0400a0e1
    mov      r6, r1                   @ 02057C7C 0160a0e1
    mov      r5, r2                   @ 02057C80 0250a0e1
    bl       sub_02057E00             @ 02057C84 5d0000eb
    cmp      r0, #0                   @ 02057C88 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02057C8C f880bd08
    ldrb     r2, [r0, #8]             @ 02057C90 0820d0e5
    tst      r2, r7                   @ 02057C94 070012e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02057C98 f880bd08
    mvn      r1, r7                   @ 02057C9C 0710e0e1
    and      r1, r1, #0xff            @ 02057CA0 ff1001e2
    and      r1, r2, r1               @ 02057CA4 011002e0
    strb     r1, [r0, #8]             @ 02057CA8 0810c0e5
    ldr      r3, [r0, #4]             @ 02057CAC 043090e5
    mov      r0, r4                   @ 02057CB0 0400a0e1
    mov      r1, r6                   @ 02057CB4 0610a0e1
    mov      r2, r5                   @ 02057CB8 0520a0e1
    blx      r3                       @ 02057CBC 33ff2fe1
    cmp      r7, #1                   @ 02057CC0 010057e3
    ldreq    r0, [pc, #8]             @ 02057CC4 08009f05
    moveq    r1, #0                   @ 02057CC8 0010a003
    streq    r1, [r0, #0xc]           @ 02057CCC 0c108005
    pop      {r3, r4, r5, r6, r7, pc} @ 02057CD0 f880bde8
    .word    0x02167144          @ 02057CD4

@ ======================================================================
@ sub_02057CD8  [arm]  addr=0x02057CD8 size=0x128  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 2 known site(s)
@ ======================================================================
sub_02057CD8:
    .arm
    push     {r3, r4, r5, lr}         @ 02057CD8 38402de9
    mov      r5, #1                   @ 02057CDC 0150a0e3
    mov      r0, r5                   @ 02057CE0 0500a0e1
    bl       sub_02057E00             @ 02057CE4 450000eb
    movs     r4, r0                   @ 02057CE8 0040b0e1
    popeq    {r3, r4, r5, pc}         @ 02057CEC 3880bd08
    ldrb     r0, [r4, #8]             @ 02057CF0 0800d4e5
    tst      r0, #0x10                @ 02057CF4 100010e3
    beq      loc_02057D24             @ 02057CF8 0900000a
    mov      r0, #0x10                @ 02057CFC 1000a0e3
    bl       sub_02057E00             @ 02057D00 3e0000eb
    ldrb     r3, [r4, #8]             @ 02057D04 0830d4e5
    mov      r1, r0                   @ 02057D08 0010a0e1
    ldr      r2, [pc, #0xe4]          @ 02057D0C e4209fe5
    and      r0, r3, #0xef            @ 02057D10 ef0003e2
    strb     r0, [r4, #8]             @ 02057D14 0800c4e5
    ldr      r3, [r4, #4]             @ 02057D18 043094e5
    mov      r0, r5                   @ 02057D1C 0500a0e1
    blx      r3                       @ 02057D20 33ff2fe1
loc_02057D24:
    ldrb     r0, [r4, #8]             @ 02057D24 0800d4e5
    tst      r0, #8                   @ 02057D28 080010e3
    beq      loc_02057D58             @ 02057D2C 0900000a
    mov      r0, #8                   @ 02057D30 0800a0e3
    bl       sub_02057E00             @ 02057D34 310000eb
    ldrb     r2, [r4, #8]             @ 02057D38 0820d4e5
    mov      r1, r0                   @ 02057D3C 0010a0e1
    mov      r0, #1                   @ 02057D40 0100a0e3
    and      r2, r2, #0xf7            @ 02057D44 f72002e2
    strb     r2, [r4, #8]             @ 02057D48 0820c4e5
    ldr      r3, [r4, #4]             @ 02057D4C 043094e5
    mov      r2, #0xc                 @ 02057D50 0c20a0e3
    blx      r3                       @ 02057D54 33ff2fe1
loc_02057D58:
    ldrb     r0, [r4, #8]             @ 02057D58 0800d4e5
    tst      r0, #4                   @ 02057D5C 040010e3
    beq      loc_02057D8C             @ 02057D60 0900000a
    mov      r0, #4                   @ 02057D64 0400a0e3
    bl       sub_02057E00             @ 02057D68 240000eb
    ldrb     r2, [r4, #8]             @ 02057D6C 0820d4e5
    mov      r1, r0                   @ 02057D70 0010a0e1
    mov      r0, #1                   @ 02057D74 0100a0e3
    and      r2, r2, #0xfb            @ 02057D78 fb2002e2
    strb     r2, [r4, #8]             @ 02057D7C 0820c4e5
    ldr      r3, [r4, #4]             @ 02057D80 043094e5
    mov      r2, #0x58                @ 02057D84 5820a0e3
    blx      r3                       @ 02057D88 33ff2fe1
loc_02057D8C:
    ldrb     r0, [r4, #8]             @ 02057D8C 0800d4e5
    tst      r0, #2                   @ 02057D90 020010e3
    beq      loc_02057DC0             @ 02057D94 0900000a
    mov      r0, #2                   @ 02057D98 0200a0e3
    bl       sub_02057E00             @ 02057D9C 170000eb
    ldrb     r2, [r4, #8]             @ 02057DA0 0820d4e5
    mov      r1, r0                   @ 02057DA4 0010a0e1
    mov      r0, #1                   @ 02057DA8 0100a0e3
    and      r2, r2, #0xfd            @ 02057DAC fd2002e2
    strb     r2, [r4, #8]             @ 02057DB0 0820c4e5
    ldr      r3, [r4, #4]             @ 02057DB4 043094e5
    mov      r2, #0x2300              @ 02057DB8 232ca0e3
    blx      r3                       @ 02057DBC 33ff2fe1
loc_02057DC0:
    ldrb     r0, [r4, #8]             @ 02057DC0 0800d4e5
    tst      r0, #1                   @ 02057DC4 010010e3
    popeq    {r3, r4, r5, pc}         @ 02057DC8 3880bd08
    and      r0, r0, #0xfe            @ 02057DCC fe0000e2
    strb     r0, [r4, #8]             @ 02057DD0 0800c4e5
    ldr      r3, [r4, #4]             @ 02057DD4 043094e5
    mov      r1, r4                   @ 02057DD8 0410a0e1
    mov      r0, #1                   @ 02057DDC 0100a0e3
    mov      r2, #0xcc                @ 02057DE0 cc20a0e3
    blx      r3                       @ 02057DE4 33ff2fe1
    ldr      r0, [pc, #0xc]           @ 02057DE8 0c009fe5
    mov      r1, #0                   @ 02057DEC 0010a0e3
    str      r1, [r0, #0xc]           @ 02057DF0 0c1080e5
    pop      {r3, r4, r5, pc}         @ 02057DF4 3880bde8
    .word    0x00000D28          @ 02057DF8
    .word    0x02167144          @ 02057DFC

@ ======================================================================
@ sub_02057E00  [arm]  addr=0x02057E00 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 31 known site(s)
@ ======================================================================
sub_02057E00:
    .arm
    ldr      r1, [pc, #0x3c]          @ 02057E00 3c109fe5
    tst      r0, #1                   @ 02057E04 010010e3
    ldrne    r0, [r1, #0xc]           @ 02057E08 0c009115
    bxne     lr                       @ 02057E0C 1eff2f11
    tst      r0, #2                   @ 02057E10 020010e3
    ldrne    r0, [r1]                 @ 02057E14 00009115
    bxne     lr                       @ 02057E18 1eff2f11
    tst      r0, #4                   @ 02057E1C 040010e3
    ldrne    r0, [r1, #4]             @ 02057E20 04009115
    bxne     lr                       @ 02057E24 1eff2f11
    tst      r0, #8                   @ 02057E28 080010e3
    ldrne    r0, [r1, #8]             @ 02057E2C 08009115
    bxne     lr                       @ 02057E30 1eff2f11
    tst      r0, #0x10                @ 02057E34 100010e3
    ldrne    r0, [r1, #0x10]          @ 02057E38 10009115
    moveq    r0, #0                   @ 02057E3C 0000a003
    bx       lr                       @ 02057E40 1eff2fe1
    .word    0x02167144          @ 02057E44

@ ======================================================================
@ sub_02057E48  [arm]  addr=0x02057E48 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057FE0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02057E48:
    .arm
    push     {r4, r5, r6, lr}         @ 02057E48 70402de9
    mov      r6, r0                   @ 02057E4C 0060a0e1
    mov      r0, #1                   @ 02057E50 0100a0e3
    bl       sub_02057E00             @ 02057E54 e9ffffeb
    mov      r5, r0                   @ 02057E58 0050a0e1
    mov      r0, #0x10                @ 02057E5C 1000a0e3
    bl       sub_02057E00             @ 02057E60 e6ffffeb
    mov      r4, r0                   @ 02057E64 0040a0e1
    strb     r6, [r5, #9]             @ 02057E68 0960c5e5
    cmp      r6, #0x10                @ 02057E6C 100056e3
    pophs    {r4, r5, r6, pc}         @ 02057E70 7080bd28
    ldrb     r0, [r5, #0x16]          @ 02057E74 1600d5e5
    cmp      r6, r0                   @ 02057E78 000056e1
    strbhi   r6, [r5, #0x16]          @ 02057E7C 1660c585
    cmphi    r6, #7                   @ 02057E80 07005683
    popls    {r4, r5, r6, pc}         @ 02057E84 7080bd98
    ldrb     r0, [r4, #0xd0d]         @ 02057E88 0d0dd4e5
    bl       sub_02057FE0             @ 02057E8C 530000eb
    strb     r0, [r5, #0x15]          @ 02057E90 1500c5e5
    ldrb     r0, [r4, #0xd13]         @ 02057E94 130dd4e5
    add      r0, r4, r0, lsl #2       @ 02057E98 000184e0
    ldrb     r0, [r0, #0x444]         @ 02057E9C 4404d0e5
    strb     r0, [r5, #0x14]          @ 02057EA0 1400c5e5
    pop      {r4, r5, r6, pc}         @ 02057EA4 7080bde8

@ ======================================================================
@ sub_02057EA8  [arm]  addr=0x02057EA8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_02057EA8:
    .arm
    ldr      r0, [pc, #0x14]          @ 02057EA8 14009fe5
    ldr      r0, [r0, #0xc]           @ 02057EAC 0c0090e5
    cmp      r0, #0                   @ 02057EB0 000050e3
    ldrbne   r0, [r0, #9]             @ 02057EB4 0900d015
    moveq    r0, #0                   @ 02057EB8 0000a003
    and      r0, r0, #0xff            @ 02057EBC ff0000e2
    bx       lr                       @ 02057EC0 1eff2fe1
    .word    0x02167144          @ 02057EC4

@ ======================================================================
@ sub_02057EC8  [arm]  addr=0x02057EC8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057EA8
@   - Called from 7 known site(s)
@ ======================================================================
sub_02057EC8:
    .arm
    push     {r3, r4, r5, lr}         @ 02057EC8 38402de9
    mov      r5, r0                   @ 02057ECC 0050a0e1
    mov      r0, #1                   @ 02057ED0 0100a0e3
    bl       sub_02057E00             @ 02057ED4 c9ffffeb
    mov      r4, r0                   @ 02057ED8 0040a0e1
    str      r5, [r4, #0xc]           @ 02057EDC 0c5084e5
    bl       sub_02057EA8             @ 02057EE0 f0ffffeb
    strb     r0, [r4, #0xa]           @ 02057EE4 0a00c4e5
    pop      {r3, r4, r5, pc}         @ 02057EE8 3880bde8

@ ======================================================================
@ sub_02057EEC  [arm]  addr=0x02057EEC size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057EEC:
    .arm
    ldr      r0, [pc, #8]             @ 02057EEC 08009fe5
    ldr      r0, [r0, #0xc]           @ 02057EF0 0c0090e5
    ldr      r0, [r0, #0xc]           @ 02057EF4 0c0090e5
    bx       lr                       @ 02057EF8 1eff2fe1
    .word    0x02167144          @ 02057EFC

@ ======================================================================
@ wifi_net_02057F00  [arm]  addr=0x02057F00 size=0x60  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02057FE0, sub_0204F124, cache_mpu_0200611C, wifi_net_02059F40
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02057F00:
    .arm
    push     {r3, r4, r5, lr}         @ 02057F00 38402de9
    ldr      r1, [pc, #0x90]          @ 02057F04 90109fe5
    ldr      r1, [r1, #0xc]           @ 02057F08 0c1091e5
    ldrb     r2, [r1, #0x22]          @ 02057F0C 2220d1e5
    cmp      r2, #0                   @ 02057F10 000052e3
    bne      loc_02057F20             @ 02057F14 0100001a
    bl       sub_02057FE0             @ 02057F18 300000eb
    mov      r2, r0                   @ 02057F1C 0020a0e1
loc_02057F20:
    ldr      r4, [pc, #0x74]          @ 02057F20 74409fe5
    mov      r0, #0                   @ 02057F24 0000a0e3
    ldr      r1, [r4, #0xc]           @ 02057F28 0c1094e5
    strb     r2, [r1, #0x17]          @ 02057F2C 1720c1e5
    bl       sub_0204F124             @ 02057F30 7bdcffeb
    movs     r5, r0                   @ 02057F34 0050b0e1
    beq      loc_02057F54             @ 02057F38 0500000a
    mov      r1, #0x20                @ 02057F3C 2010a0e3
    bl       cache_mpu_0200611C       @ 02057F40 75b8feeb
    ldr      r1, [r4, #0xc]           @ 02057F44 0c1094e5
    mov      r0, r5                   @ 02057F48 0500a0e1
    add      r1, r1, #0x18            @ 02057F4C 181081e2
    bl       wifi_net_02059F40        @ 02057F50 fa0700eb
loc_02057F54:
    ldr      r0, [pc, #0x40]          @ 02057F54 40009fe5
    mov      r1, #0                   @ 02057F58 0010a0e3
    ldr      r2, [r0, #0xc]           @ 02057F5C 0c2090e5

@ ======================================================================
@ sub_02057F60  [arm]  addr=0x02057F60 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057F78, sub_02057F8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057F60:
    .arm
    add      r0, r2, r1               @ 02057F60 010082e0
    ldrsb    r0, [r0, #0x18]          @ 02057F64 d801d0e1
    cmp      r0, #0x20                @ 02057F68 200050e3
    blt      sub_02057F78             @ 02057F6C 010000ba
    cmp      r0, #0x7e                @ 02057F70 7e0050e3
    ble      sub_02057F8C             @ 02057F74 040000da

@ ======================================================================
@ sub_02057F78  [arm]  addr=0x02057F78 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057F78:
    .arm
    add      r0, r2, #0x18            @ 02057F78 180082e2
    mov      r1, #0                   @ 02057F7C 0010a0e3
    mov      r2, #0xa                 @ 02057F80 0a20a0e3
    bl       sub_02007F88             @ 02057F84 ffbffeeb
    pop      {r3, r4, r5, pc}         @ 02057F88 3880bde8

@ ======================================================================
@ sub_02057F8C  [arm]  addr=0x02057F8C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057F60
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057F8C:
    .arm
    add      r1, r1, #1               @ 02057F8C 011081e2
    cmp      r1, #0xa                 @ 02057F90 0a0051e3
    blt      sub_02057F60             @ 02057F94 f1ffffba
    pop      {r3, r4, r5, pc}         @ 02057F98 3880bde8
    .word    0x02167144          @ 02057F9C

@ ======================================================================
@ sub_02057FA0  [arm]  addr=0x02057FA0 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057FE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057FA0:
    .arm
    push     {r4, r5, r6, lr}         @ 02057FA0 70402de9
    mov      r6, r0                   @ 02057FA4 0060a0e1
    mov      r0, #1                   @ 02057FA8 0100a0e3
    bl       sub_02057E00             @ 02057FAC 93ffffeb
    mov      r5, r0                   @ 02057FB0 0050a0e1
    mov      r0, #0x10                @ 02057FB4 1000a0e3
    bl       sub_02057E00             @ 02057FB8 90ffffeb
    mov      r4, r0                   @ 02057FBC 0040a0e1
    mov      r0, r6                   @ 02057FC0 0600a0e1
    bl       sub_02057FE0             @ 02057FC4 050000eb
    add      r0, r4, r0, lsl #8       @ 02057FC8 000484e0
    ldrb     r0, [r0, #0xe6]          @ 02057FCC e600d0e5
    lsl      r0, r0, #0x1e            @ 02057FD0 000fa0e1
    lsr      r0, r0, #0x1e            @ 02057FD4 200fa0e1
    strb     r0, [r5, #0x23]          @ 02057FD8 2300c5e5
    pop      {r4, r5, r6, pc}         @ 02057FDC 7080bde8

@ ======================================================================
@ sub_02057FE0  [arm]  addr=0x02057FE0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 6 known site(s)
@ ======================================================================
sub_02057FE0:
    .arm
    cmp      r0, #2                   @ 02057FE0 020050e3
    subhi    r0, r0, #3               @ 02057FE4 03004082
    andhi    r0, r0, #0xff            @ 02057FE8 ff000082
    bx       lr                       @ 02057FEC 1eff2fe1

@ ======================================================================
@ sub_02057FF0  [arm]  addr=0x02057FF0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057C6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02057FF0:
    .arm
    push     {r3, r4, r5, lr}         @ 02057FF0 38402de9
    ldr      r4, [pc, #0x24]          @ 02057FF4 24409fe5
    mov      r5, #8                   @ 02057FF8 0850a0e3
    ldr      r1, [r4, #8]             @ 02057FFC 081094e5
    mov      r0, r5                   @ 02058000 0500a0e1
    mov      r2, #0xc                 @ 02058004 0c20a0e3
    bl       sub_02057C6C             @ 02058008 17ffffeb
    ldr      r1, [r4, #0x10]          @ 0205800C 101094e5
    add      r2, r5, #0xd20           @ 02058010 d22e85e2
    mov      r0, #0x10                @ 02058014 1000a0e3
    bl       sub_02057C6C             @ 02058018 13ffffeb
    pop      {r3, r4, r5, pc}         @ 0205801C 3880bde8
    .word    0x02167144          @ 02058020

@ ======================================================================
@ sub_02058024  [arm]  addr=0x02058024 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020580B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058024:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02058024 f0472de9
    ldr      r0, [pc, #0x90]          @ 02058028 90009fe5
    mov      r1, #0xc0                @ 0205802C c010a0e3
    ldr      r8, [r0, #0x10]          @ 02058030 108090e5
    ldrb     r7, [r8, #0xd13]         @ 02058034 137dd8e5
    ldrb     r2, [r8, #0xd0d]         @ 02058038 0d2dd8e5
    add      r0, r8, #0x74            @ 0205803C 740088e2
    smulbb   r4, r7, r1               @ 02058040 870164e1
    add      r5, r0, #0x400           @ 02058044 015b80e2
    cmp      r2, #6                   @ 02058048 060052e3
    movhs    r0, #1                   @ 0205804C 0100a023
    pophs    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02058050 f087bd28
    ldrb     sb, [r8, #0xd12]         @ 02058054 129dd8e5
    mov      r6, #0                   @ 02058058 0060a0e3
    cmp      sb, #0                   @ 0205805C 000059e3
    bls      sub_020580B8             @ 02058060 1400009a
    mov      sl, r1                   @ 02058064 01a0a0e1

@ ======================================================================
@ sub_02058068  [arm]  addr=0x02058068 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: strlen_0201EC70, sub_02058068
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058068:
    .arm
    cmp      r6, r7                   @ 02058068 070056e1
    beq      loc_020580A8             @ 0205806C 0d00000a
    add      r0, r8, r6, lsl #2       @ 02058070 060188e0
    ldrb     r0, [r0, #0x445]         @ 02058074 4504d0e5
    cmp      r0, #6                   @ 02058078 060050e3
    bhs      loc_020580A8             @ 0205807C 0900002a
    mul      r1, r6, sl               @ 02058080 960a01e0
    add      r0, r8, r1               @ 02058084 010088e0
    add      r0, r0, #0x400           @ 02058088 010b80e2
    ldrh     r2, [r0, #0x7a]          @ 0205808C ba27d0e1
    add      r0, r5, r4               @ 02058090 040085e0
    add      r1, r5, r1               @ 02058094 011085e0
    bl       strlen_0201EC70          @ 02058098 f41affeb
    cmp      r0, #0                   @ 0205809C 000050e3
    moveq    r0, #2                   @ 020580A0 0200a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020580A4 f087bd08
loc_020580A8:
    add      r0, r6, #1               @ 020580A8 010086e2
    and      r6, r0, #0xff            @ 020580AC ff6000e2
    cmp      r6, sb                   @ 020580B0 090056e1
    blo      sub_02058068             @ 020580B4 ebffff3a

@ ======================================================================
@ sub_020580B8  [arm]  addr=0x020580B8 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020580B8:
    .arm
    mov      r0, #1                   @ 020580B8 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020580BC f087bde8
    .word    0x02167144          @ 020580C0

@ ======================================================================
@ thunk_020580C4  [arm]  addr=0x020580C4 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020580C4:
    .arm
    mov      r0, #1                   @ 020580C4 0100a0e3
    bx       lr                       @ 020580C8 1eff2fe1

@ ======================================================================
@ thunk_020580CC  [arm]  addr=0x020580CC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020580CC:
    .arm
    mov      r0, #1                   @ 020580CC 0100a0e3
    bx       lr                       @ 020580D0 1eff2fe1

@ ======================================================================
@ sub_020580D4  [arm]  addr=0x020580D4 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, thunk_0207412C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020580D4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020580D4 f0412de9
    ldr      r4, [pc, #0x54]          @ 020580D8 54409fe5
    mov      r8, r0                   @ 020580DC 0080a0e1
    ldr      r2, [r4, #4]             @ 020580E0 042094e5
    mov      r7, r1                   @ 020580E4 0170a0e1
    mov      r6, r3                   @ 020580E8 0360a0e1
    cmp      r2, #0                   @ 020580EC 000052e3
    popne    {r4, r5, r6, r7, r8, pc} @ 020580F0 f081bd18
    mov      r5, #0                   @ 020580F4 0050a0e3
    mov      r1, r5                   @ 020580F8 0510a0e1
    mov      r2, #0x68                @ 020580FC 6820a0e3
    bl       sub_02007F88             @ 02058100 a0bffeeb
    mov      r1, #1                   @ 02058104 0110a0e3
    mov      r0, r6                   @ 02058108 0600a0e1
    strh     r7, [r8, #8]             @ 0205810C b870c8e1
    strh     r1, [r8, #0xa]           @ 02058110 ba10c8e1
    strh     r1, [r8, #4]             @ 02058114 b410c8e1
    strh     r5, [r8, #6]             @ 02058118 b650c8e1
    strb     r5, [r8, #0x11]          @ 0205811C 1150c8e5
    str      r5, [r8, #0x14]          @ 02058120 145088e5
    strb     r5, [r8, #0x10]          @ 02058124 1050c8e5
    str      r8, [r4, #4]             @ 02058128 048084e5
    bl       thunk_0207412C           @ 0205812C fe6f00eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02058130 f081bde8
    .word    0x02167158          @ 02058134
    .word    0xE59FC00C          @ 02058138
    .word    0xE3A01003          @ 0205813C
    .word    0xE3A02001          @ 02058140
    .word    0xE3A03014          @ 02058144
    .word    0xE12FFF1C          @ 02058148
    .word    0x020580D4          @ 0205814C | func pointer -> sub_020580D4

@ ======================================================================
@ sub_02058150  [arm]  addr=0x02058150 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058150:
    .arm
    ldr      r1, [pc, #0xc]           @ 02058150 0c109fe5
    ldr      r1, [r1, #4]             @ 02058154 041091e5
    cmp      r1, #0                   @ 02058158 000051e3
    cmpne    r0, #0x10c0              @ 0205815C 430d5013
    bx       lr                       @ 02058160 1eff2fe1
    .word    0x02167158          @ 02058164

@ ======================================================================
@ sub_02058168  [arm]  addr=0x02058168 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, sub_020576DC, sub_020610DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058168:
    .arm
    push     {r4, r5, lr}             @ 02058168 30402de9
    sub      sp, sp, #0x14            @ 0205816C 14d04de2
    ldr      r4, [pc, #0xa4]          @ 02058170 a4409fe5
    ldr      r0, [r4, #4]             @ 02058174 040094e5
    cmp      r0, #0                   @ 02058178 000050e3
    beq      loc_02058208             @ 0205817C 2100000a
    ldrh     r0, [r0, #4]             @ 02058180 b400d0e1
    cmp      r0, #1                   @ 02058184 010050e3
    addne    sp, sp, #0x14            @ 02058188 14d08d12
    popne    {r4, r5, pc}             @ 0205818C 3080bd18
    add      r5, sp, #0               @ 02058190 00508de2
    mov      r1, #0                   @ 02058194 0010a0e3
    mov      r0, r5                   @ 02058198 0500a0e1
    mov      r2, #0x14                @ 0205819C 1420a0e3
    bl       sub_02007F88             @ 020581A0 78bffeeb
    ldr      ip, [r4, #4]             @ 020581A4 04c094e5
    ldr      r3, [pc, #0x70]          @ 020581A8 70309fe5 | func pointer
    ldrh     r1, [ip, #8]             @ 020581AC b810dce1
    ldr      r2, [pc, #0x6c]          @ 020581B0 6c209fe5 | func pointer
    mov      r0, r5                   @ 020581B4 0500a0e1
    strb     r1, [sp, #8]             @ 020581B8 0810cde5
    ldrh     r4, [ip, #0xa]           @ 020581BC ba40dce1
    mov      r1, #2                   @ 020581C0 0210a0e3
    strb     r4, [sp, #9]             @ 020581C4 0940cde5
    ldr      r4, [ip, #0xc]           @ 020581C8 0c409ce5
    str      r4, [sp, #0xc]           @ 020581CC 0c408de5
    str      r3, [sp]                 @ 020581D0 00308de5
    str      r2, [sp, #4]             @ 020581D4 04208de5
    ldrb     r2, [ip, #0x10]          @ 020581D8 1020dce5
    strb     r2, [sp, #0x10]          @ 020581DC 1020cde5
    strh     r1, [ip, #4]             @ 020581E0 b410cce1
    bl       sub_020576DC             @ 020581E4 3cfdffeb
    cmp      r0, #0                   @ 020581E8 000050e3
    addne    sp, sp, #0x14            @ 020581EC 14d08d12
    popne    {r4, r5, pc}             @ 020581F0 3080bd18
    ldr      r1, [pc, #0x2c]          @ 020581F4 2c109fe5
    mov      r0, #9                   @ 020581F8 0900a0e3
    bl       sub_020610DC             @ 020581FC b62300eb
    add      sp, sp, #0x14            @ 02058200 14d08de2
    pop      {r4, r5, pc}             @ 02058204 3080bde8
loc_02058208:
    ldr      r1, [pc, #0x18]          @ 02058208 18109fe5
    mov      r0, #9                   @ 0205820C 0900a0e3
    bl       sub_020610DC             @ 02058210 b12300eb
    add      sp, sp, #0x14            @ 02058214 14d08de2
    pop      {r4, r5, pc}             @ 02058218 3080bde8
    .word    0x02167158          @ 0205821C
    .word    0x020612F4          @ 02058220 | func pointer -> thunk_020612F4
    .word    0x02061338          @ 02058224 | func pointer -> sub_02061338
    .word    0xFFFF3BE9          @ 02058228

@ ======================================================================
@ sub_0205822C  [arm]  addr=0x0205822C size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058168, sub_02058430, sub_02057AC0
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205822C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205822C f8402de9
    sub      sp, sp, #8               @ 02058230 08d04de2
    mov      r7, r0                   @ 02058234 0070a0e1
    mov      r6, r1                   @ 02058238 0160a0e1
    mov      r5, r2                   @ 0205823C 0250a0e1
    mov      r4, r3                   @ 02058240 0340a0e1
    bl       sub_02058168             @ 02058244 c7ffffeb
    ldr      r0, [pc, #0x48]          @ 02058248 48009fe5
    ldr      r1, [r0, #4]             @ 0205824C 041090e5
    cmp      r1, #0                   @ 02058250 000051e3
    movne    r0, #1                   @ 02058254 0100a013
    strbne   r0, [r1, #0x11]          @ 02058258 1100c115
    bl       sub_02058430             @ 0205825C 730000eb
    cmp      r0, #2                   @ 02058260 020050e3
    addne    sp, sp, #8               @ 02058264 08d08d12
    popne    {r3, r4, r5, r6, r7, pc} @ 02058268 f880bd18
    ldr      r0, [sp, #0x20]          @ 0205826C 20009de5
    ldr      ip, [sp, #0x24]          @ 02058270 24c09de5
    str      r0, [sp]                 @ 02058274 00008de5
    mov      r0, r7                   @ 02058278 0700a0e1
    mov      r1, r6                   @ 0205827C 0610a0e1
    mov      r2, r5                   @ 02058280 0520a0e1
    mov      r3, r4                   @ 02058284 0430a0e1
    str      ip, [sp, #4]             @ 02058288 04c08de5
    bl       sub_02057AC0             @ 0205828C 0bfeffeb
    add      sp, sp, #8               @ 02058290 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02058294 f880bde8
    .word    0x02167158          @ 02058298

@ ======================================================================
@ sub_0205829C  [arm]  addr=0x0205829C size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058430
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205829C:
    .arm
    push     {r4, lr}                 @ 0205829C 10402de9
    ldr      r4, [pc, #0x44]          @ 020582A0 44409fe5
    ldr      r1, [r4, #4]             @ 020582A4 041094e5
    cmp      r1, #0                   @ 020582A8 000051e3
    moveq    r0, #0                   @ 020582AC 0000a003
    popeq    {r4, pc}                 @ 020582B0 1080bd08
    ldr      r0, [r1]                 @ 020582B4 000091e5
    cmp      r0, #0                   @ 020582B8 000050e3
    beq      loc_020582E4             @ 020582BC 0800000a
    mov      r0, #3                   @ 020582C0 0300a0e3
    strh     r0, [r1, #4]             @ 020582C4 b400c1e1
    bl       sub_02058430             @ 020582C8 580000eb
    ldr      r0, [r4, #4]             @ 020582CC 040094e5
    ldrb     r0, [r0, #0x11]          @ 020582D0 1100d0e5
    cmp      r0, #0                   @ 020582D4 000050e3
    movne    r0, #1                   @ 020582D8 0100a013
    moveq    r0, #0                   @ 020582DC 0000a003
    pop      {r4, pc}                 @ 020582E0 1080bde8
loc_020582E4:
    mov      r0, #0                   @ 020582E4 0000a0e3
    pop      {r4, pc}                 @ 020582E8 1080bde8
    .word    0x02167158          @ 020582EC

@ ======================================================================
@ sub_020582F0  [arm]  addr=0x020582F0 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020578A4, sub_0204E570
@   - Called from 1 known site(s)
@ ======================================================================
sub_020582F0:
    .arm
    push     {r4, lr}                 @ 020582F0 10402de9
    sub      sp, sp, #8               @ 020582F4 08d04de2
    ldr      r4, [pc, #0x12c]         @ 020582F8 2c419fe5
    ldr      r1, [r4, #4]             @ 020582FC 041094e5
    cmp      r1, #0                   @ 02058300 000051e3
    addeq    sp, sp, #8               @ 02058304 08d08d02
    popeq    {r4, pc}                 @ 02058308 1080bd08
    ldr      r0, [r1, #0x14]          @ 0205830C 140091e5
    cmp      r0, #5                   @ 02058310 050050e3
    addls    pc, pc, r0, lsl #2       @ 02058314 00f18f90
    b        loc_020583B8             @ 02058318 260000ea
    .word    0xEA000025          @ 0205831C
    .word    0xEA000003          @ 02058320
    .word    0xEA000009          @ 02058324
    .word    0xEA000019          @ 02058328
    .word    0xEA00001F          @ 0205832C
    .word    0xEA00001E          @ 02058330
    .word    0xE3A00000          @ 02058334
    .word    0xE5810000          @ 02058338
    .word    0xEB0002F0          @ 0205833C
    .word    0xE5941004          @ 02058340
    .word    0xE28DD008          @ 02058344
    .word    0xE5810014          @ 02058348
    .word    0xE8BD8010          @ 0205834C
    .word    0xEB0003AB          @ 02058350
    .word    0xE594C004          @ 02058354
    .word    0xE3A00008          @ 02058358
    .word    0xE28C105E          @ 0205835C
    .word    0xE58D1000          @ 02058360
    .word    0xE58D0004          @ 02058364
    .word    0xE1DC35BC          @ 02058368
    .word    0xE59C2058          @ 0205836C
    .word    0xE28C0018          @ 02058370
    .word    0xE28C1038          @ 02058374
    .word    0xEBFFFFAB          @ 02058378
    .word    0xEBFFFE21          @ 0205837C
    .word    0xE5940004          @ 02058380
    .word    0xE3A01000          @ 02058384
    .word    0xE5801014          @ 02058388
    .word    0xE28DD008          @ 0205838C
    .word    0xE8BD8010          @ 02058390
    .word    0xEB00039A          @ 02058394
    .word    0xE5940004          @ 02058398
    .word    0xE3E01000          @ 0205839C
    .word    0xE5801000          @ 020583A0
    .word    0xE5940004          @ 020583A4
    .word    0xE3A01001          @ 020583A8
    .word    0xE5C01011          @ 020583AC
    .word    0xE28DD008          @ 020583B0
    .word    0xE8BD8010          @ 020583B4
loc_020583B8:
    ldrh     r0, [r1, #4]             @ 020583B8 b400d1e1
    cmp      r0, #2                   @ 020583BC 020050e3
    bne      loc_020583DC             @ 020583C0 0500001a
    bl       sub_020578A4             @ 020583C4 36fdffeb
    ldr      r1, [pc, #0x5c]          @ 020583C8 5c109fe5
    add      sp, sp, #8               @ 020583CC 08d08de2
    ldr      r1, [r1, #4]             @ 020583D0 041091e5
    str      r0, [r1]                 @ 020583D4 000081e5
    pop      {r4, pc}                 @ 020583D8 1080bde8
loc_020583DC:
    cmp      r0, #4                   @ 020583DC 040050e3
    addne    sp, sp, #8               @ 020583E0 08d08d12
    popne    {r4, pc}                 @ 020583E4 1080bd18
    ldrh     r0, [r1, #6]             @ 020583E8 b600d1e1
    cmp      r0, #0                   @ 020583EC 000050e3
    addeq    sp, sp, #8               @ 020583F0 08d08d02
    popeq    {r4, pc}                 @ 020583F4 1080bd08
    bl       sub_0204E570             @ 020583F8 5cd8ffeb
    cmp      r0, #9                   @ 020583FC 090050e3
    addeq    sp, sp, #8               @ 02058400 08d08d02
    popeq    {r4, pc}                 @ 02058404 1080bd08
    ldr      r0, [pc, #0x1c]          @ 02058408 1c009fe5
    mov      r3, #0                   @ 0205840C 0030a0e3
    ldr      r2, [r0, #4]             @ 02058410 042090e5
    mov      r1, #6                   @ 02058414 0610a0e3
    strh     r3, [r2, #6]             @ 02058418 b630c2e1
    ldr      r0, [r0, #4]             @ 0205841C 040090e5
    strh     r1, [r0, #4]             @ 02058420 b410c0e1
    add      sp, sp, #8               @ 02058424 08d08de2
    pop      {r4, pc}                 @ 02058428 1080bde8
    .word    0x02167158          @ 0205842C

@ ======================================================================
@ sub_02058430  [arm]  addr=0x02058430 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057990, sub_02058530, sub_020610DC
@   - Called from 3 known site(s)
@ ======================================================================
sub_02058430:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02058430 f84f2de9
    ldr      r4, [pc, #0x1e4]         @ 02058434 e4419fe5
    mov      r5, #1                   @ 02058438 0150a0e3
    ldr      r1, [r4, #4]             @ 0205843C 041094e5
    cmp      r1, #0                   @ 02058440 000051e3
    moveq    r0, #0                   @ 02058444 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02058448 f88fbd08
    ldr      r0, [r1, #0x14]          @ 0205844C 140091e5
    cmp      r0, #5                   @ 02058450 050050e3
    addls    pc, pc, r0, lsl #2       @ 02058454 00f18f90
    b        loc_020584C0             @ 02058458 180000ea
    .word    0xEA000017          @ 0205845C
    .word    0xEA000003          @ 02058460
    .word    0xEA000004          @ 02058464
    .word    0xEA000005          @ 02058468
    .word    0xEA00000F          @ 0205846C
    .word    0xEA000010          @ 02058470
    .word    0xE3A00002          @ 02058474
    .word    0xE8BD8FF8          @ 02058478
    .word    0xE3A00002          @ 0205847C
    .word    0xE8BD8FF8          @ 02058480
    .word    0xEBFFFF99          @ 02058484
    .word    0xE5941000          @ 02058488
    .word    0xE3A00005          @ 0205848C
    .word    0xEB002311          @ 02058490
    .word    0xE5941004          @ 02058494
    .word    0xE3A00007          @ 02058498
    .word    0xE1C100B4          @ 0205849C
    .word    0xE5941004          @ 020584A0
    .word    0xE3A02004          @ 020584A4
    .word    0xE5812014          @ 020584A8
    .word    0xE8BD8FF8          @ 020584AC
    .word    0xE3A00007          @ 020584B0
    .word    0xE8BD8FF8          @ 020584B4
    .word    0xE3A00005          @ 020584B8
    .word    0xE8BD8FF8          @ 020584BC
loc_020584C0:
    ldrh     r0, [r1, #4]             @ 020584C0 b400d1e1
    cmp      r0, #1                   @ 020584C4 010050e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020584C8 f88fbd08
    bl       sub_02057990             @ 020584CC 2ffdffeb
    mov      r6, r0                   @ 020584D0 0060a0e1
    cmp      r6, #5                   @ 020584D4 050056e3
    bne      loc_020584FC             @ 020584D8 0700001a
    ldr      r1, [r4, #4]             @ 020584DC 041094e5
    mov      r0, #4                   @ 020584E0 0400a0e3
    strh     r0, [r1, #4]             @ 020584E4 b400c1e1
    ldr      r1, [r4, #4]             @ 020584E8 041094e5
    strh     r5, [r1, #6]             @ 020584EC b650c1e1
    ldr      r1, [r4, #4]             @ 020584F0 041094e5
    strb     r5, [r1, #0x11]          @ 020584F4 1150c1e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020584F8 f88fbde8
loc_020584FC:
    cmp      r6, #0                   @ 020584FC 000056e3
    bge      loc_02058618             @ 02058500 440000aa
    cmn      r6, #0xa                 @ 02058504 0a0076e3
    blt      sub_02058530             @ 02058508 080000ba
    ldr      r0, [r4, #4]             @ 0205850C 040094e5
    ldr      r1, [pc, #0x10c]         @ 02058510 0c119fe5
    strb     r5, [r0, #0x11]          @ 02058514 1150c0e5
    mov      r0, #9                   @ 02058518 0900a0e3
    bl       sub_020610DC             @ 0205851C ee2200eb
    ldr      r1, [r4, #4]             @ 02058520 041094e5
    mov      r0, #8                   @ 02058524 0800a0e3
    strh     r0, [r1, #4]             @ 02058528 b400c1e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205852C f88fbde8

@ ======================================================================
@ sub_02058530  [arm]  addr=0x02058530 size=0xFC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020610DC, thunk_0207411C, sub_0205862C, sub_020580D4, sub_02058150, sub_02058EA4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058530:
    .arm
    ldr      r0, [pc, #0xf0]          @ 02058530 f0009fe5
    cmp      r6, r0                   @ 02058534 000056e1
    subne    r0, r0, #0x64            @ 02058538 64004012
    cmpne    r6, r0                   @ 0205853C 00005611
    bne      loc_02058568             @ 02058540 0800001a
    ldr      r0, [r4, #4]             @ 02058544 040094e5
    mov      r1, r6                   @ 02058548 0610a0e1
    strb     r5, [r0, #0x11]          @ 0205854C 1150c0e5
    mov      r0, #5                   @ 02058550 0500a0e3
    bl       sub_020610DC             @ 02058554 e02200eb
    ldr      r1, [r4, #4]             @ 02058558 041094e5
    mov      r0, #7                   @ 0205855C 0700a0e3
    strh     r0, [r1, #4]             @ 02058560 b400c1e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02058564 f88fbde8
loc_02058568:
    ldr      sl, [r4, #4]             @ 02058568 04a094e5
    ldrb     r0, [sl, #0x11]          @ 0205856C 1100dae5
    cmp      r0, #0                   @ 02058570 000050e3
    bne      loc_020585F0             @ 02058574 1d00001a
    ldrh     r7, [sl, #8]             @ 02058578 b870dae1
    bl       thunk_0207411C           @ 0205857C e66e00eb
    ldr      r1, [r4, #4]             @ 02058580 041094e5
    mov      fp, r0                   @ 02058584 00b0a0e1
    ldrb     r8, [r1, #0x10]          @ 02058588 1080d1e5
    ldr      sb, [r1, #0xc]           @ 0205858C 0c9091e5
    str      r6, [r4]                 @ 02058590 006084e5
    bl       sub_0205862C             @ 02058594 240000eb
    lsl      r2, fp, #0x10            @ 02058598 0b28a0e1
    lsr      r3, r2, #0x10            @ 0205859C 2238a0e1
    mov      r0, sl                   @ 020585A0 0a00a0e1
    mov      r1, r7                   @ 020585A4 0710a0e1
    mov      r2, #1                   @ 020585A8 0120a0e3
    bl       sub_020580D4             @ 020585AC c8feffeb
    ldr      r0, [r4, #4]             @ 020585B0 040094e5
    cmp      sb, #0                   @ 020585B4 000059e3
    strb     r8, [r0, #0x10]          @ 020585B8 1080c0e5
    beq      loc_020585C8             @ 020585BC 0100000a
    mov      r0, sb                   @ 020585C0 0900a0e1
    bl       sub_02058150             @ 020585C4 e1feffeb
loc_020585C8:
    ldr      r0, [r4, #4]             @ 020585C8 040094e5
    add      r0, r0, #0x18            @ 020585CC 180080e2
    bl       sub_02058EA4             @ 020585D0 330200eb
    ldr      r0, [r4, #4]             @ 020585D4 040094e5
    mov      r1, #0                   @ 020585D8 0010a0e3
    str      r5, [r0, #0x14]          @ 020585DC 145080e5
    ldr      r0, [r4, #4]             @ 020585E0 040094e5
    str      r1, [r0]                 @ 020585E4 001080e5
    mov      r0, #2                   @ 020585E8 0200a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020585EC f88fbde8
loc_020585F0:
    ldr      r0, [r4]                 @ 020585F0 000094e5
    cmp      r0, r6                   @ 020585F4 060050e1
    movlt    r6, r0                   @ 020585F8 0060a0b1
    mov      r1, r6                   @ 020585FC 0610a0e1
    mov      r0, #5                   @ 02058600 0500a0e3
    bl       sub_020610DC             @ 02058604 b42200eb
    ldr      r1, [r4, #4]             @ 02058608 041094e5
    mov      r0, #7                   @ 0205860C 0700a0e3
    strh     r0, [r1, #4]             @ 02058610 b400c1e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02058614 f88fbde8
loc_02058618:
    mov      r0, #2                   @ 02058618 0200a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205861C f88fbde8
    .word    0x02167158          @ 02058620
    .word    0xFFFF3BE9          @ 02058624
    .word    0xFFFF3A59          @ 02058628

@ ======================================================================
@ sub_0205862C  [arm]  addr=0x0205862C size=0x8C  category=unknown
@   - Contains a loop
@   - Calls: sub_020591E8, sub_02058F04, sub_02059204, sub_02057A84, sub_02005934
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205862C:
    .arm
    push     {r4, lr}                 @ 0205862C 10402de9
    ldr      r0, [pc, #0x7c]          @ 02058630 7c009fe5
    ldr      r1, [r0, #4]             @ 02058634 041090e5
    cmp      r1, #0                   @ 02058638 000051e3
    popeq    {r4, pc}                 @ 0205863C 1080bd08
    ldrh     r0, [r1, #4]             @ 02058640 b400d1e1
    cmp      r0, #1                   @ 02058644 010050e3
    bne      loc_02058680             @ 02058648 0c00001a
    ldr      r0, [r1, #0x14]          @ 0205864C 140091e5
    cmp      r0, #1                   @ 02058650 010050e3
    bne      loc_02058670             @ 02058654 0500001a
    bl       sub_020591E8             @ 02058658 e20200eb
loc_0205865C:
    bl       sub_02058F04             @ 0205865C 280200eb
    sub      r0, r0, #2               @ 02058660 020040e2
    cmp      r0, #2                   @ 02058664 020050e3
    bhi      loc_0205865C             @ 02058668 fbffff8a
    bl       sub_02059204             @ 0205866C e40200eb
loc_02058670:
    ldr      r0, [pc, #0x3c]          @ 02058670 3c009fe5
    mov      r1, #0                   @ 02058674 0010a0e3
    str      r1, [r0, #4]             @ 02058678 041080e5
    pop      {r4, pc}                 @ 0205867C 1080bde8
loc_02058680:
    bl       sub_02057A84             @ 02058680 fffcffeb
    cmp      r0, #0                   @ 02058684 000050e3
    bne      loc_020586A4             @ 02058688 0500001a
    mov      r4, #0xa                 @ 0205868C 0a40a0e3
loc_02058690:
    mov      r0, r4                   @ 02058690 0400a0e1
    bl       sub_02005934             @ 02058694 a6b4feeb
    bl       sub_02057A84             @ 02058698 f9fcffeb
    cmp      r0, #0                   @ 0205869C 000050e3
    beq      loc_02058690             @ 020586A0 faffff0a
loc_020586A4:
    ldr      r0, [pc, #8]             @ 020586A4 08009fe5
    mov      r1, #0                   @ 020586A8 0010a0e3
    str      r1, [r0, #4]             @ 020586AC 041080e5
    pop      {r4, pc}                 @ 020586B0 1080bde8
    .word    0x02167158          @ 020586B4

@ ======================================================================
@ sub_020586B8  [arm]  addr=0x020586B8 size=0xB4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020591E8, sub_02058F04, sub_02059204, sub_02057A84
@   - Called from 0 known site(s)
@ ======================================================================
sub_020586B8:
    .arm
    push     {r3, r4, r5, lr}         @ 020586B8 38402de9
    ldr      r4, [pc, #0xa4]          @ 020586BC a4409fe5
    mov      r5, #0                   @ 020586C0 0050a0e3
    ldr      r1, [r4, #4]             @ 020586C4 041094e5
    cmp      r1, #0                   @ 020586C8 000051e3
    moveq    r0, #1                   @ 020586CC 0100a003
    popeq    {r3, r4, r5, pc}         @ 020586D0 3880bd08
    ldrh     r0, [r1, #4]             @ 020586D4 b400d1e1
    cmp      r0, #8                   @ 020586D8 080050e3
    moveq    r0, #1                   @ 020586DC 0100a003
    popeq    {r3, r4, r5, pc}         @ 020586E0 3880bd08
    cmp      r0, #1                   @ 020586E4 010050e3
    bne      loc_02058748             @ 020586E8 1600001a
    ldr      r0, [r1, #0x14]          @ 020586EC 140091e5
    cmp      r0, #1                   @ 020586F0 010050e3
    bne      loc_02058710             @ 020586F4 0500001a
    bl       sub_020591E8             @ 020586F8 ba0200eb
    ldr      r0, [r4, #4]             @ 020586FC 040094e5
    mov      r1, #5                   @ 02058700 0510a0e3
    str      r1, [r0, #0x14]          @ 02058704 141080e5
    mov      r0, r5                   @ 02058708 0500a0e1
    pop      {r3, r4, r5, pc}         @ 0205870C 3880bde8
loc_02058710:
    cmp      r0, #5                   @ 02058710 050050e3
    bne      loc_02058738             @ 02058714 0700001a
    bl       sub_02058F04             @ 02058718 f90100eb
    cmp      r0, #1                   @ 0205871C 010050e3
    moveq    r0, r5                   @ 02058720 0500a001
    popeq    {r3, r4, r5, pc}         @ 02058724 3880bd08
    sub      r0, r0, #2               @ 02058728 020040e2
    cmp      r0, #2                   @ 0205872C 020050e3
    bhi      loc_02058738             @ 02058730 0000008a
    bl       sub_02059204             @ 02058734 b20200eb
loc_02058738:
    ldr      r0, [pc, #0x28]          @ 02058738 28009fe5
    str      r5, [r0, #4]             @ 0205873C 045080e5
    mov      r0, #1                   @ 02058740 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02058744 3880bde8
loc_02058748:
    mov      r0, #5                   @ 02058748 0500a0e3
    strh     r0, [r1, #4]             @ 0205874C b400c1e1
    bl       sub_02057A84             @ 02058750 cbfcffeb
    cmp      r0, #0                   @ 02058754 000050e3
    movne    r0, #1                   @ 02058758 0100a013
    strne    r5, [r4, #4]             @ 0205875C 04508415
    moveq    r0, r5                   @ 02058760 0500a001
    pop      {r3, r4, r5, pc}         @ 02058764 3880bde8
    .word    0x02167158          @ 02058768

@ ======================================================================
@ sub_0205876C  [arm]  addr=0x0205876C size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205876C:
    .arm
    ldr      r0, [pc, #0x20]          @ 0205876C 20009fe5
    ldr      r0, [r0, #4]             @ 02058770 040090e5
    cmp      r0, #0                   @ 02058774 000050e3
    beq      loc_0205878C             @ 02058778 0300000a
    ldrh     r0, [r0, #4]             @ 0205877C b400d0e1
    cmp      r0, #6                   @ 02058780 060050e3
    moveq    r0, #1                   @ 02058784 0100a003
    bxeq     lr                       @ 02058788 1eff2f01
loc_0205878C:
    mov      r0, #0                   @ 0205878C 0000a0e3
    bx       lr                       @ 02058790 1eff2fe1
    .word    0x02167158          @ 02058794
    .word    0xE59FC000          @ 02058798
    .word    0xE12FFF1C          @ 0205879C
    .word    0x0204F390          @ 020587A0 | func pointer -> sub_0204F390

@ ======================================================================
@ sub_020587A4  [arm]  addr=0x020587A4 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020582F0, sub_0205876C, sub_020579FC, sub_020587D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020587A4:
    .arm
    push     {r4, lr}                 @ 020587A4 10402de9
    bl       sub_020582F0             @ 020587A8 d0feffeb
    bl       sub_0205876C             @ 020587AC eeffffeb
    cmp      r0, #0                   @ 020587B0 000050e3
    beq      loc_02058804             @ 020587B4 1200000a
    bl       sub_020579FC             @ 020587B8 8ffcffeb
    mov      r4, r0                   @ 020587BC 0040a0e1
    cmp      r4, #0xff                @ 020587C0 ff0054e3
    beq      loc_020587D0             @ 020587C4 0100000a
    cmp      r4, #0x63                @ 020587C8 630054e3
    bls      sub_020587D4             @ 020587CC 0000009a
loc_020587D0:
    mov      r4, #0x63                @ 020587D0 6340a0e3

@ ======================================================================
@ sub_020587D4  [arm]  addr=0x020587D4 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E570, sub_020610DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020587D4:
    .arm
    bl       sub_0204E570             @ 020587D4 65d7ffeb
    cmp      r0, #0xb                 @ 020587D8 0b0050e3
    bne      loc_020587EC             @ 020587DC 0200001a
    ldr      r1, [pc, #0x24]          @ 020587E0 24109fe5
    mov      r0, #9                   @ 020587E4 0900a0e3
    b        loc_020587F4             @ 020587E8 010000ea
loc_020587EC:
    ldr      r1, [pc, #0x1c]          @ 020587EC 1c109fe5
    mov      r0, #8                   @ 020587F0 0800a0e3
loc_020587F4:
    sub      r1, r1, r4               @ 020587F4 041041e0
    bl       sub_020610DC             @ 020587F8 372200eb
    mov      r0, #1                   @ 020587FC 0100a0e3
    pop      {r4, pc}                 @ 02058800 1080bde8
loc_02058804:
    mov      r0, #0                   @ 02058804 0000a0e3
    pop      {r4, pc}                 @ 02058808 1080bde8
    .word    0xFFFF298C          @ 0205880C
    .word    0xFFFF2D10          @ 02058810

@ ======================================================================
@ sub_02058814  [arm]  addr=0x02058814 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057048
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058814:
    .arm
    push     {r3, lr}                 @ 02058814 08402de9
    mov      r0, #1                   @ 02058818 0100a0e3
    bl       sub_02057E00             @ 0205881C 77fdffeb
    add      r0, r0, #0xa             @ 02058820 0a0080e2
    bl       sub_02057048             @ 02058824 07faffeb
    cmp      r0, #1                   @ 02058828 010050e3
    moveq    r0, #0x12                @ 0205882C 1200a003
    movne    r0, #0x11                @ 02058830 1100a013
    pop      {r3, pc}                 @ 02058834 0880bde8

@ ======================================================================
@ sub_02058838  [arm]  addr=0x02058838 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057EEC, sub_020588A8, thunk_020588EC, sub_020588F4, sub_02058914
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058838:
    .arm
    push     {r4, lr}                 @ 02058838 10402de9
    mov      r0, #1                   @ 0205883C 0100a0e3
    bl       sub_02057E00             @ 02058840 6efdffeb
    mov      r4, r0                   @ 02058844 0040a0e1
    bl       sub_02057EEC             @ 02058848 a7fdffeb
    cmp      r0, #4                   @ 0205884C 040050e3
    bge      loc_0205885C             @ 02058850 010000aa
    bl       sub_020588A8             @ 02058854 130000eb
    pop      {r4, pc}                 @ 02058858 1080bde8
loc_0205885C:
    cmp      r0, #5                   @ 0205885C 050050e3
    bge      loc_0205886C             @ 02058860 010000aa
    bl       thunk_020588EC           @ 02058864 200000eb
    pop      {r4, pc}                 @ 02058868 1080bde8
loc_0205886C:
    bne      loc_0205887C             @ 0205886C 0200001a
    mov      r0, r4                   @ 02058870 0400a0e1
    bl       sub_020588F4             @ 02058874 1e0000eb
    pop      {r4, pc}                 @ 02058878 1080bde8
loc_0205887C:
    cmp      r0, #7                   @ 0205887C 070050e3
    ldreq    r0, [pc, #0x18]          @ 02058880 18009f05
    popeq    {r4, pc}                 @ 02058884 1080bd08
    cmp      r0, #8                   @ 02058888 080050e3
    ldreq    r0, [pc, #0x10]          @ 0205888C 10009f05
    popeq    {r4, pc}                 @ 02058890 1080bd08
    mov      r0, r4                   @ 02058894 0400a0e1
    bl       sub_02058914             @ 02058898 1d0000eb
    pop      {r4, pc}                 @ 0205889C 1080bde8
    .word    0xFFFF3A59          @ 020588A0
    .word    0xFFFF39F5          @ 020588A4

@ ======================================================================
@ sub_020588A8  [arm]  addr=0x020588A8 size=0x44  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020588A8:
    .arm
    cmp      r0, #3                   @ 020588A8 030050e3
    addls    pc, pc, r0, lsl #2       @ 020588AC 00f18f90
    b        loc_020588E4             @ 020588B0 0b0000ea
    .word    0xEA000004          @ 020588B4
    .word    0xEA000001          @ 020588B8
    .word    0xEA000004          @ 020588BC
    .word    0xEA000005          @ 020588C0
    .word    0xE3E00008          @ 020588C4
    .word    0xE12FFF1E          @ 020588C8
    .word    0xE3E00009          @ 020588CC
    .word    0xE12FFF1E          @ 020588D0
    .word    0xE3E00007          @ 020588D4
    .word    0xE12FFF1E          @ 020588D8
    .word    0xE3E00006          @ 020588DC
    .word    0xE12FFF1E          @ 020588E0
loc_020588E4:
    mov      r0, #0                   @ 020588E4 0000a0e3
    bx       lr                       @ 020588E8 1eff2fe1

@ ======================================================================
@ thunk_020588EC  [arm]  addr=0x020588EC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020588EC:
    .arm
    mvn      r0, #5                   @ 020588EC 0500e0e3
    bx       lr                       @ 020588F0 1eff2fe1

@ ======================================================================
@ sub_020588F4  [arm]  addr=0x020588F4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020588F4:
    .arm
    ldrb     r0, [r0, #0xb]           @ 020588F4 0b00d0e5
    lsl      r0, r0, #0x1c            @ 020588F8 000ea0e1
    lsrs     r0, r0, #0x1c            @ 020588FC 200eb0e1
    ldreq    r0, [pc, #4]             @ 02058900 04009f05
    ldrne    r0, [pc, #4]             @ 02058904 04009f15
    bx       lr                       @ 02058908 1eff2fe1
    .word    0xFFFF3C4D          @ 0205890C
    .word    0xFFFF3865          @ 02058910

@ ======================================================================
@ sub_02058914  [arm]  addr=0x02058914 size=0x100  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02058A14
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058914:
    .arm
    ldrb     r1, [r0, #0x22]          @ 02058914 2210d0e5
    ldrb     r2, [r0, #0x16]          @ 02058918 1620d0e5
    cmp      r1, #0                   @ 0205891C 000051e3
    ldrbeq   r1, [r0, #0x15]          @ 02058920 1510d005
    cmp      r2, #0xa                 @ 02058924 0a0052e3
    and      r1, r1, #0xff            @ 02058928 ff1001e2
    bhs      loc_02058960             @ 0205892C 0b00002a
    ldrb     r0, [r0, #0x14]          @ 02058930 1400d0e5
    cmp      r0, #3                   @ 02058934 030050e3
    ldreq    r0, [pc, #0xdc]          @ 02058938 dc009f05
    subeq    r3, r0, r1               @ 0205893C 01304000
    beq      thunk_02058A14           @ 02058940 3300000a
    cmp      r0, #4                   @ 02058944 040050e3
    moveq    r0, #0xc800              @ 02058948 320ba003
    rsbeq    r0, r0, #0               @ 0205894C 00006002
    subeq    r3, r0, r1               @ 02058950 01304000
    ldrne    r0, [pc, #0xc4]          @ 02058954 c4009f15
    subne    r3, r0, r1               @ 02058958 01304010
    b        thunk_02058A14           @ 0205895C 2c0000ea
loc_02058960:
    cmp      r2, #0xd                 @ 02058960 0d0052e3
    ldrlo    r0, [pc, #0xb8]          @ 02058964 b8009f35
    sublo    r3, r0, r1               @ 02058968 01304030
    blo      thunk_02058A14           @ 0205896C 2800003a
    ldr      r3, [r0, #0x10]          @ 02058970 103090e5
    cmp      r3, #0                   @ 02058974 000053e3
    ldreq    r0, [pc, #0xa8]          @ 02058978 a8009f05
    subeq    r3, r0, r1               @ 0205897C 01304000
    beq      thunk_02058A14           @ 02058980 2300000a
    ldrb     r0, [r0, #0xb]           @ 02058984 0b00d0e5
    lsl      r0, r0, #0x18            @ 02058988 000ca0e1
    lsr      r0, r0, #0x1c            @ 0205898C 200ea0e1
    cmp      r0, #1                   @ 02058990 010050e3
    ldreq    r0, [pc, #0x90]          @ 02058994 90009f05
    subeq    r3, r0, r1               @ 02058998 01304000
    beq      thunk_02058A14           @ 0205899C 1c00000a
    mvn      r2, #0                   @ 020589A0 0020e0e3
    cmp      r3, r2                   @ 020589A4 020053e1
    ldreq    r0, [pc, #0x80]          @ 020589A8 80009f05
    subeq    r3, r0, r1               @ 020589AC 01304000
    beq      thunk_02058A14           @ 020589B0 1700000a
    sub      r0, r2, #1               @ 020589B4 010042e2
    cmp      r3, r0                   @ 020589B8 000053e1
    ldreq    r0, [pc, #0x70]          @ 020589BC 70009f05
    subeq    r3, r0, r1               @ 020589C0 01304000
    beq      thunk_02058A14           @ 020589C4 1200000a
    sub      r0, r2, #2               @ 020589C8 020042e2
    cmp      r3, r0                   @ 020589CC 000053e1
    ldreq    r0, [pc, #0x60]          @ 020589D0 60009f05
    subeq    r3, r0, r1               @ 020589D4 01304000
    beq      thunk_02058A14           @ 020589D8 0d00000a
    sub      r0, r2, #3               @ 020589DC 030042e2
    cmp      r3, r0                   @ 020589E0 000053e1
    ldreq    r0, [pc, #0x50]          @ 020589E4 50009f05
    subeq    r3, r0, r1               @ 020589E8 01304000
    beq      thunk_02058A14           @ 020589EC 0800000a
    sub      r0, r2, #4               @ 020589F0 040042e2
    cmp      r3, r0                   @ 020589F4 000053e1
    ldreq    r0, [pc, #0x40]          @ 020589F8 40009f05
    subeq    r3, r0, r1               @ 020589FC 01304000
    beq      thunk_02058A14           @ 02058A00 0300000a
    sub      r0, r2, #5               @ 02058A04 050042e2
    cmp      r3, r0                   @ 02058A08 000053e1
    ldreq    r0, [pc, #0x30]          @ 02058A0C 30009f05
    subeq    r3, r0, r1               @ 02058A10 01304000

@ ======================================================================
@ thunk_02058A14  [arm]  addr=0x02058A14 size=0x34  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02058A14:
    .arm
    mov      r0, r3                   @ 02058A14 0300a0e1
    bx       lr                       @ 02058A18 1eff2fe1
    .word    0xFFFF3864          @ 02058A1C
    .word    0xFFFF379C          @ 02058A20
    .word    0xFFFF34E0          @ 02058A24
    .word    0xFFFF3CB0          @ 02058A28
    .word    0xFFFF3224          @ 02058A2C
    .word    0xFFFF347C          @ 02058A30
    .word    0xFFFF3418          @ 02058A34
    .word    0xFFFF33B4          @ 02058A38
    .word    0xFFFF30F8          @ 02058A3C
    .word    0xFFFF3094          @ 02058A40
    .word    0xFFFF3030          @ 02058A44

@ ======================================================================
@ sub_02058A48  [arm]  addr=0x02058A48 size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02007EC4, sub_02058B88, sub_02058DD8, sub_02058E60, sub_02058BE8
@   - Called from 4 known site(s)
@ ======================================================================
sub_02058A48:
    .arm
    push     {r3, r4, r5, lr}         @ 02058A48 38402de9
    mov      r4, r0                   @ 02058A4C 0040a0e1
    mov      r0, #0x10                @ 02058A50 1000a0e3
    bl       sub_02057E00             @ 02058A54 e9fcffeb
    mov      r5, r0                   @ 02058A58 0050a0e1
    cmp      r4, #0                   @ 02058A5C 000054e3
    beq      loc_02058A78             @ 02058A60 0400000a
    cmp      r4, #1                   @ 02058A64 010054e3
    beq      loc_02058A98             @ 02058A68 0a00000a
    cmp      r4, #2                   @ 02058A6C 020054e3
    beq      loc_02058AC0             @ 02058A70 1200000a
    b        loc_02058AF0             @ 02058A74 1d0000ea
loc_02058A78:
    add      r1, r5, #0x300           @ 02058A78 031c85e2
    mov      r0, #0                   @ 02058A7C 0000a0e3
    mov      r2, #0x144               @ 02058A80 512fa0e3
    bl       sub_02007EC4             @ 02058A84 0ebdfeeb
    mov      r0, r5                   @ 02058A88 0500a0e1
    bl       sub_02058B88             @ 02058A8C 3d0000eb
    strb     r0, [r5, #0xd10]         @ 02058A90 100dc5e5
    b        loc_02058AF0             @ 02058A94 150000ea
loc_02058A98:
    bl       sub_02058DD8             @ 02058A98 ce0000eb
    strb     r0, [r5, #0xd10]         @ 02058A9C 100dc5e5
    mov      r0, r5                   @ 02058AA0 0500a0e1
    bl       sub_02058E60             @ 02058AA4 ed0000eb
    strb     r0, [r5, #0xd0f]         @ 02058AA8 0f0dc5e5
    ldrb     r0, [r5, #0xd10]         @ 02058AAC 100dd5e5
    cmp      r0, #0                   @ 02058AB0 000050e3
    bne      loc_02058AF0             @ 02058AB4 0d00001a
    mov      r0, #0                   @ 02058AB8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02058ABC 3880bde8
loc_02058AC0:
    mov      r4, #0                   @ 02058AC0 0040a0e3
    mov      r0, r4                   @ 02058AC4 0400a0e1
    add      r1, r5, #0x300           @ 02058AC8 031c85e2
    mov      r2, #0x144               @ 02058ACC 512fa0e3
    bl       sub_02007EC4             @ 02058AD0 fbbcfeeb
    mov      r0, r5                   @ 02058AD4 0500a0e1
    strb     r4, [r5, #0xd0f]         @ 02058AD8 0f4dc5e5
    bl       sub_02058BE8             @ 02058ADC 410000eb
    strb     r0, [r5, #0xd10]         @ 02058AE0 100dc5e5
    tst      r0, #0xff                @ 02058AE4 ff0010e3
    moveq    r0, r4                   @ 02058AE8 0400a001
    popeq    {r3, r4, r5, pc}         @ 02058AEC 3880bd08
loc_02058AF0:
    mov      r0, #1                   @ 02058AF0 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02058AF4 3880bde8

@ ======================================================================
@ sub_02058AF8  [arm]  addr=0x02058AF8 size=0x54  category=unknown
@   - References strings: "FREESPOTNINTENDOWFC"
@   - Calls: sub_02057E00, strlen_0201EC70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058AF8:
    .arm
    push     {r3, r4, r5, lr}         @ 02058AF8 38402de9
    mov      r5, r0                   @ 02058AFC 0050a0e1
    mov      r0, #0x10                @ 02058B00 1000a0e3
    bl       sub_02057E00             @ 02058B04 bdfcffeb
    ldrb     r0, [r0, #0xd0c]         @ 02058B08 0c0dd0e5
    lsl      r0, r0, #0x1c            @ 02058B0C 000ea0e1
    lsrs     r0, r0, #0x1c            @ 02058B10 200eb0e1
    beq      loc_02058B20             @ 02058B14 0100000a
    cmp      r0, #6                   @ 02058B18 060050e3
    bne      loc_02058B40             @ 02058B1C 0700001a
loc_02058B20:
    mov      r4, #8                   @ 02058B20 0840a0e3
    ldr      r1, [pc, #0x1c]          @ 02058B24 1c109fe5 | string "FREESPOTNINTENDOWFC"
    mov      r2, r4                   @ 02058B28 0420a0e1
    add      r0, r5, #0xc             @ 02058B2C 0c0085e2
    bl       strlen_0201EC70          @ 02058B30 4e18ffeb
    cmp      r0, #0                   @ 02058B34 000050e3
    moveq    r0, r4                   @ 02058B38 0400a001
    popeq    {r3, r4, r5, pc}         @ 02058B3C 3880bd08
loc_02058B40:
    mov      r0, #0                   @ 02058B40 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02058B44 3880bde8
    .word    0x0211C2EC          @ 02058B48 | ptr to string "FREESPOTNINTENDOWFC"

@ ======================================================================
@ sub_02058B4C  [arm]  addr=0x02058B4C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058B4C:
    .arm
    push     {r3, lr}                 @ 02058B4C 08402de9
    mov      r0, #0x10                @ 02058B50 1000a0e3
    bl       sub_02057E00             @ 02058B54 a9fcffeb
    mov      r3, #0                   @ 02058B58 0030a0e3
    mov      r1, #0x24                @ 02058B5C 2410a0e3

@ ======================================================================
@ sub_02058B60  [arm]  addr=0x02058B60 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02058B60
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058B60:
    .arm
    mla      r2, r3, r1, r0           @ 02058B60 930122e0
    ldrb     r2, [r2, #0x303]         @ 02058B64 0323d2e5
    cmp      r2, #0                   @ 02058B68 000052e3
    beq      loc_02058B80             @ 02058B6C 0300000a
    add      r2, r3, #1               @ 02058B70 012083e2
    and      r3, r2, #0xff            @ 02058B74 ff3002e2
    cmp      r3, #9                   @ 02058B78 090053e3
    blo      sub_02058B60             @ 02058B7C f7ffff3a
loc_02058B80:
    mov      r0, r3                   @ 02058B80 0300a0e1
    pop      {r3, pc}                 @ 02058B84 0880bde8

@ ======================================================================
@ sub_02058B88  [arm]  addr=0x02058B88 size=0x60  category=unknown
@   - References strings: "FREESPOTNINTENDOWFC"
@   - Uses multiply instructions
@   - Calls: sub_02058CD4, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058B88:
    .arm
    push     {r4, r5, r6, lr}         @ 02058B88 70402de9
    mov      r5, r0                   @ 02058B8C 0050a0e1
    add      r4, r5, #0x300           @ 02058B90 034c85e2
    bl       sub_02058CD4             @ 02058B94 4e0000eb
    ldrb     r1, [r5, #0xd0c]         @ 02058B98 0c1dd5e5
    mov      r6, r0                   @ 02058B9C 0060a0e1
    mov      r0, #0x24                @ 02058BA0 2400a0e3
    mla      r4, r6, r0, r4           @ 02058BA4 964024e0
    lsl      r1, r1, #0x1c            @ 02058BA8 011ea0e1
    lsrs     r0, r1, #0x1c            @ 02058BAC 210eb0e1
    cmpne    r0, #6                   @ 02058BB0 06005013
    bne      loc_02058BDC             @ 02058BB4 0800001a
    mov      r5, #8                   @ 02058BB8 0850a0e3
    ldr      r0, [pc, #0x20]          @ 02058BBC 20009fe5 | string "FREESPOTNINTENDOWFC"
    mov      r2, r5                   @ 02058BC0 0520a0e1
    add      r1, r4, #4               @ 02058BC4 041084e2
    bl       sub_02008100             @ 02058BC8 4cbdfeeb
    strb     r5, [r4, #3]             @ 02058BCC 0350c4e5
    add      r0, r6, #1               @ 02058BD0 010086e2
    strb     r5, [r4, #1]             @ 02058BD4 0150c4e5
    and      r6, r0, #0xff            @ 02058BD8 ff6000e2
loc_02058BDC:
    mov      r0, r6                   @ 02058BDC 0600a0e1
    pop      {r4, r5, r6, pc}         @ 02058BE0 7080bde8
    .word    0x0211C2EC          @ 02058BE4 | ptr to string "FREESPOTNINTENDOWFC"

@ ======================================================================
@ sub_02058BE8  [arm]  addr=0x02058BE8 size=0xEC  category=unknown
@   - References strings: "NWCUSBAP" | "Wayport2FREESPOTNINTENDOWFC" | "NINTENDOWFC"
@   - Uses multiply instructions
@   - Calls: sub_02058CD4, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058BE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02058BE8 f8402de9
    mov      r6, r0                   @ 02058BEC 0060a0e1
    add      r5, r6, #0x300           @ 02058BF0 035c86e2
    bl       sub_02058CD4             @ 02058BF4 360000eb
    ldrb     r1, [r6, #0xd0c]         @ 02058BF8 0c1dd6e5
    mov      r4, r0                   @ 02058BFC 0040a0e1
    mov      r0, #0x24                @ 02058C00 2400a0e3
    mla      r5, r4, r0, r5           @ 02058C04 945025e0
    lsl      r1, r1, #0x1c            @ 02058C08 011ea0e1
    lsrs     r0, r1, #0x1c            @ 02058C0C 210eb0e1
    cmpne    r0, #4                   @ 02058C10 04005013
    bne      loc_02058C44             @ 02058C14 0a00001a
    mov      r7, #8                   @ 02058C18 0870a0e3
    ldr      r0, [pc, #0xa4]          @ 02058C1C a4009fe5 | string "NWCUSBAP"
    mov      r2, r7                   @ 02058C20 0720a0e1
    add      r1, r5, #4               @ 02058C24 041085e2
    bl       sub_02008100             @ 02058C28 34bdfeeb
    add      r0, r4, #1               @ 02058C2C 010084e2
    strb     r7, [r5, #3]             @ 02058C30 0370c5e5
    mov      r1, #6                   @ 02058C34 0610a0e3
    strb     r1, [r5, #1]             @ 02058C38 0110c5e5
    and      r4, r0, #0xff            @ 02058C3C ff4000e2
    add      r5, r5, #0x24            @ 02058C40 245085e2
loc_02058C44:
    ldrb     r0, [r6, #0xd0c]         @ 02058C44 0c0dd6e5
    lsl      r0, r0, #0x1c            @ 02058C48 000ea0e1
    lsrs     r0, r0, #0x1c            @ 02058C4C 200eb0e1
    cmpne    r0, #7                   @ 02058C50 07005013
    bne      loc_02058C84             @ 02058C54 0a00001a
    mov      r7, #8                   @ 02058C58 0870a0e3
    ldr      r0, [pc, #0x68]          @ 02058C5C 68009fe5 | string "Wayport2FREESPOTNINTENDOWFC"
    mov      r2, r7                   @ 02058C60 0720a0e1
    add      r1, r5, #4               @ 02058C64 041085e2
    bl       sub_02008100             @ 02058C68 24bdfeeb
    add      r0, r4, #1               @ 02058C6C 010084e2
    strb     r7, [r5, #3]             @ 02058C70 0370c5e5
    mov      r1, #9                   @ 02058C74 0910a0e3
    strb     r1, [r5, #1]             @ 02058C78 0110c5e5
    and      r4, r0, #0xff            @ 02058C7C ff4000e2
    add      r5, r5, #0x24            @ 02058C80 245085e2
loc_02058C84:
    ldrb     r0, [r6, #0xd0c]         @ 02058C84 0c0dd6e5
    lsl      r0, r0, #0x1c            @ 02058C88 000ea0e1
    lsrs     r0, r0, #0x1c            @ 02058C8C 200eb0e1
    cmpne    r0, #8                   @ 02058C90 08005013
    bne      loc_02058CC0             @ 02058C94 0900001a
    mov      r6, #0xb                 @ 02058C98 0b60a0e3
    ldr      r0, [pc, #0x2c]          @ 02058C9C 2c009fe5 | string "NINTENDOWFC"
    mov      r2, r6                   @ 02058CA0 0620a0e1
    add      r1, r5, #4               @ 02058CA4 041085e2
    bl       sub_02008100             @ 02058CA8 14bdfeeb
    add      r0, r4, #1               @ 02058CAC 010084e2
    strb     r6, [r5, #3]             @ 02058CB0 0360c5e5
    mov      r1, #0xa                 @ 02058CB4 0a10a0e3
    strb     r1, [r5, #1]             @ 02058CB8 0110c5e5
    and      r4, r0, #0xff            @ 02058CBC ff4000e2
loc_02058CC0:
    mov      r0, r4                   @ 02058CC0 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 02058CC4 f880bde8
    .word    0x021500A8          @ 02058CC8 | ptr to string "NWCUSBAP"
    .word    0x0211C2E4          @ 02058CCC | ptr to string "Wayport2FREESPOTNINTENDOWFC"
    .word    0x0211C2F4          @ 02058CD0 | ptr to string "NINTENDOWFC"

@ ======================================================================
@ sub_02058CD4  [arm]  addr=0x02058CD4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02058CD4:
    .arm
    push     {r4, r5, r6, lr}         @ 02058CD4 70402de9
    mov      r2, #0                   @ 02058CD8 0020a0e3
    mov      r3, r0                   @ 02058CDC 0030a0e1
    mov      r1, r2                   @ 02058CE0 0210a0e1
    add      ip, r0, #0x300           @ 02058CE4 03cc80e2

@ ======================================================================
@ sub_02058CE8  [arm]  addr=0x02058CE8 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058CE8:
    .arm
    ldrb     r4, [r0, #0xd0c]         @ 02058CE8 0c4dd0e5
    lsl      r4, r4, #0x1c            @ 02058CEC 044ea0e1
    lsrs     r5, r4, #0x1c            @ 02058CF0 245eb0e1
    beq      loc_02058D04             @ 02058CF4 0200000a
    add      r4, r1, #1               @ 02058CF8 014081e2
    cmp      r5, r4                   @ 02058CFC 040055e1
    bne      loc_02058DC0             @ 02058D00 2e00001a
loc_02058D04:
    ldrb     r4, [r3, #0xe7]          @ 02058D04 e740d3e5
    cmp      r4, #0xff                @ 02058D08 ff0054e3
    beq      loc_02058DC0             @ 02058D0C 2b00000a
    mov      r6, #0                   @ 02058D10 0060a0e3

@ ======================================================================
@ sub_02058D14  [arm]  addr=0x02058D14 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058D14
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058D14:
    .arm
    add      r4, r3, r6               @ 02058D14 064083e0
    ldrb     lr, [r4, #0x40]          @ 02058D18 40e0d4e5
    cmp      lr, #0                   @ 02058D1C 00005ee3
    beq      loc_02058D3C             @ 02058D20 0500000a
    add      r4, r6, #1               @ 02058D24 014086e2
    add      r5, ip, r6               @ 02058D28 06508ce0
    and      r6, r4, #0xff            @ 02058D2C ff6004e2
    strb     lr, [r5, #4]             @ 02058D30 04e0c5e5
    cmp      r6, #0x20                @ 02058D34 200056e3
    blo      sub_02058D14             @ 02058D38 f5ffff3a
loc_02058D3C:
    cmp      r6, #0                   @ 02058D3C 000056e3
    strbne   r6, [ip, #3]             @ 02058D40 0360cc15
    movne    r4, #1                   @ 02058D44 0140a013
    strbne   r1, [ip, #1]             @ 02058D48 0110cc15
    moveq    r4, #0                   @ 02058D4C 0040a003
    cmp      r4, #0                   @ 02058D50 000054e3
    addne    r2, r2, #1               @ 02058D54 01208212
    ldrb     r4, [r3, #0xe7]          @ 02058D58 e740d3e5
    andne    r2, r2, #0xff            @ 02058D5C ff200212
    addne    ip, ip, #0x24            @ 02058D60 24c08c12
    cmp      r4, #1                   @ 02058D64 010054e3
    bne      loc_02058DC0             @ 02058D68 1400001a
    mov      r6, #0                   @ 02058D6C 0060a0e3

@ ======================================================================
@ sub_02058D70  [arm]  addr=0x02058D70 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058D70, sub_02058CE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058D70:
    .arm
    add      r4, r3, r6               @ 02058D70 064083e0
    ldrb     r5, [r4, #0x60]          @ 02058D74 6050d4e5
    cmp      r5, #0                   @ 02058D78 000055e3
    beq      loc_02058D98             @ 02058D7C 0500000a
    add      lr, r6, #1               @ 02058D80 01e086e2
    add      r4, ip, r6               @ 02058D84 06408ce0
    and      r6, lr, #0xff            @ 02058D88 ff600ee2
    strb     r5, [r4, #4]             @ 02058D8C 0450c4e5
    cmp      r6, #0x20                @ 02058D90 200056e3
    blo      sub_02058D70             @ 02058D94 f5ffff3a
loc_02058D98:
    cmp      r6, #0                   @ 02058D98 000056e3
    movne    r4, #1                   @ 02058D9C 0140a013
    strbne   r6, [ip, #3]             @ 02058DA0 0360cc15
    addne    lr, r1, #3               @ 02058DA4 03e08112
    moveq    r4, #0                   @ 02058DA8 0040a003
    strbne   lr, [ip, #1]             @ 02058DAC 01e0cc15
    cmp      r4, #0                   @ 02058DB0 000054e3
    addne    r2, r2, #1               @ 02058DB4 01208212
    andne    r2, r2, #0xff            @ 02058DB8 ff200212
    addne    ip, ip, #0x24            @ 02058DBC 24c08c12
loc_02058DC0:
    add      r1, r1, #1               @ 02058DC0 011081e2
    cmp      r1, #3                   @ 02058DC4 030051e3
    add      r3, r3, #0x100           @ 02058DC8 013c83e2
    blt      sub_02058CE8             @ 02058DCC c5ffffba
    mov      r0, r2                   @ 02058DD0 0200a0e1
    pop      {r4, r5, r6, pc}         @ 02058DD4 7080bde8

@ ======================================================================
@ sub_02058DD8  [arm]  addr=0x02058DD8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058E58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058DD8:
    .arm
    push     {r3, r4, r5, lr}         @ 02058DD8 38402de9
    ldrb     r1, [r0, #0xd12]         @ 02058DDC 121dd0e5
    mov      r2, #0                   @ 02058DE0 0020a0e3
    mov      r3, r2                   @ 02058DE4 0230a0e1
    cmp      r1, #0                   @ 02058DE8 000051e3
    ble      sub_02058E58             @ 02058DEC 190000da
    add      r1, r0, #0x47            @ 02058DF0 471080e2
    add      r1, r1, #0x400           @ 02058DF4 011b81e2
    mov      ip, #0xc0                @ 02058DF8 c0c0a0e3

@ ======================================================================
@ sub_02058DFC  [arm]  addr=0x02058DFC size=0x5C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02058DFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058DFC:
    .arm
    add      r4, r0, r3, lsl #2       @ 02058DFC 034180e0
    ldrb     r4, [r4, #0x444]         @ 02058E00 4444d4e5
    cmp      r4, #0                   @ 02058E04 000054e3
    bne      loc_02058E3C             @ 02058E08 0b00001a
    mla      r4, r3, ip, r0           @ 02058E0C 930c24e0
    add      lr, r4, #0x400           @ 02058E10 01eb84e2
    ldrh     r4, [lr, #0xa6]          @ 02058E14 b64adee1
    ldrb     lr, [r1, r3, lsl #2]     @ 02058E18 03e1d1e7
    sub      r5, r4, #1               @ 02058E1C 015044e2
    lsl      r4, lr, #0x19            @ 02058E20 8e4ca0e1
    cmp      r5, r4, lsr #25          @ 02058E24 a40c55e1
    bicne    lr, lr, #0x80            @ 02058E28 80e0ce13
    addne    r2, r2, #1               @ 02058E2C 01208212
    strbne   lr, [r1, r3, lsl #2]     @ 02058E30 03e1c117
    andne    r2, r2, #0xff            @ 02058E34 ff200212
    bne      loc_02058E48             @ 02058E38 0200001a
loc_02058E3C:
    ldrb     lr, [r1, r3, lsl #2]     @ 02058E3C 03e1d1e7
    orr      lr, lr, #0x80            @ 02058E40 80e08ee3
    strb     lr, [r1, r3, lsl #2]     @ 02058E44 03e1c1e7
loc_02058E48:
    ldrb     lr, [r0, #0xd12]         @ 02058E48 12edd0e5
    add      r3, r3, #1               @ 02058E4C 013083e2
    cmp      r3, lr                   @ 02058E50 0e0053e1
    blt      sub_02058DFC             @ 02058E54 e8ffffba

@ ======================================================================
@ sub_02058E58  [arm]  addr=0x02058E58 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058E58:
    .arm
    mov      r0, r2                   @ 02058E58 0200a0e1
    pop      {r3, r4, r5, pc}         @ 02058E5C 3880bde8

@ ======================================================================
@ sub_02058E60  [arm]  addr=0x02058E60 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02058E9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058E60:
    .arm
    ldrb     ip, [r0, #0xd12]         @ 02058E60 12cdd0e5
    mov      r3, #0                   @ 02058E64 0030a0e3
    mov      r2, r3                   @ 02058E68 0320a0e1
    cmp      ip, #0                   @ 02058E6C 00005ce3
    bls      thunk_02058E9C           @ 02058E70 0900009a

@ ======================================================================
@ sub_02058E74  [arm]  addr=0x02058E74 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058E74
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058E74:
    .arm
    add      r1, r0, r2, lsl #2       @ 02058E74 021180e0
    ldrb     r1, [r1, #0x447]         @ 02058E78 4714d1e5
    lsl      r1, r1, #0x18            @ 02058E7C 011ca0e1
    lsrs     r1, r1, #0x1f            @ 02058E80 a11fb0e1
    moveq    r3, r2                   @ 02058E84 0230a001
    beq      thunk_02058E9C           @ 02058E88 0300000a
    add      r1, r2, #1               @ 02058E8C 011082e2
    and      r2, r1, #0xff            @ 02058E90 ff2001e2
    cmp      r2, ip                   @ 02058E94 0c0052e1
    blo      sub_02058E74             @ 02058E98 f5ffff3a

@ ======================================================================
@ thunk_02058E9C  [arm]  addr=0x02058E9C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02058E9C:
    .arm
    mov      r0, r3                   @ 02058E9C 0300a0e1
    bx       lr                       @ 02058EA0 1eff2fe1

@ ======================================================================
@ sub_02058EA4  [arm]  addr=0x02058EA4 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02056554, thunk_020612F4, sub_02007F88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02058EA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02058EA4 f8402de9
    mov      r7, r0                   @ 02058EA8 0070a0e1
    bl       thunk_02056554           @ 02058EAC a8f5ffeb
    mov      r6, #1                   @ 02058EB0 0160a0e3
    mov      r1, r0                   @ 02058EB4 0010a0e1
    mov      r0, r6                   @ 02058EB8 0600a0e1
    bl       thunk_020612F4           @ 02058EBC 0c2100eb
    ldr      r4, [pc, #0x38]          @ 02058EC0 38409fe5
    mov      r5, #0x790               @ 02058EC4 795ea0e3
    str      r0, [r4, #4]             @ 02058EC8 040084e5
    mov      r0, r6                   @ 02058ECC 0600a0e1
    mov      r1, r5                   @ 02058ED0 0510a0e1
    bl       thunk_020612F4           @ 02058ED4 062100eb
    mov      r2, r5                   @ 02058ED8 0520a0e1
    str      r0, [r4]                 @ 02058EDC 000084e5
    mov      r5, #0                   @ 02058EE0 0050a0e3
    mov      r1, r5                   @ 02058EE4 0510a0e1
    bl       sub_02007F88             @ 02058EE8 26bcfeeb
    mov      r0, r6                   @ 02058EEC 0600a0e1
    ldr      r1, [r4]                 @ 02058EF0 001094e5
    str      r7, [r1]                 @ 02058EF4 007081e5
    str      r5, [r4, #8]             @ 02058EF8 085084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02058EFC f880bde8
    .word    0x02167160          @ 02058F00

@ ======================================================================
@ sub_02058F04  [arm]  addr=0x02058F04 size=0x1FE  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02058F04:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02058F04 f8432de9
    ldr      r5, [pc, #0x2b8]         @ 02058F08 b8529fe5
    ldr      r0, [r5, #4]             @ 02058F0C 040095e5
    cmp      r0, #0                   @ 02058F10 000050e3
    ldrne    r2, [r5]                 @ 02058F14 00209515
    cmpne    r2, #0                   @ 02058F18 00005213
    moveq    r0, #3                   @ 02058F1C 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02058F20 f883bd08
    ldr      r1, [r5, #8]             @ 02058F24 081095e5
    mov      r6, #1                   @ 02058F28 0160a0e3
    cmp      r1, #0xb                 @ 02058F2C 0b0051e3
    addls    pc, pc, r1, lsl #2       @ 02058F30 01f18f90
    b        loc_020591C0             @ 02058F34 a10000ea
    .word    0xEA00000A          @ 02058F38
    .word    0xEA00009F          @ 02058F3C
    .word    0xEA00000D          @ 02058F40
    .word    0xEA00009D          @ 02058F44
    .word    0xEA00001E          @ 02058F48
    .word    0xEA000030          @ 02058F4C
    .word    0xEA00009A          @ 02058F50
    .word    0xEA000035          @ 02058F54
    .word    0xEA000098          @ 02058F58
    .word    0xEA000064          @ 02058F5C
    .word    0xEA00008D          @ 02058F60
    .word    0xEA000094          @ 02058F64
    .word    0xE59F125C          @ 02058F68
    .word    0xE3A02000          @ 02058F6C
    .word    0xE5856008          @ 02058F70
    .word    0xEBFFF579          @ 02058F74
    .word    0xEA00008B          @ 02058F78
    .word    0xE59F024C          @ 02058F7C
    .word    0xE3A01003          @ 02058F80
    .word    0xE5851008          @ 02058F84
    .word    0xEBFFF5A5          @ 02058F88
    .word    0xE3500000          @ 02058F8C
    .word    0x1A000009          @ 02058F90
    .word    0xE5951000          @ 02058F94
    .word    0xE5910008          @ 02058F98
    .word    0xE5912004          @ 02058F9C
    .word    0xE3500000          @ 02058FA0
    .word    0x03520000          @ 02058FA4
    .word    0x1A000084          @ 02058FA8
    .word    0xEBFEB6A2          @ 02058FAC
    .word    0xE5952000          @ 02058FB0
    .word    0xE9820003          @ 02058FB4
    .word    0xEA000080          @ 02058FB8
    .word    0xE3A0000A          @ 02058FBC
    .word    0xE5850008          @ 02058FC0
    .word    0xEA00007D          @ 02058FC4
    .word    0xEBFEB69B          @ 02058FC8
    .word    0xE5954000          @ 02058FCC
    .word    0xE3A03000          @ 02058FD0
    .word    0xE9940014          @ 02058FD4
    .word    0xE0507002          @ 02058FD8
    .word    0xE0C10004          @ 02058FDC
    .word    0xE1A01300          @ 02058FE0
    .word    0xE59F21E8          @ 02058FE4
    .word    0xE1811D27          @ 02058FE8
    .word    0xE1A00307          @ 02058FEC
    .word    0xEBFF2BC2          @ 02058FF0
    .word    0xE59F21DC          @ 02058FF4
    .word    0xE3510000          @ 02058FF8
    .word    0x01500002          @ 02058FFC
    .word    0x33A00002          @ 02059000
    .word    0x35850008          @ 02059004
    .word    0x23A00005          @ 02059008
    .word    0x25850008          @ 0205900C
    .word    0xEA00006A          @ 02059010
    .word    0xE59F01C0          @ 02059014
    .word    0xE3A01006          @ 02059018
    .word    0xE5851008          @ 0205901C
    .word    0xEBFFF5AD          @ 02059020
    .word    0xE3500000          @ 02059024
    .word    0x13A0000A          @ 02059028
    .word    0xEA000060          @ 0205902C
    .word    0xE282000C          @ 02059030
    .word    0xEBFFF5DD          @ 02059034
    .word    0xE3500000          @ 02059038
    .word    0x13A0000A          @ 0205903C
    .word    0xE3A04000          @ 02059040
    .word    0x15850008          @ 02059044
    .word    0xE59F9178          @ 02059048
    .word    0xE2441001          @ 0205904C
    .word    0xE5990000          @ 02059050
    .word    0xE1A05004          @ 02059054
    .word    0xE580178C          @ 02059058
    .word    0xE3A08078          @ 0205905C
    .word    0xE0070894          @ 02059060
    .word    0xE5992000          @ 02059064
    .word    0xE0821007          @ 02059068
    .word    0xE591000C          @ 0205906C
    .word    0xE3500000          @ 02059070
    .word    0x0A000012          @ 02059074
    .word    0xE5D10078          @ 02059078
    .word    0xE3100002          @ 0205907C
    .word    0x0A00000F          @ 02059080
    .word    0xE5D10077          @ 02059084
    .word    0xE3500003          @ 02059088
    .word    0x8A00000C          @ 0205908C
    .word    0xE2820032          @ 02059090
    .word    0xE0800007          @ 02059094
    .word    0xEB00006E          @ 02059098
    .word    0xE3500000          @ 0205909C
    .word    0x0A000007          @ 020590A0
    .word    0xE5991000          @ 020590A4
    .word    0xE0810007          @ 020590A8
    .word    0xE1D001B0          @ 020590AC
    .word    0xE1500005          @ 020590B0
    .word    0x2581478C          @ 020590B4
    .word    0x25990000          @ 020590B8
    .word    0x20800007          @ 020590BC
    .word    0x21D051B0          @ 020590C0
    .word    0xE2844001          @ 020590C4
    .word    0xE3540010          @ 020590C8
    .word    0xBAFFFFE3          @ 020590CC
    .word    0xE59F40F0          @ 020590D0
    .word    0xE3A01008          @ 020590D4
    .word    0xE59F0100          @ 020590D8
    .word    0xE5841008          @ 020590DC
    .word    0xEBFFF53F          @ 020590E0
    .word    0xE3500000          @ 020590E4
    .word    0x13A0000B          @ 020590E8
    .word    0x15840008          @ 020590EC
    .word    0xEA000032          @ 020590F0
    .word    0xE592178C          @ 020590F4
    .word    0xE3510000          @ 020590F8
    .word    0xB3A0000B          @ 020590FC
    .hword   0x0008              @ 02059100

@ ======================================================================
@ sub_02059102  [thumb]  addr=0x02059102 size=0xE6  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02059102:
    .thumb
    push     {r0, r2, r7, lr}         @ 02059102 85b5
    movs     r5, r5                   @ 02059104 2d00
    rev      r0, r0                   @ 02059106 00ba
    movs     r2, r2                   @ 02059108 1200
    b        loc_02059612             @ 0205910A 82e2
    .word    0xE3A04078          @ 0205910C
    .word    0xE0200491          @ 02059110
    .word    0xE3A06020          @ 02059114
    .word    0xE5921000          @ 02059118
    .word    0xE1A02006          @ 0205911C
    .word    0xEBFEBBF6          @ 02059120
    .word    0xE5950000          @ 02059124
    .word    0xE1A02006          @ 02059128
    .word    0xE5901000          @ 0205912C
    .word    0xE590378C          @ 02059130
    .word    0xE2800056          @ 02059134
    .word    0xE0200493          @ 02059138
    .word    0xE2811020          @ 0205913C
    .word    0xEBFEBBEE          @ 02059140
    .word    0xE5951000          @ 02059144
    .word    0xE3A0200A          @ 02059148
    .word    0xE591378C          @ 0205914C
    .word    0xE5910000          @ 02059150
    .word    0xE0211493          @ 02059154
    .word    0xE5D11077          @ 02059158
    .word    0xE5801040          @ 0205915C
    .word    0xE5951000          @ 02059160
    .word    0xE591378C          @ 02059164
    .word    0xE5910000          @ 02059168
    .word    0xE0211493          @ 0205916C
    .word    0xE1D117BE          @ 02059170
    .word    0xE1C014B4          @ 02059174
    .word    0xE5950000          @ 02059178
    .word    0xE5901000          @ 0205917C
    .word    0xE590378C          @ 02059180
    .word    0xE2800032          @ 02059184
    .word    0xE0200493          @ 02059188
    .word    0xE2811046          @ 0205918C
    .word    0xEBFEBBDA          @ 02059190
    .word    0xE3A06002          @ 02059194
    .word    0xEA000008          @ 02059198
    .word    0xE59F0040          @ 0205919C
    .word    0xE3A01008          @ 020591A0
    .word    0xE5851008          @ 020591A4
    .word    0xEBFFF50D          @ 020591A8
    .word    0xE3500000          @ 020591AC
    .word    0x13A0000B          @ 020591B0
    .word    0x15850008          @ 020591B4
    .word    0xEA000000          @ 020591B8
    .hword   0x6003              @ 020591BC
loc_020591BE:
    b        loc_02059902             @ 020591BE a0e3
    .arm
loc_020591C0:
    mov      r0, r6                   @ 020591C0 0600a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020591C4 f883bde8
    .word    0x02167160          @ 020591C8
    .word    0x0205928C          @ 020591CC
    .word    0x020592A0          @ 020591D0
    .word    0x000082EA          @ 020591D4
    .word    0x00000BB8          @ 020591D8
    .word    0x020592B4          @ 020591DC
    .word    0x020592C8          @ 020591E0
    .word    0x020592DC          @ 020591E4

@ ======================================================================
@ sub_020591E8  [arm]  addr=0x020591E8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020591E8:
    .arm
    ldr      r0, [pc, #0x10]          @ 020591E8 10009fe5
    ldr      r1, [r0, #8]             @ 020591EC 081090e5
    cmp      r1, #4                   @ 020591F0 040051e3
    moveq    r1, #5                   @ 020591F4 0510a003
    streq    r1, [r0, #8]             @ 020591F8 08108005
    bx       lr                       @ 020591FC 1eff2fe1
    .word    0x02167160          @ 02059200

@ ======================================================================
@ sub_02059204  [arm]  addr=0x02059204 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02061338
@   - Called from 2 known site(s)
@ ======================================================================
sub_02059204:
    .arm
    push     {r3, r4, r5, lr}         @ 02059204 38402de9
    ldr      r4, [pc, #0x44]          @ 02059208 44409fe5
    ldr      r1, [r4, #4]             @ 0205920C 041094e5
    cmp      r1, #0                   @ 02059210 000051e3
    beq      loc_0205922C             @ 02059214 0400000a
    mov      r5, #0                   @ 02059218 0050a0e3
    mov      r2, r5                   @ 0205921C 0520a0e1
    mov      r0, #1                   @ 02059220 0100a0e3
    bl       sub_02061338             @ 02059224 432000eb
    str      r5, [r4, #4]             @ 02059228 045084e5
loc_0205922C:
    ldr      r4, [pc, #0x20]          @ 0205922C 20409fe5
    ldr      r1, [r4]                 @ 02059230 001094e5
    cmp      r1, #0                   @ 02059234 000051e3
    popeq    {r3, r4, r5, pc}         @ 02059238 3880bd08
    mov      r5, #0                   @ 0205923C 0050a0e3
    mov      r2, r5                   @ 02059240 0520a0e1
    mov      r0, #1                   @ 02059244 0100a0e3
    bl       sub_02061338             @ 02059248 3a2000eb
    str      r5, [r4]                 @ 0205924C 005084e5
    pop      {r3, r4, r5, pc}         @ 02059250 3880bde8
    .word    0x02167160          @ 02059254
    .word    0xE3A02000          @ 02059258
    .word    0xE7D01002          @ 0205925C
    .word    0xE3510020          @ 02059260
    .word    0x3A000001          @ 02059264
    .word    0xE351007E          @ 02059268
    .word    0x9A000001          @ 0205926C
    .word    0xE3A00000          @ 02059270
    .word    0xE12FFF1E          @ 02059274
    .word    0xE2822001          @ 02059278
    .word    0xE352000A          @ 0205927C
    .word    0xBAFFFFF5          @ 02059280
    .word    0xE3A00001          @ 02059284
    .word    0xE12FFF1E          @ 02059288
    .word    0xE59F0008          @ 0205928C
    .word    0xE3A01002          @ 02059290
    .word    0xE5801008          @ 02059294
    .word    0xE12FFF1E          @ 02059298
    .word    0x02167160          @ 0205929C
    .word    0xE59F0008          @ 020592A0
    .word    0xE3A01004          @ 020592A4
    .word    0xE5801008          @ 020592A8
    .word    0xE12FFF1E          @ 020592AC
    .word    0x02167160          @ 020592B0
    .word    0xE59F0008          @ 020592B4
    .word    0xE3A01007          @ 020592B8
    .word    0xE5801008          @ 020592BC
    .word    0xE12FFF1E          @ 020592C0
    .word    0x02167160          @ 020592C4
    .word    0xE59F0008          @ 020592C8
    .word    0xE3A01009          @ 020592CC
    .word    0xE5801008          @ 020592D0
    .word    0xE12FFF1E          @ 020592D4
    .word    0x02167160          @ 020592D8
    .word    0xE59F0008          @ 020592DC
    .word    0xE3A0100B          @ 020592E0
    .word    0xE5801008          @ 020592E4
    .word    0xE12FFF1E          @ 020592E8
    .word    0x02167160          @ 020592EC

@ ======================================================================
@ sub_020592F0  [arm]  addr=0x020592F0 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_0204E570
@   - Called from 1 known site(s)
@ ======================================================================
sub_020592F0:
    .arm
    push     {r3, r4, r5, lr}         @ 020592F0 38402de9
    mov      r0, #0x10                @ 020592F4 1000a0e3
    bl       sub_02057E00             @ 020592F8 c0faffeb
    mov      r4, r0                   @ 020592FC 0040a0e1
    mov      r5, #9                   @ 02059300 0950a0e3
    bl       sub_0204E570             @ 02059304 99d4ffeb
    cmp      r0, #0xc                 @ 02059308 0c0050e3
    addls    pc, pc, r0, lsl #2       @ 0205930C 00f18f90
    b        loc_020593BC             @ 02059310 290000ea
    .word    0xEA000028          @ 02059314
    .word    0xEA000027          @ 02059318
    .word    0xEA000026          @ 0205931C
    .word    0xEA000008          @ 02059320
    .word    0xEA000024          @ 02059324
    .word    0xEA000023          @ 02059328
    .word    0xEA000018          @ 0205932C
    .word    0xEA000021          @ 02059330
    .word    0xEA000020          @ 02059334
    .word    0xEA000017          @ 02059338
    .word    0xEA00001E          @ 0205933C
    .word    0xEA00001A          @ 02059340
    .word    0xEA000016          @ 02059344
    .word    0xE5D40D0C          @ 02059348
    .word    0xE5D45D0E          @ 0205934C
    .word    0xE1A00C80          @ 02059350
    .word    0xE1A00FA0          @ 02059354
    .word    0xE3500001          @ 02059358
    .word    0x1A000005          @ 0205935C
    .word    0xE5D40D13          @ 02059360
    .word    0xE3A01000          @ 02059364
    .word    0xE3A05007          @ 02059368
    .word    0xE0840100          @ 0205936C
    .word    0xE5C01444          @ 02059370
    .word    0xEA000010          @ 02059374
    .word    0xE3550003          @ 02059378
    .word    0x3A00000E          @ 0205937C
    .word    0xE3550005          @ 02059380
    .word    0x8A00000C          @ 02059384
    .word    0xE1A00005          @ 02059388
    .word    0xEB000064          @ 0205938C
    .word    0xEA000009          @ 02059390
    .word    0xEBFFD369          @ 02059394
    .word    0xEA000007          @ 02059398
    .word    0xEBFFD3FB          @ 0205939C
    .word    0xEA000005          @ 020593A0
    .word    0xEBFFD42A          @ 020593A4
    .word    0xE3A00004          @ 020593A8
    .word    0xEA000000          @ 020593AC
    .word    0xE3A00000          @ 020593B0
    .word    0xEBFFFAC3          @ 020593B4
    .word    0xE3A05011          @ 020593B8
loc_020593BC:
    mov      r0, r5                   @ 020593BC 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020593C0 3880bde8

@ ======================================================================
@ sub_020593C4  [arm]  addr=0x020593C4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02057EA8, sub_0204E570, sub_0204E63C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020593C4:
    .arm
    push     {r3, r4, r5, lr}         @ 020593C4 38402de9
    mov      r0, #0x10                @ 020593C8 1000a0e3
    bl       sub_02057E00             @ 020593CC 8bfaffeb
    mov      r4, r0                   @ 020593D0 0040a0e1
    bl       sub_02057EA8             @ 020593D4 b3faffeb
    mov      r5, r0                   @ 020593D8 0050a0e1
    bl       sub_0204E570             @ 020593DC 63d4ffeb
    cmp      r5, #2                   @ 020593E0 020055e3
    cmpeq    r0, #3                   @ 020593E4 03005003
    bne      loc_02059438             @ 020593E8 1200001a
    bl       sub_0204E63C             @ 020593EC 92d4ffeb
    mov      r2, #0                   @ 020593F0 0020a0e3
    mov      r1, #0x1000              @ 020593F4 011aa0e3

@ ======================================================================
@ sub_020593F8  [arm]  addr=0x020593F8 size=0xE8  category=unknown
@   - Contains a loop
@   - Calls: sub_020593F8, timer_02059674, timer_02059B4C, sub_02059720, timer_020597E0, sub_02059968, sub_02057EC8, sub_020594E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020593F8:
    .arm
    tst      r0, r1, asr r2           @ 020593F8 510210e1
    bne      loc_0205940C             @ 020593FC 0200001a
    add      r2, r2, #1               @ 02059400 012082e2
    cmp      r2, #0xc                 @ 02059404 0c0052e3
    ble      sub_020593F8             @ 02059408 faffffda
loc_0205940C:
    rsb      r0, r2, #0xd             @ 0205940C 0d0062e2
    add      r1, r4, #0xd00           @ 02059410 0d1c84e2
    strh     r0, [r1, #0x1e]          @ 02059414 be01c1e1
    mov      r2, #0x12c               @ 02059418 4b2fa0e3
    mov      r0, r4                   @ 0205941C 0400a0e1
    strh     r2, [r1, #0x22]          @ 02059420 b222c1e1
    mov      r2, #0x96                @ 02059424 9620a0e3
    strh     r2, [r1, #0x24]          @ 02059428 b422c1e1
    bl       timer_02059674           @ 0205942C 900000eb
loc_02059430:
    mov      r5, r0                   @ 02059430 0050a0e1
    b        sub_020594E0             @ 02059434 290000ea
loc_02059438:
    cmp      r5, #6                   @ 02059438 060055e3
    bne      loc_02059450             @ 0205943C 0300001a
    mov      r0, r4                   @ 02059440 0400a0e1
    mov      r1, r5                   @ 02059444 0510a0e1
    bl       timer_02059B4C           @ 02059448 bf0100eb
    b        loc_02059430             @ 0205944C f7ffffea
loc_02059450:
    cmp      r0, #3                   @ 02059450 030050e3
    beq      loc_02059460             @ 02059454 0100000a
    cmp      r0, #6                   @ 02059458 060050e3
    bne      loc_020594B4             @ 0205945C 1400001a
loc_02059460:
    mov      r0, r4                   @ 02059460 0400a0e1
    mov      r1, r5                   @ 02059464 0510a0e1
    bl       timer_02059B4C           @ 02059468 b70100eb
    mov      r5, r0                   @ 0205946C 0050a0e1
    cmp      r5, #7                   @ 02059470 070055e3
    beq      sub_020594E0             @ 02059474 1900000a
    cmp      r5, #3                   @ 02059478 030055e3
    bne      loc_0205948C             @ 0205947C 0200001a
    mov      r0, r4                   @ 02059480 0400a0e1
    bl       sub_02059720             @ 02059484 a50000eb
    b        loc_02059430             @ 02059488 e8ffffea
loc_0205948C:
    cmp      r5, #4                   @ 0205948C 040055e3
    bne      loc_020594A0             @ 02059490 0200001a
    mov      r0, r4                   @ 02059494 0400a0e1
    bl       timer_020597E0           @ 02059498 d00000eb
    b        loc_02059430             @ 0205949C e3ffffea
loc_020594A0:
    cmp      r5, #5                   @ 020594A0 050055e3
    bne      sub_020594E0             @ 020594A4 0d00001a
    mov      r0, r4                   @ 020594A8 0400a0e1
    bl       sub_02059968             @ 020594AC 2d0100eb
    b        loc_02059430             @ 020594B0 deffffea
loc_020594B4:
    cmp      r0, #0xb                 @ 020594B4 0b0050e3
    bne      loc_020594CC             @ 020594B8 0300001a
    mov      r0, #0                   @ 020594BC 0000a0e3
    bl       sub_02057EC8             @ 020594C0 80faffeb
    mov      r0, #0x11                @ 020594C4 1100a0e3
    pop      {r3, r4, r5, pc}         @ 020594C8 3880bde8
loc_020594CC:
    ble      sub_020594E0             @ 020594CC 030000da
    mov      r0, #4                   @ 020594D0 0400a0e3
    bl       sub_02057EC8             @ 020594D4 7bfaffeb
    mov      r0, #0x11                @ 020594D8 1100a0e3
    pop      {r3, r4, r5, pc}         @ 020594DC 3880bde8

@ ======================================================================
@ sub_020594E0  [arm]  addr=0x020594E0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020594E0:
    .arm
    mov      r0, r5                   @ 020594E0 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020594E4 3880bde8

@ ======================================================================
@ sub_020594E8  [arm]  addr=0x020594E8 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020594E8:
    .arm
    push     {r4, lr}                 @ 020594E8 10402de9
    mov      r4, r0                   @ 020594EC 0040a0e1
    mov      r0, #0x10                @ 020594F0 1000a0e3
    bl       sub_02057E00             @ 020594F4 41faffeb
    add      r1, r0, #0xd00           @ 020594F8 0d1c80e2
    ldrh     r1, [r1, #0x1e]          @ 020594FC be11d1e1
    add      r0, r0, #0xd00           @ 02059500 0d0c80e2
    ldrh     r3, [r0, #0x16]          @ 02059504 b631d0e1
    cmp      r4, r1                   @ 02059508 010054e1
    movhi    r4, r1                   @ 0205950C 0140a081
    sub      r1, r4, #1               @ 02059510 011044e2
    mov      r2, #1                   @ 02059514 0120a0e3
    orr      r1, r3, r2, lsl r1       @ 02059518 121183e1
    strh     r1, [r0, #0x16]          @ 0205951C b611c0e1
    pop      {r4, pc}                 @ 02059520 1080bde8

@ ======================================================================
@ sub_02059524  [arm]  addr=0x02059524 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059524:
    .arm
    push     {r4, r5, r6, lr}         @ 02059524 70402de9
    mov      r5, r0                   @ 02059528 0050a0e1
    mov      r0, #0x10                @ 0205952C 1000a0e3
    bl       sub_02057E00             @ 02059530 32faffeb
    mov      r4, r0                   @ 02059534 0040a0e1
    cmp      r5, #3                   @ 02059538 030055e3
    beq      sub_02059554             @ 0205953C 0400000a
    cmp      r5, #4                   @ 02059540 040055e3
    beq      loc_02059584             @ 02059544 0e00000a
    cmp      r5, #5                   @ 02059548 050055e3
    beq      sub_0205962C             @ 0205954C 3600000a
    pop      {r4, r5, r6, pc}         @ 02059550 7080bde8

@ ======================================================================
@ sub_02059554  [thumb]  addr=0x02059554 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0204E63C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02059554:
    .thumb
    push     {r3, r4, r5, lr}         @ 02059554 38b5
    .hword   0xEBFE              @ 02059556
    .word    0xE5840CB0          @ 02059558
    .word    0xE5841CB4          @ 0205955C
    .word    0xE2840C0D          @ 02059560
    .word    0xE1D021D1          @ 02059564
    .word    0xE59F10F8          @ 02059568
    .word    0xE59F00F8          @ 0205956C
    .word    0xE7912102          @ 02059570
    .word    0xE59F10F4          @ 02059574
    .word    0xE3822602          @ 02059578
    .word    0xEBFFD2CB          @ 0205957C
    .word    0xE8BD8070          @ 02059580
    .arm
loc_02059584:
    ldrb     r1, [r4, #0xd0f]         @ 02059584 0f1dd4e5
    mov      r0, #0xc0                @ 02059588 c000a0e3
    mov      r5, #1                   @ 0205958C 0150a0e3
    mla      r0, r1, r0, r4           @ 02059590 914020e0
    add      r0, r0, #0x400           @ 02059594 010b80e2
    ldrh     r0, [r0, #0xa6]          @ 02059598 b60ad0e1
    sub      r0, r0, #1               @ 0205959C 010040e2
    lsl      r0, r5, r0               @ 020595A0 1500a0e1
    lsl      r6, r0, #0x10            @ 020595A4 0068a0e1
    bl       sub_0204E63C             @ 020595A8 23d4ffeb
    tst      r0, r6, lsr #16          @ 020595AC 260810e1
    moveq    r5, #0                   @ 020595B0 0050a003
    cmp      r5, #1                   @ 020595B4 010055e3
    bne      loc_02059610             @ 020595B8 1400001a

@ ======================================================================
@ sub_020595BC  [thumb]  addr=0x020595BC size=0x70  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020595BC:
    .thumb
    push     {r1, r2, r3, r4, lr}     @ 020595BC 1eb5
    .hword   0xEBFE              @ 020595BE
    .word    0xE5840CB0          @ 020595C0
    .word    0xE5841CB4          @ 020595C4
    .word    0xE5D42D0F          @ 020595C8
    .word    0xE3A000C0          @ 020595CC
    .word    0xE2841074          @ 020595D0
    .word    0xE1650082          @ 020595D4
    .word    0xE0840005          @ 020595D8
    .word    0xE2800B01          @ 020595DC
    .word    0xE1D02AB6          @ 020595E0
    .word    0xE284007C          @ 020595E4
    .word    0xE2814B01          @ 020595E8
    .word    0xE2421001          @ 020595EC
    .word    0xE3811603          @ 020595F0
    .word    0xE2803B01          @ 020595F4
    .word    0xE1A02801          @ 020595F8
    .word    0xE0840005          @ 020595FC
    .word    0xE0831005          @ 02059600
    .word    0xE1A02822          @ 02059604
    .word    0xEBFFD2A8          @ 02059608
    .word    0xE8BD8070          @ 0205960C
    .arm
loc_02059610:
    ldrb     r1, [r4, #0xd0f]         @ 02059610 0f1dd4e5
    add      r0, r4, #0x47            @ 02059614 470084e2
    add      r2, r0, #0x400           @ 02059618 012b80e2
    ldrb     r0, [r2, r1, lsl #2]     @ 0205961C 0101d2e7
    orr      r0, r0, #0x80            @ 02059620 800080e3
    strb     r0, [r2, r1, lsl #2]     @ 02059624 0101c2e7
    pop      {r4, r5, r6, pc}         @ 02059628 7080bde8

@ ======================================================================
@ sub_0205962C  [thumb]  addr=0x0205962C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205962C:
    .thumb
    push     {r1, lr}                 @ 0205962C 02b5
    .hword   0xEBFE              @ 0205962E
    .word    0xE5840CB0          @ 02059630
    .word    0xE5841CB4          @ 02059634
    .word    0xE2842C0D          @ 02059638
    .word    0xE5D43D0F          @ 0205963C
    .word    0xE2841FC1          @ 02059640
    .word    0xE3A00024          @ 02059644
    .word    0xE0211093          @ 02059648
    .word    0xE1D231D1          @ 0205964C
    .word    0xE59F2010          @ 02059650
    .word    0xE59F0010          @ 02059654
    .word    0xE7922103          @ 02059658
    .word    0xE3822603          @ 0205965C
    .word    0xEBFFD292          @ 02059660
    .word    0xE8BD8070          @ 02059664
    .word    0x0211C300          @ 02059668
    .word    0x0211C2AC          @ 0205966C
    .word    0x0211C2B4          @ 02059670

@ ======================================================================
@ timer_02059674  [arm]  addr=0x02059674 size=0x60  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C, sub_02059CEC, timer_0204E0B0
@   - Called from 1 known site(s)
@ ======================================================================
timer_02059674:
    .arm
    push     {r4, lr}                 @ 02059674 10402de9
    mov      r4, r0                   @ 02059678 0040a0e1
    bl       timer_02006A3C           @ 0205967C eeb4feeb
    str      r0, [r4, #0xcb0]         @ 02059680 b00c84e5
    mov      r0, #0                   @ 02059684 0000a0e3
    str      r1, [r4, #0xcb4]         @ 02059688 b41c84e5
    bl       sub_02059CEC             @ 0205968C 960100eb
    strb     r0, [r4, #0xd11]         @ 02059690 110dc4e5
    bl       timer_02006A3C           @ 02059694 e8b4feeb
    add      r2, r4, #0xd00           @ 02059698 0d2c84e2
    str      r0, [r4, #0xcb0]         @ 0205969C b00c84e5
    str      r1, [r4, #0xcb4]         @ 020596A0 b41c84e5
    ldrsb    r2, [r2, #0x11]          @ 020596A4 d121d2e1
    ldr      r1, [pc, #0x18]          @ 020596A8 18109fe5 | ptr 0x0211C300
    ldr      r0, [pc, #0x18]          @ 020596AC 18009fe5 | ptr 0x0211C2AC
    ldr      r2, [r1, r2, lsl #2]     @ 020596B0 022191e7
    ldr      r1, [pc, #0x14]          @ 020596B4 14109fe5 | ptr 0x0211C2B4
    orr      r2, r2, #0x200000        @ 020596B8 022682e3
    bl       timer_0204E0B0           @ 020596BC 7bd2ffeb
    mov      r0, #3                   @ 020596C0 0300a0e3
    pop      {r4, pc}                 @ 020596C4 1080bde8
    .word    0x0211C300          @ 020596C8
    .word    0x0211C2AC          @ 020596CC
    .word    0x0211C2B4          @ 020596D0

@ ======================================================================
@ sub_020596D4  [arm]  addr=0x020596D4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058A48, sub_02059CEC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020596D4:
    .arm
    push     {r4, lr}                 @ 020596D4 10402de9
    mov      r4, r0                   @ 020596D8 0040a0e1
    ldrb     r2, [r4, #0xd0b]         @ 020596DC 0b2dd4e5
    mov      r0, #0                   @ 020596E0 0000a0e3
    strb     r0, [r4, #0xd15]         @ 020596E4 150dc4e5
    lsl      r1, r2, #0x18            @ 020596E8 021ca0e1
    lsr      r1, r1, #0x1c            @ 020596EC 211ea0e1
    add      r1, r1, #1               @ 020596F0 011081e2
    and      r1, r1, #0xff            @ 020596F4 ff1001e2
    bic      r2, r2, #0xf0            @ 020596F8 f020c2e3
    lsl      r1, r1, #0x1c            @ 020596FC 011ea0e1
    orr      r1, r2, r1, lsr #24      @ 02059700 211c82e1
    strb     r1, [r4, #0xd0b]         @ 02059704 0b1dc4e5
    bl       sub_02058A48             @ 02059708 cefcffeb
    mov      r0, #1                   @ 0205970C 0100a0e3
    bl       sub_02059CEC             @ 02059710 750100eb
    strb     r0, [r4, #0xd11]         @ 02059714 110dc4e5
    mov      r0, #3                   @ 02059718 0300a0e3
    pop      {r4, pc}                 @ 0205971C 1080bde8

@ ======================================================================
@ sub_02059720  [arm]  addr=0x02059720 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C, thunk_02023F00, sub_020597C8, sub_02059D90, sub_02059A98, timer_0204E0B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059720:
    .arm
    push     {r3, r4, r5, lr}         @ 02059720 38402de9
    mov      r4, r0                   @ 02059724 0040a0e1
    bl       timer_02006A3C           @ 02059728 c3b4feeb
    ldr      r2, [r4, #0xcb0]         @ 0205972C b02c94e5
    mov      r5, #0                   @ 02059730 0050a0e3
    subs     ip, r0, r2               @ 02059734 02c050e0
    ldr      r0, [r4, #0xcb4]         @ 02059738 b40c94e5
    ldr      r2, [pc, #0x8c]          @ 0205973C 8c209fe5
    sbc      r0, r1, r0               @ 02059740 0000c1e0
    lsl      r1, r0, #6               @ 02059744 0013a0e1
    mov      r3, r5                   @ 02059748 0530a0e1
    orr      r1, r1, ip, lsr #26      @ 0205974C 2c1d81e1
    lsl      r0, ip, #6               @ 02059750 0c03a0e1
    bl       thunk_02023F00           @ 02059754 e929ffeb
    add      r2, r4, #0xd00           @ 02059758 0d2c84e2
    ldrh     r3, [r2, #0x22]          @ 0205975C b232d2e1
    cmp      r1, r3, asr #31          @ 02059760 c30f51e1
    cmpeq    r0, r3                   @ 02059764 03005001
    blo      sub_020597C8             @ 02059768 1600003a
    ldrsb    r0, [r2, #0x11]          @ 0205976C d101d2e1
    bl       sub_02059D90             @ 02059770 860100eb
    strb     r0, [r4, #0xd11]         @ 02059774 110dc4e5
    add      r0, r4, #0xd00           @ 02059778 0d0c84e2
    ldrsb    r1, [r0, #0x11]          @ 0205977C d111d0e1
    sub      r0, r5, #1               @ 02059780 010045e2
    cmp      r1, r0                   @ 02059784 000051e1
    bne      loc_0205979C             @ 02059788 0300001a
    mov      r0, r4                   @ 0205978C 0400a0e1
    mov      r1, #3                   @ 02059790 0310a0e3
    bl       sub_02059A98             @ 02059794 bf0000eb
    pop      {r3, r4, r5, pc}         @ 02059798 3880bde8
loc_0205979C:
    bl       timer_02006A3C           @ 0205979C a6b4feeb
    add      r2, r4, #0xd00           @ 020597A0 0d2c84e2
    ldrsb    r3, [r2, #0x11]          @ 020597A4 d131d2e1
    ldr      r2, [pc, #0x24]          @ 020597A8 24209fe5 | ptr 0x0211C300
    str      r0, [r4, #0xcb0]         @ 020597AC b00c84e5
    ldr      r2, [r2, r3, lsl #2]     @ 020597B0 032192e7
    str      r1, [r4, #0xcb4]         @ 020597B4 b41c84e5
    ldr      r0, [pc, #0x18]          @ 020597B8 18009fe5 | ptr 0x0211C2AC
    ldr      r1, [pc, #0x18]          @ 020597BC 18109fe5 | ptr 0x0211C2B4
    orr      r2, r2, #0x200000        @ 020597C0 022682e3
    bl       timer_0204E0B0           @ 020597C4 39d2ffeb

@ ======================================================================
@ sub_020597C8  [arm]  addr=0x020597C8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020597C8:
    .arm
    mov      r0, #3                   @ 020597C8 0300a0e3
    pop      {r3, r4, r5, pc}         @ 020597CC 3880bde8
    .word    0x000082EA          @ 020597D0
    .word    0x0211C300          @ 020597D4
    .word    0x0211C2AC          @ 020597D8
    .word    0x0211C2B4          @ 020597DC

@ ======================================================================
@ timer_020597E0  [arm]  addr=0x020597E0 size=0x8C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C, thunk_02023F00
@   - Called from 1 known site(s)
@ ======================================================================
timer_020597E0:
    .arm
    push     {r4, r5, r6, lr}         @ 020597E0 70402de9
    mov      r4, r0                   @ 020597E4 0040a0e1
    bl       timer_02006A3C           @ 020597E8 93b4feeb
    ldr      r2, [r4, #0xcb0]         @ 020597EC b02c94e5
    ldr      r3, [r4, #0xcb4]         @ 020597F0 b43c94e5
    subs     r5, r0, r2               @ 020597F4 025050e0
    sbc      r0, r1, r3               @ 020597F8 0300c1e0
    lsl      r1, r0, #6               @ 020597FC 0013a0e1
    ldr      r2, [pc, #0x15c]         @ 02059800 5c219fe5
    orr      r1, r1, r5, lsr #26      @ 02059804 251d81e1
    lsl      r0, r5, #6               @ 02059808 0503a0e1
    mov      r3, #0                   @ 0205980C 0030a0e3
    bl       thunk_02023F00           @ 02059810 ba29ffeb
    add      r2, r4, #0xd00           @ 02059814 0d2c84e2
    ldrh     r2, [r2, #0x24]          @ 02059818 b422d2e1
    cmp      r1, r2, asr #31          @ 0205981C c20f51e1
    cmpeq    r0, r2                   @ 02059820 02005001
    bhs      loc_02059844             @ 02059824 0600002a
    ldrb     r0, [r4, #0xd0f]         @ 02059828 0f0dd4e5
    add      r0, r4, r0, lsl #2       @ 0205982C 000184e0
    ldrb     r0, [r0, #0x447]         @ 02059830 4704d0e5
    lsl      r0, r0, #0x18            @ 02059834 000ca0e1
    lsr      r0, r0, #0x1f            @ 02059838 a00fa0e1
    cmp      r0, #1                   @ 0205983C 010050e3
    bne      loc_0205995C             @ 02059840 4500001a
loc_02059844:
    ldrb     r1, [r4, #0xd0f]         @ 02059844 0f1dd4e5
    add      r0, r4, #0x47            @ 02059848 470084e2
    add      r2, r0, #0x400           @ 0205984C 012b80e2
    ldrb     r0, [r2, r1, lsl #2]     @ 02059850 0101d2e7
    orr      r0, r0, #0x80            @ 02059854 800080e3
    strb     r0, [r2, r1, lsl #2]     @ 02059858 0101c2e7
    ldrb     r2, [r4, #0xd12]         @ 0205985C 122dd4e5
    ldrb     r1, [r4, #0xd0f]         @ 02059860 0f1dd4e5
    cmp      r1, r2                   @ 02059864 020051e1
    bhs      loc_0205989C             @ 02059868 0b00002a

@ ======================================================================
@ sub_0205986C  [arm]  addr=0x0205986C size=0xFC  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205986C, sub_02059A98, sub_0204E63C, timer_02006A3C, timer_0204E0B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205986C:
    .arm
    add      r0, r4, r1, lsl #2       @ 0205986C 010184e0
    ldrb     r0, [r0, #0x447]         @ 02059870 4704d0e5
    lsl      r0, r0, #0x18            @ 02059874 000ca0e1
    lsrs     r0, r0, #0x1f            @ 02059878 a00fb0e1
    beq      loc_0205989C             @ 0205987C 0600000a
    ldrb     r0, [r4, #0xd0f]         @ 02059880 0f0dd4e5
    ldrb     r2, [r4, #0xd12]         @ 02059884 122dd4e5
    add      r0, r0, #1               @ 02059888 010080e2
    and      r1, r0, #0xff            @ 0205988C ff1000e2
    strb     r0, [r4, #0xd0f]         @ 02059890 0f0dc4e5
    cmp      r1, r2                   @ 02059894 020051e1
    blo      sub_0205986C             @ 02059898 f3ffff3a
loc_0205989C:
    cmp      r2, r1                   @ 0205989C 010052e1
    bhi      loc_020598BC             @ 020598A0 0500008a
    mov      r2, #0                   @ 020598A4 0020a0e3
    mov      r0, r4                   @ 020598A8 0400a0e1
    mov      r1, #4                   @ 020598AC 0410a0e3
    strb     r2, [r4, #0xd0f]         @ 020598B0 0f2dc4e5
    bl       sub_02059A98             @ 020598B4 770000eb
    pop      {r4, r5, r6, pc}         @ 020598B8 7080bde8
loc_020598BC:
    mov      r0, #0xc0                @ 020598BC c000a0e3
    mla      r0, r1, r0, r4           @ 020598C0 914020e0
    add      r0, r0, #0x400           @ 020598C4 010b80e2
    ldrh     r0, [r0, #0xa6]          @ 020598C8 b60ad0e1
    mov      r6, #1                   @ 020598CC 0160a0e3
    sub      r0, r0, #1               @ 020598D0 010040e2
    lsl      r0, r6, r0               @ 020598D4 1600a0e1
    lsl      r5, r0, #0x10            @ 020598D8 0058a0e1
    bl       sub_0204E63C             @ 020598DC 56d3ffeb
    tst      r0, r5, lsr #16          @ 020598E0 250810e1
    moveq    r6, #0                   @ 020598E4 0060a003
    cmp      r6, #1                   @ 020598E8 010056e3
    bne      loc_02059944             @ 020598EC 1400001a
    bl       timer_02006A3C           @ 020598F0 51b4feeb
    ldrb     r5, [r4, #0xd0f]         @ 020598F4 0f5dd4e5
    mov      r2, #0xc0                @ 020598F8 c020a0e3
    add      r3, r4, #0x74            @ 020598FC 743084e2
    smulbb   r2, r5, r2               @ 02059900 850262e1
    add      r5, r4, r2               @ 02059904 025084e0
    str      r0, [r4, #0xcb0]         @ 02059908 b00c84e5
    str      r1, [r4, #0xcb4]         @ 0205990C b41c84e5
    add      r0, r5, #0x400           @ 02059910 010b85e2
    ldrh     r1, [r0, #0xa6]          @ 02059914 b61ad0e1
    add      r0, r4, #0x7c            @ 02059918 7c0084e2
    add      r5, r3, #0x400           @ 0205991C 015b83e2
    sub      r1, r1, #1               @ 02059920 011041e2
    orr      r1, r1, #0x300000        @ 02059924 031681e3
    add      r4, r0, #0x400           @ 02059928 014b80e2
    lsl      r3, r1, #0x10            @ 0205992C 0138a0e1
    add      r0, r5, r2               @ 02059930 020085e0
    add      r1, r4, r2               @ 02059934 021084e0
    lsr      r2, r3, #0x10            @ 02059938 2328a0e1
    bl       timer_0204E0B0           @ 0205993C dbd1ffeb
    b        loc_0205995C             @ 02059940 050000ea
loc_02059944:
    ldrb     r1, [r4, #0xd0f]         @ 02059944 0f1dd4e5
    add      r0, r4, #0x47            @ 02059948 470084e2
    add      r2, r0, #0x400           @ 0205994C 012b80e2
    ldrb     r0, [r2, r1, lsl #2]     @ 02059950 0101d2e7
    orr      r0, r0, #0x80            @ 02059954 800080e3
    strb     r0, [r2, r1, lsl #2]     @ 02059958 0101c2e7
loc_0205995C:
    mov      r0, #4                   @ 0205995C 0400a0e3
    pop      {r4, r5, r6, pc}         @ 02059960 7080bde8
    .word    0x000082EA          @ 02059964

@ ======================================================================
@ sub_02059968  [arm]  addr=0x02059968 size=0x130  category=unknown
@   - Uses multiply instructions
@   - Calls: timer_02006A3C, thunk_02023F00, sub_02059E28, sub_02059A98, timer_0204E0B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059968:
    .arm
    push     {r4, lr}                 @ 02059968 10402de9
    mov      r4, r0                   @ 0205996C 0040a0e1
    bl       timer_02006A3C           @ 02059970 31b4feeb
    ldr      r2, [r4, #0xcb0]         @ 02059974 b02c94e5
    ldr      r3, [r4, #0xcb4]         @ 02059978 b43c94e5
    subs     ip, r0, r2               @ 0205997C 02c050e0
    sbc      r0, r1, r3               @ 02059980 0300c1e0
    lsl      r1, r0, #6               @ 02059984 0013a0e1
    ldr      r2, [pc, #0xfc]          @ 02059988 fc209fe5
    orr      r1, r1, ip, lsr #26      @ 0205998C 2c1d81e1
    lsl      r0, ip, #6               @ 02059990 0c03a0e1
    mov      r3, #0                   @ 02059994 0030a0e3
    bl       thunk_02023F00           @ 02059998 5829ffeb
    add      r2, r4, #0xd00           @ 0205999C 0d2c84e2
    ldrh     r2, [r2, #0x24]          @ 020599A0 b422d2e1
    cmp      r1, r2, asr #31          @ 020599A4 c20f51e1
    cmpeq    r0, r2                   @ 020599A8 02005001
    bhs      loc_020599D0             @ 020599AC 0700002a
    ldrb     r1, [r4, #0xd0f]         @ 020599B0 0f1dd4e5
    mov      r0, #0x24                @ 020599B4 2400a0e3
    mla      r0, r1, r0, r4           @ 020599B8 914020e0
    ldrb     r0, [r0, #0x300]         @ 020599BC 0003d0e5
    lsl      r0, r0, #0x1c            @ 020599C0 000ea0e1
    lsr      r0, r0, #0x1c            @ 020599C4 200ea0e1
    cmp      r0, #1                   @ 020599C8 010050e3
    bne      loc_02059A84             @ 020599CC 2c00001a
loc_020599D0:
    ldrb     r1, [r4, #0xd0f]         @ 020599D0 0f1dd4e5
    mov      r0, #0x24                @ 020599D4 2400a0e3
    add      r2, r4, #0x300           @ 020599D8 032c84e2
    smulbb   r1, r1, r0               @ 020599DC 810061e1
    ldrb     r0, [r2, r1]             @ 020599E0 0100d2e7
    bic      r0, r0, #0xf             @ 020599E4 0f00c0e3
    strb     r0, [r2, r1]             @ 020599E8 0100c2e7
    ldrb     r0, [r4, #0xd0f]         @ 020599EC 0f0dd4e5
    ldrb     r1, [r4, #0xd10]         @ 020599F0 101dd4e5
    add      r2, r0, #1               @ 020599F4 012080e2
    and      r0, r2, #0xff            @ 020599F8 ff0002e2
    strb     r2, [r4, #0xd0f]         @ 020599FC 0f2dc4e5
    cmp      r1, r0                   @ 02059A00 000051e1
    bhi      loc_02059A24             @ 02059A04 0600008a
    ldrb     r1, [r4, #0xd15]         @ 02059A08 151dd4e5
    mov      r0, #0                   @ 02059A0C 0000a0e3
    strb     r0, [r4, #0xd0f]         @ 02059A10 0f0dc4e5
    add      r0, r1, #1               @ 02059A14 010081e2
    strb     r0, [r4, #0xd15]         @ 02059A18 150dc4e5
    bl       sub_02059E28             @ 02059A1C 010100eb
    strb     r0, [r4, #0xd11]         @ 02059A20 110dc4e5
loc_02059A24:
    add      r0, r4, #0xd00           @ 02059A24 0d0c84e2
    ldrsb    r0, [r0, #0x11]          @ 02059A28 d101d0e1
    cmp      r0, #0                   @ 02059A2C 000050e3
    bge      loc_02059A4C             @ 02059A30 050000aa
    mov      r2, #0                   @ 02059A34 0020a0e3
    mov      r0, r4                   @ 02059A38 0400a0e1
    mov      r1, #5                   @ 02059A3C 0510a0e3
    strb     r2, [r4, #0xd15]         @ 02059A40 152dc4e5
    bl       sub_02059A98             @ 02059A44 130000eb
    pop      {r4, pc}                 @ 02059A48 1080bde8
loc_02059A4C:
    bl       timer_02006A3C           @ 02059A4C fab3feeb
    add      r3, r4, #0xd00           @ 02059A50 0d3c84e2
    ldrb     ip, [r4, #0xd0f]         @ 02059A54 0fcdd4e5
    add      lr, r4, #0x304           @ 02059A58 c1ef84e2
    mov      r2, #0x24                @ 02059A5C 2420a0e3
    str      r1, [r4, #0xcb4]         @ 02059A60 b41c84e5
    str      r0, [r4, #0xcb0]         @ 02059A64 b00c84e5
    mla      r1, ip, r2, lr           @ 02059A68 9ce221e0
    ldrsb    r3, [r3, #0x11]          @ 02059A6C d131d3e1
    ldr      r2, [pc, #0x18]          @ 02059A70 18209fe5 | ptr 0x0211C300
    ldr      r0, [pc, #0x18]          @ 02059A74 18009fe5 | ptr 0x0211C2AC
    ldr      r2, [r2, r3, lsl #2]     @ 02059A78 032192e7
    orr      r2, r2, #0x300000        @ 02059A7C 032682e3
    bl       timer_0204E0B0           @ 02059A80 8ad1ffeb
loc_02059A84:
    mov      r0, #5                   @ 02059A84 0500a0e3
    pop      {r4, pc}                 @ 02059A88 1080bde8
    .word    0x000082EA          @ 02059A8C
    .word    0x0211C300          @ 02059A90
    .word    0x0211C2AC          @ 02059A94

@ ======================================================================
@ sub_02059A98  [arm]  addr=0x02059A98 size=0xB4  category=unknown
@   - Contains a loop
@   - Calls: sub_02058A48, sub_02059C6C, sub_020596D4, sub_02059524
@   - Called from 4 known site(s)
@ ======================================================================
sub_02059A98:
    .arm
    push     {r3, r4, r5, lr}         @ 02059A98 38402de9
    mov      r4, r1                   @ 02059A9C 0140a0e1
    mov      r5, r0                   @ 02059AA0 0050a0e1
    cmp      r4, #3                   @ 02059AA4 030054e3
    beq      loc_02059AC0             @ 02059AA8 0400000a
    cmp      r4, #4                   @ 02059AAC 040054e3
    beq      loc_02059B18             @ 02059AB0 1800000a
    cmp      r4, #5                   @ 02059AB4 050054e3
    beq      loc_02059B1C             @ 02059AB8 1700000a
    b        loc_02059B3C             @ 02059ABC 1e0000ea
loc_02059AC0:
    ldrb     r1, [r5, #0xd12]         @ 02059AC0 121dd5e5
    cmp      r1, #0                   @ 02059AC4 000051e3
    bne      loc_02059ADC             @ 02059AC8 0300001a
    add      r1, r5, #0xd00           @ 02059ACC 0d1c85e2
    ldrh     r1, [r1, #0x16]          @ 02059AD0 b611d1e1
    cmp      r1, #0                   @ 02059AD4 000051e3
    beq      loc_02059AFC             @ 02059AD8 0700000a
loc_02059ADC:
    mov      r0, #1                   @ 02059ADC 0100a0e3
    bl       sub_02058A48             @ 02059AE0 d8fbffeb
    cmp      r0, #1                   @ 02059AE4 010050e3
    moveq    r4, #4                   @ 02059AE8 0440a003
    beq      loc_02059B3C             @ 02059AEC 1200000a
    mov      r0, r5                   @ 02059AF0 0500a0e1
loc_02059AF4:
    bl       sub_02059C6C             @ 02059AF4 5c0000eb
    b        loc_02059B38             @ 02059AF8 0e0000ea
loc_02059AFC:
    ldrb     r1, [r5, #0xd0b]         @ 02059AFC 0b1dd5e5
    lsl      r1, r1, #0x18            @ 02059B00 011ca0e1
    lsr      r1, r1, #0x1c            @ 02059B04 211ea0e1
    cmp      r1, #1                   @ 02059B08 010051e3
    movhs    r4, #6                   @ 02059B0C 0640a023
    bhs      loc_02059B3C             @ 02059B10 0900002a
    b        loc_02059B34             @ 02059B14 060000ea
loc_02059B18:
    b        loc_02059AF4             @ 02059B18 f5ffffea
loc_02059B1C:
    ldrb     r1, [r5, #0xd0b]         @ 02059B1C 0b1dd5e5
    lsl      r1, r1, #0x18            @ 02059B20 011ca0e1
    lsr      r1, r1, #0x1c            @ 02059B24 211ea0e1
    cmp      r1, #1                   @ 02059B28 010051e3
    movhs    r4, #6                   @ 02059B2C 0640a023
    bhs      loc_02059B3C             @ 02059B30 0100002a
loc_02059B34:
    bl       sub_020596D4             @ 02059B34 e6feffeb
loc_02059B38:
    mov      r4, r0                   @ 02059B38 0040a0e1
loc_02059B3C:
    mov      r0, r4                   @ 02059B3C 0400a0e1
    bl       sub_02059524             @ 02059B40 77feffeb
    mov      r0, r4                   @ 02059B44 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02059B48 3880bde8

@ ======================================================================
@ timer_02059B4C  [arm]  addr=0x02059B4C size=0x28  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02059B94
@   - Called from 1 known site(s)
@ ======================================================================
timer_02059B4C:
    .arm
    push     {r4, r5, r6, lr}         @ 02059B4C 70402de9
    mov      r5, r1                   @ 02059B50 0150a0e1
    mov      r6, r0                   @ 02059B54 0060a0e1
    cmp      r5, #0x11                @ 02059B58 110055e3
    moveq    r0, r5                   @ 02059B5C 0500a001
    popeq    {r4, r5, r6, pc}         @ 02059B60 7080bd08
    ldrb     r1, [r6, #0xd12]         @ 02059B64 121dd6e5
    mov      r4, #0                   @ 02059B68 0040a0e3
    cmp      r1, #0                   @ 02059B6C 000051e3
    bls      timer_02059B94           @ 02059B70 0700009a

@ ======================================================================
@ timer_02059B74  [arm]  addr=0x02059B74 size=0x20  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02059B74
@   - Called from 1 known site(s)
@ ======================================================================
timer_02059B74:
    .arm
    add      r0, r6, r4, lsl #2       @ 02059B74 040186e0
    ldrb     r0, [r0, #0x444]         @ 02059B78 4404d0e5
    cmp      r0, #0                   @ 02059B7C 000050e3
    beq      timer_02059B94           @ 02059B80 0300000a
    add      r0, r4, #1               @ 02059B84 010084e2
    and      r4, r0, #0xff            @ 02059B88 ff4000e2
    cmp      r4, r1                   @ 02059B8C 010054e1
    blo      timer_02059B74           @ 02059B90 f7ffff3a

@ ======================================================================
@ timer_02059B94  [arm]  addr=0x02059B94 size=0xD8  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02057EC8, timer_0204E140
@   - Called from 1 known site(s)
@ ======================================================================
timer_02059B94:
    .arm
    cmp      r5, #6                   @ 02059B94 060055e3
    bne      loc_02059BC4             @ 02059B98 0900001a
    cmp      r1, r4                   @ 02059B9C 040051e1
    bne      loc_02059C50             @ 02059BA0 2a00001a
    cmp      r4, #0                   @ 02059BA4 000054e3
    bne      loc_02059BB4             @ 02059BA8 0100001a
    mov      r0, #5                   @ 02059BAC 0500a0e3
    b        loc_02059BB8             @ 02059BB0 000000ea
loc_02059BB4:
    mov      r0, #6                   @ 02059BB4 0600a0e3
loc_02059BB8:
    bl       sub_02057EC8             @ 02059BB8 c2f8ffeb
    mov      r0, #0x11                @ 02059BBC 1100a0e3
    pop      {r4, r5, r6, pc}         @ 02059BC0 7080bde8
loc_02059BC4:
    cmp      r1, #0                   @ 02059BC4 000051e3
    moveq    r0, r5                   @ 02059BC8 0500a001
    .thumb
    strh     r0, [r6, #2]             @ 02059BCC 7080
    lsrs     r5, r7, #2               @ 02059BCE bd08
    movs     r4, r0                   @ 02059BD0 0400
    b        loc_02059E78             @ 02059BD2 51e1
    .word    0x01A00005          @ 02059BD4
    .word    0x08BD8070          @ 02059BD8
    .word    0xE5D60D0C          @ 02059BDC
    .word    0xE1A00D00          @ 02059BE0
    .word    0xE1A00FA0          @ 02059BE4
    .word    0xE3500001          @ 02059BE8
    .word    0x1A000004          @ 02059BEC
    .word    0xE0860104          @ 02059BF0
    .word    0xE5D00446          @ 02059BF4
    .word    0xE3500014          @ 02059BF8
    .word    0x31A00005          @ 02059BFC
    .word    0x38BD8070          @ 02059C00
    .word    0xE0860104          @ 02059C04
    .word    0xE5D00445          @ 02059C08
    .word    0xE3500007          @ 02059C0C
    .word    0x3A000002          @ 02059C10
    .word    0xE350000A          @ 02059C14
    .word    0x91A00005          @ 02059C18
    .word    0x98BD8070          @ 02059C1C
    .word    0xE5D60D0C          @ 02059C20
    .word    0xE1A00C00          @ 02059C24
    .word    0xE1A00FA0          @ 02059C28
    .word    0xE3500001          @ 02059C2C
    .word    0x1A000006          @ 02059C30
    .word    0xE2861E47          @ 02059C34
    .word    0xE3A000C0          @ 02059C38
    .word    0xE0201094          @ 02059C3C
    .word    0xEBFFF383          @ 02059C40
    .word    0xE3500000          @ 02059C44
    .word    0x01A00005          @ 02059C48
    .word    0x08BD8070          @ 02059C4C
    .arm
loc_02059C50:
    strb     r4, [r6, #0xd13]         @ 02059C50 134dc6e5
    bl       timer_0204E140           @ 02059C54 39d1ffeb
    cmp      r0, #1                   @ 02059C58 010050e3
    strbne   r5, [r6, #0xd0e]         @ 02059C5C 0e5dc615
    movne    r5, #7                   @ 02059C60 0750a013
    mov      r0, r5                   @ 02059C64 0500a0e1
    pop      {r4, r5, r6, pc}         @ 02059C68 7080bde8

@ ======================================================================
@ sub_02059C6C  [arm]  addr=0x02059C6C size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02058A48, sub_02059E28, sub_02059A98, sub_020596D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059C6C:
    .arm
    push     {r4, lr}                 @ 02059C6C 10402de9
    mov      r4, r0                   @ 02059C70 0040a0e1
    add      r0, r4, #0xd00           @ 02059C74 0d0c84e2
    ldrh     r0, [r0, #0x16]          @ 02059C78 b601d0e1
    cmp      r0, #0                   @ 02059C7C 000050e3
    beq      loc_02059CC8             @ 02059C80 1000000a
    mov      r0, #2                   @ 02059C84 0200a0e3
    bl       sub_02058A48             @ 02059C88 6efbffeb
    cmp      r0, #1                   @ 02059C8C 010050e3
    bne      loc_02059CC8             @ 02059C90 0c00001a
    bl       sub_02059E28             @ 02059C94 630000eb
    strb     r0, [r4, #0xd11]         @ 02059C98 110dc4e5
    add      r0, r4, #0xd00           @ 02059C9C 0d0c84e2
    ldrsb    r0, [r0, #0x11]          @ 02059CA0 d101d0e1
    cmp      r0, #0                   @ 02059CA4 000050e3
    movge    r0, #5                   @ 02059CA8 0500a0a3
    popge    {r4, pc}                 @ 02059CAC 1080bda8
    mov      r2, #0                   @ 02059CB0 0020a0e3
    mov      r0, r4                   @ 02059CB4 0400a0e1
    mov      r1, #5                   @ 02059CB8 0510a0e3
    strb     r2, [r4, #0xd15]         @ 02059CBC 152dc4e5
    bl       sub_02059A98             @ 02059CC0 74ffffeb
    pop      {r4, pc}                 @ 02059CC4 1080bde8
loc_02059CC8:
    ldrb     r0, [r4, #0xd0b]         @ 02059CC8 0b0dd4e5
    lsl      r0, r0, #0x18            @ 02059CCC 000ca0e1
    lsr      r0, r0, #0x1c            @ 02059CD0 200ea0e1
    cmp      r0, #1                   @ 02059CD4 010050e3
    movhs    r0, #6                   @ 02059CD8 0600a023
    pophs    {r4, pc}                 @ 02059CDC 1080bd28
    mov      r0, r4                   @ 02059CE0 0400a0e1
    bl       sub_020596D4             @ 02059CE4 7afeffeb
    pop      {r4, pc}                 @ 02059CE8 1080bde8

@ ======================================================================
@ sub_02059CEC  [arm]  addr=0x02059CEC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00
@   - Called from 2 known site(s)
@ ======================================================================
sub_02059CEC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02059CEC f0472de9
    mov      sl, r0                   @ 02059CF0 00a0a0e1
    mov      r0, #0x10                @ 02059CF4 1000a0e3
    bl       sub_02057E00             @ 02059CF8 40f8ffeb
    cmp      sl, #0                   @ 02059CFC 00005ae3
    mov      r7, r0                   @ 02059D00 0070a0e1
    add      r4, r7, #0xd00           @ 02059D04 0d4c87e2
    moveq    r8, #0                   @ 02059D08 0080a003
    moveq    sb, #1                   @ 02059D0C 0190a003
    ldrh     r0, [r4, #0x1e]          @ 02059D10 be01d4e1
    movne    r8, #1                   @ 02059D14 0180a013
    movne    sb, #2                   @ 02059D18 0290a013
    cmp      r8, r0                   @ 02059D1C 000058e1
    bgt      loc_02059D5C             @ 02059D20 0d0000ca
    mov      r5, #0                   @ 02059D24 0050a0e3
    mov      r6, #1                   @ 02059D28 0160a0e3

@ ======================================================================
@ sub_02059D2C  [arm]  addr=0x02059D2C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E63C, sub_02059D2C, sub_02059D84
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059D2C:
    .arm
    bl       sub_0204E63C             @ 02059D2C 42d2ffeb
    tst      r0, sb                   @ 02059D30 090010e1
    movne    r0, r6                   @ 02059D34 0600a011
    moveq    r0, r5                   @ 02059D38 0500a001
    cmp      r0, #1                   @ 02059D3C 010050e3
    beq      loc_02059D5C             @ 02059D40 0500000a
    ldrh     r1, [r4, #0x1e]          @ 02059D44 be11d4e1
    lsl      r0, sb, #0x12            @ 02059D48 0909a0e1
    add      r8, r8, #2               @ 02059D4C 028088e2
    cmp      r8, r1                   @ 02059D50 010058e1
    lsr      sb, r0, #0x10            @ 02059D54 2098a0e1
    ble      sub_02059D2C             @ 02059D58 f3ffffda
loc_02059D5C:
    add      r0, r7, #0xd00           @ 02059D5C 0d0c87e2
    ldrh     r0, [r0, #0x1e]          @ 02059D60 be01d0e1
    cmp      r8, r0                   @ 02059D64 000058e1
    ble      sub_02059D84             @ 02059D68 050000da
    mov      r0, #1                   @ 02059D6C 0100a0e3
    cmp      sl, #0                   @ 02059D70 00005ae3
    moveq    r0, #0                   @ 02059D74 0000a003
    lsl      r0, r0, #0x18            @ 02059D78 000ca0e1
    asr      r0, r0, #0x18            @ 02059D7C 400ca0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02059D80 f087bde8

@ ======================================================================
@ sub_02059D84  [arm]  addr=0x02059D84 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059D84:
    .arm
    lsl      r0, r8, #0x18            @ 02059D84 080ca0e1
    asr      r0, r0, #0x18            @ 02059D88 400ca0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02059D8C f087bde8

@ ======================================================================
@ sub_02059D90  [arm]  addr=0x02059D90 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02059E10
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059D90:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02059D90 f8432de9
    mov      sb, r0                   @ 02059D94 0090a0e1
    mov      r0, #0x10                @ 02059D98 1000a0e3
    bl       sub_02057E00             @ 02059D9C 17f8ffeb
    add      r1, sb, #2               @ 02059DA0 021089e2
    mov      r7, r0                   @ 02059DA4 0070a0e1
    lsl      r0, r1, #0x18            @ 02059DA8 010ca0e1
    add      r4, r7, #0xd00           @ 02059DAC 0d4c87e2
    ldrh     r2, [r4, #0x1e]          @ 02059DB0 be21d4e1
    asr      sb, r0, #0x18            @ 02059DB4 409ca0e1
    mov      r1, #1                   @ 02059DB8 0110a0e3
    lsl      r1, r1, sb               @ 02059DBC 1119a0e1
    lsl      r1, r1, #0x10            @ 02059DC0 0118a0e1
    cmp      r2, r0, asr #24          @ 02059DC4 400c52e1
    lsr      r8, r1, #0x10            @ 02059DC8 2188a0e1
    blt      sub_02059E10             @ 02059DCC 0f0000ba
    .thumb
    str      r0, [r0, r0]             @ 02059DD0 0050
    b        loc_0205A516             @ 02059DD2 a0e3
    .word    0xE3A06001          @ 02059DD4
    .word    0xEBFFD217          @ 02059DD8
    .word    0xE1100008          @ 02059DDC
    .word    0x11A00006          @ 02059DE0
    .word    0x01A00005          @ 02059DE4
    .word    0xE3500001          @ 02059DE8
    .word    0x0A000007          @ 02059DEC
    .word    0xE1D421BE          @ 02059DF0
    .word    0xE2890002          @ 02059DF4
    .word    0xE1A01C00          @ 02059DF8
    .word    0xE1A00908          @ 02059DFC
    .word    0xE1520C41          @ 02059E00
    .word    0xE1A08820          @ 02059E04
    .word    0xE1A09C41          @ 02059E08
    .word    0xAAFFFFF1          @ 02059E0C

@ ======================================================================
@ sub_02059E10  [arm]  addr=0x02059E10 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059E10:
    .arm
    add      r0, r7, #0xd00           @ 02059E10 0d0c87e2
    ldrh     r0, [r0, #0x1e]          @ 02059E14 be01d0e1
    cmp      sb, r0                   @ 02059E18 000059e1
    mvngt    sb, #0                   @ 02059E1C 0090e0c3
    mov      r0, sb                   @ 02059E20 0900a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02059E24 f883bde8

@ ======================================================================
@ sub_02059E28  [arm]  addr=0x02059E28 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_02059ED0
@   - Called from 2 known site(s)
@ ======================================================================
sub_02059E28:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02059E28 f84f2de9
    mov      r5, #0x10                @ 02059E2C 1050a0e3
    mov      r0, r5                   @ 02059E30 0500a0e1
    bl       sub_02057E00             @ 02059E34 f1f7ffeb
    mov      r6, r0                   @ 02059E38 0060a0e1
    add      r4, r6, #0xd00           @ 02059E3C 0d4c86e2
    ldrh     sb, [r4, #0x16]          @ 02059E40 b691d4e1
    cmp      sb, #0                   @ 02059E44 000059e3
    subeq    r0, r5, #0x11            @ 02059E48 11004502
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02059E4C f88fbd08
    ldrh     r0, [r4, #0x1e]          @ 02059E50 be01d4e1
    mov      r7, #0                   @ 02059E54 0070a0e3
    mov      r8, r7                   @ 02059E58 0780a0e1
    cmp      r0, #0                   @ 02059E5C 000050e3
    ble      sub_02059ED0             @ 02059E60 1a0000da
    mov      fp, r7                   @ 02059E64 07b0a0e1
    mov      r5, #1                   @ 02059E68 0150a0e3

@ ======================================================================
@ sub_02059E6C  [arm]  addr=0x02059E6C size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02059E6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059E6C:
    .arm
    tst      sb, r5, lsl r7           @ 02059E6C 150719e1
    lsl      sl, r5, r7               @ 02059E70 15a7a0e1
    beq      loc_02059EBC             @ 02059E74 1000000a
    .thumb
loc_02059E78:
    lsrs     r5, r2, #0x14            @ 02059E78 150d
    b        loc_02059A2A             @ 02059E7A d6e5
    .word    0xE1580000          @ 02059E7C
    .word    0x1A00000B          @ 02059E80
    .word    0xEBFFD1EC          @ 02059E84
    .word    0xE1A0180A          @ 02059E88
    .word    0xE1100821          @ 02059E8C
    .word    0x11A00005          @ 02059E90
    .word    0x01A0000B          @ 02059E94
    .word    0xE3500001          @ 02059E98
    .word    0x01A00C07          @ 02059E9C
    .word    0x01A00C40          @ 02059EA0
    .word    0x08BD8FF8          @ 02059EA4
    .word    0xE5D60D15          @ 02059EA8
    .word    0xE2800001          @ 02059EAC
    .word    0xE5C60D15          @ 02059EB0
    .word    0xE2880001          @ 02059EB4
    .word    0xE20080FF          @ 02059EB8
    .arm
loc_02059EBC:
    ldrh     r0, [r4, #0x1e]          @ 02059EBC be01d4e1
    add      r1, r7, #1               @ 02059EC0 011087e2
    and      r7, r1, #0xff            @ 02059EC4 ff7001e2
    cmp      r7, r0                   @ 02059EC8 000057e1
    blt      sub_02059E6C             @ 02059ECC e6ffffba

@ ======================================================================
@ sub_02059ED0  [arm]  addr=0x02059ED0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059ED0:
    .arm
    mvn      r0, #0                   @ 02059ED0 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02059ED4 f88fbde8

@ ======================================================================
@ wifi_net_02059ED8  [arm]  addr=0x02059ED8 size=0x3C  category=wifi_net
@   - References strings: "NDWCSHAP"
@   - Calls: sub_02059FC4, strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02059ED8:
    .arm
    push     {r4, lr}                 @ 02059ED8 10402de9
    sub      sp, sp, #0x18            @ 02059EDC 18d04de2
    add      r4, sp, #0               @ 02059EE0 00408de2
    mov      r1, r4                   @ 02059EE4 0410a0e1
    bl       sub_02059FC4             @ 02059EE8 350000eb
    ldr      r1, [pc, #0x1c]          @ 02059EEC 1c109fe5 | string "NDWCSHAP"
    mov      r0, r4                   @ 02059EF0 0400a0e1
    mov      r2, #8                   @ 02059EF4 0820a0e3
    bl       strlen_0201C66C          @ 02059EF8 db09ffeb
    cmp      r0, #0                   @ 02059EFC 000050e3
    moveq    r0, #1                   @ 02059F00 0100a003
    movne    r0, #0                   @ 02059F04 0000a013
    add      sp, sp, #0x18            @ 02059F08 18d08de2
    pop      {r4, pc}                 @ 02059F0C 1080bde8
    .word    0x0215011C          @ 02059F10 | ptr to string "NDWCSHAP"

@ ======================================================================
@ wifi_net_02059F14  [arm]  addr=0x02059F14 size=0x2C  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02059FC4, sub_0205A0C0
@   - Called from 0 known site(s)
@ ======================================================================
wifi_net_02059F14:
    .arm
    push     {r3, r4, r5, lr}         @ 02059F14 38402de9
    sub      sp, sp, #0x18            @ 02059F18 18d04de2
    add      r4, sp, #0               @ 02059F1C 00408de2
    mov      r5, r1                   @ 02059F20 0150a0e1
    mov      r1, r4                   @ 02059F24 0410a0e1
    bl       sub_02059FC4             @ 02059F28 250000eb
    mov      r0, r4                   @ 02059F2C 0400a0e1
    mov      r1, r5                   @ 02059F30 0510a0e1
    bl       sub_0205A0C0             @ 02059F34 610000eb
    add      sp, sp, #0x18            @ 02059F38 18d08de2
    pop      {r3, r4, r5, pc}         @ 02059F3C 3880bde8

@ ======================================================================
@ wifi_net_02059F40  [arm]  addr=0x02059F40 size=0x50  category=wifi_net
@   - References strings: "NDWCSHAP"
@   - Calls: sub_02059FC4, strlen_0201C66C, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_02059F40:
    .arm
    push     {r3, r4, r5, lr}         @ 02059F40 38402de9
    sub      sp, sp, #0x18            @ 02059F44 18d04de2
    add      r4, sp, #0               @ 02059F48 00408de2
    mov      r5, r1                   @ 02059F4C 0150a0e1
    mov      r1, r4                   @ 02059F50 0410a0e1
    bl       sub_02059FC4             @ 02059F54 1a0000eb
    ldr      r1, [pc, #0x2c]          @ 02059F58 2c109fe5 | string "NDWCSHAP"
    mov      r0, r4                   @ 02059F5C 0400a0e1
    mov      r2, #8                   @ 02059F60 0820a0e3
    bl       strlen_0201C66C          @ 02059F64 c009ffeb
    cmp      r0, #0                   @ 02059F68 000050e3
    addne    sp, sp, #0x18            @ 02059F6C 18d08d12
    popne    {r3, r4, r5, pc}         @ 02059F70 3880bd18
    add      r0, sp, #8               @ 02059F74 08008de2
    mov      r1, r5                   @ 02059F78 0510a0e1
    mov      r2, #0xa                 @ 02059F7C 0a20a0e3
    bl       sub_02008100             @ 02059F80 5eb8feeb
    add      sp, sp, #0x18            @ 02059F84 18d08de2
    pop      {r3, r4, r5, pc}         @ 02059F88 3880bde8
    .word    0x0215011C          @ 02059F8C | ptr to string "NDWCSHAP"

@ ======================================================================
@ sub_02059F90  [arm]  addr=0x02059F90 size=0x34  category=unknown
@   - References strings: "NWCUSBAP"
@   - Calls: strlen_0201C66C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02059F90:
    .arm
    push     {r3, lr}                 @ 02059F90 08402de9
    ldr      r1, [pc, #0x14]          @ 02059F94 14109fe5 | string "NWCUSBAP"
    mov      r2, #8                   @ 02059F98 0820a0e3
    bl       strlen_0201C66C          @ 02059F9C b209ffeb
    cmp      r0, #0                   @ 02059FA0 000050e3
    moveq    r0, #1                   @ 02059FA4 0100a003
    movne    r0, #0                   @ 02059FA8 0000a013
    pop      {r3, pc}                 @ 02059FAC 0880bde8
    .word    0x02150128          @ 02059FB0 | ptr to string "NWCUSBAP"
    .word    0xE59FC004          @ 02059FB4
    .word    0xE280000C          @ 02059FB8
    .word    0xE12FFF1C          @ 02059FBC
    .word    0x0205A110          @ 02059FC0 | func pointer -> sub_0205A110

@ ======================================================================
@ sub_02059FC4  [arm]  addr=0x02059FC4 size=0x48  category=unknown
@   - Contains a loop
@   - Calls: sub_0205A32C
@   - Called from 3 known site(s)
@ ======================================================================
sub_02059FC4:
    .arm
    push     {r4, r5, r6, lr}         @ 02059FC4 70402de9
    sub      sp, sp, #0x18            @ 02059FC8 18d04de2
    ldr      lr, [pc, #0xe4]          @ 02059FCC e4e09fe5 | ptr 0x0211C354
    add      ip, sp, #0               @ 02059FD0 00c08de2
    mov      r4, r1                   @ 02059FD4 0140a0e1
    mov      r3, #0xc                 @ 02059FD8 0c30a0e3
loc_02059FDC:
    ldrb     r1, [lr, #1]             @ 02059FDC 0110dee5
    ldrb     r2, [lr], #2             @ 02059FE0 0220dee4
    subs     r3, r3, #1               @ 02059FE4 013053e2
    strb     r1, [ip, #1]             @ 02059FE8 0110cce5
    strb     r2, [ip], #2             @ 02059FEC 0220cce4
    bne      loc_02059FDC             @ 02059FF0 f9ffff1a
    mov      r1, r4                   @ 02059FF4 0410a0e1
    mov      r2, #0x20                @ 02059FF8 2020a0e3
    mov      r3, #0x18                @ 02059FFC 1830a0e3
    bl       sub_0205A32C             @ 0205A000 c90000eb
    ldr      r0, [pc, #0xb0]          @ 0205A004 b0009fe5 | ptr 0x021500B4
    mov      r3, #0                   @ 0205A008 0030a0e3

@ ======================================================================
@ sub_0205A00C  [arm]  addr=0x0205A00C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A00C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A00C:
    .arm
    ldr      r1, [r0, #8]             @ 0205A00C 081090e5
    ldrb     r2, [r4, r3]             @ 0205A010 0320d4e7
    ldrsb    r1, [r1, r3]             @ 0205A014 d31091e1
    eor      r1, r2, r1               @ 0205A018 011022e0
    strb     r1, [r4, r3]             @ 0205A01C 0310c4e7
    add      r3, r3, #1               @ 0205A020 013083e2
    cmp      r3, #0x18                @ 0205A024 180053e3
    blt      sub_0205A00C             @ 0205A028 f7ffffba
    mov      r6, #0                   @ 0205A02C 0060a0e3
    add      ip, sp, #0               @ 0205A030 00c08de2
    mov      r1, #0xff                @ 0205A034 ff10a0e3

@ ======================================================================
@ sub_0205A038  [arm]  addr=0x0205A038 size=0x58  category=unknown
@   - Contains a loop
@   - Calls: sub_0205A038
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A038:
    .arm
    and      r2, r6, #0xff            @ 0205A038 ff2006e2
    ldrb     r0, [ip, r2]             @ 0205A03C 0200dce7
    mov      lr, r2                   @ 0205A040 02e0a0e1
    ldrb     r5, [r4, r6]             @ 0205A044 0650d4e7
    cmp      r0, #0xff                @ 0205A048 ff0050e3
    beq      loc_0205A07C             @ 0205A04C 0a00000a
loc_0205A050:
    add      r0, ip, lr               @ 0205A050 0e008ce0
    ldrb     lr, [ip, lr]             @ 0205A054 0ee0dce7
    ldrb     r2, [ip, r2]             @ 0205A058 0220dce7
    ldrb     r3, [r4, lr]             @ 0205A05C 0e30d4e7
    strb     r1, [r0]                 @ 0205A060 0010c0e5
    ldrb     r0, [ip, lr]             @ 0205A064 0e00dce7
    strb     r5, [r4, r2]             @ 0205A068 0250c4e7
    mov      r2, lr                   @ 0205A06C 0e20a0e1
    mov      r5, r3                   @ 0205A070 0350a0e1
    cmp      r0, #0xff                @ 0205A074 ff0050e3
    bne      loc_0205A050             @ 0205A078 f4ffff1a
loc_0205A07C:
    add      r6, r6, #1               @ 0205A07C 016086e2
    cmp      r6, #0x18                @ 0205A080 180056e3
    blt      sub_0205A038             @ 0205A084 ebffffba
    ldr      r0, [pc, #0x2c]          @ 0205A088 2c009fe5 | ptr 0x021500B4
    mov      r3, #0                   @ 0205A08C 0030a0e3

@ ======================================================================
@ sub_0205A090  [arm]  addr=0x0205A090 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A090
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A090:
    .arm
    ldr      r1, [r0]                 @ 0205A090 001090e5
    ldrb     r2, [r4, r3]             @ 0205A094 0320d4e7
    ldrsb    r1, [r1, r3]             @ 0205A098 d31091e1
    eor      r1, r2, r1               @ 0205A09C 011022e0
    strb     r1, [r4, r3]             @ 0205A0A0 0310c4e7
    add      r3, r3, #1               @ 0205A0A4 013083e2
    cmp      r3, #0x18                @ 0205A0A8 180053e3
    blt      sub_0205A090             @ 0205A0AC f7ffffba
    add      sp, sp, #0x18            @ 0205A0B0 18d08de2
    pop      {r4, r5, r6, pc}         @ 0205A0B4 7080bde8
    .word    0x0211C354          @ 0205A0B8
    .word    0x021500B4          @ 0205A0BC

@ ======================================================================
@ sub_0205A0C0  [arm]  addr=0x0205A0C0 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02019C18, sub_02019C5C, sub_02019D24, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A0C0:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0205A0C0 78402de9
    sub      sp, sp, #0x6c            @ 0205A0C4 6cd04de2
    add      r4, sp, #0x14            @ 0205A0C8 14408de2
    mov      r6, r0                   @ 0205A0CC 0060a0e1
    mov      r0, r4                   @ 0205A0D0 0400a0e1
    mov      r5, r1                   @ 0205A0D4 0150a0e1
    bl       sub_02019C18             @ 0205A0D8 cefefeeb
    mov      r0, r4                   @ 0205A0DC 0400a0e1
    mov      r1, r6                   @ 0205A0E0 0610a0e1
    mov      r2, #0x18                @ 0205A0E4 1820a0e3
    bl       sub_02019C5C             @ 0205A0E8 dbfefeeb
    add      r1, sp, #0               @ 0205A0EC 00108de2
    mov      r0, r4                   @ 0205A0F0 0400a0e1
    bl       sub_02019D24             @ 0205A0F4 0afffeeb
    add      r0, sp, #3               @ 0205A0F8 03008de2
    mov      r1, r5                   @ 0205A0FC 0510a0e1
    mov      r2, #0xd                 @ 0205A100 0d20a0e3
    bl       sub_02008100             @ 0205A104 fdb7feeb
    add      sp, sp, #0x6c            @ 0205A108 6cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0205A10C 7880bde8

@ ======================================================================
@ sub_0205A110  [arm]  addr=0x0205A110 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205A110:
    .arm
    push     {r3, r4, r5, lr}         @ 0205A110 38402de9
    sub      sp, sp, #0x10            @ 0205A114 10d04de2
    ldr      lr, [pc, #0x18c]         @ 0205A118 8ce19fe5
    mov      r4, r1                   @ 0205A11C 0140a0e1
    mov      r1, #0                   @ 0205A120 0010a0e3
    mov      ip, #7                   @ 0205A124 07c0a0e3

@ ======================================================================
@ sub_0205A128  [arm]  addr=0x0205A128 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205A128
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A128:
    .arm
    smull    r2, r3, lr, r1           @ 0205A128 9e21c3e0
    add      r3, r1, r3               @ 0205A12C 033081e0
    lsr      r2, r1, #0x1f            @ 0205A130 a12fa0e1
    add      r3, r2, r3, asr #2       @ 0205A134 433182e0
    smull    r2, r3, ip, r3           @ 0205A138 9c23c3e0
    sub      r3, r1, r2               @ 0205A13C 023041e0
    add      r2, r0, r3               @ 0205A140 032080e0
    ldrb     r3, [r0, r1]             @ 0205A144 0130d0e7
    ldrb     r2, [r2, #0xd]           @ 0205A148 0d20d2e5
    eor      r2, r3, r2               @ 0205A14C 022023e0
    strb     r2, [r4, r1]             @ 0205A150 0120c4e7
    add      r1, r1, #1               @ 0205A154 011081e2
    cmp      r1, #0xd                 @ 0205A158 0d0051e3
    blt      sub_0205A128             @ 0205A15C f1ffffba
    mov      r5, #0                   @ 0205A160 0050a0e3

@ ======================================================================
@ sub_0205A164  [arm]  addr=0x0205A164 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A164
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A164:
    .arm
    add      r3, r4, r5               @ 0205A164 053084e0
    add      r1, r0, r5               @ 0205A168 051080e0
    ldrb     r2, [r3, #3]             @ 0205A16C 0320d3e5
    ldrb     r1, [r1, #0xd]           @ 0205A170 0d10d1e5
    add      r5, r5, #1               @ 0205A174 015085e2
    cmp      r5, #7                   @ 0205A178 070055e3
    eor      r1, r2, r1               @ 0205A17C 011022e0
    strb     r1, [r3, #3]             @ 0205A180 0310c3e5
    blt      sub_0205A164             @ 0205A184 f6ffffba
    ldr      r0, [pc, #0x120]         @ 0205A188 20019fe5 | ptr 0x021500B4
    mov      r3, #0                   @ 0205A18C 0030a0e3

@ ======================================================================
@ sub_0205A190  [arm]  addr=0x0205A190 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A190, sub_02008100
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A190:
    .arm
    ldr      r1, [r0, #4]             @ 0205A190 041090e5
    ldrb     r2, [r4, r3]             @ 0205A194 0320d4e7
    ldrsb    r1, [r1, r3]             @ 0205A198 d31091e1
    eor      r1, r2, r1               @ 0205A19C 011022e0
    strb     r1, [r4, r3]             @ 0205A1A0 0310c4e7
    add      r3, r3, #1               @ 0205A1A4 013083e2
    cmp      r3, #0xd                 @ 0205A1A8 0d0053e3
    blt      sub_0205A190             @ 0205A1AC f7ffffba
    add      r5, sp, #0               @ 0205A1B0 00508de2
    mov      r0, r4                   @ 0205A1B4 0400a0e1
    mov      r1, r5                   @ 0205A1B8 0510a0e1
    mov      r2, #0xd                 @ 0205A1BC 0d20a0e3
    bl       sub_02008100             @ 0205A1C0 ceb7feeb
    ldr      r1, [pc, #0xe8]          @ 0205A1C4 e8109fe5 | ptr 0x0211C334
    mov      r3, #0                   @ 0205A1C8 0030a0e3

@ ======================================================================
@ sub_0205A1CC  [arm]  addr=0x0205A1CC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A1CC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A1CC:
    .arm
    ldrb     r2, [r5, r3]             @ 0205A1CC 0320d5e7
    ldrb     r0, [r1, r3]             @ 0205A1D0 0300d1e7
    add      r3, r3, #1               @ 0205A1D4 013083e2
    cmp      r3, #0xd                 @ 0205A1D8 0d0053e3
    strb     r2, [r4, r0]             @ 0205A1DC 0020c4e7
    blt      sub_0205A1CC             @ 0205A1E0 f9ffffba
    ldr      r0, [pc, #0xc4]          @ 0205A1E4 c4009fe5 | ptr 0x021500B4
    mov      r3, #0                   @ 0205A1E8 0030a0e3

@ ======================================================================
@ sub_0205A1EC  [arm]  addr=0x0205A1EC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A1EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A1EC:
    .arm
    ldr      r1, [r0, #0xc]           @ 0205A1EC 0c1090e5
    ldrb     r2, [r4, r3]             @ 0205A1F0 0320d4e7
    ldrsb    r1, [r1, r3]             @ 0205A1F4 d31091e1
    eor      r1, r2, r1               @ 0205A1F8 011022e0
    strb     r1, [r4, r3]             @ 0205A1FC 0310c4e7
    add      r3, r3, #1               @ 0205A200 013083e2
    cmp      r3, #0xd                 @ 0205A204 0d0053e3
    blt      sub_0205A1EC             @ 0205A208 f7ffffba
    ldr      r2, [pc, #0xa4]          @ 0205A20C a4209fe5 | ptr 0x0211C341
    mov      r5, #0                   @ 0205A210 0050a0e3

@ ======================================================================
@ sub_0205A214  [arm]  addr=0x0205A214 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A214
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A214:
    .arm
    ldrb     r3, [r4, r5]             @ 0205A214 0530d4e7
    asr      r0, r3, #4               @ 0205A218 4302a0e1
    and      r1, r0, #0xf             @ 0205A21C 0f1000e2
    and      r0, r3, #0xf             @ 0205A220 0f0003e2
    ldrb     r1, [r2, r1]             @ 0205A224 0110d2e7
    ldrb     r0, [r2, r0]             @ 0205A228 0000d2e7
    orr      r0, r0, r1, lsl #4       @ 0205A22C 010280e1
    strb     r0, [r4, r5]             @ 0205A230 0500c4e7
    add      r5, r5, #1               @ 0205A234 015085e2
    cmp      r5, #0xd                 @ 0205A238 0d0055e3
    blt      sub_0205A214             @ 0205A23C f4ffffba
    mov      r1, #0                   @ 0205A240 0010a0e3

@ ======================================================================
@ sub_0205A244  [arm]  addr=0x0205A244 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A244
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A244:
    .arm
    add      r0, r4, r1               @ 0205A244 010084e0
    ldrb     r3, [r4, r1]             @ 0205A248 0130d4e7
    ldrb     r2, [r0, #6]             @ 0205A24C 0620d0e5
    eor      r2, r3, r2               @ 0205A250 022023e0
    strb     r2, [r4, r1]             @ 0205A254 0120c4e7
    ldrb     r3, [r0, #3]             @ 0205A258 0330d0e5
    ldrb     r2, [r0, #9]             @ 0205A25C 0920d0e5
    eor      r2, r3, r2               @ 0205A260 022023e0
    strb     r2, [r0, #3]             @ 0205A264 0320c0e5
    ldrb     r3, [r0, #6]             @ 0205A268 0630d0e5
    and      r2, r2, #0xff            @ 0205A26C ff2002e2
    eor      r2, r3, r2               @ 0205A270 022023e0
    strb     r2, [r0, #6]             @ 0205A274 0620c0e5
    ldrb     r3, [r0, #9]             @ 0205A278 0930d0e5
    ldrb     r2, [r4, r1]             @ 0205A27C 0120d4e7
    eor      r2, r3, r2               @ 0205A280 022023e0
    strb     r2, [r0, #9]             @ 0205A284 0920c0e5
    ldrb     r0, [r4, r1]             @ 0205A288 0100d4e7
    ldrb     r2, [r4, #0xc]           @ 0205A28C 0c20d4e5
    add      r1, r1, #1               @ 0205A290 011081e2
    cmp      r1, #3                   @ 0205A294 030051e3
    eor      r0, r2, r0               @ 0205A298 000022e0
    strb     r0, [r4, #0xc]           @ 0205A29C 0c00c4e5
    blt      sub_0205A244             @ 0205A2A0 e7ffffba
    add      sp, sp, #0x10            @ 0205A2A4 10d08de2
    pop      {r3, r4, r5, pc}         @ 0205A2A8 3880bde8
    .word    0x92492493          @ 0205A2AC
    .word    0x021500B4          @ 0205A2B0
    .word    0x0211C334          @ 0205A2B4
    .word    0x0211C341          @ 0205A2B8

@ ======================================================================
@ sub_0205A2BC  [arm]  addr=0x0205A2BC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A2D0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205A2BC:
    .arm
    cmp      r0, #0x41                @ 0205A2BC 410050e3
    blo      sub_0205A2D0             @ 0205A2C0 0200003a
    cmp      r0, #0x5a                @ 0205A2C4 5a0050e3
    subls    r0, r0, #0x41            @ 0205A2C8 41004092
    bxls     lr                       @ 0205A2CC 1eff2f91

@ ======================================================================
@ sub_0205A2D0  [arm]  addr=0x0205A2D0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A2E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A2D0:
    .arm
    cmp      r0, #0x61                @ 0205A2D0 610050e3
    blo      sub_0205A2E8             @ 0205A2D4 0300003a
    cmp      r0, #0x7a                @ 0205A2D8 7a0050e3
    subls    r0, r0, #0x61            @ 0205A2DC 61004092
    addls    r0, r0, #0x1a            @ 0205A2E0 1a008092
    bxls     lr                       @ 0205A2E4 1eff2f91

@ ======================================================================
@ sub_0205A2E8  [arm]  addr=0x0205A2E8 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A300
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A2E8:
    .arm
    cmp      r0, #0x30                @ 0205A2E8 300050e3
    blo      sub_0205A300             @ 0205A2EC 0300003a
    cmp      r0, #0x39                @ 0205A2F0 390050e3
    subls    r0, r0, #0x30            @ 0205A2F4 30004092
    addls    r0, r0, #0x34            @ 0205A2F8 34008092
    bxls     lr                       @ 0205A2FC 1eff2f91

@ ======================================================================
@ sub_0205A300  [arm]  addr=0x0205A300 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A300:
    .arm
    cmp      r0, #0x2b                @ 0205A300 2b0050e3
    moveq    r0, #0x3e                @ 0205A304 3e00a003
    bxeq     lr                       @ 0205A308 1eff2f01
    cmp      r0, #0x2f                @ 0205A30C 2f0050e3
    moveq    r0, #0x3f                @ 0205A310 3f00a003
    bxeq     lr                       @ 0205A314 1eff2f01
    cmp      r0, #0x3d                @ 0205A318 3d0050e3
    movne    r0, #1                   @ 0205A31C 0100a013
    moveq    r0, #0                   @ 0205A320 0000a003
    rsb      r0, r0, #0               @ 0205A324 000060e2
    bx       lr                       @ 0205A328 1eff2fe1

@ ======================================================================
@ sub_0205A32C  [arm]  addr=0x0205A32C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A3EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A32C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0205A32C f04f2de9
    sub      sp, sp, #0x14            @ 0205A330 14d04de2
    add      r4, r2, r2, lsl #1       @ 0205A334 824082e0
    str      r0, [sp]                 @ 0205A338 00008de5
    cmp      r3, r4, lsr #2           @ 0205A33C 240153e1
    lsr      r0, r4, #2               @ 0205A340 2401a0e1
    andhs    r7, r2, #3               @ 0205A344 03700222
    str      r1, [sp, #4]             @ 0205A348 04108de5
    str      r0, [sp, #8]             @ 0205A34C 08008de5
    subhs    fp, r2, r7               @ 0205A350 07b04220
    bhs      loc_0205A364             @ 0205A354 0200002a
    add      sp, sp, #0x14            @ 0205A358 14d08de2
    mvn      r0, #0                   @ 0205A35C 0000e0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205A360 f08fbde8
loc_0205A364:
    cmp      fp, #0                   @ 0205A364 00005be3
    mov      r8, #0                   @ 0205A368 0080a0e3
    ble      sub_0205A3EC             @ 0205A36C 1e0000da
    add      r5, sp, #0x10            @ 0205A370 10508de2
    mov      r4, #6                   @ 0205A374 0640a0e3

@ ======================================================================
@ sub_0205A378  [arm]  addr=0x0205A378 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A378:
    .arm
    ldr      r0, [sp]                 @ 0205A378 00009de5
    mov      r6, #0                   @ 0205A37C 0060a0e3
    mov      sb, r6                   @ 0205A380 0690a0e1
    add      sl, r0, r8               @ 0205A384 08a080e0

@ ======================================================================
@ sub_0205A388  [arm]  addr=0x0205A388 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205A2BC, sub_0205A388
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A388:
    .arm
    ldrb     r0, [sl, sb]             @ 0205A388 0900dae7
    bl       sub_0205A2BC             @ 0205A38C caffffeb
    rsb      r1, sb, #3               @ 0205A390 031069e2
    mul      r2, r1, r4               @ 0205A394 910402e0
    orr      r6, r6, r0, lsl r2       @ 0205A398 106286e1
    add      sb, sb, #1               @ 0205A39C 019089e2
    cmp      sb, #4                   @ 0205A3A0 040059e3
    blt      sub_0205A388             @ 0205A3A4 f7ffffba
    asr      r0, r8, #1               @ 0205A3A8 c800a0e1
    add      r0, r8, r0, lsr #30      @ 0205A3AC 200f88e0
    asr      r0, r0, #2               @ 0205A3B0 4001a0e1
    add      r1, r0, r0, lsl #1       @ 0205A3B4 801080e0
    ldr      r0, [sp, #4]             @ 0205A3B8 04009de5
    mov      r2, #0                   @ 0205A3BC 0020a0e3
    str      r6, [sp, #0x10]          @ 0205A3C0 10608de5
    add      r1, r0, r1               @ 0205A3C4 011080e0

@ ======================================================================
@ sub_0205A3C8  [arm]  addr=0x0205A3C8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A3C8, sub_0205A378
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A3C8:
    .arm
    rsb      r0, r2, #2               @ 0205A3C8 020062e2
    ldrb     r0, [r5, r0]             @ 0205A3CC 0000d5e7
    strb     r0, [r1, r2]             @ 0205A3D0 0200c1e7
    add      r2, r2, #1               @ 0205A3D4 012082e2
    cmp      r2, #3                   @ 0205A3D8 030052e3
    blt      sub_0205A3C8             @ 0205A3DC f9ffffba
    add      r8, r8, #4               @ 0205A3E0 048088e2
    cmp      r8, fp                   @ 0205A3E4 0b0058e1
    blt      sub_0205A378             @ 0205A3E8 e2ffffba

@ ======================================================================
@ sub_0205A3EC  [arm]  addr=0x0205A3EC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A43C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A3EC:
    .arm
    cmp      r7, #0                   @ 0205A3EC 000057e3
    beq      sub_0205A478             @ 0205A3F0 2000000a
    mov      r5, #0                   @ 0205A3F4 0050a0e3
    mov      r6, r5                   @ 0205A3F8 0560a0e1
    str      r5, [sp, #0xc]           @ 0205A3FC 0c508de5
    ble      sub_0205A43C             @ 0205A400 0d0000da
    ldr      r0, [sp]                 @ 0205A404 00009de5
    mov      sb, r5                   @ 0205A408 0590a0e1
    add      r4, r0, fp               @ 0205A40C 0b4080e0
    mov      r8, #6                   @ 0205A410 0680a0e3

@ ======================================================================
@ sub_0205A414  [arm]  addr=0x0205A414 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205A2BC, sub_0205A414
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A414:
    .arm
    ldrb     r0, [r4, r6]             @ 0205A414 0600d4e7
    bl       sub_0205A2BC             @ 0205A418 a7ffffeb
    rsb      r1, r6, #3               @ 0205A41C 031066e2
    mul      r2, r1, r8               @ 0205A420 910802e0
    orr      r5, r5, r0, lsl r2       @ 0205A424 105285e1
    add      r6, r6, #1               @ 0205A428 016086e2
    cmp      r6, r7                   @ 0205A42C 070056e1
    orr      sb, sb, r5               @ 0205A430 059089e1
    blt      sub_0205A414             @ 0205A434 f6ffffba
    str      sb, [sp, #0xc]           @ 0205A438 0c908de5

@ ======================================================================
@ sub_0205A43C  [arm]  addr=0x0205A43C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A478
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A43C:
    .arm
    cmp      r7, #0                   @ 0205A43C 000057e3
    mov      r3, #0                   @ 0205A440 0030a0e3
    ble      sub_0205A478             @ 0205A444 0b0000da
    add      r1, fp, fp, lsl #1       @ 0205A448 8b108be0
    asr      r0, r1, #1               @ 0205A44C c100a0e1
    add      r1, r1, r0, lsr #30      @ 0205A450 201f81e0
    ldr      r0, [sp, #4]             @ 0205A454 04009de5
    add      r2, r0, r1, asr #2       @ 0205A458 412180e0
    add      r1, sp, #0xc             @ 0205A45C 0c108de2

@ ======================================================================
@ sub_0205A460  [arm]  addr=0x0205A460 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A460
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A460:
    .arm
    rsb      r0, r3, #2               @ 0205A460 020063e2
    ldrb     r0, [r1, r0]             @ 0205A464 0000d1e7
    strb     r0, [r2, r3]             @ 0205A468 0300c2e7
    add      r3, r3, #1               @ 0205A46C 013083e2
    cmp      r3, r7                   @ 0205A470 070053e1
    blt      sub_0205A460             @ 0205A474 f9ffffba

@ ======================================================================
@ sub_0205A478  [arm]  addr=0x0205A478 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A478:
    .arm
    ldr      r0, [sp, #8]             @ 0205A478 08009de5
    add      sp, sp, #0x14            @ 0205A47C 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205A480 f08fbde8

@ ======================================================================
@ sub_0205A484  [arm]  addr=0x0205A484 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0204E570, sub_02057E00, sub_02058A48, sub_0204DF4C, sub_0205A4FC, sub_02057EC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A484:
    .arm
    push     {r4, lr}                 @ 0205A484 10402de9
    sub      sp, sp, #0x10            @ 0205A488 10d04de2
    bl       sub_0204E570             @ 0205A48C 37d0ffeb
    mov      r4, r0                   @ 0205A490 0040a0e1
    mov      r0, #0x10                @ 0205A494 1000a0e3
    bl       sub_02057E00             @ 0205A498 58f6ffeb
    cmp      r4, #1                   @ 0205A49C 010054e3
    bne      loc_0205A4F0             @ 0205A4A0 1200001a
    ldrb     r1, [r0, #0xd0a]         @ 0205A4A4 0a1dd0e5
    mov      r0, #0                   @ 0205A4A8 0000a0e3
    str      r1, [sp]                 @ 0205A4AC 00108de5
    str      r0, [sp, #4]             @ 0205A4B0 04008de5
    str      r0, [sp, #8]             @ 0205A4B4 08008de5
    str      r0, [sp, #0xc]           @ 0205A4B8 0c008de5
    bl       sub_02058A48             @ 0205A4BC 61f9ffeb
    ldr      r1, [pc, #0x40]          @ 0205A4C0 40109fe5 | func pointer
    add      r0, sp, #0               @ 0205A4C4 00008de2
    bl       sub_0204DF4C             @ 0205A4C8 9fceffeb
    cmp      r0, #1                   @ 0205A4CC 010050e3
    beq      loc_0205A4DC             @ 0205A4D0 0100000a
    cmp      r0, #4                   @ 0205A4D4 040050e3
    blt      sub_0205A4FC             @ 0205A4D8 070000ba
loc_0205A4DC:
    mov      r0, #1                   @ 0205A4DC 0100a0e3
    bl       sub_02057EC8             @ 0205A4E0 78f6ffeb
    add      sp, sp, #0x10            @ 0205A4E4 10d08de2
    mov      r0, #0x11                @ 0205A4E8 1100a0e3
    pop      {r4, pc}                 @ 0205A4EC 1080bde8
loc_0205A4F0:
    add      sp, sp, #0x10            @ 0205A4F0 10d08de2
    mov      r0, #1                   @ 0205A4F4 0100a0e3
    pop      {r4, pc}                 @ 0205A4F8 1080bde8

@ ======================================================================
@ sub_0205A4FC  [arm]  addr=0x0205A4FC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A4FC:
    .arm
    mov      r0, #2                   @ 0205A4FC 0200a0e3
    add      sp, sp, #0x10            @ 0205A500 10d08de2
    pop      {r4, pc}                 @ 0205A504 1080bde8
    .word    0x02056FBC          @ 0205A508 | func pointer -> sub_02056FBC

@ ======================================================================
@ sub_0205A50C  [arm]  addr=0x0205A50C size=0xD4  category=unknown
@   - Contains a loop
@   - Calls: sub_02057EA8, sub_02057E00, sub_0204E570, wifi_net_0205A790, sub_0205A7B0, sub_0205E0B4, sub_0205DFE4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A50C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205A50C 38402de9
    bl       sub_02057EA8             @ 0205A510 64f6ffeb
    mov      r4, r0                   @ 0205A514 0040a0e1
    mov      r0, #0x10                @ 0205A518 1000a0e3
    bl       sub_02057E00             @ 0205A51C 37f6ffeb
    mov      r5, r0                   @ 0205A520 0050a0e1
    bl       sub_0204E570             @ 0205A524 11d0ffeb
    cmp      r0, #9                   @ 0205A528 090050e3
    bne      loc_0205A59C             @ 0205A52C 1a00001a
    sub      r0, r4, #0xa             @ 0205A530 0a0044e2
    cmp      r0, #5                   @ 0205A534 050050e3
    addls    pc, pc, r0, lsl #2       @ 0205A538 00f18f90
    b        loc_0205A5D8             @ 0205A53C 250000ea
    .word    0xEA000004          @ 0205A540
    .word    0xEA000011          @ 0205A544
    .word    0xEA000005          @ 0205A548
    .word    0xEA000007          @ 0205A54C
    .word    0xEA000008          @ 0205A550
    .word    0xEA00000A          @ 0205A554
    .word    0xE1A00005          @ 0205A558
    .word    0xEB00001F          @ 0205A55C
    .word    0xEA00000B          @ 0205A560
    .word    0xE1A00005          @ 0205A564
    .word    0xEB000035          @ 0205A568
    .word    0xEAFFFFFB          @ 0205A56C
    .word    0xEB000057          @ 0205A570
    .word    0xEAFFFFF9          @ 0205A574
    .word    0xE1A00005          @ 0205A578
    .word    0xEB00005F          @ 0205A57C
    .word    0xEAFFFFF6          @ 0205A580
loc_0205A584:
    mov      r0, r5                   @ 0205A584 0500a0e1
    bl       wifi_net_0205A790        @ 0205A588 800000eb
    b        loc_0205A594             @ 0205A58C 000000ea
loc_0205A590:
    bl       sub_0205A7B0             @ 0205A590 860000eb
loc_0205A594:
    mov      r4, r0                   @ 0205A594 0040a0e1
    b        loc_0205A5D8             @ 0205A598 0e0000ea
loc_0205A59C:
    cmp      r4, #0xb                 @ 0205A59C 0b0054e3
    beq      loc_0205A5B8             @ 0205A5A0 0400000a
    cmp      r4, #0xe                 @ 0205A5A4 0e0054e3
    beq      loc_0205A5BC             @ 0205A5A8 0300000a
    cmp      r4, #0xf                 @ 0205A5AC 0f0054e3
    bne      loc_0205A5C4             @ 0205A5B0 0300001a
    b        loc_0205A584             @ 0205A5B4 f2ffffea
loc_0205A5B8:
    b        loc_0205A590             @ 0205A5B8 f4ffffea
loc_0205A5BC:
    bl       sub_0205E0B4             @ 0205A5BC bc0e00eb
    bl       sub_0205DFE4             @ 0205A5C0 870e00eb
loc_0205A5C4:
    ldrb     r0, [r5, #0xd13]         @ 0205A5C4 130dd5e5
    mov      r1, #2                   @ 0205A5C8 0210a0e3
    mov      r4, #0xb                 @ 0205A5CC 0b40a0e3
    add      r0, r5, r0, lsl #2       @ 0205A5D0 000185e0
    strb     r1, [r0, #0x444]         @ 0205A5D4 4414c0e5
loc_0205A5D8:
    mov      r0, r4                   @ 0205A5D8 0400a0e1
    pop      {r3, r4, r5, pc}         @ 0205A5DC 3880bde8

@ ======================================================================
@ sub_0205A5E0  [arm]  addr=0x0205A5E0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_0205A7DC, sub_02073AC0, sub_02057EC8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205A5E0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205A5E0 f8402de9
    mov      r7, r0                   @ 0205A5E4 0070a0e1
    mov      r0, #1                   @ 0205A5E8 0100a0e3
    bl       sub_02057E00             @ 0205A5EC 03f6ffeb
    mov      r5, #4                   @ 0205A5F0 0450a0e3
    mov      r6, r0                   @ 0205A5F4 0060a0e1
    mov      r0, r5                   @ 0205A5F8 0500a0e1
    bl       sub_02057E00             @ 0205A5FC fff5ffeb
    mov      r4, r0                   @ 0205A600 0040a0e1
    mov      r0, r6                   @ 0205A604 0600a0e1
    mov      r1, r7                   @ 0205A608 0710a0e1
    mov      r2, r4                   @ 0205A60C 0420a0e1
    bl       sub_0205A7DC             @ 0205A610 710000eb
    ldr      r1, [pc, #0x24]          @ 0205A614 24109fe5
    mov      r0, r4                   @ 0205A618 0400a0e1
    str      r5, [r1]                 @ 0205A61C 005081e5
    bl       sub_02073AC0             @ 0205A620 266500eb
    cmp      r0, #0                   @ 0205A624 000050e3
    moveq    r0, #0xc                 @ 0205A628 0c00a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0205A62C f880bd08
    mov      r0, #2                   @ 0205A630 0200a0e3
    bl       sub_02057EC8             @ 0205A634 23f6ffeb
    mov      r0, #0x11                @ 0205A638 1100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205A63C f880bde8
    .word    0x02169890          @ 0205A640

@ ======================================================================
@ timer_0205A644  [arm]  addr=0x0205A644 size=0x90  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02073974, sub_0205A94C, timer_02006A3C, thunk_02023F00
@   - Called from 0 known site(s)
@ ======================================================================
timer_0205A644:
    .arm
    push     {r4, lr}                 @ 0205A644 10402de9
    mov      r4, r0                   @ 0205A648 0040a0e1
    bl       sub_02073974             @ 0205A64C c86400eb
    cmp      r0, #0                   @ 0205A650 000050e3
    beq      loc_0205A67C             @ 0205A654 0800000a
    mov      r0, r4                   @ 0205A658 0400a0e1
    bl       sub_0205A94C             @ 0205A65C ba0000eb
    ldrb     r0, [r4, #0xd0c]         @ 0205A660 0c0dd4e5
    lsl      r0, r0, #0x1b            @ 0205A664 800da0e1
    lsr      r0, r0, #0x1f            @ 0205A668 a00fa0e1
    cmp      r0, #1                   @ 0205A66C 010050e3
    moveq    r0, #0xf                 @ 0205A670 0f00a003
    movne    r0, #0xd                 @ 0205A674 0d00a013
    pop      {r4, pc}                 @ 0205A678 1080bde8
loc_0205A67C:
    bl       timer_02006A3C           @ 0205A67C eeb0feeb
    ldr      r2, [r4, #0xcb0]         @ 0205A680 b02c94e5
    mov      r3, #0                   @ 0205A684 0030a0e3
    subs     ip, r0, r2               @ 0205A688 02c050e0
    ldr      r0, [r4, #0xcb4]         @ 0205A68C b40c94e5
    ldr      r2, [pc, #0x38]          @ 0205A690 38209fe5
    sbc      r0, r1, r0               @ 0205A694 0000c1e0
    lsl      r1, r0, #6               @ 0205A698 0013a0e1
    orr      r1, r1, ip, lsr #26      @ 0205A69C 2c1d81e1
    lsl      r0, ip, #6               @ 0205A6A0 0c03a0e1
    bl       thunk_02023F00           @ 0205A6A4 1526ffeb
    cmp      r1, #0                   @ 0205A6A8 000051e3
    cmpeq    r0, #0xa                 @ 0205A6AC 0a005003
    movlo    r0, #0xc                 @ 0205A6B0 0c00a033
    poplo    {r4, pc}                 @ 0205A6B4 1080bd38
    ldrb     r1, [r4, #0xd13]         @ 0205A6B8 131dd4e5
    mov      r2, #1                   @ 0205A6BC 0120a0e3
    mov      r0, #0xb                 @ 0205A6C0 0b00a0e3
    add      r1, r4, r1, lsl #2       @ 0205A6C4 011184e0
    strb     r2, [r1, #0x444]         @ 0205A6C8 4424c1e5
    pop      {r4, pc}                 @ 0205A6CC 1080bde8
    .word    0x01FF6210          @ 0205A6D0

@ ======================================================================
@ sub_0205A6D4  [arm]  addr=0x0205A6D4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_0205DF14, sub_02057EC8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205A6D4:
    .arm
    push     {r3, lr}                 @ 0205A6D4 08402de9
    mov      r0, #8                   @ 0205A6D8 0800a0e3
    bl       sub_02057E00             @ 0205A6DC c7f5ffeb
    bl       sub_0205DF14             @ 0205A6E0 0b0e00eb
    cmp      r0, #0                   @ 0205A6E4 000050e3
    moveq    r0, #0xe                 @ 0205A6E8 0e00a003
    popeq    {r3, pc}                 @ 0205A6EC 0880bd08
    mov      r0, #3                   @ 0205A6F0 0300a0e3
    bl       sub_02057EC8             @ 0205A6F4 f3f5ffeb
    mov      r0, #0x11                @ 0205A6F8 1100a0e3
    pop      {r3, pc}                 @ 0205A6FC 0880bde8

@ ======================================================================
@ sub_0205A700  [arm]  addr=0x0205A700 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057E00, sub_0205E134, sub_02057FE0, sub_0205E170, sub_0205DFE4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205A700:
    .arm
    push     {r4, r5, r6, lr}         @ 0205A700 70402de9
    mov      r6, r0                   @ 0205A704 0060a0e1
    mov      r0, #1                   @ 0205A708 0100a0e3
    bl       sub_02057E00             @ 0205A70C bbf5ffeb
    mov      r4, r0                   @ 0205A710 0040a0e1
    bl       sub_0205E134             @ 0205A714 860e00eb
    movs     r5, r0                   @ 0205A718 0050b0e1
    beq      loc_0205A784             @ 0205A71C 1800000a
    ldrb     r0, [r6, #0xd0d]         @ 0205A720 0d0dd6e5
    bl       sub_02057FE0             @ 0205A724 2df6ffeb
    ldrb     r1, [r4, #0x15]          @ 0205A728 1510d4e5
    cmp      r1, r0                   @ 0205A72C 000051e1
    bne      loc_0205A73C             @ 0205A730 0100001a
    bl       sub_0205E170             @ 0205A734 8d0e00eb
    str      r0, [r4, #0x10]          @ 0205A738 100084e5
loc_0205A73C:
    bl       sub_0205DFE4             @ 0205A73C 280e00eb
    cmp      r5, #0xb                 @ 0205A740 0b0055e3
    beq      loc_0205A77C             @ 0205A744 0c00000a
    ldrb     r1, [r6, #0xd13]         @ 0205A748 131dd6e5
    mov      r2, #1                   @ 0205A74C 0120a0e3
    ldr      r0, [pc, #0x34]          @ 0205A750 34009fe5
    add      r1, r6, r1, lsl #2       @ 0205A754 011186e0
    strb     r2, [r1, #0x444]         @ 0205A758 4424c1e5
    ldr      r0, [r0]                 @ 0205A75C 000090e5
    cmp      r0, #4                   @ 0205A760 040050e3
    ldrb     r0, [r4, #0xb]           @ 0205A764 0b00d4e5
    bic      r0, r0, #0xf0            @ 0205A768 f000c0e3
    orreq    r0, r0, #0x10            @ 0205A76C 10008003
    strb     r0, [r4, #0xb]           @ 0205A770 0b00c4e5
    mov      r0, #0xb                 @ 0205A774 0b00a0e3
    pop      {r4, r5, r6, pc}         @ 0205A778 7080bde8
loc_0205A77C:
    mov      r0, #0xf                 @ 0205A77C 0f00a0e3
    pop      {r4, r5, r6, pc}         @ 0205A780 7080bde8
loc_0205A784:
    mov      r0, #0xe                 @ 0205A784 0e00a0e3
    pop      {r4, r5, r6, pc}         @ 0205A788 7080bde8
    .word    0x02164FD4          @ 0205A78C

@ ======================================================================
@ wifi_net_0205A790  [arm]  addr=0x0205A790 size=0x20  category=wifi_net (inferred)
@   - General logic (not yet identified)
@   - Calls: wifi_net_02057F00, sub_02057FA0
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0205A790:
    .arm
    push     {r4, lr}                 @ 0205A790 10402de9
    mov      r4, r0                   @ 0205A794 0040a0e1
    ldrb     r0, [r4, #0xd0d]         @ 0205A798 0d0dd4e5
    bl       wifi_net_02057F00        @ 0205A79C d7f5ffeb
    ldrb     r0, [r4, #0xd0d]         @ 0205A7A0 0d0dd4e5
    bl       sub_02057FA0             @ 0205A7A4 fdf5ffeb
    mov      r0, #0x10                @ 0205A7A8 1000a0e3
    pop      {r4, pc}                 @ 0205A7AC 1080bde8

@ ======================================================================
@ sub_0205A7B0  [arm]  addr=0x0205A7B0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02072F24, thunk_02073C54
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A7B0:
    .arm
    push     {r3, lr}                 @ 0205A7B0 08402de9
    bl       sub_02072F24             @ 0205A7B4 da6100eb
    cmp      r0, #0                   @ 0205A7B8 000050e3
    movne    r0, #0xb                 @ 0205A7BC 0b00a013
    popne    {r3, pc}                 @ 0205A7C0 0880bd18
    bl       thunk_02073C54           @ 0205A7C4 226500eb
    cmp      r0, #0                   @ 0205A7C8 000050e3
    cmnne    r0, #0x27                @ 0205A7CC 27007013
    moveq    r0, #9                   @ 0205A7D0 0900a003
    movne    r0, #0xb                 @ 0205A7D4 0b00a013
    pop      {r3, pc}                 @ 0205A7D8 0880bde8

@ ======================================================================
@ sub_0205A7DC  [arm]  addr=0x0205A7DC size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02008100, sub_02057FE0, sub_0205A8A4, sub_0205A8F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A7DC:
    .arm
    push     {r4, r5, r6, lr}         @ 0205A7DC 70402de9
    mov      r6, r0                   @ 0205A7E0 0060a0e1
    mov      r4, r2                   @ 0205A7E4 0240a0e1
    mov      r5, r1                   @ 0205A7E8 0150a0e1
    ldr      r0, [pc, #0xac]          @ 0205A7EC ac009fe5 | ptr 0x0211C36C
    mov      r1, r4                   @ 0205A7F0 0410a0e1
    mov      r2, #0x58                @ 0205A7F4 5820a0e3
    bl       sub_02008100             @ 0205A7F8 40b6feeb
    ldr      r0, [r6]                 @ 0205A7FC 000096e5
    str      r0, [r4, #4]             @ 0205A800 040084e5
    ldr      r0, [r6, #4]             @ 0205A804 040096e5
    str      r0, [r4, #8]             @ 0205A808 080084e5
    ldrb     r0, [r5, #0xd0d]         @ 0205A80C 0d0dd5e5
    cmp      r0, #6                   @ 0205A810 060050e3
    pophs    {r4, r5, r6, pc}         @ 0205A814 7080bd28
    bl       sub_02057FE0             @ 0205A818 f0f5ffeb
    add      r5, r5, r0, lsl #8       @ 0205A81C 005485e0
    ldrb     r0, [r5, #0xc0]          @ 0205A820 c000d5e5
    cmp      r0, #0                   @ 0205A824 000050e3
    mov      r0, #0                   @ 0205A828 0000a0e3
    beq      loc_0205A870             @ 0205A82C 0f00000a
    str      r0, [r4, #0xc]           @ 0205A830 0c0084e5
    add      r0, r5, #0xc0            @ 0205A834 c00085e2
    bl       sub_0205A8A4             @ 0205A838 190000eb
    str      r0, [r4, #0x10]          @ 0205A83C 100084e5
    ldrb     r0, [r5, #0xd0]          @ 0205A840 d000d5e5
    bl       sub_0205A8F8             @ 0205A844 2b0000eb
    str      r0, [r4, #0x14]          @ 0205A848 140084e5
    add      r0, r5, #0xc4            @ 0205A84C c40085e2
    bl       sub_0205A8A4             @ 0205A850 130000eb
    str      r0, [r4, #0x18]          @ 0205A854 180084e5
    add      r0, r5, #0xc8            @ 0205A858 c80085e2
    bl       sub_0205A8A4             @ 0205A85C 100000eb
    str      r0, [r4, #0x1c]          @ 0205A860 1c0084e5
    add      r0, r5, #0xcc            @ 0205A864 cc0085e2
    bl       sub_0205A8A4             @ 0205A868 0d0000eb
    b        loc_0205A888             @ 0205A86C 050000ea
loc_0205A870:
    mov      r1, #1                   @ 0205A870 0110a0e3
    str      r1, [r4, #0xc]           @ 0205A874 0c1084e5
    str      r0, [r4, #0x10]          @ 0205A878 100084e5
    str      r0, [r4, #0x14]          @ 0205A87C 140084e5
    str      r0, [r4, #0x18]          @ 0205A880 180084e5
    str      r0, [r4, #0x1c]          @ 0205A884 1c0084e5
loc_0205A888:
    str      r0, [r4, #0x20]          @ 0205A888 200084e5
    mov      r1, #0x240               @ 0205A88C 091da0e3
    mov      r0, #0                   @ 0205A890 0000a0e3
    str      r1, [r4, #0x2c]          @ 0205A894 2c1084e5
    str      r0, [r4, #0x30]          @ 0205A898 300084e5
    pop      {r4, r5, r6, pc}         @ 0205A89C 7080bde8
    .word    0x0211C36C          @ 0205A8A0

@ ======================================================================
@ sub_0205A8A4  [arm]  addr=0x0205A8A4 size=0x54  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205A8A4:
    .arm
    ldrb     r3, [r0]                 @ 0205A8A4 0030d0e5
    ldrb     r2, [r0, #1]             @ 0205A8A8 0120d0e5
    ldrb     r1, [r0, #2]             @ 0205A8AC 0210d0e5
    lsl      r3, r3, #0x18            @ 0205A8B0 033ca0e1
    orr      r3, r3, #0               @ 0205A8B4 003083e3
    orr      r2, r3, r2, lsl #16      @ 0205A8B8 022883e1
    ldrb     r0, [r0, #3]             @ 0205A8BC 0300d0e5
    orr      r1, r2, r1, lsl #8       @ 0205A8C0 011482e1
    orr      r3, r1, r0               @ 0205A8C4 003081e1
    lsr      r1, r3, #0x18            @ 0205A8C8 231ca0e1
    lsr      r0, r3, #8               @ 0205A8CC 2304a0e1
    lsl      r2, r3, #8               @ 0205A8D0 0324a0e1
    lsl      r3, r3, #0x18            @ 0205A8D4 033ca0e1
    and      r1, r1, #0xff            @ 0205A8D8 ff1001e2
    and      r0, r0, #0xff00          @ 0205A8DC ff0c00e2
    and      r2, r2, #0xff0000        @ 0205A8E0 ff2802e2
    orr      r0, r1, r0               @ 0205A8E4 000081e1
    and      r1, r3, #0xff000000      @ 0205A8E8 ff1403e2
    orr      r0, r2, r0               @ 0205A8EC 000082e1
    orr      r0, r1, r0               @ 0205A8F0 000081e1
    bx       lr                       @ 0205A8F4 1eff2fe1

@ ======================================================================
@ sub_0205A8F8  [arm]  addr=0x0205A8F8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A91C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A8F8:
    .arm
    rsb      r1, r0, #0x20            @ 0205A8F8 201060e2
    cmp      r1, #0                   @ 0205A8FC 000051e3
    mvn      r3, #0                   @ 0205A900 0030e0e3
    mov      r0, #0                   @ 0205A904 0000a0e3
    ble      sub_0205A91C             @ 0205A908 030000da

@ ======================================================================
@ sub_0205A90C  [arm]  addr=0x0205A90C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A90C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A90C:
    .arm
    add      r0, r0, #1               @ 0205A90C 010080e2
    cmp      r0, r1                   @ 0205A910 010050e1
    lsl      r3, r3, #1               @ 0205A914 8330a0e1
    blt      sub_0205A90C             @ 0205A918 fbffffba

@ ======================================================================
@ sub_0205A91C  [arm]  addr=0x0205A91C size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A91C:
    .arm
    lsr      r1, r3, #0x18            @ 0205A91C 231ca0e1
    lsr      r0, r3, #8               @ 0205A920 2304a0e1
    lsl      r2, r3, #8               @ 0205A924 0324a0e1
    lsl      r3, r3, #0x18            @ 0205A928 033ca0e1
    and      r1, r1, #0xff            @ 0205A92C ff1001e2
    and      r0, r0, #0xff00          @ 0205A930 ff0c00e2
    and      r2, r2, #0xff0000        @ 0205A934 ff2802e2
    orr      r0, r1, r0               @ 0205A938 000081e1
    and      r1, r3, #0xff000000      @ 0205A93C ff1403e2
    orr      r0, r2, r0               @ 0205A940 000082e1
    orr      r0, r1, r0               @ 0205A944 000081e1
    bx       lr                       @ 0205A948 1eff2fe1

@ ======================================================================
@ sub_0205A94C  [arm]  addr=0x0205A94C size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02057FE0, sub_0205A8A4, sub_020739AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A94C:
    .arm
    push     {r4, lr}                 @ 0205A94C 10402de9
    sub      sp, sp, #8               @ 0205A950 08d04de2
    mov      r4, r0                   @ 0205A954 0040a0e1
    ldrb     r0, [r4, #0xd0d]         @ 0205A958 0d0dd4e5
    cmp      r0, #6                   @ 0205A95C 060050e3
    addhs    sp, sp, #8               @ 0205A960 08d08d22
    pophs    {r4, pc}                 @ 0205A964 1080bd28
    bl       sub_02057FE0             @ 0205A968 9cf5ffeb
    add      r4, r4, r0, lsl #8       @ 0205A96C 004484e0
    ldrb     r0, [r4, #0xc0]          @ 0205A970 c000d4e5
    ldrb     r2, [r4, #0xc8]          @ 0205A974 c820d4e5
    ldrb     r1, [r4, #0xc9]          @ 0205A978 c910d4e5
    cmp      r0, #0                   @ 0205A97C 000050e3
    ldrb     r3, [r4, #0xca]          @ 0205A980 ca30d4e5
    add      r1, r2, r1               @ 0205A984 011082e0
    ldrb     r2, [r4, #0xcb]          @ 0205A988 cb20d4e5
    add      r1, r3, r1               @ 0205A98C 011083e0
    addne    sp, sp, #8               @ 0205A990 08d08d12
    add      r0, r2, r1               @ 0205A994 010082e0
    popne    {r4, pc}                 @ 0205A998 1080bd18
    cmp      r0, #0                   @ 0205A99C 000050e3
    addeq    sp, sp, #8               @ 0205A9A0 08d08d02
    popeq    {r4, pc}                 @ 0205A9A4 1080bd08
    add      r0, r4, #0xc8            @ 0205A9A8 c80084e2
    bl       sub_0205A8A4             @ 0205A9AC bcffffeb
    str      r0, [sp, #4]             @ 0205A9B0 04008de5
    add      r0, r4, #0xcc            @ 0205A9B4 cc0084e2
    bl       sub_0205A8A4             @ 0205A9B8 b9ffffeb
    str      r0, [sp]                 @ 0205A9BC 00008de5
    add      r0, sp, #4               @ 0205A9C0 04008de2
    add      r1, sp, #0               @ 0205A9C4 00108de2
    bl       sub_020739AC             @ 0205A9C8 f76300eb
    add      sp, sp, #8               @ 0205A9CC 08d08de2
    pop      {r4, pc}                 @ 0205A9D0 1080bde8

@ ======================================================================
@ sub_0205A9D4  [arm]  addr=0x0205A9D4 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205A9D4:
    .arm
    mvn      ip, r3                   @ 0205A9D4 03c0e0e1
    tst      r1, ip                   @ 0205A9D8 0c0011e1
    movne    r0, #0                   @ 0205A9DC 0000a013
    bxne     lr                       @ 0205A9E0 1eff2f11
    mvn      r3, r3, lsl r2           @ 0205A9E4 1332e0e1
    ldr      ip, [r0]                 @ 0205A9E8 00c090e5
    and      r3, ip, r3               @ 0205A9EC 03300ce0
    orr      r1, r3, r1, lsl r2       @ 0205A9F0 111283e1
    str      r1, [r0]                 @ 0205A9F4 001080e5
    mov      r0, #1                   @ 0205A9F8 0100a0e3
    bx       lr                       @ 0205A9FC 1eff2fe1

@ ======================================================================
@ sub_0205AA00  [arm]  addr=0x0205AA00 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205AA00:
    .arm
    ldr      r2, [r0]                 @ 0205AA00 002090e5
    ldr      r1, [pc, #0x10]          @ 0205AA04 10109fe5
    ldr      r0, [r0, #4]             @ 0205AA08 040090e5
    and      r1, r2, r1               @ 0205AA0C 011002e0
    orr      r1, r1, #0               @ 0205AA10 001081e3
    orr      r0, r0, #0               @ 0205AA14 000080e3
    bx       lr                       @ 0205AA18 1eff2fe1
    .word    0x000007FF          @ 0205AA1C

@ ======================================================================
@ thunk_0205AA20  [arm]  addr=0x0205AA20 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205AA20:
    .arm
    ldr      r0, [r0, #8]             @ 0205AA20 080090e5
    bx       lr                       @ 0205AA24 1eff2fe1

@ ======================================================================
@ sub_0205AA28  [arm]  addr=0x0205AA28 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205AA28:
    .arm
    ldr      r1, [r0, #8]             @ 0205AA28 081090e5
    ldr      r0, [r0, #4]             @ 0205AA2C 040090e5
    orr      r1, r1, #0               @ 0205AA30 001081e3
    orr      r0, r0, #0               @ 0205AA34 000080e3
    bx       lr                       @ 0205AA38 1eff2fe1

@ ======================================================================
@ thunk_0205AA3C  [arm]  addr=0x0205AA3C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205AA3C:
    .arm
    ldr      r0, [r0, #4]             @ 0205AA3C 040090e5
    bx       lr                       @ 0205AA40 1eff2fe1

@ ======================================================================
@ sub_0205AA44  [arm]  addr=0x0205AA44 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205A9D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205AA44:
    .arm
    push     {r3, r4, r5, lr}         @ 0205AA44 38402de9
    ldr      r3, [pc, #0x18]          @ 0205AA48 18309fe5
    mov      r4, r1                   @ 0205AA4C 0140a0e1
    mov      r1, r2                   @ 0205AA50 0210a0e1
    mov      r2, #0                   @ 0205AA54 0020a0e3
    mov      r5, r0                   @ 0205AA58 0050a0e1
    bl       sub_0205A9D4             @ 0205AA5C dcffffeb
    str      r4, [r5, #4]             @ 0205AA60 044085e5
    pop      {r3, r4, r5, pc}         @ 0205AA64 3880bde8
    .word    0x000007FF          @ 0205AA68

@ ======================================================================
@ thunk_0205AA6C  [arm]  addr=0x0205AA6C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205AA6C:
    .arm
    str      r1, [r0, #8]             @ 0205AA6C 081080e5
    bx       lr                       @ 0205AA70 1eff2fe1

@ ======================================================================
@ thunk_0205AA74  [arm]  addr=0x0205AA74 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0205AA74:
    .arm
    stmib    r0, {r1, r2}             @ 0205AA74 060080e9
    bx       lr                       @ 0205AA78 1eff2fe1

@ ======================================================================
@ thunk_0205AA7C  [arm]  addr=0x0205AA7C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205AA7C:
    .arm
    str      r1, [r0, #4]             @ 0205AA7C 041080e5
    bx       lr                       @ 0205AA80 1eff2fe1

@ ======================================================================
@ sub_0205AA84  [arm]  addr=0x0205AA84 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 9 known site(s)
@ ======================================================================
sub_0205AA84:
    .arm
    ldr      r1, [r0]                 @ 0205AA84 001090e5
    ldr      r0, [pc, #4]             @ 0205AA88 04009fe5
    and      r0, r0, r1, lsr #11      @ 0205AA8C a10500e0
    bx       lr                       @ 0205AA90 1eff2fe1
    .word    0x001FFFFF          @ 0205AA94

@ ======================================================================
@ sub_0205AA98  [arm]  addr=0x0205AA98 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84
@   - Called from 8 known site(s)
@ ======================================================================
sub_0205AA98:
    .arm
    push     {r3, lr}                 @ 0205AA98 08402de9
    bl       sub_0205AA84             @ 0205AA9C f8ffffeb
    and      r0, r0, #3               @ 0205AAA0 030000e2
    pop      {r3, pc}                 @ 0205AAA4 0880bde8

@ ======================================================================
@ sub_0205AAA8  [arm]  addr=0x0205AAA8 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AAD8, sub_0205AB10
@   - Called from 9 known site(s)
@ ======================================================================
sub_0205AAA8:
    .arm
    push     {r4, lr}                 @ 0205AAA8 10402de9
    mov      r4, r0                   @ 0205AAAC 0040a0e1
    bl       sub_0205AAD8             @ 0205AAB0 080000eb
    cmp      r0, #0                   @ 0205AAB4 000050e3
    beq      loc_0205AAD0             @ 0205AAB8 0400000a
    mov      r0, r4                   @ 0205AABC 0400a0e1
    bl       sub_0205AB10             @ 0205AAC0 120000eb
    cmp      r0, #0                   @ 0205AAC4 000050e3
    movne    r0, #1                   @ 0205AAC8 0100a013
    popne    {r4, pc}                 @ 0205AACC 1080bd18
loc_0205AAD0:
    mov      r0, #0                   @ 0205AAD0 0000a0e3
    pop      {r4, pc}                 @ 0205AAD4 1080bde8

@ ======================================================================
@ sub_0205AAD8  [arm]  addr=0x0205AAD8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, sub_0205AA84
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205AAD8:
    .arm
    push     {r4, lr}                 @ 0205AAD8 10402de9
    mov      r4, r0                   @ 0205AADC 0040a0e1
    bl       sub_0205AA98             @ 0205AAE0 ecffffeb
    cmp      r0, #3                   @ 0205AAE4 030050e3
    bne      loc_0205AB08             @ 0205AAE8 0600001a
    mov      r0, r4                   @ 0205AAEC 0400a0e1
    bl       sub_0205AA84             @ 0205AAF0 e3ffffeb
    and      r0, r0, #4               @ 0205AAF4 040000e2
    cmp      r0, #4                   @ 0205AAF8 040050e3
    moveq    r0, #1                   @ 0205AAFC 0100a003
    movne    r0, #0                   @ 0205AB00 0000a013
    pop      {r4, pc}                 @ 0205AB04 1080bde8
loc_0205AB08:
    mov      r0, #0                   @ 0205AB08 0000a0e3
    pop      {r4, pc}                 @ 0205AB0C 1080bde8

@ ======================================================================
@ sub_0205AB10  [arm]  addr=0x0205AB10 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205AB10:
    .arm
    push     {r3, lr}                 @ 0205AB10 08402de9
    bl       sub_0205AA84             @ 0205AB14 daffffeb
    and      r0, r0, #8               @ 0205AB18 080000e2
    cmp      r0, #8                   @ 0205AB1C 080050e3
    moveq    r0, #1                   @ 0205AB20 0100a003
    movne    r0, #0                   @ 0205AB24 0000a013
    pop      {r3, pc}                 @ 0205AB28 0880bde8

@ ======================================================================
@ sub_0205AB2C  [arm]  addr=0x0205AB2C size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AB2C:
    .arm
    push     {r3, lr}                 @ 0205AB2C 08402de9
    bl       sub_0205AA84             @ 0205AB30 d3ffffeb
    and      r0, r0, #0x20            @ 0205AB34 200000e2
    cmp      r0, #0x20                @ 0205AB38 200050e3
    moveq    r0, #1                   @ 0205AB3C 0100a003
    movne    r0, #0                   @ 0205AB40 0000a013
    pop      {r3, pc}                 @ 0205AB44 0880bde8

@ ======================================================================
@ thunk_0205AB48  [arm]  addr=0x0205AB48 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 9 known site(s)
@ ======================================================================
thunk_0205AB48:
    .arm
    ldr      ip, [pc]                 @ 0205AB48 00c09fe5 | func pointer
    bx       ip                       @ 0205AB4C 1cff2fe1
    .word    0x0205AA98          @ 0205AB50 | func pointer -> sub_0205AA98

@ ======================================================================
@ sub_0205AB54  [arm]  addr=0x0205AB54 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205AB54:
    .arm
    ldr      r3, [pc, #8]             @ 0205AB54 08309fe5
    ldr      ip, [pc, #8]             @ 0205AB58 08c09fe5 | func pointer
    mov      r2, #0xb                 @ 0205AB5C 0b20a0e3
    bx       ip                       @ 0205AB60 1cff2fe1
    .word    0x001FFFFF          @ 0205AB64
    .word    0x0205A9D4          @ 0205AB68 | func pointer -> sub_0205A9D4

@ ======================================================================
@ sub_0205AB6C  [arm]  addr=0x0205AB6C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84, sub_0205AB54
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205AB6C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205AB6C 38402de9
    mov      r5, r0                   @ 0205AB70 0050a0e1
    mov      r4, r1                   @ 0205AB74 0140a0e1
    bl       sub_0205AA84             @ 0205AB78 c1ffffeb
    bic      r1, r0, #3               @ 0205AB7C 0310c0e3
    mov      r0, r5                   @ 0205AB80 0500a0e1
    orr      r1, r1, r4               @ 0205AB84 041081e1
    bl       sub_0205AB54             @ 0205AB88 f1ffffeb
    pop      {r3, r4, r5, pc}         @ 0205AB8C 3880bde8

@ ======================================================================
@ sub_0205AB90  [arm]  addr=0x0205AB90 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, sub_0205AA84, sub_0205AB54
@   - Called from 4 known site(s)
@ ======================================================================
sub_0205AB90:
    .arm
    push     {r4, lr}                 @ 0205AB90 10402de9
    mov      r4, r0                   @ 0205AB94 0040a0e1
    bl       sub_0205AA98             @ 0205AB98 beffffeb
    cmp      r0, #3                   @ 0205AB9C 030050e3
    popne    {r4, pc}                 @ 0205ABA0 1080bd18
    mov      r0, r4                   @ 0205ABA4 0400a0e1
    bl       sub_0205AA84             @ 0205ABA8 b5ffffeb
    orr      r1, r0, #4               @ 0205ABAC 041080e3
    mov      r0, r4                   @ 0205ABB0 0400a0e1
    bl       sub_0205AB54             @ 0205ABB4 e6ffffeb
    pop      {r4, pc}                 @ 0205ABB8 1080bde8

@ ======================================================================
@ sub_0205ABBC  [arm]  addr=0x0205ABBC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84, sub_0205AB54
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205ABBC:
    .arm
    push     {r4, lr}                 @ 0205ABBC 10402de9
    mov      r4, r0                   @ 0205ABC0 0040a0e1
    cmp      r1, #0                   @ 0205ABC4 000051e3
    beq      loc_0205ABD8             @ 0205ABC8 0200000a
    bl       sub_0205AA84             @ 0205ABCC acffffeb
    orr      r1, r0, #8               @ 0205ABD0 081080e3
    b        loc_0205ABE0             @ 0205ABD4 010000ea
loc_0205ABD8:
    bl       sub_0205AA84             @ 0205ABD8 a9ffffeb
    bic      r1, r0, #8               @ 0205ABDC 0810c0e3
loc_0205ABE0:
    mov      r0, r4                   @ 0205ABE0 0400a0e1
    bl       sub_0205AB54             @ 0205ABE4 daffffeb
    pop      {r4, pc}                 @ 0205ABE8 1080bde8

@ ======================================================================
@ sub_0205ABEC  [arm]  addr=0x0205ABEC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84, sub_0205AB54
@   - Called from 7 known site(s)
@ ======================================================================
sub_0205ABEC:
    .arm
    push     {r4, lr}                 @ 0205ABEC 10402de9
    mov      r4, r0                   @ 0205ABF0 0040a0e1
    cmp      r1, #0                   @ 0205ABF4 000051e3
    beq      loc_0205AC08             @ 0205ABF8 0200000a
    bl       sub_0205AA84             @ 0205ABFC a0ffffeb
    orr      r1, r0, #0x10            @ 0205AC00 101080e3
    b        loc_0205AC10             @ 0205AC04 010000ea
loc_0205AC08:
    bl       sub_0205AA84             @ 0205AC08 9dffffeb
    bic      r1, r0, #0x10            @ 0205AC0C 1010c0e3
loc_0205AC10:
    mov      r0, r4                   @ 0205AC10 0400a0e1
    bl       sub_0205AB54             @ 0205AC14 ceffffeb
    pop      {r4, pc}                 @ 0205AC18 1080bde8

@ ======================================================================
@ sub_0205AC1C  [arm]  addr=0x0205AC1C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA84, sub_0205AB54
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205AC1C:
    .arm
    push     {r4, lr}                 @ 0205AC1C 10402de9
    mov      r4, r0                   @ 0205AC20 0040a0e1
    cmp      r1, #0                   @ 0205AC24 000051e3
    beq      loc_0205AC38             @ 0205AC28 0200000a
    bl       sub_0205AA84             @ 0205AC2C 94ffffeb
    orr      r1, r0, #0x20            @ 0205AC30 201080e3
    b        loc_0205AC40             @ 0205AC34 010000ea
loc_0205AC38:
    bl       sub_0205AA84             @ 0205AC38 91ffffeb
    bic      r1, r0, #0x20            @ 0205AC3C 2010c0e3
loc_0205AC40:
    mov      r0, r4                   @ 0205AC40 0400a0e1
    bl       sub_0205AB54             @ 0205AC44 c2ffffeb
    pop      {r4, pc}                 @ 0205AC48 1080bde8

@ ======================================================================
@ sub_0205AC4C  [arm]  addr=0x0205AC4C size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A3F4, sub_0201A56C, sub_02019C18, sub_02019C5C, sub_02019D24
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205AC4C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205AC4C 38402de9
    sub      sp, sp, #0x170           @ 0205AC50 17de4de2
    mov      r5, r0                   @ 0205AC54 0050a0e1
    str      r5, [sp]                 @ 0205AC58 00508de5
    str      r1, [sp, #4]             @ 0205AC5C 04108de5
    cmp      r2, #0                   @ 0205AC60 000052e3
    bne      loc_0205AC8C             @ 0205AC64 0800001a
    add      r4, sp, #0x70            @ 0205AC68 70408de2
    mov      r1, #7                   @ 0205AC6C 0710a0e3
    mov      r0, r4                   @ 0205AC70 0400a0e1
    bl       sub_0201A3F4             @ 0205AC74 defdfeeb
    add      r1, sp, #0               @ 0205AC78 00108de2
    mov      r0, r4                   @ 0205AC7C 0400a0e1
    mov      r2, #8                   @ 0205AC80 0820a0e3
    bl       sub_0201A56C             @ 0205AC84 38fefeeb
    b        loc_0205ACBC             @ 0205AC88 0b0000ea
loc_0205AC8C:
    add      r4, sp, #0x18            @ 0205AC8C 18408de2
    mov      r0, r4                   @ 0205AC90 0400a0e1
    bl       sub_02019C18             @ 0205AC94 dffbfeeb
    add      r1, sp, #0               @ 0205AC98 00108de2
    mov      r0, r4                   @ 0205AC9C 0400a0e1
    mov      r2, #8                   @ 0205ACA0 0820a0e3
    bl       sub_02019C5C             @ 0205ACA4 ecfbfeeb
    add      r1, sp, #8               @ 0205ACA8 08108de2
    mov      r0, r4                   @ 0205ACAC 0400a0e1
    bl       sub_02019D24             @ 0205ACB0 1bfcfeeb
    ldrb     r0, [sp, #8]             @ 0205ACB4 0800dde5
    asr      r0, r0, #1               @ 0205ACB8 c000a0e1
loc_0205ACBC:
    and      r0, r0, #0x7f            @ 0205ACBC 7f0000e2
    orr      r1, r0, #0               @ 0205ACC0 001080e3
    orr      r0, r5, #0               @ 0205ACC4 000085e3
    add      sp, sp, #0x170           @ 0205ACC8 17de8de2
    pop      {r3, r4, r5, pc}         @ 0205ACCC 3880bde8
    .word    0xE1A03000          @ 0205ACD0
    .word    0xE1A00001          @ 0205ACD4
    .word    0xE1A01002          @ 0205ACD8
    .word    0xE5932024          @ 0205ACDC
    .word    0xE59FC004          @ 0205ACE0
    .word    0xE3A03001          @ 0205ACE4
    .word    0xE12FFF1C          @ 0205ACE8
    .word    0x0205ACF0          @ 0205ACEC | func pointer -> sub_0205ACF0

@ ======================================================================
@ sub_0205ACF0  [arm]  addr=0x0205ACF0 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AC4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205ACF0:
    .arm
    push     {r4, r5, r6, lr}         @ 0205ACF0 70402de9
    mov      r4, #0                   @ 0205ACF4 0040a0e3
    mov      r6, r0                   @ 0205ACF8 0060a0e1
    sub      r0, r4, #1               @ 0205ACFC 010044e2
    and      r0, r6, r0               @ 0205AD00 000006e0
    cmp      r0, #0                   @ 0205AD04 000050e3
    mov      r5, r1                   @ 0205AD08 0150a0e1
    movle    r0, r4                   @ 0205AD0C 0400a0d1
    pople    {r4, r5, r6, pc}         @ 0205AD10 7080bdd8
    mov      r1, r2                   @ 0205AD14 0210a0e1
    mov      r2, r3                   @ 0205AD18 0320a0e1
    bl       sub_0205AC4C             @ 0205AD1C caffffeb
    cmp      r5, r1                   @ 0205AD20 010055e1
    cmpeq    r6, r0                   @ 0205AD24 00005601
    moveq    r4, #1                   @ 0205AD28 0140a003
    mov      r0, r4                   @ 0205AD2C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 0205AD30 7080bde8

@ ======================================================================
@ sub_0205AD34  [arm]  addr=0x0205AD34 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205ACF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AD34:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205AD34 f8402de9
    mov      r7, r0                   @ 0205AD38 0070a0e1
    mov      r6, r1                   @ 0205AD3C 0160a0e1
    mov      r5, r2                   @ 0205AD40 0250a0e1
    mov      r4, #0                   @ 0205AD44 0040a0e3
    mov      r0, r7                   @ 0205AD48 0700a0e1
    mov      r1, r6                   @ 0205AD4C 0610a0e1
    mov      r2, r5                   @ 0205AD50 0520a0e1
    mov      r3, r4                   @ 0205AD54 0430a0e1
    bl       sub_0205ACF0             @ 0205AD58 e4ffffeb
    cmp      r0, #0                   @ 0205AD5C 000050e3
    movne    r0, #0                   @ 0205AD60 0000a013
    subne    r0, r0, #1               @ 0205AD64 01004012
    .thumb
loc_0205AD68:
    movs     r0, r0                   @ 0205AD68 0000
    asrs     r7, r0, #0x20            @ 0205AD6A 0710
    strh     r0, [r7, #6]             @ 0205AD6C f880
    adds     r5, r7, r2               @ 0205AD6E bd18
    ands     r1, r0                   @ 0205AD70 0140
    b        loc_0205B27E             @ 0205AD72 84e2
    .word    0xE3540002          @ 0205AD74
    .word    0xBAFFFFF2          @ 0205AD78
    .word    0xE3A00000          @ 0205AD7C
    .word    0xE8BD80F8          @ 0205AD80

@ ======================================================================
@ sub_0205AD84  [arm]  addr=0x0205AD84 size=0x20  category=unknown
@   - References strings: "%012llu"
@   - Calls: sub_02004F8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AD84:
    .arm
    push     {r3, lr}                 @ 0205AD84 08402de9
    str      r2, [sp]                 @ 0205AD88 00208de5
    mov      r3, r1                   @ 0205AD8C 0130a0e1
    ldr      r2, [pc, #8]             @ 0205AD90 08209fe5 | string "%012llu"
    mov      r1, #0xd                 @ 0205AD94 0d10a0e3
    bl       sub_02004F8C             @ 0205AD98 7ba8feeb
    pop      {r3, pc}                 @ 0205AD9C 0880bde8
    .word    0x02150140          @ 0205ADA0 | ptr to string "%012llu"

@ ======================================================================
@ sub_0205ADA4  [arm]  addr=0x0205ADA4 size=0x30  category=unknown
@   - References strings: "0123456789abcdefghijklmnopqrstuv"
@   - Uses multiply instructions
@   - Calls: sub_0205ADFC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205ADA4:
    .arm
    push     {r4, r5, r6, lr}         @ 0205ADA4 70402de9
    ldr      lr, [pc, #0x58]          @ 0205ADA8 58e09fe5
    add      r4, r2, #4               @ 0205ADAC 044082e2
    smull    ip, r2, lr, r4           @ 0205ADB0 9ec4c2e0
    lsr      ip, r4, #0x1f            @ 0205ADB4 a4cfa0e1
    add      r2, ip, r2, asr #1       @ 0205ADB8 c2208ce0
    cmp      r2, #0                   @ 0205ADBC 000052e3
    ldr      r6, [pc, #0x44]          @ 0205ADC0 44609fe5 | string "0123456789abcdefghijklmnopqrstuv"
    mov      r5, #0                   @ 0205ADC4 0050a0e3
    ble      sub_0205ADFC             @ 0205ADC8 0b0000da
    add      r4, r3, r2               @ 0205ADCC 024083e0
    sub      lr, r4, #1               @ 0205ADD0 01e044e2

@ ======================================================================
@ sub_0205ADD4  [arm]  addr=0x0205ADD4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205ADD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205ADD4:
    .arm
    and      r4, r0, #0x1f            @ 0205ADD4 1f4000e2
    ldrsb    r4, [r6, r4]             @ 0205ADD8 d44096e1
    lsr      r0, r0, #5               @ 0205ADDC a002a0e1
    lsr      ip, r1, #5               @ 0205ADE0 a1c2a0e1
    strb     r4, [lr, -r5]            @ 0205ADE4 05404ee7
    add      r5, r5, #1               @ 0205ADE8 015085e2
    orr      r0, r0, r1, lsl #27      @ 0205ADEC 810d80e1
    mov      r1, ip                   @ 0205ADF0 0c10a0e1
    cmp      r5, r2                   @ 0205ADF4 020055e1
    blt      sub_0205ADD4             @ 0205ADF8 f5ffffba

@ ======================================================================
@ sub_0205ADFC  [arm]  addr=0x0205ADFC size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205ADFC:
    .arm
    mov      r0, #0                   @ 0205ADFC 0000a0e3
    strb     r0, [r3, r2]             @ 0205AE00 0200c3e7
    pop      {r4, r5, r6, pc}         @ 0205AE04 7080bde8
    .word    0x66666667          @ 0205AE08
    .word    0x02150148          @ 0205AE0C | ptr to string "0123456789abcdefghijklmnopqrstuv"

@ ======================================================================
@ format_0205AE10  [arm]  addr=0x0205AE10 size=0x94  category=format
@   - References strings: "%s%c%c%c%c%s"
@   - Calls: sub_0205AA00, sub_0205ADA4, thunk_0205AA20, sub_02004F8C
@   - Called from 3 known site(s)
@ ======================================================================
format_0205AE10:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205AE10 f8402de9
    sub      sp, sp, #0x40            @ 0205AE14 40d04de2
    mov      r4, r0                   @ 0205AE18 0040a0e1
    mov      r5, r1                   @ 0205AE1C 0150a0e1
    mov      r7, r2                   @ 0205AE20 0270a0e1
    bl       sub_0205AA00             @ 0205AE24 f5feffeb
    add      r6, sp, #0x29            @ 0205AE28 29608de2
    mov      r2, #0x2b                @ 0205AE2C 2b20a0e3
    mov      r3, r6                   @ 0205AE30 0630a0e1
    bl       sub_0205ADA4             @ 0205AE34 daffffeb
    mov      r0, r4                   @ 0205AE38 0400a0e1
    bl       thunk_0205AA20           @ 0205AE3C f7feffeb
    add      r4, sp, #0x14            @ 0205AE40 14408de2
    mov      r1, #0                   @ 0205AE44 0010a0e3
    mov      r2, #0x20                @ 0205AE48 2020a0e3
    mov      r3, r4                   @ 0205AE4C 0430a0e1
    bl       sub_0205ADA4             @ 0205AE50 d3ffffeb
    lsr      r1, r5, #0x18            @ 0205AE54 251ca0e1
    and      r1, r1, #0xff            @ 0205AE58 ff1001e2
    str      r1, [sp]                 @ 0205AE5C 00108de5
    lsr      r1, r5, #0x10            @ 0205AE60 2518a0e1
    and      r1, r1, #0xff            @ 0205AE64 ff1001e2
    str      r1, [sp, #4]             @ 0205AE68 04108de5
    lsr      r1, r5, #8               @ 0205AE6C 2514a0e1
    and      r1, r1, #0xff            @ 0205AE70 ff1001e2
    str      r1, [sp, #8]             @ 0205AE74 08108de5
    and      r1, r5, #0xff            @ 0205AE78 ff1005e2
    str      r1, [sp, #0xc]           @ 0205AE7C 0c108de5
    ldr      r2, [pc, #0x18]          @ 0205AE80 18209fe5 | string "%s%c%c%c%c%s"
    mov      r0, r7                   @ 0205AE84 0700a0e1
    mov      r3, r6                   @ 0205AE88 0630a0e1
    mov      r1, #0x15                @ 0205AE8C 1510a0e3
    str      r4, [sp, #0x10]          @ 0205AE90 10408de5
    bl       sub_02004F8C             @ 0205AE94 3ca8feeb
    add      sp, sp, #0x40            @ 0205AE98 40d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0205AE9C f880bde8
    .word    0x0215016C          @ 0205AEA0 | ptr to string "%s%c%c%c%c%s"

@ ======================================================================
@ sub_0205AEA4  [arm]  addr=0x0205AEA4 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, display_0205AF24, sub_0205AB6C, sub_0201A4F0, sub_0201A5BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AEA4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205AEA4 f8402de9
    sub      sp, sp, #0x400           @ 0205AEA8 01db4de2
    mov      r4, #0x40                @ 0205AEAC 4040a0e3
    mov      r5, #0                   @ 0205AEB0 0050a0e3
    mov      r6, r1                   @ 0205AEB4 0160a0e1
    mov      r7, r0                   @ 0205AEB8 0070a0e1
    mov      r1, r5                   @ 0205AEBC 0510a0e1
    mov      r2, r4                   @ 0205AEC0 0420a0e1
    bl       sub_02007F88             @ 0205AEC4 2fb4feeb
    add      r0, r7, #4               @ 0205AEC8 040087e2
    str      r4, [r7]                 @ 0205AECC 004087e5
    str      r5, [r7, #0x1c]          @ 0205AED0 1c5087e5
    str      r6, [r7, #0x24]          @ 0205AED4 246087e5
    bl       display_0205AF24         @ 0205AED8 110000eb
    mov      r1, r5                   @ 0205AEDC 0510a0e1
    add      r0, r7, #0x10            @ 0205AEE0 100087e2
    bl       sub_0205AB6C             @ 0205AEE4 20ffffeb
    add      r4, sp, #0               @ 0205AEE8 00408de2
    ldr      r1, [pc, #0x2c]          @ 0205AEEC 2c109fe5
    mov      r0, r4                   @ 0205AEF0 0400a0e1
    bl       sub_0201A4F0             @ 0205AEF4 7dfdfeeb
    mov      r0, r4                   @ 0205AEF8 0400a0e1
    mov      r1, r7                   @ 0205AEFC 0710a0e1
    mov      r2, #0x3c                @ 0205AF00 3c20a0e3
    bl       sub_0201A5BC             @ 0205AF04 acfdfeeb
    str      r0, [r7, #0x3c]          @ 0205AF08 3c0087e5
    ldr      r0, [r7, #0x20]          @ 0205AF0C 200097e5
    orr      r0, r0, #1               @ 0205AF10 010080e3
    str      r0, [r7, #0x20]          @ 0205AF14 200087e5
    add      sp, sp, #0x400           @ 0205AF18 01db8de2
    pop      {r3, r4, r5, r6, r7, pc} @ 0205AF1C f880bde8
    .word    0xEDB88320          @ 0205AF20

@ ======================================================================
@ display_0205AF24  [arm]  addr=0x0205AF24 size=0x1C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: display_020075D8
@   - Called from 2 known site(s)
@ ======================================================================
display_0205AF24:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0205AF24 78402de9
    sub      sp, sp, #0x34            @ 0205AF28 34d04de2
    add      r4, sp, #0               @ 0205AF2C 00408de2
    mov      r6, r0                   @ 0205AF30 0060a0e1
    mov      r0, r4                   @ 0205AF34 0400a0e1
    bl       display_020075D8         @ 0205AF38 a6b1feeb
    mov      r2, #1                   @ 0205AF3C 0120a0e3

@ ======================================================================
@ sub_0205AF40  [arm]  addr=0x0205AF40 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0205AF40, sub_02060C28, sub_0205AA44, thunk_0205AA6C, sub_0205AB6C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AF40:
    .arm
    add      r0, r4, r2, lsl #2       @ 0205AF40 020184e0
    ldr      r1, [r4, r2, lsl #2]     @ 0205AF44 021194e7
    ldr      r0, [r0, #-4]            @ 0205AF48 040010e5
    eor      r0, r1, r0               @ 0205AF4C 000021e0
    str      r0, [r4, r2, lsl #2]     @ 0205AF50 020184e7
    add      r2, r2, #1               @ 0205AF54 012082e2
    cmp      r2, #8                   @ 0205AF58 080052e3
    blo      sub_0205AF40             @ 0205AF5C f7ffff3a
    add      r0, sp, #0x20            @ 0205AF60 20008de2
    ldr      r5, [sp, #0x1c]          @ 0205AF64 1c509de5
    mov      r4, #0                   @ 0205AF68 0040a0e3
    bl       sub_02060C28             @ 0205AF6C 2d1700eb
    ldr      r0, [sp, #0x30]          @ 0205AF70 30009de5
    cmp      r0, #0                   @ 0205AF74 000050e3
    beq      loc_0205AF88             @ 0205AF78 0200000a
    ldr      r1, [sp, #0x20]          @ 0205AF7C 20109de5
    ldr      r2, [sp, #0x24]          @ 0205AF80 24209de5
    b        loc_0205AF90             @ 0205AF84 010000ea
loc_0205AF88:
    ldr      r1, [sp, #0x28]          @ 0205AF88 28109de5
    ldr      r2, [sp, #0x2c]          @ 0205AF8C 2c209de5
loc_0205AF90:
    mov      r0, r6                   @ 0205AF90 0600a0e1
    bl       sub_0205AA44             @ 0205AF94 aafeffeb
    ldr      r0, [pc, #0x34]          @ 0205AF98 34009fe5
    ldr      r1, [pc, #0x34]          @ 0205AF9C 34109fe5
    umull    r3, r2, r5, r0           @ 0205AFA0 953082e0
    mla      r2, r5, r1, r2           @ 0205AFA4 952122e0
    ldr      r1, [pc, #0x2c]          @ 0205AFA8 2c109fe5
    mla      r2, r4, r0, r2           @ 0205AFAC 942022e0
    adds     r0, r3, r1               @ 0205AFB0 010093e0
    mov      r0, r6                   @ 0205AFB4 0600a0e1
    adc      r1, r2, #0               @ 0205AFB8 0010a2e2
    bl       thunk_0205AA6C           @ 0205AFBC aafeffeb
    mov      r0, r6                   @ 0205AFC0 0600a0e1
    mov      r1, #1                   @ 0205AFC4 0110a0e3
    bl       sub_0205AB6C             @ 0205AFC8 e7feffeb
    add      sp, sp, #0x34            @ 0205AFCC 34d08de2
    pop      {r3, r4, r5, r6, pc}     @ 0205AFD0 7880bde8
    .word    0x6C078965          @ 0205AFD4
    .word    0x5D588B65          @ 0205AFD8
    .word    0x00269EC3          @ 0205AFDC

@ ======================================================================
@ sub_0205AFE0  [arm]  addr=0x0205AFE0 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02060C28, sub_0205AA00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205AFE0:
    .arm
    push     {r3, r4, lr}             @ 0205AFE0 18402de9
    sub      sp, sp, #0x14            @ 0205AFE4 14d04de2
    mov      r4, r0                   @ 0205AFE8 0040a0e1
    add      r0, sp, #0               @ 0205AFEC 00008de2
    bl       sub_02060C28             @ 0205AFF0 0c1700eb
    ldr      r0, [sp, #0x10]          @ 0205AFF4 10009de5
    cmp      r0, #0                   @ 0205AFF8 000050e3
    mov      r0, r4                   @ 0205AFFC 0400a0e1
    beq      loc_0205B028             @ 0205B000 0800000a
    bl       sub_0205AA00             @ 0205B004 7dfeffeb
    ldr      r2, [sp, #4]             @ 0205B008 04209de5
    ldr      ip, [sp]                 @ 0205B00C 00c09de5
    cmp      r2, r1                   @ 0205B010 010052e1
    cmpeq    ip, r0                   @ 0205B014 00005c01
    moveq    r0, #1                   @ 0205B018 0100a003
    add      sp, sp, #0x14            @ 0205B01C 14d08de2
    movne    r0, #0                   @ 0205B020 0000a013
    pop      {r3, r4, pc}             @ 0205B024 1880bde8
loc_0205B028:
    bl       sub_0205AA00             @ 0205B028 74feffeb
    ldr      r2, [sp, #0xc]           @ 0205B02C 0c209de5
    ldr      ip, [sp, #8]             @ 0205B030 08c09de5
    cmp      r2, r1                   @ 0205B034 010052e1
    cmpeq    ip, r0                   @ 0205B038 00005c01
    moveq    r0, #1                   @ 0205B03C 0100a003
    movne    r0, #0                   @ 0205B040 0000a013
    add      sp, sp, #0x14            @ 0205B044 14d08de2
    pop      {r3, r4, pc}             @ 0205B048 1880bde8

@ ======================================================================
@ sub_0205B04C  [arm]  addr=0x0205B04C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205B04C:
    .arm
    push     {r3, lr}                 @ 0205B04C 08402de9
    bl       sub_0205AA98             @ 0205B050 90feffeb
    cmp      r0, #1                   @ 0205B054 010050e3
    moveq    r0, #1                   @ 0205B058 0100a003
    movne    r0, #0                   @ 0205B05C 0000a013
    pop      {r3, pc}                 @ 0205B060 0880bde8

@ ======================================================================
@ thunk_0205B064  [arm]  addr=0x0205B064 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 3 known site(s)
@ ======================================================================
thunk_0205B064:
    .arm
    ldr      ip, [pc, #4]             @ 0205B064 04c09fe5 | func pointer
    add      r0, r0, #0x10            @ 0205B068 100080e2
    bx       ip                       @ 0205B06C 1cff2fe1
    .word    0x0205B04C          @ 0205B070 | func pointer -> sub_0205B04C

@ ======================================================================
@ sub_0205B074  [arm]  addr=0x0205B074 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B074:
    .arm
    push     {r3, lr}                 @ 0205B074 08402de9
    bl       sub_0205AA98             @ 0205B078 86feffeb
    cmp      r0, #0                   @ 0205B07C 000050e3
    movne    r0, #1                   @ 0205B080 0100a013
    moveq    r0, #0                   @ 0205B084 0000a003
    pop      {r3, pc}                 @ 0205B088 0880bde8

@ ======================================================================
@ thunk_0205B08C  [arm]  addr=0x0205B08C size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0205B08C:
    .arm
    ldr      ip, [pc]                 @ 0205B08C 00c09fe5 | func pointer
    bx       ip                       @ 0205B090 1cff2fe1
    .word    0x0205B074          @ 0205B094 | func pointer -> sub_0205B074

@ ======================================================================
@ sub_0205B098  [arm]  addr=0x0205B098 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02061294, sub_0205AEA4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B098:
    .arm
    push     {r4, lr}                 @ 0205B098 10402de9
    mov      r4, r0                   @ 0205B09C 0040a0e1
    bl       thunk_02061294           @ 0205B0A0 7b1800eb
    mov      r1, r0                   @ 0205B0A4 0010a0e1
    mov      r0, r4                   @ 0205B0A8 0400a0e1
    bl       sub_0205AEA4             @ 0205B0AC 7cffffeb
    pop      {r4, pc}                 @ 0205B0B0 1080bde8

@ ======================================================================
@ sub_0205B0B4  [arm]  addr=0x0205B0B4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4F0, sub_0201A5BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B0B4:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B0B4 38402de9
    sub      sp, sp, #0x400           @ 0205B0B8 01db4de2
    add      r4, sp, #0               @ 0205B0BC 00408de2
    mov      r5, r0                   @ 0205B0C0 0050a0e1
    ldr      r1, [pc, #0x2c]          @ 0205B0C4 2c109fe5
    mov      r0, r4                   @ 0205B0C8 0400a0e1
    bl       sub_0201A4F0             @ 0205B0CC 07fdfeeb
    mov      r0, r4                   @ 0205B0D0 0400a0e1
    mov      r1, r5                   @ 0205B0D4 0510a0e1
    mov      r2, #0x3c                @ 0205B0D8 3c20a0e3
    bl       sub_0201A5BC             @ 0205B0DC 36fdfeeb
    ldr      r1, [r5, #0x3c]          @ 0205B0E0 3c1095e5
    cmp      r0, r1                   @ 0205B0E4 010050e1
    moveq    r0, #1                   @ 0205B0E8 0100a003
    movne    r0, #0                   @ 0205B0EC 0000a013
    add      sp, sp, #0x400           @ 0205B0F0 01db8de2
    pop      {r3, r4, r5, pc}         @ 0205B0F4 3880bde8
    .word    0xEDB88320          @ 0205B0F8

@ ======================================================================
@ sub_0205B0FC  [arm]  addr=0x0205B0FC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, sub_02060C28, sub_0205AA00
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B0FC:
    .arm
    push     {r3, r4, lr}             @ 0205B0FC 18402de9
    sub      sp, sp, #0x14            @ 0205B100 14d04de2
    mov      r4, r0                   @ 0205B104 0040a0e1
    add      r0, r4, #0x10            @ 0205B108 100084e2
    bl       sub_0205AA98             @ 0205B10C 61feffeb
    cmp      r0, #0                   @ 0205B110 000050e3
    addeq    sp, sp, #0x14            @ 0205B114 14d08d02
    moveq    r0, #1                   @ 0205B118 0100a003
    popeq    {r3, r4, pc}             @ 0205B11C 1880bd08
    add      r0, sp, #0               @ 0205B120 00008de2
    bl       sub_02060C28             @ 0205B124 bf1600eb
    ldr      r0, [sp, #0x10]          @ 0205B128 10009de5
    cmp      r0, #0                   @ 0205B12C 000050e3
    addeq    sp, sp, #0x14            @ 0205B130 14d08d02
    moveq    r0, #0                   @ 0205B134 0000a003
    popeq    {r3, r4, pc}             @ 0205B138 1880bd08
    add      r0, r4, #0x10            @ 0205B13C 100084e2
    bl       sub_0205AA00             @ 0205B140 2efeffeb
    ldr      r2, [sp, #4]             @ 0205B144 04209de5
    ldr      ip, [sp]                 @ 0205B148 00c09de5
    cmp      r2, r1                   @ 0205B14C 010052e1
    cmpeq    ip, r0                   @ 0205B150 00005c01
    moveq    r0, #1                   @ 0205B154 0100a003
    movne    r0, #0                   @ 0205B158 0000a013
    add      sp, sp, #0x14            @ 0205B15C 14d08de2
    pop      {r3, r4, pc}             @ 0205B160 1880bde8

@ ======================================================================
@ sub_0205B164  [arm]  addr=0x0205B164 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205B04C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B164:
    .arm
    push     {r4, lr}                 @ 0205B164 10402de9
    mov      r4, r0                   @ 0205B168 0040a0e1
    add      r0, r4, #0x10            @ 0205B16C 100084e2
    bl       sub_0205B04C             @ 0205B170 b5ffffeb
    cmp      r0, #0                   @ 0205B174 000050e3
    ldrne    r0, [r4, #0x1c]          @ 0205B178 1c009415
    cmpne    r0, #0                   @ 0205B17C 00005013
    movgt    r0, #1                   @ 0205B180 0100a0c3
    movle    r0, #0                   @ 0205B184 0000a0d3
    pop      {r4, pc}                 @ 0205B188 1080bde8

@ ======================================================================
@ sub_0205B18C  [arm]  addr=0x0205B18C size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4F0, sub_0201A5BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B18C:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B18C 38402de9
    sub      sp, sp, #0x400           @ 0205B190 01db4de2
    mov      r5, r0                   @ 0205B194 0050a0e1
    add      r3, r5, #0x10            @ 0205B198 103085e2
    mov      ip, r2                   @ 0205B19C 02c0a0e1
    ldm      r1, {r0, r1, r2}         @ 0205B1A0 070091e8
    stm      r3, {r0, r1, r2}         @ 0205B1A4 070083e8
    add      r4, sp, #0               @ 0205B1A8 00408de2
    ldr      r1, [pc, #0x30]          @ 0205B1AC 30109fe5
    mov      r0, r4                   @ 0205B1B0 0400a0e1
    str      ip, [r5, #0x1c]          @ 0205B1B4 1cc085e5
    bl       sub_0201A4F0             @ 0205B1B8 ccfcfeeb
    mov      r0, r4                   @ 0205B1BC 0400a0e1
    mov      r1, r5                   @ 0205B1C0 0510a0e1
    mov      r2, #0x3c                @ 0205B1C4 3c20a0e3
    bl       sub_0201A5BC             @ 0205B1C8 fbfcfeeb
    ldr      r1, [r5, #0x20]          @ 0205B1CC 201095e5
    str      r0, [r5, #0x3c]          @ 0205B1D0 3c0085e5
    orr      r0, r1, #1               @ 0205B1D4 010081e3
    str      r0, [r5, #0x20]          @ 0205B1D8 200085e5
    add      sp, sp, #0x400           @ 0205B1DC 01db8de2
    pop      {r3, r4, r5, pc}         @ 0205B1E0 3880bde8
    .word    0xEDB88320          @ 0205B1E4
    .word    0xE59FC000          @ 0205B1E8
    .word    0xE12FFF1C          @ 0205B1EC
    .word    0x0205B1F4          @ 0205B1F0
    .word    0xE5900020          @ 0205B1F4
    .word    0xE2000001          @ 0205B1F8
    .word    0xE3500001          @ 0205B1FC
    .word    0x03A00001          @ 0205B200
    .word    0x13A00000          @ 0205B204
    .word    0xE12FFF1E          @ 0205B208
    .word    0xE59FC000          @ 0205B20C
    .word    0xE12FFF1C          @ 0205B210
    .word    0x0205B218          @ 0205B214 | func pointer -> sub_0205B218

@ ======================================================================
@ sub_0205B218  [arm]  addr=0x0205B218 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201A4F0, sub_0201A5BC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B218:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B218 38402de9
    sub      sp, sp, #0x400           @ 0205B21C 01db4de2
    mov      r5, r0                   @ 0205B220 0050a0e1
    ldr      r0, [r5, #0x20]          @ 0205B224 200095e5
    add      r4, sp, #0               @ 0205B228 00408de2
    bic      r2, r0, #1               @ 0205B22C 0120c0e3
    ldr      r1, [pc, #0x24]          @ 0205B230 24109fe5
    mov      r0, r4                   @ 0205B234 0400a0e1
    str      r2, [r5, #0x20]          @ 0205B238 202085e5
    bl       sub_0201A4F0             @ 0205B23C abfcfeeb
    mov      r0, r4                   @ 0205B240 0400a0e1
    mov      r1, r5                   @ 0205B244 0510a0e1
    mov      r2, #0x3c                @ 0205B248 3c20a0e3
    bl       sub_0201A5BC             @ 0205B24C dafcfeeb
    str      r0, [r5, #0x3c]          @ 0205B250 3c0085e5
    add      sp, sp, #0x400           @ 0205B254 01db8de2
    pop      {r3, r4, r5, pc}         @ 0205B258 3880bde8
    .word    0xEDB88320          @ 0205B25C

@ ======================================================================
@ sub_0205B260  [arm]  addr=0x0205B260 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, sub_0205AA28, sub_0205AD34, thunk_0205AA3C
@   - Called from 9 known site(s)
@ ======================================================================
sub_0205B260:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B260 38402de9
    mov      r4, r1                   @ 0205B264 0140a0e1
    mov      r5, r0                   @ 0205B268 0050a0e1
    mov      r0, r4                   @ 0205B26C 0400a0e1
    bl       sub_0205AA98             @ 0205B270 08feffeb
    cmp      r0, #1                   @ 0205B274 010050e3
    beq      loc_0205B2B0             @ 0205B278 0c00000a
    cmp      r0, #2                   @ 0205B27C 020050e3
    beq      loc_0205B290             @ 0205B280 0200000a
    cmp      r0, #3                   @ 0205B284 030050e3
    beq      loc_0205B2A4             @ 0205B288 0500000a
    b        loc_0205B2B8             @ 0205B28C 090000ea
loc_0205B290:
    mov      r0, r4                   @ 0205B290 0400a0e1
    bl       sub_0205AA28             @ 0205B294 e3fdffeb
    ldr      r2, [r5, #0x24]          @ 0205B298 242095e5
    bl       sub_0205AD34             @ 0205B29C a4feffeb
    pop      {r3, r4, r5, pc}         @ 0205B2A0 3880bde8
loc_0205B2A4:
    mov      r0, r4                   @ 0205B2A4 0400a0e1
    bl       thunk_0205AA3C           @ 0205B2A8 e3fdffeb
    pop      {r3, r4, r5, pc}         @ 0205B2AC 3880bde8
loc_0205B2B0:
    mvn      r0, #0                   @ 0205B2B0 0000e0e3
    pop      {r3, r4, r5, pc}         @ 0205B2B4 3880bde8
loc_0205B2B8:
    mov      r0, #0                   @ 0205B2B8 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0205B2BC 3880bde8

@ ======================================================================
@ sub_0205B2C0  [arm]  addr=0x0205B2C0 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AC4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B2C0:
    .arm
    push     {r3, lr}                 @ 0205B2C0 08402de9
    mov      r3, r0                   @ 0205B2C4 0030a0e1
    ldr      r0, [r3, #0x1c]          @ 0205B2C8 1c0093e5
    mov      r2, #0                   @ 0205B2CC 0020a0e3
    mov      r1, r2                   @ 0205B2D0 0210a0e1
    cmp      r0, #0                   @ 0205B2D4 000050e3
    beq      loc_0205B2EC             @ 0205B2D8 0300000a
    ldr      r1, [r3, #0x24]          @ 0205B2DC 241093e5
    mov      r2, #1                   @ 0205B2E0 0120a0e3
    bl       sub_0205AC4C             @ 0205B2E4 58feffeb
    mov      r2, r0                   @ 0205B2E8 0020a0e1
loc_0205B2EC:
    mov      r0, r2                   @ 0205B2EC 0200a0e1
    pop      {r3, pc}                 @ 0205B2F0 0880bde8

@ ======================================================================
@ sub_0205B2F4  [arm]  addr=0x0205B2F4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, thunk_0205AA74, sub_0205AB6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B2F4:
    .arm
    push     {r4, r5, r6, lr}         @ 0205B2F4 70402de9
    mov      r5, r1                   @ 0205B2F8 0150a0e1
    mov      r4, r2                   @ 0205B2FC 0240a0e1
    mov      r6, r0                   @ 0205B300 0060a0e1
    mov      r1, #0                   @ 0205B304 0010a0e3
    mov      r2, #0xc                 @ 0205B308 0c20a0e3
    bl       sub_02007F88             @ 0205B30C 1db3feeb
    mov      r0, r6                   @ 0205B310 0600a0e1
    mov      r1, r5                   @ 0205B314 0510a0e1
    mov      r2, r4                   @ 0205B318 0420a0e1
    bl       thunk_0205AA74           @ 0205B31C d4fdffeb
    mov      r0, r6                   @ 0205B320 0600a0e1
    mov      r1, #2                   @ 0205B324 0210a0e3
    bl       sub_0205AB6C             @ 0205B328 0ffeffeb
    pop      {r4, r5, r6, pc}         @ 0205B32C 7080bde8

@ ======================================================================
@ sub_0205B330  [arm]  addr=0x0205B330 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, thunk_0205B064, thunk_0205AA7C, sub_0205AB6C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B330:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B330 38402de9
    mov      r4, r1                   @ 0205B334 0140a0e1
    mov      r5, r0                   @ 0205B338 0050a0e1
    mov      r0, r4                   @ 0205B33C 0400a0e1
    mov      r1, #0                   @ 0205B340 0010a0e3
    mov      r2, #0xc                 @ 0205B344 0c20a0e3
    bl       sub_02007F88             @ 0205B348 0eb3feeb
    mov      r0, r5                   @ 0205B34C 0500a0e1
    bl       thunk_0205B064           @ 0205B350 43ffffeb
    cmp      r0, #0                   @ 0205B354 000050e3
    addeq    r0, r5, #4               @ 0205B358 04008502
    ldmeq    r0, {r0, r1, r2}         @ 0205B35C 07009008
    stmeq    r4, {r0, r1, r2}         @ 0205B360 07008408
    popeq    {r3, r4, r5, pc}         @ 0205B364 3880bd08
    ldr      r1, [r5, #0x1c]          @ 0205B368 1c1095e5
    mov      r0, r4                   @ 0205B36C 0400a0e1
    bl       thunk_0205AA7C           @ 0205B370 c1fdffeb
    mov      r0, r4                   @ 0205B374 0400a0e1
    mov      r1, #3                   @ 0205B378 0310a0e3
    bl       sub_0205AB6C             @ 0205B37C fafdffeb
    pop      {r3, r4, r5, pc}         @ 0205B380 3880bde8

@ ======================================================================
@ sub_0205B384  [arm]  addr=0x0205B384 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, thunk_0205AA7C, sub_0205AB6C
@   - Called from 5 known site(s)
@ ======================================================================
sub_0205B384:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B384 38402de9
    mov      r4, r1                   @ 0205B388 0140a0e1
    mov      r5, r0                   @ 0205B38C 0050a0e1
    mov      r1, #0                   @ 0205B390 0010a0e3
    mov      r2, #0xc                 @ 0205B394 0c20a0e3
    bl       sub_02007F88             @ 0205B398 fab2feeb
    mov      r0, r5                   @ 0205B39C 0500a0e1
    mov      r1, r4                   @ 0205B3A0 0410a0e1
    bl       thunk_0205AA7C           @ 0205B3A4 b4fdffeb
    mov      r0, r5                   @ 0205B3A8 0500a0e1
    mov      r1, #3                   @ 0205B3AC 0310a0e3
    bl       sub_0205AB6C             @ 0205B3B0 edfdffeb
    pop      {r3, r4, r5, pc}         @ 0205B3B4 3880bde8

@ ======================================================================
@ sub_0205B3B8  [arm]  addr=0x0205B3B8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205B3B8:
    .arm
    mov      r3, r0                   @ 0205B3B8 0030a0e1
    mov      r0, r1                   @ 0205B3BC 0100a0e1
    ldr      r1, [r3, #0x24]          @ 0205B3C0 241093e5
    ldr      ip, [pc]                 @ 0205B3C4 00c09fe5 | func pointer
    bx       ip                       @ 0205B3C8 1cff2fe1
    .word    0x0205AE10          @ 0205B3CC | func pointer -> format_0205AE10

@ ======================================================================
@ sub_0205B3D0  [arm]  addr=0x0205B3D0 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, thunk_0205AA3C, sub_0205AA00, thunk_0205AA20, sub_0205AA28
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B3D0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205B3D0 f8402de9
    mov      r4, r1                   @ 0205B3D4 0140a0e1
    mov      r7, r0                   @ 0205B3D8 0070a0e1
    bl       sub_0205AA98             @ 0205B3DC adfdffeb
    mov      r5, r0                   @ 0205B3E0 0050a0e1
    mov      r0, r4                   @ 0205B3E4 0400a0e1
    bl       sub_0205AA98             @ 0205B3E8 aafdffeb
    cmp      r5, r0                   @ 0205B3EC 000055e1
    movne    r0, #0                   @ 0205B3F0 0000a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0205B3F4 f880bd18
    cmp      r5, #3                   @ 0205B3F8 030055e3
    bne      loc_0205B424             @ 0205B3FC 0800001a
    mov      r0, r7                   @ 0205B400 0700a0e1
    bl       thunk_0205AA3C           @ 0205B404 8cfdffeb
    mov      r5, r0                   @ 0205B408 0050a0e1
    mov      r0, r4                   @ 0205B40C 0400a0e1
    bl       thunk_0205AA3C           @ 0205B410 89fdffeb
    cmp      r5, r0                   @ 0205B414 000055e1
    moveq    r0, #1                   @ 0205B418 0100a003
    movne    r0, #0                   @ 0205B41C 0000a013
    pop      {r3, r4, r5, r6, r7, pc} @ 0205B420 f880bde8
loc_0205B424:
    cmp      r5, #1                   @ 0205B424 010055e3
    bne      loc_0205B478             @ 0205B428 1200001a
    mov      r0, r7                   @ 0205B42C 0700a0e1
    bl       sub_0205AA00             @ 0205B430 72fdffeb
    mov      r5, r0                   @ 0205B434 0050a0e1
    mov      r6, r1                   @ 0205B438 0160a0e1
    mov      r0, r4                   @ 0205B43C 0400a0e1
    bl       sub_0205AA00             @ 0205B440 6efdffeb
    cmp      r6, r1                   @ 0205B444 010056e1
    cmpeq    r5, r0                   @ 0205B448 00005501
    bne      loc_0205B470             @ 0205B44C 0700001a
    mov      r0, r7                   @ 0205B450 0700a0e1
    bl       thunk_0205AA20           @ 0205B454 71fdffeb
    mov      r5, r0                   @ 0205B458 0050a0e1
    mov      r0, r4                   @ 0205B45C 0400a0e1
    bl       thunk_0205AA20           @ 0205B460 6efdffeb
    .thumb
loc_0205B464:
    movs     r0, r0                   @ 0205B464 0000
    b        loc_0205B714             @ 0205B466 55e1
    .word    0x03A00001          @ 0205B468
    .word    0x08BD80F8          @ 0205B46C
    .arm
loc_0205B470:
    mov      r0, #0                   @ 0205B470 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205B474 f880bde8
loc_0205B478:
    cmp      r5, #2                   @ 0205B478 020055e3
    bne      loc_0205B4AC             @ 0205B47C 0a00001a
    mov      r0, r7                   @ 0205B480 0700a0e1
    bl       sub_0205AA28             @ 0205B484 67fdffeb
    mov      r5, r0                   @ 0205B488 0050a0e1
    mov      r6, r1                   @ 0205B48C 0160a0e1
    mov      r0, r4                   @ 0205B490 0400a0e1
    bl       sub_0205AA28             @ 0205B494 63fdffeb
    cmp      r6, r1                   @ 0205B498 010056e1
    cmpeq    r5, r0                   @ 0205B49C 00005501
    moveq    r0, #1                   @ 0205B4A0 0100a003
    movne    r0, #0                   @ 0205B4A4 0000a013
    pop      {r3, r4, r5, r6, r7, pc} @ 0205B4A8 f880bde8
loc_0205B4AC:
    mov      r0, #0                   @ 0205B4AC 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205B4B0 f880bde8

@ ======================================================================
@ sub_0205B4B4  [arm]  addr=0x0205B4B4 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205AA98, sub_0205AAA8, sub_0205AA28, sub_0205AD84, format_0205AE10
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B4B4:
    .arm
    push     {r4, r5, lr}             @ 0205B4B4 30402de9
    sub      sp, sp, #0x24            @ 0205B4B8 24d04de2
    mov      r4, r1                   @ 0205B4BC 0140a0e1
    mov      r5, r0                   @ 0205B4C0 0050a0e1
    mov      r0, r4                   @ 0205B4C4 0400a0e1
    bl       sub_0205AA98             @ 0205B4C8 72fdffeb
    cmp      r0, #3                   @ 0205B4CC 030050e3
    mov      r0, r4                   @ 0205B4D0 0400a0e1
    bne      loc_0205B4E4             @ 0205B4D4 0200001a
    bl       sub_0205AAA8             @ 0205B4D8 72fdffeb
    add      sp, sp, #0x24            @ 0205B4DC 24d08de2
    pop      {r4, r5, pc}             @ 0205B4E0 3080bde8
loc_0205B4E4:
    bl       sub_0205AA98             @ 0205B4E4 6bfdffeb
    cmp      r0, #2                   @ 0205B4E8 020050e3
    mov      r0, r4                   @ 0205B4EC 0400a0e1
    bne      loc_0205B514             @ 0205B4F0 0700001a
    bl       sub_0205AA28             @ 0205B4F4 4bfdffeb
    mov      r3, r0                   @ 0205B4F8 0030a0e1
    mov      r2, r1                   @ 0205B4FC 0120a0e1
    add      r0, sp, #0x15            @ 0205B500 15008de2
    mov      r1, r3                   @ 0205B504 0310a0e1
    bl       sub_0205AD84             @ 0205B508 1dfeffeb
    add      sp, sp, #0x24            @ 0205B50C 24d08de2
    pop      {r4, r5, pc}             @ 0205B510 3080bde8
loc_0205B514:
    bl       sub_0205AA98             @ 0205B514 5ffdffeb
    cmp      r0, #1                   @ 0205B518 010050e3
    addne    sp, sp, #0x24            @ 0205B51C 24d08d12
    popne    {r4, r5, pc}             @ 0205B520 3080bd18
    ldr      r1, [r5, #0x24]          @ 0205B524 241095e5
    add      r2, sp, #0               @ 0205B528 00208de2
    mov      r0, r4                   @ 0205B52C 0400a0e1
    bl       format_0205AE10          @ 0205B530 36feffeb
    add      sp, sp, #0x24            @ 0205B534 24d08de2
    pop      {r4, r5, pc}             @ 0205B538 3080bde8

@ ======================================================================
@ sub_0205B53C  [arm]  addr=0x0205B53C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205B4B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205B53C:
    .arm
    push     {r4, lr}                 @ 0205B53C 10402de9
    mov      r4, r0                   @ 0205B540 0040a0e1
    add      r1, r4, #4               @ 0205B544 041084e2
    bl       sub_0205B4B4             @ 0205B548 d9ffffeb
    mov      r0, r4                   @ 0205B54C 0400a0e1
    add      r1, r4, #0x10            @ 0205B550 101084e2
    bl       sub_0205B4B4             @ 0205B554 d6ffffeb
    pop      {r4, pc}                 @ 0205B558 1080bde8

@ ======================================================================
@ thunk_0205B55C  [arm]  addr=0x0205B55C size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0205B55C:
    .arm
    ldr      r1, [pc, #4]             @ 0205B55C 04109fe5 | ptr 0x02150180
    str      r0, [r1]                 @ 0205B560 000081e5
    bx       lr                       @ 0205B564 1eff2fe1
    .word    0x02150180          @ 0205B568
    .word    0xE59F0004          @ 0205B56C
    .word    0xE5900000          @ 0205B570
    .word    0xE12FFF1E          @ 0205B574
    .word    0x02150180          @ 0205B578

@ ======================================================================
@ wifi_net_0205B57C  [arm]  addr=0x0205B57C size=0x114  category=wifi_net (inferred)
@   - Contains a loop
@   - Calls: sub_02007F88, wifi_net_0205B948, sub_0205B690
@   - Called from 3 known site(s)
@ ======================================================================
wifi_net_0205B57C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0205B57C f0412de9
    ldr      r6, [pc, #0xfc]          @ 0205B580 fc609fe5
    mov      r5, r0                   @ 0205B584 0050a0e1
    ldr      r0, [r6, #4]             @ 0205B588 040096e5
    mov      r4, r1                   @ 0205B58C 0140a0e1
    cmp      r0, #0                   @ 0205B590 000050e3
    ldr      r2, [r5, #0x40]          @ 0205B594 402095e5
    movne    r0, #2                   @ 0205B598 0200a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0205B59C f081bd18
    ldr      r7, [pc, #0xe0]          @ 0205B5A0 e0709fe5
    mov      r8, #0                   @ 0205B5A4 0080a0e3
    mov      r0, r8                   @ 0205B5A8 0800a0e1
    mov      r1, r7                   @ 0205B5AC 0710a0e1
    blx      r2                       @ 0205B5B0 32ff2fe1
    str      r0, [r6, #4]             @ 0205B5B4 040086e5
    cmp      r0, #0                   @ 0205B5B8 000050e3
    moveq    r0, #2                   @ 0205B5BC 0200a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0205B5C0 f081bd08
    mov      r1, r8                   @ 0205B5C4 0810a0e1
    mov      r2, r7                   @ 0205B5C8 0720a0e1
    bl       sub_02007F88             @ 0205B5CC 6db2feeb
    ldr      r0, [r6, #4]             @ 0205B5D0 040096e5
    mov      r1, r8                   @ 0205B5D4 0810a0e1
    add      r0, r0, #0x1000          @ 0205B5D8 010a80e2
    str      r4, [r0, #0x314]         @ 0205B5DC 144380e5
    str      r8, [r6, #8]             @ 0205B5E0 088086e5
    ldr      r0, [r6, #4]             @ 0205B5E4 040096e5
    mov      r2, #0x1c4               @ 0205B5E8 712fa0e3
    add      r0, r0, #8               @ 0205B5EC 080080e2
    add      r0, r0, #0x1000          @ 0205B5F0 010a80e2
    bl       sub_02007F88             @ 0205B5F4 63b2feeb
    ldr      r0, [r6, #4]             @ 0205B5F8 040096e5
    ldr      r1, [pc, #0x88]          @ 0205B5FC 88109fe5
    add      r0, r0, #0x1000          @ 0205B600 010a80e2
    str      r1, [r0, #8]             @ 0205B604 081080e5
    ldr      r7, [r6, #4]             @ 0205B608 047096e5
    mov      r4, #4                   @ 0205B60C 0440a0e3
    add      r0, r7, #0x1cc           @ 0205B610 730f87e2
    add      r6, r0, #0x1000          @ 0205B614 016a80e2
loc_0205B618:
    ldm      r5!, {r0, r1, r2, r3}    @ 0205B618 0f00b5e8
    stm      r6!, {r0, r1, r2, r3}    @ 0205B61C 0f00a6e8
    subs     r4, r4, #1               @ 0205B620 014054e2
    bne      loc_0205B618             @ 0205B624 fbffff1a
    ldm      r5, {r0, r1}             @ 0205B628 030095e8
    stm      r6, {r0, r1}             @ 0205B62C 030086e8
    add      r0, r7, #0x1100          @ 0205B630 110c87e2
    mov      r4, #0                   @ 0205B634 0040a0e3
    strh     r4, [r0, #0xfe]          @ 0205B638 be4fc0e1
    ldr      r5, [pc, #0x40]          @ 0205B63C 40509fe5
    mov      r0, #1                   @ 0205B640 0100a0e3
    ldr      r1, [r5, #4]             @ 0205B644 041095e5
    add      r1, r1, #0x1000          @ 0205B648 011a81e2
    strb     r4, [r1, #0x20b]         @ 0205B64C 0b42c1e5
    bl       wifi_net_0205B948        @ 0205B650 bc0000eb
    ldr      r1, [r5, #4]             @ 0205B654 041095e5
    add      r1, r1, #0x1000          @ 0205B658 011a81e2
    str      r0, [r1, #4]             @ 0205B65C 040081e5
    ldr      r0, [r5, #4]             @ 0205B660 040095e5
    add      r0, r0, #0x1000          @ 0205B664 010a80e2
    ldr      r0, [r0, #4]             @ 0205B668 040090e5
    cmp      r0, #0                   @ 0205B66C 000050e3
    popne    {r4, r5, r6, r7, r8, pc} @ 0205B670 f081bd18
    str      r4, [r5]                 @ 0205B674 004085e5
    bl       sub_0205B690             @ 0205B678 040000eb
    mov      r0, r4                   @ 0205B67C 0400a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 0205B680 f081bde8
    .word    0x0216716C          @ 0205B684
    .word    0x000013F4          @ 0205B688
    .word    0x00004E84          @ 0205B68C

@ ======================================================================
@ sub_0205B690  [arm]  addr=0x0205B690 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E68, sub_02005698
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B690:
    .arm
    push     {r4, lr}                 @ 0205B690 10402de9
    sub      sp, sp, #8               @ 0205B694 08d04de2
    ldr      r4, [pc, #0x90]          @ 0205B698 90409fe5
    ldr      r0, [r4, #4]             @ 0205B69C 040094e5
    add      r0, r0, #0x3d8           @ 0205B6A0 f60f80e2
    add      r0, r0, #0x1000          @ 0205B6A4 010a80e2
    bl       sub_02005E68             @ 0205B6A8 eea9feeb
    ldr      r0, [r4, #4]             @ 0205B6AC 040094e5
    mov      r1, #0                   @ 0205B6B0 0010a0e3
    add      r0, r0, #0x1000          @ 0205B6B4 010a80e2
    str      r1, [r0, #0x3f0]         @ 0205B6B8 f01380e5
    ldr      r1, [r4, #4]             @ 0205B6BC 041094e5
    add      r0, r1, #0x1000          @ 0205B6C0 010a81e2
    ldr      r0, [r0, #0x384]         @ 0205B6C4 840390e5
    cmp      r0, #0                   @ 0205B6C8 000050e3
    beq      loc_0205B6E8             @ 0205B6CC 0500000a
    add      r0, r1, #0x318           @ 0205B6D0 c60f81e2
    add      r0, r0, #0x1000          @ 0205B6D4 010a80e2
    bl       sub_02005698             @ 0205B6D8 eea7feeb
    cmp      r0, #0                   @ 0205B6DC 000050e3
    addeq    sp, sp, #8               @ 0205B6E0 08d08d02
    popeq    {r4, pc}                 @ 0205B6E4 1080bd08
loc_0205B6E8:
    ldr      r4, [pc, #0x40]          @ 0205B6E8 40409fe5
    mov      r0, #0x1000              @ 0205B6EC 010aa0e3
    ldr      ip, [r4, #4]             @ 0205B6F0 04c094e5
    mov      r3, #0x10                @ 0205B6F4 1030a0e3
    str      r0, [sp]                 @ 0205B6F8 00008de5
    add      r0, ip, #0x318           @ 0205B6FC c60f8ce2
    ldr      r1, [pc, #0x2c]          @ 0205B700 2c109fe5 | func pointer
    ldr      r2, [pc, #0x2c]          @ 0205B704 2c209fe5
    str      r3, [sp, #4]             @ 0205B708 04308de5
    add      r0, r0, #0x1000          @ 0205B70C 010a80e2
    add      r3, ip, #0x1000          @ 0205B710 013a8ce2
    .thumb
loc_0205B714:
    adr      r7, #0xb0                @ 0205B714 2ca7
    .hword   0xEBFE              @ 0205B716
    .word    0xE5940004          @ 0205B718
    .word    0xE2800FC6          @ 0205B71C
    .word    0xE2800A01          @ 0205B720
    .word    0xEBFEA80E          @ 0205B724
    .word    0xE28DD008          @ 0205B728
    .word    0xE8BD8010          @ 0205B72C
    .word    0x0216716C          @ 0205B730
    .word    0x0205BA50          @ 0205B734 | func pointer -> sub_0205BA50
    .word    0x02167170          @ 0205B738

@ ======================================================================
@ sub_0205B73C  [arm]  addr=0x0205B73C size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, thunk_02005EDC, sub_0205CE68, sub_02005698, sub_0200565C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205B73C:
    .arm
    push     {r4, lr}                 @ 0205B73C 10402de9
    ldr      r4, [pc, #0x8c]          @ 0205B740 8c409fe5
    ldr      r0, [r4, #4]             @ 0205B744 040094e5
    cmp      r0, #0                   @ 0205B748 000050e3
    popeq    {r4, pc}                 @ 0205B74C 1080bd08
    add      r0, r0, #0x3d8           @ 0205B750 f60f80e2
    add      r0, r0, #0x1000          @ 0205B754 010a80e2
    bl       sub_02005E8C             @ 0205B758 cba9feeb
    ldr      r0, [r4, #4]             @ 0205B75C 040094e5
    mov      r1, #1                   @ 0205B760 0110a0e3
    add      r0, r0, #0x1000          @ 0205B764 010a80e2
    str      r1, [r0, #0x3f0]         @ 0205B768 f01380e5
    ldr      r0, [r4, #4]             @ 0205B76C 040094e5
    add      r0, r0, #0x3d8           @ 0205B770 f60f80e2
    add      r0, r0, #0x1000          @ 0205B774 010a80e2
    bl       thunk_02005EDC           @ 0205B778 d7a9feeb
    ldr      r0, [r4, #4]             @ 0205B77C 040094e5
    add      r0, r0, #0x1000          @ 0205B780 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205B784 140390e5
    cmp      r0, #0                   @ 0205B788 000050e3
    beq      loc_0205B794             @ 0205B78C 0000000a
    bl       sub_0205CE68             @ 0205B790 b40500eb
loc_0205B794:
    ldr      r4, [pc, #0x38]          @ 0205B794 38409fe5
    ldr      r1, [r4, #4]             @ 0205B798 041094e5
    add      r0, r1, #0x1000          @ 0205B79C 010a81e2
    ldr      r0, [r0, #0x384]         @ 0205B7A0 840390e5
    cmp      r0, #0                   @ 0205B7A4 000050e3
    popeq    {r4, pc}                 @ 0205B7A8 1080bd08
    add      r0, r1, #0x318           @ 0205B7AC c60f81e2
    add      r0, r0, #0x1000          @ 0205B7B0 010a80e2
    bl       sub_02005698             @ 0205B7B4 b7a7feeb
    cmp      r0, #0                   @ 0205B7B8 000050e3
    popne    {r4, pc}                 @ 0205B7BC 1080bd18
    ldr      r0, [r4, #4]             @ 0205B7C0 040094e5
    add      r0, r0, #0x318           @ 0205B7C4 c60f80e2
    add      r0, r0, #0x1000          @ 0205B7C8 010a80e2
    bl       sub_0200565C             @ 0205B7CC a2a7feeb
    pop      {r4, pc}                 @ 0205B7D0 1080bde8
    .word    0x0216716C          @ 0205B7D4

@ ======================================================================
@ sub_0205B7D8  [arm]  addr=0x0205B7D8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205D388
@   - Called from 4 known site(s)
@ ======================================================================
sub_0205B7D8:
    .arm
    push     {r4, r5, r6, lr}         @ 0205B7D8 70402de9
    ldr      r0, [pc, #0x40]          @ 0205B7DC 40009fe5
    ldr      r0, [r0, #4]             @ 0205B7E0 040090e5
    cmp      r0, #0                   @ 0205B7E4 000050e3
    popeq    {r4, r5, r6, pc}         @ 0205B7E8 7080bd08
    add      r1, r0, #0x1000          @ 0205B7EC 011a80e2
    ldr      r0, [r1, #0x314]         @ 0205B7F0 140391e5
    ldr      r6, [r1, #0x210]         @ 0205B7F4 106291e5
    cmp      r0, #0                   @ 0205B7F8 000050e3
    beq      loc_0205B804             @ 0205B7FC 0000000a
    bl       sub_0205D388             @ 0205B800 e00600eb
loc_0205B804:
    ldr      r4, [pc, #0x18]          @ 0205B804 18409fe5
    mov      r5, #0                   @ 0205B808 0050a0e3
    ldr      r1, [r4, #4]             @ 0205B80C 041094e5
    mov      r0, r5                   @ 0205B810 0500a0e1
    mov      r2, r5                   @ 0205B814 0520a0e1
    blx      r6                       @ 0205B818 36ff2fe1
    str      r5, [r4, #4]             @ 0205B81C 045084e5
    pop      {r4, r5, r6, pc}         @ 0205B820 7080bde8
    .word    0x0216716C          @ 0205B824

@ ======================================================================
@ sub_0205B828  [arm]  addr=0x0205B828 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005698, sub_0200565C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B828:
    .arm
    push     {r4, lr}                 @ 0205B828 10402de9
    ldr      r4, [pc, #0x38]          @ 0205B82C 38409fe5
    ldr      r1, [r4, #4]             @ 0205B830 041094e5
    add      r0, r1, #0x1000          @ 0205B834 010a81e2
    ldr      r0, [r0, #0x384]         @ 0205B838 840390e5
    cmp      r0, #0                   @ 0205B83C 000050e3
    popeq    {r4, pc}                 @ 0205B840 1080bd08
    add      r0, r1, #0x318           @ 0205B844 c60f81e2
    add      r0, r0, #0x1000          @ 0205B848 010a80e2
    bl       sub_02005698             @ 0205B84C 91a7feeb
    cmp      r0, #0                   @ 0205B850 000050e3
    popne    {r4, pc}                 @ 0205B854 1080bd18
    ldr      r0, [r4, #4]             @ 0205B858 040094e5
    add      r0, r0, #0x318           @ 0205B85C c60f80e2
    add      r0, r0, #0x1000          @ 0205B860 010a80e2
    bl       sub_0200565C             @ 0205B864 7ca7feeb
    pop      {r4, pc}                 @ 0205B868 1080bde8
    .word    0x0216716C          @ 0205B86C

@ ======================================================================
@ sub_0205B870  [arm]  addr=0x0205B870 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, thunk_02005EDC
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205B870:
    .arm
    push     {r4, lr}                 @ 0205B870 10402de9
    ldr      r4, [pc, #0x38]          @ 0205B874 38409fe5
    ldr      r0, [r4, #4]             @ 0205B878 040094e5
    cmp      r0, #0                   @ 0205B87C 000050e3
    moveq    r0, #0x16                @ 0205B880 1600a003
    popeq    {r4, pc}                 @ 0205B884 1080bd08
    add      r0, r0, #0x3d8           @ 0205B888 f60f80e2
    add      r0, r0, #0x1000          @ 0205B88C 010a80e2
    bl       sub_02005E8C             @ 0205B890 7da9feeb
    ldr      r1, [r4, #4]             @ 0205B894 041094e5
    add      r0, r1, #0x3d8           @ 0205B898 f60f81e2
    add      r1, r1, #0x1000          @ 0205B89C 011a81e2
    add      r0, r0, #0x1000          @ 0205B8A0 010a80e2
    ldr      r4, [r1, #4]             @ 0205B8A4 044091e5
    bl       thunk_02005EDC           @ 0205B8A8 8ba9feeb
    mov      r0, r4                   @ 0205B8AC 0400a0e1
    pop      {r4, pc}                 @ 0205B8B0 1080bde8
    .word    0x0216716C          @ 0205B8B4

@ ======================================================================
@ sub_0205B8B8  [arm]  addr=0x0205B8B8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007F88, sub_02008100, sub_0205B914, sub_0205B91C
@   - Called from 3 known site(s)
@ ======================================================================
sub_0205B8B8:
    .arm
    push     {r4, lr}                 @ 0205B8B8 10402de9
    ldr      r1, [pc, #0x70]          @ 0205B8BC 70109fe5
    mov      r4, r0                   @ 0205B8C0 0040a0e1
    ldr      r1, [r1, #4]             @ 0205B8C4 041091e5
    cmp      r1, #0                   @ 0205B8C8 000051e3
    bne      loc_0205B8DC             @ 0205B8CC 0200001a
    mov      r1, #0                   @ 0205B8D0 0010a0e3
    mov      r2, #0x1c4               @ 0205B8D4 712fa0e3
    bl       sub_02007F88             @ 0205B8D8 aab1feeb
loc_0205B8DC:
    ldr      r0, [pc, #0x50]          @ 0205B8DC 50009fe5
    mov      r1, r4                   @ 0205B8E0 0410a0e1
    ldr      r0, [r0, #4]             @ 0205B8E4 040090e5
    mov      r2, #0x1c4               @ 0205B8E8 712fa0e3
    add      r0, r0, #8               @ 0205B8EC 080080e2
    add      r0, r0, #0x1000          @ 0205B8F0 010a80e2
    bl       sub_02008100             @ 0205B8F4 01b2feeb
    ldr      r1, [r4]                 @ 0205B8F8 001094e5
    ldr      r0, [pc, #0x34]          @ 0205B8FC 34009fe5
    cmp      r1, r0                   @ 0205B900 000051e1
    blt      sub_0205B914             @ 0205B904 020000ba
    ldr      r0, [pc, #0x2c]          @ 0205B908 2c009fe5
    cmp      r1, r0                   @ 0205B90C 000051e1
    blt      sub_0205B91C             @ 0205B910 010000ba

@ ======================================================================
@ sub_0205B914  [arm]  addr=0x0205B914 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B914:
    .arm
    ldr      r0, [pc, #0x24]          @ 0205B914 24009fe5
    str      r0, [r4]                 @ 0205B918 000084e5

@ ======================================================================
@ sub_0205B91C  [arm]  addr=0x0205B91C size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205B91C:
    .arm
    ldr      r1, [r4]                 @ 0205B91C 001094e5
    ldr      r0, [pc, #0x1c]          @ 0205B920 1c009fe5
    cmp      r1, r0                   @ 0205B924 000051e1
    rsbge    r0, r1, #0               @ 0205B928 000061a2
    strge    r0, [r4]                 @ 0205B92C 000084a5
    pop      {r4, pc}                 @ 0205B930 1080bde8
    .word    0x0216716C          @ 0205B934
    .word    0x00004E20          @ 0205B938
    .word    0x00007530          @ 0205B93C
    .word    0x00005206          @ 0205B940
    .word    0x00004E84          @ 0205B944

@ ======================================================================
@ wifi_net_0205B948  [arm]  addr=0x0205B948 size=0x108  category=wifi_net
@   - References strings: "https://nas.nintendowifi.net/ac"
@   - Calls: sub_0201EB5C, wifi_net_0205CC00, sub_0205F704, sub_0205C128, sub_0205CD10, thunk_0200592C, sub_0205CDAC
@   - Called from 2 known site(s)
@ ======================================================================
wifi_net_0205B948:
    .arm
    push     {r3, r4, r5, lr}         @ 0205B948 38402de9
    ldr      r5, [pc, #0xe4]          @ 0205B94C e4509fe5 | ptr 0x02150180
    mov      r4, r0                   @ 0205B950 0040a0e1
    ldr      r0, [r5]                 @ 0205B954 000095e5
    ldr      r1, [pc, #0xdc]          @ 0205B958 dc109fe5 | string "https://nas.nintendowifi.net/ac"
    bl       sub_0201EB5C             @ 0205B95C 7e0cffeb
    cmp      r0, #0                   @ 0205B960 000050e3
    movne    r0, #1                   @ 0205B964 0100a013
    strne    r0, [r5, #0x14]          @ 0205B968 14008515
    ldr      r0, [pc, #0xcc]          @ 0205B96C cc009fe5
    ldr      r2, [pc, #0xc0]          @ 0205B970 c0209fe5 | ptr 0x02150180
    ldr      r0, [r0, #4]             @ 0205B974 040090e5
    ldr      r1, [pc, #0xc4]          @ 0205B978 c4109fe5 | ptr 0x02150180
    add      r0, r0, #0x1000          @ 0205B97C 010a80e2
    ldr      r3, [r0, #0x20c]         @ 0205B980 0c3290e5
    str      r3, [r2, #0xc]           @ 0205B984 0c3082e5
    ldr      r3, [r0, #0x210]         @ 0205B988 103290e5
    str      r3, [r2, #0x10]          @ 0205B98C 103082e5
    ldr      r0, [r0, #0x314]         @ 0205B990 140390e5
    bl       wifi_net_0205CC00        @ 0205B994 990400eb
    cmp      r0, #0                   @ 0205B998 000050e3
    movne    r0, #4                   @ 0205B99C 0400a013
    popne    {r3, r4, r5, pc}         @ 0205B9A0 3880bd18
    cmp      r4, #1                   @ 0205B9A4 010054e3
    bne      loc_0205B9B4             @ 0205B9A8 0100001a
    ldr      r0, [pc, #0x94]          @ 0205B9AC 94009fe5
    bl       sub_0205F704             @ 0205B9B0 530f00eb
loc_0205B9B4:
    ldr      r4, [pc, #0x84]          @ 0205B9B4 84409fe5
    ldr      r1, [r4, #4]             @ 0205B9B8 041094e5
    add      r0, r1, #0x1000          @ 0205B9BC 010a81e2
    add      r2, r1, #0x1cc           @ 0205B9C0 732f81e2
    ldr      r0, [r0, #0x314]         @ 0205B9C4 140390e5
    add      r1, r1, #0x1200          @ 0205B9C8 121c81e2
    add      r2, r2, #0x1000          @ 0205B9CC 012a82e2
    bl       sub_0205C128             @ 0205B9D0 d40100eb
    ldr      r1, [r4, #4]             @ 0205B9D4 041094e5
    add      r1, r1, #0x1000          @ 0205B9D8 011a81e2
    str      r0, [r1, #4]             @ 0205B9DC 040081e5
    ldr      r0, [r4, #4]             @ 0205B9E0 040094e5
    add      r0, r0, #0x1000          @ 0205B9E4 010a80e2
    ldr      r1, [r0, #4]             @ 0205B9E8 041090e5
    cmp      r1, #0                   @ 0205B9EC 000051e3
    movne    r0, #4                   @ 0205B9F0 0400a013
    popne    {r3, r4, r5, pc}         @ 0205B9F4 3880bd18
    ldr      r0, [r0, #0x314]         @ 0205B9F8 140390e5
    bl       sub_0205CD10             @ 0205B9FC c30400eb
    cmp      r0, #0                   @ 0205BA00 000050e3
    movne    r0, #4                   @ 0205BA04 0400a013
    popne    {r3, r4, r5, pc}         @ 0205BA08 3880bd18
    ldr      r0, [pc, #0x38]          @ 0205BA0C 38009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 0205BA10 040090e5
    bl       thunk_0200592C           @ 0205BA14 c4a7feeb
    ldr      r1, [r4, #4]             @ 0205BA18 041094e5
    mov      r2, r0                   @ 0205BA1C 0020a0e1
    add      r0, r1, #0x1000          @ 0205BA20 010a81e2
    ldr      r0, [r0, #0x314]         @ 0205BA24 140390e5
    sub      r1, r2, #1               @ 0205BA28 011042e2
    bl       sub_0205CDAC             @ 0205BA2C de0400eb
    mov      r0, #0                   @ 0205BA30 0000a0e3
    pop      {r3, r4, r5, pc}         @ 0205BA34 3880bde8
    .word    0x02150180          @ 0205BA38
    .word    0x0215019C          @ 0205BA3C | ptr to string "https://nas.nintendowifi.net/ac"
    .word    0x0216716C          @ 0205BA40
    .word    0x02150180          @ 0205BA44
    .word    0x02167178          @ 0205BA48
    .word    0x0215C1E0          @ 0205BA4C

@ ======================================================================
@ sub_0205BA50  [arm]  addr=0x0205BA50 size=0xE8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005698, sub_0200565C, sub_0205C2DC, timer_0205BB38
@   - Called from 0 known site(s)
@ ======================================================================
sub_0205BA50:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0205BA50 f84f2de9
    mov      r8, #0                   @ 0205BA54 0080a0e3
loc_0205BA58:
    ldr      r0, [pc, #0x29c]         @ 0205BA58 9c029fe5
    ldr      r0, [r0, #4]             @ 0205BA5C 040090e5
    add      r0, r0, #0x1000          @ 0205BA60 010a80e2
    ldr      r1, [r0, #0x314]         @ 0205BA64 141390e5
    add      r0, r1, #0x1000          @ 0205BA68 010a81e2
    ldr      r0, [r0, #0xbe0]         @ 0205BA6C e00b90e5
    cmp      r0, #0                   @ 0205BA70 000050e3
    beq      loc_0205BAA8             @ 0205BA74 0b00000a
    add      r0, r1, #0x374           @ 0205BA78 dd0f81e2
    add      r0, r0, #0x1800          @ 0205BA7C 060b80e2
    bl       sub_02005698             @ 0205BA80 04a7feeb
    cmp      r0, #0                   @ 0205BA84 000050e3
    bne      loc_0205BAA8             @ 0205BA88 0600001a
    ldr      r0, [pc, #0x268]         @ 0205BA8C 68029fe5
    ldr      r0, [r0, #4]             @ 0205BA90 040090e5
    add      r0, r0, #0x1000          @ 0205BA94 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205BA98 140390e5
    add      r0, r0, #0x374           @ 0205BA9C dd0f80e2
    add      r0, r0, #0x1800          @ 0205BAA0 060b80e2
    bl       sub_0200565C             @ 0205BAA4 eca6feeb
loc_0205BAA8:
    ldr      r0, [pc, #0x24c]         @ 0205BAA8 4c029fe5
    ldr      r0, [r0, #4]             @ 0205BAAC 040090e5
    add      r0, r0, #0x1000          @ 0205BAB0 010a80e2
    ldr      r1, [r0, #0x314]         @ 0205BAB4 141390e5
    add      r1, r1, #0x1000          @ 0205BAB8 011a81e2
    ldr      r1, [r1, #0x20]          @ 0205BABC 201091e5
    cmp      r1, #8                   @ 0205BAC0 080051e3
    beq      loc_0205BB3C             @ 0205BAC4 1c00000a
    ldr      r1, [pc, #0x230]         @ 0205BAC8 30129fe5
    str      r1, [r0, #8]             @ 0205BACC 081080e5
    ldr      r0, [pc, #0x224]         @ 0205BAD0 24029fe5
    ldr      r0, [r0, #4]             @ 0205BAD4 040090e5
    add      r0, r0, #0x1000          @ 0205BAD8 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205BADC 140390e5
    add      r0, r0, #0x1000          @ 0205BAE0 010a80e2
    ldr      r0, [r0, #0x20]          @ 0205BAE4 200090e5
    cmp      r0, #7                   @ 0205BAE8 070050e3
    bne      loc_0205BAFC             @ 0205BAEC 0200001a
    mov      r0, #0x14                @ 0205BAF0 1400a0e3
    bl       sub_0205C2DC             @ 0205BAF4 f80100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BAF8 f88fbde8
loc_0205BAFC:
    cmp      r8, #2                   @ 0205BAFC 020058e3
    ble      timer_0205BB38           @ 0205BB00 0c0000da
    cmp      r0, #2                   @ 0205BB04 020050e3
    bne      loc_0205BB18             @ 0205BB08 0200001a
    mov      r0, #9                   @ 0205BB0C 0900a0e3
    bl       sub_0205C2DC             @ 0205BB10 f10100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB14 f88fbde8
loc_0205BB18:
    cmp      r0, #3                   @ 0205BB18 030050e3
    bne      loc_0205BB2C             @ 0205BB1C 0200001a
    mov      r0, #0xb                 @ 0205BB20 0b00a0e3
    bl       sub_0205C2DC             @ 0205BB24 ec0100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB28 f88fbde8
loc_0205BB2C:
    mov      r0, #0xd                 @ 0205BB2C 0d00a0e3
    bl       sub_0205C2DC             @ 0205BB30 e90100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB34 f88fbde8

@ ======================================================================
@ timer_0205BB38  [arm]  addr=0x0205BB38 size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0205BD0C, sub_0205C2DC, timer_0205BB78
@   - Called from 1 known site(s)
@ ======================================================================
timer_0205BB38:
    .arm
    b        timer_0205BB9C           @ 0205BB38 170000ea
loc_0205BB3C:
    bl       sub_0205BD0C             @ 0205BB3C 720000eb
    cmp      r0, #0x10                @ 0205BB40 100050e3
    beq      loc_0205BB64             @ 0205BB44 0600000a
    cmp      r0, #0x11                @ 0205BB48 110050e3
    beq      loc_0205BB84             @ 0205BB4C 0c00000a
    cmp      r0, #0x15                @ 0205BB50 150050e3
    bne      loc_0205BB8C             @ 0205BB54 0c00001a
    mov      r0, #0x15                @ 0205BB58 1500a0e3
    bl       sub_0205C2DC             @ 0205BB5C de0100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB60 f88fbde8
loc_0205BB64:
    cmp      r8, #2                   @ 0205BB64 020058e3
    ble      timer_0205BB78           @ 0205BB68 020000da
    mov      r0, #0x10                @ 0205BB6C 1000a0e3
    bl       sub_0205C2DC             @ 0205BB70 d90100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB74 f88fbde8

@ ======================================================================
@ timer_0205BB78  [arm]  addr=0x0205BB78 size=0x24  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0205C2DC, timer_0205BB9C
@   - Called from 1 known site(s)
@ ======================================================================
timer_0205BB78:
    .arm
    add      r8, r8, #1               @ 0205BB78 018088e2
    mov      fp, #0                   @ 0205BB7C 00b0a0e3
    b        loc_0205BBA4             @ 0205BB80 070000ea
loc_0205BB84:
    bl       sub_0205C2DC             @ 0205BB84 d40100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB88 f88fbde8
loc_0205BB8C:
    cmp      r8, #2                   @ 0205BB8C 020058e3
    blt      timer_0205BB9C           @ 0205BB90 010000ba
    bl       sub_0205C2DC             @ 0205BB94 d00100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BB98 f88fbde8

@ ======================================================================
@ timer_0205BB9C  [arm]  addr=0x0205BB9C size=0x54  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C, thunk_02023F00
@   - Called from 1 known site(s)
@ ======================================================================
timer_0205BB9C:
    .arm
    add      r8, r8, #1               @ 0205BB9C 018088e2
    mov      fp, #1                   @ 0205BBA0 01b0a0e3
loc_0205BBA4:
    bl       timer_02006A3C           @ 0205BBA4 a4abfeeb
    mov      sb, r0                   @ 0205BBA8 0090a0e1
    mov      sl, r1                   @ 0205BBAC 01a0a0e1
    bl       timer_02006A3C           @ 0205BBB0 a1abfeeb
    subs     r2, r0, sb               @ 0205BBB4 092050e0
    sbc      r0, r1, sl               @ 0205BBB8 0a00c1e0
    lsl      r1, r0, #6               @ 0205BBBC 0013a0e1
    ldr      r7, [pc, #0x13c]         @ 0205BBC0 3c719fe5
    orr      r1, r1, r2, lsr #26      @ 0205BBC4 221d81e1
    lsl      r0, r2, #6               @ 0205BBC8 0203a0e1
    mov      r3, #0                   @ 0205BBCC 0030a0e3
    mov      r2, r7                   @ 0205BBD0 0720a0e1
    bl       thunk_02023F00           @ 0205BBD4 c920ffeb
    ldr      r6, [pc, #0x128]         @ 0205BBD8 28619fe5
    cmp      r1, #0                   @ 0205BBDC 000051e3
    cmpeq    r0, r6                   @ 0205BBE0 06005001
    bhs      loc_0205BC80             @ 0205BBE4 2500002a
    ldr      r4, [pc, #0x10c]         @ 0205BBE8 0c419fe5
    mov      r5, #0                   @ 0205BBEC 0050a0e3

@ ======================================================================
@ sub_0205BBF0  [arm]  addr=0x0205BBF0 size=0x11C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, thunk_02005EDC, sub_0205C2DC, sub_02005934, timer_02006A3C, thunk_02023F00, sub_0205BBF0, sub_0205D388 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205BBF0:
    .arm
    ldr      r0, [r4, #4]             @ 0205BBF0 040094e5
    add      r0, r0, #0x3d8           @ 0205BBF4 f60f80e2
    add      r0, r0, #0x1000          @ 0205BBF8 010a80e2
    bl       sub_02005E8C             @ 0205BBFC a2a8feeb
    ldr      r2, [r4, #4]             @ 0205BC00 042094e5
    add      r0, r2, #0x1000          @ 0205BC04 010a82e2
    ldr      r1, [r0, #0x3f0]         @ 0205BC08 f01390e5
    cmp      r1, #1                   @ 0205BC0C 010051e3
    bne      loc_0205BC3C             @ 0205BC10 0900001a
    ldr      r2, [pc, #0xe4]          @ 0205BC14 e4209fe5
    ldr      r1, [pc, #0xdc]          @ 0205BC18 dc109fe5
    str      r2, [r0, #8]             @ 0205BC1C 082080e5
    ldr      r0, [r1, #4]             @ 0205BC20 040091e5
    add      r0, r0, #0x3d8           @ 0205BC24 f60f80e2
    add      r0, r0, #0x1000          @ 0205BC28 010a80e2
    bl       thunk_02005EDC           @ 0205BC2C aaa8feeb
    mov      r0, #0x14                @ 0205BC30 1400a0e3
    bl       sub_0205C2DC             @ 0205BC34 a80100eb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BC38 f88fbde8
loc_0205BC3C:
    add      r0, r2, #0x3d8           @ 0205BC3C f60f82e2
    add      r0, r0, #0x1000          @ 0205BC40 010a80e2
    bl       thunk_02005EDC           @ 0205BC44 a4a8feeb
    mov      r0, r6                   @ 0205BC48 0600a0e1
    bl       sub_02005934             @ 0205BC4C 38a7feeb
    bl       timer_02006A3C           @ 0205BC50 79abfeeb
    subs     r2, r0, sb               @ 0205BC54 092050e0
    sbc      r0, r1, sl               @ 0205BC58 0a00c1e0
    lsl      r1, r0, #6               @ 0205BC5C 0013a0e1
    orr      r1, r1, r2, lsr #26      @ 0205BC60 221d81e1
    lsl      r0, r2, #6               @ 0205BC64 0203a0e1
    mov      r2, r7                   @ 0205BC68 0720a0e1
    mov      r3, r5                   @ 0205BC6C 0530a0e1
    bl       thunk_02023F00           @ 0205BC70 a220ffeb
    cmp      r1, #0                   @ 0205BC74 000051e3
    cmpeq    r0, r6                   @ 0205BC78 06005001
    blo      sub_0205BBF0             @ 0205BC7C dbffff3a
loc_0205BC80:
    ldr      r4, [pc, #0x74]          @ 0205BC80 74409fe5
    ldr      r0, [r4, #4]             @ 0205BC84 040094e5
    add      r0, r0, #0x1000          @ 0205BC88 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205BC8C 140390e5
    bl       sub_0205D388             @ 0205BC90 bc0500eb
    ldr      r0, [r4, #4]             @ 0205BC94 040094e5
    add      r0, r0, #0x3d8           @ 0205BC98 f60f80e2
    add      r0, r0, #0x1000          @ 0205BC9C 010a80e2
    bl       sub_02005E8C             @ 0205BCA0 79a8feeb
    mov      r0, fp                   @ 0205BCA4 0b00a0e1
    bl       wifi_net_0205B948        @ 0205BCA8 26ffffeb
    ldr      r1, [r4, #4]             @ 0205BCAC 041094e5
    add      r1, r1, #0x1000          @ 0205BCB0 011a81e2
    str      r0, [r1, #4]             @ 0205BCB4 040081e5
    ldr      r2, [r4, #4]             @ 0205BCB8 042094e5
    add      r0, r2, #0x1000          @ 0205BCBC 010a82e2
    ldr      r1, [r0, #4]             @ 0205BCC0 041090e5
    cmp      r1, #0                   @ 0205BCC4 000051e3
    beq      loc_0205BCE8             @ 0205BCC8 0600000a
    ldr      r1, [pc, #0x2c]          @ 0205BCCC 2c109fe5
    str      r1, [r0, #8]             @ 0205BCD0 081080e5
    ldr      r0, [r4, #4]             @ 0205BCD4 040094e5
    add      r0, r0, #0x3d8           @ 0205BCD8 f60f80e2
    add      r0, r0, #0x1000          @ 0205BCDC 010a80e2
    bl       thunk_02005EDC           @ 0205BCE0 7da8feeb
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0205BCE4 f88fbde8
loc_0205BCE8:
    add      r0, r2, #0x3d8           @ 0205BCE8 f60f82e2
    add      r0, r0, #0x1000          @ 0205BCEC 010a80e2
    bl       thunk_02005EDC           @ 0205BCF0 79a8feeb
    b        loc_0205BA58             @ 0205BCF4 57ffffea
    .word    0xE8BD8FF8          @ 0205BCF8
    .word    0x0216716C          @ 0205BCFC
    .word    0x00004E84          @ 0205BD00
    .word    0x000082EA          @ 0205BD04
    .word    0x00001388          @ 0205BD08

@ ======================================================================
@ sub_0205BD0C  [arm]  addr=0x0205BD0C size=0x19C  category=unknown
@   - General logic (not yet identified)
@   - Calls: wifi_net_0205DB18, wifi_net_0205BEA8, sub_02060A44, sub_02060A94, sub_020609FC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205BD0C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0205BD0C f0412de9
    ldr      r4, [pc, #0x180]         @ 0205BD10 80419fe5
    mov      r6, #0                   @ 0205BD14 0060a0e3
    ldr      r0, [r4, #4]             @ 0205BD18 040094e5
    mov      r1, r6                   @ 0205BD1C 0610a0e1
    add      r2, r0, #0x1000          @ 0205BD20 012a80e2
    ldr      r0, [r2, #0x314]         @ 0205BD24 140392e5
    ldr      r7, [r2, #0x20c]         @ 0205BD28 0c7292e5
    ldr      r8, [r2, #0x210]         @ 0205BD2C 108292e5
    bl       wifi_net_0205DB18        @ 0205BD30 780700eb
    cmp      r0, #1                   @ 0205BD34 010050e3
    beq      loc_0205BD54             @ 0205BD38 0500000a
    ldr      r0, [r4, #4]             @ 0205BD3C 040094e5
    ldr      r1, [pc, #0x154]         @ 0205BD40 54119fe5
    add      r0, r0, #0x1000          @ 0205BD44 010a80e2
    str      r1, [r0, #8]             @ 0205BD48 081080e5
    mov      r0, #0xe                 @ 0205BD4C 0e00a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BD50 f081bde8
loc_0205BD54:
    bl       wifi_net_0205BEA8        @ 0205BD54 530000eb
    cmp      r0, #0                   @ 0205BD58 000050e3
    movne    r0, #0xe                 @ 0205BD5C 0e00a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0205BD60 f081bd18
    ldr      r0, [r4, #4]             @ 0205BD64 040094e5
    ldr      r5, [pc, #0x12c]         @ 0205BD68 2c519fe5
    add      r0, r0, #0x1000          @ 0205BD6C 010a80e2
    ldr      r1, [r0, #8]             @ 0205BD70 081090e5
    cmp      r1, r5                   @ 0205BD74 050051e1
    bge      loc_0205BDF4             @ 0205BD78 1d0000aa
    sub      r0, r5, #0x62            @ 0205BD7C 620045e2
    cmp      r1, r0                   @ 0205BD80 000051e1
    bne      loc_0205BDEC             @ 0205BD84 1800001a
    ldr      r1, [pc, #0x110]         @ 0205BD88 10119fe5
    mov      r0, r6                   @ 0205BD8C 0600a0e1
    blx      r7                       @ 0205BD90 37ff2fe1
    movs     r7, r0                   @ 0205BD94 0070b0e1
    ldreq    r1, [r4, #4]             @ 0205BD98 04109405
    moveq    r0, #2                   @ 0205BD9C 0200a003
    addeq    r1, r1, #0x1000          @ 0205BDA0 011a8102
    streq    r5, [r1, #8]             @ 0205BDA4 08508105
    popeq    {r4, r5, r6, r7, r8, pc} @ 0205BDA8 f081bd08
    add      r1, r7, #0x1f            @ 0205BDAC 1f1087e2
    ldr      r0, [pc, #0xec]          @ 0205BDB0 ec009fe5
    bic      r1, r1, #0x1f            @ 0205BDB4 1f10c1e3
    bl       sub_02060A44             @ 0205BDB8 211300eb
    cmp      r0, #1                   @ 0205BDBC 010050e3
    mov      r0, r6                   @ 0205BDC0 0600a0e1
    mov      r1, r7                   @ 0205BDC4 0710a0e1
    mov      r2, r6                   @ 0205BDC8 0620a0e1
    beq      loc_0205BDE8             @ 0205BDCC 0500000a
    blx      r8                       @ 0205BDD0 38ff2fe1
    ldr      r1, [r4, #4]             @ 0205BDD4 041094e5
    mov      r0, #0xf                 @ 0205BDD8 0f00a0e3
    add      r1, r1, #0x1000          @ 0205BDDC 011a81e2
    str      r5, [r1, #8]             @ 0205BDE0 085081e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BDE4 f081bde8
loc_0205BDE8:
    blx      r8                       @ 0205BDE8 38ff2fe1
loc_0205BDEC:
    mov      r0, #0x15                @ 0205BDEC 1500a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BDF0 f081bde8
loc_0205BDF4:
    add      r0, r5, #4               @ 0205BDF4 040085e2
    cmp      r1, r0                   @ 0205BDF8 000051e1
    beq      loc_0205BE10             @ 0205BDFC 0300000a
    add      r0, r5, #8               @ 0205BE00 080085e2
    cmp      r1, r0                   @ 0205BE04 000051e1
    beq      loc_0205BE30             @ 0205BE08 0800000a
    b        loc_0205BE90             @ 0205BE0C 1f0000ea
loc_0205BE10:
    ldr      r0, [pc, #0x8c]          @ 0205BE10 8c009fe5
    bl       sub_02060A94             @ 0205BE14 1e1300eb
    ldr      r0, [r4, #4]             @ 0205BE18 040094e5
    add      r1, r5, #4               @ 0205BE1C 041085e2
    add      r0, r0, #0x1000          @ 0205BE20 010a80e2
    str      r1, [r0, #8]             @ 0205BE24 081080e5
    mov      r0, #0x10                @ 0205BE28 1000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BE2C f081bde8
loc_0205BE30:
    mov      r0, r6                   @ 0205BE30 0600a0e1
    mov      r1, #0x700               @ 0205BE34 071ca0e3
    blx      r7                       @ 0205BE38 37ff2fe1
    movs     r7, r0                   @ 0205BE3C 0070b0e1
    bne      loc_0205BE5C             @ 0205BE40 0500001a
    ldr      r0, [r4, #4]             @ 0205BE44 040094e5
    add      r1, r5, #8               @ 0205BE48 081085e2
    add      r0, r0, #0x1000          @ 0205BE4C 010a80e2
    str      r1, [r0, #8]             @ 0205BE50 081080e5
    mov      r0, #0x11                @ 0205BE54 1100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BE58 f081bde8
loc_0205BE5C:
    add      r0, r7, #0x1f            @ 0205BE5C 1f0087e2
    bic      r0, r0, #0x1f            @ 0205BE60 1f00c0e3
    bl       sub_020609FC             @ 0205BE64 e41200eb
    mov      r0, r6                   @ 0205BE68 0600a0e1
    mov      r1, r7                   @ 0205BE6C 0710a0e1
    mov      r2, r6                   @ 0205BE70 0620a0e1
    blx      r8                       @ 0205BE74 38ff2fe1
    ldr      r0, [r4, #4]             @ 0205BE78 040094e5
    add      r1, r5, #8               @ 0205BE7C 081085e2
    add      r0, r0, #0x1000          @ 0205BE80 010a80e2
    str      r1, [r0, #8]             @ 0205BE84 081080e5
    mov      r0, #0x11                @ 0205BE88 1100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BE8C f081bde8
loc_0205BE90:
    mov      r0, #0x12                @ 0205BE90 1200a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0205BE94 f081bde8
    .word    0x0216716C          @ 0205BE98
    .word    0x00004E84          @ 0205BE9C
    .word    0x0000071F          @ 0205BEA0
    .word    0x02167178          @ 0205BEA4

@ ======================================================================
@ wifi_net_0205BEA8  [arm]  addr=0x0205BEA8 size=0x280  category=wifi_net
@   - References strings: "Date" | "httpresult" | "returncd"
@   - Calls: sub_0205DDBC, sub_02070B74, sub_020201C0, sub_0205DE10, sub_020200FC, strlen_0201E9F8, sub_0205DE5C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0205BEA8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0205BEA8 f8402de9
    ldr      r0, [pc, #0x244]         @ 0205BEAC 44029fe5
    mov      r1, #0                   @ 0205BEB0 0010a0e3
    ldr      r0, [r0, #4]             @ 0205BEB4 040090e5
    str      r1, [sp]                 @ 0205BEB8 00108de5
    add      r0, r0, #0x1000          @ 0205BEBC 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205BEC0 140390e5
    ldr      r1, [pc, #0x230]         @ 0205BEC4 30129fe5 | string "Date"
    bl       sub_0205DDBC             @ 0205BEC8 bb0700eb
    str      r0, [sp]                 @ 0205BECC 00008de5
    cmp      r0, #0                   @ 0205BED0 000050e3
    beq      loc_0205BEDC             @ 0205BED4 0000000a
    bl       sub_02070B74             @ 0205BED8 255300eb
loc_0205BEDC:
    ldr      r4, [pc, #0x214]         @ 0205BEDC 14429fe5
    mov      r6, #0                   @ 0205BEE0 0060a0e3
    ldr      r0, [r4, #4]             @ 0205BEE4 040094e5
    ldr      r5, [pc, #0x210]         @ 0205BEE8 10529fe5
    str      r6, [sp]                 @ 0205BEEC 00608de5
    str      r6, [r5]                 @ 0205BEF0 006085e5
    add      r0, r0, #0x1000          @ 0205BEF4 010a80e2
    ldr      r0, [r0, #0x314]         @ 0205BEF8 140390e5
    ldr      r1, [pc, #0x200]         @ 0205BEFC 00129fe5 | string "httpresult"
    bl       sub_0205DDBC             @ 0205BF00 ad0700eb
    bl       sub_020201C0             @ 0205BF04 ad10ffeb
    ldr      r1, [r5]                 @ 0205BF08 001095e5
    cmp      r1, #0x22                @ 0205BF0C 220051e3
    bne      loc_0205BF2C             @ 0205BF10 0500001a
    ldr      r0, [r4, #4]             @ 0205BF14 040094e5
    ldr      r1, [pc, #0x1e8]         @ 0205BF18 e8119fe5
    add      r0, r0, #0x1000          @ 0205BF1C 010a80e2
    str      r1, [r0, #8]             @ 0205BF20 081080e5
    mov      r0, #0xc                 @ 0205BF24 0c00a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205BF28 f880bde8
loc_0205BF2C:
    cmp      r0, #0xc8                @ 0205BF2C c80050e3
    beq      loc_0205BF50             @ 0205BF30 0600000a
    ldr      r1, [r4, #4]             @ 0205BF34 041094e5
    add      r0, r0, #0x1d8           @ 0205BF38 760f80e2
    add      r2, r0, #0x5800          @ 0205BF3C 162b80e2
    add      r0, r1, #0x1000          @ 0205BF40 010a81e2
    str      r2, [r0, #8]             @ 0205BF44 082080e5
    mov      r0, #0x12                @ 0205BF48 1200a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205BF4C f880bde8
loc_0205BF50:
    ldr      r2, [r4, #4]             @ 0205BF50 042094e5
    ldr      r1, [pc, #0x1b0]         @ 0205BF54 b0119fe5 | string "returncd"
    add      r0, r2, #0x1000          @ 0205BF58 010a82e2
    add      r2, r2, #0xc             @ 0205BF5C 0c2082e2
    ldr      r0, [r0, #0x314]         @ 0205BF60 140390e5
    add      r2, r2, #0x1000          @ 0205BF64 012a82e2
    mov      r3, #4                   @ 0205BF68 0430a0e3
    bl       sub_0205DE10             @ 0205BF6C a70700eb
    cmp      r0, #0                   @ 0205BF70 000050e3
    ldr      r0, [r4, #4]             @ 0205BF74 040094e5
    ldrle    r1, [pc, #0x188]         @ 0205BF78 88119fd5
    addle    r0, r0, #0x1000          @ 0205BF7C 010a80d2
    strle    r1, [r0, #8]             @ 0205BF80 081080d5
    movle    r0, #0xe                 @ 0205BF84 0e00a0d3
    pople    {r3, r4, r5, r6, r7, pc} @ 0205BF88 f880bdd8
    add      r0, r0, #0xc             @ 0205BF8C 0c0080e2
    add      r1, sp, #0               @ 0205BF90 00108de2
    add      r0, r0, #0x1000          @ 0205BF94 010a80e2
    mov      r2, #0xa                 @ 0205BF98 0a20a0e3
    bl       sub_020200FC             @ 0205BF9C 5610ffeb
    ldr      r7, [r4, #4]             @ 0205BFA0 047094e5
    mov      r5, r0                   @ 0205BFA4 0050a0e1
    add      r0, r7, #0xc             @ 0205BFA8 0c0087e2
    add      r0, r0, #0x1000          @ 0205BFAC 010a80e2
    bl       strlen_0201E9F8          @ 0205BFB0 900affeb
    add      r1, r7, #0xc             @ 0205BFB4 0c1087e2
    add      r1, r1, #0x1000          @ 0205BFB8 011a81e2
    ldr      r2, [sp]                 @ 0205BFBC 00209de5
    add      r0, r1, r0               @ 0205BFC0 000081e0
    cmp      r2, r0                   @ 0205BFC4 000052e1
    ldrne    r1, [pc, #0x138]         @ 0205BFC8 38119f15
    addne    r0, r7, #0x1000          @ 0205BFCC 010a8712
    strne    r1, [r0, #8]             @ 0205BFD0 08108015
    movne    r0, #0xc                 @ 0205BFD4 0c00a013
    popne    {r3, r4, r5, r6, r7, pc} @ 0205BFD8 f880bd18
    add      r0, r5, #0xe20           @ 0205BFDC e20e85e2
    add      r1, r0, #0x4000          @ 0205BFE0 011980e2
    add      r0, r7, #0x1000          @ 0205BFE4 010a87e2
    str      r1, [r0, #8]             @ 0205BFE8 081080e5
    cmp      r5, #0x64                @ 0205BFEC 640055e3
    bge      loc_0205C0F0             @ 0205BFF0 3e0000aa
    ldr      r0, [r4, #4]             @ 0205BFF4 040094e5
    ldr      r1, [pc, #0x110]         @ 0205BFF8 10119fe5 | string "token"
    add      r0, r0, #0x1000          @ 0205BFFC 010a80e2
    strb     r6, [r0, #0x52]          @ 0205C000 5260c0e5
    ldr      r0, [r4, #4]             @ 0205C004 040094e5
    ldr      r3, [pc, #0x104]         @ 0205C008 04319fe5
    add      r0, r0, #0x1000          @ 0205C00C 010a80e2
    strb     r6, [r0, #0x1f]          @ 0205C010 1f60c0e5
    ldr      r0, [r4, #4]             @ 0205C014 040094e5
    add      r0, r0, #0x1000          @ 0205C018 010a80e2
    strb     r6, [r0, #0x17f]         @ 0205C01C 7f61c0e5
    ldr      r0, [r4, #4]             @ 0205C020 040094e5
    add      r0, r0, #0x1000          @ 0205C024 010a80e2
    strb     r6, [r0, #0x10]          @ 0205C028 1060c0e5
    ldr      r0, [r4, #4]             @ 0205C02C 040094e5
    add      r0, r0, #0x1000          @ 0205C030 010a80e2
    strb     r6, [r0, #0x188]         @ 0205C034 8861c0e5
    ldr      r2, [r4, #4]             @ 0205C038 042094e5
    add      r0, r2, #0x1000          @ 0205C03C 010a82e2
    add      r2, r2, #0x52            @ 0205C040 522082e2
    ldr      r0, [r0, #0x314]         @ 0205C044 140390e5
    add      r2, r2, #0x1000          @ 0205C048 012a82e2
    bl       sub_0205DE10             @ 0205C04C 6f0700eb
    ldr      r2, [r4, #4]             @ 0205C050 042094e5
    ldr      r1, [pc, #0xbc]          @ 0205C054 bc109fe5 | string "locator"
    add      r0, r2, #0x1000          @ 0205C058 010a82e2
    add      r2, r2, #0x1f            @ 0205C05C 1f2082e2
    ldr      r0, [r0, #0x314]         @ 0205C060 140390e5
    add      r2, r2, #0x1000          @ 0205C064 012a82e2
    mov      r3, #0x33                @ 0205C068 3330a0e3
    bl       sub_0205DE10             @ 0205C06C 670700eb
    ldr      r2, [r4, #4]             @ 0205C070 042094e5
    ldr      r1, [pc, #0xa0]          @ 0205C074 a0109fe5 | string "challenge"
    add      r0, r2, #0x1000          @ 0205C078 010a82e2
    add      r2, r2, #0x7f            @ 0205C07C 7f2082e2
    ldr      r0, [r0, #0x314]         @ 0205C080 140390e5
    add      r2, r2, #0x1100          @ 0205C084 112c82e2
    mov      r3, #9                   @ 0205C088 0930a0e3
    bl       sub_0205DE10             @ 0205C08C 5f0700eb
    ldr      r2, [r4, #4]             @ 0205C090 042094e5
    ldr      r1, [pc, #0x84]          @ 0205C094 84109fe5 | string "datetime"
    add      r0, r2, #0x1000          @ 0205C098 010a82e2
    add      r2, r2, #0x10            @ 0205C09C 102082e2
    ldr      r0, [r0, #0x314]         @ 0205C0A0 140390e5
    add      r2, r2, #0x1000          @ 0205C0A4 012a82e2
    mov      r3, #0xf                 @ 0205C0A8 0f30a0e3
    bl       sub_0205DE10             @ 0205C0AC 570700eb
    ldr      r2, [r4, #4]             @ 0205C0B0 042094e5
    ldr      r1, [pc, #0x68]          @ 0205C0B4 68109fe5 | string "Set-Cookie"
    add      r0, r2, #0x1000          @ 0205C0B8 010a82e2
    add      r2, r2, #0x188           @ 0205C0BC 622f82e2
    ldr      r0, [r0, #0x314]         @ 0205C0C0 140390e5
    add      r2, r2, #0x1000          @ 0205C0C4 012a82e2
    mov      r3, #0x41                @ 0205C0C8 4130a0e3
    bl       sub_0205DE5C             @ 0205C0CC 620700eb
    ldr      r0, [r4, #4]             @ 0205C0D0 040094e5
    cmp      r5, #0x28                @ 0205C0D4 280055e3
    add      r0, r0, #0x1000          @ 0205C0D8 010a80e2
    strb     r6, [r0, #0x1b3]         @ 0205C0DC b361c0e5
    movne    r0, #1                   @ 0205C0E0 0100a013
    strne    r0, [r4, #8]             @ 0205C0E4 08008415
    moveq    r0, #2                   @ 0205C0E8 0200a003
    streq    r0, [r4, #8]             @ 0205C0EC 08008405
loc_0205C0F0:
    mov      r0, #0                   @ 0205C0F0 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 0205C0F4 f880bde8
    .word    0x0216716C          @ 0205C0F8
    .word    0x021501BC          @ 0205C0FC | ptr to string "Date"
    .word    0x02160034          @ 0205C100
    .word    0x021501C4          @ 0205C104 | ptr to string "httpresult"
    .word    0x00004E85          @ 0205C108
    .word    0x021501D0          @ 0205C10C | ptr to string "returncd"
    .word    0x021501DC          @ 0205C110 | ptr to string "token"
    .word    0x0000012D          @ 0205C114
    .word    0x021501E4          @ 0205C118 | ptr to string "locator"
    .word    0x021501EC          @ 0205C11C | ptr to string "challenge"
    .word    0x021501F8          @ 0205C120 | ptr to string "datetime"
    .word    0x02150204          @ 0205C124 | ptr to string "Set-Cookie"

@ ======================================================================
@ sub_0205C128  [arm]  addr=0x0205C128 size=0x1B4  category=unknown
@   - References strings: "acctcreate" | "action" | "login"
@   - Calls: strlen_0201E9F8, format_0205D5D0, sub_0205C60C, wifi_net_0205C8AC, strlen_020201D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C128:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 0205C128 f0402de9
    sub      sp, sp, #0x94            @ 0205C12C 94d04de2
    ldr      r3, [pc, #0x17c]         @ 0205C130 7c319fe5
    mov      r5, r0                   @ 0205C134 0050a0e1
    ldr      r0, [r3, #0x10]          @ 0205C138 100093e5
    ldr      r6, [r3, #0xc]           @ 0205C13C 0c6093e5
    cmp      r0, #0                   @ 0205C140 000050e3
    mov      r7, r1                   @ 0205C144 0170a0e1
    mov      r4, r2                   @ 0205C148 0240a0e1
    cmpeq    r6, #0                   @ 0205C14C 00005603
    bne      loc_0205C188             @ 0205C150 0c00001a
    ldr      r6, [pc, #0x15c]         @ 0205C154 5c619fe5 | string "acctcreate"
    mov      r0, r6                   @ 0205C158 0600a0e1
    bl       strlen_0201E9F8          @ 0205C15C 250affeb
    mov      r3, r0                   @ 0205C160 0030a0e1
    ldr      r1, [pc, #0x150]         @ 0205C164 50119fe5 | string "action"
    mov      r0, r5                   @ 0205C168 0500a0e1
    mov      r2, r6                   @ 0205C16C 0620a0e1
    bl       format_0205D5D0          @ 0205C170 160500eb
    cmp      r0, #0                   @ 0205C174 000050e3
    beq      loc_0205C1E4             @ 0205C178 1900000a
    add      sp, sp, #0x94            @ 0205C17C 94d08de2
    mov      r0, #8                   @ 0205C180 0800a0e3
    pop      {r4, r5, r6, r7, pc}     @ 0205C184 f080bde8
loc_0205C188:
    ldr      r6, [pc, #0x130]         @ 0205C188 30619fe5 | string "login"
    mov      r0, r6                   @ 0205C18C 0600a0e1
    bl       strlen_0201E9F8          @ 0205C190 180affeb
    mov      r3, r0                   @ 0205C194 0030a0e1
    ldr      r1, [pc, #0x11c]         @ 0205C198 1c119fe5 | string "action"
    mov      r0, r5                   @ 0205C19C 0500a0e1
    mov      r2, r6                   @ 0205C1A0 0620a0e1
    bl       format_0205D5D0          @ 0205C1A4 090500eb
    cmp      r0, #0                   @ 0205C1A8 000050e3
    addne    sp, sp, #0x94            @ 0205C1AC 94d08d12
    movne    r0, #8                   @ 0205C1B0 0800a013
    popne    {r4, r5, r6, r7, pc}     @ 0205C1B4 f080bd18
    mov      r0, r7                   @ 0205C1B8 0700a0e1
    bl       strlen_0201E9F8          @ 0205C1BC 0d0affeb
    mov      r3, r0                   @ 0205C1C0 0030a0e1
    ldr      r1, [pc, #0xf8]          @ 0205C1C4 f8109fe5 | string "gsbrcd"
    mov      r0, r5                   @ 0205C1C8 0500a0e1
    mov      r2, r7                   @ 0205C1CC 0720a0e1
    bl       format_0205D5D0          @ 0205C1D0 fe0400eb
    cmp      r0, #0                   @ 0205C1D4 000050e3
    addne    sp, sp, #0x94            @ 0205C1D8 94d08d12
    movne    r0, #8                   @ 0205C1DC 0800a013
    popne    {r4, r5, r6, r7, pc}     @ 0205C1E0 f080bd18
loc_0205C1E4:
    add      r6, sp, #0               @ 0205C1E4 00608de2
    ldr      r1, [pc, #0xd8]          @ 0205C1E8 d8109fe5
    mov      r0, r6                   @ 0205C1EC 0600a0e1
    bl       sub_0205C60C             @ 0205C1F0 050100eb
    cmp      r0, #0                   @ 0205C1F4 000050e3
    addeq    sp, sp, #0x94            @ 0205C1F8 94d08d02
    moveq    r0, #5                   @ 0205C1FC 0500a003
    popeq    {r4, r5, r6, r7, pc}     @ 0205C200 f080bd08
    ldr      r1, [pc, #0xc0]          @ 0205C204 c0109fe5
    mov      r0, r5                   @ 0205C208 0500a0e1
    ldr      r2, [r1]                 @ 0205C20C 002091e5
    mov      r1, r6                   @ 0205C210 0610a0e1
    bl       wifi_net_0205C8AC        @ 0205C214 a40100eb
    cmp      r0, #0                   @ 0205C218 000050e3
    addeq    sp, sp, #0x94            @ 0205C21C 94d08d02
    moveq    r0, #8                   @ 0205C220 0800a003
    popeq    {r4, r5, r6, r7, pc}     @ 0205C224 f080bd08
    ldr      r0, [pc, #0x84]          @ 0205C228 84009fe5
    ldr      r0, [r0]                 @ 0205C22C 000090e5
    cmp      r0, #1                   @ 0205C230 010050e3
    bne      loc_0205C268             @ 0205C234 0b00001a
    ldr      r6, [pc, #0x90]          @ 0205C238 90609fe5 | ptr 0x02150234
    mov      r0, r6                   @ 0205C23C 0600a0e1
    bl       strlen_0201E9F8          @ 0205C240 ec09ffeb
    mov      r3, r0                   @ 0205C244 0030a0e1
    ldr      r1, [pc, #0x84]          @ 0205C248 84109fe5 | string "iswfc"
    mov      r0, r5                   @ 0205C24C 0500a0e1
    mov      r2, r6                   @ 0205C250 0620a0e1
    bl       format_0205D5D0          @ 0205C254 dd0400eb
    cmp      r0, #0                   @ 0205C258 000050e3
    addne    sp, sp, #0x94            @ 0205C25C 94d08d12
    movne    r0, #8                   @ 0205C260 0800a013
    popne    {r4, r5, r6, r7, pc}     @ 0205C264 f080bd18
loc_0205C268:
    mov      r0, r4                   @ 0205C268 0400a0e1
    bl       strlen_020201D4          @ 0205C26C d80fffeb
    cmp      r0, #0                   @ 0205C270 000050e3
    beq      loc_0205C2A8             @ 0205C274 0b00000a
    mov      r0, r4                   @ 0205C278 0400a0e1
    bl       strlen_020201D4          @ 0205C27C d40fffeb
    mov      r3, r0                   @ 0205C280 0030a0e1
    ldr      r1, [pc, #0x4c]          @ 0205C284 4c109fe5 | string "ingamesn"
    mov      r0, r5                   @ 0205C288 0500a0e1
    mov      r2, r4                   @ 0205C28C 0420a0e1
    lsl      r3, r3, #1               @ 0205C290 8330a0e1
    bl       format_0205D5D0          @ 0205C294 cd0400eb
    cmp      r0, #0                   @ 0205C298 000050e3
    addne    sp, sp, #0x94            @ 0205C29C 94d08d12
    movne    r0, #8                   @ 0205C2A0 0800a013
    popne    {r4, r5, r6, r7, pc}     @ 0205C2A4 f080bd18
loc_0205C2A8:
    mov      r0, #0                   @ 0205C2A8 0000a0e3
    add      sp, sp, #0x94            @ 0205C2AC 94d08de2
    pop      {r4, r5, r6, r7, pc}     @ 0205C2B0 f080bde8
    .word    0x0216716C          @ 0205C2B4
    .word    0x02150210          @ 0205C2B8 | ptr to string "acctcreate"
    .word    0x0215021C          @ 0205C2BC | ptr to string "action"
    .word    0x02150224          @ 0205C2C0 | ptr to string "login"
    .word    0x0215022C          @ 0205C2C4 | ptr to string "gsbrcd"
    .word    0x02167178          @ 0205C2C8
    .word    0x02168E58          @ 0205C2CC
    .word    0x02150234          @ 0205C2D0
    .word    0x02150238          @ 0205C2D4 | ptr to string "iswfc"
    .word    0x02150240          @ 0205C2D8 | ptr to string "ingamesn"

@ ======================================================================
@ sub_0205C2DC  [arm]  addr=0x0205C2DC size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005E8C, thunk_02005EDC
@   - Called from 4 known site(s)
@ ======================================================================
sub_0205C2DC:
    .arm
    push     {r3, r4, r5, lr}         @ 0205C2DC 38402de9
    ldr      r4, [pc, #0x30]          @ 0205C2E0 30409fe5
    mov      r5, r0                   @ 0205C2E4 0050a0e1
    ldr      r0, [r4, #4]             @ 0205C2E8 040094e5
    add      r0, r0, #0x3d8           @ 0205C2EC f60f80e2
    add      r0, r0, #0x1000          @ 0205C2F0 010a80e2
    bl       sub_02005E8C             @ 0205C2F4 e4a6feeb
    ldr      r0, [r4, #4]             @ 0205C2F8 040094e5
    add      r0, r0, #0x1000          @ 0205C2FC 010a80e2
    str      r5, [r0, #4]             @ 0205C300 045080e5
    ldr      r0, [r4, #4]             @ 0205C304 040094e5
    add      r0, r0, #0x3d8           @ 0205C308 f60f80e2
    add      r0, r0, #0x1000          @ 0205C30C 010a80e2
    bl       thunk_02005EDC           @ 0205C310 f1a6feeb
    pop      {r3, r4, r5, pc}         @ 0205C314 3880bde8
    .word    0x0216716C          @ 0205C318

@ ======================================================================
@ wifi_net_0205C31C  [arm]  addr=0x0205C31C size=0x58  category=wifi_net
@   - References strings: "https://nas.test.nintendowifi.net/ac" | "https://nas.dev.nintendowifi.net/ac" | "https://nas.nintendowifi.net/ac"
@   - Contains a loop
@   - Calls: thunk_0205B55C
@   - Called from 1 known site(s)
@ ======================================================================
wifi_net_0205C31C:
    .arm
    push     {r3, lr}                 @ 0205C31C 08402de9
    cmp      r0, #0                   @ 0205C320 000050e3
    beq      loc_0205C33C             @ 0205C324 0400000a
    cmp      r0, #1                   @ 0205C328 010050e3
    beq      loc_0205C350             @ 0205C32C 0700000a
    cmp      r0, #2                   @ 0205C330 020050e3
    beq      loc_0205C348             @ 0205C334 0300000a
    b        loc_0205C358             @ 0205C338 060000ea
loc_0205C33C:
    ldr      r0, [pc, #0x24]          @ 0205C33C 24009fe5 | string "https://nas.test.nintendowifi.net/ac"
loc_0205C340:
    bl       thunk_0205B55C           @ 0205C340 85fcffeb
    b        loc_0205C360             @ 0205C344 050000ea
loc_0205C348:
    ldr      r0, [pc, #0x1c]          @ 0205C348 1c009fe5 | string "https://nas.dev.nintendowifi.net/ac"
    b        loc_0205C340             @ 0205C34C fbffffea
loc_0205C350:
    ldr      r0, [pc, #0x18]          @ 0205C350 18009fe5 | string "https://nas.nintendowifi.net/ac"
    b        loc_0205C340             @ 0205C354 f9ffffea
loc_0205C358:
    mov      r0, #0                   @ 0205C358 0000a0e3
    pop      {r3, pc}                 @ 0205C35C 0880bde8
loc_0205C360:
    mov      r0, #1                   @ 0205C360 0100a0e3
    pop      {r3, pc}                 @ 0205C364 0880bde8
    .word    0x0215024C          @ 0205C368 | ptr to string "https://nas.test.nintendowifi.net/ac"
    .word    0x02150274          @ 0205C36C | ptr to string "https://nas.dev.nintendowifi.net/ac"
    .word    0x02150298          @ 0205C370 | ptr to string "https://nas.nintendowifi.net/ac"

@ ======================================================================
@ sub_0205C374  [arm]  addr=0x0205C374 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205C374:
    .arm
    ldr      r3, [pc, #0x1c]          @ 0205C374 1c309fe5
    mov      r1, #0                   @ 0205C378 0010a0e3
    str      r1, [r3]                 @ 0205C37C 001083e5
    str      r1, [r3, #8]             @ 0205C380 081083e5
    ldr      r0, [pc, #0x10]          @ 0205C384 10009fe5
    ldr      r2, [pc, #0x10]          @ 0205C388 10209fe5
    ldr      ip, [pc, #0x10]          @ 0205C38C 10c09fe5 | func pointer
    str      r1, [r3, #4]             @ 0205C390 041083e5
    bx       ip                       @ 0205C394 1cff2fe1
    .word    0x0216718C          @ 0205C398
    .word    0x021671F0          @ 0205C39C
    .word    0x00001C50          @ 0205C3A0
    .word    0x02007F88          @ 0205C3A4 | func pointer -> sub_02007F88

@ ======================================================================
@ sub_0205C3A8  [arm]  addr=0x0205C3A8 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205C374, sub_02008100, timer_02006A3C, wifi_net_0205B57C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C3A8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0205C3A8 f0412de9
    mov      r8, r0                   @ 0205C3AC 0080a0e1
    mov      r7, r1                   @ 0205C3B0 0170a0e1
    mov      r5, r2                   @ 0205C3B4 0250a0e1
    mov      r6, r3                   @ 0205C3B8 0360a0e1
    bl       sub_0205C374             @ 0205C3BC ecffffeb
    ldr      r4, [pc, #0x60]          @ 0205C3C0 60409fe5
    mov      r0, r8                   @ 0205C3C4 0800a0e1
    mov      r1, r4                   @ 0205C3C8 0410a0e1
    mov      r2, #0x34                @ 0205C3CC 3420a0e3
    bl       sub_02008100             @ 0205C3D0 4aaffeeb
    ldr      r1, [pc, #0x50]          @ 0205C3D4 50109fe5
    mov      r0, r7                   @ 0205C3D8 0700a0e1
    mov      r2, #0xc                 @ 0205C3DC 0c20a0e3
    bl       sub_02008100             @ 0205C3E0 46affeeb
    ldr      r1, [sp, #0x18]          @ 0205C3E4 18109de5
    ldr      r0, [sp, #0x1c]          @ 0205C3E8 1c009de5
    str      r1, [r4, #0x40]          @ 0205C3EC 401084e5
    str      r0, [r4, #0x44]          @ 0205C3F0 440084e5
    bl       timer_02006A3C           @ 0205C3F4 90a9feeb
    ldr      r2, [pc, #0x30]          @ 0205C3F8 30209fe5
    str      r0, [r2, #0x14]          @ 0205C3FC 140082e5
    str      r1, [r2, #0x18]          @ 0205C400 181082e5
    str      r5, [r2, #0xc]           @ 0205C404 0c5082e5
    ldr      r1, [pc, #0x24]          @ 0205C408 24109fe5
    mov      r0, r4                   @ 0205C40C 0400a0e1
    str      r6, [r2, #0x10]          @ 0205C410 106082e5
    bl       wifi_net_0205B57C        @ 0205C414 58fcffeb
    cmp      r0, #0                   @ 0205C418 000050e3
    moveq    r0, #1                   @ 0205C41C 0100a003
    movne    r0, #0                   @ 0205C420 0000a013
    pop      {r4, r5, r6, r7, r8, pc} @ 0205C424 f081bde8
    .word    0x021671A8          @ 0205C428
    .word    0x021671DC          @ 0205C42C
    .word    0x0216718C          @ 0205C430
    .word    0x021671F0          @ 0205C434

@ ======================================================================
@ sub_0205C438  [arm]  addr=0x0205C438 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205B73C, sub_0205B7D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C438:
    .arm
    push     {r3, lr}                 @ 0205C438 08402de9
    bl       sub_0205B73C             @ 0205C43C befcffeb
    bl       sub_0205B7D8             @ 0205C440 e4fcffeb
    pop      {r3, pc}                 @ 0205C444 0880bde8

@ ======================================================================
@ sub_0205C448  [arm]  addr=0x0205C448 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205B870, sub_0205B8B8, sub_0205B7D8, sub_0205C374, wifi_net_0205B57C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C448:
    .arm
    push     {r3, lr}                 @ 0205C448 08402de9
    sub      sp, sp, #0x388           @ 0205C44C e2df4de2
    bl       sub_0205B870             @ 0205C450 06fdffeb
    cmp      r0, #0x15                @ 0205C454 150050e3
    bne      loc_0205C4B4             @ 0205C458 1500001a
    add      r0, sp, #0x1c4           @ 0205C45C 710f8de2
    bl       sub_0205B8B8             @ 0205C460 14fdffeb
    ldr      r1, [sp, #0x1c4]         @ 0205C464 c4119de5
    ldr      r0, [pc, #0x80]          @ 0205C468 80009fe5
    cmp      r1, r0                   @ 0205C46C 000051e1
    bne      loc_0205C49C             @ 0205C470 0900001a
    bl       sub_0205B7D8             @ 0205C474 d7fcffeb
    bl       sub_0205C374             @ 0205C478 bdffffeb
    ldr      r0, [pc, #0x70]          @ 0205C47C 70009fe5
    ldr      r1, [pc, #0x70]          @ 0205C480 70109fe5
    bl       wifi_net_0205B57C        @ 0205C484 3cfcffeb
    cmp      r0, #0                   @ 0205C488 000050e3
    addeq    sp, sp, #0x388           @ 0205C48C e2df8d02
    popeq    {r3, pc}                 @ 0205C490 0880bd08
    ldr      r2, [pc, #0x60]          @ 0205C494 60209fe5
    b        loc_0205C4D0             @ 0205C498 0c0000ea
loc_0205C49C:
    ldr      r0, [pc, #0x5c]          @ 0205C49C 5c009fe5
    mov      r1, #1                   @ 0205C4A0 0110a0e3
    str      r1, [r0]                 @ 0205C4A4 001080e5
    str      r1, [r0, #8]             @ 0205C4A8 081080e5
    add      sp, sp, #0x388           @ 0205C4AC e2df8de2
    pop      {r3, pc}                 @ 0205C4B0 0880bde8
loc_0205C4B4:
    cmp      r0, #0                   @ 0205C4B4 000050e3
    addeq    sp, sp, #0x388           @ 0205C4B8 e2df8d02
    popeq    {r3, pc}                 @ 0205C4BC 0880bd08
    add      r0, sp, #0               @ 0205C4C0 00008de2
    bl       sub_0205B8B8             @ 0205C4C4 fbfcffeb
    bl       sub_0205B7D8             @ 0205C4C8 c2fcffeb
    ldr      r2, [sp]                 @ 0205C4CC 00209de5
loc_0205C4D0:
    ldr      r0, [pc, #0x28]          @ 0205C4D0 28009fe5
    mov      r1, #1                   @ 0205C4D4 0110a0e3
    str      r1, [r0]                 @ 0205C4D8 001080e5
    mov      r1, #0                   @ 0205C4DC 0010a0e3
    str      r1, [r0, #8]             @ 0205C4E0 081080e5
    str      r2, [r0, #4]             @ 0205C4E4 042080e5
    add      sp, sp, #0x388           @ 0205C4E8 e2df8de2
    pop      {r3, pc}                 @ 0205C4EC 0880bde8
    .word    0x00004E22          @ 0205C4F0
    .word    0x021671A8          @ 0205C4F4
    .word    0x021671F0          @ 0205C4F8
    .word    0xFFFFB17C          @ 0205C4FC
    .word    0x0216718C          @ 0205C500

@ ======================================================================
@ thunk_0205C504  [arm]  addr=0x0205C504 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205C504:
    .arm
    ldr      r0, [pc, #4]             @ 0205C504 04009fe5
    ldr      r0, [r0]                 @ 0205C508 000090e5
    bx       lr                       @ 0205C50C 1eff2fe1
    .word    0x0216718C          @ 0205C510

@ ======================================================================
@ thunk_0205C514  [arm]  addr=0x0205C514 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0205C514:
    .arm
    ldr      r0, [pc, #4]             @ 0205C514 04009fe5
    ldr      r0, [r0, #8]             @ 0205C518 080090e5
    bx       lr                       @ 0205C51C 1eff2fe1
    .word    0x0216718C          @ 0205C520

@ ======================================================================
@ thunk_0205C524  [arm]  addr=0x0205C524 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0205C524:
    .arm
    ldr      r0, [pc, #4]             @ 0205C524 04009fe5
    ldr      r0, [r0, #4]             @ 0205C528 040090e5
    bx       lr                       @ 0205C52C 1eff2fe1
    .word    0x0216718C          @ 0205C530

@ ======================================================================
@ sub_0205C534  [arm]  addr=0x0205C534 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205B8B8, memcpy_0201EADC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C534:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 0205C534 78402de9
    sub      sp, sp, #0x1c4           @ 0205C538 71df4de2
    mov      r6, r0                   @ 0205C53C 0060a0e1
    add      r0, sp, #0               @ 0205C540 00008de2
    mov      r5, r1                   @ 0205C544 0150a0e1
    bl       sub_0205B8B8             @ 0205C548 dafcffeb
    ldr      r2, [pc, #0x30]          @ 0205C54C 30209fe5
    add      r1, sp, #0x4a            @ 0205C550 4a108de2
    mov      r0, r6                   @ 0205C554 0600a0e1
    bl       memcpy_0201EADC          @ 0205C558 5f09ffeb
    add      r1, sp, #0x100           @ 0205C55C 011c8de2
    mov      r4, #0                   @ 0205C560 0040a0e3
    add      r1, r1, #0x77            @ 0205C564 771081e2
    mov      r0, r5                   @ 0205C568 0500a0e1
    mov      r2, #9                   @ 0205C56C 0920a0e3
    strb     r4, [r6, #0x12c]         @ 0205C570 2c41c6e5
    bl       memcpy_0201EADC          @ 0205C574 5809ffeb
    strb     r4, [r5, #8]             @ 0205C578 0840c5e5
    add      sp, sp, #0x1c4           @ 0205C57C 71df8de2
    pop      {r3, r4, r5, r6, pc}     @ 0205C580 7880bde8
    .word    0x0000012D          @ 0205C584

@ ======================================================================
@ thunk_0205C588  [arm]  addr=0x0205C588 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_0205C588:
    .arm
    ldr      ip, [pc]                 @ 0205C588 00c09fe5 | func pointer
    bx       ip                       @ 0205C58C 1cff2fe1
    .word    0x0205B7D8          @ 0205C590 | func pointer -> sub_0205B7D8

@ ======================================================================
@ sub_0205C594  [arm]  addr=0x0205C594 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02060C28
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205C594:
    .arm
    stmdb    sp!, {lr}                @ 0205C594 00402de9
    sub      sp, sp, #0x14            @ 0205C598 14d04de2
    add      r0, sp, #0               @ 0205C59C 00008de2
    bl       sub_02060C28             @ 0205C5A0 a01100eb
    ldr      r0, [sp, #0x10]          @ 0205C5A4 10009de5
    cmp      r0, #0                   @ 0205C5A8 000050e3
    ldrne    r0, [sp]                 @ 0205C5AC 00009d15
    ldrne    r1, [sp, #4]             @ 0205C5B0 04109d15
    ldreq    r0, [sp, #8]             @ 0205C5B4 08009d05
    ldreq    r1, [sp, #0xc]           @ 0205C5B8 0c109d05
    add      sp, sp, #0x14            @ 0205C5BC 14d08de2
    ldm      sp!, {pc}                @ 0205C5C0 0080bde8

@ ======================================================================
@ sub_0205C5C4  [arm]  addr=0x0205C5C4 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02060C28
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C5C4:
    .arm
    stmdb    sp!, {lr}                @ 0205C5C4 00402de9
    sub      sp, sp, #0x14            @ 0205C5C8 14d04de2
    add      r0, sp, #0               @ 0205C5CC 00008de2
    bl       sub_02060C28             @ 0205C5D0 941100eb
    ldr      r0, [sp, #0x10]          @ 0205C5D4 10009de5
    add      sp, sp, #0x14            @ 0205C5D8 14d08de2
    ldm      sp!, {pc}                @ 0205C5DC 0080bde8

@ ======================================================================
@ sub_0205C5E0  [arm]  addr=0x0205C5E0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205F704, sub_0205C60C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205C5E0:
    .arm
    push     {r4, r5, lr}             @ 0205C5E0 30402de9
    sub      sp, sp, #0x14            @ 0205C5E4 14d04de2
    add      r4, sp, #0               @ 0205C5E8 00408de2
    mov      r5, r0                   @ 0205C5EC 0050a0e1
    mov      r0, r4                   @ 0205C5F0 0400a0e1
    bl       sub_0205F704             @ 0205C5F4 420c00eb
    mov      r0, r5                   @ 0205C5F8 0500a0e1
    mov      r1, r4                   @ 0205C5FC 0410a0e1
    bl       sub_0205C60C             @ 0205C600 010000eb
    add      sp, sp, #0x14            @ 0205C604 14d08de2
    pop      {r4, r5, pc}             @ 0205C608 3080bde8

@ ======================================================================
@ sub_0205C60C  [arm]  addr=0x0205C60C size=0xCC  category=unknown
@   - References strings: "%013llu" | "%03u" | "%02x"
@   - Calls: sub_02007F88, sub_02004F8C, cache_mpu_020076A4, sub_02008100, sub_0200747C
@   - Called from 2 known site(s)
@ ======================================================================
sub_0205C60C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 0205C60C f0432de9
    sub      sp, sp, #0x8c            @ 0205C610 8cd04de2
    mov      r2, #0                   @ 0205C614 0020a0e3
    mov      r6, r1                   @ 0205C618 0160a0e1
    mov      r1, r2                   @ 0205C61C 0210a0e1
    mov      r2, #0x94                @ 0205C620 9420a0e3
    mov      r5, r0                   @ 0205C624 0050a0e1
    bl       sub_02007F88             @ 0205C628 56aefeeb
    ldm      r6, {r3, r4}             @ 0205C62C 180096e8
    cmp      r4, #0                   @ 0205C630 000054e3
    cmpeq    r3, #0                   @ 0205C634 00005303
    mov      r1, #0xe                 @ 0205C638 0e10a0e3
    beq      loc_0205C644             @ 0205C63C 0000000a
    b        loc_0205C64C             @ 0205C640 010000ea
loc_0205C644:
    ldr      r3, [r6, #8]             @ 0205C644 083096e5
    ldr      r4, [r6, #0xc]           @ 0205C648 0c4096e5
loc_0205C64C:
    ldr      r2, [pc, #0x238]         @ 0205C64C 38229fe5 | string "%013llu"
    mov      r0, r5                   @ 0205C650 0500a0e1
    str      r4, [sp]                 @ 0205C654 00408de5
    bl       sub_02004F8C             @ 0205C658 4ba2feeb
    ldrh     r3, [r6, #0x10]          @ 0205C65C b031d6e1
    ldr      r2, [pc, #0x228]         @ 0205C660 28229fe5 | string "%03u"
    add      r0, r5, #0xe             @ 0205C664 0e0085e2
    mov      r1, #7                   @ 0205C668 0710a0e3
    bl       sub_02004F8C             @ 0205C66C 46a2feeb
    ldr      r0, [pc, #0x21c]         @ 0205C670 1c029fe5
    ldrb     r0, [r0]                 @ 0205C674 0000d0e5
    cmp      r0, #0                   @ 0205C678 000050e3
    bne      loc_0205C684             @ 0205C67C 0000001a
    bl       cache_mpu_020076A4       @ 0205C680 07acfeeb
loc_0205C684:
    ldr      r4, [pc, #0x208]         @ 0205C684 08429fe5
    add      r1, r5, #0x15            @ 0205C688 151085e2
    mov      r0, r4                   @ 0205C68C 0400a0e1
    mov      r2, #4                   @ 0205C690 0420a0e3
    bl       sub_02008100             @ 0205C694 99aefeeb
    ldrb     r0, [r4, #4]             @ 0205C698 0400d4e5
    cmp      r0, #0                   @ 0205C69C 000050e3
    bne      loc_0205C6A8             @ 0205C6A0 0000001a
    bl       cache_mpu_020076A4       @ 0205C6A4 feabfeeb
loc_0205C6A8:
    ldr      r0, [pc, #0x1e8]         @ 0205C6A8 e8019fe5
    add      r1, r5, #0x1a            @ 0205C6AC 1a1085e2
    mov      r2, #2                   @ 0205C6B0 0220a0e3
    bl       sub_02008100             @ 0205C6B4 91aefeeb
    add      r7, sp, #0x16            @ 0205C6B8 16708de2
    mov      r1, #0x30                @ 0205C6BC 3010a0e3
    mov      r0, r7                   @ 0205C6C0 0700a0e1
    strb     r1, [r5, #0x1d]          @ 0205C6C4 1d10c5e5
    bl       sub_0200747C             @ 0205C6C8 6babfeeb
    ldr      r4, [pc, #0x1c8]         @ 0205C6CC c8419fe5 | string "%02x"
    mov      r8, #0                   @ 0205C6D0 0080a0e3
    add      r6, r5, #0x1f            @ 0205C6D4 1f6085e2

@ ======================================================================
@ sub_0205C6D8  [arm]  addr=0x0205C6D8 size=0x10C  category=unknown
@   - References strings: "%02x" | "%02x%02x" | "%02d%02d%02d%02d%02d%02d"
@   - Calls: sub_02004F4C, sub_0205C6D8, sub_02007498, sub_02004F8C, sub_02008100, sub_0200F108, sub_020072F4, sub_0204F0E0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C6D8:
    .arm
    ldrb     r2, [r7, r8]             @ 0205C6D8 0820d7e7
    mov      r1, r4                   @ 0205C6DC 0410a0e1
    add      r0, r6, r8, lsl #1       @ 0205C6E0 880086e0
    bl       sub_02004F4C             @ 0205C6E4 18a2feeb
    add      r8, r8, #1               @ 0205C6E8 018088e2
    cmp      r8, #6                   @ 0205C6EC 060058e3
    blt      sub_0205C6D8             @ 0205C6F0 f8ffffba
    add      r0, sp, #0x38            @ 0205C6F4 38008de2
    bl       sub_02007498             @ 0205C6F8 66abfeeb
    ldrb     r0, [sp, #0x38]          @ 0205C6FC 3800dde5
    ldr      r4, [pc, #0x194]         @ 0205C700 94419fe5 | string "%02x"
    mov      r1, #3                   @ 0205C704 0310a0e3
    cmp      r0, #8                   @ 0205C708 080050e3
    movhs    r0, #1                   @ 0205C70C 0100a023
    strbhs   r0, [sp, #0x38]          @ 0205C710 3800cd25
    ldrb     r3, [sp, #0x38]          @ 0205C714 3830dde5
    mov      r2, r4                   @ 0205C718 0420a0e1
    add      r0, r5, #0x2c            @ 0205C71C 2c0085e2
    bl       sub_02004F8C             @ 0205C720 19a2feeb
    add      r0, sp, #0x3c            @ 0205C724 3c008de2
    add      r1, r5, #0x7e            @ 0205C728 7e1085e2
    mov      r2, #0x14                @ 0205C72C 1420a0e3
    bl       sub_02008100             @ 0205C730 72aefeeb
    ldrb     r1, [sp, #0x3b]          @ 0205C734 3b10dde5
    ldr      r2, [pc, #0x160]         @ 0205C738 60219fe5 | string "%02x%02x"
    add      r0, r5, #0x2f            @ 0205C73C 2f0085e2
    str      r1, [sp]                 @ 0205C740 00108de5
    ldrb     r3, [sp, #0x3a]          @ 0205C744 3a30dde5
    mov      r1, #5                   @ 0205C748 0510a0e3
    bl       sub_02004F8C             @ 0205C74C 0ea2feeb
    add      r0, sp, #0x28            @ 0205C750 28008de2
    add      r1, sp, #0x1c            @ 0205C754 1c108de2
    bl       sub_0200F108             @ 0205C758 6acafeeb
    cmp      r0, #0                   @ 0205C75C 000050e3
    addne    sp, sp, #0x8c            @ 0205C760 8cd08d12
    movne    r0, #0                   @ 0205C764 0000a013
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 0205C768 f083bd18
    ldr      r0, [sp, #0x2c]          @ 0205C76C 2c009de5
    ldr      r2, [pc, #0x12c]         @ 0205C770 2c219fe5 | string "%02d%02d%02d%02d%02d%02d"
    str      r0, [sp]                 @ 0205C774 00008de5
    ldr      r1, [sp, #0x30]          @ 0205C778 30109de5
    add      r0, r5, #0x34            @ 0205C77C 340085e2
    str      r1, [sp, #4]             @ 0205C780 04108de5
    ldr      r3, [sp, #0x1c]          @ 0205C784 1c309de5
    mov      r1, #0xd                 @ 0205C788 0d10a0e3
    str      r3, [sp, #8]             @ 0205C78C 08308de5
    ldr      r3, [sp, #0x20]          @ 0205C790 20309de5
    str      r3, [sp, #0xc]           @ 0205C794 0c308de5
    ldr      r3, [sp, #0x24]          @ 0205C798 24309de5
    str      r3, [sp, #0x10]          @ 0205C79C 10308de5
    ldr      r3, [sp, #0x28]          @ 0205C7A0 28309de5
    bl       sub_02004F8C             @ 0205C7A4 f8a1feeb
    bl       sub_020072F4             @ 0205C7A8 d1aafeeb
    mov      r7, r0                   @ 0205C7AC 0070a0e1
    bl       sub_0204F0E0             @ 0205C7B0 4acaffeb
    mov      r8, r0                   @ 0205C7B4 0080a0e1
    mov      r1, #6                   @ 0205C7B8 0610a0e3
    bl       cache_mpu_0200611C       @ 0205C7BC 56a6feeb
    cmp      r8, #0                   @ 0205C7C0 000058e3
    bne      loc_0205C7DC             @ 0205C7C4 0400001a
    mov      r0, r7                   @ 0205C7C8 0700a0e1
    bl       sub_02007308             @ 0205C7CC cdaafeeb
    add      sp, sp, #0x8c            @ 0205C7D0 8cd08de2
    mov      r0, #0                   @ 0205C7D4 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0205C7D8 f083bde8
loc_0205C7DC:
    mov      sb, #0                   @ 0205C7DC 0090a0e3
    add      r6, r5, #0x41            @ 0205C7E0 416085e2

@ ======================================================================
@ sub_0205C7E4  [arm]  addr=0x0205C7E4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02004F4C, sub_0205C7E4, sub_020579FC, sub_0205C81C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C7E4:
    .arm
    ldrb     r2, [r8, sb]             @ 0205C7E4 0920d8e7
    mov      r1, r4                   @ 0205C7E8 0410a0e1
    add      r0, r6, sb, lsl #1       @ 0205C7EC 890086e0
    bl       sub_02004F4C             @ 0205C7F0 d5a1feeb
    add      sb, sb, #1               @ 0205C7F4 019089e2
    cmp      sb, #6                   @ 0205C7F8 060059e3
    blt      sub_0205C7E4             @ 0205C7FC f8ffffba
    bl       sub_020579FC             @ 0205C800 7decffeb
    mov      r3, r0                   @ 0205C804 0030a0e1
    cmp      r3, #0xff                @ 0205C808 ff0053e3
    beq      loc_0205C818             @ 0205C80C 0100000a
    cmp      r3, #0x63                @ 0205C810 630053e3
    bls      sub_0205C81C             @ 0205C814 0000009a
loc_0205C818:
    mov      r3, #0x63                @ 0205C818 6330a0e3

@ ======================================================================
@ sub_0205C81C  [arm]  addr=0x0205C81C size=0x90  category=unknown
@   - References strings: "%02d:0000000-00"
@   - Calls: sub_02004F8C, sub_0204F124, cache_mpu_0200611C, sub_02007308, sub_02008100, sub_02057A2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0205C81C:
    .arm
    ldr      r2, [pc, #0x84]          @ 0205C81C 84209fe5 | string "%02d:0000000-00"
    add      r0, r5, #0x6f            @ 0205C820 6f0085e2
    mov      r1, #0xe                 @ 0205C824 0e10a0e3
    bl       sub_02004F8C             @ 0205C828 d7a1feeb
    add      r0, sp, #0x14            @ 0205C82C 14008de2
    bl       sub_0204F124             @ 0205C830 3bcaffeb
    mov      r4, #0x20                @ 0205C834 2040a0e3
    mov      r6, r0                   @ 0205C838 0060a0e1
    mov      r1, r4                   @ 0205C83C 0410a0e1
    bl       cache_mpu_0200611C       @ 0205C840 35a6feeb
    cmp      r6, #0                   @ 0205C844 000056e3
    bne      loc_0205C860             @ 0205C848 0400001a
    mov      r0, r7                   @ 0205C84C 0700a0e1
    bl       sub_02007308             @ 0205C850 acaafeeb
    add      sp, sp, #0x8c            @ 0205C854 8cd08de2
    mov      r0, #0                   @ 0205C858 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0205C85C f083bde8
loc_0205C860:
    mov      r0, r6                   @ 0205C860 0600a0e1
    mov      r2, r4                   @ 0205C864 0420a0e1
    add      r1, r5, #0x4e            @ 0205C868 4e1085e2
    bl       sub_02008100             @ 0205C86C 23aefeeb
    add      r0, r5, #0x72            @ 0205C870 720085e2
    bl       sub_02057A2C             @ 0205C874 6cecffeb
    mov      r0, r7                   @ 0205C878 0700a0e1
    bl       sub_02007308             @ 0205C87C a1aafeeb
    mov      r0, #1                   @ 0205C880 0100a0e3
    add      sp, sp, #0x8c            @ 0205C884 8cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 0205C888 f083bde8
    .word    0x021502B8          @ 0205C88C | ptr to string "%013llu"
    .word    0x021502C0          @ 0205C890 | ptr to string "%03u"
    .word    0x02FFFE0C          @ 0205C894
    .word    0x02FFFE10          @ 0205C898
    .word    0x021502C8          @ 0205C89C | ptr to string "%02x"
    .word    0x021502D0          @ 0205C8A0 | ptr to string "%02x%02x"
    .word    0x021502DC          @ 0205C8A4 | ptr to string "%02d%02d%02d%02d%02d%02d"
    .word    0x021502F8          @ 0205C8A8 | ptr to string "%02d:0000000-00"

