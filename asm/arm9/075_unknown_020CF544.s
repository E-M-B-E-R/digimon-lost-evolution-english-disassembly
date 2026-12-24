@ FILE 075_unknown_020CF544.s  addr=0x020CF544-0x020D126C  category=unknown
@ Mostly: Game/library logic not yet identified; grouped by address proximity. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ sub_020CF544  [arm]  addr=0x020CF544 size=0x1C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 11 known site(s)
@ ======================================================================
sub_020CF544:
    .arm
    cmp      r0, #0x23                @ 020CF544 230050e3
    ldrlo    r2, [pc, #0xc]           @ 020CF548 0c209f35 | ptr 0x0215AB08
    movhs    r0, #0                   @ 020CF54C 0000a023
    movlo    r1, #0x18                @ 020CF550 1810a033
    mlalo    r0, r1, r0, r2           @ 020CF554 91202030
    bx       lr                       @ 020CF558 1eff2fe1
    .word    0x0215AB08          @ 020CF55C

@ ======================================================================
@ sub_020CF560  [arm]  addr=0x020CF560 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF580
@   - Called from 3 known site(s)
@ ======================================================================
sub_020CF560:
    .arm
    push     {r4, r5, r6, lr}         @ 020CF560 70402de9
    movs     r5, r1                   @ 020CF564 0150b0e1
    mov      r4, r2                   @ 020CF568 0240a0e1
    bmi      loc_020CF578             @ 020CF56C 0100004a
    cmp      r5, #5                   @ 020CF570 050055e3
    blt      sub_020CF580             @ 020CF574 010000ba
loc_020CF578:
    mov      r0, #0                   @ 020CF578 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020CF57C 7080bde8

@ ======================================================================
@ sub_020CF580  [arm]  addr=0x020CF580 size=0x80  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020CF544
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF580:
    .arm
    cmp      r4, #6                   @ 020CF580 060054e3
    movhs    r0, #0                   @ 020CF584 0000a023
    pophs    {r4, r5, r6, pc}         @ 020CF588 7080bd28
    bl       sub_020CF544             @ 020CF58C ecffffeb
    cmp      r0, #0                   @ 020CF590 000050e3
    ldrne    r2, [r0]                 @ 020CF594 00209015
    cmpne    r2, #0                   @ 020CF598 00005213
    moveq    r0, #0                   @ 020CF59C 0000a003
    popeq    {r4, r5, r6, pc}         @ 020CF5A0 7080bd08
    ldrsb    r3, [r2, #2]             @ 020CF5A4 d230d2e1
    mov      r1, #0                   @ 020CF5A8 0010a0e3
    sub      r0, r1, #1               @ 020CF5AC 010041e2
    cmp      r3, r0                   @ 020CF5B0 000053e1
    beq      loc_020CF5F8             @ 020CF5B4 0f00000a
    mov      r3, #0xc                 @ 020CF5B8 0c30a0e3
    mvn      ip, #0                   @ 020CF5BC 00c0e0e3
    mov      lr, r3                   @ 020CF5C0 03e0a0e1
loc_020CF5C4:
    mul      r0, r1, lr               @ 020CF5C4 910e00e0
    ldrsb    r6, [r2, r0]             @ 020CF5C8 d06092e1
    add      r0, r2, r0               @ 020CF5CC 000082e0
    cmp      r5, r6                   @ 020CF5D0 060055e1
    bne      loc_020CF5E4             @ 020CF5D4 0200001a
    ldrsb    r6, [r0, #1]             @ 020CF5D8 d160d0e1
    cmp      r4, r6                   @ 020CF5DC 060054e1
    popeq    {r4, r5, r6, pc}         @ 020CF5E0 7080bd08
loc_020CF5E4:
    add      r1, r1, #1               @ 020CF5E4 011081e2
    mla      r0, r1, r3, r2           @ 020CF5E8 912320e0
    ldrsb    r0, [r0, #2]             @ 020CF5EC d200d0e1
    cmp      r0, ip                   @ 020CF5F0 0c0050e1
    bne      loc_020CF5C4             @ 020CF5F4 f2ffff1a
loc_020CF5F8:
    mov      r0, #0                   @ 020CF5F8 0000a0e3
    pop      {r4, r5, r6, pc}         @ 020CF5FC 7080bde8

@ ======================================================================
@ sub_020CF600  [arm]  addr=0x020CF600 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF600:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020CF600 f0412de9
    mov      r5, r1                   @ 020CF604 0150a0e1
    ldrh     r1, [r5, #0xa]           @ 020CF608 ba10d5e1
    mov      r6, r0                   @ 020CF60C 0060a0e1
    mov      r4, r2                   @ 020CF610 0240a0e1
    tst      r1, #0x1f                @ 020CF614 1f0011e3
    beq      loc_020CF66C             @ 020CF618 1300000a
    mov      r7, #1                   @ 020CF61C 0170a0e3
    mov      r8, #0                   @ 020CF620 0080a0e3

@ ======================================================================
@ sub_020CF624  [arm]  addr=0x020CF624 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF560, sub_020CF624
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF624:
    .arm
    ldrh     r0, [r5, #0xa]           @ 020CF624 ba00d5e1
    tst      r0, r7                   @ 020CF628 070010e1
    beq      loc_020CF65C             @ 020CF62C 0a00000a
    ldrsb    r2, [r5, #1]             @ 020CF630 d120d5e1
    mov      r0, r6                   @ 020CF634 0600a0e1
    mov      r1, r8                   @ 020CF638 0810a0e1
    sub      r2, r2, #1               @ 020CF63C 012042e2
    bl       sub_020CF560             @ 020CF640 c6ffffeb
    cmp      r0, #0                   @ 020CF644 000050e3
    beq      loc_020CF65C             @ 020CF648 0300000a
    cmp      r4, #0                   @ 020CF64C 000054e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020CF650 f081bd08
    cmp      r4, r0                   @ 020CF654 000054e1
    popne    {r4, r5, r6, r7, r8, pc} @ 020CF658 f081bd18
loc_020CF65C:
    add      r8, r8, #1               @ 020CF65C 018088e2
    cmp      r8, #5                   @ 020CF660 050058e3
    lsl      r7, r7, #1               @ 020CF664 8770a0e1
    blt      sub_020CF624             @ 020CF668 edffffba
loc_020CF66C:
    ldrh     r0, [r5, #0xa]           @ 020CF66C ba00d5e1
    tst      r0, #0x800               @ 020CF670 020b10e3
    beq      loc_020CF6A4             @ 020CF674 0a00000a
    ldrsb    r1, [r5]                 @ 020CF678 d010d5e1
    ldrsb    r2, [r5, #1]             @ 020CF67C d120d5e1
    mov      r0, r6                   @ 020CF680 0600a0e1
    add      r1, r1, #1               @ 020CF684 011081e2
    bl       sub_020CF560             @ 020CF688 b4ffffeb
    cmp      r0, #0                   @ 020CF68C 000050e3
    beq      loc_020CF6A4             @ 020CF690 0300000a
    cmp      r4, #0                   @ 020CF694 000054e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020CF698 f081bd08
    cmp      r4, r0                   @ 020CF69C 000054e1
    popne    {r4, r5, r6, r7, r8, pc} @ 020CF6A0 f081bd18
loc_020CF6A4:
    ldrh     r0, [r5, #0xa]           @ 020CF6A4 ba00d5e1
    tst      r0, #0x3e0               @ 020CF6A8 3e0e10e3
    beq      loc_020CF700             @ 020CF6AC 1300000a
    mov      r7, #0x20                @ 020CF6B0 2070a0e3
    mov      r8, #0                   @ 020CF6B4 0080a0e3

@ ======================================================================
@ sub_020CF6B8  [arm]  addr=0x020CF6B8 size=0x88  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF560, sub_020CF6B8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF6B8:
    .arm
    ldrh     r0, [r5, #0xa]           @ 020CF6B8 ba00d5e1
    tst      r0, r7                   @ 020CF6BC 070010e1
    beq      loc_020CF6F0             @ 020CF6C0 0a00000a
    ldrsb    r2, [r5, #1]             @ 020CF6C4 d120d5e1
    mov      r0, r6                   @ 020CF6C8 0600a0e1
    mov      r1, r8                   @ 020CF6CC 0810a0e1
    add      r2, r2, #1               @ 020CF6D0 012082e2
    bl       sub_020CF560             @ 020CF6D4 a1ffffeb
    cmp      r0, #0                   @ 020CF6D8 000050e3
    beq      loc_020CF6F0             @ 020CF6DC 0300000a
    cmp      r4, #0                   @ 020CF6E0 000054e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020CF6E4 f081bd08
    cmp      r4, r0                   @ 020CF6E8 000054e1
    popne    {r4, r5, r6, r7, r8, pc} @ 020CF6EC f081bd18
loc_020CF6F0:
    add      r8, r8, #1               @ 020CF6F0 018088e2
    cmp      r8, #5                   @ 020CF6F4 050058e3
    lsl      r7, r7, #1               @ 020CF6F8 8770a0e1
    blt      sub_020CF6B8             @ 020CF6FC edffffba
loc_020CF700:
    ldrh     r0, [r5, #0xa]           @ 020CF700 ba00d5e1
    tst      r0, #0x400               @ 020CF704 010b10e3
    beq      loc_020CF738             @ 020CF708 0a00000a
    ldrsb    r1, [r5]                 @ 020CF70C d010d5e1
    ldrsb    r2, [r5, #1]             @ 020CF710 d120d5e1
    mov      r0, r6                   @ 020CF714 0600a0e1
    sub      r1, r1, #1               @ 020CF718 011041e2
    bl       sub_020CF560             @ 020CF71C 8fffffeb
    cmp      r0, #0                   @ 020CF720 000050e3
    beq      loc_020CF738             @ 020CF724 0300000a
    cmp      r4, #0                   @ 020CF728 000054e3
    popeq    {r4, r5, r6, r7, r8, pc} @ 020CF72C f081bd08
    cmp      r4, r0                   @ 020CF730 000054e1
    popne    {r4, r5, r6, r7, r8, pc} @ 020CF734 f081bd18
loc_020CF738:
    mov      r0, #0                   @ 020CF738 0000a0e3
    pop      {r4, r5, r6, r7, r8, pc} @ 020CF73C f081bde8

@ ======================================================================
@ sub_020CF740  [arm]  addr=0x020CF740 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0201981C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CF740:
    .arm
    push     {r3, lr}                 @ 020CF740 08402de9
    cmp      r0, #0                   @ 020CF744 000050e3
    moveq    r0, #0                   @ 020CF748 0000a003
    popeq    {r3, pc}                 @ 020CF74C 0880bd08
    ldrh     r1, [r0, #0xa]           @ 020CF750 ba10d0e1
    ldr      r0, [pc, #8]             @ 020CF754 08009fe5
    and      r0, r1, r0               @ 020CF758 000001e0
    bl       sub_0201981C             @ 020CF75C 2e28fdeb
    pop      {r3, pc}                 @ 020CF760 0880bde8
    .word    0x00000FFF          @ 020CF764

@ ======================================================================
@ sub_020CF768  [arm]  addr=0x020CF768 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020CF790, thunk_020CF798
@   - Called from 4 known site(s)
@ ======================================================================
sub_020CF768:
    .arm
    cmp      r0, #1                   @ 020CF768 010050e3
    moveq    r0, #0                   @ 020CF76C 0000a003
    bxeq     lr                       @ 020CF770 1eff2f01
    cmp      r0, #0x64                @ 020CF774 640050e3
    ldreq    r0, [pc, #0x24]          @ 020CF778 24009f05
    bxeq     lr                       @ 020CF77C 1eff2f01
    cmp      r0, #1                   @ 020CF780 010050e3
    blt      thunk_020CF790           @ 020CF784 010000ba
    cmp      r0, #0x64                @ 020CF788 640050e3
    ble      thunk_020CF798           @ 020CF78C 010000da

@ ======================================================================
@ thunk_020CF790  [arm]  addr=0x020CF790 size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CF790:
    .arm
    mov      r0, #0                   @ 020CF790 0000a0e3
    bx       lr                       @ 020CF794 1eff2fe1

@ ======================================================================
@ thunk_020CF798  [arm]  addr=0x020CF798 size=0x14  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020CF798:
    .arm
    ldr      r1, [pc, #8]             @ 020CF798 08109fe5 | ptr 0x0214229C
    ldr      r0, [r1, r0, lsl #2]     @ 020CF79C 000191e7
    bx       lr                       @ 020CF7A0 1eff2fe1
    .word    0x000F423F          @ 020CF7A4
    .word    0x0214229C          @ 020CF7A8

@ ======================================================================
@ sub_020CF7AC  [arm]  addr=0x020CF7AC size=0x2C  category=unknown
@   - References strings: "fffffdjegffdfjfefdgfjffdgffjedffefjd"
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF7AC:
    .arm
    cmp      r0, #6                   @ 020CF7AC 060050e3
    movhs    r0, #0                   @ 020CF7B0 0000a023
    bxhs     lr                       @ 020CF7B4 1eff2f21
    cmp      r1, #6                   @ 020CF7B8 060051e3
    ldrlo    r3, [pc, #0x10]          @ 020CF7BC 10309f35 | string "fffffdjegffdfjfefdgfjffdgffjedffefjd"
    movhs    r0, #0                   @ 020CF7C0 0000a023
    movlo    r2, #6                   @ 020CF7C4 0620a033
    mlalo    r2, r0, r2, r3           @ 020CF7C8 90322230
    ldrblo   r0, [r1, r2]             @ 020CF7CC 0200d137
    bx       lr                       @ 020CF7D0 1eff2fe1
    .word    0x02142233          @ 020CF7D4 | ptr to string "fffffdjegffdfjfefdgfjffdgffjedffefjd"

@ ======================================================================
@ sub_020CF7D8  [arm]  addr=0x020CF7D8 size=0x44  category=unknown
@   - References strings: "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdffff"
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF7D8:
    .arm
    cmp      r0, #6                   @ 020CF7D8 060050e3
    movhs    r0, #0                   @ 020CF7DC 0000a023
    bxhs     lr                       @ 020CF7E0 1eff2f21
    cmp      r1, #6                   @ 020CF7E4 060051e3
    ldrlo    r3, [pc, #0x10]          @ 020CF7E8 10309f35 | string "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdfffffdjegffd"
    movhs    r0, #0                   @ 020CF7EC 0000a023
    movlo    r2, #6                   @ 020CF7F0 0620a033
    mlalo    r2, r0, r2, r3           @ 020CF7F4 90322230
    ldrblo   r0, [r1, r2]             @ 020CF7F8 0200d137
    bx       lr                       @ 020CF7FC 1eff2fe1
    .word    0x0214220F          @ 020CF800 | ptr to string "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdfffffdjegffd"
    .word    0xE3500007          @ 020CF804
    .word    0x359F1008          @ 020CF808
    .word    0x23A00000          @ 020CF80C
    .word    0x37D10000          @ 020CF810
    .word    0xE12FFF1E          @ 020CF814
    .word    0x021421E4          @ 020CF818

@ ======================================================================
@ sub_020CF81C  [arm]  addr=0x020CF81C size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF81C:
    .arm
    cmp      r0, #6                   @ 020CF81C 060050e3
    movhs    r0, #0                   @ 020CF820 0000a023
    bxhs     lr                       @ 020CF824 1eff2f21
    cmp      r1, #6                   @ 020CF828 060051e3
    ldrlo    r3, [pc, #0x10]          @ 020CF82C 10309f35 | ptr 0x021421EB
    movhs    r0, #0                   @ 020CF830 0000a023
    movlo    r2, #6                   @ 020CF834 0620a033
    mlalo    r2, r0, r2, r3           @ 020CF838 90322230
    ldrblo   r0, [r1, r2]             @ 020CF83C 0200d137
    bx       lr                       @ 020CF840 1eff2fe1
    .word    0x021421EB          @ 020CF844

@ ======================================================================
@ sub_020CF848  [arm]  addr=0x020CF848 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF848:
    .arm
    cmp      r0, #6                   @ 020CF848 060050e3
    movhs    r0, #0                   @ 020CF84C 0000a023
    bxhs     lr                       @ 020CF850 1eff2f21
    cmp      r1, #6                   @ 020CF854 060051e3
    ldrlo    r3, [pc, #0x10]          @ 020CF858 10309f35 | ptr 0x02142258
    movhs    r0, #0                   @ 020CF85C 0000a023
    movlo    r2, #0xc                 @ 020CF860 0c20a033
    mlalo    r2, r0, r2, r3           @ 020CF864 90322230
    addlo    r0, r2, r1, lsl #1       @ 020CF868 81008230
    bx       lr                       @ 020CF86C 1eff2fe1
    .word    0x02142258          @ 020CF870

@ ======================================================================
@ sub_020CF874  [arm]  addr=0x020CF874 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5AA0, sub_020C7E50
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CF874:
    .arm
    push     {r4, r5, r6, lr}         @ 020CF874 70402de9
    sub      sp, sp, #8               @ 020CF878 08d04de2
    mov      r6, r0                   @ 020CF87C 0060a0e1
    mov      r5, #0                   @ 020CF880 0050a0e3
    ldr      r1, [r6, #0x8c]          @ 020CF884 8c1096e5
    mov      r0, r5                   @ 020CF888 0500a0e1
    str      r5, [r1, #0x1d4]         @ 020CF88C d45181e5
    bl       sub_020D5AA0             @ 020CF890 821800eb
    mov      r1, r0                   @ 020CF894 0010a0e1
    mov      r0, r6                   @ 020CF898 0600a0e1
    mov      r2, #1                   @ 020CF89C 0120a0e3
    bl       sub_020C7E50             @ 020CF8A0 6ae1ffeb
    mvn      r4, #0                   @ 020CF8A4 0040e0e3

@ ======================================================================
@ sub_020CF8A8  [arm]  addr=0x020CF8A8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5AFC, sub_020B802C, sub_020CF8A8, resource_ref_acquire
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF8A8:
    .arm
    mov      r0, r5                   @ 020CF8A8 0500a0e1
    bl       sub_020D5AFC             @ 020CF8AC 921800eb
    str      r4, [sp]                 @ 020CF8B0 00408de5
    str      r4, [sp, #4]             @ 020CF8B4 04408de5
    ldr      r1, [r6, #0x20]          @ 020CF8B8 201096e5
    ldr      r2, [r6, #0x24]          @ 020CF8BC 242096e5
    ldr      r3, [r6, #0x28]          @ 020CF8C0 283096e5
    lsl      r1, r1, #0x10            @ 020CF8C4 0118a0e1
    lsl      r2, r2, #0x10            @ 020CF8C8 0228a0e1
    lsl      r3, r3, #0x10            @ 020CF8CC 0338a0e1
    asr      r1, r1, #0x10            @ 020CF8D0 4118a0e1
    asr      r2, r2, #0x10            @ 020CF8D4 4228a0e1
    asr      r3, r3, #0x10            @ 020CF8D8 4338a0e1
    bl       sub_020B802C             @ 020CF8DC d2a1ffeb
    add      r0, r5, #1               @ 020CF8E0 010085e2
    lsl      r0, r0, #0x10            @ 020CF8E4 0008a0e1
    asr      r5, r0, #0x10            @ 020CF8E8 4058a0e1
    cmp      r5, #5                   @ 020CF8EC 050055e3
    blt      sub_020CF8A8             @ 020CF8F0 ecffffba
    mov      r4, #0                   @ 020CF8F4 0040a0e3
    mov      r0, r4                   @ 020CF8F8 0400a0e1
    bl       resource_ref_acquire     @ 020CF8FC 0ae5feeb

@ ======================================================================
@ sub_020CF900  [arm]  addr=0x020CF900 size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020D5AEC, sub_020B8320, sub_020892D0, sub_020CF900, sub_020C6B4C, thunk_020D5AB4, sub_020C6D20, msg_alloc_slot ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CF900:
    .arm
    mov      r0, r4                   @ 020CF900 0400a0e1
    bl       thunk_020D5AEC           @ 020CF904 781800eb
    ldr      r2, [r6, #0x28]          @ 020CF908 282096e5
    mov      r1, r0                   @ 020CF90C 0010a0e1
    lsl      r0, r2, #0x10            @ 020CF910 0208a0e1
    asr      r0, r0, #0x10            @ 020CF914 4008a0e1
    str      r0, [sp]                 @ 020CF918 00008de5
    ldr      r0, [r6, #0x24]          @ 020CF91C 240096e5
    ldr      r5, [r6, #0x8c]          @ 020CF920 8c5096e5
    ldr      r2, [r6, #0x20]          @ 020CF924 202096e5
    sub      r0, r0, #1               @ 020CF928 010040e2
    lsl      r2, r2, #0x10            @ 020CF92C 0228a0e1
    lsl      r3, r0, #0x10            @ 020CF930 0038a0e1
    ldr      r0, [r5, r4, lsl #2]     @ 020CF934 040195e7
    asr      r2, r2, #0x10            @ 020CF938 4228a0e1
    asr      r3, r3, #0x10            @ 020CF93C 4338a0e1
    bl       sub_020B8320             @ 020CF940 76a2ffeb
    ldr      r0, [r6, #0x8c]          @ 020CF944 8c0096e5
    ldr      r0, [r0, r4, lsl #2]     @ 020CF948 040190e7
    bl       sub_020892D0             @ 020CF94C 5fe6feeb
    add      r0, r4, #1               @ 020CF950 010084e2
    lsl      r0, r0, #0x10            @ 020CF954 0008a0e1
    asr      r4, r0, #0x10            @ 020CF958 4048a0e1
    cmp      r4, #5                   @ 020CF95C 050054e3
    blt      sub_020CF900             @ 020CF960 e6ffffba
    mov      r4, #0                   @ 020CF964 0040a0e3
    mov      r0, r6                   @ 020CF968 0600a0e1
    mov      r1, r4                   @ 020CF96C 0410a0e1
    bl       sub_020C6B4C             @ 020CF970 75dcffeb
    mov      r0, r4                   @ 020CF974 0400a0e1
    bl       thunk_020D5AB4           @ 020CF978 4d1800eb
    mov      r1, r0                   @ 020CF97C 0010a0e1
    mov      r0, r6                   @ 020CF980 0600a0e1
    mov      r2, #5                   @ 020CF984 0520a0e3
    bl       sub_020C6D20             @ 020CF988 e4dcffeb
    bl       msg_alloc_slot           @ 020CF98C 0d58ffeb
    ldr      r2, [r6, #0x8c]          @ 020CF990 8c2096e5
    mov      r3, r4                   @ 020CF994 0430a0e1
    str      r0, [r2, #0x18c]         @ 020CF998 8c0182e5
    ldr      r0, [r6, #0x8c]          @ 020CF99C 8c0096e5
    mov      r4, #0xc                 @ 020CF9A0 0c40a0e3
    ldr      r0, [r0, #0x18c]         @ 020CF9A4 8c0190e5
    mov      r1, #1                   @ 020CF9A8 0110a0e3
    mov      r2, r4                   @ 020CF9AC 0420a0e1
    bl       msg_load_pack            @ 020CF9B0 2857ffeb
    bl       sub_020D5EC8             @ 020CF9B4 431900eb
    bl       sub_020D5F70             @ 020CF9B8 6c1900eb
    sub      r1, r4, #0xd             @ 020CF9BC 0d1044e2
    cmp      r0, r1                   @ 020CF9C0 010050e1
    moveq    r0, r1                   @ 020CF9C4 0100a001
    ldr      r1, [r6, #0x8c]          @ 020CF9C8 8c1096e5
    add      r1, r1, #0x200           @ 020CF9CC 021c81e2
    strh     r0, [r1, #0x18]          @ 020CF9D0 b801c1e1
    mov      r0, r6                   @ 020CF9D4 0600a0e1
    bl       sub_020CFA58             @ 020CF9D8 1e0000eb
    add      sp, sp, #8               @ 020CF9DC 08d08de2
    pop      {r4, r5, r6, pc}         @ 020CF9E0 7080bde8
    .word    0xE59FC000          @ 020CF9E4
    .word    0xE12FFF1C          @ 020CF9E8
    .word    0x02079140          @ 020CF9EC | func pointer -> task_get_current

@ ======================================================================
@ sub_020CF9F0  [arm]  addr=0x020CF9F0 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CF9F0:
    .arm
    push     {r3, r4, r5, lr}         @ 020CF9F0 38402de9
    bl       task_get_current         @ 020CF9F4 d1a5feeb
    mov      r5, r0                   @ 020CF9F8 0050a0e1
    mov      r4, #0                   @ 020CF9FC 0040a0e3

@ ======================================================================
@ sub_020CFA00  [arm]  addr=0x020CFA00 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020CFA00, resource_ref_release, sub_020C6B4C, sub_020C7EFC, msg_free_slot, sub_020D5F04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFA00:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020CFA00 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020CFA04 040190e7
    bl       sub_020B8308             @ 020CFA08 3ea2ffeb
    add      r0, r4, #1               @ 020CFA0C 010084e2
    lsl      r0, r0, #0x10            @ 020CFA10 0008a0e1
    asr      r4, r0, #0x10            @ 020CFA14 4048a0e1
    cmp      r4, #5                   @ 020CFA18 050054e3
    blt      sub_020CFA00             @ 020CFA1C f7ffffba
    mov      r0, #0                   @ 020CFA20 0000a0e3
    bl       resource_ref_release     @ 020CFA24 dee4feeb
    mov      r4, #1                   @ 020CFA28 0140a0e3
    mov      r0, r5                   @ 020CFA2C 0500a0e1
    mov      r1, r4                   @ 020CFA30 0410a0e1
    bl       sub_020C6B4C             @ 020CFA34 44dcffeb
    mov      r0, r5                   @ 020CFA38 0500a0e1
    mov      r1, r4                   @ 020CFA3C 0410a0e1
    bl       sub_020C7EFC             @ 020CFA40 2de1ffeb
    ldr      r0, [r5, #0x8c]          @ 020CFA44 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020CFA48 8c0190e5
    bl       msg_free_slot            @ 020CFA4C 7157ffeb
    bl       sub_020D5F04             @ 020CFA50 2b1900eb
    pop      {r3, r4, r5, pc}         @ 020CFA54 3880bde8

@ ======================================================================
@ sub_020CFA58  [arm]  addr=0x020CFA58 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58, event_flag_test, sub_020C8144, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFA58:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CFA58 f84f2de9
    sub      sp, sp, #8               @ 020CFA5C 08d04de2
    mov      sl, r0                   @ 020CFA60 00a0a0e1
    ldr      r0, [sl, #0x8c]          @ 020CFA64 8c009ae5
    mvn      r4, #0                   @ 020CFA68 0040e0e3
    add      r0, r0, #0x200           @ 020CFA6C 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020CFA70 f801d0e1
    cmp      r0, r4                   @ 020CFA74 040050e1
    addeq    sp, sp, #8               @ 020CFA78 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CFA7C f88fbd08
    bl       sub_020D5F58             @ 020CFA80 341900eb
    mov      r5, r0                   @ 020CFA84 0050a0e1
    ldr      r0, [r5, #0x38]          @ 020CFA88 380095e5
    bl       event_flag_test          @ 020CFA8C 9275ffeb
    mov      r8, #0                   @ 020CFA90 0080a0e3
    ldr      r2, [r5, #4]             @ 020CFA94 042095e5
    mov      r0, sl                   @ 020CFA98 0a00a0e1
    mov      r1, r8                   @ 020CFA9C 0810a0e1
    bl       sub_020C8144             @ 020CFAA0 a7e1ffeb
    ldr      r2, [sl, #0x8c]          @ 020CFAA4 8c209ae5
    mov      r1, r8                   @ 020CFAA8 0810a0e1
    ldr      r6, [r2]                 @ 020CFAAC 006092e5
    mov      r2, r8                   @ 020CFAB0 0820a0e1
    str      r4, [sp]                 @ 020CFAB4 00408de5
    str      r0, [sp, #4]             @ 020CFAB8 04008de5
    mov      r0, r6                   @ 020CFABC 0600a0e1
    mov      r3, r8                   @ 020CFAC0 0830a0e1
    bl       sub_0208927C             @ 020CFAC4 ece5feeb
    mov      r0, r6                   @ 020CFAC8 0600a0e1
    bl       sub_020892A4             @ 020CFACC f4e5feeb
    mov      r1, r8                   @ 020CFAD0 0810a0e1

@ ======================================================================
@ sub_020CFAD4  [arm]  addr=0x020CFAD4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CFAD4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFAD4:
    .arm
    add      r0, r5, r1, lsl #2       @ 020CFAD4 010185e0
    ldr      r0, [r0, #0xe8]          @ 020CFAD8 e80090e5
    cmp      r0, #0                   @ 020CFADC 000050e3
    addgt    r0, r8, #1               @ 020CFAE0 010088c2
    lslgt    r0, r0, #0x10            @ 020CFAE4 0008a0c1
    asrgt    r8, r0, #0x10            @ 020CFAE8 4088a0c1
    add      r0, r1, #1               @ 020CFAEC 010081e2
    lsl      r0, r0, #0x10            @ 020CFAF0 0008a0e1
    asr      r1, r0, #0x10            @ 020CFAF4 4018a0e1
    cmp      r1, #8                   @ 020CFAF8 080051e3
    blt      sub_020CFAD4             @ 020CFAFC f4ffffba
    mov      r4, #0                   @ 020CFB00 0040a0e3
    mov      r6, r4                   @ 020CFB04 0460a0e1

@ ======================================================================
@ sub_020CFB08  [arm]  addr=0x020CFB08 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CFB28, event_flag_test
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFB08:
    .arm
    add      r0, r5, r6, lsl #2       @ 020CFB08 060185e0
    ldr      r0, [r0, #0xe8]          @ 020CFB0C e80090e5
    cmp      r0, #0                   @ 020CFB10 000050e3
    ble      sub_020CFB28             @ 020CFB14 030000da
    bl       event_flag_test          @ 020CFB18 6f75ffeb
    cmp      r0, #0                   @ 020CFB1C 000050e3
    moveq    r4, #1                   @ 020CFB20 0140a003
    beq      loc_020CFB3C             @ 020CFB24 0400000a

@ ======================================================================
@ sub_020CFB28  [arm]  addr=0x020CFB28 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CFB08
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFB28:
    .arm
    add      r0, r6, #1               @ 020CFB28 010086e2
    lsl      r0, r0, #0x10            @ 020CFB2C 0008a0e1
    asr      r6, r0, #0x10            @ 020CFB30 4068a0e1
    cmp      r6, #8                   @ 020CFB34 080056e3
    blt      sub_020CFB08             @ 020CFB38 f2ffffba
loc_020CFB3C:
    cmp      r4, #1                   @ 020CFB3C 010054e3
    bne      loc_020CFB94             @ 020CFB40 1300001a
    add      r0, r5, r6               @ 020CFB44 060085e0
    ldrsb    r1, [r0, #0xc0]          @ 020CFB48 d01cd0e1
    mov      r8, #0                   @ 020CFB4C 0080a0e3
    mov      r2, r8                   @ 020CFB50 0820a0e1

@ ======================================================================
@ sub_020CFB54  [arm]  addr=0x020CFB54 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CFB7C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFB54:
    .arm
    add      r0, r5, r2, lsl #2       @ 020CFB54 020185e0
    ldr      r0, [r0, #0xe8]          @ 020CFB58 e80090e5
    cmp      r0, #0                   @ 020CFB5C 000050e3
    ble      sub_020CFB7C             @ 020CFB60 050000da
    add      r0, r5, r2               @ 020CFB64 020085e0
    ldrsb    r0, [r0, #0xc0]          @ 020CFB68 d00cd0e1
    cmp      r0, r1                   @ 020CFB6C 010050e1
    addle    r0, r8, #1               @ 020CFB70 010088d2
    lslle    r0, r0, #0x10            @ 020CFB74 0008a0d1
    asrle    r8, r0, #0x10            @ 020CFB78 4088a0d1

@ ======================================================================
@ sub_020CFB7C  [arm]  addr=0x020CFB7C size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CFB54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFB7C:
    .arm
    add      r0, r2, #1               @ 020CFB7C 010082e2
    lsl      r0, r0, #0x10            @ 020CFB80 0008a0e1
    asr      r2, r0, #0x10            @ 020CFB84 4028a0e1
    cmp      r2, #8                   @ 020CFB88 080052e3
    blt      sub_020CFB54             @ 020CFB8C f0ffffba
    b        loc_020CFB94             @ 020CFB90 ffffffea
loc_020CFB94:
    cmp      r8, #4                   @ 020CFB94 040058e3
    subge    r0, r8, #4               @ 020CFB98 040048a2
    movlt    r6, #0                   @ 020CFB9C 0060a0b3
    lslge    r0, r0, #0x10            @ 020CFBA0 0008a0a1
    asrge    r6, r0, #0x10            @ 020CFBA4 4068a0a1
    movge    r8, #4                   @ 020CFBA8 0480a0a3
    mov      r7, #0                   @ 020CFBAC 0070a0e3
    mov      r4, #2                   @ 020CFBB0 0240a0e3

@ ======================================================================
@ sub_020CFBB4  [arm]  addr=0x020CFBB4 size=0xDC  category=unknown
@   - General logic (not yet identified)
@   - Calls: obj_flags_set, sub_020CFBB4, sub_020CFC90, sub_020C8144, sub_0208927C, sub_020892A4, obj_flags_clear, event_flag_test ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFBB4:
    .arm
    ldr      r0, [sl, #0x8c]          @ 020CFBB4 8c009ae5
    mov      r1, r4                   @ 020CFBB8 0410a0e1
    add      r0, r0, r7, lsl #2       @ 020CFBBC 070180e0
    ldr      r0, [r0, #0x2c]          @ 020CFBC0 2c0090e5
    bl       obj_flags_set            @ 020CFBC4 2ed5feeb
    add      r0, r7, #1               @ 020CFBC8 010087e2
    lsl      r0, r0, #0x10            @ 020CFBCC 0008a0e1
    asr      r7, r0, #0x10            @ 020CFBD0 4078a0e1
    cmp      r7, #4                   @ 020CFBD4 040057e3
    blt      sub_020CFBB4             @ 020CFBD8 f5ffffba
    cmp      r8, #0                   @ 020CFBDC 000058e3
    mov      sb, #0                   @ 020CFBE0 0090a0e3
    addle    sp, sp, #8               @ 020CFBE4 08d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CFBE8 f88fbdd8
    add      r6, r5, r6, lsl #2       @ 020CFBEC 066185e0
    mov      r5, sb                   @ 020CFBF0 0950a0e1
    mvn      r4, #0                   @ 020CFBF4 0040e0e3
    mov      fp, #2                   @ 020CFBF8 02b0a0e3
loc_020CFBFC:
    add      r1, r6, sb, lsl #2       @ 020CFBFC 091186e0
    ldr      r0, [r1, #0xe8]          @ 020CFC00 e80091e5
    cmp      r0, #0                   @ 020CFC04 000050e3
    ble      sub_020CFC90             @ 020CFC08 200000da
    ldr      r2, [r1, #0xc8]          @ 020CFC0C c82091e5
    mov      r0, sl                   @ 020CFC10 0a00a0e1
    mov      r1, r5                   @ 020CFC14 0510a0e1
    bl       sub_020C8144             @ 020CFC18 49e1ffeb
    ldr      r2, [sl, #0x8c]          @ 020CFC1C 8c209ae5
    mov      r1, r5                   @ 020CFC20 0510a0e1
    add      r2, r2, sb, lsl #2       @ 020CFC24 092182e0
    ldr      r7, [r2, #4]             @ 020CFC28 047092e5
    mov      r2, r5                   @ 020CFC2C 0520a0e1
    str      r4, [sp]                 @ 020CFC30 00408de5
    str      r0, [sp, #4]             @ 020CFC34 04008de5
    mov      r0, r7                   @ 020CFC38 0700a0e1
    mov      r3, r5                   @ 020CFC3C 0530a0e1
    bl       sub_0208927C             @ 020CFC40 8de5feeb
    mov      r0, r7                   @ 020CFC44 0700a0e1
    bl       sub_020892A4             @ 020CFC48 95e5feeb
    ldr      r0, [sl, #0x8c]          @ 020CFC4C 8c009ae5
    mov      r1, fp                   @ 020CFC50 0b10a0e1
    add      r0, r0, sb, lsl #2       @ 020CFC54 090180e0
    ldr      r0, [r0, #0x2c]          @ 020CFC58 2c0090e5
    bl       obj_flags_clear          @ 020CFC5C 12d5feeb
    add      r0, r6, sb, lsl #2       @ 020CFC60 090186e0
    ldr      r0, [r0, #0xe8]          @ 020CFC64 e80090e5
    bl       event_flag_test          @ 020CFC68 1b75ffeb
    cmp      r0, #1                   @ 020CFC6C 010050e3
    ldr      r0, [sl, #0x8c]          @ 020CFC70 8c009ae5
    bne      loc_020CFC80             @ 020CFC74 0100001a
    mov      r1, #3                   @ 020CFC78 0310a0e3
    b        loc_020CFC84             @ 020CFC7C 000000ea
loc_020CFC80:
    mov      r1, #0xa                 @ 020CFC80 0a10a0e3
loc_020CFC84:
    add      r0, r0, sb, lsl #2       @ 020CFC84 090180e0
    ldr      r0, [r0, #0x2c]          @ 020CFC88 2c0090e5
    bl       sub_02084F00             @ 020CFC8C 9bd4feeb

@ ======================================================================
@ sub_020CFC90  [arm]  addr=0x020CFC90 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFC90:
    .arm
    add      r0, sb, #1               @ 020CFC90 010089e2
    lsl      r0, r0, #0x10            @ 020CFC94 0008a0e1
    cmp      r8, r0, asr #16          @ 020CFC98 400858e1
    asr      sb, r0, #0x10            @ 020CFC9C 4098a0e1
    bgt      loc_020CFBFC             @ 020CFCA0 d5ffffca
    add      sp, sp, #8               @ 020CFCA4 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CFCA8 f88fbde8

@ ======================================================================
@ sub_020CFCAC  [arm]  addr=0x020CFCAC size=0xC4  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5AA0, sub_020C7E50, sub_020D5AFC, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CFCAC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020CFCAC f84f2de9
    sub      sp, sp, #0x10            @ 020CFCB0 10d04de2
    mov      r5, r0                   @ 020CFCB4 0050a0e1
    mov      r7, #0                   @ 020CFCB8 0070a0e3
    ldr      r1, [r5, #0x8c]          @ 020CFCBC 8c1095e5
    mov      r0, r7                   @ 020CFCC0 0700a0e1
    str      r7, [r1, #0x1d4]         @ 020CFCC4 d47181e5
    bl       sub_020D5AA0             @ 020CFCC8 741700eb
    mov      r1, r0                   @ 020CFCCC 0010a0e1
    mov      r0, r5                   @ 020CFCD0 0500a0e1
    mov      r2, #1                   @ 020CFCD4 0120a0e3
    bl       sub_020C7E50             @ 020CFCD8 5ce0ffeb
    mov      r4, #5                   @ 020CFCDC 0540a0e3
    mov      r0, r4                   @ 020CFCE0 0400a0e1
    bl       sub_020D5AFC             @ 020CFCE4 841700eb
    sub      r6, r4, #6               @ 020CFCE8 066044e2
    str      r6, [sp]                 @ 020CFCEC 00608de5
    str      r6, [sp, #4]             @ 020CFCF0 04608de5
    ldr      r1, [r5, #0x20]          @ 020CFCF4 201095e5
    ldr      r2, [r5, #0x24]          @ 020CFCF8 242095e5
    lsl      r1, r1, #0x10            @ 020CFCFC 0118a0e1
    asr      r1, r1, #0x10            @ 020CFD00 4118a0e1
    lsl      r2, r2, #0x10            @ 020CFD04 0228a0e1
    asr      r2, r2, #0x10            @ 020CFD08 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020CFD0C 283095e5
    lsl      r3, r3, #0x10            @ 020CFD10 0338a0e1
    asr      r3, r3, #0x10            @ 020CFD14 4338a0e1
    bl       sub_020B802C             @ 020CFD18 c3a0ffeb
    mov      r4, #6                   @ 020CFD1C 0640a0e3
    mov      r0, r4                   @ 020CFD20 0400a0e1
    bl       sub_020D5AFC             @ 020CFD24 741700eb
    str      r6, [sp]                 @ 020CFD28 00608de5
    str      r6, [sp, #4]             @ 020CFD2C 04608de5
    ldr      r1, [r5, #0x20]          @ 020CFD30 201095e5
    ldr      r2, [r5, #0x24]          @ 020CFD34 242095e5
    lsl      r1, r1, #0x10            @ 020CFD38 0118a0e1
    asr      r1, r1, #0x10            @ 020CFD3C 4118a0e1
    lsl      r2, r2, #0x10            @ 020CFD40 0228a0e1
    asr      r2, r2, #0x10            @ 020CFD44 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020CFD48 283095e5
    lsl      r3, r3, #0x10            @ 020CFD4C 0338a0e1
    asr      r3, r3, #0x10            @ 020CFD50 4338a0e1
    bl       sub_020B802C             @ 020CFD54 b4a0ffeb
    mov      r0, #4                   @ 020CFD58 0400a0e3
    bl       resource_ref_acquire     @ 020CFD5C f2e3feeb
    mov      r0, r7                   @ 020CFD60 0700a0e1
    bl       resource_ref_acquire     @ 020CFD64 f0e3feeb
    mov      r0, r4                   @ 020CFD68 0400a0e1
    bl       resource_ref_acquire     @ 020CFD6C eee3feeb

@ ======================================================================
@ sub_020CFD70  [arm]  addr=0x020CFD70 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020D5AEC, sub_020B8320, sub_020892D0, sub_020CFD70, sub_020C6B4C, thunk_020D5AB4, sub_020C6D20, msg_alloc_slot ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFD70:
    .arm
    add      r0, r7, #5               @ 020CFD70 050087e2
    bl       thunk_020D5AEC           @ 020CFD74 5c1700eb
    ldr      r2, [r5, #0x28]          @ 020CFD78 282095e5
    mov      r1, r0                   @ 020CFD7C 0010a0e1
    lsl      r0, r2, #0x10            @ 020CFD80 0208a0e1
    asr      r0, r0, #0x10            @ 020CFD84 4008a0e1
    str      r0, [sp]                 @ 020CFD88 00008de5
    ldr      r0, [r5, #0x24]          @ 020CFD8C 240095e5
    ldr      r4, [r5, #0x8c]          @ 020CFD90 8c4095e5
    ldr      r2, [r5, #0x20]          @ 020CFD94 202095e5
    sub      r0, r0, #1               @ 020CFD98 010040e2
    lsl      r2, r2, #0x10            @ 020CFD9C 0228a0e1
    lsl      r3, r0, #0x10            @ 020CFDA0 0038a0e1
    ldr      r0, [r4, r7, lsl #2]     @ 020CFDA4 070194e7
    asr      r2, r2, #0x10            @ 020CFDA8 4228a0e1
    asr      r3, r3, #0x10            @ 020CFDAC 4338a0e1
    bl       sub_020B8320             @ 020CFDB0 5aa1ffeb
    ldr      r0, [r5, #0x8c]          @ 020CFDB4 8c0095e5
    ldr      r0, [r0, r7, lsl #2]     @ 020CFDB8 070190e7
    bl       sub_020892D0             @ 020CFDBC 43e5feeb
    add      r0, r7, #1               @ 020CFDC0 010087e2
    lsl      r0, r0, #0x10            @ 020CFDC4 0008a0e1
    asr      r7, r0, #0x10            @ 020CFDC8 4078a0e1
    cmp      r7, #4                   @ 020CFDCC 040057e3
    blt      sub_020CFD70             @ 020CFDD0 e6ffffba
    mov      r4, #0                   @ 020CFDD4 0040a0e3
    mov      r0, r5                   @ 020CFDD8 0500a0e1
    mov      r1, r4                   @ 020CFDDC 0410a0e1
    bl       sub_020C6B4C             @ 020CFDE0 59dbffeb
    mov      r0, #5                   @ 020CFDE4 0500a0e3
    bl       thunk_020D5AB4           @ 020CFDE8 311700eb
    mov      r1, r0                   @ 020CFDEC 0010a0e1
    mov      r0, r5                   @ 020CFDF0 0500a0e1
    mov      r2, #2                   @ 020CFDF4 0220a0e3
    bl       sub_020C6D20             @ 020CFDF8 c8dbffeb
    bl       msg_alloc_slot           @ 020CFDFC f156ffeb
    ldr      r1, [r5, #0x8c]          @ 020CFE00 8c1095e5
    mov      r6, #1                   @ 020CFE04 0160a0e3
    str      r0, [r1, #0x18c]         @ 020CFE08 8c0181e5
    ldr      r0, [r5, #0x8c]          @ 020CFE0C 8c0095e5
    mov      r1, r6                   @ 020CFE10 0610a0e1
    ldr      r0, [r0, #0x18c]         @ 020CFE14 8c0190e5
    mov      r2, #0xc                 @ 020CFE18 0c20a0e3
    mov      r3, r4                   @ 020CFE1C 0430a0e1
    bl       msg_load_pack            @ 020CFE20 0c56ffeb
    mov      r1, r6                   @ 020CFE24 0610a0e1
    mov      r0, r5                   @ 020CFE28 0500a0e1
    bl       format_020C80DC          @ 020CFE2C aae0ffeb
    mov      r7, r6                   @ 020CFE30 0670a0e1
    add      r8, sp, #8               @ 020CFE34 08808de2
    mvn      r6, #0                   @ 020CFE38 0060e0e3
    mov      fp, r4                   @ 020CFE3C 04b0a0e1
    mov      sb, r4                   @ 020CFE40 0490a0e1

@ ======================================================================
@ sub_020CFE44  [arm]  addr=0x020CFE44 size=0x4  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFE44:
    .arm
    mov      sl, sb                   @ 020CFE44 09a0a0e1

@ ======================================================================
@ sub_020CFE48  [arm]  addr=0x020CFE48 size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5AD8, sub_020CFE48, sub_020D5AC4, sub_020C8144, sub_0208927C, sub_020892A4, sub_020CFE44, sub_020D5EC8 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFE48:
    .arm
    add      r0, sl, r4, lsl #2       @ 020CFE48 04018ae0
    bl       sub_020D5AD8             @ 020CFE4C 211700eb
    add      r1, sl, #1               @ 020CFE50 01108ae2
    lsl      r2, sl, #1               @ 020CFE54 8a20a0e1
    lsl      r1, r1, #0x10            @ 020CFE58 0118a0e1
    asr      sl, r1, #0x10            @ 020CFE5C 41a8a0e1
    strh     r0, [r8, r2]             @ 020CFE60 b20088e1
    cmp      sl, #4                   @ 020CFE64 04005ae3
    blt      sub_020CFE48             @ 020CFE68 f6ffffba
    ldrsh    r0, [sp, #0xe]           @ 020CFE6C fe00dde1
    lsl      r0, r0, #1               @ 020CFE70 8000a0e1
    bl       sub_020D5AC4             @ 020CFE74 121700eb
    mov      r2, r0                   @ 020CFE78 0020a0e1
    mov      r0, r5                   @ 020CFE7C 0500a0e1
    mov      r1, r7                   @ 020CFE80 0710a0e1
    bl       sub_020C8144             @ 020CFE84 aee0ffeb
    ldr      sl, [r5, #0x8c]          @ 020CFE88 8ca095e5
    ldrsh    r3, [sp, #8]             @ 020CFE8C f830dde1
    ldrsh    r1, [sp, #0xa]           @ 020CFE90 fa10dde1
    ldrsh    r2, [sp, #0xc]           @ 020CFE94 fc20dde1
    ldr      sl, [sl, r3, lsl #2]     @ 020CFE98 03a19ae7
    mov      r3, fp                   @ 020CFE9C 0b30a0e1
    str      r6, [sp]                 @ 020CFEA0 00608de5
    str      r0, [sp, #4]             @ 020CFEA4 04008de5
    mov      r0, sl                   @ 020CFEA8 0a00a0e1
    bl       sub_0208927C             @ 020CFEAC f2e4feeb
    mov      r0, sl                   @ 020CFEB0 0a00a0e1
    bl       sub_020892A4             @ 020CFEB4 fae4feeb
    add      r0, r4, #1               @ 020CFEB8 010084e2
    lsl      r0, r0, #0x10            @ 020CFEBC 0008a0e1
    asr      r4, r0, #0x10            @ 020CFEC0 4048a0e1
    cmp      r4, #3                   @ 020CFEC4 030054e3
    blt      sub_020CFE44             @ 020CFEC8 ddffffba
    bl       sub_020D5EC8             @ 020CFECC fd1700eb
    bl       sub_020D5F70             @ 020CFED0 261800eb
    ldr      r1, [r5, #0x8c]          @ 020CFED4 8c1095e5
    cmn      r0, #1                   @ 020CFED8 010070e3
    moveq    r0, r6                   @ 020CFEDC 0600a001
    add      r1, r1, #0x200           @ 020CFEE0 021c81e2
    strh     r0, [r1, #0x18]          @ 020CFEE4 b801c1e1
    ldr      r1, [r5, #0x8c]          @ 020CFEE8 8c1095e5
    add      r0, r1, #0x200           @ 020CFEEC 020c81e2
    ldrsh    r0, [r0, #0x18]          @ 020CFEF0 f801d0e1
    cmn      r0, #1                   @ 020CFEF4 010070e3
    bne      loc_020CFF08             @ 020CFEF8 0200001a
    ldr      r0, [r1, #0x2c]          @ 020CFEFC 2c0091e5
    mov      r1, #2                   @ 020CFF00 0210a0e3
    bl       obj_flags_set            @ 020CFF04 5ed4feeb
loc_020CFF08:
    mov      r0, r5                   @ 020CFF08 0500a0e1
    bl       sub_020CFFAC             @ 020CFF0C 260000eb
    add      sp, sp, #0x10            @ 020CFF10 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020CFF14 f88fbde8

@ ======================================================================
@ sub_020CFF18  [arm]  addr=0x020CFF18 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020D00CC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CFF18:
    .arm
    push     {r3, lr}                 @ 020CFF18 08402de9
    bl       task_get_current         @ 020CFF1C 87a4feeb
    bl       sub_020D00CC             @ 020CFF20 690000eb
    pop      {r3, pc}                 @ 020CFF24 0880bde8

@ ======================================================================
@ sub_020CFF28  [arm]  addr=0x020CFF28 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020CFF28:
    .arm
    push     {r3, r4, r5, lr}         @ 020CFF28 38402de9
    bl       task_get_current         @ 020CFF2C 83a4feeb
    mov      r5, r0                   @ 020CFF30 0050a0e1
    mov      r4, #0                   @ 020CFF34 0040a0e3

@ ======================================================================
@ sub_020CFF38  [arm]  addr=0x020CFF38 size=0x74  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020CFF38, resource_ref_release, sub_020C6B4C, sub_020C7EFC, msg_free_slot, sub_020C812C, sub_020D5F04
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFF38:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020CFF38 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020CFF3C 040190e7
    bl       sub_020B8308             @ 020CFF40 f0a0ffeb
    add      r0, r4, #1               @ 020CFF44 010084e2
    lsl      r0, r0, #0x10            @ 020CFF48 0008a0e1
    asr      r4, r0, #0x10            @ 020CFF4C 4048a0e1
    cmp      r4, #4                   @ 020CFF50 040054e3
    blt      sub_020CFF38             @ 020CFF54 f7ffffba
    mov      r0, #4                   @ 020CFF58 0400a0e3
    bl       resource_ref_release     @ 020CFF5C 90e3feeb
    mov      r0, #0                   @ 020CFF60 0000a0e3
    bl       resource_ref_release     @ 020CFF64 8ee3feeb
    mov      r0, #6                   @ 020CFF68 0600a0e3
    bl       resource_ref_release     @ 020CFF6C 8ce3feeb
    mov      r4, #1                   @ 020CFF70 0140a0e3
    mov      r0, r5                   @ 020CFF74 0500a0e1
    mov      r1, r4                   @ 020CFF78 0410a0e1
    bl       sub_020C6B4C             @ 020CFF7C f2daffeb
    mov      r0, r5                   @ 020CFF80 0500a0e1
    mov      r1, r4                   @ 020CFF84 0410a0e1
    bl       sub_020C7EFC             @ 020CFF88 dbdfffeb
    ldr      r0, [r5, #0x8c]          @ 020CFF8C 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020CFF90 8c0190e5
    bl       msg_free_slot            @ 020CFF94 1f56ffeb
    mov      r0, r5                   @ 020CFF98 0500a0e1
    mov      r1, r4                   @ 020CFF9C 0410a0e1
    bl       sub_020C812C             @ 020CFFA0 61e0ffeb
    bl       sub_020D5F04             @ 020CFFA4 d61700eb
    pop      {r3, r4, r5, pc}         @ 020CFFA8 3880bde8

@ ======================================================================
@ sub_020CFFAC  [arm]  addr=0x020CFFAC size=0x120  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5F58, sub_020C8144, sub_0208927C, sub_020D5AC4, sub_020892A4, sub_020D624C, sub_020B8598, sub_020B8868 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020CFFAC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020CFFAC f8402de9
    sub      sp, sp, #8               @ 020CFFB0 08d04de2
    mov      r4, r0                   @ 020CFFB4 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020CFFB8 8c0094e5
    mvn      r5, #0                   @ 020CFFBC 0050e0e3
    add      r0, r0, #0x200           @ 020CFFC0 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020CFFC4 f801d0e1
    cmp      r0, r5                   @ 020CFFC8 050050e1
    beq      loc_020D0014             @ 020CFFCC 1000000a
    bl       sub_020D5F58             @ 020CFFD0 e01700eb
    mov      r6, #0                   @ 020CFFD4 0060a0e3
    ldr      r2, [r0]                 @ 020CFFD8 002090e5
    mov      r0, r4                   @ 020CFFDC 0400a0e1
    mov      r1, r6                   @ 020CFFE0 0610a0e1
    bl       sub_020C8144             @ 020CFFE4 56e0ffeb
    ldr      r2, [r4, #0x8c]          @ 020CFFE8 8c2094e5
    mov      r1, r6                   @ 020CFFEC 0610a0e1
    ldr      r7, [r2, #4]             @ 020CFFF0 047092e5
    mov      r2, r6                   @ 020CFFF4 0620a0e1
    str      r5, [sp]                 @ 020CFFF8 00508de5
    str      r0, [sp, #4]             @ 020CFFFC 04008de5
    mov      r0, r7                   @ 020D0000 0700a0e1
    mov      r3, r6                   @ 020D0004 0630a0e1
    bl       sub_0208927C             @ 020D0008 9be4feeb
    mov      r0, r7                   @ 020D000C 0700a0e1
    b        loc_020D0054             @ 020D0010 0f0000ea
loc_020D0014:
    mov      r0, #6                   @ 020D0014 0600a0e3
    bl       sub_020D5AC4             @ 020D0018 a91600eb
    mov      r2, r0                   @ 020D001C 0020a0e1
    mov      r0, r4                   @ 020D0020 0400a0e1
    mov      r1, #1                   @ 020D0024 0110a0e3
    bl       sub_020C8144             @ 020D0028 45e0ffeb
    ldr      r2, [r4, #0x8c]          @ 020D002C 8c2094e5
    mov      r1, #0                   @ 020D0030 0010a0e3
    ldr      r6, [r2, #4]             @ 020D0034 046092e5
    mov      r3, r1                   @ 020D0038 0130a0e1
    str      r5, [sp]                 @ 020D003C 00508de5
    str      r0, [sp, #4]             @ 020D0040 04008de5
    mov      r0, r6                   @ 020D0044 0600a0e1
    mov      r2, #8                   @ 020D0048 0820a0e3
    bl       sub_0208927C             @ 020D004C 8ae4feeb
    mov      r0, r6                   @ 020D0050 0600a0e1
loc_020D0054:
    bl       sub_020892A4             @ 020D0054 92e4feeb
    bl       sub_020D624C             @ 020D0058 7b1800eb
    mov      r7, #8                   @ 020D005C 0870a0e3
    mov      r6, #0                   @ 020D0060 0060a0e3
    str      r7, [sp]                 @ 020D0064 00708de5
    str      r6, [sp, #4]             @ 020D0068 04608de5
    mov      r5, #0x40                @ 020D006C 4050a0e3
    ldr      r2, [r4, #0x8c]          @ 020D0070 8c2094e5
    mov      r1, r0                   @ 020D0074 0010a0e1
    ldr      r0, [r2, #0xc]           @ 020D0078 0c0092e5
    mov      r2, r5                   @ 020D007C 0520a0e1
    mov      r3, r6                   @ 020D0080 0630a0e1
    bl       sub_020B8598             @ 020D0084 43a1ffeb
    ldr      r0, [r4, #0x8c]          @ 020D0088 8c0094e5
    mov      r3, r6                   @ 020D008C 0630a0e1
    ldr      r0, [r0, #0xc]           @ 020D0090 0c0090e5
    mov      r1, #0xc                 @ 020D0094 0c10a0e3
    mov      r2, #0x48                @ 020D0098 4820a0e3
    bl       sub_020B8868             @ 020D009C f1a1ffeb
    bl       tamer_points_get         @ 020D00A0 f775ffeb
    str      r7, [sp]                 @ 020D00A4 00708de5
    str      r6, [sp, #4]             @ 020D00A8 04608de5
    ldr      r3, [r4, #0x8c]          @ 020D00AC 8c3094e5
    mov      r2, r5                   @ 020D00B0 0520a0e1
    mov      r1, r0                   @ 020D00B4 0010a0e1
    ldr      r0, [r3, #0xc]           @ 020D00B8 0c0093e5
    mov      r3, #0x18                @ 020D00BC 1830a0e3
    bl       sub_020B8598             @ 020D00C0 34a1ffeb
    add      sp, sp, #8               @ 020D00C4 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020D00C8 f880bde8

@ ======================================================================
@ sub_020D00CC  [arm]  addr=0x020D00CC size=0xE4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_020D5B10, sub_020B8B0C, sub_020C8314, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D00CC:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020D00CC f8402de9
    mov      r5, r0                   @ 020D00D0 0050a0e1
    ldr      r0, [r5, #0x8c]          @ 020D00D4 8c0095e5
    mov      r4, #0                   @ 020D00D8 0040a0e3
    ldr      r0, [r0, #0x1d4]         @ 020D00DC d40190e5
    tst      r0, #0x10000000          @ 020D00E0 010210e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020D00E4 f880bd18
    bl       thunk_0207A3C0           @ 020D00E8 b4a8feeb
    mov      r7, r0                   @ 020D00EC 0070a0e1
    mov      r0, r4                   @ 020D00F0 0400a0e1
    bl       thunk_020D5B10           @ 020D00F4 851600eb
    mov      r6, #2                   @ 020D00F8 0260a0e3
    mov      r1, r0                   @ 020D00FC 0010a0e1
    mov      r0, r4                   @ 020D0100 0400a0e1
    mov      r2, r6                   @ 020D0104 0620a0e1
    bl       sub_020B8B0C             @ 020D0108 7fa2ffeb
    mov      r0, r4                   @ 020D010C 0400a0e1
    bl       thunk_020D5B10           @ 020D0110 7e1600eb
    mov      r2, r6                   @ 020D0114 0620a0e1
    mov      r1, r0                   @ 020D0118 0010a0e1
    mov      r0, #1                   @ 020D011C 0100a0e3
    bl       sub_020B8B0C             @ 020D0120 79a2ffeb
    tst      r7, #0x800               @ 020D0124 020b17e3
    bne      loc_020D0134             @ 020D0128 0100001a
    cmp      r0, #0                   @ 020D012C 000050e3
    bne      loc_020D014C             @ 020D0130 0500001a
loc_020D0134:
    ldr      r0, [r5, #0x8c]          @ 020D0134 8c0095e5
    add      r0, r0, #0x200           @ 020D0138 020c80e2
    ldrsh    r0, [r0, #0x18]          @ 020D013C f801d0e1
    cmn      r0, #1                   @ 020D0140 010070e3
    movne    r4, #2                   @ 020D0144 0240a013
    b        loc_020D0160             @ 020D0148 040000ea
loc_020D014C:
    tst      r7, #2                   @ 020D014C 020017e3
    bne      loc_020D015C             @ 020D0150 0100001a
    cmp      r0, #1                   @ 020D0154 010050e3
    bne      loc_020D0160             @ 020D0158 0000001a
loc_020D015C:
    mov      r4, #1                   @ 020D015C 0140a0e3
loc_020D0160:
    cmp      r4, #0                   @ 020D0160 000054e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020D0164 f880bd08
    cmp      r4, #1                   @ 020D0168 010054e3
    bne      loc_020D018C             @ 020D016C 0600001a
    bl       sub_020C8314             @ 020D0170 67e0ffeb
    ldr      r1, [r5, #0x8c]          @ 020D0174 8c1095e5
    mov      r2, #0x15                @ 020D0178 1520a0e3
    mov      r0, #2                   @ 020D017C 0200a0e3
    str      r2, [r1, #0x1d8]         @ 020D0180 d82181e5
    bl       sub_0208C1D4             @ 020D0184 12f0feeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020D0188 f880bde8
loc_020D018C:
    cmp      r4, #2                   @ 020D018C 020054e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020D0190 f880bd18
    bl       sub_020C8314             @ 020D0194 5ee0ffeb
    ldr      r1, [r5, #0x8c]          @ 020D0198 8c1095e5
    mov      r2, #0x29                @ 020D019C 2920a0e3
    mov      r0, #1                   @ 020D01A0 0100a0e3
    str      r2, [r1, #0x1d8]         @ 020D01A4 d82181e5
    bl       sub_0208C1D4             @ 020D01A8 09f0feeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020D01AC f880bde8

@ ======================================================================
@ sub_020D01B0  [arm]  addr=0x020D01B0 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5B20, sub_020C7E50, sub_020D5B7C, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D01B0:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020D01B0 f84f2de9
    sub      sp, sp, #8               @ 020D01B4 08d04de2
    mov      r5, r0                   @ 020D01B8 0050a0e1
    mov      r4, #0                   @ 020D01BC 0040a0e3
    ldr      r1, [r5, #0x8c]          @ 020D01C0 8c1095e5
    mov      r0, r4                   @ 020D01C4 0400a0e1
    str      r4, [r1, #0x1d4]         @ 020D01C8 d44181e5
    bl       sub_020D5B20             @ 020D01CC 531600eb
    mov      r6, #1                   @ 020D01D0 0160a0e3
    mov      r1, r0                   @ 020D01D4 0010a0e1
    mov      r0, r5                   @ 020D01D8 0500a0e1
    mov      r2, r6                   @ 020D01DC 0620a0e1
    bl       sub_020C7E50             @ 020D01E0 1adfffeb
    mov      r0, r4                   @ 020D01E4 0400a0e1
    bl       sub_020D5B7C             @ 020D01E8 631600eb
    sub      r1, r6, #2               @ 020D01EC 021046e2
    str      r1, [sp]                 @ 020D01F0 00108de5
    str      r1, [sp, #4]             @ 020D01F4 04108de5
    ldr      r1, [r5, #0x20]          @ 020D01F8 201095e5
    ldr      r2, [r5, #0x24]          @ 020D01FC 242095e5
    lsl      r1, r1, #0x10            @ 020D0200 0118a0e1
    asr      r1, r1, #0x10            @ 020D0204 4118a0e1
    lsl      r2, r2, #0x10            @ 020D0208 0228a0e1
    asr      r2, r2, #0x10            @ 020D020C 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020D0210 283095e5
    lsl      r3, r3, #0x10            @ 020D0214 0338a0e1
    asr      r3, r3, #0x10            @ 020D0218 4338a0e1
    bl       sub_020B802C             @ 020D021C 829fffeb
    mov      r0, r4                   @ 020D0220 0400a0e1
    bl       resource_ref_acquire     @ 020D0224 c0e2feeb
    mov      r0, #3                   @ 020D0228 0300a0e3
    bl       resource_ref_acquire     @ 020D022C bee2feeb

@ ======================================================================
@ sub_020D0230  [arm]  addr=0x020D0230 size=0xF8  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020D5B6C, sub_020B8320, sub_020892D0, sub_020D0230, sub_020C83D8, msg_alloc_slot, msg_setup_pack4, sub_020C6B4C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0230:
    .arm
    mov      r0, r4                   @ 020D0230 0400a0e1
    bl       thunk_020D5B6C           @ 020D0234 4c1600eb
    ldr      r2, [r5, #0x28]          @ 020D0238 282095e5
    mov      r1, r0                   @ 020D023C 0010a0e1
    lsl      r0, r2, #0x10            @ 020D0240 0208a0e1
    asr      r0, r0, #0x10            @ 020D0244 4008a0e1
    str      r0, [sp]                 @ 020D0248 00008de5
    ldr      r0, [r5, #0x24]          @ 020D024C 240095e5
    ldr      r6, [r5, #0x8c]          @ 020D0250 8c6095e5
    ldr      r2, [r5, #0x20]          @ 020D0254 202095e5
    sub      r0, r0, #1               @ 020D0258 010040e2
    lsl      r2, r2, #0x10            @ 020D025C 0228a0e1
    lsl      r3, r0, #0x10            @ 020D0260 0038a0e1
    ldr      r0, [r6, r4, lsl #2]     @ 020D0264 040196e7
    asr      r2, r2, #0x10            @ 020D0268 4228a0e1
    asr      r3, r3, #0x10            @ 020D026C 4338a0e1
    bl       sub_020B8320             @ 020D0270 2aa0ffeb
    ldr      r0, [r5, #0x8c]          @ 020D0274 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020D0278 040190e7
    bl       sub_020892D0             @ 020D027C 13e4feeb
    add      r0, r4, #1               @ 020D0280 010084e2
    lsl      r0, r0, #0x10            @ 020D0284 0008a0e1
    asr      r4, r0, #0x10            @ 020D0288 4048a0e1
    cmp      r4, #9                   @ 020D028C 090054e3
    blt      sub_020D0230             @ 020D0290 e6ffffba
    mov      r0, r5                   @ 020D0294 0500a0e1
    mov      r1, #3                   @ 020D0298 0310a0e3
    mov      r2, #7                   @ 020D029C 0720a0e3
    bl       sub_020C83D8             @ 020D02A0 4ce0ffeb
    bl       msg_alloc_slot           @ 020D02A4 c755ffeb
    ldr      r1, [r5, #0x8c]          @ 020D02A8 8c1095e5
    mov      r4, #0                   @ 020D02AC 0040a0e3
    str      r0, [r1, #0x18c]         @ 020D02B0 8c0181e5
    ldr      r0, [r5, #0x8c]          @ 020D02B4 8c0095e5
    mov      r1, r4                   @ 020D02B8 0410a0e1
    ldr      r0, [r0, #0x18c]         @ 020D02BC 8c0190e5
    bl       msg_setup_pack4          @ 020D02C0 a3d800eb
    mov      r0, r5                   @ 020D02C4 0500a0e1
    mov      r1, r4                   @ 020D02C8 0410a0e1
    bl       sub_020C6B4C             @ 020D02CC 1edaffeb
    mov      r0, r4                   @ 020D02D0 0400a0e1
    bl       thunk_020D5B34           @ 020D02D4 161600eb
    mov      r1, r0                   @ 020D02D8 0010a0e1
    mov      r0, r5                   @ 020D02DC 0500a0e1
    mov      r2, #6                   @ 020D02E0 0620a0e3
    bl       sub_020C6D20             @ 020D02E4 8ddaffeb
    mov      r0, r5                   @ 020D02E8 0500a0e1
    mov      r6, #1                   @ 020D02EC 0160a0e3
    mov      r1, r6                   @ 020D02F0 0610a0e1
    bl       format_020C80DC          @ 020D02F4 78dfffeb
    bl       msg_alloc_slot           @ 020D02F8 b255ffeb
    ldr      r2, [r5, #0x8c]          @ 020D02FC 8c2095e5
    mov      r1, r6                   @ 020D0300 0610a0e1
    str      r0, [r2, #0x194]         @ 020D0304 940182e5
    mov      r3, r6                   @ 020D0308 0630a0e1
    ldr      r0, [r5, #0x8c]          @ 020D030C 8c0095e5
    mov      r2, #2                   @ 020D0310 0220a0e3
    ldr      r0, [r0, #0x194]         @ 020D0314 940190e5
    bl       msg_load_pack            @ 020D0318 ce54ffeb
    mov      r7, r6                   @ 020D031C 0670a0e1
    mvn      r6, #0                   @ 020D0320 0060e0e3
    mov      fp, r4                   @ 020D0324 04b0a0e1

@ ======================================================================
@ sub_020D0328  [arm]  addr=0x020D0328 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5B58, sub_020D5B44, sub_020C8144, sub_0208927C, sub_020892A4, sub_020D0328, sub_020D047C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0328:
    .arm
    lsl      r8, r4, #2               @ 020D0328 0481a0e1
    mov      r0, r8                   @ 020D032C 0800a0e1
    bl       sub_020D5B58             @ 020D0330 081600eb
    mov      sl, r0                   @ 020D0334 00a0a0e1
    add      r0, r8, #1               @ 020D0338 010088e2
    bl       sub_020D5B58             @ 020D033C 051600eb
    mov      sb, r0                   @ 020D0340 0090a0e1
    add      r0, r8, #2               @ 020D0344 020088e2
    bl       sub_020D5B58             @ 020D0348 021600eb
    mov      r8, r0                   @ 020D034C 0080a0e1
    lsl      r0, r4, #1               @ 020D0350 8400a0e1
    bl       sub_020D5B44             @ 020D0354 fa1500eb
    mov      r2, r0                   @ 020D0358 0020a0e1
    mov      r0, r5                   @ 020D035C 0500a0e1
    mov      r1, r7                   @ 020D0360 0710a0e1
    bl       sub_020C8144             @ 020D0364 76dfffeb
    mov      r1, sb                   @ 020D0368 0910a0e1
    mov      r2, r8                   @ 020D036C 0820a0e1
    ldr      r8, [r5, #0x8c]          @ 020D0370 8c8095e5
    mov      r3, fp                   @ 020D0374 0b30a0e1
    ldr      r8, [r8, sl, lsl #2]     @ 020D0378 0a8198e7
    str      r6, [sp]                 @ 020D037C 00608de5
    str      r0, [sp, #4]             @ 020D0380 04008de5
    mov      r0, r8                   @ 020D0384 0800a0e1
    bl       sub_0208927C             @ 020D0388 bbe3feeb
    mov      r0, r8                   @ 020D038C 0800a0e1
    bl       sub_020892A4             @ 020D0390 c3e3feeb
    add      r0, r4, #1               @ 020D0394 010084e2
    lsl      r0, r0, #0x10            @ 020D0398 0008a0e1
    asr      r4, r0, #0x10            @ 020D039C 4048a0e1
    cmp      r4, #5                   @ 020D03A0 050054e3
    blt      sub_020D0328             @ 020D03A4 dfffffba
    mov      r0, r5                   @ 020D03A8 0500a0e1
    mov      r1, r6                   @ 020D03AC 0610a0e1
    bl       sub_020D047C             @ 020D03B0 310000eb
    add      sp, sp, #8               @ 020D03B4 08d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D03B8 f88fbde8
    .word    0xE59FC000          @ 020D03BC
    .word    0xE12FFF1C          @ 020D03C0
    .word    0x02079140          @ 020D03C4 | func pointer -> task_get_current

@ ======================================================================
@ sub_020D03C8  [arm]  addr=0x020D03C8 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D03C8:
    .arm
    push     {r3, r4, r5, lr}         @ 020D03C8 38402de9
    bl       task_get_current         @ 020D03CC 5ba3feeb
    mov      r5, r0                   @ 020D03D0 0050a0e1
    mov      r4, #0                   @ 020D03D4 0040a0e3

@ ======================================================================
@ sub_020D03D8  [arm]  addr=0x020D03D8 size=0x78  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020D03D8, resource_ref_release, msg_free_slot, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D03D8:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020D03D8 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020D03DC 040190e7
    bl       sub_020B8308             @ 020D03E0 c89fffeb
    add      r0, r4, #1               @ 020D03E4 010084e2
    lsl      r0, r0, #0x10            @ 020D03E8 0008a0e1
    asr      r4, r0, #0x10            @ 020D03EC 4048a0e1
    cmp      r4, #9                   @ 020D03F0 090054e3
    blt      sub_020D03D8             @ 020D03F4 f7ffffba
    mov      r0, #0                   @ 020D03F8 0000a0e3
    bl       resource_ref_release     @ 020D03FC 68e2feeb
    mov      r0, #3                   @ 020D0400 0300a0e3
    bl       resource_ref_release     @ 020D0404 66e2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0408 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020D040C 8c0190e5
    bl       msg_free_slot            @ 020D0410 76d800eb
    mov      r4, #1                   @ 020D0414 0140a0e3
    mov      r0, r5                   @ 020D0418 0500a0e1
    mov      r1, r4                   @ 020D041C 0410a0e1
    bl       sub_020C6B4C             @ 020D0420 c9d9ffeb
    mov      r0, r5                   @ 020D0424 0500a0e1
    mov      r1, r4                   @ 020D0428 0410a0e1
    bl       sub_020C7EFC             @ 020D042C b2deffeb
    mov      r0, r5                   @ 020D0430 0500a0e1
    mov      r1, r4                   @ 020D0434 0410a0e1
    bl       sub_020C812C             @ 020D0438 3bdfffeb
    mov      r0, r5                   @ 020D043C 0500a0e1
    mov      r1, #2                   @ 020D0440 0210a0e3
    bl       sub_020C812C             @ 020D0444 38dfffeb
    pop      {r3, r4, r5, pc}         @ 020D0448 3880bde8
    .word    0xE92D000F          @ 020D044C

@ ======================================================================
@ sub_020D0450  [arm]  addr=0x020D0450 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D047C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D0450:
    .arm
    push     {r3, lr}                 @ 020D0450 08402de9
    ldr      r1, [sp, #0xc]           @ 020D0454 0c109de5
    cmp      r1, #4                   @ 020D0458 040051e3
    popne    {r3, lr}                 @ 020D045C 0840bd18
    addne    sp, sp, #0x10            @ 020D0460 10d08d12
    bxne     lr                       @ 020D0464 1eff2f11
    ldrsh    r1, [sp, #0x14]          @ 020D0468 f411dde1
    bl       sub_020D047C             @ 020D046C 020000eb
    pop      {r3, lr}                 @ 020D0470 0840bde8
    add      sp, sp, #0x10            @ 020D0474 10d08de2
    bx       lr                       @ 020D0478 1eff2fe1

@ ======================================================================
@ sub_020D047C  [arm]  addr=0x020D047C size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020D047C:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020D047C f04f2de9
    sub      sp, sp, #0x2c            @ 020D0480 2cd04de2
    mov      r4, #0                   @ 020D0484 0040a0e3
    ldr      r7, [pc, #0x4ec]         @ 020D0488 ec749fe5 | ptr 0x0215AE50
    mov      r5, r0                   @ 020D048C 0050a0e1
    mov      sl, r1                   @ 020D0490 01a0a0e1
    mov      fp, #2                   @ 020D0494 02b0a0e3
    mov      r8, r4                   @ 020D0498 0480a0e1
    mvn      r6, #0                   @ 020D049C 0060e0e3

@ ======================================================================
@ sub_020D04A0  [arm]  addr=0x020D04A0 size=0xF0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_0208927C, sub_020892A4, sub_020D04A0, obj_flags_set, sub_020AC8E4, sub_02106474, format_0210659C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D04A0:
    .arm
    cmp      r8, #2                   @ 020D04A0 020058e3
    beq      loc_020D04DC             @ 020D04A4 0c00000a
    ldr      r0, [r5, #0x8c]          @ 020D04A8 8c0095e5
    ldr      r0, [r0, r8, lsl #2]     @ 020D04AC 080190e7
    bl       sub_020892D0             @ 020D04B0 86e3feeb
    ldr      r0, [r5, #0x8c]          @ 020D04B4 8c0095e5
    mov      r1, r4                   @ 020D04B8 0410a0e1
    ldr      sb, [r0, r8, lsl #2]     @ 020D04BC 089190e7
    mov      r2, r4                   @ 020D04C0 0420a0e1
    mov      r0, sb                   @ 020D04C4 0900a0e1
    mov      r3, r4                   @ 020D04C8 0430a0e1
    stm      sp, {r6, r7}             @ 020D04CC c0008de8
    bl       sub_0208927C             @ 020D04D0 69e3feeb
    mov      r0, sb                   @ 020D04D4 0900a0e1
    bl       sub_020892A4             @ 020D04D8 71e3feeb
loc_020D04DC:
    add      r0, r8, #1               @ 020D04DC 010088e2
    lsl      r0, r0, #0x10            @ 020D04E0 0008a0e1
    asr      r8, r0, #0x10            @ 020D04E4 4088a0e1
    cmp      r8, #9                   @ 020D04E8 090058e3
    blt      sub_020D04A0             @ 020D04EC ebffffba
    ldr      r0, [r5, #0x8c]          @ 020D04F0 8c0095e5
    mov      r1, fp                   @ 020D04F4 0b10a0e1
    ldr      r0, [r0, #0x2c]          @ 020D04F8 2c0090e5
    bl       obj_flags_set            @ 020D04FC e0d2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0500 8c0095e5
    mov      r1, fp                   @ 020D0504 0b10a0e1
    ldr      r0, [r0, #0x30]          @ 020D0508 300090e5
    bl       obj_flags_set            @ 020D050C dcd2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0510 8c0095e5
    mov      r1, fp                   @ 020D0514 0b10a0e1
    ldr      r0, [r0, #0x34]          @ 020D0518 340090e5
    bl       obj_flags_set            @ 020D051C d8d2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0520 8c0095e5
    mov      r1, fp                   @ 020D0524 0b10a0e1
    ldr      r0, [r0, #0x38]          @ 020D0528 380090e5
    bl       obj_flags_set            @ 020D052C d4d2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0530 8c0095e5
    mov      r1, fp                   @ 020D0534 0b10a0e1
    ldr      r0, [r0, #0x3c]          @ 020D0538 3c0090e5
    bl       obj_flags_set            @ 020D053C d0d2feeb
    sub      r0, fp, #3               @ 020D0540 03004be2
    cmp      sl, r0                   @ 020D0544 00005ae1
    addeq    sp, sp, #0x2c            @ 020D0548 2cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D054C f08fbd08
    mov      r0, sl                   @ 020D0550 0a00a0e1
    bl       sub_020AC8E4             @ 020D0554 e270ffeb
    mov      sl, r0                   @ 020D0558 00a0a0e1
    ldrsh    r0, [sl, #4]             @ 020D055C f400dae1
    bl       sub_02106474             @ 020D0560 c3d700eb
    ldr      r2, [r5, #0x8c]          @ 020D0564 8c2095e5
    mov      r6, r0                   @ 020D0568 0060a0e1
    ldrsh    r1, [sl, #6]             @ 020D056C f610dae1
    ldr      r0, [r2, #0x18c]         @ 020D0570 8c0192e5
    bl       format_0210659C          @ 020D0574 08d800eb
    mov      r7, r0                   @ 020D0578 0070a0e1
    cmp      r6, #0                   @ 020D057C 000056e3
    cmpne    r7, #0                   @ 020D0580 00005713
    addeq    sp, sp, #0x2c            @ 020D0584 2cd08d02
    popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0588 f08fbd08
    mov      r8, #0                   @ 020D058C 0080a0e3

@ ======================================================================
@ sub_020D0590  [arm]  addr=0x020D0590 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020892D0, sub_020D0590, sub_0208927C, sub_020892A4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0590:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020D0590 8c0095e5
    ldr      r0, [r0, r8, lsl #2]     @ 020D0594 080190e7
    bl       sub_020892D0             @ 020D0598 4ce3feeb
    add      r0, r8, #1               @ 020D059C 010088e2
    lsl      r0, r0, #0x10            @ 020D05A0 0008a0e1
    asr      r8, r0, #0x10            @ 020D05A4 4088a0e1
    cmp      r8, #2                   @ 020D05A8 020058e3
    blt      sub_020D0590             @ 020D05AC f7ffffba
    ldr      r0, [r5, #0x8c]          @ 020D05B0 8c0095e5
    mvn      sb, #0                   @ 020D05B4 0090e0e3
    ldr      r8, [r0]                 @ 020D05B8 008090e5
    mov      r1, r4                   @ 020D05BC 0410a0e1
    str      sb, [sp]                 @ 020D05C0 00908de5
    mov      r0, r8                   @ 020D05C4 0800a0e1
    mov      r2, r4                   @ 020D05C8 0420a0e1
    mov      r3, r4                   @ 020D05CC 0430a0e1
    str      r6, [sp, #4]             @ 020D05D0 04608de5
    bl       sub_0208927C             @ 020D05D4 28e3feeb
    mov      r0, r8                   @ 020D05D8 0800a0e1
    bl       sub_020892A4             @ 020D05DC 30e3feeb
    ldr      r0, [r5, #0x8c]          @ 020D05E0 8c0095e5
    mov      r1, r4                   @ 020D05E4 0410a0e1
    ldr      r6, [r0, #4]             @ 020D05E8 046090e5
    mov      r2, r4                   @ 020D05EC 0420a0e1
    str      sb, [sp]                 @ 020D05F0 00908de5
    mov      r3, r4                   @ 020D05F4 0430a0e1
    mov      r0, r6                   @ 020D05F8 0600a0e1
    str      r7, [sp, #4]             @ 020D05FC 04708de5
    bl       sub_0208927C             @ 020D0600 1de3feeb
    mov      r0, r6                   @ 020D0604 0600a0e1
    bl       sub_020892A4             @ 020D0608 25e3feeb
    ldr      r0, [r5, #0x8c]          @ 020D060C 8c0095e5
    ldr      r0, [r0, #0x10]          @ 020D0610 100090e5
    bl       sub_020892D0             @ 020D0614 2de3feeb
    mov      r4, #1                   @ 020D0618 0140a0e3
    mov      fp, #0                   @ 020D061C 00b0a0e3

@ ======================================================================
@ sub_020D0620  [arm]  addr=0x020D0620 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5B58, sub_020D5B44, sub_020C8144, sub_0208927C, sub_020892A4, sub_020D0620, sub_020D06D8, sub_020B8598
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0620:
    .arm
    lsl      r6, r4, #2               @ 020D0620 0461a0e1
    mov      r0, r6                   @ 020D0624 0600a0e1
    bl       sub_020D5B58             @ 020D0628 4a1500eb
    mov      r8, r0                   @ 020D062C 0080a0e1
    add      r0, r6, #1               @ 020D0630 010086e2
    bl       sub_020D5B58             @ 020D0634 471500eb
    mov      r7, r0                   @ 020D0638 0070a0e1
    add      r0, r6, #2               @ 020D063C 020086e2
    bl       sub_020D5B58             @ 020D0640 441500eb
    mov      r6, r0                   @ 020D0644 0060a0e1
    lsl      r0, r4, #1               @ 020D0648 8400a0e1
    bl       sub_020D5B44             @ 020D064C 3c1500eb
    mov      r2, r0                   @ 020D0650 0020a0e1
    mov      r0, r5                   @ 020D0654 0500a0e1
    mov      r1, #1                   @ 020D0658 0110a0e3
    bl       sub_020C8144             @ 020D065C b8deffeb
    mov      r2, r6                   @ 020D0660 0620a0e1
    ldr      r6, [r5, #0x8c]          @ 020D0664 8c6095e5
    mov      r1, r7                   @ 020D0668 0710a0e1
    ldr      r6, [r6, r8, lsl #2]     @ 020D066C 086196e7
    mov      r3, fp                   @ 020D0670 0b30a0e1
    str      sb, [sp]                 @ 020D0674 00908de5
    str      r0, [sp, #4]             @ 020D0678 04008de5
    mov      r0, r6                   @ 020D067C 0600a0e1
    bl       sub_0208927C             @ 020D0680 fde2feeb
    mov      r0, r6                   @ 020D0684 0600a0e1
    bl       sub_020892A4             @ 020D0688 05e3feeb
    add      r0, r4, #1               @ 020D068C 010084e2
    lsl      r0, r0, #0x10            @ 020D0690 0008a0e1
    asr      r4, r0, #0x10            @ 020D0694 4048a0e1
    cmp      r4, #5                   @ 020D0698 050054e3
    blt      sub_020D0620             @ 020D069C dfffffba
    ldr      r0, [sl, #8]             @ 020D06A0 08009ae5
    mov      r6, #2                   @ 020D06A4 0260a0e3
    str      r0, [sp, #8]             @ 020D06A8 08008de5
    cmp      r0, #0                   @ 020D06AC 000050e3
    ble      sub_020D06D8             @ 020D06B0 080000da
    mov      r0, #8                   @ 020D06B4 0800a0e3
    stm      sp, {r0, fp}             @ 020D06B8 01088de8
    ldr      r0, [r5, #0x8c]          @ 020D06BC 8c0095e5
    ldr      r1, [sl, #8]             @ 020D06C0 08109ae5
    ldr      r0, [r0, #0x18]          @ 020D06C4 180090e5
    mov      r3, fp                   @ 020D06C8 0b30a0e1
    mov      r2, #0x30                @ 020D06CC 3020a0e3
    bl       sub_020B8598             @ 020D06D0 b09fffeb
    b        loc_020D06F0             @ 020D06D4 050000ea

@ ======================================================================
@ sub_020D06D8  [arm]  addr=0x020D06D8 size=0x284  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B86B4, obj_flags_clear, species_get_info, obj_destroy, thunk_020D5B34, sub_020B806C, sub_02084E94, obj_set_position ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D06D8:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020D06D8 8c0095e5
    mov      r3, fp                   @ 020D06DC 0b30a0e1
    ldr      r0, [r0, #0x18]          @ 020D06E0 180090e5
    mov      r1, #6                   @ 020D06E4 0610a0e3
    mov      r2, #8                   @ 020D06E8 0820a0e3
    bl       sub_020B86B4             @ 020D06EC f09fffeb
loc_020D06F0:
    ldr      r0, [r5, #0x8c]          @ 020D06F0 8c0095e5
    mov      r1, r6                   @ 020D06F4 0610a0e1
    ldr      r0, [r0, #0x2c]          @ 020D06F8 2c0090e5
    bl       obj_flags_clear          @ 020D06FC 6ad2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0700 8c0095e5
    mov      r1, r6                   @ 020D0704 0610a0e1
    ldr      r0, [r0, #0x30]          @ 020D0708 300090e5
    bl       obj_flags_clear          @ 020D070C 66d2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0710 8c0095e5
    mov      r1, r6                   @ 020D0714 0610a0e1
    ldr      r0, [r0, #0x34]          @ 020D0718 340090e5
    bl       obj_flags_clear          @ 020D071C 62d2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0720 8c0095e5
    mov      r1, r6                   @ 020D0724 0610a0e1
    ldr      r0, [r0, #0x38]          @ 020D0728 380090e5
    bl       obj_flags_clear          @ 020D072C 5ed2feeb
    ldr      r0, [r5, #0x8c]          @ 020D0730 8c0095e5
    mov      r1, r6                   @ 020D0734 0610a0e1
    ldr      r0, [r0, #0x3c]          @ 020D0738 3c0090e5
    bl       obj_flags_clear          @ 020D073C 5ad2feeb
    ldr      r0, [sl, #0xc]           @ 020D0740 0c009ae5
    mov      r7, #0                   @ 020D0744 0070a0e3
    ldrsh    r0, [r0, #0x10]          @ 020D0748 f001d0e1
    bl       species_get_info         @ 020D074C 2170ffeb
    movs     r4, r0                   @ 020D0750 0040b0e1
    ldrne    r1, [r4, #4]             @ 020D0754 04109415
    subne    r0, r7, #1               @ 020D0758 01004712
    ldrshne  r1, [r1]                 @ 020D075C f010d111
    cmpne    r1, r0                   @ 020D0760 00005111
    beq      loc_020D07F4             @ 020D0764 2200000a
    ldr      r0, [r5, #0x8c]          @ 020D0768 8c0095e5
    ldr      r0, [r0, #0x30]          @ 020D076C 300090e5
    bl       obj_destroy              @ 020D0770 8bd1feeb
    mov      r0, r6                   @ 020D0774 0600a0e1
    bl       thunk_020D5B34           @ 020D0778 ed1400eb
    ldr      r3, [r4, #4]             @ 020D077C 043094e5
    ldr      r1, [r5, #0x20]          @ 020D0780 201095e5
    ldr      r2, [r5, #0x30]          @ 020D0784 302095e5
    lsl      r1, r1, #0x10            @ 020D0788 0118a0e1
    lsl      r2, r2, #0x10            @ 020D078C 0228a0e1
    ldrsh    r3, [r3]                 @ 020D0790 f030d3e1
    asr      r1, r1, #0x10            @ 020D0794 4118a0e1
    asr      r2, r2, #0x10            @ 020D0798 4228a0e1
    bl       sub_020B806C             @ 020D079C 329effeb
    ldr      r2, [r5, #0x8c]          @ 020D07A0 8c2095e5
    add      r1, sp, #8               @ 020D07A4 08108de2
    str      r0, [r2, #0x30]          @ 020D07A8 300082e5
    ldr      r0, [r5, #0x8c]          @ 020D07AC 8c0095e5
    add      r2, sp, #0xc             @ 020D07B0 0c208de2
    ldr      r0, [r0, #0x30]          @ 020D07B4 300090e5
    bl       sub_02084E94             @ 020D07B8 b5d1feeb
    ldr      r0, [sl, #0xc]           @ 020D07BC 0c009ae5
    ldr      r1, [sp, #8]             @ 020D07C0 08109de5
    ldrsb    r0, [r0, #0x12]          @ 020D07C4 d201d0e1
    ldr      r2, [sp, #0xc]           @ 020D07C8 0c209de5
    add      r1, r1, r0               @ 020D07CC 001081e0
    str      r1, [sp, #8]             @ 020D07D0 08108de5
    ldr      r0, [sl, #0xc]           @ 020D07D4 0c009ae5
    ldrsb    r0, [r0, #0x13]          @ 020D07D8 d301d0e1
    add      r2, r2, r0               @ 020D07DC 002082e0
    str      r2, [sp, #0xc]           @ 020D07E0 0c208de5
    ldr      r0, [r5, #0x8c]          @ 020D07E4 8c0095e5
    ldr      r0, [r0, #0x30]          @ 020D07E8 300090e5
    bl       obj_set_position         @ 020D07EC 9cd1feeb
    mov      r7, #1                   @ 020D07F0 0170a0e3
loc_020D07F4:
    cmp      r7, #0                   @ 020D07F4 000057e3
    bne      loc_020D080C             @ 020D07F8 0300001a
    ldr      r0, [r5, #0x8c]          @ 020D07FC 8c0095e5
    mov      r1, #2                   @ 020D0800 0210a0e3
    ldr      r0, [r0, #0x30]          @ 020D0804 300090e5
    bl       obj_flags_set            @ 020D0808 1dd2feeb
loc_020D080C:
    ldrsb    r1, [sl, #2]             @ 020D080C d210dae1
    mov      r4, #7                   @ 020D0810 0740a0e3
    add      r2, sp, #0x10            @ 020D0814 10208de2
    mov      r0, r4                   @ 020D0818 0400a0e1
    bl       sub_020C6E30             @ 020D081C 83d9ffeb
    ldr      r0, [r5, #0x8c]          @ 020D0820 8c0095e5
    ldrh     r1, [sp, #0x28]          @ 020D0824 b812dde1
    ldr      r0, [r0, #0x38]          @ 020D0828 380090e5
    bl       sub_02084F00             @ 020D082C b3d1feeb
    sub      r0, r4, #8               @ 020D0830 080044e2
    str      r0, [sp, #8]             @ 020D0834 08008de5
    ldr      r1, [sl, #0xc]           @ 020D0838 0c109ae5
    ldrsh    r0, [r1]                 @ 020D083C f000d1e1
    cmp      r0, #0                   @ 020D0840 000050e3
    ldrsh    r0, [r1, #2]             @ 020D0844 f200d1e1
    bne      loc_020D0854             @ 020D0848 0100001a
    bl       sub_0210FE40             @ 020D084C 7bfd00eb
    b        loc_020D0858             @ 020D0850 000000ea
loc_020D0854:
    bl       sub_0210FE04             @ 020D0854 6afd00eb
loc_020D0858:
    cmp      r0, #0                   @ 020D0858 000050e3
    ldrne    r0, [r0, #8]             @ 020D085C 08009015
    strne    r0, [sp, #8]             @ 020D0860 08008d15
    ldr      r0, [sp, #8]             @ 020D0864 08009de5
    cmn      r0, #1                   @ 020D0868 010070e3
    ldr      r0, [r5, #0x8c]          @ 020D086C 8c0095e5
    beq      loc_020D08B8             @ 020D0870 1000000a
    ldr      r0, [r0, #0x34]          @ 020D0874 340090e5
    bl       obj_destroy              @ 020D0878 49d1feeb
    mov      r0, #3                   @ 020D087C 0300a0e3
    bl       thunk_020D5B34           @ 020D0880 ab1400eb
    ldr      r1, [r5, #0x20]          @ 020D0884 201095e5
    ldr      r2, [r5, #0x30]          @ 020D0888 302095e5
    ldr      r3, [sp, #8]             @ 020D088C 08309de5
    lsl      r1, r1, #0x10            @ 020D0890 0118a0e1
    lsl      r2, r2, #0x10            @ 020D0894 0228a0e1
    lsl      r3, r3, #0x10            @ 020D0898 0338a0e1
    asr      r1, r1, #0x10            @ 020D089C 4118a0e1
    asr      r2, r2, #0x10            @ 020D08A0 4228a0e1
    asr      r3, r3, #0x10            @ 020D08A4 4338a0e1
    bl       sub_020B806C             @ 020D08A8 ef9dffeb
    ldr      r1, [r5, #0x8c]          @ 020D08AC 8c1095e5
    str      r0, [r1, #0x34]          @ 020D08B0 340081e5
    b        loc_020D08C4             @ 020D08B4 020000ea
loc_020D08B8:
    ldr      r0, [r0, #0x34]          @ 020D08B8 340090e5
    mov      r1, #2                   @ 020D08BC 0210a0e3
    bl       obj_flags_set            @ 020D08C0 efd1feeb
loc_020D08C4:
    ldr      r0, [sl, #0xc]           @ 020D08C4 0c009ae5
    ldrsb    r0, [r0, #8]             @ 020D08C8 d800d0e1
    cmp      r0, #0                   @ 020D08CC 000050e3
    beq      loc_020D0920             @ 020D08D0 1200000a
    bl       sub_020C8C38             @ 020D08D4 d7e0ffeb
    mov      r2, r0                   @ 020D08D8 0020a0e1
    mvn      r4, #0                   @ 020D08DC 0040e0e3
    cmp      r2, r4                   @ 020D08E0 040052e1
    beq      loc_020D0920             @ 020D08E4 0d00000a
    mov      r0, r5                   @ 020D08E8 0500a0e1
    mov      r1, #2                   @ 020D08EC 0210a0e3
    bl       sub_020C8144             @ 020D08F0 13deffeb
    mov      r1, #0                   @ 020D08F4 0010a0e3
    ldr      r3, [r5, #0x8c]          @ 020D08F8 8c3095e5
    mov      r2, r1                   @ 020D08FC 0120a0e1
    ldr      r6, [r3, #0x1c]          @ 020D0900 1c6093e5
    mov      r3, r1                   @ 020D0904 0130a0e1
    str      r4, [sp]                 @ 020D0908 00408de5
    str      r0, [sp, #4]             @ 020D090C 04008de5
    mov      r0, r6                   @ 020D0910 0600a0e1
    bl       sub_0208927C             @ 020D0914 58e2feeb
    mov      r0, r6                   @ 020D0918 0600a0e1
    bl       sub_020892A4             @ 020D091C 60e2feeb
loc_020D0920:
    ldr      r0, [sl, #0xc]           @ 020D0920 0c009ae5
    ldrsh    r1, [r0, #0xe]           @ 020D0924 fe10d0e1
    str      r1, [sp, #8]             @ 020D0928 08108de5
    cmp      r1, #0                   @ 020D092C 000051e3
    ble      sub_020D095C             @ 020D0930 090000da
    mov      r0, #8                   @ 020D0934 0800a0e3
    str      r0, [sp]                 @ 020D0938 00008de5
    mov      r3, #0                   @ 020D093C 0030a0e3
    str      r3, [sp, #4]             @ 020D0940 04308de5
    ldr      r0, [r5, #0x8c]          @ 020D0944 8c0095e5
    mov      r2, #0x18                @ 020D0948 1820a0e3
    ldr      r0, [r0, #0x20]          @ 020D094C 200090e5
    bl       sub_020B8598             @ 020D0950 109fffeb
    add      sp, sp, #0x2c            @ 020D0954 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0958 f08fbde8

@ ======================================================================
@ sub_020D095C  [arm]  addr=0x020D095C size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B86B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D095C:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020D095C 8c0095e5
    mov      r2, #0                   @ 020D0960 0020a0e3
    ldr      r0, [r0, #0x20]          @ 020D0964 200090e5
    mov      r3, r2                   @ 020D0968 0230a0e1
    mov      r1, #4                   @ 020D096C 0410a0e3
    bl       sub_020B86B4             @ 020D0970 4f9fffeb
    add      sp, sp, #0x2c            @ 020D0974 2cd08de2
    pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0978 f08fbde8
    .word    0x0215AE50          @ 020D097C

@ ======================================================================
@ sub_020D0980  [arm]  addr=0x020D0980 size=0x17C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5B20, sub_020C7E50, sub_020D5B7C, sub_020B802C, resource_ref_acquire, thunk_020D5B6C, sub_020B8320, sub_020892D0 ...
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D0980:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020D0980 f8402de9
    sub      sp, sp, #8               @ 020D0984 08d04de2
    mov      r7, r0                   @ 020D0988 0070a0e1
    ldr      r0, [r7, #0x8c]          @ 020D098C 8c0097e5
    mov      r6, #0                   @ 020D0990 0060a0e3
    add      r1, r0, #0x200           @ 020D0994 021c80e2
    mov      r0, r6                   @ 020D0998 0600a0e1
    strh     r6, [r1, #0x18]          @ 020D099C b861c1e1
    bl       sub_020D5B20             @ 020D09A0 5e1400eb
    mov      r5, #1                   @ 020D09A4 0150a0e3
    mov      r1, r0                   @ 020D09A8 0010a0e1
    mov      r0, r7                   @ 020D09AC 0700a0e1
    mov      r2, r5                   @ 020D09B0 0520a0e1
    bl       sub_020C7E50             @ 020D09B4 25ddffeb
    mov      r0, r5                   @ 020D09B8 0500a0e1
    bl       sub_020D5B7C             @ 020D09BC 6e1400eb
    sub      r4, r5, #2               @ 020D09C0 024045e2
    str      r4, [sp]                 @ 020D09C4 00408de5
    str      r4, [sp, #4]             @ 020D09C8 04408de5
    ldr      r1, [r7, #0x20]          @ 020D09CC 201097e5
    ldr      r2, [r7, #0x24]          @ 020D09D0 242097e5
    lsl      r1, r1, #0x10            @ 020D09D4 0118a0e1
    asr      r1, r1, #0x10            @ 020D09D8 4118a0e1
    lsl      r2, r2, #0x10            @ 020D09DC 0228a0e1
    asr      r2, r2, #0x10            @ 020D09E0 4228a0e1
    ldr      r3, [r7, #0x28]          @ 020D09E4 283097e5
    lsl      r3, r3, #0x10            @ 020D09E8 0338a0e1
    asr      r3, r3, #0x10            @ 020D09EC 4338a0e1
    bl       sub_020B802C             @ 020D09F0 8d9dffeb
    mov      r0, r6                   @ 020D09F4 0600a0e1
    bl       resource_ref_acquire     @ 020D09F8 cbe0feeb
    mov      r0, #9                   @ 020D09FC 0900a0e3
    bl       thunk_020D5B6C           @ 020D0A00 591400eb
    mov      r1, r0                   @ 020D0A04 0010a0e1
    ldr      r0, [r7, #0x28]          @ 020D0A08 280097e5
    lsl      r0, r0, #0x10            @ 020D0A0C 0008a0e1
    asr      r0, r0, #0x10            @ 020D0A10 4008a0e1
    str      r0, [sp]                 @ 020D0A14 00008de5
    ldr      r0, [r7, #0x8c]          @ 020D0A18 8c0097e5
    ldr      r2, [r7, #0x20]          @ 020D0A1C 202097e5
    ldr      r0, [r0]                 @ 020D0A20 000090e5
    lsl      r2, r2, #0x10            @ 020D0A24 0228a0e1
    asr      r2, r2, #0x10            @ 020D0A28 4228a0e1
    ldr      r3, [r7, #0x24]          @ 020D0A2C 243097e5
    sub      r3, r3, #1               @ 020D0A30 013043e2
    lsl      r3, r3, #0x10            @ 020D0A34 0338a0e1
    asr      r3, r3, #0x10            @ 020D0A38 4338a0e1
    bl       sub_020B8320             @ 020D0A3C 379effeb
    ldr      r0, [r7, #0x8c]          @ 020D0A40 8c0097e5
    ldr      r0, [r0]                 @ 020D0A44 000090e5
    bl       sub_020892D0             @ 020D0A48 20e2feeb
    mov      r0, r7                   @ 020D0A4C 0700a0e1
    mov      r1, r5                   @ 020D0A50 0510a0e1
    bl       format_020C80DC          @ 020D0A54 a0ddffeb
    mov      r2, r4                   @ 020D0A58 0420a0e1
    mov      r0, r7                   @ 020D0A5C 0700a0e1
    mov      r1, #3                   @ 020D0A60 0310a0e3
    bl       sub_020C7294             @ 020D0A64 0adaffeb
    ldr      r2, [r7, #0x8c]          @ 020D0A68 8c2097e5
    mov      r1, r5                   @ 020D0A6C 0510a0e1
    add      r2, r2, #0x200           @ 020D0A70 022c82e2
    strh     r0, [r2, #0x10]          @ 020D0A74 b001c2e1
    mov      r0, r7                   @ 020D0A78 0700a0e1
    mov      r2, #0x47                @ 020D0A7C 4720a0e3
    bl       sub_020C8144             @ 020D0A80 afddffeb
    ldr      r2, [r7, #0x8c]          @ 020D0A84 8c2097e5
    mov      r1, #4                   @ 020D0A88 0410a0e3
    add      r2, r2, #0x200           @ 020D0A8C 022c82e2
    ldrsh    r4, [r2, #0x10]          @ 020D0A90 f041d2e1
    mov      r2, r6                   @ 020D0A94 0620a0e1
    mov      r3, r6                   @ 020D0A98 0630a0e1
    str      r4, [sp]                 @ 020D0A9C 00408de5
    str      r0, [sp, #4]             @ 020D0AA0 04008de5
    mov      r0, r7                   @ 020D0AA4 0700a0e1
    bl       sub_020C67B0             @ 020D0AA8 40d7ffeb
    ldr      r0, [r7, #0x8c]          @ 020D0AAC 8c0097e5
    add      r0, r0, #0x200           @ 020D0AB0 020c80e2
    ldrsh    r0, [r0, #0x10]          @ 020D0AB4 f001d0e1
    cmp      r0, #0                   @ 020D0AB8 000050e3
    bne      loc_020D0AC8             @ 020D0ABC 0100001a
    mov      r0, r5                   @ 020D0AC0 0500a0e1
    b        loc_020D0ACC             @ 020D0AC4 000000ea
loc_020D0AC8:
    mov      r0, r6                   @ 020D0AC8 0600a0e1
loc_020D0ACC:
    bl       thunk_020930A8           @ 020D0ACC 7509ffeb
    mov      r5, #0                   @ 020D0AD0 0050a0e3
    mov      r0, r7                   @ 020D0AD4 0700a0e1
    mov      r1, r5                   @ 020D0AD8 0510a0e1
    bl       sub_020C6B4C             @ 020D0ADC 1ad8ffeb
    mov      r0, #6                   @ 020D0AE0 0600a0e3
    bl       thunk_020D5B34           @ 020D0AE4 121400eb
    mov      r1, r0                   @ 020D0AE8 0010a0e1
    mov      r0, r7                   @ 020D0AEC 0700a0e1
    mov      r2, #1                   @ 020D0AF0 0120a0e3
    bl       sub_020C6D20             @ 020D0AF4 89d8ffeb
    mov      r4, #5                   @ 020D0AF8 0540a0e3

@ ======================================================================
@ sub_020D0AFC  [arm]  addr=0x020D0AFC size=0x124  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5BA0, sub_020B8E74, sub_020D0AFC, sub_020C8144, thunk_020B8F30, sub_020D5B44, sub_0208927C, sub_020892A4 ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0AFC:
    .arm
    mov      r0, r5                   @ 020D0AFC 0500a0e1
    bl       sub_020D5BA0             @ 020D0B00 261400eb
    ldr      r1, [r7, #0x20]          @ 020D0B04 201097e5
    ldr      r2, [r7, #0x2c]          @ 020D0B08 2c2097e5
    lsl      r1, r1, #0x10            @ 020D0B0C 0118a0e1
    lsl      r2, r2, #0x10            @ 020D0B10 0228a0e1
    mov      r3, r4                   @ 020D0B14 0430a0e1
    asr      r1, r1, #0x10            @ 020D0B18 4118a0e1
    asr      r2, r2, #0x10            @ 020D0B1C 4228a0e1
    bl       sub_020B8E74             @ 020D0B20 d3a0ffeb
    add      r1, r5, #1               @ 020D0B24 011085e2
    ldr      r2, [r7, #0x8c]          @ 020D0B28 8c2097e5
    lsl      r1, r1, #0x10            @ 020D0B2C 0118a0e1
    add      r2, r2, r5, lsl #2       @ 020D0B30 052182e0
    asr      r5, r1, #0x10            @ 020D0B34 4158a0e1
    str      r0, [r2, #0x124]         @ 020D0B38 240182e5
    cmp      r5, #2                   @ 020D0B3C 020055e3
    blt      sub_020D0AFC             @ 020D0B40 edffffba
    mov      r5, #1                   @ 020D0B44 0150a0e3
    mov      r0, r7                   @ 020D0B48 0700a0e1
    mov      r1, r5                   @ 020D0B4C 0510a0e1
    mov      r2, #0x38                @ 020D0B50 3820a0e3
    bl       sub_020C8144             @ 020D0B54 7addffeb
    ldr      r2, [r7, #0x8c]          @ 020D0B58 8c2097e5
    mov      r1, r0                   @ 020D0B5C 0010a0e1
    ldr      r0, [r2, #0x124]         @ 020D0B60 240192e5
    bl       thunk_020B8F30           @ 020D0B64 f1a0ffeb
    mov      r0, r7                   @ 020D0B68 0700a0e1
    mov      r1, r5                   @ 020D0B6C 0510a0e1
    mov      r2, #0x37                @ 020D0B70 3720a0e3
    bl       sub_020C8144             @ 020D0B74 72ddffeb
    mov      r1, r0                   @ 020D0B78 0010a0e1
    ldr      r0, [r7, #0x8c]          @ 020D0B7C 8c0097e5
    ldr      r0, [r0, #0x128]         @ 020D0B80 280190e5
    bl       thunk_020B8F30           @ 020D0B84 e9a0ffeb
    mov      r4, #0xa                 @ 020D0B88 0a40a0e3
    mov      r0, r4                   @ 020D0B8C 0400a0e1
    bl       sub_020D5B44             @ 020D0B90 eb1300eb
    mov      r1, r5                   @ 020D0B94 0510a0e1
    mov      r2, r0                   @ 020D0B98 0020a0e1
    mov      r0, r7                   @ 020D0B9C 0700a0e1
    bl       sub_020C8144             @ 020D0BA0 67ddffeb
    sub      r5, r4, #0xb             @ 020D0BA4 0b5044e2
    ldr      r1, [r7, #0x8c]          @ 020D0BA8 8c1097e5
    mov      r4, #0                   @ 020D0BAC 0040a0e3
    ldr      r6, [r1]                 @ 020D0BB0 006091e5
    mov      r1, r4                   @ 020D0BB4 0410a0e1
    str      r5, [sp]                 @ 020D0BB8 00508de5
    str      r0, [sp, #4]             @ 020D0BBC 04008de5
    mov      r0, r6                   @ 020D0BC0 0600a0e1
    mov      r2, r4                   @ 020D0BC4 0420a0e1
    mov      r3, r4                   @ 020D0BC8 0430a0e1
    bl       sub_0208927C             @ 020D0BCC aae1feeb
    mov      r0, r6                   @ 020D0BD0 0600a0e1
    bl       sub_020892A4             @ 020D0BD4 b2e1feeb
    mov      r0, r7                   @ 020D0BD8 0700a0e1
    bl       sub_020C879C             @ 020D0BDC eedeffeb
    mov      r2, r4                   @ 020D0BE0 0420a0e1
    mov      r3, r5                   @ 020D0BE4 0530a0e1
    ldr      r0, [r7, #0x8c]          @ 020D0BE8 8c0097e5
    mov      r1, #0xf                 @ 020D0BEC 0f10a0e3
    add      r0, r0, #0x19c           @ 020D0BF0 670f80e2
    bl       sub_020B8A78             @ 020D0BF4 9f9fffeb
    ldr      r1, [r7, #0x8c]          @ 020D0BF8 8c1097e5
    ldr      r0, [r1, #0x1d4]         @ 020D0BFC d40191e5
    orr      r0, r0, #1               @ 020D0C00 010080e3
    str      r0, [r1, #0x1d4]         @ 020D0C04 d40181e5
    ldr      r1, [r7, #0x8c]          @ 020D0C08 8c1097e5
    ldr      r0, [r1, #0x1d4]         @ 020D0C0C d40191e5
    orr      r0, r0, #2               @ 020D0C10 020080e3
    str      r0, [r1, #0x1d4]         @ 020D0C14 d40181e5
    add      sp, sp, #8               @ 020D0C18 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020D0C1C f880bde8

@ ======================================================================
@ sub_020D0C20  [arm]  addr=0x020D0C20 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020D0CB4, sub_020D0F40
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D0C20:
    .arm
    push     {r4, lr}                 @ 020D0C20 10402de9
    bl       task_get_current         @ 020D0C24 45a1feeb
    mov      r4, r0                   @ 020D0C28 0040a0e1
    bl       sub_020D0CB4             @ 020D0C2C 200000eb
    mov      r0, r4                   @ 020D0C30 0400a0e1
    bl       sub_020D0F40             @ 020D0C34 c10000eb
    pop      {r4, pc}                 @ 020D0C38 1080bde8

@ ======================================================================
@ sub_020D0C3C  [arm]  addr=0x020D0C3C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current, sub_020B8308, resource_ref_release, thunk_02092F3C, sub_020C6B4C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D0C3C:
    .arm
    push     {r3, r4, r5, lr}         @ 020D0C3C 38402de9
    bl       task_get_current         @ 020D0C40 3ea1feeb
    mov      r4, r0                   @ 020D0C44 0040a0e1
    ldr      r0, [r4, #0x8c]          @ 020D0C48 8c0094e5
    ldr      r0, [r0]                 @ 020D0C4C 000090e5
    bl       sub_020B8308             @ 020D0C50 ac9dffeb
    mov      r5, #0                   @ 020D0C54 0050a0e3
    mov      r0, r5                   @ 020D0C58 0500a0e1
    bl       resource_ref_release     @ 020D0C5C 50e0feeb
    bl       thunk_02092F3C           @ 020D0C60 b508ffeb
    mov      r0, r4                   @ 020D0C64 0400a0e1
    mov      r1, #1                   @ 020D0C68 0110a0e3
    bl       sub_020C6B4C             @ 020D0C6C b6d7ffeb

@ ======================================================================
@ sub_020D0C70  [arm]  addr=0x020D0C70 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B8F48, sub_020D0C70, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0C70:
    .arm
    ldr      r0, [r4, #0x8c]          @ 020D0C70 8c0094e5
    add      r0, r0, r5, lsl #2       @ 020D0C74 050180e0
    ldr      r0, [r0, #0x124]         @ 020D0C78 240190e5
    bl       thunk_020B8F48           @ 020D0C7C b1a0ffeb
    add      r0, r5, #1               @ 020D0C80 010085e2
    lsl      r0, r0, #0x10            @ 020D0C84 0008a0e1
    asr      r5, r0, #0x10            @ 020D0C88 4058a0e1
    cmp      r5, #2                   @ 020D0C8C 020055e3
    blt      sub_020D0C70             @ 020D0C90 f6ffffba
    mov      r5, #1                   @ 020D0C94 0150a0e3
    mov      r0, r4                   @ 020D0C98 0400a0e1
    mov      r1, r5                   @ 020D0C9C 0510a0e1
    bl       sub_020C7EFC             @ 020D0CA0 95dcffeb
    mov      r0, r4                   @ 020D0CA4 0400a0e1
    mov      r1, r5                   @ 020D0CA8 0510a0e1
    bl       sub_020C812C             @ 020D0CAC 1eddffeb
    pop      {r3, r4, r5, pc}         @ 020D0CB0 3880bde8

@ ======================================================================
@ sub_020D0CB4  [arm]  addr=0x020D0CB4 size=0x1B4  category=unknown
@   - Uses multiply instructions
@   - Contains a loop
@   - Calls: sub_020B8A98, sub_0209310C, sub_020936E4, sub_020D0E68, sub_020AC8E4, sub_02106474, sub_02093398, thunk_0209320C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0CB4:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020D0CB4 f84f2de9
    sub      sp, sp, #0x10            @ 020D0CB8 10d04de2
    mov      sl, r0                   @ 020D0CBC 00a0a0e1
    ldr      r1, [sl, #0x8c]          @ 020D0CC0 8c109ae5
    add      r0, r1, #0x200           @ 020D0CC4 020c81e2
    ldrsh    r0, [r0, #0x10]          @ 020D0CC8 f001d0e1
    cmp      r0, #0                   @ 020D0CCC 000050e3
    addle    sp, sp, #0x10            @ 020D0CD0 10d08dd2
    pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0CD4 f88fbdd8
    add      r0, r1, #0x19c           @ 020D0CD8 670f81e2
    bl       sub_020B8A98             @ 020D0CDC 6d9fffeb
    ldr      r1, [sl, #0x8c]          @ 020D0CE0 8c109ae5
    add      r2, sp, #8               @ 020D0CE4 08208de2
    add      r0, r1, #0x100           @ 020D0CE8 010c81e2
    ldrsh    r0, [r0, #0xa2]          @ 020D0CEC f20ad0e1
    cmp      r0, #1                   @ 020D0CF0 010050e3
    ldreq    r0, [r1, #0x1d4]         @ 020D0CF4 d4019105
    orreq    r0, r0, #2               @ 020D0CF8 02008003
    streq    r0, [r1, #0x1d4]         @ 020D0CFC d4018105
    add      r0, sp, #0xc             @ 020D0D00 0c008de2
    add      r1, sp, #0xa             @ 020D0D04 0a108de2
    bl       sub_0209310C             @ 020D0D08 ff08ffeb
    bl       sub_020936E4             @ 020D0D0C 740affeb
    cmp      r0, #1                   @ 020D0D10 010050e3
    beq      loc_020D0D28             @ 020D0D14 0300000a
    ldr      r0, [sl, #0x8c]          @ 020D0D18 8c009ae5
    ldr      r0, [r0, #0x1d4]         @ 020D0D1C d40190e5
    tst      r0, #1                   @ 020D0D20 010010e3
    beq      loc_020D0EBC             @ 020D0D24 6400000a
loc_020D0D28:
    ldr      r2, [sl, #0x8c]          @ 020D0D28 8c209ae5
    ldrsh    r1, [sp, #0xc]           @ 020D0D2C fc10dde1
    add      r0, r2, #0x200           @ 020D0D30 020c82e2
    ldrsh    r0, [r0, #0x10]          @ 020D0D34 f001d0e1
    ldr      r7, [r2, #0x1c4]         @ 020D0D38 c47192e5
    cmp      r1, #0                   @ 020D0D3C 000051e3
    str      r0, [sp, #4]             @ 020D0D40 04008de5
    mov      r6, #0                   @ 020D0D44 0060a0e3
    ble      sub_020D0E68             @ 020D0D48 460000da
    mov      r5, r6                   @ 020D0D4C 0650a0e1
    mov      fp, #0xa                 @ 020D0D50 0ab0a0e3
    mov      r4, #1                   @ 020D0D54 0140a0e3
loc_020D0D58:
    ldrsh    r0, [sp, #0xa]           @ 020D0D58 fa00dde1
    add      r1, r6, r0               @ 020D0D5C 001086e0
    mov      r0, #0x1c                @ 020D0D60 1c00a0e3
    mul      r0, r1, r0               @ 020D0D64 910000e0
    ldrsh    r0, [r7, r0]             @ 020D0D68 f00097e1
    bl       sub_020AC8E4             @ 020D0D6C dc6effeb
    ldrsh    r0, [r0, #4]             @ 020D0D70 f400d0e1
    bl       sub_02106474             @ 020D0D74 bed500eb
    str      r0, [sp]                 @ 020D0D78 00008de5
    mov      r0, r6                   @ 020D0D7C 0600a0e1
    mov      r1, r5                   @ 020D0D80 0510a0e1
    mov      r2, #0x20                @ 020D0D84 2020a0e3
    mov      r3, r5                   @ 020D0D88 0530a0e1
    bl       sub_02093398             @ 020D0D8C 8109ffeb
    mov      r0, r6                   @ 020D0D90 0600a0e1
    mov      r1, #0xc                 @ 020D0D94 0c10a0e3
    bl       thunk_0209320C           @ 020D0D98 1b09ffeb
    mov      r0, #0xa                 @ 020D0D9C 0a00a0e3
    mul      r8, r6, r0               @ 020D0DA0 960008e0
    ldr      r1, [sl, #0x8c]          @ 020D0DA4 8c109ae5
    mov      r2, fp                   @ 020D0DA8 0b20a0e1
    ldr      r0, [r1, #0x224]         @ 020D0DAC 240291e5
    mov      r1, r5                   @ 020D0DB0 0510a0e1
    add      sb, r0, r8               @ 020D0DB4 089080e0
    mov      r0, sb                   @ 020D0DB8 0900a0e1
    bl       mi_cpu_fill8             @ 020D0DBC 71dcfceb
    ldrsh    r0, [sp, #0xa]           @ 020D0DC0 fa00dde1
    mov      r1, sb                   @ 020D0DC4 0910a0e1
    mov      r2, r4                   @ 020D0DC8 0420a0e1
    add      r3, r6, r0               @ 020D0DCC 003086e0
    mov      r0, #0x1c                @ 020D0DD0 1c00a0e3
    mla      r0, r3, r0, r7           @ 020D0DD4 937020e0
    ldrsh    r0, [r0, #4]             @ 020D0DD8 f400d0e1
    bl       sub_02093534             @ 020D0DDC d409ffeb
    str      sb, [sp]                 @ 020D0DE0 00908de5
    mov      r0, r6                   @ 020D0DE4 0600a0e1
    mov      r1, r4                   @ 020D0DE8 0410a0e1
    mov      r2, #0x80                @ 020D0DEC 8020a0e3
    mov      r3, r5                   @ 020D0DF0 0530a0e1
    bl       sub_02093398             @ 020D0DF4 6709ffeb
    ldr      r2, [sl, #0x8c]          @ 020D0DF8 8c209ae5
    add      r0, r8, #0x3c            @ 020D0DFC 3c0088e2
    ldr      r3, [r2, #0x224]         @ 020D0E00 243292e5
    mov      r1, r5                   @ 020D0E04 0510a0e1
    add      r8, r3, r0               @ 020D0E08 008083e0
    mov      r2, fp                   @ 020D0E0C 0b20a0e1
    mov      r0, r8                   @ 020D0E10 0800a0e1
    bl       mi_cpu_fill8             @ 020D0E14 5bdcfceb
    ldrsh    r0, [sp, #0xa]           @ 020D0E18 fa00dde1
    mov      r1, r8                   @ 020D0E1C 0810a0e1
    mov      r2, r4                   @ 020D0E20 0420a0e1
    add      r3, r6, r0               @ 020D0E24 003086e0
    mov      r0, #0x1c                @ 020D0E28 1c00a0e3
    mla      r0, r3, r0, r7           @ 020D0E2C 937020e0
    ldrsh    r0, [r0, #2]             @ 020D0E30 f200d0e1
    bl       sub_02093534             @ 020D0E34 be09ffeb
    str      r8, [sp]                 @ 020D0E38 00808de5
    mov      r0, r6                   @ 020D0E3C 0600a0e1
    mov      r1, #2                   @ 020D0E40 0210a0e3
    mov      r2, #0xb8                @ 020D0E44 b820a0e3
    mov      r3, r5                   @ 020D0E48 0530a0e1
    bl       sub_02093398             @ 020D0E4C 5109ffeb
    add      r0, r6, #1               @ 020D0E50 010086e2
    lsl      r0, r0, #0x10            @ 020D0E54 0008a0e1
    ldrsh    r1, [sp, #0xc]           @ 020D0E58 fc10dde1
    asr      r6, r0, #0x10            @ 020D0E5C 4068a0e1
    cmp      r1, r0, asr #16          @ 020D0E60 400851e1
    bgt      loc_020D0D58             @ 020D0E64 bbffffca

@ ======================================================================
@ sub_020D0E68  [arm]  addr=0x020D0E68 size=0x90  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_02092F8C, sub_020B8A78, sub_020D0EF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0E68:
    .arm
    ldr      r0, [sp, #4]             @ 020D0E68 04009de5
    bl       sub_02092F8C             @ 020D0E6C 4608ffeb
    ldr      r3, [sl, #0x8c]          @ 020D0E70 8c309ae5
    mov      r0, #0x1c                @ 020D0E74 1c00a0e3
    ldr      r1, [r3, #0x1d4]         @ 020D0E78 d41193e5
    mov      r2, #0                   @ 020D0E7C 0020a0e3
    bic      r1, r1, #1               @ 020D0E80 0110c1e3
    str      r1, [r3, #0x1d4]         @ 020D0E84 d41183e5
    ldrsh    r5, [sp, #0xa]           @ 020D0E88 fa50dde1
    ldrsh    r4, [sp, #8]             @ 020D0E8C f840dde1
    ldr      r1, [sl, #0x8c]          @ 020D0E90 8c109ae5
    sub      r3, r2, #1               @ 020D0E94 013042e2
    add      r4, r5, r4               @ 020D0E98 044085e0
    mul      r0, r4, r0               @ 020D0E9C 940000e0
    ldrsh    r4, [r7, r0]             @ 020D0EA0 f04097e1
    add      r0, r1, #0x200           @ 020D0EA4 020c81e2
    mov      r1, #0xf                 @ 020D0EA8 0f10a0e3
    strh     r4, [r0, #0x18]          @ 020D0EAC b841c0e1
    ldr      r0, [sl, #0x8c]          @ 020D0EB0 8c009ae5
    add      r0, r0, #0x19c           @ 020D0EB4 670f80e2
    bl       sub_020B8A78             @ 020D0EB8 ee9effeb
loc_020D0EBC:
    ldr      r1, [sl, #0x8c]          @ 020D0EBC 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020D0EC0 d40191e5
    tst      r0, #2                   @ 020D0EC4 020010e3
    addeq    sp, sp, #0x10            @ 020D0EC8 10d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0ECC f88fbd08
    add      r0, r1, #0x200           @ 020D0ED0 020c81e2
    ldrsh    r1, [r0, #0x18]          @ 020D0ED4 f811d0e1
    mov      r0, sl                   @ 020D0ED8 0a00a0e1
    bl       sub_020D0EF8             @ 020D0EDC 050000eb
    ldr      r1, [sl, #0x8c]          @ 020D0EE0 8c109ae5
    ldr      r0, [r1, #0x1d4]         @ 020D0EE4 d40191e5
    bic      r0, r0, #2               @ 020D0EE8 0200c0e3
    str      r0, [r1, #0x1d4]         @ 020D0EEC d40181e5
    add      sp, sp, #0x10            @ 020D0EF0 10d08de2
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020D0EF4 f88fbde8

@ ======================================================================
@ sub_020D0EF8  [arm]  addr=0x020D0EF8 size=0x48  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020BBA54
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0EF8:
    .arm
    stmdb    sp!, {lr}                @ 020D0EF8 00402de9
    sub      sp, sp, #0x14            @ 020D0EFC 14d04de2
    mov      r3, #4                   @ 020D0F00 0430a0e3
    add      r2, sp, #4               @ 020D0F04 04208de2
    sub      ip, sp, #0xc             @ 020D0F08 0cc04de2
    mov      lr, r0                   @ 020D0F0C 00e0a0e1
    str      r3, [sp, #4]             @ 020D0F10 04308de5
    strh     r1, [sp, #0xc]           @ 020D0F14 bc10cde1
    ldm      r2, {r0, r1, r2, r3}     @ 020D0F18 0f0092e8
    stm      ip, {r0, r1, r2, r3}     @ 020D0F1C 0f008ce8
    ldr      r0, [lr, #0x1c]          @ 020D0F20 1c009ee5
    ldm      ip, {r1, r2, r3}         @ 020D0F24 0e009ce8
    rsb      r0, r0, #1               @ 020D0F28 010060e2
    lsl      r0, r0, #0x10            @ 020D0F2C 0008a0e1
    asr      r0, r0, #0x10            @ 020D0F30 4008a0e1
    bl       sub_020BBA54             @ 020D0F34 c6aaffeb
    add      sp, sp, #0x14            @ 020D0F38 14d08de2
    ldm      sp!, {pc}                @ 020D0F3C 0080bde8

@ ======================================================================
@ sub_020D0F40  [arm]  addr=0x020D0F40 size=0xD4  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_0207A3C0, thunk_020D5B90, sub_020B8B0C, sub_020C8314, sub_0208C1D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D0F40:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020D0F40 f8402de9
    mov      r6, r0                   @ 020D0F44 0060a0e1
    ldr      r0, [r6, #0x8c]          @ 020D0F48 8c0096e5
    mov      r4, #0                   @ 020D0F4C 0040a0e3
    ldr      r0, [r0, #0x1d4]         @ 020D0F50 d40190e5
    tst      r0, #0x10000000          @ 020D0F54 010210e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020D0F58 f880bd18
    bl       thunk_0207A3C0           @ 020D0F5C 17a5feeb
    mov      r7, r0                   @ 020D0F60 0070a0e1
    mov      r0, r4                   @ 020D0F64 0400a0e1
    bl       thunk_020D5B90           @ 020D0F68 081300eb
    mov      r5, #1                   @ 020D0F6C 0150a0e3
    mov      r1, r0                   @ 020D0F70 0010a0e1
    mov      r0, r4                   @ 020D0F74 0400a0e1
    mov      r2, r5                   @ 020D0F78 0520a0e1
    bl       sub_020B8B0C             @ 020D0F7C e29effeb
    mov      r0, r4                   @ 020D0F80 0400a0e1
    bl       thunk_020D5B90           @ 020D0F84 011300eb
    mov      r1, r0                   @ 020D0F88 0010a0e1
    mov      r0, r5                   @ 020D0F8C 0500a0e1
    mov      r2, r5                   @ 020D0F90 0520a0e1
    bl       sub_020B8B0C             @ 020D0F94 dc9effeb
    tst      r7, #2                   @ 020D0F98 020017e3
    mov      r5, r0                   @ 020D0F9C 0050a0e1
    bne      loc_020D0FAC             @ 020D0FA0 0100001a
    cmp      r5, #0                   @ 020D0FA4 000055e3
    bne      loc_020D0FB0             @ 020D0FA8 0000001a
loc_020D0FAC:
    mov      r4, #1                   @ 020D0FAC 0140a0e3
loc_020D0FB0:
    cmp      r4, #0                   @ 020D0FB0 000054e3
    popeq    {r3, r4, r5, r6, r7, pc} @ 020D0FB4 f880bd08
    ldr      r1, [r6, #0x8c]          @ 020D0FB8 8c1096e5
    cmp      r4, #1                   @ 020D0FBC 010054e3
    ldr      r0, [r1, #0x1d4]         @ 020D0FC0 d40191e5
    orr      r0, r0, #2               @ 020D0FC4 020080e3
    str      r0, [r1, #0x1d4]         @ 020D0FC8 d40181e5
    popne    {r3, r4, r5, r6, r7, pc} @ 020D0FCC f880bd18
    bl       sub_020C8314             @ 020D0FD0 cfdcffeb
    ldr      r0, [r6, #0x8c]          @ 020D0FD4 8c0096e5
    mov      r1, #0x17                @ 020D0FD8 1710a0e3
    str      r1, [r0, #0x1d8]         @ 020D0FDC d81180e5
    ldr      r0, [r6, #0x8c]          @ 020D0FE0 8c0096e5
    add      r0, r0, #0x200           @ 020D0FE4 020c80e2
    ldrsh    r0, [r0, #0x10]          @ 020D0FE8 f001d0e1
    cmp      r0, #0                   @ 020D0FEC 000050e3
    bne      loc_020D1000             @ 020D0FF0 0200001a
    mov      r0, #2                   @ 020D0FF4 0200a0e3
    bl       sub_0208C1D4             @ 020D0FF8 75ecfeeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020D0FFC f880bde8
loc_020D1000:
    cmp      r5, #0                   @ 020D1000 000055e3
    popne    {r3, r4, r5, r6, r7, pc} @ 020D1004 f880bd18
    mov      r0, #2                   @ 020D1008 0200a0e3
    bl       sub_0208C1D4             @ 020D100C 70ecfeeb
    pop      {r3, r4, r5, r6, r7, pc} @ 020D1010 f880bde8

@ ======================================================================
@ sub_020D1014  [arm]  addr=0x020D1014 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020D5BB4, sub_020C7E50, sub_020D5BFC, sub_020B802C, resource_ref_acquire
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D1014:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020D1014 f8402de9
    sub      sp, sp, #8               @ 020D1018 08d04de2
    mov      r5, r0                   @ 020D101C 0050a0e1
    mov      r4, #0                   @ 020D1020 0040a0e3
    ldr      r1, [r5, #0x8c]          @ 020D1024 8c1095e5
    mov      r0, r4                   @ 020D1028 0400a0e1
    str      r4, [r1, #0x1d4]         @ 020D102C d44181e5
    bl       sub_020D5BB4             @ 020D1030 df1200eb
    mov      r6, #1                   @ 020D1034 0160a0e3
    mov      r1, r0                   @ 020D1038 0010a0e1
    mov      r0, r5                   @ 020D103C 0500a0e1
    mov      r2, r6                   @ 020D1040 0620a0e1
    bl       sub_020C7E50             @ 020D1044 81dbffeb
    mov      r0, r4                   @ 020D1048 0400a0e1
    bl       sub_020D5BFC             @ 020D104C ea1200eb
    sub      r1, r6, #2               @ 020D1050 021046e2
    str      r1, [sp]                 @ 020D1054 00108de5
    str      r1, [sp, #4]             @ 020D1058 04108de5
    ldr      r1, [r5, #0x20]          @ 020D105C 201095e5
    ldr      r2, [r5, #0x24]          @ 020D1060 242095e5
    lsl      r1, r1, #0x10            @ 020D1064 0118a0e1
    asr      r1, r1, #0x10            @ 020D1068 4118a0e1
    lsl      r2, r2, #0x10            @ 020D106C 0228a0e1
    asr      r2, r2, #0x10            @ 020D1070 4228a0e1
    ldr      r3, [r5, #0x28]          @ 020D1074 283095e5
    lsl      r3, r3, #0x10            @ 020D1078 0338a0e1
    asr      r3, r3, #0x10            @ 020D107C 4338a0e1
    bl       sub_020B802C             @ 020D1080 e99bffeb
    mov      r0, r4                   @ 020D1084 0400a0e1
    bl       resource_ref_acquire     @ 020D1088 27dffeeb
    mov      r0, #3                   @ 020D108C 0300a0e3
    bl       resource_ref_acquire     @ 020D1090 25dffeeb

@ ======================================================================
@ sub_020D1094  [arm]  addr=0x020D1094 size=0x130  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020D5BEC, sub_020B8320, sub_020892D0, sub_020D1094, sub_020C83D8, msg_alloc_slot, msg_setup_pack4, sub_020C6B4C ...
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D1094:
    .arm
    mov      r0, r4                   @ 020D1094 0400a0e1
    bl       thunk_020D5BEC           @ 020D1098 d31200eb
    ldr      r2, [r5, #0x28]          @ 020D109C 282095e5
    mov      r1, r0                   @ 020D10A0 0010a0e1
    lsl      r0, r2, #0x10            @ 020D10A4 0208a0e1
    asr      r0, r0, #0x10            @ 020D10A8 4008a0e1
    str      r0, [sp]                 @ 020D10AC 00008de5
    ldr      r0, [r5, #0x24]          @ 020D10B0 240095e5
    ldr      r6, [r5, #0x8c]          @ 020D10B4 8c6095e5
    ldr      r2, [r5, #0x20]          @ 020D10B8 202095e5
    sub      r0, r0, #1               @ 020D10BC 010040e2
    lsl      r2, r2, #0x10            @ 020D10C0 0228a0e1
    lsl      r3, r0, #0x10            @ 020D10C4 0038a0e1
    ldr      r0, [r6, r4, lsl #2]     @ 020D10C8 040196e7
    asr      r2, r2, #0x10            @ 020D10CC 4228a0e1
    asr      r3, r3, #0x10            @ 020D10D0 4338a0e1
    bl       sub_020B8320             @ 020D10D4 919cffeb
    ldr      r0, [r5, #0x8c]          @ 020D10D8 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020D10DC 040190e7
    bl       sub_020892D0             @ 020D10E0 7ae0feeb
    add      r0, r4, #1               @ 020D10E4 010084e2
    lsl      r0, r0, #0x10            @ 020D10E8 0008a0e1
    asr      r4, r0, #0x10            @ 020D10EC 4048a0e1
    cmp      r4, #3                   @ 020D10F0 030054e3
    blt      sub_020D1094             @ 020D10F4 e6ffffba
    mov      r0, r5                   @ 020D10F8 0500a0e1
    mov      r1, #3                   @ 020D10FC 0310a0e3
    mov      r2, #7                   @ 020D1100 0720a0e3
    bl       sub_020C83D8             @ 020D1104 b3dcffeb
    bl       msg_alloc_slot           @ 020D1108 2e52ffeb
    ldr      r1, [r5, #0x8c]          @ 020D110C 8c1095e5
    mov      r6, #0                   @ 020D1110 0060a0e3
    str      r0, [r1, #0x18c]         @ 020D1114 8c0181e5
    ldr      r0, [r5, #0x8c]          @ 020D1118 8c0095e5
    mov      r1, r6                   @ 020D111C 0610a0e1
    ldr      r0, [r0, #0x18c]         @ 020D1120 8c0190e5
    bl       msg_setup_pack4          @ 020D1124 0ad500eb
    mov      r0, r5                   @ 020D1128 0500a0e1
    mov      r1, r6                   @ 020D112C 0610a0e1
    bl       sub_020C6B4C             @ 020D1130 85d6ffeb
    mov      r0, r6                   @ 020D1134 0600a0e1
    bl       thunk_020D5BC8           @ 020D1138 a21200eb
    mov      r1, r0                   @ 020D113C 0010a0e1
    mov      r0, r5                   @ 020D1140 0500a0e1
    mov      r2, #2                   @ 020D1144 0220a0e3
    bl       sub_020C6D20             @ 020D1148 f4d6ffeb
    mov      r0, r5                   @ 020D114C 0500a0e1
    mov      r4, #1                   @ 020D1150 0140a0e3
    mov      r1, r4                   @ 020D1154 0410a0e1
    bl       format_020C80DC          @ 020D1158 dfdbffeb
    mov      r0, r6                   @ 020D115C 0600a0e1
    bl       sub_020D5BD8             @ 020D1160 9c1200eb
    mov      r2, r0                   @ 020D1164 0020a0e1
    mov      r0, r5                   @ 020D1168 0500a0e1
    mov      r1, r4                   @ 020D116C 0410a0e1
    bl       sub_020C8144             @ 020D1170 f3dbffeb
    sub      r4, r4, #2               @ 020D1174 024044e2
    ldr      r2, [r5, #0x8c]          @ 020D1178 8c2095e5
    mov      r1, r6                   @ 020D117C 0610a0e1
    ldr      r7, [r2, #8]             @ 020D1180 087092e5
    mov      r2, r6                   @ 020D1184 0620a0e1
    mov      r3, r6                   @ 020D1188 0630a0e1
    str      r4, [sp]                 @ 020D118C 00408de5
    str      r0, [sp, #4]             @ 020D1190 04008de5
    mov      r0, r7                   @ 020D1194 0700a0e1
    bl       sub_0208927C             @ 020D1198 37e0feeb
    mov      r0, r7                   @ 020D119C 0700a0e1
    bl       sub_020892A4             @ 020D11A0 3fe0feeb
    mov      r0, r5                   @ 020D11A4 0500a0e1
    mov      r1, r4                   @ 020D11A8 0410a0e1
    bl       format_020D126C          @ 020D11AC 2e0000eb
    add      sp, sp, #8               @ 020D11B0 08d08de2
    pop      {r3, r4, r5, r6, r7, pc} @ 020D11B4 f880bde8
    .word    0xE59FC000          @ 020D11B8
    .word    0xE12FFF1C          @ 020D11BC
    .word    0x02079140          @ 020D11C0 | func pointer -> task_get_current

@ ======================================================================
@ sub_020D11C4  [arm]  addr=0x020D11C4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_get_current
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D11C4:
    .arm
    push     {r3, r4, r5, lr}         @ 020D11C4 38402de9
    bl       task_get_current         @ 020D11C8 dc9ffeeb
    mov      r5, r0                   @ 020D11CC 0050a0e1
    mov      r4, #0                   @ 020D11D0 0040a0e3

@ ======================================================================
@ sub_020D11D4  [arm]  addr=0x020D11D4 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B8308, sub_020D11D4, resource_ref_release, msg_free_slot, sub_020C6B4C, sub_020C7EFC, sub_020C812C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020D11D4:
    .arm
    ldr      r0, [r5, #0x8c]          @ 020D11D4 8c0095e5
    ldr      r0, [r0, r4, lsl #2]     @ 020D11D8 040190e7
    bl       sub_020B8308             @ 020D11DC 499cffeb
    add      r0, r4, #1               @ 020D11E0 010084e2
    lsl      r0, r0, #0x10            @ 020D11E4 0008a0e1
    asr      r4, r0, #0x10            @ 020D11E8 4048a0e1
    cmp      r4, #3                   @ 020D11EC 030054e3
    blt      sub_020D11D4             @ 020D11F0 f7ffffba
    mov      r0, #0                   @ 020D11F4 0000a0e3
    bl       resource_ref_release     @ 020D11F8 e9defeeb
    mov      r0, #3                   @ 020D11FC 0300a0e3
    bl       resource_ref_release     @ 020D1200 e7defeeb
    ldr      r0, [r5, #0x8c]          @ 020D1204 8c0095e5
    ldr      r0, [r0, #0x18c]         @ 020D1208 8c0190e5
    bl       msg_free_slot            @ 020D120C f7d400eb
    mov      r4, #1                   @ 020D1210 0140a0e3
    mov      r0, r5                   @ 020D1214 0500a0e1
    mov      r1, r4                   @ 020D1218 0410a0e1
    bl       sub_020C6B4C             @ 020D121C 4ad6ffeb
    mov      r0, r5                   @ 020D1220 0500a0e1
    mov      r1, r4                   @ 020D1224 0410a0e1
    bl       sub_020C7EFC             @ 020D1228 33dbffeb
    mov      r0, r5                   @ 020D122C 0500a0e1
    mov      r1, r4                   @ 020D1230 0410a0e1
    bl       sub_020C812C             @ 020D1234 bcdbffeb
    pop      {r3, r4, r5, pc}         @ 020D1238 3880bde8
    .word    0xE92D000F          @ 020D123C

@ ======================================================================
@ sub_020D1240  [arm]  addr=0x020D1240 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: format_020D126C
@   - Called from 0 known site(s)
@ ======================================================================
sub_020D1240:
    .arm
    push     {r3, lr}                 @ 020D1240 08402de9
    ldr      r1, [sp, #0xc]           @ 020D1244 0c109de5
    cmp      r1, #2                   @ 020D1248 020051e3
    popne    {r3, lr}                 @ 020D124C 0840bd18
    addne    sp, sp, #0x10            @ 020D1250 10d08d12
    bxne     lr                       @ 020D1254 1eff2f11
    ldrsh    r1, [sp, #0x14]          @ 020D1258 f411dde1
    bl       format_020D126C          @ 020D125C 020000eb
    pop      {r3, lr}                 @ 020D1260 0840bde8
    add      sp, sp, #0x10            @ 020D1264 10d08de2
    bx       lr                       @ 020D1268 1eff2fe1

