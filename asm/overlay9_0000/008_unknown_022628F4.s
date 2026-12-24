@ FILE 008_unknown_022628F4.s  addr=0x022628F4-0x02262E92  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_022628F4  [thumb]  addr=0x022628F4 size=0x124  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_022628F4:
    .thumb
    push     {r3, r4, r7, lr}         @ 022628F4 98b5
    lsls     r5, r4, #8               @ 022628F6 2502
    movs     r1, r0                   @ 022628F8 0100
    movs     r0, r0                   @ 022628FA 0000
    cmp      r1, #0xe4                @ 022628FC e429
    lsls     r6, r4, #8               @ 022628FE 2602
    movs     r0, r0                   @ 02262900 0000
    movs     r0, r0                   @ 02262902 0000
    movs     r3, r0                   @ 02262904 0300
    movs     r0, r0                   @ 02262906 0000
    lsrs     r7, r7, #0x1f            @ 02262908 ff0f
    movs     r0, r0                   @ 0226290A 0000
    movs     r0, r1                   @ 0226290C 0800
    movs     r0, r0                   @ 0226290E 0000
    movs     r2, r0                   @ 02262910 0200
    movs     r0, r0                   @ 02262912 0000
    lsls     r0, r7, #1               @ 02262914 7800
    movs     r0, r0                   @ 02262916 0000
    movs     r0, r0                   @ 02262918 0000
    movs     r0, r0                   @ 0226291A 0000
    movs     r1, r0                   @ 0226291C 0100
    movs     r0, r0                   @ 0226291E 0000
    lsrs     r2, r7, #0x1f            @ 02262920 fa0f
    movs     r0, r0                   @ 02262922 0000
    movs     r0, r1                   @ 02262924 0800
    movs     r0, r0                   @ 02262926 0000
    movs     r2, r0                   @ 02262928 0200
    movs     r0, r0                   @ 0226292A 0000
    lsls     r0, r7, #1               @ 0226292C 7800
    movs     r0, r0                   @ 0226292E 0000
    movs     r5, r3                   @ 02262930 1d00
    movs     r0, r0                   @ 02262932 0000
    movs     r7, #0xfc                @ 02262934 fc27
    lsls     r6, r4, #8               @ 02262936 2602
    movs     r5, r1                   @ 02262938 0d00
    movs     r0, r0                   @ 0226293A 0000
    lsls     r7, r4, #3               @ 0226293C e700
    movs     r0, r0                   @ 0226293E 0000
    movs     r0, r0                   @ 02262940 0000
    movs     r0, r0                   @ 02262942 0000
    movs     r4, r0                   @ 02262944 0400
    movs     r0, r0                   @ 02262946 0000
    lsrs     r0, r4, #0x1f            @ 02262948 e00f
    movs     r0, r0                   @ 0226294A 0000
    movs     r0, r1                   @ 0226294C 0800
    movs     r0, r0                   @ 0226294E 0000
    movs     r3, r1                   @ 02262950 0b00
    movs     r0, r0                   @ 02262952 0000
    lsls     r6, r4, #3               @ 02262954 e600
    movs     r0, r0                   @ 02262956 0000
    movs     r6, r1                   @ 02262958 0e00
    movs     r0, r0                   @ 0226295A 0000
    movs     r2, r0                   @ 0226295C 0200
    movs     r0, r0                   @ 0226295E 0000
    lsls     r0, r0, #2               @ 02262960 8000
    movs     r0, r0                   @ 02262962 0000
    lsls     r0, r4, #1               @ 02262964 6000
    movs     r0, r0                   @ 02262966 0000
    lsrs     r5, r5, #6               @ 02262968 ad09
    movs     r0, r0                   @ 0226296A 0000
    movs     r0, r0                   @ 0226296C 0000
    movs     r0, r0                   @ 0226296E 0000
    movs     r4, r7                   @ 02262970 3c00
    movs     r0, r0                   @ 02262972 0000
    movs     r2, r0                   @ 02262974 0200
    movs     r0, r0                   @ 02262976 0000
    lsls     r0, r7, #1               @ 02262978 7800
    movs     r0, r0                   @ 0226297A 0000
    movs     r4, r2                   @ 0226297C 1400
    movs     r0, r0                   @ 0226297E 0000
    movs     r5, r3                   @ 02262980 1d00
    movs     r0, r0                   @ 02262982 0000
    cmp      r7, #0xe4                @ 02262984 e42f
    lsls     r6, r4, #8               @ 02262986 2602
    movs     r3, r1                   @ 02262988 0b00
    movs     r0, r0                   @ 0226298A 0000
    lsls     r1, r3, #3               @ 0226298C d900
    movs     r0, r0                   @ 0226298E 0000
    movs     r7, r3                   @ 02262990 1f00
    movs     r0, r0                   @ 02262992 0000
    movs     r2, r0                   @ 02262994 0200
    movs     r0, r0                   @ 02262996 0000
    lsrs     r0, r1, #7               @ 02262998 c809
    movs     r0, r0                   @ 0226299A 0000
    movs     r0, r0                   @ 0226299C 0000
    movs     r0, r0                   @ 0226299E 0000
    lsls     r0, r0, #2               @ 022629A0 8000
    movs     r0, r0                   @ 022629A2 0000
    lsls     r0, r4, #1               @ 022629A4 6000
    movs     r0, r0                   @ 022629A6 0000
    movs     r0, r0                   @ 022629A8 0000
    movs     r0, r0                   @ 022629AA 0000
    movs     r0, r0                   @ 022629AC 0000
    movs     r0, r0                   @ 022629AE 0000
    movs     r0, r0                   @ 022629B0 0000
    movs     r0, r0                   @ 022629B2 0000
    movs     r4, r4                   @ 022629B4 2400
    movs     r0, r0                   @ 022629B6 0000
    movs     r2, r0                   @ 022629B8 0200
    movs     r0, r0                   @ 022629BA 0000
    movs     r3, r1                   @ 022629BC 0b00
    movs     r0, r0                   @ 022629BE 0000
    movs     r1, r1                   @ 022629C0 0900
    movs     r0, r0                   @ 022629C2 0000
    movs     r3, r4                   @ 022629C4 2300
    movs     r0, r0                   @ 022629C6 0000
    movs     r2, r0                   @ 022629C8 0200
    movs     r0, r0                   @ 022629CA 0000
    movs     r2, r0                   @ 022629CC 0200
    movs     r0, r0                   @ 022629CE 0000
    movs     r4, r4                   @ 022629D0 2400
    movs     r0, r0                   @ 022629D2 0000
    movs     r2, r0                   @ 022629D4 0200
    movs     r0, r0                   @ 022629D6 0000
    movs     r1, r4                   @ 022629D8 2100
    movs     r0, r0                   @ 022629DA 0000
    movs     r2, r0                   @ 022629DC 0200
    movs     r0, r0                   @ 022629DE 0000
    movs     r4, r0                   @ 022629E0 0400
    movs     r0, r0                   @ 022629E2 0000
    movs     r0, r0                   @ 022629E4 0000
    movs     r0, r0                   @ 022629E6 0000
    movs     r4, r1                   @ 022629E8 0c00
    movs     r0, r0                   @ 022629EA 0000
    asrs     r0, r0, #0x20            @ 022629EC 0010
    movs     r0, r0                   @ 022629EE 0000
    movs     r0, r1                   @ 022629F0 0800
    movs     r0, r0                   @ 022629F2 0000
    movs     r2, r0                   @ 022629F4 0200
    movs     r0, r0                   @ 022629F6 0000
    lsls     r0, r7, #1               @ 022629F8 7800
    movs     r0, r0                   @ 022629FA 0000
    movs     r0, r0                   @ 022629FC 0000
    movs     r0, r0                   @ 022629FE 0000
    movs     r4, r1                   @ 02262A00 0c00
    movs     r0, r0                   @ 02262A02 0000
    asrs     r1, r0, #0x20            @ 02262A04 0110
    movs     r0, r0                   @ 02262A06 0000
    movs     r0, r1                   @ 02262A08 0800
    movs     r0, r0                   @ 02262A0A 0000
    movs     r2, r0                   @ 02262A0C 0200
    movs     r0, r0                   @ 02262A0E 0000
    lsls     r0, r7, #1               @ 02262A10 7800
    movs     r0, r0                   @ 02262A12 0000
    movs     r2, r5                   @ 02262A14 2a00
    movs     r0, r0                   @ 02262A16 0000

