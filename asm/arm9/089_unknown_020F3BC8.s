@ FILE 089_unknown_020F3BC8.s  addr=0x020F3BC8-0x020F583C  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020F3BC8  [arm]  addr=0x020F3BC8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C764, sub_020F3BC8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3BC8:
    .arm
    add      r0, r5, r6, lsl #2       @ 020F3BC8 060185e0
    ldrsh    r0, [r0, #0x48]          @ 020F3BCC f804d0e1
    ldr      r1, [r5, #0x20]          @ 020F3BD0 201095e5
    add      r2, r8, r6, lsl #1       @ 020F3BD4 862088e0
    bl       sub_0210C764             @ 020F3BD8 e16200eb
    add      r6, r6, #1               @ 020F3BDC 016086e2
    cmp      r6, r7                   @ 020F3BE0 070056e1
    blt      sub_020F3BC8             @ 020F3BE4 f7ffffba

@ ======================================================================
@ sub_020F3BE8  [arm]  addr=0x020F3BE8 size=0xFC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0210C5F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3BE8:
    .arm
    ldr      r0, [r5, #0x24]          @ 020F3BE8 240095e5
    add      r1, r5, #0x3c            @ 020F3BEC 3c1085e2
    bl       sub_0210C5F4             @ 020F3BF0 7f6200eb
    .thumb
loc_020F3BF4:
    str      r0, [r0]                 @ 020F3BF4 0060
    b        loc_020F3F3A             @ 020F3BF6 a0e1
    .word    0xE3560000          @ 020F3BF8
    .word    0xE3A08000          @ 020F3BFC
    .word    0xDA000008          @ 020F3C00
    .word    0xE285A044          @ 020F3C04
    .word    0xE0850108          @ 020F3C08
    .word    0xE1D003FC          @ 020F3C0C
    .word    0xE5951020          @ 020F3C10
    .word    0xE08A2088          @ 020F3C14
    .word    0xEB0062D1          @ 020F3C18
    .word    0xE2888001          @ 020F3C1C
    .word    0xE1580006          @ 020F3C20
    .word    0xBAFFFFF7          @ 020F3C24
    .word    0xE5C5605A          @ 020F3C28
    .word    0xE3A06001          @ 020F3C2C
loc_020F3C30:
    str      r3, [r3, #4]             @ 020F3C30 5b60
    b        loc_020F37C0             @ 020F3C32 c5e5
    .word    0xE1A00005          @ 020F3C34
    .word    0xE5C5705C          @ 020F3C38
    .word    0xEB0004B3          @ 020F3C3C
    .word    0xE5C56064          @ 020F3C40
    .word    0xE3A06000          @ 020F3C44
    .word    0xE5C56065          @ 020F3C48
    .word    0xE3590000          @ 020F3C4C
    .word    0xBA000015          @ 020F3C50
    .word    0xE1A03006          @ 020F3C54
    .word    0xE3A00018          @ 020F3C58
    .word    0xE595A060          @ 020F3C5C
    .word    0xE1A07003          @ 020F3C60
    .word    0xE0868086          @ 020F3C64
    .word    0xE0871008          @ 020F3C68
    .word    0xE0020091          @ 020F3C6C
    .word    0xE79A1002          @ 020F3C70
    .word    0xE08A2002          @ 020F3C74
    .word    0xE3110001          @ 020F3C78
    .word    0x0A000004          @ 020F3C7C
    .hword   0x1008              @ 020F3C80
loc_020F3C82:
    b        loc_020F37AA             @ 020F3C82 92e5
    .word    0xE1510009          @ 020F3C84
    .word    0x05C56064          @ 020F3C88
    .word    0x05C57065          @ 020F3C8C
    .word    0x0A000002          @ 020F3C90
    .word    0xE2877001          @ 020F3C94
    .word    0xE3570003          @ 020F3C98
    .word    0xBAFFFFF1          @ 020F3C9C
    .word    0xE2866001          @ 020F3CA0
    .word    0xE3560003          @ 020F3CA4
    .word    0xBAFFFFEB          @ 020F3CA8
    .word    0xE1D506D4          @ 020F3CAC
    .word    0xE59F1038          @ 020F3CB0
    .word    0xE5C50066          @ 020F3CB4
    .word    0xE1D526D5          @ 020F3CB8
    .word    0xE3A00001          @ 020F3CBC
    .word    0xE5C52067          @ 020F3CC0
    .word    0xE1D536D5          @ 020F3CC4
    .word    0xE1D526D4          @ 020F3CC8
    .word    0xE0833083          @ 020F3CCC
    .word    0xE0811003          @ 020F3CD0
    .word    0xE19210D1          @ 020F3CD4
    .word    0xE5851068          @ 020F3CD8
    .word    0xE585406C          @ 020F3CDC
    .word    0xE8BD87F0          @ 020F3CE0

@ ======================================================================
@ sub_020F3CE4  [thumb]  addr=0x020F3CE4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3CE4:
    .thumb
    push     {r2, r3, r4, r5, r6, lr} @ 020F3CE4 7cb5
    lsls     r3, r4, #8               @ 020F3CE6 2302
    subs     r7, #0xf4                @ 020F3CE8 f43f
    lsls     r7, r1, #8               @ 020F3CEA 0f02
    ldr      r1, [pc, #0x350]         @ 020F3CEC d449
    lsls     r7, r1, #8               @ 020F3CEE 0f02
    ldr      r5, [pc, #0x360]         @ 020F3CF0 d84d
    lsls     r4, r2, #8               @ 020F3CF2 1402

@ ======================================================================
@ sub_020F3CF4  [thumb]  addr=0x020F3CF4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3CF4:
    .thumb
    ands     r0, r1                   @ 020F3CF4 0840
loc_020F3CF6:
    .hword   0xE92D              @ 020F3CF6
    .word    0xEBFFFF78          @ 020F3CF8
    .word    0xE3500000          @ 020F3CFC
    .word    0x1590002C          @ 020F3D00
    .word    0x03E00000          @ 020F3D04
    .word    0xE8BD8008          @ 020F3D08

@ ======================================================================
@ sub_020F3D0C  [arm]  addr=0x020F3D0C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F3AE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3D0C:
    .arm
    push     {r3, lr}                 @ 020F3D0C 08402de9
    bl       thunk_020F3AE0           @ 020F3D10 72ffffeb
    cmp      r0, #0                   @ 020F3D14 000050e3
    ldrne    r0, [r0, #0x30]          @ 020F3D18 30009015
    mvneq    r0, #0                   @ 020F3D1C 0000e003
    pop      {r3, pc}                 @ 020F3D20 0880bde8

@ ======================================================================
@ sub_020F3D24  [arm]  addr=0x020F3D24 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020F3AE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3D24:
    .arm
    push     {r3, lr}                 @ 020F3D24 08402de9
    bl       thunk_020F3AE0           @ 020F3D28 6cffffeb
    cmp      r0, #0                   @ 020F3D2C 000050e3
    moveq    r0, #0                   @ 020F3D30 0000a003
    ldrne    r1, [r0, #0x28]          @ 020F3D34 28109015
    orrne    r1, r1, #1               @ 020F3D38 01108113
    strne    r1, [r0, #0x28]          @ 020F3D3C 28108015
    movne    r0, #1                   @ 020F3D40 0100a013
    pop      {r3, pc}                 @ 020F3D44 0880bde8
    .word    0xE59F0010          @ 020F3D48
    .word    0xE5900000          @ 020F3D4C
    .word    0xE3500000          @ 020F3D50
    .word    0x03A00001          @ 020F3D54
    .word    0x13A00000          @ 020F3D58
    .word    0xE12FFF1E          @ 020F3D5C

@ ======================================================================
@ sub_020F3D60  [thumb]  addr=0x020F3D60 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3D60:
    .thumb
    push     {r2, r3, r4, r5, r6, lr} @ 020F3D60 7cb5
    lsls     r3, r4, #8               @ 020F3D62 2302

@ ======================================================================
@ thunk_020F3D64  [thumb]  addr=0x020F3D64 size=0x150  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F3D64:
    .thumb
    mvns     r0, r7                   @ 020F3D64 f843
    .hword   0xE92D              @ 020F3D66
    .word    0xE1A08000          @ 020F3D68
    .word    0xE1A07001          @ 020F3D6C
    .word    0xE1A06002          @ 020F3D70
    .word    0xE3A05000          @ 020F3D74
    .word    0xE3A04001          @ 020F3D78
    .word    0xEBFE1D8B          @ 020F3D7C
    .word    0xE1A09000          @ 020F3D80
    .word    0xEBFE1D8D          @ 020F3D84
    .word    0xE1A03000          @ 020F3D88
    .word    0xE5980038          @ 020F3D8C
    .word    0xE1A02009          @ 020F3D90
    .word    0xE3E01000          @ 020F3D94
    .word    0xEBFFB0D4          @ 020F3D98
    .word    0xE3500009          @ 020F3D9C
    .word    0x908FF100          @ 020F3DA0
    .word    0xEA000040          @ 020F3DA4
    .word    0xEA00003F          @ 020F3DA8
    .word    0xEA00003E          @ 020F3DAC
    .word    0xEA00003D          @ 020F3DB0
    .word    0xEA00003A          @ 020F3DB4
    .word    0xEA000014          @ 020F3DB8
    .word    0xEA000003          @ 020F3DBC
    .word    0xEA00000A          @ 020F3DC0
    .word    0xEA000018          @ 020F3DC4
    .word    0xEA000021          @ 020F3DC8
    .word    0xEA00002A          @ 020F3DCC
    .word    0xE5980068          @ 020F3DD0
    .word    0xE3500001          @ 020F3DD4
    .word    0x01A00004          @ 020F3DD8
    .word    0x08BD83F8          @ 020F3DDC
    .word    0xE1D805DA          @ 020F3DE0
    .word    0xE3500001          @ 020F3DE4
    .word    0xA5875000          @ 020F3DE8
    .word    0xEA000016          @ 020F3DEC
    .word    0xE5980068          @ 020F3DF0
    .word    0xE3500002          @ 020F3DF4
    .word    0x01A00004          @ 020F3DF8
    .word    0x08BD83F8          @ 020F3DFC
    .word    0xE1D805DA          @ 020F3E00
    .word    0xE3500002          @ 020F3E04
    .word    0xA5875000          @ 020F3E08
    .word    0xEA000018          @ 020F3E0C
    .word    0xE5980068          @ 020F3E10
    .word    0xE3500000          @ 020F3E14
    .word    0x01A00004          @ 020F3E18
    .word    0x08BD83F8          @ 020F3E1C
    .word    0xE5874000          @ 020F3E20
    .word    0xE5865000          @ 020F3E24
    .word    0xEA00001F          @ 020F3E28
    .word    0xE5980068          @ 020F3E2C
    .word    0xE3500003          @ 020F3E30
    .word    0x01A00004          @ 020F3E34
    .word    0x08BD83F8          @ 020F3E38
    .word    0xE1D805DC          @ 020F3E3C
    .word    0xE3500001          @ 020F3E40
    .word    0xA3A00002          @ 020F3E44
    .word    0xA5870000          @ 020F3E48
    .word    0xA5865000          @ 020F3E4C
    .word    0xEA000015          @ 020F3E50
    .word    0xE5980068          @ 020F3E54
    .word    0xE3500004          @ 020F3E58
    .word    0x01A00004          @ 020F3E5C
    .word    0x08BD83F8          @ 020F3E60
    .word    0xE1D805DC          @ 020F3E64
    .word    0xE3500002          @ 020F3E68
    .word    0xA3A00002          @ 020F3E6C
    .word    0xA5870000          @ 020F3E70
    .word    0xA5864000          @ 020F3E74
    .word    0xEA00000B          @ 020F3E78
    .hword   0x0068              @ 020F3E7C
loc_020F3E7E:
    b        loc_020F39B2             @ 020F3E7E 98e5
    .word    0xE3500005          @ 020F3E80
    .word    0x01A00004          @ 020F3E84
    .word    0x08BD83F8          @ 020F3E88
    .word    0xE1D805DC          @ 020F3E8C
    .word    0xE3500003          @ 020F3E90
    .word    0xA3A00002          @ 020F3E94
    .word    0xA5870000          @ 020F3E98
    .word    0xA5860000          @ 020F3E9C
    .word    0xEA000001          @ 020F3EA0
    .word    0xE3A00002          @ 020F3EA4
    .word    0xE8BD83F8          @ 020F3EA8
    .word    0xE3A00000          @ 020F3EAC
    .word    0xE8BD83F8          @ 020F3EB0

@ ======================================================================
@ sub_020F3EB4  [arm]  addr=0x020F3EB4 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, sub_020F3F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3EB4:
    .arm
    push     {r4, r5, r6, lr}         @ 020F3EB4 70402de9
    mov      r6, r0                   @ 020F3EB8 0060a0e1
    mov      r5, r1                   @ 020F3EBC 0150a0e1
    mov      r4, r2                   @ 020F3EC0 0240a0e1
    bl       thunk_0207A3C0           @ 020F3EC4 3d19feeb
    tst      r0, #2                   @ 020F3EC8 020010e3
    movne    r0, #2                   @ 020F3ECC 0200a013
    popne    {r4, r5, r6, pc}         @ 020F3ED0 7080bd18
    bl       thunk_0207A3C0           @ 020F3ED4 3919feeb
    tst      r0, #1                   @ 020F3ED8 010010e3
    movne    r0, #1                   @ 020F3EDC 0100a013
    popne    {r4, r5, r6, pc}         @ 020F3EE0 7080bd18
    bl       thunk_0207A3C0           @ 020F3EE4 3519feeb
    tst      r0, #0x20                @ 020F3EE8 200010e3
    ldrsbne  r0, [r6, #0x64]          @ 020F3EEC d406d611
    cmpne    r0, #0                   @ 020F3EF0 00005013
    ble      sub_020F3F00             @ 020F3EF4 010000da
    sub      r1, r0, #1               @ 020F3EF8 011040e2
    b        loc_020F3F18             @ 020F3EFC 050000ea

@ ======================================================================
@ sub_020F3F00  [arm]  addr=0x020F3F00 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, sub_020F3F94, sub_02023F68
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3F00:
    .arm
    bl       thunk_0207A3C0           @ 020F3F00 2e19feeb
    tst      r0, #0x10                @ 020F3F04 100010e3
    ldrsbne  r0, [r6, #0x64]          @ 020F3F08 d406d611
    cmpne    r0, #2                   @ 020F3F0C 02005013
    bge      loc_020F3F34             @ 020F3F10 070000aa
    add      r1, r0, #1               @ 020F3F14 011080e2
loc_020F3F18:
    add      r0, r6, r1               @ 020F3F18 010086e0
    ldrsb    r0, [r0, #0x5a]          @ 020F3F1C da05d0e1
    cmp      r0, #0                   @ 020F3F20 000050e3
    strgt    r1, [r5]                 @ 020F3F24 001085c5
    movgt    r0, #0                   @ 020F3F28 0000a0c3
    strgt    r0, [r4]                 @ 020F3F2C 000084c5
    b        sub_020F3F94             @ 020F3F30 170000ea
loc_020F3F34:
    bl       thunk_0207A3C0           @ 020F3F34 2119feeb
    tst      r0, #0x40                @ 020F3F38 400010e3
    beq      loc_020F3F64             @ 020F3F3C 0800000a
    ldrsb    r1, [r6, #0x64]          @ 020F3F40 d416d6e1
    add      r0, r6, #0x5a            @ 020F3F44 5a0086e2
    ldrsb    r1, [r0, r1]             @ 020F3F48 d11090e1
    cmp      r1, #0                   @ 020F3F4C 000051e3
    ble      sub_020F3F94             @ 020F3F50 0f0000da
    ldrsb    r0, [r6, #0x65]          @ 020F3F54 d506d6e1
    add      r0, r0, r1               @ 020F3F58 010080e0
    sub      r0, r0, #1               @ 020F3F5C 010040e2
    b        loc_020F3F8C             @ 020F3F60 090000ea
loc_020F3F64:
    bl       thunk_0207A3C0           @ 020F3F64 1519feeb
    tst      r0, #0x80                @ 020F3F68 800010e3
    ldrsbne  r1, [r6, #0x64]          @ 020F3F6C d416d611
    addne    r0, r6, #0x5a            @ 020F3F70 5a008612
    ldrsbne  r1, [r0, r1]             @ 020F3F74 d1109011
    cmpne    r1, #0                   @ 020F3F78 00005113
    ble      sub_020F3F94             @ 020F3F7C 040000da
    ldrsb    r0, [r6, #0x65]          @ 020F3F80 d506d6e1
    add      r0, r0, r1               @ 020F3F84 010080e0
    add      r0, r0, #1               @ 020F3F88 010080e2
loc_020F3F8C:
    bl       sub_02023F68             @ 020F3F8C f5bffceb
    str      r1, [r4]                 @ 020F3F90 001084e5

@ ======================================================================
@ sub_020F3F94  [arm]  addr=0x020F3F94 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3F94:
    .arm
    mov      r0, #0                   @ 020F3F94 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020F3F98 7080bde8

@ ======================================================================
@ sub_020F3F9C  [arm]  addr=0x020F3F9C size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207B370, thunk_020F3D64, sub_020F3EB4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F3F9C:
    .arm
    push     {r4, lr}                 @ 020F3F9C 10402de9
    sub      sp, sp, #8               @ 020F3FA0 08d04de2
    mov      r4, r0                   @ 020F3FA4 0040a0e1
    ldrsb    r0, [r4, #0x64]          @ 020F3FA8 d406d4e1
    str      r0, [sp, #4]             @ 020F3FAC 04008de5
    ldrsb    r0, [r4, #0x65]          @ 020F3FB0 d506d4e1
    str      r0, [sp]                 @ 020F3FB4 00008de5
    bl       thunk_0207B370           @ 020F3FB8 ec1cfeeb
    cmp      r0, #0                   @ 020F3FBC 000050e3
    add      r1, sp, #4               @ 020F3FC0 04108de2
    add      r2, sp, #0               @ 020F3FC4 00208de2
    mov      r0, r4                   @ 020F3FC8 0400a0e1
    beq      loc_020F3FD8             @ 020F3FCC 0100000a
    bl       thunk_020F3D64           @ 020F3FD0 63ffffeb
    b        loc_020F3FDC             @ 020F3FD4 000000ea
loc_020F3FD8:
    bl       sub_020F3EB4             @ 020F3FD8 b5ffffeb
loc_020F3FDC:
    ldr      r1, [sp, #4]             @ 020F3FDC 04109de5
    strb     r1, [r4, #0x66]          @ 020F3FE0 6610c4e5
    ldr      r1, [sp]                 @ 020F3FE4 00109de5
    strb     r1, [r4, #0x67]          @ 020F3FE8 6710c4e5
    add      sp, sp, #8               @ 020F3FEC 08d08de2
    pop      {r4, pc}                 @ 020F3FF0 1080bde8

@ ======================================================================
@ sub_020F3FF4  [arm]  addr=0x020F3FF4 size=0x18C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, thunk_020F49E8, sub_020DFEAC, sub_020DFF38
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F3FF4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F3FF4 f04f2de9
    sub      sp, sp, #0x10c           @ 020F3FF8 43df4de2
    mov      r4, #0x18                @ 020F3FFC 1840a0e3
    mov      r7, #0                   @ 020F4000 0070a0e3
    mov      sl, #1                   @ 020F4004 01a0a0e3
    bl       task_get_current         @ 020F4008 4c14feeb
    mov      r8, r0                   @ 020F400C 0080a0e1
    ldr      r1, [r8, #0x34]          @ 020F4010 341098e5
    ldr      r6, [pc, #0x98c]         @ 020F4014 8c699fe5
    cmp      r1, r6                   @ 020F4018 060051e1
    bgt      loc_020F40B0             @ 020F401C 230000ca
    bge      loc_020F459C             @ 020F4020 5d0100aa
    cmp      r1, #0x7d0               @ 020F4024 7d0e51e3
    bgt      loc_020F406C             @ 020F4028 0f0000ca
    bge      loc_020F439C             @ 020F402C da0000aa
    cmp      r1, #0x3e8               @ 020F4030 fa0f51e3
    bgt      loc_020F4048             @ 020F4034 030000ca
    bge      loc_020F4288             @ 020F4038 920000aa
    cmp      r1, #0                   @ 020F403C 000051e3
    beq      loc_020F4150             @ 020F4040 4200000a
    b        loc_020F4948             @ 020F4044 3f0200ea
loc_020F4048:
    ldr      r0, [pc, #0x95c]         @ 020F4048 5c099fe5
    cmp      r1, r0                   @ 020F404C 000051e1
    bgt      loc_020F405C             @ 020F4050 010000ca
    beq      loc_020F42A4             @ 020F4054 9200000a
    b        loc_020F4948             @ 020F4058 3a0200ea
loc_020F405C:
    add      r0, r0, #0x5a            @ 020F405C 5a0080e2
    cmp      r1, r0                   @ 020F4060 000051e1
    beq      loc_020F42BC             @ 020F4064 9400000a
    b        loc_020F4948             @ 020F4068 360200ea
loc_020F406C:
    sub      r0, r6, #0x1e            @ 020F406C 1e0046e2
    cmp      r1, r0                   @ 020F4070 000051e1
    bgt      loc_020F408C             @ 020F4074 040000ca
    bge      loc_020F4528             @ 020F4078 2a0100aa
    ldr      r0, [pc, #0x92c]         @ 020F407C 2c099fe5
    cmp      r1, r0                   @ 020F4080 000051e1
    beq      loc_020F44C0             @ 020F4084 0d01000a
    b        loc_020F4948             @ 020F4088 2e0200ea
loc_020F408C:
    sub      r0, r6, #0x14            @ 020F408C 140046e2
    cmp      r1, r0                   @ 020F4090 000051e1
    bgt      loc_020F40A0             @ 020F4094 010000ca
    beq      loc_020F4544             @ 020F4098 2901000a
    b        loc_020F4948             @ 020F409C 290200ea
loc_020F40A0:
    sub      r0, r6, #0xa             @ 020F40A0 0a0046e2
    cmp      r1, r0                   @ 020F40A4 000051e1
    beq      loc_020F4560             @ 020F40A8 2c01000a
    b        loc_020F4948             @ 020F40AC 250200ea
loc_020F40B0:
    ldr      r5, [pc, #0x8fc]         @ 020F40B0 fc589fe5
    cmp      r1, r5                   @ 020F40B4 050051e1
    bgt      loc_020F40FC             @ 020F40B8 0f0000ca
    bge      loc_020F483C             @ 020F40BC de0100aa
    cmp      r1, #0xc80               @ 020F40C0 320d51e3
    bgt      loc_020F40DC             @ 020F40C4 040000ca
    bge      loc_020F46B0             @ 020F40C8 780100aa
    add      r0, r6, #0x46            @ 020F40CC 460086e2
    cmp      r1, r0                   @ 020F40D0 000051e1
    beq      loc_020F45B4             @ 020F40D4 3601000a
    b        loc_020F4948             @ 020F40D8 1a0200ea
loc_020F40DC:
    cmp      r1, #0xfa0               @ 020F40DC fa0e51e3
    bgt      loc_020F40EC             @ 020F40E0 010000ca
    beq      loc_020F4704             @ 020F40E4 8601000a
    b        loc_020F4948             @ 020F40E8 160200ea
loc_020F40EC:
    sub      r0, r5, #0x384           @ 020F40EC e10f45e2
    cmp      r1, r0                   @ 020F40F0 000051e1
    beq      loc_020F4800             @ 020F40F4 c101000a
    b        loc_020F4948             @ 020F40F8 120200ea
loc_020F40FC:
    cmp      r1, #0x1f40              @ 020F40FC 7d0d51e3
    bgt      loc_020F412C             @ 020F4100 090000ca
    bge      loc_020F48A4             @ 020F4104 e60100aa
    add      r0, r5, #0xa             @ 020F4108 0a0085e2
    cmp      r1, r0                   @ 020F410C 000051e1
    bgt      loc_020F411C             @ 020F4110 010000ca
    beq      loc_020F4858             @ 020F4114 cf01000a
    b        loc_020F4948             @ 020F4118 0a0200ea
loc_020F411C:
    add      r0, r5, #0x14            @ 020F411C 140085e2
    cmp      r1, r0                   @ 020F4120 000051e1
    beq      loc_020F4874             @ 020F4124 d201000a
    b        loc_020F4948             @ 020F4128 060200ea
loc_020F412C:
    add      r0, r5, #0xfa0           @ 020F412C fa0e85e2
    cmp      r1, r0                   @ 020F4130 000051e1
    bgt      loc_020F4140             @ 020F4134 010000ca
    beq      loc_020F48D4             @ 020F4138 e501000a
    b        loc_020F4948             @ 020F413C 010200ea
loc_020F4140:
    ldr      r0, [pc, #0x870]         @ 020F4140 70089fe5
    cmp      r1, r0                   @ 020F4144 000051e1
    beq      loc_020F4918             @ 020F4148 f201000a
    b        loc_020F4948             @ 020F414C fd0100ea
loc_020F4150:
    bl       thunk_020F49E8           @ 020F4150 240200eb
    mov      r5, r7                   @ 020F4154 0750a0e1
    ldr      r1, [pc, #0x85c]         @ 020F4158 5c189fe5 | ptr 0x02144DE4
    mov      r0, r5                   @ 020F415C 0500a0e1
    mov      r3, r5                   @ 020F4160 0530a0e1
    mov      r2, #0x10                @ 020F4164 1020a0e3
    str      r5, [sp]                 @ 020F4168 00508de5
    bl       sub_020DFEAC             @ 020F416C 4eafffeb
    ldr      r1, [pc, #0x848]         @ 020F4170 48189fe5 | ptr 0x02144EE4
    str      r0, [r8, #0x38]          @ 020F4174 380088e5
    bl       sub_020DFF38             @ 020F4178 6eafffeb
    mov      sb, r7                   @ 020F417C 0790a0e1

@ ======================================================================
@ sub_020F4180  [arm]  addr=0x020F4180 size=0x70  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020E01AC, sub_020DFF58, sub_020F4180
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4180:
    .arm
    mul      r1, r5, r4               @ 020F4180 950401e0
    ldrsb    r0, [r8, #0x5a]          @ 020F4184 da05d8e1
    mov      r2, sl                   @ 020F4188 0a20a0e1
    cmp      r5, r0                   @ 020F418C 000055e1
    ldr      r0, [r8, #0x60]          @ 020F4190 600098e5
    movge    r2, r7                   @ 020F4194 0720a0a1
    ldr      r0, [r0, r1]             @ 020F4198 010090e7
    mov      r1, sb                   @ 020F419C 0910a0e1
    tst      r0, #2                   @ 020F41A0 020010e3
    movne    r6, sl                   @ 020F41A4 0a60a011
    ldr      r0, [r8, #0x38]          @ 020F41A8 380098e5
    moveq    r6, r7                   @ 020F41AC 0760a001
    bl       sub_020E01AC             @ 020F41B0 fdafffeb
    ldr      r0, [r8, #0x38]          @ 020F41B4 380098e5
    mov      r2, r6                   @ 020F41B8 0620a0e1
    mov      r1, sl                   @ 020F41BC 0a10a0e1
    bl       sub_020E01AC             @ 020F41C0 f9afffeb
    ldr      r0, [r8, #0x38]          @ 020F41C4 380098e5
    add      r1, r5, #0x64            @ 020F41C8 641085e2
    bl       sub_020DFF58             @ 020F41CC 61afffeb
    add      r5, r5, #1               @ 020F41D0 015085e2
    cmp      r5, #2                   @ 020F41D4 020055e3
    blt      sub_020F4180             @ 020F41D8 e8ffffba
    mov      r6, #0                   @ 020F41DC 0060a0e3
    mov      r7, #1                   @ 020F41E0 0170a0e3
    mov      fp, r6                   @ 020F41E4 06b0a0e1
    mov      r5, r7                   @ 020F41E8 0750a0e1
    mov      r4, #0x18                @ 020F41EC 1840a0e3

@ ======================================================================
@ sub_020F41F0  [arm]  addr=0x020F41F0 size=0x7F4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020E01AC, sub_020DFF58, sub_020F41F0, sub_020F4CD0, sub_020F4C2C, thunk_020F28BC, sub_020F4D68, sub_02079920 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F41F0:
    .arm
    add      r1, sb, #6               @ 020F41F0 061089e2
    mul      r3, r1, r4               @ 020F41F4 910403e0
    ldrsb    r0, [r8, #0x5c]          @ 020F41F8 dc05d8e1
    mov      r2, r7                   @ 020F41FC 0720a0e1
    mov      r1, #0                   @ 020F4200 0010a0e3
    cmp      sb, r0                   @ 020F4204 000059e1
    ldr      r0, [r8, #0x60]          @ 020F4208 600098e5
    movge    r2, r6                   @ 020F420C 0620a0a1
    ldr      r0, [r0, r3]             @ 020F4210 030090e7
    tst      r0, #2                   @ 020F4214 020010e3
    movne    sl, r5                   @ 020F4218 05a0a011
    ldr      r0, [r8, #0x38]          @ 020F421C 380098e5
    moveq    sl, fp                   @ 020F4220 0ba0a001
    bl       sub_020E01AC             @ 020F4224 e0afffeb
    ldr      r0, [r8, #0x38]          @ 020F4228 380098e5
    mov      r2, sl                   @ 020F422C 0a20a0e1
    mov      r1, #1                   @ 020F4230 0110a0e3
    bl       sub_020E01AC             @ 020F4234 dcafffeb
    ldr      r0, [r8, #0x38]          @ 020F4238 380098e5
    add      r1, sb, #0xc8            @ 020F423C c81089e2
    bl       sub_020DFF58             @ 020F4240 44afffeb
    add      sb, sb, #1               @ 020F4244 019089e2
    cmp      sb, #3                   @ 020F4248 030059e3
    blt      sub_020F41F0             @ 020F424C e7ffffba
    ldr      r0, [r8, #0x38]          @ 020F4250 380098e5
    ldr      r1, [r8, #0x68]          @ 020F4254 681098e5
    bl       sub_020DFF58             @ 020F4258 3eafffeb
    mov      r0, r8                   @ 020F425C 0800a0e1
    bl       sub_020F4CD0             @ 020F4260 9a0200eb
    mov      r0, r8                   @ 020F4264 0800a0e1
    bl       sub_020F4C2C             @ 020F4268 6f0200eb
    ldr      r1, [r8, #0x78]          @ 020F426C 781098e5
    add      r0, r8, #0x88            @ 020F4270 880088e2
    str      r1, [r8, #0x70]          @ 020F4274 701088e5
    ldr      r1, [r8, #0x7c]          @ 020F4278 7c1098e5
    str      r1, [r8, #0x74]          @ 020F427C 741088e5
    bl       thunk_020F28BC           @ 020F4280 8df9ffeb
    b        loc_020F489C             @ 020F4284 840100ea
loc_020F4288:
    ldr      r0, [r8, #0x38]          @ 020F4288 380098e5
    mov      r1, #0x33                @ 020F428C 3310a0e3
    bl       sub_020DFF58             @ 020F4290 30afffeb
    mov      r0, r8                   @ 020F4294 0800a0e1
    bl       sub_020F4D68             @ 020F4298 b20200eb
    ldr      r0, [pc, #0x708]         @ 020F429C 08079fe5
    str      r0, [r8, #0x34]          @ 020F42A0 340088e5
loc_020F42A4:
    mov      r0, #3                   @ 020F42A4 0300a0e3
    bl       sub_02079920             @ 020F42A8 9c15feeb
    cmp      r0, #0                   @ 020F42AC 000050e3
    beq      loc_020F4948             @ 020F42B0 a401000a
    ldr      r0, [pc, #0x708]         @ 020F42B4 08079fe5
    str      r0, [r8, #0x34]          @ 020F42B8 340088e5
loc_020F42BC:
    mov      r0, r8                   @ 020F42BC 0800a0e1
    bl       sub_020F3F9C             @ 020F42C0 35ffffeb
    ldrsb    r2, [r8, #0x66]          @ 020F42C4 d626d8e1
    ldrsb    r1, [r8, #0x64]          @ 020F42C8 d416d8e1
    mov      r5, r0                   @ 020F42CC 0050a0e1
    cmp      r1, r2                   @ 020F42D0 020051e1
    bne      loc_020F42E8             @ 020F42D4 0300001a
    ldrsb    r1, [r8, #0x65]          @ 020F42D8 d516d8e1
    ldrsb    r0, [r8, #0x67]          @ 020F42DC d706d8e1
    cmp      r1, r0                   @ 020F42E0 000051e1
    beq      loc_020F4344             @ 020F42E4 1600000a
    .thumb
loc_020F42E8:
    movs     r0, #0x64                @ 020F42E8 6420
    b        loc_020F3E7E             @ 020F42EA c8e5
    .word    0xE1D816D7          @ 020F42EC
    .word    0xE59F06D0          @ 020F42F0
    .word    0xE5C81065          @ 020F42F4
    .word    0xE1D826D4          @ 020F42F8
    .word    0xE0811081          @ 020F42FC
    .word    0xE0801001          @ 020F4300
    .word    0xE19210D1          @ 020F4304
    .word    0xE5980068          @ 020F4308
    .word    0xE1500001          @ 020F430C
    .word    0x0A00000B          @ 020F4310
    .word    0xE5881068          @ 020F4314
    .word    0xE5980038          @ 020F4318
    .word    0xE281100A          @ 020F431C
    .word    0xEBFFAF0C          @ 020F4320
    .word    0xE1A00008          @ 020F4324
    .word    0xEB00023F          @ 020F4328
    .word    0xE1A00008          @ 020F432C
    .word    0xEB000266          @ 020F4330
    .word    0xE1A00008          @ 020F4334
    .word    0xEB00028A          @ 020F4338
    .word    0xE3A00000          @ 020F433C
    .word    0xEBFE5FA3          @ 020F4340
    .arm
loc_020F4344:
    cmp      r5, #2                   @ 020F4344 020055e3
    bne      loc_020F4368             @ 020F4348 0600001a
    str      sl, [r8, #0x2c]          @ 020F434C 2ca088e5
    sub      r1, sl, #2               @ 020F4350 02104ae2
    mov      r0, #2                   @ 020F4354 0200a0e3
    str      r1, [r8, #0x30]          @ 020F4358 301088e5
    bl       sub_0208C1D4             @ 020F435C 9c5ffeeb
    ldr      r0, [pc, #0x664]         @ 020F4360 64069fe5
    b        loc_020F4834             @ 020F4364 320100ea
loc_020F4368:
    cmp      r5, #1                   @ 020F4368 010055e3
    bne      loc_020F4948             @ 020F436C 7501001a
    ldrsb    r0, [r8, #0x64]          @ 020F4370 d406d8e1
    ldrsb    r1, [r8, #0x65]          @ 020F4374 d516d8e1
    add      r0, r0, r0, lsl #1       @ 020F4378 800080e0
    add      r0, r1, r0               @ 020F437C 000081e0
    mul      r1, r0, r4               @ 020F4380 900401e0
    ldr      r0, [r8, #0x60]          @ 020F4384 600098e5
    ldr      r0, [r0, r1]             @ 020F4388 010090e7
    tst      r0, #8                   @ 020F438C 080010e3
    movne    r0, #0x7d0               @ 020F4390 7d0ea013
    strne    r0, [r8, #0x34]          @ 020F4394 34008815
    b        loc_020F4948             @ 020F4398 6a0100ea
loc_020F439C:
    mov      r2, #0xb                 @ 020F439C 0b20a0e3
    sub      r3, sl, #2               @ 020F43A0 02304ae2
    add      r1, r8, #0x84            @ 020F43A4 841088e2
    mov      r0, #0x80                @ 020F43A8 8000a0e3
    str      r7, [sp, #0xc0]          @ 020F43AC c0708de5
    str      sl, [sp, #0xc4]          @ 020F43B0 c4a08de5
    str      r3, [sp, #0xc8]          @ 020F43B4 c8308de5
    strb     r2, [sp, #0xcc]          @ 020F43B8 cc20cde5
    strb     r2, [sp, #0xcd]          @ 020F43BC cd20cde5
    strb     r2, [sp, #0xce]          @ 020F43C0 ce20cde5
    str      r7, [sp, #0xd0]          @ 020F43C4 d0708de5
    str      r7, [sp, #0xd4]          @ 020F43C8 d4708de5
    str      r1, [sp, #0xe4]          @ 020F43CC e4108de5
    str      r7, [sp, #0xec]          @ 020F43D0 ec708de5
    str      r0, [sp, #0xe8]          @ 020F43D4 e8008de5
    ldrsb    r0, [r8, #0x64]          @ 020F43D8 d406d8e1
    ldrsb    r1, [r8, #0x65]          @ 020F43DC d516d8e1
    ldr      r2, [r8, #0x60]          @ 020F43E0 602098e5
    add      r0, r0, r0, lsl #1       @ 020F43E4 800080e0
    add      r1, r1, r0               @ 020F43E8 001081e0
    mla      r0, r1, r4, r2           @ 020F43EC 912420e0
    ldr      r0, [r0, #8]             @ 020F43F0 080090e5
    bl       sub_020F3B04             @ 020F43F4 c2fdffeb
    mov      r5, r0                   @ 020F43F8 0050a0e1
    ldr      r0, [r8, #0x1c]          @ 020F43FC 1c0098e5
    mov      r1, #0x24                @ 020F4400 2410a0e3
    bl       msg_get_string           @ 020F4404 18c5feeb
    str      r0, [sp, #0x1c]          @ 020F4408 1c008de5
    mov      r0, r7                   @ 020F440C 0700a0e1
    bl       sub_02106474             @ 020F4410 174800eb
    str      r0, [sp, #0x20]          @ 020F4414 20008de5
    ldrsb    r0, [r8, #0x64]          @ 020F4418 d406d8e1
    cmp      r0, #0                   @ 020F441C 000050e3
    bne      loc_020F4434             @ 020F4420 0300001a
    ldr      r0, [r8, #0x1c]          @ 020F4424 1c0098e5
    mov      r1, #0x26                @ 020F4428 2610a0e3
    bl       msg_get_string           @ 020F442C 0ec5feeb
    str      r0, [sp, #0x20]          @ 020F4430 20008de5
loc_020F4434:
    ldrsb    r0, [r8, #0x64]          @ 020F4434 d406d8e1
    cmp      r0, #2                   @ 020F4438 020050e3
    bne      loc_020F4450             @ 020F443C 0300001a
    ldr      r0, [r8, #0x1c]          @ 020F4440 1c0098e5
    mov      r1, #0x25                @ 020F4444 2510a0e3
    bl       msg_get_string           @ 020F4448 07c5feeb
    str      r0, [sp, #0x20]          @ 020F444C 20008de5
loc_020F4450:
    ldr      r0, [r8, #0x1c]          @ 020F4450 1c0098e5
    mov      r1, #0x11                @ 020F4454 1110a0e3
    bl       msg_get_string           @ 020F4458 03c5feeb
    ldr      r2, [sp, #0xe8]          @ 020F445C e8209de5
    mov      r1, #2                   @ 020F4460 0210a0e3
    orr      r2, r2, #0x10000         @ 020F4464 012882e3
    str      r2, [sp, #0xe8]          @ 020F4468 e8208de5
    str      r1, [sp, #0xd8]          @ 020F446C d8108de5
    str      r0, [sp, #0x24]          @ 020F4470 24008de5
    ldrsb    r0, [r8, #0x64]          @ 020F4474 d406d8e1
    ldrsb    r1, [r8, #0x65]          @ 020F4478 d516d8e1
    add      r0, r0, r0, lsl #1       @ 020F447C 800080e0
    add      r0, r1, r0               @ 020F4480 000081e0
    mul      r1, r0, r4               @ 020F4484 900401e0
    ldr      r0, [r8, #0x60]          @ 020F4488 600098e5
    ldr      r0, [r0, r1]             @ 020F448C 010090e7
    mov      r1, r5                   @ 020F4490 0510a0e1
    tst      r0, #4                   @ 020F4494 040010e3
    orreq    r0, r2, #0x1000          @ 020F4498 010a8203
    streq    r0, [sp, #0xe8]          @ 020F449C e8008d05
    add      r0, sp, #0xc0            @ 020F44A0 c0008de2
    add      r2, sp, #0x1c            @ 020F44A4 1c208de2
    bl       sub_02098EC0             @ 020F44A8 8492feeb
    ldr      r0, [r8, #0x38]          @ 020F44AC 380098e5
    mov      r1, #0x32                @ 020F44B0 3210a0e3
    bl       sub_020DFF58             @ 020F44B4 a7aeffeb
    ldr      r0, [pc, #0x4f0]         @ 020F44B8 f0049fe5
    b        loc_020F4834             @ 020F44BC dc0000ea
loc_020F44C0:
    bl       sub_0209AB68             @ 020F44C0 a899feeb
    cmp      r0, #0                   @ 020F44C4 000050e3
    beq      loc_020F4948             @ 020F44C8 1e01000a
    ldrsb    r0, [r8, #0x64]          @ 020F44CC d406d8e1
    ldrsb    r1, [r8, #0x65]          @ 020F44D0 d516d8e1
    ldr      r2, [r8, #0x60]          @ 020F44D4 602098e5
    add      r0, r0, r0, lsl #1       @ 020F44D8 800080e0
    add      r1, r1, r0               @ 020F44DC 001081e0
    mla      r0, r1, r4, r2           @ 020F44E0 912420e0
    ldr      r0, [r0, #8]             @ 020F44E4 080090e5
    str      r0, [r8, #0x30]          @ 020F44E8 300088e5
    ldr      r0, [r8, #0x84]          @ 020F44EC 840098e5
    cmp      r0, #2                   @ 020F44F0 020050e3
    moveq    r0, #0x3e8               @ 020F44F4 fa0fa003
    streq    r0, [r8, #0x34]          @ 020F44F8 34008805
    beq      loc_020F4948             @ 020F44FC 1101000a
    cmp      r0, #1                   @ 020F4500 010050e3
    addeq    r0, r4, #0xba0           @ 020F4504 ba0e8402
    streq    r0, [r8, #0x34]          @ 020F4508 34008805
    beq      loc_020F4948             @ 020F450C 0d01000a
    cmp      r0, #0                   @ 020F4510 000050e3
    moveq    r0, #3                   @ 020F4514 0300a003
    streq    r0, [r8, #0x2c]          @ 020F4518 2c008805
    rsbeq    r0, r4, #0x2340          @ 020F451C 8d0d6402
    streq    r0, [r8, #0x34]          @ 020F4520 34008805
    b        loc_020F4948             @ 020F4524 070100ea
loc_020F4528:
    mov      r0, sl                   @ 020F4528 0a00a0e1
    mov      r2, r7                   @ 020F452C 0720a0e1
    mov      r1, r0                   @ 020F4530 0010a0e1
    sub      r3, r2, #1               @ 020F4534 013042e2
    bl       sub_020797EC             @ 020F4538 ab14feeb
    sub      r0, r6, #0x14            @ 020F453C 140046e2
    b        loc_020F4834             @ 020F4540 bb0000ea
loc_020F4544:
    mov      r0, sl                   @ 020F4544 0a00a0e1
    bl       sub_02079920             @ 020F4548 f414feeb
    cmp      r0, #0                   @ 020F454C 000050e3
    beq      loc_020F4948             @ 020F4550 fc00000a
    bl       sub_020F2920             @ 020F4554 f1f8ffeb
    sub      r0, r6, #0xa             @ 020F4558 0a0046e2
    b        loc_020F4834             @ 020F455C b40000ea
loc_020F4560:
    bl       sub_020F2944             @ 020F4560 f7f8ffeb
    cmp      r0, #0                   @ 020F4564 000050e3
    beq      loc_020F4948             @ 020F4568 f600000a
    add      r0, r8, #0x98            @ 020F456C 980088e2
    bl       thunk_020F6B2C           @ 020F4570 6d0900eb
    ldr      r0, [r8, #0x30]          @ 020F4574 300098e5
    ldr      r1, [r8, #0x20]          @ 020F4578 201098e5
    bl       sub_020F6C00             @ 020F457C 9f0900eb
    mov      r1, r7                   @ 020F4580 0710a0e1
    mov      r2, r1                   @ 020F4584 0120a0e1
    sub      r3, r1, #1               @ 020F4588 013041e2
    mov      r0, sl                   @ 020F458C 0a00a0e1
    bl       sub_020797EC             @ 020F4590 9514feeb
    str      r6, [r8, #0x34]          @ 020F4594 346088e5
    b        loc_020F4948             @ 020F4598 ea0000ea
loc_020F459C:
    mov      r0, sl                   @ 020F459C 0a00a0e1
    bl       sub_02079920             @ 020F45A0 de14feeb
    cmp      r0, #0                   @ 020F45A4 000050e3
    beq      loc_020F4948             @ 020F45A8 e600000a
    add      r0, r6, #0x46            @ 020F45AC 460086e2
    str      r0, [r8, #0x34]          @ 020F45B0 340088e5
loc_020F45B4:
    sub      r4, sl, #2               @ 020F45B4 02404ae2
    mov      r3, #0xb                 @ 020F45B8 0b30a0e3
    mov      r2, #0xc                 @ 020F45BC 0c20a0e3
    mov      r1, #0xd                 @ 020F45C0 0d10a0e3
    add      r0, r8, #0x84            @ 020F45C4 840088e2
    str      r7, [sp, #0x74]          @ 020F45C8 74708de5
    str      sl, [sp, #0x78]          @ 020F45CC 78a08de5
    str      r4, [sp, #0x7c]          @ 020F45D0 7c408de5
    strb     r3, [sp, #0x80]          @ 020F45D4 8030cde5
    strb     r2, [sp, #0x81]          @ 020F45D8 8120cde5
    strb     r1, [sp, #0x82]          @ 020F45DC 8210cde5
    str      r7, [sp, #0x84]          @ 020F45E0 84708de5
    str      sl, [sp, #0x88]          @ 020F45E4 88a08de5
    str      sl, [sp, #0x9c]          @ 020F45E8 9ca08de5
    str      r7, [sp, #0xa0]          @ 020F45EC a0708de5
    str      r0, [sp, #0x98]          @ 020F45F0 98008de5
    ldrsb    r0, [r8, #0x64]          @ 020F45F4 d406d8e1
    cmp      r0, #2                   @ 020F45F8 020050e3
    bne      loc_020F462C             @ 020F45FC 0a00001a
    ldr      r0, [r8, #0x1c]          @ 020F4600 1c0098e5
    mov      r1, #0x27                @ 020F4604 2710a0e3
    bl       msg_get_string           @ 020F4608 97c4feeb
    mov      r4, r0                   @ 020F460C 0040a0e1
    ldr      r0, [r8, #0x1c]          @ 020F4610 1c0098e5
    mov      r1, #0x28                @ 020F4614 2810a0e3
    bl       msg_get_string           @ 020F4618 93c4feeb
    str      r0, [sp, #0x10]          @ 020F461C 10008de5
    ldr      r0, [r8, #0x1c]          @ 020F4620 1c0098e5
    mov      r1, #0x29                @ 020F4624 2910a0e3
    b        loc_020F465C             @ 020F4628 0b0000ea
loc_020F462C:
    cmp      r0, #0                   @ 020F462C 000050e3
    bne      loc_020F4664             @ 020F4630 0b00001a
    ldr      r0, [r8, #0x1c]          @ 020F4634 1c0098e5
    mov      r1, #0x2a                @ 020F4638 2a10a0e3
    bl       msg_get_string           @ 020F463C 8ac4feeb
    mov      r4, r0                   @ 020F4640 0040a0e1
    ldr      r0, [r8, #0x1c]          @ 020F4644 1c0098e5
    mov      r1, #0x2b                @ 020F4648 2b10a0e3
    bl       msg_get_string           @ 020F464C 86c4feeb
    str      r0, [sp, #0x10]          @ 020F4650 10008de5
    ldr      r0, [r8, #0x1c]          @ 020F4654 1c0098e5
    mov      r1, #0x2c                @ 020F4658 2c10a0e3
loc_020F465C:
    bl       msg_get_string           @ 020F465C 82c4feeb
    b        loc_020F4684             @ 020F4660 070000ea
loc_020F4664:
    mov      r0, r7                   @ 020F4664 0700a0e1
    bl       sub_02106474             @ 020F4668 814700eb
    mov      r4, r0                   @ 020F466C 0040a0e1
    mov      r0, r7                   @ 020F4670 0700a0e1
    bl       sub_02106474             @ 020F4674 7e4700eb
    str      r0, [sp, #0x10]          @ 020F4678 10008de5
    mov      r0, r7                   @ 020F467C 0700a0e1
    bl       sub_02106474             @ 020F4680 7b4700eb
loc_020F4684:
    str      r0, [sp, #0x14]          @ 020F4684 14008de5
    ldr      r1, [sp, #0x9c]          @ 020F4688 9c109de5
    add      r0, sp, #0x74            @ 020F468C 74008de2
    orr      r3, r1, #0x10000         @ 020F4690 013881e3
    add      r2, sp, #0x10            @ 020F4694 10208de2
    mov      r1, r4                   @ 020F4698 0410a0e1
    str      r3, [sp, #0x9c]          @ 020F469C 9c308de5
    str      sl, [sp, #0x8c]          @ 020F46A0 8ca08de5
    bl       sub_02098EC0             @ 020F46A4 0592feeb
    mov      r0, #0xc80               @ 020F46A8 320da0e3
    b        loc_020F4834             @ 020F46AC 600000ea
loc_020F46B0:
    bl       sub_0209AB68             @ 020F46B0 2c99feeb
    cmp      r0, #0                   @ 020F46B4 000050e3
    beq      loc_020F4948             @ 020F46B8 a200000a
    ldr      r0, [r8, #0x84]          @ 020F46BC 840098e5
    cmp      r0, #0                   @ 020F46C0 000050e3
    bne      loc_020F46FC             @ 020F46C4 0c00001a
    ldr      r1, [r8, #0x20]          @ 020F46C8 201098e5
    ldrsh    r0, [r1, #0x4e]          @ 020F46CC fe04d1e1
    cmp      r0, #0                   @ 020F46D0 000050e3
    ldrshlt  r0, [r1, #0x50]          @ 020F46D4 f005d1b1
    cmplt    r0, #0                   @ 020F46D8 000050b3
    bge      loc_020F46EC             @ 020F46DC 020000aa
    ldr      r0, [r8, #0x28]          @ 020F46E0 280098e5
    tst      r0, #2                   @ 020F46E4 020010e3
    beq      loc_020F46F4             @ 020F46E8 0100000a
loc_020F46EC:
    mov      r0, #0xfa0               @ 020F46EC fa0ea0e3
    b        loc_020F4834             @ 020F46F0 4f0000ea
loc_020F46F4:
    mov      r0, #0x1f40              @ 020F46F4 7d0da0e3
    b        loc_020F4834             @ 020F46F8 4d0000ea
loc_020F46FC:
    str      r5, [r8, #0x34]          @ 020F46FC 345088e5
    b        loc_020F4948             @ 020F4700 900000ea
loc_020F4704:
    sub      r4, sl, #2               @ 020F4704 02404ae2
    mov      r3, #0xb                 @ 020F4708 0b30a0e3
    mov      r2, #0xc                 @ 020F470C 0c20a0e3
    mov      r1, #0xd                 @ 020F4710 0d10a0e3
    add      r0, r8, #0x84            @ 020F4714 840088e2
    str      r7, [sp, #0x28]          @ 020F4718 28708de5
    str      sl, [sp, #0x2c]          @ 020F471C 2ca08de5
    str      r4, [sp, #0x30]          @ 020F4720 30408de5
    strb     r3, [sp, #0x34]          @ 020F4724 3430cde5
    strb     r2, [sp, #0x35]          @ 020F4728 3520cde5
    strb     r1, [sp, #0x36]          @ 020F472C 3610cde5
    str      r7, [sp, #0x38]          @ 020F4730 38708de5
    str      sl, [sp, #0x3c]          @ 020F4734 3ca08de5
    str      sl, [sp, #0x50]          @ 020F4738 50a08de5
    str      r7, [sp, #0x54]          @ 020F473C 54708de5
    str      r0, [sp, #0x4c]          @ 020F4740 4c008de5
    ldrsb    r0, [r8, #0x64]          @ 020F4744 d406d8e1
    cmp      r0, #2                   @ 020F4748 020050e3
    bne      loc_020F477C             @ 020F474C 0a00001a
    ldr      r0, [r8, #0x1c]          @ 020F4750 1c0098e5
    mov      r1, #0x2d                @ 020F4754 2d10a0e3
    bl       msg_get_string           @ 020F4758 43c4feeb
    mov      r4, r0                   @ 020F475C 0040a0e1
    ldr      r0, [r8, #0x1c]          @ 020F4760 1c0098e5
    mov      r1, #0x2e                @ 020F4764 2e10a0e3
    bl       msg_get_string           @ 020F4768 3fc4feeb
    str      r0, [sp, #4]             @ 020F476C 04008de5
    ldr      r0, [r8, #0x1c]          @ 020F4770 1c0098e5
    mov      r1, #0x2f                @ 020F4774 2f10a0e3
    b        loc_020F47AC             @ 020F4778 0b0000ea
loc_020F477C:
    cmp      r0, #0                   @ 020F477C 000050e3
    bne      loc_020F47B4             @ 020F4780 0b00001a
    ldr      r0, [r8, #0x1c]          @ 020F4784 1c0098e5
    mov      r1, #0x30                @ 020F4788 3010a0e3
    bl       msg_get_string           @ 020F478C 36c4feeb
    mov      r4, r0                   @ 020F4790 0040a0e1
    ldr      r0, [r8, #0x1c]          @ 020F4794 1c0098e5
    mov      r1, #0x31                @ 020F4798 3110a0e3
    bl       msg_get_string           @ 020F479C 32c4feeb
    str      r0, [sp, #4]             @ 020F47A0 04008de5
    ldr      r0, [r8, #0x1c]          @ 020F47A4 1c0098e5
    mov      r1, #0x32                @ 020F47A8 3210a0e3
loc_020F47AC:
    bl       msg_get_string           @ 020F47AC 2ec4feeb
    b        loc_020F47D4             @ 020F47B0 070000ea
loc_020F47B4:
    mov      r0, r7                   @ 020F47B4 0700a0e1
    bl       sub_02106474             @ 020F47B8 2d4700eb
    mov      r4, r0                   @ 020F47BC 0040a0e1
    mov      r0, r7                   @ 020F47C0 0700a0e1
    bl       sub_02106474             @ 020F47C4 2a4700eb
    str      r0, [sp, #4]             @ 020F47C8 04008de5
    mov      r0, r7                   @ 020F47CC 0700a0e1
    bl       sub_02106474             @ 020F47D0 274700eb
loc_020F47D4:
    str      r0, [sp, #8]             @ 020F47D4 08008de5
    ldr      r1, [sp, #0x50]          @ 020F47D8 50109de5
    add      r0, sp, #0x28            @ 020F47DC 28008de2
    orr      r3, r1, #0x10000         @ 020F47E0 013881e3
    add      r2, sp, #4               @ 020F47E4 04208de2
    mov      r1, r4                   @ 020F47E8 0410a0e1
    str      r3, [sp, #0x50]          @ 020F47EC 50308de5
    str      sl, [sp, #0x40]          @ 020F47F0 40a08de5
    bl       sub_02098EC0             @ 020F47F4 b191feeb
    ldr      r0, [pc, #0x1d0]         @ 020F47F8 d0019fe5
    b        loc_020F4834             @ 020F47FC 0c0000ea
loc_020F4800:
    bl       sub_0209AB68             @ 020F4800 d898feeb
    cmp      r0, #0                   @ 020F4804 000050e3
    beq      loc_020F4948             @ 020F4808 4e00000a
    ldr      r0, [r8, #0x84]          @ 020F480C 840098e5
    cmp      r0, #0                   @ 020F4810 000050e3
    strne    r5, [r8, #0x34]          @ 020F4814 34508815
    bne      loc_020F4948             @ 020F4818 4a00001a
    ldr      r0, [r8, #0x20]          @ 020F481C 200098e5
    mvn      r2, #0                   @ 020F4820 0020e0e3
    strh     r2, [r0, #0x4e]          @ 020F4824 be24c0e1
    ldr      r1, [r8, #0x20]          @ 020F4828 201098e5
    mov      r0, #0x1f40              @ 020F482C 7d0da0e3
    strh     r2, [r1, #0x50]          @ 020F4830 b025c1e1
loc_020F4834:
    str      r0, [r8, #0x34]          @ 020F4834 340088e5
    b        loc_020F4948             @ 020F4838 420000ea
loc_020F483C:
    mov      r0, sl                   @ 020F483C 0a00a0e1
    mov      r2, r7                   @ 020F4840 0720a0e1
    mov      r1, r0                   @ 020F4844 0010a0e1
    sub      r3, r2, #1               @ 020F4848 013042e2
    bl       sub_020797EC             @ 020F484C e613feeb
    add      r0, r5, #0xa             @ 020F4850 0a0085e2
    b        loc_020F4834             @ 020F4854 f6ffffea
loc_020F4858:
    mov      r0, sl                   @ 020F4858 0a00a0e1
    bl       sub_02079920             @ 020F485C 2f14feeb
    cmp      r0, #0                   @ 020F4860 000050e3
    beq      loc_020F4948             @ 020F4864 3700000a
    bl       sub_020F6BC0             @ 020F4868 d40800eb
    add      r0, r5, #0x14            @ 020F486C 140085e2
    b        loc_020F4834             @ 020F4870 efffffea
loc_020F4874:
    bl       sub_020F6BE4             @ 020F4874 da0800eb
    cmp      r0, #0                   @ 020F4878 000050e3
    beq      loc_020F4948             @ 020F487C 3100000a
    add      r0, r8, #0x88            @ 020F4880 880088e2
    bl       thunk_020F28BC           @ 020F4884 0cf8ffeb
    mov      r1, r7                   @ 020F4888 0710a0e1
    mov      r2, r1                   @ 020F488C 0120a0e1
    sub      r3, r1, #1               @ 020F4890 013041e2
    mov      r0, sl                   @ 020F4894 0a00a0e1
    bl       sub_020797EC             @ 020F4898 d313feeb
loc_020F489C:
    mov      r0, #0x3e8               @ 020F489C fa0fa0e3
    b        loc_020F4834             @ 020F48A0 e3ffffea
loc_020F48A4:
    ldrsb    r0, [r8, #0x64]          @ 020F48A4 d406d8e1
    ldrsb    r1, [r8, #0x65]          @ 020F48A8 d516d8e1
    ldr      r2, [r8, #0x60]          @ 020F48AC 602098e5
    add      r0, r0, r0, lsl #1       @ 020F48B0 800080e0
    add      r1, r1, r0               @ 020F48B4 001081e0
    mla      r0, r1, r4, r2           @ 020F48B8 912420e0
    ldr      r1, [r0, #8]             @ 020F48BC 081090e5
    mov      r0, #2                   @ 020F48C0 0200a0e3
    str      r1, [r8, #0x30]          @ 020F48C4 301088e5
    str      r0, [r8, #0x2c]          @ 020F48C8 2c0088e5
    rsb      r0, r4, #0x2340          @ 020F48CC 8d0d64e2
    b        loc_020F4834             @ 020F48D0 d7ffffea
loc_020F48D4:
    ldr      r0, [r8, #0x28]          @ 020F48D4 280098e5
    tst      r0, #1                   @ 020F48D8 010010e3
    beq      loc_020F4948             @ 020F48DC 1900000a
    ldr      r0, [r8, #0x38]          @ 020F48E0 380098e5
    bl       sub_020DFFD8             @ 020F48E4 bbadffeb
    mvn      r0, #0                   @ 020F48E8 0000e0e3
    str      r0, [r8, #0x38]          @ 020F48EC 380088e5
    bl       sub_020F2908             @ 020F48F0 04f8ffeb
    cmp      r0, #0                   @ 020F48F4 000050e3
    beq      loc_020F4900             @ 020F48F8 0000000a
    bl       sub_020F2920             @ 020F48FC 07f8ffeb
loc_020F4900:
    bl       sub_020F6BA8             @ 020F4900 a80800eb
    cmp      r0, #0                   @ 020F4904 000050e3
    beq      loc_020F4910             @ 020F4908 0000000a
    bl       sub_020F6BC0             @ 020F490C ab0800eb
loc_020F4910:
    ldr      r0, [pc, #0xa0]          @ 020F4910 a0009fe5
    b        loc_020F4834             @ 020F4914 c6ffffea
loc_020F4918:
    bl       sub_020F2944             @ 020F4918 09f8ffeb
    cmp      r0, #0                   @ 020F491C 000050e3
    beq      loc_020F4948             @ 020F4920 0800000a
    bl       sub_020F6BE4             @ 020F4924 ae0800eb
    cmp      r0, #0                   @ 020F4928 000050e3
    beq      loc_020F4948             @ 020F492C 0500000a
    mov      r0, r8                   @ 020F4930 0800a0e1
    bl       sub_020F4BA4             @ 020F4934 9a0000eb
    mov      r0, r8                   @ 020F4938 0800a0e1
    bl       sub_020F4FBC             @ 020F493C 9e0100eb
    mov      r0, r8                   @ 020F4940 0800a0e1
    bl       sub_02079118             @ 020F4944 f311feeb
loc_020F4948:
    ldr      r0, [r8, #0x6c]          @ 020F4948 6c0098e5
    cmp      r0, #0                   @ 020F494C 000050e3
    addeq    sp, sp, #0x10c           @ 020F4950 43df8d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F4954 f08fbd08
    mov      r4, #0x1000              @ 020F4958 014aa0e3
    rsb      r4, r4, #0               @ 020F495C 004064e2
    ldr      r0, [r8, #0x70]          @ 020F4960 700098e5
    ldr      r1, [r8, #0x78]          @ 020F4964 781098e5
    mov      r2, r4                   @ 020F4968 0420a0e1
    bl       sub_02079BE8             @ 020F496C 9d14feeb
    str      r0, [r8, #0x70]          @ 020F4970 700088e5
    ldr      r0, [r8, #0x74]          @ 020F4974 740098e5
    ldr      r1, [r8, #0x7c]          @ 020F4978 7c1098e5
    mov      r2, r4                   @ 020F497C 0420a0e1
    bl       sub_02079BE8             @ 020F4980 9814feeb
    mov      r2, r0                   @ 020F4984 0020a0e1
    str      r2, [r8, #0x74]          @ 020F4988 742088e5
    ldr      r1, [r8, #0x70]          @ 020F498C 701098e5
    ldr      r0, [r8, #0x6c]          @ 020F4990 6c0098e5
    asr      r1, r1, #0xc             @ 020F4994 4116a0e1
    asr      r2, r2, #0xc             @ 020F4998 4226a0e1
    bl       sub_0208D814             @ 020F499C 9c63feeb
    add      sp, sp, #0x10c           @ 020F49A0 43df8de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F49A4 f08fbde8
    .word    0x00000BD6          @ 020F49A8
    .word    0x000003F2          @ 020F49AC
    .word    0x00000834          @ 020F49B0
    .word    0x00001388          @ 020F49B4
    .word    0x0000238C          @ 020F49B8
    .word    0x02144DE4          @ 020F49BC
    .word    0x02144EE4          @ 020F49C0
    .word    0x0000044C          @ 020F49C4
    .word    0x02144DD8          @ 020F49C8
    .word    0x00002328          @ 020F49CC
    .word    0x00001004          @ 020F49D0
    .word    0xE59F0008          @ 020F49D4
    .word    0xE3A01000          @ 020F49D8
    .word    0xE5801000          @ 020F49DC
    .word    0xE12FFF1E          @ 020F49E0

@ ======================================================================
@ sub_020F49E4  [thumb]  addr=0x020F49E4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F49E4:
    .thumb
    push     {r2, r3, r4, r5, r6, lr} @ 020F49E4 7cb5
    lsls     r3, r4, #8               @ 020F49E6 2302

@ ======================================================================
@ thunk_020F49E8  [thumb]  addr=0x020F49E8 size=0x1BC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F49E8:
    .thumb
    ldr      r7, [pc, #0x3c0]         @ 020F49E8 f04f
    .hword   0xE92D              @ 020F49EA
    .word    0xE24DD074          @ 020F49EC
    .word    0xE3A06000          @ 020F49F0
    .word    0xE1A0A000          @ 020F49F4
    .word    0xE3A01001          @ 020F49F8
    .word    0xE3A04002          @ 020F49FC
    .word    0xE3A0200A          @ 020F4A00
    .word    0xE3A0000B          @ 020F4A04
    .word    0xE58A1088          @ 020F4A08
    .word    0xE58A408C          @ 020F4A0C
    .word    0xE5CA2090          @ 020F4A10
    .word    0xE5CA20A0          @ 020F4A14
    .word    0xE5CA0091          @ 020F4A18
    .word    0xE5CA00A1          @ 020F4A1C
    .word    0xE5CA6092          @ 020F4A20
    .word    0xE5CA4093          @ 020F4A24
    .word    0xE5CA6094          @ 020F4A28
    .word    0xE1CA19B6          @ 020F4A2C
    .word    0xE58A1098          @ 020F4A30
    .word    0xE58A109C          @ 020F4A34
    .word    0xE5CA10A2          @ 020F4A38
    .word    0xE5CA60A3          @ 020F4A3C
    .word    0xE1CA1AB4          @ 020F4A40
    .word    0xE3A00041          @ 020F4A44
    .word    0xE58D002C          @ 020F4A48
    .word    0xE28D502C          @ 020F4A4C
    .word    0xE1A02006          @ 020F4A50
    .word    0xE1A03006          @ 020F4A54
    .word    0xE58D6030          @ 020F4A58
    .word    0xE58D6034          @ 020F4A5C
    .word    0xE5CD1045          @ 020F4A60
    .word    0xE3A0001B          @ 020F4A64
    .word    0xE58D5000          @ 020F4A68
    .word    0xEBFE3FCE          @ 020F4A6C
    .word    0xE58A0080          @ 020F4A70
    .word    0xE3A02065          @ 020F4A74
    .word    0xE3A01005          @ 020F4A78
    .word    0xE3A00003          @ 020F4A7C
    .word    0xE5CD4068          @ 020F4A80
    .word    0xE58D6004          @ 020F4A84
    .word    0xE58D2050          @ 020F4A88
    .word    0xE58D6054          @ 020F4A8C
    .word    0xE58D6058          @ 020F4A90
    .word    0xE58D1060          @ 020F4A94
    .word    0xE5CD0069          @ 020F4A98
    .word    0xE28DB050          @ 020F4A9C
    .word    0xE1A04006          @ 020F4AA0
    .word    0xE59D0004          @ 020F4AA4
    .word    0xE3A01054          @ 020F4AA8
    .word    0xE0010190          @ 020F4AAC
    .word    0xE3A05000          @ 020F4AB0
    .word    0xE0808080          @ 020F4AB4
    .word    0xE281902C          @ 020F4AB8
    .word    0xE59A2060          @ 020F4ABC
    .word    0xE0851008          @ 020F4AC0
    .word    0xE3A00018          @ 020F4AC4
    .word    0xE0272091          @ 020F4AC8
    .word    0xE597000C          @ 020F4ACC
    .word    0xE3500000          @ 020F4AD0
    .word    0xDA000015          @ 020F4AD4
    .word    0xE3A00030          @ 020F4AD8
    .word    0xE0000095          @ 020F4ADC
    .word    0xE280003C          @ 020F4AE0
    .word    0xE58D9054          @ 020F4AE4
    .word    0xE58D0058          @ 020F4AE8
    .word    0xE58DB000          @ 020F4AEC
    .word    0xE597000C          @ 020F4AF0
    .word    0xE1A01004          @ 020F4AF4
    .word    0xE1A02004          @ 020F4AF8
    .word    0xE20630FF          @ 020F4AFC
    .word    0xEBFE3FA9          @ 020F4B00
    .word    0xE5870004          @ 020F4B04
    .word    0xE5970000          @ 020F4B08
    .word    0xE3100002          @ 020F4B0C
    .word    0x1A000005          @ 020F4B10
    .word    0xE1A00206          @ 020F4B14
    .word    0xE2801C01          @ 020F4B18
    .word    0xE59F307C          @ 020F4B1C
    .word    0xE1A00004          @ 020F4B20
    .word    0xE3A02020          @ 020F4B24
    .word    0xEBFE2AAA          @ 020F4B28
    .word    0xE2866002          @ 020F4B2C
    .word    0xE2855001          @ 020F4B30
    .word    0xE3550003          @ 020F4B34
    .word    0xBAFFFFDF          @ 020F4B38
    .word    0xE59D0004          @ 020F4B3C
    .word    0xE2800001          @ 020F4B40
    .word    0xE58D0004          @ 020F4B44
    .word    0xE3500003          @ 020F4B48
    .word    0xBAFFFFD4          @ 020F4B4C
    .word    0xE3A04008          @ 020F4B50
loc_020F4B54:
    str      r0, [r0]                 @ 020F4B54 0060
    b        loc_020F529A             @ 020F4B56 a0e3
    .word    0xE3A05002          @ 020F4B58
    .word    0xE2443F41          @ 020F4B5C
    .word    0xE24420C4          @ 020F4B60
    .word    0xE3A0100F          @ 020F4B64
    .word    0xE28D0008          @ 020F4B68
    .word    0xE58D6008          @ 020F4B6C
    .word    0xE58D600C          @ 020F4B70
    .word    0xE58D5010          @ 020F4B74
    .word    0xE58D4014          @ 020F4B78
    .word    0xE58D3018          @ 020F4B7C
    .word    0xE58D201C          @ 020F4B80
    .word    0xE58D6020          @ 020F4B84
    .word    0xE58D5024          @ 020F4B88
    .word    0xE58D1028          @ 020F4B8C
    .word    0xEBFE62FA          @ 020F4B90
    .word    0xE58A006C          @ 020F4B94
    .word    0xE28DD074          @ 020F4B98
    .word    0xE8BD8FF0          @ 020F4B9C
    .word    0x00002208          @ 020F4BA0

@ ======================================================================
@ sub_020F4BA4  [arm]  addr=0x020F4BA4 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_0208D7D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4BA4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020F4BA4 f0472de9
    mov      r8, r0                   @ 020F4BA8 0080a0e1
    ldr      r0, [r8, #0x80]          @ 020F4BAC 800098e5
    mvn      r4, #0                   @ 020F4BB0 0040e0e3
    cmp      r0, r4                   @ 020F4BB4 040050e1
    beq      loc_020F4BC4             @ 020F4BB8 0100000a
    bl       obj_destroy              @ 020F4BBC 7840feeb
    str      r4, [r8, #0x80]          @ 020F4BC0 804088e5
loc_020F4BC4:
    ldr      r0, [r8, #0x6c]          @ 020F4BC4 6c0098e5
    cmp      r0, #0                   @ 020F4BC8 000050e3
    beq      loc_020F4BDC             @ 020F4BCC 0200000a
    bl       sub_0208D7D4             @ 020F4BD0 ff62feeb
    mov      r0, #0                   @ 020F4BD4 0000a0e3
    str      r0, [r8, #0x6c]          @ 020F4BD8 6c0088e5
loc_020F4BDC:
    mov      r5, #0                   @ 020F4BDC 0050a0e3
    mov      r4, r5                   @ 020F4BE0 0540a0e1
    mov      sb, #0x18                @ 020F4BE4 1890a0e3
    mvn      sl, #0                   @ 020F4BE8 00a0e0e3

@ ======================================================================
@ sub_020F4BEC  [arm]  addr=0x020F4BEC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4BEC:
    .arm
    mov      r6, r4                   @ 020F4BEC 0460a0e1
    add      r7, r5, r5, lsl #1       @ 020F4BF0 857085e0

@ ======================================================================
@ sub_020F4BF4  [arm]  addr=0x020F4BF4 size=0x38  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_destroy, sub_020F4BF4, sub_020F4BEC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4BF4:
    .arm
    ldr      r0, [r8, #0x60]          @ 020F4BF4 600098e5
    add      r1, r6, r7               @ 020F4BF8 071086e0
    mla      r0, r1, sb, r0           @ 020F4BFC 910920e0
    ldr      r0, [r0, #4]             @ 020F4C00 040090e5
    cmp      r0, sl                   @ 020F4C04 0a0050e1
    beq      loc_020F4C10             @ 020F4C08 0000000a
    bl       obj_destroy              @ 020F4C0C 6440feeb
loc_020F4C10:
    add      r6, r6, #1               @ 020F4C10 016086e2
    cmp      r6, #3                   @ 020F4C14 030056e3
    blt      sub_020F4BF4             @ 020F4C18 f5ffffba
    add      r5, r5, #1               @ 020F4C1C 015085e2
    cmp      r5, #3                   @ 020F4C20 030055e3
    blt      sub_020F4BEC             @ 020F4C24 f0ffffba
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020F4C28 f087bde8

@ ======================================================================
@ sub_020F4C2C  [arm]  addr=0x020F4C2C size=0xA4  category=unknown
@   - Uses multiply instructions
@   - Calls: msg_get_string, sub_0208D950, sub_0208D870, sub_020DFF58, sub_020E0180
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4C2C:
    .arm
    push     {r3, r4, r5, lr}         @ 020F4C2C 38402de9
    mov      r4, r0                   @ 020F4C30 0040a0e1
    ldrsb    r1, [r4, #0x64]          @ 020F4C34 d416d4e1
    ldrsb    r2, [r4, #0x65]          @ 020F4C38 d526d4e1
    mov      r0, #0x18                @ 020F4C3C 1800a0e3
    add      r1, r1, r1, lsl #1       @ 020F4C40 811081e0
    add      r1, r2, r1               @ 020F4C44 011082e0
    mul      r2, r1, r0               @ 020F4C48 910002e0
    ldr      r3, [r4, #0x60]          @ 020F4C4C 603094e5
    ldr      r1, [r3, r2]             @ 020F4C50 021093e7
    add      r2, r3, r2               @ 020F4C54 022083e0
    tst      r1, #2                   @ 020F4C58 020011e3
    ldr      r1, [r2, #8]             @ 020F4C5C 081092e5
    subeq    r1, r0, #0x19            @ 020F4C60 19104002
    cmn      r1, #1                   @ 020F4C64 010071e3
    bne      loc_020F4C88             @ 020F4C68 0600001a
    ldr      r0, [r4, #0x1c]          @ 020F4C6C 1c0094e5
    mov      r1, #0x23                @ 020F4C70 2310a0e3
    bl       msg_get_string           @ 020F4C74 fcc2feeb
    mov      r1, r0                   @ 020F4C78 0010a0e1
    ldr      r0, [r4, #0x6c]          @ 020F4C7C 6c0094e5
    bl       sub_0208D950             @ 020F4C80 3263feeb
    b        loc_020F4C90             @ 020F4C84 010000ea
loc_020F4C88:
    ldr      r0, [r4, #0x6c]          @ 020F4C88 6c0094e5
    bl       sub_0208D870             @ 020F4C8C f762feeb
loc_020F4C90:
    ldr      r1, [r4, #0x68]          @ 020F4C90 681094e5
    ldr      r0, [r4, #0x38]          @ 020F4C94 380094e5
    add      r1, r1, #0x14            @ 020F4C98 141081e2
    bl       sub_020DFF58             @ 020F4C9C adacffeb
    ldr      r0, [r4, #0x38]          @ 020F4CA0 380094e5
    mov      r1, #0                   @ 020F4CA4 0010a0e3
    bl       sub_020E0180             @ 020F4CA8 34adffeb
    mov      r5, r0                   @ 020F4CAC 0050a0e1
    ldr      r0, [r4, #0x38]          @ 020F4CB0 380094e5
    mov      r1, #1                   @ 020F4CB4 0110a0e3
    bl       sub_020E0180             @ 020F4CB8 30adffeb
    lsl      r1, r5, #0xc             @ 020F4CBC 0516a0e1
    lsl      r0, r0, #0xc             @ 020F4CC0 0006a0e1
    str      r1, [r4, #0x78]          @ 020F4CC4 781084e5
    str      r0, [r4, #0x7c]          @ 020F4CC8 7c0084e5
    pop      {r3, r4, r5, pc}         @ 020F4CCC 3880bde8

@ ======================================================================
@ sub_020F4CD0  [arm]  addr=0x020F4CD0 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4CD0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F4CD0 f84f2de9
    mov      r5, #0                   @ 020F4CD4 0050a0e3
    mov      sl, r0                   @ 020F4CD8 00a0a0e1
    mov      fp, r5                   @ 020F4CDC 05b0a0e1

@ ======================================================================
@ sub_020F4CE0  [arm]  addr=0x020F4CE0 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4CE0:
    .arm
    mov      r6, #0                   @ 020F4CE0 0060a0e3
    add      sb, r5, r5, lsl #1       @ 020F4CE4 859085e0
    mvn      r4, #0                   @ 020F4CE8 0040e0e3

@ ======================================================================
@ sub_020F4CEC  [arm]  addr=0x020F4CEC size=0x7C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02084F48, sub_02084F00, sub_020F4CEC, sub_020F4CE0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4CEC:
    .arm
    ldr      r2, [sl, #0x60]          @ 020F4CEC 60209ae5
    add      r1, r6, sb               @ 020F4CF0 091086e0
    mov      r0, #0x18                @ 020F4CF4 1800a0e3
    mla      r8, r1, r0, r2           @ 020F4CF8 912028e0
    ldr      r0, [r8, #4]             @ 020F4CFC 040098e5
    cmp      r0, r4                   @ 020F4D00 040050e1
    beq      loc_020F4D4C             @ 020F4D04 1000000a
    ldrsb    r1, [sl, #0x64]          @ 020F4D08 d416dae1
    cmp      r5, r1                   @ 020F4D0C 010055e1
    ldrsbeq  r1, [sl, #0x65]          @ 020F4D10 d516da01
    cmpeq    r6, r1                   @ 020F4D14 01005601
    moveq    r7, fp                   @ 020F4D18 0b70a001
    ldr      r1, [r8]                 @ 020F4D1C 001098e5
    movne    r7, #5                   @ 020F4D20 0570a013
    tst      r1, #2                   @ 020F4D24 020011e3
    moveq    r7, #5                   @ 020F4D28 0570a003
    tst      r1, #8                   @ 020F4D2C 080011e3
    moveq    r7, #5                   @ 020F4D30 0570a003
    bl       sub_02084F48             @ 020F4D34 8340feeb
    cmp      r7, r0                   @ 020F4D38 000057e1
    beq      loc_020F4D4C             @ 020F4D3C 0200000a
    ldr      r0, [r8, #4]             @ 020F4D40 040098e5
    mov      r1, r7                   @ 020F4D44 0710a0e1
    bl       sub_02084F00             @ 020F4D48 6c40feeb
loc_020F4D4C:
    add      r6, r6, #1               @ 020F4D4C 016086e2
    cmp      r6, #3                   @ 020F4D50 030056e3
    blt      sub_020F4CEC             @ 020F4D54 e4ffffba
    add      r5, r5, #1               @ 020F4D58 015085e2
    cmp      r5, #3                   @ 020F4D5C 030055e3
    blt      sub_020F4CE0             @ 020F4D60 deffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F4D64 f88fbde8

@ ======================================================================
@ sub_020F4D68  [arm]  addr=0x020F4D68 size=0x68  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F2908
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4D68:
    .arm
    push     {r4, lr}                 @ 020F4D68 10402de9
    mov      r4, r0                   @ 020F4D6C 0040a0e1
    bl       sub_020F2908             @ 020F4D70 e4f6ffeb
    cmp      r0, #0                   @ 020F4D74 000050e3
    popeq    {r4, pc}                 @ 020F4D78 1080bd08
    .thumb
loc_020F4D7C:
    lsls     r4, r2, #0x1b            @ 020F4D7C d406
    b        loc_020F512A             @ 020F4D7E d4e1
    .word    0xE1D416D5          @ 020F4D80
    .word    0xE3E03000          @ 020F4D84
    .word    0xE0800080          @ 020F4D88
    .word    0xE0811000          @ 020F4D8C
    .word    0xE3A00018          @ 020F4D90
    .word    0xE0020091          @ 020F4D94
    .word    0xE5941060          @ 020F4D98
    .word    0xE1A00003          @ 020F4D9C
    .word    0xE0912002          @ 020F4DA0
    .word    0x0A000006          @ 020F4DA4
    .word    0xE5921014          @ 020F4DA8
    .word    0xE5920008          @ 020F4DAC
    .word    0xE3510000          @ 020F4DB0
    .word    0xE5921000          @ 020F4DB4
    .word    0x01A00003          @ 020F4DB8
    .word    0xE3110002          @ 020F4DBC
    .word    0x03E00000          @ 020F4DC0
    .word    0xE5921014          @ 020F4DC4
    .word    0xEBFFF6E4          @ 020F4DC8
    .word    0xE8BD8010          @ 020F4DCC

@ ======================================================================
@ sub_020F4DD0  [arm]  addr=0x020F4DD0 size=0x140  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4DD0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020F4DD0 f8402de9
    mov      r4, r3                   @ 020F4DD4 0340a0e1
    ldr      r3, [r4]                 @ 020F4DD8 003094e5
    movs     r6, r1                   @ 020F4DDC 0160b0e1
    orr      r1, r3, #1               @ 020F4DE0 011083e3
    mov      r7, r0                   @ 020F4DE4 0070a0e1
    mov      r5, r2                   @ 020F4DE8 0250a0e1
    str      r1, [r4]                 @ 020F4DEC 001084e5
    bne      loc_020F4E08             @ 020F4DF0 0400001a
    add      r0, r7, r5, lsl #2       @ 020F4DF4 050187e0
    ldrsh    r2, [r0, #0x3c]          @ 020F4DF8 fc23d0e1
    add      r1, r7, #0x3c            @ 020F4DFC 3c1087e2
    add      r0, r7, #0x44            @ 020F4E00 440087e2
    b        loc_020F4E3C             @ 020F4E04 0c0000ea
loc_020F4E08:
    cmp      r6, #1                   @ 020F4E08 010056e3
    bne      loc_020F4E24             @ 020F4E0C 0400001a
    ldr      r1, [r7, #0x24]          @ 020F4E10 241097e5
    mov      r0, #0                   @ 020F4E14 0000a0e3
    str      r1, [r4, #8]             @ 020F4E18 081084e5
    str      r0, [r4, #0x10]          @ 020F4E1C 100084e5
    b        loc_020F4E4C             @ 020F4E20 090000ea
loc_020F4E24:
    cmp      r6, #2                   @ 020F4E24 020056e3
    bne      loc_020F4E50             @ 020F4E28 0800001a
    add      r0, r7, r5, lsl #2       @ 020F4E2C 050187e0
    ldrsh    r2, [r0, #0x48]          @ 020F4E30 f824d0e1
    add      r1, r7, #0x48            @ 020F4E34 481087e2
    add      r0, r7, #0x54            @ 020F4E38 540087e2
loc_020F4E3C:
    add      r1, r1, r5, lsl #2       @ 020F4E3C 051181e0
    add      r0, r0, r5, lsl #1       @ 020F4E40 850080e0
    str      r2, [r4, #8]             @ 020F4E44 082084e5
    str      r1, [r4, #0x10]          @ 020F4E48 101084e5
loc_020F4E4C:
    str      r0, [r4, #0x14]          @ 020F4E4C 140084e5
loc_020F4E50:
    ldr      r0, [r4, #8]             @ 020F4E50 080094e5
    bl       species_get_info         @ 020F4E54 5fdefeeb
    cmp      r0, #0                   @ 020F4E58 000050e3
    ldrne    r0, [r0, #4]             @ 020F4E5C 04009015
    cmpne    r0, #0                   @ 020F4E60 00005013
    ldrshne  r0, [r0]                 @ 020F4E64 f000d011
    strne    r0, [r4, #0xc]           @ 020F4E68 0c008415
    ldr      r0, [r4, #0x10]          @ 020F4E6C 100094e5
    cmp      r0, #0                   @ 020F4E70 000050e3
    beq      loc_020F4E8C             @ 020F4E74 0400000a
    ldrsh    r0, [r0, #2]             @ 020F4E78 f200d0e1
    cmp      r0, #1                   @ 020F4E7C 010050e3
    ldreq    r0, [r4]                 @ 020F4E80 00009405
    orreq    r0, r0, #2               @ 020F4E84 02008003
    streq    r0, [r4]                 @ 020F4E88 00008405
loc_020F4E8C:
    cmp      r6, #1                   @ 020F4E8C 010056e3
    cmpeq    r5, #0                   @ 020F4E90 00005503
    ldreq    r0, [r4]                 @ 020F4E94 00009405
    orreq    r0, r0, #2               @ 020F4E98 02008003
    streq    r0, [r4]                 @ 020F4E9C 00008405
    ldr      r0, [r4, #0x14]          @ 020F4EA0 140094e5
    cmp      r0, #0                   @ 020F4EA4 000050e3
    beq      loc_020F4EC4             @ 020F4EA8 0500000a
    ldrb     r1, [r0]                 @ 020F4EAC 0010d0e5
    ldrb     r0, [r0, #1]             @ 020F4EB0 0100d0e5
    cmp      r1, r0                   @ 020F4EB4 000051e1
    ldreq    r0, [r4]                 @ 020F4EB8 00009405
    orreq    r0, r0, #4               @ 020F4EBC 04008003
    streq    r0, [r4]                 @ 020F4EC0 00008405
loc_020F4EC4:
    ldr      r0, [r4, #0x10]          @ 020F4EC4 100094e5
    cmp      r0, #0                   @ 020F4EC8 000050e3
    beq      loc_020F4EE4             @ 020F4ECC 0400000a
    ldrsh    r0, [r0, #2]             @ 020F4ED0 f200d0e1
    cmp      r0, #1                   @ 020F4ED4 010050e3
    ldreq    r0, [r4]                 @ 020F4ED8 00009405
    orreq    r0, r0, #8               @ 020F4EDC 08008003
    streq    r0, [r4]                 @ 020F4EE0 00008405
loc_020F4EE4:
    ldr      r0, [r7, #0x28]          @ 020F4EE4 280097e5
    tst      r0, #2                   @ 020F4EE8 020010e3
    ldrne    r0, [r4]                 @ 020F4EEC 00009415
    orrne    r0, r0, #0xe             @ 020F4EF0 0e008013
    strne    r0, [r4]                 @ 020F4EF4 00008415
    cmp      r6, #1                   @ 020F4EF8 010056e3
    cmpeq    r5, #0                   @ 020F4EFC 00005503
    ldreq    r0, [r4]                 @ 020F4F00 00009405
    biceq    r0, r0, #8               @ 020F4F04 0800c003
    streq    r0, [r4]                 @ 020F4F08 00008405
    pop      {r3, r4, r5, r6, r7, pc} @ 020F4F0C f880bde8

@ ======================================================================
@ sub_020F4F10  [arm]  addr=0x020F4F10 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F4F10:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020F4F10 f84f2de9
    ldr      r1, [pc, #0x9c]          @ 020F4F14 9c109fe5
    mov      sl, r0                   @ 020F4F18 00a0a0e1
    ldr      r0, [r1]                 @ 020F4F1C 000091e5
    mov      r1, #0xd8                @ 020F4F20 d810a0e3
    mov      r2, #4                   @ 020F4F24 0420a0e3
    bl       heap_alloc               @ 020F4F28 e7cdfceb
    movs     r4, r0                   @ 020F4F2C 0040b0e1
    beq      loc_020F4F38             @ 020F4F30 0000000a
    bl       alloc_count_inc          @ 020F4F34 7714feeb
loc_020F4F38:
    mov      sb, #0                   @ 020F4F38 0090a0e3
    str      r4, [sl, #0x60]          @ 020F4F3C 60408ae5
    mov      r5, sb                   @ 020F4F40 0950a0e1
    mvn      r4, #0                   @ 020F4F44 0040e0e3
    mov      fp, #0x18                @ 020F4F48 18b0a0e3

@ ======================================================================
@ sub_020F4F4C  [arm]  addr=0x020F4F4C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4F4C:
    .arm
    mov      r6, #0                   @ 020F4F4C 0060a0e3
    add      r7, sb, sb, lsl #1       @ 020F4F50 897089e0
    add      r8, sl, sb               @ 020F4F54 09808ae0

@ ======================================================================
@ sub_020F4F58  [arm]  addr=0x020F4F58 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020F4DD0, sub_020F4F58, sub_020F4F4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4F58:
    .arm
    add      r0, r6, r7               @ 020F4F58 070086e0
    mul      r1, r0, fp               @ 020F4F5C 900b01e0
    ldr      r0, [sl, #0x60]          @ 020F4F60 60009ae5
    str      r5, [r0, r1]             @ 020F4F64 015080e7
    add      r3, r0, r1               @ 020F4F68 013080e0
    str      r4, [r3, #4]             @ 020F4F6C 044083e5
    str      r4, [r3, #8]             @ 020F4F70 084083e5
    str      r4, [r3, #0xc]           @ 020F4F74 0c4083e5
    str      r5, [r3, #0x10]          @ 020F4F78 105083e5
    str      r5, [r3, #0x14]          @ 020F4F7C 145083e5
    ldrsb    r0, [r8, #0x5a]          @ 020F4F80 da05d8e1
    cmp      r6, r0                   @ 020F4F84 000056e1
    bge      loc_020F4F9C             @ 020F4F88 030000aa
    mov      r0, sl                   @ 020F4F8C 0a00a0e1
    mov      r1, sb                   @ 020F4F90 0910a0e1
    mov      r2, r6                   @ 020F4F94 0620a0e1
    bl       sub_020F4DD0             @ 020F4F98 8cffffeb
loc_020F4F9C:
    add      r6, r6, #1               @ 020F4F9C 016086e2
    cmp      r6, #3                   @ 020F4FA0 030056e3
loc_020F4FA4:
    blt      sub_020F4F58             @ 020F4FA4 ebffffba
    add      sb, sb, #1               @ 020F4FA8 019089e2
    cmp      sb, #3                   @ 020F4FAC 030059e3
    blt      sub_020F4F4C             @ 020F4FB0 e5ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020F4FB4 f88fbde8
    .word    0x02173614          @ 020F4FB8

@ ======================================================================
@ sub_020F4FBC  [arm]  addr=0x020F4FBC size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4FBC:
    .arm
    push     {r4, lr}                 @ 020F4FBC 10402de9
    ldr      r4, [r0, #0x60]          @ 020F4FC0 604090e5
    cmp      r4, #0                   @ 020F4FC4 000054e3
    beq      loc_020F4FD0             @ 020F4FC8 0000000a
    bl       alloc_count_dec          @ 020F4FCC 5714feeb
loc_020F4FD0:
    ldr      r0, [pc, #0xc]           @ 020F4FD0 0c009fe5
    mov      r1, r4                   @ 020F4FD4 0410a0e1
    ldr      r0, [r0]                 @ 020F4FD8 000090e5
    bl       heap_free                @ 020F4FDC c6cdfceb
    pop      {r4, pc}                 @ 020F4FE0 1080bde8
    .word    0x02173614          @ 020F4FE4

@ ======================================================================
@ sub_020F4FE8  [arm]  addr=0x020F4FE8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F4FE8:
    .arm
    push     {r3, lr}                 @ 020F4FE8 08402de9
    ldr      r0, [pc, #0x14]          @ 020F4FEC 14009fe5
    ldr      r0, [r0]                 @ 020F4FF0 000090e5
    cmp      r0, #0                   @ 020F4FF4 000050e3
    moveq    r0, #0                   @ 020F4FF8 0000a003
    popeq    {r3, pc}                 @ 020F4FFC 0880bd08
    bl       task_find_by_id          @ 020F5000 5510feeb
    pop      {r3, pc}                 @ 020F5004 0880bde8

@ ======================================================================
@ sub_020F5008  [thumb]  addr=0x020F5008 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5008:
    .thumb
    push     {r7, lr}                 @ 020F5008 80b5
    lsls     r3, r4, #8               @ 020F500A 2302

@ ======================================================================
@ thunk_020F500C  [thumb]  addr=0x020F500C size=0x5C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F500C:
    .thumb
    lsrs     r0, r7                   @ 020F500C f840
    push.w   {r4, r6, lr}             @ 020F500E 2de95040
    b        loc_020F4B54             @ 020F5012 9fe5
    .word    0xE1A07000          @ 020F5014
    .word    0xE5940000          @ 020F5018
    .word    0xE1A06001          @ 020F501C
    .word    0xE3500000          @ 020F5020
    .word    0xE1A05002          @ 020F5024
    .word    0x13A00000          @ 020F5028
    .word    0x18BD80F8          @ 020F502C
    .word    0xE59F0034          @ 020F5030
    .word    0xE59F1034          @ 020F5034
    .word    0xE3A02C02          @ 020F5038
    .word    0xEBFE0FFF          @ 020F503C
    .word    0xE590C014          @ 020F5040
    .word    0xE1A01007          @ 020F5044
    .word    0xE1A02006          @ 020F5048
    .word    0xE1A03005          @ 020F504C
    .word    0xE584C000          @ 020F5050
    .word    0xE3A04000          @ 020F5054
    .word    0xE5804020          @ 020F5058
    .word    0xEB0000AA          @ 020F505C
    .word    0xE3A00001          @ 020F5060
    .word    0xE8BD80F8          @ 020F5064

@ ======================================================================
@ sub_020F5068  [thumb]  addr=0x020F5068 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5068:
    .thumb
    push     {r7, lr}                 @ 020F5068 80b5
    lsls     r3, r4, #8               @ 020F506A 2302
    str      r4, [r1, r3]             @ 020F506C cc50
    lsls     r7, r1, #8               @ 020F506E 0f02
    strh     r0, [r7, r3]             @ 020F5070 f852
    lsls     r7, r1, #8               @ 020F5072 0f02

@ ======================================================================
@ sub_020F5074  [thumb]  addr=0x020F5074 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5074:
    .thumb
    ands     r0, r1                   @ 020F5074 0840
    .hword   0xE92D              @ 020F5076
    .word    0xEBFFFFDA          @ 020F5078
    .word    0xE3500000          @ 020F507C
    .word    0x15900020          @ 020F5080
    .word    0x03E00000          @ 020F5084
    .word    0xE8BD8008          @ 020F5088

@ ======================================================================
@ sub_020F508C  [arm]  addr=0x020F508C size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F4FE8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F508C:
    .arm
    push     {r3, lr}                 @ 020F508C 08402de9
    bl       sub_020F4FE8             @ 020F5090 d4ffffeb
    cmp      r0, #0                   @ 020F5094 000050e3
    moveq    r0, #0                   @ 020F5098 0000a003
    ldrne    r1, [r0, #0x1c]          @ 020F509C 1c109015
    orrne    r1, r1, #1               @ 020F50A0 01108113
    strne    r1, [r0, #0x1c]          @ 020F50A4 1c108015
    movne    r0, #1                   @ 020F50A8 0100a013
    pop      {r3, pc}                 @ 020F50AC 0880bde8
    .word    0xE59F0010          @ 020F50B0
    .word    0xE5900000          @ 020F50B4
    .word    0xE3500000          @ 020F50B8
    .word    0x03A00001          @ 020F50BC
    .word    0x13A00000          @ 020F50C0
    .word    0xE12FFF1E          @ 020F50C4

@ ======================================================================
@ sub_020F50C8  [thumb]  addr=0x020F50C8 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F50C8:
    .thumb
    push     {r7, lr}                 @ 020F50C8 80b5
    lsls     r3, r4, #8               @ 020F50CA 2302

@ ======================================================================
@ sub_020F50CC  [thumb]  addr=0x020F50CC size=0x23C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F50CC:
    .thumb
    ands     r0, r6                   @ 020F50CC 3040
    .hword   0xE92D              @ 020F50CE
    .word    0xE24DD024          @ 020F50D0
    .word    0xEBFE1019          @ 020F50D4
    .word    0xE1A04000          @ 020F50D8
    .word    0xE5941024          @ 020F50DC
    .word    0xE3510FFF          @ 020F50E0
    .word    0xCA00000C          @ 020F50E4
    .word    0xAA000055          @ 020F50E8
    .word    0xE3510FFA          @ 020F50EC
    .word    0xCA000004          @ 020F50F0
    .word    0xAA000042          @ 020F50F4
    .word    0xE3510000          @ 020F50F8
    .word    0x0A000013          @ 020F50FC
    .word    0xE28DD024          @ 020F5100
    .word    0xE8BD8030          @ 020F5104
    .word    0xE59F01DC          @ 020F5108
    .word    0xE1510000          @ 020F510C
    .word    0x0A000043          @ 020F5110
    .word    0xE28DD024          @ 020F5114
    .word    0xE8BD8030          @ 020F5118
    .word    0xE59F51CC          @ 020F511C
    .word    0xE1510005          @ 020F5120
    .word    0xCA000004          @ 020F5124
    .hword   0x0058              @ 020F5128
loc_020F512A:
    add      r2, sp, #0               @ 020F512A 00aa
    lsrs     r5, r7, #0x19            @ 020F512C 7d0e
    b        loc_020F57D4             @ 020F512E 51e3
    .word    0x0A000049          @ 020F5130
    .word    0xE28DD024          @ 020F5134
    .word    0xE8BD8030          @ 020F5138
    .word    0xE59F01B0          @ 020F513C
    .word    0xE1510000          @ 020F5140
    .word    0x0A00005F          @ 020F5144
    .word    0xE28DD024          @ 020F5148
    .word    0xE8BD8030          @ 020F514C
    .word    0xE594001C          @ 020F5150
    .word    0xE3100002          @ 020F5154
    .word    0x159F0194          @ 020F5158
    .word    0x128DD024          @ 020F515C
    .word    0x15840024          @ 020F5160
    .word    0x18BD8030          @ 020F5164
    .word    0xE5940030          @ 020F5168
    .word    0xE3A05000          @ 020F516C
    .word    0xE3500000          @ 020F5170
    .word    0x11D020FC          @ 020F5174
    .word    0xE594002C          @ 020F5178
    .word    0xE3A01003          @ 020F517C
    .word    0x03A02000          @ 020F5180
    .word    0xE3500000          @ 020F5184
    .word    0x11D030FC          @ 020F5188
    .word    0xE3A0000C          @ 020F518C
    .word    0xE58D5000          @ 020F5190
    .word    0xE98D0021          @ 020F5194
    .word    0xE58D100C          @ 020F5198
    .word    0x03A03000          @ 020F519C
    .word    0xE1A00005          @ 020F51A0
    .word    0xE58D5010          @ 020F51A4
    .word    0xEB0003CE          @ 020F51A8
    .word    0xE3A02001          @ 020F51AC
    .word    0xE3A0100A          @ 020F51B0
    .word    0xE28D0014          @ 020F51B4
    .word    0xE58D2014          @ 020F51B8
    .word    0xE58D2018          @ 020F51BC
    .word    0xE5CD101C          @ 020F51C0
    .word    0xE5CD101D          @ 020F51C4
    .word    0xE5CD201E          @ 020F51C8
    .word    0xE5CD501F          @ 020F51CC
    .word    0xE1CD22B0          @ 020F51D0
    .word    0xEB000654          @ 020F51D4
    .word    0xE594002C          @ 020F51D8
    .word    0xE3500000          @ 020F51DC
    .word    0x15941030          @ 020F51E0
    .word    0x13510000          @ 020F51E4
    .word    0x0A000001          @ 020F51E8
    .word    0xE1D000FC          @ 020F51EC
    .word    0xEB000682          @ 020F51F0
    .word    0xE3A00FFA          @ 020F51F4
    .word    0xE28DD024          @ 020F51F8
    .word    0xE5840024          @ 020F51FC
    .word    0xE8BD8030          @ 020F5200
    .word    0xEB000626          @ 020F5204
    .word    0xE3500000          @ 020F5208
    .word    0x13A01064          @ 020F520C
    .word    0x159F00D4          @ 020F5210
    .word    0x15841028          @ 020F5214
    .word    0xE28DD024          @ 020F5218
    .word    0x15840024          @ 020F521C
    .word    0xE8BD8030          @ 020F5220
    .word    0xE5940028          @ 020F5224
    .word    0xE2400001          @ 020F5228
    .word    0xE3500000          @ 020F522C
    .word    0xC28DD024          @ 020F5230
    .word    0xE5840028          @ 020F5234
    .word    0xC8BD8030          @ 020F5238
    .word    0xE3A00FFF          @ 020F523C
    .word    0xE5840024          @ 020F5240
    .word    0xE3A00001          @ 020F5244
    .word    0xE5840020          @ 020F5248
    .word    0xE3A00E7D          @ 020F524C
    .word    0xE28DD024          @ 020F5250
    .word    0xE5840024          @ 020F5254
    .word    0xE8BD8030          @ 020F5258
    .word    0xE594001C          @ 020F525C
    .word    0xE3100001          @ 020F5260
    .word    0x028DD024          @ 020F5264
    .word    0x08BD8030          @ 020F5268
    .word    0xE3100002          @ 020F526C
    .word    0x128DD024          @ 020F5270
    .word    0x15845024          @ 020F5274
    .word    0x18BD8030          @ 020F5278
    .word    0xEB000612          @ 020F527C
    .word    0xEB00064E          @ 020F5280
    .word    0xE28DD024          @ 020F5284
    .word    0xE5845024          @ 020F5288
    .word    0xE8BD8030          @ 020F528C
    .word    0xEB000615          @ 020F5290
    .word    0xE3500000          @ 020F5294
    .hword   0xD024              @ 020F5298
loc_020F529A:
    lsls     r5, r1, #0xa             @ 020F529A 8d02
    strh     r0, [r6]                 @ 020F529C 3080
    lsrs     r5, r7, #2               @ 020F529E bd08
    lsls     r7, r1, #0x19            @ 020F52A0 4f06
    add.w    r0, r0, r0               @ 020F52A2 00eb0000
    b        loc_020F594A             @ 020F52A6 50e3
    .word    0x028DD024          @ 020F52A8
    .word    0x08BD8030          @ 020F52AC
    .word    0xE1A00004          @ 020F52B0
    .word    0xEB00004A          @ 020F52B4
    .word    0xE1A00004          @ 020F52B8
    .word    0xEBFE0F95          @ 020F52BC
    .word    0xE28DD024          @ 020F52C0
    .word    0xE8BD8030          @ 020F52C4
    .word    0xE3A00003          @ 020F52C8
    .word    0xEBFE1193          @ 020F52CC
    .word    0xE3500000          @ 020F52D0
    .word    0x13A00001          @ 020F52D4
    .word    0x15840020          @ 020F52D8
    .word    0x13A00E7D          @ 020F52DC
    .word    0x15840024          @ 020F52E0
    .word    0xE28DD024          @ 020F52E4
    .word    0xE8BD8030          @ 020F52E8
    .word    0x000003F2          @ 020F52EC
    .word    0x000007DA          @ 020F52F0
    .word    0x00000BB8          @ 020F52F4
    .word    0xE59F0008          @ 020F52F8
    .word    0xE3A01000          @ 020F52FC
    .word    0xE5801000          @ 020F5300
    .word    0xE12FFF1E          @ 020F5304

@ ======================================================================
@ sub_020F5308  [thumb]  addr=0x020F5308 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5308:
    .thumb
    push     {r7, lr}                 @ 020F5308 80b5
    lsls     r3, r4, #8               @ 020F530A 2302

@ ======================================================================
@ sub_020F530C  [thumb]  addr=0x020F530C size=0xD8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F530C:
    .thumb
    lsrs     r0, r7                   @ 020F530C f840
loc_020F530E:
    .hword   0xE92D              @ 020F530E
    .word    0xE24DD028          @ 020F5310
    .word    0xE1A04000          @ 020F5314
    .word    0xE3A05000          @ 020F5318
    .word    0xE1A00001          @ 020F531C
    .word    0xE1A01002          @ 020F5320
    .word    0xE1A07003          @ 020F5324
    .word    0xE584501C          @ 020F5328
    .word    0xE5845020          @ 020F532C
    .word    0xE5845024          @ 020F5330
    .word    0xEBFEE2DC          @ 020F5334
    .word    0xE1B06000          @ 020F5338
    .word    0x0A000011          @ 020F533C
    .word    0xE59F0098          @ 020F5340
    .word    0xE584602C          @ 020F5344
    .word    0xE5900000          @ 020F5348
    .word    0xE3A01078          @ 020F534C
    .word    0xE3A02004          @ 020F5350
    .word    0xEBFCCCDC          @ 020F5354
    .word    0xE1B05000          @ 020F5358
    .word    0x0A000000          @ 020F535C
    .word    0xEBFE136C          @ 020F5360
    .word    0xE5845030          @ 020F5364
    .word    0xE3A0C007          @ 020F5368
    .word    0xE8B6000F          @ 020F536C
    .word    0xE8A5000F          @ 020F5370
    .word    0xE25CC001          @ 020F5374
    .word    0x1AFFFFFB          @ 020F5378
    .word    0xE8960003          @ 020F537C
    .word    0xE8850003          @ 020F5380
    .word    0xEA000001          @ 020F5384
    .word    0xE584502C          @ 020F5388
    .word    0xE5845030          @ 020F538C
    .word    0xE594002C          @ 020F5390
    .word    0xE3500000          @ 020F5394
    .word    0x0A000001          @ 020F5398
    .word    0xE1A01007          @ 020F539C
    .word    0xEBFEE370          @ 020F53A0
    .word    0xE3A02000          @ 020F53A4
    .word    0xE3A00041          @ 020F53A8
    .word    0xE3A01001          @ 020F53AC
    .word    0xE58D0004          @ 020F53B0
    .word    0xE28DC004          @ 020F53B4
    .word    0xE1A03002          @ 020F53B8
    .word    0xE58D2008          @ 020F53BC
    .word    0xE58D200C          @ 020F53C0
    .word    0xE5CD101D          @ 020F53C4
    .word    0xE3A0001B          @ 020F53C8
    .word    0xE58DC000          @ 020F53CC
    .word    0xEBFE3D75          @ 020F53D0
    .word    0xE5840034          @ 020F53D4
    .word    0xE28DD028          @ 020F53D8
    .word    0xE8BD80F8          @ 020F53DC
    .word    0x02173614          @ 020F53E0

@ ======================================================================
@ sub_020F53E4  [arm]  addr=0x020F53E4 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, alloc_count_dec, heap_free
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F53E4:
    .arm
    push     {r3, r4, r5, lr}         @ 020F53E4 38402de9
    mov      r5, r0                   @ 020F53E8 0050a0e1
    ldr      r0, [r5, #0x34]          @ 020F53EC 340095e5
    mvn      r4, #0                   @ 020F53F0 0040e0e3
    cmp      r0, r4                   @ 020F53F4 040050e1
    beq      loc_020F5404             @ 020F53F8 0100000a
    bl       obj_destroy              @ 020F53FC 683efeeb
    str      r4, [r5, #0x34]          @ 020F5400 344085e5
loc_020F5404:
    ldr      r4, [r5, #0x30]          @ 020F5404 304095e5
    cmp      r4, #0                   @ 020F5408 000054e3
    popeq    {r3, r4, r5, pc}         @ 020F540C 3880bd08
    beq      loc_020F5418             @ 020F5410 0000000a
    bl       alloc_count_dec          @ 020F5414 4513feeb
loc_020F5418:
    ldr      r0, [pc, #0x14]          @ 020F5418 14009fe5
    mov      r1, r4                   @ 020F541C 0410a0e1
    ldr      r0, [r0]                 @ 020F5420 000090e5
    bl       heap_free                @ 020F5424 b4ccfceb
    mov      r0, #0                   @ 020F5428 0000a0e3
    str      r0, [r5, #0x30]          @ 020F542C 300085e5
    pop      {r3, r4, r5, pc}         @ 020F5430 3880bde8
    .word    0x02173614          @ 020F5434

@ ======================================================================
@ sub_020F5438  [arm]  addr=0x020F5438 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F5438:
    .arm
    push     {r3, lr}                 @ 020F5438 08402de9
    ldr      r0, [pc, #0x14]          @ 020F543C 14009fe5
    ldr      r0, [r0]                 @ 020F5440 000090e5
    cmp      r0, #0                   @ 020F5444 000050e3
    moveq    r0, #0                   @ 020F5448 0000a003
    popeq    {r3, pc}                 @ 020F544C 0880bd08
    bl       task_find_by_id          @ 020F5450 410ffeeb
    pop      {r3, pc}                 @ 020F5454 0880bde8

@ ======================================================================
@ sub_020F5458  [thumb]  addr=0x020F5458 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5458:
    .thumb
    push     {r2, r7, lr}             @ 020F5458 84b5
    lsls     r3, r4, #8               @ 020F545A 2302

@ ======================================================================
@ thunk_020F545C  [thumb]  addr=0x020F545C size=0x4C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F545C:
    .thumb
    eors     r0, r6                   @ 020F545C 7040
    push.w   {r6, lr}                 @ 020F545E 2de94040
    b        loc_020F4FA4             @ 020F5462 9fe5
    .word    0xE1A06000          @ 020F5464
    .word    0xE5940000          @ 020F5468
    .word    0xE1A05001          @ 020F546C
    .word    0xE3500000          @ 020F5470
    .word    0x13A00000          @ 020F5474
    .word    0x18BD8070          @ 020F5478
    .word    0xE59F0028          @ 020F547C
    .word    0xE59F1028          @ 020F5480
    .word    0xE3A02C02          @ 020F5484
    .word    0xEBFE0EEC          @ 020F5488
    .word    0xE5903014          @ 020F548C
    .word    0xE1A01006          @ 020F5490
    .word    0xE1A02005          @ 020F5494
    .word    0xE5843000          @ 020F5498
    .word    0xEB00008C          @ 020F549C
    .word    0xE3A00001          @ 020F54A0
    .word    0xE8BD8070          @ 020F54A4

@ ======================================================================
@ sub_020F54A8  [thumb]  addr=0x020F54A8 size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F54A8:
    .thumb
    push     {r2, r7, lr}             @ 020F54A8 84b5
    lsls     r3, r4, #8               @ 020F54AA 2302
    strb     r0, [r1, r4]             @ 020F54AC 0855
    lsls     r7, r1, #8               @ 020F54AE 0f02
    ldrsb    r0, [r0, r3]             @ 020F54B0 c056
    lsls     r7, r1, #8               @ 020F54B2 0f02

@ ======================================================================
@ sub_020F54B4  [thumb]  addr=0x020F54B4 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F54B4:
    .thumb
    ands     r0, r1                   @ 020F54B4 0840
    .hword   0xE92D              @ 020F54B6
    .word    0xEBFFFFDE          @ 020F54B8
    .word    0xE3500000          @ 020F54BC
    .word    0x15900020          @ 020F54C0
    .word    0x03E00000          @ 020F54C4
    .word    0xE8BD8008          @ 020F54C8

@ ======================================================================
@ sub_020F54CC  [arm]  addr=0x020F54CC size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020F5438
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F54CC:
    .arm
    push     {r3, lr}                 @ 020F54CC 08402de9
    bl       sub_020F5438             @ 020F54D0 d8ffffeb
    cmp      r0, #0                   @ 020F54D4 000050e3
    moveq    r0, #0                   @ 020F54D8 0000a003
    movne    r1, #1                   @ 020F54DC 0110a013
    strne    r1, [r0, #0x1c]          @ 020F54E0 1c108015
    movne    r0, r1                   @ 020F54E4 0100a011
    pop      {r3, pc}                 @ 020F54E8 0880bde8
    .word    0xE59F0010          @ 020F54EC
    .word    0xE5900000          @ 020F54F0
    .word    0xE3500000          @ 020F54F4
    .word    0x03A00001          @ 020F54F8
    .word    0x13A00000          @ 020F54FC
    .word    0xE12FFF1E          @ 020F5500

@ ======================================================================
@ sub_020F5504  [thumb]  addr=0x020F5504 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5504:
    .thumb
    push     {r2, r7, lr}             @ 020F5504 84b5
    lsls     r3, r4, #8               @ 020F5506 2302

@ ======================================================================
@ sub_020F5508  [thumb]  addr=0x020F5508 size=0x1C8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F5508:
    .thumb
    lsrs     r0, r7                   @ 020F5508 f840
    .hword   0xE92D              @ 020F550A
    .word    0xE24DD0D0          @ 020F550C
    .word    0xEBFE0F0A          @ 020F5510
    .word    0xE1A05000          @ 020F5514
    .word    0xE5951024          @ 020F5518
    .word    0xE351000A          @ 020F551C
    .word    0xCA000004          @ 020F5520
    .word    0xAA00003F          @ 020F5524
    .word    0xE3510000          @ 020F5528
    .word    0x0A00000B          @ 020F552C
    .word    0xE28DD0D0          @ 020F5530
    .word    0xE8BD80F8          @ 020F5534
    .word    0xE3510FFA          @ 020F5538
    .word    0xCA000002          @ 020F553C
    .word    0x0A00004A          @ 020F5540
    .word    0xE28DD0D0          @ 020F5544
    .word    0xE8BD80F8          @ 020F5548
    .word    0xE59F0168          @ 020F554C
    .word    0xE1510000          @ 020F5550
    .word    0x0A00004E          @ 020F5554
    .word    0xE28DD0D0          @ 020F5558
    .word    0xE8BD80F8          @ 020F555C
    .word    0xE5950050          @ 020F5560
    .word    0xE5900004          @ 020F5564
    .word    0xE1D000FE          @ 020F5568
    .word    0xEB0043C0          @ 020F556C
    .word    0xE3A07001          @ 020F5570
    .word    0xE3A04000          @ 020F5574
    .word    0xE3A03008          @ 020F5578
    .word    0xE3A0E00B          @ 020F557C
    .word    0xE3A0C00D          @ 020F5580
    .word    0xE1A01000          @ 020F5584
    .word    0xE3A0601C          @ 020F5588
    .word    0xE58D306C          @ 020F558C
    .word    0xE28D2078          @ 020F5590
    .word    0xE1A00004          @ 020F5594
    .word    0xE1A03006          @ 020F5598
    .word    0xE58DE070          @ 020F559C
    .word    0xE58D4060          @ 020F55A0
    .word    0xE58D7064          @ 020F55A4
    .word    0xE58D7068          @ 020F55A8
    .word    0xE58DC074          @ 020F55AC
    .word    0xEBFFD16F          @ 020F55B0
    .word    0xE595104C          @ 020F55B4
    .word    0xE28D2094          @ 020F55B8
    .word    0xE1A00004          @ 020F55BC
    .word    0xE281100E          @ 020F55C0
    .word    0xE1A03006          @ 020F55C4
    .word    0xEBFFD169          @ 020F55C8
    .word    0xE595104C          @ 020F55CC
    .word    0xE1A00004          @ 020F55D0
    .word    0xE1A03006          @ 020F55D4
    .word    0xE28D20B0          @ 020F55D8
    .word    0xE281100E          @ 020F55DC
    .word    0xEBFFD163          @ 020F55E0
    .word    0xE2850030          @ 020F55E4
    .word    0xE24D6010          @ 020F55E8
    .word    0xE58D00CC          @ 020F55EC
    .word    0xE28DE060          @ 020F55F0
    .word    0xE1A0C006          @ 020F55F4
    .word    0xE3A04007          @ 020F55F8
    .word    0xE8BE000F          @ 020F55FC
    .word    0xE8AC000F          @ 020F5600
    .word    0xE2544001          @ 020F5604
    .word    0x1AFFFFFB          @ 020F5608
    .word    0xE896000F          @ 020F560C
    .word    0xEBFF0661          @ 020F5610
    .word    0xEBFF0652          @ 020F5614
    .word    0xE3A0000A          @ 020F5618
    .word    0xE28DD0D0          @ 020F561C
    .word    0xE5850024          @ 020F5620
    .word    0xE8BD80F8          @ 020F5624
    .word    0xEBFF0695          @ 020F5628
    .word    0xE3500000          @ 020F562C
    .word    0x028DD0D0          @ 020F5630
    .word    0x08BD80F8          @ 020F5634
    .word    0xE595004C          @ 020F5638
    .word    0xE2851030          @ 020F563C
    .word    0xE280200E          @ 020F5640
    .word    0xE3A00000          @ 020F5644
    .word    0xE3A03012          @ 020F5648
    .word    0xEBFFD148          @ 020F564C
    .word    0xE595004C          @ 020F5650
    .word    0xEBFFDE8E          @ 020F5654
    .word    0xE3A00001          @ 020F5658
    .word    0xE5850020          @ 020F565C
    .word    0xE3A00FFA          @ 020F5660
    .word    0xE28DD0D0          @ 020F5664
    .word    0xE5850024          @ 020F5668
    .word    0xE8BD80F8          @ 020F566C
    .word    0xE595001C          @ 020F5670
    .word    0xE3500000          @ 020F5674
    .word    0x028DD0D0          @ 020F5678
    .word    0x08BD80F8          @ 020F567C
    .word    0xEBFFDE62          @ 020F5680
    .word    0xE59F0030          @ 020F5684
    .word    0xE28DD0D0          @ 020F5688
    .word    0xE5850024          @ 020F568C
    .word    0xE8BD80F8          @ 020F5690
    .word    0xEBFFDE66          @ 020F5694
    .word    0xE3500000          @ 020F5698
    .word    0x028DD0D0          @ 020F569C
    .word    0x08BD80F8          @ 020F56A0
    .word    0xE1A00005          @ 020F56A4
    .word    0xEB00003C          @ 020F56A8
    .word    0xE1A00005          @ 020F56AC
    .word    0xEBFE0E98          @ 020F56B0
    .word    0xE28DD0D0          @ 020F56B4
    .word    0xE8BD80F8          @ 020F56B8
    .word    0x000003F2          @ 020F56BC
    .word    0xE59F0008          @ 020F56C0
    .word    0xE3A01000          @ 020F56C4
    .word    0xE5801000          @ 020F56C8
    .word    0xE12FFF1E          @ 020F56CC

@ ======================================================================
@ sub_020F56D0  [thumb]  addr=0x020F56D0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F56D0:
    .thumb
    push     {r2, r7, lr}             @ 020F56D0 84b5
    lsls     r3, r4, #8               @ 020F56D2 2302

@ ======================================================================
@ thunk_020F56D4  [thumb]  addr=0x020F56D4 size=0xCC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020F56D4:
    .thumb
    lsrs     r0, r7                   @ 020F56D4 f840
    .hword   0xE92D              @ 020F56D6
    .word    0xE24DD040          @ 020F56D8
    .word    0xE1A04000          @ 020F56DC
    .word    0xE3A07000          @ 020F56E0
loc_020F56E4:
    movs     r1, r0                   @ 020F56E4 0100
    b        loc_020F5A2A             @ 020F56E6 a0e1
    .word    0xE5841028          @ 020F56E8
    .word    0xE1A01002          @ 020F56EC
    .word    0xE584701C          @ 020F56F0
    .word    0xE5847020          @ 020F56F4
    .word    0xE5847024          @ 020F56F8
    .word    0xE584202C          @ 020F56FC
    .word    0xEBFEE1E9          @ 020F5700
    .word    0xE584004C          @ 020F5704
    .word    0xE1D000FC          @ 020F5708
    .word    0xEBFEDC31          @ 020F570C
    .word    0xE5840050          @ 020F5710
    .word    0xE3A00061          @ 020F5714
    .word    0xE58D001C          @ 020F5718
    .word    0xE3A00014          @ 020F571C
    .word    0xE3A06003          @ 020F5720
    .word    0xE5CD0034          @ 020F5724
    .word    0xE58D7020          @ 020F5728
    .word    0xE58D7024          @ 020F572C
    .word    0xE5CD6035          @ 020F5730
    .word    0xE28D101C          @ 020F5734
    .word    0xE3A05001          @ 020F5738
    .word    0xE58D1000          @ 020F573C
    .word    0xE3A0001B          @ 020F5740
    .word    0xE1A01005          @ 020F5744
    .word    0xE1A02007          @ 020F5748
    .word    0xE1A03007          @ 020F574C
    .word    0xEBFE3C95          @ 020F5750
    .word    0xE5840054          @ 020F5754
    .word    0xE3A0000A          @ 020F5758
    .word    0xE5CD0014          @ 020F575C
    .word    0xE5CD0019          @ 020F5760
    .word    0xE3A00080          @ 020F5764
    .word    0xE58D000C          @ 020F5768
    .word    0xE3A00098          @ 020F576C
    .word    0xE58D0010          @ 020F5770
    .word    0xE58D5004          @ 020F5774
    .word    0xE5CD7015          @ 020F5778
    .word    0xE5CD7018          @ 020F577C
    .word    0xE5CD6016          @ 020F5780
    .word    0xE5CD6017          @ 020F5784
    .word    0xE28D0004          @ 020F5788
    .word    0xEBFFDE06          @ 020F578C
    .word    0xE594004C          @ 020F5790
    .word    0xEBFFDE3E          @ 020F5794
    .word    0xE28DD040          @ 020F5798
    .word    0xE8BD80F8          @ 020F579C

@ ======================================================================
@ sub_020F57A0  [arm]  addr=0x020F57A0 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F57A0:
    .arm
    push     {r3, r4, r5, lr}         @ 020F57A0 38402de9
    mov      r5, r0                   @ 020F57A4 0050a0e1
    ldr      r0, [r5, #0x54]          @ 020F57A8 540095e5
    mvn      r4, #0                   @ 020F57AC 0040e0e3
    cmp      r0, r4                   @ 020F57B0 040050e1
    popeq    {r3, r4, r5, pc}         @ 020F57B4 3880bd08
    bl       obj_destroy              @ 020F57B8 793dfeeb
    str      r4, [r5, #0x54]          @ 020F57BC 544085e5
    pop      {r3, r4, r5, pc}         @ 020F57C0 3880bde8

@ ======================================================================
@ sub_020F57C4  [arm]  addr=0x020F57C4 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020F57C4:
    .arm
    push     {r3, lr}                 @ 020F57C4 08402de9
    ldr      r0, [pc, #0x14]          @ 020F57C8 14009fe5
    ldr      r0, [r0]                 @ 020F57CC 000090e5
    cmp      r0, #0                   @ 020F57D0 000050e3
    .thumb
loc_020F57D4:
    movs     r0, r0                   @ 020F57D4 0000
    lsls     r0, r4, #0xe             @ 020F57D6 a003
    strh     r0, [r1]                 @ 020F57D8 0880
    lsrs     r5, r7, #2               @ 020F57DA bd08
    lsrs     r6, r3, #0x19            @ 020F57DC 5e0e
    .hword   0xEBFE              @ 020F57DE
    .word    0xE8BD8008          @ 020F57E0

@ ======================================================================
@ sub_020F57E4  [thumb]  addr=0x020F57E4 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020F57E4:
    .thumb
    push     {r3, r7, lr}             @ 020F57E4 88b5
    lsls     r3, r4, #8               @ 020F57E6 2302

@ ======================================================================
@ thunk_020F57E8  [thumb]  addr=0x020F57E8 size=0x54  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020F57E8:
    .thumb
    asrs     r4, r4, #0x20            @ 020F57E8 2410
    b        loc_020F530E             @ 020F57EA 90e5
    .word    0xE3A00000          @ 020F57EC
    .word    0xE3110001          @ 020F57F0
    .word    0x13800001          @ 020F57F4
    .word    0xE3110002          @ 020F57F8
    .word    0x13800002          @ 020F57FC
    .word    0xE3110004          @ 020F5800
    .word    0x13800004          @ 020F5804
    .word    0xE3110008          @ 020F5808
    .word    0x13800008          @ 020F580C
    .word    0xE3110010          @ 020F5810
    .word    0x13800010          @ 020F5814
    .word    0xE12FFF1E          @ 020F5818
    .word    0xE3A02000          @ 020F581C
    .word    0xE5802000          @ 020F5820
    .word    0xE5802004          @ 020F5824
    .word    0xE1C020B8          @ 020F5828
    .word    0xE1C020BA          @ 020F582C
    .word    0xE1C020BC          @ 020F5830
    .word    0xE1C020BE          @ 020F5834
    .word    0xE12FFF1E          @ 020F5838

