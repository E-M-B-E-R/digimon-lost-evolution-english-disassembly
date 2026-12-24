@ FILE 090_cache_mpu_020F583C.s  addr=0x020F583C-0x020F93E0  category=cache_mpu
@ Mostly: CP15 cache, protection unit and TCM control. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ cache_mpu_020F583C  [arm]  addr=0x020F583C size=0x5C  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_020F583C:
    .arm
    push     {r4, r5, r6, lr}         @ 020F583C 70402de9
    ldr      r4, [pc, #0x50]          @ 020F5840 50409fe5
    mov      r6, r0                   @ 020F5844 0060a0e1
    ldr      r0, [r4]                 @ 020F5848 000094e5
    mov      r5, r1                   @ 020F584C 0150a0e1
    cmp      r0, #0                   @ 020F5850 000050e3
    movne    r0, #0                   @ 020F5854 0000a013
    popne    {r4, r5, r6, pc}         @ 020F5858 7080bd18
    ldr      r0, [pc, #0x38]          @ 020F585C 38009fe5 | func pointer
    ldr      r1, [pc, #0x38]          @ 020F5860 38109fe5 | ptr 0x020F5D5C
    mov      r2, #0x200               @ 020F5864 022ca0e3
    bl       cache_mpu_02079040       @ 020F5868 f40dfeeb
    ldr      r2, [r0, #0x14]          @ 020F586C 142090e5
    mov      r1, #0                   @ 020F5870 0010a0e3
    str      r2, [r4]                 @ 020F5874 002084e5
    str      r1, [r0, #0x30]          @ 020F5878 301080e5
    str      r1, [r0, #0x34]          @ 020F587C 341080e5
    str      r1, [r0, #0x2c]          @ 020F5880 2c1080e5
    str      r5, [r0, #0x24]          @ 020F5884 245080e5
    str      r6, [r0, #0x1c]          @ 020F5888 1c6080e5
    str      r1, [r0, #0x20]          @ 020F588C 201080e5
    mov      r0, #1                   @ 020F5890 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020F5894 7080bde8

@ ======================================================================
@ sub_020F5898  [thumb]  addr=0x020F5898 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5898:
    .thumb
    push     {r3, r7, lr}             @ 020F5898 88b5
    lsls     r3, r4, #8               @ 020F589A 2302
    ldr      r4, [r7, r3]             @ 020F589C fc58
    lsls     r7, r1, #8               @ 020F589E 0f02
    ldrb     r4, [r3, r5]             @ 020F58A0 5c5d
    lsls     r7, r1, #8               @ 020F58A2 0f02

@ ======================================================================
@ sub_020F58A4  [thumb]  addr=0x020F58A4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F58A4:
    .thumb
    ands     r0, r1                   @ 020F58A4 0840
    .hword   0xE92D              @ 020F58A6
    .word    0xEBFFFFC5          @ 020F58A8
    .word    0xE3500000          @ 020F58AC
    .word    0x15900030          @ 020F58B0
    .word    0x03E00000          @ 020F58B4
    .word    0xE8BD8008          @ 020F58B8

@ ======================================================================
@ sub_020F58BC  [arm]  addr=0x020F58BC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F57C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F58BC:
    .arm
    push     {r3, lr}                 @ 020F58BC 08402de9
    bl       sub_020F57C4             @ 020F58C0 bfffffeb
    cmp      r0, #0                   @ 020F58C4 000050e3
    moveq    r0, #0                   @ 020F58C8 0000a003
    ldrne    r1, [r0, #0x20]          @ 020F58CC 20109015
    orrne    r1, r1, #1               @ 020F58D0 01108113
    strne    r1, [r0, #0x20]          @ 020F58D4 20108015
    movne    r0, #1                   @ 020F58D8 0100a013
    pop      {r3, pc}                 @ 020F58DC 0880bde8
    .word    0xE59F0010          @ 020F58E0
    .word    0xE5900000          @ 020F58E4
    .word    0xE3500000          @ 020F58E8
    .word    0x03A00001          @ 020F58EC
    .word    0x13A00000          @ 020F58F0
    .word    0xE12FFF1E          @ 020F58F4

@ ======================================================================
@ sub_020F58F8  [thumb]  addr=0x020F58F8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F58F8:
    .thumb
    push     {r3, r7, lr}             @ 020F58F8 88b5
    lsls     r3, r4, #8               @ 020F58FA 2302

@ ======================================================================
@ thunk_020F58FC  [thumb]  addr=0x020F58FC size=0xD4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F58FC:
    .thumb
    rors     r0, r6                   @ 020F58FC f041
    .hword   0xE92D              @ 020F58FE
    .word    0xE24DD050          @ 020F5900
    .word    0xEBFE0E0D          @ 020F5904
    .word    0xE1A05000          @ 020F5908
    .word    0xE3A04000          @ 020F590C
    .word    0xE595302C          @ 020F5910
    .word    0xE59F2434          @ 020F5914
    .word    0xE1A00004          @ 020F5918
    .word    0xE3A01004          @ 020F591C
    .word    0xEBFE16B9          @ 020F5920
    .word    0xE595102C          @ 020F5924
    .word    0xE59F6424          @ 020F5928
    .word    0xE1510006          @ 020F592C
    .word    0xCA000009          @ 020F5930
    .word    0xAA000025          @ 020F5934
    .word    0xE3510000          @ 020F5938
    .word    0xCA000002          @ 020F593C
    .word    0x0A000012          @ 020F5940
    .word    0xE28DD050          @ 020F5944
    .hword   0x81F0              @ 020F5948
loc_020F594A:
    pop.w    {r1, r3, r4, r5, r6, r7, r8, sb, sl, fp} @ 020F594A bde8fa0f
    b        loc_020F5FF4             @ 020F594E 51e3
    .word    0x0A000016          @ 020F5950
    .word    0xE28DD050          @ 020F5954
    .word    0xE8BD81F0          @ 020F5958
    .word    0xE59F63F4          @ 020F595C
    .word    0xE1510006          @ 020F5960
    .word    0xCA000004          @ 020F5964
    .word    0xAA0000DC          @ 020F5968
    .word    0xE3510E7D          @ 020F596C
    .word    0x0A0000CB          @ 020F5970
    .word    0xE28DD050          @ 020F5974
    .word    0xE8BD81F0          @ 020F5978
    .word    0xE2860064          @ 020F597C
    .word    0xE1510000          @ 020F5980
    .word    0x0A0000E3          @ 020F5984
    .word    0xE28DD050          @ 020F5988
    .word    0xE8BD81F0          @ 020F598C
    .word    0xE1A00005          @ 020F5990
    .word    0xEB0000F5          @ 020F5994
    .word    0xE1A00005          @ 020F5998
    .word    0xEB00015F          @ 020F599C
    .word    0xE3A00FFA          @ 020F59A0
    .word    0xE28DD050          @ 020F59A4
    .word    0xE585002C          @ 020F59A8
    .word    0xE8BD81F0          @ 020F59AC
    .word    0xE3A00003          @ 020F59B0
    .word    0xEBFE0FD9          @ 020F59B4
    .word    0xE3500000          @ 020F59B8
    .word    0x028DD050          @ 020F59BC
    .word    0x08BD81F0          @ 020F59C0
    .word    0xE1A00004          @ 020F59C4
    .word    0xEBFFB4F9          @ 020F59C8
    .word    0xE585602C          @ 020F59CC

@ ======================================================================
@ sub_020F59D0  [thumb]  addr=0x020F59D0 size=0x102  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F59D0:
    .thumb
    push     {r0, r1, r2, r6, lr}     @ 020F59D0 47b5
    .hword   0xEBFF              @ 020F59D2
    .word    0xE1A06000          @ 020F59D4
    .word    0xE5950024          @ 020F59D8
    .word    0xE5951028          @ 020F59DC
    .word    0xEB000188          @ 020F59E0
    .word    0xEBFFB65A          @ 020F59E4
    .word    0xE3500000          @ 020F59E8
    .word    0xE5950020          @ 020F59EC
    .word    0x0A000008          @ 020F59F0
    .word    0xE3100004          @ 020F59F4
    .word    0x1A00000F          @ 020F59F8
    .word    0xE3A01000          @ 020F59FC
    .word    0xE5950048          @ 020F5A00
    .word    0xE1A02001          @ 020F5A04
    .word    0xEBFFA9F4          @ 020F5A08
    .word    0xE5950020          @ 020F5A0C
    .word    0xE3800004          @ 020F5A10
loc_020F5A14:
    movs     r7, r0                   @ 020F5A14 0700
    and.w    r0, r0, r4               @ 020F5A16 00ea0400
    b        loc_020F603E             @ 020F5A1A 10e3
    .word    0x0A000006          @ 020F5A1C
    .word    0xE5950048          @ 020F5A20
    .word    0xE3A01000          @ 020F5A24
    .hword   0x2001              @ 020F5A28
loc_020F5A2A:
    b        loc_020F616E             @ 020F5A2A a0e3
    .word    0xEBFFA9EB          @ 020F5A2C
    .word    0xE5950020          @ 020F5A30
    .word    0xE3C00004          @ 020F5A34
    .word    0xE5850020          @ 020F5A38
    .word    0xE5950020          @ 020F5A3C
    .word    0xE3100004          @ 020F5A40
    .word    0x1A000010          @ 020F5A44
    .word    0xEBFE1648          @ 020F5A48
    .word    0xE3500000          @ 020F5A4C
    .word    0x0A00000D          @ 020F5A50
    .word    0xEBFE1655          @ 020F5A54
    .word    0xE1A07000          @ 020F5A58
    .word    0xEBFE1657          @ 020F5A5C
    .word    0xE1A03000          @ 020F5A60
    .word    0xE5950048          @ 020F5A64
    .word    0xE1A02007          @ 020F5A68
    .word    0xE3A01000          @ 020F5A6C
    .word    0xEBFFA99E          @ 020F5A70
    .word    0xE3E01000          @ 020F5A74
    .word    0xE1500001          @ 020F5A78
    .word    0x0A000002          @ 020F5A7C
    .word    0xE3A00002          @ 020F5A80
    .word    0xE2416001          @ 020F5A84
    .word    0xEBFE59D1          @ 020F5A88
    .word    0xEBFE1247          @ 020F5A8C
    .word    0xE31000F0          @ 020F5A90
    .word    0x1A000008          @ 020F5A94
    .word    0xEBFE7711          @ 020F5A98
    .word    0xE3500000          @ 020F5A9C
    .word    0x1A000005          @ 020F5AA0
    .word    0xEBFFE1DC          @ 020F5AA4
    .word    0xE3500000          @ 020F5AA8
    .word    0x0A000002          @ 020F5AAC
    .word    0xEBFFDD50          @ 020F5AB0
    .word    0xE3500000          @ 020F5AB4
    .word    0x1A000001          @ 020F5AB8
    .word    0xE5854050          @ 020F5ABC
    .word    0xEA000003          @ 020F5AC0
    .word    0xE5950050          @ 020F5AC4
    .word    0xE350000F          @ 020F5AC8
    .word    0xB2800001          @ 020F5ACC
    .hword   0x0050              @ 020F5AD0

@ ======================================================================
@ sub_020F5AD2  [thumb]  addr=0x020F5AD2 size=0x29A  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5AD2:
    .thumb
    push     {r0, r2, r7, lr}         @ 020F5AD2 85b5
    movs     r3, r0                   @ 020F5AD4 0300
    b        loc_020F61C6             @ 020F5AD6 76e3
    .word    0x13A0000F          @ 020F5AD8
    .word    0x15850050          @ 020F5ADC
    .word    0xE5950028          @ 020F5AE0
    .word    0xE3500000          @ 020F5AE4
    .word    0xDA00000F          @ 020F5AE8
    .word    0xE5950050          @ 020F5AEC
    .word    0xE350000F          @ 020F5AF0
    .word    0x1A00000C          @ 020F5AF4
    .word    0xE5951024          @ 020F5AF8
    .word    0xE595803C          @ 020F5AFC
    .word    0xE5952040          @ 020F5B00
    .word    0xE8910003          @ 020F5B04
    .word    0xE1520001          @ 020F5B08
    .word    0x01580000          @ 020F5B0C
    .word    0x0A000005          @ 020F5B10
    .word    0xE585003C          @ 020F5B14
    .word    0xE5851040          @ 020F5B18
    .word    0xEBFFE206          @ 020F5B1C
    .word    0xE595003C          @ 020F5B20
    .word    0xE5951040          @ 020F5B24
    .word    0xEBFFDD65          @ 020F5B28
    .word    0xE3760003          @ 020F5B2C
    .word    0x028DD050          @ 020F5B30
    .word    0x08BD81F0          @ 020F5B34
    .word    0xE3A07001          @ 020F5B38
    .word    0xE1A00007          @ 020F5B3C
    .word    0xEBFFB49B          @ 020F5B40
    .word    0xE2470003          @ 020F5B44
    .word    0xE1560000          @ 020F5B48
    .word    0x059F0204          @ 020F5B4C
    .word    0x05857034          @ 020F5B50
    .word    0x028DD050          @ 020F5B54
    .word    0x0585002C          @ 020F5B58
    .word    0x08BD81F0          @ 020F5B5C
    .word    0xE5951024          @ 020F5B60
    .word    0xE8910003          @ 020F5B64
    .word    0xEBFEE0CF          @ 020F5B68
    .word    0xEBFFFF1D          @ 020F5B6C
    .word    0xE1B06000          @ 020F5B70
    .word    0x03A01002          @ 020F5B74
    .word    0x059F01D8          @ 020F5B78
    .word    0x05851034          @ 020F5B7C
    .word    0x028DD050          @ 020F5B80
    .word    0x0585002C          @ 020F5B84
    .word    0x08BD81F0          @ 020F5B88
    .word    0xE3A00000          @ 020F5B8C
    .word    0xE58D0000          @ 020F5B90
    .word    0xE3160001          @ 020F5B94
    .word    0x0A000003          @ 020F5B98
    .word    0xE595001C          @ 020F5B9C
    .word    0xE3A0101C          @ 020F5BA0
    .word    0xEBFEBF30          @ 020F5BA4
    .word    0xE58D0000          @ 020F5BA8
    .word    0xE3160002          @ 020F5BAC
loc_020F5BB0:
    movs     r3, r0                   @ 020F5BB0 0300
    lsrs     r0, r0, #8               @ 020F5BB2 000a
    movs     r4, r3                   @ 020F5BB4 1c00
    b        loc_020F56E4             @ 020F5BB6 95e5
    .word    0xE3A0101D          @ 020F5BB8
    .word    0xEBFEBF2A          @ 020F5BBC
    .word    0xE58D0000          @ 020F5BC0
    .word    0xE3160004          @ 020F5BC4
    .word    0x0A000003          @ 020F5BC8
    .word    0xE595001C          @ 020F5BCC
    .word    0xE3A0101E          @ 020F5BD0
    .word    0xEBFEBF24          @ 020F5BD4
    .word    0xE58D0000          @ 020F5BD8
    .word    0xE3160008          @ 020F5BDC
    .word    0x0A000003          @ 020F5BE0
    .word    0xE595001C          @ 020F5BE4
    .word    0xE3A0101F          @ 020F5BE8
    .word    0xEBFEBF1E          @ 020F5BEC
    .word    0xE58D0000          @ 020F5BF0
    .word    0xE3160010          @ 020F5BF4
    .word    0x0A000003          @ 020F5BF8
    .word    0xE595001C          @ 020F5BFC
    .word    0xE3A01020          @ 020F5C00
    .word    0xEBFEBF18          @ 020F5C04
    .word    0xE58D0000          @ 020F5C08
    .word    0xE3500000          @ 020F5C0C
    .word    0x1A000002          @ 020F5C10
    .word    0xE3A00000          @ 020F5C14
    .word    0xEB004215          @ 020F5C18
    .word    0xE58D0000          @ 020F5C1C
    .word    0xE3A00010          @ 020F5C20
    .word    0xE3806602          @ 020F5C24
    .word    0xE2448001          @ 020F5C28
    .word    0xE3A0700B          @ 020F5C2C
    .word    0xE3A0E00C          @ 020F5C30
    .word    0xE3A0C00D          @ 020F5C34
    .word    0xE3A03004          @ 020F5C38
    .word    0xE28D0004          @ 020F5C3C
    .word    0xE28D2000          @ 020F5C40
    .word    0xE1A01004          @ 020F5C44
    .word    0xE58D4004          @ 020F5C48
    .word    0xE58D4008          @ 020F5C4C
    .word    0xE58D800C          @ 020F5C50
    .word    0xE5CD7010          @ 020F5C54
    .word    0xE5CDE011          @ 020F5C58
    .word    0xE5CDC012          @ 020F5C5C
    .word    0xE58D4014          @ 020F5C60
    .word    0xE58D4018          @ 020F5C64
    .word    0xE58D4028          @ 020F5C68
    .word    0xE58D4030          @ 020F5C6C
    .word    0xE58D602C          @ 020F5C70
    .word    0xE5CD3038          @ 020F5C74
    .word    0xEBFE8C90          @ 020F5C78
    .word    0xE5950048          @ 020F5C7C
    .word    0xE1A01004          @ 020F5C80
    .word    0xE1A02004          @ 020F5C84
    .word    0xEBFFA954          @ 020F5C88
    .word    0xE1A00004          @ 020F5C8C
    .word    0xEBFFB451          @ 020F5C90
    .word    0xE3A00E7D          @ 020F5C94
    .word    0xE28DD050          @ 020F5C98
    .word    0xE585002C          @ 020F5C9C
    .word    0xE8BD81F0          @ 020F5CA0
    .word    0xEBFE93AF          @ 020F5CA4
    .word    0xE3500000          @ 020F5CA8
    .word    0x028DD050          @ 020F5CAC
    .word    0x08BD81F0          @ 020F5CB0
    .word    0xE3A06001          @ 020F5CB4
    .word    0xE5950048          @ 020F5CB8
    .word    0xE1A01004          @ 020F5CBC
    .word    0xE1A02006          @ 020F5CC0
    .word    0xEBFFA945          @ 020F5CC4
    .word    0xE1A00006          @ 020F5CC8
    .word    0xEBFFB442          @ 020F5CCC
    .word    0xE3A00FFA          @ 020F5CD0
    .word    0xE28DD050          @ 020F5CD4
    .word    0xE585002C          @ 020F5CD8
    .word    0xE8BD81F0          @ 020F5CDC
    .word    0xE5950034          @ 020F5CE0
    .word    0xE5850030          @ 020F5CE4
    .word    0xE5950020          @ 020F5CE8
    .word    0xE3100001          @ 020F5CEC
    .word    0x028DD050          @ 020F5CF0
    .word    0x08BD81F0          @ 020F5CF4
    .word    0xE1A00005          @ 020F5CF8
    .word    0xEB0000BB          @ 020F5CFC
    .word    0xEBFFE14B          @ 020F5D00
    .word    0xEBFFDCC1          @ 020F5D04
    .word    0xE2860064          @ 020F5D08
    .word    0xE28DD050          @ 020F5D0C
    .word    0xE585002C          @ 020F5D10
    .word    0xE8BD81F0          @ 020F5D14
    .word    0xEBFFE14E          @ 020F5D18
    .word    0xE3500000          @ 020F5D1C
    .word    0x028DD050          @ 020F5D20
    .word    0x08BD81F0          @ 020F5D24
    .word    0xEBFFDCC1          @ 020F5D28
    .word    0xE3500000          @ 020F5D2C
    .word    0x028DD050          @ 020F5D30
    .word    0x08BD81F0          @ 020F5D34
    .word    0xE1A00005          @ 020F5D38
    .word    0xEB000066          @ 020F5D3C
    .word    0xE1A00005          @ 020F5D40
    .word    0xEBFE0CF3          @ 020F5D44
    .word    0xE28DD050          @ 020F5D48
    .word    0xE8BD81F0          @ 020F5D4C
    .word    0x0215B0AC          @ 020F5D50 | ptr to string "Evolve=%d"
    .word    0x0000044C          @ 020F5D54
    .word    0x00002328          @ 020F5D58
    .word    0xE59F0008          @ 020F5D5C
    .word    0xE3A01000          @ 020F5D60
    .word    0xE5801000          @ 020F5D64
    .word    0xE12FFF1E          @ 020F5D68

@ ======================================================================
@ sub_020F5D6C  [thumb]  addr=0x020F5D6C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5D6C:
    .thumb
    push     {r3, r7, lr}             @ 020F5D6C 88b5
    lsls     r3, r4, #8               @ 020F5D6E 2302

@ ======================================================================
@ thunk_020F5D70  [thumb]  addr=0x020F5D70 size=0x16C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F5D70:
    .thumb
    blx      lr                       @ 020F5D70 f047
    .hword   0xE92D              @ 020F5D72
    .word    0xE24DD060          @ 020F5D74
    .word    0xE3A09000          @ 020F5D78
    .word    0xE3A02061          @ 020F5D7C
    .word    0xE3A01014          @ 020F5D80
    .word    0xE3A08003          @ 020F5D84
    .word    0xE58D203C          @ 020F5D88
    .word    0xE3A06001          @ 020F5D8C
    .word    0xE5CD1054          @ 020F5D90
    .word    0xE28D403C          @ 020F5D94
    .word    0xE58D9040          @ 020F5D98
    .word    0xE58D9044          @ 020F5D9C
    .word    0xE5CD8055          @ 020F5DA0
    .word    0xE3A0701B          @ 020F5DA4
    .word    0xE1A0A000          @ 020F5DA8
    .word    0xE1A00007          @ 020F5DAC
    .word    0xE1A01006          @ 020F5DB0
    .word    0xE1A02009          @ 020F5DB4
    .word    0xE1A03009          @ 020F5DB8
    .word    0xE58D4000          @ 020F5DBC
    .word    0xEBFE3AF9          @ 020F5DC0
    .word    0xE58A0038          @ 020F5DC4
    .word    0xE3A05002          @ 020F5DC8
    .word    0xE3A00006          @ 020F5DCC
    .word    0xE3A0100B          @ 020F5DD0
    .word    0xE1CD02BE          @ 020F5DD4
    .word    0xE3A00004          @ 020F5DD8
    .word    0xE3A0400A          @ 020F5DDC
    .word    0xE5CD1031          @ 020F5DE0
    .word    0xE3A01005          @ 020F5DE4
    .word    0xE5CD0039          @ 020F5DE8
    .word    0xE28D0024          @ 020F5DEC
    .word    0xE5CD103A          @ 020F5DF0
    .word    0xE58D6024          @ 020F5DF4
    .word    0xE58D5028          @ 020F5DF8
    .word    0xE1CD62BC          @ 020F5DFC
    .word    0xE5CD4030          @ 020F5E00
    .word    0xE5CD5032          @ 020F5E04
    .word    0xE5CD9033          @ 020F5E08
    .word    0xE1CD63B4          @ 020F5E0C
    .word    0xE5CD6036          @ 020F5E10
    .word    0xE5CD5037          @ 020F5E14
    .word    0xE5CD8038          @ 020F5E18
    .word    0xEBFFE0EB          @ 020F5E1C
    .word    0xE3A000C8          @ 020F5E20
    .word    0xE58D0014          @ 020F5E24
    .word    0xE5CD401C          @ 020F5E28
    .word    0xE5CD4021          @ 020F5E2C
    .word    0xE3A04098          @ 020F5E30
    .word    0xE58D5010          @ 020F5E34
    .word    0xE58D600C          @ 020F5E38
    .word    0xE5CD901D          @ 020F5E3C
    .word    0xE5CD801E          @ 020F5E40
    .word    0xE5CD801F          @ 020F5E44
    .word    0xE58D4018          @ 020F5E48
    .word    0xE5CD9020          @ 020F5E4C
    .word    0xE28D000C          @ 020F5E50
    .word    0xEBFFDC54          @ 020F5E54
    .word    0xE2440099          @ 020F5E58
    .word    0xE58A903C          @ 020F5E5C
    .word    0xE58A9040          @ 020F5E60
    .word    0xE58D0000          @ 020F5E64
    .word    0xE3A00007          @ 020F5E68
    .word    0xE98D0201          @ 020F5E6C
    .word    0xE1A00009          @ 020F5E70
    .word    0xE1A01006          @ 020F5E74
    .word    0xE1A02006          @ 020F5E78
    .word    0xE1A03009          @ 020F5E7C
    .word    0xEBFFDB6F          @ 020F5E80
    .word    0xE58A0044          @ 020F5E84
    .word    0xE1D021B2          @ 020F5E88
    .word    0xE1A01007          @ 020F5E8C
    .word    0xE3822003          @ 020F5E90
    .word    0xE1C021B2          @ 020F5E94
    .word    0xE59A001C          @ 020F5E98
    .word    0xEBFEBE72          @ 020F5E9C
loc_020F5EA0:
    asrs     r0, r0, #0x20            @ 020F5EA0 0010
    b        loc_020F61E6             @ 020F5EA2 a0e1
    .word    0xE59A0044          @ 020F5EA4
    .word    0xEBFFDC0C          @ 020F5EA8
    .word    0xE3A0400F          @ 020F5EAC
    .word    0xE59F1020          @ 020F5EB0
    .word    0xE1A02006          @ 020F5EB4
    .word    0xE1A00009          @ 020F5EB8
    .word    0xE1A03004          @ 020F5EBC
    .word    0xE58D9000          @ 020F5EC0
    .word    0xEBFFA7F8          @ 020F5EC4
    .word    0xE58A0048          @ 020F5EC8
    .word    0xE58A4050          @ 020F5ECC
    .word    0xE28DD060          @ 020F5ED0
    .word    0xE8BD87F0          @ 020F5ED4
    .word    0x02145234          @ 020F5ED8

@ ======================================================================
@ sub_020F5EDC  [arm]  addr=0x020F5EDC size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020ECE34, sub_020DFFD8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5EDC:
    .arm
    push     {r3, r4, r5, lr}         @ 020F5EDC 38402de9
    mov      r5, r0                   @ 020F5EE0 0050a0e1
    ldr      r0, [r5, #0x38]          @ 020F5EE4 380095e5
    mvn      r4, #0                   @ 020F5EE8 0040e0e3
    cmp      r0, r4                   @ 020F5EEC 040050e1
    beq      loc_020F5EFC             @ 020F5EF0 0100000a
    bl       obj_destroy              @ 020F5EF4 aa3bfeeb
    str      r4, [r5, #0x38]          @ 020F5EF8 384085e5
loc_020F5EFC:
    ldr      r0, [r5, #0x44]          @ 020F5EFC 440095e5
    bl       sub_020ECE34             @ 020F5F00 cbdbffeb
    mov      r4, #0                   @ 020F5F04 0040a0e3
    ldr      r0, [r5, #0x48]          @ 020F5F08 480095e5
    str      r4, [r5, #0x44]          @ 020F5F0C 444085e5
    bl       sub_020DFFD8             @ 020F5F10 30a8ffeb
    sub      r0, r4, #1               @ 020F5F14 010044e2
    str      r0, [r5, #0x48]          @ 020F5F18 480085e5
    pop      {r3, r4, r5, pc}         @ 020F5F1C 3880bde8

@ ======================================================================
@ sub_020F5F20  [arm]  addr=0x020F5F20 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2CCC, sub_020E2DB4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5F20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, lr} @ 020F5F20 f8412de9
    sub      sp, sp, #0x24            @ 020F5F24 24d04de2
    mov      r4, #0                   @ 020F5F28 0040a0e3
    mov      r1, #2                   @ 020F5F2C 0210a0e3
    mov      r5, r0                   @ 020F5F30 0050a0e1
    str      r1, [sp, #4]             @ 020F5F34 04108de5
    str      r4, [sp]                 @ 020F5F38 00408de5
    str      r4, [sp, #8]             @ 020F5F3C 08408de5
    strh     r4, [sp, #0xc]           @ 020F5F40 bc40cde1
    strh     r4, [sp, #0xe]           @ 020F5F44 be40cde1
    strh     r4, [sp, #0x10]          @ 020F5F48 b041cde1
    ldr      r7, [r5, #0x24]          @ 020F5F4C 247095e5
    mov      r0, #0xff                @ 020F5F50 ff00a0e3
    ldrsh    r3, [r7, #0xc]           @ 020F5F54 fc30d7e1
    orr      r2, r0, #0xe000          @ 020F5F58 0e2a80e3
    add      r1, sp, #0               @ 020F5F5C 00108de2
    strh     r3, [sp, #0x12]          @ 020F5F60 b231cde1
    ldrsh    r6, [r7, #0xa]           @ 020F5F64 fa60d7e1
    mov      r3, #5                   @ 020F5F68 0530a0e3
    mov      r0, #0x200               @ 020F5F6C 020ca0e3
    strh     r6, [sp, #0x14]          @ 020F5F70 b461cde1
    ldrsh    r6, [r7, #8]             @ 020F5F74 f860d7e1
    strh     r6, [sp, #0x16]          @ 020F5F78 b661cde1
    strb     r3, [sp, #0x20]          @ 020F5F7C 2030cde5
    str      r2, [sp, #0x1c]          @ 020F5F80 1c208de5
    bl       sub_020E2CCC             @ 020F5F84 50b3ffeb
    mov      r0, #1                   @ 020F5F88 0100a0e3
    bl       sub_020E2DB4             @ 020F5F8C 88b3ffeb
    mov      r6, r4                   @ 020F5F90 0460a0e1
    mov      r7, #1                   @ 020F5F94 0170a0e3

@ ======================================================================
@ sub_020F5F98  [arm]  addr=0x020F5F98 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: save_digimon_get, digimon_uid_valid, thunk_020F57E8, sub_020E3120, sub_020F5F98, sub_020AE148
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F5F98:
    .arm
    mov      r0, r4                   @ 020F5F98 0400a0e1
    bl       save_digimon_get         @ 020F5F9C b0dffeeb
    mov      r8, r0                   @ 020F5FA0 0080a0e1
    bl       digimon_uid_valid        @ 020F5FA4 b7dffeeb
    cmp      r0, #0                   @ 020F5FA8 000050e3
    beq      loc_020F5FD4             @ 020F5FAC 0800000a
    mov      r0, r8                   @ 020F5FB0 0800a0e1
    bl       thunk_020F57E8           @ 020F5FB4 0bfeffeb
    cmp      r0, #0                   @ 020F5FB8 000050e3
    movne    r0, r7                   @ 020F5FBC 0700a011
    moveq    r0, r6                   @ 020F5FC0 0600a001
    lsl      r2, r0, #0x10            @ 020F5FC4 0028a0e1
    asr      r2, r2, #0x10            @ 020F5FC8 4228a0e1
    ldm      r8, {r0, r1}             @ 020F5FCC 030098e8
    bl       sub_020E3120             @ 020F5FD0 52b4ffeb
loc_020F5FD4:
    add      r4, r4, #1               @ 020F5FD4 014084e2
    cmp      r4, #0x28                @ 020F5FD8 280054e3
    blt      sub_020F5F98             @ 020F5FDC edffffba
    bl       sub_020AE148             @ 020F5FE0 58e0feeb
    str      r0, [r5, #0x28]          @ 020F5FE4 280085e5
    add      sp, sp, #0x24            @ 020F5FE8 24d08de2
    pop      {r3, r4, r5, r6, r7, r8, pc} @ 020F5FEC f881bde8

@ ======================================================================
@ sub_020F5FF0  [arm]  addr=0x020F5FF0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5FF0:
    .arm
    push     {r3, lr}                 @ 020F5FF0 08402de9
    .thumb
loc_020F5FF4:
    cbz      r5, #0x20f6050           @ 020F5FF4 65b3
    .hword   0xEBFF              @ 020F5FF6
    .word    0xE3500000          @ 020F5FF8
    .word    0x08BD8008          @ 020F5FFC
    .word    0xEBFFB357          @ 020F6000
    .word    0xE8BD8008          @ 020F6004

@ ======================================================================
@ sub_020F6008  [arm]  addr=0x020F6008 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E2E8C, sub_020E2F1C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6008:
    .arm
    push     {r4, lr}                 @ 020F6008 10402de9
    mov      r4, r0                   @ 020F600C 0040a0e1
    cmp      r1, #0                   @ 020F6010 000051e3
    bne      loc_020F6038             @ 020F6014 0700001a
    mov      r0, #0                   @ 020F6018 0000a0e3
    str      r0, [r4]                 @ 020F601C 000084e5
    str      r0, [r4, #4]             @ 020F6020 040084e5
    strh     r0, [r4, #0xc]           @ 020F6024 bc00c4e1
    strh     r0, [r4, #8]             @ 020F6028 b800c4e1
    .thumb
loc_020F602C:
    lsls     r2, r7, #2               @ 020F602C ba00
    b        loc_020F63BA             @ 020F602E c4e1
    .word    0xE1C400BE          @ 020F6030
    .word    0xE8BD8010          @ 020F6034
    .arm
loc_020F6038:
    bl       sub_020E2E8C             @ 020F6038 93b3ffeb
    stm      r4, {r0, r1}             @ 020F603C 030084e8
    add      r0, r4, #0xe             @ 020F6040 0e0084e2
    add      r1, r4, #0xc             @ 020F6044 0c1084e2
    add      r2, r4, #0xa             @ 020F6048 0a2084e2
    add      r3, r4, #8               @ 020F604C 083084e2
    bl       sub_020E2F1C             @ 020F6050 b1b3ffeb
    pop      {r4, pc}                 @ 020F6054 1080bde8

@ ======================================================================
@ sub_020F6058  [arm]  addr=0x020F6058 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020F6058:
    .arm
    ldr      r2, [pc, #8]             @ 020F6058 08209fe5 | ptr 0x021452A4
    mov      r1, #0xa                 @ 020F605C 0a10a0e3
    mla      r0, r1, r0, r2           @ 020F6060 912020e0
    .thumb
loc_020F6064:
    vrhadd.u16 d14, d14, d31            @ 020F6064 1eff2fe1
    strh     r4, [r4, r2]             @ 020F6068 a452
    lsls     r4, r2, #8               @ 020F606A 1402

@ ======================================================================
@ thunk_020F606C  [thumb]  addr=0x020F606C size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020F606C:
    .thumb
    asrs     r4, r0, #0x20            @ 020F606C 0410
    b        loc_020F5BB0             @ 020F606E 9fe5
    .word    0xE0810200          @ 020F6070
    .word    0xE12FFF1E          @ 020F6074
    .word    0x021452EC          @ 020F6078

@ ======================================================================
@ sub_020F607C  [arm]  addr=0x020F607C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020F607C:
    .arm
    ldr      r1, [pc, #8]             @ 020F607C 08109fe5 | ptr 0x02145262
    lsl      r0, r0, #1               @ 020F6080 8000a0e1
    ldrsh    r0, [r1, r0]             @ 020F6084 f00091e1
    bx       lr                       @ 020F6088 1eff2fe1
    .word    0x02145262          @ 020F608C

@ ======================================================================
@ thunk_020F6090  [arm]  addr=0x020F6090 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F6090:
    .arm
    ldr      r1, [pc, #4]             @ 020F6090 04109fe5 | ptr 0x02145252
    add      r0, r1, r0, lsl #4       @ 020F6094 000281e0
    bx       lr                       @ 020F6098 1eff2fe1
    .word    0x02145252          @ 020F609C

@ ======================================================================
@ sub_020F60A0  [arm]  addr=0x020F60A0 size=0x14  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020F60A0:
    .arm
    ldr      r2, [pc, #8]             @ 020F60A0 08209fe5 | ptr 0x02145244
    mov      r1, #0xe                 @ 020F60A4 0e10a0e3
    mla      r0, r1, r0, r2           @ 020F60A8 912020e0
    bx       lr                       @ 020F60AC 1eff2fe1
    .word    0x02145244          @ 020F60B0

@ ======================================================================
@ thunk_020F60B4  [arm]  addr=0x020F60B4 size=0x10  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F60B4:
    .arm
    ldr      r1, [pc, #4]             @ 020F60B4 04109fe5 | ptr 0x02145282
    add      r0, r1, r0, lsl #1       @ 020F60B8 800081e0
    bx       lr                       @ 020F60BC 1eff2fe1
    .word    0x02145282          @ 020F60C0

@ ======================================================================
@ sub_020F60C4  [arm]  addr=0x020F60C4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F60C4:
    .arm
    push     {r3, lr}                 @ 020F60C4 08402de9
    ldr      r0, [pc, #0x14]          @ 020F60C8 14009fe5
    ldr      r0, [r0]                 @ 020F60CC 000090e5
    cmp      r0, #0                   @ 020F60D0 000050e3
    moveq    r0, #0                   @ 020F60D4 0000a003
    popeq    {r3, pc}                 @ 020F60D8 0880bd08
    bl       task_find_by_id          @ 020F60DC 1e0cfeeb
    pop      {r3, pc}                 @ 020F60E0 0880bde8

@ ======================================================================
@ sub_020F60E4  [thumb]  addr=0x020F60E4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F60E4:
    .thumb
    push     {r2, r3, r7, lr}         @ 020F60E4 8cb5
    lsls     r3, r4, #8               @ 020F60E6 2302

@ ======================================================================
@ sub_020F60E8  [thumb]  addr=0x020F60E8 size=0x340  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F60E8:
    .thumb
    rors     r0, r7                   @ 020F60E8 f841
    .hword   0xE92D              @ 020F60EA
    .word    0xE24DD024          @ 020F60EC
    .word    0xE1A08000          @ 020F60F0
    .word    0xE1A05001          @ 020F60F4
    .word    0xE1A07002          @ 020F60F8
    .word    0xE59F031C          @ 020F60FC
    .word    0xE59F131C          @ 020F6100
    .word    0xE3A02C02          @ 020F6104
    .word    0xE1A06003          @ 020F6108
    .word    0xEBFE0BCB          @ 020F610C
    .word    0xE1A04000          @ 020F6110
    .word    0xE5941014          @ 020F6114
    .word    0xE59F0308          @ 020F6118
    .word    0xE5801000          @ 020F611C
    .word    0xE584801C          @ 020F6120
    .word    0xE5845020          @ 020F6124
    .word    0xEBFEBE26          @ 020F6128
    .word    0xE5840024          @ 020F612C
    .word    0xE5DD2040          @ 020F6130
    .word    0xE5DD1044          @ 020F6134
    .word    0xE5DD0048          @ 020F6138
    .word    0xE5C42028          @ 020F613C
    .word    0xE5C41029          @ 020F6140
    .word    0xE5C4002A          @ 020F6144
    .word    0xE5DD104C          @ 020F6148
    .word    0xE5DD0050          @ 020F614C
    .word    0xE3A05000          @ 020F6150
    .word    0xE5C4102B          @ 020F6154
    .word    0xE5C4002C          @ 020F6158
    .word    0xE5845030          @ 020F615C
    .word    0xE5845034          @ 020F6160
    .word    0xE5845038          @ 020F6164
    .word    0xE1A00007          @ 020F6168
    .hword   0x73BC              @ 020F616C
loc_020F616E:
    b        loc_020F64FA             @ 020F616E c4e1
    .word    0xEBFED998          @ 020F6170
    .word    0xE5840040          @ 020F6174
    .word    0xE1A00006          @ 020F6178
    .word    0xE1C464B4          @ 020F617C
    .word    0xEBFED994          @ 020F6180
    .word    0xE5840048          @ 020F6184
    .word    0xE2450001          @ 020F6188
    .word    0xE584004C          @ 020F618C
    .word    0xE1A03005          @ 020F6190
    .word    0xE0841105          @ 020F6194
    .word    0xE0840185          @ 020F6198
    .word    0xE5813050          @ 020F619C
    .word    0xE580305C          @ 020F61A0
    .word    0xE2855001          @ 020F61A4
    .word    0xE5803060          @ 020F61A8
loc_020F61AC:
    movs     r3, r0                   @ 020F61AC 0300
    b        loc_020F685C             @ 020F61AE 55e3
    .word    0xBAFFFFF7          @ 020F61B0
    .word    0xE5843074          @ 020F61B4
    .word    0xE584307C          @ 020F61B8
    .word    0xE5843078          @ 020F61BC
    .word    0xE5940024          @ 020F61C0
loc_020F61C4:
    asrs     r1, r0, #0x20            @ 020F61C4 0110
loc_020F61C6:
    b        loc_020F690A             @ 020F61C6 a0e3
    .word    0xE3A02009          @ 020F61C8
    .word    0xEBFEBD21          @ 020F61CC
    .word    0xE59F0254          @ 020F61D0
    .word    0xE3A01041          @ 020F61D4
    .word    0xE5900000          @ 020F61D8
    .word    0xE3A02004          @ 020F61DC
    .word    0xEBFCC939          @ 020F61E0
    .hword   0x5000              @ 020F61E4
loc_020F61E6:
    b        loc_020F654A             @ 020F61E6 b0e1
    .word    0x0A000000          @ 020F61E8
    .word    0xEBFE0FC9          @ 020F61EC
    .word    0xE3A06000          @ 020F61F0
    .word    0xE5C56000          @ 020F61F4
    .word    0xE594201C          @ 020F61F8
    .word    0xE3A01004          @ 020F61FC
    .word    0xE3A00006          @ 020F6200
    .word    0xE58D2000          @ 020F6204
    .word    0xE58D6004          @ 020F6208
    .word    0xE58D1008          @ 020F620C
    .word    0xE58D6010          @ 020F6210
    .word    0xE58D6014          @ 020F6214
    .word    0xE58D000C          @ 020F6218
    .word    0xE5D4002C          @ 020F621C
    .word    0xE2412F41          @ 020F6220
    .word    0xE3A07001          @ 020F6224
    .word    0xE58D0018          @ 020F6228
    .word    0xE5D4302B          @ 020F622C
    .word    0xE3A010AC          @ 020F6230
    .word    0xE28D0000          @ 020F6234
    .word    0xE58D301C          @ 020F6238
    .word    0xE5D43029          @ 020F623C
    .word    0xE58D3020          @ 020F6240
    .word    0xE58D7004          @ 020F6244
    .word    0xE58D2010          @ 020F6248
    .word    0xE58D1014          @ 020F624C
    .word    0xEBFE5D4A          @ 020F6250
    .word    0xE5840050          @ 020F6254
    .word    0xE59D0010          @ 020F6258
    .word    0xE59D1014          @ 020F625C
    .word    0xE1A00600          @ 020F6260
    .word    0xE584005C          @ 020F6264
    .word    0xE1A00601          @ 020F6268
    .word    0xE5840060          @ 020F626C
    .word    0xE5940040          @ 020F6270
    .word    0xE5900004          @ 020F6274
    .word    0xE1D000FE          @ 020F6278
    .word    0xEB00407C          @ 020F627C
    .word    0xE1A01000          @ 020F6280
    .word    0xE1A00006          @ 020F6284
    .word    0xEBFEBBAB          @ 020F6288
    .word    0xE5940024          @ 020F628C
    .word    0xE3A01003          @ 020F6290
    .word    0xEBFEBD74          @ 020F6294
    .word    0xE3A06020          @ 020F6298
    .word    0xE1A01005          @ 020F629C
    .word    0xE1A02006          @ 020F62A0
    .word    0xEBFEB9A5          @ 020F62A4
    .word    0xE5941048          @ 020F62A8
    .word    0xE5940040          @ 020F62AC
    .word    0xE5911000          @ 020F62B0
    .word    0xE5900000          @ 020F62B4
    .word    0xE1D110D2          @ 020F62B8
loc_020F62BC:
    lsls     r2, r2, #3               @ 020F62BC d200
    b        loc_020F6662             @ 020F62BE d0e1
    .word    0xE1510000          @ 020F62C0
    .word    0xE5940024          @ 020F62C4
    .word    0xBA000001          @ 020F62C8
    .word    0xE1A01007          @ 020F62CC
    .word    0xEA000000          @ 020F62D0
    .word    0xE3A01002          @ 020F62D4
    .word    0xEBFEBD63          @ 020F62D8
    .word    0xE1A01005          @ 020F62DC
    .word    0xE1A02006          @ 020F62E0
    .word    0xEBFEB995          @ 020F62E4
    .word    0xE5940050          @ 020F62E8
    .word    0xE1A01005          @ 020F62EC
    .word    0xEBFE5D96          @ 020F62F0
    .word    0xE3A08000          @ 020F62F4
    .word    0xE28D7000          @ 020F62F8
    .word    0xE2481C01          @ 020F62FC
    .word    0xE1A00007          @ 020F6300
    .word    0xE58D8004          @ 020F6304
    .word    0xE58D1010          @ 020F6308
    .word    0xE58D8014          @ 020F630C
    .word    0xEBFE5D1A          @ 020F6310
    .word    0xE5840054          @ 020F6314
    .word    0xE59D0010          @ 020F6318
    .word    0xE59D1014          @ 020F631C
    .word    0xE1A00600          @ 020F6320
    .word    0xE5840064          @ 020F6324
    .word    0xE1A00601          @ 020F6328
    .word    0xE5840068          @ 020F632C
    .word    0xE5940048          @ 020F6330
    .word    0xE5900000          @ 020F6334
    .word    0xE1D000D2          @ 020F6338
    .word    0xE2800012          @ 020F633C
    .word    0xE2800C0A          @ 020F6340
    .word    0xEB00404A          @ 020F6344
loc_020F6348:
    asrs     r0, r0, #0x20            @ 020F6348 0010
    b        loc_020F668E             @ 020F634A a0e1
    .word    0xE1A00008          @ 020F634C
    .word    0xEBFEBB79          @ 020F6350
    .word    0xE5940024          @ 020F6354
    .word    0xE3A01003          @ 020F6358
    .word    0xEBFEBD42          @ 020F635C
    .word    0xE3A06020          @ 020F6360
    .word    0xE1A01005          @ 020F6364
    .word    0xE1A02006          @ 020F6368
    .word    0xEBFEB973          @ 020F636C
loc_020F6370:
    lsls     r4, r2, #1               @ 020F6370 5400
    b        loc_020F5E9E             @ 020F6372 94e5
    .word    0xE1A01005          @ 020F6374
    .word    0xEBFE5D74          @ 020F6378
    .word    0xE3A01001          @ 020F637C
loc_020F6380:
    asrs     r4, r0, #0x20            @ 020F6380 0410
    b        loc_020F5EA0             @ 020F6382 8de5
    .word    0xE3A01C01          @ 020F6384
    .word    0xE58D1010          @ 020F6388
    .word    0xE3A010AC          @ 020F638C
    .word    0xE1A00007          @ 020F6390
    .word    0xE58D1014          @ 020F6394
    .word    0xEBFE5CF8          @ 020F6398
    .word    0xE5840058          @ 020F639C
    .word    0xE59D0010          @ 020F63A0
    .word    0xE59D1014          @ 020F63A4
    .word    0xE1A00600          @ 020F63A8
    .word    0xE1A01601          @ 020F63AC
    .word    0xE584006C          @ 020F63B0
    .word    0xE5841070          @ 020F63B4
    .hword   0x0048              @ 020F63B8
loc_020F63BA:
    b        loc_020F5EE6             @ 020F63BA 94e5
    .word    0xE5900004          @ 020F63BC
    .word    0xE1D000FE          @ 020F63C0
    .word    0xEB00402A          @ 020F63C4
    .word    0xE1A01000          @ 020F63C8
    .word    0xE1A00008          @ 020F63CC
    .word    0xEBFEBB59          @ 020F63D0
    .word    0xE5940024          @ 020F63D4
    .word    0xE3A01005          @ 020F63D8
    .word    0xEBFEBD22          @ 020F63DC
    .word    0xE1A02006          @ 020F63E0
    .word    0xE1A01005          @ 020F63E4
    .word    0xEBFEB954          @ 020F63E8
    .word    0xE5940058          @ 020F63EC
    .word    0xE1A01005          @ 020F63F0
    .word    0xEBFE5D55          @ 020F63F4
    .word    0xE3550000          @ 020F63F8
    .word    0x0A000000          @ 020F63FC
    .word    0xEBFE0F4A          @ 020F6400
    .word    0xE59F0020          @ 020F6404
    .word    0xE1A01005          @ 020F6408
    .word    0xE5900000          @ 020F640C
    .word    0xEBFCC8B9          @ 020F6410
    .word    0xE3A00001          @ 020F6414
    .word    0xE28DD024          @ 020F6418
    .word    0xE8BD81F8          @ 020F641C
    .word    0x020F6430          @ 020F6420 | func pointer -> thunk_020F6430
    .word    0x020F6A80          @ 020F6424 | func pointer -> sub_020F6A80

@ ======================================================================
@ sub_020F6428  [thumb]  addr=0x020F6428 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6428:
    .thumb
    push     {r2, r3, r7, lr}         @ 020F6428 8cb5
    lsls     r3, r4, #8               @ 020F642A 2302
    adds     r6, #0x14                @ 020F642C 1436
    lsls     r7, r2, #8               @ 020F642E 1702

@ ======================================================================
@ thunk_020F6430  [thumb]  addr=0x020F6430 size=0xEE  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F6430:
    .thumb
    rors     r0, r7                   @ 020F6430 f841
    .hword   0xE92D              @ 020F6432
    .word    0xE24DD07C          @ 020F6434
    .word    0xE3A06001          @ 020F6438
    .word    0xE3A0403C          @ 020F643C
    .word    0xE3A05000          @ 020F6440
    .word    0xEBFE0B3D          @ 020F6444
    .word    0xE1A07000          @ 020F6448
    .word    0xE5970030          @ 020F644C
    .word    0xE3500012          @ 020F6450
    .word    0x908FF100          @ 020F6454
    .word    0xEA000173          @ 020F6458
    .word    0xEA000011          @ 020F645C
    .word    0xEA00001F          @ 020F6460
    .word    0xEA000053          @ 020F6464
    .word    0xEA00005A          @ 020F6468
    .word    0xEA000062          @ 020F646C
    .word    0xEA00006B          @ 020F6470
    .word    0xEA000072          @ 020F6474
    .word    0xEA000084          @ 020F6478
    .word    0xEA0000A4          @ 020F647C
    .word    0xEA0000B2          @ 020F6480
    .word    0xEA0000F0          @ 020F6484
    .word    0xEA000105          @ 020F6488
    .word    0xEA00010D          @ 020F648C
    .word    0xEA00011E          @ 020F6490
    .word    0xEA000125          @ 020F6494
    .word    0xEA000128          @ 020F6498
    .word    0xEA000140          @ 020F649C
    .word    0xEA000145          @ 020F64A0
    .word    0xEA000149          @ 020F64A4
    .word    0xE597101C          @ 020F64A8
    .word    0xE28D0064          @ 020F64AC
    .word    0xE58D1064          @ 020F64B0
    .word    0xE5971020          @ 020F64B4
    .word    0xE58D1068          @ 020F64B8
    .word    0xE5D72028          @ 020F64BC
    .word    0xE3A0101E          @ 020F64C0
    .word    0xE58D206C          @ 020F64C4
    .word    0xE58D5070          @ 020F64C8
    .word    0xE58D5074          @ 020F64CC
    .word    0xE58D1078          @ 020F64D0
    .word    0xEBFE4BAC          @ 020F64D4
    .word    0xE5874038          @ 020F64D8
    .word    0xE5876030          @ 020F64DC
    .word    0xEA000151          @ 020F64E0
    .word    0xE5970038          @ 020F64E4
    .word    0xE2400001          @ 020F64E8
    .word    0xE5870038          @ 020F64EC
    .word    0xE3500000          @ 020F64F0
    .word    0xCA00014C          @ 020F64F4
    .hword   0x0040              @ 020F64F8
loc_020F64FA:
    b        loc_020F602C             @ 020F64FA 97e5
    .word    0xE3E04000          @ 020F64FC
    .word    0xE5900004          @ 020F6500
    .word    0xE28D1018          @ 020F6504
    .word    0xE3500000          @ 020F6508
    .word    0x11D040F6          @ 020F650C
    .word    0xE1D703FC          @ 020F6510
    .word    0xE28D2014          @ 020F6514
    .word    0xE3540000          @ 020F6518
    .hword   0x4548              @ 020F651C

@ ======================================================================
@ sub_020F651E  [thumb]  addr=0x020F651E size=0x258  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F651E:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020F651E 9fb5
    subs     r7, #0xb                 @ 020F6520 0b3f
    add.w    r0, r0, r8, lsr #4       @ 020F6522 00eb1810
    b        loc_020F6064             @ 020F6526 9de5
    .word    0xE59D0014          @ 020F6528
    .word    0xE2811080          @ 020F652C
    .word    0xE3A02061          @ 020F6530
    .word    0xE2800038          @ 020F6534
    .word    0xE58D2040          @ 020F6538
    .word    0xE58D1044          @ 020F653C
    .word    0xE58D0048          @ 020F6540
    .word    0xE5D7002B          @ 020F6544
    .hword   0x2040              @ 020F6548
loc_020F654A:
    b        loc_020F6A68             @ 020F654A 8de2
    .hword   0x1000              @ 020F654C
loc_020F654E:
    b        loc_020F6C92             @ 020F654E a0e3
    .word    0xE5CD0059          @ 020F6550
    .word    0xE5D7002C          @ 020F6554
    .word    0xE3A03000          @ 020F6558
    .word    0xE5CD0058          @ 020F655C
    .word    0xE597001C          @ 020F6560
    .word    0xE3500000          @ 020F6564
    .word    0xE58D2000          @ 020F6568
    .word    0xE5D7202A          @ 020F656C
    .word    0x13A01001          @ 020F6570
    .word    0xE1A00004          @ 020F6574
    .word    0xEBFE390B          @ 020F6578
    .word    0xE587004C          @ 020F657C
    .word    0xE59F14E8          @ 020F6580
    .word    0xE3A00A06          @ 020F6584
    .word    0xE58D1000          @ 020F6588
    .word    0xE58D0004          @ 020F658C
    .word    0xE5D7102A          @ 020F6590
    .word    0xE59F34D8          @ 020F6594
    .word    0xE3A00020          @ 020F6598
    .word    0xE1A01401          @ 020F659C
    .word    0xE2811C01          @ 020F65A0
    .word    0xE3A02C01          @ 020F65A4
    .word    0xEBFE521B          @ 020F65A8
    .word    0xE587007C          @ 020F65AC
    .word    0xE3A00002          @ 020F65B0
    .word    0xEA0000A2          @ 020F65B4
    .word    0xE597007C          @ 020F65B8
    .word    0xEBFE5262          @ 020F65BC
    .word    0xE3500000          @ 020F65C0
    .word    0x0587507C          @ 020F65C4
    .word    0x05874038          @ 020F65C8
    .word    0x03A00003          @ 020F65CC
    .word    0x05870030          @ 020F65D0
    .word    0xEA000114          @ 020F65D4
    .word    0xE5970038          @ 020F65D8
    .word    0xE2400001          @ 020F65DC
    .word    0xE5870038          @ 020F65E0
    .word    0xE3500000          @ 020F65E4
    .word    0xCA00010F          @ 020F65E8
    .word    0xE3A00006          @ 020F65EC
    .word    0xEBFE56F7          @ 020F65F0
    .word    0xE3A00004          @ 020F65F4
    .word    0xEA000091          @ 020F65F8
    .word    0xE1A01005          @ 020F65FC
    .word    0xE597005C          @ 020F6600
    .word    0xE2412901          @ 020F6604
    .word    0xEBFE0D76          @ 020F6608
    .word    0xE587005C          @ 020F660C
    .word    0xE3500000          @ 020F6610
    .word    0xA3A00078          @ 020F6614
    .word    0xA5870038          @ 020F6618
    .word    0xA3A00005          @ 020F661C
    .word    0xEA000018          @ 020F6620
    .word    0xE5970038          @ 020F6624
    .word    0xE2400001          @ 020F6628
    .word    0xE5870038          @ 020F662C
    .word    0xE3500000          @ 020F6630
    .word    0xD3A00A01          @ 020F6634
    .word    0xD5870074          @ 020F6638
    .word    0xD3A00006          @ 020F663C
    .word    0xEA0000D5          @ 020F6640
    .word    0xE5971074          @ 020F6644
    .word    0xE59F0428          @ 020F6648
    .word    0xE0823091          @ 020F664C
loc_020F6650:
    movs     r5, #0x91                @ 020F6650 9125
    b        loc_020F669A             @ 020F6652 22e0
    .word    0xE1A01FC1          @ 020F6654
    .word    0xE0222091          @ 020F6658
    .word    0xE2933B02          @ 020F665C
    .hword   0x0005              @ 020F6660
loc_020F6662:
    b        loc_020F67AA             @ 020F6662 a2e0
    .word    0xE1A01623          @ 020F6664
    .word    0xE1811A00          @ 020F6668
    .word    0xE5871074          @ 020F666C
    .word    0xE597005C          @ 020F6670
loc_020F6674:
    movs     r1, r0                   @ 020F6674 0100
    b        loc_020F677A             @ 020F6676 80e0
    .word    0xE587005C          @ 020F6678
    .word    0xE3500601          @ 020F667C
    .word    0xA5874038          @ 020F6680
    .word    0xA3A00007          @ 020F6684
    .word    0xA5870030          @ 020F6688
    .hword   0x00E6              @ 020F668C
loc_020F668E:
    and.w    r0, r0, r8, rrx          @ 020F668E 00ea3800
    b        loc_020F61C4             @ 020F6692 97e5
    .word    0xE2400001          @ 020F6694
    .hword   0x0038              @ 020F6698
loc_020F669A:
    b        loc_020F61AC             @ 020F669A 87e5
    .word    0xE3500000          @ 020F669C
    .word    0xCA0000E1          @ 020F66A0
    .word    0xE59F53D0          @ 020F66A4
    .word    0xE3A08C01          @ 020F66A8
    .word    0xE58D5000          @ 020F66AC
    .word    0xE3A04A06          @ 020F66B0
    .word    0xE98D0050          @ 020F66B4
    .word    0xE5D70028          @ 020F66B8
    .word    0xE2666902          @ 020F66BC
    .word    0xE1A02008          @ 020F66C0
    .word    0xE1A00400          @ 020F66C4
    .word    0xE2800C01          @ 020F66C8
    .word    0xE1A00800          @ 020F66CC
    .word    0xE1A01820          @ 020F66D0
    .word    0xE1A03006          @ 020F66D4
    .word    0xE3A000C4          @ 020F66D8
    .word    0xEBFE51F7          @ 020F66DC
    .word    0xE5870078          @ 020F66E0
    .word    0xE58D5000          @ 020F66E4
    .word    0xE58D4004          @ 020F66E8
    .word    0xE5D7002A          @ 020F66EC
    .word    0xE1A02008          @ 020F66F0
    .word    0xE1A03006          @ 020F66F4
    .word    0xE1A00400          @ 020F66F8
    .word    0xE2801C01          @ 020F66FC
    .word    0xE3A00000          @ 020F6700
    .word    0xEBFE51C4          @ 020F6704
    .word    0xE587007C          @ 020F6708
    .word    0xE3A00008          @ 020F670C
    .word    0xEA00004B          @ 020F6710
    .word    0xE597007C          @ 020F6714
    .word    0xEBFE520B          @ 020F6718
    .word    0xE3500000          @ 020F671C
    .word    0x1A0000C1          @ 020F6720
    .word    0xE5970078          @ 020F6724
    .word    0xEBFE521A          @ 020F6728
    .word    0xE3500000          @ 020F672C
    .word    0x0A0000BD          @ 020F6730
    .word    0xE587507C          @ 020F6734
    .word    0xE597004C          @ 020F6738
    .word    0xEBFE3998          @ 020F673C
    .word    0xE2450001          @ 020F6740
    .word    0xE587004C          @ 020F6744
    .word    0xE3A00009          @ 020F6748
    .word    0xEA00003C          @ 020F674C
    .word    0xE5970048          @ 020F6750
    .word    0xE3E04000          @ 020F6754
    .word    0xE5900004          @ 020F6758
    .word    0xE28D1010          @ 020F675C
    .word    0xE3500000          @ 020F6760
    .word    0x11D040F6          @ 020F6764
    .word    0xE1D704F4          @ 020F6768
    .word    0xE28D200C          @ 020F676C
    .word    0xE3540000          @ 020F6770
    .hword   0x42F0              @ 020F6774

@ ======================================================================
@ sub_020F6776  [thumb]  addr=0x020F6776 size=0xD8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6776:
    .thumb
    push     {r0, r1, r2, r3, r4, r7, lr} @ 020F6776 9fb5
    subs     r6, #0x75                @ 020F6778 753e
loc_020F677A:
    add.w    r0, r0, r0, lsr #4       @ 020F677A 00eb1010
    b        loc_020F62BC             @ 020F677E 9de5
    .word    0xE59D000C          @ 020F6780
    .word    0xE2811080          @ 020F6784
    .word    0xE3A02061          @ 020F6788
    .word    0xE2800038          @ 020F678C
    .word    0xE58D1020          @ 020F6790
    .word    0xE58D201C          @ 020F6794
    .word    0xE58D0024          @ 020F6798
    .word    0xE5D7002B          @ 020F679C
    .word    0xE3A01000          @ 020F67A0
    .word    0xE1A03005          @ 020F67A4
    .hword   0x0035              @ 020F67A8
loc_020F67AA:
    b        loc_020F6348             @ 020F67AA cde5
    .word    0xE5D7002C          @ 020F67AC
    .word    0xE5CD0034          @ 020F67B0
    .word    0xE597001C          @ 020F67B4
    .word    0xE3500000          @ 020F67B8
    .word    0xE28D001C          @ 020F67BC
    .word    0xE58D0000          @ 020F67C0
    .word    0xE5D7202A          @ 020F67C4
    .word    0x13A01001          @ 020F67C8
    .word    0xE1A00004          @ 020F67CC
    .word    0xEBFE3875          @ 020F67D0
    .word    0xE587004C          @ 020F67D4
    .word    0xE59F1290          @ 020F67D8
    .word    0xE3A00A06          @ 020F67DC
    .word    0xE58D1000          @ 020F67E0
    .word    0xE58D0004          @ 020F67E4
    .word    0xE5D7102A          @ 020F67E8
    .word    0xE59F3280          @ 020F67EC
    .word    0xE3A00020          @ 020F67F0
    .word    0xE1A01401          @ 020F67F4
    .word    0xE2811C01          @ 020F67F8
    .word    0xE3A02C01          @ 020F67FC
    .word    0xEBFE5185          @ 020F6800
    .word    0xE3A01001          @ 020F6804
    .word    0xE587007C          @ 020F6808
    .word    0xEBFE51D4          @ 020F680C
    .word    0xE3A0401E          @ 020F6810
    .word    0xE1A00005          @ 020F6814
    .word    0xE1A01004          @ 020F6818
    .word    0xEBFE4B1D          @ 020F681C
    .word    0xE1A00004          @ 020F6820
    .word    0xE3A0103C          @ 020F6824
    .word    0xEBFE4B00          @ 020F6828
    .word    0xE5970078          @ 020F682C
    .word    0xE1A01005          @ 020F6830
    .word    0xEBFE51CA          @ 020F6834
    .word    0xE3A00096          @ 020F6838
    .word    0xE5870038          @ 020F683C
    .word    0xE3A0000A          @ 020F6840
    .word    0xE5870030          @ 020F6844
    .word    0xEA000077          @ 020F6848
    .hword   0x0038              @ 020F684C

@ ======================================================================
@ sub_020F684E  [thumb]  addr=0x020F684E size=0x232  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F684E
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F684E:
    .thumb
    b        loc_020F6380             @ 020F684E 97e5
    .word    0xE3500000          @ 020F6850
    .word    0xDA000005          @ 020F6854
    .word    0xE2500001          @ 020F6858
loc_020F685C:
    movs     r0, r7                   @ 020F685C 3800
    b        loc_020F6370             @ 020F685E 87e5
    .word    0x1A000002          @ 020F6860
    .word    0xE597007C          @ 020F6864
    .word    0xE1A01005          @ 020F6868
    .word    0xEBFE51BC          @ 020F686C
    .word    0xE5970078          @ 020F6870
    .word    0xEBFE51B4          @ 020F6874
    .word    0xE3500000          @ 020F6878
    .word    0x1A00006A          @ 020F687C
    .word    0xE597007C          @ 020F6880
    .word    0xEBFE51B0          @ 020F6884
    .word    0xE3500000          @ 020F6888
    .word    0x1A000066          @ 020F688C
    .word    0xE5875078          @ 020F6890
    .word    0xE587507C          @ 020F6894
    .word    0xE5874038          @ 020F6898
    .word    0xE3A0000B          @ 020F689C
    .word    0xEAFFFFE7          @ 020F68A0
    .word    0xE5970038          @ 020F68A4
    .word    0xE2400001          @ 020F68A8
    .word    0xE5870038          @ 020F68AC
    .word    0xE3500000          @ 020F68B0
    .word    0xCA00005C          @ 020F68B4
    .word    0xE3A00006          @ 020F68B8
    .word    0xEBFE5644          @ 020F68BC
    .word    0xE3A0000C          @ 020F68C0
    .word    0xEAFFFFDE          @ 020F68C4
    .word    0xE2454901          @ 020F68C8
    .word    0xE5970064          @ 020F68CC
    .word    0xE1A01005          @ 020F68D0
    .word    0xE1A02004          @ 020F68D4
    .word    0xEBFE0CC2          @ 020F68D8
    .word    0xE5870064          @ 020F68DC
    .word    0xE597006C          @ 020F68E0
    .word    0xE1A01005          @ 020F68E4
    .word    0xE1A02004          @ 020F68E8
    .word    0xEBFE0CBD          @ 020F68EC
    .word    0xE587006C          @ 020F68F0
    .word    0xE5970064          @ 020F68F4
    .word    0xE3500000          @ 020F68F8
    .word    0xBA00004A          @ 020F68FC
    .word    0xE597006C          @ 020F6900
    .word    0xE3500000          @ 020F6904
    .hword   0x000D              @ 020F6908
loc_020F690A:
    blo      sub_020F684E             @ 020F690A a0d3
    movs     r2, r4                   @ 020F690C 2200
    and.w    lr, r0, sl, asr #2       @ 020F690E 00eaaa0e
    .hword   0xEBFE              @ 020F6912
    .word    0xE3100001          @ 020F6914
    .word    0x1A000002          @ 020F6918
    .word    0xEBFE1293          @ 020F691C
    .word    0xE3500000          @ 020F6920
    .word    0x0A000040          @ 020F6924
    .word    0xE3A0000E          @ 020F6928
    .word    0xEAFFFFC4          @ 020F692C
    .word    0xE3A00A01          @ 020F6930
    .word    0xE5870074          @ 020F6934
    .word    0xE3A0000F          @ 020F6938
    .word    0xEAFFFFC0          @ 020F693C
    .word    0xE5971074          @ 020F6940
    .word    0xE59F012C          @ 020F6944
    .word    0xE0823091          @ 020F6948
    .word    0xE0222591          @ 020F694C
    .word    0xE1A01FC1          @ 020F6950
    .word    0xE0222091          @ 020F6954
    .word    0xE2933B02          @ 020F6958
    .word    0xE0A20005          @ 020F695C
    .word    0xE1A02623          @ 020F6960
    .word    0xE1822A00          @ 020F6964
    .word    0xE5872074          @ 020F6968
    .word    0xE5970064          @ 020F696C
    .word    0xE0801002          @ 020F6970
    .word    0xE5871064          @ 020F6974
    .word    0xE597006C          @ 020F6978
    .word    0xE3510601          @ 020F697C
    .word    0xE0400002          @ 020F6980
    .word    0xE587006C          @ 020F6984
    .word    0xBA000027          @ 020F6988
    .word    0xE597106C          @ 020F698C
    .word    0xE2450601          @ 020F6990
    .word    0xE1510000          @ 020F6994
    .word    0xD3A00010          @ 020F6998
    .word    0xD5870030          @ 020F699C
    .word    0xEA000021          @ 020F69A0
    .word    0xE5970034          @ 020F69A4
    .word    0xE3100001          @ 020F69A8
    .word    0x0A00001E          @ 020F69AC
    .word    0xEBFE4A90          @ 020F69B0
    .word    0xE3A00011          @ 020F69B4
    .word    0xEAFFFFA1          @ 020F69B8
    .word    0xEBFE4A94          @ 020F69BC
    .word    0xE3500000          @ 020F69C0
    .word    0x13A00012          @ 020F69C4
    .word    0x15870030          @ 020F69C8
    .word    0xEA000016          @ 020F69CC
    .word    0xE597004C          @ 020F69D0
    .word    0xE3E04000          @ 020F69D4
    .word    0xE1500004          @ 020F69D8
    .word    0x0A000001          @ 020F69DC
    .word    0xEBFE38EF          @ 020F69E0
    .word    0xE587404C          @ 020F69E4
    .word    0xE5970050          @ 020F69E8
    .word    0xE3500000          @ 020F69EC
    .word    0x0A000001          @ 020F69F0
    .word    0xEBFE5B76          @ 020F69F4
    .word    0xE5875050          @ 020F69F8
    .word    0xE5970054          @ 020F69FC
    .word    0xE3500000          @ 020F6A00
    .word    0x0A000001          @ 020F6A04
    .word    0xEBFE5B71          @ 020F6A08
    .word    0xE5875054          @ 020F6A0C
    .word    0xE5970058          @ 020F6A10
    .word    0xE3500000          @ 020F6A14
    .word    0x0A000001          @ 020F6A18
    .word    0xEBFE5B6C          @ 020F6A1C
    .word    0xE5875058          @ 020F6A20
    .word    0xE1A00007          @ 020F6A24
    .word    0xEBFE09BA          @ 020F6A28
    .word    0xE3A04000          @ 020F6A2C
    .word    0xE0870104          @ 020F6A30
    .word    0xE5900050          @ 020F6A34
    .word    0xE3500000          @ 020F6A38
    .word    0x0A000005          @ 020F6A3C
    .word    0xE0872184          @ 020F6A40
    .word    0xE592105C          @ 020F6A44
    .word    0xE5922060          @ 020F6A48
    .word    0xE1A01641          @ 020F6A4C
    .word    0xE1A02642          @ 020F6A50
    .word    0xEBFE5B6E          @ 020F6A54
    .word    0xE2844001          @ 020F6A58
    .word    0xE3540003          @ 020F6A5C
    .word    0xBAFFFFF2          @ 020F6A60
    .word    0xE28DD07C          @ 020F6A64
loc_020F6A68:
    strh     r0, [r7, #0xe]           @ 020F6A68 f881
    pop.w    {r0, sl}                 @ 020F6A6A bde80104
    movs     r0, r0                   @ 020F6A6E 0000
    lsrs     r2, r0, #1               @ 020F6A70 4208
    movs     r0, r0                   @ 020F6A72 0000
    ldrb     r7, [r7, #0x1f]          @ 020F6A74 ff7f
    movs     r0, r0                   @ 020F6A76 0000
    asrs     r3, r6, #0xc             @ 020F6A78 3313
    movs     r0, r0                   @ 020F6A7A 0000
    lsls     r1, r4, #0x10            @ 020F6A7C 2104
    movs     r0, r0                   @ 020F6A7E 0000

@ ======================================================================
@ sub_020F6A80  [thumb]  addr=0x020F6A80 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6A80:
    .thumb
    ands     r0, r1                   @ 020F6A80 0840
    push.w   {r0, r2, r3, r5, r7, r8, fp} @ 020F6A82 2de9ad09
    .hword   0xEBFE              @ 020F6A86
    .word    0xE5900024          @ 020F6A88
    .word    0xEBFEBB61          @ 020F6A8C
    .word    0xE59F0008          @ 020F6A90
    .word    0xE3A01000          @ 020F6A94
    .word    0xE5801000          @ 020F6A98
    .word    0xE8BD8008          @ 020F6A9C

@ ======================================================================
@ sub_020F6AA0  [thumb]  addr=0x020F6AA0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6AA0:
    .thumb
    push     {r2, r3, r7, lr}         @ 020F6AA0 8cb5
    lsls     r3, r4, #8               @ 020F6AA2 2302

@ ======================================================================
@ sub_020F6AA4  [thumb]  addr=0x020F6AA4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6AA4:
    .thumb
    ands     r0, r1                   @ 020F6AA4 0840
    .hword   0xE92D              @ 020F6AA6
    .word    0xEBFFFD85          @ 020F6AA8
    .word    0xE3500000          @ 020F6AAC
    .word    0x03A00000          @ 020F6AB0
    .word    0x08BD8008          @ 020F6AB4
    .word    0xE5900030          @ 020F6AB8
    .word    0xE3500010          @ 020F6ABC
    .word    0x03A00001          @ 020F6AC0
    .word    0x13A00000          @ 020F6AC4
    .word    0xE8BD8008          @ 020F6AC8

@ ======================================================================
@ sub_020F6ACC  [arm]  addr=0x020F6ACC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F60C4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6ACC:
    .arm
    push     {r3, lr}                 @ 020F6ACC 08402de9
    bl       sub_020F60C4             @ 020F6AD0 7bfdffeb
    cmp      r0, #0                   @ 020F6AD4 000050e3
    ldrne    r1, [r0, #0x34]          @ 020F6AD8 34109015
    orrne    r1, r1, #1               @ 020F6ADC 01108113
    strne    r1, [r0, #0x34]          @ 020F6AE0 34108015
    mov      r0, #1                   @ 020F6AE4 0100a0e3
    pop      {r3, pc}                 @ 020F6AE8 0880bde8
    .word    0xE59F0010          @ 020F6AEC
    .word    0xE5900000          @ 020F6AF0
    .word    0xE3500000          @ 020F6AF4
    .word    0x03A00001          @ 020F6AF8
    .word    0x13A00000          @ 020F6AFC
    .word    0xE12FFF1E          @ 020F6B00

@ ======================================================================
@ sub_020F6B04  [thumb]  addr=0x020F6B04 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6B04:
    .thumb
    push     {r2, r3, r7, lr}         @ 020F6B04 8cb5
    lsls     r3, r4, #8               @ 020F6B06 2302

@ ======================================================================
@ thunk_020F6B08  [thumb]  addr=0x020F6B08 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F6B08:
    .thumb
    ands     r0, r1                   @ 020F6B08 0840
    push.w   {r2, r4}                 @ 020F6B0A 2de91400
    b        loc_020F6650             @ 020F6B0E 9fe5
    .word    0xE5900000          @ 020F6B10
    .word    0xE3500000          @ 020F6B14
    .word    0x03A00000          @ 020F6B18
    .word    0x08BD8008          @ 020F6B1C
    .word    0xEBFE098D          @ 020F6B20
    .word    0xE8BD8008          @ 020F6B24

@ ======================================================================
@ sub_020F6B28  [thumb]  addr=0x020F6B28 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6B28:
    .thumb
    push     {r4, r7, lr}             @ 020F6B28 90b5
    lsls     r3, r4, #8               @ 020F6B2A 2302

@ ======================================================================
@ thunk_020F6B2C  [thumb]  addr=0x020F6B2C size=0x6C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F6B2C:
    .thumb
    eors     r0, r6                   @ 020F6B2C 7040
    push.w   {r5, r6, lr}             @ 020F6B2E 2de96040
    b        loc_020F6674             @ 020F6B32 9fe5
    .word    0xE1A06000          @ 020F6B34
    .word    0xE5940000          @ 020F6B38
    .word    0xE3500000          @ 020F6B3C
    .word    0x13A00000          @ 020F6B40
    .word    0x18BD8070          @ 020F6B44
    .word    0xE59F004C          @ 020F6B48
    .word    0xE59F104C          @ 020F6B4C
    .word    0xE3A02C02          @ 020F6B50
    .word    0xEBFE0939          @ 020F6B54
    .word    0xE1A05000          @ 020F6B58
    .word    0xE59F0040          @ 020F6B5C
    .word    0xE5953014          @ 020F6B60
    .word    0xE5900000          @ 020F6B64
    .word    0xE3A01F47          @ 020F6B68
    .word    0xE3A02004          @ 020F6B6C
    .word    0xE5843000          @ 020F6B70
    .word    0xEBFCC6D4          @ 020F6B74
    .word    0xE1B04000          @ 020F6B78
    .word    0x0A000000          @ 020F6B7C
    .word    0xEBFE0D64          @ 020F6B80
    .word    0xE1A00005          @ 020F6B84
    .word    0xE1A01006          @ 020F6B88
    .word    0xE5854038          @ 020F6B8C
    .word    0xEB00004A          @ 020F6B90
    .word    0xE8BD8070          @ 020F6B94

@ ======================================================================
@ sub_020F6B98  [thumb]  addr=0x020F6B98 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6B98:
    .thumb
    push     {r4, r7, lr}             @ 020F6B98 90b5
    lsls     r3, r4, #8               @ 020F6B9A 2302
    ldr      r0, [r6, #0x44]          @ 020F6B9C 706c
    lsls     r7, r1, #8               @ 020F6B9E 0f02
    ldr      r0, [r0, #0x48]          @ 020F6BA0 806c
    lsls     r7, r1, #8               @ 020F6BA2 0f02
    adds     r6, #0x14                @ 020F6BA4 1436
    lsls     r7, r2, #8               @ 020F6BA6 1702

@ ======================================================================
@ sub_020F6BA8  [thumb]  addr=0x020F6BA8 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F6BA8:
    .thumb
    ands     r0, r1                   @ 020F6BA8 0840
    push.w   {r2, r3}                 @ 020F6BAA 2de90c00
    add.w    r0, r0, r0               @ 020F6BAE 00eb0000
    b        loc_020F7256             @ 020F6BB2 50e3
    .word    0x03A00001          @ 020F6BB4
    .word    0x13A00000          @ 020F6BB8
    .word    0xE8BD8008          @ 020F6BBC

@ ======================================================================
@ sub_020F6BC0  [arm]  addr=0x020F6BC0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F6B08
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F6BC0:
    .arm
    push     {r3, lr}                 @ 020F6BC0 08402de9
    bl       thunk_020F6B08           @ 020F6BC4 cfffffeb
    cmp      r0, #0                   @ 020F6BC8 000050e3
    moveq    r0, #0                   @ 020F6BCC 0000a003
    ldrne    r1, [r0, #0x2c]          @ 020F6BD0 2c109015
    orrne    r1, r1, #0x80000000      @ 020F6BD4 02118113
    strne    r1, [r0, #0x2c]          @ 020F6BD8 2c108015
    movne    r0, #1                   @ 020F6BDC 0100a013
    pop      {r3, pc}                 @ 020F6BE0 0880bde8

@ ======================================================================
@ sub_020F6BE4  [arm]  addr=0x020F6BE4 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F6BE4:
    .arm
    ldr      r0, [pc, #0x10]          @ 020F6BE4 10009fe5
    ldr      r0, [r0]                 @ 020F6BE8 000090e5
    cmp      r0, #0                   @ 020F6BEC 000050e3
    moveq    r0, #1                   @ 020F6BF0 0100a003
    movne    r0, #0                   @ 020F6BF4 0000a013
    bx       lr                       @ 020F6BF8 1eff2fe1

@ ======================================================================
@ sub_020F6BFC  [thumb]  addr=0x020F6BFC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6BFC:
    .thumb
    push     {r4, r7, lr}             @ 020F6BFC 90b5
    lsls     r3, r4, #8               @ 020F6BFE 2302

@ ======================================================================
@ sub_020F6C00  [thumb]  addr=0x020F6C00 size=0x70  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F6C00:
    .thumb
    eors     r0, r6                   @ 020F6C00 7040
    .hword   0xE92D              @ 020F6C02
    .word    0xE1A06000          @ 020F6C04
    .word    0xE1A05001          @ 020F6C08
    .word    0xEBFFFFBD          @ 020F6C0C
    .word    0xE1B04000          @ 020F6C10
    .word    0x03A00000          @ 020F6C14
    .word    0x08BD8070          @ 020F6C18
    .word    0xE594002C          @ 020F6C1C
    .word    0xE3560000          @ 020F6C20
    .word    0xE3C00006          @ 020F6C24
    .word    0xE584002C          @ 020F6C28
    .word    0xBA000003          @ 020F6C2C
    .word    0xE1A00006          @ 020F6C30
    .word    0xEBFED6E7          @ 020F6C34
    .word    0xE3500000          @ 020F6C38
    .word    0x1A000004          @ 020F6C3C
    .word    0xE594102C          @ 020F6C40
    .word    0xE3A00001          @ 020F6C44
    .word    0xE3811004          @ 020F6C48
    .word    0xE584102C          @ 020F6C4C
    .word    0xE8BD8070          @ 020F6C50
    .word    0xE594102C          @ 020F6C54
    .word    0xE3A00001          @ 020F6C58
    .word    0xE3811002          @ 020F6C5C
    .word    0xE584102C          @ 020F6C60
    .word    0xE5846030          @ 020F6C64
    .word    0xE5845034          @ 020F6C68
    .word    0xE8BD8070          @ 020F6C6C

@ ======================================================================
@ sub_020F6C70  [arm]  addr=0x020F6C70 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020F7014
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6C70:
    .arm
    push     {r3, lr}                 @ 020F6C70 08402de9
    bl       task_get_current         @ 020F6C74 3109feeb
    bl       sub_020F7014             @ 020F6C78 e50000eb
    pop      {r3, pc}                 @ 020F6C7C 0880bde8

@ ======================================================================
@ sub_020F6C80  [arm]  addr=0x020F6C80 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6C80:
    .arm
    push     {r4, lr}                 @ 020F6C80 10402de9
    bl       task_get_current         @ 020F6C84 2d09feeb
    ldr      r4, [r0, #0x38]          @ 020F6C88 384090e5
    cmp      r4, #0                   @ 020F6C8C 000054e3
    beq      loc_020F6C98             @ 020F6C90 0000000a
    .thumb
    lsrs     r5, r4, #0x14            @ 020F6C94 250d
    .hword   0xEBFE              @ 020F6C96
    .arm
loc_020F6C98:
    ldr      r0, [pc, #0x18]          @ 020F6C98 18009fe5
    mov      r1, r4                   @ 020F6C9C 0410a0e1
    ldr      r0, [r0]                 @ 020F6CA0 000090e5
    bl       heap_free                @ 020F6CA4 94c6fceb
    ldr      r0, [pc, #0xc]           @ 020F6CA8 0c009fe5
    mov      r1, #0                   @ 020F6CAC 0010a0e3
    str      r1, [r0]                 @ 020F6CB0 001080e5
    pop      {r4, pc}                 @ 020F6CB4 1080bde8
    .word    0x02173614          @ 020F6CB8

@ ======================================================================
@ sub_020F6CBC  [thumb]  addr=0x020F6CBC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6CBC:
    .thumb
    push     {r4, r7, lr}             @ 020F6CBC 90b5
    lsls     r3, r4, #8               @ 020F6CBE 2302

@ ======================================================================
@ sub_020F6CC0  [thumb]  addr=0x020F6CC0 size=0x354  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F6CC0:
    .thumb
    ldr      r7, [pc, #0x3c0]         @ 020F6CC0 f04f
    .hword   0xE92D              @ 020F6CC2
    .word    0xE24DD094          @ 020F6CC4
    .word    0xE1A0A000          @ 020F6CC8
    .word    0xE3A06000          @ 020F6CCC
    .word    0xE59A7038          @ 020F6CD0
    .word    0xE3A04001          @ 020F6CD4
    .word    0xE1A03006          @ 020F6CD8
    .word    0xE3E02000          @ 020F6CDC
    .word    0xE0870103          @ 020F6CE0
    .word    0xE2833001          @ 020F6CE4
    .word    0xE58020E4          @ 020F6CE8
    .word    0xE3530008          @ 020F6CEC
    .word    0xBAFFFFFA          @ 020F6CF0
    .word    0xE28A501C          @ 020F6CF4
    .word    0xE891000F          @ 020F6CF8
    .word    0xE885000F          @ 020F6CFC
    .word    0xE3A00000          @ 020F6D00
    .word    0xEBFE4808          @ 020F6D04
    .word    0xE3A05033          @ 020F6D08
    .word    0xE1A00005          @ 020F6D0C
    .word    0xEBFE4508          @ 020F6D10
    .word    0xE59F02EC          @ 020F6D14
    .word    0xE1DA82B8          @ 020F6D18
    .word    0xE1D030B0          @ 020F6D1C
    .word    0xE1D020B2          @ 020F6D20
    .word    0xE59FB2E0          @ 020F6D24
    .word    0xE1CD31B0          @ 020F6D28
    .word    0xE1CD21B2          @ 020F6D2C
    .word    0xE1D030B4          @ 020F6D30
    .word    0xE1D0C0B6          @ 020F6D34
    .word    0xE1DB00B0          @ 020F6D38
    .word    0xE28D9010          @ 020F6D3C
    .word    0xE1CD31B4          @ 020F6D40
    .word    0xE1CDC1B6          @ 020F6D44
    .word    0xE1DBB0B2          @ 020F6D48
    .word    0xE28D100C          @ 020F6D4C
    .word    0xE1A02005          @ 020F6D50
    .word    0xE1CDB0BE          @ 020F6D54
    .word    0xE1CD00BC          @ 020F6D58
    .word    0xE5DA0024          @ 020F6D5C
    .word    0xE1A03008          @ 020F6D60
    .word    0xE88D0201          @ 020F6D64
    .word    0xE58D1008          @ 020F6D68
    .word    0xE59A001C          @ 020F6D6C
    .word    0xE59A1020          @ 020F6D70
    .word    0xEBFE4333          @ 020F6D74
    .word    0xE1A00005          @ 020F6D78
    .word    0xEBFE44F4          @ 020F6D7C
    .word    0xE0880000          @ 020F6D80
    .word    0xE1A00800          @ 020F6D84
    .word    0xE1A08820          @ 020F6D88
    .word    0xE1A00005          @ 020F6D8C
    .word    0xEBFE4519          @ 020F6D90
    .word    0xE59F0274          @ 020F6D94
    .word    0xE3A01E23          @ 020F6D98
    .word    0xE5900000          @ 020F6D9C
    .word    0xE3A02004          @ 020F6DA0
    .word    0xEBFCC648          @ 020F6DA4
    .word    0xE1B05000          @ 020F6DA8
    .word    0x0A000000          @ 020F6DAC
    .word    0xEBFE0CD8          @ 020F6DB0
    .word    0xE5875004          @ 020F6DB4
    .word    0xE3A09000          @ 020F6DB8
    .word    0xE3A0B01C          @ 020F6DBC
    .word    0xE3A05007          @ 020F6DC0
    .word    0xE59A001C          @ 020F6DC4
    .word    0xE1A01FA9          @ 020F6DC8
    .word    0xE58D0064          @ 020F6DCC
    .word    0xE59A2020          @ 020F6DD0
    .word    0xE0610F89          @ 020F6DD4
    .word    0xE0910FE0          @ 020F6DD8
    .word    0xE58D2068          @ 020F6DDC
    .word    0xE58D606C          @ 020F6DE0
    .word    0xE58D5070          @ 020F6DE4
    .word    0xE5DA0024          @ 020F6DE8
    .word    0xE28D1064          @ 020F6DEC
    .word    0xE2800003          @ 020F6DF0
    .word    0xE58D0074          @ 020F6DF4
    .word    0x13A0000F          @ 020F6DF8
    .word    0x03A0000E          @ 020F6DFC
    .word    0xE58D007C          @ 020F6E00
    .word    0xE3A00002          @ 020F6E04
    .word    0xE1CD08B6          @ 020F6E08
    .word    0xE1CD08B8          @ 020F6E0C
    .word    0xE1A00089          @ 020F6E10
    .word    0xE2800009          @ 020F6E14
    .word    0xE1CD08BA          @ 020F6E18
    .word    0xE58D4078          @ 020F6E1C
    .word    0xE58D8080          @ 020F6E20
    .word    0xE1CDB8B4          @ 020F6E24
    .word    0xE1CD68BC          @ 020F6E28
    .word    0xE5972004          @ 020F6E2C
    .word    0xE3A00050          @ 020F6E30
    .word    0xE0202099          @ 020F6E34
    .word    0xEBFE4807          @ 020F6E38
    .word    0xE2899001          @ 020F6E3C
    .word    0xE1DD18F4          @ 020F6E40
    .word    0xE1DD08F6          @ 020F6E44
    .word    0xE3590007          @ 020F6E48
    .word    0xE1600081          @ 020F6E4C
    .word    0xE1A00880          @ 020F6E50
    .word    0xE0880820          @ 020F6E54
    .word    0xE1A00800          @ 020F6E58
    .word    0xE1A08820          @ 020F6E5C
    .word    0xBAFFFFD7          @ 020F6E60
    .word    0xE3A0400D          @ 020F6E64
    .word    0xE3A00001          @ 020F6E68
    .word    0xE1A01004          @ 020F6E6C
    .word    0xE3A05000          @ 020F6E70
    .word    0xEBFEBAB5          @ 020F6E74
    .word    0xE244100E          @ 020F6E78
    .word    0xE5870000          @ 020F6E7C
    .word    0xE1500001          @ 020F6E80
    .word    0x1A000008          @ 020F6E84
    .word    0xEBFEBACE          @ 020F6E88
    .word    0xE3A01001          @ 020F6E8C
    .word    0xE1A02004          @ 020F6E90
    .word    0xE1A03006          @ 020F6E94
    .word    0xE5870000          @ 020F6E98
    .word    0xEBFEB9ED          @ 020F6E9C
    .word    0xE59A002C          @ 020F6EA0
    .word    0xE3800008          @ 020F6EA4
    .word    0xE58A002C          @ 020F6EA8
    .word    0xE59A101C          @ 020F6EAC
    .word    0xE3A06002          @ 020F6EB0
    .word    0xE3A00010          @ 020F6EB4
    .word    0xE3A04028          @ 020F6EB8
    .word    0xE58D1050          @ 020F6EBC
    .word    0xE58D0058          @ 020F6EC0
    .word    0xE58D6054          @ 020F6EC4
    .word    0xE58D405C          @ 020F6EC8
    .word    0xE5DA2025          @ 020F6ECC
    .word    0xE28D1050          @ 020F6ED0
    .word    0xE2870084          @ 020F6ED4
    .word    0xE5CD2060          @ 020F6ED8
    .word    0xE5DA2026          @ 020F6EDC
    .word    0xE5CD2061          @ 020F6EE0
    .word    0xE5DA2027          @ 020F6EE4
    .word    0xE5CD2062          @ 020F6EE8
    .word    0xEB00070F          @ 020F6EEC
    .word    0xE59A101C          @ 020F6EF0
    .word    0xE3A00090          @ 020F6EF4
    .word    0xE58D103C          @ 020F6EF8
    .word    0xE58D0044          @ 020F6EFC
    .word    0xE58D6040          @ 020F6F00
    .word    0xE58D4048          @ 020F6F04
    .word    0xE5DA2025          @ 020F6F08
    .word    0xE28D103C          @ 020F6F0C
    .word    0xE28700B4          @ 020F6F10
    .word    0xE5CD204C          @ 020F6F14
    .word    0xE5DA2026          @ 020F6F18
    .word    0xE5CD204D          @ 020F6F1C
    .word    0xE5DA2027          @ 020F6F20
    .word    0xE5CD204E          @ 020F6F24
    .word    0xEB000700          @ 020F6F28
    .word    0xE3A01061          @ 020F6F2C
    .word    0xE3A00070          @ 020F6F30
    .word    0xE58D1018          @ 020F6F34
    .word    0xE3A09000          @ 020F6F38
    .word    0xE58D4020          @ 020F6F3C
    .word    0xE58D001C          @ 020F6F40
    .word    0xE5DA0027          @ 020F6F44
    .word    0xE28D8018          @ 020F6F48
    .word    0xE3A01000          @ 020F6F4C
    .word    0xE5CD0030          @ 020F6F50
    .word    0xE5DA0026          @ 020F6F54
    .word    0xE1A03009          @ 020F6F58
    .word    0xE5CD0031          @ 020F6F5C
    .word    0xE59A001C          @ 020F6F60
    .word    0xE3500000          @ 020F6F64
    .word    0xE58D8000          @ 020F6F68
    .word    0xE5DA2025          @ 020F6F6C
    .word    0x13A01001          @ 020F6F70
    .word    0xE3A00035          @ 020F6F74
    .word    0xE2822004          @ 020F6F78
    .word    0xE20220FF          @ 020F6F7C
    .word    0xEBFE3689          @ 020F6F80
    .word    0xE3A01002          @ 020F6F84
    .word    0xE58700E4          @ 020F6F88
    .word    0xEBFE383C          @ 020F6F8C
    .word    0xE3A04035          @ 020F6F90
    .word    0xE3A0B002          @ 020F6F94
    .word    0xE3A06094          @ 020F6F98
    .word    0xE2890005          @ 020F6F9C
    .word    0xE1A00200          @ 020F6FA0
    .word    0xE2400008          @ 020F6FA4
    .word    0xE58D601C          @ 020F6FA8
    .word    0xE58D0020          @ 020F6FAC
    .word    0xE59A001C          @ 020F6FB0
    .word    0xE1A01005          @ 020F6FB4
    .word    0xE58D8000          @ 020F6FB8
    .word    0xE5DA2025          @ 020F6FBC
    .word    0xE3500000          @ 020F6FC0
    .word    0x13A01001          @ 020F6FC4
    .word    0xE2822004          @ 020F6FC8
    .word    0xE1A00004          @ 020F6FCC
    .word    0xE1A03005          @ 020F6FD0
    .word    0xE20220FF          @ 020F6FD4
    .word    0xEBFE3673          @ 020F6FD8
    .word    0xE0872109          @ 020F6FDC
    .word    0xE1A0100B          @ 020F6FE0
    .word    0xE58200E8          @ 020F6FE4
    .word    0xEBFE3825          @ 020F6FE8
    .word    0xE2899001          @ 020F6FEC
    .word    0xE3590007          @ 020F6FF0
    .word    0xBAFFFFE8          @ 020F6FF4
    .word    0xE58A503C          @ 020F6FF8
    .word    0xE3A00001          @ 020F6FFC
    .word    0xE28DD094          @ 020F7000
    .word    0xE8BD8FF0          @ 020F7004
    .word    0x02145440          @ 020F7008
    .word    0x0214543C          @ 020F700C
    .word    0x02173614          @ 020F7010

@ ======================================================================
@ sub_020F7014  [arm]  addr=0x020F7014 size=0x9C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F70B0, sub_02079118, sub_020F7238, sub_020F71B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F7014:
    .arm
    push     {r4, lr}                 @ 020F7014 10402de9
    mov      r4, r0                   @ 020F7018 0040a0e1
    ldr      r1, [r4, #0x2c]          @ 020F701C 2c1094e5
    tst      r1, #0x80000000          @ 020F7020 020111e3
    beq      loc_020F703C             @ 020F7024 0400000a
    bl       sub_020F70B0             @ 020F7028 200000eb
    mov      r0, r4                   @ 020F702C 0400a0e1
    bl       sub_02079118             @ 020F7030 3808feeb
    mov      r0, #1                   @ 020F7034 0100a0e3
    pop      {r4, pc}                 @ 020F7038 1080bde8
loc_020F703C:
    ldr      r0, [r4, #0x3c]          @ 020F703C 3c0094e5
    cmp      r0, #0                   @ 020F7040 000050e3
    subgt    r0, r0, #1               @ 020F7044 010040c2
    strgt    r0, [r4, #0x3c]          @ 020F7048 3c0084c5
    movgt    r0, #1                   @ 020F704C 0100a0c3
    popgt    {r4, pc}                 @ 020F7050 1080bdc8
    tst      r1, #2                   @ 020F7054 020011e3
    beq      loc_020F7080             @ 020F7058 0800000a
    ldr      r0, [r4, #0x38]          @ 020F705C 380094e5
    ldr      r1, [r4, #0x30]          @ 020F7060 301094e5
    ldr      r2, [r4, #0x34]          @ 020F7064 342094e5
    bl       sub_020F7238             @ 020F7068 720000eb
    ldr      r1, [r4, #0x2c]          @ 020F706C 2c1094e5
    mov      r0, #0xf                 @ 020F7070 0f00a0e3
    bic      r1, r1, #2               @ 020F7074 0210c1e3
    str      r1, [r4, #0x2c]          @ 020F7078 2c1084e5
    str      r0, [r4, #0x3c]          @ 020F707C 3c0084e5
loc_020F7080:
    ldr      r0, [r4, #0x2c]          @ 020F7080 2c0094e5
    tst      r0, #4                   @ 020F7084 040010e3
    beq      loc_020F70A8             @ 020F7088 0600000a
    ldr      r0, [r4, #0x38]          @ 020F708C 380094e5
    bl       sub_020F71B4             @ 020F7090 470000eb
    ldr      r1, [r4, #0x2c]          @ 020F7094 2c1094e5
    mov      r0, #0xf                 @ 020F7098 0f00a0e3
    bic      r1, r1, #4               @ 020F709C 0410c1e3
    str      r1, [r4, #0x2c]          @ 020F70A0 2c1084e5
    str      r0, [r4, #0x3c]          @ 020F70A4 3c0084e5
loc_020F70A8:
    mov      r0, #1                   @ 020F70A8 0100a0e3
    pop      {r4, pc}                 @ 020F70AC 1080bde8

@ ======================================================================
@ sub_020F70B0  [arm]  addr=0x020F70B0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F71B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F70B0:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020F70B0 f0402de9
    sub      sp, sp, #0xc             @ 020F70B4 0cd04de2
    mov      r5, r0                   @ 020F70B8 0050a0e1
    ldr      r4, [r5, #0x38]          @ 020F70BC 384095e5
    mov      r0, r4                   @ 020F70C0 0400a0e1
    bl       sub_020F71B4             @ 020F70C4 3a0000eb
    mov      r7, #0                   @ 020F70C8 0070a0e3
    mvn      r6, #0                   @ 020F70CC 0060e0e3

@ ======================================================================
@ sub_020F70D0  [arm]  addr=0x020F70D0 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020F70D0, sub_020F8F1C, msg_free_slot
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F70D0:
    .arm
    add      r0, r4, r7, lsl #2       @ 020F70D0 070184e0
    ldr      r0, [r0, #0xe4]          @ 020F70D4 e40090e5
    cmp      r0, r6                   @ 020F70D8 060050e1
    beq      loc_020F70EC             @ 020F70DC 0200000a
    bl       obj_destroy              @ 020F70E0 2f37feeb
    add      r0, r4, r7, lsl #2       @ 020F70E4 070184e0
    str      r6, [r0, #0xe4]          @ 020F70E8 e46080e5
loc_020F70EC:
    add      r7, r7, #1               @ 020F70EC 017087e2
    cmp      r7, #8                   @ 020F70F0 080057e3
    blt      sub_020F70D0             @ 020F70F4 f5ffffba
    add      r0, r4, #0x84            @ 020F70F8 840084e2
    bl       sub_020F8F1C             @ 020F70FC 860700eb
    add      r0, r4, #0xb4            @ 020F7100 b40084e2
    bl       sub_020F8F1C             @ 020F7104 840700eb
    ldr      r0, [r5, #0x2c]          @ 020F7108 2c0095e5
    tst      r0, #8                   @ 020F710C 080010e3
    beq      loc_020F711C             @ 020F7110 0100000a
    ldr      r0, [r4]                 @ 020F7114 000094e5
    bl       msg_free_slot            @ 020F7118 beb9feeb
loc_020F711C:
    mov      r7, #0                   @ 020F711C 0070a0e3
    mov      r6, #0x50                @ 020F7120 5060a0e3

@ ======================================================================
@ sub_020F7124  [arm]  addr=0x020F7124 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02089218, sub_020F7124, alloc_count_dec, heap_free, sub_0207B7B0, gfx_draw_clipped, resource_ref_release
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F7124:
    .arm
    ldr      r0, [r4, #4]             @ 020F7124 040094e5
    mla      r0, r7, r6, r0           @ 020F7128 970620e0
    bl       sub_02089218             @ 020F712C 3948feeb
    add      r7, r7, #1               @ 020F7130 017087e2
    cmp      r7, #7                   @ 020F7134 070057e3
    blt      sub_020F7124             @ 020F7138 f9ffffba
    ldr      r4, [r4, #4]             @ 020F713C 044094e5
    cmp      r4, #0                   @ 020F7140 000054e3
    beq      loc_020F714C             @ 020F7144 0000000a
    bl       alloc_count_dec          @ 020F7148 f80bfeeb
loc_020F714C:
    ldr      r0, [pc, #0x5c]          @ 020F714C 5c009fe5
    mov      r1, r4                   @ 020F7150 0410a0e1
    ldr      r0, [r0]                 @ 020F7154 000090e5
    bl       heap_free                @ 020F7158 67c5fceb
    mov      r4, #0                   @ 020F715C 0040a0e3
    mov      r6, #0x20                @ 020F7160 2060a0e3
    str      r6, [sp]                 @ 020F7164 00608de5
    ldr      r0, [r5, #0x1c]          @ 020F7168 1c0095e5
    ldr      r1, [r5, #0x20]          @ 020F716C 201095e5
    mov      r2, r4                   @ 020F7170 0420a0e1
    mov      r3, r4                   @ 020F7174 0430a0e1
    bl       sub_0207B7B0             @ 020F7178 8c11feeb
    str      r6, [sp]                 @ 020F717C 00608de5
    mov      r0, #0x18                @ 020F7180 1800a0e3
    stmib    sp, {r0, r4}             @ 020F7184 11008de9
    ldr      r0, [r5, #0x1c]          @ 020F7188 1c0095e5
    ldr      r1, [r5, #0x20]          @ 020F718C 201095e5
    mov      r2, r4                   @ 020F7190 0420a0e1
    mov      r3, r4                   @ 020F7194 0430a0e1
    bl       gfx_draw_clipped         @ 020F7198 d518feeb
    mov      r0, r4                   @ 020F719C 0400a0e1
    bl       resource_ref_release     @ 020F71A0 ff46feeb
    mov      r0, #1                   @ 020F71A4 0100a0e3
    add      sp, sp, #0xc             @ 020F71A8 0cd08de2
    pop      {r4, r5, r6, r7, pc}     @ 020F71AC f080bde8
    .word    0x02173614          @ 020F71B0

@ ======================================================================
@ sub_020F71B4  [arm]  addr=0x020F71B4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F8FB8
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F71B4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F71B4 f8402de9
    mov      r6, #0                   @ 020F71B8 0060a0e3
    mov      r4, r0                   @ 020F71BC 0040a0e1
    sub      r5, r6, #1               @ 020F71C0 015046e2
    mov      r1, r6                   @ 020F71C4 0610a0e1
    mov      r2, r5                   @ 020F71C8 0520a0e1
    add      r0, r4, #0x84            @ 020F71CC 840084e2
    bl       sub_020F8FB8             @ 020F71D0 780700eb
    mov      r1, r6                   @ 020F71D4 0610a0e1
    mov      r2, r5                   @ 020F71D8 0520a0e1
    add      r0, r4, #0xb4            @ 020F71DC b40084e2
    bl       sub_020F8FB8             @ 020F71E0 740700eb
    mov      r5, #2                   @ 020F71E4 0250a0e3

@ ======================================================================
@ sub_020F71E8  [arm]  addr=0x020F71E8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020F71E8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F71E8:
    .arm
    add      r0, r4, r6, lsl #2       @ 020F71E8 060184e0
    ldr      r0, [r0, #0xe4]          @ 020F71EC e40090e5
    mov      r1, r5                   @ 020F71F0 0510a0e1
    bl       obj_flags_set            @ 020F71F4 a237feeb
    add      r6, r6, #1               @ 020F71F8 016086e2
    cmp      r6, #8                   @ 020F71FC 080056e3
    blt      sub_020F71E8             @ 020F7200 f8ffffba
    mov      r7, #0                   @ 020F7204 0070a0e3
    mov      r5, #0x50                @ 020F7208 5050a0e3

@ ======================================================================
@ sub_020F720C  [arm]  addr=0x020F720C size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020892D0, sub_020892A4, sub_020F720C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F720C:
    .arm
    mul      r6, r7, r5               @ 020F720C 970506e0
    ldr      r0, [r4, #4]             @ 020F7210 040094e5
    add      r0, r0, r6               @ 020F7214 060080e0
    bl       sub_020892D0             @ 020F7218 2c48feeb
    ldr      r0, [r4, #4]             @ 020F721C 040094e5
    add      r0, r0, r6               @ 020F7220 060080e0
    bl       sub_020892A4             @ 020F7224 1e48feeb
    add      r7, r7, #1               @ 020F7228 017087e2
    cmp      r7, #7                   @ 020F722C 070057e3
    blt      sub_020F720C             @ 020F7230 f5ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 020F7234 f880bde8

@ ======================================================================
@ sub_020F7238  [arm]  addr=0x020F7238 size=0xA0  category=unknown
@   - Contains a loop
@   - Calls: sub_020F8FB8, sub_020B0680
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F7238:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F7238 f84f2de9
    sub      sp, sp, #0x48            @ 020F723C 48d04de2
    ldr      r3, [pc, #0x548]         @ 020F7240 48359fe5 | ptr 0x02145448
    mov      r8, r2                   @ 020F7244 0280a0e1
    add      r5, sp, #0x38            @ 020F7248 38508de2
    mov      sl, r0                   @ 020F724C 00a0a0e1
    mov      r4, r1                   @ 020F7250 0140a0e1
    mov      r2, #3                   @ 020F7254 0320a0e3
loc_020F7258:
    ldrh     r0, [r3, #2]             @ 020F7258 b200d3e1
    ldrh     r1, [r3], #4             @ 020F725C b410d3e0
    subs     r2, r2, #1               @ 020F7260 012052e2
    strh     r0, [r5, #2]             @ 020F7264 b200c5e1
    strh     r1, [r5], #4             @ 020F7268 b410c5e0
    bne      loc_020F7258             @ 020F726C f9ffff1a
    ldrh     r3, [r3]                 @ 020F7270 b030d3e1
    ldrsh    r2, [r8, #0xc]           @ 020F7274 fc20d8e1
    mov      r1, r8                   @ 020F7278 0810a0e1
    add      r0, sl, #0x84            @ 020F727C 84008ae2
    strh     r3, [r5]                 @ 020F7280 b030c5e1
    bl       sub_020F8FB8             @ 020F7284 4b0700eb
    mov      r2, r4                   @ 020F7288 0420a0e1
    add      r0, sl, #0xb4            @ 020F728C b4008ae2
    mov      r1, #0                   @ 020F7290 0010a0e3
    bl       sub_020F8FB8             @ 020F7294 470700eb
    mov      r7, r8                   @ 020F7298 0870a0e1
    add      r6, sl, #0xc             @ 020F729C 0c608ae2
    mov      r5, #7                   @ 020F72A0 0750a0e3
loc_020F72A4:
    ldm      r7!, {r0, r1, r2, r3}    @ 020F72A4 0f00b7e8
    stm      r6!, {r0, r1, r2, r3}    @ 020F72A8 0f00a6e8
    subs     r5, r5, #1               @ 020F72AC 015055e2
    bne      loc_020F72A4             @ 020F72B0 fbffff1a
    ldm      r7, {r0, r1}             @ 020F72B4 030097e8
    stm      r6, {r0, r1}             @ 020F72B8 030086e8
    mov      r1, r4                   @ 020F72BC 0410a0e1
    add      r0, sl, #0xc             @ 020F72C0 0c008ae2
    bl       sub_020B0680             @ 020F72C4 ede4feeb
    mov      r6, #0                   @ 020F72C8 0060a0e3
    add      fp, sp, #0x38            @ 020F72CC 38b08de2
    mvn      r4, #0                   @ 020F72D0 0040e0e3
    mov      r7, r6                   @ 020F72D4 0670a0e1

@ ======================================================================
@ sub_020F72D8  [arm]  addr=0x020F72D8 size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02089268, msg_get_string, sub_0208927C, sub_020892A4, sub_020F72D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F72D8:
    .arm
    mov      r0, #0x50                @ 020F72D8 5000a0e3
    mul      sb, r6, r0               @ 020F72DC 960009e0
    ldr      r0, [sl, #4]             @ 020F72E0 04009ae5
    mov      r1, #9                   @ 020F72E4 0910a0e3
    add      r0, r0, sb               @ 020F72E8 090080e0
    bl       sub_02089268             @ 020F72EC dd47feeb
    lsl      r0, r6, #1               @ 020F72F0 8600a0e1
    ldrh     r1, [fp, r0]             @ 020F72F4 b0109be1
    ldr      r0, [sl]                 @ 020F72F8 00009ae5
    bl       msg_get_string           @ 020F72FC 5ab9feeb
    ldr      r5, [sl, #4]             @ 020F7300 04509ae5
    mov      r1, r7                   @ 020F7304 0710a0e1
    str      r4, [sp]                 @ 020F7308 00408de5
    str      r0, [sp, #4]             @ 020F730C 04008de5
    add      r0, r5, sb               @ 020F7310 090085e0
    mov      r2, r7                   @ 020F7314 0720a0e1
    mov      r3, r7                   @ 020F7318 0730a0e1
    bl       sub_0208927C             @ 020F731C d647feeb
    add      r0, r5, sb               @ 020F7320 090085e0
    bl       sub_020892A4             @ 020F7324 de47feeb
    add      r6, r6, #1               @ 020F7328 016086e2
    cmp      r6, #7                   @ 020F732C 070056e3
    blt      sub_020F72D8             @ 020F7330 e8ffffba
    add      r5, sl, #0x10c           @ 020F7334 435f8ae2
    mvn      fp, #0                   @ 020F7338 00b0e0e3
    mov      sb, #0                   @ 020F733C 0090a0e3

@ ======================================================================
@ sub_020F7340  [arm]  addr=0x020F7340 size=0x494  category=unknown
@   - References strings: "%3d/%3d"
@   - Uses multiply instructions
@   - Calls: sub_02089268, sub_0201B7F0, sub_020E9B74, sub_0208927C, sub_020892A4, sub_020F7340
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F7340:
    .arm
    mov      r0, #0x50                @ 020F7340 5000a0e3
    mul      r6, r7, r0               @ 020F7344 970006e0
    ldr      r0, [sl, #4]             @ 020F7348 04009ae5
    mov      r1, #1                   @ 020F734C 0110a0e3
    add      r0, r0, r6               @ 020F7350 060080e0
    bl       sub_02089268             @ 020F7354 c347feeb
    cmp      r7, #0                   @ 020F7358 000057e3
    bne      loc_020F7378             @ 020F735C 0500001a
    ldrsh    r3, [r8, #0x2a]          @ 020F7360 fa32d8e1
    ldr      r2, [pc, #0x428]         @ 020F7364 28249fe5 | ptr 0x0215B0B8
    add      r0, sl, #0x104           @ 020F7368 410f8ae2
    mov      r1, #8                   @ 020F736C 0810a0e3
    strh     r3, [sp, #0x28]          @ 020F7370 b832cde1
    bl       sub_0201B7F0             @ 020F7374 1d91fceb
loc_020F7378:
    cmp      r7, #1                   @ 020F7378 010057e3
    bne      loc_020F7398             @ 020F737C 0500001a
    ldrsh    r3, [r8, #0x2e]          @ 020F7380 fe32d8e1
    ldr      r2, [pc, #0x40c]         @ 020F7384 0c249fe5 | ptr 0x0215B0BC
    add      r0, sl, #0x104           @ 020F7388 410f8ae2
    mov      r1, #8                   @ 020F738C 0810a0e3
    strh     r3, [sp, #0x2a]          @ 020F7390 ba32cde1
    bl       sub_0201B7F0             @ 020F7394 1591fceb
loc_020F7398:
    cmp      r7, #2                   @ 020F7398 020057e3
    bne      loc_020F73B8             @ 020F739C 0500001a
    ldrsh    r3, [r8, #0x30]          @ 020F73A0 f033d8e1
    ldr      r2, [pc, #0x3f0]         @ 020F73A4 f0239fe5 | ptr 0x0215B0C0
    add      r0, sl, #0x104           @ 020F73A8 410f8ae2
    mov      r1, #8                   @ 020F73AC 0810a0e3
    strh     r3, [sp, #0x2c]          @ 020F73B0 bc32cde1
    bl       sub_0201B7F0             @ 020F73B4 0d91fceb
loc_020F73B8:
    cmp      r7, #3                   @ 020F73B8 030057e3
    bne      loc_020F73D8             @ 020F73BC 0500001a
    ldrsh    r3, [r8, #0x32]          @ 020F73C0 f233d8e1
    ldr      r2, [pc, #0x3d4]         @ 020F73C4 d4239fe5 | ptr 0x0215B0C4
    add      r0, sl, #0x104           @ 020F73C8 410f8ae2
    mov      r1, #8                   @ 020F73CC 0810a0e3
    strh     r3, [sp, #0x2e]          @ 020F73D0 be32cde1
    bl       sub_0201B7F0             @ 020F73D4 0591fceb
loc_020F73D8:
    cmp      r7, #4                   @ 020F73D8 040057e3
    bne      loc_020F73F8             @ 020F73DC 0500001a
    ldrsh    r3, [r8, #0x34]          @ 020F73E0 f433d8e1
    ldr      r2, [pc, #0x3b8]         @ 020F73E4 b8239fe5 | ptr 0x0215B0C8
    add      r0, sl, #0x104           @ 020F73E8 410f8ae2
    mov      r1, #8                   @ 020F73EC 0810a0e3
    strh     r3, [sp, #0x30]          @ 020F73F0 b033cde1
    bl       sub_0201B7F0             @ 020F73F4 fd90fceb
loc_020F73F8:
    cmp      r7, #5                   @ 020F73F8 050057e3
    bne      loc_020F7424             @ 020F73FC 0800001a
    ldrsh    r1, [r8, #0x38]          @ 020F7400 f813d8e1
    ldrsh    r3, [r8, #0x36]          @ 020F7404 f633d8e1
    ldr      r2, [pc, #0x398]         @ 020F7408 98239fe5 | string "%3d/%3d"
    add      r0, sl, #0x104           @ 020F740C 410f8ae2
    strh     r1, [sp, #0x36]          @ 020F7410 b613cde1
    str      r1, [sp]                 @ 020F7414 00108de5
    mov      r1, #8                   @ 020F7418 0810a0e3
    strh     r3, [sp, #0x32]          @ 020F741C b233cde1
    bl       sub_0201B7F0             @ 020F7420 f290fceb
loc_020F7424:
    cmp      r7, #6                   @ 020F7424 060057e3
    bne      loc_020F7444             @ 020F7428 0500001a
    ldrsb    r3, [r8, #0x3d]          @ 020F742C dd33d8e1
    ldr      r2, [pc, #0x374]         @ 020F7430 74239fe5 | ptr 0x0215B0D4
    add      r0, sl, #0x104           @ 020F7434 410f8ae2
    mov      r1, #8                   @ 020F7438 0810a0e3
    strh     r3, [sp, #0x34]          @ 020F743C b433cde1
    .thumb
loc_020F7440:
    str      r0, [sp, #0x3a8]         @ 020F7440 ea90
    .hword   0xEBFC              @ 020F7442
    .arm
loc_020F7444:
    mov      r0, #1                   @ 020F7444 0100a0e3
    add      r1, sl, #0x104           @ 020F7448 411f8ae2
    mov      r2, r5                   @ 020F744C 0520a0e1
    mov      r3, #0x10                @ 020F7450 1030a0e3
    bl       sub_020E9B74             @ 020F7454 c6c9ffeb
    ldr      r4, [sl, #4]             @ 020F7458 04409ae5
    mov      r1, #0x48                @ 020F745C 4810a0e3
    str      fp, [sp]                 @ 020F7460 00b08de5
    add      r0, r4, r6               @ 020F7464 060084e0
    mov      r2, sb                   @ 020F7468 0920a0e1
    mov      r3, sb                   @ 020F746C 0930a0e1
    str      r5, [sp, #4]             @ 020F7470 04508de5
    bl       sub_0208927C             @ 020F7474 8047feeb
    add      r0, r4, r6               @ 020F7478 060084e0
    bl       sub_020892A4             @ 020F747C 8847feeb
    add      r7, r7, #1               @ 020F7480 017087e2
    cmp      r7, #7                   @ 020F7484 070057e3
    blt      sub_020F7340             @ 020F7488 acffffba
    ldrsh    r0, [sp, #0x32]          @ 020F748C f203dde1
    mov      r6, #1                   @ 020F7490 0160a0e3
    mov      fp, #8                   @ 020F7494 08b0a0e3
    str      r0, [sp, #0xc]           @ 020F7498 0c008de5
    ldrsh    r0, [sp, #0x36]          @ 020F749C f603dde1
    add      r5, sl, #0x10c           @ 020F74A0 435f8ae2
    mvn      r4, #0                   @ 020F74A4 0040e0e3
    str      r0, [sp, #8]             @ 020F74A8 08008de5
    mov      r0, #0x50                @ 020F74AC 5000a0e3
    mul      r7, sb, r0               @ 020F74B0 990007e0
    ldr      r0, [sl, #4]             @ 020F74B4 04009ae5
    mov      r1, r6                   @ 020F74B8 0610a0e1
    add      r0, r0, r7               @ 020F74BC 070080e0
    bl       sub_02089268             @ 020F74C0 6847feeb
    cmp      sb, #0                   @ 020F74C4 000059e3
    bne      loc_020F74E4             @ 020F74C8 0500001a
    ldrsh    r3, [sl, #0x36]          @ 020F74CC f633dae1
    ldr      r2, [pc, #0x2d8]         @ 020F74D0 d8229fe5 | ptr 0x0215B0D8
    add      r0, sl, #0x104           @ 020F74D4 410f8ae2
    mov      r1, fp                   @ 020F74D8 0b10a0e1
    strh     r3, [sp, #0x18]          @ 020F74DC b831cde1
    bl       sub_0201B7F0             @ 020F74E0 c290fceb
    .thumb
loc_020F74E4:
    movs     r1, r0                   @ 020F74E4 0100
    b        loc_020F7B9C             @ 020F74E6 59e3
    .word    0x1A000005          @ 020F74E8
    .word    0xE1DA33FA          @ 020F74EC
    .word    0xE59F22BC          @ 020F74F0
    .word    0xE28A0F41          @ 020F74F4
    .word    0xE1A0100B          @ 020F74F8
    .word    0xE1CD31BA          @ 020F74FC
loc_020F7500:
    str      r0, [sp, #0x2e8]         @ 020F7500 ba90
    .hword   0xEBFC              @ 020F7502
    .word    0xE3590002          @ 020F7504
    .word    0x1A000005          @ 020F7508
    .word    0xE1DA33FC          @ 020F750C
    .word    0xE59F22A0          @ 020F7510
    .word    0xE28A0F41          @ 020F7514
    .word    0xE1A0100B          @ 020F7518
    .word    0xE1CD31BC          @ 020F751C
    .word    0xEBFC90B2          @ 020F7520
    .word    0xE3590003          @ 020F7524
    .word    0x1A000005          @ 020F7528
    .word    0xE1DA33FE          @ 020F752C
    .word    0xE59F2284          @ 020F7530
    .word    0xE28A0F41          @ 020F7534
    .word    0xE1A0100B          @ 020F7538
    .word    0xE1CD31BE          @ 020F753C
    .word    0xEBFC90AA          @ 020F7540
    .word    0xE3590004          @ 020F7544
    .word    0x1A000005          @ 020F7548
    .word    0xE1DA34F0          @ 020F754C
    .word    0xE59F2268          @ 020F7550
    .word    0xE28A0F41          @ 020F7554
    .word    0xE1A0100B          @ 020F7558
    .word    0xE1CD32B0          @ 020F755C
    .word    0xEBFC90A2          @ 020F7560
    .word    0xE3590006          @ 020F7564
    .word    0x1A000005          @ 020F7568
    .word    0xE1DA34D9          @ 020F756C
    .word    0xE59F224C          @ 020F7570
    .word    0xE28A0F41          @ 020F7574
    .word    0xE1A0100B          @ 020F7578
    .word    0xE1CD32B4          @ 020F757C
    .word    0xEBFC909A          @ 020F7580
    .word    0xE3590005          @ 020F7584
    .word    0x1A000056          @ 020F7588
    .word    0xE1DA04F4          @ 020F758C
    .word    0xE1DA24F2          @ 020F7590
    .word    0xE1A01006          @ 020F7594
    .word    0xE1CD02B6          @ 020F7598
    .word    0xE59D000C          @ 020F759C
    .word    0xE1CD22B2          @ 020F75A0
    .word    0xE1500002          @ 020F75A4
    .word    0xE59D000C          @ 020F75A8
    .word    0xB3A01007          @ 020F75AC
    .word    0xE1500002          @ 020F75B0
    .word    0xE3A00050          @ 020F75B4
    .word    0xE0080099          @ 020F75B8
    .word    0xE59A0004          @ 020F75BC
    .word    0xC3A01005          @ 020F75C0
    .word    0xE20110FF          @ 020F75C4
    .word    0xE0800008          @ 020F75C8
    .word    0xEBFE4725          @ 020F75CC
    .word    0xE1DA34F2          @ 020F75D0
    .word    0xE59F21EC          @ 020F75D4
    .word    0xE28A0F41          @ 020F75D8
    .word    0xE1A0100B          @ 020F75DC
    .word    0xEBFC9082          @ 020F75E0
    .word    0xE1A00006          @ 020F75E4
    .word    0xE28A1F41          @ 020F75E8
    .word    0xE1A02005          @ 020F75EC
    .word    0xE3A03010          @ 020F75F0
    .word    0xEBFFC95E          @ 020F75F4
    .word    0xE59A0004          @ 020F75F8
    .word    0xE3A02000          @ 020F75FC
    .word    0xE58D0010          @ 020F7600
    .word    0xE3A010A8          @ 020F7604
    .word    0xE0800008          @ 020F7608
    .word    0xE1A03002          @ 020F760C
    .word    0xE88D0030          @ 020F7610
    .word    0xEBFE4718          @ 020F7614
    .word    0xE59D0010          @ 020F7618
    .word    0xE0800008          @ 020F761C
    .word    0xEBFE471F          @ 020F7620
    .word    0xE59A0004          @ 020F7624
    .word    0xE1A01006          @ 020F7628
    .word    0xE0800008          @ 020F762C
    .word    0xEBFE470C          @ 020F7630
    .word    0xE59F2190          @ 020F7634
    .word    0xE28A0F41          @ 020F7638
    .word    0xE1A0100B          @ 020F763C
    .word    0xEBFC906A          @ 020F7640
    .word    0xE1A00006          @ 020F7644
    .word    0xE28A1F41          @ 020F7648
    .word    0xE1A02005          @ 020F764C
    .word    0xE3A03010          @ 020F7650
    .word    0xEBFFC946          @ 020F7654
    .word    0xE59A0004          @ 020F7658
    .word    0xE3A02000          @ 020F765C
    .word    0xE58D0014          @ 020F7660
    .word    0xE3A010C0          @ 020F7664
    .word    0xE0800008          @ 020F7668
    .word    0xE1A03002          @ 020F766C
    .word    0xE88D0030          @ 020F7670
    .word    0xEBFE4700          @ 020F7674
    .word    0xE59D0014          @ 020F7678
    .word    0xE0800008          @ 020F767C
    .word    0xEBFE4707          @ 020F7680
    .word    0xE1DD12F6          @ 020F7684
    .word    0xE59D0008          @ 020F7688
    .word    0xE1A02006          @ 020F768C
    .word    0xE1500001          @ 020F7690
    .word    0xE59D0008          @ 020F7694
    .word    0xB3A02007          @ 020F7698
    .word    0xE1500001          @ 020F769C
    .word    0xE59A0004          @ 020F76A0
    .word    0xC3A02005          @ 020F76A4
    .word    0xE20210FF          @ 020F76A8
    .word    0xE0800007          @ 020F76AC
    .word    0xEBFE46EC          @ 020F76B0
    .word    0xE1DA34F4          @ 020F76B4
    .word    0xE59F2110          @ 020F76B8
    .word    0xE28A0F41          @ 020F76BC
    .word    0xE1A0100B          @ 020F76C0
    .word    0xEBFC9049          @ 020F76C4
    .word    0xE1A00006          @ 020F76C8
    .word    0xE28A1F41          @ 020F76CC
    .word    0xE1A02005          @ 020F76D0
    .word    0xE3A03010          @ 020F76D4
    .word    0xEBFFC925          @ 020F76D8
    .word    0xE59A8004          @ 020F76DC
    .word    0xE3A010C8          @ 020F76E0
    .word    0xEA000014          @ 020F76E4
    .word    0xE1A01089          @ 020F76E8
    .word    0xE28D0018          @ 020F76EC
    .word    0xE19020F1          @ 020F76F0
    .word    0xE28D0028          @ 020F76F4
    .word    0xE19000F1          @ 020F76F8
    .word    0xE1A08006          @ 020F76FC
    .word    0xE28A1F41          @ 020F7700
    .word    0xE1500002          @ 020F7704
    .word    0xB3A08007          @ 020F7708
    .word    0xE1500002          @ 020F770C
    .word    0xE1A00006          @ 020F7710
    .word    0xE1A02005          @ 020F7714
    .word    0xE3A03010          @ 020F7718
    .word    0xC3A08005          @ 020F771C
    .word    0xEBFFC913          @ 020F7720
    .word    0xE59A0004          @ 020F7724
    .word    0xE20810FF          @ 020F7728
    .word    0xE0800007          @ 020F772C
    .word    0xEBFE46CC          @ 020F7730
    .word    0xE59A8004          @ 020F7734
    .word    0xE3A010A8          @ 020F7738
    .word    0xE3A02000          @ 020F773C
    .word    0xE0880007          @ 020F7740
    .word    0xE1A03002          @ 020F7744
    .word    0xE88D0030          @ 020F7748
    .word    0xEBFE46CA          @ 020F774C
    .word    0xE0880007          @ 020F7750
    .word    0xEBFE46D2          @ 020F7754
    .word    0xE2899001          @ 020F7758
    .word    0xE3590007          @ 020F775C
    .word    0xBAFFFF51          @ 020F7760
    .word    0xE3A05000          @ 020F7764
    .word    0xE3A04002          @ 020F7768
    .word    0xE08A0105          @ 020F776C
    .word    0xE59000E4          @ 020F7770
    .word    0xE1A01004          @ 020F7774
    .word    0xEBFE364B          @ 020F7778
    .word    0xE2855001          @ 020F777C
    .word    0xE3550008          @ 020F7780
    .word    0xBAFFFFF8          @ 020F7784
    .word    0xE28DD048          @ 020F7788
    .word    0xE8BD8FF8          @ 020F778C
    .word    0x02145448          @ 020F7790
    .word    0x0215B0B8          @ 020F7794
    .word    0x0215B0BC          @ 020F7798
    .word    0x0215B0C0          @ 020F779C
    .word    0x0215B0C4          @ 020F77A0
    .word    0x0215B0C8          @ 020F77A4
    .word    0x0215B0CC          @ 020F77A8 | ptr to string "%3d/%3d"
    .word    0x0215B0D4          @ 020F77AC
    .word    0x0215B0D8          @ 020F77B0
    .word    0x0215B0DC          @ 020F77B4
    .word    0x0215B0E0          @ 020F77B8
    .word    0x0215B0E4          @ 020F77BC
    .word    0x0215B0E8          @ 020F77C0
    .word    0x0215B0EC          @ 020F77C4
    .word    0x0215B0F0          @ 020F77C8
    .word    0x0215B0F4          @ 020F77CC
    .word    0x0215B0F8          @ 020F77D0

@ ======================================================================
@ sub_020F77D4  [arm]  addr=0x020F77D4 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F799C, thunk_020F78F8, thunk_020F79BC
@   - Called from 4 known site(s)
@ ======================================================================
sub_020F77D4:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020F77D4 78402de9
    sub      sp, sp, #0x1c            @ 020F77D8 1cd04de2
    movs     r4, r0                   @ 020F77DC 0040b0e1
    bne      loc_020F77E8             @ 020F77E0 0000001a
    bl       thunk_020F799C           @ 020F77E4 6c0000eb
loc_020F77E8:
    ldr      r0, [pc, #0x6c]          @ 020F77E8 6c009fe5
    ldr      r0, [r0]                 @ 020F77EC 000090e5
    cmp      r0, #0                   @ 020F77F0 000050e3
    bne      loc_020F784C             @ 020F77F4 1400001a
    mov      r6, #1                   @ 020F77F8 0160a0e3
    mov      r3, #0                   @ 020F77FC 0030a0e3
    mov      r5, #2                   @ 020F7800 0250a0e3
    mov      lr, #0xe                 @ 020F7804 0ee0a0e3
    mov      ip, #0xa                 @ 020F7808 0ac0a0e3
    mov      r2, #6                   @ 020F780C 0620a0e3
    add      r1, sp, #0               @ 020F7810 00108de2
    rsb      r0, r6, #0x204           @ 020F7814 810f66e2
    str      r6, [sp]                 @ 020F7818 00608de5
    str      r5, [sp, #4]             @ 020F781C 04508de5
    strh     lr, [sp, #8]             @ 020F7820 b8e0cde1
    strh     ip, [sp, #0xa]           @ 020F7824 bac0cde1
    strh     r3, [sp, #0xc]           @ 020F7828 bc30cde1
    strh     r3, [sp, #0xe]           @ 020F782C be30cde1
    strh     r6, [sp, #0x10]          @ 020F7830 b061cde1
    strh     r2, [sp, #0x12]          @ 020F7834 b221cde1
    str      r4, [sp, #0x14]          @ 020F7838 14408de5
    str      r3, [sp, #0x18]          @ 020F783C 18308de5
    bl       thunk_020F78F8           @ 020F7840 2c0000eb
    add      sp, sp, #0x1c            @ 020F7844 1cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020F7848 7880bde8
loc_020F784C:
    mov      r0, r4                   @ 020F784C 0400a0e1
    bl       thunk_020F79BC           @ 020F7850 590000eb
    add      sp, sp, #0x1c            @ 020F7854 1cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020F7858 7880bde8

@ ======================================================================
@ sub_020F785C  [thumb]  addr=0x020F785C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F785C:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F785C 94b5
    lsls     r3, r4, #8               @ 020F785E 2302

@ ======================================================================
@ sub_020F7860  [thumb]  addr=0x020F7860 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Called from 4 known site(s)
@ ======================================================================
sub_020F7860:
    .thumb
    rors     r0, r7                   @ 020F7860 f841
    .hword   0xE92D              @ 020F7862
    .word    0xE24DD01C          @ 020F7864
    .word    0xE1B04000          @ 020F7868
    .word    0x1A000000          @ 020F786C
    .word    0xEB000049          @ 020F7870
    .word    0xE59F0074          @ 020F7874
    .word    0xE5900000          @ 020F7878
    .word    0xE3500000          @ 020F787C
    .word    0x1A000016          @ 020F7880
    .word    0xE3A08001          @ 020F7884
    .word    0xE3A0500A          @ 020F7888
    .word    0xE3A07002          @ 020F788C
    .word    0xE59F205C          @ 020F7890
    .word    0xE245E00B          @ 020F7894
    .word    0xE3A0600E          @ 020F7898
    .word    0xE3A0C000          @ 020F789C
    .word    0xE3A03008          @ 020F78A0
    .word    0xE28D1000          @ 020F78A4
    .word    0xE2680F81          @ 020F78A8
    .word    0xE58D8000          @ 020F78AC
    .word    0xE58D7004          @ 020F78B0
    .word    0xE1CD60B8          @ 020F78B4
    .word    0xE1CD50BA          @ 020F78B8
    .word    0xE1CDE0BC          @ 020F78BC
    .word    0xE1CDC0BE          @ 020F78C0
    .word    0xE1CD31B0          @ 020F78C4
    .word    0xE1CD71B2          @ 020F78C8
    .word    0xE58D4014          @ 020F78CC
    .word    0xE58D2018          @ 020F78D0
    .word    0xEB000007          @ 020F78D4
    .word    0xE28DD01C          @ 020F78D8
    .word    0xE8BD81F8          @ 020F78DC
    .word    0xE1A00004          @ 020F78E0
    .word    0xEB000034          @ 020F78E4
    .word    0xE28DD01C          @ 020F78E8
    .word    0xE8BD81F8          @ 020F78EC

@ ======================================================================
@ sub_020F78F0  [thumb]  addr=0x020F78F0 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F78F0:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F78F0 94b5
    lsls     r3, r4, #8               @ 020F78F2 2302
    ldrh     r0, [r3, #6]             @ 020F78F4 d888
    lsls     r7, r1, #8               @ 020F78F6 0f02

@ ======================================================================
@ thunk_020F78F8  [thumb]  addr=0x020F78F8 size=0x90  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F78F8:
    .thumb
    eors     r0, r6                   @ 020F78F8 7040
    push.w   {r2, r7, ip, lr}         @ 020F78FA 2de98450
    b        loc_020F7440             @ 020F78FE 9fe5
    .word    0xE1A02000          @ 020F7900
    .word    0xE5950000          @ 020F7904
    .word    0xE1A04001          @ 020F7908
    .word    0xE3500000          @ 020F790C
    .word    0x18BD8070          @ 020F7910
    .word    0xE59F0070          @ 020F7914
    .word    0xE1A01002          @ 020F7918
    .word    0xEBFE05C2          @ 020F791C
    .word    0xE59F2068          @ 020F7920
    .word    0xE5850000          @ 020F7924
    .word    0xE5802010          @ 020F7928
    .word    0xE59F1060          @ 020F792C
    .word    0xE3A02004          @ 020F7930
    .word    0xE5910000          @ 020F7934
    .word    0xE59F1058          @ 020F7938
    .word    0xEBFCC362          @ 020F793C
    .word    0xE1B06000          @ 020F7940
    .word    0x0A000000          @ 020F7944
    .word    0xEBFE09F2          @ 020F7948
    .word    0xE59F5034          @ 020F794C
    .word    0xE59F2040          @ 020F7950
    .word    0xE5950000          @ 020F7954
    .word    0xE3A01000          @ 020F7958
    .word    0xE580601C          @ 020F795C
    .word    0xE5950000          @ 020F7960
    .word    0xE590001C          @ 020F7964
    .word    0xEBFC4186          @ 020F7968
    .word    0xE5951000          @ 020F796C
    .word    0xE1A00004          @ 020F7970
    .word    0xE591101C          @ 020F7974
    .word    0xE3A0201C          @ 020F7978
    .word    0xEBFC41DF          @ 020F797C
    .word    0xEB000030          @ 020F7980
    .word    0xE8BD8070          @ 020F7984

@ ======================================================================
@ sub_020F7988  [thumb]  addr=0x020F7988 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F7988:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F7988 94b5
    lsls     r3, r4, #8               @ 020F798A 2302
    ldrb     r4, [r1, #0xf]           @ 020F798C cc7b
    lsls     r7, r1, #8               @ 020F798E 0f02
    ldrb     r4, [r1, #0xa]           @ 020F7990 8c7a
    lsls     r7, r1, #8               @ 020F7992 0f02
    adds     r6, #0x14                @ 020F7994 1436
    lsls     r7, r2, #8               @ 020F7996 1702
    lsls     r4, r5, #0x13            @ 020F7998 ec04
loc_020F799A:
    movs     r0, r0                   @ 020F799A 0000

@ ======================================================================
@ thunk_020F799C  [thumb]  addr=0x020F799C size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 6 known site(s)
@ ======================================================================
thunk_020F799C:
    .thumb
    ands     r0, r1                   @ 020F799C 0840
    stmdb    sp!, {r4}                @ 020F799E 2de91000
    b        loc_020F74E4             @ 020F79A2 9fe5
    .word    0xE5900000          @ 020F79A4
    .word    0xE3500000          @ 020F79A8
    .word    0x08BD8008          @ 020F79AC
    .word    0xEBFE05D8          @ 020F79B0
    .word    0xE8BD8008          @ 020F79B4

@ ======================================================================
@ sub_020F79B8  [thumb]  addr=0x020F79B8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F79B8:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F79B8 94b5
    lsls     r3, r4, #8               @ 020F79BA 2302

@ ======================================================================
@ thunk_020F79BC  [thumb]  addr=0x020F79BC size=0x28  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F79BC:
    .thumb
    asrs     r0, r4, #0x20            @ 020F79BC 2010
    b        loc_020F7500             @ 020F79BE 9fe5
    .word    0xE3A02001          @ 020F79C0
    .word    0xE5913000          @ 020F79C4
    .word    0xE593301C          @ 020F79C8
    .word    0xE5830014          @ 020F79CC
    .word    0xE5910000          @ 020F79D0
    .word    0xE590001C          @ 020F79D4
    .word    0xE2800B01          @ 020F79D8
    .word    0xE1C02EB6          @ 020F79DC
    .word    0xE12FFF1E          @ 020F79E0

@ ======================================================================
@ sub_020F79E4  [thumb]  addr=0x020F79E4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F79E4:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F79E4 94b5
    lsls     r3, r4, #8               @ 020F79E6 2302

@ ======================================================================
@ sub_020F79E8  [thumb]  addr=0x020F79E8 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F79E8:
    .thumb
    lsrs     r0, r7                   @ 020F79E8 f840
    .hword   0xE92D              @ 020F79EA
    .word    0xE59F7050          @ 020F79EC
    .word    0xE3A04014          @ 020F79F0
    .word    0xE5975000          @ 020F79F4
    .word    0xE1640481          @ 020F79F8
    .word    0xE595101C          @ 020F79FC
    .word    0xE1A06002          @ 020F7A00
    .word    0xE2815E3F          @ 020F7A04
    .word    0xE1A01000          @ 020F7A08
    .word    0xE0850004          @ 020F7A0C
    .word    0xE1A05003          @ 020F7A10
    .word    0xEBFC8C88          @ 020F7A14
    .word    0xE5970000          @ 020F7A18
    .word    0xE590001C          @ 020F7A1C
    .word    0xE0800004          @ 020F7A20
    .word    0xE2800B01          @ 020F7A24
    .word    0xE1C060B0          @ 020F7A28
    .word    0xE5970000          @ 020F7A2C
    .word    0xE590001C          @ 020F7A30
    .word    0xE0800004          @ 020F7A34
    .word    0xE2800B01          @ 020F7A38
    .word    0xE1C050B2          @ 020F7A3C
    .word    0xE8BD80F8          @ 020F7A40

@ ======================================================================
@ sub_020F7A44  [thumb]  addr=0x020F7A44 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F7A44:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F7A44 94b5
    lsls     r3, r4, #8               @ 020F7A46 2302

@ ======================================================================
@ thunk_020F7A48  [thumb]  addr=0x020F7A48 size=0x40  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F7A48:
    .thumb
    ands     r0, r2                   @ 020F7A48 1040
    stmdb    sp!, {lr}                @ 020F7A4A 2de90040
    b        loc_020F8192             @ 020F7A4E a0e3
    .word    0xE1A00004          @ 020F7A50
    .word    0xEBFE44B4          @ 020F7A54
    .word    0xE3A00003          @ 020F7A58
    .word    0xEBFE44B2          @ 020F7A5C
    .word    0xE3A00001          @ 020F7A60
    .word    0xEBFE44B0          @ 020F7A64
    .word    0xE59F1018          @ 020F7A68
    .word    0xE1A00004          @ 020F7A6C
    .word    0xE5912000          @ 020F7A70
    .word    0xE3A01004          @ 020F7A74
    .word    0xE592201C          @ 020F7A78
    .word    0xE282201C          @ 020F7A7C
    .word    0xEBFF4B3F          @ 020F7A80
    .word    0xE8BD8010          @ 020F7A84

@ ======================================================================
@ sub_020F7A88  [thumb]  addr=0x020F7A88 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F7A88:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F7A88 94b5
    lsls     r3, r4, #8               @ 020F7A8A 2302

@ ======================================================================
@ thunk_020F7A8C  [thumb]  addr=0x020F7A8C size=0x138  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F7A8C:
    .thumb
    rors     r0, r7                   @ 020F7A8C f841
    .hword   0xE92D              @ 020F7A8E
    .word    0xE24DD00C          @ 020F7A90
    .word    0xE59F4128          @ 020F7A94
    .word    0xE3A06000          @ 020F7A98
    .word    0xE5941000          @ 020F7A9C
    .word    0xE1A00006          @ 020F7AA0
    .word    0xE591201C          @ 020F7AA4
    .word    0xE3A01004          @ 020F7AA8
    .word    0xE282201C          @ 020F7AAC
    .word    0xE1A05006          @ 020F7AB0
    .word    0xEBFF4B73          @ 020F7AB4
    .word    0xE3A08050          @ 020F7AB8
    .word    0xE5940000          @ 020F7ABC
    .word    0xE1670886          @ 020F7AC0
    .word    0xE590001C          @ 020F7AC4
    .word    0xE2800030          @ 020F7AC8
    .word    0xE0800007          @ 020F7ACC
    .word    0xEBFE45FE          @ 020F7AD0
    .word    0xE5940000          @ 020F7AD4
    .word    0xE590001C          @ 020F7AD8
    .word    0xE2800030          @ 020F7ADC
    .word    0xE0800007          @ 020F7AE0
    .word    0xEBFE45CB          @ 020F7AE4
    .word    0xE2860001          @ 020F7AE8
    .word    0xE1A00800          @ 020F7AEC
    .word    0xE1A06840          @ 020F7AF0
    .word    0xE356000A          @ 020F7AF4
    .word    0xBAFFFFEF          @ 020F7AF8
    .word    0xE3A06000          @ 020F7AFC
    .word    0xE5940000          @ 020F7B00
    .word    0xE590001C          @ 020F7B04
    .word    0xE0800106          @ 020F7B08
    .word    0xE59004B8          @ 020F7B0C
    .word    0xEBFE572F          @ 020F7B10
    .word    0xE2860001          @ 020F7B14
    .word    0xE1A00800          @ 020F7B18
    .word    0xE1A06840          @ 020F7B1C
    .word    0xE3560004          @ 020F7B20
    .word    0xBAFFFFF5          @ 020F7B24
    .word    0xE3A06000          @ 020F7B28
    .word    0xE5940000          @ 020F7B2C
    .word    0xE590001C          @ 020F7B30
    .word    0xE0800106          @ 020F7B34
    .word    0xE59004C8          @ 020F7B38
    .word    0xEBFE8C49          @ 020F7B3C
    .word    0xE2860001          @ 020F7B40
    .word    0xE1A00800          @ 020F7B44
    .word    0xE1A06840          @ 020F7B48
    .word    0xE3560002          @ 020F7B4C
    .word    0xBAFFFFF5          @ 020F7B50
    .word    0xE3A00001          @ 020F7B54
    .word    0xEBFE4491          @ 020F7B58
    .word    0xE3A00003          @ 020F7B5C
    .word    0xEBFE448F          @ 020F7B60
    .word    0xE1A00005          @ 020F7B64
    .word    0xEBFE448D          @ 020F7B68
    .word    0xE5940000          @ 020F7B6C
    .word    0xE3A01011          @ 020F7B70
    .word    0xE590301C          @ 020F7B74
    .word    0xE3A00010          @ 020F7B78
    .word    0xE58D1000          @ 020F7B7C
    .word    0xE98D0021          @ 020F7B80
    .word    0xE8930003          @ 020F7B84
    .word    0xE1D321F0          @ 020F7B88
    .word    0xE1D331F2          @ 020F7B8C
    .word    0xEBFE1657          @ 020F7B90
    .word    0xE5940000          @ 020F7B94
    .word    0xE590601C          @ 020F7B98
loc_020F7B9C:
    movs     r0, r0                   @ 020F7B9C 0000
    b        loc_020F824E             @ 020F7B9E 56e3
    .word    0x0A000000          @ 020F7BA0
    .word    0xEBFE0961          @ 020F7BA4
    .word    0xE59F0018          @ 020F7BA8
    .word    0xE1A01006          @ 020F7BAC
    .word    0xE5900000          @ 020F7BB0
    .word    0xEBFCC2D0          @ 020F7BB4
    .word    0xE5845000          @ 020F7BB8
    .word    0xE28DD00C          @ 020F7BBC
    .word    0xE8BD81F8          @ 020F7BC0

@ ======================================================================
@ sub_020F7BC4  [thumb]  addr=0x020F7BC4 size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F7BC4:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F7BC4 94b5
    lsls     r3, r4, #8               @ 020F7BC6 2302
    adds     r6, #0x14                @ 020F7BC8 1436
    lsls     r7, r2, #8               @ 020F7BCA 1702

@ ======================================================================
@ memcpy_020F7BCC  [thumb]  addr=0x020F7BCC size=0xCD4  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_020F7BCC:
    .thumb
    ldr      r7, [pc, #0x3e0]         @ 020F7BCC f84f
    .hword   0xE92D              @ 020F7BCE
    .word    0xE24DD0B8          @ 020F7BD0
    .word    0xE59F4CC4          @ 020F7BD4
    .word    0xE3A09000          @ 020F7BD8
    .word    0xE5942000          @ 020F7BDC
    .word    0xE592001C          @ 020F7BE0
    .word    0xE2800B01          @ 020F7BE4
    .word    0xE1D01EF4          @ 020F7BE8
    .word    0xE3510000          @ 020F7BEC
    .word    0x1A00019D          @ 020F7BF0
    .word    0xE1A06009          @ 020F7BF4
    .word    0xE3A01011          @ 020F7BF8
    .word    0xE3A00010          @ 020F7BFC
    .word    0xE1CD61B4          @ 020F7C00
    .word    0xE1CD61B6          @ 020F7C04
    .word    0xE1CD11B8          @ 020F7C08
    .word    0xE1CD01BA          @ 020F7C0C
    .word    0xE592001C          @ 020F7C10
    .word    0xE3A0506F          @ 020F7C14
    .word    0xE1D011F0          @ 020F7C18
    .word    0xE1A00005          @ 020F7C1C
    .word    0xE1CD11B0          @ 020F7C20
    .word    0xE592101C          @ 020F7C24
    .word    0xE1D111F2          @ 020F7C28
    .word    0xE1CD11B2          @ 020F7C2C
    .word    0xEBFE413C          @ 020F7C30
    .word    0xE5940000          @ 020F7C34
    .word    0xE28D1014          @ 020F7C38
    .word    0xE590701C          @ 020F7C3C
    .word    0xE28D0010          @ 020F7C40
    .word    0xE1D730F8          @ 020F7C44
    .word    0xE1A02005          @ 020F7C48
    .word    0xE20330FF          @ 020F7C4C
    .word    0xE58D3000          @ 020F7C50
    .word    0xE58D1004          @ 020F7C54
    .word    0xE58D0008          @ 020F7C58
    .word    0xE1D730FE          @ 020F7C5C
    .word    0xE8970003          @ 020F7C60
    .word    0xEBFE3F77          @ 020F7C64
    .word    0xE1A00005          @ 020F7C68
    .word    0xEBFE4162          @ 020F7C6C
    .word    0xE5940000          @ 020F7C70
    .word    0xE2457070          @ 020F7C74
    .word    0xE590101C          @ 020F7C78
    .word    0xE3A03002          @ 020F7C7C
    .word    0xE1D150FE          @ 020F7C80
    .word    0xE5911000          @ 020F7C84
    .word    0xE3A02007          @ 020F7C88
    .word    0xE58D1088          @ 020F7C8C
    .word    0xE590801C          @ 020F7C90
    .word    0xE285100E          @ 020F7C94
    .word    0xE5988004          @ 020F7C98
    .word    0xE1A01801          @ 020F7C9C
    .word    0xE58D808C          @ 020F7CA0
    .word    0xE58D7094          @ 020F7CA4
    .word    0xE58D6090          @ 020F7CA8
    .word    0xE590001C          @ 020F7CAC
    .word    0xE1A05841          @ 020F7CB0
    .word    0xE1D000F8          @ 020F7CB4
    .word    0xE3A01008          @ 020F7CB8
    .word    0xE28D7088          @ 020F7CBC
    .word    0xE20000FF          @ 020F7CC0
    .word    0xE58D20A0          @ 020F7CC4
    .word    0xE58D0098          @ 020F7CC8
    .word    0xE58D309C          @ 020F7CCC
    .word    0xE1CD6BB0          @ 020F7CD0
    .word    0xE1CD1AB8          @ 020F7CD4
    .word    0xE1CD3ABA          @ 020F7CD8
    .word    0xE3A08050          @ 020F7CDC
    .word    0xE5940000          @ 020F7CE0
    .word    0xE58D50A4          @ 020F7CE4
    .word    0xE590201C          @ 020F7CE8
    .word    0xE1A01007          @ 020F7CEC
    .word    0xE1D221F0          @ 020F7CF0
    .word    0xE2822001          @ 020F7CF4
    .word    0xE1CD2ABC          @ 020F7CF8
    .word    0xE590201C          @ 020F7CFC
    .word    0xE1D221F2          @ 020F7D00
    .word    0xE2822005          @ 020F7D04
    .word    0xE0822086          @ 020F7D08
loc_020F7D0C:
    cmp      r2, #0xbe                @ 020F7D0C be2a
    b        loc_020F80AC             @ 020F7D0E cde1
    .word    0xE590001C          @ 020F7D10
    .word    0xE2800030          @ 020F7D14
    .word    0xE1000886          @ 020F7D18
    .word    0xEBFE444E          @ 020F7D1C
    .word    0xE2860001          @ 020F7D20
    .word    0xE1A01800          @ 020F7D24
    .word    0xE1DD3AF8          @ 020F7D28
    .word    0xE1DD2AFA          @ 020F7D2C
    .word    0xE1A06841          @ 020F7D30
    .word    0xE3560005          @ 020F7D34
    .word    0xE1600283          @ 020F7D38
    .word    0xE1A00800          @ 020F7D3C
    .word    0xE0850840          @ 020F7D40
    .word    0xE1A00800          @ 020F7D44
    .word    0xE1A05840          @ 020F7D48
    .word    0xBAFFFFE3          @ 020F7D4C
    .word    0xE3A01007          @ 020F7D50
    .word    0xE3A00002          @ 020F7D54
    .word    0xE1CD1AB8          @ 020F7D58
    .word    0xE1CD0ABA          @ 020F7D5C
    .word    0xE3A07000          @ 020F7D60
    .word    0xE28D6088          @ 020F7D64
    .word    0xE3A08050          @ 020F7D68
    .word    0xE5940000          @ 020F7D6C
    .word    0xE58D50A4          @ 020F7D70
    .word    0xE590101C          @ 020F7D74
    .word    0xE2872005          @ 020F7D78
    .word    0xE1D131F0          @ 020F7D7C
    .word    0xE1A01006          @ 020F7D80
    .word    0xE2833009          @ 020F7D84
    .word    0xE1CD3ABC          @ 020F7D88
    .word    0xE590301C          @ 020F7D8C
    .word    0xE1D331F2          @ 020F7D90
    .word    0xE2833005          @ 020F7D94
    .word    0xE0833087          @ 020F7D98
    .word    0xE1CD3ABE          @ 020F7D9C
    .word    0xE590001C          @ 020F7DA0
    .word    0xE2800030          @ 020F7DA4
    .word    0xE0200892          @ 020F7DA8
    .word    0xEBFE442A          @ 020F7DAC
    .word    0xE2870001          @ 020F7DB0
    .word    0xE1A01800          @ 020F7DB4
    .word    0xE1DD3AF8          @ 020F7DB8
    .word    0xE1DD2AFA          @ 020F7DBC
    .word    0xE1A07841          @ 020F7DC0
    .word    0xE3570005          @ 020F7DC4
    .word    0xE1600283          @ 020F7DC8
    .word    0xE1A00800          @ 020F7DCC
    .word    0xE0850840          @ 020F7DD0
    .word    0xE1A00800          @ 020F7DD4
    .word    0xE1A05840          @ 020F7DD8
    .word    0xBAFFFFE2          @ 020F7DDC
    .word    0xE5940000          @ 020F7DE0
    .word    0xE3A02061          @ 020F7DE4
    .word    0xE590001C          @ 020F7DE8
    .word    0xE5941000          @ 020F7DEC
    .word    0xE5900000          @ 020F7DF0
    .word    0xE3A06000          @ 020F7DF4
    .word    0xE3500001          @ 020F7DF8
    .word    0xE3A00020          @ 020F7DFC
    .word    0xE58D2064          @ 020F7E00
    .word    0xE5CD007C          @ 020F7E04
    .word    0xE591001C          @ 020F7E08
    .word    0x03A06001          @ 020F7E0C
    .word    0xE5900004          @ 020F7E10
    .word    0xE5CD007D          @ 020F7E14
    .word    0xE591001C          @ 020F7E18
    .word    0xE5900014          @ 020F7E1C
    .word    0xE1D000FC          @ 020F7E20
    .word    0xEBFED26B          @ 020F7E24
    .word    0xE5943000          @ 020F7E28
    .word    0xE1A05000          @ 020F7E2C
    .word    0xE593101C          @ 020F7E30
    .word    0xE28D8064          @ 020F7E34
    .word    0xE1D111F0          @ 020F7E38
    .word    0xE3A07037          @ 020F7E3C
    .word    0xE1A02006          @ 020F7E40
    .word    0xE1A00181          @ 020F7E44
    .word    0xE2800046          @ 020F7E48
    .word    0xE58D0068          @ 020F7E4C
    .word    0xE593001C          @ 020F7E50
    .word    0xE1A01007          @ 020F7E54
    .word    0xE1D001F2          @ 020F7E58
    .word    0xE1A00180          @ 020F7E5C
    .word    0xE2800018          @ 020F7E60
    .word    0xE58D006C          @ 020F7E64
    .word    0xE593001C          @ 020F7E68
    .word    0xE58D9000          @ 020F7E6C
    .word    0xE58D8004          @ 020F7E70
    .word    0xE1D030FA          @ 020F7E74
    .word    0xE280001C          @ 020F7E78
    .word    0xE20330FF          @ 020F7E7C
    .word    0xEBFF4A53          @ 020F7E80
    .word    0xE5941000          @ 020F7E84
    .word    0xE5950000          @ 020F7E88
    .word    0xE591201C          @ 020F7E8C
    .word    0xE1D010D2          @ 020F7E90
    .word    0xE282001C          @ 020F7E94
    .word    0xE2811018          @ 020F7E98
    .word    0xEBFF4AA3          @ 020F7E9C
    .word    0xE5940000          @ 020F7EA0
    .word    0xE1A01007          @ 020F7EA4
    .word    0xE590301C          @ 020F7EA8
    .word    0xE1A02006          @ 020F7EAC
    .word    0xE1D331F0          @ 020F7EB0
    .word    0xE1A03183          @ 020F7EB4
    .word    0xE2833056          @ 020F7EB8
    .word    0xE58D3068          @ 020F7EBC
    .word    0xE590301C          @ 020F7EC0
    .word    0xE1D331F2          @ 020F7EC4
    .word    0xE1A03183          @ 020F7EC8
    .word    0xE2833018          @ 020F7ECC
    .word    0xE58D306C          @ 020F7ED0
    .word    0xE590301C          @ 020F7ED4
    .word    0xE58D9000          @ 020F7ED8
    .word    0xE58D8004          @ 020F7EDC
    .word    0xE2830020          @ 020F7EE0
    .word    0xE1D330FA          @ 020F7EE4
    .word    0xE20330FF          @ 020F7EE8
    .word    0xEBFF4A38          @ 020F7EEC
    .word    0xE5950000          @ 020F7EF0
    .word    0xE5942000          @ 020F7EF4
    .word    0xE1D010D3          @ 020F7EF8
    .word    0xE592001C          @ 020F7EFC
    .word    0xE2800020          @ 020F7F00
    .word    0xEBFF4A89          @ 020F7F04
    .word    0xE5943000          @ 020F7F08
    .word    0xE59F1990          @ 020F7F0C
    .word    0xE593001C          @ 020F7F10
    .word    0xE1A02006          @ 020F7F14
    .word    0xE1D001F0          @ 020F7F18
    .word    0xE1A00180          @ 020F7F1C
    .word    0xE280000E          @ 020F7F20
    .word    0xE58D0068          @ 020F7F24
    .word    0xE593001C          @ 020F7F28
    .word    0xE1D001F2          @ 020F7F2C
    .word    0xE1A00180          @ 020F7F30
    .word    0xE58D006C          @ 020F7F34
    .word    0xE593301C          @ 020F7F38
    .word    0xE58D9000          @ 020F7F3C
    .word    0xE58D8004          @ 020F7F40
    .word    0xE2830024          @ 020F7F44
    .word    0xE1D330FA          @ 020F7F48
    .word    0xE2833003          @ 020F7F4C
    .word    0xE20330FF          @ 020F7F50
    .word    0xEBFF4A1E          @ 020F7F54
    .word    0xE3A08001          @ 020F7F58
    .word    0xE3A07004          @ 020F7F5C
    .word    0xE3A00002          @ 020F7F60
    .word    0xE5941000          @ 020F7F64
    .word    0xE58D9044          @ 020F7F68
    .word    0xE58D8040          @ 020F7F6C
    .word    0xE58D704C          @ 020F7F70
    .word    0xE58D0048          @ 020F7F74
    .word    0xE591001C          @ 020F7F78
loc_020F7F7C:
    str      r0, [r1]                 @ 020F7F7C 0860
    b        loc_020F86C2             @ 020F7F7E a0e3
    .word    0xE1D021F0          @ 020F7F80
    .word    0xE28D5040          @ 020F7F84
    .word    0xE1A00005          @ 020F7F88
    .word    0xE1A02182          @ 020F7F8C
    .word    0xE2822006          @ 020F7F90
    .word    0xE58D2050          @ 020F7F94
    .word    0xE591201C          @ 020F7F98
    .word    0xE1D221F2          @ 020F7F9C
    .word    0xE1A02182          @ 020F7FA0
    .word    0xE2822008          @ 020F7FA4
    .word    0xE58D6058          @ 020F7FA8
    .word    0xE58D2054          @ 020F7FAC
    .word    0xE591201C          @ 020F7FB0
    .word    0xE5922004          @ 020F7FB4
    .word    0xE20220FF          @ 020F7FB8
    .word    0xE58D205C          @ 020F7FBC
    .word    0xE591101C          @ 020F7FC0
    .word    0xE1D110FA          @ 020F7FC4
    .word    0xE2811002          @ 020F7FC8
    .word    0xE20110FF          @ 020F7FCC
    .word    0xE58D1060          @ 020F7FD0
    .word    0xEBFE55E9          @ 020F7FD4
    .word    0xE5941000          @ 020F7FD8
    .word    0xE591101C          @ 020F7FDC
    .word    0xE58104B8          @ 020F7FE0
    .word    0xE5940000          @ 020F7FE4
    .word    0xE590101C          @ 020F7FE8
    .word    0xE59104B8          @ 020F7FEC
    .word    0xE5911014          @ 020F7FF0
    .word    0xE281100E          @ 020F7FF4
    .word    0xEBFE5654          @ 020F7FF8
    .word    0xE3A00003          @ 020F7FFC
    .word    0xE58D004C          @ 020F8000
    .word    0xE5941000          @ 020F8004
    .word    0xE58D8040          @ 020F8008
    .word    0xE58D8044          @ 020F800C
    .word    0xE58D8048          @ 020F8010
    .word    0xE591201C          @ 020F8014
    .word    0xE1A00005          @ 020F8018
    .word    0xE1D221F0          @ 020F801C
    .word    0xE1A02182          @ 020F8020
    .word    0xE282205A          @ 020F8024
    .word    0xE58D2050          @ 020F8028
    .word    0xE591201C          @ 020F802C
    .word    0xE1D221F2          @ 020F8030
    .word    0xE1A02182          @ 020F8034
    .word    0xE282200F          @ 020F8038
    .word    0xE58D2054          @ 020F803C
    .word    0xE591101C          @ 020F8040
    .word    0xE1D110FA          @ 020F8044
    .word    0xE2811002          @ 020F8048
    .word    0xE20110FF          @ 020F804C
    .word    0xE58D1060          @ 020F8050
    .word    0xEBFE55C9          @ 020F8054
    .word    0xE5942000          @ 020F8058
    .word    0xE59F1844          @ 020F805C
    .word    0xE592201C          @ 020F8060
    .word    0xE58204BC          @ 020F8064
    .word    0xE5940000          @ 020F8068
    .word    0xE590201C          @ 020F806C
    .word    0xE59204BC          @ 020F8070
    .word    0xE5922014          @ 020F8074
    .word    0xE1D223DC          @ 020F8078
    .word    0xEBFE5617          @ 020F807C
    .word    0xE28DA01C          @ 020F8080
    .word    0xE5941000          @ 020F8084
    .word    0xE58D801C          @ 020F8088
    .word    0xE58D9020          @ 020F808C
    .word    0xE591201C          @ 020F8090
    .word    0xE1A0000A          @ 020F8094
    .word    0xE1D220FA          @ 020F8098
    .word    0xE2822004          @ 020F809C
    .word    0xE58D7028          @ 020F80A0
    .word    0xE5CD2024          @ 020F80A4
    .word    0xE591201C          @ 020F80A8
loc_020F80AC:
    movs     r1, #0xf0                @ 020F80AC f021
    b        loc_020F8456             @ 020F80AE d2e1
    .word    0xE1A02182          @ 020F80B0
    .word    0xE282201E          @ 020F80B4
    .word    0xE58D202C          @ 020F80B8
    .word    0xE591201C          @ 020F80BC
    .word    0xE1D221F2          @ 020F80C0
    .word    0xE1A02182          @ 020F80C4
    .word    0xE2822018          @ 020F80C8
    .word    0xE5CD6034          @ 020F80CC
    .word    0xE5CD8035          @ 020F80D0
    .word    0xE58D2030          @ 020F80D4
    .word    0xE591201C          @ 020F80D8
    .word    0xE5922014          @ 020F80DC
    .word    0xE1D222F8          @ 020F80E0
    .word    0xE58D2038          @ 020F80E4
    .word    0xE591101C          @ 020F80E8
    .word    0xE5911014          @ 020F80EC
    .word    0xE1D112FA          @ 020F80F0
    .word    0xE58D103C          @ 020F80F4
    .word    0xEBFE8ACB          @ 020F80F8
    .word    0xE5941000          @ 020F80FC
    .word    0xE591101C          @ 020F8100
    .word    0xE58104C8          @ 020F8104
    .word    0xE5941000          @ 020F8108
    .word    0xE58D8020          @ 020F810C
    .word    0xE591201C          @ 020F8110
loc_020F8114:
    movs     r2, r1                   @ 020F8114 0a00
    b        loc_020F845A             @ 020F8116 a0e1
    .word    0xE1D221F0          @ 020F8118
    .word    0xE1A02182          @ 020F811C
    .word    0xE2822056          @ 020F8120
    .word    0xE58D202C          @ 020F8124
    .word    0xE591201C          @ 020F8128
    .word    0xE5922014          @ 020F812C
    .word    0xE1D222FC          @ 020F8130
    .word    0xE58D2038          @ 020F8134
    .word    0xE591101C          @ 020F8138
    .word    0xE5911014          @ 020F813C
    .word    0xE1D112FE          @ 020F8140
    .word    0xE58D103C          @ 020F8144
    .word    0xEBFE8AB7          @ 020F8148
    .word    0xE5941000          @ 020F814C
    .word    0xE591101C          @ 020F8150
    .word    0xE58104CC          @ 020F8154
    .word    0xE5941000          @ 020F8158
    .word    0xE58D8040          @ 020F815C
    .word    0xE58D9044          @ 020F8160
    .word    0xE58D9048          @ 020F8164
    .word    0xE58D804C          @ 020F8168
    .word    0xE591201C          @ 020F816C
    .word    0xE1A00005          @ 020F8170
    .word    0xE1D221F0          @ 020F8174
    .word    0xE1A02182          @ 020F8178
    .word    0xE282201A          @ 020F817C
    .word    0xE58D2050          @ 020F8180
    .word    0xE591201C          @ 020F8184
    .word    0xE1D221F2          @ 020F8188
    .word    0xE1A02182          @ 020F818C
    .hword   0x2020              @ 020F8190
loc_020F8192:
    b        loc_020F869A             @ 020F8192 82e2
    .word    0xE58D6058          @ 020F8194
    .word    0xE58D2054          @ 020F8198
    .word    0xE591201C          @ 020F819C
    .word    0xE5922004          @ 020F81A0
    .word    0xE20220FF          @ 020F81A4
    .word    0xE58D205C          @ 020F81A8
    .word    0xE591101C          @ 020F81AC
    .word    0xE1D110FA          @ 020F81B0
    .word    0xE2811002          @ 020F81B4
    .word    0xE20110FF          @ 020F81B8
    .word    0xE58D1060          @ 020F81BC
    .word    0xEBFE556E          @ 020F81C0
    .word    0xE5942000          @ 020F81C4
loc_020F81C8:
    asrs     r4, r3, #0x1b            @ 020F81C8 dc16
    b        loc_020F7D0C             @ 020F81CA 9fe5
    .word    0xE592201C          @ 020F81CC
    .word    0xE58204C0          @ 020F81D0
    .word    0xE5940000          @ 020F81D4
    .word    0xE590001C          @ 020F81D8
    .word    0xE5903014          @ 020F81DC
    .word    0xE59004C0          @ 020F81E0
    .word    0xE1D322F8          @ 020F81E4
    .word    0xE1D332FA          @ 020F81E8
    .word    0xEBFE55BB          @ 020F81EC
    .word    0xE5941000          @ 020F81F0
    .word    0xE1A00005          @ 020F81F4
    .word    0xE591101C          @ 020F81F8
    .word    0xE1D111F0          @ 020F81FC
    .word    0xE1A01181          @ 020F8200
    .word    0xE2811052          @ 020F8204
    .word    0xE58D1050          @ 020F8208
    .word    0xEBFE555B          @ 020F820C
    .word    0xE5942000          @ 020F8210
    .word    0xE59F1694          @ 020F8214
    .word    0xE592201C          @ 020F8218
    .word    0xE58204C4          @ 020F821C
    .word    0xE5940000          @ 020F8220
    .word    0xE590001C          @ 020F8224
    .word    0xE5903014          @ 020F8228
    .word    0xE59004C4          @ 020F822C
    .word    0xE1D322FC          @ 020F8230
    .word    0xE1D332FE          @ 020F8234
    .word    0xEBFE55A8          @ 020F8238
    .word    0xE5940000          @ 020F823C
    .word    0xE28DD0B8          @ 020F8240
    .word    0xE590001C          @ 020F8244
    .word    0xE2800B01          @ 020F8248
    .hword   0x8EB6              @ 020F824C
loc_020F824E:
    b        loc_020F85D2             @ 020F824E c0e1
    .word    0xE5940000          @ 020F8250
    .word    0xE590001C          @ 020F8254
    .word    0xE2800B01          @ 020F8258
    .word    0xE1D01EF4          @ 020F825C
    .word    0xE2811001          @ 020F8260
    .word    0xE1C01EB4          @ 020F8264
    .word    0xE8BD8FF8          @ 020F8268
    .word    0xE3510001          @ 020F826C
    .word    0x128DD0B8          @ 020F8270
    .word    0x18BD8FF8          @ 020F8274
    .word    0xE1D01EF6          @ 020F8278
    .word    0xE3510000          @ 020F827C
    .word    0x028DD0B8          @ 020F8280
    .word    0x08BD8FF8          @ 020F8284
    .word    0xE1A06009          @ 020F8288
    .word    0xE1C06EB6          @ 020F828C
    .word    0xE5940000          @ 020F8290
    .word    0xE590001C          @ 020F8294
    .word    0xE5900014          @ 020F8298
    .word    0xE3500000          @ 020F829C
    .word    0x028DD0B8          @ 020F82A0
    .word    0x08BD8FF8          @ 020F82A4
    .word    0xE59F55F0          @ 020F82A8
    .word    0xE3A07050          @ 020F82AC
    .word    0xE5940000          @ 020F82B0
    .word    0xE590001C          @ 020F82B4
    .word    0xE2800030          @ 020F82B8
    .word    0xE1000786          @ 020F82BC
    .word    0xEBFE4402          @ 020F82C0
    .word    0xE2860001          @ 020F82C4
    .word    0xE1A00800          @ 020F82C8
    .word    0xE1A06840          @ 020F82CC
    .word    0xE356000A          @ 020F82D0
    .word    0xBAFFFFF5          @ 020F82D4
    .word    0xE5950000          @ 020F82D8
    .word    0xE590001C          @ 020F82DC
    .word    0xE5900014          @ 020F82E0
    .word    0xE1D000FC          @ 020F82E4
    .word    0xEBFED13A          @ 020F82E8
    .word    0xE5951000          @ 020F82EC
    .word    0xE1A04000          @ 020F82F0
    .word    0xE591001C          @ 020F82F4
    .word    0xE5901014          @ 020F82F8
    .word    0xE59004B8          @ 020F82FC
    .word    0xE281100E          @ 020F8300
    .word    0xEBFE5591          @ 020F8304
    .word    0xE5950000          @ 020F8308
    .word    0xE59F15A0          @ 020F830C
    .word    0xE590201C          @ 020F8310
    .word    0xE59204BC          @ 020F8314
    .word    0xE5922014          @ 020F8318
    .word    0xE1D223DC          @ 020F831C
    .word    0xEBFE556E          @ 020F8320
    .word    0xE5951000          @ 020F8324
    .word    0xE5940000          @ 020F8328
    .word    0xE591201C          @ 020F832C
    .word    0xE1D010D2          @ 020F8330
    .word    0xE282001C          @ 020F8334
loc_020F8338:
    asrs     r0, r3, #0x20            @ 020F8338 1810
    b        loc_020F8840             @ 020F833A 81e2
loc_020F833C:
    ldr      r1, [pc, #0x1ec]         @ 020F833C 7b49
    .hword   0xEBFF              @ 020F833E
    .word    0xE5940000          @ 020F8340
    .word    0xE5952000          @ 020F8344
    .word    0xE1D010D3          @ 020F8348
    .word    0xE592001C          @ 020F834C
    .word    0xE2800020          @ 020F8350
    .word    0xEBFF4975          @ 020F8354
    .word    0xE5950000          @ 020F8358
    .word    0xE59F1554          @ 020F835C
    .word    0xE590001C          @ 020F8360
    .word    0xE5903014          @ 020F8364
    .word    0xE59004C0          @ 020F8368
    .word    0xE1D322F8          @ 020F836C
    .word    0xE1D332FA          @ 020F8370
    .word    0xEBFE5559          @ 020F8374
    .word    0xE5950000          @ 020F8378
    .word    0xE59F1538          @ 020F837C
    .word    0xE590001C          @ 020F8380
    .word    0xE5903014          @ 020F8384
    .word    0xE59004C4          @ 020F8388
    .word    0xE1D322FC          @ 020F838C
    .word    0xE1D332FE          @ 020F8390
    .word    0xEBFE5551          @ 020F8394
    .word    0xE5950000          @ 020F8398
    .word    0xE3A06000          @ 020F839C
    .word    0xE590101C          @ 020F83A0
    .word    0xE1A02006          @ 020F83A4
    .word    0xE59104C8          @ 020F83A8
    .word    0xE5911014          @ 020F83AC
    .word    0xE1D112F8          @ 020F83B0
    .word    0xEBFE8A36          @ 020F83B4
    .word    0xE5950000          @ 020F83B8
    .word    0xE1A02006          @ 020F83BC
    .word    0xE590101C          @ 020F83C0
    .word    0xE59104CC          @ 020F83C4
    .word    0xE5911014          @ 020F83C8
    .word    0xE1D112FC          @ 020F83CC
    .word    0xEBFE8A2F          @ 020F83D0
    .word    0xE5950000          @ 020F83D4
    .word    0xE590101C          @ 020F83D8
    .word    0xE59104C8          @ 020F83DC
    .word    0xE5911014          @ 020F83E0
    .word    0xE1D112FA          @ 020F83E4
    .word    0xEBFE8A71          @ 020F83E8
    .word    0xE5950000          @ 020F83EC
    .word    0xE590101C          @ 020F83F0
    .word    0xE59104CC          @ 020F83F4
    .word    0xE5911014          @ 020F83F8
    .word    0xE1D112FE          @ 020F83FC
    .word    0xEBFE8A6B          @ 020F8400
    .word    0xE5950000          @ 020F8404
    .word    0xE590001C          @ 020F8408
    .word    0xE2800028          @ 020F840C
    .word    0xEBFF492C          @ 020F8410
    .word    0xE5950000          @ 020F8414
    .word    0xE590001C          @ 020F8418
    .word    0xE280002C          @ 020F841C
    .word    0xEBFF4928          @ 020F8420
    .word    0xE5950000          @ 020F8424
    .word    0xE590101C          @ 020F8428
    .word    0xE1D100FC          @ 020F842C
    .word    0xE3500000          @ 020F8430
    .word    0xBA00005D          @ 020F8434
    .word    0xE5910014          @ 020F8438
    .word    0xE3500000          @ 020F843C
    .word    0x0A00005A          @ 020F8440
    .word    0xE1D000FC          @ 020F8444
    .word    0xEBFED0E2          @ 020F8448
    .word    0xE5951000          @ 020F844C
    .word    0xE1A07000          @ 020F8450
    .hword   0x001C              @ 020F8454
loc_020F8456:
    b        loc_020F7F7C             @ 020F8456 91e5
    .hword   0x1061              @ 020F8458
loc_020F845A:
    b        loc_020F8B9E             @ 020F845A a0e3
    .word    0xE5900000          @ 020F845C
    .word    0xE3500001          @ 020F8460
    .word    0xE3A00020          @ 020F8464
    .word    0xE58D1064          @ 020F8468
    .word    0xE5CD007C          @ 020F846C
    .word    0xE5952000          @ 020F8470
    .word    0xE28D100C          @ 020F8474
    .word    0xE592001C          @ 020F8478
    .word    0x03A06001          @ 020F847C
    .word    0xE5900004          @ 020F8480
    .word    0xE2800001          @ 020F8484
    .word    0xE5CD007D          @ 020F8488
    .word    0xE592001C          @ 020F848C
    .word    0xE5900014          @ 020F8490
    .word    0xE1D000FC          @ 020F8494
    .word    0xEBFF403C          @ 020F8498
    .word    0xE3500000          @ 020F849C
    .word    0x11CD90BE          @ 020F84A0
    .word    0x11DD00FE          @ 020F84A4
    .word    0x11CD00BC          @ 020F84A8
    .word    0xE5971004          @ 020F84AC
    .word    0xE1D100F6          @ 020F84B0
    .word    0xE3500000          @ 020F84B4
    .word    0xBA00000E          @ 020F84B8
    .word    0xE1DD10FC          @ 020F84BC
    .word    0xE1DD00FE          @ 020F84C0
    .word    0xE28D4064          @ 020F84C4
    .word    0xE28110D0          @ 020F84C8
    .word    0xE2800040          @ 020F84CC
    .word    0xE58D1068          @ 020F84D0
    .word    0xE58D006C          @ 020F84D4
    .word    0xE5950000          @ 020F84D8
    .word    0xE590801C          @ 020F84DC
    .word    0xE58D9000          @ 020F84E0
    .word    0xE58D4004          @ 020F84E4
    .word    0xE5970004          @ 020F84E8
    .word    0xE1D830FC          @ 020F84EC
    .word    0xE1D010F6          @ 020F84F0
    .word    0xEA000010          @ 020F84F4
    .word    0xE1D100F0          @ 020F84F8
    .word    0xE3500000          @ 020F84FC
    .word    0xBA00002A          @ 020F8500
    .word    0xE1DD10FC          @ 020F8504
    .word    0xE1DD00FE          @ 020F8508
    .word    0xE28D4064          @ 020F850C
    .word    0xE28110D0          @ 020F8510
    .word    0xE28000A0          @ 020F8514
    .word    0xE58D1068          @ 020F8518
    .word    0xE58D006C          @ 020F851C
    .word    0xE5950000          @ 020F8520
    .word    0xE590801C          @ 020F8524
    .word    0xE58D9000          @ 020F8528
    .word    0xE58D4004          @ 020F852C
    .word    0xE5970004          @ 020F8530
    .word    0xE1D830FC          @ 020F8534
    .word    0xE1D010F0          @ 020F8538
    .word    0xE1A02006          @ 020F853C
    .word    0xE2880028          @ 020F8540
    .word    0xE20330FF          @ 020F8544
    .word    0xEBFF48A1          @ 020F8548
    .word    0xE5950000          @ 020F854C
    .word    0xE1A01009          @ 020F8550
    .word    0xE590001C          @ 020F8554
    .word    0xE5900028          @ 020F8558
    .word    0xEBFE33F3          @ 020F855C
    .word    0xE28000CF          @ 020F8560
    .word    0xE2801C06          @ 020F8564
    .word    0xE3A00024          @ 020F8568
    .word    0xE1DD30FC          @ 020F856C
    .word    0xE5CD007C          @ 020F8570
    .word    0xE1DD00FE          @ 020F8574
    .word    0xE28330D0          @ 020F8578
    .word    0xE58D3068          @ 020F857C
    .word    0xE28000A0          @ 020F8580
    .word    0xE58D006C          @ 020F8584
    .word    0xE5950000          @ 020F8588
    .word    0xE1A02006          @ 020F858C
    .word    0xE590001C          @ 020F8590
    .word    0xE58D9000          @ 020F8594
    .word    0xE58D4004          @ 020F8598
    .word    0xE1D030FA          @ 020F859C
    .word    0xE280002C          @ 020F85A0
    .word    0xE2833005          @ 020F85A4
    .word    0xE20330FF          @ 020F85A8
    .word    0xEBFF4888          @ 020F85AC
    .word    0xE5950000          @ 020F85B0
    .word    0xE590001C          @ 020F85B4
    .word    0xE5900018          @ 020F85B8
    .word    0xE3500000          @ 020F85BC
    .word    0x0A000001          @ 020F85C0
    .word    0xE12FFF30          @ 020F85C4
    .word    0xEA000089          @ 020F85C8
    .word    0xE3A07002          @ 020F85CC
    .hword   0x02E8              @ 020F85D0
loc_020F85D2:
    b        loc_020F8114             @ 020F85D2 9fe5
    .word    0xE1A01009          @ 020F85D4
    .word    0xE1A02009          @ 020F85D8
    .word    0xE1A03007          @ 020F85DC
    .word    0xEBFFFD00          @ 020F85E0
    .word    0xE59F02D8          @ 020F85E4
    .word    0xE1A02009          @ 020F85E8
    .word    0xE1A03007          @ 020F85EC
    .word    0xE3A01001          @ 020F85F0
    .word    0xEBFFFCFB          @ 020F85F4
    .word    0xE59F02C8          @ 020F85F8
    .word    0xE1A01007          @ 020F85FC
    .word    0xE1A02009          @ 020F8600
    .word    0xE1A03007          @ 020F8604
    .word    0xEBFFFCF6          @ 020F8608
    .word    0xE3A06003          @ 020F860C
    .word    0xE59F02B4          @ 020F8610
    .word    0xE1A01006          @ 020F8614
    .word    0xE1A02009          @ 020F8618
    .word    0xE1A03007          @ 020F861C
    .word    0xEBFFFCF0          @ 020F8620
    .word    0xE59F02A4          @ 020F8624
    .word    0xE3A01004          @ 020F8628
    .word    0xE1A02009          @ 020F862C
    .word    0xE1A03007          @ 020F8630
    .word    0xEBFFFCEB          @ 020F8634
    .word    0xE5950000          @ 020F8638
    .word    0xE3A04020          @ 020F863C
    .word    0xE590001C          @ 020F8640
    .word    0xE1A02006          @ 020F8644
    .word    0xE2800B01          @ 020F8648
    .word    0xE1C046B4          @ 020F864C
    .word    0xE5950000          @ 020F8650
    .word    0xE590001C          @ 020F8654
    .word    0xE2800B01          @ 020F8658
    .word    0xE1C096B6          @ 020F865C
    .word    0xE5950000          @ 020F8660
    .word    0xE590101C          @ 020F8664
    .word    0xE58D9000          @ 020F8668
    .word    0xE5910014          @ 020F866C
    .word    0xE2811054          @ 020F8670
    .word    0xE1D003F0          @ 020F8674
    .word    0xE2813B01          @ 020F8678
    .word    0xE1A01FC0          @ 020F867C
    .word    0xEBFEB2CC          @ 020F8680
    .word    0xE5950000          @ 020F8684
    .word    0xE1A02006          @ 020F8688
    .word    0xE590001C          @ 020F868C
    .word    0xE2800B01          @ 020F8690
    .word    0xE1C047B8          @ 020F8694
    .hword   0x0000              @ 020F8698
loc_020F869A:
    b        loc_020F81C8             @ 020F869A 95e5
    .word    0xE590001C          @ 020F869C
    .word    0xE2800B01          @ 020F86A0
    .word    0xE1C097BA          @ 020F86A4
    .word    0xE5950000          @ 020F86A8
    .word    0xE590101C          @ 020F86AC
    .word    0xE58D9000          @ 020F86B0
    .word    0xE5910014          @ 020F86B4
    .word    0xE2811068          @ 020F86B8
    .word    0xE1D003F2          @ 020F86BC
    .hword   0x3B01              @ 020F86C0
loc_020F86C2:
    b        loc_020F8BC8             @ 020F86C2 81e2
    .word    0xE1A01FC0          @ 020F86C4
    .word    0xEBFEB2BA          @ 020F86C8
    .word    0xE5950000          @ 020F86CC
    .word    0xE1A02006          @ 020F86D0
    .word    0xE590001C          @ 020F86D4
    .word    0xE2800B01          @ 020F86D8
    .word    0xE1C048BC          @ 020F86DC
    .word    0xE5950000          @ 020F86E0
    .word    0xE590001C          @ 020F86E4
loc_020F86E8:
    lsrs     r1, r0, #0xc             @ 020F86E8 010b
    b        loc_020F8BEE             @ 020F86EA 80e2
    .word    0xE1C098BE          @ 020F86EC
    .word    0xE5950000          @ 020F86F0
    .word    0xE590101C          @ 020F86F4
    .word    0xE58D9000          @ 020F86F8
    .word    0xE5910014          @ 020F86FC
    .word    0xE281107C          @ 020F8700
    .word    0xE1D003F4          @ 020F8704
    .word    0xE2813B01          @ 020F8708
loc_020F870C:
    subs     r0, r0, #7               @ 020F870C c01f
    b        loc_020F8A52             @ 020F870E a0e1
    .word    0xEBFEB2A8          @ 020F8710
    .word    0xE5950000          @ 020F8714
    .word    0xE1A02006          @ 020F8718
    .word    0xE590001C          @ 020F871C
    .word    0xE2800B01          @ 020F8720
    .word    0xE1C09AB0          @ 020F8724
    .word    0xE5950000          @ 020F8728
    .word    0xE590001C          @ 020F872C
    .word    0xE2800B01          @ 020F8730
    .word    0xE1C09AB2          @ 020F8734
    .word    0xE5950000          @ 020F8738
    .word    0xE590101C          @ 020F873C
    .word    0xE58D9000          @ 020F8740
    .word    0xE5910014          @ 020F8744
    .word    0xE28110D4          @ 020F8748
    .word    0xE1D003F6          @ 020F874C
loc_020F8750:
    subs     r3, #1                   @ 020F8750 013b
    b        loc_020F8C58             @ 020F8752 81e2
    .word    0xE1A01FC0          @ 020F8754
    .word    0xEBFEB296          @ 020F8758
    .word    0xE5950000          @ 020F875C
    .word    0xE1A02006          @ 020F8760
    .word    0xE590101C          @ 020F8764
    .word    0xE58D9000          @ 020F8768
    .word    0xE5910014          @ 020F876C
    .word    0xE28110DC          @ 020F8770
    .word    0xE1D003F8          @ 020F8774
    .word    0xE2813B01          @ 020F8778
    .word    0xE1A01FC0          @ 020F877C
    .word    0xEBFEB28C          @ 020F8780
    .word    0xE5950000          @ 020F8784
    .word    0xE59F1144          @ 020F8788
    .word    0xE590301C          @ 020F878C
    .word    0xE28320D4          @ 020F8790
    .word    0xE2830E49          @ 020F8794
    .word    0xE28330DC          @ 020F8798
    .word    0xE2822B01          @ 020F879C
    .word    0xE2833B01          @ 020F87A0
    .word    0xEBFC9800          @ 020F87A4
    .word    0xE5950000          @ 020F87A8
    .word    0xE3A01028          @ 020F87AC
    .word    0xE590001C          @ 020F87B0
    .word    0xE1A02007          @ 020F87B4
    .word    0xE2800B01          @ 020F87B8
    .word    0xE1C01BB4          @ 020F87BC
    .word    0xE5950000          @ 020F87C0
    .word    0xE590001C          @ 020F87C4
    .word    0xE2800B01          @ 020F87C8
    .word    0xE1C09BB6          @ 020F87CC
    .word    0xE5950000          @ 020F87D0
    .word    0xE590101C          @ 020F87D4
    .word    0xE58D9000          @ 020F87D8
    .word    0xE5910014          @ 020F87DC
    .word    0xE28110A4          @ 020F87E0
    .word    0xE1D003DD          @ 020F87E4
    .word    0xE2813B01          @ 020F87E8
    .word    0xE1A01FC0          @ 020F87EC
    .word    0xEBFEB270          @ 020F87F0
    .word    0xE59F50A4          @ 020F87F4
    .word    0xE3A0A000          @ 020F87F8
    .word    0xE3E06000          @ 020F87FC
    .word    0xE3A0B050          @ 020F8800
    .word    0xE3A04014          @ 020F8804
    .word    0xE000049A          @ 020F8808
loc_020F880C:
    asrs     r0, r0, #0x20            @ 020F880C 0010
    b        loc_020F833C             @ 020F880E 95e5
loc_020F8810:
    asrs     r4, r3, #0x20            @ 020F8810 1c10
    b        loc_020F8338             @ 020F8812 91e5
    .word    0xE0813000          @ 020F8814
    .word    0xE2832C03          @ 020F8818
    .word    0xE1D22FD0          @ 020F881C
    .word    0xE3520000          @ 020F8820
    .word    0x0A000016          @ 020F8824
    .word    0xE0080B9A          @ 020F8828
loc_020F882C:
    cmp      r3, #1                   @ 020F882C 012b
    b        loc_020F8D38             @ 020F882E 83e2
    .word    0xE1D230F2          @ 020F8830
    .word    0xE0811008          @ 020F8834
    .word    0xE1A02009          @ 020F8838
    .word    0xE1A03083          @ 020F883C
loc_020F8840:
    adds     r0, #1                   @ 020F8840 0130
    b        loc_020F8D4C             @ 020F8842 83e2
    .word    0xE5C13050          @ 020F8844
    .word    0xE5951000          @ 020F8848
    .word    0xE1A03009          @ 020F884C
    .word    0xE591701C          @ 020F8850
    .word    0xE287CE3F          @ 020F8854
    .word    0xE0871000          @ 020F8858
    .word    0xE2877030          @ 020F885C
    .word    0xE58D6000          @ 020F8860
    .word    0xE08C0000          @ 020F8864
    .word    0xE58D0004          @ 020F8868
    .word    0xE2810B01          @ 020F886C
    .word    0xE1D010F0          @ 020F8870
    .word    0xE0870008          @ 020F8874
    .word    0xEBFE427F          @ 020F8878
    .word    0xE0870008          @ 020F887C
loc_020F8880:
    cmp      r7, r0                   @ 020F8880 8742
    .hword   0xEBFE              @ 020F8882
    .word    0xE28A0001          @ 020F8884
    .word    0xE1A00800          @ 020F8888
    .word    0xE1A0A840          @ 020F888C
    .word    0xE35A000A          @ 020F8890
    .word    0xBAFFFFDB          @ 020F8894
    .word    0xE28DD0B8          @ 020F8898
    .word    0xE8BD8FF8          @ 020F889C

@ ======================================================================
@ sub_020F88A0  [thumb]  addr=0x020F88A0 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F88A0:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F88A0 94b5
    lsls     r3, r4, #8               @ 020F88A2 2302
    lsls     r2, r2, #0x1b            @ 020F88A4 d206
    movs     r0, r0                   @ 020F88A6 0000
    sub      sp, #0x1f0               @ 020F88A8 fcb0
    lsls     r5, r2, #8               @ 020F88AA 1502
    cbz      r0, #0x20f88b0           @ 020F88AC 00b1
    lsls     r5, r2, #8               @ 020F88AE 1502
    cbz      r0, #0x20f88b6           @ 020F88B0 08b1
    lsls     r5, r2, #8               @ 020F88B2 1502
    cbz      r0, #0x20f88bc           @ 020F88B4 10b1
    lsls     r5, r2, #8               @ 020F88B6 1502
    cbz      r4, #0x20f88c0           @ 020F88B8 14b1
    lsls     r5, r2, #8               @ 020F88BA 1502
    cbz      r4, #0x20f88c6           @ 020F88BC 1cb1
    lsls     r5, r2, #8               @ 020F88BE 1502
    cbz      r4, #0x20f88cc           @ 020F88C0 24b1
    lsls     r5, r2, #8               @ 020F88C2 1502
    cbz      r4, #0x20f88d4           @ 020F88C4 34b1
    lsls     r5, r2, #8               @ 020F88C6 1502
    cbz      r4, #0x20f88dc           @ 020F88C8 44b1
    lsls     r5, r2, #8               @ 020F88CA 1502
    cbz      r0, #0x20f88e4           @ 020F88CC 50b1
    lsls     r5, r2, #8               @ 020F88CE 1502
    cbz      r4, #0x20f88ea           @ 020F88D0 5cb1
    lsls     r5, r2, #8               @ 020F88D2 1502
    cbz      r4, #0x20f88f2           @ 020F88D4 6cb1
    lsls     r5, r2, #8               @ 020F88D6 1502

@ ======================================================================
@ thunk_020F88D8  [thumb]  addr=0x020F88D8 size=0x24C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F88D8:
    .thumb
    mvns     r0, r7                   @ 020F88D8 f843
    .hword   0xE92D              @ 020F88DA
    .word    0xE3A09000          @ 020F88DC
    .word    0xE3A08002          @ 020F88E0
    .word    0xE59F0224          @ 020F88E4
    .word    0xE1A01009          @ 020F88E8
    .word    0xE1A02009          @ 020F88EC
    .word    0xE1A03008          @ 020F88F0
    .word    0xEBFFFC3B          @ 020F88F4
    .word    0xE59F0214          @ 020F88F8
    .word    0xE1A02009          @ 020F88FC
    .word    0xE1A03008          @ 020F8900
    .word    0xE3A01001          @ 020F8904
    .word    0xEBFFFC36          @ 020F8908
    .word    0xE59F0204          @ 020F890C
    .word    0xE1A01008          @ 020F8910
    .word    0xE1A02009          @ 020F8914
    .word    0xE1A03008          @ 020F8918
    .word    0xEBFFFC31          @ 020F891C
    .word    0xE3A07003          @ 020F8920
    .word    0xE59F01F0          @ 020F8924
    .word    0xE1A01007          @ 020F8928
    .word    0xE1A02009          @ 020F892C
    .word    0xE1A03008          @ 020F8930
    .word    0xEBFFFC2B          @ 020F8934
    .word    0xE3A06004          @ 020F8938
    .word    0xE59F01DC          @ 020F893C
    .word    0xE1A01006          @ 020F8940
    .word    0xE1A02009          @ 020F8944
    .word    0xE1A03008          @ 020F8948
    .word    0xEBFFFC25          @ 020F894C
    .word    0xE59F41CC          @ 020F8950
    .word    0xE3A05020          @ 020F8954
    .word    0xE5940000          @ 020F8958
    .word    0xE1A02007          @ 020F895C
    .word    0xE590001C          @ 020F8960
    .word    0xE2800B01          @ 020F8964
    .word    0xE1C056B4          @ 020F8968
    .word    0xE5940000          @ 020F896C
    .word    0xE590001C          @ 020F8970
    .word    0xE2800B01          @ 020F8974
    .word    0xE1C096B6          @ 020F8978
    .word    0xE5940000          @ 020F897C
    .word    0xE590101C          @ 020F8980
    .word    0xE58D9000          @ 020F8984
    .word    0xE5910014          @ 020F8988
    .word    0xE2811054          @ 020F898C
    .word    0xE1D003F0          @ 020F8990
    .word    0xE2813B01          @ 020F8994
    .word    0xE1A01FC0          @ 020F8998
    .word    0xEBFEB205          @ 020F899C
    .word    0xE5940000          @ 020F89A0
    .word    0xE1A02007          @ 020F89A4
    .word    0xE590001C          @ 020F89A8
    .word    0xE2800B01          @ 020F89AC
    .word    0xE1C057B8          @ 020F89B0
    .word    0xE5940000          @ 020F89B4
    .word    0xE590001C          @ 020F89B8
    .word    0xE2800B01          @ 020F89BC
    .word    0xE1C097BA          @ 020F89C0
    .word    0xE5940000          @ 020F89C4
    .word    0xE590101C          @ 020F89C8
    .word    0xE58D9000          @ 020F89CC
    .word    0xE5910014          @ 020F89D0
    .word    0xE2811068          @ 020F89D4
    .word    0xE1D003F2          @ 020F89D8
    .word    0xE2813B01          @ 020F89DC
    .word    0xE1A01FC0          @ 020F89E0
    .word    0xEBFEB1F3          @ 020F89E4
    .word    0xE5940000          @ 020F89E8
    .word    0xE1A02007          @ 020F89EC
    .word    0xE590001C          @ 020F89F0
    .word    0xE2800B01          @ 020F89F4
    .word    0xE1C058BC          @ 020F89F8
    .word    0xE5940000          @ 020F89FC
    .word    0xE590001C          @ 020F8A00
    .word    0xE2800B01          @ 020F8A04
    .word    0xE1C098BE          @ 020F8A08
    .word    0xE5940000          @ 020F8A0C
    .word    0xE590101C          @ 020F8A10
    .word    0xE58D9000          @ 020F8A14
    .word    0xE5910014          @ 020F8A18
    .word    0xE281107C          @ 020F8A1C
    .word    0xE1D003F4          @ 020F8A20
    .word    0xE2813B01          @ 020F8A24
    .word    0xE1A01FC0          @ 020F8A28
    .word    0xEBFEB1E1          @ 020F8A2C
    .word    0xE5940000          @ 020F8A30
    .word    0xE3A01010          @ 020F8A34
    .word    0xE590001C          @ 020F8A38
    .word    0xE1A02006          @ 020F8A3C
    .word    0xE2800B01          @ 020F8A40
    .word    0xE1C01AB0          @ 020F8A44
    .word    0xE5940000          @ 020F8A48
    .word    0xE590001C          @ 020F8A4C
    .hword   0x0B01              @ 020F8A50
loc_020F8A52:
    b        loc_020F8F56             @ 020F8A52 80e2
    .word    0xE1C09AB2          @ 020F8A54
    .word    0xE5940000          @ 020F8A58
    .word    0xE590101C          @ 020F8A5C
    .word    0xE58D8000          @ 020F8A60
    .word    0xE5910014          @ 020F8A64
    .word    0xE28110D4          @ 020F8A68
    .word    0xE1D003DA          @ 020F8A6C
    .word    0xE2813B01          @ 020F8A70
    .word    0xE1A01FC0          @ 020F8A74
    .word    0xEBFEB1CE          @ 020F8A78
    .word    0xE5940000          @ 020F8A7C
    .word    0xE59F10A0          @ 020F8A80
    .word    0xE590201C          @ 020F8A84
    .word    0xE2820E49          @ 020F8A88
    .word    0xE28220D4          @ 020F8A8C
    .word    0xE2822B01          @ 020F8A90
    .word    0xEBFC9744          @ 020F8A94
    .word    0xE5940000          @ 020F8A98
    .word    0xE590001C          @ 020F8A9C
    .word    0xE5900014          @ 020F8AA0
    .word    0xE1D000FC          @ 020F8AA4
    .word    0xEBFECF4A          @ 020F8AA8
    .word    0xE3500000          @ 020F8AAC
    .word    0x08BD83F8          @ 020F8AB0
    .word    0xE5941000          @ 020F8AB4
    .word    0xE591101C          @ 020F8AB8
    .word    0xE2811B01          @ 020F8ABC
    .word    0xE1C19BB4          @ 020F8AC0
    .word    0xE5941000          @ 020F8AC4
    .word    0xE591101C          @ 020F8AC8
    .word    0xE2811B01          @ 020F8ACC
    .word    0xE1C19BB6          @ 020F8AD0
    .word    0xE5900000          @ 020F8AD4
    .word    0xE1D001B2          @ 020F8AD8
    .word    0xE1A00E80          @ 020F8ADC
    .word    0xE1A00EA0          @ 020F8AE0
    .word    0xE2800F83          @ 020F8AE4
    .word    0xE2800B02          @ 020F8AE8
    .word    0xEB003660          @ 020F8AEC
    .word    0xE5942000          @ 020F8AF0
    .word    0xE59F1030          @ 020F8AF4
    .word    0xE592301C          @ 020F8AF8
    .word    0xE1A02000          @ 020F8AFC
    .word    0xE28300A4          @ 020F8B00
    .word    0xE2800B01          @ 020F8B04
    .word    0xEBFC9727          @ 020F8B08
    .word    0xE8BD83F8          @ 020F8B0C
    .word    0x0215B174          @ 020F8B10
    .word    0x0215B184          @ 020F8B14
    .word    0x0215B194          @ 020F8B18
    .word    0x0215B1A0          @ 020F8B1C
    .word    0x0215B1AC          @ 020F8B20 | ptr to string "Type"

@ ======================================================================
@ sub_020F8B24  [thumb]  addr=0x020F8B24 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F8B24:
    .thumb
    push     {r2, r4, r7, lr}         @ 020F8B24 94b5
    lsls     r3, r4, #8               @ 020F8B26 2302
    cbz      r4, #0x20f8b58           @ 020F8B28 b4b1
    lsls     r5, r2, #8               @ 020F8B2A 1502
    cbz      r0, #0x20f8b5e           @ 020F8B2C b8b1
    lsls     r5, r2, #8               @ 020F8B2E 1502

@ ======================================================================
@ sub_020F8B30  [thumb]  addr=0x020F8B30 size=0x3EC  category=unknown
@   - References strings: "9999/9999"
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F8B30:
    .thumb
    ldr      r7, [pc, #0x3e0]         @ 020F8B30 f84f | string "9999/9999"
    .hword   0xE92D              @ 020F8B32
    .word    0xE24DD070          @ 020F8B34
    .word    0xE1A07001          @ 020F8B38
    .word    0xE1A08000          @ 020F8B3C
    .word    0xE3A02000          @ 020F8B40
    .word    0xE3E01000          @ 020F8B44
    .word    0xE0880102          @ 020F8B48
    .word    0xE2822001          @ 020F8B4C
    .word    0xE5801004          @ 020F8B50
    .word    0xE3520005          @ 020F8B54
    .word    0xBAFFFFFA          @ 020F8B58
    .word    0xE3A02000          @ 020F8B5C
    .word    0xE1A01002          @ 020F8B60
    .word    0xE0880102          @ 020F8B64
    .word    0xE2822001          @ 020F8B68
    .word    0xE5801018          @ 020F8B6C
    .word    0xE3520004          @ 020F8B70
    .word    0xBAFFFFFA          @ 020F8B74
    .word    0xE3A04001          @ 020F8B78
    .word    0xE3A05000          @ 020F8B7C
    .word    0xE0880101          @ 020F8B80
    .word    0xE2811001          @ 020F8B84
    .word    0xE5805028          @ 020F8B88
    .word    0xE3510002          @ 020F8B8C
    .word    0xBAFFFFFA          @ 020F8B90
    .word    0xE5D76010          @ 020F8B94
    .word    0xE5D73012          @ 020F8B98
    .hword   0x2011              @ 020F8B9C
loc_020F8B9E:
    b        loc_020F8750             @ 020F8B9E d7e5
    .word    0xE3A01064          @ 020F8BA0
    .word    0xE2869001          @ 020F8BA4
    .word    0xE597A000          @ 020F8BA8
    .word    0xE5970004          @ 020F8BAC
    .word    0xE3A06004          @ 020F8BB0
    .word    0xE58DA004          @ 020F8BB4
    .word    0xE5CD900C          @ 020F8BB8
    .word    0xE58D6010          @ 020F8BBC
    .word    0xE5CD301C          @ 020F8BC0
    .word    0xE5CD201D          @ 020F8BC4
loc_020F8BC8:
    asrs     r0, r4, #0x20            @ 020F8BC8 2010
    b        loc_020F86E8             @ 020F8BCA 8de5
    .word    0xE58D1024          @ 020F8BCC
    .word    0xE3500000          @ 020F8BD0
    .word    0x1A000009          @ 020F8BD4
    .word    0xE5971008          @ 020F8BD8
    .word    0xE597000C          @ 020F8BDC
    .word    0xE2812018          @ 020F8BE0
    .word    0xE2801010          @ 020F8BE4
    .word    0xE28D0004          @ 020F8BE8
    .hword   0x5008              @ 020F8BEC
loc_020F8BEE:
    b        loc_020F870C             @ 020F8BEE 8de5
    .word    0xE58D2014          @ 020F8BF0
    .word    0xE58D1018          @ 020F8BF4
    .word    0xEBFE880B          @ 020F8BF8
    .word    0xE5880028          @ 020F8BFC
    .word    0xE5970004          @ 020F8C00
    .word    0xE3500000          @ 020F8C04
    .word    0x1A000009          @ 020F8C08
    .word    0xE5971008          @ 020F8C0C
    .word    0xE597000C          @ 020F8C10
    .word    0xE2812050          @ 020F8C14
    .word    0xE2801010          @ 020F8C18
    .word    0xE28D0004          @ 020F8C1C
    .word    0xE58D4008          @ 020F8C20
    .word    0xE58D2014          @ 020F8C24
    .word    0xE58D1018          @ 020F8C28
    .word    0xEBFE87FE          @ 020F8C2C
    .word    0xE588002C          @ 020F8C30
    .word    0xE5970000          @ 020F8C34
    .word    0xE5D71011          @ 020F8C38
    .word    0xE3500000          @ 020F8C3C
    .word    0xE5D73012          @ 020F8C40
    .word    0xE5979008          @ 020F8C44
    .word    0xE597200C          @ 020F8C48
    .word    0xE289A040          @ 020F8C4C
    .word    0xE3A06000          @ 020F8C50
    .word    0xE282E010          @ 020F8C54
loc_020F8C58:
    movs     r0, r2                   @ 020F8C58 1000
    b        loc_020F880C             @ 020F8C5A d7e5
    .word    0xE3A0C019          @ 020F8C5C
    .word    0xE5CD3064          @ 020F8C60
    .word    0xE2802002          @ 020F8C64
    .word    0xE3A00065          @ 020F8C68
    .word    0x13A06001          @ 020F8C6C
    .hword   0x1065              @ 020F8C70
loc_020F8C72:
    b        loc_020F8810             @ 020F8C72 cde5
    .word    0xE3A0B037          @ 020F8C74
    .word    0xE58D004C          @ 020F8C78
    .word    0xE28D904C          @ 020F8C7C
    .word    0xE1A0000B          @ 020F8C80
    .word    0xE1A01006          @ 020F8C84
    .word    0xE1A03005          @ 020F8C88
    .word    0xE58DA050          @ 020F8C8C
    .word    0xE58DE054          @ 020F8C90
    .word    0xE58DC05C          @ 020F8C94
    .word    0xE20220FF          @ 020F8C98
    .word    0xE58D9000          @ 020F8C9C
    .word    0xEBFE2F41          @ 020F8CA0
    .word    0xE5880004          @ 020F8CA4
    .word    0xE5D72010          @ 020F8CA8
    .word    0xE5971008          @ 020F8CAC
    .word    0xE597300C          @ 020F8CB0
    .word    0xE2811050          @ 020F8CB4
    .word    0xE2833010          @ 020F8CB8
    .word    0xE2822002          @ 020F8CBC
    .word    0xE58D1050          @ 020F8CC0
    .word    0xE58D3054          @ 020F8CC4
    .word    0xE58D405C          @ 020F8CC8
    .word    0xE20220FF          @ 020F8CCC
    .word    0xE1A0000B          @ 020F8CD0
    .word    0xE1A01006          @ 020F8CD4
    .word    0xE1A03005          @ 020F8CD8
    .word    0xE58D9000          @ 020F8CDC
    .word    0xEBFE2F31          @ 020F8CE0
    .word    0xE5971004          @ 020F8CE4
    .word    0xE5880008          @ 020F8CE8
    .word    0xE3510002          @ 020F8CEC
    .word    0x0A00000F          @ 020F8CF0
    .word    0xE5D70010          @ 020F8CF4
loc_020F8CF8:
    movs     r0, #8                   @ 020F8CF8 0820
    b        loc_020F882C             @ 020F8CFA 97e5
    .word    0xE597100C          @ 020F8CFC
    .word    0xE2824050          @ 020F8D00
    .word    0xE2812010          @ 020F8D04
    .word    0xE2800002          @ 020F8D08
    .word    0xE1A01006          @ 020F8D0C
    .word    0xE1A03005          @ 020F8D10
    .word    0xE58D4050          @ 020F8D14
    .word    0xE58D2054          @ 020F8D18
    .word    0xE58D505C          @ 020F8D1C
    .word    0xE20020FF          @ 020F8D20
    .word    0xE3A0002D          @ 020F8D24
    .word    0xE58D9000          @ 020F8D28
    .word    0xEBFE2F1E          @ 020F8D2C
    .word    0xE588000C          @ 020F8D30
    .word    0xE5970004          @ 020F8D34
loc_020F8D38:
    str      r1, [r0, r0]             @ 020F8D38 0150
    b        loc_020F947E             @ 020F8D3A a0e3
    .word    0xE3500000          @ 020F8D3C
    .word    0xE3A04000          @ 020F8D40
    .word    0x1A000010          @ 020F8D44
    .word    0xE5D70010          @ 020F8D48
loc_020F8D4C:
    movs     r0, #8                   @ 020F8D4C 0820
    b        loc_020F8880             @ 020F8D4E 97e5
    .word    0xE597100C          @ 020F8D50
    .word    0xE282A008          @ 020F8D54
    .word    0xE2812010          @ 020F8D58
    .word    0xE1A03004          @ 020F8D5C
    .word    0xE2800003          @ 020F8D60
    .word    0xE58D2054          @ 020F8D64
    .word    0xE20020FF          @ 020F8D68
    .word    0xE28D904C          @ 020F8D6C
    .word    0xE1A01006          @ 020F8D70
    .word    0xE58DA050          @ 020F8D74
    .word    0xE58D305C          @ 020F8D78
    .word    0xE3A00039          @ 020F8D7C
    .word    0xE58D9000          @ 020F8D80
    .word    0xEBFE2F08          @ 020F8D84
    .word    0xE5880010          @ 020F8D88
    .word    0xE5970004          @ 020F8D8C
    .word    0xE3500000          @ 020F8D90
    .word    0x1A000010          @ 020F8D94
    .word    0xE5D70010          @ 020F8D98
    .word    0xE5972008          @ 020F8D9C
    .word    0xE597100C          @ 020F8DA0
    .word    0xE2823040          @ 020F8DA4
    .word    0xE2812010          @ 020F8DA8
    .word    0xE58D3050          @ 020F8DAC
    .word    0xE2800003          @ 020F8DB0
    .word    0xE58D2054          @ 020F8DB4
    .word    0xE20020FF          @ 020F8DB8
    .word    0xE28D904C          @ 020F8DBC
    .word    0xE58D505C          @ 020F8DC0
    .word    0xE1A01006          @ 020F8DC4
    .word    0xE3A00039          @ 020F8DC8
    .word    0xE3A03000          @ 020F8DCC
    .word    0xE58D9000          @ 020F8DD0
    .word    0xEBFE2EF4          @ 020F8DD4
    .word    0xE5880014          @ 020F8DD8
    .word    0xE5D7A010          @ 020F8DDC
    .word    0xE5D79012          @ 020F8DE0
    .word    0xE5D76011          @ 020F8DE4
    .word    0xE597C000          @ 020F8DE8
    .word    0xE5972008          @ 020F8DEC
    .word    0xE597100C          @ 020F8DF0
    .word    0xE3A0B008          @ 020F8DF4
    .word    0xE3A03002          @ 020F8DF8
    .word    0xE28D0028          @ 020F8DFC
    .word    0xE58DC028          @ 020F8E00
    .word    0xE58D402C          @ 020F8E04
    .word    0xE58DA048          @ 020F8E08
    .word    0xE58D9040          @ 020F8E0C
    .word    0xE58D6044          @ 020F8E10
    .word    0xE58D3030          @ 020F8E14
    .word    0xE58DB034          @ 020F8E18
    .word    0xE58D2038          @ 020F8E1C
    .word    0xE58D103C          @ 020F8E20
    .word    0xEBFE5255          @ 020F8E24
    .word    0xE1A01004          @ 020F8E28
    .word    0xE5880018          @ 020F8E2C
    .word    0xEBFE528E          @ 020F8E30
    .word    0xE5970004          @ 020F8E34
    .word    0xE3500002          @ 020F8E38
    .word    0x0A00000C          @ 020F8E3C
    .word    0xE5971008          @ 020F8E40
    .word    0xE597000C          @ 020F8E44
    .word    0xE2812068          @ 020F8E48
    .word    0xE2801006          @ 020F8E4C
    .word    0xE28D0028          @ 020F8E50
    .word    0xE58D5030          @ 020F8E54
    .word    0xE58D4034          @ 020F8E58
    .word    0xE58D2038          @ 020F8E5C
    .word    0xE58D103C          @ 020F8E60
    .word    0xEBFE5245          @ 020F8E64
    .word    0xE59F10A0          @ 020F8E68
    .word    0xE588001C          @ 020F8E6C
    .word    0xEBFE529A          @ 020F8E70
    .word    0xE5970004          @ 020F8E74
    .word    0xE3500000          @ 020F8E78
    .word    0x1A00000C          @ 020F8E7C
    .word    0xE5971008          @ 020F8E80
    .word    0xE597000C          @ 020F8E84
    .word    0xE2812014          @ 020F8E88
    .word    0xE2801018          @ 020F8E8C
    .word    0xE28D0028          @ 020F8E90
    .word    0xE58D4030          @ 020F8E94
    .word    0xE58D5034          @ 020F8E98
    .word    0xE58D2038          @ 020F8E9C
    .word    0xE58D103C          @ 020F8EA0
    .word    0xEBFE5235          @ 020F8EA4
    .word    0xE59F1064          @ 020F8EA8
    .word    0xE5880020          @ 020F8EAC
    .word    0xEBFE528A          @ 020F8EB0
    .word    0xE5970004          @ 020F8EB4
    .word    0xE3500000          @ 020F8EB8
    .word    0x1A00000C          @ 020F8EBC
    .word    0xE5971008          @ 020F8EC0
    .word    0xE597000C          @ 020F8EC4
    .word    0xE281204C          @ 020F8EC8
    .word    0xE2801018          @ 020F8ECC
    .word    0xE28D0028          @ 020F8ED0
    .word    0xE58D4030          @ 020F8ED4
    .word    0xE58D5034          @ 020F8ED8
    .word    0xE58D2038          @ 020F8EDC
    .word    0xE58D103C          @ 020F8EE0
    .word    0xEBFE5225          @ 020F8EE4
    .word    0xE59F1028          @ 020F8EE8
    .word    0xE5880024          @ 020F8EEC
    .word    0xEBFE527A          @ 020F8EF0
    .word    0xE3A01000          @ 020F8EF4
    .word    0xE1A00008          @ 020F8EF8
    .word    0xE2412001          @ 020F8EFC
    .word    0xEB00002C          @ 020F8F00
    .word    0xE3A00001          @ 020F8F04
    .word    0xE28DD070          @ 020F8F08
    .word    0xE8BD8FF8          @ 020F8F0C
    .word    0x0215B1BC          @ 020F8F10
    .word    0x0215B1C0          @ 020F8F14 | ptr to string "9999/9999"
    .word    0x0215B1CC          @ 020F8F18 | ptr to string "9999/9999"

@ ======================================================================
@ sub_020F8F1C  [arm]  addr=0x020F8F1C size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 5 known site(s)
@ ======================================================================
sub_020F8F1C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F8F1C f8402de9
    mov      r5, #0                   @ 020F8F20 0050a0e3
    mov      r4, r0                   @ 020F8F24 0040a0e1
    mov      r7, r5                   @ 020F8F28 0570a0e1
    mvn      r6, #0                   @ 020F8F2C 0060e0e3

@ ======================================================================
@ sub_020F8F30  [arm]  addr=0x020F8F30 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020F8F30
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F8F30:
    .arm
    add      r0, r4, r7, lsl #2       @ 020F8F30 070184e0
    ldr      r0, [r0, #4]             @ 020F8F34 040090e5
    cmp      r0, r6                   @ 020F8F38 060050e1
    beq      loc_020F8F4C             @ 020F8F3C 0200000a
    bl       obj_destroy              @ 020F8F40 972ffeeb
    add      r0, r4, r7, lsl #2       @ 020F8F44 070184e0
    str      r6, [r0, #4]             @ 020F8F48 046080e5
loc_020F8F4C:
    add      r7, r7, #1               @ 020F8F4C 017087e2
    cmp      r7, #5                   @ 020F8F50 050057e3
    blt      sub_020F8F30             @ 020F8F54 f5ffffba
    .thumb
    str      r0, [r0]                 @ 020F8F58 0060
    b        loc_020F969E             @ 020F8F5A a0e3
    .word    0xE0840106          @ 020F8F5C
    .word    0xE5900018          @ 020F8F60
    .word    0xE3500000          @ 020F8F64
    .word    0x0A000002          @ 020F8F68
    .word    0xEBFE5218          @ 020F8F6C
    .word    0xE0840106          @ 020F8F70
    .word    0xE5805018          @ 020F8F74
    .word    0xE2866001          @ 020F8F78
    .word    0xE3560004          @ 020F8F7C
    .word    0xBAFFFFF5          @ 020F8F80
    .word    0xE3A06000          @ 020F8F84
    .word    0xE0840106          @ 020F8F88
    .word    0xE5900028          @ 020F8F8C
    .word    0xE3500000          @ 020F8F90
    .word    0x0A000002          @ 020F8F94
    .word    0xEBFE8732          @ 020F8F98
    .word    0xE0840106          @ 020F8F9C
    .word    0xE5805028          @ 020F8FA0
    .word    0xE2866001          @ 020F8FA4
    .word    0xE3560002          @ 020F8FA8
    .word    0xBAFFFFF5          @ 020F8FAC
    .word    0xE3A00001          @ 020F8FB0
    .word    0xE8BD80F8          @ 020F8FB4

@ ======================================================================
@ sub_020F8FB8  [arm]  addr=0x020F8FB8 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F9090, sub_020F900C, species_get_info, sub_02106474
@   - Called from 6 known site(s)
@ ======================================================================
sub_020F8FB8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F8FB8 f84f2de9
    sub      sp, sp, #0x18            @ 020F8FBC 18d04de2
    movs     r5, r1                   @ 020F8FC0 0150b0e1
    mov      sl, r0                   @ 020F8FC4 00a0a0e1
    mov      r4, r2                   @ 020F8FC8 0240a0e1
    bne      loc_020F8FDC             @ 020F8FCC 0200001a
    cmp      r4, #0                   @ 020F8FD0 000054e3
    movlt    sb, #0                   @ 020F8FD4 0090a0b3
    blt      sub_020F9090             @ 020F8FD8 2c0000ba
loc_020F8FDC:
    cmp      r5, #0                   @ 020F8FDC 000055e3
    addne    r0, r5, #0xe             @ 020F8FE0 0e008512
    strne    r0, [sp]                 @ 020F8FE4 00008d15
    mov      sb, #1                   @ 020F8FE8 0190a0e3
    cmp      r4, #0                   @ 020F8FEC 000054e3
    blt      sub_020F900C             @ 020F8FF0 050000ba
    mov      r0, r4                   @ 020F8FF4 0400a0e1
    bl       species_get_info         @ 020F8FF8 f6cdfeeb
    ldr      r0, [r0, #4]             @ 020F8FFC 040090e5
    ldrsh    r0, [r0, #0xe]           @ 020F9000 fe00d0e1
    bl       sub_02106474             @ 020F9004 1a3500eb
    str      r0, [sp]                 @ 020F9008 00008de5

@ ======================================================================
@ sub_020F900C  [arm]  addr=0x020F900C size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020F9090
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F900C:
    .arm
    cmp      r5, #0                   @ 020F900C 000055e3
    beq      loc_020F9054             @ 020F9010 0f00000a
    ldrsh    r0, [r5, #0xc]           @ 020F9014 fc00d5e1
    bl       species_get_info         @ 020F9018 eecdfeeb
    ldr      r1, [r0]                 @ 020F901C 001090e5
    ldrsb    r0, [r5, #0x3c]          @ 020F9020 dc03d5e1
    ldrsh    r7, [r5, #0x28]          @ 020F9024 f872d5e1
    ldrsh    r8, [r5, #0x2c]          @ 020F9028 fc82d5e1
    str      r0, [sp, #0xc]           @ 020F902C 0c008de5
    ldrsb    r0, [r1, #2]             @ 020F9030 d200d1e1
    str      r0, [sp, #0x14]          @ 020F9034 14008de5
    ldrsb    r0, [r1, #3]             @ 020F9038 d300d1e1
    str      r0, [sp, #0x10]          @ 020F903C 10008de5
    ldrsh    r0, [r5, #0x2a]          @ 020F9040 fa02d5e1
    str      r0, [sp, #8]             @ 020F9044 08008de5
    ldrsh    r0, [r5, #0x2e]          @ 020F9048 fe02d5e1
    str      r0, [sp, #4]             @ 020F904C 04008de5
    b        sub_020F9090             @ 020F9050 0e0000ea
loc_020F9054:
    cmp      r4, #0                   @ 020F9054 000054e3
    blt      sub_020F9090             @ 020F9058 0c0000ba
    mov      r0, r4                   @ 020F905C 0400a0e1
    bl       species_get_info         @ 020F9060 dccdfeeb
    ldr      r1, [r0]                 @ 020F9064 001090e5
    ldrsb    r0, [r1, #2]             @ 020F9068 d200d1e1
    ldrsh    r7, [r1, #6]             @ 020F906C f670d1e1
    ldrsh    r8, [r1, #8]             @ 020F9070 f880d1e1
    str      r0, [sp, #0x14]          @ 020F9074 14008de5
    ldrsb    r0, [r1, #3]             @ 020F9078 d300d1e1
    str      r7, [sp, #8]             @ 020F907C 08708de5
    str      r8, [sp, #4]             @ 020F9080 04808de5
    str      r0, [sp, #0x10]          @ 020F9084 10008de5
    ldrsb    r0, [r1, #5]             @ 020F9088 d500d1e1
    str      r0, [sp, #0xc]           @ 020F908C 0c008de5

@ ======================================================================
@ sub_020F9090  [arm]  addr=0x020F9090 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F9090:
    .arm
    mov      fp, #2                   @ 020F9090 02b0a0e3
    mov      r6, #0                   @ 020F9094 0060a0e3
    mov      r5, fp                   @ 020F9098 0b50a0e1
    mvn      r4, #0                   @ 020F909C 0040e0e3

@ ======================================================================
@ sub_020F90A0  [arm]  addr=0x020F90A0 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_clear, obj_flags_set, sub_020F90A0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F90A0:
    .arm
    add      r0, sl, r6, lsl #2       @ 020F90A0 06018ae0
    ldr      r0, [r0, #4]             @ 020F90A4 040090e5
    cmp      r0, r4                   @ 020F90A8 040050e1
    beq      loc_020F90CC             @ 020F90AC 0600000a
    cmp      sb, #0                   @ 020F90B0 000059e3
    beq      loc_020F90C4             @ 020F90B4 0200000a
    mov      r1, r5                   @ 020F90B8 0510a0e1
    bl       obj_flags_clear          @ 020F90BC fa2ffeeb
    b        loc_020F90CC             @ 020F90C0 010000ea
loc_020F90C4:
    mov      r1, fp                   @ 020F90C4 0b10a0e1
    bl       obj_flags_set            @ 020F90C8 ed2ffeeb
loc_020F90CC:
    add      r6, r6, #1               @ 020F90CC 016086e2
    cmp      r6, #5                   @ 020F90D0 050056e3
    blt      sub_020F90A0             @ 020F90D4 f1ffffba
    mov      r4, #0                   @ 020F90D8 0040a0e3

@ ======================================================================
@ sub_020F90DC  [arm]  addr=0x020F90DC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208D9A4, sub_020F90DC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F90DC:
    .arm
    add      r0, sl, r4, lsl #2       @ 020F90DC 04018ae0
    ldr      r0, [r0, #0x18]          @ 020F90E0 180090e5
    cmp      r0, #0                   @ 020F90E4 000050e3
    beq      loc_020F90F4             @ 020F90E8 0100000a
    mov      r1, sb                   @ 020F90EC 0910a0e1
    bl       sub_0208D9A4             @ 020F90F0 2b52feeb
loc_020F90F4:
    add      r4, r4, #1               @ 020F90F4 014084e2
    cmp      r4, #4                   @ 020F90F8 040054e3
    blt      sub_020F90DC             @ 020F90FC f6ffffba
    mov      r4, #0                   @ 020F9100 0040a0e3

@ ======================================================================
@ sub_020F9104  [arm]  addr=0x020F9104 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AE04, sub_020F9104
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F9104:
    .arm
    add      r0, sl, r4, lsl #2       @ 020F9104 04018ae0
    ldr      r0, [r0, #0x28]          @ 020F9108 280090e5
    cmp      r0, #0                   @ 020F910C 000050e3
    beq      loc_020F911C             @ 020F9110 0100000a
    mov      r1, sb                   @ 020F9114 0910a0e1
    bl       sub_0209AE04             @ 020F9118 3987feeb
loc_020F911C:
    add      r4, r4, #1               @ 020F911C 014084e2
    cmp      r4, #2                   @ 020F9120 020054e3
    blt      sub_020F9104             @ 020F9124 f6ffffba
    cmp      sb, #0                   @ 020F9128 000059e3
    addeq    sp, sp, #0x18            @ 020F912C 18d08d02
    .thumb
loc_020F9130:
    movs     r1, r0                   @ 020F9130 0100
    lsls     r0, r4, #0xe             @ 020F9132 a003
    ldrh     r0, [r7, #0x3e]          @ 020F9134 f88f
    lsrs     r5, r7, #2               @ 020F9136 bd08
    movs     r0, r3                   @ 020F9138 1800
    b        loc_020F8C72             @ 020F913A 9ae5
    .word    0xE3500000          @ 020F913C
    .word    0x0A000001          @ 020F9140
    .word    0xE59D1000          @ 020F9144
    .word    0xEBFE5200          @ 020F9148
    .word    0xE59A0004          @ 020F914C
    .word    0xE3700001          @ 020F9150
    .word    0x0A000005          @ 020F9154
    .word    0xE59D0014          @ 020F9158
    .word    0xE3A01000          @ 020F915C
    .word    0xEB0033C0          @ 020F9160
    .word    0xE1A01000          @ 020F9164
    .word    0xE59A0004          @ 020F9168
    .word    0xEBFE2F63          @ 020F916C
    .word    0xE59A0008          @ 020F9170
    .word    0xE3700001          @ 020F9174
    .word    0x0A000005          @ 020F9178
    .word    0xE59D0010          @ 020F917C
    .word    0xE3A01000          @ 020F9180
    .word    0xEB0033A3          @ 020F9184
loc_020F9188:
    asrs     r0, r0, #0x20            @ 020F9188 0010
    b        loc_020F94CE             @ 020F918A a0e1
    .word    0xE59A0008          @ 020F918C
    .word    0xEBFE2F5A          @ 020F9190
    .word    0xE59A001C          @ 020F9194
    .word    0xE3500000          @ 020F9198
    .word    0x0A000002          @ 020F919C
    .word    0xE59F1090          @ 020F91A0
    .word    0xE59D200C          @ 020F91A4
    .word    0xEBFE51CC          @ 020F91A8
    .word    0xE59A0028          @ 020F91AC
    .word    0xE3500000          @ 020F91B0
    .word    0x0A000005          @ 020F91B4
    .hword   0x1008              @ 020F91B8
loc_020F91BA:
    b        loc_020F8CF8             @ 020F91BA 9de5
    .word    0xEBFE86FC          @ 020F91BC
    .word    0xE59A0028          @ 020F91C0
    .word    0xE1A01007          @ 020F91C4
    .word    0xE3A02000          @ 020F91C8
    .word    0xEBFE86B0          @ 020F91CC
    .word    0xE59A0020          @ 020F91D0
    .word    0xE3500000          @ 020F91D4
    .word    0x0A000003          @ 020F91D8
    .word    0xE59F1058          @ 020F91DC
    .word    0xE59D3008          @ 020F91E0
    .word    0xE1A02007          @ 020F91E4
    .word    0xEBFE51BC          @ 020F91E8
    .word    0xE59A002C          @ 020F91EC
    .word    0xE3500000          @ 020F91F0
    .word    0x0A000005          @ 020F91F4
    .word    0xE59D1004          @ 020F91F8
    .word    0xEBFE86EC          @ 020F91FC
    .word    0xE59A002C          @ 020F9200
    .word    0xE1A01008          @ 020F9204
    .word    0xE3A02000          @ 020F9208
    .word    0xEBFE86A0          @ 020F920C
    .word    0xE59A0024          @ 020F9210
    .word    0xE3500000          @ 020F9214
    .word    0x0A000003          @ 020F9218
    .word    0xE59F101C          @ 020F921C
    .word    0xE59D3004          @ 020F9220
    .word    0xE1A02008          @ 020F9224
    .word    0xEBFE51AC          @ 020F9228
    .word    0xE3A00001          @ 020F922C
    .word    0xE28DD018          @ 020F9230
    .word    0xE8BD8FF8          @ 020F9234
    .word    0x0215B1D8          @ 020F9238
    .word    0x0215B1DC          @ 020F923C | ptr to string "%4d/%4d"
    .word    0x0215B1E4          @ 020F9240 | ptr to string "%4d/%4d"

@ ======================================================================
@ sub_020F9244  [arm]  addr=0x020F9244 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F9244:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020F9244 f8432de9
    mov      r7, #0x10                @ 020F9248 1070a0e3
    mov      r5, r0                   @ 020F924C 0050a0e1
    mov      r4, r1                   @ 020F9250 0140a0e1
    mov      sb, #0                   @ 020F9254 0090a0e3
    mov      r8, r7                   @ 020F9258 0780a0e1
    mvn      r6, #0                   @ 020F925C 0060e0e3

@ ======================================================================
@ sub_020F9260  [arm]  addr=0x020F9260 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F9260
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F9260:
    .arm
    add      r0, r5, sb, lsl #2       @ 020F9260 090185e0
    ldr      r0, [r0, #4]             @ 020F9264 040090e5
    cmp      r0, r6                   @ 020F9268 060050e1
    beq      loc_020F928C             @ 020F926C 0600000a
    cmp      r4, #0                   @ 020F9270 000054e3
    .thumb
loc_020F9274:
    movs     r2, r0                   @ 020F9274 0200
    lsrs     r0, r0, #8               @ 020F9276 000a
    asrs     r0, r1, #0x20            @ 020F9278 0810
    b        loc_020F95BE             @ 020F927A a0e1
    .word    0xEBFE2F80          @ 020F927C
    .word    0xEA000001          @ 020F9280
    .word    0xE1A01007          @ 020F9284
    .word    0xEBFE2F87          @ 020F9288
    .arm
loc_020F928C:
    add      sb, sb, #1               @ 020F928C 019089e2
    cmp      sb, #5                   @ 020F9290 050059e3
    blt      sub_020F9260             @ 020F9294 f1ffffba
    mov      r6, #0                   @ 020F9298 0060a0e3

@ ======================================================================
@ sub_020F929C  [arm]  addr=0x020F929C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208D9E0, sub_020F929C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F929C:
    .arm
    add      r0, r5, r6, lsl #2       @ 020F929C 060185e0
    ldr      r0, [r0, #0x18]          @ 020F92A0 180090e5
    cmp      r0, #0                   @ 020F92A4 000050e3
    beq      loc_020F92B4             @ 020F92A8 0100000a
    mov      r1, r4                   @ 020F92AC 0410a0e1
    bl       sub_0208D9E0             @ 020F92B0 ca51feeb
loc_020F92B4:
    add      r6, r6, #1               @ 020F92B4 016086e2
    cmp      r6, #4                   @ 020F92B8 040056e3
    blt      sub_020F929C             @ 020F92BC f6ffffba
    mov      r6, #0                   @ 020F92C0 0060a0e3

@ ======================================================================
@ sub_020F92C4  [arm]  addr=0x020F92C4 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AE40, sub_020F92C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F92C4:
    .arm
    add      r0, r5, r6, lsl #2       @ 020F92C4 060185e0
    ldr      r0, [r0, #0x28]          @ 020F92C8 280090e5
    cmp      r0, #0                   @ 020F92CC 000050e3
    beq      loc_020F92DC             @ 020F92D0 0100000a
    mov      r1, r4                   @ 020F92D4 0410a0e1
    bl       sub_0209AE40             @ 020F92D8 d886feeb
loc_020F92DC:
    add      r6, r6, #1               @ 020F92DC 016086e2
    cmp      r6, #2                   @ 020F92E0 020056e3
    blt      sub_020F92C4             @ 020F92E4 f6ffffba
    .thumb
    movs     r1, r0                   @ 020F92E8 0100
    b        loc_020F9A2E             @ 020F92EA a0e3
    .word    0xE8BD83F8          @ 020F92EC

@ ======================================================================
@ backup_020F92F0  [arm]  addr=0x020F92F0 size=0x74  category=backup (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02010918, sub_0209C358, thunk_0200FCC8, backup_0201086C
@   - Called from 0 known site(s)
@ ======================================================================
backup_020F92F0:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020F92F0 f0402de9
    sub      sp, sp, #0x14            @ 020F92F4 14d04de2
    mov      r7, r0                   @ 020F92F8 0070a0e1
    mov      r6, r1                   @ 020F92FC 0160a0e1
    mov      r5, r2                   @ 020F9300 0250a0e1
    bl       sub_02010918             @ 020F9304 835dfceb
    and      r0, r0, #0xff            @ 020F9308 ff0000e2
    cmp      r0, #2                   @ 020F930C 020050e3
    addne    sp, sp, #0x14            @ 020F9310 14d08d12
    movne    r0, #5                   @ 020F9314 0500a013
    popne    {r4, r5, r6, r7, pc}     @ 020F9318 f080bd18
    bl       sub_0209C358             @ 020F931C 0d8cfeeb
    bl       thunk_0200FCC8           @ 020F9320 685afceb
    mov      r4, #0                   @ 020F9324 0040a0e3
    str      r4, [sp]                 @ 020F9328 00408de5
    mov      r1, #1                   @ 020F932C 0110a0e3
    str      r1, [sp, #4]             @ 020F9330 04108de5
    mov      r0, #6                   @ 020F9334 0600a0e3
    str      r0, [sp, #8]             @ 020F9338 08008de5
    str      r1, [sp, #0xc]           @ 020F933C 0c108de5
    mov      r0, r7                   @ 020F9340 0700a0e1
    mov      r1, r6                   @ 020F9344 0610a0e1
    mov      r2, r5                   @ 020F9348 0520a0e1
    mov      r3, r4                   @ 020F934C 0430a0e1
    str      r4, [sp, #0x10]          @ 020F9350 10408de5
    bl       backup_0201086C          @ 020F9354 445dfceb
    mov      r0, r4                   @ 020F9358 0400a0e1
    add      sp, sp, #0x14            @ 020F935C 14d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020F9360 f080bde8

@ ======================================================================
@ backup_020F9364  [arm]  addr=0x020F9364 size=0x7C  category=backup (inferred)
@   - General logic (not yet identified)
@   - Calls: sub_02010918, sub_0209C358, thunk_0200FCC8, backup_0201086C
@   - Called from 0 known site(s)
@ ======================================================================
backup_020F9364:
    .arm
    push     {r4, r5, r6, r7, lr}     @ 020F9364 f0402de9
    sub      sp, sp, #0x14            @ 020F9368 14d04de2
    mov      r7, r0                   @ 020F936C 0070a0e1
    mov      r6, r1                   @ 020F9370 0160a0e1
    mov      r5, r2                   @ 020F9374 0250a0e1
    bl       sub_02010918             @ 020F9378 665dfceb
    and      r0, r0, #0xff            @ 020F937C ff0000e2
    cmp      r0, #2                   @ 020F9380 020050e3
    addne    sp, sp, #0x14            @ 020F9384 14d08d12
    movne    r0, #5                   @ 020F9388 0500a013
    popne    {r4, r5, r6, r7, pc}     @ 020F938C f080bd18
    bl       sub_0209C358             @ 020F9390 f08bfeeb
    bl       thunk_0200FCC8           @ 020F9394 4b5afceb
    mov      r4, #0                   @ 020F9398 0040a0e3
    str      r4, [sp]                 @ 020F939C 00408de5
    mov      r0, #1                   @ 020F93A0 0100a0e3
    str      r0, [sp, #4]             @ 020F93A4 04008de5
    mov      r0, #7                   @ 020F93A8 0700a0e3
    str      r0, [sp, #8]             @ 020F93AC 08008de5
    mov      ip, #0xa                 @ 020F93B0 0ac0a0e3
    mov      r0, r6                   @ 020F93B4 0600a0e1
    mov      r1, r7                   @ 020F93B8 0710a0e1
    mov      r2, r5                   @ 020F93BC 0520a0e1
    mov      r3, r4                   @ 020F93C0 0430a0e1
    str      ip, [sp, #0xc]           @ 020F93C4 0cc08de5
    mov      r5, #2                   @ 020F93C8 0250a0e3
    str      r5, [sp, #0x10]          @ 020F93CC 10508de5
    bl       backup_0201086C          @ 020F93D0 255dfceb
    mov      r0, r4                   @ 020F93D4 0400a0e1
    add      sp, sp, #0x14            @ 020F93D8 14d08de2
    pop      {r4, r5, r6, r7, pc}     @ 020F93DC f080bde8