@ ======================================================================
@ sub_02262A18  [thumb]  addr=0x02262A18 size=0x40  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02262A18:
    .thumb
    push     {r4, r6, r7, lr}         @ 02262A18 d0b5
    lsls     r5, r4, #8               @ 02262A1A 2502
    movs     r0, r0                   @ 02262A1C 0000
    movs     r0, r0                   @ 02262A1E 0000
    movs     r7, #0xfc                @ 02262A20 fc27
    lsls     r6, r4, #8               @ 02262A22 2602
    movs     r0, r0                   @ 02262A24 0000
    movs     r0, r0                   @ 02262A26 0000
    movs     r4, r1                   @ 02262A28 0c00
    movs     r0, r0                   @ 02262A2A 0000
    asrs     r5, r0, #0x20            @ 02262A2C 0510
    movs     r0, r0                   @ 02262A2E 0000
    movs     r0, r1                   @ 02262A30 0800
    movs     r0, r0                   @ 02262A32 0000
    movs     r2, r0                   @ 02262A34 0200
    movs     r0, r0                   @ 02262A36 0000
    lsls     r0, r7, #1               @ 02262A38 7800
    movs     r0, r0                   @ 02262A3A 0000
    movs     r5, r3                   @ 02262A3C 1d00
    movs     r0, r0                   @ 02262A3E 0000
    movs     r7, #0xfc                @ 02262A40 fc27
    lsls     r6, r4, #8               @ 02262A42 2602
    movs     r2, r5                   @ 02262A44 2a00
    movs     r0, r0                   @ 02262A46 0000
    push     {r4, r5, r6, r7}         @ 02262A48 f0b4
    lsls     r5, r4, #8               @ 02262A4A 2502
    movs     r1, r0                   @ 02262A4C 0100
    movs     r0, r0                   @ 02262A4E 0000
    cmp      r0, #0xf0                @ 02262A50 f028
    lsls     r6, r4, #8               @ 02262A52 2602
    movs     r2, r5                   @ 02262A54 2a00
    movs     r0, r0                   @ 02262A56 0000

@ ======================================================================
@ sub_02262A58  [thumb]  addr=0x02262A58 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_02262A58:
    .thumb
    push     {r2, r3, r4, lr}         @ 02262A58 1cb5
    lsls     r5, r4, #8               @ 02262A5A 2502
    movs     r1, r0                   @ 02262A5C 0100
    movs     r0, r0                   @ 02262A5E 0000
    movs     r7, #0x8c                @ 02262A60 8c27
    lsls     r6, r4, #8               @ 02262A62 2602
    movs     r2, r5                   @ 02262A64 2a00
    movs     r0, r0                   @ 02262A66 0000

