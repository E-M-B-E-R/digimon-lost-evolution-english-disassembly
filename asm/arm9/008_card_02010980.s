@ FILE 008_card_02010980.s  addr=0x02010980-0x02011824  category=card
@ Mostly: Game card bus access. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ card_02010980  [arm]  addr=0x02010980 size=0x80  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 4 known site(s)
@ ======================================================================
card_02010980:
    .arm
    push     {r3, r4, r5, lr}         @ 02010980 38402de9
    lsl      r0, r0, #0x18            @ 02010984 000ca0e1
    orr      r2, r0, r1, lsr #8       @ 02010988 212480e1
    lsl      r3, r1, #0x18            @ 0201098C 013ca0e1
    ldr      r1, [pc, #0x60]          @ 02010990 60109fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
loc_02010994:
    ldr      r0, [r1]                 @ 02010994 000091e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r0, #0x80000000          @ 02010998 020110e3
    bne      loc_02010994             @ 0201099C fcffff1a
    ldr      r0, [pc, #0x54]          @ 020109A0 54009fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    and      r1, r2, #0xff0000        @ 020109A4 ff1802e2
    ldrh     r5, [r0]                 @ 020109A8 b050d0e1 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    and      ip, r3, #0xff0000        @ 020109AC ffc803e2
    and      lr, r2, #0xff000000      @ 020109B0 ffe402e2
    lsr      r4, r1, #8               @ 020109B4 2144a0e1
    bic      r1, r5, #0x2000          @ 020109B8 021ac5e3
    orr      r1, r1, #0xc000          @ 020109BC 031981e3
    and      r5, r2, #0xff00          @ 020109C0 ff5c02e2
    orr      r4, r4, lr, lsr #24      @ 020109C4 2e4c84e1
    orr      r5, r4, r5, lsl #8       @ 020109C8 055484e1
    and      lr, r3, #0xff000000      @ 020109CC ffe403e2
    lsr      ip, ip, #8               @ 020109D0 2cc4a0e1
    and      r4, r3, #0xff00          @ 020109D4 ff4c03e2
    orr      ip, ip, lr, lsr #24      @ 020109D8 2ecc8ce1
    orr      r4, ip, r4, lsl #8       @ 020109DC 04448ce1
    strh     r1, [r0]                 @ 020109E0 b010c0e1 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    orr      r1, r5, r2, lsl #24      @ 020109E4 021c85e1
    str      r1, [r0, #8]             @ 020109E8 081080e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    orr      r1, r4, r3, lsl #24      @ 020109EC 031c84e1
    str      r1, [r0, #0xc]           @ 020109F0 0c1080e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    pop      {r3, r4, r5, pc}         @ 020109F4 3880bde8
    .word    0x040001A4          @ 020109F8 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x040001A0          @ 020109FC | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)

@ ======================================================================
@ card_02010A00  [arm]  addr=0x02010A00 size=0x34  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
@   - Calls: card_02010980
@   - Called from 3 known site(s)
@ ======================================================================
card_02010A00:
    .arm
    push     {r3, lr}                 @ 02010A00 08402de9
    mov      r1, r0                   @ 02010A04 0010a0e1
    mov      r0, #0xb7                @ 02010A08 b700a0e3
    bl       card_02010980            @ 02010A0C dbffffeb
    ldr      r1, [pc, #0x14]          @ 02010A10 14109fe5
    ldr      r0, [pc, #0x14]          @ 02010A14 14009fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    ldr      r1, [r1]                 @ 02010A18 001091e5
    bic      r1, r1, #0x7000000       @ 02010A1C 0714c1e3
    orr      r1, r1, #0xa1000000      @ 02010A20 a11481e3
    str      r1, [r0]                 @ 02010A24 001080e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    pop      {r3, pc}                 @ 02010A28 0880bde8
    .word    0x02FFFAE0          @ 02010A2C
    .word    0x040001A4          @ 02010A30 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)

@ ======================================================================
@ card_02010A34  [arm]  addr=0x02010A34 size=0x58  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
@   - Contains a loop
@   - Calls: card_02010980
@   - Called from 4 known site(s)
@ ======================================================================
card_02010A34:
    .arm
    push     {r4, lr}                 @ 02010A34 10402de9
    mov      r4, #0                   @ 02010A38 0040a0e3
    mov      r1, r4                   @ 02010A3C 0410a0e1
    mov      r0, #0xb8                @ 02010A40 b800a0e3
    bl       card_02010980            @ 02010A44 cdffffeb
    ldr      r1, [pc, #0x30]          @ 02010A48 30109fe5
    sub      r0, r4, #0x2000          @ 02010A4C 020a44e2
    ldr      r2, [r1]                 @ 02010A50 002091e5
    ldr      r1, [pc, #0x28]          @ 02010A54 28109fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    bic      r2, r2, #0x7000000       @ 02010A58 0724c2e3
    orr      r2, r2, #0xa7000000      @ 02010A5C a72482e3
    and      r0, r2, r0               @ 02010A60 000002e0
    str      r0, [r1]                 @ 02010A64 000081e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
loc_02010A68:
    ldr      r0, [r1]                 @ 02010A68 000091e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r0, #0x800000            @ 02010A6C 020510e3
    beq      loc_02010A68             @ 02010A70 fcffff0a
    ldr      r0, [pc, #0xc]           @ 02010A74 0c009fe5 | HW: Game card data
    ldr      r0, [r0]                 @ 02010A78 000090e5
    pop      {r4, pc}                 @ 02010A7C 1080bde8
    .word    0x02FFFAE0          @ 02010A80
    .word    0x040001A4          @ 02010A84 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x04100010          @ 02010A88 | HW: Game card data

@ ======================================================================
@ card_02010A8C  [arm]  addr=0x02010A8C size=0x68  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
@   - Contains a loop
@   - Calls: card_02010980
@   - Called from 1 known site(s)
@ ======================================================================
card_02010A8C:
    .arm
    push     {r3, r4, r5, lr}         @ 02010A8C 38402de9
    ldr      r5, [pc, #0x50]          @ 02010A90 50509fe5
    ldr      r0, [r5]                 @ 02010A94 000095e5
    tst      r0, #0x20000000          @ 02010A98 020210e3
    moveq    r0, #0x20                @ 02010A9C 2000a003
    popeq    {r3, r4, r5, pc}         @ 02010AA0 3880bd08
    mov      r4, #0                   @ 02010AA4 0040a0e3
    mov      r1, r4                   @ 02010AA8 0410a0e1
    mov      r0, #0xd6                @ 02010AAC d600a0e3
    bl       card_02010980            @ 02010AB0 b2ffffeb
    ldr      r1, [r5, #-0x120]        @ 02010AB4 201115e5
    sub      r0, r4, #0x2000          @ 02010AB8 020a44e2
    bic      r1, r1, #0x7000000       @ 02010ABC 0714c1e3
    orr      r2, r1, #0xa7000000      @ 02010AC0 a72481e3
    ldr      r1, [pc, #0x20]          @ 02010AC4 20109fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    and      r0, r2, r0               @ 02010AC8 000002e0
    str      r0, [r1]                 @ 02010ACC 000081e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
loc_02010AD0:
    ldr      r0, [r1]                 @ 02010AD0 000091e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r0, #0x800000            @ 02010AD4 020510e3
    beq      loc_02010AD0             @ 02010AD8 fcffff0a
    ldr      r0, [pc, #0xc]           @ 02010ADC 0c009fe5 | HW: Game card data
    ldr      r0, [r0]                 @ 02010AE0 000090e5
    pop      {r3, r4, r5, pc}         @ 02010AE4 3880bde8
    .word    0x02FFFC00          @ 02010AE8
    .word    0x040001A4          @ 02010AEC | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x04100010          @ 02010AF0 | HW: Game card data

@ ======================================================================
@ card_02010AF4  [arm]  addr=0x02010AF4 size=0x60  category=card (inferred)
@   - Contains a loop
@   - Calls: card_02010A8C, card_02010B54, thunk_02006BB0, sub_02005934
@   - Called from 2 known site(s)
@ ======================================================================
card_02010AF4:
    .arm
    push     {r3, r4, r5, lr}         @ 02010AF4 38402de9
    mov      r4, r0                   @ 02010AF8 0040a0e1
    bl       card_02010A8C            @ 02010AFC e2ffffeb
    tst      r4, r0                   @ 02010B00 000014e1
    popeq    {r3, r4, r5, pc}         @ 02010B04 3880bd08
    bl       card_02010B54            @ 02010B08 110000eb
    bl       card_02010A8C            @ 02010B0C deffffeb
    tst      r0, #0x20                @ 02010B10 200010e3
    popne    {r3, r4, r5, pc}         @ 02010B14 3880bd18
    ldr      r4, [pc, #0x30]          @ 02010B18 30409fe5 | ptr 0x0215C1D0
    mov      r5, #1                   @ 02010B1C 0150a0e3
loc_02010B20:
    ldr      r0, [r4]                 @ 02010B20 000094e5
    cmp      r0, #0                   @ 02010B24 000050e3
    beq      loc_02010B40             @ 02010B28 0400000a
    bl       thunk_02006BB0           @ 02010B2C 1fd8ffeb
    cmp      r0, #0                   @ 02010B30 000050e3
    beq      loc_02010B40             @ 02010B34 0100000a
    mov      r0, r5                   @ 02010B38 0500a0e1
    bl       sub_02005934             @ 02010B3C 7cd3ffeb
loc_02010B40:
    bl       card_02010A8C            @ 02010B40 d1ffffeb
    tst      r0, #0x20                @ 02010B44 200010e3
    beq      loc_02010B20             @ 02010B48 f4ffff0a
    pop      {r3, r4, r5, pc}         @ 02010B4C 3880bde8
    .word    0x0215C1D0          @ 02010B50

@ ======================================================================
@ card_02010B54  [arm]  addr=0x02010B54 size=0x4C  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
@   - Contains a loop
@   - Calls: card_02010980
@   - Called from 1 known site(s)
@ ======================================================================
card_02010B54:
    .arm
    push     {r4, lr}                 @ 02010B54 10402de9
    mov      r4, #0                   @ 02010B58 0040a0e3
    mov      r1, r4                   @ 02010B5C 0410a0e1
    mov      r0, #0xb5                @ 02010B60 b500a0e3
    bl       card_02010980            @ 02010B64 85ffffeb
    ldr      r1, [pc, #0x28]          @ 02010B68 28109fe5
    sub      r0, r4, #0x2000          @ 02010B6C 020a44e2
    ldr      r2, [r1]                 @ 02010B70 002091e5
    ldr      r1, [pc, #0x20]          @ 02010B74 20109fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    bic      r2, r2, #0x7000000       @ 02010B78 0724c2e3
    orr      r2, r2, #0xa0000000      @ 02010B7C 0a2282e3
    and      r0, r2, r0               @ 02010B80 000002e0
    str      r0, [r1]                 @ 02010B84 000081e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
loc_02010B88:
    ldr      r0, [r1]                 @ 02010B88 000091e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r0, #0x80000000          @ 02010B8C 020110e3
    bne      loc_02010B88             @ 02010B90 fcffff1a
    pop      {r4, pc}                 @ 02010B94 1080bde8
    .word    0x02FFFAE0          @ 02010B98
    .word    0x040001A4          @ 02010B9C | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)

@ ======================================================================
@ card_02010BA0  [arm]  addr=0x02010BA0 size=0x11C  category=card
@   - Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
@   - Contains a loop
@   - Calls: card_02010A00, mi_cpu_copy8, card_02010A34, cache_mpu_0201122C
@   - Called from 1 known site(s)
@ ======================================================================
card_02010BA0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02010BA0 f84f2de9
    sub      sp, sp, #8               @ 02010BA4 08d04de2
    ldr      r0, [pc, #0xfc]          @ 02010BA8 fc009fe5 | ptr 0x0214618C
    mov      r8, r3                   @ 02010BAC 0380a0e1
    ldr      r0, [r0]                 @ 02010BB0 000090e5
    mov      sl, r1                   @ 02010BB4 01a0a0e1
    mov      sb, r2                   @ 02010BB8 0290a0e1
    str      r8, [sp, #4]             @ 02010BBC 04808de5
    str      r0, [sp]                 @ 02010BC0 00008de5
    ldr      fp, [pc, #0xe4]          @ 02010BC4 e4b09fe5 | HW: Game card data
    ldr      r4, [pc, #0xe4]          @ 02010BC8 e4409fe5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    b        loc_02010C84             @ 02010BCC 2c0000ea
loc_02010BD0:
    mov      r0, #0x200               @ 02010BD0 020ca0e3
    rsb      r0, r0, #0               @ 02010BD4 000060e2
    and      r6, sb, r0               @ 02010BD8 006009e0
    ldr      r0, [sp]                 @ 02010BDC 00009de5
    mov      r5, sl                   @ 02010BE0 0a50a0e1
    cmp      r6, r0                   @ 02010BE4 000056e1
    mov      r7, #0x200               @ 02010BE8 027ca0e3
    ldreq    r5, [pc, #0xc4]          @ 02010BEC c4509f05
    beq      loc_02010C48             @ 02010BF0 1400000a
    cmp      r6, sb                   @ 02010BF4 090056e1
    bne      loc_02010C10             @ 02010BF8 0400001a
    tst      sl, #3                   @ 02010BFC 03001ae3
    bne      loc_02010C10             @ 02010C00 0200001a
    mov      r0, r7                   @ 02010C04 0700a0e1
    cmp      r8, r0                   @ 02010C08 000058e1
    bhs      loc_02010C18             @ 02010C0C 0100002a
loc_02010C10:
    ldr      r5, [pc, #0xa0]          @ 02010C10 a0509fe5
    str      r6, [sp]                 @ 02010C14 00608de5
loc_02010C18:
    mov      r0, r6                   @ 02010C18 0600a0e1
    bl       card_02010A00            @ 02010C1C 77ffffeb
    mov      r3, #0                   @ 02010C20 0030a0e3
loc_02010C24:
    ldr      r2, [r4]                 @ 02010C24 002094e5 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    tst      r2, #0x800000            @ 02010C28 020512e3
    beq      loc_02010C40             @ 02010C2C 0300000a
    ldr      r1, [fp]                 @ 02010C30 00109be5 | HW: Game card data
    cmp      r3, #0x80                @ 02010C34 800053e3
    strlo    r1, [r5, r3, lsl #2]     @ 02010C38 03118537
    addlo    r3, r3, #1               @ 02010C3C 01308332
loc_02010C40:
    tst      r2, #0x80000000          @ 02010C40 020112e3
    bne      loc_02010C24             @ 02010C44 f6ffff1a
loc_02010C48:
    ldr      r0, [pc, #0x68]          @ 02010C48 68009fe5
    cmp      r5, r0                   @ 02010C4C 000055e1
    bne      loc_02010C78             @ 02010C50 0800001a
    sub      r3, sb, r6               @ 02010C54 063049e0
    rsb      r7, r3, #0x200           @ 02010C58 027c63e2
    ldr      r0, [pc, #0x54]          @ 02010C5C 54009fe5
    cmp      r8, r7                   @ 02010C60 070058e1
    movls    r7, r8                   @ 02010C64 0870a091
    mov      r1, sl                   @ 02010C68 0a10a0e1
    mov      r2, r7                   @ 02010C6C 0720a0e1
    add      r0, r0, r3               @ 02010C70 030080e0
    bl       mi_cpu_copy8             @ 02010C74 21ddffeb
loc_02010C78:
    add      sl, sl, r7               @ 02010C78 07a08ae0
    add      sb, sb, r7               @ 02010C7C 079089e0
    sub      r8, r8, r7               @ 02010C80 078048e0
loc_02010C84:
    cmp      r8, #0                   @ 02010C84 000058e3
    bne      loc_02010BD0             @ 02010C88 d0ffff1a
    bl       card_02010A34            @ 02010C8C 68ffffeb
    bl       cache_mpu_0201122C       @ 02010C90 650100eb
    ldr      r2, [pc, #0x10]          @ 02010C94 10209fe5 | ptr 0x0214618C
    ldr      r1, [sp]                 @ 02010C98 00109de5
    ldr      r0, [sp, #4]             @ 02010C9C 04009de5
    str      r1, [r2]                 @ 02010CA0 001082e5
    add      sp, sp, #8               @ 02010CA4 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02010CA8 f88fbde8
    .word    0x0214618C          @ 02010CAC
    .word    0x04100010          @ 02010CB0 | HW: Game card data
    .word    0x040001A4          @ 02010CB4 | HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
    .word    0x0215EBC0          @ 02010CB8

@ ======================================================================
@ card_02010CBC  [arm]  addr=0x02010CBC size=0xA0  category=card (inferred)
@   - General logic (not yet identified)
@   - Calls: card_02010A00, irq_02004AB0, irq_02004AE0, card_02010A34, cache_mpu_0201122C
@   - Called from 0 known site(s)
@ ======================================================================
card_02010CBC:
    .arm
    push     {r4, r5, r6, lr}         @ 02010CBC 70402de9
    ldr      r5, [pc, #0x8c]          @ 02010CC0 8c509fe5
    ldr      r4, [r5, #8]             @ 02010CC4 084095e5
    cmp      r4, #0                   @ 02010CC8 000054e3
    popeq    {r4, r5, r6, pc}         @ 02010CCC 7080bd08
    ldr      r0, [r4, #0xc]           @ 02010CD0 0c0094e5
    add      r0, r0, #0x200           @ 02010CD4 020c80e2
    str      r0, [r4, #0xc]           @ 02010CD8 0c0084e5
    ldr      r0, [r4, #0x10]          @ 02010CDC 100094e5
    add      r0, r0, #0x200           @ 02010CE0 020c80e2
    str      r0, [r4, #0x10]          @ 02010CE4 100084e5
    ldr      r0, [r4, #0x14]          @ 02010CE8 140094e5
    subs     r0, r0, #0x200           @ 02010CEC 020c50e2
    str      r0, [r4, #0x14]          @ 02010CF0 140084e5
    beq      loc_02010D04             @ 02010CF4 0200000a
    ldr      r0, [r4, #0xc]           @ 02010CF8 0c0094e5
    bl       card_02010A00            @ 02010CFC 3fffffeb
    pop      {r4, r5, r6, pc}         @ 02010D00 7080bde8
loc_02010D04:
    ldr      r0, [pc, #0x4c]          @ 02010D04 4c009fe5
    ldr      r1, [r0, #0x50c]         @ 02010D08 0c1590e5
    ldr      r0, [r0, #0x508]         @ 02010D0C 080590e5
    ldr      r1, [r1, #4]             @ 02010D10 041091e5
    blx      r1                       @ 02010D14 31ff2fe1
    mov      r6, #0x80000             @ 02010D18 0267a0e3
    mov      r0, r6                   @ 02010D1C 0600a0e1
    bl       irq_02004AB0             @ 02010D20 62cfffeb
    mov      r0, r6                   @ 02010D24 0600a0e1
    bl       irq_02004AE0             @ 02010D28 6ccfffeb
    mov      r0, #0                   @ 02010D2C 0000a0e3
    str      r0, [r5, #8]             @ 02010D30 080085e5
    bl       card_02010A34            @ 02010D34 3effffeb
    bl       cache_mpu_0201122C       @ 02010D38 3b0100eb
    ldr      r1, [r4, #4]             @ 02010D3C 041094e5
    cmp      r1, #0                   @ 02010D40 000051e3
    popeq    {r4, r5, r6, pc}         @ 02010D44 7080bd08
    ldr      r0, [r4, #8]             @ 02010D48 080094e5
    blx      r1                       @ 02010D4C 31ff2fe1
    pop      {r4, r5, r6, pc}         @ 02010D50 7080bde8
    .word    0x0215EB00          @ 02010D54
    .word    0x0215E4C0          @ 02010D58

@ ======================================================================
@ card_02010D5C  [arm]  addr=0x02010D5C size=0x7C  category=card
@   - Accesses hardware: Game card data
@   - Calls: os_disable_irq, sub_020048B4, irq_02004AE0, irq_02004A80, os_restore_irq, card_02010A00
@   - Called from 1 known site(s)
@ ======================================================================
card_02010D5C:
    .arm
    push     {r4, r5, r6, lr}         @ 02010D5C 70402de9
    mov      r6, r0                   @ 02010D60 0060a0e1
    bl       os_disable_irq           @ 02010D64 62d9ffeb
    ldr      r2, [pc, #0x58]          @ 02010D68 58209fe5
    mov      r4, #0x80000             @ 02010D6C 0247a0e3
    mov      r5, r0                   @ 02010D70 0050a0e1
    ldr      r1, [pc, #0x50]          @ 02010D74 50109fe5 | func pointer
    mov      r0, r4                   @ 02010D78 0400a0e1
    str      r6, [r2, #8]             @ 02010D7C 086082e5
    bl       sub_020048B4             @ 02010D80 cbceffeb
    mov      r0, r4                   @ 02010D84 0400a0e1
    bl       irq_02004AE0             @ 02010D88 54cfffeb
    mov      r0, r4                   @ 02010D8C 0400a0e1
    bl       irq_02004A80             @ 02010D90 3acfffeb
    mov      r0, r5                   @ 02010D94 0500a0e1
    bl       os_restore_irq           @ 02010D98 5ad9ffeb
    ldr      r2, [pc, #0x2c]          @ 02010D9C 2c209fe5
    ldr      r1, [pc, #0x2c]          @ 02010DA0 2c109fe5 | HW: Game card data
    ldr      r0, [r2, #0x508]         @ 02010DA4 080592e5
    ldr      r3, [r2, #0x50c]         @ 02010DA8 0c3592e5
    ldr      r2, [r6, #0x10]          @ 02010DAC 102096e5
    ldr      ip, [r3]                 @ 02010DB0 00c093e5
    mov      r3, #0x200               @ 02010DB4 023ca0e3
    blx      ip                       @ 02010DB8 3cff2fe1
    ldr      r0, [r6, #0xc]           @ 02010DBC 0c0096e5
    bl       card_02010A00            @ 02010DC0 0effffeb
    pop      {r4, r5, r6, pc}         @ 02010DC4 7080bde8
    .word    0x0215EB00          @ 02010DC8
    .word    0x02010CBC          @ 02010DCC | func pointer -> card_02010CBC
    .word    0x0215E4C0          @ 02010DD0
    .word    0x04100010          @ 02010DD4 | HW: Game card data

@ ======================================================================
@ card_02010DD8  [arm]  addr=0x02010DD8 size=0x30  category=card (inferred)
@   - General logic (not yet identified)
@   - Calls: card_02010A34, cache_mpu_0201122C, card_02010AF4, sub_02010068
@   - Called from 0 known site(s)
@ ======================================================================
card_02010DD8:
    .arm
    push     {r3, lr}                 @ 02010DD8 08402de9
    bl       card_02010A34            @ 02010DDC 14ffffeb
    bl       cache_mpu_0201122C       @ 02010DE0 110100eb
    mov      r0, #8                   @ 02010DE4 0800a0e3
    bl       card_02010AF4            @ 02010DE8 41ffffeb
    ldr      r0, [pc, #0x10]          @ 02010DEC 10009fe5
    mov      r2, #0                   @ 02010DF0 0020a0e3
    ldr      r1, [r0]                 @ 02010DF4 001090e5
    str      r2, [r1]                 @ 02010DF8 002081e5
    bl       sub_02010068             @ 02010DFC 99fcffeb
    pop      {r3, pc}                 @ 02010E00 0880bde8
    .word    0x0215E4C0          @ 02010E04

@ ======================================================================
@ cache_mpu_02010E08  [arm]  addr=0x02010E08 size=0x50  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02010E58
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02010E08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02010E08 f8432de9
    mov      r4, #0                   @ 02010E0C 0040a0e3
    mov      sb, r1                   @ 02010E10 0190a0e1
    mov      r8, r2                   @ 02010E14 0280a0e1
    mov      r7, r3                   @ 02010E18 0370a0e1
    mov      r5, r4                   @ 02010E1C 0450a0e1
    mov      r2, r4                   @ 02010E20 0420a0e1
    cmp      r0, #3                   @ 02010E24 030050e3
    bhi      loc_02010E60             @ 02010E28 0c00008a
    cmp      r7, #0                   @ 02010E2C 000057e3
    beq      loc_02010E60             @ 02010E30 0a00000a
    tst      sb, #0x1f                @ 02010E34 1f0019e3
    bne      loc_02010E60             @ 02010E38 0800001a
    ldr      r0, [pc, #0x70]          @ 02010E3C 70009fe5
    add      r1, sb, r7               @ 02010E40 071089e0
    cmp      r1, r0                   @ 02010E44 000051e1
    mov      r0, #1                   @ 02010E48 0100a0e3
    bls      cache_mpu_02010E58       @ 02010E4C 0100009a
    cmp      sb, #0x2000000           @ 02010E50 020459e3
    movlo    r0, r4                   @ 02010E54 0400a031

@ ======================================================================
@ cache_mpu_02010E58  [arm]  addr=0x02010E58 size=0x34  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020065E8, sub_02010E8C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02010E58:
    .arm
    cmp      r0, #0                   @ 02010E58 000050e3
    movne    r2, #1                   @ 02010E5C 0120a013
loc_02010E60:
    cmp      r2, #0                   @ 02010E60 000052e3
    beq      loc_02010E94             @ 02010E64 0a00000a
    mov      r6, #1                   @ 02010E68 0160a0e3
    bl       cache_mpu_020065E8       @ 02010E6C ddd5ffeb
    add      r1, sb, r7               @ 02010E70 071089e0
    cmp      r1, r0                   @ 02010E74 000051e1
    bls      sub_02010E8C             @ 02010E78 0300009a
    bl       cache_mpu_020065E8       @ 02010E7C d9d5ffeb
    add      r0, r0, #0x4000          @ 02010E80 010980e2
    cmp      sb, r0                   @ 02010E84 000059e1
    movlo    r6, #0                   @ 02010E88 0060a033

@ ======================================================================
@ sub_02010E8C  [arm]  addr=0x02010E8C size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02010E8C:
    .arm
    cmp      r6, #0                   @ 02010E8C 000056e3
    movne    r5, #1                   @ 02010E90 0150a013
loc_02010E94:
    cmp      r5, #0                   @ 02010E94 000055e3
    beq      loc_02010EAC             @ 02010E98 0300000a
    ldr      r0, [pc, #0x14]          @ 02010E9C 14009fe5
    orr      r1, r8, r7               @ 02010EA0 071088e1
    tst      r1, r0                   @ 02010EA4 000011e1
    moveq    r4, #1                   @ 02010EA8 0140a003
loc_02010EAC:
    mov      r0, r4                   @ 02010EAC 0400a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02010EB0 f883bde8
    .word    0x01FF8000          @ 02010EB4
    .word    0x000001FF          @ 02010EB8

@ ======================================================================
@ card_02010EBC  [arm]  addr=0x02010EBC size=0x4C  category=card (inferred)
@   - General logic (not yet identified)
@   - Calls: card_02010A34, cache_mpu_0201122C, card_02010AF4
@   - Called from 0 known site(s)
@ ======================================================================
card_02010EBC:
    .arm
    push     {r4, lr}                 @ 02010EBC 10402de9
    ldr      ip, [pc, #0x38]          @ 02010EC0 38c09fe5
    mov      r4, #0                   @ 02010EC4 0040a0e3
    ldr      r1, [r0, #0x500]         @ 02010EC8 001590e5
    ldr      r2, [r0, #0x4fc]         @ 02010ECC fc2490e5
    ldr      r3, [r0, #0x504]         @ 02010ED0 043590e5
    ldr      ip, [ip, #0xc]           @ 02010ED4 0cc09ce5
    mov      r0, r4                   @ 02010ED8 0400a0e1
    blx      ip                       @ 02010EDC 3cff2fe1
    bl       card_02010A34            @ 02010EE0 d3feffeb
    bl       cache_mpu_0201122C       @ 02010EE4 d00000eb
    mov      r0, #8                   @ 02010EE8 0800a0e3
    bl       card_02010AF4            @ 02010EEC 00ffffeb
    ldr      r0, [pc, #0xc]           @ 02010EF0 0c009fe5
    ldr      r0, [r0]                 @ 02010EF4 000090e5
    str      r4, [r0]                 @ 02010EF8 004080e5
    pop      {r4, pc}                 @ 02010EFC 1080bde8
    .word    0x0215EB00          @ 02010F00
    .word    0x0215E4C0          @ 02010F04

@ ======================================================================
@ sub_02010F08  [arm]  addr=0x02010F08 size=0x188  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200FBE8, sub_0200FDF8, cache_mpu_020076A4, sub_0200FFF0, cache_mpu_020100B4, cache_mpu_02010E08, os_disable_irq, cache_mpu_020100F0 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02010F08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02010F08 f8432de9
    mov      sb, r0                   @ 02010F0C 0090a0e1
    mov      r7, r1                   @ 02010F10 0170a0e1
    mov      r6, r2                   @ 02010F14 0260a0e1
    mov      r5, r3                   @ 02010F18 0350a0e1
    ldr      r4, [pc, #0x150]         @ 02010F1C 50419fe5
    bl       cache_mpu_0200FBE8       @ 02010F20 30fbffeb
    bl       sub_0200FDF8             @ 02010F24 b3fbffeb
    tst      r0, #4                   @ 02010F28 040010e3
    bne      loc_02010F34             @ 02010F2C 0000001a
    bl       cache_mpu_020076A4       @ 02010F30 dbd9ffeb
loc_02010F34:
    mov      r8, #1                   @ 02010F34 0180a0e3
    ldr      r2, [sp, #0x20]          @ 02010F38 20209de5
    ldr      r3, [sp, #0x24]          @ 02010F3C 24309de5
    mov      r0, r4                   @ 02010F40 0400a0e1
    mov      r1, r8                   @ 02010F44 0810a0e1
    bl       sub_0200FFF0             @ 02010F48 28fcffeb
    mov      r0, sb                   @ 02010F4C 0900a0e1
    bl       cache_mpu_020100B4       @ 02010F50 57fcffeb
    str      r0, [r4, #0x50c]         @ 02010F54 0c0584e5
    cmp      r0, #0                   @ 02010F58 000050e3
    andne    r0, sb, #3               @ 02010F5C 03000912
    subeq    r0, r8, #2               @ 02010F60 02004802
    str      r0, [r4, #0x508]         @ 02010F64 080584e5
    cmp      r0, #3                   @ 02010F68 030050e3
    bhi      loc_02010F7C             @ 02010F6C 0200008a
    ldr      r1, [r4, #0x50c]         @ 02010F70 0c1594e5
    ldr      r1, [r1, #4]             @ 02010F74 041091e5
    blx      r1                       @ 02010F78 31ff2fe1
loc_02010F7C:
    ldr      r8, [pc, #0xf4]          @ 02010F7C f4809fe5
    ldr      r0, [pc, #0xf4]          @ 02010F80 f4009fe5 | func pointer
    ldr      r1, [r8]                 @ 02010F84 001098e5
    str      r6, [r4, #0x500]         @ 02010F88 006584e5
    add      r2, r7, r1               @ 02010F8C 012087e0
    str      r2, [r4, #0x4fc]         @ 02010F90 fc2484e5
    str      r5, [r4, #0x504]         @ 02010F94 045584e5
    str      r0, [r8, #0x14]          @ 02010F98 140088e5
    mov      r0, #0                   @ 02010F9C 0000a0e3
    str      r0, [r8, #0x18]          @ 02010FA0 180088e5
    str      r2, [r8, #0x1c]          @ 02010FA4 1c2088e5
    str      r6, [r8, #0x20]          @ 02010FA8 206088e5
    str      r5, [r8, #0x24]          @ 02010FAC 245088e5
    str      r0, [r8, #0x28]          @ 02010FB0 280088e5
    ldr      r1, [r8, #0xc]           @ 02010FB4 0c1098e5
    ldr      r0, [pc, #0xc0]          @ 02010FB8 c0009fe5 | func pointer
    cmp      r1, r0                   @ 02010FBC 000051e1
    bne      loc_02011044             @ 02010FC0 1f00001a
    ldr      r0, [r4, #0x508]         @ 02010FC4 080594e5
    mov      r1, r6                   @ 02010FC8 0610a0e1
    mov      r3, r5                   @ 02010FCC 0530a0e1
    bl       cache_mpu_02010E08       @ 02010FD0 8cffffeb
    cmp      r0, #0                   @ 02010FD4 000050e3
    beq      loc_02011044             @ 02010FD8 1900000a
    bl       os_disable_irq           @ 02010FDC c4d8ffeb
    ldr      r1, [r8, #4]             @ 02010FE0 041098e5
    mov      r5, r0                   @ 02010FE4 0050a0e1
    cmp      r1, #0                   @ 02010FE8 000051e3
    beq      loc_02011000             @ 02010FEC 0300000a
    ldr      r0, [r4, #0x500]         @ 02010FF0 000594e5
    ldr      r1, [r4, #0x504]         @ 02010FF4 041594e5
    ldr      r2, [r4, #0xc]           @ 02010FF8 0c2094e5
    bl       cache_mpu_020100F0       @ 02010FFC 3bfcffeb
loc_02011000:
    ldr      r0, [pc, #0x7c]          @ 02011000 7c009fe5 | ptr 0x0214618C
    ldr      r0, [r0, #4]             @ 02011004 040090e5
    cmp      r0, #0                   @ 02011008 000050e3
    beq      loc_02011020             @ 0201100C 0300000a
    ldr      r0, [r4, #0x500]         @ 02011010 000594e5
    ldr      r1, [r4, #0x504]         @ 02011014 041594e5
    ldr      r2, [r4, #0x10]          @ 02011018 102094e5
    bl       cache_mpu_0201010C       @ 0201101C 3afcffeb
loc_02011020:
    mov      r0, r5                   @ 02011020 0500a0e1
    bl       os_restore_irq           @ 02011024 b7d8ffeb
    ldr      r0, [pc, #0x58]          @ 02011028 58009fe5
    bl       card_02010D5C            @ 0201102C 4affffeb
    ldr      r0, [sp, #0x28]          @ 02011030 28009de5
    cmp      r0, #0                   @ 02011034 000050e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02011038 f883bd18
    bl       thunk_02011108           @ 0201103C 310000eb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02011040 f883bde8
loc_02011044:
    ldr      r0, [pc, #0x2c]          @ 02011044 2c009fe5
    ldr      r0, [r0, #4]             @ 02011048 040090e5
    cmp      r0, #0                   @ 0201104C 000050e3
    beq      loc_02011064             @ 02011050 0300000a
    ldr      r0, [r4, #0x500]         @ 02011054 000594e5
    ldr      r1, [r4, #0x504]         @ 02011058 041594e5
    ldr      r2, [r4, #0xc]           @ 0201105C 0c2094e5
    bl       cache_mpu_020100F0       @ 02011060 22fcffeb
loc_02011064:
    ldr      r1, [sp, #0x28]          @ 02011064 28109de5
    ldr      r0, [pc, #0x1c]          @ 02011068 1c009fe5 | func pointer
    bl       sub_0200FF30             @ 0201106C affbffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02011070 f883bde8
    .word    0x0215E4C0          @ 02011074
    .word    0x0215EB00          @ 02011078
    .word    0x02010DD8          @ 0201107C | func pointer -> card_02010DD8
    .word    0x02010BA0          @ 02011080 | func pointer -> card_02010BA0
    .word    0x0214618C          @ 02011084
    .word    0x0215EB10          @ 02011088
    .word    0x02010EBC          @ 0201108C | func pointer -> card_02010EBC

@ ======================================================================
@ sub_02011090  [arm]  addr=0x02011090 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020073AC, thunk_0200FC30, sub_02004EC4, sub_0200FC3C, card_02010BA0, cache_mpu_0200FCAC, sub_02004F1C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011090:
    .arm
    push     {r4, lr}                 @ 02011090 10402de9
    ldr      r1, [pc, #0x60]          @ 02011094 60109fe5 | func pointer
    ldr      r0, [pc, #0x60]          @ 02011098 60009fe5
    str      r1, [r0, #0xc]           @ 0201109C 0c1080e5
    bl       sub_020073AC             @ 020110A0 c1d8ffeb
    cmp      r0, #1                   @ 020110A4 010050e3
    popne    {r4, pc}                 @ 020110A8 1080bd18
    bl       thunk_0200FC30           @ 020110AC dffaffeb
    ldr      r0, [r0, #0x80]          @ 020110B0 800090e5
    cmp      r0, #0                   @ 020110B4 000050e3
    popeq    {r4, pc}                 @ 020110B8 1080bd08
    bl       sub_02004EC4             @ 020110BC 80cfffeb
    lsl      r0, r0, #0x10            @ 020110C0 0008a0e1
    lsr      r4, r0, #0x10            @ 020110C4 2048a0e1
    mov      r0, r4                   @ 020110C8 0400a0e1
    bl       sub_0200FC3C             @ 020110CC dafaffeb
    bl       thunk_0200FC30           @ 020110D0 d6faffeb
    ldr      r2, [r0, #0x80]          @ 020110D4 802090e5
    ldr      r1, [pc, #0x24]          @ 020110D8 24109fe5
    mov      r0, #0                   @ 020110DC 0000a0e3
    mov      r3, #0x88                @ 020110E0 8830a0e3
    bl       card_02010BA0            @ 020110E4 adfeffeb
    mov      r0, r4                   @ 020110E8 0400a0e1
    bl       cache_mpu_0200FCAC       @ 020110EC eefaffeb
    mov      r0, r4                   @ 020110F0 0400a0e1
    bl       sub_02004F1C             @ 020110F4 88cfffeb
    pop      {r4, pc}                 @ 020110F8 1080bde8
    .word    0x02010BA0          @ 020110FC | func pointer -> card_02010BA0
    .word    0x0215EB00          @ 02011100
    .word    0x0215EB2C          @ 02011104

@ ======================================================================
@ thunk_02011108  [arm]  addr=0x02011108 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02011108:
    .arm
    ldr      ip, [pc]                 @ 02011108 00c09fe5 | ptr 0x0200FE10
    bx       ip                       @ 0201110C 1cff2fe1
    .word    0x0200FE10          @ 02011110

@ ======================================================================
@ thunk_02011114  [arm]  addr=0x02011114 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02011114:
    .arm
    ldr      r0, [pc]                 @ 02011114 00009fe5
    bx       lr                       @ 02011118 1eff2fe1
    .word    0x0215EB2C          @ 0201111C

@ ======================================================================
@ sub_02011120  [arm]  addr=0x02011120 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02009CE0, sub_02009DE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011120:
    .arm
    push     {r3, r4, r5, lr}         @ 02011120 38402de9
    bl       thunk_02009CE0           @ 02011124 ede2ffeb
    ldr      r4, [pc, #0x1c]          @ 02011128 1c409fe5
    mov      r5, #0                   @ 0201112C 0050a0e3
    str      r5, [r4]                 @ 02011130 005084e5
    ldr      r1, [pc, #0x14]          @ 02011134 14109fe5 | func pointer
    mov      r0, #0xe                 @ 02011138 0e00a0e3
    str      r5, [r4, #4]             @ 0201113C 045084e5
    bl       sub_02009DE8             @ 02011140 28e3ffeb
    str      r5, [r4, #8]             @ 02011144 085084e5
    pop      {r3, r4, r5, pc}         @ 02011148 3880bde8
    .word    0x0215EDC0          @ 0201114C
    .word    0x02011154          @ 02011150 | func pointer -> cache_mpu_02011154

@ ======================================================================
@ cache_mpu_02011154  [arm]  addr=0x02011154 size=0x90  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0200FEC0, cache_mpu_020111F4, cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02011154:
    .arm
    push     {r3, r4, r5, lr}         @ 02011154 38402de9
    and      r0, r1, #0x3f            @ 02011158 3f0001e2
    cmp      r0, #0x11                @ 0201115C 110050e3
    bne      loc_020111AC             @ 02011160 1100001a
    ldr      r4, [pc, #0x74]          @ 02011164 74409fe5
    ldr      r0, [r4, #4]             @ 02011168 040094e5
    cmp      r0, #0                   @ 0201116C 000050e3
    popne    {r3, r4, r5, pc}         @ 02011170 3880bd18
    mov      r5, #1                   @ 02011174 0150a0e3
    mov      r0, r5                   @ 02011178 0500a0e1
    str      r5, [r4, #4]             @ 0201117C 045084e5
    mov      r1, #0                   @ 02011180 0010a0e3
    bl       sub_0200FEC0             @ 02011184 4dfbffeb
    ldr      r0, [r4, #8]             @ 02011188 080094e5
    cmp      r0, #0                   @ 0201118C 000050e3
    beq      loc_0201119C             @ 02011190 0100000a
    blx      r0                       @ 02011194 30ff2fe1
    mov      r5, r0                   @ 02011198 0050a0e1
loc_0201119C:
    cmp      r5, #0                   @ 0201119C 000055e3
    popeq    {r3, r4, r5, pc}         @ 020111A0 3880bd08
    bl       cache_mpu_020111F4       @ 020111A4 120000eb
    pop      {r3, r4, r5, pc}         @ 020111A8 3880bde8
loc_020111AC:
    cmp      r0, #2                   @ 020111AC 020050e3
    bne      loc_020111D8             @ 020111B0 0800001a
    ldr      r2, [pc, #0x24]          @ 020111B4 24209fe5
    mov      r1, #0                   @ 020111B8 0010a0e3
    ldr      r3, [r2]                 @ 020111BC 003092e5
    mov      r0, #2                   @ 020111C0 0200a0e3
    add      r3, r3, #1               @ 020111C4 013083e2
    str      r3, [r2]                 @ 020111C8 003082e5
    str      r1, [r2, #4]             @ 020111CC 041082e5
    bl       sub_0200FEC0             @ 020111D0 3afbffeb
    pop      {r3, r4, r5, pc}         @ 020111D4 3880bde8
loc_020111D8:
    bl       cache_mpu_020076A4       @ 020111D8 31d9ffeb
    pop      {r3, r4, r5, pc}         @ 020111DC 3880bde8
    .word    0x0215EDC0          @ 020111E0

@ ======================================================================
@ thunk_020111E4  [arm]  addr=0x020111E4 size=0x10  category=cache_mpu (inferred)
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020111E4:
    .arm
    ldr      r0, [pc, #4]             @ 020111E4 04009fe5
    ldr      r0, [r0, #4]             @ 020111E8 040090e5
    bx       lr                       @ 020111EC 1eff2fe1
    .word    0x0215EDC0          @ 020111F0

@ ======================================================================
@ cache_mpu_020111F4  [arm]  addr=0x020111F4 size=0x38  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_0200E544, sub_0201127C, sub_02007D14, cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020111F4:
    .arm
    push     {r3, lr}                 @ 020111F4 08402de9
    ldr      r0, [pc, #0x28]          @ 020111F8 28009fe5
    ldrh     r0, [r0]                 @ 020111FC b000d0e1
    and      r0, r0, #0x8000          @ 02011200 020900e2
    asrs     r0, r0, #0xf             @ 02011204 c007b0e1
    beq      loc_02011210             @ 02011208 0000000a
    bl       sub_0200E544             @ 0201120C ccf4ffeb
loc_02011210:
    mov      r0, #1                   @ 02011210 0100a0e3
    mov      r1, r0                   @ 02011214 0010a0e1
    bl       sub_0201127C             @ 02011218 170000eb
    bl       sub_02007D14             @ 0201121C bcdaffeb
    bl       cache_mpu_020076A4       @ 02011220 1fd9ffeb
    pop      {r3, pc}                 @ 02011224 0880bde8
    .word    0x02FFFFA8          @ 02011228

@ ======================================================================
@ cache_mpu_0201122C  [arm]  addr=0x0201122C size=0x50  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, cache_mpu_02011154, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
cache_mpu_0201122C:
    .arm
    push     {r3, r4, lr}             @ 0201122C 18402de9
    sub      sp, sp, #4               @ 02011230 04d04de2
    ldr      r1, [pc, #0x3c]          @ 02011234 3c109fe5
    ldr      r1, [r1]                 @ 02011238 001091e5
    str      r1, [sp]                 @ 0201123C 00108de5
    ldr      r1, [sp]                 @ 02011240 00109de5
    cmp      r0, r1                   @ 02011244 010050e1
    addeq    sp, sp, #4               @ 02011248 04d08d02
    popeq    {r3, r4, pc}             @ 0201124C 1880bd08
    bl       os_disable_irq           @ 02011250 27d8ffeb
    mov      r4, r0                   @ 02011254 0040a0e1
    mov      r0, #0xe                 @ 02011258 0e00a0e3
    mov      r1, #0x11                @ 0201125C 1110a0e3
    mov      r2, #0                   @ 02011260 0020a0e3
    bl       cache_mpu_02011154       @ 02011264 baffffeb
    mov      r0, r4                   @ 02011268 0400a0e1
    bl       os_restore_irq           @ 0201126C 25d8ffeb
    add      sp, sp, #4               @ 02011270 04d08de2
    pop      {r3, r4, pc}             @ 02011274 1880bde8
    .word    0x02FFFC00          @ 02011278

@ ======================================================================
@ sub_0201127C  [arm]  addr=0x0201127C size=0x50  category=unknown
@   - Contains a loop
@   - Calls: ipc_02009E58, bios_waitbyloop_0200068A
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201127C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0201127C f8402de9
    mov      r7, r0                   @ 02011280 0070a0e1
    mov      r6, r1                   @ 02011284 0160a0e1
    mov      r1, r7                   @ 02011288 0710a0e1
    mov      r0, #0xe                 @ 0201128C 0e00a0e3
    mov      r2, #0                   @ 02011290 0020a0e3
    bl       ipc_02009E58             @ 02011294 efe2ffeb
    cmp      r0, #0                   @ 02011298 000050e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 0201129C f880bd08
    mov      r5, #0xe                 @ 020112A0 0e50a0e3
    mov      r4, #0                   @ 020112A4 0040a0e3
loc_020112A8:
    mov      r0, r6                   @ 020112A8 0600a0e1
    blx      bios_waitbyloop_0200068A @ 020112AC f5bcfffb
    mov      r0, r5                   @ 020112B0 0500a0e1
    mov      r1, r7                   @ 020112B4 0710a0e1
    mov      r2, r4                   @ 020112B8 0420a0e1
    bl       ipc_02009E58             @ 020112BC e5e2ffeb
    cmp      r0, #0                   @ 020112C0 000050e3
    bne      loc_020112A8             @ 020112C4 f7ffff1a
    pop      {r3, r4, r5, r6, r7, pc} @ 020112C8 f880bde8

@ ======================================================================
@ sub_020112CC  [arm]  addr=0x020112CC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020112F4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020112CC:
    .arm
    push     {r3, lr}                 @ 020112CC 08402de9
    mov      r2, #0xf00               @ 020112D0 0f2ca0e3
    bl       sub_020112F4             @ 020112D4 060000eb
    cmp      r0, #0                   @ 020112D8 000050e3
    ldreq    r1, [pc, #0xc]           @ 020112DC 0c109f05
    moveq    r2, #0                   @ 020112E0 0020a003
    ldreq    r1, [r1, #4]             @ 020112E4 04109105
    strheq   r2, [r1, #0x16]          @ 020112E8 b621c101
    pop      {r3, pc}                 @ 020112EC 0880bde8
    .word    0x0215EDCC          @ 020112F0

@ ======================================================================
@ sub_020112F4  [arm]  addr=0x020112F4 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq, sub_020065C4, sub_02011388
@   - Called from 1 known site(s)
@ ======================================================================
sub_020112F4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020112F4 f8472de9
    sub      sp, sp, #4               @ 020112F8 04d04de2
    mov      r8, r0                   @ 020112FC 0080a0e1
    mov      r7, r1                   @ 02011300 0170a0e1
    mov      r5, r2                   @ 02011304 0250a0e1
    bl       os_disable_irq           @ 02011308 f9d7ffeb
    ldr      sb, [pc, #0x1f8]         @ 0201130C f8919fe5
    mov      r6, r0                   @ 02011310 0060a0e1
    ldrh     r1, [sb]                 @ 02011314 b010d9e1
    cmp      r1, #0                   @ 02011318 000051e3
    beq      loc_02011330             @ 0201131C 0300000a
    bl       os_restore_irq           @ 02011320 f8d7ffeb
    add      sp, sp, #4               @ 02011324 04d08de2
    mov      r0, #3                   @ 02011328 0300a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 0201132C f887bde8
loc_02011330:
    cmp      r8, #0                   @ 02011330 000058e3
    bne      loc_02011348             @ 02011334 0300001a
    bl       os_restore_irq           @ 02011338 f2d7ffeb
    add      sp, sp, #4               @ 0201133C 04d08de2
    mov      r0, #6                   @ 02011340 0600a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02011344 f887bde8
loc_02011348:
    mov      r0, r8                   @ 02011348 0800a0e1
    bl       sub_020065C4             @ 0201134C 9cd4ffeb
    cmp      r0, #0                   @ 02011350 000050e3
    beq      loc_0201136C             @ 02011354 0400000a
    mov      r0, r6                   @ 02011358 0600a0e1
    bl       os_restore_irq           @ 0201135C e9d7ffeb
    add      sp, sp, #4               @ 02011360 04d08de2
    mov      r0, #6                   @ 02011364 0600a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02011368 f887bde8
loc_0201136C:
    cmp      r7, #3                   @ 0201136C 030057e3
    bls      sub_02011388             @ 02011370 0400009a
    mov      r0, r6                   @ 02011374 0600a0e1
    bl       os_restore_irq           @ 02011378 e2d7ffeb
    add      sp, sp, #4               @ 0201137C 04d08de2
    mov      r0, #6                   @ 02011380 0600a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02011384 f887bde8

@ ======================================================================
@ sub_02011388  [arm]  addr=0x02011388 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_restore_irq, thunk_02009CE0, sub_02009E34, cache_mpu_0200611C, memcpy_020077F8, sub_02011C0C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011388:
    .arm
    tst      r8, #0x1f                @ 02011388 1f0018e3
    beq      loc_020113A4             @ 0201138C 0400000a
    mov      r0, r6                   @ 02011390 0600a0e1
    bl       os_restore_irq           @ 02011394 dbd7ffeb
    add      sp, sp, #4               @ 02011398 04d08de2
    mov      r0, #6                   @ 0201139C 0600a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020113A0 f887bde8
loc_020113A4:
    bl       thunk_02009CE0           @ 020113A4 4de2ffeb
    mov      sl, #1                   @ 020113A8 01a0a0e3
    mov      r1, sl                   @ 020113AC 0a10a0e1
    mov      r0, #0xa                 @ 020113B0 0a00a0e3
    bl       sub_02009E34             @ 020113B4 9ee2ffeb
    cmp      r0, #0                   @ 020113B8 000050e3
    bne      loc_020113D4             @ 020113BC 0400001a
    mov      r0, r6                   @ 020113C0 0600a0e1
    bl       os_restore_irq           @ 020113C4 cfd7ffeb
    add      sp, sp, #4               @ 020113C8 04d08de2
    mov      r0, #4                   @ 020113CC 0400a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020113D0 f887bde8
loc_020113D4:
    mov      r0, r8                   @ 020113D4 0800a0e1
    mov      r1, r5                   @ 020113D8 0510a0e1
    bl       cache_mpu_0200611C       @ 020113DC 4ed3ffeb
    mov      r4, #0                   @ 020113E0 0040a0e3
    mov      r0, r7                   @ 020113E4 0700a0e1
    mov      r1, r8                   @ 020113E8 0810a0e1
    mov      r2, r4                   @ 020113EC 0420a0e1
    str      sl, [sp]                 @ 020113F0 00a08de5
    mov      r3, r5                   @ 020113F4 0530a0e1
    bl       memcpy_020077F8          @ 020113F8 fed8ffeb
    str      r8, [sb, #4]             @ 020113FC 048089e5
    add      r0, r8, #0x200           @ 02011400 020c88e2
    str      r0, [r8]                 @ 02011404 000088e5
    ldr      r1, [sb, #4]             @ 02011408 041099e5
    ldr      r0, [r1]                 @ 0201140C 000091e5
    add      r0, r0, #0x300           @ 02011410 030c80e2
    str      r0, [r1, #4]             @ 02011414 040081e5
    ldr      r1, [sb, #4]             @ 02011418 041099e5
    ldr      r0, [r1, #4]             @ 0201141C 040091e5
    add      r0, r0, #0x800           @ 02011420 020b80e2
    str      r0, [r1, #0xc]           @ 02011424 0c0081e5
    ldr      r1, [sb, #4]             @ 02011428 041099e5
    ldr      r0, [r1, #0xc]           @ 0201142C 0c0091e5
    add      r0, r0, #0x100           @ 02011430 010c80e2
    str      r0, [r1, #0x10]          @ 02011434 100081e5
    bl       sub_02011C0C             @ 02011438 f30100eb
    ldr      r0, [sb, #4]             @ 0201143C 040099e5
    mov      r1, r4                   @ 02011440 0410a0e1
    strh     r7, [r0, #0x14]          @ 02011444 b471c0e1
    ldr      r0, [sb, #4]             @ 02011448 040099e5
    str      r4, [r0, #0x14c]         @ 0201144C 4c4180e5
    ldr      r0, [sb, #4]             @ 02011450 040099e5
    add      r0, r0, #0x100           @ 02011454 010c80e2
    strh     r4, [r0, #0x50]          @ 02011458 b045c0e1
    b        loc_0201147C             @ 0201145C 060000ea

@ ======================================================================
@ sub_02011460  [arm]  addr=0x02011460 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011460, sub_02005BF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011460:
    .arm
    ldr      r0, [sb, #4]             @ 02011460 040099e5
    add      r0, r0, r4, lsl #2       @ 02011464 040180e0
    str      r1, [r0, #0xcc]          @ 02011468 cc1080e5
    ldr      r0, [sb, #4]             @ 0201146C 040099e5
    add      r0, r0, r4, lsl #2       @ 02011470 040180e0
    str      r1, [r0, #0x10c]         @ 02011474 0c1180e5
    add      r4, r4, #1               @ 02011478 014084e2
loc_0201147C:
    cmp      r4, #0x10                @ 0201147C 100054e3
    blt      sub_02011460             @ 02011480 f6ffffba
    ldr      r5, [pc, #0x84]          @ 02011484 84509fe5
    ldr      r1, [pc, #0x84]          @ 02011488 84109fe5
    mov      r0, r5                   @ 0201148C 0500a0e1
    mov      r2, #0xa                 @ 02011490 0a20a0e3
    bl       sub_02005BF8             @ 02011494 d7d1ffeb
    mov      r7, #0                   @ 02011498 0070a0e3
    mov      r4, #0x8000              @ 0201149C 0249a0e3
    ldr      sl, [pc, #0x70]          @ 020114A0 70a09fe5
    mov      sb, #2                   @ 020114A4 0290a0e3
    mov      r8, #1                   @ 020114A8 0180a0e3
    b        loc_020114D8             @ 020114AC 090000ea

@ ======================================================================
@ sub_020114B0  [arm]  addr=0x020114B0 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02006138, sub_02005C20, sub_020114B0, sub_02009DE8, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020114B0:
    .arm
    lsl      r2, r7, #8               @ 020114B0 0724a0e1
    mov      r1, sb                   @ 020114B4 0910a0e1
    add      r0, sl, r7, lsl #8       @ 020114B8 07048ae0
    strh     r4, [sl, r2]             @ 020114BC b2408ae1
    bl       cache_mpu_02006138       @ 020114C0 1cd3ffeb
    mov      r0, r5                   @ 020114C4 0500a0e1
    mov      r2, r8                   @ 020114C8 0820a0e1
    add      r1, sl, r7, lsl #8       @ 020114CC 07148ae0
    bl       sub_02005C20             @ 020114D0 d2d1ffeb
    add      r7, r7, #1               @ 020114D4 017087e2
loc_020114D8:
    cmp      r7, #0xa                 @ 020114D8 0a0057e3
    blt      sub_020114B0             @ 020114DC f3ffffba
    ldr      r1, [pc, #0x34]          @ 020114E0 34109fe5 | func pointer
    mov      r0, #0xa                 @ 020114E4 0a00a0e3
    bl       sub_02009DE8             @ 020114E8 3ee2ffeb
    ldr      r1, [pc, #0x18]          @ 020114EC 18109fe5
    mov      r2, #1                   @ 020114F0 0120a0e3
    mov      r0, r6                   @ 020114F4 0600a0e1
    strh     r2, [r1]                 @ 020114F8 b020c1e1
    bl       os_restore_irq           @ 020114FC 81d7ffeb
    mov      r0, #0                   @ 02011500 0000a0e3
    add      sp, sp, #4               @ 02011504 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02011508 f887bde8
    .word    0x0215EDCC          @ 0201150C
    .word    0x0215EDE4          @ 02011510
    .word    0x0215EE04          @ 02011514
    .word    0x0215EE80          @ 02011518
    .word    0x02011824          @ 0201151C | func pointer -> cache_mpu_02011824

@ ======================================================================
@ sub_02011520  [arm]  addr=0x02011520 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02011734, os_restore_irq, sub_02011794, sub_02011C0C, sub_02009DE8
@   - Called from 2 known site(s)
@ ======================================================================
sub_02011520:
    .arm
    push     {r3, r4, r5, lr}         @ 02011520 38402de9
    bl       os_disable_irq           @ 02011524 72d7ffeb
    mov      r5, r0                   @ 02011528 0050a0e1
    bl       sub_02011734             @ 0201152C 800000eb
    cmp      r0, #0                   @ 02011530 000050e3
    beq      loc_02011548             @ 02011534 0300000a
    mov      r0, r5                   @ 02011538 0500a0e1
    bl       os_restore_irq           @ 0201153C 71d7ffeb
    mov      r0, #3                   @ 02011540 0300a0e3
    pop      {r3, r4, r5, pc}         @ 02011544 3880bde8
loc_02011548:
    mov      r4, #0                   @ 02011548 0040a0e3
    mov      r1, r4                   @ 0201154C 0410a0e1
    mov      r0, #1                   @ 02011550 0100a0e3
    bl       sub_02011794             @ 02011554 8e0000eb
    cmp      r0, #0                   @ 02011558 000050e3
    popne    {r3, r4, r5, pc}         @ 0201155C 3880bd18
    bl       sub_02011C0C             @ 02011560 a90100eb
    mov      r1, r4                   @ 02011564 0410a0e1
    mov      r0, #0xa                 @ 02011568 0a00a0e3
    bl       sub_02009DE8             @ 0201156C 1de2ffeb
    ldr      r1, [pc, #0x14]          @ 02011570 14109fe5
    mov      r0, r5                   @ 02011574 0500a0e1
    str      r4, [r1, #4]             @ 02011578 044081e5
    strh     r4, [r1]                 @ 0201157C b040c1e1
    bl       os_restore_irq           @ 02011580 60d7ffeb
    mov      r0, r4                   @ 02011584 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02011588 3880bde8
    .word    0x0215EDCC          @ 0201158C

@ ======================================================================
@ sub_02011590  [arm]  addr=0x02011590 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 26 known site(s)
@ ======================================================================
sub_02011590:
    .arm
    ldr      r2, [pc, #0xc]           @ 02011590 0c209fe5
    ldr      r2, [r2, #4]             @ 02011594 042092e5
    add      r0, r2, r0, lsl #2       @ 02011598 000182e0
    str      r1, [r0, #0x18]          @ 0201159C 181080e5
    bx       lr                       @ 020115A0 1eff2fe1
    .word    0x0215EDCC          @ 020115A4

@ ======================================================================
@ sub_020115A8  [arm]  addr=0x020115A8 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02005CB4, cache_mpu_0200611C, sub_02005D54
@   - Called from 2 known site(s)
@ ======================================================================
sub_020115A8:
    .arm
    push     {r3, r4, r5, lr}         @ 020115A8 38402de9
    ldr      r5, [pc, #0x50]          @ 020115AC 50509fe5
    mov      r4, #0                   @ 020115B0 0040a0e3
    add      r1, sp, #0               @ 020115B4 00108de2
    mov      r0, r5                   @ 020115B8 0500a0e1
    mov      r2, r4                   @ 020115BC 0420a0e1
    bl       sub_02005CB4             @ 020115C0 bbd1ffeb
    cmp      r0, #0                   @ 020115C4 000050e3
    moveq    r0, r4                   @ 020115C8 0400a001
    popeq    {r3, r4, r5, pc}         @ 020115CC 3880bd08
    ldr      r0, [sp]                 @ 020115D0 00009de5
    mov      r1, #2                   @ 020115D4 0210a0e3
    bl       cache_mpu_0200611C       @ 020115D8 cfd2ffeb
    ldr      r1, [sp]                 @ 020115DC 00109de5
    ldrh     r0, [r1]                 @ 020115E0 b000d1e1
    tst      r0, #0x8000              @ 020115E4 020910e3
    movne    r0, r1                   @ 020115E8 0100a011
    popne    {r3, r4, r5, pc}         @ 020115EC 3880bd18
    mov      r0, r5                   @ 020115F0 0500a0e1
    mov      r2, #1                   @ 020115F4 0120a0e3
    bl       sub_02005D54             @ 020115F8 d5d1ffeb
    mov      r0, r4                   @ 020115FC 0400a0e1
    pop      {r3, r4, r5, pc}         @ 02011600 3880bde8
    .word    0x0215EDE4          @ 02011604

@ ======================================================================
@ sub_02011608  [arm]  addr=0x02011608 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 23 known site(s)
@ ======================================================================
sub_02011608:
    .arm
    push     {r0, r1, r2, r3}         @ 02011608 0f002de9

@ ======================================================================
@ ipc_0201160C  [arm]  addr=0x0201160C size=0x40  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_020115A8, ipc_02011668
@   - Called from 0 known site(s)
@ ======================================================================
ipc_0201160C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201160C 38402de9
    mov      r5, r0                   @ 02011610 0050a0e1
    bl       sub_020115A8             @ 02011614 e3ffffeb
    movs     r4, r0                   @ 02011618 0040b0e1
    moveq    r0, #8                   @ 0201161C 0800a003
    popeq    {r3, r4, r5, lr}         @ 02011620 3840bd08
    addeq    sp, sp, #0x10            @ 02011624 10d08d02
    bxeq     lr                       @ 02011628 1eff2f01
    strh     r5, [r4]                 @ 0201162C b050c4e1
    ldrh     r5, [sp, #0x14]          @ 02011630 b451dde1
    add      r0, sp, #0x14            @ 02011634 14008de2
    bic      r0, r0, #3               @ 02011638 0300c0e3
    mov      r3, #0                   @ 0201163C 0030a0e3
    cmp      r5, #0                   @ 02011640 000055e3
    add      r2, r0, #4               @ 02011644 042080e2
    ble      ipc_02011668             @ 02011648 060000da

@ ======================================================================
@ ipc_0201164C  [arm]  addr=0x0201164C size=0x1C  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: ipc_0201164C
@   - Called from 1 known site(s)
@ ======================================================================
ipc_0201164C:
    .arm
    add      r2, r2, #4               @ 0201164C 042082e2
    ldr      r1, [r2, #-4]            @ 02011650 041012e5
    add      r0, r4, r3, lsl #2       @ 02011654 030184e0
    add      r3, r3, #1               @ 02011658 013083e2
    str      r1, [r0, #4]             @ 0201165C 041080e5
    cmp      r3, r5                   @ 02011660 050053e1
    blt      ipc_0201164C             @ 02011664 f8ffffba

@ ======================================================================
@ ipc_02011668  [arm]  addr=0x02011668 size=0x4C  category=ipc (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02006138, ipc_02009E58, sub_02005C20
@   - Called from 1 known site(s)
@ ======================================================================
ipc_02011668:
    .arm
    mov      r0, r4                   @ 02011668 0400a0e1
    mov      r1, #0x100               @ 0201166C 011ca0e3
    bl       cache_mpu_02006138       @ 02011670 b0d2ffeb
    mov      r1, r4                   @ 02011674 0410a0e1
    mov      r0, #0xa                 @ 02011678 0a00a0e3
    mov      r2, #0                   @ 0201167C 0020a0e3
    bl       ipc_02009E58             @ 02011680 f4e1ffeb
    mov      r5, r0                   @ 02011684 0050a0e1
    ldr      r0, [pc, #0x20]          @ 02011688 20009fe5
    mov      r1, r4                   @ 0201168C 0410a0e1
    mov      r2, #1                   @ 02011690 0120a0e3
    bl       sub_02005C20             @ 02011694 61d1ffeb
    mov      r0, #8                   @ 02011698 0800a0e3
    cmp      r5, #0                   @ 0201169C 000055e3
    movge    r0, #2                   @ 020116A0 0200a0a3
    pop      {r3, r4, r5, lr}         @ 020116A4 3840bde8
    add      sp, sp, #0x10            @ 020116A8 10d08de2
    bx       lr                       @ 020116AC 1eff2fe1
    .word    0x0215EDE4          @ 020116B0

@ ======================================================================
@ sub_020116B4  [arm]  addr=0x020116B4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020115A8, mi_cpu_copy8, cache_mpu_02006138, ipc_02009E58, sub_02005C20
@   - Called from 4 known site(s)
@ ======================================================================
sub_020116B4:
    .arm
    push     {r4, r5, r6, lr}         @ 020116B4 70402de9
    mov      r6, r0                   @ 020116B8 0060a0e1
    mov      r4, r1                   @ 020116BC 0140a0e1
    bl       sub_020115A8             @ 020116C0 b8ffffeb
    movs     r5, r0                   @ 020116C4 0050b0e1
    moveq    r0, #8                   @ 020116C8 0800a003
    popeq    {r4, r5, r6, pc}         @ 020116CC 7080bd08
    mov      r0, r6                   @ 020116D0 0600a0e1
    mov      r1, r5                   @ 020116D4 0510a0e1
    mov      r2, r4                   @ 020116D8 0420a0e1
    bl       mi_cpu_copy8             @ 020116DC 87daffeb
    mov      r0, r5                   @ 020116E0 0500a0e1
    mov      r1, r4                   @ 020116E4 0410a0e1
    bl       cache_mpu_02006138       @ 020116E8 92d2ffeb
    mov      r1, r5                   @ 020116EC 0510a0e1
    mov      r0, #0xa                 @ 020116F0 0a00a0e3
    mov      r2, #0                   @ 020116F4 0020a0e3
    bl       ipc_02009E58             @ 020116F8 d6e1ffeb
    mov      r4, r0                   @ 020116FC 0040a0e1
    ldr      r0, [pc, #0x18]          @ 02011700 18009fe5
    mov      r1, r5                   @ 02011704 0510a0e1
    mov      r2, #1                   @ 02011708 0120a0e3
    bl       sub_02005C20             @ 0201170C 43d1ffeb
    mov      r0, #8                   @ 02011710 0800a0e3
    cmp      r4, #0                   @ 02011714 000054e3
    movge    r0, #2                   @ 02011718 0200a0a3
    pop      {r4, r5, r6, pc}         @ 0201171C 7080bde8
    .word    0x0215EDE4          @ 02011720

@ ======================================================================
@ thunk_02011724  [arm]  addr=0x02011724 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 20 known site(s)
@ ======================================================================
thunk_02011724:
    .arm
    ldr      r0, [pc, #4]             @ 02011724 04009fe5
    ldr      r0, [r0, #4]             @ 02011728 040090e5
    bx       lr                       @ 0201172C 1eff2fe1
    .word    0x0215EDCC          @ 02011730

@ ======================================================================
@ sub_02011734  [arm]  addr=0x02011734 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 10 known site(s)
@ ======================================================================
sub_02011734:
    .arm
    ldr      r0, [pc, #0x10]          @ 02011734 10009fe5
    ldrh     r0, [r0]                 @ 02011738 b000d0e1
    cmp      r0, #0                   @ 0201173C 000050e3
    movne    r0, #0                   @ 02011740 0000a013
    moveq    r0, #3                   @ 02011744 0300a003
    bx       lr                       @ 02011748 1eff2fe1
    .word    0x0215EDCC          @ 0201174C

@ ======================================================================
@ sub_02011750  [arm]  addr=0x02011750 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011734, cache_mpu_0200611C
@   - Called from 5 known site(s)
@ ======================================================================
sub_02011750:
    .arm
    push     {r4, lr}                 @ 02011750 10402de9
    bl       sub_02011734             @ 02011754 f6ffffeb
    cmp      r0, #0                   @ 02011758 000050e3
    popne    {r4, pc}                 @ 0201175C 1080bd18
    ldr      r4, [pc, #0x28]          @ 02011760 28409fe5
    mov      r1, #2                   @ 02011764 0210a0e3
    ldr      r0, [r4, #4]             @ 02011768 040094e5
    ldr      r0, [r0, #4]             @ 0201176C 040090e5
    bl       cache_mpu_0200611C       @ 02011770 69d2ffeb
    ldr      r0, [r4, #4]             @ 02011774 040094e5
    ldr      r0, [r0, #4]             @ 02011778 040090e5
    ldrh     r0, [r0]                 @ 0201177C b000d0e1
    cmp      r0, #1                   @ 02011780 010050e3
    movls    r0, #3                   @ 02011784 0300a093
    movhi    r0, #0                   @ 02011788 0000a083
    pop      {r4, pc}                 @ 0201178C 1080bde8
    .word    0x0215EDCC          @ 02011790

@ ======================================================================
@ sub_02011794  [arm]  addr=0x02011794 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 26 known site(s)
@ ======================================================================
sub_02011794:
    .arm
    push     {r0, r1, r2, r3}         @ 02011794 0f002de9

@ ======================================================================
@ sub_02011798  [arm]  addr=0x02011798 size=0x8C  category=unknown
@   - Contains a loop
@   - Calls: sub_02011734, cache_mpu_0200611C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02011798:
    .arm
    push     {r4, lr}                 @ 02011798 10402de9
    bl       sub_02011734             @ 0201179C e4ffffeb
    cmp      r0, #0                   @ 020117A0 000050e3
    popne    {r4, lr}                 @ 020117A4 1040bd18
    addne    sp, sp, #0x10            @ 020117A8 10d08d12
    bxne     lr                       @ 020117AC 1eff2f11
    ldr      r4, [pc, #0x68]          @ 020117B0 68409fe5
    mov      r1, #2                   @ 020117B4 0210a0e3
    ldr      r0, [r4, #4]             @ 020117B8 040094e5
    ldr      r0, [r0, #4]             @ 020117BC 040090e5
    bl       cache_mpu_0200611C       @ 020117C0 55d2ffeb
    ldr      r1, [r4, #4]             @ 020117C4 041094e5
    add      r0, sp, #8               @ 020117C8 08008de2
    ldr      r1, [r1, #4]             @ 020117CC 041091e5
    ldr      r3, [sp, #8]             @ 020117D0 08309de5
    bic      r0, r0, #3               @ 020117D4 0300c0e3
    add      r4, r0, #4               @ 020117D8 044080e2
    cmp      r3, #0                   @ 020117DC 000053e3
    ldrh     ip, [r1]                 @ 020117E0 b0c0d1e1
    mov      r0, #3                   @ 020117E4 0300a0e3
    popeq    {r4, lr}                 @ 020117E8 1040bd08
    addeq    sp, sp, #0x10            @ 020117EC 10d08d02
    bxeq     lr                       @ 020117F0 1eff2f01
    mov      r1, #0                   @ 020117F4 0010a0e3
loc_020117F8:
    add      r4, r4, #4               @ 020117F8 044084e2
    ldr      r2, [r4, #-4]            @ 020117FC 042014e5
    cmp      r2, ip                   @ 02011800 0c0052e1
    moveq    r0, r1                   @ 02011804 0100a001
    subs     r3, r3, #1               @ 02011808 013053e2
    str      r3, [sp, #8]             @ 0201180C 08308de5
    bne      loc_020117F8             @ 02011810 f8ffff1a
    pop      {r4, lr}                 @ 02011814 1040bde8
    add      sp, sp, #0x10            @ 02011818 10d08de2
    bx       lr                       @ 0201181C 1eff2fe1
    .word    0x0215EDCC          @ 02011820

