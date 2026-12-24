@ FILE 064_format_020AF4BC.s  addr=0x020AF4BC-0x020B38FC  category=format
@ Mostly: Text formatting (printf-style) helpers. (see each function header for its own classification; categories are heuristic)
    .text

@ ======================================================================
@ format_020AF4BC  [arm]  addr=0x020AF4BC size=0x48  category=format (inferred)
@   - General logic (not yet identified)
@   - Calls: format_020AF4BC, msg_alloc_slot, msg_load_pack, sub_020AF5E4
@   - Called from 1 known site(s)
@ ======================================================================
format_020AF4BC:
    .arm
    add      r0, ip, #1               @ 020AF4BC 01008ce2
    lsl      r0, r0, #0x10            @ 020AF4C0 0008a0e1
    add      r1, r2, ip, lsl #1       @ 020AF4C4 8c1082e0
    asr      ip, r0, #0x10            @ 020AF4C8 40c8a0e1
    strh     r3, [r1, #0xc]           @ 020AF4CC bc30c1e1
    cmp      ip, #2                   @ 020AF4D0 02005ce3
    blt      format_020AF4BC          @ 020AF4D4 f8ffffba
    bl       msg_alloc_slot           @ 020AF4D8 3ad9ffeb
    mov      r1, #1                   @ 020AF4DC 0110a0e3
    ldr      r3, [pc, #0x18]          @ 020AF4E0 18309fe5
    mov      r2, r1                   @ 020AF4E4 0120a0e1
    strh     r0, [r3, #8]             @ 020AF4E8 b800c3e1
    ldrsh    r0, [r3, #8]             @ 020AF4EC f800d3e1
    mov      r3, r1                   @ 020AF4F0 0130a0e1
    bl       msg_load_pack            @ 020AF4F4 57d8ffeb
    bl       sub_020AF5E4             @ 020AF4F8 390000eb
    pop      {r3, pc}                 @ 020AF4FC 0880bde8
    .word    0x0223A76C          @ 020AF500

@ ======================================================================
@ sub_020AF504  [arm]  addr=0x020AF504 size=0xB8  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B7084, sub_020AF8D4, sub_020AF744, sub_020AF848, sub_020AF6EC
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AF504:
    .arm
    push     {r3, r4, r5, lr}         @ 020AF504 38402de9
    ldr      r5, [pc, #0xa8]          @ 020AF508 a8509fe5
    mov      r4, #0                   @ 020AF50C 0040a0e3
    ldr      r0, [r5]                 @ 020AF510 000095e5
    tst      r0, #2                   @ 020AF514 020010e3
    bne      loc_020AF5AC             @ 020AF518 2300001a
    tst      r0, #1                   @ 020AF51C 010010e3
    bne      loc_020AF5AC             @ 020AF520 2100001a
    bl       sub_020B7084             @ 020AF524 d61e00eb
    cmp      r0, #1                   @ 020AF528 010050e3
    bne      loc_020AF5AC             @ 020AF52C 1e00001a
    ldr      r0, [r5, #0x34]          @ 020AF530 340095e5
    cmp      r0, #0                   @ 020AF534 000050e3
    bne      loc_020AF584             @ 020AF538 1100001a
    ldrsh    r0, [r5, #8]             @ 020AF53C f800d5e1
    add      r1, sp, #0               @ 020AF540 00108de2
    bl       sub_020AF8D4             @ 020AF544 e20000eb
    cmp      r0, #1                   @ 020AF548 010050e3
    bne      loc_020AF58C             @ 020AF54C 0e00001a
    ldr      r1, [sp]                 @ 020AF550 00109de5
    sub      r0, r4, #1               @ 020AF554 010044e2
    cmp      r1, r0                   @ 020AF558 000051e1
    movne    r4, #2                   @ 020AF55C 0240a013
    bne      loc_020AF570             @ 020AF560 0200001a
    mov      r0, r4                   @ 020AF564 0400a0e1
    bl       sub_020AF744             @ 020AF568 750000eb
    mov      r4, #1                   @ 020AF56C 0140a0e3
loc_020AF570:
    ldr      r0, [pc, #0x40]          @ 020AF570 40009fe5
    ldr      r1, [sp]                 @ 020AF574 00109de5
    ldr      r0, [r0, #0x5c]          @ 020AF578 5c0090e5
    str      r1, [r0]                 @ 020AF57C 001080e5
    b        loc_020AF58C             @ 020AF580 010000ea
loc_020AF584:
    cmp      r0, #1                   @ 020AF584 010050e3
    moveq    r4, #2                   @ 020AF588 0240a003
loc_020AF58C:
    cmp      r4, #2                   @ 020AF58C 020054e3
    bne      loc_020AF5AC             @ 020AF590 0500001a
    ldr      r0, [pc, #0x1c]          @ 020AF594 1c009fe5
    mov      r1, #1                   @ 020AF598 0110a0e3
    ldr      r2, [r0]                 @ 020AF59C 002090e5
    orr      r2, r2, #1               @ 020AF5A0 012082e3
    str      r2, [r0]                 @ 020AF5A4 002080e5
    strh     r1, [r0, #0xc]           @ 020AF5A8 bc10c0e1
loc_020AF5AC:
    bl       sub_020AF848             @ 020AF5AC a50000eb
    bl       sub_020AF6EC             @ 020AF5B0 4d0000eb
    pop      {r3, r4, r5, pc}         @ 020AF5B4 3880bde8
    .word    0x0223A76C          @ 020AF5B8

@ ======================================================================
@ sub_020AF5BC  [arm]  addr=0x020AF5BC size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_free_slot
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AF5BC:
    .arm
    push     {r3, lr}                 @ 020AF5BC 08402de9
    ldr      r0, [pc, #0x14]          @ 020AF5C0 14009fe5
    ldrsh    r0, [r0, #8]             @ 020AF5C4 f800d0e1
    bl       msg_free_slot            @ 020AF5C8 92d8ffeb
    ldr      r0, [pc, #0xc]           @ 020AF5CC 0c009fe5
    mov      r1, #0                   @ 020AF5D0 0010a0e3
    str      r1, [r0]                 @ 020AF5D4 001080e5
    pop      {r3, pc}                 @ 020AF5D8 0880bde8
    .word    0x0223A76C          @ 020AF5DC
    .word    0x0223A768          @ 020AF5E0

@ ======================================================================
@ sub_020AF5E4  [arm]  addr=0x020AF5E4 size=0x5C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AF5E4:
    .arm
    push     {r3, r4, r5, lr}         @ 020AF5E4 38402de9
    sub      sp, sp, #0xd0            @ 020AF5E8 d0d04de2
    ldr      r0, [pc, #0xf0]          @ 020AF5EC f0009fe5
    mov      r1, #0xc                 @ 020AF5F0 0c10a0e3
    ldr      r4, [r0, #0x34]          @ 020AF5F4 344090e5
    ldr      r2, [r0, #0x2c]          @ 020AF5F8 2c2090e5
    ldr      r0, [r0, #0x30]          @ 020AF5FC 300090e5
    str      r1, [sp, #0x6c]          @ 020AF600 6c108de5
    str      r0, [sp, #0x64]          @ 020AF604 64008de5
    cmp      r4, #0                   @ 020AF608 000054e3
    moveq    r0, #8                   @ 020AF60C 0800a003
    streq    r0, [sp, #0x6c]          @ 020AF610 6c008d05
    ldr      r0, [pc, #0xc8]          @ 020AF614 c8009fe5
    add      r3, r4, #3               @ 020AF618 033084e2
    ldr      r1, [r0, #0x38]          @ 020AF61C 381090e5
    ldr      r0, [r0, #0x3c]          @ 020AF620 3c0090e5
    str      r3, [sp, #0x68]          @ 020AF624 68308de5
    mov      r3, #0                   @ 020AF628 0030a0e3
    str      r2, [sp, #0x60]          @ 020AF62C 60208de5
    str      r1, [sp, #0x70]          @ 020AF630 70108de5
    str      r0, [sp, #0x74]          @ 020AF634 74008de5
    mov      r5, r3                   @ 020AF638 0350a0e1
    add      r2, sp, #0x60            @ 020AF63C 60208de2

@ ======================================================================
@ sub_020AF640  [arm]  addr=0x020AF640 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF640
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF640:
    .arm
    add      r0, r3, #1               @ 020AF640 010083e2
    lsl      r0, r0, #0x10            @ 020AF644 0008a0e1
    add      r1, r2, r3, lsl #1       @ 020AF648 831082e0
    asr      r3, r0, #0x10            @ 020AF64C 4038a0e1
    strh     r5, [r1, #0x18]          @ 020AF650 b851c1e1
    cmp      r3, #0xe                 @ 020AF654 0e0053e3
    blt      sub_020AF640             @ 020AF658 f8ffffba
    mov      r4, #0                   @ 020AF65C 0040a0e3
    add      r2, sp, #0x60            @ 020AF660 60208de2

@ ======================================================================
@ sub_020AF664  [arm]  addr=0x020AF664 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF664
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF664:
    .arm
    add      r0, r5, #1               @ 020AF664 010085e2
    lsl      r0, r0, #0x10            @ 020AF668 0008a0e1
    add      r1, r2, r5, lsl #1       @ 020AF66C 851082e0
    asr      r5, r0, #0x10            @ 020AF670 4058a0e1
    strh     r4, [r1, #0x34]          @ 020AF674 b443c1e1
    cmp      r5, #0xe                 @ 020AF678 0e0055e3
    blt      sub_020AF664             @ 020AF67C f8ffffba
    ldr      r3, [pc, #0x5c]          @ 020AF680 5c309fe5
    add      r5, sp, #0x60            @ 020AF684 60508de2

@ ======================================================================
@ sub_020AF688  [arm]  addr=0x020AF688 size=0x64  category=unknown
@   - Contains a loop
@   - Calls: sub_020AF688, sub_020B6F9C, sub_020B6F64
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF688:
    .arm
    add      r1, r3, r4, lsl #1       @ 020AF688 841083e0
    add      r0, r4, #1               @ 020AF68C 010084e2
    ldrh     r2, [r1, #0x40]          @ 020AF690 b024d1e1
    add      r1, r5, r4, lsl #1       @ 020AF694 841085e0
    lsl      r0, r0, #0x10            @ 020AF698 0008a0e1
    asr      r4, r0, #0x10            @ 020AF69C 4048a0e1
    strh     r2, [r1, #0x50]          @ 020AF6A0 b025c1e1
    cmp      r4, #0xe                 @ 020AF6A4 0e0054e3
    blt      sub_020AF688             @ 020AF6A8 f6ffffba
    ldr      r0, [pc, #0x34]          @ 020AF6AC 34009fe5
    sub      r4, sp, #0x10            @ 020AF6B0 10404de2
    mov      lr, r4                   @ 020AF6B4 04e0a0e1
    str      r0, [sp, #0xcc]          @ 020AF6B8 cc008de5
    mov      ip, #7                   @ 020AF6BC 07c0a0e3
loc_020AF6C0:
    ldm      r5!, {r0, r1, r2, r3}    @ 020AF6C0 0f00b5e8
    stm      lr!, {r0, r1, r2, r3}    @ 020AF6C4 0f00aee8
    subs     ip, ip, #1               @ 020AF6C8 01c05ce2
    bne      loc_020AF6C0             @ 020AF6CC fbffff1a
    ldm      r4, {r0, r1, r2, r3}     @ 020AF6D0 0f0094e8
    bl       sub_020B6F9C             @ 020AF6D4 301e00eb
    bl       sub_020B6F64             @ 020AF6D8 211e00eb
    add      sp, sp, #0xd0            @ 020AF6DC d0d08de2
    pop      {r3, r4, r5, pc}         @ 020AF6E0 3880bde8
    .word    0x0223A76C          @ 020AF6E4
    .word    0x0223A77C          @ 020AF6E8

@ ======================================================================
@ sub_020AF6EC  [arm]  addr=0x020AF6EC size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_find_by_id, sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF6EC:
    .arm
    push     {r3, lr}                 @ 020AF6EC 08402de9
    ldr      r0, [pc, #0x44]          @ 020AF6F0 44009fe5
    mov      r2, #0                   @ 020AF6F4 0020a0e3
    ldr      r1, [r0]                 @ 020AF6F8 001090e5
    tst      r1, #1                   @ 020AF6FC 010011e3
    beq      loc_020AF720             @ 020AF700 0600000a
    ldrsh    r1, [r0, #0xc]           @ 020AF704 fc10d0e1
    sub      r1, r1, #1               @ 020AF708 011041e2
    strh     r1, [r0, #0xc]           @ 020AF70C bc10c0e1
    ldrsh    r1, [r0, #0xc]           @ 020AF710 fc10d0e1
    cmp      r1, #0                   @ 020AF714 000051e3
    strhle   r2, [r0, #0xc]           @ 020AF718 bc20c0d1
    movle    r2, #1                   @ 020AF71C 0120a0d3
loc_020AF720:
    cmp      r2, #1                   @ 020AF720 010052e3
    popne    {r3, pc}                 @ 020AF724 0880bd18
    ldr      r0, [pc, #0x10]          @ 020AF728 10009fe5
    ldr      r0, [r0]                 @ 020AF72C 000090e5
    bl       task_find_by_id          @ 020AF730 8926ffeb
    bl       sub_02079118             @ 020AF734 7726ffeb
    pop      {r3, pc}                 @ 020AF738 0880bde8
    .word    0x0223A76C          @ 020AF73C
    .word    0x0223A768          @ 020AF740

@ ======================================================================
@ sub_020AF744  [arm]  addr=0x020AF744 size=0x104  category=unknown
@   - General logic (not yet identified)
@   - Calls: msg_get_string, sub_02098EC0
@   - Called from 2 known site(s)
@ ======================================================================
sub_020AF744:
    .arm
    push     {r4, r5, lr}             @ 020AF744 30402de9
    sub      sp, sp, #0x5c            @ 020AF748 5cd04de2
    ldr      r5, [pc, #0xec]          @ 020AF74C ec509fe5
    movs     r4, r0                   @ 020AF750 0040b0e1
    ldr      r0, [r5, #0x2c]          @ 020AF754 2c0095e5
    mvn      r1, #0                   @ 020AF758 0010e0e3
    str      r0, [sp, #0x10]          @ 020AF75C 10008de5
    ldr      r2, [r5, #0x30]          @ 020AF760 302095e5
    ldr      r0, [pc, #0xd8]          @ 020AF764 d8009fe5
    str      r2, [sp, #0x14]          @ 020AF768 14208de5
    str      r1, [sp, #0x18]          @ 020AF76C 18108de5
    ldr      ip, [r5, #0x38]          @ 020AF770 38c095e5
    mov      r2, #1                   @ 020AF774 0120a0e3
    add      r3, ip, #1               @ 020AF778 01308ce2
    add      r1, ip, #2               @ 020AF77C 02108ce2
    strb     ip, [sp, #0x1c]          @ 020AF780 1cc0cde5
    strb     r3, [sp, #0x1d]          @ 020AF784 1d30cde5
    strb     r1, [sp, #0x1e]          @ 020AF788 1e10cde5
    str      r2, [sp, #0x24]          @ 020AF78C 24208de5
    str      r0, [sp, #0x34]          @ 020AF790 34008de5
    bne      loc_020AF7A8             @ 020AF794 0300001a
    ldrsh    r0, [r5, #8]             @ 020AF798 f800d5e1
    mov      r2, #0x10                @ 020AF79C 1020a0e3
    mov      r1, #5                   @ 020AF7A0 0510a0e3
    b        loc_020AF7BC             @ 020AF7A4 040000ea
loc_020AF7A8:
    cmp      r4, #1                   @ 020AF7A8 010054e3
    bne      loc_020AF7D8             @ 020AF7AC 0900001a
    ldrsh    r0, [r5, #8]             @ 020AF7B0 f800d5e1
    mov      r2, #0x10                @ 020AF7B4 1020a0e3
    mov      r1, #6                   @ 020AF7B8 0610a0e3
loc_020AF7BC:
    str      r2, [sp, #0x38]          @ 020AF7BC 38208de5
    bl       msg_get_string           @ 020AF7C0 29d8ffeb
    str      r0, [sp]                 @ 020AF7C4 00008de5
    add      r0, sp, #0x10            @ 020AF7C8 10008de2
    add      r2, sp, #0               @ 020AF7CC 00208de2
    mov      r1, #0                   @ 020AF7D0 0010a0e3
    b        loc_020AF820             @ 020AF7D4 110000ea
loc_020AF7D8:
    cmp      r4, #2                   @ 020AF7D8 020054e3
    bne      loc_020AF824             @ 020AF7DC 1000001a
    ldrsh    r0, [r5, #8]             @ 020AF7E0 f800d5e1
    mov      r1, #7                   @ 020AF7E4 0710a0e3
    str      r2, [sp, #0x38]          @ 020AF7E8 38208de5
    bl       msg_get_string           @ 020AF7EC 1ed8ffeb
    str      r0, [sp]                 @ 020AF7F0 00008de5
    ldrsh    r0, [r5, #8]             @ 020AF7F4 f800d5e1
    mov      r1, #8                   @ 020AF7F8 0810a0e3
    bl       msg_get_string           @ 020AF7FC 1ad8ffeb
    str      r0, [sp, #4]             @ 020AF800 04008de5
    ldrsh    r0, [r5, #8]             @ 020AF804 f800d5e1
    mov      r1, #9                   @ 020AF808 0910a0e3
    bl       msg_get_string           @ 020AF80C 16d8ffeb
    str      r0, [sp, #8]             @ 020AF810 08008de5
    ldr      r1, [sp]                 @ 020AF814 00109de5
    add      r0, sp, #0x10            @ 020AF818 10008de2
    add      r2, sp, #4               @ 020AF81C 04208de2
loc_020AF820:
    bl       sub_02098EC0             @ 020AF820 a6a5ffeb
loc_020AF824:
    ldr      r0, [pc, #0x14]          @ 020AF824 14009fe5
    ldr      r1, [r0]                 @ 020AF828 001090e5
    orr      r1, r1, #2               @ 020AF82C 021081e3
    str      r1, [r0]                 @ 020AF830 001080e5
    strh     r4, [r0, #0xa]           @ 020AF834 ba40c0e1
    add      sp, sp, #0x5c            @ 020AF838 5cd08de2
    pop      {r4, r5, pc}             @ 020AF83C 3080bde8
    .word    0x0223A76C          @ 020AF840
    .word    0x0223A770          @ 020AF844

@ ======================================================================
@ sub_020AF848  [arm]  addr=0x020AF848 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0209AB68, sub_020AF744, sub_020AF5E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF848:
    .arm
    push     {r4, lr}                 @ 020AF848 10402de9
    ldr      r4, [pc, #0x7c]          @ 020AF84C 7c409fe5
    ldr      r0, [r4]                 @ 020AF850 000094e5
    tst      r0, #2                   @ 020AF854 020010e3
    popeq    {r4, pc}                 @ 020AF858 1080bd08
    bl       sub_0209AB68             @ 020AF85C c1acffeb
    cmp      r0, #1                   @ 020AF860 010050e3
    popne    {r4, pc}                 @ 020AF864 1080bd18
    ldr      r0, [r4]                 @ 020AF868 000094e5
    bic      r1, r0, #2               @ 020AF86C 0210c0e3
    str      r1, [r4]                 @ 020AF870 001084e5
    ldrsh    r0, [r4, #0xa]           @ 020AF874 fa00d4e1
    cmp      r0, #0                   @ 020AF878 000050e3
    orreq    r0, r1, #1               @ 020AF87C 01008103
    streq    r0, [r4]                 @ 020AF880 00008405
    moveq    r0, #1                   @ 020AF884 0100a003
    strheq   r0, [r4, #0xc]           @ 020AF888 bc00c401
    popeq    {r4, pc}                 @ 020AF88C 1080bd08
    cmp      r0, #1                   @ 020AF890 010050e3
    bne      loc_020AF8A4             @ 020AF894 0200001a
    mov      r0, #2                   @ 020AF898 0200a0e3
    bl       sub_020AF744             @ 020AF89C a8ffffeb
    pop      {r4, pc}                 @ 020AF8A0 1080bde8
loc_020AF8A4:
    cmp      r0, #2                   @ 020AF8A4 020050e3
    popne    {r4, pc}                 @ 020AF8A8 1080bd18
    ldr      r0, [r4, #4]             @ 020AF8AC 040094e5
    cmp      r0, #0                   @ 020AF8B0 000050e3
    orreq    r0, r1, #1               @ 020AF8B4 01008103
    streq    r0, [r4]                 @ 020AF8B8 00008405
    moveq    r0, #1                   @ 020AF8BC 0100a003
    strheq   r0, [r4, #0xc]           @ 020AF8C0 bc00c401
    popeq    {r4, pc}                 @ 020AF8C4 1080bd08
    bl       sub_020AF5E4             @ 020AF8C8 45ffffeb
    pop      {r4, pc}                 @ 020AF8CC 1080bde8
    .word    0x0223A76C          @ 020AF8D0

@ ======================================================================
@ sub_020AF8D4  [arm]  addr=0x020AF8D4 size=0x10  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020AF494
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF8D4:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020AF8D4 f0472de9
    mov      r5, r1                   @ 020AF8D8 0150a0e1
    bl       thunk_020AF494           @ 020AF8DC ecfeffeb
    mov      ip, #0                   @ 020AF8E0 00c0a0e3

@ ======================================================================
@ sub_020AF8E4  [arm]  addr=0x020AF8E4 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF8E4:
    .arm
    ldrb     r1, [r0, ip]             @ 020AF8E4 0c10d0e7
    cmp      r1, #0                   @ 020AF8E8 000051e3
    beq      loc_020AF904             @ 020AF8EC 0400000a
    add      r1, ip, #1               @ 020AF8F0 01108ce2
    lsl      r1, r1, #0x10            @ 020AF8F4 0118a0e1
    asr      ip, r1, #0x10            @ 020AF8F8 41c8a0e1
    cmp      ip, #0x10                @ 020AF8FC 10005ce3
    blt      sub_020AF8E4             @ 020AF900 f7ffffba
loc_020AF904:
    mov      r4, #0                   @ 020AF904 0040a0e3
    ldr      r3, [pc, #0xa4]          @ 020AF908 a4309fe5 | ptr 0x02159544
    mov      r7, #1                   @ 020AF90C 0170a0e3
    mov      r1, r4                   @ 020AF910 0410a0e1
    mov      r2, r4                   @ 020AF914 0420a0e1

@ ======================================================================
@ sub_020AF918  [arm]  addr=0x020AF918 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF918:
    .arm
    ldr      lr, [r3, r4, lsl #2]     @ 020AF918 04e193e7
    mov      r8, r2                   @ 020AF91C 0280a0e1

@ ======================================================================
@ sub_020AF920  [arm]  addr=0x020AF920 size=0x60  category=unknown
@   - Contains a loop
@   - Calls: sub_020AF920, sub_020AF980
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF920:
    .arm
    ldrb     r6, [lr, r8]             @ 020AF920 0860dee7
    cmp      r6, #0                   @ 020AF924 000056e3
    beq      loc_020AF940             @ 020AF928 0400000a
    add      r6, r8, #1               @ 020AF92C 016088e2
    lsl      r6, r6, #0x10            @ 020AF930 0668a0e1
    asr      r8, r6, #0x10            @ 020AF934 4688a0e1
    cmp      r8, #0x10                @ 020AF938 100058e3
    blt      sub_020AF920             @ 020AF93C f7ffffba
loc_020AF940:
    cmp      ip, r8                   @ 020AF940 08005ce1
    bne      loc_020AF990             @ 020AF944 1100001a
    mov      sb, r1                   @ 020AF948 0190a0e1
    mov      sl, r1                   @ 020AF94C 01a0a0e1
    cmp      ip, #0                   @ 020AF950 00005ce3
    ble      sub_020AF980             @ 020AF954 090000da
loc_020AF958:
    ldrb     r8, [r0, sl]             @ 020AF958 0a80d0e7
    ldrb     r6, [lr, sl]             @ 020AF95C 0a60dee7
    cmp      r8, r6                   @ 020AF960 060058e1
    movne    sb, r7                   @ 020AF964 0790a011
    bne      sub_020AF980             @ 020AF968 0400001a
    add      r6, sl, #1               @ 020AF96C 01608ae2
    lsl      r6, r6, #0x10            @ 020AF970 0668a0e1
    cmp      ip, r6, asr #16          @ 020AF974 46085ce1
    asr      sl, r6, #0x10            @ 020AF978 46a8a0e1
    bgt      loc_020AF958             @ 020AF97C f5ffffca

@ ======================================================================
@ sub_020AF980  [arm]  addr=0x020AF980 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AF918
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF980:
    .arm
    cmp      sb, #0                   @ 020AF980 000059e3
    streq    r4, [r5]                 @ 020AF984 00408505
    moveq    r0, #1                   @ 020AF988 0100a003
    popeq    {r4, r5, r6, r7, r8, sb, sl, pc} @ 020AF98C f087bd08
loc_020AF990:
    add      r4, r4, #1               @ 020AF990 014084e2
    lsl      r4, r4, #0x10            @ 020AF994 0448a0e1
    asr      r4, r4, #0x10            @ 020AF998 4448a0e1
    cmp      r4, #4                   @ 020AF99C 040054e3
    blt      sub_020AF918             @ 020AF9A0 dcffffba
    mvn      r0, #0                   @ 020AF9A4 0000e0e3
    str      r0, [r5]                 @ 020AF9A8 000085e5
    mov      r0, #1                   @ 020AF9AC 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020AF9B0 f087bde8
    .word    0x02159544          @ 020AF9B4

@ ======================================================================
@ sub_020AF9B8  [arm]  addr=0x020AF9B8 size=0x64  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_fill8, sub_0200747C, sub_0200F054
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AF9B8:
    .arm
    push     {r4, r5, r6, lr}         @ 020AF9B8 70402de9
    sub      sp, sp, #0x18            @ 020AF9BC 18d04de2
    mov      r4, #0                   @ 020AF9C0 0040a0e3
    mov      r1, r4                   @ 020AF9C4 0410a0e1
    mov      r2, #0xb4                @ 020AF9C8 b420a0e3
    mov      r5, r0                   @ 020AF9CC 0050a0e1
    bl       mi_cpu_fill8             @ 020AF9D0 6c61fdeb
    add      r0, sp, #4               @ 020AF9D4 04008de2
    bl       sub_0200747C             @ 020AF9D8 a75efdeb
    add      r0, sp, #0xc             @ 020AF9DC 0c008de2
    bl       sub_0200F054             @ 020AF9E0 9b7dfdeb
    ldr      r1, [sp, #0x10]          @ 020AF9E4 10109de5
    ldr      r0, [sp, #0x14]          @ 020AF9E8 14009de5
    ldrb     ip, [sp, #7]             @ 020AF9EC 07c0dde5
    ldrb     r3, [sp, #8]             @ 020AF9F0 0830dde5
    ldrb     r2, [sp, #9]             @ 020AF9F4 0920dde5
    add      r1, r1, #1               @ 020AF9F8 011081e2
    add      r0, r0, #1               @ 020AF9FC 010080e2
    mul      r0, r1, r0               @ 020AFA00 910000e0
    mov      lr, r4                   @ 020AFA04 04e0a0e1
    strb     ip, [sp]                 @ 020AFA08 00c0cde5
    strb     r3, [sp, #1]             @ 020AFA0C 0130cde5
    strb     r2, [sp, #2]             @ 020AFA10 0220cde5
    strb     r0, [sp, #3]             @ 020AFA14 0300cde5
    add      r1, sp, #0               @ 020AFA18 00108de2

@ ======================================================================
@ sub_020AFA1C  [arm]  addr=0x020AFA1C size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFA1C, mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFA1C:
    .arm
    ldrb     r0, [r1, lr]             @ 020AFA1C 0e00d1e7
    add      lr, lr, #1               @ 020AFA20 01e08ee2
    cmp      lr, #4                   @ 020AFA24 04005ee3
    add      r4, r0, r4, lsl #8       @ 020AFA28 044480e0
    blt      sub_020AFA1C             @ 020AFA2C faffffba
    mov      r6, #0                   @ 020AFA30 0060a0e3
    mov      r1, r6                   @ 020AFA34 0610a0e1
    add      r0, r5, #8               @ 020AFA38 080085e2
    mov      r2, #0x12                @ 020AFA3C 1220a0e3
    stm      r5, {r4, r6}             @ 020AFA40 500085e8
    bl       mi_cpu_fill8             @ 020AFA44 4f61fdeb
    mov      r2, r6                   @ 020AFA48 0620a0e1

@ ======================================================================
@ sub_020AFA4C  [arm]  addr=0x020AFA4C size=0x60  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFA4C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFA4C:
    .arm
    add      r0, r5, r6, lsl #3       @ 020AFA4C 860185e0
    str      r2, [r0, #0x1c]          @ 020AFA50 1c2080e5
    add      r6, r6, #1               @ 020AFA54 016086e2
    str      r2, [r0, #0x20]          @ 020AFA58 202080e5
    cmp      r6, #8                   @ 020AFA5C 080056e3
    blt      sub_020AFA4C             @ 020AFA60 f9ffffba
    strh     r2, [r5, #0x5c]          @ 020AFA64 bc25c5e1
    strh     r2, [r5, #0x5e]          @ 020AFA68 be25c5e1
    str      r2, [r5, #0x60]          @ 020AFA6C 602085e5
    str      r2, [r5, #0x68]          @ 020AFA70 682085e5
    str      r2, [r5, #0x6c]          @ 020AFA74 6c2085e5
    strb     r2, [r5, #0x70]          @ 020AFA78 7020c5e5
    strh     r2, [r5, #0x72]          @ 020AFA7C b227c5e1
    strh     r2, [r5, #0x74]          @ 020AFA80 b427c5e1
    strh     r2, [r5, #0x76]          @ 020AFA84 b627c5e1
    strh     r2, [r5, #0x78]          @ 020AFA88 b827c5e1
    strh     r2, [r5, #0x7a]          @ 020AFA8C ba27c5e1
    strh     r2, [r5, #0x7c]          @ 020AFA90 bc27c5e1
    strh     r2, [r5, #0x84]          @ 020AFA94 b428c5e1
    strh     r2, [r5, #0x86]          @ 020AFA98 b628c5e1
    strh     r2, [r5, #0x88]          @ 020AFA9C b828c5e1
    mov      r0, #1                   @ 020AFAA0 0100a0e3
    add      sp, sp, #0x18            @ 020AFAA4 18d08de2
    pop      {r4, r5, r6, pc}         @ 020AFAA8 7080bde8

@ ======================================================================
@ sub_020AFAAC  [arm]  addr=0x020AFAAC size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFAAC:
    .arm
    cmp      r1, #8                   @ 020AFAAC 080051e3
    movhs    r0, #0                   @ 020AFAB0 0000a023
    addlo    r0, r0, r1, lsl #3       @ 020AFAB4 81018030
    strlo    r2, [r0, #0x1c]          @ 020AFAB8 1c208035
    strlo    r3, [r0, #0x20]          @ 020AFABC 20308035
    movlo    r0, #1                   @ 020AFAC0 0100a033
    bx       lr                       @ 020AFAC4 1eff2fe1

@ ======================================================================
@ sub_020AFAC8  [arm]  addr=0x020AFAC8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFAC8:
    .arm
    cmp      r1, #8                   @ 020AFAC8 080051e3
    movhs    r0, #0                   @ 020AFACC 0000a023
    addlo    r0, r0, r1, lsl #3       @ 020AFAD0 81018030
    movlo    r2, #0                   @ 020AFAD4 0020a033
    strlo    r2, [r0, #0x1c]          @ 020AFAD8 1c208035
    strlo    r2, [r0, #0x20]          @ 020AFADC 20208035
    movlo    r0, #1                   @ 020AFAE0 0100a033
    bx       lr                       @ 020AFAE4 1eff2fe1

@ ======================================================================
@ sub_020AFAE8  [arm]  addr=0x020AFAE8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFAE8:
    .arm
    push     {r4, r5, r6, lr}         @ 020AFAE8 70402de9
    mov      ip, #0                   @ 020AFAEC 00c0a0e3
    add      r6, r0, #0x1c            @ 020AFAF0 1c6080e2
    mov      r5, ip                   @ 020AFAF4 0c50a0e1

@ ======================================================================
@ sub_020AFAF8  [arm]  addr=0x020AFAF8 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFAF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFAF8:
    .arm
    add      r0, r6, r5, lsl #3       @ 020AFAF8 850186e0
    ldm      r0, {r4, lr}             @ 020AFAFC 104090e8
    cmp      r2, lr                   @ 020AFB00 0e0052e1
    cmpeq    r1, r4                   @ 020AFB04 04005101
    streq    ip, [r0]                 @ 020AFB08 00c08005
    streq    ip, [r0, #4]             @ 020AFB0C 04c08005
    beq      loc_020AFB20             @ 020AFB10 0200000a
    add      r5, r5, #1               @ 020AFB14 015085e2
    cmp      r5, #8                   @ 020AFB18 080055e3
    blt      sub_020AFAF8             @ 020AFB1C f5ffffba
loc_020AFB20:
    cmp      r5, #8                   @ 020AFB20 080055e3
    moveq    r0, #0                   @ 020AFB24 0000a003
    popeq    {r4, r5, r6, pc}         @ 020AFB28 7080bd08
    cmp      r3, #0                   @ 020AFB2C 000053e3
    moveq    r0, #1                   @ 020AFB30 0100a003
    popeq    {r4, r5, r6, pc}         @ 020AFB34 7080bd08
    cmp      r5, #5                   @ 020AFB38 050055e3
    bge      loc_020AFBC0             @ 020AFB3C 1f0000aa
    mov      r2, #0                   @ 020AFB40 0020a0e3
    mvn      r4, #0                   @ 020AFB44 0040e0e3
    mov      r3, r2                   @ 020AFB48 0230a0e1
    mov      r0, r4                   @ 020AFB4C 0400a0e1

@ ======================================================================
@ sub_020AFB50  [arm]  addr=0x020AFB50 size=0x40  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFB50
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFB50:
    .arm
    add      r1, r6, r2, lsl #3       @ 020AFB50 821186e0
    ldr      r5, [r1, #4]             @ 020AFB54 045091e5
    ldr      lr, [r1]                 @ 020AFB58 00e091e5
    cmp      r5, #0                   @ 020AFB5C 000055e3
    cmpeq    lr, #0                   @ 020AFB60 00005e03
    cmpeq    r4, r0                   @ 020AFB64 00005401
    moveq    r4, r2                   @ 020AFB68 0240a001
    cmp      r5, #0                   @ 020AFB6C 000055e3
    cmpeq    lr, #0                   @ 020AFB70 00005e03
    add      r2, r2, #1               @ 020AFB74 012082e2
    addne    r3, r3, #1               @ 020AFB78 01308312
    cmp      r2, #5                   @ 020AFB7C 050052e3
    blt      sub_020AFB50             @ 020AFB80 f2ffffba
    cmp      r3, #3                   @ 020AFB84 030053e3
    bge      loc_020AFBC0             @ 020AFB88 0c0000aa
    mov      r0, #5                   @ 020AFB8C 0500a0e3

@ ======================================================================
@ sub_020AFB90  [arm]  addr=0x020AFB90 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFB90
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFB90:
    .arm
    add      r1, r6, r0, lsl #3       @ 020AFB90 801186e0
    ldm      r1, {r2, r3}             @ 020AFB94 0c0091e8
    cmp      r3, #0                   @ 020AFB98 000053e3
    cmpeq    r2, #0                   @ 020AFB9C 00005203
    addne    r0, r6, r4, lsl #3       @ 020AFBA0 84018610
    stmne    r0, {r2, r3}             @ 020AFBA4 0c008018
    strne    ip, [r1]                 @ 020AFBA8 00c08115
    strne    ip, [r1, #4]             @ 020AFBAC 04c08115
    bne      loc_020AFBC0             @ 020AFBB0 0200001a
    add      r0, r0, #1               @ 020AFBB4 010080e2
    cmp      r0, #8                   @ 020AFBB8 080050e3
    blt      sub_020AFB90             @ 020AFBBC f3ffffba
loc_020AFBC0:
    mov      r0, #1                   @ 020AFBC0 0100a0e3
    pop      {r4, r5, r6, pc}         @ 020AFBC4 7080bde8

@ ======================================================================
@ sub_020AFBC8  [arm]  addr=0x020AFBC8 size=0x8C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFBC8:
    .arm
    cmp      r1, #8                   @ 020AFBC8 080051e3
    movhs    r0, #0                   @ 020AFBCC 0000a023
    movhs    r1, r0                   @ 020AFBD0 0010a021
    addlo    r1, r0, r1, lsl #3       @ 020AFBD4 81118030
    ldrlo    r0, [r1, #0x1c]          @ 020AFBD8 1c009135
    ldrlo    r1, [r1, #0x20]          @ 020AFBDC 20109135
    bx       lr                       @ 020AFBE0 1eff2fe1
    .word    0xE3510000          @ 020AFBE4
    .word    0xAA00000C          @ 020AFBE8
    .word    0xE3A03000          @ 020AFBEC
    .word    0xE0802183          @ 020AFBF0
    .word    0xE5921020          @ 020AFBF4
    .word    0xE592201C          @ 020AFBF8
    .word    0xE3510000          @ 020AFBFC
    .word    0x03520000          @ 020AFC00
    .word    0x11A00003          @ 020AFC04
    .word    0x112FFF1E          @ 020AFC08
    .word    0xE2833001          @ 020AFC0C
    .word    0xE3530008          @ 020AFC10
    .word    0xBAFFFFF5          @ 020AFC14
    .word    0xE3E00000          @ 020AFC18
    .word    0xE12FFF1E          @ 020AFC1C
    .word    0xE2813001          @ 020AFC20
    .word    0xE3530008          @ 020AFC24
    .word    0xA3E00000          @ 020AFC28
    .word    0xA12FFF1E          @ 020AFC2C
    .word    0xE0802183          @ 020AFC30
    .word    0xE5921020          @ 020AFC34
    .word    0xE592201C          @ 020AFC38
    .word    0xE3510000          @ 020AFC3C
    .word    0x03520000          @ 020AFC40
    .word    0x02833001          @ 020AFC44
    .word    0x0AFFFFF5          @ 020AFC48
    .word    0xE1A00003          @ 020AFC4C
    .word    0xE12FFF1E          @ 020AFC50

@ ======================================================================
@ sub_020AFC54  [arm]  addr=0x020AFC54 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFC54:
    .arm
    push     {r3, lr}                 @ 020AFC54 08402de9
    mov      lr, #0                   @ 020AFC58 00e0a0e3

@ ======================================================================
@ sub_020AFC5C  [arm]  addr=0x020AFC5C size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFC5C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFC5C:
    .arm
    add      ip, r0, lr, lsl #3       @ 020AFC5C 8ec180e0
    ldr      r3, [ip, #0x20]          @ 020AFC60 20309ce5
    ldr      ip, [ip, #0x1c]          @ 020AFC64 1cc09ce5
    cmp      r2, r3                   @ 020AFC68 030052e1
    cmpeq    r1, ip                   @ 020AFC6C 0c005101
    beq      loc_020AFC80             @ 020AFC70 0200000a
    add      lr, lr, #1               @ 020AFC74 01e08ee2
    cmp      lr, #8                   @ 020AFC78 08005ee3
    blt      sub_020AFC5C             @ 020AFC7C f6ffffba
loc_020AFC80:
    mvn      r0, #0                   @ 020AFC80 0000e0e3
    cmp      lr, #8                   @ 020AFC84 08005ee3
    movne    r0, lr                   @ 020AFC88 0e00a011
    pop      {r3, pc}                 @ 020AFC8C 0880bde8

@ ======================================================================
@ sub_020AFC90  [arm]  addr=0x020AFC90 size=0x58  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFC90:
    .arm
    push     {r4, lr}                 @ 020AFC90 10402de9
    cmp      r1, #8                   @ 020AFC94 080051e3
    movhs    r0, #0                   @ 020AFC98 0000a023
    pophs    {r4, pc}                 @ 020AFC9C 1080bd28
    cmp      r2, #8                   @ 020AFCA0 080052e3
    movhs    r0, #0                   @ 020AFCA4 0000a023
    pophs    {r4, pc}                 @ 020AFCA8 1080bd28
    cmp      r1, r2                   @ 020AFCAC 020051e1
    moveq    r0, #1                   @ 020AFCB0 0100a003
    popeq    {r4, pc}                 @ 020AFCB4 1080bd08
    add      r3, r0, r1, lsl #3       @ 020AFCB8 813180e0
    add      ip, r0, r2, lsl #3       @ 020AFCBC 82c180e0
    add      r1, ip, #0x1c            @ 020AFCC0 1c108ce2
    ldr      lr, [r3, #0x1c]          @ 020AFCC4 1ce093e5
    ldr      r4, [r3, #0x20]          @ 020AFCC8 204093e5
    add      r0, r3, #0x1c            @ 020AFCCC 1c0083e2
    ldm      r1, {r2, r3}             @ 020AFCD0 0c0091e8
    stm      r0, {r2, r3}             @ 020AFCD4 0c0080e8
    str      lr, [ip, #0x1c]          @ 020AFCD8 1ce08ce5
    str      r4, [ip, #0x20]          @ 020AFCDC 20408ce5
    mov      r0, #1                   @ 020AFCE0 0100a0e3
    pop      {r4, pc}                 @ 020AFCE4 1080bde8

@ ======================================================================
@ sub_020AFCE8  [arm]  addr=0x020AFCE8 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFCE8:
    .arm
    push     {r3, r4, r5, lr}         @ 020AFCE8 38402de9
    mov      lr, #0                   @ 020AFCEC 00e0a0e3
    mov      r4, lr                   @ 020AFCF0 0e40a0e1
    mov      r5, lr                   @ 020AFCF4 0e50a0e1

@ ======================================================================
@ sub_020AFCF8  [arm]  addr=0x020AFCF8 size=0x4C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFCF8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFCF8:
    .arm
    add      ip, r0, r5, lsl #3       @ 020AFCF8 85c180e0
    ldr      r3, [ip, #0x20]          @ 020AFCFC 20309ce5
    ldr      ip, [ip, #0x1c]          @ 020AFD00 1cc09ce5
    cmp      r3, #0                   @ 020AFD04 000053e3
    cmpeq    ip, #0                   @ 020AFD08 00005c03
    beq      loc_020AFD1C             @ 020AFD0C 0200000a
    cmp      r5, #5                   @ 020AFD10 050055e3
    addlt    lr, lr, #1               @ 020AFD14 01e08eb2
    addge    r4, r4, #1               @ 020AFD18 014084a2
loc_020AFD1C:
    add      r5, r5, #1               @ 020AFD1C 015085e2
    cmp      r5, #8                   @ 020AFD20 080055e3
    blt      sub_020AFCF8             @ 020AFD24 f3ffffba
    add      r3, lr, r4               @ 020AFD28 04308ee0
    cmp      r3, #6                   @ 020AFD2C 060053e3
    movge    r0, #0                   @ 020AFD30 0000a0a3
    popge    {r3, r4, r5, pc}         @ 020AFD34 3880bda8
    cmp      lr, #3                   @ 020AFD38 03005ee3
    bge      loc_020AFD74             @ 020AFD3C 0c0000aa
    mov      r5, #0                   @ 020AFD40 0050a0e3

@ ======================================================================
@ sub_020AFD44  [arm]  addr=0x020AFD44 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFD44
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFD44:
    .arm
    add      lr, r0, r5, lsl #3       @ 020AFD44 85e180e0
    ldr      r3, [lr, #0x20]          @ 020AFD48 20309ee5
    ldr      ip, [lr, #0x1c]          @ 020AFD4C 1cc09ee5
    cmp      r3, #0                   @ 020AFD50 000053e3
    cmpeq    ip, #0                   @ 020AFD54 00005c03
    streq    r1, [lr, #0x1c]          @ 020AFD58 1c108e05
    streq    r2, [lr, #0x20]          @ 020AFD5C 20208e05
    moveq    r0, #1                   @ 020AFD60 0100a003
    popeq    {r3, r4, r5, pc}         @ 020AFD64 3880bd08
    add      r5, r5, #1               @ 020AFD68 015085e2
    cmp      r5, #5                   @ 020AFD6C 050055e3
    blt      sub_020AFD44             @ 020AFD70 f3ffffba
loc_020AFD74:
    cmp      r4, #3                   @ 020AFD74 030054e3
    bge      loc_020AFDB0             @ 020AFD78 0c0000aa
    mov      r4, #5                   @ 020AFD7C 0540a0e3

@ ======================================================================
@ sub_020AFD80  [arm]  addr=0x020AFD80 size=0x38  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFD80
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFD80:
    .arm
    add      lr, r0, r4, lsl #3       @ 020AFD80 84e180e0
    ldr      r3, [lr, #0x20]          @ 020AFD84 20309ee5
    ldr      ip, [lr, #0x1c]          @ 020AFD88 1cc09ee5
    cmp      r3, #0                   @ 020AFD8C 000053e3
    cmpeq    ip, #0                   @ 020AFD90 00005c03
    streq    r1, [lr, #0x1c]          @ 020AFD94 1c108e05
    streq    r2, [lr, #0x20]          @ 020AFD98 20208e05
    moveq    r0, #1                   @ 020AFD9C 0100a003
    popeq    {r3, r4, r5, pc}         @ 020AFDA0 3880bd08
    add      r4, r4, #1               @ 020AFDA4 014084e2
    cmp      r4, #8                   @ 020AFDA8 080054e3
    blt      sub_020AFD80             @ 020AFDAC f3ffffba
loc_020AFDB0:
    mov      r0, #0                   @ 020AFDB0 0000a0e3
    pop      {r3, r4, r5, pc}         @ 020AFDB4 3880bde8

@ ======================================================================
@ thunk_020AFDB8  [arm]  addr=0x020AFDB8 size=0x50  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020AFDB8:
    .arm
    ldr      ip, [pc, #4]             @ 020AFDB8 04c09fe5 | func pointer
    mov      r3, #1                   @ 020AFDBC 0130a0e3
    bx       ip                       @ 020AFDC0 1cff2fe1
    .word    0x020AFAE8          @ 020AFDC4 | func pointer -> sub_020AFAE8
    .word    0xE3510000          @ 020AFDC8
    .word    0x01D007B4          @ 020AFDCC
    .word    0x012FFF1E          @ 020AFDD0
    .word    0xE3510001          @ 020AFDD4
    .word    0x01D007B6          @ 020AFDD8
    .word    0x012FFF1E          @ 020AFDDC
    .word    0xE3510002          @ 020AFDE0
    .word    0x01D007B8          @ 020AFDE4
    .word    0x012FFF1E          @ 020AFDE8
    .word    0xE3510003          @ 020AFDEC
    .word    0x01D007BA          @ 020AFDF0
    .word    0x012FFF1E          @ 020AFDF4
    .word    0xE3510004          @ 020AFDF8
    .word    0x01D007BC          @ 020AFDFC
    .word    0x13A00000          @ 020AFE00
    .word    0xE12FFF1E          @ 020AFE04

@ ======================================================================
@ sub_020AFE08  [arm]  addr=0x020AFE08 size=0x8C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFE94
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFE08:
    .arm
    push     {r3, lr}                 @ 020AFE08 08402de9
    cmp      r1, #0                   @ 020AFE0C 000051e3
    mov      r3, #0                   @ 020AFE10 0030a0e3
    moveq    ip, r3                   @ 020AFE14 03c0a001
    ldreq    lr, [pc, #0x7c]          @ 020AFE18 7ce09f05
    addeq    r3, r0, #0x74            @ 020AFE1C 74308002
    cmp      r1, #1                   @ 020AFE20 010051e3
    ldreq    lr, [pc, #0x70]          @ 020AFE24 70e09f05
    addeq    r3, r0, #0x76            @ 020AFE28 76308002
    moveq    ip, #0                   @ 020AFE2C 00c0a003
    cmp      r1, #2                   @ 020AFE30 020051e3
    ldreq    lr, [pc, #0x60]          @ 020AFE34 60e09f05
    addeq    r3, r0, #0x78            @ 020AFE38 78308002
    moveq    ip, #0                   @ 020AFE3C 00c0a003
    cmp      r1, #3                   @ 020AFE40 030051e3
    ldreq    lr, [pc, #0x50]          @ 020AFE44 50e09f05
    addeq    r3, r0, #0x7a            @ 020AFE48 7a308002
    moveq    ip, #0                   @ 020AFE4C 00c0a003
    cmp      r1, #4                   @ 020AFE50 040051e3
    addeq    r3, r0, #0x7c            @ 020AFE54 7c308002
    ldreq    lr, [pc, #0x3c]          @ 020AFE58 3ce09f05
    moveq    ip, #0                   @ 020AFE5C 00c0a003
    cmp      r3, #0                   @ 020AFE60 000053e3
    moveq    r0, #0                   @ 020AFE64 0000a003
    popeq    {r3, pc}                 @ 020AFE68 0880bd08
    ldrh     r1, [r3]                 @ 020AFE6C b010d3e1
    add      r0, r1, r2               @ 020AFE70 020081e0
    cmp      r0, ip                   @ 020AFE74 0c0050e1
    strhlt   ip, [r3]                 @ 020AFE78 b0c0c3b1
    blt      sub_020AFE94             @ 020AFE7C 040000ba
    cmp      r0, lr                   @ 020AFE80 0e0050e1
    lslle    r0, r2, #0x10            @ 020AFE84 0208a0d1
    strhgt   lr, [r3]                 @ 020AFE88 b0e0c3c1
    addle    r0, r1, r0, lsr #16      @ 020AFE8C 200881d0
    strhle   r0, [r3]                 @ 020AFE90 b000c3d1

@ ======================================================================
@ sub_020AFE94  [arm]  addr=0x020AFE94 size=0x34  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFE94:
    .arm
    ldrh     r0, [r3]                 @ 020AFE94 b000d3e1
    pop      {r3, pc}                 @ 020AFE98 0880bde8
    .word    0x000003E7          @ 020AFE9C
    .word    0xE3510000          @ 020AFEA0
    .word    0x01D008B4          @ 020AFEA4
    .word    0x012FFF1E          @ 020AFEA8
    .word    0xE3510001          @ 020AFEAC
    .word    0x01D008B6          @ 020AFEB0
    .word    0x012FFF1E          @ 020AFEB4
    .word    0xE3510002          @ 020AFEB8
    .word    0x01D008B8          @ 020AFEBC
    .word    0x13A00000          @ 020AFEC0
    .word    0xE12FFF1E          @ 020AFEC4

@ ======================================================================
@ sub_020AFEC8  [arm]  addr=0x020AFEC8 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AFF34
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFEC8:
    .arm
    push     {r3, lr}                 @ 020AFEC8 08402de9
    cmp      r1, #0                   @ 020AFECC 000051e3
    mov      r3, #0                   @ 020AFED0 0030a0e3
    moveq    ip, r3                   @ 020AFED4 03c0a001
    ldreq    lr, [pc, #0x5c]          @ 020AFED8 5ce09f05
    addeq    r3, r0, #0x84            @ 020AFEDC 84308002
    cmp      r1, #1                   @ 020AFEE0 010051e3
    ldreq    lr, [pc, #0x50]          @ 020AFEE4 50e09f05
    addeq    r3, r0, #0x86            @ 020AFEE8 86308002
    moveq    ip, #0                   @ 020AFEEC 00c0a003
    cmp      r1, #2                   @ 020AFEF0 020051e3
    addeq    r3, r0, #0x88            @ 020AFEF4 88308002
    ldreq    lr, [pc, #0x3c]          @ 020AFEF8 3ce09f05
    moveq    ip, #0                   @ 020AFEFC 00c0a003
    cmp      r3, #0                   @ 020AFF00 000053e3
    moveq    r0, #0                   @ 020AFF04 0000a003
    popeq    {r3, pc}                 @ 020AFF08 0880bd08
    ldrh     r1, [r3]                 @ 020AFF0C b010d3e1
    add      r0, r1, r2               @ 020AFF10 020081e0
    cmp      r0, ip                   @ 020AFF14 0c0050e1
    strhlt   ip, [r3]                 @ 020AFF18 b0c0c3b1
    blt      sub_020AFF34             @ 020AFF1C 040000ba
    cmp      r0, lr                   @ 020AFF20 0e0050e1
    lslle    r0, r2, #0x10            @ 020AFF24 0208a0d1
    strhgt   lr, [r3]                 @ 020AFF28 b0e0c3c1
    addle    r0, r1, r0, lsr #16      @ 020AFF2C 200881d0
    strhle   r0, [r3]                 @ 020AFF30 b000c3d1

@ ======================================================================
@ sub_020AFF34  [arm]  addr=0x020AFF34 size=0xC  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFF34:
    .arm
    ldrh     r0, [r3]                 @ 020AFF34 b000d3e1
    pop      {r3, pc}                 @ 020AFF38 0880bde8
    .word    0x000003E7          @ 020AFF3C

@ ======================================================================
@ sub_020AFF40  [arm]  addr=0x020AFF40 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFF40:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020AFF40 f0472de9
    mov      r8, #0                   @ 020AFF44 0080a0e3
    mov      r5, #0x78                @ 020AFF48 7850a0e3
    mov      sl, r0                   @ 020AFF4C 00a0a0e1
    mov      r6, r8                   @ 020AFF50 0860a0e1
    mov      r4, r5                   @ 020AFF54 0540a0e1

@ ======================================================================
@ sub_020AFF58  [arm]  addr=0x020AFF58 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: mi_cpu_fill8, sub_020AFF58
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFF58:
    .arm
    mul      r7, r8, r4               @ 020AFF58 980407e0
    add      sb, sl, r7               @ 020AFF5C 07908ae0
    mov      r0, sb                   @ 020AFF60 0900a0e1
    mov      r1, r6                   @ 020AFF64 0610a0e1
    mov      r2, r5                   @ 020AFF68 0520a0e1
    bl       mi_cpu_fill8             @ 020AFF6C 0560fdeb
    str      r6, [sl, r7]             @ 020AFF70 07608ae7
    add      r8, r8, #1               @ 020AFF74 018088e2
    str      r6, [sb, #4]             @ 020AFF78 046089e5
    cmp      r8, #0x28                @ 020AFF7C 280058e3
    blt      sub_020AFF58             @ 020AFF80 f4ffffba
    mov      r0, #1                   @ 020AFF84 0100a0e3
    pop      {r4, r5, r6, r7, r8, sb, sl, pc} @ 020AFF88 f087bde8

@ ======================================================================
@ digimon_pool_find_free  [arm]  addr=0x020AFF8C size=0xC  category=unknown
@ >> digimon_pool_find_free: returns the index of the first empty slot (uid == 0) of the 40-slot, 0x78-byte-per-record Digimon pool, or -1 when it is full.
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
digimon_pool_find_free:
    .arm
    push     {r3, lr}                 @ 020AFF8C 08402de9
    mov      lr, #0                   @ 020AFF90 00e0a0e3
    mov      r1, #0x78                @ 020AFF94 7810a0e3

@ ======================================================================
@ sub_020AFF98  [arm]  addr=0x020AFF98 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AFF98
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFF98:
    .arm
    mul      r3, lr, r1               @ 020AFF98 9e0103e0
    add      r2, r0, r3               @ 020AFF9C 032080e0
    ldr      r2, [r2, #4]             @ 020AFFA0 042092e5
    ldr      ip, [r0, r3]             @ 020AFFA4 03c090e7
    cmp      r2, #0                   @ 020AFFA8 000052e3
    cmpeq    ip, #0                   @ 020AFFAC 00005c03
    moveq    r0, lr                   @ 020AFFB0 0e00a001
    popeq    {r3, pc}                 @ 020AFFB4 0880bd08
    add      lr, lr, #1               @ 020AFFB8 01e08ee2
    cmp      lr, #0x28                @ 020AFFBC 28005ee3
    blt      sub_020AFF98             @ 020AFFC0 f4ffffba
    mvn      r0, #0                   @ 020AFFC4 0000e0e3
    pop      {r3, pc}                 @ 020AFFC8 0880bde8

@ ======================================================================
@ sub_020AFFCC  [arm]  addr=0x020AFFCC size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020AFFCC:
    .arm
    push     {r4, lr}                 @ 020AFFCC 10402de9
    mov      r4, #0                   @ 020AFFD0 0040a0e3
    mov      lr, r4                   @ 020AFFD4 04e0a0e1
    mov      r1, #0x78                @ 020AFFD8 7810a0e3

@ ======================================================================
@ sub_020AFFDC  [arm]  addr=0x020AFFDC size=0x30  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020AFFDC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020AFFDC:
    .arm
    mul      r3, lr, r1               @ 020AFFDC 9e0103e0
    add      r2, r0, r3               @ 020AFFE0 032080e0
    ldr      r2, [r2, #4]             @ 020AFFE4 042092e5
    ldr      ip, [r0, r3]             @ 020AFFE8 03c090e7
    cmp      r2, #0                   @ 020AFFEC 000052e3
    cmpeq    ip, #0                   @ 020AFFF0 00005c03
    add      lr, lr, #1               @ 020AFFF4 01e08ee2
    addne    r4, r4, #1               @ 020AFFF8 01408412
    cmp      lr, #0x28                @ 020AFFFC 28005ee3
    blt      sub_020AFFDC             @ 020B0000 f5ffffba
    mov      r0, r4                   @ 020B0004 0400a0e1
    pop      {r4, pc}                 @ 020B0008 1080bde8

@ ======================================================================
@ digimon_pool_find_by_uid  [arm]  addr=0x020B000C size=0xC  category=unknown
@ >> digimon_pool_find_by_uid(pool, uid_lo, uid_hi): linear search of the pool for a matching uid.  Returns the slot or -1.
@   - General logic (not yet identified)
@   - Called from 2 known site(s)
@ ======================================================================
digimon_pool_find_by_uid:
    .arm
    push     {r4, lr}                 @ 020B000C 10402de9
    mov      r4, #0                   @ 020B0010 0040a0e3
    mov      r3, #0x78                @ 020B0014 7830a0e3

@ ======================================================================
@ sub_020B0018  [arm]  addr=0x020B0018 size=0x34  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020B0018
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0018:
    .arm
    mul      lr, r4, r3               @ 020B0018 94030ee0
    add      ip, r0, lr               @ 020B001C 0ec080e0
    ldr      ip, [ip, #4]             @ 020B0020 04c09ce5
    ldr      lr, [r0, lr]             @ 020B0024 0ee090e7
    cmp      r2, ip                   @ 020B0028 0c0052e1
    cmpeq    r1, lr                   @ 020B002C 0e005101
    moveq    r0, r4                   @ 020B0030 0400a001
    popeq    {r4, pc}                 @ 020B0034 1080bd08
    add      r4, r4, #1               @ 020B0038 014084e2
    cmp      r4, #0x28                @ 020B003C 280054e3
    blt      sub_020B0018             @ 020B0040 f4ffffba
    mvn      r0, #0                   @ 020B0044 0000e0e3
    pop      {r4, pc}                 @ 020B0048 1080bde8

@ ======================================================================
@ digimon_pool_get  [arm]  addr=0x020B004C size=0x14  category=unknown
@ >> digimon_pool_get(pool, slot): returns &pool[slot] (record size 0x78) for slot < 0x28, else 0.
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 4 known site(s)
@ ======================================================================
digimon_pool_get:
    .arm
    cmp      r1, #0x28                @ 020B004C 280051e3
    movhs    r0, #0                   @ 020B0050 0000a023
    movlo    r2, #0x78                @ 020B0054 7820a033
    mlalo    r0, r1, r2, r0           @ 020B0058 91022030
    bx       lr                       @ 020B005C 1eff2fe1

@ ======================================================================
@ sub_020B0060  [arm]  addr=0x020B0060 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B0060:
    .arm
    push     {r3, r4, r5, lr}         @ 020B0060 38402de9
    mov      r5, #0                   @ 020B0064 0050a0e3
    mov      r4, r5                   @ 020B0068 0540a0e1
    mov      r2, #0x78                @ 020B006C 7820a0e3

@ ======================================================================
@ sub_020B0070  [arm]  addr=0x020B0070 size=0x44  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020B0070
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0070:
    .arm
    mul      ip, r4, r2               @ 020B0070 94020ce0
    add      lr, r0, ip               @ 020B0074 0ce080e0
    ldr      r3, [lr, #4]             @ 020B0078 04309ee5
    ldr      ip, [r0, ip]             @ 020B007C 0cc090e7
    cmp      r3, #0                   @ 020B0080 000053e3
    cmpeq    ip, #0                   @ 020B0084 00005c03
    beq      loc_020B00A0             @ 020B0088 0400000a
    ldrsh    r3, [lr, #0x4e]          @ 020B008C fe34dee1
    cmp      r3, r1                   @ 020B0090 010053e1
    ldrshne  r3, [lr, #0x50]          @ 020B0094 f035de11
    cmpne    r3, r1                   @ 020B0098 01005311
    addeq    r5, r5, #1               @ 020B009C 01508502
loc_020B00A0:
    add      r4, r4, #1               @ 020B00A0 014084e2
    cmp      r4, #0x28                @ 020B00A4 280054e3
    blt      sub_020B0070             @ 020B00A8 f0ffffba
    mov      r0, r5                   @ 020B00AC 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020B00B0 3880bde8

@ ======================================================================
@ sub_020B00B4  [arm]  addr=0x020B00B4 size=0x10  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B00B4:
    .arm
    push     {r3, r4, r5, lr}         @ 020B00B4 38402de9
    mov      r5, #0                   @ 020B00B8 0050a0e3
    mov      r4, r5                   @ 020B00BC 0540a0e1
    mov      r2, #0x78                @ 020B00C0 7820a0e3

@ ======================================================================
@ sub_020B00C4  [arm]  addr=0x020B00C4 size=0x3C  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020B00C4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B00C4:
    .arm
    mul      ip, r4, r2               @ 020B00C4 94020ce0
    add      lr, r0, ip               @ 020B00C8 0ce080e0
    ldr      r3, [lr, #4]             @ 020B00CC 04309ee5
    ldr      ip, [r0, ip]             @ 020B00D0 0cc090e7
    cmp      r3, #0                   @ 020B00D4 000053e3
    cmpeq    ip, #0                   @ 020B00D8 00005c03
    beq      loc_020B00EC             @ 020B00DC 0200000a
    ldr      r3, [lr, #0x24]          @ 020B00E0 24309ee5
    tst      r3, r1                   @ 020B00E4 010013e1
    addne    r5, r5, #1               @ 020B00E8 01508512
loc_020B00EC:
    add      r4, r4, #1               @ 020B00EC 014084e2
    cmp      r4, #0x28                @ 020B00F0 280054e3
    blt      sub_020B00C4             @ 020B00F4 f2ffffba
    mov      r0, r5                   @ 020B00F8 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020B00FC 3880bde8

@ ======================================================================
@ digimon_init_record  [arm]  addr=0x020B0100 size=0x3D4  category=unknown
@ >> digimon_init_record(record, species_id, scan_rate, owner): builds a fresh Digimon record.  Layout in docs/digimon_data.md.  Copies base stats from the species stat record and then scales HP/MP/attack/defence/speed by (scan_rate-100)% using the species' growth class, clamping to the stat maximums.  The nickname is the species name.
@   - Uses multiply instructions
@   - Calls: species_get_info, digimon_uid_generate, sub_02106474, memcpy_0201AD98, sub_020E9B74, sub_020B0A08, sub_020791F4, mi_cpu_fill8 ...
@   - Called from 1 known site(s)
@ ======================================================================
digimon_init_record:
    .arm
    push     {r4, r5, r6, r7, r8, sb, sl, lr} @ 020B0100 f0472de9
    mov      sl, r1                   @ 020B0104 01a0a0e1
    mov      r4, r0                   @ 020B0108 0040a0e1
    mov      sb, r2                   @ 020B010C 0290a0e1
    mov      r0, sl                   @ 020B0110 0a00a0e1
    mov      r6, r3                   @ 020B0114 0360a0e1
    ldr      r5, [pc, #0x3a4]         @ 020B0118 a4539fe5
    mov      r7, #1                   @ 020B011C 0170a0e3
    bl       species_get_info         @ 020B0120 acf1ffeb
    cmp      sb, #0x64                @ 020B0124 640059e3
    movlt    sb, #0x64                @ 020B0128 6490a0b3
    cmp      sb, #0xff                @ 020B012C ff0059e3
    mov      r8, r0                   @ 020B0130 0080a0e1
    movgt    sb, #0xff                @ 020B0134 ff90a0c3
    bl       digimon_uid_generate     @ 020B0138 87f4ffeb
    stm      r4, {r0, r1, r6}         @ 020B013C 430084e8
    strh     sl, [r4, #0xc]           @ 020B0140 bca0c4e1
    ldr      r0, [r8, #4]             @ 020B0144 040098e5
    ldrsh    r0, [r0, #0xe]           @ 020B0148 fe00d0e1
    bl       sub_02106474             @ 020B014C c85801eb
    movs     sl, r0                   @ 020B0150 00a0b0e1
    beq      loc_020B0164             @ 020B0154 0200000a
    bl       memcpy_0201AD98          @ 020B0158 0eabfdeb
    cmp      r0, #0                   @ 020B015C 000050e3
    bne      loc_020B0170             @ 020B0160 0200001a
loc_020B0164:
    mov      r0, #0                   @ 020B0164 0000a0e3
    bl       sub_02106474             @ 020B0168 c15801eb
    mov      sl, r0                   @ 020B016C 00a0a0e1
loc_020B0170:
    mov      r6, #0                   @ 020B0170 0060a0e3
    mov      r0, r6                   @ 020B0174 0600a0e1
    mov      r1, sl                   @ 020B0178 0a10a0e1
    add      r2, r4, #0xe             @ 020B017C 0e2084e2
    mov      r3, #0x12                @ 020B0180 1230a0e3
    bl       sub_020E9B74             @ 020B0184 7ae600eb
    ldr      r0, [r8]                 @ 020B0188 000098e5
    ldrh     r0, [r0, #0x12]          @ 020B018C b201d0e1
    lsl      r0, r0, #0x10            @ 020B0190 0008a0e1
    lsr      r0, r0, #0x1a            @ 020B0194 200da0e1
    bl       sub_020B0A08             @ 020B0198 1a0200eb
    strb     r0, [r4, #0x20]          @ 020B019C 2000c4e5
    str      r6, [r4, #0x24]          @ 020B01A0 246084e5
    strb     r6, [r4, #0x21]          @ 020B01A4 2160c4e5
    ldr      r1, [r8]                 @ 020B01A8 001098e5
    mov      r0, #0x10                @ 020B01AC 1000a0e3
    ldrsh    r1, [r1, #6]             @ 020B01B0 f610d1e1
    strh     r1, [r4, #0x28]          @ 020B01B4 b812c4e1
    strh     r1, [r4, #0x2a]          @ 020B01B8 ba12c4e1
    ldr      r1, [r8]                 @ 020B01BC 001098e5
    ldrsh    r1, [r1, #8]             @ 020B01C0 f810d1e1
    strh     r1, [r4, #0x2c]          @ 020B01C4 bc12c4e1
    strh     r1, [r4, #0x2e]          @ 020B01C8 be12c4e1
    ldr      r1, [r8]                 @ 020B01CC 001098e5
    ldrsh    r1, [r1, #0xa]           @ 020B01D0 fa10d1e1
    strh     r1, [r4, #0x30]          @ 020B01D4 b013c4e1
    ldr      r1, [r8]                 @ 020B01D8 001098e5
    ldrsh    r1, [r1, #0xc]           @ 020B01DC fc10d1e1
    strh     r1, [r4, #0x32]          @ 020B01E0 b213c4e1
    ldr      r1, [r8]                 @ 020B01E4 001098e5
    ldrsh    r1, [r1, #0xe]           @ 020B01E8 fe10d1e1
    strh     r1, [r4, #0x34]          @ 020B01EC b413c4e1
    strh     r6, [r4, #0x36]          @ 020B01F0 b663c4e1
    strh     sb, [r4, #0x38]          @ 020B01F4 b893c4e1
    bl       sub_020791F4             @ 020B01F8 fd23ffeb
    add      r0, r0, #5               @ 020B01FC 050080e2
    strb     r0, [r4, #0x3a]          @ 020B0200 3a00c4e5
    mov      r0, #5                   @ 020B0204 0500a0e3
    strb     r7, [r4, #0x3c]          @ 020B0208 3c70c4e5
    strb     r0, [r4, #0x3b]          @ 020B020C 3b00c4e5
    ldr      r0, [r8]                 @ 020B0210 000098e5
    sub      r2, r7, #2               @ 020B0214 022047e2
    ldrsb    r1, [r0, #0x11]          @ 020B0218 d111d0e1
    add      ip, r4, #0x54            @ 020B021C 54c084e2
    add      r0, r4, #0x5c            @ 020B0220 5c0084e2
    strb     r1, [r4, #0x3d]          @ 020B0224 3d10c4e5
    str      r6, [r4, #0x40]          @ 020B0228 406084e5
    strh     r6, [r4, #0x44]          @ 020B022C b464c4e1
    ldr      r3, [r8]                 @ 020B0230 003098e5
    mov      r1, r6                   @ 020B0234 0610a0e1
    ldrsh    r3, [r3, #0x1e]          @ 020B0238 fe31d3e1
    strh     r3, [r4, #0x46]          @ 020B023C b634c4e1
    strh     r2, [r4, #0x48]          @ 020B0240 b824c4e1
    strh     r2, [r4, #0x4a]          @ 020B0244 ba24c4e1
    strh     r2, [r4, #0x4c]          @ 020B0248 bc24c4e1
    strh     r2, [r4, #0x4e]          @ 020B024C be24c4e1
    strh     r2, [r4, #0x50]          @ 020B0250 b025c4e1
    ldm      r4, {r2, r3}             @ 020B0254 0c0094e8
    stm      ip, {r2, r3}             @ 020B0258 0c008ce8
    mov      r2, #0xc                 @ 020B025C 0c20a0e3
    bl       mi_cpu_fill8             @ 020B0260 485ffdeb
    add      r0, r4, #0x5c            @ 020B0264 5c0084e2
    bl       sub_020B15E8             @ 020B0268 de0400eb
    sub      r2, sb, #0x64            @ 020B026C 642049e2
    mov      r0, #0x64                @ 020B0270 6400a0e3
    strb     r6, [r4, #0x68]          @ 020B0274 6860c4e5
    strh     r6, [r4, #0x6a]          @ 020B0278 ba66c4e1
    strh     r6, [r4, #0x6c]          @ 020B027C bc66c4e1
    mov      r1, r6                   @ 020B0280 0610a0e1
    mul      r6, r2, r0               @ 020B0284 920006e0
    ldr      r3, [pc, #0x238]         @ 020B0288 38329fe5
    lsr      r0, r6, #0x1f            @ 020B028C a60fa0e1
    smull    r2, sb, r3, r6           @ 020B0290 9326c9e0
    add      sb, r0, sb, asr #4       @ 020B0294 499280e0
    ldr      r0, [r8]                 @ 020B0298 000098e5
    ldrh     r0, [r0, #0x12]          @ 020B029C b201d0e1
    lsl      r0, r0, #0x1d            @ 020B02A0 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B02A4 a00ea0e1
    bl       sub_020CF81C             @ 020B02A8 5b7d00eb
    ldrsh    r2, [r4, #0x2a]          @ 020B02AC fa22d4e1
    ldr      r1, [pc, #0x214]         @ 020B02B0 14129fe5
    mul      r0, r2, r0               @ 020B02B4 920000e0
    mul      r3, sb, r0               @ 020B02B8 990003e0
    smull    r0, r6, r5, r3           @ 020B02BC 9503c6e0
    lsr      r0, r3, #0x1f            @ 020B02C0 a30fa0e1
    add      r6, r0, r6, asr #12      @ 020B02C4 466680e0
    lsl      r0, r6, #0x10            @ 020B02C8 0608a0e1
    add      r0, r2, r0, asr #16      @ 020B02CC 400882e0
    strh     r0, [r4, #0x2a]          @ 020B02D0 ba02c4e1
    ldrsh    r0, [r4, #0x2a]          @ 020B02D4 fa02d4e1
    cmp      r0, r1                   @ 020B02D8 010050e1
    strhgt   r1, [r4, #0x2a]          @ 020B02DC ba12c4c1
    bgt      loc_020B02EC             @ 020B02E0 010000ca
    cmp      r0, #1                   @ 020B02E4 010050e3
    strhlt   r7, [r4, #0x2a]          @ 020B02E8 ba72c4b1
loc_020B02EC:
    ldrsh    r0, [r4, #0x2a]          @ 020B02EC fa02d4e1
    mov      r1, r7                   @ 020B02F0 0710a0e1
    strh     r0, [r4, #0x28]          @ 020B02F4 b802c4e1
    ldr      r0, [r8]                 @ 020B02F8 000098e5
    ldrh     r0, [r0, #0x12]          @ 020B02FC b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0300 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0304 a00ea0e1
    bl       sub_020CF81C             @ 020B0308 437d00eb
    ldrsh    r3, [r4, #0x2e]          @ 020B030C fe32d4e1
    ldr      r2, [pc, #0x1b4]         @ 020B0310 b4219fe5
    mul      r0, r3, r0               @ 020B0314 930000e0
    mul      r1, sb, r0               @ 020B0318 990001e0
    lsr      r0, r1, #0x1f            @ 020B031C a10fa0e1
    smull    r1, r6, r5, r1           @ 020B0320 9511c6e0
    add      r6, r0, r6, asr #12      @ 020B0324 466680e0
    lsl      r0, r6, #0x10            @ 020B0328 0608a0e1
    add      r0, r3, r0, asr #16      @ 020B032C 400883e0
    strh     r0, [r4, #0x2e]          @ 020B0330 be02c4e1
    ldrsh    r0, [r4, #0x2e]          @ 020B0334 fe02d4e1
    cmp      r0, r2                   @ 020B0338 020050e1
    strhgt   r2, [r4, #0x2e]          @ 020B033C be22c4c1
    bgt      loc_020B034C             @ 020B0340 010000ca
    cmp      r0, #1                   @ 020B0344 010050e3
    strhlt   r7, [r4, #0x2e]          @ 020B0348 be72c4b1
loc_020B034C:
    ldrsh    r0, [r4, #0x2e]          @ 020B034C fe02d4e1
    mov      r1, #2                   @ 020B0350 0210a0e3
    strh     r0, [r4, #0x2c]          @ 020B0354 bc02c4e1
    ldr      r0, [r8]                 @ 020B0358 000098e5
    ldrh     r0, [r0, #0x12]          @ 020B035C b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0360 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0364 a00ea0e1
    bl       sub_020CF81C             @ 020B0368 2b7d00eb
    ldrsh    r3, [r4, #0x30]          @ 020B036C f033d4e1
    ldr      r2, [pc, #0x158]         @ 020B0370 58219fe5
    mul      r0, r3, r0               @ 020B0374 930000e0
    mul      r1, sb, r0               @ 020B0378 990001e0
    lsr      r0, r1, #0x1f            @ 020B037C a10fa0e1
    smull    r1, r6, r5, r1           @ 020B0380 9511c6e0
    add      r6, r0, r6, asr #12      @ 020B0384 466680e0
    lsl      r0, r6, #0x10            @ 020B0388 0608a0e1
    add      r0, r3, r0, asr #16      @ 020B038C 400883e0
    strh     r0, [r4, #0x30]          @ 020B0390 b003c4e1
    ldrsh    r0, [r4, #0x30]          @ 020B0394 f003d4e1
    cmp      r0, r2                   @ 020B0398 020050e1
    strhgt   r2, [r4, #0x30]          @ 020B039C b023c4c1
    bgt      loc_020B03AC             @ 020B03A0 010000ca
    cmp      r0, #1                   @ 020B03A4 010050e3
    strhlt   r7, [r4, #0x30]          @ 020B03A8 b073c4b1
loc_020B03AC:
    ldr      r0, [r8]                 @ 020B03AC 000098e5
    mov      r6, #3                   @ 020B03B0 0360a0e3
    ldrh     r0, [r0, #0x12]          @ 020B03B4 b201d0e1
    mov      r1, r6                   @ 020B03B8 0610a0e1
    lsl      r0, r0, #0x1d            @ 020B03BC 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B03C0 a00ea0e1
    bl       sub_020CF81C             @ 020B03C4 147d00eb
    ldrsh    r3, [r4, #0x32]          @ 020B03C8 f233d4e1
    add      r2, r6, #0x3e4           @ 020B03CC f92f86e2
    mul      r0, r3, r0               @ 020B03D0 930000e0
    mul      r1, sb, r0               @ 020B03D4 990001e0
    lsr      r0, r1, #0x1f            @ 020B03D8 a10fa0e1
    smull    r1, ip, r5, r1           @ 020B03DC 9511cce0
    add      ip, r0, ip, asr #12      @ 020B03E0 4cc680e0
    lsl      r0, ip, #0x10            @ 020B03E4 0c08a0e1
    add      r0, r3, r0, asr #16      @ 020B03E8 400883e0
    strh     r0, [r4, #0x32]          @ 020B03EC b203c4e1
    ldrsh    r0, [r4, #0x32]          @ 020B03F0 f203d4e1
    cmp      r0, r2                   @ 020B03F4 020050e1
    movgt    r0, r2                   @ 020B03F8 0200a0c1
    strhgt   r0, [r4, #0x32]          @ 020B03FC b203c4c1
    bgt      loc_020B040C             @ 020B0400 010000ca
    cmp      r0, #1                   @ 020B0404 010050e3
    strhlt   r7, [r4, #0x32]          @ 020B0408 b273c4b1
loc_020B040C:
    ldr      r0, [r8]                 @ 020B040C 000098e5
    mov      r1, #4                   @ 020B0410 0410a0e3
    ldrh     r0, [r0, #0x12]          @ 020B0414 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0418 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B041C a00ea0e1
    bl       sub_020CF81C             @ 020B0420 fd7c00eb
    ldrsh    r3, [r4, #0x34]          @ 020B0424 f433d4e1
    ldr      r2, [pc, #0xa0]          @ 020B0428 a0209fe5
    mul      r0, r3, r0               @ 020B042C 930000e0
    mul      r1, sb, r0               @ 020B0430 990001e0
    lsr      r0, r1, #0x1f            @ 020B0434 a10fa0e1
    smull    r1, r6, r5, r1           @ 020B0438 9511c6e0
    add      r6, r0, r6, asr #12      @ 020B043C 466680e0
    lsl      r0, r6, #0x10            @ 020B0440 0608a0e1
    add      r0, r3, r0, asr #16      @ 020B0444 400883e0
    strh     r0, [r4, #0x34]          @ 020B0448 b403c4e1
    ldrsh    r0, [r4, #0x34]          @ 020B044C f403d4e1
    cmp      r0, r2                   @ 020B0450 020050e1
    strhgt   r2, [r4, #0x34]          @ 020B0454 b423c4c1
    bgt      loc_020B0464             @ 020B0458 010000ca
    cmp      r0, #1                   @ 020B045C 010050e3
    strhlt   r7, [r4, #0x34]          @ 020B0460 b473c4b1
loc_020B0464:
    ldr      r0, [r8]                 @ 020B0464 000098e5
    mov      r1, #5                   @ 020B0468 0510a0e3
    ldrh     r0, [r0, #0x12]          @ 020B046C b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0470 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0474 a00ea0e1
    bl       sub_020CF81C             @ 020B0478 e77c00eb
    ldrsb    r2, [r4, #0x3d]          @ 020B047C dd23d4e1
    mul      r0, r2, r0               @ 020B0480 920000e0
    mul      r1, sb, r0               @ 020B0484 990001e0
    lsr      r0, r1, #0x1f            @ 020B0488 a10fa0e1
    smull    r1, r3, r5, r1           @ 020B048C 9511c3e0
    add      r3, r0, r3, asr #12      @ 020B0490 433680e0
    lsl      r0, r3, #0x18            @ 020B0494 030ca0e1
    add      r0, r2, r0, asr #24      @ 020B0498 400c82e0
    strb     r0, [r4, #0x3d]          @ 020B049C 3d00c4e5
    ldrsb    r0, [r4, #0x3d]          @ 020B04A0 dd03d4e1
    cmp      r0, #0x63                @ 020B04A4 630050e3
    movgt    r0, #0x63                @ 020B04A8 6300a0c3
    strbgt   r0, [r4, #0x3d]          @ 020B04AC 3d00c4c5
    bgt      loc_020B04BC             @ 020B04B0 010000ca
    cmp      r0, #1                   @ 020B04B4 010050e3
    strblt   r7, [r4, #0x3d]          @ 020B04B8 3d70c4b5
    .thumb
loc_020B04BC:
    movs     r3, r0                   @ 020B04BC 0300
    ldm.w    r4, {r4, r5, r6, r7, r8, sb, sl, pc} @ 020B04BE 94e8f087
    .hword   0xE8BD              @ 020B04C2
    .word    0x68DB8BAD          @ 020B04C4
    .word    0x1A6D01A7          @ 020B04C8
    .word    0x0000270F          @ 020B04CC
    .word    0x000003E7          @ 020B04D0

@ ======================================================================
@ sub_020B04D4  [arm]  addr=0x020B04D4 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_fill8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B04D4:
    .arm
    push     {r3, r4, r5, lr}         @ 020B04D4 38402de9
    mov      r4, #0                   @ 020B04D8 0040a0e3
    mov      r1, r4                   @ 020B04DC 0410a0e1
    mov      r2, #0x78                @ 020B04E0 7820a0e3
    mov      r5, r0                   @ 020B04E4 0050a0e1
    bl       mi_cpu_fill8             @ 020B04E8 a65efdeb
    str      r4, [r5]                 @ 020B04EC 004085e5
    str      r4, [r5, #4]             @ 020B04F0 044085e5
    mov      r0, #1                   @ 020B04F4 0100a0e3
    pop      {r3, r4, r5, pc}         @ 020B04F8 3880bde8
    .word    0xE1D022FA          @ 020B04FC
    .word    0xE1D012FE          @ 020B0500
    .word    0xE1C022B8          @ 020B0504
    .word    0xE1C012BC          @ 020B0508
    .word    0xE12FFF1E          @ 020B050C

@ ======================================================================
@ sub_020B0510  [arm]  addr=0x020B0510 size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B054C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0510:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B0510 f84f2de9
    mov      sl, r0                   @ 020B0514 00a0a0e1
    ldrsb    r2, [sl, #0x3c]          @ 020B0518 dc23dae1
    ldrsb    r0, [sl, #0x3d]          @ 020B051C dd03dae1
    mov      sb, r1                   @ 020B0520 0190a0e1
    cmp      r2, r0                   @ 020B0524 000052e1
    blt      sub_020B054C             @ 020B0528 070000ba
    ldr      r1, [sl, #0x40]          @ 020B052C 40109ae5
    ldr      r0, [pc, #0x114]         @ 020B0530 14019fe5
    add      r1, r1, sb               @ 020B0534 091081e0
    str      r1, [sl, #0x40]          @ 020B0538 40108ae5
    cmp      r1, r0                   @ 020B053C 000051e1
    strhi    r0, [sl, #0x40]          @ 020B0540 40008a85
    mov      r0, #0                   @ 020B0544 0000a0e3
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020B0548 f88fbde8

@ ======================================================================
@ sub_020B054C  [arm]  addr=0x020B054C size=0xD0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF768, sub_020B0634, sub_020B061C
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B054C:
    .arm
    add      r0, r2, #1               @ 020B054C 010082e2
    bl       sub_020CF768             @ 020B0550 847c00eb
    ldr      r1, [sl, #0x40]          @ 020B0554 40109ae5
    mov      r7, #0                   @ 020B0558 0070a0e3
    cmp      r1, r0                   @ 020B055C 000051e1
    subhi    r1, r1, r0               @ 020B0560 00104180
    addhi    sb, sb, r1               @ 020B0564 01908980
    strhi    r0, [sl, #0x40]          @ 020B0568 40008a85
    strb     r7, [sl, #0x21]          @ 020B056C 2170cae5
    cmp      sb, #0                   @ 020B0570 000059e3
    ble      sub_020B0634             @ 020B0574 2e0000da
    mov      r5, #1                   @ 020B0578 0150a0e3
    mov      r6, #0x63                @ 020B057C 6360a0e3
    mov      fp, r7                   @ 020B0580 07b0a0e1
    mov      r4, r7                   @ 020B0584 0740a0e1
loc_020B0588:
    ldrsb    r0, [sl, #0x3c]          @ 020B0588 dc03dae1
    add      r0, r0, #1               @ 020B058C 010080e2
    bl       sub_020CF768             @ 020B0590 747c00eb
    mov      r8, r0                   @ 020B0594 0080a0e1
    cmp      r8, #0                   @ 020B0598 000058e3
    ble      sub_020B061C             @ 020B059C 1e0000da
    ldr      r0, [sl, #0x40]          @ 020B05A0 40009ae5
    add      r0, r0, sb               @ 020B05A4 090080e0
    cmp      r0, r8                   @ 020B05A8 080050e1
    blo      sub_020B061C             @ 020B05AC 1a00003a
    ldrsb    r1, [sl, #0x3c]          @ 020B05B0 dc13dae1
    ldrsb    r0, [sl, #0x3d]          @ 020B05B4 dd03dae1
    cmp      r1, r0                   @ 020B05B8 000051e1
    bge      loc_020B060C             @ 020B05BC 120000aa
    mov      r0, r1                   @ 020B05C0 0100a0e1
    add      r0, r0, #1               @ 020B05C4 010080e2
    strb     r0, [sl, #0x3c]          @ 020B05C8 3c00cae5
    ldrsb    r0, [sl, #0x3c]          @ 020B05CC dc03dae1
    cmp      r0, #0x63                @ 020B05D0 630050e3
    strbgt   r6, [sl, #0x3c]          @ 020B05D4 3c60cac5
    bgt      loc_020B05E4             @ 020B05D8 010000ca
    cmp      r0, #1                   @ 020B05DC 010050e3
    strblt   r5, [sl, #0x3c]          @ 020B05E0 3c50cab5
    .thumb
loc_020B05E4:
    movs     r2, r1                   @ 020B05E4 0a00
    b        loc_020B092A             @ 020B05E6 a0e1
    .word    0xE2877001          @ 020B05E8
    .word    0xEB00014B          @ 020B05EC
    .word    0xE1A0000A          @ 020B05F0
    .word    0xEB0003C0          @ 020B05F4
    .word    0xE59A0040          @ 020B05F8
    .word    0xE0800009          @ 020B05FC
    .word    0xE58A8040          @ 020B0600
    .word    0xE0409008          @ 020B0604
    .word    0xEA000007          @ 020B0608
    .arm
loc_020B060C:
    ldr      r0, [sl, #0x40]          @ 020B060C 40009ae5
    add      r0, r0, sb               @ 020B0610 090080e0
    mov      sb, r4                   @ 020B0614 0490a0e1
    b        loc_020B0628             @ 020B0618 020000ea

@ ======================================================================
@ sub_020B061C  [arm]  addr=0x020B061C size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B061C:
    .arm
    ldr      r0, [sl, #0x40]          @ 020B061C 40009ae5
    add      r0, r0, sb               @ 020B0620 090080e0
    mov      sb, fp                   @ 020B0624 0b90a0e1
loc_020B0628:
    str      r0, [sl, #0x40]          @ 020B0628 40008ae5
    cmp      sb, #0                   @ 020B062C 000059e3
    bgt      loc_020B0588             @ 020B0630 d4ffffca

@ ======================================================================
@ sub_020B0634  [arm]  addr=0x020B0634 size=0x1C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0634:
    .arm
    ldr      r1, [sl, #0x40]          @ 020B0634 40109ae5
    ldr      r0, [pc, #0xc]           @ 020B0638 0c009fe5
    cmp      r1, r0                   @ 020B063C 000051e1
    strhi    r0, [sl, #0x40]          @ 020B0640 40008a85
    mov      r0, r7                   @ 020B0644 0700a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020B0648 f88fbde8
    .word    0x000F423F          @ 020B064C

@ ======================================================================
@ sub_020B0650  [arm]  addr=0x020B0650 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CF768, sub_020B0510
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B0650:
    .arm
    push     {r3, r4, r5, lr}         @ 020B0650 38402de9
    mov      r5, r0                   @ 020B0654 0050a0e1
    ldr      r4, [r5, #0x40]          @ 020B0658 404095e5
    mov      r0, r1                   @ 020B065C 0100a0e1
    bl       sub_020CF768             @ 020B0660 407c00eb
    sub      r1, r0, r4               @ 020B0664 041040e0
    cmp      r1, #0                   @ 020B0668 000051e3
    movle    r0, #0                   @ 020B066C 0000a0d3
    pople    {r3, r4, r5, pc}         @ 020B0670 3880bdd8
    mov      r0, r5                   @ 020B0674 0500a0e1
    bl       sub_020B0510             @ 020B0678 a4ffffeb
    pop      {r3, r4, r5, pc}         @ 020B067C 3880bde8

@ ======================================================================
@ sub_020B0680  [arm]  addr=0x020B0680 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020B06D4, sub_020B0D54
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B0680:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020B0680 f0412de9
    mov      r8, r0                   @ 020B0684 0080a0e1
    ldrsh    r0, [r8, #0xc]           @ 020B0688 fc00d8e1
    mov      r7, r1                   @ 020B068C 0170a0e1
    bl       species_get_info         @ 020B0690 50f0ffeb
    mov      r4, r0                   @ 020B0694 0040a0e1
    mov      r0, r7                   @ 020B0698 0700a0e1
    bl       species_get_info         @ 020B069C 4df0ffeb
    mov      r5, r0                   @ 020B06A0 0050a0e1
    ldr      r1, [r5]                 @ 020B06A4 001095e5
    ldr      r0, [r4]                 @ 020B06A8 000094e5
    ldrsb    r1, [r1, #2]             @ 020B06AC d210d1e1
    ldrsb    r0, [r0, #2]             @ 020B06B0 d200d0e1
    sub      r6, r1, r0               @ 020B06B4 006041e0
    cmp      r6, #0                   @ 020B06B8 000056e3
    ble      sub_020B06D4             @ 020B06BC 040000da
    mov      r0, r8                   @ 020B06C0 0800a0e1
    mov      r1, r4                   @ 020B06C4 0410a0e1
    mov      r2, r5                   @ 020B06C8 0520a0e1
    bl       sub_020B0D54             @ 020B06CC a00100eb
    b        loc_020B06E8             @ 020B06D0 040000ea

@ ======================================================================
@ sub_020B06D4  [arm]  addr=0x020B06D4 size=0x7C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B0F98, sub_020B0A08
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B06D4:
    .arm
    bge      loc_020B06E8             @ 020B06D4 030000aa
    mov      r0, r8                   @ 020B06D8 0800a0e1
    mov      r1, r4                   @ 020B06DC 0410a0e1
    mov      r2, r5                   @ 020B06E0 0520a0e1
    bl       sub_020B0F98             @ 020B06E4 2b0200eb
loc_020B06E8:
    strh     r7, [r8, #0xc]           @ 020B06E8 bc70c8e1
    ldr      r0, [r5]                 @ 020B06EC 000095e5
    ldrh     r0, [r0, #0x12]          @ 020B06F0 b201d0e1
    lsl      r0, r0, #0x10            @ 020B06F4 0008a0e1
    lsr      r0, r0, #0x1a            @ 020B06F8 200da0e1
    bl       sub_020B0A08             @ 020B06FC c10000eb
    cmp      r6, #0                   @ 020B0700 000056e3
    ldrsh    r2, [r8, #0x36]          @ 020B0704 f623d8e1
    rsblt    r6, r6, #0               @ 020B0708 006066b2
    strb     r0, [r8, #0x20]          @ 020B070C 2000c8e5
    lsl      r0, r6, #0x10            @ 020B0710 0608a0e1
    add      r0, r2, r0, asr #16      @ 020B0714 400882e0
    strh     r0, [r8, #0x36]          @ 020B0718 b603c8e1
    ldrsh    r1, [r8, #0x38]          @ 020B071C f813d8e1
    ldrsh    r0, [r8, #0x36]          @ 020B0720 f603d8e1
    cmp      r0, r1                   @ 020B0724 010050e1
    strhgt   r1, [r8, #0x36]          @ 020B0728 b613c8c1
    bgt      loc_020B073C             @ 020B072C 020000ca
    cmp      r0, #0                   @ 020B0730 000050e3
    movlt    r0, #0                   @ 020B0734 0000a0b3
    strhlt   r0, [r8, #0x36]          @ 020B0738 b603c8b1
loc_020B073C:
    mov      r0, #1                   @ 020B073C 0100a0e3
    mov      r1, #0                   @ 020B0740 0010a0e3
    strb     r0, [r8, #0x3c]          @ 020B0744 3c00c8e5
    str      r1, [r8, #0x40]          @ 020B0748 401088e5
    pop      {r4, r5, r6, r7, r8, pc} @ 020B074C f081bde8

@ ======================================================================
@ sub_020B0750  [arm]  addr=0x020B0750 size=0x38  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0750:
    .arm
    ldrsb    r2, [r0, #0x3a]          @ 020B0750 da23d0e1
    lsl      r1, r1, #0x18            @ 020B0754 011ca0e1
    add      r1, r2, r1, asr #24      @ 020B0758 411c82e0
    strb     r1, [r0, #0x3a]          @ 020B075C 3a10c0e5
    ldrsb    r1, [r0, #0x3a]          @ 020B0760 da13d0e1
    cmp      r1, #0x64                @ 020B0764 640051e3
    movge    r1, #0x64                @ 020B0768 6410a0a3
    strbge   r1, [r0, #0x3a]          @ 020B076C 3a10c0a5
    bge      loc_020B0780             @ 020B0770 020000aa
    cmp      r1, #1                   @ 020B0774 010051e3
    movle    r1, #1                   @ 020B0778 0110a0d3
    strble   r1, [r0, #0x3a]          @ 020B077C 3a10c0d5
loc_020B0780:
    ldrsb    r0, [r0, #0x3a]          @ 020B0780 da03d0e1
    bx       lr                       @ 020B0784 1eff2fe1

@ ======================================================================
@ sub_020B0788  [arm]  addr=0x020B0788 size=0x1F0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B0AE0
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B0788:
    .arm
    push     {r4, r5, r6, lr}         @ 020B0788 70402de9
    mov      r6, r0                   @ 020B078C 0060a0e1
    mov      r5, r1                   @ 020B0790 0150a0e1
    ldrsb    r0, [r6, #0x3c]          @ 020B0794 dc03d6e1
    ldrsb    r1, [r5, #0x3c]          @ 020B0798 dc13d5e1
    ldrsh    r2, [r6, #0x2a]          @ 020B079C fa22d6e1
    ldrsh    r3, [r5, #0x2a]          @ 020B07A0 fa32d5e1
    mov      r4, #1                   @ 020B07A4 0140a0e3
    bl       sub_020B0AE0             @ 020B07A8 cc0000eb
    ldrsh    r2, [r6, #0x2a]          @ 020B07AC fa22d6e1
    lsl      r0, r0, #0x10            @ 020B07B0 0008a0e1
    ldr      r1, [pc, #0x1b4]         @ 020B07B4 b4119fe5
    add      r0, r2, r0, asr #16      @ 020B07B8 400882e0
    strh     r0, [r6, #0x2a]          @ 020B07BC ba02c6e1
    ldrsh    r0, [r6, #0x2a]          @ 020B07C0 fa02d6e1
    cmp      r0, r1                   @ 020B07C4 010050e1
    strhgt   r1, [r6, #0x2a]          @ 020B07C8 ba12c6c1
    bgt      loc_020B07D8             @ 020B07CC 010000ca
    cmp      r0, #1                   @ 020B07D0 010050e3
    strhlt   r4, [r6, #0x2a]          @ 020B07D4 ba42c6b1
loc_020B07D8:
    ldrsh    ip, [r6, #0x2a]          @ 020B07D8 fac2d6e1
    ldrsb    r0, [r6, #0x3c]          @ 020B07DC dc03d6e1
    ldrsb    r1, [r5, #0x3c]          @ 020B07E0 dc13d5e1
    ldrsh    r2, [r6, #0x2e]          @ 020B07E4 fe22d6e1
    ldrsh    r3, [r5, #0x2e]          @ 020B07E8 fe32d5e1
    strh     ip, [r6, #0x28]          @ 020B07EC b8c2c6e1
    bl       sub_020B0AE0             @ 020B07F0 ba0000eb
    ldrsh    r2, [r6, #0x2e]          @ 020B07F4 fe22d6e1
    lsl      r0, r0, #0x10            @ 020B07F8 0008a0e1
    ldr      r1, [pc, #0x16c]         @ 020B07FC 6c119fe5
    add      r0, r2, r0, asr #16      @ 020B0800 400882e0
    strh     r0, [r6, #0x2e]          @ 020B0804 be02c6e1
    ldrsh    r0, [r6, #0x2e]          @ 020B0808 fe02d6e1
    cmp      r0, r1                   @ 020B080C 010050e1
    strhgt   r1, [r6, #0x2e]          @ 020B0810 be12c6c1
    bgt      loc_020B0820             @ 020B0814 010000ca
    cmp      r0, #1                   @ 020B0818 010050e3
    strhlt   r4, [r6, #0x2e]          @ 020B081C be42c6b1
loc_020B0820:
    ldrsh    ip, [r6, #0x2e]          @ 020B0820 fec2d6e1
    ldrsb    r0, [r6, #0x3c]          @ 020B0824 dc03d6e1
    ldrsb    r1, [r5, #0x3c]          @ 020B0828 dc13d5e1
    ldrsh    r2, [r6, #0x30]          @ 020B082C f023d6e1
    ldrsh    r3, [r5, #0x30]          @ 020B0830 f033d5e1
    strh     ip, [r6, #0x2c]          @ 020B0834 bcc2c6e1
    bl       sub_020B0AE0             @ 020B0838 a80000eb
    ldrsh    r2, [r6, #0x30]          @ 020B083C f023d6e1
    lsl      r0, r0, #0x10            @ 020B0840 0008a0e1
    ldr      r1, [pc, #0x128]         @ 020B0844 28119fe5
    add      r0, r2, r0, asr #16      @ 020B0848 400882e0
    strh     r0, [r6, #0x30]          @ 020B084C b003c6e1
    ldrsh    r0, [r6, #0x30]          @ 020B0850 f003d6e1
    cmp      r0, r1                   @ 020B0854 010050e1
    strhgt   r1, [r6, #0x30]          @ 020B0858 b013c6c1
    bgt      loc_020B0868             @ 020B085C 010000ca
    cmp      r0, #1                   @ 020B0860 010050e3
    strhlt   r4, [r6, #0x30]          @ 020B0864 b043c6b1
loc_020B0868:
    ldrsb    r0, [r6, #0x3c]          @ 020B0868 dc03d6e1
    ldrsb    r1, [r5, #0x3c]          @ 020B086C dc13d5e1
    ldrsh    r2, [r6, #0x32]          @ 020B0870 f223d6e1
    ldrsh    r3, [r5, #0x32]          @ 020B0874 f233d5e1
    bl       sub_020B0AE0             @ 020B0878 980000eb
    ldrsh    r2, [r6, #0x32]          @ 020B087C f223d6e1
    lsl      r0, r0, #0x10            @ 020B0880 0008a0e1
    ldr      r1, [pc, #0xe8]          @ 020B0884 e8109fe5
    add      r0, r2, r0, asr #16      @ 020B0888 400882e0
    strh     r0, [r6, #0x32]          @ 020B088C b203c6e1
    ldrsh    r0, [r6, #0x32]          @ 020B0890 f203d6e1
    cmp      r0, r1                   @ 020B0894 010050e1
    strhgt   r1, [r6, #0x32]          @ 020B0898 b213c6c1
    bgt      loc_020B08A8             @ 020B089C 010000ca
    cmp      r0, #1                   @ 020B08A0 010050e3
    strhlt   r4, [r6, #0x32]          @ 020B08A4 b243c6b1
loc_020B08A8:
    ldrsb    r0, [r6, #0x3c]          @ 020B08A8 dc03d6e1
    .thumb
loc_020B08AC:
    asrs     r4, r3, #0xf             @ 020B08AC dc13
    b        loc_020B0C5C             @ 020B08AE d5e1
    .word    0xE1D623F4          @ 020B08B0
    .word    0xE1D533F4          @ 020B08B4
    .word    0xEB000088          @ 020B08B8
    .word    0xE1D623F4          @ 020B08BC
    .word    0xE1A00800          @ 020B08C0
    .word    0xE59F10A8          @ 020B08C4
    .word    0xE0820840          @ 020B08C8
    .word    0xE1C603B4          @ 020B08CC
    .word    0xE1D603F4          @ 020B08D0
    .word    0xE1500001          @ 020B08D4
    .word    0xC1C613B4          @ 020B08D8
    .word    0xCA000001          @ 020B08DC
    .word    0xE3500001          @ 020B08E0
    .word    0xB1C643B4          @ 020B08E4
    .word    0xE1D600FC          @ 020B08E8
    .word    0xEBFFEFB9          @ 020B08EC
    .word    0xE1A04000          @ 020B08F0
    .word    0xE1D500FC          @ 020B08F4
    .word    0xEBFFEFB6          @ 020B08F8
    .word    0xE5943000          @ 020B08FC
    .word    0xE5902000          @ 020B0900
    .word    0xE1D310D2          @ 020B0904
    .word    0xE1D200D2          @ 020B0908
    .word    0xE3A04000          @ 020B090C
    .word    0xE1510000          @ 020B0910
    .word    0xE1D310D3          @ 020B0914
    .word    0xE1D200D3          @ 020B0918
    .word    0x02844005          @ 020B091C
    .word    0xE1510000          @ 020B0920
    .word    0xE1D310D4          @ 020B0924
    .hword   0x00D4              @ 020B0928
loc_020B092A:
    b        loc_020B0CD2             @ 020B092A d2e1
    .word    0x02844005          @ 020B092C
    .word    0xE1510000          @ 020B0930
    .word    0x02844005          @ 020B0934
    .word    0xE1D613F8          @ 020B0938
    .word    0xE1A00804          @ 020B093C
    .word    0xE0810840          @ 020B0940
    .word    0xE1C603B8          @ 020B0944
    .word    0xE1D603F8          @ 020B0948
    .word    0xE35000FF          @ 020B094C
    .word    0xC3A000FF          @ 020B0950
    .word    0xC1C603B8          @ 020B0954
    .word    0xCA000002          @ 020B0958
    .word    0xE3500000          @ 020B095C
    .word    0xB3A00000          @ 020B0960
    .word    0xB1C603B8          @ 020B0964
    .word    0xE3A00001          @ 020B0968
    .word    0xE8BD8070          @ 020B096C
    .word    0x0000270F          @ 020B0970
    .word    0x000003E7          @ 020B0974

@ ======================================================================
@ sub_020B0978  [arm]  addr=0x020B0978 size=0x90  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info, sub_020B1214, sub_020B0A08
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0978:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B0978 f8402de9
    mov      r5, r0                   @ 020B097C 0050a0e1
    ldrsh    r0, [r5, #0xc]           @ 020B0980 fc00d5e1
    mov      r7, r1                   @ 020B0984 0170a0e1
    bl       species_get_info         @ 020B0988 92efffeb
    mov      r6, r0                   @ 020B098C 0060a0e1
    mov      r0, r7                   @ 020B0990 0700a0e1
    bl       species_get_info         @ 020B0994 8fefffeb
    mov      r4, r0                   @ 020B0998 0040a0e1
    mov      r0, r5                   @ 020B099C 0500a0e1
    mov      r1, r6                   @ 020B09A0 0610a0e1
    mov      r2, r4                   @ 020B09A4 0420a0e1
    bl       sub_020B1214             @ 020B09A8 190200eb
    strh     r7, [r5, #0xc]           @ 020B09AC bc70c5e1
    ldr      r0, [r4]                 @ 020B09B0 000094e5
    ldrh     r0, [r0, #0x12]          @ 020B09B4 b201d0e1
    lsl      r0, r0, #0x10            @ 020B09B8 0008a0e1
    lsr      r0, r0, #0x1a            @ 020B09BC 200da0e1
    bl       sub_020B0A08             @ 020B09C0 100000eb
    mov      r3, #0                   @ 020B09C4 0030a0e3
    ldr      r1, [r5, #0x24]          @ 020B09C8 241095e5
    strb     r0, [r5, #0x20]          @ 020B09CC 2000c5e5
    bic      r0, r1, #1               @ 020B09D0 0100c1e3
    str      r0, [r5, #0x24]          @ 020B09D4 240085e5
    mov      r0, #1                   @ 020B09D8 0100a0e3
    strb     r0, [r5, #0x3c]          @ 020B09DC 3c00c5e5
    str      r3, [r5, #0x40]          @ 020B09E0 403085e5
    ldr      r2, [r4]                 @ 020B09E4 002094e5
    sub      r1, r3, #1               @ 020B09E8 011043e2
    ldrsh    r2, [r2, #0x1e]          @ 020B09EC fe21d2e1
    strh     r2, [r5, #0x46]          @ 020B09F0 b624c5e1
    strb     r3, [r5, #0x21]          @ 020B09F4 2130c5e5
    strh     r1, [r5, #0x48]          @ 020B09F8 b814c5e1
    strh     r1, [r5, #0x4a]          @ 020B09FC ba14c5e1
    strh     r1, [r5, #0x4c]          @ 020B0A00 bc14c5e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020B0A04 f880bde8

@ ======================================================================
@ sub_020B0A08  [arm]  addr=0x020B0A08 size=0xD8  category=unknown
@   - Contains a loop
@   - Calls: sub_020791F4, event_flag_test, event_flag_clear
@   - Called from 3 known site(s)
@ ======================================================================
sub_020B0A08:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B0A08 f84f2de9
    mvn      sb, #0                   @ 020B0A0C 0090e0e3
    mov      sl, r0                   @ 020B0A10 00a0a0e1
    mov      r4, sb                   @ 020B0A14 0940a0e1
    mov      r5, #0                   @ 020B0A18 0050a0e3
    mov      r6, #0xc8                @ 020B0A1C c860a0e3
    mov      fp, #0xc9                @ 020B0A20 c9b0a0e3
    mov      r8, #6                   @ 020B0A24 0680a0e3
    mov      r7, #1                   @ 020B0A28 0170a0e3
loc_020B0A2C:
    mov      r0, r8                   @ 020B0A2C 0800a0e1
    bl       sub_020791F4             @ 020B0A30 ef21ffeb
    tst      sl, r7, lsl r0           @ 020B0A34 17001ae1
    lslne    r0, r0, #0x18            @ 020B0A38 000ca011
    asrne    sb, r0, #0x18            @ 020B0A3C 409ca011
    mov      r0, r6                   @ 020B0A40 0600a0e1
    bl       event_flag_test          @ 020B0A44 a4f1ffeb
    cmp      r0, #0                   @ 020B0A48 000050e3
    movne    sb, r5                   @ 020B0A4C 0590a011
    mov      r0, fp                   @ 020B0A50 0b00a0e1
    bl       event_flag_test          @ 020B0A54 a0f1ffeb
    cmp      r0, #0                   @ 020B0A58 000050e3
    movne    sb, #1                   @ 020B0A5C 0190a013
    mov      r0, #0xca                @ 020B0A60 ca00a0e3
    bl       event_flag_test          @ 020B0A64 9cf1ffeb
    cmp      r0, #0                   @ 020B0A68 000050e3
    movne    sb, #2                   @ 020B0A6C 0290a013
    mov      r0, #0xcb                @ 020B0A70 cb00a0e3
    bl       event_flag_test          @ 020B0A74 98f1ffeb
    cmp      r0, #0                   @ 020B0A78 000050e3
    movne    sb, #3                   @ 020B0A7C 0390a013
    mov      r0, #0xcc                @ 020B0A80 cc00a0e3
    bl       event_flag_test          @ 020B0A84 94f1ffeb
    cmp      r0, #0                   @ 020B0A88 000050e3
    movne    sb, #4                   @ 020B0A8C 0490a013
    mov      r0, #0xcd                @ 020B0A90 cd00a0e3
    bl       event_flag_test          @ 020B0A94 90f1ffeb
    cmp      r0, #0                   @ 020B0A98 000050e3
    movne    sb, #5                   @ 020B0A9C 0590a013
    cmp      sb, r4                   @ 020B0AA0 040059e1
    beq      loc_020B0A2C             @ 020B0AA4 e0ffff0a
    mov      r0, #0xc8                @ 020B0AA8 c800a0e3
    bl       event_flag_clear         @ 020B0AAC 7af1ffeb
    mov      r0, #0xc9                @ 020B0AB0 c900a0e3
    bl       event_flag_clear         @ 020B0AB4 78f1ffeb
    mov      r0, #0xca                @ 020B0AB8 ca00a0e3
    bl       event_flag_clear         @ 020B0ABC 76f1ffeb
    mov      r0, #0xcb                @ 020B0AC0 cb00a0e3
    bl       event_flag_clear         @ 020B0AC4 74f1ffeb
    mov      r0, #0xcc                @ 020B0AC8 cc00a0e3
    bl       event_flag_clear         @ 020B0ACC 72f1ffeb
    mov      r0, #0xcd                @ 020B0AD0 cd00a0e3
    bl       event_flag_clear         @ 020B0AD4 70f1ffeb
    mov      r0, sb                   @ 020B0AD8 0900a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020B0ADC f88fbde8

@ ======================================================================
@ sub_020B0AE0  [arm]  addr=0x020B0AE0 size=0x40  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0AE0:
    .arm
    push     {r3, lr}                 @ 020B0AE0 08402de9
    add      r2, r2, r3               @ 020B0AE4 032082e0
    add      r2, r2, #0x20            @ 020B0AE8 202082e2
    bic      r3, r2, #0x20            @ 020B0AEC 2030c2e3
    ldr      r2, [pc, #0x24]          @ 020B0AF0 24209fe5
    add      r0, r0, r1               @ 020B0AF4 010080e0
    add      r0, r0, #0xf             @ 020B0AF8 0f0080e2
    bic      lr, r0, #0xf             @ 020B0AFC 0fe0c0e3
    asr      r0, lr, #3               @ 020B0B00 ce01a0e1
    smull    r1, ip, r2, r3           @ 020B0B04 9213cce0
    lsr      r1, r3, #0x1f            @ 020B0B08 a31fa0e1
    add      r0, lr, r0, lsr #28      @ 020B0B0C 200e8ee0
    add      ip, r1, ip, asr #3       @ 020B0B10 ccc181e0
    add      r0, ip, r0, asr #4       @ 020B0B14 40028ce0
    pop      {r3, pc}                 @ 020B0B18 0880bde8
    .word    0x3E0F83E1          @ 020B0B1C

@ ======================================================================
@ sub_020B0B20  [arm]  addr=0x020B0B20 size=0x234  category=unknown
@   - Uses multiply instructions
@   - Calls: species_get_info, sub_020CF848, sub_020791F4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B0B20:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020B0B20 f8432de9
    mov      r8, r0                   @ 020B0B24 0080a0e1
    ldrsh    r0, [r8, #0xc]           @ 020B0B28 fc00d8e1
    mov      r6, #1                   @ 020B0B2C 0160a0e3
    bl       species_get_info         @ 020B0B30 28efffeb
    mov      r7, r0                   @ 020B0B34 0070a0e1
    ldr      r0, [r7]                 @ 020B0B38 000097e5
    mov      r1, #0                   @ 020B0B3C 0010a0e3
    ldrh     r0, [r0, #0x12]          @ 020B0B40 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0B44 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0B48 a00ea0e1
    bl       sub_020CF848             @ 020B0B4C 3d7b00eb
    mov      r4, r0                   @ 020B0B50 0040a0e1
    ldrb     r0, [r4, #1]             @ 020B0B54 0100d4e5
    bl       sub_020791F4             @ 020B0B58 a521ffeb
    ldrb     r1, [r4]                 @ 020B0B5C 0010d4e5
    ldr      r4, [pc, #0x1e0]         @ 020B0B60 e0419fe5
    ldrsh    r2, [r8, #0x2a]          @ 020B0B64 fa22d8e1
    add      r1, r1, r0               @ 020B0B68 001081e0
    lsr      r0, r1, #0x1f            @ 020B0B6C a10fa0e1
    smull    r1, r3, r4, r1           @ 020B0B70 9411c3e0
    add      r3, r0, r3, asr #2       @ 020B0B74 433180e0
    lsl      r0, r3, #0x10            @ 020B0B78 0308a0e1
    add      r0, r2, r0, asr #16      @ 020B0B7C 400882e0
    strh     r0, [r8, #0x2a]          @ 020B0B80 ba02c8e1
    ldrsh    r1, [r8, #0x2a]          @ 020B0B84 fa12d8e1
    ldr      r0, [pc, #0x1bc]         @ 020B0B88 bc019fe5
    cmp      r1, r0                   @ 020B0B8C 000051e1
    strhgt   r0, [r8, #0x2a]          @ 020B0B90 ba02c8c1
    bgt      loc_020B0BA0             @ 020B0B94 010000ca
    cmp      r1, #1                   @ 020B0B98 010051e3
    strhlt   r6, [r8, #0x2a]          @ 020B0B9C ba62c8b1
loc_020B0BA0:
    ldrsh    r0, [r8, #0x2a]          @ 020B0BA0 fa02d8e1
    mov      r1, r6                   @ 020B0BA4 0610a0e1
    strh     r0, [r8, #0x28]          @ 020B0BA8 b802c8e1
    ldr      r0, [r7]                 @ 020B0BAC 000097e5
    ldrh     r0, [r0, #0x12]          @ 020B0BB0 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0BB4 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0BB8 a00ea0e1
    bl       sub_020CF848             @ 020B0BBC 217b00eb
    mov      r5, r0                   @ 020B0BC0 0050a0e1
    ldrb     r0, [r5, #1]             @ 020B0BC4 0100d5e5
    bl       sub_020791F4             @ 020B0BC8 8921ffeb
    ldrb     r1, [r5]                 @ 020B0BCC 0010d5e5
    ldrsh    r2, [r8, #0x2e]          @ 020B0BD0 fe22d8e1
    add      r1, r1, r0               @ 020B0BD4 001081e0
    lsr      r0, r1, #0x1f            @ 020B0BD8 a10fa0e1
    smull    r1, r3, r4, r1           @ 020B0BDC 9411c3e0
    add      r3, r0, r3, asr #2       @ 020B0BE0 433180e0
    lsl      r0, r3, #0x10            @ 020B0BE4 0308a0e1
    add      r0, r2, r0, asr #16      @ 020B0BE8 400882e0
    strh     r0, [r8, #0x2e]          @ 020B0BEC be02c8e1
    ldrsh    r1, [r8, #0x2e]          @ 020B0BF0 fe12d8e1
    ldr      r0, [pc, #0x150]         @ 020B0BF4 50019fe5
    cmp      r1, r0                   @ 020B0BF8 000051e1
    strhgt   r0, [r8, #0x2e]          @ 020B0BFC be02c8c1
    bgt      loc_020B0C0C             @ 020B0C00 010000ca
    cmp      r1, #1                   @ 020B0C04 010051e3
    strhlt   r6, [r8, #0x2e]          @ 020B0C08 be62c8b1
loc_020B0C0C:
    ldrsh    r0, [r8, #0x2e]          @ 020B0C0C fe02d8e1
    mov      r1, #2                   @ 020B0C10 0210a0e3
    strh     r0, [r8, #0x2c]          @ 020B0C14 bc02c8e1
    ldr      r0, [r7]                 @ 020B0C18 000097e5
    ldrh     r0, [r0, #0x12]          @ 020B0C1C b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0C20 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0C24 a00ea0e1
    bl       sub_020CF848             @ 020B0C28 067b00eb
    mov      r5, r0                   @ 020B0C2C 0050a0e1
    ldrb     r0, [r5, #1]             @ 020B0C30 0100d5e5
    bl       sub_020791F4             @ 020B0C34 6e21ffeb
    ldrb     r1, [r5]                 @ 020B0C38 0010d5e5
    ldrsh    r2, [r8, #0x30]          @ 020B0C3C f023d8e1
    add      r1, r1, r0               @ 020B0C40 001081e0
    lsr      r0, r1, #0x1f            @ 020B0C44 a10fa0e1
    smull    r1, r3, r4, r1           @ 020B0C48 9411c3e0
    add      r3, r0, r3, asr #2       @ 020B0C4C 433180e0
    lsl      r0, r3, #0x10            @ 020B0C50 0308a0e1
    add      r0, r2, r0, asr #16      @ 020B0C54 400882e0
    strh     r0, [r8, #0x30]          @ 020B0C58 b003c8e1
    .thumb
loc_020B0C5C:
    asrs     r0, r6, #0xf             @ 020B0C5C f013
    b        loc_020B1012             @ 020B0C5E d8e1
    .word    0xE59F00E8          @ 020B0C60
    .word    0xE1510000          @ 020B0C64
    .word    0xC1C803B0          @ 020B0C68
    .word    0xCA000001          @ 020B0C6C
    .word    0xE3510001          @ 020B0C70
    .word    0xB1C863B0          @ 020B0C74
    .word    0xE5970000          @ 020B0C78
    .word    0xE3A05003          @ 020B0C7C
    .word    0xE1D001B2          @ 020B0C80
    .word    0xE1A01005          @ 020B0C84
    .word    0xE1A00E80          @ 020B0C88
    .word    0xE1A00EA0          @ 020B0C8C
    .word    0xEB007AEC          @ 020B0C90
    .word    0xE1A09000          @ 020B0C94
    .word    0xE5D90001          @ 020B0C98
    .word    0xEBFF2154          @ 020B0C9C
    .word    0xE5D91000          @ 020B0CA0
    .word    0xE1D823F2          @ 020B0CA4
    .word    0xE0811000          @ 020B0CA8
    .word    0xE1A00FA1          @ 020B0CAC
    .word    0xE0C31194          @ 020B0CB0
    .word    0xE0803143          @ 020B0CB4
    .word    0xE1A00803          @ 020B0CB8
    .word    0xE0820840          @ 020B0CBC
    .word    0xE1C803B2          @ 020B0CC0
    .word    0xE1D813F2          @ 020B0CC4
    .word    0xE2850FF9          @ 020B0CC8
    .word    0xE1510000          @ 020B0CCC
    .hword   0x03B2              @ 020B0CD0
loc_020B0CD2:
    stm      r1!, {r3, r6, r7}        @ 020B0CD2 c8c1
    movs     r1, r0                   @ 020B0CD4 0100
    .hword   0xCA00              @ 020B0CD6
    .word    0xE3510001          @ 020B0CD8
    .word    0xB1C863B2          @ 020B0CDC
    .word    0xE5970000          @ 020B0CE0
    .word    0xE3A01004          @ 020B0CE4
    .word    0xE1D001B2          @ 020B0CE8
    .word    0xE1A00E80          @ 020B0CEC
    .word    0xE1A00EA0          @ 020B0CF0
    .word    0xEB007AD3          @ 020B0CF4
    .word    0xE1A05000          @ 020B0CF8
    .hword   0x0001              @ 020B0CFC
loc_020B0CFE:
    b        loc_020B08AC             @ 020B0CFE d5e5
    .word    0xEBFF213B          @ 020B0D00
    .word    0xE5D51000          @ 020B0D04
    .word    0xE1D823F4          @ 020B0D08
    .word    0xE0811000          @ 020B0D0C
    .word    0xE1A00FA1          @ 020B0D10
    .word    0xE0C31194          @ 020B0D14
    .word    0xE0803143          @ 020B0D18
    .word    0xE1A00803          @ 020B0D1C
    .word    0xE0820840          @ 020B0D20
    .word    0xE1C803B4          @ 020B0D24
    .word    0xE1D813F4          @ 020B0D28
    .word    0xE59F001C          @ 020B0D2C
    .word    0xE1510000          @ 020B0D30
    .word    0xC1C803B4          @ 020B0D34
    .word    0xC8BD83F8          @ 020B0D38
    .word    0xE3510001          @ 020B0D3C
    .word    0xB1C863B4          @ 020B0D40
    .word    0xE8BD83F8          @ 020B0D44
    .word    0x66666667          @ 020B0D48
    .word    0x0000270F          @ 020B0D4C
    .word    0x000003E7          @ 020B0D50

@ ======================================================================
@ sub_020B0D54  [arm]  addr=0x020B0D54 size=0x232  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CF7AC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0D54:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B0D54 f8402de9
    mov      r6, r2                   @ 020B0D58 0260a0e1
    ldr      r1, [r6]                 @ 020B0D5C 001096e5
    mov      r7, r0                   @ 020B0D60 0070a0e1
    ldrh     r0, [r1, #0x12]          @ 020B0D64 b201d1e1
    mov      r1, #0                   @ 020B0D68 0010a0e3
    mov      r5, #1                   @ 020B0D6C 0150a0e3
    lsl      r0, r0, #0x1d            @ 020B0D70 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0D74 a00ea0e1
    bl       sub_020CF7AC             @ 020B0D78 8b7a00eb
    ldrsh    r1, [r7, #0x2a]          @ 020B0D7C fa12d7e1
    ldr      r4, [pc, #0x204]         @ 020B0D80 04429fe5
    ldr      r2, [r6]                 @ 020B0D84 002096e5
    mul      r3, r1, r0               @ 020B0D88 910003e0
    lsr      r0, r3, #0x1f            @ 020B0D8C a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0D90 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0D94 c33280e0
    strh     r3, [r7, #0x2a]          @ 020B0D98 ba32c7e1
    ldrsh    r1, [r2, #6]             @ 020B0D9C f610d2e1
    ldrsh    r0, [r7, #0x2a]          @ 020B0DA0 fa02d7e1
    cmp      r0, r1                   @ 020B0DA4 010050e1
    strhlt   r1, [r7, #0x2a]          @ 020B0DA8 ba12c7b1
    ldrsh    r1, [r7, #0x2a]          @ 020B0DAC fa12d7e1
    ldr      r0, [pc, #0x1d8]         @ 020B0DB0 d8019fe5
    cmp      r1, r0                   @ 020B0DB4 000051e1
    strhgt   r0, [r7, #0x2a]          @ 020B0DB8 ba02c7c1
    bgt      loc_020B0DC8             @ 020B0DBC 010000ca
    cmp      r1, #1                   @ 020B0DC0 010051e3
    strhlt   r5, [r7, #0x2a]          @ 020B0DC4 ba52c7b1
loc_020B0DC8:
    ldrsh    r2, [r7, #0x2a]          @ 020B0DC8 fa22d7e1
    ldr      r0, [r6]                 @ 020B0DCC 000096e5
    mov      r1, #1                   @ 020B0DD0 0110a0e3
    strh     r2, [r7, #0x28]          @ 020B0DD4 b822c7e1
    ldrh     r0, [r0, #0x12]          @ 020B0DD8 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0DDC 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0DE0 a00ea0e1
    bl       sub_020CF7AC             @ 020B0DE4 707a00eb
    ldrsh    r1, [r7, #0x2e]          @ 020B0DE8 fe12d7e1
    ldr      r2, [r6]                 @ 020B0DEC 002096e5
    mul      r3, r1, r0               @ 020B0DF0 910003e0
    lsr      r0, r3, #0x1f            @ 020B0DF4 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0DF8 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0DFC c33280e0
    strh     r3, [r7, #0x2e]          @ 020B0E00 be32c7e1
    ldrsh    r1, [r2, #8]             @ 020B0E04 f810d2e1
    ldrsh    r0, [r7, #0x2e]          @ 020B0E08 fe02d7e1
    cmp      r0, r1                   @ 020B0E0C 010050e1
    strhlt   r1, [r7, #0x2e]          @ 020B0E10 be12c7b1
    ldrsh    r1, [r7, #0x2e]          @ 020B0E14 fe12d7e1
    ldr      r0, [pc, #0x170]         @ 020B0E18 70019fe5
    cmp      r1, r0                   @ 020B0E1C 000051e1
    strhgt   r0, [r7, #0x2e]          @ 020B0E20 be02c7c1
    bgt      loc_020B0E30             @ 020B0E24 010000ca
    cmp      r1, #1                   @ 020B0E28 010051e3
    strhlt   r5, [r7, #0x2e]          @ 020B0E2C be52c7b1
loc_020B0E30:
    ldrsh    r2, [r7, #0x2e]          @ 020B0E30 fe22d7e1
    ldr      r0, [r6]                 @ 020B0E34 000096e5
    mov      r1, #2                   @ 020B0E38 0210a0e3
    strh     r2, [r7, #0x2c]          @ 020B0E3C bc22c7e1
    ldrh     r0, [r0, #0x12]          @ 020B0E40 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0E44 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0E48 a00ea0e1
    bl       sub_020CF7AC             @ 020B0E4C 567a00eb
    ldrsh    r1, [r7, #0x30]          @ 020B0E50 f013d7e1
    ldr      r2, [r6]                 @ 020B0E54 002096e5
    mul      r3, r1, r0               @ 020B0E58 910003e0
    lsr      r0, r3, #0x1f            @ 020B0E5C a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0E60 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0E64 c33280e0
    strh     r3, [r7, #0x30]          @ 020B0E68 b033c7e1
    ldrsh    r1, [r2, #0xa]           @ 020B0E6C fa10d2e1
    ldrsh    r0, [r7, #0x30]          @ 020B0E70 f003d7e1
    cmp      r0, r1                   @ 020B0E74 010050e1
    strhlt   r1, [r7, #0x30]          @ 020B0E78 b013c7b1
    ldrsh    r1, [r7, #0x30]          @ 020B0E7C f013d7e1
    ldr      r0, [pc, #0x10c]         @ 020B0E80 0c019fe5
    cmp      r1, r0                   @ 020B0E84 000051e1
    strhgt   r0, [r7, #0x30]          @ 020B0E88 b003c7c1
    bgt      loc_020B0E98             @ 020B0E8C 010000ca
    cmp      r1, #1                   @ 020B0E90 010051e3
    strhlt   r5, [r7, #0x30]          @ 020B0E94 b053c7b1
loc_020B0E98:
    ldr      r0, [r6]                 @ 020B0E98 000096e5
    mov      r1, #3                   @ 020B0E9C 0310a0e3
    ldrh     r0, [r0, #0x12]          @ 020B0EA0 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0EA4 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0EA8 a00ea0e1
    bl       sub_020CF7AC             @ 020B0EAC 3e7a00eb
    ldrsh    r1, [r7, #0x32]          @ 020B0EB0 f213d7e1
    ldr      r2, [r6]                 @ 020B0EB4 002096e5
    mul      r3, r1, r0               @ 020B0EB8 910003e0
    lsr      r0, r3, #0x1f            @ 020B0EBC a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0EC0 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0EC4 c33280e0
    strh     r3, [r7, #0x32]          @ 020B0EC8 b233c7e1
    ldrsh    r1, [r2, #0xc]           @ 020B0ECC fc10d2e1
    ldrsh    r0, [r7, #0x32]          @ 020B0ED0 f203d7e1
    cmp      r0, r1                   @ 020B0ED4 010050e1
    strhlt   r1, [r7, #0x32]          @ 020B0ED8 b213c7b1
    ldrsh    r1, [r7, #0x32]          @ 020B0EDC f213d7e1
    ldr      r0, [pc, #0xac]          @ 020B0EE0 ac009fe5
    cmp      r1, r0                   @ 020B0EE4 000051e1
    strhgt   r0, [r7, #0x32]          @ 020B0EE8 b203c7c1
    bgt      loc_020B0EF8             @ 020B0EEC 010000ca
    cmp      r1, #1                   @ 020B0EF0 010051e3
    strhlt   r5, [r7, #0x32]          @ 020B0EF4 b253c7b1
loc_020B0EF8:
    ldr      r0, [r6]                 @ 020B0EF8 000096e5
    mov      r1, #4                   @ 020B0EFC 0410a0e3
    ldrh     r0, [r0, #0x12]          @ 020B0F00 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B0F04 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0F08 a00ea0e1
    bl       sub_020CF7AC             @ 020B0F0C 267a00eb
    ldrsh    r1, [r7, #0x34]          @ 020B0F10 f413d7e1
    ldr      r2, [r6]                 @ 020B0F14 002096e5
    mul      r3, r1, r0               @ 020B0F18 910003e0
    lsr      r0, r3, #0x1f            @ 020B0F1C a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0F20 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0F24 c33280e0
    strh     r3, [r7, #0x34]          @ 020B0F28 b433c7e1
    ldrsh    r1, [r2, #0xe]           @ 020B0F2C fe10d2e1
    ldrsh    r0, [r7, #0x34]          @ 020B0F30 f403d7e1
    cmp      r0, r1                   @ 020B0F34 010050e1
    strhlt   r1, [r7, #0x34]          @ 020B0F38 b413c7b1
    ldrsh    r1, [r7, #0x34]          @ 020B0F3C f413d7e1
    ldr      r0, [pc, #0x4c]          @ 020B0F40 4c009fe5
    cmp      r1, r0                   @ 020B0F44 000051e1
    strhgt   r0, [r7, #0x34]          @ 020B0F48 b403c7c1
    bgt      loc_020B0F58             @ 020B0F4C 010000ca
    cmp      r1, #1                   @ 020B0F50 010051e3
    strhlt   r5, [r7, #0x34]          @ 020B0F54 b453c7b1
loc_020B0F58:
    ldr      r1, [r6]                 @ 020B0F58 001096e5
    ldrsb    r0, [r7, #0x3d]          @ 020B0F5C dd03d7e1
    ldrsb    r1, [r1, #0x11]          @ 020B0F60 d111d1e1
    cmp      r0, r1                   @ 020B0F64 010050e1
    strblt   r1, [r7, #0x3d]          @ 020B0F68 3d10c7b5
    .thumb
    lsls     r5, r3, #0xf             @ 020B0F6C dd03
    b        loc_020B1320             @ 020B0F6E d7e1
    .word    0xE3500063          @ 020B0F70
    .word    0xC3A00063          @ 020B0F74
    .word    0xC5C7003D          @ 020B0F78
    .word    0xC8BD80F8          @ 020B0F7C
    .word    0xE3500001          @ 020B0F80
    .hword   0x503D              @ 020B0F84

@ ======================================================================
@ sub_020B0F86  [thumb]  addr=0x020B0F86 size=0x12  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B0F86:
    .thumb
    push     {r0, r1, r2, r6, r7, lr} @ 020B0F86 c7b5
    strh     r0, [r7, #6]             @ 020B0F88 f880
    pop.w    {r0, r1, r2, r3, r4, r8, sl, pc} @ 020B0F8A bde81f85
    .hword   0x51EB              @ 020B0F8E
    .word    0x0000270F          @ 020B0F90
    .word    0x000003E7          @ 020B0F94

@ ======================================================================
@ sub_020B0F98  [arm]  addr=0x020B0F98 size=0x216  category=unknown
@   - Uses multiply instructions
@   - Calls: sub_020CF7D8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B0F98:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B0F98 f8402de9
    mov      r6, r2                   @ 020B0F9C 0260a0e1
    ldr      r1, [r6]                 @ 020B0FA0 001096e5
    mov      r7, r0                   @ 020B0FA4 0070a0e1
    ldrh     r0, [r1, #0x12]          @ 020B0FA8 b201d1e1
    mov      r1, #0                   @ 020B0FAC 0010a0e3
    mov      r5, #1                   @ 020B0FB0 0150a0e3
    lsl      r0, r0, #0x1d            @ 020B0FB4 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B0FB8 a00ea0e1
    bl       sub_020CF7D8             @ 020B0FBC 057a00eb
    ldrsh    r1, [r7, #0x2a]          @ 020B0FC0 fa12d7e1
    ldr      r4, [pc, #0x23c]         @ 020B0FC4 3c429fe5
    ldr      r2, [r6]                 @ 020B0FC8 002096e5
    mul      r3, r1, r0               @ 020B0FCC 910003e0
    lsr      r0, r3, #0x1f            @ 020B0FD0 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B0FD4 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B0FD8 c33280e0
    strh     r3, [r7, #0x2a]          @ 020B0FDC ba32c7e1
    ldrsh    r1, [r2, #6]             @ 020B0FE0 f610d2e1
    ldrsh    r0, [r7, #0x2a]          @ 020B0FE4 fa02d7e1
    cmp      r0, r1                   @ 020B0FE8 010050e1
    strhlt   r1, [r7, #0x2a]          @ 020B0FEC ba12c7b1
    ldrsh    r1, [r7, #0x2a]          @ 020B0FF0 fa12d7e1
    ldr      r0, [pc, #0x210]         @ 020B0FF4 10029fe5
    cmp      r1, r0                   @ 020B0FF8 000051e1
    strhgt   r0, [r7, #0x2a]          @ 020B0FFC ba02c7c1
    bgt      loc_020B100C             @ 020B1000 010000ca
    cmp      r1, #1                   @ 020B1004 010051e3
    strhlt   r5, [r7, #0x2a]          @ 020B1008 ba52c7b1
loc_020B100C:
    ldrsh    r2, [r7, #0x2a]          @ 020B100C fa22d7e1
    ldr      r0, [r6]                 @ 020B1010 000096e5
    mov      r1, #1                   @ 020B1014 0110a0e3
    strh     r2, [r7, #0x28]          @ 020B1018 b822c7e1
    ldrh     r0, [r0, #0x12]          @ 020B101C b201d0e1
    lsl      r0, r0, #0x1d            @ 020B1020 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B1024 a00ea0e1
    bl       sub_020CF7D8             @ 020B1028 ea7900eb
    ldrsh    r1, [r7, #0x2e]          @ 020B102C fe12d7e1
    ldr      r2, [r6]                 @ 020B1030 002096e5
    mul      r3, r1, r0               @ 020B1034 910003e0
    lsr      r0, r3, #0x1f            @ 020B1038 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B103C 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B1040 c33280e0
    strh     r3, [r7, #0x2e]          @ 020B1044 be32c7e1
    ldrsh    r1, [r2, #8]             @ 020B1048 f810d2e1
    ldrsh    r0, [r7, #0x2e]          @ 020B104C fe02d7e1
    cmp      r0, r1                   @ 020B1050 010050e1
    strhlt   r1, [r7, #0x2e]          @ 020B1054 be12c7b1
    ldrsh    r1, [r7, #0x2e]          @ 020B1058 fe12d7e1
    ldr      r0, [pc, #0x1a8]         @ 020B105C a8019fe5
    cmp      r1, r0                   @ 020B1060 000051e1
    strhgt   r0, [r7, #0x2e]          @ 020B1064 be02c7c1
    bgt      loc_020B1074             @ 020B1068 010000ca
    cmp      r1, #1                   @ 020B106C 010051e3
    strhlt   r5, [r7, #0x2e]          @ 020B1070 be52c7b1
loc_020B1074:
    ldrsh    r2, [r7, #0x2e]          @ 020B1074 fe22d7e1
    ldr      r0, [r6]                 @ 020B1078 000096e5
    mov      r1, #2                   @ 020B107C 0210a0e3
    strh     r2, [r7, #0x2c]          @ 020B1080 bc22c7e1
    ldrh     r0, [r0, #0x12]          @ 020B1084 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B1088 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B108C a00ea0e1
    bl       sub_020CF7D8             @ 020B1090 d07900eb
    ldrsh    r1, [r7, #0x30]          @ 020B1094 f013d7e1
    ldr      r2, [r6]                 @ 020B1098 002096e5
    mul      r3, r1, r0               @ 020B109C 910003e0
    lsr      r0, r3, #0x1f            @ 020B10A0 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B10A4 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B10A8 c33280e0
    strh     r3, [r7, #0x30]          @ 020B10AC b033c7e1
    ldrsh    r1, [r2, #0xa]           @ 020B10B0 fa10d2e1
    ldrsh    r0, [r7, #0x30]          @ 020B10B4 f003d7e1
    cmp      r0, r1                   @ 020B10B8 010050e1
    strhlt   r1, [r7, #0x30]          @ 020B10BC b013c7b1
    ldrsh    r1, [r7, #0x30]          @ 020B10C0 f013d7e1
    ldr      r0, [pc, #0x144]         @ 020B10C4 44019fe5
    cmp      r1, r0                   @ 020B10C8 000051e1
    strhgt   r0, [r7, #0x30]          @ 020B10CC b003c7c1
    bgt      loc_020B10DC             @ 020B10D0 010000ca
    cmp      r1, #1                   @ 020B10D4 010051e3
    strhlt   r5, [r7, #0x30]          @ 020B10D8 b053c7b1
loc_020B10DC:
    ldr      r0, [r6]                 @ 020B10DC 000096e5
    mov      r1, #3                   @ 020B10E0 0310a0e3
    ldrh     r0, [r0, #0x12]          @ 020B10E4 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B10E8 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B10EC a00ea0e1
    bl       sub_020CF7D8             @ 020B10F0 b87900eb
    ldrsh    r1, [r7, #0x32]          @ 020B10F4 f213d7e1
    ldr      r2, [r6]                 @ 020B10F8 002096e5
    mul      r3, r1, r0               @ 020B10FC 910003e0
    lsr      r0, r3, #0x1f            @ 020B1100 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B1104 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B1108 c33280e0
    strh     r3, [r7, #0x32]          @ 020B110C b233c7e1
    ldrsh    r1, [r2, #0xc]           @ 020B1110 fc10d2e1
    ldrsh    r0, [r7, #0x32]          @ 020B1114 f203d7e1
    cmp      r0, r1                   @ 020B1118 010050e1
    strhlt   r1, [r7, #0x32]          @ 020B111C b213c7b1
    ldrsh    r1, [r7, #0x32]          @ 020B1120 f213d7e1
    ldr      r0, [pc, #0xe4]          @ 020B1124 e4009fe5
    cmp      r1, r0                   @ 020B1128 000051e1
    strhgt   r0, [r7, #0x32]          @ 020B112C b203c7c1
    bgt      loc_020B113C             @ 020B1130 010000ca
    cmp      r1, #1                   @ 020B1134 010051e3
    strhlt   r5, [r7, #0x32]          @ 020B1138 b253c7b1
loc_020B113C:
    ldr      r0, [r6]                 @ 020B113C 000096e5
    mov      r1, #4                   @ 020B1140 0410a0e3
    ldrh     r0, [r0, #0x12]          @ 020B1144 b201d0e1
    lsl      r0, r0, #0x1d            @ 020B1148 800ea0e1
    lsr      r0, r0, #0x1d            @ 020B114C a00ea0e1
    bl       sub_020CF7D8             @ 020B1150 a07900eb
    ldrsh    r1, [r7, #0x34]          @ 020B1154 f413d7e1
    ldr      r2, [r6]                 @ 020B1158 002096e5
    mul      r3, r1, r0               @ 020B115C 910003e0
    lsr      r0, r3, #0x1f            @ 020B1160 a30fa0e1
    smull    r1, r3, r4, r3           @ 020B1164 9413c3e0
    add      r3, r0, r3, asr #5       @ 020B1168 c33280e0
    strh     r3, [r7, #0x34]          @ 020B116C b433c7e1
    ldrsh    r1, [r2, #0xe]           @ 020B1170 fe10d2e1
    ldrsh    r0, [r7, #0x34]          @ 020B1174 f403d7e1
    cmp      r0, r1                   @ 020B1178 010050e1
    strhlt   r1, [r7, #0x34]          @ 020B117C b413c7b1
    ldrsh    r1, [r7, #0x34]          @ 020B1180 f413d7e1
    ldr      r0, [pc, #0x84]          @ 020B1184 84009fe5
    cmp      r1, r0                   @ 020B1188 000051e1
    .thumb
loc_020B118C:
    lsls     r4, r6, #0xe             @ 020B118C b403
    stm      r1!, {r0, r1, r2, r6, r7} @ 020B118E c7c1
    movs     r1, r0                   @ 020B1190 0100
    .hword   0xCA00              @ 020B1192
    .word    0xE3510001          @ 020B1194
    .word    0xB1C753B4          @ 020B1198
    .word    0xE5961000          @ 020B119C
    .word    0xE1D703DD          @ 020B11A0
    .word    0xE1D111D1          @ 020B11A4
    .word    0xE1500001          @ 020B11A8
    .hword   0x103D              @ 020B11AC

@ ======================================================================
@ thunk_020B11AE  [thumb]  addr=0x020B11AE size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020B11AE:
    .thumb
    push     {r0, r1, r2, r6, r7, lr} @ 020B11AE c7b5
    lsls     r5, r3, #0xf             @ 020B11B0 dd03
    b        loc_020B1564             @ 020B11B2 d7e1
    .word    0xE3500063          @ 020B11B4
    .word    0xC3A00063          @ 020B11B8
    .word    0xC5C7003D          @ 020B11BC
    .word    0xCA000001          @ 020B11C0
    .word    0xE3500001          @ 020B11C4
    .hword   0x503D              @ 020B11C8

@ ======================================================================
@ thunk_020B11CA  [thumb]  addr=0x020B11CA size=0x38  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020B11CA:
    .thumb
    push     {r0, r1, r2, r6, r7, lr} @ 020B11CA c7b5
    movs     r0, r0                   @ 020B11CC 0000
    b        loc_020B0CFE             @ 020B11CE 96e5
    .word    0xE1D000D2          @ 020B11D0
    .word    0xEB00798A          @ 020B11D4
    .word    0xE1D713DD          @ 020B11D8
    .word    0xE1A00C00          @ 020B11DC
    .word    0xE0810C40          @ 020B11E0
    .word    0xE5C7003D          @ 020B11E4
    .word    0xE1D703DD          @ 020B11E8
    .word    0xE3500063          @ 020B11EC
    .word    0xC3A00063          @ 020B11F0
    .word    0xC5C7003D          @ 020B11F4
    .word    0xC8BD80F8          @ 020B11F8
    .word    0xE3500001          @ 020B11FC
    .hword   0x503D              @ 020B1200

@ ======================================================================
@ sub_020B1202  [thumb]  addr=0x020B1202 size=0x12  category=unknown
@   - General logic (not yet identified)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B1202:
    .thumb
    push     {r0, r1, r2, r6, r7, lr} @ 020B1202 c7b5
    strh     r0, [r7, #6]             @ 020B1204 f880
    pop.w    {r0, r1, r2, r3, r4, r8, sl, pc} @ 020B1206 bde81f85
    .hword   0x51EB              @ 020B120A
    .word    0x0000270F          @ 020B120C
    .word    0x000003E7          @ 020B1210

@ ======================================================================
@ sub_020B1214  [arm]  addr=0x020B1214 size=0x23E  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1214:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, lr} @ 020B1214 f8432de9
    ldrsh    r3, [r0, #0x6a]          @ 020B1218 fa36d0e1
    ldrsh    r6, [r0, #0x2a]          @ 020B121C fa62d0e1
    ldr      r1, [pc, #0x298]         @ 020B1220 98129fe5
    add      r3, r3, r3, lsr #31      @ 020B1224 a33f83e0
    asr      r3, r3, #1               @ 020B1228 c330a0e1
    add      r3, r3, #0x1c4           @ 020B122C 713f83e2
    add      r4, r3, #0x800           @ 020B1230 024b83e2
    mul      r3, r4, r6               @ 020B1234 940603e0
    lsr      r5, r6, #0x1f            @ 020B1238 a65fa0e1
    smull    r6, sb, r1, r6           @ 020B123C 9166c9e0
    lsl      r7, r3, #2               @ 020B1240 0371a0e1
    ldr      r3, [pc, #0x278]         @ 020B1244 78329fe5
    lsr      r6, r7, #0x1f            @ 020B1248 a76fa0e1
    smull    r7, r8, r3, r7           @ 020B124C 9377c8e0
    add      r8, r6, r8, asr #12      @ 020B1250 488686e0
    add      sb, r5, sb, asr #1       @ 020B1254 c99085e0
    add      r5, sb, r8               @ 020B1258 085089e0
    strh     r5, [r0, #0x2a]          @ 020B125C ba52c0e1
    ldr      r6, [r2]                 @ 020B1260 006092e5
    ldrsh    r5, [r0, #0x2a]          @ 020B1264 fa52d0e1
    ldrsh    r6, [r6, #6]             @ 020B1268 f660d6e1
    mov      lr, #1                   @ 020B126C 01e0a0e3
    cmp      r5, r6                   @ 020B1270 060055e1
    strhlt   r6, [r0, #0x2a]          @ 020B1274 ba62c0b1
    ldrsh    r6, [r0, #0x2a]          @ 020B1278 fa62d0e1
    ldr      r5, [pc, #0x244]         @ 020B127C 44529fe5
    cmp      r6, r5                   @ 020B1280 050056e1
    strhgt   r5, [r0, #0x2a]          @ 020B1284 ba52c0c1
    .thumb
    movs     r1, r0                   @ 020B1288 0100
    .hword   0xCA00              @ 020B128A
    .word    0xE3560001          @ 020B128C
    .word    0xB1C0E2BA          @ 020B1290
    .word    0xE1D062FE          @ 020B1294
    .word    0xE1D0C2FA          @ 020B1298
    .word    0xE0050694          @ 020B129C
    .word    0xE1A07105          @ 020B12A0
    .word    0xE1A05FA6          @ 020B12A4
    .word    0xE0C96691          @ 020B12A8
    .word    0xE1A06FA7          @ 020B12AC
    .word    0xE0C87793          @ 020B12B0
    .word    0xE08590C9          @ 020B12B4
    .word    0xE0868648          @ 020B12B8
    .word    0xE0895008          @ 020B12BC
    .word    0xE1C052BE          @ 020B12C0
    .word    0xE5925000          @ 020B12C4
    .word    0xE1C0C2B8          @ 020B12C8
    .word    0xE1D560F8          @ 020B12CC
    .word    0xE1D052FE          @ 020B12D0
    .word    0xE1550006          @ 020B12D4
    .word    0xB1C062BE          @ 020B12D8
    .word    0xE1D062FE          @ 020B12DC
    .word    0xE59F51E0          @ 020B12E0
    .word    0xE1560005          @ 020B12E4
    .word    0xC1C052BE          @ 020B12E8
    .word    0xCA000001          @ 020B12EC
    .word    0xE3560001          @ 020B12F0
    .word    0xB1C0E2BE          @ 020B12F4
    .word    0xE1D063F0          @ 020B12F8
    .word    0xE1D0C2FE          @ 020B12FC
    .word    0xE0050694          @ 020B1300
    .word    0xE1A07105          @ 020B1304
    .word    0xE1A05FA6          @ 020B1308
    .word    0xE0C96691          @ 020B130C
    .word    0xE1A06FA7          @ 020B1310
    .word    0xE0C87793          @ 020B1314
    .word    0xE08590C9          @ 020B1318
    .word    0xE0868648          @ 020B131C
loc_020B1320:
    str      r0, [r1, r0]             @ 020B1320 0850
    b        loc_020B1438             @ 020B1322 89e0
    .word    0xE1C053B0          @ 020B1324
    .word    0xE5925000          @ 020B1328
    .word    0xE1C0C2BC          @ 020B132C
    .word    0xE1D560FA          @ 020B1330
    .word    0xE1D053F0          @ 020B1334
    .word    0xE1550006          @ 020B1338
    .word    0xB1C063B0          @ 020B133C
    .word    0xE1D063F0          @ 020B1340
    .word    0xE59F5180          @ 020B1344
    .word    0xE1560005          @ 020B1348
    .word    0xC1C053B0          @ 020B134C
    .word    0xCA000001          @ 020B1350
    .word    0xE3560001          @ 020B1354
    .word    0xB1C0E3B0          @ 020B1358
    .word    0xE1D063F2          @ 020B135C
    .word    0xE0050694          @ 020B1360
    .word    0xE1A07105          @ 020B1364
    .word    0xE1A05FA6          @ 020B1368
    .word    0xE0C86691          @ 020B136C
    .word    0xE1A06FA7          @ 020B1370
    .word    0xE0C7C793          @ 020B1374
    .word    0xE0867647          @ 020B1378
    .word    0xE08580C8          @ 020B137C
    .word    0xE0885007          @ 020B1380
    .word    0xE1C053B2          @ 020B1384
    .word    0xE5926000          @ 020B1388
    .word    0xE1D053F2          @ 020B138C
    .word    0xE1D660FC          @ 020B1390
    .word    0xE1550006          @ 020B1394
    .word    0xB1C063B2          @ 020B1398
    .word    0xE1D063F2          @ 020B139C
    .word    0xE59F5124          @ 020B13A0
    .word    0xE1560005          @ 020B13A4
    .word    0xC1C053B2          @ 020B13A8
    .word    0xCA000001          @ 020B13AC
    .word    0xE3560001          @ 020B13B0
    .hword   0xE3B2              @ 020B13B4
loc_020B13B6:
    cbz      r0, #0x20b13ea           @ 020B13B6 c0b1
    str      r4, [r6, #0x3c]          @ 020B13B8 f463
    b        loc_020B175E             @ 020B13BA d0e1
    .word    0xE0050694          @ 020B13BC
    .word    0xE1A07105          @ 020B13C0
    .word    0xE1A05FA6          @ 020B13C4
    .word    0xE0C86691          @ 020B13C8
    .word    0xE1A06FA7          @ 020B13CC
    .word    0xE0C7C793          @ 020B13D0
    .word    0xE0867647          @ 020B13D4
    .word    0xE08580C8          @ 020B13D8
    .word    0xE0885007          @ 020B13DC
    .word    0xE1C053B4          @ 020B13E0
    .word    0xE5926000          @ 020B13E4
    .word    0xE1D053F4          @ 020B13E8
    .word    0xE1D660FE          @ 020B13EC
    .word    0xE1550006          @ 020B13F0
    .word    0xB1C063B4          @ 020B13F4
    .word    0xE1D063F4          @ 020B13F8
    .word    0xE59F50C8          @ 020B13FC
    .word    0xE1560005          @ 020B1400
    .word    0xC1C053B4          @ 020B1404
    .word    0xCA000001          @ 020B1408
    .word    0xE3560001          @ 020B140C
    .word    0xB1C0E3B4          @ 020B1410
    .word    0xE1D073DD          @ 020B1414
    .word    0xE0050794          @ 020B1418
    .word    0xE1A06105          @ 020B141C
    .word    0xE0C85791          @ 020B1420
    .word    0xE1A0CFA7          @ 020B1424
    .word    0xE1A05FA6          @ 020B1428
    .word    0xE0C76693          @ 020B142C
    .word    0xE08C80C8          @ 020B1430
    .word    0xE0857647          @ 020B1434
loc_020B1438:
    str      r7, [r0, r0]             @ 020B1438 0750
    b        loc_020B154E             @ 020B143A 88e0
    .word    0xE5C0503D          @ 020B143C
    .word    0xE5925000          @ 020B1440
    .word    0xE1D023DD          @ 020B1444
    .word    0xE1D551D1          @ 020B1448
    .word    0xE1520005          @ 020B144C
    .hword   0x503D              @ 020B1450

@ ======================================================================
@ thunk_020B1452  [thumb]  addr=0x020B1452 size=0x1C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020B1452:
    .thumb
    push     {r6, r7, lr}             @ 020B1452 c0b5
    movs     r3, #0xdd                @ 020B1454 dd23
    b        loc_020B17FA             @ 020B1456 d0e1
    .word    0xE3520063          @ 020B1458
    .word    0xC3A02063          @ 020B145C
    .word    0xC5C0203D          @ 020B1460
    .word    0xCA000001          @ 020B1464
    .word    0xE3520001          @ 020B1468
    .hword   0xE03D              @ 020B146C

@ ======================================================================
@ sub_020B146E  [thumb]  addr=0x020B146E size=0x8E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B146E:
    .thumb
    push     {r6, r7, lr}             @ 020B146E c0b5
    str      r0, [r7, #0x3c]          @ 020B1470 f863
    b        loc_020B1816             @ 020B1472 d0e1
    .word    0xE0020694          @ 020B1474
    .word    0xE1A05102          @ 020B1478
    .word    0xE1A02FA6          @ 020B147C
    .word    0xE0C64691          @ 020B1480
    .word    0xE1A01FA5          @ 020B1484
    .word    0xE0C54593          @ 020B1488
    .word    0xE08260C6          @ 020B148C
    .word    0xE0815645          @ 020B1490
    .word    0xE0861005          @ 020B1494
    .word    0xE1C013B8          @ 020B1498
    .word    0xE1D013F8          @ 020B149C
    .word    0xE35100FF          @ 020B14A0
    .word    0xC3A010FF          @ 020B14A4
    .word    0xC1C013B8          @ 020B14A8
    .word    0xC8BD83F8          @ 020B14AC
    .word    0xE3510000          @ 020B14B0
    .word    0xB3A01000          @ 020B14B4
    .word    0xB1C013B8          @ 020B14B8
    .word    0xE8BD83F8          @ 020B14BC
    .word    0x66666667          @ 020B14C0
    .word    0x68DB8BAD          @ 020B14C4
loc_020B14C8:
    movs     r7, #0xf                 @ 020B14C8 0f27
    movs     r0, r0                   @ 020B14CA 0000
    lsls     r7, r4, #0xf             @ 020B14CC e703
    movs     r0, r0                   @ 020B14CE 0000
    adds     r0, #0                   @ 020B14D0 0030
    b        loc_020B1C16             @ 020B14D2 a0e3
    .word    0xE0802083          @ 020B14D4
    .word    0xE1D224F6          @ 020B14D8
    .word    0xE1510002          @ 020B14DC
    .word    0x03A00001          @ 020B14E0
    .word    0x012FFF1E          @ 020B14E4
    .word    0xE2833001          @ 020B14E8
    .word    0xE3530004          @ 020B14EC
    .word    0xBAFFFFF7          @ 020B14F0
    .word    0xE3A00000          @ 020B14F4
    .word    0xE12FFF1E          @ 020B14F8

@ ======================================================================
@ sub_020B14FC  [arm]  addr=0x020B14FC size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: species_get_info
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B14FC:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B14FC f84f2de9
    mov      r4, r0                   @ 020B1500 0040a0e1
    ldrsh    r0, [r4, #0xc]           @ 020B1504 fc00d4e1
    mov      r6, #0                   @ 020B1508 0060a0e3
    mov      r5, r6                   @ 020B150C 0650a0e1
    mov      fp, r6                   @ 020B1510 06b0a0e1
    bl       species_get_info         @ 020B1514 afecffeb
    mov      r8, r0                   @ 020B1518 0080a0e1
    mov      sb, r6                   @ 020B151C 0690a0e1
    mov      r7, #1                   @ 020B1520 0170a0e3
    ldr      r0, [r8]                 @ 020B1524 000098e5
    add      r0, r0, sb, lsl #1       @ 020B1528 890080e0
    ldrsh    sl, [r0, #0x1e]          @ 020B152C fea1d0e1
    cmp      sl, #0                   @ 020B1530 00005ae3
    .thumb
loc_020B1534:
    movs     r7, r4                   @ 020B1534 2700
    rev      r0, r0                   @ 020B1536 00ba
    movs     r2, r1                   @ 020B1538 0a00
    b        loc_020B187E             @ 020B153A a0e1
    .word    0xEBFFECB9          @ 020B153C
    .word    0xE5900000          @ 020B1540
    .word    0xE1D413DC          @ 020B1544
    .word    0xE1D000D0          @ 020B1548
    .hword   0x0000              @ 020B154C
loc_020B154E:
    b        loc_020B17F4             @ 020B154E 51e1
    .word    0x1A000020          @ 020B1550
    .word    0xE1A00004          @ 020B1554
    .word    0xE1A0100A          @ 020B1558
    .word    0xEBFFFFDB          @ 020B155C
    .word    0xE3500000          @ 020B1560
loc_020B1564:
    movs     r3, r3                   @ 020B1564 1b00
    subs     r0, r0, r0               @ 020B1566 001a
    movs     r1, r4                   @ 020B1568 2100
    b        loc_020B1116             @ 020B156A d4e5
    .word    0xE1A0A917          @ 020B156C
    .word    0xE1100917          @ 020B1570
    .word    0x1A000017          @ 020B1574
    .word    0xE1D400FC          @ 020B1578
    .word    0xEBFFF079          @ 020B157C
    .word    0xE1A01007          @ 020B1580
    .word    0xE3590000          @ 020B1584
    .word    0x1A000001          @ 020B1588
    .word    0xE3500000          @ 020B158C
    .word    0xB1A01006          @ 020B1590
    .word    0xE3590001          @ 020B1594
    .word    0x1A000001          @ 020B1598
    .word    0xE3500001          @ 020B159C
    .word    0xB1A01005          @ 020B15A0
    .word    0xE3590002          @ 020B15A4
    .word    0x1A000001          @ 020B15A8
    .word    0xE3500003          @ 020B15AC
    .word    0xB1A0100B          @ 020B15B0
    .word    0xE3590003          @ 020B15B4
    .word    0x1A000001          @ 020B15B8
    .word    0xE3500005          @ 020B15BC
    .word    0xB3A01000          @ 020B15C0
    .word    0xE3510000          @ 020B15C4
    .word    0x15D41021          @ 020B15C8
    .word    0x120A00FF          @ 020B15CC
    .word    0x11810000          @ 020B15D0
    .word    0x15C40021          @ 020B15D4
    .word    0xE2899001          @ 020B15D8
    .word    0xE3590004          @ 020B15DC
    .word    0xBAFFFFCF          @ 020B15E0
    .word    0xE8BD8FF8          @ 020B15E4

@ ======================================================================
@ sub_020B15E8  [arm]  addr=0x020B15E8 size=0x20  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B15E8:
    .arm
    mvn      r1, #0                   @ 020B15E8 0010e0e3
    strh     r1, [r0]                 @ 020B15EC b010c0e1
    strh     r1, [r0, #2]             @ 020B15F0 b210c0e1
    strh     r1, [r0, #4]             @ 020B15F4 b410c0e1
    strh     r1, [r0, #6]             @ 020B15F8 b610c0e1
    strh     r1, [r0, #8]             @ 020B15FC b810c0e1
    strh     r1, [r0, #0xa]           @ 020B1600 ba10c0e1
    bx       lr                       @ 020B1604 1eff2fe1

@ ======================================================================
@ sub_020B1608  [arm]  addr=0x020B1608 size=0xAC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1608:
    .arm
    ldrsb    r2, [r2]                 @ 020B1608 d020d2e1
    cmp      r2, #6                   @ 020B160C 060052e3
    addls    pc, pc, r2, lsl #2       @ 020B1610 02f18f90
    b        loc_020B16A4             @ 020B1614 220000ea
    .word    0xEA000005          @ 020B1618
    .word    0xEA000006          @ 020B161C
    .word    0xEA000009          @ 020B1620
    .word    0xEA00000C          @ 020B1624
    .word    0xEA00000F          @ 020B1628
    .word    0xEA000014          @ 020B162C
    .word    0xEA000019          @ 020B1630
    .word    0xE0800001          @ 020B1634
    .word    0xE12FFF1E          @ 020B1638
    .word    0xE2802018          @ 020B163C
    .word    0xE2410018          @ 020B1640
    .word    0xE0820000          @ 020B1644
    .word    0xE12FFF1E          @ 020B1648
    .word    0xE280209C          @ 020B164C
    .word    0xE241009C          @ 020B1650
    .word    0xE0820000          @ 020B1654
    .word    0xE12FFF1E          @ 020B1658
    .word    0xE28020E2          @ 020B165C
    .word    0xE24100E2          @ 020B1660
    .word    0xE0820000          @ 020B1664
    .word    0xE12FFF1E          @ 020B1668
    .word    0xE59F2038          @ 020B166C
    .word    0xE280001E          @ 020B1670
    .word    0xE2803C01          @ 020B1674
    .word    0xE0810002          @ 020B1678
    .word    0xE0830000          @ 020B167C
    .word    0xE12FFF1E          @ 020B1680
    .word    0xE59F2024          @ 020B1684
    .word    0xE280001B          @ 020B1688
    .word    0xE2803C02          @ 020B168C
    .word    0xE0810002          @ 020B1690
    .word    0xE0830000          @ 020B1694
    .word    0xE12FFF1E          @ 020B1698
    .word    0xE3A00000          @ 020B169C
    .word    0xE12FFF1E          @ 020B16A0
loc_020B16A4:
    mov      r0, #0                   @ 020B16A4 0000a0e3
    bx       lr                       @ 020B16A8 1eff2fe1
    .word    0xFFFFFEE2          @ 020B16AC
    .word    0xFFFFFDE5          @ 020B16B0

@ ======================================================================
@ sub_020B16B4  [arm]  addr=0x020B16B4 size=0x6C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B16B4:
    .arm
    ldrsb    r0, [r0]                 @ 020B16B4 d000d0e1
    cmp      r0, #6                   @ 020B16B8 060050e3
    addls    pc, pc, r0, lsl #2       @ 020B16BC 00f18f90
    b        loc_020B1718             @ 020B16C0 140000ea
    .byte    0x05                @ 020B16C4
    .byte    0x00                @ 020B16C5
    .thumb
    and.w    r0, r0, r6               @ 020B16C6 00ea0600
    and.w    r0, r0, r7               @ 020B16CA 00ea0700
    and.w    r0, r0, r8               @ 020B16CE 00ea0800
    and.w    r0, r0, sb               @ 020B16D2 00ea0900
    and.w    r0, r0, sl               @ 020B16D6 00ea0a00
    and.w    r0, r0, fp               @ 020B16DA 00ea0b00
    and.w    r0, r0, r3, asr #1       @ 020B16DE 00ea6300
    b        loc_020B1E26             @ 020B16E2 a0e3
    .word    0xE12FFF1E          @ 020B16E4
    .word    0xE3A00063          @ 020B16E8
    .word    0xE12FFF1E          @ 020B16EC
    .word    0xE3A00063          @ 020B16F0
    .word    0xE12FFF1E          @ 020B16F4
loc_020B16F8:
    movs     r1, r1                   @ 020B16F8 0900
    b        loc_020B1E3E             @ 020B16FA a0e3
    .word    0xE12FFF1E          @ 020B16FC
    .word    0xE3A00064          @ 020B1700
    .word    0xE12FFF1E          @ 020B1704
    .word    0xE3A00063          @ 020B1708
    .word    0xE12FFF1E          @ 020B170C
    .word    0xE3A00001          @ 020B1710
    .word    0xE12FFF1E          @ 020B1714
    .arm
loc_020B1718:
    mov      r0, #0                   @ 020B1718 0000a0e3
    bx       lr                       @ 020B171C 1eff2fe1

@ ======================================================================
@ sub_020B1720  [arm]  addr=0x020B1720 size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1720:
    .arm
    ldr      r2, [pc, #8]             @ 020B1720 08209fe5
    ldr      ip, [pc, #8]             @ 020B1724 08c09fe5 | func pointer
    mov      r1, #0                   @ 020B1728 0010a0e3
    bx       ip                       @ 020B172C 1cff2fe1
    .word    0x0000041C          @ 020B1730
    .word    0x02007F88          @ 020B1734 | func pointer -> mi_cpu_fill8

@ ======================================================================
@ sub_020B1738  [arm]  addr=0x020B1738 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1738:
    .arm
    push     {r3, r4, r5, lr}         @ 020B1738 38402de9
    mov      r4, r1                   @ 020B173C 0140a0e1
    mov      r5, r0                   @ 020B1740 0050a0e1
    mov      r0, r4                   @ 020B1744 0400a0e1
    bl       sub_020AC8E4             @ 020B1748 65ecffeb
    mov      r2, r0                   @ 020B174C 0020a0e1
    ldrsb    r0, [r2]                 @ 020B1750 d000d2e1
    cmp      r0, #6                   @ 020B1754 060050e3
    bne      loc_020B1788             @ 020B1758 0a00001a
    .thumb
loc_020B175C:
    movs     r4, r1                   @ 020B175C 0c00
loc_020B175E:
    b        loc_020B1286             @ 020B175E 92e5
    .word    0xE5900000          @ 020B1760
    .word    0xE3500000          @ 020B1764
    .word    0xBA000004          @ 020B1768
    .word    0xEBFFEE5A          @ 020B176C
    .word    0xE3500000          @ 020B1770
    .word    0x13A00001          @ 020B1774
    .word    0x03A00000          @ 020B1778
    .word    0xE8BD8038          @ 020B177C
    .word    0xE3A00000          @ 020B1780
    .word    0xE8BD8038          @ 020B1784
    .arm
loc_020B1788:
    mov      r0, r5                   @ 020B1788 0500a0e1
    .thumb
loc_020B178C:
    asrs     r4, r0, #0x20            @ 020B178C 0410
    b        loc_020B1AD2             @ 020B178E a0e1
    .word    0xEBFFFF9C          @ 020B1790
    .word    0xE5D00000          @ 020B1794
    .word    0xE1A00C00          @ 020B1798
    .word    0xE1A00CA0          @ 020B179C
    .word    0xE8BD8038          @ 020B17A0

@ ======================================================================
@ sub_020B17A4  [arm]  addr=0x020B17A4 size=0xC0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, event_flag_test, event_flag_clear, event_flag_set, sub_020B16B4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B17A4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B17A4 f8402de9
    mov      r6, r1                   @ 020B17A8 0160a0e1
    mov      r7, r0                   @ 020B17AC 0070a0e1
    mov      r0, r6                   @ 020B17B0 0600a0e1
    mov      r4, r2                   @ 020B17B4 0240a0e1
    bl       sub_020AC8E4             @ 020B17B8 49ecffeb
    mov      r5, r0                   @ 020B17BC 0050a0e1
    ldrsb    r1, [r5]                 @ 020B17C0 d010d5e1
    cmp      r1, #6                   @ 020B17C4 060051e3
    bne      loc_020B180C             @ 020B17C8 0f00001a
    ldr      r0, [r5, #0xc]           @ 020B17CC 0c0095e5
    ldr      r0, [r0]                 @ 020B17D0 000090e5
    cmp      r0, #0                   @ 020B17D4 000050e3
    movlt    r0, #0                   @ 020B17D8 0000a0b3
    poplt    {r3, r4, r5, r6, r7, pc} @ 020B17DC f880bdb8
    cmp      r4, #0                   @ 020B17E0 000054e3
    bgt      loc_020B1800             @ 020B17E4 050000ca
    bl       event_flag_test          @ 020B17E8 3beeffeb
    ldr      r0, [r5, #0xc]           @ 020B17EC 0c0095e5
    ldr      r0, [r0]                 @ 020B17F0 000090e5
loc_020B17F4:
    bl       event_flag_clear         @ 020B17F4 28eeffeb
    mov      r4, #0                   @ 020B17F8 0040a0e3
    b        loc_020B185C             @ 020B17FC 160000ea
loc_020B1800:
    bl       event_flag_set           @ 020B1800 15eeffeb
    mov      r4, #1                   @ 020B1804 0140a0e3
    b        loc_020B185C             @ 020B1808 130000ea
loc_020B180C:
    bl       sub_020B16B4             @ 020B180C a8ffffeb
    cmp      r4, r0                   @ 020B1810 000054e1
    movgt    r4, r0                   @ 020B1814 0040a0c1
    .thumb
    movs     r0, r0                   @ 020B1818 0000
    b        loc_020B1EC6             @ 020B181A 54e3
    .word    0xB3A04000          @ 020B181C
    .word    0xE1A00007          @ 020B1820
    .word    0xE1A01006          @ 020B1824
    .word    0xE1A02005          @ 020B1828
    .word    0xEBFFFF75          @ 020B182C
    .word    0xE354007F          @ 020B1830
    .word    0xC3A0407F          @ 020B1834
    .word    0xCA000001          @ 020B1838
    .word    0xE3540000          @ 020B183C
    .word    0xB3A04000          @ 020B1840
    .word    0xE5D02000          @ 020B1844
    .word    0xE20410FF          @ 020B1848
    .word    0xE1A01C81          @ 020B184C
    .word    0xE3C220FE          @ 020B1850
    .word    0xE1821C21          @ 020B1854
    .word    0xE5C01000          @ 020B1858
    .arm
loc_020B185C:
    mov      r0, r4                   @ 020B185C 0400a0e1
    pop      {r3, r4, r5, r6, r7, pc} @ 020B1860 f880bde8

@ ======================================================================
@ sub_020B1864  [arm]  addr=0x020B1864 size=0xCC  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1864:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B1864 f8402de9
    mov      r4, r1                   @ 020B1868 0140a0e1
    .thumb
loc_020B186C:
    strb     r0, [r0]                 @ 020B186C 0070
    b        loc_020B1BB2             @ 020B186E a0e1
    .word    0xE1A00004          @ 020B1870
    .word    0xE1A05002          @ 020B1874
    .word    0xEBFFEC19          @ 020B1878
    .hword   0x6000              @ 020B187C
loc_020B187E:
    b        loc_020B1BC2             @ 020B187E a0e1
    .word    0xE1D600D0          @ 020B1880
    .word    0xE3500006          @ 020B1884
    .word    0x1A00000C          @ 020B1888
    .word    0xE596000C          @ 020B188C
    .hword   0x0000              @ 020B1890
loc_020B1892:
    b        loc_020B13B6             @ 020B1892 90e5
    .word    0xE3500000          @ 020B1894
    .word    0xB3A00000          @ 020B1898
    .word    0xB8BD80F8          @ 020B189C
    .word    0xE3550000          @ 020B18A0
    .word    0xCA000002          @ 020B18A4
    .word    0xEBFFEDFB          @ 020B18A8
    .word    0xE3A05000          @ 020B18AC
    .word    0xEA00001C          @ 020B18B0
    .word    0xEBFFEDE8          @ 020B18B4
    .word    0xE3A05001          @ 020B18B8
    .word    0xEA000019          @ 020B18BC
    .word    0xE1A00007          @ 020B18C0
    .word    0xE1A01004          @ 020B18C4
    .word    0xE1A02006          @ 020B18C8
    .word    0xEBFFFF4D          @ 020B18CC
    .word    0xE1A04000          @ 020B18D0
    .word    0xE1A00006          @ 020B18D4
    .word    0xEBFFFF75          @ 020B18D8
    .word    0xE5D41000          @ 020B18DC
    .word    0xE1A01C01          @ 020B18E0
    .word    0xE0855CA1          @ 020B18E4
    .word    0xE1550000          @ 020B18E8
    .word    0xC1A05000          @ 020B18EC
    .word    0xCA000001          @ 020B18F0
    .word    0xE3550000          @ 020B18F4
    .word    0xB3A05000          @ 020B18F8
    .word    0xE355007F          @ 020B18FC
    .word    0xC3A0507F          @ 020B1900
    .word    0xCA000001          @ 020B1904
    .word    0xE3550000          @ 020B1908
    .word    0xB3A05000          @ 020B190C
    .word    0xE5D41000          @ 020B1910
    .word    0xE20500FF          @ 020B1914
    .word    0xE1A00C80          @ 020B1918
    .word    0xE3C110FE          @ 020B191C
    .word    0xE1810C20          @ 020B1920
    .word    0xE5C40000          @ 020B1924
    .word    0xE1A00005          @ 020B1928
    .word    0xE8BD80F8          @ 020B192C

@ ======================================================================
@ sub_020B1930  [arm]  addr=0x020B1930 size=0x5C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B1930:
    .arm
    push     {r3, r4, r5, lr}         @ 020B1930 38402de9
    mov      r4, r1                   @ 020B1934 0140a0e1
    mov      r5, r0                   @ 020B1938 0050a0e1
    mov      r0, r4                   @ 020B193C 0400a0e1
    bl       sub_020AC8E4             @ 020B1940 e7ebffeb
    .thumb
loc_020B1944:
    movs     r0, #0                   @ 020B1944 0020
    b        loc_020B1C8A             @ 020B1946 a0e1
    .word    0xE1D200D0          @ 020B1948
    .word    0xE3500006          @ 020B194C
    .word    0x03A00000          @ 020B1950
    .word    0x08BD8038          @ 020B1954
    .word    0xE1A00005          @ 020B1958
    .word    0xE1A01004          @ 020B195C
    .word    0xEBFFFF28          @ 020B1960
    .word    0xE5D01000          @ 020B1964
    .hword   0x2F81              @ 020B1968
loc_020B196A:
    b        loc_020B1CAE             @ 020B196A a0e1
    .word    0xE1A02FA2          @ 020B196C
    .word    0xE3520001          @ 020B1970
    .word    0x13C11001          @ 020B1974
    .word    0x03A00000          @ 020B1978
    .word    0x13811001          @ 020B197C
    .word    0x15C01000          @ 020B1980
    .word    0x13A00001          @ 020B1984
    .word    0xE8BD8038          @ 020B1988

@ ======================================================================
@ sub_020B198C  [arm]  addr=0x020B198C size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020AC8E4, sub_020B1608
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B198C:
    .arm
    push     {r3, r4, r5, lr}         @ 020B198C 38402de9
    mov      r4, r1                   @ 020B1990 0140a0e1
    mov      r5, r0                   @ 020B1994 0050a0e1
    mov      r0, r4                   @ 020B1998 0400a0e1
    bl       sub_020AC8E4             @ 020B199C d0ebffeb
    mov      r2, r0                   @ 020B19A0 0020a0e1
    ldrsb    r0, [r2]                 @ 020B19A4 d000d2e1
    cmp      r0, #6                   @ 020B19A8 060050e3
    moveq    r0, #0                   @ 020B19AC 0000a003
    popeq    {r3, r4, r5, pc}         @ 020B19B0 3880bd08
    mov      r0, r5                   @ 020B19B4 0500a0e1
    mov      r1, r4                   @ 020B19B8 0410a0e1
    bl       sub_020B1608             @ 020B19BC 11ffffeb
    ldrb     r0, [r0]                 @ 020B19C0 0000d0e5
    lsl      r0, r0, #0x1f            @ 020B19C4 800fa0e1
    lsr      r0, r0, #0x1f            @ 020B19C8 a00fa0e1
    cmp      r0, #1                   @ 020B19CC 010050e3
    moveq    r0, #1                   @ 020B19D0 0100a003
    movne    r0, #0                   @ 020B19D4 0000a013
    pop      {r3, r4, r5, pc}         @ 020B19D8 3880bde8

@ ======================================================================
@ sub_020B19DC  [arm]  addr=0x020B19DC size=0x72  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B19DC:
    .arm
    cmp      r1, #0                   @ 020B19DC 000051e3
    ldrlt    r0, [r0, #0x418]         @ 020B19E0 180490b5
    .thumb
    movs     r1, r0                   @ 020B19E4 0100
    adr      r0, #0x200               @ 020B19E6 80a0
    lsrs     r5, r3, #0x1f            @ 020B19E8 dd0f
    adr      r1, #0x340               @ 020B19EA d0a1
    vrhadd.u16 d14, d14, d31            @ 020B19EC 1eff2fe1
    movs     r0, #0x60                @ 020B19F0 6020
    b        loc_020B1534             @ 020B19F2 9fe5
    .word    0xE280CFC6          @ 020B19F4
    .word    0xE0813002          @ 020B19F8
    .word    0xE19C10D3          @ 020B19FC
    .word    0xE2811001          @ 020B1A00
    .word    0xE7CC1003          @ 020B1A04
    .word    0xE19C10D3          @ 020B1A08
    .word    0xE3510063          @ 020B1A0C
    .word    0xC3A01063          @ 020B1A10
    .word    0xC7CC1003          @ 020B1A14
    .word    0xCA000002          @ 020B1A18
    .word    0xE3510000          @ 020B1A1C
    .word    0xB3A01000          @ 020B1A20
    .word    0xB7CC1003          @ 020B1A24
    .word    0xE5902418          @ 020B1A28
    .word    0xE59F1028          @ 020B1A2C
    .word    0xE2822001          @ 020B1A30
    .word    0xE5802418          @ 020B1A34
    .word    0xE1520001          @ 020B1A38
    .word    0xC5801418          @ 020B1A3C
    .word    0xCA000002          @ 020B1A40
    .word    0xE3520000          @ 020B1A44
    .word    0xB3A01000          @ 020B1A48
    .hword   0x1418              @ 020B1A4C

@ ======================================================================
@ thunk_020B1A4E  [thumb]  addr=0x020B1A4E size=0x12  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 0 known site(s)
@ ======================================================================
thunk_020B1A4E:
    .thumb
    push     {r7, lr}                 @ 020B1A4E 80b5
    lsls     r3, r2, #3               @ 020B1A50 d300
    b        loc_020B1D8E             @ 020B1A52 9ce1
    .word    0xE12FFF1E          @ 020B1A54
    .word    0xFFFFFDE5          @ 020B1A58
    .word    0x0000270F          @ 020B1A5C

@ ======================================================================
@ sub_020B1A60  [arm]  addr=0x020B1A60 size=0x94  category=unknown
@   - General logic (not yet identified)
@   - Calls: task_create, heap_alloc, alloc_count_inc, mi_cpu_fill8, sub_020B1C34, mi_cpu_copy8
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B1A60:
    .arm
    push     {r4, r5, r6, lr}         @ 020B1A60 70402de9
    mov      r2, r0                   @ 020B1A64 0020a0e1
    mov      r4, r1                   @ 020B1A68 0140a0e1
    ldr      r0, [pc, #0x70]          @ 020B1A6C 70009fe5 | func pointer
    mov      r1, r2                   @ 020B1A70 0210a0e1
    bl       task_create              @ 020B1A74 6c1dffeb
    ldr      r1, [pc, #0x68]          @ 020B1A78 68109fe5
    ldr      r2, [pc, #0x68]          @ 020B1A7C 68209fe5 | func pointer
    str      r0, [r1]                 @ 020B1A80 000081e5
    str      r2, [r0, #0x10]          @ 020B1A84 102080e5
    ldr      r1, [pc, #0x60]          @ 020B1A88 60109fe5
    mov      r2, #4                   @ 020B1A8C 0420a0e3
    ldr      r0, [r1]                 @ 020B1A90 000091e5
    mov      r1, #0x12c               @ 020B1A94 4b1fa0e3
    bl       heap_alloc               @ 020B1A98 0bdbfdeb
    movs     r6, r0                   @ 020B1A9C 0060b0e1
    beq      loc_020B1AA8             @ 020B1AA0 0000000a
    bl       alloc_count_inc          @ 020B1AA4 9b21ffeb
loc_020B1AA8:
    ldr      r5, [pc, #0x38]          @ 020B1AA8 38509fe5
    mov      r1, #0                   @ 020B1AAC 0010a0e3
    ldr      r0, [r5]                 @ 020B1AB0 000095e5
    mov      r2, #0x12c               @ 020B1AB4 4b2fa0e3
    str      r6, [r0, #0x1c]          @ 020B1AB8 1c6080e5
    ldr      r0, [r5]                 @ 020B1ABC 000095e5
    ldr      r0, [r0, #0x1c]          @ 020B1AC0 1c0090e5
    bl       mi_cpu_fill8             @ 020B1AC4 2f59fdeb
    bl       sub_020B1C34             @ 020B1AC8 590000eb
    ldr      r1, [r5]                 @ 020B1ACC 001095e5
    mov      r0, r4                   @ 020B1AD0 0400a0e1
    ldr      r1, [r1, #0x1c]          @ 020B1AD4 1c1091e5
    mov      r2, #0x14                @ 020B1AD8 1420a0e3
    bl       mi_cpu_copy8             @ 020B1ADC 8759fdeb
    pop      {r4, r5, r6, pc}         @ 020B1AE0 7080bde8
    .word    0x020B1DA0          @ 020B1AE4 | func pointer -> sub_020B1DA0
    .word    0x0223A7CC          @ 020B1AE8
    .word    0x020B1C88          @ 020B1AEC | func pointer -> sub_020B1C88
    .word    0x02173614          @ 020B1AF0

@ ======================================================================
@ sub_020B1AF4  [arm]  addr=0x020B1AF4 size=0x80  category=unknown
@   - General logic (not yet identified)
@   - Calls: mi_cpu_copy8, sub_020CA888
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1AF4:
    .arm
    push     {r4, r5, r6, lr}         @ 020B1AF4 70402de9
    ldr      r6, [pc, #0x110]         @ 020B1AF8 10619fe5
    ldr      r1, [r6]                 @ 020B1AFC 001096e5
    cmp      r1, #0                   @ 020B1B00 000051e3
    popeq    {r4, r5, r6, pc}         @ 020B1B04 7080bd08
    cmp      r0, #0                   @ 020B1B08 000050e3
    bne      loc_020B1B28             @ 020B1B0C 0500001a
    ldr      r1, [r1, #0x1c]          @ 020B1B10 1c1091e5
    ldrsh    r0, [r1, #0xe4]          @ 020B1B14 f40ed1e1
    cmp      r0, #2                   @ 020B1B18 020050e3
    moveq    r0, #3                   @ 020B1B1C 0300a003
    strheq   r0, [r1, #0xe4]          @ 020B1B20 b40ec101
    pop      {r4, r5, r6, pc}         @ 020B1B24 7080bde8
loc_020B1B28:
    ldr      r2, [r1, #0x1c]          @ 020B1B28 1c2091e5
    ldrsh    r1, [r2, #0xe4]          @ 020B1B2C f41ed2e1
    cmp      r1, #2                   @ 020B1B30 020051e3
    add      r1, r2, #0x14            @ 020B1B34 141082e2
    mov      r2, #0x34                @ 020B1B38 3420a0e3
    bne      loc_020B1BF8             @ 020B1B3C 2d00001a
    bl       mi_cpu_copy8             @ 020B1B40 6e59fdeb
    ldr      r0, [r6]                 @ 020B1B44 000096e5
    mov      r1, #1                   @ 020B1B48 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020B1B4C 1c0090e5
    mov      r5, #0                   @ 020B1B50 0050a0e3
    strh     r1, [r0, #0xe4]          @ 020B1B54 b41ec0e1
    ldr      r1, [r6]                 @ 020B1B58 001096e5
    mov      r0, r5                   @ 020B1B5C 0500a0e1
    ldr      r2, [r1, #0x1c]          @ 020B1B60 1c2091e5
    mov      r1, #0x10                @ 020B1B64 1010a0e3
    add      r2, r2, #0x48            @ 020B1B68 482082e2
    bl       sub_020CA888             @ 020B1B6C 456300eb
    mvn      r4, #0                   @ 020B1B70 0040e0e3

@ ======================================================================
@ sub_020B1B74  [arm]  addr=0x020B1B74 size=0xA0  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208D7D4, sub_020B1B74, mi_cpu_copy8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1B74:
    .arm
    ldr      r0, [r6]                 @ 020B1B74 000096e5
    ldr      r0, [r0, #0x1c]          @ 020B1B78 1c0090e5
    add      r0, r0, r5, lsl #2       @ 020B1B7C 050180e0
    ldr      r0, [r0, #0xdc]          @ 020B1B80 dc0090e5
    cmp      r0, r4                   @ 020B1B84 040050e1
    beq      loc_020B1BA0             @ 020B1B88 0400000a
    bl       sub_0208D7D4             @ 020B1B8C 106fffeb
    .thumb
loc_020B1B90:
    movs     r0, r0                   @ 020B1B90 0000
    b        loc_020B16C2             @ 020B1B92 96e5
    .word    0xE590001C          @ 020B1B94
    .word    0xE0800105          @ 020B1B98
    .word    0xE58040DC          @ 020B1B9C
    .arm
loc_020B1BA0:
    add      r0, r5, #1               @ 020B1BA0 010085e2
    lsl      r0, r0, #0x10            @ 020B1BA4 0008a0e1
    asr      r5, r0, #0x10            @ 020B1BA8 4058a0e1
    cmp      r5, #2                   @ 020B1BAC 020055e3
    blt      sub_020B1B74             @ 020B1BB0 efffffba
    .thumb
    eors     r4, r2                   @ 020B1BB4 5440
    b        loc_020B16F8             @ 020B1BB6 9fe5
    .word    0xE5940000          @ 020B1BB8
    .word    0xE590101C          @ 020B1BBC
    .hword   0x0EF6              @ 020B1BC0
loc_020B1BC2:
    b        loc_020B1F68             @ 020B1BC2 d1e1
    .word    0xE3500000          @ 020B1BC4
    .word    0x08BD8070          @ 020B1BC8
    .word    0xE281008C          @ 020B1BCC
    .word    0xEBFF5DBE          @ 020B1BD0
    .word    0xE5940000          @ 020B1BD4
    .word    0xE590001C          @ 020B1BD8
    .word    0xE280008C          @ 020B1BDC
    .word    0xEBFF5D8C          @ 020B1BE0
    .word    0xE5940000          @ 020B1BE4
    .word    0xE3A01000          @ 020B1BE8
    .word    0xE590001C          @ 020B1BEC
    .word    0xE1C01EB6          @ 020B1BF0
    .word    0xE8BD8070          @ 020B1BF4
    .arm
loc_020B1BF8:
    bl       mi_cpu_copy8             @ 020B1BF8 4059fdeb
    ldr      r0, [r6]                 @ 020B1BFC 000096e5
    mov      r1, #1                   @ 020B1C00 0110a0e3
    ldr      r0, [r0, #0x1c]          @ 020B1C04 1c0090e5
    strh     r1, [r0, #0xe4]          @ 020B1C08 b41ec0e1
    pop      {r4, r5, r6, pc}         @ 020B1C0C 7080bde8
    .word    0x0223A7CC          @ 020B1C10

@ ======================================================================
@ sub_020B1C14  [arm]  addr=0x020B1C14 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_02079118
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1C14:
    .arm
    push     {r3, lr}                 @ 020B1C14 08402de9
    ldr      r0, [pc, #0x10]          @ 020B1C18 10009fe5
    ldr      r0, [r0]                 @ 020B1C1C 000090e5
    cmp      r0, #0                   @ 020B1C20 000050e3
    popeq    {r3, pc}                 @ 020B1C24 0880bd08
    bl       sub_02079118             @ 020B1C28 3a1dffeb
    pop      {r3, pc}                 @ 020B1C2C 0880bde8
    .word    0x0223A7CC          @ 020B1C30

@ ======================================================================
@ sub_020B1C34  [arm]  addr=0x020B1C34 size=0x54  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA784
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1C34:
    .arm
    push     {r3, r4, r5, lr}         @ 020B1C34 38402de9
    ldr      r5, [pc, #0x44]          @ 020B1C38 44509fe5
    mov      r4, #0                   @ 020B1C3C 0040a0e3
    ldr      r1, [r5]                 @ 020B1C40 001095e5
    mov      r0, r4                   @ 020B1C44 0400a0e1
    ldr      r2, [r1, #0x1c]          @ 020B1C48 1c2091e5
    mov      r1, #0x10                @ 020B1C4C 1010a0e3
    add      r2, r2, #0x48            @ 020B1C50 482082e2
    bl       sub_020CA784             @ 020B1C54 ca6200eb
    mvn      r2, #0                   @ 020B1C58 0020e0e3
    ldr      r1, [r5]                 @ 020B1C5C 001095e5
    add      r0, r4, #1               @ 020B1C60 010084e2
    .thumb
loc_020B1C64:
    asrs     r4, r3, #0x20            @ 020B1C64 1c10
    b        loc_020B178C             @ 020B1C66 91e5
    .word    0xE1A00800          @ 020B1C68
    .word    0xE0811104          @ 020B1C6C
    .word    0xE1A04840          @ 020B1C70
    .word    0xE58120DC          @ 020B1C74
    .word    0xE3540002          @ 020B1C78
    .word    0xBAFFFFF6          @ 020B1C7C
    .word    0xE8BD8038          @ 020B1C80
    .word    0x0223A7CC          @ 020B1C84

@ ======================================================================
@ sub_020B1C88  [arm]  addr=0x020B1C88 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020CA888
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B1C88:
    .arm
    push     {r3, r4, r5, r6, lr}     @ 020B1C88 78402de9
    sub      sp, sp, #0xc             @ 020B1C8C 0cd04de2
    ldr      r6, [pc, #0x100]         @ 020B1C90 00619fe5
    mov      r5, #0                   @ 020B1C94 0050a0e3
    ldr      r1, [r6]                 @ 020B1C98 001096e5
    mov      r0, r5                   @ 020B1C9C 0500a0e1
    ldr      r2, [r1, #0x1c]          @ 020B1CA0 1c2091e5
    mov      r1, #0x10                @ 020B1CA4 1010a0e3
    add      r2, r2, #0x48            @ 020B1CA8 482082e2
    bl       sub_020CA888             @ 020B1CAC f56200eb
    mvn      r4, #0                   @ 020B1CB0 0040e0e3

@ ======================================================================
@ sub_020B1CB4  [arm]  addr=0x020B1CB4 size=0xEC  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_0208D7D4, sub_020B1CB4, sub_020892D0, sub_02089218
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B1CB4:
    .arm
    ldr      r0, [r6]                 @ 020B1CB4 000096e5
    ldr      r0, [r0, #0x1c]          @ 020B1CB8 1c0090e5
    add      r0, r0, r5, lsl #2       @ 020B1CBC 050180e0
    ldr      r0, [r0, #0xdc]          @ 020B1CC0 dc0090e5
    cmp      r0, r4                   @ 020B1CC4 040050e1
    beq      loc_020B1CE0             @ 020B1CC8 0400000a
    bl       sub_0208D7D4             @ 020B1CCC c06effeb
    ldr      r0, [r6]                 @ 020B1CD0 000096e5
    ldr      r0, [r0, #0x1c]          @ 020B1CD4 1c0090e5
    add      r0, r0, r5, lsl #2       @ 020B1CD8 050180e0
    str      r4, [r0, #0xdc]          @ 020B1CDC dc4080e5
loc_020B1CE0:
    add      r0, r5, #1               @ 020B1CE0 010085e2
    lsl      r0, r0, #0x10            @ 020B1CE4 0008a0e1
    asr      r5, r0, #0x10            @ 020B1CE8 4058a0e1
    cmp      r5, #2                   @ 020B1CEC 020055e3
    blt      sub_020B1CB4             @ 020B1CF0 efffffba
    ldr      r4, [pc, #0x9c]          @ 020B1CF4 9c409fe5
    ldr      r0, [r4]                 @ 020B1CF8 000094e5
    ldr      r1, [r0, #0x1c]          @ 020B1CFC 1c1090e5
    ldrsh    r0, [r1, #0xe6]          @ 020B1D00 f60ed1e1
    cmp      r0, #0                   @ 020B1D04 000050e3
    beq      loc_020B1D34             @ 020B1D08 0900000a
    add      r0, r1, #0x8c            @ 020B1D0C 8c0081e2
    bl       sub_020892D0             @ 020B1D10 6e5dffeb
    ldr      r0, [r4]                 @ 020B1D14 000094e5
    ldr      r0, [r0, #0x1c]          @ 020B1D18 1c0090e5
    add      r0, r0, #0x8c            @ 020B1D1C 8c0080e2
    bl       sub_02089218             @ 020B1D20 3c5dffeb
    ldr      r0, [r4]                 @ 020B1D24 000094e5
    mov      r1, #0                   @ 020B1D28 0010a0e3
    ldr      r0, [r0, #0x1c]          @ 020B1D2C 1c0090e5
    strh     r1, [r0, #0xe6]          @ 020B1D30 b61ec0e1
loc_020B1D34:
    ldr      r4, [pc, #0x5c]          @ 020B1D34 5c409fe5
    mov      r1, #0x20                @ 020B1D38 2010a0e3
    ldr      r2, [r4]                 @ 020B1D3C 002094e5
    mov      r0, #0x14                @ 020B1D40 1400a0e3
    ldr      r5, [r2, #0x1c]          @ 020B1D44 1c5092e5
    mov      r2, #0                   @ 020B1D48 0020a0e3
    .thumb
loc_020B1D4C:
    asrs     r0, r0, #0x20            @ 020B1D4C 0010
    b        loc_020B186C             @ 020B1D4E 8de5
    .word    0xE98D0005          @ 020B1D50
    .word    0xE1D530FE          @ 020B1D54
    .word    0xE8950003          @ 020B1D58
    .word    0xEBFF2DE4          @ 020B1D5C
    .word    0xE5940000          @ 020B1D60
    .word    0xE590401C          @ 020B1D64
    .word    0xE3540000          @ 020B1D68
    .word    0x0A000000          @ 020B1D6C
    .word    0xEBFF20EE          @ 020B1D70
    .word    0xE59F0020          @ 020B1D74
    .word    0xE1A01004          @ 020B1D78
    .word    0xE5900000          @ 020B1D7C
    .word    0xEBFDDA5D          @ 020B1D80
    .word    0xE59F000C          @ 020B1D84
    .word    0xE3A01000          @ 020B1D88
    .hword   0x1000              @ 020B1D8C
loc_020B1D8E:
    b        loc_020B1892             @ 020B1D8E 80e5
    .word    0xE28DD00C          @ 020B1D90
    .word    0xE8BD8078          @ 020B1D94
    .word    0x0223A7CC          @ 020B1D98
    .word    0x02173614          @ 020B1D9C

@ ======================================================================
@ sub_020B1DA0  [arm]  addr=0x020B1DA0 size=0x260  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B1DA0:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B1DA0 f8402de9
    .thumb
loc_020B1DA4:
    beq      loc_020B1E38             @ 020B1DA4 48d0
    b        loc_020B2244             @ 020B1DA6 4de2
    .word    0xE59F424C          @ 020B1DA8
    .word    0xE5943000          @ 020B1DAC
    .word    0xE593101C          @ 020B1DB0
    .word    0xE1D10EF4          @ 020B1DB4
    .word    0xE3500001          @ 020B1DB8
    .word    0x1A000051          @ 020B1DBC
    .word    0xE3A06000          @ 020B1DC0
    .word    0xE3A02011          @ 020B1DC4
    .word    0xE3A00014          @ 020B1DC8
loc_020B1DCC:
    asrs     r0, r4, #0x20            @ 020B1DCC 2010
    b        loc_020B2512             @ 020B1DCE a0e3
    .word    0xE1CD61B0          @ 020B1DD0
    .word    0xE1CD21B2          @ 020B1DD4
    .word    0xE1CD01B6          @ 020B1DD8
    .word    0xE3A05037          @ 020B1DDC
    .word    0xE1CD60BC          @ 020B1DE0
    .word    0xE1CD11B4          @ 020B1DE4
    .word    0xE593101C          @ 020B1DE8
    .word    0xE1A00005          @ 020B1DEC
    .word    0xE1D110FE          @ 020B1DF0
    .word    0xE1CD10BE          @ 020B1DF4
    .word    0xEBFF58CA          @ 020B1DF8
    .word    0xE5940000          @ 020B1DFC
    .word    0xE28D1010          @ 020B1E00
    .word    0xE590C01C          @ 020B1E04
loc_020B1E08:
    movs     r4, r1                   @ 020B1E08 0c00
    b        loc_020B2328             @ 020B1E0A 8de2
    .word    0xE1DC70F8          @ 020B1E0C
    .word    0xE1A02005          @ 020B1E10
    .hword   0x3006              @ 020B1E14
loc_020B1E16:
    b        loc_020B215A             @ 020B1E16 a0e1
    .word    0xE20770FF          @ 020B1E18
    .word    0xE58D7000          @ 020B1E1C
    .word    0xE58D1004          @ 020B1E20
    .hword   0x0008              @ 020B1E24
loc_020B1E26:
    b        loc_020B1944             @ 020B1E26 8de5
    .word    0xE89C0003          @ 020B1E28
    .word    0xEBFF5705          @ 020B1E2C
    .word    0xE1A00005          @ 020B1E30
    .word    0xEBFF58F0          @ 020B1E34
loc_020B1E38:
    lsls     r3, r2, #9               @ 020B1E38 5302
    add.w    r0, r0, r0               @ 020B1E3A 00eb0000
loc_020B1E3E:
    b        loc_020B196A             @ 020B1E3E 94e5
    .word    0xE590201C          @ 020B1E40
    .word    0xE1D21EF6          @ 020B1E44
    .word    0xE3510000          @ 020B1E48
    .word    0x1A000024          @ 020B1E4C
    .word    0xE5922000          @ 020B1E50
    .word    0xE2451038          @ 020B1E54
    .word    0xE58D2018          @ 020B1E58
    .word    0xE590201C          @ 020B1E5C
    .word    0xE3A0E007          @ 020B1E60
    .word    0xE5922004          @ 020B1E64
    .word    0xE3A0C078          @ 020B1E68
    .word    0xE58D201C          @ 020B1E6C
    .word    0xE58D6020          @ 020B1E70
    .word    0xE58D1024          @ 020B1E74
    .word    0xE590101C          @ 020B1E78
    .word    0xE3A05001          @ 020B1E7C
    .word    0xE1D110F8          @ 020B1E80
    .word    0xE3A0301C          @ 020B1E84
loc_020B1E88:
    movs     r0, #0xe                 @ 020B1E88 0e20
    b        loc_020B25CE             @ 020B1E8A a0e3
    .word    0xE2811001          @ 020B1E8C
    .word    0xE20170FF          @ 020B1E90
    .word    0xE3A01002          @ 020B1E94
    .word    0xE1CD13BC          @ 020B1E98
    .word    0xE58D7028          @ 020B1E9C
    .word    0xE58DE02C          @ 020B1EA0
    .word    0xE58DC034          @ 020B1EA4
    .word    0xE58D5030          @ 020B1EA8
    .word    0xE1CD33B8          @ 020B1EAC
    .word    0xE1CD23BA          @ 020B1EB0
    .word    0xE590201C          @ 020B1EB4
    .word    0xE28D1018          @ 020B1EB8
    .word    0xE1D220FE          @ 020B1EBC
    .word    0xE2822004          @ 020B1EC0
    .hword   0x23BE              @ 020B1EC4
loc_020B1EC6:
    b        loc_020B2264             @ 020B1EC6 cde1
    .word    0xE1CD64B0          @ 020B1EC8
    .word    0xE590001C          @ 020B1ECC
    .word    0xE280008C          @ 020B1ED0
    .word    0xEBFF5BE0          @ 020B1ED4
    .word    0xE5940000          @ 020B1ED8
    .word    0xE590001C          @ 020B1EDC
    .word    0xE1C05EB6          @ 020B1EE0
    .word    0xEB000045          @ 020B1EE4
    .word    0xE59F010C          @ 020B1EE8
    .word    0xE28DD048          @ 020B1EEC
    .word    0xE5900000          @ 020B1EF0
    .word    0xE590101C          @ 020B1EF4
    .word    0xE1D10EF4          @ 020B1EF8
    .word    0xE2800001          @ 020B1EFC
    .word    0xE1C10EB4          @ 020B1F00
    .word    0xE8BD80F8          @ 020B1F04
    .word    0xE3500002          @ 020B1F08
    .word    0x028DD048          @ 020B1F0C
    .word    0x08BD80F8          @ 020B1F10
    .word    0xE3500003          @ 020B1F14
    .word    0x128DD048          @ 020B1F18
    .word    0x18BD80F8          @ 020B1F1C
    .word    0xE3A06000          @ 020B1F20
    .word    0xE1A00006          @ 020B1F24
    .word    0xE2812048          @ 020B1F28
    .word    0xE3A01010          @ 020B1F2C
    .word    0xEB006254          @ 020B1F30
    .word    0xE3E05000          @ 020B1F34
    .word    0xE5940000          @ 020B1F38
    .hword   0x001C              @ 020B1F3C
loc_020B1F3E:
    b        loc_020B1A62             @ 020B1F3E 90e5
    .word    0xE0800106          @ 020B1F40
    .word    0xE59000DC          @ 020B1F44
    .word    0xE1500005          @ 020B1F48
    .word    0x0A000004          @ 020B1F4C
    .word    0xEBFF6E1F          @ 020B1F50
    .word    0xE5940000          @ 020B1F54
    .word    0xE590001C          @ 020B1F58
    .word    0xE0800106          @ 020B1F5C
    .word    0xE58050DC          @ 020B1F60
    .word    0xE2860001          @ 020B1F64
loc_020B1F68:
    lsrs     r0, r0, #0x20            @ 020B1F68 0008
    b        loc_020B22AE             @ 020B1F6A a0e1
loc_020B1F6C:
    ldr      r0, [r0, #4]             @ 020B1F6C 4068
    b        loc_020B22B2             @ 020B1F6E a0e1
    .word    0xE3560002          @ 020B1F70
    .word    0xBAFFFFEF          @ 020B1F74
    .word    0xE59F407C          @ 020B1F78
    .word    0xE5940000          @ 020B1F7C
    .word    0xE590101C          @ 020B1F80
    .word    0xE1D10EF6          @ 020B1F84
    .word    0xE3500000          @ 020B1F88
    .word    0x0A000009          @ 020B1F8C
    .word    0xE281008C          @ 020B1F90
loc_020B1F94:
    ldrb     r5, [r1, r3]             @ 020B1F94 cd5c
    .hword   0xEBFF              @ 020B1F96
    .word    0xE5940000          @ 020B1F98
    .word    0xE590001C          @ 020B1F9C
    .word    0xE280008C          @ 020B1FA0
    .word    0xEBFF5C9B          @ 020B1FA4
    .word    0xE5940000          @ 020B1FA8
    .word    0xE3A01000          @ 020B1FAC
    .word    0xE590001C          @ 020B1FB0
    .word    0xE1C01EB6          @ 020B1FB4
    .word    0xE59F403C          @ 020B1FB8
    .word    0xE3A01020          @ 020B1FBC
    .word    0xE5942000          @ 020B1FC0
    .word    0xE3A00014          @ 020B1FC4
    .word    0xE592501C          @ 020B1FC8
    .word    0xE3A02000          @ 020B1FCC
    .word    0xE58D1000          @ 020B1FD0
    .word    0xE98D0005          @ 020B1FD4
    .word    0xE1D530FE          @ 020B1FD8
    .word    0xE8950003          @ 020B1FDC
    .word    0xEBFF2D43          @ 020B1FE0
    .word    0xE5940000          @ 020B1FE4
    .word    0xE3A01002          @ 020B1FE8
    .word    0xE590001C          @ 020B1FEC
    .word    0xE1C01EB4          @ 020B1FF0
    .word    0xE28DD048          @ 020B1FF4
    .word    0xE8BD80F8          @ 020B1FF8
    .word    0x0223A7CC          @ 020B1FFC

@ ======================================================================
@ sub_020B2000  [arm]  addr=0x020B2000 size=0x26E  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B2000:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B2000 f84f2de9
    sub      sp, sp, #8               @ 020B2004 08d04de2
    ldr      r7, [pc, #0x754]         @ 020B2008 54779fe5
    mov      fp, #4                   @ 020B200C 04b0a0e3
    ldr      r0, [r7]                 @ 020B2010 000097e5
    mov      r4, #0                   @ 020B2014 0040a0e3
    ldr      r2, [r0, #0x1c]          @ 020B2018 1c2090e5
    mov      sb, #0x50                @ 020B201C 5090a0e3
    ldrsh    r0, [r2, #0xe6]          @ 020B2020 f60ed2e1
    mov      r8, #7                   @ 020B2024 0780a0e3
    cmp      r0, #0                   @ 020B2028 000050e3
    addeq    sp, sp, #8               @ 020B202C 08d08d02
    popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020B2030 f88fbd08
    ldrsh    r1, [r2, #8]             @ 020B2034 f810d2e1
    mov      r5, #1                   @ 020B2038 0150a0e3
    ldr      r0, [r2]                 @ 020B203C 000092e5
    add      r1, r1, #1               @ 020B2040 011081e2
    lsl      r1, r1, #0x14            @ 020B2044 011aa0e1
    lsr      r1, r1, #0x10            @ 020B2048 2118a0e1
    .thumb
loc_020B204C:
    adds     r7, #0x14                @ 020B204C 1437
    b        loc_020B1B90             @ 020B204E 9fe5
loc_020B2050:
    movs     r0, #5                   @ 020B2050 0520
    b        loc_020B2396             @ 020B2052 a0e1
    .word    0xE281100D          @ 020B2054
    .word    0xEBFF33C8          @ 020B2058
    .word    0xE5970000          @ 020B205C
    .word    0xE59F3704          @ 020B2060
    .word    0xE590001C          @ 020B2064
    .word    0xE1A02005          @ 020B2068
    .word    0xE1D010F8          @ 020B206C
    .word    0xE5900000          @ 020B2070
    .word    0xE2811001          @ 020B2074
    .word    0xE1A01A01          @ 020B2078
    .word    0xE1A01821          @ 020B207C
    .word    0xE281100E          @ 020B2080
    .word    0xEBFF33BD          @ 020B2084
    .word    0xE5970000          @ 020B2088
    .word    0xE590001C          @ 020B208C
    .word    0xE280008C          @ 020B2090
    .word    0xEBFF5C8D          @ 020B2094
    .word    0xE5970000          @ 020B2098
    .word    0xE2456002          @ 020B209C
    .word    0xE590A01C          @ 020B20A0
    .word    0xE3A05008          @ 020B20A4
    .word    0xE59F26C0          @ 020B20A8
    .word    0xE58D6000          @ 020B20AC
    .word    0xE58D2004          @ 020B20B0
    .word    0xE1A01005          @ 020B20B4
    .word    0xE28A008C          @ 020B20B8
    .word    0xE1A02004          @ 020B20BC
    .word    0xE1A03004          @ 020B20C0
    .word    0xEBFF5C6C          @ 020B20C4
    .word    0xE28A008C          @ 020B20C8
    .word    0xEBFF5C74          @ 020B20CC
    .word    0xE5970000          @ 020B20D0
    .word    0xE59F3698          @ 020B20D4
    .word    0xE590A01C          @ 020B20D8
    .word    0xE1A01005          @ 020B20DC
    .word    0xE58D6000          @ 020B20E0
    .word    0xE58D3004          @ 020B20E4
    .word    0xE3A02010          @ 020B20E8
    .word    0xE28A008C          @ 020B20EC
    .word    0xE1A03004          @ 020B20F0
    .word    0xEBFF5C60          @ 020B20F4
    .word    0xE28A008C          @ 020B20F8
    .word    0xEBFF5C68          @ 020B20FC
    .word    0xE5970000          @ 020B2100
    .word    0xE59F366C          @ 020B2104
    .word    0xE590A01C          @ 020B2108
    .word    0xE1A01005          @ 020B210C
    .word    0xE58D6000          @ 020B2110
    .word    0xE58D3004          @ 020B2114
    .word    0xE3A02020          @ 020B2118
    .word    0xE28A008C          @ 020B211C
    .word    0xE1A03004          @ 020B2120
    .word    0xEBFF5C54          @ 020B2124
    .word    0xE28A008C          @ 020B2128
    .word    0xEBFF5C5C          @ 020B212C
loc_020B2130:
    movs     r0, r0                   @ 020B2130 0000
    b        loc_020B1C64             @ 020B2132 97e5
    .word    0xE59F3640          @ 020B2134
loc_020B2138:
    adr      r0, #0x70                @ 020B2138 1ca0
    b        loc_020B1C5E             @ 020B213A 90e5
    .word    0xE1A01005          @ 020B213C
    .word    0xE58D6000          @ 020B2140
    .word    0xE58D3004          @ 020B2144
    .word    0xE3A02030          @ 020B2148
    .word    0xE28A008C          @ 020B214C
    .word    0xE1A03004          @ 020B2150
    .word    0xEBFF5C48          @ 020B2154
    .hword   0x008C              @ 020B2158
loc_020B215A:
    b        loc_020B2672             @ 020B215A 8ae2
    .word    0xEBFF5C50          @ 020B215C
    .word    0xE5970000          @ 020B2160
    .word    0xE59F3614          @ 020B2164
    .word    0xE590A01C          @ 020B2168
    .word    0xE1A01005          @ 020B216C
    .word    0xE58D6000          @ 020B2170
    .word    0xE58D3004          @ 020B2174
    .word    0xE3A02040          @ 020B2178
    .word    0xE28A008C          @ 020B217C
    .word    0xE1A03004          @ 020B2180
    .word    0xEBFF5C3C          @ 020B2184
    .word    0xE28A008C          @ 020B2188
    .word    0xEBFF5C44          @ 020B218C
    .word    0xE5970000          @ 020B2190
    .hword   0x1005              @ 020B2194
loc_020B2196:
    b        loc_020B24DA             @ 020B2196 a0e1
    .word    0xE590501C          @ 020B2198
    .word    0xE59FA5E0          @ 020B219C
    .word    0xE1A02009          @ 020B21A0
    .word    0xE1A03004          @ 020B21A4
    .word    0xE88D0440          @ 020B21A8
    .word    0xE285008C          @ 020B21AC
    .word    0xEBFF5C31          @ 020B21B0
    .word    0xE285008C          @ 020B21B4
    .word    0xEBFF5C39          @ 020B21B8
    .word    0xE5970000          @ 020B21BC
    .word    0xE1A0200B          @ 020B21C0
    .word    0xE590101C          @ 020B21C4
    .word    0xE58D4000          @ 020B21C8
    .word    0xE5910028          @ 020B21CC
    .word    0xE28130E8          @ 020B21D0
    .word    0xE1A01FC0          @ 020B21D4
    .word    0xEBFFCBF6          @ 020B21D8
    .word    0xE5970000          @ 020B21DC
    .word    0xE1A01009          @ 020B21E0
    .word    0xE590001C          @ 020B21E4
    .hword   0x2004              @ 020B21E8
loc_020B21EA:
    b        loc_020B252E             @ 020B21EA a0e1
    .word    0xE5C080AC          @ 020B21EC
    .word    0xE5970000          @ 020B21F0
    .word    0xE1A03004          @ 020B21F4
    .word    0xE590501C          @ 020B21F8
    .word    0xE58D6000          @ 020B21FC
    .word    0xE28500E8          @ 020B2200
    .word    0xE58D0004          @ 020B2204
    .word    0xE285008C          @ 020B2208
    .word    0xEBFF5C1A          @ 020B220C
    .word    0xE285008C          @ 020B2210
    .word    0xEBFF5C22          @ 020B2214
    .hword   0x0000              @ 020B2218
loc_020B221A:
    b        loc_020B1D4C             @ 020B221A 97e5
    .word    0xE1A0200B          @ 020B221C
    .word    0xE590101C          @ 020B2220
    .word    0xE58D4000          @ 020B2224
    .word    0xE5910038          @ 020B2228
    .word    0xE28130E8          @ 020B222C
    .word    0xE1A01FC0          @ 020B2230
    .word    0xEBFFCBDF          @ 020B2234
    .word    0xE5970000          @ 020B2238
    .word    0xE3A05000          @ 020B223C
    .word    0xE590001C          @ 020B2240
loc_020B2244:
    str      r0, [r0]                 @ 020B2244 0060
    b        loc_020B2A0A             @ 020B2246 e0e3
    .word    0xE5C080AC          @ 020B2248
    .word    0xE5970000          @ 020B224C
    .word    0xE59F750C          @ 020B2250
    .word    0xE590201C          @ 020B2254
    .word    0xE1A03005          @ 020B2258
    .word    0xE5921028          @ 020B225C
    .word    0xE5920038          @ 020B2260
loc_020B2264:
    movs     r0, r0                   @ 020B2264 0000
    b        loc_020B250C             @ 020B2266 51e1
    .word    0xB3A0000D          @ 020B2268
    .hword   0x00AC              @ 020B226C

@ ======================================================================
@ sub_020B226E  [thumb]  addr=0x020B226E size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B226E:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B226E c2b5
    movs     r0, r0                   @ 020B2270 0000
    b        loc_020B1DA4             @ 020B2272 97e5
    .word    0xE1A02005          @ 020B2274
    .word    0xE590901C          @ 020B2278
    .word    0xE3A010A0          @ 020B227C
    .word    0xE58D6000          @ 020B2280
    .word    0xE28940E8          @ 020B2284
    .word    0xE289008C          @ 020B2288
    .word    0xE58D4004          @ 020B228C
    .word    0xEBFF5BF9          @ 020B2290
    .word    0xE289008C          @ 020B2294
    .word    0xEBFF5C01          @ 020B2298
    .word    0xE5970000          @ 020B229C
    .word    0xE3A04004          @ 020B22A0
    .word    0xE590101C          @ 020B22A4
    .word    0xE1A02004          @ 020B22A8
    .hword   0x5000              @ 020B22AC
loc_020B22AE:
    b        loc_020B1DCC             @ 020B22AE 8de5
    .hword   0x02FC              @ 020B22B0
loc_020B22B2:
    b        loc_020B2658             @ 020B22B2 d1e1
loc_020B22B4:
    adds     r0, #0xe8                @ 020B22B4 e830
    b        loc_020B27BC             @ 020B22B6 81e2
    .word    0xE1A01FC0          @ 020B22B8
    .word    0xEBFFCBBD          @ 020B22BC
    .word    0xE5970000          @ 020B22C0
    .word    0xE3A01050          @ 020B22C4
    .word    0xE590001C          @ 020B22C8
    .word    0xE3A02010          @ 020B22CC
    .word    0xE5C080AC          @ 020B22D0
    .word    0xE5970000          @ 020B22D4
    .word    0xE1A03005          @ 020B22D8
    .word    0xE590901C          @ 020B22DC
    .word    0xE58D6000          @ 020B22E0
    .word    0xE28900E8          @ 020B22E4
    .hword   0x0004              @ 020B22E8
loc_020B22EA:
    b        loc_020B1E08             @ 020B22EA 8de5
    .word    0xE289008C          @ 020B22EC
    .word    0xEBFF5BE1          @ 020B22F0
    .word    0xE289008C          @ 020B22F4
    .word    0xEBFF5BE9          @ 020B22F8
    .word    0xE5970000          @ 020B22FC
    .word    0xE1A02004          @ 020B2300
    .word    0xE590101C          @ 020B2304
    .word    0xE58D5000          @ 020B2308
    .word    0xE1D103FC          @ 020B230C
    .word    0xE28130E8          @ 020B2310
    .word    0xE1A01FC0          @ 020B2314
    .word    0xEBFFCBA6          @ 020B2318
    .word    0xE5970000          @ 020B231C
    .word    0xE3A05000          @ 020B2320
    .word    0xE590001C          @ 020B2324
loc_020B2328:
    str      r0, [r0]                 @ 020B2328 0060
    b        loc_020B2AEE             @ 020B232A e0e3
    .word    0xE5C080AC          @ 020B232C
    .word    0xE5970000          @ 020B2330
    .word    0xE59F7428          @ 020B2334
    .word    0xE590201C          @ 020B2338
    .word    0xE1A03005          @ 020B233C
    .word    0xE1D212FC          @ 020B2340
    .word    0xE1D203FC          @ 020B2344
    .word    0xE1510000          @ 020B2348
    .word    0xB3A0000D          @ 020B234C
    .hword   0x00AC              @ 020B2350

@ ======================================================================
@ sub_020B2352  [thumb]  addr=0x020B2352 size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B2352:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B2352 c2b5
    movs     r0, r0                   @ 020B2354 0000
    b        loc_020B1E88             @ 020B2356 97e5
    .word    0xE3A010A0          @ 020B2358
    .word    0xE590901C          @ 020B235C
    .word    0xE3A02010          @ 020B2360
    .word    0xE58D6000          @ 020B2364
    .word    0xE28940E8          @ 020B2368
    .word    0xE289008C          @ 020B236C
    .word    0xE58D4004          @ 020B2370
    .word    0xEBFF5BC0          @ 020B2374
    .word    0xE289008C          @ 020B2378
    .word    0xEBFF5BC8          @ 020B237C
    .word    0xE5970000          @ 020B2380
    .word    0xE3A04004          @ 020B2384
    .word    0xE590101C          @ 020B2388
    .word    0xE1A02004          @ 020B238C
    .word    0xE58D5000          @ 020B2390
    .hword   0x02FE              @ 020B2394
loc_020B2396:
    b        loc_020B273C             @ 020B2396 d1e1
    .word    0xE28130E8          @ 020B2398
    .word    0xE1A01FC0          @ 020B239C
    .word    0xEBFFCB84          @ 020B23A0
    .word    0xE5970000          @ 020B23A4
    .word    0xE3A01050          @ 020B23A8
    .word    0xE590001C          @ 020B23AC
    .word    0xE3A02020          @ 020B23B0
    .word    0xE5C080AC          @ 020B23B4
    .word    0xE5970000          @ 020B23B8
    .word    0xE1A03005          @ 020B23BC
    .word    0xE590901C          @ 020B23C0
    .word    0xE58D6000          @ 020B23C4
    .word    0xE28900E8          @ 020B23C8
    .word    0xE58D0004          @ 020B23CC
    .word    0xE289008C          @ 020B23D0
    .word    0xEBFF5BA8          @ 020B23D4
    .word    0xE289008C          @ 020B23D8
    .word    0xEBFF5BB0          @ 020B23DC
    .word    0xE5970000          @ 020B23E0
loc_020B23E4:
    movs     r0, #4                   @ 020B23E4 0420
    b        loc_020B272A             @ 020B23E6 a0e1
    .word    0xE590101C          @ 020B23E8
    .word    0xE58D5000          @ 020B23EC
    .word    0xE1D103FE          @ 020B23F0
    .word    0xE28130E8          @ 020B23F4
    .word    0xE1A01FC0          @ 020B23F8
    .word    0xEBFFCB6D          @ 020B23FC
    .word    0xE5970000          @ 020B2400
    .word    0xE3A05000          @ 020B2404
    .word    0xE590001C          @ 020B2408
    .word    0xE3E06000          @ 020B240C
    .word    0xE5C080AC          @ 020B2410
    .word    0xE5970000          @ 020B2414
    .word    0xE59F7344          @ 020B2418
    .word    0xE590201C          @ 020B241C
    .word    0xE1A03005          @ 020B2420
    .word    0xE1D212FE          @ 020B2424
    .word    0xE1D203FE          @ 020B2428
    .word    0xE1510000          @ 020B242C
    .word    0xB3A0000D          @ 020B2430
    .hword   0x00AC              @ 020B2434

@ ======================================================================
@ sub_020B2436  [thumb]  addr=0x020B2436 size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B2436:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B2436 c2b5
    movs     r0, r0                   @ 020B2438 0000
    b        loc_020B1F6C             @ 020B243A 97e5
    .word    0xE3A010A0          @ 020B243C
    .word    0xE590901C          @ 020B2440
    .word    0xE3A02020          @ 020B2444
    .word    0xE58D6000          @ 020B2448
    .word    0xE28940E8          @ 020B244C
    .word    0xE289008C          @ 020B2450
    .word    0xE58D4004          @ 020B2454
    .word    0xEBFF5B87          @ 020B2458
    .word    0xE289008C          @ 020B245C
    .word    0xEBFF5B8F          @ 020B2460
    .word    0xE5970000          @ 020B2464
    .word    0xE3A04004          @ 020B2468
    .word    0xE590101C          @ 020B246C
    .word    0xE1A02004          @ 020B2470
    .hword   0x5000              @ 020B2474
loc_020B2476:
    b        loc_020B1F94             @ 020B2476 8de5
    .word    0xE1D103F0          @ 020B2478
    .word    0xE28130E8          @ 020B247C
    .word    0xE1A01FC0          @ 020B2480
    .word    0xEBFFCB4B          @ 020B2484
    .word    0xE5970000          @ 020B2488
    .word    0xE3A01050          @ 020B248C
    .word    0xE590001C          @ 020B2490
    .word    0xE3A02030          @ 020B2494
    .word    0xE5C080AC          @ 020B2498
    .word    0xE5970000          @ 020B249C
    .word    0xE1A03005          @ 020B24A0
    .word    0xE590901C          @ 020B24A4
    .word    0xE58D6000          @ 020B24A8
    .word    0xE28900E8          @ 020B24AC
    .word    0xE58D0004          @ 020B24B0
    .word    0xE289008C          @ 020B24B4
    .word    0xEBFF5B6F          @ 020B24B8
    .word    0xE289008C          @ 020B24BC
    .word    0xEBFF5B77          @ 020B24C0
    .word    0xE5970000          @ 020B24C4
    .word    0xE1A02004          @ 020B24C8
    .word    0xE590101C          @ 020B24CC
    .word    0xE58D5000          @ 020B24D0
    .word    0xE1D104F0          @ 020B24D4
    .hword   0x30E8              @ 020B24D8
loc_020B24DA:
    b        loc_020B29E0             @ 020B24DA 81e2
    .word    0xE1A01FC0          @ 020B24DC
    .word    0xEBFFCB34          @ 020B24E0
    .word    0xE5970000          @ 020B24E4
    .word    0xE3A05000          @ 020B24E8
    .word    0xE590001C          @ 020B24EC
    .word    0xE3E06000          @ 020B24F0
    .word    0xE5C080AC          @ 020B24F4
    .word    0xE5970000          @ 020B24F8
    .word    0xE59F7260          @ 020B24FC
    .word    0xE590201C          @ 020B2500
    .word    0xE1A03005          @ 020B2504
    .word    0xE1D213F0          @ 020B2508
loc_020B250C:
    lsls     r0, r6, #0x13            @ 020B250C f004
loc_020B250E:
    b        loc_020B28B6             @ 020B250E d2e1
    .hword   0x0000              @ 020B2510
loc_020B2512:
    b        loc_020B27B8             @ 020B2512 51e1
    .word    0xB3A0000D          @ 020B2514
    .hword   0x00AC              @ 020B2518

@ ======================================================================
@ sub_020B251A  [thumb]  addr=0x020B251A size=0xE4  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B251A:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B251A c2b5
    movs     r0, r0                   @ 020B251C 0000
    b        loc_020B2050             @ 020B251E 97e5
    .word    0xE3A010A0          @ 020B2520
    .word    0xE590901C          @ 020B2524
loc_020B2528:
    movs     r0, #0x30                @ 020B2528 3020
    b        loc_020B2C6E             @ 020B252A a0e3
    .hword   0x6000              @ 020B252C
loc_020B252E:
    b        loc_020B204C             @ 020B252E 8de5
    .word    0xE28940E8          @ 020B2530
    .word    0xE289008C          @ 020B2534
    .word    0xE58D4004          @ 020B2538
    .word    0xEBFF5B4E          @ 020B253C
    .word    0xE289008C          @ 020B2540
    .word    0xEBFF5B56          @ 020B2544
    .word    0xE5970000          @ 020B2548
    .word    0xE3A04004          @ 020B254C
    .word    0xE590101C          @ 020B2550
    .word    0xE1A02004          @ 020B2554
    .word    0xE58D5000          @ 020B2558
    .word    0xE1D103F2          @ 020B255C
    .word    0xE28130E8          @ 020B2560
    .word    0xE1A01FC0          @ 020B2564
    .word    0xEBFFCB12          @ 020B2568
    .word    0xE5970000          @ 020B256C
    .word    0xE3A01050          @ 020B2570
    .word    0xE590001C          @ 020B2574
    .word    0xE3A02040          @ 020B2578
    .word    0xE5C080AC          @ 020B257C
    .word    0xE5970000          @ 020B2580
    .word    0xE1A03005          @ 020B2584
    .word    0xE590901C          @ 020B2588
    .word    0xE58D6000          @ 020B258C
    .word    0xE28900E8          @ 020B2590
    .word    0xE58D0004          @ 020B2594
    .word    0xE289008C          @ 020B2598
    .word    0xEBFF5B36          @ 020B259C
    .word    0xE289008C          @ 020B25A0
    .word    0xEBFF5B3E          @ 020B25A4
    .word    0xE5970000          @ 020B25A8
    .word    0xE1A02004          @ 020B25AC
    .word    0xE590101C          @ 020B25B0
    .word    0xE58D5000          @ 020B25B4
    .word    0xE1D104F2          @ 020B25B8
    .word    0xE28130E8          @ 020B25BC
    .word    0xE1A01FC0          @ 020B25C0
    .word    0xEBFFCAFB          @ 020B25C4
    .word    0xE5970000          @ 020B25C8
    .hword   0x6000              @ 020B25CC
loc_020B25CE:
    b        loc_020B2D12             @ 020B25CE a0e3
    .word    0xE590001C          @ 020B25D0
    .word    0xE59F9188          @ 020B25D4
    .word    0xE5C080AC          @ 020B25D8
    .word    0xE5970000          @ 020B25DC
    .word    0xE3E07000          @ 020B25E0
    .word    0xE590201C          @ 020B25E4
    .word    0xE1A03006          @ 020B25E8
    .word    0xE1D213F2          @ 020B25EC
    .word    0xE1D204F2          @ 020B25F0
    .word    0xE1510000          @ 020B25F4
    .word    0xB3A0000D          @ 020B25F8
    .hword   0x00AC              @ 020B25FC

@ ======================================================================
@ sub_020B25FE  [thumb]  addr=0x020B25FE size=0xE8  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B25FE:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B25FE c2b5
    movs     r0, r0                   @ 020B2600 0000
    b        loc_020B2138             @ 020B2602 99e5
    .word    0xE3A010A0          @ 020B2604
    .word    0xE590501C          @ 020B2608
    .word    0xE3A02040          @ 020B260C
    .hword   0x7000              @ 020B2610
loc_020B2612:
    b        loc_020B2130             @ 020B2612 8de5
    .word    0xE28540E8          @ 020B2614
    .word    0xE285008C          @ 020B2618
    .word    0xE58D4004          @ 020B261C
    .word    0xEBFF5B15          @ 020B2620
    .word    0xE285008C          @ 020B2624
    .word    0xEBFF5B1D          @ 020B2628
    .word    0xE5990000          @ 020B262C
    .word    0xE3A04003          @ 020B2630
    .word    0xE590101C          @ 020B2634
    .word    0xE3A05002          @ 020B2638
    .word    0xE58D5000          @ 020B263C
    .word    0xE1D103F4          @ 020B2640
    .word    0xE28130E8          @ 020B2644
    .word    0xE1A02004          @ 020B2648
    .word    0xE1A01FC0          @ 020B264C
    .word    0xEBFFCAD8          @ 020B2650
    .word    0xE5990000          @ 020B2654
loc_020B2658:
    asrs     r0, r2, #1               @ 020B2658 5010
    b        loc_020B2D9E             @ 020B265A a0e3
    .word    0xE590001C          @ 020B265C
    .word    0xE1A03006          @ 020B2660
    .hword   0x80AC              @ 020B2664
loc_020B2666:
    b        loc_020B21EA             @ 020B2666 c0e5
    .word    0xE5990000          @ 020B2668
    .word    0xE1A02001          @ 020B266C
    .hword   0x601C              @ 020B2670
loc_020B2672:
    b        loc_020B2196             @ 020B2672 90e5
    .word    0xE58D7000          @ 020B2674
    .word    0xE28600E8          @ 020B2678
    .word    0xE58D0004          @ 020B267C
    .word    0xE286008C          @ 020B2680
    .word    0xEBFF5AFC          @ 020B2684
    .word    0xE286008C          @ 020B2688
    .word    0xEBFF5B04          @ 020B268C
    .word    0xE5990000          @ 020B2690
    .word    0xE1A02004          @ 020B2694
    .word    0xE590101C          @ 020B2698
    .word    0xE58D5000          @ 020B269C
    .word    0xE1D104F4          @ 020B26A0
    .word    0xE28130E8          @ 020B26A4
    .word    0xE1A01FC0          @ 020B26A8
    .word    0xEBFFCAC1          @ 020B26AC
    .word    0xE5990000          @ 020B26B0
    .word    0xE3A04000          @ 020B26B4
    .word    0xE590001C          @ 020B26B8
    .word    0xE59F60A0          @ 020B26BC
    .word    0xE5C080AC          @ 020B26C0
    .word    0xE5990000          @ 020B26C4
    .word    0xE3E05000          @ 020B26C8
    .word    0xE590201C          @ 020B26CC
    .word    0xE1A03004          @ 020B26D0
    .word    0xE1D213F4          @ 020B26D4
    .word    0xE1D204F4          @ 020B26D8
    .word    0xE1510000          @ 020B26DC
    .word    0xB3A0000D          @ 020B26E0
    .hword   0x00AC              @ 020B26E4

@ ======================================================================
@ sub_020B26E6  [thumb]  addr=0x020B26E6 size=0xA6  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B26E6:
    .thumb
    push     {r1, r6, r7, lr}         @ 020B26E6 c2b5
    movs     r0, r0                   @ 020B26E8 0000
    b        loc_020B221A             @ 020B26EA 96e5
    .word    0xE3A010A0          @ 020B26EC
    .word    0xE590901C          @ 020B26F0
    .word    0xE3A02050          @ 020B26F4
    .word    0xE58D5000          @ 020B26F8
    .word    0xE28970E8          @ 020B26FC
    .word    0xE289008C          @ 020B2700
    .word    0xE58D7004          @ 020B2704
    .word    0xEBFF5ADB          @ 020B2708
    .word    0xE289008C          @ 020B270C
    .word    0xEBFF5AE3          @ 020B2710
    .word    0xE5960000          @ 020B2714
    .word    0xE590101C          @ 020B2718
    .word    0xE1D104F6          @ 020B271C
    .word    0xE3500000          @ 020B2720
    .word    0x028DD008          @ 020B2724
    .hword   0x8FF8              @ 020B2728
loc_020B272A:
    lsrs     r5, r7, #2               @ 020B272A bd08
    strh     r4, [r5, #4]             @ 020B272C ac80
loc_020B272E:
    b        loc_020B22B4             @ 020B272E c1e5
    .word    0xE5960000          @ 020B2730
    .word    0xE59F704C          @ 020B2734
    .word    0xE590601C          @ 020B2738
loc_020B273C:
    adds     r0, #4                   @ 020B273C 0430
    b        loc_020B2A82             @ 020B273E a0e1
    .word    0xE286008C          @ 020B2740
    .hword   0x1070              @ 020B2744
loc_020B2746:
    b        loc_020B2E8A             @ 020B2746 a0e3
    .word    0xE3A02060          @ 020B2748
    .word    0xE88D00A0          @ 020B274C
    .word    0xEBFF5AC9          @ 020B2750
    .word    0xE286008C          @ 020B2754
    .word    0xEBFF5AD1          @ 020B2758
    .word    0xE28DD008          @ 020B275C
    .word    0xE8BD8FF8          @ 020B2760
    .word    0x0223A7CC          @ 020B2764
    .word    0x00007FE4          @ 020B2768
    .word    0x00005281          @ 020B276C
    .word    0x021595A4          @ 020B2770
    .word    0x021595AC          @ 020B2774
    .word    0x021595B4          @ 020B2778 | ptr to string "Attack"
    .word    0x021595C4          @ 020B277C | ptr to string "Defense"
    .word    0x021595D4          @ 020B2780 | ptr to string "Speed"
    .word    0x021595E0          @ 020B2784 | ptr to string "Friendship"
    .word    0x021595EC          @ 020B2788 | ptr to string "New Skill learned!"

@ ======================================================================
@ sub_020B278C  [arm]  addr=0x020B278C size=0x6EC  category=unknown
@   - Contains a loop
@   - Calls: sub_020CA888
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B278C:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B278C f84f2de9
    sub      sp, sp, #0x50            @ 020B2790 50d04de2
    ldr      r4, [pc, #0x6d4]         @ 020B2794 d4469fe5
    mov      r6, #0                   @ 020B2798 0060a0e3
    ldr      r1, [r4]                 @ 020B279C 001094e5
    mov      r0, r6                   @ 020B27A0 0600a0e1
    ldr      r2, [r1, #0x1c]          @ 020B27A4 1c2091e5
    mov      r1, #0x10                @ 020B27A8 1010a0e3
    add      r2, r2, #0x48            @ 020B27AC 482082e2
    mov      r8, r6                   @ 020B27B0 0680a0e1
    bl       sub_020CA888             @ 020B27B4 336000eb
    .thumb
loc_020B27B8:
    str      r0, [r0, r0]             @ 020B27B8 0050
    b        loc_020B2F7E             @ 020B27BA e0e3
loc_020B27BC:
    movs     r0, r0                   @ 020B27BC 0000
    b        loc_020B22EA             @ 020B27BE 94e5
    .word    0xE590001C          @ 020B27C0
    .word    0xE0800106          @ 020B27C4
    .word    0xE59000DC          @ 020B27C8
    .word    0xE1500005          @ 020B27CC
    .word    0x0A000004          @ 020B27D0
    .word    0xEBFF6BFE          @ 020B27D4
    .word    0xE5940000          @ 020B27D8
    .word    0xE590001C          @ 020B27DC
    .word    0xE0800106          @ 020B27E0
    .word    0xE58050DC          @ 020B27E4
    .word    0xE2860001          @ 020B27E8
    .word    0xE1A00800          @ 020B27EC
    .word    0xE1A06840          @ 020B27F0
    .word    0xE3560002          @ 020B27F4
    .word    0xBAFFFFEF          @ 020B27F8
    .word    0xE5940000          @ 020B27FC
    .word    0xE3A01061          @ 020B2800
    .word    0xE590001C          @ 020B2804
    .word    0xE3A02070          @ 020B2808
    .word    0xE5900000          @ 020B280C
    .word    0xE28D7008          @ 020B2810
    .word    0xE3500001          @ 020B2814
    .word    0xE5940000          @ 020B2818
    .word    0xE58D1008          @ 020B281C
    .word    0xE590101C          @ 020B2820
    .word    0xE3A09000          @ 020B2824
    .word    0xE1D111F0          @ 020B2828
    .word    0x03A09001          @ 020B282C
    .word    0xE3A06037          @ 020B2830
    .word    0xE5CD1020          @ 020B2834
    .word    0xE590101C          @ 020B2838
    .word    0xE5913004          @ 020B283C
    .word    0xE1A01006          @ 020B2840
    .word    0xE58D200C          @ 020B2844
    .word    0xE5CD3021          @ 020B2848
    .word    0xE590301C          @ 020B284C
    .word    0xE1A02009          @ 020B2850
    .word    0xE1D330FE          @ 020B2854
    .word    0xE1A03183          @ 020B2858
    .word    0xE2833018          @ 020B285C
    .word    0xE58D3010          @ 020B2860
    .word    0xE590001C          @ 020B2864
    .word    0xE58D8000          @ 020B2868
    .word    0xE58D7004          @ 020B286C
loc_020B2870:
    adds     r0, #0xfa                @ 020B2870 fa30
    b        loc_020B2C16             @ 020B2872 d0e1
    .word    0xE2800048          @ 020B2874
    .word    0xE20330FF          @ 020B2878
    .word    0xEB005FD4          @ 020B287C
    .word    0xE5940000          @ 020B2880
    .word    0xE590001C          @ 020B2884
    .word    0xE1D012D4          @ 020B2888
    .word    0xE2800048          @ 020B288C
    .word    0xE2811018          @ 020B2890
    .word    0xEB006025          @ 020B2894
    .word    0xE3A05080          @ 020B2898
    .word    0xE5943000          @ 020B289C
    .word    0xE58D500C          @ 020B28A0
    .word    0xE593001C          @ 020B28A4
    .word    0xE1A01006          @ 020B28A8
    .word    0xE1D000FE          @ 020B28AC
    .word    0xE1A02009          @ 020B28B0
    .hword   0x0180              @ 020B28B4
loc_020B28B6:
    b        loc_020B2BFA             @ 020B28B6 a0e1
    .word    0xE2800018          @ 020B28B8
    .word    0xE58D0010          @ 020B28BC
    .word    0xE593301C          @ 020B28C0
loc_020B28C4:
    strh     r0, [r0]                 @ 020B28C4 0080
    b        loc_020B23E4             @ 020B28C6 8de5
    .word    0xE58D7004          @ 020B28C8
    .word    0xE283004C          @ 020B28CC
    .word    0xE1D330FA          @ 020B28D0
    .word    0xE20330FF          @ 020B28D4
    .word    0xEB005FBD          @ 020B28D8
    .word    0xE5940000          @ 020B28DC
    .word    0xE590101C          @ 020B28E0
    .word    0xE281004C          @ 020B28E4
    .word    0xE1D112D5          @ 020B28E8
    .word    0xEB00600F          @ 020B28EC
    .word    0xE5943000          @ 020B28F0
    .word    0xE58D500C          @ 020B28F4
    .word    0xE593001C          @ 020B28F8
    .word    0xE3A0102D          @ 020B28FC
    .word    0xE1D000FE          @ 020B2900
    .word    0xE1A02009          @ 020B2904
    .word    0xE1A00180          @ 020B2908
    .word    0xE2800018          @ 020B290C
    .word    0xE58D0010          @ 020B2910
    .word    0xE593301C          @ 020B2914
    .word    0xE58D8000          @ 020B2918
    .word    0xE58D7004          @ 020B291C
    .word    0xE2830054          @ 020B2920
    .word    0xE1D330FA          @ 020B2924
    .word    0xE2833001          @ 020B2928
    .word    0xE20330FF          @ 020B292C
    .word    0xEB005FA7          @ 020B2930
    .word    0xE3A000E0          @ 020B2934
    .word    0xE5941000          @ 020B2938
    .word    0xE58D000C          @ 020B293C
    .word    0xE591001C          @ 020B2940
    .word    0xE1D000FE          @ 020B2944
    .word    0xE1A00180          @ 020B2948
    .word    0xE2800018          @ 020B294C
    .word    0xE58D0010          @ 020B2950
    .word    0xE591001C          @ 020B2954
    .word    0xE590101C          @ 020B2958
    .word    0xE3510000          @ 020B295C
    .word    0xBA000006          @ 020B2960
    .word    0xE58D8000          @ 020B2964
    .word    0xE58D7004          @ 020B2968
    .word    0xE1D030FC          @ 020B296C
    .word    0xE1A02009          @ 020B2970
    .word    0xE2800050          @ 020B2974
    .word    0xE20330FF          @ 020B2978
    .word    0xEB005F94          @ 020B297C
    .word    0xE59F44E8          @ 020B2980
    .word    0xE3A000A8          @ 020B2984
    .word    0xE5941000          @ 020B2988
    .word    0xE58D000C          @ 020B298C
    .word    0xE591001C          @ 020B2990
    .word    0xE3A0A000          @ 020B2994
    .word    0xE1D000FE          @ 020B2998
    .word    0xE28D7008          @ 020B299C
    .word    0xE1A02009          @ 020B29A0
    .word    0xE1A00180          @ 020B29A4
    .word    0xE2800008          @ 020B29A8
    .word    0xE58D0010          @ 020B29AC
    .word    0xE591001C          @ 020B29B0
    .word    0xE3A010BB          @ 020B29B4
    .word    0xE58DA000          @ 020B29B8
    .word    0xE58D7004          @ 020B29BC
    .word    0xE1D030FA          @ 020B29C0
    .word    0xE2800088          @ 020B29C4
    .word    0xE2833001          @ 020B29C8
    .word    0xE20330FF          @ 020B29CC
    .word    0xEB005F7F          @ 020B29D0
    .word    0xE3A060D4          @ 020B29D4
    .word    0xE3A0B0BB          @ 020B29D8
    .word    0xE3A05088          @ 020B29DC
loc_020B29E0:
    movs     r0, r0                   @ 020B29E0 0000
    b        loc_020B250E             @ 020B29E2 94e5
    .word    0xE58D600C          @ 020B29E4
    .word    0xE590101C          @ 020B29E8
    .word    0xE28AC004          @ 020B29EC
    .word    0xE1D130FE          @ 020B29F0
    .word    0xE1A0100B          @ 020B29F4
    .word    0xE1A02009          @ 020B29F8
    .word    0xE1A03183          @ 020B29FC
    .word    0xE2833020          @ 020B2A00
    .word    0xE083320A          @ 020B2A04
    .hword   0x3010              @ 020B2A08
loc_020B2A0A:
    b        loc_020B2528             @ 020B2A0A 8de5
    .word    0xE590001C          @ 020B2A0C
    .word    0xE58D8000          @ 020B2A10
    .word    0xE58D7004          @ 020B2A14
    .word    0xE1D030FA          @ 020B2A18
    .word    0xE2800048          @ 020B2A1C
    .word    0xE080010C          @ 020B2A20
    .word    0xE2833001          @ 020B2A24
    .word    0xE20330FF          @ 020B2A28
    .word    0xEB005F68          @ 020B2A2C
    .word    0xE5940000          @ 020B2A30
    .word    0xE58D500C          @ 020B2A34
    .word    0xE590101C          @ 020B2A38
    .word    0xE28AC00A          @ 020B2A3C
    .word    0xE1D130FE          @ 020B2A40
    .word    0xE3A01035          @ 020B2A44
    .word    0xE1A02009          @ 020B2A48
    .word    0xE1A03183          @ 020B2A4C
    .word    0xE2833020          @ 020B2A50
    .word    0xE083320A          @ 020B2A54
    .word    0xE58D3010          @ 020B2A58
    .word    0xE590301C          @ 020B2A5C
    .word    0xE58D8000          @ 020B2A60
    .word    0xE2830048          @ 020B2A64
    .word    0xE58D7004          @ 020B2A68
    .word    0xE1D330FA          @ 020B2A6C
    .word    0xE080010C          @ 020B2A70
    .word    0xE2833001          @ 020B2A74
    .word    0xE20330FF          @ 020B2A78
    .word    0xEB005F54          @ 020B2A7C
    .hword   0x0001              @ 020B2A80
loc_020B2A82:
    b        loc_020B2F9A             @ 020B2A82 8ae2
    .word    0xE1A00800          @ 020B2A84
    .word    0xE1A0A840          @ 020B2A88
    .word    0xE35A0006          @ 020B2A8C
    .word    0xBAFFFFD2          @ 020B2A90
    .word    0xE59F63D4          @ 020B2A94
    .word    0xE3A05001          @ 020B2A98
    .word    0xE5960000          @ 020B2A9C
    .word    0xE3A04000          @ 020B2AA0
    .word    0xE590201C          @ 020B2AA4
    .word    0xE1D212D7          @ 020B2AA8
    .word    0xE1D202D6          @ 020B2AAC
    .word    0xE1510000          @ 020B2AB0
    .word    0xAA000008          @ 020B2AB4
    .word    0xE2820088          @ 020B2AB8
    .word    0xE1A01005          @ 020B2ABC
    .word    0xEB005FA7          @ 020B2AC0
    .word    0xE5960000          @ 020B2AC4
    .word    0xE1A01008          @ 020B2AC8
    .word    0xE590001C          @ 020B2ACC
    .word    0xE2800088          @ 020B2AD0
    .word    0xEB005F95          @ 020B2AD4
    .word    0xEA000002          @ 020B2AD8
    .word    0xE1A01008          @ 020B2ADC
    .word    0xE2820088          @ 020B2AE0
    .word    0xEB005F9E          @ 020B2AE4
    .word    0xE5960000          @ 020B2AE8
    .hword   0x201C              @ 020B2AEC
loc_020B2AEE:
    b        loc_020B2612             @ 020B2AEE 90e5
    .word    0xE5921038          @ 020B2AF0
    .word    0xE5920028          @ 020B2AF4
    .word    0xE1500001          @ 020B2AF8
    .word    0xAA000008          @ 020B2AFC
    .word    0xE2820058          @ 020B2B00
    .word    0xE3A01001          @ 020B2B04
    .word    0xEB005F95          @ 020B2B08
    .word    0xE5960000          @ 020B2B0C
    .word    0xE3A01000          @ 020B2B10
    .word    0xE590001C          @ 020B2B14
    .word    0xE2800058          @ 020B2B18
    .word    0xEB005F83          @ 020B2B1C
    .word    0xEA000009          @ 020B2B20
    .word    0xDA000005          @ 020B2B24
    .word    0xE1A01005          @ 020B2B28
    .word    0xE2820058          @ 020B2B2C
    .hword   0x5F8B              @ 020B2B30
loc_020B2B32:
    add.w    r0, r0, r0               @ 020B2B32 00eb0000
    b        loc_020B2666             @ 020B2B36 96e5
    .word    0xE1A01005          @ 020B2B38
    .word    0xEAFFFFF4          @ 020B2B3C
    .word    0xE2820058          @ 020B2B40
    .word    0xE3A01000          @ 020B2B44
    .word    0xEB005F85          @ 020B2B48
    .word    0xE5960000          @ 020B2B4C
    .word    0xE590201C          @ 020B2B50
    .word    0xE1D213FC          @ 020B2B54
    .word    0xE1D202FC          @ 020B2B58
    .word    0xE1500001          @ 020B2B5C
    .word    0xAA000008          @ 020B2B60
    .word    0xE282005C          @ 020B2B64
    .word    0xE3A01001          @ 020B2B68
    .word    0xEB005F7C          @ 020B2B6C
    .word    0xE5960000          @ 020B2B70
    .word    0xE3A01000          @ 020B2B74
    .word    0xE590001C          @ 020B2B78
    .word    0xE280005C          @ 020B2B7C
    .word    0xEB005F6A          @ 020B2B80
    .word    0xEA000009          @ 020B2B84
    .word    0xDA000005          @ 020B2B88
    .word    0xE1A01005          @ 020B2B8C
    .word    0xE282005C          @ 020B2B90
    .word    0xEB005F72          @ 020B2B94
    .word    0xE5960000          @ 020B2B98
    .word    0xE1A01005          @ 020B2B9C
    .word    0xEAFFFFF4          @ 020B2BA0
loc_020B2BA4:
    lsls     r4, r3, #1               @ 020B2BA4 5c00
    b        loc_020B30AE             @ 020B2BA6 82e2
    .word    0xE3A01000          @ 020B2BA8
    .word    0xEB005F6C          @ 020B2BAC
    .word    0xE5960000          @ 020B2BB0
    .word    0xE590201C          @ 020B2BB4
    .word    0xE1D213FE          @ 020B2BB8
    .word    0xE1D202FE          @ 020B2BBC
    .word    0xE1500001          @ 020B2BC0
    .word    0xAA000008          @ 020B2BC4
    .word    0xE2820060          @ 020B2BC8
    .word    0xE3A01001          @ 020B2BCC
    .word    0xEB005F63          @ 020B2BD0
    .word    0xE5960000          @ 020B2BD4
    .word    0xE3A01000          @ 020B2BD8
    .word    0xE590001C          @ 020B2BDC
    .word    0xE2800060          @ 020B2BE0
    .word    0xEB005F51          @ 020B2BE4
    .word    0xEA000009          @ 020B2BE8
    .word    0xDA000005          @ 020B2BEC
    .word    0xE1A01005          @ 020B2BF0
    .word    0xE2820060          @ 020B2BF4
    .hword   0x5F59              @ 020B2BF8
loc_020B2BFA:
    add.w    r0, r0, r0               @ 020B2BFA 00eb0000
    b        loc_020B272E             @ 020B2BFE 96e5
    .word    0xE1A01005          @ 020B2C00
    .word    0xEAFFFFF4          @ 020B2C04
    .word    0xE2820060          @ 020B2C08
    .word    0xE3A01000          @ 020B2C0C
    .word    0xEB005F53          @ 020B2C10
    .hword   0x0000              @ 020B2C14
loc_020B2C16:
    b        loc_020B2746             @ 020B2C16 96e5
    .word    0xE590201C          @ 020B2C18
    .word    0xE1D214F0          @ 020B2C1C
    .word    0xE1D203F0          @ 020B2C20
    .word    0xE1500001          @ 020B2C24
    .word    0xAA000008          @ 020B2C28
    .word    0xE2820064          @ 020B2C2C
    .word    0xE3A01001          @ 020B2C30
    .word    0xEB005F4A          @ 020B2C34
    .word    0xE5960000          @ 020B2C38
    .word    0xE3A01000          @ 020B2C3C
    .word    0xE590001C          @ 020B2C40
    .word    0xE2800064          @ 020B2C44
    .word    0xEB005F38          @ 020B2C48
    .word    0xEA000009          @ 020B2C4C
    .word    0xDA000005          @ 020B2C50
    .word    0xE1A01005          @ 020B2C54
    .word    0xE2820064          @ 020B2C58
    .word    0xEB005F40          @ 020B2C5C
    .word    0xE5960000          @ 020B2C60
    .word    0xE1A01005          @ 020B2C64
    .word    0xEAFFFFF4          @ 020B2C68
    .hword   0x0064              @ 020B2C6C
loc_020B2C6E:
    b        loc_020B3176             @ 020B2C6E 82e2
    .word    0xE3A01000          @ 020B2C70
    .word    0xEB005F3A          @ 020B2C74
    .word    0xE5960000          @ 020B2C78
    .word    0xE590201C          @ 020B2C7C
    .word    0xE1D214F2          @ 020B2C80
    .word    0xE1D203F2          @ 020B2C84
    .word    0xE1500001          @ 020B2C88
    .word    0xAA000008          @ 020B2C8C
    .word    0xE2820068          @ 020B2C90
    .word    0xE3A01001          @ 020B2C94
    .word    0xEB005F31          @ 020B2C98
    .word    0xE5960000          @ 020B2C9C
    .word    0xE3A01000          @ 020B2CA0
    .word    0xE590001C          @ 020B2CA4
    .word    0xE2800068          @ 020B2CA8
    .word    0xEB005F1F          @ 020B2CAC
    .word    0xEA000009          @ 020B2CB0
    .word    0xDA000005          @ 020B2CB4
    .word    0xE1A01005          @ 020B2CB8
    .word    0xE2820068          @ 020B2CBC
    .word    0xEB005F27          @ 020B2CC0
    .word    0xE5960000          @ 020B2CC4
    .word    0xE1A01005          @ 020B2CC8
    .word    0xEAFFFFF4          @ 020B2CCC
    .word    0xE2820068          @ 020B2CD0
    .word    0xE3A01000          @ 020B2CD4
    .word    0xEB005F21          @ 020B2CD8
    .word    0xE5960000          @ 020B2CDC
    .word    0xE590201C          @ 020B2CE0
    .word    0xE1D214F4          @ 020B2CE4
    .word    0xE1D203F4          @ 020B2CE8
    .word    0xE1500001          @ 020B2CEC
    .word    0xAA000008          @ 020B2CF0
    .word    0xE282006C          @ 020B2CF4
    .word    0xE3A01001          @ 020B2CF8
    .word    0xEB005F18          @ 020B2CFC
    .word    0xE5960000          @ 020B2D00
    .word    0xE3A01000          @ 020B2D04
    .word    0xE590001C          @ 020B2D08
    .word    0xE280006C          @ 020B2D0C
    .hword   0x5F06              @ 020B2D10
loc_020B2D12:
    add.w    r0, r0, sb               @ 020B2D12 00eb0900
    and.w    r0, r0, r5               @ 020B2D16 00ea0500
    bge      loc_020B2D1E             @ 020B2D1A 00da
    asrs     r5, r0, #0x20            @ 020B2D1C 0510
loc_020B2D1E:
    b        loc_020B3062             @ 020B2D1E a0e1
    .word    0xE282006C          @ 020B2D20
    .word    0xEB005F0E          @ 020B2D24
    .word    0xE5960000          @ 020B2D28
    .word    0xE1A01005          @ 020B2D2C
    .word    0xEAFFFFF4          @ 020B2D30
    .word    0xE282006C          @ 020B2D34
    .word    0xE3A01000          @ 020B2D38
    .word    0xEB005F08          @ 020B2D3C
    .word    0xE5961000          @ 020B2D40
    .word    0xE3A03002          @ 020B2D44
    .hword   0x001C              @ 020B2D48
loc_020B2D4A:
    b        loc_020B2870             @ 020B2D4A 91e5
    .word    0xE3A02004          @ 020B2D4C
    .word    0xE5907000          @ 020B2D50
    .word    0xE3A00010          @ 020B2D54
    .word    0xE58D003C          @ 020B2D58
    .word    0xE58D702C          @ 020B2D5C
    .word    0xE58D4030          @ 020B2D60
    .word    0xE58D3034          @ 020B2D64
    .word    0xE58D2038          @ 020B2D68
    .word    0xE591201C          @ 020B2D6C
    .word    0xE28D002C          @ 020B2D70
    .word    0xE1D220FE          @ 020B2D74
    .word    0xE1A02182          @ 020B2D78
    .word    0xE2822008          @ 020B2D7C
    .word    0xE58D2040          @ 020B2D80
    .word    0xE591201C          @ 020B2D84
    .word    0xE1D221F0          @ 020B2D88
    .word    0xE58D2044          @ 020B2D8C
    .word    0xE591201C          @ 020B2D90
    .word    0xE5922004          @ 020B2D94
    .word    0xE58D2048          @ 020B2D98
    .hword   0x101C              @ 020B2D9C
loc_020B2D9E:
    b        loc_020B28C4             @ 020B2D9E 91e5
    .word    0xE1D110FA          @ 020B2DA0
    .word    0xE2811002          @ 020B2DA4
    .word    0xE20110FF          @ 020B2DA8
    .word    0xE58D104C          @ 020B2DAC
    .word    0xEBFF6A72          @ 020B2DB0
    .word    0xE5961000          @ 020B2DB4
    .word    0xE591101C          @ 020B2DB8
    .word    0xE58100DC          @ 020B2DBC
    .word    0xE5960000          @ 020B2DC0
    .word    0xE590101C          @ 020B2DC4
    .word    0xE5910014          @ 020B2DC8
    .word    0xE5911018          @ 020B2DCC
    .word    0xEBFFEC0A          @ 020B2DD0
    .word    0xEBFFEC22          @ 020B2DD4
    .word    0xE3500000          @ 020B2DD8
    .word    0x0A000005          @ 020B2DDC
    .word    0xE5962000          @ 020B2DE0
    .word    0xE280100E          @ 020B2DE4
    .word    0xE592001C          @ 020B2DE8
    .word    0xE59000DC          @ 020B2DEC
    .word    0xEBFF6AD6          @ 020B2DF0
    .word    0xEA000004          @ 020B2DF4
    .word    0xE5960000          @ 020B2DF8
    .word    0xE590101C          @ 020B2DFC
    .word    0xE59100DC          @ 020B2E00
    .word    0xE5911020          @ 020B2E04
    .word    0xEBFF6A98          @ 020B2E08
    .word    0xE3A02003          @ 020B2E0C
    .word    0xE3A01084          @ 020B2E10
    .word    0xE5960000          @ 020B2E14
    .word    0xE58D5034          @ 020B2E18
    .word    0xE58D2038          @ 020B2E1C
    .word    0xE58D5030          @ 020B2E20
    .word    0xE58D103C          @ 020B2E24
    .word    0xE590101C          @ 020B2E28
    .word    0xE28D002C          @ 020B2E2C
    .word    0xE1D110FE          @ 020B2E30
    .word    0xE1A01181          @ 020B2E34
    .word    0xE2811010          @ 020B2E38
    .word    0xE58D1040          @ 020B2E3C
    .word    0xEBFF6A4E          @ 020B2E40
    .word    0xE5962000          @ 020B2E44
    .word    0xE59F1024          @ 020B2E48
    .word    0xE592201C          @ 020B2E4C
    .word    0xE58200E0          @ 020B2E50
    .word    0xE5960000          @ 020B2E54
    .word    0xE590001C          @ 020B2E58
    .word    0xE1D022D6          @ 020B2E5C
    .word    0xE59000E0          @ 020B2E60
    .word    0xEBFF6A9D          @ 020B2E64
    .word    0xE28DD050          @ 020B2E68
    .word    0xE8BD8FF8          @ 020B2E6C
    .word    0x0223A7CC          @ 020B2E70
    .word    0x02159608          @ 020B2E74

@ ======================================================================
@ sub_020B2E78  [arm]  addr=0x020B2E78 size=0x50  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B2E78:
    .arm
    push     {r4, lr}                 @ 020B2E78 10402de9
    mov      r4, r1                   @ 020B2E7C 0140a0e1
    cmp      r0, #0x178               @ 020B2E80 5e0f50e3
    movhs    r0, #0                   @ 020B2E84 0000a023
    pophs    {r4, pc}                 @ 020B2E88 1080bd28
    .thumb
    b        loc_020B2B32             @ 020B2E8C 51e6
    .hword   0xEBFF              @ 020B2E8E
    .word    0xE3500000          @ 020B2E90
    .word    0x15900000          @ 020B2E94
    .word    0x13500000          @ 020B2E98
    .word    0x03A00000          @ 020B2E9C
    .word    0x08BD8010          @ 020B2EA0
    .word    0xE1D000F0          @ 020B2EA4
    .word    0xE3500000          @ 020B2EA8
    .word    0x03A00000          @ 020B2EAC
    .word    0x08BD8010          @ 020B2EB0
    .word    0xE3540000          @ 020B2EB4
    .word    0x13500000          @ 020B2EB8
    .word    0xB3A00000          @ 020B2EBC
    .word    0xA3A00001          @ 020B2EC0
    .word    0xE8BD8010          @ 020B2EC4

@ ======================================================================
@ sub_020B2EC8  [arm]  addr=0x020B2EC8 size=0x8  category=unknown
@   - General logic (not yet identified)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B2EC8:
    .arm
    mov      r2, #0                   @ 020B2EC8 0020a0e3
    mov      r1, r2                   @ 020B2ECC 0210a0e1

@ ======================================================================
@ sub_020B2ED0  [arm]  addr=0x020B2ED0 size=0x18  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B2ED0
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B2ED0:
    .arm
    str      r1, [r0, r2, lsl #3]     @ 020B2ED0 821180e7
    add      r2, r2, #1               @ 020B2ED4 012082e2
    cmp      r2, #0x178               @ 020B2ED8 5e0f52e3
    blt      sub_020B2ED0             @ 020B2EDC fbffffba
    mov      r0, #1                   @ 020B2EE0 0100a0e3
    bx       lr                       @ 020B2EE4 1eff2fe1

@ ======================================================================
@ sub_020B2EE8  [arm]  addr=0x020B2EE8 size=0x90  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B2EE8:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B2EE8 f8402de9
    mov      r6, r1                   @ 020B2EEC 0160a0e1
    mov      r4, #0                   @ 020B2EF0 0040a0e3
    mov      r7, r0                   @ 020B2EF4 0070a0e1
    mov      r0, r6                   @ 020B2EF8 0600a0e1
    .thumb
loc_020B2EFC:
    asrs     r4, r0, #0x20            @ 020B2EFC 0410
    b        loc_020B3242             @ 020B2EFE a0e1
    .word    0xE1A05002          @ 020B2F00
    .word    0xEBFFFFDB          @ 020B2F04
    .word    0xE3500000          @ 020B2F08
    .word    0x01A00004          @ 020B2F0C
    .word    0x08BD80F8          @ 020B2F10
    .word    0xE3550000          @ 020B2F14
    .word    0x00870186          @ 020B2F18
    .word    0x05900004          @ 020B2F1C
    .word    0x01A00B00          @ 020B2F20
    .word    0x01A00B20          @ 020B2F24
    .word    0x08BD80F8          @ 020B2F28
    .word    0xE3550001          @ 020B2F2C
    .word    0x00870186          @ 020B2F30
    .word    0x05900004          @ 020B2F34
    .word    0x01A00600          @ 020B2F38
    .word    0x01A00B20          @ 020B2F3C
    .word    0x08BD80F8          @ 020B2F40
    .word    0xE3550002          @ 020B2F44
    .word    0x00870186          @ 020B2F48
    .word    0x05900004          @ 020B2F4C
    .word    0x01A00100          @ 020B2F50
    .word    0x01A00B20          @ 020B2F54
    .hword   0x80F8              @ 020B2F58
loc_020B2F5A:
    lsrs     r5, r7, #2               @ 020B2F5A bd08
    movs     r3, r0                   @ 020B2F5C 0300
    b        loc_020B360C             @ 020B2F5E 55e3
    .word    0x00870186          @ 020B2F60
    .word    0x05900004          @ 020B2F64
    .word    0x01A00080          @ 020B2F68
    .word    0x01A04FA0          @ 020B2F6C
    .word    0xE1A00004          @ 020B2F70
    .word    0xE8BD80F8          @ 020B2F74

@ ======================================================================
@ sub_020B2F78  [arm]  addr=0x020B2F78 size=0x15C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B2E78
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B2F78:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020B2F78 f0412de9
    mov      r7, r1                   @ 020B2F7C 0170a0e1
    mov      r5, #0                   @ 020B2F80 0050a0e3
    mov      r8, r0                   @ 020B2F84 0080a0e1
    mov      r0, r7                   @ 020B2F88 0700a0e1
    mov      r1, r5                   @ 020B2F8C 0510a0e1
    mov      r6, r2                   @ 020B2F90 0260a0e1
    mov      r4, r3                   @ 020B2F94 0340a0e1
    bl       sub_020B2E78             @ 020B2F98 b6ffffeb
    cmp      r0, #0                   @ 020B2F9C 000050e3
    moveq    r0, r5                   @ 020B2FA0 0500a001
    popeq    {r4, r5, r6, r7, r8, pc} @ 020B2FA4 f081bd08
    cmp      r6, #0                   @ 020B2FA8 000056e3
    bne      loc_020B2FF4             @ 020B2FAC 1000001a
    ldr      r0, [pc, #0x110]         @ 020B2FB0 10019fe5
    cmp      r4, r0                   @ 020B2FB4 000054e1
    movgt    r4, r0                   @ 020B2FB8 0040a0c1
    bgt      loc_020B2FC8             @ 020B2FBC 010000ca
    cmp      r4, #0                   @ 020B2FC0 000054e3
    movlt    r4, r5                   @ 020B2FC4 0540a0b1
loc_020B2FC8:
    add      r3, r8, r7, lsl #3       @ 020B2FC8 873188e0
    mov      r0, #0x400               @ 020B2FCC 010ba0e3
    rsb      r0, r0, #0               @ 020B2FD0 000060e2
    ldr      r2, [r3, #4]             @ 020B2FD4 042093e5
    and      r1, r4, r0, lsr #22      @ 020B2FD8 201b04e0
    and      r0, r2, r0               @ 020B2FDC 000002e0
    orr      r1, r0, r1               @ 020B2FE0 011080e1
    lsl      r0, r1, #0x16            @ 020B2FE4 010ba0e1
    str      r1, [r3, #4]             @ 020B2FE8 041083e5
    lsr      r0, r0, #0x16            @ 020B2FEC 200ba0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020B2FF0 f081bde8
loc_020B2FF4:
    cmp      r6, #1                   @ 020B2FF4 010056e3
    bne      loc_020B303C             @ 020B2FF8 0f00001a
    ldr      r0, [pc, #0xc4]          @ 020B2FFC c4009fe5
    cmp      r4, r0                   @ 020B3000 000054e1
    movgt    r4, r0                   @ 020B3004 0040a0c1
    bgt      loc_020B3014             @ 020B3008 010000ca
    cmp      r4, #0                   @ 020B300C 000054e3
    movlt    r4, r5                   @ 020B3010 0540a0b1
loc_020B3014:
    add      r3, r8, r7, lsl #3       @ 020B3014 873188e0
    ldr      r2, [r3, #4]             @ 020B3018 042093e5
    ldr      r0, [pc, #0xa8]          @ 020B301C a8009fe5
    lsl      r1, r4, #0x16            @ 020B3020 041ba0e1
    and      r0, r2, r0               @ 020B3024 000002e0
    orr      r1, r0, r1, lsr #12      @ 020B3028 211680e1
    lsl      r0, r1, #0xc             @ 020B302C 0106a0e1
    str      r1, [r3, #4]             @ 020B3030 041083e5
    lsr      r0, r0, #0x16            @ 020B3034 200ba0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020B3038 f081bde8
loc_020B303C:
    cmp      r6, #2                   @ 020B303C 020056e3
    bne      loc_020B3080             @ 020B3040 0e00001a
    cmp      r4, #0xff                @ 020B3044 ff0054e3
    movgt    r4, #0xff                @ 020B3048 ff40a0c3
    bgt      loc_020B3058             @ 020B304C 010000ca
    cmp      r4, #0                   @ 020B3050 000054e3
    movlt    r4, r5                   @ 020B3054 0540a0b1
loc_020B3058:
    add      r3, r8, r7, lsl #3       @ 020B3058 873188e0
    ldr      r2, [r3, #4]             @ 020B305C 042093e5
    ldr      r0, [pc, #0x68]          @ 020B3060 68009fe5
    lsl      r1, r4, #0x16            @ 020B3064 041ba0e1
    and      r0, r2, r0               @ 020B3068 000002e0
    orr      r1, r0, r1, lsr #2       @ 020B306C 211180e1
    lsl      r0, r1, #2               @ 020B3070 0101a0e1
    str      r1, [r3, #4]             @ 020B3074 041083e5
    lsr      r0, r0, #0x16            @ 020B3078 200ba0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020B307C f081bde8
loc_020B3080:
    cmp      r6, #3                   @ 020B3080 030056e3
    bne      loc_020B30C0             @ 020B3084 0d00001a
    cmp      r4, #1                   @ 020B3088 010054e3
    movgt    r4, #1                   @ 020B308C 0140a0c3
    bgt      loc_020B309C             @ 020B3090 010000ca
    cmp      r4, #0                   @ 020B3094 000054e3
    movlt    r4, r5                   @ 020B3098 0540a0b1
loc_020B309C:
    add      r2, r8, r7, lsl #3       @ 020B309C 872188e0
    ldr      r1, [r2, #4]             @ 020B30A0 041092e5
    lsl      r0, r4, #0x1f            @ 020B30A4 840fa0e1
    bic      r1, r1, #0x40000000      @ 020B30A8 0111c1e3
    orr      r1, r1, r0, lsr #1       @ 020B30AC a01081e1
    lsl      r0, r1, #1               @ 020B30B0 8100a0e1
    str      r1, [r2, #4]             @ 020B30B4 041082e5
    lsr      r0, r0, #0x1f            @ 020B30B8 a00fa0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020B30BC f081bde8
loc_020B30C0:
    mov      r0, r5                   @ 020B30C0 0500a0e1
    pop      {r4, r5, r6, r7, r8, pc} @ 020B30C4 f081bde8
    .word    0x000003E7          @ 020B30C8
    .word    0xFFF003FF          @ 020B30CC
    .word    0xC00FFFFF          @ 020B30D0

@ ======================================================================
@ sub_020B30D4  [arm]  addr=0x020B30D4 size=0x18C  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 0 known site(s)
@ ======================================================================
sub_020B30D4:
    .arm
    push     {r4, r5, r6, r7, r8, lr} @ 020B30D4 f0412de9
    mov      r7, r1                   @ 020B30D8 0170a0e1
    mov      r4, #0                   @ 020B30DC 0040a0e3
    mov      r8, r0                   @ 020B30E0 0080a0e1
    mov      r0, r7                   @ 020B30E4 0700a0e1
    mov      r1, r4                   @ 020B30E8 0410a0e1
    mov      r6, r2                   @ 020B30EC 0260a0e1
    .thumb
loc_020B30F0:
    str      r3, [r0, r0]             @ 020B30F0 0350
    b        loc_020B3436             @ 020B30F2 a0e1
    .word    0xEBFFFF5F          @ 020B30F4
    .word    0xE3500000          @ 020B30F8
    .word    0x01A00004          @ 020B30FC
    .word    0x08BD81F0          @ 020B3100
    .word    0xE3560000          @ 020B3104
    .word    0x1A000013          @ 020B3108
    .word    0xE088C187          @ 020B310C
    .word    0xE59C1004          @ 020B3110
    .word    0xE59F0138          @ 020B3114
    .word    0xE1A01B01          @ 020B3118
    .word    0xE0853B21          @ 020B311C
    .word    0xE1530000          @ 020B3120
    .word    0xC1A03000          @ 020B3124
    .word    0xCA000001          @ 020B3128
    .word    0xE3530000          @ 020B312C
    .word    0xB1A03004          @ 020B3130
    .word    0xE3A00B01          @ 020B3134
    .word    0xE2600000          @ 020B3138
    .word    0xE59C2004          @ 020B313C
    .word    0xE0031B20          @ 020B3140
    .word    0xE0020000          @ 020B3144
    .word    0xE1801001          @ 020B3148
    .word    0xE1A00B01          @ 020B314C
    .word    0xE58C1004          @ 020B3150
    .word    0xE1A00B20          @ 020B3154
    .word    0xE8BD81F0          @ 020B3158
    .word    0xE3560001          @ 020B315C
    .word    0x1A000012          @ 020B3160
    .word    0xE088C187          @ 020B3164
    .word    0xE59C1004          @ 020B3168
    .word    0xE59F00E0          @ 020B316C
    .word    0xE1A01601          @ 020B3170
    .hword   0x3B21              @ 020B3174
loc_020B3176:
    b        loc_020B3284             @ 020B3176 85e0
    .word    0xE1530000          @ 020B3178
    .word    0xC1A03000          @ 020B317C
    .word    0xCA000001          @ 020B3180
    .word    0xE3530000          @ 020B3184
    .word    0xB1A03004          @ 020B3188
    .word    0xE59C2004          @ 020B318C
    .word    0xE59F00C0          @ 020B3190
    .word    0xE1A01B03          @ 020B3194
    .word    0xE0020000          @ 020B3198
    .word    0xE1801621          @ 020B319C
    .word    0xE1A00601          @ 020B31A0
    .word    0xE58C1004          @ 020B31A4
    .word    0xE1A00B20          @ 020B31A8
    .word    0xE8BD81F0          @ 020B31AC
    .word    0xE3560002          @ 020B31B0
    .word    0x1A000011          @ 020B31B4
    .word    0xE088C187          @ 020B31B8
    .word    0xE59C0004          @ 020B31BC
    .word    0xE1A00100          @ 020B31C0
    .word    0xE0853B20          @ 020B31C4
    .word    0xE35300FF          @ 020B31C8
    .word    0xC3A030FF          @ 020B31CC
    .word    0xCA000001          @ 020B31D0
    .word    0xE3530000          @ 020B31D4
    .word    0xB1A03004          @ 020B31D8
    .word    0xE59C2004          @ 020B31DC
    .word    0xE59F0074          @ 020B31E0
    .word    0xE1A01B03          @ 020B31E4
    .word    0xE0020000          @ 020B31E8
    .word    0xE1801121          @ 020B31EC
    .word    0xE1A00101          @ 020B31F0
    .word    0xE58C1004          @ 020B31F4
    .word    0xE1A00B20          @ 020B31F8
    .word    0xE8BD81F0          @ 020B31FC
    .word    0xE3560003          @ 020B3200
    .word    0x1A000010          @ 020B3204
    .word    0xE0882187          @ 020B3208
    .word    0xE5920004          @ 020B320C
    .word    0xE1A00080          @ 020B3210
    .word    0xE0853FA0          @ 020B3214
    .word    0xE3530001          @ 020B3218
    .word    0xC3A03001          @ 020B321C
    .word    0xCA000001          @ 020B3220
    .word    0xE3530000          @ 020B3224
    .word    0xB1A03004          @ 020B3228
    .word    0xE5921004          @ 020B322C
    .word    0xE1A00F83          @ 020B3230
    .word    0xE3C11101          @ 020B3234
    .word    0xE18110A0          @ 020B3238
    .word    0xE1A00081          @ 020B323C
    .hword   0x1004              @ 020B3240
loc_020B3242:
    b        loc_020B2D4A             @ 020B3242 82e5
    .word    0xE1A00FA0          @ 020B3244
    .word    0xE8BD81F0          @ 020B3248
    .word    0xE1A00004          @ 020B324C
    .word    0xE8BD81F0          @ 020B3250
    .word    0x000003E7          @ 020B3254
    .word    0xFFF003FF          @ 020B3258
    .word    0xC00FFFFF          @ 020B325C

@ ======================================================================
@ sub_020B3260  [arm]  addr=0x020B3260 size=0x74  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 3 known site(s)
@ ======================================================================
sub_020B3260:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B3260 f84f2de9
    mov      r7, #0                   @ 020B3264 0070a0e3
    mov      sl, r0                   @ 020B3268 00a0a0e1
    mov      sb, r1                   @ 020B326C 0190a0e1
    mov      fp, r2                   @ 020B3270 02b0a0e1
    mov      r8, r7                   @ 020B3274 0780a0e1
    mov      r6, r7                   @ 020B3278 0760a0e1
    mov      r4, #3                   @ 020B327C 0340a0e3
    mov      r5, #1                   @ 020B3280 0150a0e3
    .thumb
loc_020B3284:
    movs     r6, r0                   @ 020B3284 0600
    b        loc_020B35CA             @ 020B3286 a0e1
    .word    0xE1A01005          @ 020B3288
    .word    0xEBFFFEF9          @ 020B328C
    .word    0xE3500000          @ 020B3290
    .word    0x0A000006          @ 020B3294
    .word    0xE1A0000A          @ 020B3298
    .word    0xE1A01006          @ 020B329C
    .word    0xE1A02004          @ 020B32A0
    .word    0xE2888001          @ 020B32A4
    .word    0xEBFFFF0E          @ 020B32A8
    .word    0xE3500000          @ 020B32AC
    .word    0xC2877001          @ 020B32B0
    .word    0xE2866001          @ 020B32B4
    .word    0xE3560F5E          @ 020B32B8
    .word    0xBAFFFFF0          @ 020B32BC
    .hword   0x0000              @ 020B32C0
loc_020B32C2:
    b        loc_020B3978             @ 020B32C2 59e3
    .word    0x15897000          @ 020B32C4
    .word    0xE35B0000          @ 020B32C8
    .word    0x158B8000          @ 020B32CC
    .word    0xE8BD8FF8          @ 020B32D0

@ ======================================================================
@ sub_020B32D4  [arm]  addr=0x020B32D4 size=0x24  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B32D4:
    .arm
    ldr      r0, [pc, #0x18]          @ 020B32D4 18009fe5
    mov      r1, #0                   @ 020B32D8 0010a0e3
    str      r1, [r0, #0x14]          @ 020B32DC 141080e5
    str      r1, [r0, #0x10]          @ 020B32E0 101080e5
    str      r1, [r0, #0xc]           @ 020B32E4 0c1080e5
    str      r1, [r0, #0x18]          @ 020B32E8 181080e5
    str      r1, [r0, #4]             @ 020B32EC 041080e5
    bx       lr                       @ 020B32F0 1eff2fe1
    .word    0x0223A7D0          @ 020B32F4

@ ======================================================================
@ sub_020B32F8  [arm]  addr=0x020B32F8 size=0x40  category=unknown
@   - References strings: "/STAGE_DATA.PAK"
@   - Calls: fs_load_file
@   - Called from 8 known site(s)
@ ======================================================================
sub_020B32F8:
    .arm
    push     {r4, lr}                 @ 020B32F8 10402de9
    ldr      r4, [pc, #0x2c]          @ 020B32FC 2c409fe5
    ldr      r0, [r4, #0x10]          @ 020B3300 100094e5
    cmp      r0, #0                   @ 020B3304 000050e3
    bne      loc_020B331C             @ 020B3308 0300001a
    ldr      r0, [pc, #0x20]          @ 020B330C 20009fe5 | string "/STAGE_DATA.PAK"
    mov      r1, #0                   @ 020B3310 0010a0e3
    bl       fs_load_file             @ 020B3314 a55bffeb
    str      r0, [r4, #0x10]          @ 020B3318 100084e5
loc_020B331C:
    ldr      r0, [pc, #0xc]           @ 020B331C 0c009fe5
    ldr      r1, [r0, #0x14]          @ 020B3320 141090e5
    add      r1, r1, #1               @ 020B3324 011081e2
loc_020B3328:
    str      r1, [r0, #0x14]          @ 020B3328 141080e5
    pop      {r4, pc}                 @ 020B332C 1080bde8
    .word    0x0223A7D0          @ 020B3330
    .word    0x02159B8C          @ 020B3334 | ptr to string "/STAGE_DATA.PAK"

@ ======================================================================
@ sub_020B3338  [arm]  addr=0x020B3338 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 8 known site(s)
@ ======================================================================
sub_020B3338:
    .arm
    push     {r4, lr}                 @ 020B3338 10402de9
    ldr      r0, [pc, #0x44]          @ 020B333C 44009fe5
    ldr      r4, [r0, #0x10]          @ 020B3340 104090e5
    cmp      r4, #0                   @ 020B3344 000054e3
    ldrne    r1, [r0, #0x14]          @ 020B3348 14109015
    subne    r1, r1, #1               @ 020B334C 01104112
    strne    r1, [r0, #0x14]          @ 020B3350 14108015
    cmpne    r1, #1                   @ 020B3354 01005113
    popge    {r4, pc}                 @ 020B3358 1080bda8
    cmp      r4, #0                   @ 020B335C 000054e3
    beq      loc_020B3368             @ 020B3360 0000000a
    bl       alloc_count_dec          @ 020B3364 711bffeb
loc_020B3368:
    ldr      r0, [pc, #0x1c]          @ 020B3368 1c009fe5
    mov      r1, r4                   @ 020B336C 0410a0e1
    ldr      r0, [r0]                 @ 020B3370 000090e5
    bl       heap_free                @ 020B3374 e0d4fdeb
    ldr      r0, [pc, #8]             @ 020B3378 08009fe5
    mov      r1, #0                   @ 020B337C 0010a0e3
    str      r1, [r0, #0x10]          @ 020B3380 101080e5
    pop      {r4, pc}                 @ 020B3384 1080bde8
    .word    0x0223A7D0          @ 020B3388
    .word    0x02173614          @ 020B338C

@ ======================================================================
@ sub_020B3390  [arm]  addr=0x020B3390 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B35BC
@   - Called from 7 known site(s)
@ ======================================================================
sub_020B3390:
    .arm
    push     {r3, lr}                 @ 020B3390 08402de9
    bl       sub_020B35BC             @ 020B3394 880000eb
    cmn      r0, #1                   @ 020B3398 010070e3
    ldrne    r1, [pc, #0xc]           @ 020B339C 0c109f15
    moveq    r0, #0                   @ 020B33A0 0000a003
    ldrne    r1, [r1, #0x10]          @ 020B33A4 10109115
    addne    r0, r1, r0, lsl #6       @ 020B33A8 00038110
    pop      {r3, pc}                 @ 020B33AC 0880bde8
    .word    0x0223A7D0          @ 020B33B0

@ ======================================================================
@ thunk_020B33B4  [thumb]  addr=0x020B33B4 size=0x6C  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 2 known site(s)
@ ======================================================================
thunk_020B33B4:
    .thumb
    eors     r0, r6                   @ 020B33B4 7040
    push.w   {r4, r6, ip}             @ 020B33B6 2de95010
    b        loc_020B2EFC             @ 020B33BA 9fe5
    .word    0xE1A06000          @ 020B33BC
    .word    0xE5910000          @ 020B33C0
    .word    0xE59F1048          @ 020B33C4
    .word    0xE3A02004          @ 020B33C8
    .word    0xEBFDD4BE          @ 020B33CC
    .word    0xE1B05000          @ 020B33D0
    .word    0x0A000000          @ 020B33D4
    .word    0xEBFF1B4E          @ 020B33D8
    .word    0xE59F4034          @ 020B33DC
    .word    0xE59F0034          @ 020B33E0
    .word    0xE59F3028          @ 020B33E4
    .word    0xE1A02005          @ 020B33E8
    .word    0xE584500C          @ 020B33EC
    .word    0xE2861002          @ 020B33F0
    .word    0xEBFF5BAA          @ 020B33F4
    .word    0xE594100C          @ 020B33F8
    .word    0xE591000C          @ 020B33FC
    .word    0xE0800001          @ 020B3400
    .word    0xE581000C          @ 020B3404
    .word    0xE594000C          @ 020B3408
    .word    0xE8BD8070          @ 020B340C
    .word    0x02173614          @ 020B3410
    .word    0x00004240          @ 020B3414
    .word    0x0223A7D0          @ 020B3418
    .word    0x02159B9C          @ 020B341C | ptr to string "/STAGE_DATA.PAK"

@ ======================================================================
@ sub_020B3420  [arm]  addr=0x020B3420 size=0x30  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B32F8, sub_020B3390, sub_020B3338
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3420:
    .arm
    push     {r4, lr}                 @ 020B3420 10402de9
    mov      r4, r0                   @ 020B3424 0040a0e1
    bl       sub_020B32F8             @ 020B3428 b2ffffeb
    mov      r0, r4                   @ 020B342C 0400a0e1
    bl       sub_020B3390             @ 020B3430 d6ffffeb
    ldr      r1, [r0, #0x20]          @ 020B3434 201090e5
    tst      r1, #0x10                @ 020B3438 100011e3
    ldrne    r4, [r0, #0xc]           @ 020B343C 0c409015
    mvneq    r4, #0                   @ 020B3440 0040e003
    bl       sub_020B3338             @ 020B3444 bbffffeb
    mov      r0, r4                   @ 020B3448 0400a0e1
    pop      {r4, pc}                 @ 020B344C 1080bde8

@ ======================================================================
@ sub_020B3450  [arm]  addr=0x020B3450 size=0x6C  category=unknown
@   - General logic (not yet identified)
@   - Calls: heap_alloc, alloc_count_inc, sub_020B34F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3450:
    .arm
    push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} @ 020B3450 f84f2de9
    mov      sl, r0                   @ 020B3454 00a0a0e1
    ldr      r0, [pc, #0x114]         @ 020B3458 14019fe5
    ldr      r1, [sl, #8]             @ 020B345C 08109ae5
    ldr      r0, [r0]                 @ 020B3460 000090e5
    lsl      r1, r1, #2               @ 020B3464 0111a0e1
    mov      r2, #4                   @ 020B3468 0420a0e3
    mvn      fp, #0                   @ 020B346C 00b0e0e3
    bl       heap_alloc               @ 020B3470 95d4fdeb
    movs     r8, r0                   @ 020B3474 0080b0e1
    beq      loc_020B3480             @ 020B3478 0000000a
    bl       alloc_count_inc          @ 020B347C 251bffeb
loc_020B3480:
    ldr      r0, [pc, #0xec]          @ 020B3480 ec009fe5
    ldr      r1, [sl, #8]             @ 020B3484 08109ae5
    ldr      r0, [r0]                 @ 020B3488 000090e5
    lsl      r1, r1, #2               @ 020B348C 0111a0e1
    mov      r2, #4                   @ 020B3490 0420a0e3
    bl       heap_alloc               @ 020B3494 8cd4fdeb
    movs     sb, r0                   @ 020B3498 0090b0e1
    beq      loc_020B34A4             @ 020B349C 0000000a
    bl       alloc_count_inc          @ 020B34A0 1c1bffeb
loc_020B34A4:
    ldr      r0, [sl, #8]             @ 020B34A4 08009ae5
    mov      r6, #0                   @ 020B34A8 0060a0e3
    mov      r7, r6                   @ 020B34AC 0670a0e1
    mov      r5, r6                   @ 020B34B0 0650a0e1
    cmp      r0, #0                   @ 020B34B4 000050e3
    ble      sub_020B34F8             @ 020B34B8 0e0000da

@ ======================================================================
@ sub_020B34BC  [arm]  addr=0x020B34BC size=0x3C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B36B8, sub_020B36E4, sub_020B34BC
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B34BC:
    .arm
    mov      r0, sl                   @ 020B34BC 0a00a0e1
    mov      r1, r5                   @ 020B34C0 0510a0e1
    bl       sub_020B36B8             @ 020B34C4 7b0000eb
    mov      r4, r0                   @ 020B34C8 0040a0e1
    bl       sub_020B36E4             @ 020B34CC 840000eb
    cmp      r0, #0                   @ 020B34D0 000050e3
    ldrne    r0, [r4, #0x14]          @ 020B34D4 14009415
    strne    r5, [r8, r7, lsl #2]     @ 020B34D8 07518817
    addne    r6, r6, r0               @ 020B34DC 00608610
    strne    r6, [sb, r7, lsl #2]     @ 020B34E0 07618917
    ldr      r0, [sl, #8]             @ 020B34E4 08009ae5
    add      r5, r5, #1               @ 020B34E8 015085e2
    addne    r7, r7, #1               @ 020B34EC 01708712
    cmp      r5, r0                   @ 020B34F0 000055e1
    blt      sub_020B34BC             @ 020B34F4 f0ffffba

@ ======================================================================
@ sub_020B34F8  [arm]  addr=0x020B34F8 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020791F4, sub_020B3534
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B34F8:
    .arm
    cmp      r7, #0                   @ 020B34F8 000057e3
    beq      sub_020B3534             @ 020B34FC 0c00000a
    lsl      r0, r6, #0x10            @ 020B3500 0608a0e1
    lsr      r0, r0, #0x10            @ 020B3504 2008a0e1
    bl       sub_020791F4             @ 020B3508 3917ffeb
    cmp      r7, #0                   @ 020B350C 000057e3
    mov      r2, #0                   @ 020B3510 0020a0e3
    ble      sub_020B3534             @ 020B3514 060000da

@ ======================================================================
@ sub_020B3518  [arm]  addr=0x020B3518 size=0x1C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B3534, sub_020B3518
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3518:
    .arm
    ldr      r1, [sb, r2, lsl #2]     @ 020B3518 021199e7
    cmp      r0, r1                   @ 020B351C 010050e1
    ldrlt    fp, [r8, r2, lsl #2]     @ 020B3520 02b198b7
    blt      sub_020B3534             @ 020B3524 020000ba
    add      r2, r2, #1               @ 020B3528 012082e2
    cmp      r2, r7                   @ 020B352C 070052e1
    blt      sub_020B3518             @ 020B3530 f8ffffba

@ ======================================================================
@ sub_020B3534  [arm]  addr=0x020B3534 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B3534:
    .arm
    cmp      r8, #0                   @ 020B3534 000058e3
    beq      loc_020B3540             @ 020B3538 0000000a
    bl       alloc_count_dec          @ 020B353C fb1affeb
loc_020B3540:
    ldr      r0, [pc, #0x2c]          @ 020B3540 2c009fe5
    mov      r1, r8                   @ 020B3544 0810a0e1
    ldr      r0, [r0]                 @ 020B3548 000090e5
    bl       heap_free                @ 020B354C 6ad4fdeb
    cmp      sb, #0                   @ 020B3550 000059e3
    beq      loc_020B355C             @ 020B3554 0000000a
    bl       alloc_count_dec          @ 020B3558 f41affeb
loc_020B355C:
    ldr      r0, [pc, #0x10]          @ 020B355C 10009fe5
    mov      r1, sb                   @ 020B3560 0910a0e1
    ldr      r0, [r0]                 @ 020B3564 000090e5
    bl       heap_free                @ 020B3568 63d4fdeb
    mov      r0, fp                   @ 020B356C 0b00a0e1
    pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} @ 020B3570 f88fbde8
    .word    0x02173614          @ 020B3574

@ ======================================================================
@ sub_020B3578  [arm]  addr=0x020B3578 size=0x44  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B3578:
    .arm
    push     {r4, lr}                 @ 020B3578 10402de9
    ldr      r0, [pc, #0x30]          @ 020B357C 30009fe5
    ldr      r4, [r0, #0xc]           @ 020B3580 0c4090e5
    cmp      r4, #0                   @ 020B3584 000054e3
    popeq    {r4, pc}                 @ 020B3588 1080bd08
    beq      loc_020B3594             @ 020B358C 0000000a
    bl       alloc_count_dec          @ 020B3590 e61affeb
loc_020B3594:
    ldr      r0, [pc, #0x1c]          @ 020B3594 1c009fe5
    mov      r1, r4                   @ 020B3598 0410a0e1
    ldr      r0, [r0]                 @ 020B359C 000090e5
    bl       heap_free                @ 020B35A0 55d4fdeb
    ldr      r0, [pc, #8]             @ 020B35A4 08009fe5
    mov      r1, #0                   @ 020B35A8 0010a0e3
    str      r1, [r0, #0xc]           @ 020B35AC 0c1080e5
    pop      {r4, pc}                 @ 020B35B0 1080bde8
    .word    0x0223A7D0          @ 020B35B4
    .word    0x02173614          @ 020B35B8

@ ======================================================================
@ sub_020B35BC  [arm]  addr=0x020B35BC size=0x18  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B35BC:
    .arm
    push     {r3, lr}                 @ 020B35BC 08402de9
    ldr      r1, [pc, #0x30]          @ 020B35C0 30109fe5
    mvn      ip, #0                   @ 020B35C4 00c0e0e3
    ldr      lr, [r1, #0x10]          @ 020B35C8 10e091e5
    mov      r3, #0                   @ 020B35CC 0030a0e3
    rsb      r1, ip, #0x108           @ 020B35D0 421f6ce2

@ ======================================================================
@ sub_020B35D4  [arm]  addr=0x020B35D4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B35D4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B35D4:
    .arm
    ldr      r2, [lr, r3, lsl #6]     @ 020B35D4 03239ee7
    cmp      r0, r2                   @ 020B35D8 020050e1
    moveq    ip, r3                   @ 020B35DC 03c0a001
    beq      loc_020B35F0             @ 020B35E0 0200000a
    add      r3, r3, #1               @ 020B35E4 013083e2
    cmp      r3, r1                   @ 020B35E8 010053e1
    blt      sub_020B35D4             @ 020B35EC f8ffffba
loc_020B35F0:
    mov      r0, ip                   @ 020B35F0 0c00a0e1
    pop      {r3, pc}                 @ 020B35F4 0880bde8
    .word    0x0223A7D0          @ 020B35F8

@ ======================================================================
@ memcpy_020B35FC  [arm]  addr=0x020B35FC size=0x60  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_020B35FC:
    .arm
    push     {r3, lr}                 @ 020B35FC 08402de9
    ldr      r1, [pc, #0x4c]          @ 020B3600 4c109fe5 | ptr 0x0215960C
    mvn      lr, #0                   @ 020B3604 00e0e0e3
    ldrsh    r2, [r1]                 @ 020B3608 f020d1e1
loc_020B360C:
    mov      ip, #0                   @ 020B360C 00c0a0e3
    cmp      r2, lr                   @ 020B3610 0e0052e1
    beq      loc_020B364C             @ 020B3614 0c00000a
    lsl      r0, r0, #0x10            @ 020B3618 0008a0e1
    asr      r3, r0, #0x10            @ 020B361C 4038a0e1
loc_020B3620:
    lsl      r2, ip, #2               @ 020B3620 0c21a0e1
    ldrsh    r0, [r1, r2]             @ 020B3624 f20091e1
    cmp      r3, r0                   @ 020B3628 000053e1
    ldreq    r0, [pc, #0x24]          @ 020B362C 24009f05 | ptr 0x0215960E
    ldrsheq  lr, [r0, r2]             @ 020B3630 f2e09001
    beq      loc_020B364C             @ 020B3634 0400000a
    add      ip, ip, #1               @ 020B3638 01c08ce2
    lsl      r0, ip, #2               @ 020B363C 0c01a0e1
    ldrsh    r0, [r1, r0]             @ 020B3640 f00091e1
    cmp      r0, lr                   @ 020B3644 0e0050e1
    bne      loc_020B3620             @ 020B3648 f4ffff1a
loc_020B364C:
    mov      r0, lr                   @ 020B364C 0e00a0e1
    pop      {r3, pc}                 @ 020B3650 0880bde8
    .word    0x0215960C          @ 020B3654
    .word    0x0215960E          @ 020B3658

@ ======================================================================
@ memcpy_020B365C  [arm]  addr=0x020B365C size=0x5C  category=memcpy
@   - Small leaf loop that loads and stores memory (memcpy/copy-style)
@   - Leaf function (calls nothing)
@   - Contains a loop
@   - Called from 2 known site(s)
@ ======================================================================
memcpy_020B365C:
    .arm
    push     {r3, lr}                 @ 020B365C 08402de9
    ldr      r1, [pc, #0x4c]          @ 020B3660 4c109fe5 | ptr 0x0215960C
    mvn      lr, #0                   @ 020B3664 00e0e0e3
    ldrsh    r2, [r1]                 @ 020B3668 f020d1e1
    mov      ip, #0                   @ 020B366C 00c0a0e3
    cmp      r2, lr                   @ 020B3670 0e0052e1
    beq      loc_020B36AC             @ 020B3674 0c00000a
    lsl      r0, r0, #0x10            @ 020B3678 0008a0e1
    asr      r3, r0, #0x10            @ 020B367C 4038a0e1
loc_020B3680:
    add      r0, r1, ip, lsl #2       @ 020B3680 0c0181e0
    ldrsh    r0, [r0, #2]             @ 020B3684 f200d0e1
    lsl      r2, ip, #2               @ 020B3688 0c21a0e1
    cmp      r3, r0                   @ 020B368C 000053e1
    ldrsheq  lr, [r1, r2]             @ 020B3690 f2e09101
    beq      loc_020B36AC             @ 020B3694 0400000a
    add      ip, ip, #1               @ 020B3698 01c08ce2
    lsl      r0, ip, #2               @ 020B369C 0c01a0e1
    ldrsh    r0, [r1, r0]             @ 020B36A0 f00091e1
    cmp      r0, lr                   @ 020B36A4 0e0050e1
    bne      loc_020B3680             @ 020B36A8 f4ffff1a
loc_020B36AC:
    mov      r0, lr                   @ 020B36AC 0e00a0e1
    pop      {r3, pc}                 @ 020B36B0 0880bde8
    .word    0x0215960C          @ 020B36B4

@ ======================================================================
@ sub_020B36B8  [arm]  addr=0x020B36B8 size=0x14  category=unknown
@   - General logic (not yet identified)
@   - Calls: thunk_020B36CC, sub_020B36D4
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B36B8:
    .arm
    cmp      r1, #0                   @ 020B36B8 000051e3
    blt      thunk_020B36CC           @ 020B36BC 020000ba
    ldr      r2, [r0, #8]             @ 020B36C0 082090e5
    cmp      r1, r2                   @ 020B36C4 020051e1
    blt      sub_020B36D4             @ 020B36C8 010000ba

@ ======================================================================
@ thunk_020B36CC  [arm]  addr=0x020B36CC size=0x8  category=unknown
@   - Thunk/veneer: forwards control to another routine
@   - Called from 1 known site(s)
@ ======================================================================
thunk_020B36CC:
    .arm
    mov      r0, #0                   @ 020B36CC 0000a0e3
    bx       lr                       @ 020B36D0 1eff2fe1

@ ======================================================================
@ sub_020B36D4  [arm]  addr=0x020B36D4 size=0x10  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B36D4:
    .arm
    ldr      r2, [r0, #0xc]           @ 020B36D4 0c2090e5
    mov      r0, #0x1c                @ 020B36D8 1c00a0e3
    mla      r0, r1, r0, r2           @ 020B36DC 912020e0
    bx       lr                       @ 020B36E0 1eff2fe1

@ ======================================================================
@ sub_020B36E4  [arm]  addr=0x020B36E4 size=0x14  category=unknown
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B36E4:
    .arm
    push     {r3, r4, r5, r6, r7, lr} @ 020B36E4 f8402de9
    mov      r6, #0                   @ 020B36E8 0060a0e3
    mov      r4, r0                   @ 020B36EC 0040a0e1
    mov      r7, r6                   @ 020B36F0 0670a0e1
    mvn      r5, #0                   @ 020B36F4 0050e0e3

@ ======================================================================
@ sub_020B36F8  [arm]  addr=0x020B36F8 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B3724, event_flag_test
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B36F8:
    .arm
    add      r0, r4, r7, lsl #2       @ 020B36F8 070184e0
    ldr      r0, [r0, #4]             @ 020B36FC 040090e5
    cmp      r0, r5                   @ 020B3700 050050e1
    addeq    r6, r6, #1               @ 020B3704 01608602
    beq      loc_020B3734             @ 020B3708 0900000a
    cmp      r0, #0                   @ 020B370C 000050e3
    ble      sub_020B3724             @ 020B3710 030000da
    bl       event_flag_test          @ 020B3714 70e6ffeb
    cmp      r0, #0                   @ 020B3718 000050e3
    addne    r6, r6, #1               @ 020B371C 01608612
    b        loc_020B3734             @ 020B3720 030000ea

@ ======================================================================
@ sub_020B3724  [arm]  addr=0x020B3724 size=0x24  category=unknown
@   - General logic (not yet identified)
@   - Calls: event_flag_test, sub_020B36F8
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3724:
    .arm
    rsb      r0, r0, #0               @ 020B3724 000060e2
    bl       event_flag_test          @ 020B3728 6be6ffeb
    cmp      r0, #0                   @ 020B372C 000050e3
    addeq    r6, r6, #1               @ 020B3730 01608602
loc_020B3734:
    add      r7, r7, #1               @ 020B3734 017087e2
    cmp      r7, #2                   @ 020B3738 020057e3
    blt      sub_020B36F8             @ 020B373C edffffba
    mov      r7, #0                   @ 020B3740 0070a0e3
    mvn      r5, #0                   @ 020B3744 0050e0e3

@ ======================================================================
@ sub_020B3748  [arm]  addr=0x020B3748 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B3774, event_flag_test
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3748:
    .arm
    add      r0, r4, r7, lsl #2       @ 020B3748 070184e0
    ldr      r0, [r0, #0xc]           @ 020B374C 0c0090e5
    cmp      r0, r5                   @ 020B3750 050050e1
    addeq    r6, r6, #1               @ 020B3754 01608602
    beq      loc_020B3784             @ 020B3758 0900000a
    cmp      r0, #0                   @ 020B375C 000050e3
    ble      sub_020B3774             @ 020B3760 030000da
    bl       event_flag_test          @ 020B3764 5ce6ffeb
    cmp      r0, #0                   @ 020B3768 000050e3
    addne    r6, r6, #1               @ 020B376C 01608612
    b        loc_020B3784             @ 020B3770 030000ea

@ ======================================================================
@ sub_020B3774  [arm]  addr=0x020B3774 size=0x2C  category=unknown
@   - General logic (not yet identified)
@   - Calls: event_flag_test, sub_020B3748
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3774:
    .arm
    rsb      r0, r0, #0               @ 020B3774 000060e2
    bl       event_flag_test          @ 020B3778 57e6ffeb
    cmp      r0, #0                   @ 020B377C 000050e3
    addeq    r6, r6, #1               @ 020B3780 01608602
loc_020B3784:
    add      r7, r7, #1               @ 020B3784 017087e2
    cmp      r7, #2                   @ 020B3788 020057e3
    blt      sub_020B3748             @ 020B378C edffffba
    mov      r0, #1                   @ 020B3790 0100a0e3
    cmp      r6, #4                   @ 020B3794 040056e3
    movne    r0, #0                   @ 020B3798 0000a013
    pop      {r3, r4, r5, r6, r7, pc} @ 020B379C f880bde8

@ ======================================================================
@ sub_020B37A0  [arm]  addr=0x020B37A0 size=0x40  category=unknown
@   - References strings: "/STAGE_DATA.PAK"
@   - Calls: fs_load_file
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B37A0:
    .arm
    push     {r4, lr}                 @ 020B37A0 10402de9
    ldr      r4, [pc, #0x2c]          @ 020B37A4 2c409fe5
    ldr      r0, [r4, #4]             @ 020B37A8 040094e5
    cmp      r0, #0                   @ 020B37AC 000050e3
    bne      loc_020B37C4             @ 020B37B0 0300001a
    ldr      r0, [pc, #0x20]          @ 020B37B4 20009fe5 | string "/STAGE_DATA.PAK"
    mov      r1, #1                   @ 020B37B8 0110a0e3
    bl       fs_load_file             @ 020B37BC 7b5affeb
    str      r0, [r4, #4]             @ 020B37C0 040084e5
loc_020B37C4:
    ldr      r0, [pc, #0xc]           @ 020B37C4 0c009fe5
    ldr      r1, [r0, #0x18]          @ 020B37C8 181090e5
    add      r1, r1, #1               @ 020B37CC 011081e2
    str      r1, [r0, #0x18]          @ 020B37D0 181080e5
    pop      {r4, pc}                 @ 020B37D4 1080bde8
    .word    0x0223A7D0          @ 020B37D8
    .word    0x02159BAC          @ 020B37DC | ptr to string "/STAGE_DATA.PAK"

@ ======================================================================
@ sub_020B37E0  [arm]  addr=0x020B37E0 size=0x58  category=unknown
@   - General logic (not yet identified)
@   - Calls: alloc_count_dec, heap_free
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B37E0:
    .arm
    push     {r4, lr}                 @ 020B37E0 10402de9
    ldr      r0, [pc, #0x44]          @ 020B37E4 44009fe5
    ldr      r4, [r0, #4]             @ 020B37E8 044090e5
    cmp      r4, #0                   @ 020B37EC 000054e3
    ldrne    r1, [r0, #0x18]          @ 020B37F0 18109015
    subne    r1, r1, #1               @ 020B37F4 01104112
    strne    r1, [r0, #0x18]          @ 020B37F8 18108015
    cmpne    r1, #1                   @ 020B37FC 01005113
    popge    {r4, pc}                 @ 020B3800 1080bda8
    cmp      r4, #0                   @ 020B3804 000054e3
    beq      loc_020B3810             @ 020B3808 0000000a
    bl       alloc_count_dec          @ 020B380C 471affeb
loc_020B3810:
    ldr      r0, [pc, #0x1c]          @ 020B3810 1c009fe5
    mov      r1, r4                   @ 020B3814 0410a0e1
    ldr      r0, [r0]                 @ 020B3818 000090e5
    bl       heap_free                @ 020B381C b6d3fdeb
    ldr      r0, [pc, #8]             @ 020B3820 08009fe5
    mov      r1, #0                   @ 020B3824 0010a0e3
    str      r1, [r0, #4]             @ 020B3828 041080e5
    pop      {r4, pc}                 @ 020B382C 1080bde8
    .word    0x0223A7D0          @ 020B3830
    .word    0x02173614          @ 020B3834

@ ======================================================================
@ sub_020B3838  [arm]  addr=0x020B3838 size=0x2C  category=unknown
@   - Uses multiply instructions
@   - Leaf function (calls nothing)
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3838:
    .arm
    ldr      r1, [pc, #0x20]          @ 020B3838 20109fe5
    ldr      r2, [r1, #4]             @ 020B383C 042091e5
    cmp      r2, #0                   @ 020B3840 000052e3
    moveq    r0, #0                   @ 020B3844 0000a003
    bxeq     lr                       @ 020B3848 1eff2f01
    cmp      r0, #0xf7                @ 020B384C f70050e3
    movhs    r0, #0                   @ 020B3850 0000a023
    movlo    r1, #0x30                @ 020B3854 3010a033
    mlalo    r0, r1, r0, r2           @ 020B3858 91202030
    bx       lr                       @ 020B385C 1eff2fe1
    .word    0x0223A7D0          @ 020B3860

@ ======================================================================
@ sub_020B3864  [arm]  addr=0x020B3864 size=0x50  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B3838, sub_020791F4
@   - Called from 1 known site(s)
@ ======================================================================
sub_020B3864:
    .arm
    push     {r3, r4, r5, lr}         @ 020B3864 38402de9
    mvn      r5, #0                   @ 020B3868 0050e0e3
    bl       sub_020B3838             @ 020B386C f1ffffeb
    movs     r4, r0                   @ 020B3870 0040b0e1
    beq      loc_020B38AC             @ 020B3874 0c00000a
    mov      r0, #0x3e8               @ 020B3878 fa0fa0e3
    bl       sub_020791F4             @ 020B387C 5c16ffeb
    mov      r3, #0                   @ 020B3880 0030a0e3
    mov      r2, r3                   @ 020B3884 0320a0e1
    ldr      r1, [r4, r2, lsl #3]     @ 020B3888 821194e7
    add      r3, r3, r1               @ 020B388C 013083e0
    cmp      r0, r3                   @ 020B3890 030050e1
    addlt    r0, r4, r2, lsl #3       @ 020B3894 820184b0
    ldrlt    r5, [r0, #4]             @ 020B3898 045090b5
    .thumb
    movs     r2, r0                   @ 020B389C 0200
    rev      r0, r0                   @ 020B389E 00ba
    movs     r0, #1                   @ 020B38A0 0120
    b        loc_020B3DAA             @ 020B38A2 82e2
    .word    0xE3520006          @ 020B38A4
    .word    0xBAFFFFF6          @ 020B38A8
    .arm
loc_020B38AC:
    mov      r0, r5                   @ 020B38AC 0500a0e1
    pop      {r3, r4, r5, pc}         @ 020B38B0 3880bde8

@ ======================================================================
@ sub_020B38B4  [arm]  addr=0x020B38B4 size=0x20  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B38D4, msg_get_string
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B38B4:
    .arm
    push     {r3, lr}                 @ 020B38B4 08402de9
    bl       sub_020B38D4             @ 020B38B8 050000eb
    ldr      r2, [pc, #0xc]           @ 020B38BC 0c209fe5
    mov      r1, r0                   @ 020B38C0 0010a0e1
    ldr      r0, [r2]                 @ 020B38C4 000092e5
    bl       msg_get_string           @ 020B38C8 e7c7ffeb
    pop      {r3, pc}                 @ 020B38CC 0880bde8
    .word    0x0223A7D0          @ 020B38D0

@ ======================================================================
@ sub_020B38D4  [arm]  addr=0x020B38D4 size=0x28  category=unknown
@   - General logic (not yet identified)
@   - Calls: sub_020B32F8, sub_020ADDBC, sub_020B3390, sub_020B3338
@   - Called from 2 known site(s)
@ ======================================================================
sub_020B38D4:
    .arm
    push     {r4, lr}                 @ 020B38D4 10402de9
    bl       sub_020B32F8             @ 020B38D8 86feffeb
    bl       sub_020ADDBC             @ 020B38DC 36e9ffeb
    bl       sub_020B3390             @ 020B38E0 aafeffeb
    mvn      r4, #0                   @ 020B38E4 0040e0e3
    cmp      r0, #0                   @ 020B38E8 000050e3
loc_020B38EC:
    ldrne    r4, [r0, #0x14]          @ 020B38EC 14409015
    bl       sub_020B3338             @ 020B38F0 90feffeb
    mov      r0, r4                   @ 020B38F4 0400a0e1
    pop      {r4, pc}                 @ 020B38F8 1080bde8

