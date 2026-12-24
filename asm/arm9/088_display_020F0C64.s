@ FILE 088_display_020F0C64.s  addr=0x020F0C64-0x020F3BC8  category=display
@ Mostly: Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ display_020F0C64  [arm]  addr=0x020F0C64 size=0x30  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_get_current, msg_free_slot, display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
display_020F0C64:
    .arm
    push     {r3, lr}                 @ 020F0C64 08402de9
    bl       task_get_current         @ 020F0C68 3421feeb
    ldr      r1, [r0, #0x20]          @ 020F0C6C 201090e5
    tst      r1, #4                   @ 020F0C70 040011e3
    beq      loc_020F0C80             @ 020F0C74 0100000a
    ldr      r0, [r0, #0x1c]          @ 020F0C78 1c0090e5
    bl       msg_free_slot            @ 020F0C7C e5d2feeb
loc_020F0C80:
    bl       display_02083B54         @ 020F0C80 b34bfeeb
    ldr      r0, [pc, #8]             @ 020F0C84 08009fe5
    mov      r1, #0                   @ 020F0C88 0010a0e3
    str      r1, [r0]                 @ 020F0C8C 001080e5
    pop      {r3, pc}                 @ 020F0C90 0880bde8

@ ======================================================================
@ sub_020F0C94  [thumb]  addr=0x020F0C94 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0C94:
    .thumb
    push     {r2, r5, r6, lr}         @ 020F0C94 64b5
    lsls     r3, r4, #8               @ 020F0C96 2302

@ ======================================================================
@ sub_020F0C98  [thumb]  addr=0x020F0C98 size=0xB4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0C98:
    .thumb
    lsrs     r0, r7                   @ 020F0C98 f840
    .hword   0xE92D              @ 020F0C9A
    .word    0xE24DD018          @ 020F0C9C
    .word    0xE3500000          @ 020F0CA0
    .word    0xE3A02000          @ 020F0CA4
    .word    0x0A00000C          @ 020F0CA8
    .word    0xE3A0C032          @ 020F0CAC
    .word    0xE590E000          @ 020F0CB0
    .word    0xE5906004          @ 020F0CB4
    .word    0xE24C5033          @ 020F0CB8
    .word    0xE3A0400C          @ 020F0CBC
    .word    0xE3A03006          @ 020F0CC0
    .word    0xE28D200C          @ 020F0CC4
    .word    0xE58DE00C          @ 020F0CC8
    .word    0xE1CDC1B0          @ 020F0CCC
    .word    0xE5CD6012          @ 020F0CD0
    .word    0xE5CD5013          @ 020F0CD4
    .word    0xE5CD4014          @ 020F0CD8
    .word    0xE5CD3015          @ 020F0CDC
    .word    0xE3510000          @ 020F0CE0
    .word    0xE3A07000          @ 020F0CE4
    .word    0x0A00000C          @ 020F0CE8
    .word    0xE3A05032          @ 020F0CEC
    .word    0xE5916000          @ 020F0CF0
    .word    0xE5914004          @ 020F0CF4
    .word    0xE245E033          @ 020F0CF8
    .word    0xE3A0C00C          @ 020F0CFC
    .word    0xE3A03006          @ 020F0D00
    .word    0xE28D7000          @ 020F0D04
    .word    0xE58D6000          @ 020F0D08
    .hword   0x50B4              @ 020F0D0C
loc_020F0D0E:
    b        loc_020F10AC             @ 020F0D0E cde1
    .word    0xE5CD4006          @ 020F0D10
    .word    0xE5CDE007          @ 020F0D14
loc_020F0D18:
    stm      r0!, {r3}                @ 020F0D18 08c0
    b        loc_020F08B8             @ 020F0D1A cde5
    .word    0xE5CD3009          @ 020F0D1C
    .word    0xE3500000          @ 020F0D20
    .word    0x03510000          @ 020F0D24
    .word    0x028DD018          @ 020F0D28
    .word    0x08BD80F8          @ 020F0D2C
    .word    0xE1A00002          @ 020F0D30
    .word    0xE1A01007          @ 020F0D34
    .word    0xEB005524          @ 020F0D38
    .word    0xE59F1008          @ 020F0D3C
    .word    0xE5810000          @ 020F0D40
    .word    0xE28DD018          @ 020F0D44
    .word    0xE8BD80F8          @ 020F0D48

@ ======================================================================
@ sub_020F0D4C  [thumb]  addr=0x020F0D4C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0D4C:
    .thumb
    push     {r3, r5, r6, lr}         @ 020F0D4C 68b5
    lsls     r3, r4, #8               @ 020F0D4E 2302

@ ======================================================================
@ sub_020F0D50  [thumb]  addr=0x020F0D50 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0D50:
    .thumb
    ands     r0, r2                   @ 020F0D50 1040
    push.w   {r3, r4, lr}             @ 020F0D52 2de91840
    b        loc_020F0898             @ 020F0D56 9fe5
    .word    0xE5940000          @ 020F0D58
    .word    0xE3500000          @ 020F0D5C
    .word    0x08BD8010          @ 020F0D60
    .word    0xEB00557B          @ 020F0D64
loc_020F0D68:
    movs     r0, r0                   @ 020F0D68 0000
    b        loc_020F14AE             @ 020F0D6A a0e3
    .word    0xE5840000          @ 020F0D6C
    .word    0xE8BD8010          @ 020F0D70

@ ======================================================================
@ sub_020F0D74  [thumb]  addr=0x020F0D74 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0D74:
    .thumb
    push     {r3, r5, r6, lr}         @ 020F0D74 68b5
    lsls     r3, r4, #8               @ 020F0D76 2302

@ ======================================================================
@ thunk_020F0D78  [thumb]  addr=0x020F0D78 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F0D78:
    .thumb
    ands     r0, r1                   @ 020F0D78 0840
    push.w   {r2, r4}                 @ 020F0D7A 2de91400
    b        loc_020F08C0             @ 020F0D7E 9fe5
    .word    0xE5900000          @ 020F0D80
    .word    0xE3500000          @ 020F0D84
    .word    0x03A00000          @ 020F0D88
    .word    0x08BD8008          @ 020F0D8C
    .word    0xEBFE20F1          @ 020F0D90
    .word    0xE8BD8008          @ 020F0D94

@ ======================================================================
@ sub_020F0D98  [thumb]  addr=0x020F0D98 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0D98:
    .thumb
    push     {r2, r3, r5, r6, lr}     @ 020F0D98 6cb5
    lsls     r3, r4, #8               @ 020F0D9A 2302
    asrs     r0, r0, #0x20            @ 020F0D9C 0010
    b        loc_020F14E2             @ 020F0D9E a0e3
    .word    0xE3E02000          @ 020F0DA0
    .word    0xE5802000          @ 020F0DA4
    .word    0xE1C010B8          @ 020F0DA8
    .word    0xE1C010BA          @ 020F0DAC
    .word    0xE1C010BC          @ 020F0DB0
    .word    0xE1C010BE          @ 020F0DB4
    .word    0xE12FFF1E          @ 020F0DB8

@ ======================================================================
@ sub_020F0DBC  [thumb]  addr=0x020F0DBC size=0x80  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0DBC:
    .thumb
    rors     r0, r6                   @ 020F0DBC f041
    push.w   {r2, r4, r5, r6, lr}     @ 020F0DBE 2de97440
    b        loc_020F0904             @ 020F0DC2 9fe5
    .word    0xE1A08000          @ 020F0DC4
    .word    0xE5940000          @ 020F0DC8
    .word    0xE1A07001          @ 020F0DCC
    .word    0xE3500000          @ 020F0DD0
    .word    0x13A00000          @ 020F0DD4
    .word    0x18BD81F0          @ 020F0DD8
    .word    0xE59F005C          @ 020F0DDC
    .word    0xE59F105C          @ 020F0DE0
    .word    0xE3A02C02          @ 020F0DE4
    .word    0xEBFE2094          @ 020F0DE8
    .word    0xE1A06000          @ 020F0DEC
    .word    0xE5960014          @ 020F0DF0
    .word    0xE3A05000          @ 020F0DF4
    .word    0xE5840000          @ 020F0DF8
    .word    0xE5865020          @ 020F0DFC
    .word    0xE5865024          @ 020F0E00
    .word    0xE1A01005          @ 020F0E04
    .word    0xE2860034          @ 020F0E08
    .word    0xE3A02008          @ 020F0E0C
loc_020F0E10:
    str      r4, [r5, r0]             @ 020F0E10 2c50
    b        loc_020F0922             @ 020F0E12 86e5
    .word    0xEBFC5C5B          @ 020F0E14
    .word    0xE1A01005          @ 020F0E18
    .word    0xE286003C          @ 020F0E1C
    .word    0xE3A02090          @ 020F0E20
    .word    0xEBFC5C57          @ 020F0E24
    .word    0xE5867028          @ 020F0E28
    .word    0xE586501C          @ 020F0E2C
    .word    0xE5868030          @ 020F0E30
    .word    0xE3A00001          @ 020F0E34
    .word    0xE8BD81F0          @ 020F0E38

@ ======================================================================
@ sub_020F0E3C  [thumb]  addr=0x020F0E3C size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0E3C:
    .thumb
    push     {r2, r3, r5, r6, lr}     @ 020F0E3C 6cb5
    lsls     r3, r4, #8               @ 020F0E3E 2302
    lsrs     r0, r4, #0x1a            @ 020F0E40 a00e
    lsls     r7, r1, #8               @ 020F0E42 0f02
    asrs     r4, r5, #0x16            @ 020F0E44 ac15
    lsls     r7, r1, #8               @ 020F0E46 0f02

@ ======================================================================
@ sub_020F0E48  [thumb]  addr=0x020F0E48 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0E48:
    .thumb
    ands     r0, r1                   @ 020F0E48 0840
    .hword   0xE92D              @ 020F0E4A
    .word    0xEBFFFFC9          @ 020F0E4C
    .word    0xE3500000          @ 020F0E50
    .word    0x15900020          @ 020F0E54
    .word    0x03E00000          @ 020F0E58
    .word    0xE8BD8008          @ 020F0E5C

@ ======================================================================
@ sub_020F0E60  [arm]  addr=0x020F0E60 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F0D78
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0E60:
    .arm
    push     {r3, lr}                 @ 020F0E60 08402de9
    bl       thunk_020F0D78           @ 020F0E64 c3ffffeb
    cmp      r0, #0                   @ 020F0E68 000050e3
    moveq    r0, #0                   @ 020F0E6C 0000a003
    ldrne    r1, [r0, #0x1c]          @ 020F0E70 1c109015
    .thumb
    asrs     r1, r0, #0x20            @ 020F0E74 0110
    asrs     r1, r0, #0xe             @ 020F0E76 8113
    asrs     r4, r3, #0x20            @ 020F0E78 1c10
    asrs     r0, r0, #0x16            @ 020F0E7A 8015
    movs     r1, r0                   @ 020F0E7C 0100
    asrs     r0, r4, #0xe             @ 020F0E7E a013
    strh     r0, [r1]                 @ 020F0E80 0880
    ldm.w    sp!, {r4}                @ 020F0E82 bde81000
    b        loc_020F09C8             @ 020F0E86 9fe5
    .word    0xE5900000          @ 020F0E88
    .word    0xE3500000          @ 020F0E8C
    .word    0x03A00001          @ 020F0E90
    .word    0x13A00000          @ 020F0E94
    .word    0xE12FFF1E          @ 020F0E98

@ ======================================================================
@ sub_020F0E9C  [thumb]  addr=0x020F0E9C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0E9C:
    .thumb
    push     {r2, r3, r5, r6, lr}     @ 020F0E9C 6cb5
    lsls     r3, r4, #8               @ 020F0E9E 2302

@ ======================================================================
@ sub_020F0EA0  [thumb]  addr=0x020F0EA0 size=0x236  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F0EA0:
    .thumb
    blx      pc                       @ 020F0EA0 f847
    .hword   0xE92D              @ 020F0EA2
    .word    0xE24DDF41          @ 020F0EA4
    .word    0xE3A07000          @ 020F0EA8
    .word    0xE3A06001          @ 020F0EAC
    .word    0xEBFE20A2          @ 020F0EB0
loc_020F0EB4:
    strh     r0, [r0]                 @ 020F0EB4 0080
    b        loc_020F11FA             @ 020F0EB6 a0e1
    .word    0xE598102C          @ 020F0EB8
    .word    0xE59F46E0          @ 020F0EBC
    .word    0xE1510004          @ 020F0EC0
    .word    0xCA000011          @ 020F0EC4
    .word    0xAA000130          @ 020F0EC8
    .word    0xE3510FFA          @ 020F0ECC
    .word    0xCA000004          @ 020F0ED0
    .word    0xAA000036          @ 020F0ED4
    .word    0xE3510000          @ 020F0ED8
    .word    0x0A00001E          @ 020F0EDC
    .word    0xE28DDF41          @ 020F0EE0
    .word    0xE8BD87F8          @ 020F0EE4
    .word    0xE24400C8          @ 020F0EE8
    .word    0xE1510000          @ 020F0EEC
    .word    0xCA000002          @ 020F0EF0
    .word    0x0A00003E          @ 020F0EF4
    .word    0xE28DDF41          @ 020F0EF8
    .word    0xE8BD87F8          @ 020F0EFC
    .word    0xE3510E4B          @ 020F0F00
    .word    0x0A000116          @ 020F0F04
    .word    0xE28DDF41          @ 020F0F08
    .word    0xE8BD87F8          @ 020F0F0C
    .word    0xE2840E32          @ 020F0F10
    .word    0xE1510000          @ 020F0F14
    .word    0xCA000004          @ 020F0F18
    .word    0xAA000166          @ 020F0F1C
    .word    0xE3510E7D          @ 020F0F20
    .word    0x0A00012A          @ 020F0F24
    .word    0xE28DDF41          @ 020F0F28
    .word    0xE8BD87F8          @ 020F0F2C
    .word    0xE59F4670          @ 020F0F30
    .word    0xE1510004          @ 020F0F34
    .word    0xCA000002          @ 020F0F38
    .word    0x0A00017B          @ 020F0F3C
    .word    0xE28DDF41          @ 020F0F40
    .word    0xE8BD87F8          @ 020F0F44
    .word    0xE2840064          @ 020F0F48
    .word    0xE1510000          @ 020F0F4C
    .word    0x0A000183          @ 020F0F50
    .word    0xE28DDF41          @ 020F0F54
    .word    0xE8BD87F8          @ 020F0F58
    .word    0xE2880034          @ 020F0F5C
    .word    0xEB000196          @ 020F0F60
    .word    0xE598001C          @ 020F0F64
    .word    0xE5981030          @ 020F0F68
    .word    0xE3100002          @ 020F0F6C
    .word    0x11A02006          @ 020F0F70
    .word    0x01A02007          @ 020F0F74
    .word    0xE288003C          @ 020F0F78
    .word    0xEB00022F          @ 020F0F7C
    .word    0xE5981028          @ 020F0F80
    .word    0xE288003C          @ 020F0F84
    .word    0xEB00032B          @ 020F0F88
    .word    0xE59800B8          @ 020F0F8C
    .word    0xE3E01000          @ 020F0F90
    .word    0xE3A02001          @ 020F0F94
    .word    0xEBFFBC90          @ 020F0F98
    .word    0xE3A0000F          @ 020F0F9C
    .word    0xE58800D0          @ 020F0FA0
    .word    0xE3A00FFA          @ 020F0FA4
    .word    0xE28DDF41          @ 020F0FA8
    .word    0xE588002C          @ 020F0FAC
    .word    0xE8BD87F8          @ 020F0FB0
    .word    0xE3A00003          @ 020F0FB4
    .word    0xEBFE2258          @ 020F0FB8
    .word    0xE3500000          @ 020F0FBC
    .word    0x028DDF41          @ 020F0FC0
    .hword   0x87F8              @ 020F0FC4
loc_020F0FC6:
    lsrs     r5, r7, #2               @ 020F0FC6 bd08
    movs     r7, r0                   @ 020F0FC8 0700
    b        loc_020F130E             @ 020F0FCA a0e1
    .word    0xEBFE8835          @ 020F0FCC
    .word    0xE59800B8          @ 020F0FD0
    .word    0xE3E01000          @ 020F0FD4
    .word    0xE1A02006          @ 020F0FD8
    .word    0xEBFFBC7F          @ 020F0FDC
    .word    0xE598101C          @ 020F0FE0
    .word    0xE24400C8          @ 020F0FE4
    .word    0xE3C11004          @ 020F0FE8
    .hword   0x101C              @ 020F0FEC
loc_020F0FEE:
    b        loc_020F0B02             @ 020F0FEE 88e5
    .word    0xE588002C          @ 020F0FF0
    .word    0xEBFE8871          @ 020F0FF4
    .word    0xE1A09000          @ 020F0FF8
    .word    0xE5980028          @ 020F0FFC
    .word    0xE5981040          @ 020F1000
    .word    0xE598203C          @ 020F1004
    .word    0xEB00036B          @ 020F1008
    .word    0xEBFE28D7          @ 020F100C
    .word    0xE3500000          @ 020F1010
    .hword   0x0015              @ 020F1014
loc_020F1016:
    lsrs     r0, r0, #8               @ 020F1016 000a
    cmp      r0, #0xe4                @ 020F1018 e428
    .hword   0xEBFE              @ 020F101A
    .word    0xE1A04000          @ 020F101C
    .word    0xEBFE28E6          @ 020F1020
    .word    0xE1A03000          @ 020F1024
    .word    0xE1A02004          @ 020F1028
    .word    0xE59800B8          @ 020F102C
    .word    0xE3E01000          @ 020F1030
    .word    0xEBFFBC2D          @ 020F1034
    .word    0xE3500000          @ 020F1038
    .word    0x1A000003          @ 020F103C
    .word    0xE3A00002          @ 020F1040
    .word    0xE3E09001          @ 020F1044
    .word    0xEBFE6C61          @ 020F1048
    .word    0xEA000007          @ 020F104C
    .word    0xE3500001          @ 020F1050
    .word    0x1A000005          @ 020F1054
    .word    0xE598003C          @ 020F1058
    .word    0xE3500000          @ 020F105C
    .word    0xC598001C          @ 020F1060
    .word    0xC3E09001          @ 020F1064
    .word    0xC3800004          @ 020F1068
    .word    0xC588001C          @ 020F106C
    .word    0xEBFE885E          @ 020F1070
    .word    0xE3500000          @ 020F1074
    .word    0x1598003C          @ 020F1078
    .word    0x13500000          @ 020F107C
    .word    0xC598001C          @ 020F1080
    .word    0xC3E09001          @ 020F1084
    .word    0xC3800004          @ 020F1088
    .word    0xC588001C          @ 020F108C
    .word    0xEBFE24C6          @ 020F1090
    .word    0xE31000F0          @ 020F1094
    .word    0x1A000008          @ 020F1098
    .word    0xEBFE8990          @ 020F109C
    .word    0xE3500000          @ 020F10A0
    .word    0x1A000005          @ 020F10A4
    .word    0xEBFFF45B          @ 020F10A8
loc_020F10AC:
    movs     r0, r0                   @ 020F10AC 0000
    b        loc_020F1752             @ 020F10AE 50e3
    .word    0x0A000002          @ 020F10B0
    .word    0xEBFFEFCF          @ 020F10B4
    .word    0xE3500000          @ 020F10B8
    .word    0x1A000001          @ 020F10BC
    .word    0xE58870D0          @ 020F10C0
    .word    0xEA000003          @ 020F10C4
    .word    0xE59800D0          @ 020F10C8
    .word    0xE350000F          @ 020F10CC
    .word    0xB2800001          @ 020F10D0
    .hword   0x00D0              @ 020F10D4

@ ======================================================================
@ sub_020F10D6  [thumb]  addr=0x020F10D6 size=0x4E6  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F10D6:
    .thumb
    push     {r3, r7, lr}             @ 020F10D6 88b5
    movs     r3, r0                   @ 020F10D8 0300
    b        loc_020F17D0             @ 020F10DA 79e3
    .word    0x13A0000F          @ 020F10DC
    .word    0x158800D0          @ 020F10E0
    .word    0xE598003C          @ 020F10E4
    .word    0xE3500000          @ 020F10E8
    .word    0xDA00000B          @ 020F10EC
    .word    0xE59800D0          @ 020F10F0
    .word    0xE350000F          @ 020F10F4
    .word    0x1A000008          @ 020F10F8
    .word    0xE5980028          @ 020F10FC
    .word    0xE5981038          @ 020F1100
    .word    0xE5900000          @ 020F1104
    .word    0xE1510000          @ 020F1108
    .word    0x0A000003          @ 020F110C
    .word    0xE5880038          @ 020F1110
    .word    0xEBFFF456          @ 020F1114
    .word    0xE5980038          @ 020F1118
    .word    0xEBFFEFCB          @ 020F111C
    .word    0xE3790003          @ 020F1120
    .word    0x028DDF41          @ 020F1124
    .word    0x08BD87F8          @ 020F1128
    .word    0xE1A00006          @ 020F112C
    .word    0xEBFE87DC          @ 020F1130
    .word    0xE2460003          @ 020F1134
    .word    0xE1590000          @ 020F1138
    .word    0x1A000008          @ 020F113C
    .word    0xE598001C          @ 020F1140
    .word    0xE28DDF41          @ 020F1144
    .word    0xE3100004          @ 020F1148
    .word    0x13A00E7D          @ 020F114C
    .word    0x1588002C          @ 020F1150
    .word    0x059F044C          @ 020F1154
    .word    0x05886024          @ 020F1158
    .word    0x0588002C          @ 020F115C
    .word    0xE8BD87F8          @ 020F1160
    .word    0xE2465002          @ 020F1164
    .word    0xE3A04000          @ 020F1168
    .word    0xE59800B8          @ 020F116C
    .word    0xE1A01005          @ 020F1170
    .word    0xE1A02004          @ 020F1174
    .word    0xEBFFBC18          @ 020F1178
    .word    0xE1A00006          @ 020F117C
    .word    0xE58890B0          @ 020F1180
    .word    0xEBFE3F43          @ 020F1184
    .word    0xE3A01012          @ 020F1188
    .word    0xE58800CC          @ 020F118C
    .word    0xE00A0199          @ 020F1190
    .word    0xE5980040          @ 020F1194
    .word    0xE080000A          @ 020F1198
    .word    0xE5D00007          @ 020F119C
    .word    0xE3500000          @ 020F11A0
    .word    0x0A000045          @ 020F11A4
    .word    0xE58D4008          @ 020F11A8
    .word    0xE5980040          @ 020F11AC
    .word    0xE080000A          @ 020F11B0
    .word    0xE5D00007          @ 020F11B4
    .word    0xE3100004          @ 020F11B8
    .word    0x0A000004          @ 020F11BC
    .word    0xE5980030          @ 020F11C0
    .word    0xE3A01014          @ 020F11C4
    .word    0xEBFED1A7          @ 020F11C8
    .word    0xE1A04000          @ 020F11CC
    .word    0xE58D4008          @ 020F11D0
    .word    0xE5980040          @ 020F11D4
    .word    0xE080000A          @ 020F11D8
    .word    0xE5D00007          @ 020F11DC
    .word    0xE3100002          @ 020F11E0
    .word    0x0A000004          @ 020F11E4
    .word    0xE5980030          @ 020F11E8
    .word    0xE3A01013          @ 020F11EC
    .word    0xEBFED19D          @ 020F11F0
    .word    0xE1A04000          @ 020F11F4
    .hword   0x4008              @ 020F11F8
loc_020F11FA:
    b        loc_020F0D18             @ 020F11FA 8de5
    .word    0xE5980040          @ 020F11FC
    .word    0xE080000A          @ 020F1200
    .word    0xE5D00007          @ 020F1204
    .word    0xE3100001          @ 020F1208
    .word    0x0A000004          @ 020F120C
    .word    0xE5980030          @ 020F1210
    .word    0xE3A01012          @ 020F1214
    .word    0xEBFED193          @ 020F1218
    .word    0xE1A04000          @ 020F121C
    .word    0xE58D4008          @ 020F1220
    .word    0xE3540000          @ 020F1224
    .word    0x1A000003          @ 020F1228
    .word    0xE3A00000          @ 020F122C
    .word    0xEB00548F          @ 020F1230
    .word    0xE1A04000          @ 020F1234
    .word    0xE58D4008          @ 020F1238
    .word    0xE3A00010          @ 020F123C
    .word    0xE3805602          @ 020F1240
    .word    0xE2474001          @ 020F1244
    .word    0xE3A0A00B          @ 020F1248
    .word    0xE3A0900C          @ 020F124C
    .word    0xE3A0600D          @ 020F1250
    .word    0xE3A0300F          @ 020F1254
    .word    0xE28D00B8          @ 020F1258
    .word    0xE28D2008          @ 020F125C
    .word    0xE1A01007          @ 020F1260
    .word    0xE58D70B8          @ 020F1264
    .word    0xE58D70BC          @ 020F1268
    .word    0xE58D40C0          @ 020F126C
loc_020F1270:
    adr      r0, #0x310               @ 020F1270 c4a0
    b        loc_020F0E10             @ 020F1272 cde5
    .word    0xE5CD90C5          @ 020F1274
    .word    0xE5CD60C6          @ 020F1278
    .word    0xE58D70C8          @ 020F127C
    .word    0xE58D70CC          @ 020F1280
    .word    0xE58D70DC          @ 020F1284
    .word    0xE58D70E4          @ 020F1288
    .word    0xE58D50E0          @ 020F128C
    .word    0xE5CD30EC          @ 020F1290
    .word    0xEBFE9F09          @ 020F1294
    .word    0xE59800B8          @ 020F1298
    .word    0xE1A01004          @ 020F129C
    .word    0xE1A02007          @ 020F12A0
    .word    0xEBFFBBCD          @ 020F12A4
    .word    0xE3A00003          @ 020F12A8
    .word    0xEBFE6BC8          @ 020F12AC
    .word    0xE3A00E4B          @ 020F12B0
    .word    0xE28DDF41          @ 020F12B4
    .word    0xE588002C          @ 020F12B8
    .word    0xE8BD87F8          @ 020F12BC
    .word    0xE5980030          @ 020F12C0
    .word    0xE3A01015          @ 020F12C4
    .word    0xEBFED167          @ 020F12C8
    .word    0xE1A07000          @ 020F12CC
    .word    0xE5980030          @ 020F12D0
    .word    0xE3A01016          @ 020F12D4
    .word    0xEBFED163          @ 020F12D8
    .word    0xE58D0000          @ 020F12DC
    .word    0xE5980030          @ 020F12E0
    .word    0xE3A01017          @ 020F12E4
    .word    0xEBFED15F          @ 020F12E8
    .word    0xE58D0004          @ 020F12EC
    .word    0xE3860801          @ 020F12F0
    .word    0xE58D0094          @ 020F12F4
    .word    0xE28800B4          @ 020F12F8
    .word    0xE58D0090          @ 020F12FC
    .word    0xE3A0000B          @ 020F1300
    .word    0xE58D6084          @ 020F1304
    .word    0xE5CD0078          @ 020F1308
    .hword   0x600C              @ 020F130C
loc_020F130E:
    b        loc_020F1A52             @ 020F130E a0e3
    .word    0xE3A0000D          @ 020F1310
loc_020F1314:
    lsls     r2, r7, #1               @ 020F1314 7a00
    b        loc_020F0EB4             @ 020F1316 cde5
    .word    0xE1A01007          @ 020F1318
    .word    0xE58D406C          @ 020F131C
    .word    0xE58D4070          @ 020F1320
    .word    0xE58D5074          @ 020F1324
    .word    0xE58D407C          @ 020F1328
    .word    0xE58D4080          @ 020F132C
    .word    0xE58D4098          @ 020F1330
    .word    0xE5CD6079          @ 020F1334
    .word    0xE28D006C          @ 020F1338
    .word    0xE28D2000          @ 020F133C
    .word    0xEBFE9EDE          @ 020F1340
    .word    0xE59800B8          @ 020F1344
    .word    0xE1A01005          @ 020F1348
    .word    0xE1A02004          @ 020F134C
    .word    0xEBFFBBA2          @ 020F1350
    .word    0xE2660E52          @ 020F1354
    .word    0xE28DDF41          @ 020F1358
    .word    0xE588002C          @ 020F135C
    .word    0xE8BD87F8          @ 020F1360
    .word    0xEBFEA5FF          @ 020F1364
    .word    0xE3500000          @ 020F1368
    .word    0x028DDF41          @ 020F136C
    .word    0x08BD87F8          @ 020F1370
    .word    0xE59810CC          @ 020F1374
    .word    0xE1A00006          @ 020F1378
    .word    0xEBFE3ECF          @ 020F137C
    .word    0xE3A00FFA          @ 020F1380
    .word    0xE28DDF41          @ 020F1384
    .word    0xE588002C          @ 020F1388
    .word    0xE8BD87F8          @ 020F138C
    .word    0xEBFEA5F4          @ 020F1390
    .word    0xE3500000          @ 020F1394
    .word    0x028DDF41          @ 020F1398
    .word    0x08BD87F8          @ 020F139C
    .word    0xE59810CC          @ 020F13A0
    .word    0xE1A00006          @ 020F13A4
    .word    0xEBFE3EC4          @ 020F13A8
    .word    0xE59800B4          @ 020F13AC
    .word    0xE28DDF41          @ 020F13B0
    .word    0xE3500001          @ 020F13B4
    .word    0x03A00FFA          @ 020F13B8
    .word    0x0588002C          @ 020F13BC
    .word    0x13A01002          @ 020F13C0
    .word    0x159F01DC          @ 020F13C4
    .word    0x15881024          @ 020F13C8
    .word    0x1588002C          @ 020F13CC
    .word    0xE8BD87F8          @ 020F13D0
    .word    0xE3A0600C          @ 020F13D4
    .word    0xE5980030          @ 020F13D8
    .word    0xE1A01006          @ 020F13DC
    .word    0xEBFED121          @ 020F13E0
    .word    0xE1A05000          @ 020F13E4
    .word    0xE3A0400D          @ 020F13E8
    .word    0xE5980030          @ 020F13EC
    .word    0xE1A01004          @ 020F13F0
    .word    0xEBFED11C          @ 020F13F4
    .word    0xE58D000C          @ 020F13F8
    .word    0xE5980030          @ 020F13FC
    .word    0xE3A0100E          @ 020F1400
    .word    0xEBFED118          @ 020F1404
    .word    0xE58D0010          @ 020F1408
    .word    0xE5980030          @ 020F140C
    .word    0xE3A0100F          @ 020F1410
    .word    0xEBFED114          @ 020F1414
    .word    0xE58D0014          @ 020F1418
    .word    0xE5980030          @ 020F141C
    .word    0xE3A01010          @ 020F1420
    .word    0xEBFED110          @ 020F1424
    .word    0xE58D0018          @ 020F1428
    .word    0xE5980030          @ 020F142C
    .word    0xE3A01011          @ 020F1430
    .word    0xEBFED10C          @ 020F1434
    .word    0xE5CD402E          @ 020F1438
    .word    0xE2474001          @ 020F143C
    .word    0xE58D001C          @ 020F1440
    .word    0xE3A0000B          @ 020F1444
    .word    0xE1A01005          @ 020F1448
    .word    0xE5CD602D          @ 020F144C
    .word    0xE58D7020          @ 020F1450
    .word    0xE58D7024          @ 020F1454
    .word    0xE58D7030          @ 020F1458
    .word    0xE58D4028          @ 020F145C
    .word    0xE5CD002C          @ 020F1460
    .word    0xE5980028          @ 020F1464
    .word    0xE28820B4          @ 020F1468
    .word    0xE1D030F8          @ 020F146C
    .word    0xE3A00C02          @ 020F1470
    .word    0xE3800801          @ 020F1474
    .word    0xE3A05004          @ 020F1478
    .word    0xE58D2044          @ 020F147C
    .word    0xE58D0048          @ 020F1480
    .word    0xE58D3034          @ 020F1484
    .word    0xE58D704C          @ 020F1488
    .word    0xE58D5038          @ 020F148C
    .word    0xE28D0020          @ 020F1490
    .word    0xE28D200C          @ 020F1494
    .word    0xEBFE9E88          @ 020F1498
    .word    0xE59800B8          @ 020F149C
    .word    0xE1A01004          @ 020F14A0
    .word    0xE1A02007          @ 020F14A4
    .word    0xEBFFBB4C          @ 020F14A8
    .hword   0x0E83              @ 020F14AC
loc_020F14AE:
    b        loc_020F19BC             @ 020F14AE 85e2
    .word    0xE28DDF41          @ 020F14B0
    .word    0xE588002C          @ 020F14B4
    .word    0xE8BD87F8          @ 020F14B8
    .word    0xEBFEA5A9          @ 020F14BC
    .word    0xE3500000          @ 020F14C0
    .word    0x028DDF41          @ 020F14C4
    .word    0x08BD87F8          @ 020F14C8
    .word    0xE59820B4          @ 020F14CC
    .word    0xE3520004          @ 020F14D0
    .word    0xAA00000D          @ 020F14D4
    .word    0xE5981028          @ 020F14D8
    .word    0xE1D100F8          @ 020F14DC
    .hword   0x0002              @ 020F14E0
loc_020F14E2:
    b        loc_020F1786             @ 020F14E2 50e1
    .word    0x0A000009          @ 020F14E4
    .word    0xE1C120B8          @ 020F14E8
    .word    0xE5981028          @ 020F14EC
    .word    0xE5980040          @ 020F14F0
    .word    0xE1D120F8          @ 020F14F4
    .word    0xE598103C          @ 020F14F8
    .word    0xEB000248          @ 020F14FC
    .word    0xE598003C          @ 020F1500
    .word    0xE1A00800          @ 020F1504
    .word    0xE1A00840          @ 020F1508
    .word    0xEBFE869E          @ 020F150C
    .word    0xE59800B8          @ 020F1510
    .word    0xE3E01000          @ 020F1514
    .word    0xE3A02001          @ 020F1518
    .word    0xEBFFBB2F          @ 020F151C
    .word    0xE3A00FFA          @ 020F1520
    .word    0xE28DDF41          @ 020F1524
    .word    0xE588002C          @ 020F1528
    .word    0xE8BD87F8          @ 020F152C
    .word    0xE5980024          @ 020F1530
    .hword   0x0020              @ 020F1534
loc_020F1536:
    b        loc_020F104A             @ 020F1536 88e5
    .word    0xE598001C          @ 020F1538
    .word    0xE3100001          @ 020F153C
    .word    0x028DDF41          @ 020F1540
    .word    0x08BD87F8          @ 020F1544
    .word    0xEB0001EB          @ 020F1548
    .word    0xEBFFF338          @ 020F154C
    .word    0xEBFFEEAE          @ 020F1550
    .word    0xE2840064          @ 020F1554
    .word    0xE28DDF41          @ 020F1558
    .word    0xE588002C          @ 020F155C
    .word    0xE8BD87F8          @ 020F1560
    .word    0xEBFFF33B          @ 020F1564
    .word    0xE3500000          @ 020F1568
    .word    0x028DDF41          @ 020F156C
    .word    0x08BD87F8          @ 020F1570
    .word    0xEBFFEEAE          @ 020F1574
    .word    0xE3500000          @ 020F1578
    .word    0x028DDF41          @ 020F157C
    .word    0x08BD87F8          @ 020F1580
    .word    0xE2880034          @ 020F1584
    .word    0xEB0001E1          @ 020F1588
    .word    0xE288003C          @ 020F158C
    .word    0xEB0001E8          @ 020F1590
    .word    0xE1A00008          @ 020F1594
    .word    0xEBFE1EDE          @ 020F1598
    .word    0xE28DDF41          @ 020F159C
    .word    0xE8BD87F8          @ 020F15A0
    .word    0x00000514          @ 020F15A4
    .word    0x00002328          @ 020F15A8
    .word    0xE59F0008          @ 020F15AC
    .word    0xE3A01000          @ 020F15B0
    .word    0xE5801000          @ 020F15B4
    .word    0xE12FFF1E          @ 020F15B8

@ ======================================================================
@ sub_020F15BC  [thumb]  addr=0x020F15BC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F15BC:
    .thumb
    push     {r2, r3, r5, r6, lr}     @ 020F15BC 6cb5
    lsls     r3, r4, #8               @ 020F15BE 2302

@ ======================================================================
@ thunk_020F15C0  [thumb]  addr=0x020F15C0 size=0xF4  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F15C0:
    .thumb
    lsrs     r0, r7                   @ 020F15C0 f840
    .hword   0xE92D              @ 020F15C2
    .word    0xE24DD058          @ 020F15C4
    .word    0xE3A07000          @ 020F15C8
    .word    0xE3A02061          @ 020F15CC
    .word    0xE3A01014          @ 020F15D0
    .word    0xE3A06003          @ 020F15D4
    .word    0xE1A04000          @ 020F15D8
    .word    0xE58D2034          @ 020F15DC
    .word    0xE3A05001          @ 020F15E0
    .word    0xE5CD104C          @ 020F15E4
    .word    0xE28D0034          @ 020F15E8
    .word    0xE58D7038          @ 020F15EC
    .word    0xE58D703C          @ 020F15F0
    .word    0xE5CD604D          @ 020F15F4
    .word    0xE58D0000          @ 020F15F8
    .word    0xE1A01005          @ 020F15FC
    .word    0xE1A02007          @ 020F1600
    .word    0xE1A03007          @ 020F1604
    .word    0xE3A0001A          @ 020F1608
    .word    0xEBFE4CE6          @ 020F160C
    .word    0xE5840000          @ 020F1610
    .word    0xE2450002          @ 020F1614
    .word    0xE5840004          @ 020F1618
    .word    0xE3A0E002          @ 020F161C
    .word    0xE3A0C006          @ 020F1620
    .word    0xE3A0400A          @ 020F1624
    .word    0xE3A0300B          @ 020F1628
    .word    0xE3A02007          @ 020F162C
    .word    0xE3A01008          @ 020F1630
    .word    0xE28D001C          @ 020F1634
    .word    0xE58D501C          @ 020F1638
    .word    0xE58DE020          @ 020F163C
    .word    0xE1CD52B4          @ 020F1640
    .word    0xE1CDC2B6          @ 020F1644
    .word    0xE5CD4028          @ 020F1648
    .word    0xE5CD3029          @ 020F164C
    .word    0xE5CDE02A          @ 020F1650
    .word    0xE5CD702B          @ 020F1654
    .hword   0x52BC              @ 020F1658
loc_020F165A:
    b        loc_020F19F8             @ 020F165A cde1
    .word    0xE5CD502E          @ 020F165C
    .word    0xE5CDE02F          @ 020F1660
    .word    0xE5CD6030          @ 020F1664
    .word    0xE5CD2031          @ 020F1668
    .word    0xE5CD1032          @ 020F166C
    .word    0xEBFFF2D6          @ 020F1670
    .word    0xE3A020C8          @ 020F1674
    .word    0xE3A01098          @ 020F1678
    .word    0xE28D0004          @ 020F167C
    .word    0xE58D5004          @ 020F1680
    .word    0xE58D7008          @ 020F1684
    .word    0xE58D200C          @ 020F1688
    .word    0xE58D1010          @ 020F168C
    .word    0xE5CD4014          @ 020F1690
    .word    0xE5CD7015          @ 020F1694
    .word    0xE5CD6016          @ 020F1698
    .word    0xE5CD7018          @ 020F169C
    .word    0xE5CD6017          @ 020F16A0
    .word    0xE5CD4019          @ 020F16A4
    .word    0xEBFFEE3F          @ 020F16A8
    .word    0xE28DD058          @ 020F16AC
    .word    0xE8BD80F8          @ 020F16B0

@ ======================================================================
@ sub_020F16B4  [arm]  addr=0x020F16B4 size=0x18C  category=unknown
@   - References strings: "%03d"
@   - Uses multiply instructions
@   - Calls: sub_02093754, sub_0209310C, species_get_info, thunk_0209320C, sub_02106474, sub_02093398, sub_0201B7F0, sub_020E9B74
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F16B4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F16B4 f84f2de9
    sub      sp, sp, #0x18            @ 020F16B8 18d04de2
    bl       sub_02093754             @ 020F16BC 2488feeb
    mov      r8, r0                   @ 020F16C0 0080a0e1
    add      r0, sp, #0xc             @ 020F16C4 0c008de2
    add      r1, sp, #0xa             @ 020F16C8 0a108de2
    add      r2, sp, #8               @ 020F16CC 08208de2
    bl       sub_0209310C             @ 020F16D0 8d86feeb
    ldrsh    r0, [sp, #0xc]           @ 020F16D4 fc00dde1
    mov      r5, #0                   @ 020F16D8 0050a0e3
    cmp      r0, #0                   @ 020F16DC 000050e3
    addle    sp, sp, #0x18            @ 020F16E0 18d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F16E4 f88fbdd8
    add      r0, r8, #0x3e            @ 020F16E8 3e0088e2
    add      fp, r8, #8               @ 020F16EC 08b088e2
    str      r0, [sp, #4]             @ 020F16F0 04008de5
    add      r4, sp, #0xe             @ 020F16F4 0e408de2
    ldrsh    r0, [sp, #0xa]           @ 020F16F8 fa00dde1
    ldr      r2, [r8, #4]             @ 020F16FC 042098e5
    add      r1, r5, r0               @ 020F1700 001085e0
    mov      r0, #0x12                @ 020F1704 1200a0e3
    mul      r0, r1, r0               @ 020F1708 910000e0
    add      r6, r2, r0               @ 020F170C 006082e0
    ldrsh    r0, [r2, r0]             @ 020F1710 f00092e1
    bl       species_get_info         @ 020F1714 2fecfeeb
    mov      sb, r0                   @ 020F1718 0090a0e1
    ldrb     r0, [r6, #7]             @ 020F171C 0700d6e5
    ldr      r1, [sb]                 @ 020F1720 001099e5
    cmp      r0, #0                   @ 020F1724 000050e3
    movne    r0, #1                   @ 020F1728 0100a013
    moveq    r0, #0                   @ 020F172C 0000a003
    lsl      r0, r0, #0x10            @ 020F1730 0008a0e1
    asr      r7, r0, #0x10            @ 020F1734 4078a0e1
    ldrsb    r1, [r1, #3]             @ 020F1738 d310d1e1
    mov      r0, r5                   @ 020F173C 0500a0e1
    bl       thunk_0209320C           @ 020F1740 b186feeb
    ldr      r0, [sb, #4]             @ 020F1744 040099e5
    ldrsh    r0, [r0, #0xe]           @ 020F1748 fe00d0e1
    bl       sub_02106474             @ 020F174C 485300eb
    str      r0, [sp]                 @ 020F1750 00008de5
    mov      r0, r5                   @ 020F1754 0500a0e1
    mov      r1, #0                   @ 020F1758 0010a0e3
    mov      r2, #0x18                @ 020F175C 1820a0e3
    mov      r3, r7                   @ 020F1760 0730a0e1
    bl       sub_02093398             @ 020F1764 0b87feeb
    ldr      r0, [pc, #0xc4]          @ 020F1768 c4009fe5 | ptr 0x0215B090
    mov      r1, #1                   @ 020F176C 0110a0e3
    str      r0, [sp]                 @ 020F1770 00008de5
    mov      r0, r5                   @ 020F1774 0500a0e1
    mov      r2, #0x68                @ 020F1778 6820a0e3
    mov      r3, r7                   @ 020F177C 0730a0e1
    bl       sub_02093398             @ 020F1780 0487feeb
    ldrsh    r3, [r6, #2]             @ 020F1784 f230d6e1
    ldr      r2, [pc, #0xa8]          @ 020F1788 a8209fe5 | string "%03d"
    mov      r0, r4                   @ 020F178C 0400a0e1
    mov      r1, #8                   @ 020F1790 0810a0e3
    bl       sub_0201B7F0             @ 020F1794 15a8fceb
    add      sb, r5, r5, lsl #3       @ 020F1798 859185e0
    add      sl, fp, sb               @ 020F179C 09a08be0
    mov      r0, #1                   @ 020F17A0 0100a0e3
    mov      r1, r4                   @ 020F17A4 0410a0e1
    mov      r2, sl                   @ 020F17A8 0a20a0e1
    mov      r3, #9                   @ 020F17AC 0930a0e3
    bl       sub_020E9B74             @ 020F17B0 efe0ffeb
    str      sl, [sp]                 @ 020F17B4 00a08de5
    mov      r0, r5                   @ 020F17B8 0500a0e1
    mov      r1, #2                   @ 020F17BC 0210a0e3
    mov      r2, #0x78                @ 020F17C0 7820a0e3
    mov      r3, r7                   @ 020F17C4 0730a0e1
    bl       sub_02093398             @ 020F17C8 f286feeb
    ldrsh    r3, [r6, #4]             @ 020F17CC f430d6e1
    .thumb
loc_020F17D0:
    movs     r0, #0x64                @ 020F17D0 6420
    b        loc_020F1314             @ 020F17D2 9fe5
    .word    0xE1A00004          @ 020F17D4
    .word    0xE3A01008          @ 020F17D8
    .word    0xEBFCA803          @ 020F17DC
    .word    0xE59D0004          @ 020F17E0
    .word    0xE1A01004          @ 020F17E4
    .word    0xE0806009          @ 020F17E8
    .word    0xE3A00003          @ 020F17EC
    .word    0xE1A02006          @ 020F17F0
    .word    0xE3A03009          @ 020F17F4
    .word    0xEBFFE0DD          @ 020F17F8
    .word    0xE58D6000          @ 020F17FC
    .word    0xE1A03007          @ 020F1800
    .word    0xE1A00005          @ 020F1804
    .word    0xE3A01003          @ 020F1808
    .word    0xE3A020B0          @ 020F180C
    .word    0xEBFE86E0          @ 020F1810
    .word    0xE2850001          @ 020F1814
    .word    0xE1A00800          @ 020F1818
    .word    0xE1DD10FC          @ 020F181C
    .word    0xE1A05840          @ 020F1820
    .word    0xE1510840          @ 020F1824
    .word    0xCAFFFFB2          @ 020F1828
    .word    0xE28DD018          @ 020F182C
    .word    0xE8BD8FF8          @ 020F1830
    .word    0x0215B090          @ 020F1834
    .word    0x0215B098          @ 020F1838 | ptr to string "%03d"
    .word    0x0215B0A0          @ 020F183C

@ ======================================================================
@ sub_020F1840  [arm]  addr=0x020F1840 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AE148
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1840:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F1840 f04f2de9
    sub      sp, sp, #0x34            @ 020F1844 34d04de2
    mov      sl, r0                   @ 020F1848 00a0a0e1
    str      r1, [sp, #0xc]           @ 020F184C 0c108de5
    mov      sb, r2                   @ 020F1850 0290a0e1
    mov      fp, #0                   @ 020F1854 00b0a0e3
    bl       sub_020AE148             @ 020F1858 3af2feeb
    mov      r4, r0                   @ 020F185C 0040a0e1
    mov      r6, fp                   @ 020F1860 0b60a0e1
    mov      r5, #0x36                @ 020F1864 3650a0e3

@ ======================================================================
@ sub_020F1868  [arm]  addr=0x020F1868 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020F189C, sub_020AE670
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F1868:
    .arm
    mov      r0, r5                   @ 020F1868 0500a0e1
    bl       species_get_info         @ 020F186C d9ebfeeb
    ldr      r0, [r0]                 @ 020F1870 000090e5
    cmp      sb, #0                   @ 020F1874 000059e3
    ldrsh    r0, [r0]                 @ 020F1878 f000d0e1
    beq      loc_020F1884             @ 020F187C 0000000a
    b        loc_020F1894             @ 020F1880 030000ea
loc_020F1884:
    cmp      r0, #0                   @ 020F1884 000050e3
    ble      sub_020F189C             @ 020F1888 030000da
    mov      r0, r5                   @ 020F188C 0500a0e1
    bl       sub_020AE670             @ 020F1890 76f3feeb
loc_020F1894:
    cmp      r0, #0                   @ 020F1894 000050e3
    addgt    r6, r6, #1               @ 020F1898 016086c2

@ ======================================================================
@ sub_020F189C  [arm]  addr=0x020F189C size=0x172  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020F1868, sub_020F1A84
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F189C:
    .arm
    add      r5, r5, #1               @ 020F189C 015085e2
    cmp      r5, #0x170               @ 020F18A0 170e55e3
    blt      sub_020F1868             @ 020F18A4 efffffba
    str      fp, [sl]                 @ 020F18A8 00b08ae5
    str      fp, [sl, #4]             @ 020F18AC 04b08ae5
    cmp      r6, #0                   @ 020F18B0 000056e3
    ble      sub_020F1A84             @ 020F18B4 720000da
    mov      r0, #0x12                @ 020F18B8 1200a0e3
    mul      r1, r6, r0               @ 020F18BC 960001e0
    ldr      r0, [pc, #0x368]         @ 020F18C0 68039fe5
    str      r6, [sl]                 @ 020F18C4 00608ae5
    ldr      r0, [r0]                 @ 020F18C8 000090e5
    .thumb
loc_020F18CC:
    movs     r0, #4                   @ 020F18CC 0420
    b        loc_020F2012             @ 020F18CE a0e3
    .word    0xEBFCDB7D          @ 020F18D0
    .word    0xE1B05000          @ 020F18D4
    .word    0x0A000000          @ 020F18D8
    .word    0xEBFE220D          @ 020F18DC
    .word    0xE58A5004          @ 020F18E0
    .word    0xE3A06000          @ 020F18E4
    .word    0xE3A07036          @ 020F18E8
    .word    0xE1A00007          @ 020F18EC
    .word    0xEBFEEBB8          @ 020F18F0
    .word    0xE1A08000          @ 020F18F4
    .word    0xE5980000          @ 020F18F8
    .word    0xE3590000          @ 020F18FC
    .word    0xE1D000F0          @ 020F1900
    .word    0x0A000002          @ 020F1904
    .word    0xE3500000          @ 020F1908
    .word    0xDA00001D          @ 020F190C
    .word    0xEA000005          @ 020F1910
    .word    0xE3500000          @ 020F1914
    .word    0xDA00001A          @ 020F1918
    .word    0xE1A00007          @ 020F191C
    .word    0xEBFEF352          @ 020F1920
    .word    0xE3500000          @ 020F1924
    .word    0xDA000016          @ 020F1928
    .word    0xE3A00012          @ 020F192C
    .word    0xE0050096          @ 020F1930
    .word    0xE59A1004          @ 020F1934
    .word    0xE1A00007          @ 020F1938
    .word    0xE18170B5          @ 020F193C
    .word    0xE5982000          @ 020F1940
    .word    0xE59A1004          @ 020F1944
    .word    0xE1D220F0          @ 020F1948
    .word    0xE0811005          @ 020F194C
    .word    0xE1C120B2          @ 020F1950
    .word    0xEBFEF36B          @ 020F1954
    .word    0xE59A1004          @ 020F1958
    .word    0xE2866001          @ 020F195C
    .word    0xE0811005          @ 020F1960
    .word    0xE1C100B4          @ 020F1964
    .word    0xE5981000          @ 020F1968
    .word    0xE59A0004          @ 020F196C
    .word    0xE1D110D3          @ 020F1970
    .word    0xE0800005          @ 020F1974
    .word    0xE5C01006          @ 020F1978
    .word    0xE59A0004          @ 020F197C
    .word    0xE0800005          @ 020F1980
    .word    0xE5C0B007          @ 020F1984
    .word    0xE2877001          @ 020F1988
    .word    0xE3570E17          @ 020F198C
    .word    0xBAFFFFD5          @ 020F1990
    .word    0xE59A0000          @ 020F1994
    .word    0xE3A08000          @ 020F1998
    .word    0xE3500000          @ 020F199C
    .word    0xDA000037          @ 020F19A0
    .word    0xE3A0B009          @ 020F19A4
    .word    0xE3A05012          @ 020F19A8
    .word    0xE0070598          @ 020F19AC
    .word    0xE59A0004          @ 020F19B0
    .word    0xE19000F7          @ 020F19B4
    .word    0xEBFEEB86          @ 020F19B8
loc_020F19BC:
    str      r0, [r0]                 @ 020F19BC 0060
    b        loc_020F1D02             @ 020F19BE a0e1
    .word    0xE3540028          @ 020F19C0
    .word    0xA59A0004          @ 020F19C4
    .word    0xA0801007          @ 020F19C8
    .word    0xA5D10007          @ 020F19CC
    .word    0xA3800001          @ 020F19D0
    .word    0xA5C10007          @ 020F19D4
    .word    0xE59A0004          @ 020F19D8
    .word    0xE19000F7          @ 020F19DC
    .word    0xEBFEEF1F          @ 020F19E0
    .word    0xE3500000          @ 020F19E4
    .word    0xC59A0004          @ 020F19E8
    .word    0xC0801007          @ 020F19EC
    .word    0xC5D10007          @ 020F19F0
    .word    0xC3800002          @ 020F19F4
loc_020F19F8:
    movs     r7, r0                   @ 020F19F8 0700
    stm      r5!, {r0, r6, r7}        @ 020F19FA c1c5
    movs     r4, r0                   @ 020F19FC 0400
    b        loc_020F1536             @ 020F19FE 9ae5
    .word    0xE19000F7          @ 020F1A00
    .word    0xEBFEF33F          @ 020F1A04
    .word    0xE3500064          @ 020F1A08
    .hword   0x0004              @ 020F1A0C

@ ======================================================================
@ thunk_020F1A0E  [thumb]  addr=0x020F1A0E size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F1A0E:
    .thumb
    push     {r1, r3, r4, r7, lr}     @ 020F1A0E 9ab5
    movs     r0, #0                   @ 020F1A10 0020
    b        loc_020F2156             @ 020F1A12 a0e3
    .word    0xB0801007          @ 020F1A14
    .hword   0x0007              @ 020F1A18

@ ======================================================================
@ sub_020F1A1A  [thumb]  addr=0x020F1A1A size=0x8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1A1A:
    .thumb
    push     {r0, r4, r6, r7, lr}     @ 020F1A1A d1b5
    movs     r4, r0                   @ 020F1A1C 0400
    cbz      r0, #0x20f1a82           @ 020F1A1E 80b3
    movs     r7, r0                   @ 020F1A20 0700

@ ======================================================================
@ sub_020F1A22  [thumb]  addr=0x020F1A22 size=0x62  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1A22:
    .thumb
    push     {r0, r6, r7, lr}         @ 020F1A22 c1b5
    movs     r0, r0                   @ 020F1A24 0000
    b        loc_020F20DC             @ 020F1A26 59e3
    .word    0x159A0004          @ 020F1A28
    .word    0x10801007          @ 020F1A2C
    .word    0x13A00000          @ 020F1A30
    .word    0x15C10007          @ 020F1A34
    .word    0xE3560000          @ 020F1A38
    .word    0x15960004          @ 020F1A3C
    .word    0x13500000          @ 020F1A40
    .word    0x0A000004          @ 020F1A44
    .word    0xE1D000FE          @ 020F1A48
    .word    0xE3500000          @ 020F1A4C
    .hword   0x0001              @ 020F1A50
loc_020F1A52:
    rev      r0, r0                   @ 020F1A52 00ba
    strh     r6, [r0, r2]             @ 020F1A54 8652
    add.w    r0, r0, r0, lsl #8       @ 020F1A56 00eb0020
    b        loc_020F1D9E             @ 020F1A5A a0e1
    .word    0xE59A1004          @ 020F1A5C
    .word    0xE1A00002          @ 020F1A60
    .word    0xE0811007          @ 020F1A64
    .word    0xE1A0200B          @ 020F1A68
    .word    0xE2811008          @ 020F1A6C
    .word    0xEBFFE08D          @ 020F1A70
    .word    0xE59A0000          @ 020F1A74
    .word    0xE2888001          @ 020F1A78
    .word    0xE1580000          @ 020F1A7C
    .word    0xBAFFFFC9          @ 020F1A80

@ ======================================================================
@ sub_020F1A84  [arm]  addr=0x020F1A84 size=0x1B8  category=unknown
@   - References strings: "%2d/%2d"
@   - Calls: sub_020DFEAC, sub_020ECC44, msg_get_string, sub_020ECEE0, heap_alloc, alloc_count_inc, sub_020AE148, sub_020E9FC8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F1A84:
    .arm
    mov      r5, #0                   @ 020F1A84 0050a0e3
    ldr      r1, [pc, #0x1a4]         @ 020F1A88 a4119fe5 | ptr 0x0215B070
    mov      r0, r5                   @ 020F1A8C 0500a0e1
    mov      r3, r5                   @ 020F1A90 0530a0e1
    mov      r2, #2                   @ 020F1A94 0220a0e3
    str      r5, [sp]                 @ 020F1A98 00508de5
    bl       sub_020DFEAC             @ 020F1A9C 02b9ffeb
    mov      r6, #1                   @ 020F1AA0 0160a0e3
    str      r0, [sl, #0x7c]          @ 020F1AA4 7c008ae5
    sub      r0, r6, #2               @ 020F1AA8 020046e2
    str      r0, [sp]                 @ 020F1AAC 00008de5
    mov      r4, #7                   @ 020F1AB0 0740a0e3
    stmib    sp, {r4, r5}             @ 020F1AB4 30008de9
    mov      r0, r5                   @ 020F1AB8 0500a0e1
    mov      r1, r6                   @ 020F1ABC 0610a0e1
    mov      r2, r6                   @ 020F1AC0 0620a0e1
    mov      r3, r5                   @ 020F1AC4 0530a0e1
    bl       sub_020ECC44             @ 020F1AC8 5decffeb
    str      r0, [sl, #0x80]          @ 020F1ACC 80008ae5
    ldrh     r2, [r0, #0x12]          @ 020F1AD0 b221d0e1
    mov      r1, #9                   @ 020F1AD4 0910a0e3
    orr      r2, r2, #3               @ 020F1AD8 032082e3
    strh     r2, [r0, #0x12]          @ 020F1ADC b221c0e1
    ldr      r0, [sp, #0xc]           @ 020F1AE0 0c009de5
    bl       msg_get_string           @ 020F1AE4 60cffeeb
    mov      r1, r0                   @ 020F1AE8 0010a0e1
    ldr      r0, [sl, #0x80]          @ 020F1AEC 80009ae5
    bl       sub_020ECEE0             @ 020F1AF0 faecffeb
    ldr      r0, [sl, #0x80]          @ 020F1AF4 80009ae5
    mov      r1, r6                   @ 020F1AF8 0610a0e1
    ldrh     r6, [r0, #0x64]          @ 020F1AFC b466d0e1
    mov      r3, #0x15                @ 020F1B00 1530a0e3
    mov      r2, #3                   @ 020F1B04 0320a0e3
    stm      sp, {r3, r4}             @ 020F1B08 18008de8
    str      r2, [sp, #8]             @ 020F1B0C 08208de5
    add      r2, r6, #1               @ 020F1B10 012086e2
    lsl      r2, r2, #0x10            @ 020F1B14 0228a0e1
    mov      r0, r5                   @ 020F1B18 0500a0e1
    lsr      r2, r2, #0x10            @ 020F1B1C 2228a0e1
    mov      r3, #0xb                 @ 020F1B20 0b30a0e3
    bl       sub_020ECC44             @ 020F1B24 46ecffeb
    str      r0, [sl, #0x8c]          @ 020F1B28 8c008ae5
    ldr      r0, [pc, #0xfc]          @ 020F1B2C fc009fe5
    mov      r1, #0x10                @ 020F1B30 1010a0e3
    ldr      r0, [r0]                 @ 020F1B34 000090e5
    sub      r2, r1, #0x14            @ 020F1B38 142041e2
    bl       heap_alloc               @ 020F1B3C e2dafceb
    movs     r4, r0                   @ 020F1B40 0040b0e1
    beq      loc_020F1B4C             @ 020F1B44 0000000a
    bl       alloc_count_inc          @ 020F1B48 7221feeb
loc_020F1B4C:
    bl       sub_020AE148             @ 020F1B4C 7df1feeb
    mov      r1, #0x28                @ 020F1B50 2810a0e3
    mov      r3, r0                   @ 020F1B54 0030a0e1
    str      r1, [sp]                 @ 020F1B58 00108de5
    ldr      r2, [pc, #0xd4]          @ 020F1B5C d4209fe5 | string "%2d/%2d"
    mov      r0, r4                   @ 020F1B60 0400a0e1
    mov      r1, #0x10                @ 020F1B64 1010a0e3
    bl       sub_020E9FC8             @ 020F1B68 16e1ffeb
    ldr      r0, [sl, #0x8c]          @ 020F1B6C 8c009ae5
    mov      r1, r4                   @ 020F1B70 0410a0e1
    bl       sub_020ECEE0             @ 020F1B74 d9ecffeb
    cmp      r4, #0                   @ 020F1B78 000054e3
    beq      loc_020F1B84             @ 020F1B7C 0000000a
    bl       alloc_count_dec          @ 020F1B80 6a21feeb
loc_020F1B84:
    ldr      r0, [pc, #0xa4]          @ 020F1B84 a4009fe5
    mov      r1, r4                   @ 020F1B88 0410a0e1
    ldr      r0, [r0]                 @ 020F1B8C 000090e5
    bl       heap_free                @ 020F1B90 d9dafceb
    add      r4, sp, #0x10            @ 020F1B94 10408de2
    mov      r8, #5                   @ 020F1B98 0580a0e3
    mov      r7, #4                   @ 020F1B9C 0470a0e3
    mov      r3, #2                   @ 020F1BA0 0230a0e3
    mov      r2, #0xe                 @ 020F1BA4 0e20a0e3
    mov      r1, #0x74                @ 020F1BA8 7410a0e3
    mov      r6, #0x28                @ 020F1BAC 2860a0e3
    mov      r0, r4                   @ 020F1BB0 0400a0e1
    str      r5, [sp, #0x10]          @ 020F1BB4 10508de5
    str      r5, [sp, #0x14]          @ 020F1BB8 14508de5
    str      r8, [sp, #0x18]          @ 020F1BBC 18808de5
    str      r7, [sp, #0x1c]          @ 020F1BC0 1c708de5
    str      r5, [sp, #0x28]          @ 020F1BC4 28508de5
    str      r3, [sp, #0x2c]          @ 020F1BC8 2c308de5
    str      r2, [sp, #0x30]          @ 020F1BCC 30208de5
    str      r1, [sp, #0x20]          @ 020F1BD0 20108de5
    str      r6, [sp, #0x24]          @ 020F1BD4 24608de5
    bl       sub_0208D780             @ 020F1BD8 e86efeeb
    str      r0, [sl, #0x84]          @ 020F1BDC 84008ae5
    ldr      r0, [sp, #0xc]           @ 020F1BE0 0c009de5
    mov      r1, #0xa                 @ 020F1BE4 0a10a0e3
    bl       msg_get_string           @ 020F1BE8 1fcffeeb
    mov      r1, r0                   @ 020F1BEC 0010a0e1
    ldr      r0, [sl, #0x84]          @ 020F1BF0 84009ae5
    bl       sub_0208D950             @ 020F1BF4 556ffeeb
    mov      r1, #0xb8                @ 020F1BF8 b810a0e3
    mov      r0, r4                   @ 020F1BFC 0400a0e1
    str      r1, [sp, #0x20]          @ 020F1C00 20108de5
    str      r6, [sp, #0x24]          @ 020F1C04 24608de5
    bl       sub_0208D780             @ 020F1C08 dc6efeeb
    str      r0, [sl, #0x88]          @ 020F1C0C 88008ae5
    ldr      r0, [sp, #0xc]           @ 020F1C10 0c009de5
    mov      r1, #0xb                 @ 020F1C14 0b10a0e3
    bl       msg_get_string           @ 020F1C18 13cffeeb
    mov      r1, r0                   @ 020F1C1C 0010a0e1
    ldr      r0, [sl, #0x88]          @ 020F1C20 88009ae5
    bl       sub_0208D950             @ 020F1C24 496ffeeb
    add      sp, sp, #0x34            @ 020F1C28 34d08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F1C2C f08fbde8
    .word    0x02173614          @ 020F1C30
    .word    0x0215B070          @ 020F1C34
    .word    0x0215B0A4          @ 020F1C38 | ptr to string "%2d/%2d"

@ ======================================================================
@ sub_020F1C3C  [arm]  addr=0x020F1C3C size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02092E88, sub_020F1E24, sub_02092ECC, sub_02092EF8, thunk_020930A8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1C3C:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F1C3C f8402de9
    sub      sp, sp, #0x48            @ 020F1C40 48d04de2
    mov      r7, #0x200               @ 020F1C44 027ca0e3
    mov      r6, r0                   @ 020F1C48 0060a0e1
    mov      r0, r7                   @ 020F1C4C 0700a0e1
    mov      r5, r1                   @ 020F1C50 0150a0e1
    bl       sub_02092E88             @ 020F1C54 8b84feeb
    mov      r2, #0                   @ 020F1C58 0020a0e3
    mov      r0, #2                   @ 020F1C5C 0200a0e3
    mov      r4, #1                   @ 020F1C60 0140a0e3
    ldr      r1, [pc, #0x8c]          @ 020F1C64 8c109fe5 | func pointer
    str      r2, [sp]                 @ 020F1C68 00208de5
    str      r2, [sp, #8]             @ 020F1C6C 08208de5
    str      r2, [sp, #0x10]          @ 020F1C70 10208de5
    str      r6, [sp, #0xc]           @ 020F1C74 0c608de5
    str      r0, [sp, #0x14]          @ 020F1C78 14008de5
    strh     r0, [sp, #0x20]          @ 020F1C7C b002cde1
    strh     r7, [sp, #0x18]          @ 020F1C80 b871cde1
    strh     r4, [sp, #0x1a]          @ 020F1C84 ba41cde1
    strh     r4, [sp, #0x1c]          @ 020F1C88 bc41cde1
    str      r1, [sp, #4]             @ 020F1C8C 04108de5
    ldr      r1, [r6]                 @ 020F1C90 001096e5
    mov      r0, #4                   @ 020F1C94 0400a0e3
    strh     r0, [sp, #0x26]          @ 020F1C98 b602cde1
    strh     r1, [sp, #0x22]          @ 020F1C9C b212cde1
    strh     r4, [sp, #0x24]          @ 020F1CA0 b442cde1
    ldrsh    r3, [r5, #0xa]           @ 020F1CA4 fa30d5e1
    mov      r0, #0xc                 @ 020F1CA8 0c00a0e3
    mov      r2, #0x8000              @ 020F1CAC 0229a0e3
    strh     r3, [sp, #0x28]          @ 020F1CB0 b832cde1
    ldrsh    r3, [r5, #0xc]           @ 020F1CB4 fc30d5e1
    strh     r3, [sp, #0x2a]          @ 020F1CB8 ba32cde1
    strh     r4, [sp, #0x2c]          @ 020F1CBC bc42cde1
    strh     r4, [sp, #0x34]          @ 020F1CC0 b443cde1
    strh     r0, [sp, #0x36]          @ 020F1CC4 b603cde1
    strh     r4, [sp, #0x38]          @ 020F1CC8 b843cde1
    str      r2, [sp, #0x30]          @ 020F1CCC 30208de5
    ldrsh    r2, [r5, #8]             @ 020F1CD0 f820d5e1
    ldr      r0, [r6, #4]             @ 020F1CD4 040096e5
    bl       sub_020F1E24             @ 020F1CD8 510000eb
    add      r0, sp, #0               @ 020F1CDC 00008de2
    bl       sub_02092ECC             @ 020F1CE0 7984feeb
    bl       sub_02092EF8             @ 020F1CE4 8384feeb
    mov      r0, r4                   @ 020F1CE8 0400a0e1
    bl       thunk_020930A8           @ 020F1CEC ed84feeb
    add      sp, sp, #0x48            @ 020F1CF0 48d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020F1CF4 f880bde8
    .word    0x020F16B4          @ 020F1CF8 | func pointer -> sub_020F16B4

@ ======================================================================
@ sub_020F1CFC  [arm]  addr=0x020F1CFC size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020930E4, thunk_02092F3C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1CFC:
    .arm
    push     {r3, lr}                 @ 020F1CFC 08402de9
    bl       thunk_020930E4           @ 020F1D00 f784feeb
    cmp      r0, #0                   @ 020F1D04 000050e3
    popeq    {r3, pc}                 @ 020F1D08 0880bd08
    bl       thunk_02092F3C           @ 020F1D0C 8a84feeb
    pop      {r3, pc}                 @ 020F1D10 0880bde8

@ ======================================================================
@ sub_020F1D14  [arm]  addr=0x020F1D14 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1D14:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1D14 38402de9
    mov      r5, r0                   @ 020F1D18 0050a0e1
    ldr      r0, [r5]                 @ 020F1D1C 000095e5
    mvn      r4, #0                   @ 020F1D20 0040e0e3
    cmp      r0, r4                   @ 020F1D24 040050e1
    popeq    {r3, r4, r5, pc}         @ 020F1D28 3880bd08
    bl       obj_destroy              @ 020F1D2C 1c4cfeeb
    str      r4, [r5]                 @ 020F1D30 004085e5
    pop      {r3, r4, r5, pc}         @ 020F1D34 3880bde8

@ ======================================================================
@ sub_020F1D38  [arm]  addr=0x020F1D38 size=0x84  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ECE34, sub_020DFFD8, alloc_count_dec, heap_free, sub_0208D7D4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1D38:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1D38 38402de9
    mov      r5, r0                   @ 020F1D3C 0050a0e1
    ldr      r0, [r5, #0x80]          @ 020F1D40 800095e5
    bl       sub_020ECE34             @ 020F1D44 3aecffeb
    ldr      r0, [r5, #0x8c]          @ 020F1D48 8c0095e5
    bl       sub_020ECE34             @ 020F1D4C 38ecffeb
    ldr      r0, [r5, #0x7c]          @ 020F1D50 7c0095e5
    bl       sub_020DFFD8             @ 020F1D54 9fb8ffeb
    ldr      r4, [r5, #4]             @ 020F1D58 044095e5
    cmp      r4, #0                   @ 020F1D5C 000054e3
    beq      loc_020F1D84             @ 020F1D60 0700000a
    beq      loc_020F1D6C             @ 020F1D64 0000000a
    bl       alloc_count_dec          @ 020F1D68 f020feeb
loc_020F1D6C:
    ldr      r0, [pc, #0x44]          @ 020F1D6C 44009fe5
    mov      r1, r4                   @ 020F1D70 0410a0e1
    ldr      r0, [r0]                 @ 020F1D74 000090e5
    bl       heap_free                @ 020F1D78 5fdafceb
    mov      r0, #0                   @ 020F1D7C 0000a0e3
    str      r0, [r5, #4]             @ 020F1D80 040085e5
loc_020F1D84:
    ldr      r0, [r5, #0x84]          @ 020F1D84 840095e5
    cmp      r0, #0                   @ 020F1D88 000050e3
    beq      loc_020F1D9C             @ 020F1D8C 0200000a
    bl       sub_0208D7D4             @ 020F1D90 8f6efeeb
    mov      r0, #0                   @ 020F1D94 0000a0e3
    str      r0, [r5, #0x84]          @ 020F1D98 840085e5
loc_020F1D9C:
    ldr      r0, [r5, #0x88]          @ 020F1D9C 880095e5
    cmp      r0, #0                   @ 020F1DA0 000050e3
    popeq    {r3, r4, r5, pc}         @ 020F1DA4 3880bd08
    bl       sub_0208D7D4             @ 020F1DA8 896efeeb
    mov      r0, #0                   @ 020F1DAC 0000a0e3
    str      r0, [r5, #0x88]          @ 020F1DB0 880085e5
    pop      {r3, r4, r5, pc}         @ 020F1DB4 3880bde8
    .word    0x02173614          @ 020F1DB8

@ ======================================================================
@ sub_020F1DBC  [arm]  addr=0x020F1DBC size=0x68  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_0209310C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1DBC:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1DBC 38402de9
    mov      r4, r0                   @ 020F1DC0 0040a0e1
    mov      r5, r1                   @ 020F1DC4 0150a0e1
    cmp      r2, #0                   @ 020F1DC8 000052e3
    bne      loc_020F1DF4             @ 020F1DCC 0800001a
    mov      r0, #0                   @ 020F1DD0 0000a0e3
    mvn      r2, #0                   @ 020F1DD4 0020e0e3
    mov      r1, #1                   @ 020F1DD8 0110a0e3
    str      r2, [r4]                 @ 020F1DDC 002084e5
    strh     r1, [r4, #8]             @ 020F1DE0 b810c4e1
    strh     r0, [r4, #0xc]           @ 020F1DE4 bc00c4e1
    strh     r0, [r4, #0xa]           @ 020F1DE8 ba00c4e1
    strh     r0, [r4, #0xe]           @ 020F1DEC be00c4e1
    pop      {r3, r4, r5, pc}         @ 020F1DF0 3880bde8
loc_020F1DF4:
    add      r0, r4, #0xe             @ 020F1DF4 0e0084e2
    add      r1, r4, #0xc             @ 020F1DF8 0c1084e2
    add      r2, r4, #0xa             @ 020F1DFC 0a2084e2
    bl       sub_0209310C             @ 020F1E00 c184feeb
    ldrsh    r2, [r4, #0xc]           @ 020F1E04 fc20d4e1
    ldrsh    r1, [r4, #0xa]           @ 020F1E08 fa10d4e1
    mov      r0, #0x12                @ 020F1E0C 1200a0e3
    add      r1, r2, r1               @ 020F1E10 011082e0
    mul      r0, r1, r0               @ 020F1E14 910000e0
    ldrsh    r0, [r5, r0]             @ 020F1E18 f00095e1
    str      r0, [r4]                 @ 020F1E1C 000084e5
    pop      {r3, r4, r5, pc}         @ 020F1E20 3880bde8

@ ======================================================================
@ sub_020F1E24  [arm]  addr=0x020F1E24 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_0201A5E8, alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F1E24:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F1E24 f8402de9
    movs     r6, r0                   @ 020F1E28 0060b0e1
    mov      r5, r1                   @ 020F1E2C 0150a0e1
    mov      r4, r2                   @ 020F1E30 0240a0e1
    cmpne    r5, #0                   @ 020F1E34 00005513
    pople    {r3, r4, r5, r6, r7, pc} @ 020F1E38 f880bdd8
    mov      r0, r5                   @ 020F1E3C 0500a0e1
    clz      r0, r0                   @ 020F1E40 100f6fe1
    rsb      r0, r0, #0x1f            @ 020F1E44 1f0060e2
    cmp      r0, #0                   @ 020F1E48 000050e3
    bgt      loc_020F1E58             @ 020F1E4C 010000ca
    mov      r1, #4                   @ 020F1E50 0410a0e3
    b        loc_020F1E70             @ 020F1E54 050000ea
loc_020F1E58:
    mov      r0, r5                   @ 020F1E58 0500a0e1
    clz      r0, r0                   @ 020F1E5C 100f6fe1
    rsb      r0, r0, #0x1f            @ 020F1E60 1f0060e2
    add      r0, r0, #1               @ 020F1E64 010080e2
    lsl      r0, r0, #2               @ 020F1E68 0001a0e1
    lsl      r1, r0, #1               @ 020F1E6C 8010a0e1
loc_020F1E70:
    ldr      r0, [pc, #0x84]          @ 020F1E70 84009fe5
    mov      r2, #4                   @ 020F1E74 0420a0e3
    ldr      r0, [r0]                 @ 020F1E78 000090e5
    bl       heap_alloc               @ 020F1E7C 12dafceb
    movs     r7, r0                   @ 020F1E80 0070b0e1
    beq      loc_020F1E8C             @ 020F1E84 0000000a
    bl       alloc_count_inc          @ 020F1E88 a220feeb
loc_020F1E8C:
    cmp      r4, #0                   @ 020F1E8C 000054e3
    bne      loc_020F1E9C             @ 020F1E90 0100001a
    ldr      r3, [pc, #0x64]          @ 020F1E94 64309fe5 | func pointer
    b        loc_020F1EC8             @ 020F1E98 0a0000ea
loc_020F1E9C:
    cmp      r4, #1                   @ 020F1E9C 010054e3
    bne      loc_020F1EAC             @ 020F1EA0 0100001a
    ldr      r3, [pc, #0x58]          @ 020F1EA4 58309fe5 | ptr 0x020F1F60
    b        loc_020F1EC8             @ 020F1EA8 060000ea
loc_020F1EAC:
    cmp      r4, #2                   @ 020F1EAC 020054e3
    bne      loc_020F1EBC             @ 020F1EB0 0100001a
    ldr      r3, [pc, #0x4c]          @ 020F1EB4 4c309fe5 | func pointer
    b        loc_020F1EC8             @ 020F1EB8 020000ea
loc_020F1EBC:
    cmp      r4, #3                   @ 020F1EBC 030054e3
    bne      loc_020F1EDC             @ 020F1EC0 0500001a
    ldr      r3, [pc, #0x40]          @ 020F1EC4 40309fe5 | func pointer
loc_020F1EC8:
    mov      r0, r6                   @ 020F1EC8 0600a0e1
    mov      r1, r5                   @ 020F1ECC 0510a0e1
    mov      r2, #0x12                @ 020F1ED0 1220a0e3
    str      r7, [sp]                 @ 020F1ED4 00708de5
    bl       sub_0201A5E8             @ 020F1ED8 c2a1fceb
loc_020F1EDC:
    cmp      r7, #0                   @ 020F1EDC 000057e3
    beq      loc_020F1EE8             @ 020F1EE0 0000000a
    bl       alloc_count_dec          @ 020F1EE4 9120feeb
loc_020F1EE8:
    ldr      r0, [pc, #0xc]           @ 020F1EE8 0c009fe5
    mov      r1, r7                   @ 020F1EEC 0710a0e1
    ldr      r0, [r0]                 @ 020F1EF0 000090e5
    bl       heap_free                @ 020F1EF4 00dafceb
    pop      {r3, r4, r5, r6, r7, pc} @ 020F1EF8 f880bde8
    .word    0x02173614          @ 020F1EFC
    .word    0x020F1F10          @ 020F1F00 | func pointer -> sub_020F1F10
    .word    0x020F1F60          @ 020F1F04
    .word    0x020F1F6C          @ 020F1F08 | func pointer -> sub_020F1F6C
    .word    0x020F1FBC          @ 020F1F0C | func pointer -> sub_020F1FBC

@ ======================================================================
@ sub_020F1F10  [arm]  addr=0x020F1F10 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F202C, sub_020F2050, sub_020F2064, sub_020F200C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1F10:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1F10 38402de9
    mov      r5, r0                   @ 020F1F14 0050a0e1
    mov      r4, r1                   @ 020F1F18 0140a0e1
    bl       sub_020F202C             @ 020F1F1C 420000eb
    cmp      r0, #0                   @ 020F1F20 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1F24 3880bd18
    mov      r0, r5                   @ 020F1F28 0500a0e1
    mov      r1, r4                   @ 020F1F2C 0410a0e1
    bl       sub_020F2050             @ 020F1F30 460000eb
    cmp      r0, #0                   @ 020F1F34 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1F38 3880bd18
    mov      r0, r5                   @ 020F1F3C 0500a0e1
    mov      r1, r4                   @ 020F1F40 0410a0e1
    bl       sub_020F2064             @ 020F1F44 460000eb
    cmp      r0, #0                   @ 020F1F48 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1F4C 3880bd18
    mov      r0, r5                   @ 020F1F50 0500a0e1
    mov      r1, r4                   @ 020F1F54 0410a0e1
    bl       sub_020F200C             @ 020F1F58 2b0000eb
    pop      {r3, r4, r5, pc}         @ 020F1F5C 3880bde8
    .word    0xE59FC000          @ 020F1F60
    .word    0xE12FFF1C          @ 020F1F64
    .word    0x020F200C          @ 020F1F68 | func pointer -> sub_020F200C

@ ======================================================================
@ sub_020F1F6C  [arm]  addr=0x020F1F6C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2050, sub_020F202C, sub_020F2064, sub_020F200C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1F6C:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1F6C 38402de9
    mov      r5, r0                   @ 020F1F70 0050a0e1
    mov      r4, r1                   @ 020F1F74 0140a0e1
    bl       sub_020F2050             @ 020F1F78 340000eb
    cmp      r0, #0                   @ 020F1F7C 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1F80 3880bd18
    mov      r0, r5                   @ 020F1F84 0500a0e1
    mov      r1, r4                   @ 020F1F88 0410a0e1
    bl       sub_020F202C             @ 020F1F8C 260000eb
    cmp      r0, #0                   @ 020F1F90 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1F94 3880bd18
    mov      r0, r5                   @ 020F1F98 0500a0e1
    mov      r1, r4                   @ 020F1F9C 0410a0e1
    bl       sub_020F2064             @ 020F1FA0 2f0000eb
    cmp      r0, #0                   @ 020F1FA4 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1FA8 3880bd18
    mov      r0, r5                   @ 020F1FAC 0500a0e1
    mov      r1, r4                   @ 020F1FB0 0410a0e1
    bl       sub_020F200C             @ 020F1FB4 140000eb
    pop      {r3, r4, r5, pc}         @ 020F1FB8 3880bde8

@ ======================================================================
@ sub_020F1FBC  [arm]  addr=0x020F1FBC size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2064, sub_020F202C, sub_020F2050, sub_020F200C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F1FBC:
    .arm
    push     {r3, r4, r5, lr}         @ 020F1FBC 38402de9
    mov      r5, r0                   @ 020F1FC0 0050a0e1
    mov      r4, r1                   @ 020F1FC4 0140a0e1
    bl       sub_020F2064             @ 020F1FC8 250000eb
    cmp      r0, #0                   @ 020F1FCC 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1FD0 3880bd18
    mov      r0, r5                   @ 020F1FD4 0500a0e1
    mov      r1, r4                   @ 020F1FD8 0410a0e1
    bl       sub_020F202C             @ 020F1FDC 120000eb
    cmp      r0, #0                   @ 020F1FE0 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1FE4 3880bd18
    mov      r0, r5                   @ 020F1FE8 0500a0e1
    mov      r1, r4                   @ 020F1FEC 0410a0e1
    bl       sub_020F2050             @ 020F1FF0 160000eb
    cmp      r0, #0                   @ 020F1FF4 000050e3
    popne    {r3, r4, r5, pc}         @ 020F1FF8 3880bd18
    mov      r0, r5                   @ 020F1FFC 0500a0e1
    mov      r1, r4                   @ 020F2000 0410a0e1
    bl       sub_020F200C             @ 020F2004 000000eb
    pop      {r3, r4, r5, pc}         @ 020F2008 3880bde8

@ ======================================================================
@ sub_020F200C  [arm]  addr=0x020F200C size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020F200C:
    .arm
    ldrsh    r1, [r1, #2]             @ 020F200C f210d1e1
    ldrsh    r0, [r0, #2]             @ 020F2010 f200d0e1
    cmp      r0, r1                   @ 020F2014 010050e1
    mvnlt    r0, #0                   @ 020F2018 0000e0b3
    bxlt     lr                       @ 020F201C 1eff2fb1
    movgt    r0, #1                   @ 020F2020 0100a0c3
    movle    r0, #0                   @ 020F2024 0000a0d3
    bx       lr                       @ 020F2028 1eff2fe1

@ ======================================================================
@ sub_020F202C  [arm]  addr=0x020F202C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020F202C:
    .arm
    ldrsh    r1, [r1, #4]             @ 020F202C f410d1e1
    ldrsh    r0, [r0, #4]             @ 020F2030 f400d0e1
    cmp      r0, r1                   @ 020F2034 010050e1
    movlt    r0, #1                   @ 020F2038 0100a0b3
    bxlt     lr                       @ 020F203C 1eff2fb1
    movgt    r0, #1                   @ 020F2040 0100a0c3
    movle    r0, #0                   @ 020F2044 0000a0d3
    rsb      r0, r0, #0               @ 020F2048 000060e2
    bx       lr                       @ 020F204C 1eff2fe1

@ ======================================================================
@ sub_020F2050  [arm]  addr=0x020F2050 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020F2050:
    .arm
    ldr      ip, [pc, #8]             @ 020F2050 08c09fe5 | func pointer
    add      r0, r0, #8               @ 020F2054 080080e2
    add      r1, r1, #8               @ 020F2058 081081e2
    bx       ip                       @ 020F205C 1cff2fe1
    .word    0x020CABAC          @ 020F2060 | func pointer -> strlen_020CABAC

@ ======================================================================
@ sub_020F2064  [arm]  addr=0x020F2064 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020F2064:
    .arm
    ldrsb    r1, [r1, #6]             @ 020F2064 d610d1e1
    ldrsb    r0, [r0, #6]             @ 020F2068 d600d0e1
    cmp      r0, r1                   @ 020F206C 010050e1
    mvnlt    r0, #0                   @ 020F2070 0000e0b3
    bxlt     lr                       @ 020F2074 1eff2fb1
    movgt    r0, #1                   @ 020F2078 0100a0c3
    movle    r0, #0                   @ 020F207C 0000a0d3
    bx       lr                       @ 020F2080 1eff2fe1

@ ======================================================================
@ sub_020F2084  [arm]  addr=0x020F2084 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2084:
    .arm
    push     {r3, lr}                 @ 020F2084 08402de9
    ldr      r0, [pc, #0x14]          @ 020F2088 14009fe5
    ldr      r0, [r0]                 @ 020F208C 000090e5
    cmp      r0, #0                   @ 020F2090 000050e3
    moveq    r0, #0                   @ 020F2094 0000a003
    popeq    {r3, pc}                 @ 020F2098 0880bd08
    bl       task_find_by_id          @ 020F209C 2e1cfeeb
    pop      {r3, pc}                 @ 020F20A0 0880bde8

@ ======================================================================
@ sub_020F20A4  [thumb]  addr=0x020F20A4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F20A4:
    .thumb
    push     {r4, r5, r6, lr}         @ 020F20A4 70b5
    lsls     r3, r4, #8               @ 020F20A6 2302

@ ======================================================================
@ sub_020F20A8  [thumb]  addr=0x020F20A8 size=0x10C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F20A8:
    .thumb
    rors     r0, r6                   @ 020F20A8 f041
    .hword   0xE92D              @ 020F20AA
    .word    0xE24DD030          @ 020F20AC
    .word    0xE59F80FC          @ 020F20B0
    .word    0xE1A07000          @ 020F20B4
    .word    0xE5980000          @ 020F20B8
    .word    0xE1A06001          @ 020F20BC
    .word    0xE3500000          @ 020F20C0
    .word    0xE1A05002          @ 020F20C4
    .word    0x128DD030          @ 020F20C8
    .word    0x13A00000          @ 020F20CC
    .word    0x18BD81F0          @ 020F20D0
    .word    0xE59F00DC          @ 020F20D4
    .word    0xE59F10DC          @ 020F20D8
loc_020F20DC:
    cmp      r4, #2                   @ 020F20DC 022c
    b        loc_020F2822             @ 020F20DE a0e3
    .word    0xEBFE1BD6          @ 020F20E0
    .word    0xE1A04000          @ 020F20E4
    .word    0xE5941014          @ 020F20E8
    .word    0xE3A00000          @ 020F20EC
    .word    0xE5881000          @ 020F20F0
    .word    0xE584701C          @ 020F20F4
    .word    0xE5846020          @ 020F20F8
    .word    0xE5840024          @ 020F20FC
    .word    0xE5840028          @ 020F2100
    .word    0xE584002C          @ 020F2104
    .word    0xE2400001          @ 020F2108
    .word    0xE5840030          @ 020F210C
    .word    0xE5840040          @ 020F2110
    .word    0xE3A00002          @ 020F2114
    .word    0xE5840034          @ 020F2118
    .word    0xE3550002          @ 020F211C
    .word    0xBA000002          @ 020F2120
    .word    0xE3550007          @ 020F2124
    .word    0xD2450002          @ 020F2128
    .word    0xD5840034          @ 020F212C
    .word    0xE3A05000          @ 020F2130
    .word    0xE3A06001          @ 020F2134
    .word    0xE28D000C          @ 020F2138
    .word    0xE58D600C          @ 020F213C
    .word    0xE58D5010          @ 020F2140
    .word    0xE58D5014          @ 020F2144
    .word    0xE58D0000          @ 020F2148
    .word    0xE1A01006          @ 020F214C
    .word    0xE1A03005          @ 020F2150
    .hword   0x0015              @ 020F2154
loc_020F2156:
    b        loc_020F289A             @ 020F2156 a0e3
    .word    0xE3A0200F          @ 020F2158
    .word    0xEBFE4A12          @ 020F215C
    .word    0xE5840040          @ 020F2160
    .word    0xE3A0000E          @ 020F2164
    .word    0xE58D0000          @ 020F2168
    .word    0xE3A0000A          @ 020F216C
    .word    0xE58D0004          @ 020F2170
    .word    0xE1A00006          @ 020F2174
    .word    0xE1A02006          @ 020F2178
    .word    0xE1A03005          @ 020F217C
    .word    0xE58D5008          @ 020F2180
    .word    0xE3A01002          @ 020F2184
    .word    0xEBFFEAAD          @ 020F2188
    .word    0xE5840044          @ 020F218C
    .word    0xE594001C          @ 020F2190
    .word    0xE5941034          @ 020F2194
    .word    0xEBFECDB3          @ 020F2198
    .word    0xE1A01000          @ 020F219C
    .word    0xE5940044          @ 020F21A0
    .word    0xEBFFEB4D          @ 020F21A4
    .word    0xE1A00006          @ 020F21A8
    .word    0xE28DD030          @ 020F21AC
    .word    0xE8BD81F0          @ 020F21B0

@ ======================================================================
@ sub_020F21B4  [thumb]  addr=0x020F21B4 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F21B4:
    .thumb
    push     {r4, r5, r6, lr}         @ 020F21B4 70b5
    lsls     r3, r4, #8               @ 020F21B6 2302
    movs     r2, #0x28                @ 020F21B8 2822
    lsls     r7, r1, #8               @ 020F21BA 0f02
    cmp      r0, #0x84                @ 020F21BC 8428
    lsls     r7, r1, #8               @ 020F21BE 0f02

@ ======================================================================
@ sub_020F21C0  [thumb]  addr=0x020F21C0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F21C0:
    .thumb
    ands     r0, r1                   @ 020F21C0 0840
    .hword   0xE92D              @ 020F21C2
    .word    0xEBFFFFAE          @ 020F21C4
    .word    0xE3500000          @ 020F21C8
    .word    0x15900028          @ 020F21CC
    .word    0x03A00000          @ 020F21D0
    .word    0xE8BD8008          @ 020F21D4

@ ======================================================================
@ sub_020F21D8  [arm]  addr=0x020F21D8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2084
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F21D8:
    .arm
    push     {r3, lr}                 @ 020F21D8 08402de9
    bl       sub_020F2084             @ 020F21DC a8ffffeb
    cmp      r0, #0                   @ 020F21E0 000050e3
    moveq    r0, #0                   @ 020F21E4 0000a003
    movne    r1, #1                   @ 020F21E8 0110a013
    strne    r1, [r0, #0x24]          @ 020F21EC 24108015
    movne    r0, r1                   @ 020F21F0 0100a011
    pop      {r3, pc}                 @ 020F21F4 0880bde8
    .word    0xE59F0010          @ 020F21F8
    .word    0xE5900000          @ 020F21FC
    .word    0xE3500000          @ 020F2200
    .word    0x03A00001          @ 020F2204
    .word    0x13A00000          @ 020F2208
    .word    0xE12FFF1E          @ 020F220C

@ ======================================================================
@ sub_020F2210  [thumb]  addr=0x020F2210 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2210:
    .thumb
    push     {r4, r5, r6, lr}         @ 020F2210 70b5
    lsls     r3, r4, #8               @ 020F2212 2302

@ ======================================================================
@ thunk_020F2214  [thumb]  addr=0x020F2214 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F2214:
    .thumb
    movs     r0, #1                   @ 020F2214 0120
    b        loc_020F295A             @ 020F2216 a0e3
    .word    0xE1100112          @ 020F2218
    .word    0x13A02000          @ 020F221C
    .word    0xE1A00002          @ 020F2220
    .word    0xE12FFF1E          @ 020F2224

@ ======================================================================
@ sub_020F2228  [arm]  addr=0x020F2228 size=0x3A0  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: task_get_current, sub_020DFEAC, sub_020E01AC, sub_020DFF38, sub_020DFF58, sub_02079920, thunk_0207A3C0, thunk_0207B370 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2228:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F2228 f84f2de9
    sub      sp, sp, #0x58            @ 020F222C 58d04de2
    ldr      r5, [pc, #0x640]         @ 020F2230 40569fe5
    mov      r4, #6                   @ 020F2234 0640a0e3
    mov      fp, #1                   @ 020F2238 01b0a0e3
    bl       task_get_current         @ 020F223C bf1bfeeb
    mov      r6, r0                   @ 020F2240 0060a0e1
    ldr      r0, [r6, #0x2c]          @ 020F2244 2c0096e5
    mov      r8, #0                   @ 020F2248 0080a0e3
    mov      sb, r8                   @ 020F224C 0890a0e1
    cmp      r0, #0x14                @ 020F2250 140050e3
    ldr      r7, [r6, #0x34]          @ 020F2254 347096e5
    bgt      loc_020F2288             @ 020F2258 0a0000ca
    cmp      r0, #0x14                @ 020F225C 140050e3
    bge      loc_020F26CC             @ 020F2260 190100aa
    cmp      r0, #0                   @ 020F2264 000050e3
    bgt      loc_020F2278             @ 020F2268 020000ca
    beq      loc_020F22B4             @ 020F226C 1000000a
    add      sp, sp, #0x58            @ 020F2270 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2274 f88fbde8
loc_020F2278:
    cmp      r0, #0xa                 @ 020F2278 0a0050e3
    beq      loc_020F2320             @ 020F227C 2700000a
    add      sp, sp, #0x58            @ 020F2280 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2284 f88fbde8
loc_020F2288:
    cmp      r0, #0x28                @ 020F2288 280050e3
    bgt      loc_020F22A4             @ 020F228C 040000ca
    bge      loc_020F27F4             @ 020F2290 570100aa
    cmp      r0, #0x1e                @ 020F2294 1e0050e3
    beq      loc_020F276C             @ 020F2298 3301000a
    add      sp, sp, #0x58            @ 020F229C 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F22A0 f88fbde8
loc_020F22A4:
    cmp      r0, #0x64                @ 020F22A4 640050e3
    beq      loc_020F282C             @ 020F22A8 5f01000a
    add      sp, sp, #0x58            @ 020F22AC 58d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F22B0 f88fbde8
loc_020F22B4:
    ldr      r1, [pc, #0x5c0]         @ 020F22B4 c0159fe5 | ptr 0x02144A68
    mov      r0, r8                   @ 020F22B8 0800a0e1
    mov      r3, r8                   @ 020F22BC 0830a0e1
    str      r8, [sp]                 @ 020F22C0 00808de5
    mov      r2, #8                   @ 020F22C4 0820a0e3
    bl       sub_020DFEAC             @ 020F22C8 f7b6ffeb
    str      r0, [r6, #0x30]          @ 020F22CC 300086e5
    ldr      r2, [r6, #0x20]          @ 020F22D0 202096e5
    mov      r1, r8                   @ 020F22D4 0810a0e1
    bl       sub_020E01AC             @ 020F22D8 b3b7ffeb
    ldr      r0, [r6, #0x30]          @ 020F22DC 300096e5
    ldr      r2, [r6, #0x34]          @ 020F22E0 342096e5
    mov      r1, fp                   @ 020F22E4 0b10a0e1
    bl       sub_020E01AC             @ 020F22E8 afb7ffeb
    ldr      r0, [r6, #0x30]          @ 020F22EC 300096e5
    ldr      r1, [pc, #0x588]         @ 020F22F0 88159fe5 | ptr 0x02144AE8
    bl       sub_020DFF38             @ 020F22F4 0fb7ffeb
    ldr      r0, [r6, #0x30]          @ 020F22F8 300096e5
    mov      r1, r8                   @ 020F22FC 0810a0e1
    bl       sub_020DFF58             @ 020F2300 14b7ffeb
    ldr      r0, [r6, #0x30]          @ 020F2304 300096e5
    mov      r1, fp                   @ 020F2308 0b10a0e1
    bl       sub_020DFF58             @ 020F230C 11b7ffeb
    mov      r0, #0xa                 @ 020F2310 0a00a0e3
    add      sp, sp, #0x58            @ 020F2314 58d08de2
    str      r0, [r6, #0x2c]          @ 020F2318 2c0086e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F231C f88fbde8
loc_020F2320:
    mov      r0, #3                   @ 020F2320 0300a0e3
    bl       sub_02079920             @ 020F2324 7d1dfeeb
    cmp      r0, #0                   @ 020F2328 000050e3
    addeq    sp, sp, #0x58            @ 020F232C 58d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2330 f88fbd08
    ldr      r0, [r6, #0x24]          @ 020F2334 240096e5
    cmp      r0, #1                   @ 020F2338 010050e3
    moveq    r0, #0x64                @ 020F233C 6400a003
    addeq    sp, sp, #0x58            @ 020F2340 58d08d02
    streq    r0, [r6, #0x2c]          @ 020F2344 2c008605
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2348 f88fbd08
    bl       thunk_0207A3C0           @ 020F234C 1b20feeb
    tst      r0, #2                   @ 020F2350 020010e3
    movne    sb, fp                   @ 020F2354 0b90a011
    bl       thunk_0207A3C0           @ 020F2358 1820feeb
    tst      r0, #1                   @ 020F235C 010010e3
    movne    r8, #1                   @ 020F2360 0180a013
    bl       thunk_0207B370           @ 020F2364 0124feeb
    cmp      r0, #0                   @ 020F2368 000050e3
    beq      loc_020F23C0             @ 020F236C 1300000a
    bl       touch_get_x              @ 020F2370 0e24feeb
    mov      r4, r0                   @ 020F2374 0040a0e1
    bl       touch_get_y              @ 020F2378 1024feeb
    mov      r3, r0                   @ 020F237C 0030a0e1
    ldr      r0, [r6, #0x30]          @ 020F2380 300096e5
    mov      r2, r4                   @ 020F2384 0420a0e1
    mvn      r1, #0                   @ 020F2388 0010e0e3
    bl       sub_020E00F0             @ 020F238C 57b7ffeb
    cmp      r0, #7                   @ 020F2390 070050e3
    moveq    sb, #1                   @ 020F2394 0190a003
    beq      sub_020F25C8             @ 020F2398 8a00000a
    cmp      r0, #0                   @ 020F239C 000050e3
    blt      sub_020F25C8             @ 020F23A0 880000ba
    cmp      r0, #5                   @ 020F23A4 050050e3
    bgt      sub_020F25C8             @ 020F23A8 860000ca
    ldr      r1, [r6, #0x34]          @ 020F23AC 341096e5
    cmp      r0, r1                   @ 020F23B0 010050e1
    movne    r7, r0                   @ 020F23B4 0070a011
    .thumb
    strh     r1, [r0]                 @ 020F23B8 0180
    lsls     r0, r4, #0xe             @ 020F23BA a003
    lsls     r1, r0, #2               @ 020F23BC 8100
    and.w    pc, r0, lr, ror #7       @ 020F23BE 00eafe1f
    .byte    0xFE                @ 020F23C2
    .byte    0xEB                @ 020F23C3
    .arm
    tst      r0, #0x40                @ 020F23C4 400010e3
    beq      loc_020F23E8             @ 020F23C8 0600000a
    ldr      r0, [r6, #0x34]          @ 020F23CC 340096e5
    add      r2, r0, #3               @ 020F23D0 032080e2
loc_020F23D4:
    smull    r0, r7, r5, r2           @ 020F23D4 9502c7e0
    add      r7, r7, r2, lsr #31      @ 020F23D8 a27f87e0
    smull    r0, r1, r4, r7           @ 020F23DC 9407c1e0
    .thumb
loc_020F23E0:
    strb     r0, [r0]                 @ 020F23E0 0070
    b        loc_020F246A             @ 020F23E2 42e0
    .word    0xEA000077          @ 020F23E4
    .arm
loc_020F23E8:
    bl       thunk_0207A3C0           @ 020F23E8 f41ffeeb
    tst      r0, #0x80                @ 020F23EC 800010e3
    ldr      r0, [r6, #0x34]          @ 020F23F0 340096e5
    beq      loc_020F2400             @ 020F23F4 0100000a
    add      r2, r0, #9               @ 020F23F8 092080e2
    b        loc_020F23D4             @ 020F23FC f4ffffea
loc_020F2400:
    cmp      r0, #0                   @ 020F2400 000050e3
    .thumb
loc_020F2404:
    movs     r7, r6                   @ 020F2404 3700
    rev      r0, r0                   @ 020F2406 00ba
    movs     r2, r0                   @ 020F2408 0200
    b        loc_020F2AAE             @ 020F240A 50e3
    .word    0xCA000035          @ 020F240C
    .word    0xE3A0A001          @ 020F2410
    .word    0xE3500000          @ 020F2414
    .word    0x13A0A000          @ 020F2418
    .word    0xEBFE1FF3          @ 020F241C
    .word    0xE2000020          @ 020F2420
    .word    0xE3500020          @ 020F2424
    .word    0x1A000007          @ 020F2428
    .word    0xE35A0000          @ 020F242C
    .word    0x03A00001          @ 020F2430
    .word    0x0A000005          @ 020F2434
    .word    0xEBFE1FE0          @ 020F2438
    .word    0xE2000020          @ 020F243C
    .word    0xE3500020          @ 020F2440
    .word    0x03A00001          @ 020F2444
    .word    0x0A000000          @ 020F2448
    .word    0xE3A00000          @ 020F244C
    .word    0xE3500000          @ 020F2450
    .word    0xE5960034          @ 020F2454
    .word    0x0A000007          @ 020F2458
    .word    0xE2802005          @ 020F245C
    .word    0xE0C70295          @ 020F2460
    .word    0xE0877FA2          @ 020F2464
    .hword   0x0794              @ 020F2468
loc_020F246A:
    b        loc_020F25F0             @ 020F246A c1e0
    .word    0xE0427000          @ 020F246C
    .word    0xE3570005          @ 020F2470
    .word    0x03A07002          @ 020F2474
    .word    0xEA000052          @ 020F2478
    .word    0xE3A0A001          @ 020F247C
    .word    0xE3500002          @ 020F2480
    .word    0x13A0A000          @ 020F2484
    .word    0xEBFE1FD8          @ 020F2488
    .word    0xE2000010          @ 020F248C
    .word    0xE3500010          @ 020F2490
    .word    0x1A000007          @ 020F2494
    .word    0xE35A0000          @ 020F2498
    .word    0x03A00001          @ 020F249C
    .word    0x0A000005          @ 020F24A0
    .word    0xEBFE1FC5          @ 020F24A4
    .word    0xE2000010          @ 020F24A8
    .word    0xE3500010          @ 020F24AC
    .word    0x03A00001          @ 020F24B0
    .word    0x0A000000          @ 020F24B4
    .word    0xE3A00000          @ 020F24B8
    .word    0xE3500000          @ 020F24BC
    .word    0x0A000040          @ 020F24C0
    .word    0xE5960034          @ 020F24C4
    .word    0xE2802007          @ 020F24C8
    .word    0xE0C70295          @ 020F24CC
    .word    0xE0877FA2          @ 020F24D0
    .word    0xE0C10794          @ 020F24D4
    .word    0xE0427000          @ 020F24D8
    .word    0xE3570003          @ 020F24DC
    .word    0x03A07000          @ 020F24E0
    .word    0xEA000037          @ 020F24E4
    .word    0xE3500003          @ 020F24E8
    .word    0xBA000035          @ 020F24EC
    .word    0xE3500005          @ 020F24F0
    .word    0xCA000033          @ 020F24F4
    .word    0xE3A0A001          @ 020F24F8
    .word    0xE3500003          @ 020F24FC
    .word    0x13A0A000          @ 020F2500
    .word    0xEBFE1FB9          @ 020F2504
    .word    0xE2000020          @ 020F2508
    .word    0xE3500020          @ 020F250C
    .word    0x1A000007          @ 020F2510
    .word    0xE35A0000          @ 020F2514
    .word    0x03A00001          @ 020F2518
    .word    0x0A000005          @ 020F251C
    .word    0xEBFE1FA6          @ 020F2520
    .word    0xE2000020          @ 020F2524
    .word    0xE3500020          @ 020F2528
    .word    0x03A00001          @ 020F252C
    .word    0x0A000000          @ 020F2530
    .word    0xE3A00000          @ 020F2534
    .word    0xE3500000          @ 020F2538
    .word    0xE5960034          @ 020F253C
    .word    0x0A000007          @ 020F2540
    .word    0xE2802005          @ 020F2544
    .word    0xE0C70295          @ 020F2548
    .word    0xE0877FA2          @ 020F254C
    .word    0xE0C10794          @ 020F2550
    .word    0xE0427000          @ 020F2554
    .word    0xE3570002          @ 020F2558
    .word    0x03A07005          @ 020F255C
    .word    0xEA000018          @ 020F2560
    .word    0xE3A0A001          @ 020F2564
    .word    0xE3500005          @ 020F2568
    .word    0x13A0A000          @ 020F256C
    .word    0xEBFE1F9E          @ 020F2570
    .word    0xE2000010          @ 020F2574
    .word    0xE3500010          @ 020F2578
    .word    0x1A000007          @ 020F257C
    .word    0xE35A0000          @ 020F2580
    .word    0x03A00001          @ 020F2584
    .word    0x0A000005          @ 020F2588
    .word    0xEBFE1F8B          @ 020F258C
    .word    0xE2000010          @ 020F2590
    .word    0xE3500010          @ 020F2594
    .word    0x03A00001          @ 020F2598
    .word    0x0A000000          @ 020F259C
    .word    0xE3A00000          @ 020F25A0
    .word    0xE3500000          @ 020F25A4
    .word    0x0A000006          @ 020F25A8
    .word    0xE5960034          @ 020F25AC
    .word    0xE2802007          @ 020F25B0
    .word    0xE0C70295          @ 020F25B4
    .word    0xE0877FA2          @ 020F25B8
    .word    0xE0C10794          @ 020F25BC
    .word    0xE0527000          @ 020F25C0
    .word    0x03A07003          @ 020F25C4

@ ======================================================================
@ sub_020F25C8  [arm]  addr=0x020F25C8 size=0x1F4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E01AC, sub_020DFF58, thunk_020F2214, sub_0208C1D4, sub_0208C2DC, msg_get_string, sub_020ECEE0, sub_02080E98 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F25C8:
    .arm
    cmp      sb, #0                   @ 020F25C8 000059e3
    beq      loc_020F2618             @ 020F25CC 1100000a
    ldr      r0, [r6, #0x30]          @ 020F25D0 300096e5
    mov      r1, fp                   @ 020F25D4 0b10a0e1
    sub      r2, fp, #2               @ 020F25D8 02204be2
    bl       sub_020E01AC             @ 020F25DC f2b6ffeb
    ldr      r0, [r6, #0x30]          @ 020F25E0 300096e5
    mov      r1, fp                   @ 020F25E4 0b10a0e1
    bl       sub_020DFF58             @ 020F25E8 5ab6ffeb
    ldr      r0, [r6, #0x30]          @ 020F25EC 300096e5
    .thumb
loc_020F25F0:
    asrs     r6, r3, #0x20            @ 020F25F0 1e10
    b        loc_020F2D36             @ 020F25F2 a0e3
    .word    0xEBFFB657          @ 020F25F4
    .word    0xE3A00002          @ 020F25F8
    .word    0xEBFE66F4          @ 020F25FC
    .word    0xE5960044          @ 020F2600
    .word    0xEBFFEA58          @ 020F2604
    .word    0xE3A00014          @ 020F2608
    .word    0xE28DD058          @ 020F260C
    .word    0xE586002C          @ 020F2610
    .word    0xE8BD8FF8          @ 020F2614
    .arm
loc_020F2618:
    cmp      r8, #0                   @ 020F2618 000058e3
    beq      loc_020F2660             @ 020F261C 0f00000a
    ldr      r0, [r6, #0x20]          @ 020F2620 200096e5
    ldr      r1, [r6, #0x34]          @ 020F2624 341096e5
    bl       thunk_020F2214           @ 020F2628 f9feffeb
    cmp      r0, #0                   @ 020F262C 000050e3
    beq      loc_020F2658             @ 020F2630 0800000a
    ldr      r0, [r6, #0x30]          @ 020F2634 300096e5
    mov      r1, #0x14                @ 020F2638 1410a0e3
    bl       sub_020DFF58             @ 020F263C 45b6ffeb
    mov      r0, #1                   @ 020F2640 0100a0e3
    bl       sub_0208C1D4             @ 020F2644 e266feeb
    mov      r0, #0x28                @ 020F2648 2800a0e3
    add      sp, sp, #0x58            @ 020F264C 58d08de2
    str      r0, [r6, #0x2c]          @ 020F2650 2c0086e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2654 f88fbde8
loc_020F2658:
    mov      r0, #3                   @ 020F2658 0300a0e3
    bl       sub_0208C1D4             @ 020F265C dc66feeb
loc_020F2660:
    ldr      r0, [r6, #0x34]          @ 020F2660 340096e5
    cmp      r7, r0                   @ 020F2664 000057e1
    addeq    sp, sp, #0x58            @ 020F2668 58d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F266C f88fbd08
    str      r7, [r6, #0x34]          @ 020F2670 347086e5
    ldr      r0, [r6, #0x30]          @ 020F2674 300096e5
    mov      r1, fp                   @ 020F2678 0b10a0e1
    mov      r2, r7                   @ 020F267C 0720a0e1
    bl       sub_020E01AC             @ 020F2680 c9b6ffeb
    ldr      r0, [r6, #0x30]          @ 020F2684 300096e5
    mov      r1, fp                   @ 020F2688 0b10a0e1
    bl       sub_020DFF58             @ 020F268C 31b6ffeb
    ldr      r0, [r6, #0x30]          @ 020F2690 300096e5
    mov      r1, #0xa                 @ 020F2694 0a10a0e3
    bl       sub_020DFF58             @ 020F2698 2eb6ffeb
    mov      r0, #0                   @ 020F269C 0000a0e3
    bl       sub_0208C2DC             @ 020F26A0 0d67feeb
    mov      r0, #0                   @ 020F26A4 0000a0e3
    bl       sub_0208C1D4             @ 020F26A8 c966feeb
    ldr      r0, [r6, #0x1c]          @ 020F26AC 1c0096e5
    ldr      r1, [r6, #0x34]          @ 020F26B0 341096e5
    bl       msg_get_string           @ 020F26B4 6cccfeeb
    mov      r1, r0                   @ 020F26B8 0010a0e1
    ldr      r0, [r6, #0x44]          @ 020F26BC 440096e5
    bl       sub_020ECEE0             @ 020F26C0 06eaffeb
    .thumb
loc_020F26C4:
    beq      loc_020F2778             @ 020F26C4 58d0
    b        loc_020F2BE4             @ 020F26C6 8de2
    .word    0xE8BD8FF8          @ 020F26C8
    .arm
loc_020F26CC:
    mov      r0, r8                   @ 020F26CC 0800a0e1
    bl       sub_02080E98             @ 020F26D0 f039feeb
    str      r0, [r6, #0x38]          @ 020F26D4 380086e5
    ldr      r0, [r6, #0x1c]          @ 020F26D8 1c0096e5
    .thumb
loc_020F26DC:
    asrs     r4, r0, #0x20            @ 020F26DC 0410
    b        loc_020F2A22             @ 020F26DE a0e1
    .word    0xEBFECC61          @ 020F26E0
    .word    0xE1A05000          @ 020F26E4
    .word    0xE596001C          @ 020F26E8
    .word    0xE3A01007          @ 020F26EC
    .word    0xEBFECC5D          @ 020F26F0
    .word    0xE58D0004          @ 020F26F4
    .word    0xE3A04008          @ 020F26F8
    .word    0xE596001C          @ 020F26FC
    .word    0xE1A01004          @ 020F2700
    .word    0xEBFECC58          @ 020F2704
    .word    0xE58D0008          @ 020F2708
    .word    0xE3A0000B          @ 020F270C
    .word    0xE5CD0018          @ 020F2710
    .word    0xE3A0000C          @ 020F2714
    .word    0xE5CD0019          @ 020F2718
    .word    0xE3A0000D          @ 020F271C
    .word    0xE2441009          @ 020F2720
    .word    0xE5CD001A          @ 020F2724
    .word    0xE286003C          @ 020F2728
    .word    0xE58D1014          @ 020F272C
    .word    0xE58D0030          @ 020F2730
    .word    0xE1A01005          @ 020F2734
    .word    0xE28D000C          @ 020F2738
    .word    0xE28D2004          @ 020F273C
    .word    0xE58D800C          @ 020F2740
    .word    0xE58D8010          @ 020F2744
    .word    0xE58D801C          @ 020F2748
    .word    0xE58D8038          @ 020F274C
    .word    0xE58DB020          @ 020F2750
    .word    0xE58DB034          @ 020F2754
    .word    0xEBFE99D8          @ 020F2758
    .word    0xE3A0001E          @ 020F275C
    .word    0xE28DD058          @ 020F2760
    .word    0xE586002C          @ 020F2764
    .word    0xE8BD8FF8          @ 020F2768
    .arm
loc_020F276C:
    bl       sub_0209AB68             @ 020F276C fda0feeb
    cmp      r0, #0                   @ 020F2770 000050e3
    addeq    sp, sp, #0x58            @ 020F2774 58d08d02
    .thumb
loc_020F2778:
    ldrh     r0, [r7, #0x3e]          @ 020F2778 f88f
    lsrs     r5, r7, #2               @ 020F277A bd08
    asrs     r0, r7, #0x20            @ 020F277C 3810
    b        loc_020F22AE             @ 020F277E 96e5
    .word    0xE1A00008          @ 020F2780
    .word    0xEBFE39CD          @ 020F2784
    .word    0xE596003C          @ 020F2788
    .word    0xE3500000          @ 020F278C
    .word    0x0586B028          @ 020F2790
    .word    0x03A00064          @ 020F2794
    .word    0x028DD058          @ 020F2798
    .word    0x0586002C          @ 020F279C
    .word    0x08BD8FF8          @ 020F27A0
    .word    0xE5960030          @ 020F27A4
    .word    0xE5962034          @ 020F27A8
    .word    0xE1A0100B          @ 020F27AC
    .word    0xEBFFB67D          @ 020F27B0
    .word    0xE5960030          @ 020F27B4
    .word    0xE1A0100B          @ 020F27B8

@ ======================================================================
@ sub_020F27BC  [thumb]  addr=0x020F27BC size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F27BC:
    .thumb
    push     {r0, r2, r5, r6, r7, lr} @ 020F27BC e5b5
    .hword   0xEBFF              @ 020F27BE
    .word    0xE5960030          @ 020F27C0
    .word    0xE3A01028          @ 020F27C4

@ ======================================================================
@ sub_020F27C8  [thumb]  addr=0x020F27C8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020E0014
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F27C8:
    .thumb
    push     {r1, r5, r6, r7, lr}     @ 020F27C8 e2b5
    .hword   0xEBFF              @ 020F27CA
loc_020F27CC:
    movs     r4, r3                   @ 020F27CC 1c00
    b        loc_020F22FE             @ 020F27CE 96e5
    .word    0xE5961034          @ 020F27D0
    .word    0xEBFECC24          @ 020F27D4
    .word    0xE1A01000          @ 020F27D8
    .word    0xE5960044          @ 020F27DC
    .word    0xEBFFE9BE          @ 020F27E0
    .word    0xE3A0000A          @ 020F27E4
    .word    0xE28DD058          @ 020F27E8
    .word    0xE586002C          @ 020F27EC
    .word    0xE8BD8FF8          @ 020F27F0
    .arm
loc_020F27F4:
    ldr      r0, [r6, #0x30]          @ 020F27F4 300096e5
    mov      r1, r4                   @ 020F27F8 0410a0e1
    mov      r2, #0x10                @ 020F27FC 1020a0e3
    bl       sub_020E0014             @ 020F2800 03b6ffeb
    cmp      r0, #0                   @ 020F2804 000050e3
    addeq    sp, sp, #0x58            @ 020F2808 58d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F280C f88fbd08
    ldr      r1, [r6, #0x34]          @ 020F2810 341096e5
    mov      r0, #0x64                @ 020F2814 6400a0e3
    add      r1, r1, #2               @ 020F2818 021081e2
    str      r1, [r6, #0x28]          @ 020F281C 281086e5
    add      sp, sp, #0x58            @ 020F2820 58d08de2
    str      r0, [r6, #0x2c]          @ 020F2824 2c0086e5
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2828 f88fbde8
loc_020F282C:
    ldr      r0, [r6, #0x24]          @ 020F282C 240096e5
    cmp      r0, #0                   @ 020F2830 000050e3
    addeq    sp, sp, #0x58            @ 020F2834 58d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F2838 f88fbd08
    ldr      r0, [r6, #0x30]          @ 020F283C 300096e5

@ ======================================================================
@ sub_020F2840  [thumb]  addr=0x020F2840 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2840:
    .thumb
    push     {r2, r5, r6, r7, lr}     @ 020F2840 e4b5
    .hword   0xEBFF              @ 020F2842
    .word    0xE5960040          @ 020F2844
    .word    0xE2481001          @ 020F2848
    .word    0xE1500001          @ 020F284C
    .word    0x0A000002          @ 020F2850
    .word    0xEBFE4952          @ 020F2854
    .word    0xE2480001          @ 020F2858
    .word    0xE5860040          @ 020F285C
    .word    0xE5960044          @ 020F2860
    .word    0xEBFFE972          @ 020F2864
    .word    0xE1A00006          @ 020F2868
    .word    0xEBFE1A29          @ 020F286C
    .word    0xE28DD058          @ 020F2870
    .word    0xE8BD8FF8          @ 020F2874
    .word    0x2AAAAAAB          @ 020F2878
    .word    0x02144A68          @ 020F287C
    .word    0x02144AE8          @ 020F2880
    .word    0xE59F0008          @ 020F2884
    .word    0xE3A01000          @ 020F2888
    .word    0xE5801000          @ 020F288C
    .word    0xE12FFF1E          @ 020F2890

@ ======================================================================
@ sub_020F2894  [thumb]  addr=0x020F2894 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2894:
    .thumb
    push     {r4, r5, r6, lr}         @ 020F2894 70b5
    lsls     r3, r4, #8               @ 020F2896 2302

@ ======================================================================
@ sub_020F2898  [thumb]  addr=0x020F2898 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2898:
    .thumb
    ands     r0, r1                   @ 020F2898 0840
loc_020F289A:
    push.w   {r2, r4}                 @ 020F289A 2de91400
    b        loc_020F23E0             @ 020F289E 9fe5
    .word    0xE5900000          @ 020F28A0
    .word    0xE3500000          @ 020F28A4
    .word    0x03A00000          @ 020F28A8
    .word    0x08BD8008          @ 020F28AC
    .word    0xEBFE1A29          @ 020F28B0
    .hword   0x8008              @ 020F28B4
loc_020F28B6:
    pop.w    {r2, r4, r5, r6, r8, sl, ip, sp, pc} @ 020F28B6 bde874b5
    lsls     r3, r4, #8               @ 020F28BA 2302

@ ======================================================================
@ thunk_020F28BC  [thumb]  addr=0x020F28BC size=0x40  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F28BC:
    .thumb
    ands     r0, r7                   @ 020F28BC 3840
    push.w   {r2, r4, r5, lr}         @ 020F28BE 2de93440
    b        loc_020F2404             @ 020F28C2 9fe5
    .word    0xE1A05000          @ 020F28C4
    .word    0xE5940000          @ 020F28C8
    .word    0xE3500000          @ 020F28CC
    .word    0x13A00000          @ 020F28D0
    .word    0x18BD8038          @ 020F28D4
    .word    0xE59F0020          @ 020F28D8
    .word    0xE59F1020          @ 020F28DC
    .word    0xE3A02C02          @ 020F28E0
    .word    0xEBFE19D5          @ 020F28E4
    .word    0xE5902014          @ 020F28E8
    .word    0xE1A01005          @ 020F28EC
    .word    0xE5842000          @ 020F28F0
    .word    0xEB00003E          @ 020F28F4
    .word    0xE8BD8038          @ 020F28F8

@ ======================================================================
@ sub_020F28FC  [thumb]  addr=0x020F28FC size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F28FC:
    .thumb
    push     {r2, r4, r5, r6, lr}     @ 020F28FC 74b5
    lsls     r3, r4, #8               @ 020F28FE 2302
    cmp      r1, #0xd0                @ 020F2900 d029
    lsls     r7, r1, #8               @ 020F2902 0f02
    cmp      r1, #0xe0                @ 020F2904 e029
    lsls     r7, r1, #8               @ 020F2906 0f02

@ ======================================================================
@ sub_020F2908  [thumb]  addr=0x020F2908 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F2908:
    .thumb
    ands     r0, r1                   @ 020F2908 0840
    push.w   {r2, r3}                 @ 020F290A 2de90c00
    add.w    r0, r0, r0               @ 020F290E 00eb0000
    b        loc_020F2FB6             @ 020F2912 50e3
    .word    0x03A00001          @ 020F2914
    .word    0x13A00000          @ 020F2918
    .word    0xE8BD8008          @ 020F291C

@ ======================================================================
@ sub_020F2920  [arm]  addr=0x020F2920 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2898
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2920:
    .arm
    push     {r3, lr}                 @ 020F2920 08402de9
    bl       sub_020F2898             @ 020F2924 dbffffeb
    cmp      r0, #0                   @ 020F2928 000050e3
    moveq    r0, #0                   @ 020F292C 0000a003
    ldrne    r1, [r0, #0x2c]          @ 020F2930 2c109015
    orrne    r1, r1, #0x80000000      @ 020F2934 02118113
    strne    r1, [r0, #0x2c]          @ 020F2938 2c108015
    movne    r0, #1                   @ 020F293C 0100a013
    pop      {r3, pc}                 @ 020F2940 0880bde8

@ ======================================================================
@ sub_020F2944  [arm]  addr=0x020F2944 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2944:
    .arm
    ldr      r0, [pc, #0x10]          @ 020F2944 10009fe5
    ldr      r0, [r0]                 @ 020F2948 000090e5
    cmp      r0, #0                   @ 020F294C 000050e3
    moveq    r0, #1                   @ 020F2950 0100a003
    movne    r0, #0                   @ 020F2954 0000a013
    bx       lr                       @ 020F2958 1eff2fe1

@ ======================================================================
@ sub_020F295C  [thumb]  addr=0x020F295C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F295C:
    .thumb
    push     {r2, r4, r5, r6, lr}     @ 020F295C 74b5
    lsls     r3, r4, #8               @ 020F295E 2302

@ ======================================================================
@ thunk_020F2960  [thumb]  addr=0x020F2960 size=0x70  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F2960:
    .thumb
    eors     r0, r6                   @ 020F2960 7040
    .hword   0xE92D              @ 020F2962
    .word    0xE1A06000          @ 020F2964
    .word    0xE1A05001          @ 020F2968
    .word    0xEBFFFFC9          @ 020F296C
    .word    0xE1B04000          @ 020F2970
    .word    0x03A00000          @ 020F2974
    .word    0x08BD8070          @ 020F2978
    .word    0xE594002C          @ 020F297C
    .word    0xE3560000          @ 020F2980
    .word    0xE3C00006          @ 020F2984
    .word    0xE584002C          @ 020F2988
    .word    0xBA000003          @ 020F298C
    .word    0xE1A00006          @ 020F2990
loc_020F2994:
    b        loc_020F28B6             @ 020F2994 8fe7
    .hword   0xEBFE              @ 020F2996
    .word    0xE3500000          @ 020F2998
    .word    0x1A000004          @ 020F299C
    .word    0xE594102C          @ 020F29A0
    .word    0xE3A00001          @ 020F29A4
    .word    0xE3811004          @ 020F29A8
    .word    0xE584102C          @ 020F29AC
    .word    0xE8BD8070          @ 020F29B0
    .word    0xE594102C          @ 020F29B4
    .word    0xE3A00001          @ 020F29B8
    .word    0xE3811002          @ 020F29BC
    .word    0xE584102C          @ 020F29C0
    .word    0xE5846030          @ 020F29C4
    .word    0xE5845034          @ 020F29C8
    .word    0xE8BD8070          @ 020F29CC

@ ======================================================================
@ sub_020F29D0  [arm]  addr=0x020F29D0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020F2D4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F29D0:
    .arm
    push     {r3, lr}                 @ 020F29D0 08402de9
    bl       task_get_current         @ 020F29D4 d919feeb
    bl       sub_020F2D4C             @ 020F29D8 db0000eb
    pop      {r3, pc}                 @ 020F29DC 0880bde8
    .word    0xE59F0008          @ 020F29E0
    .word    0xE3A01000          @ 020F29E4
    .word    0xE5801000          @ 020F29E8
    .word    0xE12FFF1E          @ 020F29EC

@ ======================================================================
@ sub_020F29F0  [thumb]  addr=0x020F29F0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F29F0:
    .thumb
    push     {r2, r4, r5, r6, lr}     @ 020F29F0 74b5
    lsls     r3, r4, #8               @ 020F29F2 2302

@ ======================================================================
@ sub_020F29F4  [thumb]  addr=0x020F29F4 size=0x358  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F29F4:
    .thumb
    ldr      r7, [pc, #0x3c0]         @ 020F29F4 f04f
    .hword   0xE92D              @ 020F29F6
    .word    0xE24DD05C          @ 020F29F8
    .word    0xE1A0A000          @ 020F29FC
    .word    0xE28A401C          @ 020F2A00
    .word    0xE891000F          @ 020F2A04
    .word    0xE3A06000          @ 020F2A08
    .word    0xE884000F          @ 020F2A0C
    .word    0xE1A00006          @ 020F2A10
    .word    0xEBFE58C4          @ 020F2A14
    .word    0xE3A05006          @ 020F2A18
    .word    0xE1A00005          @ 020F2A1C
    .word    0xEBFE58C1          @ 020F2A20
    .word    0xE3A04033          @ 020F2A24
    .word    0xE1A00004          @ 020F2A28
    .word    0xEBFE55C1          @ 020F2A2C
    .word    0xE59F2308          @ 020F2A30
    .word    0xE59F1308          @ 020F2A34
    .word    0xE1D280B0          @ 020F2A38
    .word    0xE1D230B2          @ 020F2A3C
    .word    0xE28D0010          @ 020F2A40
    .word    0xE1CD81B0          @ 020F2A44
    .word    0xE1CD31B2          @ 020F2A48
    .word    0xE1D290B4          @ 020F2A4C
    .word    0xE1D280B6          @ 020F2A50
    .word    0xE1D130B0          @ 020F2A54
    .word    0xE28D700C          @ 020F2A58
    .word    0xE1CD91B4          @ 020F2A5C
    .word    0xE1CD81B6          @ 020F2A60
    .word    0xE1D110B2          @ 020F2A64
    .word    0xE1A02004          @ 020F2A68
    .word    0xE1CD30BC          @ 020F2A6C
    .word    0xE1CD10BE          @ 020F2A70
    .word    0xE5DA1024          @ 020F2A74
    .word    0xE58D1000          @ 020F2A78
    .word    0xE98D0081          @ 020F2A7C
    .word    0xE1DA32BA          @ 020F2A80
    .word    0xE59A001C          @ 020F2A84
    .word    0xE59A1020          @ 020F2A88
    .word    0xEBFE53ED          @ 020F2A8C
    .word    0xE1A00004          @ 020F2A90
    .word    0xEBFE55AE          @ 020F2A94
    .word    0xE2800000          @ 020F2A98
    .word    0xE1A00800          @ 020F2A9C
    .word    0xE1A08820          @ 020F2AA0
    .word    0xE1A00004          @ 020F2AA4
    .word    0xEBFE55D3          @ 020F2AA8
    .hword   0x101C              @ 020F2AAC
loc_020F2AAE:
    b        loc_020F25E6             @ 020F2AAE 9ae5
    .word    0xE3A00007          @ 020F2AB0
    .word    0xE58D102C          @ 020F2AB4
    .word    0xE59A1020          @ 020F2AB8
    .word    0xE3A0200B          @ 020F2ABC
    .word    0xE58D1030          @ 020F2AC0
    .word    0xE58D0038          @ 020F2AC4
    .word    0xE58D5034          @ 020F2AC8
    .word    0xE5DA3024          @ 020F2ACC
    .word    0xE3A0001C          @ 020F2AD0
    .word    0xE3A0100E          @ 020F2AD4
    .word    0xE1CD04BC          @ 020F2AD8
    .word    0xE2830003          @ 020F2ADC
    .word    0xE58D003C          @ 020F2AE0
    .hword   0x0002              @ 020F2AE4
loc_020F2AE6:
    b        loc_020F322A             @ 020F2AE6 a0e3
    .word    0xE58D2040          @ 020F2AE8
    .word    0xE58D1044          @ 020F2AEC
    .word    0xE1CD04BE          @ 020F2AF0
    .word    0xE1CD05B0          @ 020F2AF4
    .word    0xE3A00009          @ 020F2AF8
    .word    0xE1CD05B2          @ 020F2AFC
    .word    0xE59F0240          @ 020F2B00
    .word    0xE3A01050          @ 020F2B04
    .word    0xE5900000          @ 020F2B08
    .word    0xE3A02004          @ 020F2B0C
    .word    0xE58D8048          @ 020F2B10
    .word    0xE1CD65B4          @ 020F2B14
    .word    0xEBFCD6EB          @ 020F2B18
    .word    0xE1B04000          @ 020F2B1C
    .word    0x0A000000          @ 020F2B20
    .word    0xEBFE1D7B          @ 020F2B24
    .word    0xE28D102C          @ 020F2B28
    .word    0xE1A00004          @ 020F2B2C
    .word    0xE58A403C          @ 020F2B30
    .word    0xEBFE58C8          @ 020F2B34
    .word    0xE59F0208          @ 020F2B38
    .word    0xE1DD34FC          @ 020F2B3C
    .word    0xE1DD24FE          @ 020F2B40
    .word    0xE5900000          @ 020F2B44
    .word    0xE3A01E19          @ 020F2B48
    .word    0xE1620283          @ 020F2B4C
    .word    0xE1A02882          @ 020F2B50
    .word    0xE0882822          @ 020F2B54
    .word    0xE1A03802          @ 020F2B58
    .word    0xE3A02004          @ 020F2B5C
    .word    0xE1A08823          @ 020F2B60
    .word    0xEBFCD6D8          @ 020F2B64
    .word    0xE1B04000          @ 020F2B68
    .word    0x0A000000          @ 020F2B6C
    .word    0xEBFE1D68          @ 020F2B70
    .word    0xE3A07000          @ 020F2B74
    .word    0xE1A00004          @ 020F2B78
    .word    0xE1A01007          @ 020F2B7C
    .word    0xE3A02E19          @ 020F2B80
    .word    0xE58A4040          @ 020F2B84
    .word    0xEBFC54FE          @ 020F2B88
    .word    0xE3A0B01C          @ 020F2B8C
    .word    0xE1A09007          @ 020F2B90
    .word    0xE3E05000          @ 020F2B94
    .word    0xE3A04001          @ 020F2B98
    .word    0xE59A001C          @ 020F2B9C
    .word    0xE1A01FA7          @ 020F2BA0
loc_020F2BA4:
    movs     r4, r5                   @ 020F2BA4 2c00
    b        loc_020F26C4             @ 020F2BA6 8de5
    .word    0xE59A2020          @ 020F2BA8
    .word    0xE0610F87          @ 020F2BAC
    .word    0xE0910FE0          @ 020F2BB0
    .word    0xE58D2030          @ 020F2BB4
    .word    0xE58D6034          @ 020F2BB8
loc_020F2BBC:
    str      r0, [r7, r0]             @ 020F2BBC 3850
loc_020F2BBE:
    b        loc_020F26DC             @ 020F2BBE 8de5
    .word    0xE5DA0024          @ 020F2BC0
    .word    0xE2800003          @ 020F2BC4
    .word    0xE58D003C          @ 020F2BC8
    .word    0x13A0000E          @ 020F2BCC
    .word    0x03A0000F          @ 020F2BD0
    .word    0xE58D0044          @ 020F2BD4
    .word    0xE1A00087          @ 020F2BD8
    .word    0xE280000B          @ 020F2BDC
    .word    0xE1CD05B2          @ 020F2BE0
loc_020F2BE4:
    movs     r2, r0                   @ 020F2BE4 0200
    b        loc_020F332A             @ 020F2BE6 a0e3
    .word    0xE1CDB4BC          @ 020F2BE8
    .word    0xE1CD04BE          @ 020F2BEC
    .word    0xE1CD05B0          @ 020F2BF0
    .word    0xE58D4040          @ 020F2BF4
    .word    0xE58D8048          @ 020F2BF8
    .word    0xE1CD95B4          @ 020F2BFC
    .word    0xE59A1040          @ 020F2C00
    .word    0xE3A00050          @ 020F2C04
    .word    0xE0201097          @ 020F2C08
    .word    0xE1DD24FC          @ 020F2C0C
    .word    0xE1DD34FE          @ 020F2C10
    .word    0xE28D102C          @ 020F2C14
    .word    0xE1620382          @ 020F2C18
    .word    0xE1A02882          @ 020F2C1C
    .word    0xE0882822          @ 020F2C20
    .word    0xE1A02802          @ 020F2C24
    .word    0xE1A08822          @ 020F2C28
    .word    0xEBFE588A          @ 020F2C2C
    .word    0xE2877001          @ 020F2C30
    .word    0xE3570005          @ 020F2C34
    .word    0xBAFFFFD7          @ 020F2C38
    .word    0xE59A101C          @ 020F2C3C
    .word    0xE3A05001          @ 020F2C40
    .word    0xE3A00010          @ 020F2C44
    .word    0xE3A04028          @ 020F2C48
    .word    0xE58D1018          @ 020F2C4C
    .word    0xE58D0020          @ 020F2C50
    .word    0xE58D501C          @ 020F2C54
    .word    0xE58D4024          @ 020F2C58
    .word    0xE5DA2025          @ 020F2C5C
    .word    0xE28D1018          @ 020F2C60
    .word    0xE28A0048          @ 020F2C64
    .word    0xE5CD2028          @ 020F2C68
    .word    0xE5DA2027          @ 020F2C6C
    .word    0xE3A06000          @ 020F2C70
    .word    0xE5CD2029          @ 020F2C74
    .word    0xE5DA2028          @ 020F2C78
    .word    0xE5CD202A          @ 020F2C7C
    .word    0xEB0017AA          @ 020F2C80
    .word    0xE2443029          @ 020F2C84
    .word    0xE3A07008          @ 020F2C88
    .word    0xE28A201C          @ 020F2C8C
    .word    0xE1A00005          @ 020F2C90
    .word    0xE1A01007          @ 020F2C94
    .word    0xE58A3078          @ 020F2C98
    .word    0xE58A307C          @ 020F2C9C
    .word    0xE58A2044          @ 020F2CA0
    .word    0xEBFECB29          @ 020F2CA4
    .word    0xE1A04000          @ 020F2CA8
    .word    0xE2470009          @ 020F2CAC
    .word    0xE1540000          @ 020F2CB0
    .word    0x1A000006          @ 020F2CB4
    .word    0xEBFECB42          @ 020F2CB8
    .word    0xE1A01005          @ 020F2CBC
    .word    0xE1A02007          @ 020F2CC0
    .word    0xE1A03009          @ 020F2CC4
    .word    0xE1A04000          @ 020F2CC8
    .word    0xEBFECA61          @ 020F2CCC
    .word    0xE1A09005          @ 020F2CD0
    .word    0xE3A05022          @ 020F2CD4
    .word    0xE1A00004          @ 020F2CD8
    .word    0xE1A01005          @ 020F2CDC
    .word    0xEBFECAE1          @ 020F2CE0
    .word    0xE3A01000          @ 020F2CE4
    .word    0xE59A703C          @ 020F2CE8
    .word    0xE2452023          @ 020F2CEC
    .word    0xE58D2000          @ 020F2CF0
    .word    0xE58D0004          @ 020F2CF4
    .word    0xE1A00007          @ 020F2CF8
    .word    0xE1A02001          @ 020F2CFC
    .word    0xE1A03001          @ 020F2D00
    .word    0xEBFE595C          @ 020F2D04
    .word    0xE1A00007          @ 020F2D08
    .word    0xEBFE5964          @ 020F2D0C
    .word    0xE3590000          @ 020F2D10
    .word    0x0A000001          @ 020F2D14
    .word    0xE1A00004          @ 020F2D18
    .word    0xEBFECABD          @ 020F2D1C
    .word    0xEBFECB28          @ 020F2D20
    .word    0xE3A01036          @ 020F2D24
    .word    0xE58A0038          @ 020F2D28
    .word    0xEB004E08          @ 020F2D2C
    .word    0xE58A6080          @ 020F2D30
    .hword   0x0001              @ 020F2D34
loc_020F2D36:
    b        loc_020F347A             @ 020F2D36 a0e3
    .word    0xE28DD05C          @ 020F2D38
    .word    0xE8BD8FF0          @ 020F2D3C
loc_020F2D40:
    ldr      r5, [pc, #0x320]         @ 020F2D40 c84d
    lsls     r4, r2, #8               @ 020F2D42 1402
    ldr      r5, [pc, #0x310]         @ 020F2D44 c44d
    lsls     r4, r2, #8               @ 020F2D46 1402
    adds     r6, #0x14                @ 020F2D48 1436
    lsls     r7, r2, #8               @ 020F2D4A 1702

@ ======================================================================
@ sub_020F2D4C  [thumb]  addr=0x020F2D4C size=0x9C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2D4C:
    .thumb
    ands     r0, r2                   @ 020F2D4C 1040
    stmdb    sp!, {lr}                @ 020F2D4E 2de90040
    b        loc_020F3096             @ 020F2D52 a0e1
    .word    0xE594102C          @ 020F2D54
    .word    0xE3110102          @ 020F2D58
    .word    0x0A000004          @ 020F2D5C
    .word    0xEB000020          @ 020F2D60
    .word    0xE1A00004          @ 020F2D64
    .word    0xEBFE18EA          @ 020F2D68
    .word    0xE3A00001          @ 020F2D6C
    .word    0xE8BD8010          @ 020F2D70
    .word    0xE5940080          @ 020F2D74
    .word    0xE3500000          @ 020F2D78
    .word    0xC2400001          @ 020F2D7C
    .word    0xC5840080          @ 020F2D80
    .hword   0x0001              @ 020F2D84
loc_020F2D86:
    stm      r3!, {r5, r7}            @ 020F2D86 a0c3
    strh     r0, [r2]                 @ 020F2D88 1080
    ldm      r0, {r0, r2, r3, r4, r5, r7} @ 020F2D8A bdc8
    movs     r2, r0                   @ 020F2D8C 0200
    b        loc_020F33B4             @ 020F2D8E 11e3
    .word    0x0A000008          @ 020F2D90
    .word    0xE5941030          @ 020F2D94
    .word    0xE5942034          @ 020F2D98
    .word    0xE2840038          @ 020F2D9C
    .word    0xEB00006C          @ 020F2DA0
    .word    0xE594102C          @ 020F2DA4
    .word    0xE3A0000F          @ 020F2DA8
    .word    0xE3C11002          @ 020F2DAC
    .word    0xE584102C          @ 020F2DB0
    .word    0xE5840080          @ 020F2DB4
    .word    0xE594002C          @ 020F2DB8
    .word    0xE3100004          @ 020F2DBC
    .word    0x0A000006          @ 020F2DC0
    .word    0xE2840038          @ 020F2DC4
    .word    0xEB000041          @ 020F2DC8
    .word    0xE594102C          @ 020F2DCC
    .word    0xE3A0000F          @ 020F2DD0
    .hword   0x1004              @ 020F2DD4
loc_020F2DD6:
    b        loc_020F355C             @ 020F2DD6 c1e3
    .word    0xE584102C          @ 020F2DD8
    .word    0xE5840080          @ 020F2DDC
    .word    0xE3A00001          @ 020F2DE0
    .word    0xE8BD8010          @ 020F2DE4

@ ======================================================================
@ sub_020F2DE8  [arm]  addr=0x020F2DE8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2ED4, sub_020F8F1C, sub_02089218, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2DE8:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020F2DE8 78402de9
    sub      sp, sp, #0xc             @ 020F2DEC 0cd04de2
    mov      r4, r0                   @ 020F2DF0 0040a0e1
    add      r0, r4, #0x38            @ 020F2DF4 380084e2
    bl       sub_020F2ED4             @ 020F2DF8 350000eb
    add      r0, r4, #0x48            @ 020F2DFC 480084e2
    bl       sub_020F8F1C             @ 020F2E00 451800eb
    ldr      r0, [r4, #0x3c]          @ 020F2E04 3c0094e5
    bl       sub_02089218             @ 020F2E08 0259feeb
    ldr      r5, [r4, #0x3c]          @ 020F2E0C 3c5094e5
    cmp      r5, #0                   @ 020F2E10 000055e3
    beq      loc_020F2E1C             @ 020F2E14 0000000a
    bl       alloc_count_dec          @ 020F2E18 c41cfeeb
loc_020F2E1C:
    ldr      r0, [pc, #0xac]          @ 020F2E1C ac009fe5
    mov      r1, r5                   @ 020F2E20 0510a0e1
    ldr      r0, [r0]                 @ 020F2E24 000090e5
    bl       heap_free                @ 020F2E28 33d6fceb
    mov      r6, #0                   @ 020F2E2C 0060a0e3
    mov      r5, #0x50                @ 020F2E30 5050a0e3

@ ======================================================================
@ sub_020F2E34  [arm]  addr=0x020F2E34 size=0xA0  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02089218, sub_020F2E34, alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2E34:
    .arm
    ldr      r0, [r4, #0x40]          @ 020F2E34 400094e5
    mla      r0, r6, r5, r0           @ 020F2E38 960520e0
    bl       sub_02089218             @ 020F2E3C f558feeb
    add      r6, r6, #1               @ 020F2E40 016086e2
    cmp      r6, #5                   @ 020F2E44 050056e3
    blt      sub_020F2E34             @ 020F2E48 f9ffffba
    ldr      r5, [r4, #0x40]          @ 020F2E4C 405094e5
    cmp      r5, #0                   @ 020F2E50 000055e3
    beq      loc_020F2E5C             @ 020F2E54 0000000a
    bl       alloc_count_dec          @ 020F2E58 b41cfeeb
loc_020F2E5C:
    ldr      r0, [pc, #0x6c]          @ 020F2E5C 6c009fe5
    mov      r1, r5                   @ 020F2E60 0510a0e1
    ldr      r0, [r0]                 @ 020F2E64 000090e5
    bl       heap_free                @ 020F2E68 23d6fceb
    mov      r5, #0                   @ 020F2E6C 0050a0e3
    mov      r6, #0x20                @ 020F2E70 2060a0e3
    .thumb
loc_020F2E74:
    str      r0, [r0]                 @ 020F2E74 0060
    b        loc_020F2994             @ 020F2E76 8de5
    .word    0xE594001C          @ 020F2E78
    .word    0xE5941020          @ 020F2E7C
    .word    0xE1A02005          @ 020F2E80
    .word    0xE1A03005          @ 020F2E84
    .word    0xEBFE2248          @ 020F2E88
    .word    0xE58D6000          @ 020F2E8C
    .word    0xE3A00018          @ 020F2E90
    .word    0xE98D0021          @ 020F2E94
    .word    0xE594001C          @ 020F2E98
    .word    0xE5941020          @ 020F2E9C
    .word    0xE1A02005          @ 020F2EA0
    .word    0xE1A03005          @ 020F2EA4
    .word    0xEBFE2991          @ 020F2EA8
    .word    0xE5940038          @ 020F2EAC
    .word    0xEB004DCE          @ 020F2EB0
    .word    0xE1A00005          @ 020F2EB4
    .word    0xEBFE57B9          @ 020F2EB8
    .word    0xE3A00006          @ 020F2EBC
    .word    0xEBFE57B7          @ 020F2EC0
    .word    0xE3A00001          @ 020F2EC4
    .word    0xE28DD00C          @ 020F2EC8
    .word    0xE8BD8078          @ 020F2ECC
    .word    0x02173614          @ 020F2ED0

@ ======================================================================
@ sub_020F2ED4  [arm]  addr=0x020F2ED4 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F8FB8, obj_destroy
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2ED4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F2ED4 f8402de9
    mov      r6, #0                   @ 020F2ED8 0060a0e3
    mov      r4, r0                   @ 020F2EDC 0040a0e1
    sub      r5, r6, #1               @ 020F2EE0 015046e2
    mov      r1, r6                   @ 020F2EE4 0610a0e1
    mov      r2, r5                   @ 020F2EE8 0520a0e1
    add      r0, r4, #0x10            @ 020F2EEC 100084e2
    bl       sub_020F8FB8             @ 020F2EF0 301800eb
    ldr      r0, [r4, #0x40]          @ 020F2EF4 400094e5
    mov      r1, r5                   @ 020F2EF8 0510a0e1
    cmp      r0, r1                   @ 020F2EFC 010050e1
    beq      loc_020F2F0C             @ 020F2F00 0100000a
    bl       obj_destroy              @ 020F2F04 a647feeb
    str      r5, [r4, #0x40]          @ 020F2F08 405084e5
loc_020F2F0C:
    ldr      r0, [r4, #0x44]          @ 020F2F0C 440094e5
    mvn      r5, #0                   @ 020F2F10 0050e0e3
    cmp      r0, r5                   @ 020F2F14 050050e1
    beq      loc_020F2F24             @ 020F2F18 0100000a
    bl       obj_destroy              @ 020F2F1C a047feeb
    str      r5, [r4, #0x44]          @ 020F2F20 445084e5
loc_020F2F24:
    mov      r6, #0                   @ 020F2F24 0060a0e3
    mov      r5, #0x50                @ 020F2F28 5050a0e3

@ ======================================================================
@ sub_020F2F2C  [arm]  addr=0x020F2F2C size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020892D0, sub_020892A4, sub_020F2F2C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F2F2C:
    .arm
    mul      r7, r6, r5               @ 020F2F2C 960507e0
    ldr      r0, [r4, #8]             @ 020F2F30 080094e5
    add      r0, r0, r7               @ 020F2F34 070080e0
    bl       sub_020892D0             @ 020F2F38 e458feeb
    ldr      r0, [r4, #8]             @ 020F2F3C 080094e5
    add      r0, r0, r7               @ 020F2F40 070080e0
    bl       sub_020892A4             @ 020F2F44 d658feeb
    add      r6, r6, #1               @ 020F2F48 016086e2
    cmp      r6, #5                   @ 020F2F4C 050056e3
    blt      sub_020F2F2C             @ 020F2F50 f5ffffba
    pop      {r3, r4, r5, r6, r7, pc} @ 020F2F54 f880bde8

@ ======================================================================
@ sub_020F2F58  [arm]  addr=0x020F2F58 size=0x2A4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F8FB8, obj_destroy, species_get_info
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F2F58:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F2F58 f04f2de9
    sub      sp, sp, #0x2c            @ 020F2F5C 2cd04de2
    mov      sl, r0                   @ 020F2F60 00a0a0e1
    mov      r4, r1                   @ 020F2F64 0140a0e1
    mov      sb, r2                   @ 020F2F68 0290a0e1
    mov      r1, #0                   @ 020F2F6C 0010a0e3
    mov      r2, r4                   @ 020F2F70 0420a0e1
    add      r0, sl, #0x10            @ 020F2F74 10008ae2
    bl       sub_020F8FB8             @ 020F2F78 0e1800eb
    mov      r1, #0                   @ 020F2F7C 0010a0e3
    ldr      r0, [sl, #0x40]          @ 020F2F80 40009ae5
    sub      r1, r1, #1               @ 020F2F84 011041e2
    cmp      r0, r1                   @ 020F2F88 010050e1
    beq      loc_020F2FA0             @ 020F2F8C 0300000a
    bl       obj_destroy              @ 020F2F90 8347feeb
    mov      r0, #0                   @ 020F2F94 0000a0e3
    sub      r0, r0, #1               @ 020F2F98 010040e2
    str      r0, [sl, #0x40]          @ 020F2F9C 40008ae5
loc_020F2FA0:
    mov      r0, r4                   @ 020F2FA0 0400a0e1
    bl       species_get_info         @ 020F2FA4 0be6feeb
    movs     r4, r0                   @ 020F2FA8 0040b0e1
    ldrne    r0, [r4]                 @ 020F2FAC 00009415
    cmpne    r0, #0                   @ 020F2FB0 00005013
    beq      loc_020F302C             @ 020F2FB4 1c00000a
    .thumb
    movs     r4, r0                   @ 020F2FB8 0400
    b        loc_020F2AE6             @ 020F2FBA 94e5
    .word    0xE1D000F0          @ 020F2FBC
    .word    0xE3500000          @ 020F2FC0
    .word    0xBA000018          @ 020F2FC4
    .word    0xE3A03065          @ 020F2FC8
    .hword   0x1034              @ 020F2FCC
loc_020F2FCE:
    b        loc_020F3712             @ 020F2FCE a0e3
    .word    0xE3A00005          @ 020F2FD0
    .word    0xE3A020E0          @ 020F2FD4
    .word    0xE58D3008          @ 020F2FD8
    .word    0xE58D1010          @ 020F2FDC
    .word    0xE58D0018          @ 020F2FE0
    .word    0xE58D200C          @ 020F2FE4
    .word    0xE59A200C          @ 020F2FE8
    .word    0xE3A01000          @ 020F2FEC
    .word    0xE5D2000C          @ 020F2FF0
    .word    0xE3A03000          @ 020F2FF4
    .word    0xE5CD0020          @ 020F2FF8
    .word    0xE5D2000B          @ 020F2FFC
    .word    0xE5CD0021          @ 020F3000
    .word    0xE5920000          @ 020F3004
    .word    0xE3500000          @ 020F3008
    .word    0xE28D0008          @ 020F300C
    .word    0xE58D0000          @ 020F3010
    .word    0xE5940004          @ 020F3014
    .word    0xE5D2200A          @ 020F3018
    .word    0xE1D000F0          @ 020F301C
    .word    0x13A01001          @ 020F3020
    .word    0xEBFE4660          @ 020F3024
    .word    0xE58A0040          @ 020F3028
    .arm
loc_020F302C:
    ldr      r0, [sl, #0x44]          @ 020F302C 44009ae5
    mvn      r5, #0                   @ 020F3030 0050e0e3
    cmp      r0, r5                   @ 020F3034 050050e1
    beq      loc_020F3044             @ 020F3038 0100000a
    bl       obj_destroy              @ 020F303C 5847feeb
    str      r5, [sl, #0x44]          @ 020F3040 44508ae5
loc_020F3044:
    mov      r2, #0x65                @ 020F3044 6520a0e3
    mov      r1, #0xa8                @ 020F3048 a810a0e3
    mov      r0, #0x20                @ 020F304C 2000a0e3
    str      r1, [sp, #0xc]           @ 020F3050 0c108de5
    str      r0, [sp, #0x10]          @ 020F3054 10008de5
    str      r2, [sp, #8]             @ 020F3058 08208de5
    ldr      r3, [sl, #0xc]           @ 020F305C 0c309ae5
    ldrb     r1, [sb]                 @ 020F3060 0010d9e5
    ldrb     r2, [r3, #0xc]           @ 020F3064 0c20d3e5
    ldrb     r0, [sb, #1]             @ 020F3068 0100d9e5
    mov      r8, #0                   @ 020F306C 0080a0e3
    strb     r2, [sp, #0x20]          @ 020F3070 2020cde5
    ldrb     r2, [r3, #0xb]           @ 020F3074 0b20d3e5
    cmp      r1, r0                   @ 020F3078 000051e1
    moveq    r0, #1                   @ 020F307C 0100a003
    movne    r0, #0                   @ 020F3080 0000a013
    .thumb
    movs     r0, r3                   @ 020F3084 1800
    b        loc_020F2BA4             @ 020F3086 8de5
    .word    0xE5CD2021          @ 020F3088
    .word    0xE59A200C          @ 020F308C
    .word    0xE3A01000          @ 020F3090
    .hword   0x0000              @ 020F3094
loc_020F3096:
    b        loc_020F2BBE             @ 020F3096 92e5
    .word    0xE1A03008          @ 020F3098
    .word    0xE3500000          @ 020F309C
    .word    0xE28D0008          @ 020F30A0
    .word    0xE58D0000          @ 020F30A4
    .word    0xE5D22009          @ 020F30A8
    .word    0x13A01001          @ 020F30AC
    .word    0xE3A00033          @ 020F30B0
    .word    0xE2822004          @ 020F30B4
    .word    0xE20220FF          @ 020F30B8
    .word    0xEBFE463A          @ 020F30BC
    .word    0xE58A0044          @ 020F30C0
    .word    0xE5940000          @ 020F30C4
    .word    0xE5900030          @ 020F30C8
    .word    0xE3500000          @ 020F30CC
    .word    0x0A000002          @ 020F30D0
    .word    0xE1D010F0          @ 020F30D4
    .word    0xE3510000          @ 020F30D8
    .word    0xAA00000F          @ 020F30DC
    .word    0xE3A00000          @ 020F30E0
    .word    0xEB004CE2          @ 020F30E4
    .word    0xE3A01000          @ 020F30E8
    .word    0xE59A4008          @ 020F30EC
    .word    0xE2411001          @ 020F30F0
    .word    0xE58D1000          @ 020F30F4
    .word    0xE3A01000          @ 020F30F8
    .word    0xE58D0004          @ 020F30FC
    .word    0xE1A00004          @ 020F3100
    .word    0xE1A02001          @ 020F3104
    .word    0xE1A03001          @ 020F3108
    .word    0xEBFE585A          @ 020F310C
    .word    0xE1A00004          @ 020F3110
    .word    0xEBFE5862          @ 020F3114
    .word    0xE28DD02C          @ 020F3118
    .word    0xE8BD8FF0          @ 020F311C
    .word    0xE59A0000          @ 020F3120
    .word    0xEB004D1C          @ 020F3124
    .word    0xE1A05000          @ 020F3128
    .word    0xEBFFDB3D          @ 020F312C
    .word    0xE3A0401E          @ 020F3130
    .word    0xE1A06000          @ 020F3134
    .word    0xE1A01004          @ 020F3138
    .word    0xEBFEC8D4          @ 020F313C
    .word    0xE1A01005          @ 020F3140
    .word    0xE1A02004          @ 020F3144
    .word    0xE1A03006          @ 020F3148
    .word    0xE1A0B000          @ 020F314C
    .word    0xEBFFDB46          @ 020F3150
    .word    0xE3E04000          @ 020F3154
    .word    0xE3A00050          @ 020F3158
    .word    0xE0050098          @ 020F315C
    .word    0xE59A0008          @ 020F3160
    .word    0xE0800005          @ 020F3164
    .word    0xEBFE5858          @ 020F3168
    .word    0xE1580006          @ 020F316C
    .word    0xAA000017          @ 020F3170
    .word    0xE5D91001          @ 020F3174
    .word    0xE3A00001          @ 020F3178
    .word    0xE1110810          @ 020F317C
    .word    0x11A01000          @ 020F3180
    .word    0xE3A00050          @ 020F3184
    .word    0xE0070098          @ 020F3188
    .word    0xE59A0008          @ 020F318C
    .word    0x03A01003          @ 020F3190
    .word    0xE20110FF          @ 020F3194
    .word    0xE0800007          @ 020F3198
    .word    0xEBFE5831          @ 020F319C
    .word    0xE1A0000B          @ 020F31A0
    .word    0xE1A01008          @ 020F31A4
    .word    0xEBFEC912          @ 020F31A8
    .word    0xE3A01000          @ 020F31AC
    .word    0xE59A5008          @ 020F31B0
    .word    0xE1A02001          @ 020F31B4
    .word    0xE58D4000          @ 020F31B8
    .word    0xE58D0004          @ 020F31BC
    .word    0xE0850007          @ 020F31C0
    .word    0xE1A03001          @ 020F31C4
    .word    0xEBFE582B          @ 020F31C8
    .word    0xE0850007          @ 020F31CC
    .word    0xEA000001          @ 020F31D0
    .word    0xE59A0008          @ 020F31D4
    .word    0xE0800005          @ 020F31D8
    .word    0xEBFE5830          @ 020F31DC
    .word    0xE2888001          @ 020F31E0
    .word    0xE3580005          @ 020F31E4
    .word    0xBAFFFFDA          @ 020F31E8
    .word    0xE1A0000B          @ 020F31EC
    .word    0xEBFEC8CE          @ 020F31F0
    .word    0xE28DD02C          @ 020F31F4
    .word    0xE8BD8FF0          @ 020F31F8

@ ======================================================================
@ sub_020F31FC  [arm]  addr=0x020F31FC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F31FC:
    .arm
    push     {r3, lr}                 @ 020F31FC 08402de9
    ldr      r0, [pc, #0x14]          @ 020F3200 14009fe5
    ldr      r0, [r0]                 @ 020F3204 000090e5
    cmp      r0, #0                   @ 020F3208 000050e3
    moveq    r0, #0                   @ 020F320C 0000a003
    popeq    {r3, pc}                 @ 020F3210 0880bd08
    bl       task_find_by_id          @ 020F3214 d017feeb
    pop      {r3, pc}                 @ 020F3218 0880bde8

@ ======================================================================
@ sub_020F321C  [thumb]  addr=0x020F321C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F321C:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 020F321C 78b5
    lsls     r3, r4, #8               @ 020F321E 2302

@ ======================================================================
@ sub_020F3220  [thumb]  addr=0x020F3220 size=0xC8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F3220:
    .thumb
    lsrs     r0, r7                   @ 020F3220 f840
    .hword   0xE92D              @ 020F3222
    .word    0xE59F70BC          @ 020F3224
    .hword   0x5000              @ 020F3228
loc_020F322A:
    b        loc_020F356E             @ 020F322A a0e1
    .word    0xE5970000          @ 020F322C
    .word    0xE1A06001          @ 020F3230
    .word    0xE3500000          @ 020F3234
    .word    0x13A00000          @ 020F3238
    .word    0x18BD80F8          @ 020F323C
    .word    0xE3A0000A          @ 020F3240
    .word    0xEBFE4230          @ 020F3244
    .word    0xE59F009C          @ 020F3248
    .word    0xE59F109C          @ 020F324C
    .word    0xE3A02C02          @ 020F3250
    .word    0xEBFE1779          @ 020F3254
    .word    0xE1A04000          @ 020F3258
    .word    0xE5940014          @ 020F325C
    .word    0xE3A01000          @ 020F3260
    .word    0xE5870000          @ 020F3264
    .word    0xE5841020          @ 020F3268
    .word    0xE5841024          @ 020F326C
    .word    0xE2840030          @ 020F3270
    .word    0xE584102C          @ 020F3274
    .word    0xEB000967          @ 020F3278
    .word    0xE3560000          @ 020F327C
    .word    0x03550000          @ 020F3280
    .word    0x15940020          @ 020F3284
    .word    0x13800008          @ 020F3288
    .word    0x15840020          @ 020F328C
    .word    0x15845030          @ 020F3290
    .word    0x15846034          @ 020F3294
    .word    0xE3A06001          @ 020F3298
    .word    0xE3A05008          @ 020F329C
    .word    0xE1A00006          @ 020F32A0
    .word    0xE1A01005          @ 020F32A4
    .word    0xEBFEC9A8          @ 020F32A8
    .word    0xE2451009          @ 020F32AC
    .word    0xE584001C          @ 020F32B0
    .word    0xE1500001          @ 020F32B4
    .word    0x1A000008          @ 020F32B8
    .word    0xEBFEC9C1          @ 020F32BC
    .word    0xE1A01006          @ 020F32C0
    .word    0xE1A02005          @ 020F32C4
loc_020F32C8:
    movs     r4, r3                   @ 020F32C8 1c00
    b        loc_020F2DD6             @ 020F32CA 84e5
    .word    0xE3A03000          @ 020F32CC
loc_020F32D0:
    ldm      r0!, {r5, r6, r7}        @ 020F32D0 e0c8
    .hword   0xEBFE              @ 020F32D2
    .word    0xE5940020          @ 020F32D4
    .word    0xE3800004          @ 020F32D8
    .word    0xE5840020          @ 020F32DC
    .word    0xE3A00001          @ 020F32E0
    .word    0xE8BD80F8          @ 020F32E4

@ ======================================================================
@ sub_020F32E8  [thumb]  addr=0x020F32E8 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F32E8:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 020F32E8 78b5
    lsls     r3, r4, #8               @ 020F32EA 2302
    adds     r3, #0x4c                @ 020F32EC 4c33
    lsls     r7, r1, #8               @ 020F32EE 0f02
    subs     r2, #0xa8                @ 020F32F0 a83a
    lsls     r7, r1, #8               @ 020F32F2 0f02

@ ======================================================================
@ sub_020F32F4  [thumb]  addr=0x020F32F4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F32F4:
    .thumb
    ands     r0, r1                   @ 020F32F4 0840
    .hword   0xE92D              @ 020F32F6
    .word    0xEBFFFFBF          @ 020F32F8
    .word    0xE3500000          @ 020F32FC
    .word    0x15900024          @ 020F3300
    .word    0x03E00000          @ 020F3304
    .word    0xE8BD8008          @ 020F3308

@ ======================================================================
@ sub_020F330C  [arm]  addr=0x020F330C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F31FC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020F330C:
    .arm
    push     {r3, lr}                 @ 020F330C 08402de9
    bl       sub_020F31FC             @ 020F3310 b9ffffeb
    cmp      r0, #0                   @ 020F3314 000050e3
    moveq    r0, #0                   @ 020F3318 0000a003
    ldrne    r1, [r0, #0x20]          @ 020F331C 20109015
    orrne    r1, r1, #1               @ 020F3320 01108113
    strne    r1, [r0, #0x20]          @ 020F3324 20108015
    movne    r0, #1                   @ 020F3328 0100a013
    .thumb
    strh     r0, [r1]                 @ 020F332C 0880
    ldm.w    sp!, {r4}                @ 020F332E bde81000
    b        loc_020F2E74             @ 020F3332 9fe5
    .arm
    ldr      r0, [r0]                 @ 020F3334 000090e5
    cmp      r0, #0                   @ 020F3338 000050e3
    moveq    r0, #1                   @ 020F333C 0100a003
    movne    r0, #0                   @ 020F3340 0000a013
    bx       lr                       @ 020F3344 1eff2fe1

@ ======================================================================
@ sub_020F3348  [thumb]  addr=0x020F3348 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3348:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 020F3348 78b5
    lsls     r3, r4, #8               @ 020F334A 2302

@ ======================================================================
@ memset_020F334C  [thumb]  addr=0x020F334C size=0x75C  category=memset
@   - Small leaf loop that only stores memory (memset/fill-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memset_020F334C:
    .thumb
    blx      pc                       @ 020F334C f847
    .hword   0xE92D              @ 020F334E
    .word    0xE24DD0D4          @ 020F3350
    .word    0xE59F4730          @ 020F3354
    .word    0xE3A09001          @ 020F3358
    .word    0xE3A0A000          @ 020F335C
    .word    0xE3A08003          @ 020F3360
    .word    0xEBFE1775          @ 020F3364
    .word    0xE59F1720          @ 020F3368
    .word    0xE1A06000          @ 020F336C
    .word    0xE5912004          @ 020F3370
    .word    0xE5911000          @ 020F3374
    .word    0xE58D2064          @ 020F3378
    .word    0xE58D1060          @ 020F337C
    .word    0xE596102C          @ 020F3380
    .word    0xE59F7708          @ 020F3384
    .word    0xE28D5060          @ 020F3388
    .word    0xE1510007          @ 020F338C
    .word    0xCA000028          @ 020F3390
    .word    0xAA0000E5          @ 020F3394
    .word    0xE59F86F8          @ 020F3398
    .word    0xE1510008          @ 020F339C
    .word    0xCA000011          @ 020F33A0
    .word    0xAA000086          @ 020F33A4
    .word    0xE3510FFA          @ 020F33A8
    .word    0xCA000004          @ 020F33AC
    .word    0xAA00005C          @ 020F33B0
loc_020F33B4:
    movs     r0, r0                   @ 020F33B4 0000
    b        loc_020F3A5C             @ 020F33B6 51e3
    .word    0x0A000052          @ 020F33B8
    .word    0xE28DD0D4          @ 020F33BC
    .word    0xE8BD87F8          @ 020F33C0
    .word    0xE24800C8          @ 020F33C4
    .word    0xE1510000          @ 020F33C8
    .word    0xCA000002          @ 020F33CC
    .word    0x0A000063          @ 020F33D0
    .word    0xE28DD0D4          @ 020F33D4
    .word    0xE8BD87F8          @ 020F33D8
    .word    0xE3510E4B          @ 020F33DC
    .word    0x0A00006D          @ 020F33E0
    .word    0xE28DD0D4          @ 020F33E4
    .word    0xE8BD87F8          @ 020F33E8
    .word    0xE2880E32          @ 020F33EC
    .word    0xE1510000          @ 020F33F0
    .word    0xCA000004          @ 020F33F4
    .word    0xAA000095          @ 020F33F8
    .word    0xE3510E7D          @ 020F33FC
    .word    0x0A000080          @ 020F3400
    .word    0xE28DD0D4          @ 020F3404
    .word    0xE8BD87F8          @ 020F3408
    .word    0xE2880FE1          @ 020F340C
    .word    0xE1510000          @ 020F3410
    .word    0xCA000002          @ 020F3414
    .word    0x0A00009B          @ 020F3418
    .word    0xE28DD0D4          @ 020F341C
    .word    0xE8BD87F8          @ 020F3420
    .word    0xE2880FFA          @ 020F3424
    .word    0xE1510000          @ 020F3428
    .word    0x0A0000A3          @ 020F342C
    .word    0xE28DD0D4          @ 020F3430
    .word    0xE8BD87F8          @ 020F3434
    .word    0xE59F765C          @ 020F3438
    .word    0xE1510007          @ 020F343C
    .word    0xCA000013          @ 020F3440
    .word    0xAA000143          @ 020F3444
    .word    0xE3510EFA          @ 020F3448
    .word    0xCA000005          @ 020F344C
    .word    0xAA000113          @ 020F3450
    .word    0xE2470E4B          @ 020F3454
    .word    0xE1510000          @ 020F3458
    .word    0x0A000106          @ 020F345C
    .word    0xE28DD0D4          @ 020F3460
    .word    0xE8BD87F8          @ 020F3464
    .word    0xE24700C8          @ 020F3468
    .word    0xE1510000          @ 020F346C
    .word    0xCA000002          @ 020F3470
    .word    0x0A00011F          @ 020F3474
    .hword   0xD0D4              @ 020F3478
loc_020F347A:
    b        loc_020F3998             @ 020F347A 8de2
    .word    0xE8BD87F8          @ 020F347C
    .word    0xE2470064          @ 020F3480
    .word    0xE1510000          @ 020F3484
    .word    0x0A000127          @ 020F3488
    .word    0xE28DD0D4          @ 020F348C
    .word    0xE8BD87F8          @ 020F3490
    .word    0xE2872FE1          @ 020F3494
    .word    0xE1510002          @ 020F3498
    .word    0xCA00000D          @ 020F349C
    .word    0xE1A00002          @ 020F34A0
    .word    0xE1510000          @ 020F34A4
    .word    0xAA000155          @ 020F34A8
    .word    0xE2870FAF          @ 020F34AC
    .word    0xE1510000          @ 020F34B0
    .word    0xCA000002          @ 020F34B4
    .word    0x0A000135          @ 020F34B8
    .word    0xE28DD0D4          @ 020F34BC
    .word    0xE8BD87F8          @ 020F34C0
    .word    0xE2870E32          @ 020F34C4
    .hword   0x0000              @ 020F34C8
loc_020F34CA:
    b        loc_020F3770             @ 020F34CA 51e1
    .word    0x0A00013F          @ 020F34CC
    .word    0xE28DD0D4          @ 020F34D0
    .word    0xE8BD87F8          @ 020F34D4
    .word    0xE2872FFA          @ 020F34D8
    .word    0xE1510002          @ 020F34DC
    .word    0xCA000004          @ 020F34E0
    .word    0xE1A00002          @ 020F34E4
    .word    0xE1510000          @ 020F34E8
    .word    0x0A00014F          @ 020F34EC
    .word    0xE28DD0D4          @ 020F34F0
    .word    0xE8BD87F8          @ 020F34F4
    .word    0xE1510004          @ 020F34F8
    .word    0x0A00015A          @ 020F34FC
    .word    0xE28DD0D4          @ 020F3500
    .word    0xE8BD87F8          @ 020F3504
    .word    0xE5960020          @ 020F3508
    .word    0xE28DD0D4          @ 020F350C
    .word    0xE3100008          @ 020F3510
    .word    0x13A00E7D          @ 020F3514
    .word    0x1586002C          @ 020F3518
    .word    0x03A00FFA          @ 020F351C
    .word    0x0586002C          @ 020F3520
    .word    0xE8BD87F8          @ 020F3524
    .word    0xE596001C          @ 020F3528
    .word    0xE2861030          @ 020F352C
    .word    0xEB0008C1          @ 020F3530
    .word    0xE1A00005          @ 020F3534
    .word    0xE1A01005          @ 020F3538
    .word    0xEBFFF5D5          @ 020F353C
    .word    0xE1A0100A          @ 020F3540
    .word    0xE1A02001          @ 020F3544
    .word    0xE2413001          @ 020F3548
    .word    0xE3A00003          @ 020F354C
    .word    0xEBFE18A5          @ 020F3550
    .word    0xE24800C8          @ 020F3554
    .word    0xE28DD0D4          @ 020F3558
loc_020F355C:
    movs     r4, r5                   @ 020F355C 2c00
    b        loc_020F306E             @ 020F355E 86e5
    .word    0xE8BD87F8          @ 020F3560
    .word    0xEB0008CE          @ 020F3564
    .word    0xE3500000          @ 020F3568
    .hword   0xD0D4              @ 020F356C
loc_020F356E:
    lsls     r5, r1, #0xa             @ 020F356E 8d02
    movs     r0, r5                   @ 020F3570 2800
    b        loc_020F3082             @ 020F3572 86e5
    .word    0x08BD87F8          @ 020F3574
    .word    0xE1A0200A          @ 020F3578
    .word    0xE2423001          @ 020F357C
    .word    0xE3A00003          @ 020F3580
    .word    0xE1A01009          @ 020F3584
    .word    0xEBFE1897          @ 020F3588
    .word    0xE3A00E4B          @ 020F358C
    .word    0xE28DD0D4          @ 020F3590
    .word    0xE586002C          @ 020F3594
    .word    0xE8BD87F8          @ 020F3598
    .word    0xE3A00003          @ 020F359C
    .word    0xEBFE18DE          @ 020F35A0
    .word    0xE3500000          @ 020F35A4
    .word    0x028DD0D4          @ 020F35A8
    .word    0x08BD87F8          @ 020F35AC
    .word    0xEB0008C1          @ 020F35B0
    .word    0xEBFFF5E5          @ 020F35B4
    .word    0xE28DD0D4          @ 020F35B8
    .word    0xE586802C          @ 020F35BC
    .word    0xE8BD87F8          @ 020F35C0
    .word    0xEB0008C5          @ 020F35C4
    .word    0xE3500000          @ 020F35C8
    .word    0x028DD0D4          @ 020F35CC
    .word    0x08BD87F8          @ 020F35D0
    .word    0xE5960028          @ 020F35D4
    .word    0xE3500001          @ 020F35D8
    .word    0x028DD0D4          @ 020F35DC
    .word    0x0586402C          @ 020F35E0
    .word    0x08BD87F8          @ 020F35E4
    .word    0xE3500002          @ 020F35E8
    .word    0x03E00000          @ 020F35EC
    .word    0x05860040          @ 020F35F0
    .word    0x03A00E7D          @ 020F35F4
    .word    0x0586002C          @ 020F35F8
    .word    0xE28DD0D4          @ 020F35FC
    .word    0x1586402C          @ 020F3600
    .word    0xE8BD87F8          @ 020F3604
    .word    0xE5960030          @ 020F3608
    .word    0xE5961034          @ 020F360C
    .word    0xEBFEEA25          @ 020F3610
    .word    0xE1A01000          @ 020F3614
    .word    0xE596001C          @ 020F3618
    .word    0xE5962040          @ 020F361C
    .word    0xEB000143          @ 020F3620
    .word    0xE1A00005          @ 020F3624
loc_020F3628:
    asrs     r5, r0, #0x20            @ 020F3628 0510
    b        loc_020F396E             @ 020F362A a0e1
    .word    0xEBFFF599          @ 020F362C
    .word    0xE1A0100A          @ 020F3630
    .word    0xE3A00003          @ 020F3634
    .word    0xE1A02001          @ 020F3638
    .word    0xE2413001          @ 020F363C
    .word    0xEBFE1869          @ 020F3640
    .word    0xE2880E32          @ 020F3644
    .word    0xE28DD0D4          @ 020F3648
    .word    0xE586002C          @ 020F364C
    .word    0xE8BD87F8          @ 020F3650
    .word    0xEB0001A6          @ 020F3654
    .word    0xE3500000          @ 020F3658
    .word    0x028DD0D4          @ 020F365C
    .word    0xE5860028          @ 020F3660
    .word    0x08BD87F8          @ 020F3664
    .word    0xE1A0200A          @ 020F3668
    .word    0xE2423001          @ 020F366C
    .word    0xE3A00003          @ 020F3670
    .word    0xE1A01009          @ 020F3674
    .word    0xEBFE185B          @ 020F3678
    .word    0xE2880FE1          @ 020F367C
    .word    0xE28DD0D4          @ 020F3680
    .word    0xE586002C          @ 020F3684
    .word    0xE8BD87F8          @ 020F3688
    .word    0xE3A00003          @ 020F368C
    .word    0xEBFE18A2          @ 020F3690
    .word    0xE3500000          @ 020F3694
    .word    0x028DD0D4          @ 020F3698
    .word    0x08BD87F8          @ 020F369C
    .word    0xEB000199          @ 020F36A0
    .word    0xE5860040          @ 020F36A4
    .word    0xEB00019D          @ 020F36A8
    .word    0xEBFFF5A7          @ 020F36AC
    .word    0xE2880FFA          @ 020F36B0
    .word    0xE28DD0D4          @ 020F36B4
    .word    0xE586002C          @ 020F36B8
    .word    0xE8BD87F8          @ 020F36BC
    .word    0xEB0001A0          @ 020F36C0
    .word    0xE3500000          @ 020F36C4
    .word    0x028DD0D4          @ 020F36C8
    .word    0x08BD87F8          @ 020F36CC
    .word    0xE5960028          @ 020F36D0
    .word    0xE3500001          @ 020F36D4
    .word    0x1A000006          @ 020F36D8
    .word    0xE5960020          @ 020F36DC
    .word    0xE28DD0D4          @ 020F36E0
    .word    0xE3100008          @ 020F36E4
    .word    0x1586402C          @ 020F36E8
    .word    0x03A00FFA          @ 020F36EC
    .word    0x0586002C          @ 020F36F0
    .word    0xE8BD87F8          @ 020F36F4
    .word    0xE3500002          @ 020F36F8
    .word    0x1A000006          @ 020F36FC
    .word    0xEBFE6284          @ 020F3700
    .word    0xE5860044          @ 020F3704
    .word    0xEBFE626B          @ 020F3708
    .word    0xE3A00EFA          @ 020F370C
    .hword   0xD0D4              @ 020F3710
loc_020F3712:
    b        loc_020F3C30             @ 020F3712 8de2
    .word    0xE586002C          @ 020F3714
    .word    0xE8BD87F8          @ 020F3718
    .word    0xE3500003          @ 020F371C
    .word    0x0586702C          @ 020F3720
    .word    0xE28DD0D4          @ 020F3724
    .word    0x1586402C          @ 020F3728
    .word    0xE8BD87F8          @ 020F372C
    .word    0xEBFE4107          @ 020F3730
    .word    0xE1C6A4BC          @ 020F3734
    .word    0xE24A2002          @ 020F3738
    .word    0xE5862048          @ 020F373C
    .word    0xE5960040          @ 020F3740
    .word    0xE3A0100F          @ 020F3744
    .word    0xE1C604BE          @ 020F3748
    .word    0xE1C615B0          @ 020F374C
    .word    0xE1C6A5B2          @ 020F3750
    .word    0xE1C6A5B8          @ 020F3754
    .word    0xE5862054          @ 020F3758
    .word    0xE5960040          @ 020F375C
    .word    0xE2864048          @ 020F3760
    .word    0xE1C605BA          @ 020F3764
    .word    0xE1C615BC          @ 020F3768
    .word    0xE2863050          @ 020F376C
loc_020F3770:
    movs     r0, #0x4c                @ 020F3770 4c20
    b        loc_020F3C82             @ 020F3772 86e2
    .word    0xE286104E          @ 020F3774
    .word    0xE2860052          @ 020F3778
    .word    0xE24DC00C          @ 020F377C
    .word    0xE3A0E002          @ 020F3780
    .word    0xE3A05004          @ 020F3784
    .word    0xE58D507C          @ 020F3788
    .word    0xE28D8068          @ 020F378C
    .word    0xE1A0700C          @ 020F3790
    .word    0xE1C6A5BE          @ 020F3794
    .word    0xE58D9068          @ 020F3798
    .word    0xE58DE06C          @ 020F379C
    .word    0xE58DA070          @ 020F37A0
    .word    0xE58DA074          @ 020F37A4
    .hword   0xA078              @ 020F37A8
loc_020F37AA:
    b        loc_020F32C8             @ 020F37AA 8de5
    .word    0xE58D4084          @ 020F37AC
    .hword   0x3088              @ 020F37B0
loc_020F37B2:
    b        loc_020F32D0             @ 020F37B2 8de5
    .word    0xE58D208C          @ 020F37B4
    .word    0xE58D1090          @ 020F37B8
    .word    0xE58D0094          @ 020F37BC
loc_020F37C0:
    str      r6, [r0, r0]             @ 020F37C0 0650
    b        loc_020F3F06             @ 020F37C2 a0e3
    .word    0xE8B8000F          @ 020F37C4
    .word    0xE8A7000F          @ 020F37C8
    .word    0xE2555001          @ 020F37CC
    .word    0xE3A04000          @ 020F37D0
    .word    0x1AFFFFFA          @ 020F37D4
    .word    0xE8980007          @ 020F37D8
    .word    0xE8870007          @ 020F37DC
    .word    0xE1A00004          @ 020F37E0
    .word    0xE89C000E          @ 020F37E4
    .word    0xEBFF1CB8          @ 020F37E8
    .word    0xE2869054          @ 020F37EC
    .word    0xE286305C          @ 020F37F0
    .word    0xE2862058          @ 020F37F4
    .word    0xE286105A          @ 020F37F8
    .word    0xE286005E          @ 020F37FC
    .word    0xE3A05002          @ 020F3800
    .word    0xE3A0A005          @ 020F3804
    .word    0xE24D800C          @ 020F3808
    .word    0xE58D506C          @ 020F380C
    .word    0xE28D7068          @ 020F3810
    .word    0xE1A05008          @ 020F3814
    .word    0xE58DA07C          @ 020F3818
    .word    0xE58D4068          @ 020F381C
    .word    0xE58D4070          @ 020F3820
    .word    0xE58D4074          @ 020F3824
    .word    0xE58D4078          @ 020F3828
    .word    0xE58D9084          @ 020F382C
    .word    0xE58D3088          @ 020F3830
    .word    0xE58D208C          @ 020F3834
    .word    0xE58D1090          @ 020F3838
    .word    0xE58D0094          @ 020F383C
    .word    0xE3A04006          @ 020F3840
    .word    0xE8B7000F          @ 020F3844
    .word    0xE8A5000F          @ 020F3848
    .word    0xE2544001          @ 020F384C
    .word    0x1AFFFFFB          @ 020F3850
    .word    0xE8970007          @ 020F3854
    .word    0xE8850007          @ 020F3858
    .word    0xE898000E          @ 020F385C
    .word    0xE3A00001          @ 020F3860
    .word    0xEBFF1C99          @ 020F3864
    .word    0xEBFF1C82          @ 020F3868
    .word    0xE59F022C          @ 020F386C
    .word    0xE28DD0D4          @ 020F3870
    .word    0xE586002C          @ 020F3874
    .word    0xE8BD87F8          @ 020F3878
    .word    0xEBFF1C8C          @ 020F387C
    .word    0xE3500000          @ 020F3880
    .word    0x028DD0D4          @ 020F3884
    .word    0x08BD87F8          @ 020F3888
    .word    0xE3A0000A          @ 020F388C
    .word    0xEBFE409D          @ 020F3890
    .word    0xE3A00E7D          @ 020F3894
    .word    0xE28DD0D4          @ 020F3898
    .word    0xE586002C          @ 020F389C
    .word    0xE8BD87F8          @ 020F38A0
    .word    0xEBFE40AA          @ 020F38A4
    .word    0xE3A0000B          @ 020F38A8
    .word    0xEBFE4096          @ 020F38AC
    .word    0xE1A0000A          @ 020F38B0
    .word    0xE1A01005          @ 020F38B4
    .word    0xEBFFF4F6          @ 020F38B8
    .word    0xE1A00008          @ 020F38BC
    .word    0xEBFE61C6          @ 020F38C0
    .word    0xE5960030          @ 020F38C4
    .word    0xE5961034          @ 020F38C8
    .word    0xE5962040          @ 020F38CC
    .word    0xEB0005CD          @ 020F38D0
    .word    0xE1A00008          @ 020F38D4
    .word    0xE2483004          @ 020F38D8
    .word    0xE1A0100A          @ 020F38DC
    .word    0xE1A0200A          @ 020F38E0
    .word    0xEBFE17C0          @ 020F38E4
    .word    0xE24700C8          @ 020F38E8
    .word    0xE28DD0D4          @ 020F38EC
    .word    0xE586002C          @ 020F38F0
    .word    0xE8BD87F8          @ 020F38F4
    .word    0xEB0005DD          @ 020F38F8
    .word    0xE3500000          @ 020F38FC
    .word    0x028DD0D4          @ 020F3900
    .word    0x08BD87F8          @ 020F3904
    .word    0xE1A0200A          @ 020F3908
    .word    0xE2423001          @ 020F390C
    .word    0xE1A00008          @ 020F3910
    .word    0xE1A01009          @ 020F3914
    .word    0xEBFE17B3          @ 020F3918
    .word    0xE2470064          @ 020F391C
    .word    0xE28DD0D4          @ 020F3920
    .word    0xE586002C          @ 020F3924
    .word    0xE8BD87F8          @ 020F3928
    .word    0xE1A00008          @ 020F392C
    .word    0xEBFE17FA          @ 020F3930
    .word    0xE3500000          @ 020F3934
    .word    0x028DD0D4          @ 020F3938
    .word    0x08BD87F8          @ 020F393C
    .word    0xEBFE61DD          @ 020F3940
    .word    0xEBFFF501          @ 020F3944
    .word    0xEB0005CF          @ 020F3948
    .word    0xE28DD0D4          @ 020F394C
    .word    0xE586702C          @ 020F3950
    .word    0xE8BD87F8          @ 020F3954
    .word    0xEB0005D4          @ 020F3958
    .word    0xE3500000          @ 020F395C
    .word    0x028DD0D4          @ 020F3960
    .word    0x08BD87F8          @ 020F3964
    .word    0xEBFE4079          @ 020F3968
    .hword   0x000A              @ 020F396C
loc_020F396E:
    b        loc_020F40B2             @ 020F396E a0e3
    .word    0xEBFE4065          @ 020F3970
    .word    0xE5960044          @ 020F3974
    .word    0xE3500000          @ 020F3978
    .word    0xBA000000          @ 020F397C
    .word    0xEBFE6196          @ 020F3980
    .word    0xE59F0118          @ 020F3984
    .word    0xE28DD0D4          @ 020F3988
    .word    0xE586002C          @ 020F398C
    .word    0xE8BD87F8          @ 020F3990
    .word    0xE5960030          @ 020F3994
loc_020F3998:
    asrs     r4, r6, #0x20            @ 020F3998 3410
    b        loc_020F34CA             @ 020F399A 96e5
    .word    0xEB0006AE          @ 020F399C
    .word    0xE1A00005          @ 020F39A0
    .word    0xE1A01005          @ 020F39A4
    .word    0xEBFFF4BA          @ 020F39A8
    .word    0xE1A0100A          @ 020F39AC
    .hword   0x2001              @ 020F39B0
loc_020F39B2:
    b        loc_020F3CF6             @ 020F39B2 a0e1
    .word    0xE2413001          @ 020F39B4
    .word    0xE1A00008          @ 020F39B8
    .word    0xEBFE178A          @ 020F39BC
    .word    0xE2870E32          @ 020F39C0
    .word    0xE28DD0D4          @ 020F39C4
    .word    0xE586002C          @ 020F39C8
    .word    0xE8BD87F8          @ 020F39CC
    .word    0xEB0006B7          @ 020F39D0
    .word    0xE3500000          @ 020F39D4
    .word    0x028DD0D4          @ 020F39D8
    .word    0x08BD87F8          @ 020F39DC
    .word    0xE1A0200A          @ 020F39E0
    .word    0xE2423001          @ 020F39E4
    .word    0xE1A00008          @ 020F39E8
    .word    0xE1A01009          @ 020F39EC
    .word    0xEBFE177D          @ 020F39F0
    .word    0xE2870FE1          @ 020F39F4
    .word    0xE28DD0D4          @ 020F39F8
    .word    0xE586002C          @ 020F39FC
    .word    0xE8BD87F8          @ 020F3A00
    .word    0xE1A00008          @ 020F3A04
    .word    0xEBFE17C4          @ 020F3A08
    .word    0xE3500000          @ 020F3A0C
    .word    0x028DD0D4          @ 020F3A10
    .word    0x08BD87F8          @ 020F3A14
    .word    0xEBFFF4CC          @ 020F3A18
    .word    0xEB0006AA          @ 020F3A1C
    .word    0xE2870FFA          @ 020F3A20
    .word    0xE28DD0D4          @ 020F3A24
    .word    0xE586002C          @ 020F3A28
    .word    0xE8BD87F8          @ 020F3A2C
    .word    0xEB0006AD          @ 020F3A30
    .word    0xE3500000          @ 020F3A34
    .word    0x028DD0D4          @ 020F3A38
    .word    0x08BD87F8          @ 020F3A3C
    .word    0xE5960020          @ 020F3A40
    .word    0xE3100008          @ 020F3A44
    .word    0x128DD0D4          @ 020F3A48
    .word    0x1586402C          @ 020F3A4C
    .word    0x18BD87F8          @ 020F3A50
    .word    0xE2860030          @ 020F3A54
    .word    0xEB00076F          @ 020F3A58
loc_020F3A5C:
    lsrs     r2, r7, #0x1f            @ 020F3A5C fa0f
    b        loc_020F41A2             @ 020F3A5E a0e3
    .word    0xE28DD0D4          @ 020F3A60
    .word    0xE586002C          @ 020F3A64
    .word    0xE8BD87F8          @ 020F3A68
    .word    0xE5869024          @ 020F3A6C
    .word    0xE5961020          @ 020F3A70
    .word    0xE3110001          @ 020F3A74
    .word    0x028DD0D4          @ 020F3A78
    .word    0x08BD87F8          @ 020F3A7C
    .word    0xEBFE15A4          @ 020F3A80
    .word    0xE28DD0D4          @ 020F3A84
    .word    0xE8BD87F8          @ 020F3A88
    .word    0x00002328          @ 020F3A8C
    .word    0x02144DD0          @ 020F3A90
    .word    0x00000BB8          @ 020F3A94
    .word    0x00000514          @ 020F3A98
    .word    0x000010CC          @ 020F3A9C
    .word    0x00000C1C          @ 020F3AA0
    .word    0x00001388          @ 020F3AA4

@ ======================================================================
@ display_020F3AA8  [arm]  addr=0x020F3AA8 size=0x34  category=display (inferred)
@   - General logic (not yet identified)
@   - Calls: task_get_current, msg_free_slot, thunk_0207B41C, display_02083B54
@   - Called from 0 known site(s)
@ ======================================================================
display_020F3AA8:
    .arm
    push     {r3, lr}                 @ 020F3AA8 08402de9
    bl       task_get_current         @ 020F3AAC a315feeb
    ldr      r1, [r0, #0x20]          @ 020F3AB0 201090e5
    tst      r1, #4                   @ 020F3AB4 040011e3
    beq      loc_020F3AC4             @ 020F3AB8 0100000a
    ldr      r0, [r0, #0x1c]          @ 020F3ABC 1c0090e5
    bl       msg_free_slot            @ 020F3AC0 54c7feeb
loc_020F3AC4:
    bl       thunk_0207B41C           @ 020F3AC4 541efeeb
    bl       display_02083B54         @ 020F3AC8 2140feeb
    ldr      r0, [pc, #8]             @ 020F3ACC 08009fe5
    mov      r1, #0                   @ 020F3AD0 0010a0e3
    str      r1, [r0]                 @ 020F3AD4 001080e5
    pop      {r3, pc}                 @ 020F3AD8 0880bde8

@ ======================================================================
@ sub_020F3ADC  [thumb]  addr=0x020F3ADC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3ADC:
    .thumb
    push     {r3, r4, r5, r6, lr}     @ 020F3ADC 78b5
    lsls     r3, r4, #8               @ 020F3ADE 2302

@ ======================================================================
@ thunk_020F3AE0  [thumb]  addr=0x020F3AE0 size=0x20  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020F3AE0:
    .thumb
    ands     r0, r1                   @ 020F3AE0 0840
    push.w   {r2, r4}                 @ 020F3AE2 2de91400
    b        loc_020F3628             @ 020F3AE6 9fe5
    .word    0xE5900000          @ 020F3AE8
    .word    0xE3500000          @ 020F3AEC
    .word    0x03A00000          @ 020F3AF0
    .word    0x08BD8008          @ 020F3AF4
    .word    0xEBFE1597          @ 020F3AF8
    .word    0xE8BD8008          @ 020F3AFC

@ ======================================================================
@ sub_020F3B00  [thumb]  addr=0x020F3B00 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3B00:
    .thumb
    push     {r2, r3, r4, r5, r6, lr} @ 020F3B00 7cb5
    lsls     r3, r4, #8               @ 020F3B02 2302

@ ======================================================================
@ sub_020F3B04  [thumb]  addr=0x020F3B04 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3B04:
    .thumb
    ands     r0, r1                   @ 020F3B04 0840
    .hword   0xE92D              @ 020F3B06
    .word    0xEBFEE332          @ 020F3B08
    .word    0xE3500000          @ 020F3B0C
    .word    0x15900004          @ 020F3B10
    .word    0x13500000          @ 020F3B14
    .word    0x1A000002          @ 020F3B18
    .word    0xE3A00000          @ 020F3B1C
    .word    0xEB004A53          @ 020F3B20
    .word    0xE8BD8008          @ 020F3B24
    .word    0xE1D000FE          @ 020F3B28
    .word    0xEB004A50          @ 020F3B2C
    .word    0xE8BD8008          @ 020F3B30

@ ======================================================================
@ cache_mpu_020F3B34  [arm]  addr=0x020F3B34 size=0x94  category=cache_mpu (inferred)
@   - General logic (not yet identified)
@   - Calls: cache_mpu_02079040, sub_0210C354, sub_020F3BE8
@   - Called from 0 known site(s)
@ ======================================================================
cache_mpu_020F3B34:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020F3B34 f0472de9
    ldr      r8, [pc, #0x1a4]         @ 020F3B38 a4819fe5
    mov      r7, r0                   @ 020F3B3C 0070a0e1
    ldr      r0, [r8]                 @ 020F3B40 000098e5
    mov      r6, r1                   @ 020F3B44 0160a0e1
    mov      sb, r2                   @ 020F3B48 0290a0e1
    mov      r4, #0                   @ 020F3B4C 0040a0e3
    cmp      r0, #0                   @ 020F3B50 000050e3
    movne    r0, r4                   @ 020F3B54 0400a011
    popne    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020F3B58 f087bd18
    ldr      r0, [pc, #0x184]         @ 020F3B5C 84019fe5 | func pointer
    ldr      r1, [pc, #0x184]         @ 020F3B60 84119fe5 | ptr 0x020F49D4
    mov      r2, #0x200               @ 020F3B64 022ca0e3
    bl       cache_mpu_02079040       @ 020F3B68 3415feeb
    mov      r5, r0                   @ 020F3B6C 0050a0e1
    ldr      r0, [r5, #0x14]          @ 020F3B70 140095e5
    cmp      r6, #0                   @ 020F3B74 000056e3
    str      r0, [r8]                 @ 020F3B78 000088e5
    str      r7, [r5, #0x1c]          @ 020F3B7C 1c7085e5
    str      r6, [r5, #0x20]          @ 020F3B80 206085e5
    moveq    r0, #0x95                @ 020F3B84 9500a003
    ldrshne  r0, [r6, #0xc]           @ 020F3B88 fc00d611
    mov      r6, #0                   @ 020F3B8C 0060a0e3
    add      r1, r5, #0x48            @ 020F3B90 481085e2
    str      r0, [r5, #0x24]          @ 020F3B94 240085e5
    str      r6, [r5, #0x28]          @ 020F3B98 286085e5
    str      r6, [r5, #0x2c]          @ 020F3B9C 2c6085e5
    sub      r0, r6, #1               @ 020F3BA0 010046e2
    str      r0, [r5, #0x30]          @ 020F3BA4 300085e5
    str      r6, [r5, #0x34]          @ 020F3BA8 346085e5
    str      r0, [r5, #0x38]          @ 020F3BAC 380085e5
    ldr      r0, [r5, #0x24]          @ 020F3BB0 240095e5
    bl       sub_0210C354             @ 020F3BB4 e66100eb
    mov      r7, r0                   @ 020F3BB8 0070a0e1
    cmp      r7, #0                   @ 020F3BBC 000057e3
    ble      sub_020F3BE8             @ 020F3BC0 080000da
    add      r8, r5, #0x54            @ 020F3BC4 548085e2

