@ FILE 083_unknown_020EDC58.s  addr=0x020EDC58-0x020EF3D4  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020EDC58  [arm]  addr=0x020EDC58 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, msg_free_slot
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDC58:
    .arm
    push     {r3, lr}                 @ 020EDC58 08402de9
    bl       task_get_current         @ 020EDC5C 372dfeeb
    ldr      r0, [r0, #0x24]          @ 020EDC60 240090e5
    bl       msg_free_slot            @ 020EDC64 ebdefeeb
    ldr      r0, [pc, #8]             @ 020EDC68 08009fe5
    mov      r1, #0                   @ 020EDC6C 0010a0e3
    str      r1, [r0]                 @ 020EDC70 001080e5
    pop      {r3, pc}                 @ 020EDC74 0880bde8

@ ======================================================================
@ sub_020EDC78  [thumb]  addr=0x020EDC78 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDC78:
    .thumb
    push     {r2, r3, r6, lr}         @ 020EDC78 4cb5
    lsls     r3, r4, #8               @ 020EDC7A 2302

@ ======================================================================
@ sub_020EDC7C  [thumb]  addr=0x020EDC7C size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDC7C:
    .thumb
    ands     r0, r1                   @ 020EDC7C 0840
    .hword   0xE92D              @ 020EDC7E
    .word    0xEBFFFDC7          @ 020EDC80
    .word    0xE3500000          @ 020EDC84
    .word    0x03A00000          @ 020EDC88
    .word    0x08BD8008          @ 020EDC8C
    .word    0xE5900038          @ 020EDC90
    .word    0xE350000F          @ 020EDC94
    .word    0x03A00001          @ 020EDC98
    .word    0x13A00000          @ 020EDC9C
    .word    0xE8BD8008          @ 020EDCA0

@ ======================================================================
@ sub_020EDCA4  [arm]  addr=0x020EDCA4 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020ED3A4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDCA4:
    .arm
    push     {r3, lr}                 @ 020EDCA4 08402de9
    bl       sub_020ED3A4             @ 020EDCA8 bdfdffeb
    cmp      r0, #0                   @ 020EDCAC 000050e3
    moveq    r0, #1                   @ 020EDCB0 0100a003
    movne    r1, #1                   @ 020EDCB4 0110a013
    strne    r1, [r0, #0x3c]          @ 020EDCB8 3c108015
    movne    r0, r1                   @ 020EDCBC 0100a011
    pop      {r3, pc}                 @ 020EDCC0 0880bde8
    .word    0xE59F0010          @ 020EDCC4
    .word    0xE5900000          @ 020EDCC8
    .word    0xE3500000          @ 020EDCCC
    .word    0x03A00001          @ 020EDCD0
    .word    0x13A00000          @ 020EDCD4
    .word    0xE12FFF1E          @ 020EDCD8

@ ======================================================================
@ sub_020EDCDC  [thumb]  addr=0x020EDCDC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDCDC:
    .thumb
    push     {r2, r3, r6, lr}         @ 020EDCDC 4cb5
    lsls     r3, r4, #8               @ 020EDCDE 2302

@ ======================================================================
@ thunk_020EDCE0  [thumb]  addr=0x020EDCE0 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EDCE0:
    .thumb
    ands     r0, r1                   @ 020EDCE0 0840
    push.w   {r2, r4}                 @ 020EDCE2 2de91400
    b        loc_020ED828             @ 020EDCE6 9fe5
    .word    0xE5900000          @ 020EDCE8
    .word    0xE3500000          @ 020EDCEC
    .word    0x03A00000          @ 020EDCF0

@ ======================================================================
@ sub_020EDCF4  [thumb]  addr=0x020EDCF4 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EDCF4:
    .thumb
    strh     r0, [r1]                 @ 020EDCF4 0880
    lsrs     r5, r7, #2               @ 020EDCF6 bd08
    cmp      r5, #0x17                @ 020EDCF8 172d
    .hword   0xEBFE              @ 020EDCFA
    .word    0xE8BD8008          @ 020EDCFC

@ ======================================================================
@ sub_020EDD00  [thumb]  addr=0x020EDD00 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDD00:
    .thumb
    push     {r4, r6, lr}             @ 020EDD00 50b5
    lsls     r3, r4, #8               @ 020EDD02 2302

@ ======================================================================
@ thunk_020EDD04  [thumb]  addr=0x020EDD04 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EDD04:
    .thumb
    eors     r0, r6                   @ 020EDD04 7040
    push.w   {r2, r3, r4, r5, lr}     @ 020EDD06 2de93c40
    b        loc_020ED84C             @ 020EDD0A 9fe5
    .word    0xE1A06000          @ 020EDD0C
    .word    0xE5940000          @ 020EDD10
    .word    0xE1A05001          @ 020EDD14

@ ======================================================================
@ thunk_020EDD18  [thumb]  addr=0x020EDD18 size=0x34  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EDD18:
    .thumb
    movs     r0, r0                   @ 020EDD18 0000
    b        loc_020EE3BE             @ 020EDD1A 50e3
    .word    0x13A00000          @ 020EDD1C
    .word    0x18BD8070          @ 020EDD20
    .word    0xE59F0024          @ 020EDD24
    .word    0xE59F1024          @ 020EDD28
    .word    0xE3A02C02          @ 020EDD2C
    .word    0xEBFE2CC2          @ 020EDD30
    .word    0xE5903014          @ 020EDD34
    .word    0xE1A01006          @ 020EDD38
    .word    0xE1A02005          @ 020EDD3C
    .word    0xE5843000          @ 020EDD40
    .word    0xEB00002A          @ 020EDD44
    .word    0xE8BD8070          @ 020EDD48

@ ======================================================================
@ sub_020EDD4C  [thumb]  addr=0x020EDD4C size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EDCF4, thunk_020EDD18
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDD4C:
    .thumb
    push     {r4, r6, lr}             @ 020EDD4C 50b5
    lsls     r3, r4, #8               @ 020EDD4E 2302
    ble      sub_020EDCF4             @ 020EDD50 d0dd
    lsls     r6, r1, #8               @ 020EDD52 0e02
    ble      thunk_020EDD18           @ 020EDD54 e0dd
    lsls     r6, r1, #8               @ 020EDD56 0e02

@ ======================================================================
@ thunk_020EDD58  [thumb]  addr=0x020EDD58 size=0x3C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EDD58:
    .thumb
    ands     r0, r2                   @ 020EDD58 1040
    stmdb    sp!, {lr}                @ 020EDD5A 2de90040
    b        loc_020EE0A2             @ 020EDD5E a0e1
    .word    0xEBFFFFDE          @ 020EDD60
    .word    0xE3500000          @ 020EDD64
    .word    0x03A00000          @ 020EDD68
    .word    0x08BD8010          @ 020EDD6C
    .word    0xE3540000          @ 020EDD70
    .word    0xBA000001          @ 020EDD74
    .word    0xE3540002          @ 020EDD78
    .word    0xDA000001          @ 020EDD7C
    .word    0xE3A00000          @ 020EDD80
    .word    0xE8BD8010          @ 020EDD84
    .word    0xE5804034          @ 020EDD88
    .word    0xE3A00001          @ 020EDD8C
    .word    0xE8BD8010          @ 020EDD90

@ ======================================================================
@ sub_020EDD94  [arm]  addr=0x020EDD94 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020EDCE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDD94:
    .arm
    push     {r3, lr}                 @ 020EDD94 08402de9
    bl       thunk_020EDCE0           @ 020EDD98 d0ffffeb
    cmp      r0, #0                   @ 020EDD9C 000050e3
    moveq    r0, #0                   @ 020EDDA0 0000a003
    movne    r1, #1                   @ 020EDDA4 0110a013
    strne    r1, [r0, #0x2c]          @ 020EDDA8 2c108015
    movne    r0, r1                   @ 020EDDAC 0100a011
    pop      {r3, pc}                 @ 020EDDB0 0880bde8
    .word    0xE59F0010          @ 020EDDB4
    .word    0xE5900000          @ 020EDDB8
    .word    0xE3500000          @ 020EDDBC
    .word    0x03A00001          @ 020EDDC0
    .word    0x13A00000          @ 020EDDC4
    .word    0xE12FFF1E          @ 020EDDC8

@ ======================================================================
@ sub_020EDDCC  [thumb]  addr=0x020EDDCC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDDCC:
    .thumb
    push     {r4, r6, lr}             @ 020EDDCC 50b5
    lsls     r3, r4, #8               @ 020EDDCE 2302

@ ======================================================================
@ sub_020EDDD0  [thumb]  addr=0x020EDDD0 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDDD0:
    .thumb
    ands     r0, r1                   @ 020EDDD0 0840
    .hword   0xE92D              @ 020EDDD2
    .word    0xEBFE2CD9          @ 020EDDD4
    .word    0xEB000059          @ 020EDDD8
    .word    0xE8BD8008          @ 020EDDDC
    .word    0xE59F0008          @ 020EDDE0
    .word    0xE3A01000          @ 020EDDE4
    .word    0xE5801000          @ 020EDDE8
    .word    0xE12FFF1E          @ 020EDDEC

@ ======================================================================
@ sub_020EDDF0  [thumb]  addr=0x020EDDF0 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDDF0:
    .thumb
    push     {r4, r6, lr}             @ 020EDDF0 50b5
    lsls     r3, r4, #8               @ 020EDDF2 2302

@ ======================================================================
@ thunk_020EDDF4  [thumb]  addr=0x020EDDF4 size=0x150  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EDDF4:
    .thumb
    ldr      r7, [pc, #0x3e0]         @ 020EDDF4 f84f
    .hword   0xE92D              @ 020EDDF6
    .word    0xE24DD038          @ 020EDDF8
    .word    0xE1A0A000          @ 020EDDFC
    .word    0xE28A401C          @ 020EDE00
    .word    0xE1A06002          @ 020EDE04
    .word    0xE891000F          @ 020EDE08
    .word    0xE884000F          @ 020EDE0C
    .word    0xE3A09000          @ 020EDE10
    .word    0xE2490001          @ 020EDE14
    .word    0xE59F1120          @ 020EDE18
    .word    0xE58A902C          @ 020EDE1C
    .word    0xE58A0034          @ 020EDE20
    .word    0xE3A05033          @ 020EDE24
    .word    0xE58A9038          @ 020EDE28
    .word    0xE58A6030          @ 020EDE2C
    .word    0xE1D130B0          @ 020EDE30
    .word    0xE1D120B2          @ 020EDE34
    .word    0xE1A00005          @ 020EDE38
    .word    0xE1CD30BC          @ 020EDE3C
    .word    0xE1CD20BE          @ 020EDE40
    .word    0xE1D120B4          @ 020EDE44
    .word    0xE1D110B6          @ 020EDE48
loc_020EDE4C:
    ands     r4, r1                   @ 020EDE4C 0c40
    b        sub_020EE36C             @ 020EDE4E 8de2
    .word    0xE1CD21B0          @ 020EDE50
    .word    0xE1CD11B2          @ 020EDE54
    .word    0xEBFE68B6          @ 020EDE58
    .word    0xE5DA1029          @ 020EDE5C
    .word    0xE28A0024          @ 020EDE60
    .word    0xE1A02005          @ 020EDE64
    .word    0xE88D0012          @ 020EDE68
    .word    0xE58D0008          @ 020EDE6C
    .word    0xE59A001C          @ 020EDE70
    .word    0xE59A1020          @ 020EDE74
    .word    0xE1A03009          @ 020EDE78
    .word    0xEBFE66F1          @ 020EDE7C
    .word    0xE1A00005          @ 020EDE80
    .word    0xEBFE68DC          @ 020EDE84
    .word    0xE3A00065          @ 020EDE88
    .word    0xE5CD902C          @ 020EDE8C
    .word    0xE5CD902D          @ 020EDE90
    .word    0xE58D0014          @ 020EDE94
    .word    0xE1A07009          @ 020EDE98
    .word    0xE3A0800B          @ 020EDE9C
    .word    0xE3A0B001          @ 020EDEA0
    .word    0xE1A06009          @ 020EDEA4
    .word    0xE28D5014          @ 020EDEA8
    .word    0xE3A04014          @ 020EDEAC
    .word    0xE1DA02F4          @ 020EDEB0
    .word    0xE3590003          @ 020EDEB4
    .word    0xE1A01006          @ 020EDEB8
    .word    0xE1A00180          @ 020EDEBC
    .word    0xE2800028          @ 020EDEC0
    .word    0xE0200499          @ 020EDEC4
    .word    0xE58D0018          @ 020EDEC8
    .word    0xE1DA02F6          @ 020EDECC
    .word    0xE3A03000          @ 020EDED0
    .word    0xE1A00180          @ 020EDED4
    .word    0xE2800012          @ 020EDED8
    .word    0xE58D001C          @ 020EDEDC
    .word    0x01A00008          @ 020EDEE0
    .word    0x11A00007          @ 020EDEE4
    .word    0xE58D0024          @ 020EDEE8
    .word    0xE59A001C          @ 020EDEEC
    .word    0xE3500000          @ 020EDEF0
    .word    0xE58D5000          @ 020EDEF4
    .word    0xE5DA2028          @ 020EDEF8
    .word    0x11A0100B          @ 020EDEFC
    .word    0xE3A00079          @ 020EDF00
    .word    0xEBFE5AA8          @ 020EDF04
    .word    0xE08A1109          @ 020EDF08
    .word    0xE2899001          @ 020EDF0C
    .word    0xE5810044          @ 020EDF10
    .word    0xE3590004          @ 020EDF14
    .word    0xBAFFFFE4          @ 020EDF18
    .word    0xE59A2030          @ 020EDF1C
    .word    0xE3E01000          @ 020EDF20
    .word    0xE1A0000A          @ 020EDF24
    .word    0xE58A203C          @ 020EDF28
    .word    0xE58A1040          @ 020EDF2C
    .word    0xEB00005C          @ 020EDF30
    .word    0xE3A00001          @ 020EDF34
    .word    0xE28DD038          @ 020EDF38
    .word    0xE8BD8FF8          @ 020EDF3C
    .word    0x02144A2C          @ 020EDF40

@ ======================================================================
@ sub_020EDF44  [arm]  addr=0x020EDF44 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE020, sub_02079118, sub_020EDFD8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EDF44:
    .arm
    push     {r4, lr}                 @ 020EDF44 10402de9
    mov      r4, r0                   @ 020EDF48 0040a0e1
    ldr      r1, [r4, #0x2c]          @ 020EDF4C 2c1094e5
    cmp      r1, #0                   @ 020EDF50 000051e3
    beq      loc_020EDF6C             @ 020EDF54 0400000a
    bl       sub_020EE020             @ 020EDF58 300000eb
    mov      r0, r4                   @ 020EDF5C 0400a0e1
    bl       sub_02079118             @ 020EDF60 6c2cfeeb
    mov      r0, #1                   @ 020EDF64 0100a0e3
    pop      {r4, pc}                 @ 020EDF68 1080bde8
loc_020EDF6C:
    ldr      r0, [r4, #0x34]          @ 020EDF6C 340094e5
    cmp      r0, #0                   @ 020EDF70 000050e3
    blt      sub_020EDFD8             @ 020EDF74 170000ba
    cmp      r0, #2                   @ 020EDF78 020050e3
    bgt      sub_020EDFD8             @ 020EDF7C 150000ca
    cmp      r0, #0                   @ 020EDF80 000050e3
    bne      loc_020EDF98             @ 020EDF84 0300001a
    ldr      r0, [r4, #0x38]          @ 020EDF88 380094e5
    cmp      r0, #0                   @ 020EDF8C 000050e3
    ldrne    r0, [r4, #0x30]          @ 020EDF90 30009415
    strne    r0, [r4, #0x3c]          @ 020EDF94 3c008415
loc_020EDF98:
    ldr      r0, [r4, #0x34]          @ 020EDF98 340094e5
    cmp      r0, #1                   @ 020EDF9C 010050e3
    bne      loc_020EDFB4             @ 020EDFA0 0300001a
    ldr      r0, [r4, #0x38]          @ 020EDFA4 380094e5
    cmp      r0, #1                   @ 020EDFA8 010050e3
    movne    r0, #1                   @ 020EDFAC 0100a013
    strne    r0, [r4, #0x54]          @ 020EDFB0 54008415
loc_020EDFB4:
    ldr      r0, [r4, #0x34]          @ 020EDFB4 340094e5
    cmp      r0, #2                   @ 020EDFB8 020050e3
    bne      loc_020EDFD0             @ 020EDFBC 0300001a
    ldr      r0, [r4, #0x38]          @ 020EDFC0 380094e5
    cmp      r0, #2                   @ 020EDFC4 020050e3
    movne    r0, #0                   @ 020EDFC8 0000a013
    strne    r0, [r4, #0x3c]          @ 020EDFCC 3c008415
loc_020EDFD0:
    ldr      r0, [r4, #0x34]          @ 020EDFD0 340094e5
    str      r0, [r4, #0x38]          @ 020EDFD4 380084e5

@ ======================================================================
@ sub_020EDFD8  [arm]  addr=0x020EDFD8 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE010
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EDFD8:
    .arm
    ldr      r0, [r4, #0x38]          @ 020EDFD8 380094e5
    cmp      r0, #1                   @ 020EDFDC 010050e3
    bne      sub_020EE010             @ 020EDFE0 0a00001a
    ldr      r1, [r4, #0x40]          @ 020EDFE4 401094e5
    cmp      r1, #0                   @ 020EDFE8 000051e3
    ble      sub_020EE010             @ 020EDFEC 070000da
    ldr      r0, [r4, #0x54]          @ 020EDFF0 540094e5
    sub      r0, r0, #1               @ 020EDFF4 010040e2
    cmp      r0, #0                   @ 020EDFF8 000050e3
    str      r0, [r4, #0x54]          @ 020EDFFC 540084e5
    suble    r1, r1, #1               @ 020EE000 011041d2
    movle    r0, #1                   @ 020EE004 0100a0d3
    strle    r1, [r4, #0x3c]          @ 020EE008 3c1084d5
    strle    r0, [r4, #0x54]          @ 020EE00C 540084d5

@ ======================================================================
@ sub_020EE010  [arm]  addr=0x020EE010 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE0A8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE010:
    .arm
    mov      r0, r4                   @ 020EE010 0400a0e1
    bl       sub_020EE0A8             @ 020EE014 230000eb
    mov      r0, #1                   @ 020EE018 0100a0e3
    pop      {r4, pc}                 @ 020EE01C 1080bde8

@ ======================================================================
@ sub_020EE020  [arm]  addr=0x020EE020 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE020:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020EE020 78402de9
    sub      sp, sp, #0xc             @ 020EE024 0cd04de2
    mov      r4, r0                   @ 020EE028 0040a0e1
    mov      r6, #0                   @ 020EE02C 0060a0e3
    mvn      r5, #0                   @ 020EE030 0050e0e3

@ ======================================================================
@ sub_020EE034  [arm]  addr=0x020EE034 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020EE034, sub_0207B7B0, gfx_draw_clipped
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE034:
    .arm
    add      r0, r4, r6, lsl #2       @ 020EE034 060184e0
    ldr      r0, [r0, #0x44]          @ 020EE038 440090e5
    cmp      r0, r5                   @ 020EE03C 050050e1
    beq      loc_020EE050             @ 020EE040 0200000a
    bl       obj_destroy              @ 020EE044 565bfeeb
    add      r0, r4, r6, lsl #2       @ 020EE048 060184e0
    str      r5, [r0, #0x44]          @ 020EE04C 445080e5
loc_020EE050:
    add      r6, r6, #1               @ 020EE050 016086e2
    cmp      r6, #4                   @ 020EE054 040056e3
    blt      sub_020EE034             @ 020EE058 f5ffffba
    mov      r6, #0x20                @ 020EE05C 2060a0e3
    str      r6, [sp]                 @ 020EE060 00608de5
    mov      r5, #0                   @ 020EE064 0050a0e3
    ldr      r0, [r4, #0x1c]          @ 020EE068 1c0094e5
    ldr      r1, [r4, #0x20]          @ 020EE06C 201094e5
    mov      r2, r5                   @ 020EE070 0520a0e1
    mov      r3, r5                   @ 020EE074 0530a0e1
    bl       sub_0207B7B0             @ 020EE078 cc35feeb
    str      r6, [sp]                 @ 020EE07C 00608de5
    mov      r0, #0x18                @ 020EE080 1800a0e3
    stmib    sp, {r0, r5}             @ 020EE084 21008de9
    ldr      r0, [r4, #0x1c]          @ 020EE088 1c0094e5
    ldr      r1, [r4, #0x20]          @ 020EE08C 201094e5
    mov      r2, r5                   @ 020EE090 0520a0e1
    mov      r3, r5                   @ 020EE094 0530a0e1
    bl       gfx_draw_clipped         @ 020EE098 153dfeeb
    mov      r0, #1                   @ 020EE09C 0100a0e3
    add      sp, sp, #0xc             @ 020EE0A0 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020EE0A4 7880bde8

@ ======================================================================
@ sub_020EE0A8  [arm]  addr=0x020EE0A8 size=0x104  category=unknown
@   - Uses multiply instructions
@   - Calls: obj_flags_set, obj_flags_clear, sub_02084F00
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE0A8:
    .arm
    push     {r3, r4, r5, lr}         @ 020EE0A8 38402de9
    mov      r4, r0                   @ 020EE0AC 0040a0e1
    ldr      r5, [r4, #0x3c]          @ 020EE0B0 3c5094e5
    ldr      r0, [r4, #0x40]          @ 020EE0B4 400094e5
    cmp      r0, r5                   @ 020EE0B8 050050e1
    popeq    {r3, r4, r5, pc}         @ 020EE0BC 3880bd08
    cmp      r5, #0x64                @ 020EE0C0 640055e3
    ldr      r0, [r4, #0x44]          @ 020EE0C4 440094e5
    mov      r1, #2                   @ 020EE0C8 0210a0e3
    bge      loc_020EE0D8             @ 020EE0CC 010000aa
    bl       obj_flags_set            @ 020EE0D0 eb5bfeeb
    b        loc_020EE110             @ 020EE0D4 0d0000ea
loc_020EE0D8:
    bl       obj_flags_clear          @ 020EE0D8 f35bfeeb
    ldr      r2, [pc, #0xc0]          @ 020EE0DC c0209fe5
    lsr      r0, r5, #0x1f            @ 020EE0E0 a50fa0e1
    smull    r1, ip, r2, r5           @ 020EE0E4 9215cce0
    add      ip, r0, ip, asr #5       @ 020EE0E8 ccc280e0
    ldr      r3, [pc, #0xb4]          @ 020EE0EC b4309fe5
    lsr      r0, ip, #0x1f            @ 020EE0F0 ac0fa0e1
    smull    r2, r1, r3, ip           @ 020EE0F4 932cc1e0
    add      r1, r0, r1, asr #2       @ 020EE0F8 411180e0
    mov      r2, #0xa                 @ 020EE0FC 0a20a0e3
    smull    r1, r0, r2, r1           @ 020EE100 9211c0e0
    ldr      r0, [r4, #0x44]          @ 020EE104 440094e5
    sub      r1, ip, r1               @ 020EE108 01104ce0
    bl       sub_02084F00             @ 020EE10C 7b5bfeeb
loc_020EE110:
    ldr      r5, [r4, #0x3c]          @ 020EE110 3c5094e5
    ldr      r0, [r4, #0x48]          @ 020EE114 480094e5
    cmp      r5, #0xa                 @ 020EE118 0a0055e3
    mov      r1, #2                   @ 020EE11C 0210a0e3
    bge      loc_020EE12C             @ 020EE120 010000aa
    bl       obj_flags_set            @ 020EE124 d65bfeeb
    b        loc_020EE160             @ 020EE128 0c0000ea
loc_020EE12C:
    bl       obj_flags_clear          @ 020EE12C de5bfeeb
    ldr      r3, [pc, #0x70]          @ 020EE130 70309fe5
    lsr      r0, r5, #0x1f            @ 020EE134 a50fa0e1
    smull    r1, ip, r3, r5           @ 020EE138 9315cce0
    add      ip, r0, ip, asr #2       @ 020EE13C 4cc180e0
    smull    r2, r1, r3, ip           @ 020EE140 932cc1e0
    lsr      r0, ip, #0x1f            @ 020EE144 ac0fa0e1
    add      r1, r0, r1, asr #2       @ 020EE148 411180e0
    mov      r2, #0xa                 @ 020EE14C 0a20a0e3
    smull    r1, r0, r2, r1           @ 020EE150 9211c0e0
    ldr      r0, [r4, #0x48]          @ 020EE154 480094e5
    sub      r1, ip, r1               @ 020EE158 01104ce0
    bl       sub_02084F00             @ 020EE15C 675bfeeb
loc_020EE160:
    ldr      r3, [r4, #0x3c]          @ 020EE160 3c3094e5
    ldr      r2, [pc, #0x3c]          @ 020EE164 3c209fe5
    lsr      r0, r3, #0x1f            @ 020EE168 a30fa0e1
    smull    r1, r5, r2, r3           @ 020EE16C 9213c5e0
    add      r5, r0, r5, asr #2       @ 020EE170 455180e0
    mov      r1, #0xa                 @ 020EE174 0a10a0e3
    smull    r2, r0, r1, r5           @ 020EE178 9125c0e0
    ldr      r0, [r4, #0x4c]          @ 020EE17C 4c0094e5
    mov      r1, #2                   @ 020EE180 0210a0e3
    sub      r5, r3, r2               @ 020EE184 025043e0
    bl       obj_flags_clear          @ 020EE188 c75bfeeb
    ldr      r0, [r4, #0x4c]          @ 020EE18C 4c0094e5
    mov      r1, r5                   @ 020EE190 0510a0e1
    bl       sub_02084F00             @ 020EE194 595bfeeb
    ldr      r0, [r4, #0x3c]          @ 020EE198 3c0094e5
    str      r0, [r4, #0x40]          @ 020EE19C 400084e5
    pop      {r3, r4, r5, pc}         @ 020EE1A0 3880bde8
    .word    0x51EB851F          @ 020EE1A4
    .word    0x66666667          @ 020EE1A8

@ ======================================================================
@ sub_020EE1AC  [arm]  addr=0x020EE1AC size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EE1AC:
    .arm
    push     {r3, lr}                 @ 020EE1AC 08402de9
    ldr      r0, [pc, #0x14]          @ 020EE1B0 14009fe5
    ldr      r0, [r0]                 @ 020EE1B4 000090e5
    cmp      r0, #0                   @ 020EE1B8 000050e3
    moveq    r0, #0                   @ 020EE1BC 0000a003
    popeq    {r3, pc}                 @ 020EE1C0 0880bd08
    bl       task_find_by_id          @ 020EE1C4 e42bfeeb
    pop      {r3, pc}                 @ 020EE1C8 0880bde8

@ ======================================================================
@ sub_020EE1CC  [thumb]  addr=0x020EE1CC size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE1CC:
    .thumb
    push     {r2, r4, r6, lr}         @ 020EE1CC 54b5
    lsls     r3, r4, #8               @ 020EE1CE 2302

@ ======================================================================
@ thunk_020EE1D0  [thumb]  addr=0x020EE1D0 size=0x40  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020EE1D0:
    .thumb
    ands     r0, r7                   @ 020EE1D0 3840
    push.w   {r2, r4, r5, lr}         @ 020EE1D2 2de93440
    b        thunk_020EDD18           @ 020EE1D6 9fe5
    .word    0xE1A05000          @ 020EE1D8
    .word    0xE5940000          @ 020EE1DC
    .word    0xE3500000          @ 020EE1E0
    .word    0x13A00000          @ 020EE1E4
    .word    0x18BD8038          @ 020EE1E8
    .word    0xE59F0020          @ 020EE1EC
    .word    0xE59F1020          @ 020EE1F0
    .word    0xE3A02C02          @ 020EE1F4
    .word    0xEBFE2B90          @ 020EE1F8
    .word    0xE5902014          @ 020EE1FC
    .word    0xE1A01005          @ 020EE200
    .word    0xE5842000          @ 020EE204
    .word    0xEB000058          @ 020EE208
    .word    0xE8BD8038          @ 020EE20C

@ ======================================================================
@ thunk_020EE210  [thumb]  addr=0x020EE210 size=0xC  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EE210:
    .thumb
    push     {r2, r4, r6, lr}         @ 020EE210 54b5
    lsls     r3, r4, #8               @ 020EE212 2302
    b        loc_020EE8B0             @ 020EE214 4ce3
    .hword   0x020E              @ 020EE216
    .word    0x020EE35C          @ 020EE218

@ ======================================================================
@ sub_020EE21C  [arm]  addr=0x020EE21C size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE258
@   - Called from 3 known site(s)
@ ======================================================================
sub_020EE21C:
    .arm
    push     {r3, lr}                 @ 020EE21C 08402de9
    bl       sub_020EE258             @ 020EE220 0c0000eb
    cmp      r0, #0                   @ 020EE224 000050e3
    moveq    r0, #1                   @ 020EE228 0100a003
    movne    r0, #0                   @ 020EE22C 0000a013
    pop      {r3, pc}                 @ 020EE230 0880bde8

@ ======================================================================
@ sub_020EE234  [arm]  addr=0x020EE234 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE1AC
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EE234:
    .arm
    push     {r3, lr}                 @ 020EE234 08402de9
    bl       sub_020EE1AC             @ 020EE238 dbffffeb
    cmp      r0, #0                   @ 020EE23C 000050e3
    moveq    r0, #0                   @ 020EE240 0000a003
    ldrne    r1, [r0, #0x34]          @ 020EE244 34109015
    orrne    r1, r1, #0x80000000      @ 020EE248 02118113
    strne    r1, [r0, #0x34]          @ 020EE24C 34108015
    movne    r0, #1                   @ 020EE250 0100a013
    pop      {r3, pc}                 @ 020EE254 0880bde8

@ ======================================================================
@ sub_020EE258  [arm]  addr=0x020EE258 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020EE258:
    .arm
    ldr      r0, [pc, #0x10]          @ 020EE258 10009fe5
    ldr      r0, [r0]                 @ 020EE25C 000090e5
    cmp      r0, #0                   @ 020EE260 000050e3
    moveq    r0, #1                   @ 020EE264 0100a003
    movne    r0, #0                   @ 020EE268 0000a013
    bx       lr                       @ 020EE26C 1eff2fe1

@ ======================================================================
@ sub_020EE270  [thumb]  addr=0x020EE270 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE270:
    .thumb
    push     {r2, r4, r6, lr}         @ 020EE270 54b5
    lsls     r3, r4, #8               @ 020EE272 2302

@ ======================================================================
@ thunk_020EE274  [thumb]  addr=0x020EE274 size=0x2A  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EE274:
    .thumb
    ands     r0, r7                   @ 020EE274 3840
    push.w   {ip, lr}                 @ 020EE276 2de90050
    b        loc_020EE5BE             @ 020EE27A a0e1
    .word    0xEBFFFFCA          @ 020EE27C
    .word    0xE1B04000          @ 020EE280
    .word    0x03A00000          @ 020EE284
    .word    0x08BD8038          @ 020EE288
    .word    0xE5940034          @ 020EE28C
    .word    0xE3550000          @ 020EE290
    .word    0xE3C0000E          @ 020EE294
    .word    0xE5840034          @ 020EE298
    .hword   0x1034              @ 020EE29C

@ ======================================================================
@ sub_020EE29E  [thumb]  addr=0x020EE29E size=0xC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE29E:
    .thumb
    push     {r2, r4, r7, lr}         @ 020EE29E 94b5
    movs     r1, r0                   @ 020EE2A0 0100
    cbz      r0, #0x20ee30e           @ 020EE2A2 a0b3
    asrs     r0, r1, #0x20            @ 020EE2A4 0810
    cbz      r1, #0x20ee30a           @ 020EE2A6 81b3
    asrs     r4, r6, #0x20            @ 020EE2A8 3410

@ ======================================================================
@ sub_020EE2AA  [thumb]  addr=0x020EE2AA size=0x2E  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE2AA:
    .thumb
    push     {r2, r7, lr}             @ 020EE2AA 84b5
    strh     r0, [r7]                 @ 020EE2AC 3880
    .hword   0xB8BD              @ 020EE2AE
    .word    0xE1A00005          @ 020EE2B0
    .word    0xEBFEF947          @ 020EE2B4
    .word    0xE3500000          @ 020EE2B8
    .word    0xE5940034          @ 020EE2BC
    .word    0x03800008          @ 020EE2C0
    .word    0x13800002          @ 020EE2C4
    .word    0xE5840034          @ 020EE2C8
    .word    0xE5845038          @ 020EE2CC
    .word    0xE3A00001          @ 020EE2D0
    .word    0xE8BD8038          @ 020EE2D4

@ ======================================================================
@ sub_020EE2D8  [arm]  addr=0x020EE2D8 size=0x64  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE1AC, digimon_uid_valid
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE2D8:
    .arm
    push     {r3, r4, r5, lr}         @ 020EE2D8 38402de9
    mov      r5, r0                   @ 020EE2DC 0050a0e1
    bl       sub_020EE1AC             @ 020EE2E0 b1ffffeb
    movs     r4, r0                   @ 020EE2E4 0040b0e1
    moveq    r0, #0                   @ 020EE2E8 0000a003
    popeq    {r3, r4, r5, pc}         @ 020EE2EC 3880bd08
    ldr      r0, [r4, #0x34]          @ 020EE2F0 340094e5
    cmp      r5, #0                   @ 020EE2F4 000055e3
    bic      r0, r0, #0xe             @ 020EE2F8 0e00c0e3
    str      r0, [r4, #0x34]          @ 020EE2FC 340084e5
    ldreq    r1, [r4, #0x34]          @ 020EE300 34109405
    moveq    r0, #1                   @ 020EE304 0100a003
    orreq    r1, r1, #8               @ 020EE308 08108103
    streq    r1, [r4, #0x34]          @ 020EE30C 34108405
    popeq    {r3, r4, r5, pc}         @ 020EE310 3880bd08
    mov      r0, r5                   @ 020EE314 0500a0e1
    bl       digimon_uid_valid        @ 020EE318 dafefeeb
    cmp      r0, #0                   @ 020EE31C 000050e3
    ldr      r0, [r4, #0x34]          @ 020EE320 340094e5
    orreq    r0, r0, #8               @ 020EE324 08008003
    orrne    r0, r0, #4               @ 020EE328 04008013
    str      r0, [r4, #0x34]          @ 020EE32C 340084e5
    str      r5, [r4, #0x38]          @ 020EE330 385084e5
    mov      r0, #1                   @ 020EE334 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020EE338 3880bde8

@ ======================================================================
@ sub_020EE33C  [arm]  addr=0x020EE33C size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: digimon_find_by_uid, sub_020EE2D8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE33C:
    .arm
    push     {r3, lr}                 @ 020EE33C 08402de9
    bl       digimon_find_by_uid      @ 020EE340 d9fefeeb
    bl       sub_020EE2D8             @ 020EE344 e3ffffeb
    pop      {r3, pc}                 @ 020EE348 0880bde8

@ ======================================================================
@ sub_020EE34C  [arm]  addr=0x020EE34C size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020EE588
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE34C:
    .arm
    push     {r3, lr}                 @ 020EE34C 08402de9
    bl       task_get_current         @ 020EE350 7a2bfeeb
    bl       sub_020EE588             @ 020EE354 8b0000eb
    pop      {r3, pc}                 @ 020EE358 0880bde8
    .word    0xE59F0008          @ 020EE35C
    .word    0xE3A01000          @ 020EE360
    .word    0xE5801000          @ 020EE364
    .word    0xE12FFF1E          @ 020EE368

@ ======================================================================
@ sub_020EE36C  [thumb]  addr=0x020EE36C size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE36C:
    .thumb
    push     {r2, r4, r6, lr}         @ 020EE36C 54b5
    lsls     r3, r4, #8               @ 020EE36E 2302

@ ======================================================================
@ thunk_020EE370  [thumb]  addr=0x020EE370 size=0x218  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EE370:
    .thumb
    rors     r0, r6                   @ 020EE370 f041
    .hword   0xE92D              @ 020EE372
    .word    0xE24DD058          @ 020EE374
    .word    0xE59F2200          @ 020EE378
    .word    0xE1A08000          @ 020EE37C
    .word    0xE5920000          @ 020EE380
    .word    0xE1A06001          @ 020EE384
    .word    0xE3A010C8          @ 020EE388
    .word    0xE3A02004          @ 020EE38C
    .word    0xEBFCE8CD          @ 020EE390
    .word    0xE1B07000          @ 020EE394
    .word    0x0A000000          @ 020EE398
    .word    0xEBFE2F5D          @ 020EE39C
    .word    0xE3A05000          @ 020EE3A0
    .word    0xE588703C          @ 020EE3A4
    .word    0xE5885034          @ 020EE3A8
    .word    0xE288401C          @ 020EE3AC
    .word    0xE8B6000F          @ 020EE3B0
    .word    0xE8A4000F          @ 020EE3B4
    .word    0xE8960003          @ 020EE3B8
    .hword   0x0003              @ 020EE3BC
loc_020EE3BE:
    stm.w    r4, {r0, r1, r2}         @ 020EE3BE 84e80700
    b        loc_020EE706             @ 020EE3C2 a0e1
    .word    0xE1A01005          @ 020EE3C4
    .word    0xE3A020C8          @ 020EE3C8
    .word    0xEBFC66ED          @ 020EE3CC
    .word    0xE1A00005          @ 020EE3D0
    .word    0xEBFE6A54          @ 020EE3D4
    .word    0xE3E01000          @ 020EE3D8
    .word    0xE0870185          @ 020EE3DC
    .word    0xE5801030          @ 020EE3E0
    .word    0xE2855001          @ 020EE3E4
    .word    0xE5801034          @ 020EE3E8
    .word    0xE3550005          @ 020EE3EC
    .word    0xBAFFFFF9          @ 020EE3F0
    .word    0xE59F1188          @ 020EE3F4
    .word    0xE3A04033          @ 020EE3F8
    .word    0xE1D130B0          @ 020EE3FC
    .word    0xE1D120B2          @ 020EE400
    .word    0xE1A00004          @ 020EE404
    .word    0xE1CD30BC          @ 020EE408
    .word    0xE1CD20BE          @ 020EE40C
    .word    0xE1D120B4          @ 020EE410
    .word    0xE1D110B6          @ 020EE414
    .word    0xE28D500C          @ 020EE418
    .word    0xE1CD21B0          @ 020EE41C
    .word    0xE1CD11B2          @ 020EE420
    .word    0xEBFE6743          @ 020EE424
    .word    0xE1A00004          @ 020EE428
    .word    0xEBFE6748          @ 020EE42C
    .word    0xE5D82028          @ 020EE430
    .word    0xE2881024          @ 020EE434
    .word    0xE1A06000          @ 020EE438
    .word    0xE88D0024          @ 020EE43C
    .word    0xE58D1008          @ 020EE440
    .word    0xE1D832BC          @ 020EE444
    .word    0xE598001C          @ 020EE448
    .word    0xE5981020          @ 020EE44C
    .word    0xE1A02004          @ 020EE450
    .word    0xEBFE657B          @ 020EE454
    .word    0xE1A00004          @ 020EE458
    .word    0xEBFE6766          @ 020EE45C
    .word    0xE598001C          @ 020EE460
    .word    0xE3A05000          @ 020EE464
    .word    0xE58D0028          @ 020EE468
    .word    0xE5981020          @ 020EE46C
    .word    0xE3A00008          @ 020EE470
    .word    0xE58D0034          @ 020EE474
    .word    0xE58D5030          @ 020EE478
    .word    0xE58D102C          @ 020EE47C
    .word    0xE5D81028          @ 020EE480
    .word    0xE3A0000F          @ 020EE484
    .word    0xE3A04001          @ 020EE488
    .word    0xE2811003          @ 020EE48C
    .word    0xE58D1038          @ 020EE490
    .word    0xE58D0040          @ 020EE494
    .word    0xE1CD04B8          @ 020EE498
    .word    0xE3A0000A          @ 020EE49C
    .word    0xE1CD04BA          @ 020EE4A0
    .word    0xE58D6044          @ 020EE4A4
    .word    0xE58D403C          @ 020EE4A8
    .word    0xE1D822F4          @ 020EE4AC
    .word    0xE287005C          @ 020EE4B0
    .word    0xE28D1028          @ 020EE4B4
    .word    0xE2822001          @ 020EE4B8
    .word    0xE1CD24BC          @ 020EE4BC
    .word    0xE1D822F6          @ 020EE4C0
    .word    0xE2822005          @ 020EE4C4
    .word    0xE1CD24BE          @ 020EE4C8
    .word    0xE1CD55B0          @ 020EE4CC
    .word    0xEBFE6A61          @ 020EE4D0
    .word    0xE288001C          @ 020EE4D4
    .word    0xE3A0600D          @ 020EE4D8
    .word    0xE58700AC          @ 020EE4DC
    .word    0xE1A00004          @ 020EE4E0
    .word    0xE1A01006          @ 020EE4E4
    .word    0xEBFEDD18          @ 020EE4E8
    .word    0xE246100E          @ 020EE4EC
    .word    0xE5870058          @ 020EE4F0
    .word    0xE1500001          @ 020EE4F4
    .word    0x1A000008          @ 020EE4F8
    .word    0xEBFEDD31          @ 020EE4FC
    .word    0xE1A01004          @ 020EE500
    .word    0xE1A02006          @ 020EE504
    .word    0xE1A03005          @ 020EE508
    .word    0xE5870058          @ 020EE50C
    .word    0xEBFEDC50          @ 020EE510
    .word    0xE5980034          @ 020EE514
    .word    0xE3800010          @ 020EE518
    .word    0xE5880034          @ 020EE51C
    .word    0xE598101C          @ 020EE520
    .word    0xE3A00000          @ 020EE524
    .word    0xE58D1014          @ 020EE528
    .word    0xE58D0018          @ 020EE52C
    .word    0xE1D822F4          @ 020EE530
    .word    0xE28D1014          @ 020EE534
    .word    0xE1A00007          @ 020EE538
    .word    0xE1A02182          @ 020EE53C
    .word    0xE2822008          @ 020EE540
    .word    0xE58D201C          @ 020EE544
    .word    0xE1D822F6          @ 020EE548
    .word    0xE1A02182          @ 020EE54C
    .word    0xE2822008          @ 020EE550
    .word    0xE58D2020          @ 020EE554
    .word    0xE5D82029          @ 020EE558
    .word    0xE5CD2024          @ 020EE55C
    .word    0xE5D8202A          @ 020EE560
    .word    0xE5CD2025          @ 020EE564
    .word    0xE5D8202B          @ 020EE568
    .word    0xE5CD2026          @ 020EE56C
    .word    0xEB00296E          @ 020EE570
    .word    0xE3A00001          @ 020EE574
    .word    0xE28DD058          @ 020EE578
    .word    0xE8BD81F0          @ 020EE57C
    .word    0x02173614          @ 020EE580
    .word    0x02144A34          @ 020EE584

@ ======================================================================
@ sub_020EE588  [arm]  addr=0x020EE588 size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EE64C, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE588:
    .arm
    push     {r4, lr}                 @ 020EE588 10402de9
    mov      r4, r0                   @ 020EE58C 0040a0e1
    ldr      r1, [r4, #0x34]          @ 020EE590 341094e5
    tst      r1, #0x80000000          @ 020EE594 020111e3
    beq      loc_020EE5B0             @ 020EE598 0400000a
    bl       sub_020EE64C             @ 020EE59C 2a0000eb
    mov      r0, r4                   @ 020EE5A0 0400a0e1
    bl       sub_02079118             @ 020EE5A4 db2afeeb
    mov      r0, #1                   @ 020EE5A8 0100a0e3
    pop      {r4, pc}                 @ 020EE5AC 1080bde8
loc_020EE5B0:
    ldr      r0, [r4, #0x40]          @ 020EE5B0 400094e5
    cmp      r0, #0                   @ 020EE5B4 000050e3
    subgt    r0, r0, #1               @ 020EE5B8 010040c2
    strgt    r0, [r4, #0x40]          @ 020EE5BC 400084c5
    .thumb
loc_020EE5C0:
    movs     r1, r0                   @ 020EE5C0 0100
    stm      r3!, {r5, r7}            @ 020EE5C2 a0c3
    strh     r0, [r2]                 @ 020EE5C4 1080
    ldm      r0, {r0, r2, r3, r4, r5, r7} @ 020EE5C6 bdc8
    movs     r2, r0                   @ 020EE5C8 0200
    b        loc_020EEBF0             @ 020EE5CA 11e3
    .word    0x0A000007          @ 020EE5CC
    .word    0xE594003C          @ 020EE5D0
    .word    0xE5941038          @ 020EE5D4
    .word    0xEB00004A          @ 020EE5D8
    .word    0xE5941034          @ 020EE5DC
    .word    0xE3A0000F          @ 020EE5E0
    .word    0xE3C11002          @ 020EE5E4
    .word    0xE5841034          @ 020EE5E8
    .word    0xE5840040          @ 020EE5EC
    .word    0xE5940034          @ 020EE5F0
    .word    0xE3100004          @ 020EE5F4
    .word    0x0A000007          @ 020EE5F8
    .word    0xE594003C          @ 020EE5FC
    .word    0xE5941038          @ 020EE600
    .word    0xEB000092          @ 020EE604
    .word    0xE5941034          @ 020EE608
    .word    0xE3A0000F          @ 020EE60C
    .word    0xE3C11004          @ 020EE610
    .word    0xE5841034          @ 020EE614
    .word    0xE5840040          @ 020EE618
    .word    0xE5940034          @ 020EE61C
    .word    0xE3100008          @ 020EE620
    .word    0x0A000006          @ 020EE624
    .word    0xE594003C          @ 020EE628
    .word    0xEB000114          @ 020EE62C
    .word    0xE5941034          @ 020EE630
    .word    0xE3A0000F          @ 020EE634
    .word    0xE3C11008          @ 020EE638
    .word    0xE5841034          @ 020EE63C
    .word    0xE5840040          @ 020EE640
    .word    0xE3A00001          @ 020EE644
    .word    0xE8BD8010          @ 020EE648

@ ======================================================================
@ sub_020EE64C  [arm]  addr=0x020EE64C size=0xBC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EEA84, sub_020F8F1C, sub_02089218, sub_0207B7B0, gfx_draw_clipped, msg_free_slot, alloc_count_dec, heap_free ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EE64C:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020EE64C 78402de9
    sub      sp, sp, #0xc             @ 020EE650 0cd04de2
    mov      r4, r0                   @ 020EE654 0040a0e1
    ldr      r6, [r4, #0x3c]          @ 020EE658 3c6094e5
    mov      r0, r6                   @ 020EE65C 0600a0e1
    bl       sub_020EEA84             @ 020EE660 070100eb
    mov      r0, r6                   @ 020EE664 0600a0e1
    bl       sub_020F8F1C             @ 020EE668 2b2a00eb
    add      r0, r6, #0x5c            @ 020EE66C 5c0086e2
    bl       sub_02089218             @ 020EE670 e86afeeb
    mov      r5, #0                   @ 020EE674 0050a0e3
    mov      r0, #0x20                @ 020EE678 2000a0e3
    str      r0, [sp]                 @ 020EE67C 00008de5
    ldr      r0, [r4, #0x1c]          @ 020EE680 1c0094e5
    ldr      r1, [r4, #0x20]          @ 020EE684 201094e5
    mov      r2, r5                   @ 020EE688 0520a0e1
    mov      r3, r5                   @ 020EE68C 0530a0e1
    bl       sub_0207B7B0             @ 020EE690 4634feeb
    mov      r0, #0x11                @ 020EE694 1100a0e3
    str      r0, [sp]                 @ 020EE698 00008de5
    mov      r0, #0x10                @ 020EE69C 1000a0e3
    stmib    sp, {r0, r5}             @ 020EE6A0 21008de9
    ldrsh    r2, [r4, #0x24]          @ 020EE6A4 f422d4e1
    ldrsh    r3, [r4, #0x26]          @ 020EE6A8 f632d4e1
    ldr      r0, [r4, #0x1c]          @ 020EE6AC 1c0094e5
    ldr      r1, [r4, #0x20]          @ 020EE6B0 201094e5
    bl       gfx_draw_clipped         @ 020EE6B4 8e3bfeeb
    ldr      r0, [r4, #0x34]          @ 020EE6B8 340094e5
    tst      r0, #0x10                @ 020EE6BC 100010e3
    beq      loc_020EE6CC             @ 020EE6C0 0100000a
    ldr      r0, [r6, #0x58]          @ 020EE6C4 580096e5
    bl       msg_free_slot            @ 020EE6C8 52dcfeeb
loc_020EE6CC:
    ldr      r5, [r4, #0x3c]          @ 020EE6CC 3c5094e5
    cmp      r5, #0                   @ 020EE6D0 000055e3
    beq      loc_020EE6DC             @ 020EE6D4 0000000a
    bl       alloc_count_dec          @ 020EE6D8 942efeeb
loc_020EE6DC:
    ldr      r0, [pc, #0x20]          @ 020EE6DC 20009fe5
    mov      r1, r5                   @ 020EE6E0 0510a0e1
    ldr      r0, [r0]                 @ 020EE6E4 000090e5
    bl       heap_free                @ 020EE6E8 03e8fceb
    mov      r0, #0                   @ 020EE6EC 0000a0e3
    str      r0, [r4, #0x3c]          @ 020EE6F0 3c0084e5
    bl       resource_ref_release     @ 020EE6F4 aa69feeb
    mov      r0, #1                   @ 020EE6F8 0100a0e3
    add      sp, sp, #0xc             @ 020EE6FC 0cd08de2
    pop      {r3, r4, r5, r6, pc}     @ 020EE700 7880bde8
    .hword   0x3614              @ 020EE704
    .thumb
loc_020EE706:
    lsls     r7, r2, #8               @ 020EE706 1702

@ ======================================================================
@ thunk_020EE708  [thumb]  addr=0x020EE708 size=0x14C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020EE708:
    .thumb
    ands     r0, r6                   @ 020EE708 3040
    .hword   0xE92D              @ 020EE70A
    .word    0xE24DD024          @ 020EE70C
    .word    0xE1A04001          @ 020EE710
    .word    0xE1A05000          @ 020EE714
    .word    0xE1A00004          @ 020EE718
    .word    0xEBFEF82D          @ 020EE71C
    .word    0xE5902000          @ 020EE720
    .word    0xE3E01000          @ 020EE724
    .word    0xE1D2C1D1          @ 020EE728
    .word    0xE3A03064          @ 020EE72C
    .word    0xE3A02000          @ 020EE730
    .word    0xE1CDC0B0          @ 020EE734
    .word    0xE590C000          @ 020EE738
    .word    0xE1DCC0F6          @ 020EE73C
    .word    0xE1CDC0B2          @ 020EE740
    .word    0xE590C000          @ 020EE744
    .word    0xE1DCC0F6          @ 020EE748
    .word    0xE1CDC0B4          @ 020EE74C
    .word    0xE590C000          @ 020EE750
    .word    0xE1DCC0F8          @ 020EE754
    .word    0xE1CDC0B6          @ 020EE758
    .word    0xE590C000          @ 020EE75C
    .word    0xE1DCC0F8          @ 020EE760
    .word    0xE1CDC0B8          @ 020EE764
    .word    0xE590C000          @ 020EE768
    .word    0xE1DCC0FA          @ 020EE76C
    .word    0xE1CDC0BA          @ 020EE770
    .word    0xE590C000          @ 020EE774
    .word    0xE1DCC0FC          @ 020EE778
    .word    0xE1CDC0BC          @ 020EE77C
    .word    0xE590C000          @ 020EE780
    .word    0xE1DCC0FE          @ 020EE784
    .word    0xE1CDC0BE          @ 020EE788
    .word    0xE1CD11B0          @ 020EE78C
    .word    0xE1CD11B2          @ 020EE790
    .word    0xE1CD31B4          @ 020EE794
    .word    0xE5903000          @ 020EE798
    .word    0xE593302C          @ 020EE79C
    .word    0xE1D330D0          @ 020EE7A0
    .word    0xE5CD3016          @ 020EE7A4
    .word    0xE5903000          @ 020EE7A8
    .word    0xE593302C          @ 020EE7AC
    .word    0xE1D330D1          @ 020EE7B0
    .word    0xE5CD3017          @ 020EE7B4
    .word    0xE5903000          @ 020EE7B8
    .word    0xE593302C          @ 020EE7BC
    .word    0xE1D330D2          @ 020EE7C0
    .word    0xE5CD3018          @ 020EE7C4
    .word    0xE5903000          @ 020EE7C8
    .word    0xE593302C          @ 020EE7CC
    .word    0xE1D330D3          @ 020EE7D0
    .word    0xE5CD3019          @ 020EE7D4
    .word    0xE5903000          @ 020EE7D8
    .word    0xE1D331B2          @ 020EE7DC
    .word    0xE1A03E83          @ 020EE7E0
    .word    0xE1A03EA3          @ 020EE7E4
    .word    0xE5CD301A          @ 020EE7E8
    .word    0xE5CD201B          @ 020EE7EC
    .word    0xE5CD101C          @ 020EE7F0
    .word    0xE1CD21BE          @ 020EE7F4
    .word    0xE1CD22B0          @ 020EE7F8
    .word    0xE1CD22B2          @ 020EE7FC
    .word    0xE5901000          @ 020EE800
    .word    0xE0811082          @ 020EE804
    .word    0xE1D111F6          @ 020EE808
    .word    0xE2822001          @ 020EE80C
loc_020EE810:
    movs     r0, r0                   @ 020EE810 0000
    b        loc_020EEEB8             @ 020EE812 51e3
    .word    0xA1DD11DB          @ 020EE814
    .word    0xA2811001          @ 020EE818
    .word    0xA5CD101B          @ 020EE81C
    .word    0xE3520004          @ 020EE820
    .word    0xBAFFFFF5          @ 020EE824
    .word    0xE1A00005          @ 020EE828
    .word    0xEB0000A9          @ 020EE82C
    .word    0xE28D1000          @ 020EE830
    .word    0xE1A00005          @ 020EE834
    .word    0xEB000099          @ 020EE838
    .word    0xE1A00005          @ 020EE83C
    .word    0xE1A02004          @ 020EE840
    .word    0xE3A01000          @ 020EE844
    .word    0xEB0029DA          @ 020EE848
    .word    0xE28DD024          @ 020EE84C
    .word    0xE8BD8030          @ 020EE850

@ ======================================================================
@ sub_020EE854  [arm]  addr=0x020EE854 size=0x230  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EE854:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} @ 020EE854 f8472de9
    sub      sp, sp, #0x24            @ 020EE858 24d04de2
    mov      r4, r1                   @ 020EE85C 0140a0e1
    mov      r5, r0                   @ 020EE860 0050a0e1
    ldrsh    r0, [r4, #0xc]           @ 020EE864 fc00d4e1
    bl       species_get_info         @ 020EE868 daf7feeb
    ldrsb    r1, [r4, #0x3d]          @ 020EE86C dd13d4e1
    ldrsh    sl, [r4, #0x28]          @ 020EE870 f8a2d4e1
    ldrsh    sb, [r4, #0x2a]          @ 020EE874 fa92d4e1
    ldrsh    r8, [r4, #0x2c]          @ 020EE878 fc82d4e1
    ldrsh    r7, [r4, #0x2e]          @ 020EE87C fe72d4e1
    ldrsh    r6, [r4, #0x30]          @ 020EE880 f063d4e1
    ldrsh    lr, [r4, #0x32]          @ 020EE884 f2e3d4e1
    ldrsh    ip, [r4, #0x34]          @ 020EE888 f4c3d4e1
    ldrsb    r3, [r4, #0x3a]          @ 020EE88C da33d4e1
    ldrsh    r2, [r4, #0x36]          @ 020EE890 f623d4e1
    strh     r1, [sp]                 @ 020EE894 b010cde1
    ldrsh    r1, [r4, #0x38]          @ 020EE898 f813d4e1
    strh     r2, [sp, #0x12]          @ 020EE89C b221cde1
    strh     sl, [sp, #2]             @ 020EE8A0 b2a0cde1
    strh     sb, [sp, #4]             @ 020EE8A4 b490cde1
    strh     r8, [sp, #6]             @ 020EE8A8 b680cde1
    strh     r7, [sp, #8]             @ 020EE8AC b870cde1
    .thumb
loc_020EE8B0:
    str      r2, [r7, #8]             @ 020EE8B0 ba60
    b        loc_020EEC50             @ 020EE8B2 cde1
    .word    0xE1CDE0BC          @ 020EE8B4
    .word    0xE1CDC0BE          @ 020EE8B8
    .word    0xE1CD31B0          @ 020EE8BC
    .word    0xE1CD11B4          @ 020EE8C0
    .word    0xE5901000          @ 020EE8C4
    .word    0xE1D422D0          @ 020EE8C8
    .word    0xE591302C          @ 020EE8CC
    .word    0xE3A01000          @ 020EE8D0
    .word    0xE1D330D0          @ 020EE8D4
    .word    0xE5CD3016          @ 020EE8D8
    .word    0xE5903000          @ 020EE8DC
    .word    0xE593302C          @ 020EE8E0
    .word    0xE1D330D1          @ 020EE8E4
    .word    0xE5CD3017          @ 020EE8E8
    .word    0xE5903000          @ 020EE8EC
    .word    0xE593302C          @ 020EE8F0
    .word    0xE1D330D2          @ 020EE8F4
    .word    0xE5CD3018          @ 020EE8F8
    .word    0xE5903000          @ 020EE8FC
    .word    0xE593302C          @ 020EE900
    .word    0xE1D330D3          @ 020EE904
    .word    0xE5CD3019          @ 020EE908
    .word    0xE5903000          @ 020EE90C
    .word    0xE1D331B2          @ 020EE910
    .word    0xE1A03E83          @ 020EE914
    .word    0xE1A03EA3          @ 020EE918
    .word    0xE5CD301A          @ 020EE91C
    .word    0xE5CD101B          @ 020EE920
    .word    0xE5CD201C          @ 020EE924
    .word    0xE1CD11BE          @ 020EE928
    .word    0xE1CD12B0          @ 020EE92C
    .word    0xE1CD12B2          @ 020EE930
    .word    0xE5902000          @ 020EE934
    .word    0xE0822081          @ 020EE938
    .word    0xE1D221F6          @ 020EE93C
    .word    0xE2811001          @ 020EE940
    .word    0xE3520000          @ 020EE944
    .word    0xA1DD21DB          @ 020EE948
    .word    0xA2822001          @ 020EE94C
    .word    0xA5CD201B          @ 020EE950
    .word    0xE3510004          @ 020EE954
    .word    0xBAFFFFF5          @ 020EE958
    .word    0xE1D404FE          @ 020EE95C
    .word    0xE3500000          @ 020EE960
    .word    0xBA00000F          @ 020EE964
    .word    0xEBFEF7DD          @ 020EE968
    .word    0xE590100C          @ 020EE96C
    .word    0xE1DDC1FE          @ 020EE970
    .word    0xE1D120F4          @ 020EE974
    .word    0xE1DD32F0          @ 020EE978
    .word    0xE1DD12F2          @ 020EE97C
    .word    0xE08C2002          @ 020EE980
    .word    0xE1CD21BE          @ 020EE984
    .word    0xE590200C          @ 020EE988
    .word    0xE1D220F6          @ 020EE98C
    .word    0xE0832002          @ 020EE990
    .word    0xE1CD22B0          @ 020EE994
    .word    0xE590000C          @ 020EE998
    .word    0xE1D000F8          @ 020EE99C
    .word    0xE0810000          @ 020EE9A0
    .word    0xE1CD02B2          @ 020EE9A4
    .word    0xE1D405F0          @ 020EE9A8
    .word    0xE3500000          @ 020EE9AC
    .word    0xBA00000F          @ 020EE9B0
    .word    0xEBFEF7CA          @ 020EE9B4
    .word    0xE590100C          @ 020EE9B8
    .word    0xE1DDC1FE          @ 020EE9BC
    .word    0xE1D120F4          @ 020EE9C0
    .word    0xE1DD32F0          @ 020EE9C4
    .word    0xE1DD12F2          @ 020EE9C8
    .word    0xE08C2002          @ 020EE9CC
    .word    0xE1CD21BE          @ 020EE9D0
    .word    0xE590200C          @ 020EE9D4
    .word    0xE1D220F6          @ 020EE9D8
    .word    0xE0832002          @ 020EE9DC
    .word    0xE1CD22B0          @ 020EE9E0
    .word    0xE590000C          @ 020EE9E4
    .word    0xE1D000F8          @ 020EE9E8
    .word    0xE0810000          @ 020EE9EC
    .word    0xE1CD02B2          @ 020EE9F0
    .word    0xE1DD11FE          @ 020EE9F4
    .word    0xE59F0080          @ 020EE9F8
    .word    0xE1510000          @ 020EE9FC
    .word    0xC1CD01BE          @ 020EEA00
    .word    0xCA000002          @ 020EEA04
    .word    0xE3510000          @ 020EEA08
    .word    0xB3A00000          @ 020EEA0C
    .word    0xB1CD01BE          @ 020EEA10
    .word    0xE1DD12F0          @ 020EEA14
    .word    0xE59F0060          @ 020EEA18
    .word    0xE1510000          @ 020EEA1C
    .word    0xC1CD02B0          @ 020EEA20
loc_020EEA24:
    movs     r2, r0                   @ 020EEA24 0200
    .hword   0xCA00              @ 020EEA26
    .word    0xE3510000          @ 020EEA28
    .word    0xB3A00000          @ 020EEA2C
    .word    0xB1CD02B0          @ 020EEA30
    .word    0xE1DD12F2          @ 020EEA34
    .word    0xE59F0040          @ 020EEA38
    .word    0xE1510000          @ 020EEA3C
    .word    0xC1CD02B2          @ 020EEA40
    .word    0xCA000002          @ 020EEA44
    .word    0xE3510000          @ 020EEA48
    .word    0xB3A00000          @ 020EEA4C
    .word    0xB1CD02B2          @ 020EEA50
    .word    0xE1A00005          @ 020EEA54
    .word    0xEB00001E          @ 020EEA58
    .word    0xE28D1000          @ 020EEA5C
    .word    0xE1A00005          @ 020EEA60
    .word    0xEB00000E          @ 020EEA64
    .word    0xE1A00005          @ 020EEA68
    .word    0xE1A01004          @ 020EEA6C
    .word    0xE3E02000          @ 020EEA70
    .word    0xEB00294F          @ 020EEA74
    .word    0xE28DD024          @ 020EEA78
    .word    0xE8BD87F8          @ 020EEA7C
    .word    0x000003E7          @ 020EEA80

@ ======================================================================
@ sub_020EEA84  [arm]  addr=0x020EEA84 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EEAD8, sub_020F8FB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EEA84:
    .arm
    push     {r4, lr}                 @ 020EEA84 10402de9
    mov      r4, r0                   @ 020EEA88 0040a0e1
    bl       sub_020EEAD8             @ 020EEA8C 110000eb
    mov      r1, #0                   @ 020EEA90 0010a0e3
    mov      r0, r4                   @ 020EEA94 0400a0e1
    sub      r2, r1, #1               @ 020EEA98 012041e2
    bl       sub_020F8FB8             @ 020EEA9C 452900eb
    pop      {r4, pc}                 @ 020EEAA0 1080bde8

@ ======================================================================
@ sub_020EEAA4  [arm]  addr=0x020EEAA4 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EEAD8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020EEAA4:
    .arm
    push     {r4, r5, r6, lr}         @ 020EEAA4 70402de9
    mov      r6, r0                   @ 020EEAA8 0060a0e1
    mov      r5, r1                   @ 020EEAAC 0150a0e1
    bl       sub_020EEAD8             @ 020EEAB0 080000eb
    mov      r4, #0                   @ 020EEAB4 0040a0e3

@ ======================================================================
@ sub_020EEAB8  [arm]  addr=0x020EEAB8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020EEB3C, sub_020EEAB8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EEAB8:
    .arm
    mov      r0, r6                   @ 020EEAB8 0600a0e1
    mov      r1, r4                   @ 020EEABC 0410a0e1
    mov      r2, r5                   @ 020EEAC0 0520a0e1
    bl       sub_020EEB3C             @ 020EEAC4 1c0000eb
    add      r4, r4, #1               @ 020EEAC8 014084e2
    cmp      r4, #5                   @ 020EEACC 050054e3
    blt      sub_020EEAB8             @ 020EEAD0 f8ffffba
    pop      {r4, r5, r6, pc}         @ 020EEAD4 7080bde8

@ ======================================================================
@ sub_020EEAD8  [arm]  addr=0x020EEAD8 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020892A4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020EEAD8:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020EEAD8 f8432de9
    mov      r8, r0                   @ 020EEADC 0080a0e1
    add      r0, r8, #0x5c            @ 020EEAE0 5c0088e2
    bl       sub_020892D0             @ 020EEAE4 f969feeb
    add      r0, r8, #0x5c            @ 020EEAE8 5c0088e2
    bl       sub_020892A4             @ 020EEAEC ec69feeb
    mov      r7, #0                   @ 020EEAF0 0070a0e3
    mvn      sb, #0                   @ 020EEAF4 0090e0e3
    mov      r5, r7                   @ 020EEAF8 0750a0e1

@ ======================================================================
@ sub_020EEAFC  [arm]  addr=0x020EEAFC size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EEAFC:
    .arm
    mov      r6, r5                   @ 020EEAFC 0560a0e1
    add      r4, r8, r7, lsl #3       @ 020EEB00 874188e0

@ ======================================================================
@ sub_020EEB04  [arm]  addr=0x020EEB04 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_destroy, sub_020EEB04, sub_020EEAFC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EEB04:
    .arm
    add      r0, r4, r6, lsl #2       @ 020EEB04 060184e0
    ldr      r0, [r0, #0x30]          @ 020EEB08 300090e5
    cmp      r0, sb                   @ 020EEB0C 090050e1
    beq      loc_020EEB20             @ 020EEB10 0200000a
    bl       obj_destroy              @ 020EEB14 a258feeb
    add      r0, r4, r6, lsl #2       @ 020EEB18 060184e0
    str      sb, [r0, #0x30]          @ 020EEB1C 309080e5
loc_020EEB20:
    add      r6, r6, #1               @ 020EEB20 016086e2
    cmp      r6, #2                   @ 020EEB24 020056e3
    blt      sub_020EEB04             @ 020EEB28 f5ffffba
    add      r7, r7, #1               @ 020EEB2C 017087e2
    cmp      r7, #5                   @ 020EEB30 050057e3
    blt      sub_020EEAFC             @ 020EEB34 f0ffffba
    pop      {r3, r4, r5, r6, r7, r8, sb, pc} @ 020EEB38 f883bde8

@ ======================================================================
@ sub_020EEB3C  [arm]  addr=0x020EEB3C size=0x28  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020EEB3C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020EEB3C f04f2de9
    sub      sp, sp, #0x5c            @ 020EEB40 5cd04de2
    ldr      r3, [pc, #0xad0]         @ 020EEB44 d03a9fe5 | ptr 0x02144A3C
    movs     sl, r1                   @ 020EEB48 01a0b0e1
    ldrh     fp, [r3]                 @ 020EEB4C b0b0d3e1
    ldrh     r7, [r3, #2]             @ 020EEB50 b270d3e1
    ldrh     r6, [r3, #4]             @ 020EEB54 b460d3e1
    ldrh     r5, [r3, #6]             @ 020EEB58 b650d3e1
    ldrh     r4, [r3, #8]             @ 020EEB5C b840d3e1
    ldrh     r1, [r3, #0xa]           @ 020EEB60 ba10d3e1

@ ======================================================================
@ memcpy_020EEB64  [thumb]  addr=0x020EEB64 size=0x870  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 0 known site(s)
@ ======================================================================
memcpy_020EEB64:
    .thumb
    push     {r4, r5, r7, lr}         @ 020EEB64 b0b5
    b        loc_020EEF04             @ 020EEB66 cde1
    .word    0xE1CD55B6          @ 020EEB68
    .word    0xE1CD45B8          @ 020EEB6C
    .word    0xE1A09000          @ 020EEB70
    .word    0xE1A08002          @ 020EEB74
    .word    0xE1CD75B2          @ 020EEB78
    .word    0xE1CD65B4          @ 020EEB7C
    .word    0xE1CD15BA          @ 020EEB80
    .word    0xE3A05010          @ 020EEB84
    .word    0xE3A0B008          @ 020EEB88
    .word    0xE3A04001          @ 020EEB8C
    .word    0x428DD05C          @ 020EEB90
    .word    0x48BD8FF0          @ 020EEB94
    .word    0xE35A0005          @ 020EEB98
    .word    0xA28DD05C          @ 020EEB9C
    .word    0xA8BD8FF0          @ 020EEBA0
    .word    0xE59900AC          @ 020EEBA4
    .word    0xE1A0620A          @ 020EEBA8
    .word    0xE080000A          @ 020EEBAC
    .word    0xE5D00012          @ 020EEBB0
    .word    0xE3A07000          @ 020EEBB4
    .word    0xE3500001          @ 020EEBB8
    .word    0x1A00003F          @ 020EEBBC
    .word    0xE289005C          @ 020EEBC0
    .word    0xE3A01009          @ 020EEBC4
    .word    0xEBFE69A6          @ 020EEBC8
    .word    0xE5990058          @ 020EEBCC
    .word    0xE1A01005          @ 020EEBD0
    .word    0xEBFEDB24          @ 020EEBD4
    .word    0xE245A011          @ 020EEBD8
    .word    0xE58DA000          @ 020EEBDC
    .word    0xE58D0004          @ 020EEBE0
    .word    0xE289005C          @ 020EEBE4
    .word    0xE1A01007          @ 020EEBE8
    .word    0xE1A02006          @ 020EEBEC
loc_020EEBF0:
    adds     r0, #7                   @ 020EEBF0 0730
    b        loc_020EEF36             @ 020EEBF2 a0e1
    .word    0xEBFE69A0          @ 020EEBF4
    .word    0xE289005C          @ 020EEBF8
    .word    0xEBFE69A8          @ 020EEBFC
    .word    0xE289005C          @ 020EEC00
    .word    0xE1A01004          @ 020EEC04
    .word    0xEBFE6996          @ 020EEC08
    .word    0xE1D830FA          @ 020EEC0C
    .word    0xE59F2A08          @ 020EEC10
    .word    0xE28900B0          @ 020EEC14
    .word    0xE1A0100B          @ 020EEC18
    .word    0xEBFCB2F3          @ 020EEC1C
    .word    0xE1A00004          @ 020EEC20
    .word    0xE28910B0          @ 020EEC24
    .word    0xE28920B8          @ 020EEC28
    .word    0xE1A03005          @ 020EEC2C
    .word    0xEBFFEBCF          @ 020EEC30
    .word    0xE58DA000          @ 020EEC34
    .word    0xE28900B8          @ 020EEC38
    .word    0xE58D0004          @ 020EEC3C
    .word    0xE289005C          @ 020EEC40
    .word    0xE3A01040          @ 020EEC44
    .word    0xE1A02006          @ 020EEC48
    .word    0xE1A03007          @ 020EEC4C
loc_020EEC50:
    ldr      r1, [r1, #0x18]          @ 020EEC50 8969
    .hword   0xEBFE              @ 020EEC52
    .word    0xE289005C          @ 020EEC54
    .word    0xEBFE6991          @ 020EEC58
    .word    0xE1D831FE          @ 020EEC5C
    .word    0xE3530000          @ 020EEC60
    .word    0xD28DD05C          @ 020EEC64
    .word    0xD8BD8FF0          @ 020EEC68
    .word    0xE59F29B0          @ 020EEC6C
    .word    0xE1A0100B          @ 020EEC70
    .word    0xE28900B0          @ 020EEC74
    .word    0xEBFCB2DC          @ 020EEC78
    .word    0xE1A00004          @ 020EEC7C
    .word    0xE1A03005          @ 020EEC80
    .word    0xE28910B0          @ 020EEC84
    .word    0xE28920B8          @ 020EEC88
    .word    0xEBFFEBB8          @ 020EEC8C
    .word    0xE1A02006          @ 020EEC90
    .word    0xE1A03007          @ 020EEC94
    .word    0xE58DA000          @ 020EEC98
    .word    0xE28940B8          @ 020EEC9C
    .word    0xE289005C          @ 020EECA0
    .word    0xE3A01058          @ 020EECA4
    .word    0xE58D4004          @ 020EECA8
    .word    0xEBFE6972          @ 020EECAC
    .word    0xE289005C          @ 020EECB0
    .word    0xEBFE697A          @ 020EECB4
    .word    0xE28DD05C          @ 020EECB8
    .word    0xE8BD8FF0          @ 020EECBC
    .word    0xE3500002          @ 020EECC0
    .word    0x1A000040          @ 020EECC4
    .word    0xE289005C          @ 020EECC8
    .word    0xE3A01009          @ 020EECCC
    .word    0xEBFE6964          @ 020EECD0
    .word    0xE3A0A011          @ 020EECD4
loc_020EECD8:
    lsls     r0, r3, #1               @ 020EECD8 5800
    b        loc_020EE810             @ 020EECDA 99e5
    .word    0xE1A0100A          @ 020EECDC
    .word    0xEBFEDAE1          @ 020EECE0
    .word    0xE24AA012          @ 020EECE4
    .word    0xE58DA000          @ 020EECE8
    .word    0xE58D0004          @ 020EECEC
    .word    0xE289005C          @ 020EECF0
    .word    0xE1A01007          @ 020EECF4
    .word    0xE1A02006          @ 020EECF8
    .word    0xE1A03007          @ 020EECFC
    .word    0xEBFE695D          @ 020EED00
    .word    0xE289005C          @ 020EED04
    .word    0xEBFE6965          @ 020EED08
    .word    0xE289005C          @ 020EED0C
    .word    0xE1A01004          @ 020EED10
    .word    0xEBFE6953          @ 020EED14
    .word    0xE1D830FC          @ 020EED18
    .word    0xE59F2904          @ 020EED1C
    .word    0xE28900B0          @ 020EED20
    .word    0xE1A0100B          @ 020EED24
    .word    0xEBFCB2B0          @ 020EED28
    .word    0xE1A00004          @ 020EED2C
    .word    0xE28910B0          @ 020EED30
    .word    0xE28920B8          @ 020EED34
    .word    0xE1A03005          @ 020EED38
    .word    0xEBFFEB8C          @ 020EED3C
    .word    0xE58DA000          @ 020EED40
    .word    0xE28900B8          @ 020EED44
    .word    0xE58D0004          @ 020EED48
    .word    0xE289005C          @ 020EED4C
    .word    0xE3A01040          @ 020EED50
    .word    0xE1A02006          @ 020EED54
    .word    0xE1A03007          @ 020EED58
    .word    0xEBFE6946          @ 020EED5C
    .word    0xE289005C          @ 020EED60
    .word    0xEBFE694E          @ 020EED64
    .word    0xE1D832F0          @ 020EED68
    .word    0xE3530000          @ 020EED6C
    .word    0xD28DD05C          @ 020EED70
    .word    0xD8BD8FF0          @ 020EED74
    .word    0xE59F28AC          @ 020EED78
    .word    0xE1A0100B          @ 020EED7C
    .word    0xE28900B0          @ 020EED80
    .word    0xEBFCB299          @ 020EED84
    .word    0xE1A00004          @ 020EED88
    .word    0xE1A03005          @ 020EED8C
    .word    0xE28910B0          @ 020EED90
    .word    0xE28920B8          @ 020EED94
    .word    0xEBFFEB75          @ 020EED98
    .word    0xE1A02006          @ 020EED9C
    .word    0xE1A03007          @ 020EEDA0
    .word    0xE58DA000          @ 020EEDA4
    .word    0xE28940B8          @ 020EEDA8
    .word    0xE289005C          @ 020EEDAC
    .word    0xE3A01058          @ 020EEDB0
    .word    0xE58D4004          @ 020EEDB4
    .word    0xEBFE692F          @ 020EEDB8
    .word    0xE289005C          @ 020EEDBC
    .word    0xEBFE6937          @ 020EEDC0
    .word    0xE28DD05C          @ 020EEDC4
    .word    0xE8BD8FF0          @ 020EEDC8
    .word    0xE3500003          @ 020EEDCC
    .word    0x1A000040          @ 020EEDD0
    .word    0xE289005C          @ 020EEDD4
    .word    0xE3A01009          @ 020EEDD8
    .word    0xEBFE6921          @ 020EEDDC
    .word    0xE3A0A012          @ 020EEDE0
    .word    0xE5990058          @ 020EEDE4
    .word    0xE1A0100A          @ 020EEDE8
    .word    0xEBFEDA9E          @ 020EEDEC
    .word    0xE24AA013          @ 020EEDF0
    .word    0xE58DA000          @ 020EEDF4
    .word    0xE58D0004          @ 020EEDF8
    .word    0xE289005C          @ 020EEDFC
    .word    0xE1A01007          @ 020EEE00
    .word    0xE1A02006          @ 020EEE04
    .word    0xE1A03007          @ 020EEE08
    .word    0xEBFE691A          @ 020EEE0C
    .word    0xE289005C          @ 020EEE10
    .word    0xEBFE6922          @ 020EEE14
    .word    0xE289005C          @ 020EEE18
    .word    0xE1A01004          @ 020EEE1C
    .word    0xEBFE6910          @ 020EEE20
    .word    0xE1D830FE          @ 020EEE24
    .word    0xE59F2800          @ 020EEE28
    .word    0xE28900B0          @ 020EEE2C
    .word    0xE1A0100B          @ 020EEE30
    .word    0xEBFCB26D          @ 020EEE34
    .word    0xE1A00004          @ 020EEE38
    .word    0xE28910B0          @ 020EEE3C
    .word    0xE28920B8          @ 020EEE40
    .word    0xE1A03005          @ 020EEE44
    .word    0xEBFFEB49          @ 020EEE48
    .word    0xE58DA000          @ 020EEE4C
    .word    0xE28900B8          @ 020EEE50
    .word    0xE58D0004          @ 020EEE54
    .word    0xE289005C          @ 020EEE58
    .word    0xE3A01040          @ 020EEE5C
    .word    0xE1A02006          @ 020EEE60
    .word    0xE1A03007          @ 020EEE64
    .word    0xEBFE6903          @ 020EEE68
    .word    0xE289005C          @ 020EEE6C
    .word    0xEBFE690B          @ 020EEE70
    .word    0xE1D832F2          @ 020EEE74
    .word    0xE3530000          @ 020EEE78
    .word    0xD28DD05C          @ 020EEE7C
    .word    0xD8BD8FF0          @ 020EEE80
    .word    0xE59F27A8          @ 020EEE84
    .word    0xE1A0100B          @ 020EEE88
    .word    0xE28900B0          @ 020EEE8C
    .word    0xEBFCB256          @ 020EEE90
    .word    0xE1A00004          @ 020EEE94
    .word    0xE1A03005          @ 020EEE98
    .word    0xE28910B0          @ 020EEE9C
    .word    0xE28920B8          @ 020EEEA0
    .word    0xEBFFEB32          @ 020EEEA4
    .word    0xE1A02006          @ 020EEEA8
    .word    0xE1A03007          @ 020EEEAC
    .word    0xE58DA000          @ 020EEEB0
    .word    0xE28940B8          @ 020EEEB4
loc_020EEEB8:
    lsls     r4, r3, #1               @ 020EEEB8 5c00
    b        loc_020EF3D0             @ 020EEEBA 89e2
    .word    0xE3A01058          @ 020EEEBC
    .word    0xE58D4004          @ 020EEEC0
    .word    0xEBFE68EC          @ 020EEEC4
    .word    0xE289005C          @ 020EEEC8
    .word    0xEBFE68F4          @ 020EEECC
    .word    0xE28DD05C          @ 020EEED0
    .word    0xE8BD8FF0          @ 020EEED4
    .word    0xE3500004          @ 020EEED8
    .word    0x1A000030          @ 020EEEDC
    .word    0xE289005C          @ 020EEEE0
    .word    0xE3A01009          @ 020EEEE4
    .word    0xEBFE68DE          @ 020EEEE8
    .word    0xE3A04013          @ 020EEEEC
    .word    0xE5990058          @ 020EEEF0
    .word    0xE1A01004          @ 020EEEF4
    .word    0xEBFEDA5B          @ 020EEEF8
    .word    0xE2441014          @ 020EEEFC
    .word    0xE58D1000          @ 020EEF00
loc_020EEF04:
    movs     r4, r0                   @ 020EEF04 0400
    b        loc_020EEA24             @ 020EEF06 8de5
    .word    0xE1A01007          @ 020EEF08
    .word    0xE1A03007          @ 020EEF0C
    .word    0xE289005C          @ 020EEF10
    .word    0xE1A02006          @ 020EEF14
    .word    0xEBFE68D7          @ 020EEF18
    .word    0xE289005C          @ 020EEF1C
    .word    0xEBFE68DF          @ 020EEF20
    .word    0xE289005C          @ 020EEF24
    .word    0xE3A01001          @ 020EEF28
    .word    0xEBFE68CD          @ 020EEF2C
    .word    0xE1D831F2          @ 020EEF30
    .hword   0x41F4              @ 020EEF34
loc_020EEF36:
    b        loc_020EF2EA             @ 020EEF36 d8e1
    .word    0xE3530000          @ 020EEF38
    .word    0xBA000001          @ 020EEF3C
    .word    0xE59F26F0          @ 020EEF40
    .word    0xEA000000          @ 020EEF44
    .word    0xE59F26EC          @ 020EEF48
    .word    0xE28900B0          @ 020EEF4C
    .word    0xE1A0100B          @ 020EEF50
    .word    0xE58D4000          @ 020EEF54
    .word    0xEBFCB224          @ 020EEF58
    .word    0xE1A03005          @ 020EEF5C
    .word    0xE28910B0          @ 020EEF60
    .word    0xE28920B8          @ 020EEF64
    .word    0xE3A00001          @ 020EEF68
    .word    0xEBFFEB00          @ 020EEF6C
    .word    0xE2450011          @ 020EEF70
    .word    0xE58D0000          @ 020EEF74
    .word    0xE28940B8          @ 020EEF78
    .word    0xE1A02006          @ 020EEF7C
    .word    0xE289005C          @ 020EEF80
    .word    0xE3A01040          @ 020EEF84
    .word    0xE3A03000          @ 020EEF88
    .word    0xE58D4004          @ 020EEF8C
    .word    0xEBFE68B9          @ 020EEF90
    .word    0xE289005C          @ 020EEF94
    .word    0xEBFE68C1          @ 020EEF98
    .word    0xE28DD05C          @ 020EEF9C
    .word    0xE8BD8FF0          @ 020EEFA0
    .word    0xE3500005          @ 020EEFA4
    .word    0x1A000029          @ 020EEFA8
    .word    0xE289005C          @ 020EEFAC
    .word    0xE3A01009          @ 020EEFB0
    .word    0xEBFE68AB          @ 020EEFB4
    .word    0xE3A05014          @ 020EEFB8
    .word    0xE5990058          @ 020EEFBC
    .word    0xE1A01005          @ 020EEFC0
    .word    0xEBFEDA28          @ 020EEFC4
    .word    0xE2455015          @ 020EEFC8
    .word    0xE58D5000          @ 020EEFCC
    .word    0xE58D0004          @ 020EEFD0
    .word    0xE289005C          @ 020EEFD4
    .word    0xE1A01007          @ 020EEFD8
    .word    0xE1A02006          @ 020EEFDC
    .word    0xE1A03007          @ 020EEFE0
    .word    0xEBFE68A4          @ 020EEFE4
    .word    0xE289005C          @ 020EEFE8
    .word    0xEBFE68AC          @ 020EEFEC
    .word    0xE289005C          @ 020EEFF0
    .word    0xE1A01004          @ 020EEFF4
    .word    0xEBFE689A          @ 020EEFF8
    .word    0xE1D830F0          @ 020EEFFC
    .word    0xE59F2638          @ 020EF000
    .word    0xE28900B0          @ 020EF004
    .word    0xE1A0100B          @ 020EF008
    .word    0xEBFCB1F7          @ 020EF00C
    .word    0xE1A00004          @ 020EF010
    .word    0xE28910B0          @ 020EF014
    .word    0xE28920B8          @ 020EF018
    .word    0xE3A03010          @ 020EF01C
    .word    0xEBFFEAD3          @ 020EF020
    .word    0xE58D5000          @ 020EF024
    .word    0xE28900B8          @ 020EF028
    .word    0xE58D0004          @ 020EF02C
    .word    0xE1A02006          @ 020EF030
    .word    0xE1A03007          @ 020EF034
    .word    0xE289005C          @ 020EF038
    .word    0xE3A01040          @ 020EF03C
    .word    0xEBFE688D          @ 020EF040
    .word    0xE289005C          @ 020EF044
    .word    0xEBFE6895          @ 020EF048
    .word    0xE28DD05C          @ 020EF04C
    .word    0xE8BD8FF0          @ 020EF050
    .word    0xE3500006          @ 020EF054
    .word    0x1A00002E          @ 020EF058
    .word    0xE289005C          @ 020EF05C
    .word    0xE3A01009          @ 020EF060
    .word    0xEBFE687F          @ 020EF064
    .word    0xE3A04015          @ 020EF068
    .word    0xE5990058          @ 020EF06C
    .word    0xE1A01004          @ 020EF070
    .word    0xEBFED9FC          @ 020EF074
    .word    0xE2441016          @ 020EF078
    .word    0xE58D1000          @ 020EF07C
    .word    0xE58D0004          @ 020EF080
    .word    0xE1A01007          @ 020EF084
    .word    0xE1A03007          @ 020EF088
    .word    0xE289005C          @ 020EF08C
    .word    0xE1A02006          @ 020EF090
    .word    0xEBFE6878          @ 020EF094
    .word    0xE289005C          @ 020EF098
    .word    0xEBFE6880          @ 020EF09C
    .word    0xE289005C          @ 020EF0A0
    .word    0xE3A01001          @ 020EF0A4
    .word    0xEBFE686E          @ 020EF0A8
    .word    0xE1D831F0          @ 020EF0AC
    .word    0xE3530000          @ 020EF0B0
    .word    0xDA000001          @ 020EF0B4
    .word    0xE59F2584          @ 020EF0B8
    .word    0xEA000000          @ 020EF0BC
    .word    0xE59F2580          @ 020EF0C0
    .word    0xE28900B0          @ 020EF0C4
    .word    0xE1A0100B          @ 020EF0C8
    .word    0xEBFCB1C7          @ 020EF0CC
    .word    0xE1A03005          @ 020EF0D0
    .word    0xE28910B0          @ 020EF0D4
    .word    0xE28920B8          @ 020EF0D8
    .word    0xE3A00003          @ 020EF0DC
    .word    0xEBFFEAA3          @ 020EF0E0
    .word    0xE2450011          @ 020EF0E4
    .word    0xE58D0000          @ 020EF0E8
    .word    0xE28940B8          @ 020EF0EC
    .word    0xE1A02006          @ 020EF0F0
    .word    0xE289005C          @ 020EF0F4
    .word    0xE3A01040          @ 020EF0F8
    .word    0xE3A03000          @ 020EF0FC
    .word    0xE58D4004          @ 020EF100
    .word    0xEBFE685C          @ 020EF104
    .word    0xE289005C          @ 020EF108
    .word    0xEBFE6864          @ 020EF10C
    .word    0xE28DD05C          @ 020EF110
    .word    0xE8BD8FF0          @ 020EF114
    .word    0xE3500007          @ 020EF118
    .word    0x1A000061          @ 020EF11C
    .word    0xE289005C          @ 020EF120
    .word    0xE3A01009          @ 020EF124
    .word    0xEBFE684E          @ 020EF128
    .word    0xE3A05019          @ 020EF12C
    .word    0xE5990058          @ 020EF130
    .word    0xE1A01005          @ 020EF134
    .word    0xEBFED9CB          @ 020EF138
    .word    0xE245101A          @ 020EF13C
    .word    0xE58D1000          @ 020EF140
    .word    0xE58D0004          @ 020EF144
    .word    0xE289005C          @ 020EF148
    .word    0xE1A01007          @ 020EF14C
    .word    0xE1A02006          @ 020EF150
    .word    0xE1A03007          @ 020EF154
    .word    0xEBFE6847          @ 020EF158
    .word    0xE289005C          @ 020EF15C
    .word    0xEBFE684F          @ 020EF160
    .word    0xE289005C          @ 020EF164
    .word    0xE1A01004          @ 020EF168
    .word    0xE2875040          @ 020EF16C
    .word    0xEBFE683C          @ 020EF170
    .word    0xE3A00061          @ 020EF174
    .word    0xE58D002C          @ 020EF178
    .word    0xE59900AC          @ 020EF17C
    .word    0xE1D811D6          @ 020EF180
    .word    0xE5D0200F          @ 020EF184
    .word    0xE3510000          @ 020EF188
    .word    0xE5CD2044          @ 020EF18C
    .word    0xE5D0200E          @ 020EF190
    .word    0xE5CD2045          @ 020EF194
    .word    0xBA00001D          @ 020EF198
    .word    0xE3510005          @ 020EF19C
    .word    0xCA00001B          @ 020EF1A0
    .word    0xE1D010F8          @ 020EF1A4
    .word    0xE1D821D6          @ 020EF1A8
    .word    0xE1A01181          @ 020EF1AC
    .word    0xE2811010          @ 020EF1B0
    .word    0xE0851001          @ 020EF1B4
loc_020EF1B8:
    asrs     r0, r6, #0x20            @ 020EF1B8 3010
    b        loc_020EECD8             @ 020EF1BA 8de5
    .word    0xE1D010FA          @ 020EF1BC
    .word    0xE1A03082          @ 020EF1C0
    .word    0xE1A01181          @ 020EF1C4
    .word    0xE2811038          @ 020EF1C8
    .word    0xE0861001          @ 020EF1CC
    .word    0xE58D1034          @ 020EF1D0
    .word    0xE5901000          @ 020EF1D4
    .word    0xE3510000          @ 020EF1D8
    .word    0xE28D102C          @ 020EF1DC
    .word    0xE58D1000          @ 020EF1E0
    .word    0xE5D0000D          @ 020EF1E4
    .word    0xE28D1050          @ 020EF1E8
    .word    0x11A07004          @ 020EF1EC
    .word    0xE2802004          @ 020EF1F0
    .word    0xE19100F3          @ 020EF1F4
    .word    0xE1A01007          @ 020EF1F8
    .word    0xE20220FF          @ 020EF1FC
    .word    0xE3A03000          @ 020EF200
    .word    0xEBFE55E8          @ 020EF204
    .word    0xE089118A          @ 020EF208
    .word    0xE5810030          @ 020EF20C
    .word    0xE2855010          @ 020EF210
    .word    0xE1D801D7          @ 020EF214
    .word    0xE3500000          @ 020EF218
    .word    0xB28DD05C          @ 020EF21C
    .word    0xB8BD8FF0          @ 020EF220
    .word    0xE3500005          @ 020EF224
    .word    0xC28DD05C          @ 020EF228
    .word    0xC8BD8FF0          @ 020EF22C
    .word    0xE59900AC          @ 020EF230
    .word    0xE1D821D7          @ 020EF234
    .word    0xE1D010F8          @ 020EF238
    .word    0xE28D302C          @ 020EF23C
    .word    0xE1A04082          @ 020EF240
    .word    0xE1A01181          @ 020EF244
    .word    0xE2811010          @ 020EF248
    .word    0xE0851001          @ 020EF24C
    .word    0xE58D1030          @ 020EF250
    .word    0xE1D010FA          @ 020EF254
    .word    0xE1A01181          @ 020EF258
    .word    0xE2811038          @ 020EF25C
    .word    0xE0861001          @ 020EF260
    .word    0xE58D1034          @ 020EF264
    .word    0xE5901000          @ 020EF268
    .word    0xE58D3000          @ 020EF26C
    .word    0xE5D0000D          @ 020EF270
    .word    0xE28D3050          @ 020EF274
    .word    0xE3510000          @ 020EF278
    .word    0xE2802004          @ 020EF27C
    .word    0xE19300F4          @ 020EF280
    .word    0x03A01000          @ 020EF284
    .word    0x13A01001          @ 020EF288
    .word    0xE20220FF          @ 020EF28C
    .word    0xE3A03000          @ 020EF290
    .word    0xEBFE55C4          @ 020EF294
    .word    0xE089118A          @ 020EF298
    .word    0xE5810034          @ 020EF29C
    .word    0xE28DD05C          @ 020EF2A0
    .word    0xE8BD8FF0          @ 020EF2A4
    .word    0xE3500008          @ 020EF2A8
    .word    0x1A000061          @ 020EF2AC
    .word    0xE289005C          @ 020EF2B0
    .word    0xE3A01009          @ 020EF2B4
    .word    0xEBFE67EA          @ 020EF2B8
    .word    0xE3A0501A          @ 020EF2BC
    .word    0xE5990058          @ 020EF2C0
    .word    0xE1A01005          @ 020EF2C4
    .word    0xEBFED967          @ 020EF2C8
    .word    0xE245101B          @ 020EF2CC
    .word    0xE58D1000          @ 020EF2D0
    .word    0xE58D0004          @ 020EF2D4
    .word    0xE289005C          @ 020EF2D8
    .word    0xE1A01007          @ 020EF2DC
    .word    0xE1A02006          @ 020EF2E0
    .word    0xE1A03007          @ 020EF2E4
    .word    0xEBFE67E3          @ 020EF2E8
    .word    0xE289005C          @ 020EF2EC
    .word    0xEBFE67EB          @ 020EF2F0
    .word    0xE289005C          @ 020EF2F4
    .word    0xE1A01004          @ 020EF2F8
    .word    0xE2875040          @ 020EF2FC
    .word    0xEBFE67D8          @ 020EF300
    .word    0xE3A00061          @ 020EF304
    .word    0xE58D0008          @ 020EF308
    .word    0xE59900AC          @ 020EF30C
    .word    0xE1D811D8          @ 020EF310
    .word    0xE5D0200F          @ 020EF314
    .word    0xE3510000          @ 020EF318
    .word    0xE5CD2020          @ 020EF31C
    .word    0xE5D0200E          @ 020EF320
    .word    0xE5CD2021          @ 020EF324
    .word    0xBA00001D          @ 020EF328
    .word    0xE3510005          @ 020EF32C
    .word    0xCA00001B          @ 020EF330
    .word    0xE1D010F8          @ 020EF334
    .word    0xE1D821D8          @ 020EF338
    .word    0xE1A01181          @ 020EF33C
    .word    0xE2811010          @ 020EF340
    .word    0xE0851001          @ 020EF344
    .word    0xE58D100C          @ 020EF348
    .word    0xE1D010FA          @ 020EF34C
    .word    0xE1A03082          @ 020EF350
    .word    0xE1A01181          @ 020EF354
    .word    0xE2811038          @ 020EF358
    .word    0xE0861001          @ 020EF35C
    .word    0xE58D1010          @ 020EF360
    .word    0xE5901000          @ 020EF364
    .word    0xE3510000          @ 020EF368
    .word    0xE28D1008          @ 020EF36C
    .word    0xE58D1000          @ 020EF370
    .word    0xE5D0000D          @ 020EF374
    .word    0xE28D1050          @ 020EF378
    .word    0x11A07004          @ 020EF37C
    .word    0xE2802004          @ 020EF380
    .word    0xE19100F3          @ 020EF384
    .word    0xE1A01007          @ 020EF388
    .word    0xE20220FF          @ 020EF38C
    .word    0xE3A03000          @ 020EF390
    .word    0xEBFE5584          @ 020EF394
    .word    0xE089118A          @ 020EF398
    .word    0xE5810030          @ 020EF39C
    .word    0xE2855010          @ 020EF3A0
    .word    0xE1D801D9          @ 020EF3A4
    .word    0xE3500000          @ 020EF3A8
    .word    0xB28DD05C          @ 020EF3AC
    .word    0xB8BD8FF0          @ 020EF3B0
    .word    0xE3500005          @ 020EF3B4
    .word    0xC28DD05C          @ 020EF3B8
    .word    0xC8BD8FF0          @ 020EF3BC
    .word    0xE59900AC          @ 020EF3C0
    .word    0xE1D821D9          @ 020EF3C4
    .word    0xE1D010F8          @ 020EF3C8
    .word    0xE28D3008          @ 020EF3CC
loc_020EF3D0:
    lsls     r2, r0                   @ 020EF3D0 8240
    b        loc_020EF716             @ 020EF3D2 a0e1

