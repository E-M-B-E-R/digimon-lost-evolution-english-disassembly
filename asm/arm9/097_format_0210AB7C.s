@ FILE 097_format_0210AB7C.s  addr=0x0210AB7C-0x0210DFB4  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0210AB7C  [arm]  addr=0x0210AB7C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210AB7C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210AB7C f84f2de9
    mov      r1, #0                   @ 0210AB80 0010a0e3
    mov      r7, r0                   @ 0210AB84 0070a0e1
    mov      fp, r1                   @ 0210AB88 01b0a0e1

@ ======================================================================
@ sub_0210AB8C  [arm]  addr=0x0210AB8C size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210AB8C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210AB8C:
    .arm
    add      r0, r7, r1, lsl #1       @ 0210AB8C 810087e0
    add      r0, r0, #0x100           @ 0210AB90 010c80e2
    add      r1, r1, #1               @ 0210AB94 011081e2
    strh     fp, [r0, #0x74]          @ 0210AB98 b4b7c0e1
    cmp      r1, #0x53                @ 0210AB9C 530051e3
    blt      sub_0210AB8C             @ 0210ABA0 f9ffffba
    ldr      r0, [r7, #8]             @ 0210ABA4 080097e5
    ldr      r0, [r0]                 @ 0210ABA8 000090e5
    str      r0, [sp]                 @ 0210ABAC 00008de5
    ldrsb    r0, [r0, #2]             @ 0210ABB0 d200d0e1
    cmn      r0, #1                   @ 0210ABB4 010070e3
    beq      loc_0210AD34             @ 0210ABB8 5d00000a
loc_0210ABBC:
    mov      r0, #0xc                 @ 0210ABBC 0c00a0e3
    mul      r1, fp, r0               @ 0210ABC0 9b0001e0
    ldr      r0, [sp]                 @ 0210ABC4 00009de5
    mov      sb, #1                   @ 0210ABC8 0190a0e3
    add      r6, r0, r1               @ 0210ABCC 016080e0
    ldrsb    r4, [r6, #1]             @ 0210ABD0 d140d6e1
    ldrsb    r5, [r0, r1]             @ 0210ABD4 d15090e1
    subs     sl, r4, #1               @ 0210ABD8 01a054e2
    bmi      loc_0210AC34             @ 0210ABDC 1400004a
    cmp      sl, #6                   @ 0210ABE0 06005ae3
    bge      loc_0210AC34             @ 0210ABE4 120000aa
    mov      r8, #0                   @ 0210ABE8 0080a0e3

@ ======================================================================
@ sub_0210ABEC  [arm]  addr=0x0210ABEC size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210AFFC, sub_0210ABEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210ABEC:
    .arm
    ldrh     r0, [r6, #0xa]           @ 0210ABEC ba00d6e1
    tst      sb, r0                   @ 0210ABF0 000019e1
    beq      loc_0210AC20             @ 0210ABF4 0900000a
    mov      r0, r5                   @ 0210ABF8 0500a0e1
    mov      r1, r4                   @ 0210ABFC 0410a0e1
    mov      r2, r8                   @ 0210AC00 0820a0e1
    mov      r3, sl                   @ 0210AC04 0a30a0e1
    bl       sub_0210AFFC             @ 0210AC08 fb0000eb
    add      r0, r7, r0, lsl #1       @ 0210AC0C 800087e0
    add      r0, r0, #0x100           @ 0210AC10 010c80e2
    ldrh     r1, [r0, #0x74]          @ 0210AC14 b417d0e1
    orr      r1, r1, #1               @ 0210AC18 011081e3
    strh     r1, [r0, #0x74]          @ 0210AC1C b417c0e1
loc_0210AC20:
    lsl      r0, sb, #0x11            @ 0210AC20 8908a0e1
    add      r8, r8, #1               @ 0210AC24 018088e2
    cmp      r8, #5                   @ 0210AC28 050058e3
    lsr      sb, r0, #0x10            @ 0210AC2C 2098a0e1
    blt      sub_0210ABEC             @ 0210AC30 edffffba
loc_0210AC34:
    adds     r8, r4, #1               @ 0210AC34 018094e2
    mov      sl, #0x20                @ 0210AC38 20a0a0e3
    bmi      loc_0210AC94             @ 0210AC3C 1400004a
    cmp      r8, #6                   @ 0210AC40 060058e3
    bge      loc_0210AC94             @ 0210AC44 120000aa
    mov      sb, #0                   @ 0210AC48 0090a0e3

@ ======================================================================
@ sub_0210AC4C  [arm]  addr=0x0210AC4C size=0xF0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210AFFC, sub_0210AC4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210AC4C:
    .arm
    ldrh     r0, [r6, #0xa]           @ 0210AC4C ba00d6e1
    tst      sl, r0                   @ 0210AC50 00001ae1
    beq      loc_0210AC80             @ 0210AC54 0900000a
    mov      r0, r5                   @ 0210AC58 0500a0e1
    mov      r1, r4                   @ 0210AC5C 0410a0e1
    mov      r2, sb                   @ 0210AC60 0920a0e1
    mov      r3, r8                   @ 0210AC64 0830a0e1
    bl       sub_0210AFFC             @ 0210AC68 e30000eb
    add      r0, r7, r0, lsl #1       @ 0210AC6C 800087e0
    add      r0, r0, #0x100           @ 0210AC70 010c80e2
    ldrh     r1, [r0, #0x74]          @ 0210AC74 b417d0e1
    orr      r1, r1, #1               @ 0210AC78 011081e3
    strh     r1, [r0, #0x74]          @ 0210AC7C b417c0e1
loc_0210AC80:
    lsl      r0, sl, #0x11            @ 0210AC80 8a08a0e1
    add      sb, sb, #1               @ 0210AC84 019089e2
    cmp      sb, #5                   @ 0210AC88 050059e3
    lsr      sl, r0, #0x10            @ 0210AC8C 20a8a0e1
    blt      sub_0210AC4C             @ 0210AC90 edffffba
loc_0210AC94:
    adds     r2, r5, #1               @ 0210AC94 012095e2
    bmi      loc_0210ACD4             @ 0210AC98 0d00004a
    cmp      r2, #5                   @ 0210AC9C 050052e3
    bge      loc_0210ACD4             @ 0210ACA0 0b0000aa
    ldrh     r0, [r6, #0xa]           @ 0210ACA4 ba00d6e1
    tst      r0, #0x800               @ 0210ACA8 020b10e3
    beq      loc_0210ACD4             @ 0210ACAC 0800000a
    mov      r0, r5                   @ 0210ACB0 0500a0e1
    mov      r1, r4                   @ 0210ACB4 0410a0e1
    mov      r3, r4                   @ 0210ACB8 0430a0e1
    bl       sub_0210AFFC             @ 0210ACBC ce0000eb
    add      r0, r7, r0, lsl #1       @ 0210ACC0 800087e0
    add      r0, r0, #0x100           @ 0210ACC4 010c80e2
    ldrh     r1, [r0, #0x74]          @ 0210ACC8 b417d0e1
    orr      r1, r1, #1               @ 0210ACCC 011081e3
    strh     r1, [r0, #0x74]          @ 0210ACD0 b417c0e1
loc_0210ACD4:
    subs     r2, r5, #1               @ 0210ACD4 012055e2
    bmi      loc_0210AD14             @ 0210ACD8 0d00004a
    cmp      r2, #5                   @ 0210ACDC 050052e3
    bge      loc_0210AD14             @ 0210ACE0 0b0000aa
    ldrh     r0, [r6, #0xa]           @ 0210ACE4 ba00d6e1
    tst      r0, #0x400               @ 0210ACE8 010b10e3
    beq      loc_0210AD14             @ 0210ACEC 0800000a
    mov      r0, r5                   @ 0210ACF0 0500a0e1
    mov      r1, r4                   @ 0210ACF4 0410a0e1
    mov      r3, r4                   @ 0210ACF8 0430a0e1
    bl       sub_0210AFFC             @ 0210ACFC be0000eb
    add      r0, r7, r0, lsl #1       @ 0210AD00 800087e0
    add      r0, r0, #0x100           @ 0210AD04 010c80e2
    ldrh     r1, [r0, #0x74]          @ 0210AD08 b417d0e1
    orr      r1, r1, #1               @ 0210AD0C 011081e3
    strh     r1, [r0, #0x74]          @ 0210AD10 b417c0e1
loc_0210AD14:
    ldr      r0, [sp]                 @ 0210AD14 00009de5
    mov      r1, #0xc                 @ 0210AD18 0c10a0e3
    add      fp, fp, #1               @ 0210AD1C 01b08be2
    mla      r0, fp, r1, r0           @ 0210AD20 9b0120e0
    ldrsb    r2, [r0, #2]             @ 0210AD24 d220d0e1
    sub      r0, r1, #0xd             @ 0210AD28 0d0041e2
    cmp      r2, r0                   @ 0210AD2C 000052e1
    bne      loc_0210ABBC             @ 0210AD30 a1ffff1a
loc_0210AD34:
    mov      r0, #1                   @ 0210AD34 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210AD38 f88fbde8

@ ======================================================================
@ sub_0210AD3C  [arm]  addr=0x0210AD3C size=0xA8  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210AD3C:
    .arm
    push     {r4, r5, r6, lr}         @ 0210AD3C 70402de9
    ldrsb    r5, [r1, #1]             @ 0210AD40 d150d1e1
    mov      r6, r0                   @ 0210AD44 0060a0e1
    ldrsb    r4, [r2, #1]             @ 0210AD48 d140d2e1
    add      ip, r6, #0xc             @ 0210AD4C 0cc086e2
    mov      r3, #0x3c                @ 0210AD50 3c30a0e3
    mla      r0, r5, r3, ip           @ 0210AD54 95c320e0
    mla      r5, r4, r3, ip           @ 0210AD58 94c325e0
    ldrsb    r4, [r1]                 @ 0210AD5C d040d1e1
    mov      r1, #0xc                 @ 0210AD60 0c10a0e3
    ldrsb    r3, [r2]                 @ 0210AD64 d030d2e1
    smulbb   r4, r4, r1               @ 0210AD68 840164e1
    ldrh     r2, [r0, r4]             @ 0210AD6C b42090e1
    add      r4, r0, r4               @ 0210AD70 044080e0
    mla      r5, r3, r1, r5           @ 0210AD74 935125e0
    ands     r0, r2, #1               @ 0210AD78 010012e2
    cmpne    r0, #0                   @ 0210AD7C 00005013
    moveq    r0, #0                   @ 0210AD80 0000a003
    popeq    {r4, r5, r6, pc}         @ 0210AD84 7080bd08
    ldr      r0, [r4, #4]             @ 0210AD88 040094e5
    ldrsb    r0, [r0, #2]             @ 0210AD8C d200d0e1
    cmp      r0, #0                   @ 0210AD90 000050e3
    ldrne    r0, [r5, #4]             @ 0210AD94 04009515
    ldrsbne  r0, [r0, #2]             @ 0210AD98 d200d011
    cmpne    r0, #0                   @ 0210AD9C 00005013
    movne    r0, #0                   @ 0210ADA0 0000a013
    popne    {r4, r5, r6, pc}         @ 0210ADA4 7080bd18
    .thumb
loc_0210ADA8:
    movs     r6, r0                   @ 0210ADA8 0600
    b        loc_0210B0EE             @ 0210ADAA a0e1
    .word    0xE1A01004          @ 0210ADAC
    .word    0xE1A02005          @ 0210ADB0
    .word    0xEB00000A          @ 0210ADB4
    .word    0xE3500000          @ 0210ADB8
    .word    0x03A00000          @ 0210ADBC
    .word    0x08BD8070          @ 0210ADC0
    .word    0xE1A00006          @ 0210ADC4
    .word    0xE1A01005          @ 0210ADC8
    .word    0xE1A02004          @ 0210ADCC
    .word    0xEB000003          @ 0210ADD0
    .word    0xE3500000          @ 0210ADD4
    .word    0x13A00001          @ 0210ADD8
    .word    0x03A00000          @ 0210ADDC
    .word    0xE8BD8070          @ 0210ADE0

@ ======================================================================
@ sub_0210ADE4  [arm]  addr=0x0210ADE4 size=0x1E8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210ADE4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210ADE4 f0412de9
    mov      r6, r1                   @ 0210ADE8 0160a0e1
    ldrh     r1, [r6, #8]             @ 0210ADEC b810d6e1
    mov      r7, r0                   @ 0210ADF0 0070a0e1
    mov      r5, r2                   @ 0210ADF4 0250a0e1
    lsl      r0, r1, #0x11            @ 0210ADF8 8108a0e1
    lsr      r0, r0, #0x1f            @ 0210ADFC a00fa0e1
    cmp      r0, #1                   @ 0210AE00 010050e3
    ldr      r4, [r7]                 @ 0210AE04 004097e5
    mov      r8, #0                   @ 0210AE08 0080a0e3
    bne      loc_0210AE20             @ 0210AE0C 0300001a
    lsl      r0, r1, #0x10            @ 0210AE10 0108a0e1
    lsrs     r0, r0, #0x1f            @ 0210AE14 a00fb0e1
    moveq    r0, r8                   @ 0210AE18 0800a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210AE1C f081bd08
loc_0210AE20:
    ldrh     r0, [r6, #0xa]           @ 0210AE20 ba00d6e1
    lsl      r1, r0, #0x11            @ 0210AE24 8018a0e1
    lsr      r1, r1, #0x1f            @ 0210AE28 a11fa0e1
    cmp      r1, #1                   @ 0210AE2C 010051e3
    bne      loc_0210AE44             @ 0210AE30 0300001a
    lsl      r0, r0, #0x10            @ 0210AE34 0008a0e1
    lsrs     r0, r0, #0x1f            @ 0210AE38 a00fb0e1
    moveq    r0, #0                   @ 0210AE3C 0000a003
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210AE40 f081bd08
loc_0210AE44:
    ldr      r0, [r6, #4]             @ 0210AE44 040096e5
    ldrsb    r1, [r0, #2]             @ 0210AE48 d210d0e1
    cmp      r1, #3                   @ 0210AE4C 030051e3
    addls    pc, pc, r1, lsl #2       @ 0210AE50 01f18f90
    b        loc_0210AFBC             @ 0210AE54 580000ea
    .word    0xEA000002          @ 0210AE58
    .word    0xEA000003          @ 0210AE5C
    .word    0xEA000002          @ 0210AE60
    .word    0xEA000027          @ 0210AE64
    .word    0xE3A00001          @ 0210AE68
    .word    0xE8BD81F0          @ 0210AE6C
    .word    0xEBFF1232          @ 0210AE70
    .word    0xE3500002          @ 0210AE74
    .word    0x13A00000          @ 0210AE78
    .word    0x18BD81F0          @ 0210AE7C
    .word    0xE5961004          @ 0210AE80
    .word    0xE5952004          @ 0210AE84
    .word    0xE1A00004          @ 0210AE88
    .word    0xEBFF11DB          @ 0210AE8C
    .word    0xE1D010D2          @ 0210AE90
    .word    0xE3510000          @ 0210AE94
    .word    0x13A00000          @ 0210AE98
    .word    0x18BD81F0          @ 0210AE9C
    .word    0xE1D020D1          @ 0210AEA0
    .word    0xE287300C          @ 0210AEA4
    .word    0xE3A0103C          @ 0210AEA8
    .word    0xE0233192          @ 0210AEAC
    .word    0xE1D010D0          @ 0210AEB0
    .word    0xE3A0000C          @ 0210AEB4
    .word    0xE0223091          @ 0210AEB8
    .word    0xE1D200B8          @ 0210AEBC
    .word    0xE1A01880          @ 0210AEC0
    .word    0xE1A01FA1          @ 0210AEC4
    .word    0xE3510001          @ 0210AEC8
    .word    0x1A000003          @ 0210AECC
    .word    0xE1A00800          @ 0210AED0
    .word    0xE1B00FA0          @ 0210AED4
    .word    0x03A00000          @ 0210AED8
    .word    0x08BD81F0          @ 0210AEDC
    .word    0xE1D200BA          @ 0210AEE0
    .word    0xE1A01880          @ 0210AEE4
    .word    0xE1A01FA1          @ 0210AEE8
    .word    0xE3510001          @ 0210AEEC
    .word    0x1A000033          @ 0210AEF0
    .word    0xE1A00800          @ 0210AEF4
    .word    0xE1B00FA0          @ 0210AEF8
    .word    0x1A000030          @ 0210AEFC
    .word    0xE3A00000          @ 0210AF00
    .word    0xE8BD81F0          @ 0210AF04
    .word    0xEBFF120C          @ 0210AF08
    .word    0xE3500001          @ 0210AF0C
    .word    0x13A00000          @ 0210AF10
    .word    0x18BD81F0          @ 0210AF14
    .word    0xE5962004          @ 0210AF18
    .word    0xE1D200F6          @ 0210AF1C
    .word    0xE1D210D8          @ 0210AF20
    .word    0xE1D220D9          @ 0210AF24
    .word    0xEBFF118C          @ 0210AF28
    .word    0xE1B04000          @ 0210AF2C
    .word    0x03A00000          @ 0210AF30
    .word    0x08BD81F0          @ 0210AF34
    .word    0xE1D410D2          @ 0210AF38
    .word    0xE3510003          @ 0210AF3C
    .word    0x13A00000          @ 0210AF40
    .word    0x18BD81F0          @ 0210AF44
    .word    0xEBFF11FC          @ 0210AF48
    .word    0xE3500001          @ 0210AF4C
    .word    0x13A00000          @ 0210AF50
    .word    0x18BD81F0          @ 0210AF54
    .word    0xE1D400F4          @ 0210AF58
    .word    0xE3500000          @ 0210AF5C
    .word    0xBA000003          @ 0210AF60
    .word    0xEBFE898E          @ 0210AF64
    .word    0xE3500000          @ 0210AF68
    .word    0x03A00000          @ 0210AF6C
    .word    0x08BD81F0          @ 0210AF70
    .word    0xE5960004          @ 0210AF74
    .word    0xE1A01004          @ 0210AF78
    .word    0xE1D000F6          @ 0210AF7C
    .word    0xE1A02008          @ 0210AF80
    .word    0xEBFF119D          @ 0210AF84
    .word    0xE3500000          @ 0210AF88
    .word    0x01A00008          @ 0210AF8C
    .word    0x08BD81F0          @ 0210AF90
    .word    0xE1D010D2          @ 0210AF94
    .word    0xE3510000          @ 0210AF98
    .word    0x11A00008          @ 0210AF9C
    .word    0x18BD81F0          @ 0210AFA0
    .word    0xE1D000F4          @ 0210AFA4
    .word    0xEBFE89AD          @ 0210AFA8
    .word    0xE3500000          @ 0210AFAC
    .word    0xDA000003          @ 0210AFB0
    .word    0xE1A00008          @ 0210AFB4
    .word    0xE8BD81F0          @ 0210AFB8
loc_0210AFBC:
    mov      r0, #0                   @ 0210AFBC 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0210AFC0 f081bde8
    .word    0xE3A00001          @ 0210AFC4
    .word    0xE8BD81F0          @ 0210AFC8

@ ======================================================================
@ sub_0210AFCC  [arm]  addr=0x0210AFCC size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210AFCC:
    .arm
    cmp      r3, #0                   @ 0210AFCC 000053e3
    bne      loc_0210AFE8             @ 0210AFD0 0400001a
    tst      r0, r1                   @ 0210AFD4 010010e1
    mvnne    ip, r1                   @ 0210AFD8 01c0e011
    lslne    ip, ip, #0x10            @ 0210AFDC 0cc8a011
    andne    r0, r0, ip, lsr #16      @ 0210AFE0 2c080010
    orr      r0, r0, r2               @ 0210AFE4 020080e1
loc_0210AFE8:
    cmp      r3, #1                   @ 0210AFE8 010053e3
    bxne     lr                       @ 0210AFEC 1eff2f11
    tst      r0, r2                   @ 0210AFF0 020010e1
    orreq    r0, r0, r1               @ 0210AFF4 01008001
    bx       lr                       @ 0210AFF8 1eff2fe1

@ ======================================================================
@ sub_0210AFFC  [arm]  addr=0x0210AFFC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210B020
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210AFFC:
    .arm
    push     {r4, r5, r6, lr}         @ 0210AFFC 70402de9
    cmp      r0, r2                   @ 0210B000 020050e1
    ble      sub_0210B020             @ 0210B004 050000da
    sub      r0, r2, r0               @ 0210B008 000042e0
    sub      r1, r3, r1               @ 0210B00C 011043e0
    sub      r2, r2, r0               @ 0210B010 002042e0
    sub      r3, r3, r1               @ 0210B014 013043e0
    add      r0, r0, r2               @ 0210B018 020080e0
    add      r1, r1, r3               @ 0210B01C 031081e0

@ ======================================================================
@ sub_0210B020  [arm]  addr=0x0210B020 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B020:
    .arm
    ldr      lr, [pc, #0x68]          @ 0210B020 68e09fe5 | ptr 0x021455C8
    mov      r5, #0                   @ 0210B024 0050a0e3

@ ======================================================================
@ sub_0210B028  [arm]  addr=0x0210B028 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210B028
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B028:
    .arm
    rsb      ip, r5, r5, lsl #3       @ 0210B028 85c165e0
    ldrsb    r6, [lr, ip]             @ 0210B02C dc609ee1
    add      r4, lr, ip               @ 0210B030 0c408ee0
    cmp      r6, r0                   @ 0210B034 000056e1
    ldrsbeq  ip, [r4, #1]             @ 0210B038 d1c0d401
    cmpeq    ip, r1                   @ 0210B03C 01005c01
    ldrsbeq  ip, [r4, #2]             @ 0210B040 d2c0d401
    cmpeq    ip, r2                   @ 0210B044 02005c01
    ldrsbeq  ip, [r4, #3]             @ 0210B048 d3c0d401
    cmpeq    ip, r3                   @ 0210B04C 03005c01
    moveq    r0, r5                   @ 0210B050 0500a001
    popeq    {r4, r5, r6, pc}         @ 0210B054 7080bd08
    cmp      r6, r2                   @ 0210B058 020056e1
    ldrsbeq  ip, [r4, #1]             @ 0210B05C d1c0d401
    cmpeq    ip, r3                   @ 0210B060 03005c01
    ldrsbeq  ip, [r4, #2]             @ 0210B064 d2c0d401
    cmpeq    ip, r0                   @ 0210B068 00005c01
    ldrsbeq  ip, [r4, #3]             @ 0210B06C d3c0d401
    cmpeq    ip, r1                   @ 0210B070 01005c01
    moveq    r0, r5                   @ 0210B074 0500a001
    popeq    {r4, r5, r6, pc}         @ 0210B078 7080bd08
    add      r5, r5, #1               @ 0210B07C 015085e2
    cmp      r5, #0x53                @ 0210B080 530055e3
    blt      sub_0210B028             @ 0210B084 e7ffffba
    mvn      r0, #0                   @ 0210B088 0000e0e3
    pop      {r4, r5, r6, pc}         @ 0210B08C 7080bde8
    .word    0x021455C8          @ 0210B090

@ ======================================================================
@ sub_0210B094  [arm]  addr=0x0210B094 size=0x68  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B094:
    .arm
    push     {r3, lr}                 @ 0210B094 08402de9
    cmp      r0, #0x53                @ 0210B098 530050e3
    movhs    r0, #0                   @ 0210B09C 0000a023
    pophs    {r3, pc}                 @ 0210B0A0 0880bd28
    cmp      r1, #0                   @ 0210B0A4 000051e3
    beq      loc_0210B0C8             @ 0210B0A8 0600000a
    ldr      ip, [pc, #0x40]          @ 0210B0AC 40c09fe5 | ptr 0x021455C8
    rsb      lr, r0, r0, lsl #3       @ 0210B0B0 80e160e0
    add      r3, ip, lr               @ 0210B0B4 0e308ce0
    ldrb     ip, [ip, lr]             @ 0210B0B8 0ec0dce7
    ldrb     r3, [r3, #1]             @ 0210B0BC 0130d3e5
    strb     ip, [r1]                 @ 0210B0C0 00c0c1e5
    strb     r3, [r1, #1]             @ 0210B0C4 0130c1e5
loc_0210B0C8:
    cmp      r2, #0                   @ 0210B0C8 000052e3
    beq      loc_0210B0EC             @ 0210B0CC 0600000a
    ldr      r1, [pc, #0x20]          @ 0210B0D0 20109fe5 | ptr 0x021455CA
    rsb      r3, r0, r0, lsl #3       @ 0210B0D4 803160e0
    add      r0, r1, r3               @ 0210B0D8 030081e0
    ldrb     r1, [r1, r3]             @ 0210B0DC 0310d1e7
    ldrb     r0, [r0, #1]             @ 0210B0E0 0100d0e5
    strb     r1, [r2]                 @ 0210B0E4 0010c2e5
    strb     r0, [r2, #1]             @ 0210B0E8 0100c2e5
loc_0210B0EC:
    mov      r0, #1                   @ 0210B0EC 0100a0e3
    pop      {r3, pc}                 @ 0210B0F0 0880bde8
    .word    0x021455C8          @ 0210B0F4
    .word    0x021455CA          @ 0210B0F8

@ ======================================================================
@ sub_0210B0FC  [arm]  addr=0x0210B0FC size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210B0FC:
    .arm
    mov      r2, #0x12                @ 0210B0FC 1220a0e3
    mul      ip, r1, r2               @ 0210B100 91020ce0
    ldr      r1, [pc, #0x24]          @ 0210B104 24109fe5 | ptr 0x0214555E
    ldr      r2, [pc, #0x24]          @ 0210B108 24209fe5 | ptr 0x02145564
    ldrsb    r3, [r1, ip]             @ 0210B10C dc3091e1
    lsl      r1, r0, #1               @ 0210B110 8010a0e1
    add      r0, r2, ip               @ 0210B114 0c0082e0
    ldrsb    r1, [r1, r0]             @ 0210B118 d01091e1
    lsl      r0, r3, #3               @ 0210B11C 8301a0e1
    add      r0, r0, r0, lsr #31      @ 0210B120 a00f80e0
    lsl      r1, r1, #3               @ 0210B124 8111a0e1
    add      r0, r1, r0, asr #1       @ 0210B128 c00081e0
    bx       lr                       @ 0210B12C 1eff2fe1
    .word    0x0214555E          @ 0210B130
    .word    0x02145564          @ 0210B134

@ ======================================================================
@ sub_0210B138  [arm]  addr=0x0210B138 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210B138:
    .arm
    mov      r2, #0x12                @ 0210B138 1220a0e3
    mul      ip, r1, r2               @ 0210B13C 91020ce0
    ldr      r1, [pc, #0x24]          @ 0210B140 24109fe5 | ptr 0x0214555F
    ldr      r2, [pc, #0x24]          @ 0210B144 24209fe5 | ptr 0x02145565
    ldrsb    r3, [r1, ip]             @ 0210B148 dc3091e1
    lsl      r1, r0, #1               @ 0210B14C 8010a0e1
    add      r0, r2, ip               @ 0210B150 0c0082e0
    ldrsb    r1, [r1, r0]             @ 0210B154 d01091e1
    lsl      r0, r3, #3               @ 0210B158 8301a0e1
    add      r0, r0, r0, lsr #31      @ 0210B15C a00f80e0
    lsl      r1, r1, #3               @ 0210B160 8111a0e1
    add      r0, r1, r0, asr #1       @ 0210B164 c00081e0
    bx       lr                       @ 0210B168 1eff2fe1
    .word    0x0214555F          @ 0210B16C
    .word    0x02145565          @ 0210B170

@ ======================================================================
@ sub_0210B174  [arm]  addr=0x0210B174 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B174:
    .arm
    ldr      r2, [pc, #8]             @ 0210B174 08209fe5 | ptr 0x0214555C
    mov      r1, #0x12                @ 0210B178 1210a0e3
    mla      r0, r1, r0, r2           @ 0210B17C 912020e0
    bx       lr                       @ 0210B180 1eff2fe1
    .word    0x0214555C          @ 0210B184

@ ======================================================================
@ thunk_0210B188  [arm]  addr=0x0210B188 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0210B188:
    .arm
    ldr      r1, [pc, #4]             @ 0210B188 04109fe5 | ptr 0x02145508
    add      r0, r1, r0, lsl #2       @ 0210B18C 000181e0
    bx       lr                       @ 0210B190 1eff2fe1
    .word    0x02145508          @ 0210B194

@ ======================================================================
@ sub_0210B198  [arm]  addr=0x0210B198 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B198:
    .arm
    ldr      r1, [pc, #8]             @ 0210B198 08109fe5 | ptr 0x021455C8
    rsb      r0, r0, r0, lsl #3       @ 0210B19C 800160e0
    add      r0, r1, r0               @ 0210B1A0 000081e0
    bx       lr                       @ 0210B1A4 1eff2fe1
    .word    0x021455C8          @ 0210B1A8

@ ======================================================================
@ sub_0210B1AC  [arm]  addr=0x0210B1AC size=0x28  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210B1AC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210B1AC f84f2de9
    mvn      r5, #0                   @ 0210B1B0 0050e0e3
    mov      r8, r5                   @ 0210B1B4 0580a0e1
    cmp      r2, #0                   @ 0210B1B8 000052e3
    mulne    r8, r2, r2               @ 0210B1BC 92020810
    mov      sl, r0                   @ 0210B1C0 00a0a0e1
    mov      sb, r1                   @ 0210B1C4 0190a0e1
    str      r3, [sp]                 @ 0210B1C8 00308de5
    mov      fp, r5                   @ 0210B1CC 05b0a0e1
    mov      r7, #0                   @ 0210B1D0 0070a0e3

@ ======================================================================
@ sub_0210B1D4  [arm]  addr=0x0210B1D4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B1D4:
    .arm
    mov      r6, #0                   @ 0210B1D4 0060a0e3

@ ======================================================================
@ sub_0210B1D8  [arm]  addr=0x0210B1D8 size=0x88  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210B0FC, sub_0210B138, sub_0210B1D8, sub_0210B1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B1D8:
    .arm
    mov      r0, r6                   @ 0210B1D8 0600a0e1
    mov      r1, r7                   @ 0210B1DC 0710a0e1
    bl       sub_0210B0FC             @ 0210B1E0 c5ffffeb
    mov      r4, r0                   @ 0210B1E4 0040a0e1
    mov      r0, r6                   @ 0210B1E8 0600a0e1
    mov      r1, r7                   @ 0210B1EC 0710a0e1
    bl       sub_0210B138             @ 0210B1F0 d0ffffeb
    sub      r1, r0, sb, asr #12      @ 0210B1F4 491640e0
    mul      r0, r1, r1               @ 0210B1F8 910100e0
    sub      r1, r4, sl, asr #12      @ 0210B1FC 4a1644e0
    mla      r0, r1, r1, r0           @ 0210B200 910120e0
    cmp      r0, r8                   @ 0210B204 080050e1
    movlo    r5, r6                   @ 0210B208 0650a031
    add      r6, r6, #1               @ 0210B20C 016086e2
    movlo    fp, r7                   @ 0210B210 07b0a031
    movlo    r8, r0                   @ 0210B214 0080a031
    cmp      r6, #5                   @ 0210B218 050056e3
    blt      sub_0210B1D8             @ 0210B21C edffffba
    add      r7, r7, #1               @ 0210B220 017087e2
    cmp      r7, #6                   @ 0210B224 060057e3
    blt      sub_0210B1D4             @ 0210B228 e9ffffba
    mvn      r0, #0                   @ 0210B22C 0000e0e3
    cmp      r5, r0                   @ 0210B230 000055e1
    cmpne    fp, r0                   @ 0210B234 00005b11
    moveq    r0, #0                   @ 0210B238 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210B23C f88fbd08
    ldr      r0, [sp]                 @ 0210B240 00009de5
    cmp      r0, #0                   @ 0210B244 000050e3
    strne    r5, [r0]                 @ 0210B248 00508015
    ldr      r0, [sp, #0x28]          @ 0210B24C 28009de5
    cmp      r0, #0                   @ 0210B250 000050e3
    strne    fp, [r0]                 @ 0210B254 00b08015
    mov      r0, #1                   @ 0210B258 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210B25C f88fbde8

@ ======================================================================
@ sub_0210B260  [arm]  addr=0x0210B260 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, mi_cpu_fill8, sub_020A9410, sub_020AA608, sub_0210B56C, sub_0210B2D0
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210B260:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0210B260 f8402de9
    ldr      r3, [pc, #0x60]          @ 0210B264 60309fe5
    mov      r7, r0                   @ 0210B268 0070a0e1
    ldr      r0, [r3]                 @ 0210B26C 000093e5
    mov      r6, r1                   @ 0210B270 0160a0e1
    mov      r5, r2                   @ 0210B274 0250a0e1
    mov      r1, #0x21c               @ 0210B278 871fa0e3
    mov      r2, #4                   @ 0210B27C 0420a0e3
    bl       heap_alloc               @ 0210B280 1175fceb
    movs     r4, r0                   @ 0210B284 0040b0e1
    beq      loc_0210B290             @ 0210B288 0000000a
    bl       alloc_count_inc          @ 0210B28C a1bbfdeb
loc_0210B290:
    mov      r0, r4                   @ 0210B290 0400a0e1
    mov      r1, #0                   @ 0210B294 0010a0e3
    mov      r2, #0x21c               @ 0210B298 872fa0e3
    bl       mi_cpu_fill8             @ 0210B29C 39f3fbeb
    bl       sub_020A9410             @ 0210B2A0 5a78feeb
    bl       sub_020AA608             @ 0210B2A4 d77cfeeb
    mov      r1, r7                   @ 0210B2A8 0710a0e1
    mov      r2, r6                   @ 0210B2AC 0620a0e1
    mov      r3, r5                   @ 0210B2B0 0530a0e1
    mov      r0, r4                   @ 0210B2B4 0400a0e1
    bl       sub_0210B56C             @ 0210B2B8 ab0000eb
    mov      r0, r4                   @ 0210B2BC 0400a0e1
    bl       sub_0210B2D0             @ 0210B2C0 020000eb
    mov      r0, r4                   @ 0210B2C4 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 0210B2C8 f880bde8
    .word    0x02173614          @ 0210B2CC

@ ======================================================================
@ sub_0210B2D0  [arm]  addr=0x0210B2D0 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079BE8, sub_020A9970, sub_0207FB50, sub_0210BD18
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210B2D0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0210B2D0 f0472de9
    mov      sl, r0                   @ 0210B2D4 00a0a0e1
    ldr      r1, [sl, #8]             @ 0210B2D8 08109ae5
    ldr      r0, [sl, #0x10]          @ 0210B2DC 10009ae5
    cmp      r0, r1                   @ 0210B2E0 010050e1
    beq      loc_0210B2F8             @ 0210B2E4 0300000a
    mov      r2, #0x1000              @ 0210B2E8 012aa0e3
    rsb      r2, r2, #0               @ 0210B2EC 002062e2
    bl       sub_02079BE8             @ 0210B2F0 3cbafdeb
    str      r0, [sl, #0x10]          @ 0210B2F4 10008ae5
loc_0210B2F8:
    ldr      r1, [sl, #0xc]           @ 0210B2F8 0c109ae5
    ldr      r0, [sl, #0x14]          @ 0210B2FC 14009ae5
    cmp      r0, r1                   @ 0210B300 010050e1
    beq      loc_0210B318             @ 0210B304 0300000a
    mov      r2, #0x1000              @ 0210B308 012aa0e3
    rsb      r2, r2, #0               @ 0210B30C 002062e2
    bl       sub_02079BE8             @ 0210B310 34bafdeb
    str      r0, [sl, #0x14]          @ 0210B314 14008ae5
loc_0210B318:
    ldr      r1, [sl, #0x10]          @ 0210B318 10109ae5
    ldr      r0, [sl, #0x14]          @ 0210B31C 14009ae5
    asr      r1, r1, #0xc             @ 0210B320 4116a0e1
    asr      r0, r0, #0xc             @ 0210B324 4006a0e1
    sub      r3, r1, #0x80            @ 0210B328 803041e2
    sub      r1, r0, #0x120           @ 0210B32C 121e40e2
    ldr      r2, [sl, #0x1c]          @ 0210B330 1c209ae5
    lsl      r0, r3, #0x10            @ 0210B334 0308a0e1
    lsl      r1, r1, #0x10            @ 0210B338 0118a0e1
    cmp      r2, #0                   @ 0210B33C 000052e3
    asr      r6, r0, #0x10            @ 0210B340 4068a0e1
    asr      r7, r1, #0x10            @ 0210B344 4178a0e1
    beq      loc_0210B360             @ 0210B348 0400000a
    .thumb
    str      r4, [r7, #0x18]          @ 0210B34C bc61
    b        loc_0210B6D6             @ 0210B34E c2e1
    .word    0xE59A001C          @ 0210B350
    .word    0xE1C071BE          @ 0210B354
    .word    0xE59A001C          @ 0210B358
    .word    0xEBFE7983          @ 0210B35C
    .arm
loc_0210B360:
    ldr      r0, [sl, #0x18]          @ 0210B360 18009ae5
    cmp      r0, #0                   @ 0210B364 000050e3
    beq      loc_0210B384             @ 0210B368 0500000a
    strh     r6, [r0, #0x1c]          @ 0210B36C bc61c0e1
    ldr      r0, [sl, #0x18]          @ 0210B370 18009ae5
    add      r1, r7, #0xc0            @ 0210B374 c01087e2
    strh     r1, [r0, #0x1e]          @ 0210B378 be11c0e1
    ldr      r0, [sl, #0x18]          @ 0210B37C 18009ae5
    bl       sub_020A9970             @ 0210B380 7a79feeb
loc_0210B384:
    add      r0, r6, r6, lsr #31      @ 0210B384 a60f86e0
    asr      r8, r0, #1               @ 0210B388 c080a0e1
    add      r3, r7, r7, lsr #31      @ 0210B38C a73f87e0
    mov      r5, #0                   @ 0210B390 0050a0e3
    mov      r4, #1                   @ 0210B394 0140a0e3
    mov      r0, r5                   @ 0210B398 0500a0e1
    mov      r1, r4                   @ 0210B39C 0410a0e1
    mov      r2, r8                   @ 0210B3A0 0820a0e1
    asr      r3, r3, #1               @ 0210B3A4 c330a0e1
    bl       sub_0207FB50             @ 0210B3A8 e8d1fdeb
    add      sb, r7, #0xc0            @ 0210B3AC c09087e2
    add      r3, sb, sb, lsr #31      @ 0210B3B0 a93f89e0
    mov      r0, r4                   @ 0210B3B4 0400a0e1
    mov      r1, r4                   @ 0210B3B8 0410a0e1
    mov      r2, r8                   @ 0210B3BC 0820a0e1
    asr      r3, r3, #1               @ 0210B3C0 c330a0e1
    bl       sub_0207FB50             @ 0210B3C4 e1d1fdeb
    mov      r0, r5                   @ 0210B3C8 0500a0e1
    mov      r3, sb                   @ 0210B3CC 0930a0e1
    mov      r5, #4                   @ 0210B3D0 0450a0e3
    mov      r1, r5                   @ 0210B3D4 0510a0e1
    mov      r2, r6                   @ 0210B3D8 0620a0e1
    bl       sub_0207FB50             @ 0210B3DC dbd1fdeb
    mov      r1, r5                   @ 0210B3E0 0510a0e1
    mov      r2, r6                   @ 0210B3E4 0620a0e1
    mov      r3, r7                   @ 0210B3E8 0730a0e1
    mov      r0, r4                   @ 0210B3EC 0400a0e1
    bl       sub_0207FB50             @ 0210B3F0 d6d1fdeb
    mov      r0, sl                   @ 0210B3F4 0a00a0e1
    bl       sub_0210BD18             @ 0210B3F8 460200eb
    mov      r0, r4                   @ 0210B3FC 0400a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210B400 f087bde8

@ ======================================================================
@ sub_0210B404  [arm]  addr=0x0210B404 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210B844, alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210B404:
    .arm
    push     {r4, lr}                 @ 0210B404 10402de9
    mov      r4, r0                   @ 0210B408 0040a0e1
    bl       sub_0210B844             @ 0210B40C 0c0100eb
    cmp      r4, #0                   @ 0210B410 000054e3
    beq      loc_0210B41C             @ 0210B414 0000000a
    bl       alloc_count_dec          @ 0210B418 44bbfdeb
loc_0210B41C:
    ldr      r0, [pc, #0x10]          @ 0210B41C 10009fe5
    mov      r1, r4                   @ 0210B420 0410a0e1
    ldr      r0, [r0]                 @ 0210B424 000090e5
    bl       heap_free                @ 0210B428 b374fceb
    mov      r0, #1                   @ 0210B42C 0100a0e3
    pop      {r4, pc}                 @ 0210B430 1080bde8
    .word    0x02173614          @ 0210B434

@ ======================================================================
@ sub_0210B438  [arm]  addr=0x0210B438 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210B0FC, sub_0210B138
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210B438:
    .arm
    push     {r4, lr}                 @ 0210B438 10402de9
    cmp      r1, #5                   @ 0210B43C 050051e3
    mov      r4, r0                   @ 0210B440 0040a0e1
    movgt    r1, #5                   @ 0210B444 0510a0c3
    bgt      loc_0210B454             @ 0210B448 010000ca
    cmp      r1, #0                   @ 0210B44C 000051e3
    movlt    r1, #0                   @ 0210B450 0010a0b3
loc_0210B454:
    cmp      r2, #6                   @ 0210B454 060052e3
    movgt    r2, #6                   @ 0210B458 0620a0c3
    bgt      loc_0210B468             @ 0210B45C 010000ca
    cmp      r2, #0                   @ 0210B460 000052e3
    movlt    r2, #0                   @ 0210B464 0020a0b3
loc_0210B468:
    strb     r1, [r4, #4]             @ 0210B468 0410c4e5
    strb     r2, [r4, #5]             @ 0210B46C 0520c4e5
    ldrsb    r0, [r4, #4]             @ 0210B470 d400d4e1
    ldrsb    r1, [r4, #5]             @ 0210B474 d510d4e1
    bl       sub_0210B0FC             @ 0210B478 1fffffeb
    lsl      r2, r0, #0xc             @ 0210B47C 0026a0e1
    ldrsb    r0, [r4, #4]             @ 0210B480 d400d4e1
    ldrsb    r1, [r4, #5]             @ 0210B484 d510d4e1
    str      r2, [r4, #8]             @ 0210B488 082084e5
    bl       sub_0210B138             @ 0210B48C 29ffffeb
    lsl      r0, r0, #0xc             @ 0210B490 0006a0e1
    str      r0, [r4, #0xc]           @ 0210B494 0c0084e5
    mov      r0, #1                   @ 0210B498 0100a0e3
    pop      {r4, pc}                 @ 0210B49C 1080bde8

@ ======================================================================
@ sub_0210B4A0  [arm]  addr=0x0210B4A0 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B4A0:
    .arm
    lsl      r3, r1, #0xc             @ 0210B4A0 0136a0e1
    lsl      r1, r2, #0xc             @ 0210B4A4 0216a0e1
    str      r3, [r0, #8]             @ 0210B4A8 083080e5
    str      r1, [r0, #0xc]           @ 0210B4AC 0c1080e5
    mov      r0, #1                   @ 0210B4B0 0100a0e3
    bx       lr                       @ 0210B4B4 1eff2fe1

@ ======================================================================
@ sub_0210B4B8  [arm]  addr=0x0210B4B8 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B4B8:
    .arm
    ldr      r2, [r0, #0x10]          @ 0210B4B8 102090e5
    ldr      r1, [r0, #8]             @ 0210B4BC 081090e5
    cmp      r2, r1                   @ 0210B4C0 010052e1
    bne      loc_0210B4DC             @ 0210B4C4 0400001a
    ldr      r1, [r0, #0x14]          @ 0210B4C8 141090e5
    ldr      r0, [r0, #0xc]           @ 0210B4CC 0c0090e5
    cmp      r1, r0                   @ 0210B4D0 000051e1
    movne    r0, #1                   @ 0210B4D4 0100a013
    bxne     lr                       @ 0210B4D8 1eff2f11
loc_0210B4DC:
    mov      r0, #0                   @ 0210B4DC 0000a0e3
    bx       lr                       @ 0210B4E0 1eff2fe1

@ ======================================================================
@ sub_0210B4E4  [arm]  addr=0x0210B4E4 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210BFF8, sub_02084F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B4E4:
    .arm
    push     {r3, r4, r5, lr}         @ 0210B4E4 38402de9
    ldr      r4, [r0]                 @ 0210B4E8 004090e5
    mov      r3, #0x3c                @ 0210B4EC 3c30a0e3
    add      r4, r4, #0xc             @ 0210B4F0 0c4084e2
    mla      r3, r2, r3, r4           @ 0210B4F4 924323e0
    add      r4, r0, #0x34            @ 0210B4F8 344080e2
    mov      r0, #0x50                @ 0210B4FC 5000a0e3
    mla      ip, r2, r0, r4           @ 0210B500 92402ce0
    mov      r4, #0xc                 @ 0210B504 0c40a0e3
    mla      r0, r1, r4, r3           @ 0210B508 913420e0
    add      r5, ip, r1, lsl #4       @ 0210B50C 01528ce0
    bl       sub_0210BFF8             @ 0210B510 b80200eb
    strh     r0, [r5, #2]             @ 0210B514 b200c5e1
    ldr      r0, [r5, #8]             @ 0210B518 080095e5
    sub      r1, r4, #0xd             @ 0210B51C 0d1044e2
    cmp      r0, r1                   @ 0210B520 010050e1
    beq      loc_0210B530             @ 0210B524 0100000a
    ldrsh    r1, [r5, #2]             @ 0210B528 f210d5e1
    bl       sub_02084F00             @ 0210B52C 73e6fdeb
loc_0210B530:
    ldr      r0, [r5, #0xc]           @ 0210B530 0c0095e5
    cmn      r0, #1                   @ 0210B534 010070e3
    beq      loc_0210B544             @ 0210B538 0100000a
    ldrsh    r1, [r5, #2]             @ 0210B53C f210d5e1
    bl       sub_02084F00             @ 0210B540 6ee6fdeb
loc_0210B544:
    mov      r0, #1                   @ 0210B544 0100a0e3
    pop      {r3, r4, r5, pc}         @ 0210B548 3880bde8

@ ======================================================================
@ sub_0210B54C  [arm]  addr=0x0210B54C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C0B8
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210B54C:
    .arm
    push     {r4, lr}                 @ 0210B54C 10402de9
    mov      r4, #1                   @ 0210B550 0140a0e3
    mov      r2, r1                   @ 0210B554 0120a0e1
    mov      r1, r4                   @ 0210B558 0410a0e1
    mov      r3, #0                   @ 0210B55C 0030a0e3
    bl       sub_0210C0B8             @ 0210B560 d40200eb
    mov      r0, r4                   @ 0210B564 0400a0e1
    pop      {r4, pc}                 @ 0210B568 1080bde8

@ ======================================================================
@ sub_0210B56C  [arm]  addr=0x0210B56C size=0x2D8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02088138, sub_02087A8C, sub_02088194, sub_02087A48, sub_0208AC90, sub_020881FC, sub_0207D218
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B56C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210B56C f04f2de9
    sub      sp, sp, #0x1c            @ 0210B570 1cd04de2
    mov      r8, #0x30                @ 0210B574 3080a0e3
    mov      sl, r0                   @ 0210B578 00a0a0e1
    mov      sb, #0                   @ 0210B57C 0090a0e3
    mov      r0, r8                   @ 0210B580 0800a0e1
    str      r1, [sl]                 @ 0210B584 00108ae5
    strb     r2, [sl, #4]             @ 0210B588 0420cae5
    strb     r3, [sl, #5]             @ 0210B58C 0530cae5
    str      sb, [sl, #0x10]          @ 0210B590 10908ae5
    str      sb, [sl, #0x14]          @ 0210B594 14908ae5
    str      sb, [sl, #0x18]          @ 0210B598 18908ae5
    str      sb, [sl, #0x1c]          @ 0210B59C 1c908ae5
    bl       thunk_02088138           @ 0210B5A0 e4f2fdeb
    mov      r7, #0x55                @ 0210B5A4 5570a0e3
    mov      r0, r7                   @ 0210B5A8 0700a0e1
    bl       thunk_02088138           @ 0210B5AC e1f2fdeb
    mov      fp, #0x54                @ 0210B5B0 54b0a0e3
    mov      r0, fp                   @ 0210B5B4 0b00a0e1
    bl       thunk_02088138           @ 0210B5B8 def2fdeb
    ldr      r0, [pc, #0x27c]         @ 0210B5BC 7c029fe5 | ptr 0x02145810
    add      r5, sp, #0x10            @ 0210B5C0 10508de2
    ldrh     r2, [r0]                 @ 0210B5C4 b020d0e1
    ldrh     r1, [r0, #2]             @ 0210B5C8 b210d0e1
    add      r6, sp, #0x14            @ 0210B5CC 14608de2
    strh     r2, [sp, #0x14]          @ 0210B5D0 b421cde1
    strh     r1, [sp, #0x16]          @ 0210B5D4 b611cde1
    ldrh     r2, [r0, #4]             @ 0210B5D8 b420d0e1
    ldrh     r1, [r0, #6]             @ 0210B5DC b610d0e1
    mov      r4, #6                   @ 0210B5E0 0640a0e3
    mov      r0, r4                   @ 0210B5E4 0400a0e1
    strh     r2, [sp, #0x18]          @ 0210B5E8 b821cde1
    strh     r1, [sp, #0x1a]          @ 0210B5EC ba11cde1
    strh     sb, [r5]                 @ 0210B5F0 b090c5e1
    strh     sb, [r5, #2]             @ 0210B5F4 b290c5e1
    str      sb, [sp]                 @ 0210B5F8 00908de5
    str      sb, [sp, #4]             @ 0210B5FC 04908de5
    str      r6, [sp, #8]             @ 0210B600 08608de5
    str      r5, [sp, #0xc]           @ 0210B604 0c508de5
    mov      r1, #1                   @ 0210B608 0110a0e3
    mov      r2, #3                   @ 0210B60C 0320a0e3
    mov      r3, r8                   @ 0210B610 0830a0e1
    bl       sub_02087A8C             @ 0210B614 1cf1fdeb
    str      sb, [sp]                 @ 0210B618 00908de5
    str      sb, [sp, #4]             @ 0210B61C 04908de5
    str      r6, [sp, #8]             @ 0210B620 08608de5
    mov      r2, #3                   @ 0210B624 0320a0e3
    str      r5, [sp, #0xc]           @ 0210B628 0c508de5
    mov      r0, r4                   @ 0210B62C 0400a0e1
    mov      r1, sb                   @ 0210B630 0910a0e1
    mov      r3, r8                   @ 0210B634 0830a0e1
    bl       sub_02087A8C             @ 0210B638 13f1fdeb
    str      sb, [sp]                 @ 0210B63C 00908de5
    str      sb, [sp, #4]             @ 0210B640 04908de5
    str      r6, [sp, #8]             @ 0210B644 08608de5
    mov      r0, #2                   @ 0210B648 0200a0e3
    str      r5, [sp, #0xc]           @ 0210B64C 0c508de5
    mov      r1, #1                   @ 0210B650 0110a0e3
    mov      r2, r0                   @ 0210B654 0020a0e1
    mov      r3, r7                   @ 0210B658 0730a0e1
    bl       sub_02087A8C             @ 0210B65C 0af1fdeb
    str      sb, [sp]                 @ 0210B660 00908de5
    str      sb, [sp, #4]             @ 0210B664 04908de5
    mov      r0, #2                   @ 0210B668 0200a0e3
    str      r6, [sp, #8]             @ 0210B66C 08608de5
    mov      r2, r0                   @ 0210B670 0020a0e1
    mov      r1, sb                   @ 0210B674 0910a0e1
    mov      r3, r7                   @ 0210B678 0730a0e1
    str      r5, [sp, #0xc]           @ 0210B67C 0c508de5
    bl       sub_02087A8C             @ 0210B680 01f1fdeb
    mov      r0, r8                   @ 0210B684 0800a0e1
    bl       sub_02088194             @ 0210B688 c1f2fdeb
    str      r0, [sl, #0x20]          @ 0210B68C 20008ae5
    mov      r0, r7                   @ 0210B690 0700a0e1
    bl       sub_02088194             @ 0210B694 bef2fdeb
    str      r0, [sl, #0x24]          @ 0210B698 24008ae5
    mov      r5, #0xe                 @ 0210B69C 0e50a0e3
    stm      sp, {r5, sb}             @ 0210B6A0 20028de8
    str      sb, [sp, #8]             @ 0210B6A4 08908de5
    mov      r0, sb                   @ 0210B6A8 0900a0e1
    mov      r1, #1                   @ 0210B6AC 0110a0e3
    mov      r2, fp                   @ 0210B6B0 0b20a0e1
    mov      r3, sb                   @ 0210B6B4 0930a0e1
    bl       sub_02087A48             @ 0210B6B8 e2f0fdeb
    stm      sp, {r5, sb}             @ 0210B6BC 20028de8
    mov      r0, #1                   @ 0210B6C0 0100a0e3
    mov      r1, r0                   @ 0210B6C4 0010a0e1
    mov      r2, fp                   @ 0210B6C8 0b20a0e1
    mov      r3, sb                   @ 0210B6CC 0930a0e1
    str      sb, [sp, #8]             @ 0210B6D0 08908de5
    bl       sub_02087A48             @ 0210B6D4 dbf0fdeb
    mov      r5, #0xc000              @ 0210B6D8 0359a0e3
    mov      r6, #0xe8                @ 0210B6DC e860a0e3
    str      r5, [sp]                 @ 0210B6E0 00508de5
    mov      r0, #4                   @ 0210B6E4 0400a0e3
    mov      r1, r6                   @ 0210B6E8 0610a0e1
    mov      r2, #8                   @ 0210B6EC 0820a0e3
    mov      r3, #1                   @ 0210B6F0 0130a0e3
    bl       sub_0208AC90             @ 0210B6F4 65fdfdeb
    str      r0, [sl, #0x214]         @ 0210B6F8 14028ae5
    mov      r1, r6                   @ 0210B6FC 0610a0e1
    mov      r2, #8                   @ 0210B700 0820a0e3
    str      r5, [sp]                 @ 0210B704 00508de5
    mov      r0, r4                   @ 0210B708 0400a0e1
    mov      r3, #1                   @ 0210B70C 0130a0e3
    bl       sub_0208AC90             @ 0210B710 5efdfdeb
    str      r0, [sl, #0x218]         @ 0210B714 18028ae5
    mov      r0, fp                   @ 0210B718 0b00a0e1
    bl       sub_020881FC             @ 0210B71C b6f2fdeb
    mov      r0, r7                   @ 0210B720 0700a0e1
    bl       sub_020881FC             @ 0210B724 b4f2fdeb
    mov      r0, r8                   @ 0210B728 0800a0e1
    bl       sub_020881FC             @ 0210B72C b2f2fdeb
    mov      r4, #0x40                @ 0210B730 4040a0e3
    mov      r0, r4                   @ 0210B734 0400a0e1
    mov      r1, r4                   @ 0210B738 0410a0e1
    mov      r2, sb                   @ 0210B73C 0920a0e1
    mov      r3, sb                   @ 0210B740 0930a0e1
    bl       sub_0207D218             @ 0210B744 b3c6fdeb
    mov      r2, r0                   @ 0210B748 0020a0e1
    .thumb
loc_0210B74C:
    movs     r0, #0x28                @ 0210B74C 2820
    b        loc_0210B266             @ 0210B74E 8ae5
    .word    0xE282100C          @ 0210B750
    .word    0xE5922008          @ 0210B754
    .word    0xE1A00009          @ 0210B758
    .word    0xEBFBF1CB          @ 0210B75C
    .word    0xE1A00004          @ 0210B760
    .word    0xE1A01004          @ 0210B764
    .word    0xE1A02009          @ 0210B768
    .word    0xE1A03009          @ 0210B76C
    .word    0xEBFDC6A8          @ 0210B770
    .word    0xE1A01000          @ 0210B774
    .word    0xE58A102C          @ 0210B778
    .word    0xE5912008          @ 0210B77C
    .word    0xE1A00009          @ 0210B780
    .word    0xE281100C          @ 0210B784
    .word    0xEBFBF1C0          @ 0210B788
    .word    0xE3A01001          @ 0210B78C
    .word    0xE1A0000A          @ 0210B790
    .word    0xE1A02001          @ 0210B794
    .word    0xE1A03009          @ 0210B798
    .word    0xEB000245          @ 0210B79C
    .word    0xE59A1028          @ 0210B7A0
    .word    0xE59A202C          @ 0210B7A4
    .word    0xE3A00001          @ 0210B7A8
    .word    0xEBFE77B8          @ 0210B7AC
    .word    0xE58A001C          @ 0210B7B0
    .word    0xE59A1028          @ 0210B7B4
    .word    0xE59A202C          @ 0210B7B8
    .word    0xE1A00009          @ 0210B7BC
    .word    0xEBFE77B3          @ 0210B7C0
    .word    0xE58A0018          @ 0210B7C4
    .word    0xE1DA00D4          @ 0210B7C8
    .word    0xE3500000          @ 0210B7CC
    .word    0xBA000004          @ 0210B7D0
    .word    0xE3500005          @ 0210B7D4
    .word    0xAA000002          @ 0210B7D8
    .word    0xE1DA00D5          @ 0210B7DC
    .word    0xE3500006          @ 0210B7E0
    .word    0x3A000004          @ 0210B7E4
    .word    0xE59A0000          @ 0210B7E8
    .word    0xE28A2004          @ 0210B7EC
    .word    0xE5901008          @ 0210B7F0
    .word    0xE1D110F8          @ 0210B7F4
    .word    0xEB0001DC          @ 0210B7F8
    .word    0xE1DA00D4          @ 0210B7FC
    .word    0xE1DA10D5          @ 0210B800
    .word    0xEBFFFE3C          @ 0210B804
    .word    0xE1A02600          @ 0210B808
    .word    0xE1DA00D4          @ 0210B80C
    .word    0xE1DA10D5          @ 0210B810
    .word    0xE58A2010          @ 0210B814
    .word    0xEBFFFE46          @ 0210B818
    .word    0xE1A02600          @ 0210B81C
    .word    0xE59A1010          @ 0210B820
    .word    0xE1A0000A          @ 0210B824
    .word    0xE58A2014          @ 0210B828
    .word    0xE58A1008          @ 0210B82C
    .hword   0x200C              @ 0210B830
loc_0210B832:
    b        loc_0210B34A             @ 0210B832 8ae5
    .word    0xEB000027          @ 0210B834
    .word    0xE28DD01C          @ 0210B838
    .word    0xE8BD8FF0          @ 0210B83C
    .word    0x02145810          @ 0210B840

@ ======================================================================
@ sub_0210B844  [arm]  addr=0x0210B844 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BEB8, sub_0208AFC0, sub_020A97E8, alloc_count_dec, heap_free, sub_0207D22C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B844:
    .arm
    push     {r3, r4, r5, lr}         @ 0210B844 38402de9
    mov      r5, r0                   @ 0210B848 0050a0e1
    bl       sub_0210BEB8             @ 0210B84C 990100eb
    ldr      r0, [r5, #0x214]         @ 0210B850 140295e5
    bl       sub_0208AFC0             @ 0210B854 d9fdfdeb
    ldr      r0, [r5, #0x218]         @ 0210B858 180295e5
    bl       sub_0208AFC0             @ 0210B85C d7fdfdeb
    ldr      r0, [r5, #0x1c]          @ 0210B860 1c0095e5
    cmp      r0, #0                   @ 0210B864 000050e3
    beq      loc_0210B870             @ 0210B868 0000000a
    bl       sub_020A97E8             @ 0210B86C dd77feeb
loc_0210B870:
    ldr      r0, [r5, #0x18]          @ 0210B870 180095e5
    cmp      r0, #0                   @ 0210B874 000050e3
    beq      loc_0210B880             @ 0210B878 0000000a
    bl       sub_020A97E8             @ 0210B87C d977feeb
loc_0210B880:
    ldr      r4, [r5, #0x20]          @ 0210B880 204095e5
    cmp      r4, #0                   @ 0210B884 000054e3
    beq      loc_0210B890             @ 0210B888 0000000a
    bl       alloc_count_dec          @ 0210B88C 27bafdeb
loc_0210B890:
    ldr      r0, [pc, #0x3c]          @ 0210B890 3c009fe5
    mov      r1, r4                   @ 0210B894 0410a0e1
    ldr      r0, [r0]                 @ 0210B898 000090e5
    bl       heap_free                @ 0210B89C 9673fceb
    ldr      r4, [r5, #0x24]          @ 0210B8A0 244095e5
    cmp      r4, #0                   @ 0210B8A4 000054e3
    beq      loc_0210B8B0             @ 0210B8A8 0000000a
    bl       alloc_count_dec          @ 0210B8AC 1fbafdeb
loc_0210B8B0:
    ldr      r0, [pc, #0x1c]          @ 0210B8B0 1c009fe5
    mov      r1, r4                   @ 0210B8B4 0410a0e1
    ldr      r0, [r0]                 @ 0210B8B8 000090e5
    bl       heap_free                @ 0210B8BC 8e73fceb
    ldr      r0, [r5, #0x28]          @ 0210B8C0 280095e5
    bl       sub_0207D22C             @ 0210B8C4 58c6fdeb
    ldr      r0, [r5, #0x2c]          @ 0210B8C8 2c0095e5
    bl       sub_0207D22C             @ 0210B8CC 56c6fdeb
    pop      {r3, r4, r5, pc}         @ 0210B8D0 3880bde8
    .word    0x02173614          @ 0210B8D4

@ ======================================================================
@ sub_0210B8D8  [arm]  addr=0x0210B8D8 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210B8D8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210B8D8 f04f2de9
    sub      sp, sp, #0x3c            @ 0210B8DC 3cd04de2
    ldr      r1, [pc, #0x314]         @ 0210B8E0 14139fe5 | ptr 0x02145818
    mov      sl, r0                   @ 0210B8E4 00a0a0e1
    ldrh     r6, [r1]                 @ 0210B8E8 b060d1e1
    ldrh     r5, [r1, #2]             @ 0210B8EC b250d1e1
    ldrh     r4, [r1, #4]             @ 0210B8F0 b440d1e1
    ldrh     r3, [r1, #6]             @ 0210B8F4 b630d1e1
    ldrh     r2, [r1, #8]             @ 0210B8F8 b820d1e1
    ldrh     r0, [r1, #0xa]           @ 0210B8FC ba00d1e1
    strh     r4, [sp, #0x28]          @ 0210B900 b842cde1
    strh     r6, [sp, #0x24]          @ 0210B904 b462cde1
    strh     r5, [sp, #0x26]          @ 0210B908 b652cde1
    strh     r3, [sp, #0x2a]          @ 0210B90C ba32cde1
    strh     r2, [sp, #0x2c]          @ 0210B910 bc22cde1
    strh     r0, [sp, #0x2e]          @ 0210B914 be02cde1
    mov      r4, #3                   @ 0210B918 0340a0e3
    mov      r7, #0                   @ 0210B91C 0070a0e3

@ ======================================================================
@ sub_0210B920  [arm]  addr=0x0210B920 size=0x58  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B920:
    .arm
    add      r2, sl, #0x34            @ 0210B920 34208ae2
    mov      r0, #0x50                @ 0210B924 5000a0e3
    mla      fp, r7, r0, r2           @ 0210B928 97202be0
    ldrh     r0, [sp, #0x24]          @ 0210B92C b402dde1
    mov      r1, #0x3c                @ 0210B930 3c10a0e3
    mul      sb, r7, r1               @ 0210B934 970109e0
    str      r0, [sp, #8]             @ 0210B938 08008de5
    ldrh     r0, [sp, #0x26]          @ 0210B93C b602dde1
    mov      r6, #0                   @ 0210B940 0060a0e3
    str      r0, [sp, #0xc]           @ 0210B944 0c008de5
    ldrh     r0, [sp, #0x28]          @ 0210B948 b802dde1
    str      r0, [sp, #0x10]          @ 0210B94C 10008de5
    ldrh     r0, [sp, #0x2a]          @ 0210B950 ba02dde1
    str      r0, [sp, #0x14]          @ 0210B954 14008de5
    ldrh     r0, [sp, #0x2c]          @ 0210B958 bc02dde1
    str      r0, [sp, #0x18]          @ 0210B95C 18008de5
    ldrh     r0, [sp, #0x2e]          @ 0210B960 be02dde1
    str      r0, [sp, #0x1c]          @ 0210B964 1c008de5
    lsl      r0, r7, #1               @ 0210B968 8700a0e1
    str      r0, [sp, #0x20]          @ 0210B96C 20008de5
    mvn      r0, #0                   @ 0210B970 0000e0e3
    str      r0, [sp]                 @ 0210B974 00008de5

@ ======================================================================
@ sub_0210B978  [arm]  addr=0x0210B978 size=0x230  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210B0FC, sub_0210B138, sub_0210B978, sub_0210B920, species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210B978:
    .arm
    ldr      r0, [sp]                 @ 0210B978 00009de5
    lsl      r1, r6, #4               @ 0210B97C 0612a0e1
    strh     r0, [fp, r1]             @ 0210B980 b1008be1
    add      r8, fp, r6, lsl #4       @ 0210B984 06828be0
    strh     r0, [r8, #2]             @ 0210B988 b200c8e1
    str      r0, [r8, #8]             @ 0210B98C 080088e5
    str      r0, [r8, #0xc]           @ 0210B990 0c0088e5
    mov      r0, r6                   @ 0210B994 0600a0e1
    mov      r1, r7                   @ 0210B998 0710a0e1
    bl       sub_0210B0FC             @ 0210B99C d6fdffeb
    strh     r0, [r8, #4]             @ 0210B9A0 b400c8e1
    mov      r0, r6                   @ 0210B9A4 0600a0e1
    mov      r1, r7                   @ 0210B9A8 0710a0e1
    bl       sub_0210B138             @ 0210B9AC e1fdffeb
    strh     r0, [r8, #6]             @ 0210B9B0 b600c8e1
    mov      r0, #0xc                 @ 0210B9B4 0c00a0e3
    mul      r5, r6, r0               @ 0210B9B8 960005e0
    ldr      r1, [sl]                 @ 0210B9BC 00109ae5
    add      r0, sb, r1               @ 0210B9C0 010089e0
    add      r0, r5, r0               @ 0210B9C4 000085e0
    ldr      r0, [r0, #0x10]          @ 0210B9C8 100090e5
    cmp      r0, #0                   @ 0210B9CC 000050e3
    beq      loc_0210BB60             @ 0210B9D0 6200000a
    ldrsb    r2, [r0, #2]             @ 0210B9D4 d220d0e1
    cmp      r2, #3                   @ 0210B9D8 030052e3
    addls    pc, pc, r2, lsl #2       @ 0210B9DC 02f18f90
    b        loc_0210BB60             @ 0210B9E0 5e0000ea
    .word    0xEA000002          @ 0210B9E4
    .word    0xEA00000E          @ 0210B9E8
    .word    0xEA00000D          @ 0210B9EC
    .word    0xEA000026          @ 0210B9F0
    .word    0xE1D000F4          @ 0210B9F4
    .word    0xE281100C          @ 0210B9F8
    .word    0xE0811009          @ 0210B9FC
    .word    0xE58D1004          @ 0210BA00
    .word    0xEBFE8373          @ 0210BA04
    .word    0xE5901004          @ 0210BA08
    .word    0xE59D0004          @ 0210BA0C
    .word    0xE1D110FA          @ 0210BA10
    .word    0xE0800005          @ 0210BA14
    .word    0xE1C810B0          @ 0210BA18
    .word    0xEB000175          @ 0210BA1C
    .word    0xE1C800B2          @ 0210BA20
    .word    0xEA00004D          @ 0210BA24
    .word    0xE281100C          @ 0210BA28
    .word    0xE0811009          @ 0210BA2C
    .word    0xE0815005          @ 0210BA30
    .word    0xE1D510B8          @ 0210BA34
    .word    0xE1A01881          @ 0210BA38
    .word    0xE1B01FA1          @ 0210BA3C
    .word    0x059F01B8          @ 0210BA40
    .word    0x01C800B0          @ 0210BA44
    .word    0x01C840B2          @ 0210BA48
    .word    0x0A000043          @ 0210BA4C
    .word    0xE1D000F4          @ 0210BA50
    .word    0xEBFE83A2          @ 0210BA54
    .word    0xE590000C          @ 0210BA58
    .word    0xE1D000F2          @ 0210BA5C
    .word    0xE1C800B0          @ 0210BA60
    .word    0xE1D500B8          @ 0210BA64
    .word    0xE1A01880          @ 0210BA68
    .word    0xE1A01FA1          @ 0210BA6C
    .word    0xE3510001          @ 0210BA70
    .word    0x1A000004          @ 0210BA74
    .word    0xE1D520BA          @ 0210BA78
    .word    0xE1A02882          @ 0210BA7C
    .word    0xE1B02FA2          @ 0210BA80
    .word    0x1A000000          @ 0210BA84
    .word    0xEA000027          @ 0210BA88
    .word    0xEA00002D          @ 0210BA8C
    .word    0xE281100C          @ 0210BA90
    .word    0xE0811009          @ 0210BA94
    .word    0xE0815005          @ 0210BA98
    .word    0xE1D510B8          @ 0210BA9C
    .word    0xE1A01881          @ 0210BAA0
    .word    0xE1B01FA1          @ 0210BAA4
    .word    0x1A000011          @ 0210BAA8
    .word    0xE59D0008          @ 0210BAAC
    .word    0xE28D1030          @ 0210BAB0
    .word    0xE1CD03B0          @ 0210BAB4
    .word    0xE59D000C          @ 0210BAB8
    .word    0xE1CD03B2          @ 0210BABC
    .word    0xE59D0010          @ 0210BAC0
    .word    0xE1CD03B4          @ 0210BAC4
    .word    0xE59D0014          @ 0210BAC8
    .word    0xE1CD03B6          @ 0210BACC
    .word    0xE59D0018          @ 0210BAD0
    .word    0xE1CD03B8          @ 0210BAD4
    .word    0xE59D001C          @ 0210BAD8
    .word    0xE1CD03BA          @ 0210BADC
    .word    0xE59D0020          @ 0210BAE0
    .word    0xE19100F0          @ 0210BAE4
    .word    0xE1C800B0          @ 0210BAE8
    .word    0xE1C840B2          @ 0210BAEC
    .word    0xEA00001A          @ 0210BAF0
    .word    0xE1D000F4          @ 0210BAF4
    .word    0xEBFE8379          @ 0210BAF8
    .word    0xE590000C          @ 0210BAFC
    .word    0xE1D000F2          @ 0210BB00
    .word    0xE1C800B0          @ 0210BB04
    .word    0xE1D500B8          @ 0210BB08
    .word    0xE1A01880          @ 0210BB0C
    .word    0xE1A01FA1          @ 0210BB10
    .word    0xE3510001          @ 0210BB14
    .word    0x1A00000A          @ 0210BB18
    .word    0xE1D520BA          @ 0210BB1C
    .word    0xE1A02882          @ 0210BB20
    .word    0xE1B02FA2          @ 0210BB24
    .word    0x1A000006          @ 0210BB28
    .word    0xE1A00800          @ 0210BB2C
    .word    0xE1A00FA0          @ 0210BB30
    .word    0xE3500001          @ 0210BB34
    .word    0x01C840B2          @ 0210BB38
    .word    0x13A00000          @ 0210BB3C
    .word    0x11C800B2          @ 0210BB40
    .word    0xEA000005          @ 0210BB44
    .word    0xE3510001          @ 0210BB48
    .word    0x01D500BA          @ 0210BB4C
    .word    0x01A00880          @ 0210BB50
    .word    0x01A00FA0          @ 0210BB54
    .word    0x03500001          @ 0210BB58
    .word    0x01C840B2          @ 0210BB5C
loc_0210BB60:
    add      r6, r6, #1               @ 0210BB60 016086e2
    cmp      r6, #5                   @ 0210BB64 050056e3
    blt      sub_0210B978             @ 0210BB68 82ffffba
    add      r7, r7, #1               @ 0210BB6C 017087e2
    cmp      r7, #6                   @ 0210BB70 060057e3
    mov      r6, #0                   @ 0210BB74 0060a0e3
    blt      sub_0210B920             @ 0210BB78 68ffffba
    ldr      r0, [sl]                 @ 0210BB7C 00009ae5
    ldr      r0, [r0, #8]             @ 0210BB80 080090e5
    ldrsh    r0, [r0, #8]             @ 0210BB84 f800d0e1
    bl       species_get_info         @ 0210BB88 1283feeb
    ldr      r0, [r0, #4]             @ 0210BB8C 040090e5
    mov      r8, r6                   @ 0210BB90 0680a0e1
    ldrsh    r0, [r0, #0xa]           @ 0210BB94 fa00d0e1
    add      r5, sl, #0x34            @ 0210BB98 34508ae2
    mvn      r4, #0                   @ 0210BB9C 0040e0e3
    str      r0, [sl, #0x30]          @ 0210BBA0 30008ae5
    mov      fp, #0x50                @ 0210BBA4 50b0a0e3

@ ======================================================================
@ sub_0210BBA8  [arm]  addr=0x0210BBA8 size=0x8  category=unknown
@   - Uses multiply instructions
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BBA8:
    .arm
    mla      r7, r8, fp, r5           @ 0210BBA8 985b27e0
    mov      sb, r6                   @ 0210BBAC 0690a0e1

@ ======================================================================
@ sub_0210BBB0  [arm]  addr=0x0210BBB0 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BBDC, sub_020848B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BBB0:
    .arm
    add      r0, r7, sb, lsl #4       @ 0210BBB0 090287e0
    str      r4, [r0, #8]             @ 0210BBB4 084080e5
    str      r4, [r0, #0xc]           @ 0210BBB8 0c4080e5
    lsl      r0, sb, #4               @ 0210BBBC 0902a0e1
    ldrsh    r0, [r7, r0]             @ 0210BBC0 f00097e1
    cmp      r0, #0                   @ 0210BBC4 000050e3
    blt      sub_0210BBDC             @ 0210BBC8 030000ba
    ldr      r3, [sl, #0x30]          @ 0210BBCC 30309ae5
    mov      r1, r6                   @ 0210BBD0 0610a0e1
    mov      r2, r6                   @ 0210BBD4 0620a0e1
    bl       sub_020848B8             @ 0210BBD8 36e3fdeb

@ ======================================================================
@ sub_0210BBDC  [arm]  addr=0x0210BBDC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BBB0, sub_0210BBA8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BBDC:
    .arm
    add      sb, sb, #1               @ 0210BBDC 019089e2
    cmp      sb, #5                   @ 0210BBE0 050059e3
    blt      sub_0210BBB0             @ 0210BBE4 f1ffffba
    add      r8, r8, #1               @ 0210BBE8 018088e2
    cmp      r8, #6                   @ 0210BBEC 060058e3
    blt      sub_0210BBA8             @ 0210BBF0 ecffffba
    add      sp, sp, #0x3c            @ 0210BBF4 3cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210BBF8 f08fbde8
    .word    0x02145818          @ 0210BBFC
    .word    0x00000B3B          @ 0210BC00

@ ======================================================================
@ sub_0210BC04  [arm]  addr=0x0210BC04 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0210BC38
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BC04:
    .arm
    sub      r2, r0, r2               @ 0210BC04 022040e0
    mvn      r0, #0x3f                @ 0210BC08 3f00e0e3
    cmp      r2, r0                   @ 0210BC0C 000052e1
    sub      r1, r1, r3               @ 0210BC10 031041e0
    blt      thunk_0210BC38           @ 0210BC14 070000ba
    cmp      r2, #0x140               @ 0210BC18 050d52e3
    bgt      thunk_0210BC38           @ 0210BC1C 050000ca
    sub      r0, r0, #0x10            @ 0210BC20 100040e2
    cmp      r1, r0                   @ 0210BC24 000051e1
    blt      thunk_0210BC38           @ 0210BC28 020000ba
    cmp      r1, #0x100               @ 0210BC2C 010c51e3
    movle    r0, #1                   @ 0210BC30 0100a0d3
    bxle     lr                       @ 0210BC34 1eff2fd1

@ ======================================================================
@ thunk_0210BC38  [arm]  addr=0x0210BC38 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0210BC38:
    .arm
    mov      r0, #0                   @ 0210BC38 0000a0e3
    bx       lr                       @ 0210BC3C 1eff2fe1

@ ======================================================================
@ sub_0210BC40  [arm]  addr=0x0210BC40 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BC04, obj_create, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BC40:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210BC40 f0412de9
    sub      sp, sp, #0x28            @ 0210BC44 28d04de2
    movs     r7, r0                   @ 0210BC48 0070b0e1
    mov      r6, r1                   @ 0210BC4C 0160a0e1
    add      r0, r6, r7, lsl #2       @ 0210BC50 070186e0
    moveq    r4, #0                   @ 0210BC54 0040a003
    mov      r5, r2                   @ 0210BC58 0250a0e1
    ldr      r0, [r0, #8]             @ 0210BC5C 080090e5
    mvn      r8, #0                   @ 0210BC60 0080e0e3
    movne    r4, #1                   @ 0210BC64 0140a013
    cmp      r0, r8                   @ 0210BC68 080050e1
    ldrsh    r0, [r6, #4]             @ 0210BC6C f400d6e1
    mov      r2, r3                   @ 0210BC70 0320a0e1
    ldrsh    r1, [r6, #6]             @ 0210BC74 f610d6e1
    bne      loc_0210BCE8             @ 0210BC78 1a00001a
    ldr      r3, [sp, #0x40]          @ 0210BC7C 40309de5
    bl       sub_0210BC04             @ 0210BC80 dfffffeb
    cmp      r0, #1                   @ 0210BC84 010050e3
    addne    sp, sp, #0x28            @ 0210BC88 28d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 0210BC8C f081bd18
    mov      r0, #0xc5                @ 0210BC90 c500a0e3
    str      r0, [sp, #4]             @ 0210BC94 04008de5
    ldrsh    r0, [r6, #4]             @ 0210BC98 f400d6e1
    mov      r1, r4                   @ 0210BC9C 0410a0e1
    mov      r8, #2                   @ 0210BCA0 0280a0e3
    str      r0, [sp, #8]             @ 0210BCA4 08008de5
    ldrsh    r3, [r6, #6]             @ 0210BCA8 f630d6e1
    add      r0, sp, #4               @ 0210BCAC 04008de2
    mov      r2, #0                   @ 0210BCB0 0020a0e3
    str      r3, [sp, #0xc]           @ 0210BCB4 0c308de5
    ldrsh    r4, [r6, #2]             @ 0210BCB8 f240d6e1
    mov      r3, r2                   @ 0210BCBC 0230a0e1
    str      r4, [sp, #0x14]          @ 0210BCC0 14408de5
    strb     r8, [sp, #0x1d]          @ 0210BCC4 1d80cde5
    str      r5, [sp, #0x20]          @ 0210BCC8 20508de5
    str      r0, [sp]                 @ 0210BCCC 00008de5
    ldrsh    r0, [r6]                 @ 0210BCD0 f000d6e1
    bl       obj_create               @ 0210BCD4 34e3fdeb
    add      r1, r6, r7, lsl #2       @ 0210BCD8 071186e0
    str      r0, [r1, #8]             @ 0210BCDC 080081e5
    add      sp, sp, #0x28            @ 0210BCE0 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210BCE4 f081bde8
loc_0210BCE8:
    ldr      r3, [sp, #0x40]          @ 0210BCE8 40309de5
    bl       sub_0210BC04             @ 0210BCEC c4ffffeb
    cmp      r0, #0                   @ 0210BCF0 000050e3
    addne    sp, sp, #0x28            @ 0210BCF4 28d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 0210BCF8 f081bd18
    add      r0, r6, r7, lsl #2       @ 0210BCFC 070186e0
    ldr      r0, [r0, #8]             @ 0210BD00 080090e5
    bl       obj_destroy              @ 0210BD04 26e4fdeb
    add      r0, r6, r7, lsl #2       @ 0210BD08 070186e0
    str      r8, [r0, #8]             @ 0210BD0C 088080e5
    add      sp, sp, #0x28            @ 0210BD10 28d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210BD14 f081bde8

@ ======================================================================
@ sub_0210BD18  [arm]  addr=0x0210BD18 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207FB88
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BD18:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210BD18 f04f2de9
    sub      sp, sp, #0x14            @ 0210BD1C 14d04de2
    mov      r4, #4                   @ 0210BD20 0440a0e3
    mov      r7, #0                   @ 0210BD24 0070a0e3
    mov      sl, r0                   @ 0210BD28 00a0a0e1
    add      r2, sp, #0x10            @ 0210BD2C 10208de2
    add      r3, sp, #0xc             @ 0210BD30 0c308de2
    mov      r0, r7                   @ 0210BD34 0700a0e1
    mov      r1, r4                   @ 0210BD38 0410a0e1
    bl       sub_0207FB88             @ 0210BD3C 91cffdeb
    add      r2, sp, #8               @ 0210BD40 08208de2
    add      r3, sp, #4               @ 0210BD44 04308de2
    mov      r1, r4                   @ 0210BD48 0410a0e1
    mov      r0, #1                   @ 0210BD4C 0100a0e3
    bl       sub_0207FB88             @ 0210BD50 8ccffdeb

@ ======================================================================
@ sub_0210BD54  [arm]  addr=0x0210BD54 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BD54:
    .arm
    add      r1, sl, #0x34            @ 0210BD54 34108ae2
    mov      r0, #0x50                @ 0210BD58 5000a0e3
    mla      sb, r7, r0, r1           @ 0210BD5C 971029e0
    mov      r6, #0                   @ 0210BD60 0060a0e3
    mov      r5, r6                   @ 0210BD64 0650a0e1
    mov      fp, #1                   @ 0210BD68 01b0a0e3
    mvn      r4, #0                   @ 0210BD6C 0040e0e3

@ ======================================================================
@ format_0210BD70  [arm]  addr=0x0210BD70 size=0x4C  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_0210BDBC, sub_0210BC40
@   - Called from 1 known site(s)
@ ======================================================================
format_0210BD70:
    .arm
    lsl      r0, r6, #4               @ 0210BD70 0602a0e1
    ldrsh    r0, [sb, r0]             @ 0210BD74 f00099e1
    add      r8, sb, r6, lsl #4       @ 0210BD78 068289e0
    cmp      r0, #0                   @ 0210BD7C 000050e3
    blt      format_0210BDBC          @ 0210BD80 0d0000ba
    ldr      r1, [sp, #0xc]           @ 0210BD84 0c109de5
    mov      r0, r5                   @ 0210BD88 0500a0e1
    str      r1, [sp]                 @ 0210BD8C 00108de5
    mov      r1, r8                   @ 0210BD90 0810a0e1
    ldr      r2, [sl, #0x30]          @ 0210BD94 30209ae5
    ldr      r3, [sp, #0x10]          @ 0210BD98 10309de5
    bl       sub_0210BC40             @ 0210BD9C a7ffffeb
    ldr      r1, [sp, #4]             @ 0210BDA0 04109de5
    mov      r0, fp                   @ 0210BDA4 0b00a0e1
    str      r1, [sp]                 @ 0210BDA8 00108de5
    mov      r1, r8                   @ 0210BDAC 0810a0e1
    ldr      r2, [sl, #0x30]          @ 0210BDB0 30209ae5
    ldr      r3, [sp, #8]             @ 0210BDB4 08309de5
    bl       sub_0210BC40             @ 0210BDB8 a0ffffeb

@ ======================================================================
@ format_0210BDBC  [arm]  addr=0x0210BDBC size=0x28  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_0210BDE4
@   - Called from 1 known site(s)
@ ======================================================================
format_0210BDBC:
    .arm
    ldrsh    r0, [r8]                 @ 0210BDBC f000d8e1
    cmp      r0, #0                   @ 0210BDC0 000050e3
    movlt    r3, #0x5f                @ 0210BDC4 5f30a0b3
    blt      format_0210BDE4          @ 0210BDC8 050000ba
    ldr      r0, [r8, #0xc]           @ 0210BDCC 0c0098e5
    cmp      r0, r4                   @ 0210BDD0 040050e1
    moveq    r0, #0x30                @ 0210BDD4 3000a003
    movne    r0, #0x31                @ 0210BDD8 3100a013
    lsl      r0, r0, #0x18            @ 0210BDDC 000ca0e1
    asr      r3, r0, #0x18            @ 0210BDE0 403ca0e1

@ ======================================================================
@ format_0210BDE4  [arm]  addr=0x0210BDE4 size=0x38  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_0207B40C, format_0210BE1C
@   - Called from 1 known site(s)
@ ======================================================================
format_0210BDE4:
    .arm
    ldr      r2, [pc, #0xbc]          @ 0210BDE4 bc209fe5 | ptr 0x0215B40C
    mov      r0, r6                   @ 0210BDE8 0600a0e1
    add      r1, r7, #7               @ 0210BDEC 071087e2
    bl       thunk_0207B40C           @ 0210BDF0 85bdfdeb
    ldrsh    r0, [r8]                 @ 0210BDF4 f000d8e1
    cmp      r0, #0                   @ 0210BDF8 000050e3
    movlt    r3, #0x5f                @ 0210BDFC 5f30a0b3
    blt      format_0210BE1C          @ 0210BE00 050000ba
    ldr      r0, [r8, #8]             @ 0210BE04 080098e5
    cmp      r0, r4                   @ 0210BE08 040050e1
    moveq    r0, #0x30                @ 0210BE0C 3000a003
    movne    r0, #0x31                @ 0210BE10 3100a013
    lsl      r0, r0, #0x18            @ 0210BE14 000ca0e1
    asr      r3, r0, #0x18            @ 0210BE18 403ca0e1

@ ======================================================================
@ format_0210BE1C  [arm]  addr=0x0210BE1C size=0x9C  category=format
@   - References strings: " Sub=%d\n" | "Main=%d\n"
@   - Calls: thunk_0207B40C, format_0210BD70, sub_0210BD54, sub_020815F8, sub_0208159C, sub_020815E0, sub_02081558
@   - Called from 1 known site(s)
@ ======================================================================
format_0210BE1C:
    .arm
    ldr      r2, [pc, #0x88]          @ 0210BE1C 88209fe5 | ptr 0x0215B410
    mov      r0, r6                   @ 0210BE20 0600a0e1
    add      r1, r7, #0xe             @ 0210BE24 0e1087e2
    bl       thunk_0207B40C           @ 0210BE28 77bdfdeb
    add      r6, r6, #1               @ 0210BE2C 016086e2
    cmp      r6, #5                   @ 0210BE30 050056e3
    blt      format_0210BD70          @ 0210BE34 cdffffba
    add      r7, r7, #1               @ 0210BE38 017087e2
    cmp      r7, #6                   @ 0210BE3C 060057e3
    blt      sub_0210BD54             @ 0210BE40 c3ffffba
    mov      r6, #0                   @ 0210BE44 0060a0e3
    mov      r0, r6                   @ 0210BE48 0600a0e1
    bl       sub_020815F8             @ 0210BE4C e9d5fdeb
    mov      r4, r0                   @ 0210BE50 0040a0e1
    mov      r0, r6                   @ 0210BE54 0600a0e1
    bl       sub_0208159C             @ 0210BE58 cfd5fdeb
    mov      r1, r0                   @ 0210BE5C 0010a0e1
    mov      r5, #6                   @ 0210BE60 0650a0e3
    sub      r3, r4, r1               @ 0210BE64 013044e0
    ldr      r2, [pc, #0x40]          @ 0210BE68 40209fe5 | string " Sub=%d\n"
    mov      r0, r5                   @ 0210BE6C 0500a0e1
    mov      r1, #7                   @ 0210BE70 0710a0e3
    bl       thunk_0207B40C           @ 0210BE74 64bdfdeb
    mov      r0, r6                   @ 0210BE78 0600a0e1
    bl       sub_020815E0             @ 0210BE7C d7d5fdeb
    mov      r4, r0                   @ 0210BE80 0040a0e1
    mov      r0, r6                   @ 0210BE84 0600a0e1
    bl       sub_02081558             @ 0210BE88 b2d5fdeb
    sub      r3, r4, r0               @ 0210BE8C 003044e0
    ldr      r2, [pc, #0x1c]          @ 0210BE90 1c209fe5 | string "Main=%d\n"
    mov      r0, r5                   @ 0210BE94 0500a0e1
    mov      r1, #0xe                 @ 0210BE98 0e10a0e3
    bl       thunk_0207B40C           @ 0210BE9C 5abdfdeb
    add      sp, sp, #0x14            @ 0210BEA0 14d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210BEA4 f08fbde8
    .word    0x0215B40C          @ 0210BEA8
    .word    0x0215B410          @ 0210BEAC
    .word    0x0215B414          @ 0210BEB0 | ptr to string " Sub=%d\n"
    .word    0x0215B420          @ 0210BEB4 | ptr to string "Main=%d\n"

@ ======================================================================
@ sub_0210BEB8  [arm]  addr=0x0210BEB8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BEB8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210BEB8 f84f2de9
    mov      sl, r0                   @ 0210BEBC 00a0a0e1
    mov      r7, #0                   @ 0210BEC0 0070a0e3
    add      r5, sl, #0x34            @ 0210BEC4 34508ae2
    mvn      r4, #0                   @ 0210BEC8 0040e0e3
    mov      fp, #0x50                @ 0210BECC 50b0a0e3

@ ======================================================================
@ sub_0210BED0  [arm]  addr=0x0210BED0 size=0x8  category=unknown
@   - Uses multiply instructions
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BED0:
    .arm
    mla      sb, r7, fp, r5           @ 0210BED0 975b29e0
    mov      r6, #0                   @ 0210BED4 0060a0e3

@ ======================================================================
@ sub_0210BED8  [arm]  addr=0x0210BED8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_0210BED8, sub_0210BED0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BED8:
    .arm
    add      r8, sb, r6, lsl #4       @ 0210BED8 068289e0
    ldr      r0, [r8, #8]             @ 0210BEDC 080098e5
    cmp      r0, r4                   @ 0210BEE0 040050e1
    beq      loc_0210BEF0             @ 0210BEE4 0100000a
    bl       obj_destroy              @ 0210BEE8 ade3fdeb
    str      r4, [r8, #8]             @ 0210BEEC 084088e5
loc_0210BEF0:
    ldr      r0, [r8, #0xc]           @ 0210BEF0 0c0098e5
    cmp      r0, r4                   @ 0210BEF4 040050e1
    beq      loc_0210BF04             @ 0210BEF8 0100000a
    bl       obj_destroy              @ 0210BEFC a8e3fdeb
    str      r4, [r8, #0xc]           @ 0210BF00 0c4088e5
loc_0210BF04:
    add      r6, r6, #1               @ 0210BF04 016086e2
    cmp      r6, #5                   @ 0210BF08 050056e3
    mov      r8, #0                   @ 0210BF0C 0080a0e3
    blt      sub_0210BED8             @ 0210BF10 f0ffffba
    add      r7, r7, #1               @ 0210BF14 017087e2
    cmp      r7, #6                   @ 0210BF18 060057e3
    blt      sub_0210BED0             @ 0210BF1C ebffffba
    mov      r6, r8                   @ 0210BF20 0860a0e1
    add      r4, sl, #0x34            @ 0210BF24 34408ae2
    mov      sb, #0x50                @ 0210BF28 5090a0e3

@ ======================================================================
@ sub_0210BF2C  [arm]  addr=0x0210BF2C size=0x8  category=unknown
@   - Uses multiply instructions
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BF2C:
    .arm
    mla      r5, r6, sb, r4           @ 0210BF2C 964925e0
    mov      r7, r8                   @ 0210BF30 0870a0e1

@ ======================================================================
@ sub_0210BF34  [arm]  addr=0x0210BF34 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BF54, sub_0208491C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BF34:
    .arm
    lsl      r0, r7, #4               @ 0210BF34 0702a0e1
    ldrsh    r0, [r5, r0]             @ 0210BF38 f00095e1
    cmp      r0, #0                   @ 0210BF3C 000050e3
    blt      sub_0210BF54             @ 0210BF40 030000ba
    ldr      r3, [sl, #0x30]          @ 0210BF44 30309ae5
    mov      r1, r8                   @ 0210BF48 0810a0e1
    mov      r2, r8                   @ 0210BF4C 0820a0e1
    bl       sub_0208491C             @ 0210BF50 71e2fdeb

@ ======================================================================
@ sub_0210BF54  [arm]  addr=0x0210BF54 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210BF34, sub_0210BF2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BF54:
    .arm
    add      r7, r7, #1               @ 0210BF54 017087e2
    cmp      r7, #5                   @ 0210BF58 050057e3
    blt      sub_0210BF34             @ 0210BF5C f4ffffba
    add      r6, r6, #1               @ 0210BF60 016086e2
    cmp      r6, #6                   @ 0210BF64 060056e3
    blt      sub_0210BF2C             @ 0210BF68 efffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210BF6C f88fbde8

@ ======================================================================
@ sub_0210BF70  [arm]  addr=0x0210BF70 size=0x12  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210BF70:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210BF70 f0412de9
    cmp      r1, #0                   @ 0210BF74 000051e3
    movlt    r0, #0                   @ 0210BF78 0000a0b3
    strblt   r0, [r2]                 @ 0210BF7C 0000c2b5
    .thumb
    movs     r1, r0                   @ 0210BF80 0100

@ ======================================================================
@ sub_0210BF82  [thumb]  addr=0x0210BF82 size=0x76  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210BF82:
    .thumb
    push     {r1, r6, r7, lr}         @ 0210BF82 c2b5
    strh     r0, [r6, #0xe]           @ 0210BF84 f081
    .hword   0xB8BD              @ 0210BF86
    .word    0xE3A07000          @ 0210BF88
    .word    0xE280400C          @ 0210BF8C
    .word    0xE1A05007          @ 0210BF90
    .word    0xE3A0000C          @ 0210BF94
    .word    0xE3A0303C          @ 0210BF98
    .word    0xE0284397          @ 0210BF9C
    .word    0xE1A06005          @ 0210BFA0
    .word    0xE02C8096          @ 0210BFA4
    .word    0xE59CE004          @ 0210BFA8
    .word    0xE35E0000          @ 0210BFAC
    .word    0x0A000006          @ 0210BFB0
    .word    0xE1DEC0D2          @ 0210BFB4
    .word    0xE35C0000          @ 0210BFB8
    .word    0x01DEC0F4          @ 0210BFBC
    .word    0x015C0001          @ 0210BFC0
    .word    0x05C26000          @ 0210BFC4
    .word    0x05C27001          @ 0210BFC8
    .word    0x08BD81F0          @ 0210BFCC
    .word    0xE2866001          @ 0210BFD0
    .word    0xE3560005          @ 0210BFD4
    .word    0xBAFFFFF1          @ 0210BFD8
    .word    0xE2877001          @ 0210BFDC
    .word    0xE3570006          @ 0210BFE0
    .word    0xBAFFFFEC          @ 0210BFE4
    .word    0xE3A00000          @ 0210BFE8
    .word    0xE5C20000          @ 0210BFEC
    .word    0xE5C20001          @ 0210BFF0
    .word    0xE8BD81F0          @ 0210BFF4

@ ======================================================================
@ sub_0210BFF8  [arm]  addr=0x0210BFF8 size=0xC0  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210BFF8:
    .arm
    ldrh     r2, [r0, #8]             @ 0210BFF8 b820d0e1
    mov      r3, #0                   @ 0210BFFC 0030a0e3
    lsl      r1, r2, #0x11            @ 0210C000 8218a0e1
    lsrs     ip, r1, #0x1f            @ 0210C004 a1cfb0e1
    moveq    r3, #3                   @ 0210C008 0330a003
    beq      loc_0210C0AC             @ 0210C00C 2600000a
    cmp      ip, #1                   @ 0210C010 01005ce3
    bne      loc_0210C03C             @ 0210C014 0800001a
    ldrh     r1, [r0, #0xa]           @ 0210C018 ba10d0e1
    lsl      r1, r1, #0x11            @ 0210C01C 8118a0e1
    lsrs     r1, r1, #0x1f            @ 0210C020 a11fb0e1
    bne      loc_0210C03C             @ 0210C024 0400001a
    lsl      r0, r2, #0x10            @ 0210C028 0208a0e1
    lsr      r0, r0, #0x1f            @ 0210C02C a00fa0e1
    cmp      r0, #1                   @ 0210C030 010050e3
    moveq    r3, #3                   @ 0210C034 0330a003
    b        loc_0210C0AC             @ 0210C038 1b0000ea
loc_0210C03C:
    cmp      ip, #1                   @ 0210C03C 01005ce3
    ldrheq   r1, [r0, #0xa]           @ 0210C040 ba10d001
    lsleq    r1, r1, #0x11            @ 0210C044 8118a001
    lsreq    r1, r1, #0x1f            @ 0210C048 a11fa001
    cmpeq    r1, #1                   @ 0210C04C 01005103
    bne      loc_0210C0AC             @ 0210C050 1500001a
    ldrh     r1, [r0, #8]             @ 0210C054 b810d0e1
    ldrh     r0, [r0, #0xa]           @ 0210C058 ba00d0e1
    lsl      r1, r1, #0x10            @ 0210C05C 0118a0e1
    lsr      r1, r1, #0x1f            @ 0210C060 a11fa0e1
    lsl      r0, r0, #0x10            @ 0210C064 0008a0e1
    cmp      r1, #1                   @ 0210C068 010051e3
    moveq    r1, #1                   @ 0210C06C 0110a003
    lsr      r0, r0, #0x1f            @ 0210C070 a00fa0e1
    movne    r1, #0                   @ 0210C074 0010a013
    cmp      r0, #1                   @ 0210C078 010050e3
    moveq    r0, #1                   @ 0210C07C 0100a003
    movne    r0, #0                   @ 0210C080 0000a013
    cmp      r1, #0                   @ 0210C084 000051e3
    cmpne    r0, #0                   @ 0210C088 00005013
    movne    r3, #3                   @ 0210C08C 0330a013
    bne      loc_0210C0AC             @ 0210C090 0500001a
    cmp      r1, #0                   @ 0210C094 000051e3
    movne    r3, #1                   @ 0210C098 0130a013
    bne      loc_0210C0AC             @ 0210C09C 0200001a
    mov      r3, #2                   @ 0210C0A0 0230a0e3
    cmp      r0, #0                   @ 0210C0A4 000050e3
    moveq    r3, #0                   @ 0210C0A8 0030a003
loc_0210C0AC:
    lsl      r0, r3, #0x10            @ 0210C0AC 0308a0e1
    asr      r0, r0, #0x10            @ 0210C0B0 4008a0e1
    bx       lr                       @ 0210C0B4 1eff2fe1

@ ======================================================================
@ sub_0210C0B8  [arm]  addr=0x0210C0B8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C0B8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210C0B8 f04f2de9
    sub      sp, sp, #0x1c            @ 0210C0BC 1cd04de2
    mov      sl, r0                   @ 0210C0C0 00a0a0e1
    mov      r0, #0                   @ 0210C0C4 0000a0e3
    mov      sb, r1                   @ 0210C0C8 0190a0e1
    mov      fp, r2                   @ 0210C0CC 02b0a0e1
    str      r3, [sp, #8]             @ 0210C0D0 08308de5
    str      r0, [sp, #0xc]           @ 0210C0D4 0c008de5

@ ======================================================================
@ sub_0210C0D8  [arm]  addr=0x0210C0D8 size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C0D8:
    .arm
    ldr      r0, [sp, #0xc]           @ 0210C0D8 0c009de5
    mov      r1, #0x3c                @ 0210C0DC 3c10a0e3
    mul      r6, r0, r1               @ 0210C0E0 900106e0
    mov      r4, #0                   @ 0210C0E4 0040a0e3

@ ======================================================================
@ sub_0210C0E8  [arm]  addr=0x0210C0E8 size=0xF8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0210B174, sub_0207D258, sub_0210C0E8, sub_0210C0D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C0E8:
    .arm
    mov      r0, #0xc                 @ 0210C0E8 0c00a0e3
    mul      r7, r4, r0               @ 0210C0EC 940007e0
    ldr      r0, [sl]                 @ 0210C0F0 00009ae5
    add      r0, r6, r0               @ 0210C0F4 000086e0
    add      r1, r0, r7               @ 0210C0F8 071080e0
    ldrh     r0, [r1, #0xc]           @ 0210C0FC bc00d1e1
    tst      r0, #1                   @ 0210C100 010010e3
    ldrne    r5, [r1, #0x10]          @ 0210C104 10509115
    cmpne    r5, #0                   @ 0210C108 00005513
    beq      loc_0210C1B0             @ 0210C10C 2700000a
    ldrsb    r0, [r5, #2]             @ 0210C110 d200d5e1
    mov      r8, #1                   @ 0210C114 0180a0e3
    cmp      r0, #0                   @ 0210C118 000050e3
    ldrsb    r0, [r5, #1]             @ 0210C11C d100d5e1
    moveq    r8, #0                   @ 0210C120 0080a003
    bl       sub_0210B174             @ 0210C124 12fcffeb
    add      r1, r0, r8, lsl #2       @ 0210C128 081180e0
    lsl      r2, r8, #2               @ 0210C12C 0821a0e1
    ldrsb    r2, [r0, r2]             @ 0210C130 d22090e1
    ldrsb    ip, [r1, #3]             @ 0210C134 d3c0d1e1
    ldrsb    r8, [r1, #2]             @ 0210C138 d280d1e1
    ldrsb    r3, [r1, #1]             @ 0210C13C d130d1e1
    mov      r1, sb                   @ 0210C140 0910a0e1
    strh     r3, [sp, #0x16]          @ 0210C144 b631cde1
    strh     r8, [sp, #0x18]          @ 0210C148 b881cde1
    strh     ip, [sp, #0x1a]          @ 0210C14C bac1cde1
    strh     r2, [sp, #0x14]          @ 0210C150 b421cde1
    ldrsb    r2, [r5]                 @ 0210C154 d020d5e1
    add      r3, sp, #0x10            @ 0210C158 10308de2
    add      r0, r0, r2, lsl #1       @ 0210C15C 820080e0
    ldrsb    r2, [r0, #9]             @ 0210C160 d920d0e1
    ldrsb    r0, [r0, #8]             @ 0210C164 d800d0e1
    strh     r2, [sp, #0x12]          @ 0210C168 b221cde1
    strh     r0, [sp, #0x10]          @ 0210C16C b001cde1
    ldr      r0, [sl]                 @ 0210C170 00009ae5
    add      r0, r6, r0               @ 0210C174 000086e0
    add      r0, r7, r0               @ 0210C178 000087e0
    ldrh     r0, [r0, #0xc]           @ 0210C17C bc00d0e1
    tst      r0, #2                   @ 0210C180 020010e3
    movne    r1, fp                   @ 0210C184 0b10a011
    tst      r0, #4                   @ 0210C188 040010e3
    ldrne    r1, [sp, #8]             @ 0210C18C 08109d15
    and      r0, r1, #0xff            @ 0210C190 ff0001e2
    str      r0, [sp]                 @ 0210C194 00008de5
    mov      r0, #0                   @ 0210C198 0000a0e3
    str      r0, [sp, #4]             @ 0210C19C 04008de5
    ldr      r0, [sl, #0x20]          @ 0210C1A0 20009ae5
    ldr      r2, [sl, #0x28]          @ 0210C1A4 28209ae5
    add      r1, sp, #0x14            @ 0210C1A8 14108de2
    bl       sub_0207D258             @ 0210C1AC 29c4fdeb
loc_0210C1B0:
    add      r4, r4, #1               @ 0210C1B0 014084e2
    cmp      r4, #5                   @ 0210C1B4 050054e3
    blt      sub_0210C0E8             @ 0210C1B8 caffffba
    ldr      r0, [sp, #0xc]           @ 0210C1BC 0c009de5
    mov      r6, #0                   @ 0210C1C0 0060a0e3
    add      r0, r0, #1               @ 0210C1C4 010080e2
    str      r0, [sp, #0xc]           @ 0210C1C8 0c008de5
    cmp      r0, #6                   @ 0210C1CC 060050e3
    blt      sub_0210C0D8             @ 0210C1D0 c0ffffba
    mov      r7, r6                   @ 0210C1D4 0670a0e1
    add      r5, sp, #0x14            @ 0210C1D8 14508de2
    add      r4, sp, #0x10            @ 0210C1DC 10408de2

@ ======================================================================
@ sub_0210C1E0  [arm]  addr=0x0210C1E0 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210B198, thunk_0210B188, sub_0207D258, sub_0210C1E0
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C1E0:
    .arm
    ldr      r0, [sl]                 @ 0210C1E0 00009ae5
    add      r0, r0, r7, lsl #1       @ 0210C1E4 870080e0
    add      r0, r0, #0x100           @ 0210C1E8 010c80e2
    ldrh     r0, [r0, #0x74]          @ 0210C1EC b407d0e1
    tst      r0, #1                   @ 0210C1F0 010010e3
    beq      loc_0210C278             @ 0210C1F4 1f00000a
    mov      r0, r7                   @ 0210C1F8 0700a0e1
    bl       sub_0210B198             @ 0210C1FC e5fbffeb
    ldrsb    r2, [r0, #6]             @ 0210C200 d620d0e1
    ldrsb    r1, [r0, #5]             @ 0210C204 d510d0e1
    strh     r1, [sp, #0x10]          @ 0210C208 b011cde1
    strh     r2, [sp, #0x12]          @ 0210C20C b221cde1
    ldrsb    r0, [r0, #4]             @ 0210C210 d400d0e1
    bl       thunk_0210B188           @ 0210C214 dbfbffeb
    ldrsb    r8, [r0, #3]             @ 0210C218 d380d0e1
    ldrsb    r3, [r0, #2]             @ 0210C21C d230d0e1
    ldrsb    r2, [r0, #1]             @ 0210C220 d120d0e1
    ldrsb    r1, [r0]                 @ 0210C224 d010d0e1
    mov      r0, sb                   @ 0210C228 0900a0e1
    strh     r3, [sp, #0x18]          @ 0210C22C b831cde1
    strh     r2, [sp, #0x16]          @ 0210C230 b621cde1
    strh     r8, [sp, #0x1a]          @ 0210C234 ba81cde1
    strh     r1, [sp, #0x14]          @ 0210C238 b411cde1
    ldr      r1, [sl]                 @ 0210C23C 00109ae5
    mov      r3, r4                   @ 0210C240 0430a0e1
    add      r1, r1, r7, lsl #1       @ 0210C244 871081e0
    add      r1, r1, #0x100           @ 0210C248 011c81e2
    ldrh     r1, [r1, #0x74]          @ 0210C24C b417d1e1
    tst      r1, #2                   @ 0210C250 020011e3
    movne    r0, fp                   @ 0210C254 0b00a011
    tst      r1, #4                   @ 0210C258 040011e3
    ldrne    r0, [sp, #8]             @ 0210C25C 08009d15
    mov      r1, r5                   @ 0210C260 0510a0e1
    and      r0, r0, #0xff            @ 0210C264 ff0000e2
    stm      sp, {r0, r6}             @ 0210C268 41008de8
    ldr      r0, [sl, #0x24]          @ 0210C26C 24009ae5
    ldr      r2, [sl, #0x2c]          @ 0210C270 2c209ae5
    bl       sub_0207D258             @ 0210C274 f7c3fdeb
loc_0210C278:
    add      r7, r7, #1               @ 0210C278 017087e2
    cmp      r7, #0x53                @ 0210C27C 530057e3
    blt      sub_0210C1E0             @ 0210C280 d6ffffba
    add      sp, sp, #0x1c            @ 0210C284 1cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C288 f08fbde8

@ ======================================================================
@ sub_0210C28C  [arm]  addr=0x0210C28C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF544, species_get_info
@   - Called from 3 known site(s)
@ ======================================================================
sub_0210C28C:
    .arm
    push     {r3, lr}                 @ 0210C28C 08402de9
    bl       sub_020CF544             @ 0210C290 ab0cffeb
    cmp      r0, #0                   @ 0210C294 000050e3
    mvneq    r0, #0                   @ 0210C298 0000e003
    popeq    {r3, pc}                 @ 0210C29C 0880bd08
    ldrsh    r0, [r0, #8]             @ 0210C2A0 f800d0e1
    bl       species_get_info         @ 0210C2A4 4b81feeb
    cmp      r0, #0                   @ 0210C2A8 000050e3
    ldrne    r0, [r0]                 @ 0210C2AC 00009015
    cmpne    r0, #0                   @ 0210C2B0 00005013
    mvneq    r0, #0                   @ 0210C2B4 0000e003
    ldrsbne  r0, [r0, #3]             @ 0210C2B8 d300d011
    pop      {r3, pc}                 @ 0210C2BC 0880bde8

@ ======================================================================
@ sub_0210C2C0  [arm]  addr=0x0210C2C0 size=0x94  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210C2C0:
    .arm
    cmp      r0, r1                   @ 0210C2C0 010050e1
    moveq    r0, #0                   @ 0210C2C4 0000a003
    bxeq     lr                       @ 0210C2C8 1eff2f01
    ldrsh    ip, [r0]                 @ 0210C2CC f0c0d0e1
    mvn      r2, #0                   @ 0210C2D0 0020e0e3
    cmp      ip, r2                   @ 0210C2D4 02005ce1
    beq      loc_0210C2EC             @ 0210C2D8 0300000a
    ldrsh    r3, [r1]                 @ 0210C2DC f030d1e1
    cmp      r3, r2                   @ 0210C2E0 020053e1
    moveq    r0, r2                   @ 0210C2E4 0200a001
    bxeq     lr                       @ 0210C2E8 1eff2f01
loc_0210C2EC:
    mvn      r2, #0                   @ 0210C2EC 0020e0e3
    cmp      ip, r2                   @ 0210C2F0 02005ce1
    bne      loc_0210C308             @ 0210C2F4 0300001a
    ldrsh    r3, [r1]                 @ 0210C2F8 f030d1e1
    cmp      r3, r2                   @ 0210C2FC 020053e1
    movne    r0, #1                   @ 0210C300 0100a013
    bxne     lr                       @ 0210C304 1eff2f11
loc_0210C308:
    ldrsh    r2, [r0, #2]             @ 0210C308 f220d0e1
    cmp      r2, #0                   @ 0210C30C 000052e3
    ldrsheq  r0, [r1, #2]             @ 0210C310 f200d101
    cmpeq    r0, #1                   @ 0210C314 01005003
    moveq    r0, #1                   @ 0210C318 0100a003
    bxeq     lr                       @ 0210C31C 1eff2f01
    cmp      r2, #1                   @ 0210C320 010052e3
    ldrsheq  r0, [r1, #2]             @ 0210C324 f200d101
    cmpeq    r0, #0                   @ 0210C328 00005003
    mvneq    r0, #0                   @ 0210C32C 0000e003
    bxeq     lr                       @ 0210C330 1eff2f01
    ldrsh    r0, [r1]                 @ 0210C334 f000d1e1
    cmp      ip, r0                   @ 0210C338 00005ce1
    movgt    r0, #1                   @ 0210C33C 0100a0c3
    bxgt     lr                       @ 0210C340 1eff2fc1
    movlt    r0, #1                   @ 0210C344 0100a0b3
    movge    r0, #0                   @ 0210C348 0000a0a3
    rsb      r0, r0, #0               @ 0210C34C 000060e2
    bx       lr                       @ 0210C350 1eff2fe1

@ ======================================================================
@ sub_0210C354  [arm]  addr=0x0210C354 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210C354:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210C354 f04f2de9
    sub      sp, sp, #0x24            @ 0210C358 24d04de2
    mov      r5, #0                   @ 0210C35C 0050a0e3
    mov      sl, r1                   @ 0210C360 01a0a0e1
    add      r4, sp, #0x14            @ 0210C364 14408de2
    str      r0, [sp, #4]             @ 0210C368 04008de5
    mov      r7, r5                   @ 0210C36C 0570a0e1
    mov      r6, r5                   @ 0210C370 0560a0e1
    mvn      r3, #0                   @ 0210C374 0030e0e3
    mov      r1, r5                   @ 0210C378 0510a0e1

@ ======================================================================
@ sub_0210C37C  [arm]  addr=0x0210C37C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C37C, sub_0210C8F8, sub_020AD664
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C37C:
    .arm
    lsl      r2, r7, #2               @ 0210C37C 0721a0e1
    add      r0, sl, r7, lsl #2       @ 0210C380 07018ae0
    strh     r3, [sl, r2]             @ 0210C384 b2308ae1
    add      r7, r7, #1               @ 0210C388 017087e2
    strh     r1, [r0, #2]             @ 0210C38C b210c0e1
    cmp      r7, #3                   @ 0210C390 030057e3
    blt      sub_0210C37C             @ 0210C394 f8ffffba
    ldr      r0, [sp, #4]             @ 0210C398 04009de5
    add      r2, sp, #0x14            @ 0210C39C 14208de2
    bl       sub_0210C8F8             @ 0210C3A0 540100eb
    cmp      r0, #0                   @ 0210C3A4 000050e3
    beq      loc_0210C564             @ 0210C3A8 6d00000a
loc_0210C3AC:
    ldr      r0, [sp, #4]             @ 0210C3AC 04009de5
    mov      r8, #0                   @ 0210C3B0 0080a0e3
    bl       sub_020AD664             @ 0210C3B4 aa84feeb
    cmp      r0, #0                   @ 0210C3B8 000050e3
    addgt    r8, r8, #1               @ 0210C3BC 018088c2
    mov      r7, #1                   @ 0210C3C0 0170a0e3
    mov      sb, #0                   @ 0210C3C4 0090a0e3
    add      fp, sp, #0xc             @ 0210C3C8 0cb08de2

@ ======================================================================
@ sub_0210C3CC  [arm]  addr=0x0210C3CC size=0x1A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C998, sub_0210C3CC, sub_0210C8F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C3CC:
    .arm
    ldr      r1, [sp, #0x20]          @ 0210C3CC 20109de5
    ldrh     r0, [r1, #0xa]           @ 0210C3D0 ba00d1e1
    tst      r0, r7                   @ 0210C3D4 070010e1
    beq      loc_0210C444             @ 0210C3D8 1900000a
    ldrsb    r2, [r1, #1]             @ 0210C3DC d120d1e1
    mov      r0, r4                   @ 0210C3E0 0400a0e1
    mov      r1, sb                   @ 0210C3E4 0910a0e1
    str      r6, [sp, #0xc]           @ 0210C3E8 0c608de5
    sub      r2, r2, #1               @ 0210C3EC 012042e2
    add      r3, sp, #0x10            @ 0210C3F0 10308de2
    str      fp, [sp]                 @ 0210C3F4 00b08de5
    bl       sub_0210C998             @ 0210C3F8 660100eb
    cmp      r0, #0                   @ 0210C3FC 000050e3
    beq      loc_0210C444             @ 0210C400 0f00000a
    cmp      r5, #3                   @ 0210C404 030055e3
    addge    sp, sp, #0x24            @ 0210C408 24d08da2
    movge    r0, r5                   @ 0210C40C 0500a0a1
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C410 f08fbda8
    ldr      r1, [sp, #0x10]          @ 0210C414 10109de5
    lsl      r0, r5, #2               @ 0210C418 0501a0e1
    strh     r1, [sl, r0]             @ 0210C41C b0108ae1
    ldr      r0, [sp, #0xc]           @ 0210C420 0c009de5
    add      r0, r8, r0               @ 0210C424 000088e0
    cmp      r0, #0                   @ 0210C428 000050e3
    movle    r0, #1                   @ 0210C42C 0100a0d3
    movgt    r0, r6                   @ 0210C430 0600a0c1
    and      r1, r0, #0xff            @ 0210C434 ff1000e2
    add      r0, sl, r5, lsl #2       @ 0210C438 05018ae0
    strh     r1, [r0, #2]             @ 0210C43C b210c0e1
    add      r5, r5, #1               @ 0210C440 015085e2
loc_0210C444:
    add      sb, sb, #1               @ 0210C444 019089e2
    cmp      sb, #5                   @ 0210C448 050059e3
    lsl      r7, r7, #1               @ 0210C44C 8770a0e1
    blt      sub_0210C3CC             @ 0210C450 ddffffba
    ldr      r2, [sp, #0x20]          @ 0210C454 20209de5
    ldrh     r0, [r2, #0xa]           @ 0210C458 ba00d2e1
    tst      r0, #0x800               @ 0210C45C 020b10e3
    beq      loc_0210C4D0             @ 0210C460 1a00000a
    ldrsb    r1, [r2]                 @ 0210C464 d010d2e1
    ldrsb    r2, [r2, #1]             @ 0210C468 d120d2e1
    mov      r7, #0                   @ 0210C46C 0070a0e3
    add      sb, sp, #0xc             @ 0210C470 0c908de2
    str      r7, [sp, #0xc]           @ 0210C474 0c708de5
    add      r0, sp, #0x14            @ 0210C478 14008de2
    add      r3, sp, #0x10            @ 0210C47C 10308de2
    add      r1, r1, #1               @ 0210C480 011081e2
    str      sb, [sp]                 @ 0210C484 00908de5
    bl       sub_0210C998             @ 0210C488 420100eb
    cmp      r0, #0                   @ 0210C48C 000050e3
    beq      loc_0210C4D0             @ 0210C490 0e00000a
    cmp      r5, #3                   @ 0210C494 030055e3
    addge    sp, sp, #0x24            @ 0210C498 24d08da2
    movge    r0, r5                   @ 0210C49C 0500a0a1
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C4A0 f08fbda8
    ldr      r1, [sp, #0x10]          @ 0210C4A4 10109de5
    lsl      r0, r5, #2               @ 0210C4A8 0501a0e1
    strh     r1, [sl, r0]             @ 0210C4AC b0108ae1
    ldr      r0, [sp, #0xc]           @ 0210C4B0 0c009de5
    add      r0, r8, r0               @ 0210C4B4 000088e0
    cmp      r0, #0                   @ 0210C4B8 000050e3
    movle    r7, #1                   @ 0210C4BC 0170a0d3
    add      r0, sl, r5, lsl #2       @ 0210C4C0 05018ae0
    and      r1, r7, #0xff            @ 0210C4C4 ff1007e2
    strh     r1, [r0, #2]             @ 0210C4C8 b210c0e1
    add      r5, r5, #1               @ 0210C4CC 015085e2
loc_0210C4D0:
    ldr      r2, [sp, #0x20]          @ 0210C4D0 20209de5
    ldrh     r0, [r2, #0xa]           @ 0210C4D4 ba00d2e1
    tst      r0, #0x400               @ 0210C4D8 010b10e3
    beq      loc_0210C548             @ 0210C4DC 1900000a
    ldrsb    r1, [r2]                 @ 0210C4E0 d010d2e1
    ldrsb    r2, [r2, #1]             @ 0210C4E4 d120d2e1
    mov      r7, #0                   @ 0210C4E8 0070a0e3
    add      sb, sp, #0xc             @ 0210C4EC 0c908de2
    str      r7, [sp, #0xc]           @ 0210C4F0 0c708de5
    add      r0, sp, #0x14            @ 0210C4F4 14008de2
    add      r3, sp, #0x10            @ 0210C4F8 10308de2
    sub      r1, r1, #1               @ 0210C4FC 011041e2
    str      sb, [sp]                 @ 0210C500 00908de5
    bl       sub_0210C998             @ 0210C504 230100eb
    cmp      r0, #0                   @ 0210C508 000050e3
    beq      loc_0210C548             @ 0210C50C 0d00000a
    cmp      r5, #3                   @ 0210C510 030055e3
    addge    sp, sp, #0x24            @ 0210C514 24d08da2
    movge    r0, r5                   @ 0210C518 0500a0a1
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C51C f08fbda8
    ldr      r1, [sp, #0x10]          @ 0210C520 10109de5
    lsl      r0, r5, #2               @ 0210C524 0501a0e1
    strh     r1, [sl, r0]             @ 0210C528 b0108ae1
    ldr      r0, [sp, #0xc]           @ 0210C52C 0c009de5
    add      r0, r8, r0               @ 0210C530 000088e0
    cmp      r0, #0                   @ 0210C534 000050e3
    add      r0, sl, r5, lsl #2       @ 0210C538 05018ae0
    movle    r7, #1                   @ 0210C53C 0170a0d3
    strh     r7, [r0, #2]             @ 0210C540 b270c0e1
    add      r5, r5, #1               @ 0210C544 015085e2
loc_0210C548:
    ldr      r1, [sp, #0x14]          @ 0210C548 14109de5
    ldr      r0, [sp, #4]             @ 0210C54C 04009de5
    add      r2, sp, #0x14            @ 0210C550 14208de2
    add      r1, r1, #1               @ 0210C554 011081e2
    bl       sub_0210C8F8             @ 0210C558 e60000eb
    cmp      r0, #0                   @ 0210C55C 000050e3
    bne      loc_0210C3AC             @ 0210C560 91ffff1a
loc_0210C564:
    mov      r6, #0                   @ 0210C564 0060a0e3
    mov      r4, #4                   @ 0210C568 0440a0e3
    mvn      fp, #0                   @ 0210C56C 00b0e0e3

@ ======================================================================
@ sub_0210C570  [arm]  addr=0x0210C570 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C570:
    .arm
    add      r7, r6, #1               @ 0210C570 017086e2
    cmp      r7, #3                   @ 0210C574 030057e3
    bge      loc_0210C5DC             @ 0210C578 170000aa

@ ======================================================================
@ sub_0210C57C  [arm]  addr=0x0210C57C size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C2C0, mi_cpu_copy8, sub_0210C57C, sub_0210C570
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C57C:
    .arm
    add      sb, sl, r7, lsl #2       @ 0210C57C 07918ae0
    add      r8, sl, r6, lsl #2       @ 0210C580 06818ae0
    mov      r0, r8                   @ 0210C584 0800a0e1
    mov      r1, sb                   @ 0210C588 0910a0e1
    bl       sub_0210C2C0             @ 0210C58C 4bffffeb
    cmp      r0, #1                   @ 0210C590 010050e3
    bne      loc_0210C5D0             @ 0210C594 0d00001a
    mov      r0, r8                   @ 0210C598 0800a0e1
    add      r1, sp, #8               @ 0210C59C 08108de2
    mov      r2, r4                   @ 0210C5A0 0420a0e1
    bl       mi_cpu_copy8             @ 0210C5A4 d5eefbeb
    mov      r0, sb                   @ 0210C5A8 0900a0e1
    mov      r1, r8                   @ 0210C5AC 0810a0e1
    mov      r2, r4                   @ 0210C5B0 0420a0e1
    bl       mi_cpu_copy8             @ 0210C5B4 d1eefbeb
    add      r0, sp, #8               @ 0210C5B8 08008de2
    mov      r1, sb                   @ 0210C5BC 0910a0e1
    mov      r2, r4                   @ 0210C5C0 0420a0e1
    bl       mi_cpu_copy8             @ 0210C5C4 cdeefbeb
    mov      r6, fp                   @ 0210C5C8 0b60a0e1
    mov      r7, #3                   @ 0210C5CC 0370a0e3
loc_0210C5D0:
    add      r7, r7, #1               @ 0210C5D0 017087e2
    cmp      r7, #3                   @ 0210C5D4 030057e3
    blt      sub_0210C57C             @ 0210C5D8 e7ffffba
loc_0210C5DC:
    add      r6, r6, #1               @ 0210C5DC 016086e2
    cmp      r6, #3                   @ 0210C5E0 030056e3
    blt      sub_0210C570             @ 0210C5E4 e1ffffba
    mov      r0, r5                   @ 0210C5E8 0500a0e1
    add      sp, sp, #0x24            @ 0210C5EC 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C5F0 f08fbde8

@ ======================================================================
@ sub_0210C5F4  [arm]  addr=0x0210C5F4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C5F4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210C5F4 f04f2de9
    sub      sp, sp, #0x24            @ 0210C5F8 24d04de2
    mov      r6, #0                   @ 0210C5FC 0060a0e3
    mov      sl, r1                   @ 0210C600 01a0a0e1
    str      r0, [sp, #4]             @ 0210C604 04008de5
    mov      r4, r6                   @ 0210C608 0640a0e1
    mov      r5, r6                   @ 0210C60C 0650a0e1
    mvn      r3, #0                   @ 0210C610 0030e0e3
    mov      r1, r6                   @ 0210C614 0610a0e1

@ ======================================================================
@ sub_0210C618  [arm]  addr=0x0210C618 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C618, sub_0210C8F8, sub_020AD664
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C618:
    .arm
    lsl      r2, r4, #2               @ 0210C618 0421a0e1
    add      r0, sl, r4, lsl #2       @ 0210C61C 04018ae0
    strh     r3, [sl, r2]             @ 0210C620 b2308ae1
    add      r4, r4, #1               @ 0210C624 014084e2
    strh     r1, [r0, #2]             @ 0210C628 b210c0e1
    cmp      r4, #2                   @ 0210C62C 020054e3
    blt      sub_0210C618             @ 0210C630 f8ffffba
    ldr      r0, [sp, #4]             @ 0210C634 04009de5
    add      r2, sp, #0x14            @ 0210C638 14208de2
    bl       sub_0210C8F8             @ 0210C63C ad0000eb
    cmp      r0, #0                   @ 0210C640 000050e3
    beq      loc_0210C70C             @ 0210C644 3000000a
loc_0210C648:
    ldr      r0, [sp, #4]             @ 0210C648 04009de5
    mov      r8, #0                   @ 0210C64C 0080a0e3
    bl       sub_020AD664             @ 0210C650 0384feeb
    cmp      r0, #0                   @ 0210C654 000050e3
    addgt    r8, r8, #1               @ 0210C658 018088c2
    mov      r7, #0x20                @ 0210C65C 2070a0e3
    mov      sb, #0                   @ 0210C660 0090a0e3
    add      r4, sp, #0xc             @ 0210C664 0c408de2
    add      fp, sp, #0x14            @ 0210C668 14b08de2

@ ======================================================================
@ sub_0210C66C  [arm]  addr=0x0210C66C size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C998, sub_0210C66C, sub_0210C8F8, sub_0210C2C0, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C66C:
    .arm
    ldr      r1, [sp, #0x20]          @ 0210C66C 20109de5
    ldrh     r0, [r1, #0xa]           @ 0210C670 ba00d1e1
    tst      r0, r7                   @ 0210C674 070010e1
    beq      loc_0210C6E0             @ 0210C678 1800000a
    ldrsb    r2, [r1, #1]             @ 0210C67C d120d1e1
    mov      r0, fp                   @ 0210C680 0b00a0e1
    mov      r1, sb                   @ 0210C684 0910a0e1
    str      r5, [sp, #0xc]           @ 0210C688 0c508de5
    add      r2, r2, #1               @ 0210C68C 012082e2
    add      r3, sp, #0x10            @ 0210C690 10308de2
    str      r4, [sp]                 @ 0210C694 00408de5
    bl       sub_0210C998             @ 0210C698 be0000eb
    cmp      r0, #0                   @ 0210C69C 000050e3
    beq      loc_0210C6E0             @ 0210C6A0 0e00000a
    cmp      r6, #2                   @ 0210C6A4 020056e3
    addge    sp, sp, #0x24            @ 0210C6A8 24d08da2
    movge    r0, r6                   @ 0210C6AC 0600a0a1
    popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C6B0 f08fbda8
    ldr      r1, [sp, #0x10]          @ 0210C6B4 10109de5
    lsl      r0, r6, #2               @ 0210C6B8 0601a0e1
    strh     r1, [sl, r0]             @ 0210C6BC b0108ae1
    ldr      r0, [sp, #0xc]           @ 0210C6C0 0c009de5
    mov      r1, #1                   @ 0210C6C4 0110a0e3
    add      r0, r8, r0               @ 0210C6C8 000088e0
    cmp      r0, #0                   @ 0210C6CC 000050e3
    add      r0, sl, r6, lsl #2       @ 0210C6D0 06018ae0
    movgt    r1, r5                   @ 0210C6D4 0510a0c1
    strh     r1, [r0, #2]             @ 0210C6D8 b210c0e1
    add      r6, r6, #1               @ 0210C6DC 016086e2
loc_0210C6E0:
    add      sb, sb, #1               @ 0210C6E0 019089e2
    cmp      sb, #5                   @ 0210C6E4 050059e3
    lsl      r7, r7, #1               @ 0210C6E8 8770a0e1
    blt      sub_0210C66C             @ 0210C6EC deffffba
    ldr      r1, [sp, #0x14]          @ 0210C6F0 14109de5
    ldr      r0, [sp, #4]             @ 0210C6F4 04009de5
    add      r2, sp, #0x14            @ 0210C6F8 14208de2
    add      r1, r1, #1               @ 0210C6FC 011081e2
    bl       sub_0210C8F8             @ 0210C700 7c0000eb
    cmp      r0, #0                   @ 0210C704 000050e3
    bne      loc_0210C648             @ 0210C708 ceffff1a
loc_0210C70C:
    mov      r0, sl                   @ 0210C70C 0a00a0e1
    add      r1, sl, #4               @ 0210C710 04108ae2
    bl       sub_0210C2C0             @ 0210C714 e9feffeb
    cmp      r0, #1                   @ 0210C718 010050e3
    bne      loc_0210C758             @ 0210C71C 0d00001a
    add      r5, sp, #8               @ 0210C720 08508de2
    mov      r4, #4                   @ 0210C724 0440a0e3
    mov      r0, sl                   @ 0210C728 0a00a0e1
    mov      r1, r5                   @ 0210C72C 0510a0e1
    mov      r2, r4                   @ 0210C730 0420a0e1
    bl       mi_cpu_copy8             @ 0210C734 71eefbeb
    mov      r1, sl                   @ 0210C738 0a10a0e1
    mov      r2, r4                   @ 0210C73C 0420a0e1
    add      r0, sl, #4               @ 0210C740 04008ae2
    bl       mi_cpu_copy8             @ 0210C744 6deefbeb
    mov      r0, r5                   @ 0210C748 0500a0e1
    mov      r2, r4                   @ 0210C74C 0420a0e1
    add      r1, sl, #4               @ 0210C750 04108ae2
    bl       mi_cpu_copy8             @ 0210C754 69eefbeb
loc_0210C758:
    mov      r0, r6                   @ 0210C758 0600a0e1
    add      sp, sp, #0x24            @ 0210C75C 24d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210C760 f08fbde8

@ ======================================================================
@ sub_0210C764  [arm]  addr=0x0210C764 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210C764:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 0210C764 f8472de9
    sub      sp, sp, #4               @ 0210C768 04d04de2
    mov      r6, #0                   @ 0210C76C 0060a0e3
    movs     sb, r1                   @ 0210C770 0190b0e1
    mov      r8, r2                   @ 0210C774 0280a0e1
    strb     r6, [sp]                 @ 0210C778 0060cde5
    strb     r6, [sp, #1]             @ 0210C77C 0160cde5
    addeq    sp, sp, #4               @ 0210C780 04d08d02
    moveq    r0, r6                   @ 0210C784 0600a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C788 f887bd08
    bl       species_get_info         @ 0210C78C 1180feeb
    ldr      r0, [r0]                 @ 0210C790 000090e5
    mov      r4, #1                   @ 0210C794 0140a0e3
    ldr      r0, [r0, #0x30]          @ 0210C798 300090e5
    mvn      sl, #0                   @ 0210C79C 00a0e0e3
    add      r5, r0, #4               @ 0210C7A0 045080e2

@ ======================================================================
@ sub_0210C7A4  [arm]  addr=0x0210C7A4 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CB38, sub_0210C7A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C7A4:
    .arm
    add      r0, r5, r6, lsl #2       @ 0210C7A4 060185e0
    ldr      r1, [r0]                 @ 0210C7A8 001090e5
    lsl      r1, r1, #0x18            @ 0210C7AC 011ca0e1
    asr      r1, r1, #0x18            @ 0210C7B0 411ca0e1
    cmp      r1, sl                   @ 0210C7B4 0a0051e1
    beq      loc_0210C7F8             @ 0210C7B8 0e00000a
    lsl      r7, r4, r6               @ 0210C7BC 1476a0e1
    ldrb     r3, [sp]                 @ 0210C7C0 0030dde5
    and      r2, r7, #0xff            @ 0210C7C4 ff2007e2
    mov      r1, sb                   @ 0210C7C8 0910a0e1
    orr      r2, r3, r2               @ 0210C7CC 022083e1
    strb     r2, [sp]                 @ 0210C7D0 0020cde5
    bl       sub_0210CB38             @ 0210C7D4 d70000eb
    cmp      r0, #0                   @ 0210C7D8 000050e3
    ldrbne   r1, [sp, #1]             @ 0210C7DC 0110dd15
    andne    r0, r7, #0xff            @ 0210C7E0 ff000712
    add      r6, r6, #1               @ 0210C7E4 016086e2
    orrne    r0, r1, r0               @ 0210C7E8 00008111
    strbne   r0, [sp, #1]             @ 0210C7EC 0100cd15
    cmp      r6, #5                   @ 0210C7F0 050056e3
    blt      sub_0210C7A4             @ 0210C7F4 eaffffba
loc_0210C7F8:
    cmp      r8, #0                   @ 0210C7F8 000058e3
    ldrbne   r1, [sp]                 @ 0210C7FC 0010dd15
    ldrbne   r0, [sp, #1]             @ 0210C800 0100dd15
    strbne   r1, [r8]                 @ 0210C804 0010c815
    strbne   r0, [r8, #1]             @ 0210C808 0100c815
    ldrb     r1, [sp]                 @ 0210C80C 0010dde5
    ldrb     r0, [sp, #1]             @ 0210C810 0100dde5
    cmp      r1, r0                   @ 0210C814 000051e1
    moveq    r0, #1                   @ 0210C818 0100a003
    movne    r0, #0                   @ 0210C81C 0000a013
    add      sp, sp, #4               @ 0210C820 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C824 f887bde8

@ ======================================================================
@ sub_0210C828  [arm]  addr=0x0210C828 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, digimon_uid_valid
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210C828:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0210C828 f0472de9
    sub      sp, sp, #0x10            @ 0210C82C 10d04de2
    mov      sl, r2                   @ 0210C830 02a0a0e1
    bl       digimon_find_by_uid      @ 0210C834 9c85feeb
    mov      r6, r0                   @ 0210C838 0060a0e1
    bl       digimon_uid_valid        @ 0210C83C 9185feeb
    cmp      r0, #0                   @ 0210C840 000050e3
    addeq    sp, sp, #0x10            @ 0210C844 10d08d02
    moveq    r0, #0                   @ 0210C848 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C84C f087bd08
    mov      r1, #0                   @ 0210C850 0010a0e3
    mvn      r0, #0                   @ 0210C854 0000e0e3

@ ======================================================================
@ sub_0210C858  [arm]  addr=0x0210C858 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C858, sub_0210C354, sub_0210C8EC
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C858:
    .arm
    str      r0, [sl, r1, lsl #2]     @ 0210C858 01018ae7
    add      r1, r1, #1               @ 0210C85C 011081e2
    cmp      r1, #3                   @ 0210C860 030051e3
    blt      sub_0210C858             @ 0210C864 fbffffba
    ldrsh    r0, [r6, #0xc]           @ 0210C868 fc00d6e1
    add      r5, sp, #2               @ 0210C86C 02508de2
    mov      r1, r5                   @ 0210C870 0510a0e1
    bl       sub_0210C354             @ 0210C874 b6feffeb
    mov      r7, r0                   @ 0210C878 0070a0e1
    mov      r8, #0                   @ 0210C87C 0080a0e3
    mov      sb, r8                   @ 0210C880 0890a0e1
    cmp      r7, #0                   @ 0210C884 000057e3
    ble      sub_0210C8EC             @ 0210C888 170000da
    add      r4, sp, #0               @ 0210C88C 00408de2

@ ======================================================================
@ sub_0210C890  [arm]  addr=0x0210C890 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C764, sub_0210C890
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C890:
    .arm
    add      r0, r5, sb, lsl #2       @ 0210C890 090185e0
    ldrsh    r0, [r0, #2]             @ 0210C894 f200d0e1
    lsl      r1, sb, #2               @ 0210C898 0911a0e1
    cmp      r0, #0                   @ 0210C89C 000050e3
    beq      loc_0210C8E0             @ 0210C8A0 0e00000a
    ldrsh    r0, [r5, r1]             @ 0210C8A4 f10095e1
    mov      r1, r6                   @ 0210C8A8 0610a0e1
    mov      r2, r4                   @ 0210C8AC 0420a0e1
    bl       sub_0210C764             @ 0210C8B0 abffffeb
    cmp      r0, #0                   @ 0210C8B4 000050e3
    ldrbne   r1, [sp]                 @ 0210C8B8 0010dd15
    cmpne    r1, #0                   @ 0210C8BC 00005113
    beq      loc_0210C8E0             @ 0210C8C0 0600000a
    ldrb     r0, [sp, #1]             @ 0210C8C4 0100dde5
    cmp      r1, r0                   @ 0210C8C8 000051e1
    lsleq    r0, sb, #2               @ 0210C8CC 0901a001
    ldrsheq  r0, [r5, r0]             @ 0210C8D0 f0009501
    moveq    r1, r8                   @ 0210C8D4 0810a001
    addeq    r8, r8, #1               @ 0210C8D8 01808802
    streq    r0, [sl, r1, lsl #2]     @ 0210C8DC 01018a07
loc_0210C8E0:
    add      sb, sb, #1               @ 0210C8E0 019089e2
    cmp      sb, r7                   @ 0210C8E4 070059e1
    blt      sub_0210C890             @ 0210C8E8 e8ffffba

@ ======================================================================
@ sub_0210C8EC  [arm]  addr=0x0210C8EC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C8EC:
    .arm
    mov      r0, r8                   @ 0210C8EC 0800a0e1
    add      sp, sp, #0x10            @ 0210C8F0 10d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C8F4 f087bde8

@ ======================================================================
@ sub_0210C8F8  [arm]  addr=0x0210C8F8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_0210C8F8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0210C8F8 f0472de9
    mov      r5, r1                   @ 0210C8FC 0150a0e1
    mov      r6, r0                   @ 0210C900 0060a0e1
    mov      r4, r2                   @ 0210C904 0240a0e1
    cmp      r5, #0x23                @ 0210C908 230055e3
    bge      loc_0210C990             @ 0210C90C 1f0000aa
    mov      r7, #0xc                 @ 0210C910 0c70a0e3
    mov      sl, #0                   @ 0210C914 00a0a0e3
    mvn      sb, #0                   @ 0210C918 0090e0e3
    mov      r8, r7                   @ 0210C91C 0780a0e1

@ ======================================================================
@ sub_0210C920  [arm]  addr=0x0210C920 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CF544, sub_0210C920
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C920:
    .arm
    mov      r0, r5                   @ 0210C920 0500a0e1
    bl       sub_020CF544             @ 0210C924 060bffeb
    ldr      r2, [r0]                 @ 0210C928 002090e5
    cmp      r2, #0                   @ 0210C92C 000052e3
    ldrsbne  r3, [r2, #2]             @ 0210C930 d230d211
    movne    r1, sl                   @ 0210C934 0a10a011
    cmpne    r3, sb                   @ 0210C938 09005311
    beq      loc_0210C984             @ 0210C93C 1000000a
loc_0210C940:
    mla      ip, r1, r8, r2           @ 0210C940 91282ce0
    ldrsb    r3, [ip, #2]             @ 0210C944 d230dce1
    cmp      r3, #0                   @ 0210C948 000053e3
    ldrsheq  r3, [ip, #4]             @ 0210C94C f430dc01
    cmpeq    r6, r3                   @ 0210C950 03005601
    bne      loc_0210C970             @ 0210C954 0500001a
    str      r0, [r4, #8]             @ 0210C958 080084e5
    str      r5, [r4]                 @ 0210C95C 005084e5
    str      r1, [r4, #4]             @ 0210C960 041084e5
    str      ip, [r4, #0xc]           @ 0210C964 0cc084e5
    mov      r0, #1                   @ 0210C968 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C96C f087bde8
loc_0210C970:
    add      r1, r1, #1               @ 0210C970 011081e2
    mla      r3, r1, r7, r2           @ 0210C974 912723e0
    ldrsb    r3, [r3, #2]             @ 0210C978 d230d3e1
    cmp      r3, sb                   @ 0210C97C 090053e1
    bne      loc_0210C940             @ 0210C980 eeffff1a
loc_0210C984:
    add      r5, r5, #1               @ 0210C984 015085e2
    cmp      r5, #0x23                @ 0210C988 230055e3
    blt      sub_0210C920             @ 0210C98C e3ffffba
loc_0210C990:
    mov      r0, #0                   @ 0210C990 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C994 f087bde8

@ ======================================================================
@ sub_0210C998  [arm]  addr=0x0210C998 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C9C0, sub_0210C9C8
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210C998:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 0210C998 f0472de9
    mov      r7, r0                   @ 0210C99C 0070a0e1
    mov      r6, r3                   @ 0210C9A0 0360a0e1
    cmp      r1, #0                   @ 0210C9A4 000051e3
    ldr      r5, [sp, #0x20]          @ 0210C9A8 20509de5
    blt      sub_0210C9C0             @ 0210C9AC 030000ba
    cmp      r1, #5                   @ 0210C9B0 050051e3
    bge      sub_0210C9C0             @ 0210C9B4 010000aa
    cmp      r2, #6                   @ 0210C9B8 060052e3
    blo      sub_0210C9C8             @ 0210C9BC 0100003a

@ ======================================================================
@ sub_0210C9C0  [arm]  addr=0x0210C9C0 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C9C0:
    .arm
    mov      r0, #0                   @ 0210C9C0 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210C9C4 f087bde8

@ ======================================================================
@ sub_0210C9C8  [arm]  addr=0x0210C9C8 size=0xEC  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020AD5A4, sub_0210CAB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210C9C8:
    .arm
    ldr      r3, [r7, #8]             @ 0210C9C8 083097e5
    mov      r0, #0                   @ 0210C9CC 0000a0e3
    ldr      r4, [r3]                 @ 0210C9D0 004093e5
    sub      r8, r0, #1               @ 0210C9D4 018040e2
    ldrsb    sb, [r4, #2]             @ 0210C9D8 d290d4e1
    mov      r3, r8                   @ 0210C9DC 0830a0e1
    cmp      sb, r8                   @ 0210C9E0 080059e1
    beq      loc_0210CA28             @ 0210C9E4 0f00000a
    mov      ip, #0xc                 @ 0210C9E8 0cc0a0e3
    mvn      lr, #0                   @ 0210C9EC 00e0e0e3
    mov      r8, ip                   @ 0210C9F0 0c80a0e1
loc_0210C9F4:
    mul      sl, r0, r8               @ 0210C9F4 90080ae0
    ldrsb    sb, [r4, sl]             @ 0210C9F8 da9094e1
    cmp      r1, sb                   @ 0210C9FC 090051e1
    addeq    sb, r4, sl               @ 0210CA00 0a908400
    ldrsbeq  sb, [sb, #1]             @ 0210CA04 d190d901
    cmpeq    r2, sb                   @ 0210CA08 09005201
    moveq    r3, r0                   @ 0210CA0C 0030a001
    beq      loc_0210CA28             @ 0210CA10 0400000a
    add      r0, r0, #1               @ 0210CA14 010080e2
    mla      sb, r0, ip, r4           @ 0210CA18 904c29e0
    ldrsb    sb, [sb, #2]             @ 0210CA1C d290d9e1
    cmp      sb, lr                   @ 0210CA20 0e0059e1
    bne      loc_0210C9F4             @ 0210CA24 f2ffff1a
loc_0210CA28:
    cmn      r3, #1                   @ 0210CA28 010073e3
    moveq    r0, #0                   @ 0210CA2C 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210CA30 f087bd08
    mov      r0, #0xc                 @ 0210CA34 0c00a0e3
    mla      r4, r3, r0, r4           @ 0210CA38 934024e0
    ldrsb    r1, [r4, #2]             @ 0210CA3C d210d4e1
    cmp      r1, #0                   @ 0210CA40 000051e3
    bne      loc_0210CA4C             @ 0210CA44 0000001a
    b        loc_0210CB04             @ 0210CA48 2d0000ea
loc_0210CA4C:
    sub      r0, r1, #1               @ 0210CA4C 010041e2
    lsl      r0, r0, #0x18            @ 0210CA50 000ca0e1
    asr      r0, r0, #0x18            @ 0210CA54 400ca0e1
    and      r0, r0, #0xff            @ 0210CA58 ff0000e2
    cmp      r0, #1                   @ 0210CA5C 010050e3
    bhi      loc_0210CA8C             @ 0210CA60 0900008a
    ldrsh    r0, [r4, #4]             @ 0210CA64 f400d4e1
    bl       sub_020AD5A4             @ 0210CA68 cd82feeb
    cmp      r0, #0                   @ 0210CA6C 000050e3
    ldreq    r0, [r5]                 @ 0210CA70 00009505
    mov      r1, r4                   @ 0210CA74 0410a0e1
    addeq    r0, r0, #1               @ 0210CA78 01008002
    streq    r0, [r5]                 @ 0210CA7C 00008505
    ldr      r0, [r7]                 @ 0210CA80 000097e5
    ldr      r2, [r7, #0xc]           @ 0210CA84 0c2097e5
    b        loc_0210CAFC             @ 0210CA88 1b0000ea
loc_0210CA8C:
    cmp      r1, #3                   @ 0210CA8C 030051e3
    bne      loc_0210CB28             @ 0210CA90 2400001a
    ldrsh    r0, [r4, #4]             @ 0210CA94 f400d4e1
    cmp      r0, #0                   @ 0210CA98 000050e3
    blt      sub_0210CAB4             @ 0210CA9C 040000ba
    bl       sub_020AD5A4             @ 0210CAA0 bf82feeb
    cmp      r0, #0                   @ 0210CAA4 000050e3
    ldreq    r0, [r5]                 @ 0210CAA8 00009505
    addeq    r0, r0, #1               @ 0210CAAC 01008002
    streq    r0, [r5]                 @ 0210CAB0 00008505

@ ======================================================================
@ sub_0210CAB4  [arm]  addr=0x0210CAB4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF560, sub_0210CAF0, sub_020AD5A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CAB4:
    .arm
    ldrsh    r0, [r4, #6]             @ 0210CAB4 f600d4e1
    ldrsb    r1, [r4, #8]             @ 0210CAB8 d810d4e1
    ldrsb    r2, [r4, #9]             @ 0210CABC d920d4e1
    bl       sub_020CF560             @ 0210CAC0 a60affeb
    movs     r7, r0                   @ 0210CAC4 0070b0e1
    moveq    r0, #0                   @ 0210CAC8 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210CACC f087bd08
    ldrsh    r0, [r7, #4]             @ 0210CAD0 f400d7e1
    cmp      r0, #0                   @ 0210CAD4 000050e3
    blt      sub_0210CAF0             @ 0210CAD8 040000ba
    bl       sub_020AD5A4             @ 0210CADC b082feeb
    cmp      r0, #0                   @ 0210CAE0 000050e3
    ldreq    r0, [r5]                 @ 0210CAE4 00009505
    addeq    r0, r0, #1               @ 0210CAE8 01008002
    streq    r0, [r5]                 @ 0210CAEC 00008505

@ ======================================================================
@ sub_0210CAF0  [arm]  addr=0x0210CAF0 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF600, sub_020AD664
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CAF0:
    .arm
    ldrsh    r0, [r4, #6]             @ 0210CAF0 f600d4e1
    mov      r1, r7                   @ 0210CAF4 0710a0e1
    mov      r2, #0                   @ 0210CAF8 0020a0e3
loc_0210CAFC:
    bl       sub_020CF600             @ 0210CAFC bf0affeb
    mov      r4, r0                   @ 0210CB00 0040a0e1
loc_0210CB04:
    ldrsh    r0, [r4, #4]             @ 0210CB04 f400d4e1
    bl       sub_020AD664             @ 0210CB08 d582feeb
    cmp      r0, #0                   @ 0210CB0C 000050e3
    ldrgt    r0, [r5]                 @ 0210CB10 000095c5
    addgt    r0, r0, #1               @ 0210CB14 010080c2
    strgt    r0, [r5]                 @ 0210CB18 000085c5
    ldrsh    r0, [r4, #4]             @ 0210CB1C f400d4e1
    str      r0, [r6]                 @ 0210CB20 000086e5
    b        loc_0210CB30             @ 0210CB24 010000ea
loc_0210CB28:
    mov      r0, #0                   @ 0210CB28 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210CB2C f087bde8
loc_0210CB30:
    mov      r0, #1                   @ 0210CB30 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 0210CB34 f087bde8

@ ======================================================================
@ sub_0210CB38  [arm]  addr=0x0210CB38 size=0x190  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CB38:
    .arm
    push     {r4, r5, r6, lr}         @ 0210CB38 70402de9
    mov      r4, r0                   @ 0210CB3C 0040a0e1
    cmp      r1, #0                   @ 0210CB40 000051e3
    moveq    r0, #0                   @ 0210CB44 0000a003
    popeq    {r4, r5, r6, pc}         @ 0210CB48 7080bd08
    ldr      r2, [r4]                 @ 0210CB4C 002094e5
    lsl      r0, r2, #0x18            @ 0210CB50 020ca0e1
    asr      r0, r0, #0x18            @ 0210CB54 400ca0e1
    add      r0, r0, #1               @ 0210CB58 010080e2
    cmp      r0, #0xc                 @ 0210CB5C 0c0050e3
    addls    pc, pc, r0, lsl #2       @ 0210CB60 00f18f90
    b        loc_0210CCC0             @ 0210CB64 550000ea
    .word    0xEA000054          @ 0210CB68
    .word    0xEA00000A          @ 0210CB6C
    .word    0xEA00000E          @ 0210CB70
    .word    0xEA000012          @ 0210CB74
    .word    0xEA000016          @ 0210CB78
    .word    0xEA00001A          @ 0210CB7C
    .word    0xEA00001E          @ 0210CB80
    .word    0xEA000022          @ 0210CB84
    .word    0xEA000026          @ 0210CB88
    .word    0xEA00002A          @ 0210CB8C
    .word    0xEA000039          @ 0210CB90
    .word    0xEA00003E          @ 0210CB94
    .word    0xEA000043          @ 0210CB98
    .word    0xE1D103DC          @ 0210CB9C
    .word    0xE1500442          @ 0210CBA0
    .word    0xBA000045          @ 0210CBA4
    .word    0xE3A00001          @ 0210CBA8
    .word    0xE8BD8070          @ 0210CBAC
    .word    0xE5910040          @ 0210CBB0
    .word    0xE1500442          @ 0210CBB4
    .word    0x3A000040          @ 0210CBB8
    .word    0xE3A00001          @ 0210CBBC
    .word    0xE8BD8070          @ 0210CBC0
    .word    0xE1D103F0          @ 0210CBC4
    .word    0xE1500442          @ 0210CBC8
    .word    0xBA00003B          @ 0210CBCC
    .word    0xE3A00001          @ 0210CBD0
    .word    0xE8BD8070          @ 0210CBD4
    .word    0xE1D103F2          @ 0210CBD8
    .word    0xE1500442          @ 0210CBDC
    .word    0xBA000036          @ 0210CBE0
    .word    0xE3A00001          @ 0210CBE4
    .word    0xE8BD8070          @ 0210CBE8
    .word    0xE1D103F4          @ 0210CBEC
    .word    0xE1500442          @ 0210CBF0
    .word    0xBA000031          @ 0210CBF4
    .word    0xE3A00001          @ 0210CBF8
    .word    0xE8BD8070          @ 0210CBFC
    .word    0xE1D103DD          @ 0210CC00
    .word    0xE1500442          @ 0210CC04
    .word    0xBA00002C          @ 0210CC08
    .word    0xE3A00001          @ 0210CC0C
    .word    0xE8BD8070          @ 0210CC10
    .word    0xE1D103F6          @ 0210CC14
    .word    0xE1500442          @ 0210CC18
    .word    0xBA000027          @ 0210CC1C
    .word    0xE3A00001          @ 0210CC20
    .word    0xE8BD8070          @ 0210CC24
    .word    0xE1D103DA          @ 0210CC28
    .word    0xE1500442          @ 0210CC2C
    .word    0xBA000022          @ 0210CC30
    .word    0xE3A00001          @ 0210CC34
    .word    0xE8BD8070          @ 0210CC38
    .word    0xE3A06000          @ 0210CC3C
    .word    0xE1A00006          @ 0210CC40
    .word    0xEBFE8486          @ 0210CC44
    .word    0xE1A05000          @ 0210CC48
    .word    0xEBFE848D          @ 0210CC4C
    .word    0xE3500000          @ 0210CC50
    .word    0x0A000004          @ 0210CC54
    .word    0xE1D510FC          @ 0210CC58
    .word    0xE5940000          @ 0210CC5C
    .word    0xE1510440          @ 0210CC60
    .word    0x03A00001          @ 0210CC64
    .word    0x08BD8070          @ 0210CC68
    .word    0xE2866001          @ 0210CC6C
    .word    0xE3560028          @ 0210CC70
    .word    0xBAFFFFF1          @ 0210CC74
    .word    0xEA000010          @ 0210CC78
    .word    0xE1A00442          @ 0210CC7C
    .word    0xEBFE86BD          @ 0210CC80
    .word    0xE3500000          @ 0210CC84
    .word    0x0A00000C          @ 0210CC88
    .word    0xE3A00001          @ 0210CC8C
    .word    0xE8BD8070          @ 0210CC90
    .word    0xE1A00442          @ 0210CC94
    .word    0xEBFE8271          @ 0210CC98
    .word    0xE3500000          @ 0210CC9C
    .word    0x1A000006          @ 0210CCA0
    .word    0xE3A00001          @ 0210CCA4
    .word    0xE8BD8070          @ 0210CCA8
    .word    0xE1A00442          @ 0210CCAC
    .word    0xEBFE823B          @ 0210CCB0
    .word    0xE3500000          @ 0210CCB4
    .word    0x13A00001          @ 0210CCB8
    .word    0x18BD8070          @ 0210CCBC
loc_0210CCC0:
    mov      r0, #0                   @ 0210CCC0 0000a0e3
    pop      {r4, r5, r6, pc}         @ 0210CCC4 7080bde8

@ ======================================================================
@ sub_0210CCC8  [arm]  addr=0x0210CCC8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CD64, sub_020AC8E4
@   - Called from 6 known site(s)
@ ======================================================================
sub_0210CCC8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210CCC8 f0412de9
    mvn      r7, #0                   @ 0210CCCC 0070e0e3
    bl       sub_0210CD64             @ 0210CCD0 230000eb
    movs     r4, r0                   @ 0210CCD4 0040b0e1
    movmi    r0, r7                   @ 0210CCD8 0700a041
    popmi    {r4, r5, r6, r7, r8, pc} @ 0210CCDC f081bd48
    bl       sub_020AC8E4             @ 0210CCE0 ff7efeeb
    cmp      r0, #0                   @ 0210CCE4 000050e3
    moveq    r0, r7                   @ 0210CCE8 0700a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210CCEC f081bd08
    ldr      r0, [r0, #0xc]           @ 0210CCF0 0c0090e5
    ldrsh    r0, [r0, #2]             @ 0210CCF4 f200d0e1
    cmp      r0, #0                   @ 0210CCF8 000050e3
    movge    r0, r7                   @ 0210CCFC 0700a0a1
    popge    {r4, r5, r6, r7, r8, pc} @ 0210CD00 f081bda8
    mov      r8, #0x36                @ 0210CD04 3680a0e3
    mov      r6, #0                   @ 0210CD08 0060a0e3
    mov      r5, #1                   @ 0210CD0C 0150a0e3

@ ======================================================================
@ sub_0210CD10  [arm]  addr=0x0210CD10 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_0210CD10
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CD10:
    .arm
    mov      r0, r8                   @ 0210CD10 0800a0e1
    bl       species_get_info         @ 0210CD14 af7efeeb
    cmp      r0, #0                   @ 0210CD18 000050e3
    ldrne    r2, [r0]                 @ 0210CD1C 00209015
    cmpne    r2, #0                   @ 0210CD20 00005213
    beq      loc_0210CD50             @ 0210CD24 0900000a
    ldrsh    r0, [r2, #0x26]          @ 0210CD28 f602d2e1
    mov      r1, r7                   @ 0210CD2C 0710a0e1
    cmp      r0, r4                   @ 0210CD30 040050e1
    ldrsh    r0, [r2, #0x28]          @ 0210CD34 f802d2e1
    moveq    r1, r6                   @ 0210CD38 0610a001
    cmp      r0, r4                   @ 0210CD3C 040050e1
    moveq    r1, r5                   @ 0210CD40 0510a001
    cmp      r1, r7                   @ 0210CD44 070051e1
    movne    r0, r8                   @ 0210CD48 0800a011
    popne    {r4, r5, r6, r7, r8, pc} @ 0210CD4C f081bd18
loc_0210CD50:
    add      r8, r8, #1               @ 0210CD50 018088e2
    cmp      r8, #0x170               @ 0210CD54 170e58e3
    blt      sub_0210CD10             @ 0210CD58 ecffffba
    mvn      r0, #0                   @ 0210CD5C 0000e0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0210CD60 f081bde8

@ ======================================================================
@ sub_0210CD64  [arm]  addr=0x0210CD64 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 10 known site(s)
@ ======================================================================
sub_0210CD64:
    .arm
    push     {r4, lr}                 @ 0210CD64 10402de9
    mov      r4, r0                   @ 0210CD68 0040a0e1
    bl       sub_020AC8E4             @ 0210CD6C dc7efeeb
    cmp      r0, #0                   @ 0210CD70 000050e3
    mvneq    r0, #0                   @ 0210CD74 0000e003
    popeq    {r4, pc}                 @ 0210CD78 1080bd08
    ldrsb    r1, [r0]                 @ 0210CD7C d010d0e1
    cmp      r1, #4                   @ 0210CD80 040051e3
    moveq    r0, r4                   @ 0210CD84 0400a001
    popeq    {r4, pc}                 @ 0210CD88 1080bd08
    cmp      r1, #5                   @ 0210CD8C 050051e3
    mvnne    r0, #0                   @ 0210CD90 0000e013
    popne    {r4, pc}                 @ 0210CD94 1080bd18
    ldr      r0, [r0, #0xc]           @ 0210CD98 0c0090e5
    ldr      r4, [r0]                 @ 0210CD9C 004090e5
    mov      r0, r4                   @ 0210CDA0 0400a0e1
    bl       sub_020AC8E4             @ 0210CDA4 ce7efeeb
    mov      r0, r4                   @ 0210CDA8 0400a0e1
    pop      {r4, pc}                 @ 0210CDAC 1080bde8

@ ======================================================================
@ sub_0210CDB0  [arm]  addr=0x0210CDB0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CDB0:
    .arm
    push     {r4, r5, r6, lr}         @ 0210CDB0 70402de9
    mov      r6, r0                   @ 0210CDB4 0060a0e1
    bl       sub_020AC8E4             @ 0210CDB8 c97efeeb
    cmp      r0, #0                   @ 0210CDBC 000050e3
    mvneq    r0, #0                   @ 0210CDC0 0000e003
    popeq    {r4, r5, r6, pc}         @ 0210CDC4 7080bd08
    ldrsb    r0, [r0]                 @ 0210CDC8 d000d0e1
    cmp      r0, #5                   @ 0210CDCC 050050e3
    moveq    r0, r6                   @ 0210CDD0 0600a001
    popeq    {r4, r5, r6, pc}         @ 0210CDD4 7080bd08
    cmp      r0, #4                   @ 0210CDD8 040050e3
    bne      loc_0210CE10             @ 0210CDDC 0b00001a
    ldr      r5, [pc, #0x30]          @ 0210CDE0 30509fe5
    add      r4, r5, #0xfc            @ 0210CDE4 fc4085e2

@ ======================================================================
@ sub_0210CDE8  [arm]  addr=0x0210CDE8 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_0210CDE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CDE8:
    .arm
    mov      r0, r5                   @ 0210CDE8 0500a0e1
    bl       sub_020AC8E4             @ 0210CDEC bc7efeeb
    ldr      r0, [r0, #0xc]           @ 0210CDF0 0c0090e5
    ldr      r0, [r0]                 @ 0210CDF4 000090e5
    cmp      r0, r6                   @ 0210CDF8 060050e1
    moveq    r0, r5                   @ 0210CDFC 0500a001
    popeq    {r4, r5, r6, pc}         @ 0210CE00 7080bd08
    add      r5, r5, #1               @ 0210CE04 015085e2
    cmp      r5, r4                   @ 0210CE08 040055e1
    ble      sub_0210CDE8             @ 0210CE0C f5ffffda
loc_0210CE10:
    mvn      r0, #0                   @ 0210CE10 0000e0e3
    pop      {r4, r5, r6, pc}         @ 0210CE14 7080bde8
    .word    0x0000021B          @ 0210CE18

@ ======================================================================
@ sub_0210CE1C  [arm]  addr=0x0210CE1C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_0210CD64, sub_020AD508
@   - Called from 5 known site(s)
@ ======================================================================
sub_0210CE1C:
    .arm
    push     {r4, lr}                 @ 0210CE1C 10402de9
    mov      r4, r0                   @ 0210CE20 0040a0e1
    bl       sub_020AC8E4             @ 0210CE24 ae7efeeb
    cmp      r0, #0                   @ 0210CE28 000050e3
    moveq    r0, #0                   @ 0210CE2C 0000a003
    popeq    {r4, pc}                 @ 0210CE30 1080bd08
    mov      r0, r4                   @ 0210CE34 0400a0e1
    bl       sub_0210CD64             @ 0210CE38 c9ffffeb
    movs     r4, r0                   @ 0210CE3C 0040b0e1
    movmi    r0, #0                   @ 0210CE40 0000a043
    popmi    {r4, pc}                 @ 0210CE44 1080bd48
    bl       sub_020AC8E4             @ 0210CE48 a57efeeb
    mov      r0, r4                   @ 0210CE4C 0400a0e1
    bl       sub_020AD508             @ 0210CE50 ac81feeb
    cmp      r0, #0                   @ 0210CE54 000050e3
    movgt    r0, #1                   @ 0210CE58 0100a0c3
    movle    r0, #0                   @ 0210CE5C 0000a0d3
    pop      {r4, pc}                 @ 0210CE60 1080bde8

@ ======================================================================
@ sub_0210CE64  [arm]  addr=0x0210CE64 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CD64
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210CE64:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 0210CE64 f84f2de9
    bl       sub_0210CD64             @ 0210CE68 bdffffeb
    movs     sl, r0                   @ 0210CE6C 00a0b0e1
    mvnmi    r0, #0                   @ 0210CE70 0000e043
    popmi    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210CE74 f88fbd48
    mov      sb, #0                   @ 0210CE78 0090a0e3
    mov      fp, sb                   @ 0210CE7C 09b0a0e1

@ ======================================================================
@ sub_0210CE80  [arm]  addr=0x0210CE80 size=0xB0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CF544, species_get_info, sub_0210CE80
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CE80:
    .arm
    mov      r0, sb                   @ 0210CE80 0900a0e1
    bl       sub_020CF544             @ 0210CE84 ae09ffeb
    movs     r8, r0                   @ 0210CE88 0080b0e1
    ldrne    r1, [r8]                 @ 0210CE8C 00109815
    cmpne    r1, #0                   @ 0210CE90 00005113
    ldrsbne  r0, [r1, #2]             @ 0210CE94 d200d111
    mvnne    r6, #0                   @ 0210CE98 0060e013
    movne    r7, fp                   @ 0210CE9C 0b70a011
    cmpne    r0, r6                   @ 0210CEA0 06005011
    beq      loc_0210CF1C             @ 0210CEA4 1c00000a
    mov      r4, #0xc                 @ 0210CEA8 0c40a0e3
    mov      r5, r4                   @ 0210CEAC 0450a0e1
loc_0210CEB0:
    mla      r1, r7, r5, r1           @ 0210CEB0 971521e0
    ldrsb    r0, [r1, #2]             @ 0210CEB4 d200d1e1
    cmp      r0, #0                   @ 0210CEB8 000050e3
    ldrsh    r0, [r1, #4]             @ 0210CEBC f400d1e1
    bne      loc_0210CEF8             @ 0210CEC0 0c00001a
    bl       species_get_info         @ 0210CEC4 437efeeb
    cmp      r0, #0                   @ 0210CEC8 000050e3
    ldrne    r1, [r0]                 @ 0210CECC 00109015
    cmpne    r1, #0                   @ 0210CED0 00005113
    beq      loc_0210CF04             @ 0210CED4 0a00000a
    ldrsh    r0, [r1, #0x26]          @ 0210CED8 f602d1e1
    cmp      r0, sl                   @ 0210CEDC 0a0050e1
    beq      loc_0210CEF0             @ 0210CEE0 0200000a
    ldrsh    r0, [r1, #0x28]          @ 0210CEE4 f802d1e1
    cmp      r0, sl                   @ 0210CEE8 0a0050e1
    bne      loc_0210CF04             @ 0210CEEC 0400001a
loc_0210CEF0:
    mov      r0, sb                   @ 0210CEF0 0900a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210CEF4 f88fbde8
loc_0210CEF8:
    cmp      sl, r0                   @ 0210CEF8 00005ae1
    moveq    r0, sb                   @ 0210CEFC 0900a001
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210CF00 f88fbd08
loc_0210CF04:
    ldr      r1, [r8]                 @ 0210CF04 001098e5
    add      r7, r7, #1               @ 0210CF08 017087e2
    mla      r0, r7, r4, r1           @ 0210CF0C 971420e0
    ldrsb    r0, [r0, #2]             @ 0210CF10 d200d0e1
    cmp      r0, r6                   @ 0210CF14 060050e1
    bne      loc_0210CEB0             @ 0210CF18 e4ffff1a
loc_0210CF1C:
    add      sb, sb, #1               @ 0210CF1C 019089e2
    cmp      sb, #0x23                @ 0210CF20 230059e3
    blt      sub_0210CE80             @ 0210CF24 d5ffffba
    mvn      r0, #0                   @ 0210CF28 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0210CF2C f88fbde8

@ ======================================================================
@ sub_0210CF30  [arm]  addr=0x0210CF30 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CD64, sub_0210CCC8, species_get_info
@   - Called from 5 known site(s)
@ ======================================================================
sub_0210CF30:
    .arm
    push     {r3, lr}                 @ 0210CF30 08402de9
    bl       sub_0210CD64             @ 0210CF34 8affffeb
    cmp      r0, #0                   @ 0210CF38 000050e3
    mvnlt    r0, #0                   @ 0210CF3C 0000e0b3
    poplt    {r3, pc}                 @ 0210CF40 0880bdb8
    bl       sub_0210CCC8             @ 0210CF44 5fffffeb
    bl       species_get_info         @ 0210CF48 227efeeb
    cmp      r0, #0                   @ 0210CF4C 000050e3
    ldrne    r0, [r0]                 @ 0210CF50 00009015
    cmpne    r0, #0                   @ 0210CF54 00005013
    mvneq    r0, #0                   @ 0210CF58 0000e003
    ldrsbne  r0, [r0, #3]             @ 0210CF5C d300d011
    pop      {r3, pc}                 @ 0210CF60 0880bde8

@ ======================================================================
@ sub_0210CF64  [arm]  addr=0x0210CF64 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210CF64:
    .arm
    push     {r4, r5, r6, lr}         @ 0210CF64 70402de9
    ldr      r5, [pc, #0x28]          @ 0210CF68 28509fe5
    mov      r6, #0                   @ 0210CF6C 0060a0e3
    add      r4, r5, #0xfc            @ 0210CF70 fc4085e2

@ ======================================================================
@ sub_0210CF74  [arm]  addr=0x0210CF74 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AD5A4, sub_0210CF74
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210CF74:
    .arm
    mov      r0, r5                   @ 0210CF74 0500a0e1
    bl       sub_020AD5A4             @ 0210CF78 8981feeb
    cmp      r0, #0                   @ 0210CF7C 000050e3
    add      r5, r5, #1               @ 0210CF80 015085e2
    addne    r6, r6, #1               @ 0210CF84 01608612
    cmp      r5, r4                   @ 0210CF88 040055e1
    ble      sub_0210CF74             @ 0210CF8C f8ffffda
    mov      r0, r6                   @ 0210CF90 0600a0e1
    pop      {r4, r5, r6, pc}         @ 0210CF94 7080bde8
    .word    0x0000011E          @ 0210CF98

@ ======================================================================
@ sub_0210CF9C  [arm]  addr=0x0210CF9C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210CF9C:
    .arm
    push     {r3, lr}                 @ 0210CF9C 08402de9
    ldr      r0, [pc, #0x14]          @ 0210CFA0 14009fe5
    ldr      r0, [r0]                 @ 0210CFA4 000090e5
    cmp      r0, #0                   @ 0210CFA8 000050e3
    moveq    r0, #0                   @ 0210CFAC 0000a003
    popeq    {r3, pc}                 @ 0210CFB0 0880bd08
    bl       task_find_by_id          @ 0210CFB4 68b0fdeb
    pop      {r3, pc}                 @ 0210CFB8 0880bde8
    .word    0x0223BB78          @ 0210CFBC

@ ======================================================================
@ sub_0210CFC0  [arm]  addr=0x0210CFC0 size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, species_get_info, sub_020AE148, sub_020AE46C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210CFC0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210CFC0 f8432de9
    mov      sb, r0                   @ 0210CFC4 0090a0e1
    mov      r8, r1                   @ 0210CFC8 0180a0e1
    mov      r7, r2                   @ 0210CFCC 0270a0e1
    mov      r6, r3                   @ 0210CFD0 0360a0e1
    mov      r4, #0                   @ 0210CFD4 0040a0e3
    bl       digimon_find_by_uid      @ 0210CFD8 b383feeb
    mov      r5, r0                   @ 0210CFDC 0050a0e1
    ldrsh    r0, [r5, #0xc]           @ 0210CFE0 fc00d5e1
    bl       species_get_info         @ 0210CFE4 fb7dfeeb
    ldr      r0, [r5, #0x24]          @ 0210CFE8 240095e5
    tst      r0, #2                   @ 0210CFEC 020010e3
    orrne    r4, r4, #8               @ 0210CFF0 08408413
    tst      r0, #1                   @ 0210CFF4 010010e3
    orrne    r4, r4, #4               @ 0210CFF8 04408413
    tst      r0, #4                   @ 0210CFFC 040010e3
    orrne    r4, r4, #0x10            @ 0210D000 10408413
    tst      r0, #8                   @ 0210D004 080010e3
    orrne    r4, r4, #0x20            @ 0210D008 20408413
    tst      r0, #0x10                @ 0210D00C 100010e3
    ldrsb    r0, [r5, #0x3a]          @ 0210D010 da03d5e1
    orrne    r4, r4, #0x40            @ 0210D014 40408413
    cmp      r0, #0x64                @ 0210D018 640050e3
    orrlt    r4, r4, #2               @ 0210D01C 024084b3
    bl       sub_020AE148             @ 0210D020 4884feeb
    cmp      r0, #1                   @ 0210D024 010050e3
    ldr      r0, [r5, #4]             @ 0210D028 040095e5
    orrle    r4, r4, #1               @ 0210D02C 014084d3
    cmp      r0, r6                   @ 0210D030 060050e1
    ldr      r2, [r5]                 @ 0210D034 002095e5
    mov      r0, sb                   @ 0210D038 0900a0e1
    cmpeq    r2, r7                   @ 0210D03C 07005201
    mov      r1, r8                   @ 0210D040 0810a0e1
    orreq    r4, r4, #0x100           @ 0210D044 014c8403
    bl       sub_020AE46C             @ 0210D048 0785feeb
    cmp      r0, #0                   @ 0210D04C 000050e3
    orrne    r4, r4, #0x200           @ 0210D050 024c8413
    mov      r0, r4                   @ 0210D054 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210D058 f883bde8
    .word    0xE3A02000          @ 0210D05C
    .word    0xE5802000          @ 0210D060
    .word    0xE5802004          @ 0210D064
    .word    0xE1C020B8          @ 0210D068
    .word    0xE1C020BA          @ 0210D06C
    .word    0xE1C020BC          @ 0210D070
    .word    0xE1C020BE          @ 0210D074
    .word    0xE12FFF1E          @ 0210D078

@ ======================================================================
@ cache_mpu_0210D07C  [arm]  addr=0x0210D07C size=0x78  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_0210D07C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210D07C f0412de9
    ldr      r8, [pc, #0x60]          @ 0210D080 60809fe5
    mov      r7, r0                   @ 0210D084 0070a0e1
    ldr      r0, [r8]                 @ 0210D088 000098e5
    mov      r6, r1                   @ 0210D08C 0160a0e1
    cmp      r0, #0                   @ 0210D090 000050e3
    mov      r4, r2                   @ 0210D094 0240a0e1
    mov      r5, r3                   @ 0210D098 0350a0e1
    movne    r0, #0                   @ 0210D09C 0000a013
    popne    {r4, r5, r6, r7, r8, pc} @ 0210D0A0 f081bd18
    ldr      r0, [pc, #0x40]          @ 0210D0A4 40009fe5 | func pointer
    ldr      r1, [pc, #0x40]          @ 0210D0A8 40109fe5 | ptr 0x0210DACC
    mov      r2, #0x200               @ 0210D0AC 022ca0e3
    bl       cache_mpu_02079040       @ 0210D0B0 e2affdeb
    ldr      r2, [r0, #0x14]          @ 0210D0B4 142090e5
    mov      r1, #0                   @ 0210D0B8 0010a0e3
    str      r2, [r8]                 @ 0210D0BC 002088e5
    str      r1, [r0, #0x38]          @ 0210D0C0 381080e5
    str      r1, [r0, #0x3c]          @ 0210D0C4 3c1080e5
    str      r1, [r0, #0x34]          @ 0210D0C8 341080e5
    str      r6, [r0, #0x24]          @ 0210D0CC 246080e5
    str      r7, [r0, #0x1c]          @ 0210D0D0 1c7080e5
    str      r1, [r0, #0x20]          @ 0210D0D4 201080e5
    str      r4, [r0, #0x2c]          @ 0210D0D8 2c4080e5
    str      r5, [r0, #0x30]          @ 0210D0DC 305080e5
    mov      r0, #1                   @ 0210D0E0 0100a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D0E4 f081bde8
    .word    0x0223BB78          @ 0210D0E8
    .word    0x0210D14C          @ 0210D0EC | func pointer -> sub_0210D14C
    .word    0x0210DACC          @ 0210D0F0

@ ======================================================================
@ sub_0210D0F4  [arm]  addr=0x0210D0F4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CF9C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210D0F4:
    .arm
    push     {r3, lr}                 @ 0210D0F4 08402de9
    bl       sub_0210CF9C             @ 0210D0F8 a7ffffeb
    cmp      r0, #0                   @ 0210D0FC 000050e3
    ldrne    r0, [r0, #0x38]          @ 0210D100 38009015
    mvneq    r0, #0                   @ 0210D104 0000e003
    pop      {r3, pc}                 @ 0210D108 0880bde8

@ ======================================================================
@ sub_0210D10C  [arm]  addr=0x0210D10C size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210CF9C
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210D10C:
    .arm
    push     {r3, lr}                 @ 0210D10C 08402de9
    bl       sub_0210CF9C             @ 0210D110 a1ffffeb
    cmp      r0, #0                   @ 0210D114 000050e3
    moveq    r0, #0                   @ 0210D118 0000a003
    ldrne    r1, [r0, #0x20]          @ 0210D11C 20109015
    orrne    r1, r1, #1               @ 0210D120 01108113
    strne    r1, [r0, #0x20]          @ 0210D124 20108015
    movne    r0, #1                   @ 0210D128 0100a013
    pop      {r3, pc}                 @ 0210D12C 0880bde8
    .word    0xE59F0010          @ 0210D130
    .word    0xE5900000          @ 0210D134
    .word    0xE3500000          @ 0210D138
    .word    0x03A00001          @ 0210D13C
    .word    0x13A00000          @ 0210D140
    .word    0xE12FFF1E          @ 0210D144
    .word    0x0223BB78          @ 0210D148

@ ======================================================================
@ sub_0210D14C  [arm]  addr=0x0210D14C size=0x994  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_0210DAE0, sub_0210DC60, sub_0210DD90, sub_02079920, sub_020E2DB4, sub_020E2DDC, 0x020E01E0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210D14C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0210D14C f0412de9
    sub      sp, sp, #0x118           @ 0210D150 46df4de2
    mov      r7, #1                   @ 0210D154 0170a0e3
    mov      r8, #0                   @ 0210D158 0080a0e3
    bl       task_get_current         @ 0210D15C f7affdeb
    mov      r4, r0                   @ 0210D160 0040a0e1
    ldr      r1, [r4, #0x34]          @ 0210D164 341094e5
    ldr      r6, [pc, #0x944]         @ 0210D168 44699fe5
    cmp      r1, r6                   @ 0210D16C 060051e1
    bgt      loc_0210D210             @ 0210D170 260000ca
    bge      loc_0210D7A0             @ 0210D174 890100aa
    cmp      r1, #0x7d0               @ 0210D178 7d0e51e3
    bgt      loc_0210D1B4             @ 0210D17C 0c0000ca
    bge      loc_0210D510             @ 0210D180 e20000aa
    cmp      r1, #0x3e8               @ 0210D184 fa0f51e3
    bgt      loc_0210D1A0             @ 0210D188 040000ca
    bge      loc_0210D2E8             @ 0210D18C 550000aa
    cmp      r1, #0                   @ 0210D190 000051e3
    beq      loc_0210D2C4             @ 0210D194 4a00000a
    add      sp, sp, #0x118           @ 0210D198 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D19C f081bde8
loc_0210D1A0:
    ldr      r0, [pc, #0x910]         @ 0210D1A0 10099fe5
    cmp      r1, r0                   @ 0210D1A4 000051e1
    beq      loc_0210D324             @ 0210D1A8 5d00000a
    add      sp, sp, #0x118           @ 0210D1AC 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D1B0 f081bde8
loc_0210D1B4:
    sub      r2, r6, #0x12c           @ 0210D1B4 4b2f46e2
    cmp      r1, r2                   @ 0210D1B8 020051e1
    bgt      loc_0210D1E0             @ 0210D1BC 070000ca
    mov      r0, r2                   @ 0210D1C0 0200a0e1
    cmp      r1, r0                   @ 0210D1C4 000051e1
    bge      loc_0210D6CC             @ 0210D1C8 3f0100aa
    sub      r0, r6, #0x4b0           @ 0210D1CC 4b0e46e2
    cmp      r1, r0                   @ 0210D1D0 000051e1
    beq      loc_0210D6B4             @ 0210D1D4 3601000a
    add      sp, sp, #0x118           @ 0210D1D8 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D1DC f081bde8
loc_0210D1E0:
    sub      r2, r6, #0xc8            @ 0210D1E0 c82046e2
    cmp      r1, r2                   @ 0210D1E4 020051e1
    bgt      loc_0210D200             @ 0210D1E8 040000ca
    mov      r0, r2                   @ 0210D1EC 0200a0e1
    cmp      r1, r0                   @ 0210D1F0 000051e1
    beq      loc_0210D6F0             @ 0210D1F4 3d01000a
    add      sp, sp, #0x118           @ 0210D1F8 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D1FC f081bde8
loc_0210D200:
    cmp      r1, #0xc80               @ 0210D200 320d51e3
    beq      loc_0210D71C             @ 0210D204 4401000a
    add      sp, sp, #0x118           @ 0210D208 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D20C f081bde8
loc_0210D210:
    ldr      r5, [pc, #0x8a4]         @ 0210D210 a4589fe5
    cmp      r1, r5                   @ 0210D214 050051e1
    bgt      loc_0210D26C             @ 0210D218 130000ca
    bge      loc_0210D9A4             @ 0210D21C e00100aa
    add      r0, r6, #0x320           @ 0210D220 320e86e2
    cmp      r1, r0                   @ 0210D224 000051e1
    bgt      loc_0210D240             @ 0210D228 040000ca
    bge      loc_0210D8AC             @ 0210D22C 9e0100aa
    cmp      r1, #0xfa0               @ 0210D230 fa0e51e3
    beq      loc_0210D7BC             @ 0210D234 6001000a
    add      sp, sp, #0x118           @ 0210D238 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D23C f081bde8
loc_0210D240:
    sub      r0, r5, #0x3e8           @ 0210D240 fa0f45e2
    cmp      r1, r0                   @ 0210D244 000051e1
    bgt      loc_0210D258             @ 0210D248 020000ca
    beq      loc_0210D8D8             @ 0210D24C a101000a
    add      sp, sp, #0x118           @ 0210D250 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D254 f081bde8
loc_0210D258:
    sub      r0, r5, #0x384           @ 0210D258 e10f45e2
    cmp      r1, r0                   @ 0210D25C 000051e1
    beq      loc_0210D970             @ 0210D260 c201000a
    add      sp, sp, #0x118           @ 0210D264 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D268 f081bde8
loc_0210D26C:
    add      r2, r5, #0xc8            @ 0210D26C c82085e2
    cmp      r1, r2                   @ 0210D270 020051e1
    bgt      loc_0210D298             @ 0210D274 070000ca
    mov      r0, r2                   @ 0210D278 0200a0e1
    cmp      r1, r0                   @ 0210D27C 000051e1
    bge      loc_0210D9F0             @ 0210D280 da0100aa
    add      r0, r5, #0x64            @ 0210D284 640085e2
    cmp      r1, r0                   @ 0210D288 000051e1
    beq      loc_0210D9C8             @ 0210D28C cd01000a
    add      sp, sp, #0x118           @ 0210D290 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D294 f081bde8
loc_0210D298:
    ldr      r2, [pc, #0x820]         @ 0210D298 20289fe5
    cmp      r1, r2                   @ 0210D29C 020051e1
    bgt      loc_0210D2B0             @ 0210D2A0 020000ca
    beq      loc_0210DA38             @ 0210D2A4 e301000a
    add      sp, sp, #0x118           @ 0210D2A8 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D2AC f081bde8
loc_0210D2B0:
    add      r2, r2, #0x64            @ 0210D2B0 642082e2
    cmp      r1, r2                   @ 0210D2B4 020051e1
    beq      loc_0210DA7C             @ 0210D2B8 ef01000a
    add      sp, sp, #0x118           @ 0210D2BC 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D2C0 f081bde8
loc_0210D2C4:
    bl       sub_0210DAE0             @ 0210D2C4 050200eb
    mov      r0, r4                   @ 0210D2C8 0400a0e1
    bl       sub_0210DC60             @ 0210D2CC 630200eb
    mov      r0, r4                   @ 0210D2D0 0400a0e1
    bl       sub_0210DD90             @ 0210D2D4 ad0200eb
    mov      r0, #0x3e8               @ 0210D2D8 fa0fa0e3
    add      sp, sp, #0x118           @ 0210D2DC 46df8de2
    str      r0, [r4, #0x34]          @ 0210D2E0 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D2E4 f081bde8
loc_0210D2E8:
    mov      r0, #3                   @ 0210D2E8 0300a0e3
    bl       sub_02079920             @ 0210D2EC 8bb1fdeb
    cmp      r0, #0                   @ 0210D2F0 000050e3
    addeq    sp, sp, #0x118           @ 0210D2F4 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D2F8 f081bd08
    mov      r0, r8                   @ 0210D2FC 0800a0e1
    bl       sub_020E2DB4             @ 0210D300 ab56ffeb
    mov      r0, r7                   @ 0210D304 0700a0e1
    bl       sub_020E2DDC             @ 0210D308 b356ffeb
    ldr      r0, [r4, #0x50]          @ 0210D30C 500094e5
    mov      r1, r8                   @ 0210D310 0810a0e1
    mov      r2, r7                   @ 0210D314 0720a0e1
    bl       loc_020E01E0             @ 0210D318 b04bffeb
    ldr      r0, [pc, #0x794]         @ 0210D31C 94079fe5
    str      r0, [r4, #0x34]          @ 0210D320 340084e5
loc_0210D324:
    bl       thunk_020E2EF4           @ 0210D324 f256ffeb
    mov      r5, r0                   @ 0210D328 0050a0e1
    ldr      r0, [r4, #0x24]          @ 0210D32C 240094e5
    ldr      r1, [r4, #0x28]          @ 0210D330 281094e5
    bl       sub_0210DD40             @ 0210D334 810200eb
    bl       sub_020E3354             @ 0210D338 0558ffeb
    cmp      r0, #0                   @ 0210D33C 000050e3
    ldr      r0, [r4, #0x20]          @ 0210D340 200094e5
    beq      loc_0210D36C             @ 0210D344 0800000a
    tst      r0, #4                   @ 0210D348 040010e3
    bne      loc_0210D390             @ 0210D34C 0f00001a
    mov      r1, #0                   @ 0210D350 0010a0e3
    ldr      r0, [r4, #0x50]          @ 0210D354 500094e5
    mov      r2, r1                   @ 0210D358 0120a0e1
    bl       loc_020E01E0             @ 0210D35C 9f4bffeb
    ldr      r0, [r4, #0x20]          @ 0210D360 200094e5
    orr      r0, r0, #4               @ 0210D364 040080e3
    b        loc_0210D38C             @ 0210D368 070000ea
loc_0210D36C:
    tst      r0, #4                   @ 0210D36C 040010e3
    beq      loc_0210D390             @ 0210D370 0600000a
    ldr      r0, [r4, #0x50]          @ 0210D374 500094e5
    mov      r1, #0                   @ 0210D378 0010a0e3
    mov      r2, #1                   @ 0210D37C 0120a0e3
    bl       loc_020E01E0             @ 0210D380 964bffeb
    ldr      r0, [r4, #0x20]          @ 0210D384 200094e5
    bic      r0, r0, #4               @ 0210D388 0400c0e3
loc_0210D38C:
    str      r0, [r4, #0x20]          @ 0210D38C 200084e5
loc_0210D390:
    ldr      r0, [r4, #0x20]          @ 0210D390 200094e5
    tst      r0, #4                   @ 0210D394 040010e3
    bne      loc_0210D3E0             @ 0210D398 1000001a
    bl       thunk_0207B370           @ 0210D39C f3b7fdeb
    cmp      r0, #0                   @ 0210D3A0 000050e3
    beq      loc_0210D3E0             @ 0210D3A4 0d00000a
    bl       touch_get_x              @ 0210D3A8 00b8fdeb
    mov      r6, r0                   @ 0210D3AC 0060a0e1
    bl       touch_get_y              @ 0210D3B0 02b8fdeb
    mov      r3, r0                   @ 0210D3B4 0030a0e1
    mov      r2, r6                   @ 0210D3B8 0620a0e1
    ldr      r0, [r4, #0x50]          @ 0210D3BC 500094e5
    mov      r1, #0                   @ 0210D3C0 0010a0e3
    bl       sub_020E00F0             @ 0210D3C4 494bffeb
    mvn      r1, #0                   @ 0210D3C8 0010e0e3
    cmp      r0, r1                   @ 0210D3CC 010050e1
    beq      loc_0210D3E0             @ 0210D3D0 0200000a
    mov      r0, #2                   @ 0210D3D4 0200a0e3
    sub      r5, r1, #1               @ 0210D3D8 015041e2
    bl       sub_0208C1D4             @ 0210D3DC 7cfbfdeb
loc_0210D3E0:
    bl       thunk_0207A3B0           @ 0210D3E0 f2b3fdeb
    tst      r0, #0xf0                @ 0210D3E4 f00010e3
    bne      loc_0210D408             @ 0210D3E8 0600001a
    bl       sub_020936E4             @ 0210D3EC bc18feeb
    cmp      r0, #0                   @ 0210D3F0 000050e3
    bne      loc_0210D408             @ 0210D3F4 0300001a
    mov      r0, r4                   @ 0210D3F8 0400a0e1
    bl       sub_0210DE44             @ 0210D3FC 900200eb
    cmp      r0, #0                   @ 0210D400 000050e3
    bne      loc_0210D410             @ 0210D404 0100001a
loc_0210D408:
    str      r8, [r4, #0x5c]          @ 0210D408 5c8084e5
    b        loc_0210D420             @ 0210D40C 030000ea
loc_0210D410:
    ldr      r0, [r4, #0x5c]          @ 0210D410 5c0094e5
    cmp      r0, #0xf                 @ 0210D414 0f0050e3
    addlt    r0, r0, #1               @ 0210D418 010080b2
    strlt    r0, [r4, #0x5c]          @ 0210D41C 5c0084b5
    .thumb
loc_0210D420:
    movs     r3, r0                   @ 0210D420 0300
    b        loc_0210DB10             @ 0210D422 75e3
    .word    0x13A0000F          @ 0210D424
    .word    0x1584005C          @ 0210D428
    .word    0xE5940020          @ 0210D42C
    .word    0xE3100008          @ 0210D430
    .word    0x13A0000F          @ 0210D434
    .word    0x1584005C          @ 0210D438
    .word    0x15940020          @ 0210D43C
    .word    0x13C00008          @ 0210D440
    .word    0x15840020          @ 0210D444
    .word    0xE5940028          @ 0210D448
    .word    0xE3500000          @ 0210D44C
    .word    0xDA00000F          @ 0210D450
    .word    0xE594005C          @ 0210D454
    .word    0xE350000F          @ 0210D458
    .word    0x1A00000C          @ 0210D45C
    .word    0xE5941024          @ 0210D460
    .word    0xE5946044          @ 0210D464
    .word    0xE5942048          @ 0210D468
    .word    0xE8910003          @ 0210D46C
    .word    0xE1520001          @ 0210D470
    .word    0x01560000          @ 0210D474
    .word    0x0A000005          @ 0210D478
    .word    0xE5840044          @ 0210D47C
    .word    0xE5841048          @ 0210D480
    .word    0xEBFF83AC          @ 0210D484
    .word    0xE5940044          @ 0210D488
    .word    0xE5941048          @ 0210D48C
    .word    0xEBFF7F0B          @ 0210D490
    .word    0xE3750003          @ 0210D494
    .word    0x028DDF46          @ 0210D498
    .word    0x08BD81F0          @ 0210D49C
    .word    0xE1A00007          @ 0210D4A0
    .word    0xEBFF5642          @ 0210D4A4
    .word    0xE1A00008          @ 0210D4A8
    .word    0xEBFF564A          @ 0210D4AC
    .word    0xE5940050          @ 0210D4B0
    .word    0xE1A01008          @ 0210D4B4
    .word    0xE1A02008          @ 0210D4B8
    .word    0xEBFF4B47          @ 0210D4BC
    .word    0xE2480002          @ 0210D4C0
    .word    0xE1550000          @ 0210D4C4
    .word    0x059F05F0          @ 0210D4C8
    .word    0x0584703C          @ 0210D4CC
    .word    0x028DDF46          @ 0210D4D0
    .word    0x05840034          @ 0210D4D4
    .word    0x08BD81F0          @ 0210D4D8
    .word    0xE5941024          @ 0210D4DC
    .word    0xE594202C          @ 0210D4E0
    .word    0xE8910003          @ 0210D4E4
    .word    0xE5943030          @ 0210D4E8
    .word    0xEBFFFEB3          @ 0210D4EC
    .word    0xE5840058          @ 0210D4F0
    .word    0xE3500000          @ 0210D4F4
    .word    0x059F05C4          @ 0210D4F8
    .word    0xE28DDF46          @ 0210D4FC
    .word    0x05840034          @ 0210D500
    .word    0x13A00E7D          @ 0210D504
    .word    0x15840034          @ 0210D508
    .word    0xE8BD81F0          @ 0210D50C
    .arm
loc_0210D510:
    mov      r0, r8                   @ 0210D510 0800a0e1
    str      r0, [sp, #0x10]          @ 0210D514 10008de5
    ldr      r1, [r4, #0x58]          @ 0210D518 581094e5
    tst      r1, #2                   @ 0210D51C 020011e3
    beq      loc_0210D534             @ 0210D520 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D524 1c0094e5
    mov      r1, #0x43                @ 0210D528 4310a0e3
    bl       msg_get_string           @ 0210D52C ce60feeb
    str      r0, [sp, #0x10]          @ 0210D530 10008de5
loc_0210D534:
    ldr      r1, [r4, #0x58]          @ 0210D534 581094e5
    tst      r1, #4                   @ 0210D538 040011e3
    beq      loc_0210D550             @ 0210D53C 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D540 1c0094e5
    mov      r1, #0x44                @ 0210D544 4410a0e3
    bl       msg_get_string           @ 0210D548 c760feeb
    str      r0, [sp, #0x10]          @ 0210D54C 10008de5
loc_0210D550:
    ldr      r1, [r4, #0x58]          @ 0210D550 581094e5
    tst      r1, #8                   @ 0210D554 080011e3
    beq      loc_0210D56C             @ 0210D558 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D55C 1c0094e5
    mov      r1, #0x45                @ 0210D560 4510a0e3
    bl       msg_get_string           @ 0210D564 c060feeb
    str      r0, [sp, #0x10]          @ 0210D568 10008de5
loc_0210D56C:
    ldr      r1, [r4, #0x58]          @ 0210D56C 581094e5
    tst      r1, #0x10                @ 0210D570 100011e3
    beq      loc_0210D588             @ 0210D574 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D578 1c0094e5
    mov      r1, #0x46                @ 0210D57C 4610a0e3
    bl       msg_get_string           @ 0210D580 b960feeb
    str      r0, [sp, #0x10]          @ 0210D584 10008de5
loc_0210D588:
    ldr      r1, [r4, #0x58]          @ 0210D588 581094e5
    tst      r1, #0x20                @ 0210D58C 200011e3
    beq      loc_0210D5A4             @ 0210D590 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D594 1c0094e5
    mov      r1, #0x46                @ 0210D598 4610a0e3
    bl       msg_get_string           @ 0210D59C b260feeb
    str      r0, [sp, #0x10]          @ 0210D5A0 10008de5
loc_0210D5A4:
    ldr      r1, [r4, #0x58]          @ 0210D5A4 581094e5
    tst      r1, #0x40                @ 0210D5A8 400011e3
    beq      loc_0210D5C0             @ 0210D5AC 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D5B0 1c0094e5
    mov      r1, #0x47                @ 0210D5B4 4710a0e3
    bl       msg_get_string           @ 0210D5B8 ab60feeb
    str      r0, [sp, #0x10]          @ 0210D5BC 10008de5
loc_0210D5C0:
    ldr      r1, [r4, #0x58]          @ 0210D5C0 581094e5
    tst      r1, #1                   @ 0210D5C4 010011e3
    beq      loc_0210D5DC             @ 0210D5C8 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D5CC 1c0094e5
    mov      r1, #0x37                @ 0210D5D0 3710a0e3
    bl       msg_get_string           @ 0210D5D4 a460feeb
    str      r0, [sp, #0x10]          @ 0210D5D8 10008de5
loc_0210D5DC:
    ldr      r1, [r4, #0x58]          @ 0210D5DC 581094e5
    tst      r1, #0x200               @ 0210D5E0 020c11e3
    beq      loc_0210D5F8             @ 0210D5E4 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D5E8 1c0094e5
    mov      r1, #0x3b                @ 0210D5EC 3b10a0e3
    bl       msg_get_string           @ 0210D5F0 9d60feeb
    str      r0, [sp, #0x10]          @ 0210D5F4 10008de5
loc_0210D5F8:
    ldr      r1, [r4, #0x58]          @ 0210D5F8 581094e5
    tst      r1, #0x100               @ 0210D5FC 010c11e3
    beq      loc_0210D614             @ 0210D600 0300000a
    ldr      r0, [r4, #0x1c]          @ 0210D604 1c0094e5
    mov      r1, #0x3a                @ 0210D608 3a10a0e3
    bl       msg_get_string           @ 0210D60C 9660feeb
    str      r0, [sp, #0x10]          @ 0210D610 10008de5
loc_0210D614:
    cmp      r0, #0                   @ 0210D614 000050e3
    bne      loc_0210D628             @ 0210D618 0200001a
    mov      r0, #0                   @ 0210D61C 0000a0e3
    bl       sub_02106474             @ 0210D620 93e3ffeb
    str      r0, [sp, #0x10]          @ 0210D624 10008de5
loc_0210D628:
    mov      r0, #0x10                @ 0210D628 1000a0e3
    orr      r5, r0, #0x200000        @ 0210D62C 025680e3
    .thumb
loc_0210D630:
    b        loc_0210D636             @ 0210D630 01e0
    .hword   0xE248              @ 0210D632
    .hword   0xC00B              @ 0210D634
loc_0210D636:
    b        loc_0210DD7A             @ 0210D636 a0e3
    .word    0xE3A0700C          @ 0210D638
    .word    0xE3A0600D          @ 0210D63C
    .word    0xE3A0300E          @ 0210D640
    .word    0xE28D00CC          @ 0210D644
    .word    0xE28D2010          @ 0210D648
    .word    0xE1A01008          @ 0210D64C
    .word    0xE58D80CC          @ 0210D650
    .word    0xE58D80D0          @ 0210D654
    .word    0xE58DE0D4          @ 0210D658
    .word    0xE5CDC0D8          @ 0210D65C
    .word    0xE5CD70D9          @ 0210D660
    .word    0xE5CD60DA          @ 0210D664
    .word    0xE58D80DC          @ 0210D668
    .word    0xE58D80E0          @ 0210D66C
    .word    0xE58D80F0          @ 0210D670
    .word    0xE58D80F8          @ 0210D674
    .word    0xE58D50F4          @ 0210D678
    .word    0xE5CD3100          @ 0210D67C
    .word    0xEBFE2E0E          @ 0210D680
    .word    0xE3A00003          @ 0210D684
    .word    0xEBFDFAD1          @ 0210D688
    .word    0xE1A00008          @ 0210D68C
    .word    0xEBFF55D1          @ 0210D690
    .word    0xE5940050          @ 0210D694
    .word    0xE1A01008          @ 0210D698
    .word    0xE1A02008          @ 0210D69C
    .word    0xEBFF4ACE          @ 0210D6A0
    .word    0xE2670D21          @ 0210D6A4
    .word    0xE28DDF46          @ 0210D6A8
    .word    0xE5840034          @ 0210D6AC
    .word    0xE8BD81F0          @ 0210D6B0
    .arm
loc_0210D6B4:
    bl       sub_0209AB68             @ 0210D6B4 2b35feeb
    cmp      r0, #0                   @ 0210D6B8 000050e3
    movne    r0, #0x3e8               @ 0210D6BC fa0fa013
    add      sp, sp, #0x118           @ 0210D6C0 46df8de2
    strne    r0, [r4, #0x34]          @ 0210D6C4 34008415
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D6C8 f081bde8
loc_0210D6CC:
    mov      r0, r7                   @ 0210D6CC 0700a0e1
    mov      r1, r0                   @ 0210D6D0 0010a0e1
    mov      r2, r8                   @ 0210D6D4 0820a0e1
    mvn      r3, #0                   @ 0210D6D8 0030e0e3
    bl       sub_020797EC             @ 0210D6DC 42b0fdeb
    sub      r0, r6, #0xc8            @ 0210D6E0 c80046e2
    add      sp, sp, #0x118           @ 0210D6E4 46df8de2
    str      r0, [r4, #0x34]          @ 0210D6E8 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D6EC f081bde8
loc_0210D6F0:
    mov      r0, r7                   @ 0210D6F0 0700a0e1
    bl       sub_02079920             @ 0210D6F4 89b0fdeb
    cmp      r0, #0                   @ 0210D6F8 000050e3
    addeq    sp, sp, #0x118           @ 0210D6FC 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D700 f081bd08
    mov      r0, r4                   @ 0210D704 0400a0e1
    bl       sub_0210DE6C             @ 0210D708 d70100eb
    mov      r0, #0xc80               @ 0210D70C 320da0e3
    add      sp, sp, #0x118           @ 0210D710 46df8de2
    str      r0, [r4, #0x34]          @ 0210D714 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D718 f081bde8
loc_0210D71C:
    bl       sub_0210DE94             @ 0210D71C dc0100eb
    cmp      r0, #0                   @ 0210D720 000050e3
    addeq    sp, sp, #0x118           @ 0210D724 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D728 f081bd08
    mov      r1, #2                   @ 0210D72C 0210a0e3
    str      r1, [sp, #0x18]          @ 0210D730 18108de5
    add      r0, sp, #0x1c            @ 0210D734 1c008de2
    str      r7, [sp, #0x14]          @ 0210D738 14708de5
    add      r1, r4, #0x2c            @ 0210D73C 2c1084e2
    ldm      r1, {r2, r3}             @ 0210D740 0c0091e8
    stm      r0, {r2, r3}             @ 0210D744 0c0080e8
    ldr      r1, [r4, #0x24]          @ 0210D748 241094e5
    add      r0, sp, #0x24            @ 0210D74C 24008de2
    ldm      r1, {r2, r3}             @ 0210D750 0c0091e8
    stm      r0, {r2, r3}             @ 0210D754 0c0080e8
    mov      r2, #0xa                 @ 0210D758 0a20a0e3
    mov      r1, #0xb                 @ 0210D75C 0b10a0e3
    add      r0, sp, #0x14            @ 0210D760 14008de2
    strb     r2, [sp, #0x2c]          @ 0210D764 2c20cde5
    strb     r1, [sp, #0x2d]          @ 0210D768 2d10cde5
    strb     r8, [sp, #0x2e]          @ 0210D76C 2e80cde5
    strb     r8, [sp, #0x2f]          @ 0210D770 2f80cde5
    strb     r8, [sp, #0x30]          @ 0210D774 3080cde5
    strh     r7, [sp, #0x32]          @ 0210D778 b273cde1
    bl       sub_0210F2EC             @ 0210D77C da0600eb
    mov      r0, r7                   @ 0210D780 0700a0e1
    mov      r1, r8                   @ 0210D784 0810a0e1
    mov      r2, r8                   @ 0210D788 0820a0e1
    sub      r3, r8, #1               @ 0210D78C 013048e2
    bl       sub_020797EC             @ 0210D790 15b0fdeb
    add      sp, sp, #0x118           @ 0210D794 46df8de2
    str      r6, [r4, #0x34]          @ 0210D798 346084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D79C f081bde8
loc_0210D7A0:
    mov      r0, r7                   @ 0210D7A0 0700a0e1
    bl       sub_02079920             @ 0210D7A4 5db0fdeb
    cmp      r0, #0                   @ 0210D7A8 000050e3
    addeq    sp, sp, #0x118           @ 0210D7AC 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D7B0 f081bd08
    mov      r0, #0xfa0               @ 0210D7B4 fa0ea0e3
    str      r0, [r4, #0x34]          @ 0210D7B8 340084e5
loc_0210D7BC:
    ldr      r0, [r4, #0x2c]          @ 0210D7BC 2c0094e5
    ldr      r1, [r4, #0x30]          @ 0210D7C0 301094e5
    bl       digimon_find_by_uid      @ 0210D7C4 b881feeb
    mov      r1, r0                   @ 0210D7C8 0010a0e1
    mov      r0, r8                   @ 0210D7CC 0800a0e1
    add      r1, r1, #0xe             @ 0210D7D0 0e1081e2
    bl       sub_020A513C             @ 0210D7D4 585efeeb
    ldr      r1, [r4, #0x24]          @ 0210D7D8 241094e5
    ldm      r1, {r0, r1}             @ 0210D7DC 030091e8
    bl       digimon_find_by_uid      @ 0210D7E0 b181feeb
    mov      r1, r0                   @ 0210D7E4 0010a0e1
    mov      r0, r7                   @ 0210D7E8 0700a0e1
    add      r1, r1, #0xe             @ 0210D7EC 0e1081e2
    bl       sub_020A513C             @ 0210D7F0 515efeeb
    ldr      r0, [r4, #0x60]          @ 0210D7F4 600094e5
    mov      r1, r8                   @ 0210D7F8 0810a0e1
    mov      r2, #0x78                @ 0210D7FC 7820a0e3
    bl       mi_cpu_fill8             @ 0210D800 e0e9fbeb
    mov      r5, #0x3c                @ 0210D804 3c50a0e3
    ldr      r0, [r4, #0x1c]          @ 0210D808 1c0094e5
    mov      r1, r5                   @ 0210D80C 0510a0e1
    bl       msg_get_string           @ 0210D810 1560feeb
    ldr      r1, [r4, #0x60]          @ 0210D814 601094e5
    mov      r2, r5                   @ 0210D818 0520a0e1
    bl       msg_expand_escapes       @ 0210D81C 475cfeeb
    ldr      r6, [r4, #0x60]          @ 0210D820 606094e5
    ldr      r0, [r4, #0x1c]          @ 0210D824 1c0094e5
    mov      r1, #0x3d                @ 0210D828 3d10a0e3
    bl       msg_get_string           @ 0210D82C 0e60feeb
    str      r0, [sp, #8]             @ 0210D830 08008de5
    ldr      r0, [r4, #0x1c]          @ 0210D834 1c0094e5
    mov      r1, #0x3e                @ 0210D838 3e10a0e3
    bl       msg_get_string           @ 0210D83C 0a60feeb
    str      r0, [sp, #0xc]           @ 0210D840 0c008de5
    orr      r0, r7, #0x10000         @ 0210D844 010887e3
    str      r0, [sp, #0xa8]          @ 0210D848 a8008de5
    sub      r0, r5, #0x3d            @ 0210D84C 3d0045e2
    str      r0, [sp, #0x88]          @ 0210D850 88008de5
    mov      r0, #0xb                 @ 0210D854 0b00a0e3
    strb     r0, [sp, #0x8c]          @ 0210D858 8c00cde5
    mov      r0, #0xc                 @ 0210D85C 0c00a0e3
    strb     r0, [sp, #0x8d]          @ 0210D860 8d00cde5
    mov      r0, #0xd                 @ 0210D864 0d00a0e3
    strb     r0, [sp, #0x8e]          @ 0210D868 8e00cde5
    add      r0, r4, #0x54            @ 0210D86C 540084e2
    str      r0, [sp, #0xa4]          @ 0210D870 a4008de5
    mov      r1, r6                   @ 0210D874 0610a0e1
    add      r0, sp, #0x80            @ 0210D878 80008de2
    add      r2, sp, #8               @ 0210D87C 08208de2
    str      r8, [sp, #0x80]          @ 0210D880 80808de5
    str      r8, [sp, #0x84]          @ 0210D884 84808de5
    str      r8, [sp, #0x90]          @ 0210D888 90808de5
    str      r8, [sp, #0xac]          @ 0210D88C ac808de5
    str      r7, [sp, #0x94]          @ 0210D890 94708de5
    str      r7, [sp, #0x98]          @ 0210D894 98708de5
    bl       sub_02098EC0             @ 0210D898 882dfeeb
    rsb      r0, r5, #0x1040          @ 0210D89C 410d65e2
    add      sp, sp, #0x118           @ 0210D8A0 46df8de2
    str      r0, [r4, #0x34]          @ 0210D8A4 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D8A8 f081bde8
loc_0210D8AC:
    bl       sub_0209AB68             @ 0210D8AC ad34feeb
    cmp      r0, #0                   @ 0210D8B0 000050e3
    addeq    sp, sp, #0x118           @ 0210D8B4 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D8B8 f081bd08
    ldr      r0, [r4, #0x54]          @ 0210D8BC 540094e5
    add      sp, sp, #0x118           @ 0210D8C0 46df8de2
    cmp      r0, #0                   @ 0210D8C4 000050e3
    subeq    r0, r5, #0x3e8           @ 0210D8C8 fa0f4502
    streq    r0, [r4, #0x34]          @ 0210D8CC 34008405
    strne    r5, [r4, #0x34]          @ 0210D8D0 34508415
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D8D4 f081bde8
loc_0210D8D8:
    ldr      r0, [r4, #0x1c]          @ 0210D8D8 1c0094e5
    mov      r1, #0x3f                @ 0210D8DC 3f10a0e3
    bl       msg_get_string           @ 0210D8E0 e15ffeeb
    mov      r6, r0                   @ 0210D8E4 0060a0e1
    ldr      r0, [r4, #0x1c]          @ 0210D8E8 1c0094e5
    mov      r1, #0x40                @ 0210D8EC 4010a0e3
    bl       msg_get_string           @ 0210D8F0 dd5ffeeb
    str      r0, [sp]                 @ 0210D8F4 00008de5
    ldr      r0, [r4, #0x1c]          @ 0210D8F8 1c0094e5
    mov      r1, #0x41                @ 0210D8FC 4110a0e3
    bl       msg_get_string           @ 0210D900 d95ffeeb
    str      r0, [sp, #4]             @ 0210D904 04008de5
    sub      r0, r8, #1               @ 0210D908 010048e2
    str      r0, [sp, #0x3c]          @ 0210D90C 3c008de5
    add      r0, r4, #0x54            @ 0210D910 540084e2
    str      r0, [sp, #0x58]          @ 0210D914 58008de5
    orr      r0, r7, #0x10000         @ 0210D918 010887e3
    str      r0, [sp, #0x5c]          @ 0210D91C 5c008de5
    mov      r0, #0xb                 @ 0210D920 0b00a0e3
    strb     r0, [sp, #0x40]          @ 0210D924 4000cde5
    mov      r0, #0xc                 @ 0210D928 0c00a0e3
    strb     r0, [sp, #0x41]          @ 0210D92C 4100cde5
    mov      r0, #0xd                 @ 0210D930 0d00a0e3
    strb     r0, [sp, #0x42]          @ 0210D934 4200cde5
    mov      r1, r6                   @ 0210D938 0610a0e1
    add      r0, sp, #0x34            @ 0210D93C 34008de2
    add      r2, sp, #0               @ 0210D940 00208de2
    str      r8, [sp, #0x34]          @ 0210D944 34808de5
    str      r8, [sp, #0x38]          @ 0210D948 38808de5
    str      r8, [sp, #0x44]          @ 0210D94C 44808de5
    str      r7, [sp, #0x48]          @ 0210D950 48708de5
    str      r8, [sp, #0x60]          @ 0210D954 60808de5
    str      r7, [sp, #0x4c]          @ 0210D958 4c708de5
    bl       sub_02098EC0             @ 0210D95C 572dfeeb
    sub      r0, r5, #0x384           @ 0210D960 e10f45e2
    add      sp, sp, #0x118           @ 0210D964 46df8de2
    str      r0, [r4, #0x34]          @ 0210D968 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D96C f081bde8
loc_0210D970:
    bl       sub_0209AB68             @ 0210D970 7c34feeb
    cmp      r0, #0                   @ 0210D974 000050e3
    addeq    sp, sp, #0x118           @ 0210D978 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D97C f081bd08
    ldr      r0, [r4, #0x54]          @ 0210D980 540094e5
    add      sp, sp, #0x118           @ 0210D984 46df8de2
    cmp      r0, #0                   @ 0210D988 000050e3
    moveq    r1, #2                   @ 0210D98C 0210a003
    ldreq    r0, [pc, #0x128]         @ 0210D990 28019f05
    streq    r1, [r4, #0x3c]          @ 0210D994 3c108405
    streq    r0, [r4, #0x34]          @ 0210D998 34008405
    strne    r5, [r4, #0x34]          @ 0210D99C 34508415
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D9A0 f081bde8
loc_0210D9A4:
    mov      r0, r7                   @ 0210D9A4 0700a0e1
    mov      r1, r0                   @ 0210D9A8 0010a0e1
    mov      r2, r8                   @ 0210D9AC 0820a0e1
    mvn      r3, #0                   @ 0210D9B0 0030e0e3
    bl       sub_020797EC             @ 0210D9B4 8caffdeb
    add      r0, r5, #0x64            @ 0210D9B8 640085e2
    add      sp, sp, #0x118           @ 0210D9BC 46df8de2
    str      r0, [r4, #0x34]          @ 0210D9C0 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D9C4 f081bde8
loc_0210D9C8:
    mov      r0, r7                   @ 0210D9C8 0700a0e1
    bl       sub_02079920             @ 0210D9CC d3affdeb
    cmp      r0, #0                   @ 0210D9D0 000050e3
    addeq    sp, sp, #0x118           @ 0210D9D4 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D9D8 f081bd08
    bl       sub_0210F38C             @ 0210D9DC 6a0600eb
    add      r0, r5, #0xc8            @ 0210D9E0 c80085e2
    add      sp, sp, #0x118           @ 0210D9E4 46df8de2
    str      r0, [r4, #0x34]          @ 0210D9E8 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210D9EC f081bde8
loc_0210D9F0:
    bl       sub_0210F3B0             @ 0210D9F0 6e0600eb
    cmp      r0, #0                   @ 0210D9F4 000050e3
    addeq    sp, sp, #0x118           @ 0210D9F8 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210D9FC f081bd08
    mov      r0, r4                   @ 0210DA00 0400a0e1
    bl       sub_0210DD90             @ 0210DA04 e10000eb
    mov      r1, r8                   @ 0210DA08 0810a0e1
    mov      r2, r1                   @ 0210DA0C 0120a0e1
    mov      r0, r7                   @ 0210DA10 0700a0e1
    mvn      r3, #0                   @ 0210DA14 0030e0e3
    bl       sub_020797EC             @ 0210DA18 73affdeb
    ldr      r1, [r4, #0x20]          @ 0210DA1C 201094e5
    mov      r0, #0x3e8               @ 0210DA20 fa0fa0e3
    orr      r1, r1, #8               @ 0210DA24 081081e3
    str      r1, [r4, #0x20]          @ 0210DA28 201084e5
    add      sp, sp, #0x118           @ 0210DA2C 46df8de2
    str      r0, [r4, #0x34]          @ 0210DA30 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210DA34 f081bde8
loc_0210DA38:
    ldr      r1, [r4, #0x3c]          @ 0210DA38 3c1094e5
    str      r1, [r4, #0x38]          @ 0210DA3C 381084e5
    ldr      r1, [r4, #0x20]          @ 0210DA40 201094e5
    tst      r1, #1                   @ 0210DA44 010011e3
    addeq    sp, sp, #0x118           @ 0210DA48 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210DA4C f081bd08
    bl       thunk_0210DD34           @ 0210DA50 b70000eb
    mov      r0, r4                   @ 0210DA54 0400a0e1
    bl       sub_0210DE6C             @ 0210DA58 030100eb
    bl       sub_0210F374             @ 0210DA5C 440600eb
    cmp      r0, #0                   @ 0210DA60 000050e3
    beq      loc_0210DA6C             @ 0210DA64 0000000a
    bl       sub_0210F38C             @ 0210DA68 470600eb
loc_0210DA6C:
    ldr      r0, [pc, #0x54]          @ 0210DA6C 54009fe5
    add      sp, sp, #0x118           @ 0210DA70 46df8de2
    str      r0, [r4, #0x34]          @ 0210DA74 340084e5
    pop      {r4, r5, r6, r7, r8, pc} @ 0210DA78 f081bde8
loc_0210DA7C:
    bl       sub_0210DE94             @ 0210DA7C 040100eb
    cmp      r0, #0                   @ 0210DA80 000050e3
    addeq    sp, sp, #0x118           @ 0210DA84 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210DA88 f081bd08
    bl       sub_0210F3B0             @ 0210DA8C 470600eb
    cmp      r0, #0                   @ 0210DA90 000050e3
    addeq    sp, sp, #0x118           @ 0210DA94 46df8d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 0210DA98 f081bd08
    mov      r0, r4                   @ 0210DA9C 0400a0e1
    bl       sub_0210DBE8             @ 0210DAA0 500000eb
    mov      r0, r4                   @ 0210DAA4 0400a0e1
    bl       sub_02079118             @ 0210DAA8 9aadfdeb
    add      sp, sp, #0x118           @ 0210DAAC 46df8de2
    pop      {r4, r5, r6, r7, r8, pc} @ 0210DAB0 f081bde8
    .word    0x00000CE4          @ 0210DAB4
    .word    0x0000044C          @ 0210DAB8
    .word    0x00001770          @ 0210DABC
    .word    0x00002328          @ 0210DAC0
    .word    0x00000BB8          @ 0210DAC4
    .word    0x0000238C          @ 0210DAC8
    .word    0xE59F0008          @ 0210DACC
    .word    0xE3A01000          @ 0210DAD0
    .word    0xE5801000          @ 0210DAD4
    .word    0xE12FFF1E          @ 0210DAD8
    .word    0x0223BB78          @ 0210DADC

@ ======================================================================
@ sub_0210DAE0  [arm]  addr=0x0210DAE0 size=0x108  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DAE0:
    .arm
    push     {r4, r5, r6, lr}         @ 0210DAE0 70402de9
    sub      sp, sp, #0x30            @ 0210DAE4 30d04de2
    mov      r4, #0                   @ 0210DAE8 0040a0e3
    mov      r3, #0x61                @ 0210DAEC 6130a0e3
    mov      r2, #0x14                @ 0210DAF0 1420a0e3
    mov      r1, #3                   @ 0210DAF4 0310a0e3
    mov      r5, r0                   @ 0210DAF8 0050a0e1
    str      r3, [sp, #0xc]           @ 0210DAFC 0c308de5
    strb     r2, [sp, #0x24]          @ 0210DB00 2420cde5
    mov      r6, #1                   @ 0210DB04 0160a0e3
    strb     r1, [sp, #0x25]          @ 0210DB08 2510cde5
    add      r0, sp, #0xc             @ 0210DB0C 0c008de2
    .thumb
loc_0210DB10:
    ands     r0, r2                   @ 0210DB10 1040
    b        loc_0210D630             @ 0210DB12 8de5
    .word    0xE58D4014          @ 0210DB14
    .word    0xE58D0000          @ 0210DB18
    .word    0xE1A01006          @ 0210DB1C
    .word    0xE1A02004          @ 0210DB20
    .word    0xE1A03004          @ 0210DB24
    .word    0xE3A0001C          @ 0210DB28
    .word    0xEBFDDB9E          @ 0210DB2C
    .word    0xE5850040          @ 0210DB30
    .word    0xE5854044          @ 0210DB34
    .word    0xE5854048          @ 0210DB38
    .word    0xE2460002          @ 0210DB3C
    .word    0xE58D0000          @ 0210DB40
    .word    0xE3A00007          @ 0210DB44
    .word    0xE58D0004          @ 0210DB48
    .word    0xE1A00004          @ 0210DB4C
    .word    0xE1A01006          @ 0210DB50
    .word    0xE1A02006          @ 0210DB54
    .word    0xE1A03004          @ 0210DB58
    .word    0xE58D4008          @ 0210DB5C
    .word    0xEBFF7C37          @ 0210DB60
    .word    0xE585004C          @ 0210DB64
    .word    0xE1D021B2          @ 0210DB68
    .word    0xE3A01039          @ 0210DB6C
    .word    0xE3822003          @ 0210DB70
    .word    0xE1C021B2          @ 0210DB74
    .word    0xE595001C          @ 0210DB78
    .word    0xEBFE5F3A          @ 0210DB7C
    .word    0xE1A01000          @ 0210DB80
    .word    0xE595004C          @ 0210DB84
    .word    0xEBFF7CD4          @ 0210DB88
    .word    0xE59F104C          @ 0210DB8C
    .word    0xE1A02006          @ 0210DB90
    .word    0xE58D4000          @ 0210DB94
    .word    0xE1A00004          @ 0210DB98
    .word    0xE3A0300F          @ 0210DB9C
    .word    0xEBFF48C1          @ 0210DBA0
    .word    0xE5951020          @ 0210DBA4
    .word    0xE5850050          @ 0210DBA8
    .word    0xE3811008          @ 0210DBAC
    .word    0xE5851020          @ 0210DBB0
    .word    0xE59F0028          @ 0210DBB4
    .word    0xE3A01078          @ 0210DBB8
    .word    0xE5900000          @ 0210DBBC
    .word    0xE3A02004          @ 0210DBC0
    .word    0xEBFC6AC0          @ 0210DBC4
    .word    0xE1B04000          @ 0210DBC8
    .word    0x0A000000          @ 0210DBCC
    .word    0xEBFDB150          @ 0210DBD0
    .word    0xE5854060          @ 0210DBD4
    .word    0xE28DD030          @ 0210DBD8
    .word    0xE8BD8070          @ 0210DBDC
    .word    0x02145824          @ 0210DBE0
    .word    0x02173614          @ 0210DBE4

@ ======================================================================
@ sub_0210DBE8  [arm]  addr=0x0210DBE8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020ECE34, sub_0210DC38, sub_020DFFD8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DBE8:
    .arm
    push     {r3, r4, r5, lr}         @ 0210DBE8 38402de9
    mov      r5, r0                   @ 0210DBEC 0050a0e1
    ldr      r0, [r5, #0x40]          @ 0210DBF0 400095e5
    mvn      r4, #0                   @ 0210DBF4 0040e0e3
    cmp      r0, r4                   @ 0210DBF8 040050e1
    beq      loc_0210DC08             @ 0210DBFC 0100000a
    bl       obj_destroy              @ 0210DC00 67dcfdeb
    str      r4, [r5, #0x40]          @ 0210DC04 404085e5
loc_0210DC08:
    ldr      r0, [r5, #0x4c]          @ 0210DC08 4c0095e5
    cmp      r0, #0                   @ 0210DC0C 000050e3
    beq      loc_0210DC20             @ 0210DC10 0200000a
    bl       sub_020ECE34             @ 0210DC14 867cffeb
    mov      r0, #0                   @ 0210DC18 0000a0e3
    str      r0, [r5, #0x4c]          @ 0210DC1C 4c0085e5
loc_0210DC20:
    ldr      r0, [r5, #0x50]          @ 0210DC20 500095e5
    cmp      r0, #0                   @ 0210DC24 000050e3
    blt      sub_0210DC38             @ 0210DC28 020000ba
    bl       sub_020DFFD8             @ 0210DC2C e948ffeb
    mvn      r0, #0                   @ 0210DC30 0000e0e3
    str      r0, [r5, #0x50]          @ 0210DC34 500085e5

@ ======================================================================
@ sub_0210DC38  [arm]  addr=0x0210DC38 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DC38:
    .arm
    ldr      r4, [r5, #0x60]          @ 0210DC38 604095e5
    cmp      r4, #0                   @ 0210DC3C 000054e3
    beq      loc_0210DC48             @ 0210DC40 0000000a
    bl       alloc_count_dec          @ 0210DC44 39b1fdeb
loc_0210DC48:
    ldr      r0, [pc, #0xc]           @ 0210DC48 0c009fe5
    mov      r1, r4                   @ 0210DC4C 0410a0e1
    ldr      r0, [r0]                 @ 0210DC50 000090e5
    bl       heap_free                @ 0210DC54 a86afceb
    pop      {r3, r4, r5, pc}         @ 0210DC58 3880bde8
    .word    0x02173614          @ 0210DC5C

@ ======================================================================
@ sub_0210DC60  [arm]  addr=0x0210DC60 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2CCC, sub_020E2DB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DC60:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 0210DC60 f8412de9
    sub      sp, sp, #0x24            @ 0210DC64 24d04de2
    mov      r4, #0                   @ 0210DC68 0040a0e3
    mov      r1, #2                   @ 0210DC6C 0210a0e3
    mov      r5, r0                   @ 0210DC70 0050a0e1
    str      r1, [sp, #4]             @ 0210DC74 04108de5
    str      r4, [sp]                 @ 0210DC78 00408de5
    str      r4, [sp, #8]             @ 0210DC7C 08408de5
    strh     r4, [sp, #0xc]           @ 0210DC80 bc40cde1
    strh     r4, [sp, #0xe]           @ 0210DC84 be40cde1
    strh     r4, [sp, #0x10]          @ 0210DC88 b041cde1
    ldr      r7, [r5, #0x24]          @ 0210DC8C 247095e5
    mov      r0, #0xff                @ 0210DC90 ff00a0e3
    ldrsh    r3, [r7, #0xc]           @ 0210DC94 fc30d7e1
    orr      r2, r0, #0xe000          @ 0210DC98 0e2a80e3
    add      r1, sp, #0               @ 0210DC9C 00108de2
    strh     r3, [sp, #0x12]          @ 0210DCA0 b231cde1
    ldrsh    r6, [r7, #0xa]           @ 0210DCA4 fa60d7e1
    mov      r3, #5                   @ 0210DCA8 0530a0e3
    mov      r0, #0x200               @ 0210DCAC 020ca0e3
    strh     r6, [sp, #0x14]          @ 0210DCB0 b461cde1
    ldrsh    r6, [r7, #8]             @ 0210DCB4 f860d7e1
    strh     r6, [sp, #0x16]          @ 0210DCB8 b661cde1
    strb     r3, [sp, #0x20]          @ 0210DCBC 2030cde5
    str      r2, [sp, #0x1c]          @ 0210DCC0 1c208de5
    bl       sub_020E2CCC             @ 0210DCC4 0054ffeb
    mov      r0, #1                   @ 0210DCC8 0100a0e3
    bl       sub_020E2DB4             @ 0210DCCC 3854ffeb
    mov      r6, r4                   @ 0210DCD0 0460a0e1
    mov      r7, #1                   @ 0210DCD4 0170a0e3

@ ======================================================================
@ sub_0210DCD8  [arm]  addr=0x0210DCD8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, digimon_uid_valid, sub_020E3120, sub_0210DCD8, sub_020AE148
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DCD8:
    .arm
    mov      r0, r4                   @ 0210DCD8 0400a0e1
    bl       save_digimon_get         @ 0210DCDC 6080feeb
    mov      r8, r0                   @ 0210DCE0 0080a0e1
    bl       digimon_uid_valid        @ 0210DCE4 6780feeb
    cmp      r0, #0                   @ 0210DCE8 000050e3
    beq      loc_0210DD18             @ 0210DCEC 0900000a
    ldr      r2, [r5, #0x30]          @ 0210DCF0 302095e5
    ldr      ip, [r5, #0x2c]          @ 0210DCF4 2cc095e5
    ldm      r8, {r0, r1}             @ 0210DCF8 030098e8
    cmp      r1, r2                   @ 0210DCFC 020051e1
    cmpeq    r0, ip                   @ 0210DD00 0c005001
    moveq    r2, r7                   @ 0210DD04 0720a001
    movne    r2, r6                   @ 0210DD08 0620a011
    lsl      r2, r2, #0x10            @ 0210DD0C 0228a0e1
    asr      r2, r2, #0x10            @ 0210DD10 4228a0e1
    bl       sub_020E3120             @ 0210DD14 0155ffeb
loc_0210DD18:
    add      r4, r4, #1               @ 0210DD18 014084e2
    cmp      r4, #0x28                @ 0210DD1C 280054e3
    blt      sub_0210DCD8             @ 0210DD20 ecffffba
    bl       sub_020AE148             @ 0210DD24 0781feeb
    str      r0, [r5, #0x28]          @ 0210DD28 280085e5
    add      sp, sp, #0x24            @ 0210DD2C 24d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0210DD30 f881bde8

@ ======================================================================
@ thunk_0210DD34  [arm]  addr=0x0210DD34 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0210DD34:
    .arm
    ldr      ip, [pc]                 @ 0210DD34 00c09fe5 | func pointer
    bx       ip                       @ 0210DD38 1cff2fe1
    .word    0x020E2D64          @ 0210DD3C | func pointer -> sub_020E2D64

@ ======================================================================
@ sub_0210DD40  [arm]  addr=0x0210DD40 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2E8C, sub_020E2F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DD40:
    .arm
    push     {r4, lr}                 @ 0210DD40 10402de9
    mov      r4, r0                   @ 0210DD44 0040a0e1
    cmp      r1, #0                   @ 0210DD48 000051e3
    bne      loc_0210DD70             @ 0210DD4C 0700001a
    mov      r0, #0                   @ 0210DD50 0000a0e3
    str      r0, [r4]                 @ 0210DD54 000084e5
    str      r0, [r4, #4]             @ 0210DD58 040084e5
    strh     r0, [r4, #0xc]           @ 0210DD5C bc00c4e1
    strh     r0, [r4, #8]             @ 0210DD60 b800c4e1
    strh     r0, [r4, #0xa]           @ 0210DD64 ba00c4e1
    strh     r0, [r4, #0xe]           @ 0210DD68 be00c4e1
    pop      {r4, pc}                 @ 0210DD6C 1080bde8
loc_0210DD70:
    bl       sub_020E2E8C             @ 0210DD70 4554ffeb
    stm      r4, {r0, r1}             @ 0210DD74 030084e8
    add      r0, r4, #0xe             @ 0210DD78 0e0084e2
    add      r1, r4, #0xc             @ 0210DD7C 0c1084e2
    add      r2, r4, #0xa             @ 0210DD80 0a2084e2
    add      r3, r4, #8               @ 0210DD84 083084e2
    bl       sub_020E2F1C             @ 0210DD88 6354ffeb
    pop      {r4, pc}                 @ 0210DD8C 1080bde8

@ ======================================================================
@ sub_0210DD90  [arm]  addr=0x0210DD90 size=0xB4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DD90:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210DD90 f8432de9
    sub      sp, sp, #0x30            @ 0210DD94 30d04de2
    mov      r8, #1                   @ 0210DD98 0180a0e3
    mov      r7, #2                   @ 0210DD9C 0270a0e3
    mov      r3, #6                   @ 0210DDA0 0630a0e3
    .thumb
loc_0210DDA4:
    str      r0, [sp]                 @ 0210DDA4 0090
    b        loc_0210E0EA             @ 0210DDA6 a0e1
    .word    0xE3A0600A          @ 0210DDA8
    .word    0xE3A0200B          @ 0210DDAC
    .word    0xE3A05000          @ 0210DDB0
    .word    0xE3A04003          @ 0210DDB4
    .word    0xE3A01004          @ 0210DDB8
    .word    0xE28D0018          @ 0210DDBC
    .word    0xE58D8018          @ 0210DDC0
    .word    0xE58D701C          @ 0210DDC4
    .word    0xE1CD82B0          @ 0210DDC8
    .word    0xE1CD32B2          @ 0210DDCC
    .word    0xE5CD6024          @ 0210DDD0
    .word    0xE5CD2025          @ 0210DDD4
    .word    0xE5CD7026          @ 0210DDD8
    .word    0xE5CD5027          @ 0210DDDC
    .word    0xE1CD82B8          @ 0210DDE0
    .word    0xE5CD802A          @ 0210DDE4
    .word    0xE5CD702B          @ 0210DDE8
    .word    0xE5CD402C          @ 0210DDEC
    .word    0xE5CD102D          @ 0210DDF0
    .word    0xE5CD302E          @ 0210DDF4
    .word    0xEBFF80F4          @ 0210DDF8
    .word    0xE3A020C8          @ 0210DDFC
    .word    0xE3A01098          @ 0210DE00
    .word    0xE28D0000          @ 0210DE04
    .word    0xE58D8000          @ 0210DE08
    .word    0xE58D7004          @ 0210DE0C
    .word    0xE58D2008          @ 0210DE10
    .word    0xE58D100C          @ 0210DE14
    .word    0xE5CD6010          @ 0210DE18
    .word    0xE5CD5011          @ 0210DE1C
    .word    0xE5CD4012          @ 0210DE20
    .word    0xE5CD5014          @ 0210DE24
    .word    0xE5CD4013          @ 0210DE28
    .word    0xE5CD6015          @ 0210DE2C
    .word    0xEBFF7C5D          @ 0210DE30
    .word    0xE5895044          @ 0210DE34
    .word    0xE5895048          @ 0210DE38
    .word    0xE28DD030          @ 0210DE3C
    .word    0xE8BD83F8          @ 0210DE40

@ ======================================================================
@ sub_0210DE44  [arm]  addr=0x0210DE44 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE21C, sub_020ECFF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DE44:
    .arm
    push     {r3, lr}                 @ 0210DE44 08402de9
    bl       sub_020EE21C             @ 0210DE48 f380ffeb
    cmp      r0, #0                   @ 0210DE4C 000050e3
    moveq    r0, #0                   @ 0210DE50 0000a003
    popeq    {r3, pc}                 @ 0210DE54 0880bd08
    bl       sub_020ECFF8             @ 0210DE58 667cffeb
    cmp      r0, #0                   @ 0210DE5C 000050e3
    movne    r0, #1                   @ 0210DE60 0100a013
    moveq    r0, #0                   @ 0210DE64 0000a003
    pop      {r3, pc}                 @ 0210DE68 0880bde8

@ ======================================================================
@ sub_0210DE6C  [arm]  addr=0x0210DE6C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE21C, sub_020EE234, sub_020ECFF8, sub_020ED010
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DE6C:
    .arm
    push     {r3, lr}                 @ 0210DE6C 08402de9
    bl       sub_020EE21C             @ 0210DE70 e980ffeb
    cmp      r0, #0                   @ 0210DE74 000050e3
    beq      loc_0210DE80             @ 0210DE78 0000000a
    bl       sub_020EE234             @ 0210DE7C ec80ffeb
loc_0210DE80:
    bl       sub_020ECFF8             @ 0210DE80 5c7cffeb
    cmp      r0, #0                   @ 0210DE84 000050e3
    popeq    {r3, pc}                 @ 0210DE88 0880bd08
    bl       sub_020ED010             @ 0210DE8C 5f7cffeb
    pop      {r3, pc}                 @ 0210DE90 0880bde8

@ ======================================================================
@ sub_0210DE94  [arm]  addr=0x0210DE94 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE258, sub_020ED034
@   - Called from 1 known site(s)
@ ======================================================================
sub_0210DE94:
    .arm
    push     {r3, lr}                 @ 0210DE94 08402de9
    bl       sub_020EE258             @ 0210DE98 ee80ffeb
    cmp      r0, #0                   @ 0210DE9C 000050e3
    moveq    r0, #0                   @ 0210DEA0 0000a003
    popeq    {r3, pc}                 @ 0210DEA4 0880bd08
    bl       sub_020ED034             @ 0210DEA8 617cffeb
    cmp      r0, #0                   @ 0210DEAC 000050e3
    movne    r0, #1                   @ 0210DEB0 0100a013
    moveq    r0, #0                   @ 0210DEB4 0000a003
    pop      {r3, pc}                 @ 0210DEB8 0880bde8

@ ======================================================================
@ sub_0210DEBC  [arm]  addr=0x0210DEBC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_0210DEBC:
    .arm
    push     {r3, lr}                 @ 0210DEBC 08402de9
    ldr      r0, [pc, #0x14]          @ 0210DEC0 14009fe5
    ldr      r0, [r0]                 @ 0210DEC4 000090e5
    cmp      r0, #0                   @ 0210DEC8 000050e3
    moveq    r0, #0                   @ 0210DECC 0000a003
    popeq    {r3, pc}                 @ 0210DED0 0880bd08
    bl       task_find_by_id          @ 0210DED4 a0acfdeb
    pop      {r3, pc}                 @ 0210DED8 0880bde8
    .word    0x0223BB7C          @ 0210DEDC

@ ======================================================================
@ display_0210DEE0  [arm]  addr=0x0210DEE0 size=0x7C  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, display_0210E544
@   - Called from 0 known site(s)
@ ======================================================================
display_0210DEE0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 0210DEE0 f8432de9
    ldr      sb, [pc, #0x64]          @ 0210DEE4 64909fe5
    mov      r8, r0                   @ 0210DEE8 0080a0e1
    ldr      r0, [sb]                 @ 0210DEEC 000099e5
    ldr      r4, [sp, #0x20]          @ 0210DEF0 20409de5
    cmp      r0, #0                   @ 0210DEF4 000050e3
    mov      r7, r1                   @ 0210DEF8 0170a0e1
    mov      r6, r2                   @ 0210DEFC 0260a0e1
    mov      r5, r3                   @ 0210DF00 0350a0e1
    movne    r0, #0                   @ 0210DF04 0000a013
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210DF08 f883bd18
    ldr      r0, [pc, #0x40]          @ 0210DF0C 40009fe5 | func pointer
    ldr      r1, [pc, #0x40]          @ 0210DF10 40109fe5 | ptr 0x0210E530
    mov      r2, #0x200               @ 0210DF14 022ca0e3
    bl       cache_mpu_02079040       @ 0210DF18 48acfdeb
    ldr      r2, [r0, #0x14]          @ 0210DF1C 142090e5
    mov      r1, #0                   @ 0210DF20 0010a0e3
    str      r2, [sb]                 @ 0210DF24 002089e5
    str      r8, [r0, #0x20]          @ 0210DF28 208080e5
    str      r1, [r0, #0x24]          @ 0210DF2C 241080e5
    str      r1, [r0, #0x1c]          @ 0210DF30 1c1080e5
    mov      r3, r5                   @ 0210DF34 0530a0e1
    mov      r1, r7                   @ 0210DF38 0710a0e1
    mov      r2, r6                   @ 0210DF3C 0620a0e1
    str      r4, [sp]                 @ 0210DF40 00408de5
    bl       display_0210E544         @ 0210DF44 7e0100eb
    mov      r0, #1                   @ 0210DF48 0100a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 0210DF4C f883bde8
    .word    0x0223BB7C          @ 0210DF50
    .word    0x0210DFB4          @ 0210DF54 | func pointer -> display_0210DFB4
    .word    0x0210E530          @ 0210DF58

@ ======================================================================
@ sub_0210DF5C  [arm]  addr=0x0210DF5C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210DEBC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210DF5C:
    .arm
    push     {r3, lr}                 @ 0210DF5C 08402de9
    bl       sub_0210DEBC             @ 0210DF60 d5ffffeb
    cmp      r0, #0                   @ 0210DF64 000050e3
    ldrne    r0, [r0, #0x24]          @ 0210DF68 24009015
    mvneq    r0, #0                   @ 0210DF6C 0000e003
    pop      {r3, pc}                 @ 0210DF70 0880bde8

@ ======================================================================
@ sub_0210DF74  [arm]  addr=0x0210DF74 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210DEBC
@   - Called from 0 known site(s)
@ ======================================================================
sub_0210DF74:
    .arm
    push     {r3, lr}                 @ 0210DF74 08402de9
    bl       sub_0210DEBC             @ 0210DF78 cfffffeb
    cmp      r0, #0                   @ 0210DF7C 000050e3
    moveq    r0, #0                   @ 0210DF80 0000a003
    ldrne    r1, [r0, #0x1c]          @ 0210DF84 1c109015
    orrne    r1, r1, #1               @ 0210DF88 01108113
    strne    r1, [r0, #0x1c]          @ 0210DF8C 1c108015
    movne    r0, #1                   @ 0210DF90 0100a013
    pop      {r3, pc}                 @ 0210DF94 0880bde8
    .word    0xE59F0010          @ 0210DF98
    .word    0xE5900000          @ 0210DF9C
    .word    0xE3500000          @ 0210DFA0
    .word    0x03A00001          @ 0210DFA4
    .word    0x13A00000          @ 0210DFA8
    .word    0xE12FFF1E          @ 0210DFAC
    .word    0x0223BB7C          @ 0210DFB0