@ ======================================================================
@ sub_02262A68  [thumb]  addr=0x02262A68 size=0x42A  category=unknown
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
sub_02262A68:
    .thumb
    push     {r5, r6, lr}             @ 02262A68 60b5
    lsls     r5, r4, #8               @ 02262A6A 2502
    movs     r1, r0                   @ 02262A6C 0100
    movs     r0, r0                   @ 02262A6E 0000
    movs     r7, #0xc4                @ 02262A70 c427
    lsls     r6, r4, #8               @ 02262A72 2602
    movs     r0, r0                   @ 02262A74 0000
    movs     r0, r0                   @ 02262A76 0000
    movs     r3, r0                   @ 02262A78 0300
    movs     r0, r0                   @ 02262A7A 0000
    lsrs     r1, r7, #0x1f            @ 02262A7C f90f
    movs     r0, r0                   @ 02262A7E 0000
    movs     r0, r1                   @ 02262A80 0800
    movs     r0, r0                   @ 02262A82 0000
    movs     r2, r0                   @ 02262A84 0200
    movs     r0, r0                   @ 02262A86 0000
    lsls     r0, r7, #1               @ 02262A88 7800
    movs     r0, r0                   @ 02262A8A 0000
    movs     r0, r0                   @ 02262A8C 0000
    movs     r0, r0                   @ 02262A8E 0000
    movs     r3, r0                   @ 02262A90 0300
    movs     r0, r0                   @ 02262A92 0000
    lsrs     r2, r7, #0x1f            @ 02262A94 fa0f
    movs     r0, r0                   @ 02262A96 0000
    movs     r0, r1                   @ 02262A98 0800
    movs     r0, r0                   @ 02262A9A 0000
    movs     r2, r0                   @ 02262A9C 0200
    movs     r0, r0                   @ 02262A9E 0000
    lsls     r0, r7, #1               @ 02262AA0 7800
    movs     r0, r0                   @ 02262AA2 0000
    movs     r5, r3                   @ 02262AA4 1d00
    movs     r0, r0                   @ 02262AA6 0000
    movs     r7, #0xfc                @ 02262AA8 fc27
    lsls     r6, r4, #8               @ 02262AAA 2602
    lsls     r2, r0, #0x14            @ 02262AAC 0205
    lsls     r2, r0, #0x1c            @ 02262AAE 0207
    lsrs     r2, r0, #4               @ 02262AB0 0209
    lsrs     r2, r0, #0xc             @ 02262AB2 020b
    lsrs     r2, r0, #0x14            @ 02262AB4 020d
    lsrs     r2, r0, #0x1c            @ 02262AB6 020f
    asrs     r2, r0, #4               @ 02262AB8 0211
    lsls     r5, r0, #0x10            @ 02262ABA 0504
    asrs     r5, r0, #8               @ 02262ABC 0512
    lsls     r0, r1, #0xc             @ 02262ABE 0803
    asrs     r0, r1, #0xc             @ 02262AC0 0813
    lsls     r3, r1, #8               @ 02262AC2 0b02
    asrs     r3, r1, #0x10            @ 02262AC4 0b14
    lsls     r6, r1, #4               @ 02262AC6 0e01
    asrs     r6, r1, #0x14            @ 02262AC8 0e15
    lsls     r1, r2, #8               @ 02262ACA 1102
    asrs     r1, r2, #0x10            @ 02262ACC 1114
    lsls     r4, r2, #0xc             @ 02262ACE 1403
    asrs     r4, r2, #0xc             @ 02262AD0 1413
    lsls     r7, r2, #0x10            @ 02262AD2 1704
    asrs     r7, r2, #8               @ 02262AD4 1712
    lsls     r2, r3, #0x14            @ 02262AD6 1a05
    lsls     r2, r3, #0x1c            @ 02262AD8 1a07
    lsrs     r2, r3, #4               @ 02262ADA 1a09
    lsrs     r2, r3, #0xc             @ 02262ADC 1a0b
    lsrs     r2, r3, #0x14            @ 02262ADE 1a0d
    lsrs     r2, r3, #0x1c            @ 02262AE0 1a0f
    asrs     r2, r3, #4               @ 02262AE2 1a11
    lsls     r5, r0, #0x18            @ 02262AE4 0506
    lsrs     r5, r0, #0x20            @ 02262AE6 0508
    lsrs     r5, r0, #8               @ 02262AE8 050a
    lsrs     r5, r0, #0x10            @ 02262AEA 050c
    lsrs     r5, r0, #0x18            @ 02262AEC 050e
    asrs     r5, r0, #0x20            @ 02262AEE 0510
    lsls     r0, r1, #0x14            @ 02262AF0 0805
    asrs     r0, r1, #4               @ 02262AF2 0811
    lsls     r3, r1, #0x10            @ 02262AF4 0b04
    asrs     r3, r1, #8               @ 02262AF6 0b12
    lsls     r6, r1, #0xc             @ 02262AF8 0e03
    asrs     r6, r1, #0xc             @ 02262AFA 0e13
    lsls     r1, r2, #0x10            @ 02262AFC 1104
    asrs     r1, r2, #8               @ 02262AFE 1112
    lsls     r4, r2, #0x14            @ 02262B00 1405
    asrs     r4, r2, #4               @ 02262B02 1411
    lsls     r7, r2, #0x18            @ 02262B04 1706
    lsrs     r7, r2, #0x20            @ 02262B06 1708
    lsrs     r7, r2, #8               @ 02262B08 170a
    lsrs     r7, r2, #0x10            @ 02262B0A 170c
    lsrs     r7, r2, #0x18            @ 02262B0C 170e
    asrs     r7, r2, #0x20            @ 02262B0E 1710
    lsls     r0, r1, #0x1c            @ 02262B10 0807
    lsrs     r0, r1, #0x1c            @ 02262B12 080f
    lsls     r3, r1, #0x18            @ 02262B14 0b06
    asrs     r3, r1, #0x20            @ 02262B16 0b10
    lsls     r6, r1, #0x14            @ 02262B18 0e05
    asrs     r6, r1, #4               @ 02262B1A 0e11
    lsls     r1, r2, #0x18            @ 02262B1C 1106
    asrs     r1, r2, #0x20            @ 02262B1E 1110
    lsls     r4, r2, #0x1c            @ 02262B20 1407
    lsrs     r4, r2, #0x1c            @ 02262B22 140f
    movs     r1, r0                   @ 02262B24 0100
    movs     r0, r0                   @ 02262B26 0000
    movs     r6, r0                   @ 02262B28 0600
    movs     r0, r0                   @ 02262B2A 0000
    movs     r3, r0                   @ 02262B2C 0300
    movs     r0, r0                   @ 02262B2E 0000
    movs     r0, r0                   @ 02262B30 0000
    movs     r0, r0                   @ 02262B32 0000
    movs     r0, r0                   @ 02262B34 0000
    movs     r0, r0                   @ 02262B36 0000
    lsls     r0, r0, #1               @ 02262B38 4000
    movs     r0, r0                   @ 02262B3A 0000
    movs     r3, r1                   @ 02262B3C 0b00
    movs     r0, r0                   @ 02262B3E 0000
    lsls     r2, r5, #3               @ 02262B40 ea00
    movs     r0, r0                   @ 02262B42 0000
    movs     r7, r3                   @ 02262B44 1f00
    movs     r0, r0                   @ 02262B46 0000
    movs     r2, r0                   @ 02262B48 0200
    movs     r0, r0                   @ 02262B4A 0000
    lsrs     r4, r1, #7               @ 02262B4C cc09
    movs     r0, r0                   @ 02262B4E 0000
    movs     r0, r0                   @ 02262B50 0000
    movs     r0, r0                   @ 02262B52 0000
    lsls     r0, r0, #2               @ 02262B54 8000
    movs     r0, r0                   @ 02262B56 0000
    lsls     r0, r4, #1               @ 02262B58 6000
    movs     r0, r0                   @ 02262B5A 0000
    movs     r0, r0                   @ 02262B5C 0000
    movs     r0, r0                   @ 02262B5E 0000
    movs     r0, r0                   @ 02262B60 0000
    movs     r0, r0                   @ 02262B62 0000
    movs     r0, r0                   @ 02262B64 0000
    movs     r0, r0                   @ 02262B66 0000
    movs     r4, r4                   @ 02262B68 2400
    movs     r0, r0                   @ 02262B6A 0000
    movs     r2, r0                   @ 02262B6C 0200
    movs     r0, r0                   @ 02262B6E 0000
    movs     r4, r1                   @ 02262B70 0c00
    movs     r0, r0                   @ 02262B72 0000
    lsls     r2, r5, #3               @ 02262B74 ea00
    movs     r0, r0                   @ 02262B76 0000
    movs     r2, r0                   @ 02262B78 0200
    movs     r0, r0                   @ 02262B7A 0000
    movs     r4, r7                   @ 02262B7C 3c00
    movs     r0, r0                   @ 02262B7E 0000
    movs     r1, r3                   @ 02262B80 1900
    movs     r0, r0                   @ 02262B82 0000
    movs     r3, r0                   @ 02262B84 0300
    movs     r0, r0                   @ 02262B86 0000
    movs     r4, r7                   @ 02262B88 3c00
    movs     r0, r0                   @ 02262B8A 0000
    movs     r2, r3                   @ 02262B8C 1a00
    movs     r0, r0                   @ 02262B8E 0000
    movs     r3, r0                   @ 02262B90 0300
    movs     r0, r0                   @ 02262B92 0000
    movs     r7, r0                   @ 02262B94 0700
    movs     r0, r0                   @ 02262B96 0000
    movs     r1, r4                   @ 02262B98 2100
    movs     r0, r0                   @ 02262B9A 0000
    movs     r2, r0                   @ 02262B9C 0200
    movs     r0, r0                   @ 02262B9E 0000
    movs     r4, r0                   @ 02262BA0 0400
    movs     r0, r0                   @ 02262BA2 0000
    movs     r4, r3                   @ 02262BA4 1c00
    movs     r0, r0                   @ 02262BA6 0000
    movs     r0, r0                   @ 02262BA8 0000
    movs     r0, r0                   @ 02262BAA 0000
    movs     r4, r0                   @ 02262BAC 0400
    movs     r0, r0                   @ 02262BAE 0000
    lsrs     r6, r2, #0x1f            @ 02262BB0 d60f
    movs     r0, r0                   @ 02262BB2 0000
    movs     r0, r1                   @ 02262BB4 0800
    movs     r0, r0                   @ 02262BB6 0000
    movs     r2, r0                   @ 02262BB8 0200
    movs     r0, r0                   @ 02262BBA 0000
    movs     r4, r7                   @ 02262BBC 3c00
    movs     r0, r0                   @ 02262BBE 0000
    movs     r3, r3                   @ 02262BC0 1b00
    movs     r0, r0                   @ 02262BC2 0000
    movs     r3, r2                   @ 02262BC4 1300
    movs     r0, r0                   @ 02262BC6 0000
    movs     r0, r0                   @ 02262BC8 0000
    movs     r0, r0                   @ 02262BCA 0000
    movs     r4, r0                   @ 02262BCC 0400
    movs     r0, r0                   @ 02262BCE 0000
    lsrs     r7, r2, #0x1f            @ 02262BD0 d70f
    movs     r0, r0                   @ 02262BD2 0000
    movs     r0, r0                   @ 02262BD4 0000
    movs     r0, r0                   @ 02262BD6 0000
    movs     r5, r2                   @ 02262BD8 1500
    movs     r0, r0                   @ 02262BDA 0000
    movs     r2, r5                   @ 02262BDC 2a00
    movs     r0, r0                   @ 02262BDE 0000
    movs     r3, r1                   @ 02262BE0 0b00
    movs     r0, r0                   @ 02262BE2 0000
    movs     r1, r1                   @ 02262BE4 0900
    movs     r0, r0                   @ 02262BE6 0000
    movs     r7, r3                   @ 02262BE8 1f00
    movs     r0, r0                   @ 02262BEA 0000
    movs     r2, r0                   @ 02262BEC 0200
    movs     r0, r0                   @ 02262BEE 0000
    lsrs     r6, r0, #7               @ 02262BF0 c609
    movs     r0, r0                   @ 02262BF2 0000
    movs     r0, r0                   @ 02262BF4 0000
    movs     r0, r0                   @ 02262BF6 0000
    lsls     r0, r0, #2               @ 02262BF8 8000
    movs     r0, r0                   @ 02262BFA 0000
    lsls     r0, r4, #1               @ 02262BFC 6000
    movs     r0, r0                   @ 02262BFE 0000
    movs     r0, r0                   @ 02262C00 0000
    movs     r0, r0                   @ 02262C02 0000
    movs     r0, r0                   @ 02262C04 0000
    movs     r0, r0                   @ 02262C06 0000
    movs     r0, r0                   @ 02262C08 0000
    movs     r0, r0                   @ 02262C0A 0000
    movs     r4, r4                   @ 02262C0C 2400
    movs     r0, r0                   @ 02262C0E 0000
    movs     r2, r0                   @ 02262C10 0200
    movs     r0, r0                   @ 02262C12 0000
    movs     r3, r1                   @ 02262C14 0b00
    movs     r0, r0                   @ 02262C16 0000
    lsls     r0, r3, #3               @ 02262C18 d800
    movs     r0, r0                   @ 02262C1A 0000
    movs     r3, r4                   @ 02262C1C 2300
    movs     r0, r0                   @ 02262C1E 0000
    movs     r2, r0                   @ 02262C20 0200
    movs     r0, r0                   @ 02262C22 0000
    movs     r2, r0                   @ 02262C24 0200
    movs     r0, r0                   @ 02262C26 0000
    movs     r4, r4                   @ 02262C28 2400
    movs     r0, r0                   @ 02262C2A 0000
    movs     r2, r0                   @ 02262C2C 0200
    movs     r0, r0                   @ 02262C2E 0000
    movs     r1, r4                   @ 02262C30 2100
    movs     r0, r0                   @ 02262C32 0000
    movs     r2, r0                   @ 02262C34 0200
    movs     r0, r0                   @ 02262C36 0000
    movs     r4, r0                   @ 02262C38 0400
    movs     r0, r0                   @ 02262C3A 0000
    movs     r4, r3                   @ 02262C3C 1c00
    movs     r0, r0                   @ 02262C3E 0000
    movs     r0, r0                   @ 02262C40 0000
    movs     r0, r0                   @ 02262C42 0000
    movs     r4, r0                   @ 02262C44 0400
    movs     r0, r0                   @ 02262C46 0000
    lsrs     r4, r4, #0x1f            @ 02262C48 e40f
    movs     r0, r0                   @ 02262C4A 0000
    movs     r0, r1                   @ 02262C4C 0800
    movs     r0, r0                   @ 02262C4E 0000
    movs     r2, r0                   @ 02262C50 0200
    movs     r0, r0                   @ 02262C52 0000
    movs     r4, r7                   @ 02262C54 3c00
    movs     r0, r0                   @ 02262C56 0000
    movs     r2, r1                   @ 02262C58 0a00
    movs     r0, r0                   @ 02262C5A 0000
    lsrs     r1, r1, #7               @ 02262C5C c909
    movs     r0, r0                   @ 02262C5E 0000
    movs     r0, r0                   @ 02262C60 0000
    movs     r0, r0                   @ 02262C62 0000
    movs     r1, r0                   @ 02262C64 0100
    movs     r0, r0                   @ 02262C66 0000
    movs     r0, r2                   @ 02262C68 1000
    movs     r0, r0                   @ 02262C6A 0000
    movs     r3, r3                   @ 02262C6C 1b00
    movs     r0, r0                   @ 02262C6E 0000
    movs     r3, r2                   @ 02262C70 1300
    movs     r0, r0                   @ 02262C72 0000
    movs     r5, r2                   @ 02262C74 1500
    movs     r0, r0                   @ 02262C76 0000
    movs     r2, r5                   @ 02262C78 2a00
    movs     r0, r0                   @ 02262C7A 0000
    movs     r3, r1                   @ 02262C7C 0b00
    movs     r0, r0                   @ 02262C7E 0000
    movs     r1, r1                   @ 02262C80 0900
    movs     r0, r0                   @ 02262C82 0000
    movs     r7, r3                   @ 02262C84 1f00
    movs     r0, r0                   @ 02262C86 0000
    movs     r2, r0                   @ 02262C88 0200
    movs     r0, r0                   @ 02262C8A 0000
    lsrs     r6, r0, #7               @ 02262C8C c609
    movs     r0, r0                   @ 02262C8E 0000
    movs     r0, r0                   @ 02262C90 0000
    movs     r0, r0                   @ 02262C92 0000
    lsls     r0, r0, #2               @ 02262C94 8000
    movs     r0, r0                   @ 02262C96 0000
    lsls     r0, r4, #1               @ 02262C98 6000
    movs     r0, r0                   @ 02262C9A 0000
    movs     r0, r0                   @ 02262C9C 0000
    movs     r0, r0                   @ 02262C9E 0000
    movs     r0, r0                   @ 02262CA0 0000
    movs     r0, r0                   @ 02262CA2 0000
    movs     r0, r0                   @ 02262CA4 0000
    movs     r0, r0                   @ 02262CA6 0000
    movs     r4, r4                   @ 02262CA8 2400
    movs     r0, r0                   @ 02262CAA 0000
    movs     r2, r0                   @ 02262CAC 0200
    movs     r0, r0                   @ 02262CAE 0000
    movs     r3, r1                   @ 02262CB0 0b00
    movs     r0, r0                   @ 02262CB2 0000
    lsls     r0, r3, #3               @ 02262CB4 d800
    movs     r0, r0                   @ 02262CB6 0000
    movs     r3, r4                   @ 02262CB8 2300
    movs     r0, r0                   @ 02262CBA 0000
    movs     r2, r0                   @ 02262CBC 0200
    movs     r0, r0                   @ 02262CBE 0000
    movs     r2, r0                   @ 02262CC0 0200
    movs     r0, r0                   @ 02262CC2 0000
    movs     r4, r4                   @ 02262CC4 2400
    movs     r0, r0                   @ 02262CC6 0000
    movs     r2, r0                   @ 02262CC8 0200
    movs     r0, r0                   @ 02262CCA 0000
    movs     r1, r4                   @ 02262CCC 2100
    movs     r0, r0                   @ 02262CCE 0000
    movs     r2, r0                   @ 02262CD0 0200
    movs     r0, r0                   @ 02262CD2 0000
    movs     r4, r0                   @ 02262CD4 0400
    movs     r0, r0                   @ 02262CD6 0000
    movs     r7, r2                   @ 02262CD8 1700
    movs     r0, r0                   @ 02262CDA 0000
    movs     r7, r3                   @ 02262CDC 1f00
    movs     r0, r0                   @ 02262CDE 0000
    movs     r4, r2                   @ 02262CE0 1400
    movs     r0, r0                   @ 02262CE2 0000
    movs     r4, r3                   @ 02262CE4 1c00
    movs     r0, r0                   @ 02262CE6 0000
    movs     r5, r4                   @ 02262CE8 2500
    movs     r0, r0                   @ 02262CEA 0000
    movs     r0, r0                   @ 02262CEC 0000
    movs     r0, r0                   @ 02262CEE 0000
    movs     r1, r1                   @ 02262CF0 0900
    movs     r0, r0                   @ 02262CF2 0000
    lsrs     r3, r4, #0x1f            @ 02262CF4 e30f
    movs     r0, r0                   @ 02262CF6 0000
    movs     r0, r1                   @ 02262CF8 0800
    movs     r0, r0                   @ 02262CFA 0000
    movs     r3, r1                   @ 02262CFC 0b00
    movs     r0, r0                   @ 02262CFE 0000
    movs     r1, r1                   @ 02262D00 0900
    movs     r0, r0                   @ 02262D02 0000
    movs     r7, r3                   @ 02262D04 1f00
    movs     r0, r0                   @ 02262D06 0000
    movs     r2, r0                   @ 02262D08 0200
    movs     r0, r0                   @ 02262D0A 0000
    lsrs     r4, r0, #7               @ 02262D0C c409
    movs     r0, r0                   @ 02262D0E 0000
    movs     r0, r0                   @ 02262D10 0000
    movs     r0, r0                   @ 02262D12 0000
    lsls     r0, r0, #2               @ 02262D14 8000
    movs     r0, r0                   @ 02262D16 0000
    lsls     r0, r4, #1               @ 02262D18 6000
    movs     r0, r0                   @ 02262D1A 0000
    movs     r0, r0                   @ 02262D1C 0000
    movs     r0, r0                   @ 02262D1E 0000
    movs     r0, r0                   @ 02262D20 0000
    movs     r0, r0                   @ 02262D22 0000
    movs     r0, r0                   @ 02262D24 0000
    movs     r0, r0                   @ 02262D26 0000
    movs     r4, r4                   @ 02262D28 2400
    movs     r0, r0                   @ 02262D2A 0000
    movs     r2, r0                   @ 02262D2C 0200
    movs     r0, r0                   @ 02262D2E 0000
    movs     r2, r0                   @ 02262D30 0200
    movs     r0, r0                   @ 02262D32 0000
    movs     r4, r7                   @ 02262D34 3c00
    movs     r0, r0                   @ 02262D36 0000
    movs     r3, r1                   @ 02262D38 0b00
    movs     r0, r0                   @ 02262D3A 0000
    movs     r1, r1                   @ 02262D3C 0900
    movs     r0, r0                   @ 02262D3E 0000
    movs     r3, r4                   @ 02262D40 2300
    movs     r0, r0                   @ 02262D42 0000
    movs     r2, r0                   @ 02262D44 0200
    movs     r0, r0                   @ 02262D46 0000
    movs     r2, r0                   @ 02262D48 0200
    movs     r0, r0                   @ 02262D4A 0000
    movs     r4, r4                   @ 02262D4C 2400
    movs     r0, r0                   @ 02262D4E 0000
    movs     r2, r0                   @ 02262D50 0200
    movs     r0, r0                   @ 02262D52 0000
    movs     r1, r4                   @ 02262D54 2100
    movs     r0, r0                   @ 02262D56 0000
    movs     r2, r0                   @ 02262D58 0200
    movs     r0, r0                   @ 02262D5A 0000
    movs     r0, r0                   @ 02262D5C 0000
    movs     r0, r0                   @ 02262D5E 0000
    movs     r4, r0                   @ 02262D60 0400
    movs     r0, r0                   @ 02262D62 0000
    asrs     r4, r0, #0x20            @ 02262D64 0410
    movs     r0, r0                   @ 02262D66 0000
    movs     r0, r1                   @ 02262D68 0800
    movs     r0, r0                   @ 02262D6A 0000
    movs     r5, r3                   @ 02262D6C 1d00
    movs     r0, r0                   @ 02262D6E 0000
    cmp      r7, #0xe4                @ 02262D70 e42f
    lsls     r6, r4, #8               @ 02262D72 2602
    lsrs     r6, r2, #0x1f            @ 02262D74 d60f
    movs     r1, r0                   @ 02262D76 0100
    lsrs     r7, r2, #0x1f            @ 02262D78 d70f
    movs     r4, r0                   @ 02262D7A 0400
    lsrs     r0, r3, #0x1f            @ 02262D7C d80f
    movs     r2, r0                   @ 02262D7E 0200
    lsrs     r1, r3, #0x1f            @ 02262D80 d90f
    movs     r2, r0                   @ 02262D82 0200
    lsrs     r2, r3, #0x1f            @ 02262D84 da0f
    movs     r4, r0                   @ 02262D86 0400
    lsrs     r3, r3, #0x1f            @ 02262D88 db0f
    movs     r3, r0                   @ 02262D8A 0300
    lsrs     r4, r3, #0x1f            @ 02262D8C dc0f
    movs     r7, r0                   @ 02262D8E 0700
    lsrs     r5, r3, #0x1f            @ 02262D90 dd0f
    movs     r5, r0                   @ 02262D92 0500
    lsrs     r6, r3, #0x1f            @ 02262D94 de0f
    movs     r5, r0                   @ 02262D96 0500
    lsrs     r7, r3, #0x1f            @ 02262D98 df0f
    movs     r5, r0                   @ 02262D9A 0500
    lsrs     r0, r4, #0x1f            @ 02262D9C e00f
    movs     r4, r0                   @ 02262D9E 0400
    lsrs     r1, r4, #0x1f            @ 02262DA0 e10f
    movs     r6, r0                   @ 02262DA2 0600
    lsrs     r2, r4, #0x1f            @ 02262DA4 e20f
    movs     r3, r0                   @ 02262DA6 0300
    lsrs     r3, r4, #0x1f            @ 02262DA8 e30f
    movs     r1, r1                   @ 02262DAA 0900
    lsrs     r4, r4, #0x1f            @ 02262DAC e40f
    movs     r4, r0                   @ 02262DAE 0400
    lsrs     r5, r4, #0x1f            @ 02262DB0 e50f
    movs     r5, r0                   @ 02262DB2 0500
    lsrs     r6, r4, #0x1f            @ 02262DB4 e60f
    movs     r6, r0                   @ 02262DB6 0600
    lsrs     r7, r4, #0x1f            @ 02262DB8 e70f
    movs     r7, r0                   @ 02262DBA 0700
    lsrs     r0, r5, #0x1f            @ 02262DBC e80f
    movs     r3, r0                   @ 02262DBE 0300
    lsrs     r1, r5, #0x1f            @ 02262DC0 e90f
    movs     r0, r1                   @ 02262DC2 0800
    lsrs     r2, r5, #0x1f            @ 02262DC4 ea0f
    movs     r4, r0                   @ 02262DC6 0400
    lsrs     r3, r5, #0x1f            @ 02262DC8 eb0f
    movs     r1, r0                   @ 02262DCA 0100
    lsrs     r4, r5, #0x1f            @ 02262DCC ec0f
    movs     r2, r1                   @ 02262DCE 0a00
    lsrs     r5, r5, #0x1f            @ 02262DD0 ed0f
    movs     r2, r0                   @ 02262DD2 0200
    lsrs     r6, r5, #0x1f            @ 02262DD4 ee0f
    movs     r7, r0                   @ 02262DD6 0700
    lsrs     r7, r5, #0x1f            @ 02262DD8 ef0f
    movs     r0, r1                   @ 02262DDA 0800
    lsrs     r0, r6, #0x1f            @ 02262DDC f00f
    movs     r3, r1                   @ 02262DDE 0b00
    lsrs     r1, r6, #0x1f            @ 02262DE0 f10f
    movs     r3, r1                   @ 02262DE2 0b00
    lsrs     r2, r6, #0x1f            @ 02262DE4 f20f
    movs     r4, r1                   @ 02262DE6 0c00
    lsrs     r3, r6, #0x1f            @ 02262DE8 f30f
    movs     r4, r0                   @ 02262DEA 0400
    lsrs     r4, r6, #0x1f            @ 02262DEC f40f
    movs     r0, r1                   @ 02262DEE 0800
    lsrs     r5, r6, #0x1f            @ 02262DF0 f50f
    movs     r1, r0                   @ 02262DF2 0100
    lsrs     r6, r6, #0x1f            @ 02262DF4 f60f
    movs     r2, r0                   @ 02262DF6 0200
    lsrs     r7, r6, #0x1f            @ 02262DF8 f70f
    movs     r3, r0                   @ 02262DFA 0300
    lsrs     r0, r7, #0x1f            @ 02262DFC f80f
    movs     r0, r1                   @ 02262DFE 0800
    lsrs     r1, r7, #0x1f            @ 02262E00 f90f
    movs     r3, r0                   @ 02262E02 0300
    lsrs     r2, r7, #0x1f            @ 02262E04 fa0f
    movs     r1, r0                   @ 02262E06 0100
    lsrs     r3, r7, #0x1f            @ 02262E08 fb0f
    movs     r4, r0                   @ 02262E0A 0400
    lsrs     r4, r7, #0x1f            @ 02262E0C fc0f
    movs     r4, r0                   @ 02262E0E 0400
    lsrs     r5, r7, #0x1f            @ 02262E10 fd0f
    movs     r4, r0                   @ 02262E12 0400
    lsrs     r6, r7, #0x1f            @ 02262E14 fe0f
    movs     r4, r0                   @ 02262E16 0400
    lsrs     r7, r7, #0x1f            @ 02262E18 ff0f
    movs     r3, r0                   @ 02262E1A 0300
    asrs     r0, r0, #0x20            @ 02262E1C 0010
    movs     r4, r1                   @ 02262E1E 0c00
    asrs     r1, r0, #0x20            @ 02262E20 0110
    movs     r4, r1                   @ 02262E22 0c00
    asrs     r2, r0, #0x20            @ 02262E24 0210
    movs     r1, r0                   @ 02262E26 0100
    asrs     r3, r0, #0x20            @ 02262E28 0310
    movs     r2, r0                   @ 02262E2A 0200
