@ FILE 102_cache_mpu_0211290E.s  addr=0x0211290E-0x02114840  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_0211290E  [thumb]  addr=0x0211290E size=0xDA  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211290E:
    .thumb
    push     {r1, r2, r6, r7, lr}     @ 0211290E c6b5
    ands     r0, r0                   @ 02112910 0040
    b        loc_02112430             @ 02112912 8de5
    .word    0xE1D613DA          @ 02112914
    .word    0xEAFFFFAC          @ 02112918
    .word    0xE5900000          @ 0211291C
    .word    0xE1D000D3          @ 02112920
    .word    0xE3500000          @ 02112924
    .word    0xEA00001E          @ 02112928
    .word    0xE5900000          @ 0211292C
    .word    0xE1D000D3          @ 02112930
    .word    0xE3500001          @ 02112934
    .word    0xEA00001A          @ 02112938
    .word    0xE5900000          @ 0211293C
    .word    0xE1D000D3          @ 02112940
    .word    0xE3500002          @ 02112944
    .word    0xEA000016          @ 02112948
    .word    0xE5900000          @ 0211294C
    .word    0xE1D000D3          @ 02112950
    .word    0xE3500003          @ 02112954
    .word    0xEA000012          @ 02112958
    .word    0xE5900000          @ 0211295C
    .word    0xE1D000D3          @ 02112960
    .word    0xE3500004          @ 02112964
    .word    0xEA00000E          @ 02112968
    .word    0xE5900000          @ 0211296C
    .word    0xE1D000D3          @ 02112970
    .word    0xE3500005          @ 02112974
    .word    0xEA00000A          @ 02112978
    .word    0xE5900000          @ 0211297C
    .word    0xE1D000D3          @ 02112980
    .word    0xE3500006          @ 02112984
    .word    0xEA000006          @ 02112988
    .word    0xE5900000          @ 0211298C
    .word    0xE1D000D3          @ 02112990
    .word    0xE3500007          @ 02112994
    .word    0xEA000002          @ 02112998
    .word    0xE5900000          @ 0211299C
    .word    0xE1D000D3          @ 021129A0
    .word    0xE3500008          @ 021129A4
    .word    0xE1D614B4          @ 021129A8
    .word    0x01A07087          @ 021129AC
    .word    0xE1A00807          @ 021129B0
    .word    0xE0810820          @ 021129B4
    .word    0xE1C604B4          @ 021129B8
    .word    0xEA000001          @ 021129BC
    .word    0xE1A00007          @ 021129C0
    .word    0xEBFE6B9C          @ 021129C4
    .arm
