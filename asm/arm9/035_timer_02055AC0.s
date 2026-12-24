@ FILE 035_timer_02055AC0.s  addr=0x02055AC0-0x02055F5C  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ timer_02055AC0  [arm]  addr=0x02055AC0 size=0x58  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054890, timer_02006A3C, timer_020557D8
@   - Called from 1 known site(s)
@ ======================================================================
timer_02055AC0:
    .arm
    ldr      r0, [sp, #8]             @ 02055AC0 08009de5
    bl       timer_02054890           @ 02055AC4 71fbffeb
loc_02055AC8:
    ldr      r0, [pc, #0x44]          @ 02055AC8 44009fe5
    ldr      r0, [r0, #0x18]          @ 02055ACC 180090e5
    blx      r0                       @ 02055AD0 30ff2fe1
    cmp      r0, #0                   @ 02055AD4 000050e3
    beq      loc_02055B00             @ 02055AD8 0800000a
    cmp      r4, #0                   @ 02055ADC 000054e3
    bne      loc_02055B00             @ 02055AE0 0600001a
    bl       timer_02006A3C           @ 02055AE4 d4c3feeb
    lsr      r0, r0, #0x10            @ 02055AE8 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02055AEC 010880e1
    sub      r1, r0, fp               @ 02055AF0 0b1040e0
    ldr      r0, [sp, #4]             @ 02055AF4 04009de5
    cmp      r1, r0                   @ 02055AF8 000051e1
    blt      timer_020557D8           @ 02055AFC 35ffffba
loc_02055B00:
    mov      r0, r4                   @ 02055B00 0400a0e1
    add      sp, sp, #0xc             @ 02055B04 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02055B08 f08fbde8
    .word    0x0215006C          @ 02055B0C
    .word    0x02164FF0          @ 02055B10
    .word    0x02164F88          @ 02055B14

@ ======================================================================
@ timer_02055B18  [arm]  addr=0x02055B18 size=0x20  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0205433C, sub_020542B4, sub_020542DC
@   - Called from 0 known site(s)
@ ======================================================================
timer_02055B18:
    .arm
    push     {r3, r4, r5, lr}         @ 02055B18 38402de9
    bl       sub_0205433C             @ 02055B1C 06faffeb
    bl       sub_020542B4             @ 02055B20 e3f9ffeb
    mov      r1, #0x43                @ 02055B24 4310a0e3
    sub      r2, r1, #0x44            @ 02055B28 442041e2
    mov      r0, #0x44                @ 02055B2C 4400a0e3
    bl       sub_020542DC             @ 02055B30 e9f9ffeb
    mov      r5, #0                   @ 02055B34 0050a0e3

@ ======================================================================
@ timer_02055B38  [arm]  addr=0x02055B38 size=0x38  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020555AC, timer_020557A8, timer_02055B38, sub_02054388
@   - Called from 1 known site(s)
@ ======================================================================
timer_02055B38:
    .arm
    bl       timer_020555AC           @ 02055B38 9bfeffeb
    mov      r1, r5                   @ 02055B3C 0510a0e1
    bl       timer_020557A8           @ 02055B40 18ffffeb
    mov      r4, r0                   @ 02055B44 0040a0e1
    cmp      r4, #1                   @ 02055B48 010054e3
    beq      loc_02055B5C             @ 02055B4C 0200000a
    add      r5, r5, #1               @ 02055B50 015085e2
    cmp      r5, #5                   @ 02055B54 050055e3
    blt      timer_02055B38           @ 02055B58 f6ffffba
loc_02055B5C:
    bl       sub_02054388             @ 02055B5C 09faffeb
    mov      r0, #1                   @ 02055B60 0100a0e3
    cmp      r4, #1                   @ 02055B64 010054e3
    movne    r0, #0                   @ 02055B68 0000a013
    pop      {r3, r4, r5, pc}         @ 02055B6C 3880bde8

@ ======================================================================
@ timer_02055B70  [arm]  addr=0x02055B70 size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0205433C, sub_020542B4, sub_020542DC
@   - Called from 0 known site(s)
@ ======================================================================
timer_02055B70:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02055B70 f8402de9
    mov      r4, r1                   @ 02055B74 0140a0e1
    mov      r5, r0                   @ 02055B78 0050a0e1
    bl       sub_0205433C             @ 02055B7C eef9ffeb
    bl       sub_020542B4             @ 02055B80 cbf9ffeb
    cmp      r4, #1                   @ 02055B84 010054e3
    mov      r0, #0x44                @ 02055B88 4400a0e3
    bne      loc_02055BA0             @ 02055B8C 0300001a
    ldr      r1, [pc, #0xd0]          @ 02055B90 d0109fe5
    ldr      r2, [r1, #0x1c]          @ 02055B94 1c2091e5
    mov      r1, #0x43                @ 02055B98 4310a0e3
    b        loc_02055BA8             @ 02055B9C 010000ea
loc_02055BA0:
    mov      r1, #0x43                @ 02055BA0 4310a0e3
    sub      r2, r1, #0x44            @ 02055BA4 442041e2
loc_02055BA8:
    bl       sub_020542DC             @ 02055BA8 cbf9ffeb
    mov      r7, #0                   @ 02055BAC 0070a0e3

@ ======================================================================
@ timer_02055BB0  [arm]  addr=0x02055BB0 size=0xBC  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_020556A0, timer_020557A8, timer_02055BB0, sub_02054388
@   - Called from 1 known site(s)
@ ======================================================================
timer_02055BB0:
    .arm
    mov      r0, r4                   @ 02055BB0 0400a0e1
    bl       timer_020556A0           @ 02055BB4 b9feffeb
    mov      r1, r7                   @ 02055BB8 0710a0e1
    bl       timer_020557A8           @ 02055BBC f9feffeb
    movs     r6, r0                   @ 02055BC0 0060b0e1
    cmpne    r6, #1                   @ 02055BC4 01005613
    bne      loc_02055BD8             @ 02055BC8 0200001a
    add      r7, r7, #1               @ 02055BCC 017087e2
    cmp      r7, #5                   @ 02055BD0 050057e3
    blt      timer_02055BB0           @ 02055BD4 f5ffffba
loc_02055BD8:
    bl       sub_02054388             @ 02055BD8 eaf9ffeb
    cmp      r6, #2                   @ 02055BDC 020056e3
    bne      loc_02055C0C             @ 02055BE0 0900001a
    ldr      r1, [pc, #0x7c]          @ 02055BE4 7c109fe5
    mov      r0, #1                   @ 02055BE8 0100a0e3
    ldr      r2, [r1, #0x3c]          @ 02055BEC 3c2091e5
    lsr      r2, r2, #1               @ 02055BF0 a220a0e1
    str      r2, [r5]                 @ 02055BF4 002085e5
    ldr      r2, [r1, #0x3c]          @ 02055BF8 3c2091e5
    add      r2, r2, r2, lsl #1       @ 02055BFC 822082e0
    lsr      r2, r2, #3               @ 02055C00 a221a0e1
    str      r2, [r1, #0x40]          @ 02055C04 402081e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02055C08 f880bde8
loc_02055C0C:
    ldr      r0, [pc, #0x54]          @ 02055C0C 54009fe5
    cmp      r4, #1                   @ 02055C10 010054e3
    ldr      r1, [r0, #0x40]          @ 02055C14 401090e5
    lsr      r1, r1, #1               @ 02055C18 a110a0e1
    str      r1, [r0, #0x40]          @ 02055C1C 401080e5
    str      r1, [r5]                 @ 02055C20 001085e5
    beq      loc_02055C34             @ 02055C24 0200000a
    cmp      r4, #2                   @ 02055C28 020054e3
    beq      loc_02055C54             @ 02055C2C 0800000a
    b        loc_02055C60             @ 02055C30 0a0000ea
loc_02055C34:
    cmp      r1, #0x3c                @ 02055C34 3c0051e3
    bhs      loc_02055C60             @ 02055C38 0800002a
    mov      r1, #1                   @ 02055C3C 0110a0e3
    str      r1, [r5]                 @ 02055C40 001085e5
    ldr      r1, [r0, #0x3c]          @ 02055C44 3c1090e5
    lsr      r1, r1, #3               @ 02055C48 a111a0e1
    str      r1, [r0, #0x40]          @ 02055C4C 401080e5
    b        loc_02055C60             @ 02055C50 020000ea
loc_02055C54:
    cmp      r1, #0x3c                @ 02055C54 3c0051e3
    movlo    r0, #1                   @ 02055C58 0100a033
    strlo    r0, [r5]                 @ 02055C5C 00008535
loc_02055C60:
    mov      r0, #0                   @ 02055C60 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02055C64 f880bde8
    .word    0x02164F88          @ 02055C68

@ ======================================================================
@ sub_02055C6C  [arm]  addr=0x02055C6C size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0205433C, sub_020542B4, sub_020542DC, sub_02055430, sub_02055578, timer_02054C9C, sub_02054388
@   - Called from 0 known site(s)
@ ======================================================================
sub_02055C6C:
    .arm
    push     {r4, lr}                 @ 02055C6C 10402de9
    bl       sub_0205433C             @ 02055C70 b1f9ffeb
    bl       sub_020542B4             @ 02055C74 8ef9ffeb
    ldr      r1, [pc, #0x4c]          @ 02055C78 4c109fe5
    mov      r0, #0x44                @ 02055C7C 4400a0e3
    ldr      r2, [r1, #0x1c]          @ 02055C80 1c2091e5
    mov      r1, #0x43                @ 02055C84 4310a0e3
    bl       sub_020542DC             @ 02055C88 93f9ffeb
    ldr      r4, [pc, #0x3c]          @ 02055C8C 3c409fe5
    mov      r1, #7                   @ 02055C90 0710a0e3
    mov      r0, r4                   @ 02055C94 0400a0e1
    bl       sub_02055430             @ 02055C98 e4fdffeb
    mov      r1, #0xff                @ 02055C9C ff10a0e3
    add      r2, r0, #1               @ 02055CA0 012080e2
    strb     r1, [r0]                 @ 02055CA4 0010c0e5
    mov      r0, #0                   @ 02055CA8 0000a0e3
    mov      r1, #0x12c               @ 02055CAC 4b1fa0e3
    sub      r3, r2, r4               @ 02055CB0 043042e0
    bl       sub_02055578             @ 02055CB4 2ffeffeb
    sub      r1, r0, r4               @ 02055CB8 041040e0
    mov      r0, r4                   @ 02055CBC 0400a0e1
    bl       timer_02054C9C           @ 02055CC0 f5fbffeb
    bl       sub_02054388             @ 02055CC4 aff9ffeb
    pop      {r4, pc}                 @ 02055CC8 1080bde8
    .word    0x02164F88          @ 02055CCC
    .word    0x021654AA          @ 02055CD0

@ ======================================================================
@ strlen_02055CD4  [arm]  addr=0x02055CD4 size=0x30  category=strlen
@   - Small leaf loop that only reads memory (strlen/compare/scan-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
strlen_02055CD4:
    .arm
    ldrb     r2, [r0], #1             @ 02055CD4 0120d0e4
    cmp      r2, #0                   @ 02055CD8 000052e3
    bxeq     lr                       @ 02055CDC 1eff2f01
loc_02055CE0:
    and      r1, r2, #0xc0            @ 02055CE0 c01002e2
    cmp      r1, #0xc0                @ 02055CE4 c00051e3
    addeq    r0, r0, #1               @ 02055CE8 01008002
    bxeq     lr                       @ 02055CEC 1eff2f01
    add      r0, r0, r2               @ 02055CF0 020080e0
    ldrb     r2, [r0], #1             @ 02055CF4 0120d0e4
    cmp      r2, #0                   @ 02055CF8 000052e3
    bne      loc_02055CE0             @ 02055CFC f7ffff1a
    bx       lr                       @ 02055D00 1eff2fe1

@ ======================================================================
@ timer_02055D04  [arm]  addr=0x02055D04 size=0x110  category=timer (inferred)
@   - Contains a loop
@   - Calls: timer_02054C9C, timer_02006A3C
@   - Called from 1 known site(s)
@ ======================================================================
timer_02055D04:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02055D04 f84f2de9
    sub      sp, sp, #0x48            @ 02055D08 48d04de2
    mov      sb, r2                   @ 02055D0C 0290a0e1
    lsl      r2, sb, #8               @ 02055D10 0924a0e1
    mov      sl, r1                   @ 02055D14 01a0a0e1
    orr      r1, r2, sb, asr #8       @ 02055D18 491482e1
    strh     r1, [sp, #4]             @ 02055D1C b410cde1
    cmp      sl, #0x20                @ 02055D20 20005ae3
    mov      r6, #0                   @ 02055D24 0060a0e3
    movne    r1, #1                   @ 02055D28 0110a013
    strhne   r1, [sp, #6]             @ 02055D2C b610cd11
    ldreq    r1, [pc, #0x26c]         @ 02055D30 6c129f05
    add      r7, sp, #0x10            @ 02055D34 10708de2
    strheq   r1, [sp, #6]             @ 02055D38 b610cd01
    mov      r1, #0x100               @ 02055D3C 011ca0e3
    strh     r1, [sp, #8]             @ 02055D40 b810cde1
    strh     r6, [sp, #0xa]           @ 02055D44 ba60cde1
    strh     r6, [sp, #0xc]           @ 02055D48 bc60cde1
    strh     r6, [sp, #0xe]           @ 02055D4C be60cde1
    str      r6, [sp]                 @ 02055D50 00608de5
    ldrb     ip, [r0], #1             @ 02055D54 01c0d0e4
    mov      fp, r3                   @ 02055D58 03b0a0e1
    ldr      r8, [sp, #0x70]          @ 02055D5C 70809de5
    mov      r1, r6                   @ 02055D60 0610a0e1
    add      r2, r7, #1               @ 02055D64 012087e2
    cmp      ip, #0                   @ 02055D68 00005ce3
    beq      loc_02055DD0             @ 02055D6C 1700000a
    mov      r3, r6                   @ 02055D70 0630a0e1
    add      r4, sp, #4               @ 02055D74 04408de2
loc_02055D78:
    sub      r5, r2, r4               @ 02055D78 045042e0
    cmp      r5, #0x3c                @ 02055D7C 3c0055e3
    addgt    sp, sp, #0x48            @ 02055D80 48d08dc2
    mvngt    r0, #0                   @ 02055D84 0000e0c3
    popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02055D88 f88fbdc8
    cmp      ip, #0x2e                @ 02055D8C 2e005ce3
    addne    r6, r6, #1               @ 02055D90 01608612
    movne    r1, r6                   @ 02055D94 0610a011
    strne    r6, [sp]                 @ 02055D98 00608d15
    strbne   ip, [r2], #1             @ 02055D9C 01c0c214
    bne      loc_02055DC4             @ 02055DA0 0700001a
    cmp      r6, #0                   @ 02055DA4 000056e3
    beq      loc_02055DC4             @ 02055DA8 0500000a
    strb     r6, [r7]                 @ 02055DAC 0060c7e5
    mov      r7, r2                   @ 02055DB0 0270a0e1
    mov      r1, r3                   @ 02055DB4 0310a0e1
    mov      r6, r3                   @ 02055DB8 0360a0e1
    str      r3, [sp]                 @ 02055DBC 00308de5
    add      r2, r2, #1               @ 02055DC0 012082e2
loc_02055DC4:
    ldrb     ip, [r0], #1             @ 02055DC4 01c0d0e4
    cmp      ip, #0                   @ 02055DC8 00005ce3
    bne      loc_02055D78             @ 02055DCC e9ffff1a
loc_02055DD0:
    strb     r1, [r7]                 @ 02055DD0 0010c7e5
    mov      r4, #0                   @ 02055DD4 0040a0e3
    strb     r4, [r2]                 @ 02055DD8 0040c2e5
    lsr      r0, sl, #8               @ 02055DDC 2a04a0e1
    strb     r0, [r2, #1]             @ 02055DE0 0100c2e5
    strb     sl, [r2, #2]             @ 02055DE4 02a0c2e5
    add      r0, sp, #4               @ 02055DE8 04008de2
    add      r1, r2, #5               @ 02055DEC 051082e2
    strb     r4, [r2, #3]             @ 02055DF0 0340c2e5
    mov      r3, #1                   @ 02055DF4 0130a0e3
    sub      r1, r1, r0               @ 02055DF8 001041e0
    strb     r3, [r2, #4]             @ 02055DFC 0430c2e5
    bl       timer_02054C9C           @ 02055E00 a5fbffeb
    bl       timer_02006A3C           @ 02055E04 0cc3feeb
    lsr      r5, r0, #0x10            @ 02055E08 2058a0e1
    orr      r5, r5, r1, lsl #16      @ 02055E0C 015885e1
    b        loc_02055F64             @ 02055E10 530000ea

@ ======================================================================
@ sub_02055E14  [arm]  addr=0x02055E14 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: timer_02054D30, sub_02005934, timer_020546DC, timer_02055F5C, strlen_02055CD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055E14:
    .arm
    bl       timer_02054D30           @ 02055E14 c5fbffeb
    cmp      r0, #0                   @ 02055E18 000050e3
    bne      loc_02055E2C             @ 02055E1C 0200001a
    mov      r0, #0xa                 @ 02055E20 0a00a0e3
    bl       sub_02005934             @ 02055E24 c2befeeb
    b        loc_02055F64             @ 02055E28 4d0000ea
loc_02055E2C:
    add      r0, sp, #0               @ 02055E2C 00008de2
    bl       timer_020546DC           @ 02055E30 29faffeb
    ldr      r1, [sp]                 @ 02055E34 00109de5
    cmp      r1, #0xc                 @ 02055E38 0c0051e3
    bls      timer_02055F5C           @ 02055E3C 4600009a
    ldrh     r3, [r0]                 @ 02055E40 b030d0e1
    lsl      r2, r3, #8               @ 02055E44 0324a0e1
    orr      r2, r2, r3, asr #8       @ 02055E48 432482e1
    lsl      r2, r2, #0x10            @ 02055E4C 0228a0e1
    cmp      sb, r2, lsr #16          @ 02055E50 220859e1
    bne      timer_02055F5C           @ 02055E54 4000001a
    ldrb     r2, [r0, #3]             @ 02055E58 0320d0e5
    and      r2, r2, #0xf             @ 02055E5C 0f2002e2
    cmp      r2, #3                   @ 02055E60 030052e3
    mvneq    r4, #0                   @ 02055E64 0040e003
    beq      timer_02055F5C           @ 02055E68 3b00000a
    cmp      r2, #0                   @ 02055E6C 000052e3
    bne      timer_02055F5C           @ 02055E70 3900001a
    ldrb     r3, [r0, #4]             @ 02055E74 0430d0e5
    ldrb     r2, [r0, #5]             @ 02055E78 0520d0e5
    add      r6, r0, r1               @ 02055E7C 016080e0
    add      r0, r0, #0xc             @ 02055E80 0c0080e2
    orr      r1, r2, r3, lsl #8       @ 02055E84 031482e1
    lsl      r1, r1, #0x10            @ 02055E88 0118a0e1
    lsrs     r1, r1, #0x10            @ 02055E8C 2118b0e1
    sub      r7, r1, #1               @ 02055E90 017041e2
    beq      loc_02055EAC             @ 02055E94 0400000a
loc_02055E98:
    bl       strlen_02055CD4          @ 02055E98 8dffffeb
    cmp      r7, #0                   @ 02055E9C 000057e3
    add      r0, r0, #4               @ 02055EA0 040080e2
    sub      r7, r7, #1               @ 02055EA4 017047e2
    bne      loc_02055E98             @ 02055EA8 faffff1a
loc_02055EAC:
    cmp      r0, r6                   @ 02055EAC 060050e1
    bhs      timer_02055F5C           @ 02055EB0 2900002a

@ ======================================================================
@ sub_02055EB4  [arm]  addr=0x02055EB4 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: strlen_02055CD4, sub_02008260, sub_02055EB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02055EB4:
    .arm
    bl       strlen_02055CD4          @ 02055EB4 86ffffeb
    ldrb     r7, [r0, #8]             @ 02055EB8 0870d0e5
    ldrb     r1, [r0, #9]             @ 02055EBC 0910d0e5
    ldrb     r3, [r0]                 @ 02055EC0 0030d0e5
    ldrb     r2, [r0, #1]             @ 02055EC4 0120d0e5
    orr      r1, r1, r7, lsl #8       @ 02055EC8 071481e1
    lsl      r1, r1, #0x10            @ 02055ECC 0118a0e1
    orr      r2, r2, r3, lsl #8       @ 02055ED0 032482e1
    lsl      r2, r2, #0x10            @ 02055ED4 0228a0e1
    cmp      sl, r2, lsr #16          @ 02055ED8 22085ae1
    lsr      r2, r1, #0x10            @ 02055EDC 2128a0e1
    bne      loc_02055F4C             @ 02055EE0 1900001a
    cmp      sl, #0xc                 @ 02055EE4 0c005ae3
    beq      loc_02055F2C             @ 02055EE8 0f00000a
    add      r4, r0, #8               @ 02055EEC 084080e2
    add      r0, r0, #6               @ 02055EF0 060080e2
    add      r6, r4, r2               @ 02055EF4 026084e0
    add      r1, r0, r2               @ 02055EF8 021080e0
    ldrb     r3, [r0, r2]             @ 02055EFC 0230d0e7
    ldrb     r0, [r1, #1]             @ 02055F00 0100d1e5
    ldrb     r2, [r4, r2]             @ 02055F04 0220d4e7
    ldrb     r1, [r6, #1]             @ 02055F08 0110d6e5
    orr      r0, r0, r3, lsl #8       @ 02055F0C 030480e1
    lsl      r0, r0, #0x10            @ 02055F10 0008a0e1
    orr      r1, r1, r2, lsl #8       @ 02055F14 021481e1
    lsl      r1, r1, #0x10            @ 02055F18 0118a0e1
    lsr      r2, r0, #0x10            @ 02055F1C 2028a0e1
    lsr      r0, r1, #0x10            @ 02055F20 2108a0e1
    orr      r4, r0, r2, lsl #16      @ 02055F24 024880e1
    b        timer_02055F5C           @ 02055F28 0b0000ea
loc_02055F2C:
    cmp      r2, r8                   @ 02055F2C 080052e1
    movhi    r4, #2                   @ 02055F30 0240a083
    bhi      timer_02055F5C           @ 02055F34 0800008a
    mov      r1, fp                   @ 02055F38 0b10a0e1
    add      r0, r0, #0xa             @ 02055F3C 0a0080e2
    bl       sub_02008260             @ 02055F40 c6c8feeb
    mov      r4, #1                   @ 02055F44 0140a0e3
    b        timer_02055F5C           @ 02055F48 030000ea
loc_02055F4C:
    add      r1, r2, #0xa             @ 02055F4C 0a1082e2
    add      r0, r0, r1               @ 02055F50 010080e0
    cmp      r0, r6                   @ 02055F54 060050e1
    blo      sub_02055EB4             @ 02055F58 d5ffff3a

