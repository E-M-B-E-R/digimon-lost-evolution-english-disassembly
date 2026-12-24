@ FILE 061_cache_mpu_020A5A10.s  addr=0x020A5A10-0x020A8260  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ cache_mpu_020A5A10  [arm]  addr=0x020A5A10 size=0x74  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, sub_020A5B2C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020A5A10:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020A5A10 f8412de9
    sub      sp, sp, #4               @ 020A5A14 04d04de2
    ldr      r4, [pc, #0x58]          @ 020A5A18 58409fe5
    mov      r8, r0                   @ 020A5A1C 0080a0e1
    ldr      r0, [r4]                 @ 020A5A20 000094e5
    mov      r7, r1                   @ 020A5A24 0170a0e1
    cmp      r0, #0                   @ 020A5A28 000050e3
    mov      r6, r2                   @ 020A5A2C 0260a0e1
    mov      r5, r3                   @ 020A5A30 0350a0e1
    addne    sp, sp, #4               @ 020A5A34 04d08d12
    movne    r0, #0                   @ 020A5A38 0000a013
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 020A5A3C f881bd18
    ldr      r0, [pc, #0x34]          @ 020A5A40 34009fe5 | func pointer
    ldr      r1, [pc, #0x34]          @ 020A5A44 34109fe5 | func pointer
    mov      r2, #0x200               @ 020A5A48 022ca0e3
    bl       cache_mpu_02079040       @ 020A5A4C 7b4dffeb
    ldr      r2, [r0, #0x14]          @ 020A5A50 142090e5
    mov      r1, r8                   @ 020A5A54 0810a0e1
    str      r2, [r4]                 @ 020A5A58 002084e5
    mov      r2, r7                   @ 020A5A5C 0720a0e1
    mov      r3, r6                   @ 020A5A60 0630a0e1
    str      r5, [sp]                 @ 020A5A64 00508de5
    bl       sub_020A5B2C             @ 020A5A68 2f0000eb
    mov      r0, #1                   @ 020A5A6C 0100a0e3
    add      sp, sp, #4               @ 020A5A70 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020A5A74 f881bde8
    .word    0x02232C04          @ 020A5A78
    .word    0x020A5AFC          @ 020A5A7C | func pointer -> sub_020A5AFC
    .word    0x020A5B0C          @ 020A5A80 | func pointer -> sub_020A5B0C

@ ======================================================================
@ sub_020A5A84  [arm]  addr=0x020A5A84 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5A84:
    .arm
    push     {r3, r4, r5, lr}         @ 020A5A84 38402de9
    ldr      r2, [pc, #0x4c]          @ 020A5A88 4c209fe5
    mov      r5, r0                   @ 020A5A8C 0050a0e1
    ldr      r0, [r2]                 @ 020A5A90 000092e5
    mov      r4, r1                   @ 020A5A94 0140a0e1
    cmp      r0, #0                   @ 020A5A98 000050e3
    moveq    r0, #0                   @ 020A5A9C 0000a003
    popeq    {r3, r4, r5, pc}         @ 020A5AA0 3880bd08
    bl       task_find_by_id          @ 020A5AA4 ac4dffeb
    cmp      r0, #0                   @ 020A5AA8 000050e3
    moveq    r0, #0                   @ 020A5AAC 0000a003
    popeq    {r3, r4, r5, pc}         @ 020A5AB0 3880bd08
    cmp      r5, #0                   @ 020A5AB4 000055e3
    ldrne    r1, [r0, #0x3c]          @ 020A5AB8 3c109015
    asrne    r1, r1, #0xc             @ 020A5ABC 4116a011
    strhne   r1, [r5]                 @ 020A5AC0 b010c511
    cmp      r4, #0                   @ 020A5AC4 000054e3
    ldrne    r0, [r0, #0x40]          @ 020A5AC8 40009015
    asrne    r0, r0, #0xc             @ 020A5ACC 4006a011
    strhne   r0, [r4]                 @ 020A5AD0 b000c411
    mov      r0, #1                   @ 020A5AD4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A5AD8 3880bde8
    .word    0x02232C04          @ 020A5ADC

@ ======================================================================
@ sub_020A5AE0  [arm]  addr=0x020A5AE0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5AE0:
    .arm
    ldr      r0, [pc, #0x10]          @ 020A5AE0 10009fe5
    ldr      r0, [r0]                 @ 020A5AE4 000090e5
    cmp      r0, #0                   @ 020A5AE8 000050e3
    moveq    r0, #1                   @ 020A5AEC 0100a003
    movne    r0, #0                   @ 020A5AF0 0000a013
    bx       lr                       @ 020A5AF4 1eff2fe1
    .word    0x02232C04          @ 020A5AF8

@ ======================================================================
@ sub_020A5AFC  [arm]  addr=0x020A5AFC size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020A5C00
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A5AFC:
    .arm
    push     {r3, lr}                 @ 020A5AFC 08402de9
    bl       task_get_current         @ 020A5B00 8e4dffeb
    bl       sub_020A5C00             @ 020A5B04 3d0000eb
    pop      {r3, pc}                 @ 020A5B08 0880bde8

@ ======================================================================
@ sub_020A5B0C  [arm]  addr=0x020A5B0C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020A5ED0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A5B0C:
    .arm
    push     {r3, lr}                 @ 020A5B0C 08402de9
    bl       task_get_current         @ 020A5B10 8a4dffeb
    bl       sub_020A5ED0             @ 020A5B14 ed0000eb
    ldr      r0, [pc, #8]             @ 020A5B18 08009fe5
    mov      r1, #0                   @ 020A5B1C 0010a0e3
    str      r1, [r0]                 @ 020A5B20 001080e5
    pop      {r3, pc}                 @ 020A5B24 0880bde8
    .word    0x02232C04          @ 020A5B28

@ ======================================================================
@ sub_020A5B2C  [arm]  addr=0x020A5B2C size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: touch_get_x, touch_get_y, obj_create, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5B2C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020A5B2C f8402de9
    sub      sp, sp, #0x28            @ 020A5B30 28d04de2
    ldrsh    r5, [sp, #0x40]          @ 020A5B34 f054dde1
    lsl      ip, r3, #0xc             @ 020A5B38 03c6a0e1
    mov      r4, #0                   @ 020A5B3C 0040a0e3
    mov      r7, r0                   @ 020A5B40 0070a0e1
    lsl      r3, r5, #0xc             @ 020A5B44 0536a0e1
    sub      r0, r4, #1               @ 020A5B48 010044e2
    mov      r6, r1                   @ 020A5B4C 0160a0e1
    mov      r5, r2                   @ 020A5B50 0250a0e1
    str      r4, [r7, #0x1c]          @ 020A5B54 1c4087e5
    str      ip, [r7, #0x44]          @ 020A5B58 44c087e5
    str      r3, [r7, #0x48]          @ 020A5B5C 483087e5
    str      r0, [r7, #0x20]          @ 020A5B60 200087e5
    bl       touch_get_x              @ 020A5B64 1156ffeb
    lsl      r0, r0, #0xc             @ 020A5B68 0006a0e1
    str      r0, [r7, #0x2c]          @ 020A5B6C 2c0087e5
    bl       touch_get_y              @ 020A5B70 1256ffeb
    lsl      r2, r0, #0xc             @ 020A5B74 0026a0e1
    ldr      r1, [r7, #0x2c]          @ 020A5B78 2c1097e5
    cmp      r6, #0                   @ 020A5B7C 000056e3
    mov      r6, #0                   @ 020A5B80 0060a0e3
    ldr      r0, [pc, #0x70]          @ 020A5B84 70009fe5
    str      r2, [r7, #0x30]          @ 020A5B88 302087e5
    str      r1, [r7, #0x34]          @ 020A5B8C 341087e5
    str      r2, [r7, #0x38]          @ 020A5B90 382087e5
    str      r0, [sp, #4]             @ 020A5B94 04008de5
    str      r2, [sp, #0xc]           @ 020A5B98 0c208de5
    strb     r4, [sp, #0x1c]          @ 020A5B9C 1c40cde5
    strb     r4, [sp, #0x1d]          @ 020A5BA0 1d40cde5
    movne    r4, #1                   @ 020A5BA4 0140a013
    str      r1, [sp, #8]             @ 020A5BA8 08108de5
    add      ip, sp, #4               @ 020A5BAC 04c08de2
    mov      r1, r4                   @ 020A5BB0 0410a0e1
    mov      r2, r5                   @ 020A5BB4 0520a0e1
    mov      r3, r6                   @ 020A5BB8 0630a0e1
    mov      r0, #0xf                 @ 020A5BBC 0f00a0e3
    str      ip, [sp]                 @ 020A5BC0 00c08de5
    bl       obj_create               @ 020A5BC4 787bffeb
    mov      r4, #1                   @ 020A5BC8 0140a0e3
    str      r0, [r7, #0x20]          @ 020A5BCC 200087e5
    mov      r0, r4                   @ 020A5BD0 0400a0e1
    str      r6, [r7, #0x1c]          @ 020A5BD4 1c6087e5
    bl       sub_0208C1D4             @ 020A5BD8 7d99ffeb
    str      r6, [r7, #0x28]          @ 020A5BDC 286087e5
    .thumb
loc_020A5BE0:
    strb     r2, [r6, r7]             @ 020A5BE0 f255
    .hword   0xEBFF              @ 020A5BE2
    .word    0xE587004C          @ 020A5BE4
    .word    0xEBFF55F4          @ 020A5BE8
    .word    0xE5870050          @ 020A5BEC
    .word    0xE1A00004          @ 020A5BF0
    .word    0xE28DD028          @ 020A5BF4
    .word    0xE8BD80F8          @ 020A5BF8
loc_020A5BFC:
    lsls     r1, r4, #1               @ 020A5BFC 6100
    movs     r2, r0                   @ 020A5BFE 0200

@ ======================================================================
@ sub_020A5C00  [thumb]  addr=0x020A5C00 size=0x266  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5C00:
    .thumb
    ands     r0, r7                   @ 020A5C00 3840
    stmdb    sp!, {lr}                @ 020A5C02 2de90040
    b        loc_020A5F4A             @ 020A5C06 a0e1
    .word    0xE594101C          @ 020A5C08
    .word    0xE3510000          @ 020A5C0C
    .word    0x1A000046          @ 020A5C10
    .word    0xEBFF55D1          @ 020A5C14
    .word    0xE3500000          @ 020A5C18
    .word    0x1A000006          @ 020A5C1C
    .word    0xE3A02010          @ 020A5C20
    .word    0xE3A01064          @ 020A5C24
    .word    0xE3A00009          @ 020A5C28
    .word    0xE5842024          @ 020A5C2C
    .word    0xE584101C          @ 020A5C30
    .word    0xEBFF9966          @ 020A5C34
    .word    0xEA000096          @ 020A5C38
    .word    0xEBFF55DB          @ 020A5C3C
    .word    0xE5942034          @ 020A5C40
    .word    0xE3A05A02          @ 020A5C44
    .word    0xE1A01005          @ 020A5C48
    .word    0xE0820600          @ 020A5C4C
    .word    0xEBFD6D64          @ 020A5C50
    .word    0xE2451A03          @ 020A5C54
    .word    0xE0000001          @ 020A5C58
    .word    0xE5840034          @ 020A5C5C
    .word    0xEBFF55D6          @ 020A5C60
    .word    0xE5942038          @ 020A5C64
    .word    0xE1A01005          @ 020A5C68
    .word    0xE0820600          @ 020A5C6C
    .word    0xEBFD6D5C          @ 020A5C70
    .word    0xE2451A03          @ 020A5C74
    .word    0xE0005001          @ 020A5C78
    .word    0xE5845038          @ 020A5C7C
    .word    0xE5942044          @ 020A5C80
    .word    0xE594102C          @ 020A5C84
    .word    0xE5940034          @ 020A5C88
    .word    0xE0821001          @ 020A5C8C
    .word    0xE0411000          @ 020A5C90
    .word    0xE584103C          @ 020A5C94
    .word    0xE1A01640          @ 020A5C98
    .word    0xE5943048          @ 020A5C9C
    .word    0xE5942030          @ 020A5CA0
    .word    0xE5940020          @ 020A5CA4
    .word    0xE0832002          @ 020A5CA8
    .word    0xE0422005          @ 020A5CAC
    .word    0xE5842040          @ 020A5CB0
    .word    0xE1A02645          @ 020A5CB4
    .word    0xEBFF7C69          @ 020A5CB8
    .word    0xEBFF55BB          @ 020A5CBC
    .word    0xE594104C          @ 020A5CC0
    .word    0xE0405001          @ 020A5CC4
    .word    0xEBFF55BC          @ 020A5CC8
    .word    0xE5941050          @ 020A5CCC
    .word    0xE0401001          @ 020A5CD0
    .word    0xE0000191          @ 020A5CD4
    .word    0xE0210595          @ 020A5CD8
    .word    0xE3510000          @ 020A5CDC
    .word    0xDA000001          @ 020A5CE0
    .word    0xE3510004          @ 020A5CE4
    .word    0xB3A01004          @ 020A5CE8
    .word    0xE5940028          @ 020A5CEC
    .word    0xE0800001          @ 020A5CF0
    .word    0xE5840028          @ 020A5CF4
    .word    0xE3500080          @ 020A5CF8
    .word    0xDA000006          @ 020A5CFC
    .word    0xE3A05002          @ 020A5D00
    .word    0xE1A00005          @ 020A5D04
    .word    0xEBFF9973          @ 020A5D08
    .word    0xE1A00005          @ 020A5D0C
    .word    0xEBFF992F          @ 020A5D10
    .word    0xE3A00000          @ 020A5D14
    .word    0xE5840028          @ 020A5D18
    .word    0xEBFF55A3          @ 020A5D1C
    .word    0xE584004C          @ 020A5D20
    .word    0xEBFF55A5          @ 020A5D24
    .hword   0x0050              @ 020A5D28
loc_020A5D2A:
    b        loc_020A5836             @ 020A5D2A 84e5
    .word    0xEA000059          @ 020A5D2C
    .word    0xE3510064          @ 020A5D30
    .word    0x1A00004E          @ 020A5D34
    .word    0xE3E0107F          @ 020A5D38
    .word    0xE5940020          @ 020A5D3C
    .word    0xE2812020          @ 020A5D40
    .word    0xEBFF7C46          @ 020A5D44
    .word    0xE594C044          @ 020A5D48
    .word    0xE594503C          @ 020A5D4C
    .word    0xE59F0174          @ 020A5D50
    .word    0xE045E00C          @ 020A5D54
    .hword   0x0000              @ 020A5D58
loc_020A5D5A:
    b        loc_020A641A             @ 020A5D5A 5ee3
    .word    0xD26EE000          @ 020A5D5C
    .word    0xE082309E          @ 020A5D60
    .word    0xE1A01FCE          @ 020A5D64
    .word    0xE0222091          @ 020A5D68
    .word    0xE2933B02          @ 020A5D6C
    .word    0xE2A20000          @ 020A5D70
    .word    0xE1A01623          @ 020A5D74
    .word    0xE1811A00          @ 020A5D78
    .word    0xE3A00B02          @ 020A5D7C
    .word    0xE3510B02          @ 020A5D80
    .word    0xD1A01000          @ 020A5D84
    .word    0xE04C0005          @ 020A5D88
    .word    0xE3500000          @ 020A5D8C
    .word    0xDA000003          @ 020A5D90
    .word    0xE0811005          @ 020A5D94
    .word    0xE151000C          @ 020A5D98
    .word    0xA1A0100C          @ 020A5D9C
    .word    0xEA000005          @ 020A5DA0
    .word    0xAA000003          @ 020A5DA4
    .word    0xE0451001          @ 020A5DA8
    .word    0xE151000C          @ 020A5DAC
    .word    0xD1A0100C          @ 020A5DB0
    .word    0xEA000000          @ 020A5DB4
    .word    0xE1A0100C          @ 020A5DB8
    .word    0xE594C048          @ 020A5DBC
    .word    0xE5945040          @ 020A5DC0
    .word    0xE59F0100          @ 020A5DC4
    .word    0xE045E00C          @ 020A5DC8
    .word    0xE35E0000          @ 020A5DCC
    .word    0xD26EE000          @ 020A5DD0
    .word    0xE082309E          @ 020A5DD4
    .word    0xE584103C          @ 020A5DD8
    .word    0xE1A01FCE          @ 020A5DDC
    .word    0xE2933B02          @ 020A5DE0
    .word    0xE0222091          @ 020A5DE4
    .word    0xE2A20000          @ 020A5DE8
    .word    0xE1A03623          @ 020A5DEC
    .word    0xE1833A00          @ 020A5DF0
    .word    0xE3A00B02          @ 020A5DF4
    .word    0xE3530B02          @ 020A5DF8
    .word    0xD1A03000          @ 020A5DFC
    .word    0xE04C0005          @ 020A5E00
    .word    0xE3500000          @ 020A5E04
    .word    0xDA000003          @ 020A5E08
    .word    0xE0833005          @ 020A5E0C
    .word    0xE153000C          @ 020A5E10
    .word    0xA1A0300C          @ 020A5E14
    .word    0xEA000005          @ 020A5E18
    .word    0xAA000003          @ 020A5E1C
    .word    0xE0453003          @ 020A5E20
    .word    0xE153000C          @ 020A5E24
    .word    0xD1A0300C          @ 020A5E28
    .word    0xEA000000          @ 020A5E2C
    .word    0xE1A0300C          @ 020A5E30
    .word    0xE594103C          @ 020A5E34
    .word    0xE5940044          @ 020A5E38
    .word    0xE5942024          @ 020A5E3C
    .word    0xE1510000          @ 020A5E40
    .word    0x05940048          @ 020A5E44
    .word    0xE2422001          @ 020A5E48
    .word    0xE5843040          @ 020A5E4C
    .word    0xE5842024          @ 020A5E50
    .word    0x01530000          @ 020A5E54
    .word    0x1A00000E          @ 020A5E58
    .word    0xE3520002          @ 020A5E5C
    .word    0xB3A00002          @ 020A5E60
    .hword   0x0024              @ 020A5E64

@ ======================================================================
@ thunk_020A5E66  [thumb]  addr=0x020A5E66 size=0x6A  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A5E66:
    .thumb
    push     {r2, r7, lr}             @ 020A5E66 84b5
    lsls     r0, r1, #3               @ 020A5E68 c800
    b        loc_020A65AE             @ 020A5E6A a0e3
    .word    0xE584001C          @ 020A5E6C
    .word    0xEA000008          @ 020A5E70
    .word    0xE35100C8          @ 020A5E74
    .word    0x1A000006          @ 020A5E78
    .word    0xE5941024          @ 020A5E7C
    .word    0xE2511001          @ 020A5E80
    .word    0xE5841024          @ 020A5E84
    .word    0x5A000002          @ 020A5E88
    .word    0xEBFF4CA1          @ 020A5E8C
    .word    0xE3A00001          @ 020A5E90
    .word    0xE8BD8038          @ 020A5E94
    .word    0xE5940020          @ 020A5E98
    .word    0xEBFF7C29          @ 020A5E9C
    .word    0xE3500000          @ 020A5EA0
    .word    0x1A000006          @ 020A5EA4
    .word    0xE5940020          @ 020A5EA8
    .word    0xEBFF7C89          @ 020A5EAC
    .word    0xE3100040          @ 020A5EB0
    .word    0x0A000002          @ 020A5EB4
    .word    0xE5940020          @ 020A5EB8
    .word    0xE3A01001          @ 020A5EBC
    .word    0xEBFF7C0E          @ 020A5EC0
    .word    0xE3A00001          @ 020A5EC4
    .word    0xE8BD8038          @ 020A5EC8
    .word    0x00000333          @ 020A5ECC

@ ======================================================================
@ sub_020A5ED0  [arm]  addr=0x020A5ED0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5ED0:
    .arm
    push     {r3, r4, r5, lr}         @ 020A5ED0 38402de9
    mov      r5, r0                   @ 020A5ED4 0050a0e1
    ldr      r0, [r5, #0x20]          @ 020A5ED8 200095e5
    mvn      r4, #0                   @ 020A5EDC 0040e0e3
    cmp      r0, r4                   @ 020A5EE0 040050e1
    beq      loc_020A5EF0             @ 020A5EE4 0100000a
    bl       obj_destroy              @ 020A5EE8 ad7bffeb
    str      r4, [r5, #0x20]          @ 020A5EEC 204085e5
loc_020A5EF0:
    mov      r0, #1                   @ 020A5EF0 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A5EF4 3880bde8

@ ======================================================================
@ sub_020A5EF8  [arm]  addr=0x020A5EF8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5EF8:
    .arm
    ldr      r0, [pc, #0xc]           @ 020A5EF8 0c009fe5
    ldr      ip, [pc, #0xc]           @ 020A5EFC 0cc09fe5 | func pointer
    mov      r1, #0                   @ 020A5F00 0010a0e3
    mov      r2, #0x60                @ 020A5F04 6020a0e3
    bx       ip                       @ 020A5F08 1cff2fe1
    .word    0x02232C08          @ 020A5F0C
    .word    0x02007F88          @ 020A5F10 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020A5F14  [arm]  addr=0x020A5F14 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5F14:
    .arm
    push     {r3, lr}                 @ 020A5F14 08402de9
    ldr      lr, [pc, #0x68]          @ 020A5F18 68e09fe5
    mov      ip, #0x30                @ 020A5F1C 30c0a0e3
    mla      lr, r0, ip, lr           @ 020A5F20 90ec2ee0
    ldr      ip, [lr, #4]             @ 020A5F24 04c09ee5
    tst      ip, #1                   @ 020A5F28 01001ce3
    movne    r0, #0                   @ 020A5F2C 0000a013
    popne    {r3, pc}                 @ 020A5F30 0880bd18
    str      r0, [lr]                 @ 020A5F34 00008ee5
    lsl      r0, r2, #0xc             @ 020A5F38 0206a0e1
    str      r0, [lr, #0x10]          @ 020A5F3C 10008ee5
    lsl      r2, r3, #0xc             @ 020A5F40 0326a0e1
    str      r2, [lr, #0x14]          @ 020A5F44 14208ee5
    str      r0, [lr, #8]             @ 020A5F48 08008ee5
    mov      r0, #1                   @ 020A5F4C 0100a0e3
    str      r2, [lr, #0xc]           @ 020A5F50 0c208ee5
    str      r0, [lr, #4]             @ 020A5F54 04008ee5
    str      r1, [lr, #0x20]          @ 020A5F58 20108ee5
    sub      r0, r0, #2               @ 020A5F5C 020040e2
    str      r0, [lr, #0x24]          @ 020A5F60 24008ee5
    mov      r1, #0                   @ 020A5F64 0010a0e3
    strh     r1, [lr, #0x28]          @ 020A5F68 b812cee1
    ldrsh    r0, [sp, #8]             @ 020A5F6C f800dde1
    strh     r1, [lr, #0x2a]          @ 020A5F70 ba12cee1
    ldrsh    r1, [sp, #0xc]           @ 020A5F74 fc10dde1
    strh     r0, [lr, #0x2c]          @ 020A5F78 bc02cee1
    mov      r0, lr                   @ 020A5F7C 0e00a0e1
    strh     r1, [lr, #0x2e]          @ 020A5F80 be12cee1
    pop      {r3, pc}                 @ 020A5F84 0880bde8
    .word    0x02232C08          @ 020A5F88

@ ======================================================================
@ sub_020A5F8C  [arm]  addr=0x020A5F8C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5F8C:
    .arm
    push     {r3, lr}                 @ 020A5F8C 08402de9
    ldr      r1, [r0, #4]             @ 020A5F90 041090e5
    tst      r1, #1                   @ 020A5F94 010011e3
    moveq    r0, #0                   @ 020A5F98 0000a003
    popeq    {r3, pc}                 @ 020A5F9C 0880bd08
    mov      r1, #0                   @ 020A5FA0 0010a0e3
    mov      r2, #0x30                @ 020A5FA4 3020a0e3
    bl       mi_cpu_fill8             @ 020A5FA8 f687fdeb
    mov      r0, #1                   @ 020A5FAC 0100a0e3
    pop      {r3, pc}                 @ 020A5FB0 0880bde8

@ ======================================================================
@ sub_020A5FB4  [arm]  addr=0x020A5FB4 size=0x48  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A5FB4:
    .arm
    str      r1, [r0, #0x24]          @ 020A5FB4 241080e5
    cmp      r1, #0                   @ 020A5FB8 000051e3
    bxge     lr                       @ 020A5FBC 1eff2fa1
    ldrsh    r3, [r0, #0x28]          @ 020A5FC0 f832d0e1
    cmp      r3, #0                   @ 020A5FC4 000053e3
    ldrne    r2, [r0, #8]             @ 020A5FC8 08209015
    movne    r1, #0                   @ 020A5FCC 0010a013
    addne    r2, r2, r3, lsl #12      @ 020A5FD0 03268210
    ldrsh    r3, [r0, #0x2a]          @ 020A5FD4 fa32d0e1
    strne    r2, [r0, #8]             @ 020A5FD8 08208015
    strhne   r1, [r0, #0x28]          @ 020A5FDC b812c011
    cmp      r3, #0                   @ 020A5FE0 000053e3
    ldrne    r2, [r0, #0xc]           @ 020A5FE4 0c209015
    movne    r1, #0                   @ 020A5FE8 0010a013
    addne    r2, r2, r3, lsl #12      @ 020A5FEC 03268210
    strne    r2, [r0, #0xc]           @ 020A5FF0 0c208015
    strhne   r1, [r0, #0x2a]          @ 020A5FF4 ba12c011
    bx       lr                       @ 020A5FF8 1eff2fe1

@ ======================================================================
@ sub_020A5FFC  [arm]  addr=0x020A5FFC size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A5FFC:
    .arm
    cmp      r0, #0                   @ 020A5FFC 000050e3
    moveq    r0, #0                   @ 020A6000 0000a003
    bxeq     lr                       @ 020A6004 1eff2f01
    cmp      r1, #0                   @ 020A6008 000051e3
    ldrne    r3, [r0, #8]             @ 020A600C 08309015
    asrne    r3, r3, #0xc             @ 020A6010 4336a011
    strne    r3, [r1]                 @ 020A6014 00308115
    cmp      r2, #0                   @ 020A6018 000052e3
    ldrne    r0, [r0, #0xc]           @ 020A601C 0c009015
    asrne    r0, r0, #0xc             @ 020A6020 4006a011
    strne    r0, [r2]                 @ 020A6024 00008215
    mov      r0, #1                   @ 020A6028 0100a0e3
    bx       lr                       @ 020A602C 1eff2fe1

@ ======================================================================
@ sub_020A6030  [arm]  addr=0x020A6030 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6030:
    .arm
    lsl      r3, r1, #0xc             @ 020A6030 0136a0e1
    lsl      r1, r2, #0xc             @ 020A6034 0216a0e1
    mvn      r2, #0                   @ 020A6038 0020e0e3
    str      r2, [r0, #0x24]          @ 020A603C 242080e5
    str      r3, [r0, #0x10]          @ 020A6040 103080e5
    str      r1, [r0, #0x14]          @ 020A6044 141080e5
    str      r3, [r0, #8]             @ 020A6048 083080e5
    str      r1, [r0, #0xc]           @ 020A604C 0c1080e5
    mov      r0, #1                   @ 020A6050 0100a0e3
    bx       lr                       @ 020A6054 1eff2fe1

@ ======================================================================
@ sub_020A6058  [arm]  addr=0x020A6058 size=0x6E  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A5FB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6058:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020A6058 f0402de9
    sub      sp, sp, #0xc             @ 020A605C 0cd04de2
    mov      r6, r1                   @ 020A6060 0160a0e1
    mov      r7, r0                   @ 020A6064 0070a0e1
    mvn      r1, #0                   @ 020A6068 0010e0e3
    mov      r5, r2                   @ 020A606C 0250a0e1
    mov      r4, r3                   @ 020A6070 0340a0e1
    bl       sub_020A5FB4             @ 020A6074 ceffffeb
    ldrsh    r1, [r7, #0x2c]          @ 020A6078 fc12d7e1
    ldrsh    r2, [r7, #0x2e]          @ 020A607C fe22d7e1
    ldr      r0, [r7, #8]             @ 020A6080 080097e5
    sub      r1, r1, #0x100           @ 020A6084 011c41e2
    sub      r2, r2, #0xc0            @ 020A6088 c02042e2
    cmp      r0, r1, lsl #12          @ 020A608C 010650e1
    lsl      r1, r1, #0xc             @ 020A6090 0116a0e1
    lsl      r2, r2, #0xc             @ 020A6094 0226a0e1
    strgt    r1, [r7, #8]             @ 020A6098 081087c5
    bgt      loc_020A60AC             @ 020A609C 020000ca
    cmp      r0, #0                   @ 020A60A0 000050e3
    movlt    r0, #0                   @ 020A60A4 0000a0b3
    strlt    r0, [r7, #8]             @ 020A60A8 080087b5
    .thumb
loc_020A60AC:
    movs     r4, r1                   @ 020A60AC 0c00
    b        loc_020A5BE0             @ 020A60AE 97e5
    .word    0xE1500002          @ 020A60B0
    .word    0xC587200C          @ 020A60B4
    .word    0xCA000002          @ 020A60B8
    .word    0xE3500000          @ 020A60BC
    .word    0xB3A00000          @ 020A60C0
    .hword   0x000C              @ 020A60C4

@ ======================================================================
@ thunk_020A60C6  [thumb]  addr=0x020A60C6 size=0xDE  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A60C6:
    .thumb
    push     {r0, r1, r2, r7, lr}     @ 020A60C6 87b5
    movs     r0, r1                   @ 020A60C8 0800
    b        loc_020A5BFC             @ 020A60CA 97e5
    .word    0xE1A03606          @ 020A60CC
    .word    0xE1500606          @ 020A60D0
    .word    0x0597000C          @ 020A60D4
    .word    0x01500605          @ 020A60D8
    .word    0x028DD00C          @ 020A60DC
    .word    0x03A00001          @ 020A60E0
    .word    0x08BD80F0          @ 020A60E4
    .word    0xE1A02605          @ 020A60E8
    .word    0xE3540000          @ 020A60EC
    .word    0xE5873010          @ 020A60F0
    .word    0xE5872014          @ 020A60F4
    .word    0xD5874018          @ 020A60F8
    .word    0xD587401C          @ 020A60FC
    .word    0xDA000024          @ 020A6100
    .word    0xE5971008          @ 020A6104
    .word    0xE3A00000          @ 020A6108
    .word    0xE0531001          @ 020A610C
    .word    0xE58D1000          @ 020A6110
    .word    0xE597100C          @ 020A6114
    .word    0xE0421001          @ 020A6118
    .word    0xE58D1004          @ 020A611C
    .word    0xE58D0008          @ 020A6120
    .word    0x03510000          @ 020A6124
    .word    0x028DD00C          @ 020A6128
    .word    0x03A00001          @ 020A612C
    .word    0x08BD80F0          @ 020A6130
    .word    0xE28D0000          @ 020A6134
    .word    0xE1A01000          @ 020A6138
    .word    0xEBFD6CC2          @ 020A613C
    .word    0xE59D0000          @ 020A6140
    .word    0xE59D1004          @ 020A6144
    .word    0xE3500000          @ 020A6148
    .word    0xD2600000          @ 020A614C
    .word    0xE58D0000          @ 020A6150
    .word    0xE3510000          @ 020A6154
    .word    0xD2611000          @ 020A6158
    .word    0xE59D0000          @ 020A615C
    .word    0xE58D1004          @ 020A6160
    .word    0xE0C12490          @ 020A6164
    .word    0xE2922B02          @ 020A6168
    .word    0xE2A10000          @ 020A616C
    .word    0xE1A01622          @ 020A6170
    .word    0xE1811A00          @ 020A6174
    .word    0xE5871018          @ 020A6178
    .word    0xE59D0004          @ 020A617C
    .word    0xE0C12490          @ 020A6180
    .word    0xE2922B02          @ 020A6184
    .word    0xE2A10000          @ 020A6188
    .word    0xE1A01622          @ 020A618C
    .word    0xE1811A00          @ 020A6190
    .word    0xE587101C          @ 020A6194
    .word    0xE3A00001          @ 020A6198
    .word    0xE28DD00C          @ 020A619C
    .word    0xE8BD80F0          @ 020A61A0

@ ======================================================================
@ sub_020A61A4  [arm]  addr=0x020A61A4 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A62DC, sub_020A6344, sub_020A6410
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A61A4:
    .arm
    push     {r4, lr}                 @ 020A61A4 10402de9
    mov      r4, r0                   @ 020A61A8 0040a0e1
    bl       sub_020A62DC             @ 020A61AC 4a0000eb
    mov      r0, r4                   @ 020A61B0 0400a0e1
    bl       sub_020A6344             @ 020A61B4 620000eb
    mov      r0, r4                   @ 020A61B8 0400a0e1
    bl       sub_020A6410             @ 020A61BC 930000eb
    mov      r0, #1                   @ 020A61C0 0100a0e3
    pop      {r4, pc}                 @ 020A61C4 1080bde8

@ ======================================================================
@ sub_020A61C8  [arm]  addr=0x020A61C8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A61C8:
    .arm
    ldr      r2, [r0, #8]             @ 020A61C8 082090e5
    ldr      r1, [r0, #0x10]          @ 020A61CC 101090e5
    cmp      r2, r1                   @ 020A61D0 010052e1
    ldreq    r1, [r0, #0xc]           @ 020A61D4 0c109005
    ldreq    r0, [r0, #0x14]          @ 020A61D8 14009005
    cmpeq    r1, r0                   @ 020A61DC 00005101
    moveq    r0, #0                   @ 020A61E0 0000a003
    movne    r0, #1                   @ 020A61E4 0100a013
    bx       lr                       @ 020A61E8 1eff2fe1

@ ======================================================================
@ sub_020A61EC  [arm]  addr=0x020A61EC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A61EC:
    .arm
    ldr      r2, [r0, #8]             @ 020A61EC 082090e5
    ldr      r1, [r0, #0xc]           @ 020A61F0 0c1090e5
    str      r2, [r0, #0x10]          @ 020A61F4 102080e5
    str      r1, [r0, #0x14]          @ 020A61F8 141080e5
    mov      r0, #1                   @ 020A61FC 0100a0e3
    bx       lr                       @ 020A6200 1eff2fe1

@ ======================================================================
@ sub_020A6204  [arm]  addr=0x020A6204 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A6204:
    .arm
    ldrsh    r1, [r0, #0x28]          @ 020A6204 f812d0e1
    ldr      r0, [r0, #8]             @ 020A6208 080090e5
    add      r0, r1, r0, asr #12      @ 020A620C 400681e0
    lsl      r0, r0, #0x10            @ 020A6210 0008a0e1
    asr      r0, r0, #0x10            @ 020A6214 4008a0e1
    bx       lr                       @ 020A6218 1eff2fe1

@ ======================================================================
@ sub_020A621C  [arm]  addr=0x020A621C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A621C:
    .arm
    ldrsh    r1, [r0, #0x2a]          @ 020A621C fa12d0e1
    ldr      r0, [r0, #0xc]           @ 020A6220 0c0090e5
    add      r0, r1, r0, asr #12      @ 020A6224 400681e0
    lsl      r0, r0, #0x10            @ 020A6228 0008a0e1
    asr      r0, r0, #0x10            @ 020A622C 4008a0e1
    bx       lr                       @ 020A6230 1eff2fe1

@ ======================================================================
@ sub_020A6234  [arm]  addr=0x020A6234 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6234:
    .arm
    ldr      r2, [r0, #8]             @ 020A6234 082090e5
    str      r2, [r1]                 @ 020A6238 002081e5
    ldr      r2, [r0, #0xc]           @ 020A623C 0c2090e5
    str      r2, [r1, #4]             @ 020A6240 042081e5
    ldr      r2, [r0, #0x24]          @ 020A6244 242090e5
    str      r2, [r1, #8]             @ 020A6248 082081e5
    ldrsh    r2, [r0, #0x28]          @ 020A624C f822d0e1
    strh     r2, [r1, #0xc]           @ 020A6250 bc20c1e1
    ldrsh    r2, [r0, #0x2a]          @ 020A6254 fa22d0e1
    mov      r0, #1                   @ 020A6258 0100a0e3
    strh     r2, [r1, #0xe]           @ 020A625C be20c1e1
    bx       lr                       @ 020A6260 1eff2fe1

@ ======================================================================
@ sub_020A6264  [arm]  addr=0x020A6264 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6264:
    .arm
    push     {r3, r4, r5, lr}         @ 020A6264 38402de9
    ldr      r4, [pc, #0x68]          @ 020A6268 68409fe5
    mov      ip, #0x30                @ 020A626C 30c0a0e3
    mla      r5, r0, ip, r4           @ 020A6270 904c25e0
    ldr      r4, [r5, #4]             @ 020A6274 044095e5
    tst      r4, #1                   @ 020A6278 010014e3
    movne    r0, #0                   @ 020A627C 0000a013
    popne    {r3, r4, r5, pc}         @ 020A6280 3880bd18
    str      r0, [r5]                 @ 020A6284 000085e5
    ldr      r4, [r2]                 @ 020A6288 004092e5
    mov      r0, #1                   @ 020A628C 0100a0e3
    str      r4, [r5, #0x10]          @ 020A6290 104085e5
    ldr      lr, [r2, #4]             @ 020A6294 04e092e5
    ldrsh    ip, [sp, #0x10]          @ 020A6298 f0c1dde1
    str      lr, [r5, #0x14]          @ 020A629C 14e085e5
    str      r4, [r5, #8]             @ 020A62A0 084085e5
    str      lr, [r5, #0xc]           @ 020A62A4 0ce085e5
    str      r0, [r5, #4]             @ 020A62A8 040085e5
    str      r1, [r5, #0x20]          @ 020A62AC 201085e5
    ldr      r1, [r2, #8]             @ 020A62B0 081092e5
    mov      r0, r5                   @ 020A62B4 0500a0e1
    str      r1, [r5, #0x24]          @ 020A62B8 241085e5
    ldrsh    r1, [r2, #0xc]           @ 020A62BC fc10d2e1
    strh     r1, [r5, #0x28]          @ 020A62C0 b812c5e1
    ldrsh    r1, [r2, #0xe]           @ 020A62C4 fe10d2e1
    strh     r1, [r5, #0x2a]          @ 020A62C8 ba12c5e1
    strh     r3, [r5, #0x2c]          @ 020A62CC bc32c5e1
    strh     ip, [r5, #0x2e]          @ 020A62D0 bec2c5e1
    pop      {r3, r4, r5, pc}         @ 020A62D4 3880bde8
    .word    0x02232C08          @ 020A62D8

@ ======================================================================
@ sub_020A62DC  [arm]  addr=0x020A62DC size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A62DC:
    .arm
    push     {r4, lr}                 @ 020A62DC 10402de9
    mov      r4, r0                   @ 020A62E0 0040a0e1
    ldr      r0, [r4, #0x20]          @ 020A62E4 200094e5
    mov      r3, #0                   @ 020A62E8 0030a0e3
    cmp      r0, #0                   @ 020A62EC 000050e3
    ldrne    r1, [r4, #0x24]          @ 020A62F0 24109415
    subne    r2, r3, #1               @ 020A62F4 01204312
    cmpne    r1, r2                   @ 020A62F8 02005111
    beq      loc_020A6308             @ 020A62FC 0100000a
    bl       sub_020A6920             @ 020A6300 860100eb
    mov      r3, r0                   @ 020A6304 0030a0e1
loc_020A6308:
    cmp      r3, #0                   @ 020A6308 000053e3
    ldreq    r0, [r4, #4]             @ 020A630C 04009405
    biceq    r0, r0, #2               @ 020A6310 0200c003
    beq      loc_020A6338             @ 020A6314 0700000a
    ldr      r1, [r3, #0x28]          @ 020A6318 281093e5
    ldr      r0, [r4, #4]             @ 020A631C 040094e5
    sub      r1, r1, #0x80000         @ 020A6320 021741e2
    str      r1, [r4, #0x10]          @ 020A6324 101084e5
    ldr      r1, [r3, #0x2c]          @ 020A6328 2c1093e5
    orr      r0, r0, #2               @ 020A632C 020080e3
    sub      r1, r1, #0x60000         @ 020A6330 061841e2
    str      r1, [r4, #0x14]          @ 020A6334 141084e5
loc_020A6338:
    str      r0, [r4, #4]             @ 020A6338 040084e5
    mov      r0, #1                   @ 020A633C 0100a0e3
    pop      {r4, pc}                 @ 020A6340 1080bde8

@ ======================================================================
@ sub_020A6344  [arm]  addr=0x020A6344 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6344:
    .arm
    ldr      r3, [r0, #8]             @ 020A6344 083090e5
    ldr      ip, [r0, #0x10]          @ 020A6348 10c090e5
    cmp      ip, r3                   @ 020A634C 03005ce1
    ldreq    r2, [r0, #0x14]          @ 020A6350 14209005
    ldreq    r1, [r0, #0xc]           @ 020A6354 0c109005
    cmpeq    r2, r1                   @ 020A6358 01005201
    moveq    r0, #1                   @ 020A635C 0100a003
    bxeq     lr                       @ 020A6360 1eff2f01
    ldr      r1, [r0, #4]             @ 020A6364 041090e5
    tst      r1, #2                   @ 020A6368 020011e3
    beq      loc_020A6408             @ 020A636C 2500000a
    subs     r2, ip, r3               @ 020A6370 03205ce0
    beq      loc_020A63B8             @ 020A6374 0f00000a
    cmp      r2, #0                   @ 020A6378 000052e3
    ldrshgt  r1, [r0, #0x28]          @ 020A637C f812d0c1
    addgt    r1, r1, #1               @ 020A6380 011081c2
    strhgt   r1, [r0, #0x28]          @ 020A6384 b812c0c1
    cmp      r2, #0                   @ 020A6388 000052e3
    ldrshlt  r1, [r0, #0x28]          @ 020A638C f812d0b1
    sublt    r1, r1, #1               @ 020A6390 011041b2
    strhlt   r1, [r0, #0x28]          @ 020A6394 b812c0b1
    ldrsh    r2, [r0, #0x28]          @ 020A6398 f822d0e1
    cmp      r2, #0x1e                @ 020A639C 1e0052e3
    movgt    r1, #0x1e                @ 020A63A0 1e10a0c3
    strhgt   r1, [r0, #0x28]          @ 020A63A4 b812c0c1
    bgt      loc_020A63B8             @ 020A63A8 020000ca
    mvn      r1, #0x1d                @ 020A63AC 1d10e0e3
    cmp      r2, r1                   @ 020A63B0 010052e1
    strhlt   r1, [r0, #0x28]          @ 020A63B4 b812c0b1
loc_020A63B8:
    ldr      r2, [r0, #0x14]          @ 020A63B8 142090e5
    ldr      r1, [r0, #0xc]           @ 020A63BC 0c1090e5
    subs     r2, r2, r1               @ 020A63C0 012052e0
    beq      loc_020A6408             @ 020A63C4 0f00000a
    cmp      r2, #0                   @ 020A63C8 000052e3
    ldrshgt  r1, [r0, #0x2a]          @ 020A63CC fa12d0c1
    addgt    r1, r1, #1               @ 020A63D0 011081c2
    strhgt   r1, [r0, #0x2a]          @ 020A63D4 ba12c0c1
    cmp      r2, #0                   @ 020A63D8 000052e3
    ldrshlt  r1, [r0, #0x2a]          @ 020A63DC fa12d0b1
    sublt    r1, r1, #1               @ 020A63E0 011041b2
    strhlt   r1, [r0, #0x2a]          @ 020A63E4 ba12c0b1
    ldrsh    r2, [r0, #0x2a]          @ 020A63E8 fa22d0e1
    cmp      r2, #0                   @ 020A63EC 000052e3
    movgt    r1, #0                   @ 020A63F0 0010a0c3
    strhgt   r1, [r0, #0x2a]          @ 020A63F4 ba12c0c1
    bgt      loc_020A6408             @ 020A63F8 020000ca
    mvn      r1, #0xe                 @ 020A63FC 0e10e0e3
    cmp      r2, r1                   @ 020A6400 010052e1
    strhlt   r1, [r0, #0x2a]          @ 020A6404 ba12c0b1
loc_020A6408:
    mov      r0, #1                   @ 020A6408 0100a0e3
    bx       lr                       @ 020A640C 1eff2fe1

@ ======================================================================
@ sub_020A6410  [arm]  addr=0x020A6410 size=0xFC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079BE8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6410:
    .arm
    push     {r3, r4, r5, lr}         @ 020A6410 38402de9
    mov      r4, r0                   @ 020A6414 0040a0e1
    ldr      r1, [r4, #0x10]          @ 020A6418 101094e5
    ldr      r0, [r4, #8]             @ 020A641C 080094e5
    cmp      r0, r1                   @ 020A6420 010050e1
    ldreq    r3, [r4, #0xc]           @ 020A6424 0c309405
    ldreq    r2, [r4, #0x14]          @ 020A6428 14209405
    cmpeq    r3, r2                   @ 020A642C 02005301
    moveq    r0, #0                   @ 020A6430 0000a003
    streq    r0, [r4, #0x18]          @ 020A6434 18008405
    streq    r0, [r4, #0x1c]          @ 020A6438 1c008405
    moveq    r0, #1                   @ 020A643C 0100a003
    popeq    {r3, r4, r5, pc}         @ 020A6440 3880bd08
    ldr      r2, [r4, #0x18]          @ 020A6444 182094e5
    bl       sub_02079BE8             @ 020A6448 e64dffeb
    mov      r5, r0                   @ 020A644C 0050a0e1
    ldr      r0, [r4, #0xc]           @ 020A6450 0c0094e5
    ldr      r1, [r4, #0x14]          @ 020A6454 141094e5
    ldr      r2, [r4, #0x1c]          @ 020A6458 1c2094e5
    bl       sub_02079BE8             @ 020A645C e14dffeb
    ldr      r1, [r4, #0x10]          @ 020A6460 101094e5
    str      r0, [r4, #0xc]           @ 020A6464 0c0084e5
    cmp      r5, r1                   @ 020A6468 010055e1
    ldreq    r1, [r4, #0x14]          @ 020A646C 14109405
    str      r5, [r4, #8]             @ 020A6470 085084e5
    cmpeq    r0, r1                   @ 020A6474 01005001
    moveq    r1, #1                   @ 020A6478 0110a003
    movne    r1, #0                   @ 020A647C 0010a013
    cmp      r1, #0                   @ 020A6480 000051e3
    movne    r0, #0                   @ 020A6484 0000a013
    strne    r0, [r4, #0x18]          @ 020A6488 18008415
    strne    r0, [r4, #0x1c]          @ 020A648C 1c008415
    mov      r0, r1                   @ 020A6490 0100a0e1
    pop      {r3, r4, r5, pc}         @ 020A6494 3880bde8
    .word    0xE3500008          @ 020A6498
    .word    0x23E00000          @ 020A649C
    .word    0x212FFF1E          @ 020A64A0
    .word    0xE3110001          @ 020A64A4
    .word    0x12800009          @ 020A64A8
    .word    0x02800001          @ 020A64AC
    .word    0xE12FFF1E          @ 020A64B0
    .word    0xE3510008          @ 020A64B4
    .word    0x23A00000          @ 020A64B8
    .word    0x212FFF1E          @ 020A64BC
    .word    0xE3500000          @ 020A64C0
    .word    0x03A00000          @ 020A64C4
    .word    0x012FFF1E          @ 020A64C8
    .word    0xE3500001          @ 020A64CC
    .word    0x02810001          @ 020A64D0
    .word    0x012FFF1E          @ 020A64D4
    .word    0xE3500002          @ 020A64D8
    .word    0x02810009          @ 020A64DC
    .word    0x012FFF1E          @ 020A64E0
    .word    0xE3500003          @ 020A64E4
    .word    0x02810011          @ 020A64E8
    .hword   0xFF1E              @ 020A64EC
    .thumb
loc_020A64EE:
    lsls     r7, r5, #4               @ 020A64EE 2f01
    movs     r4, r0                   @ 020A64F0 0400
    b        loc_020A6B96             @ 020A64F2 50e3
    .hword   0x0019              @ 020A64F4
loc_020A64F6:
    lsls     r1, r0, #0xa             @ 020A64F6 8102
    vrhadd.u16 d0, d14, d31             @ 020A64F8 1eff2f01
    movs     r5, r0                   @ 020A64FC 0500
    b        loc_020A6BA2             @ 020A64FE 50e3
    .word    0x03A00021          @ 020A6500
    .word    0x13A00000          @ 020A6504
    .word    0xE12FFF1E          @ 020A6508

@ ======================================================================
@ sub_020A650C  [arm]  addr=0x020A650C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A652C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A650C:
    .arm
    cmp      r0, #0                   @ 020A650C 000050e3
    moveq    r0, #4                   @ 020A6510 0400a003
    bxeq     lr                       @ 020A6514 1eff2f01
    cmp      r0, #1                   @ 020A6518 010050e3
    blt      sub_020A652C             @ 020A651C 020000ba
    cmp      r0, #8                   @ 020A6520 080050e3
    suble    r0, r0, #1               @ 020A6524 010040d2
    bxle     lr                       @ 020A6528 1eff2fd1

@ ======================================================================
@ sub_020A652C  [arm]  addr=0x020A652C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6540
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A652C:
    .arm
    cmp      r0, #9                   @ 020A652C 090050e3
    blt      sub_020A6540             @ 020A6530 020000ba
    cmp      r0, #0x10                @ 020A6534 100050e3
    suble    r0, r0, #9               @ 020A6538 090040d2
    bxle     lr                       @ 020A653C 1eff2fd1

@ ======================================================================
@ sub_020A6540  [arm]  addr=0x020A6540 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6554
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6540:
    .arm
    cmp      r0, #0x11                @ 020A6540 110050e3
    blt      sub_020A6554             @ 020A6544 020000ba
    cmp      r0, #0x18                @ 020A6548 180050e3
    suble    r0, r0, #0x11            @ 020A654C 110040d2
    bxle     lr                       @ 020A6550 1eff2fd1

@ ======================================================================
@ sub_020A6554  [arm]  addr=0x020A6554 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6568
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6554:
    .arm
    cmp      r0, #0x19                @ 020A6554 190050e3
    blt      sub_020A6568             @ 020A6558 020000ba
    cmp      r0, #0x20                @ 020A655C 200050e3
    suble    r0, r0, #0x19            @ 020A6560 190040d2
    bxle     lr                       @ 020A6564 1eff2fd1

@ ======================================================================
@ sub_020A6568  [arm]  addr=0x020A6568 size=0x7C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6568:
    .arm
    cmp      r0, #0x21                @ 020A6568 210050e3
    moveq    r0, #4                   @ 020A656C 0400a003
    mvnne    r0, #0                   @ 020A6570 0000e013
    bx       lr                       @ 020A6574 1eff2fe1
    .word    0xE3500000          @ 020A6578
    .word    0x03A00000          @ 020A657C
    .word    0x012FFF1E          @ 020A6580
    .word    0xE3500001          @ 020A6584
    .word    0xBA000002          @ 020A6588
    .word    0xE3500008          @ 020A658C
    .word    0xD3A00001          @ 020A6590
    .hword   0xFF1E              @ 020A6594
    .thumb
loc_020A6596:
    bne      loc_020A65F8             @ 020A6596 2fd1
    movs     r1, r1                   @ 020A6598 0900
    b        loc_020A6C3E             @ 020A659A 50e3
    .word    0xBA000002          @ 020A659C
    .word    0xE3500010          @ 020A65A0
    .word    0xD3A00002          @ 020A65A4
    .word    0xD12FFF1E          @ 020A65A8
    .hword   0x0011              @ 020A65AC
loc_020A65AE:
    b        loc_020A6C52             @ 020A65AE 50e3
    .hword   0x0002              @ 020A65B0
loc_020A65B2:
    rev      r0, r0                   @ 020A65B2 00ba
    movs     r0, r3                   @ 020A65B4 1800
    b        loc_020A6C5A             @ 020A65B6 50e3
    .word    0xD3A00003          @ 020A65B8
    .word    0xD12FFF1E          @ 020A65BC
    .word    0xE3500019          @ 020A65C0
    .word    0xBA000002          @ 020A65C4
    .word    0xE3500020          @ 020A65C8
    .word    0xD3A00004          @ 020A65CC
    .word    0xD12FFF1E          @ 020A65D0
    .word    0xE3500021          @ 020A65D4
    .word    0x03A00005          @ 020A65D8
    .word    0x13E00000          @ 020A65DC
    .word    0xE12FFF1E          @ 020A65E0

@ ======================================================================
@ sub_020A65E4  [arm]  addr=0x020A65E4 size=0x68  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A65E4:
    .arm
    push     {r4, lr}                 @ 020A65E4 10402de9
    sub      sp, sp, #0x10            @ 020A65E8 10d04de2
    ldr      r4, [pc, #0x54]          @ 020A65EC 54409fe5 | ptr 0x02121F54
    add      lr, sp, #0               @ 020A65F0 00e08de2
    mov      ip, #8                   @ 020A65F4 08c0a0e3
    .thumb
loc_020A65F8:
    movs     r0, #1                   @ 020A65F8 0120
    b        loc_020A61A6             @ 020A65FA d4e5
    .word    0xE4D43002          @ 020A65FC
    .word    0xE25CC001          @ 020A6600
    .word    0xE5CE2001          @ 020A6604
    .word    0xE4CE3002          @ 020A6608
    .word    0x1AFFFFF9          @ 020A660C
    .word    0xE1A0C080          @ 020A6610
    .word    0xE28D2000          @ 020A6614
    .word    0xE19230DC          @ 020A6618
    .word    0xE28D0001          @ 020A661C
    .word    0xE19020DC          @ 020A6620
    .word    0xE3A00000          @ 020A6624
    .word    0xE1A03603          @ 020A6628
    .word    0xE1A02602          @ 020A662C
    .word    0xE5810008          @ 020A6630
    .word    0xE5813000          @ 020A6634
    .word    0xE5812004          @ 020A6638
    .word    0xE3A00001          @ 020A663C
    .word    0xE28DD010          @ 020A6640
    .word    0xE8BD8010          @ 020A6644
    .word    0x02121F54          @ 020A6648

@ ======================================================================
@ memcpy_020A664C  [arm]  addr=0x020A664C size=0x80  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020A664C:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020A664C 78402de9
    sub      sp, sp, #0xc             @ 020A6650 0cd04de2
    ldr      r4, [pc, #0x6c]          @ 020A6654 6c409fe5 | ptr 0x02121F48
    add      lr, sp, #0               @ 020A6658 00e08de2
    mov      ip, #4                   @ 020A665C 04c0a0e3
loc_020A6660:
    ldrb     r2, [r4, #1]             @ 020A6660 0120d4e5
    ldrb     r3, [r4], #2             @ 020A6664 0230d4e4
    subs     ip, ip, #1               @ 020A6668 01c05ce2
    strb     r2, [lr, #1]             @ 020A666C 0120cee5
    strb     r3, [lr], #2             @ 020A6670 0230cee4
    bne      loc_020A6660             @ 020A6674 f9ffff1a
    cmp      r0, #0                   @ 020A6678 000050e3
    movlt    r5, #0                   @ 020A667C 0050a0b3
    cmp      r0, #0                   @ 020A6680 000050e3
    moveq    r5, #1                   @ 020A6684 0150a003
    .thumb
    movs     r0, #0                   @ 020A6688 0020
    b        loc_020A6236             @ 020A668A d4e5
    .word    0xE3500000          @ 020A668C
    .word    0xC3A05002          @ 020A6690
    .word    0xE3510000          @ 020A6694
    .word    0xB3A06000          @ 020A6698
    .word    0xE3510000          @ 020A669C
    .hword   0x6001              @ 020A66A0
loc_020A66A2:
    lsls     r0, r4, #0xe             @ 020A66A2 a003
    movs     r0, r0                   @ 020A66A4 0000
    b        loc_020A6D4C             @ 020A66A6 51e3
    .word    0xC3A06002          @ 020A66A8
    .word    0xE0850085          @ 020A66AC
    .word    0xE5CE2000          @ 020A66B0
    .word    0xE28D1000          @ 020A66B4
    .word    0xE0860000          @ 020A66B8
    .word    0xE19100D0          @ 020A66BC
    .word    0xE28DD00C          @ 020A66C0
    .hword   0x8078              @ 020A66C4
loc_020A66C6:
    pop.w    {r3, r6, r8, sb, sl, fp, ip} @ 020A66C6 bde8481f
    lsls     r2, r2, #8               @ 020A66CA 1202

@ ======================================================================
@ thunk_020A66CC  [thumb]  addr=0x020A66CC size=0x7C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A66CC:
    .thumb
    ands     r0, r2                   @ 020A66CC 1040
    push.w   {r1, r2, r3, r4, r6, r8, sb, sl, fp} @ 020A66CE 2de95e0f
    b        loc_020A6D76             @ 020A66D2 50e3
    .word    0x1A000006          @ 020A66D4
    .word    0xE3A04097          @ 020A66D8
    .word    0xE1A00004          @ 020A66DC
    .word    0xEB001A7D          @ 020A66E0
    .word    0xE3500000          @ 020A66E4
    .word    0x128400E2          @ 020A66E8
    .word    0x028400E3          @ 020A66EC
    .word    0xE8BD8010          @ 020A66F0
    .word    0xE59F1048          @ 020A66F4
    .word    0xE1500001          @ 020A66F8
    .word    0x1A000006          @ 020A66FC
    .word    0xE3A04097          @ 020A6700
    .word    0xE1A00004          @ 020A6704
    .word    0xEB001A73          @ 020A6708
    .word    0xE3500000          @ 020A670C
    .word    0x13A00F5F          @ 020A6710
    .word    0x028400E6          @ 020A6714
    .word    0xE8BD8010          @ 020A6718
    .word    0xE2811003          @ 020A671C
    .word    0xE1500001          @ 020A6720
    .word    0x18BD8010          @ 020A6724
    .word    0xE3A04097          @ 020A6728
    .word    0xE1A00004          @ 020A672C
    .word    0xEB001A69          @ 020A6730
    .word    0xE3500000          @ 020A6734
    .word    0x128400E8          @ 020A6738
    .word    0x03A00D06          @ 020A673C
    .word    0xE8BD8010          @ 020A6740
    .word    0x0000017B          @ 020A6744

@ ======================================================================
@ sub_020A6748  [arm]  addr=0x020A6748 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6748:
    .arm
    ldr      r1, [r1, #8]             @ 020A6748 081091e5
    tst      r1, #0x700               @ 020A674C 070c11e3
    moveq    r0, #0                   @ 020A6750 0000a003
    bxeq     lr                       @ 020A6754 1eff2f01
    tst      r1, #0x800               @ 020A6758 020b11e3
    movne    r0, #0                   @ 020A675C 0000a013
    bxne     lr                       @ 020A6760 1eff2f11
    mvn      ip, #0                   @ 020A6764 00c0e0e3
    tst      r1, #0x400               @ 020A6768 010b11e3
    movne    ip, #0x1e                @ 020A676C 1ec0a013
    .thumb
    lsrs     r2, r0, #0x10            @ 020A6770 020c
    b        loc_020A6D98             @ 020A6772 11e3
    .word    0x13A0C014          @ 020A6774
    .word    0xE3110C01          @ 020A6778
    .word    0x13A0C00A          @ 020A677C
    .word    0xE3E02000          @ 020A6780
    .word    0xE15C0002          @ 020A6784
    .word    0x03A00000          @ 020A6788
    .word    0x012FFF1E          @ 020A678C
    .word    0xE3A01006          @ 020A6790
    .word    0xE003019C          @ 020A6794
    .word    0xE19010F3          @ 020A6798
    .word    0xE0800003          @ 020A679C
    .word    0xE1510002          @ 020A67A0
    .word    0x01D010F4          @ 020A67A4
    .word    0x01510002          @ 020A67A8
    .word    0x03A00000          @ 020A67AC
    .word    0xE12FFF1E          @ 020A67B0

@ ======================================================================
@ sub_020A67B4  [arm]  addr=0x020A67B4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 13 known site(s)
@ ======================================================================
sub_020A67B4:
    .arm
    cmp      r0, #0                   @ 020A67B4 000050e3
    moveq    r0, #0                   @ 020A67B8 0000a003
    bxeq     lr                       @ 020A67BC 1eff2f01
    ldr      r0, [r0, #0x1c]          @ 020A67C0 1c0090e5
    tst      r0, #0x80000000          @ 020A67C4 020110e3
    movne    r0, #1                   @ 020A67C8 0100a013
    moveq    r0, #0                   @ 020A67CC 0000a003
    bx       lr                       @ 020A67D0 1eff2fe1

@ ======================================================================
@ sub_020A67D4  [arm]  addr=0x020A67D4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020A67D4:
    .arm
    ldr      ip, [pc, #8]             @ 020A67D4 08c09fe5 | func pointer
    mov      r1, #0                   @ 020A67D8 0010a0e3
    mov      r2, #0x88                @ 020A67DC 8820a0e3
    bx       ip                       @ 020A67E0 1cff2fe1
    .word    0x02007F88          @ 020A67E4 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020A67E8  [arm]  addr=0x020A67E8 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020A67E8:
    .arm
    mov      ip, #0                   @ 020A67E8 00c0a0e3
    mvn      r2, #0                   @ 020A67EC 0020e0e3
    mov      r1, #6                   @ 020A67F0 0610a0e3

@ ======================================================================
@ sub_020A67F4  [arm]  addr=0x020A67F4 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A67F4:
    .arm
    mul      r3, ip, r1               @ 020A67F4 9c0103e0
    strh     r2, [r0, r3]             @ 020A67F8 b32080e1
    add      r3, r0, r3               @ 020A67FC 033080e0
    strh     r2, [r3, #2]             @ 020A6800 b220c3e1
    add      ip, ip, #1               @ 020A6804 01c08ce2
    strh     r2, [r3, #4]             @ 020A6808 b420c3e1
    cmp      ip, #0x28                @ 020A680C 28005ce3
    blt      sub_020A67F4             @ 020A6810 f7ffffba
    bx       lr                       @ 020A6814 1eff2fe1

@ ======================================================================
@ sub_020A6818  [arm]  addr=0x020A6818 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6818:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020A6818 f0412de9
    ldr      r6, [pc, #0x54]          @ 020A681C 54609fe5
    ldr      r5, [pc, #0x54]          @ 020A6820 54509fe5
    mov      r7, #0                   @ 020A6824 0070a0e3
    mov      r4, #0x88                @ 020A6828 8840a0e3

@ ======================================================================
@ sub_020A682C  [arm]  addr=0x020A682C size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67D4, sub_020A682C, sub_020A67E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A682C:
    .arm
    mul      r8, r7, r4               @ 020A682C 970408e0
    add      r0, r6, r8               @ 020A6830 080086e0
    bl       sub_020A67D4             @ 020A6834 e6ffffeb
    add      r0, r5, r8               @ 020A6838 080085e0
    bl       sub_020A67D4             @ 020A683C e4ffffeb
    add      r7, r7, #1               @ 020A6840 017087e2
    cmp      r7, #0x30                @ 020A6844 300057e3
    blt      sub_020A682C             @ 020A6848 f7ffffba
    ldr      r0, [pc, #0x2c]          @ 020A684C 2c009fe5
    bl       sub_020A67E8             @ 020A6850 e4ffffeb
    ldr      r1, [pc, #0x28]          @ 020A6854 28109fe5
    mov      r2, #0                   @ 020A6858 0020a0e3
    ldr      r0, [pc, #0x24]          @ 020A685C 24009fe5
    str      r2, [r1]                 @ 020A6860 002081e5
    bl       sub_020A67E8             @ 020A6864 dfffffeb
    ldr      r1, [pc, #0x1c]          @ 020A6868 1c109fe5
    mov      r0, #1                   @ 020A686C 0100a0e3
    str      r0, [r1, #0xa74]         @ 020A6870 740a81e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020A6874 f081bde8
    .word    0x02232C6C          @ 020A6878
    .word    0x022346E0          @ 020A687C
    .word    0x022345EC          @ 020A6880
    .word    0x02232C68          @ 020A6884
    .word    0x02236060          @ 020A6888
    .thumb
loc_020A688C:
    subs     r4, #0x68                @ 020A688C 683c
    lsls     r3, r4, #8               @ 020A688E 2302

@ ======================================================================
@ sub_020A6890  [thumb]  addr=0x020A6890 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A6890:
    .thumb
    movs     r0, r0                   @ 020A6890 0000
    b        loc_020A6F36             @ 020A6892 50e3
loc_020A6894:
    movs     r0, r2                   @ 020A6894 1000
    lsls     r7, r3, #0x16            @ 020A6896 9f05
    vrhadd.u16 d0, d14, d31             @ 020A6898 1eff2f01
    movs     r1, r0                   @ 020A689C 0100
    b        loc_020A6F42             @ 020A689E 50e3
    .word    0x059F0008          @ 020A68A0
    .word    0x13A00000          @ 020A68A4
    .word    0xE12FFF1E          @ 020A68A8
    .word    0x02232C68          @ 020A68AC
    .word    0x022346DC          @ 020A68B0

@ ======================================================================
@ sub_020A68B4  [arm]  addr=0x020A68B4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A68B4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020A68B4 f8402de9
    mov      r7, r0                   @ 020A68B8 0070a0e1
    mov      r4, #0                   @ 020A68BC 0040a0e3

@ ======================================================================
@ sub_020A68C0  [arm]  addr=0x020A68C0 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6F3C, sub_020A6ED4, sub_020A68C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A68C0:
    .arm
    mov      r0, r7                   @ 020A68C0 0700a0e1
    mov      r1, r4                   @ 020A68C4 0410a0e1
    bl       sub_020A6F3C             @ 020A68C8 9b0100eb
    cmp      r0, #1                   @ 020A68CC 010050e3
    bne      loc_020A68E0             @ 020A68D0 0200001a
    mov      r0, r7                   @ 020A68D4 0700a0e1
    mov      r1, r4                   @ 020A68D8 0410a0e1
    bl       sub_020A6ED4             @ 020A68DC 7c0100eb
loc_020A68E0:
    add      r4, r4, #1               @ 020A68E0 014084e2
    cmp      r4, #0x30                @ 020A68E4 300054e3
    blt      sub_020A68C0             @ 020A68E8 f4ffffba
    mov      r6, #0                   @ 020A68EC 0060a0e3
    add      r5, r7, #4               @ 020A68F0 045087e2
    mov      r4, #0x88                @ 020A68F4 8840a0e3

@ ======================================================================
@ sub_020A68F8  [arm]  addr=0x020A68F8 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67D4, sub_020A68F8, sub_020A67E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A68F8:
    .arm
    mla      r0, r6, r4, r5           @ 020A68F8 965420e0
    bl       sub_020A67D4             @ 020A68FC b4ffffeb
    add      r6, r6, #1               @ 020A6900 016086e2
    cmp      r6, #0x30                @ 020A6904 300056e3
    blt      sub_020A68F8             @ 020A6908 faffffba
    add      r0, r7, #0x184           @ 020A690C 610f87e2
    add      r0, r0, #0x1800          @ 020A6910 060b80e2
    bl       sub_020A67E8             @ 020A6914 b3ffffeb
    mov      r0, #1                   @ 020A6918 0100a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 020A691C f880bde8

@ ======================================================================
@ sub_020A6920  [arm]  addr=0x020A6920 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67B4
@   - Called from 20 known site(s)
@ ======================================================================
sub_020A6920:
    .arm
    push     {r4, lr}                 @ 020A6920 10402de9
    cmp      r1, #0x30                @ 020A6924 300051e3
    movhs    r0, #0                   @ 020A6928 0000a023
    pophs    {r4, pc}                 @ 020A692C 1080bd28
    add      r2, r0, #4               @ 020A6930 042080e2
    mov      r0, #0x88                @ 020A6934 8800a0e3
    mla      r4, r1, r0, r2           @ 020A6938 912024e0
    mov      r0, r4                   @ 020A693C 0400a0e1
    bl       sub_020A67B4             @ 020A6940 9bffffeb
    cmp      r0, #0                   @ 020A6944 000050e3
    moveq    r4, #0                   @ 020A6948 0040a003
    mov      r0, r4                   @ 020A694C 0400a0e1
    pop      {r4, pc}                 @ 020A6950 1080bde8

@ ======================================================================
@ sub_020A6954  [arm]  addr=0x020A6954 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A6954:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A6954 f04f2de9
    sub      sp, sp, #0xc             @ 020A6958 0cd04de2
    str      r0, [sp]                 @ 020A695C 00008de5
    mov      r0, #0                   @ 020A6960 0000a0e3
    str      r1, [sp, #4]             @ 020A6964 04108de5
    lsl      sb, r2, #0xc             @ 020A6968 0296a0e1
    lsl      sl, r3, #0xc             @ 020A696C 03a6a0e1
    str      r0, [sp, #8]             @ 020A6970 08008de5

@ ======================================================================
@ sub_020A6974  [arm]  addr=0x020A6974 size=0x10A  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920, sub_020A6748, math_020A8260, sub_020A7C44, sub_0208AF4C, sub_020A7DE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6974:
    .arm
    ldr      r0, [sp]                 @ 020A6974 00009de5
    ldr      r1, [sp, #8]             @ 020A6978 08109de5
    bl       sub_020A6920             @ 020A697C e7ffffeb
    movs     r6, r0                   @ 020A6980 0060b0e1
    beq      loc_020A6CF0             @ 020A6984 d900000a
    ldr      r0, [sp]                 @ 020A6988 00009de5
    ldr      r1, [r6, #0x1c]          @ 020A698C 1c1096e5
    add      r2, r0, #0x184           @ 020A6990 612f80e2
    bic      r0, r1, #0x1f            @ 020A6994 1f00c1e3
    str      r0, [r6, #0x1c]          @ 020A6998 1c0086e5
    mov      r0, #0                   @ 020A699C 0000a0e3
    str      r0, [r6, #0x38]          @ 020A69A0 380086e5
    str      r0, [r6, #0x3c]          @ 020A69A4 3c0086e5
    mov      r1, r6                   @ 020A69A8 0610a0e1
    add      r0, r2, #0x1800          @ 020A69AC 060b82e2
    bl       sub_020A6748             @ 020A69B0 64ffffeb
    ldr      r1, [r6, #8]             @ 020A69B4 081096e5
    mov      r7, r0                   @ 020A69B8 0070a0e1
    tst      r1, #0x4000              @ 020A69BC 010911e3
    beq      loc_020A69CC             @ 020A69C0 0100000a
    mov      r0, r6                   @ 020A69C4 0600a0e1
    bl       math_020A8260            @ 020A69C8 240600eb
loc_020A69CC:
    ldr      r0, [r6, #8]             @ 020A69CC 080096e5
    tst      r0, #0x40                @ 020A69D0 400010e3
    beq      loc_020A69E4             @ 020A69D4 0200000a
    ldr      r1, [sp, #4]             @ 020A69D8 04109de5
    mov      r0, r6                   @ 020A69DC 0600a0e1
    bl       sub_020A7C44             @ 020A69E0 970400eb
loc_020A69E4:
    cmp      r7, #0                   @ 020A69E4 000057e3
    beq      loc_020A6A24             @ 020A69E8 0d00000a
    ldrsh    r1, [r7]                 @ 020A69EC f010d7e1
    lsl      r0, r1, #0xc             @ 020A69F0 0106a0e1
    str      r0, [r6, #0x30]          @ 020A69F4 300086e5
    ldrsh    r0, [r7, #2]             @ 020A69F8 f200d7e1
    lsl      r0, r0, #0xc             @ 020A69FC 0006a0e1
    str      r0, [r6, #0x34]          @ 020A6A00 340086e5
    ldr      r0, [r6, #0x28]          @ 020A6A04 280096e5
    cmp      r0, r1, lsl #12          @ 020A6A08 010650e1
    ldreq    r1, [r6, #0x34]          @ 020A6A0C 34109605
    ldreq    r0, [r6, #0x2c]          @ 020A6A10 2c009605
    cmpeq    r1, r0                   @ 020A6A14 00005101
    ldrne    r0, [r6, #0x1c]          @ 020A6A18 1c009615
    orrne    r0, r0, #1               @ 020A6A1C 01008013
    strne    r0, [r6, #0x1c]          @ 020A6A20 1c008615
loc_020A6A24:
    ldr      r0, [r6, #0x50]          @ 020A6A24 500096e5
    cmp      r0, #0                   @ 020A6A28 000050e3
    beq      loc_020A6A40             @ 020A6A2C 0300000a
    bl       sub_0208AF4C             @ 020A6A30 4591ffeb
    cmp      r0, #0                   @ 020A6A34 000050e3
    moveq    r0, #0                   @ 020A6A38 0000a003
    streq    r0, [r6, #0x50]          @ 020A6A3C 50008605
loc_020A6A40:
    mov      r0, r6                   @ 020A6A40 0600a0e1
    bl       sub_020A7DE0             @ 020A6A44 e50400eb
    ldr      r0, [r6, #0x30]          @ 020A6A48 300096e5
    cmp      r0, sb                   @ 020A6A4C 090050e1
    strgt    sb, [r6, #0x30]          @ 020A6A50 309086c5
    bgt      loc_020A6A64             @ 020A6A54 020000ca
    cmp      r0, #0                   @ 020A6A58 000050e3
    movlt    r0, #0                   @ 020A6A5C 0000a0b3
    strlt    r0, [r6, #0x30]          @ 020A6A60 300086b5
    .thumb
loc_020A6A64:
    movs     r4, r6                   @ 020A6A64 3400
    b        loc_020A6596             @ 020A6A66 96e5
    .word    0xE150000A          @ 020A6A68
    .word    0xC586A034          @ 020A6A6C
    .word    0xCA000002          @ 020A6A70
    .word    0xE3500000          @ 020A6A74
    .word    0xB3A00000          @ 020A6A78
    .hword   0x0034              @ 020A6A7C

@ ======================================================================
@ thunk_020A6A7E  [thumb]  addr=0x020A6A7E size=0xD4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A6A7E:
    .thumb
    push     {r1, r2, r7, lr}         @ 020A6A7E 86b5
    asrs     r0, r6, #0x20            @ 020A6A80 3010
    b        loc_020A65B2             @ 020A6A82 96e5
    .word    0xE5960028          @ 020A6A84
    .word    0xE0410000          @ 020A6A88
    .word    0xE5860038          @ 020A6A8C
    .word    0xE5961034          @ 020A6A90
    .word    0xE596002C          @ 020A6A94
    .word    0xE0410000          @ 020A6A98
    .word    0xE586003C          @ 020A6A9C
    .word    0xE5960008          @ 020A6AA0
    .word    0xE3100020          @ 020A6AA4
    .word    0x1A000009          @ 020A6AA8
    .word    0xE5960038          @ 020A6AAC
    .word    0xE3500000          @ 020A6AB0
    .word    0x1A000002          @ 020A6AB4
    .word    0xE596103C          @ 020A6AB8
    .word    0xE3510000          @ 020A6ABC
    .word    0x0A000003          @ 020A6AC0
    .word    0xE596103C          @ 020A6AC4
    .word    0xEBFFFEDF          @ 020A6AC8
    .word    0xE3700001          @ 020A6ACC
    .word    0x15860040          @ 020A6AD0
    .word    0xE5960008          @ 020A6AD4
    .word    0xE3100006          @ 020A6AD8
    .word    0x0A000001          @ 020A6ADC
    .word    0xE1A00006          @ 020A6AE0
    .word    0xEB0004A3          @ 020A6AE4
    .word    0xE596001C          @ 020A6AE8
    .word    0xE3100001          @ 020A6AEC
    .word    0x0A000051          @ 020A6AF0
    .word    0xE5960008          @ 020A6AF4
    .word    0xE3100008          @ 020A6AF8
    .word    0x0A000006          @ 020A6AFC
    .word    0xE5961028          @ 020A6B00
    .word    0xE596202C          @ 020A6B04
    .word    0xE1D634FA          @ 020A6B08
    .word    0xE596000C          @ 020A6B0C
    .word    0xE1A01641          @ 020A6B10
    .word    0xE1A02642          @ 020A6B14
    .word    0xEB0006DC          @ 020A6B18
    .word    0xE5961028          @ 020A6B1C
    .word    0xE5960038          @ 020A6B20
    .word    0xE0812000          @ 020A6B24
    .word    0xE5862028          @ 020A6B28
    .word    0xE596102C          @ 020A6B2C
    .word    0xE596003C          @ 020A6B30
    .word    0xE1520009          @ 020A6B34
    .word    0xE0810000          @ 020A6B38
    .word    0xE586002C          @ 020A6B3C
    .word    0xC5869028          @ 020A6B40
    .word    0xCA000002          @ 020A6B44
    .word    0xE3A00000          @ 020A6B48
    .word    0xE3520000          @ 020A6B4C
    .hword   0x0028              @ 020A6B50

@ ======================================================================
@ thunk_020A6B52  [thumb]  addr=0x020A6B52 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A6B52:
    .thumb
    push     {r1, r2, r7, lr}         @ 020A6B52 86b5
    asrs     r4, r5, #0x20            @ 020A6B54 2c10
    b        loc_020A6686             @ 020A6B56 96e5
    .word    0xE3A00000          @ 020A6B58
    .word    0xE151000A          @ 020A6B5C
    .word    0xC586A02C          @ 020A6B60
    .word    0xCA000001          @ 020A6B64
    .word    0xE3510000          @ 020A6B68
    .hword   0x002C              @ 020A6B6C

@ ======================================================================
@ sub_020A6B6E  [thumb]  addr=0x020A6B6E size=0x1A6  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6974
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A6B6E:
    .thumb
    push     {r1, r2, r7, lr}         @ 020A6B6E 86b5
    asrs     r0, r5, #0x20            @ 020A6B70 2810
    b        loc_020A66A2             @ 020A6B72 96e5
    .word    0xE596202C          @ 020A6B74
    .word    0xE5960010          @ 020A6B78
    .word    0xE1A01641          @ 020A6B7C
    .word    0xE1A02642          @ 020A6B80
    .word    0xEBFF78B6          @ 020A6B84
    .word    0xE5960014          @ 020A6B88
    .word    0xE3700001          @ 020A6B8C
    .word    0x0A000004          @ 020A6B90
    .hword   0x1028              @ 020A6B94
loc_020A6B96:
    b        loc_020A66C6             @ 020A6B96 96e5
    .word    0xE596202C          @ 020A6B98
    .word    0xE1A01641          @ 020A6B9C
    .hword   0x2642              @ 020A6BA0
loc_020A6BA2:
    b        loc_020A6EE6             @ 020A6BA2 a0e1
    .word    0xEBFF78AE          @ 020A6BA4
    .word    0xE5960008          @ 020A6BA8
    .word    0xE3100080          @ 020A6BAC
    .word    0x0A000017          @ 020A6BB0
    .word    0xE3A0B006          @ 020A6BB4
    .word    0xE3A08027          @ 020A6BB8
    .word    0xE1A0400B          @ 020A6BBC
    .word    0xE1A0500B          @ 020A6BC0
    .word    0xE5962080          @ 020A6BC4
    .word    0xE2481001          @ 020A6BC8
    .word    0xE0202491          @ 020A6BCC
    .word    0xE0212598          @ 020A6BD0
    .word    0xE1A0200B          @ 020A6BD4
    .word    0xEBFD84B2          @ 020A6BD8
    .word    0xE2488001          @ 020A6BDC
    .word    0xE3580001          @ 020A6BE0
    .word    0xAAFFFFF6          @ 020A6BE4
    .word    0xE5961028          @ 020A6BE8
    .word    0xE5960080          @ 020A6BEC
    .word    0xE1A01641          @ 020A6BF0
    .word    0xE1C010B0          @ 020A6BF4
    .word    0xE596102C          @ 020A6BF8
    .word    0xE5960080          @ 020A6BFC
    .word    0xE1A01641          @ 020A6C00
    .word    0xE1C010B2          @ 020A6C04
    .word    0xE5961040          @ 020A6C08
    .word    0xE5960080          @ 020A6C0C
    .word    0xE1C010B4          @ 020A6C10
    .word    0xE5960008          @ 020A6C14
    .word    0xE3100008          @ 020A6C18
    .word    0x0A000006          @ 020A6C1C
    .word    0xE5961028          @ 020A6C20
    .word    0xE596202C          @ 020A6C24
    .word    0xE1D634FA          @ 020A6C28
    .word    0xE596000C          @ 020A6C2C
    .word    0xE1A01641          @ 020A6C30
    .word    0xE1A02642          @ 020A6C34
    .word    0xEB000675          @ 020A6C38
    .hword   0x0008              @ 020A6C3C
loc_020A6C3E:
    b        loc_020A676E             @ 020A6C3E 96e5
    .word    0xE3E02000          @ 020A6C40
    .word    0xE1A05002          @ 020A6C44
    .word    0xE3100020          @ 020A6C48
    .word    0x0A00000C          @ 020A6C4C
    .hword   0x15B8              @ 020A6C50
loc_020A6C52:
    b        loc_020A7002             @ 020A6C52 d6e1
    .word    0xE5964040          @ 020A6C54
    .hword   0x0001              @ 020A6C58
loc_020A6C5A:
    b        loc_020A7280             @ 020A6C5A 11e3
    .word    0x0A000006          @ 020A6C5C
    .word    0xE59F00A8          @ 020A6C60
    .word    0xE1D645FA          @ 020A6C64
    .word    0xE1D655FC          @ 020A6C68
    .word    0xE0010000          @ 020A6C6C
    .word    0xE1C605B8          @ 020A6C70
    .word    0xE5862044          @ 020A6C74
    .word    0xE5864040          @ 020A6C78
    .word    0xE5960010          @ 020A6C7C
    .word    0xEA00000C          @ 020A6C80
    .word    0xE5960040          @ 020A6C84
    .word    0xE3570000          @ 020A6C88
    .word    0x11D700F4          @ 020A6C8C
    .word    0xE596101C          @ 020A6C90
    .word    0xEBFFFDFF          @ 020A6C94
    .word    0xE596101C          @ 020A6C98
    .word    0xE1A04000          @ 020A6C9C
    .word    0xE2010003          @ 020A6CA0
    .word    0xE3500003          @ 020A6CA4
    .word    0xE5960010          @ 020A6CA8
    .word    0x1A000001          @ 020A6CAC
    .word    0xE3A01B06          @ 020A6CB0
    .word    0xEA000000          @ 020A6CB4
    .word    0xE3A01A01          @ 020A6CB8
    .word    0xEBFF7A61          @ 020A6CBC
    .word    0xE3740001          @ 020A6CC0
    .word    0x15960044          @ 020A6CC4
    .word    0x11500004          @ 020A6CC8
    .word    0x0A000005          @ 020A6CCC
    .word    0xE5960010          @ 020A6CD0
    .word    0xE1A01004          @ 020A6CD4
    .word    0xE1A02005          @ 020A6CD8
    .word    0xE3A03000          @ 020A6CDC
    .word    0xEBFF788B          @ 020A6CE0
    .word    0xE5864044          @ 020A6CE4
    .word    0xE1A00006          @ 020A6CE8
    .word    0xEB00048E          @ 020A6CEC
    .arm
loc_020A6CF0:
    ldr      r0, [sp, #8]             @ 020A6CF0 08009de5
    add      r0, r0, #1               @ 020A6CF4 010080e2
    str      r0, [sp, #8]             @ 020A6CF8 08008de5
    cmp      r0, #0x30                @ 020A6CFC 300050e3
    blt      sub_020A6974             @ 020A6D00 1bffffba
    mov      r0, #1                   @ 020A6D04 0100a0e3
    add      sp, sp, #0xc             @ 020A6D08 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020A6D0C f08fbde8
    .word    0x0000FFFE          @ 020A6D10

@ ======================================================================
@ sub_020A6D14  [arm]  addr=0x020A6D14 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207FB50
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A6D14:
    .arm
    push     {r3, lr}                 @ 020A6D14 08402de9
    ldr      r0, [r0]                 @ 020A6D18 000090e5
    mov      r3, r2                   @ 020A6D1C 0230a0e1
    mov      r2, r1                   @ 020A6D20 0120a0e1
    mov      r1, #4                   @ 020A6D24 0410a0e3
    bl       sub_0207FB50             @ 020A6D28 8863ffeb
    mov      r0, #1                   @ 020A6D2C 0100a0e3
    pop      {r3, pc}                 @ 020A6D30 0880bde8

@ ======================================================================
@ sub_020A6D34  [arm]  addr=0x020A6D34 size=0x11C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6D34:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020A6D34 f04f2de9
    sub      sp, sp, #0x2c            @ 020A6D38 2cd04de2
    mov      sl, r0                   @ 020A6D3C 00a0a0e1
    mov      sb, r1                   @ 020A6D40 0190a0e1
    mov      r8, r2                   @ 020A6D44 0280a0e1
    mov      r7, r3                   @ 020A6D48 0370a0e1
    .thumb
loc_020A6D4C:
    str      r0, [r2, #4]             @ 020A6D4C 5060
    b        loc_020A688C             @ 020A6D4E 9de5
    .word    0xE3A04000          @ 020A6D50
    .word    0xE59FB0F0          @ 020A6D54
    .word    0xEA000029          @ 020A6D58
    .word    0xE0895204          @ 020A6D5C
    .word    0xE5950000          @ 020A6D60
    .word    0xEBFF73FD          @ 020A6D64
    .word    0xE58DB008          @ 020A6D68
    .word    0xE58D0004          @ 020A6D6C
    .word    0xE1D500F4          @ 020A6D70
    .hword   0x000C              @ 020A6D74
loc_020A6D76:
    b        loc_020A6894             @ 020A6D76 8de5
    .word    0xE1D500F6          @ 020A6D78
    .word    0xE58D0010          @ 020A6D7C
    .word    0xE1D500F8          @ 020A6D80
    .word    0xE58D0014          @ 020A6D84
    .word    0xE1D500DA          @ 020A6D88
    .word    0xE3500000          @ 020A6D8C
    .word    0x03A00002          @ 020A6D90
    .word    0x058D0018          @ 020A6D94
loc_020A6D98:
    movs     r0, r1                   @ 020A6D98 0800
    lsrs     r0, r0, #8               @ 020A6D9A 000a
    movs     r1, r0                   @ 020A6D9C 0100
    b        loc_020A7442             @ 020A6D9E 50e3
    .word    0x03A00007          @ 020A6DA0
    .word    0x058D0018          @ 020A6DA4
    .word    0x0A000004          @ 020A6DA8
    .word    0xE3500002          @ 020A6DAC
    .word    0x03A0000C          @ 020A6DB0
    .word    0x058D0018          @ 020A6DB4
    .word    0x13A00007          @ 020A6DB8
    .word    0x158D0018          @ 020A6DBC
loc_020A6DC0:
    lsls     r3, r3, #3               @ 020A6DC0 db00
    b        loc_020A7170             @ 020A6DC2 d5e1
    .word    0xE3500000          @ 020A6DC4
    .word    0x03A00000          @ 020A6DC8
    .word    0x058D001C          @ 020A6DCC
    .word    0x0A000004          @ 020A6DD0
    .word    0xE3500001          @ 020A6DD4
    .word    0x03A00001          @ 020A6DD8
    .word    0x058D001C          @ 020A6DDC
    .word    0x13A00002          @ 020A6DE0
    .word    0x158D001C          @ 020A6DE4
    .word    0xE1A0000A          @ 020A6DE8
    .word    0xE2841020          @ 020A6DEC
    .word    0xE28D2004          @ 020A6DF0
    .word    0xE1A03007          @ 020A6DF4
    .word    0xE58D6000          @ 020A6DF8
    .word    0xEB00001E          @ 020A6DFC
    .word    0xE2844001          @ 020A6E00
    .word    0xE1540008          @ 020A6E04
    .word    0x2A000001          @ 020A6E08
    .word    0xE3540010          @ 020A6E0C
    .word    0xBAFFFFD1          @ 020A6E10
    .word    0xE1A07004          @ 020A6E14
    .word    0xE3540010          @ 020A6E18
    .word    0xAA000007          @ 020A6E1C
    .word    0xE28A6004          @ 020A6E20
    .word    0xE3A05088          @ 020A6E24
    .word    0xE2841020          @ 020A6E28
    .word    0xE0206591          @ 020A6E2C
    .word    0xEBFFFE67          @ 020A6E30
    .word    0xE2844001          @ 020A6E34
    .word    0xE3540010          @ 020A6E38
    .word    0xBAFFFFF9          @ 020A6E3C
    .word    0xE1A00007          @ 020A6E40
    .word    0xE28DD02C          @ 020A6E44
    .word    0xE8BD8FF0          @ 020A6E48
    .word    0x00001028          @ 020A6E4C

@ ======================================================================
@ sub_020A6E50  [arm]  addr=0x020A6E50 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6E50:
    .arm
    push     {r3, r4, r5, lr}         @ 020A6E50 38402de9
    mov      r5, r0                   @ 020A6E54 0050a0e1
    mov      r4, #0                   @ 020A6E58 0040a0e3

@ ======================================================================
@ sub_020A6E5C  [arm]  addr=0x020A6E5C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6ED4, sub_020A6E5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6E5C:
    .arm
    mov      r0, r5                   @ 020A6E5C 0500a0e1
    add      r1, r4, #0x20            @ 020A6E60 201084e2
    bl       sub_020A6ED4             @ 020A6E64 1a0000eb
    add      r4, r4, #1               @ 020A6E68 014084e2
    cmp      r4, #0x10                @ 020A6E6C 100054e3
    blt      sub_020A6E5C             @ 020A6E70 f9ffffba
    mov      r0, #1                   @ 020A6E74 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A6E78 3880bde8

@ ======================================================================
@ sub_020A6E7C  [arm]  addr=0x020A6E7C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6EA8
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A6E7C:
    .arm
    push     {r4, lr}                 @ 020A6E7C 10402de9
    sub      sp, sp, #8               @ 020A6E80 08d04de2
    movs     r4, r1                   @ 020A6E84 0140b0e1
    mov      r1, r0                   @ 020A6E88 0010a0e1
    mov      lr, r2                   @ 020A6E8C 02e0a0e1
    bmi      loc_020A6E9C             @ 020A6E90 0100004a
    cmp      r4, #0x30                @ 020A6E94 300054e3
    blt      sub_020A6EA8             @ 020A6E98 020000ba
loc_020A6E9C:
    add      sp, sp, #8               @ 020A6E9C 08d08de2
    mov      r0, #0                   @ 020A6EA0 0000a0e3
    pop      {r4, pc}                 @ 020A6EA4 1080bde8

@ ======================================================================
@ sub_020A6EA8  [arm]  addr=0x020A6EA8 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A77F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6EA8:
    .arm
    add      r2, r1, #4               @ 020A6EA8 042081e2
    mov      r0, #0x88                @ 020A6EAC 8800a0e3
    mla      r0, r4, r0, r2           @ 020A6EB0 942020e0
    str      r3, [sp]                 @ 020A6EB4 00308de5
    ldr      ip, [sp, #0x10]          @ 020A6EB8 10c09de5
    mov      r2, r4                   @ 020A6EBC 0420a0e1
    mov      r3, lr                   @ 020A6EC0 0e30a0e1
    str      ip, [sp, #4]             @ 020A6EC4 04c08de5
    bl       sub_020A77F4             @ 020A6EC8 490200eb
    add      sp, sp, #8               @ 020A6ECC 08d08de2
    pop      {r4, pc}                 @ 020A6ED0 1080bde8

@ ======================================================================
@ sub_020A6ED4  [arm]  addr=0x020A6ED4 size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A7B80
@   - Called from 5 known site(s)
@ ======================================================================
sub_020A6ED4:
    .arm
    push     {r3, lr}                 @ 020A6ED4 08402de9
    cmp      r1, #0x30                @ 020A6ED8 300051e3
    movhs    r0, #0                   @ 020A6EDC 0000a023
    pophs    {r3, pc}                 @ 020A6EE0 0880bd28
    add      r2, r0, #4               @ 020A6EE4 042080e2
    mov      r0, #0x88                @ 020A6EE8 8800a0e3
    mla      r0, r1, r0, r2           @ 020A6EEC 912020e0
    bl       sub_020A7B80             @ 020A6EF0 220300eb
    pop      {r3, pc}                 @ 020A6EF4 0880bde8

@ ======================================================================
@ sub_020A6EF8  [arm]  addr=0x020A6EF8 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A7B80
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6EF8:
    .arm
    push     {r3, lr}                 @ 020A6EF8 08402de9
    cmp      r1, #0x30                @ 020A6EFC 300051e3
    movhs    r0, #0                   @ 020A6F00 0000a023
    pophs    {r3, pc}                 @ 020A6F04 0880bd28
    add      r2, r0, #4               @ 020A6F08 042080e2
    mov      r0, #0x88                @ 020A6F0C 8800a0e3
    mla      r0, r1, r0, r2           @ 020A6F10 912020e0
    ldr      r1, [r0, #0x1c]          @ 020A6F14 1c1090e5
    tst      r1, #0x80000000          @ 020A6F18 020111e3
    moveq    r0, #0                   @ 020A6F1C 0000a003
    popeq    {r3, pc}                 @ 020A6F20 0880bd08
    ldr      r1, [r0, #0x78]          @ 020A6F24 781090e5
    cmp      r1, #0                   @ 020A6F28 000051e3
    movne    r0, #0                   @ 020A6F2C 0000a013
    popne    {r3, pc}                 @ 020A6F30 0880bd18
    bl       sub_020A7B80             @ 020A6F34 110300eb
    pop      {r3, pc}                 @ 020A6F38 0880bde8

@ ======================================================================
@ sub_020A6F3C  [arm]  addr=0x020A6F3C size=0x24  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67B4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A6F3C:
    .arm
    push     {r3, lr}                 @ 020A6F3C 08402de9
    cmp      r1, #0x30                @ 020A6F40 300051e3
    movhs    r0, #0                   @ 020A6F44 0000a023
    pophs    {r3, pc}                 @ 020A6F48 0880bd28
    add      r2, r0, #4               @ 020A6F4C 042080e2
    mov      r0, #0x88                @ 020A6F50 8800a0e3
    mla      r0, r1, r0, r2           @ 020A6F54 912020e0
    bl       sub_020A67B4             @ 020A6F58 15feffeb
    pop      {r3, pc}                 @ 020A6F5C 0880bde8

@ ======================================================================
@ thunk_020A6F60  [thumb]  addr=0x020A6F60 size=0x70  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020A6F60:
    .thumb
    eors     r0, r6                   @ 020A6F60 7040
    push.w   {ip, lr}                 @ 020A6F62 2de90050
    b        loc_020A72AA             @ 020A6F66 a0e1
    .word    0xE1A04001          @ 020A6F68
    .word    0xE3A0E000          @ 020A6F6C
    .word    0xE3A00006          @ 020A6F70
    .word    0xE00C009E          @ 020A6F74
    .word    0xE085100C          @ 020A6F78
    .word    0xE2811C19          @ 020A6F7C
    .word    0xE1D128F4          @ 020A6F80
    .word    0xE28EE001          @ 020A6F84
    .word    0xE084300C          @ 020A6F88
    .word    0xE18420BC          @ 020A6F8C
    .word    0xE1D128F6          @ 020A6F90
    .word    0xE35E0028          @ 020A6F94
    .word    0xE1C320B2          @ 020A6F98
    .word    0xE1D118F8          @ 020A6F9C
    .word    0xE1C310B4          @ 020A6FA0
    .word    0xBAFFFFF2          @ 020A6FA4
    .word    0xE3A06000          @ 020A6FA8
    .word    0xE1A00005          @ 020A6FAC
    .word    0xE1A01004          @ 020A6FB0
    .word    0xE1A02006          @ 020A6FB4
    .word    0xEB0003FD          @ 020A6FB8
    .word    0xE2866001          @ 020A6FBC
    .word    0xE3560030          @ 020A6FC0
    .word    0xBAFFFFF8          @ 020A6FC4
    .word    0xE3A00001          @ 020A6FC8
    .word    0xE8BD8070          @ 020A6FCC

@ ======================================================================
@ sub_020A6FD0  [arm]  addr=0x020A6FD0 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6890
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6FD0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020A6FD0 f8472de9
    sub      sp, sp, #4               @ 020A6FD4 04d04de2
    mov      r7, r1                   @ 020A6FD8 0170a0e1
    mov      r6, r2                   @ 020A6FDC 0260a0e1
    mov      r5, r3                   @ 020A6FE0 0350a0e1
    bl       sub_020A6890             @ 020A6FE4 29feffeb
    mov      r4, r0                   @ 020A6FE8 0040a0e1
    mov      sl, #0                   @ 020A6FEC 00a0a0e3
    add      sb, r4, #4               @ 020A6FF0 049084e2
    mov      r8, #0x88                @ 020A6FF4 8880a0e3

@ ======================================================================
@ sub_020A6FF8  [arm]  addr=0x020A6FF8 size=0x28  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67D4, sub_020A6FF8, sub_020A67E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A6FF8:
    .arm
    mla      r0, sl, r8, sb           @ 020A6FF8 9a9820e0
    bl       sub_020A67D4             @ 020A6FFC f4fdffeb
    add      sl, sl, #1               @ 020A7000 01a08ae2
    cmp      sl, #0x30                @ 020A7004 30005ae3
    blt      sub_020A6FF8             @ 020A7008 faffffba
    add      r0, r4, #0x184           @ 020A700C 610f84e2
    add      r0, r0, #0x1800          @ 020A7010 060b80e2
    bl       sub_020A67E8             @ 020A7014 f3fdffeb
    mov      r8, #0                   @ 020A7018 0080a0e3
    mov      r0, #6                   @ 020A701C 0600a0e3

@ ======================================================================
@ sub_020A7020  [arm]  addr=0x020A7020 size=0x38  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A7020
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7020:
    .arm
    mul      r3, r8, r0               @ 020A7020 980003e0
    ldrsh    r2, [r7, r3]             @ 020A7024 f32097e1
    add      r1, r4, r3               @ 020A7028 031084e0
    add      r1, r1, #0x1900          @ 020A702C 191c81e2
    strh     r2, [r1, #0x84]          @ 020A7030 b428c1e1
    add      r3, r7, r3               @ 020A7034 033087e0
    ldrsh    r2, [r3, #2]             @ 020A7038 f220d3e1
    add      r8, r8, #1               @ 020A703C 018088e2
    cmp      r8, #0x28                @ 020A7040 280058e3
    strh     r2, [r1, #0x86]          @ 020A7044 b628c1e1
    ldrsh    r2, [r3, #4]             @ 020A7048 f420d3e1
    strh     r2, [r1, #0x88]          @ 020A704C b828c1e1
    blt      sub_020A7020             @ 020A7050 f2ffffba
    mov      r8, #0                   @ 020A7054 0080a0e3

@ ======================================================================
@ sub_020A7058  [arm]  addr=0x020A7058 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A80D8, sub_020A7058
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7058:
    .arm
    mov      r0, r4                   @ 020A7058 0400a0e1
    mov      r1, r7                   @ 020A705C 0710a0e1
    mov      r2, r8                   @ 020A7060 0820a0e1
    mov      r3, r6                   @ 020A7064 0630a0e1
    str      r5, [sp]                 @ 020A7068 00508de5
    bl       sub_020A80D8             @ 020A706C 190400eb
    add      r8, r8, #1               @ 020A7070 018088e2
    cmp      r8, #0x30                @ 020A7074 300058e3
    blt      sub_020A7058             @ 020A7078 f6ffffba
    mov      r0, r4                   @ 020A707C 0400a0e1
    add      sp, sp, #4               @ 020A7080 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020A7084 f887bde8

@ ======================================================================
@ sub_020A7088  [arm]  addr=0x020A7088 size=0x50  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67B4, sub_020A67E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7088:
    .arm
    push     {r4, lr}                 @ 020A7088 10402de9
    cmp      r1, #0x30                @ 020A708C 300051e3
    movhs    r0, #0                   @ 020A7090 0000a023
    pophs    {r4, pc}                 @ 020A7094 1080bd28
    add      r2, r0, #4               @ 020A7098 042080e2
    mov      r0, #0x88                @ 020A709C 8800a0e3
    mla      r4, r1, r0, r2           @ 020A70A0 912024e0
    mov      r0, r4                   @ 020A70A4 0400a0e1
    bl       sub_020A67B4             @ 020A70A8 c1fdffeb
    cmp      r0, #0                   @ 020A70AC 000050e3
    moveq    r0, #0                   @ 020A70B0 0000a003
    popeq    {r4, pc}                 @ 020A70B4 1080bd08
    ldr      r0, [r4, #8]             @ 020A70B8 080094e5
    tst      r0, #0x80                @ 020A70BC 800010e3
    moveq    r0, #0                   @ 020A70C0 0000a003
    popeq    {r4, pc}                 @ 020A70C4 1080bd08
    ldr      r0, [r4, #0x80]          @ 020A70C8 800094e5
    bl       sub_020A67E8             @ 020A70CC c5fdffeb
    mov      r0, #1                   @ 020A70D0 0100a0e3
    pop      {r4, pc}                 @ 020A70D4 1080bde8

@ ======================================================================
@ sub_020A70D8  [arm]  addr=0x020A70D8 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A70D8:
    .arm
    push     {r3, r4, r5, lr}         @ 020A70D8 38402de9
    mov      r5, r2                   @ 020A70DC 0250a0e1
    cmp      r1, #0x30                @ 020A70E0 300051e3
    movhs    r0, #0                   @ 020A70E4 0000a023
    pophs    {r3, r4, r5, pc}         @ 020A70E8 3880bd28
    add      r2, r0, #4               @ 020A70EC 042080e2
    mov      r0, #0x88                @ 020A70F0 8800a0e3
    mla      r4, r1, r0, r2           @ 020A70F4 912024e0
    mov      r0, r4                   @ 020A70F8 0400a0e1
    bl       sub_020A67B4             @ 020A70FC acfdffeb
    cmp      r0, #0                   @ 020A7100 000050e3
    moveq    r0, #0                   @ 020A7104 0000a003
    popeq    {r3, r4, r5, pc}         @ 020A7108 3880bd08
    ldr      r0, [r4, #8]             @ 020A710C 080094e5
    tst      r0, #0x10                @ 020A7110 100010e3
    moveq    r0, #0                   @ 020A7114 0000a003
    strne    r5, [r4, #0x78]          @ 020A7118 78508415
    movne    r0, #1                   @ 020A711C 0100a013
    pop      {r3, r4, r5, pc}         @ 020A7120 3880bde8

@ ======================================================================
@ sub_020A7124  [arm]  addr=0x020A7124 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7124:
    .arm
    push     {r4, lr}                 @ 020A7124 10402de9
    mov      r4, r0                   @ 020A7128 0040a0e1
    ldr      r0, [r4, #8]             @ 020A712C 080094e5
    tst      r1, #0x4000              @ 020A7130 010911e3
    orr      r0, r0, r1               @ 020A7134 010080e1
    str      r0, [r4, #8]             @ 020A7138 080084e5
    popeq    {r4, pc}                 @ 020A713C 1080bd08
    mov      r0, #0x12c               @ 020A7140 4b0fa0e3
    bl       sub_020791F4             @ 020A7144 2a48ffeb
    str      r0, [r4, #0x84]          @ 020A7148 840084e5
    pop      {r4, pc}                 @ 020A714C 1080bde8

@ ======================================================================
@ sub_020A7150  [arm]  addr=0x020A7150 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7150:
    .arm
    ldr      r2, [r0, #8]             @ 020A7150 082090e5
    mvn      r1, r1                   @ 020A7154 0110e0e1
    and      r1, r2, r1               @ 020A7158 011002e0
    str      r1, [r0, #8]             @ 020A715C 081080e5
    bx       lr                       @ 020A7160 1eff2fe1

@ ======================================================================
@ sub_020A7164  [arm]  addr=0x020A7164 size=0xF4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7164:
    .arm
    push     {r4, r5, r6, lr}         @ 020A7164 70402de9
    sub      sp, sp, #0x18            @ 020A7168 18d04de2
    mov      r5, r0                   @ 020A716C 0050a0e1
    .thumb
loc_020A7170:
    str      r1, [r0]                 @ 020A7170 0160
    b        loc_020A74B6             @ 020A7172 a0e1
    .word    0xE1A04002          @ 020A7174
    .word    0xEBFFFD8D          @ 020A7178
    .word    0xE3500000          @ 020A717C
    .word    0x0A000003          @ 020A7180
    .word    0xE1A00006          @ 020A7184
    .word    0xEBFFFD89          @ 020A7188
    .word    0xE3500000          @ 020A718C
    .word    0x1A000002          @ 020A7190
    .word    0xE28DD018          @ 020A7194
    .word    0xE3A00000          @ 020A7198
    .word    0xE8BD8070          @ 020A719C
    .word    0xE5950008          @ 020A71A0
    .word    0xE3100020          @ 020A71A4
    .word    0x128DD018          @ 020A71A8
    .word    0xE3A00000          @ 020A71AC
    .word    0x18BD8070          @ 020A71B0
    .word    0xE5962028          @ 020A71B4
    .word    0xE5951028          @ 020A71B8
    .word    0xE58D0014          @ 020A71BC
    .word    0xE0523001          @ 020A71C0
    .word    0xE596202C          @ 020A71C4
    .word    0xE595102C          @ 020A71C8
    .word    0xE58D300C          @ 020A71CC
    .word    0xE0421001          @ 020A71D0
    .word    0xE58D1010          @ 020A71D4
    .word    0x1A000002          @ 020A71D8
    .word    0xE3510000          @ 020A71DC
    .word    0x028DD018          @ 020A71E0
    .word    0x08BD8070          @ 020A71E4
    .word    0xE28D6000          @ 020A71E8
    .word    0xE5950040          @ 020A71EC
    .word    0xE1A01006          @ 020A71F0
    .word    0xEBFFFCFA          @ 020A71F4
    .word    0xE28D500C          @ 020A71F8
    .word    0xE1A00005          @ 020A71FC
    .word    0xE1A01005          @ 020A7200
    .word    0xEBFD6890          @ 020A7204
    .word    0xE1A00006          @ 020A7208
    .word    0xE1A01006          @ 020A720C
    .word    0xEBFD688D          @ 020A7210
    .word    0xE1A00005          @ 020A7214
    .word    0xE1A01006          @ 020A7218
    .word    0xEBFD6843          @ 020A721C
    .word    0xEBFD6935          @ 020A7220
    .word    0xE1A02704          @ 020A7224
    .word    0xE59F3024          @ 020A7228
    .word    0xE1A01FA2          @ 020A722C
    .word    0xE0C52293          @ 020A7230
    .word    0xE0855704          @ 020A7234
    .word    0xE0815345          @ 020A7238
    .word    0xE1A01805          @ 020A723C
    .word    0xE1500821          @ 020A7240
    .word    0x33A00001          @ 020A7244
loc_020A7248:
    movs     r0, r0                   @ 020A7248 0000
    movs     r3, #0xa0                @ 020A724A a023
    beq      loc_020A7280             @ 020A724C 18d0
    b        loc_020A776C             @ 020A724E 8de2
    .word    0xE8BD8070          @ 020A7250
    .word    0xB60B60B7          @ 020A7254

@ ======================================================================
@ sub_020A7258  [arm]  addr=0x020A7258 size=0x4E  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 3 known site(s)
@ ======================================================================
sub_020A7258:
    .arm
    push     {r4, r5, r6, lr}         @ 020A7258 70402de9
    mov      r5, r0                   @ 020A725C 0050a0e1
    mov      r4, r1                   @ 020A7260 0140a0e1
    mov      r6, r2                   @ 020A7264 0260a0e1
    bl       sub_020A67B4             @ 020A7268 51fdffeb
    cmp      r0, #0                   @ 020A726C 000050e3
    moveq    r0, #0                   @ 020A7270 0000a003
    popeq    {r4, r5, r6, pc}         @ 020A7274 7080bd08
    mvn      r0, #0                   @ 020A7278 0000e0e3
    cmp      r4, r0                   @ 020A727C 000054e1
    .thumb
loc_020A7280:
    movs     r0, r0                   @ 020A7280 0000
    lsls     r6, r2, #5               @ 020A7282 5601
    movs     r2, r1                   @ 020A7284 0a00
    subs     r0, r0, r0               @ 020A7286 001a
    lsls     r2, r7, #0x17            @ 020A7288 fa05
    b        loc_020A7638             @ 020A728A d5e1
    .word    0xEBFFFC9E          @ 020A728C
    .hword   0x1008              @ 020A7290
loc_020A7292:
    b        loc_020A6DC0             @ 020A7292 95e5
    .word    0xE5850040          @ 020A7294
    .word    0xE3500000          @ 020A7298
    .word    0xB3A00004          @ 020A729C
    .word    0xE3C11020          @ 020A72A0
    .hword   0x0040              @ 020A72A4

@ ======================================================================
@ thunk_020A72A6  [thumb]  addr=0x020A72A6 size=0x9E  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020A72A6:
    .thumb
    push     {r0, r2, r7, lr}         @ 020A72A6 85b5
    movs     r1, r0                   @ 020A72A8 0100
loc_020A72AA:
    b        loc_020A79EE             @ 020A72AA a0e3
    .word    0xE5851008          @ 020A72AC
    .word    0xE8BD8070          @ 020A72B0
    .word    0xE3540008          @ 020A72B4
    .word    0x3A000008          @ 020A72B8
    .word    0xE1D505B8          @ 020A72BC
    .word    0xE3100001          @ 020A72C0
    .word    0x0A000001          @ 020A72C4
    .word    0xE1D505FA          @ 020A72C8
    .word    0xEA000000          @ 020A72CC
    .word    0xE5950044          @ 020A72D0
    .word    0xEBFFFC8C          @ 020A72D4
    .word    0xE1B04000          @ 020A72D8
    .word    0x43A04004          @ 020A72DC
    .word    0xE3560000          @ 020A72E0
    .word    0xAA000008          @ 020A72E4
    .word    0xE1D505B8          @ 020A72E8
    .word    0xE3100001          @ 020A72EC
    .word    0x0A000001          @ 020A72F0
    .word    0xE1D505FA          @ 020A72F4
    .word    0xEA000000          @ 020A72F8
    .word    0xE5950044          @ 020A72FC
    .word    0xEBFFFC9C          @ 020A7300
    .word    0xE1B06000          @ 020A7304
    .word    0x43A06001          @ 020A7308
    .word    0xE1D515B8          @ 020A730C
    .word    0xE5952008          @ 020A7310
    .word    0xE1A00006          @ 020A7314
    .word    0xE3823020          @ 020A7318
    .word    0xE3812001          @ 020A731C
    .word    0xE1A01004          @ 020A7320
    .word    0xE5853008          @ 020A7324
    .word    0xE1C525B8          @ 020A7328
    .word    0xEBFFFC60          @ 020A732C
    .word    0xE3E01000          @ 020A7330
    .word    0xE1C505BA          @ 020A7334
    .word    0xE1C515BC          @ 020A7338
    .word    0xE3A00001          @ 020A733C
    .word    0xE8BD8070          @ 020A7340

@ ======================================================================
@ sub_020A7344  [arm]  addr=0x020A7344 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: memcpy_020A664C, sub_020A7258
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7344:
    .arm
    push     {r3, r4, r5, lr}         @ 020A7344 38402de9
    mov      r5, r0                   @ 020A7348 0050a0e1
    mov      r0, r1                   @ 020A734C 0100a0e1
    mov      r4, r3                   @ 020A7350 0340a0e1
    mov      r1, r2                   @ 020A7354 0210a0e1
    bl       memcpy_020A664C          @ 020A7358 bbfcffeb
    mov      r1, r0                   @ 020A735C 0010a0e1
    mov      r0, r5                   @ 020A7360 0500a0e1
    mov      r2, r4                   @ 020A7364 0420a0e1
    bl       sub_020A7258             @ 020A7368 baffffeb
    pop      {r3, r4, r5, pc}         @ 020A736C 3880bde8

@ ======================================================================
@ sub_020A7370  [arm]  addr=0x020A7370 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7370:
    .arm
    push     {r4, r5, r6, lr}         @ 020A7370 70402de9
    mov      r6, r0                   @ 020A7374 0060a0e1
    mov      r5, r1                   @ 020A7378 0150a0e1
    mov      r4, r2                   @ 020A737C 0240a0e1
    bl       sub_020A67B4             @ 020A7380 0bfdffeb
    cmp      r0, #0                   @ 020A7384 000050e3
    moveq    r0, #0                   @ 020A7388 0000a003
    popeq    {r4, r5, r6, pc}         @ 020A738C 7080bd08
    ldrh     r0, [r6, #0x58]          @ 020A7390 b805d6e1
    ldr      r1, [r6, #8]             @ 020A7394 081096e5
    strh     r5, [r6, #0x5a]          @ 020A7398 ba55c6e1
    orr      r1, r1, #0x20            @ 020A739C 201081e3
    orr      r0, r0, #1               @ 020A73A0 010080e3
    str      r1, [r6, #8]             @ 020A73A4 081086e5
    strh     r0, [r6, #0x58]          @ 020A73A8 b805c6e1
    strh     r4, [r6, #0x5c]          @ 020A73AC bc45c6e1
    mov      r0, #1                   @ 020A73B0 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020A73B4 7080bde8

@ ======================================================================
@ math_020A73B8  [arm]  addr=0x020A73B8 size=0xF0  category=math (inferred)
@   - Uses multiply instructions
@   - Calls: sub_020A67B4, math_0200144C
@   - Called from 1 known site(s)
@ ======================================================================
math_020A73B8:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020A73B8 f0402de9
    sub      sp, sp, #0xc             @ 020A73BC 0cd04de2
    mov      r6, r0                   @ 020A73C0 0060a0e1
    mov      r7, r1                   @ 020A73C4 0170a0e1
    mov      r5, r2                   @ 020A73C8 0250a0e1
    mov      r4, r3                   @ 020A73CC 0340a0e1
    bl       sub_020A67B4             @ 020A73D0 f7fcffeb
    cmp      r0, #0                   @ 020A73D4 000050e3
    addeq    sp, sp, #0xc             @ 020A73D8 0cd08d02
    moveq    r0, #0                   @ 020A73DC 0000a003
    popeq    {r4, r5, r6, r7, pc}     @ 020A73E0 f080bd08
    ldr      r0, [r6, #0x28]          @ 020A73E4 280096e5
    lsl      r3, r7, #0xc             @ 020A73E8 0736a0e1
    cmp      r0, r7, lsl #12          @ 020A73EC 070650e1
    ldreq    r0, [r6, #0x2c]          @ 020A73F0 2c009605
    cmpeq    r0, r5, lsl #12          @ 020A73F4 05065001
    addeq    sp, sp, #0xc             @ 020A73F8 0cd08d02
    moveq    r0, #1                   @ 020A73FC 0100a003
    popeq    {r4, r5, r6, r7, pc}     @ 020A7400 f080bd08
    ldrh     r2, [r6, #0x58]          @ 020A7404 b825d6e1
    lsl      r1, r5, #0xc             @ 020A7408 0516a0e1
    ldr      r0, [r6, #0x28]          @ 020A740C 280096e5
    orr      r2, r2, #2               @ 020A7410 022082e3
    strh     r2, [r6, #0x58]          @ 020A7414 b825c6e1
    str      r3, [r6, #0x60]          @ 020A7418 603086e5
    str      r1, [r6, #0x64]          @ 020A741C 641086e5
    subs     r0, r3, r0               @ 020A7420 000053e0
    str      r0, [sp]                 @ 020A7424 00008de5
    rsbmi    r0, r0, #0               @ 020A7428 00006042
    strmi    r0, [sp]                 @ 020A742C 00008d45
    ldr      r1, [r6, #0x64]          @ 020A7430 641096e5
    ldr      r0, [r6, #0x2c]          @ 020A7434 2c0096e5
    mov      r5, #0                   @ 020A7438 0050a0e3
    subs     r0, r1, r0               @ 020A743C 000051e0
    str      r0, [sp, #4]             @ 020A7440 04008de5
    rsbmi    r0, r0, #0               @ 020A7444 00006042
    strmi    r0, [sp, #4]             @ 020A7448 04008d45
    add      r0, sp, #0               @ 020A744C 00008de2
    mov      r1, r0                   @ 020A7450 0010a0e1
    str      r5, [sp, #8]             @ 020A7454 08508de5
    bl       math_0200144C            @ 020A7458 fb67fdeb
    cmp      r4, #0                   @ 020A745C 000054e3
    ldr      r1, [sp]                 @ 020A7460 00109de5
    movlt    r4, r5                   @ 020A7464 0540a0b1
    smull    r3, r2, r1, r4           @ 020A7468 9134c2e0
    adds     r3, r3, #0x800           @ 020A746C 023b93e2
    adc      r1, r2, #0               @ 020A7470 0010a2e2
    lsr      r2, r3, #0xc             @ 020A7474 2326a0e1
    orr      r2, r2, r1, lsl #20      @ 020A7478 012a82e1
    str      r2, [r6, #0x68]          @ 020A747C 682086e5
    ldr      r1, [sp, #4]             @ 020A7480 04109de5
    mov      r0, #1                   @ 020A7484 0100a0e3
    smull    r3, r2, r1, r4           @ 020A7488 9134c2e0
    adds     r3, r3, #0x800           @ 020A748C 023b93e2
    adc      r1, r2, #0               @ 020A7490 0010a2e2
    lsr      r2, r3, #0xc             @ 020A7494 2326a0e1
    orr      r2, r2, r1, lsl #20      @ 020A7498 012a82e1
    str      r2, [r6, #0x6c]          @ 020A749C 6c2086e5
    add      sp, sp, #0xc             @ 020A74A0 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020A74A4 f080bde8

@ ======================================================================
@ sub_020A74A8  [arm]  addr=0x020A74A8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A74A8:
    .arm
    push     {r4, lr}                 @ 020A74A8 10402de9
    mov      r4, r0                   @ 020A74AC 0040a0e1
    bl       sub_020A67B4             @ 020A74B0 bffcffeb
    cmp      r0, #0                   @ 020A74B4 000050e3
    moveq    r0, #0                   @ 020A74B8 0000a003
    popeq    {r4, pc}                 @ 020A74BC 1080bd08
    ldrh     r3, [r4, #0x58]          @ 020A74C0 b835d4e1
    ldr      r0, [pc, #0x2c]          @ 020A74C4 2c009fe5
    ldr      r2, [r4, #0x28]          @ 020A74C8 282094e5
    ldr      r1, [r4, #0x2c]          @ 020A74CC 2c1094e5
    and      ip, r3, r0               @ 020A74D0 00c003e0
    ldr      r3, [r4, #0x1c]          @ 020A74D4 1c3094e5
    ldr      r0, [pc, #0x1c]          @ 020A74D8 1c009fe5
    strh     ip, [r4, #0x58]          @ 020A74DC b8c5c4e1
    and      r0, r3, r0               @ 020A74E0 000003e0
    str      r0, [r4, #0x1c]          @ 020A74E4 1c0084e5
    str      r2, [r4, #0x30]          @ 020A74E8 302084e5
    str      r1, [r4, #0x34]          @ 020A74EC 341084e5
    mov      r0, #1                   @ 020A74F0 0100a0e3
    pop      {r4, pc}                 @ 020A74F4 1080bde8
    .word    0x0000FFFD          @ 020A74F8
    .word    0xFFFEFFFC          @ 020A74FC

@ ======================================================================
@ sub_020A7500  [arm]  addr=0x020A7500 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7500:
    .arm
    push     {r4, r5, r6, lr}         @ 020A7500 70402de9
    mov      r6, r0                   @ 020A7504 0060a0e1
    mov      r5, r1                   @ 020A7508 0150a0e1
    mov      r4, r2                   @ 020A750C 0240a0e1
    bl       sub_020A67B4             @ 020A7510 a7fcffeb
    cmp      r0, #0                   @ 020A7514 000050e3
    moveq    r0, #0                   @ 020A7518 0000a003
    .thumb
    strh     r0, [r6, #2]             @ 020A751C 7080
    lsrs     r5, r7, #2               @ 020A751E bd08
    movs     r0, r0                   @ 020A7520 0000
    b        loc_020A7BD0             @ 020A7522 55e3
    .word    0x15960028          @ 020A7524
    .word    0x11A00640          @ 020A7528
    .word    0x15850000          @ 020A752C
    .word    0xE3540000          @ 020A7530
    .word    0x1596002C          @ 020A7534
    .word    0x11A00640          @ 020A7538
    .word    0x15840000          @ 020A753C
    .word    0xE3A00001          @ 020A7540
    .word    0xE8BD8070          @ 020A7544

@ ======================================================================
@ sub_020A7548  [arm]  addr=0x020A7548 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4, sub_020A650C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7548:
    .arm
    push     {r4, lr}                 @ 020A7548 10402de9
    mov      r4, r0                   @ 020A754C 0040a0e1
    bl       sub_020A67B4             @ 020A7550 97fcffeb
    cmp      r0, #0                   @ 020A7554 000050e3
    mvneq    r0, #0                   @ 020A7558 0000e003
    popeq    {r4, pc}                 @ 020A755C 1080bd08
    ldr      r0, [r4, #0x44]          @ 020A7560 440094e5
    bl       sub_020A650C             @ 020A7564 e8fbffeb
    pop      {r4, pc}                 @ 020A7568 1080bde8
    .word    0xE59FC000          @ 020A756C
    .word    0xE12FFF1C          @ 020A7570
    .word    0x020A7E7C          @ 020A7574 | func pointer -> sub_020A7E7C

@ ======================================================================
@ sub_020A7578  [arm]  addr=0x020A7578 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7578:
    .arm
    push     {r4, lr}                 @ 020A7578 10402de9
    mov      r4, r0                   @ 020A757C 0040a0e1
    bl       sub_020A67B4             @ 020A7580 8bfcffeb
    cmp      r0, #0                   @ 020A7584 000050e3
    moveq    r0, #1                   @ 020A7588 0100a003
    popeq    {r4, pc}                 @ 020A758C 1080bd08
    ldr      r0, [r4, #0x18]          @ 020A7590 180094e5
    cmn      r0, #1                   @ 020A7594 010070e3
    moveq    r0, #1                   @ 020A7598 0100a003
    movne    r0, #0                   @ 020A759C 0000a013
    pop      {r4, pc}                 @ 020A75A0 1080bde8

@ ======================================================================
@ sub_020A75A4  [arm]  addr=0x020A75A4 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A75A4:
    .arm
    push     {r4, lr}                 @ 020A75A4 10402de9
    movs     r4, r0                   @ 020A75A8 0040b0e1
    moveq    r0, #0                   @ 020A75AC 0000a003
    popeq    {r4, pc}                 @ 020A75B0 1080bd08
    cmp      r1, #0                   @ 020A75B4 000051e3
    ldr      r0, [r4, #0x1c]          @ 020A75B8 1c0094e5
    bne      loc_020A75E8             @ 020A75BC 0900001a
    tst      r0, #0x20                @ 020A75C0 200010e3
    bne      loc_020A7610             @ 020A75C4 1100001a
    ldr      r0, [r4, #0x14]          @ 020A75C8 140094e5
    cmn      r0, #1                   @ 020A75CC 010070e3
    beq      loc_020A75DC             @ 020A75D0 0100000a
    mov      r1, #2                   @ 020A75D4 0210a0e3
    bl       obj_flags_set            @ 020A75D8 a976ffeb
loc_020A75DC:
    ldr      r0, [r4, #0x1c]          @ 020A75DC 1c0094e5
    orr      r0, r0, #0x20            @ 020A75E0 200080e3
    b        loc_020A760C             @ 020A75E4 080000ea
    .thumb
loc_020A75E8:
    movs     r0, r4                   @ 020A75E8 2000
    b        loc_020A7C0E             @ 020A75EA 10e3
    .word    0x0A000007          @ 020A75EC
    .word    0xE5940014          @ 020A75F0
    .word    0xE3700001          @ 020A75F4
    .word    0x0A000001          @ 020A75F8
    .word    0xE3A01002          @ 020A75FC
    .word    0xEBFF76A9          @ 020A7600
    .word    0xE594001C          @ 020A7604
loc_020A7608:
    movs     r0, r4                   @ 020A7608 2000
    b        loc_020A7D8E             @ 020A760A c0e3
    .arm
loc_020A760C:
    str      r0, [r4, #0x1c]          @ 020A760C 1c0084e5
loc_020A7610:
    mov      r0, #1                   @ 020A7610 0100a0e3
    pop      {r4, pc}                 @ 020A7614 1080bde8

@ ======================================================================
@ sub_020A7618  [arm]  addr=0x020A7618 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7618:
    .arm
    push     {r4, lr}                 @ 020A7618 10402de9
    movs     r4, r0                   @ 020A761C 0040b0e1
    moveq    r0, #0                   @ 020A7620 0000a003
    popeq    {r4, pc}                 @ 020A7624 1080bd08
    cmp      r1, #0                   @ 020A7628 000051e3
    ldr      r0, [r4, #0x1c]          @ 020A762C 1c0094e5
    bne      loc_020A7660             @ 020A7630 0a00001a
    tst      r0, #0x40                @ 020A7634 400010e3
    .thumb
loc_020A7638:
    movs     r3, r2                   @ 020A7638 1300
    subs     r0, r0, r0               @ 020A763A 001a
    movs     r4, r2                   @ 020A763C 1400
    b        loc_020A716A             @ 020A763E 94e5
    .word    0xE3700001          @ 020A7640
    .word    0x0A000002          @ 020A7644
    .word    0xE5940010          @ 020A7648
    .word    0xE3A01002          @ 020A764C
    .word    0xEBFF768B          @ 020A7650
    .word    0xE594001C          @ 020A7654
    .word    0xE3800040          @ 020A7658
    .word    0xEA000009          @ 020A765C
    .arm
loc_020A7660:
    tst      r0, #0x40                @ 020A7660 400010e3
    beq      loc_020A768C             @ 020A7664 0800000a
    ldr      r0, [r4, #0x14]          @ 020A7668 140094e5
    cmn      r0, #1                   @ 020A766C 010070e3
    beq      loc_020A7680             @ 020A7670 0200000a
    ldr      r0, [r4, #0x10]          @ 020A7674 100094e5
    mov      r1, #2                   @ 020A7678 0210a0e3
    bl       obj_flags_clear          @ 020A767C 8a76ffeb
loc_020A7680:
    ldr      r0, [r4, #0x1c]          @ 020A7680 1c0094e5
    bic      r0, r0, #0x40            @ 020A7684 4000c0e3
    str      r0, [r4, #0x1c]          @ 020A7688 1c0084e5
    .thumb
loc_020A768C:
    movs     r1, r0                   @ 020A768C 0100
    b        loc_020A7DD2             @ 020A768E a0e3
    .word    0xE8BD8010          @ 020A7690

@ ======================================================================
@ sub_020A7694  [arm]  addr=0x020A7694 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920, sub_0208AEC0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7694:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 020A7694 f0432de9
    sub      sp, sp, #0xc             @ 020A7698 0cd04de2
    mov      sb, r0                   @ 020A769C 0090a0e1
    mov      r8, r1                   @ 020A76A0 0180a0e1
    mov      r7, r2                   @ 020A76A4 0270a0e1
    mov      r6, r3                   @ 020A76A8 0360a0e1
    mov      r5, #0                   @ 020A76AC 0050a0e3
    bl       sub_020A6920             @ 020A76B0 9afcffeb
    movs     r4, r0                   @ 020A76B4 0040b0e1
    addeq    sp, sp, #0xc             @ 020A76B8 0cd08d02
    moveq    r0, r5                   @ 020A76BC 0500a001
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 020A76C0 f083bd08
    ldr      r0, [r4, #0x50]          @ 020A76C4 500094e5
    cmp      r0, #0                   @ 020A76C8 000050e3
    addne    sp, sp, #0xc             @ 020A76CC 0cd08d12
    movne    r0, r5                   @ 020A76D0 0500a011
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 020A76D4 f083bd18
    lsr      r2, r8, #0x1f            @ 020A76D8 a82fa0e1
    asr      r0, r8, #2               @ 020A76DC 4801a0e1
    rsb      r1, r2, r8, lsl #29      @ 020A76E0 881e62e0
    add      r0, r8, r0, lsr #29      @ 020A76E4 a00e88e0
    add      r1, r2, r1, ror #29      @ 020A76E8 e11e82e0
    asr      r2, r0, #3               @ 020A76EC c021a0e1
    lsl      r0, r1, #1               @ 020A76F0 8100a0e1
    and      r1, r2, #0xff            @ 020A76F4 ff1002e2
    and      r2, r0, #0xff            @ 020A76F8 ff2000e2
    lsl      r0, r1, #8               @ 020A76FC 0104a0e1
    ldr      r3, [sb]                 @ 020A7700 003099e5
    ldr      r1, [pc, #0x48]          @ 020A7704 48109fe5
    cmp      r3, #1                   @ 020A7708 010053e3
    lsl      r3, r6, #0xc             @ 020A770C 0636a0e1
    str      r1, [sp]                 @ 020A7710 00108de5
    add      r0, r0, #0x100           @ 020A7714 010c80e2
    str      r3, [sp, #4]             @ 020A7718 04308de5
    ldr      r6, [sp, #0x28]          @ 020A771C 28609de5
    moveq    r5, #2                   @ 020A7720 0250a003
    lsl      r1, r0, #0x10            @ 020A7724 0018a0e1
    lsl      r2, r2, #4               @ 020A7728 0222a0e1
    add      r1, r2, r1, lsr #16      @ 020A772C 211882e0
    mov      r0, r5                   @ 020A7730 0500a0e1
    mov      r3, r7                   @ 020A7734 0730a0e1
    mov      r2, #0x20                @ 020A7738 2020a0e3
    str      r6, [sp, #8]             @ 020A773C 08608de5
    bl       sub_0208AEC0             @ 020A7740 de8dffeb
    str      r0, [r4, #0x50]          @ 020A7744 500084e5
    mov      r0, #1                   @ 020A7748 0100a0e3
    add      sp, sp, #0xc             @ 020A774C 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 020A7750 f083bde8
    .word    0x00007FFF          @ 020A7754

@ ======================================================================
@ sub_020A7758  [arm]  addr=0x020A7758 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7758:
    .arm
    push     {r3, lr}                 @ 020A7758 08402de9
    bl       sub_020A6920             @ 020A775C 6ffcffeb
    cmp      r0, #0                   @ 020A7760 000050e3
    moveq    r0, #1                   @ 020A7764 0100a003
    popeq    {r3, pc}                 @ 020A7768 0880bd08
    .thumb
loc_020A776C:
    lsls     r0, r2, #1               @ 020A776C 5000
    b        loc_020A7292             @ 020A776E 90e5
    .word    0xE3500000          @ 020A7770
    .word    0x03A00001          @ 020A7774
    .word    0x13A00000          @ 020A7778
    .word    0xE8BD8008          @ 020A777C

@ ======================================================================
@ sub_020A7780  [arm]  addr=0x020A7780 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7780:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020A7780 f8432de9
    movs     r8, r1                   @ 020A7784 0180b0e1
    movmi    r8, #0                   @ 020A7788 0080a043
    movmi    r5, #0x30                @ 020A778C 3050a043
    addpl    r5, r8, #1               @ 020A7790 01508852
    mov      sb, r0                   @ 020A7794 0090a0e1
    mov      r7, r2                   @ 020A7798 0270a0e1
    mov      r6, r3                   @ 020A779C 0360a0e1
    cmp      r8, r5                   @ 020A77A0 050058e1
    bge      loc_020A77EC             @ 020A77A4 100000aa
    mvn      r4, #0                   @ 020A77A8 0040e0e3

@ ======================================================================
@ sub_020A77AC  [arm]  addr=0x020A77AC size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A6920, sub_020852CC, sub_020A77AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A77AC:
    .arm
    mov      r0, sb                   @ 020A77AC 0900a0e1
    mov      r1, r8                   @ 020A77B0 0810a0e1
    bl       sub_020A6920             @ 020A77B4 59fcffeb
    cmp      r0, #0                   @ 020A77B8 000050e3
    ldrne    r0, [r0, #0x10]          @ 020A77BC 10009015
    cmpne    r0, r4                   @ 020A77C0 04005011
    beq      loc_020A77E0             @ 020A77C4 0500000a
    mov      r1, r7                   @ 020A77C8 0710a0e1
    mov      r2, r6                   @ 020A77CC 0620a0e1
    bl       sub_020852CC             @ 020A77D0 bd76ffeb
    cmp      r0, #0                   @ 020A77D4 000050e3
    movne    r0, r8                   @ 020A77D8 0800a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020A77DC f883bd18
loc_020A77E0:
    add      r8, r8, #1               @ 020A77E0 018088e2
    cmp      r8, r5                   @ 020A77E4 050058e1
    blt      sub_020A77AC             @ 020A77E8 efffffba
loc_020A77EC:
    mvn      r0, #0                   @ 020A77EC 0000e0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020A77F0 f883bde8

@ ======================================================================
@ sub_020A77F4  [arm]  addr=0x020A77F4 size=0x38C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A77F4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020A77F4 f8432de9
    sub      sp, sp, #0x28            @ 020A77F8 28d04de2
    mov      r7, r0                   @ 020A77FC 0070a0e1
    mov      r6, r1                   @ 020A7800 0160a0e1
    mov      r5, r2                   @ 020A7804 0250a0e1
    mov      r4, r3                   @ 020A7808 0340a0e1
    mov      r8, #0                   @ 020A780C 0080a0e3
    bl       sub_020A67B4             @ 020A7810 e7fbffeb
    cmp      r0, #0                   @ 020A7814 000050e3
    addne    sp, sp, #0x28            @ 020A7818 28d08d12
    movne    r0, r8                   @ 020A781C 0800a011
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020A7820 f883bd18
    ldr      r0, [r4, #4]             @ 020A7824 040094e5
    tst      r0, #0x1000              @ 020A7828 010a10e3
    ldr      r0, [r4]                 @ 020A782C 000094e5
    mvnne    r1, #0                   @ 020A7830 0010e013
    strne    r1, [r7]                 @ 020A7834 00108715
    .thumb
    movs     r4, r0                   @ 020A7838 0400
    asrs     r7, r0, #0x16            @ 020A783A 8715
    movs     r0, r3                   @ 020A783C 1800
    subs     r0, r0, r0               @ 020A783E 001a
    .word    0xEBFFFBA1          @ 020A7840
    .word    0xE3E09000          @ 020A7844
    .word    0xE8870201          @ 020A7848
    .word    0xEB0013E1          @ 020A784C
    .word    0xE3500000          @ 020A7850
    .word    0x03A01F5E          @ 020A7854
    .word    0x03A000C4          @ 020A7858
    .word    0x05871000          @ 020A785C
    .word    0x05870004          @ 020A7860
    .word    0x0A00000E          @ 020A7864
    .word    0xE5900004          @ 020A7868
    .word    0xE3500000          @ 020A786C
    .word    0x0A000007          @ 020A7870
    .word    0xE1D010F0          @ 020A7874
    .word    0xE5871004          @ 020A7878
    .word    0xE3510000          @ 020A787C
    .word    0xBA000002          @ 020A7880
    .word    0xE2690EBD          @ 020A7884
    .word    0xE1510000          @ 020A7888
    .word    0xBA000004          @ 020A788C
    .word    0xEAFFFFFF          @ 020A7890
    .word    0xE3A01F5E          @ 020A7894
    .word    0xE3A000C4          @ 020A7898
    .word    0xE5871000          @ 020A789C
    .word    0xE5870004          @ 020A78A0
    .word    0xE5940008          @ 020A78A4
    .word    0xE3E03000          @ 020A78A8
    .word    0xE1A02600          @ 020A78AC
    .word    0xE594C004          @ 020A78B0
    .word    0xE594000C          @ 020A78B4
    .word    0xE59D9048          @ 020A78B8
    .word    0xE1A00600          @ 020A78BC
    .word    0xE3881102          @ 020A78C0
    .word    0xE31C0020          @ 020A78C4
    .word    0xE587C008          @ 020A78C8
    .word    0xE587900C          @ 020A78CC
    .word    0xE5873010          @ 020A78D0
    .word    0xE5873014          @ 020A78D4
    .word    0xE5873018          @ 020A78D8
    .word    0xE587101C          @ 020A78DC
    .word    0xE5872020          @ 020A78E0
    .word    0xE5870024          @ 020A78E4
    .word    0xE5872028          @ 020A78E8
    .word    0xE587002C          @ 020A78EC
    .word    0xE5870034          @ 020A78F0
    .word    0xE5872030          @ 020A78F4
    .word    0xE5878038          @ 020A78F8
    .word    0xE587803C          @ 020A78FC
    .word    0xE5940010          @ 020A7900
    .word    0x15873040          @ 020A7904
    .word    0x1A000001          @ 020A7908
    .word    0xE5870040          @ 020A790C
    .word    0xEBFFFAE0          @ 020A7910
    .word    0xE5941014          @ 020A7914
    .word    0xE3A08000          @ 020A7918
    .word    0xE5870044          @ 020A791C
    .word    0xE5940018          @ 020A7920
    .word    0xE594900C          @ 020A7924
    .word    0xE1C784B8          @ 020A7928
    .word    0xE1C784BA          @ 020A792C
    .word    0xE1C784BC          @ 020A7930
    .word    0xE1C784BE          @ 020A7934
    .word    0xE5878050          @ 020A7938
    .word    0xE5C70054          @ 020A793C
    .word    0xE5C71055          @ 020A7940
    .word    0xE3883005          @ 020A7944
    .word    0xE594C008          @ 020A7948
    .word    0xE58D900C          @ 020A794C
    .word    0xE58D3004          @ 020A7950
    .word    0xE1A02181          @ 020A7954
    .word    0xE58DC008          @ 020A7958
    .word    0xE597C044          @ 020A795C
    .word    0xE3500002          @ 020A7960
    .word    0xE3833E12          @ 020A7964
    .word    0xE3A09001          @ 020A7968
    .word    0xE20210FF          @ 020A796C
    .word    0x059D004C          @ 020A7970
    .word    0xE351007F          @ 020A7974
    .word    0xE5CD201C          @ 020A7978
    .word    0x23A0107F          @ 020A797C
    .word    0xE58DC014          @ 020A7980
    .word    0xE5CD9024          @ 020A7984
    .word    0xE58D3004          @ 020A7988
    .word    0x25CD101C          @ 020A798C
    .word    0x2A000001          @ 020A7990
    .word    0xE3510000          @ 020A7994
    .word    0x05CD801C          @ 020A7998
    .word    0xE3500000          @ 020A799C
    .word    0x1A000005          @ 020A79A0
    .word    0xE59D1004          @ 020A79A4
    .word    0xE3A00002          @ 020A79A8
    .word    0xE3811040          @ 020A79AC
    .word    0xE58D1004          @ 020A79B0
    .word    0xE5CD001D          @ 020A79B4
    .word    0xEA000005          @ 020A79B8
    .word    0xE3500001          @ 020A79BC
    .word    0x059D1004          @ 020A79C0
    .word    0x03A00003          @ 020A79C4
    .word    0x03811040          @ 020A79C8
    .word    0x058D1004          @ 020A79CC
    .word    0x05CD001D          @ 020A79D0
    .word    0xE5960000          @ 020A79D4
    .word    0xE1A02FA5          @ 020A79D8
    .word    0xE3500000          @ 020A79DC
    .word    0xE28D3004          @ 020A79E0
    .word    0xE1A00145          @ 020A79E4
    .word    0xE0621E85          @ 020A79E8
    .hword   0x9000              @ 020A79EC
loc_020A79EE:
    b        loc_020A8132             @ 020A79EE a0e3
    .word    0xE58D3000          @ 020A79F0
    .word    0xE0821EE1          @ 020A79F4
    .word    0xE0850EA0          @ 020A79F8
    .word    0xE1A021C0          @ 020A79FC
    .word    0xE1A03081          @ 020A7A00
    .word    0x13A09001          @ 020A7A04
    .word    0xE5970004          @ 020A7A08
    .word    0xE1A01009          @ 020A7A0C
    .word    0xE20220FF          @ 020A7A10
    .word    0xE20330FF          @ 020A7A14
    .word    0xEBFF73E3          @ 020A7A18
    .word    0xE5870010          @ 020A7A1C
    .word    0xE3A01001          @ 020A7A20
    .word    0xEBFF76C1          @ 020A7A24
    .word    0xE1C704B8          @ 020A7A28
    .word    0xE5970010          @ 020A7A2C
    .word    0xE1A01008          @ 020A7A30
    .word    0xEBFF76BD          @ 020A7A34
    .word    0xE1C704BA          @ 020A7A38
    .word    0xE5970010          @ 020A7A3C
    .word    0xE3A01002          @ 020A7A40
    .word    0xEBFF76B9          @ 020A7A44
    .word    0xE1C704BC          @ 020A7A48
    .word    0xE5970010          @ 020A7A4C
    .word    0xE3A01003          @ 020A7A50
    .word    0xEBFF76B5          @ 020A7A54
    .word    0xE5971008          @ 020A7A58
    .word    0xE1C704BE          @ 020A7A5C
    .word    0xE3110001          @ 020A7A60
    .word    0x1A00001E          @ 020A7A64
    .word    0xE1D724F8          @ 020A7A68
    .word    0xE3A00000          @ 020A7A6C
    .word    0xE3520000          @ 020A7A70
    .word    0xDA00001A          @ 020A7A74
    .word    0xE3520003          @ 020A7A78
    .word    0xCA000018          @ 020A7A7C
    .word    0xE5DD101C          @ 020A7A80
    .word    0xE5CD8024          @ 020A7A84
    .word    0xE2811008          @ 020A7A88
    .word    0xE351007F          @ 020A7A8C
    .word    0xC3A0107F          @ 020A7A90
    .word    0xC5CD101C          @ 020A7A94
    .word    0xD5CD101C          @ 020A7A98
    .word    0xE5DD101C          @ 020A7A9C
    .word    0xE351007F          @ 020A7AA0
    .word    0x23A0007F          @ 020A7AA4
    .word    0x25CD001C          @ 020A7AA8
    .word    0x2A000001          @ 020A7AAC
    .word    0xE3510000          @ 020A7AB0
    .word    0x05CD001C          @ 020A7AB4
    .word    0xE58D2014          @ 020A7AB8
    .word    0xE28D5004          @ 020A7ABC
    .word    0xE1A01009          @ 020A7AC0
    .word    0xE3A000C2          @ 020A7AC4
    .word    0xE3A02000          @ 020A7AC8
    .word    0xE3A03008          @ 020A7ACC
    .word    0xE58D5000          @ 020A7AD0
    .word    0xEBFF73B4          @ 020A7AD4
    .word    0xE3A01004          @ 020A7AD8
    .word    0xE5870014          @ 020A7ADC
    .word    0xEBFF7567          @ 020A7AE0
    .word    0xE5970008          @ 020A7AE4
    .word    0xE3100008          @ 020A7AE8
    .word    0x0A000006          @ 020A7AEC
    .word    0xE5971028          @ 020A7AF0
    .word    0xE597202C          @ 020A7AF4
    .word    0xE1D734FA          @ 020A7AF8
    .word    0xE597000C          @ 020A7AFC
    .word    0xE1A01641          @ 020A7B00
    .word    0xE1A02642          @ 020A7B04
    .word    0xEB0002C1          @ 020A7B08
    .word    0xE5970008          @ 020A7B0C
    .word    0xE1C785B8          @ 020A7B10
    .word    0xE3100010          @ 020A7B14
    .word    0x0A000007          @ 020A7B18
    .word    0xE1D431FC          @ 020A7B1C
    .word    0xE1D421FE          @ 020A7B20
    .hword   0x12F0              @ 020A7B24
loc_020A7B26:
    b        loc_020A7ED2             @ 020A7B26 d4e1
    .word    0xE5940024          @ 020A7B28
    .word    0xE1C737B0          @ 020A7B2C
    .word    0xE1C727B2          @ 020A7B30
    .word    0xE1C717B4          @ 020A7B34
    .word    0xE5870078          @ 020A7B38
    .word    0xE5970008          @ 020A7B3C
    .word    0xE3E01000          @ 020A7B40
    .word    0xE3100080          @ 020A7B44
    .word    0x12860F61          @ 020A7B48
    .word    0xE5878080          @ 020A7B4C
    .word    0x12800B06          @ 020A7B50
    .word    0x15870080          @ 020A7B54
    .hword   0x0008              @ 020A7B58
loc_020A7B5A:
    b        loc_020A768C             @ 020A7B5A 97e5
    .word    0xE587107C          @ 020A7B5C
    .word    0xE3100901          @ 020A7B60
    .word    0x0A000002          @ 020A7B64
    .word    0xE3A00F4B          @ 020A7B68
    .word    0xEBFF45A0          @ 020A7B6C
    .word    0xE5870084          @ 020A7B70
    .word    0xE3A00001          @ 020A7B74
    .word    0xE28DD028          @ 020A7B78
    .word    0xE8BD83F8          @ 020A7B7C

@ ======================================================================
@ sub_020A7B80  [arm]  addr=0x020A7B80 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A67B4, sub_0208AFC0, obj_destroy, sub_020A67E8, sub_020A67D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A7B80:
    .arm
    push     {r3, r4, r5, lr}         @ 020A7B80 38402de9
    mov      r4, r0                   @ 020A7B84 0040a0e1
    bl       sub_020A67B4             @ 020A7B88 09fbffeb
    cmp      r0, #0                   @ 020A7B8C 000050e3
    moveq    r0, #0                   @ 020A7B90 0000a003
    popeq    {r3, r4, r5, pc}         @ 020A7B94 3880bd08
    ldr      r0, [r4, #0x50]          @ 020A7B98 500094e5
    cmp      r0, #0                   @ 020A7B9C 000050e3
    beq      loc_020A7BB0             @ 020A7BA0 0200000a
    bl       sub_0208AFC0             @ 020A7BA4 058dffeb
    mov      r0, #0                   @ 020A7BA8 0000a0e3
    str      r0, [r4, #0x50]          @ 020A7BAC 500084e5
loc_020A7BB0:
    ldr      r0, [r4, #8]             @ 020A7BB0 080094e5
    tst      r0, #8                   @ 020A7BB4 080010e3
    beq      loc_020A7BD8             @ 020A7BB8 0600000a
    ldr      r1, [r4, #0x28]          @ 020A7BBC 281094e5
    ldr      r2, [r4, #0x2c]          @ 020A7BC0 2c2094e5
    ldrsh    r3, [r4, #0x4a]          @ 020A7BC4 fa34d4e1
    ldr      r0, [r4, #0xc]           @ 020A7BC8 0c0094e5
    asr      r1, r1, #0xc             @ 020A7BCC 4116a0e1
    .thumb
loc_020A7BD0:
    movs     r6, #0x42                @ 020A7BD0 4226
    b        loc_020A7F16             @ 020A7BD2 a0e1
    .word    0xEB0002AD          @ 020A7BD4
    .arm
loc_020A7BD8:
    ldr      r0, [r4, #0x10]          @ 020A7BD8 100094e5
    mvn      r5, #0                   @ 020A7BDC 0050e0e3
    cmp      r0, r5                   @ 020A7BE0 050050e1
    beq      loc_020A7BF0             @ 020A7BE4 0100000a
    bl       obj_destroy              @ 020A7BE8 6d74ffeb
    str      r5, [r4, #0x10]          @ 020A7BEC 105084e5
loc_020A7BF0:
    ldr      r0, [r4, #0x14]          @ 020A7BF0 140094e5
    mvn      r5, #0                   @ 020A7BF4 0050e0e3
    cmp      r0, r5                   @ 020A7BF8 050050e1
    beq      loc_020A7C08             @ 020A7BFC 0100000a
    bl       obj_destroy              @ 020A7C00 6774ffeb
    str      r5, [r4, #0x14]          @ 020A7C04 145084e5
loc_020A7C08:
    ldr      r0, [r4, #0x18]          @ 020A7C08 180094e5
    mvn      r5, #0                   @ 020A7C0C 0050e0e3
    cmp      r0, r5                   @ 020A7C10 050050e1
    beq      loc_020A7C20             @ 020A7C14 0100000a
    bl       obj_destroy              @ 020A7C18 6174ffeb
    str      r5, [r4, #0x18]          @ 020A7C1C 185084e5
loc_020A7C20:
    ldr      r0, [r4, #8]             @ 020A7C20 080094e5
    tst      r0, #0x80                @ 020A7C24 800010e3
    beq      loc_020A7C34             @ 020A7C28 0100000a
    ldr      r0, [r4, #0x80]          @ 020A7C2C 800094e5
    bl       sub_020A67E8             @ 020A7C30 ecfaffeb
loc_020A7C34:
    mov      r0, r4                   @ 020A7C34 0400a0e1
    bl       sub_020A67D4             @ 020A7C38 e5faffeb
    mov      r0, #1                   @ 020A7C3C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A7C40 3880bde8

@ ======================================================================
@ sub_020A7C44  [arm]  addr=0x020A7C44 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3B0, thunk_0207A3C0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7C44:
    .arm
    push     {r3, r4, r5, lr}         @ 020A7C44 38402de9
    sub      sp, sp, #8               @ 020A7C48 08d04de2
    add      r2, sp, #0               @ 020A7C4C 00208de2
    mov      r5, #0                   @ 020A7C50 0050a0e3
    mov      r4, r0                   @ 020A7C54 0040a0e1
    str      r5, [r2]                 @ 020A7C58 005082e5
    str      r5, [r2, #4]             @ 020A7C5C 045082e5
    cmp      r1, #1                   @ 020A7C60 010051e3
    beq      loc_020A7C84             @ 020A7C64 0600000a
    ldr      r1, [r4, #0x28]          @ 020A7C68 281094e5
    ldr      r0, [r4, #0x2c]          @ 020A7C6C 2c0094e5
    add      sp, sp, #8               @ 020A7C70 08d08de2
    str      r0, [r4, #0x34]          @ 020A7C74 340084e5
    str      r1, [r4, #0x30]          @ 020A7C78 301084e5
    mov      r0, #1                   @ 020A7C7C 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A7C80 3880bde8
loc_020A7C84:
    bl       thunk_0207A3B0           @ 020A7C84 c949ffeb
    tst      r0, #0xf0                @ 020A7C88 f00010e3
    beq      loc_020A7D1C             @ 020A7C8C 2200000a
    bl       thunk_0207A3B0           @ 020A7C90 c649ffeb
    tst      r0, #0x40                @ 020A7C94 400010e3
    subne    r0, r5, #0x2000          @ 020A7C98 020a4512
    strne    r0, [sp, #4]             @ 020A7C9C 04008d15
    bl       thunk_0207A3B0           @ 020A7CA0 c249ffeb
    tst      r0, #0x80                @ 020A7CA4 800010e3
    movne    r0, #0x2000              @ 020A7CA8 020aa013
    strne    r0, [sp, #4]             @ 020A7CAC 04008d15
    bl       thunk_0207A3B0           @ 020A7CB0 be49ffeb
    tst      r0, #0x20                @ 020A7CB4 200010e3
    movne    r0, #0x2000              @ 020A7CB8 020aa013
    rsbne    r0, r0, #0               @ 020A7CBC 00006012
    strne    r0, [sp]                 @ 020A7CC0 00008d15
    bl       thunk_0207A3B0           @ 020A7CC4 b949ffeb
    tst      r0, #0x10                @ 020A7CC8 100010e3
    movne    r0, #0x2000              @ 020A7CCC 020aa013
    strne    r0, [sp]                 @ 020A7CD0 00008d15
    ldr      r0, [sp]                 @ 020A7CD4 00009de5
    cmp      r0, #0                   @ 020A7CD8 000050e3
    ldrne    r3, [sp, #4]             @ 020A7CDC 04309d15
    cmpne    r3, #0                   @ 020A7CE0 00005313
    beq      loc_020A7D0C             @ 020A7CE4 0800000a
    asr      r0, r3, #0x1f            @ 020A7CE8 c30fa0e1
    lsl      r1, r0, #0xb             @ 020A7CEC 8015a0e1
    mov      r0, #0x800               @ 020A7CF0 020ba0e3
    adds     r2, r0, r3, lsl #11      @ 020A7CF4 832590e0
    orr      r1, r1, r3, lsr #21      @ 020A7CF8 a31a81e1
    adc      r0, r1, #0               @ 020A7CFC 0000a1e2
    lsr      r1, r2, #0xc             @ 020A7D00 2216a0e1
    orr      r1, r1, r0, lsl #20      @ 020A7D04 001a81e1
    str      r1, [sp, #4]             @ 020A7D08 04108de5
loc_020A7D0C:
    ldr      r0, [r4, #0x1c]          @ 020A7D0C 1c0094e5
    orr      r0, r0, #1               @ 020A7D10 010080e3
    str      r0, [r4, #0x1c]          @ 020A7D14 1c0084e5
    b        loc_020A7D34             @ 020A7D18 050000ea
loc_020A7D1C:
    bl       thunk_0207A3C0           @ 020A7D1C a749ffeb
    ldr      r1, [pc, #0x4c]          @ 020A7D20 4c109fe5
    tst      r0, r1                   @ 020A7D24 010010e1
    ldrne    r0, [r4, #0x1c]          @ 020A7D28 1c009415
    orrne    r0, r0, #4               @ 020A7D2C 04008013
    strne    r0, [r4, #0x1c]          @ 020A7D30 1c008415
loc_020A7D34:
    bl       thunk_0207A3C0           @ 020A7D34 a149ffeb
    tst      r0, #1                   @ 020A7D38 010010e3
    ldrne    r0, [r4, #0x1c]          @ 020A7D3C 1c009415
    ldr      r3, [r4, #0x28]          @ 020A7D40 283094e5
    orrne    r0, r0, #8               @ 020A7D44 08008013
    strne    r0, [r4, #0x1c]          @ 020A7D48 1c008415
    ldr      r2, [sp]                 @ 020A7D4C 00209de5
    ldr      r1, [r4, #0x2c]          @ 020A7D50 2c1094e5
    ldr      r0, [sp, #4]             @ 020A7D54 04009de5
    add      r2, r3, r2               @ 020A7D58 022083e0
    add      r0, r1, r0               @ 020A7D5C 000081e0
    str      r0, [r4, #0x34]          @ 020A7D60 340084e5
    str      r2, [r4, #0x30]          @ 020A7D64 302084e5
    mov      r0, #1                   @ 020A7D68 0100a0e3
    add      sp, sp, #8               @ 020A7D6C 08d08de2
    pop      {r3, r4, r5, pc}         @ 020A7D70 3880bde8
    .word    0x00000408          @ 020A7D74

@ ======================================================================
@ sub_020A7D78  [arm]  addr=0x020A7D78 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A8708
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A7D78:
    .arm
    push     {r3, lr}                 @ 020A7D78 08402de9
    sub      sp, sp, #8               @ 020A7D7C 08d04de2
    mov      lr, r0                   @ 020A7D80 00e0a0e1
    ldr      r2, [lr, #0xc]           @ 020A7D84 0c209ee5
    mov      r0, #0                   @ 020A7D88 0000a0e3
    mov      r1, r0                   @ 020A7D8C 0010a0e1
    cmp      r2, #0                   @ 020A7D90 000052e3
    ldrsh    r3, [lr, #0x4a]          @ 020A7D94 fa34dee1
    beq      loc_020A7DB0             @ 020A7D98 0400000a
    ldr      ip, [lr, #8]             @ 020A7D9C 08c09ee5
    tst      ip, #2                   @ 020A7DA0 02001ce3
    ldrne    r0, [r2, #4]             @ 020A7DA4 04009215
    tst      ip, #4                   @ 020A7DA8 04001ce3
    ldrne    r1, [r2, #8]             @ 020A7DAC 08109215
loc_020A7DB0:
    ldr      r2, [lr, #8]             @ 020A7DB0 08209ee5
    tst      r2, #0x8000              @ 020A7DB4 020912e3
    moveq    ip, #1                   @ 020A7DB8 01c0a003
    str      r3, [sp]                 @ 020A7DBC 00308de5
    movne    ip, #0                   @ 020A7DC0 00c0a013
    add      r2, lr, #0x28            @ 020A7DC4 28208ee2
    add      r3, lr, #0x38            @ 020A7DC8 38308ee2
    str      ip, [sp, #4]             @ 020A7DCC 04c08de5
    bl       sub_020A8708             @ 020A7DD0 4c0200eb
    mov      r0, #1                   @ 020A7DD4 0100a0e3
    add      sp, sp, #8               @ 020A7DD8 08d08de2
    pop      {r3, pc}                 @ 020A7DDC 0880bde8

@ ======================================================================
@ sub_020A7DE0  [arm]  addr=0x020A7DE0 size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A7DE0:
    .arm
    push     {r3, r4, r5, lr}         @ 020A7DE0 38402de9
    mov      r5, r0                   @ 020A7DE4 0050a0e1
    ldrh     r2, [r5, #0x58]          @ 020A7DE8 b825d5e1
    tst      r2, #2                   @ 020A7DEC 020012e3
    beq      loc_020A7E0C             @ 020A7DF0 0500000a
    ldr      r1, [r5, #0x1c]          @ 020A7DF4 1c1095e5
    ldr      r0, [pc, #0x78]          @ 020A7DF8 78009fe5
    orr      r1, r1, #0x10000         @ 020A7DFC 011881e3
    and      r0, r2, r0               @ 020A7E00 000002e0
    str      r1, [r5, #0x1c]          @ 020A7E04 1c1085e5
    strh     r0, [r5, #0x58]          @ 020A7E08 b805c5e1
loc_020A7E0C:
    ldr      r0, [r5, #0x1c]          @ 020A7E0C 1c0095e5
    tst      r0, #0x10000             @ 020A7E10 010810e3
    moveq    r0, #1                   @ 020A7E14 0100a003
    popeq    {r3, r4, r5, pc}         @ 020A7E18 3880bd08
    ldr      r0, [r5, #0x28]          @ 020A7E1C 280095e5
    ldr      r1, [r5, #0x60]          @ 020A7E20 601095e5
    ldr      r2, [r5, #0x68]          @ 020A7E24 682095e5
    .thumb
loc_020A7E28:
    bxns     sp                       @ 020A7E28 6e47
    .hword   0xEBFF              @ 020A7E2A
    .word    0xE1A04000          @ 020A7E2C
    .word    0xE595002C          @ 020A7E30
    .word    0xE5951064          @ 020A7E34
    .word    0xE595206C          @ 020A7E38
    .word    0xEBFF4769          @ 020A7E3C
    .word    0xE5951028          @ 020A7E40
    .word    0xE5850034          @ 020A7E44
    .word    0xE1540001          @ 020A7E48
    .word    0x0595102C          @ 020A7E4C
    .word    0xE5854030          @ 020A7E50
    .word    0x01500001          @ 020A7E54
    .word    0x0595101C          @ 020A7E58
    .word    0x03C11801          @ 020A7E5C
    .word    0x0585101C          @ 020A7E60
    .word    0xE595101C          @ 020A7E64
    .word    0xE3810001          @ 020A7E68
    .word    0xE585001C          @ 020A7E6C
    .word    0xE3A00001          @ 020A7E70
    .word    0xE8BD8038          @ 020A7E74
    .word    0x0000FFFD          @ 020A7E78

@ ======================================================================
@ sub_020A7E7C  [arm]  addr=0x020A7E7C size=0xB0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020A7F88, obj_create, obj_flags_set
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A7E7C:
    .arm
    push     {r4, r5, r6, lr}         @ 020A7E7C 70402de9
    sub      sp, sp, #0x28            @ 020A7E80 28d04de2
    mov      r6, r0                   @ 020A7E84 0060a0e1
    ldr      r3, [r6, #0x18]          @ 020A7E88 183096e5
    mov      r5, r1                   @ 020A7E8C 0150a0e1
    mov      r4, r2                   @ 020A7E90 0240a0e1
    cmn      r3, #1                   @ 020A7E94 010073e3
    beq      loc_020A7EA0             @ 020A7E98 0000000a
    bl       sub_020A7F88             @ 020A7E9C 390000eb
loc_020A7EA0:
    mov      r1, #0                   @ 020A7EA0 0010a0e3
    orr      r2, r1, #1               @ 020A7EA4 012081e3
    str      r2, [sp, #4]             @ 020A7EA8 04208de5
    ldrsh    r0, [r6, #0x4c]          @ 020A7EAC fc04d6e1
    ldr      r3, [r6, #0x28]          @ 020A7EB0 283096e5
    orr      r2, r2, #0x16c           @ 020A7EB4 5b2f82e3
    add      r0, r0, r3, asr #12      @ 020A7EB8 430680e0
    str      r0, [sp, #8]             @ 020A7EBC 08008de5
    ldrsh    r0, [r6, #0x4e]          @ 020A7EC0 fe04d6e1
    ldr      ip, [r6, #0x2c]          @ 020A7EC4 2cc096e5
    mov      r3, #1                   @ 020A7EC8 0130a0e3
    add      ip, r0, ip, asr #12      @ 020A7ECC 4cc680e0
    mov      r0, #2                   @ 020A7ED0 0200a0e3
    strb     r0, [sp, #0x1d]          @ 020A7ED4 1d00cde5
    str      r4, [sp, #0x14]          @ 020A7ED8 14408de5
    str      r2, [sp, #4]             @ 020A7EDC 04208de5
    ldr      r0, [pc, #0x40]          @ 020A7EE0 40009fe5
    str      ip, [sp, #0xc]           @ 020A7EE4 0cc08de5
    strh     r3, [sp, #0x18]          @ 020A7EE8 b831cde1
    strb     r1, [sp, #0x24]          @ 020A7EEC 2410cde5
    strb     r1, [sp, #0x1c]          @ 020A7EF0 1c10cde5
    cmp      r5, #0                   @ 020A7EF4 000055e3
    movne    r1, r3                   @ 020A7EF8 0310a011
    add      r4, sp, #4               @ 020A7EFC 04408de2
    mov      r2, #0                   @ 020A7F00 0020a0e3
    mov      r3, #0xa                 @ 020A7F04 0a30a0e3
    str      r4, [sp]                 @ 020A7F08 00408de5
    bl       obj_create               @ 020A7F0C a672ffeb
    mov      r1, #4                   @ 020A7F10 0410a0e3
    str      r0, [r6, #0x18]          @ 020A7F14 180086e5
    bl       obj_flags_set            @ 020A7F18 5974ffeb
    mov      r0, #1                   @ 020A7F1C 0100a0e3
    add      sp, sp, #0x28            @ 020A7F20 28d08de2
    pop      {r4, r5, r6, pc}         @ 020A7F24 7080bde8
    .word    0x000009D4          @ 020A7F28

@ ======================================================================
@ sub_020A7F2C  [arm]  addr=0x020A7F2C size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020850D8, sub_020A7F88, obj_set_position
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A7F2C:
    .arm
    push     {r4, lr}                 @ 020A7F2C 10402de9
    mov      r4, r0                   @ 020A7F30 0040a0e1
    ldr      r0, [r4, #0x18]          @ 020A7F34 180094e5
    cmn      r0, #1                   @ 020A7F38 010070e3
    moveq    r0, #1                   @ 020A7F3C 0100a003
    popeq    {r4, pc}                 @ 020A7F40 1080bd08
    bl       sub_020850D8             @ 020A7F44 6374ffeb
    tst      r0, #0x40                @ 020A7F48 400010e3
    beq      loc_020A7F60             @ 020A7F4C 0300000a
    mov      r0, r4                   @ 020A7F50 0400a0e1
    bl       sub_020A7F88             @ 020A7F54 0b0000eb
    mov      r0, #1                   @ 020A7F58 0100a0e3
    pop      {r4, pc}                 @ 020A7F5C 1080bde8
loc_020A7F60:
    ldrsh    r1, [r4, #0x4c]          @ 020A7F60 fc14d4e1
    ldr      ip, [r4, #0x28]          @ 020A7F64 28c094e5
    ldrsh    r2, [r4, #0x4e]          @ 020A7F68 fe24d4e1
    ldr      r3, [r4, #0x2c]          @ 020A7F6C 2c3094e5
    ldr      r0, [r4, #0x18]          @ 020A7F70 180094e5
    add      r1, r1, ip, asr #12      @ 020A7F74 4c1681e0
    add      r2, r2, r3, asr #12      @ 020A7F78 432682e0
    bl       obj_set_position         @ 020A7F7C b873ffeb
    mov      r0, #0                   @ 020A7F80 0000a0e3
    pop      {r4, pc}                 @ 020A7F84 1080bde8

@ ======================================================================
@ sub_020A7F88  [arm]  addr=0x020A7F88 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 2 known site(s)
@ ======================================================================
sub_020A7F88:
    .arm
    push     {r3, r4, r5, lr}         @ 020A7F88 38402de9
    mov      r5, r0                   @ 020A7F8C 0050a0e1
    ldr      r0, [r5, #0x18]          @ 020A7F90 180095e5
    mvn      r4, #0                   @ 020A7F94 0040e0e3
    cmp      r0, r4                   @ 020A7F98 040050e1
    moveq    r0, #0                   @ 020A7F9C 0000a003
    popeq    {r3, r4, r5, pc}         @ 020A7FA0 3880bd08
    bl       obj_destroy              @ 020A7FA4 7e73ffeb
    str      r4, [r5, #0x18]          @ 020A7FA8 184085e5
    mov      r0, #1                   @ 020A7FAC 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020A7FB0 3880bde8

@ ======================================================================
@ sub_020A7FB4  [arm]  addr=0x020A7FB4 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020A7FB4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020A7FB4 f8402de9
    mov      r5, r2                   @ 020A7FB8 0250a0e1
    mov      r2, #0x88                @ 020A7FBC 8820a0e3
    mul      r4, r5, r2               @ 020A7FC0 950204e0
    .thumb
loc_020A7FC4:
    strb     r0, [r0]                 @ 020A7FC4 0070
    b        loc_020A830A             @ 020A7FC6 a0e1
    .word    0xE2870004          @ 020A7FC8
    .word    0xE0800004          @ 020A7FCC
    .word    0xE1A06001          @ 020A7FD0
    .word    0xEBFFF9F6          @ 020A7FD4
    .word    0xE3500000          @ 020A7FD8
    .word    0xE3A0004C          @ 020A7FDC
    .word    0x1A000005          @ 020A7FE0
    .word    0xE0216095          @ 020A7FE4
    .word    0xE240004D          @ 020A7FE8
    .word    0xE58100F0          @ 020A7FEC
    .word    0xE58100F4          @ 020A7FF0
    .word    0xE3A00000          @ 020A7FF4
    .word    0xE8BD80F8          @ 020A7FF8
    .word    0xE0000095          @ 020A7FFC
    .word    0xE0873004          @ 020A8000
    .word    0xE5931004          @ 020A8004
    .word    0xE0862000          @ 020A8008
    .word    0xE58210F0          @ 020A800C
    .word    0xE5931008          @ 020A8010
    .word    0xE58210F4          @ 020A8014
    .word    0xE593100C          @ 020A8018
    .hword   0x10F8              @ 020A801C
loc_020A801E:
    b        loc_020A7B26             @ 020A801E 82e5
    .word    0xE593102C          @ 020A8020
    .word    0xE58210FC          @ 020A8024
    .word    0xE5931030          @ 020A8028
    .word    0xE5821100          @ 020A802C
    .word    0xE5931044          @ 020A8030
    .word    0xE5821104          @ 020A8034
    .word    0xE5931048          @ 020A8038
    .word    0xE5821108          @ 020A803C
    .word    0xE5931010          @ 020A8040
    .word    0xE0862000          @ 020A8044
    .word    0xE3510000          @ 020A8048
    .word    0x13A01001          @ 020A804C
    .word    0x03A01000          @ 020A8050
    .word    0xE582110C          @ 020A8054
    .word    0xE0871004          @ 020A8058
    .word    0xE1D145D8          @ 020A805C
    .word    0xE2823C01          @ 020A8060
    .word    0xE3A00001          @ 020A8064
    .word    0xE5C24110          @ 020A8068
    .word    0xE1D145D9          @ 020A806C
    .word    0xE5C24111          @ 020A8070
    .word    0xE1D145BC          @ 020A8074
    .word    0xE1C341B4          @ 020A8078
    .word    0xE1D145FE          @ 020A807C
    .word    0xE1C341B6          @ 020A8080
    .word    0xE1D146F0          @ 020A8084
    .word    0xE1C341B8          @ 020A8088
    .word    0xE5914064          @ 020A808C
    .word    0xE582411C          @ 020A8090
    .word    0xE5914068          @ 020A8094
    .word    0xE5824120          @ 020A8098
    .word    0xE591406C          @ 020A809C
    .word    0xE5824124          @ 020A80A0
    .word    0xE5914070          @ 020A80A4
    .word    0xE5824128          @ 020A80A8
    .word    0xE1D147F4          @ 020A80AC
    .word    0xE1C342BC          @ 020A80B0
    .word    0xE1D147F6          @ 020A80B4
    .word    0xE1C342BE          @ 020A80B8
    .word    0xE1D147F8          @ 020A80BC
    .word    0xE1C343B0          @ 020A80C0
    .word    0xE591307C          @ 020A80C4
    .word    0xE5823134          @ 020A80C8
    .word    0xE5911080          @ 020A80CC
    .hword   0x1138              @ 020A80D0
loc_020A80D2:
    b        loc_020A7BDA             @ 020A80D2 82e5
    .word    0xE8BD80F8          @ 020A80D4

@ ======================================================================
@ sub_020A80D8  [arm]  addr=0x020A80D8 size=0x188  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020A80D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020A80D8 f8472de9
    sub      sp, sp, #0x2c            @ 020A80DC 2cd04de2
    mov      r4, #0x4c                @ 020A80E0 4c40a0e3
    mov      r8, r2                   @ 020A80E4 0280a0e1
    mul      r6, r8, r4               @ 020A80E8 980406e0
    mov      sb, r1                   @ 020A80EC 0190a0e1
    add      r5, sb, r6               @ 020A80F0 065089e0
    ldr      r1, [r5, #0xf0]          @ 020A80F4 f01095e5
    sub      r2, r4, #0x4d            @ 020A80F8 4d2044e2
    cmp      r1, r2                   @ 020A80FC 020051e1
    mov      sl, r0                   @ 020A8100 00a0a0e1
    ldreq    r2, [r5, #0xf4]          @ 020A8104 f4209505
    subeq    r0, r4, #0x4d            @ 020A8108 4d004402
    cmpeq    r2, r0                   @ 020A810C 00005201
    mov      r7, r3                   @ 020A8110 0370a0e1
    addeq    sp, sp, #0x2c            @ 020A8114 2cd08d02
    moveq    r0, #0                   @ 020A8118 0000a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 020A811C f887bd08
    add      r2, sb, r6               @ 020A8120 062089e0
    ldr      r0, [r2, #0xf8]          @ 020A8124 f80092e5
    add      r5, sb, #0xfc            @ 020A8128 fc5089e2
    tst      r0, #0x1000              @ 020A812C 010a10e3
    ldrne    r0, [r2, #0xf4]          @ 020A8130 f4009215
    .thumb
    ldr      r4, [pc, #4]             @ 020A8134 014c
    b        loc_020A864C             @ 020A8136 89e2
    .word    0x158D0004          @ 020A8138
    .word    0xE28900F8          @ 020A813C
    .word    0x058D1004          @ 020A8140
    .word    0xE7901006          @ 020A8144
    .word    0xE58D1008          @ 020A8148
    .word    0xE7950006          @ 020A814C
    .word    0xE3110020          @ 020A8150
    .word    0xE1A00640          @ 020A8154
    .word    0xE58D000C          @ 020A8158
    .word    0xE7940006          @ 020A815C
    .word    0xE0891006          @ 020A8160
    .word    0xE1A00640          @ 020A8164
    .word    0xE58D0010          @ 020A8168
    .word    0xE0890006          @ 020A816C
    .word    0x15900108          @ 020A8170
    .word    0xE2812C01          @ 020A8174
    .word    0x158D0014          @ 020A8178
    .word    0x05900104          @ 020A817C
    .word    0x058D0014          @ 020A8180
    .word    0xE1D231D0          @ 020A8184
    .word    0xE3A00075          @ 020A8188
    .word    0xE58D301C          @ 020A818C
    .word    0xE1D231D1          @ 020A8190
    .word    0xE58D3018          @ 020A8194
    .word    0xE1D232FC          @ 020A8198
    .word    0xE1CD32B0          @ 020A819C
    .word    0xE1D232FE          @ 020A81A0
    .word    0xE1CD32B2          @ 020A81A4
    .word    0xE1D223F0          @ 020A81A8
    .word    0xE1CD22B4          @ 020A81AC
    .word    0xE5911134          @ 020A81B0
    .word    0xE58D1028          @ 020A81B4
    .word    0xEB0013C7          @ 020A81B8
    .word    0xE3500000          @ 020A81BC
    .word    0x13A00000          @ 020A81C0
    .word    0x158D0028          @ 020A81C4
    .word    0xE0890006          @ 020A81C8
    .word    0xE590010C          @ 020A81CC
    .word    0xE59DC050          @ 020A81D0
    .word    0xE3500000          @ 020A81D4
    .word    0x03A07000          @ 020A81D8
    .word    0xE28D2004          @ 020A81DC
    .word    0xE1A0000A          @ 020A81E0
    .word    0xE1A01008          @ 020A81E4
    .word    0xE1A03007          @ 020A81E8
    .word    0xE58DC000          @ 020A81EC
    .word    0xEBFFFB21          @ 020A81F0
    .word    0xE3A00088          @ 020A81F4
    .word    0xE021A098          @ 020A81F8
    .word    0xE7950006          @ 020A81FC
    .word    0xE0895006          @ 020A8200
    .word    0xE581002C          @ 020A8204
    .word    0xE7940006          @ 020A8208
    .word    0xE2852C01          @ 020A820C
    .word    0xE5810030          @ 020A8210
    .word    0xE5953138          @ 020A8214
    .word    0xE3A00001          @ 020A8218
    .word    0xE5813080          @ 020A821C
    .word    0xE1D231B4          @ 020A8220
    .word    0xE1C135BC          @ 020A8224
    .word    0xE1D231F6          @ 020A8228
    .word    0xE1C135BE          @ 020A822C
    .word    0xE1D221F8          @ 020A8230
    .word    0xE1C126B0          @ 020A8234
    .word    0xE595211C          @ 020A8238
    .word    0xE5812064          @ 020A823C
    .word    0xE5952120          @ 020A8240
    .word    0xE5812068          @ 020A8244
    .word    0xE5952124          @ 020A8248
    .word    0xE581206C          @ 020A824C
    .word    0xE5952128          @ 020A8250
    .word    0xE5812070          @ 020A8254
    .word    0xE28DD02C          @ 020A8258
    .word    0xE8BD87F8          @ 020A825C

