@ FILE 033_timer_020549C4.s  addr=0x020549C4-0x02055808  category=timer
@ Mostly: Hardware timers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ timer_020549C4  [arm]  addr=0x020549C4 size=0x44  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C
@   - Called from 6 known site(s)
@ ======================================================================
timer_020549C4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020549C4 f04f2de9
    sub      sp, sp, #0x14            @ 020549C8 14d04de2
    mov      r4, #0                   @ 020549CC 0040a0e3
    mov      fp, r0                   @ 020549D0 00b0a0e1
    ldr      r8, [sp, #0x38]          @ 020549D4 38809de5
    mov      r0, r4                   @ 020549D8 0400a0e1
    str      r4, [sp, #0x10]          @ 020549DC 10408de5
    mov      sl, r1                   @ 020549E0 01a0a0e1
    mov      sb, r2                   @ 020549E4 0290a0e1
    str      r3, [sp, #8]             @ 020549E8 08308de5
    mov      r6, r4                   @ 020549EC 0460a0e1
    str      r0, [r8, #0x40]          @ 020549F0 400088e5
    bl       timer_02006A3C           @ 020549F4 10c8feeb
    lsr      r0, r0, #0x10            @ 020549F8 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 020549FC 010880e1
    str      r0, [sp, #0xc]           @ 02054A00 0c008de5
    b        loc_02054B7C             @ 02054A04 5c0000ea

@ ======================================================================
@ timer_02054A08  [arm]  addr=0x02054A08 size=0x1C4  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C, timer_02054A08
@   - Called from 1 known site(s)
@ ======================================================================
timer_02054A08:
    .arm
    ldr      r7, [r8, #0x34]          @ 02054A08 347098e5
    ldr      r3, [sp, #8]             @ 02054A0C 08309de5
    str      r8, [sp]                 @ 02054A10 00808de5
    mov      r0, fp                   @ 02054A14 0b00a0e1
    .thumb
loc_02054A18:
    asrs     r2, r1, #0x20            @ 02054A18 0a10
    b        loc_02054D5E             @ 02054A1A a0e1
    .word    0xE1A02009          @ 02054A1C
    .word    0xE58D6004          @ 02054A20
    .word    0xEBFFFFD7          @ 02054A24
    .word    0xEBFEC803          @ 02054A28
    .word    0xE1A05820          @ 02054A2C
    .word    0xE59F4190          @ 02054A30
    .word    0xE1855801          @ 02054A34
    .word    0xEBFFF071          @ 02054A38
    .word    0xE5940018          @ 02054A3C
    .word    0xE12FFF30          @ 02054A40
    .word    0xE3500000          @ 02054A44
    .word    0x0A000010          @ 02054A48
    .word    0xE5D80008          @ 02054A4C
    .word    0xE3500004          @ 02054A50
    .word    0x1A00000D          @ 02054A54
    .word    0xE5981034          @ 02054A58
    .word    0xE598003C          @ 02054A5C
    .word    0xE1510000          @ 02054A60
    .word    0x0A000009          @ 02054A64
    .word    0xEBFEC7F3          @ 02054A68
    .word    0xE1A00820          @ 02054A6C
    .word    0xE1800801          @ 02054A70
    .word    0xE0400005          @ 02054A74
    .word    0xE350000F          @ 02054A78
    .word    0xAA000003          @ 02054A7C
    .word    0xE3560000          @ 02054A80
    .word    0x11D803B8          @ 02054A84
    .word    0x13500000          @ 02054A88
    .word    0x0AFFFFE9          @ 02054A8C
    .word    0xE598103C          @ 02054A90
    .word    0xE5980034          @ 02054A94
    .word    0xE0415007          @ 02054A98
    .word    0xE0400007          @ 02054A9C
    .word    0xE1550000          @ 02054AA0
    .word    0x83A05000          @ 02054AA4
    .word    0xE59D0010          @ 02054AA8
    .word    0xE3550000          @ 02054AAC
    .word    0xE0800005          @ 02054AB0
    .word    0xE58D0010          @ 02054AB4
    .word    0x0A000003          @ 02054AB8
    .word    0xEBFEC7DE          @ 02054ABC
    .word    0xE1A00820          @ 02054AC0
    .word    0xE1800801          @ 02054AC4
    .word    0xE58D000C          @ 02054AC8
    .word    0xE598003C          @ 02054ACC
    .word    0xE5880034          @ 02054AD0
    .word    0xE5D80008          @ 02054AD4
    .word    0xE3500004          @ 02054AD8
    .word    0x01D803B8          @ 02054ADC
    .word    0x03500000          @ 02054AE0
    .word    0x03550000          @ 02054AE4
    .word    0x1A000018          @ 02054AE8
    .word    0xE3560000          @ 02054AEC
    .word    0x1A000017          @ 02054AF0
    .word    0xEBFEC7D0          @ 02054AF4
    .word    0xE1A07820          @ 02054AF8
    .word    0xE1877801          @ 02054AFC
    .word    0xE59F40C0          @ 02054B00
    .word    0xEA000003          @ 02054B04
    .word    0xEBFFF03D          @ 02054B08
    .word    0xE1D803B8          @ 02054B0C
    .word    0xE3500000          @ 02054B10
    .word    0x1A000009          @ 02054B14
    .word    0xE5940018          @ 02054B18
    .word    0xE12FFF30          @ 02054B1C
    .word    0xE3500000          @ 02054B20
    .word    0x0A000005          @ 02054B24
    .word    0xEBFEC7C3          @ 02054B28
    .word    0xE1A00820          @ 02054B2C
    .word    0xE1800801          @ 02054B30
    .word    0xE0400007          @ 02054B34
    .word    0xE350000F          @ 02054B38
    .word    0xBAFFFFF1          @ 02054B3C
    .word    0xE1D803B8          @ 02054B40
    .word    0xE3500000          @ 02054B44
    .word    0x03A06001          @ 02054B48
    .word    0xEA000000          @ 02054B4C
    .word    0xE3A06000          @ 02054B50
    .word    0xE155000A          @ 02054B54
    .word    0x308BB005          @ 02054B58
    .word    0x304AA005          @ 02054B5C
    .word    0x3A000005          @ 02054B60
    .word    0xE045100A          @ 02054B64
    .word    0xE59D0008          @ 02054B68
    .word    0xE089B001          @ 02054B6C
    .word    0xE3A09000          @ 02054B70
    .word    0xE040A001          @ 02054B74
    .word    0xE58D9008          @ 02054B78
    .arm
loc_02054B7C:
    ldr      r0, [pc, #0x44]          @ 02054B7C 44009fe5
    ldr      r0, [r0, #0x18]          @ 02054B80 180090e5
    blx      r0                       @ 02054B84 30ff2fe1
    cmp      r0, #0                   @ 02054B88 000050e3
    cmpne    sl, #0                   @ 02054B8C 00005a13
    beq      loc_02054BBC             @ 02054B90 0900000a
    ldrb     r0, [r8, #8]             @ 02054B94 0800d8e5
    cmp      r0, #4                   @ 02054B98 040050e3
    bne      loc_02054BBC             @ 02054B9C 0600001a
    bl       timer_02006A3C           @ 02054BA0 a5c7feeb
    lsr      r2, r0, #0x10            @ 02054BA4 2028a0e1
    ldr      r0, [sp, #0xc]           @ 02054BA8 0c009de5
    orr      r2, r2, r1, lsl #16      @ 02054BAC 012882e1
    sub      r0, r2, r0               @ 02054BB0 000042e0
    cmp      r0, #0x9f                @ 02054BB4 9f0050e3
    blt      timer_02054A08           @ 02054BB8 92ffffba
loc_02054BBC:
    ldr      r0, [sp, #0x10]          @ 02054BBC 10009de5
    add      sp, sp, #0x14            @ 02054BC0 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02054BC4 f08fbde8
    .word    0x02164F88          @ 02054BC8

@ ======================================================================
@ timer_02054BCC  [arm]  addr=0x02054BCC size=0xD0  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_02051E4C, sub_02051D98, timer_02076D40, timer_020549C4
@   - Called from 2 known site(s)
@ ======================================================================
timer_02054BCC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02054BCC f8402de9
    ldr      ip, [pc, #0xbc]          @ 02054BD0 bcc09fe5 | ptr 0x0215C1E0
    mov      r7, r1                   @ 02054BD4 0170a0e1
    ldr      ip, [ip, #4]             @ 02054BD8 04c09ce5
    mov      r6, r2                   @ 02054BDC 0260a0e1
    ldr      r4, [ip, #0xa4]          @ 02054BE0 a4409ce5
    mov      r5, r3                   @ 02054BE4 0350a0e1
    cmp      r4, #0                   @ 02054BE8 000054e3
    beq      loc_02054C8C             @ 02054BEC 2600000a
    ldrb     ip, [r4, #8]             @ 02054BF0 08c0d4e5
    cmp      ip, #0xa                 @ 02054BF4 0a005ce3
    bne      loc_02054C2C             @ 02054BF8 0b00001a
    cmp      r7, #0                   @ 02054BFC 000057e3
    beq      loc_02054C0C             @ 02054C00 0100000a
    mov      r2, r4                   @ 02054C04 0420a0e1
    bl       sub_02051E4C             @ 02054C08 8ff4ffeb
loc_02054C0C:
    cmp      r5, #0                   @ 02054C0C 000055e3
    beq      loc_02054C24             @ 02054C10 0300000a
    mov      r0, r6                   @ 02054C14 0600a0e1
    mov      r1, r5                   @ 02054C18 0510a0e1
    mov      r2, r4                   @ 02054C1C 0420a0e1
    bl       sub_02051E4C             @ 02054C20 89f4ffeb
loc_02054C24:
    add      r0, r7, r5               @ 02054C24 050087e0
    b        loc_02054C7C             @ 02054C28 130000ea
loc_02054C2C:
    cmp      ip, #0xb                 @ 02054C2C 0b005ce3
    bne      loc_02054C60             @ 02054C30 0a00001a
    cmp      r7, #0                   @ 02054C34 000057e3
    beq      loc_02054C44             @ 02054C38 0100000a
    mov      r2, r4                   @ 02054C3C 0420a0e1
    bl       sub_02051D98             @ 02054C40 54f4ffeb
loc_02054C44:
    cmp      r5, #0                   @ 02054C44 000055e3
    beq      loc_02054C5C             @ 02054C48 0300000a
    mov      r0, r6                   @ 02054C4C 0600a0e1
    mov      r1, r5                   @ 02054C50 0510a0e1
    mov      r2, r4                   @ 02054C54 0420a0e1
    bl       sub_02051D98             @ 02054C58 4ef4ffeb
loc_02054C5C:
    b        loc_02054C24             @ 02054C5C f0ffffea
loc_02054C60:
    ldrb     ip, [r4, #9]             @ 02054C60 09c0d4e5
    cmp      ip, #0                   @ 02054C64 00005ce3
    str      r4, [sp]                 @ 02054C68 00408de5
    beq      loc_02054C78             @ 02054C6C 0100000a
    bl       timer_02076D40           @ 02054C70 328800eb
    b        loc_02054C7C             @ 02054C74 000000ea
loc_02054C78:
    bl       timer_020549C4           @ 02054C78 51ffffeb
loc_02054C7C:
    ldr      r1, [pc, #0x14]          @ 02054C7C 14109fe5
    ldrb     r1, [r1]                 @ 02054C80 0010d1e5
    cmp      r1, #0                   @ 02054C84 000051e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 02054C88 f880bd08
loc_02054C8C:
    mov      r0, #0                   @ 02054C8C 0000a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02054C90 f880bde8
    .word    0x0215C1E0          @ 02054C94
    .word    0x02164F88          @ 02054C98

@ ======================================================================
@ timer_02054C9C  [arm]  addr=0x02054C9C size=0x94  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054BCC, sub_02008550
@   - Called from 6 known site(s)
@ ======================================================================
timer_02054C9C:
    .arm
    push     {r3, r4, r5, lr}         @ 02054C9C 38402de9
    ldr      r3, [pc, #0x84]          @ 02054CA0 84309fe5 | ptr 0x0215C1E0
    mov      r2, r0                   @ 02054CA4 0020a0e1
    ldr      r4, [r3, #4]             @ 02054CA8 044093e5
    mov      r3, r1                   @ 02054CAC 0130a0e1
    ldr      r5, [r4, #0xa4]          @ 02054CB0 a45094e5
    cmp      r5, #0                   @ 02054CB4 000055e3
    beq      loc_02054D24             @ 02054CB8 1900000a
    ldr      r4, [r5, #0x6c]          @ 02054CBC 6c4095e5
    cmp      r4, #0                   @ 02054CC0 000054e3
    beq      loc_02054D14             @ 02054CC4 1200000a
    ldr      r0, [r5, #0x68]          @ 02054CC8 680095e5
    mov      r1, r4                   @ 02054CCC 0410a0e1
    bl       timer_02054BCC           @ 02054CD0 bdffffeb
    ldr      r2, [r5, #0x6c]          @ 02054CD4 6c2095e5
    mov      r4, r0                   @ 02054CD8 0040a0e1
    cmp      r4, r2                   @ 02054CDC 020054e1
    movhs    r0, #0                   @ 02054CE0 0000a023
    strhs    r0, [r5, #0x6c]          @ 02054CE4 6c008525
    subhs    r0, r4, r2               @ 02054CE8 02004420
    pophs    {r3, r4, r5, pc}         @ 02054CEC 3880bd28
    ldr      r1, [r5, #0x68]          @ 02054CF0 681095e5
    sub      r2, r2, r4               @ 02054CF4 042042e0
    add      r0, r1, r4               @ 02054CF8 040081e0
    bl       sub_02008550             @ 02054CFC 13cefeeb
    ldr      r1, [r5, #0x6c]          @ 02054D00 6c1095e5
    mov      r0, #0                   @ 02054D04 0000a0e3
    sub      r1, r1, r4               @ 02054D08 041041e0
    str      r1, [r5, #0x6c]          @ 02054D0C 6c1085e5
    pop      {r3, r4, r5, pc}         @ 02054D10 3880bde8
loc_02054D14:
    mov      r2, #0                   @ 02054D14 0020a0e3
    mov      r3, r2                   @ 02054D18 0230a0e1
    bl       timer_02054BCC           @ 02054D1C aaffffeb
    pop      {r3, r4, r5, pc}         @ 02054D20 3880bde8
loc_02054D24:
    mov      r0, #0                   @ 02054D24 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02054D28 3880bde8
    .word    0x0215C1E0          @ 02054D2C

@ ======================================================================
@ timer_02054D30  [arm]  addr=0x02054D30 size=0x80  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02052C78, timer_02076CC8
@   - Called from 3 known site(s)
@ ======================================================================
timer_02054D30:
    .arm
    push     {r4, lr}                 @ 02054D30 10402de9
    ldr      r0, [pc, #0x70]          @ 02054D34 70009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054D38 040090e5
    ldr      r4, [r0, #0xa4]          @ 02054D3C a44090e5
    cmp      r4, #0                   @ 02054D40 000054e3
    beq      loc_02054DA4             @ 02054D44 1600000a
    ldrb     r0, [r4, #8]             @ 02054D48 0800d4e5
    cmp      r0, #4                   @ 02054D4C 040050e3
    bne      loc_02054D60             @ 02054D50 0200001a
    mov      r0, r4                   @ 02054D54 0400a0e1
    mov      r1, #1                   @ 02054D58 0110a0e3
    bl       timer_02052C78           @ 02054D5C c5f7ffeb
loc_02054D60:
    ldrb     r0, [r4, #9]             @ 02054D60 0900d4e5
    cmp      r0, #0                   @ 02054D64 000050e3
    beq      loc_02054D78             @ 02054D68 0200000a
    mov      r0, r4                   @ 02054D6C 0400a0e1
    bl       timer_02076CC8           @ 02054D70 d48700eb
    pop      {r4, pc}                 @ 02054D74 1080bde8
loc_02054D78:
    ldr      r0, [r4, #0x50]          @ 02054D78 500094e5
    cmp      r0, #0                   @ 02054D7C 000050e3
    popne    {r4, pc}                 @ 02054D80 1080bd18
    ldrb     r1, [r4, #8]             @ 02054D84 0810d4e5
    cmp      r1, #4                   @ 02054D88 040051e3
    popeq    {r4, pc}                 @ 02054D8C 1080bd08
    add      r1, r1, #0xf6            @ 02054D90 f61081e2
    and      r1, r1, #0xff            @ 02054D94 ff1001e2
    cmp      r1, #1                   @ 02054D98 010051e3
    mvnhi    r0, #0                   @ 02054D9C 0000e083
    pop      {r4, pc}                 @ 02054DA0 1080bde8
loc_02054DA4:
    mov      r0, #0                   @ 02054DA4 0000a0e3
    pop      {r4, pc}                 @ 02054DA8 1080bde8
    .word    0x0215C1E0          @ 02054DAC

@ ======================================================================
@ timer_02054DB0  [arm]  addr=0x02054DB0 size=0x40  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054BCC
@   - Called from 1 known site(s)
@ ======================================================================
timer_02054DB0:
    .arm
    push     {r3, r4, r5, lr}         @ 02054DB0 38402de9
    ldr      r0, [pc, #0x30]          @ 02054DB4 30009fe5 | ptr 0x0215C1E0
    ldr      r0, [r0, #4]             @ 02054DB8 040090e5
    ldr      r5, [r0, #0xa4]          @ 02054DBC a45090e5
    cmp      r5, #0                   @ 02054DC0 000055e3
    ldrne    r1, [r5, #0x6c]          @ 02054DC4 6c109515
    cmpne    r1, #0                   @ 02054DC8 00005113
    popeq    {r3, r4, r5, pc}         @ 02054DCC 3880bd08
    mov      r4, #0                   @ 02054DD0 0040a0e3
    ldr      r0, [r5, #0x68]          @ 02054DD4 680095e5
    mov      r2, r4                   @ 02054DD8 0420a0e1
    mov      r3, r4                   @ 02054DDC 0430a0e1
    bl       timer_02054BCC           @ 02054DE0 79ffffeb
    str      r4, [r5, #0x6c]          @ 02054DE4 6c4085e5
    pop      {r3, r4, r5, pc}         @ 02054DE8 3880bde8
    .word    0x0215C1E0          @ 02054DEC

@ ======================================================================
@ timer_02054DF0  [arm]  addr=0x02054DF0 size=0x34  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020516C8, sub_02005934, timer_02006A3C
@   - Called from 1 known site(s)
@ ======================================================================
timer_02054DF0:
    .arm
    push     {r4, r5, r6, lr}         @ 02054DF0 70402de9
    ldr      r4, [pc, #0x70]          @ 02054DF4 70409fe5
    ldr      r0, [r4, #0x50]          @ 02054DF8 500094e5
    bl       sub_020516C8             @ 02054DFC 31f2ffeb
    mov      r0, #0x64                @ 02054E00 6400a0e3
    bl       sub_02005934             @ 02054E04 cac2feeb
    ldr      r0, [r4, #0x50]          @ 02054E08 500094e5
    bl       sub_020516C8             @ 02054E0C 2df2ffeb
    bl       timer_02006A3C           @ 02054E10 09c7feeb
    lsr      r6, r0, #0x10            @ 02054E14 2068a0e1
    orr      r6, r6, r1, lsl #16      @ 02054E18 016886e1
    mov      r5, #0x64                @ 02054E1C 6450a0e3
    b        loc_02054E3C             @ 02054E20 050000ea

@ ======================================================================
@ timer_02054E24  [arm]  addr=0x02054E24 size=0x4C  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02005934, timer_02006A3C, timer_02054E24
@   - Called from 1 known site(s)
@ ======================================================================
timer_02054E24:
    .arm
    ldrb     r0, [r4, #1]             @ 02054E24 0100d4e5
    cmp      r0, #0                   @ 02054E28 000050e3
    movne    r0, #0                   @ 02054E2C 0000a013
    popne    {r4, r5, r6, pc}         @ 02054E30 7080bd18
    mov      r0, r5                   @ 02054E34 0500a0e1
    bl       sub_02005934             @ 02054E38 bdc2feeb
loc_02054E3C:
    ldr      r0, [r4, #0x18]          @ 02054E3C 180094e5
    blx      r0                       @ 02054E40 30ff2fe1
    cmp      r0, #0                   @ 02054E44 000050e3
    beq      loc_02054E64             @ 02054E48 0500000a
    bl       timer_02006A3C           @ 02054E4C fac6feeb
    lsr      r0, r0, #0x10            @ 02054E50 2008a0e1
    orr      r0, r0, r1, lsl #16      @ 02054E54 010880e1
    sub      r0, r0, r6               @ 02054E58 060040e0
    cmp      r0, #0x17                @ 02054E5C 170050e3
    blt      timer_02054E24           @ 02054E60 efffffba
loc_02054E64:
    mov      r0, #1                   @ 02054E64 0100a0e3
    pop      {r4, r5, r6, pc}         @ 02054E68 7080bde8
    .word    0x02164F88          @ 02054E6C

@ ======================================================================
@ timer_02054E70  [arm]  addr=0x02054E70 size=0x38  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054DF0, sub_02050B04
@   - Called from 0 known site(s)
@ ======================================================================
timer_02054E70:
    .arm
    push     {r4, lr}                 @ 02054E70 10402de9
    ldr      r4, [pc, #0x28]          @ 02054E74 28409fe5
    ldr      r0, [r4, #0x28]          @ 02054E78 280094e5
    blx      r0                       @ 02054E7C 30ff2fe1
    ldr      r0, [r4, #0x50]          @ 02054E80 500094e5
    cmp      r0, #0                   @ 02054E84 000050e3
    popeq    {r4, pc}                 @ 02054E88 1080bd08
    bl       timer_02054DF0           @ 02054E8C d7ffffeb
    cmp      r0, #0                   @ 02054E90 000050e3
    popne    {r4, pc}                 @ 02054E94 1080bd18
    mov      r0, #4                   @ 02054E98 0400a0e3
    bl       sub_02050B04             @ 02054E9C 18efffeb
    pop      {r4, pc}                 @ 02054EA0 1080bde8
    .word    0x02164F88          @ 02054EA4

@ ======================================================================
@ sub_02054EA8  [arm]  addr=0x02054EA8 size=0x2AE  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02054EA8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02054EA8 f84f2de9
    sub      sp, sp, #8               @ 02054EAC 08d04de2
    ldr      r4, [pc, #0x414]         @ 02054EB0 14449fe5
    mov      r5, #0                   @ 02054EB4 0050a0e3
    ldr      r3, [pc, #0x410]         @ 02054EB8 10349fe5
    mov      r0, r4                   @ 02054EBC 0400a0e1
    mov      r1, r5                   @ 02054EC0 0510a0e1
    mov      r2, #0xa0                @ 02054EC4 a020a0e3
    str      r5, [r3, #0x58]          @ 02054EC8 585083e5
    bl       mi_cpu_fill8             @ 02054ECC 2dccfeeb
    mov      r2, #0x180               @ 02054ED0 062da0e3
    .thumb
loc_02054ED4:
    lsls     r0, r7, #0xf             @ 02054ED4 f803
    b        loc_02054A18             @ 02054ED6 9fe5
    .word    0xE5842048          @ 02054ED8
    .word    0xE584004C          @ 02054EDC
    .word    0xE59F13F0          @ 02054EE0
    .word    0xE5842054          @ 02054EE4
    .word    0xE1A00004          @ 02054EE8
    .word    0xE5841058          @ 02054EEC
    .word    0xEBFFFCE4          @ 02054EF0
    .word    0xE3A06001          @ 02054EF4
    .word    0xE59F03D0          @ 02054EF8
    .word    0xE58D6004          @ 02054EFC
    .word    0xE58D6000          @ 02054F00
    .word    0xE580604C          @ 02054F04
    .word    0xE3A00FFA          @ 02054F08
    .word    0xEBFEC288          @ 02054F0C
    .word    0xE59F03B8          @ 02054F10
    .word    0xE5900058          @ 02054F14
    .word    0xE3500000          @ 02054F18
    .word    0x1A0000E0          @ 02054F1C
    .word    0xEBFEC6C5          @ 02054F20
    .word    0xE1A07820          @ 02054F24
    .word    0xE59F03A0          @ 02054F28
    .word    0xE1877801          @ 02054F2C
    .word    0xE5900018          @ 02054F30
    .word    0xE12FFF30          @ 02054F34
    .word    0xE3500000          @ 02054F38
    .word    0x0A000071          @ 02054F3C
    .word    0xE59D0004          @ 02054F40
    .word    0xE2500001          @ 02054F44
    .word    0xE58D0004          @ 02054F48
    .word    0x1A000072          @ 02054F4C
    .word    0xE59F0378          @ 02054F50
    .word    0xE590000C          @ 02054F54
    .word    0xE3100001          @ 02054F58
    .word    0x0A000004          @ 02054F5C
    .word    0xE3550000          @ 02054F60
    .word    0x1A00006C          @ 02054F64
    .word    0xEBFFFFC0          @ 02054F68
    .word    0xE3A05001          @ 02054F6C
    .word    0xEA000069          @ 02054F70
    .word    0xE3550003          @ 02054F74
    .word    0x908FF105          @ 02054F78
    .word    0xEA000066          @ 02054F7C
    .word    0xEA000002          @ 02054F80
    .word    0xEA000027          @ 02054F84
    .word    0xEA000040          @ 02054F88
    .word    0xEA000062          @ 02054F8C
    .word    0xE59D0000          @ 02054F90
    .word    0xE3500000          @ 02054F94
    .word    0x159F0330          @ 02054F98
    .word    0x13A01002          @ 02054F9C
    .word    0x1580104C          @ 02054FA0
    .word    0x13A00000          @ 02054FA4
    .word    0x158D0000          @ 02054FA8
    .word    0xEB0002D9          @ 02054FAC
    .word    0xE3500000          @ 02054FB0
    .word    0x0A000005          @ 02054FB4
    .word    0xE3A04000          @ 02054FB8
    .word    0xE28D0004          @ 02054FBC
    .word    0xE1A01004          @ 02054FC0
    .word    0xEB0002E9          @ 02054FC4
    .word    0xE3500000          @ 02054FC8
    .word    0x1A000000          @ 02054FCC
    .word    0xEA00000A          @ 02054FD0
    .word    0xE59F02F4          @ 02054FD4
    .word    0xE5900048          @ 02054FD8
    .word    0xE3500000          @ 02054FDC
    .word    0x0A000002          @ 02054FE0
    .word    0xE12FFF30          @ 02054FE4
    .word    0xE3500000          @ 02054FE8
    .word    0x03A04001          @ 02054FEC
    .word    0xE3540000          @ 02054FF0
    .word    0x0A000004          @ 02054FF4
    .word    0xE3A00005          @ 02054FF8
    .word    0xEBFFEEC0          @ 02054FFC
    .word    0xEBFFFF9A          @ 02055000
    .word    0xE3A05003          @ 02055004
    .word    0xEA000043          @ 02055008
    .word    0xE3A05001          @ 0205500C
    .word    0xEBFFFF76          @ 02055010
    .word    0xE3500000          @ 02055014
    .word    0x1A00003F          @ 02055018
    .word    0xE3A00004          @ 0205501C
    .word    0xEBFFEEB7          @ 02055020
    .word    0xEAFFFFF6          @ 02055024
    .word    0xE28D0004          @ 02055028
    .word    0xE3A01001          @ 0205502C
    .word    0xEB0002CE          @ 02055030
    .word    0xE3500000          @ 02055034
    .word    0x1A000003          @ 02055038
    .word    0xE59D0004          @ 0205503C
    .word    0xE350003C          @ 02055040
    .word    0x33A05002          @ 02055044
    .word    0x3A000033          @ 02055048
    .word    0xE59F027C          @ 0205504C
    .word    0xE5900048          @ 02055050
    .word    0xE3500000          @ 02055054
    .word    0x0A000004          @ 02055058
    .word    0xE12FFF30          @ 0205505C
    .word    0xE3500000          @ 02055060
    .word    0x03A00001          @ 02055064
    .word    0x13A00000          @ 02055068
    .word    0xEA000000          @ 0205506C
    .word    0xE3A00000          @ 02055070
    .word    0xE3500000          @ 02055074
    .word    0x0A000000          @ 02055078
    .word    0xEAFFFFDD          @ 0205507C
    .word    0xEBFFFF5A          @ 02055080
    .word    0xE3500000          @ 02055084
    .word    0x1A000023          @ 02055088
    .word    0xEAFFFFE2          @ 0205508C
    .word    0xE28D0004          @ 02055090
    .word    0xE3A01002          @ 02055094
    .word    0xEB0002B4          @ 02055098
    .word    0xE3500000          @ 0205509C
    .word    0x0A000011          @ 020550A0
    .word    0xE59F0224          @ 020550A4
    .word    0xE5900048          @ 020550A8
    .word    0xE3500000          @ 020550AC
    .word    0x0A000004          @ 020550B0
    .word    0xE12FFF30          @ 020550B4
    .word    0xE3500000          @ 020550B8
    .word    0x03A00001          @ 020550BC
    .word    0x13A00000          @ 020550C0
    .word    0xEA000000          @ 020550C4
    .word    0xE3A00000          @ 020550C8
    .word    0xE3500000          @ 020550CC
    .word    0x0A000000          @ 020550D0
    .word    0xEAFFFFC7          @ 020550D4
    .word    0xE3A05001          @ 020550D8
    .word    0xEBFFFF43          @ 020550DC
    .word    0xE3500000          @ 020550E0
    .word    0x1A00000C          @ 020550E4
    .word    0xEAFFFFCB          @ 020550E8
    .word    0xE59D0004          @ 020550EC
    .word    0xE350003C          @ 020550F0
    .word    0x2A000008          @ 020550F4
    .word    0xE3A00003          @ 020550F8
    .word    0xEBFFEE80          @ 020550FC
    .word    0xE3A06001          @ 02055100
    .word    0xEA000002          @ 02055104
    .word    0xE3A06001          @ 02055108
    .word    0xE1A00006          @ 0205510C
    .word    0xEBFFEE7B          @ 02055110
    .word    0xE58D6004          @ 02055114
    .word    0xE3A05000          @ 02055118
    .word    0xE59F01B8          @ 0205511C
    .word    0xE59F41B8          @ 02055120
    .word    0xE3A02000          @ 02055124
    .word    0xE3A0800C          @ 02055128
    .word    0xE0010892          @ 0205512C
    .word    0xE7903001          @ 02055130
    .word    0xE0801001          @ 02055134
    .word    0xE3530000          @ 02055138
    .word    0x11D130BA          @ 0205513C
    .word    0xE2822001          @ 02055140
    .word    0x10473003          @ 02055144
    .word    0x11A03803          @ 02055148
    .word    0x11540843          @ 0205514C
    .word    0xB3A03000          @ 02055150
    .hword   0x3000              @ 02055154

@ ======================================================================
@ thunk_02055156  [thumb]  addr=0x02055156 size=0x196  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_02055156:
    .thumb
    push     {r0, r7, lr}             @ 02055156 81b5
    movs     r0, r1                   @ 02055158 0800
    b        loc_02055802             @ 0205515A 52e3
    .word    0xBAFFFFF2          @ 0205515C
    .word    0xE59F0168          @ 02055160
    .word    0xE3A09001          @ 02055164
    .word    0xE590002C          @ 02055168
    .word    0xE3A08000          @ 0205516C
    .word    0xE3500000          @ 02055170
    .word    0x0A000003          @ 02055174
    .word    0xE2566001          @ 02055178
    .word    0x1A000001          @ 0205517C
    .word    0xEBFFF150          @ 02055180
    .word    0xE3A06069          @ 02055184
    .word    0xE59F0154          @ 02055188
    .word    0xE5904008          @ 0205518C
    .word    0xE3540000          @ 02055190
    .word    0x0A000027          @ 02055194
    .word    0xE59400A4          @ 02055198
    .word    0xE3500000          @ 0205519C
    .word    0x15901000          @ 020551A0
    .word    0x13510000          @ 020551A4
    .word    0x0A00001F          @ 020551A8
    .word    0xE5D02008          @ 020551AC
    .word    0xE3520003          @ 020551B0
    .word    0x1A000009          @ 020551B4
    .word    0xE5901010          @ 020551B8
    .word    0xE0471001          @ 020551BC
    .word    0xE3510027          @ 020551C0
    .word    0xDA000005          @ 020551C4
    .word    0xE5C09008          @ 020551C8
    .word    0xE1D011BA          @ 020551CC
    .word    0xE1C011B8          @ 020551D0
    .word    0xE5901020          @ 020551D4
    .word    0xE580101C          @ 020551D8
    .word    0xEA000012          @ 020551DC
    .word    0xE3520002          @ 020551E0
    .word    0x1A000008          @ 020551E4
    .word    0xE5901010          @ 020551E8
    .word    0xE0471001          @ 020551EC
    .word    0xE3510027          @ 020551F0
    .word    0xDA000004          @ 020551F4
    .word    0xE5901004          @ 020551F8
    .word    0xE3510001          @ 020551FC
    .word    0x1A000009          @ 02055200
    .word    0xE5C08008          @ 02055204
    .word    0xEA000004          @ 02055208
    .word    0xE3520004          @ 0205520C
    .word    0x0A000005          @ 02055210
    .word    0xE5901004          @ 02055214
    .word    0xE3510002          @ 02055218
    .word    0x1A000002          @ 0205521C
    .word    0xE5808004          @ 02055220
    .word    0xE5900000          @ 02055224
    .word    0xEBFEC14D          @ 02055228
    .word    0xE5944068          @ 0205522C
    .word    0xE3540000          @ 02055230
    .word    0x1AFFFFD7          @ 02055234
    .word    0xE3A0A000          @ 02055238
    .word    0xE59FB08C          @ 0205523C
    .word    0xE59F40A0          @ 02055240
    .word    0xE1A0900A          @ 02055244
    .word    0xE3A00038          @ 02055248
    .word    0xE0284099          @ 0205524C
    .word    0xE1D800B4          @ 02055250
    .word    0xE3500000          @ 02055254
    .word    0x1598002C          @ 02055258
    .word    0x10470000          @ 0205525C
    .word    0x135000EF          @ 02055260
    .word    0xDA000003          @ 02055264
    .word    0xE5980034          @ 02055268
    .word    0xE59B1044          @ 0205526C
    .word    0xE12FFF31          @ 02055270
    .word    0xE1C8A0B4          @ 02055274
    .word    0xE2899001          @ 02055278
    .word    0xE3590008          @ 0205527C
    .word    0xBAFFFFF0          @ 02055280
    .word    0xE1A00007          @ 02055284
    .word    0xEB008735          @ 02055288
    .word    0xE59F003C          @ 0205528C
    .word    0xE5900034          @ 02055290
    .word    0xE3500000          @ 02055294
    .word    0x0AFFFF1A          @ 02055298
    .word    0xE12FFF30          @ 0205529C
    .word    0xEAFFFF18          @ 020552A0
    .word    0xE59F0024          @ 020552A4
    .word    0xE590000C          @ 020552A8
    .word    0xE3100001          @ 020552AC
    .word    0x1A000002          @ 020552B0
    .word    0xE3550003          @ 020552B4
    .word    0x0A000000          @ 020552B8
    .word    0xEB00026A          @ 020552BC
    .word    0xEBFFFBF5          @ 020552C0
    .word    0xE28DD008          @ 020552C4
    .word    0xE8BD8FF8          @ 020552C8
    .word    0x02165100          @ 020552CC
    .word    0x02164F88          @ 020552D0
    .word    0x02165600          @ 020552D4
    .word    0x02165480          @ 020552D8
    .word    0x021650A0          @ 020552DC
    .word    0x000003BD          @ 020552E0
    .word    0x0215C1E0          @ 020552E4
    .word    0x02165780          @ 020552E8

@ ======================================================================
@ timer_020552EC  [arm]  addr=0x020552EC size=0x80  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020072F4, timer_02006A3C, timer_0205536C, timer_02052C78
@   - Called from 2 known site(s)
@ ======================================================================
timer_020552EC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020552EC f8472de9
    sub      sp, sp, #4               @ 020552F0 04d04de2
    mvn      r5, #0                   @ 020552F4 0050e0e3
    bl       sub_020072F4             @ 020552F8 fdc7feeb
    mov      r7, r0                   @ 020552FC 0070a0e1
    bl       timer_02006A3C           @ 02055300 cdc5feeb
    ldr      r1, [pc, #0xc0]          @ 02055304 c0109fe5 | ptr 0x0215C1E0
    mov      r8, r0                   @ 02055308 0080a0e1
    ldr      r6, [r1, #8]             @ 0205530C 086091e5
    cmp      r6, #0                   @ 02055310 000056e3
    beq      loc_0205538C             @ 02055314 1c00000a
    ldr      sl, [pc, #0xb0]          @ 02055318 b0a09fe5
    mov      r4, #1                   @ 0205531C 0140a0e3
    mov      sb, #0                   @ 02055320 0090a0e3
loc_02055324:
    ldr      r0, [r6, #0xa4]          @ 02055324 a40096e5
    cmp      r0, #0                   @ 02055328 000050e3
    ldrne    r1, [r0]                 @ 0205532C 00109015
    cmpne    r1, #0                   @ 02055330 00005113
    beq      loc_02055380             @ 02055334 1100000a
    ldrb     r1, [r0, #8]             @ 02055338 0810d0e5
    cmp      r1, #4                   @ 0205533C 040051e3
    bne      loc_02055380             @ 02055340 0e00001a
    ldrb     r1, [r0, #0x32]          @ 02055344 3210d0e5
    cmp      r1, #0                   @ 02055348 000051e3
    beq      loc_02055380             @ 0205534C 0b00000a
    ldr      r1, [r0, #0x2c]          @ 02055350 2c1090e5
    sub      r2, r8, r1               @ 02055354 012048e0
    cmp      r2, sl                   @ 02055358 0a0052e1
    blo      timer_0205536C           @ 0205535C 0200003a
    mov      r1, r4                   @ 02055360 0410a0e1
    bl       timer_02052C78           @ 02055364 43f6ffeb
    b        loc_02055380             @ 02055368 040000ea

@ ======================================================================
@ timer_0205536C  [arm]  addr=0x0205536C size=0x70  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006D64, sub_02007308
@   - Called from 1 known site(s)
@ ======================================================================
timer_0205536C:
    .arm
    subs     r1, sl, r2               @ 0205536C 02105ae0
    rsc      r0, sb, #0               @ 02055370 0000e9e2
    cmp      r0, #0                   @ 02055374 000050e3
    cmpeq    r1, r5                   @ 02055378 05005101
    sublo    r5, sl, r2               @ 0205537C 02504a30
loc_02055380:
    ldr      r6, [r6, #0x68]          @ 02055380 686096e5
    cmp      r6, #0                   @ 02055384 000056e3
    bne      loc_02055324             @ 02055388 e5ffff1a
loc_0205538C:
    cmn      r5, #1                   @ 0205538C 010075e3
    beq      loc_020553BC             @ 02055390 0900000a
    ldr      r6, [pc, #0x38]          @ 02055394 38609fe5
    mov      r0, r6                   @ 02055398 0600a0e1
    bl       timer_02006D64           @ 0205539C 70c6feeb
    mov      r4, #0                   @ 020553A0 0040a0e3
    ldr      r3, [pc, #0x2c]          @ 020553A4 2c309fe5 | ptr 0x0205541C
    mov      r0, r6                   @ 020553A8 0600a0e1
    mov      r1, r5                   @ 020553AC 0510a0e1
    mov      r2, #0                   @ 020553B0 0020a0e3
    .thumb
loc_020553B4:
    ands     r0, r0                   @ 020553B4 0040
    b        loc_02054ED4             @ 020553B6 8de5
    .word    0xEBFEC64E          @ 020553B8
    .arm
loc_020553BC:
    mov      r0, r7                   @ 020553BC 0700a0e1
    bl       sub_02007308             @ 020553C0 d0c7feeb
    add      sp, sp, #4               @ 020553C4 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020553C8 f887bde8
    .word    0x0215C1E0          @ 020553CC
    .word    0x0001991B          @ 020553D0
    .word    0x02165018          @ 020553D4
    .word    0x0205541C          @ 020553D8

@ ======================================================================
@ timer_020553DC  [arm]  addr=0x020553DC size=0x54  category=timer (inferred)
@   - Contains a loop
@   - Calls: sub_02005698, timer_020552EC, sub_020056AC
@   - Called from 0 known site(s)
@ ======================================================================
timer_020553DC:
    .arm
    push     {r3, r4, r5, lr}         @ 020553DC 38402de9
    ldr      r5, [pc, #0x30]          @ 020553E0 30509fe5
    mov      r0, r5                   @ 020553E4 0500a0e1
    bl       sub_02005698             @ 020553E8 aac0feeb
    cmp      r0, #0                   @ 020553EC 000050e3
    popne    {r3, r4, r5, pc}         @ 020553F0 3880bd18
    mov      r4, #0                   @ 020553F4 0040a0e3
loc_020553F8:
    bl       timer_020552EC           @ 020553F8 bbffffeb
    mov      r0, r4                   @ 020553FC 0400a0e1
    bl       sub_020056AC             @ 02055400 a9c0feeb
    mov      r0, r5                   @ 02055404 0500a0e1
    bl       sub_02005698             @ 02055408 a2c0feeb
    cmp      r0, #0                   @ 0205540C 000050e3
    beq      loc_020553F8             @ 02055410 f8ffff0a
    pop      {r3, r4, r5, pc}         @ 02055414 3880bde8
    .word    0x02165300          @ 02055418
    .word    0xE59F0004          @ 0205541C
    .word    0xE59FC004          @ 02055420
    .word    0xE12FFF1C          @ 02055424
    .word    0x02165240          @ 02055428
    .word    0x02005764          @ 0205542C | func pointer -> sub_02005764

@ ======================================================================
@ sub_02055430  [arm]  addr=0x02055430 size=0x148  category=unknown
@   - References strings: "NintendoDS"
@   - Calls: mi_cpu_fill8, sub_02008260
@   - Called from 3 known site(s)
@ ======================================================================
sub_02055430:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02055430 f0412de9
    mov      r6, #0xec                @ 02055434 ec60a0e3
    mov      r7, r1                   @ 02055438 0170a0e1
    mov      r2, r6                   @ 0205543C 0620a0e1
    mov      r1, #0                   @ 02055440 0010a0e3
    mov      r8, r0                   @ 02055444 0080a0e1
    bl       mi_cpu_fill8             @ 02055448 cecafeeb
    mov      r5, #6                   @ 0205544C 0650a0e3
    add      r0, r6, #0x15            @ 02055450 150086e2
    ldr      r3, [pc, #0x108]         @ 02055454 08319fe5
    strh     r0, [r8]                 @ 02055458 b000c8e1
    strb     r5, [r8, #2]             @ 0205545C 0250c8e5
    ldr      r0, [r3, #0x30]          @ 02055460 300093e5
    ldr      r4, [pc, #0xfc]          @ 02055464 fc409fe5
    lsr      r0, r0, #0x10            @ 02055468 2008a0e1
    lsl      r0, r0, #0x10            @ 0205546C 0008a0e1
    lsr      r1, r0, #0x10            @ 02055470 2018a0e1
    lsl      r0, r1, #8               @ 02055474 0104a0e1
    orr      r0, r0, r1, asr #8       @ 02055478 410480e1
    strh     r0, [r8, #4]             @ 0205547C b400c8e1
    ldr      r1, [r3, #0x30]          @ 02055480 301093e5
    mov      r0, r4                   @ 02055484 0400a0e1
    lsl      r1, r1, #0x10            @ 02055488 0118a0e1
    lsr      r2, r1, #0x10            @ 0205548C 2128a0e1
    lsl      r1, r2, #8               @ 02055490 0214a0e1
    orr      r1, r1, r2, asr #8       @ 02055494 421481e1
    strh     r1, [r8, #6]             @ 02055498 b610c8e1
    ldr      r1, [r3, #0x50]          @ 0205549C 501093e5
    mov      r2, r5                   @ 020554A0 0520a0e1
    lsr      r1, r1, #0x10            @ 020554A4 2118a0e1
    lsl      r1, r1, #0x10            @ 020554A8 0118a0e1
    lsr      ip, r1, #0x10            @ 020554AC 21c8a0e1
    lsl      r1, ip, #8               @ 020554B0 0c14a0e1
    orr      r1, r1, ip, asr #8       @ 020554B4 4c1481e1
    strh     r1, [r8, #0xc]           @ 020554B8 bc10c8e1
    ldr      r3, [r3, #0x50]          @ 020554BC 503093e5
    add      r1, r8, #0x1c            @ 020554C0 1c1088e2
    lsl      r3, r3, #0x10            @ 020554C4 0338a0e1
    lsr      ip, r3, #0x10            @ 020554C8 23c8a0e1
    lsl      r3, ip, #8               @ 020554CC 0c34a0e1
    orr      r3, r3, ip, asr #8       @ 020554D0 4c3483e1
    strh     r3, [r8, #0xe]           @ 020554D4 be30c8e1
    bl       sub_02008260             @ 020554D8 60cbfeeb
    ldr      r0, [pc, #0x88]          @ 020554DC 88009fe5
    ldr      r2, [pc, #0x88]          @ 020554E0 88209fe5
    strh     r0, [r8, #0xec]          @ 020554E4 bc0ec8e1
    add      r0, r6, #0x49            @ 020554E8 490086e2
    mov      r1, #0x3d                @ 020554EC 3d10a0e3
    strh     r2, [r8, #0xee]          @ 020554F0 be2ec8e1
    mov      r3, #7                   @ 020554F4 0730a0e3
    strh     r0, [r8, #0xf0]          @ 020554F8 b00fc8e1
    mov      r6, #1                   @ 020554FC 0160a0e3
    strb     r7, [r8, #0xf2]          @ 02055500 f270c8e5
    mov      r0, r4                   @ 02055504 0400a0e1
    mov      r2, r5                   @ 02055508 0520a0e1
    strb     r1, [r8, #0xf3]          @ 0205550C f310c8e5
    add      r1, r8, #0xf6            @ 02055510 f61088e2
    strb     r3, [r8, #0xf4]          @ 02055514 f430c8e5
    strb     r6, [r8, #0xf5]          @ 02055518 f560c8e5
    bl       sub_02008260             @ 0205551C 4fcbfeeb
    mov      r0, #0xc                 @ 02055520 0c00a0e3
    strb     r0, [r8, #0xfc]          @ 02055524 fc00c8e5
    mov      r2, #0xa                 @ 02055528 0a20a0e3
    strb     r2, [r8, #0xfd]          @ 0205552C fd20c8e5
    ldr      r0, [pc, #0x3c]          @ 02055530 3c009fe5 | string "NintendoDS"
    add      r1, r8, #0xfe            @ 02055534 fe1088e2
    bl       sub_02008260             @ 02055538 48cbfeeb
    strb     r6, [r8, #0x10a]         @ 0205553C 0a61c8e5
    mov      r1, #3                   @ 02055540 0310a0e3
    strb     r5, [r8, #0x10c]         @ 02055544 0c51c8e5
    add      r0, r8, #0xd             @ 02055548 0d0088e2
    add      r0, r0, #0x100           @ 0205554C 010c80e2
    strb     r1, [r8, #0x109]         @ 02055550 0911c8e5
    strb     r1, [r8, #0x10b]         @ 02055554 0b11c8e5
    mov      r1, #0x37                @ 02055558 3710a0e3
    strb     r1, [r8, #0x108]         @ 0205555C 0811c8e5
    pop      {r4, r5, r6, r7, r8, pc} @ 02055560 f081bde8
    .word    0x02164F88          @ 02055564
    .word    0x02164FF0          @ 02055568
    .word    0x00008263          @ 0205556C
    .word    0x00006353          @ 02055570
    .word    0x0215009C          @ 02055574 | ptr to string "NintendoDS"

@ ======================================================================
@ sub_02055578  [arm]  addr=0x02055578 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 3 known site(s)
@ ======================================================================
sub_02055578:
    .arm
    push     {r3, r4, r5, lr}         @ 02055578 38402de9
    mov      ip, r0                   @ 0205557C 00c0a0e1
    mov      r5, r2                   @ 02055580 0250a0e1
    cmp      r3, r1                   @ 02055584 010053e1
    bhs      loc_020555A4             @ 02055588 0500002a
    sub      r4, r1, r3               @ 0205558C 034041e0
    mov      r0, r5                   @ 02055590 0500a0e1
    mov      r1, ip                   @ 02055594 0c10a0e1
    mov      r2, r4                   @ 02055598 0420a0e1
    bl       mi_cpu_fill8             @ 0205559C 79cafeeb
    add      r5, r5, r4               @ 020555A0 045085e0
loc_020555A4:
    mov      r0, r5                   @ 020555A4 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020555A8 3880bde8

@ ======================================================================
@ timer_020555AC  [arm]  addr=0x020555AC size=0xF4  category=timer (inferred)
@   - Uses multiply instructions
@   - Calls: sub_02055430, sub_02055578, timer_02054C9C
@   - Called from 1 known site(s)
@ ======================================================================
timer_020555AC:
    .arm
    push     {r3, r4, r5, lr}         @ 020555AC 38402de9
    ldr      r5, [pc, #0xe0]          @ 020555B0 e0509fe5
    ldr      r4, [pc, #0xe0]          @ 020555B4 e0409fe5
    ldr      r2, [r5, #0x80]          @ 020555B8 802095e5
    ldr      r0, [r5, #0x78]          @ 020555BC 780095e5
    ldr      r1, [r5, #0x7c]          @ 020555C0 7c1095e5
    umull    ip, r3, r2, r0           @ 020555C4 92c083e0
    mla      r3, r2, r1, r3           @ 020555C8 923123e0
    ldr      r1, [r5, #0x84]          @ 020555CC 841095e5
    ldr      r2, [r5, #0x88]          @ 020555D0 882095e5
    mla      r3, r1, r0, r3           @ 020555D4 913023e0
    ldr      r0, [r5, #0x8c]          @ 020555D8 8c0095e5
    adds     r2, r2, ip               @ 020555DC 0c2092e0
    str      r2, [r5, #0x78]          @ 020555E0 782085e5
    adc      r1, r0, r3               @ 020555E4 0310a0e0
    str      r1, [r5, #0x7c]          @ 020555E8 7c1085e5
    mov      r0, r4                   @ 020555EC 0400a0e1
    str      r1, [r5, #0x30]          @ 020555F0 301085e5
    mov      r1, #1                   @ 020555F4 0110a0e3
    bl       sub_02055430             @ 020555F8 8cffffeb
    ldr      r1, [r5, #0x38]          @ 020555FC 381095e5
    mov      ip, r0                   @ 02055600 00c0a0e1
    cmp      r1, #0                   @ 02055604 000051e3
    beq      loc_02055660             @ 02055608 1400000a
    mov      r0, #0x32                @ 0205560C 3200a0e3
    strb     r0, [ip]                 @ 02055610 0000cce5
    mov      r0, #4                   @ 02055614 0400a0e3
    strb     r0, [ip, #1]             @ 02055618 0100cce5
    ldr      r0, [r5, #0x38]          @ 0205561C 380095e5
    lsr      r0, r0, #0x10            @ 02055620 2008a0e1
    lsl      r0, r0, #0x10            @ 02055624 0008a0e1
    lsr      r0, r0, #0x10            @ 02055628 2008a0e1
    asr      r0, r0, #8               @ 0205562C 4004a0e1
    strb     r0, [ip, #2]             @ 02055630 0200cce5
    ldr      r0, [r5, #0x38]          @ 02055634 380095e5
    lsr      r0, r0, #0x10            @ 02055638 2008a0e1
    strb     r0, [ip, #3]             @ 0205563C 0300cce5
    ldr      r0, [r5, #0x38]          @ 02055640 380095e5
    lsl      r0, r0, #0x10            @ 02055644 0008a0e1
    lsr      r0, r0, #0x10            @ 02055648 2008a0e1
    asr      r0, r0, #8               @ 0205564C 4004a0e1
    strb     r0, [ip, #4]             @ 02055650 0400cce5
    ldr      r0, [r5, #0x38]          @ 02055654 380095e5
    strb     r0, [ip, #5]             @ 02055658 0500cce5
    add      ip, ip, #6               @ 0205565C 06c08ce2
loc_02055660:
    add      r2, ip, #1               @ 02055660 01208ce2
    mov      r5, #0xff                @ 02055664 ff50a0e3
    sub      r3, r2, r4               @ 02055668 043042e0
    mov      r0, #0                   @ 0205566C 0000a0e3
    mov      r1, #0x12c               @ 02055670 4b1fa0e3
    strb     r5, [ip]                 @ 02055674 0050cce5
    bl       sub_02055578             @ 02055678 beffffeb
    mov      r1, r0                   @ 0205567C 0010a0e1
    mov      r0, r4                   @ 02055680 0400a0e1
    sub      r1, r1, r4               @ 02055684 041041e0
    bl       timer_02054C9C           @ 02055688 83fdffeb
    ldr      r0, [pc, #4]             @ 0205568C 04009fe5
    ldr      r0, [r0, #0x30]          @ 02055690 300090e5
    pop      {r3, r4, r5, pc}         @ 02055694 3880bde8
    .word    0x02164F88          @ 02055698
    .word    0x021654AA          @ 0205569C

@ ======================================================================
@ timer_020556A0  [arm]  addr=0x020556A0 size=0x108  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02055430, sub_02055578, timer_02054C9C
@   - Called from 1 known site(s)
@ ======================================================================
timer_020556A0:
    .arm
    push     {r3, r4, r5, lr}         @ 020556A0 38402de9
    ldr      r4, [pc, #0xf4]          @ 020556A4 f4409fe5
    mov      r5, r0                   @ 020556A8 0050a0e1
    mov      r0, r4                   @ 020556AC 0400a0e1
    mov      r1, #3                   @ 020556B0 0310a0e3
    bl       sub_02055430             @ 020556B4 5dffffeb
    mov      ip, r0                   @ 020556B8 00c0a0e1
    cmp      r5, #0                   @ 020556BC 000055e3
    bne      loc_02055768             @ 020556C0 2800001a
    mov      r0, #0x32                @ 020556C4 3200a0e3
    strb     r0, [ip]                 @ 020556C8 0000cce5
    mov      r0, #4                   @ 020556CC 0400a0e3
    ldr      r2, [pc, #0xcc]          @ 020556D0 cc209fe5
    strb     r0, [ip, #1]             @ 020556D4 0100cce5
    ldr      r1, [r2, #0x38]          @ 020556D8 381092e5
    mov      r3, #0x36                @ 020556DC 3630a0e3
    lsr      r1, r1, #0x10            @ 020556E0 2118a0e1
    lsl      r1, r1, #0x10            @ 020556E4 0118a0e1
    lsr      r1, r1, #0x10            @ 020556E8 2118a0e1
    asr      r1, r1, #8               @ 020556EC 4114a0e1
    strb     r1, [ip, #2]             @ 020556F0 0210cce5
    ldr      r1, [r2, #0x38]          @ 020556F4 381092e5
    lsr      r1, r1, #0x10            @ 020556F8 2118a0e1
    strb     r1, [ip, #3]             @ 020556FC 0310cce5
    ldr      r1, [r2, #0x38]          @ 02055700 381092e5
    lsl      r1, r1, #0x10            @ 02055704 0118a0e1
    lsr      r1, r1, #0x10            @ 02055708 2118a0e1
    asr      r1, r1, #8               @ 0205570C 4114a0e1
    strb     r1, [ip, #4]             @ 02055710 0410cce5
    ldr      r1, [r2, #0x38]          @ 02055714 381092e5
    strb     r1, [ip, #5]             @ 02055718 0510cce5
    strb     r3, [ip, #6]             @ 0205571C 0630cce5
    strb     r0, [ip, #7]             @ 02055720 0700cce5
    ldr      r0, [r2, #0x1c]          @ 02055724 1c0092e5
    lsr      r0, r0, #0x10            @ 02055728 2008a0e1
    lsl      r0, r0, #0x10            @ 0205572C 0008a0e1
    lsr      r0, r0, #0x10            @ 02055730 2008a0e1
    asr      r0, r0, #8               @ 02055734 4004a0e1
    strb     r0, [ip, #8]             @ 02055738 0800cce5
    ldr      r0, [r2, #0x1c]          @ 0205573C 1c0092e5
    lsr      r0, r0, #0x10            @ 02055740 2008a0e1
    strb     r0, [ip, #9]             @ 02055744 0900cce5
    ldr      r0, [r2, #0x1c]          @ 02055748 1c0092e5
    lsl      r0, r0, #0x10            @ 0205574C 0008a0e1
    lsr      r0, r0, #0x10            @ 02055750 2008a0e1
    asr      r0, r0, #8               @ 02055754 4004a0e1
    strb     r0, [ip, #0xa]           @ 02055758 0a00cce5
    ldr      r0, [r2, #0x1c]          @ 0205575C 1c0092e5
    strb     r0, [ip, #0xb]           @ 02055760 0b00cce5
    add      ip, ip, #0xc             @ 02055764 0cc08ce2
loc_02055768:
    add      r2, ip, #1               @ 02055768 01208ce2
    mov      lr, #0xff                @ 0205576C ffe0a0e3
    sub      r3, r2, r4               @ 02055770 043042e0
    mov      r0, #0                   @ 02055774 0000a0e3
    mov      r1, #0x12c               @ 02055778 4b1fa0e3
    strb     lr, [ip]                 @ 0205577C 00e0cce5
    bl       sub_02055578             @ 02055780 7cffffeb
    mov      r1, r0                   @ 02055784 0010a0e1
    mov      r0, r4                   @ 02055788 0400a0e1
    sub      r1, r1, r4               @ 0205578C 041041e0
    bl       timer_02054C9C           @ 02055790 41fdffeb
    ldr      r0, [pc, #8]             @ 02055794 08009fe5
    ldr      r0, [r0, #0x30]          @ 02055798 300090e5
    pop      {r3, r4, r5, pc}         @ 0205579C 3880bde8
    .word    0x021654AA          @ 020557A0
    .word    0x02164F88          @ 020557A4

@ ======================================================================
@ timer_020557A8  [arm]  addr=0x020557A8 size=0x30  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02006A3C
@   - Called from 2 known site(s)
@ ======================================================================
timer_020557A8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020557A8 f04f2de9
    sub      sp, sp, #0xc             @ 020557AC 0cd04de2
    ldr      r2, [pc, #0x354]         @ 020557B0 54239fe5 | ptr 0x0215006C
    str      r0, [sp]                 @ 020557B4 00008de5
    ldrb     r0, [r2, r1]             @ 020557B8 0100d2e7
    rsb      r0, r0, r0, lsl #3       @ 020557BC 800160e0
    str      r0, [sp, #4]             @ 020557C0 04008de5
    bl       timer_02006A3C           @ 020557C4 9cc4feeb
    lsr      fp, r0, #0x10            @ 020557C8 20b8a0e1
    orr      fp, fp, r1, lsl #16      @ 020557CC 01b88be1
    mov      r4, #0                   @ 020557D0 0040a0e3
    b        loc_02055AC8             @ 020557D4 bb0000ea

@ ======================================================================
@ timer_020557D8  [arm]  addr=0x020557D8 size=0x30  category=timer (inferred)
@   - General logic (not yet identified)
@   - Calls: timer_02054D30, sub_02050C04, timer_020546DC, timer_02055AC0
@   - Called from 1 known site(s)
@ ======================================================================
timer_020557D8:
    .arm
    bl       timer_02054D30           @ 020557D8 54fdffeb
    cmp      r0, #0                   @ 020557DC 000050e3
    bne      loc_020557EC             @ 020557E0 0100001a
    bl       sub_02050C04             @ 020557E4 06edffeb
    b        loc_02055AC8             @ 020557E8 b60000ea
loc_020557EC:
    add      r0, sp, #8               @ 020557EC 08008de2
    bl       timer_020546DC           @ 020557F0 b9fbffeb
    ldr      r1, [sp, #8]             @ 020557F4 08109de5
    mov      r5, r0                   @ 020557F8 0050a0e1
    cmp      r1, #0xf0                @ 020557FC f00051e3
    bls      timer_02055AC0           @ 02055800 ae00009a
    .thumb
    movs     r0, r0                   @ 02055804 0000
    b        loc_020553B4             @ 02055806 d5e5