loc_021129C8:
    ldrh     r1, [r6, #0x44]          @ 021129C8 b414d6e1
    ldr      r0, [pc, #0x10]          @ 021129CC 10009fe5
    cmp      r1, r0                   @ 021129D0 000051e1
    strhhi   r0, [r6, #0x44]          @ 021129D4 b404c681
    add      sp, sp, #4               @ 021129D8 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 021129DC f881bde8
    .word    0x0000270F          @ 021129E0
    .word    0x00007530          @ 021129E4

@ ======================================================================
@ sub_021129E8  [arm]  addr=0x021129E8 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02113FA8, sub_020AF030, sub_02114604, sub_020AEFF0, sub_02112B68, event_flag_set
@   - Called from 2 known site(s)
@ ======================================================================
sub_021129E8:
    .arm
    push     {r4, lr}                 @ 021129E8 10402de9
    mov      r4, r0                   @ 021129EC 0040a0e1
    bl       sub_02113FA8             @ 021129F0 6c0500eb
    cmp      r0, #0                   @ 021129F4 000050e3
    popeq    {r4, pc}                 @ 021129F8 1080bd08
    bl       sub_020AF030             @ 021129FC 8b71feeb
    cmp      r0, #0                   @ 02112A00 000050e3
    moveq    r0, #0xc8                @ 02112A04 c800a003
    streq    r0, [r4, #0x24]          @ 02112A08 24008405
    popeq    {r4, pc}                 @ 02112A0C 1080bd08
    mov      r0, #1                   @ 02112A10 0100a0e3
    bl       sub_02114604             @ 02112A14 fa0600eb
    bl       sub_020AEFF0             @ 02112A18 7471feeb
    bl       sub_02112B68             @ 02112A1C 510000eb
    mov      r0, #0xbe                @ 02112A20 be00a0e3
    bl       event_flag_set           @ 02112A24 8c69feeb
    ldr      r0, [r4, #0x1c]          @ 02112A28 1c0094e5
    orr      r0, r0, #0x20            @ 02112A2C 200080e3
    str      r0, [r4, #0x1c]          @ 02112A30 1c0084e5
    pop      {r4, pc}                 @ 02112A34 1080bde8

@ ======================================================================
@ sub_02112A38  [arm]  addr=0x02112A38 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C, sub_02112A70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112A38:
    .arm
    push     {r3, r4, r5, lr}         @ 02112A38 38402de9
    bl       sub_020AE81C             @ 02112A3C 766ffeeb
    mov      r5, r0                   @ 02112A40 0050a0e1
    cmp      r5, #0                   @ 02112A44 000055e3
    mov      r4, #0                   @ 02112A48 0040a0e3
    ble      sub_02112A70             @ 02112A4C 070000da

@ ======================================================================
@ sub_02112A50  [arm]  addr=0x02112A50 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE8B8, sub_02112A50
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112A50:
    .arm
    mov      r0, r4                   @ 02112A50 0400a0e1
    bl       sub_020AE8B8             @ 02112A54 976ffeeb
    ldr      r1, [r0]                 @ 02112A58 001090e5
    add      r4, r4, #1               @ 02112A5C 014084e2
    bic      r1, r1, #4               @ 02112A60 0410c1e3
    str      r1, [r0]                 @ 02112A64 001080e5
    cmp      r4, r5                   @ 02112A68 050054e1
    blt      sub_02112A50             @ 02112A6C f7ffffba

@ ======================================================================
@ sub_02112A70  [arm]  addr=0x02112A70 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112A70:
    .arm
    mov      r5, #0                   @ 02112A70 0050a0e3
    mov      r4, #0xc                 @ 02112A74 0c40a0e3

@ ======================================================================
@ sub_02112A78  [arm]  addr=0x02112A78 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ADE28, sub_020AEB0C, sub_02112A78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112A78:
    .arm
    mov      r0, r5                   @ 02112A78 0500a0e1
    bl       sub_020ADE28             @ 02112A7C e96cfeeb
    cmp      r1, #0                   @ 02112A80 000051e3
    cmpeq    r0, #0                   @ 02112A84 00005003
    beq      loc_02112A94             @ 02112A88 0100000a
    mov      r2, r4                   @ 02112A8C 0420a0e1
    bl       sub_020AEB0C             @ 02112A90 1d70feeb
loc_02112A94:
    add      r5, r5, #1               @ 02112A94 015085e2
    cmp      r5, #0x28                @ 02112A98 280055e3
    blt      sub_02112A78             @ 02112A9C f5ffffba
    pop      {r3, r4, r5, pc}         @ 02112AA0 3880bde8

@ ======================================================================
@ sub_02112AA4  [arm]  addr=0x02112AA4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C, sub_02112B20
@   - Called from 2 known site(s)
@ ======================================================================
sub_02112AA4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02112AA4 f0472de9
    bl       sub_020AE81C             @ 02112AA8 5b6ffeeb
    mov      r8, r0                   @ 02112AAC 0080a0e1
    cmp      r8, #0                   @ 02112AB0 000058e3
    mov      r6, #0                   @ 02112AB4 0060a0e3
    ble      sub_02112B20             @ 02112AB8 180000da
    mov      sl, #5                   @ 02112ABC 05a0a0e3
    mov      r5, r6                   @ 02112AC0 0650a0e1

@ ======================================================================
@ sub_02112AC4  [arm]  addr=0x02112AC4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112AC4:
    .arm
    mov      r7, r5                   @ 02112AC4 0570a0e1

@ ======================================================================
@ sub_02112AC8  [arm]  addr=0x02112AC8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE948, digimon_find_by_uid, sub_020AE1D0, sub_02112AC8, sub_02112AC4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112AC8:
    .arm
    mov      r0, r6                   @ 02112AC8 0600a0e1
    mov      r1, r7                   @ 02112ACC 0710a0e1
    bl       sub_020AE948             @ 02112AD0 9c6ffeeb
    mov      sb, r1                   @ 02112AD4 0190a0e1
    mov      r4, r0                   @ 02112AD8 0040a0e1
    cmp      sb, #0                   @ 02112ADC 000059e3
    cmpeq    r4, #0                   @ 02112AE0 00005403
    beq      loc_02112B08             @ 02112AE4 0700000a
    bl       digimon_find_by_uid      @ 02112AE8 ef6cfeeb
    ldr      r0, [r0, #0x24]          @ 02112AEC 240090e5
    tst      r0, #5                   @ 02112AF0 050010e3
    bne      loc_02112B08             @ 02112AF4 0300001a
    mov      r0, r4                   @ 02112AF8 0400a0e1
    mov      r1, sb                   @ 02112AFC 0910a0e1
    mov      r2, sl                   @ 02112B00 0a20a0e1
    bl       sub_020AE1D0             @ 02112B04 b16dfeeb
loc_02112B08:
    add      r7, r7, #1               @ 02112B08 017087e2
    cmp      r7, #8                   @ 02112B0C 080057e3
    blt      sub_02112AC8             @ 02112B10 ecffffba
    add      r6, r6, #1               @ 02112B14 016086e2
    cmp      r6, r8                   @ 02112B18 080056e1
    blt      sub_02112AC4             @ 02112B1C e8ffffba

@ ======================================================================
@ sub_02112B20  [arm]  addr=0x02112B20 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112B20:
    .arm
    mov      r6, #0                   @ 02112B20 0060a0e3
    mov      r4, #5                   @ 02112B24 0540a0e3

@ ======================================================================
@ sub_02112B28  [arm]  addr=0x02112B28 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AEC80, digimon_find_by_uid, sub_020AE1D0, sub_02112B28
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112B28:
    .arm
    mov      r0, r6                   @ 02112B28 0600a0e1
    bl       sub_020AEC80             @ 02112B2C 5370feeb
    mov      r7, r1                   @ 02112B30 0170a0e1
    mov      r5, r0                   @ 02112B34 0050a0e1
    cmp      r7, #0                   @ 02112B38 000057e3
    cmpeq    r5, #0                   @ 02112B3C 00005503
    beq      loc_02112B58             @ 02112B40 0400000a
    bl       digimon_find_by_uid      @ 02112B44 d86cfeeb
    mov      r0, r5                   @ 02112B48 0500a0e1
    mov      r1, r7                   @ 02112B4C 0710a0e1
    mov      r2, r4                   @ 02112B50 0420a0e1
    bl       sub_020AE1D0             @ 02112B54 9d6dfeeb
loc_02112B58:
    add      r6, r6, #1               @ 02112B58 016086e2
    cmp      r6, #8                   @ 02112B5C 080056e3
    blt      sub_02112B28             @ 02112B60 f0ffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02112B64 f087bde8

@ ======================================================================
@ sub_02112B68  [arm]  addr=0x02112B68 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02112A38
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112B68:
    .arm
    push     {r3, r4, r5, lr}         @ 02112B68 38402de9
    bl       sub_02112A38             @ 02112B6C b1ffffeb
    mov      r5, #0                   @ 02112B70 0050a0e3
    mov      r4, #5                   @ 02112B74 0540a0e3

@ ======================================================================
@ sub_02112B78  [arm]  addr=0x02112B78 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, sub_02112B78
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112B78:
    .arm
    mov      r0, r5                   @ 02112B78 0500a0e1
    bl       save_digimon_get         @ 02112B7C b86cfeeb
    ldr      r1, [r0, #4]             @ 02112B80 041090e5
    ldr      r2, [r0]                 @ 02112B84 002090e5
    cmp      r1, #0                   @ 02112B88 000051e3
    cmpeq    r2, #0                   @ 02112B8C 00005203
    add      r5, r5, #1               @ 02112B90 015085e2
    strbne   r4, [r0, #0x3b]          @ 02112B94 3b40c015
    cmp      r5, #0x28                @ 02112B98 280055e3
    blt      sub_02112B78             @ 02112B9C f5ffffba
    pop      {r3, r4, r5, pc}         @ 02112BA0 3880bde8

@ ======================================================================
@ sub_02112BA4  [arm]  addr=0x02112BA4 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create
@   - Called from 0 known site(s)
@ ======================================================================
sub_02112BA4:
    .arm
    push     {r4, r5, r6, lr}         @ 02112BA4 70402de9
    ldr      r4, [pc, #0x4c]          @ 02112BA8 4c409fe5
    mov      r6, r0                   @ 02112BAC 0060a0e1
    ldr      r0, [r4, #4]             @ 02112BB0 040094e5
    mov      r5, r1                   @ 02112BB4 0150a0e1
    cmp      r0, #0                   @ 02112BB8 000050e3
    popne    {r4, r5, r6, pc}         @ 02112BBC 7080bd18
    ldr      r0, [pc, #0x38]          @ 02112BC0 38009fe5 | func pointer
    mov      r1, #0x204               @ 02112BC4 811fa0e3
    bl       task_create              @ 02112BC8 1799fdeb
    ldr      r1, [pc, #0x30]          @ 02112BCC 30109fe5 | func pointer
    mov      r2, #0                   @ 02112BD0 0020a0e3
    str      r1, [r0, #0x10]          @ 02112BD4 101080e5
    str      r2, [r0, #0x20]          @ 02112BD8 202080e5
    sub      r1, r2, #1               @ 02112BDC 011042e2
    str      r1, [r0, #0x24]          @ 02112BE0 241080e5
    str      r5, [r0, #0x1c]          @ 02112BE4 1c5080e5
    str      r2, [r0, #0x28]          @ 02112BE8 282080e5
    str      r6, [r0, #0x2c]          @ 02112BEC 2c6080e5
    str      r0, [r4, #4]             @ 02112BF0 040084e5
    str      r2, [r4]                 @ 02112BF4 002084e5
    pop      {r4, r5, r6, pc}         @ 02112BF8 7080bde8
    .word    0x0223BBA0          @ 02112BFC
    .word    0x02112C08          @ 02112C00 | func pointer -> sub_02112C08
    .word    0x0211330C          @ 02112C04 | func pointer -> sub_0211330C

@ ======================================================================
@ sub_02112C08  [arm]  addr=0x02112C08 size=0x338  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_021131D8, sub_020797EC, sub_02079920, sub_0207FE74, thunk_02113FD8, sub_02113E20, sub_021137A4 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_02112C08:
    .arm
    push     {r4, r5, r6, lr}         @ 02112C08 70402de9
    mov      r5, #0                   @ 02112C0C 0050a0e3
    mov      r6, #1                   @ 02112C10 0160a0e3
    bl       task_get_current         @ 02112C14 4999fdeb
    mov      r4, r0                   @ 02112C18 0040a0e1
    ldr      r0, [r4, #0x28]          @ 02112C1C 280094e5
    cmp      r0, #0                   @ 02112C20 000050e3
    subne    r0, r0, #1               @ 02112C24 01004012
    strne    r0, [r4, #0x28]          @ 02112C28 28008415
    popne    {r4, r5, r6, pc}         @ 02112C2C 7080bd18
    ldr      r1, [r4, #0x24]          @ 02112C30 241094e5
    mvn      r0, #0                   @ 02112C34 0000e0e3
    cmp      r1, r0                   @ 02112C38 000051e1
    strne    r1, [r4, #0x20]          @ 02112C3C 20108415
    strne    r0, [r4, #0x24]          @ 02112C40 24008415
    ldr      r2, [r4, #0x20]          @ 02112C44 202094e5
    cmp      r2, #0x190               @ 02112C48 190e52e3
    bgt      loc_02112C80             @ 02112C4C 0b0000ca
    bge      loc_02112E48             @ 02112C50 7c0000aa
    cmp      r2, #1                   @ 02112C54 010052e3
    bgt      loc_02112C74             @ 02112C58 050000ca
    cmp      r2, #0                   @ 02112C5C 000052e3
    poplt    {r4, r5, r6, pc}         @ 02112C60 7080bdb8
    beq      loc_02112CC0             @ 02112C64 1500000a
    cmp      r2, #1                   @ 02112C68 010052e3
    beq      loc_02112D00             @ 02112C6C 2300000a
    pop      {r4, r5, r6, pc}         @ 02112C70 7080bde8
loc_02112C74:
    cmp      r2, #0xc8                @ 02112C74 c80052e3
    beq      loc_02112D38             @ 02112C78 2e00000a
    pop      {r4, r5, r6, pc}         @ 02112C7C 7080bde8
loc_02112C80:
    ldr      r1, [pc, #0x2b4]         @ 02112C80 b4129fe5
    cmp      r2, r1                   @ 02112C84 010052e1
    bgt      loc_02112C94             @ 02112C88 010000ca
    beq      loc_02112EA4             @ 02112C8C 8400000a
    pop      {r4, r5, r6, pc}         @ 02112C90 7080bde8
loc_02112C94:
    add      r0, r1, #2               @ 02112C94 020081e2
    cmp      r2, r0                   @ 02112C98 000052e1
    popgt    {r4, r5, r6, pc}         @ 02112C9C 7080bdc8
    add      r0, r1, #1               @ 02112CA0 010081e2
    cmp      r2, r0                   @ 02112CA4 000052e1
    poplt    {r4, r5, r6, pc}         @ 02112CA8 7080bdb8
    beq      loc_02112EDC             @ 02112CAC 8a00000a
    add      r0, r1, #2               @ 02112CB0 020081e2
    cmp      r2, r0                   @ 02112CB4 000052e1
    beq      loc_02112F20             @ 02112CB8 9800000a
    pop      {r4, r5, r6, pc}         @ 02112CBC 7080bde8
loc_02112CC0:
    mov      r0, r4                   @ 02112CC0 0400a0e1
    bl       sub_021131D8             @ 02112CC4 430100eb
    ldr      r0, [r4, #0x1c]          @ 02112CC8 1c0094e5
    mov      r1, #0                   @ 02112CCC 0010a0e3
    tst      r0, #1                   @ 02112CD0 010010e3
    mov      r0, #1                   @ 02112CD4 0100a0e3
    mov      r3, #0xa                 @ 02112CD8 0a30a0e3
    beq      loc_02112CE8             @ 02112CDC 0100000a
    mov      r2, r0                   @ 02112CE0 0020a0e1
    b        loc_02112CEC             @ 02112CE4 000000ea
loc_02112CE8:
    mov      r2, r1                   @ 02112CE8 0120a0e1
loc_02112CEC:
    bl       sub_020797EC             @ 02112CEC be9afdeb
    ldr      r0, [r4, #0x20]          @ 02112CF0 200094e5
    add      r0, r0, #1               @ 02112CF4 010080e2
    str      r0, [r4, #0x24]          @ 02112CF8 240084e5
    pop      {r4, r5, r6, pc}         @ 02112CFC 7080bde8
loc_02112D00:
    mov      r0, r6                   @ 02112D00 0600a0e1
    bl       sub_02079920             @ 02112D04 059bfdeb
    cmp      r0, #0                   @ 02112D08 000050e3
    popeq    {r4, r5, r6, pc}         @ 02112D0C 7080bd08
    mov      r0, r6                   @ 02112D10 0600a0e1
    mov      r1, #2                   @ 02112D14 0210a0e3
    mov      r2, #0x23                @ 02112D18 2320a0e3
    bl       sub_0207FE74             @ 02112D1C 54b4fdeb
    ldr      r1, [r4, #0x1c]          @ 02112D20 1c1094e5
    mov      r0, #0xc8                @ 02112D24 c800a0e3
    bic      r1, r1, #1               @ 02112D28 0110c1e3
    str      r1, [r4, #0x1c]          @ 02112D2C 1c1084e5
    str      r0, [r4, #0x24]          @ 02112D30 240084e5
    pop      {r4, r5, r6, pc}         @ 02112D34 7080bde8
loc_02112D38:
    ldr      r0, [r4, #0x1c]          @ 02112D38 1c0094e5
    tst      r0, #0x80000             @ 02112D3C 020710e3
    beq      loc_02112D5C             @ 02112D40 0500000a
    bic      r0, r0, #0x80000         @ 02112D44 0207c0e3
    orr      r0, r0, #0x100000        @ 02112D48 010680e3
    str      r0, [r4, #0x1c]          @ 02112D4C 1c0084e5
    mov      r0, #0x190               @ 02112D50 190ea0e3
    str      r0, [r4, #0x24]          @ 02112D54 240084e5
    pop      {r4, r5, r6, pc}         @ 02112D58 7080bde8
loc_02112D5C:
    tst      r0, #0x40000000          @ 02112D5C 010110e3
    beq      loc_02112D94             @ 02112D60 0b00000a
    bl       thunk_02113FD8           @ 02112D64 9b0400eb
    cmp      r0, #0                   @ 02112D68 000050e3
    ldrne    r0, [r4, #0x1c]          @ 02112D6C 1c009415
    orrne    r0, r0, #0x80000         @ 02112D70 02078013
    strne    r0, [r4, #0x1c]          @ 02112D74 1c008415
    popne    {r4, r5, r6, pc}         @ 02112D78 7080bd18
    ldr      r1, [r4, #0x1c]          @ 02112D7C 1c1094e5
    ldr      r0, [pc, #0x1b4]         @ 02112D80 b4019fe5
    bic      r1, r1, #0x40000000      @ 02112D84 0111c1e3
    str      r1, [r4, #0x1c]          @ 02112D88 1c1084e5
    str      r0, [r4, #0x24]          @ 02112D8C 240084e5
    pop      {r4, r5, r6, pc}         @ 02112D90 7080bde8
loc_02112D94:
    tst      r0, #0x4000000           @ 02112D94 010310e3
    beq      loc_02112DB4             @ 02112D98 0500000a
    mov      r0, #1                   @ 02112D9C 0100a0e3
    bl       sub_02113E20             @ 02112DA0 1e0400eb
    ldr      r0, [r4, #0x1c]          @ 02112DA4 1c0094e5
    bic      r0, r0, #0x4000000       @ 02112DA8 0103c0e3
    str      r0, [r4, #0x1c]          @ 02112DAC 1c0084e5
    pop      {r4, r5, r6, pc}         @ 02112DB0 7080bde8
loc_02112DB4:
    tst      r0, #0x8000000           @ 02112DB4 020310e3
    beq      loc_02112DD4             @ 02112DB8 0500000a
    mov      r0, #0                   @ 02112DBC 0000a0e3
    bl       sub_02113E20             @ 02112DC0 160400eb
    ldr      r0, [r4, #0x1c]          @ 02112DC4 1c0094e5
    bic      r0, r0, #0x8000000       @ 02112DC8 0203c0e3
    str      r0, [r4, #0x1c]          @ 02112DCC 1c0084e5
    pop      {r4, r5, r6, pc}         @ 02112DD0 7080bde8
loc_02112DD4:
    tst      r0, #0x800000            @ 02112DD4 020510e3
    beq      loc_02112E10             @ 02112DD8 0c00000a
    ldr      r1, [r4, #0x2c]          @ 02112DDC 2c1094e5
    ldr      r3, [r4, #0x8c]          @ 02112DE0 8c3094e5
    mov      r0, #1                   @ 02112DE4 0100a0e3
    mov      r2, #0x30                @ 02112DE8 3020a0e3
    bl       sub_021137A4             @ 02112DEC 6c0200eb
    ldr      r0, [r4, #0x1c]          @ 02112DF0 1c0094e5
    bic      r0, r0, #0x2800000       @ 02112DF4 0a05c0e3
    str      r0, [r4, #0x1c]          @ 02112DF8 1c0084e5
    ldr      r1, [r4, #0x88]          @ 02112DFC 881094e5
    ldr      r0, [r1]                 @ 02112E00 000091e5
    orr      r0, r0, #4               @ 02112E04 040080e3
    str      r0, [r1]                 @ 02112E08 000081e5
    pop      {r4, r5, r6, pc}         @ 02112E0C 7080bde8
loc_02112E10:
    tst      r0, #0x1000000           @ 02112E10 010410e3
    beq      loc_02112E3C             @ 02112E14 0800000a
    ldr      r0, [r4, #0x8c]          @ 02112E18 8c0094e5
    bl       sub_02114434             @ 02112E1C 840500eb
    mov      r0, #1                   @ 02112E20 0100a0e3
    bl       sub_020ABC1C             @ 02112E24 7c63feeb
    ldr      r0, [r4, #0x1c]          @ 02112E28 1c0094e5
    bic      r0, r0, #0x1000000       @ 02112E2C 0104c0e3
    orr      r0, r0, #0x2000000       @ 02112E30 020480e3
    str      r0, [r4, #0x1c]          @ 02112E34 1c0084e5
    pop      {r4, r5, r6, pc}         @ 02112E38 7080bde8
loc_02112E3C:
    mov      r0, r4                   @ 02112E3C 0400a0e1
    bl       sub_02113A90             @ 02112E40 120300eb
    pop      {r4, r5, r6, pc}         @ 02112E44 7080bde8
loc_02112E48:
    bl       thunk_02113FD8           @ 02112E48 620400eb
    movs     r6, r0                   @ 02112E4C 0060b0e1
    beq      loc_02112E8C             @ 02112E50 0d00000a
    ldr      r0, [r6, #0xb8]          @ 02112E54 b80096e5
    cmp      r0, #0                   @ 02112E58 000050e3
    beq      loc_02112E68             @ 02112E5C 0100000a
    bl       sub_020A4834             @ 02112E60 7346feeb
    str      r5, [r6, #0xb8]          @ 02112E64 b85086e5
loc_02112E68:
    ldr      r0, [r4, #0x8c]          @ 02112E68 8c0094e5
    bl       sub_02114434             @ 02112E6C 700500eb
    ldr      r0, [r6, #0x14]          @ 02112E70 140096e5
    bl       sub_0209D0D4             @ 02112E74 9628feeb
    ldr      r0, [r4, #0x1c]          @ 02112E78 1c0094e5
    tst      r0, #0x40000000          @ 02112E7C 010110e3
    orreq    r0, r0, #0x4800000       @ 02112E80 12058003
    streq    r0, [r4, #0x1c]          @ 02112E84 1c008405
    bl       sub_02113FC4             @ 02112E88 4d0400eb
loc_02112E8C:
    ldr      r1, [r4, #0x1c]          @ 02112E8C 1c1094e5
    mov      r0, #0xc8                @ 02112E90 c800a0e3
    bic      r1, r1, #0x100000        @ 02112E94 0116c1e3
    str      r1, [r4, #0x1c]          @ 02112E98 1c1084e5
    str      r0, [r4, #0x24]          @ 02112E9C 240084e5
    pop      {r4, r5, r6, pc}         @ 02112EA0 7080bde8
loc_02112EA4:
    ldr      r0, [r4, #0x1c]          @ 02112EA4 1c0094e5
    mov      r3, #0xa                 @ 02112EA8 0a30a0e3
    tst      r0, #1                   @ 02112EAC 010010e3
    mov      r0, #1                   @ 02112EB0 0100a0e3
    mov      r1, r0                   @ 02112EB4 0010a0e1
    beq      loc_02112EC4             @ 02112EB8 0100000a
    mov      r2, r0                   @ 02112EBC 0020a0e1
    b        loc_02112EC8             @ 02112EC0 000000ea
loc_02112EC4:
    mov      r2, #0                   @ 02112EC4 0020a0e3
loc_02112EC8:
    bl       sub_020797EC             @ 02112EC8 479afdeb
    ldr      r0, [r4, #0x20]          @ 02112ECC 200094e5
    add      r0, r0, #1               @ 02112ED0 010080e2
    str      r0, [r4, #0x24]          @ 02112ED4 240084e5
    pop      {r4, r5, r6, pc}         @ 02112ED8 7080bde8
loc_02112EDC:
    mov      r0, r6                   @ 02112EDC 0600a0e1
    bl       sub_02079920             @ 02112EE0 8e9afdeb
    cmp      r0, #0                   @ 02112EE4 000050e3
    popeq    {r4, r5, r6, pc}         @ 02112EE8 7080bd08
    mov      r0, r4                   @ 02112EEC 0400a0e1
    bl       sub_021130E4             @ 02112EF0 7b0000eb
    ldr      r0, [r4, #0x8c]          @ 02112EF4 8c0094e5
    bl       sub_02114434             @ 02112EF8 4d0500eb
    mov      r0, r6                   @ 02112EFC 0600a0e1
    bl       sub_020AAD7C             @ 02112F00 9d5ffeeb
    ldr      r0, [r4, #0x1c]          @ 02112F04 1c0094e5
    bic      r0, r0, #1               @ 02112F08 0100c0e3
    str      r0, [r4, #0x1c]          @ 02112F0C 1c0084e5
    ldr      r0, [r4, #0x20]          @ 02112F10 200094e5
    add      r0, r0, #1               @ 02112F14 010080e2
    str      r0, [r4, #0x24]          @ 02112F18 240084e5
    pop      {r4, r5, r6, pc}         @ 02112F1C 7080bde8
loc_02112F20:
    mov      r0, #1                   @ 02112F20 0100a0e3
    bl       sub_020AAE68             @ 02112F24 cf5ffeeb
    cmp      r0, #0                   @ 02112F28 000050e3
    popeq    {r4, r5, r6, pc}         @ 02112F2C 7080bd08
    mov      r0, r4                   @ 02112F30 0400a0e1
    bl       sub_02079118             @ 02112F34 7798fdeb
    pop      {r4, r5, r6, pc}         @ 02112F38 7080bde8
    .word    0x00002710          @ 02112F3C

@ ======================================================================
@ sub_02112F40  [arm]  addr=0x02112F40 size=0x1A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02087A48, sub_0207F010, sub_02007EA8, sub_0207EFDC, obj_create, sub_02113E20, sub_020AE894, thunk_02088E5C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_02112F40:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 02112F40 f0472de9
    sub      sp, sp, #0x60            @ 02112F44 60d04de2
    mov      r5, r1                   @ 02112F48 0150a0e1
    cmn      r5, #1                   @ 02112F4C 010075e3
    ldreq    r1, [pc, #0x178]         @ 02112F50 78119f05 | ptr 0x0215C0C8
    mov      sl, #0xd                 @ 02112F54 0da0a0e3
    mov      r4, r0                   @ 02112F58 0040a0e1
    ldrne    r1, [pc, #0x170]         @ 02112F5C 70119f15 | ptr 0x0215C0D0
    str      sl, [sp]                 @ 02112F60 00a08de5
    ldr      r0, [pc, #0x16c]         @ 02112F64 6c019fe5
    str      r1, [sp, #4]             @ 02112F68 04108de5
    str      r0, [sp, #8]             @ 02112F6C 08008de5
    mov      sb, #1                   @ 02112F70 0190a0e3
    mov      r8, #0                   @ 02112F74 0080a0e3
    ldrh     r3, [r4, #0x80]          @ 02112F78 b038d4e1
    mov      r0, sb                   @ 02112F7C 0900a0e1
    mov      r1, r8                   @ 02112F80 0810a0e1
    mov      r2, #0x77                @ 02112F84 7720a0e3
    bl       sub_02087A48             @ 02112F88 aed2fdeb
    mov      r6, #0xd8                @ 02112F8C d860a0e3
    mov      r0, sb                   @ 02112F90 0900a0e1
    mov      r1, r6                   @ 02112F94 0610a0e1
    strh     r8, [r4, #0x94]          @ 02112F98 b489c4e1
    bl       sub_0207F010             @ 02112F9C 1bb0fdeb
    add      r1, r4, #0x96            @ 02112FA0 961084e2
    mov      r2, #0x10                @ 02112FA4 1020a0e3
    bl       sub_02007EA8             @ 02112FA8 bed3fbeb
    mov      r0, sb                   @ 02112FAC 0900a0e1
    mov      r1, #0xe8                @ 02112FB0 e810a0e3
    bl       sub_0207F010             @ 02112FB4 15b0fdeb
    mov      r1, r6                   @ 02112FB8 0610a0e1
    mov      r6, #8                   @ 02112FBC 0860a0e3
    mov      r3, r0                   @ 02112FC0 0030a0e1
    mov      r0, sb                   @ 02112FC4 0900a0e1
    mov      r2, r6                   @ 02112FC8 0620a0e1
    bl       sub_0207EFDC             @ 02112FCC 02b0fdeb
    ldr      r1, [pc, #0x104]         @ 02112FD0 04119fe5
    mov      r0, #0xff                @ 02112FD4 ff00a0e3
    str      r6, [sp, #0x44]          @ 02112FD8 44608de5
    str      r1, [sp, #0x3c]          @ 02112FDC 3c108de5
    str      r0, [sp, #0x40]          @ 02112FE0 40008de5
    mov      r6, #0xf                 @ 02112FE4 0f60a0e3
    str      r8, [sp, #0x4c]          @ 02112FE8 4c808de5
    strb     r8, [sp, #0x54]          @ 02112FEC 5480cde5
    strb     sb, [sp, #0x55]          @ 02112FF0 5590cde5
    add      r1, sp, #0x3c            @ 02112FF4 3c108de2
    str      r1, [sp]                 @ 02112FF8 00108de5
    ldr      r0, [pc, #0xdc]          @ 02112FFC dc009fe5
    mov      r1, sb                   @ 02113000 0910a0e1
    mov      r2, r6                   @ 02113004 0620a0e1
    mov      r3, r8                   @ 02113008 0830a0e1
    bl       obj_create               @ 0211300C 66c6fdeb
    str      r0, [r4, #0x90]          @ 02113010 900084e5
    mov      r0, sb                   @ 02113014 0900a0e1
    bl       sub_02113E20             @ 02113018 800300eb
    sub      r0, r6, #0x10            @ 0211301C 100046e2
    cmp      r5, r0                   @ 02113020 000055e1
    beq      loc_021130C0             @ 02113024 2500000a
    mov      r0, r5                   @ 02113028 0500a0e1
    bl       sub_020AE894             @ 0211302C 186efeeb
    sub      r6, r6, #0x10            @ 02113030 106046e2
    mov      r1, #3                   @ 02113034 0310a0e3
    mov      r5, #2                   @ 02113038 0250a0e3
    str      r1, [sp, #0x24]          @ 0211303C 24108de5
    mov      r7, r0                   @ 02113040 0070a0e1
    str      sb, [sp, #0xc]           @ 02113044 0c908de5
    str      r8, [sp, #0x10]          @ 02113048 10808de5
    str      r8, [sp, #0x14]          @ 0211304C 14808de5
    str      r6, [sp, #0x18]          @ 02113050 18608de5
    str      sl, [sp, #0x1c]          @ 02113054 1ca08de5
    str      sb, [sp, #0x20]          @ 02113058 20908de5
    strh     r5, [sp, #0x34]          @ 0211305C b453cde1
    strh     r6, [sp, #0x3a]          @ 02113060 ba63cde1
    ldrh     r3, [r4, #0x84]          @ 02113064 b438d4e1
    mov      r2, #0x15                @ 02113068 1520a0e3
    mov      r0, #9                   @ 0211306C 0900a0e3
    strh     r0, [sp, #0x2c]          @ 02113070 bc02cde1
    add      r1, sp, #0xc             @ 02113074 0c108de2
    add      r0, r4, #0x30            @ 02113078 300084e2
    str      r3, [sp, #0x28]          @ 0211307C 28308de5
    strh     r2, [sp, #0x30]          @ 02113080 b023cde1
    strh     r2, [sp, #0x32]          @ 02113084 b223cde1
    strh     r5, [sp, #0x2e]          @ 02113088 be52cde1
    bl       thunk_02088E5C           @ 0211308C 72d7fdeb
    mov      r1, r8                   @ 02113090 0810a0e1
    mov      r2, r8                   @ 02113094 0820a0e1
    mov      r3, r8                   @ 02113098 0830a0e1
    add      r0, r4, #0x30            @ 0211309C 300084e2
    stm      sp, {r6, r7}             @ 021130A0 c0008de8
    bl       sub_0208927C             @ 021130A4 74d8fdeb
    add      r0, r4, #0x30            @ 021130A8 300084e2
    bl       sub_020892A4             @ 021130AC 7cd8fdeb
    mov      r0, sb                   @ 021130B0 0900a0e1
    mov      r1, r5                   @ 021130B4 0510a0e1
    mov      r2, #0x23                @ 021130B8 2320a0e3
    bl       sub_0207FE74             @ 021130BC 6cb3fdeb
loc_021130C0:
    mvn      r0, #0                   @ 021130C0 0000e0e3
    bl       sub_02114674             @ 021130C4 6a0500eb
    add      sp, sp, #0x60            @ 021130C8 60d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 021130CC f087bde8
    .word    0x0215C0C8          @ 021130D0
    .word    0x0215C0D0          @ 021130D4
    .word    0x0223BBA8          @ 021130D8
    .word    0x00020065          @ 021130DC
    .word    0x00000BB4          @ 021130E0

@ ======================================================================
@ sub_021130E4  [arm]  addr=0x021130E4 size=0xF4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02089218, sub_0207FF4C, gfx_draw_clipped, sub_0207EC24, sub_0207FB50, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_021130E4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 021130E4 f8412de9
    sub      sp, sp, #0xc             @ 021130E8 0cd04de2
    mov      r4, r0                   @ 021130EC 0040a0e1
    ldr      r0, [r4, #0x2c]          @ 021130F0 2c0094e5
    cmn      r0, #1                   @ 021130F4 010070e3
    beq      loc_02113104             @ 021130F8 0100000a
    add      r0, r4, #0x30            @ 021130FC 300084e2
    bl       sub_02089218             @ 02113100 44d8fdeb
loc_02113104:
    mov      r8, #1                   @ 02113104 0180a0e3
    mov      r0, r8                   @ 02113108 0800a0e1
    bl       sub_0207FF4C             @ 0211310C 8eb3fdeb
    mov      r5, #0                   @ 02113110 0050a0e3
    mov      r7, #0x40                @ 02113114 4070a0e3
    str      r7, [sp]                 @ 02113118 00708de5
    mov      r6, #0x20                @ 0211311C 2060a0e3
    str      r6, [sp, #4]             @ 02113120 04608de5
    mov      r0, r8                   @ 02113124 0800a0e1
    mov      r1, r5                   @ 02113128 0510a0e1
    mov      r2, r5                   @ 0211312C 0520a0e1
    mov      r3, r5                   @ 02113130 0530a0e1
    str      r5, [sp, #8]             @ 02113134 08508de5
    bl       gfx_draw_clipped         @ 02113138 eda8fdeb
    stm      sp, {r6, r7}             @ 0211313C c0008de8
    mov      r0, r8                   @ 02113140 0800a0e1
    mov      r1, r8                   @ 02113144 0810a0e1
    mov      r2, r5                   @ 02113148 0520a0e1
    str      r5, [sp, #8]             @ 0211314C 08508de5
    mov      r3, r5                   @ 02113150 0530a0e1
    bl       gfx_draw_clipped         @ 02113154 e6a8fdeb
    ldr      r0, [r4, #0x1c]          @ 02113158 1c0094e5
    tst      r0, #1                   @ 0211315C 010010e3
    beq      loc_02113170             @ 02113160 0200000a
    mov      r0, r8                   @ 02113164 0800a0e1
    rsb      r1, r8, #0x8000          @ 02113168 021968e2
    bl       sub_0207EC24             @ 0211316C acaefdeb
loc_02113170:
    mov      r5, #0                   @ 02113170 0050a0e3
    mov      r6, #1                   @ 02113174 0160a0e3
    mov      r0, r6                   @ 02113178 0600a0e1
    mov      r1, r5                   @ 0211317C 0510a0e1
    mov      r2, r5                   @ 02113180 0520a0e1
    mov      r3, r5                   @ 02113184 0530a0e1
    bl       sub_0207FB50             @ 02113188 70b2fdeb
    mov      r0, r6                   @ 0211318C 0600a0e1
    mov      r1, r6                   @ 02113190 0610a0e1
    mov      r2, r5                   @ 02113194 0520a0e1
    mov      r3, r5                   @ 02113198 0530a0e1
    bl       sub_0207FB50             @ 0211319C 6bb2fdeb
    mov      r0, r6                   @ 021131A0 0600a0e1
    mov      r2, r5                   @ 021131A4 0520a0e1
    mov      r3, r5                   @ 021131A8 0530a0e1
    mov      r1, #2                   @ 021131AC 0210a0e3
    bl       sub_0207FB50             @ 021131B0 66b2fdeb
    mov      r0, r6                   @ 021131B4 0600a0e1
    mov      r1, #3                   @ 021131B8 0310a0e3
    mov      r2, r5                   @ 021131BC 0520a0e1
    mov      r3, r5                   @ 021131C0 0530a0e1
    bl       sub_0207FB50             @ 021131C4 61b2fdeb
    ldr      r0, [r4, #0x90]          @ 021131C8 900094e5
    bl       obj_destroy              @ 021131CC f4c6fdeb
    add      sp, sp, #0xc             @ 021131D0 0cd08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 021131D4 f881bde8

@ ======================================================================
@ sub_021131D8  [arm]  addr=0x021131D8 size=0x134  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02080EAC, resource_ref_acquire, thunk_02088128, heap_alloc, alloc_count_inc, sub_021133D8, sub_02088154, sub_02080E48 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_021131D8:
    .arm
    push     {r4, r5, r6, lr}         @ 021131D8 70402de9
    mov      r5, #0                   @ 021131DC 0050a0e3
    mov      r4, r0                   @ 021131E0 0040a0e1
    mov      r0, r5                   @ 021131E4 0500a0e1
    bl       sub_02080EAC             @ 021131E8 2fb7fdeb
    strh     r0, [r4, #0xa6]          @ 021131EC b60ac4e1
    mov      r0, #1                   @ 021131F0 0100a0e3
    bl       sub_02080EAC             @ 021131F4 2cb7fdeb
    strh     r0, [r4, #0xa8]          @ 021131F8 b80ac4e1
    mov      r0, r5                   @ 021131FC 0500a0e1
    bl       resource_ref_acquire     @ 02113200 c9d6fdeb
    mov      r5, #4                   @ 02113204 0450a0e3
    mov      r0, r5                   @ 02113208 0500a0e1
    bl       resource_ref_acquire     @ 0211320C c6d6fdeb
    mov      r0, #0x77                @ 02113210 7700a0e3
    bl       thunk_02088128           @ 02113214 c3d3fdeb
    mov      r0, #0x78                @ 02113218 7800a0e3
    bl       thunk_02088128           @ 0211321C c1d3fdeb
    ldr      r0, [pc, #0xe0]          @ 02113220 e0009fe5
    mov      r2, r5                   @ 02113224 0520a0e1
    ldr      r0, [r0]                 @ 02113228 000090e5
    mov      r1, #0x2c                @ 0211322C 2c10a0e3
    bl       heap_alloc               @ 02113230 2555fceb
    movs     r5, r0                   @ 02113234 0050b0e1
    beq      loc_02113240             @ 02113238 0000000a
    bl       alloc_count_inc          @ 0211323C b59bfdeb
loc_02113240:
    ldr      r0, [pc, #0xc0]          @ 02113240 c0009fe5
    str      r5, [r4, #0x88]          @ 02113244 885084e5
    ldr      r0, [r0]                 @ 02113248 000090e5
    mov      r1, #0x16c               @ 0211324C 5b1fa0e3
    mov      r2, #4                   @ 02113250 0420a0e3
    bl       heap_alloc               @ 02113254 1c55fceb
    movs     r5, r0                   @ 02113258 0050b0e1
    beq      loc_02113264             @ 0211325C 0000000a
    bl       alloc_count_inc          @ 02113260 ac9bfdeb
loc_02113264:
    mov      r6, #1                   @ 02113264 0160a0e3
    mov      r0, r5                   @ 02113268 0500a0e1
    mov      r1, r6                   @ 0211326C 0610a0e1
    str      r5, [r4, #0x8c]          @ 02113270 8c5084e5
    bl       sub_021133D8             @ 02113274 570000eb
    mov      r0, #0x77                @ 02113278 7700a0e3
    bl       sub_02088154             @ 0211327C b4d3fdeb
    mov      r5, #0                   @ 02113280 0050a0e3
    mov      r1, r0                   @ 02113284 0010a0e1
    mov      r0, r5                   @ 02113288 0500a0e1
    bl       sub_02080E48             @ 0211328C edb6fdeb
    strh     r0, [r4, #0x80]          @ 02113290 b008c4e1
    mov      r0, #0x78                @ 02113294 7800a0e3
    bl       sub_02088154             @ 02113298 add3fdeb
    mov      r1, r0                   @ 0211329C 0010a0e1
    mov      r0, r6                   @ 021132A0 0600a0e1
    bl       sub_02080E48             @ 021132A4 e7b6fdeb
    strh     r0, [r4, #0x82]          @ 021132A8 b208c4e1
    mov      r0, r5                   @ 021132AC 0500a0e1
    mov      r1, #0x12                @ 021132B0 1210a0e3
    bl       sub_02080E48             @ 021132B4 e3b6fdeb
    strh     r0, [r4, #0x84]          @ 021132B8 b408c4e1
    bl       sub_02113C5C             @ 021132BC 660200eb
    mov      r1, r0                   @ 021132C0 0010a0e1
    str      r1, [r4, #0x2c]          @ 021132C4 2c1084e5
    mov      r0, r4                   @ 021132C8 0400a0e1
    bl       sub_02112F40             @ 021132CC 1bffffeb
    ldr      r1, [r4, #0x2c]          @ 021132D0 2c1094e5
    ldr      r3, [r4, #0x8c]          @ 021132D4 8c3094e5
    mov      r0, r6                   @ 021132D8 0600a0e1
    mov      r2, #0x38                @ 021132DC 3820a0e3
    bl       sub_021137A4             @ 021132E0 2f0100eb
    mov      r0, r4                   @ 021132E4 0400a0e1
    bl       sub_02113A44             @ 021132E8 d50100eb
    mov      r0, #0xbe                @ 021132EC be00a0e3
    bl       event_flag_test          @ 021132F0 7967feeb
    cmp      r0, #0                   @ 021132F4 000050e3
    popeq    {r4, r5, r6, pc}         @ 021132F8 7080bd08
    mov      r0, r6                   @ 021132FC 0600a0e1
    bl       sub_02114604             @ 02113300 bf0400eb
    pop      {r4, r5, r6, pc}         @ 02113304 7080bde8
    .word    0x02173614          @ 02113308

@ ======================================================================
@ sub_0211330C  [arm]  addr=0x0211330C size=0xCC  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_02080ED8, resource_ref_release, thunk_02088148, alloc_count_dec, heap_free, sub_0207FE3C, sub_0207FC98
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211330C:
    .arm
    push     {r3, r4, r5, lr}         @ 0211330C 38402de9
    bl       task_get_current         @ 02113310 8a97fdeb
    mov      r5, r0                   @ 02113314 0050a0e1
    mov      r4, #0                   @ 02113318 0040a0e3
    ldrh     r1, [r5, #0xa6]          @ 0211331C b61ad5e1
    mov      r0, r4                   @ 02113320 0400a0e1
    bl       sub_02080ED8             @ 02113324 ebb6fdeb
    ldrh     r1, [r5, #0xa8]          @ 02113328 b81ad5e1
    mov      r0, #1                   @ 0211332C 0100a0e3
    bl       sub_02080ED8             @ 02113330 e8b6fdeb
    mov      r0, r4                   @ 02113334 0400a0e1
    bl       resource_ref_release     @ 02113338 99d6fdeb
    mov      r0, #4                   @ 0211333C 0400a0e3
    bl       resource_ref_release     @ 02113340 97d6fdeb
    mov      r0, #0x77                @ 02113344 7700a0e3
    bl       thunk_02088148           @ 02113348 7ed3fdeb
    mov      r0, #0x78                @ 0211334C 7800a0e3
    bl       thunk_02088148           @ 02113350 7cd3fdeb
    ldr      r4, [r5, #0x88]          @ 02113354 884095e5
    cmp      r4, #0                   @ 02113358 000054e3
    beq      loc_02113364             @ 0211335C 0000000a
    bl       alloc_count_dec          @ 02113360 729bfdeb
loc_02113364:
    ldr      r0, [pc, #0x64]          @ 02113364 64009fe5
    mov      r1, r4                   @ 02113368 0410a0e1
    ldr      r0, [r0]                 @ 0211336C 000090e5
    bl       heap_free                @ 02113370 e154fceb
    ldr      r4, [r5, #0x8c]          @ 02113374 8c4095e5
    cmp      r4, #0                   @ 02113378 000054e3
    beq      loc_02113384             @ 0211337C 0000000a
    bl       alloc_count_dec          @ 02113380 6a9bfdeb
loc_02113384:
    ldr      r0, [pc, #0x44]          @ 02113384 44009fe5
    mov      r1, r4                   @ 02113388 0410a0e1
    ldr      r0, [r0]                 @ 0211338C 000090e5
    bl       heap_free                @ 02113390 d954fceb
    mov      r5, #1                   @ 02113394 0150a0e3
    mov      r4, #0                   @ 02113398 0040a0e3
    mov      r0, r5                   @ 0211339C 0500a0e1
    mov      r1, r4                   @ 021133A0 0410a0e1
    bl       sub_0207FE3C             @ 021133A4 a4b2fdeb
    mov      ip, #3                   @ 021133A8 03c0a0e3
    mov      r0, r5                   @ 021133AC 0500a0e1
    mov      r1, r4                   @ 021133B0 0410a0e1
    mov      r2, r5                   @ 021133B4 0520a0e1
    mov      r3, #2                   @ 021133B8 0230a0e3
    str      ip, [sp]                 @ 021133BC 00c08de5
    bl       sub_0207FC98             @ 021133C0 34b2fdeb
    ldr      r0, [pc, #8]             @ 021133C4 08009fe5
    str      r4, [r0, #4]             @ 021133C8 044080e5
    pop      {r3, r4, r5, pc}         @ 021133CC 3880bde8
    .word    0x02173614          @ 021133D0
    .word    0x0223BBA0          @ 021133D4

@ ======================================================================
@ sub_021133D8  [arm]  addr=0x021133D8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 2 known site(s)
@ ======================================================================
sub_021133D8:
    .arm
    push     {r4, r5, r6, lr}         @ 021133D8 70402de9
    mov      r5, #0                   @ 021133DC 0050a0e3
    mov      r6, r1                   @ 021133E0 0160a0e1
    mov      r1, r5                   @ 021133E4 0510a0e1
    mov      r2, #0x16c               @ 021133E8 5b2fa0e3
    mov      r4, r0                   @ 021133EC 0040a0e1
    bl       mi_cpu_fill8             @ 021133F0 e4d2fbeb
    sub      r1, r5, #1               @ 021133F4 011045e2
    add      r0, r4, #0x100           @ 021133F8 010c84e2
    strh     r1, [r0, #0x60]          @ 021133FC b016c0e1
    str      r6, [r4, #4]             @ 02113400 046084e5
    str      r1, [r4, #0x164]         @ 02113404 641184e5
    mov      r2, r5                   @ 02113408 0520a0e1
    mov      r0, #0x1c                @ 0211340C 1c00a0e3

@ ======================================================================
@ sub_02113410  [arm]  addr=0x02113410 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02113410
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113410:
    .arm
    mla      r1, r5, r0, r4           @ 02113410 954021e0
    str      r2, [r1, #0x14]          @ 02113414 142081e5
    add      r5, r5, #1               @ 02113418 015085e2
    str      r2, [r1, #0x1c]          @ 0211341C 1c2081e5
    cmp      r5, #8                   @ 02113420 080055e3
    blt      sub_02113410             @ 02113424 f9ffffba
    mov      r1, #0                   @ 02113428 0010a0e3

@ ======================================================================
@ sub_0211342C  [arm]  addr=0x0211342C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0211342C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211342C:
    .arm
    add      r0, r4, r2, lsl #4       @ 0211342C 020284e0
    add      r2, r2, #1               @ 02113430 012082e2
    str      r1, [r0, #0xf4]          @ 02113434 f41080e5
    cmp      r2, #6                   @ 02113438 060052e3
    blt      sub_0211342C             @ 0211343C faffffba
    pop      {r4, r5, r6, pc}         @ 02113440 7080bde8

@ ======================================================================
@ sub_02113444  [arm]  addr=0x02113444 size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113444:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 02113444 f8432de9
    mov      r6, r0                   @ 02113448 0060a0e1
    ldr      r0, [r6, #0x158]         @ 0211344C 580196e5
    mov      r5, r1                   @ 02113450 0150a0e1
    mov      r4, #0                   @ 02113454 0040a0e3
    cmp      r0, #0                   @ 02113458 000050e3
    pople    {r3, r4, r5, r6, r7, r8, sb, pc} @ 0211345C f883bdd8
    mov      r7, #0x1c                @ 02113460 1c70a0e3
    add      sb, r6, #0x14            @ 02113464 149086e2
    mov      r8, r7                   @ 02113468 0780a0e1

@ ======================================================================
@ sub_0211346C  [arm]  addr=0x0211346C size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_021134B0, sub_0211346C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211346C:
    .arm
    cmp      r5, #1                   @ 0211346C 010055e3
    muleq    r2, r4, r8               @ 02113470 94080200
    addeq    r1, r6, r2               @ 02113474 02108600
    mulne    r2, r4, r7               @ 02113478 94070210
    ldreq    r0, [r1, #0x14]          @ 0211347C 14009105
    addne    r1, r6, r2               @ 02113480 02108610
    orreq    r0, r0, #0x40            @ 02113484 40008003
    ldrne    r0, [r1, #0x14]          @ 02113488 14009115
    bicne    r0, r0, #0x40            @ 0211348C 4000c013
    str      r0, [r1, #0x14]          @ 02113490 140081e5
    add      r0, sb, r2               @ 02113494 020089e0
    bl       sub_021134B0             @ 02113498 040000eb
    ldr      r0, [r6, #0x158]         @ 0211349C 580196e5
    add      r4, r4, #1               @ 021134A0 014084e2
    cmp      r4, r0                   @ 021134A4 000054e1
    blt      sub_0211346C             @ 021134A8 efffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 021134AC f883bde8

@ ======================================================================
@ sub_021134B0  [arm]  addr=0x021134B0 size=0x158  category=unknown
@   - Uses multiply instructions
@   - Calls: actor_get_pos, sub_0209AC2C, obj_create, obj_flags_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_021134B0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, lr} @ 021134B0 f0432de9
    sub      sp, sp, #0x54            @ 021134B4 54d04de2
    mov      r8, r0                   @ 021134B8 0080a0e1
    ldr      r0, [r8]                 @ 021134BC 000098e5
    tst      r0, #1                   @ 021134C0 010010e3
    addeq    sp, sp, #0x54            @ 021134C4 54d08d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 021134C8 f083bd08
    tst      r0, #4                   @ 021134CC 040010e3
    addeq    sp, sp, #0x54            @ 021134D0 54d08d02
    popeq    {r4, r5, r6, r7, r8, sb, pc} @ 021134D4 f083bd08
    tst      r0, #0x20                @ 021134D8 200010e3
    addne    sp, sp, #0x54            @ 021134DC 54d08d12
    popne    {r4, r5, r6, r7, r8, sb, pc} @ 021134E0 f083bd18
    mov      r7, #0                   @ 021134E4 0070a0e3
    add      r2, sp, #4               @ 021134E8 04208de2
    add      r3, sp, #8               @ 021134EC 08308de2
    mov      r0, r7                   @ 021134F0 0700a0e1
    ldmib    r8, {r1, r4}             @ 021134F4 120098e9
    bl       actor_get_pos            @ 021134F8 6460feeb
    mov      r5, #3                   @ 021134FC 0350a0e3
    ldr      r0, [sp, #4]             @ 02113500 04009de5
    ldr      r2, [sp, #8]             @ 02113504 08209de5
    sub      r1, r0, #0xc             @ 02113508 0c1040e2
    mov      r3, #9                   @ 0211350C 0930a0e3
    mov      r6, #2                   @ 02113510 0260a0e3
    mov      r0, #0x1f                @ 02113514 1f00a0e3
    str      r1, [sp, #0x1c]          @ 02113518 1c108de5
    str      r7, [sp, #0xc]           @ 0211351C 0c708de5
    str      r5, [sp, #0x10]          @ 02113520 10508de5
    strb     r3, [sp, #0x14]          @ 02113524 1430cde5
    str      r5, [sp, #0x18]          @ 02113528 18508de5
    str      r2, [sp, #0x20]          @ 0211352C 20208de5
    strb     r6, [sp, #0x25]          @ 02113530 2560cde5
    strb     r0, [sp, #0x24]          @ 02113534 2400cde5
    ldrsb    r0, [r4, #0x3b]          @ 02113538 db03d4e1
    mov      sb, #0xa                 @ 0211353C 0a90a0e3
    mov      r1, #0x32                @ 02113540 3210a0e3
    smulbb   r2, r0, sb               @ 02113544 800962e1
    add      r0, sp, #0xc             @ 02113548 0c008de2
    str      r2, [sp, #0x28]          @ 0211354C 28208de5
    str      r1, [sp, #0x2c]          @ 02113550 2c108de5
    bl       sub_0209AC2C             @ 02113554 b41dfeeb
    str      r0, [r8, #0x14]          @ 02113558 140088e5
    ldrsb    r1, [r4, #0x3b]          @ 0211355C db13d4e1
    mov      r0, #0x1e                @ 02113560 1e00a0e3
    mov      r5, #0x65                @ 02113564 6550a0e3
    strh     r1, [r8, #0xc]           @ 02113568 bc10c8e1
    strb     r0, [sp, #0x48]          @ 0211356C 4800cde5
    ldr      r0, [sp, #4]             @ 02113570 04009de5
    str      r5, [sp, #0x30]          @ 02113574 30508de5
    str      r0, [sp, #0x34]          @ 02113578 34008de5
    ldr      r0, [sp, #8]             @ 0211357C 08009de5
    str      r7, [sp, #0x40]          @ 02113580 40708de5
    str      r0, [sp, #0x38]          @ 02113584 38008de5
    add      r4, sp, #0x30            @ 02113588 30408de2
    strb     r6, [sp, #0x49]          @ 0211358C 4960cde5
    str      r4, [sp]                 @ 02113590 00408de5
    mov      r0, #0x59                @ 02113594 5900a0e3
    mov      r1, r7                   @ 02113598 0710a0e1
    mov      r2, sb                   @ 0211359C 0920a0e1
    mov      r3, r7                   @ 021135A0 0730a0e1
    bl       obj_create               @ 021135A4 00c5fdeb
    str      r0, [r8, #0x10]          @ 021135A8 100088e5
    ldr      r0, [sp, #8]             @ 021135AC 08009de5
    ldr      r1, [sp, #4]             @ 021135B0 04109de5
    str      r0, [sp, #0x38]          @ 021135B4 38008de5
    mov      r0, #0x1d                @ 021135B8 1d00a0e3
    str      r1, [sp, #0x34]          @ 021135BC 34108de5
    strb     r0, [sp, #0x48]          @ 021135C0 4800cde5
    mov      r2, sb                   @ 021135C4 0920a0e1
    str      r5, [sp, #0x30]          @ 021135C8 30508de5
    str      r7, [sp, #0x40]          @ 021135CC 40708de5
    strb     r6, [sp, #0x49]          @ 021135D0 4960cde5
    mov      r0, #0x5b                @ 021135D4 5b00a0e3
    mov      r1, r7                   @ 021135D8 0710a0e1
    mov      r3, r7                   @ 021135DC 0730a0e1
    str      r4, [sp]                 @ 021135E0 00408de5
    bl       obj_create               @ 021135E4 f0c4fdeb
    mov      r1, r6                   @ 021135E8 0610a0e1
    str      r0, [r8, #0x18]          @ 021135EC 180088e5
    bl       obj_flags_set            @ 021135F0 a3c6fdeb
    ldr      r0, [r8]                 @ 021135F4 000098e5
    orr      r0, r0, #0x20            @ 021135F8 200080e3
    str      r0, [r8]                 @ 021135FC 000088e5
    add      sp, sp, #0x54            @ 02113600 54d08de2
    pop      {r4, r5, r6, r7, r8, sb, pc} @ 02113604 f083bde8

@ ======================================================================
@ sub_02113608  [arm]  addr=0x02113608 size=0x2C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113608:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 02113608 f84f2de9
    sub      sp, sp, #8               @ 0211360C 08d04de2
    mov      sl, r0                   @ 02113610 00a0a0e1
    ldr      r0, [sl, #0x158]         @ 02113614 58019ae5
    mov      r6, #0                   @ 02113618 0060a0e3
    cmp      r0, #0                   @ 0211361C 000050e3
    addle    sp, sp, #8               @ 02113620 08d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02113624 f88fbdd8
    add      r5, sl, #0x14            @ 02113628 14508ae2
    mov      fp, #0xa                 @ 0211362C 0ab0a0e3
    mov      r4, #0x1c                @ 02113630 1c40a0e3

@ ======================================================================
@ sub_02113634  [arm]  addr=0x02113634 size=0xE8  category=unknown
@   - Uses multiply instructions
@   - Calls: actor_get_pos, sub_0209AC94, sub_0209ADD4, obj_set_position, obj_flags_clear, obj_flags_set, sub_02113634
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113634:
    .arm
    mul      sb, r6, r4               @ 02113634 960409e0
    ldr      r0, [r5, sb]             @ 02113638 090095e7
    add      r7, r5, sb               @ 0211363C 097085e0
    tst      r0, #1                   @ 02113640 010010e3
    ldr      r8, [r7, #8]             @ 02113644 088097e5
    beq      loc_02113704             @ 02113648 2d00000a
    tst      r0, #4                   @ 0211364C 040010e3
    beq      loc_02113704             @ 02113650 2b00000a
    tst      r0, #0x20                @ 02113654 200010e3
    beq      loc_02113704             @ 02113658 2900000a
    ldr      r1, [r7, #4]             @ 0211365C 041097e5
    mov      r0, #0                   @ 02113660 0000a0e3
    add      r2, sp, #0               @ 02113664 00208de2
    add      r3, sp, #4               @ 02113668 04308de2
    bl       actor_get_pos            @ 0211366C 0760feeb
    add      r0, sl, sb               @ 02113670 09008ae0
    ldrsh    r0, [r0, #0x20]          @ 02113674 f002d0e1
    ldrsb    r1, [r8, #0x3b]          @ 02113678 db13d8e1
    cmp      r1, r0                   @ 0211367C 000051e1
    beq      loc_0211369C             @ 02113680 0500000a
    strh     r1, [r7, #0xc]           @ 02113684 bc10c7e1
    ldrsh    r1, [r7, #0xc]           @ 02113688 fc10d7e1
    ldr      r0, [r7, #0x14]          @ 0211368C 140097e5
    mov      r2, #0x1000              @ 02113690 012aa0e3
    smulbb   r1, r1, fp               @ 02113694 810b61e1
    bl       sub_0209AC94             @ 02113698 7d1dfeeb
loc_0211369C:
    ldr      r1, [sp]                 @ 0211369C 00109de5
    ldr      r0, [r7, #0x14]          @ 021136A0 140097e5
    sub      r1, r1, #0xc             @ 021136A4 0c1041e2
    ldr      r2, [sp, #4]             @ 021136A8 04209de5
    bl       sub_0209ADD4             @ 021136AC c81dfeeb
    ldr      r0, [r7, #0x10]          @ 021136B0 100097e5
    ldr      r1, [sp]                 @ 021136B4 00109de5
    ldr      r2, [sp, #4]             @ 021136B8 04209de5
    bl       obj_set_position         @ 021136BC e8c5fdeb
    ldr      r0, [r7, #0x18]          @ 021136C0 180097e5
    ldr      r1, [sp]                 @ 021136C4 00109de5
    ldr      r2, [sp, #4]             @ 021136C8 04209de5
    bl       obj_set_position         @ 021136CC e4c5fdeb
    ldr      r0, [r7]                 @ 021136D0 000097e5
    tst      r0, #0x40                @ 021136D4 400010e3
    beq      loc_021136F8             @ 021136D8 0600000a
    ldrh     r0, [r8, #0x6c]          @ 021136DC bc06d8e1
    tst      r0, #8                   @ 021136E0 080010e3
    beq      loc_021136F8             @ 021136E4 0300000a
    ldr      r0, [r7, #0x18]          @ 021136E8 180097e5
    mov      r1, #2                   @ 021136EC 0210a0e3
    bl       obj_flags_clear          @ 021136F0 6dc6fdeb
    b        loc_02113704             @ 021136F4 020000ea
loc_021136F8:
    ldr      r0, [r7, #0x18]          @ 021136F8 180097e5
    mov      r1, #2                   @ 021136FC 0210a0e3
    bl       obj_flags_set            @ 02113700 5fc6fdeb
loc_02113704:
    ldr      r0, [sl, #0x158]         @ 02113704 58019ae5
    add      r6, r6, #1               @ 02113708 016086e2
    cmp      r6, r0                   @ 0211370C 000056e1
    blt      sub_02113634             @ 02113710 c7ffffba
    add      sp, sp, #8               @ 02113714 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 02113718 f88fbde8

@ ======================================================================
@ sub_0211371C  [arm]  addr=0x0211371C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_0211371C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 0211371C f8402de9
    mov      r7, r0                   @ 02113720 0070a0e1
    ldr      r0, [r7, #0x158]         @ 02113724 580197e5
    mov      r6, #0                   @ 02113728 0060a0e3
    cmp      r0, #0                   @ 0211372C 000050e3
    pople    {r3, r4, r5, r6, r7, pc} @ 02113730 f880bdd8
    add      r5, r7, #0x14            @ 02113734 145087e2
    mov      r4, #0x1c                @ 02113738 1c40a0e3

@ ======================================================================
@ sub_0211373C  [arm]  addr=0x0211373C size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02113758, sub_0211373C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211373C:
    .arm
    mla      r0, r6, r4, r5           @ 0211373C 965420e0
    bl       sub_02113758             @ 02113740 040000eb
    ldr      r0, [r7, #0x158]         @ 02113744 580197e5
    add      r6, r6, #1               @ 02113748 016086e2
    cmp      r6, r0                   @ 0211374C 000056e1
    blt      sub_0211373C             @ 02113750 f9ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 02113754 f880bde8

@ ======================================================================
@ sub_02113758  [arm]  addr=0x02113758 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AC68, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113758:
    .arm
    push     {r4, lr}                 @ 02113758 10402de9
    mov      r4, r0                   @ 0211375C 0040a0e1
    ldr      r0, [r4]                 @ 02113760 000094e5
    tst      r0, #1                   @ 02113764 010010e3
    popeq    {r4, pc}                 @ 02113768 1080bd08
    tst      r0, #4                   @ 0211376C 040010e3
    popeq    {r4, pc}                 @ 02113770 1080bd08
    tst      r0, #0x20                @ 02113774 200010e3
    popeq    {r4, pc}                 @ 02113778 1080bd08
    ldr      r0, [r4, #0x14]          @ 0211377C 140094e5
    bl       sub_0209AC68             @ 02113780 381dfeeb
    ldr      r0, [r4, #0x10]          @ 02113784 100094e5
    bl       obj_destroy              @ 02113788 85c5fdeb
    ldr      r0, [r4, #0x18]          @ 0211378C 180094e5
    bl       obj_destroy              @ 02113790 83c5fdeb
    ldr      r0, [r4]                 @ 02113794 000094e5
    bic      r0, r0, #0x60            @ 02113798 6000c0e3
    str      r0, [r4]                 @ 0211379C 000084e5
    pop      {r4, pc}                 @ 021137A0 1080bde8

@ ======================================================================
@ sub_021137A4  [arm]  addr=0x021137A4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, sub_020AE8B8, sub_021137F0
@   - Called from 2 known site(s)
@ ======================================================================
sub_021137A4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 021137A4 f8412de9
    sub      sp, sp, #4               @ 021137A8 04d04de2
    mov      r8, r0                   @ 021137AC 0080a0e1
    mov      r7, r1                   @ 021137B0 0170a0e1
    mov      r0, #0                   @ 021137B4 0000a0e3
    mov      r6, r2                   @ 021137B8 0260a0e1
    mov      r5, r3                   @ 021137BC 0350a0e1
    bl       save_digimon_get         @ 021137C0 a769feeb
    mov      r4, r0                   @ 021137C4 0040a0e1
    mov      r0, r7                   @ 021137C8 0700a0e1
    bl       sub_020AE8B8             @ 021137CC 396cfeeb
    str      r5, [sp]                 @ 021137D0 00508de5
    mov      r1, r4                   @ 021137D4 0410a0e1
    mov      r3, r6                   @ 021137D8 0630a0e1
    mov      r2, r0                   @ 021137DC 0020a0e1
    mov      r0, r8                   @ 021137E0 0800a0e1
    bl       sub_021137F0             @ 021137E4 010000eb
    add      sp, sp, #4               @ 021137E8 04d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 021137EC f881bde8

@ ======================================================================
@ sub_021137F0  [arm]  addr=0x021137F0 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_021133D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_021137F0:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 021137F0 f0472de9
    ldr      r6, [sp, #0x20]          @ 021137F4 20609de5
    movs     r7, r2                   @ 021137F8 0270b0e1
    mov      r4, r0                   @ 021137FC 0040a0e1
    mov      r8, r1                   @ 02113800 0180a0e1
    mov      r5, r3                   @ 02113804 0350a0e1
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 02113808 f087bd08
    mov      r0, r6                   @ 0211380C 0600a0e1
    mov      r1, r4                   @ 02113810 0410a0e1
    bl       sub_021133D8             @ 02113814 effeffeb
    str      r5, [r6]                 @ 02113818 005086e5
    ldrsb    r0, [r7, #0xa0]          @ 0211381C d00ad7e1
    mov      r2, #0                   @ 02113820 0020a0e3
    cmp      r4, #0                   @ 02113824 000054e3
    str      r0, [r6, #8]             @ 02113828 080086e5
    ldrsb    r3, [r7, #0xa1]          @ 0211382C d13ad7e1
    sub      r1, r2, #1               @ 02113830 011042e2
    add      r0, r6, #0x100           @ 02113834 010c86e2
    str      r3, [r6, #0xc]           @ 02113838 0c3086e5
    str      r2, [r6, #0x154]         @ 0211383C 542186e5
    str      r2, [r6, #0x158]         @ 02113840 582186e5
    str      r7, [r6, #0x10]          @ 02113844 107086e5
    strh     r1, [r0, #0x60]          @ 02113848 b016c0e1
    moveq    r0, #0xf                 @ 0211384C 0f00a003
    movne    r0, #0xe                 @ 02113850 0e00a013
    strb     r0, [r6, #0x168]         @ 02113854 6801c6e5
    mov      r5, #0                   @ 02113858 0050a0e3
    mov      r4, #1                   @ 0211385C 0140a0e3
    mov      sb, #0x1c                @ 02113860 1c90a0e3

@ ======================================================================
@ sub_02113864  [arm]  addr=0x02113864 size=0x4C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AE970, sub_02113908, sub_02113864
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113864:
    .arm
    mov      r0, r7                   @ 02113864 0700a0e1
    mov      r1, r5                   @ 02113868 0510a0e1
    bl       sub_020AE970             @ 0211386C 3f6cfeeb
    cmp      r1, #0                   @ 02113870 000051e3
    cmpeq    r0, #0                   @ 02113874 00005003
    beq      loc_0211389C             @ 02113878 0700000a
    mla      sl, r5, sb, r6           @ 0211387C 95692ae0
    mov      r2, r8                   @ 02113880 0820a0e1
    str      r4, [sl, #0x14]          @ 02113884 14408ae5
    bl       sub_02113908             @ 02113888 1e0000eb
    str      r0, [sl, #0x1c]          @ 0211388C 1c008ae5
    ldr      r0, [r6, #0x158]         @ 02113890 580196e5
    add      r0, r0, #1               @ 02113894 010080e2
    str      r0, [r6, #0x158]         @ 02113898 580186e5
loc_0211389C:
    add      r5, r5, #1               @ 0211389C 015085e2
    cmp      r5, #8                   @ 021138A0 080055e3
    blt      sub_02113864             @ 021138A4 eeffffba
    mov      r5, #0                   @ 021138A8 0050a0e3
    mov      r4, #1                   @ 021138AC 0140a0e3

@ ======================================================================
@ cache_mpu_021138B0  [arm]  addr=0x021138B0 size=0x58  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: thunk_020AEDCC, thunk_020AEFBC, cache_mpu_021138B0, cache_mpu_02113D4C
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_021138B0:
    .arm
    add      r0, r6, r5, lsl #4       @ 021138B0 050286e0
    str      r4, [r0, #0xf4]          @ 021138B4 f44080e5
    ldr      r0, [r6, #0x10]          @ 021138B8 100096e5
    mov      r1, r5                   @ 021138BC 0510a0e1
    bl       thunk_020AEDCC           @ 021138C0 416dfeeb
    add      r1, r6, r5, lsl #4       @ 021138C4 051286e0
    strh     r0, [r1, #0xfc]          @ 021138C8 bc0fc1e1
    ldrsh    r1, [r1, #0xfc]          @ 021138CC fc1fd1e1
    ldr      r0, [r6, #0x10]          @ 021138D0 100096e5
    bl       thunk_020AEFBC           @ 021138D4 b86dfeeb
    cmp      r1, #0                   @ 021138D8 000051e3
    cmpeq    r0, #0                   @ 021138DC 00005003
    addne    r1, r6, r5, lsl #4       @ 021138E0 05128610
    ldrne    r0, [r1, #0xf4]          @ 021138E4 f4009115
    add      r5, r5, #1               @ 021138E8 015085e2
    orrne    r0, r0, #2               @ 021138EC 02008013
    strne    r0, [r1, #0xf4]          @ 021138F0 f4008115
    cmp      r5, #6                   @ 021138F4 060055e3
    blt      cache_mpu_021138B0       @ 021138F8 ecffffba
    mov      r0, r6                   @ 021138FC 0600a0e1
    bl       cache_mpu_02113D4C       @ 02113900 110100eb
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 02113904 f087bde8

@ ======================================================================
@ sub_02113908  [arm]  addr=0x02113908 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113908:
    .arm
    push     {r3, r4, r5, lr}         @ 02113908 38402de9
    mov      r5, #0                   @ 0211390C 0050a0e3
    mov      r3, #0x78                @ 02113910 7830a0e3

@ ======================================================================
@ sub_02113914  [arm]  addr=0x02113914 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02113914
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113914:
    .arm
    mul      lr, r5, r3               @ 02113914 95030ee0
    add      r4, r2, lr               @ 02113918 0e4082e0
    ldr      ip, [r4, #4]             @ 0211391C 04c094e5
    ldr      lr, [r2, lr]             @ 02113920 0ee092e7
    cmp      r1, ip                   @ 02113924 0c0051e1
    cmpeq    r0, lr                   @ 02113928 0e005001
    moveq    r0, r4                   @ 0211392C 0400a001
    popeq    {r3, r4, r5, pc}         @ 02113930 3880bd08
    add      r5, r5, #1               @ 02113934 015085e2
    cmp      r5, #0x28                @ 02113938 280055e3
    blt      sub_02113914             @ 0211393C f4ffffba
    mov      r0, #0                   @ 02113940 0000a0e3
    pop      {r3, r4, r5, pc}         @ 02113944 3880bde8

@ ======================================================================
@ sub_02113948  [arm]  addr=0x02113948 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02114434
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113948:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02113948 f0412de9
    mov      r6, r0                   @ 0211394C 0060a0e1
    mov      r7, #0                   @ 02113950 0070a0e3
    str      r7, [r6, #0x154]         @ 02113954 547186e5
    str      r7, [r6, #0x158]         @ 02113958 587186e5
    bl       sub_02114434             @ 0211395C b40200eb
    mov      r5, #1                   @ 02113960 0150a0e3
    mov      r4, #0x1c                @ 02113964 1c40a0e3

@ ======================================================================
@ sub_02113968  [arm]  addr=0x02113968 size=0x48  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AE970, digimon_find_by_uid, sub_02113968
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113968:
    .arm
    ldr      r0, [r6, #0x10]          @ 02113968 100096e5
    mov      r1, r7                   @ 0211396C 0710a0e1
    bl       sub_020AE970             @ 02113970 fe6bfeeb
    cmp      r1, #0                   @ 02113974 000051e3
    cmpeq    r0, #0                   @ 02113978 00005003
    beq      loc_0211399C             @ 0211397C 0600000a
    mla      r8, r7, r4, r6           @ 02113980 976428e0
    str      r5, [r8, #0x14]          @ 02113984 145088e5
    bl       digimon_find_by_uid      @ 02113988 4769feeb
    str      r0, [r8, #0x1c]          @ 0211398C 1c0088e5
    ldr      r0, [r6, #0x158]         @ 02113990 580196e5
    add      r0, r0, #1               @ 02113994 010080e2
    str      r0, [r6, #0x158]         @ 02113998 580186e5
loc_0211399C:
    add      r7, r7, #1               @ 0211399C 017087e2
    cmp      r7, #8                   @ 021139A0 080057e3
    blt      sub_02113968             @ 021139A4 efffffba
    mov      r5, #0                   @ 021139A8 0050a0e3
    mov      r4, #1                   @ 021139AC 0140a0e3

@ ======================================================================
@ sub_021139B0  [arm]  addr=0x021139B0 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020AEDCC, thunk_020AEFBC, sub_021139B0, sub_021141D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_021139B0:
    .arm
    add      r0, r6, r5, lsl #4       @ 021139B0 050286e0
    str      r4, [r0, #0xf4]          @ 021139B4 f44080e5
    ldr      r0, [r6, #0x10]          @ 021139B8 100096e5
    mov      r1, r5                   @ 021139BC 0510a0e1
    bl       thunk_020AEDCC           @ 021139C0 016dfeeb
    add      r1, r6, r5, lsl #4       @ 021139C4 051286e0
    strh     r0, [r1, #0xfc]          @ 021139C8 bc0fc1e1
    ldrsh    r1, [r1, #0xfc]          @ 021139CC fc1fd1e1
    ldr      r0, [r6, #0x10]          @ 021139D0 100096e5
    bl       thunk_020AEFBC           @ 021139D4 786dfeeb
    cmp      r1, #0                   @ 021139D8 000051e3
    cmpeq    r0, #0                   @ 021139DC 00005003
    addne    r1, r6, r5, lsl #4       @ 021139E0 05128610
    ldrne    r0, [r1, #0xf4]          @ 021139E4 f4009115
    add      r5, r5, #1               @ 021139E8 015085e2
    orrne    r0, r0, #2               @ 021139EC 02008013
    strne    r0, [r1, #0xf4]          @ 021139F0 f4008115
    cmp      r5, #6                   @ 021139F4 060055e3
    blt      sub_021139B0             @ 021139F8 ecffffba
    ldr      r1, [r6]                 @ 021139FC 001096e5
    mov      r0, r6                   @ 02113A00 0600a0e1
    orr      r1, r1, #0x30            @ 02113A04 301081e3
    str      r1, [r6]                 @ 02113A08 001086e5
    bl       sub_021141D8             @ 02113A0C f10100eb
    pop      {r4, r5, r6, r7, r8, pc} @ 02113A10 f081bde8

@ ======================================================================
@ sub_02113A14  [arm]  addr=0x02113A14 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02114434, sub_020AAD7C
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113A14:
    .arm
    push     {r4, lr}                 @ 02113A14 10402de9
    mov      r4, r0                   @ 02113A18 0040a0e1
    bl       sub_02114434             @ 02113A1C 840200eb
    ldr      r0, [r4, #4]             @ 02113A20 040094e5
    bl       sub_020AAD7C             @ 02113A24 d45cfeeb
    pop      {r4, pc}                 @ 02113A28 1080bde8

@ ======================================================================
@ sub_02113A2C  [arm]  addr=0x02113A2C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AAE68
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113A2C:
    .arm
    push     {r3, lr}                 @ 02113A2C 08402de9
    bl       sub_020AAE68             @ 02113A30 0c5dfeeb
    cmp      r0, #0                   @ 02113A34 000050e3
    movne    r0, #1                   @ 02113A38 0100a013
    moveq    r0, #0                   @ 02113A3C 0000a003
    pop      {r3, pc}                 @ 02113A40 0880bde8

@ ======================================================================
@ sub_02113A44  [arm]  addr=0x02113A44 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113A44:
    .arm
    ldr      r1, [r0, #0x88]          @ 02113A44 881090e5
    mov      r3, #0                   @ 02113A48 0030a0e3
    str      r3, [r1, #4]             @ 02113A4C 043081e5
    ldr      r1, [r0, #0x88]          @ 02113A50 881090e5
    mov      r2, #8                   @ 02113A54 0820a0e3
    strh     r2, [r1, #0xa]           @ 02113A58 ba20c1e1
    ldr      r1, [r0, #0x88]          @ 02113A5C 881090e5
    strh     r3, [r1, #8]             @ 02113A60 b830c1e1

@ ======================================================================
@ sub_02113A64  [arm]  addr=0x02113A64 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02113A64
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113A64:
    .arm
    ldr      r1, [r0, #0x88]          @ 02113A64 881090e5
    add      r2, r3, #0x40000000      @ 02113A68 012183e2
    add      r1, r1, r3, lsl #2       @ 02113A6C 031181e0
    add      r3, r3, #1               @ 02113A70 013083e2
    str      r2, [r1, #0xc]           @ 02113A74 0c2081e5
    cmp      r3, #8                   @ 02113A78 080053e3
    blt      sub_02113A64             @ 02113A7C f8ffffba
    ldr      r0, [r0, #0x88]          @ 02113A80 880090e5
    mov      r1, #4                   @ 02113A84 0410a0e3
    str      r1, [r0]                 @ 02113A88 001080e5
    bx       lr                       @ 02113A8C 1eff2fe1

@ ======================================================================
@ sub_02113A90  [arm]  addr=0x02113A90 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02113B70
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113A90:
    .arm
    push     {r3, r4, r5, lr}         @ 02113A90 38402de9
    sub      sp, sp, #8               @ 02113A94 08d04de2
    mov      r5, r0                   @ 02113A98 0050a0e1
    ldr      r0, [r5, #0x2c]          @ 02113A9C 2c0095e5
    cmn      r0, #1                   @ 02113AA0 010070e3
    addeq    sp, sp, #8               @ 02113AA4 08d08d02
    popeq    {r3, r4, r5, pc}         @ 02113AA8 3880bd08
    ldr      r0, [r5, #0x1c]          @ 02113AAC 1c0095e5
    tst      r0, #0x2000000           @ 02113AB0 020410e3
    addne    sp, sp, #8               @ 02113AB4 08d08d12
    popne    {r3, r4, r5, pc}         @ 02113AB8 3880bd18
    ldr      r1, [r5, #0x88]          @ 02113ABC 881095e5
    ldr      r0, [r1, #4]             @ 02113AC0 040091e5
    cmp      r0, #0                   @ 02113AC4 000050e3
    subgt    r0, r0, #1               @ 02113AC8 010040c2
    strgt    r0, [r1, #4]             @ 02113ACC 040081c5
    addgt    sp, sp, #8               @ 02113AD0 08d08dc2
    popgt    {r3, r4, r5, pc}         @ 02113AD4 3880bdc8
    ldr      r0, [r1]                 @ 02113AD8 000091e5
    tst      r0, #4                   @ 02113ADC 040010e3
    beq      loc_02113B88             @ 02113AE0 2800000a
    ldrsh    r0, [r1, #0xa]           @ 02113AE4 fa00d1e1
    mov      r4, #0                   @ 02113AE8 0040a0e3
    cmp      r0, #0                   @ 02113AEC 000050e3
    ble      sub_02113B70             @ 02113AF0 1e0000da

@ ======================================================================
@ sub_02113AF4  [arm]  addr=0x02113AF4 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020791F4, sub_02113AF4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113AF4:
    .arm
    lsl      r0, r0, #0x10            @ 02113AF4 0008a0e1
    lsr      r0, r0, #0x10            @ 02113AF8 2008a0e1
    bl       sub_020791F4             @ 02113AFC bc95fdeb
    cmp      r0, r4                   @ 02113B00 040050e1
    beq      loc_02113B5C             @ 02113B04 1400000a
    ldr      r2, [r5, #0x88]          @ 02113B08 882095e5
    add      r1, r2, r0, lsl #2       @ 02113B0C 001182e0
    add      r2, r2, r4, lsl #2       @ 02113B10 042182e0
    ldr      r3, [r1, #0xc]           @ 02113B14 0c3091e5
    ldr      r1, [r2, #0xc]           @ 02113B18 0c1092e5
    sub      r1, r3, r1               @ 02113B1C 011043e0
    str      r1, [r2, #0xc]           @ 02113B20 0c1082e5
    ldr      r1, [r5, #0x88]          @ 02113B24 881095e5
    add      r3, r1, r0, lsl #2       @ 02113B28 003181e0
    add      r1, r1, r4, lsl #2       @ 02113B2C 041181e0
    ldr      r2, [r3, #0xc]           @ 02113B30 0c2093e5
    ldr      r1, [r1, #0xc]           @ 02113B34 0c1091e5
    sub      r1, r2, r1               @ 02113B38 011042e0
    str      r1, [r3, #0xc]           @ 02113B3C 0c1083e5
    ldr      r1, [r5, #0x88]          @ 02113B40 881095e5
    add      r2, r1, r4, lsl #2       @ 02113B44 042181e0
    add      r0, r1, r0, lsl #2       @ 02113B48 000181e0
    ldr      r1, [r2, #0xc]           @ 02113B4C 0c1092e5
    ldr      r0, [r0, #0xc]           @ 02113B50 0c0090e5
    add      r0, r1, r0               @ 02113B54 000081e0
    str      r0, [r2, #0xc]           @ 02113B58 0c0082e5
loc_02113B5C:
    ldr      r1, [r5, #0x88]          @ 02113B5C 881095e5
    add      r4, r4, #1               @ 02113B60 014084e2
    ldrsh    r0, [r1, #0xa]           @ 02113B64 fa00d1e1
    cmp      r4, r0                   @ 02113B68 000054e1
    blt      sub_02113AF4             @ 02113B6C e0ffffba

@ ======================================================================
@ sub_02113B70  [arm]  addr=0x02113B70 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ABB94, actor_get_pos, camera_set
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113B70:
    .arm
    mov      r0, #0                   @ 02113B70 0000a0e3
    strh     r0, [r1, #8]             @ 02113B74 b800c1e1
    ldr      r1, [r5, #0x88]          @ 02113B78 881095e5
    ldr      r0, [r1]                 @ 02113B7C 000091e5
    bic      r0, r0, #4               @ 02113B80 0400c0e3
    str      r0, [r1]                 @ 02113B84 000081e5
loc_02113B88:
    mov      r4, #1                   @ 02113B88 0140a0e3
    mov      r0, r4                   @ 02113B8C 0400a0e1
    bl       sub_020ABB94             @ 02113B90 ff5ffeeb
    cmp      r0, #0                   @ 02113B94 000050e3
    addne    sp, sp, #8               @ 02113B98 08d08d12
    popne    {r3, r4, r5, pc}         @ 02113B9C 3880bd18
    ldr      r1, [r5, #0x88]          @ 02113BA0 881095e5
    ldrsh    r0, [r1, #8]             @ 02113BA4 f800d1e1
    add      r0, r1, r0, lsl #2       @ 02113BA8 000181e0
    ldr      r1, [r0, #0xc]           @ 02113BAC 0c1090e5
    tst      r1, #0x40000000          @ 02113BB0 010111e3
    beq      loc_02113BEC             @ 02113BB4 0c00000a
    bl       #0x223ecfc               @ 02113BB8 4fac04eb
    ldr      r2, [r5, #0x88]          @ 02113BBC 882095e5
    ldrsh    r1, [r2, #8]             @ 02113BC0 f810d2e1
    add      r1, r2, r1, lsl #2       @ 02113BC4 011182e0
    ldr      r1, [r1, #0xc]           @ 02113BC8 0c1091e5
    bic      r2, r1, #0x40000000      @ 02113BCC 0121c1e3
    lsl      r1, r2, #2               @ 02113BD0 0211a0e1
    ldrsh    r1, [r0, r1]             @ 02113BD4 f11090e1
    add      r0, r0, r2, lsl #2       @ 02113BD8 020180e0
    str      r1, [sp, #4]             @ 02113BDC 04108de5
    ldrsh    r0, [r0, #2]             @ 02113BE0 f200d0e1
    str      r0, [sp]                 @ 02113BE4 00008de5
    b        loc_02113BFC             @ 02113BE8 030000ea
loc_02113BEC:
    add      r2, sp, #4               @ 02113BEC 04208de2
    add      r3, sp, #0               @ 02113BF0 00308de2
    mov      r0, r4                   @ 02113BF4 0400a0e1
    bl       actor_get_pos            @ 02113BF8 a45efeeb
loc_02113BFC:
    ldr      r1, [sp, #4]             @ 02113BFC 04109de5
    ldr      r0, [sp]                 @ 02113C00 00009de5
    ldr      r3, [pc, #0x4c]          @ 02113C04 4c309fe5
    sub      r2, r0, #0x60            @ 02113C08 602040e2
    sub      r1, r1, #0x80            @ 02113C0C 801041e2
    mov      r0, #1                   @ 02113C10 0100a0e3
    bl       camera_set               @ 02113C14 c55ffeeb
    ldr      r0, [r5, #0x88]          @ 02113C18 880095e5
    mov      r1, #0                   @ 02113C1C 0010a0e3
    str      r1, [r0, #4]             @ 02113C20 041080e5
    ldr      r1, [r5, #0x88]          @ 02113C24 881095e5
    ldrsh    r0, [r1, #8]             @ 02113C28 f800d1e1
    add      r0, r0, #1               @ 02113C2C 010080e2
    strh     r0, [r1, #8]             @ 02113C30 b800c1e1
    ldr      r2, [r5, #0x88]          @ 02113C34 882095e5
    ldrsh    r1, [r2, #8]             @ 02113C38 f810d2e1
    ldrsh    r0, [r2, #0xa]           @ 02113C3C fa00d2e1
    cmp      r1, r0                   @ 02113C40 000051e1
    ldrge    r0, [r2]                 @ 02113C44 000092a5
    orrge    r0, r0, #4               @ 02113C48 040080a3
    strge    r0, [r2]                 @ 02113C4C 000082a5
    add      sp, sp, #8               @ 02113C50 08d08de2
    pop      {r3, r4, r5, pc}         @ 02113C54 3880bde8
    .word    0x0000099A          @ 02113C58

@ ======================================================================
@ sub_02113C5C  [arm]  addr=0x02113C5C size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE81C, sub_02113CF4, sub_02113CBC
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113C5C:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02113C5C f0412de9
    sub      sp, sp, #8               @ 02113C60 08d04de2
    mvn      r5, #0                   @ 02113C64 0050e0e3
    bl       sub_020AE81C             @ 02113C68 eb6afeeb
    mov      r6, r0                   @ 02113C6C 0060a0e1
    cmp      r6, #0                   @ 02113C70 000056e3
    ble      sub_02113CF4             @ 02113C74 1e0000da
    mov      r8, #0                   @ 02113C78 0080a0e3
    mov      r7, r8                   @ 02113C7C 0870a0e1
    ble      sub_02113CBC             @ 02113C80 0d0000da
    add      r4, sp, #0               @ 02113C84 00408de2

@ ======================================================================
@ sub_02113C88  [arm]  addr=0x02113C88 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AEB70, sub_020AE97C, sub_02113C88
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113C88:
    .arm
    mov      r0, r7                   @ 02113C88 0700a0e1
    bl       sub_020AEB70             @ 02113C8C b76bfeeb
    cmp      r0, r5                   @ 02113C90 050050e1
    beq      loc_02113CB0             @ 02113C94 0500000a
    mov      r0, r7                   @ 02113C98 0700a0e1
    bl       sub_020AE97C             @ 02113C9C 366bfeeb
    cmp      r0, #0                   @ 02113CA0 000050e3
    lslgt    r0, r8, #1               @ 02113CA4 8800a0c1
    strhgt   r7, [r4, r0]             @ 02113CA8 b07084c1
    addgt    r8, r8, #1               @ 02113CAC 018088c2
loc_02113CB0:
    add      r7, r7, #1               @ 02113CB0 017087e2
    cmp      r7, r6                   @ 02113CB4 060057e1
    blt      sub_02113C88             @ 02113CB8 f2ffffba

@ ======================================================================
@ sub_02113CBC  [arm]  addr=0x02113CBC size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02113CE0, sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113CBC:
    .arm
    cmp      r8, #0                   @ 02113CBC 000058e3
    ble      sub_02113CE0             @ 02113CC0 060000da
    lsl      r0, r8, #0x10            @ 02113CC4 0808a0e1
    lsr      r0, r0, #0x10            @ 02113CC8 2008a0e1
    bl       sub_020791F4             @ 02113CCC 4895fdeb
    add      r1, sp, #0               @ 02113CD0 00108de2
    lsl      r0, r0, #1               @ 02113CD4 8000a0e1
    ldrsh    r5, [r1, r0]             @ 02113CD8 f05091e1
    b        sub_02113CF4             @ 02113CDC 040000ea

@ ======================================================================
@ sub_02113CE0  [arm]  addr=0x02113CE0 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113CE0:
    .arm
    lsl      r0, r6, #0x10            @ 02113CE0 0608a0e1
    lsr      r0, r0, #0x10            @ 02113CE4 2008a0e1
    bl       sub_020791F4             @ 02113CE8 4195fdeb
    lsl      r0, r0, #0x10            @ 02113CEC 0008a0e1
    asr      r5, r0, #0x10            @ 02113CF0 4058a0e1

@ ======================================================================
@ sub_02113CF4  [arm]  addr=0x02113CF4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113CF4:
    .arm
    mov      r0, r5                   @ 02113CF4 0500a0e1
    add      sp, sp, #8               @ 02113CF8 08d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02113CFC f081bde8

@ ======================================================================
@ sub_02113D00  [arm]  addr=0x02113D00 size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113D00:
    .arm
    ldr      r0, [pc, #0x3c]          @ 02113D00 3c009fe5
    ldr      r1, [r0, #4]             @ 02113D04 041090e5
    cmp      r1, #0                   @ 02113D08 000051e3
    moveq    r0, #0                   @ 02113D0C 0000a003
    bxeq     lr                       @ 02113D10 1eff2f01
    ldr      r0, [r1, #0x20]          @ 02113D14 200091e5
    cmp      r0, #0xc8                @ 02113D18 c80050e3
    ldreq    r0, [r1, #0x24]          @ 02113D1C 24009105
    cmneq    r0, #1                   @ 02113D20 01007003
    movne    r0, #0                   @ 02113D24 0000a013
    bxne     lr                       @ 02113D28 1eff2f11
    ldr      r1, [r1, #0x1c]          @ 02113D2C 1c1091e5
    ldr      r0, [pc, #0x10]          @ 02113D30 10009fe5
    tst      r1, r0                   @ 02113D34 000011e1
    moveq    r0, #1                   @ 02113D38 0100a003
    movne    r0, #0                   @ 02113D3C 0000a013
    bx       lr                       @ 02113D40 1eff2fe1
    .word    0x0223BBA0          @ 02113D44
    .word    0x4D880000          @ 02113D48

@ ======================================================================
@ cache_mpu_02113D4C  [arm]  addr=0x02113D4C size=0xD4  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_020AACFC, sub_021141D8, sub_0208BFE0
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_02113D4C:
    .arm
    push     {r4, lr}                 @ 02113D4C 10402de9
    mov      r4, r0                   @ 02113D50 0040a0e1
    ldr      r0, [r4, #8]             @ 02113D54 080094e5
    cmn      r0, #1                   @ 02113D58 010070e3
    popeq    {r4, pc}                 @ 02113D5C 1080bd08
    bl       #0x223ece8               @ 02113D60 e0ab04eb
    ldr      r1, [r4]                 @ 02113D64 001094e5
    tst      r1, #8                   @ 02113D68 080011e3
    beq      loc_02113D84             @ 02113D6C 0400000a
    ldrsh    r1, [r0]                 @ 02113D70 f010d0e1
    mov      r2, #0                   @ 02113D74 0020a0e3
    ldr      r0, [r4, #4]             @ 02113D78 040094e5
    mov      r3, r2                   @ 02113D7C 0230a0e1
    bl       cache_mpu_020AACFC       @ 02113D80 dd5bfeeb
loc_02113D84:
    mov      r0, r4                   @ 02113D84 0400a0e1
    bl       sub_021141D8             @ 02113D88 120100eb
    ldr      r0, [r4]                 @ 02113D8C 000094e5
    tst      r0, #4                   @ 02113D90 040010e3
    ldrne    r0, [r4, #0xc]           @ 02113D94 0c009415
    cmnne    r0, #1                   @ 02113D98 01007013
    popeq    {r4, pc}                 @ 02113D9C 1080bd08
    bl       #0x223ed18               @ 02113DA0 dcab04eb
    bl       sub_0208BFE0             @ 02113DA4 8de0fdeb
    pop      {r4, pc}                 @ 02113DA8 1080bde8
    .word    0xE12FFF1E          @ 02113DAC
    .word    0xE59F101C          @ 02113DB0
    .word    0xE5912004          @ 02113DB4
    .word    0xE3520000          @ 02113DB8
    .word    0x12000001          @ 02113DBC
    .word    0x1592101C          @ 02113DC0
    .word    0x13800101          @ 02113DC4
    .word    0x11810000          @ 02113DC8
    .word    0x1582001C          @ 02113DCC
    .word    0xE12FFF1E          @ 02113DD0
    .word    0x0223BBA0          @ 02113DD4
    .word    0xE59F0010          @ 02113DD8
    .word    0xE5900004          @ 02113DDC
    .word    0xE3500000          @ 02113DE0
    .word    0x03A00001          @ 02113DE4
    .word    0x13A00000          @ 02113DE8
    .word    0xE12FFF1E          @ 02113DEC
    .word    0x0223BBA0          @ 02113DF0
    .word    0xE59F0020          @ 02113DF4
    .word    0xE5900004          @ 02113DF8
    .word    0xE3500000          @ 02113DFC
    .word    0x03A00000          @ 02113E00
    .word    0x012FFF1E          @ 02113E04
    .word    0xE5900020          @ 02113E08
    .word    0xE35000C8          @ 02113E0C
    .word    0x03A00001          @ 02113E10
    .word    0x13A00000          @ 02113E14
    .word    0xE12FFF1E          @ 02113E18
    .word    0x0223BBA0          @ 02113E1C

@ ======================================================================
@ sub_02113E20  [arm]  addr=0x02113E20 size=0x12C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0207FB50, sub_02087A8C, sub_0207FE74, sub_0207FC98, sub_02114434, sub_02114604, gfx_draw_clipped, sub_0207FF4C
@   - Called from 2 known site(s)
@ ======================================================================
sub_02113E20:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02113E20 f0412de9
    sub      sp, sp, #0x10            @ 02113E24 10d04de2
    ldr      r6, [pc, #0x110]         @ 02113E28 10619fe5
    mov      r7, r0                   @ 02113E2C 0070a0e1
    ldr      r0, [r6, #4]             @ 02113E30 040096e5
    cmp      r0, #0                   @ 02113E34 000050e3
    addeq    sp, sp, #0x10            @ 02113E38 10d08d02
    popeq    {r4, r5, r6, r7, r8, pc} @ 02113E3C f081bd08
    mov      r5, #1                   @ 02113E40 0150a0e3
    mov      r4, #0                   @ 02113E44 0040a0e3
    mov      r0, r5                   @ 02113E48 0500a0e1
    mov      r1, r5                   @ 02113E4C 0510a0e1
    mov      r2, r4                   @ 02113E50 0420a0e1
    mov      r3, r4                   @ 02113E54 0430a0e1
    bl       sub_0207FB50             @ 02113E58 3caffdeb
    cmp      r7, #0                   @ 02113E5C 000057e3
    beq      loc_02113EE4             @ 02113E60 1f00000a
    ldr      r6, [r6, #4]             @ 02113E64 046096e5
    mov      r1, #0xd                 @ 02113E68 0d10a0e3
    ldrh     r2, [r6, #0x82]          @ 02113E6C b228d6e1
    ldr      r0, [pc, #0xcc]          @ 02113E70 cc009fe5 | ptr 0x0215C0D0
    mov      r8, #3                   @ 02113E74 0380a0e3
    str      r2, [sp]                 @ 02113E78 00208de5
    str      r1, [sp, #4]             @ 02113E7C 04108de5
    str      r0, [sp, #8]             @ 02113E80 08008de5
    ldr      r7, [pc, #0xbc]          @ 02113E84 bc709fe5
    mov      r0, r8                   @ 02113E88 0800a0e1
    mov      r1, r5                   @ 02113E8C 0510a0e1
    mov      r2, r5                   @ 02113E90 0520a0e1
    mov      r3, #0x78                @ 02113E94 7830a0e3
    str      r7, [sp, #0xc]           @ 02113E98 0c708de5
    bl       sub_02087A8C             @ 02113E9C facefdeb
    mov      r7, #2                   @ 02113EA0 0270a0e3
    mov      r0, r5                   @ 02113EA4 0500a0e1
    mov      r1, r7                   @ 02113EA8 0710a0e1
    mov      r2, #0x23                @ 02113EAC 2320a0e3
    bl       sub_0207FE74             @ 02113EB0 efaffdeb
    mov      r0, r5                   @ 02113EB4 0500a0e1
    str      r8, [sp]                 @ 02113EB8 00808de5
    mov      r1, r4                   @ 02113EBC 0410a0e1
    mov      r2, r5                   @ 02113EC0 0520a0e1
    mov      r3, r7                   @ 02113EC4 0730a0e1
    bl       sub_0207FC98             @ 02113EC8 72affdeb
    ldr      r0, [r6, #0x8c]          @ 02113ECC 8c0096e5
    bl       sub_02114434             @ 02113ED0 570100eb
    mov      r0, r4                   @ 02113ED4 0400a0e1
    bl       sub_02114604             @ 02113ED8 c90100eb
    add      sp, sp, #0x10            @ 02113EDC 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02113EE0 f081bde8
loc_02113EE4:
    mov      r0, #0x20                @ 02113EE4 2000a0e3
    str      r0, [sp]                 @ 02113EE8 00008de5
    str      r0, [sp, #4]             @ 02113EEC 04008de5
    mov      r0, r5                   @ 02113EF0 0500a0e1
    mov      r1, r5                   @ 02113EF4 0510a0e1
    mov      r2, r4                   @ 02113EF8 0420a0e1
    mov      r3, r4                   @ 02113EFC 0430a0e1
    str      r4, [sp, #8]             @ 02113F00 08408de5
    bl       gfx_draw_clipped         @ 02113F04 7aa5fdeb
    mov      r6, #2                   @ 02113F08 0260a0e3
    mov      ip, #3                   @ 02113F0C 03c0a0e3
    mov      r0, r5                   @ 02113F10 0500a0e1
    mov      r1, r5                   @ 02113F14 0510a0e1
    mov      r2, r4                   @ 02113F18 0420a0e1
    mov      r3, r6                   @ 02113F1C 0630a0e1
    str      ip, [sp]                 @ 02113F20 00c08de5
    bl       sub_0207FC98             @ 02113F24 5baffdeb
    mov      r0, r5                   @ 02113F28 0500a0e1
    bl       sub_0207FF4C             @ 02113F2C 06b0fdeb
    sub      r0, r6, #3               @ 02113F30 030046e2
    bl       sub_02114604             @ 02113F34 b20100eb
    add      sp, sp, #0x10            @ 02113F38 10d08de2
    pop      {r4, r5, r6, r7, r8, pc} @ 02113F3C f081bde8
    .word    0x0223BBA0          @ 02113F40
    .word    0x0215C0D0          @ 02113F44
    .word    0x0223BBA8          @ 02113F48

@ ======================================================================
@ sub_02113F4C  [arm]  addr=0x02113F4C size=0x4C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02113F4C:
    .arm
    ldr      r1, [pc, #0x14]          @ 02113F4C 14109fe5
    ldr      r2, [r1, #4]             @ 02113F50 042091e5
    cmp      r2, #0                   @ 02113F54 000052e3
    ldrne    r1, [r2, #0x1c]          @ 02113F58 1c109215
    orrne    r0, r1, r0               @ 02113F5C 00008111
    strne    r0, [r2, #0x1c]          @ 02113F60 1c008215
    bx       lr                       @ 02113F64 1eff2fe1
    .word    0x0223BBA0          @ 02113F68
    .word    0xE59F0020          @ 02113F6C
    .word    0xE5900004          @ 02113F70
    .word    0xE3500000          @ 02113F74
    .word    0x03A00001          @ 02113F78
    .word    0x012FFF1E          @ 02113F7C
    .word    0xE590001C          @ 02113F80
    .word    0xE3100303          @ 02113F84
    .word    0x03A00001          @ 02113F88
    .word    0x13A00000          @ 02113F8C
    .word    0xE12FFF1E          @ 02113F90
    .word    0x0223BBA0          @ 02113F94

@ ======================================================================
@ thunk_02113F98  [arm]  addr=0x02113F98 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02113F98:
    .arm
    ldr      r1, [pc, #4]             @ 02113F98 04109fe5
    str      r0, [r1]                 @ 02113F9C 000081e5
    bx       lr                       @ 02113FA0 1eff2fe1
    .word    0x0223BBA0          @ 02113FA4

@ ======================================================================
@ sub_02113FA8  [arm]  addr=0x02113FA8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02113FA8:
    .arm
    ldr      r0, [pc, #0x10]          @ 02113FA8 10009fe5
    ldr      r0, [r0]                 @ 02113FAC 000090e5
    cmp      r0, #0                   @ 02113FB0 000050e3
    moveq    r0, #1                   @ 02113FB4 0100a003
    movne    r0, #0                   @ 02113FB8 0000a013
    bx       lr                       @ 02113FBC 1eff2fe1
    .word    0x0223BBA0          @ 02113FC0

@ ======================================================================
@ sub_02113FC4  [arm]  addr=0x02113FC4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_02113FC4:
    .arm
    ldr      r0, [pc, #8]             @ 02113FC4 08009fe5
    mov      r1, #0                   @ 02113FC8 0010a0e3
    str      r1, [r0]                 @ 02113FCC 001080e5
    bx       lr                       @ 02113FD0 1eff2fe1
    .word    0x0223BBA0          @ 02113FD4

@ ======================================================================
@ thunk_02113FD8  [arm]  addr=0x02113FD8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02113FD8:
    .arm
    ldr      r0, [pc, #4]             @ 02113FD8 04009fe5
    ldr      r0, [r0]                 @ 02113FDC 000090e5
    bx       lr                       @ 02113FE0 1eff2fe1
    .word    0x0223BBA0          @ 02113FE4

@ ======================================================================
@ sub_02113FE8  [arm]  addr=0x02113FE8 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02113FE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02113FE8 f8402de9
    sub      sp, sp, #0x28            @ 02113FEC 28d04de2
    mov      r7, r0                   @ 02113FF0 0070a0e1
    ldr      lr, [r7, #0x158]         @ 02113FF4 58e197e5
    mov      r4, #0                   @ 02113FF8 0040a0e3
    cmp      lr, #0                   @ 02113FFC 00005ee3
    addle    sp, sp, #0x28            @ 02114000 28d08dd2
    pople    {r3, r4, r5, r6, r7, pc} @ 02114004 f880bdd8
    mov      r0, #0x1c                @ 02114008 1c00a0e3

@ ======================================================================
@ sub_0211400C  [arm]  addr=0x0211400C size=0xC8  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AB25C, sub_0211400C
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211400C:
    .arm
    mul      r6, r4, r0               @ 0211400C 940006e0
    add      r5, r7, r6               @ 02114010 065087e0
    ldr      r3, [r5, #0x14]          @ 02114014 143095e5
    tst      r3, #1                   @ 02114018 010013e3
    ldrne    r5, [r5, #0x1c]          @ 0211401C 1c509515
    cmpne    r5, #0                   @ 02114020 00005513
    beq      loc_021140BC             @ 02114024 2400000a
    ldr      r3, [r5, #4]             @ 02114028 043095e5
    ldr      ip, [r5]                 @ 0211402C 00c095e5
    cmp      r3, r2                   @ 02114030 020053e1
    cmpeq    ip, r1                   @ 02114034 01005c01
    bne      loc_021140BC             @ 02114038 1f00001a
    bl       #0x223ecfc               @ 0211403C 2eab04eb
    add      r1, r7, #0x18            @ 02114040 181087e2
    add      ip, r4, #8               @ 02114044 08c084e2
    ldr      r3, [pc, #0x80]          @ 02114048 80309fe5
    str      ip, [r1, r6]             @ 0211404C 06c081e7
    str      r3, [sp, #4]             @ 02114050 04308de5
    rsb      r2, r4, #7               @ 02114054 072064e2
    ldrsh    r4, [r5, #0xc]           @ 02114058 fc40d5e1
    lsl      r3, r2, #2               @ 0211405C 0231a0e1
    add      r2, r0, r2, lsl #2       @ 02114060 022180e0
    str      r4, [sp]                 @ 02114064 00408de5
    ldrsh    r0, [r0, r3]             @ 02114068 f30090e1
    mov      r4, #4                   @ 0211406C 0440a0e3
    mov      r3, #7                   @ 02114070 0730a0e3
    str      r0, [sp, #8]             @ 02114074 08008de5
    ldrsh    r5, [r2, #2]             @ 02114078 f250d2e1
    mov      r0, #2                   @ 0211407C 0200a0e3
    add      r2, sp, #0               @ 02114080 00208de2
    str      r5, [sp, #0xc]           @ 02114084 0c508de5
    str      r4, [sp, #0x10]          @ 02114088 10408de5
    str      r3, [sp, #0x14]          @ 0211408C 14308de5
    str      r0, [sp, #0x18]          @ 02114090 18008de5
    ldr      r0, [r7, #4]             @ 02114094 040097e5
    ldr      r1, [r1, r6]             @ 02114098 061091e7
    bl       sub_020AB25C             @ 0211409C 6e5cfeeb
    add      r1, r7, #0x14            @ 021140A0 141087e2
    ldr      r0, [r1, r6]             @ 021140A4 060091e7
    add      sp, sp, #0x28            @ 021140A8 28d08de2
    orr      r0, r0, #4               @ 021140AC 040080e3
    bic      r0, r0, #8               @ 021140B0 0800c0e3
    str      r0, [r1, r6]             @ 021140B4 060081e7
    pop      {r3, r4, r5, r6, r7, pc} @ 021140B8 f880bde8
loc_021140BC:
    add      r4, r4, #1               @ 021140BC 014084e2
    cmp      r4, lr                   @ 021140C0 0e0054e1
    blt      sub_0211400C             @ 021140C4 d0ffffba
    add      sp, sp, #0x28            @ 021140C8 28d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 021140CC f880bde8
    .word    0x0000C006          @ 021140D0

@ ======================================================================
@ sub_021140D4  [arm]  addr=0x021140D4 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_021140D4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 021140D4 f8402de9
    mov      r5, r0                   @ 021140D8 0050a0e1
    ldr      r7, [r5, #0x158]         @ 021140DC 587195e5
    mov      r6, #0                   @ 021140E0 0060a0e3
    cmp      r7, #0                   @ 021140E4 000057e3
    pople    {r3, r4, r5, r6, r7, pc} @ 021140E8 f880bdd8
    mov      r0, #0x1c                @ 021140EC 1c00a0e3

@ ======================================================================
@ sub_021140F0  [arm]  addr=0x021140F0 size=0x60  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AB2C0, sub_021140F0
@   - Called from 1 known site(s)
@ ======================================================================
sub_021140F0:
    .arm
    mul      r4, r6, r0               @ 021140F0 960004e0
    add      lr, r5, r4               @ 021140F4 04e085e0
    ldr      r3, [lr, #0x14]          @ 021140F8 14309ee5
    tst      r3, #4                   @ 021140FC 040013e3
    beq      loc_02114140             @ 02114100 0e00000a
    ldr      ip, [lr, #0x1c]          @ 02114104 1cc09ee5
    ldr      r3, [ip, #4]             @ 02114108 04309ce5
    ldr      ip, [ip]                 @ 0211410C 00c09ce5
    cmp      r3, r2                   @ 02114110 020053e1
    cmpeq    ip, r1                   @ 02114114 01005c01
    bne      loc_02114140             @ 02114118 0800001a
    ldr      r0, [r5, #4]             @ 0211411C 040095e5
    ldr      r1, [lr, #0x18]          @ 02114120 18109ee5
    bl       sub_020AB2C0             @ 02114124 655cfeeb
    add      r1, r5, #0x14            @ 02114128 141085e2
    ldr      r0, [r1, r4]             @ 0211412C 040091e7
    bic      r0, r0, #4               @ 02114130 0400c0e3
    orr      r0, r0, #8               @ 02114134 080080e3
    str      r0, [r1, r4]             @ 02114138 040081e7
    pop      {r3, r4, r5, r6, r7, pc} @ 0211413C f880bde8
loc_02114140:
    add      r6, r6, #1               @ 02114140 016086e2
    cmp      r6, r7                   @ 02114144 070056e1
    blt      sub_021140F0             @ 02114148 e8ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 0211414C f880bde8

@ ======================================================================
@ sub_02114150  [arm]  addr=0x02114150 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02114150:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 02114150 f0412de9
    mov      r5, #0                   @ 02114154 0050a0e3
    mov      r6, r0                   @ 02114158 0060a0e1
    mov      r8, r5                   @ 0211415C 0580a0e1
    mov      r4, #1                   @ 02114160 0140a0e3
    mvn      r7, #0                   @ 02114164 0070e0e3

@ ======================================================================
@ sub_02114168  [arm]  addr=0x02114168 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020AEFBC, actor_set_frame, sub_02114168
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114168:
    .arm
    add      r1, r6, r5, lsl #4       @ 02114168 051286e0
    ldr      r0, [r1, #0xf4]          @ 0211416C f40091e5
    cmp      r0, #0                   @ 02114170 000050e3
    beq      loc_021141C8             @ 02114174 1300000a
    ldrsh    r1, [r1, #0xfc]          @ 02114178 fc1fd1e1
    ldr      r0, [r6, #0x10]          @ 0211417C 100096e5
    bl       thunk_020AEFBC           @ 02114180 8d6bfeeb
    cmp      r1, #0                   @ 02114184 000051e3
    cmpeq    r0, #0                   @ 02114188 00005003
    add      r1, r6, r5, lsl #4       @ 0211418C 051286e0
    ldr      r0, [r1, #0xf4]          @ 02114190 f40091e5
    movne    r2, r4                   @ 02114194 0420a011
    orrne    r0, r0, #2               @ 02114198 02008013
    biceq    r0, r0, #2               @ 0211419C 0200c003
    str      r0, [r1, #0xf4]          @ 021141A0 f40081e5
    add      r1, r6, r5, lsl #4       @ 021141A4 051286e0
    ldr      r0, [r1, #0xf4]          @ 021141A8 f40091e5
    moveq    r2, r8                   @ 021141AC 0820a001
    tst      r0, #4                   @ 021141B0 040010e3
    beq      loc_021141C8             @ 021141B4 0300000a
    ldr      r0, [r6, #4]             @ 021141B8 040096e5
    ldr      r1, [r1, #0xf8]          @ 021141BC f81091e5
    mov      r3, r7                   @ 021141C0 0730a0e1
    bl       actor_set_frame          @ 021141C4 c75cfeeb
loc_021141C8:
    add      r5, r5, #1               @ 021141C8 015085e2
    cmp      r5, #6                   @ 021141CC 060055e3
    blt      sub_02114168             @ 021141D0 e4ffffba
    pop      {r4, r5, r6, r7, r8, pc} @ 021141D4 f081bde8

@ ======================================================================
@ sub_021141D8  [arm]  addr=0x021141D8 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_create, obj_flags_set
@   - Called from 2 known site(s)
@ ======================================================================
sub_021141D8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 021141D8 f84f2de9
    sub      sp, sp, #0x50            @ 021141DC 50d04de2
    mov      sl, r0                   @ 021141E0 00a0a0e1
    bl       #0x223ecfc               @ 021141E4 c4aa04eb
    ldr      r1, [sl]                 @ 021141E8 00109ae5
    mov      r6, r0                   @ 021141EC 0060a0e1
    tst      r1, #0x10                @ 021141F0 100011e3
    beq      loc_02114364             @ 021141F4 5a00000a
    ldr      r1, [sl, #0x164]         @ 021141F8 64119ae5
    mvn      r0, #0                   @ 021141FC 0000e0e3
    cmp      r1, r0                   @ 02114200 000051e1
    bne      loc_02114254             @ 02114204 1200001a
    add      r1, r0, #0x3e8           @ 02114208 fa1f80e2
    mov      r3, #0                   @ 0211420C 0030a0e3
    mov      r2, #0x65                @ 02114210 6520a0e3
    mov      r4, #2                   @ 02114214 0240a0e3
    add      r0, sp, #4               @ 02114218 04008de2
    str      r2, [sp, #4]             @ 0211421C 04208de5
    str      r1, [sp, #8]             @ 02114220 08108de5
    str      r1, [sp, #0xc]           @ 02114224 0c108de5
    str      r3, [sp, #0x14]          @ 02114228 14308de5
    strb     r3, [sp, #0x1c]          @ 0211422C 1c30cde5
    strb     r4, [sp, #0x1d]          @ 02114230 1d40cde5
    str      r0, [sp]                 @ 02114234 00008de5
    ldrb     r2, [sl, #0x168]         @ 02114238 6821dae5
    ldr      r1, [sl, #4]             @ 0211423C 04109ae5
    mov      r0, #0x7b                @ 02114240 7b00a0e3
    bl       obj_create               @ 02114244 d8c1fdeb
    mov      r1, r4                   @ 02114248 0410a0e1
    str      r0, [sl, #0x164]         @ 0211424C 64018ae5
    bl       obj_flags_set            @ 02114250 8bc3fdeb
loc_02114254:
    ldr      fp, [pc, #0x1d4]         @ 02114254 d4b19fe5
    mov      r7, #0                   @ 02114258 0070a0e3
    add      r4, sl, #0x100           @ 0211425C 014c8ae2
    orr      r5, fp, #0x4000          @ 02114260 01598be3

@ ======================================================================
@ sub_02114264  [arm]  addr=0x02114264 size=0x124  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AB25C, thunk_020AF0C0, sub_02114264
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114264:
    .arm
    mov      r0, #0x1c                @ 02114264 1c00a0e3
    mla      sb, r7, r0, sl           @ 02114268 97a029e0
    ldr      r8, [sb, #0x1c]          @ 0211426C 1c8099e5
    cmp      r8, #0                   @ 02114270 000058e3
    beq      loc_02114358             @ 02114274 3700000a
    ldr      r1, [r8, #0x24]          @ 02114278 241098e5
    tst      r1, #0x10                @ 0211427C 100011e3
    beq      loc_02114290             @ 02114280 0200000a
    ldr      r0, [sl]                 @ 02114284 00009ae5
    tst      r0, #0x40                @ 02114288 400010e3
    beq      loc_0211432C             @ 0211428C 2600000a
loc_02114290:
    tst      r1, #4                   @ 02114290 040011e3
    beq      loc_021142A4             @ 02114294 0200000a
    ldr      r0, [sl]                 @ 02114298 00009ae5
    tst      r0, #0x80                @ 0211429C 800010e3
    beq      loc_02114358             @ 021142A0 2c00000a
loc_021142A4:
    add      r0, r7, #8               @ 021142A4 080087e2
    str      r0, [sb, #0x18]          @ 021142A8 180089e5
    str      fp, [sp, #0x2c]          @ 021142AC 2cb08de5
    ldrsh    r1, [r8, #0xc]           @ 021142B0 fc10d8e1
    rsb      r2, r7, #7               @ 021142B4 072067e2
    lsl      r0, r2, #2               @ 021142B8 0201a0e1
    str      r1, [sp, #0x28]          @ 021142BC 28108de5
    ldrsh    r1, [r6, r0]             @ 021142C0 f01096e1
    add      r0, r6, r2, lsl #2       @ 021142C4 020186e0
    add      r2, sp, #0x28            @ 021142C8 28208de2
    str      r1, [sp, #0x30]          @ 021142CC 30108de5
    ldrsh    r0, [r0, #2]             @ 021142D0 f200d0e1
    str      r0, [sp, #0x34]          @ 021142D4 34008de5
    mov      r0, #4                   @ 021142D8 0400a0e3
    str      r0, [sp, #0x38]          @ 021142DC 38008de5
    mov      r0, #7                   @ 021142E0 0700a0e3
    str      r0, [sp, #0x3c]          @ 021142E4 3c008de5
    mov      r0, #2                   @ 021142E8 0200a0e3
    str      r0, [sp, #0x40]          @ 021142EC 40008de5
    ldr      r0, [r8, #0x24]          @ 021142F0 240098e5
    tst      r0, #1                   @ 021142F4 010010e3
    streq    r5, [sp, #0x2c]          @ 021142F8 2c508d05
    ldr      r0, [sl, #4]             @ 021142FC 04009ae5
    ldr      r1, [sb, #0x18]          @ 02114300 181099e5
    bl       sub_020AB25C             @ 02114304 d45bfeeb
    ldr      r0, [sb, #0x14]          @ 02114308 140099e5
    orr      r0, r0, #4               @ 0211430C 040080e3
    str      r0, [sb, #0x14]          @ 02114310 140089e5
    ldr      r0, [r8, #0x24]          @ 02114314 240098e5
    tst      r0, #2                   @ 02114318 020010e3
    strne    r8, [sl, #0x15c]         @ 0211431C 5c818a15
    ldrne    r0, [sb, #0x18]          @ 02114320 18009915
    strhne   r0, [r4, #0x60]          @ 02114324 b006c411
    b        loc_02114358             @ 02114328 0a0000ea
loc_0211432C:
    ldr      r0, [sl, #0x10]          @ 0211432C 10009ae5
    ldm      r8, {r1, r2}             @ 02114330 060098e8
    bl       thunk_020AF0C0           @ 02114334 616bfeeb
    ldrsh    r1, [r0, #2]             @ 02114338 f210d0e1
    ldr      r0, [sl, #0x10]          @ 0211433C 10009ae5
    bl       #0x22475dc               @ 02114340 a5cc04eb
    add      r0, r0, #0x10            @ 02114344 100080e2
    str      r0, [sb, #0x18]          @ 02114348 180089e5
    ldr      r0, [sb, #0x14]          @ 0211434C 140099e5
    orr      r0, r0, #8               @ 02114350 080080e3
    str      r0, [sb, #0x14]          @ 02114354 140089e5
loc_02114358:
    add      r7, r7, #1               @ 02114358 017087e2
    cmp      r7, #8                   @ 0211435C 080057e3
    blt      sub_02114264             @ 02114360 bfffffba
loc_02114364:
    ldr      r0, [sl]                 @ 02114364 00009ae5
    tst      r0, #0x20                @ 02114368 200010e3
    beq      loc_0211441C             @ 0211436C 2a00000a
    mov      sb, #0                   @ 02114370 0090a0e3
    mov      r8, #0x29                @ 02114374 2980a0e3
    mov      r5, sb                   @ 02114378 0950a0e1
    mov      r7, #1                   @ 0211437C 0170a0e3
    mov      fp, #7                   @ 02114380 07b0a0e3
    mvn      r4, #0                   @ 02114384 0040e0e3

@ ======================================================================
@ sub_02114388  [arm]  addr=0x02114388 size=0xAC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_020AB25C, sub_02114388
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114388:
    .arm
    add      r0, sl, sb, lsl #4       @ 02114388 09028ae0
    ldrsh    r0, [r0, #0xfc]          @ 0211438C fc0fd0e1
    cmp      r0, r4                   @ 02114390 040050e1
    beq      loc_02114410             @ 02114394 1d00000a
    bl       sub_020AC8E4             @ 02114398 5161feeb
    add      r2, sb, #0x10            @ 0211439C 102089e2
    add      r1, sl, sb, lsl #4       @ 021143A0 09128ae0
    str      r2, [r1, #0xf8]          @ 021143A4 f82081e5
    str      r8, [sp, #0x2c]          @ 021143A8 2c808de5
    ldr      r2, [r0, #0xc]           @ 021143AC 0c2090e5
    rsb      r0, sb, #5               @ 021143B0 050069e2
    ldrsh    r3, [r2, #0x10]          @ 021143B4 f031d2e1
    add      r2, r6, r0, lsl #2       @ 021143B8 002186e0
    str      r3, [sp, #0x28]          @ 021143BC 28308de5
    ldrsh    r0, [r2, #0x24]          @ 021143C0 f402d2e1
    str      r0, [sp, #0x30]          @ 021143C4 30008de5
    ldrsh    r0, [r2, #0x26]          @ 021143C8 f602d2e1
    add      r2, sp, #0x28            @ 021143CC 28208de2
    str      r0, [sp, #0x34]          @ 021143D0 34008de5
    ldr      r0, [r1, #0xf4]          @ 021143D4 f40091e5
    add      r1, sl, sb, lsl #4       @ 021143D8 09128ae0
    tst      r0, #2                   @ 021143DC 020010e3
    strne    r7, [sp, #0x38]          @ 021143E0 38708d15
    mov      r0, #2                   @ 021143E4 0200a0e3
    streq    r5, [sp, #0x38]          @ 021143E8 38508d05
    str      fp, [sp, #0x3c]          @ 021143EC 3cb08de5
    str      r0, [sp, #0x40]          @ 021143F0 40008de5
    ldr      r0, [sl, #4]             @ 021143F4 04009ae5
    ldr      r1, [r1, #0xf8]          @ 021143F8 f81091e5
    bl       sub_020AB25C             @ 021143FC 965bfeeb
    add      r1, sl, sb, lsl #4       @ 02114400 09128ae0
    ldr      r0, [r1, #0xf4]          @ 02114404 f40091e5
    orr      r0, r0, #4               @ 02114408 040080e3
    str      r0, [r1, #0xf4]          @ 0211440C f40081e5
loc_02114410:
    add      sb, sb, #1               @ 02114410 019089e2
    cmp      sb, #6                   @ 02114414 060059e3
    blt      sub_02114388             @ 02114418 daffffba
loc_0211441C:
    ldr      r0, [sl]                 @ 0211441C 00009ae5
    bic      r0, r0, #0x30            @ 02114420 3000c0e3
    str      r0, [sl]                 @ 02114424 00008ae5
    add      sp, sp, #0x50            @ 02114428 50d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 0211442C f88fbde8
    .word    0x00008006          @ 02114430

@ ======================================================================
@ sub_02114434  [arm]  addr=0x02114434 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_02114434:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 02114434 f8402de9
    mov      r4, r0                   @ 02114438 0040a0e1
    ldr      r0, [r4]                 @ 0211443C 000094e5
    tst      r0, #0x100               @ 02114440 010c10e3
    bne      loc_021144B4             @ 02114444 1a00001a
    mov      r6, #0                   @ 02114448 0060a0e3
    mov      r5, #0x1c                @ 0211444C 1c50a0e3

@ ======================================================================
@ sub_02114450  [arm]  addr=0x02114450 size=0x74  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AB2C0, sub_02114450, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114450:
    .arm
    mla      r7, r6, r5, r4           @ 02114450 964527e0
    ldr      r0, [r7, #0x14]          @ 02114454 140097e5
    tst      r0, #1                   @ 02114458 010010e3
    beq      loc_02114480             @ 0211445C 0700000a
    tst      r0, #4                   @ 02114460 040010e3
    beq      loc_02114480             @ 02114464 0500000a
    ldr      r0, [r4, #4]             @ 02114468 040094e5
    ldr      r1, [r7, #0x18]          @ 0211446C 181097e5
    bl       sub_020AB2C0             @ 02114470 925bfeeb
    ldr      r0, [r7, #0x14]          @ 02114474 140097e5
    bic      r0, r0, #4               @ 02114478 0400c0e3
    str      r0, [r7, #0x14]          @ 0211447C 140087e5
loc_02114480:
    add      r6, r6, #1               @ 02114480 016086e2
    cmp      r6, #8                   @ 02114484 080056e3
    blt      sub_02114450             @ 02114488 f0ffffba
    ldr      r0, [r4, #0x164]         @ 0211448C 640194e5
    mvn      r5, #0                   @ 02114490 0050e0e3
    cmp      r0, r5                   @ 02114494 050050e1
    beq      loc_021144B4             @ 02114498 0500000a
    bl       obj_destroy              @ 0211449C 40c2fdeb
    add      r0, r4, #0x100           @ 021144A0 010c84e2
    mov      r1, #0                   @ 021144A4 0010a0e3
    str      r5, [r4, #0x164]         @ 021144A8 645184e5
    str      r1, [r4, #0x15c]         @ 021144AC 5c1184e5
    strh     r5, [r0, #0x60]          @ 021144B0 b056c0e1
loc_021144B4:
    ldr      r0, [r4]                 @ 021144B4 000094e5
    tst      r0, #0x200               @ 021144B8 020c10e3
    bne      loc_02114504             @ 021144BC 1000001a
    mov      r5, #0                   @ 021144C0 0050a0e3

@ ======================================================================
@ sub_021144C4  [arm]  addr=0x021144C4 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AB2C0, sub_021144C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_021144C4:
    .arm
    add      r1, r4, r5, lsl #4       @ 021144C4 051284e0
    ldr      r0, [r1, #0xf4]          @ 021144C8 f40091e5
    tst      r0, #1                   @ 021144CC 010010e3
    beq      loc_021144F8             @ 021144D0 0800000a
    tst      r0, #4                   @ 021144D4 040010e3
    beq      loc_021144F8             @ 021144D8 0600000a
    ldr      r0, [r4, #4]             @ 021144DC 040094e5
    ldr      r1, [r1, #0xf8]          @ 021144E0 f81091e5
    bl       sub_020AB2C0             @ 021144E4 755bfeeb
    add      r1, r4, r5, lsl #4       @ 021144E8 051284e0
    ldr      r0, [r1, #0xf4]          @ 021144EC f40091e5
    bic      r0, r0, #4               @ 021144F0 0400c0e3
    str      r0, [r1, #0xf4]          @ 021144F4 f40081e5
loc_021144F8:
    add      r5, r5, #1               @ 021144F8 015085e2
    cmp      r5, #6                   @ 021144FC 060055e3
    blt      sub_021144C4             @ 02114500 efffffba
loc_02114504:
    ldr      r0, [r4]                 @ 02114504 000094e5
    tst      r0, #0x400               @ 02114508 010b10e3
    bne      loc_02114540             @ 0211450C 0b00001a
    mov      r5, #8                   @ 02114510 0850a0e3

@ ======================================================================
@ sub_02114514  [arm]  addr=0x02114514 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: actor_exists, sub_020AB2C0, sub_02114514
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114514:
    .arm
    ldr      r0, [r4, #4]             @ 02114514 040094e5
    mov      r1, r5                   @ 02114518 0510a0e1
    bl       actor_exists             @ 0211451C 875bfeeb
    cmp      r0, #0                   @ 02114520 000050e3
    beq      loc_02114534             @ 02114524 0200000a
    ldr      r0, [r4, #4]             @ 02114528 040094e5
    mov      r1, r5                   @ 0211452C 0510a0e1
    bl       sub_020AB2C0             @ 02114530 625bfeeb
loc_02114534:
    add      r5, r5, #1               @ 02114534 015085e2
    cmp      r5, #0x1b                @ 02114538 1b0055e3
    ble      sub_02114514             @ 0211453C f4ffffda
loc_02114540:
    ldr      r0, [r4]                 @ 02114540 000094e5
    bic      r0, r0, #0x300           @ 02114544 030cc0e3
    str      r0, [r4]                 @ 02114548 000084e5
    pop      {r3, r4, r5, r6, r7, pc} @ 0211454C f880bde8

@ ======================================================================
@ sub_02114550  [arm]  addr=0x02114550 size=0x98  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, actor_get_pos, obj_set_position, obj_flags_clear
@   - Called from 0 known site(s)
@ ======================================================================
sub_02114550:
    .arm
    push     {r4, r5, r6, lr}         @ 02114550 70402de9
    sub      sp, sp, #8               @ 02114554 08d04de2
    mov      r4, r0                   @ 02114558 0040a0e1
    ldr      r0, [r4, #0x164]         @ 0211455C 640194e5
    mvn      r5, #0                   @ 02114560 0050e0e3
    cmp      r0, r5                   @ 02114564 050050e1
    addeq    sp, sp, #8               @ 02114568 08d08d02
    popeq    {r4, r5, r6, pc}         @ 0211456C 7080bd08
    mov      r6, #2                   @ 02114570 0260a0e3
    mov      r1, r6                   @ 02114574 0610a0e1
    bl       obj_flags_set            @ 02114578 c1c2fdeb
    ldr      r0, [r4, #0x15c]         @ 0211457C 5c0194e5
    cmp      r0, #0                   @ 02114580 000050e3
    addeq    sp, sp, #8               @ 02114584 08d08d02
    popeq    {r4, r5, r6, pc}         @ 02114588 7080bd08
    ldr      r0, [r0, #0x24]          @ 0211458C 240090e5
    tst      r0, #2                   @ 02114590 020010e3
    add      r0, r4, #0x100           @ 02114594 010c84e2
    moveq    r1, #0                   @ 02114598 0010a003
    addeq    sp, sp, #8               @ 0211459C 08d08d02
    streq    r1, [r4, #0x15c]         @ 021145A0 5c118405
    strheq   r5, [r0, #0x60]          @ 021145A4 b056c001
    popeq    {r4, r5, r6, pc}         @ 021145A8 7080bd08
    ldrsh    r1, [r0, #0x60]          @ 021145AC f016d0e1
    ldr      r0, [r4, #4]             @ 021145B0 040094e5
    add      r2, sp, #4               @ 021145B4 04208de2
    add      r3, sp, #0               @ 021145B8 00308de2
    bl       actor_get_pos            @ 021145BC 335cfeeb
    ldr      r2, [sp]                 @ 021145C0 00209de5
    ldr      r0, [r4, #0x164]         @ 021145C4 640194e5
    ldr      r1, [sp, #4]             @ 021145C8 04109de5
    sub      r2, r2, #0x20            @ 021145CC 202042e2
    bl       obj_set_position         @ 021145D0 23c2fdeb
    ldr      r0, [r4, #0x164]         @ 021145D4 640194e5
    mov      r1, r6                   @ 021145D8 0610a0e1
    bl       obj_flags_clear          @ 021145DC b2c2fdeb
    add      sp, sp, #8               @ 021145E0 08d08de2
    pop      {r4, r5, r6, pc}         @ 021145E4 7080bde8

@ ======================================================================
@ sub_021145E8  [arm]  addr=0x021145E8 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021145E8:
    .arm
    ldr      r0, [pc, #0x10]          @ 021145E8 10009fe5
    ldr      r0, [r0, #4]             @ 021145EC 040090e5
    cmp      r0, #0                   @ 021145F0 000050e3
    ldrne    r0, [r0, #0x2c]          @ 021145F4 2c009015
    mvneq    r0, #0                   @ 021145F8 0000e003
    bx       lr                       @ 021145FC 1eff2fe1
    .word    0x0223BBA0          @ 02114600

@ ======================================================================
@ sub_02114604  [arm]  addr=0x02114604 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, sub_02084F00, obj_flags_set
@   - Called from 3 known site(s)
@ ======================================================================
sub_02114604:
    .arm
    push     {r4, lr}                 @ 02114604 10402de9
    ldr      r4, [pc, #0x60]          @ 02114608 60409fe5
    ldr      r1, [r4, #4]             @ 0211460C 041094e5
    cmp      r1, #0                   @ 02114610 000051e3
    popeq    {r4, pc}                 @ 02114614 1080bd08
    cmp      r0, #0                   @ 02114618 000050e3
    bne      loc_02114640             @ 0211461C 0700001a
    ldr      r0, [r1, #0x90]          @ 02114620 900091e5
    mov      r1, #2                   @ 02114624 0210a0e3
    bl       obj_flags_clear          @ 02114628 9fc2fdeb
    ldr      r0, [r4, #4]             @ 0211462C 040094e5
    mov      r1, #0                   @ 02114630 0010a0e3
    ldr      r0, [r0, #0x90]          @ 02114634 900090e5
    bl       sub_02084F00             @ 02114638 30c2fdeb
    pop      {r4, pc}                 @ 0211463C 1080bde8
loc_02114640:
    cmp      r0, #1                   @ 02114640 010050e3
    ldr      r0, [r1, #0x90]          @ 02114644 900091e5
    mov      r1, #2                   @ 02114648 0210a0e3
    bne      loc_02114668             @ 0211464C 0500001a
    bl       obj_flags_clear          @ 02114650 95c2fdeb
    ldr      r0, [r4, #4]             @ 02114654 040094e5
    mov      r1, #1                   @ 02114658 0110a0e3
    ldr      r0, [r0, #0x90]          @ 0211465C 900090e5
    bl       sub_02084F00             @ 02114660 26c2fdeb
    pop      {r4, pc}                 @ 02114664 1080bde8
loc_02114668:
    bl       obj_flags_set            @ 02114668 85c2fdeb
    pop      {r4, pc}                 @ 0211466C 1080bde8
    .word    0x0223BBA0          @ 02114670

@ ======================================================================
@ sub_02114674  [arm]  addr=0x02114674 size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF050, sub_0207EFDC
@   - Called from 2 known site(s)
@ ======================================================================
sub_02114674:
    .arm
    push     {r3, r4, r5, lr}         @ 02114674 38402de9
    ldr      r1, [pc, #0x50]          @ 02114678 50109fe5
    mov      r5, r0                   @ 0211467C 0050a0e1
    ldr      r0, [r1, #4]             @ 02114680 040091e5
    cmp      r0, #0                   @ 02114684 000050e3
    popeq    {r3, r4, r5, pc}         @ 02114688 3880bd08
    cmn      r5, #1                   @ 0211468C 010075e3
    bne      loc_0211469C             @ 02114690 0100001a
    bl       sub_020AF050             @ 02114694 6d6afeeb
    rsb      r5, r0, #8               @ 02114698 085060e2
loc_0211469C:
    ldr      r4, [pc, #0x2c]          @ 0211469C 2c409fe5
    ldr      r1, [r4, #4]             @ 021146A0 041094e5
    ldrsh    r0, [r1, #0x94]          @ 021146A4 f409d1e1
    cmp      r0, r5                   @ 021146A8 050050e1
    popeq    {r3, r4, r5, pc}         @ 021146AC 3880bd08
    mov      r2, r5                   @ 021146B0 0520a0e1
    add      r3, r1, #0x96            @ 021146B4 963081e2
    mov      r0, #1                   @ 021146B8 0100a0e3
    mov      r1, #0xd8                @ 021146BC d810a0e3
    bl       sub_0207EFDC             @ 021146C0 45aafdeb
    ldr      r0, [r4, #4]             @ 021146C4 040094e5
    strh     r5, [r0, #0x94]          @ 021146C8 b459c0e1
    pop      {r3, r4, r5, pc}         @ 021146CC 3880bde8
    .word    0x0223BBA0          @ 021146D0

@ ======================================================================
@ sub_021146D4  [arm]  addr=0x021146D4 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021146D4:
    .arm
    ldr      r2, [pc, #8]             @ 021146D4 08209fe5 | ptr 0x02145EAC
    mov      r1, #0xa                 @ 021146D8 0a10a0e3
    mla      r0, r1, r0, r2           @ 021146DC 912020e0
    bx       lr                       @ 021146E0 1eff2fe1
    .word    0x02145EAC          @ 021146E4

@ ======================================================================
@ thunk_021146E8  [arm]  addr=0x021146E8 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_021146E8:
    .arm
    ldr      r1, [pc, #4]             @ 021146E8 04109fe5 | ptr 0x02145F54
    add      r0, r1, r0, lsl #4       @ 021146EC 000281e0
    bx       lr                       @ 021146F0 1eff2fe1
    .word    0x02145F54          @ 021146F4

@ ======================================================================
@ sub_021146F8  [arm]  addr=0x021146F8 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_021146F8:
    .arm
    ldr      r1, [pc, #8]             @ 021146F8 08109fe5 | ptr 0x02145FC4
    lsl      r0, r0, #1               @ 021146FC 8000a0e1
    ldrsh    r0, [r1, r0]             @ 02114700 f00091e1
    bx       lr                       @ 02114704 1eff2fe1
    .word    0x02145FC4          @ 02114708

@ ======================================================================
@ sub_0211470C  [arm]  addr=0x0211470C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_0211470C:
    .arm
    ldr      r1, [pc, #8]             @ 0211470C 08109fe5 | ptr 0x02145EE4
    lsl      r0, r0, #1               @ 02114710 8000a0e1
    ldrsh    r0, [r1, r0]             @ 02114714 f00091e1
    bx       lr                       @ 02114718 1eff2fe1
    .word    0x02145EE4          @ 0211471C

@ ======================================================================
@ thunk_02114720  [arm]  addr=0x02114720 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_02114720:
    .arm
    ldr      r1, [pc, #4]             @ 02114720 04109fe5 | ptr 0x02145F04
    add      r0, r1, r0, lsl #4       @ 02114724 000281e0
    bx       lr                       @ 02114728 1eff2fe1
    .word    0x02145F04          @ 0211472C

@ ======================================================================
@ sub_02114730  [arm]  addr=0x02114730 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114730:
    .arm
    ldr      r2, [pc, #8]             @ 02114730 08209fe5 | ptr 0x02145EC2
    mov      r1, #0xe                 @ 02114734 0e10a0e3
    mla      r0, r1, r0, r2           @ 02114738 912020e0
    bx       lr                       @ 0211473C 1eff2fe1
    .word    0x02145EC2          @ 02114740

@ ======================================================================
@ sub_02114744  [arm]  addr=0x02114744 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114744:
    .arm
    ldr      r2, [pc, #8]             @ 02114744 08209fe5 | ptr 0x02145ED0
    mov      r1, #0xa                 @ 02114748 0a10a0e3
    mla      r0, r1, r0, r2           @ 0211474C 912020e0
    bx       lr                       @ 02114750 1eff2fe1
    .word    0x02145ED0          @ 02114754

@ ======================================================================
@ sub_02114758  [arm]  addr=0x02114758 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114758:
    .arm
    ldr      r2, [pc, #8]             @ 02114758 08209fe5 | ptr 0x02145EB6
    mov      r1, #6                   @ 0211475C 0610a0e3
    mla      r0, r1, r0, r2           @ 02114760 912020e0
    bx       lr                       @ 02114764 1eff2fe1
    .word    0x02145EB6          @ 02114768

@ ======================================================================
@ sub_0211476C  [arm]  addr=0x0211476C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 2 known site(s)
@ ======================================================================
sub_0211476C:
    .arm
    push     {r3, r4, r5, lr}         @ 0211476C 38402de9
    mov      r5, r0                   @ 02114770 0050a0e1
    ldr      r0, [r5]                 @ 02114774 000095e5
    mvn      r4, #0                   @ 02114778 0040e0e3
    cmp      r0, r4                   @ 0211477C 040050e1
    popeq    {r3, r4, r5, pc}         @ 02114780 3880bd08
    bl       obj_destroy              @ 02114784 86c1fdeb
    str      r4, [r5]                 @ 02114788 004085e5
    pop      {r3, r4, r5, pc}         @ 0211478C 3880bde8

@ ======================================================================
@ sub_02114790  [arm]  addr=0x02114790 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0211476C, obj_create
@   - Called from 1 known site(s)
@ ======================================================================
sub_02114790:
    .arm
    push     {r3, r4, r5, lr}         @ 02114790 38402de9
    sub      sp, sp, #0x28            @ 02114794 28d04de2
    mov      r5, r0                   @ 02114798 0050a0e1
    mov      r4, r1                   @ 0211479C 0140a0e1
    bl       sub_0211476C             @ 021147A0 f1ffffeb
    mov      r2, #0                   @ 021147A4 0020a0e3
    mov      r1, #0x61                @ 021147A8 6110a0e3
    str      r1, [sp, #4]             @ 021147AC 04108de5
    add      ip, sp, #4               @ 021147B0 04c08de2
    mov      r0, r4                   @ 021147B4 0400a0e1
    mov      r3, r2                   @ 021147B8 0230a0e1
    str      r2, [sp, #8]             @ 021147BC 08208de5
    str      r2, [sp, #0xc]           @ 021147C0 0c208de5
    strb     r2, [sp, #0x1c]          @ 021147C4 1c20cde5
    strb     r2, [sp, #0x1d]          @ 021147C8 1d20cde5
    mov      r1, #1                   @ 021147CC 0110a0e3
    str      ip, [sp]                 @ 021147D0 00c08de5
    bl       obj_create               @ 021147D4 74c0fdeb
    str      r0, [r5]                 @ 021147D8 000085e5
    add      sp, sp, #0x28            @ 021147DC 28d08de2
    pop      {r3, r4, r5, pc}         @ 021147E0 3880bde8

@ ======================================================================
@ cache_mpu_021147E4  [arm]  addr=0x021147E4 size=0x5C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, sub_020AD398, sub_02114790
@   - Called from 1 known site(s)
@ ======================================================================
cache_mpu_021147E4:
    .arm
    push     {r4, r5, r6, lr}         @ 021147E4 70402de9
    mov      r6, r0                   @ 021147E8 0060a0e1
    ldr      r0, [pc, #0x44]          @ 021147EC 44009fe5 | func pointer
    ldr      r1, [pc, #0x44]          @ 021147F0 44109fe5 | func pointer
    mov      r2, #0x200               @ 021147F4 022ca0e3
    bl       cache_mpu_02079040       @ 021147F8 1092fdeb
    mov      r5, r0                   @ 021147FC 0050a0e1
    mvn      r4, #0                   @ 02114800 0040e0e3
    str      r4, [r5, #0x20]          @ 02114804 204085e5
    str      r6, [r5, #0x24]          @ 02114808 246085e5
    mov      r0, #0                   @ 0211480C 0000a0e3
    str      r0, [r5, #0x1c]          @ 02114810 1c0085e5
    str      r0, [r6]                 @ 02114814 000086e5
    str      r0, [r5, #0x34]          @ 02114818 340085e5
    bl       sub_020AD398             @ 0211481C dd62feeb
    str      r0, [r5, #0x28]          @ 02114820 280085e5
    add      r0, r5, #0x48            @ 02114824 480085e2
    mov      r1, #0xac                @ 02114828 ac10a0e3
    str      r4, [r5, #0x48]          @ 0211482C 484085e5
    bl       sub_02114790             @ 02114830 d6ffffeb
    pop      {r4, r5, r6, pc}         @ 02114834 7080bde8
    .word    0x02114840          @ 02114838 | func pointer -> format_02114840
    .word    0x02114D94          @ 0211483C | func pointer -> sub_02114D94

