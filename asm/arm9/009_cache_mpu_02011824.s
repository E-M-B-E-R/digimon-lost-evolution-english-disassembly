@ FILE 009_cache_mpu_02011824.s  addr=0x02011824-0x020161D0  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ cache_mpu_02011824  [arm]  addr=0x02011824 size=0x108  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: cache_mpu_0200611C, sub_0201192C, cache_mpu_020076A4
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_02011824:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02011824 f84f2de9
    sub      sp, sp, #8               @ 02011828 08d04de2
    ldr      r0, [pc, #0x3c4]         @ 0201182C c4039fe5
    cmp      r2, #0                   @ 02011830 000052e3
    ldr      r4, [r0, #4]             @ 02011834 044090e5
    mov      sl, r1                   @ 02011838 01a0a0e1
    addne    sp, sp, #8               @ 0201183C 08d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02011840 f88fbd18
    ldr      r0, [r4, #0x10]          @ 02011844 100094e5
    mov      r1, #0x100               @ 02011848 011ca0e3
    bl       cache_mpu_0200611C       @ 0201184C 32d2ffeb
    ldrh     r0, [r4, #0x16]          @ 02011850 b601d4e1
    cmp      r0, #0                   @ 02011854 000050e3
    bne      loc_02011868             @ 02011858 0200001a
    ldr      r0, [r4, #4]             @ 0201185C 040094e5
    mov      r1, #0x800               @ 02011860 021ba0e3
    bl       cache_mpu_0200611C       @ 02011864 2cd2ffeb
loc_02011868:
    ldr      r0, [r4, #0x10]          @ 02011868 100094e5
    cmp      sl, r0                   @ 0201186C 00005ae1
    beq      loc_02011880             @ 02011870 0200000a
    mov      r0, sl                   @ 02011874 0a00a0e1
    mov      r1, #0x100               @ 02011878 011ca0e3
    bl       cache_mpu_0200611C       @ 0201187C 26d2ffeb
loc_02011880:
    ldrh     r0, [sl]                 @ 02011880 b000dae1
    cmp      r0, #0x2c                @ 02011884 2c0050e3
    blo      sub_0201192C             @ 02011888 2700003a
    cmp      r0, #0x80                @ 0201188C 800050e3
    bne      loc_020118BC             @ 02011890 0900001a
    ldrh     r0, [sl, #2]             @ 02011894 b200dae1
    cmp      r0, #0x13                @ 02011898 130050e3
    bne      loc_020118A4             @ 0201189C 0000001a
    bl       cache_mpu_020076A4       @ 020118A0 7fd7ffeb
loc_020118A4:
    ldr      r1, [r4, #0xc8]          @ 020118A4 c81094e5
    cmp      r1, #0                   @ 020118A8 000051e3
    beq      loc_02011BB4             @ 020118AC c000000a
loc_020118B0:
    mov      r0, sl                   @ 020118B0 0a00a0e1
loc_020118B4:
    blx      r1                       @ 020118B4 31ff2fe1
    b        loc_02011BB4             @ 020118B8 bd0000ea
loc_020118BC:
    cmp      r0, #0x82                @ 020118BC 820050e3
    bne      loc_0201190C             @ 020118C0 1100001a
    ldrh     r0, [sl, #6]             @ 020118C4 b600dae1
    add      r1, r4, r0, lsl #2       @ 020118C8 001184e0
    ldr      r0, [r1, #0xcc]          @ 020118CC cc0091e5
    cmp      r0, #0                   @ 020118D0 000050e3
    beq      loc_02011BB4             @ 020118D4 b600000a
    ldr      r0, [r1, #0x10c]         @ 020118D8 0c0191e5
    str      r0, [sl, #0x1c]          @ 020118DC 1c008ae5
    ldr      r0, [r4, #0x14c]         @ 020118E0 4c0194e5
    strh     r0, [sl, #0x22]          @ 020118E4 b202cae1
    ldr      r1, [r4, #4]             @ 020118E8 041094e5
    ldr      r0, [sl, #8]             @ 020118EC 08009ae5
    ldrh     r1, [r1, #0x72]          @ 020118F0 b217d1e1
    bl       cache_mpu_0200611C       @ 020118F4 08d2ffeb
    ldrh     r1, [sl, #6]             @ 020118F8 b610dae1
    mov      r0, sl                   @ 020118FC 0a00a0e1
    add      r1, r4, r1, lsl #2       @ 02011900 011184e0
    ldr      r1, [r1, #0xcc]          @ 02011904 cc1091e5
    b        loc_020118B4             @ 02011908 e9ffffea
loc_0201190C:
    cmp      r0, #0x81                @ 0201190C 810050e3
    bne      loc_02011BB4             @ 02011910 a700001a
    mov      r0, #0xf                 @ 02011914 0f00a0e3
    strh     r0, [sl]                 @ 02011918 b000cae1
    ldr      r1, [sl, #0x1c]          @ 0201191C 1c109ae5
    cmp      r1, #0                   @ 02011920 000051e3
    beq      loc_02011BB4             @ 02011924 a200000a
    b        loc_020118B0             @ 02011928 e0ffffea

@ ======================================================================
@ sub_0201192C  [arm]  addr=0x0201192C size=0x24C  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C, thunk_02011CE8, sub_02011520, mi_cpu_fill8, mi_cpu_copy8, sub_02007EA8, sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201192C:
    .arm
    cmp      r0, #0xe                 @ 0201192C 0e0050e3
    bne      loc_0201196C             @ 02011930 0d00001a
    ldrh     r0, [sl, #4]             @ 02011934 b400dae1
    add      r0, r0, #0xf5            @ 02011938 f50080e2
    add      r0, r0, #0xff00          @ 0201193C ff0c80e2
    lsl      r0, r0, #0x10            @ 02011940 0008a0e1
    lsr      r0, r0, #0x10            @ 02011944 2008a0e1
    cmp      r0, #1                   @ 02011948 010050e3
    bhi      loc_0201196C             @ 0201194C 0600008a
    ldrh     r0, [sl, #2]             @ 02011950 b200dae1
    cmp      r0, #0                   @ 02011954 000050e3
    bne      loc_0201196C             @ 02011958 0300001a
    ldr      r1, [r4, #4]             @ 0201195C 041094e5
    ldr      r0, [sl, #8]             @ 02011960 08009ae5
    ldrh     r1, [r1, #0x72]          @ 02011964 b217d1e1
    bl       cache_mpu_0200611C       @ 02011968 ebd1ffeb
loc_0201196C:
    ldrh     r1, [sl]                 @ 0201196C b010dae1
    cmp      r1, #4                   @ 02011970 040051e3
    cmpne    r1, #2                   @ 02011974 02005113
    bne      loc_02011988             @ 02011978 0200001a
    ldrh     r0, [sl, #2]             @ 0201197C b200dae1
    cmp      r0, #0                   @ 02011980 000050e3
    beq      loc_020119A4             @ 02011984 0600000a
loc_02011988:
    cmp      r1, #3                   @ 02011988 030051e3
    beq      loc_02011998             @ 0201198C 0100000a
    cmp      r1, #0                   @ 02011990 000051e3
    bne      loc_020119A8             @ 02011994 0300001a
loc_02011998:
    ldrh     r0, [sl, #2]             @ 02011998 b200dae1
    cmp      r0, #0                   @ 0201199C 000050e3
    beq      loc_020119A8             @ 020119A0 0000000a
loc_020119A4:
    bl       thunk_02011CE8           @ 020119A4 cf0000eb
loc_020119A8:
    ldrh     r1, [sl]                 @ 020119A8 b010dae1
    cmp      r1, #2                   @ 020119AC 020051e3
    ldrheq   r0, [sl, #2]             @ 020119B0 b200da01
    cmpeq    r0, #0                   @ 020119B4 00005003
    add      r0, r4, r1, lsl #2       @ 020119B8 010184e0
    bne      loc_020119E4             @ 020119BC 0800001a
    ldr      r4, [r0, #0x18]          @ 020119C0 184090e5
    bl       sub_02011520             @ 020119C4 d5feffeb
    cmp      r4, #0                   @ 020119C8 000054e3
    addeq    sp, sp, #8               @ 020119CC 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020119D0 f88fbd08
    mov      r0, sl                   @ 020119D4 0a00a0e1
    blx      r4                       @ 020119D8 34ff2fe1
    add      sp, sp, #8               @ 020119DC 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020119E0 f88fbde8
loc_020119E4:
    ldr      r1, [r0, #0x18]          @ 020119E4 181090e5
    cmp      r1, #0                   @ 020119E8 000051e3
    beq      loc_02011A0C             @ 020119EC 0600000a
    mov      r0, sl                   @ 020119F0 0a00a0e1
    blx      r1                       @ 020119F4 31ff2fe1
    ldr      r0, [pc, #0x1f8]         @ 020119F8 f8019fe5
    ldrh     r0, [r0]                 @ 020119FC b000d0e1
    cmp      r0, #0                   @ 02011A00 000050e3
    addeq    sp, sp, #8               @ 02011A04 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02011A08 f88fbd08
loc_02011A0C:
    ldrh     r0, [sl]                 @ 02011A0C b000dae1
    cmp      r0, #8                   @ 02011A10 080050e3
    beq      loc_02011A20             @ 02011A14 0100000a
    cmp      r0, #0xc                 @ 02011A18 0c0050e3
    bne      loc_02011BB4             @ 02011A1C 6400001a
loc_02011A20:
    cmp      r0, #8                   @ 02011A20 080050e3
    bne      loc_02011A54             @ 02011A24 0a00001a
    add      r0, sl, #0xa             @ 02011A28 0a008ae2
    str      r0, [sp]                 @ 02011A2C 00008de5
    ldrh     r5, [sl, #8]             @ 02011A30 b850dae1
    ldrh     r6, [sl, #0x10]          @ 02011A34 b061dae1
    ldrh     r0, [sl, #0x12]          @ 02011A38 b201dae1
    add      fp, sl, #0x14            @ 02011A3C 14b08ae2
    mov      r7, #0                   @ 02011A40 0070a0e3
    str      r0, [sp, #4]             @ 02011A44 04008de5
    ldrh     r8, [sl, #0x2c]          @ 02011A48 bc82dae1
    ldrh     sb, [sl, #0x2e]          @ 02011A4C be92dae1
    b        loc_02011A84             @ 02011A50 0b0000ea
loc_02011A54:
    cmp      r0, #0xc                 @ 02011A54 0c0050e3
    bne      loc_02011A84             @ 02011A58 0900001a
    ldrh     r5, [sl, #8]             @ 02011A5C b850dae1
    ldrh     r7, [sl, #0xa]           @ 02011A60 ba70dae1
    ldrh     r0, [sl, #0xc]           @ 02011A64 bc00dae1
    mov      r6, #0                   @ 02011A68 0060a0e3
    mov      fp, r6                   @ 02011A6C 06b0a0e1
    str      r0, [sp, #4]             @ 02011A70 04008de5
    add      r0, sl, #0x10            @ 02011A74 10008ae2
    ldrh     r8, [sl, #0x16]          @ 02011A78 b681dae1
    ldrh     sb, [sl, #0x18]          @ 02011A7C b891dae1
    str      r0, [sp]                 @ 02011A80 00008de5
loc_02011A84:
    cmp      r5, #7                   @ 02011A84 070055e3
    cmpne    r5, #9                   @ 02011A88 09005513
    beq      loc_02011A98             @ 02011A8C 0100000a
    cmp      r5, #0x1a                @ 02011A90 1a0055e3
    bne      loc_02011BB4             @ 02011A94 4600001a
loc_02011A98:
    cmp      r5, #7                   @ 02011A98 070055e3
    ldreq    r1, [r4, #0x14c]         @ 02011A9C 4c119405
    mov      r0, #1                   @ 02011AA0 0100a0e3
    orreq    r0, r1, r0, lsl r6       @ 02011AA4 10068101
    mvnne    r0, r0, lsl r6           @ 02011AA8 1006e011
    ldrne    r1, [r4, #0x14c]         @ 02011AAC 4c119415
    mov      r2, #0x44                @ 02011AB0 4420a0e3
    andne    r0, r1, r0               @ 02011AB4 00000110
    str      r0, [r4, #0x14c]         @ 02011AB8 4c0184e5
    add      r1, r4, #0x100           @ 02011ABC 011c84e2
    strh     r7, [r1, #0x50]          @ 02011AC0 b075c1e1
    ldr      r0, [pc, #0x130]         @ 02011AC4 30019fe5
    mov      r1, #0                   @ 02011AC8 0010a0e3
    bl       mi_cpu_fill8             @ 02011ACC 2dd9ffeb
    ldr      r1, [pc, #0x124]         @ 02011AD0 24119fe5
    mov      r2, #0x82                @ 02011AD4 8220a0e3
    strh     r2, [r1]                 @ 02011AD8 b020c1e1
    mov      r2, #0                   @ 02011ADC 0020a0e3
    strh     r2, [r1, #2]             @ 02011AE0 b220c1e1
    strh     r5, [r1, #4]             @ 02011AE4 b450c1e1
    str      r2, [r1, #8]             @ 02011AE8 082081e5
    str      r2, [r1, #0xc]           @ 02011AEC 0c2081e5
    strh     r2, [r1, #0x10]          @ 02011AF0 b021c1e1
    strh     r6, [r1, #0x12]          @ 02011AF4 b261c1e1
    strh     r7, [r1, #0x20]          @ 02011AF8 b072c1e1
    ldr      r3, [r4, #0x14c]         @ 02011AFC 4c3194e5
    ldr      r2, [pc, #0xf8]          @ 02011B00 f8209fe5
    strh     r3, [r1, #0x22]          @ 02011B04 b232c1e1
    strh     r2, [r1, #0x1a]          @ 02011B08 ba21c1e1
    ldr      r3, [sp, #4]             @ 02011B0C 04309de5
    ldr      r2, [pc, #0xe4]          @ 02011B10 e4209fe5
    ldr      r0, [sp]                 @ 02011B14 00009de5
    strh     r3, [r2, #0x3c]          @ 02011B18 bc33c2e1
    ldr      r1, [pc, #0xe0]          @ 02011B1C e0109fe5
    mov      r2, #6                   @ 02011B20 0620a0e3
    bl       mi_cpu_copy8             @ 02011B24 75d9ffeb
    cmp      fp, #0                   @ 02011B28 00005be3
    mov      r2, #0x18                @ 02011B2C 1820a0e3
    beq      loc_02011B44             @ 02011B30 0300000a
    ldr      r1, [pc, #0xcc]          @ 02011B34 cc109fe5
    mov      r0, fp                   @ 02011B38 0b00a0e1
    bl       sub_02007EA8             @ 02011B3C d9d8ffeb
    b        loc_02011B50             @ 02011B40 020000ea
loc_02011B44:
    ldr      r1, [pc, #0xbc]          @ 02011B44 bc109fe5
    mov      r0, #0                   @ 02011B48 0000a0e3
    bl       sub_02007E90             @ 02011B4C cfd8ffeb
loc_02011B50:
    mov      r1, r8                   @ 02011B50 0810a0e1
    cmp      r7, #0                   @ 02011B54 000057e3
    movne    r1, sb                   @ 02011B58 0910a011
    ldr      r0, [pc, #0x98]          @ 02011B5C 98009fe5
    cmp      r7, #0                   @ 02011B60 000057e3
    ldr      r5, [pc, #0x90]          @ 02011B64 90509fe5
    strh     r1, [r0, #0x40]          @ 02011B68 b014c0e1
    movne    sb, r8                   @ 02011B6C 0890a011
    mov      r6, #0                   @ 02011B70 0060a0e3
    strh     sb, [r5, #0x42]          @ 02011B74 b294c5e1

@ ======================================================================
@ sub_02011B78  [arm]  addr=0x02011B78 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011B78, cache_mpu_0200611C, sub_02011C0C, cache_mpu_02006138
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011B78:
    .arm
    strh     r6, [r5, #6]             @ 02011B78 b660c5e1
    add      r2, r4, r6, lsl #2       @ 02011B7C 062184e0
    ldr      r0, [r2, #0xcc]          @ 02011B80 cc0092e5
    cmp      r0, #0                   @ 02011B84 000050e3
    beq      loc_02011BA0             @ 02011B88 0400000a
    ldr      r1, [r2, #0x10c]         @ 02011B8C 0c1192e5
    mov      r0, r5                   @ 02011B90 0500a0e1
    str      r1, [r5, #0x1c]          @ 02011B94 1c1085e5
    ldr      r1, [r2, #0xcc]          @ 02011B98 cc1092e5
    blx      r1                       @ 02011B9C 31ff2fe1
loc_02011BA0:
    add      r0, r6, #1               @ 02011BA0 010086e2
    lsl      r0, r0, #0x10            @ 02011BA4 0008a0e1
    lsr      r6, r0, #0x10            @ 02011BA8 2068a0e1
    cmp      r6, #0x10                @ 02011BAC 100056e3
    blo      sub_02011B78             @ 02011BB0 f0ffff3a
loc_02011BB4:
    mov      r5, #0x100               @ 02011BB4 015ca0e3
    ldr      r0, [r4, #0x10]          @ 02011BB8 100094e5
    mov      r1, r5                   @ 02011BBC 0510a0e1
    bl       cache_mpu_0200611C       @ 02011BC0 55d1ffeb
    bl       sub_02011C0C             @ 02011BC4 100000eb
    ldr      r0, [r4, #0x10]          @ 02011BC8 100094e5
    cmp      sl, r0                   @ 02011BCC 00005ae1
    addeq    sp, sp, #8               @ 02011BD0 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02011BD4 f88fbd08
    ldrh     r2, [sl]                 @ 02011BD8 b020dae1
    mov      r0, sl                   @ 02011BDC 0a00a0e1
    mov      r1, r5                   @ 02011BE0 0510a0e1
    orr      r2, r2, #0x8000          @ 02011BE4 022982e3
    strh     r2, [sl]                 @ 02011BE8 b020cae1
    bl       cache_mpu_02006138       @ 02011BEC 51d1ffeb
    add      sp, sp, #8               @ 02011BF0 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02011BF4 f88fbde8
    .word    0x0215EDCC          @ 02011BF8
    .word    0x0215EE2C          @ 02011BFC
    .word    0x0000FFFF          @ 02011C00
    .word    0x0215EE40          @ 02011C04
    .word    0x0215EE50          @ 02011C08

@ ======================================================================
@ sub_02011C0C  [arm]  addr=0x02011C0C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_02011C0C:
    .arm
    ldr      r2, [pc, #0x14]          @ 02011C0C 14209fe5
    ldrh     r1, [r2]                 @ 02011C10 b010d2e1
    tst      r1, #1                   @ 02011C14 010011e3
    ldrne    r0, [pc, #0xc]           @ 02011C18 0c009f15
    andne    r0, r1, r0               @ 02011C1C 00000110
    strhne   r0, [r2]                 @ 02011C20 b000c211
    bx       lr                       @ 02011C24 1eff2fe1
    .word    0x02FFFF96          @ 02011C28
    .word    0x0000FFFE          @ 02011C2C

@ ======================================================================
@ sub_02011C30  [arm]  addr=0x02011C30 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011734
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011C30:
    .arm
    push     {r3, lr}                 @ 02011C30 08402de9
    bl       sub_02011734             @ 02011C34 befeffeb
    cmp      r0, #0                   @ 02011C38 000050e3
    movne    r0, #0                   @ 02011C3C 0000a013
    ldreq    r0, [pc, #8]             @ 02011C40 08009f05
    ldreq    r0, [r0, #4]             @ 02011C44 04009005
    ldreq    r0, [r0, #4]             @ 02011C48 04009005
    pop      {r3, pc}                 @ 02011C4C 0880bde8
    .word    0x0215EDCC          @ 02011C50

@ ======================================================================
@ sub_02011C54  [arm]  addr=0x02011C54 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 5 known site(s)
@ ======================================================================
sub_02011C54:
    .arm
    push     {r4, lr}                 @ 02011C54 10402de9
    bl       os_disable_irq           @ 02011C58 a5d5ffeb
    ldr      r1, [pc, #0x1c]          @ 02011C5C 1c109fe5
    ldr      r1, [r1, #4]             @ 02011C60 041091e5
    cmp      r1, #0                   @ 02011C64 000051e3
    addne    r1, r1, #0x100           @ 02011C68 011c8112
    ldrhne   r4, [r1, #0x50]          @ 02011C6C b045d111
    moveq    r4, #0                   @ 02011C70 0040a003
    bl       os_restore_irq           @ 02011C74 a3d5ffeb
    mov      r0, r4                   @ 02011C78 0400a0e1
    pop      {r4, pc}                 @ 02011C7C 1080bde8
    .word    0x0215EDCC          @ 02011C80

@ ======================================================================
@ sub_02011C84  [arm]  addr=0x02011C84 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 4 known site(s)
@ ======================================================================
sub_02011C84:
    .arm
    push     {r4, lr}                 @ 02011C84 10402de9
    bl       os_disable_irq           @ 02011C88 99d5ffeb
    ldr      r1, [pc, #0x1c]          @ 02011C8C 1c109fe5
    ldr      r1, [r1, #4]             @ 02011C90 041091e5
    cmp      r1, #0                   @ 02011C94 000051e3
    ldrne    r4, [r1, #0x14c]         @ 02011C98 4c419115
    moveq    r4, #0                   @ 02011C9C 0040a003
    bl       os_restore_irq           @ 02011CA0 98d5ffeb
    lsl      r0, r4, #0x10            @ 02011CA4 0408a0e1
    lsr      r0, r0, #0x10            @ 02011CA8 2008a0e1
    pop      {r4, pc}                 @ 02011CAC 1080bde8
    .word    0x0215EDCC          @ 02011CB0

@ ======================================================================
@ sub_02011CB4  [arm]  addr=0x02011CB4 size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02011CB4:
    .arm
    ldr      r1, [pc, #0x1c]          @ 02011CB4 1c109fe5 | ptr 0x02011CFC
    ldr      r2, [pc, #0x1c]          @ 02011CB8 1c209fe5
    ldr      r0, [pc, #0x1c]          @ 02011CBC 1c009fe5
    str      r1, [r2, #8]             @ 02011CC0 081082e5
    mov      r3, #0                   @ 02011CC4 0030a0e3
    ldr      ip, [pc, #0x14]          @ 02011CC8 14c09fe5 | ptr 0x0200EDB8
    mov      r1, #0x3e8               @ 02011CCC fa1fa0e3
    str      r3, [r2, #0xc]           @ 02011CD0 0c3082e5
    bx       ip                       @ 02011CD4 1cff2fe1
    .word    0x02011CFC          @ 02011CD8
    .word    0x0215EDCC          @ 02011CDC
    .word    0x0215EDD4          @ 02011CE0
    .word    0x0200EDB8          @ 02011CE4

@ ======================================================================
@ thunk_02011CE8  [arm]  addr=0x02011CE8 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02011CE8:
    .arm
    ldr      r0, [pc, #4]             @ 02011CE8 04009fe5
    ldr      ip, [pc, #4]             @ 02011CEC 04c09fe5 | func pointer
    bx       ip                       @ 02011CF0 1cff2fe1
    .word    0x0215EDD4          @ 02011CF4
    .word    0x0200EDDC          @ 02011CF8 | func pointer -> sub_0200EDDC
    .word    0xE59FC000          @ 02011CFC
    .word    0xE12FFF1C          @ 02011D00
    .word    0x020076A4          @ 02011D04 | func pointer -> cache_mpu_020076A4

@ ======================================================================
@ sub_02011D08  [arm]  addr=0x02011D08 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02011734, os_restore_irq, thunk_02011724
@   - Called from 2 known site(s)
@ ======================================================================
sub_02011D08:
    .arm
    push     {r4, r5, r6, lr}         @ 02011D08 70402de9
    mov      r6, r0                   @ 02011D0C 0060a0e1
    bl       os_disable_irq           @ 02011D10 77d5ffeb
    mov      r5, r0                   @ 02011D14 0050a0e1
    bl       sub_02011734             @ 02011D18 85feffeb
    movs     r4, r0                   @ 02011D1C 0040b0e1
    beq      loc_02011D34             @ 02011D20 0300000a
    mov      r0, r5                   @ 02011D24 0500a0e1
    bl       os_restore_irq           @ 02011D28 76d5ffeb
    mov      r0, r4                   @ 02011D2C 0400a0e1
    pop      {r4, r5, r6, pc}         @ 02011D30 7080bde8
loc_02011D34:
    bl       thunk_02011724           @ 02011D34 7afeffeb
    str      r6, [r0, #0xc8]          @ 02011D38 c86080e5
    mov      r0, r5                   @ 02011D3C 0500a0e1
    bl       os_restore_irq           @ 02011D40 70d5ffeb
    mov      r0, #0                   @ 02011D44 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02011D48 7080bde8

@ ======================================================================
@ sub_02011D4C  [arm]  addr=0x02011D4C size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, sub_0200747C, os_disable_irq, sub_02011734, os_restore_irq, thunk_02011724, sub_02011C84, sub_02011C54
@   - Called from 4 known site(s)
@ ======================================================================
sub_02011D4C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02011D4C f8412de9
    sub      sp, sp, #0x44            @ 02011D50 44d04de2
    movs     r5, r1                   @ 02011D54 0150b0e1
    mov      r6, r0                   @ 02011D58 0060a0e1
    mov      r4, r2                   @ 02011D5C 0240a0e1
    beq      loc_02011DB4             @ 02011D60 1300000a
    mov      r7, #0                   @ 02011D64 0070a0e3
    add      r0, sp, #0               @ 02011D68 00008de2
    mov      r1, r7                   @ 02011D6C 0710a0e1
    mov      r2, #0x44                @ 02011D70 4420a0e3
    bl       mi_cpu_fill8             @ 02011D74 83d8ffeb
    ldr      r1, [pc, #0xa0]          @ 02011D78 a0109fe5
    mov      r3, #0x82                @ 02011D7C 8230a0e3
    mov      r2, #0x19                @ 02011D80 1920a0e3
    add      r0, sp, #0x14            @ 02011D84 14008de2
    strh     r3, [sp]                 @ 02011D88 b030cde1
    strh     r7, [sp, #2]             @ 02011D8C b270cde1
    strh     r2, [sp, #4]             @ 02011D90 b420cde1
    strh     r6, [sp, #6]             @ 02011D94 b660cde1
    str      r7, [sp, #8]             @ 02011D98 08708de5
    str      r7, [sp, #0xc]           @ 02011D9C 0c708de5
    strh     r7, [sp, #0x10]          @ 02011DA0 b071cde1
    strh     r1, [sp, #0x1a]          @ 02011DA4 ba11cde1
    str      r4, [sp, #0x1c]          @ 02011DA8 1c408de5
    strh     r7, [sp, #0x12]          @ 02011DAC b271cde1
    bl       sub_0200747C             @ 02011DB0 b1d5ffeb
loc_02011DB4:
    bl       os_disable_irq           @ 02011DB4 4ed5ffeb
    mov      r8, r0                   @ 02011DB8 0080a0e1
    bl       sub_02011734             @ 02011DBC 5cfeffeb
    movs     r7, r0                   @ 02011DC0 0070b0e1
    beq      loc_02011DDC             @ 02011DC4 0400000a
    mov      r0, r8                   @ 02011DC8 0800a0e1
    bl       os_restore_irq           @ 02011DCC 4dd5ffeb
    add      sp, sp, #0x44            @ 02011DD0 44d08de2
    mov      r0, r7                   @ 02011DD4 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02011DD8 f881bde8
loc_02011DDC:
    bl       thunk_02011724           @ 02011DDC 50feffeb
    add      r0, r0, r6, lsl #2       @ 02011DE0 060180e0
    str      r5, [r0, #0xcc]          @ 02011DE4 cc5080e5
    str      r4, [r0, #0x10c]         @ 02011DE8 0c4180e5
    cmp      r5, #0                   @ 02011DEC 000055e3
    beq      loc_02011E0C             @ 02011DF0 0500000a
    bl       sub_02011C84             @ 02011DF4 a2ffffeb
    strh     r0, [sp, #0x22]          @ 02011DF8 b202cde1
    bl       sub_02011C54             @ 02011DFC 94ffffeb
    strh     r0, [sp, #0x20]          @ 02011E00 b002cde1
    add      r0, sp, #0               @ 02011E04 00008de2
    blx      r5                       @ 02011E08 35ff2fe1
loc_02011E0C:
    mov      r0, r8                   @ 02011E0C 0800a0e1
    bl       os_restore_irq           @ 02011E10 3cd5ffeb
    mov      r0, #0                   @ 02011E14 0000a0e3
    add      sp, sp, #0x44            @ 02011E18 44d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02011E1C f881bde8
    .word    0x0000FFFF          @ 02011E20

@ ======================================================================
@ sub_02011E24  [arm]  addr=0x02011E24 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011734, cache_mpu_0200611C, sub_02007F3C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02011E24:
    .arm
    push     {r4, r5, r6, lr}         @ 02011E24 70402de9
    mov      r6, r0                   @ 02011E28 0060a0e1
    bl       thunk_02011724           @ 02011E2C 3cfeffeb
    mov      r5, r0                   @ 02011E30 0050a0e1
    bl       sub_02011734             @ 02011E34 3efeffeb
    cmp      r0, #0                   @ 02011E38 000050e3
    popne    {r4, r5, r6, pc}         @ 02011E3C 7080bd18
    cmp      r6, #0                   @ 02011E40 000056e3
    moveq    r0, #6                   @ 02011E44 0600a003
    popeq    {r4, r5, r6, pc}         @ 02011E48 7080bd08
    mov      r4, #0x7d0               @ 02011E4C 7d4ea0e3
    ldr      r0, [r5, #4]             @ 02011E50 040095e5
    mov      r1, r4                   @ 02011E54 0410a0e1
    bl       cache_mpu_0200611C       @ 02011E58 afd0ffeb
    ldr      r0, [r5, #4]             @ 02011E5C 040095e5
    mov      r1, r6                   @ 02011E60 0610a0e1
    mov      r2, r4                   @ 02011E64 0420a0e1
    bl       sub_02007F3C             @ 02011E68 33d8ffeb
    mov      r0, #0                   @ 02011E6C 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02011E70 7080bde8

@ ======================================================================
@ sub_02011E74  [arm]  addr=0x02011E74 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011E74:
    .arm
    push     {r3, r4, r5, lr}         @ 02011E74 38402de9
    bl       thunk_02011724           @ 02011E78 29feffeb
    mov      r5, r0                   @ 02011E7C 0050a0e1
    mov      r0, #2                   @ 02011E80 0200a0e3
    mov      r1, #7                   @ 02011E84 0710a0e3
    mov      r2, #8                   @ 02011E88 0820a0e3
    bl       sub_02011794             @ 02011E8C 40feffeb
    cmp      r0, #0                   @ 02011E90 000050e3
    movne    r0, #0                   @ 02011E94 0000a013
    popne    {r3, r4, r5, pc}         @ 02011E98 3880bd18
    ldr      r0, [r5, #4]             @ 02011E9C 040095e5
    mov      r4, #4                   @ 02011EA0 0440a0e3
    mov      r1, r4                   @ 02011EA4 0410a0e1
    add      r0, r0, #0xc             @ 02011EA8 0c0080e2
    bl       cache_mpu_0200611C       @ 02011EAC 9ad0ffeb
    ldr      r2, [r5, #4]             @ 02011EB0 042095e5
    ldr      r0, [r2, #0xc]           @ 02011EB4 0c0092e5
    cmp      r0, #1                   @ 02011EB8 010050e3
    moveq    r0, #0                   @ 02011EBC 0000a003
    popeq    {r3, r4, r5, pc}         @ 02011EC0 3880bd08
    mov      r1, r4                   @ 02011EC4 0410a0e1
    add      r0, r2, #0x3c            @ 02011EC8 3c0082e2
    bl       cache_mpu_0200611C       @ 02011ECC 92d0ffeb
    ldr      r0, [r5, #4]             @ 02011ED0 040095e5
    ldrh     r0, [r0, #0x3c]          @ 02011ED4 bc03d0e1
    add      r0, r0, #0x1f            @ 02011ED8 1f0080e2
    bic      r0, r0, #0x1f            @ 02011EDC 1f00c0e3
    pop      {r3, r4, r5, pc}         @ 02011EE0 3880bde8

@ ======================================================================
@ sub_02011EE4  [arm]  addr=0x02011EE4 size=0xCC  category=unknown
@   - Uses multiply instructions
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011EE4:
    .arm
    push     {r4, r5, r6, lr}         @ 02011EE4 70402de9
    bl       thunk_02011724           @ 02011EE8 0dfeffeb
    mov      r5, #2                   @ 02011EEC 0250a0e3
    mov      r4, r0                   @ 02011EF0 0040a0e1
    mov      r0, r5                   @ 02011EF4 0500a0e1
    mov      r1, #7                   @ 02011EF8 0710a0e3
    mov      r2, #8                   @ 02011EFC 0820a0e3
    bl       sub_02011794             @ 02011F00 23feffeb
    cmp      r0, #0                   @ 02011F04 000050e3
    movne    r0, #0                   @ 02011F08 0000a013
    popne    {r4, r5, r6, pc}         @ 02011F0C 7080bd18
    ldr      r0, [r4, #4]             @ 02011F10 040094e5
    mov      r1, #4                   @ 02011F14 0410a0e3
    add      r0, r0, #0xc             @ 02011F18 0c0080e2
    bl       cache_mpu_0200611C       @ 02011F1C 7ed0ffeb
    ldr      r2, [r4, #4]             @ 02011F20 042094e5
    ldr      r0, [r2, #0xc]           @ 02011F24 0c0092e5
    cmp      r0, #1                   @ 02011F28 010050e3
    moveq    r0, #0                   @ 02011F2C 0000a003
    popeq    {r4, r5, r6, pc}         @ 02011F30 7080bd08
    mov      r1, r5                   @ 02011F34 0510a0e1
    add      r0, r2, #0x188           @ 02011F38 620f82e2
    bl       cache_mpu_0200611C       @ 02011F3C 76d0ffeb
    ldr      r2, [r4, #4]             @ 02011F40 042094e5
    mov      r5, #2                   @ 02011F44 0250a0e3
    add      r0, r2, #0x100           @ 02011F48 010c82e2
    ldrh     r0, [r0, #0x88]          @ 02011F4C b808d0e1
    mov      r6, #1                   @ 02011F50 0160a0e3
    mov      r1, r5                   @ 02011F54 0510a0e1
    cmp      r0, #0                   @ 02011F58 000050e3
    add      r0, r2, #0x3e            @ 02011F5C 3e0082e2
    movne    r6, #0                   @ 02011F60 0060a013
    bl       cache_mpu_0200611C       @ 02011F64 6cd0ffeb
    ldr      r0, [r4, #4]             @ 02011F68 040094e5
    cmp      r6, #1                   @ 02011F6C 010056e3
    ldrh     r6, [r0, #0x3e]          @ 02011F70 be63d0e1
    addne    r0, r6, #0x51            @ 02011F74 51008612
    bicne    r0, r0, #0x1f            @ 02011F78 1f00c013
    lslne    r0, r0, #1               @ 02011F7C 8000a011
    popne    {r4, r5, r6, pc}         @ 02011F80 7080bd18
    mov      r1, r5                   @ 02011F84 0510a0e1
    add      r0, r0, #0xf8            @ 02011F88 f80080e2
    bl       cache_mpu_0200611C       @ 02011F8C 62d0ffeb
    ldr      r0, [r4, #4]             @ 02011F90 040094e5
    add      r1, r6, #0xc             @ 02011F94 0c1086e2
    ldrh     r0, [r0, #0xf8]          @ 02011F98 b80fd0e1
    mul      r0, r1, r0               @ 02011F9C 910000e0
    add      r0, r0, #0x29            @ 02011FA0 290080e2
    bic      r0, r0, #0x1f            @ 02011FA4 1f00c0e3
    lsl      r0, r0, #1               @ 02011FA8 8000a0e1
    pop      {r4, r5, r6, pc}         @ 02011FAC 7080bde8

@ ======================================================================
@ sub_02011FB0  [arm]  addr=0x02011FB0 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011734, sub_02011FEC, sub_02011FF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011FB0:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02011FB0 78402de9
    sub      sp, sp, #0x3c            @ 02011FB4 3cd04de2
    mov      r5, r0                   @ 02011FB8 0050a0e1
    mov      r4, r1                   @ 02011FBC 0140a0e1
    bl       thunk_02011724           @ 02011FC0 d7fdffeb
    mov      r6, r0                   @ 02011FC4 0060a0e1
    bl       sub_02011734             @ 02011FC8 d9fdffeb
    cmp      r0, #0                   @ 02011FCC 000050e3
    addne    sp, sp, #0x3c            @ 02011FD0 3cd08d12
    movne    r0, #0                   @ 02011FD4 0000a013
    popne    {r3, r4, r5, r6, pc}     @ 02011FD8 7880bd18
    cmp      r4, #1                   @ 02011FDC 010054e3
    blo      sub_02011FEC             @ 02011FE0 0100003a
    cmp      r4, #0xf                 @ 02011FE4 0f0054e3
    bls      sub_02011FF8             @ 02011FE8 0200009a

@ ======================================================================
@ sub_02011FEC  [arm]  addr=0x02011FEC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011FEC:
    .arm
    add      sp, sp, #0x3c            @ 02011FEC 3cd08de2
    mov      r0, #0                   @ 02011FF0 0000a0e3
    pop      {r3, r4, r5, r6, pc}     @ 02011FF4 7880bde8

@ ======================================================================
@ sub_02011FF8  [arm]  addr=0x02011FF8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C, sub_0201204C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02011FF8:
    .arm
    ldr      r0, [r6, #4]             @ 02011FF8 040096e5
    mov      r1, #2                   @ 02011FFC 0210a0e3
    add      r0, r0, #0x82            @ 02012000 820080e2
    add      r0, r0, #0x100           @ 02012004 010c80e2
    bl       cache_mpu_0200611C       @ 02012008 43d0ffeb
    ldr      r0, [r6, #4]             @ 0201200C 040096e5
    mov      r1, #1                   @ 02012010 0110a0e3
    add      r0, r0, #0x100           @ 02012014 010c80e2
    ldrh     r0, [r0, #0x82]          @ 02012018 b208d0e1
    tst      r0, r1, lsl r4           @ 0201201C 110410e1
    addeq    sp, sp, #0x3c            @ 02012020 3cd08d02
    moveq    r0, #0                   @ 02012024 0000a003
    popeq    {r3, r4, r5, r6, pc}     @ 02012028 7880bd08
    ldrh     r0, [r5, #4]             @ 0201202C b400d5e1
    cmp      r0, #0                   @ 02012030 000050e3
    beq      loc_02012040             @ 02012034 0100000a
    cmp      r0, #0xf                 @ 02012038 0f0050e3
    bls      sub_0201204C             @ 0201203C 0200009a
loc_02012040:
    add      sp, sp, #0x3c            @ 02012040 3cd08de2
    mov      r0, #0                   @ 02012044 0000a0e3
    pop      {r3, r4, r5, r6, pc}     @ 02012048 7880bde8

@ ======================================================================
@ sub_0201204C  [arm]  addr=0x0201204C size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201204C:
    .arm
    add      r0, r5, #0xa             @ 0201204C 0a0085e2
    str      r0, [sp]                 @ 02012050 00008de5
    mov      r6, #0                   @ 02012054 0060a0e3
    add      r3, sp, #0               @ 02012058 00308de2

@ ======================================================================
@ sub_0201205C  [arm]  addr=0x0201205C size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201205C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201205C:
    .arm
    ldr      r0, [r3, r6, lsl #2]     @ 0201205C 060193e7
    ldrh     r1, [r0, #4]             @ 02012060 b410d0e1
    cmp      r4, r1                   @ 02012064 010054e1
    addeq    sp, sp, #0x3c            @ 02012068 3cd08d02
    popeq    {r3, r4, r5, r6, pc}     @ 0201206C 7880bd08
    add      r6, r6, #1               @ 02012070 016086e2
    add      r1, r3, r6, lsl #2       @ 02012074 061183e0
    ldrh     r0, [r5, #4]             @ 02012078 b400d5e1
    ldrh     r2, [r5, #6]             @ 0201207C b620d5e1
    ldr      r1, [r1, #-4]            @ 02012080 041011e5
    cmp      r6, r0                   @ 02012084 000056e1
    add      r0, r2, r1               @ 02012088 010082e0
    str      r0, [r3, r6, lsl #2]     @ 0201208C 060183e7
    blt      sub_0201205C             @ 02012090 f1ffffba
    mov      r0, #0                   @ 02012094 0000a0e3
    add      sp, sp, #0x3c            @ 02012098 3cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 0201209C 7880bde8

@ ======================================================================
@ sub_020120A0  [arm]  addr=0x020120A0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011734
@   - Called from 4 known site(s)
@ ======================================================================
sub_020120A0:
    .arm
    push     {r3, lr}                 @ 020120A0 08402de9
    bl       sub_02011734             @ 020120A4 a2fdffeb
    cmp      r0, #0                   @ 020120A8 000050e3
    movne    r0, #0x8000              @ 020120AC 0209a013
    ldreq    r0, [pc, #4]             @ 020120B0 04009f05
    ldrheq   r0, [r0]                 @ 020120B4 b000d001
    pop      {r3, pc}                 @ 020120B8 0880bde8
    .word    0x02FFFCFA          @ 020120BC

@ ======================================================================
@ sub_020120C0  [arm]  addr=0x020120C0 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011734, cache_mpu_0200611C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020120C0:
    .arm
    push     {r3, r4, r5, lr}         @ 020120C0 38402de9
    bl       thunk_02011724           @ 020120C4 96fdffeb
    mov      r5, r0                   @ 020120C8 0050a0e1
    bl       sub_02011734             @ 020120CC 98fdffeb
    cmp      r0, #0                   @ 020120D0 000050e3
    movne    r0, #0                   @ 020120D4 0000a013
    popne    {r3, r4, r5, pc}         @ 020120D8 3880bd18
    mov      r4, #2                   @ 020120DC 0240a0e3
    ldr      r0, [r5, #4]             @ 020120E0 040095e5
    mov      r1, r4                   @ 020120E4 0410a0e1
    bl       cache_mpu_0200611C       @ 020120E8 0bd0ffeb
    ldr      r1, [r5, #4]             @ 020120EC 041095e5
    ldrh     r0, [r1]                 @ 020120F0 b000d1e1
    cmp      r0, #9                   @ 020120F4 090050e3
    beq      loc_0201210C             @ 020120F8 0300000a
    cmp      r0, #0xa                 @ 020120FC 0a0050e3
    cmpne    r0, #0xb                 @ 02012100 0b005013
    beq      loc_02012134             @ 02012104 0a00000a
    b        loc_0201214C             @ 02012108 0f0000ea
loc_0201210C:
    add      r0, r1, #0x82            @ 0201210C 820081e2
    mov      r1, r4                   @ 02012110 0410a0e1
    add      r0, r0, #0x100           @ 02012114 010c80e2
    bl       cache_mpu_0200611C       @ 02012118 ffcfffeb
    ldr      r1, [r5, #4]             @ 0201211C 041095e5
    add      r0, r1, #0x100           @ 02012120 010c81e2
    ldrh     r0, [r0, #0x82]          @ 02012124 b208d0e1
    cmp      r0, #0                   @ 02012128 000050e3
    moveq    r0, #0                   @ 0201212C 0000a003
    popeq    {r3, r4, r5, pc}         @ 02012130 3880bd08
loc_02012134:
    add      r0, r1, #0xbc            @ 02012134 bc0081e2
    mov      r1, #2                   @ 02012138 0210a0e3
    bl       cache_mpu_0200611C       @ 0201213C f6cfffeb
    ldr      r0, [r5, #4]             @ 02012140 040095e5
    ldrh     r0, [r0, #0xbc]          @ 02012144 bc0bd0e1
    pop      {r3, r4, r5, pc}         @ 02012148 3880bde8
loc_0201214C:
    mov      r0, #0                   @ 0201214C 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02012150 3880bde8

@ ======================================================================
@ sub_02012154  [arm]  addr=0x02012154 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200747C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012154:
    .arm
    push     {r4, lr}                 @ 02012154 10402de9
    sub      sp, sp, #8               @ 02012158 08d04de2
    add      r4, sp, #0               @ 0201215C 00408de2
    mov      r0, r4                   @ 02012160 0400a0e1
    bl       sub_0200747C             @ 02012164 c4d4ffeb
    mov      r2, #0                   @ 02012168 0020a0e3
    mov      r1, r2                   @ 0201216C 0210a0e1

@ ======================================================================
@ sub_02012170  [arm]  addr=0x02012170 size=0x78  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02012170
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012170:
    .arm
    ldrb     r0, [r4, r2]             @ 02012170 0200d4e7
    add      r2, r2, #1               @ 02012174 012082e2
    cmp      r2, #6                   @ 02012178 060052e3
    add      r0, r1, r0               @ 0201217C 000081e0
    lsl      r0, r0, #0x10            @ 02012180 0008a0e1
    lsr      r1, r0, #0x10            @ 02012184 2018a0e1
    blt      sub_02012170             @ 02012188 f8ffffba
    ldr      r0, [pc, #0x4c]          @ 0201218C 4c009fe5
    ldr      ip, [pc, #0x4c]          @ 02012190 4cc09fe5
    ldr      r0, [r0]                 @ 02012194 000090e5
    mov      r3, #0x14                @ 02012198 1430a0e3
    lsl      r0, r0, #0x10            @ 0201219C 0008a0e1
    add      r0, r1, r0, lsr #16      @ 020121A0 200881e0
    lsl      r0, r0, #0x10            @ 020121A4 0008a0e1
    lsr      r0, r0, #0x10            @ 020121A8 2008a0e1
    rsb      r0, r0, r0, lsl #3       @ 020121AC 800160e0
    lsl      r0, r0, #0x10            @ 020121B0 0008a0e1
    lsr      r2, r0, #0x10            @ 020121B4 2028a0e1
    lsr      r1, r2, #0x1f            @ 020121B8 a21fa0e1
    smull    r2, lr, ip, r2           @ 020121BC 9c22cee0
    add      lr, r1, lr, asr #3       @ 020121C0 cee181e0
    smull    r1, r2, r3, lr           @ 020121C4 931ec2e0
    rsb      lr, r1, r0, lsr #16      @ 020121C8 20e861e0
    add      r0, lr, #0xc8            @ 020121CC c8008ee2
    lsl      r0, r0, #0x10            @ 020121D0 0008a0e1
    lsr      r0, r0, #0x10            @ 020121D4 2008a0e1
    add      sp, sp, #8               @ 020121D8 08d08de2
    pop      {r4, pc}                 @ 020121DC 1080bde8
    .word    0x02FFFC3C          @ 020121E0
    .word    0x66666667          @ 020121E4

@ ======================================================================
@ sub_020121E8  [arm]  addr=0x020121E8 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200747C
@   - Called from 2 known site(s)
@ ======================================================================
sub_020121E8:
    .arm
    push     {r4, lr}                 @ 020121E8 10402de9
    sub      sp, sp, #8               @ 020121EC 08d04de2
    add      r4, sp, #0               @ 020121F0 00408de2
    mov      r0, r4                   @ 020121F4 0400a0e1
    bl       sub_0200747C             @ 020121F8 9fd4ffeb
    mov      r1, #0                   @ 020121FC 0010a0e3
    mov      r2, r1                   @ 02012200 0120a0e1

@ ======================================================================
@ sub_02012204  [arm]  addr=0x02012204 size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02012204
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012204:
    .arm
    ldrb     r0, [r4, r1]             @ 02012204 0100d4e7
    add      r1, r1, #1               @ 02012208 011081e2
    cmp      r1, #6                   @ 0201220C 060051e3
    add      r0, r2, r0               @ 02012210 000082e0
    lsl      r0, r0, #0x10            @ 02012214 0008a0e1
    lsr      r2, r0, #0x10            @ 02012218 2028a0e1
    blt      sub_02012204             @ 0201221C f8ffffba
    ldr      r0, [pc, #0x50]          @ 02012220 50009fe5
    mov      r1, #0xd                 @ 02012224 0d10a0e3
    ldr      r0, [r0]                 @ 02012228 000090e5
    ldr      r3, [pc, #0x48]          @ 0201222C 48309fe5
    lsl      r0, r0, #0x10            @ 02012230 0008a0e1
    add      r0, r2, r0, lsr #16      @ 02012234 200882e0
    lsl      r0, r0, #0x10            @ 02012238 0008a0e1
    lsr      r2, r0, #0x10            @ 0201223C 2028a0e1
    mul      r0, r2, r1               @ 02012240 920100e0
    lsl      r0, r0, #0x10            @ 02012244 0008a0e1
    lsr      r2, r0, #0x10            @ 02012248 2028a0e1
    lsr      r1, r2, #0x1f            @ 0201224C a21fa0e1
    smull    r2, ip, r3, r2           @ 02012250 9322cce0
    add      ip, r1, ip, asr #2       @ 02012254 4cc181e0
    mov      r3, #0xa                 @ 02012258 0a30a0e3
    smull    r1, r2, r3, ip           @ 0201225C 931cc2e0
    rsb      ip, r1, r0, lsr #16      @ 02012260 20c861e0
    add      r0, ip, #0x1e            @ 02012264 1e008ce2
    lsl      r0, r0, #0x10            @ 02012268 0008a0e1
    lsr      r0, r0, #0x10            @ 0201226C 2008a0e1
    add      sp, sp, #8               @ 02012270 08d08de2
    pop      {r4, pc}                 @ 02012274 1080bde8
    .word    0x02FFFC3C          @ 02012278
    .word    0x66666667          @ 0201227C

@ ======================================================================
@ sub_02012280  [arm]  addr=0x02012280 size=0xB8  category=unknown
@   - Contains a loop
@   - Calls: memcpy_020123B0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012280:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02012280 f0402de9
    sub      sp, sp, #0x84            @ 02012284 84d04de2
    ldrh     r2, [r1, #0x3c]          @ 02012288 bc23d1e1
    mov      lr, r0                   @ 0201228C 00e0a0e1
    cmp      r2, #0                   @ 02012290 000052e3
    beq      loc_020122C8             @ 02012294 0b00000a
    mov      r0, #0                   @ 02012298 0000a0e3
    add      r5, sp, #0               @ 0201229C 00508de2
    strb     r0, [sp]                 @ 020122A0 0000cde5
    mov      r4, #8                   @ 020122A4 0840a0e3
loc_020122A8:
    ldm      r5!, {r0, r1, r2, r3}    @ 020122A8 0f00b5e8
    stm      lr!, {r0, r1, r2, r3}    @ 020122AC 0f00aee8
    subs     r4, r4, #1               @ 020122B0 014054e2
    bne      loc_020122A8             @ 020122B4 fbffff1a
    ldr      r0, [r5]                 @ 020122B8 000095e5
    add      sp, sp, #0x84            @ 020122BC 84d08de2
    str      r0, [lr]                 @ 020122C0 00008ee5
    pop      {r4, r5, r6, r7, pc}     @ 020122C4 f080bde8
loc_020122C8:
    ldrh     r0, [r1, #0x3e]          @ 020122C8 be03d1e1
    strb     r0, [sp]                 @ 020122CC 0000cde5
    ands     r0, r0, #0xff            @ 020122D0 ff0010e2
    bne      loc_02012300             @ 020122D4 0900001a
    add      r5, sp, #0               @ 020122D8 00508de2
    mov      r4, #8                   @ 020122DC 0840a0e3
loc_020122E0:
    ldm      r5!, {r0, r1, r2, r3}    @ 020122E0 0f00b5e8
    stm      lr!, {r0, r1, r2, r3}    @ 020122E4 0f00aee8
    subs     r4, r4, #1               @ 020122E8 014054e2
    bne      loc_020122E0             @ 020122EC fbffff1a
    ldr      r0, [r5]                 @ 020122F0 000095e5
    add      sp, sp, #0x84            @ 020122F4 84d08de2
    str      r0, [lr]                 @ 020122F8 00008ee5
    pop      {r4, r5, r6, r7, pc}     @ 020122FC f080bde8
loc_02012300:
    ldrh     r2, [r1]                 @ 02012300 b020d1e1
    cmp      r0, #0x10                @ 02012304 100050e3
    movhi    r0, #0x10                @ 02012308 1000a083
    strbhi   r0, [sp]                 @ 0201230C 0000cd85
    ldrb     r0, [sp]                 @ 02012310 0000dde5
    lsl      r2, r2, #1               @ 02012314 8220a0e1
    sub      r4, r2, #0x40            @ 02012318 404042e2
    mov      r3, #0                   @ 0201231C 0030a0e3
    cmp      r0, #0                   @ 02012320 000050e3
    mov      r2, r3                   @ 02012324 0320a0e1
    add      r0, r1, #0x40            @ 02012328 400081e2
    lsl      r4, r4, #0x10            @ 0201232C 0448a0e1
    ble      memcpy_020123B0          @ 02012330 1e0000da
    add      ip, sp, #0               @ 02012334 00c08de2

@ ======================================================================
@ sub_02012338  [arm]  addr=0x02012338 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_0201239C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012338:
    .arm
    ldrb     r5, [r0, #1]             @ 02012338 0150d0e5
    ldrb     r7, [r0]                 @ 0201233C 0070d0e5
    add      r6, ip, r2, lsl #3       @ 02012340 82618ce0
    add      r1, r5, #2               @ 02012344 021085e2
    lsl      r1, r1, #0x10            @ 02012348 0118a0e1
    add      r3, r3, r1, lsr #16      @ 0201234C 213883e0
    strb     r7, [r6, #4]             @ 02012350 0470c6e5
    lsl      r3, r3, #0x10            @ 02012354 0338a0e1
    lsr      r3, r3, #0x10            @ 02012358 2338a0e1
    strb     r5, [r6, #5]             @ 0201235C 0550c6e5
    add      r5, r0, #2               @ 02012360 025080e2
    str      r5, [r6, #8]             @ 02012364 085086e5
    cmp      r3, r4, lsr #16          @ 02012368 240853e1
    bls      sub_0201239C             @ 0201236C 0a00009a
    mov      r0, #0                   @ 02012370 0000a0e3
    strb     r0, [sp]                 @ 02012374 0000cde5
    mov      r4, #8                   @ 02012378 0840a0e3
loc_0201237C:
    ldm      ip!, {r0, r1, r2, r3}    @ 0201237C 0f00bce8
    stm      lr!, {r0, r1, r2, r3}    @ 02012380 0f00aee8
    subs     r4, r4, #1               @ 02012384 014054e2
    bne      loc_0201237C             @ 02012388 fbffff1a
    ldr      r0, [ip]                 @ 0201238C 00009ce5
    add      sp, sp, #0x84            @ 02012390 84d08de2
    str      r0, [lr]                 @ 02012394 00008ee5
    pop      {r4, r5, r6, r7, pc}     @ 02012398 f080bde8

@ ======================================================================
@ sub_0201239C  [arm]  addr=0x0201239C size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02012338
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201239C:
    .arm
    ldrb     r5, [sp]                 @ 0201239C 0050dde5
    add      r2, r2, #1               @ 020123A0 012082e2
    add      r0, r0, r1, lsr #16      @ 020123A4 210880e0
    cmp      r2, r5                   @ 020123A8 050052e1
    blt      sub_02012338             @ 020123AC e1ffffba

@ ======================================================================
@ memcpy_020123B0  [arm]  addr=0x020123B0 size=0x28  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
memcpy_020123B0:
    .arm
    add      ip, sp, #0               @ 020123B0 00c08de2
    mov      r4, #8                   @ 020123B4 0840a0e3
loc_020123B8:
    ldm      ip!, {r0, r1, r2, r3}    @ 020123B8 0f00bce8
    stm      lr!, {r0, r1, r2, r3}    @ 020123BC 0f00aee8
    subs     r4, r4, #1               @ 020123C0 014054e2
    bne      loc_020123B8             @ 020123C4 fbffff1a
    ldr      r0, [ip]                 @ 020123C8 00009ce5
    str      r0, [lr]                 @ 020123CC 00008ee5
    add      sp, sp, #0x84            @ 020123D0 84d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020123D4 f080bde8

@ ======================================================================
@ sub_020123D8  [arm]  addr=0x020123D8 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200EED0, sub_0200F054
@   - Called from 1 known site(s)
@ ======================================================================
sub_020123D8:
    .arm
    push     {r3, r4, lr}             @ 020123D8 18402de9
    sub      sp, sp, #0xc             @ 020123DC 0cd04de2
    ldr      r4, [pc, #0x5c]          @ 020123E0 5c409fe5 | ptr 0x02146194
    ldr      r0, [r4]                 @ 020123E4 000094e5
    cmp      r0, #0x10000             @ 020123E8 010850e3
    bne      loc_0201241C             @ 020123EC 0a00001a
    bl       sub_0200EED0             @ 020123F0 b6f2ffeb
    add      r0, sp, #0               @ 020123F4 00008de2
    bl       sub_0200F054             @ 020123F8 15f3ffeb
    cmp      r0, #0                   @ 020123FC 000050e3
    bne      loc_0201241C             @ 02012400 0500001a
    ldr      r1, [sp, #8]             @ 02012404 08109de5
    ldr      r0, [sp, #4]             @ 02012408 04009de5
    add      r0, r1, r0, lsl #8       @ 0201240C 000481e0
    lsl      r0, r0, #0x10            @ 02012410 0008a0e1
    lsr      r0, r0, #0x10            @ 02012414 2008a0e1
    str      r0, [r4]                 @ 02012418 000084e5
loc_0201241C:
    ldr      r1, [pc, #0x20]          @ 0201241C 20109fe5 | ptr 0x02146194
    ldr      r0, [r1]                 @ 02012420 000091e5
    add      r0, r0, #1               @ 02012424 010080e2
    lsl      r0, r0, #0x10            @ 02012428 0008a0e1
    lsr      r2, r0, #0x10            @ 0201242C 2028a0e1
    lsl      r0, r2, #0x10            @ 02012430 0208a0e1
    str      r2, [r1]                 @ 02012434 002081e5
    lsr      r0, r0, #0x10            @ 02012438 2008a0e1
    add      sp, sp, #0xc             @ 0201243C 0cd08de2
    pop      {r3, r4, pc}             @ 02012440 1880bde8
    .word    0x02146194          @ 02012444
    .word    0xE59FC004          @ 02012448
    .word    0xE3A01000          @ 0201244C
    .word    0xE12FFF1C          @ 02012450
    .word    0x02012458          @ 02012454 | func pointer -> sub_02012458

@ ======================================================================
@ sub_02012458  [arm]  addr=0x02012458 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011CB4, thunk_02011724, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012458:
    .arm
    push     {r4, r5, r6, lr}         @ 02012458 70402de9
    sub      sp, sp, #8               @ 0201245C 08d04de2
    mov      r6, r0                   @ 02012460 0060a0e1
    mov      r5, r1                   @ 02012464 0150a0e1
    mov      r0, #1                   @ 02012468 0100a0e3
    mov      r1, #0                   @ 0201246C 0010a0e3
    bl       sub_02011794             @ 02012470 c7fcffeb
    cmp      r0, #0                   @ 02012474 000050e3
    addne    sp, sp, #8               @ 02012478 08d08d12
    popne    {r4, r5, r6, pc}         @ 0201247C 7080bd18
    mov      r4, #3                   @ 02012480 0340a0e3
    mov      r0, r4                   @ 02012484 0400a0e1
    mov      r1, r6                   @ 02012488 0610a0e1
    bl       sub_02011590             @ 0201248C 3ffcffeb
    bl       sub_02011CB4             @ 02012490 07feffeb
    bl       thunk_02011724           @ 02012494 a2fcffeb
    mov      r3, r0                   @ 02012498 0030a0e1
    ldr      r2, [r3, #0x10]          @ 0201249C 102093e5
    mov      r0, r4                   @ 020124A0 0400a0e1
    stm      sp, {r2, r5}             @ 020124A4 24008de8
    mov      r1, #4                   @ 020124A8 0410a0e3
    ldm      r3, {r2, r3}             @ 020124AC 0c0093e8
    bl       sub_02011608             @ 020124B0 54fcffeb
    cmp      r0, #0                   @ 020124B4 000050e3
    moveq    r0, #2                   @ 020124B8 0200a003
    add      sp, sp, #8               @ 020124BC 08d08de2
    pop      {r4, r5, r6, pc}         @ 020124C0 7080bde8

@ ======================================================================
@ sub_020124C4  [arm]  addr=0x020124C4 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_020124C4:
    .arm
    push     {r3, r4, r5, lr}         @ 020124C4 38402de9
    mov      r5, r0                   @ 020124C8 0050a0e1
    mov      r0, #1                   @ 020124CC 0100a0e3
    mov      r1, r0                   @ 020124D0 0010a0e1
    bl       sub_02011794             @ 020124D4 aefcffeb
    cmp      r0, #0                   @ 020124D8 000050e3
    popne    {r3, r4, r5, pc}         @ 020124DC 3880bd18
    mov      r4, #4                   @ 020124E0 0440a0e3
    mov      r0, r4                   @ 020124E4 0400a0e1
    mov      r1, r5                   @ 020124E8 0510a0e1
    bl       sub_02011590             @ 020124EC 27fcffeb
    mov      r0, r4                   @ 020124F0 0400a0e1
    mov      r1, #0                   @ 020124F4 0010a0e3
    bl       sub_02011608             @ 020124F8 42fcffeb
    cmp      r0, #0                   @ 020124FC 000050e3
    moveq    r0, #2                   @ 02012500 0200a003
    pop      {r3, r4, r5, pc}         @ 02012504 3880bde8

@ ======================================================================
@ sub_02012508  [arm]  addr=0x02012508 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012508:
    .arm
    push     {r3, r4, r5, lr}         @ 02012508 38402de9
    mov      r5, r0                   @ 0201250C 0050a0e1
    mov      r0, #1                   @ 02012510 0100a0e3
    mov      r1, r0                   @ 02012514 0010a0e1
    bl       sub_02011794             @ 02012518 9dfcffeb
    cmp      r0, #0                   @ 0201251C 000050e3
    popne    {r3, r4, r5, pc}         @ 02012520 3880bd18
    mov      r4, #5                   @ 02012524 0540a0e3
    mov      r0, r4                   @ 02012528 0400a0e1
    mov      r1, r5                   @ 0201252C 0510a0e1
    bl       sub_02011590             @ 02012530 16fcffeb
    mov      r0, r4                   @ 02012534 0400a0e1
    mov      r1, #0                   @ 02012538 0010a0e3
    bl       sub_02011608             @ 0201253C 31fcffeb
    cmp      r0, #0                   @ 02012540 000050e3
    moveq    r0, #2                   @ 02012544 0200a003
    pop      {r3, r4, r5, pc}         @ 02012548 3880bde8

@ ======================================================================
@ sub_0201254C  [arm]  addr=0x0201254C size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 2 known site(s)
@ ======================================================================
sub_0201254C:
    .arm
    push     {r4, r5, r6, lr}         @ 0201254C 70402de9
    mov      r5, #2                   @ 02012550 0250a0e3
    mov      r6, r0                   @ 02012554 0060a0e1
    mov      r1, r5                   @ 02012558 0510a0e1
    mov      r0, #1                   @ 0201255C 0100a0e3
    bl       sub_02011794             @ 02012560 8bfcffeb
    cmp      r0, #0                   @ 02012564 000050e3
    popne    {r4, r5, r6, pc}         @ 02012568 7080bd18
    mov      r4, #6                   @ 0201256C 0640a0e3
    mov      r0, r4                   @ 02012570 0400a0e1
    mov      r1, r6                   @ 02012574 0610a0e1
    bl       sub_02011590             @ 02012578 04fcffeb
    mov      r0, r4                   @ 0201257C 0400a0e1
    mov      r1, #0                   @ 02012580 0010a0e3
    bl       sub_02011608             @ 02012584 1ffcffeb
    cmp      r0, #0                   @ 02012588 000050e3
    moveq    r0, r5                   @ 0201258C 0500a001
    pop      {r4, r5, r6, pc}         @ 02012590 7080bde8

@ ======================================================================
@ thunk_02012594  [arm]  addr=0x02012594 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_02012594:
    .arm
    ldr      ip, [pc, #4]             @ 02012594 04c09fe5 | func pointer
    mov      r3, #0                   @ 02012598 0030a0e3
    bx       ip                       @ 0201259C 1cff2fe1
    .word    0x020125A4          @ 020125A0 | func pointer -> sub_020125A4

@ ======================================================================
@ sub_020125A4  [arm]  addr=0x020125A4 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020112CC, sub_02011590, sub_02011CB4, thunk_02011724, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_020125A4:
    .arm
    push     {r4, r5, r6, lr}         @ 020125A4 70402de9
    sub      sp, sp, #8               @ 020125A8 08d04de2
    mov      r6, r1                   @ 020125AC 0160a0e1
    mov      r1, r2                   @ 020125B0 0210a0e1
    mov      r5, r3                   @ 020125B4 0350a0e1
    bl       sub_020112CC             @ 020125B8 43fbffeb
    cmp      r0, #0                   @ 020125BC 000050e3
    addne    sp, sp, #8               @ 020125C0 08d08d12
    popne    {r4, r5, r6, pc}         @ 020125C4 7080bd18
    mov      r4, #0                   @ 020125C8 0040a0e3
    mov      r0, r4                   @ 020125CC 0400a0e1
    mov      r1, r6                   @ 020125D0 0610a0e1
    bl       sub_02011590             @ 020125D4 edfbffeb
    bl       sub_02011CB4             @ 020125D8 b5fdffeb
    bl       thunk_02011724           @ 020125DC 50fcffeb
    mov      r3, r0                   @ 020125E0 0030a0e1
    ldr      r2, [r3, #0x10]          @ 020125E4 102093e5
    mov      r0, r4                   @ 020125E8 0400a0e1
    stm      sp, {r2, r5}             @ 020125EC 24008de8
    mov      r1, #4                   @ 020125F0 0410a0e3
    ldm      r3, {r2, r3}             @ 020125F4 0c0093e8
    bl       sub_02011608             @ 020125F8 02fcffeb
    cmp      r0, #0                   @ 020125FC 000050e3
    moveq    r0, #2                   @ 02012600 0200a003
    add      sp, sp, #8               @ 02012604 08d08de2
    pop      {r4, r5, r6, pc}         @ 02012608 7080bde8

@ ======================================================================
@ sub_0201260C  [arm]  addr=0x0201260C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011750, sub_02011590, sub_02011608
@   - Called from 3 known site(s)
@ ======================================================================
sub_0201260C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201260C 38402de9
    mov      r5, r0                   @ 02012610 0050a0e1
    bl       sub_02011750             @ 02012614 4dfcffeb
    cmp      r0, #0                   @ 02012618 000050e3
    popne    {r3, r4, r5, pc}         @ 0201261C 3880bd18
    mov      r4, #1                   @ 02012620 0140a0e3
    mov      r0, r4                   @ 02012624 0400a0e1
    mov      r1, r5                   @ 02012628 0510a0e1
    bl       sub_02011590             @ 0201262C d7fbffeb
    mov      r0, r4                   @ 02012630 0400a0e1
    mov      r1, #0                   @ 02012634 0010a0e3
    bl       sub_02011608             @ 02012638 f2fbffeb
    cmp      r0, #0                   @ 0201263C 000050e3
    moveq    r0, #2                   @ 02012640 0200a003
    pop      {r3, r4, r5, pc}         @ 02012644 3880bde8

@ ======================================================================
@ sub_02012648  [arm]  addr=0x02012648 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 2 known site(s)
@ ======================================================================
sub_02012648:
    .arm
    push     {r3, r4, r5, lr}         @ 02012648 38402de9
    mov      r4, #2                   @ 0201264C 0240a0e3
    mov      r5, r0                   @ 02012650 0050a0e1
    mov      r1, r4                   @ 02012654 0410a0e1
    mov      r0, #1                   @ 02012658 0100a0e3
    bl       sub_02011794             @ 0201265C 4cfcffeb
    cmp      r0, #0                   @ 02012660 000050e3
    popne    {r3, r4, r5, pc}         @ 02012664 3880bd18
    mov      r0, r4                   @ 02012668 0400a0e1
    mov      r1, r5                   @ 0201266C 0510a0e1
    bl       sub_02011590             @ 02012670 c6fbffeb
    mov      r0, r4                   @ 02012674 0400a0e1
    mov      r1, #0                   @ 02012678 0010a0e3
    bl       sub_02011608             @ 0201267C e1fbffeb
    cmp      r0, #0                   @ 02012680 000050e3
    moveq    r0, r4                   @ 02012684 0400a001
    pop      {r3, r4, r5, pc}         @ 02012688 3880bde8

@ ======================================================================
@ sub_0201268C  [arm]  addr=0x0201268C size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02012718
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201268C:
    .arm
    push     {r3, r4, r5, lr}         @ 0201268C 38402de9
    mov      r5, r0                   @ 02012690 0050a0e1
    mov      r4, r1                   @ 02012694 0140a0e1
    mov      r0, #1                   @ 02012698 0100a0e3
    mov      r1, #2                   @ 0201269C 0210a0e3
    bl       sub_02011794             @ 020126A0 3bfcffeb
    cmp      r0, #0                   @ 020126A4 000050e3
    popne    {r3, r4, r5, pc}         @ 020126A8 3880bd18
    cmp      r4, #0                   @ 020126AC 000054e3
    moveq    r0, #6                   @ 020126B0 0600a003
    popeq    {r3, r4, r5, pc}         @ 020126B4 3880bd08
    ldrh     r0, [r4, #4]             @ 020126B8 b400d4e1
    cmp      r0, #0                   @ 020126BC 000050e3
    beq      loc_020126D4             @ 020126C0 0300000a
    ldr      r0, [r4]                 @ 020126C4 000094e5
    cmp      r0, #0                   @ 020126C8 000050e3
    moveq    r0, #6                   @ 020126CC 0600a003
    popeq    {r3, r4, r5, pc}         @ 020126D0 3880bd08
loc_020126D4:
    ldrh     r1, [r4, #0x14]          @ 020126D4 b411d4e1
    ldrh     r0, [r4, #0x34]          @ 020126D8 b403d4e1
    mov      r2, #0x2a                @ 020126DC 2a20a0e3
    cmp      r1, #0                   @ 020126E0 000051e3
    moveq    r2, #0                   @ 020126E4 0020a003
    add      r0, r0, r2               @ 020126E8 020080e0
    cmp      r0, #0x200               @ 020126EC 020c50e3
    bgt      loc_02012710             @ 020126F0 060000ca
    ldrh     r0, [r4, #0x36]          @ 020126F4 b603d4e1
    cmp      r1, #0                   @ 020126F8 000051e3
    movne    r1, #6                   @ 020126FC 0610a013
    moveq    r1, #0                   @ 02012700 0010a003
    add      r0, r0, r1               @ 02012704 010080e0
    cmp      r0, #0x200               @ 02012708 020c50e3
    ble      sub_02012718             @ 0201270C 010000da
loc_02012710:
    mov      r0, #6                   @ 02012710 0600a0e3
    pop      {r3, r4, r5, pc}         @ 02012714 3880bde8

@ ======================================================================
@ sub_02012718  [arm]  addr=0x02012718 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02012768, sub_02011590, cache_mpu_02006138, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012718:
    .arm
    mov      r0, r4                   @ 02012718 0400a0e1
    bl       sub_02012768             @ 0201271C 110000eb
    mov      r1, r5                   @ 02012720 0510a0e1
    mov      r0, #7                   @ 02012724 0700a0e3
    bl       sub_02011590             @ 02012728 98fbffeb
    mov      r0, r4                   @ 0201272C 0400a0e1
    mov      r1, #0x40                @ 02012730 4010a0e3
    bl       cache_mpu_02006138       @ 02012734 7fceffeb
    ldrh     r1, [r4, #4]             @ 02012738 b410d4e1
    cmp      r1, #0                   @ 0201273C 000051e3
    beq      loc_0201274C             @ 02012740 0100000a
    ldr      r0, [r4]                 @ 02012744 000094e5
    bl       cache_mpu_02006138       @ 02012748 7aceffeb
loc_0201274C:
    mov      r2, r4                   @ 0201274C 0420a0e1
    mov      r0, #7                   @ 02012750 0700a0e3
    mov      r1, #1                   @ 02012754 0110a0e3
    bl       sub_02011608             @ 02012758 aafbffeb
    cmp      r0, #0                   @ 0201275C 000050e3
    moveq    r0, #2                   @ 02012760 0200a003
    pop      {r3, r4, r5, pc}         @ 02012764 3880bde8

@ ======================================================================
@ sub_02012768  [arm]  addr=0x02012768 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0201278C, sub_02012794
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012768:
    .arm
    ldrh     r1, [r0, #4]             @ 02012768 b410d0e1
    cmp      r1, #0x70                @ 0201276C 700051e3
    movhi    r0, #0                   @ 02012770 0000a083
    bxhi     lr                       @ 02012774 1eff2f81
    ldrh     r1, [r0, #0x18]          @ 02012778 b811d0e1
    cmp      r1, #0xa                 @ 0201277C 0a0051e3
    blo      thunk_0201278C           @ 02012780 0100003a
    cmp      r1, #0x3e8               @ 02012784 fa0f51e3
    bls      sub_02012794             @ 02012788 0100009a

@ ======================================================================
@ thunk_0201278C  [arm]  addr=0x0201278C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0201278C:
    .arm
    mov      r0, #0                   @ 0201278C 0000a0e3
    bx       lr                       @ 02012790 1eff2fe1

@ ======================================================================
@ sub_02012794  [arm]  addr=0x02012794 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020127A8, thunk_020127B0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012794:
    .arm
    ldrh     r0, [r0, #0x32]          @ 02012794 b203d0e1
    cmp      r0, #1                   @ 02012798 010050e3
    blo      thunk_020127A8           @ 0201279C 0100003a
    cmp      r0, #0xe                 @ 020127A0 0e0050e3
    bls      thunk_020127B0           @ 020127A4 0100009a

@ ======================================================================
@ thunk_020127A8  [arm]  addr=0x020127A8 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020127A8:
    .arm
    mov      r0, #0                   @ 020127A8 0000a0e3
    bx       lr                       @ 020127AC 1eff2fe1

@ ======================================================================
@ thunk_020127B0  [arm]  addr=0x020127B0 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020127B0:
    .arm
    mov      r0, #1                   @ 020127B0 0100a0e3
    bx       lr                       @ 020127B4 1eff2fe1

@ ======================================================================
@ sub_020127B8  [arm]  addr=0x020127B8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, thunk_02011724, sub_02011590, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_020127B8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020127B8 f0412de9
    mov      r6, #1                   @ 020127BC 0160a0e3
    mov      r8, r0                   @ 020127C0 0080a0e1
    mov      r5, #2                   @ 020127C4 0250a0e3
    mov      r7, r1                   @ 020127C8 0170a0e1
    mov      r0, r6                   @ 020127CC 0600a0e1
    mov      r1, r5                   @ 020127D0 0510a0e1
    bl       sub_02011794             @ 020127D4 eefbffeb
    cmp      r0, #0                   @ 020127D8 000050e3
    popne    {r4, r5, r6, r7, r8, pc} @ 020127DC f081bd18
    bl       thunk_02011724           @ 020127E0 cffbffeb
    add      r1, r0, #0x100           @ 020127E4 011c80e2
    mov      r2, #0                   @ 020127E8 0020a0e3
    strh     r2, [r1, #0x50]          @ 020127EC b025c1e1
    mov      r4, #8                   @ 020127F0 0840a0e3
    str      r2, [r0, #0x14c]         @ 020127F4 4c2180e5
    mov      r0, r4                   @ 020127F8 0400a0e1
    mov      r1, r8                   @ 020127FC 0810a0e1
    bl       sub_02011590             @ 02012800 62fbffeb
    mov      r0, r4                   @ 02012804 0400a0e1
    mov      r1, r6                   @ 02012808 0610a0e1
    mov      r2, r7                   @ 0201280C 0720a0e1
    bl       sub_02011608             @ 02012810 7cfbffeb
    cmp      r0, #0                   @ 02012814 000050e3
    moveq    r0, r5                   @ 02012818 0500a001
    pop      {r4, r5, r6, r7, r8, pc} @ 0201281C f081bde8
    .word    0xE59FC004          @ 02012820
    .word    0xE3A01001          @ 02012824
    .word    0xE12FFF1C          @ 02012828
    .word    0x020127B8          @ 0201282C | func pointer -> sub_020127B8

@ ======================================================================
@ sub_02012830  [arm]  addr=0x02012830 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012830:
    .arm
    push     {r3, r4, r5, lr}         @ 02012830 38402de9
    mov      r5, r0                   @ 02012834 0050a0e1
    mov      r0, #1                   @ 02012838 0100a0e3
    mov      r1, #7                   @ 0201283C 0710a0e3
    bl       sub_02011794             @ 02012840 d3fbffeb
    cmp      r0, #0                   @ 02012844 000050e3
    popne    {r3, r4, r5, pc}         @ 02012848 3880bd18
    mov      r4, #9                   @ 0201284C 0940a0e3
    mov      r0, r4                   @ 02012850 0400a0e1
    mov      r1, r5                   @ 02012854 0510a0e1
    bl       sub_02011590             @ 02012858 4cfbffeb
    mov      r0, r4                   @ 0201285C 0400a0e1
    mov      r1, #0                   @ 02012860 0010a0e3
    bl       sub_02011608             @ 02012864 67fbffeb
    cmp      r0, #0                   @ 02012868 000050e3
    moveq    r0, #2                   @ 0201286C 0200a003
    pop      {r3, r4, r5, pc}         @ 02012870 3880bde8

@ ======================================================================
@ sub_02012874  [arm]  addr=0x02012874 size=0x150  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, mi_cpu_copy8, sub_020116B4
@   - Called from 4 known site(s)
@ ======================================================================
sub_02012874:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 02012874 78402de9
    sub      sp, sp, #0x3c            @ 02012878 3cd04de2
    mov      r5, r0                   @ 0201287C 0050a0e1
    mov      r0, #3                   @ 02012880 0300a0e3
    mov      r4, r1                   @ 02012884 0140a0e1
    mov      r2, r0                   @ 02012888 0020a0e1
    mov      r1, #2                   @ 0201288C 0210a0e3
    mov      r3, #5                   @ 02012890 0530a0e3
    bl       sub_02011794             @ 02012894 befbffeb
    cmp      r0, #0                   @ 02012898 000050e3
    addne    sp, sp, #0x3c            @ 0201289C 3cd08d12
    popne    {r3, r4, r5, r6, pc}     @ 020128A0 7880bd18
    cmp      r4, #0                   @ 020128A4 000054e3
    addeq    sp, sp, #0x3c            @ 020128A8 3cd08d02
    moveq    r0, #6                   @ 020128AC 0600a003
    popeq    {r3, r4, r5, r6, pc}     @ 020128B0 7880bd08
    ldr      r0, [r4]                 @ 020128B4 000094e5
    cmp      r0, #0                   @ 020128B8 000050e3
    addeq    sp, sp, #0x3c            @ 020128BC 3cd08d02
    moveq    r0, #6                   @ 020128C0 0600a003
    popeq    {r3, r4, r5, r6, pc}     @ 020128C4 7880bd08
    ldrh     r0, [r4, #4]             @ 020128C8 b400d4e1
    cmp      r0, #0x400               @ 020128CC 010b50e3
    addhi    sp, sp, #0x3c            @ 020128D0 3cd08d82
    movhi    r0, #6                   @ 020128D4 0600a083
    pophi    {r3, r4, r5, r6, pc}     @ 020128D8 7880bd88
    ldrh     r0, [r4, #0x12]          @ 020128DC b201d4e1
    cmp      r0, #0x20                @ 020128E0 200050e3
    addhi    sp, sp, #0x3c            @ 020128E4 3cd08d82
    movhi    r0, #6                   @ 020128E8 0600a083
    pophi    {r3, r4, r5, r6, pc}     @ 020128EC 7880bd88
    ldrh     r0, [r4, #0x10]          @ 020128F0 b001d4e1
    cmp      r0, #0                   @ 020128F4 000050e3
    cmpne    r0, #1                   @ 020128F8 01005013
    cmpne    r0, #2                   @ 020128FC 02005013
    cmpne    r0, #3                   @ 02012900 03005013
    addne    sp, sp, #0x3c            @ 02012904 3cd08d12
    movne    r0, #6                   @ 02012908 0600a013
    popne    {r3, r4, r5, r6, pc}     @ 0201290C 7880bd18
    add      r0, r0, #0xfe            @ 02012910 fe0080e2
    add      r0, r0, #0xff00          @ 02012914 ff0c80e2
    lsl      r0, r0, #0x10            @ 02012918 0008a0e1
    lsr      r0, r0, #0x10            @ 0201291C 2008a0e1
    cmp      r0, #1                   @ 02012920 010050e3
    bhi      loc_0201293C             @ 02012924 0400008a
    ldrh     r0, [r4, #0x34]          @ 02012928 b403d4e1
    cmp      r0, #0x20                @ 0201292C 200050e3
    addhi    sp, sp, #0x3c            @ 02012930 3cd08d82
    movhi    r0, #6                   @ 02012934 0600a083
    pophi    {r3, r4, r5, r6, pc}     @ 02012938 7880bd88
loc_0201293C:
    mov      r6, #0x26                @ 0201293C 2660a0e3
    mov      r0, r6                   @ 02012940 0600a0e1
    mov      r1, r5                   @ 02012944 0510a0e1
    bl       sub_02011590             @ 02012948 10fbffeb
    ldrh     lr, [r4, #6]             @ 0201294C b6e0d4e1
    ldrh     r5, [r4, #4]             @ 02012950 b450d4e1
    ldrh     r3, [r4, #8]             @ 02012954 b830d4e1
    ldr      ip, [r4]                 @ 02012958 00c094e5
    add      r1, sp, #0xc             @ 0201295C 0c108de2
    add      r0, r4, #0xa             @ 02012960 0a0084e2
    mov      r2, #6                   @ 02012964 0620a0e3
    strh     r6, [sp]                 @ 02012968 b060cde1
    strh     lr, [sp, #2]             @ 0201296C b2e0cde1
    str      ip, [sp, #4]             @ 02012970 04c08de5
    strh     r5, [sp, #8]             @ 02012974 b850cde1
    strh     r3, [sp, #0xa]           @ 02012978 ba30cde1
    bl       mi_cpu_copy8             @ 0201297C dfd5ffeb
    ldrh     ip, [r4, #0x10]          @ 02012980 b0c1d4e1
    ldrh     r5, [r4, #0x34]          @ 02012984 b453d4e1
    ldrh     r3, [r4, #0x12]          @ 02012988 b231d4e1
    add      r1, sp, #0x16            @ 0201298C 16108de2
    add      r0, r4, #0x14            @ 02012990 140084e2
    mov      r2, #0x20                @ 02012994 2020a0e3
    strh     ip, [sp, #0x12]          @ 02012998 b2c1cde1
    strh     r5, [sp, #0x36]          @ 0201299C b653cde1
    strh     r3, [sp, #0x14]          @ 020129A0 b431cde1
    bl       mi_cpu_copy8             @ 020129A4 d5d5ffeb
    add      r0, sp, #0               @ 020129A8 00008de2
    mov      r1, #0x3c                @ 020129AC 3c10a0e3
    bl       sub_020116B4             @ 020129B0 3ffbffeb
    cmp      r0, #0                   @ 020129B4 000050e3
    moveq    r0, #2                   @ 020129B8 0200a003
    add      sp, sp, #0x3c            @ 020129BC 3cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020129C0 7880bde8

@ ======================================================================
@ sub_020129C4  [arm]  addr=0x020129C4 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_020129C4:
    .arm
    push     {r3, r4, r5, lr}         @ 020129C4 38402de9
    mov      r5, r0                   @ 020129C8 0050a0e1
    mov      r0, #1                   @ 020129CC 0100a0e3
    mov      r1, #5                   @ 020129D0 0510a0e3
    bl       sub_02011794             @ 020129D4 6efbffeb
    cmp      r0, #0                   @ 020129D8 000050e3
    popne    {r3, r4, r5, pc}         @ 020129DC 3880bd18
    mov      r4, #0xb                 @ 020129E0 0b40a0e3
    mov      r0, r4                   @ 020129E4 0400a0e1
    mov      r1, r5                   @ 020129E8 0510a0e1
    bl       sub_02011590             @ 020129EC e7faffeb
    mov      r0, r4                   @ 020129F0 0400a0e1
    mov      r1, #0                   @ 020129F4 0010a0e3
    bl       sub_02011608             @ 020129F8 02fbffeb
    cmp      r0, #0                   @ 020129FC 000050e3
    moveq    r0, #2                   @ 02012A00 0200a003
    pop      {r3, r4, r5, pc}         @ 02012A04 3880bde8

@ ======================================================================
@ sub_02012A08  [arm]  addr=0x02012A08 size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, cache_mpu_02006138, thunk_02011724, sub_02011590, mi_cpu_copy8, mi_cpu_fill8, sub_020116B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012A08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02012A08 f8432de9
    sub      sp, sp, #0x28            @ 02012A0C 28d04de2
    mov      r7, r0                   @ 02012A10 0070a0e1
    mov      r6, r1                   @ 02012A14 0160a0e1
    mov      r0, #1                   @ 02012A18 0100a0e3
    mov      r1, #2                   @ 02012A1C 0210a0e3
    mov      r5, r2                   @ 02012A20 0250a0e1
    mov      r4, r3                   @ 02012A24 0340a0e1
    bl       sub_02011794             @ 02012A28 59fbffeb
    cmp      r0, #0                   @ 02012A2C 000050e3
    addne    sp, sp, #0x28            @ 02012A30 28d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02012A34 f883bd18
    cmp      r6, #0                   @ 02012A38 000056e3
    addeq    sp, sp, #0x28            @ 02012A3C 28d08d02
    moveq    r0, #6                   @ 02012A40 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02012A44 f883bd08
    ldrh     r1, [r6]                 @ 02012A48 b010d6e1
    mov      r0, r6                   @ 02012A4C 0600a0e1
    lsl      r1, r1, #1               @ 02012A50 8110a0e1
    bl       cache_mpu_02006138       @ 02012A54 b7cdffeb
    bl       thunk_02011724           @ 02012A58 31fbffeb
    add      r1, r0, #0x100           @ 02012A5C 011c80e2
    mov      sb, #0                   @ 02012A60 0090a0e3
    strh     sb, [r1, #0x50]          @ 02012A64 b095c1e1
    mov      r8, #0xc                 @ 02012A68 0c80a0e3
    str      sb, [r0, #0x14c]         @ 02012A6C 4c9180e5
    mov      r0, r8                   @ 02012A70 0800a0e1
    mov      r1, r7                   @ 02012A74 0710a0e1
    bl       sub_02011590             @ 02012A78 c4faffeb
    strh     r8, [sp]                 @ 02012A7C b080cde1
    str      r6, [sp, #4]             @ 02012A80 04608de5
    cmp      r5, #0                   @ 02012A84 000055e3
    mov      r2, #0x18                @ 02012A88 1820a0e3
    beq      loc_02012AA0             @ 02012A8C 0300000a
    add      r1, sp, #8               @ 02012A90 08108de2
    mov      r0, r5                   @ 02012A94 0500a0e1
    bl       mi_cpu_copy8             @ 02012A98 98d5ffeb
    b        loc_02012AAC             @ 02012A9C 020000ea
loc_02012AA0:
    add      r0, sp, #8               @ 02012AA0 08008de2
    mov      r1, sb                   @ 02012AA4 0910a0e1
    bl       mi_cpu_fill8             @ 02012AA8 36d5ffeb
loc_02012AAC:
    ldrh     r2, [sp, #0x48]          @ 02012AAC b824dde1
    add      r0, sp, #0               @ 02012AB0 00008de2
    mov      r1, #0x28                @ 02012AB4 2810a0e3
    str      r4, [sp, #0x20]          @ 02012AB8 20408de5
    strh     r2, [sp, #0x26]          @ 02012ABC b622cde1
    bl       sub_020116B4             @ 02012AC0 fbfaffeb
    cmp      r0, #0                   @ 02012AC4 000050e3
    moveq    r0, #2                   @ 02012AC8 0200a003
    add      sp, sp, #0x28            @ 02012ACC 28d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02012AD0 f883bde8

@ ======================================================================
@ sub_02012AD4  [arm]  addr=0x02012AD4 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, sub_02012B44, sub_02012B50
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012AD4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02012AD4 f8402de9
    sub      sp, sp, #8               @ 02012AD8 08d04de2
    mov      r5, r0                   @ 02012ADC 0050a0e1
    mov      r4, r1                   @ 02012AE0 0140a0e1
    bl       thunk_02011724           @ 02012AE4 0efbffeb
    mov      r1, #0xa                 @ 02012AE8 0a10a0e3
    mov      r7, r0                   @ 02012AEC 0070a0e1
    str      r1, [sp]                 @ 02012AF0 00108de5
    mov      r6, #0xb                 @ 02012AF4 0b60a0e3
    mov      r0, #5                   @ 02012AF8 0500a0e3
    mov      r1, #7                   @ 02012AFC 0710a0e3
    mov      r2, #9                   @ 02012B00 0920a0e3
    mov      r3, #8                   @ 02012B04 0830a0e3
    str      r6, [sp, #4]             @ 02012B08 04608de5
    bl       sub_02011794             @ 02012B0C 20fbffeb
    cmp      r0, #0                   @ 02012B10 000050e3
    addne    sp, sp, #8               @ 02012B14 08d08d12
    popne    {r3, r4, r5, r6, r7, pc} @ 02012B18 f880bd18
    ldr      r1, [r7, #4]             @ 02012B1C 041097e5
    ldrh     r0, [r1]                 @ 02012B20 b000d1e1
    cmp      r0, #7                   @ 02012B24 070050e3
    beq      loc_02012B34             @ 02012B28 0100000a
    cmp      r0, #9                   @ 02012B2C 090050e3
    bne      loc_02012B84             @ 02012B30 1300001a
loc_02012B34:
    cmp      r4, #1                   @ 02012B34 010054e3
    blo      sub_02012B44             @ 02012B38 0100003a
    cmp      r4, #0xf                 @ 02012B3C 0f0054e3
    bls      sub_02012B50             @ 02012B40 0200009a

@ ======================================================================
@ sub_02012B44  [arm]  addr=0x02012B44 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012B44:
    .arm
    add      sp, sp, #8               @ 02012B44 08d08de2
    mov      r0, #6                   @ 02012B48 0600a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02012B4C f880bde8

@ ======================================================================
@ sub_02012B50  [arm]  addr=0x02012B50 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0200611C, sub_02011590, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012B50:
    .arm
    add      r0, r1, #0x82            @ 02012B50 820081e2
    add      r0, r0, #0x100           @ 02012B54 010c80e2
    mov      r1, #2                   @ 02012B58 0210a0e3
    bl       cache_mpu_0200611C       @ 02012B5C 6ecdffeb
    ldr      r0, [r7, #4]             @ 02012B60 040097e5
    mov      r1, #1                   @ 02012B64 0110a0e3
    add      r0, r0, #0x100           @ 02012B68 010c80e2
    ldrh     r0, [r0, #0x82]          @ 02012B6C b208d0e1
    tst      r0, r1, lsl r4           @ 02012B70 110410e1
    bne      loc_02012B94             @ 02012B74 0600001a
    add      sp, sp, #8               @ 02012B78 08d08de2
    mov      r0, #7                   @ 02012B7C 0700a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02012B80 f880bde8
loc_02012B84:
    cmp      r4, #0                   @ 02012B84 000054e3
    addne    sp, sp, #8               @ 02012B88 08d08d12
    movne    r0, #6                   @ 02012B8C 0600a013
    popne    {r3, r4, r5, r6, r7, pc} @ 02012B90 f880bd18
loc_02012B94:
    mov      r6, #0xd                 @ 02012B94 0d60a0e3
    mov      r0, r6                   @ 02012B98 0600a0e1
    mov      r1, r5                   @ 02012B9C 0510a0e1
    bl       sub_02011590             @ 02012BA0 7afaffeb
    mov      r1, #1                   @ 02012BA4 0110a0e3
    lsl      r2, r1, r4               @ 02012BA8 1124a0e1
    mov      r0, r6                   @ 02012BAC 0600a0e1
    bl       sub_02011608             @ 02012BB0 94faffeb
    cmp      r0, #0                   @ 02012BB4 000050e3
    moveq    r0, #2                   @ 02012BB8 0200a003
    add      sp, sp, #8               @ 02012BBC 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 02012BC0 f880bde8

@ ======================================================================
@ sub_02012BC4  [arm]  addr=0x02012BC4 size=0x180  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, sub_02011EE4, sub_02011E74, sub_02011590, sub_02007EC4, sub_02007ED8 ...
@   - Called from 2 known site(s)
@ ======================================================================
sub_02012BC4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02012BC4 f0472de9
    sub      sp, sp, #0x40            @ 02012BC8 40d04de2
    mov      r8, r0                   @ 02012BCC 0080a0e1
    mov      r6, r1                   @ 02012BD0 0160a0e1
    mov      r5, r2                   @ 02012BD4 0250a0e1
    mov      r4, r3                   @ 02012BD8 0340a0e1
    bl       thunk_02011724           @ 02012BDC d0faffeb
    mov      sb, #2                   @ 02012BE0 0290a0e3
    ldr      r7, [r0, #4]             @ 02012BE4 047090e5
    mov      r0, sb                   @ 02012BE8 0900a0e1
    mov      r1, #7                   @ 02012BEC 0710a0e3
    mov      r2, #8                   @ 02012BF0 0820a0e3
    bl       sub_02011794             @ 02012BF4 e6faffeb
    cmp      r0, #0                   @ 02012BF8 000050e3
    addne    sp, sp, #0x40            @ 02012BFC 40d08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012C00 f087bd18
    mov      r1, sb                   @ 02012C04 0910a0e1
    add      r0, r7, #0x188           @ 02012C08 620f87e2
    bl       cache_mpu_0200611C       @ 02012C0C 42cdffeb
    mov      r1, sb                   @ 02012C10 0910a0e1
    add      r0, r7, #0xc6            @ 02012C14 c60087e2
    bl       cache_mpu_0200611C       @ 02012C18 3fcdffeb
    add      r0, r7, #0x100           @ 02012C1C 010c87e2
    ldrh     r0, [r0, #0x88]          @ 02012C20 b808d0e1
    cmp      r0, #0                   @ 02012C24 000050e3
    ldrhne   r0, [r7, #0xc6]          @ 02012C28 b60cd711
    cmpne    r0, #1                   @ 02012C2C 01005013
    addne    sp, sp, #0x40            @ 02012C30 40d08d12
    movne    r0, #3                   @ 02012C34 0300a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012C38 f087bd18
    add      r0, r7, #0xc             @ 02012C3C 0c0087e2
    mov      r1, #4                   @ 02012C40 0410a0e3
    bl       cache_mpu_0200611C       @ 02012C44 34cdffeb
    ldr      r0, [r7, #0xc]           @ 02012C48 0c0097e5
    cmp      r0, #1                   @ 02012C4C 010050e3
    addeq    sp, sp, #0x40            @ 02012C50 40d08d02
    moveq    r0, #3                   @ 02012C54 0300a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012C58 f087bd08
    tst      r5, #0x3f                @ 02012C5C 3f0015e3
    addne    sp, sp, #0x40            @ 02012C60 40d08d12
    movne    r0, #6                   @ 02012C64 0600a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012C68 f087bd18
    ldrh     sb, [sp, #0x60]          @ 02012C6C b096dde1
    tst      sb, #0x1f                @ 02012C70 1f0019e3
    addne    sp, sp, #0x40            @ 02012C74 40d08d12
    movne    r0, #6                   @ 02012C78 0600a013
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012C7C f087bd18
    add      r0, r7, #0x9c            @ 02012C80 9c0087e2
    mov      r1, #2                   @ 02012C84 0210a0e3
    bl       cache_mpu_0200611C       @ 02012C88 23cdffeb
    ldrh     r0, [r7, #0x9c]          @ 02012C8C bc09d7e1
    cmp      r0, #0                   @ 02012C90 000050e3
    bne      loc_02012CC0             @ 02012C94 0900001a
    bl       sub_02011EE4             @ 02012C98 91fcffeb
    cmp      r5, r0                   @ 02012C9C 000055e1
    addlt    sp, sp, #0x40            @ 02012CA0 40d08db2
    movlt    r0, #6                   @ 02012CA4 0600a0b3
    poplt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012CA8 f087bdb8
    bl       sub_02011E74             @ 02012CAC 70fcffeb
    cmp      sb, r0                   @ 02012CB0 000059e1
    addlt    sp, sp, #0x40            @ 02012CB4 40d08db2
    movlt    r0, #6                   @ 02012CB8 0600a0b3
    poplt    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012CBC f087bdb8
loc_02012CC0:
    mov      sl, #0xe                 @ 02012CC0 0ea0a0e3
    mov      r0, sl                   @ 02012CC4 0a00a0e1
    mov      r1, r8                   @ 02012CC8 0810a0e1
    bl       sub_02011590             @ 02012CCC 2ffaffeb
    add      r8, sp, #0               @ 02012CD0 00808de2
    mov      sb, #0                   @ 02012CD4 0090a0e3
    mov      r7, #0x40                @ 02012CD8 4070a0e3
    mov      r0, sb                   @ 02012CDC 0900a0e1
    mov      r1, r8                   @ 02012CE0 0810a0e1
    mov      r2, r7                   @ 02012CE4 0720a0e1
    bl       sub_02007EC4             @ 02012CE8 75d4ffeb
    ldrh     r3, [sp, #0x60]          @ 02012CEC b036dde1
    lsr      r5, r5, #1               @ 02012CF0 a550a0e1
    add      r1, sp, #0x14            @ 02012CF4 14108de2
    mov      r0, sb                   @ 02012CF8 0900a0e1
    mov      r2, #0x1c                @ 02012CFC 1c20a0e3
    strh     sl, [sp]                 @ 02012D00 b0a0cde1
    str      r6, [sp, #4]             @ 02012D04 04608de5
    str      r5, [sp, #8]             @ 02012D08 08508de5
    str      r4, [sp, #0xc]           @ 02012D0C 0c408de5
    str      r3, [sp, #0x10]          @ 02012D10 10308de5
    bl       sub_02007EC4             @ 02012D14 6ad4ffeb
    ldr      r0, [sp, #0x64]          @ 02012D18 64009de5
    add      r1, sp, #0x30            @ 02012D1C 30108de2
    mov      r2, #0x10                @ 02012D20 1020a0e3
    bl       sub_02007ED8             @ 02012D24 6bd4ffeb
    mov      r0, r8                   @ 02012D28 0800a0e1
    mov      r1, r7                   @ 02012D2C 0710a0e1
    bl       sub_020116B4             @ 02012D30 5ffaffeb
    cmp      r0, #0                   @ 02012D34 000050e3
    moveq    r0, #2                   @ 02012D38 0200a003
    add      sp, sp, #0x40            @ 02012D3C 40d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02012D40 f087bde8

@ ======================================================================
@ sub_02012D44  [arm]  addr=0x02012D44 size=0xA4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, sub_02012BC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02012D44:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02012D44 f0412de9
    sub      sp, sp, #0x18            @ 02012D48 18d04de2
    mov      r7, r1                   @ 02012D4C 0170a0e1
    mov      r8, r0                   @ 02012D50 0080a0e1
    mov      r6, r2                   @ 02012D54 0260a0e1
    add      r1, sp, #8               @ 02012D58 08108de2
    mov      r0, #0                   @ 02012D5C 0000a0e3
    mov      r2, #0x10                @ 02012D60 1020a0e3
    mov      r5, r3                   @ 02012D64 0350a0e1
    ldr      r4, [sp, #0x34]          @ 02012D68 34409de5
    bl       sub_02007EC4             @ 02012D6C 54d4ffeb
    ldr      r1, [sp, #0x48]          @ 02012D70 48109de5
    ldrh     ip, [sp, #0x38]          @ 02012D74 b8c3dde1
    ldr      r0, [sp, #0x44]          @ 02012D78 44009de5
    ldr      lr, [pc, #0x60]          @ 02012D7C 60e09fe5
    ldr      r3, [sp, #0x3c]          @ 02012D80 3c309de5
    ldr      r2, [sp, #0x40]          @ 02012D84 40209de5
    strb     r1, [sp, #0x16]          @ 02012D88 1610cde5
    cmp      r0, #0                   @ 02012D8C 000050e3
    cmpne    r4, #0                   @ 02012D90 00005413
    strb     r3, [sp, #0x14]          @ 02012D94 1430cde5
    strb     r2, [sp, #0x15]          @ 02012D98 1520cde5
    ldrh     r1, [sp, #0x30]          @ 02012D9C b013dde1
    str      lr, [sp, #8]             @ 02012DA0 08e08de5
    orrne    r0, lr, #4               @ 02012DA4 04008e13
    strne    r0, [sp, #8]             @ 02012DA8 08008d15
    strh     ip, [sp, #0x12]          @ 02012DAC b2c1cde1
    strh     r4, [sp, #0xc]           @ 02012DB0 bc40cde1
    strh     r4, [sp, #0xe]           @ 02012DB4 be40cde1
    strhne   r4, [sp, #0x10]          @ 02012DB8 b041cd11
    str      r1, [sp]                 @ 02012DBC 00108de5
    add      r4, sp, #8               @ 02012DC0 08408de2
    mov      r0, r8                   @ 02012DC4 0800a0e1
    mov      r1, r7                   @ 02012DC8 0710a0e1
    mov      r2, r6                   @ 02012DCC 0620a0e1
    mov      r3, r5                   @ 02012DD0 0530a0e1
    str      r4, [sp, #4]             @ 02012DD4 04408de5
    bl       sub_02012BC4             @ 02012DD8 79ffffeb
    add      sp, sp, #0x18            @ 02012DDC 18d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02012DE0 f081bde8
    .word    0x00001E03          @ 02012DE4

@ ======================================================================
@ sub_02012DE8  [arm]  addr=0x02012DE8 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EC4, sub_02012BC4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012DE8:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02012DE8 f0412de9
    sub      sp, sp, #0x18            @ 02012DEC 18d04de2
    add      r4, sp, #8               @ 02012DF0 08408de2
    mov      r8, r0                   @ 02012DF4 0080a0e1
    mov      r7, r1                   @ 02012DF8 0170a0e1
    mov      r6, r2                   @ 02012DFC 0260a0e1
    mov      r1, r4                   @ 02012E00 0410a0e1
    mov      r0, #0                   @ 02012E04 0000a0e3
    mov      r2, #0x10                @ 02012E08 1020a0e3
    mov      r5, r3                   @ 02012E0C 0350a0e1
    bl       sub_02007EC4             @ 02012E10 2bd4ffeb
    ldrh     ip, [sp, #0x34]          @ 02012E14 b4c3dde1
    mov      r0, r8                   @ 02012E18 0800a0e1
    mov      r1, r7                   @ 02012E1C 0710a0e1
    strh     ip, [sp, #0xc]           @ 02012E20 bcc0cde1
    strh     ip, [sp, #0xe]           @ 02012E24 bec0cde1
    mov      ip, #3                   @ 02012E28 03c0a0e3
    str      ip, [sp, #8]             @ 02012E2C 08c08de5
    ldrh     ip, [sp, #0x30]          @ 02012E30 b0c3dde1
    mov      r2, r6                   @ 02012E34 0620a0e1
    mov      r3, r5                   @ 02012E38 0530a0e1
    str      ip, [sp]                 @ 02012E3C 00c08de5
    str      r4, [sp, #4]             @ 02012E40 04408de5
    bl       sub_02012BC4             @ 02012E44 5effffeb
    add      sp, sp, #0x18            @ 02012E48 18d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02012E4C f081bde8

@ ======================================================================
@ sub_02012E50  [arm]  addr=0x02012E50 size=0x138  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, cache_mpu_02006138, sub_02011608
@   - Called from 4 known site(s)
@ ======================================================================
sub_02012E50:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02012E50 f8472de9
    sub      sp, sp, #0x14            @ 02012E54 14d04de2
    mov      r8, r0                   @ 02012E58 0080a0e1
    mov      r7, r1                   @ 02012E5C 0170a0e1
    mov      r6, r2                   @ 02012E60 0260a0e1
    mov      r5, r3                   @ 02012E64 0350a0e1
    mov      sl, #1                   @ 02012E68 01a0a0e3
    bl       thunk_02011724           @ 02012E6C 2cfaffeb
    mov      sb, #2                   @ 02012E70 0290a0e3
    ldr      r4, [r0, #4]             @ 02012E74 044090e5
    mov      r0, sb                   @ 02012E78 0900a0e1
    mov      r1, #9                   @ 02012E7C 0910a0e3
    mov      r2, #0xa                 @ 02012E80 0a20a0e3
    bl       sub_02011794             @ 02012E84 42faffeb
    cmp      r0, #0                   @ 02012E88 000050e3
    addne    sp, sp, #0x14            @ 02012E8C 14d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012E90 f887bd18
    mov      r1, sb                   @ 02012E94 0910a0e1
    add      r0, r4, #0x188           @ 02012E98 620f84e2
    bl       cache_mpu_0200611C       @ 02012E9C 9eccffeb
    add      r0, r4, #0x100           @ 02012EA0 010c84e2
    ldrh     r0, [r0, #0x88]          @ 02012EA4 b808d0e1
    cmp      r0, #0                   @ 02012EA8 000050e3
    bne      loc_02012ED4             @ 02012EAC 0800001a
    add      r0, r4, #0x82            @ 02012EB0 820084e2
    mov      r1, sb                   @ 02012EB4 0910a0e1
    add      r0, r0, #0x100           @ 02012EB8 010c80e2
    bl       cache_mpu_0200611C       @ 02012EBC 96ccffeb
    add      r2, r4, #0x100           @ 02012EC0 012c84e2
    mov      r1, sb                   @ 02012EC4 0910a0e1
    add      r0, r4, #0x86            @ 02012EC8 860084e2
    ldrh     sl, [r2, #0x82]          @ 02012ECC b2a8d2e1
    bl       cache_mpu_0200611C       @ 02012ED0 91ccffeb
loc_02012ED4:
    cmp      r6, #0                   @ 02012ED4 000056e3
    addeq    sp, sp, #0x14            @ 02012ED8 14d08d02
    moveq    r0, #6                   @ 02012EDC 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012EE0 f887bd08
    cmp      sl, #0                   @ 02012EE4 00005ae3
    addeq    sp, sp, #0x14            @ 02012EE8 14d08d02
    moveq    r0, #7                   @ 02012EEC 0700a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012EF0 f887bd08
    mov      sb, #2                   @ 02012EF4 0290a0e3
    mov      r1, sb                   @ 02012EF8 0910a0e1
    add      r0, r4, #0x7c            @ 02012EFC 7c0084e2
    bl       cache_mpu_0200611C       @ 02012F00 85ccffeb
    ldr      r0, [r4, #0x7c]          @ 02012F04 7c0094e5
    cmp      r6, r0                   @ 02012F08 000056e1
    addeq    sp, sp, #0x14            @ 02012F0C 14d08d02
    moveq    r0, #6                   @ 02012F10 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012F14 f887bd08
    cmp      r5, #0x200               @ 02012F18 020c55e3
    addhi    sp, sp, #0x14            @ 02012F1C 14d08d82
    movhi    r0, #6                   @ 02012F20 0600a083
    pophi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012F24 f887bd88
    cmp      r5, #0                   @ 02012F28 000055e3
    addeq    sp, sp, #0x14            @ 02012F2C 14d08d02
    moveq    r0, #6                   @ 02012F30 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012F34 f887bd08
    mov      r0, r6                   @ 02012F38 0600a0e1
    mov      r1, r5                   @ 02012F3C 0510a0e1
    bl       cache_mpu_02006138       @ 02012F40 7cccffeb
    ldrh     r2, [sp, #0x38]          @ 02012F44 b823dde1
    ldrh     r1, [sp, #0x3c]          @ 02012F48 bc13dde1
    ldrh     r0, [sp, #0x40]          @ 02012F4C b004dde1
    str      r2, [sp]                 @ 02012F50 00208de5
    str      r1, [sp, #4]             @ 02012F54 04108de5
    str      r0, [sp, #8]             @ 02012F58 08008de5
    str      r8, [sp, #0xc]           @ 02012F5C 0c808de5
    mov      r2, r6                   @ 02012F60 0620a0e1
    mov      r3, r5                   @ 02012F64 0530a0e1
    mov      r0, #0xf                 @ 02012F68 0f00a0e3
    mov      r1, #7                   @ 02012F6C 0710a0e3
    str      r7, [sp, #0x10]          @ 02012F70 10708de5
    bl       sub_02011608             @ 02012F74 a3f9ffeb
    cmp      r0, #0                   @ 02012F78 000050e3
    moveq    r0, sb                   @ 02012F7C 0900a001
    add      sp, sp, #0x14            @ 02012F80 14d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02012F84 f887bde8

@ ======================================================================
@ sub_02012F88  [arm]  addr=0x02012F88 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02012F88:
    .arm
    push     {r4, r5, r6, lr}         @ 02012F88 70402de9
    mov      r6, r0                   @ 02012F8C 0060a0e1
    bl       thunk_02011724           @ 02012F90 e3f9ffeb
    mov      r5, #2                   @ 02012F94 0250a0e3
    mov      r4, r0                   @ 02012F98 0040a0e1
    mov      r0, r5                   @ 02012F9C 0500a0e1
    mov      r1, #9                   @ 02012FA0 0910a0e3
    mov      r2, #0xa                 @ 02012FA4 0a20a0e3
    bl       sub_02011794             @ 02012FA8 f9f9ffeb
    cmp      r0, #0                   @ 02012FAC 000050e3
    popne    {r4, r5, r6, pc}         @ 02012FB0 7080bd18
    ldr      r0, [r4, #4]             @ 02012FB4 040094e5
    mov      r1, #4                   @ 02012FB8 0410a0e3
    add      r0, r0, #0xc             @ 02012FBC 0c0080e2
    bl       cache_mpu_0200611C       @ 02012FC0 55ccffeb
    ldr      r0, [r4, #4]             @ 02012FC4 040094e5
    ldr      r0, [r0, #0xc]           @ 02012FC8 0c0090e5
    cmp      r0, #0                   @ 02012FCC 000050e3
    moveq    r0, #3                   @ 02012FD0 0300a003
    popeq    {r4, r5, r6, pc}         @ 02012FD4 7080bd08
    mov      r4, #0x10                @ 02012FD8 1040a0e3
    mov      r0, r4                   @ 02012FDC 0400a0e1
    mov      r1, r6                   @ 02012FE0 0610a0e1
    bl       sub_02011590             @ 02012FE4 69f9ffeb
    mov      r0, r4                   @ 02012FE8 0400a0e1
    mov      r1, #0                   @ 02012FEC 0010a0e3
    bl       sub_02011608             @ 02012FF0 84f9ffeb
    cmp      r0, #0                   @ 02012FF4 000050e3
    moveq    r0, r5                   @ 02012FF8 0500a001
    pop      {r4, r5, r6, pc}         @ 02012FFC 7080bde8

@ ======================================================================
@ sub_02013000  [arm]  addr=0x02013000 size=0xA8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, cache_mpu_02006138, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013000:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02013000 f8402de9
    mov      r6, r0                   @ 02013004 0060a0e1
    mov      r5, r1                   @ 02013008 0150a0e1
    mov      r4, r2                   @ 0201300C 0240a0e1
    bl       thunk_02011724           @ 02013010 c3f9ffeb
    mov      r7, r0                   @ 02013014 0070a0e1
    mov      r0, #1                   @ 02013018 0100a0e3
    mov      r1, #8                   @ 0201301C 0810a0e3
    bl       sub_02011794             @ 02013020 dbf9ffeb
    cmp      r0, #0                   @ 02013024 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02013028 f880bd18
    ldr      r0, [r7, #4]             @ 0201302C 040097e5
    mov      r1, #4                   @ 02013030 0410a0e3
    add      r0, r0, #0x10            @ 02013034 100080e2
    bl       cache_mpu_0200611C       @ 02013038 37ccffeb
    ldr      r0, [r7, #4]             @ 0201303C 040097e5
    ldr      r0, [r0, #0x10]          @ 02013040 100090e5
    cmp      r0, #1                   @ 02013044 010050e3
    moveq    r0, #3                   @ 02013048 0300a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 0201304C f880bd08
    cmp      r4, #0x10                @ 02013050 100054e3
    movlo    r0, #6                   @ 02013054 0600a033
    poplo    {r3, r4, r5, r6, r7, pc} @ 02013058 f880bd38
    cmp      r5, #0                   @ 0201305C 000055e3
    moveq    r0, #6                   @ 02013060 0600a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02013064 f880bd08
    mov      r0, r5                   @ 02013068 0500a0e1
    mov      r1, r4                   @ 0201306C 0410a0e1
    bl       cache_mpu_02006138       @ 02013070 30ccffeb
    mov      r7, #0x11                @ 02013074 1170a0e3
    mov      r0, r7                   @ 02013078 0700a0e1
    mov      r1, r6                   @ 0201307C 0610a0e1
    bl       sub_02011590             @ 02013080 42f9ffeb
    mov      r6, #2                   @ 02013084 0260a0e3
    mov      r0, r7                   @ 02013088 0700a0e1
    mov      r1, r6                   @ 0201308C 0610a0e1
    mov      r2, r5                   @ 02013090 0520a0e1
    mov      r3, r4                   @ 02013094 0430a0e1
    bl       sub_02011608             @ 02013098 5af9ffeb
    cmp      r0, #0                   @ 0201309C 000050e3
    moveq    r0, r6                   @ 020130A0 0600a001
    pop      {r3, r4, r5, r6, r7, pc} @ 020130A4 f880bde8

@ ======================================================================
@ sub_020130A8  [arm]  addr=0x020130A8 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, cache_mpu_02006138, sub_02011590, mi_cpu_copy8, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_020130A8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020130A8 f8432de9
    sub      sp, sp, #0x10            @ 020130AC 10d04de2
    mov      r8, r0                   @ 020130B0 0080a0e1
    mov      r7, r1                   @ 020130B4 0170a0e1
    mov      r6, r2                   @ 020130B8 0260a0e1
    mov      r5, r3                   @ 020130BC 0350a0e1
    bl       thunk_02011724           @ 020130C0 97f9ffeb
    mov      sb, r0                   @ 020130C4 0090a0e1
    mov      r0, #1                   @ 020130C8 0100a0e3
    mov      r1, #0xb                 @ 020130CC 0b10a0e3
    bl       sub_02011794             @ 020130D0 aff9ffeb
    cmp      r0, #0                   @ 020130D4 000050e3
    addne    sp, sp, #0x10            @ 020130D8 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 020130DC f883bd18
    ldr      r0, [sb, #4]             @ 020130E0 040099e5
    mov      r4, #4                   @ 020130E4 0440a0e3
    mov      r1, r4                   @ 020130E8 0410a0e1
    add      r0, r0, #0x10            @ 020130EC 100080e2
    bl       cache_mpu_0200611C       @ 020130F0 09ccffeb
    ldr      r0, [sb, #4]             @ 020130F4 040099e5
    ldr      r0, [r0, #0x10]          @ 020130F8 100090e5
    cmp      r0, #0                   @ 020130FC 000050e3
    addeq    sp, sp, #0x10            @ 02013100 10d08d02
    moveq    r0, #3                   @ 02013104 0300a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02013108 f883bd08
    add      r0, r4, #0x5e0           @ 0201310C 5e0e84e2
    cmp      r5, r0                   @ 02013110 000055e1
    addhi    sp, sp, #0x10            @ 02013114 10d08d82
    movhi    r0, #6                   @ 02013118 0600a083
    pophi    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201311C f883bd88
    mov      r0, r6                   @ 02013120 0600a0e1
    mov      r1, r5                   @ 02013124 0510a0e1
    bl       cache_mpu_02006138       @ 02013128 02ccffeb
    mov      sb, #0x12                @ 0201312C 1290a0e3
    mov      r0, sb                   @ 02013130 0900a0e1
    mov      r1, r8                   @ 02013134 0810a0e1
    bl       sub_02011590             @ 02013138 14f9ffeb
    add      r1, sp, #8               @ 0201313C 08108de2
    mov      r0, r7                   @ 02013140 0700a0e1
    mov      r2, #6                   @ 02013144 0620a0e3
    bl       mi_cpu_copy8             @ 02013148 ecd3ffeb
    str      r6, [sp]                 @ 0201314C 00608de5
    str      r5, [sp, #4]             @ 02013150 04508de5
    ldr      r2, [sp, #8]             @ 02013154 08209de5
    ldr      r3, [sp, #0xc]           @ 02013158 0c309de5
    mov      r0, sb                   @ 0201315C 0900a0e1
    mov      r1, r4                   @ 02013160 0410a0e1
    bl       sub_02011608             @ 02013164 27f9ffeb
    cmp      r0, #0                   @ 02013168 000050e3
    moveq    r0, #2                   @ 0201316C 0200a003
    add      sp, sp, #0x10            @ 02013170 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02013174 f883bde8

@ ======================================================================
@ sub_02013178  [arm]  addr=0x02013178 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, cache_mpu_0200611C, sub_02011590, sub_02011608
@   - Called from 1 known site(s)
@ ======================================================================
sub_02013178:
    .arm
    push     {r3, r4, r5, lr}         @ 02013178 38402de9
    mov      r5, r0                   @ 0201317C 0050a0e1
    bl       thunk_02011724           @ 02013180 67f9ffeb
    mov      r4, r0                   @ 02013184 0040a0e1
    mov      r0, #1                   @ 02013188 0100a0e3
    mov      r1, #0xb                 @ 0201318C 0b10a0e3
    bl       sub_02011794             @ 02013190 7ff9ffeb
    cmp      r0, #0                   @ 02013194 000050e3
    popne    {r3, r4, r5, pc}         @ 02013198 3880bd18
    ldr      r0, [r4, #4]             @ 0201319C 040094e5
    mov      r1, #4                   @ 020131A0 0410a0e3
    add      r0, r0, #0x10            @ 020131A4 100080e2
    bl       cache_mpu_0200611C       @ 020131A8 dbcbffeb
    ldr      r0, [r4, #4]             @ 020131AC 040094e5
    ldr      r0, [r0, #0x10]          @ 020131B0 100090e5
    cmp      r0, #0                   @ 020131B4 000050e3
    moveq    r0, #3                   @ 020131B8 0300a003
    popeq    {r3, r4, r5, pc}         @ 020131BC 3880bd08
    mov      r4, #0x13                @ 020131C0 1340a0e3
    mov      r0, r4                   @ 020131C4 0400a0e1
    mov      r1, r5                   @ 020131C8 0510a0e1
    bl       sub_02011590             @ 020131CC eff8ffeb
    mov      r0, r4                   @ 020131D0 0400a0e1
    mov      r1, #0                   @ 020131D4 0010a0e3
    bl       sub_02011608             @ 020131D8 0af9ffeb
    cmp      r0, #0                   @ 020131DC 000050e3
    moveq    r0, #2                   @ 020131E0 0200a003
    pop      {r3, r4, r5, pc}         @ 020131E4 3880bde8

@ ======================================================================
@ sub_020131E8  [arm]  addr=0x020131E8 size=0x120  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02011794, sub_02011C54, sub_02011C84, sub_02007EF0, sub_0201981C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020131E8:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020131E8 f04f2de9
    sub      sp, sp, #0xc             @ 020131EC 0cd04de2
    mov      sl, r0                   @ 020131F0 00a0a0e1
    mov      sb, r1                   @ 020131F4 0190a0e1
    mov      r6, r2                   @ 020131F8 0260a0e1
    mov      r0, #2                   @ 020131FC 0200a0e3
    mov      r1, #9                   @ 02013200 0910a0e3
    mov      r2, #0xa                 @ 02013204 0a20a0e3
    mov      r5, r3                   @ 02013208 0350a0e1
    mov      r8, #1                   @ 0201320C 0180a0e3
    bl       sub_02011794             @ 02013210 5ff9ffeb
    cmp      r0, #0                   @ 02013214 000050e3
    addne    sp, sp, #0xc             @ 02013218 0cd08d12
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201321C f08fbd18
    cmp      sl, #0                   @ 02013220 00005ae3
    addeq    sp, sp, #0xc             @ 02013224 0cd08d02
    moveq    r0, #6                   @ 02013228 0600a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201322C f08fbd08
    cmp      sb, #0x10                @ 02013230 100059e3
    addhs    sp, sp, #0xc             @ 02013234 0cd08d22
    movhs    r0, #6                   @ 02013238 0600a023
    pophs    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201323C f08fbd28
    cmp      r6, #0                   @ 02013240 000056e3
    addeq    sp, sp, #0xc             @ 02013244 0cd08d02
    moveq    r0, #6                   @ 02013248 0600a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201324C f08fbd08
    bl       sub_02011C54             @ 02013250 7ffaffeb
    movs     fp, r0                   @ 02013254 00b0b0e1
    bne      loc_02013264             @ 02013258 0100001a
    bl       sub_02011C84             @ 0201325C 88faffeb
    mov      r8, r0                   @ 02013260 0080a0e1
loc_02013264:
    mov      r4, #0                   @ 02013264 0040a0e3
    mov      r0, r4                   @ 02013268 0400a0e1
    mov      r1, sl                   @ 0201326C 0a10a0e1
    mov      r2, #0x820               @ 02013270 822ea0e3
    bl       sub_02007EF0             @ 02013274 1dd3ffeb
    add      r0, sl, #0x800           @ 02013278 020b8ae2
    ldr      r1, [sp, #0x30]          @ 0201327C 30109de5
    mov      r7, #1                   @ 02013280 0170a0e3
    cmp      r1, #0                   @ 02013284 000051e3
    strh     r4, [r0, #8]             @ 02013288 b840c0e1
    strh     r4, [r0, #0xa]           @ 0201328C ba40c0e1
    strh     r4, [r0, #0xc]           @ 02013290 bc40c0e1
    strh     r4, [r0, #0xe]           @ 02013294 be40c0e1
    strh     r5, [r0, #0x10]          @ 02013298 b051c0e1
    strh     sb, [r0, #0x16]          @ 0201329C b691c0e1
    lsl      r0, r7, fp               @ 020132A0 170ba0e1
    lsl      r0, r0, #0x10            @ 020132A4 0008a0e1
    movne    r4, #1                   @ 020132A8 0140a013
    add      r1, sl, #0x800           @ 020132AC 021b8ae2
    orr      r0, r6, r0, lsr #16      @ 020132B0 200886e1
    strh     r4, [r1, #0x18]          @ 020132B4 b841c1e1
    strh     r0, [r1, #0xe]           @ 020132B8 be00c1e1
    bl       sub_0201981C             @ 020132BC 561900eb
    add      r3, sl, #0x800           @ 020132C0 023b8ae2
    mul      r1, r5, r0               @ 020132C4 950001e0
    strh     r1, [r3, #0x14]          @ 020132C8 b411c3e1
    ldrh     r1, [r3, #0x14]          @ 020132CC b411d3e1
    strh     r0, [r3, #0x12]          @ 020132D0 b201c3e1
    cmp      r1, #0x1fc               @ 020132D4 7f0f51e3
    movhi    r0, #0                   @ 020132D8 0000a083
    strhhi   r0, [r3, #0xe]           @ 020132DC be00c381
    addhi    sp, sp, #0xc             @ 020132E0 0cd08d82
    movhi    r0, #6                   @ 020132E4 0600a083
    pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020132E8 f08fbd88
    add      r0, r1, #4               @ 020132EC 040081e2
    strh     r0, [r3, #0x14]          @ 020132F0 b401c3e1
    strh     r7, [r3, #0x1c]          @ 020132F4 bc71c3e1
    cmp      fp, #0                   @ 020132F8 00005be3
    bne      loc_020133F4             @ 020132FC 3c00001a
    orr      r4, r8, #1               @ 02013300 014088e3
    mov      r2, #0                   @ 02013304 0020a0e3

@ ======================================================================
@ sub_02013308  [arm]  addr=0x02013308 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02013308, sub_02011D4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02013308:
    .arm
    ldrh     r1, [r3, #0xe]           @ 02013308 be10d3e1
    lsl      r0, r2, #9               @ 0201330C 8204a0e1
    add      r2, r2, #1               @ 02013310 012082e2
    and      r1, r1, r4               @ 02013314 041001e0
    strh     r1, [sl, r0]             @ 02013318 b0108ae1
    cmp      r2, #4                   @ 0201331C 040052e3
    blt      sub_02013308             @ 02013320 f8ffffba
    ldr      r1, [pc, #0xec]          @ 02013324 ec109fe5 | func pointer
    mov      r0, sb                   @ 02013328 0900a0e1
    mov      r2, sl                   @ 0201332C 0a20a0e1
    bl       sub_02011D4C             @ 02013330 85faffeb
    mov      sb, #0                   @ 02013334 0090a0e3
    add      r4, sl, #0x800           @ 02013338 024b8ae2
    mov      fp, #2                   @ 0201333C 02b0a0e3
    ldr      r6, [pc, #0xd4]          @ 02013340 d4609fe5 | func pointer
    ldr      r5, [pc, #0xd4]          @ 02013344 d4509fe5
    b        loc_020133D8             @ 02013348 220000ea

@ ======================================================================
@ sub_0201334C  [arm]  addr=0x0201334C size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02012E50, sub_0201334C, sub_02011D4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201334C:
    .arm
    ldrh     r2, [r4, #8]             @ 0201334C b820d4e1
    ldrh     r1, [r4, #0xe]           @ 02013350 be10d4e1
    mov      r0, r6                   @ 02013354 0600a0e1
    add      r2, r2, #1               @ 02013358 012082e2
    and      r1, r1, r8               @ 0201335C 081001e0
    and      r2, r2, #3               @ 02013360 032002e2
    lsl      r1, r1, #0x10            @ 02013364 0118a0e1
    strh     r2, [r4, #8]             @ 02013368 b820c4e1
    lsr      r1, r1, #0x10            @ 0201336C 2118a0e1
    str      r1, [sp]                 @ 02013370 00108de5
    ldrh     r3, [r4, #0x16]          @ 02013374 b631d4e1
    mov      r1, sl                   @ 02013378 0a10a0e1
    add      r2, sl, sb, lsl #9       @ 0201337C 89248ae0
    stmib    sp, {r3, r7}             @ 02013380 88008de9
    ldrh     r3, [r4, #0x14]          @ 02013384 b431d4e1
    bl       sub_02012E50             @ 02013388 b0feffeb
    cmp      r0, #7                   @ 0201338C 070050e3
    bne      loc_020133B4             @ 02013390 0700001a
    add      r0, sl, sb, lsl #1       @ 02013394 89008ae0
    add      r0, r0, #0x800           @ 02013398 020b80e2
    strh     r5, [r0]                 @ 0201339C b050c0e1
    ldrh     r0, [r4, #0xa]           @ 020133A0 ba00d4e1
    add      r0, r0, #1               @ 020133A4 010080e2
    and      r0, r0, #3               @ 020133A8 030000e2
    strh     r0, [r4, #0xa]           @ 020133AC ba00c4e1
    b        loc_020133D4             @ 020133B0 070000ea
loc_020133B4:
    cmp      r0, #0                   @ 020133B4 000050e3
    cmpne    r0, #2                   @ 020133B8 02005013
    addne    r1, sl, #0x800           @ 020133BC 021b8a12
    movne    r2, #5                   @ 020133C0 0520a013
    strhne   r2, [r1, #0x1c]          @ 020133C4 bc21c111
    addne    sp, sp, #0xc             @ 020133C8 0cd08d12
    movne    r0, r7                   @ 020133CC 0700a011
    popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020133D0 f08fbd18
loc_020133D4:
    add      sb, sb, #1               @ 020133D4 019089e2
loc_020133D8:
    ldrh     r0, [r4, #0x18]          @ 020133D8 b801d4e1
    cmp      r0, #1                   @ 020133DC 010050e3
    movne    r0, r7                   @ 020133E0 0700a011
    moveq    r0, fp                   @ 020133E4 0b00a001
    cmp      sb, r0                   @ 020133E8 000059e1
    blt      sub_0201334C             @ 020133EC d6ffffba
    b        loc_0201340C             @ 020133F0 050000ea
loc_020133F4:
    ldr      r1, [pc, #0x28]          @ 020133F4 28109fe5 | func pointer
    mov      r4, #3                   @ 020133F8 0340a0e3
    mov      r0, sb                   @ 020133FC 0900a0e1
    mov      r2, sl                   @ 02013400 0a20a0e1
    strh     r4, [r3, #0xa]           @ 02013404 ba40c3e1
    bl       sub_02011D4C             @ 02013408 4ffaffeb
loc_0201340C:
    mov      r0, #0                   @ 0201340C 0000a0e3
    add      sp, sp, #0xc             @ 02013410 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02013414 f08fbde8
    .word    0x0201387C          @ 02013418 | func pointer -> sub_0201387C
    .word    0x020137A4          @ 0201341C | func pointer -> sub_020137A4
    .word    0x0000FFFF          @ 02013420
    .word    0x020139B0          @ 02013424 | func pointer -> sub_020139B0

@ ======================================================================
@ sub_02013428  [arm]  addr=0x02013428 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011D4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013428:
    .arm
    push     {r3, r4, r5, lr}         @ 02013428 38402de9
    movs     r5, r0                   @ 0201342C 0050b0e1
    moveq    r0, #6                   @ 02013430 0600a003
    popeq    {r3, r4, r5, pc}         @ 02013434 3880bd08
    add      r0, r5, #0x800           @ 02013438 020b85e2
    ldrh     r1, [r0, #0xe]           @ 0201343C be10d0e1
    cmp      r1, #0                   @ 02013440 000051e3
    moveq    r0, #3                   @ 02013444 0300a003
    popeq    {r3, r4, r5, pc}         @ 02013448 3880bd08
    ldrh     r0, [r0, #0x16]          @ 0201344C b601d0e1
    mov      r4, #0                   @ 02013450 0040a0e3
    mov      r1, r4                   @ 02013454 0410a0e1
    mov      r2, r4                   @ 02013458 0420a0e1
    bl       sub_02011D4C             @ 0201345C 3afaffeb
    add      r1, r5, #0x800           @ 02013460 021b85e2
    mov      r0, r4                   @ 02013464 0400a0e1
    strh     r4, [r1, #0xe]           @ 02013468 be40c1e1
    strh     r4, [r1, #0x1c]          @ 0201346C bc41c1e1
    pop      {r3, r4, r5, pc}         @ 02013470 3880bde8

@ ======================================================================
@ sub_02013474  [arm]  addr=0x02013474 size=0x330  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011C54, sub_02011C84, sub_02012E50, sub_02007EA8, sub_02013B64, sub_02013A94
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013474:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02013474 f84f2de9
    sub      sp, sp, #0x10            @ 02013478 10d04de2
    mov      sl, r0                   @ 0201347C 00a0a0e1
    mov      sb, r1                   @ 02013480 0190a0e1
    mov      r8, r2                   @ 02013484 0280a0e1
    mov      r0, #2                   @ 02013488 0200a0e3
    mov      r1, #9                   @ 0201348C 0910a0e3
    mov      r2, #0xa                 @ 02013490 0a20a0e3
    mov      r5, #0                   @ 02013494 0050a0e3
    mov      fp, #1                   @ 02013498 01b0a0e3
    bl       sub_02011794             @ 0201349C bcf8ffeb
    cmp      r0, #0                   @ 020134A0 000050e3
    addne    sp, sp, #0x10            @ 020134A4 10d08d12
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020134A8 f88fbd18
    cmp      sl, #0                   @ 020134AC 00005ae3
    addeq    sp, sp, #0x10            @ 020134B0 10d08d02
    moveq    r0, #6                   @ 020134B4 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020134B8 f88fbd08
    cmp      sb, #0                   @ 020134BC 000059e3
    addeq    sp, sp, #0x10            @ 020134C0 10d08d02
    moveq    r0, #6                   @ 020134C4 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020134C8 f88fbd08
    cmp      r8, #0                   @ 020134CC 000058e3
    addeq    sp, sp, #0x10            @ 020134D0 10d08d02
    moveq    r0, #6                   @ 020134D4 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020134D8 f88fbd08
    bl       sub_02011C54             @ 020134DC dcf9ffeb
    movs     r6, r0                   @ 020134E0 0060b0e1
    bne      loc_020134F0             @ 020134E4 0100001a
    bl       sub_02011C84             @ 020134E8 e5f9ffeb
    mov      r4, r0                   @ 020134EC 0040a0e1
loc_020134F0:
    add      r0, sl, #0x800           @ 020134F0 020b8ae2
    ldrh     r0, [r0, #0x1c]          @ 020134F4 bc01d0e1
    cmp      r0, #5                   @ 020134F8 050050e3
    addeq    sp, sp, #0x10            @ 020134FC 10d08d02
    moveq    r0, #1                   @ 02013500 0100a003
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02013504 f88fbd08
    cmp      r0, #1                   @ 02013508 010050e3
    cmpne    r0, #4                   @ 0201350C 04005013
    addne    sp, sp, #0x10            @ 02013510 10d08d12
    movne    r0, #3                   @ 02013514 0300a013
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02013518 f88fbd18
    cmp      r6, #0                   @ 0201351C 000056e3
    mov      r7, #5                   @ 02013520 0570a0e3
    bne      loc_020136A8             @ 02013524 5f00001a
    mov      r5, #0                   @ 02013528 0050a0e3
    str      r5, [sp, #0xc]           @ 0201352C 0c508de5
    cmp      r0, #4                   @ 02013530 040050e3
    bne      loc_020135C8             @ 02013534 2300001a
    add      r2, sl, #0x800           @ 02013538 022b8ae2
    ldrh     r1, [r2, #0xe]           @ 0201353C be10d2e1
    ldrh     r0, [r2, #8]             @ 02013540 b800d2e1
    strh     fp, [r2, #0x1c]          @ 02013544 bcb1c2e1
    and      r1, r1, r4               @ 02013548 041001e0
    lsl      r1, r1, #0x10            @ 0201354C 0118a0e1
    lsr      r1, r1, #0x10            @ 02013550 2118a0e1
    str      r1, [sp]                 @ 02013554 00108de5
    ldrh     r1, [r2, #0x16]          @ 02013558 b611d2e1
    add      r0, r0, #3               @ 0201355C 030080e2
    and      r6, r0, #3               @ 02013560 036000e2
    stmib    sp, {r1, fp}             @ 02013564 02088de9
    ldrh     r3, [r2, #0x14]          @ 02013568 b431d2e1
    ldr      r0, [pc, #0x22c]         @ 0201356C 2c029fe5 | func pointer
    mov      r1, sl                   @ 02013570 0a10a0e1
    add      r2, sl, r6, lsl #9       @ 02013574 86248ae0
    bl       sub_02012E50             @ 02013578 34feffeb
    cmp      r0, #7                   @ 0201357C 070050e3
    bne      loc_020135AC             @ 02013580 0900001a
    add      r0, sl, r6, lsl #1       @ 02013584 86008ae0
    rsb      r1, fp, #0x10000         @ 02013588 01186be2
    add      r0, r0, #0x800           @ 0201358C 020b80e2
    strh     r1, [r0]                 @ 02013590 b010c0e1
    add      r0, sl, #0x800           @ 02013594 020b8ae2
    ldrh     r1, [r0, #0xa]           @ 02013598 ba10d0e1
    add      r1, r1, #1               @ 0201359C 011081e2
    and      r1, r1, #3               @ 020135A0 031001e2
    strh     r1, [r0, #0xa]           @ 020135A4 ba10c0e1
    b        loc_020135C8             @ 020135A8 060000ea
loc_020135AC:
    cmp      r0, #0                   @ 020135AC 000050e3
    cmpne    r0, #2                   @ 020135B0 02005013
    addne    r1, sl, #0x800           @ 020135B4 021b8a12
    addne    sp, sp, #0x10            @ 020135B8 10d08d12
    movne    r0, fp                   @ 020135BC 0b00a011
    strhne   r7, [r1, #0x1c]          @ 020135C0 bc71c111
    popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020135C4 f88fbd18
loc_020135C8:
    add      r0, sl, #0x800           @ 020135C8 020b8ae2
    ldrh     r2, [r0, #0xc]           @ 020135CC bc20d0e1
    ldrh     r1, [r0, #0xa]           @ 020135D0 ba10d0e1
    cmp      r2, r1                   @ 020135D4 010052e1
    beq      loc_02013660             @ 020135D8 2000000a
    lsl      r5, r2, #9               @ 020135DC 8254a0e1
    ldrh     r3, [sl, r5]             @ 020135E0 b5309ae1
    mov      r1, r8                   @ 020135E4 0810a0e1
    mov      r2, #0x200               @ 020135E8 022ca0e3
    orr      r3, r3, #1               @ 020135EC 013083e3
    strh     r3, [sl, r5]             @ 020135F0 b5308ae1
    ldrh     r0, [r0, #0xc]           @ 020135F4 bc00d0e1
    add      r0, sl, r0, lsl #9       @ 020135F8 80048ae0
    bl       sub_02007EA8             @ 020135FC 29d2ffeb
    add      r1, sl, #0x800           @ 02013600 021b8ae2
    ldrh     r6, [r1, #0xc]           @ 02013604 bc60d1e1
    ldrh     r2, [r1, #0x18]          @ 02013608 b821d1e1
    mov      r5, #1                   @ 0201360C 0150a0e3
    add      r0, sl, r6, lsl #1       @ 02013610 86008ae0
    add      r0, r0, #0x800           @ 02013614 020b80e2
    ldrh     r3, [r0]                 @ 02013618 b030d0e1
    add      r0, r6, #1               @ 0201361C 010086e2
    and      r0, r0, #3               @ 02013620 030000e2
    strh     r3, [r1, #0x1a]          @ 02013624 ba31c1e1
    strh     r0, [r1, #0xc]           @ 02013628 bc00c1e1
    cmp      r2, #0                   @ 0201362C 000052e3
    mov      r7, #0                   @ 02013630 0070a0e3
    bne      loc_02013658             @ 02013634 0700001a
    cmp      r4, #0                   @ 02013638 000054e3
    beq      loc_02013658             @ 0201363C 0500000a
    ldrh     r0, [r1, #8]             @ 02013640 b800d1e1
    lsl      r0, r0, #9               @ 02013644 8004a0e1
    ldrh     r0, [sl, r0]             @ 02013648 b0009ae1
    cmp      r0, #1                   @ 0201364C 010050e3
    streq    r5, [sp, #0xc]           @ 02013650 0c508d05
    beq      loc_02013660             @ 02013654 0100000a
loc_02013658:
    mov      r0, #0                   @ 02013658 0000a0e3
    str      r0, [sp, #0xc]           @ 0201365C 0c008de5
loc_02013660:
    mov      r4, #0                   @ 02013660 0040a0e3
    mov      r0, sl                   @ 02013664 0a00a0e1
    mov      r1, r4                   @ 02013668 0410a0e1
    bl       sub_02013B64             @ 0201366C 3c0100eb
    cmp      r5, #0                   @ 02013670 000055e3
    beq      loc_02013794             @ 02013674 4600000a
    mov      r0, sl                   @ 02013678 0a00a0e1
    mov      r1, r4                   @ 0201367C 0410a0e1
    mov      r2, sb                   @ 02013680 0920a0e1
    bl       sub_02013A94             @ 02013684 020100eb
    add      r0, sl, #0x800           @ 02013688 020b8ae2
    ldrh     r0, [r0, #0x18]          @ 0201368C b801d0e1
    cmp      r0, #0                   @ 02013690 000050e3
    bne      loc_02013794             @ 02013694 3e00001a
    ldr      r1, [sp, #0xc]           @ 02013698 0c109de5
    mov      r0, sl                   @ 0201369C 0a00a0e1
    bl       sub_02013B64             @ 020136A0 2f0100eb
    b        loc_02013794             @ 020136A4 3a0000ea
loc_020136A8:
    cmp      r0, #4                   @ 020136A8 040050e3
    add      r0, sl, #0x800           @ 020136AC 020b8ae2
    moveq    r5, #1                   @ 020136B0 0150a003
    strheq   r5, [r0, #0x1c]          @ 020136B4 bc51c001
    beq      loc_02013720             @ 020136B8 1800000a
    ldrh     r1, [r0, #0xc]           @ 020136BC bc10d0e1
    ldrh     r0, [r0, #8]             @ 020136C0 b800d0e1
    cmp      r1, r0                   @ 020136C4 000051e1
    beq      loc_02013720             @ 020136C8 1400000a
    lsl      r2, r1, #9               @ 020136CC 8124a0e1
    ldrh     r0, [sl, r2]             @ 020136D0 b2009ae1
    tst      r0, #1                   @ 020136D4 010010e3
    orreq    r0, r0, #1               @ 020136D8 01008003
    strheq   r0, [sl, r2]             @ 020136DC b2008a01
    beq      loc_02013720             @ 020136E0 0e00000a
    mov      r1, r8                   @ 020136E4 0810a0e1
    add      r0, sl, r2               @ 020136E8 02008ae0
    mov      r2, #0x200               @ 020136EC 022ca0e3
    bl       sub_02007EA8             @ 020136F0 ecd1ffeb
    add      r1, sl, #0x800           @ 020136F4 021b8ae2
    ldrh     r3, [r1, #0xc]           @ 020136F8 bc30d1e1
    mov      r7, r5                   @ 020136FC 0570a0e1
    mov      r5, #1                   @ 02013700 0150a0e3
    add      r0, sl, r3, lsl #1       @ 02013704 83008ae0
    add      r0, r0, #0x800           @ 02013708 020b80e2
    ldrh     r2, [r0]                 @ 0201370C b020d0e1
    add      r0, r3, #1               @ 02013710 010083e2
    and      r0, r0, #3               @ 02013714 030000e2
    strh     r2, [r1, #0x1a]          @ 02013718 ba21c1e1
    strh     r0, [r1, #0xc]           @ 0201371C bc00c1e1
loc_02013720:
    cmp      r5, #0                   @ 02013720 000055e3
    beq      loc_02013794             @ 02013724 1a00000a
    add      r0, sl, #0x800           @ 02013728 020b8ae2
    ldrh     r1, [r0, #0xa]           @ 0201372C ba10d0e1
    ldrh     r2, [r0, #0x10]          @ 02013730 b021d0e1
    mov      r0, sb                   @ 02013734 0900a0e1
    add      r5, sl, r1, lsl #9       @ 02013738 81548ae0
    add      r1, r5, #0x20            @ 0201373C 201085e2
    bl       sub_02007EA8             @ 02013740 d8d1ffeb
    add      r3, sl, #0x800           @ 02013744 023b8ae2
    ldrh     r1, [r3, #0xe]           @ 02013748 be10d3e1
    ldr      r0, [pc, #0x4c]          @ 0201374C 4c009fe5 | func pointer
    add      r2, r5, #0x20            @ 02013750 202085e2
    str      r1, [sp]                 @ 02013754 00108de5
    ldrh     r4, [r3, #0x16]          @ 02013758 b641d3e1
    mov      r1, sl                   @ 0201375C 0a10a0e1
    stmib    sp, {r4, fp}             @ 02013760 10088de9
    ldrh     r3, [r3, #0x10]          @ 02013764 b031d3e1
    bl       sub_02012E50             @ 02013768 b8fdffeb
    add      r1, sl, #0x800           @ 0201376C 021b8ae2
    ldrh     r2, [r1, #0xa]           @ 02013770 ba20d1e1
    cmp      r0, #2                   @ 02013774 020050e3
    cmpne    r0, #0                   @ 02013778 00005013
    add      r2, r2, #1               @ 0201377C 012082e2
    and      r2, r2, #3               @ 02013780 032002e2
    movne    r0, #5                   @ 02013784 0500a013
    strh     r2, [r1, #0xa]           @ 02013788 ba20c1e1
    movne    r7, fp                   @ 0201378C 0b70a011
    strhne   r0, [r1, #0x1c]          @ 02013790 bc01c111
loc_02013794:
    mov      r0, r7                   @ 02013794 0700a0e1
    add      sp, sp, #0x10            @ 02013798 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0201379C f88fbde8
    .word    0x020137A4          @ 020137A0 | func pointer -> sub_020137A4

@ ======================================================================
@ sub_020137A4  [arm]  addr=0x020137A4 size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011C54
@   - Called from 0 known site(s)
@ ======================================================================
sub_020137A4:
    .arm
    push     {r3, r4, r5, lr}         @ 020137A4 38402de9
    mov      r5, r0                   @ 020137A8 0050a0e1
    bl       thunk_02011724           @ 020137AC dcf7ffeb
    ldrh     r2, [r5, #0xa]           @ 020137B0 ba20d5e1
    ldr      r1, [pc, #0xb8]          @ 020137B4 b8109fe5 | func pointer
    add      r0, r0, r2, lsl #2       @ 020137B8 020180e0
    ldr      r2, [r0, #0xcc]          @ 020137BC cc2090e5
    ldr      r4, [r0, #0x10c]         @ 020137C0 0c4190e5
    cmp      r2, r1                   @ 020137C4 010052e1
    beq      loc_020137D8             @ 020137C8 0200000a
    ldr      r0, [pc, #0xa4]          @ 020137CC a4009fe5 | func pointer
    cmp      r2, r0                   @ 020137D0 000052e1
    popne    {r3, r4, r5, pc}         @ 020137D4 3880bd18
loc_020137D8:
    cmp      r4, #0                   @ 020137D8 000054e3
    popeq    {r3, r4, r5, pc}         @ 020137DC 3880bd08
    ldr      r0, [r5, #0x20]          @ 020137E0 200095e5
    cmp      r4, r0                   @ 020137E4 000054e1
    popne    {r3, r4, r5, pc}         @ 020137E8 3880bd18
    bl       sub_02011C54             @ 020137EC 18f9ffeb
    ldrh     r1, [r5, #2]             @ 020137F0 b210d5e1
    cmp      r1, #0                   @ 020137F4 000051e3
    bne      loc_02013834             @ 020137F8 0d00001a
    cmp      r0, #0                   @ 020137FC 000050e3
    popne    {r3, r4, r5, pc}         @ 02013800 3880bd18
    add      r1, r4, #0x800           @ 02013804 021b84e2
    ldrh     r0, [r1, #0xa]           @ 02013808 ba00d1e1
    ldrh     r2, [r5, #0x1a]          @ 0201380C ba21d5e1
    add      r0, r4, r0, lsl #1       @ 02013810 800084e0
    asr      r2, r2, #1               @ 02013814 c220a0e1
    add      r0, r0, #0x800           @ 02013818 020b80e2
    strh     r2, [r0]                 @ 0201381C b020c0e1
    ldrh     r0, [r1, #0xa]           @ 02013820 ba00d1e1
    add      r0, r0, #1               @ 02013824 010080e2
    and      r0, r0, #3               @ 02013828 030000e2
    strh     r0, [r1, #0xa]           @ 0201382C ba00c1e1
    pop      {r3, r4, r5, pc}         @ 02013830 3880bde8
loc_02013834:
    cmp      r1, #0xa                 @ 02013834 0a0051e3
    bne      loc_02013864             @ 02013838 0900001a
    cmp      r0, #0                   @ 0201383C 000050e3
    addne    r0, r4, #0x800           @ 02013840 020b8412
    ldrhne   r1, [r0, #0xa]           @ 02013844 ba10d011
    addne    r1, r1, #3               @ 02013848 03108112
    andne    r1, r1, #3               @ 0201384C 03100112
    strhne   r1, [r0, #0xa]           @ 02013850 ba10c011
    add      r0, r4, #0x800           @ 02013854 020b84e2
    mov      r1, #4                   @ 02013858 0410a0e3
    strh     r1, [r0, #0x1c]          @ 0201385C bc11c0e1
    pop      {r3, r4, r5, pc}         @ 02013860 3880bde8
loc_02013864:
    add      r0, r4, #0x800           @ 02013864 020b84e2
    mov      r1, #5                   @ 02013868 0510a0e3
    strh     r1, [r0, #0x1c]          @ 0201386C bc11c0e1
    pop      {r3, r4, r5, pc}         @ 02013870 3880bde8
    .word    0x0201387C          @ 02013874 | func pointer -> sub_0201387C
    .word    0x020139B0          @ 02013878 | func pointer -> sub_020139B0

@ ======================================================================
@ sub_0201387C  [arm]  addr=0x0201387C size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02013A94, sub_02013B64, os_disable_irq, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201387C:
    .arm
    push     {r4, r5, r6, lr}         @ 0201387C 70402de9
    ldr      r4, [r0, #0x1c]          @ 02013880 1c4090e5
    cmp      r4, #0                   @ 02013884 000054e3
    popeq    {r4, r5, r6, pc}         @ 02013888 7080bd08
    ldrh     r1, [r0, #2]             @ 0201388C b210d0e1
    cmp      r1, #0                   @ 02013890 000051e3
    bne      loc_020139A0             @ 02013894 4100001a
    ldrh     r1, [r0, #4]             @ 02013898 b410d0e1
    cmp      r1, #0x15                @ 0201389C 150051e3
    bgt      loc_020138C8             @ 020138A0 080000ca
    bge      loc_020138E8             @ 020138A4 0f0000aa
    cmp      r1, #9                   @ 020138A8 090051e3
    popgt    {r4, r5, r6, pc}         @ 020138AC 7080bdc8
    cmp      r1, #7                   @ 020138B0 070051e3
    poplt    {r4, r5, r6, pc}         @ 020138B4 7080bdb8
    beq      loc_02013908             @ 020138B8 1200000a
    cmp      r1, #9                   @ 020138BC 090051e3
    beq      loc_02013918             @ 020138C0 1400000a
    pop      {r4, r5, r6, pc}         @ 020138C4 7080bde8
loc_020138C8:
    cmp      r1, #0x1a                @ 020138C8 1a0051e3
    popgt    {r4, r5, r6, pc}         @ 020138CC 7080bdc8
    cmp      r1, #0x19                @ 020138D0 190051e3
    poplt    {r4, r5, r6, pc}         @ 020138D4 7080bdb8
    popeq    {r4, r5, r6, pc}         @ 020138D8 7080bd08
    cmp      r1, #0x1a                @ 020138DC 1a0051e3
    beq      loc_02013918             @ 020138E0 0c00000a
    pop      {r4, r5, r6, pc}         @ 020138E4 7080bde8
loc_020138E8:
    ldrh     r1, [r0, #0x12]          @ 020138E8 b211d0e1
    ldr      r2, [r0, #0xc]           @ 020138EC 0c2090e5
    mov      r0, r4                   @ 020138F0 0400a0e1
    bl       sub_02013A94             @ 020138F4 660000eb
    mov      r0, r4                   @ 020138F8 0400a0e1
    mov      r1, #0                   @ 020138FC 0010a0e3
    bl       sub_02013B64             @ 02013900 970000eb
    pop      {r4, r5, r6, pc}         @ 02013904 7080bde8
loc_02013908:
    mov      r0, r4                   @ 02013908 0400a0e1
    mov      r1, #0                   @ 0201390C 0010a0e3
    bl       sub_02013B64             @ 02013910 930000eb
    pop      {r4, r5, r6, pc}         @ 02013914 7080bde8
loc_02013918:
    ldrh     r5, [r0, #0x12]          @ 02013918 b251d0e1
    mov      r6, #1                   @ 0201391C 0160a0e3
    bl       os_disable_irq           @ 02013920 73ceffeb
    add      r1, r4, #0x800           @ 02013924 021b84e2
    ldrh     ip, [r1, #8]             @ 02013928 b8c0d1e1
    mvn      r2, r6, lsl r5           @ 0201392C 1625e0e1
    lsl      r5, ip, #9               @ 02013930 8c54a0e1
    ldrh     r3, [r4, r5]             @ 02013934 b53094e1
    lsl      r2, r2, #0x10            @ 02013938 0228a0e1
    and      r3, r3, r2, lsr #16      @ 0201393C 223803e0
    strh     r3, [r4, r5]             @ 02013940 b53084e1
    ldrh     r1, [r1, #0x18]          @ 02013944 b811d1e1
    cmp      r1, #1                   @ 02013948 010051e3
    bne      loc_0201396C             @ 0201394C 0600001a
    add      r1, ip, #1               @ 02013950 01108ce2
    and      r1, r1, #3               @ 02013954 031001e2
    lsl      r1, r1, #0x10            @ 02013958 0118a0e1
    lsr      r3, r1, #7               @ 0201395C a133a0e1
    ldrh     r1, [r4, r3]             @ 02013960 b31094e1
    and      r1, r1, r2, lsr #16      @ 02013964 221801e0
    strh     r1, [r4, r3]             @ 02013968 b31084e1
loc_0201396C:
    bl       os_restore_irq           @ 0201396C 65ceffeb
    mov      r5, #0                   @ 02013970 0050a0e3
    mov      r0, r4                   @ 02013974 0400a0e1
    mov      r1, r5                   @ 02013978 0510a0e1
    bl       sub_02013B64             @ 0201397C 780000eb
    add      r0, r4, #0x800           @ 02013980 020b84e2
    ldrh     r0, [r0, #0x18]          @ 02013984 b801d0e1
    cmp      r0, #1                   @ 02013988 010050e3
    popne    {r4, r5, r6, pc}         @ 0201398C 7080bd18
    mov      r0, r4                   @ 02013990 0400a0e1
    mov      r1, r5                   @ 02013994 0510a0e1
    bl       sub_02013B64             @ 02013998 710000eb
    pop      {r4, r5, r6, pc}         @ 0201399C 7080bde8
loc_020139A0:
    add      r0, r4, #0x800           @ 020139A0 020b84e2
    mov      r1, #5                   @ 020139A4 0510a0e3
    strh     r1, [r0, #0x1c]          @ 020139A8 bc11c0e1
    pop      {r4, r5, r6, pc}         @ 020139AC 7080bde8

@ ======================================================================
@ sub_020139B0  [arm]  addr=0x020139B0 size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011C54, sub_02007EA8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020139B0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020139B0 f0412de9
    mov      r8, r0                   @ 020139B4 0080a0e1
    ldr      r4, [r8, #0x1c]          @ 020139B8 1c4098e5
    cmp      r4, #0                   @ 020139BC 000054e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020139C0 f081bd08
    ldrh     r0, [r8, #2]             @ 020139C4 b200d8e1
    cmp      r0, #0                   @ 020139C8 000050e3
    bne      loc_02013A84             @ 020139CC 2c00001a
    ldrh     r0, [r8, #4]             @ 020139D0 b400d8e1
    cmp      r0, #0x15                @ 020139D4 150050e3
    bgt      loc_020139F0             @ 020139D8 040000ca
    bge      loc_02013A00             @ 020139DC 070000aa
    cmp      r0, #9                   @ 020139E0 090050e3
    popgt    {r4, r5, r6, r7, r8, pc} @ 020139E4 f081bdc8
    cmp      r0, #7                   @ 020139E8 070050e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020139EC f081bde8
loc_020139F0:
    cmp      r0, #0x1a                @ 020139F0 1a0050e3
    popgt    {r4, r5, r6, r7, r8, pc} @ 020139F4 f081bdc8
    cmp      r0, #0x19                @ 020139F8 190050e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020139FC f081bde8
loc_02013A00:
    ldr      r7, [r8, #0xc]           @ 02013A00 0c7098e5
    ldrh     r5, [r8, #0x10]          @ 02013A04 b051d8e1
    ldrh     r6, [r7]                 @ 02013A08 b060d7e1
    bl       sub_02011C54             @ 02013A0C 90f8ffeb
    add      r1, r4, #0x800           @ 02013A10 021b84e2
    ldrh     r1, [r1, #0x14]          @ 02013A14 b411d1e1
    cmp      r5, r1                   @ 02013A18 010055e1
    beq      loc_02013A28             @ 02013A1C 0100000a
    cmp      r5, #0x200               @ 02013A20 020c55e3
    movhi    r5, #0x200               @ 02013A24 025ca083
loc_02013A28:
    cmp      r5, #4                   @ 02013A28 040055e3
    poplo    {r4, r5, r6, r7, r8, pc} @ 02013A2C f081bd38
    mov      r1, #1                   @ 02013A30 0110a0e3
    tst      r6, r1, lsl r0           @ 02013A34 110016e1
    popeq    {r4, r5, r6, r7, r8, pc} @ 02013A38 f081bd08
    add      r0, r4, #0x800           @ 02013A3C 020b84e2
    ldrh     r1, [r0, #8]             @ 02013A40 b810d0e1
    mov      r0, r7                   @ 02013A44 0700a0e1
    mov      r2, r5                   @ 02013A48 0520a0e1
    add      r1, r4, r1, lsl #9       @ 02013A4C 811484e0
    bl       sub_02007EA8             @ 02013A50 14d1ffeb
    add      r1, r4, #0x800           @ 02013A54 021b84e2
    ldrh     r0, [r1, #8]             @ 02013A58 b800d1e1
    ldrh     r2, [r8, #0x1a]          @ 02013A5C ba21d8e1
    add      r0, r4, r0, lsl #1       @ 02013A60 800084e0
    asr      r2, r2, #1               @ 02013A64 c220a0e1
    add      r0, r0, #0x800           @ 02013A68 020b80e2
    strh     r2, [r0]                 @ 02013A6C b020c0e1
    ldrh     r0, [r1, #8]             @ 02013A70 b800d1e1
    add      r0, r0, #1               @ 02013A74 010080e2
    and      r0, r0, #3               @ 02013A78 030000e2
    strh     r0, [r1, #8]             @ 02013A7C b800c1e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02013A80 f081bde8
loc_02013A84:
    add      r0, r4, #0x800           @ 02013A84 020b84e2
    mov      r1, #5                   @ 02013A88 0510a0e3
    strh     r1, [r0, #0x1c]          @ 02013A8C bc11c0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 02013A90 f081bde8

@ ======================================================================
@ sub_02013A94  [arm]  addr=0x02013A94 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02013D08, sub_02007EA8, sub_02007E90, os_disable_irq, os_restore_irq
@   - Called from 2 known site(s)
@ ======================================================================
sub_02013A94:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02013A94 f8402de9
    mov      r6, r0                   @ 02013A98 0060a0e1
    mov      r3, r1                   @ 02013A9C 0130a0e1
    mov      r1, #1                   @ 02013AA0 0110a0e3
    lsl      r4, r1, r3               @ 02013AA4 1143a0e1
    add      r0, r6, #0x800           @ 02013AA8 020b86e2
    ldrh     r1, [r0, #0xe]           @ 02013AAC be10d0e1
    lsl      r7, r4, #0x10            @ 02013AB0 0478a0e1
    mov      r5, r2                   @ 02013AB4 0250a0e1
    tst      r1, r7, lsr #16          @ 02013AB8 270811e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02013ABC f880bd08
    ldrh     r4, [r0, #8]             @ 02013AC0 b840d0e1
    lsl      r2, r4, #9               @ 02013AC4 8424a0e1
    ldrh     r2, [r6, r2]             @ 02013AC8 b22096e1
    tst      r2, r7, lsr #16          @ 02013ACC 270812e1
    bne      loc_02013AF8             @ 02013AD0 0800001a
    ldrh     r0, [r0, #0x18]          @ 02013AD4 b801d0e1
    cmp      r0, #1                   @ 02013AD8 010050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02013ADC f880bd18
    add      r0, r4, #1               @ 02013AE0 010084e2
    and      r4, r0, #3               @ 02013AE4 034000e2
    lsl      r0, r4, #9               @ 02013AE8 8404a0e1
    ldrh     r0, [r6, r0]             @ 02013AEC b00096e1
    tst      r0, r7, lsr #16          @ 02013AF0 270810e1
    popeq    {r3, r4, r5, r6, r7, pc} @ 02013AF4 f880bd08
loc_02013AF8:
    add      r2, r6, r4, lsl #9       @ 02013AF8 842486e0
    mov      r0, r6                   @ 02013AFC 0600a0e1
    add      r2, r2, #4               @ 02013B00 042082e2
    bl       sub_02013D08             @ 02013B04 7f0000eb
    mov      r1, r0                   @ 02013B08 0010a0e1
    add      r0, r6, #0x800           @ 02013B0C 020b86e2
    cmp      r5, #0                   @ 02013B10 000055e3
    ldrh     r2, [r0, #0x10]          @ 02013B14 b021d0e1
    beq      loc_02013B28             @ 02013B18 0200000a
    mov      r0, r5                   @ 02013B1C 0500a0e1
    bl       sub_02007EA8             @ 02013B20 e0d0ffeb
    b        loc_02013B30             @ 02013B24 010000ea
loc_02013B28:
    mov      r0, #0                   @ 02013B28 0000a0e3
    bl       sub_02007E90             @ 02013B2C d7d0ffeb
loc_02013B30:
    bl       os_disable_irq           @ 02013B30 efcdffeb
    lsl      r4, r4, #9               @ 02013B34 8444a0e1
    mvn      r1, r7, lsr #16          @ 02013B38 2718e0e1
    ldrh     r3, [r6, r4]             @ 02013B3C b43096e1
    lsl      r1, r1, #0x10            @ 02013B40 0118a0e1
    add      r2, r6, #2               @ 02013B44 022086e2
    and      r1, r3, r1, lsr #16      @ 02013B48 211803e0
    strh     r1, [r6, r4]             @ 02013B4C b41086e1
    ldrh     r1, [r2, r4]             @ 02013B50 b41092e1
    orr      r1, r1, r7, lsr #16      @ 02013B54 271881e1
    strh     r1, [r2, r4]             @ 02013B58 b41082e1
    bl       os_restore_irq           @ 02013B5C e9cdffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02013B60 f880bde8

@ ======================================================================
@ sub_02013B64  [arm]  addr=0x02013B64 size=0x150  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_02011C84, sub_02007E90, os_restore_irq, sub_02012E50
@   - Called from 2 known site(s)
@ ======================================================================
sub_02013B64:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 02013B64 f8472de9
    sub      sp, sp, #0xc             @ 02013B68 0cd04de2
    mov      sl, r0                   @ 02013B6C 00a0a0e1
    mov      sb, r1                   @ 02013B70 0190a0e1
    bl       os_disable_irq           @ 02013B74 decdffeb
    add      r1, sl, #0x800           @ 02013B78 021b8ae2
    ldrh     r1, [r1, #8]             @ 02013B7C b810d1e1
    mov      r4, r0                   @ 02013B80 0040a0e1
    lsl      r1, r1, #9               @ 02013B84 8114a0e1
    ldrh     r1, [sl, r1]             @ 02013B88 b1109ae1
    cmp      r1, #0                   @ 02013B8C 000051e3
    bne      loc_02013CA0             @ 02013B90 4200001a
    bl       sub_02011C84             @ 02013B94 3af8ffeb
    add      r1, sl, #0x800           @ 02013B98 021b8ae2
    ldrh     r6, [r1, #8]             @ 02013B9C b860d1e1
    ldrh     r1, [r1, #0x18]          @ 02013BA0 b811d1e1
    mov      r7, r0                   @ 02013BA4 0070a0e1
    add      r0, r6, #1               @ 02013BA8 010086e2
    and      r5, r0, #3               @ 02013BAC 035000e2
    cmp      r1, #1                   @ 02013BB0 010051e3
    addeq    r0, r5, #1               @ 02013BB4 01008502
    andeq    r8, r0, #3               @ 02013BB8 03800002
    movne    r8, r5                   @ 02013BBC 0580a011
    add      r1, sl, r8, lsl #9       @ 02013BC0 88148ae0
    mov      r0, #0                   @ 02013BC4 0000a0e3
    mov      r2, #0x200               @ 02013BC8 022ca0e3
    bl       sub_02007E90             @ 02013BCC afd0ffeb
    add      r0, sl, #0x800           @ 02013BD0 020b8ae2
    ldrh     r3, [r0, #0xe]           @ 02013BD4 be30d0e1
    orr      r2, r7, #1               @ 02013BD8 012087e3
    lsl      r1, r8, #9               @ 02013BDC 8814a0e1
    and      r2, r3, r2               @ 02013BE0 022003e0
    strh     r2, [sl, r1]             @ 02013BE4 b1208ae1
    ldrh     r1, [r0, #0xe]           @ 02013BE8 be10d0e1
    strh     r5, [r0, #8]             @ 02013BEC b850c0e1
    lsl      r2, r6, #9               @ 02013BF0 8624a0e1
    cmp      sb, #1                   @ 02013BF4 010059e3
    strh     r1, [sl, r2]             @ 02013BF8 b2108ae1
    ldrheq   r1, [sl, r2]             @ 02013BFC b2109a01
    ldreq    r0, [pc, #0xa4]          @ 02013C00 a4009f05
    andeq    r0, r1, r0               @ 02013C04 00000100
    strheq   r0, [sl, r2]             @ 02013C08 b2008a01
    mov      r0, r4                   @ 02013C0C 0400a0e1
    bl       os_restore_irq           @ 02013C10 bccdffeb
    add      r3, sl, #0x800           @ 02013C14 023b8ae2
    ldrh     r1, [r3, #0xe]           @ 02013C18 be10d3e1
    mov      r4, #1                   @ 02013C1C 0140a0e3
    ldr      r0, [pc, #0x88]          @ 02013C20 88009fe5 | func pointer
    and      r1, r1, r7               @ 02013C24 071001e0
    lsl      r1, r1, #0x10            @ 02013C28 0118a0e1
    lsr      r1, r1, #0x10            @ 02013C2C 2118a0e1
    str      r1, [sp]                 @ 02013C30 00108de5
    ldrh     r5, [r3, #0x16]          @ 02013C34 b651d3e1
    mov      r1, sl                   @ 02013C38 0a10a0e1
    add      r2, sl, r6, lsl #9       @ 02013C3C 86248ae0
    str      r5, [sp, #4]             @ 02013C40 04508de5
    str      r4, [sp, #8]             @ 02013C44 08408de5
    ldrh     r3, [r3, #0x14]          @ 02013C48 b431d3e1
    bl       sub_02012E50             @ 02013C4C 7ffcffeb
    cmp      r0, #7                   @ 02013C50 070050e3
    bne      loc_02013C84             @ 02013C54 0a00001a
    add      r0, sl, r6, lsl #1       @ 02013C58 86008ae0
    rsb      r1, r4, #0x10000         @ 02013C5C 011864e2
    add      r0, r0, #0x800           @ 02013C60 020b80e2
    strh     r1, [r0]                 @ 02013C64 b010c0e1
    add      r0, sl, #0x800           @ 02013C68 020b8ae2
    ldrh     r1, [r0, #0xa]           @ 02013C6C ba10d0e1
    add      sp, sp, #0xc             @ 02013C70 0cd08de2
    add      r1, r1, #1               @ 02013C74 011081e2
    and      r1, r1, #3               @ 02013C78 031001e2
    strh     r1, [r0, #0xa]           @ 02013C7C ba10c0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02013C80 f887bde8
loc_02013C84:
    cmp      r0, #0                   @ 02013C84 000050e3
    cmpne    r0, #2                   @ 02013C88 02005013
    addne    r0, sl, #0x800           @ 02013C8C 020b8a12
    movne    r1, #5                   @ 02013C90 0510a013
    strhne   r1, [r0, #0x1c]          @ 02013C94 bc11c011
    add      sp, sp, #0xc             @ 02013C98 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02013C9C f887bde8
loc_02013CA0:
    bl       os_restore_irq           @ 02013CA0 98cdffeb
    add      sp, sp, #0xc             @ 02013CA4 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} @ 02013CA8 f887bde8
    .word    0x0000FFFE          @ 02013CAC
    .word    0x020137A4          @ 02013CB0 | func pointer -> sub_020137A4

@ ======================================================================
@ sub_02013CB4  [arm]  addr=0x02013CB4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02013D08
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013CB4:
    .arm
    push     {r3, lr}                 @ 02013CB4 08402de9
    mov      r3, r2                   @ 02013CB8 0230a0e1
    cmp      r0, #0                   @ 02013CBC 000050e3
    mov      lr, r1                   @ 02013CC0 01e0a0e1
    mov      ip, #1                   @ 02013CC4 01c0a0e3
    moveq    r0, #0                   @ 02013CC8 0000a003
    popeq    {r3, pc}                 @ 02013CCC 0880bd08
    cmp      lr, #0                   @ 02013CD0 00005ee3
    moveq    r0, #0                   @ 02013CD4 0000a003
    popeq    {r3, pc}                 @ 02013CD8 0880bd08
    ldrh     r1, [lr]                 @ 02013CDC b010dee1
    ldrh     r2, [lr, #2]             @ 02013CE0 b220dee1
    tst      r1, ip, lsl r3           @ 02013CE4 1c0311e1
    moveq    r0, #0                   @ 02013CE8 0000a003
    popeq    {r3, pc}                 @ 02013CEC 0880bd08
    tst      r2, ip, lsl r3           @ 02013CF0 1c0312e1
    moveq    r0, #0                   @ 02013CF4 0000a003
    popeq    {r3, pc}                 @ 02013CF8 0880bd08
    add      r2, lr, #4               @ 02013CFC 04208ee2
    bl       sub_02013D08             @ 02013D00 000000eb
    pop      {r3, pc}                 @ 02013D04 0880bde8

@ ======================================================================
@ sub_02013D08  [arm]  addr=0x02013D08 size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0201981C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02013D08:
    .arm
    push     {r3, r4, r5, lr}         @ 02013D08 38402de9
    mov      ip, #1                   @ 02013D0C 01c0a0e3
    lsl      r3, ip, r3               @ 02013D10 1c33a0e1
    sub      r3, r3, #1               @ 02013D14 013043e2
    mov      r5, r0                   @ 02013D18 0050a0e1
    and      r0, r1, r3               @ 02013D1C 030001e0
    mov      r4, r2                   @ 02013D20 0240a0e1
    bl       sub_0201981C             @ 02013D24 bc1600eb
    add      r1, r5, #0x800           @ 02013D28 021b85e2
    ldrh     r1, [r1, #0x10]          @ 02013D2C b011d1e1
    mla      r0, r1, r0, r4           @ 02013D30 914020e0
    pop      {r3, r4, r5, pc}         @ 02013D34 3880bde8

@ ======================================================================
@ sub_02013D38  [arm]  addr=0x02013D38 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020131E8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013D38:
    .arm
    push     {r3, lr}                 @ 02013D38 08402de9
    mov      ip, #1                   @ 02013D3C 01c0a0e3
    rsb      r2, ip, #0x10000         @ 02013D40 01286ce2
    mov      r3, #2                   @ 02013D44 0230a0e3
    str      ip, [sp]                 @ 02013D48 00c08de5
    bl       sub_020131E8             @ 02013D4C 25fdffeb
    pop      {r3, pc}                 @ 02013D50 0880bde8
    .word    0xE59FC000          @ 02013D54
    .word    0xE12FFF1C          @ 02013D58
    .word    0x02013428          @ 02013D5C | func pointer -> sub_02013428

@ ======================================================================
@ sub_02013D60  [arm]  addr=0x02013D60 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011750, cache_mpu_02006138, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013D60:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02013D60 f8402de9
    mov      r4, r0                   @ 02013D64 0040a0e1
    mov      r7, r1                   @ 02013D68 0170a0e1
    mov      r6, r2                   @ 02013D6C 0260a0e1
    bl       sub_02011750             @ 02013D70 76f6ffeb
    cmp      r0, #0                   @ 02013D74 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 02013D78 f880bd18
    cmp      r7, #3                   @ 02013D7C 030057e3
    movhi    r0, #6                   @ 02013D80 0600a083
    pophi    {r3, r4, r5, r6, r7, pc} @ 02013D84 f880bd88
    cmp      r7, #0                   @ 02013D88 000057e3
    beq      loc_02013DA8             @ 02013D8C 0500000a
    cmp      r6, #0                   @ 02013D90 000056e3
    moveq    r0, #6                   @ 02013D94 0600a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02013D98 f880bd08
    mov      r0, r6                   @ 02013D9C 0600a0e1
    mov      r1, #0x50                @ 02013DA0 5010a0e3
    bl       cache_mpu_02006138       @ 02013DA4 e3c8ffeb
loc_02013DA8:
    mov      r5, #0x14                @ 02013DA8 1450a0e3
    mov      r0, r5                   @ 02013DAC 0500a0e1
    mov      r1, r4                   @ 02013DB0 0410a0e1
    bl       sub_02011590             @ 02013DB4 f5f5ffeb
    mov      r4, #2                   @ 02013DB8 0240a0e3
    mov      r0, r5                   @ 02013DBC 0500a0e1
    mov      r1, r4                   @ 02013DC0 0410a0e1
    mov      r2, r7                   @ 02013DC4 0720a0e1
    mov      r3, r6                   @ 02013DC8 0630a0e1
    bl       sub_02011608             @ 02013DCC 0df6ffeb
    cmp      r0, #0                   @ 02013DD0 000050e3
    moveq    r0, r4                   @ 02013DD4 0400a001
    pop      {r3, r4, r5, r6, r7, pc} @ 02013DD8 f880bde8

@ ======================================================================
@ sub_02013DDC  [arm]  addr=0x02013DDC size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011750, cache_mpu_02006138, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013DDC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 02013DDC f8412de9
    sub      sp, sp, #4               @ 02013DE0 04d04de2
    mov      r8, r0                   @ 02013DE4 0080a0e1
    mov      r7, r1                   @ 02013DE8 0170a0e1
    mov      r6, r2                   @ 02013DEC 0260a0e1
    mov      r5, r3                   @ 02013DF0 0350a0e1
    bl       sub_02011750             @ 02013DF4 55f6ffeb
    cmp      r0, #0                   @ 02013DF8 000050e3
    addne    sp, sp, #4               @ 02013DFC 04d08d12
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 02013E00 f881bd18
    cmp      r7, #3                   @ 02013E04 030057e3
    addhi    sp, sp, #4               @ 02013E08 04d08d82
    movhi    r0, #6                   @ 02013E0C 0600a083
    pophi    {r3, r4, r5, r6, r7, r8, pc} @ 02013E10 f881bd88
    cmp      r7, #0                   @ 02013E14 000057e3
    beq      loc_02013E38             @ 02013E18 0600000a
    cmp      r5, #0                   @ 02013E1C 000055e3
    addeq    sp, sp, #4               @ 02013E20 04d08d02
    moveq    r0, #6                   @ 02013E24 0600a003
    popeq    {r3, r4, r5, r6, r7, r8, pc} @ 02013E28 f881bd08
    mov      r0, r5                   @ 02013E2C 0500a0e1
    mov      r1, #0x50                @ 02013E30 5010a0e3
    bl       cache_mpu_02006138       @ 02013E34 bfc8ffeb
loc_02013E38:
    mov      r4, #0x27                @ 02013E38 2740a0e3
    mov      r0, r4                   @ 02013E3C 0400a0e1
    mov      r1, r8                   @ 02013E40 0810a0e1
    bl       sub_02011590             @ 02013E44 d1f5ffeb
    mov      r0, r4                   @ 02013E48 0400a0e1
    mov      r2, r7                   @ 02013E4C 0720a0e1
    mov      r3, r5                   @ 02013E50 0530a0e1
    mov      r1, #3                   @ 02013E54 0310a0e3
    str      r6, [sp]                 @ 02013E58 00608de5
    bl       sub_02011608             @ 02013E5C e9f5ffeb
    cmp      r0, #0                   @ 02013E60 000050e3
    moveq    r0, #2                   @ 02013E64 0200a003
    add      sp, sp, #4               @ 02013E68 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 02013E6C f881bde8

@ ======================================================================
@ sub_02013E70  [arm]  addr=0x02013E70 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02007EA8, cache_mpu_02006138, sub_02011590, sub_02011608
@   - Called from 3 known site(s)
@ ======================================================================
sub_02013E70:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 02013E70 f0432de9
    sub      sp, sp, #0xc             @ 02013E74 0cd04de2
    mov      r6, #2                   @ 02013E78 0260a0e3
    mov      sb, r0                   @ 02013E7C 0090a0e1
    mov      r4, r1                   @ 02013E80 0140a0e1
    mov      r8, r2                   @ 02013E84 0280a0e1
    mov      r0, r6                   @ 02013E88 0600a0e1
    mov      r1, #7                   @ 02013E8C 0710a0e3
    mov      r2, #9                   @ 02013E90 0920a0e3
    mov      r7, r3                   @ 02013E94 0370a0e1
    bl       sub_02011794             @ 02013E98 3df6ffeb
    cmp      r0, #0                   @ 02013E9C 000050e3
    addne    sp, sp, #0xc             @ 02013EA0 0cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 02013EA4 f083bd18
    cmp      r4, #0                   @ 02013EA8 000054e3
    addeq    sp, sp, #0xc             @ 02013EAC 0cd08d02
    moveq    r0, #6                   @ 02013EB0 0600a003
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 02013EB4 f083bd08
    cmp      r8, #0x70                @ 02013EB8 700058e3
    addhi    sp, sp, #0xc             @ 02013EBC 0cd08d82
    movhi    r0, #6                   @ 02013EC0 0600a083
    pophi    {r4, r5, r6, r7, r8, sb, pc} @ 02013EC4 f083bd88
    ldr      r5, [pc, #0x60]          @ 02013EC8 60509fe5
    mov      r0, r4                   @ 02013ECC 0400a0e1
    mov      r1, r5                   @ 02013ED0 0510a0e1
    mov      r2, r8                   @ 02013ED4 0820a0e1
    bl       sub_02007EA8             @ 02013ED8 f2cfffeb
    mov      r0, r5                   @ 02013EDC 0500a0e1
    mov      r1, r8                   @ 02013EE0 0810a0e1
    bl       cache_mpu_02006138       @ 02013EE4 93c8ffeb
    mov      r4, #0x18                @ 02013EE8 1840a0e3
    mov      r1, sb                   @ 02013EEC 0910a0e1
    mov      r0, r4                   @ 02013EF0 0400a0e1
    bl       sub_02011590             @ 02013EF4 a5f5ffeb
    ldrh     lr, [sp, #0x28]          @ 02013EF8 b8e2dde1
    str      r7, [sp]                 @ 02013EFC 00708de5
    ldrb     ip, [sp, #0x2c]          @ 02013F00 2cc0dde5
    str      lr, [sp, #4]             @ 02013F04 04e08de5
    mov      r0, r4                   @ 02013F08 0400a0e1
    mov      r2, r5                   @ 02013F0C 0520a0e1
    mov      r3, r8                   @ 02013F10 0830a0e1
    mov      r1, #5                   @ 02013F14 0510a0e3
    str      ip, [sp, #8]             @ 02013F18 08c08de5
    bl       sub_02011608             @ 02013F1C b9f5ffeb
    cmp      r0, #0                   @ 02013F20 000050e3
    moveq    r0, r6                   @ 02013F24 0600a001
    add      sp, sp, #0xc             @ 02013F28 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02013F2C f083bde8
    .word    0x0215F880          @ 02013F30

@ ======================================================================
@ sub_02013F34  [arm]  addr=0x02013F34 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011750, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013F34:
    .arm
    push     {r4, r5, r6, lr}         @ 02013F34 70402de9
    mov      r6, r0                   @ 02013F38 0060a0e1
    mov      r5, r1                   @ 02013F3C 0150a0e1
    bl       sub_02011750             @ 02013F40 02f6ffeb
    cmp      r0, #0                   @ 02013F44 000050e3
    popne    {r4, r5, r6, pc}         @ 02013F48 7080bd18
    cmp      r5, #0                   @ 02013F4C 000055e3
    cmpne    r5, #1                   @ 02013F50 01005513
    movne    r0, #6                   @ 02013F54 0600a013
    popne    {r4, r5, r6, pc}         @ 02013F58 7080bd18
    mov      r4, #0x19                @ 02013F5C 1940a0e3
    mov      r0, r4                   @ 02013F60 0400a0e1
    mov      r1, r6                   @ 02013F64 0610a0e1
    bl       sub_02011590             @ 02013F68 88f5ffeb
    mov      r0, r4                   @ 02013F6C 0400a0e1
    mov      r2, r5                   @ 02013F70 0520a0e1
    mov      r1, #1                   @ 02013F74 0110a0e3
    bl       sub_02011608             @ 02013F78 a2f5ffeb
    cmp      r0, #0                   @ 02013F7C 000050e3
    moveq    r0, #2                   @ 02013F80 0200a003
    pop      {r4, r5, r6, pc}         @ 02013F84 7080bde8

@ ======================================================================
@ sub_02013F88  [arm]  addr=0x02013F88 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011750, sub_02011590, sub_02011608
@   - Called from 3 known site(s)
@ ======================================================================
sub_02013F88:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02013F88 f0412de9
    sub      sp, sp, #8               @ 02013F8C 08d04de2
    mov      r8, r0                   @ 02013F90 0080a0e1
    mov      r7, r1                   @ 02013F94 0170a0e1
    mov      r6, r2                   @ 02013F98 0260a0e1
    mov      r5, r3                   @ 02013F9C 0350a0e1
    bl       sub_02011750             @ 02013FA0 eaf5ffeb
    cmp      r0, #0                   @ 02013FA4 000050e3
    addne    sp, sp, #8               @ 02013FA8 08d08d12
    popne    {r4, r5, r6, r7, r8, pc} @ 02013FAC f081bd18
    mov      r4, #0x1d                @ 02013FB0 1d40a0e3
    mov      r0, r4                   @ 02013FB4 0400a0e1
    mov      r1, r8                   @ 02013FB8 0810a0e1
    bl       sub_02011590             @ 02013FBC 73f5ffeb
    ldrh     ip, [sp, #0x20]          @ 02013FC0 b0c2dde1
    mov      r0, r4                   @ 02013FC4 0400a0e1
    mov      r2, r7                   @ 02013FC8 0720a0e1
    mov      r3, r6                   @ 02013FCC 0630a0e1
    mov      r1, #4                   @ 02013FD0 0410a0e3
    stm      sp, {r5, ip}             @ 02013FD4 20108de8
    bl       sub_02011608             @ 02013FD8 8af5ffeb
    cmp      r0, #0                   @ 02013FDC 000050e3
    moveq    r0, #2                   @ 02013FE0 0200a003
    add      sp, sp, #8               @ 02013FE4 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02013FE8 f081bde8

@ ======================================================================
@ sub_02013FEC  [arm]  addr=0x02013FEC size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_02011724, sub_02011794, sub_02011590, sub_020116B4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02013FEC:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 02013FEC f0432de9
    sub      sp, sp, #0xc             @ 02013FF0 0cd04de2
    mov      sb, r0                   @ 02013FF4 0090a0e1
    mov      r8, r1                   @ 02013FF8 0180a0e1
    mov      r7, r2                   @ 02013FFC 0270a0e1
    mov      r6, r3                   @ 02014000 0360a0e1
    bl       thunk_02011724           @ 02014004 c6f5ffeb
    mov      r5, #2                   @ 02014008 0250a0e3
    mov      r1, r5                   @ 0201400C 0510a0e1
    mov      r0, #1                   @ 02014010 0100a0e3
    bl       sub_02011794             @ 02014014 def5ffeb
    cmp      r0, #0                   @ 02014018 000050e3
    addne    sp, sp, #0xc             @ 0201401C 0cd08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 02014020 f083bd18
    mov      r4, #0x1e                @ 02014024 1e40a0e3
    mov      r0, r4                   @ 02014028 0400a0e1
    mov      r1, sb                   @ 0201402C 0910a0e1
    bl       sub_02011590             @ 02014030 56f5ffeb
    ldrh     r2, [sp, #0x28]          @ 02014034 b822dde1
    add      r0, sp, #0               @ 02014038 00008de2
    mov      r1, #0xa                 @ 0201403C 0a10a0e3
    strh     r4, [sp]                 @ 02014040 b040cde1
    strh     r8, [sp, #2]             @ 02014044 b280cde1
    strh     r7, [sp, #4]             @ 02014048 b470cde1
    strh     r6, [sp, #6]             @ 0201404C b660cde1
    strh     r2, [sp, #8]             @ 02014050 b820cde1
    bl       sub_020116B4             @ 02014054 96f5ffeb
    cmp      r0, #0                   @ 02014058 000050e3
    moveq    r0, r5                   @ 0201405C 0500a001
    add      sp, sp, #0xc             @ 02014060 0cd08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02014064 f083bde8

@ ======================================================================
@ sub_02014068  [arm]  addr=0x02014068 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011794, sub_02011590, sub_02011608
@   - Called from 0 known site(s)
@ ======================================================================
sub_02014068:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02014068 f8402de9
    mov      r5, #2                   @ 0201406C 0250a0e3
    mov      r7, r0                   @ 02014070 0070a0e1
    mov      r6, r1                   @ 02014074 0160a0e1
    mov      r0, r5                   @ 02014078 0500a0e1
    mov      r1, #7                   @ 0201407C 0710a0e3
    mov      r2, #9                   @ 02014080 0920a0e3
    bl       sub_02011794             @ 02014084 c2f5ffeb
    cmp      r0, #0                   @ 02014088 000050e3
    popne    {r3, r4, r5, r6, r7, pc} @ 0201408C f880bd18
    mov      r4, #0x21                @ 02014090 2140a0e3
    mov      r0, r4                   @ 02014094 0400a0e1
    mov      r1, r7                   @ 02014098 0710a0e1
    bl       sub_02011590             @ 0201409C 3bf5ffeb
    mov      r0, r4                   @ 020140A0 0400a0e1
    mov      r2, r6                   @ 020140A4 0620a0e1
    mov      r1, #1                   @ 020140A8 0110a0e3
    bl       sub_02011608             @ 020140AC 55f5ffeb
    cmp      r0, #0                   @ 020140B0 000050e3
    moveq    r0, r5                   @ 020140B4 0500a001
    pop      {r3, r4, r5, r6, r7, pc} @ 020140B8 f880bde8

@ ======================================================================
@ sub_020140BC  [arm]  addr=0x020140BC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 1 known site(s)
@ ======================================================================
sub_020140BC:
    .arm
    push     {r4, lr}                 @ 020140BC 10402de9
    mov      r4, r0                   @ 020140C0 0040a0e1
    bl       os_disable_irq           @ 020140C4 8accffeb
    ldr      r1, [pc, #0x10]          @ 020140C8 10109fe5
    ldr      r1, [r1]                 @ 020140CC 001091e5
    add      r1, r1, #0x1000          @ 020140D0 011a81e2
    str      r4, [r1, #0x4e4]         @ 020140D4 e44481e5
    bl       os_restore_irq           @ 020140D8 8accffeb
    pop      {r4, pc}                 @ 020140DC 1080bde8
    .word    0x0215F9C0          @ 020140E0

@ ======================================================================
@ sub_020140E4  [arm]  addr=0x020140E4 size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: os_disable_irq, sub_020153F8, mi_cpu_copy8, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_020140E4:
    .arm
    push     {r4, r5, r6, lr}         @ 020140E4 70402de9
    mov      r6, r0                   @ 020140E8 0060a0e1
    bl       os_disable_irq           @ 020140EC 80ccffeb
    ldr      r4, [pc, #0x64]          @ 020140F0 64409fe5
    mov      r5, r0                   @ 020140F4 0050a0e1
    ldr      r0, [r4]                 @ 020140F8 000094e5
    cmp      r0, #0                   @ 020140FC 000050e3
    beq      loc_0201414C             @ 02014100 1100000a
    mov      r0, r6                   @ 02014104 0600a0e1
    bl       sub_020153F8             @ 02014108 ba0400eb
    cmp      r0, #0                   @ 0201410C 000050e3
    beq      loc_0201414C             @ 02014110 0d00000a
    ldr      r3, [r4]                 @ 02014114 003094e5
    sub      r1, r6, #1               @ 02014118 011046e2
    add      r0, r3, #0x1340          @ 0201411C 4d0d83e2
    mov      r2, #0x16                @ 02014120 1620a0e3
    mla      r0, r1, r2, r0           @ 02014124 910220e0
    add      r1, r3, #0x72            @ 02014128 721083e2
    add      r1, r1, #0x1700          @ 0201412C 171c81e2
    bl       mi_cpu_copy8             @ 02014130 f2cfffeb
    mov      r0, r5                   @ 02014134 0500a0e1
    bl       os_restore_irq           @ 02014138 72ccffeb
    ldr      r0, [r4]                 @ 0201413C 000094e5
    add      r0, r0, #0x72            @ 02014140 720080e2
    add      r0, r0, #0x1700          @ 02014144 170c80e2
    pop      {r4, r5, r6, pc}         @ 02014148 7080bde8
loc_0201414C:
    mov      r0, r5                   @ 0201414C 0500a0e1
    bl       os_restore_irq           @ 02014150 6cccffeb
    mov      r0, #0                   @ 02014154 0000a0e3
    pop      {r4, r5, r6, pc}         @ 02014158 7080bde8
    .word    0x0215F9C0          @ 0201415C

@ ======================================================================
@ sub_02014160  [arm]  addr=0x02014160 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020153F8
@   - Called from 0 known site(s)
@ ======================================================================
sub_02014160:
    .arm
    push     {r3, r4, r5, lr}         @ 02014160 38402de9
    ldr      r4, [pc, #0x40]          @ 02014164 40409fe5
    mov      r5, r0                   @ 02014168 0050a0e1
    ldr      r1, [r4]                 @ 0201416C 001094e5
    cmp      r1, #0                   @ 02014170 000051e3
    beq      loc_020141A4             @ 02014174 0a00000a
    bl       sub_020153F8             @ 02014178 9e0400eb
    cmp      r0, #0                   @ 0201417C 000050e3
    beq      loc_020141A4             @ 02014180 0700000a
    ldr      r1, [r4]                 @ 02014184 001094e5
    sub      r0, r5, #1               @ 02014188 010045e2
    add      r0, r1, r0, lsl #2       @ 0201418C 000181e0
    add      r0, r0, #0x1000          @ 02014190 010a80e2
    ldr      r0, [r0, #0x4e8]         @ 02014194 e80490e5
    cmp      r0, #7                   @ 02014198 070050e3
    moveq    r0, #1                   @ 0201419C 0100a003
    popeq    {r3, r4, r5, pc}         @ 020141A0 3880bd08
loc_020141A4:
    mov      r0, #0                   @ 020141A4 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020141A8 3880bde8
    .word    0x0215F9C0          @ 020141AC

@ ======================================================================
@ sub_020141B0  [arm]  addr=0x020141B0 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, os_restore_irq
@   - Called from 0 known site(s)
@ ======================================================================
sub_020141B0:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020141B0 f0412de9
    mov      r4, r1                   @ 020141B4 0140a0e1
    mov      r7, r0                   @ 020141B8 0070a0e1
    bl       os_disable_irq           @ 020141BC 4cccffeb
    mov      r6, r0                   @ 020141C0 0060a0e1
    cmp      r4, #3                   @ 020141C4 030054e3
    addls    pc, pc, r4, lsl #2       @ 020141C8 04f18f90
    b        loc_02014210             @ 020141CC 0f0000ea
    .word    0xEA000002          @ 020141D0
    .word    0xEA000004          @ 020141D4
    .word    0xEA000006          @ 020141D8
    .word    0xEA000008          @ 020141DC
    .word    0xE3A0500A          @ 020141E0
    .word    0xE3A04004          @ 020141E4
    .word    0xEA00000C          @ 020141E8
    .word    0xE3A0500A          @ 020141EC
    .word    0xE3A04003          @ 020141F0
    .word    0xEA000009          @ 020141F4
    .word    0xE3A0500E          @ 020141F8
    .word    0xE3A04002          @ 020141FC
    .word    0xEA000006          @ 02014200
    .word    0xE3A05007          @ 02014204
    .word    0xE3A04005          @ 02014208
    .word    0xEA000003          @ 0201420C
loc_02014210:
    mov      r0, r6                   @ 02014210 0600a0e1
    bl       os_restore_irq           @ 02014214 3bccffeb
    mov      r0, #0                   @ 02014218 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 0201421C f081bde8
    .word    0xE59F8060          @ 02014220
    .word    0xE5980000          @ 02014224
    .word    0xE3500000          @ 02014228
    .word    0x0A000011          @ 0201422C
    .word    0xE1A00007          @ 02014230
    .word    0xEB00046F          @ 02014234
    .word    0xE3500000          @ 02014238
    .word    0x0A00000D          @ 0201423C
    .word    0xE5981000          @ 02014240
    .word    0xE2472001          @ 02014244
    .word    0xE0810102          @ 02014248
    .word    0xE2800A01          @ 0201424C
    .word    0xE59004E8          @ 02014250
    .word    0xE1550000          @ 02014254
    .word    0x1A000006          @ 02014258
    .word    0xE0810082          @ 0201425C
    .word    0xE2801C17          @ 02014260
    .word    0xE1A00006          @ 02014264
    .word    0xE1C145B4          @ 02014268
    .word    0xEBFFCC25          @ 0201426C
    .word    0xE3A00001          @ 02014270
    .word    0xE8BD81F0          @ 02014274
    .word    0xE1A00006          @ 02014278
    .word    0xEBFFCC21          @ 0201427C
    .word    0xE3A00000          @ 02014280
    .word    0xE8BD81F0          @ 02014284
    .word    0x0215F9C0          @ 02014288

@ ======================================================================
@ sub_0201428C  [arm]  addr=0x0201428C size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020153F8, sub_020142D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201428C:
    .arm
    push     {r4, r5, r6, lr}         @ 0201428C 70402de9
    mov      r6, r0                   @ 02014290 0060a0e1
    mov      r5, r1                   @ 02014294 0150a0e1
    mov      r4, r2                   @ 02014298 0240a0e1
    bl       sub_020153F8             @ 0201429C 550400eb
    cmp      r0, #0                   @ 020142A0 000050e3
    beq      loc_020142C0             @ 020142A4 0500000a
    ldr      r0, [pc, #0x24]          @ 020142A8 24009fe5
    sub      r1, r6, #1               @ 020142AC 011046e2
    ldr      r0, [r0]                 @ 020142B0 000090e5
    add      r0, r0, r1, lsl #2       @ 020142B4 010180e0
    add      r0, r0, #0x1000          @ 020142B8 010a80e2
    str      r5, [r0, #0x4e8]         @ 020142BC e85480e5
loc_020142C0:
    mov      r0, r6                   @ 020142C0 0600a0e1
    mov      r1, r5                   @ 020142C4 0510a0e1
    mov      r2, r4                   @ 020142C8 0420a0e1
    bl       sub_020142D8             @ 020142CC 010000eb
    pop      {r4, r5, r6, pc}         @ 020142D0 7080bde8
    .word    0x0215F9C0          @ 020142D4

@ ======================================================================
@ sub_020142D8  [arm]  addr=0x020142D8 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020142D8:
    .arm
    push     {r3, lr}                 @ 020142D8 08402de9
    ldr      r3, [pc, #0x18]          @ 020142DC 18309fe5
    ldr      r3, [r3]                 @ 020142E0 003093e5
    add      r3, r3, #0x1000          @ 020142E4 013a83e2
    ldr      r3, [r3, #0x4e4]         @ 020142E8 e43493e5
    cmp      r3, #0                   @ 020142EC 000053e3
    popeq    {r3, pc}                 @ 020142F0 0880bd08
    blx      r3                       @ 020142F4 33ff2fe1
    pop      {r3, pc}                 @ 020142F8 0880bde8
    .word    0x0215F9C0          @ 020142FC

@ ======================================================================
@ sub_02014300  [arm]  addr=0x02014300 size=0x2B0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_02014730, sub_0201428C, mi_cpu_fill8, sub_02018D68, sub_02014C40, cache_mpu_020151CC
@   - Called from 0 known site(s)
@ ======================================================================
sub_02014300:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02014300 f8432de9
    mov      r7, r0                   @ 02014304 0070a0e1
    mov      r6, r1                   @ 02014308 0160a0e1
    cmp      r7, #0x19                @ 0201430C 190057e3
    ldr      r8, [pc, #0x460]         @ 02014310 60849fe5
    mov      r5, #0                   @ 02014314 0050a0e3
    bgt      loc_02014364             @ 02014318 110000ca
    cmp      r7, #0x19                @ 0201431C 190057e3
    bge      loc_020145A0             @ 02014320 9e0000aa
    cmp      r7, #0x11                @ 02014324 110057e3
    bgt      loc_02014358             @ 02014328 0a0000ca
    bge      sub_02014730             @ 0201432C ff0000aa
    cmp      r7, #3                   @ 02014330 030057e3
    bgt      sub_02014730             @ 02014334 fd0000ca
    cmp      r7, #0                   @ 02014338 000057e3
    blt      sub_02014730             @ 0201433C fb0000ba
    beq      loc_0201439C             @ 02014340 1500000a
    cmp      r7, #1                   @ 02014344 010057e3
    beq      loc_020143BC             @ 02014348 1b00000a
    cmp      r7, #3                   @ 0201434C 030057e3
    beq      loc_02014594             @ 02014350 8f00000a
    b        sub_02014730             @ 02014354 f50000ea
loc_02014358:
    cmp      r7, #0x15                @ 02014358 150057e3
    beq      loc_02014388             @ 0201435C 0900000a
    b        sub_02014730             @ 02014360 f20000ea
loc_02014364:
    cmp      r7, #0xff                @ 02014364 ff0057e3
    bgt      loc_0201437C             @ 02014368 030000ca
    bge      loc_02014638             @ 0201436C b10000aa
    cmp      r7, #0x1c                @ 02014370 1c0057e3
    beq      loc_020145A8             @ 02014374 8b00000a
    b        sub_02014730             @ 02014378 ec0000ea
loc_0201437C:
    cmp      r7, #0x100               @ 0201437C 010c57e3
    beq      loc_02014698             @ 02014380 c400000a
    b        sub_02014730             @ 02014384 e90000ea
loc_02014388:
    mov      r2, r6                   @ 02014388 0620a0e1
    mov      r0, r5                   @ 0201438C 0500a0e1
    mov      r1, #1                   @ 02014390 0110a0e3
loc_02014394:
    bl       sub_0201428C             @ 02014394 bcffffeb
    b        sub_02014730             @ 02014398 e40000ea
loc_0201439C:
    ldrh     r0, [r6, #0x10]          @ 0201439C b001d6e1
    cmp      r0, #0                   @ 020143A0 000050e3
    beq      sub_02014730             @ 020143A4 e100000a
    cmp      r0, #0x10                @ 020143A8 100050e3
    bhs      sub_02014730             @ 020143AC df00002a
    mov      r2, r6                   @ 020143B0 0620a0e1
    mov      r1, #2                   @ 020143B4 0210a0e3
    b        loc_02014394             @ 020143B8 f5ffffea
loc_020143BC:
    ldrh     r0, [r6, #0x10]          @ 020143BC b001d6e1
    cmp      r0, #0                   @ 020143C0 000050e3
    beq      sub_02014730             @ 020143C4 d900000a
    cmp      r0, #0x10                @ 020143C8 100050e3
    bhs      sub_02014730             @ 020143CC d700002a
    ldr      r1, [r8]                 @ 020143D0 001098e5
    sub      r0, r0, #1               @ 020143D4 010040e2
    add      r0, r1, r0, lsl #1       @ 020143D8 800081e0
    add      r0, r0, #0x1400          @ 020143DC 050b80e2
    strh     r5, [r0, #0x8a]          @ 020143E0 ba58c0e1
    ldr      r0, [r8]                 @ 020143E4 000098e5
    ldrh     r1, [r6, #0x10]          @ 020143E8 b011d6e1
    add      r0, r0, #0xa8            @ 020143EC a80080e2
    mov      r4, #4                   @ 020143F0 0440a0e3
    add      r3, r0, #0x1400          @ 020143F4 053b80e2
    sub      r0, r1, #1               @ 020143F8 010041e2
    mov      r1, r5                   @ 020143FC 0510a0e1
    mov      r2, r4                   @ 02014400 0420a0e1
    add      r0, r3, r0, lsl #2       @ 02014404 000183e0
    bl       mi_cpu_fill8             @ 02014408 deceffeb
    ldr      r1, [r8]                 @ 0201440C 001098e5
    ldrh     r0, [r6, #0x10]          @ 02014410 b001d6e1
    add      r2, r1, #0x1340          @ 02014414 4d2d81e2
    mov      sb, #0x16                @ 02014418 1690a0e3
    sub      r1, r0, #1               @ 0201441C 011040e2
    mla      r0, r1, sb, r2           @ 02014420 912920e0
    mov      r1, r5                   @ 02014424 0510a0e1
    mov      r2, sb                   @ 02014428 0920a0e1
    bl       mi_cpu_fill8             @ 0201442C d5ceffeb
    ldrh     r0, [r6, #0x10]          @ 02014430 b001d6e1
    bl       sub_02018D68             @ 02014434 4b1200eb
    ldrh     r0, [r6, #0x10]          @ 02014438 b001d6e1
    ldr      r2, [r8]                 @ 0201443C 002098e5
    sub      r1, sb, #0x17            @ 02014440 171049e2
    sub      r0, r0, #1               @ 02014444 010040e2
    add      r0, r2, r0, lsl #1       @ 02014448 800082e0
    add      r0, r0, #0x1700          @ 0201444C 170c80e2
    strh     r5, [r0, #0x54]          @ 02014450 b455c0e1
    ldrh     ip, [r6, #0x10]          @ 02014454 b0c1d6e1
    ldr      r3, [r8]                 @ 02014458 003098e5
    sub      r2, ip, #1               @ 0201445C 01204ce2
    add      r0, r3, r2               @ 02014460 020083e0
    add      r0, r0, #0x1500          @ 02014464 150c80e2
    ldrsb    r0, [r0, #0x26]          @ 02014468 d602d0e1
    cmp      r0, r1                   @ 0201446C 010050e1
    beq      loc_020144EC             @ 02014470 1d00000a
    and      r1, r0, #0xff            @ 02014474 ff1000e2
    add      r0, r4, #0x5d0           @ 02014478 5d0e84e2
    mul      r0, r1, r0               @ 0201447C 910000e0
    mov      r1, #1                   @ 02014480 0110a0e3
    add      r3, r3, r0               @ 02014484 003083e0
    add      r4, r3, #0x1d00          @ 02014488 1d4c83e2
    mvn      r3, r1, lsl ip           @ 0201448C 113ce0e1
    ldrh     sb, [r4, #0x4e]          @ 02014490 be94d4e1
    lsl      r3, r3, #0x10            @ 02014494 0338a0e1
    lsl      ip, r1, ip               @ 02014498 11cca0e1
    and      sb, sb, r3, lsr #16      @ 0201449C 239809e0
    strh     sb, [r4, #0x4e]          @ 020144A0 be94c4e1
    ldr      sb, [r8]                 @ 020144A4 009098e5
    lsl      r4, ip, #0x10            @ 020144A8 0c48a0e1
    add      sb, sb, r0               @ 020144AC 009089e0
    add      sb, sb, #0x1d00          @ 020144B0 1d9c89e2
    ldrh     lr, [sb, #0x50]          @ 020144B4 b0e5d9e1
    sub      ip, r1, #2               @ 020144B8 02c041e2
    orr      r1, lr, r4, lsr #16      @ 020144BC 24188ee1
    strh     r1, [sb, #0x50]          @ 020144C0 b015c9e1
    ldr      r1, [r8]                 @ 020144C4 001098e5
    add      r1, r1, r2               @ 020144C8 021081e0
    add      r1, r1, #0x1000          @ 020144CC 011a81e2
    strb     ip, [r1, #0x526]         @ 020144D0 26c5c1e5
    ldr      r1, [r8]                 @ 020144D4 001098e5
    add      r0, r1, r0               @ 020144D8 000081e0
    add      r0, r0, #0x1d00          @ 020144DC 1d0c80e2
    ldrh     r1, [r0, #0x4c]          @ 020144E0 bc14d0e1
    and      r1, r1, r3, lsr #16      @ 020144E4 231801e0
    strh     r1, [r0, #0x4c]          @ 020144E8 bc14c0e1
loc_020144EC:
    ldr      r4, [pc, #0x284]         @ 020144EC 84429fe5
    ldrh     r2, [r6, #0x10]          @ 020144F0 b021d6e1
    ldr      r3, [r4]                 @ 020144F4 003094e5
    mov      r0, #1                   @ 020144F8 0100a0e3
    add      r1, r3, #0x1500          @ 020144FC 151c83e2
    ldrh     r1, [r1, #0x36]          @ 02014500 b613d1e1
    tst      r1, r0, lsl r2           @ 02014504 100211e1
    beq      loc_0201453C             @ 02014508 0b00000a
    add      r1, r3, #0x1000          @ 0201450C 011a83e2
    ldrb     r2, [r1, #0x535]         @ 02014510 3525d1e5
    sub      r2, r2, #1               @ 02014514 012042e2
    strb     r2, [r1, #0x535]         @ 02014518 3525c1e5
    ldr      r1, [r4]                 @ 0201451C 001094e5
    ldrh     r2, [r6, #0x10]          @ 02014520 b021d6e1
    add      r1, r1, #0x1500          @ 02014524 151c81e2
    ldrh     r3, [r1, #0x36]          @ 02014528 b633d1e1
    mvn      r0, r0, lsl r2           @ 0201452C 1002e0e1
    lsl      r0, r0, #0x10            @ 02014530 0008a0e1
    and      r0, r3, r0, lsr #16      @ 02014534 200803e0
    strh     r0, [r1, #0x36]          @ 02014538 b603c1e1
loc_0201453C:
    ldrh     r0, [r6, #0x10]          @ 0201453C b001d6e1
    ldr      r2, [r4]                 @ 02014540 002094e5
    sub      r1, r0, #1               @ 02014544 011040e2
    add      r1, r2, r1, lsl #2       @ 02014548 011182e0
    add      r1, r1, #0x1000          @ 0201454C 011a81e2
    ldr      r1, [r1, #0x4e8]         @ 02014550 e81491e5
    cmp      r1, #8                   @ 02014554 080051e3
    bne      loc_02014568             @ 02014558 0200001a
    mov      r1, #9                   @ 0201455C 0910a0e3
    mov      r2, #0                   @ 02014560 0020a0e3
    bl       sub_0201428C             @ 02014564 48ffffeb
loc_02014568:
    ldrh     r0, [r6, #0x10]          @ 02014568 b001d6e1
    mov      r2, r6                   @ 0201456C 0620a0e1
    mov      r1, #3                   @ 02014570 0310a0e3
    bl       sub_0201428C             @ 02014574 44ffffeb
    ldrh     r0, [r6, #0x10]          @ 02014578 b001d6e1
    ldr      r1, [r4]                 @ 0201457C 001094e5
    sub      r0, r0, #1               @ 02014580 010040e2
    add      r0, r1, r0, lsl #2       @ 02014584 000181e0
    add      r0, r0, #0x1000          @ 02014588 010a80e2
    str      r5, [r0, #0x4e8]         @ 0201458C e85480e5
    b        sub_02014730             @ 02014590 660000ea
loc_02014594:
    mov      r0, r6                   @ 02014594 0600a0e1
    bl       sub_02014C40             @ 02014598 a80100eb
    b        sub_02014730             @ 0201459C 630000ea
loc_020145A0:
    bl       cache_mpu_020151CC       @ 020145A0 090300eb
    b        sub_02014730             @ 020145A4 610000ea
loc_020145A8:
    ldr      r4, [pc, #0x1cc]         @ 020145A8 cc419fe5
    mov      r6, r5                   @ 020145AC 0560a0e1

@ ======================================================================
@ sub_020145B0  [arm]  addr=0x020145B0 size=0x180  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020163B4, sub_020145B0, sub_020187A4, sub_020187B8, sub_020187CC, memcpy_020164E0, sub_02015414
@   - Called from 1 known site(s)
@ ======================================================================
sub_020145B0:
    .arm
    mul      sb, r6, r4               @ 020145B0 960409e0
    ldr      r1, [r8]                 @ 020145B4 001098e5
    add      r2, r1, sb               @ 020145B8 092081e0
    add      r0, r2, #0x1000          @ 020145BC 010a82e2
    ldrb     r0, [r0, #0xd52]         @ 020145C0 520dd0e5
    cmp      r0, #0                   @ 020145C4 000050e3
    addne    r2, r2, #0x1d00          @ 020145C8 1d2c8212
    ldrhne   r3, [r2, #0x50]          @ 020145CC b035d211
    cmpne    r3, #0                   @ 020145D0 00005313
    beq      loc_02014600             @ 020145D4 0900000a
    add      r0, r1, #0x6c            @ 020145D8 6c0081e2
    add      r0, r0, #0x1800          @ 020145DC 060b80e2
    ldrh     r2, [r2, #0x4e]          @ 020145E0 be24d2e1
    add      r0, r0, sb               @ 020145E4 090080e0
    add      r1, r1, #0x1340          @ 020145E8 4d1d81e2
    bl       sub_020163B4             @ 020145EC 700700eb
    ldr      r0, [r8]                 @ 020145F0 000098e5
    add      r0, r0, sb               @ 020145F4 090080e0
    add      r0, r0, #0x1d00          @ 020145F8 1d0c80e2
    strh     r5, [r0, #0x50]          @ 020145FC b055c0e1
loc_02014600:
    add      r0, r6, #1               @ 02014600 010086e2
    and      r6, r0, #0xff            @ 02014604 ff6000e2
    cmp      r6, #0x10                @ 02014608 100056e3
    blo      sub_020145B0             @ 0201460C e7ffff3a
    bl       sub_020187A4             @ 02014610 631000eb
    mov      r5, r0                   @ 02014614 0050a0e1
    bl       sub_020187B8             @ 02014618 661000eb
    mov      r4, r0                   @ 0201461C 0040a0e1
    bl       sub_020187CC             @ 02014620 691000eb
    mov      r2, r0                   @ 02014624 0020a0e1
    mov      r0, r5                   @ 02014628 0500a0e1
    mov      r1, r4                   @ 0201462C 0410a0e1
    bl       memcpy_020164E0          @ 02014630 aa0700eb
    b        sub_02014730             @ 02014634 3d0000ea
loc_02014638:
    ldrh     r0, [r6, #2]             @ 02014638 b200d6e1
    cmp      r0, #0xf                 @ 0201463C 0f0050e3
    addls    pc, pc, r0, lsl #2       @ 02014640 00f18f90
    b        loc_02014694             @ 02014644 120000ea
    .word    0xEA000011          @ 02014648
    .word    0xEA00000D          @ 0201464C
    .word    0xEA00000F          @ 02014650
    .word    0xEA00000E          @ 02014654
    .word    0xEA00000A          @ 02014658
    .word    0xEA000009          @ 0201465C
    .word    0xEA000008          @ 02014660
    .word    0xEA00000A          @ 02014664
    .word    0xEA000006          @ 02014668
    .word    0xEA000005          @ 0201466C
    .word    0xEA000007          @ 02014670
    .word    0xEA000006          @ 02014674
    .word    0xEA000005          @ 02014678
    .word    0xEA000004          @ 0201467C
    .word    0xEA000003          @ 02014680
    .word    0xEA000002          @ 02014684
    .word    0xE1A00005          @ 02014688
    .word    0xE3A01009          @ 0201468C
    .word    0xEA000025          @ 02014690
loc_02014694:
    b        loc_02014724             @ 02014694 220000ea
loc_02014698:
    ldrh     r0, [r6]                 @ 02014698 b000d6e1
    cmp      r0, #0x1d                @ 0201469C 1d0050e3
    addls    pc, pc, r0, lsl #2       @ 020146A0 00f18f90
    b        loc_02014724             @ 020146A4 1e0000ea
    .word    0xEA00001C          @ 020146A8
    .word    0xEA00001C          @ 020146AC
    .word    0xEA00001B          @ 020146B0
    .word    0xEA00001A          @ 020146B4
    .word    0xEA000019          @ 020146B8
    .word    0xEA000018          @ 020146BC
    .word    0xEA000017          @ 020146C0
    .word    0xEA000015          @ 020146C4
    .word    0xEA000014          @ 020146C8
    .word    0xEA000014          @ 020146CC
    .word    0xEA000013          @ 020146D0
    .word    0xEA000012          @ 020146D4
    .word    0xEA000011          @ 020146D8
    .word    0xEA00000F          @ 020146DC
    .word    0xEA00000E          @ 020146E0
    .word    0xEA00000D          @ 020146E4
    .word    0xEA00000D          @ 020146E8
    .word    0xEA00000B          @ 020146EC
    .word    0xEA00000A          @ 020146F0
    .word    0xEA00000A          @ 020146F4
    .word    0xEA000009          @ 020146F8
    .word    0xEA000007          @ 020146FC
    .word    0xEA000007          @ 02014700
    .word    0xEA000006          @ 02014704
    .word    0xEA000005          @ 02014708
    .word    0xEA000003          @ 0201470C
    .word    0xEA000003          @ 02014710
    .word    0xEA000002          @ 02014714
    .word    0xEA000001          @ 02014718
    .word    0xEAFFFFFF          @ 0201471C
    .word    0xEAFFFFD8          @ 02014720
loc_02014724:
    mov      r0, #0                   @ 02014724 0000a0e3
    mov      r1, #8                   @ 02014728 0810a0e3
    bl       sub_02015414             @ 0201472C 380300eb

@ ======================================================================
@ sub_02014730  [arm]  addr=0x02014730 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02007EF0
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014730:
    .arm
    ldr      r4, [pc, #0x40]          @ 02014730 40409fe5
    mov      r5, #0                   @ 02014734 0050a0e3
    cmp      r7, #0x11                @ 02014738 110057e3
    popne    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0201473C f883bd18
    ldr      r1, [r4]                 @ 02014740 001094e5
    mov      r2, #0x7d00              @ 02014744 7d2ca0e3
    add      r0, r1, #0x1000          @ 02014748 010a81e2
    ldr      r6, [r0, #0x4e4]         @ 0201474C e46490e5
    mov      r0, r5                   @ 02014750 0500a0e1
    bl       sub_02007EF0             @ 02014754 e5cdffeb
    str      r5, [r4]                 @ 02014758 005084e5
    cmp      r6, #0                   @ 0201475C 000056e3
    popeq    {r3, r4, r5, r6, r7, r8, sb, pc} @ 02014760 f883bd08
    mov      r0, r5                   @ 02014764 0500a0e1
    mov      r2, r5                   @ 02014768 0520a0e1
    mov      r1, #0xc                 @ 0201476C 0c10a0e3
    blx      r6                       @ 02014770 36ff2fe1
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02014774 f883bde8
    .word    0x0215F9C0          @ 02014778
    .word    0x000005D4          @ 0201477C

@ ======================================================================
@ sub_02014780  [arm]  addr=0x02014780 size=0x4C0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02018E20
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014780:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02014780 f04f2de9
    sub      sp, sp, #0x34            @ 02014784 34d04de2
    ldr      sb, [pc, #0x4a4]         @ 02014788 a4949fe5
    movs     r6, r1                   @ 0201478C 0160b0e1
    ldr      r7, [pc, #0x4a0]         @ 02014790 a0749fe5
    addeq    sp, sp, #0x34            @ 02014794 34d08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02014798 f08fbd08
    cmp      r6, #0xf                 @ 0201479C 0f0056e3
    addhi    sp, sp, #0x34            @ 020147A0 34d08d82
    pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020147A4 f08fbd88
    add      r1, sp, #0x20            @ 020147A8 20108de2
    mov      r2, r6                   @ 020147AC 0620a0e1
    add      r0, r0, #0xa             @ 020147B0 0a0080e2
    bl       sub_02018E20             @ 020147B4 991100eb
    ldrb     r8, [sp, #0x20]          @ 020147B8 2080dde5
    ldr      r1, [sb]                 @ 020147BC 001099e5
    sub      r3, r6, #1               @ 020147C0 013046e2
    add      r2, r1, r3, lsl #2       @ 020147C4 032181e0
    add      r2, r2, #0x1000          @ 020147C8 012a82e2
    ldr      r4, [r2, #0x4e8]         @ 020147CC e84492e5
    mov      r5, r0                   @ 020147D0 0050a0e1
    cmp      r8, #0xb                 @ 020147D4 0b0058e3
    addls    pc, pc, r8, lsl #2       @ 020147D8 08f18f90
    b        loc_02014C2C             @ 020147DC 120100ea
    .word    0xEA000111          @ 020147E0
    .word    0xEA000110          @ 020147E4
    .word    0xEA00010F          @ 020147E8
    .word    0xEA00010E          @ 020147EC
    .word    0xEA00010D          @ 020147F0
    .word    0xEA00010C          @ 020147F4
    .word    0xEA00010B          @ 020147F8
    .word    0xEA000003          @ 020147FC
    .word    0xEA0000A2          @ 02014800
    .word    0xEA0000CB          @ 02014804
    .word    0xEA0000E4          @ 02014808
    .word    0xEA000106          @ 0201480C
    .word    0xE3550000          @ 02014810
    .word    0xE3A0A001          @ 02014814
    .word    0xE1A08009          @ 02014818
    .word    0x028DD034          @ 0201481C
    .word    0x08BD8FF0          @ 02014820
    .word    0xE3540002          @ 02014824
    .word    0x1A000022          @ 02014828
    .word    0xE28D1000          @ 0201482C
    .word    0xE3A0201D          @ 02014830
    .word    0xEBFFCE31          @ 02014834
    .word    0xE5991000          @ 02014838
    .word    0xE2460001          @ 0201483C
    .word    0xE0811100          @ 02014840
    .word    0xE59D2000          @ 02014844
    .word    0xE2811A01          @ 02014848
    .word    0xE58124A8          @ 0201484C
    .word    0xE5991000          @ 02014850
    .word    0xE1DD21BA          @ 02014854
    .word    0xE0811080          @ 02014858
    .word    0xE2811B05          @ 0201485C
    .word    0xE1C128BA          @ 02014860
    .word    0xE5991000          @ 02014864
    .word    0xE3A0B016          @ 02014868
    .word    0xE2811D4D          @ 0201486C
    .word    0xE0211B90          @ 02014870
    .word    0xE28D0004          @ 02014874
    .word    0xE1A0200B          @ 02014878
    .word    0xEBFFCE1F          @ 0201487C
    .word    0xE5990000          @ 02014880
    .word    0xE2463001          @ 02014884
    .word    0xE2801D4D          @ 02014888
    .word    0xE0000B93          @ 0201488C
    .word    0xE7D19000          @ 02014890
    .word    0xE20630FF          @ 02014894
    .word    0xE1A03E03          @ 02014898
    .word    0xE3C990F0          @ 0201489C
    .word    0xE1893C23          @ 020148A0
    .word    0xE7C13000          @ 020148A4
    .word    0xE28D2004          @ 020148A8
    .word    0xE1A00006          @ 020148AC
    .word    0xE3A0100A          @ 020148B0
    .word    0xEBFFFE74          @ 020148B4
    .word    0xE354000A          @ 020148B8
    .word    0x128DD034          @ 020148BC
    .word    0x18BD8FF0          @ 020148C0
    .word    0xE5D5501C          @ 020148C4
    .word    0xE3A01000          @ 020148C8
    .word    0xE3550010          @ 020148CC
    .word    0x2A00000D          @ 020148D0
    .word    0xE5984000          @ 020148D4
    .word    0xE0204795          @ 020148D8
    .word    0xE2802A01          @ 020148DC
    .word    0xE5D23D52          @ 020148E0
    .word    0xE3530000          @ 020148E4
    .word    0x0A000007          @ 020148E8
    .word    0xE2463001          @ 020148EC
    .word    0xE0844103          @ 020148F0
    .word    0xE5923D40          @ 020148F4
    .word    0xE2842A01          @ 020148F8
    .word    0xE59244A8          @ 020148FC
    .word    0xE5932014          @ 02014900
    .word    0xE1540002          @ 02014904
    .word    0x0A000006          @ 02014908
    .word    0xE5981000          @ 0201490C
    .word    0xE2460001          @ 02014910
    .word    0xE0810080          @ 02014914
    .word    0xE2800C17          @ 02014918
    .word    0xE3A01004          @ 0201491C
    .word    0xE1C015B4          @ 02014920
    .word    0xEA00001B          @ 02014924
    .word    0xE1A03001          @ 02014928
    .word    0xE2800C1D          @ 0201492C
    .word    0xEA000005          @ 02014930
    .word    0xE1D024BE          @ 02014934
    .word    0xE112031A          @ 02014938
    .word    0x12811001          @ 0201493C
    .word    0xE2832001          @ 02014940
    .word    0x120110FF          @ 02014944
    .word    0xE20230FF          @ 02014948
    .word    0xE3530010          @ 0201494C
    .word    0x3AFFFFF7          @ 02014950
    .word    0xE5982000          @ 02014954
    .word    0xE0202795          @ 02014958
    .word    0xE2800A01          @ 0201495C
    .word    0xE5900D40          @ 02014960
    .word    0xE5D00018          @ 02014964
    .word    0xE1510000          @ 02014968
    .word    0x3A000009          @ 0201496C
    .word    0xE2460001          @ 02014970
    .word    0xE0821080          @ 02014974
    .word    0xE2813C17          @ 02014978
    .word    0xE3A02000          @ 0201497C
    .word    0xE1A00006          @ 02014980
    .word    0xE3A0100B          @ 02014984
    .word    0xE1C325B4          @ 02014988
    .word    0xEBFFFE3E          @ 0201498C
    .word    0xE28DD034          @ 02014990
    .word    0xE8BD8FF0          @ 02014994
    .word    0xE5989000          @ 02014998
    .word    0xE2464001          @ 0201499C
    .word    0xE0890084          @ 020149A0
    .word    0xE2803C17          @ 020149A4
    .word    0xE1D305B4          @ 020149A8
    .word    0xE3A01001          @ 020149AC
    .word    0xE3500003          @ 020149B0
    .word    0x0A000003          @ 020149B4
    .word    0xE3500004          @ 020149B8
    .word    0x0A00002C          @ 020149BC
    .word    0xE28DD034          @ 020149C0
    .word    0xE8BD8FF0          @ 020149C4
    .word    0xE2890C15          @ 020149C8
    .word    0xE1D003B6          @ 020149CC
    .word    0xE1A02611          @ 020149D0
    .word    0xE1100611          @ 020149D4
    .word    0x128DD034          @ 020149D8
    .word    0x18BD8FF0          @ 020149DC
    .word    0xE2890A01          @ 020149E0
    .word    0xE5D01535          @ 020149E4
    .word    0xE1A09802          @ 020149E8
    .word    0xE0030795          @ 020149EC
    .word    0xE2811001          @ 020149F0
    .word    0xE5C01535          @ 020149F4
    .word    0xE5980000          @ 020149F8
    .word    0xE3A02000          @ 020149FC
    .word    0xE2801C15          @ 02014A00
    .word    0xE1D173B6          @ 02014A04
    .word    0xE1A00006          @ 02014A08
    .word    0xE1876829          @ 02014A0C
    .word    0xE1C163B6          @ 02014A10
    .word    0xE5986000          @ 02014A14
    .word    0xE3A01005          @ 02014A18
    .word    0xE0866004          @ 02014A1C
    .word    0xE2866A01          @ 02014A20
    .word    0xE5C65526          @ 02014A24
    .word    0xE5985000          @ 02014A28
    .word    0xE285504E          @ 02014A2C
    .word    0xE2856C1D          @ 02014A30
    .word    0xE19650B3          @ 02014A34
    .word    0xE1855829          @ 02014A38
    .word    0xE18650B3          @ 02014A3C
    .word    0xE5985000          @ 02014A40
    .word    0xE2855ED5          @ 02014A44
    .word    0xE2856A01          @ 02014A48
    .word    0xE19650B3          @ 02014A4C
    .word    0xE1855829          @ 02014A50
    .word    0xE18650B3          @ 02014A54
    .word    0xE5983000          @ 02014A58
    .word    0xE0833084          @ 02014A5C
    .word    0xE2833C17          @ 02014A60
    .word    0xE1C325B4          @ 02014A64
    .word    0xEBFFFE07          @ 02014A68
    .word    0xE28DD034          @ 02014A6C
    .word    0xE8BD8FF0          @ 02014A70
    .word    0xE3A02000          @ 02014A74
    .word    0xE1A00006          @ 02014A78
    .word    0xE3A01004          @ 02014A7C
    .word    0xE1C325B4          @ 02014A80
    .word    0xEBFFFE00          @ 02014A84
    .word    0xE28DD034          @ 02014A88
    .word    0xE8BD8FF0          @ 02014A8C
    .word    0xE3540005          @ 02014A90
    .word    0xE3A05001          @ 02014A94
    .word    0xE1A02007          @ 02014A98
    .word    0x1A000005          @ 02014A9C
    .word    0xE1A00006          @ 02014AA0
    .word    0xE3A0100E          @ 02014AA4
    .word    0xE3A02000          @ 02014AA8
    .word    0xEBFFFDF6          @ 02014AAC
    .word    0xE28DD034          @ 02014AB0
    .word    0xE8BD8FF0          @ 02014AB4
    .word    0xE354000E          @ 02014AB8
    .word    0x00810083          @ 02014ABC
    .word    0x02800C17          @ 02014AC0
    .word    0x01D005B4          @ 02014AC4
    .word    0x03500002          @ 02014AC8
    .word    0x128DD034          @ 02014ACC
    .word    0x18BD8FF0          @ 02014AD0
    .word    0xE0810003          @ 02014AD4
    .word    0xE2800A01          @ 02014AD8
    .word    0xE5D07526          @ 02014ADC
    .word    0xE2810F53          @ 02014AE0
    .word    0xE0040297          @ 02014AE4
    .word    0xE2807B07          @ 02014AE8
    .word    0xE1A00615          @ 02014AEC
    .word    0xE19710B4          @ 02014AF0
    .word    0xE1A00800          @ 02014AF4
    .word    0xE3A02000          @ 02014AF8
    .word    0xE1810820          @ 02014AFC
    .word    0xE18700B4          @ 02014B00
    .word    0xE5991000          @ 02014B04
    .word    0xE1A00006          @ 02014B08
    .word    0xE0811004          @ 02014B0C
    .word    0xE2811C1D          @ 02014B10
    .word    0xE1C124B8          @ 02014B14
    .word    0xE5994000          @ 02014B18
    .word    0xE3A01006          @ 02014B1C
    .word    0xE0843083          @ 02014B20
    .word    0xE2833C17          @ 02014B24
    .word    0xE1C325B4          @ 02014B28
    .word    0xEBFFFDD6          @ 02014B2C
    .word    0xE28DD034          @ 02014B30
    .word    0xE8BD8FF0          @ 02014B34
    .word    0xE3540006          @ 02014B38
    .word    0xE3A04001          @ 02014B3C
    .word    0xE1A06007          @ 02014B40
    .word    0x128DD034          @ 02014B44
    .word    0x18BD8FF0          @ 02014B48
    .word    0xE0810003          @ 02014B4C
    .word    0xE2800A01          @ 02014B50
    .word    0xE5D05526          @ 02014B54
    .word    0xE35500FF          @ 02014B58
    .word    0x028DD034          @ 02014B5C
    .word    0x08BD8FF0          @ 02014B60
    .word    0xE0201695          @ 02014B64
    .word    0xE2800C1D          @ 02014B68
    .word    0xE1D004BA          @ 02014B6C
    .word    0xE1DD12B2          @ 02014B70
    .word    0xEB00021A          @ 02014B74
    .word    0xE5991000          @ 02014B78
    .word    0xE59F20B8          @ 02014B7C
    .word    0xE0211695          @ 02014B80
    .word    0xE2811C1D          @ 02014B84
    .word    0xE1C104BA          @ 02014B88
    .word    0xE5920000          @ 02014B8C
    .word    0xE28DD034          @ 02014B90
    .word    0xE1800514          @ 02014B94
    .word    0xE5820000          @ 02014B98
    .word    0xE8BD8FF0          @ 02014B9C
    .word    0xE3540006          @ 02014BA0
    .word    0xE3A02001          @ 02014BA4
    .word    0x1A000013          @ 02014BA8
    .word    0xE0810003          @ 02014BAC
    .word    0xE2800A01          @ 02014BB0
    .word    0xE5D00526          @ 02014BB4
    .word    0xE35000FF          @ 02014BB8
    .word    0x028DD034          @ 02014BBC
    .word    0x08BD8FF0          @ 02014BC0
    .word    0xE0040790          @ 02014BC4
    .word    0xE2810F53          @ 02014BC8
    .word    0xE2805B07          @ 02014BCC
    .word    0xE1E00612          @ 02014BD0
    .word    0xE1A01800          @ 02014BD4
    .word    0xE19520B4          @ 02014BD8
    .word    0xE1A00006          @ 02014BDC
    .word    0xE0023821          @ 02014BE0
    .word    0xE3A01007          @ 02014BE4
    .word    0xE3A02000          @ 02014BE8
    .word    0xE18530B4          @ 02014BEC
    .word    0xEBFFFDA5          @ 02014BF0
    .word    0xE28DD034          @ 02014BF4
    .word    0xE8BD8FF0          @ 02014BF8
    .word    0xE3540007          @ 02014BFC
    .word    0x00810083          @ 02014C00
    .word    0x02803C17          @ 02014C04
    .word    0x01D305B4          @ 02014C08
    .word    0x03500005          @ 02014C0C
    .word    0x128DD034          @ 02014C10
    .word    0x18BD8FF0          @ 02014C14
    .word    0xE3A02000          @ 02014C18
    .word    0xE1A00006          @ 02014C1C
    .word    0xE3A01008          @ 02014C20
    .word    0xE1C325B4          @ 02014C24
    .word    0xEBFFFD97          @ 02014C28
loc_02014C2C:
    add      sp, sp, #0x34            @ 02014C2C 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02014C30 f08fbde8
    .word    0x0215F9C0          @ 02014C34
    .word    0x000005D4          @ 02014C38
    .word    0x0215F900          @ 02014C3C

@ ======================================================================
@ sub_02014C40  [arm]  addr=0x02014C40 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014C40:
    .arm
    push     {r4, r5, r6, lr}         @ 02014C40 70402de9
    mov      ip, #0                   @ 02014C44 00c0a0e3
    ldr      r2, [pc, #0x8c]          @ 02014C48 8c209fe5
    ldr      r1, [pc, #0x8c]          @ 02014C4C 8c109fe5
    mov      r4, r0                   @ 02014C50 0040a0e1
    mov      r3, ip                   @ 02014C54 0c30a0e1

@ ======================================================================
@ sub_02014C58  [arm]  addr=0x02014C58 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02014C58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014C58:
    .arm
    ldr      r0, [r2]                 @ 02014C58 000092e5
    mla      r5, ip, r1, r0           @ 02014C5C 9c0125e0
    add      r0, r5, #0x1000          @ 02014C60 010a85e2
    ldrb     r0, [r0, #0xd52]         @ 02014C64 520dd0e5
    cmp      r0, #0                   @ 02014C68 000050e3
    addne    r0, r5, #0x1d00          @ 02014C6C 1d0c8512
    strhne   r3, [r0, #0x4a]          @ 02014C70 ba34c011
    add      r0, ip, #1               @ 02014C74 01008ce2
    lsl      r0, r0, #0x10            @ 02014C78 0008a0e1
    lsr      ip, r0, #0x10            @ 02014C7C 20c8a0e1
    cmp      ip, #0x10                @ 02014C80 10005ce3
    blo      sub_02014C58             @ 02014C84 f3ffff3a
    ldr      r0, [pc, #0x54]          @ 02014C88 54009fe5
    mov      r1, #0                   @ 02014C8C 0010a0e3
    ldr      r5, [pc, #0x50]          @ 02014C90 50509fe5
    str      r1, [r0]                 @ 02014C94 001080e5
    mov      r6, #1                   @ 02014C98 0160a0e3

@ ======================================================================
@ sub_02014C9C  [arm]  addr=0x02014C9C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02011FB0, sub_02014780, sub_02014C9C
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014C9C:
    .arm
    mov      r0, r4                   @ 02014C9C 0400a0e1
    mov      r1, r6                   @ 02014CA0 0610a0e1
    bl       sub_02011FB0             @ 02014CA4 c1f4ffeb
    cmp      r0, #0                   @ 02014CA8 000050e3
    ldrhne   r1, [r0]                 @ 02014CAC b010d011
    cmpne    r1, r5                   @ 02014CB0 05005111
    cmpne    r1, #0                   @ 02014CB4 00005113
    beq      loc_02014CC4             @ 02014CB8 0100000a
    mov      r1, r6                   @ 02014CBC 0610a0e1
    bl       sub_02014780             @ 02014CC0 aefeffeb
loc_02014CC4:
    add      r0, r6, #1               @ 02014CC4 010086e2
    lsl      r0, r0, #0x10            @ 02014CC8 0008a0e1
    lsr      r6, r0, #0x10            @ 02014CCC 2068a0e1
    cmp      r6, #0xf                 @ 02014CD0 0f0056e3
    bls      sub_02014C9C             @ 02014CD4 f0ffff9a
    pop      {r4, r5, r6, pc}         @ 02014CD8 7080bde8
    .word    0x0215F9C0          @ 02014CDC
    .word    0x000005D4          @ 02014CE0
    .word    0x0215F900          @ 02014CE4
    .word    0x0000FFFF          @ 02014CE8

@ ======================================================================
@ cache_mpu_02014CEC  [arm]  addr=0x02014CEC size=0x3C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02018DA8, cache_mpu_02016198
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02014CEC:
    .arm
    push     {r3, r4, r5, lr}         @ 02014CEC 38402de9
    sub      sp, sp, #8               @ 02014CF0 08d04de2
    ldr      r4, [pc, #0x28]          @ 02014CF4 28409fe5
    mov      r5, r1                   @ 02014CF8 0150a0e1
    ldr      r1, [r4]                 @ 02014CFC 001094e5
    strb     r0, [sp]                 @ 02014D00 0000cde5
    add      r0, sp, #0               @ 02014D04 00008de2
    bl       sub_02018DA8             @ 02014D08 261000eb
    ldr      r2, [r4]                 @ 02014D0C 002094e5
    mov      r1, r5                   @ 02014D10 0510a0e1
    mov      r0, #6                   @ 02014D14 0600a0e3
    bl       cache_mpu_02016198       @ 02014D18 1e0500eb
    add      sp, sp, #8               @ 02014D1C 08d08de2
    pop      {r3, r4, r5, pc}         @ 02014D20 3880bde8
    .word    0x0215F9C0          @ 02014D24

@ ======================================================================
@ sub_02014D28  [arm]  addr=0x02014D28 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014D28:
    .arm
    push     {r4, r5, r6, lr}         @ 02014D28 70402de9
    sub      sp, sp, #0x18            @ 02014D2C 18d04de2
    add      r4, sp, #6               @ 02014D30 06408de2
    mov      r6, #0                   @ 02014D34 0060a0e3
    mov      r0, r4                   @ 02014D38 0400a0e1
    mov      r1, r6                   @ 02014D3C 0610a0e1
    mov      r2, #0x10                @ 02014D40 1020a0e3
    mvn      r5, #0                   @ 02014D44 0050e0e3
    bl       mi_cpu_fill8             @ 02014D48 8eccffeb
    ldr      r1, [pc, #0x158]         @ 02014D4C 58119fe5
    mov      r0, #1                   @ 02014D50 0100a0e3
    ldr      r1, [r1]                 @ 02014D54 001091e5

@ ======================================================================
@ sub_02014D58  [arm]  addr=0x02014D58 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02014D58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014D58:
    .arm
    add      r2, r1, r0, lsl #2       @ 02014D58 002181e0
    add      r2, r2, #0x1000          @ 02014D5C 012a82e2
    ldr      r2, [r2, #0x4e4]         @ 02014D60 e42492e5
    cmp      r2, #5                   @ 02014D64 050052e3
    bne      loc_02014D84             @ 02014D68 0500001a
    add      r2, r1, r0               @ 02014D6C 002081e0
    add      r2, r2, #0x1500          @ 02014D70 152c82e2
    ldrsb    r3, [r2, #0x25]          @ 02014D74 d532d2e1
    ldrb     r2, [r4, r3]             @ 02014D78 0320d4e7
    add      r2, r2, #1               @ 02014D7C 012082e2
    strb     r2, [r4, r3]             @ 02014D80 0320c4e7
loc_02014D84:
    add      r0, r0, #1               @ 02014D84 010080e2
    lsl      r0, r0, #0x10            @ 02014D88 0008a0e1
    lsr      r0, r0, #0x10            @ 02014D8C 2008a0e1
    cmp      r0, #0xf                 @ 02014D90 0f0050e3
    bls      sub_02014D58             @ 02014D94 efffff9a
    ldr      r2, [pc, #0x110]         @ 02014D98 10219fe5 | ptr 0x02146198
    ldr      r4, [pc, #0x110]         @ 02014D9C 10419fe5
    ldrb     r3, [r2]                 @ 02014DA0 0030d2e5
    mov      r0, #0                   @ 02014DA4 0000a0e3
    add      ip, sp, #6               @ 02014DA8 06c08de2

@ ======================================================================
@ sub_02014DAC  [arm]  addr=0x02014DAC size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02014DAC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014DAC:
    .arm
    add      r2, r3, #1               @ 02014DAC 012083e2
    lsr      r3, r2, #0x1f            @ 02014DB0 a23fa0e1
    rsb      r2, r3, r2, lsl #28      @ 02014DB4 022e63e0
    add      r2, r3, r2, ror #28      @ 02014DB8 622e83e0
    and      r3, r2, #0xff            @ 02014DBC ff3002e2
    mla      r2, r3, r4, r1           @ 02014DC0 931422e0
    add      r2, r2, #0x1000          @ 02014DC4 012a82e2
    ldrb     r2, [r2, #0xd52]         @ 02014DC8 522dd2e5
    cmp      r2, #0                   @ 02014DCC 000052e3
    ldrbne   r2, [ip, r3]             @ 02014DD0 0320dc17
    cmpne    r2, #0                   @ 02014DD4 00005213
    lslne    r0, r3, #0x18            @ 02014DD8 030ca011
    asrne    r5, r0, #0x18            @ 02014DDC 405ca011
    bne      loc_02014DF4             @ 02014DE0 0300001a
    add      r0, r0, #1               @ 02014DE4 010080e2
    and      r0, r0, #0xff            @ 02014DE8 ff0000e2
    cmp      r0, #0x10                @ 02014DEC 100050e3
    blo      sub_02014DAC             @ 02014DF0 edffff3a
loc_02014DF4:
    cmn      r5, #1                   @ 02014DF4 010075e3
    addeq    sp, sp, #0x18            @ 02014DF8 18d08d02
    moveq    r0, #0x15                @ 02014DFC 1500a003
    popeq    {r4, r5, r6, pc}         @ 02014E00 7080bd08
    ldr      r2, [pc, #0xa4]          @ 02014E04 a4209fe5 | ptr 0x02146198
    mov      r0, #1                   @ 02014E08 0100a0e3
    strb     r5, [r2]                 @ 02014E0C 0050c2e5
    mov      r3, r0                   @ 02014E10 0030a0e1

@ ======================================================================
@ cache_mpu_02014E14  [arm]  addr=0x02014E14 size=0xA4  category=cache_mpu (inferred)
@   - Uses multiply instructions
@   - Calls: cache_mpu_02014E14, sub_02018DA8, mi_cpu_copy8, cache_mpu_02016198
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02014E14:
    .arm
    add      r2, r1, r0, lsl #2       @ 02014E14 002181e0
    add      r2, r2, #0x1000          @ 02014E18 012a82e2
    ldr      r2, [r2, #0x4e4]         @ 02014E1C e42492e5
    cmp      r2, #5                   @ 02014E20 050052e3
    addeq    r2, r1, r0               @ 02014E24 00208100
    addeq    r2, r2, #0x1500          @ 02014E28 152c8202
    ldrsbeq  r2, [r2, #0x25]          @ 02014E2C d522d201
    cmpeq    r5, r2                   @ 02014E30 02005501
    lsleq    r2, r3, r0               @ 02014E34 1320a001
    add      r0, r0, #1               @ 02014E38 010080e2
    lsl      r0, r0, #0x10            @ 02014E3C 0008a0e1
    lsleq    r2, r2, #0x10            @ 02014E40 0228a001
    lsr      r0, r0, #0x10            @ 02014E44 2008a0e1
    orreq    r6, r6, r2, lsr #16      @ 02014E48 22688601
    cmp      r0, #0xf                 @ 02014E4C 0f0050e3
    bls      cache_mpu_02014E14       @ 02014E50 efffff9a
    mov      r2, #3                   @ 02014E54 0320a0e3
    add      r0, sp, #0               @ 02014E58 00008de2
    strb     r2, [sp]                 @ 02014E5C 0020cde5
    strh     r5, [sp, #2]             @ 02014E60 b250cde1
    bl       sub_02018DA8             @ 02014E64 cf0f00eb
    movs     r1, r0                   @ 02014E68 0010b0e1
    beq      loc_02014E90             @ 02014E6C 0700000a
    ldr      r0, [pc, #0x34]          @ 02014E70 34009fe5
    ldr      r3, [pc, #0x38]          @ 02014E74 38309fe5
    ldr      r0, [r0]                 @ 02014E78 000090e5
    mov      r2, #0xe4                @ 02014E7C e420a0e3
    add      r0, r0, #0x388           @ 02014E80 e20f80e2
    add      r0, r0, #0x1400          @ 02014E84 050b80e2
    mla      r0, r5, r3, r0           @ 02014E88 950320e0
    bl       mi_cpu_copy8             @ 02014E8C 9bccffeb
loc_02014E90:
    ldr      r0, [pc, #0x14]          @ 02014E90 14009fe5
    mov      r1, r6                   @ 02014E94 0610a0e1
    ldr      r2, [r0]                 @ 02014E98 002090e5
    mov      r0, #0xea                @ 02014E9C ea00a0e3
    bl       cache_mpu_02016198       @ 02014EA0 bc0400eb
    add      sp, sp, #0x18            @ 02014EA4 18d08de2
    pop      {r4, r5, r6, pc}         @ 02014EA8 7080bde8
    .word    0x0215F9C0          @ 02014EAC
    .word    0x02146198          @ 02014EB0
    .word    0x000005D4          @ 02014EB4

@ ======================================================================
@ sub_02014EB8  [arm]  addr=0x02014EB8 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200A854, sub_0200B2EC, sub_0200B3A4, sub_0200B5B0, sub_0200B4C0
@   - Called from 0 known site(s)
@ ======================================================================
sub_02014EB8:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 02014EB8 f0402de9
    sub      sp, sp, #0x4c            @ 02014EBC 4cd04de2
    ldr      r4, [r0, #0x14]          @ 02014EC0 144090e5
    ldr      r5, [r0, #0x10]          @ 02014EC4 105090e5
    ldr      r1, [r4, #0x14]          @ 02014EC8 141094e5
    add      r0, r4, #0x10            @ 02014ECC 100084e2
    ldr      r7, [r5, #4]             @ 02014ED0 047095e5
    bl       sub_0200A854             @ 02014ED4 5ed6ffeb
    movs     r6, r0                   @ 02014ED8 0060b0e1
    ldreq    r6, [r4, #0x18]          @ 02014EDC 18609405
    add      r4, sp, #4               @ 02014EE0 04408de2
    mov      r0, r4                   @ 02014EE4 0400a0e1
    bl       sub_0200B2EC             @ 02014EE8 ffd8ffeb
    ldr      r2, [r5]                 @ 02014EEC 002095e5
    mvn      ip, #0                   @ 02014EF0 00c0e0e3
    mov      r0, r4                   @ 02014EF4 0400a0e1
    mov      r1, r6                   @ 02014EF8 0610a0e1
    add      r3, r2, r7               @ 02014EFC 073082e0
    str      ip, [sp]                 @ 02014F00 00c08de5
    bl       sub_0200B3A4             @ 02014F04 26d9ffeb
    cmp      r0, #0                   @ 02014F08 000050e3
    beq      loc_02014F34             @ 02014F0C 0800000a
    ldr      r1, [r5, #8]             @ 02014F10 081095e5
    mov      r0, r4                   @ 02014F14 0400a0e1
    mov      r2, r7                   @ 02014F18 0720a0e1
    bl       sub_0200B5B0             @ 02014F1C a3d9ffeb
    cmp      r7, r0                   @ 02014F20 000057e1
    moveq    r0, #2                   @ 02014F24 0200a003
    streq    r0, [r5, #0xc]           @ 02014F28 0c008505
    add      r0, sp, #4               @ 02014F2C 04008de2
    bl       sub_0200B4C0             @ 02014F30 62d9ffeb
loc_02014F34:
    ldr      r0, [r5, #0xc]           @ 02014F34 0c0095e5
    cmp      r0, #2                   @ 02014F38 020050e3
    movne    r0, #0                   @ 02014F3C 0000a013
    strne    r0, [r5]                 @ 02014F40 00008515
    movne    r0, #2                   @ 02014F44 0200a013
    strne    r0, [r5, #0xc]           @ 02014F48 0c008515
    add      sp, sp, #0x4c            @ 02014F4C 4cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 02014F50 f080bde8

@ ======================================================================
@ sub_02014F54  [arm]  addr=0x02014F54 size=0x30  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014F54:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02014F54 f8402de9
    sub      sp, sp, #0x18            @ 02014F58 18d04de2
    ldr      r5, [pc, #0x25c]         @ 02014F5C 5c529fe5
    ldr      r0, [r5]                 @ 02014F60 000095e5
    add      r0, r0, #0x1000          @ 02014F64 010a80e2
    ldrb     r0, [r0, #0x524]         @ 02014F68 2405d0e5
    cmp      r0, #0                   @ 02014F6C 000050e3
    addeq    sp, sp, #0x18            @ 02014F70 18d08d02
    moveq    r0, #0x15                @ 02014F74 1500a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02014F78 f880bd08
    ldr      r4, [pc, #0x240]         @ 02014F7C 40429fe5
    mov      r1, #0                   @ 02014F80 0010a0e3

@ ======================================================================
@ sub_02014F84  [arm]  addr=0x02014F84 size=0x18C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02014F84, sub_02015368, sub_02015F6C, sub_02018DA8, sub_02018900, sub_02018B58
@   - Called from 1 known site(s)
@ ======================================================================
sub_02014F84:
    .arm
    ldr      r0, [r5]                 @ 02014F84 000095e5
    add      r3, r0, #0x1000          @ 02014F88 013a80e2
    ldrb     r0, [r3, #0x525]         @ 02014F8C 2505d3e5
    add      r0, r0, #1               @ 02014F90 010080e2
    lsr      r2, r0, #0x1f            @ 02014F94 a02fa0e1
    rsb      r0, r2, r0, lsl #28      @ 02014F98 000e62e0
    add      r0, r2, r0, ror #28      @ 02014F9C 600e82e0
    strb     r0, [r3, #0x525]         @ 02014FA0 2505c3e5
    ldr      r2, [r5]                 @ 02014FA4 002095e5
    add      r0, r2, #0x1000          @ 02014FA8 010a82e2
    ldrb     r0, [r0, #0x525]         @ 02014FAC 2505d0e5
    mla      r3, r0, r4, r2           @ 02014FB0 902423e0
    add      r2, r3, #0x1000          @ 02014FB4 012a83e2
    ldrb     r2, [r2, #0xd52]         @ 02014FB8 522dd2e5
    cmp      r2, #0                   @ 02014FBC 000052e3
    addne    r2, r3, #0x1d00          @ 02014FC0 1d2c8312
    ldrhne   r2, [r2, #0x4c]          @ 02014FC4 bc24d211
    cmpne    r2, #0                   @ 02014FC8 00005213
    bne      loc_02014FE0             @ 02014FCC 0300001a
    add      r1, r1, #1               @ 02014FD0 011081e2
    and      r1, r1, #0xff            @ 02014FD4 ff1001e2
    cmp      r1, #0x10                @ 02014FD8 100051e3
    blo      sub_02014F84             @ 02014FDC e8ffff3a
loc_02014FE0:
    cmp      r1, #0x10                @ 02014FE0 100051e3
    addeq    sp, sp, #0x18            @ 02014FE4 18d08d02
    moveq    r0, #0x15                @ 02014FE8 1500a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02014FEC f880bd08
    bl       sub_02015368             @ 02014FF0 dc0000eb
    ldr      r5, [pc, #0x1c4]         @ 02014FF4 c4519fe5
    ldr      r4, [pc, #0x1c4]         @ 02014FF8 c4419fe5
    ldr      r7, [r5]                 @ 02014FFC 007095e5
    add      r0, sp, #8               @ 02015000 08008de2
    add      r1, r7, #0x1000          @ 02015004 011a87e2
    ldrb     r2, [r1, #0x525]         @ 02015008 2525d1e5
    add      r1, r7, #0x12c           @ 0201500C 4b1f87e2
    add      r3, r7, #0x388           @ 02015010 e23f87e2
    mul      r6, r2, r4               @ 02015014 920406e0
    add      r2, r7, r6               @ 02015018 062087e0
    add      r2, r2, #0x1d00          @ 0201501C 1d2c82e2
    add      r1, r1, #0x1c00          @ 02015020 071b81e2
    add      r3, r3, #0x1400          @ 02015024 053b83e2
    ldrh     r2, [r2, #0x48]          @ 02015028 b824d2e1
    add      r1, r1, r6               @ 0201502C 061081e0
    add      r3, r3, r6               @ 02015030 063083e0
    bl       sub_02015F6C             @ 02015034 cc0300eb
    cmp      r0, #0                   @ 02015038 000050e3
    addeq    sp, sp, #0x18            @ 0201503C 18d08d02
    moveq    r0, #0x15                @ 02015040 1500a003
    popeq    {r3, r4, r5, r6, r7, pc} @ 02015044 f880bd08
    ldr      r1, [r5]                 @ 02015048 001095e5
    mov      r0, #4                   @ 0201504C 0400a0e3
    strb     r0, [sp]                 @ 02015050 0000cde5
    add      r2, r1, #0x1000          @ 02015054 012a81e2
    ldrb     r3, [r2, #0x525]         @ 02015058 2535d2e5
    add      r0, sp, #0               @ 0201505C 00008de2
    strh     r3, [sp, #2]             @ 02015060 b230cde1
    ldrb     r3, [r2, #0x525]         @ 02015064 2535d2e5
    mla      r2, r3, r4, r1           @ 02015068 931422e0
    add      r2, r2, #0x1d00          @ 0201506C 1d2c82e2
    ldrh     r2, [r2, #0x48]          @ 02015070 b824d2e1
    strh     r2, [sp, #4]             @ 02015074 b420cde1
    bl       sub_02018DA8             @ 02015078 4a0f00eb
    ldr      r6, [r5]                 @ 0201507C 006095e5
    ldrb     r1, [sp, #0x14]          @ 02015080 1410dde5
    add      r2, r6, #0x1000          @ 02015084 012a86e2
    ldrb     r2, [r2, #0x525]         @ 02015088 2525d2e5
    ldr      ip, [sp, #0x10]          @ 0201508C 10c09de5
    ldr      r3, [sp, #0xc]           @ 02015090 0c309de5
    mla      r6, r2, r4, r6           @ 02015094 926426e0
    add      r2, r6, r1, lsl #2       @ 02015098 012186e0
    add      r7, r6, #0x1000          @ 0201509C 017a86e2
    ldr      r6, [r7, #0xd58]         @ 020150A0 586d97e5
    add      r2, r2, #0x1000          @ 020150A4 012a82e2
    ldr      r2, [r2, #0xd2c]         @ 020150A8 2c2d92e5
    ldr      r1, [r6, r1, lsl #2]     @ 020150AC 011196e7
    sub      r2, ip, r2               @ 020150B0 02204ce0
    add      r6, r2, r1               @ 020150B4 016082e0
    ldr      r7, [r7, #0xd54]         @ 020150B8 547d97e5
    mov      r2, r0                   @ 020150BC 0020a0e1
    mov      r0, r7                   @ 020150C0 0700a0e1
    mov      r1, r6                   @ 020150C4 0610a0e1
    bl       sub_02018900             @ 020150C8 0c0e00eb
    cmp      r0, #0                   @ 020150CC 000050e3
    bne      loc_02015194             @ 020150D0 2f00001a
    ldr      r0, [r5]                 @ 020150D4 000095e5
    add      r0, r0, #0xce0           @ 020150D8 ce0e80e2
    add      r4, r0, #0x7000          @ 020150DC 074a80e2
    mov      r0, r4                   @ 020150E0 0400a0e1
    bl       sub_02018B58             @ 020150E4 9b0e00eb
    cmp      r0, #0                   @ 020150E8 000050e3
    bne      loc_02015188             @ 020150EC 2500001a
    ldr      r0, [r7]                 @ 020150F0 000097e5
    cmp      r0, #0                   @ 020150F4 000050e3
    subne    r0, r0, #1               @ 020150F8 01004012
    strne    r0, [r7]                 @ 020150FC 00008715
    bne      loc_02015188             @ 02015100 2000001a
    mov      r5, #0                   @ 02015104 0050a0e3
    mov      r3, r5                   @ 02015108 0530a0e1
    add      r2, r7, #0x30            @ 0201510C 302087e2

@ ======================================================================
@ cache_mpu_02015110  [arm]  addr=0x02015110 size=0x2C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_0201513C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015110:
    .arm
    add      r0, r2, r3, lsl #4       @ 02015110 030282e0
    ldr      r0, [r0, #0xc]           @ 02015114 0c0090e5
    cmp      r0, #2                   @ 02015118 020050e3
    bne      cache_mpu_0201513C       @ 0201511C 0600001a
    cmp      r5, #0                   @ 02015120 000055e3
    beq      loc_02015138             @ 02015124 0300000a
    ldr      r1, [r5]                 @ 02015128 001095e5
    ldr      r0, [r2, r3, lsl #4]     @ 0201512C 030292e7
    cmp      r1, r0                   @ 02015130 000051e1
    bls      cache_mpu_0201513C       @ 02015134 0000009a
loc_02015138:
    add      r5, r2, r3, lsl #4       @ 02015138 035282e0

@ ======================================================================
@ cache_mpu_0201513C  [arm]  addr=0x0201513C size=0x90  category=cache_mpu (inferred)
@   - Uses multiply instructions
@   - Calls: cache_mpu_02015110, cache_mpu_020076A4, sub_02018B70, cache_mpu_02016198
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_0201513C:
    .arm
    add      r3, r3, #1               @ 0201513C 013083e2
    cmp      r3, #4                   @ 02015140 040053e3
    blt      cache_mpu_02015110       @ 02015144 f1ffffba
    cmp      r5, #0                   @ 02015148 000055e3
    bne      loc_02015154             @ 0201514C 0000001a
    bl       cache_mpu_020076A4       @ 02015150 53c9ffeb
loc_02015154:
    mov      r0, #2                   @ 02015154 0200a0e3
    str      r0, [r7]                 @ 02015158 000087e5
    mov      r0, #1                   @ 0201515C 0100a0e3
    str      r0, [r5, #0xc]           @ 02015160 0c0085e5
    bic      r0, r6, #0x1f            @ 02015164 1f00c6e3
    str      r0, [r5]                 @ 02015168 000085e5
    str      r5, [r4, #0x10]          @ 0201516C 105084e5
    ldr      r1, [pc, #0x50]          @ 02015170 50109fe5 | func pointer
    mov      r0, r4                   @ 02015174 0400a0e1
    mov      r2, #0                   @ 02015178 0020a0e3
    mov      r3, #4                   @ 0201517C 0430a0e3
    str      r7, [r4, #0x14]          @ 02015180 147084e5
    bl       sub_02018B70             @ 02015184 790e00eb
loc_02015188:
    add      sp, sp, #0x18            @ 02015188 18d08de2
    mov      r0, #0x15                @ 0201518C 1500a0e3
    pop      {r3, r4, r5, r6, r7, pc} @ 02015190 f880bde8
loc_02015194:
    ldr      r2, [r5]                 @ 02015194 002095e5
    ldr      r1, [sp, #0xc]           @ 02015198 0c109de5
    add      r0, r2, #0x1000          @ 0201519C 010a82e2
    ldrb     r3, [r0, #0x525]         @ 020151A0 2535d0e5
    add      r0, r1, #6               @ 020151A4 060081e2
    mla      r1, r3, r4, r2           @ 020151A8 932421e0
    add      r1, r1, #0x1d00          @ 020151AC 1d1c81e2
    ldrh     r1, [r1, #0x4c]          @ 020151B0 bc14d1e1
    bl       cache_mpu_02016198       @ 020151B4 f70300eb
    add      sp, sp, #0x18            @ 020151B8 18d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020151BC f880bde8
    .word    0x0215F9C0          @ 020151C0
    .word    0x000005D4          @ 020151C4
    .word    0x02014EB8          @ 020151C8 | func pointer -> sub_02014EB8

@ ======================================================================
@ cache_mpu_020151CC  [arm]  addr=0x020151CC size=0x38  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02007E90
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_020151CC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020151CC f8412de9
    sub      sp, sp, #0xc             @ 020151D0 0cd04de2
    mov      r4, #1                   @ 020151D4 0140a0e3
    add      r1, sp, #0               @ 020151D8 00108de2
    mov      r0, #0                   @ 020151DC 0000a0e3
    mov      r2, #0xa                 @ 020151E0 0a20a0e3
    mov      r5, r4                   @ 020151E4 0450a0e1
    mov      r6, r4                   @ 020151E8 0460a0e1
    mov      r7, r4                   @ 020151EC 0470a0e1
    mov      r8, r4                   @ 020151F0 0480a0e1
    bl       sub_02007E90             @ 020151F4 25cbffeb
    ldr      r1, [pc, #0x160]         @ 020151F8 60119fe5
    mov      r0, r4                   @ 020151FC 0400a0e1
    ldr      r1, [r1]                 @ 02015200 001091e5

@ ======================================================================
@ cache_mpu_02015204  [arm]  addr=0x02015204 size=0x164  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: cache_mpu_02015204, cache_mpu_02014CEC, sub_02014D28, sub_02014F54
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015204:
    .arm
    add      r2, r1, r0, lsl #2       @ 02015204 002181e0
    add      r2, r2, #0x1000          @ 02015208 012a82e2
    ldr      r2, [r2, #0x4e4]         @ 0201520C e42492e5
    cmp      r2, #0xb                 @ 02015210 0b0052e3
    addls    pc, pc, r2, lsl #2       @ 02015214 02f18f90
    b        loc_020152C0             @ 02015218 280000ea
    .word    0xEA000027          @ 0201521C
    .word    0xEA000026          @ 02015220
    .word    0xEA000008          @ 02015224
    .word    0xEA000024          @ 02015228
    .word    0xEA000012          @ 0201522C
    .word    0xEA00000B          @ 02015230
    .word    0xEA000021          @ 02015234
    .word    0xEA000020          @ 02015238
    .word    0xEA000014          @ 0201523C
    .word    0xEA00001E          @ 02015240
    .word    0xEA00001D          @ 02015244
    .word    0xEA000017          @ 02015248
    .word    0xE1A02018          @ 0201524C
    .word    0xE1DD30B0          @ 02015250
    .word    0xE1A02802          @ 02015254
    .word    0xE1832822          @ 02015258
    .word    0xE1CD20B0          @ 0201525C
    .word    0xEA000016          @ 02015260
    .word    0xE1A02017          @ 02015264
    .word    0xE1DD30B2          @ 02015268
    .word    0xE1A02802          @ 0201526C
    .word    0xE1832822          @ 02015270
    .word    0xE1CD20B2          @ 02015274
    .word    0xEA000010          @ 02015278
    .word    0xE1A02016          @ 0201527C
    .word    0xE1DD30B4          @ 02015280
    .word    0xE1A02802          @ 02015284
    .word    0xE1832822          @ 02015288
    .word    0xE1CD20B4          @ 0201528C
    .word    0xEA00000A          @ 02015290
    .word    0xE1A02015          @ 02015294
    .word    0xE1DD30B6          @ 02015298
    .word    0xE1A02802          @ 0201529C
    .word    0xE1832822          @ 020152A0
    .word    0xE1CD20B6          @ 020152A4
    .word    0xEA000004          @ 020152A8
    .word    0xE1A02014          @ 020152AC
    .word    0xE1DD30B8          @ 020152B0
    .word    0xE1A02802          @ 020152B4
    .word    0xE1832822          @ 020152B8
    .word    0xE1CD20B8          @ 020152BC
loc_020152C0:
    add      r0, r0, #1               @ 020152C0 010080e2
    lsl      r0, r0, #0x10            @ 020152C4 0008a0e1
    lsr      r0, r0, #0x10            @ 020152C8 2008a0e1
    cmp      r0, #0xf                 @ 020152CC 0f0050e3
    bls      cache_mpu_02015204       @ 020152D0 cbffff9a
    ldrh     r1, [sp, #6]             @ 020152D4 b610dde1
    cmp      r1, #0                   @ 020152D8 000051e3
    beq      loc_020152EC             @ 020152DC 0200000a
    mov      r0, #5                   @ 020152E0 0500a0e3
loc_020152E4:
    bl       cache_mpu_02014CEC       @ 020152E4 80feffeb
    b        loc_02015340             @ 020152E8 140000ea
loc_020152EC:
    ldrh     r1, [sp]                 @ 020152EC b010dde1
    cmp      r1, #0                   @ 020152F0 000051e3
    beq      loc_02015300             @ 020152F4 0100000a
    mov      r0, #1                   @ 020152F8 0100a0e3
    b        loc_020152E4             @ 020152FC f8ffffea
loc_02015300:
    ldrh     r1, [sp, #8]             @ 02015300 b810dde1
    cmp      r1, #0                   @ 02015304 000051e3
    beq      loc_02015314             @ 02015308 0100000a
    mov      r0, #6                   @ 0201530C 0600a0e3
    b        loc_020152E4             @ 02015310 f3ffffea
loc_02015314:
    ldrh     r1, [sp, #4]             @ 02015314 b410dde1
    cmp      r1, #0                   @ 02015318 000051e3
    beq      loc_02015328             @ 0201531C 0100000a
    mov      r0, #2                   @ 02015320 0200a0e3
    b        loc_020152E4             @ 02015324 eeffffea
loc_02015328:
    ldrh     r0, [sp, #2]             @ 02015328 b200dde1
    cmp      r0, #0                   @ 0201532C 000050e3
    beq      loc_0201533C             @ 02015330 0100000a
    bl       sub_02014D28             @ 02015334 7bfeffeb
    b        loc_02015340             @ 02015338 000000ea
loc_0201533C:
    bl       sub_02014F54             @ 0201533C 04ffffeb
loc_02015340:
    cmp      r0, #0x15                @ 02015340 150050e3
    addne    sp, sp, #0xc             @ 02015344 0cd08d12
    popne    {r3, r4, r5, r6, r7, r8, pc} @ 02015348 f881bd18
    ldr      r1, [pc, #0x10]          @ 0201534C 10109fe5
    mov      r0, #0                   @ 02015350 0000a0e3
    bl       cache_mpu_02014CEC       @ 02015354 64feffeb
    add      sp, sp, #0xc             @ 02015358 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 0201535C f881bde8
    .word    0x0215F9C0          @ 02015360
    .word    0x0000FFFF          @ 02015364

@ ======================================================================
@ sub_02015368  [arm]  addr=0x02015368 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015368:
    .arm
    ldr      r1, [pc, #0x68]          @ 02015368 68109fe5
    mov      r2, #1                   @ 0201536C 0120a0e3
    ldr      r1, [r1]                 @ 02015370 001091e5
    tst      r1, r2, lsl r0           @ 02015374 120011e1
    bxeq     lr                       @ 02015378 1eff2f01
    ldr      r2, [pc, #0x58]          @ 0201537C 58209fe5
    ldr      r1, [pc, #0x58]          @ 02015380 58109fe5
    ldr      r2, [r2]                 @ 02015384 002092e5
    mla      ip, r0, r1, r2           @ 02015388 90212ce0
    add      r0, ip, #0x1000          @ 0201538C 010a8ce2
    ldrb     r0, [r0, #0xd52]         @ 02015390 520dd0e5
    cmp      r0, #0                   @ 02015394 000050e3
    addne    r0, ip, #0x1d00          @ 02015398 1d0c8c12
    ldrhne   r1, [r0, #0x4c]          @ 0201539C bc14d011
    cmpne    r1, #0                   @ 020153A0 00005113
    bxeq     lr                       @ 020153A4 1eff2f01
    ldrh     r2, [r0, #0x48]          @ 020153A8 b824d0e1
    ldrh     r3, [r0, #0x4a]          @ 020153AC ba34d0e1
    cmp      r3, r2                   @ 020153B0 020053e1
    bhi      loc_020153CC             @ 020153B4 0400008a
    add      r1, r3, #2               @ 020153B8 021083e2
    cmp      r2, r1                   @ 020153BC 010052e1
    addle    r1, r2, #1               @ 020153C0 011082d2
    strhle   r1, [r0, #0x48]          @ 020153C4 b814c0d1
    bxle     lr                       @ 020153C8 1eff2fd1
loc_020153CC:
    add      r0, ip, #0x1d00          @ 020153CC 1d0c8ce2
    strh     r3, [r0, #0x48]          @ 020153D0 b834c0e1
    bx       lr                       @ 020153D4 1eff2fe1
    .word    0x0215F900          @ 020153D8
    .word    0x0215F9C0          @ 020153DC
    .word    0x000005D4          @ 020153E0
    .word    0xE1510000          @ 020153E4
    .word    0x91A01000          @ 020153E8
    .word    0xE1A00801          @ 020153EC
    .word    0xE1A00820          @ 020153F0
    .word    0xE12FFF1E          @ 020153F4

@ ======================================================================
@ sub_020153F8  [arm]  addr=0x020153F8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0201540C
@   - Called from 3 known site(s)
@ ======================================================================
sub_020153F8:
    .arm
    cmp      r0, #1                   @ 020153F8 010050e3
    blo      thunk_0201540C           @ 020153FC 0200003a
    cmp      r0, #0xf                 @ 02015400 0f0050e3
    movls    r0, #1                   @ 02015404 0100a093
    bxls     lr                       @ 02015408 1eff2f91

@ ======================================================================
@ thunk_0201540C  [arm]  addr=0x0201540C size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_0201540C:
    .arm
    mov      r0, #0                   @ 0201540C 0000a0e3
    bx       lr                       @ 02015410 1eff2fe1

@ ======================================================================
@ sub_02015414  [arm]  addr=0x02015414 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020142D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015414:
    .arm
    push     {r3, lr}                 @ 02015414 08402de9
    strh     r1, [sp]                 @ 02015418 b010cde1
    add      r2, sp, #0               @ 0201541C 00208de2
    mov      r1, #0xd                 @ 02015420 0d10a0e3
    bl       sub_020142D8             @ 02015424 abfbffeb
    pop      {r3, pc}                 @ 02015428 0880bde8

@ ======================================================================
@ sub_0201542C  [arm]  addr=0x0201542C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0200B52C, sub_0200B5B0, sub_0200B584
@   - Called from 0 known site(s)
@ ======================================================================
sub_0201542C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 0201542C f0412de9
    sub      sp, sp, #0x60            @ 02015430 60d04de2
    mov      r5, #0                   @ 02015434 0050a0e3
    movs     r8, r0                   @ 02015438 0080b0e1
    mov      r6, r5                   @ 0201543C 0560a0e1
    beq      loc_0201547C             @ 02015440 0d00000a
    bl       sub_0200B52C             @ 02015444 38d8ffeb
    add      r4, sp, #0               @ 02015448 00408de2
    mov      r7, r0                   @ 0201544C 0070a0e1
    mov      r0, r8                   @ 02015450 0800a0e1
    mov      r1, r4                   @ 02015454 0410a0e1
    mov      r2, #0x60                @ 02015458 6020a0e3
    bl       sub_0200B5B0             @ 0201545C 53d8ffeb
    cmp      r0, #0x60                @ 02015460 600050e3
    mov      r0, r8                   @ 02015464 0800a0e1
    mov      r1, r7                   @ 02015468 0710a0e1
    mov      r2, #0                   @ 0201546C 0020a0e3
    movhs    r5, r4                   @ 02015470 0450a021
    bl       sub_0200B584             @ 02015474 42d8ffeb
    b        loc_02015480             @ 02015478 000000ea
loc_0201547C:
    ldr      r5, [pc, #0x28]          @ 0201547C 28509fe5
loc_02015480:
    cmp      r5, #0                   @ 02015480 000055e3
    beq      loc_020154A0             @ 02015484 0500000a
    ldr      r1, [r5, #0x2c]          @ 02015488 2c1095e5
    ldr      r0, [r5, #0x3c]          @ 0201548C 3c0095e5
    add      r1, r1, #0x268           @ 02015490 9a1f81e2
    add      r6, r1, r0               @ 02015494 006081e0
    cmp      r6, #0x10000             @ 02015498 010856e3
    movlo    r6, #0x10000             @ 0201549C 0168a033
loc_020154A0:
    mov      r0, r6                   @ 020154A0 0600a0e1
    add      sp, sp, #0x60            @ 020154A4 60d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 020154A8 f081bde8
    .word    0x02FFFE00          @ 020154AC

@ ======================================================================
@ sub_020154B0  [arm]  addr=0x020154B0 size=0x184  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0200FC30, sub_020159B4, sub_0200B52C, sub_0200B5B0, sub_0200B2EC, sub_0200A854, sub_0200B3A4, mi_cpu_copy8 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020154B0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020154B0 f04f2de9
    sub      sp, sp, #0x6c            @ 020154B4 6cd04de2
    movs     sl, r0                   @ 020154B8 00a0b0e1
    mov      r0, #0                   @ 020154BC 0000a0e3
    mov      sb, r1                   @ 020154C0 0190a0e1
    str      r2, [sp, #4]             @ 020154C4 04208de5
    str      r0, [sp, #0x10]          @ 020154C8 10008de5
    bne      loc_020154F4             @ 020154CC 0800001a
    bl       thunk_0200FC30           @ 020154D0 d6e9ffeb
    ldrb     r0, [r0, #0x12]          @ 020154D4 1200d0e5
    tst      r0, #2                   @ 020154D8 020010e3
    ldreq    r1, [pc, #0x4dc]         @ 020154DC dc149f05 | ptr 0x0211BCB0
    ldreq    r0, [pc, #0x4dc]         @ 020154E0 dc049f05 | ptr 0x0214619C
    streq    r1, [r0]                 @ 020154E4 00108005
    ldrne    r1, [pc, #0x4d8]         @ 020154E8 d8149f15 | ptr 0x0211BCC8
    ldrne    r0, [pc, #0x4d0]         @ 020154EC d0049f15 | ptr 0x0214619C
    strne    r1, [r0]                 @ 020154F0 00108015
loc_020154F4:
    ldr      r0, [sp, #4]             @ 020154F4 04009de5
    cmp      r0, #0x164               @ 020154F8 590f50e3
    blo      sub_020159B4             @ 020154FC 2c01003a
    mov      r6, #0                   @ 02015500 0060a0e3
    str      r6, [sp, #0xc]           @ 02015504 0c608de5
    mov      fp, r6                   @ 02015508 06b0a0e1
    cmp      sl, #0                   @ 0201550C 00005ae3
    add      r5, sb, #0x160           @ 02015510 165e89e2
    sub      r4, r0, #0x160           @ 02015514 164e40e2
    beq      loc_02015550             @ 02015518 0c00000a
    mov      r0, sl                   @ 0201551C 0a00a0e1
    bl       sub_0200B52C             @ 02015520 01d8ffeb
    str      r0, [sp, #8]             @ 02015524 08008de5
    mov      r0, sl                   @ 02015528 0a00a0e1
    mov      r1, sb                   @ 0201552C 0910a0e1
    mov      r2, #0x160               @ 02015530 162ea0e3
    bl       sub_0200B5B0             @ 02015534 1dd8ffeb
    cmp      r0, #0x160               @ 02015538 160e50e3
    ldr      r7, [sb, #0x80]          @ 0201553C 807099e5
    movlt    r4, r6                   @ 02015540 0640a0b1
    cmp      r7, #0                   @ 02015544 000057e3
    moveq    r7, #0x1000000           @ 02015548 0174a003
    b        loc_020155DC             @ 0201554C 220000ea
loc_02015550:
    ldr      r0, [pc, #0x474]         @ 02015550 74049fe5
    add      sl, sp, #0x24            @ 02015554 24a08de2
    ldr      r7, [r0, #0x80]          @ 02015558 807090e5
    mov      r0, #1                   @ 0201555C 0100a0e3
    str      r0, [sp, #0xc]           @ 02015560 0c008de5
    cmp      r7, #0                   @ 02015564 000057e3
    mov      r0, sl                   @ 02015568 0a00a0e1
    moveq    r7, #0x1000000           @ 0201556C 0174a003
    bl       sub_0200B2EC             @ 02015570 5dd7ffeb
    mov      r8, #3                   @ 02015574 0380a0e3
    ldr      r0, [pc, #0x450]         @ 02015578 50049fe5 | ptr 0x021461A0
    mov      r1, r8                   @ 0201557C 0810a0e1
    bl       sub_0200A854             @ 02015580 b3d4ffeb
    sub      r1, r8, #4               @ 02015584 041048e2
    str      r1, [sp]                 @ 02015588 00108de5
    mov      r1, r0                   @ 0201558C 0010a0e1
    mov      r0, sl                   @ 02015590 0a00a0e1
    mov      r2, #0                   @ 02015594 0020a0e3
    add      r3, r7, #0x88            @ 02015598 883087e2
    bl       sub_0200B3A4             @ 0201559C 80d7ffeb
    cmp      r0, #0                   @ 020155A0 000050e3
    addeq    sp, sp, #0x6c            @ 020155A4 6cd08d02
    moveq    r0, #0                   @ 020155A8 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020155AC f08fbd08
    mov      r0, sl                   @ 020155B0 0a00a0e1
    bl       sub_0200B52C             @ 020155B4 dcd7ffeb
    str      r0, [sp, #8]             @ 020155B8 08008de5
    ldr      r0, [pc, #0x408]         @ 020155BC 08049fe5
    mov      r1, sb                   @ 020155C0 0910a0e1
    mov      r2, #0x160               @ 020155C4 162ea0e3
    bl       mi_cpu_copy8             @ 020155C8 cccaffeb
    ldr      r0, [sb, #0x60]          @ 020155CC 600099e5
    orr      r0, r0, #0x6000          @ 020155D0 060a80e3
    orr      r0, r0, #0x400000        @ 020155D4 010580e3
    str      r0, [sb, #0x60]          @ 020155D8 600089e5
loc_020155DC:
    cmp      r4, #0x88                @ 020155DC 880054e3
    blo      cache_mpu_02015634       @ 020155E0 1300003a
    ldr      r0, [sp, #0xc]           @ 020155E4 0c009de5
    cmp      r0, #0                   @ 020155E8 000050e3
    beq      loc_02015604             @ 020155EC 0400000a
    bl       thunk_02011114           @ 020155F0 c7eeffeb
    mov      r1, r5                   @ 020155F4 0510a0e1
    mov      r2, #0x88                @ 020155F8 8820a0e3
    bl       mi_cpu_copy8             @ 020155FC bfcaffeb
    b        loc_02015628             @ 02015600 080000ea
loc_02015604:
    ldr      r1, [sp, #8]             @ 02015604 08109de5
    mov      r0, sl                   @ 02015608 0a00a0e1
    add      r1, r1, r7               @ 0201560C 071081e0
    mov      r2, #0                   @ 02015610 0020a0e3
    bl       sub_0200B584             @ 02015614 dad7ffeb
    mov      r0, sl                   @ 02015618 0a00a0e1
    mov      r1, r5                   @ 0201561C 0510a0e1
    mov      r2, #0x88                @ 02015620 8820a0e3
    bl       sub_0200B5B0             @ 02015624 e1d7ffeb
loc_02015628:
    add      r5, r5, #0x88            @ 02015628 885085e2
    sub      r4, r4, #0x88            @ 0201562C 884044e2
    b        loc_02015638             @ 02015630 000000ea

@ ======================================================================
@ cache_mpu_02015634  [arm]  addr=0x02015634 size=0x7C  category=cache_mpu (inferred)
@   - Contains a loop
@   - Calls: sub_020156B0, sub_02018884, cache_mpu_02018898, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015634:
    .arm
    mov      r4, #0                   @ 02015634 0040a0e3
loc_02015638:
    cmp      r4, #0x70                @ 02015638 700054e3
    blo      sub_020156B0             @ 0201563C 1b00003a
    mov      r0, r5                   @ 02015640 0500a0e1
    mov      r6, r5                   @ 02015644 0560a0e1
    bl       sub_02018884             @ 02015648 8d0c00eb
    mov      r0, #3                   @ 0201564C 0300a0e3
    mov      r7, #0                   @ 02015650 0070a0e3
    str      r0, [sp]                 @ 02015654 00008de5
    mov      r0, r6                   @ 02015658 0600a0e1
    mov      r1, r7                   @ 0201565C 0710a0e1
    mov      r2, #0x160               @ 02015660 162ea0e3
    mov      r3, sb                   @ 02015664 0930a0e1
    add      r5, r5, #0x70            @ 02015668 705085e2
    sub      r4, r4, #0x70            @ 0201566C 704044e2
    bl       cache_mpu_02018898       @ 02015670 880c00eb
    ldr      r8, [sl, #8]             @ 02015674 08809ae5
    b        loc_02015680             @ 02015678 000000ea
loc_0201567C:
    add      r7, r7, #1               @ 0201567C 017087e2
loc_02015680:
    cmp      r7, #3                   @ 02015680 030057e3
    bge      loc_02015694             @ 02015684 020000aa
    ldrsb    r0, [r8, r7]             @ 02015688 d70098e1
    cmp      r0, #0                   @ 0201568C 000050e3
    bne      loc_0201567C             @ 02015690 f9ffff1a
loc_02015694:
    mov      r0, r8                   @ 02015694 0800a0e1
    mov      r2, r7                   @ 02015698 0720a0e1
    add      r1, r6, #0x10            @ 0201569C 101086e2
    bl       mi_cpu_copy8             @ 020156A0 96caffeb
    str      r7, [r6, #0x14]          @ 020156A4 147086e5
    str      r8, [r6, #0x18]          @ 020156A8 188086e5
    b        loc_020156B4             @ 020156AC 000000ea

@ ======================================================================
@ sub_020156B0  [arm]  addr=0x020156B0 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201570C, thunk_0200D180
@   - Called from 1 known site(s)
@ ======================================================================
sub_020156B0:
    .arm
    mov      r4, #0                   @ 020156B0 0040a0e3
loc_020156B4:
    cmp      r4, #0x10                @ 020156B4 100054e3
    movlo    r4, #0                   @ 020156B8 0040a033
    blo      sub_0201570C             @ 020156BC 1200003a
    mov      r1, #0                   @ 020156C0 0010a0e3
    mov      r0, sl                   @ 020156C4 0a00a0e1
    str      r1, [r5]                 @ 020156C8 001085e5
    mov      fp, r5                   @ 020156CC 05b0a0e1
    bl       thunk_0200D180           @ 020156D0 aadeffeb
    ldr      r1, [sp, #8]             @ 020156D4 08109de5
    ldr      r2, [sb, #0x20]          @ 020156D8 202099e5
    add      r1, r1, r0               @ 020156DC 001081e0
    add      r1, r2, r1               @ 020156E0 011082e0
    mov      r0, sl                   @ 020156E4 0a00a0e1
    str      r1, [r5, #4]             @ 020156E8 041085e5
    bl       thunk_0200D180           @ 020156EC a3deffeb
    ldr      r1, [sp, #8]             @ 020156F0 08109de5
    ldr      r2, [sb, #0x30]          @ 020156F4 302099e5
    add      r0, r1, r0               @ 020156F8 000081e0
    add      r0, r2, r0               @ 020156FC 000082e0
    str      r0, [r5, #8]             @ 02015700 080085e5
    add      r5, r5, #0x10            @ 02015704 105085e2
    sub      r4, r4, #0x10            @ 02015708 104044e2

@ ======================================================================
@ sub_0201570C  [arm]  addr=0x0201570C size=0xC8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020157D4, thunk_0200D180, sub_0200B584, sub_0200B5B0, cache_mpu_02018898
@   - Called from 1 known site(s)
@ ======================================================================
sub_0201570C:
    .arm
    ldr      r1, [sb, #0x2c]          @ 0201570C 2c1099e5
    ldr      r0, [sb, #0x3c]          @ 02015710 3c0099e5
    add      r0, r1, r0               @ 02015714 000081e0
    cmp      r4, r0                   @ 02015718 000054e1
    blo      sub_020157D4             @ 0201571C 2c00003a
    mov      r0, sl                   @ 02015720 0a00a0e1
    bl       thunk_0200D180           @ 02015724 95deffeb
    mov      r4, r0                   @ 02015728 0040a0e1
    ldr      r1, [fp, #4]             @ 0201572C 04109be5
    ldr      r0, [sp, #0xc]           @ 02015730 0c009de5
    mov      r8, r5                   @ 02015734 0580a0e1
    cmp      r0, #0                   @ 02015738 000050e3
    sub      r1, r1, r4               @ 0201573C 041041e0
    ldr      r7, [sb, #0x2c]          @ 02015740 2c7099e5
    beq      loc_0201575C             @ 02015744 0400000a
    cmp      r1, #0x8000              @ 02015748 020951e3
    rsblo    r0, r1, #0x8000          @ 0201574C 02096132
    sublo    r7, r7, r0               @ 02015750 00704730
    addlo    r8, r5, r0               @ 02015754 00808530
    movlo    r1, #0x8000              @ 02015758 0219a033
loc_0201575C:
    mov      r0, sl                   @ 0201575C 0a00a0e1
    mov      r2, #0                   @ 02015760 0020a0e3
    bl       sub_0200B584             @ 02015764 86d7ffeb
    mov      r1, r8                   @ 02015768 0810a0e1
    mov      r2, r7                   @ 0201576C 0720a0e1
    mov      r0, sl                   @ 02015770 0a00a0e1
    bl       sub_0200B5B0             @ 02015774 8dd7ffeb
    mov      r8, #3                   @ 02015778 0380a0e3
    str      r8, [sp]                 @ 0201577C 00808de5
    ldr      r1, [fp, #4]             @ 02015780 04109be5
    ldr      r2, [sb, #0x2c]          @ 02015784 2c2099e5
    mov      r0, r6                   @ 02015788 0600a0e1
    mov      r3, r5                   @ 0201578C 0530a0e1
    bl       cache_mpu_02018898       @ 02015790 400c00eb
    ldr      r1, [fp, #8]             @ 02015794 08109be5
    mov      r2, #0                   @ 02015798 0020a0e3
    ldr      r7, [sb, #0x2c]          @ 0201579C 2c7099e5
    mov      r0, sl                   @ 020157A0 0a00a0e1
    sub      r1, r1, r4               @ 020157A4 041041e0
    bl       sub_0200B584             @ 020157A8 75d7ffeb
    ldr      r2, [sb, #0x3c]          @ 020157AC 3c2099e5
    mov      r0, sl                   @ 020157B0 0a00a0e1
    add      r1, r5, r7               @ 020157B4 071085e0
    bl       sub_0200B5B0             @ 020157B8 7cd7ffeb
    str      r8, [sp]                 @ 020157BC 00808de5
    add      r3, r5, r7               @ 020157C0 073085e0
    ldr      r1, [fp, #8]             @ 020157C4 08109be5
    mov      r0, r6                   @ 020157C8 0600a0e1
    ldr      r2, [sb, #0x3c]          @ 020157CC 3c2099e5
    b        loc_020158CC             @ 020157D0 3d0000ea

@ ======================================================================
@ sub_020157D4  [arm]  addr=0x020157D4 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020158D8, thunk_0200D180, sub_0200B584, sub_0200B5B0, cache_mpu_02018898
@   - Called from 1 known site(s)
@ ======================================================================
sub_020157D4:
    .arm
    cmp      r4, #0xcc00              @ 020157D4 330b54e3
    blo      sub_020158D8             @ 020157D8 3e00003a
    mov      r0, sl                   @ 020157DC 0a00a0e1
    bl       thunk_0200D180           @ 020157E0 66deffeb
    ldr      r8, [fp, #4]             @ 020157E4 04809be5
    mov      r4, r0                   @ 020157E8 0040a0e1
    ldr      r0, [sp, #0xc]           @ 020157EC 0c009de5
    mov      fp, r5                   @ 020157F0 05b0a0e1
    cmp      r0, #0                   @ 020157F4 000050e3
    sub      r1, r8, r4               @ 020157F8 041048e0
    mov      r7, #0x4400              @ 020157FC 117ba0e3
    beq      loc_02015818             @ 02015800 0400000a
    cmp      r1, #0x8000              @ 02015804 020951e3
    rsblo    r0, r1, #0x8000          @ 02015808 02096132
    sublo    r7, r7, r0               @ 0201580C 00704730
    addlo    fp, r5, r0               @ 02015810 00b08530
    movlo    r1, #0x8000              @ 02015814 0219a033
loc_02015818:
    mov      r0, sl                   @ 02015818 0a00a0e1
    mov      r2, #0                   @ 0201581C 0020a0e3
    bl       sub_0200B584             @ 02015820 57d7ffeb
    mov      r1, fp                   @ 02015824 0b10a0e1
    mov      r2, r7                   @ 02015828 0720a0e1
    mov      r0, sl                   @ 0201582C 0a00a0e1
    bl       sub_0200B5B0             @ 02015830 5ed7ffeb
    mov      r0, #3                   @ 02015834 0300a0e3
    mov      fp, #0x4400              @ 02015838 11bba0e3
    str      r0, [sp]                 @ 0201583C 00008de5
    mov      r0, r6                   @ 02015840 0600a0e1
    mov      r1, r8                   @ 02015844 0810a0e1
    mov      r2, fp                   @ 02015848 0b20a0e1
    mov      r3, r5                   @ 0201584C 0530a0e1
    bl       cache_mpu_02018898       @ 02015850 100c00eb
    add      r1, r8, #0x4400          @ 02015854 111b88e2
    mov      r0, sl                   @ 02015858 0a00a0e1
    sub      r1, r1, r4               @ 0201585C 041041e0
    mov      r2, #0                   @ 02015860 0020a0e3
    bl       sub_0200B584             @ 02015864 46d7ffeb
    mov      r0, sl                   @ 02015868 0a00a0e1
    add      r1, r5, #0x4400          @ 0201586C 111b85e2
    mov      r2, fp                   @ 02015870 0b20a0e1
    bl       sub_0200B5B0             @ 02015874 4dd7ffeb
    mov      r7, #2                   @ 02015878 0270a0e3
    mov      r0, r6                   @ 0201587C 0600a0e1
    add      r1, r8, #0x4400          @ 02015880 111b88e2
    mov      r2, fp                   @ 02015884 0b20a0e1
    add      r3, r5, #0x4400          @ 02015888 113b85e2
    str      r7, [sp]                 @ 0201588C 00708de5
    bl       cache_mpu_02018898       @ 02015890 000c00eb
    add      r1, r8, #0x8800          @ 02015894 221b88e2
    mov      r2, #0                   @ 02015898 0020a0e3
    mov      r0, sl                   @ 0201589C 0a00a0e1
    sub      r1, r1, r4               @ 020158A0 041041e0
    bl       sub_0200B584             @ 020158A4 36d7ffeb
    mov      r0, sl                   @ 020158A8 0a00a0e1
    add      r1, r5, #0x8800          @ 020158AC 221b85e2
    mov      r2, fp                   @ 020158B0 0b20a0e1
    bl       sub_0200B5B0             @ 020158B4 3dd7ffeb
    str      r7, [sp]                 @ 020158B8 00708de5
    add      r1, r8, #0x8800          @ 020158BC 221b88e2
    mov      r2, fp                   @ 020158C0 0b20a0e1
    add      r3, r5, #0x8800          @ 020158C4 223b85e2
    mov      r0, r6                   @ 020158C8 0600a0e1
loc_020158CC:
    bl       cache_mpu_02018898       @ 020158CC f10b00eb
    mov      r0, #1                   @ 020158D0 0100a0e3
    str      r0, [sp, #0x10]          @ 020158D4 10008de5

@ ======================================================================
@ sub_020158D8  [arm]  addr=0x020158D8 size=0xDC  category=unknown
@   - Contains a loop
@   - Calls: sub_0200B584, sub_0200B4C0, sub_020159DC, cache_mpu_02006154
@   - Called from 1 known site(s)
@ ======================================================================
sub_020158D8:
    .arm
    ldr      r1, [sp, #8]             @ 020158D8 08109de5
    mov      r0, sl                   @ 020158DC 0a00a0e1
    mov      r2, #0                   @ 020158E0 0020a0e3
    bl       sub_0200B584             @ 020158E4 26d7ffeb
    ldr      r0, [sp, #0xc]           @ 020158E8 0c009de5
    cmp      r0, #0                   @ 020158EC 000050e3
    beq      loc_0201599C             @ 020158F0 2900000a
    add      r0, sp, #0x24            @ 020158F4 24008de2
    bl       sub_0200B4C0             @ 020158F8 f0d6ffeb
    ldr      r0, [sp, #0x10]          @ 020158FC 10009de5
    cmp      r0, #0                   @ 02015900 000050e3
    beq      loc_0201599C             @ 02015904 2400000a
    ldr      r2, [sb, #0x20]          @ 02015908 202099e5
    ldr      r0, [pc, #0xb0]          @ 0201590C b0009fe5 | ptr 0x0214619C
    str      r2, [sp, #0x14]          @ 02015910 14208de5
    ldr      r1, [sb, #0x28]          @ 02015914 281099e5
    add      r4, sp, #0x14            @ 02015918 14408de2
    sub      r1, r1, r2               @ 0201591C 021041e0
    str      r1, [sp, #0x18]          @ 02015920 18108de5
    ldr      r1, [r6, #0x48]          @ 02015924 481096e5
    ldr      r5, [r0]                 @ 02015928 005090e5
    sub      r1, r1, r2               @ 0201592C 021041e0
    str      r1, [sp, #0x1c]          @ 02015930 1c108de5
    ldr      r1, [sp, #4]             @ 02015934 04109de5
    mov      r0, r4                   @ 02015938 0400a0e1
    str      r1, [sp, #0x20]          @ 0201593C 20108de5
    mov      r1, #0x4000              @ 02015940 0119a0e3
    mov      r2, #0x8000              @ 02015944 0229a0e3
    mov      r3, #1                   @ 02015948 0130a0e3
    bl       sub_020159DC             @ 0201594C 220000eb
    ldr      r0, [r5, #4]             @ 02015950 040095e5
    cmp      r0, #0                   @ 02015954 000050e3
    beq      loc_02015984             @ 02015958 0900000a
    mov      r7, #0                   @ 0201595C 0070a0e3
loc_02015960:
    ldm      r5, {r1, r2}             @ 02015960 060095e8
    mov      r0, r4                   @ 02015964 0400a0e1
    mov      r3, r7                   @ 02015968 0730a0e1
    add      r2, r1, r2               @ 0201596C 022081e0
    bl       sub_020159DC             @ 02015970 190000eb
    add      r5, r5, #8               @ 02015974 085085e2
    ldr      r0, [r5, #4]             @ 02015978 040095e5
    cmp      r0, #0                   @ 0201597C 000050e3
    bne      loc_02015960             @ 02015980 f6ffff1a
loc_02015984:
    ldr      r1, [sb, #0x28]          @ 02015984 281099e5
    ldr      r2, [pc, #0x44]          @ 02015988 44209fe5 | ptr 0x02000A74
    ldr      r3, [r6, #0x48]          @ 0201598C 483096e5
    ldr      r0, [pc, #0x40]          @ 02015990 40009fe5
    sub      r1, r2, r1               @ 02015994 011042e0
    str      r0, [r3, r1]             @ 02015998 010083e7
loc_0201599C:
    ldr      r0, [sp, #0x10]          @ 0201599C 10009de5
    cmp      r0, #0                   @ 020159A0 000050e3
    beq      sub_020159B4             @ 020159A4 0200000a
    ldr      r1, [sp, #4]             @ 020159A8 04109de5
    mov      r0, sb                   @ 020159AC 0900a0e1
    bl       cache_mpu_02006154       @ 020159B0 e7c1ffeb

@ ======================================================================
@ sub_020159B4  [arm]  addr=0x020159B4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020159B4:
    .arm
    ldr      r0, [sp, #0x10]          @ 020159B4 10009de5
    add      sp, sp, #0x6c            @ 020159B8 6cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020159BC f08fbde8
    .word    0x0211BCB0          @ 020159C0
    .word    0x0214619C          @ 020159C4
    .word    0x0211BCC8          @ 020159C8
    .word    0x02FFFE00          @ 020159CC
    .word    0x021461A0          @ 020159D0
    .word    0x02000A74          @ 020159D4
    .word    0xE12FFF1E          @ 020159D8

@ ======================================================================
@ sub_020159DC  [arm]  addr=0x020159DC size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020159DC:
    .arm
    push     {r3, lr}                 @ 020159DC 08402de9
    mov      lr, r1                   @ 020159E0 01e0a0e1
    ldr      ip, [r0]                 @ 020159E4 00c090e5
    ldr      r1, [r0, #0xc]           @ 020159E8 0c1090e5
    cmp      lr, #0x4000              @ 020159EC 01095ee3
    movlo    lr, #0x4000              @ 020159F0 01e9a033
    cmp      r2, #0x8000              @ 020159F4 020952e3
    movhi    r2, #0x8000              @ 020159F8 0229a083
    cmp      lr, ip                   @ 020159FC 0c005ee1
    add      r1, ip, r1               @ 02015A00 01108ce0
    movlo    lr, ip                   @ 02015A04 0ce0a031
    cmp      r2, r1                   @ 02015A08 010052e1
    movhi    r2, r1                   @ 02015A0C 0120a081
    cmp      lr, r2                   @ 02015A10 02005ee1
    pophs    {r3, pc}                 @ 02015A14 0880bd28
    cmp      r3, #0                   @ 02015A18 000053e3
    beq      loc_02015A38             @ 02015A1C 0500000a
    ldr      r0, [r0, #8]             @ 02015A20 080090e5
    sub      r2, r2, lr               @ 02015A24 0e2042e0
    add      r0, r0, lr               @ 02015A28 0e0080e0
    mov      r1, #0                   @ 02015A2C 0010a0e3
    bl       mi_cpu_fill8             @ 02015A30 54c9ffeb
    pop      {r3, pc}                 @ 02015A34 0880bde8
loc_02015A38:
    ldr      r3, [r0, #4]             @ 02015A38 043090e5
    ldr      r1, [r0, #8]             @ 02015A3C 081090e5
    add      r0, r3, lr               @ 02015A40 0e0083e0
    add      r1, r1, lr               @ 02015A44 0e1081e0
    sub      r2, r2, lr               @ 02015A48 0e2042e0
    bl       mi_cpu_copy8             @ 02015A4C abc9ffeb
    pop      {r3, pc}                 @ 02015A50 0880bde8

@ ======================================================================
@ sub_02015A54  [arm]  addr=0x02015A54 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: os_disable_irq, sub_0201882C, os_restore_irq, sub_02015AB4
@   - Called from 0 known site(s)
@ ======================================================================
sub_02015A54:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02015A54 f0472de9
    mov      r7, r0                   @ 02015A58 0070a0e1
    mov      r6, r1                   @ 02015A5C 0160a0e1
    mov      sl, #0xff                @ 02015A60 ffa0a0e3
    bl       os_disable_irq           @ 02015A64 22c6ffeb
    mov      r4, r0                   @ 02015A68 0040a0e1
    bl       sub_0201882C             @ 02015A6C 6e0b00eb
    cmp      r0, #0                   @ 02015A70 000050e3
    bne      loc_02015A88             @ 02015A74 0300001a
    mov      r0, r4                   @ 02015A78 0400a0e1
    bl       os_restore_irq           @ 02015A7C 21c6ffeb
    mov      r0, #0                   @ 02015A80 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015A84 f087bde8
loc_02015A88:
    ldr      r0, [pc, #0x230]         @ 02015A88 30029fe5
    ldr      r0, [r0]                 @ 02015A8C 000090e5
    add      r1, r0, #0x1000          @ 02015A90 011a80e2
    ldrb     r1, [r1, #0x524]         @ 02015A94 2415d1e5
    add      r1, r1, #1               @ 02015A98 011081e2
    cmp      r1, #0x10                @ 02015A9C 100051e3
    ble      sub_02015AB4             @ 02015AA0 030000da
    mov      r0, r4                   @ 02015AA4 0400a0e1
    bl       os_restore_irq           @ 02015AA8 16c6ffeb
    mov      r0, #0                   @ 02015AAC 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015AB0 f087bde8

@ ======================================================================
@ sub_02015AB4  [arm]  addr=0x02015AB4 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015AB4:
    .arm
    ldr      r1, [pc, #0x208]         @ 02015AB4 08129fe5
    mov      r5, #0                   @ 02015AB8 0050a0e3

@ ======================================================================
@ sub_02015ABC  [arm]  addr=0x02015ABC size=0x210  category=unknown
@   - Uses multiply instructions
@   - Calls: os_restore_irq, sub_02015ABC, sub_02015CCC, mi_cpu_copy8, sub_02015EA0, sub_0201621C, memcpy_0201644C, sub_02018B28 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015ABC:
    .arm
    mla      r2, r5, r1, r0           @ 02015ABC 950122e0
    add      r2, r2, #0x1000          @ 02015AC0 012a82e2
    ldr      r3, [r2, #0xd40]         @ 02015AC4 403d92e5
    cmp      r3, r7                   @ 02015AC8 070053e1
    bne      loc_02015AE0             @ 02015ACC 0300001a
    mov      r0, r4                   @ 02015AD0 0400a0e1
    bl       os_restore_irq           @ 02015AD4 0bc6ffeb
    mov      r0, #0                   @ 02015AD8 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015ADC f087bde8
loc_02015AE0:
    ldrb     r2, [r2, #0xd52]         @ 02015AE0 522dd2e5
    cmp      r2, #0                   @ 02015AE4 000052e3
    moveq    sl, r5                   @ 02015AE8 05a0a001
    beq      loc_02015B00             @ 02015AEC 0300000a
    add      r2, r5, #1               @ 02015AF0 012085e2
    and      r5, r2, #0xff            @ 02015AF4 ff5002e2
    cmp      r5, #0x10                @ 02015AF8 100055e3
    blo      sub_02015ABC             @ 02015AFC eeffff3a
loc_02015B00:
    cmp      r5, #0x10                @ 02015B00 100055e3
    bne      loc_02015B18             @ 02015B04 0300001a
    mov      r0, r4                   @ 02015B08 0400a0e1
    bl       os_restore_irq           @ 02015B0C fdc5ffeb
    mov      r0, #0                   @ 02015B10 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015B14 f087bde8
loc_02015B18:
    ldr      r1, [pc, #0x1a4]         @ 02015B18 a4119fe5
    ldr      r8, [pc, #0x19c]         @ 02015B1C 9c819fe5
    mul      r5, sl, r1               @ 02015B20 9a0105e0
    add      r0, r0, r5               @ 02015B24 050080e0
    add      r0, r0, #0x1000          @ 02015B28 010a80e2
    str      r7, [r0, #0xd40]         @ 02015B2C 407d80e5
    ldr      r0, [r8]                 @ 02015B30 000098e5
    mov      r1, r6                   @ 02015B34 0610a0e1
    add      r0, r0, #0x388           @ 02015B38 e20f80e2
    add      r0, r0, #0x1400          @ 02015B3C 050b80e2
    add      sb, r0, r5               @ 02015B40 059080e0
    mov      r0, sb                   @ 02015B44 0900a0e1
    bl       sub_02015CCC             @ 02015B48 5f0000eb
    add      r0, r7, #0x1c            @ 02015B4C 1c0087e2
    add      r1, sb, #0xc4            @ 02015B50 c41089e2
    mov      r2, #0x20                @ 02015B54 2020a0e3
    bl       mi_cpu_copy8             @ 02015B58 68c9ffeb
    ldr      r0, [r8]                 @ 02015B5C 000098e5
    mov      r1, sb                   @ 02015B60 0910a0e1
    add      r0, r0, #0x12c           @ 02015B64 4b0f80e2
    add      r0, r0, #0x1c00          @ 02015B68 070b80e2
    add      r0, r0, r5               @ 02015B6C 050080e0
    bl       sub_02015EA0             @ 02015B70 ca0000eb
    cmp      r0, #0                   @ 02015B74 000050e3
    bne      loc_02015B8C             @ 02015B78 0300001a
    mov      r0, r4                   @ 02015B7C 0400a0e1
    bl       os_restore_irq           @ 02015B80 e0c5ffeb
    mov      r0, #0                   @ 02015B84 0000a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015B88 f087bde8
loc_02015B8C:
    ldr      r2, [r8]                 @ 02015B8C 002098e5
    mov      r1, r7                   @ 02015B90 0710a0e1
    add      r0, r2, #0x6c            @ 02015B94 6c0082e2
    add      r0, r0, #0x1800          @ 02015B98 060b80e2
    add      r0, r0, r5               @ 02015B9C 050080e0
    add      r2, r2, #0x1300          @ 02015BA0 132c82e2
    bl       sub_0201621C             @ 02015BA4 9c0100eb
    ldr      r0, [r8]                 @ 02015BA8 000098e5
    add      r0, r0, r5               @ 02015BAC 050080e0
    add      r0, r0, #0x1000          @ 02015BB0 010a80e2
    strb     sl, [r0, #0xd21]         @ 02015BB4 21adc0e5
    ldr      r0, [r8]                 @ 02015BB8 000098e5
    add      r0, r0, #0x6c            @ 02015BBC 6c0080e2
    add      r0, r0, #0x1800          @ 02015BC0 060b80e2
    add      r0, r0, r5               @ 02015BC4 050080e0
    bl       memcpy_0201644C          @ 02015BC8 1f0200eb
    ldr      r2, [pc, #0xf4]          @ 02015BCC f4209fe5
    ldr      r1, [r8]                 @ 02015BD0 001098e5
    ldrb     r0, [r2]                 @ 02015BD4 0000d2e5
    add      r1, r1, r5               @ 02015BD8 051081e0
    add      r1, r1, #0x1000          @ 02015BDC 011a81e2
    strb     r0, [r1, #0xd1f]         @ 02015BE0 1f0dc1e5
    ldr      r1, [r8]                 @ 02015BE4 001098e5
    mov      r3, #1                   @ 02015BE8 0130a0e3
    add      r1, r1, r5               @ 02015BEC 051081e0
    add      r1, r1, #0x1d00          @ 02015BF0 1d1c81e2
    strh     r3, [r1, #0x4e]          @ 02015BF4 be34c1e1
    ldr      r1, [r8]                 @ 02015BF8 001098e5
    add      r7, r6, #0x1e8           @ 02015BFC 7a7f86e2
    add      r1, r1, r5               @ 02015C00 051081e0
    add      r1, r1, #0x1000          @ 02015C04 011a81e2
    str      r6, [r1, #0xd44]         @ 02015C08 446d81e5
    ldr      r1, [r8]                 @ 02015C0C 001098e5
    add      r3, r6, #0x258           @ 02015C10 963f86e2
    add      r1, r1, r5               @ 02015C14 051081e0
    add      r1, r1, #0x1000          @ 02015C18 011a81e2
    str      r7, [r1, #0xd54]         @ 02015C1C 547d81e5
    ldr      r1, [r8]                 @ 02015C20 001098e5
    add      r6, r0, #1               @ 02015C24 016080e2
    add      r0, r1, r5               @ 02015C28 050081e0
    add      r0, r0, #0x1000          @ 02015C2C 010a80e2
    str      r3, [r0, #0xd58]         @ 02015C30 583d80e5
    ldr      r0, [r8]                 @ 02015C34 000098e5
    strb     r6, [r2]                 @ 02015C38 0060c2e5
    add      r0, r0, r5               @ 02015C3C 050080e0
    add      r0, r0, #0x1000          @ 02015C40 010a80e2
    ldr      r0, [r0, #0xd54]         @ 02015C44 540d90e5
    ldr      r0, [r0, #0x6c]          @ 02015C48 6c0090e5
    cmp      r0, #0                   @ 02015C4C 000050e3
    beq      loc_02015C84             @ 02015C50 0b00000a
    bl       sub_02018B28             @ 02015C54 b30b00eb
    cmp      r0, #0                   @ 02015C58 000050e3
    bne      loc_02015C84             @ 02015C5C 0800001a
    ldr      r0, [r8]                 @ 02015C60 000098e5
    add      r0, r0, #0xce0           @ 02015C64 ce0e80e2
    add      r0, r0, #0x7000          @ 02015C68 070a80e2
    bl       sub_02018B44             @ 02015C6C b40b00eb
    ldr      r0, [r8]                 @ 02015C70 000098e5
    mov      r1, #0x800               @ 02015C74 021ba0e3
    add      r0, r0, #0x4e0           @ 02015C78 4e0e80e2
    add      r0, r0, #0x7000          @ 02015C7C 070a80e2
    bl       sub_02018AA8             @ 02015C80 880b00eb
loc_02015C84:
    ldr      r2, [pc, #0x34]          @ 02015C84 34209fe5
    mov      r6, #1                   @ 02015C88 0160a0e3
    ldr      r1, [r2]                 @ 02015C8C 001092e5
    mov      r0, r4                   @ 02015C90 0400a0e1
    add      r1, r1, r5               @ 02015C94 051081e0
    add      r1, r1, #0x1000          @ 02015C98 011a81e2
    strb     r6, [r1, #0xd52]         @ 02015C9C 526dc1e5
    ldr      r1, [r2]                 @ 02015CA0 001092e5
    add      r1, r1, #0x1000          @ 02015CA4 011a81e2
    ldrb     r2, [r1, #0x524]         @ 02015CA8 2425d1e5
    add      r2, r2, #1               @ 02015CAC 012082e2
    strb     r2, [r1, #0x524]         @ 02015CB0 2425c1e5
    bl       os_restore_irq           @ 02015CB4 93c5ffeb
    mov      r0, r6                   @ 02015CB8 0600a0e1
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015CBC f087bde8
    .word    0x0215F9C0          @ 02015CC0
    .word    0x000005D4          @ 02015CC4
    .word    0x0215F904          @ 02015CC8

@ ======================================================================
@ sub_02015CCC  [arm]  addr=0x02015CCC size=0x34  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015CCC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02015CCC f8432de9
    mov      r4, r1                   @ 02015CD0 0140a0e1
    mov      r5, r0                   @ 02015CD4 0050a0e1
    mov      r2, #0x22c0000           @ 02015CD8 8b27a0e3
    ldr      r1, [r4, #0x24]          @ 02015CDC 241094e5
    str      r2, [sp]                 @ 02015CE0 00208de5
    ldr      r0, [r4, #0x34]          @ 02015CE4 340094e5
    ldr      r7, [pc, #0x4c]          @ 02015CE8 4c709fe5 | ptr 0x0211BCA4
    str      r1, [r5]                 @ 02015CEC 001085e5
    str      r0, [r5, #4]             @ 02015CF0 040085e5
    add      r8, r5, #0xc             @ 02015CF4 0c8085e2
    mov      sb, #0                   @ 02015CF8 0090a0e3
    add      r6, sp, #0               @ 02015CFC 00608de2

@ ======================================================================
@ sub_02015D00  [arm]  addr=0x02015D00 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02015D40, sub_02015D00, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015D00:
    .arm
    mov      r0, r4                   @ 02015D00 0400a0e1
    mov      r1, r7                   @ 02015D04 0710a0e1
    mov      r2, r8                   @ 02015D08 0820a0e1
    mov      r3, r6                   @ 02015D0C 0630a0e1
    bl       cache_mpu_02015D40       @ 02015D10 0a0000eb
    add      sb, sb, #1               @ 02015D14 019089e2
    cmp      sb, #3                   @ 02015D18 030059e3
    add      r8, r8, #0x10            @ 02015D1C 108088e2
    add      r7, r7, #4               @ 02015D20 047087e2
    blt      sub_02015D00             @ 02015D24 f5ffffba
    add      r0, r4, #0x160           @ 02015D28 160e84e2
    add      r1, r5, #0x3c            @ 02015D2C 3c1085e2
    mov      r2, #0x88                @ 02015D30 8820a0e3
    bl       mi_cpu_copy8             @ 02015D34 f1c8ffeb
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 02015D38 f883bde8
    .word    0x0211BCA4          @ 02015D3C

@ ======================================================================
@ cache_mpu_02015D40  [arm]  addr=0x02015D40 size=0x70  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02015DB0
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015D40:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02015D40 f8402de9
    ldr      r1, [r1]                 @ 02015D44 001091e5
    mov      r7, r0                   @ 02015D48 0070a0e1
    mov      r6, r2                   @ 02015D4C 0260a0e1
    mov      r5, r3                   @ 02015D50 0350a0e1
    cmp      r1, #0                   @ 02015D54 000051e3
    beq      loc_02015D70             @ 02015D58 0400000a
    cmp      r1, #1                   @ 02015D5C 010051e3
    beq      loc_02015DB8             @ 02015D60 1400000a
    cmp      r1, #2                   @ 02015D64 020051e3
    beq      loc_02015E74             @ 02015D68 4100000a
    pop      {r3, r4, r5, r6, r7, pc} @ 02015D6C f880bde8
loc_02015D70:
    ldr      r2, [r7, #0x28]          @ 02015D70 282097e5
    cmp      r2, #0x2000000           @ 02015D74 020452e3
    blo      cache_mpu_02015DB0       @ 02015D78 0c00003a
    cmp      r2, #0x22c0000           @ 02015D7C 8b0752e3
    bhs      cache_mpu_02015DB0       @ 02015D80 0a00002a
    ldr      r1, [r7, #0x2c]          @ 02015D84 2c1097e5
    add      r0, r2, r1               @ 02015D88 010082e0
    cmp      r0, #0x22c0000           @ 02015D8C 8b0750e3
    bhi      cache_mpu_02015DB0       @ 02015D90 0600008a
    ldr      r0, [r6, #0xc]           @ 02015D94 0c0096e5
    str      r1, [r6, #8]             @ 02015D98 081086e5
    bic      r0, r0, #1               @ 02015D9C 0100c0e3
    str      r2, [r6, #4]             @ 02015DA0 042086e5
    str      r2, [r6]                 @ 02015DA4 002086e5
    str      r0, [r6, #0xc]           @ 02015DA8 0c0086e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02015DAC f880bde8

@ ======================================================================
@ cache_mpu_02015DB0  [arm]  addr=0x02015DB0 size=0x50  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4, sub_02015E00, cache_mpu_02015E2C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015DB0:
    .arm
    bl       cache_mpu_020076A4       @ 02015DB0 3bc6ffeb
    pop      {r3, r4, r5, r6, r7, pc} @ 02015DB4 f880bde8
loc_02015DB8:
    ldr      ip, [r7, #0x38]          @ 02015DB8 38c097e5
    ldr      r1, [r7, #0x3c]          @ 02015DBC 3c1097e5
    mov      r2, #0                   @ 02015DC0 0020a0e3
    mov      r4, r2                   @ 02015DC4 0240a0e1
    cmp      ip, #0x2000000           @ 02015DC8 02045ce3
    add      r3, ip, r1               @ 02015DCC 01308ce0
    blo      sub_02015E00             @ 02015DD0 0a00003a
    ldr      r0, [pc, #0xb8]          @ 02015DD4 b8009fe5
    cmp      ip, r0                   @ 02015DD8 00005ce1
    bhs      sub_02015E00             @ 02015DDC 0700002a
    cmp      r3, #0x2300000           @ 02015DE0 230653e3
    bls      cache_mpu_02015E2C       @ 02015DE4 1000009a
    cmp      r3, r0                   @ 02015DE8 000053e1
    bhs      loc_02015DFC             @ 02015DEC 0200002a
    cmp      r1, #0x40000             @ 02015DF0 010751e3
    movls    r4, #1                   @ 02015DF4 0140a093
    bls      cache_mpu_02015E2C       @ 02015DF8 0b00009a
loc_02015DFC:
    b        sub_02015E28             @ 02015DFC 090000ea

@ ======================================================================
@ sub_02015E00  [arm]  addr=0x02015E00 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02015E28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015E00:
    .arm
    ldr      r1, [pc, #0x90]          @ 02015E00 90109fe5
    cmp      ip, r1                   @ 02015E04 01005ce1
    blo      sub_02015E28             @ 02015E08 0600003a
    add      r0, r1, #0x17000         @ 02015E0C 170a81e2
    cmp      ip, r0                   @ 02015E10 00005ce1
    bhs      sub_02015E28             @ 02015E14 0300002a
    cmp      r3, r0                   @ 02015E18 000053e1
    movls    r4, #1                   @ 02015E1C 0140a093
    movhi    r2, #1                   @ 02015E20 0120a083
    b        cache_mpu_02015E2C       @ 02015E24 000000ea

@ ======================================================================
@ sub_02015E28  [arm]  addr=0x02015E28 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015E28:
    .arm
    mov      r2, #1                   @ 02015E28 0120a0e3

@ ======================================================================
@ cache_mpu_02015E2C  [arm]  addr=0x02015E2C size=0x74  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020076A4
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02015E2C:
    .arm
    cmp      r2, #1                   @ 02015E2C 010052e3
    bne      loc_02015E38             @ 02015E30 0000001a
    bl       cache_mpu_020076A4       @ 02015E34 1ac6ffeb
loc_02015E38:
    ldr      r1, [r7, #0x3c]          @ 02015E38 3c1097e5
    ldr      r0, [r7, #0x38]          @ 02015E3C 380097e5
    cmp      r4, #0                   @ 02015E40 000054e3
    stmib    r6, {r0, r1}             @ 02015E44 030086e9
    streq    r0, [r6]                 @ 02015E48 00008605
    ldrne    r0, [r5]                 @ 02015E4C 00009515
    strne    r0, [r6]                 @ 02015E50 00008615
    ldrne    r0, [r5]                 @ 02015E54 00009515
    addne    r0, r0, r1               @ 02015E58 01008010
    strne    r0, [r5]                 @ 02015E5C 00008515
    ldr      r0, [r6, #0xc]           @ 02015E60 0c0096e5
    bic      r0, r0, #1               @ 02015E64 0100c0e3
    orr      r0, r0, #1               @ 02015E68 010080e3
    str      r0, [r6, #0xc]           @ 02015E6C 0c0086e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02015E70 f880bde8
loc_02015E74:
    ldr      r0, [r6, #0xc]           @ 02015E74 0c0096e5
    ldr      r1, [pc, #0x1c]          @ 02015E78 1c109fe5
    mov      r2, #0x160               @ 02015E7C 162ea0e3
    stmib    r6, {r1, r2}             @ 02015E80 060086e9
    bic      r0, r0, #1               @ 02015E84 0100c0e3
    str      r1, [r6]                 @ 02015E88 001086e5
    str      r0, [r6, #0xc]           @ 02015E8C 0c0086e5
    pop      {r3, r4, r5, r6, r7, pc} @ 02015E90 f880bde8
    .word    0x023FE800          @ 02015E94
    .word    0x037F8000          @ 02015E98
    .word    0x027FFE00          @ 02015E9C

@ ======================================================================
@ sub_02015EA0  [arm]  addr=0x02015EA0 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015EA0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02015EA0 f0472de9
    mov      sl, r0                   @ 02015EA4 00a0a0e1
    add      r6, sl, #0xc             @ 02015EA8 0c608ae2
    cmp      r1, #0                   @ 02015EAC 000051e3
    mov      r0, #0                   @ 02015EB0 0000a0e3
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015EB4 f087bd08
    mov      r2, r0                   @ 02015EB8 0020a0e1

@ ======================================================================
@ sub_02015EBC  [arm]  addr=0x02015EBC size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02015EBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015EBC:
    .arm
    str      r0, [sl, r2, lsl #2]     @ 02015EBC 02018ae7
    add      r3, r1, r2, lsl #4       @ 02015EC0 023281e0
    add      r2, r2, #1               @ 02015EC4 012082e2
    ldr      r3, [r3, #0x14]          @ 02015EC8 143093e5
    and      r2, r2, #0xff            @ 02015ECC ff2002e2
    cmp      r2, #3                   @ 02015ED0 030052e3
    add      r0, r0, r3               @ 02015ED4 030080e0
    blo      sub_02015EBC             @ 02015ED8 f7ffff3a
    mov      sb, #0                   @ 02015EDC 0090a0e3
    ldr      r4, [pc, #0x80]          @ 02015EE0 80409fe5
    strh     sb, [r6]                 @ 02015EE4 b090c6e1
    add      r5, r1, #0xc             @ 02015EE8 0c5081e2

@ ======================================================================
@ sub_02015EEC  [arm]  addr=0x02015EEC size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: divmod_u32, sub_020160CC, sub_02015EEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015EEC:
    .arm
    ldr      r0, [r4]                 @ 02015EEC 000094e5
    add      r7, r5, sb, lsl #4       @ 02015EF0 097285e0
    add      r0, r0, #0x1000          @ 02015EF4 010a80e2
    ldr      r1, [r0, #0x318]         @ 02015EF8 181390e5
    ldr      r8, [r7, #8]             @ 02015EFC 088097e5
    add      r0, r8, r1               @ 02015F00 010088e0
    sub      r0, r0, #1               @ 02015F04 010040e2
    bl       divmod_u32               @ 02015F08 993800eb
    lsl      r1, sb, #1               @ 02015F0C 8910a0e1
    ldrh     r3, [r6, r1]             @ 02015F10 b13096e1
    lsl      r2, r0, #0x10            @ 02015F14 0028a0e1
    ldr      r1, [r7, #4]             @ 02015F18 041097e5
    add      r2, r3, r2, lsr #16      @ 02015F1C 222883e0
    lsl      r3, r2, #0x10            @ 02015F20 0238a0e1
    mov      r0, sb                   @ 02015F24 0900a0e1
    mov      r2, r8                   @ 02015F28 0820a0e1
    lsr      r7, r3, #0x10            @ 02015F2C 2378a0e1
    bl       sub_020160CC             @ 02015F30 650000eb
    cmp      r0, #0                   @ 02015F34 000050e3
    moveq    r0, #0                   @ 02015F38 0000a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015F3C f087bd08
    cmp      sb, #2                   @ 02015F40 020059e3
    addlo    r0, r6, sb, lsl #1       @ 02015F44 89008630
    strhlo   r7, [r0, #2]             @ 02015F48 b270c031
    add      r0, sb, #1               @ 02015F4C 010089e2
    and      sb, r0, #0xff            @ 02015F50 ff9000e2
    strhhs   r7, [sl, #0x12]          @ 02015F54 b271ca21
    cmp      sb, #3                   @ 02015F58 030059e3
    blo      sub_02015EEC             @ 02015F5C e2ffff3a
    mov      r0, #1                   @ 02015F60 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02015F64 f087bde8
    .word    0x0215F9C0          @ 02015F68

@ ======================================================================
@ sub_02015F6C  [arm]  addr=0x02015F6C size=0xB4  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 1 known site(s)
@ ======================================================================
sub_02015F6C:
    .arm
    push     {r3, r4, r5, lr}         @ 02015F6C 38402de9
    ldrh     r4, [r1, #0x12]          @ 02015F70 b241d1e1
    cmp      r2, r4                   @ 02015F74 040052e1
    movhs    r0, #0                   @ 02015F78 0000a023
    pophs    {r3, r4, r5, pc}         @ 02015F7C 3880bd28
    mov      ip, #2                   @ 02015F80 02c0a0e3
loc_02015F84:
    add      r4, r1, ip, lsl #1       @ 02015F84 8c4081e0
    ldrh     r4, [r4, #0xc]           @ 02015F88 bc40d4e1
    cmp      r2, r4                   @ 02015F8C 040052e1
    bhs      loc_02015FA4             @ 02015F90 0300002a
    sub      r4, ip, #1               @ 02015F94 01404ce2
    lsl      ip, r4, #0x18            @ 02015F98 04cca0e1
    asrs     ip, ip, #0x18            @ 02015F9C 4cccb0e1
    bpl      loc_02015F84             @ 02015FA0 f7ffff5a
loc_02015FA4:
    cmp      ip, #0                   @ 02015FA4 00005ce3
    movlt    r0, #0                   @ 02015FA8 0000a0b3
    poplt    {r3, r4, r5, pc}         @ 02015FAC 3880bdb8
    ldr      r4, [pc, #0x64]          @ 02015FB0 64409fe5
    add      r5, r1, ip, lsl #1       @ 02015FB4 8c5081e0
    ldr      lr, [r4]                 @ 02015FB8 00e094e5
    ldrh     r5, [r5, #0xc]           @ 02015FBC bc50d5e1
    add      lr, lr, #0x1000          @ 02015FC0 01ea8ee2
    ldr      lr, [lr, #0x318]         @ 02015FC4 18e39ee5
    sub      r5, r2, r5               @ 02015FC8 055042e0
    mul      r2, r5, lr               @ 02015FCC 950e02e0
    add      r3, r3, #0xc             @ 02015FD0 0c3083e2
    add      r5, r3, ip, lsl #4       @ 02015FD4 0c5283e0
    ldr      r3, [r5, #8]             @ 02015FD8 083095e5
    sub      lr, r3, r2               @ 02015FDC 02e043e0
    str      lr, [r0, #4]             @ 02015FE0 04e080e5
    ldr      r3, [r4]                 @ 02015FE4 003094e5
    add      r3, r3, #0x1000          @ 02015FE8 013a83e2
    ldr      r3, [r3, #0x318]         @ 02015FEC 183393e5
    cmp      lr, r3                   @ 02015FF0 03005ee1
    strhi    r3, [r0, #4]             @ 02015FF4 04308085
    ldr      r1, [r1, ip, lsl #2]     @ 02015FF8 0c1191e7
    add      r1, r2, r1               @ 02015FFC 011082e0
    str      r1, [r0, #8]             @ 02016000 081080e5
    ldr      r1, [r5]                 @ 02016004 001095e5
    add      r1, r2, r1               @ 02016008 011082e0
    str      r1, [r0]                 @ 0201600C 001080e5
    strb     ip, [r0, #0xc]           @ 02016010 0cc0c0e5
    mov      r0, #1                   @ 02016014 0100a0e3
    pop      {r3, r4, r5, pc}         @ 02016018 3880bde8
    .word    0x0215F9C0          @ 0201601C

@ ======================================================================
@ sub_02016020  [arm]  addr=0x02016020 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020160BC, sub_02016098
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016020:
    .arm
    ldr      r3, [pc, #0x9c]          @ 02016020 9c309fe5 | ptr 0x0211BCA4
    ldr      r0, [r3, r0, lsl #2]     @ 02016024 000193e7
    cmp      r0, #0                   @ 02016028 000050e3
    beq      loc_02016064             @ 0201602C 0c00000a
    cmp      r0, #1                   @ 02016030 010050e3
    beq      loc_02016080             @ 02016034 1100000a
    cmp      r0, #2                   @ 02016038 020050e3
    bne      loc_020160B4             @ 0201603C 1c00001a
    ldr      r0, [pc, #0x80]          @ 02016040 80009fe5
    cmp      r1, r0                   @ 02016044 000051e1
    blo      thunk_020160BC           @ 02016048 1b00003a
    add      r1, r1, r2               @ 0201604C 021081e0
    add      r0, r0, #0x160           @ 02016050 160e80e2
    cmp      r1, r0                   @ 02016054 000051e1
    bhi      thunk_020160BC           @ 02016058 1700008a
    mov      r0, #1                   @ 0201605C 0100a0e3
    bx       lr                       @ 02016060 1eff2fe1
loc_02016064:
    cmp      r1, #0x2000000           @ 02016064 020451e3
    blo      thunk_020160BC           @ 02016068 1300003a
    add      r0, r1, r2               @ 0201606C 020081e0
    cmp      r0, #0x22c0000           @ 02016070 8b0750e3
    bhi      thunk_020160BC           @ 02016074 1000008a
    mov      r0, #1                   @ 02016078 0100a0e3
    bx       lr                       @ 0201607C 1eff2fe1
loc_02016080:
    cmp      r1, #0x22c0000           @ 02016080 8b0751e3
    blo      sub_02016098             @ 02016084 0300003a
    add      r0, r1, r2               @ 02016088 020081e0
    cmp      r0, #0x2300000           @ 0201608C 230650e3
    movls    r0, #1                   @ 02016090 0100a093
    bxls     lr                       @ 02016094 1eff2f91

@ ======================================================================
@ sub_02016098  [arm]  addr=0x02016098 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020160BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016098:
    .arm
    cmp      r1, #0x2000000           @ 02016098 020451e3
    blo      thunk_020160BC           @ 0201609C 0600003a
    add      r0, r1, r2               @ 020160A0 020081e0
    cmp      r0, #0x2300000           @ 020160A4 230650e3
    bhi      thunk_020160BC           @ 020160A8 0300008a
    mov      r0, #1                   @ 020160AC 0100a0e3
    bx       lr                       @ 020160B0 1eff2fe1
loc_020160B4:
    mov      r0, #0                   @ 020160B4 0000a0e3
    bx       lr                       @ 020160B8 1eff2fe1

@ ======================================================================
@ thunk_020160BC  [arm]  addr=0x020160BC size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020160BC:
    .arm
    mov      r0, #0                   @ 020160BC 0000a0e3
    bx       lr                       @ 020160C0 1eff2fe1
    .word    0x0211BCA4          @ 020160C4
    .word    0x027FFE00          @ 020160C8

@ ======================================================================
@ sub_020160CC  [arm]  addr=0x020160CC size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02016020, sub_02016150
@   - Called from 1 known site(s)
@ ======================================================================
sub_020160CC:
    .arm
    push     {r3, lr}                 @ 020160CC 08402de9
    ldr      r3, [pc, #0xb4]          @ 020160D0 b4309fe5 | ptr 0x0211BCA4
    ldr      r3, [r3, r0, lsl #2]     @ 020160D4 003193e7
    cmp      r3, #0                   @ 020160D8 000053e3
    beq      loc_020160F0             @ 020160DC 0300000a
    cmp      r3, #1                   @ 020160E0 010053e3
    beq      loc_020160F8             @ 020160E4 0300000a
    cmp      r3, #2                   @ 020160E8 020053e3
    bne      loc_0201617C             @ 020160EC 2200001a
loc_020160F0:
    bl       sub_02016020             @ 020160F0 caffffeb
    pop      {r3, pc}                 @ 020160F4 0880bde8
loc_020160F8:
    cmp      r1, #0x2000000           @ 020160F8 020451e3
    blo      sub_02016150             @ 020160FC 1300003a
    ldr      r0, [pc, #0x88]          @ 02016100 88009fe5
    cmp      r1, r0                   @ 02016104 000051e1
    bhs      sub_02016150             @ 02016108 1000002a
    cmp      r1, #0x2300000           @ 0201610C 230651e3
    add      r1, r1, r2               @ 02016110 021081e0
    bhs      loc_02016124             @ 02016114 0200002a
    cmp      r1, #0x2300000           @ 02016118 230651e3
    movhi    r0, #0                   @ 0201611C 0000a083
    pophi    {r3, pc}                 @ 02016120 0880bd88
loc_02016124:
    cmp      r1, #0x2300000           @ 02016124 230651e3
    movls    r0, #1                   @ 02016128 0100a093
    popls    {r3, pc}                 @ 0201612C 0880bd98
    ldr      r0, [pc, #0x58]          @ 02016130 58009fe5
    cmp      r1, r0                   @ 02016134 000051e1
    bhs      loc_02016148             @ 02016138 0200002a
    cmp      r2, #0x40000             @ 0201613C 010752e3
    movls    r0, #1                   @ 02016140 0100a093
    popls    {r3, pc}                 @ 02016144 0880bd98
loc_02016148:
    mov      r0, #0                   @ 02016148 0000a0e3
    pop      {r3, pc}                 @ 0201614C 0880bde8

@ ======================================================================
@ sub_02016150  [arm]  addr=0x02016150 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02016184
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016150:
    .arm
    ldr      r3, [pc, #0x3c]          @ 02016150 3c309fe5
    cmp      r1, r3                   @ 02016154 030051e1
    blo      sub_02016184             @ 02016158 0900003a
    add      r0, r3, #0x17000         @ 0201615C 170a83e2
    cmp      r1, r0                   @ 02016160 000051e1
    bhs      sub_02016184             @ 02016164 0600002a
    add      r1, r1, r2               @ 02016168 021081e0
    cmp      r1, r0                   @ 0201616C 000051e1
    movls    r0, #1                   @ 02016170 0100a093
    movhi    r0, #0                   @ 02016174 0000a083
    pop      {r3, pc}                 @ 02016178 0880bde8
loc_0201617C:
    mov      r0, #0                   @ 0201617C 0000a0e3
    pop      {r3, pc}                 @ 02016180 0880bde8

@ ======================================================================
@ sub_02016184  [arm]  addr=0x02016184 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02016184:
    .arm
    mov      r0, #0                   @ 02016184 0000a0e3
    pop      {r3, pc}                 @ 02016188 0880bde8
    .word    0x0211BCA4          @ 0201618C
    .word    0x023FE800          @ 02016190
    .word    0x037F8000          @ 02016194

@ ======================================================================
@ cache_mpu_02016198  [arm]  addr=0x02016198 size=0x38  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02006154, thunk_02006178, sub_020186BC
@   - Called from 3 known site(s)
@ ======================================================================
cache_mpu_02016198:
    .arm
    push     {r4, r5, r6, lr}         @ 02016198 70402de9
    mov      r6, r0                   @ 0201619C 0060a0e1
    mov      r4, r2                   @ 020161A0 0240a0e1
    add      r2, r6, #0x1f            @ 020161A4 1f2086e2
    mov      r5, r1                   @ 020161A8 0150a0e1
    mov      r0, r4                   @ 020161AC 0400a0e1
    bic      r1, r2, #0x1f            @ 020161B0 1f10c2e3
    bl       cache_mpu_02006154       @ 020161B4 e6bfffeb
    bl       thunk_02006178           @ 020161B8 eebfffeb
    mov      r0, r4                   @ 020161BC 0400a0e1
    mov      r1, r6                   @ 020161C0 0610a0e1
    mov      r2, r5                   @ 020161C4 0520a0e1
    bl       sub_020186BC             @ 020161C8 3b0900eb
    pop      {r4, r5, r6, pc}         @ 020161CC 7080bde8