loc_02262E2C:
    asrs     r4, r0, #0x20            @ 02262E2C 0410
    movs     r4, r0                   @ 02262E2E 0400
    asrs     r5, r0, #0x20            @ 02262E30 0510
    movs     r4, r1                   @ 02262E32 0c00
    asrs     r6, r0, #0x20            @ 02262E34 0610
    movs     r4, r1                   @ 02262E36 0c00
    movs     r5, r2                   @ 02262E38 1500
    movs     r0, r0                   @ 02262E3A 0000
    movs     r2, r5                   @ 02262E3C 2a00
    movs     r0, r0                   @ 02262E3E 0000
    movs     r4, r3                   @ 02262E40 1c00
    movs     r0, r0                   @ 02262E42 0000
    movs     r5, r4                   @ 02262E44 2500
    movs     r0, r0                   @ 02262E46 0000
    movs     r0, r3                   @ 02262E48 1800
    movs     r0, r0                   @ 02262E4A 0000
    movs     r3, r0                   @ 02262E4C 0300
    movs     r0, r0                   @ 02262E4E 0000
    movs     r6, r3                   @ 02262E50 1e00
    movs     r0, r0                   @ 02262E52 0000
    movs     r2, r3                   @ 02262E54 1a00
    movs     r0, r0                   @ 02262E56 0000
    movs     r3, r0                   @ 02262E58 0300
    movs     r0, r0                   @ 02262E5A 0000
    movs     r0, r0                   @ 02262E5C 0000
    movs     r0, r0                   @ 02262E5E 0000
    asrs     r1, r0, #0x20            @ 02262E60 0110
    movs     r0, r0                   @ 02262E62 0000
    asrs     r7, r0, #0x20            @ 02262E64 0710
    movs     r0, r0                   @ 02262E66 0000
    movs     r4, r1                   @ 02262E68 0c00
    movs     r0, r0                   @ 02262E6A 0000
    movs     r2, r0                   @ 02262E6C 0200
    movs     r0, r0                   @ 02262E6E 0000
    movs     r4, r7                   @ 02262E70 3c00
    movs     r0, r0                   @ 02262E72 0000
    movs     r7, r0                   @ 02262E74 0700
    movs     r0, r0                   @ 02262E76 0000
    movs     r1, r3                   @ 02262E78 1900
    movs     r0, r0                   @ 02262E7A 0000
    movs     r1, r0                   @ 02262E7C 0100
    movs     r0, r0                   @ 02262E7E 0000
    movs     r0, r1                   @ 02262E80 0800
    movs     r0, r0                   @ 02262E82 0000
    movs     r2, r3                   @ 02262E84 1a00
    movs     r0, r0                   @ 02262E86 0000
    movs     r1, r0                   @ 02262E88 0100
    movs     r0, r0                   @ 02262E8A 0000
    movs     r7, r1                   @ 02262E8C 0f00
    movs     r0, r0                   @ 02262E8E 0000
    b        loc_02262E2C             @ 02262E90 cce7

